--[[
    ✅ MẪU NÂNG CẤP CHO NGƯỜI MỚI | TRUNGHUB 🍎
    Đã sửa đúng tab – nội dung, bỏ TikTok, Discord, Fix Lag + Hoàn tác, Glow Effect + Tùy chỉnh
]]

repeat task.wait() until game:IsLoaded()

------------------------------------------------
-- 🟢 Nút mở menu (kéo được) + Glow
------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
local ImageButton = Instance.new("ImageButton")
local UICorner = Instance.new("UICorner")
local UIStroke = Instance.new("UIStroke")
local GlowFrame = Instance.new("Frame")

ScreenGui.Name = "TRUNGHUB"
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

-- Cấu hình glow mặc định
local GlowConfig = {
    Color = Color3.fromRGB(170, 85, 255),
    Style = "Nhấp nháy", -- "Nhấp nháy", "Xoay", "Chớp tắt"
}

-- Viền glow ngoài nút
GlowFrame.Parent = ScreenGui
GlowFrame.BackgroundColor3 = GlowConfig.Color
GlowFrame.BackgroundTransparency = 0.5
GlowFrame.BorderSizePixel = 0
GlowFrame.ZIndex = 0
GlowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
GlowFrame.Position = UDim2.new(0.08, 24, 0.18, 24)
GlowFrame.Size = UDim2.new(0, 60, 0, 60)
local GlowCorner = Instance.new("UICorner")
GlowCorner.CornerRadius = UDim.new(0, 18)
GlowCorner.Parent = GlowFrame

ImageButton.Parent = ScreenGui
ImageButton.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
ImageButton.BorderSizePixel = 0
ImageButton.Position = UDim2.new(0.08, 0, 0.18, 0)
ImageButton.Size = UDim2.new(0, 48, 0, 48)
ImageButton.Draggable = true
ImageButton.Image = "http://www.roblox.com/asset/?id=109239586273469"
ImageButton.ScaleType = Enum.ScaleType.Fit
ImageButton.ZIndex = 1

UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = ImageButton

UIStroke.Parent = ImageButton
UIStroke.Color = GlowConfig.Color
UIStroke.Thickness = 1.5
UIStroke.Transparency = 0.3

-- Hàm chạy hiệu ứng glow nút
local function RunGlow()
    task.spawn(function()
        while ScreenGui.Parent do
            local style = GlowConfig.Style
            if style == "Nhấp nháy" then
                for i = 0, 1, 0.05 do
                    GlowFrame.BackgroundTransparency = 0.5 + (math.sin(i * math.pi) * 0.3)
                    local size = 60 + math.sin(i * math.pi) * 8
                    GlowFrame.Size = UDim2.new(0, size, 0, size)
                    task.wait(0.03)
                end
            elseif style == "Xoay" then
                for i = 0, 360, 5 do
                    GlowFrame.Rotation = i
                    GlowFrame.BackgroundTransparency = 0.4 + math.sin(math.rad(i)) * 0.2
                    task.wait(0.02)
                end
            elseif style == "Chớp tắt" then
                GlowFrame.BackgroundTransparency = 0.2
                task.wait(0.4)
                GlowFrame.BackgroundTransparency = 0.9
                task.wait(0.4)
            end
        end
    end)
end
RunGlow()

-- Cập nhật màu glow
local function UpdateGlowColor(color)
    GlowConfig.Color = color
    GlowFrame.BackgroundColor3 = color
    UIStroke.Color = color
end

-- Cập nhật style glow
local function UpdateGlowStyle(style)
    GlowConfig.Style = style
    GlowFrame.Rotation = 0
end

-- Kéo nút thì glow đi theo
ImageButton:GetPropertyChangedSignal("Position"):Connect(function()
    GlowFrame.Position = UDim2.new(0, ImageButton.AbsolutePosition.X + 24, 0, ImageButton.AbsolutePosition.Y + 24)
end)

ImageButton.MouseButton1Click:Connect(function()
    game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.End, false, game)
end)

------------------------------------------------
-- 🟣 Load Fluent UI
------------------------------------------------
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

------------------------------------------------
-- 🪟 Cửa sổ chính
------------------------------------------------
local Window = Fluent:CreateWindow({
    Title = "ANIME HUB 🍎 | v3",
    SubTitle = "Multi Game • Vip Pro",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 420),
    Acrylic = true,
    Theme = "Amethyst",
    MinimizeKey = Enum.KeyCode.End
})

