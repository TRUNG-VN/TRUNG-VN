--// =========================================================================
--// TRUNGHUB v1.0 - SCRIPT TỔNG HỢP (KHÔNG KEY + NÚT ẢNH BẬT/TẮT + ẢNH NỀN)
--// Dòng cần sửa được đánh dấu bằng 👈
--// =========================================================================

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local ParentGui = (gethui and gethui()) or CoreGui or LocalPlayer:WaitForChild("PlayerGui")

-- Dọn giao diện cũ nếu chạy lại script để tránh bị đè lên nhau
if ParentGui:FindFirstChild("TrungHub_UI") then
	ParentGui:FindFirstChild("TrungHub_UI"):Destroy()
end

--// ⚙️ CẤU HÌNH CHUNG (SỬA TẠI ĐÂY)
local Config = {
	HubName  = "TRUNGHUB",                          -- 👈 Tên Hub
	SubTitle = "Play Stronger - Enjoy More!",      -- 👈 Dòng mô tả phụ
	Version  = "v1.0",                              -- 👈 Phiên bản
	Updated  = "05/12/2026",                        -- 👈 Ngày cập nhật

	-- 👈 ĐIỀN ID ẢNH CỦA BẠN VÀO 2 DÒNG DƯỚI ĐÂY
	-- Ví dụ: "rbxassetid://1234567890" (hoặc để trống "" nếu chưa dùng)
	ToggleImageId = "96661395827403",                             -- 👈 ID ảnh dùng cho nút bật/tắt (hiện chữ 🍎 nếu để trống)
	MainBgImageId = "108865691062107",                             -- 👈 ID ảnh lớn dùng cho nền giao diện chính

	Links = {
		Website  = "https://trunghub.vn",          -- 👈 Link Website
		Telegram = "https://t.me/trunghub",        -- 👈 Link Telegram
		Discord  = "https://discord.gg/trunghub",  -- 👈 Link Discord
	},
}

--// KHỞI TẠO SCREENGUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TrungHub_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = ParentGui

local function StyleBox(obj, radius, strokeColor, strokeThick)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius or 8)
	corner.Parent = obj

	if strokeColor then
		local stroke = Instance.new("UIStroke")
		stroke.Color = strokeColor
		stroke.Thickness = strokeThick or 1.5
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Parent = obj
	end
end

local function MakeDraggable(frame)
	local dragging, dragInput, dragStart, startPos
	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

local function Notify(msg)
	local toast = Instance.new("TextLabel")
	toast.Size = UDim2.new(0, 290, 0, 34)
	toast.Position = UDim2.new(0.5, -145, 1, -55)
	toast.BackgroundColor3 = Color3.fromRGB(28, 12, 15)
	toast.Text = msg
	toast.TextColor3 = Color3.fromRGB(255, 225, 140)
	toast.Font = Enum.Font.GothamBold
	toast.TextSize = 12
	toast.ZIndex = 50
	toast.Parent = ScreenGui
	StyleBox(toast, 8, Color3.fromRGB(255, 70, 70), 1.5)
	task.delay(2, function()
		if toast then toast:Destroy() end
	end)
end

--// 🖼️ NÚT NỔI BẬT / TẮT MENU (DÙNG ẢNH CỦA BẠN)
local ToggleBtn = Instance.new("ImageButton")
ToggleBtn.Name = "FloatingToggle"
ToggleBtn.Size = UDim2.new(0, 48, 0, 48)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.22, 0) -- 👈 Vị trí nút nổi trên màn hình
ToggleBtn.BackgroundColor3 = Color3.fromRGB(28, 10, 12)
ToggleBtn.Image = Config.ToggleImageId
ToggleBtn.ScaleType = Enum.ScaleType.Crop
ToggleBtn.ZIndex = 20
ToggleBtn.Parent = ScreenGui
StyleBox(ToggleBtn, 12, Color3.fromRGB(255, 65, 65), 2)
MakeDraggable(ToggleBtn)

-- Dự phòng hiển thị 🍎 nếu chưa điền ID ảnh nút bật/tắt
if Config.ToggleImageId == "" then
	local fallbackLabel = Instance.new("TextLabel")
	fallbackLabel.Size = UDim2.new(1, 0, 1, 0)
	fallbackLabel.BackgroundTransparency = 1
	fallbackLabel.Text = "🍎"
	fallbackLabel.TextColor3 = Color3.fromRGB(255, 220, 130)
	fallbackLabel.Font = Enum.Font.GothamBlack
	fallbackLabel.TextSize = 22
	fallbackLabel.Parent = ToggleBtn
end

