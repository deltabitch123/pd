--[[
    JomHUB [PD PREMIUM]
    Theme: Solo Leveling (System Interface) - Modern & Safe
    Features: RGB, Perfect Alignment, Advanced ESP, Modular
]]

local III11l11I1Il = game:GetService("Players")
local Il1I11l1lI1I = game:GetService("TweenService")
local lIlI1l111II1 = game:GetService("RunService")
local l1lI11lI1I1I = game:GetService("UserInputService")
local IIIIll111I1I = game:GetService("CoreGui")
local lIIlIl1111Il = game:GetService("Workspace")
local lIII1lI1l1lI = lIIlIl1111Il.CurrentCamera
local I1IIl1IIl1II = III11l11I1Il.LocalPlayer
local IIl11l1l11Il = I1IIl1IIl1II:GetMouse()

-- // Configuration & Settings
local l11lllIIIIll = {
    Theme = {
        Background = Color3.fromRGB(8, 10, 15),       -- Dark System Void
        Foreground = Color3.fromRGB(15, 18, 25),      -- Slightly lighter for panels
        Accent = Color3.fromRGB(0, 229, 255),         -- System Neon Blue
        Text = Color3.fromRGB(220, 220, 220),         -- White/Grey
        TextDark = Color3.fromRGB(130, 130, 150),     -- Muted Text
        Danger = Color3.fromRGB(255, 50, 50),         -- System Alert Red
        RGBEnabled = true
    },
    Combat = {
        Aimbot = false,
        AimPart = "Head",
        AimKey = Enum.UserInputType.MouseButton2,
            NoRecoil = false,
            InstaHit = false
        },
        Character = {
            ZoomEnabled = false,
            ZoomFOV = 20,
            ZoomKey = Enum.KeyCode.Z
    },
    ESP = {
        Player = { Box = false, Name = false, Distance = false, HealthBar = false, Line = false, Skeleton = false, HeadDot = false },
        NPC = { Box = false, Name = false, Distance = false, HealthBar = false, Line = false, Skeleton = false, HeadDot = false },
        Exit = { Box = false, Name = false, Distance = false },
        MaxDistance = 500
    }
}

-- // UI Parent & Cleanup System
local function getUiParent()
    local I111l1llII1l, Il1l1I1I11l1 = pcall(function() return gethui() end)
    if not I111l1llII1l or not Il1l1I1I11l1 then I111l1llII1l, Il1l1I1I11l1 = pcall(function() return IIIIll111I1I end) end
    if not I111l1llII1l or not Il1l1I1I11l1 then Il1l1I1I11l1 = I1IIl1IIl1II:WaitForChild("PlayerGui") end
    return Il1l1I1I11l1
end

for _, v in pairs(getUiParent():GetChildren()) do
    if v.Name == "JomHUB_PremiumSystem" then v:Destroy() end
end

local ll1lI11IlII1 = {}
local l1I111l1IIll = {}

local function RegisterConnection(conn) table.insert(ll1lI11IlII1, conn) return conn end
local function RegisterDrawing(draw) table.insert(l1I111l1IIll, draw) return draw end

-- // GUI Framework Creation
local I1Il1IlI11II = Instance.new("ScreenGui")
I1Il1IlI11II.Name = "JomHUB_PremiumSystem"
I1Il1IlI11II.ResetOnSpawn = false
I1Il1IlI11II.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
I1Il1IlI11II.Parent = getUiParent()

I1Il1IlI11II.Destroying:Connect(function()
    for _, conn in ipairs(ll1lI11IlII1) do if conn.Disconnect then conn:Disconnect() end end
    for _, draw in ipairs(l1I111l1IIll) do if draw.Remove then draw:Remove() end end
end)

-- // Main Window
local llI11III11I1 = Instance.new("Frame")
llI11III11I1.Name = "SystemWindow"
llI11III11I1.Size = UDim2.new(0, 650, 0, 420)
llI11III11I1.Position = UDim2.new(0.5, -325, 0.5, -210)
llI11III11I1.BackgroundColor3 = l11lllIIIIll.Theme.Background
llI11III11I1.BackgroundTransparency = 0.15 -- Glassmorphism
llI11III11I1.BorderSizePixel = 0
llI11III11I1.ClipsDescendants = true
llI11III11I1.Active = true
llI11III11I1.Parent = I1Il1IlI11II

local lIII11lIIIIl = Instance.new("UICorner")
lIII11lIIIIl.CornerRadius = UDim.new(0, 8)
lIII11lIIIIl.Parent = llI11III11I1

-- RGB Stroke
local IlIIlIII1111 = Instance.new("UIStroke")
IlIIlIII1111.Color = l11lllIIIIll.Theme.Accent
IlIIlIII1111.Thickness = 2
IlIIlIII1111.Parent = llI11III11I1

task.spawn(function()
    local lllllll1lIll = 0
    while I1Il1IlI11II.Parent do
        if l11lllIIIIll.Theme.RGBEnabled then
            lllllll1lIll = lllllll1lIll + 0.002
            if lllllll1lIll > 1 then lllllll1lIll = 0 end
            IlIIlIII1111.Color = Color3.fromHSV(lllllll1lIll, 1, 1)
        else
            IlIIlIII1111.Color = l11lllIIIIll.Theme.Accent
        end
        task.wait()
    end
end)

-- // Header & Dragging
local lI1III11lIll = Instance.new("Frame")
lI1III11lIll.Size = UDim2.new(1, 0, 0, 40)
lI1III11lIll.BackgroundColor3 = l11lllIIIIll.Theme.Foreground
lI1III11lIll.BackgroundTransparency = 0.5
lI1III11lIll.BorderSizePixel = 0
lI1III11lIll.Parent = llI11III11I1

local l1lIl1llI1l1 = Instance.new("TextLabel")
l1lIl1llI1l1.Size = UDim2.new(1, -20, 1, 0)
l1lIl1llI1l1.Position = UDim2.new(0, 15, 0, 0)
l1lIl1llI1l1.BackgroundTransparency = 1
l1lIl1llI1l1.Text = "[ SYSTEM ONLINE ]"
l1lIl1llI1l1.Font = Enum.Font.Code
l1lIl1llI1l1.TextSize = 16
l1lIl1llI1l1.TextColor3 = l11lllIIIIll.Theme.Accent
l1lIl1llI1l1.TextXAlignment = Enum.TextXAlignment.Left
l1lIl1llI1l1.Parent = lI1III11lIll

local I111111Illll, III1l1lIIIIl, lI1IlllII1II, II11IlII11l1
lI1III11lIll.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        I111111Illll = true lI1IlllII1II = input.Position II11IlII11l1 = llI11III11I1.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then I111111Illll = false end end)
    end