------------------------------------------------
-- ✨ Glow cho bảng menu Fluent
------------------------------------------------
local menuGlow = nil
local function CreateMenuGlow()
    task.spawn(function()
        task.wait(1)
        local gui = game.CoreGui:FindFirstChild("Fluent")
        if not gui then return end

        local mainFrame = gui:FindFirstChild("Main", true) or gui:FindFirstChild("Window", true)
        if mainFrame and mainFrame:IsA("Frame") and not mainFrame.Parent:FindFirstChild("MenuGlow") then
            menuGlow = Instance.new("Frame")
            menuGlow.Name = "MenuGlow"
            menuGlow.Parent = mainFrame.Parent
            menuGlow.BackgroundColor3 = GlowConfig.Color
            menuGlow.BackgroundTransparency = 0.6
            menuGlow.BorderSizePixel = 0
            menuGlow.Size = UDim2.new(1, 20, 1, 20)
            menuGlow.Position = UDim2.new(0, -10, 0, -10)
            menuGlow.ZIndex = 0

            local glowCorner = Instance.new("UICorner")
            glowCorner.CornerRadius = UDim.new(0, 16)
            glowCorner.Parent = menuGlow

            task.spawn(function()
                while menuGlow and menuGlow.Parent do
                    local style = GlowConfig.Style
                    if style == "Nhấp nháy" then
                        for i = 0, 1, 0.05 do
                            menuGlow.BackgroundTransparency = 0.6 + (math.sin(i * math.pi) * 0.25)
                            task.wait(0.04)
                        end
                    elseif style == "Xoay" then
                        for i = 0, 360, 5 do
                            menuGlow.Rotation = i
                            menuGlow.BackgroundTransparency = 0.5 + math.sin(math.rad(i)) * 0.2
                            task.wait(0.02)
                        end
                    elseif style == "Chớp tắt" then
                        menuGlow.BackgroundTransparency = 0.3
                        task.wait(0.4)
                        menuGlow.BackgroundTransparency = 0.9
                        task.wait(0.4)
                    end
                end
            end)
        end
    end)
end
CreateMenuGlow()

------------------------------------------------
-- 📑 Các Tab
------------------------------------------------
local Tabs = {
    Info        = Window:AddTab({ Title = "Thông tin",     Icon = "info" }),
    BloxFruits  = Window:AddTab({ Title = "Blox Fruits",   Icon = "apple" }),
    Nights99    = Window:AddTab({ Title = "99 Nights",     Icon = "moon" }),
    GrowGarden  = Window:AddTab({ Title = "Grow a Garden", Icon = "leaf" }),
    PvB         = Window:AddTab({ Title = "PvB",           Icon = "swords" }),
    Settings    = Window:AddTab({ Title = "Cài đặt",       Icon = "settings" })
}

------------------------------------------------
-- TAB THÔNG TIN
------------------------------------------------
Tabs.Info:AddImage("Logo", {
    Image = "rbxassetid://135875391103730",
    Height = 150,
    Width = 150,
})

Tabs.Info:AddParagraph({
    Title = "Chào mừng đến TrungHub",
    Content = "Hub multi-game dành cho người mới.\nNhấn End hoặc nút tròn để mở/đóng menu.\nScript chỉ mang tính chất học hỏi."
})

Tabs.Info:AddButton({
    Title = "Copy Discord",
    Description = "Sao chép link Discord hỗ trợ",
    Callback = function()
        setclipboard("https://discord.gg/Eda4WwKBG")
        Fluent:Notify({ Title = "Thành công", Content = "Đã copy link Discord!", Duration = 3 })
    end
})

------------------------------------------------
-- TAB BLOX FRUITS
------------------------------------------------
Tabs.BloxFruits:AddSection("Script Blox Fruit")

Tabs.BloxFruits:AddButton({
    Title = "Blox Fruit Hub (ví dụ)",
    Description = "Redz Hub V5",
    Callback = function()
       loadstring(game:HttpGet("https://raw.githubusercontent.com/bloxfruitsnokey/Redz-Hub/refs/heads/main/Sunz/v5.luau"))()
        Fluent:Notify({ Title = "Đang tải...", Content = "Redz Hub V5", Duration = 3 })
    end
})

------------------------------------------------
-- TAB 99 NIGHTS
------------------------------------------------
Tabs.Nights99:AddSection("Script 99 Nights")

Tabs.Nights99:AddButton({
    Title = "99 Nights Script",
    Description = "Thay link script thật",
    Callback = function()
        -- loadstring(game:HttpGet("LINK_SCRIPT"))()
        Fluent:Notify({ Title = "Placeholder", Content = "Hãy dán link script 99 Nights", Duration = 3 })
    end
})

