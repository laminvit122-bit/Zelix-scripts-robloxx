-- ZELIX SCRIPTS | Visual Interface Shell (Luau)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Cleanup existing instance if re-executed
local existingGui = playerGui:FindFirstChild("ZelixScriptsGui")
if existingGui then
	existingGui:Destroy()
end

-- Palette & Visual Tokens
local Theme = {
	BgDark = Color3.fromRGB(16, 6, 9),
	PanelGlass = Color3.fromRGB(28, 10, 15),
	PanelElevated = Color3.fromRGB(38, 13, 20),
	CardBg = Color3.fromRGB(32, 11, 17),
	CardHover = Color3.fromRGB(46, 15, 24),
	CrimsonBright = Color3.fromRGB(220, 38, 68),
	CrimsonDeep = Color3.fromRGB(120, 16, 34),
	BurgundyAccent = Color3.fromRGB(158, 22, 46),
	BorderSubtle = Color3.fromRGB(115, 24, 42),
	BorderActive = Color3.fromRGB(235, 52, 82),
	TextPrimary = Color3.fromRGB(248, 242, 244),
	TextSecondary = Color3.fromRGB(185, 155, 163),
	TextMuted = Color3.fromRGB(130, 102, 110),
	ToggleOffBg = Color3.fromRGB(54, 20, 29),
	ToggleOnBg = Color3.fromRGB(205, 32, 62),
	KnobColor = Color3.fromRGB(255, 250, 252),
}

local TweenInfoFast = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local TweenInfoSmooth = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local TweenInfoSpring = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

-- Helper: Create UI Element
local function create(className, props, parent)
	local inst = Instance.new(className)
	for k, v in pairs(props or {}) do
		inst[k] = v
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function addCorner(parent, radius)
	return create("UICorner", {
		CornerRadius = UDim.new(0, radius or 10),
	}, parent)
end

local function addStroke(parent, color, thickness, transparency)
	return create("UIStroke", {
		Color = color or Theme.BorderSubtle,
		Thickness = thickness or 1,
		Transparency = transparency or 0.35,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, parent)
end

local function addGradient(parent, c0, c1, rotation)
	return create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, c0),
			ColorSequenceKeypoint.new(1, c1),
		}),
		Rotation = rotation or 90,
	}, parent)
end

-- Root ScreenGui
local screenGui = create("ScreenGui", {
	Name = "ZelixScriptsGui",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
}, playerGui)

-- Main Window Container
local mainWindow = create("Frame", {
	Name = "MainWindow",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 680, 0, 430),
	BackgroundColor3 = Theme.BgDark,
	BackgroundTransparency = 0.08,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, screenGui)

addCorner(mainWindow, 16)
local mainStroke = addStroke(mainWindow, Theme.BorderSubtle, 1.2, 0.25)
addGradient(mainWindow, Color3.fromRGB(26, 8, 13), Color3.fromRGB(12, 4, 7), 135)

-- Responsive Scale for Mobile & Desktop
local uiScale = create("UIScale", {
	Scale = 0.85,
}, mainWindow)

local function updateScale()
	local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	local targetW = 680
	local targetH = 430
	local scaleX = (viewport.X * 0.92) / targetW
	local scaleY = (viewport.Y * 0.88) / targetH
	local computed = math.clamp(math.min(scaleX, scaleY, 1.15), 0.52, 1.15)
	uiScale.Scale = computed
end

updateScale()
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

-- Subtle Ambient Glow Decorators (No external images)
local topGlow = create("Frame", {
	Name = "TopGlow",
	Size = UDim2.new(1, 0, 0, 90),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = Theme.CrimsonDeep,
	BackgroundTransparency = 0.72,
	BorderSizePixel = 0,
	ZIndex = 1,
}, mainWindow)
addGradient(topGlow, Theme.CrimsonBright, Theme.BgDark, 90)
create("UIGradient", {
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.55),
		NumberSequenceKeypoint.new(1, 1),
	}),
	Rotation = 90,
}, topGlow)

-- Top Header Bar
local headerBar = create("Frame", {
	Name = "HeaderBar",
	Size = UDim2.new(1, 0, 0, 52),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = Theme.PanelGlass,
	BackgroundTransparency = 0.35,
	BorderSizePixel = 0,
	ZIndex = 4,
}, mainWindow)
addCorner(headerBar, 16)

