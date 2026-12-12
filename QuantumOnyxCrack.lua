-- ============================================================
--  NHATHUYDEVX HUB
-- ============================================================
local HUB_NAME   = "NhatHuyDEVX Hub"
local DISCORD    = "https://discord.gg/huynguyen03014"
local SCRIPT_URL = "https://raw.githubusercontent.com/huyvipoxtk3-lang/NhatHuyDEV/refs/heads/main/BloxFruit.lua"
-- ============================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- ============ HÀM TIỆN ÍCH ============

local function Tween(obj, props, t, style, dir)
    style = style or Enum.EasingStyle.Quint
    dir = dir or Enum.EasingDirection.Out
    TweenService:Create(obj, TweenInfo.new(t, style, dir), props):Play()
end

local function Protect(gui)
    local env = (getgenv and getgenv()) or _G
    if env.HIDEUI then
        gui.Parent = env.HIDEUI
    elseif gethui then
        gui.Parent = gethui()
    elseif syn and syn.protect_gui then
        syn.protect_gui(gui)
        gui.Parent = game:GetService("CoreGui")
    else
        gui.Parent = game:GetService("CoreGui")
    end
end

local function New(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props) do
        if k ~= "Children" and k ~= "Parent" then
            pcall(function() inst[k] = v end)
        end
    end
    if props.Children then
        for _, c in ipairs(props.Children) do
            pcall(function() c.Parent = inst end)
        end
    end
    inst.Parent = props.Parent or parent
    return inst
end

local function CircleRipple(btn, mx, my)
    task.spawn(function()
        btn.ClipsDescendants = true
        local nx = mx - btn.AbsolutePosition.X
        local ny = my - btn.AbsolutePosition.Y
        local sz = math.max(btn.AbsoluteSize.X, btn.AbsoluteSize.Y) * 1.6
        local c = New("ImageLabel", {
            Name = "Ripple",
            Image = "rbxassetid://266543268",
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            ImageTransparency = 0.82,
            BackgroundTransparency = 1,
            ZIndex = btn.ZIndex + 5,
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0, nx, 0, ny),
        }, btn)
        Tween(c, { Size = UDim2.new(0, sz, 0, sz), Position = UDim2.new(0.5, -sz/2, 0.5, -sz/2) }, 0.45, Enum.EasingStyle.Quad)
        Tween(c, { ImageTransparency = 1 }, 0.45, Enum.EasingStyle.Linear)
        task.wait(0.46)
        c:Destroy()
    end)
end

local function Notify(title, desc, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title or HUB_NAME,
            Text = desc or "",
            Duration = duration or 5,
        })
    end)
end

-- ============ TẢI SCRIPT (KHÔNG KEY) ============

local function LoadScript()
    local ok, err = pcall(function()
        loadstring(game:HttpGet(SCRIPT_URL))()
    end)

    if not ok then
        warn("[" .. HUB_NAME .. "] Load lỗi: " .. tostring(err))
        Notify("Lỗi", "Không tải được script. Kiểm tra URL!", 5)
    end
end

-- ============ UI ============

local function ShowSimpleUI()
    local SG = Instance.new("ScreenGui")
    SG.Name = "NhatHuyDEVX_" .. tostring(math.random(1e6))
    SG.ZIndexBehavior = Enum.ZIndexBehavior.Global
    SG.ResetOnSpawn = false
    SG.IgnoreGuiInset = true
    Protect(SG)

    local Card = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 300, 0, 180),
        BackgroundColor3 = Color3.fromRGB(15, 12, 24),
        BorderSizePixel = 0,
        Parent = SG,
        Children = {
            New("UICorner", { CornerRadius = UDim.new(0, 14) }),
            New("UIStroke", {
                Color = Color3.fromRGB(120, 60, 220),
                Transparency = 0.3,
                Thickness = 1.5,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }),
        }
    })

    New("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 18),
        Size = UDim2.new(1, 0, 0, 24),
        Font = Enum.Font.FredokaOne,
        Text = HUB_NAME,
        TextColor3 = Color3.fromRGB(220, 200, 255),
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = Card
    })

    New("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 46),
        Size = UDim2.new(1, 0, 0, 16),
        Font = Enum.Font.Gotham,
        Text = "Free • No Key",
        TextColor3 = Color3.fromRGB(130, 220, 160),
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = Card
    })

    local LoadBtn = New("TextButton", {
        Position = UDim2.new(0.5, -100, 0, 78),
        Size = UDim2.new(0, 200, 0, 40),
        BackgroundColor3 = Color3.fromRGB(65, 25, 130),
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        ClipsDescendants = true,
        Parent = Card,
        Children = {
            New("UICorner", { CornerRadius = UDim.new(0, 8) }),
            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Font = Enum.Font.FredokaOne,
                Text = "LOAD SCRIPT",
                TextColor3 = Color3.fromRGB(225, 180, 255),
                TextSize = 15,
                TextXAlignment = Enum.TextXAlignment.Center,
            })
        }
    })

    LoadBtn.MouseEnter:Connect(function()
        Tween(LoadBtn, { BackgroundColor3 = Color3.fromRGB(85, 35, 160) }, 0.12)
    end)
    LoadBtn.MouseLeave:Connect(function()
        Tween(LoadBtn, { BackgroundColor3 = Color3.fromRGB(65, 25, 130) }, 0.16)
    end)
    LoadBtn.MouseButton1Click:Connect(function()
        CircleRipple(LoadBtn, Mouse.X, Mouse.Y)
        Notify("Loading", "Đang tải script...", 3)
        task.wait(0.3)
        SG:Destroy()
        LoadScript()
    end)

    local DiscordBtn = New("TextButton", {
        Position = UDim2.new(0.5, -100, 0, 128),
        Size = UDim2.new(0, 200, 0, 28),
        BackgroundColor3 = Color3.fromRGB(30, 45, 90),
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "Discord",
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(150, 195, 255),
        TextSize = 11,
        Parent = Card,
        Children = { New("UICorner", { CornerRadius = UDim.new(0, 6) }) }
    })
    DiscordBtn.MouseButton1Click:Connect(function()
        pcall(function() (setclipboard or toclipboard)(DISCORD) end)
        Notify("Copied", "Đã copy link Discord!", 3)
    end)

    local CloseBtn = New("TextButton", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -8, 0, 8),
        Size = UDim2.new(0, 22, 0, 22),
        BackgroundColor3 = Color3.fromRGB(180, 50, 50),
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "X",
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 12,
        Parent = Card,
        Children = { New("UICorner", { CornerRadius = UDim.new(1, 0) }) }
    })
    CloseBtn.MouseButton1Click:Connect(function() SG:Destroy() end)
end

-- ============ KHỞI CHẠY ============

Notify(HUB_NAME, "Đang khởi động...", 3)
task.wait(0.3)
ShowSimpleUI()
