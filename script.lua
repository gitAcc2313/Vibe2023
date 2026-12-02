local P, CanUse, DBomb, HandTool = game.Players.LocalPlayer, true, nil, nil
local M = P:GetMouse()
_G.BT, _G.BC = 2, Color3.fromRGB(255, 180, 50)

-- Возвращена старая удобная форма прямоугольника, но с неоновым свечением
local function BuildC4()
  local Main = Instance.new("Part")
  Main.Name = "Handle"
  Main.Size = Vector3.new(1.8, 0.7, 1.2) -- Твоя любимая форма для прыжков
  Main.Color = _G.BC
  Main.Material = Enum.Material.Neon -- Неоновое свечение как в MM2
  Main.CanCollide = true
  return Main
end

local function UpdColors()
  if HandTool and HandTool:FindFirstChild("Handle") then HandTool.Handle.Color = _G.BC end
  local b = P.Backpack:FindFirstChild("Gold C4 Bomb")
  if b and b:FindFirstChild("Handle") then b.Handle.Color = _G.BC end
  if DBomb then DBomb.Color = _G.BC end
end

local old = game:GetService("CoreGui"):FindFirstChild("ZH") or P.PlayerGui:FindFirstChild("ZH")
if old then old:Destroy() end
local sg = Instance.new("ScreenGui", game:GetService("CoreGui") or P.PlayerGui) sg.Name = "ZH"

local Z = Instance.new("TextButton", sg)
Z.Size, Z.Position, Z.Text, Z.TextColor3, Z.Font, Z.TextSize, Z.Visible, Z.Draggable = UDim2.new(0,40,0,40), UDim2.new(0,10,0.5,-20), "Z", Color3.new(1,0.8,0), 4, 22, false, true
Instance.new("UICorner", Z)

local f = Instance.new("Frame", sg)
f.Size, f.Position, f.BackgroundColor3, f.Draggable, f.Active = UDim2.new(0,300,0,250), UDim2.new(0.5,-150,0.4,-125), Color3.fromRGB(25,25,25), true, true
Instance.new("UICorner", f)

local fCorner = Instance.new("UICorner", f) fCorner.CornerRadius = UDim.new(0, 8)

local h = Instance.new("Frame", f) h.Size, h.BackgroundColor3 = UDim2.new(1,0,0,30), Color3.fromRGB(35,35,35)
local hCorner = Instance.new("UICorner", h) hCorner.CornerRadius = UDim.new(0, 8)

local t = Instance.new("TextLabel", h) t.Size, t.Text, t.TextColor3, t.Font, t.TextSize = UDim2.new(0.5,0,1,0), " ★ Zagir Hub", Color3.new(1,0.8,0), 4, 16
local x = Instance.new("TextButton", h) x.Size, x.Position, x.Text, x.TextColor3, x.BackgroundTransparency = UDim2.new(0,35,1,0), UDim2.new(1,-35,0,0), "✕", Color3.new(1,1,1), 1
x.MouseButton1Click:Connect(function() sg:Destroy() end)

local m = Instance.new("TextButton", h) m.Size, m.Position, m.Text, m.TextColor3, m.BackgroundTransparency = UDim2.new(0,35,1,0), UDim2.new(1,-70,0,0), "–", Color3.new(1,1,1), 1
m.MouseButton1Click:Connect(function() f.Visible, Z.Visible = false, true end)
Z.MouseButton1Click:Connect(function() f.Visible, Z.Visible = true, false end)

local tabs = Instance.new("Frame", f) tabs.Size, tabs.Position, tabs.BackgroundColor3 = UDim2.new(1,0,0,25), UDim2.new(0,0,0,30), Color3.fromRGB(30,30,30)

local bombPage = Instance.new("Frame", f) bombPage.Size, bombPage.Position, bombPage.BackgroundTransparency = UDim2.new(1,0,1,-55), UDim2.new(0,0,0,55), 1
local animPage = Instance.new("Frame", f) animPage.Size, animPage.Position, animPage.BackgroundTransparency, animPage.Visible = UDim2.new(1,0,1,-55), UDim2.new(0,0,0,55), 1, false

local bTab = Instance.new("TextButton", tabs) bTab.Size, bTab.Text, bTab.TextColor3, bTab.BackgroundColor3, bTab.BorderSizePixel = UDim2.new(0.5,0,1,0), "C4 Bomb", Color3.new(1,1,1), Color3.fromRGB(40,40,40), 0
local aTab = Instance.new("TextButton", tabs) aTab.Size, aTab.Position, aTab.Text, aTab.TextColor3, aTab.BackgroundColor3, aTab.BorderSizePixel = UDim2.new(0.5,0,1,0), UDim2.new(0.5,0,0,0), "Animazioni", Color3.new(0.7,0.7,0.7), Color3.fromRGB(30,30,30), 0

bTab.MouseButton1Click:Connect(function()
  bombPage.Visible, animPage.Visible = true, false
  bTab.BackgroundColor3, aTab.BackgroundColor3 = Color3.fromRGB(40,40,40), Color3.fromRGB(30,30,30)
  bTab.TextColor3, aTab.TextColor3 = Color3.new(1,1,1), Color3.new(0.7,0.7,0.7)
end)aTab.MouseButton1Click:Connect(function()
  bombPage.Visible, animPage.Visible = false, true
  bTab.BackgroundColor3, aTab.BackgroundColor3 = Color3.fromRGB(30,30,30), Color3.fromRGB(40,40,40)
  bTab.TextColor3, aTab.TextColor3 = Color3.new(0.7,0.7,0.7), Color3.new(1,1,1)
end)local inp = Instance.new("TextBox", bombPage) inp.Size, inp.Position, inp.Text, inp.BackgroundColor3, inp.TextColor3 = UDim2.new(0,80,0,25), UDim2.new(0,15,0,15), "2", Color3.fromRGB(45,45,45), Color3.new(1,1,1)
local lbl = Instance.new("TextLabel", bombPage) lbl.Size, lbl.Position, lbl.Text, lbl.TextColor3, lbl.BackgroundTransparency = UDim2.new(0,180,0,25), UDim2.new(0,105,0,15), "← Tempo di ricarica (s)", Color3.new(0.8,0.8,0.8), 1

