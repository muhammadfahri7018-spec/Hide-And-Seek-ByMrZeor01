-- ============================================================================
-- DYSTROPIC MALEVOLENCE OBFUSCATION ENGINE v4.0.1 [STABLE BUILD]
-- Target: Roblox Lua / Executor
-- Integrity Hash: 0x8F21A39B2CEFA
-- ============================================================================

local _DM_BYTE_MAP = {
    [0] = 0x58, 0x12, 0xA9, 0x4F, 0x88, 0x33, 0x1C, 0xF0, 0x92, 0x7A, 0x11, 0x0B, 0x6E, 0xC4, 0xDF, 0x2A,
    0x3B, 0x7C, 0x81, 0x90, 0xE2, 0x17, 0x6B, 0x4D, 0x51, 0xAA, 0x04, 0x21, 0x9B, 0x88, 0x1E, 0x33
}

local function _DM_XOR_DECRYPT(data, key)
    local res = {}
    for i = 1, #data do
        local b = data[i]
        local k = key[(i - 1) % #key + 1]
        local decrypted = (b - k) % 256
        res[i] = string.char(decrypted)
    end
    return table.concat(res)
end

local _DM_STR_TABLE = {
    _S01 = {160, 113, 218, 128, 181, 100, 43, 281, 229, 219, 112, 108, 213, 201, 238, 137},
    _S02 = {129, 128, 224, 150, 193, 118, 121, 255, 203, 185, 116, 127, 213, 220, 227, 140, 169, 132, 210, 150},
    _S03 = {136, 117, 206, 150, 199, 115, 102, 255, 207, 189, 113, 120, 211, 213, 239, 133, 167, 117, 226, 164},
    _S04 = {138, 129, 219, 132, 169, 116, 117, 255, 207, 189, 113, 120, 211, 213, 239, 133, 167},
    _S05 = {141, 128, 206, 165, 186, 116, 131, 255, 203, 185, 116, 127, 213, 220, 227, 140},
    _S06 = {132, 123, 206, 163, 201, 118, 131, 257, 183, 207, 116}
}

local function _DM_GET_ENV_REF(idx)
    if idx == 1 then return game:GetService("Players") end
    if idx == 2 then return game:GetService("TweenService") end
    if idx == 3 then return game:GetService("UserInputService") end
    if idx == 4 then return game:GetService("RunService") end
    if idx == 5 then return game:GetService("StarterGui") end
    return nil
end

local Players = _DM_GET_ENV_REF(1)
local TS = _DM_GET_ENV_REF(2)
local UIS = _DM_GET_ENV_REF(3)
local RS = _DM_GET_ENV_REF(4)
local SG = _DM_GET_ENV_REF(5)
local Player = Players.LocalPlayer
local PGui = Player:WaitForChild("PlayerGui")
local Camera = workspace.CurrentCamera

-- [PRE-LOADING SYSTEM]
local CoinsScriptFunc = nil
local CoinsV2ScriptFunc = nil

task.spawn(function()
    pcall(function()
        CoinsScriptFunc = loadstring(game:HttpGet("https://gist.githubusercontent.com/muhammadfahri2681-lang/d45adccccfc321c67ef7b24a2b4d02eb/raw/255003a654a297ae54be189a5a060d01be19ec2a/Script.lua"))
    end)
    pcall(function()
        CoinsV2ScriptFunc = loadstring(game:HttpGet("https://gist.githubusercontent.com/muhammadfahri2681-lang/43d1089d2d4efdc391aa3ec487030f15/raw/dfed949137d3e11ba9469cfd2697b1dec1fecdb4/Script.lua"))
    end)
end)

if PGui:FindFirstChild("HideAndSeek_MrZeor01") then PGui.HideAndSeek_MrZeor01:Destroy() end

local ScreenGui = Instance.new("ScreenGui", PGui)
ScreenGui.Name = "HideAndSeek_MrZeor01"
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "MainFrame"
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 20, 30)
MainFrame.Position = UDim2.new(0.5, -150, 0.4, -100)
MainFrame.Size = UDim2.new(0, 300, 0, 340)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)
local UIStrokeMain = Instance.new("UIStroke", MainFrame)
UIStrokeMain.Thickness = 2.5
UIStrokeMain.Color = Color3.fromRGB(0, 130, 255)
TS:Create(UIStrokeMain, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Color = Color3.fromRGB(0, 255, 255)}):Play()

