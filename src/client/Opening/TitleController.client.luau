--!strict
-- Client side of the opening (VS-01): draws the title, failed-load and handoff screens in code,
-- sends the player's one choice, and shows whatever the server confirms. It decides nothing.
--
-- The loading screen itself is drawn first by ReplicatedFirst/LoadingCover; this script takes
-- over that ScreenGui. Placeholder visuals on purpose: UI-01 rebuilds them.

local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local OpeningStates =
	require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Opening"):WaitForChild("OpeningStates"))
local Remotes = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Net"):WaitForChild("Remotes"))
local OpeningSignals = require(script.Parent:WaitForChild("OpeningSignals"))

-- Copy (brief section 2). Design may change these strings freely.
local TEXT = {
	title = "Candy Factory Owner",
	newGame = "New Game",
	continue = "Continue",
	retry = "Retry",
	pending = "…",
	loadFailed = "We couldn't load your shop. Please try again.",
	handoff = {
		newGame = "New Game — test handoff reached.",
		continue = "Continue — test handoff reached.",
	},
}

local COLORS = {
	text = Color3.fromRGB(250, 240, 235),
	button = Color3.fromRGB(255, 150, 190),
	buttonText = Color3.fromRGB(40, 30, 36),
	buttonPending = Color3.fromRGB(150, 120, 135),
}

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local cover = playerGui:WaitForChild("OpeningCover") :: ScreenGui
local backdrop = cover:WaitForChild("Backdrop") :: Frame
local loadingView = backdrop:WaitForChild("LoadingView") :: Frame

local requestRemote = Remotes.get(Remotes.OpeningRequest)
local stateRemote = Remotes.get(Remotes.OpeningState)

--------------------------------------------------------------------------------------------------
-- Controls: no movement or camera input until the handoff. (The server also spawns no character
-- before the handoff; this covers the camera and any character that already exists.)

local camera = workspace.CurrentCamera

local function setControlsEnabled(enabled: boolean)
	camera.CameraType = if enabled then Enum.CameraType.Custom else Enum.CameraType.Scriptable
	task.spawn(function()
		local playerScripts = player:WaitForChild("PlayerScripts")
		local moduleScript = playerScripts:WaitForChild("PlayerModule", 10)
		if not moduleScript then
			warn("[Opening] PlayerModule not found; movement lock relies on the server")
			return
		end
		local controls = (require(moduleScript :: ModuleScript) :: any):GetControls()
		if enabled then
			controls:Enable()
		else
			controls:Disable()
		end
	end)
end

setControlsEnabled(false)

--------------------------------------------------------------------------------------------------
-- Screens (placeholder visuals, built in code)

local function makeText(name: string, text: string, posY: number, height: number, maxSize: number): TextLabel
	local label = Instance.new("TextLabel")
	label.Name = name
	label.AnchorPoint = Vector2.new(0.5, 0.5)
	label.Position = UDim2.fromScale(0.5, posY)
	label.Size = UDim2.new(0.8, 0, 0, height)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamBold
	label.TextScaled = true
	label.TextColor3 = COLORS.text
	label.Text = text
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = maxSize
	limit.Parent = label
	return label
end

local function makeButton(name: string, posY: number): TextButton
	local button = Instance.new("TextButton")
	button.Name = name
	button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.Position = UDim2.fromScale(0.5, posY)
	button.Size = UDim2.fromOffset(240, 56)
	button.BackgroundColor3 = COLORS.button
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamBold
	button.TextSize = 24
	button.TextColor3 = COLORS.buttonText
	button.Selectable = true
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 12)
	corner.Parent = button
	return button
end

local function makeView(name: string): Frame
	local view = Instance.new("Frame")
	view.Name = name
	view.Size = UDim2.fromScale(1, 1)
	view.BackgroundTransparency = 1
	view.Visible = false
	view.Parent = backdrop
	return view
end

local titleView = makeView("TitleView")
makeText("Title", TEXT.title, 0.4, 64, 56).Parent = titleView
local titleButton = makeButton("TitleButton", 0.58)
titleButton.Parent = titleView

local failedView = makeView("FailedView")
makeText("Message", TEXT.loadFailed, 0.44, 40, 30).Parent = failedView
local retryButton = makeButton("RetryButton", 0.58)
retryButton.Text = TEXT.retry
retryButton.Parent = failedView

-- The handoff label sits outside the backdrop so it stays visible once the backdrop is gone.
local handoffLabel = makeText("HandoffLabel", "", 0.08, 32, 24)
handoffLabel.TextStrokeTransparency = 0.4
handoffLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
handoffLabel.Visible = false
handoffLabel.Parent = cover

--------------------------------------------------------------------------------------------------
-- State

local shownVersion = 0
local shownPhase: OpeningStates.Phase? = nil
local titleChoice: OpeningStates.Choice = "newGame"
local pendingRequestId: string? = nil
local requestCounter = 0

