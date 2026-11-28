local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LogService = game:GetService("LogService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Ana ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CustomExecutorGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

-----------------------------------------------------------------
-- 1. KEY SİSTEMİ EKRANI
-----------------------------------------------------------------
local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 320, 0, 180)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -90)
KeyFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = ScreenGui

Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 8)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "Giriş Yapmak İçin Key Girin"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.TextSize = 16
KeyTitle.Font = Enum.Font.SourceSansBold
KeyTitle.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.8, 0, 0, 40)
KeyBox.Position = UDim2.new(0.1, 0, 0.35, 0)
KeyBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderText = "Key'i buraya yaz..."
KeyBox.Text = ""
KeyBox.TextSize = 14
KeyBox.Font = Enum.Font.SourceSans
KeyBox.Parent = KeyFrame

Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0, 6)

local LoginBtn = Instance.new("TextButton")
LoginBtn.Size = UDim2.new(0.8, 0, 0, 35)
LoginBtn.Position = UDim2.new(0.1, 0, 0.68, 0)
LoginBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 127)
LoginBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginBtn.Text = "Giriş Yap"
LoginBtn.TextSize = 14
LoginBtn.Font = Enum.Font.SourceSansBold
LoginBtn.Parent = KeyFrame

Instance.new("UICorner", LoginBtn).CornerRadius = UDim.new(0, 6)

-----------------------------------------------------------------
-- 2. ANA PANEL (Sol Üst - Roblox Menü Tuşunun Yanı)
-----------------------------------------------------------------
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 365)
MainFrame.Position = UDim2.new(0, 60, 0, 10)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

-- Üst Bar
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 8)

-- Sürüklenebilirlik (Mobilde taşımak için)
local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = MainFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

TopBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

-- Pencere Kontrol Butonları
local GreenBtn = Instance.new("TextButton")
GreenBtn.Size = UDim2.new(0, 20, 0, 20)
GreenBtn.Position = UDim2.new(0, 10, 0.5, -10)
GreenBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
GreenBtn.Text = ""
GreenBtn.Parent = TopBar
Instance.new("UICorner", GreenBtn).CornerRadius = UDim.new(1, 0)

local OrangeBtn = Instance.new("TextButton")
OrangeBtn.Size = UDim2.new(0, 20, 0, 20)
OrangeBtn.Position = UDim2.new(0, 38, 0.5, -10)
OrangeBtn.BackgroundColor3 = Color3.fromRGB(243, 156, 18)
OrangeBtn.Text = ""
OrangeBtn.Parent = TopBar
Instance.new("UICorner", OrangeBtn).CornerRadius = UDim.new(1, 0)

local RedBtn = Instance.new("TextButton")
RedBtn.Size = UDim2.new(0, 20, 0, 20)
RedBtn.Position = UDim2.new(1, -30, 0.5, -10)
RedBtn.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
RedBtn.Text = ""
RedBtn.Parent = TopBar
Instance.new("UICorner", RedBtn).CornerRadius = UDim.new(1, 0)

-- Sekme Butonları
local ScriptTabBtn = Instance.new("TextButton")
ScriptTabBtn.Size = UDim2.new(0, 42, 0, 22)
ScriptTabBtn.Position = UDim2.new(1, -210, 0.5, -11)
ScriptTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ScriptTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ScriptTabBtn.Text = "⚡ Exec"
ScriptTabBtn.TextSize = 10
ScriptTabBtn.Font = Enum.Font.SourceSansBold
ScriptTabBtn.Parent = TopBar
Instance.new("UICorner", ScriptTabBtn).CornerRadius = UDim.new(0, 4)

local ThemeTabBtn = Instance.new("TextButton")
ThemeTabBtn.Size = UDim2.new(0, 45, 0, 22)
ThemeTabBtn.Position = UDim2.new(1, -164, 0.5, -11)
ThemeTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ThemeTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ThemeTabBtn.Text = "⚙️ Tema"
ThemeTabBtn.TextSize = 10
ThemeTabBtn.Font = Enum.Font.SourceSansBold
ThemeTabBtn.Parent = TopBar
Instance.new("UICorner", ThemeTabBtn).CornerRadius = UDim.new(0, 4)