end)
lI1III11lIll.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then III1l1lIIIIl = input end
end)
RegisterConnection(l1lI11lI1I1I.InputChanged:Connect(function(input)
    if input == III1l1lIIIIl and I111111Illll then
        local lI11lIl11lI1 = input.Position - lI1IlllII1II
        llI11III11I1.Position = UDim2.new(II11IlII11l1.X.Scale, II11IlII11l1.X.Offset + lI11lIl11lI1.X, II11IlII11l1.Y.Scale, II11IlII11l1.Y.Offset + lI11lIl11lI1.Y)
    end
end))

-- // Sidebar System
local Il1l1II1I1II = Instance.new("Frame")
Il1l1II1I1II.Size = UDim2.new(0, 140, 1, -40)
Il1l1II1I1II.Position = UDim2.new(0, 0, 0, 40)
Il1l1II1I1II.BackgroundColor3 = l11lllIIIIll.Theme.Foreground
Il1l1II1I1II.BackgroundTransparency = 0.3
Il1l1II1I1II.BorderSizePixel = 0
Il1l1II1I1II.Parent = llI11III11I1

local lIII1lIIlI1I = Instance.new("UIListLayout")
lIII1lIIlI1I.Padding = UDim.new(0, 5)
lIII1lIIlI1I.HorizontalAlignment = Enum.HorizontalAlignment.Center
lIII1lIIlI1I.SortOrder = Enum.SortOrder.LayoutOrder
lIII1lIIlI1I.Parent = Il1l1II1I1II

local IllIlIl1lll1 = Instance.new("UIPadding")
IllIlIl1lll1.PaddingTop = UDim.new(0, 10)
IllIlIl1lll1.Parent = Il1l1II1I1II

local l1lI1I11I1ll = Instance.new("Frame")
l1lI1I11I1ll.Size = UDim2.new(1, -140, 1, -40)
l1lI1I11I1ll.Position = UDim2.new(0, 140, 0, 40)
l1lI1I11I1ll.BackgroundTransparency = 1
l1lI1I11I1ll.Parent = llI11III11I1

-- // System Notifications
local function Notify(title, text, duration)
    -- Custom notification implementation here if needed
    print("[SYSTEM] " .. title .. ": " .. text)
end

-- // Tab System (Perfect Align)
local III1Ill1l111 = {}
local IIIIl1llIlI1 = nil

local function CreateTab(name, icon)
    local IlIl1llI1ll1 = Instance.new("TextButton")
    IlIl1llI1ll1.Size = UDim2.new(0.9, 0, 0, 35)
    IlIl1llI1ll1.BackgroundColor3 = l11lllIIIIll.Theme.Background
    IlIl1llI1ll1.BackgroundTransparency = 0.5
    IlIl1llI1ll1.Text = name:upper()
    IlIl1llI1ll1.TextColor3 = l11lllIIIIll.Theme.TextDark
    IlIl1llI1ll1.Font = Enum.Font.Code
    IlIl1llI1ll1.TextSize = 13
    IlIl1llI1ll1.Parent = Il1l1II1I1II
    Instance.new("UICorner", IlIl1llI1ll1).CornerRadius = UDim.new(0, 6)
    
    local I1l111l1I11I = Instance.new("ScrollingFrame")
    I1l111l1I11I.Size = UDim2.new(1, -20, 1, -20)
    I1l111l1I11I.Position = UDim2.new(0, 10, 0, 10)
    I1l111l1I11I.BackgroundTransparency = 1
    I1l111l1I11I.ScrollBarThickness = 2
    I1l111l1I11I.Visible = false
    I1l111l1I11I.Parent = l1lI1I11I1ll
    
    -- Two perfectly aligned columns
    local IlIlI1I1lIIl = Instance.new("Frame")
    IlIlI1I1lIIl.Size = UDim2.new(0.48, 0, 1, 0)
    IlIlI1I1lIIl.BackgroundTransparency = 1
    IlIlI1I1lIIl.Parent = I1l111l1I11I
    local IlIl1111lI1I = Instance.new("UIListLayout")
    IlIl1111lI1I.Padding = UDim.new(0, 8)
    IlIl1111lI1I.SortOrder = Enum.SortOrder.LayoutOrder
    IlIl1111lI1I.Parent = IlIlI1I1lIIl
    
    local III1l1l111Il = Instance.new("Frame")
    III1l1l111Il.Size = UDim2.new(0.48, 0, 1, 0)
    III1l1l111Il.Position = UDim2.new(0.52, 0, 0, 0)
    III1l1l111Il.BackgroundTransparency = 1
    III1l1l111Il.Parent = I1l111l1I11I
    local lIl11III11Il = Instance.new("UIListLayout")
    lIl11III11Il.Padding = UDim.new(0, 8)
    lIl11III11Il.SortOrder = Enum.SortOrder.LayoutOrder
    lIl11III11Il.Parent = III1l1l111Il
    
    local function UpdateCanvas()
        local lII1IIl11ll1 = math.max(IlIl1111lI1I.AbsoluteContentSize.Y, lIl11III11Il.AbsoluteContentSize.Y)
        I1l111l1I11I.CanvasSize = UDim2.new(0, 0, 0, lII1IIl11ll1 + 20)
    end
    IlIl1111lI1I:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)
    lIl11III11Il:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)
    
    IlIl1llI1ll1.MouseButton1Click:Connect(function()
        if IIIIl1llIlI1 then
            IIIIl1llIlI1.Btn.TextColor3 = l11lllIIIIll.Theme.TextDark
            IIIIl1llIlI1.Frame.Visible = false
            Il1I11l1lI1I:Create(IIIIl1llIlI1.Btn, TweenInfo.new(0.2), {BackgroundColor3 = l11lllIIIIll.Theme.Background}):Play()
        end
        IIIIl1llIlI1 = {Btn = IlIl1llI1ll1, Frame = I1l111l1I11I}
        IlIl1llI1ll1.TextColor3 = l11lllIIIIll.Theme.Accent
        I1l111l1I11I.Visible = true
        Il1I11l1lI1I:Create(IlIl1llI1ll1, TweenInfo.new(0.2), {BackgroundColor3 = l11lllIIIIll.Theme.Foreground}):Play()
    end)
    
    if not IIIIl1llIlI1 then
        IIIIl1llIlI1 = {Btn = IlIl1llI1ll1, Frame = I1l111l1I11I}
        IlIl1llI1ll1.TextColor3 = l11lllIIIIll.Theme.Accent
        I1l111l1I11I.Visible = true
        IlIl1llI1ll1.BackgroundColor3 = l11lllIIIIll.Theme.Foreground
    end
    
    return IlIlI1I1lIIl, III1l1l111Il
end

