local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Variables
local AimbotOn = false
local WallCheck = true
local TeamCheck = false
local ShowFOV = false
local ESPOn = false
local TargetPart = "Head"
local FOVSize = 250

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- Botón abrir menú (fijo)
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 140, 0, 140)
OpenBtn.Position = UDim2.new(0, 20, 0, 20)
OpenBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
OpenBtn.Text = "V"
OpenBtn.TextColor3 = Color3.new(1, 1, 1)
OpenBtn.TextScaled = true
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.Parent = ScreenGui

local OpenC = Instance.new("UICorner")
OpenC.CornerRadius = UDim.new(0, 35)
OpenC.Parent = OpenBtn

-- Menú (ahora arrastrable)
local Menu = Instance.new("Frame")
Menu.Size = UDim2.new(0, 340, 0, 480)
Menu.Position = UDim2.new(0.5, -170, 0.5, -240)
Menu.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Menu.BackgroundTransparency = 0.1
Menu.Visible = false
Menu.Parent = ScreenGui

local MenuC = Instance.new("UICorner")
MenuC.CornerRadius = UDim.new(0, 25)
MenuC.Parent = Menu

local MenuStroke = Instance.new("UIStroke")
MenuStroke.Color = Color3.fromRGB(255, 0, 0)
MenuStroke.Thickness = 6
MenuStroke.Parent = Menu

-- Barra superior para arrastrar (solo esta parte se puede tocar para mover)
local DragBar = Instance.new("Frame")
DragBar.Size = UDim2.new(1, 0, 0, 80)
DragBar.BackgroundTransparency = 1
DragBar.Parent = Menu

-- Título (dentro de la barra de arrastre)
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "vexora"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = DragBar

-- Botón cerrar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 60, 0, 60)
CloseBtn.Position = UDim2.new(1, -70, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = DragBar

local CloseC = Instance.new("UICorner")
CloseC.CornerRadius = UDim.new(0, 30)
CloseC.Parent = CloseBtn

-- === FUNCIÓN PARA ARRASTRAR EL MENÚ ===
local dragging = false
local dragStart = nil
local startPos = nil

DragBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Menu.Position
    end
end)

DragBar.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Menu.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ScrollingFrame (igual)
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -20, 1, -100)
ScrollFrame.Position = UDim2.new(0, 10, 0, 90)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.ScrollBarThickness = 8
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 0, 0)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 580)
ScrollFrame.Parent = Menu

local function CreateButton(text, yPos)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 60)
    btn.Position = UDim2.new(0, 10, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.Text = text
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.Parent = ScrollFrame
    
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 15)
    c.Parent = btn
    
    return btn
end

local AimbotBtn = CreateButton("Aimbot: OFF", 10)
AimbotBtn.Size = UDim2.new(1, -20, 0, 70)

local PartBtn = CreateButton("Select Part: Head", 90)
local WallBtn = CreateButton("Wall Check: ON", 160)
local TeamBtn = CreateButton("Team Check: OFF", 230)
local FOVVisibleBtn = CreateButton("FOV Circle: OFF", 300)
local ESPBtn = CreateButton("ESP: OFF", 370)

-- FOV input (igual)
local FOVFrame = Instance.new("Frame")
FOVFrame.Size = UDim2.new(1, -20, 0, 60)
FOVFrame.Position = UDim2.new(0, 10, 0, 440)
FOVFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
FOVFrame.Parent = ScrollFrame

local FC = Instance.new("UICorner")
FC.CornerRadius = UDim.new(0, 15)
FC.Parent = FOVFrame

local FOVL = Instance.new("TextLabel")
FOVL.Size = UDim2.new(0.5, 0, 1, 0)
FOVL.BackgroundTransparency = 1
FOVL.Text = "FOV Size:"
FOVL.TextColor3 = Color3.new(1, 1, 1)
FOVL.TextScaled = true
FOVL.TextXAlignment = Enum.TextXAlignment.Left
FOVL.Position = UDim2.new(0, 20, 0, 0)
FOVL.Parent = FOVFrame

local FOVBox = Instance.new("TextBox")
FOVBox.Size = UDim2.new(0.4, 0, 0.7, 0)
FOVBox.Position = UDim2.new(0.55, 0, 0.15, 0)
FOVBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
FOVBox.Text = "250"
FOVBox.TextColor3 = Color3.new(1, 1, 1)
FOVBox.TextScaled = true
FOVBox.Parent = FOVFrame

