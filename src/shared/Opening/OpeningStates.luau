--!strict
-- Opening state machine for VS-01 (loading -> title -> handoff, with failed load and retry).
--
-- Pure logic: no Roblox services, no time, no randomness. The server (OpeningService) owns one
-- session per player and executes the effects this module asks for; the client only displays the
-- replies. Unit-tested from the terminal with Lune (tests/OpeningStates.spec.luau).
--
-- Brief: docs/briefs/VS-01-loading-and-title.md sections 3 and 4.

local OpeningStates = {}

export type Phase = "loading" | "title" | "loadFailed" | "handoff"
export type ProfileStatus = "loading" | "ready" | "failed"
export type Choice = "newGame" | "continue"
export type Action = "titleChoice" | "retryLoad" | "sync"
export type Effect = "startLoad" | "createProfile"

export type State = {
	phase: Phase,
	profileStatus: ProfileStatus,
	isNewPlayer: boolean,
	choice: Choice?,
	stateVersion: number,
}

export type Request = {
	requestId: string,
	action: Action,
	choice: Choice?,
}

-- What the server sends to the client (the brief's `OpeningState` message).
export type Reply = {
	requestId: string?,
	accepted: boolean,
	reason: string?,
	profileStatus: ProfileStatus,
	isNewPlayer: boolean,
	phase: Phase,
	choice: Choice?,
	stateVersion: number,
}

export type LoadResult = {
	ok: boolean,
	hasSave: boolean?,
}

export type Session = {
	state: State,
	replies: { [string]: Reply },
	replyOrder: { string },
}

-- Rejection reasons. Stable strings: design and tests may rely on them.
OpeningStates.Reasons = table.freeze({
	invalidRequest = "invalidRequest",
	notOnTitle = "notOnTitle",
	newGameNotAllowed = "newGameNotAllowed",
	nothingToContinue = "nothingToContinue",
	notLoadFailed = "notLoadFailed",
	notLoading = "notLoading",
})

OpeningStates.MAX_REQUEST_ID_LENGTH = 64
-- How many answered request ids each session remembers for duplicate detection.
OpeningStates.MAX_REMEMBERED_REQUESTS = 64

local VALID_ACTIONS: { [string]: boolean } = { titleChoice = true, retryLoad = true, sync = true }
local VALID_CHOICES: { [string]: boolean } = { newGame = true, continue = true }

local function copyState(state: State): State
	return {
		phase = state.phase,
		profileStatus = state.profileStatus,
		isNewPlayer = state.isNewPlayer,
		choice = state.choice,
		stateVersion = state.stateVersion,
	}
end

local function nextState(state: State, changes: { [string]: any }): State
	local result = copyState(state)
	for key, value in changes do
		(result :: any)[key] = value
	end
	result.stateVersion = state.stateVersion + 1
	return result
end

function OpeningStates.newState(): State
	return {
		phase = "loading",
		profileStatus = "loading",
		isNewPlayer = false,
		choice = nil,
		stateVersion = 1,
	}
end

-- Applies the outcome of a profile load. Only valid while loading.
-- `isNewPlayer` becomes true only after a successful load that found no save.
function OpeningStates.applyLoadResult(state: State, result: LoadResult): (State?, string?)
	if state.phase ~= "loading" then
		return nil, OpeningStates.Reasons.notLoading
	end
	if result.ok then
		return nextState(state, {
			phase = "title",
			profileStatus = "ready",
			isNewPlayer = result.hasSave ~= true,
		}),
			nil
	end
	return nextState(state, {
		phase = "loadFailed",
		profileStatus = "failed",
		isNewPlayer = false,
	}),
		nil
end

-- Applies one validated client request. Returns the new state (or nil when rejected), the
-- rejection reason, and the side effect the server must carry out.
function OpeningStates.applyRequest(state: State, request: Request): (State?, string?, Effect?)
	if request.action == "sync" then
		return state, nil, nil
	end

	if request.action == "retryLoad" then
		if state.phase ~= "loadFailed" then
			return nil, OpeningStates.Reasons.notLoadFailed, nil
		end
		return nextState(state, {
			phase = "loading",
			profileStatus = "loading",
			isNewPlayer = false,
		}),
			nil,
			"startLoad"
	end

	-- titleChoice
	if state.phase ~= "title" or state.profileStatus ~= "ready" then
		return nil, OpeningStates.Reasons.notOnTitle, nil
	end
	if request.choice == "newGame" then
		if not state.isNewPlayer then
			return nil, OpeningStates.Reasons.newGameNotAllowed, nil
		end
		return nextState(state, { phase = "handoff", choice = "newGame" }), nil, "createProfile"
	end
	-- continue
	if state.isNewPlayer then
		return nil, OpeningStates.Reasons.nothingToContinue, nil
	end
	return nextState(state, { phase = "handoff", choice = "continue" }), nil, nil
end

-- Checks an untrusted payload from a client. Returns a typed request or a rejection reason.
function OpeningStates.validateRequest(payload: any): (Request?, string?)
	if typeof(payload) ~= "table" then
		return nil, OpeningStates.Reasons.invalidRequest
	end
	local requestId = payload.requestId
	if
		typeof(requestId) ~= "string"
		or #requestId == 0
		or #requestId > OpeningStates.MAX_REQUEST_ID_LENGTH
	then
		return nil, OpeningStates.Reasons.invalidRequest
	end
	local action = payload.action
	if typeof(action) ~= "string" or not VALID_ACTIONS[action] then
		return nil, OpeningStates.Reasons.invalidRequest
	end
	local choice = payload.choice
	if action == "titleChoice" then
		if typeof(choice) ~= "string" or not VALID_CHOICES[choice] then
			return nil, OpeningStates.Reasons.invalidRequest
		end
	else
		choice = nil
	end
	return {
		requestId = requestId,
		action = action :: Action,
		choice = choice :: Choice?,
	}, nil
end

function OpeningStates.toReply(state: State, requestId: string?, accepted: boolean, reason: string?): Reply
	return {
		requestId = requestId,
		accepted = accepted,
		reason = reason,
		profileStatus = state.profileStatus,
		isNewPlayer = state.isNewPlayer,
		phase = state.phase,
		choice = state.choice,
		stateVersion = state.stateVersion,
	}
end

-- Client side: a reply is applied only if it is newer than what is already shown.
function OpeningStates.isNewer(shownVersion: number, reply: Reply): boolean
	return reply.stateVersion > shownVersion
end

--------------------------------------------------------------------------------------------------
-- Session: one per player on the server. Adds duplicate-request handling on top of the state.

function OpeningStates.newSession(): Session
	return {
		state = OpeningStates.newState(),
		replies = {},
		replyOrder = {},
	}
end

local function remember(session: Session, requestId: string, reply: Reply)
	session.replies[requestId] = reply
	table.insert(session.replyOrder, requestId)
	if #session.replyOrder > OpeningStates.MAX_REMEMBERED_REQUESTS then
		local oldest = table.remove(session.replyOrder, 1)
		if oldest then
			session.replies[oldest] = nil
		end
	end
end

-- Handles one untrusted client payload. A repeated requestId returns the first answer again and
-- changes nothing (no effect). Returns the reply to send and the effect to execute, if any.
function OpeningStates.handleRequest(session: Session, payload: any): (Reply, Effect?)
	local request, invalidReason = OpeningStates.validateRequest(payload)
	if not request then
		local requestId = if typeof(payload) == "table" and typeof(payload.requestId) == "string"
			then string.sub(payload.requestId, 1, OpeningStates.MAX_REQUEST_ID_LENGTH)
			else nil
		return OpeningStates.toReply(session.state, requestId, false, invalidReason), nil
	end

	local previous = session.replies[request.requestId]
	if previous then
		return previous, nil
	end

	local newState, reason, effect = OpeningStates.applyRequest(session.state, request)
	local reply
	if newState then
		session.state = newState
		reply = OpeningStates.toReply(newState, request.requestId, true, nil)
	else
		reply = OpeningStates.toReply(session.state, request.requestId, false, reason)
	end
	remember(session, request.requestId, reply)
	return reply, effect
end

-- Applies a load outcome to the session. Returns the state push to send (no requestId), or nil
-- if the session was no longer loading (for example a late result after a timeout).
function OpeningStates.handleLoadResult(session: Session, result: LoadResult): Reply?
	local newState = OpeningStates.applyLoadResult(session.state, result)
	if not newState then
		return nil
	end
	session.state = newState
	return OpeningStates.toReply(newState, nil, true, nil)
end

return OpeningStates