-- // UI Component Builders
local function CreateSection(Il1l1I1I11l1, title)
    local lIIl1llIIlII = Instance.new("TextLabel")
    lIIl1llIIlII.Size = UDim2.new(1, 0, 0, 20)
    lIIl1llIIlII.BackgroundTransparency = 1
    lIIl1llIIlII.Text = title
    lIIl1llIIlII.TextColor3 = l11lllIIIIll.Theme.Accent
    lIIl1llIIlII.Font = Enum.Font.Code
    lIIl1llIIlII.TextSize = 14
    lIIl1llIIlII.TextXAlignment = Enum.TextXAlignment.Left
    lIIl1llIIlII.Parent = Il1l1I1I11l1
end

local function CreateToggle(Il1l1I1I11l1, text, default, callback)
    local llIlIII1l1II = Instance.new("TextButton")
    llIlIII1l1II.Size = UDim2.new(1, 0, 0, 32)
    llIlIII1l1II.BackgroundColor3 = l11lllIIIIll.Theme.Foreground
    llIlIII1l1II.BackgroundTransparency = 0.2
    llIlIII1l1II.Text = ""
    llIlIII1l1II.AutoButtonColor = false
    llIlIII1l1II.Parent = Il1l1I1I11l1
    Instance.new("UICorner", llIlIII1l1II).CornerRadius = UDim.new(0, 4)
    
    local lIIl1llIIlII = Instance.new("TextLabel")
    lIIl1llIIlII.Size = UDim2.new(1, -40, 1, 0)
    lIIl1llIIlII.Position = UDim2.new(0, 10, 0, 0)
    lIIl1llIIlII.BackgroundTransparency = 1
    lIIl1llIIlII.Text = text
    lIIl1llIIlII.TextColor3 = l11lllIIIIll.Theme.Text
    lIIl1llIIlII.Font = Enum.Font.Code
    lIIl1llIIlII.TextSize = 12
    lIIl1llIIlII.TextXAlignment = Enum.TextXAlignment.Left
    lIIl1llIIlII.Parent = llIlIII1l1II
    
    local lII1I11II1II = Instance.new("Frame")
    lII1I11II1II.Size = UDim2.new(0, 16, 0, 16)
    lII1I11II1II.Position = UDim2.new(1, -26, 0.5, -8)
    lII1I11II1II.BackgroundColor3 = default and l11lllIIIIll.Theme.Accent or l11lllIIIIll.Theme.Background
    lII1I11II1II.Parent = llIlIII1l1II
    Instance.new("UICorner", lII1I11II1II).CornerRadius = UDim.new(0, 4)
    local I1ll1ll11Il1 = Instance.new("UIStroke")
    I1ll1ll11Il1.Color = l11lllIIIIll.Theme.Accent
    I1ll1ll11Il1.Parent = lII1I11II1II
    
    local IlIIIIllI1I1 = default
    llIlIII1l1II.MouseButton1Click:Connect(function()
        IlIIIIllI1I1 = not IlIIIIllI1I1
        Il1I11l1lI1I:Create(lII1I11II1II, TweenInfo.new(0.2), {BackgroundColor3 = IlIIIIllI1I1 and l11lllIIIIll.Theme.Accent or l11lllIIIIll.Theme.Background}):Play()
        callback(IlIIIIllI1I1)
    end)
    
    -- Run initial callback silently
    task.spawn(callback, IlIIIIllI1I1)
end

local function CreateSlider(Il1l1I1I11l1, text, min, lII1IIl11ll1, default, callback)
    local l1IIlI1llIl1 = Instance.new("Frame")
    l1IIlI1llIl1.Size = UDim2.new(1, 0, 0, 45)
    l1IIlI1llIl1.BackgroundColor3 = l11lllIIIIll.Theme.Foreground
    l1IIlI1llIl1.BackgroundTransparency = 0.2
    l1IIlI1llIl1.Parent = Il1l1I1I11l1
    Instance.new("UICorner", l1IIlI1llIl1).CornerRadius = UDim.new(0, 4)
    
    local lIIl1llIIlII = Instance.new("TextLabel")
    lIIl1llIIlII.Size = UDim2.new(1, -10, 0, 20)
    lIIl1llIIlII.Position = UDim2.new(0, 10, 0, 2)
    lIIl1llIIlII.BackgroundTransparency = 1
    lIIl1llIIlII.Text = text .. " : " .. default
    lIIl1llIIlII.TextColor3 = l11lllIIIIll.Theme.Text
    lIIl1llIIlII.Font = Enum.Font.Code
    lIIl1llIIlII.TextSize = 12
    lIIl1llIIlII.TextXAlignment = Enum.TextXAlignment.Left
    lIIl1llIIlII.Parent = l1IIlI1llIl1
    
    local II1Illl1l1I1 = Instance.new("Frame")
    II1Illl1l1I1.Size = UDim2.new(1, -20, 0, 6)
    II1Illl1l1I1.Position = UDim2.new(0, 10, 0, 28)
    II1Illl1l1I1.BackgroundColor3 = l11lllIIIIll.Theme.Background
    II1Illl1l1I1.BorderSizePixel = 0
    II1Illl1l1I1.Parent = l1IIlI1llIl1
    Instance.new("UICorner", II1Illl1l1I1).CornerRadius = UDim.new(1, 0)
    
    local IllI1IIl1lll = Instance.new("Frame")
    IllI1IIl1lll.Size = UDim2.new((default - min) / (lII1IIl11ll1 - min), 0, 1, 0)
    IllI1IIl1lll.BackgroundColor3 = l11lllIIIIll.Theme.Accent
    IllI1IIl1lll.BorderSizePixel = 0
    IllI1IIl1lll.Parent = II1Illl1l1I1
    Instance.new("UICorner", IllI1IIl1lll).CornerRadius = UDim.new(1, 0)
    
    local lIl111I11l11 = Instance.new("TextButton")
    lIl111I11l11.Size = UDim2.new(1, 0, 1, 0)
    lIl111I11l11.BackgroundTransparency = 1
    lIl111I11l11.Text = ""
    lIl111I11l11.Parent = II1Illl1l1I1
    
    local I111111Illll = false
    lIl111I11l11.MouseButton1Down:Connect(function() I111111Illll = true end)
    RegisterConnection(l1lI11lI1I1I.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then I111111Illll = false end end))
    RegisterConnection(l1lI11lI1I1I.InputChanged:Connect(function(input)
        if I111111Illll and input.UserInputType == Enum.UserInputType.MouseMovement then
            local I1IlII11IIll = math.clamp((input.Position.X - II1Illl1l1I1.AbsolutePosition.X) / II1Illl1l1I1.AbsoluteSize.X, 0, 1)
            local III1lII1I111 = math.floor(min + ((lII1IIl11ll1 - min) * I1IlII11IIll))
            IllI1IIl1lll.Size = UDim2.new(I1IlII11IIll, 0, 1, 0)
            lIIl1llIIlII.Text = text .. " : " .. III1lII1I111
            callback(III1lII1I111)
        end
    end))
