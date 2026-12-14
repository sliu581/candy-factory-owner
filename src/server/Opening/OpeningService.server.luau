--!strict
-- Server side of the opening (VS-01). Owns one OpeningStates session per player: loads the
-- profile, applies title choices and retries, ignores repeated requests, and pushes every state
-- change to that player only. The client never decides anything here.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Environment = require(ReplicatedStorage.Shared.Config.Environment)
local OpeningStates = require(ReplicatedStorage.Shared.Opening.OpeningStates)
local Remotes = require(ReplicatedStorage.Shared.Net.Remotes)
local SaveGateway = require(script.Parent.Parent.Data.SaveGateway)

local requestRemote = Remotes.get(Remotes.OpeningRequest)
local stateRemote = Remotes.get(Remotes.OpeningState)

-- No character until the handoff: nothing can move behind the loading or title screens.
-- The handoff spawns the character (VS-04 continues from there).
Players.CharacterAutoLoads = false

local sessions: { [Player]: OpeningStates.Session } = {}
local loadTokens: { [Player]: number } = {}

local function describe(player: Player): string
	return `{player.Name} ({player.UserId})`
end

local function push(player: Player, reply: OpeningStates.Reply)
	if player.Parent == Players then
		stateRemote:FireClient(player, reply)
	end
end

local function startLoad(player: Player)
	local token = (loadTokens[player] or 0) + 1
	loadTokens[player] = token
	local finished = false

	local function finish(result: OpeningStates.LoadResult)
		if finished or loadTokens[player] ~= token then
			return
		end
		finished = true
		local session = sessions[player]
		if not session then
			return
		end
		local reply = OpeningStates.handleLoadResult(session, result)
		if reply then
			print(
				`[Opening] {describe(player)}: load {if result.ok then "ok" else "FAILED"} -> {reply.phase} (v{reply.stateVersion})`
			)
			push(player, reply)
		end
	end

	task.delay(Environment.LOAD_TIMEOUT_SECONDS, function()
		if not finished and loadTokens[player] == token then
			warn(`[Opening] {describe(player)}: load timed out after {Environment.LOAD_TIMEOUT_SECONDS}s`)
			SaveGateway.markLoadFailed(player.UserId)
			finish({ ok = false })
		end
	end)

	task.spawn(function()
		local ok, result = pcall(SaveGateway.load, player.UserId)
		if ok then
			finish(result)
		else
			warn(`[Opening] {describe(player)}: load error: {result}`)
			finish({ ok = false })
		end
	end)
end

local function onPlayerAdded(player: Player)
	if sessions[player] then
		return
	end
	sessions[player] = OpeningStates.newSession()
	startLoad(player)
end

local function onPlayerRemoving(player: Player)
	sessions[player] = nil
	loadTokens[player] = nil
	SaveGateway.release(player.UserId)
end

requestRemote.OnServerEvent:Connect(function(player: Player, payload: any)
	local session = sessions[player]
	if not session then
		return
	end
	local isRepeat = typeof(payload) == "table"
		and typeof(payload.requestId) == "string"
		and session.replies[payload.requestId] ~= nil
	local phaseBefore = session.state.phase
	local reply, effect = OpeningStates.handleRequest(session, payload)
	local reachedHandoff = phaseBefore ~= "handoff" and session.state.phase == "handoff"

	if effect == "createProfile" then
		local ok, err = pcall(SaveGateway.createProfile, player.UserId)
		if not ok then
			-- Cannot happen while the state machine holds (New Game needs a successful load that
			-- found no save). VS-04 must write before confirming once saves are real.
			warn(`[Opening] {describe(player)}: profile creation failed: {err}`)
		end
	end

	local action = if typeof(payload) == "table" then tostring(payload.action) else typeof(payload)
	if action ~= "sync" then
		local choice = if typeof(payload) == "table" and payload.choice
			then ` {tostring(payload.choice)}`
			else ""
		local outcome = if isRepeat
			then "repeated requestId, ignored"
			elseif reply.accepted then `accepted -> {reply.phase} (v{reply.stateVersion})`
			else `rejected ({reply.reason})`
		print(`[Opening] {describe(player)}: {action}{choice} {outcome}`)
	end

	push(player, reply)

	if effect == "startLoad" then
		startLoad(player)
	end
	if reachedHandoff and player.Character == nil then
		-- Exactly once: only the request that moved the state into handoff gets here.
		player:LoadCharacter()
	end
end)

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(onPlayerRemoving)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end
