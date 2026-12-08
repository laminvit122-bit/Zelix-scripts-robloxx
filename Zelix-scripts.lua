-- ZELIX SCRIPTS | Pure Visual Interface (Luau)

local Players = game:GetService("Players")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local existingGui = playerGui:FindFirstChild("ZelixScriptsVisual")
if existingGui then
	existingGui:Destroy()
end

local Palette = {
	Void = Color3.fromRGB(11, 4, 7),
	Obsidian = Color3.fromRGB(20, 7, 11),
	Burgundy = Color3.fromRGB(42, 10, 18),
	Wine = Color3.fromRGB(78, 14, 28),
	Crimson = Color3.fromRGB(214, 28, 58),
	RoseGlow = Color3.fromRGB(255, 68, 98),
	StrokeSoft = Color3.fromRGB(128, 22, 42),
	StrokeBright = Color3.fromRGB(235, 48, 78),
	TextMain = Color3.fromRGB(252, 246, 248),
	TextDim = Color3.fromRGB(186, 152, 160),
	TextSub = Color3.fromRGB(132, 98, 108),
	SwitchTrack = Color3.fromRGB(48, 13, 22),
	SwitchKnob = Color3.fromRGB(255, 248, 250),
}

local function make(className, props, parent)
	local obj = Instance.new(className)
	for k, v in pairs(props or {}) do
		obj[k] = v
	end
	if parent then
		obj.Parent = parent
	end
	return obj
end

local function round(parent, px)
	return make("UICorner", { CornerRadius = UDim.new(0, px) }, parent)
end

local function border(parent, color, thickness, transparency, mode)
	return make("UIStroke", {
		Color = color or Palette.StrokeSoft,
		Thickness = thickness or 1,
		Transparency = transparency or 0.3,
		ApplyStrokeMode = mode or Enum.ApplyStrokeMode.Border,
	}, parent)
end

local function gradient(parent, c0, c1, rot, transSeq)
	return make("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, c0),
			ColorSequenceKeypoint.new(1, c1),
		}),
		Rotation = rot or 90,
		Transparency = transSeq,
	}, parent)
end

-- Root ScreenGui
local screenGui = make("ScreenGui", {
	Name = "ZelixScriptsVisual",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
}, playerGui)

-- Main Window
local window = make("Frame", {
	Name = "MainWindow",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 700, 0, 440),
	BackgroundColor3 = Palette.Obsidian,
	BackgroundTransparency = 0.06,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, screenGui)

round(window, 18)
border(window, Palette.StrokeBright, 1.35, 0.22)
gradient(window, Palette.Burgundy, Palette.Void, 135)

-- Responsive Scale
local scale = make("UIScale", { Scale = 0.85 }, window)
local function syncScale()
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local s = math.clamp(math.min((vp.X * 0.92) / 700, (vp.Y * 0.88) / 440, 1.15), 0.5, 1.15)
	scale.Scale = s
end
syncScale()
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(syncScale)
end

-- Ambient Crimson Glow Layer
local topAura = make("Frame", {
	Name = "TopAura",
	Size = UDim2.new(1, 0, 0, 120),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = Palette.Crimson,
	BackgroundTransparency = 0.78,
	BorderSizePixel = 0,
	ZIndex = 1,
}, window)
gradient(
	topAura,
	Palette.RoseGlow,
	Palette.Wine,
	90,
	NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.55),
		NumberSequenceKeypoint.new(1, 1),
	})
)

-- Header Bar
local header = make("Frame", {
	Name = "Header",
	Size = UDim2.new(1, 0, 0, 56),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = Palette.Burgundy,
	BackgroundTransparency = 0.35,
	BorderSizePixel = 0,
	ZIndex = 4,
}, window)
round(header, 18)
gradient(header, Palette.Wine, Palette.Obsidian, 0)

make("Frame", {
	Name = "HeaderLine",
	Size = UDim2.new(1, -28, 0, 1),
	Position = UDim2.new(0, 14, 1, -1),
	BackgroundColor3 = Palette.StrokeBright,
	BackgroundTransparency = 0.55,
	BorderSizePixel = 0,
	ZIndex = 5,
}, header)

