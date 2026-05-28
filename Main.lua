-- AN2K15 HUB

local Player = game.Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")

if CoreGui:FindFirstChild("An2k15Hub") then
    CoreGui.An2k15Hub:Destroy()
end

local Screen = Instance.new("ScreenGui")
Screen.Name = "An2k15Hub"
Screen.Parent = CoreGui

-- SETTINGS
local DefaultSettings = {
    Speed = 16,
    Jump = 50,
    InfJump = false,
    Noclip = false,
    ESP = false,
    AutoClick = false
}

local Settings = {
    Speed = 16,
    Jump = 50,
    InfJump = false,
    Noclip = false,
    ESP = false,
    AutoClick = false
}

-- OPEN BUTTON
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Parent = Screen
ToggleBtn.Size = UDim2.new(0,50,0,50)
ToggleBtn.Position = UDim2.new(0,10,0,150)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(30,30,30)
ToggleBtn.BorderSizePixel = 2
ToggleBtn.BorderColor3 = Color3.fromRGB(0,120,255)
ToggleBtn.Text = "A"
ToggleBtn.TextColor3 = Color3.new(1,1,1)

-- MAIN
local Main = Instance.new("Frame")
Main.Parent = Screen
Main.Size = UDim2.new(0,280,0,380)
Main.Position = UDim2.new(0.5,-140,0.5,-190)
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.BorderSizePixel = 2
Main.BorderColor3 = Color3.fromRGB(0,120,255)
Main.Visible = false

local Title = Instance.new("TextLabel")
Title.Parent = Main
Title.Size = UDim2.new(1,0,0,35)
Title.BackgroundColor3 = Color3.fromRGB(0,120,255)
Title.Text = "AN2K15 HUB"
Title.TextColor3 = Color3.new(1,1,1)

-- KEY SYSTEM
local CorrectKey = "hbc"

local KeyFrame = Instance.new("Frame")
KeyFrame.Parent = Screen
KeyFrame.Size = UDim2.new(0,300,0,170)
KeyFrame.Position = UDim2.new(0.5,-150,0.5,-85)
KeyFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
KeyFrame.BorderSizePixel = 2
KeyFrame.BorderColor3 = Color3.fromRGB(0,120,255)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Parent = KeyFrame
KeyTitle.Size = UDim2.new(1,0,0,40)
KeyTitle.BackgroundColor3 = Color3.fromRGB(0,120,255)
KeyTitle.Text = "AN2K15 KEY SYSTEM"
KeyTitle.TextColor3 = Color3.new(1,1,1)

local KeyBox = Instance.new("TextBox")
KeyBox.Parent = KeyFrame
KeyBox.Size = UDim2.new(0,260,0,40)
KeyBox.Position = UDim2.new(0,20,0,60)
KeyBox.BackgroundColor3 = Color3.fromRGB(35,35,35)
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.PlaceholderText = "Nhập key..."
KeyBox.Text = ""

local CheckBtn = Instance.new("TextButton")
CheckBtn.Parent = KeyFrame
CheckBtn.Size = UDim2.new(0,260,0,40)
CheckBtn.Position = UDim2.new(0,20,0,110)
CheckBtn.BackgroundColor3 = Color3.fromRGB(0,120,255)
CheckBtn.Text = "XÁC NHẬN"
CheckBtn.TextColor3 = Color3.new(1,1,1)

CheckBtn.MouseButton1Click:Connect(function()
    if KeyBox.Text == CorrectKey then
        KeyFrame:Destroy()
        Main.Visible = true
    else
        CheckBtn.Text = "SAI KEY!"
        task.wait(1)
        CheckBtn.Text = "XÁC NHẬN"
    end
end)

