--[[
    🧠 BRAINROTS BACON 🥓
    Noclip | Teleport System
    Universal Script
]]

print("🧠 Carregando BRAINROTS BACON...")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- Variáveis
local Config = {
    Noclip = false,
    SavedPositions = {}
}

local Connections = {}

-- Funções Úteis
local function Notify(text, duration)
    game.StarterGui:SetCore("SendNotification", {
        Title = "🧠 BRAINROTS BACON",
        Text = text,
        Duration = duration or 3
    })
end

local function GetChar()
    return LocalPlayer.Character
end

local function GetRoot()
    local char = GetChar()
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function GetHum()
    local char = GetChar()
    return char and char:FindFirstChild("Humanoid")
end

-- NOCLIP SYSTEM
local function UpdateNoclip()
    if Config.Noclip then
        local char = GetChar()
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end

-- GUI CRIAÇÃO
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BrainrotsBacon"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

pcall(function()
    ScreenGui.Parent = game:GetService("CoreGui")
end)

if ScreenGui.Parent ~= game:GetService("CoreGui") then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- MAIN FRAME
local Main = Instance.new("Frame")
Main.Name = "MainFrame"
Main.Size = UDim2.new(0, 400, 0, 350)
Main.Position = UDim2.new(0.5, -200, 0.5, -175)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 15)
MainCorner.Parent = Main

-- Sombra
local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.BackgroundTransparency = 1
Shadow.Position = UDim2.new(0, -15, 0, -15)
Shadow.Size = UDim2.new(1, 30, 1, 30)
Shadow.ZIndex = 0
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.6
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
Shadow.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 15)
HeaderCorner.Parent = Header

local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 15)
HeaderFix.Position = UDim2.new(0, 0, 1, -15)
HeaderFix.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header

-- Gradiente no header
local HeaderGradient = Instance.new("UIGradient")
HeaderGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 100, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 60, 200))
}
HeaderGradient.Rotation = 45
HeaderGradient.Parent = Header

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🧠 BRAINROTS BACON"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- Subtitle
local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -100, 0, 15)
Subtitle.Position = UDim2.new(0, 15, 1, -18)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "Noclip & Teleport System 🚀"
Subtitle.TextColor3 = Color3.fromRGB(200, 200, 255)
Subtitle.TextSize = 11
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -42, 0, 7)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Header

local CloseBtnCorner = Instance.new("UICorner")
CloseBtnCorner.CornerRadius = UDim.new(0, 10)
CloseBtnCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    Notify("Menu fechado! Clique no botão flutuante para abrir", 3)
end)

-- CONTENT CONTAINER
local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, 0, 1, -60)
Content.Position = UDim2.new(0, 0, 0, 60)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.ScrollBarImageColor3 = Color3.fromRGB(120, 80, 255)
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.Parent = Main

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 10)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
ContentLayout.Parent = Content

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingTop = UDim.new(0, 15)
ContentPadding.PaddingBottom = UDim.new(0, 15)
ContentPadding.PaddingLeft = UDim.new(0, 15)
ContentPadding.PaddingRight = UDim.new(0, 15)
ContentPadding.Parent = Content

ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Content.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 30)
end)

