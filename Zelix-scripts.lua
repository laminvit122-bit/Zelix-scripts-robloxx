-- ZELIX SCRIPTS | Dusty Rose & Plum Visual Shell (Luau)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local existingGui = playerGui:FindFirstChild("ZelixScriptsRosy")
if existingGui then
	existingGui:Destroy()
end

-- Colors inspired by the dusty plum/rose interface reference
local Palette = {
	Backdrop = Color3.fromRGB(22, 14, 18),
	WindowBg = Color3.fromRGB(34, 21, 27),
	PanelBg = Color3.fromRGB(46, 28, 36),
	CardBg = Color3.fromRGB(78, 46, 58),
	CardHighlight = Color3.fromRGB(98, 56, 70),
	RoseAccent = Color3.fromRGB(238, 128, 152),
	RoseSoft = Color3.fromRGB(196, 96, 118),
	PlumBorder = Color3.fromRGB(118, 68, 84),
	PlumBorderBright = Color3.fromRGB(226, 118, 142),
	TextBright = Color3.fromRGB(248, 238, 241),
	TextMuted = Color3.fromRGB(205, 174, 182),
	TextFaint = Color3.fromRGB(156, 124, 134),
}

local function make(className, props, parent)
	local inst = Instance.new(className)
	for k, v in pairs(props or {}) do
		inst[k] = v
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function corner(parent, px)
	return make("UICorner", { CornerRadius = UDim.new(0, px) }, parent)
end

local function stroke(parent, color, thickness, transparency)
	return make("UIStroke", {
		Color = color or Palette.PlumBorder,
		Thickness = thickness or 1,
		Transparency = transparency or 0.25,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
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

-- ScreenGui
local screenGui = make("ScreenGui", {
	Name = "ZelixScriptsRosy",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
}, playerGui)

-- Main Window
local window = make("Frame", {
	Name = "MainWindow",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 710, 0, 445),
	BackgroundColor3 = Palette.WindowBg,
	BackgroundTransparency = 0.08,
	BorderSizePixel = 0,
	ClipsDescendants = true,
}, screenGui)

corner(window, 16)
stroke(window, Palette.PlumBorder, 1.3, 0.2)
gradient(window, Palette.PanelBg, Palette.Backdrop, 135)

-- Responsive Scale for Mobile & PC
local uiScale = make("UIScale", { Scale = 0.85 }, window)
local function updateScale()
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local sx = (vp.X * 0.92) / 710
	local sy = (vp.Y * 0.86) / 445
	uiScale.Scale = math.clamp(math.min(sx, sy, 1.15), 0.5, 1.15)
end
updateScale()
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

-- Header Bar
local header = make("Frame", {
	Name = "Header",
	Size = UDim2.new(1, 0, 0, 56),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = Palette.PanelBg,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	ZIndex = 5,
}, window)
corner(header, 16)
gradient(header, Palette.CardBg, Palette.WindowBg, 0)

make("Frame", {
	Name = "HeaderDivider",
	Size = UDim2.new(1, -28, 0, 1),
	Position = UDim2.new(0, 14, 1, -1),
	BackgroundColor3 = Palette.PlumBorder,
	BackgroundTransparency = 0.45,
	BorderSizePixel = 0,
	ZIndex = 6,
}, header)

-- Brand Icon
local brandBox = make("Frame", {
	Name = "BrandBox",
	Size = UDim2.new(0, 34, 0, 34),
	Position = UDim2.new(0, 16, 0.5, -17),
	BackgroundColor3 = Palette.CardBg,
	BorderSizePixel = 0,
	ZIndex = 7,
}, header)
corner(brandBox, 10)
stroke(brandBox, Palette.PlumBorderBright, 1.2, 0.2)
gradient(brandBox, Palette.CardHighlight, Palette.PanelBg, 135)

make("TextLabel", {
	Name = "BrandGlyph",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "Z",
	TextColor3 = Palette.RoseAccent,
	TextSize = 19,
	Font = Enum.Font.GothamBlack,
	ZIndex = 8,
}, brandBox)

-- Title & Subtitle
make("TextLabel", {
	Name = "Title",
	Size = UDim2.new(0, 260, 0, 22),
	Position = UDim2.new(0, 60, 0, 9),
	BackgroundTransparency = 1,
	Text = "ZELIX SCRIPTS",
	TextColor3 = Palette.TextBright,
	TextSize = 17,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 7,
}, header)

make("TextLabel", {
	Name = "Subtitle",
	Size = UDim2.new(0, 260, 0, 16),
	Position = UDim2.new(0, 61, 0, 30),
	BackgroundTransparency = 1,
	Text = "GAME SCRIPTS HUB",
	TextColor3 = Palette.TextMuted,
	TextSize = 10,
	Font = Enum.Font.GothamMedium,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 7,
}, header)

-- Minimize (-) & Close (×) Buttons
local controls = make("Frame", {
	Name = "Controls",
	Size = UDim2.new(0, 74, 0, 32),
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -16, 0.5, 0),
	BackgroundTransparency = 1,
	ZIndex = 7,
}, header)