end

local function CreateKeybind(Il1l1I1I11l1, text, default, callback)
    local llIlIII1l1II = Instance.new("TextButton")
    llIlIII1l1II.Size = UDim2.new(1, 0, 0, 32)
    llIlIII1l1II.BackgroundColor3 = l11lllIIIIll.Theme.Foreground
    llIlIII1l1II.BackgroundTransparency = 0.2
    llIlIII1l1II.Text = ""
    llIlIII1l1II.AutoButtonColor = false
    llIlIII1l1II.Parent = Il1l1I1I11l1
    Instance.new("UICorner", llIlIII1l1II).CornerRadius = UDim.new(0, 4)
    
    local lIIl1llIIlII = Instance.new("TextLabel")
    lIIl1llIIlII.Size = UDim2.new(1, -10, 1, 0)
    lIIl1llIIlII.Position = UDim2.new(0, 10, 0, 0)
    lIIl1llIIlII.BackgroundTransparency = 1
    local II1lIl1ll1I1 = default and (default.Name or default.UserInputType.Name) or "NONE"
    if II1lIl1ll1I1 == "MouseButton2" then II1lIl1ll1I1 = "RMB" elseif II1lIl1ll1I1 == "MouseButton1" then II1lIl1ll1I1 = "LMB" end
    lIIl1llIIlII.Text = text .. " : " .. II1lIl1ll1I1
    lIIl1llIIlII.TextColor3 = l11lllIIIIll.Theme.Text
    lIIl1llIIlII.Font = Enum.Font.Code
    lIIl1llIIlII.TextSize = 12
    lIIl1llIIlII.TextXAlignment = Enum.TextXAlignment.Left
    lIIl1llIIlII.Parent = llIlIII1l1II
    
    local lIIl11l1II11 = false
    llIlIII1l1II.MouseButton1Click:Connect(function()
        if lIIl11l1II11 then return end
        lIIl11l1II11 = true
        lIIl1llIIlII.Text = text .. " : ..."
        lIIl1llIIlII.TextColor3 = l11lllIIIIll.Theme.Accent
        
        local I1lll111l111
        I1lll111l111 = l1lI11lI1I1I.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard or input.UserInputType.Name:find("MouseButton") then
                I1lll111l111:Disconnect()
                lIIl11l1II11 = false
                
                local III1lII1I111 = (input.UserInputType == Enum.UserInputType.Keyboard) and input.KeyCode or input.UserInputType
                local I11l111lIllI = III1lII1I111.Name
                if I11l111lIllI == "MouseButton1" then I11l111lIllI = "LMB"
                elseif I11l111lIllI == "MouseButton2" then I11l111lIllI = "RMB"
                elseif I11l111lIllI == "MouseButton3" then I11l111lIllI = "MMB" end
                
                lIIl1llIIlII.Text = text .. " : " .. I11l111lIllI
                lIIl1llIIlII.TextColor3 = l11lllIIIIll.Theme.Text
                callback(III1lII1I111)
            end
        end)
    end)
    task.spawn(callback, default)
end