--// 🪟 CỬA SỔ CHÍNH (MỞ THẲNG KHI CHẠY SCRIPT)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainDashboard"
MainFrame.Size = UDim2.new(0, 620, 0, 320)
MainFrame.Position = UDim2.new(0.5, -310, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 8, 10)
MainFrame.Visible = true
MainFrame.Parent = ScreenGui
StyleBox(MainFrame, 12, Color3.fromRGB(255, 50, 50), 2)
MakeDraggable(MainFrame)

-- Ảnh nền lớn cho giao diện chính
if Config.MainBgImageId ~= "" then
	local bg = Instance.new("ImageLabel")
	bg.Name = "MainBackground"
	bg.Size = UDim2.new(1, 0, 1, 0)
	bg.BackgroundTransparency = 1
	bg.Image = Config.MainBgImageId
	bg.ImageTransparency = 0.2
	bg.ScaleType = Enum.ScaleType.Crop
	bg.ZIndex = 0
	bg.Parent = MainFrame
	StyleBox(bg, 12)
end

-- Header trên cùng
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, -24, 0, 42)
Header.Position = UDim2.new(0, 12, 0, 8)
Header.BackgroundTransparency = 1
Header.Parent = MainFrame

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(0, 300, 1, 0)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "👑 " .. Config.HubName .. " 🍎\n" .. Config.SubTitle
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.TextColor3 = Color3.fromRGB(255, 215, 100)
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.TextSize = 13
HeaderTitle.Parent = Header

local OnlineBadge = Instance.new("TextLabel")
OnlineBadge.Size = UDim2.new(0, 145, 0, 28)
OnlineBadge.Position = UDim2.new(1, -180, 0.5, -14)
OnlineBadge.BackgroundColor3 = Color3.fromRGB(25, 16, 18)
OnlineBadge.Text = "🟢 Online  |  No Key"
OnlineBadge.TextColor3 = Color3.fromRGB(140, 255, 165)
OnlineBadge.Font = Enum.Font.GothamSemibold
OnlineBadge.TextSize = 11
OnlineBadge.Parent = Header
StyleBox(OnlineBadge, 14, Color3.fromRGB(60, 180, 95), 1)

local CloseMain = Instance.new("TextButton")
CloseMain.Size = UDim2.new(0, 26, 0, 26)
CloseMain.Position = UDim2.new(1, -26, 0.5, -13)
CloseMain.BackgroundColor3 = Color3.fromRGB(45, 15, 18)
CloseMain.Text = "X"
CloseMain.TextColor3 = Color3.fromRGB(255, 220, 150)
CloseMain.Font = Enum.Font.GothamBold
CloseMain.TextSize = 12
CloseMain.Parent = Header
StyleBox(CloseMain, 13, Color3.fromRGB(255, 70, 70), 1)
CloseMain.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
end)

-- CỘT 1 (TRÁI): MENU TAB
local LeftNav = Instance.new("Frame")
LeftNav.Size = UDim2.new(0, 135, 0, 232)
LeftNav.Position = UDim2.new(0, 12, 0, 56)
LeftNav.BackgroundColor3 = Color3.fromRGB(26, 11, 14)
LeftNav.BackgroundTransparency = 0.25
LeftNav.Parent = MainFrame
StyleBox(LeftNav, 8, Color3.fromRGB(130, 40, 45), 1)

local LeftList = Instance.new("UIListLayout")
LeftList.Padding = UDim.new(0, 6)
LeftList.HorizontalAlignment = Enum.HorizontalAlignment.Center
LeftList.Parent = LeftNav

local LeftPad = Instance.new("UIPadding")
LeftPad.PaddingTop = UDim.new(0, 10)
LeftPad.Parent = LeftNav

-- CỘT 2 (GIỮA): DANH SÁCH SCRIPT THEO TAB
local CenterPanel = Instance.new("ScrollingFrame")
CenterPanel.Size = UDim2.new(0, 275, 0, 232)
CenterPanel.Position = UDim2.new(0, 155, 0, 56)
CenterPanel.BackgroundColor3 = Color3.fromRGB(24, 10, 13)
CenterPanel.BackgroundTransparency = 0.3
CenterPanel.ScrollBarThickness = 3
CenterPanel.AutomaticCanvasSize = Enum.AutomaticSize.Y
CenterPanel.CanvasSize = UDim2.new(0, 0, 0, 0)
CenterPanel.Parent = MainFrame
StyleBox(CenterPanel, 8, Color3.fromRGB(110, 35, 40), 1)

local CenterList = Instance.new("UIListLayout")
CenterList.Padding = UDim.new(0, 7)
CenterList.HorizontalAlignment = Enum.HorizontalAlignment.Center
CenterList.Parent = CenterPanel

local CenterPad = Instance.new("UIPadding")
CenterPad.PaddingTop = UDim.new(0, 10)
CenterPad.PaddingBottom = UDim.new(0, 10)
CenterPad.Parent = CenterPanel

