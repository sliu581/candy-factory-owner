--!strict
-- Minimal test helpers for Lune. Each spec file returns a function(test) that registers cases.

local TestKit = {}

export type Case = { name: string, fn: () -> () }

local function show(value: any): string
	if typeof(value) == "string" then
		return string.format("%q", value)
	end
	return tostring(value)
end

function TestKit.equal(actual: any, expected: any, label: string?)
	if actual ~= expected then
		error(`{label or "value"}: expected {show(expected)}, got {show(actual)}`, 2)
	end
end

function TestKit.truthy(value: any, label: string?)
	if not value then
		error(`{label or "value"}: expected truthy, got {show(value)}`, 2)
	end
end

function TestKit.isNil(value: any, label: string?)
	if value ~= nil then
		error(`{label or "value"}: expected nil, got {show(value)}`, 2)
	end
end

function TestKit.collect(spec: (test: (string, () -> ()) -> ()) -> ()): { Case }
	local cases: { Case } = {}
	spec(function(name, fn)
		table.insert(cases, { name = name, fn = fn })
	end)
	return cases
end

return TestKit