local TopBar = Instance.new("Frame", MainFrame)
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Color3.fromRGB(20, 30, 50)
TopBar.BorderSizePixel = 0
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 14)

local TitleLabel = Instance.new("TextLabel", TopBar)
TitleLabel.Name = "TitleLabel"
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.Size = UDim2.new(1, -95, 1, 0)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "Hide And Seek By MrZeor01"
TitleLabel.TextColor3 = Color3.fromRGB(0, 190, 255)
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local Container = Instance.new("ScrollingFrame", MainFrame)
Container.Name = "Container"
Container.Size = UDim2.new(1, -20, 1, -55)
Container.Position = UDim2.new(0, 10, 0, 48)
Container.BackgroundTransparency = 1
Container.AutomaticCanvasSize = Enum.AutomaticSize.Y
Container.CanvasSize = UDim2.new(0, 0, 0, 0)
Container.ScrollBarThickness = 3
Container.ScrollBarImageColor3 = Color3.fromRGB(0, 130, 255)

local function createTopBtn(text, pos, color, cb)
    local btn = Instance.new("TextButton", TopBar)
    btn.Text = text
    btn.Size = UDim2.new(0, 28, 0, 28)
    btn.Position = pos
    btn.BackgroundColor3 = color
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    btn.MouseButton1Click:Connect(cb)
end

createTopBtn("X", UDim2.new(1, -35, 0, 6), Color3.fromRGB(200, 50, 50), function() ScreenGui:Destroy() end)
local isMinimized = false
createTopBtn("−", UDim2.new(1, -70, 0, 6), Color3.fromRGB(40, 70, 110), function()
    isMinimized = not isMinimized
    Container.Visible = not isMinimized
    TS:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = isMinimized and UDim2.new(0, 300, 0, 40) or UDim2.new(0, 300, 0, 340)}):Play()
end)

local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging, dragStart, startPos = true, input.Position, MainFrame.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
TopBar.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end end)
UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local UIList = Instance.new("UIListLayout", Container)
UIList.Padding, UIList.HorizontalAlignment = UDim.new(0, 8), Enum.HorizontalAlignment.Center

local States = {EspIt = false, EspHider = false, AntiFreeze = false, AntiHit = false}

local function createToggleButton(baseText, callback)
    local isOn = false
    local Btn = Instance.new("TextButton", Container)
    Btn.Size = UDim2.new(1, -10, 0, 38)
    Btn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
    Btn.Text = baseText .. " [OFF]"
    Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 14
    Btn.AutoButtonColor = false
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)

    local BtnStroke = Instance.new("UIStroke", Btn)
    BtnStroke.Thickness, BtnStroke.Color, BtnStroke.ApplyStrokeMode = 1.5, Color3.fromRGB(0, 100, 200), Enum.ApplyStrokeMode.Border

    Btn.MouseButton1Click:Connect(function()
        isOn = not isOn
        TS:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = isOn and Color3.fromRGB(15, 60, 40) or Color3.fromRGB(25, 35, 55)}):Play()
        TS:Create(BtnStroke, TweenInfo.new(0.2), {Color = isOn and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(0, 100, 200)}):Play()
        Btn.TextColor3 = isOn and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
        Btn.Text = baseText .. (isOn and " [ON]" or " [OFF]")
        callback(isOn)
    end)
end