local function nextRequestId(): string
	requestCounter += 1
	return `{player.UserId}-{requestCounter}`
end

local function setButtonIdle(button: TextButton, text: string)
	button.Text = text
	button.Active = true
	button.AutoButtonColor = true
	button.BackgroundColor3 = COLORS.button
end

local function setButtonPending(button: TextButton)
	button.Text = TEXT.pending
	button.Active = false
	button.AutoButtonColor = false
	button.BackgroundColor3 = COLORS.buttonPending
end

local function focus(button: TextButton?)
	GuiService.SelectedObject = button
end

-- Sends one request and puts its button in the pending state. Further presses do nothing until
-- the server answers, so repeated clicks never restart a transition.
local function send(button: TextButton, payload: { [string]: any })
	if pendingRequestId ~= nil or not button.Active then
		return
	end
	local requestId = nextRequestId()
	pendingRequestId = requestId
	setButtonPending(button)
	payload.requestId = requestId
	requestRemote:FireServer(payload)
end

local function onTitlePressed()
	if shownPhase == "title" then
		send(titleButton, { action = "titleChoice", choice = titleChoice })
	end
end

local function onRetryPressed()
	if shownPhase == "loadFailed" then
		send(retryButton, { action = "retryLoad" })
	end
end

titleButton.Activated:Connect(onTitlePressed)
retryButton.Activated:Connect(onRetryPressed)

-- Keyboard Enter presses the visible button. Gamepad A works through GUI selection. Gamepad B
-- is swallowed here: VS-01 has no panel to close, and Back must never reset or quit.
local CONFIRM_ACTION = "OpeningConfirm"
local BACK_ACTION = "OpeningBack"

ContextActionService:BindAction(CONFIRM_ACTION, function(_, inputState)
	if inputState == Enum.UserInputState.Begin then
		if shownPhase == "title" then
			onTitlePressed()
		elseif shownPhase == "loadFailed" then
			onRetryPressed()
		end
	end
	return Enum.ContextActionResult.Sink
end, false, Enum.KeyCode.Return, Enum.KeyCode.KeypadEnter)

ContextActionService:BindAction(BACK_ACTION, function()
	return Enum.ContextActionResult.Sink
end, false, Enum.KeyCode.ButtonB)

local function render(reply: OpeningStates.Reply)
	local phaseChanged = reply.phase ~= shownPhase
	shownVersion = reply.stateVersion
	shownPhase = reply.phase
	pendingRequestId = nil

	loadingView.Visible = reply.phase == "loading"
	titleView.Visible = reply.phase == "title"
	failedView.Visible = reply.phase == "loadFailed"

	if reply.phase == "loading" then
		focus(nil)
		if phaseChanged then
			OpeningSignals.LoadingStarted:Fire()
		end
	elseif reply.phase == "title" then
		titleChoice = if reply.isNewPlayer then "newGame" else "continue"
		setButtonIdle(titleButton, if reply.isNewPlayer then TEXT.newGame else TEXT.continue)
		focus(titleButton)
		if phaseChanged then
			OpeningSignals.TitleShown:Fire(reply.isNewPlayer)
		end
	elseif reply.phase == "loadFailed" then
		setButtonIdle(retryButton, TEXT.retry)
		focus(retryButton)
		if phaseChanged then
			OpeningSignals.LoadFailed:Fire()
		end
	elseif reply.phase == "handoff" then
		focus(nil)
		backdrop.Visible = false
		local choice = reply.choice or titleChoice
		handoffLabel.Text = TEXT.handoff[choice]
		handoffLabel.Visible = true
		ContextActionService:UnbindAction(CONFIRM_ACTION)
		ContextActionService:UnbindAction(BACK_ACTION)
		setControlsEnabled(true)
		if phaseChanged then
			OpeningSignals.TitleChoiceMade:Fire(choice)
			OpeningSignals.HandoffReached:Fire(choice)
		end
	end
end

stateRemote.OnClientEvent:Connect(function(reply: OpeningStates.Reply)
	if typeof(reply) ~= "table" or typeof(reply.stateVersion) ~= "number" then
		return
	end
	if OpeningStates.isNewer(shownVersion, reply) then
		render(reply)
	elseif reply.requestId ~= nil and reply.requestId == pendingRequestId and not reply.accepted then
		-- Rejected without a state change: give the button back.
		pendingRequestId = nil
		if shownPhase == "title" then
			setButtonIdle(titleButton, if titleChoice == "newGame" then TEXT.newGame else TEXT.continue)
		elseif shownPhase == "loadFailed" then
			setButtonIdle(retryButton, TEXT.retry)
		end
	end
end)

-- Ask for the current state once, so a state pushed before this script started is never missed.
requestRemote:FireServer({ requestId = nextRequestId(), action = "sync" })
