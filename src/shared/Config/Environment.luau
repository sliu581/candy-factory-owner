--!strict
-- Environment facts and dev switches. Pure data and pure functions: unit-tested with Lune.
-- See docs/ARCHITECTURE.md "Data safety".

local Environment = {}

-- The one DEV experience (docs/DECISIONS.md, 2026-12-14). Real data stores may only ever be
-- opened here.
Environment.DEV_UNIVERSE_ID = 10787551656
Environment.DEV_PLACE_ID = 93606170392212

-- Store names carry environment and version.
Environment.PLAYER_DATA_STORE = "PlayerData_dev_v1"

-- VS-01 never opens a real data store: Studio API access stays OFF until VS-04 (decision
-- 2026-12-14). VS-04 flips this to true after access is switched on in the DEV experience only.
Environment.REAL_STORES_ENABLED = false

-- Dev-only switches live as attributes on ServerStorage.DevSettings (created by Rojo, see
-- default.project.json). They are ignored outside Studio.
Environment.DEV_SETTINGS_NAME = "DevSettings"
Environment.SCENARIO_ATTRIBUTE = "Scenario"
Environment.WRITE_COUNT_ATTRIBUTE = "WriteCount"
Environment.DEFAULT_SCENARIO = "fresh"
Environment.SCENARIOS = table.freeze({
	fresh = true, -- load succeeds, no save: New Game
	returning = true, -- load succeeds, a save exists: Continue
	failedLoad = true, -- load errors: Retry
	slowLoad = true, -- load succeeds after SLOW_LOAD_SECONDS, no save
})
Environment.SLOW_LOAD_SECONDS = 8

-- A load that takes longer than this counts as failed. Must stay above SLOW_LOAD_SECONDS.
Environment.LOAD_TIMEOUT_SECONDS = 20

-- The save guard. Returns whether real data stores may be opened, and why not.
function Environment.realStoresPermitted(gameId: number, enabled: boolean): (boolean, string?)
	if not enabled then
		return false, "real data stores are disabled until VS-04"
	end
	if gameId ~= Environment.DEV_UNIVERSE_ID then
		return false, `experience {gameId} is not the DEV experience {Environment.DEV_UNIVERSE_ID}`
	end
	return true, nil
end

-- Picks the test scenario. Outside Studio the switch is ignored and every load is real-shaped
-- ("fresh" against the in-memory store in VS-01).
function Environment.resolveScenario(isStudio: boolean, attributeValue: any): (string, string?)
	if not isStudio then
		return Environment.DEFAULT_SCENARIO, nil
	end
	if attributeValue == nil then
		return Environment.DEFAULT_SCENARIO, nil
	end
	if
		typeof(attributeValue) == "string"
		and (Environment.SCENARIOS :: { [string]: boolean })[attributeValue]
	then
		return attributeValue, nil
	end
	return Environment.DEFAULT_SCENARIO, `unknown scenario {tostring(attributeValue)}; using fresh`
end

return Environment
