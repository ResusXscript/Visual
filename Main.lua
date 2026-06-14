-- =============================================================================
-- UNIVERSAL CYBERPUNK VISUAL CLONER (DELTA EXECUTOR OPTIMIZED)
-- =============================================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local TargetParent = CoreGui:FindFirstChild("RobloxGui") or CoreGui

-- Cleanup previous instances to prevent layered interface clutter
if TargetParent:FindFirstChild("PremiumCyberDupeGui") then
    TargetParent["PremiumCyberDupeGui"]:Destroy()
end

-- =============================================================================
-- INTERFACE CUSTOM PALETTE
-- =============================================================================
local THEME = {
    BgTop       = Color3.fromRGB(11, 14, 24),    -- Deep Obsidian Slate
    BgBottom    = Color3.fromRGB(19, 25, 41),    -- Midnight Blue Matte
    AccentNeon  = Color3.fromRGB(0, 255, 213),   -- High-Volt Cyan
    AccentHover = Color3.fromRGB(0, 191, 160),   -- Burnished Cyan
    TextMain    = Color3.fromRGB(255, 255, 255),  -- Pure White
    TextMuted   = Color3.fromRGB(139, 150, 169),  -- Silver Grey
    Success     = Color3.fromRGB(52, 211, 153),   -- Emerald Pulse
    Alert       = Color3.fromRGB(248, 113, 113)   -- Crimson Warning
}

local TWEEN_FAST = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

-- =============================================================================
-- CANVAS CONSTRUCTION
-- =============================================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PremiumCyberDupeGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = TargetParent

-- Compact Cyber Hub Frame Container
local MainPanel = Instance.new("Frame")
MainPanel.Name = "MainPanel"
MainPanel.Size = UDim2.new(0, 240, 0, 135)
MainPanel.Position = UDim2.new(0.5, -120, 0.4, -67)
MainPanel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MainPanel.BorderSizePixel = 0
MainPanel.Active = true
MainPanel.Parent = ScreenGui

local PanelCorner = Instance.new("UICorner")
PanelCorner.CornerRadius = UDim.new(0, 10)
PanelCorner.Parent = MainPanel

local PanelGradient = Instance.new("UIGradient")
PanelGradient.Color = ColorSequence.new(THEME.BgTop, THEME.BgBottom)
PanelGradient.Rotation = 45
PanelGradient.Parent = MainPanel

-- High-Intensity Neon Glow Laser Outline
local PanelStroke = Instance.new("UIStroke")
PanelStroke.Color = THEME.AccentNeon
PanelStroke.Thickness = 1.5
PanelStroke.Parent = MainPanel

-- Shadow Silhouette Matrix Element
local DropShadow = Instance.new("ImageLabel")
DropShadow.Name = "DropShadow"
DropShadow.AnchorPoint = Vector2.new(0.5, 0.5)
DropShadow.Position = UDim2.new(0.5, 0, 0.5, 0)
DropShadow.Size = UDim2.new(1, 36, 1, 36)
DropShadow.BackgroundTransparency = 1
DropShadow.Image = "rbxassetid://6015897843"
DropShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
DropShadow.ImageTransparency = 0.5
DropShadow.ZIndex = 0
DropShadow.Parent = MainPanel

-- =============================================================================
-- INTERFACE TYPOGRAPHY & ELEMENTS
-- =============================================================================

local DragHeader = Instance.new("Frame")
DragHeader.Name = "DragHeader"
DragHeader.Size = UDim2.new(1, 0, 0, 35)
DragHeader.BackgroundTransparency = 1
DragHeader.Parent = MainPanel

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(1, -24, 1, 0)
HeaderTitle.Position = UDim2.new(0, 12, 0, 0)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "⚡ Flash Duplicator"
HeaderTitle.TextColor3 = THEME.TextMain
HeaderTitle.TextSize = 11
HeaderTitle.Font = Enum.Font.Code
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.Parent = DragHeader

local MiniDot = Instance.new("TextButton")
MiniDot.Size = UDim2.new(0, 14, 0, 14)
MiniDot.Position = UDim2.new(1, -22, 0.5, -7)
MiniDot.BackgroundColor3 = THEME.AccentNeon
MiniDot.Text = ""
MiniDot.AutoButtonColor = false
MiniDot.Parent = DragHeader

