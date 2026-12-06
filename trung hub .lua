-- ============================================================
-- ANIME HUB - CUSTOM UI (Phong cách Night Hub)
-- ============================================================
repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- ID Hình ảnh
local ToggleIconID = "rbxassetid://109239586273469" 
local BgImageID = "" -- (Tùy chọn) Điền ID ảnh nền của bảng menu vào đây nếu có

-- ==========================================
-- TÍNH NĂNG FIX LAG
-- ==========================================
local function FixLag()
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        settings().Rendering.QualityLevel = 1
    end)
end

-- ==========================================
-- TÍNH NĂNG TRÁI CÂY (ESP & AUTO NHẶT)
-- ==========================================
local FruitESP_Enabled = false
local AutoFruit_Enabled = false

task.spawn(function()
    while task.wait(1) do
        if not FruitESP_Enabled and not AutoFruit_Enabled then continue end
        local char = LocalPlayer.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then continue end
        local hrp = char.HumanoidRootPart

        for _, v in pairs(Workspace:GetChildren()) do
            if v:IsA("Tool") and string.find(v.Name, "Fruit") then
                local handle = v:FindFirstChild("Handle")
                if handle then
                    if FruitESP_Enabled then
                        if not handle:FindFirstChild("AnimeFruitESP") then
                            local bill = Instance.new("BillboardGui")
                            bill.Name = "AnimeFruitESP"
                            bill.Size = UDim2.new(0, 200, 0, 50)
                            bill.AlwaysOnTop = true
                            bill.Adornee = handle
                            bill.Parent = handle
                            
                            local text = Instance.new("TextLabel")
                            text.Size = UDim2.new(1, 0, 1, 0)
                            text.BackgroundTransparency = 1
                            text.TextColor3 = Color3.fromRGB(255, 0, 0) -- Đỏ
                            text.TextStrokeTransparency = 0
                            text.Font = Enum.Font.GothamBold
                            text.TextScaled = true
                            text.Parent = bill
                        end
                        local dist = math.floor((hrp.Position - handle.Position).Magnitude)
                        handle.AnimeFruitESP.TextLabel.Text = v.Name .. "\n[" .. dist .. "m]"
                    else
                        if handle:FindFirstChild("AnimeFruitESP") then handle.AnimeFruitESP:Destroy() end
                    end

                    if AutoFruit_Enabled then
                        hrp.CFrame = handle.CFrame
                        task.wait(0.3)
                    end
                end
            end
        end
    end
end)

-- ==========================================
-- CUSTOM UI (TỰ CODE GIAO DIỆN)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AnimeHubCustomUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- 1. Nút Bật/Tắt (Dùng ID của bạn)
local ToggleBtn = Instance.new("ImageButton")
ToggleBtn.Name = "ToggleButton"
ToggleBtn.Parent = ScreenGui
ToggleBtn.BackgroundTransparency = 1
ToggleBtn.Size = UDim2.new(0, 60, 0, 60)
ToggleBtn.Position = UDim2.new(0, 20, 0.5, -30) -- Nằm bên trái màn hình
ToggleBtn.Image = ToggleIconID
ToggleBtn.ScaleType = Enum.ScaleType.Fit
ToggleBtn.Draggable = true -- Cho phép kéo thả nút

-- Tạo viền phát sáng cho nút (phong cách Anime)
local UIStroke = Instance.new("UIStroke")
UIStroke.Parent = ToggleBtn
UIStroke.Color = Color3.fromRGB(255, 0, 0)
UIStroke.Thickness = 2

-- 2. Bảng Menu Chính
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 300, 0, 350)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15) -- Nền đen
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false -- Ẩn lúc đầu
MainFrame.Active = true
MainFrame.Draggable = true

-- Bo góc bảng Menu
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Viền đỏ cho bảng Menu
local FrameStroke = Instance.new("UIStroke")
FrameStroke.Parent = MainFrame
FrameStroke.Color = Color3.fromRGB(255, 0, 0)
FrameStroke.Thickness = 2

-- (Tùy chọn) Thêm ảnh nền cho bảng Menu nếu bạn có ID
if BgImageID ~= "" then
    local BgImage = Instance.new("ImageLabel")
    BgImage.Parent = MainFrame
    BgImage.Size = UDim2.new(1, 0, 1, 0)
    BgImage.BackgroundTransparency = 1
    BgImage.Image = BgImageID
    BgImage.ZIndex = 0
end

-- Tiêu đề Menu
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "ANIME HUB"
Title.TextColor3 = Color3.fromRGB(255, 0, 0)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 24
Title.ZIndex = 1

-- Hàm tạo Nút Toggle (Bật/Tắt)
local function CreateToggle(name, yPos, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Parent = MainFrame
    ToggleFrame.Size = UDim2.new(0.9, 0, 0, 40)
    ToggleFrame.Position = UDim2.new(0.05, 0, 0, yPos)
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.ZIndex = 1

    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 5)
    FrameCorner.Parent = ToggleFrame

    local TextLabel = Instance.new("TextLabel")
    TextLabel.Parent = ToggleFrame
    TextLabel.Size = UDim2.new(1, -50, 1, 0)
    TextLabel.Position = UDim2.new(0, 10, 0, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = name
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.Font = Enum.Font.Gotham
    TextLabel.TextSize = 14
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.ZIndex = 1

    local StatusBtn = Instance.new("TextButton")
    StatusBtn.Parent = ToggleFrame
    StatusBtn.Size = UDim2.new(0, 40, 0, 25)
    StatusBtn.Position = UDim2.new(1, -50, 0.5, -12.5)
    StatusBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Đỏ (Tắt)
    StatusBtn.Text = "OFF"
    StatusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    StatusBtn.Font = Enum.Font.GothamBold
    StatusBtn.TextSize = 12
    StatusBtn.ZIndex = 1
    StatusBtn.BorderSizePixel = 0
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 5)
    BtnCorner.Parent = StatusBtn

    local isToggled = false
    StatusBtn.MouseButton1Click:Connect(function()
        isToggled = not isToggled
        if isToggled then
            StatusBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- Xanh (Bật)
            StatusBtn.Text = "ON"
        else
            StatusBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Đỏ (Tắt)
            StatusBtn.Text = "OFF"
        end
        callback(isToggled)
    end)
end

-- Tạo các nút chức năng
CreateToggle("Hiển thị vị trí Trái (ESP)", 60, function(state) FruitESP_Enabled = state end)
CreateToggle("Tự động nhặt trái", 110, function(state) AutoFruit_Enabled = state end)
CreateToggle("Fix Lag (Giảm lag)", 160, function(state) 
    if state then FixLag() end 
end)

-- Nút Đóng Menu (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = MainFrame
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.ZIndex = 2
CloseBtn.BorderSizePixel = 0

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 15)
CloseCorner.Parent = CloseBtn

-- ==========================================
-- HIỆU ỨNG BẬT/TẮT MENU (Tween)
-- ==========================================
local isMenuOpen = false
local TweenService = game:GetService("TweenService")

local function ToggleMenu()
    isMenuOpen = not isMenuOpen
    if isMenuOpen then
        MainFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 0, 0, 0) -- Bắt đầu từ size 0
        local openTween = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 300, 0, 350)})
        openTween:Play()
    else
        local closeTween = TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)})
        closeTween:Play()
        closeTween.Completed:Wait()
        MainFrame.Visible = false
    end
end

ToggleBtn.MouseButton1Click:Connect(ToggleMenu)
CloseBtn.MouseButton1Click:Connect(ToggleMenu)