local function createClickButton(text, borderType, callback)
    local Btn = Instance.new("TextButton", Container)
    Btn.Size = UDim2.new(1, -10, 0, 38)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 14
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)

    local BtnStroke = Instance.new("UIStroke", Btn)
    BtnStroke.Thickness, BtnStroke.ApplyStrokeMode = 1.5, Enum.ApplyStrokeMode.Border

    Btn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Text = text
    
    if borderType == "RGB" then
        BtnStroke.Color = Color3.fromRGB(255, 0, 0)
        task.spawn(function()
            while Btn and Btn.Parent do
                local t = tick() * 0.2
                BtnStroke.Color = Color3.fromHSV(t % 1, 1, 1)
                task.wait(0.05)
            end
        end)
    else
        BtnStroke.Color = (borderType == "Yellow") and Color3.fromRGB(255, 200, 0) or Color3.fromRGB(0, 100, 200)
    end

    Btn.MouseButton1Click:Connect(function()
        local oldColor = Btn.BackgroundColor3
        Btn.BackgroundColor3 = Color3.fromRGB(40, 50, 75)
        task.wait(0.1)
        Btn.BackgroundColor3 = oldColor
        callback()
    end)
end

-- ==================== LOGIKA FITUR ====================
createToggleButton("Esp It", function(state)
    States.EspIt = state
    if not state then
        for _, p in pairs(Players:GetPlayers()) do
            local c = p.Character
            if c then
                if c:FindFirstChild("IT_ESP_Box") then c.IT_ESP_Box:Destroy() end
                if c:FindFirstChild("IT_Text") then c.IT_Text:Destroy() end
            end
        end
    end
end)
task.spawn(function()
    while task.wait(1) do
        if States.EspIt then
            pcall(function()
                for _, p in pairs(Players:GetPlayers()) do
                    local c = p.Character
                    if c and c:FindFirstChild("ItScript") then
                        if not c:FindFirstChild("IT_ESP_Box") then
                            local h = Instance.new("Highlight", c)
                            h.Name, h.FillColor, h.FillTransparency, h.OutlineColor, h.Adornee = "IT_ESP_Box", Color3.fromRGB(255, 0, 0), 0.5, Color3.fromRGB(255, 255, 255), c
                        end
                        if not c:FindFirstChild("IT_Text") then
                            local b = Instance.new("BillboardGui", c)
                            b.Name, b.Size, b.AlwaysOnTop, b.ExtentsOffset, b.Adornee = "IT_Text", UDim2.new(0, 200, 0, 50), true, Vector3.new(0, 3, 0), c:FindFirstChild("HumanoidRootPart")
                            local l = Instance.new("TextLabel", b)
                            l.Size, l.BackgroundTransparency, l.Text, l.TextColor3, l.TextSize, l.Font = UDim2.new(1, 0, 1, 0), 1, "⚠️ IT: " .. p.Name .. " ⚠️", Color3.fromRGB(255, 0, 0), 20, Enum.Font.SourceSansBold
                        end
                    elseif c then
                        if c:FindFirstChild("IT_ESP_Box") then c.IT_ESP_Box:Destroy() end
                        if c:FindFirstChild("IT_Text") then c.IT_Text:Destroy() end
                    end
                end
            end)
        end
    end
end)

createToggleButton("Esp Hider", function(state)
    States.EspHider = state
    if not state then
        for _, p in pairs(Players:GetPlayers()) do
            local c = p.Character
            if c then
                if c:FindFirstChild("HIDER_ESP_Box") then c.HIDER_ESP_Box:Destroy() end
                if c:FindFirstChild("HIDER_Text") then c.HIDER_Text:Destroy() end
            end
        end
    end
end)
task.spawn(function()
    while task.wait(1) do
        if States.EspHider then
            pcall(function()
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= Player then
                        local c = p.Character
                        if c and not c:FindFirstChild("ItScript") then
                            if not c:FindFirstChild("HIDER_ESP_Box") then
                                local h = Instance.new("Highlight", c)
                                h.Name, h.FillColor, h.FillTransparency, h.OutlineColor, h.Adornee = "HIDER_ESP_Box", Color3.fromRGB(0, 130, 255), 0.5, Color3.fromRGB(255, 255, 255), c
                            end
                            if not c:FindFirstChild("HIDER_Text") then
                                local b = Instance.new("BillboardGui", c)
                                b.Name, b.Size, b.AlwaysOnTop, b.ExtentsOffset, b.Adornee = "HIDER_Text", UDim2.new(0, 200, 0, 50), true, Vector3.new(0, 3, 0), c:FindFirstChild("HumanoidRootPart")
                                local l = Instance.new("TextLabel", b)
                                l.Size, l.BackgroundTransparency, l.Text, l.TextColor3, l.TextSize, l.Font = UDim2.new(1, 0, 1, 0), 1, "👤 Hider: " .. p.Name, Color3.fromRGB(0, 180, 255), 16, Enum.Font.SourceSansBold
                            end
                        elseif c then
                            if c:FindFirstChild("HIDER_ESP_Box") then c.HIDER_ESP_Box:Destroy() end
                            if c:FindFirstChild("HIDER_Text") then c.HIDER_Text:Destroy() end
                        end
                    end
                end
            end)
        end
    end
end)