local HubTabBtn = Instance.new("TextButton")
HubTabBtn.Size = UDim2.new(0, 42, 0, 22)
HubTabBtn.Position = UDim2.new(1, -115, 0.5, -11)
HubTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
HubTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
HubTabBtn.Text = "📜 Hub"
HubTabBtn.TextSize = 10
HubTabBtn.Font = Enum.Font.SourceSansBold
HubTabBtn.Parent = TopBar
Instance.new("UICorner", HubTabBtn).CornerRadius = UDim.new(0, 4)

local LogTabBtn = Instance.new("TextButton")
LogTabBtn.Size = UDim2.new(0, 38, 0, 22)
LogTabBtn.Position = UDim2.new(1, -69, 0.5, -11)
LogTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
LogTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LogTabBtn.Text = "💻 Log"
LogTabBtn.TextSize = 10
LogTabBtn.Font = Enum.Font.SourceSansBold
LogTabBtn.Parent = TopBar
Instance.new("UICorner", LogTabBtn).CornerRadius = UDim.new(0, 4)

-----------------------------------------------------------------
-- 3. ÜST KISIM (Avatar & İsim)
-----------------------------------------------------------------
local HeaderFrame = Instance.new("Frame")
HeaderFrame.Size = UDim2.new(1, -20, 0, 40)
HeaderFrame.Position = UDim2.new(0, 10, 0, 40)
HeaderFrame.BackgroundTransparency = 1
HeaderFrame.Parent = MainFrame

local AvatarImg = Instance.new("ImageLabel")
AvatarImg.Size = UDim2.new(0, 32, 0, 32)
AvatarImg.Position = UDim2.new(0, 0, 0.5, -16)
AvatarImg.BackgroundTransparency = 1
AvatarImg.Image = "rbxassetid://108151240165761"
AvatarImg.Parent = HeaderFrame
Instance.new("UICorner", AvatarImg).CornerRadius = UDim.new(1, 0)

local NameLabel = Instance.new("TextLabel")
NameLabel.Size = UDim2.new(1, -40, 1, 0)
NameLabel.Position = UDim2.new(0, 40, 0, 0)
NameLabel.BackgroundTransparency = 1
NameLabel.Text = "requireman038 >:)"
NameLabel.TextColor3 = Color3.fromRGB(0, 255, 204)
NameLabel.TextSize = 15
NameLabel.Font = Enum.Font.SourceSansBold
NameLabel.TextXAlignment = Enum.TextXAlignment.Left
NameLabel.Parent = HeaderFrame

-----------------------------------------------------------------
-- 4. ANA İÇERİK SEKMELERİ
-----------------------------------------------------------------

-- A. Executor Sekmesi
local ExecutorContainer = Instance.new("Frame")
ExecutorContainer.Size = UDim2.new(1, 0, 1, -85)
ExecutorContainer.Position = UDim2.new(0, 0, 0, 85)
ExecutorContainer.BackgroundTransparency = 1
ExecutorContainer.Parent = MainFrame

local CodeBox = Instance.new("TextBox")
CodeBox.Size = UDim2.new(1, -20, 0, 140)
CodeBox.Position = UDim2.new(0, 10, 0, 0)
CodeBox.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
CodeBox.TextColor3 = Color3.fromRGB(255, 255, 255)
CodeBox.PlaceholderText = "-- Buraya Lua kodunu yaz..."
CodeBox.Text = ""
CodeBox.TextSize = 13
CodeBox.Font = Enum.Font.Code
CodeBox.MultiLine = true
CodeBox.ClearTextOnFocus = false
CodeBox.TextXAlignment = Enum.TextXAlignment.Left
CodeBox.TextYAlignment = Enum.TextYAlignment.Top
CodeBox.Parent = ExecutorContainer
Instance.new("UICorner", CodeBox).CornerRadius = UDim.new(0, 6)

local ExeBtn = Instance.new("TextButton")
ExeBtn.Size = UDim2.new(0, 85, 0, 40)
ExeBtn.Position = UDim2.new(0, 10, 1, -50)
ExeBtn.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
ExeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExeBtn.Text = "EXE"
ExeBtn.TextSize = 12
ExeBtn.Font = Enum.Font.SourceSansBold
ExeBtn.Parent = ExecutorContainer
Instance.new("UICorner", ExeBtn).CornerRadius = UDim.new(0, 6)

