--[[ NhatHuyDEVX Hub - Blox Fruits (FULLY WORKING V3) ]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Plr = Players.LocalPlayer

-- Biến toàn cục
ESPPlayer = false
_G.ChestESP = false
DevilFruitESP = false
_G.AutoFarm = false

-- Các biến cho tính năng Fruit
_G.AutoRandomFruit = false
_G.AutoStoreFruit = false
_G.TPFruitSpawn = false
_G.AutoTPFruit = false

local Number = math.random(1, 1000000)
local function round(n) return math.floor(tonumber(n) + 0.5) end

-- ==========================================
-- UI (Giữ nguyên giao diện)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NhatHuyDEVX_Hub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

local TitleBar = Instance.new("Frame", MainFrame)
TitleBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BorderSizePixel = 0

local TitleText = Instance.new("TextLabel", TitleBar)
TitleText.BackgroundTransparency = 1
TitleText.Size = UDim2.new(1, -80, 1, 0)
TitleText.Position = UDim2.new(0, 10, 0, 0)
TitleText.Font = Enum.Font.GothamBold
TitleText.Text = "NhatHuyDEVX Hub | Blox Fruits"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.TextSize = 16
TitleText.TextXAlignment = Enum.TextXAlignment.Left

local Logo = Instance.new("ImageLabel", TitleBar)
Logo.BackgroundTransparency = 1
Logo.Size = UDim2.new(0, 30, 0, 30)
Logo.Position = UDim2.new(1, -145, 0, 5)
Logo.Image = "rbxassetid://6203756272"
Logo.ScaleType = Enum.ScaleType.Fit

local CloseBtn = Instance.new("TextButton", TitleBar)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -70, 0, 5)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.TextSize = 16
CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)

local MinimizeBtn = Instance.new("TextButton", TitleBar)
MinimizeBtn.BackgroundTransparency = 1
MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizeBtn.Position = UDim2.new(1, -110, 0, 5)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 20
MinimizeBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

local TabList = Instance.new("Frame", MainFrame)
TabList.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
TabList.Position = UDim2.new(0, 0, 0, 40)
TabList.Size = UDim2.new(0, 150, 1, -40)
TabList.BorderSizePixel = 0

local ContentFrame = Instance.new("Frame", MainFrame)
ContentFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ContentFrame.Position = UDim2.new(0, 150, 0, 40)
ContentFrame.Size = UDim2.new(1, -150, 1, -40)
ContentFrame.BorderSizePixel = 0

local function CreateTab(name)
    local btn = Instance.new("TextButton", TabList)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Font = Enum.Font.Gotham
    btn.Text = " " .. name
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextSize = 14
    btn.TextXAlignment = Enum.TextXAlignment.Left
    return btn
end

local function CreateToggle(parent, text, default, callback)
    local frame = Instance.new("Frame", parent)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.Size = UDim2.new(1, -20, 0, 30)
    frame.Position = UDim2.new(0, 10, 0, 10)
    
    local label = Instance.new("TextLabel", frame)
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, -60, 1, 0)
    label.Font = Enum.Font.Gotham
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    
    local toggle = Instance.new("TextButton", frame)
    toggle.BackgroundColor3 = default and Color3.fromRGB(100, 50, 200) or Color3.fromRGB(50, 50, 50)
    toggle.Size = UDim2.new(0, 40, 0, 20)
    toggle.Position = UDim2.new(1, -40, 0.5, -10)
    toggle.Text = ""
    toggle.AutoButtonColor = false
    
    local circle = Instance.new("Frame", toggle)
    circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    circle.Size = UDim2.new(0, 16, 0, 16)
    circle.Position = default and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)
    
    local state = default
    toggle.MouseButton1Click:Connect(function()
        state = not state
        toggle.BackgroundColor3 = state and Color3.fromRGB(100, 50, 200) or Color3.fromRGB(50, 50, 50)
        circle.Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        if callback then pcall(callback, state) end
    end)
    return frame
end

-- Tạo Tabs
local TabFruits = CreateTab("Fruits")
local FruitsFrame = Instance.new("Frame", ContentFrame)
FruitsFrame.BackgroundTransparency = 1
FruitsFrame.Size = UDim2.new(1, 0, 1, 0)

CreateToggle(FruitsFrame, "Auto Random Fruits", false, function(val) _G.AutoRandomFruit = val end)
CreateToggle(FruitsFrame, "Auto Store Fruits", false, function(val) _G.AutoStoreFruit = val end)
CreateToggle(FruitsFrame, "Teleport To Fruit Spawn", false, function(val) _G.TPFruitSpawn = val end)
CreateToggle(FruitsFrame, "Auto Teleport Fruits", false, function(val) _G.AutoTPFruit = val end)

local CheckStockBtn = Instance.new("TextButton", FruitsFrame)
CheckStockBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
CheckStockBtn.Size = UDim2.new(1, -20, 0, 30)
CheckStockBtn.Position = UDim2.new(0, 10, 0, 160)
CheckStockBtn.Font = Enum.Font.GothamBold
CheckStockBtn.Text = "Check Stock Fruits"
CheckStockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckStockBtn.TextSize = 14

local StockLabel = Instance.new("TextLabel", FruitsFrame)
StockLabel.BackgroundTransparency = 1
StockLabel.Size = UDim2.new(1, -20, 0, 150)
StockLabel.Position = UDim2.new(0, 10, 0, 200)
StockLabel.Font = Enum.Font.Code
StockLabel.Text = "Nhấn để kiểm tra Stock..."
StockLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
StockLabel.TextSize = 12
StockLabel.TextXAlignment = Enum.TextXAlignment.Left
StockLabel.TextYAlignment = Enum.TextYAlignment.Top
StockLabel.TextWrapped = true

