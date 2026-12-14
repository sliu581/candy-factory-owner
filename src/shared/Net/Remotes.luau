--!strict
-- Defines the opening's remote events once. The server creates them; clients wait for them.
--
--   OpeningRequest  client -> server  { requestId, action = "titleChoice" | "retryLoad" | "sync", choice? }
--   OpeningState    server -> client  { requestId?, accepted, reason?, profileStatus, isNewPlayer,
--                                       phase, choice?, stateVersion }
--
-- "sync" asks for the current state without changing it (used once when the client starts, so it
-- never misses the first state push).

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Remotes = {}

Remotes.FOLDER_NAME = "Remotes"
Remotes.OpeningRequest = "OpeningRequest"
Remotes.OpeningState = "OpeningState"

local NAMES = { Remotes.OpeningRequest, Remotes.OpeningState }

local function getFolder(): Folder
	if RunService:IsServer() then
		local existing = ReplicatedStorage:FindFirstChild(Remotes.FOLDER_NAME)
		if existing then
			return existing :: Folder
		end
		local folder = Instance.new("Folder")
		folder.Name = Remotes.FOLDER_NAME
		for _, name in NAMES do
			local remote = Instance.new("RemoteEvent")
			remote.Name = name
			remote.Parent = folder
		end
		folder.Parent = ReplicatedStorage
		return folder
	end
	return ReplicatedStorage:WaitForChild(Remotes.FOLDER_NAME) :: Folder
end

function Remotes.get(name: string): RemoteEvent
	local folder = getFolder()
	if RunService:IsServer() then
		return folder:FindFirstChild(name) :: RemoteEvent
	end
	return folder:WaitForChild(name) :: RemoteEvent
end

return Remotes