------------------------------------------------
-- TAB GROW A GARDEN
------------------------------------------------
Tabs.GrowGarden:AddSection("Script Grow a Garden")

Tabs.GrowGarden:AddButton({
    Title = "Speed Hub X",
    Description = "Script đầy đủ chức năng (khuyên dùng)",
    Callback = function()
        Fluent:Notify({ Title = "Đang tải...", Content = "Speed Hub X", Duration = 4 })
        loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua"))()
    end
})

Tabs.GrowGarden:AddButton({
    Title = "Script khác (ví dụ)",
    Description = "Thêm link script khác tại đây",
    Callback = function()
        -- loadstring(game:HttpGet("LINK_SCRIPT_CỦA_BẠN"))()
        Fluent:Notify({ Title = "Chưa có link", Content = "Hãy thêm link script", Duration = 3 })
    end
})

------------------------------------------------
-- TAB PvB
------------------------------------------------
Tabs.PvB:AddSection("Script Plants vs Brainrot")

Tabs.PvB:AddButton({
    Title = "PvB Script",
    Description = "Thay link script thật",
    Callback = function()
        -- loadstring(game:HttpGet("LINK_SCRIPT"))()
        Fluent:Notify({ Title = "Placeholder", Content = "Hãy dán link script PvB", Duration = 3 })
    end
})

------------------------------------------------
-- TAB CÀI ĐẶT
------------------------------------------------
Tabs.Settings:AddParagraph({
    Title = "Giao diện",
    Content = "Bạn có thể thay đổi theme và kích thước cửa sổ ở đây."
})

local ThemeDropdown = Tabs.Settings:AddDropdown("Theme", {
    Title = "Chọn Theme",
    Values = {"Amethyst", "Dark", "Aqua", "Light", "Rose", "Green"},
    Multi = false,
    Default = 1,
})
ThemeDropdown:OnChanged(function(Value)
    Fluent:SetTheme(Value)
end)

------------------------------------------------
-- TÙY CHỈNH GLOW
------------------------------------------------
local SectionGlow = Tabs.Settings:AddSection("Hiệu ứng viền (Glow)")

-- Chọn màu glow
local ColorDropdown = SectionGlow:AddDropdown("GlowColor", {
    Title = "Màu viền",
    Values = {"Tím", "Xanh lá", "Xanh dương", "Đỏ", "Hồng", "Vàng", "Trắng"},
    Multi = false,
    Default = 1,
})

local ColorMap = {
    ["Tím"] = Color3.fromRGB(170, 85, 255),
    ["Xanh lá"] = Color3.fromRGB(0, 255, 100),
    ["Xanh dương"] = Color3.fromRGB(0, 170, 255),
    ["Đỏ"] = Color3.fromRGB(255, 50, 50),
    ["Hồng"] = Color3.fromRGB(255, 105, 180),
    ["Vàng"] = Color3.fromRGB(255, 215, 0),
    ["Trắng"] = Color3.fromRGB(255, 255, 255),
}

ColorDropdown:OnChanged(function(Value)
    local color = ColorMap[Value]
    if color then
        UpdateGlowColor(color)
        if menuGlow and menuGlow.Parent then
            menuGlow.BackgroundColor3 = color
        end
        Fluent:Notify({ Title = "Đã đổi màu", Content = "Viền glow: " .. Value, Duration = 2 })
    end
end)

-- Chọn kiểu hiệu ứng
local StyleDropdown = SectionGlow:AddDropdown("GlowStyle", {
    Title = "Kiểu hiệu ứng",
    Values = {"Nhấp nháy", "Xoay", "Chớp tắt"},
    Multi = false,
    Default = 1,
})

StyleDropdown:OnChanged(function(Value)
    UpdateGlowStyle(Value)
    Fluent:Notify({ Title = "Đã đổi kiểu", Content = "Hiệu ứng: " .. Value, Duration = 2 })
end)

------------------------------------------------
-- FIX LAG + HOÀN TÁC
------------------------------------------------
local SectionFixLag = Tabs.Settings:AddSection("Fix Lag / Tối ưu FPS")

local Backup = {
    QualityLevel = nil,
    Lighting = {},
    Materials = {},
    DecalTransparency = {},
    SoundVolume = {},
}