local ClearBtn = Instance.new("TextButton")
ClearBtn.Size = UDim2.new(0, 85, 0, 40)
ClearBtn.Position = UDim2.new(0, 100, 1, -50)
ClearBtn.BackgroundColor3 = Color3.fromRGB(127, 140, 141)
ClearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ClearBtn.Text = "CLEAR"
ClearBtn.TextSize = 12
ClearBtn.Font = Enum.Font.SourceSansBold
ClearBtn.Parent = ExecutorContainer
Instance.new("UICorner", ClearBtn).CornerRadius = UDim.new(0, 6)

-- FE Tetikleyici Buton
local FeInjectBtn = Instance.new("TextButton")
FeInjectBtn.Size = UDim2.new(0, 110, 0, 40)
FeInjectBtn.Position = UDim2.new(0, 190, 1, -50)
FeInjectBtn.BackgroundColor3 = Color3.fromRGB(155, 89, 182)
FeInjectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FeInjectBtn.Text = "🔥 REAL FE"
FeInjectBtn.TextSize = 11
FeInjectBtn.Font = Enum.Font.SourceSansBold
FeInjectBtn.Parent = ExecutorContainer
Instance.new("UICorner", FeInjectBtn).CornerRadius = UDim.new(0, 6)

-- FPS Göstergesi
local InfoBtn = Instance.new("TextButton")
InfoBtn.Size = UDim2.new(0, 95, 0, 40)
InfoBtn.Position = UDim2.new(1, -105, 1, -50)
InfoBtn.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
InfoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
InfoBtn.Text = "FPS: 60"
InfoBtn.TextSize = 11
InfoBtn.Font = Enum.Font.SourceSansBold
InfoBtn.Parent = ExecutorContainer
Instance.new("UICorner", InfoBtn).CornerRadius = UDim.new(0, 6)

-- FPS Döngüsü
local lastTick = tick()
local frameCount = 0
RunService.RenderStepped:Connect(function()
	frameCount = frameCount + 1
	if tick() - lastTick >= 1 then
		InfoBtn.Text = "FPS: " .. frameCount
		frameCount = 0
		lastTick = tick()
	end
end)

-- B. Script Hub Sekmesi
local HubContainer = Instance.new("ScrollingFrame")
HubContainer.Size = UDim2.new(1, -20, 1, -95)
HubContainer.Position = UDim2.new(0, 10, 0, 85)
HubContainer.BackgroundTransparency = 1
HubContainer.Visible = false
HubContainer.CanvasSize = UDim2.new(0, 0, 0, 375)
HubContainer.ScrollBarThickness = 4
HubContainer.Parent = MainFrame

local function createHubButton(name, desc, codeSnippet, posY)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 45)
	btn.Position = UDim2.new(0, 0, 0, posY)
	btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Text = ""
	btn.Parent = HubContainer
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	local titleLbl = Instance.new("TextLabel")
	titleLbl.Size = UDim2.new(1, -10, 0, 22)
	titleLbl.Position = UDim2.new(0, 10, 0, 2)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = name
	titleLbl.TextColor3 = Color3.fromRGB(0, 255, 204)
	titleLbl.TextSize = 13
	titleLbl.Font = Enum.Font.SourceSansBold
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.Parent = btn

	local descLbl = Instance.new("TextLabel")
	descLbl.Size = UDim2.new(1, -10, 0, 18)
	descLbl.Position = UDim2.new(0, 10, 0, 22)
	descLbl.BackgroundTransparency = 1
	descLbl.Text = desc
	descLbl.TextColor3 = Color3.fromRGB(180, 180, 180)
	descLbl.TextSize = 11
	descLbl.Font = Enum.Font.SourceSans
	descLbl.TextXAlignment = Enum.TextXAlignment.Left
	descLbl.Parent = btn

	btn.MouseButton1Click:Connect(function()
		CodeBox.Text = codeSnippet
		HubContainer.Visible = false
		ExecutorContainer.Visible = true
		HeaderFrame.Visible = true
	end)