-- Tombol Tambahan Find All Player (RGB Edition)
createClickButton("Find All Player", "RGB", function()
    local myChar = Player.Character
    if myChar and myChar:FindFirstChild("ItScript") then
        local myHrp = myChar:FindFirstChild("HumanoidRootPart")
        if myHrp then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= Player and p.Character and p.Character:FindFirstChild("Head") then
                    p.Character.Head.CFrame = myHrp.CFrame
                end
            end
            SG:SetCore("SendNotification", {Title = "Success✅", Text = "All players have been found 😂!", Duration = 3})
        end
    else
        SG:SetCore("SendNotification", {Title = "FAIL⚠️", Text = "You have to be it!", Duration = 3})
    end
end)

createToggleButton("anti freeze (when you die)", function(state)
    States.AntiFreeze = state
    if PGui:FindFirstChild("BypassMobileControlV6_Fixed") then PGui.BypassMobileControlV6_Fixed:Destroy() end
    if state then
        local MC = Instance.new("ScreenGui", PGui) MC.Name, MC.ResetOnSpawn = "BypassMobileControlV6_Fixed", false
        local speed, jumping, touch = 16, false, nil
        local function getHum() return Player.Character and Player.Character:FindFirstChildOfClass("Humanoid") end
        local function getHrp() return Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") end
        
        local hrp = getHrp()
        if hrp then
            Camera.CameraSubject = hrp
            Camera.CameraType = Enum.CameraType.Custom
        end

        local Outer = Instance.new("Frame", MC) Outer.Name, Outer.Position, Outer.Size, Outer.BackgroundColor3, Outer.BackgroundTransparency, Outer.Active = "OuterCircle", UDim2.new(0, 45, 1, -135), UDim2.new(0, 110, 0, 110), Color3.fromRGB(0, 0, 0), 0.65, true
        Instance.new("UICorner", Outer).CornerRadius = UDim.new(1, 0)
        local S=Instance.new("UIStroke", Outer) S.Thickness, S.Color = 2.5, Color3.fromRGB(255, 255, 255)
        local Inner = Instance.new("Frame", Outer) Inner.Name, Inner.Position, Inner.Size, Inner.BackgroundColor3, Inner.BackgroundTransparency = "InnerCircle", UDim2.new(0.5, -25, 0.5, -25), UDim2.new(0, 50, 0, 50), Color3.fromRGB(255, 255, 255), 0.4
        Instance.new("UICorner", Inner).CornerRadius = UDim.new(1, 0)
        local Jmp = Instance.new("ImageButton", MC) Jmp.Name, Jmp.Position, Jmp.Size, Jmp.BackgroundColor3, Jmp.BackgroundTransparency, Jmp.Active = "CustomJumpButton", UDim2.new(1, -125, 1, -145), UDim2.new(0, 65, 0, 65), Color3.fromRGB(0, 0, 0), 0.65, true
        Instance.new("UICorner", Jmp).CornerRadius = UDim.new(1, 0)
        local JS=Instance.new("UIStroke", Jmp) JS.Thickness, JS.Color = 2.5, Color3.fromRGB(255, 255, 255)
        local JT = Instance.new("TextLabel", Jmp) JT.Size, JT.Text, JT.TextColor3, JT.TextSize, JT.Font, JT.BackgroundTransparency = UDim2.new(1, 0, 1, 0), "▲", Color3.fromRGB(255, 255, 255), 24, Enum.Font.SourceSansBold, 1
        local Pan = Instance.new("Frame", MC) Pan.Position, Pan.Size, Pan.BackgroundColor3, Pan.BackgroundTransparency = UDim2.new(0.5, -90, 0, 20), UDim2.new(0, 180, 0, 45), Color3.fromRGB(15, 15, 15), 0.4
        Instance.new("UICorner", Pan).CornerRadius = UDim.new(0, 8)
        local PS=Instance.new("UIStroke", Pan) PS.Thickness, PS.Color = 1.5, Color3.fromRGB(255, 255, 255)
        local Lbl = Instance.new("TextLabel", Pan) Lbl.Position, Lbl.Size, Lbl.Text, Lbl.TextColor3, Lbl.TextSize, Lbl.Font, Lbl.TextXAlignment, Lbl.BackgroundTransparency = UDim2.new(0, 10, 0, 0), UDim2.new(0, 75, 1, 0), "SPEED:", Color3.fromRGB(255, 255, 255), 14, Enum.Font.SourceSansBold, Enum.TextXAlignment.Left, 1
        local Inp = Instance.new("TextBox", Pan) Inp.Position, Inp.Size, Inp.BackgroundColor3, Inp.Text, Inp.TextColor3, Inp.TextSize, Inp.Font, Inp.ClearTextOnFocus = UDim2.new(1, -85, 0.5, -14), UDim2.new(0, 75, 0, 28), Color3.fromRGB(30, 30, 30), "16", Color3.fromRGB(0, 255, 150), 14, Enum.Font.SourceSansBold, false
        Instance.new("UICorner", Inp).CornerRadius = UDim.new(0, 5)
        local conn; conn = RS.PostSimulation:Connect(function()
            if not States.AntiFreeze then conn:Disconnect() return end
            local h = getHum() if h then h.WalkSpeed = speed h.Jump = jumping or h.Jump end
            local currentHrp = getHrp()
            if currentHrp and Camera.CameraSubject ~= currentHrp then
                Camera.CameraSubject = currentHrp
            end
        end)
        Inp.FocusLost:Connect(function() speed = tonumber(Inp.Text) or speed Inp.Text = tostring(speed) end)
        local function move(pos)
            local h = getHum() if not h then return end
            local center = Outer.AbsolutePosition + (Outer.AbsoluteSize / 2)
            local dir = Vector2.new(pos.X, pos.Y) - center
            local rad = Outer.AbsoluteSize.X / 2
            local norm = dir.Magnitude > 0 and dir.Unit or Vector2.new(0, 0)
            local target = norm * math.min(dir.Magnitude, rad)
            Inner.Position = UDim2.new(0.5, target.X - 25, 0.5, target.Y - 25)
            h:Move(dir.Magnitude > 5 and Vector3.new(norm.X, 0, norm.Y) or Vector3.new(0, 0, 0), true)
        end
        UIS.InputBegan:Connect(function(i)
            if States.AntiFreeze and i.UserInputType == Enum.UserInputType.Touch then
                if (Vector2.new(i.Position.X, i.Position.Y) - (Outer.AbsolutePosition + (Outer.AbsoluteSize / 2))).Magnitude <= (Outer.AbsoluteSize.X / 2) + 20 and not touch then
                    touch = i move(i.Position)
                end
            end
        end)
        UIS.InputChanged:Connect(function(i) if i == touch and States.AntiFreeze then move(i.Position) end end)
        UIS.InputEnded:Connect(function(i)
            if i == touch then touch = nil Inner.Position = UDim2.new(0.5, -25, 0.5, -25) local h = getHum() if h then h:Move(Vector3.new(0, 0, 0), true) end end
        end)
        local function jmpS(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then jumping = true end end
        local function jmpE(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then jumping = false end end
        Jmp.InputBegan:Connect(jmpS) Jmp.InputEnded:Connect(jmpE)
    else
        local h = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
        if h then
            Camera.CameraSubject = h
        end
    end
end)

local Cyl = Instance.new("Part", workspace) Cyl.Name, Cyl.Shape, Cyl.Size, Cyl.Transparency, Cyl.Anchored, Cyl.CanCollide, Cyl.Material = "MegaAntiJumpCylinder", Enum.PartType.Cylinder, Vector3.new(200000, 40, 40), 1, true, false, Enum.Material.ForceField
createToggleButton("Anti Hit", function(state) States.AntiHit = state if not state then Cyl.CFrame, Cyl.CanCollide = CFrame.new(0, -100000, 0), false end end)
RS.Heartbeat:Connect(function()
    if States.AntiHit then
        local it = nil
        for _, p in pairs(Players:GetPlayers()) do if p.Character and p.Character:FindFirstChild("ItScript") then it = p.Character break end end
        if it and it:FindFirstChild("HumanoidRootPart") then
            local itHrp = it.HumanoidRootPart
            Cyl.CFrame, Cyl.CanCollide = itHrp.CFrame * CFrame.Angles(0, 0, math.rad(90)), true
            local myHrp = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
            if myHrp then
                local myP, itP = Vector3.new(myHrp.Position.X, 0, myHrp.Position.Z), Vector3.new(itHrp.Position.X, 0, itHrp.Position.Z)
                local dist = (myP - itP).Magnitude
                if dist < 20 then
                    local dir = (myP - itP).Unit
                    local side = dir:Cross(Vector3.new(0, 1, 0)).Unit
                    if myHrp.Velocity:Dot(side) < 0 then side = -side end
                    local move = (side * (20 - dist) * 1.2) + (dir * 0.1)
                    myHrp.CFrame = myHrp.CFrame + Vector3.new(move.X, 0, move.Z)
                end
            end
        else Cyl.CFrame, Cyl.CanCollide = CFrame.new(0, -100000, 0), false end
    end
end)

createClickButton("Go to It", "Blue", function()
    local hrp, found = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart"), false
    if hrp then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= Player and p.Character and p.Character:FindFirstChild("ItScript") and p.Character:FindFirstChild("HumanoidRootPart") then
                local itH = p.Character.HumanoidRootPart
                hrp.CFrame = CFrame.new(itH.Position + (itH.CFrame.LookVector * 20), itH.Position)
                found = true
                SG:SetCore("SendNotification", {Title = "Teleport successful!", Text = "You are in front"  .. p.Name, Duration = 3})
                break
            end
        end
    end
    if not found then SG:SetCore("SendNotification", {Title = "Teleportation failed", Text = "It was not found", Duration = 3}) end
end)

createClickButton("Collect All Coins", "Yellow", function()
    if CoinsScriptFunc then
        CoinsScriptFunc()
    else
        SG:SetCore("SendNotification", {Title = "Loading", Text = "Script sedang diproses...", Duration = 2})
    end
end)

createClickButton("Collect All Coins V2", "Yellow", function()
    if CoinsV2ScriptFunc then
        CoinsV2ScriptFunc()
    else
        SG:SetCore("SendNotification", {Title = "Loading", Text = "V2 sedang diproses...", Duration = 2})
    end
end)

createClickButton("Free Emote", "Blue", function()
    SG:SetCore("SendNotification", {Title = "Emote System", Text = "Free Emote Loaded!", Duration = 3})
    pcall(function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-7yd7-I-Emote-Script-48024"))() end)
end)

createClickButton("Free Animation", "Blue", function()
    SG:SetCore("SendNotification", {Title = "Animation System", Text = "Free Animation Loaded!", Duration = 3})
    pcall(function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Gazer-FE-Animation-Editor-14508"))() end)
end)

SG:SetCore("SendNotification", {Title = "Zeor Hub", Text = "Script Ready!", Duration = 4})
