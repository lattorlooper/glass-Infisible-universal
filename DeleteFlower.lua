local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "VisualModeGUI"
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 200)
frame.Position = UDim2.new(0.5, -125, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Parent = gui
frame.Active = true
frame.Draggable = true

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundColor3 = Color3.fromRGB(60,60,60)
title.Text = "Visual Mode GUI"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Parent = frame

local function makeButton(text, pos)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.8,0,0,40)
	btn.Position = UDim2.new(0.1,0,0,pos)
	btn.BackgroundColor3 = Color3.fromRGB(0,170,255)
	btn.Text = text
	btn.TextColor3 = Color3.new(1,1,1)
	btn.TextScaled = true
	btn.Parent = frame
	return btn
end

local glassBtn = makeButton("Glass Mode", 60)
local invisibleBtn = makeButton("Invisible Mode", 110)
local resetBtn = makeButton("Reset World", 160)

-- FUNCTIONS
local function setGlass()
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.Material = Enum.Material.Glass
			obj.Transparency = 0.5
			obj.Reflectance = 0.15
		end
	end
end

local function setInvisible()
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.Transparency = 1
			obj.CanCollide = false
		end
	end
end

local function resetWorld()
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.Transparency = 0
			obj.CanCollide = true
			obj.Material = Enum.Material.Plastic
			obj.Reflectance = 0
		end
	end
end

glassBtn.MouseButton1Click:Connect(setGlass)
invisibleBtn.MouseButton1Click:Connect(setInvisible)
resetBtn.MouseButton1Click:Connect(resetWorld)