local cf = Instance.new("Frame", bombPage) cf.Size, cf.Position, cf.BackgroundTransparency = UDim2.new(1,-30,0,30), UDim2.new(0,15,0,55), 1

-- Палитра сочных, неоновых оттенков прямо как в MM2 эффектах
local clrs = {
  Color3.fromRGB(255, 0, 50),   -- Насыщенный красный
  Color3.fromRGB(0, 255, 100),  -- Яркий салатово-зеленый
  Color3.fromRGB(0, 100, 255),  -- Глубокий синий неоновый
  Color3.fromRGB(255, 210, 0),  -- Золотисто-желтый
  Color3.fromRGB(255, 255, 255),-- Чистый белый свечущийся
  Color3.fromRGB(20, 20, 20),   -- Матовый темный
  Color3.fromRGB(255, 20, 147)  -- Кислотно-розовый (Hot Pink)
}

for i, clr in ipairs(clrs) do
  local btn = Instance.new("TextButton", cf) btn.Size, btn.Position, btn.BackgroundColor3, btn.Text = UDim2.new(0,35,1,0), UDim2.new(0,(i-1)*39,0,0), clr, ""
  Instance.new("UICorner", btn)
  btn.MouseButton1Click:Connect(function() _G.BC = clr UpdColors() end)
end

local s = Instance.new("TextButton", bombPage) s.Size, s.Position, s.BackgroundColor3, s.Text, s.TextColor3, s.Font, s.TextSize = UDim2.new(1,-30,0,40), UDim2.new(0,15,0,105), Color3.fromRGB(0,140,70), "AGGIORNA IMPOSTAZIONI", Color3.new(1,1,1), 4, 16
Instance.new("UICorner", s)
s.MouseButton1Click:Connect(function() _G.BT = tonumber(inp.Text) or _G.BT UpdColors() end)

local aBtn = Instance.new("TextButton", animPage) aBtn.Size, aBtn.Position, aBtn.BackgroundColor3, aBtn.Text, aBtn.TextColor3, aBtn.Font, aBtn.TextSize = UDim2.new(1,-30,0,45), UDim2.new(0,15,0,45), Color3.fromRGB(0,120,180), "Vecchia Animazione", Color3.new(1,1,1), 4, 16
Instance.new("UICorner", aBtn)

aBtn.MouseButton1Click:Connect(function()
  pcall(function()
    workspace.Retargeting = Enum.AnimatorRetargetingMode.Disabled
    aBtn.Text = "ATTIVATO!"
    task.wait(1)
    aBtn.Text = "Vecchia Animazione"
  end)
end)

local tt = Instance.new("TextLabel", f)
tt.Size = UDim2.new(1, -30, 0, 20)
tt.Position = UDim2.new(0, 15, 1, -20)
tt.BackgroundTransparency = 1
tt.Text = "TikTok: @dkvoshkxo4"
tt.TextColor3 = Color3.fromRGB(150, 150, 150)
tt.TextSize = 13
tt.Font = Enum.Font.SourceSansItalic
tt.TextXAlignment = Enum.TextXAlignment.Left

local function GiveTool()
  local oldT = P.Backpack:FindFirstChild("Gold C4 Bomb") or (P.Character and P.Character:FindFirstChild("Gold C4 Bomb"))
  if oldT then oldT:Destroy() end

  local Tool = Instance.new("Tool", P.Backpack) Tool.Name, Tool.RequiresHandle, Tool.CanBeDropped = "Gold C4 Bomb", true, false
  Tool.Grip = CFrame.new(0,-0.2,0.2) * CFrame.Angles(0,math.rad(180),0)
  local hPart = BuildC4() hPart.Parent = Tool
  
  Tool.Equipped:Connect(function() HandTool = Tool end)
  Tool.Unequipped:Connect(function() HandTool = nil end)
  
  Tool.Activated:Connect(function()
    if not CanUse or not P.Character or not P.Character:FindFirstChild("HumanoidRootPart") then return end
    CanUse = false if DBomb then DBomb:Destroy() end
    
    local hrp = P.Character.HumanoidRootPart
    
    DBomb = BuildC4()
    DBomb.CFrame = hrp.CFrame * CFrame.new(0, -3.2, 0)
    DBomb.Parent = game.Workspace
    
    local bv = Instance.new("BodyVelocity", DBomb) 
    bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    bv.Velocity = ((M.Hit.p - hrp.Position).Unit * 25) + Vector3.new(0, 10, 0)
    game.Debris:AddItem(bv, 0.1)
    
    if hPart then hPart.Transparency = 1 end
    task.wait(_G.BT)
    if DBomb then DBomb:Destroy() DBomb = nil end
    if hPart then hPart.Transparency = 0 end CanUse = true
  end)
end

P.CharacterAdded:Connect(function() task.wait(1) GiveTool() UpdColors() end)
GiveTool() UpdColors()
