--  Lunar Boombox  |  Client side -- no one else can hear it --

-- Persistent Boombox GUI Script (StarterPlayerScripts)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- === VARIABLES ===
local isPlaying = false
local loopEnabled = false
local globalEnabled = true
local volume = 0.7
local currentSound = nil

-- === CREATE GUI (Only once) ===
local playerGui = player:WaitForChild("PlayerGui")
local screenGui = playerGui:FindFirstChild("BoomboxGUI")
if screenGui then
    screenGui:Destroy()
end

screenGui = Instance.new("ScreenGui")
screenGui.Name = "BoomboxGUI"
screenGui.Parent = playerGui

-- === MAIN FRAME ===
local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 350, 0, 450)
mainFrame.Position = UDim2.new(1, -360, 0.5, -225)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
local mainCorner = Instance.new("UICorner", mainFrame)
mainCorner.CornerRadius = UDim.new(0, 15)

-- === TITLE ===
local titleLabel = Instance.new("TextLabel", mainFrame)
titleLabel.Size = UDim2.new(1,0,0,50)
titleLabel.Position = UDim2.new(0,0,0,15)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "BOOMBOX"
titleLabel.TextColor3 = Color3.fromRGB(0,255,136)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold

local subtitleLabel = Instance.new("TextLabel", mainFrame)
subtitleLabel.Size = UDim2.new(1,0,0,20)
subtitleLabel.Position = UDim2.new(0,0,0,55)
subtitleLabel.BackgroundTransparency = 1
subtitleLabel.Text = "SCRIPT"
subtitleLabel.TextColor3 = Color3.fromRGB(136,136,136)
subtitleLabel.TextScaled = true
subtitleLabel.Font = Enum.Font.Gotham

-- === MUSIC INPUT ===
local textboxBg = Instance.new("Frame", mainFrame)
textboxBg.Size = UDim2.new(1,-30,0,50)
textboxBg.Position = UDim2.new(0,15,0,90)
textboxBg.BackgroundColor3 = Color3.fromRGB(45,45,45)
local textboxCorner = Instance.new("UICorner", textboxBg)
textboxCorner.CornerRadius = UDim.new(0,10)

local musicTextbox = Instance.new("TextBox", textboxBg)
musicTextbox.Size = UDim2.new(1,-20,1,-20)
musicTextbox.Position = UDim2.new(0,10,0,10)
musicTextbox.BackgroundTransparency = 1
musicTextbox.PlaceholderText = "Enter audio ID..."
musicTextbox.TextColor3 = Color3.fromRGB(255,255,255)
musicTextbox.PlaceholderColor3 = Color3.fromRGB(200,200,200)
musicTextbox.TextScaled = true
musicTextbox.Font = Enum.Font.Gotham
musicTextbox.ClearTextOnFocus = true

-- === PLAY/STOP BUTTON ===
local playButtonBg = Instance.new("Frame", mainFrame)
playButtonBg.Size = UDim2.new(0,120,0,50)
playButtonBg.Position = UDim2.new(0.5,-60,0,160)
playButtonBg.BackgroundColor3 = Color3.fromRGB(0,255,136)
local playCorner = Instance.new("UICorner", playButtonBg)
playCorner.CornerRadius = UDim.new(0,25)

local playButton = Instance.new("TextButton", playButtonBg)
playButton.Size = UDim2.new(1,0,1,0)
playButton.BackgroundTransparency = 1
playButton.Text = "▶ PLAY"
playButton.TextColor3 = Color3.fromRGB(0,0,0)
playButton.TextScaled = true
playButton.Font = Enum.Font.GothamBold

-- === LOOP BUTTON ===
local loopButton = Instance.new("TextButton", mainFrame)
loopButton.Size = UDim2.new(0,100,0,35)
loopButton.Position = UDim2.new(0.05,0,0,220)
loopButton.Text = "Loop: OFF"
loopButton.TextScaled = true
loopButton.Font = Enum.Font.Gotham
loopButton.BackgroundColor3 = Color3.fromRGB(45,45,45)
loopButton.TextColor3 = Color3.fromRGB(255,255,255)
local loopCorner = Instance.new("UICorner", loopButton)
loopCorner.CornerRadius = UDim.new(0,10)

-- === GLOBAL BUTTON ===
local globalButton = Instance.new("TextButton", mainFrame)
globalButton.Size = UDim2.new(0,100,0,35)
globalButton.Position = UDim2.new(0.55,0,0,220)
globalButton.Text = "Global: ON"
globalButton.TextScaled = true
globalButton.Font = Enum.Font.Gotham
globalButton.BackgroundColor3 = Color3.fromRGB(45,45,45)
globalButton.TextColor3 = Color3.fromRGB(255,255,255)
local globalCorner = Instance.new("UICorner", globalButton)
globalCorner.CornerRadius = UDim.new(0,10)