-- ADJUSTER
local function CreateAdjuster(labelText, pos, key, step)

    local lab = Instance.new("TextLabel")
    lab.Parent = Main
    lab.Size = UDim2.new(0,140,0,35)
    lab.Position = UDim2.new(0,70,0,pos)
    lab.BackgroundColor3 = Color3.fromRGB(40,40,40)
    lab.TextColor3 = Color3.new(1,1,1)
    lab.Text = labelText..": "..Settings[key]

    local function Update()
        lab.Text = labelText..": "..Settings[key]
    end

    local Minus = Instance.new("TextButton")
    Minus.Parent = Main
    Minus.Size = UDim2.new(0,50,0,35)
    Minus.Position = UDim2.new(0,10,0,pos)
    Minus.BackgroundColor3 = Color3.fromRGB(150,0,0)
    Minus.Text = "-"
    Minus.TextColor3 = Color3.new(1,1,1)

    Minus.MouseButton1Click:Connect(function()
        Settings[key] = math.max(0, Settings[key] - step)
        Update()
    end)

    local Plus = Instance.new("TextButton")
    Plus.Parent = Main
    Plus.Size = UDim2.new(0,50,0,35)
    Plus.Position = UDim2.new(0,220,0,pos)
    Plus.BackgroundColor3 = Color3.fromRGB(0,120,0)
    Plus.Text = "+"
    Plus.TextColor3 = Color3.new(1,1,1)

    Plus.MouseButton1Click:Connect(function()
        Settings[key] = Settings[key] + step
        Update()
    end)

    return Update
end

local updateSpeed = CreateAdjuster("Tốc độ",45,"Speed",5)
local updateJump = CreateAdjuster("Độ cao",90,"Jump",10)

-- TOGGLES
local toggles = {}

local function AddToggle(name,pos,key)

    local btn = Instance.new("TextButton")
    btn.Parent = Main
    btn.Size = UDim2.new(0,260,0,35)
    btn.Position = UDim2.new(0,10,0,pos)
    btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
    btn.Text = name..": OFF"
    btn.TextColor3 = Color3.new(1,1,1)

    local function UpdateToggle()
        btn.Text = name..": "..(Settings[key] and "ON" or "OFF")
        btn.BackgroundColor3 =
            Settings[key]
            and Color3.fromRGB(0,120,255)
            or Color3.fromRGB(40,40,40)
    end

    btn.MouseButton1Click:Connect(function()
        Settings[key] = not Settings[key]
        UpdateToggle()
    end)

    toggles[key] = UpdateToggle
end

AddToggle("Nhảy vô hạn",135,"InfJump")
AddToggle("Xuyên tường",180,"Noclip")
AddToggle("Hiện ESP",225,"ESP")
AddToggle("Auto Click",270,"AutoClick")

-- RESET BUTTON
local ResetBtn = Instance.new("TextButton")
ResetBtn.Parent = Main
ResetBtn.Size = UDim2.new(0,260,0,40)
ResetBtn.Position = UDim2.new(0,10,0,320)
ResetBtn.BackgroundColor3 = Color3.fromRGB(200,80,0)
ResetBtn.Text = "RESET TẤT CẢ"
ResetBtn.TextColor3 = Color3.new(1,1,1)

ResetBtn.MouseButton1Click:Connect(function()

    for k,v in pairs(DefaultSettings) do
        Settings[k] = v
    end

    updateSpeed()
    updateJump()

    for _,func in pairs(toggles) do
        func()
    end
end)

-- OPEN/CLOSE
ToggleBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- MAIN LOOP
RunService.Heartbeat:Connect(function()

    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then

        hum.WalkSpeed = Settings.Speed

        if hum.UseJumpPower then
            hum.JumpPower = Settings.Jump
        else
            hum.JumpHeight = Settings.Jump
        end

        for _,v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = not Settings.Noclip
            end
        end
    end

    -- ESP
    for _,p in pairs(game.Players:GetPlayers()) do

        if p ~= Player and p.Character then

            local esp = p.Character:FindFirstChild("ESPH")

            if Settings.ESP then

                if not esp then
                    esp = Instance.new("Highlight")
                    esp.Name = "ESPH"
                    esp.FillColor = Color3.fromRGB(255,0,0)
                    esp.OutlineColor = Color3.fromRGB(255,255,255)
                    esp.FillTransparency = 0.5
                    esp.Parent = p.Character
                end

            else

                if esp then
                    esp:Destroy()
                end
            end
        end
    end

    -- AUTO CLICK
    if Settings.AutoClick then
        VirtualUser:ClickButton1(Vector2.new())
    end
end)

-- INFINITE JUMP
UIS.JumpRequest:Connect(function()

    if Settings.InfJump and Player.Character then

        local hum = Player.Character:FindFirstChildOfClass("Humanoid")

        if hum then
            hum:ChangeState("Jumping")
        end
    end
end)