local function FixLag()
    Backup.QualityLevel = settings().Rendering.QualityLevel
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
            v.Enabled = false
        end
        if v:IsA("Decal") or v:IsA("Texture") then
            Backup.DecalTransparency[v] = v.Transparency
            v.Transparency = 1
        end
        if v:IsA("MeshPart") or v:IsA("Part") then
            if v.Material ~= Enum.Material.Plastic and v.Material ~= Enum.Material.SmoothPlastic then
                Backup.Materials[v] = v.Material
                v.Material = Enum.Material.SmoothPlastic
            end
        end
    end

    local Lighting = game:GetService("Lighting")
    Backup.Lighting.GlobalShadows = Lighting.GlobalShadows
    Backup.Lighting.FogEnd = Lighting.FogEnd
    Backup.Lighting.Brightness = Lighting.Brightness
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 100000
    Lighting.Brightness = 1
    for _, v in pairs(Lighting:GetChildren()) do
        if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
            Backup.Lighting[v] = v.Enabled
            v.Enabled = false
        end
    end

    settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
end

local function UndoFixLag()
    if Backup.QualityLevel then
        settings().Rendering.QualityLevel = Backup.QualityLevel
    end
    for part, mat in pairs(Backup.Materials) do
        if part and part.Parent then part.Material = mat end
    end
    Backup.Materials = {}

    for decal, trans in pairs(Backup.DecalTransparency) do
        if decal and decal.Parent then decal.Transparency = trans end
    end
    Backup.DecalTransparency = {}

    local Lighting = game:GetService("Lighting")
    if Backup.Lighting.GlobalShadows ~= nil then
        Lighting.GlobalShadows = Backup.Lighting.GlobalShadows
        Lighting.FogEnd = Backup.Lighting.FogEnd
        Lighting.Brightness = Backup.Lighting.Brightness
    end
    for effect, enabled in pairs(Backup.Lighting) do
        if typeof(effect) == "Instance" and effect.Parent then effect.Enabled = enabled end
    end
    Backup.Lighting = {}

    for sound, vol in pairs(Backup.SoundVolume) do
        if sound and sound.Parent then sound.Volume = vol end
    end
    Backup.SoundVolume = {}

    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
            v.Enabled = true
        end
    end
end

Tabs.Settings:AddButton({
    Title = "Fix Lag (Tổng hợp)",
    Description = "Giảm đồ họa, tắt hiệu ứng, tăng FPS",
    Callback = function()
        FixLag()
        Fluent:Notify({ Title = "Đã Fix Lag", Content = "Đồ họa đã được giảm để tăng FPS", Duration = 3 })
    end
})

Tabs.Settings:AddButton({
    Title = "Hoàn tác Fix Lag",
    Description = "Khôi phục đồ họa/hiệu ứng về ban đầu",
    Callback = function()
        UndoFixLag()
        Fluent:Notify({ Title = "Đã hoàn tác", Content = "Đồ họa đã được khôi phục", Duration = 3 })
    end
})

Tabs.Settings:AddButton({
    Title = "Xóa vật thể thừa",
    Description = "Xóa Decal/Texture/ParticleEmitter (KHÔNG hoàn tác được)",
    Callback = function()
        local count = 0
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Decal") or v:IsA("Texture") or v:IsA("ParticleEmitter") then
                v:Destroy()
                count = count + 1
            end
        end
        Fluent:Notify({ Title = "Đã xóa", Content = "Đã xóa " .. count .. " vật thể thừa", Duration = 3 })
    end
})

Tabs.Settings:AddButton({
    Title = "Tắt hiệu ứng âm thanh",
    Description = "Tắt tất cả âm thanh (có thể hoàn tác)",
    Callback = function()
        local count = 0
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("Sound") and v.Volume > 0 then
                Backup.SoundVolume[v] = v.Volume
                v.Volume = 0
                count = count + 1
            end
        end
        Fluent:Notify({ Title = "Đã tắt", Content = "Đã tắt " .. count .. " âm thanh", Duration = 3 })
    end
})

Tabs.Settings:AddButton({
    Title = "Reload Script",
    Description = "Tải lại toàn bộ script (hữu ích khi lỗi)",
    Callback = function()
        Fluent:Notify({ Title = "Đang reload...", Duration = 2 })
        task.wait(0.5)
    end
})

------------------------------------------------
-- Kết thúc
------------------------------------------------
Window:SelectTab(1)

Fluent:Notify({
    Title = "Trung Hub đã sẵn sàng",
    Content = "Nhấn End hoặc nút tròn để mở menu",
    Duration = 5
})

print("TRUNG HUB V5 loaded successfully!")