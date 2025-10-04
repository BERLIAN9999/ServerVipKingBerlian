local MaxPlayersThreshold = 1
local ServerHopDelay = 3
local ConfigFile = "KingBerlian_Serverhop_Config.json"

if isfile and isfile(ConfigFile) then
    local data = game:GetService("HttpService"):JSONDecode(readfile(ConfigFile))
    MaxPlayersThreshold = data.MaxPlayersThreshold or MaxPlayersThreshold
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KingBerlianServerhop"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 40, 0, 40)
toggleButton.Position = UDim2.new(1, -50, 0, 10)
toggleButton.AnchorPoint = Vector2.new(0, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
toggleButton.Text = "👑"
toggleButton.TextSize = 24
toggleButton.TextColor3 = Color3.fromRGB(255, 223, 0)
toggleButton.Parent = screenGui
Instance.new("UICorner", toggleButton).CornerRadius = UDim.new(0, 10)

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 260, 0, 180)
mainFrame.Position = UDim2.new(0.5, -130, 0.35, -90)
mainFrame.BackgroundColor3 = Color3.new(0, 0, 0)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Text = "👑KING BERLIAN👑"
title.Font = Enum.Font.SourceSansBold
title.TextSize = 22
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, 5)
title.Parent = mainFrame

local vipLabel = Instance.new("TextLabel")
vipLabel.Text = "VIP"
vipLabel.Font = Enum.Font.GothamBlack
vipLabel.TextSize = 30
vipLabel.BackgroundTransparency = 1
vipLabel.Size = UDim2.new(1, 0, 0, 40)
vipLabel.Position = UDim2.new(0, 0, 0, 35)
vipLabel.TextColor3 = Color3.fromRGB(255, 255, 200)
vipLabel.Parent = mainFrame

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 215, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
}
gradient.Rotation = 90
gradient.Parent = vipLabel

local shine = Instance.new("UIGradient")
shine.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255,255,255)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255,255,255))
}
shine.Transparency = NumberSequence.new{
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.45, 0.6),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(0.55, 0.6),
    NumberSequenceKeypoint.new(1, 1)
}
shine.Parent = vipLabel

spawn(function()
    while true do
        TweenService:Create(shine, TweenInfo.new(3, Enum.EasingStyle.Linear), {Offset = Vector2.new(1, 0)}):Play()
        task.wait(3)
        shine.Offset = Vector2.new(-1, 0)
    end
end)

spawn(function()
    while true do
        TweenService:Create(vipLabel, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {TextTransparency = 0.2}):Play()
        task.wait(1.5)
        TweenService:Create(vipLabel, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {TextTransparency = 0.05}):Play()
        task.wait(1.5)
    end
end)

local crown = Instance.new("TextLabel")
crown.Text = "👑"
crown.Font = Enum.Font.SourceSansBold
crown.TextSize = 28
crown.TextColor3 = Color3.fromRGB(255, 223, 0)
crown.BackgroundTransparency = 1
crown.Size = UDim2.new(0, 40, 0, 40)
crown.Position = UDim2.new(0.5, -20, 0, 0)
crown.Parent = mainFrame

spawn(function()
    while true do
        TweenService:Create(crown, TweenInfo.new(2, Enum.EasingStyle.Linear), {Rotation = 360}):Play()
        TweenService:Create(crown, TweenInfo.new(1, Enum.EasingStyle.Sine), {TextTransparency = 0.3}):Play()
        task.wait(1)
        TweenService:Create(crown, TweenInfo.new(1, Enum.EasingStyle.Sine), {TextTransparency = 0.05}):Play()
        task.wait(1)
        crown.Rotation = 0
    end
end)

local function createButton(text, position, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 100, 0, 30)
    btn.Position = position
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.TextColor3 = Color3.fromRGB(0, 170, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 16
    btn.Text = text
    btn.Parent = mainFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local auto = false

local hopNowBtn = createButton("HOP NOW", UDim2.new(0.5, -50, 1, -70), function()
    game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, nil, player)
end)

local autoBtn = createButton("AUTO: OFF", UDim2.new(0.5, -50, 1, -35), function()
    auto = not auto
    autoBtn.Text = auto and "AUTO: ON" or "AUTO: OFF"
end)

local infoLabel = Instance.new("TextLabel")
infoLabel.BackgroundTransparency = 1
infoLabel.Size = UDim2.new(1, 0, 0, 25)
infoLabel.Position = UDim2.new(0, 0, 1, -100)
infoLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
infoLabel.Text = "Target Player ≤ "..MaxPlayersThreshold
infoLabel.Font = Enum.Font.GothamBold
infoLabel.TextSize = 16
infoLabel.Parent = mainFrame

local plusBtn = createButton("+", UDim2.new(0.75, -50, 1, -100), function()
    MaxPlayersThreshold += 1
    infoLabel.Text = "Target Player ≤ "..MaxPlayersThreshold
    if writefile then
        writefile(ConfigFile, game:GetService("HttpService"):JSONEncode({MaxPlayersThreshold = MaxPlayersThreshold}))
    end
end)

local minusBtn = createButton("-", UDim2.new(0.25, -50, 1, -100), function()
    if MaxPlayersThreshold > 0 then
        MaxPlayersThreshold -= 1
        infoLabel.Text = "Target Player ≤ "..MaxPlayersThreshold
        if writefile then
            writefile(ConfigFile, game:GetService("HttpService"):JSONEncode({MaxPlayersThreshold = MaxPlayersThreshold}))
        end
    end
end)

spawn(function()
    while true do
        if auto then
            print("[KING BERLIAN] Mencari server dengan player ≤", MaxPlayersThreshold)
        end
        task.wait(ServerHopDelay)
    end
end)

toggleButton.MouseButton1Click:Connect(function()
    local visible = mainFrame.Visible
    if visible then
        TweenService:Create(mainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {BackgroundTransparency = 1}):Play()
        for _,v in pairs(mainFrame:GetDescendants()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                TweenService:Create(v, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
            end
        end
        task.wait(0.5)
        mainFrame.Visible = false
    else
        mainFrame.Visible = true
        TweenService:Create(mainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {BackgroundTransparency = 0}):Play()
        for _,v in pairs(mainFrame:GetDescendants()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                TweenService:Create(v, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
            end
        end
    end
end)