local minimizeBtn = make("TextButton", {
	Name = "MinimizeBtn",
	Size = UDim2.new(0, 32, 0, 32),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = Palette.CardBg,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	Text = "-",
	TextColor3 = Palette.TextBright,
	TextSize = 18,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	ZIndex = 8,
}, controls)
corner(minimizeBtn, 9)
local minStroke = stroke(minimizeBtn, Palette.PlumBorder, 1, 0.3)

local closeBtn = make("TextButton", {
	Name = "CloseBtn",
	Size = UDim2.new(0, 32, 0, 32),
	Position = UDim2.new(0, 40, 0, 0),
	BackgroundColor3 = Palette.CardBg,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	Text = "×",
	TextColor3 = Palette.RoseAccent,
	TextSize = 18,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	ZIndex = 8,
}, controls)
corner(closeBtn, 9)
local closeStroke = stroke(closeBtn, Palette.PlumBorderBright, 1, 0.25)

local fastTween = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local smoothTween = TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

minimizeBtn.MouseEnter:Connect(function()
	TweenService:Create(minimizeBtn, fastTween, { BackgroundColor3 = Palette.CardHighlight }):Play()
	TweenService:Create(minStroke, fastTween, { Color = Palette.PlumBorderBright, Transparency = 0.1 }):Play()
end)
minimizeBtn.MouseLeave:Connect(function()
	TweenService:Create(minimizeBtn, fastTween, { BackgroundColor3 = Palette.CardBg }):Play()
	TweenService:Create(minStroke, fastTween, { Color = Palette.PlumBorder, Transparency = 0.3 }):Play()
end)

closeBtn.MouseEnter:Connect(function()
	TweenService:Create(closeBtn, fastTween, { BackgroundColor3 = Palette.RoseSoft }):Play()
	TweenService:Create(closeBtn, fastTween, { TextColor3 = Palette.TextBright }):Play()
	TweenService:Create(closeStroke, fastTween, { Transparency = 0.05 }):Play()
end)
closeBtn.MouseLeave:Connect(function()
	TweenService:Create(closeBtn, fastTween, { BackgroundColor3 = Palette.CardBg }):Play()
	TweenService:Create(closeBtn, fastTween, { TextColor3 = Palette.RoseAccent }):Play()
	TweenService:Create(closeStroke, fastTween, { Transparency = 0.25 }):Play()
end)

-- Body Area
local body = make("Frame", {
	Name = "Body",
	Size = UDim2.new(1, 0, 1, -56),
	Position = UDim2.new(0, 0, 0, 56),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	ZIndex = 3,
}, window)

-- Sidebar (Single Section: SCRIPTS)
local sidebar = make("Frame", {
	Name = "Sidebar",
	Size = UDim2.new(0, 184, 1, -20),
	Position = UDim2.new(0, 12, 0, 10),
	BackgroundColor3 = Palette.PanelBg,
	BackgroundTransparency = 0.38,
	BorderSizePixel = 0,
	ZIndex = 4,
}, body)
corner(sidebar, 14)
stroke(sidebar, Palette.PlumBorder, 1, 0.35)
gradient(sidebar, Palette.PanelBg, Palette.Backdrop, 180)

make("TextLabel", {
	Name = "NavLabel",
	Size = UDim2.new(1, -24, 0, 20),
	Position = UDim2.new(0, 14, 0, 12),
	BackgroundTransparency = 1,
	Text = "РАЗДЕЛ",
	TextColor3 = Palette.TextFaint,
	TextSize = 10,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 5,
}, sidebar)

local activeTab = make("Frame", {
	Name = "ScriptsTab",
	Size = UDim2.new(1, -18, 0, 44),
	Position = UDim2.new(0, 9, 0, 38),
	BackgroundColor3 = Palette.CardBg,
	BackgroundTransparency = 0.18,
	BorderSizePixel = 0,
	ZIndex = 5,
}, sidebar)
corner(activeTab, 11)
stroke(activeTab, Palette.PlumBorderBright, 1.2, 0.2)
gradient(activeTab, Palette.CardHighlight, Palette.PanelBg, 0)

local pill = make("Frame", {
	Name = "ActivePill",
	Size = UDim2.new(0, 4, 0, 24),
	Position = UDim2.new(0, 7, 0.5, -12),
	BackgroundColor3 = Palette.RoseAccent,
	BorderSizePixel = 0,
	ZIndex = 6,
}, activeTab)
corner(pill, 2)