-- CỘT 3 (PHẢI): QUICK FEATURES
local RightQuick = Instance.new("Frame")
RightQuick.Size = UDim2.new(0, 170, 0, 232)
RightQuick.Position = UDim2.new(0, 438, 0, 56)
RightQuick.BackgroundColor3 = Color3.fromRGB(26, 11, 14)
RightQuick.BackgroundTransparency = 0.25
RightQuick.Parent = MainFrame
StyleBox(RightQuick, 8, Color3.fromRGB(150, 50, 50), 1.2)

local QuickTitle = Instance.new("TextLabel")
QuickTitle.Size = UDim2.new(1, -16, 0, 28)
QuickTitle.Position = UDim2.new(0, 10, 0, 6)
QuickTitle.BackgroundTransparency = 1
QuickTitle.Text = "⚡ Quick Features"
QuickTitle.TextXAlignment = Enum.TextXAlignment.Left
QuickTitle.TextColor3 = Color3.fromRGB(255, 215, 105)
QuickTitle.Font = Enum.Font.GothamBold
QuickTitle.TextSize = 13
QuickTitle.Parent = RightQuick

local QuickHolder = Instance.new("Frame")
QuickHolder.Size = UDim2.new(1, -16, 1, -40)
QuickHolder.Position = UDim2.new(0, 8, 0, 36)
QuickHolder.BackgroundTransparency = 1
QuickHolder.Parent = RightQuick

local QuickList = Instance.new("UIListLayout")
QuickList.Padding = UDim.new(0, 7)
QuickList.Parent = QuickHolder

local QuickItems = {
	{ Name = "Auto Farm",     Run = function() Notify("Đã bấm Auto Farm!") end },
	{ Name = "Auto Quest",    Run = function() Notify("Đã bấm Auto Quest!") end },
	{ Name = "ESP",           Run = function() Notify("Đã bấm ESP!") end },
	{ Name = "More Features", Run = function() Notify("Chọn tab bên trái để xem thêm script!") end },
}

for _, q in ipairs(QuickItems) do
	local qBtn = Instance.new("TextButton")
	qBtn.Size = UDim2.new(1, 0, 0, 38)
	qBtn.BackgroundColor3 = Color3.fromRGB(36, 15, 19)
	qBtn.Text = "  ✦ " .. q.Name .. "          >"
	qBtn.TextXAlignment = Enum.TextXAlignment.Left
	qBtn.TextColor3 = Color3.fromRGB(245, 225, 215)
	qBtn.Font = Enum.Font.GothamSemibold
	qBtn.TextSize = 12
	qBtn.Parent = QuickHolder
	StyleBox(qBtn, 7, Color3.fromRGB(115, 38, 42), 1)
	qBtn.MouseButton1Click:Connect(q.Run)
end

-- Footer
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, -24, 0, 20)
Footer.Position = UDim2.new(0, 12, 1, -24)
Footer.BackgroundTransparency = 1
Footer.Text = Config.HubName .. " - " .. Config.Version .. " | Updated: " .. Config.Updated .. "          Developed with ❤️ for the Community"
Footer.TextColor3 = Color3.fromRGB(200, 175, 170)
Footer.Font = Enum.Font.Gotham
Footer.TextSize = 10
Footer.Parent = MainFrame

--// 👈 DỮ LIỆU SCRIPT TỔNG HỢP THEO TỪNG TAB
local HubScripts = {
	["Home"] = {
		IsWelcome = true
	},
	["Blox Fruits"] = {
		{ Title = "Speed Hub X", Desc = "Script tổng hợp Blox Fruits", Run = function()
			getgenv().Team = "Pirates" -- 👈 "Pirates" hoặc "Marines"
			getgenv().Translator = true
			loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua", true))()
		end },
	},
	["Grow a Garden"] = {
		{ Title = "Script Grow a Garden", Desc = "Thay link raw của bạn vào đây", Run = function()
			-- loadstring(game:HttpGet("LINK_RAW_GROW_A_GARDEN"))() -- 👈 Bỏ -- và dán link raw
			Notify("Chưa gắn link raw Grow a Garden!")
		end },
	},
	["Settings"] = {
		{ Title = "FPS Boost (Giảm lag)", Desc = "Đơn giản hóa chất liệu map", Run = function()
			for _, v in ipairs(workspace:GetDescendants()) do
				if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic end
			end
			Notify("Đã bật FPS Boost!")
		end },
		{ Title = "Rejoin Server", Desc = "Vào lại server hiện tại", Run = function()
			game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
		end },
	},
	["About"] = {
		{ Title = "Copy Link Discord", Desc = Config.Links.Discord, Run = function()
			if setclipboard then setclipboard(Config.Links.Discord) Notify("Đã copy Discord!") end
		end },
		{ Title = "Copy Link Telegram", Desc = Config.Links.Telegram, Run = function()
			if setclipboard then setclipboard(Config.Links.Telegram) Notify("Đã copy Telegram!") end
		end },
	}
}

