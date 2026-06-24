local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local TweenService = game:GetService("TweenService")

if Player.PlayerGui:FindFirstChild("MasterUI") then
    Player.PlayerGui.MasterUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MasterUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 520, 0, 340)
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -170)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(60, 60, 75)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundTransparency = 1
TitleBar.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0.6, 0, 1, 0)
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "大师"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 20
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local function createWindowButton(text, xPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 28, 0, 28)
    btn.Position = UDim2.new(1, xPos, 0.5, -14)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    btn.BackgroundTransparency = 0.5
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(220, 220, 230)
    btn.TextSize = 18
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.Parent = TitleBar

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = btn

    btn.MouseEnter:Connect(function()
        btn.BackgroundTransparency = 0.1
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundTransparency = 0.5
        btn.TextColor3 = Color3.fromRGB(220, 220, 230)
    end)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local isMinimized = false
local animating = false
local originalSize = UDim2.new(0, 520, 0, 340)
local minimizedSize = UDim2.new(0, 520, 0, 40)

local function toggleMinimize()
    if animating then return end
    animating = true
    local targetSize = isMinimized and originalSize or minimizedSize
    local tween = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {Size = targetSize})
    tween:Play()
    tween.Completed:Wait()
    isMinimized = not isMinimized
    animating = false
end

local closeBtn = createWindowButton("X", -40, function()
    ScreenGui:Destroy()
end)
local minBtn = createWindowButton("—", -72, toggleMinimize)

local Dragging = false
local DragStart, FrameStart
TitleBar.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = true
        DragStart = Input.Position
        FrameStart = MainFrame.Position
    end
end)
TitleBar.InputEnded:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = false
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(Input)
    if Dragging and Input.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = Input.Position - DragStart
        MainFrame.Position = UDim2.new(FrameStart.X.Scale, FrameStart.X.Offset + Delta.X,
                                      FrameStart.Y.Scale, FrameStart.Y.Offset + Delta.Y)
    end
end)

local Body = Instance.new("Frame")
Body.Size = UDim2.new(1, 0, 1, -40)
Body.Position = UDim2.new(0, 0, 0, 40)
Body.BackgroundTransparency = 1
Body.Parent = MainFrame

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0.25, 0, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Sidebar.BackgroundTransparency = 0.3
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Body

local SidebarCorner = Instance.new("UICorner")
SidebarCorner.CornerRadius = UDim.new(0, 0)
SidebarCorner.Parent = Sidebar

local CategoryButton = Instance.new("TextButton")
CategoryButton.Size = UDim2.new(0.9, 0, 0, 36)
CategoryButton.Position = UDim2.new(0.05, 0, 0.05, 0)
CategoryButton.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
CategoryButton.BackgroundTransparency = 0.3
CategoryButton.Text = "公告"
CategoryButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CategoryButton.TextSize = 18
CategoryButton.Font = Enum.Font.GothamBold
CategoryButton.BorderSizePixel = 0
CategoryButton.Parent = Sidebar

local CategoryCorner = Instance.new("UICorner")
CategoryCorner.CornerRadius = UDim.new(0, 8)
CategoryCorner.Parent = CategoryButton

CategoryButton.MouseEnter:Connect(function()
    CategoryButton.BackgroundTransparency = 0.1
end)
CategoryButton.MouseLeave:Connect(function()
    CategoryButton.BackgroundTransparency = 0.3
end)

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(0.75, 0, 1, 0)
ContentArea.Position = UDim2.new(0.25, 0, 0, 0)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = Body

local EmptyLabel = Instance.new("TextLabel")
EmptyLabel.Size = UDim2.new(1, 0, 1, 0)
EmptyLabel.BackgroundTransparency = 1
EmptyLabel.Text = "暂无功能"
EmptyLabel.TextColor3 = Color3.fromRGB(150, 150, 160)
EmptyLabel.TextSize = 20
EmptyLabel.Font = Enum.Font.GothamSans
EmptyLabel.TextYAlignment = Enum.TextYAlignment.Center
EmptyLabel.Parent = ContentArea
