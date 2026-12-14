--!strict
-- Runs in ReplicatedFirst, before anything else on the client, so the loading screen covers the
-- view from the first frame (no flash of the unfinished world). It only draws; the title
-- controller (StarterPlayerScripts.Client.Opening.TitleController) takes over this ScreenGui.
--
-- Placeholder visuals on purpose: UI-01 rebuilds them from the shared interface system.

local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local TweenService = game:GetService("TweenService")

local COVER_NAME = "OpeningCover"
local LOADING_TEXT = "Getting your shop ready…"

local player = Players.LocalPlayer :: Player
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = COVER_NAME
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 100
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local backdrop = Instance.new("Frame")
backdrop.Name = "Backdrop"
backdrop.Size = UDim2.fromScale(1, 1)
backdrop.BackgroundColor3 = Color3.fromRGB(40, 30, 36)
backdrop.BorderSizePixel = 0
backdrop.Active = true -- swallows clicks and touches meant for the world
backdrop.Parent = gui

local loadingView = Instance.new("Frame")
loadingView.Name = "LoadingView"
loadingView.Size = UDim2.fromScale(1, 1)
loadingView.BackgroundTransparency = 1
loadingView.Parent = backdrop

local label = Instance.new("TextLabel")
label.Name = "Message"
label.AnchorPoint = Vector2.new(0.5, 0.5)
label.Position = UDim2.fromScale(0.5, 0.46)
label.Size = UDim2.new(0.8, 0, 0, 40)
label.BackgroundTransparency = 1
label.Font = Enum.Font.GothamMedium
label.TextScaled = true
label.TextColor3 = Color3.fromRGB(250, 240, 235)
label.Text = LOADING_TEXT
label.Parent = loadingView

local sizeLimit = Instance.new("UITextSizeConstraint")
sizeLimit.MaxTextSize = 32
sizeLimit.Parent = label

-- Indeterminate progress: a short bar that keeps sliding across a track. Never a percentage.
local track = Instance.new("Frame")
track.Name = "Track"
track.AnchorPoint = Vector2.new(0.5, 0.5)
track.Position = UDim2.fromScale(0.5, 0.54)
track.Size = UDim2.new(0.3, 0, 0, 6)
track.BackgroundColor3 = Color3.fromRGB(90, 70, 80)
track.BorderSizePixel = 0
track.ClipsDescendants = true
track.Parent = loadingView

local runner = Instance.new("Frame")
runner.Name = "Runner"
runner.Size = UDim2.fromScale(0.3, 1)
runner.Position = UDim2.fromScale(-0.3, 0)
runner.BackgroundColor3 = Color3.fromRGB(255, 150, 190)
runner.BorderSizePixel = 0
runner.Parent = track

TweenService:Create(
	runner,
	TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1),
	{ Position = UDim2.fromScale(1, 0) }
):Play()

gui.Parent = playerGui
ReplicatedFirst:RemoveDefaultLoadingScreen()