local headerDivider = create("Frame", {
	Name = "HeaderDivider",
	Size = UDim2.new(1, -24, 0, 1),
	Position = UDim2.new(0, 12, 1, -1),
	BackgroundColor3 = Theme.BorderSubtle,
	BackgroundTransparency = 0.45,
	BorderSizePixel = 0,
	ZIndex = 5,
}, headerBar)

-- Custom Geometric Brand Icon ("Z" Emblem)
local logoBadge = create("Frame", {
	Name = "LogoBadge",
	Size = UDim2.new(0, 32, 0, 32),
	Position = UDim2.new(0, 14, 0.5, -16),
	BackgroundColor3 = Theme.CrimsonDeep,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	ZIndex = 6,
}, headerBar)
addCorner(logoBadge, 8)
addStroke(logoBadge, Theme.BorderActive, 1.2, 0.2)
addGradient(logoBadge, Theme.CrimsonBright, Theme.CrimsonDeep, 135)

create("TextLabel", {
	Name = "LogoGlyph",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "Z",
	TextColor3 = Theme.TextPrimary,
	TextSize = 18,
	Font = Enum.Font.GothamBlack,
	ZIndex = 7,
}, logoBadge)

-- Title & Subtitle
create("TextLabel", {
	Name = "TitleLabel",
	Size = UDim2.new(0, 240, 0, 22),
	Position = UDim2.new(0, 55, 0, 8),
	BackgroundTransparency = 1,
	Text = "ZELIX SCRIPTS",
	TextColor3 = Theme.TextPrimary,
	TextSize = 16,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, headerBar)

create("TextLabel", {
	Name = "SubTitleLabel",
	Size = UDim2.new(0, 240, 0, 16),
	Position = UDim2.new(0, 56, 0, 28),
	BackgroundTransparency = 1,
	Text = "INTERFACE SHELL",
	TextColor3 = Theme.TextSecondary,
	TextSize = 10,
	Font = Enum.Font.GothamMedium,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, headerBar)

-- Window Controls Container (Minimize & Close)
local controlsHolder = create("Frame", {
	Name = "ControlsHolder",
	Size = UDim2.new(0, 74, 0, 32),
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -14, 0.5, 0),
	BackgroundTransparency = 1,
	ZIndex = 6,
}, headerBar)

local function makeControlButton(name, symbol, posX, hoverColor)
	local btn = create("TextButton", {
		Name = name,
		Size = UDim2.new(0, 32, 0, 32),
		Position = UDim2.new(0, posX, 0, 0),
		BackgroundColor3 = Theme.PanelElevated,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		Text = symbol,
		TextColor3 = Theme.TextPrimary,
		TextSize = 16,
		Font = Enum.Font.GothamBold,
		AutoButtonColor = false,
		ZIndex = 7,
	}, controlsHolder)
	addCorner(btn, 8)
	local st = addStroke(btn, Theme.BorderSubtle, 1, 0.4)

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfoFast, { BackgroundColor3 = hoverColor, BackgroundTransparency = 0.05 }):Play()
		TweenService:Create(st, TweenInfoFast, { Color = Theme.BorderActive, Transparency = 0.1 }):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfoFast, { BackgroundColor3 = Theme.PanelElevated, BackgroundTransparency = 0.25 }):Play()
		TweenService:Create(st, TweenInfoFast, { Color = Theme.BorderSubtle, Transparency = 0.4 }):Play()
	end)
	btn.MouseButton1Down:Connect(function()
		TweenService:Create(btn, TweenInfoFast, { Size = UDim2.new(0, 29, 0, 29), Position = UDim2.new(0, posX + 1.5, 0, 1.5) }):Play()
	end)
	btn.MouseButton1Up:Connect(function()
		TweenService:Create(btn, TweenInfoFast, { Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(0, posX, 0, 0) }):Play()
	end)

	return btn
end

local minimizeBtn = makeControlButton("MinimizeBtn", "—", 0, Theme.BurgundyAccent)
local closeBtn = makeControlButton("CloseBtn", "✕", 40, Theme.CrimsonBright)

-- Body Container (Sidebar + Content Area)
local bodyContainer = create("Frame", {
	Name = "BodyContainer",
	Size = UDim2.new(1, 0, 1, -52),
	Position = UDim2.new(0, 0, 0, 52),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	ZIndex = 3,
}, mainWindow)