local function CreateCycle(Il1l1I1I11l1, text, options, defaultIdx, callback)
    local llIlIII1l1II = Instance.new("TextButton")
    llIlIII1l1II.Size = UDim2.new(1, 0, 0, 32)
    llIlIII1l1II.BackgroundColor3 = l11lllIIIIll.Theme.Foreground
    llIlIII1l1II.BackgroundTransparency = 0.2
    llIlIII1l1II.Text = ""
    llIlIII1l1II.AutoButtonColor = false
    llIlIII1l1II.Parent = Il1l1I1I11l1
    Instance.new("UICorner", llIlIII1l1II).CornerRadius = UDim.new(0, 4)
    
    local lIIl1llIIlII = Instance.new("TextLabel")
    lIIl1llIIlII.Size = UDim2.new(1, -10, 1, 0)
    lIIl1llIIlII.Position = UDim2.new(0, 10, 0, 0)
    lIIl1llIIlII.BackgroundTransparency = 1
    lIIl1llIIlII.Text = text .. " : " .. options[defaultIdx]
    lIIl1llIIlII.TextColor3 = l11lllIIIIll.Theme.Text
    lIIl1llIIlII.Font = Enum.Font.Code
    lIIl1llIIlII.TextSize = 12
    lIIl1llIIlII.TextXAlignment = Enum.TextXAlignment.Left
    lIIl1llIIlII.Parent = llIlIII1l1II
    
    local II1Ill11l1ll = defaultIdx
    llIlIII1l1II.MouseButton1Click:Connect(function()
        II1Ill11l1ll = (II1Ill11l1ll % #options) + 1
        lIIl1llIIlII.Text = text .. " : " .. options[II1Ill11l1ll]
        callback(options[II1Ill11l1ll])
    end)
    task.spawn(callback, options[defaultIdx])
end

-- // ESP System & Renderer
local I111lll11II1 = {}

-- Create reusable Drawing objects for ESP
local function CreateESPDrawings()
    local II11I1I1IIIl = {}
    II11I1I1IIIl.Box = RegisterDrawing(Drawing.new("Square"))
    II11I1I1IIIl.Box.Thickness = 1.5
    II11I1I1IIIl.Box.Filled = false
    
    II11I1I1IIIl.HealthBg = RegisterDrawing(Drawing.new("Line"))
    II11I1I1IIIl.HealthBg.Thickness = 6
    II11I1I1IIIl.HealthBg.Color = Color3.fromRGB(0, 0, 0)
    
    II11I1I1IIIl.HealthFill = RegisterDrawing(Drawing.new("Line"))
    II11I1I1IIIl.HealthFill.Thickness = 4
    
    II11I1I1IIIl.Name = RegisterDrawing(Drawing.new("Text"))
    II11I1I1IIIl.Name.Size = 14
    II11I1I1IIIl.Name.Center = true
    II11I1I1IIIl.Name.Outline = true
    II11I1I1IIIl.Name.Color = Color3.fromRGB(255, 255, 255)
    
    II11I1I1IIIl.Distance = RegisterDrawing(Drawing.new("Text"))
    II11I1I1IIIl.Distance.Size = 12
    II11I1I1IIIl.Distance.Center = true
    II11I1I1IIIl.Distance.Outline = true
    II11I1I1IIIl.Distance.Color = Color3.fromRGB(200, 200, 200)
    
    II11I1I1IIIl.Tracer = RegisterDrawing(Drawing.new("Line"))
    II11I1I1IIIl.Tracer.Thickness = 1
    
    II11I1I1IIIl.HeadDot = RegisterDrawing(Drawing.new("Circle"))
    II11I1I1IIIl.HeadDot.Filled = true
    II11I1I1IIIl.HeadDot.Thickness = 1
    
    II11I1I1IIIl.SkeletonLines = {}
    for i = 1, 14 do
        local IIIlIlIl1lll = RegisterDrawing(Drawing.new("Line"))
        IIIlIlIl1lll.Thickness = 1.5
        IIIlIlIl1lll.Visible = false
        table.insert(II11I1I1IIIl.SkeletonLines, IIIlIlIl1lll)
    end
    
    return II11I1I1IIIl
end

local function ClearDrawings(II11I1I1IIIl)
    if not II11I1I1IIIl then return end
    II11I1I1IIIl.Box.Visible = false II11I1I1IIIl.HealthBg.Visible = false II11I1I1IIIl.HealthFill.Visible = false
    II11I1I1IIIl.Name.Visible = false II11I1I1IIIl.Distance.Visible = false II11I1I1IIIl.Tracer.Visible = false II11I1I1IIIl.HeadDot.Visible = false
    for _, IIIlIlIl1lll in ipairs(II11I1I1IIIl.SkeletonLines) do IIIlIlIl1lll.Visible = false end
end

-- ESP Target Gatherer Loop (Runs slowly to preserve FPS)
task.spawn(function()
    while I1Il1IlI11II.Parent do
        local lIl11I11I1lI = {}
        
        local l1lI1IIl1IIl = l11lllIIIIll.ESP.Player.Box or l11lllIIIIll.ESP.Player.Name or l11lllIIIIll.ESP.Player.Distance or l11lllIIIIll.ESP.Player.HealthBar or l11lllIIIIll.ESP.Player.Line or l11lllIIIIll.ESP.Player.Skeleton or l11lllIIIIll.ESP.Player.HeadDot
        local llll11ll11Il = l11lllIIIIll.ESP.NPC.Box or l11lllIIIIll.ESP.NPC.Name or l11lllIIIIll.ESP.NPC.Distance or l11lllIIIIll.ESP.NPC.HealthBar or l11lllIIIIll.ESP.NPC.Line or l11lllIIIIll.ESP.NPC.Skeleton or l11lllIIIIll.ESP.NPC.HeadDot
        local lIIllI11111l = l11lllIIIIll.ESP.Exit.Box or l11lllIIIIll.ESP.Exit.Name or l11lllIIIIll.ESP.Exit.Distance
        
        -- Entities in Workspace (Players + Enemy NPCs)
        -- User noted: "player character humanoid is on workspace"
        if l1lI1IIl1IIl or llll11ll11Il then
            for _, obj in pairs(lIIlIl1111Il:GetDescendants()) do
                if obj:IsA("Model") and obj ~= I1IIl1IIl1II.Character then
                    local I1Il11Illl11 = obj:FindFirstChild("Humanoid")
                    local II111llIII1I = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso")
                    if I1Il11Illl11 and II111llIII1I and I1Il11Illl11.Health > 0 then
                        local l1llIl11l1Il = III11l11I1Il:GetPlayerFromCharacter(obj) ~= nil
                        if (l1llIl11l1Il and l1lI1IIl1IIl) or (not l1llIl11l1Il and llll11ll11Il) then
                            local lllI11ll1lIl = l1llIl11l1Il and "Player" or "NPC"
                            local IIlIl1Ill1II = l1llIl11l1Il and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 50, 50)
                            table.insert(lIl11I11I1lI, {Obj = obj, Hrp = II111llIII1I, Hum = I1Il11Illl11, Type = lllI11ll1lIl, Name = obj.Name, Color = IIlIl1Ill1II})
                        end
                    end
                end
            end
        end
        
        -- Exits
        if lIIllI11111l then
            local II1l1Ill1I11 = lIIlIl1111Il:FindFirstChild("NoCollision")
            if II1l1Ill1I11 and II1l1Ill1I11:FindFirstChild("ExitLocations") then
                for _, exit in pairs(II1l1Ill1I11.ExitLocations:GetChildren()) do
                    table.insert(lIl11I11I1lI, {Obj = exit, Hrp = exit, Type = "Exit", Name = "Extraction", Color = Color3.fromRGB(0, 200, 255)})
                end
            end
        end
        
        I111lll11II1 = lIl11I11I1lI
        task.wait(1)
    end
end)

local ll1I1I11llll = {}