local DotCorner = Instance.new("UICorner")
DotCorner.CornerRadius = UDim.new(1, 0)
DotCorner.Parent = MiniDot

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -24, 0, 80)
ContentArea.Position = UDim2.new(0, 12, 0, 40)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainPanel

local DupeButton = Instance.new("TextButton")
DupeButton.Size = UDim2.new(1, 0, 0, 42)
DupeButton.BackgroundColor3 = THEME.AccentNeon
DupeButton.Text = "START DUPING"
DupeButton.TextColor3 = Color3.fromRGB(11, 14, 24)
DupeButton.TextSize = 11
DupeButton.Font = Enum.Font.GothamBold
DupeButton.AutoButtonColor = false
DupeButton.Parent = ContentArea

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = DupeButton

local ConsoleStatus = Instance.new("TextLabel")
ConsoleStatus.Size = UDim2.new(1, 0, 0, 24)
ConsoleStatus.Position = UDim2.new(0, 0, 0, 48)
ConsoleStatus.BackgroundTransparency = 1
ConsoleStatus.Text = "Made By ResusXscript"
ConsoleStatus.TextColor3 = THEME.TextMuted
ConsoleStatus.TextSize = 9
ConsoleStatus.Font = Enum.Font.Code
ConsoleStatus.TextXAlignment = Enum.TextXAlignment.Center
ConsoleStatus.Parent = ContentArea

-- =============================================================================
-- INTERACTIVE MICRO-ANIMATIONS & DRAG ENGINE
-- =============================================================================

DupeButton.MouseEnter:Connect(function()
    TweenService:Create(DupeButton, TWEEN_FAST, {BackgroundColor3 = THEME.AccentHover}):Play()
end)

DupeButton.MouseLeave:Connect(function()
    TweenService:Create(DupeButton, TWEEN_FAST, {BackgroundColor3 = THEME.AccentNeon}):Play()
end)

local dragging, dragInput, dragStart, startPosition
local function updateDrag(input)
    local delta = input.Position - dragStart
    MainPanel.Position = UDim2.new(
        startPosition.X.Scale, startPosition.X.Offset + delta.X,
        startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
    )
end

DragHeader.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = MainPanel.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

DragHeader.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then updateDrag(input) end
end)

local guiCollapsed = false
MiniDot.MouseButton1Click:Connect(function()
    guiCollapsed = not guiCollapsed
    ContentArea.Visible = not guiCollapsed
    TweenService:Create(MainPanel, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {
        Size = guiCollapsed and UDim2.new(0, 240, 0, 35) or UDim2.new(0, 240, 0, 135)
    }):Play()
    MiniDot.BackgroundColor3 = guiCollapsed and THEME.Alert or THEME.AccentNeon
end)

-- =============================================================================
-- UNIVERSAL GEOMETRY REPLICATION ENGINE (FIXED)
-- =============================================================================
local function feedback(color, temporaryText)
    local oldText = DupeButton.Text
    local oldColor = DupeButton.BackgroundColor3
    
    DupeButton.Text = temporaryText
    DupeButton.BackgroundColor3 = color
    
    task.delay(1.5, function()
        DupeButton.Text = oldText
        DupeButton.BackgroundColor3 = oldColor
    end)
end

DupeButton.MouseButton1Click:Connect(function()
    local character = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    
    if not character or not backpack then
        feedback(Color3.fromRGB(239, 68, 68), "Initialization Error")
        return
    end
    
    -- Check what tool the player's character model is interacting with right now
    local heldTool = character:FindFirstChildOfClass("Tool")
    
    if heldTool then
        -- Runs completely locally via client compilation structures. 
        -- This isolates replication so it never alerts or impacts the server economy data.
        local visualDupe = heldTool:Clone()
        visualDupe.Name = heldTool.Name .. " (Visual Clone)"
        visualDupe.Parent = backpack
        
        feedback(Color3.fromRGB(16, 185, 129), "Success! Check Inventory")
    else
        feedback(Color3.fromRGB(245, 158, 11), "Equip an item first!")
    end
end)
