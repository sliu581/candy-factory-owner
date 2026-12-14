--!strict
-- VS-00 dry run: prints the shared build marker on each client when a playtest starts.
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local BuildInfo = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("BuildInfo"))

print(`[DryRun] client sees build marker: {BuildInfo.MARKER}`)