local BC = Instance.new("UICorner")
BC.CornerRadius = UDim.new(0, 12)
BC.Parent = FOVBox

-- Círculo FOV (igual)
local FOVCircle = Instance.new("Frame")
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
FOVCircle.Size = UDim2.new(0, FOVSize * 2, 0, FOVSize * 2)
FOVCircle.BackgroundTransparency = 0.85
FOVCircle.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
FOVCircle.Visible = false
FOVCircle.Parent = ScreenGui

local CC = Instance.new("UICorner")
CC.CornerRadius = UDim.new(1, 0)
CC.Parent = FOVCircle

local CS = Instance.new("UIStroke")
CS.Color = Color3.fromRGB(255, 50, 50)
CS.Thickness = 4
CS.Parent = FOVCircle

FOVBox.FocusLost:Connect(function(enter)
    if enter then
        local num = tonumber(FOVBox.Text)
        if num and num >= 20 and num <= 1000 then
            FOVSize = num
            FOVCircle.Size = UDim2.new(0, FOVSize * 2, 0, FOVSize * 2)
        end
    end
end)

-- Aimbot (igual)
local function GetClosestToCrosshair()
    local closest = nil
    local shortest = FOVSize
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    for _, p in Players:GetPlayers() do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild(TargetPart) then
            if not TeamCheck or p.Team ~= LocalPlayer.Team then
                local part = p.Character[TargetPart]
                local pos, vis = Camera:WorldToViewportPoint(part.Position)
                if vis then
                    local dist = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                    if dist < shortest then
                        shortest = dist
                        closest = part
                    end
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    if AimbotOn and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        local target = GetClosestToCrosshair()
        if target then
            Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, target.Position)
        end
    end
end)

-- ESP (igual)
local function UpdateESP()
    for _, p in Players:GetPlayers() do
        if p ~= LocalPlayer and p.Character then
            local hl = p.Character:FindFirstChild("VexoraESP") or Instance.new("Highlight")
            hl.Name = "VexoraESP"
            hl.Adornee = p.Character
            hl.Parent = p.Character
            hl.Enabled = ESPOn
            hl.FillTransparency = 0.4
            hl.OutlineTransparency = 0
            hl.FillColor = (p.Team == LocalPlayer.Team) and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)
            hl.OutlineColor = (p.Team == LocalPlayer.Team) and Color3.fromRGB(0,255,100) or Color3.fromRGB(255,255,0)
        end
    end
end

RunService.Heartbeat:Connect(UpdateESP)

-- Botones (igual)
AimbotBtn.MouseButton1Click:Connect(function()
    AimbotOn = not AimbotOn
    AimbotBtn.Text = "Aimbot: " .. (AimbotOn and "ON" or "OFF")
    AimbotBtn.BackgroundColor3 = AimbotOn and Color3.fromRGB(200,0,0) or Color3.fromRGB(40,40,40)
end)

PartBtn.MouseButton1Click:Connect(function()
    local parts = {"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso"}
    local index = table.find(parts, TargetPart) or 1
    TargetPart = parts[index % #parts + 1]
    PartBtn.Text = "Select Part: " .. TargetPart
end)

WallBtn.MouseButton1Click:Connect(function()
    WallCheck = not WallCheck
    WallBtn.Text = "Wall Check: " .. (WallCheck and "ON" or "OFF")
end)

TeamBtn.MouseButton1Click:Connect(function()
    TeamCheck = not TeamCheck
    TeamBtn.Text = "Team Check: " .. (TeamCheck and "ON" or "OFF")
end)

FOVVisibleBtn.MouseButton1Click:Connect(function()
    ShowFOV = not ShowFOV
    FOVCircle.Visible = ShowFOV
    FOVVisibleBtn.Text = "FOV Circle: " .. (ShowFOV and "ON" or "OFF")
end)

ESPBtn.MouseButton1Click:Connect(function()
    ESPOn = not ESPOn
    ESPBtn.Text = "ESP: " .. (ESPOn and "ON" or "OFF")
end)

-- Abrir/cerrar menú
OpenBtn.MouseButton1Click:Connect(function()
    Menu.Visible = not Menu.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    Menu.Visible = false
end)

-- Notificación
game.StarterGui:SetCore("SendNotification", {
    Title = "vexora";
    Text = "Mejor aimbot vexora";
    Duration = 8;
})