-- FUNÇÕES DE CRIAÇÃO DE UI
local function CreateSection(title)
    local Section = Instance.new("Frame")
    Section.Size = UDim2.new(1, -15, 0, 0)
    Section.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Section.BorderSizePixel = 0
    Section.Parent = Content
    
    local SectionCorner = Instance.new("UICorner")
    SectionCorner.CornerRadius = UDim.new(0, 10)
    SectionCorner.Parent = Section
    
    local SectionTitle = Instance.new("TextLabel")
    SectionTitle.Size = UDim2.new(1, -20, 0, 30)
    SectionTitle.Position = UDim2.new(0, 10, 0, 5)
    SectionTitle.BackgroundTransparency = 1
    SectionTitle.Text = title
    SectionTitle.TextColor3 = Color3.fromRGB(150, 150, 200)
    SectionTitle.TextSize = 14
    SectionTitle.Font = Enum.Font.GothamBold
    SectionTitle.TextXAlignment = Enum.TextXAlignment.Left
    SectionTitle.Parent = Section
    
    local SectionContent = Instance.new("Frame")
    SectionContent.Size = UDim2.new(1, -20, 1, -40)
    SectionContent.Position = UDim2.new(0, 10, 0, 35)
    SectionContent.BackgroundTransparency = 1
    SectionContent.Parent = Section
    
    local SectionLayout = Instance.new("UIListLayout")
    SectionLayout.Padding = UDim.new(0, 8)
    SectionLayout.SortOrder = Enum.SortOrder.LayoutOrder
    SectionLayout.Parent = SectionContent
    
    return Section, SectionContent
end

local function CreateToggle(parent, text, default, callback)
    local Toggle = Instance.new("Frame")
    Toggle.Size = UDim2.new(1, 0, 0, 35)
    Toggle.BackgroundTransparency = 1
    Toggle.Parent = parent
    
    local ToggleLabel = Instance.new("TextLabel")
    ToggleLabel.Size = UDim2.new(1, -50, 1, 0)
    ToggleLabel.BackgroundTransparency = 1
    ToggleLabel.Text = text
    ToggleLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
    ToggleLabel.TextSize = 13
    ToggleLabel.Font = Enum.Font.Gotham
    ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    ToggleLabel.Parent = Toggle
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Size = UDim2.new(0, 45, 0, 25)
    ToggleButton.Position = UDim2.new(1, -45, 0.5, -12.5)
    ToggleButton.BackgroundColor3 = default and Color3.fromRGB(100, 200, 100) or Color3.fromRGB(60, 60, 70)
    ToggleButton.Text = ""
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Parent = Toggle
    
    local ToggleBtnCorner = Instance.new("UICorner")
    ToggleBtnCorner.CornerRadius = UDim.new(1, 0)
    ToggleBtnCorner.Parent = ToggleButton
    
    local ToggleIndicator = Instance.new("Frame")
    ToggleIndicator.Size = UDim2.new(0, 19, 0, 19)
    ToggleIndicator.Position = default and UDim2.new(1, -22, 0.5, -9.5) or UDim2.new(0, 3, 0.5, -9.5)
    ToggleIndicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ToggleIndicator.BorderSizePixel = 0
    ToggleIndicator.Parent = ToggleButton
    
    local IndicatorCorner = Instance.new("UICorner")
    IndicatorCorner.CornerRadius = UDim.new(1, 0)
    IndicatorCorner.Parent = ToggleIndicator
    
    local enabled = default
    
    ToggleButton.MouseButton1Click:Connect(function()
        enabled = not enabled
        
        ToggleButton.BackgroundColor3 = enabled and Color3.fromRGB(100, 200, 100) or Color3.fromRGB(60, 60, 70)
        ToggleIndicator:TweenPosition(
            enabled and UDim2.new(1, -22, 0.5, -9.5) or UDim2.new(0, 3, 0.5, -9.5),
            Enum.EasingDirection.Out,
            Enum.EasingStyle.Quad,
            0.2,
            true
        )
        
        callback(enabled)
    end)
    
    return Toggle
end

local function CreateButton(parent, text, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, 0, 0, 35)
    Button.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 13
    Button.Font = Enum.Font.GothamBold
    Button.BorderSizePixel = 0
    Button.Parent = parent
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 8)
    ButtonCorner.Parent = Button
    
    local ButtonGradient = Instance.new("UIGradient")
    ButtonGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 100, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 60, 200))
    }
    ButtonGradient.Rotation = 45
    ButtonGradient.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    
    return Button
end

