--!strict
-- Unit tests for src/shared/Opening/OpeningStates.luau (VS-01 brief section 7, test 1).

local OpeningStates = require("../src/shared/Opening/OpeningStates")
local TestKit = require("./TestKit")

local equal, truthy, isNil = TestKit.equal, TestKit.truthy, TestKit.isNil
local R = OpeningStates.Reasons

local function onTitle(hasSave: boolean)
	local session = OpeningStates.newSession()
	OpeningStates.handleLoadResult(session, { ok = true, hasSave = hasSave })
	return session
end

local function failed()
	local session = OpeningStates.newSession()
	OpeningStates.handleLoadResult(session, { ok = false })
	return session
end

local function handoff(choice: string)
	local session = onTitle(choice == "continue")
	OpeningStates.handleRequest(session, { requestId = "setup", action = "titleChoice", choice = choice })
	return session
end

return function(test: (string, () -> ()) -> ())
	-- Starting state ------------------------------------------------------------------------------

	test("a new session starts loading with version 1 and is not a new player", function()
		local s = OpeningStates.newState()
		equal(s.phase, "loading")
		equal(s.profileStatus, "loading")
		equal(s.isNewPlayer, false)
		equal(s.stateVersion, 1)
	end)

	-- Load results --------------------------------------------------------------------------------

	test("successful load with no save -> title, ready, new player", function()
		local session = OpeningStates.newSession()
		local push = OpeningStates.handleLoadResult(session, { ok = true, hasSave = false })
		truthy(push, "push")
		equal(session.state.phase, "title")
		equal(session.state.profileStatus, "ready")
		equal(session.state.isNewPlayer, true)
		equal(session.state.stateVersion, 2)
		isNil((push :: any).requestId, "push requestId")
	end)

	test("successful load with a save -> title, ready, returning player", function()
		local session = onTitle(true)
		equal(session.state.phase, "title")
		equal(session.state.isNewPlayer, false)
	end)

	test("failed load -> loadFailed, failed, never a new player", function()
		local session = failed()
		equal(session.state.phase, "loadFailed")
		equal(session.state.profileStatus, "failed")
		equal(session.state.isNewPlayer, false)
	end)

	test("a load result outside loading is ignored (late result after timeout)", function()
		local session = failed()
		local before = session.state.stateVersion
		local push = OpeningStates.handleLoadResult(session, { ok = true, hasSave = false })
		isNil(push, "push")
		equal(session.state.phase, "loadFailed")
		equal(session.state.stateVersion, before)
		local _, reason = OpeningStates.applyLoadResult(onTitle(false).state, { ok = false })
		equal(reason, R.notLoading)
	end)

	-- Allowed title choices -----------------------------------------------------------------------

	test("new player + newGame -> handoff and asks to create the profile", function()
		local session = onTitle(false)
		local reply, effect = OpeningStates.handleRequest(
			session,
			{ requestId = "a1", action = "titleChoice", choice = "newGame" }
		)
		equal(reply.accepted, true)
		equal(reply.phase, "handoff")
		equal(reply.choice, "newGame")
		equal(reply.requestId, "a1")
		equal(reply.stateVersion, 3)
		equal(effect, "createProfile")
	end)

	test("returning player + continue -> handoff with no write", function()
		local session = onTitle(true)
		local reply, effect = OpeningStates.handleRequest(
			session,
			{ requestId = "a1", action = "titleChoice", choice = "continue" }
		)
		equal(reply.accepted, true)
		equal(reply.phase, "handoff")
		equal(reply.choice, "continue")
		isNil(effect, "effect")
	end)

	-- Forbidden title choices ---------------------------------------------------------------------

	test("returning player + newGame is rejected and changes nothing", function()
		local session = onTitle(true)
		local before = session.state.stateVersion
		local reply, effect = OpeningStates.handleRequest(
			session,
			{ requestId = "a1", action = "titleChoice", choice = "newGame" }
		)
		equal(reply.accepted, false)
		equal(reply.reason, R.newGameNotAllowed)
		equal(session.state.phase, "title")
		equal(session.state.stateVersion, before)
		isNil(effect, "effect")
	end)

	test("new player + continue is rejected", function()
		local session = onTitle(false)
		local reply = OpeningStates.handleRequest(
			session,
			{ requestId = "a1", action = "titleChoice", choice = "continue" }
		)
		equal(reply.accepted, false)
		equal(reply.reason, R.nothingToContinue)
		equal(session.state.phase, "title")
	end)

	for _, setup in { "loading", "loadFailed", "handoff" } do
		for _, choice in { "newGame", "continue" } do
			test(`{choice} while {setup} is rejected with notOnTitle`, function()
				local session = if setup == "loading"
					then OpeningStates.newSession()
					elseif setup == "loadFailed" then failed()
					else handoff("newGame")
				local before = session.state.stateVersion
				local reply, effect = OpeningStates.handleRequest(
					session,
					{ requestId = "x", action = "titleChoice", choice = choice }
				)
				equal(reply.accepted, false)
				equal(reply.reason, R.notOnTitle)
				equal(session.state.stateVersion, before)
				isNil(effect, "effect")
			end)
		end
	end

	test("a failed load never offers or accepts New Game", function()
		local session = failed()
		local reply = OpeningStates.handleRequest(
			session,
			{ requestId = "x", action = "titleChoice", choice = "newGame" }
		)
		equal(reply.accepted, false)
		equal(reply.isNewPlayer, false)
	end)

	-- Retry ---------------------------------------------------------------------------------------

	test("retry after a failed load -> loading and asks to start a load", function()
		local session = failed()
		local reply, effect = OpeningStates.handleRequest(session, { requestId = "r1", action = "retryLoad" })
		equal(reply.accepted, true)
		equal(reply.phase, "loading")
		equal(reply.profileStatus, "loading")
		equal(effect, "startLoad")
	end)

	test("retry then a successful load reaches the title", function()
		local session = failed()
		OpeningStates.handleRequest(session, { requestId = "r1", action = "retryLoad" })
		OpeningStates.handleLoadResult(session, { ok = true, hasSave = true })
		equal(session.state.phase, "title")
		equal(session.state.isNewPlayer, false)
	end)

	for _, setup in { "loading", "title", "handoff" } do
		test(`retry while {setup} is rejected with notLoadFailed`, function()
			local session = if setup == "loading"
				then OpeningStates.newSession()
				elseif setup == "title" then onTitle(false)
				else handoff("continue")
			local before = session.state.stateVersion
			local reply, effect =
				OpeningStates.handleRequest(session, { requestId = "r", action = "retryLoad" })
			equal(reply.accepted, false)
			equal(reply.reason, R.notLoadFailed)
			equal(session.state.stateVersion, before)
			isNil(effect, "effect")
		end)
	end

	-- Sync ----------------------------------------------------------------------------------------

	test("sync returns the current state and changes nothing", function()
		local session = onTitle(false)
		local before = session.state.stateVersion
		local reply, effect = OpeningStates.handleRequest(session, { requestId = "s1", action = "sync" })
		equal(reply.accepted, true)
		equal(reply.phase, "title")
		equal(reply.stateVersion, before)
		isNil(effect, "effect")
	end)

	-- Duplicate request ids -----------------------------------------------------------------------

	test("a repeated requestId returns the same answer and changes nothing", function()
		local session = onTitle(false)
		local first, firstEffect = OpeningStates.handleRequest(
			session,
			{ requestId = "dup", action = "titleChoice", choice = "newGame" }
		)
		local version = session.state.stateVersion
		local second, secondEffect = OpeningStates.handleRequest(
			session,
			{ requestId = "dup", action = "titleChoice", choice = "newGame" }
		)
		equal(second, first, "same reply object")
		equal(firstEffect, "createProfile")
		isNil(secondEffect, "second effect")
		equal(session.state.stateVersion, version)
	end)

	test("a repeated requestId with a different body still returns the first answer", function()
		local session = failed()
		local first = OpeningStates.handleRequest(session, { requestId = "dup", action = "retryLoad" })
		local second, effect = OpeningStates.handleRequest(
			session,
			{ requestId = "dup", action = "titleChoice", choice = "newGame" }
		)
		equal(second, first)
		isNil(effect, "effect")
	end)

	test("a repeated rejected requestId stays rejected even after the state changes", function()
		local session = OpeningStates.newSession()
		local first = OpeningStates.handleRequest(
			session,
			{ requestId = "early", action = "titleChoice", choice = "newGame" }
		)
		equal(first.accepted, false)
		OpeningStates.handleLoadResult(session, { ok = true, hasSave = false })
		local second, effect = OpeningStates.handleRequest(
			session,
			{ requestId = "early", action = "titleChoice", choice = "newGame" }
		)
		equal(second.accepted, false)
		isNil(effect, "effect")
		equal(session.state.phase, "title")
	end)

	-- Review finding VS01-01: duplicate protection used to expire after 64 other requests.

	test("VS01-01: a rejected New Game repeated after 200 other requests stays rejected", function()
		local session = OpeningStates.newSession()
		local first = OpeningStates.handleRequest(
			session,
			{ requestId = "early", action = "titleChoice", choice = "newGame" }
		)
		equal(first.accepted, false)
		OpeningStates.handleLoadResult(session, { ok = true, hasSave = false })
		for i = 1, 200 do
			OpeningStates.handleRequest(session, { requestId = `s{i}`, action = "sync" })
		end
		local before = session.state.stateVersion
		local again, effect = OpeningStates.handleRequest(
			session,
			{ requestId = "early", action = "titleChoice", choice = "newGame" }
		)
		equal(again, first, "same reply object")
		isNil(effect, "no profile creation")
		equal(session.state.phase, "title")
		equal(session.state.stateVersion, before)
	end)

	test("VS01-01: the first Retry repeated after 100 failed attempts starts no load", function()
		local session = failed()
		local first, firstEffect =
			OpeningStates.handleRequest(session, { requestId = "r0", action = "retryLoad" })
		equal(firstEffect, "startLoad")
		for i = 1, 100 do
			OpeningStates.handleLoadResult(session, { ok = false })
			local _, effect =
				OpeningStates.handleRequest(session, { requestId = `r{i}`, action = "retryLoad" })
			equal(effect, "startLoad", `retry {i}`)
		end
		OpeningStates.handleLoadResult(session, { ok = false })
		local before = session.state.stateVersion
		local again, effect = OpeningStates.handleRequest(session, { requestId = "r0", action = "retryLoad" })
		equal(again, first, "same reply object")
		isNil(effect, "no second load")
		equal(session.state.phase, "loadFailed")
		equal(session.state.stateVersion, before)
	end)

	test("no answered request id is ever forgotten, up to the session cap", function()
		local session = onTitle(false)
		for i = 1, OpeningStates.MAX_REQUESTS_PER_SESSION do
			OpeningStates.handleRequest(session, { requestId = `s{i}`, action = "sync" })
		end
		equal(session.rememberedCount, OpeningStates.MAX_REQUESTS_PER_SESSION)
		truthy(session.replies["s1"], "oldest kept")
		truthy(session.replies[`s{OpeningStates.MAX_REQUESTS_PER_SESSION}`], "newest kept")
	end)

	test("past the cap a new id is rejected with tooManyRequests and changes nothing, every time", function()
		local session = onTitle(false)
		for i = 1, OpeningStates.MAX_REQUESTS_PER_SESSION do
			OpeningStates.handleRequest(session, { requestId = `s{i}`, action = "sync" })
		end
		local before = session.state.stateVersion
		for _ = 1, 3 do
			local reply, effect = OpeningStates.handleRequest(
				session,
				{ requestId = "late", action = "titleChoice", choice = "newGame" }
			)
			equal(reply.accepted, false)
			equal(reply.reason, R.tooManyRequests)
			isNil(effect, "effect")
			equal(session.state.phase, "title")
			equal(session.state.stateVersion, before)
		end
		equal(session.rememberedCount, OpeningStates.MAX_REQUESTS_PER_SESSION, "cap not exceeded")
		local old = OpeningStates.handleRequest(session, { requestId = "s1", action = "sync" })
		equal(old, session.replies["s1"], "remembered ids still answer as before")
	end)

	-- Spam (brief section 7, test 3, logic half) ---------------------------------------------------

	test("20 different requests in a row cause exactly one transition and one write", function()
		local session = onTitle(false)
		local accepted, creates = 0, 0
		for i = 1, 20 do
			local reply, effect = OpeningStates.handleRequest(
				session,
				{ requestId = `spam{i}`, action = "titleChoice", choice = "newGame" }
			)
			if reply.accepted then
				accepted += 1
			end
			if effect == "createProfile" then
				creates += 1
			end
		end
		equal(accepted, 1, "accepted")
		equal(creates, 1, "creates")
		equal(session.state.phase, "handoff")
		equal(session.state.stateVersion, 3)
	end)

	test("20 copies of the same request cause exactly one transition", function()
		local session = onTitle(true)
		local effects = 0
		for _ = 1, 20 do
			local _, effect = OpeningStates.handleRequest(
				session,
				{ requestId = "same", action = "titleChoice", choice = "continue" }
			)
			if effect then
				effects += 1
			end
		end
		equal(effects, 0)
		equal(session.state.phase, "handoff")
		equal(session.state.stateVersion, 3)
	end)

	-- Stale replies on the client -----------------------------------------------------------------

	test("the client applies only replies newer than what it shows", function()
		local session = onTitle(false)
		local older = OpeningStates.toReply(OpeningStates.newState(), nil, true, nil)
		local current = OpeningStates.toReply(session.state, nil, true, nil)
		equal(OpeningStates.isNewer(current.stateVersion, older), false, "older")
		equal(OpeningStates.isNewer(current.stateVersion, current), false, "same version")
		equal(OpeningStates.isNewer(older.stateVersion, current), true, "newer")
	end)

	test("a duplicate's cached reply is stale once the state has moved on", function()
		local session = failed()
		local first = OpeningStates.handleRequest(session, { requestId = "r1", action = "retryLoad" })
		local push = OpeningStates.handleLoadResult(session, { ok = true, hasSave = false })
		local again = OpeningStates.handleRequest(session, { requestId = "r1", action = "retryLoad" })
		equal(again, first)
		equal(OpeningStates.isNewer((push :: any).stateVersion, again), false)
	end)

	-- Untrusted payloads --------------------------------------------------------------------------

	local badPayloads: { { name: string, payload: any } } = {
		{ name = "nil", payload = nil },
		{ name = "a string", payload = "newGame" },
		{ name = "no requestId", payload = { action = "titleChoice", choice = "newGame" } },
		{ name = "numeric requestId", payload = { requestId = 5, action = "sync" } },
		{ name = "empty requestId", payload = { requestId = "", action = "sync" } },
		{ name = "huge requestId", payload = { requestId = string.rep("x", 65), action = "sync" } },
		{ name = "unknown action", payload = { requestId = "a", action = "deleteSave" } },
		{ name = "missing choice", payload = { requestId = "a", action = "titleChoice" } },
		{ name = "unknown choice", payload = { requestId = "a", action = "titleChoice", choice = "reset" } },
	}
	for _, case in badPayloads do
		test(`invalid payload ({case.name}) is rejected and changes nothing`, function()
			local session = onTitle(false)
			local before = session.state.stateVersion
			local reply, effect = OpeningStates.handleRequest(session, case.payload)
			equal(reply.accepted, false)
			equal(reply.reason, R.invalidRequest)
			equal(session.state.stateVersion, before)
			isNil(effect, "effect")
		end)
	end

	test("an invalid payload is not remembered, so a later valid one with that id still works", function()
		local session = onTitle(false)
		OpeningStates.handleRequest(session, { requestId = "a", action = "titleChoice", choice = "bogus" })
		local reply = OpeningStates.handleRequest(
			session,
			{ requestId = "a", action = "titleChoice", choice = "newGame" }
		)
		equal(reply.accepted, true)
	end)

	test("replies never leak a choice before handoff", function()
		local session = onTitle(false)
		isNil(OpeningStates.toReply(session.state, nil, true, nil).choice, "choice")
	end)
end