local function RenderCenter(tabKey)
	for _, c in ipairs(CenterPanel:GetChildren()) do
		if c:IsA("Frame") or c:IsA("TextLabel") then c:Destroy() end
	end

	local data = HubScripts[tabKey]
	if data and data.IsWelcome then
		local WTitle = Instance.new("TextLabel")
		WTitle.Size = UDim2.new(1, -20, 0, 75)
		WTitle.BackgroundTransparency = 1
		WTitle.Text = "Welcome to\n👑 " .. Config.HubName .. " 🍎\nHave a great day! ♡"
		WTitle.TextColor3 = Color3.fromRGB(255, 215, 110)
		WTitle.Font = Enum.Font.GothamBlack
		WTitle.TextSize = 18
		WTitle.Parent = CenterPanel

		local WDesc = Instance.new("TextLabel")
		WDesc.Size = UDim2.new(1, -24, 0, 95)
		WDesc.BackgroundTransparency = 1
		WDesc.TextWrapped = true
		WDesc.Text = "Chào mừng " .. LocalPlayer.DisplayName .. "!\n\nChọn danh mục bên trái hoặc dùng Quick Features bên phải để chạy nhanh."
		WDesc.TextColor3 = Color3.fromRGB(235, 210, 205)
		WDesc.Font = Enum.Font.Gotham
		WDesc.TextSize = 12
		WDesc.Parent = CenterPanel
		return
	end

	for _, item in ipairs(data or {}) do
		local Card = Instance.new("Frame")
		Card.Size = UDim2.new(0, 250, 0, 50)
		Card.BackgroundColor3 = Color3.fromRGB(36, 15, 18)
		Card.Parent = CenterPanel
		StyleBox(Card, 7, Color3.fromRGB(130, 42, 48), 1)

		local T = Instance.new("TextLabel")
		T.Size = UDim2.new(0, 175, 0, 22)
		T.Position = UDim2.new(0, 10, 0, 5)
		T.BackgroundTransparency = 1
		T.Text = item.Title
		T.TextXAlignment = Enum.TextXAlignment.Left
		T.TextColor3 = Color3.fromRGB(255, 225, 165)
		T.Font = Enum.Font.GothamBold
		T.TextSize = 12
		T.Parent = Card

		local D = Instance.new("TextLabel")
		D.Size = UDim2.new(0, 175, 0, 16)
		D.Position = UDim2.new(0, 10, 0, 27)
		D.BackgroundTransparency = 1
		D.Text = item.Desc
		D.TextXAlignment = Enum.TextXAlignment.Left
		D.TextColor3 = Color3.fromRGB(185, 155, 155)
		D.Font = Enum.Font.Gotham
		D.TextSize = 10
		D.Parent = Card

		local Go = Instance.new("TextButton")
		Go.Size = UDim2.new(0, 54, 0, 28)
		Go.Position = UDim2.new(1, -62, 0.5, -14)
		Go.BackgroundColor3 = Color3.fromRGB(205, 32, 38)
		Go.Text = "CHẠY"
		Go.TextColor3 = Color3.fromRGB(255, 255, 255)
		Go.Font = Enum.Font.GothamBold
		Go.TextSize = 11
		Go.Parent = Card
		StyleBox(Go, 6)
		Go.MouseButton1Click:Connect(function()
			task.spawn(item.Run)
		end)
	end
end

local NavOrder = {
	{ Key = "Home",          Text = "🏠 Home" },
	{ Key = "Blox Fruits",   Text = "💀 Blox Fruits" },
	{ Key = "Grow a Garden", Text = "🌱 Grow a Garden" },
	{ Key = "Settings",      Text = "⚙️ Settings" },
	{ Key = "About",         Text = "ℹ️ About" },
}

local NavButtons = {}
for _, nav in ipairs(NavOrder) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 118, 0, 36)
	btn.BackgroundColor3 = Color3.fromRGB(36, 15, 19)
	btn.Text = "  " .. nav.Text
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.TextColor3 = Color3.fromRGB(235, 210, 205)
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 11
	btn.Parent = LeftNav
	StyleBox(btn, 7)
	NavButtons[nav.Key] = btn

	btn.MouseButton1Click:Connect(function()
		for _, b in pairs(NavButtons) do
			b.BackgroundColor3 = Color3.fromRGB(36, 15, 19)
		end
		btn.BackgroundColor3 = Color3.fromRGB(200, 30, 35)
		RenderCenter(nav.Key)
	end)
end

-- Bật / tắt menu chính bằng nút ảnh
ToggleBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

-- Mở sẵn tab Home
NavButtons["Home"].BackgroundColor3 = Color3.fromRGB(200, 30, 35)
RenderCenter("Home")