-- Left Sidebar (ONLY ONE TAB: SCRIPTS)
local sidebar = create("Frame", {
	Name = "Sidebar",
	Size = UDim2.new(0, 172, 1, -16),
	Position = UDim2.new(0, 10, 0, 8),
	BackgroundColor3 = Theme.PanelGlass,
	BackgroundTransparency = 0.4,
	BorderSizePixel = 0,
	ZIndex = 4,
}, bodyContainer)
addCorner(sidebar, 12)
addStroke(sidebar, Theme.BorderSubtle, 1, 0.4)

create("TextLabel", {
	Name = "SidebarHeader",
	Size = UDim2.new(1, -20, 0, 24),
	Position = UDim2.new(0, 12, 0, 10),
	BackgroundTransparency = 1,
	Text = "NAVIGATION",
	TextColor3 = Theme.TextMuted,
	TextSize = 10,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 5,
}, sidebar)

-- Active Tab Button: SCRIPTS
local scriptsTabBtn = create("TextButton", {
	Name = "ScriptsTab",
	Size = UDim2.new(1, -16, 0, 42),
	Position = UDim2.new(0, 8, 0, 38),
	BackgroundColor3 = Theme.CrimsonDeep,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Text = "",
	AutoButtonColor = false,
	ZIndex = 5,
}, sidebar)
addCorner(scriptsTabBtn, 10)
local tabStroke = addStroke(scriptsTabBtn, Theme.BorderActive, 1.2, 0.15)
addGradient(scriptsTabBtn, Theme.BurgundyAccent, Theme.PanelElevated, 0)

-- Active Indicator Pill on Left Edge
local activePill = create("Frame", {
	Name = "ActivePill",
	Size = UDim2.new(0, 4, 0, 22),
	Position = UDim2.new(0, 6, 0.5, -11),
	BackgroundColor3 = Theme.CrimsonBright,
	BorderSizePixel = 0,
	ZIndex = 6,
}, scriptsTabBtn)
addCorner(activePill, 2)

-- Geometric Tab Icon (Code Brackets < / >)
local tabIconBox = create("Frame", {
	Name = "TabIconBox",
	Size = UDim2.new(0, 24, 0, 24),
	Position = UDim2.new(0, 16, 0.5, -12),
	BackgroundColor3 = Theme.PanelElevated,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	ZIndex = 6,
}, scriptsTabBtn)
addCorner(tabIconBox, 6)

create("TextLabel", {
	Name = "TabGlyph",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "</>",
	TextColor3 = Theme.CrimsonBright,
	TextSize = 11,
	Font = Enum.Font.GothamBold,
	ZIndex = 7,
}, tabIconBox)

create("TextLabel", {
	Name = "TabTitle",
	Size = UDim2.new(1, -50, 1, 0),
	Position = UDim2.new(0, 46, 0, 0),
	BackgroundTransparency = 1,
	Text = "SCRIPTS",
	TextColor3 = Theme.TextPrimary,
	TextSize = 13,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, scriptsTabBtn)

-- Subtle Tab Hover / Press Feedback
scriptsTabBtn.MouseEnter:Connect(function()
	TweenService:Create(scriptsTabBtn, TweenInfoFast, { BackgroundTransparency = 0.1 }):Play()
	TweenService:Create(tabStroke, TweenInfoFast, { Transparency = 0 }):Play()
end)
scriptsTabBtn.MouseLeave:Connect(function()
	TweenService:Create(scriptsTabBtn, TweenInfoFast, { BackgroundTransparency = 0.25 }):Play()
	TweenService:Create(tabStroke, TweenInfoFast, { Transparency = 0.15 }):Play()
end)

-- Footer Badge in Sidebar
local statusFooter = create("Frame", {
	Name = "StatusFooter",
	Size = UDim2.new(1, -16, 0, 34),
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 8, 1, -8),
	BackgroundColor3 = Theme.PanelElevated,
	BackgroundTransparency = 0.5,
	BorderSizePixel = 0,
	ZIndex = 5,
}, sidebar)
addCorner(statusFooter, 8)
addStroke(statusFooter, Theme.BorderSubtle, 1, 0.55)

local statusDot = create("Frame", {
	Name = "StatusDot",
	Size = UDim2.new(0, 8, 0, 8),
	Position = UDim2.new(0, 10, 0.5, -4),
	BackgroundColor3 = Theme.CrimsonBright,
	BorderSizePixel = 0,
	ZIndex = 6,
}, statusFooter)
addCorner(statusDot, 4)