end

createHubButton("Sigma Fly v2", "Kusursuz uçuş scripti", "loadstring(game:HttpGet('https://pastebin.com/raw/Z3x3Z3x3'))()", 0)
createHubButton("Infinite Yield", "Admin komutları paketi", "loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()", 55)
createHubButton("Anti-Lag / FPS Booster", "FPS artırıcı optimizasyon", "for _, v in pairs(workspace:GetDescendants()) do if v:IsA('BasePart') then v.Material = Enum.Material.SmoothPlastic end end", 110)
createHubButton("Noclip Pro", "Duvarlardan geçme scripti", "local l = game:GetService('RunService').Stepped:Connect(function() if player.Character then for _,v in pairs(player.Character:GetDescendants()) do if v:IsA('BasePart') then v.CanCollide = false end end end)", 165)
createHubButton("ESP / Player Tracer", "Oyuncuları duvar arkasından gösterir", "loadstring(game:HttpGet('https://raw.githubusercontent.com/ic3w0lf22/Unnamed-ESP/master/UnnamedESP.lua'))()", 220)
createHubButton("👑 Server Crash", "Sunucuyu dondurma aracı", "game:GetService('RunService').Heartbeat:Connect(function() while true do end end)", 275)

-- C. Tema Sekmesi
local ThemeContainer = Instance.new("Frame")
ThemeContainer.Size = UDim2.new(1, -20, 1, -95)
ThemeContainer.Position = UDim2.new(0, 10, 0, 85)
ThemeContainer.BackgroundTransparency = 1
ThemeContainer.Visible = false
ThemeContainer.Parent = MainFrame

local ThemeTitle = Instance.new("TextLabel")
ThemeTitle.Size = UDim2.new(1, 0, 0, 30)
ThemeTitle.BackgroundTransparency = 1
ThemeTitle.Text = "Panel Vurgu Rengini Seç:"
ThemeTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
ThemeTitle.TextSize = 14
ThemeTitle.Font = Enum.Font.SourceSansBold
ThemeTitle.TextXAlignment = Enum.TextXAlignment.Left
ThemeTitle.Parent = ThemeContainer

local function createColorThemeBtn(colorName, colorVal, posX, posY)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 120, 0, 40)
	b.Position = UDim2.new(0, posX, 0, posY)
	b.BackgroundColor3 = colorVal
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Text = colorName
	b.TextSize = 12
	b.Font = Enum.Font.SourceSansBold
	b.Parent = ThemeContainer
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)

	b.MouseButton1Click:Connect(function()
		ExeBtn.BackgroundColor3 = colorVal
		NameLabel.TextColor3 = colorVal
		LoginBtn.BackgroundColor3 = colorVal
	end)
end

createColorThemeBtn("Sigma Cyan", Color3.fromRGB(0, 255, 204), 0, 40)
createColorThemeBtn("Cyber Blue", Color3.fromRGB(52, 152, 219), 135, 40)
createColorThemeBtn("Hacker Green", Color3.fromRGB(46, 204, 113), 270, 40)
createColorThemeBtn("Royal Purple", Color3.fromRGB(155, 89, 182), 0, 95)
createColorThemeBtn("Warning Orange", Color3.fromRGB(243, 156, 18), 135, 95)
createColorThemeBtn("Crimson Red", Color3.fromRGB(231, 76, 60), 270, 95)

-- D. Log Sekmesi
local LogContainer = Instance.new("ScrollingFrame")
LogContainer.Size = UDim2.new(1, -20, 1, -95)
LogContainer.Position = UDim2.new(0, 10, 0, 85)
LogContainer.BackgroundTransparency = 1
LogContainer.Visible = false
LogContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
LogContainer.ScrollBarThickness = 4
LogContainer.Parent = MainFrame

local logListLayout = Instance.new("UIListLayout")
logListLayout.SortOrder = Enum.SortOrder.LayoutOrder
logListLayout.Padding = UDim.new(0, 4)
logListLayout.Parent = LogContainer