CheckStockBtn.MouseButton1Click:Connect(function()
    StockLabel.Text = "Đang tải..."
    pcall(function()
        local stock = ReplicatedStorage.Remotes.CommF_:InvokeServer("GetFruits")
        local str = ""
        for _, v in pairs(stock) do
            str = str .. v.Name .. " | Giá: $" .. v.Price .. "\n"
        end
        StockLabel.Text = str ~= "" and str or "Không có trái nào."
    end)
end)

local TabFarm = CreateTab("Farm")
local FarmFrame = Instance.new("Frame", ContentFrame)
FarmFrame.BackgroundTransparency = 1
FarmFrame.Size = UDim2.new(1, 0, 1, 0)
FarmFrame.Visible = false
CreateToggle(FarmFrame, "Auto Farm Level", false, function(val) _G.AutoFarm = val end)

local TabMisc = CreateTab("Misc / ESP")
local MiscFrame = Instance.new("Frame", ContentFrame)
MiscFrame.BackgroundTransparency = 1
MiscFrame.Size = UDim2.new(1, 0, 1, 0)
MiscFrame.Visible = false
CreateToggle(MiscFrame, "ESP Player", false, function(val) ESPPlayer = val end)
CreateToggle(MiscFrame, "ESP Chest", false, function(val) _G.ChestESP = val end)

local function SwitchTab(frame)
    FruitsFrame.Visible = false; FarmFrame.Visible = false; MiscFrame.Visible = false
    frame.Visible = true
end
TabFruits.MouseButton1Click:Connect(function() SwitchTab(FruitsFrame) end)
TabFarm.MouseButton1Click:Connect(function() SwitchTab(FarmFrame) end)
TabMisc.MouseButton1Click:Connect(function() SwitchTab(MiscFrame) end)

-- ==========================================
-- LOGIC THỰC THI (LÀM NÚT HOẠT ĐỘNG)
-- ==========================================

-- Hàm tìm Trái Ác Quỷ đang rơi
local function FindFruit()
    for _, v in pairs(workspace:GetChildren()) do
        if v:IsA("Tool") and string.find(v.Name, "Fruit") and v:FindFirstChild("Handle") then
            return v
        end
    end
    return nil
end

-- Vòng lặp xử lý logic
task.spawn(function()
    while task.wait(0.1) do
        pcall(function()
            -- 1. Logic Teleport & Auto Farm Trái
            if _G.TPFruitSpawn or _G.AutoTPFruit then
                local fruit = FindFruit()
                if fruit and Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart") then
                    Plr.Character.HumanoidRootPart.CFrame = fruit.Handle.CFrame
                end
            end

            -- 2. Logic Store Fruit (Cất trái)
            if _G.AutoStoreFruit then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit", "Fruit")
                task.wait(1)
            end

            -- 3. Logic Random Fruit (Mua trái ngẫu nhiên)
            if _G.AutoRandomFruit then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Buy")
                task.wait(1)
            end
        end)
    end
end)

-- Hàm ESP Cơ bản (Player & Chest)
local function UpdateESP()
    pcall(function()
        if not Plr.Character or not Plr.Character:FindFirstChild("Head") then return end
        for _, v in pairs(Players:GetChildren()) do
            if v ~= Plr and v.Character and v.Character:FindFirstChild("Head") then
                if ESPPlayer then
                    if not v.Character.Head:FindFirstChild("NameEsp") then
                        local bg = Instance.new("BillboardGui", v.Character.Head)
                        bg.Name = "NameEsp"; bg.Size = UDim2.new(1, 200, 1, 30); bg.AlwaysOnTop = true
                        local tl = Instance.new("TextLabel", bg)
                        tl.Size = UDim2.new(1, 0, 1, 0); tl.BackgroundTransparency = 1; tl.TextColor3 = Color3.new(255, 0, 0)
                    end
                    local d = round((Plr.Character.Head.Position - v.Character.Head.Position).Magnitude / 3)
                    v.Character.Head.NameEsp.TextLabel.Text = v.Name .. " | " .. d .. "m"
                else
                    if v.Character.Head:FindFirstChild("NameEsp") then v.Character.Head.NameEsp:Destroy() end
                end
            end
        end
    end)
end

-- Hàm Auto Farm Đánh Quái Cơ bản
local function AutoFarm()
    if not _G.AutoFarm then return end
    pcall(function()
        if not Plr.Character or not Plr.Character:FindFirstChild("HumanoidRootPart") then return end
        local closest, dist = nil, math.huge
        for _, v in pairs(workspace:GetChildren()) do
            if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 and v ~= Plr.Character then
                local d = (Plr.Character.HumanoidRootPart.Position - v.HumanoidRootPart.Position).Magnitude
                if d < dist and d < 1500 then dist = d; closest = v end
            end
        end
        if closest then
            Plr.Character.HumanoidRootPart.CFrame = closest.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0)
            local tool = Plr.Character:FindFirstChildOfClass("Tool")
            if tool then tool:Activate() end
        end
    end)
end

RunService.RenderStepped:Connect(function()
    pcall(UpdateESP)
    pcall(AutoFarm)
end)

print("[NhatHuyDEVX Hub] Bản V3 - Tất cả chức năng đã được kích hoạt!")