-- === VOLUME SLIDER ===
local volumeLabel = Instance.new("TextLabel", mainFrame)
volumeLabel.Size = UDim2.new(0.6,0,0,25)
volumeLabel.Position = UDim2.new(0,15,0,270)
volumeLabel.BackgroundTransparency = 1
volumeLabel.Text = "Volume: 70"
volumeLabel.TextColor3 = Color3.fromRGB(0,255,136)
volumeLabel.TextScaled = true
volumeLabel.Font = Enum.Font.GothamBold
volumeLabel.TextXAlignment = Enum.TextXAlignment.Left

local sliderBg = Instance.new("Frame", mainFrame)
sliderBg.Size = UDim2.new(1,-30,0,25)
sliderBg.Position = UDim2.new(0,15,0,300)
sliderBg.BackgroundColor3 = Color3.fromRGB(45,45,45)
local sliderCorner = Instance.new("UICorner", sliderBg)
sliderCorner.CornerRadius = UDim.new(0,12)

local sliderFill = Instance.new("Frame", sliderBg)
sliderFill.Size = UDim2.new(volume,0,1,0)
sliderFill.BackgroundColor3 = Color3.fromRGB(0,255,136)
local fillCorner = Instance.new("UICorner", sliderFill)
fillCorner.CornerRadius = UDim.new(0,12)

-- === STATUS LABEL ===
local statusLabel = Instance.new("TextLabel", mainFrame)
statusLabel.Size = UDim2.new(1,-30,0,30)
statusLabel.Position = UDim2.new(0,15,0,340)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Ready to play music..."
statusLabel.TextColor3 = Color3.fromRGB(136,136,136)
statusLabel.TextScaled = true
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextXAlignment = Enum.TextXAlignment.Left

-- === FUNCTIONS ===
local function stopMusic()
	if currentSound then
		currentSound:Stop()
		currentSound:Destroy()
		currentSound = nil
	end
	isPlaying = false
	playButton.Text = "▶ PLAY"
	statusLabel.Text = "Stopped"
	statusLabel.TextColor3 = Color3.fromRGB(136,136,136)
end

-- Volume slider functionality
sliderBg.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		local conn
		conn = UserInputService.InputChanged:Connect(function(move)
			if move.UserInputType == Enum.UserInputType.MouseMovement then
				local mouseX = move.Position.X - sliderBg.AbsolutePosition.X
				local percent = math.clamp(mouseX / sliderBg.AbsoluteSize.X,0,1)
				sliderFill.Size = UDim2.new(percent,0,1,0)
				volume = percent
				volumeLabel.Text = "Volume: "..math.floor(volume*100)
				if currentSound then
					currentSound.Volume = volume
				end
			end
		end)
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				conn:Disconnect()
			end
		end)
	end
end)

-- Loop toggle
loopButton.MouseButton1Click:Connect(function()
	loopEnabled = not loopEnabled
	loopButton.Text = "Loop: "..(loopEnabled and "ON" or "OFF")
	if currentSound then
		currentSound.Looped = loopEnabled
	end
end)

-- Global toggle
globalButton.MouseButton1Click:Connect(function()
	globalEnabled = not globalEnabled
	globalButton.Text = "Global: "..(globalEnabled and "ON" or "OFF")
end)

-- Play/Stop button logic
playButton.MouseButton1Click:Connect(function()
	local musicId = musicTextbox.Text
	if musicId == "" or not tonumber(musicId) then
		statusLabel.Text = "Invalid Audio ID!"
		statusLabel.TextColor3 = Color3.fromRGB(255,102,102)
		return
	end

	if isPlaying then
		-- Only stop if already playing
		stopMusic()
		return
	end

	-- Start new audio
	isPlaying = true
	playButton.Text = "⏹ STOP"

	currentSound = Instance.new("Sound")
	currentSound.SoundId = "rbxassetid://"..musicId
	currentSound.Volume = volume
	currentSound.Looped = loopEnabled

	if globalEnabled then
		currentSound.Parent = workspace
	else
		currentSound.Parent = player:WaitForChild("PlayerGui")
	end

	currentSound:Play()
	statusLabel.Text = "Now playing: "..musicId
	statusLabel.TextColor3 = Color3.fromRGB(0,255,136)

	currentSound.Ended:Connect(function()
		if not loopEnabled then
			stopMusic()
		end
	end)
end)

-- Stop music on death but keep GUI
player.CharacterAdded:Connect(function(char)
	stopMusic()
end)