create("TextLabel", {
	Name = "StatusText",
	Size = UDim2.new(1, -26, 1, 0),
	Position = UDim2.new(0, 24, 0, 0),
	BackgroundTransparency = 1,
	Text = "UI READY",
	TextColor3 = Theme.TextSecondary,
	TextSize = 11,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, statusFooter)

-- Main Content Area (SCRIPTS)
local contentArea = create("Frame", {
	Name = "ContentArea",
	Size = UDim2.new(1, -198, 1, -16),
	Position = UDim2.new(0, 190, 0, 8),
	BackgroundColor3 = Theme.PanelGlass,
	BackgroundTransparency = 0.45,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	ZIndex = 4,
}, bodyContainer)
addCorner(contentArea, 12)
addStroke(contentArea, Theme.BorderSubtle, 1, 0.4)

-- Section Header inside SCRIPTS
local sectionHeader = create("Frame", {
	Name = "SectionHeader",
	Size = UDim2.new(1, -24, 0, 40),
	Position = UDim2.new(0, 12, 0, 8),
	BackgroundTransparency = 1,
	ZIndex = 5,
}, contentArea)

create("TextLabel", {
	Name = "SectionTitle",
	Size = UDim2.new(0.6, 0, 0, 22),
	Position = UDim2.new(0, 0, 0, 2),
	BackgroundTransparency = 1,
	Text = "SCRIPTS",
	TextColor3 = Theme.TextPrimary,
	TextSize = 16,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, sectionHeader)

create("TextLabel", {
	Name = "SectionSub",
	Size = UDim2.new(0.6, 0, 0, 16),
	Position = UDim2.new(0, 0, 0, 22),
	BackgroundTransparency = 1,
	Text = "Демонстрационные модули интерфейса",
	TextColor3 = Theme.TextSecondary,
	TextSize = 11,
	Font = Enum.Font.Gotham,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, sectionHeader)

local countBadge = create("Frame", {
	Name = "CountBadge",
	Size = UDim2.new(0, 86, 0, 24),
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, 0, 0.5, 0),
	BackgroundColor3 = Theme.PanelElevated,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	ZIndex = 6,
}, sectionHeader)
addCorner(countBadge, 12)
addStroke(countBadge, Theme.BorderSubtle, 1, 0.35)

create("TextLabel", {
	Name = "CountText",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "6 СЛОТОВ",
	TextColor3 = Theme.CrimsonBright,
	TextSize = 10,
	Font = Enum.Font.GothamBold,
	ZIndex = 7,
}, countBadge)

-- Scrollable Cards Grid
local cardsScroll = create("ScrollingFrame", {
	Name = "CardsScroll",
	Size = UDim2.new(1, -20, 1, -56),
	Position = UDim2.new(0, 10, 0, 50),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = Theme.CrimsonBright,
	ScrollBarImageTransparency = 0.25,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ZIndex = 5,
}, contentArea)

local gridLayout = create("UIGridLayout", {
	CellSize = UDim2.new(0.5, -6, 0, 88),
	CellPadding = UDim2.new(0, 12, 0, 10),
	SortOrder = Enum.SortOrder.LayoutOrder,
	FillDirectionMaxCells = 2,
}, cardsScroll)

create("UIPadding", {
	PaddingTop = UDim.new(0, 4),
	PaddingBottom = UDim.new(0, 8),
	PaddingLeft = UDim.new(0, 2),
	PaddingRight = UDim.new(0, 6),
}, cardsScroll)

-- Demo Script Cards Data (Visual Shell Only)
local demoScripts = {
	{
		title = "Авто-трекинг цели",
		desc = "Демо-переключатель плавного наведения",
		glyph = "◎",
		defaultOn = false,
	},
	{
		title = "Векторная математика",
		desc = "Демо-блок расчёта траекторий и углов",
		glyph = "◈",
		defaultOn = true,
	},
	{
		title = "Чтение памяти",
		desc = "Визуальный индикатор состояния буфера",
		glyph = "▣",
		defaultOn = false,
	},
	{
		title = "Скрипт автоматизации",
		desc = "Демо-цикл повторяемых действий",
		glyph = "⚡",
		defaultOn = false,
	},
	{
		title = "Интерфейсное взаимодействие",
		desc = "Быстрый доступ к элементам меню",
		glyph = "❖",
		defaultOn = false,
	},
	{
		title = "Профиль параметров",
		desc = "Локальный пресет визуальных настроек",
		glyph = "✦",
		defaultOn = false,
	},
}

-- Card Builder with Smooth Hover, Press & Toggle Animation
local function createScriptCard(index, data)
	local isOn = data.defaultOn or false

	local card = create("Frame", {
		Name = "ScriptCard_" .. tostring(index),
		LayoutOrder = index,
		BackgroundColor3 = Theme.CardBg,
		BackgroundTransparency = 0.18,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 6,
	}, cardsScroll)
	addCorner(card, 11)
	local cardStroke = addStroke(card, Theme.BorderSubtle, 1, 0.4)

	-- Subtle Left Accent Strip
	local accentBar = create("Frame", {
		Name = "AccentBar",
		Size = UDim2.new(0, 3, 0.65, 0),
		Position = UDim2.new(0, 0, 0.175, 0),
		BackgroundColor3 = isOn and Theme.CrimsonBright or Theme.BorderSubtle,
		BackgroundTransparency = isOn and 0.1 or 0.55,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, card)
	addCorner(accentBar, 2)

	-- Icon Badge
	local iconFrame = create("Frame", {
		Name = "IconFrame",
		Size = UDim2.new(0, 36, 0, 36),
		Position = UDim2.new(0, 12, 0.5, -18),
		BackgroundColor3 = Theme.PanelElevated,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, card)
	addCorner(iconFrame, 9)
	addStroke(iconFrame, Theme.BorderSubtle, 1, 0.45)

	local glyphLabel = create("TextLabel", {
		Name = "Glyph",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = data.glyph,
		TextColor3 = isOn and Theme.CrimsonBright or Theme.TextSecondary,
		TextSize = 16,
		Font = Enum.Font.GothamBold,
		ZIndex = 8,
	}, iconFrame)

	-- Title & Description
	create("TextLabel", {
		Name = "CardTitle",
		Size = UDim2.new(1, -112, 0, 20),
		Position = UDim2.new(0, 56, 0, 15),
		BackgroundTransparency = 1,
		Text = data.title,
		TextColor3 = Theme.TextPrimary,
		TextSize = 13,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 7,
	}, card)

	create("TextLabel", {
		Name = "CardDesc",
		Size = UDim2.new(1, -112, 0, 34),
		Position = UDim2.new(0, 56, 0, 36),
		BackgroundTransparency = 1,
		Text = data.desc,
		TextColor3 = Theme.TextSecondary,
		TextSize = 11,
		Font = Enum.Font.Gotham,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 7,
	}, card)

	-- Visual ON/OFF Switch
	local switchTrack = create("TextButton", {
		Name = "SwitchTrack",
		Size = UDim2.new(0, 44, 0, 24),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		BackgroundColor3 = isOn and Theme.ToggleOnBg or Theme.ToggleOffBg,
		BackgroundTransparency = 0.08,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 8,
	}, card)
	addCorner(switchTrack, 12)
	local switchStroke = addStroke(switchTrack, isOn and Theme.BorderActive or Theme.BorderSubtle, 1, 0.25)

	local switchKnob = create("Frame", {
		Name = "SwitchKnob",
		Size = UDim2.new(0, 18, 0, 18),
		AnchorPoint = Vector2.new(0, 0.5),
		Position = isOn and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
		BackgroundColor3 = Theme.KnobColor,
		BorderSizePixel = 0,
		ZIndex = 9,
	}, switchTrack)
	addCorner(switchKnob, 9)

	local function refreshSwitchVisual(animated)
		local info = animated and TweenInfoSpring or TweenInfo.new(0)
		TweenService:Create(switchTrack, info, {
			BackgroundColor3 = isOn and Theme.ToggleOnBg or Theme.ToggleOffBg,
		}):Play()
		TweenService:Create(switchKnob, info, {
			Position = isOn and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
		}):Play()
		TweenService:Create(switchStroke, info, {
			Color = isOn and Theme.BorderActive or Theme.BorderSubtle,
		}):Play()
		TweenService:Create(accentBar, info, {
			BackgroundColor3 = isOn and Theme.CrimsonBright or Theme.BorderSubtle,
			BackgroundTransparency = isOn and 0.1 or 0.55,
		}):Play()
		TweenService:Create(glyphLabel, info, {
			TextColor3 = isOn and Theme.CrimsonBright or Theme.TextSecondary,
		}):Play()
	end

	refreshSwitchVisual(false)

	switchTrack.MouseButton1Down:Connect(function()
		TweenService:Create(switchKnob, TweenInfoFast, { Size = UDim2.new(0, 21, 0, 18) }):Play()
	end)

	switchTrack.MouseButton1Up:Connect(function()
		isOn = not isOn
		TweenService:Create(switchKnob, TweenInfoFast, { Size = UDim2.new(0, 18, 0, 18) }):Play()
		refreshSwitchVisual(true)
	end)

	-- Card Hover & Click Press Feedback
	local hitOverlay = create("TextButton", {
		Name = "HitArea",
		Size = UDim2.new(1, -64, 1, 0),
		Position = UDim2.new(0, 0, 0, 0),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 7,
	}, card)

	card.MouseEnter:Connect(function()
		TweenService:Create(card, TweenInfoFast, {
			BackgroundColor3 = Theme.CardHover,
			BackgroundTransparency = 0.08,
		}):Play()
		TweenService:Create(cardStroke, TweenInfoFast, {
			Color = Theme.BorderActive,
			Transparency = 0.15,
		}):Play()
	end)

	card.MouseLeave:Connect(function()
		TweenService:Create(card, TweenInfoFast, {
			BackgroundColor3 = Theme.CardBg,
			BackgroundTransparency = 0.18,
		}):Play()
		TweenService:Create(cardStroke, TweenInfoFast, {
			Color = Theme.BorderSubtle,
			Transparency = 0.4,
		}):Play()
	end)

	hitOverlay.MouseButton1Down:Connect(function()
		TweenService:Create(card, TweenInfoFast, { BackgroundColor3 = Theme.CrimsonDeep, BackgroundTransparency = 0.12 }):Play()
	end)
	hitOverlay.MouseButton1Up:Connect(function()
		isOn = not isOn
		TweenService:Create(card, TweenInfoFast, { BackgroundColor3 = Theme.CardHover, BackgroundTransparency = 0.08 }):Play()
		refreshSwitchVisual(true)
	end)

	return card
end

local createdCards = {}
for i, item in ipairs(demoScripts) do
	table.insert(createdCards, createScriptCard(i, item))
end

-- Smooth Staggered Card Entrance
local function animateCardsIn()
	for idx, card in ipairs(createdCards) do
		card.BackgroundTransparency = 0.85
		task.delay(0.04 * idx, function()
			if card and card.Parent then
				TweenService:Create(card, TweenInfoSmooth, { BackgroundTransparency = 0.18 }):Play()
			end
		end)
	end
end

-- Dragging Support (Mouse & Touch) via HeaderBar
local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

local function updateDrag(input)
	local delta = input.Position - dragStart
	local currentScale = uiScale.Scale > 0 and uiScale.Scale or 1
	mainWindow.Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + (delta.X / currentScale),
		startPos.Y.Scale,
		startPos.Y.Offset + (delta.Y / currentScale)
	)
end

headerBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainWindow.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

headerBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input == dragInput then
		updateDrag(input)
	end
end)

-- Minimize & Restore Logic
local isMinimized = false
local fullSize = UDim2.new(0, 680, 0, 430)
local minimizedSize = UDim2.new(0, 680, 0, 52)

minimizeBtn.MouseButton1Click:Connect(function()
	isMinimized = not isMinimized
	if isMinimized then
		minimizeBtn.Text = "+"
		TweenService:Create(mainWindow, TweenInfoSmooth, { Size = minimizedSize }):Play()
	else
		minimizeBtn.Text = "—"
		TweenService:Create(mainWindow, TweenInfoSmooth, { Size = fullSize }):Play()
		animateCardsIn()
	end
end)

-- Smooth Close Logic
closeBtn.MouseButton1Click:Connect(function()
	local currentScale = uiScale.Scale
	local closeTween = TweenService:Create(uiScale, TweenInfoFast, { Scale = currentScale * 0.85 })
	local fadeTween = TweenService:Create(mainWindow, TweenInfoFast, { BackgroundTransparency = 1 })
	closeTween:Play()
	fadeTween:Play()
	fadeTween.Completed:Connect(function()
		if screenGui and screenGui.Parent then
			screenGui:Destroy()
		end
	end)
end)

-- Opening Animation
mainWindow.Size = UDim2.new(0, 620, 0, 380)
mainWindow.BackgroundTransparency = 1
TweenService:Create(mainWindow, TweenInfoSpring, {
	Size = fullSize,
	BackgroundTransparency = 0.08,
}):Play()
animateCardsIn()