-- Brand Icon
local brandMark = make("Frame", {
	Name = "BrandMark",
	Size = UDim2.new(0, 34, 0, 34),
	Position = UDim2.new(0, 16, 0.5, -17),
	BackgroundColor3 = Palette.Crimson,
	BackgroundTransparency = 0.1,
	BorderSizePixel = 0,
	ZIndex = 6,
}, header)
round(brandMark, 10)
border(brandMark, Palette.RoseGlow, 1.3, 0.15)
gradient(brandMark, Palette.RoseGlow, Palette.Wine, 135)

make("TextLabel", {
	Name = "MarkText",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "Z",
	TextColor3 = Palette.TextMain,
	TextSize = 19,
	Font = Enum.Font.GothamBlack,
	ZIndex = 7,
}, brandMark)

-- Title
make("TextLabel", {
	Name = "Title",
	Size = UDim2.new(0, 260, 0, 22),
	Position = UDim2.new(0, 60, 0, 9),
	BackgroundTransparency = 1,
	Text = "ZELIX SCRIPTS",
	TextColor3 = Palette.TextMain,
	TextSize = 17,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, header)

make("TextLabel", {
	Name = "Subtitle",
	Size = UDim2.new(0, 260, 0, 16),
	Position = UDim2.new(0, 61, 0, 30),
	BackgroundTransparency = 1,
	Text = "VISUAL SHELL",
	TextColor3 = Palette.TextDim,
	TextSize = 10,
	Font = Enum.Font.GothamMedium,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, header)

-- Window Action Buttons (Visual Only)
local winButtons = make("Frame", {
	Name = "WindowButtons",
	Size = UDim2.new(0, 74, 0, 32),
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -16, 0.5, 0),
	BackgroundTransparency = 1,
	ZIndex = 6,
}, header)

local minBtn = make("TextButton", {
	Name = "Minimize",
	Size = UDim2.new(0, 32, 0, 32),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = Palette.Burgundy,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Text = "—",
	TextColor3 = Palette.TextMain,
	TextSize = 15,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	ZIndex = 7,
}, winButtons)
round(minBtn, 9)
border(minBtn, Palette.StrokeSoft, 1, 0.35)

local closeBtn = make("TextButton", {
	Name = "Close",
	Size = UDim2.new(0, 32, 0, 32),
	Position = UDim2.new(0, 40, 0, 0),
	BackgroundColor3 = Palette.Wine,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Text = "✕",
	TextColor3 = Palette.RoseGlow,
	TextSize = 14,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	ZIndex = 7,
}, winButtons)
round(closeBtn, 9)
border(closeBtn, Palette.StrokeBright, 1, 0.35)

-- Body Layout
local body = make("Frame", {
	Name = "Body",
	Size = UDim2.new(1, 0, 1, -56),
	Position = UDim2.new(0, 0, 0, 56),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 3,
}, window)

-- Sidebar (Single Tab: SCRIPTS)
local sidebar = make("Frame", {
	Name = "Sidebar",
	Size = UDim2.new(0, 180, 1, -20),
	Position = UDim2.new(0, 12, 0, 10),
	BackgroundColor3 = Palette.Burgundy,
	BackgroundTransparency = 0.45,
	BorderSizePixel = 0,
	ZIndex = 4,
}, body)
round(sidebar, 14)
border(sidebar, Palette.StrokeSoft, 1, 0.35)
gradient(sidebar, Palette.Burgundy, Palette.Void, 180)

make("TextLabel", {
	Name = "NavCaption",
	Size = UDim2.new(1, -24, 0, 20),
	Position = UDim2.new(0, 14, 0, 12),
	BackgroundTransparency = 1,
	Text = "MENU",
	TextColor3 = Palette.TextSub,
	TextSize = 10,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 5,
}, sidebar)

local activeTab = make("Frame", {
	Name = "ScriptsTabActive",
	Size = UDim2.new(1, -18, 0, 44),
	Position = UDim2.new(0, 9, 0, 38),
	BackgroundColor3 = Palette.Wine,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	ZIndex = 5,
}, sidebar)
round(activeTab, 11)
border(activeTab, Palette.StrokeBright, 1.25, 0.15)
gradient(activeTab, Palette.Crimson, Palette.Wine, 0)

make("Frame", {
	Name = "TabIndicator",
	Size = UDim2.new(0, 4, 0, 24),
	Position = UDim2.new(0, 7, 0.5, -12),
	BackgroundColor3 = Palette.RoseGlow,
	BorderSizePixel = 0,
	ZIndex = 6,
}, activeTab)
round(activeTab:FindFirstChild("TabIndicator"), 2)

local tabIcon = make("Frame", {
	Name = "TabIcon",
	Size = UDim2.new(0, 26, 0, 26),
	Position = UDim2.new(0, 18, 0.5, -13),
	BackgroundColor3 = Palette.Obsidian,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	ZIndex = 6,
}, activeTab)
round(tabIcon, 8)
border(tabIcon, Palette.StrokeBright, 1, 0.3)

make("TextLabel", {
	Name = "TabGlyph",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "◈",
	TextColor3 = Palette.RoseGlow,
	TextSize = 13,
	Font = Enum.Font.GothamBold,
	ZIndex = 7,
}, tabIcon)

make("TextLabel", {
	Name = "TabLabel",
	Size = UDim2.new(1, -54, 1, 0),
	Position = UDim2.new(0, 50, 0, 0),
	BackgroundTransparency = 1,
	Text = "SCRIPTS",
	TextColor3 = Palette.TextMain,
	TextSize = 13,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, activeTab)

-- Content Panel
local content = make("Frame", {
	Name = "ContentPanel",
	Size = UDim2.new(1, -212, 1, -20),
	Position = UDim2.new(0, 200, 0, 10),
	BackgroundColor3 = Palette.Burgundy,
	BackgroundTransparency = 0.48,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	ZIndex = 4,
}, body)
round(content, 14)
border(content, Palette.StrokeSoft, 1, 0.35)
gradient(content, Palette.Burgundy, Palette.Void, 160)

-- Section Top Bar
local topBar = make("Frame", {
	Name = "SectionTop",
	Size = UDim2.new(1, -28, 0, 42),
	Position = UDim2.new(0, 14, 0, 10),
	BackgroundTransparency = 1,
	ZIndex = 5,
}, content)

make("TextLabel", {
	Name = "SectionHeading",
	Size = UDim2.new(0.7, 0, 0, 22),
	Position = UDim2.new(0, 0, 0, 2),
	BackgroundTransparency = 1,
	Text = "SCRIPTS",
	TextColor3 = Palette.TextMain,
	TextSize = 17,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, topBar)

make("TextLabel", {
	Name = "SectionCaption",
	Size = UDim2.new(0.7, 0, 0, 16),
	Position = UDim2.new(0, 0, 0, 24),
	BackgroundTransparency = 1,
	Text = "Демонстрационные карточки",
	TextColor3 = Palette.TextDim,
	TextSize = 11,
	Font = Enum.Font.Gotham,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, topBar)

local pillBadge = make("Frame", {
	Name = "PillBadge",
	Size = UDim2.new(0, 74, 0, 24),
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, 0, 0.5, 0),
	BackgroundColor3 = Palette.Wine,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	ZIndex = 6,
}, topBar)
round(pillBadge, 12)
border(pillBadge, Palette.StrokeBright, 1, 0.3)

make("TextLabel", {
	Name = "PillText",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "6 ITEMS",
	TextColor3 = Palette.RoseGlow,
	TextSize = 10,
	Font = Enum.Font.GothamBold,
	ZIndex = 7,
}, pillBadge)

-- Cards Grid
local scroll = make("ScrollingFrame", {
	Name = "CardsGridContainer",
	Size = UDim2.new(1, -22, 1, -60),
	Position = UDim2.new(0, 11, 0, 54),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = Palette.Crimson,
	ScrollBarImageTransparency = 0.3,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ZIndex = 5,
}, content)

make("UIGridLayout", {
	CellSize = UDim2.new(0.5, -7, 0, 92),
	CellPadding = UDim2.new(0, 14, 0, 12),
	SortOrder = Enum.SortOrder.LayoutOrder,
	FillDirectionMaxCells = 2,
}, scroll)

make("UIPadding", {
	PaddingTop = UDim.new(0, 4),
	PaddingBottom = UDim.new(0, 10),
	PaddingLeft = UDim.new(0, 3),
	PaddingRight = UDim.new(0, 6),
}, scroll)

-- Demo Cards (Pure Visual Layout)
local cardsData = {
	{ title = "Авто-трекинг цели", desc = "Демо-модуль наведения", glyph = "◎", active = true },
	{ title = "Векторная математика", desc = "Демо-блок расчётов", glyph = "◈", active = false },
	{ title = "Чтение памяти", desc = "Демо-индикатор данных", glyph = "▣", active = false },
	{ title = "Скрипт автоматизации", desc = "Демо-цикл действий", glyph = "⚡", active = true },
	{ title = "Интерфейсный узел", desc = "Демо-элемент меню", glyph = "❖", active = false },
	{ title = "Профиль темы", desc = "Демо-пресет стиля", glyph = "✦", active = false },
}

for idx, item in ipairs(cardsData) do
	local card = make("Frame", {
		Name = "Card_" .. tostring(idx),
		LayoutOrder = idx,
		BackgroundColor3 = Palette.Burgundy,
		BackgroundTransparency = 0.22,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 6,
	}, scroll)
	round(card, 12)
	border(card, item.active and Palette.StrokeBright or Palette.StrokeSoft, item.active and 1.2 or 1, item.active and 0.2 or 0.4)
	gradient(card, item.active and Palette.Wine or Palette.Burgundy, Palette.Obsidian, 120)

	local accent = make("Frame", {
		Name = "Accent",
		Size = UDim2.new(0, 3, 0.62, 0),
		Position = UDim2.new(0, 0, 0.19, 0),
		BackgroundColor3 = item.active and Palette.RoseGlow or Palette.StrokeSoft,
		BackgroundTransparency = item.active and 0.1 or 0.5,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, card)
	round(accent, 2)

	local iconBox = make("Frame", {
		Name = "IconBox",
		Size = UDim2.new(0, 38, 0, 38),
		Position = UDim2.new(0, 14, 0.5, -19),
		BackgroundColor3 = Palette.Obsidian,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, card)
	round(iconBox, 10)
	border(iconBox, item.active and Palette.StrokeBright or Palette.StrokeSoft, 1, 0.35)

	make("TextLabel", {
		Name = "Glyph",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = item.glyph,
		TextColor3 = item.active and Palette.RoseGlow or Palette.TextDim,
		TextSize = 16,
		Font = Enum.Font.GothamBold,
		ZIndex = 8,
	}, iconBox)

	make("TextLabel", {
		Name = "CardTitle",
		Size = UDim2.new(1, -118, 0, 20),
		Position = UDim2.new(0, 60, 0, 18),
		BackgroundTransparency = 1,
		Text = item.title,
		TextColor3 = Palette.TextMain,
		TextSize = 13,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 7,
	}, card)

	make("TextLabel", {
		Name = "CardDesc",
		Size = UDim2.new(1, -118, 0, 20),
		Position = UDim2.new(0, 60, 0, 39),
		BackgroundTransparency = 1,
		Text = item.desc,
		TextColor3 = Palette.TextDim,
		TextSize = 11,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 7,
	}, card)

	-- Static Visual ON/OFF Switch
	local track = make("Frame", {
		Name = "Switch",
		Size = UDim2.new(0, 44, 0, 24),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		BackgroundColor3 = item.active and Palette.Crimson or Palette.SwitchTrack,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, card)
	round(track, 12)
	border(track, item.active and Palette.RoseGlow or Palette.StrokeSoft, 1, 0.25)

	local knob = make("Frame", {
		Name = "Knob",
		Size = UDim2.new(0, 18, 0, 18),
		AnchorPoint = Vector2.new(0, 0.5),
		Position = item.active and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
		BackgroundColor3 = Palette.SwitchKnob,
		BorderSizePixel = 0,
		ZIndex = 8,
	}, track)
	round(knob, 9)
end
