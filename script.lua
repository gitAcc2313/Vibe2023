local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local MaterialService = game:GetService("MaterialService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local isSystemEnabled = true

-- 1. ПРИМЕНЯЕМ ГРАФИКУ И КАЧЕСТВО 2023 ГОДА
pcall(function()
	MaterialService.Use2022Materials = false
	Lighting.Technology = Enum.Technology.ShadowMap
	Lighting.Ambient = Color3.fromRGB(128, 128, 128)
	Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
	Lighting.Brightness = 2
	Lighting.ClockTime = 14

	local cc = Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or Instance.new("ColorCorrectionEffect", Lighting)
	cc.Brightness = 0.05
	cc.Contrast = 0.1
	cc.Saturation = 0.15
end)

-- 2. НАСТРОЙКА РАДИУСА SHIFT LOCK 2023
local CENTRAL_OFFSET = Vector3.new(0, 1.2, 0)
player.DevEnableMouseLock = true

RunService:BindToRenderStep("ModifyOrigShiftLock2023", Enum.RenderPriority.Camera.Value - 1, function()
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return end
	
	local isOrigShiftLocked = UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter
	
	if isOrigShiftLocked and isSystemEnabled then
		humanoid.CameraOffset = CENTRAL_OFFSET
	else
		if humanoid.CameraOffset ~= Vector3.new(0, 0, 0) then
			humanoid.CameraOffset = Vector3.new(0, 0, 0)
		end
	end
end)

-- 3. СОЗДАНИЕ ПЕРЕТАСКИВАЕМОГО МЕНЮ (UI)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Vibe2023Menu"
screenGui.ResetOnSpawn = false
local success, coreGui = pcall(function() return game:GetService("CoreGui") end)
screenGui.Parent = (success and coreGui) or player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 200, 0, 100)
mainFrame.Position = UDim2.new(0.5, -100, 0.5, -50)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 10)
frameCorner.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -30, 0, 30)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Vibe 2023 (MM2)"
titleLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.TextSize = 14
titleLabel.Parent = mainFrame

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 25, 0, 25)
closeButton.Position = UDim2.new(1, -30, 0, 5)
closeButton.BackgroundTransparency = 1
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(150, 150, 150)
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 16
closeButton.Parent = mainFrame

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(1, -20, 0, 45)
toggleButton.Position = UDim2.new(0, 10, 0, 40)
toggleButton.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
toggleButton.Text = "SHIFT 2023: ВКЛ"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Font = Enum.Font.GothamBold
toggleButton.TextSize = 14
toggleButton.BorderSizePixel = 0
toggleButton.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 6)
btnCorner.Parent = toggleButton

-- Логика кнопок
toggleButton.MouseButton1Click:Connect(function()
	isSystemEnabled = not isSystemEnabled
	if isSystemEnabled then
		toggleButton.Text = "SHIFT 2023: ВКЛ"
		TweenService:Create(toggleButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(46, 204, 113)}):Play()
	else
		toggleButton.Text = "SHIFT 2023: ВЫКЛ"
		TweenService:Create(toggleButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(231, 76, 60)}):Play()
	end
end)

closeButton.MouseButton1Click:Connect(function()
	mainFrame:Destroy()
end)

closeButton.MouseEnter:Connect(function() closeButton.TextColor3 = Color3.fromRGB(231, 76, 60) end)
closeButton.MouseLeave:Connect(function() closeButton.TextColor3 = Color3.fromRGB(150, 150, 150) end)