-- Core ESP Render Loop (Runs every frame)
RegisterConnection(lIlI1l111II1.RenderStepped:Connect(function()
    local l1llIIlIlIlI = {}
    local I1llll1111I1 = Vector2.new(lIII1lI1l1lI.ViewportSize.X / 2, lIII1lI1l1lI.ViewportSize.Y)
    local llll1llIIllI = I1IIl1IIl1II.Character and I1IIl1IIl1II.Character:FindFirstChild("HumanoidRootPart") and I1IIl1IIl1II.Character.HumanoidRootPart.Position
    
    for _, t in ipairs(I111lll11II1) do
        if not t.Obj or not t.Obj.Parent then continue end
        
        local IlllllIl1l11 = llll1llIIllI and (llll1llIIllI - t.Hrp.Position).Magnitude or 0
        if IlllllIl1l11 > l11lllIIIIll.ESP.MaxDistance then continue end
        
        l1llIIlIlIlI[t.Obj] = true
        if not ll1I1I11llll[t.Obj] then ll1I1I11llll[t.Obj] = CreateESPDrawings() end
        local II11I1I1IIIl = ll1I1I11llll[t.Obj]
        
        local IIll1I111l11, Il1IlI1I1I1l = lIII1lI1l1lI:WorldToViewportPoint(t.Hrp.Position)
        
        -- Entity specifics
        local Ill1II11lIlI = t.Obj:FindFirstChild("Head")
        local Il1lII1IIIll = Ill1II11lIlI and Ill1II11lIlI.Position + Vector3.new(0, 0.5, 0) or t.Hrp.Position + Vector3.new(0, 3, 0)
        local II1I1l1I1I1l = t.Hrp.Position - Vector3.new(0, 3, 0)
        
        local I1lII1Illl1l, l1l1IIlIIII1 = lIII1lI1l1lI:WorldToViewportPoint(Il1lII1IIIll)
        local Illl1II1111l, l1IlIlIl11I1 = lIII1lI1l1lI:WorldToViewportPoint(II1I1l1I1I1l)
        
        local lIlIlll1l11l = l11lllIIIIll.ESP[t.Type]
        
        if Il1IlI1I1I1l and l1l1IIlIIII1 and l1IlIlIl11I1 then
            local l1l1llIlllII = math.abs(Illl1II1111l.Y - I1lII1Illl1l.Y)
            local lIII1l1lIl1l = l1l1llIlllII * 0.6
            
            -- Box
            if lIlIlll1l11l and lIlIlll1l11l.Box then
                II11I1I1IIIl.Box.Size = Vector2.new(lIII1l1lIl1l, l1l1llIlllII)
                II11I1I1IIIl.Box.Position = Vector2.new(I1lII1Illl1l.X - lIII1l1lIl1l/2, I1lII1Illl1l.Y)
                II11I1I1IIIl.Box.Color = t.Color
                II11I1I1IIIl.Box.Visible = true
            else II11I1I1IIIl.Box.Visible = false end
            
            -- Health Bar
            if lIlIlll1l11l and lIlIlll1l11l.HealthBar and t.Hum then
                local lll1llI1lII1 = math.clamp(t.Hum.Health / t.Hum.MaxHealth, 0, 1)
                local lllIIlIII1l1 = l1l1llIlllII * lll1llI1lII1
                
                II11I1I1IIIl.HealthBg.From = Vector2.new(I1lII1Illl1l.X - lIII1l1lIl1l/2 - 8, I1lII1Illl1l.Y)
                II11I1I1IIIl.HealthBg.To = Vector2.new(I1lII1Illl1l.X - lIII1l1lIl1l/2 - 8, Illl1II1111l.Y)
                II11I1I1IIIl.HealthBg.Visible = true
                
                II11I1I1IIIl.HealthFill.From = Vector2.new(I1lII1Illl1l.X - lIII1l1lIl1l/2 - 8, Illl1II1111l.Y)
                II11I1I1IIIl.HealthFill.To = Vector2.new(I1lII1Illl1l.X - lIII1l1lIl1l/2 - 8, Illl1II1111l.Y - lllIIlIII1l1)
                II11I1I1IIIl.HealthFill.Color = Color3.fromHSV(lll1llI1lII1 * 0.3, 1, 1)
                II11I1I1IIIl.HealthFill.Visible = true
            else II11I1I1IIIl.HealthBg.Visible = false II11I1I1IIIl.HealthFill.Visible = false end
            
            -- Text (Name / Distance)
            if lIlIlll1l11l and lIlIlll1l11l.Name then
                II11I1I1IIIl.Name.Text = string.format("[%s]", t.Name)
                II11I1I1IIIl.Name.Position = Vector2.new(I1lII1Illl1l.X, I1lII1Illl1l.Y - 18)
                II11I1I1IIIl.Name.Color = t.Color
                II11I1I1IIIl.Name.Visible = true
            else II11I1I1IIIl.Name.Visible = false end
            
            if lIlIlll1l11l and lIlIlll1l11l.Distance then
                II11I1I1IIIl.Distance.Text = string.format("%dm", math.floor(IlllllIl1l11))
                II11I1I1IIIl.Distance.Position = Vector2.new(Illl1II1111l.X, Illl1II1111l.Y + 2)
                II11I1I1IIIl.Distance.Visible = true
            else II11I1I1IIIl.Distance.Visible = false end
            
            -- Tracer Line
            if lIlIlll1l11l and lIlIlll1l11l.Line then
                II11I1I1IIIl.Tracer.From = I1llll1111I1
                II11I1I1IIIl.Tracer.To = Vector2.new(Illl1II1111l.X, Illl1II1111l.Y)
                II11I1I1IIIl.Tracer.Color = t.Color
                II11I1I1IIIl.Tracer.Visible = true
            else II11I1I1IIIl.Tracer.Visible = false end
            
            -- Head Dot
            if lIlIlll1l11l and lIlIlll1l11l.HeadDot and Ill1II11lIlI then
                local I11l1llIlII1, IIllllIII11l = lIII1lI1l1lI:WorldToViewportPoint(Ill1II11lIlI.Position)
                if IIllllIII11l then
                    II11I1I1IIIl.HeadDot.Position = Vector2.new(I11l1llIlII1.X, I11l1llIlII1.Y)
                    II11I1I1IIIl.HeadDot.Radius = math.clamp(100 / IlllllIl1l11, 2, 10)
                    II11I1I1IIIl.HeadDot.Color = l11lllIIIIll.Theme.Accent
                    II11I1I1IIIl.HeadDot.Visible = true
                else II11I1I1IIIl.HeadDot.Visible = false end
            else II11I1I1IIIl.HeadDot.Visible = false end
            
            -- 3D Skeleton
            if lIlIlll1l11l and lIlIlll1l11l.Skeleton and (t.Type == "Player" or t.Type == "NPC") then
                local I1l1l1l1Il11 = t.Obj:FindFirstChild("UpperTorso") ~= nil
                local lII1II1l1I1I = I1l1l1l1Il11 and {
                    {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
                    {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
                    {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
                    {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
                    {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"}
                } or {
                    {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"},
                    {"Torso", "Left Leg"}, {"Torso", "Right Leg"}
                }
                
                for i, p in ipairs(lII1II1l1I1I) do
                    local Il1II1lI1I1l = t.Obj:FindFirstChild(p[1]) or t.Obj:FindFirstChild(p[1]:gsub("Upper", ""):gsub("Lower", ""))
                    local lIlI1lll1I1l = t.Obj:FindFirstChild(p[2]) or t.Obj:FindFirstChild(p[2]:gsub("Upper", ""):gsub("Lower", ""))
                    local l1lI1I11lllI = II11I1I1IIIl.SkeletonLines[i]
                    if Il1II1lI1I1l and lIlI1lll1I1l and l1lI1I11lllI then
                        local ll1Il1lll111, lllIlIIl1ll1 = lIII1lI1l1lI:WorldToViewportPoint(Il1II1lI1I1l.Position)
                        local I1l1l11lII1I, IlIl1l1I11I1 = lIII1lI1l1lI:WorldToViewportPoint(lIlI1lll1I1l.Position)
                        if lllIlIIl1ll1 and IlIl1l1I11I1 then
                            l1lI1I11lllI.From = Vector2.new(ll1Il1lll111.X, ll1Il1lll111.Y)
                            l1lI1I11lllI.To = Vector2.new(I1l1l11lII1I.X, I1l1l11lII1I.Y)
                            l1lI1I11lllI.Color = t.Color
                            l1lI1I11lllI.Visible = true
                        else l1lI1I11lllI.Visible = false end
                    elseif l1lI1I11lllI then l1lI1I11lllI.Visible = false end
                end
                for i = #lII1II1l1I1I + 1, #II11I1I1IIIl.SkeletonLines do II11I1I1IIIl.SkeletonLines[i].Visible = false end
            else
                for _, l1lI1I11lllI in ipairs(II11I1I1IIIl.SkeletonLines) do l1lI1I11lllI.Visible = false end
            end
            
        else
            ClearDrawings(II11I1I1IIIl)
        end
    end
    
    -- Cleanup inactive drawings
    for obj, II11I1I1IIIl in pairs(ll1I1I11llll) do
        if not l1llIIlIlIlI[obj] then
            ClearDrawings(II11I1I1IIIl)
            -- Note: Memory cleanup for disconnected objects happens gracefully
        end
    end
end))

-- // Combat Logic System

local function GetClosestTarget()
    local IllI11IIll1I, lI1llIl11lI1 = nil, math.huge
    local I11llII1l11l = l1lI11lI1I1I:GetMouseLocation()
    
    local l111lII1lllI = {}
    for _, p in pairs(III11l11I1Il:GetPlayers()) do if p ~= I1IIl1IIl1II and p.Character then table.insert(l111lII1lllI, p.Character) end end
    for _, obj in pairs(lIIlIl1111Il:GetDescendants()) do
        if obj:IsA("Model") and obj ~= I1IIl1IIl1II.Character and obj:FindFirstChild("Humanoid") and not III11l11I1Il:GetPlayerFromCharacter(obj) then
            table.insert(l111lII1lllI, obj)
        end
    end

    for _, char in ipairs(l111lII1lllI) do
        local I1Il11Illl11 = char:FindFirstChild("Humanoid")
        local l1Ill111l111 = char:FindFirstChild(l11lllIIIIll.Combat.AimPart) or char:FindFirstChild("Head") or char:FindFirstChild("Torso")
        if I1Il11Illl11 and I1Il11Illl11.Health > 0 and l1Ill111l111 then
            local IIll1I111l11, Il1IlI1I1I1l = lIII1lI1l1lI:WorldToViewportPoint(l1Ill111l111.Position)
            if Il1IlI1I1I1l then
                local IlllllIl1l11 = (I11llII1l11l - Vector2.new(IIll1I111l11.X, IIll1I111l11.Y)).Magnitude
                if IlllllIl1l11 < lI1llIl11lI1 then
                    lI1llIl11lI1 = IlllllIl1l11
                    IllI11IIll1I = l1Ill111l111
                end
            end
        end
    end
    return IllI11IIll1I
end

local I1II11IIl1II = nil

RegisterConnection(lIlI1l111II1.RenderStepped:Connect(function()

    local III1llIll1ll = false
    if l11lllIIIIll.Combat.Aimbot then
        local lII1llIIIllI = l11lllIIIIll.Combat.AimKey
        if type(lII1llIIIllI) == "userdata" then
            if tostring(lII1llIIIllI):find("MouseButton") then III1llIll1ll = l1lI11lI1I1I:IsMouseButtonPressed(lII1llIIIllI)
            else III1llIll1ll = l1lI11lI1I1I:IsKeyDown(lII1llIIIllI) end
        end
    end
        
    -- Main Aimbot Lock
    if III1llIll1ll then
        if not I1II11IIl1II then
            I1II11IIl1II = GetClosestTarget()
        end
        
        if I1II11IIl1II then
            local IIIlIlIllI11 = I1II11IIl1II.Parent
            if not IIIlIlIllI11 or not IIIlIlIllI11:FindFirstChild("Humanoid") or IIIlIlIllI11.Humanoid.Health <= 0 then
                I1II11IIl1II = nil
            else
                local II1lIlI1l1II = I1II11IIl1II.Position
                -- If aiming at Head, adjust position to the front of the face
                if I1II11IIl1II.Name == "Head" then
                    II1lIlI1l1II = II1lIlI1l1II + (I1II11IIl1II.CFrame.LookVector * (I1II11IIl1II.Size.Z / 2))
                end
                lIII1lI1l1lI.CFrame = CFrame.new(lIII1lI1l1lI.CFrame.Position, II1lIlI1l1II)
            end
        end
    else
        I1II11IIl1II = nil
    end
end))

-- Weapon Mods (No Recoil)
task.spawn(function()
    while I1Il1IlI11II.Parent do
        task.wait(2)
        if (l11lllIIIIll.Combat.NoRecoil or l11lllIIIIll.Combat.InstaHit) and getgc then
            pcall(function()
                for _, v in pairs(getgc(true)) do
                    if type(v) == "table" then
                        if l11lllIIIIll.Combat.NoRecoil then
                            for _, k in ipairs({"Recoil", "CameraRecoil", "Kick", "KickUp", "KickDown", "KickLeft", "KickRight", "VRecoil", "HRecoil", "RecoilMin", "RecoilMax", "CamKickMin", "CamKickMax"}) do
                                local III1lII1I111 = rawget(v, k)
                                if type(III1lII1I111) == "number" then rawset(v, k, 0)
                                elseif type(III1lII1I111) == "table" and #III1lII1I111 > 0 then rawset(v, k, {0,0,0})
                                elseif typeof(III1lII1I111) == "Vector3" then rawset(v, k, Vector3.new(0,0,0))
                                elseif typeof(III1lII1I111) == "CFrame" then rawset(v, k, CFrame.new()) end
                            end
                        end
                        if l11lllIIIIll.Combat.InstaHit then
                            -- Safely modify highly specific bullet keys
                            for _, k in ipairs({"BulletSpeed", "MuzzleVelocity", "ProjectileSpeed", "InitialVelocity"}) do
                                if type(rawget(v, k)) == "number" then rawset(v, k, 3000) end
                            end
                            for _, k in ipairs({"BulletDrop", "ProjectileDrop", "BulletGravity"}) do
                                if type(rawget(v, k)) == "number" then rawset(v, k, 0) end
                            end
                            
                            -- Only touch generic names ("Speed", "Gravity") if we verify this is a weapon/bullet table
                            local Il1l1lllIll1 = rawget(v, "Damage") or rawget(v, "BaseDamage") or rawget(v, "Penetration") or rawget(v, "Hitbox")
                            if Il1l1lllIll1 then
                                if type(rawget(v, "Speed")) == "number" then rawset(v, "Speed", 3000) end
                                if type(rawget(v, "Velocity")) == "number" then rawset(v, "Velocity", 3000) end
                                if type(rawget(v, "Gravity")) == "number" then rawset(v, "Gravity", 0) end
                                if type(rawget(v, "Drop")) == "number" then rawset(v, "Drop", 0) end
                            end
                        end
                    end
                end
            end)
        end
    end
end)

-- Zoom Logic
RegisterConnection(lIlI1l111II1.RenderStepped:Connect(function()
    if l11lllIIIIll.Character.ZoomEnabled then
        lIII1lI1l1lI.FieldOfView = l11lllIIIIll.Character.ZoomFOV
    end
end))

RegisterConnection(l1lI11lI1I1I.InputBegan:Connect(function(input, l1llIIlIlIlI)
    if l1llIIlIlIlI then return end
    local l11ll111I1Il = false
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if input.KeyCode == l11lllIIIIll.Character.ZoomKey then l11ll111I1Il = true end
    elseif input.UserInputType.Name:find("MouseButton") then
        if input.UserInputType == l11lllIIIIll.Character.ZoomKey then l11ll111I1Il = true end
    end
    
    if l11ll111I1Il then
        l11lllIIIIll.Character.ZoomEnabled = not l11lllIIIIll.Character.ZoomEnabled
        if not l11lllIIIIll.Character.ZoomEnabled then lIII1lI1l1lI.FieldOfView = 70 end
    end
end))

-- // TABS CREATION // --

-- 1. COMBAT TAB
local IIll1lll111l, Il1I1IIIIl11 = CreateTab("Combat")
CreateSection(IIll1lll111l, "AIM ASSIST")
CreateToggle(IIll1lll111l, "Enable Aimbot", false, function(v) l11lllIIIIll.Combat.Aimbot = v end)
CreateCycle(IIll1lll111l, "Aim Part", {"Head", "Torso"}, 1, function(v) l11lllIIIIll.Combat.AimPart = v end)
CreateKeybind(IIll1lll111l, "Aim Key", Enum.UserInputType.MouseButton2, function(v) l11lllIIIIll.Combat.AimKey = v end)

CreateSection(Il1I1IIIIl11, "WEAPON MODS")
CreateToggle(Il1I1IIIIl11, "No Recoil", false, function(v) l11lllIIIIll.Combat.NoRecoil = v end)
CreateToggle(Il1I1IIIIl11, "Instant Hit", false, function(v) l11lllIIIIll.Combat.InstaHit = v end)

-- 2. CHARACTER TAB
local lllI11111ll1, I1I1II1Il1l1 = CreateTab("Character")
CreateSection(lllI11111ll1, "ZOOM")
CreateKeybind(lllI11111ll1, "Zoom Key", Enum.KeyCode.Z, function(v) l11lllIIIIll.Character.ZoomKey = v end)
CreateSlider(lllI11111ll1, "Zoom FOV", 1, 120, 20, function(v) l11lllIIIIll.Character.ZoomFOV = v end)

CreateSection(I1I1II1Il1l1, "VISUALS")
CreateToggle(I1I1II1Il1l1, "Fullbright", false, function(v)
    if v then
        game.Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        game.Lighting.Brightness = 2
    else
        game.Lighting.Ambient = Color3.fromRGB(0, 0, 0)
        game.Lighting.Brightness = 1
    end
end)
CreateSlider(I1I1II1Il1l1, "Field of View", 70, 120, 70, function(v)
    lIII1lI1l1lI.FieldOfView = v
end)

-- 3. ESP TAB (The major overhaul)
local lIl1ll1II111, l1llII1Il1ll = CreateTab("ESP")
CreateSection(lIl1ll1II111, "MASTER CONTROLS")
CreateSlider(lIl1ll1II111, "Max Distance", 100, 5000, 500, function(v) l11lllIIIIll.ESP.MaxDistance = v end)

CreateSection(lIl1ll1II111, "PLAYER ESP")
CreateToggle(lIl1ll1II111, "Show Box", false, function(v) l11lllIIIIll.ESP.Player.Box = v end)
CreateToggle(lIl1ll1II111, "Show Name", false, function(v) l11lllIIIIll.ESP.Player.Name = v end)
CreateToggle(lIl1ll1II111, "Show Distance", false, function(v) l11lllIIIIll.ESP.Player.Distance = v end)
CreateToggle(lIl1ll1II111, "Show Health Bar", false, function(v) l11lllIIIIll.ESP.Player.HealthBar = v end)
CreateToggle(lIl1ll1II111, "Show Tracer Lines", false, function(v) l11lllIIIIll.ESP.Player.Line = v end)
CreateToggle(lIl1ll1II111, "Show 3D Skeleton Rig", false, function(v) l11lllIIIIll.ESP.Player.Skeleton = v end)
CreateToggle(lIl1ll1II111, "Show Head Dot", false, function(v) l11lllIIIIll.ESP.Player.HeadDot = v end)

CreateSection(l1llII1Il1ll, "NPC ESP")
CreateToggle(l1llII1Il1ll, "Show Box", false, function(v) l11lllIIIIll.ESP.NPC.Box = v end)
CreateToggle(l1llII1Il1ll, "Show Name", false, function(v) l11lllIIIIll.ESP.NPC.Name = v end)
CreateToggle(l1llII1Il1ll, "Show Distance", false, function(v) l11lllIIIIll.ESP.NPC.Distance = v end)
CreateToggle(l1llII1Il1ll, "Show Health Bar", false, function(v) l11lllIIIIll.ESP.NPC.HealthBar = v end)
CreateToggle(l1llII1Il1ll, "Show Tracer Lines", false, function(v) l11lllIIIIll.ESP.NPC.Line = v end)
CreateToggle(l1llII1Il1ll, "Show 3D Skeleton Rig", false, function(v) l11lllIIIIll.ESP.NPC.Skeleton = v end)
CreateToggle(l1llII1Il1ll, "Show Head Dot", false, function(v) l11lllIIIIll.ESP.NPC.HeadDot = v end)

CreateSection(l1llII1Il1ll, "EXTRACTION ESP")
CreateToggle(l1llII1Il1ll, "Show Box", false, function(v) l11lllIIIIll.ESP.Exit.Box = v end)
CreateToggle(l1llII1Il1ll, "Show Name", false, function(v) l11lllIIIIll.ESP.Exit.Name = v end)
CreateToggle(l1llII1Il1ll, "Show Distance", false, function(v) l11lllIIIIll.ESP.Exit.Distance = v end)

-- 4. LOOT TAB
local lI1lI1llI11I, IIII11lllIII = CreateTab("Loot")
CreateSection(lI1lI1llI11I, "CONTAINERS")
CreateToggle(lI1lI1llI11I, "Show Military Crates", false, function(v) l11lllIIIIll.ESP.Military = v end)
CreateToggle(lI1lI1llI11I, "Show Medical Bags", false, function(v) l11lllIIIIll.ESP.Medical = v end)
CreateToggle(lI1lI1llI11I, "Show Toolboxes", false, function(v) l11lllIIIIll.ESP.Tools = v end)

CreateSection(IIII11lllIII, "WORLD LOOT")
CreateToggle(IIII11lllIII, "Show Dropped Items", false, function(v) l11lllIIIIll.ESP.Dropped = v end)
CreateToggle(IIII11lllIII, "Show Claymores / Mines", false, function(v) l11lllIIIIll.ESP.Mines = v end)

-- System Toggle Bind (RightControl)
RegisterConnection(l1lI11lI1I1I.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.RightControl then
        llI11III11I1.Visible = not llI11III11I1.Visible
    end
end))

Notify("System Online", "Welcome to Project Delta Premium.", 3)
