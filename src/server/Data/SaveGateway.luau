--!strict
-- The only door to player saves.
--
-- VS-01: an in-memory store only. Real data stores are never opened (Studio API access stays OFF
-- until VS-04), and the guard below refuses them anywhere but the DEV experience. Consequence:
-- VS-01 does not prove that saves persist between sessions; that proof belongs to VS-04.
--
-- Rules kept here: never save after a failed load; never overwrite an existing profile.

local RunService = game:GetService("RunService")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Environment = require(ReplicatedStorage.Shared.Config.Environment)

local SaveGateway = {}

export type LoadResult = { ok: boolean, hasSave: boolean? }

type Profile = { schemaVersion: number, createdAt: number }

local PROFILE_SCHEMA_VERSION = 1

local memoryStore: { [number]: Profile } = {}
-- true only while the most recent load for that player succeeded.
local lastLoadSucceeded: { [number]: boolean } = {}
-- Increments on every load and on every abandoned load, so a late result cannot count.
local loadAttempt: { [number]: number } = {}
local writeCount = 0

local function devSettings(): Instance?
	return ServerStorage:FindFirstChild(Environment.DEV_SETTINGS_NAME)
end

local function currentScenario(): string
	local settings = devSettings()
	local value = if settings then settings:GetAttribute(Environment.SCENARIO_ATTRIBUTE) else nil
	local scenario, problem = Environment.resolveScenario(RunService:IsStudio(), value)
	if problem then
		warn(`[SaveGateway] {problem}`)
	end
	return scenario
end

local function recordWrite()
	writeCount += 1
	local settings = devSettings()
	if settings and RunService:IsStudio() then
		settings:SetAttribute(Environment.WRITE_COUNT_ATTRIBUTE, writeCount)
	end
end

do
	local permitted, why = Environment.realStoresPermitted(game.GameId, Environment.REAL_STORES_ENABLED)
	if Environment.REAL_STORES_ENABLED and not permitted then
		warn(`[SaveGateway] REFUSING real data stores: {why}. Using the in-memory store instead.`)
	else
		print(`[SaveGateway] in-memory store only ({why or "permitted"})`)
	end
	local settings = devSettings()
	if settings and RunService:IsStudio() then
		settings:SetAttribute(Environment.WRITE_COUNT_ATTRIBUTE, 0)
	end
end

-- Loads a player's profile. Yields. Errors if the load fails; the caller treats an error or a
-- timeout as a failed load.
function SaveGateway.load(userId: number): LoadResult
	lastLoadSucceeded[userId] = false
	local attempt = (loadAttempt[userId] or 0) + 1
	loadAttempt[userId] = attempt
	local scenario = currentScenario()
	print(`[SaveGateway] load user {userId}, scenario {scenario}`)

	if scenario == "failedLoad" then
		error("simulated load failure (scenario failedLoad)")
	end
	if scenario == "slowLoad" then
		task.wait(Environment.SLOW_LOAD_SECONDS)
	end

	if loadAttempt[userId] ~= attempt then
		-- Given up on (timeout) or superseded by a newer load while this one was waiting.
		error("load abandoned")
	end
	lastLoadSucceeded[userId] = true
	if scenario == "returning" then
		-- Test profile; seeding it is not a player write.
		if not memoryStore[userId] then
			memoryStore[userId] = { schemaVersion = PROFILE_SCHEMA_VERSION, createdAt = 0 }
		end
		return { ok = true, hasSave = true }
	end
	return { ok = true, hasSave = memoryStore[userId] ~= nil }
end

-- Creates a new profile after a successful load found none. Errors instead of writing if the last
-- load did not succeed or a profile already exists.
function SaveGateway.createProfile(userId: number)
	if lastLoadSucceeded[userId] ~= true then
		error(`refusing to write for user {userId}: the last load did not succeed`)
	end
	if memoryStore[userId] then
		error(`refusing to overwrite the existing profile of user {userId}`)
	end
	memoryStore[userId] = { schemaVersion = PROFILE_SCHEMA_VERSION, createdAt = os.time() }
	recordWrite()
	print(`[SaveGateway] created profile for user {userId} (in-memory, write #{writeCount})`)
end

-- Marks a load as failed (used when the caller gives up on a load after a timeout).
function SaveGateway.markLoadFailed(userId: number)
	lastLoadSucceeded[userId] = false
	loadAttempt[userId] = (loadAttempt[userId] or 0) + 1
end

function SaveGateway.getWriteCount(): number
	return writeCount
end

-- Called when a player leaves. The in-memory profile stays for the life of this server.
function SaveGateway.release(userId: number)
	lastLoadSucceeded[userId] = nil
	-- Abandon any load still waiting; loadAttempt is never reset, so a quick rejoin cannot match it.
	loadAttempt[userId] = (loadAttempt[userId] or 0) + 1
end

return SaveGateway