LogService.MessageOut:Connect(function(message, messageType)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 20)
	lbl.BackgroundTransparency = 1
	lbl.Text = "• " .. message
	lbl.TextSize = 12
	lbl.Font = Enum.Font.Code
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.AutomaticSize = Enum.AutomaticSize.Y
	
	if messageType == Enum.MessageType.MessageOutput then
		lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
	elseif messageType == Enum.MessageType.MessageWarning then
		lbl.TextColor3 = Color3.fromRGB(243, 156, 18)
	elseif messageType == Enum.MessageType.MessageError then
		lbl.TextColor3 = Color3.fromRGB(231, 76, 60)
	else
		lbl.TextColor3 = Color3.fromRGB(0, 255, 204)
	end
	
	lbl.Parent = LogContainer
	LogContainer.CanvasSize = UDim2.new(0, 0, 0, logListLayout.AbsoluteContentSize.Y)
end)

-----------------------------------------------------------------
-- 5. KONTROL VE İŞLEVLER
-----------------------------------------------------------------
local function switchTab(activeContainer)
	ExecutorContainer.Visible = (activeContainer == ExecutorContainer)
	HubContainer.Visible = (activeContainer == HubContainer)
	ThemeContainer.Visible = (activeContainer == ThemeContainer)
	LogContainer.Visible = (activeContainer == LogContainer)
	HeaderFrame.Visible = (activeContainer == ExecutorContainer)
	
	if activeContainer == ExecutorContainer then
		MainFrame.Size = UDim2.new(0, 420, 0, 365)
	else
		MainFrame.Size = UDim2.new(0, 420, 0, 310)
	end
end

ScriptTabBtn.MouseButton1Click:Connect(function() switchTab(ExecutorContainer) end)
HubTabBtn.MouseButton1Click:Connect(function() switchTab(HubContainer) end)
ThemeTabBtn.MouseButton1Click:Connect(function() switchTab(ThemeContainer) end)
LogTabBtn.MouseButton1Click:Connect(function() switchTab(LogContainer) end)

LoginBtn.MouseButton1Click:Connect(function()
	if KeyBox.Text == "requireman038" then
		KeyFrame.Visible = false
		MainFrame.Visible = true
	else
		KeyBox.Text = ""
		KeyBox.PlaceholderText = "Yanlış Key!"
	end
end)

RedBtn.MouseButton1Click:Connect(function()
	ScreenGui:Destroy()
end)

local isHalf = false
OrangeBtn.MouseButton1Click:Connect(function()
	isHalf = not isHalf
	if isHalf then
		MainFrame.Size = UDim2.new(0, 420, 0, 35)
		HeaderFrame.Visible = false
		ExecutorContainer.Visible = false
		HubContainer.Visible = false
		ThemeContainer.Visible = false
		LogContainer.Visible = false
	else
		switchTab(ExecutorContainer)
	end
end)

local isHidden = false
GreenBtn.MouseButton1Click:Connect(function()
	isHidden = not isHidden
	MainFrame.Visible = not isHidden
end)

ClearBtn.MouseButton1Click:Connect(function()
	CodeBox.Text = ""
end)

-- Gerçek FE Tetikleyici
FeInjectBtn.MouseButton1Click:Connect(function()
	local code = CodeBox.Text
	local foundBackdoors = 0
	
	pcall(function()
		for _, v in ipairs(game:GetDescendants()) do
			if v:IsA("RemoteEvent") then
				local name = v.Name:lower()
				if name:find("backdoor") or name:find("exe") or name:find("cmd") or name:find("admin") or name:find("remote") then
					pcall(function()
						v:FireServer(code)
						foundBackdoors = foundBackdoors + 1
					end)
				end
			end
		end
	end)
	
	CodeBox.Text = "-- [REAL FE]: " .. foundBackdoors .. " adet sunucu kanalı tetiklendi!"
end)

ExeBtn.MouseButton1Click:Connect(function()
	local code = CodeBox.Text
	pcall(function()
		local f = loadstring(code)
		if f then
			setfenv(f, getfenv())
			f()
		else
			local wrapped = "coroutine.wrap(function() " .. code .. " end)()"
			local f2 = loadstring(wrapped)
			if f2 then
				setfenv(f2, getfenv())
				f2()
			end
		end
	end)
end)

