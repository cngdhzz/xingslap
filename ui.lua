local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

if Player.PlayerGui:FindFirstChild("MasterUI") then
    Player.PlayerGui.MasterUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MasterUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 480, 0, 200)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -100)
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
TitleLabel.Text = "⚡ 大师"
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
local originalSize = UDim2.new(0, 480, 0, 200)
local minimizedSize = UDim2.new(0, 480, 0, 40)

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

local closeBtn = createWindowButton("✕", -40, function()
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

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -20, 1, -60)
ContentArea.Position = UDim2.new(0, 10, 0, 50)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

local Card = Instance.new("Frame")
Card.Size = UDim2.new(1, 0, 0, 40)
Card.Position = UDim2.new(0, 0, 0, 0)
Card.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
Card.BackgroundTransparency = 0.4
Card.BorderSizePixel = 0
Card.Parent = ContentArea

local CardCorner = Instance.new("UICorner")
CardCorner.CornerRadius = UDim.new(0, 8)
CardCorner.Parent = Card

local Label = Instance.new("TextLabel")
Label.Size = UDim2.new(0.7, 0, 1, 0)
Label.Position = UDim2.new(0, 15, 0, 0)
Label.BackgroundTransparency = 1
Label.Text = "显示碰撞箱"
Label.TextColor3 = Color3.fromRGB(230, 230, 240)
Label.TextXAlignment = Enum.TextXAlignment.Left
Label.Font = Enum.Font.GothamSans
Label.TextSize = 17
Label.Parent = Card

local ToggleBtn = Instance.new("Frame")
ToggleBtn.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn.Position = UDim2.new(0.92, -44, 0.5, -12)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 85)
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Parent = Card

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

local Dot = Instance.new("Frame")
Dot.Size = UDim2.new(0, 18, 0, 18)
Dot.Position = UDim2.new(0, 3, 0.5, -9)
Dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Dot.BorderSizePixel = 0
Dot.Parent = ToggleBtn

local DotCorner = Instance.new("UICorner")
DotCorner.CornerRadius = UDim.new(1, 0)
DotCorner.Parent = Dot

local Enabled = false
local hitboxObjects = {}
local hitboxConnection = nil
local partConnection = nil

local function createHitbox(part)
    if not part or not part.Parent then return end
    if hitboxObjects[part] then return end
    local box = Instance.new("BoxHandleAdornment")
    box.Size = part.Size
    box.Adornee = part
    box.Color3 = Color3.fromRGB(255, 0, 0)
    box.Transparency = 0.5
    box.ZIndex = 0
    box.Parent = part
    hitboxObjects[part] = box
end

local function removeHitbox(part)
    if hitboxObjects[part] then
        hitboxObjects[part]:Destroy()
        hitboxObjects[part] = nil
    end
end

local function updateHitbox(show)
    if show then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= Player then
                local char = plr.Character
                if char and char.Parent then
                    for _, part in ipairs(char:GetDescendants()) do
                        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                            createHitbox(part)
                        end
                    end
                end
            end
        end
        if not hitboxConnection then
            hitboxConnection = Players.PlayerAdded:Connect(function(plr)
                plr.CharacterAdded:Connect(function(char)
                    wait(0.5)
                    if Enabled then
                        for _, part in ipairs(char:GetDescendants()) do
                            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                                createHitbox(part)
                            end
                        end
                    end
                end)
            end)
        end
        if not partConnection then
            partConnection = RunService.Heartbeat:Connect(function()
                if not Enabled then return end
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= Player then
                        local char = plr.Character
                        if char and char.Parent then
                            for _, part in ipairs(char:GetDescendants()) do
                                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                                    if not hitboxObjects[part] then
                                        createHitbox(part)
                                    end
                                end
                            end
                        end
                    end
                end
                for part, box in pairs(hitboxObjects) do
                    if not part.Parent then
                        box:Destroy()
                        hitboxObjects[part] = nil
                    end
                end
            end)
        end
    else
        for part, box in pairs(hitboxObjects) do
            box:Destroy()
        end
        hitboxObjects = {}
        if hitboxConnection then
            hitboxConnection:Disconnect()
            hitboxConnection = nil
        end
        if partConnection then
            partConnection:Disconnect()
            partConnection = nil
        end
    end
end

local function ToggleSwitch()
    Enabled = not Enabled
    if Enabled then
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
        Dot.Position = UDim2.new(0, 23, 0.5, -9)
    else
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 85)
        Dot.Position = UDim2.new(0, 3, 0.5, -9)
    end
    updateHitbox(Enabled)
end

Card.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        ToggleSwitch()
    end
end)
ToggleBtn.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        ToggleSwitch()
    end
end)

updateHitbox(false)