local tabIcon = make("Frame", {
	Name = "TabIcon",
	Size = UDim2.new(0, 26, 0, 26),
	Position = UDim2.new(0, 18, 0.5, -13),
	BackgroundColor3 = Palette.WindowBg,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	ZIndex = 6,
}, activeTab)
corner(tabIcon, 8)
stroke(tabIcon, Palette.PlumBorderBright, 1, 0.25)

make("TextLabel", {
	Name = "TabSymbol",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "</>",
	TextColor3 = Palette.RoseAccent,
	TextSize = 11,
	Font = Enum.Font.GothamBold,
	ZIndex = 7,
}, tabIcon)

make("TextLabel", {
	Name = "TabText",
	Size = UDim2.new(1, -54, 1, 0),
	Position = UDim2.new(0, 50, 0, 0),
	BackgroundTransparency = 1,
	Text = "SCRIPTS",
	TextColor3 = Palette.TextBright,
	TextSize = 13,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, activeTab)

-- Main Content Panel
local contentPanel = make("Frame", {
	Name = "ContentPanel",
	Size = UDim2.new(1, -216, 1, -20),
	Position = UDim2.new(0, 204, 0, 10),
	BackgroundColor3 = Palette.PanelBg,
	BackgroundTransparency = 0.42,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	ZIndex = 4,
}, body)
corner(contentPanel, 14)
stroke(contentPanel, Palette.PlumBorder, 1, 0.35)
gradient(contentPanel, Palette.PanelBg, Palette.Backdrop, 160)

-- Section Header
local secHeader = make("Frame", {
	Name = "SectionHeader",
	Size = UDim2.new(1, -28, 0, 42),
	Position = UDim2.new(0, 14, 0, 10),
	BackgroundTransparency = 1,
	ZIndex = 5,
}, contentPanel)

make("TextLabel", {
	Name = "SectionTitle",
	Size = UDim2.new(0.7, 0, 0, 22),
	Position = UDim2.new(0, 0, 0, 2),
	BackgroundTransparency = 1,
	Text = "SCRIPTS",
	TextColor3 = Palette.TextBright,
	TextSize = 17,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, secHeader)

make("TextLabel", {
	Name = "SectionSub",
	Size = UDim2.new(0.7, 0, 0, 16),
	Position = UDim2.new(0, 0, 0, 24),
	BackgroundTransparency = 1,
	Text = "Список поддерживаемых игр",
	TextColor3 = Palette.TextMuted,
	TextSize = 11,
	Font = Enum.Font.Gotham,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 6,
}, secHeader)

local counterPill = make("Frame", {
	Name = "CounterPill",
	Size = UDim2.new(0, 76, 0, 24),
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, 0, 0.5, 0),
	BackgroundColor3 = Palette.CardBg,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	ZIndex = 6,
}, secHeader)
corner(counterPill, 12)
stroke(counterPill, Palette.PlumBorderBright, 1, 0.25)

make("TextLabel", {
	Name = "CounterText",
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "4 ИГРЫ",
	TextColor3 = Palette.RoseAccent,
	TextSize = 10,
	Font = Enum.Font.GothamBold,
	ZIndex = 7,
}, counterPill)

-- Scrollable Grid for the 4 Games
local gridScroll = make("ScrollingFrame", {
	Name = "GamesGrid",
	Size = UDim2.new(1, -22, 1, -60),
	Position = UDim2.new(0, 11, 0, 54),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = Palette.RoseSoft,
	ScrollBarImageTransparency = 0.25,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ZIndex = 5,
}, contentPanel)

make("UIGridLayout", {
	CellSize = UDim2.new(0.5, -7, 0, 106),
	CellPadding = UDim2.new(0, 14, 0, 14),
	SortOrder = Enum.SortOrder.LayoutOrder,
	FillDirectionMaxCells = 2,
}, gridScroll)

make("UIPadding", {
	PaddingTop = UDim.new(0, 6),
	PaddingBottom = UDim.new(0, 10),
	PaddingLeft = UDim.new(0, 3),
	PaddingRight = UDim.new(0, 6),
}, gridScroll)

-- Exact 4 Games Requested (No switches, clean glyphs)
local games = {
	{
		num = "01",
		title = "99" .. " " .. "Nights in the Forest",
		sub = "Скрипт в разработке",
		glyph = "01",
		tag = "SLOT 1",
		highlight = true,
	},
	{
		num = "02",
		title = "violence district",
		sub = "Скрипт в разработке",
		glyph = "02",
		tag = "SLOT 2",
		highlight = false,
	},
	{
		num = "03",
		title = "murder mystery 2",
		sub = "Скрипт в разработке",
		glyph = "03",
		tag = "SLOT 3",
		highlight = false,
	},
	{
		num = "04",
		title = "Build A Boat For Treasure",
		sub = "Скрипт в разработке",
		glyph = "04",
		tag = "SLOT 4",
		highlight = true,
	},
}

for i, gameItem in ipairs(games) do
	local card = make("Frame", {
		Name = "GameCard_" .. gameItem.num,
		LayoutOrder = i,
		BackgroundColor3 = Palette.CardBg,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 6,
	}, gridScroll)
	corner(card, 13)
	stroke(
		card,
		gameItem.highlight and Palette.PlumBorderBright or Palette.PlumBorder,
		gameItem.highlight and 1.25 or 1,
		gameItem.highlight and 0.2 to 0.35
	)
	gradient(card, gameItem.highlight and Palette.CardHighlight or Palette.CardBg, Palette.PanelBg, 130)

	-- Left Accent Bar
	local leftBar = make("Frame", {
		Name = "AccentBar",
		Size = UDim2.new(0, 4, 0.64, 0),
		Position = UDim2.new(0, 0, 0.18, 0),
		BackgroundColor3 = gameItem.highlight and Palette.RoseAccent or Palette.PlumBorder,
		BackgroundTransparency = gameItem.highlight and 0.1 or 0.4,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, card)
	corner(leftBar, 2)

	-- Number/Icon Badge
	local iconFrame = make("Frame", {
		Name = "IconFrame",
		Size = UDim2.new(0, 42, 0, 42),
		Position = UDim2.new(0, 15, 0.5, -21),
		BackgroundColor3 = Palette.WindowBg,
		BackgroundTransparency = 0.22,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, card)
	corner(iconFrame, 11)
	stroke(iconFrame, gameItem.highlight and Palette.PlumBorderBright or Palette.PlumBorder, 1, 0.3)

	make("TextLabel", {
		Name = "IconGlyph",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = gameItem.glyph,
		TextColor3 = gameItem.highlight and Palette.RoseAccent or Palette.TextMuted,
		TextSize = 15,
		Font = Enum.Font.GothamBold,
		ZIndex = 8,
	}, iconFrame)

	-- Slot Pill (Right side, without switch)
	local slotPill = make("Frame", {
		Name = "SlotPill",
		Size = UDim2.new(0, 56, 0, 22),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		BackgroundColor3 = gameItem.highlight and Palette.CardHighlight or Palette.WindowBg,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ZIndex = 7,
	}, card)
	corner(slotPill, 8)
	stroke(slotPill, gameItem.highlight and Palette.PlumBorderBright or Palette.PlumBorder, 1, 0.3)

	make("TextLabel", {
		Name = "SlotLabel",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = gameItem.tag,
		TextColor3 = gameItem.highlight and Palette.RoseAccent or Palette.TextFaint,
		TextSize = 9,
		Font = Enum.Font.GothamBold,
		ZIndex = 8,
	}, slotPill)

	-- Game Title
	make("TextLabel", {
		Name = "GameTitle",
		Size = UDim2.new(1, -138, 0, 38),
		Position = UDim2.new(0, 66, 0, 15),
		BackgroundTransparency = 1,
		Text = gameItem.title,
		TextColor3 = Palette.TextBright,
		TextSize = 13,
		Font = Enum.Font.GothamBold,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		ZIndex = 7,
	}, card)

	-- Subtitle
	make("TextLabel", {
		Name = "GameSub",
		Size = UDim2.new(1, -138, 0, 18),
		Position = UDim2.new(0, 66, 0, 58),
		BackgroundTransparency = 1,
		Text = gameItem.sub,
		TextColor3 = Palette.TextMuted,
		TextSize = 11,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 7,
	}, card)
end

-- Dragging (Mouse & Touch) via Header
local dragging = false
local dragStart = nil
local startPos = nil

header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = window.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not dragging then
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		local delta = input.Position - dragStart
		local s = uiScale.Scale > 0 and uiScale.Scale or 1
		window.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + (delta.X / s),
			startPos.Y.Scale,
			startPos.Y.Offset + (delta.Y / s)
		)
	end
end)

-- Minimize (-) & Close (×) Functionality
local minimized = false
local expandedSize = UDim2.new(0, 710, 0, 445)
local collapsedSize = UDim2.new(0, 710, 0, 56)

minimizeBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	if minimized then
		minimizeBtn.Text = "+"
		TweenService:Create(window, smoothTween, { Size = collapsedSize }):Play()
	else
		minimizeBtn.Text = "-"
		TweenService:Create(window, smoothTween, { Size = expandedSize }):Play()
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	local fade = TweenService:Create(window, fastTween, {
		Size = UDim2.new(0, window.Size.X.Offset * 0.92, 0, window.Size.Y.Offset * 0.92),
		BackgroundTransparency = 1,
	})
	fade:Play()
	fade.Completed:Connect(function()
		if screenGui and screenGui.Parent then
			screenGui:Destroy()
		end
	end)
end)