-- CRIAR SEÇÕES
local Section1, Content1 = CreateSection("👻 Noclip")
Section1.Size = UDim2.new(1, -15, 0, 85)

local Section2, Content2 = CreateSection("📍 Teleport System")
Section2.Size = UDim2.new(1, -15, 0, 200)

-- NOCLIP TOGGLE
CreateToggle(Content1, "👻 Ativar Noclip (Atravessar Paredes)", false, function(value)
    Config.Noclip = value
    if value then
        Notify("Noclip Ativado! Você pode atravessar paredes", 3)
        
        if Connections.Noclip then
            Connections.Noclip:Disconnect()
        end
        
        Connections.Noclip = RunService.Stepped:Connect(UpdateNoclip)
    else
        Notify("Noclip Desativado!", 3)
        if Connections.Noclip then
            Connections.Noclip:Disconnect()
        end
    end
end)

-- TELEPORT SYSTEM
CreateButton(Content2, "💾 Salvar Posição Atual (Slot 1)", function()
    local root = GetRoot()
    if root then
        Config.SavedPositions[1] = root.CFrame
        Notify("✅ Posição 1 salva!", 2)
    end
end)

CreateButton(Content2, "📍 Teleportar para Posição 1", function()
    if Config.SavedPositions[1] then
        local root = GetRoot()
        if root then
            root.CFrame = Config.SavedPositions[1]
            Notify("✅ Teleportado para Posição 1!", 2)
        end
    else
        Notify("❌ Nenhuma posição salva no Slot 1!", 3)
    end
end)

CreateButton(Content2, "💾 Salvar Posição Atual (Slot 2)", function()
    local root = GetRoot()
    if root then
        Config.SavedPositions[2] = root.CFrame
        Notify("✅ Posição 2 salva!", 2)
    end
end)

CreateButton(Content2, "📍 Teleportar para Posição 2", function()
    if Config.SavedPositions[2] then
        local root = GetRoot()
        if root then
            root.CFrame = Config.SavedPositions[2]
            Notify("✅ Teleportado para Posição 2!", 2)
        end
    else
        Notify("❌ Nenhuma posição salva no Slot 2!", 3)
    end
end)

-- BOTÃO FLUTUANTE MOBILE
local FloatingBtn = Instance.new("TextButton")
FloatingBtn.Size = UDim2.new(0, 60, 0, 60)
FloatingBtn.Position = UDim2.new(0, 10, 0.5, -30)
FloatingBtn.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
FloatingBtn.Text = "🧠"
FloatingBtn.TextSize = 30
FloatingBtn.Font = Enum.Font.GothamBold
FloatingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FloatingBtn.BorderSizePixel = 0
FloatingBtn.Active = true
FloatingBtn.Draggable = true
FloatingBtn.Parent = ScreenGui

local FloatingCorner = Instance.new("UICorner")
FloatingCorner.CornerRadius = UDim.new(1, 0)
FloatingCorner.Parent = FloatingBtn

local FloatingGradient = Instance.new("UIGradient")
FloatingGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 100, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 60, 200))
}
FloatingGradient.Rotation = 45
FloatingGradient.Parent = FloatingBtn

FloatingBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- Animação do botão flutuante
local function AnimateFloatingButton()
    while wait() do
        FloatingBtn:TweenSize(
            UDim2.new(0, 65, 0, 65),
            Enum.EasingDirection.InOut,
            Enum.EasingStyle.Sine,
            0.5,
            false
        )
        wait(0.5)
        FloatingBtn:TweenSize(
            UDim2.new(0, 60, 0, 60),
            Enum.EasingDirection.InOut,
            Enum.EasingStyle.Sine,
            0.5,
            false
        )
        wait(0.5)
    end
end

spawn(AnimateFloatingButton)

-- Notificação Final
Notify("🧠 BRAINROTS BACON carregado com sucesso! 🚀", 5)
print("✅ BRAINROTS BACON carregado!")
