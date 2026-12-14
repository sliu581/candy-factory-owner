--!strict
-- VS-00 dry run: prints the shared build marker on the server when a playtest starts.
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local BuildInfo = require(ReplicatedStorage.Shared.BuildInfo)

print(`[DryRun] server sees build marker: {BuildInfo.MARKER}`)
