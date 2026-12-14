--!strict
-- Unit tests for src/shared/Config/Environment.luau: the save guard and scenario switch.

local Environment = require("../src/shared/Config/Environment")
local TestKit = require("./TestKit")

local equal, truthy, isNil = TestKit.equal, TestKit.truthy, TestKit.isNil

return function(test: (string, () -> ()) -> ())
	test("VS-01 ships with real data stores disabled", function()
		equal(Environment.REAL_STORES_ENABLED, false)
	end)

	test("guard refuses real stores while disabled, even in the DEV experience", function()
		local ok, why = Environment.realStoresPermitted(Environment.DEV_UNIVERSE_ID, false)
		equal(ok, false)
		truthy(why, "reason")
	end)

	test("guard refuses real stores in any other experience", function()
		for _, gameId in { 0, 1, 123456, Environment.DEV_UNIVERSE_ID + 1 } do
			local ok = Environment.realStoresPermitted(gameId, true)
			equal(ok, false, `gameId {gameId}`)
		end
	end)

	test("guard allows real stores only in the DEV experience when enabled", function()
		local ok, why = Environment.realStoresPermitted(10787551656, true)
		equal(ok, true)
		isNil(why, "reason")
	end)

	test("store name carries environment and version", function()
		equal(Environment.PLAYER_DATA_STORE, "PlayerData_dev_v1")
	end)

	test("slow load stays below the load timeout", function()
		truthy(Environment.SLOW_LOAD_SECONDS < Environment.LOAD_TIMEOUT_SECONDS, "slow < timeout")
	end)

	test("scenario switch is ignored outside Studio", function()
		equal((Environment.resolveScenario(false, "failedLoad")), "fresh")
	end)

	test("each known scenario is honoured in Studio", function()
		for _, name in { "fresh", "returning", "failedLoad", "slowLoad" } do
			equal((Environment.resolveScenario(true, name)), name)
		end
	end)

	test("missing scenario means fresh, silently", function()
		local scenario, problem = Environment.resolveScenario(true, nil)
		equal(scenario, "fresh")
		isNil(problem, "problem")
	end)

	test("unknown scenario falls back to fresh with a warning", function()
		local scenario, problem = Environment.resolveScenario(true, "wipeEverything")
		equal(scenario, "fresh")
		truthy(problem, "problem")
	end)
end
