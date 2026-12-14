--!strict
-- Unit test runner. From the repository folder: lune run tests/run
-- Exits with code 1 if any test fails.

local process = require("@lune/process")

local TestKit = require("./TestKit")

local specs = {
	{ name = "OpeningStates", spec = require("./OpeningStates.spec") },
	{ name = "Environment", spec = require("./Environment.spec") },
}

local passed, failed = 0, 0
for _, entry in specs do
	for _, case in TestKit.collect(entry.spec) do
		local ok, err = pcall(case.fn)
		if ok then
			passed += 1
		else
			failed += 1
			print(`FAIL  {entry.name} > {case.name}\n      {err}`)
		end
	end
end

print(`{passed} passed, {failed} failed`)
process.exit(if failed == 0 then 0 else 1)
