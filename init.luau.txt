local Theme = {
	Colors = table.freeze({
		Background = Color3.fromRGB(20, 23, 29),
		Sidebar = Color3.fromRGB(25, 29, 37),
		TabHover = Color3.fromRGB(34, 40, 52),
		TabSelected = Color3.fromRGB(38, 55, 84),
		Group = Color3.fromRGB(32, 37, 46),
		Control = Color3.fromRGB(42, 48, 59),
		Hover = Color3.fromRGB(52, 61, 75),
		Popover = Color3.fromRGB(37, 43, 53),
		Accent = Color3.fromRGB(117, 167, 255),
		Text = Color3.fromRGB(243, 245, 250),
		TextSecondary = Color3.fromRGB(171, 181, 197),
		TextMuted = Color3.fromRGB(146, 159, 179),
		Border = Color3.fromRGB(52, 60, 73),
		Stroke = Color3.fromRGB(61, 70, 85),
		WindowBorder = Color3.fromRGB(69, 78, 93),
		GroupBorder = Color3.fromRGB(45, 53, 66),
		Dropdown = Color3.fromRGB(40, 47, 59),
		DropdownBorder = Color3.fromRGB(68, 78, 94),
		DropdownText = Color3.fromRGB(226, 232, 242),
		SliderTrack = Color3.fromRGB(69, 79, 97),
		ToggleOff = Color3.fromRGB(57, 67, 83),
		ToggleOn = Color3.fromRGB(54, 113, 229),
		ToggleKnobOff = Color3.fromRGB(165, 176, 195),
		ToggleKnobOn = Color3.fromRGB(255, 255, 255),
		Success = Color3.fromRGB(123, 214, 178),
		Danger = Color3.fromRGB(245, 139, 154),
		HeaderAction = Color3.fromRGB(37, 43, 53),
		HeaderActionHover = Color3.fromRGB(52, 61, 75),
		HeaderActionBorder = Color3.fromRGB(52, 60, 73),
		DestroyActionHover = Color3.fromRGB(69, 41, 50),
		CheckerDark = Color3.fromRGB(52, 60, 73),
		CheckerLight = Color3.fromRGB(101, 113, 134),
		OnAccent = Color3.fromRGB(20, 23, 29),
		OverviewStart = Color3.fromRGB(38, 55, 82),
		OverviewEnd = Color3.fromRGB(32, 37, 46),
	}),
	Transparency = table.freeze({
		Control = 0,
		Dropdown = 0,
		Container = 1,
		Selected = 0.88,
	}),
	Radius = table.freeze({ Window = 16, Group = 12, Control = 8, Dropdown = 8, Option = 8 }),
	Sizes = table.freeze({
		BaseWidth = 1000,
		BaseHeight = 720,
		UIScale = 0.68,
		FontScale = 1.8,
		SidebarWidth = 260,
		HeaderHeight = 72,
		HeaderActionSize = 30,
		HeaderActionGap = 6,
		ContentPaddingX = 18,
		ContentPaddingTop = 16,
		ContentPaddingBottom = 24,
		ColumnGap = 14,
		GroupGap = 14,
		GroupHeaderHeight = 42,
		GroupPaddingX = 18,
		GroupPaddingTop = 8,
		GroupPaddingBottom = 10,
		ControlGap = 6,
		ControlPaddingX = 10,
		LabelHeight = 24,
		LabelGap = 8,
		ButtonHeight = 38,
		ColorRowHeight = 36,
		TabHeight = 46,
		ToggleRowHeight = 44,
		ToggleWidth = 42,
		ToggleHeight = 23,
		ToggleKnobSize = 15,
		ToggleOptionsHeight = 400,
		ColorButtonWidth = 29,
		ColorButtonHeight = 22,
		ColorToggleGap = 10,
		SliderTrackHeight = 8,
		SliderHitHeight = 30,
		SliderFieldGap = 4,
		SliderValueWidth = 64,
		SliderValueHeight = 26,
		SliderValueGap = 10,
		InlineFieldWidth = 0.48,
		SliderDragPointSize = 14,
		DropdownHeight = 34,
		DropdownVisibleOptions = 5,
		DropdownScrollBar = 2,
		InputHeight = 34,
		LauncherSize = 42,
		PopoverGap = 6,
		ViewportMargin = 10,
	}),
	Mobile = table.freeze({
		Breakpoint = 768,
		SidebarWidth = 140,
		HeaderHeight = 60,
		ContentPaddingX = 13,
		ContentPaddingTop = 15,
		ContentPaddingBottom = 24,
		ColumnGap = 16,
		GroupGap = 16,
		GroupHeaderHeight = 43,
		GroupPaddingX = 16,
		GroupPaddingTop = 12,
		GroupPaddingBottom = 12,
		ControlGap = 12,
		ButtonHeight = 36,
		ToggleRowHeight = 40,
		ColorRowHeight = 40,
		SliderHitHeight = 32,
		SliderFieldGap = 4,
		SliderValueWidth = 64,
		SliderValueHeight = 26,
		SliderValueGap = 10,
		TabHeight = 42,
		ToggleWidth = 32,
		ToggleHeight = 18,
		ToggleKnobSize = 12,
		DropdownHeight = 36,
		InputHeight = 36,
		WindowMarginX = 12,
		WindowReservedHeight = 104,
		MaxLogicalHeight = 740,
	}),
	Motion = table.freeze({
		Hover = 0.14,
		Release = 0.18,
		Fast = 0.12,
		Enter = 0.16,
		Exit = 0.14,
		Window = 0.2,
		ToastEnter = 0.28,
		ToastExit = 0.22,
		ToastCollapse = 0.16,
		SliderFollow = 0.085,
		EasingStyle = Enum.EasingStyle.Quad,
		EasingDirection = Enum.EasingDirection.Out,
	}),
	Layers = table.freeze({ Window = 10, Settings = 40, Options = 40, Popover = 50, Modal = 70, Toast = 90 }),
}
table.freeze(Theme)
local windows = setmetatable({}, { __mode = "k" })
local DefaultTheme = "Dark"
local LunarLogo = "rbxassetid://127329347910657"
local Palettes: { [string]: { [string]: Color3 } } = {
	Dark = Theme.Colors,
	Light = table.freeze({
		Background = Color3.fromRGB(244, 246, 249),
		Sidebar = Color3.fromRGB(250, 251, 253),
		TabHover = Color3.fromRGB(238, 241, 246),
		TabSelected = Color3.fromRGB(228, 237, 255),
		Group = Color3.fromRGB(255, 255, 255),
		Control = Color3.fromRGB(238, 241, 246),
		Hover = Color3.fromRGB(228, 233, 242),
		Popover = Color3.fromRGB(255, 255, 255),
		Accent = Color3.fromRGB(36, 95, 209),
		Text = Color3.fromRGB(25, 33, 48),
		TextSecondary = Color3.fromRGB(85, 97, 117),
		TextMuted = Color3.fromRGB(100, 112, 135),
		Border = Color3.fromRGB(220, 226, 235),
		Stroke = Color3.fromRGB(203, 212, 225),
		WindowBorder = Color3.fromRGB(198, 207, 222),
		GroupBorder = Color3.fromRGB(220, 226, 235),
		Dropdown = Color3.fromRGB(238, 241, 246),
		DropdownBorder = Color3.fromRGB(198, 207, 222),
		DropdownText = Color3.fromRGB(39, 52, 73),
		SliderTrack = Color3.fromRGB(189, 200, 218),
		ToggleOff = Color3.fromRGB(188, 199, 217),
		ToggleOn = Color3.fromRGB(40, 100, 217),
		ToggleKnobOff = Color3.fromRGB(86, 100, 123),
		ToggleKnobOn = Color3.fromRGB(255, 255, 255),
		Success = Color3.fromRGB(22, 118, 79),
		Danger = Color3.fromRGB(183, 40, 66),
		HeaderAction = Color3.fromRGB(238, 241, 246),
		HeaderActionHover = Color3.fromRGB(228, 233, 242),
		HeaderActionBorder = Color3.fromRGB(220, 226, 235),
		DestroyActionHover = Color3.fromRGB(252, 228, 233),
		CheckerDark = Color3.fromRGB(199, 208, 222),
		CheckerLight = Color3.fromRGB(236, 240, 246),
		OnAccent = Color3.fromRGB(255, 255, 255),
		OverviewStart = Color3.fromRGB(224, 236, 255),
		OverviewEnd = Color3.fromRGB(246, 249, 255),
	}),
}
local SurfaceTransparency = {
	Dark = { Window = 0.13, Sidebar = 0.3, Navigation = 0.2, Group = 0.21 },
	Light = { Window = 0.09, Sidebar = 0.28, Navigation = 0.13, Group = 0.14 },
}
local function buildPalette(base, overrides)
	assert(type(overrides) == "table", "Theme overrides must be a table")
	local palette = table.clone(base)
	for key, color in overrides do
		assert(base[key] ~= nil and typeof(color) == "Color3", "Invalid theme color: " .. tostring(key))
		palette[key] = color
	end
	return table.freeze(palette)
end

Palettes.Cobalt = buildPalette(Palettes.Dark, {
	Accent = Color3.fromRGB(100, 164, 255),
	Background = Color3.fromRGB(18, 27, 44),
	Sidebar = Color3.fromRGB(22, 34, 55),
	Group = Color3.fromRGB(29, 44, 70),
})
Palettes.Ember = buildPalette(Palettes.Dark, {
	Accent = Color3.fromRGB(255, 156, 102),
	Background = Color3.fromRGB(37, 24, 25),
	Sidebar = Color3.fromRGB(48, 30, 30),
	Group = Color3.fromRGB(56, 37, 35),
})

local function findTheme(palettes, name)
	if type(name) ~= "string" then
		return nil
	end
	local key = string.lower(name)
	for registered in palettes do
		if string.lower(registered) == key then
			return registered
		end
	end
	return nil
end

local function addTheme(palettes, surfaces, name, overrides, base)
	assert(type(name) == "string" and name:match("%S") and #name <= 64, "Invalid theme name")
	assert(not findTheme(palettes, name), "Theme already exists: " .. name)
	local baseName = findTheme(palettes, base)
	assert(baseName, "Unknown base theme: " .. tostring(base))
	local count = 0
	for _ in palettes do
		count += 1
	end
	assert(count < 100, "Lunar supports up to 100 themes per window")
	palettes[name] = buildPalette(palettes[baseName], overrides)
	surfaces[name] = surfaces[baseName] or surfaces.Dark
end

local ColorProperties =
	{ BackgroundColor3 = true, ImageColor3 = true, TextColor3 = true, PlaceholderColor3 = true, ScrollBarImageColor3 = true, Color = true }
local function colorsFor(instance: Instance): { [string]: Color3 }
	local current: Instance? = instance
	while current do
		local owner = windows[current]
		if owner then
			return owner._palettes[owner.ThemeName]
		end
		current = current.Parent
	end
	return Palettes[DefaultTheme]
end
local function paint(instance: any, property: string, value: Color3 | string)
	if type(value) == "string" then
		instance:SetAttribute("Theme_" .. property, value)
		instance[property] = colorsFor(instance)[value]
	else
		instance:SetAttribute("Theme_" .. property, nil)
		instance[property] = value
	end
end
local function resolveGoals(instance: Instance, goals: { [string]: any }): { [string]: any }
	local resolved = table.clone(goals)
	for key, value in goals do
		if ColorProperties[key] then
			instance:SetAttribute("Theme_" .. key, if type(value) == "string" then value else nil)
			resolved[key] = if type(value) == "string" then colorsFor(instance)[value] else value
		end
	end
	return resolved
end
local bindCreatedText: any
local function create(className: string, properties: { [string]: any }?, children: { Instance }?): any
	local instance: any = Instance.new(className)
	local ok, message = pcall(function()
		if className == "TextLabel" or className == "TextButton" or className == "TextBox" then
			instance.Font = Enum.Font.GothamMedium
		end
		if properties then
			for key, value in properties do
				if key ~= "Parent" then
					if not ColorProperties[key] then
						instance[key] = value
					end
				end
			end
		end
		if children then
			for _, child in children do
				child.Parent = instance
			end
		end
		if properties and properties.Parent then
			instance.Parent = properties.Parent
		end
		if properties then
			for key, value in properties do
				if ColorProperties[key] then
					paint(instance, key, value)
				end
			end
		end
	end)
	if not ok then
		instance:Destroy()
		error(tostring(message), 2)
	end
	if bindCreatedText then
		bindCreatedText(instance, className)
	end
	return instance
end
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local Library: any = {}
Library.__index = Library
local function mouseInside(surface, point)
	if not surface or not surface.Visible then
		return false
	end
	local origin, size = surface.AbsolutePosition, surface.AbsoluteSize
	return point.X >= origin.X and point.Y >= origin.Y and point.X < origin.X + size.X and point.Y < origin.Y + size.Y
end
function Library:_BindCameraDrag()
	self:_Connect(UserInputService.InputBegan, function(input, processed)
		if not self._mouseState or input.UserInputType ~= Enum.UserInputType.MouseButton2 then
			return
		end
		local point = input.Position
		self._cameraDrag = not processed
			and not self._popup
			and not mouseInside(self.WindowHost, point)
			and not mouseInside(self.SettingsPanel, point)
			and not mouseInside(self._toggleOptions and self._toggleOptions.OptionsPanel, point)
			and not mouseInside(self._openDropdown and self._openDropdown.Host, point)
	end)
	local function finish()
		if not self._cameraDrag then
			return
		end
		self._cameraDrag = nil
		self:_UpdateMouse()
	end
	self:_Connect(UserInputService.InputEnded, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			finish()
		end
	end)
	self:_Connect(UserInputService.WindowFocusReleased, finish)
end
function Library:_ReleaseMouse(hiding: boolean?)
	if self._mouseBinding then
		RunService:UnbindFromRenderStep(self._mouseBinding)
	end
	local saved = self._mouseState
	self._mouseBinding, self._mouseState, self._cameraDrag = nil, nil, nil
	if not saved then
		return
	end
	-- A free cursor still needs an icon after the menu disappears.
	if hiding and UserInputService.MouseBehavior == Enum.MouseBehavior.Default then
		UserInputService.MouseIconEnabled = true
	elseif UserInputService.MouseIconEnabled then
		UserInputService.MouseIconEnabled = saved.IconEnabled
	end
end
function Library:_UpdateMouse()
	if
		self._destroyed
		or self._destroying
		or not self._visible
		or not self.Gui
		or not self.Gui.Parent
		or self.Gui.Enabled == false
		or not UserInputService.MouseEnabled
	then
		self:_ReleaseMouse(false)
		return
	end
	if not self._mouseState then
		self._mouseState = { IconEnabled = UserInputService.MouseIconEnabled }
		self._mouseBinding = "LunarUI_Mouse_" .. tostring(self)
		RunService:BindToRenderStep(self._mouseBinding, Enum.RenderPriority.Last.Value + 1, function()
			self:_UpdateMouse()
		end)
	end
	if self._cameraDrag then
		return
	end
	UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	UserInputService.MouseIconEnabled = true
end
local function window(instance: Instance): any
	local current: Instance? = instance
	while current do
		if windows[current] then
			return windows[current]
		end
		current = current.Parent
	end
	return nil
end
local localeNames = table.freeze({
	en = "English",
	es = "Español",
	zh = "简体中文",
})

local function localeId(locale: any): string?
	if locale == "English" then
		return "en"
	elseif locale == "简体中文" then
		return "zh"
	elseif type(locale) == "string" then
		local id = locale:lower():gsub("_", "-")
		if id:match("^%a%a%a?$") or id:match("^%a%a%a?%-%w[%w%-]*$") then
			return id
		end
	end
	return nil
end

local function baseLocale(id: string): string
	return id:match("^%a+") or id
end

function Library:_ResolveLocale(locale: any): string?
	local id = localeId(locale)
	if id then
		local base = baseLocale(id)
		if self.LocaleOptions[id] then
			return id
		elseif self.LocaleOptions[base] then
			return base
		end
	end
	return nil
end

function Library:_Translate(source: string, chinese: string?): string
	local locale = self.Language
	local base = baseLocale(locale)
	if self.Translator then
		local value = self.Translator(source, locale)
		if type(value) == "string" and value ~= "" then
			return value
		end
	end
	local catalog = self.Translations[locale]
	local value = if catalog then catalog[source] else nil
	if value == nil and base ~= locale and self.Translations[base] then
		value = self.Translations[base][source]
	end
	return value or (if base == "zh" then chinese or source else source)
end

local function localeOptions(window)
	local options = {}
	for id in window.LocaleOptions do
		table.insert(options, id)
	end
	table.sort(options)
	return options
end

function Library:RegisterTranslations(translations)
	assert(type(translations) == "table", "translations must be a table")
	local catalogs = table.clone(self.Translations)
	local options = table.clone(self.LocaleOptions)
	for locale, entries in translations do
		local id = localeId(locale)
		assert(id and type(entries) == "table", "Expected locale ID and translation table")
		local catalog = table.clone(catalogs[id] or {})
		for source, value in entries do
			assert(type(source) == "string" and type(value) == "string", "Expected translation strings")
			catalog[source] = if value ~= "" then value else nil
		end
		catalogs[id] = catalog
		options[id] = true
	end
	local count = 0
	for _ in options do
		count += 1
	end
	assert(count <= 100, "Lunar supports up to 100 locales per window")
	self.Translations, self.LocaleOptions = catalogs, options
	for _, dropdown in pairs({ self.LanguageDropdown, self.AccountLanguageDropdown }) do
		dropdown:Refresh(localeOptions(self), self.Language)
	end
	if self.Gui and not self._destroyed then
		self:SetLocale(self.Language)
	end
end
function Library:_BindLocale(instance: any, property: string, source: any)
	self._localeBindings = self._localeBindings or setmetatable({}, { __mode = "k" })
	local properties = self._localeBindings[instance]
	if not properties then
		properties = {}
		self._localeBindings[instance] = properties
	end
	local binding = properties[property]
	if binding then
		binding.Source = source
	else
		binding = { Source = source }
		properties[property] = binding
		if instance:GetAttribute("LocaleExcluded") ~= true then
			binding.Connection = instance:GetPropertyChangedSignal(property):Connect(function()
				if
					binding.Updating
					or self._destroyed
					or type(binding.Source) == "function"
					or instance[property] == binding.Rendered
				then
					return
				end
				binding.Source = instance[property]
				binding.Updating = true
				binding.Rendered = self:_Translate(binding.Source)
				instance[property] = binding.Rendered
				binding.Updating = false
			end)
			binding.Destroying = instance.Destroying:Connect(function()
				binding.Connection:Disconnect()
				binding.Destroying:Disconnect()
				properties[property] = nil
			end)
		end
	end
	binding.Updating = true
	binding.Rendered = if type(source) == "function" then source() else self:_Translate(source)
	instance[property] = binding.Rendered
	binding.Updating = false
end
function Library:_RefreshLocale()
	for instance, properties in self._localeBindings or {} do
		if instance.Parent then
			for property, binding in properties do
				binding.Updating = true
				binding.Rendered = if type(binding.Source) == "function"
					then binding.Source()
					else self:_Translate(binding.Source)
				instance[property] = binding.Rendered
				binding.Updating = false
			end
		end
	end
	if self.ActiveTab then
		self:_BindLocale(self.HeaderTitle, "Text", self.ActiveTab.Name)
		self:_BindLocale(self.HeaderSubtitle, "Text", function()
			return self:_Translate(self.Title) .. " / " .. self:_Translate(self.ActiveTab.Name)
		end)
	end
end
bindCreatedText = function(instance: any, className: string)
	local owner = window(instance)
	if not owner then
		return
	end
	if className == "TextButton" or className == "ImageButton" or className == "TextBox" then
		owner:_BindFeedback(instance)
	end
	local current = instance.Parent
	while current do
		if current:GetAttribute("LocaleExcluded") then
			return
		end
		current = current.Parent
	end
	if
		(className == "TextLabel" or className == "TextButton")
		and type(instance.Text) == "string"
		and instance.Text ~= ""
		and instance.Name ~= "Username"
		and instance.Name ~= "Expiry"
		and instance.Name ~= "SelectedText"
	then
		owner:_BindLocale(instance, "Text", instance.Text)
	elseif className == "TextBox" and type(instance.PlaceholderText) == "string" and instance.PlaceholderText ~= "" then
		owner:_BindLocale(instance, "PlaceholderText", instance.PlaceholderText)
	end
end
local function defaultLanguage(window, player: Player): string
	local ok, locale = pcall(function()
		return player.LocaleId
	end)
	if ok and type(locale) == "string" and locale ~= "" then
		local id = window:_ResolveLocale(locale)
		if id then
			return id
		end
	end
	local serviceOK, localization = pcall(function()
		return game:GetService("LocalizationService")
	end)
	if serviceOK and localization then
		for _, property in { "RobloxLocaleId", "SystemLocaleId" } do
			local readOK, value = pcall(function()
				return (localization :: any)[property]
			end)
			if readOK and type(value) == "string" and value ~= "" then
				local id = window:_ResolveLocale(value)
				if id then
					return id
				end
			end
		end
	end
	return "en"
end
local function frame(name: string, parent: Instance, size: UDim2, position: UDim2?): Frame
	return create(
		"Frame",
		{
			Name = name,
			Parent = parent,
			Size = size,
			Position = position or UDim2.new(),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}
	)
end
local function corner(parent: Instance, radius: number)
	return create("UICorner", { Parent = parent, CornerRadius = UDim.new(0, radius) })
end
local function shadowLayers(parent: Instance)
	for spread = 8, 1, -1 do
		local shadow = frame(
			"ShadowLayer",
			parent,
			UDim2.new(1, -24 + 2 * spread, 1, -24 + 2 * spread),
			UDim2.fromOffset(12 - spread, 12 - spread)
		)
		shadow.BackgroundColor3 = Color3.new(0, 0, 0)
		local falloff = 1 - spread / 9
		shadow.BackgroundTransparency = 1 - 0.08 * falloff * falloff
		corner(shadow, Theme.Radius.Window + spread)
	end
end
local function checkerboard(parent: GuiObject, columns: number, rows: number)
	paint(parent, "BackgroundColor3", "CheckerDark")
	parent.BackgroundTransparency = 0
	for y = 0, rows - 1 do
		for x = 0, columns - 1 do
			if (x + y) % 2 == 0 then
				local tile = frame(
					"Checker",
					parent,
					UDim2.fromScale(1 / columns, 1 / rows),
					UDim2.fromScale(x / columns, y / rows)
				)
				paint(tile, "BackgroundColor3", "CheckerLight")
				tile.BackgroundTransparency = 0
			end
		end
	end
end
local function stroke(parent: Instance, color: Color3 | string)
	return create("UIStroke", {
		Parent = parent,
		Color = color,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		BorderStrokePosition = Enum.BorderStrokePosition.Inner,
	})
end
local supportsReducedMotion = GuiService and pcall(function()
	return GuiService.ReducedMotionEnabled
end)
function Library:_ReducedMotion(): boolean
	return supportsReducedMotion and GuiService.ReducedMotionEnabled == true or false
end

local FeedbackSkip = {
	DismissBindings = true,
	DismissArea = true,
	DismissOptions = true,
	DismissSettings = true,
	Dimmer = true,
	ConfirmDialog = true,
	HitArea = true,
}
function Library:_BindFeedback(target)
	if FeedbackSkip[target.Name] then
		return
	end
	local hovered, focused, pressed = false, false, false
	local edge, knobScale
	local function render(instant)
		if not edge then
			if not (hovered or focused or pressed) then
				return
			end
			edge = stroke(target, "Accent")
			edge.Name = "InteractionOutline"
			edge.Transparency = 1
			local knob = target:FindFirstChild("Knob")
			if knob then
				knobScale = create("UIScale", { Name = "InteractionScale", Parent = knob, Scale = 1 })
			end
		end
		local alpha = if pressed then 0.22 elseif focused then 0.34 elseif hovered then 0.63 else 1
		local duration = if instant then 0 elseif hovered or focused then Theme.Motion.Hover else Theme.Motion.Release
		self:_Animate(edge, duration, { Transparency = alpha })
		if knobScale then
			self:_Animate(knobScale, duration, { Scale = if pressed and not self:_ReducedMotion() then 0.88 else 1 })
		end
	end
	local function clear()
		hovered, focused, pressed = false, false, false
		render(true)
	end
	local function release()
		pressed = false
		render(false)
	end
	target.MouseEnter:Connect(function()
		if target.Interactable == false then
			return
		end
		hovered = true
		render(false)
	end)
	target.MouseLeave:Connect(function()
		hovered = false
		if self._feedbackPress and self._feedbackPress.target == target then
			self._feedbackPress = nil
		end
		release()
	end)
	local gain = if target:IsA("TextBox") then target.Focused else target.SelectionGained
	local lost = if target:IsA("TextBox") then target.FocusLost else target.SelectionLost
	if gain and lost then
		gain:Connect(function()
			focused = true
			render(false)
		end)
		lost:Connect(function()
			focused = false
			release()
		end)
	end
	target.InputBegan:Connect(function(input)
		if target.Interactable == false then
			return
		end
		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end
		local previous = self._feedbackPress
		if previous then
			previous.release()
		end
		self._feedbackPress = { target = target, input = input, origin = input.Position, release = release }
		pressed = true
		render(true)
	end)
	target:GetPropertyChangedSignal("Interactable"):Connect(function()
		if target.Interactable == false then
			clear()
		end
	end)
	self._feedbackViews = self._feedbackViews or {}
	self._feedbackViews[target] = clear
	target.Destroying:Connect(function()
		self._feedbackViews[target] = nil
		if self._feedbackPress and self._feedbackPress.target == target then
			self._feedbackPress = nil
		end
		if edge then
			self:_CancelMotionTree(edge, true)
		end
		if knobScale then
			self:_CancelMotionTree(knobScale, true)
		end
	end)
end

function Library:_ClearFeedback()
	self._feedbackPress = nil
	for _, clear in self._feedbackViews or {} do
		clear()
	end
end

function Library:_BindFeedbackInput()
	self:_Connect(UserInputService.InputEnded, function(input)
		local press = self._feedbackPress
		if
			press
			and (
				input == press.input
				or (
					input.UserInputType == Enum.UserInputType.MouseButton1
					and press.input.UserInputType == Enum.UserInputType.MouseButton1
				)
			)
		then
			self._feedbackPress = nil
			press.release()
		end
	end)
	self:_Connect(UserInputService.InputChanged, function(input)
		local press = self._feedbackPress
		if
			press
			and input == press.input
			and input.UserInputType == Enum.UserInputType.Touch
			and press.origin
			and (input.Position - press.origin).Magnitude >= 7
		then
			self._feedbackPress = nil
			press.release()
		end
	end)
	self:_Connect(UserInputService.WindowFocusReleased, function()
		self:_ClearFeedback()
	end)
end

local iconRegistry = {
	house = "rbxassetid://93364949241311",
	["lucide:house"] = "rbxassetid://93364949241311",
}

local function assetIcon(value)
	if type(value) == "number" and value > 0 and value <= 9007199254740991 and value % 1 == 0 then
		return "rbxassetid://" .. string.format("%.0f", value)
	elseif type(value) == "string" then
		if value:match("^%d+$") then
			return "rbxassetid://" .. value
		elseif value:match("^rbxassetid://%d+$") or value:match("^rbxasset://[%w_./%-]+$") then
			return value
		end
	end
	return nil
end

function Library:RegisterIcons(namespace, icons)
	assert(type(namespace) == "string" and namespace:match("^[%w_-]+$"), "Invalid icon namespace")
	assert(type(icons) == "table", "Expected an icon table")
	local entries = {}
	for name, value in icons do
		assert(type(name) == "string" and name:match("^[%w_-]+$"), "Invalid icon name")
		local image = assetIcon(value)
		assert(image, "Invalid image asset for icon: " .. name)
		entries[namespace .. ":" .. name] = image
	end
	for name, image in entries do
		iconRegistry[name] = image
	end
end

local function resolveIcon(value)
	if value == nil then
		return nil
	end
	local image = assetIcon(value) or iconRegistry[value]
	assert(image, "Unknown icon: " .. tostring(value))
	return image
end

local function addIcon(caption, image, color)
	if not image then
		return
	end
	local size, inset = 14, 20
	create("UIPadding", { Parent = caption, PaddingLeft = UDim.new(0, inset) })
	create("ImageLabel", {
		Name = "Icon",
		Parent = caption,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, -inset, 0.5, 0),
		Size = UDim2.fromOffset(size, size),
		BackgroundTransparency = 1,
		Image = image,
		ImageColor3 = color,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = caption.ZIndex,
	})
end

local function label(
	parent: Instance,
	name: string,
	text: string,
	size: number,
	color: Color3 | string,
	dimensions: UDim2,
	position: UDim2?
): TextLabel
	return create("TextLabel", {
		Name = name,
		Parent = parent,
		Text = text,
		Font = Enum.Font.GothamMedium,
		TextSize = size * Theme.Sizes.FontScale,
		TextColor3 = color,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = dimensions,
		Position = position or UDim2.new(),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
end
local function list(parent: Instance, gap: number, direction: Enum.FillDirection?): UIListLayout
	return create("UIListLayout", {
		Parent = parent,
		Padding = UDim.new(0, gap),
		FillDirection = direction or Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Top,
	})
end
function Library:_Connect(signal: any, callback: any): RBXScriptConnection
	local connection = signal:Connect(callback)
	table.insert(self._connections, connection)
	return connection
end
function Library:GetWindowBounds(): any
	if self._destroyed or self._destroying then
		return nil
	end
	return {
		Position = self.Window.AbsolutePosition,
		Size = self.Window.AbsoluteSize,
		Scale = self.Scale.Scale * self.WindowAnimationScale.Scale,
		Visible = self._visible == true and self.Gui.Enabled and self.WindowHost.Visible,
	}
end
function Library:GetThemeColors(): any
	return table.clone(self._palettes[self.ThemeName])
end
function Library:_TintSurface(instance: GuiObject, role: string)
	instance:SetAttribute("LunarSurface", role)
	instance.BackgroundTransparency = (self._surfaceTransparency[self.ThemeName] or SurfaceTransparency.Dark)[role]
end
function Library:SetTheme(name: string)
	local registered = findTheme(self._palettes, name)
	assert(registered, "Unknown theme: " .. tostring(name))
	name = registered
	if self._destroyed then
		return
	end
	self.ThemeName = name
	self.Gui:SetAttribute("LunarTheme", name)
	self:_PaintOverview()
	local function apply(instance: any)
		local role = instance:GetAttribute("LunarSurface")
		if role then
			instance.BackgroundTransparency = (self._surfaceTransparency[name] or SurfaceTransparency.Dark)[role]
		end
		local bindings = {}
		for property in ColorProperties do
			local token = instance:GetAttribute("Theme_" .. property)
			if token then
				bindings[property] = token
			end
		end
		if next(bindings) then
			local motion = self._motionGoals and self._motionGoals[instance]
			if motion then
				local goals = table.clone(motion.Goals)
				for property, token in bindings do
					goals[property] = token
				end
				self:_Animate(instance, motion.Duration, goals, motion.Completed)
			else
				for property, token in bindings do
					paint(instance, property, token)
				end
			end
		end
	end
	for _, component in self._components do
		for instance, tween in component._tweens do
			local bound = false
			for property in ColorProperties do
				if instance:GetAttribute("Theme_" .. property) then
					bound = true
					break
				end
			end
			if bound then
				tween:Cancel()
				tween:Destroy()
				component._tweens[instance] = nil
				local goals = component._tweenGoals[instance]
				if goals then
					for property, value in resolveGoals(instance, goals) do
						(instance :: any)[property] = value
					end
				end
			end
		end
	end
	for _, instance in self.Gui:GetDescendants() do
		apply(instance)
	end
	if self.ThemeDropdown and self.ThemeDropdown.Value ~= name then
		self.ThemeDropdown:Set(name, false)
	end
	if self.AccountThemeDropdown and self.AccountThemeDropdown.Value ~= name then
		self.AccountThemeDropdown:Set(name, false)
	end
	self:_ConfigurationChanged()
end
function Library:_ThemeOptions()
	local names = {}
	for name in self._palettes do
		table.insert(names, name)
	end
	table.sort(names)
	return names
end
function Library:RegisterTheme(name, colors, base)
	addTheme(self._palettes, self._surfaceTransparency, name, colors, base or DefaultTheme)
	for _, dropdown in pairs({ self.ThemeDropdown, self.AccountThemeDropdown }) do
		dropdown:Refresh(self:_ThemeOptions(), self.ThemeName)
	end
end
function Library:ChangeTheme(name)
	self:SetTheme(name)
end
function Library:_ClampCenter(center: Vector2): Vector2
	local rootSize = self.Root.AbsoluteSize
	local half = self.WindowHost.AbsoluteSize / 2
	local margin = Theme.Sizes.ViewportMargin
	return Vector2.new(
		math.clamp(
			center.X,
			math.min(half.X + margin, rootSize.X / 2),
			math.max(rootSize.X - half.X - margin, rootSize.X / 2)
		),
		math.clamp(
			center.Y,
			math.min(half.Y + margin, rootSize.Y / 2),
			math.max(rootSize.Y - half.Y - margin, rootSize.Y / 2)
		)
	)
end
function Library:SetVisible(visible: boolean, showLauncher: boolean?)
	if self._destroyed then
		return
	end
	self._drag = nil
	self._launcherDrag = nil
	self._launcherSuppressClick = false
	if not visible then
		self:_ClearFeedback()
		self:_FinishOverlayDrag()
		self:_CloseBindings()
		self:_CloseToggleOptions(true)
		self:_CloseAccountSettings(true)
		self:_CloseDropdown(true)
		self:_CancelSlider()
		self:_ClosePopup(false, true)
	end
	if self._destroyed or self._destroying then
		return
	end
	self.MobileLauncher.Visible = showLauncher == true and not visible
	local changed = self._visible ~= visible
	self._visible = visible
	if visible then
		self:_UpdateMouse()
	else
		self:_ReleaseMouse(true)
	end
	if not visible then
		self.PopoverLayer.Visible = false
		self.ModalLayer.Visible = false
	end
	if not changed then
		return
	end
	if visible then
		self.WindowHost.Visible = true
	elseif not self.WindowHost.Visible then
		self.Window.GroupTransparency = 1
		self.WindowShadow.GroupTransparency = 1
		self.WindowAnimationScale.Scale = 0.96
		return
	end
	self:_Animate(self.WindowAnimationScale, Theme.Motion.Window, { Scale = visible and 1 or 0.96 })
	self:_Animate(self.WindowShadow, Theme.Motion.Window, { GroupTransparency = visible and 0 or 1 })
	self:_Animate(self.Window, Theme.Motion.Window, {
		GroupTransparency = visible and 0 or 1,
	}, function()
		if not self._visible then
			self.WindowHost.Visible = false
		end
	end)
end
function Library:Toggle()
	self:SetVisible(not self._visible)
end
function Library:_ClampLauncher(position: Vector2): Vector2
	local viewport = self.Root.AbsoluteSize
	local size = self.MobileLauncher.AbsoluteSize
	local maxX = math.max(0, viewport.X - size.X)
	local maxY = math.max(0, viewport.Y - size.Y)
	local marginX = math.min(Theme.Sizes.ViewportMargin, maxX / 2)
	local marginY = math.min(Theme.Sizes.ViewportMargin, maxY / 2)
	return Vector2.new(math.clamp(position.X, marginX, maxX - marginX), math.clamp(position.Y, marginY, maxY - marginY))
end
function Library:_BindLauncher()
	local button = self.MobileLauncher
	local function matches(input: InputObject, drag: any): boolean
		return input == drag.Input
			or (
				drag.Input.UserInputType == Enum.UserInputType.MouseButton1
				and input.UserInputType == Enum.UserInputType.MouseMovement
			)
	end
	local function update(input: InputObject)
		local drag = self._launcherDrag
		if not drag then
			return
		end
		local delta = Vector2.new(input.Position.X, input.Position.Y) - drag.Origin
		if not drag.Moved and delta.Magnitude < 6 then
			return
		end
		drag.Moved = true
		self._launcherSuppressClick = true
		local position = self:_ClampLauncher(drag.Position + delta)
		drag.Target = position
	end
	self:_Connect(button.InputBegan, function(input: InputObject)
		if (self._launcherDrag and not self._launcherDrag.Released) or not button.Visible or self._destroyed then
			return
		end
		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end
		self._launcherSuppressClick = false
		local viewport = self.Root.AbsoluteSize
		local position = button.Position
		local origin = Vector2.new(
			position.X.Scale * viewport.X + position.X.Offset,
			position.Y.Scale * viewport.Y + position.Y.Offset
		)
		self._launcherDrag = {
			Input = input,
			Origin = Vector2.new(input.Position.X, input.Position.Y),
			Position = origin,
			Current = origin,
			Target = origin,
			Moved = false,
		}
	end)
	self:_Connect(UserInputService.InputChanged, function(input: InputObject)
		local drag = self._launcherDrag
		if drag and not drag.Released and matches(input, drag) then
			update(input)
		end
	end)
	self:_Connect(UserInputService.InputEnded, function(input: InputObject)
		local drag = self._launcherDrag
		if
			drag
			and (
				input == drag.Input
				or (
					drag.Input.UserInputType == Enum.UserInputType.MouseButton1
					and input.UserInputType == Enum.UserInputType.MouseButton1
				)
			)
		then
			update(input)
			drag.Released = true
		end
	end)
	self:_Connect(UserInputService.WindowFocusReleased, function()
		if self._launcherDrag then
			self._launcherSuppressClick = true
			self._launcherDrag = nil
		end
	end)
	self:_Connect(button.Activated, function()
		if button.Visible and not self._destroyed and not self._launcherSuppressClick then
			self:SetVisible(true)
		end
	end)
	self:_Connect(RunService.RenderStepped, function(delta: number)
		local drag = self._launcherDrag
		if not drag then
			return
		end
		if not drag.Moved then
			if drag.Released then
				self._launcherDrag = nil
			end
			return
		end
		drag.Current = drag.Current:Lerp(drag.Target, 1 - math.exp(-24 * math.min(delta, 0.1)))
		button.Position = UDim2.fromOffset(drag.Current.X, drag.Current.Y)
		if drag.Released and (drag.Current - drag.Target).Magnitude < 0.05 then
			button.Position = UDim2.fromOffset(drag.Target.X, drag.Target.Y)
			self._launcherDrag = nil
		end
	end)
end
function Library:_BindDrag(surface: GuiObject, headerOnly: boolean)
	self:_Connect(surface.InputBegan, function(input: InputObject)
		local kind = input.UserInputType
		if
			(self._drag and not self._drag.Released)
			or (kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch)
		then
			return
		end
		if not self._visible or self.ModalLayer.Visible then
			return
		end
		local point = Vector2.new(input.Position.X, input.Position.Y)
		local hostPos = self.WindowHost.AbsolutePosition
		local scale = self.Scale.Scale
		if headerOnly then
			local right = hostPos.X + self.WindowHost.AbsoluteSize.X
			if
				point.Y
				> hostPos.Y + (self.Compact and Theme.Mobile.HeaderHeight or Theme.Sizes.HeaderHeight) * scale
			then
				return
			end
			local padding = (self.Compact and Theme.Mobile or Theme.Sizes).ContentPaddingX
			local actionWidth = padding + 2 * Theme.Sizes.HeaderActionSize + Theme.Sizes.HeaderActionGap
			if point.X > right - actionWidth * scale then
				return
			end
		end
		self:_CloseToggleOptions(true)
		self:_CloseAccountSettings(true)
		self:_CloseDropdown()
		local position = self.WindowHost.Position
		local rootSize = self.Root.AbsoluteSize
		local center = Vector2.new(
			position.X.Scale * rootSize.X + position.X.Offset,
			position.Y.Scale * rootSize.Y + position.Y.Offset
		)
		self._drag = {
			input = input,
			origin = point,
			center = center,
			current = center,
			target = center,
			Released = false,
		}
	end)
	self:_Connect(surface.InputChanged, function(input: InputObject)
		local drag = self._drag
		if
			drag
			and not drag.Released
			and (input.UserInputType == Enum.UserInputType.MouseMovement or input == drag.input)
		then
			drag.target = self:_ClampCenter(drag.center + Vector2.new(input.Position.X, input.Position.Y) - drag.origin)
		end
	end)
end
function Library:_BindInteractions()
	self:_BindDrag(self.Window, true)
	self:_Connect(UserInputService.InputChanged, function(input: InputObject)
		local drag = self._drag
		if
			drag
			and not drag.Released
			and (
				input == drag.input
				or (
					drag.input.UserInputType == Enum.UserInputType.MouseButton1
					and input.UserInputType == Enum.UserInputType.MouseMovement
				)
			)
		then
			drag.target = self:_ClampCenter(drag.center + Vector2.new(input.Position.X, input.Position.Y) - drag.origin)
		end
	end)
	self:_Connect(UserInputService.InputEnded, function(input: InputObject)
		local drag = self._drag
		if
			drag
			and (
				input == drag.input
				or (
					input.UserInputType == Enum.UserInputType.MouseButton1
					and drag.input.UserInputType == Enum.UserInputType.MouseButton1
				)
			)
		then
			drag.Released = true
		end
	end)
	self:_Connect(UserInputService.WindowFocusReleased, function()
		self._drag = nil
	end)
	self:_Connect(RunService.RenderStepped, function(delta: number)
		local drag = self._drag
		if drag then
			if not drag.Started then
				if (drag.target - drag.center).Magnitude < 2 then
					if drag.Released then
						self._drag = nil
					end
					return
				end
				drag.Started = true
				self._moved = true
			end
			local nextPosition = drag.current:Lerp(drag.target, 1 - math.exp(-24 * math.min(delta, 0.1)))
			drag.current = nextPosition
			self.WindowHost.Position = UDim2.fromOffset(nextPosition.X, nextPosition.Y)
			if drag.Released and (nextPosition - drag.target).Magnitude < 0.05 then
				self.WindowHost.Position = UDim2.fromOffset(drag.target.X, drag.target.Y)
				self._drag = nil
			end
		end
	end)
	self:_Connect(UserInputService.InputBegan, function(input: InputObject, processed: boolean)
		if
			(self._hud and self._hud.menu and (self._hud.capture or input.KeyCode == Enum.KeyCode.Escape))
			or self._keyCaptureInput == input
			or processed
			or UserInputService:GetFocusedTextBox()
		then
			return
		end
		if input.KeyCode == Enum.KeyCode.Escape and self._popup then
			self:_ClosePopup(true)
			return
		end
		if input.KeyCode == Enum.KeyCode.Escape and self._toggleOptions and not self._openDropdown then
			self:_CloseToggleOptions()
			return
		end
		if input.KeyCode == Enum.KeyCode.Escape and self._settingsOpen and not self._openDropdown then
			self:_CloseAccountSettings()
			return
		end
		if input.KeyCode == Enum.KeyCode.Insert or input.KeyCode == Enum.KeyCode.Delete then
			self:Toggle()
		end
	end)
	self:_BindLauncher()
end
function Library:CreateWindow(config: {
	title: string?,
	subtitle: string?,
	anonymous: boolean?,
	theme: (string | { [string]: Color3 })?,
	themes: { [string]: { [string]: Color3 } }?,
	gameName: string?,
	translations: any,
	localeNames: { [string]: string }?,
	locale: string?,
	translator: ((string, string) -> string?)?,
	configuration: any,
}): any
	assert(type(config) == "table", "CreateWindow expects a configuration table")
	assert(config.anonymous == nil or type(config.anonymous) == "boolean", "anonymous must be a boolean")
	local palettes = table.clone(Palettes)
	local surfaces = table.clone(SurfaceTransparency)
	assert(config.themes == nil or type(config.themes) == "table", "themes must be a table")
	for name, colors in config.themes or {} do
		addTheme(palettes, surfaces, name, colors, DefaultTheme)
	end
	local theme = if config.theme == nil or config.theme == "" then DefaultTheme else config.theme
	if type(theme) == "table" then
		addTheme(palettes, surfaces, "Custom", theme, DefaultTheme)
		theme = "Custom"
	end
	local selectedTheme = findTheme(palettes, theme)
	assert(selectedTheme, "Unknown theme: " .. tostring(theme))
	assert(
		config.gameName == nil
			or (type(config.gameName) == "string" and #config.gameName > 0 and #config.gameName <= 120),
		"gameName must be 1-120 bytes"
	)
	assert(config.localeNames == nil or type(config.localeNames) == "table", "localeNames must be a table")
	assert(config.translations == nil or type(config.translations) == "table", "translations must be a table")
	assert(config.translator == nil or type(config.translator) == "function", "translator must be a function")
	local title, subtitle = config.title, config.subtitle
	assert(RunService:IsClient(), "CreateWindow must run in a LocalScript on the client")
	local player = Players.LocalPlayer
	assert(player, "LocalPlayer unavailable")
	assert(type(gethui) == "function", "gethui unavailable")
	local guiParent = gethui()
	assert(typeof(guiParent) == "Instance", "gethui must return an Instance")
	for _, child in guiParent:GetChildren() do
		assert(
			not (child:IsA("ScreenGui") and (child:GetAttribute("LunarUI") == true or child.Name == "LunarUI")),
			[[Lunar UI already exists; destroy the old window before creating another]]
		)
	end
	local self: any = setmetatable({}, Library)
	self._connections = {}
	self._columns = {}
	self._groups = {}
	self._components = {}
	self._visualTweens = {}
	self._motionConnections = {}
	self._tabs = {}
	self._toasts = {}
	self._toastSerial = 0
	self._destroyed = false
	self._moved = false
	self.Title = title or "Lunar"
	self.Subtitle = subtitle or "UI LIBRARY / PREVIEW"
	self.Player = player
	self.Translations = {}
	self.Translator = config.translator
	self.LocaleNames = table.clone(localeNames)
	self.LocaleOptions = { en = true, zh = true }
	for locale, name in config.localeNames or {} do
		local id = localeId(locale)
		assert(id and type(name) == "string" and name ~= "", "Expected locale ID and display name")
		self.LocaleNames[id] = name
		self.LocaleOptions[id] = true
	end
	self:RegisterTranslations(config.translations or {})
	local locale = if config.locale == "auto"
		then defaultLanguage(self, player)
		else self:_ResolveLocale(config.locale or "en")
	assert(locale, "Unsupported locale: " .. tostring(config.locale))
	self.Language = locale
	self.TouchEnabled = UserInputService.TouchEnabled
	self.Gui = create("ScreenGui", {
		Name = game:GetService("HttpService"):GenerateGUID(),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 2147483647,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})
	windows[self.Gui] = self
	self._palettes = palettes
	self._surfaceTransparency = surfaces
	self.ThemeName = selectedTheme
	self.Gui:SetAttribute("LunarUI", true)
	self.Gui:SetAttribute("LunarTheme", self.ThemeName)
	self.Gui:SetAttribute("LunarLanguage", self.Language)
	self.Root = frame("Root", self.Gui, UDim2.fromScale(1, 1))
	self.WindowHost = frame(
		"WindowHost",
		self.Root,
		UDim2.fromOffset(Theme.Sizes.BaseWidth, Theme.Sizes.BaseHeight),
		UDim2.fromScale(0.5, 0.5)
	)
	self.WindowHost.AnchorPoint = Vector2.new(0.5, 0.5)
	self.WindowHost.ZIndex = Theme.Layers.Window
	self.WindowHost.Visible = false
	self.Scale = create("UIScale", { Parent = self.WindowHost, Scale = Theme.Sizes.UIScale })
	self.WindowVisual = frame("WindowVisual", self.WindowHost, UDim2.fromScale(1, 1), UDim2.fromScale(0.5, 0.5))
	self.WindowVisual.AnchorPoint = Vector2.new(0.5, 0.5)
	self.WindowAnimationScale = create("UIScale", { Parent = self.WindowVisual, Scale = 0.96 })
	self.WindowShadow = create("CanvasGroup", {
		Name = "WindowShadow",
		Parent = self.WindowVisual,
		Size = UDim2.new(1, 24, 1, 24),
		Position = UDim2.fromOffset(-12, -10),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = 1,
		ZIndex = 1,
	})
	shadowLayers(self.WindowShadow)
	self.Window = create("CanvasGroup", {
		Name = "Window",
		Parent = self.WindowVisual,
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BorderSizePixel = 0,
		GroupTransparency = 1,
		ZIndex = 2,
	})
	paint(self.Window, "BackgroundColor3", "Background")
	self:_TintSurface(self.Window, "Window")
	self.Window.Active = true
	self.Window.ClipsDescendants = true
	corner(self.Window, Theme.Radius.Window)
	stroke(self.Window, "WindowBorder")
	self.Sidebar = frame("Sidebar", self.Window, UDim2.new(0, Theme.Sizes.SidebarWidth, 1, 0))
	paint(self.Sidebar, "BackgroundColor3", "Sidebar")
	self:_TintSurface(self.Sidebar, "Sidebar")
	local rule = frame("Divider", self.Sidebar, UDim2.new(0, 1, 1, 0), UDim2.new(1, -1, 0, 0))
	paint(rule, "BackgroundColor3", "Border")
	rule.BackgroundTransparency = 0.45
	self.Content = frame(
		"Content",
		self.Window,
		UDim2.new(1, -Theme.Sizes.SidebarWidth, 1, 0),
		UDim2.fromOffset(Theme.Sizes.SidebarWidth, 0)
	)
	for _, name in { "Settings", "Options", "Popover", "Modal", "Toast" } do
		local layer = frame(name .. "Layer", self.Root, UDim2.fromScale(1, 1))
		layer.ZIndex = Theme.Layers[name]
		layer.Visible = false
		self[name .. "Layer"] = layer
	end
	self.MobileLauncher = create("TextButton", {
		Name = "MobileLauncher",
		Parent = self.Root,
		Size = UDim2.fromOffset(Theme.Sizes.LauncherSize, Theme.Sizes.LauncherSize),
		Position = UDim2.new(1, -20 - Theme.Sizes.LauncherSize, 0, 20),
		BackgroundColor3 = "HeaderAction",
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		Text = "Lunar",
		Font = Enum.Font.GothamMedium,
		TextSize = 8 * Theme.Sizes.FontScale,
		TextColor3 = "Text",
		AutoButtonColor = false,
		ZIndex = 60,
		Visible = false,
	})
	corner(self.MobileLauncher, 7)
	stroke(self.MobileLauncher, "HeaderActionBorder")
	self.Gui.Parent = guiParent
	self:_Connect(self.Gui.Destroying, function()
		self:Destroy()
	end)
	self:_Connect(UserInputService:GetPropertyChangedSignal("MouseEnabled"), function()
		self:_UpdateMouse()
	end)
	self:_Connect(self.Gui:GetPropertyChangedSignal("Enabled"), function()
		self:_UpdateMouse()
	end)
	self:_BindFeedbackInput()
	self:_BindInteractions()
	self:_BindCameraDrag()
	self:_InitAdvancedLayers()
	self:_InitOverlays()
	self:_InitOverview(config.gameName)
	self:SetAnonymous(config.anonymous == true)
	self:_Connect(self.Root:GetPropertyChangedSignal("AbsoluteSize"), function()
		self:_ApplyLayout()
	end)
	self:_ApplyLayout()
	self:SetVisible(not self.TouchEnabled, self.TouchEnabled)
	self:_InitConfiguration(config.configuration)
	return self
end
function Library:CreateSidebar(config: { parent: Instance? }): any
	assert(type(config) == "table", "CreateSidebar expects a configuration table")
	local parent = config.parent
	assert(not self._destroyed, "Window destroyed")
	if self.Navigation then
		return {
			BrandHeader = self.BrandHeader,
			Navigation = self.Navigation,
			Account = self.Account,
		}
	end
	local target = parent or self.Sidebar
	assert(target == self.Sidebar, "CreateSidebar expects window.Sidebar")
	self.BrandHeader = frame("BrandHeader", target, UDim2.new(1, 0, 0, Theme.Sizes.HeaderHeight))
	self.BrandLogo = create("ImageLabel", {
		Name = "LunarMark",
		Parent = self.BrandHeader,
		Size = UDim2.fromOffset(28, 28),
		Position = UDim2.new(0, 24, 0.5, -14),
		BackgroundTransparency = 1,
		Image = LunarLogo,
		ScaleType = Enum.ScaleType.Fit,
	})
	self.BrandTitle =
		label(self.BrandHeader, "Title", self.Title, 14, "Text", UDim2.new(1, -84, 0, 30), UDim2.fromOffset(60, 10))
	self.BrandTitle.Font = Enum.Font.GothamMedium
	self.BrandSubtitle = label(
		self.BrandHeader,
		"Subtitle",
		self.Subtitle,
		9,
		"TextMuted",
		UDim2.new(1, -84, 0, 20),
		UDim2.fromOffset(60, 42)
	)
	local navPanel = frame("NavigationPanel", target, UDim2.new(1, -24, 0, 0))
	self.NavigationPanel = navPanel
	paint(navPanel, "BackgroundColor3", "Group")
	self:_TintSurface(navPanel, "Navigation")
	corner(navPanel, Theme.Radius.Group)
	stroke(navPanel, "GroupBorder")
	self.Navigation = create("ScrollingFrame", {
		Name = "Navigation",
		Parent = navPanel,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = "Border",
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ClipsDescendants = true,
	})
	self.NavigationPadding = create("UIPadding", {
		Parent = self.Navigation,
		PaddingLeft = UDim.new(0, 8),
		PaddingRight = UDim.new(0, 8),
		PaddingTop = UDim.new(0, 8),
		PaddingBottom = UDim.new(0, 8),
	})
	list(self.Navigation, 4)
	self.Account = frame("Account", target, UDim2.new(1, 0, 0, 76), UDim2.fromScale(0, 1))
	self.Account.AnchorPoint = Vector2.new(0, 1)
	local accountCard = frame("AccountCard", self.Account, UDim2.new(1, -20, 1, -12), UDim2.fromOffset(10, 6))
	paint(accountCard, "BackgroundColor3", "Group")
	accountCard.BackgroundTransparency = 0
	corner(accountCard, Theme.Radius.Group)
	stroke(accountCard, "GroupBorder")
	local line = frame("Divider", self.Account, UDim2.new(1, 0, 0, 1))
	paint(line, "BackgroundColor3", "Border")
	line.BackgroundTransparency = 0
	self.Avatar = create("ImageLabel", {
		Name = "Avatar",
		Parent = self.Account,
		Size = UDim2.fromOffset(35, 35),
		Position = UDim2.fromOffset(20, 20),
		BackgroundColor3 = "Control",
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		ScaleType = Enum.ScaleType.Crop,
	})
	create("UICorner", { Parent = self.Avatar, CornerRadius = UDim.new(0.5, 0) })
	self.AccountName = label(
		self.Account,
		"Username",
		"",
		12,
		"Text",
		UDim2.new(1, -80, 0, 24),
		UDim2.fromOffset(66, 15)
	)
	self.AccountExpiry = label(
		self.Account,
		"Expiry",
		"",
		10,
		"TextMuted",
		UDim2.new(1, -80, 0, 20),
		UDim2.fromOffset(66, 40)
	)
	self.AccountButton = create("TextButton", {
		Name = "AccountButton",
		Parent = self.Account,
		Size = UDim2.new(1, -20, 1, -12),
		Position = UDim2.fromOffset(10, 6),
		BackgroundTransparency = 1,
		Text = "",
		BorderSizePixel = 0,
		AutoButtonColor = false,
		ZIndex = 3,
	})
	self:_Connect(self.AccountButton.MouseEnter, function()
		self:_Animate(accountCard, Theme.Motion.Fast, {
			BackgroundColor3 = "Hover",
		})
	end)
	self:_Connect(self.AccountButton.MouseLeave, function()
		self:_Animate(accountCard, Theme.Motion.Fast, { BackgroundColor3 = "Group" })
	end)
	self:_Connect(self.AccountButton.Activated, function()
		if self._settingsOpen then
			self:_CloseAccountSettings()
		else
			self:OpenAccountSettings()
		end
	end)
	self:_BindDrag(self.BrandHeader, true)
	self:_ApplyLayout()
	return { BrandHeader = self.BrandHeader, Navigation = self.Navigation, Account = self.Account }
end
function Library:CreateContentArea(config: { parent: Instance? }): any
	assert(type(config) == "table", "CreateContentArea expects a configuration table")
	local parent = config.parent
	assert(not self._destroyed, "Window destroyed")
	if self.ContentScroll then
		return {
			Header = self.Header,
			ContentScroll = self.ContentScroll,
		}
	end
	local target = parent or self.Content
	assert(target == self.Content, "CreateContentArea expects window.Content")
	self.Header = frame("Header", target, UDim2.new(1, 0, 0, Theme.Sizes.HeaderHeight))
	self.Header.Active = true
	self.HeaderTitle =
		label(self.Header, "Title", "Overview", 14, "Text", UDim2.new(1, -220, 1, 0), UDim2.fromOffset(26, 0))
	self.HeaderTitle.Font = Enum.Font.GothamBold
	self.HeaderSubtitle = label(
		self.Header,
		"Subtitle",
		self.Title .. " / Overview",
		9,
		"TextMuted",
		UDim2.new(1, -150, 0, 18),
		UDim2.fromOffset(18, 39)
	)

	local website =
		label(self.Header, "Website", "Lunar", 10, "TextSecondary", UDim2.new(0, 0, 1, 0), UDim2.fromScale(0.5, 0))
	website.AnchorPoint = Vector2.new(0.5, 0)
	website.TextXAlignment = Enum.TextXAlignment.Center
	self.HeaderWebsite = website

	local function headerButton(name: string, text: string, hover: string, hoverText: string): TextButton
		local button = create("TextButton", {
			Name = name,
			Parent = self.Header,
			Size = UDim2.fromOffset(Theme.Sizes.HeaderActionSize, Theme.Sizes.HeaderActionSize),
			AnchorPoint = Vector2.new(1, 0.5),
			BackgroundColor3 = "HeaderAction",
			BackgroundTransparency = 0,
			Text = text,
			TextColor3 = "TextSecondary",
			TextSize = 15 * Theme.Sizes.FontScale,
			Font = Enum.Font.GothamBold,
			BorderSizePixel = 0,
			AutoButtonColor = false,
		})
		corner(button, Theme.Radius.Control)
		stroke(button, "HeaderActionBorder").Transparency = 0.8
		self:_Connect(button.MouseEnter, function()
			self:_Animate(button, Theme.Motion.Fast, { BackgroundColor3 = hover, TextColor3 = hoverText })
		end)
		self:_Connect(button.MouseLeave, function()
			self:_Animate(
				button,
				Theme.Motion.Fast,
				{ BackgroundColor3 = "HeaderAction", TextColor3 = "TextSecondary" }
			)
		end)
		return button
	end
	self.CloseButton = headerButton("CloseButton", "\u{2212}", "HeaderActionHover", "Text")
	self.DestroyButton = headerButton("DestroyButton", "\u{d7}", "DestroyActionHover", "Danger")
	local padding = (self.Compact and Theme.Mobile or Theme.Sizes).ContentPaddingX
	self.CloseButton.Position =
		UDim2.new(1, -padding - Theme.Sizes.HeaderActionSize - Theme.Sizes.HeaderActionGap, 0.5, 0)
	self.DestroyButton.Position = UDim2.new(1, -padding, 0.5, 0)
	self:_Connect(self.CloseButton.Activated, function()
		if not self._popup then
			self:SetVisible(false, true)
		end
	end)
	self:_Connect(self.DestroyButton.Activated, function()
		if self._popup then
			return
		end
		self:ShowPopup({
			title = "Close Lunar?",
			message = [[This will destroy the interface and release its controls. Run the script again to reopen it.]],
			confirmCallback = function()
				self:Destroy()
			end,
		})
	end)
	self.ContentScroll = create("ScrollingFrame", {
		Name = "ContentScroll",
		Parent = target,
		Size = UDim2.new(1, 0, 1, -76),
		Position = UDim2.fromOffset(0, 76),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 5,
		ScrollBarImageColor3 = "Border",
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ClipsDescendants = true,
	})
	create("UIPadding", { Parent = self.ContentScroll, PaddingBottom = UDim.new(0, Theme.Sizes.ContentPaddingBottom) })
	self:_Connect(self.ContentScroll:GetPropertyChangedSignal("CanvasPosition"), function()
		self:_CloseDropdown()
	end)
	self:_BindDrag(self.Header, true)
	self:_ApplyLayout()
	return { Header = self.Header, ContentScroll = self.ContentScroll }
end
function Library:CreateColumns(config: { parent: Instance? }): any
	assert(type(config) == "table", "CreateColumns expects a configuration table")
	local parent = config.parent
	assert(not self._destroyed, "Window destroyed")
	local target = parent or self.ContentScroll
	assert(
		target and target:IsA("GuiObject"),
		[[CreateContentArea must be called first, or provide a GuiObject parent]]
	)
	for _, record in self._columns do
		if record.Parent == target then
			return record
		end
	end
	local columns = frame("Columns", target, UDim2.new(1, -52, 0, 0), UDim2.fromOffset(26, 23))
	columns.AutomaticSize = Enum.AutomaticSize.Y
	local layout = list(columns, Theme.Sizes.ColumnGap, Enum.FillDirection.Horizontal)
	local main = frame("MainColumn", columns, UDim2.new(0.5, -9.5, 0, 0))
	main.AutomaticSize = Enum.AutomaticSize.Y
	main.LayoutOrder = 1
	local other = frame("OtherColumn", columns, UDim2.new(0.5, -9.5, 0, 0))
	other.AutomaticSize = Enum.AutomaticSize.Y
	other.LayoutOrder = 2
	local mainLayout = list(main, Theme.Sizes.GroupGap)
	local otherLayout = list(other, Theme.Sizes.GroupGap)
	local record = {
		Parent = target,
		Columns = columns,
		MainColumn = main,
		OtherColumn = other,
		Layout = layout,
		MainLayout = mainLayout,
		OtherLayout = otherLayout,
	}
	table.insert(self._columns, record)
	self:_ApplyLayout()
	return record
end
function Library:_ApplyLayout()
	if self._destroyed then
		return
	end
	local viewport = self.Root.AbsoluteSize
	if viewport.X <= 0 or viewport.Y <= 0 then
		return
	end
	if self._settingsOpen then
		self:_CloseAccountSettings(true)
	end
	self:_CloseToggleOptions(true)
	self._launcherDrag = nil
	local launcherPosition = self.MobileLauncher.Position
	local launcher = self:_ClampLauncher(
		Vector2.new(
			launcherPosition.X.Scale * viewport.X + launcherPosition.X.Offset,
			launcherPosition.Y.Scale * viewport.Y + launcherPosition.Y.Offset
		)
	)
	self.MobileLauncher.Position = UDim2.fromOffset(launcher.X, launcher.Y)
	self._drag = nil
	self:_CloseDropdown()
	self:_CancelSlider()
	self.Compact = viewport.X <= Theme.Mobile.Breakpoint
	local dimensions = self.Compact and Theme.Mobile or Theme.Sizes
	local scale = Theme.Sizes.UIScale
	local width = math.min(Theme.Sizes.BaseWidth, (viewport.X - 36) / scale)
	local height = math.min(Theme.Sizes.BaseHeight, (viewport.Y - 40) / scale)
	if self.Compact then
		width = (viewport.X - 24) / scale
		height = math.min(
			Theme.Mobile.MaxLogicalHeight,
			(viewport.Y - (viewport.Y < 420 and 24 or Theme.Mobile.WindowReservedHeight)) / scale
		)
	end
	self.WindowHost.Size = UDim2.fromOffset(math.max(1, width), math.max(1, height))
	self.Sidebar.Size = UDim2.new(0, dimensions.SidebarWidth, 1, 0)
	self.Content.Size = UDim2.new(1, -dimensions.SidebarWidth, 1, 0)
	self.Content.Position = UDim2.fromOffset(dimensions.SidebarWidth, 0)
	if self.BrandHeader then
		self.BrandHeader.Size = UDim2.new(1, 0, 0, dimensions.HeaderHeight)
		self.BrandLogo.Size = if self.Compact then UDim2.fromOffset(20, 20) else UDim2.fromOffset(28, 28)
		self.BrandLogo.Position = if self.Compact then UDim2.new(0, 12, 0.5, -10) else UDim2.new(0, 24, 0.5, -14)
		self.BrandTitle.Position = UDim2.fromOffset(self.Compact and 38 or 60, self.Compact and 15 or 10)
		self.BrandTitle.Size = UDim2.new(1, self.Compact and -46 or -84, 0, 30)
		self.BrandTitle.TextSize = (self.Compact and 11 or 14) * Theme.Sizes.FontScale
		self.BrandTitle.TextXAlignment = Enum.TextXAlignment.Left
		self.BrandSubtitle.Visible = not self.Compact
		local navInset = if self.Compact then 8 else 12
		local navHeight = 16 + (#self._tabs + 1) * dimensions.TabHeight + #self._tabs * 4
		self.NavigationPanel.Position = UDim2.fromOffset(navInset, dimensions.HeaderHeight + 6)
		self.NavigationPanel.Size =
			UDim2.new(1, -2 * navInset, 0, math.max(0, math.min(navHeight, height - dimensions.HeaderHeight - 88)))
		self.Avatar.Position = if self.Compact then UDim2.new(0.5, -17.5, 0, 20) else UDim2.fromOffset(20, 20)
		self.AccountName.Visible = not self.Compact
		self.AccountExpiry.Visible = not self.Compact
	end
	if self.Header then
		self.Header.Size = UDim2.new(1, 0, 0, dimensions.HeaderHeight)
		local headerWidth = math.max(0, width - dimensions.SidebarWidth)
		local gap = 8
		local actionInset = dimensions.ContentPaddingX + 2 * Theme.Sizes.HeaderActionSize + Theme.Sizes.HeaderActionGap
		local websiteWidth = math.clamp(headerWidth - 2 * (actionInset + gap), 0, 112)
		local titleInset = math.min(headerWidth, (headerWidth + websiteWidth) / 2 + dimensions.ContentPaddingX + gap)

		self.HeaderWebsite.Size = UDim2.new(0, websiteWidth, 1, 0)
		self.HeaderTitle.Position = UDim2.fromOffset(dimensions.ContentPaddingX, self.Compact and 0 or 8)
		self.HeaderTitle.Size = UDim2.new(1, -titleInset, self.Compact and 1 or 0, self.Compact and 0 or 30)
		self.HeaderSubtitle.Visible = not self.Compact
		self.HeaderSubtitle.Position = UDim2.fromOffset(dimensions.ContentPaddingX, 42)
		self.HeaderSubtitle.Size = UDim2.new(1, -titleInset, 0, 20)

		self.CloseButton.Position = UDim2.new(
			1,
			-dimensions.ContentPaddingX - Theme.Sizes.HeaderActionSize - Theme.Sizes.HeaderActionGap,
			0.5,
			0
		)
		self.DestroyButton.Position = UDim2.new(1, -dimensions.ContentPaddingX, 0.5, 0)
		self.ContentScroll.Position = UDim2.fromOffset(0, dimensions.HeaderHeight)
		self.ContentScroll.Size = UDim2.new(1, 0, 1, -dimensions.HeaderHeight)
		self:_LayoutOverview(dimensions)
		for _, tab in self._tabs do
			tab.Fade.Position = UDim2.fromOffset(0, dimensions.HeaderHeight)
			tab.Fade.Size = UDim2.new(1, 0, 1, -dimensions.HeaderHeight)
			tab.Button.Size = UDim2.new(1, 0, 0, dimensions.TabHeight)
			tab.Label.Visible = true
			self:_BindLocale(tab.Label, "Text", tab.Name)
			tab.Label.Position = self.Compact and UDim2.fromOffset(6, 0) or UDim2.fromOffset(17, 0)
			tab.Label.Size = UDim2.new(1, self.Compact and -12 or -30, 1, 0)
			tab.Label.TextSize = (self.Compact and 10 or 12) * Theme.Sizes.FontScale
			tab.Label.TextXAlignment = self.Compact and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
		end
	end
	self:_ResizeAdvancedLayers()
	for _, record in self._columns do
		record.Columns.Position = UDim2.fromOffset(dimensions.ContentPaddingX, dimensions.ContentPaddingTop)
		record.Columns.Size = UDim2.new(1, -2 * dimensions.ContentPaddingX, 0, 0)
		record.Layout.FillDirection = Enum.FillDirection.Horizontal
		record.Layout.Padding = UDim.new(0, dimensions.ColumnGap)
		local columnSize = UDim2.new(0.5, -dimensions.ColumnGap / 2, 0, 0)
		record.MainColumn.Size = if record.Roster then UDim2.new(1, 0, 0, 0) else columnSize
		record.OtherColumn.Size = columnSize
		record.MainLayout.Padding = UDim.new(0, if record.Roster then 8 else dimensions.GroupGap)
		record.OtherLayout.Padding = UDim.new(0, dimensions.GroupGap)
	end
	for _, group in self._groups do
		if group.Frame.Parent then
			group.Header.Size = UDim2.new(1, 0, 0, dimensions.GroupHeaderHeight)
			group.Padding.PaddingLeft = UDim.new(0, dimensions.GroupPaddingX)
			group.Header.Title.Position = UDim2.fromOffset(dimensions.GroupPaddingX, 0)
			group.Header.Title.Size = UDim2.new(1, -2 * dimensions.GroupPaddingX, 1, 0)
			group.Padding.PaddingRight = UDim.new(0, dimensions.GroupPaddingX)
			group.Padding.PaddingTop = UDim.new(0, dimensions.GroupPaddingTop)
			group.Padding.PaddingBottom = UDim.new(0, dimensions.GroupPaddingBottom)
			group.Layout.Padding = UDim.new(0, dimensions.ControlGap)
		end
	end
	for _, component in self._components do
		if not component._dead and component.Resize then
			component.Resize()
		end
	end
	if self._moved then
		local center = self:_ClampCenter(
			self.WindowHost.AbsolutePosition + self.WindowHost.AbsoluteSize / 2 - self.Root.AbsolutePosition
		)
		self.WindowHost.Position = UDim2.fromOffset(center.X, center.Y)
	end
end
local function invoke(callback: any, value: any, ...: any)
	if callback then
		task.spawn(callback, value, ...)
	end
end
local function finite(value: any): boolean
	return type(value) == "number" and value == value and math.abs(value) < math.huge
end
function Library:_Component(row: Frame): any
	local owner = self
	local component: any = { Row = row, _dead = false, _connections = {}, _tweens = {}, _tweenGoals = {} }
	function component:Connect(signal: any, fn: any)
		local connection = signal:Connect(fn)
		table.insert(self._connections, connection)
		return connection
	end
	function component:Tween(instance: Instance, duration: number, goals: { [string]: any }, instant: boolean?)
		self._tweenGoals[instance] = goals
		goals = resolveGoals(instance, goals)
		local previous = self._tweens[instance]
		if previous then
			previous:Cancel()
			previous:Destroy()
		end
		self._tweens[instance] = nil
		if instant or owner:_ReducedMotion() then
			for key, value in goals do
				(instance :: any)[key] = value
			end
		else
			local tween = TweenService:Create(
				instance,
				TweenInfo.new(duration, Theme.Motion.EasingStyle, Theme.Motion.EasingDirection),
				goals
			)
			self._tweens[instance] = tween
			tween:Play()
		end
	end
	function component:Destroy()
		if self._dead then
			return
		end
		self._dead = true
		if self.Colorpicker then
			self.Colorpicker:Destroy()
		end
		if self.OptionsPanel then
			if owner._toggleOptions == self or owner._closingToggleOptions == self then
				owner:_CloseToggleOptions(true)
			end
			for _, child in owner._components do
				if not child._dead and child.Row:IsDescendantOf(self.OptionsPanel) then
					child:Destroy()
				end
			end
			owner:_CancelMotionTree(self.OptionsPanel)
			self.OptionsPanel:Destroy()
		end
		if owner._openDropdown and owner._openDropdown.Owner == self then
			owner:_CloseDropdown()
		end
		if owner._sliderDrag and owner._sliderDrag.Owner == self then
			owner:_CancelSlider()
		end
		for _, connection in self._connections do
			connection:Disconnect()
		end
		for _, tween in self._tweens do
			tween:Cancel()
			tween:Destroy()
		end
		table.clear(self._connections)
		table.clear(self._tweens)
		table.clear(self._tweenGoals)
		row:Destroy()
	end
	component:Connect(row.Destroying, function()
		component:Destroy()
	end)
	table.insert(self._components, component)
	return component
end
function Library:_Row(parent: Instance, name: string, height: number): Frame
	assert(not self._destroyed, "Window destroyed")
	assert(
		parent:IsA("GuiObject")
			and (
				parent:IsDescendantOf(self.Window)
				or (self.SettingsPanel and parent:IsDescendantOf(self.SettingsPanel))
				or (self.OptionsLayer and parent:IsDescendantOf(self.OptionsLayer))
				or (self._hud and self._hud.menu and parent:IsDescendantOf(self._hud.menu.layer))
			),
		"Control parent must belong to this window"
	)
	local row = frame(name, parent, UDim2.new(1, 0, 0, height))
	local order = parent:GetAttribute("NextLayoutOrder") or 0
	row.LayoutOrder = order
	parent:SetAttribute("NextLayoutOrder", order + 1)
	return row
end
function Library:CreateGroup(config: {
	icon: (number | string)?,
	parent: Instance,
	title: string,
}): Frame
	assert(type(config) == "table", "CreateGroup expects a configuration table")
	local parent, titleText = config.parent, config.title
	local icon = resolveIcon(config.icon)
	local group = self:_Row(parent, "Group", 0)
	group:SetAttribute("ConfigScope", titleText)
	group.AutomaticSize = Enum.AutomaticSize.Y
	paint(group, "BackgroundColor3", "Group")
	self:_TintSurface(group, "Group")
	corner(group, Theme.Radius.Group)
	stroke(group, "GroupBorder")
	list(group, 0)
	local dimensions = self.Compact and Theme.Mobile or Theme.Sizes
	local header = frame("Header", group, UDim2.new(1, 0, 0, dimensions.GroupHeaderHeight))
	header.LayoutOrder = 1
	local title = label(
		header,
		"Title",
		titleText,
		11,
		"Text",
		UDim2.new(1, -2 * dimensions.GroupPaddingX, 1, 0),
		UDim2.fromOffset(dimensions.GroupPaddingX, 0)
	)
	title.Font = Enum.Font.GothamMedium
	addIcon(title, icon, "Text")
	local body = frame("Body", group, UDim2.new(1, 0, 0, 0))
	body.LayoutOrder = 2
	body.AutomaticSize = Enum.AutomaticSize.Y
	local padding = create("UIPadding", {
		Parent = body,
		PaddingLeft = UDim.new(0, dimensions.GroupPaddingX),
		PaddingRight = UDim.new(0, dimensions.GroupPaddingX),
		PaddingTop = UDim.new(0, dimensions.GroupPaddingTop),
		PaddingBottom = UDim.new(0, dimensions.GroupPaddingBottom),
	})
	local bodyLayout = list(body, dimensions.ControlGap)
	table.insert(self._groups, { Frame = group, Header = header, Padding = padding, Layout = bodyLayout })
	return body
end
local function guiScale(instance: any): number
	local scale = 1
	while instance and instance:IsA("GuiObject") do
		for _, child in instance:GetChildren() do
			if child.ClassName == "UIScale" then
				scale *= child.Scale
			end
		end
		instance = instance.Parent
	end
	return math.max(scale, 0.001)
end
function Library:_AttachTag(component: any, config: any)
	local text = config.tag
	if text == nil then
		return
	end
	assert(type(text) == "string" and #text > 0 and #text <= 64, "Control tag must be a string from 1 to 64 bytes")
	local row = component.Row
	local caption = row:FindFirstChild("Label")
	assert(caption, "Control tag requires a title")
	local tag = label(row, "Tag", text, 9, "Danger", UDim2.fromOffset(0, 22))
	tag.TextTruncate = Enum.TextTruncate.None
	tag.TextXAlignment = Enum.TextXAlignment.Center
	tag.BackgroundTransparency = 0.9
	paint(tag, "BackgroundColor3", "Danger")
	corner(tag, 4)
	component.Tag = tag
	local resize = component.Resize
	local resizing = false
	component.Resize = function()
		if component._dead or resizing then
			return
		end
		resizing = true
		local scale = guiScale(tag)
		local width = math.ceil(tag.TextBounds.X / scale) + 20
		tag.Size = UDim2.fromOffset(width, 22)
		if resize then
			resize()
		end
		local size = caption.Size
		local available = math.max(0, caption.Parent.AbsoluteSize.X / scale * size.X.Scale + size.X.Offset)
		tag.AnchorPoint = Vector2.new(0, 0.5)
		tag.Position = UDim2.new(
			caption.Position.X.Scale,
			caption.Position.X.Offset + math.min(caption.TextBounds.X / scale, available) + 8,
			caption.Position.Y.Scale + size.Y.Scale / 2,
			caption.Position.Y.Offset + size.Y.Offset / 2
		)
		resizing = false
	end
	local function refresh()
		component.Resize()
	end
	component:Connect(tag:GetPropertyChangedSignal("TextBounds"), refresh)
	component:Connect(tag:GetPropertyChangedSignal("AbsoluteSize"), refresh)
	component:Connect(caption:GetPropertyChangedSignal("TextBounds"), refresh)
	component:Connect(caption:GetPropertyChangedSignal("AbsoluteSize"), refresh)
	component.Resize()
end
function Library:_Describe(component: any, config: any)
	local text = config.description
	if text == nil or text == "" then
		return
	end
	assert(type(text) == "string" and #text <= 2048, "Control description must be a string up to 2048 bytes")
	local row = component.Row
	row.AutomaticSize = Enum.AutomaticSize.Y
	local originalSize = row.Size
	local body = frame("ControlBody", row, originalSize)
	for _, child in row:GetChildren() do
		if child ~= body and child:IsA("GuiObject") then
			child.Parent = body
		end
	end
	local description = label(row, "Description", text, 10, "TextMuted", UDim2.new(1, 0, 0, 0))
	description.AutomaticSize = Enum.AutomaticSize.Y
	description.TextWrapped = true
	description.TextTruncate = Enum.TextTruncate.None
	component.Description = description
	local resize = component.Resize
	local resizing = false
	component.Resize = function()
		if component._dead or resizing then
			return
		end
		resizing = true
		if resize then
			resize()
		else
			row.Size = originalSize
		end
		local size = row.Size
		body.Size = UDim2.new(1, 0, size.Y.Scale, size.Y.Offset)
		description.Position = UDim2.new(0, 0, size.Y.Scale, size.Y.Offset + 3)
		resizing = false
	end
	component.Resize()
end
local validateColorpicker
function Library:CreateToggle(config: {
	tag: string?,
	description: string?,
	flag: string?,
	persist: boolean?,
	parent: Instance,
	text: string,
	default: boolean,
	callback: any,
	options: any,
	colorpicker: any?,
}): any
	assert(type(config) == "table", "CreateToggle expects a configuration table")
	if config.colorpicker ~= nil then
		validateColorpicker(config.colorpicker)
	end
	local window = self
	local parent, text, defaultState, callback = config.parent, config.text, config.default, config.callback
	assert(type(defaultState) == "boolean", "Toggle default must be boolean")
	assert(callback == nil or type(callback) == "function", "Callback must be a function")
	assert(
		config.options == nil or config.options == true or type(config.options) == "function",
		"Toggle options must be true or a function"
	)
	local row = self:_Row(parent, "ToggleRow", Theme.Sizes.ToggleRowHeight)
	local caption = label(row, "Label", text, 12, "Text", UDim2.new(1, -55, 1, 0))
	local button = create("TextButton", {
		Name = "ToggleButton",
		Parent = row,
		Size = UDim2.fromOffset(29, 16),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.fromScale(1, 0.5),
		BackgroundColor3 = "Control",
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	})
	create("UICorner", { Parent = button, CornerRadius = UDim.new(1, 0) })
	local knob = frame("Knob", button, UDim2.fromOffset(10, 10), UDim2.new(0, 3, 0.5, 0))
	knob.AnchorPoint = Vector2.new(0, 0.5)
	paint(knob, "BackgroundColor3", "ToggleKnobOff")
	knob.BackgroundTransparency = 0
	create("UICorner", { Parent = knob, CornerRadius = UDim.new(1, 0) })
	local component = self:_Component(row)
	component.Button = button
	component.Knob = knob
	component.Value = defaultState
	component.OverviewToggle = text
	local owner = self
	function component:Set(value: boolean, notify: boolean?, instant: boolean?)
		assert(type(value) == "boolean", "Toggle value must be boolean")
		if self._dead then
			return
		end
		local changed = self.Value ~= value
		self.Value = value
		row:SetAttribute("Value", value)
		local dimensions = owner.Compact and Theme.Mobile or Theme.Sizes
		self:Tween(button, 0.15, { BackgroundColor3 = value and "ToggleOn" or "ToggleOff" }, instant)
		self:Tween(knob, 0.15, {
			BackgroundColor3 = value and "ToggleKnobOn" or "ToggleKnobOff",
			Position = value and UDim2.new(1, -dimensions.ToggleKnobSize - 4, 0.5, 0) or UDim2.new(0, 4, 0.5, 0),
		}, instant)
		if changed and notify then
			window:_ControlChanged(component)
			invoke(callback, value)
		end
	end
	component.Resize = function()
		local dimensions = self.Compact and Theme.Mobile or Theme.Sizes
		row.Size = UDim2.new(1, 0, 0, dimensions.ToggleRowHeight)
		button.Size = UDim2.fromOffset(dimensions.ToggleWidth, dimensions.ToggleHeight)
		knob.Size = UDim2.fromOffset(dimensions.ToggleKnobSize, dimensions.ToggleKnobSize)
		caption.Size = UDim2.new(
			1,
			-dimensions.ToggleWidth
				- (component.OptionsButton and 46 or 13)
				- (component.Colorpicker and not component.Colorpicker._dead and 37 or 0)
				- (component.Tag and component.Tag.Size.X.Offset + 8 or 0),
			1,
			0
		)
		if component.OptionsButton then
			component.OptionsButton.Position = UDim2.new(
				1,
				-dimensions.ToggleWidth - 8 - (component.Colorpicker and not component.Colorpicker._dead and 37 or 0),
				0.5,
				0
			)
		end
		component:Set(component.Value, false, true)
	end
	component:Connect(button.Activated, function()
		if window._hud and window._hud.menu and window._hud.menu.control == component then
			return
		end
		component:Set(not component.Value, true)
	end)
	component.Resize()
	self:_RegisterConfig(component, config, "toggle")
	if config.options then
		self:_CreateControlOptions(component, config, config.options)
		component.Resize()
	end
	if config.colorpicker then
		local pickerConfig = table.clone(config.colorpicker)
		pickerConfig.parent = row
		pickerConfig.text = text .. "/Color"
		if config.persist == false then
			pickerConfig.persist = false
		end
		local ok, picker = pcall(function()
			return self:CreateColorpicker(pickerConfig)
		end)
		if not ok then
			component:Destroy()
			error(picker, 0)
		end
		component.Colorpicker = picker
		picker.Row:FindFirstChild("Label").Visible = false
		picker.Row.AnchorPoint = Vector2.new(1, 0.5)
		picker.Resize = function()
			local dimensions = self.Compact and Theme.Mobile or Theme.Sizes
			picker.Row.Size = UDim2.fromOffset(29, 22)
			picker.Row.Position = UDim2.new(1, -dimensions.ToggleWidth - 8, 0.5, 0)
		end
		picker.Resize()
		component.Resize()
	end
	self:_AttachTag(component, config)
	self:_Describe(component, config)
	return component
end
function Library:_CloseToggleOptions(instant: boolean?)
	local component = self._toggleOptions or (instant and self._closingToggleOptions)
	if not component then
		return
	end
	self._toggleOptions = nil
	self._closingToggleOptions = component
	self:_CloseDropdown(true)
	self:_CancelSlider()
	local panel = component.OptionsPanel
	local focused = UserInputService:GetFocusedTextBox()
	if focused and focused:IsDescendantOf(panel) then
		focused:ReleaseFocus()
	end
	component.OptionsButton:SetAttribute("Expanded", false)
	local function finish()
		if self._closingToggleOptions == component then
			self._closingToggleOptions = nil
		end
		panel.Visible = false
		if not self._toggleOptions then
			self.OptionsLayer.Visible = false
		end
	end
	if instant then
		self:_CancelMotionTree(panel)
		panel.GroupTransparency = 1
		finish()
	else
		self:_Animate(
			panel,
			Theme.Motion.Exit,
			{ GroupTransparency = 1, Position = panel.Position + UDim2.fromOffset(0, 6) },
			finish
		)
	end
end
function Library:_PositionToggleOptions(component: any)
	local size, margin = self.Root.AbsoluteSize, Theme.Sizes.ViewportMargin
	local height = component.OptionsHeight or Theme.Sizes.ToggleOptionsHeight
	local scale =
		math.min(self.Scale.Scale, math.max(1, size.X - margin * 2) / 320, math.max(1, size.Y - margin * 2) / height)
	component.OptionsScale.Scale = scale
	component.OptionsPanel.Size = UDim2.fromOffset(320, height)
	local position = component.OptionsButton.AbsolutePosition - self.Root.AbsolutePosition
	local width = 320 * scale
	height *= scale
	local y = position.Y + component.OptionsButton.AbsoluteSize.Y + 6
	if y + height > size.Y - margin then
		y = position.Y - height - 6
	end
	component.OptionsPanel.Position = UDim2.fromOffset(
		math.clamp(
			position.X + component.OptionsButton.AbsoluteSize.X - width,
			margin,
			math.max(margin, size.X - width - margin)
		),
		math.clamp(y, margin, math.max(margin, size.Y - height - margin))
	)
end
function Library:_OpenToggleOptions(component: any)
	if component._dead or self._destroyed or not self._visible or self._popup or self.ModalLayer.Visible then
		return
	end
	if self._toggleOptions == component then
		self:_CloseToggleOptions()
		return
	end
	self:_CloseToggleOptions(true)
	if not (self.SettingsPanel and component.Row:IsDescendantOf(self.SettingsPanel)) then
		self:_CloseAccountSettings(true)
	end
	self:_CloseDropdown(true)
	self:_CancelSlider()
	self:_PositionToggleOptions(component)
	self._toggleOptions = component
	self.OptionsLayer.Visible = true
	component.OptionsPanel.Visible = true
	component.OptionsButton:SetAttribute("Expanded", true)
	self:_EnterPopover(component.OptionsPanel)
end
function Library:_CreateControlOptions(component: any, config: any, builder: any)
	if not self.OptionsDismiss then
		self.OptionsDismiss = create("TextButton", {
			Name = "DismissOptions",
			Parent = self.OptionsLayer,
			Size = UDim2.fromScale(1, 1),
			Text = "",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			ZIndex = 1,
		})
		self:_Connect(self.OptionsDismiss.Activated, function()
			self:_CloseToggleOptions()
		end)
	end
	local button = create("TextButton", {
		Name = "OptionsButton",
		Parent = component.Row,
		Size = UDim2.fromOffset(26, 26),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = "Control",
		BackgroundTransparency = 0.55,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	})
	corner(button, Theme.Radius.Control)
	local dots = {}
	for index = 1, 3 do
		local dot = frame("Dot", button, UDim2.fromOffset(3, 3), UDim2.new(0.5, (index - 2) * 6, 0.5, 0))
		dot.AnchorPoint = Vector2.new(0, 0)
		paint(dot, "BackgroundColor3", "TextSecondary")
		dot.BackgroundTransparency = 0
		create("UICorner", { Parent = dot, CornerRadius = UDim.new(1, 0) })
		dots[index] = dot
	end
	local function layoutDots()
		if component._dead then
			return
		end
		local size, position = button.AbsoluteSize, button.AbsolutePosition
		if size.X <= 0 or size.Y <= 0 then
			return
		end
		local scale = math.min(size.X, size.Y) / 26
		local diameter = math.max(1, math.round(3 * scale))
		local step = math.max(diameter + 1, math.round(6 * scale))
		local centerX = math.round(position.X + (size.X - diameter) / 2)
		local top = math.round(position.Y + (size.Y - diameter) / 2)
		for index, dot in ipairs(dots) do
			dot.Size = UDim2.fromScale(diameter / size.X, diameter / size.Y)
			dot.Position =
				UDim2.fromScale((centerX + (index - 2) * step - position.X) / size.X, (top - position.Y) / size.Y)
		end
	end
	component:Connect(button:GetPropertyChangedSignal("AbsolutePosition"), layoutDots)
	component:Connect(button:GetPropertyChangedSignal("AbsoluteSize"), layoutDots)
	layoutDots()
	component.OptionsButton = button
	self:_BindClickFeedback(component, button)
	component:Connect(button.MouseEnter, function()
		component:Tween(button, 0.12, { BackgroundTransparency = 0.1 })
	end)
	component:Connect(button.MouseLeave, function()
		component:Tween(button, 0.16, { BackgroundTransparency = 0.55 })
	end)
	component:Connect(button.Activated, function()
		self:_OpenToggleOptions(component)
	end)
	local panel = create("CanvasGroup", {
		Name = "ToggleOptions",
		Parent = self.OptionsLayer,
		Size = UDim2.fromOffset(320, Theme.Sizes.ToggleOptionsHeight),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 2,
		GroupTransparency = 1,
		Visible = false,
	})
	component.OptionsPanel = panel
	component.OptionsScale = create("UIScale", {
		Parent = panel,
		Scale = self.Scale.Scale,
	})
	panel:SetAttribute("ConfigScope", (component.ConfigKey or config.text) .. "/Options")
	if config.persist == false or (self.Configuration and not component.ConfigKey) then
		panel:SetAttribute("ConfigExcluded", true)
	end
	local surface = frame("Surface", panel, UDim2.fromScale(1, 1))
	paint(surface, "BackgroundColor3", "Popover")
	surface.BackgroundTransparency = 0
	corner(surface, Theme.Radius.Group)
	stroke(surface, "DropdownBorder")
	label(surface, "Title", config.text, 13, "Text", UDim2.new(1, -32, 0, 28), UDim2.fromOffset(16, 12))
	local body = create("ScrollingFrame", {
		Name = "OptionsContent",
		Parent = surface,
		Size = UDim2.new(1, -32, 1, -56),
		Position = UDim2.fromOffset(16, 48),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = "Border",
		ClipsDescendants = true,
	})
	if component.Trigger then
		component.OptionsBody = body
	else
		component.Options = body
	end
	list(body, 8)
	create("UIPadding", { Parent = body, PaddingBottom = UDim.new(0, 8), PaddingRight = UDim.new(0, 4) })
	if type(builder) == "function" then
		local ok, issue = pcall(builder, body)
		if not ok then
			component:Destroy()
			error(issue, 0)
		end
	end
end
local function keyName(value: any): string
	if typeof(value) == "EnumItem" and value.EnumType == Enum.KeyCode then
		value = value.Name
	end
	assert(type(value) == "string", "Keybind value must be a key name")
	if value == "None" then
		return value
	end
	local ok, key = pcall(function()
		return Enum.KeyCode[value]
	end)
	assert(
		ok and typeof(key) == "EnumItem" and key.EnumType == Enum.KeyCode and key ~= Enum.KeyCode.Unknown,
		"Unknown key name: " .. value
	)
	return value
end
local Overlays = {}
local function copyValue(value)
	return if type(value) == "table" then table.clone(value) else value
end

local function sameValue(a, b)
	if type(a) ~= "table" or type(b) ~= "table" then
		return a == b
	end
	if #a ~= #b then
		return false
	end
	for i, v in a do
		if b[i] ~= v then
			return false
		end
	end
	return true
end

local function localText(win, en, zh)
	return win:_Translate(en, zh)
end

local function surface(parent, name, width, height, radius)
	local panel = create("CanvasGroup", {
		Name = name,
		Parent = parent,
		Size = UDim2.fromOffset(width, height),
		Position = UDim2.new(),
		BorderSizePixel = 0,
		GroupTransparency = 0,
	})
	panel.BackgroundTransparency = 0
	paint(panel, "BackgroundColor3", "Popover")
	corner(panel, radius or Theme.Radius.Group)
	stroke(panel, "DropdownBorder")
	return panel
end

local function action(parent, name, text, x, y, width, role)
	local button = create("TextButton", {
		Parent = parent,
		Name = name,
		Text = text,
		Font = Enum.Font.GothamMedium,
		TextSize = 10 * Theme.Sizes.FontScale,
		TextColor3 = role or "Text",
		BackgroundColor3 = "Control",
		Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(width, 28),
		BorderSizePixel = 0,
		AutoButtonColor = false,
	})
	corner(button, Theme.Radius.Control)
	return button
end

local keyMetrics = game:GetService("TextService")
local keyRowHeight, keyGap = 46, 0
local overlayHeight = 34
local metricUnits = { FPS = "FPS", Ping = "ms" }
local metricSamples = { Date = "WWW,00,0000", Time = "00:00:00", FPS = "0000", Ping = "0000" }

local function keyWidth(text, size, font)
	local pixels = math.ceil(size * Theme.Sizes.FontScale)
	if not keyMetrics then
		return #text * pixels
	end
	return math.ceil(
		keyMetrics:GetTextSize(text, pixels, font or Enum.Font.GothamMedium, Vector2.new(1000000, 1000000)).X
	) + 2
end

local function keyValue(control)
	if control.BindKind == "toggle" then
		return "", 40
	end
	if control.BindKind == "dropdown" then
		local text = control.Trigger:FindFirstChild("SelectedText").Text:gsub("[%c]+", " ")
		return text, keyWidth(text, 9) + 28
	end
	local text = if control.BindKind == "slider" then control.ValueInput.Text else tostring(control.Value)
	text = text:gsub("[%c]+", " ")
	return text, math.max(12, keyWidth(text, 9))
end

local function drawBindingValue(row, control, text, width)
	local value = control.Value
	if control.BindKind == "toggle" then
		local track = frame("ToggleButton", row, UDim2.fromOffset(40, 22), UDim2.new(1, -48, 0.5, -11))
		track.BackgroundTransparency = 0
		paint(track, "BackgroundColor3", if value then "ToggleOn" else "ToggleOff")
		corner(track, 11)
		local knob = frame("Knob", track, UDim2.fromOffset(14, 14), UDim2.fromOffset(if value then 22 else 4, 4))
		knob.BackgroundTransparency = 0
		paint(knob, "BackgroundColor3", if value then "ToggleKnobOn" else "ToggleKnobOff")
		corner(knob, 7)
	elseif control.BindKind == "dropdown" then
		local trigger = frame("Trigger", row, UDim2.fromOffset(width, 24), UDim2.new(1, -width - 8, 0.5, -12))
		trigger.BackgroundTransparency = Theme.Transparency.Dropdown
		paint(trigger, "BackgroundColor3", "Dropdown")
		corner(trigger, Theme.Radius.Control)
		stroke(trigger, "DropdownBorder")
		local id = if not control.Multiple then value elseif #value == 1 then value[1] else nil
		label(
			trigger,
			"SelectedText",
			text,
			9,
			(id and control.OptionColors[id]) or "DropdownText",
			UDim2.new(1, -28, 1, 0),
			UDim2.fromOffset(7, 0)
		)
		for i, angle in { 45, -45 } do
			local arrow =
				frame("Arrow" .. i, trigger, UDim2.fromOffset(6, 1), UDim2.new(1, if i == 1 then -16 else -12, 0.5, 0))
			arrow.Rotation = angle
			arrow.BackgroundTransparency = 0
			paint(arrow, "BackgroundColor3", "TextMuted")
		end
	else
		local detail = label(
			row,
			"Value",
			text,
			9,
			"TextSecondary",
			UDim2.fromOffset(width, keyRowHeight),
			UDim2.new(1, -width - 8, 0, 0)
		)
		detail.TextXAlignment = Enum.TextXAlignment.Right
	end
end

local metricOrder = { "Date", "Time", "FPS", "Ping" }
local months = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" }

local function sampleDataPing(h)
	local stat = h.pingStat
	if not stat or not stat.Parent then
		local network = game:GetService("Stats"):FindFirstChild("Network")
		local server = network and network:FindFirstChild("ServerStatsItem")
		stat = server and server:FindFirstChild("Data Ping")
		h.pingStat = stat
	end
	if stat then
		return stat:GetValue()
	end
	return nil
end

local function readDataPing(h)
	local ok, ms = pcall(sampleDataPing, h)
	if not ok or not finite(ms) or ms < 0 then
		h.pingStat = nil
		return "--"
	end
	return tostring(math.round(ms))
end

local function updateClock(win, h)
	local now = os.time()
	if h.second == now and h.clockLanguage == win.Language then
		return
	end
	h.second, h.clockLanguage = now, win.Language
	local t
	if DateTime then
		local stamp = DateTime.fromUnixTimestamp(now):ToLocalTime()
		t = {
			year = stamp.Year,
			month = stamp.Month,
			day = stamp.Day,
			hour = stamp.Hour,
			min = stamp.Minute,
			sec = stamp.Second,
		}
	else
		t = os.date("*t", now)
	end
	local chinese = baseLocale(win.Language) == "zh"
	h.date = if chinese
		then string.format("%04d,%02d,%02d", t.year, t.month, t.day)
		else string.format("%s,%02d,%04d", months[t.month], t.day, t.year)
	h.time = string.format("%02d:%02d:%02d", t.hour, t.min, t.sec)
end

local function bounds(win, panel)
	local size = win.Root.AbsoluteSize
	local w, height = panel.Size.X.Offset, panel.Size.Y.Offset
	local scale = math.min(Theme.Sizes.UIScale, math.max(1, size.X - 16) / w, math.max(1, size.Y - 16) / height)
	return scale, math.max(0, size.X - w * scale - 16), math.max(0, size.Y - height * scale - 16)
end

local function place(win, panel, visible)
	local h = win._hud
	local state = h.panels[panel]
	local scale, x, y = bounds(win, panel)
	local pos = h.positions[panel.Name]
	local px = if pos then x * pos.x elseif panel == h.bar then math.max(0, x - 8) else math.min(16, x)
	local py = if pos then y * pos.y elseif panel == h.bar then math.min(8, y) else y / 2
	panel.Position = UDim2.fromOffset(8 + px, 8 + py)
	if state.visible == visible then
		if not visible then
			state.zoom.Scale = scale
		elseif state.scale ~= scale then
			win:_Animate(state.zoom, Theme.Motion.Fast, { Scale = scale })
		end
		state.scale = scale
		return
	end
	state.visible, state.scale = visible, scale
	if visible then
		if not panel.Visible then
			panel.GroupTransparency = 1
			state.zoom.Scale = scale * 0.94
		end
		panel.Visible = true
	end
	win:_Animate(state.zoom, Theme.Motion.Enter, { Scale = if visible then scale else scale * 0.94 })
	win:_Animate(
		panel,
		if visible then Theme.Motion.Enter else Theme.Motion.Exit,
		{ GroupTransparency = if visible then 0 else 1 },
		function()
			if not state.visible then
				panel.Visible = false
			end
		end
	)
end

local function finishDrag(win)
	local h = win._hud
	local drag = h.drag
	if not drag then
		return
	end
	h.drag = nil
	win:_Animate(h.panels[drag.panel].dragOutline, Theme.Motion.Release, { Transparency = 1 })
	if drag.panel == h.keys and h.pendingSize then
		h.keys.Size, h.pendingSize = h.pendingSize, nil
		place(win, h.keys, true)
	end
	if drag.target then
		local _, x, y = bounds(win, drag.panel)
		drag.target = Vector2.new(math.clamp(drag.target.X, 0, x), math.clamp(drag.target.Y, 0, y))
		win:_Animate(
			drag.panel,
			Theme.Motion.Fast,
			{ Position = UDim2.fromOffset(8 + drag.target.X, 8 + drag.target.Y), GroupTransparency = 0 }
		)
		h.positions[drag.panel.Name] = { x = drag.target.X / math.max(1, x), y = drag.target.Y / math.max(1, y) }
		win:_ConfigurationChanged()
	end
end

local function draggable(win, panel, handle)
	local h = win._hud
	local zoom = create("UIScale", { Parent = panel, Scale = Theme.Sizes.UIScale })
	panel.Visible = false
	panel.ZIndex = Theme.Layers.Window + 1
	local outline = stroke(panel, "Accent")
	outline.Transparency = 1
	h.panels[panel] = { zoom = zoom, visible = false, scale = Theme.Sizes.UIScale, dragOutline = outline }
	win:_Connect(handle.InputBegan, function(input)
		if not win._visible or win._popup or h.menu or h.drag or not h.panels[panel].visible then
			return
		end
		local touch = input.UserInputType == Enum.UserInputType.Touch
		if not touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end
		-- Keep independent row transitions alive when the title starts moving.
		win:_CancelMotionTree(panel, true)
		win:_CancelMotionTree(zoom)
		panel.GroupTransparency = 0
		zoom.Scale = h.panels[panel].scale
		win:_Animate(outline, 0, { Transparency = 0.36 })
		h.drag = {
			panel = panel,
			input = input,
			touch = touch,
			start = input.Position,
			origin = Vector2.new(panel.Position.X.Offset - 8, panel.Position.Y.Offset - 8),
		}
	end)
end

function Library:_FinishOverlayDrag()
	if self._hud then
		finishDrag(self)
		self._hud.touch = nil
	end
end

local KeyDisplay = {
	LeftShift = "L Shift",
	RightShift = "R Shift",
	LeftControl = "L Ctrl",
	RightControl = "R Ctrl",
	LeftAlt = "L Alt",
	RightAlt = "R Alt",
	LeftMeta = "L Meta",
	RightMeta = "R Meta",
}

local function bindingRow(win, control, active, top)
	local h = win._hud
	local name = win:_Translate(control.BindName):gsub("[%c]+", " ")
	local key = KeyDisplay[active.key] or active.key
	local mode = if active.binding.hold then localText(win, "Hold", "按住") else localText(win, "Toggle", "切换")
	local text, valueWidth = keyValue(control)
	local keySize = math.clamp(keyWidth(key, 11, Enum.Font.GothamBold), 48, 110)
	local nameWidth = keyWidth(name, 11)
	local available = math.max(120, math.floor((win.Root.AbsoluteSize.X - 16) / Theme.Sizes.UIScale) - 48 - keySize)
	local minimum = if control.BindKind == "dropdown" then 60 else 40
	valueWidth = math.min(valueWidth, math.max(minimum, available - math.min(nameWidth, math.floor(available / 2))))
	nameWidth = math.min(nameWidth, available - valueWidth)
	local width = math.max(290, nameWidth + keySize + valueWidth + 48)
	local old = h.entries[control]
	if
		old
		and old.active == active
		and old.name == name
		and old.text == text
		and old.width == width
		and old.mode == mode
	then
		if old.top ~= top then
			old.top = top
			win:_Animate(old.row, Theme.Motion.Enter, { Position = UDim2.fromOffset(0, top), GroupTransparency = 0 })
		end
		return old.row
	end
	if old then
		win:_CancelMotionTree(old.row)
		old.row:Destroy()
	end
	local row = create("CanvasGroup", {
		Name = "Binding",
		Parent = h.keys,
		Size = UDim2.fromOffset(width, keyRowHeight),
		Position = UDim2.fromOffset(0, top),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	})
	local divider = frame("Divider", row, UDim2.new(1, -16, 0, 1), UDim2.fromOffset(8, 0))
	paint(divider, "BackgroundColor3", "Border")
	divider.BackgroundTransparency = 0.35
	local chip = frame("KeyCap", row, UDim2.fromOffset(keySize + 12, 28), UDim2.fromOffset(10, 9))
	chip.BackgroundTransparency = 0
	paint(chip, "BackgroundColor3", "Control")
	corner(chip, 5)
	stroke(chip, if active.binding.hold then "Accent" else "DropdownBorder").Transparency = 0.22
	local keyLabel = label(chip, "Key", key, 11, "Text", UDim2.new(1, -8, 1, 0), UDim2.fromOffset(4, 0))
	keyLabel.TextXAlignment = Enum.TextXAlignment.Center
	keyLabel.Font = Enum.Font.GothamBold
	label(
		row,
		"Name",
		name,
		11,
		"Text",
		UDim2.new(1, -keySize - valueWidth - 42, 0, 21),
		UDim2.fromOffset(keySize + 32, 4)
	)
	label(
		row,
		"Mode",
		mode,
		10,
		if active.binding.hold then "Accent" else "TextSecondary",
		UDim2.new(1, -keySize - valueWidth - 42, 0, 18),
		UDim2.fromOffset(keySize + 32, 24)
	)
	drawBindingValue(row, control, text, valueWidth)
	h.entries[control] = { row = row, active = active, name = name, text = text, width = width, top = top, mode = mode }
	row.GroupTransparency = 1
	win:_Animate(row, Theme.Motion.Enter, { GroupTransparency = 0 })
	return row
end

function Overlays.renderKeys(win)
	local h = win._hud
	if not h or win._destroying or win._destroyed then
		return
	end
	if h.drag and h.drag.panel == h.keys then
		finishDrag(win)
	end
	local shown = table.find(h.windows, "Keybind") ~= nil
	local width, height = h.titleWidth, overlayHeight
	local live = {}
	table.clear(h.rows)
	for _, control in h.controls do
		local active = control.RunningBind
		if not shown or not active or not active.binding.show or control._dead then
			continue
		end
		live[control] = true
		local row = bindingRow(win, control, active, height + keyGap)
		table.insert(h.rows, row)
		width = math.max(width, h.entries[control].width)
		height += keyRowHeight + keyGap
	end
	for control, entry in h.entries do
		if live[control] then
			continue
		end
		h.entries[control] = nil
		local row = entry.row
		win:_Animate(row, Theme.Motion.Exit, { GroupTransparency = 1 }, function()
			row:Destroy()
		end)
	end
	-- Keep outgoing rows inside the CanvasGroup until their fade finishes.
	h.keyCaption.Text = localText(win, "Keybind", "快捷键")
	h.keyCount.Text = tostring(#h.rows)
	h.keyEmpty.Visible = #h.rows == 0
	if #h.rows == 0 then
		h.keyEmpty.Text = localText(win, "No active bindings", "暂无运行中的绑键")
		height += 28
	end
	local target = UDim2.fromOffset(width, height)
	h.pendingSize = nil
	h.layoutVersion += 1
	local previous = h.keys.Size
	for _, row in h.rows do
		row.Size = UDim2.fromOffset(width, keyRowHeight)
	end
	h.keys.Size = UDim2.fromOffset(math.max(width, previous.X.Offset), math.max(height, previous.Y.Offset))
	place(win, h.keys, shown)
	if win:_ReducedMotion() then
		h.keys.Size = target
		place(win, h.keys, shown)
	elseif previous.X.Offset > width or previous.Y.Offset > height then
		local version = h.layoutVersion
		task.delay(Theme.Motion.Enter, function()
			if win._destroyed or win._destroying or version ~= h.layoutVersion then
				return
			end
			if h.drag and h.drag.panel == h.keys then
				h.pendingSize = target
				return
			end
			h.keys.Size = target
			place(win, h.keys, shown)
		end)
	end
end

function Overlays.watermark(win, dt)
	local h = win._hud
	if dt then
		if not finite(dt) or dt <= 0 then
			return
		end
		h.frames += 1
		h.elapsed += dt
		if h.elapsed < 1 - 1e-7 then
			return
		end
		h.fps = math.round(h.frames / h.elapsed)
		h.frames, h.elapsed, h.ping = 0, 0, nil
	end
	if win._overview and win._overview.active and win._visible and win.Gui.Enabled then
		h.ping = h.ping or readDataPing(h)
		win:_RefreshOverview()
	end
	if dt and not h.panels[h.bar].visible then
		return
	end
	local texts = {}
	for _, id in h.metrics do
		if id == "Date" or id == "Time" then
			updateClock(win, h)
			texts[id] = if id == "Date" then h.date else h.time
		elseif id == "FPS" then
			texts[id] = tostring(h.fps or "--")
		elseif id == "Ping" then
			h.ping = h.ping or readDataPing(h)
			texts[id] = h.ping
		end
	end
	for id, segment in h.segments do
		segment.Visible = texts[id] ~= nil
		if h.units[id] then
			h.units[id].Visible = segment.Visible
		end
		if texts[id] and segment.Text ~= texts[id] then
			segment.Text = texts[id]
		end
	end
	local cursor = h.brand.Position.X.Offset + h.brand.Size.X.Offset
	for index, id in ipairs(h.metrics) do
		local width = h.metricWidths[id]
		local divider = h.dividers[index]
		divider.Visible = true
		divider.Position = UDim2.fromOffset(cursor + 5, (overlayHeight - 12) / 2)
		local segment = h.segments[id]
		segment.Size = UDim2.fromOffset(width, overlayHeight)
		segment.Position = UDim2.fromOffset(cursor + 10, 0)
		cursor += 10 + width
		local unit = h.units[id]
		if unit then
			unit.Position = UDim2.fromOffset(cursor + 4, 0)
			cursor += 4 + unit.Size.X.Offset
		end
	end
	for index = #h.metrics + 1, #h.dividers do
		h.dividers[index].Visible = false
	end
	local width = cursor + 6
	if width ~= h.bar.Size.X.Offset then
		h.bar.Size = UDim2.fromOffset(width, overlayHeight)
		if not h.drag or h.drag.panel ~= h.bar then
			place(win, h.bar, true)
		end
	end
end

function Overlays.refresh(win)
	local h = win._hud
	if not h or win._destroying or win._destroyed then
		return
	end
	finishDrag(win)
	local show = #h.metrics > 0 and table.find(h.windows, "Watermark") ~= nil
	if show then
		Overlays.watermark(win)
	elseif not (win._overview and win._overview.active and win._visible and win.Gui.Enabled) then
		h.frames, h.elapsed, h.fps, h.ping = 0, 0, nil, nil
	end
	place(win, h.bar, show)
	Overlays.renderKeys(win)
end

local function discard(win, menu)
	if not menu then
		return
	end
	local h = win._hud
	if h.closing == menu then
		h.closing = nil
	end
	win:_CancelMotionTree(menu.layer)
	for _, editor in { menu.editor, menu.visibility } do
		local i = table.find(win._components, editor)
		if i then
			table.remove(win._components, i)
		end
		editor:Destroy()
	end
	menu.layer:Destroy()
end

function Overlays.close(win, replacing, instant)
	local h = win._hud
	if not h then
		return
	end
	discard(win, h.closing)
	local menu = h.menu
	if not menu then
		return
	end
	h.menu, h.capture = nil, nil
	if win._openDropdown and win._openDropdown.Owner == menu.editor then
		win:_CloseDropdown(true)
	end
	if instant or win._destroying or not menu.host then
		discard(win, menu)
		return
	end
	h.closing = menu
	menu.layer.ZIndex = Theme.Layers.Popover - 2
	menu.layer.Interactable = false
	if not replacing then
		win:_Animate(menu.zoom, Theme.Motion.Exit, { Scale = menu.scale * 0.95 })
	end
	win:_Animate(menu.host, Theme.Motion.Fast, { GroupTransparency = 1 }, function()
		if h.closing == menu then
			discard(win, menu)
		end
	end)
end

local function changed(win, control)
	if control.ConfigKey then
		win:_ConfigurationChanged()
	end
	Overlays.refresh(win)
end

local function release(win, control, key)
	local active = control.BindActive
	if not active or (key and active.key ~= key) then
		return
	end
	control.BindActive, control.RunningBind = nil, nil
	if not control._dead and sameValue(active.value, control.Value) then
		if not sameValue(active.previous, control.Value) then
			control:Set(copyValue(active.previous), true)
		end
	end
	Overlays.renderKeys(win)
end

local function updateBinding(win, control, b)
	if control.RunningBind and control.RunningBind.binding == b then
		release(win, control, nil)
		control.RunningBind = nil
	end
	changed(win, control)
end

function Overlays.open(win, control, index, all, point)
	local h = win._hud
	if win._destroyed or control._dead or not win._visible or win._popup then
		return
	end
	local previous = h.menu
	win:_CancelSlider()
	local anchor, anchorSize = control.Row.AbsolutePosition - win.Root.AbsolutePosition, control.Row.AbsoluteSize
	Overlays.close(win, previous ~= nil)
	win:_CloseDropdown(true)
	local layer = frame("BindingLayer", win.Root, UDim2.fromScale(1, 1))
	layer.ZIndex = Theme.Layers.Popover - 1
	layer:SetAttribute("ConfigExcluded", true)
	layer:SetAttribute("LocaleExcluded", true)
	local menu = { layer = layer, control = control, anchor = anchor, index = index }
	h.menu = menu
	local dismiss = action(layer, "DismissBindings", "", 0, 0, 1)
	dismiss.Size = UDim2.fromScale(1, 1)
	dismiss.BackgroundTransparency = 1
	dismiss.Activated:Connect(function()
		if h.menu == menu then
			Overlays.close(win)
		end
	end)
	local b = control.Binds[index]
	local options = {}
	local function entry(name, title, fn, role)
		table.insert(options, { name, title, fn, role })
	end
	for j, item in control.Binds do
		entry("Binding" .. j, (if item.key == "" then localText(win, "Unbound", "未绑定") else item.key), function()
			Overlays.open(win, control, j)
		end, if j == index then "Accent" else "Text")
	end
	entry("AddBinding", localText(win, "Add binding", "添加新按键"), function()
		local target = if control.BindKind == "toggle" then not control.Value else copyValue(control.Value)
		table.insert(control.Binds, { key = "", hold = false, value = target, show = true })
		changed(win, control)
		Overlays.open(win, control, #control.Binds)
	end, "Accent")
	local size, margin = win.Root.AbsoluteSize, Theme.Sizes.ViewportMargin
	local height = math.min(6, #options) * 32 + 38
	local scale =
		math.min(win.Scale.Scale, math.max(1, size.X - margin * 2) / 420, math.max(1, size.Y - margin * 2) / 236)
	local widthPx, heightPx, gap = 420 * scale, 236 * scale, Theme.Sizes.PopoverGap
	local x = anchor.X
	if x + widthPx > size.X - margin then
		x = anchor.X + anchorSize.X - widthPx
	end
	local y = anchor.Y + anchorSize.Y + gap
	if y + heightPx > size.Y - margin then
		y = anchor.Y - heightPx - gap
	end
	x = math.clamp(x, margin, math.max(margin, size.X - widthPx - margin))
	y = math.clamp(y, margin, math.max(margin, size.Y - heightPx - margin))
	local host = create("CanvasGroup", {
		Name = "BindingHost",
		Parent = layer,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromOffset(420, 236),
		Position = UDim2.fromOffset(x, y),
		GroupTransparency = if previous then 0 else 1,
	})
	menu.host, menu.scale, menu.height = host, scale, height
	host.ZIndex = 2
	menu.zoom = create("UIScale", { Parent = host, Scale = if previous then scale else scale * 0.95 })
	if not previous then
		win:_Animate(menu.zoom, Theme.Motion.Enter, { Scale = scale })
		win:_Animate(host, Theme.Motion.Enter, { GroupTransparency = 0 })
	end
	local first = surface(host, "BindingList", 166, if previous then previous.height else height)
	if previous and previous.height ~= height then
		win:_Animate(first, Theme.Motion.Fast, { Size = UDim2.fromOffset(166, height) })
	end
	first.Active = true
	local listTitle = label(
		first,
		"Heading",
		localText(win, "Bindings", "按键绑定"),
		10,
		"Text",
		UDim2.new(1, -24, 0, 26),
		UDim2.fromOffset(12, 3)
	)
	listTitle.Font = Enum.Font.GothamBold
	local scroll = create("ScrollingFrame", {
		Name = "Entries",
		Parent = first,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(8, 31),
		Size = UDim2.new(1, -16, 1, -38),
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = "Border",
		CanvasSize = UDim2.fromOffset(0, #options * 32),
	})
	for j, item in options do
		local button = action(scroll, item[1], item[2], 0, (j - 1) * 32, 148, item[4])
		button.TextTruncate = Enum.TextTruncate.AtEnd
		button.AutoButtonColor = false
		if j == index then
			paint(button, "BackgroundColor3", "TabSelected")
			stroke(button, "Accent").Transparency = 0.65
		end
		button.Activated:Connect(function()
			if h.menu == menu then
				item[3]()
			end
		end)
	end
	if not b then
		return
	end
	local second = surface(host, "BindingDetail", 246, 226)
	second.Position = UDim2.fromOffset(if previous and previous.index == index then 174 else 160, 0)
	second.GroupTransparency = 1
	win:_Animate(second, Theme.Motion.Enter, { GroupTransparency = 0, Position = UDim2.fromOffset(174, 0) })
	second.Active = true
	local function caption(en, zh, y)
		label(second, en, localText(win, en, zh), 12, "Text", UDim2.fromOffset(86, 28), UDim2.fromOffset(12, y))
	end
	caption("Key", "按键", 8)
	local unbound = localText(win, "Unbound", "未绑定")
	local key = action(
		second,
		"Capture",
		if b.key == "" then unbound else b.key,
		104,
		8,
		130,
		if b.key == "" then "TextMuted" else "Text"
	)
	local keyBorder = stroke(key, "DropdownBorder")
	local keyHelp = label(
		second,
		"CaptureHelp",
		localText(win, "Esc clears", "Esc 清空"),
		10,
		"TextSecondary",
		UDim2.fromOffset(130, 18),
		UDim2.fromOffset(104, 36)
	)
	keyHelp.Visible = false
	key.TextTruncate = Enum.TextTruncate.AtEnd
	key.Activated:Connect(function()
		if h.menu ~= menu then
			return
		end
		h.capture = { binding = b, button = key, border = keyBorder, help = keyHelp, unbound = unbound }
		keyHelp.Visible = true
		paint(keyBorder, "Color", "Accent")
		key.Text = localText(win, "Press key", "请按键")
		win:_Animate(key, Theme.Motion.Fast, { BackgroundColor3 = "Accent", TextColor3 = "OnAccent" })
	end)
	caption("Mode", "模式", 58)
	for j, title in { localText(win, "Toggle", "切换"), localText(win, "Hold", "按住") } do
		local hold = j == 2
		local button = action(
			second,
			"Mode" .. j,
			title,
			104 + (j - 1) * 66,
			58,
			64,
			if hold == b.hold then "Accent" else "TextSecondary"
		)
		button.TextSize = 19
		if hold == b.hold then
			paint(button, "BackgroundColor3", "TabSelected")
			stroke(button, "Accent").Transparency = 0.55
		end
		button.Activated:Connect(function()
			if h.menu ~= menu then
				return
			end
			b.hold = hold
			updateBinding(win, control, b)
			Overlays.open(win, control, index)
		end)
	end
	local slot = frame("Value", second, UDim2.fromOffset(222, 62), UDim2.fromOffset(12, 88))
	local cfg = {
		parent = slot,
		text = localText(win, "Target value", "目标值"),
		default = copyValue(b.value),
		persist = false,
		callback = function(value)
			if h.menu ~= menu then
				return
			end
			b.value = copyValue(value)
			updateBinding(win, control, b)
		end,
	}
	if control.BindKind == "toggle" then
		menu.editor = win:CreateToggle(cfg)
	elseif control.BindKind == "dropdown" then
		cfg.options, cfg.multiple, cfg.optionColors = control.Options, control.Multiple, control.OptionColors
		menu.editor = win:CreateDropdown(cfg)
	elseif control.BindKind == "slider" then
		cfg.min, cfg.max, cfg.step = control.Minimum, control.Maximum, control.Step
		cfg.suffix, cfg.valueLabels = control.BindSuffix, control.BindLabels
		menu.editor = win:CreateSlider(cfg)
	else
		cfg.maxLength, cfg.placeholder = control.MaxLength, ""
		menu.editor = win:CreateInput(cfg)
	end
	local visibility = frame("Visibility", second, UDim2.fromOffset(222, 44), UDim2.fromOffset(12, 143))
	menu.visibility = win:CreateToggle({
		parent = visibility,
		text = localText(win, "Visible", "可视"),
		default = b.show,
		persist = false,
		callback = function(value)
			if h.menu ~= menu then
				return
			end
			b.show = value
			changed(win, control)
		end,
	})
	action(second, "DeleteBinding", localText(win, "Delete", "删除"), 12, 188, 222, "Danger").Activated:Connect(
		function()
			if h.menu ~= menu then
				return
			end
			if control.RunningBind and control.RunningBind.binding == b then
				release(win, control, nil)
				control.RunningBind = nil
			end
			table.remove(control.Binds, index)
			changed(win, control)
			Overlays.open(win, control, 0)
		end
	)
end

local function exportBinds(control)
	if not control.Binds or #control.Binds == 0 then
		return nil
	end
	local result = {}
	for _, b in control.Binds do
		table.insert(result, { key = b.key, hold = b.hold, show = b.show, value = copyValue(b.value) })
	end
	return result
end

local function restoreBinds(win, control, entries)
	if not control.Binds then
		return
	end
	control.RunningBind, control.BindActive = nil, nil
	control.Binds = {}
	if type(entries) ~= "table" then
		return
	end
	for _, b in ipairs(entries) do
		if type(b) ~= "table" or type(b.key) ~= "string" or type(b.show) ~= "boolean" or type(b.hold) ~= "boolean" then
			continue
		end
		if b.key ~= "" and (b.key == "Escape" or b.key == "None" or not pcall(keyName, b.key)) then
			continue
		end
		if control.BindKind == "dropdown" and not control.Multiple and type(b.value) ~= "string" then
			continue
		end
		if win:_ValidateConfigValue(control, b.value) then
			table.insert(control.Binds, { key = b.key, hold = b.hold, show = b.show, value = copyValue(b.value) })
		end
	end
end

function Overlays.attach(win, control, config, kind)
	local h = win._hud
	if not h or not table.find({ "toggle", "dropdown", "slider", "input" }, kind) then
		return
	end
	control.Binds, control.BindName, control.BindKind = {}, config.text, kind
	control.BindDefault = copyValue(control.Value)
	control.BindSuffix, control.BindLabels = config.suffix, config.valueLabels
	table.insert(h.controls, control)
	local set = control.Set
	control.Set = function(self, ...)
		set(self, ...)
		local active = self.RunningBind
		if active and not sameValue(self.Value, active.value) then
			self.RunningBind, self.BindActive = nil, nil
			Overlays.renderKeys(win)
		end
	end
	control:Connect(control.Row.InputBegan, function(input)
		if not win._visible or win._popup or h.menu or win._destroyed then
			return
		end
		local point = Vector2.new(input.Position.X, input.Position.Y) - win.Root.AbsolutePosition
		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			Overlays.open(win, control, 0, false, point)
		elseif input.UserInputType == Enum.UserInputType.Touch then
			local touch = { input = input, start = input.Position }
			h.touch = touch
			task.delay(0.48, function()
				if h.touch ~= touch or control._dead or win._destroyed or not win._visible then
					return
				end
				h.touch = nil
				Overlays.open(win, control, 0, false, point)
			end)
		end
	end)
	local destroy = control.Destroy
	control.Destroy = function(self)
		if self._dead then
			return
		end
		destroy(self)
		if win._destroying or win._destroyed then
			return
		end
		if h.menu and h.menu.control == control then
			Overlays.close(win)
		end
		local pos = table.find(h.controls, control)
		if pos then
			table.remove(h.controls, pos)
		end
		Overlays.refresh(win)
	end
	if kind == "dropdown" then
		local refresh = control.Refresh
		control.Refresh = function(self, options, value)
			refresh(self, options, value)
			if h.menu and h.menu.control == self then
				Overlays.close(win)
			end
			self.BindActive, self.RunningBind = nil, nil
			self.BindDefault = copyValue(self.Value)
			for _, b in self.Binds do
				if self.Multiple then
					local selected = {}
					for _, id in self.Options do
						if table.find(b.value, id) then
							table.insert(selected, id)
						end
					end
					b.value = selected
				elseif not table.find(self.Options, b.value) then
					b.value = self.Value
				end
			end
			Overlays.refresh(win)
		end
	end
end

local function dispatch(win, input, processed)
	local h = win._hud
	if win._destroying or win._destroyed then
		return
	end
	local code = input.KeyCode
	if not code or code == Enum.KeyCode.Unknown or not code.Name then
		return
	end
	if h.capture then
		local capture = h.capture
		h.capture = nil
		win._keyCaptureInput = input
		capture.binding.key = if code == Enum.KeyCode.Escape then "" else code.Name
		capture.button.Text = if capture.binding.key == "" then capture.unbound else code.Name
		capture.help.Visible = false
		paint(capture.border, "Color", "DropdownBorder")
		win:_Animate(
			capture.button,
			Theme.Motion.Release,
			{ BackgroundColor3 = "Control", TextColor3 = if capture.binding.key == "" then "TextMuted" else "Text" }
		)
		updateBinding(win, h.menu.control, capture.binding)
		return
	end
	if processed or win._keyCaptureInput == input or win._popup or UserInputService:GetFocusedTextBox() then
		return
	end
	if h.menu and code == Enum.KeyCode.Escape then
		Overlays.close(win)
		return
	end
	if h.down[code.Name] then
		return
	end
	local dirty = false
	for _, control in table.clone(h.controls) do
		if control._dead then
			continue
		end
		for _, b in control.Binds do
			if b.key ~= code.Name then
				continue
			end
			h.down[code.Name] = true
			release(win, control, nil)
			local current, target = copyValue(control.Value), copyValue(b.value)
			local active = control.RunningBind
			if active and active.binding == b then
				control.RunningBind = nil
				target = active.previous
			else
				-- A restored toggle may already equal its saved target on the first press.
				if not b.hold and sameValue(current, target) then
					if control.BindKind == "toggle" then
						target = not current
					elseif control.BindKind == "dropdown" and not control.Multiple then
						target = if control.Options[1] == current
							then control.Options[2] or current
							else control.Options[1]
					else
						target = copyValue(control.BindDefault)
					end
				end
				local running = { binding = b, key = b.key, previous = current, value = target }
				control.RunningBind = running
				if b.hold then
					control.BindActive = running
				end
			end
			if not sameValue(current, target) then
				control:Set(target, true)
			end
			dirty = true
			break
		end
	end
	if dirty then
		Overlays.renderKeys(win)
	end
end

function Library:_CloseBindings()
	Overlays.close(self, false, true)
end

function Library:_ReleaseBindings()
	local h = self._hud
	if not h then
		return
	end
	self._keyCaptureInput = nil
	table.clear(h.down)
	for _, control in table.clone(h.controls) do
		release(self, control, nil)
	end
end

function Library:_InitOverlays()
	local h = {
		controls = {},
		rows = {},
		windows = {},
		metrics = table.clone(metricOrder),
		down = {},
		frames = 0,
		elapsed = 0,
	}
	self._hud = h
	h.bar = surface(self.Root, "Watermark", 1, overlayHeight, 10)
	h.bar.BackgroundTransparency = 0.08
	h.panels, h.positions = {}, {}
	h.bar:SetAttribute("LocaleExcluded", true)
	h.brand =
		frame("Brand", h.bar, UDim2.fromOffset(keyWidth("Lunar", 10) + 24, overlayHeight), UDim2.fromOffset(10, 0))
	create("ImageLabel", {
		Name = "LunarMark",
		Parent = h.brand,
		Size = UDim2.fromOffset(14, 14),
		Position = UDim2.new(0, 0, 0.5, -7),
		BackgroundTransparency = 1,
		Image = LunarLogo,
		ScaleType = Enum.ScaleType.Fit,
	})
	local brandText = label(h.brand, "Caption", "Lunar", 10, "Text", UDim2.new(1, -18, 1, 0), UDim2.fromOffset(18, 0))
	brandText.Font = Enum.Font.GothamBold
	h.segments, h.dividers, h.units, h.metricWidths = {}, {}, {}, {}
	for _, id in metricOrder do
		local segment = label(h.bar, "Metric_" .. id, "", 11, "Text", UDim2.fromOffset(1, overlayHeight))
		segment.TextXAlignment = Enum.TextXAlignment.Right
		segment.TextTruncate = Enum.TextTruncate.AtEnd
		segment.Visible = false
		segment.Font = Enum.Font.GothamBold
		h.segments[id] = segment
		h.metricWidths[id] = keyWidth(metricSamples[id], 11, Enum.Font.GothamBold) + 3
		if metricUnits[id] then
			local unit = metricUnits[id]
			h.units[id] = label(
				h.bar,
				"Unit_" .. id,
				unit,
				10,
				"TextSecondary",
				UDim2.fromOffset(keyWidth(unit, 10), overlayHeight)
			)
			h.units[id].Visible = false
		end
	end
	for index = 1, #metricOrder do
		local divider = frame("Divider" .. index, h.bar, UDim2.fromOffset(1, 12))
		divider.BackgroundTransparency = 0
		paint(divider, "BackgroundColor3", "Border")
		divider.Visible = false
		h.dividers[index] = divider
	end
	h.titleWidth = 216
	h.keys = surface(self.Root, "Keybind", h.titleWidth, overlayHeight, 10)
	h.keys.BackgroundTransparency = 0.1
	h.keys:SetAttribute("LocaleExcluded", true)
	h.entries, h.layoutVersion = {}, 0
	h.title = frame("Title", h.keys, UDim2.new(1, 0, 0, overlayHeight))
	h.title.Active = true
	local keyboard = frame("Keyboard", h.title, UDim2.fromOffset(18, 12), UDim2.new(0, 11, 0.5, -6))
	corner(keyboard, 3)
	stroke(keyboard, "Accent")
	for index = 1, 3 do
		local key = frame("Key", keyboard, UDim2.fromOffset(2, 2), UDim2.fromOffset(index * 4 - 1, 3))
		paint(key, "BackgroundColor3", "Accent")
		key.BackgroundTransparency = 0
	end
	local space = frame("Space", keyboard, UDim2.fromOffset(10, 2), UDim2.fromOffset(4, 7))
	paint(space, "BackgroundColor3", "Accent")
	space.BackgroundTransparency = 0
	h.keyCaption = label(h.title, "Caption", "Keybind", 10, "Text", UDim2.new(1, -84, 1, 0), UDim2.fromOffset(36, 0))
	h.keyCaption.Font = Enum.Font.GothamBold
	h.keyCount =
		label(h.title, "Count", "0", 9, "TextSecondary", UDim2.fromOffset(28, overlayHeight), UDim2.new(1, -37, 0, 0))
	h.keyCount.TextXAlignment = Enum.TextXAlignment.Right
	h.keyEmpty =
		label(h.keys, "Empty", "", 9, "TextSecondary", UDim2.new(1, -20, 0, 24), UDim2.fromOffset(10, overlayHeight))
	draggable(self, h.bar, h.bar)
	draggable(self, h.keys, h.title)
	self:_Connect(self.Root:GetPropertyChangedSignal("AbsoluteSize"), function()
		self:_FinishOverlayDrag()
		Overlays.close(self)
		place(self, h.bar, h.panels[h.bar].visible)
		Overlays.renderKeys(self)
	end)
	self:_Connect(UserInputService.InputChanged, function(input)
		if h.touch and h.touch.input == input and (input.Position - h.touch.start).Magnitude > 9 then
			h.touch = nil
		end
		local d = h.drag
		if
			not d or not (if d.touch then input == d.input else input.UserInputType == Enum.UserInputType.MouseMovement)
		then
			return
		end
		local _, x, y = bounds(self, d.panel)
		local delta = input.Position - d.start
		d.target = Vector2.new(math.clamp(d.origin.X + delta.X, 0, x), math.clamp(d.origin.Y + delta.Y, 0, y))
	end)
	Overlays.refresh(self)
	self:_Connect(RunService.RenderStepped, function(dt)
		local drag = h.drag
		if drag and drag.target then
			local panel = drag.panel
			local current = Vector2.new(panel.Position.X.Offset - 8, panel.Position.Y.Offset - 8)
			local nextPoint = current:Lerp(drag.target, 1 - math.exp(-32 * dt))
			panel.Position = UDim2.fromOffset(8 + nextPoint.X, 8 + nextPoint.Y)
		end
		if
			not h.panels[h.bar].visible
			and not (self._overview and self._overview.active and self._visible and self.Gui.Enabled)
		then
			h.frames, h.elapsed = 0, 0
			return
		end
		Overlays.watermark(self, dt)
	end)
	self:_Connect(UserInputService.InputBegan, function(input, processed)
		dispatch(self, input, processed)
	end)
	self:_Connect(UserInputService.InputEnded, function(input)
		-- Suppress the capture event only until release, even if the host reuses the same InputObject.
		local captured = self._keyCaptureInput
		if captured and (captured == input or captured.KeyCode == input.KeyCode) then
			self._keyCaptureInput = nil
		end
		if h.touch and h.touch.input == input then
			h.touch = nil
		end
		if
			h.drag
			and (input == h.drag.input or (not h.drag.touch and input.UserInputType == Enum.UserInputType.MouseButton1))
		then
			finishDrag(self)
		end
		local key = input.KeyCode and input.KeyCode.Name
		if not key or not h.down[key] then
			return
		end
		h.down[key] = nil
		for _, control in table.clone(h.controls) do
			release(self, control, key)
		end
	end)
	self:_Connect(UserInputService.WindowFocusReleased, function()
		self:_FinishOverlayDrag()
		Overlays.close(self)
		self:_ReleaseBindings()
	end)
end

function Overlays.load(win, data)
	local h = win._hud
	if not h then
		return
	end
	local function selection(ids, fallback)
		if type(ids) ~= "table" then
			return fallback
		end
		local result = {}
		for _, id in fallback do
			if table.find(ids, id) then
				table.insert(result, id)
			end
		end
		return result
	end
	if type(data) ~= "table" then
		data = {}
	end
	h.drag, h.positions = nil, {}
	if type(data.positions) == "table" then
		for _, name in { "Watermark", "Keybind" } do
			local pos = data.positions[name]
			if type(pos) == "table" and finite(pos.x) and finite(pos.y) then
				h.positions[name] = { x = math.clamp(pos.x, 0, 1), y = math.clamp(pos.y, 0, 1) }
			end
		end
	end
	h.windows = selection(data.windows or {}, { "Watermark", "Keybind" })
	h.metrics = selection(data.metrics, table.clone(metricOrder))
	if h.switch then
		h.switch:Set(h.windows, false)
		h.fields:Set(h.metrics, false)
	end
	Overlays.refresh(win)
end

function Overlays.settings(win, body, caption)
	local h = win._hud
	if not h then
		return
	end
	h.switch = win:CreateDropdown({
		parent = body,
		text = "Overlays",
		options = { "Watermark", "Keybind" },
		multiple = true,
		default = h.windows,
		persist = false,
		callback = function(values)
			h.windows = values
			Overlays.refresh(win)
			win:_ConfigurationChanged()
		end,
		subOptions = function(parent)
			parent:SetAttribute("LocaleExcluded", true)
			h.fields = win:CreateDropdown({
				parent = parent,
				text = "Watermark fields",
				options = table.clone(metricOrder),
				multiple = true,
				default = h.metrics,
				persist = false,
				callback = function(values)
					h.metrics = values
					Overlays.refresh(win)
					win:_ConfigurationChanged()
				end,
			})
			caption(h.fields, "Watermark fields", "Watermark 内容")
		end,
	})
	caption(h.switch, "Overlays", "悬浮窗口")
	h.switch.OptionsHeight = 114
	local title = h.switch.OptionsPanel:FindFirstChild("Surface"):FindFirstChild("Title")
	win:_SettingsText(title, "Text", "Watermark", "Watermark")
	win.OptionsLayer.ZIndex = Theme.Layers.Settings + 1
end

function Library:CreateStat(config: {
	parent: Instance,
	text: string,
	default: number,
	prefix: string?,
	suffix: string?,
	compact: boolean?,
	display: string?,
}): any
	assert(type(config) == "table", "CreateStat expects a configuration table")
	assert(finite(config.default), "Stat default must be finite")
	assert(config.prefix == nil or type(config.prefix) == "string", "Stat prefix must be a string")
	assert(config.suffix == nil or type(config.suffix) == "string", "Stat suffix must be a string")
	assert(
		config.display == nil or config.display == "value" or config.display == "change",
		"Stat display must be value or change"
	)
	local row = self:_Row(config.parent, "StatRow", if config.compact then 58 else 72)
	row.Size = UDim2.new(1, 0, 0, if config.compact then 58 else 72)
	label(row, "Label", config.text, 11, "TextSecondary", UDim2.new(1, 0, 0, 24))
	local valueLabel = label(row, "Value", "", 14, "Text", UDim2.new(0.7, 0, 0, 28), UDim2.fromOffset(0, 26))
	local deltaLabel = label(row, "Change", "", 11, "TextSecondary", UDim2.new(0.3, 0, 0, 28), UDim2.new(0.7, 0, 0, 26))
	deltaLabel.TextXAlignment = Enum.TextXAlignment.Right
	deltaLabel.Visible = config.display ~= "value"
	local component = self:_Component(row)
	component.Value = config.default
	component.Baseline = config.default
	component.Change = 0
	local function render()
		valueLabel.Text = (config.prefix or "") .. string.format("%.15g", component.Value) .. (config.suffix or "")
		deltaLabel.Text = string.format("%+.15g", component.Change) .. (config.suffix or "")
		paint(
			deltaLabel,
			"TextColor3",
			if component.Change < 0 then "Danger" elseif component.Change > 0 then "Success" else "TextSecondary"
		)
	end
	function component:Set(value: number)
		assert(finite(value), "Stat value must be finite")
		if self._dead then
			return
		end
		self.Value = value
		self.Change = value - self.Baseline
		render()
	end
	function component:ResetBaseline(value: number?)
		value = if value == nil then self.Value else value
		assert(finite(value), "Stat baseline must be finite")
		if self._dead then
			return
		end
		self.Baseline = value
		self:Set(value)
	end
	render()
	return component
end
function Library:_CancelSlider()
	local drag = self._sliderDrag
	self._sliderDrag = nil
	if drag and not drag.Owner._dead then
		drag.Owner:SetDragging(false)
	end
end
validateColorpicker = function(config: any)
	assert(type(config) == "table", "Colorpicker expects a configuration table")
	if config.colors ~= nil then
		assert(
			type(config.colors) == "table" and #config.colors >= 1 and #config.colors <= 8,
			"Colors requires 1 to 8 entries"
		)
		assert(config.callback == nil or type(config.callback) == "function", "Callback must be a function")
		assert(config.persist == nil or type(config.persist) == "boolean", "Control persist must be boolean")
		local seen = {}
		for key, definition in pairs(config.colors) do
			assert(
				type(key) == "number" and key % 1 == 0 and key >= 1 and key <= #config.colors,
				"Colors must be an array"
			)
			assert(type(definition) == "table" and definition.colors == nil, "Invalid color definition")
			local id = definition.id
			assert(
				type(id) == "string" and #id > 0 and #id <= 64 and not seen[id],
				"Color IDs must be unique strings of 1 to 64 bytes"
			)
			assert(
				definition.text == nil or (type(definition.text) == "string" and #definition.text > 0),
				"Color text must be a nonempty string"
			)
			seen[id] = true
			validateColorpicker(definition)
		end
		return
	end
	local color = config.default
	assert(typeof(color) == "Color3", "Colorpicker requires Color3")
	assert(
		finite(color.R)
			and finite(color.G)
			and finite(color.B)
			and color.R >= 0
			and color.R <= 1
			and color.G >= 0
			and color.G <= 1
			and color.B >= 0
			and color.B <= 1,
		"Colorpicker channels must be finite and within 0\u{2013}1"
	)
	assert(config.callback == nil or type(config.callback) == "function", "Callback must be a function")
	local transparency = if config.transparency == nil then 0 else config.transparency
	assert(finite(transparency) and transparency >= 0 and transparency <= 1, "Transparency must be within 0\u{2013}1")
end
function Library:CreateSlider(config: {
	tag: string?,
	description: string?,
	flag: string?,
	persist: boolean?,
	parent: Instance,
	text: string,
	min: number,
	max: number,
	default: number,
	step: number?,
	suffix: string?,
	valueLabels: { [number]: string }?,
	colorpicker: any?,
	callback: any,
}): any
	assert(type(config) == "table", "CreateSlider expects a configuration table")
	if config.colorpicker ~= nil then
		validateColorpicker(config.colorpicker)
	end
	local window = self
	local parent, text, minimum, maximum, defaultValue, callback =
		config.parent, config.text, config.min, config.max, config.default, config.callback
	assert(
		finite(minimum) and finite(maximum) and minimum < maximum and finite(maximum - minimum),
		"Slider requires finite min < max"
	)
	assert(finite(defaultValue), "Slider default must be finite")
	assert(callback == nil or type(callback) == "function", "Callback must be a function")
	local step = config.step
	local suffix = if config.suffix == nil then "" else config.suffix
	assert(type(suffix) == "string" and #suffix <= 64, "Slider suffix must be a string up to 64 bytes")
	assert(step == nil or (finite(step) and step > 0), "Slider step must be positive and finite")
	assert(step == nil or (maximum - minimum) / step <= 2 ^ 52, "Slider step is too small for its range")
	local function snap(value: number): number
		value = math.clamp(value, minimum, maximum)
		if step and value > minimum and value < maximum then
			value = math.clamp(minimum + math.round((value - minimum) / step) * step, minimum, maximum)
		end
		return value
	end
	local function formatNumber(value: number): string
		return string.format("%.15g", value)
	end
	assert(config.valueLabels == nil or type(config.valueLabels) == "table", "Slider valueLabels must be a table")
	local valueLabels: { [string]: string } = {}
	for value, textLabel in config.valueLabels or {} do
		assert(finite(value) and value >= minimum and value <= maximum, "Slider label value must be within min and max")
		assert(
			type(textLabel) == "string" and #textLabel > 0 and #textLabel <= 64,
			"Slider value label must be 1\u{2013}64 bytes"
		)
		valueLabels[formatNumber(value)] = textLabel
	end
	local function formatValue(value: number): string
		local mapped = valueLabels[formatNumber(value)]
		return if mapped then window:_Translate(mapped) else formatNumber(value) .. suffix
	end
	local dimensions = self.Compact and Theme.Mobile or Theme.Sizes
	local labelHeight = Theme.Sizes.LabelHeight
	local fieldY = labelHeight + dimensions.SliderFieldGap
	local row = self:_Row(parent, "SliderRow", fieldY + dimensions.SliderHitHeight)
	local sliderLabel =
		label(row, "Label", text, 12, "Text", UDim2.new(1, -dimensions.SliderValueWidth - 8, 0, labelHeight))
	local output = create("TextBox", {
		Name = "ValueInput",
		ZIndex = 2,
		Parent = row,
		Size = UDim2.fromOffset(dimensions.SliderValueWidth, dimensions.SliderValueHeight),
		Position = UDim2.new(1, 0, 0, fieldY),
		AnchorPoint = Vector2.new(1, 0),
		Text = "",
		ClearTextOnFocus = false,
		MultiLine = false,
		TextColor3 = "DropdownText",
		TextSize = 11 * Theme.Sizes.FontScale,
		Font = Enum.Font.GothamMedium,
		BackgroundColor3 = "Dropdown",
		BackgroundTransparency = Theme.Transparency.Dropdown,
		BorderSizePixel = 0,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ClipsDescendants = true,
	})
	corner(output, Theme.Radius.Control)
	local outputStroke = stroke(output, "DropdownBorder")
	create("UIPadding", { Parent = output, PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) })
	local hit = create("TextButton", {
		Name = "HitArea",
		Parent = row,
		Size = UDim2.new(1, -dimensions.SliderValueWidth - dimensions.SliderValueGap, 0, dimensions.SliderHitHeight),
		Position = UDim2.fromOffset(0, fieldY),
		BackgroundTransparency = 1,
		Text = "",
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Active = true,
	})
	local track = frame("Track", hit, UDim2.new(1, 0, 0, Theme.Sizes.SliderTrackHeight), UDim2.fromScale(0, 0.5))
	track.AnchorPoint = Vector2.new(0, 0.5)
	paint(track, "BackgroundColor3", "SliderTrack")
	track.BackgroundTransparency = 0
	create("UICorner", { Parent = track, CornerRadius = UDim.new(1, 0) })
	local fill = frame("Fill", track, UDim2.fromScale(0, 1))
	paint(fill, "BackgroundColor3", "Accent")
	fill.BackgroundTransparency = 0
	fill.ClipsDescendants = true
	create("UICorner", { Parent = fill, CornerRadius = UDim.new(1, 0) })
	local point = create("CanvasGroup", {
		Name = "DragPoint",
		Parent = track,
		Size = UDim2.fromOffset(30, 30),
		Position = UDim2.fromScale(0, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = 1,
		ZIndex = 2,
	})
	for index, diameter in { 28, 22, 18, Theme.Sizes.SliderDragPointSize } do
		local ring = frame(
			if index == 4 then "Dot" else "Glow",
			point,
			UDim2.fromOffset(diameter, diameter),
			UDim2.fromScale(0.5, 0.5)
		)
		ring.AnchorPoint = Vector2.new(0.5, 0.5)
		ring.BackgroundColor3 = Color3.new(1, 1, 1)
		ring.BackgroundTransparency = if index == 4 then 0 else 0.98 - index * 0.04
		create("UICorner", { Parent = ring, CornerRadius = UDim.new(0.5, 0) })
	end
	local component = self:_Component(row)
	component.HitArea = hit
	component.Track = track
	component.Fill = fill
	component.ValueInput = output
	component.Value = snap(defaultValue)
	component.Step = step
	component.Minimum, component.Maximum = minimum, maximum
	local hovering = false
	local function pointAlpha()
		return if row:GetAttribute("Dragging") then 0 elseif hovering then 0.28 else 1
	end
	component:Connect(hit.MouseEnter, function()
		hovering = true
		component:Tween(point, Theme.Motion.Hover, { GroupTransparency = pointAlpha() })
	end)
	component:Connect(hit.MouseLeave, function()
		hovering = false
		component:Tween(point, Theme.Motion.Release, { GroupTransparency = pointAlpha() })
	end)
	self._feedbackViews = self._feedbackViews or {}
	self._feedbackViews[hit] = function()
		hovering = false
		component:Tween(point, 0, { GroupTransparency = pointAlpha() }, true)
	end
	hit.Destroying:Connect(function()
		self._feedbackViews[hit] = nil
	end)
	function component:Set(value: number, notify: boolean?, instant: boolean?)
		assert(finite(value), "Slider value must be finite")
		if self._dead then
			return
		end
		value = snap(value)
		self.Value = value
		row:SetAttribute("Value", value)
		if not output:IsFocused() then
			output.Text = formatValue(value)
		end
		self:Tween(fill, Theme.Motion.SliderFollow, {
			Size = UDim2.fromScale((value - minimum) / (maximum - minimum), 1),
		}, instant)
		self:Tween(
			point,
			Theme.Motion.SliderFollow,
			{
				Position = UDim2.fromScale((value - minimum) / (maximum - minimum), 0.5),
				GroupTransparency = pointAlpha(),
			},
			instant
		)
		if notify then
			window:_ControlChanged(component)
			invoke(callback, value)
		end
	end
	function component:SetDragging(active: boolean)
		row:SetAttribute("Dragging", active)
		self:Tween(point, Theme.Motion.Fast, {
			GroupTransparency = pointAlpha(),
			Position = UDim2.fromScale((self.Value - minimum) / (maximum - minimum), 0.5),
		})
	end
	local owner = self
	local function update(x: number)
		local width = track.AbsoluteSize.X
		if width <= 0 then
			return
		end
		local value = snap(minimum + math.clamp((x - track.AbsolutePosition.X) / width, 0, 1) * (maximum - minimum))
		if value ~= component.Value then
			component:Set(value, true)
		end
	end
	component:Connect(hit.InputBegan, function(input: InputObject)
		if owner._sliderDrag or not owner._visible then
			return
		end
		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end
		if output:IsFocused() then
			output:ReleaseFocus()
		end
		owner:_CloseDropdown()
		owner._sliderDrag = { Owner = component, Input = input }
		component:SetDragging(true)
		update(input.Position.X)
	end)
	component:Connect(UserInputService.InputChanged, function(input: InputObject)
		local drag = owner._sliderDrag
		if
			drag
			and drag.Owner == component
			and (
				input == drag.Input
				or (
					drag.Input.UserInputType == Enum.UserInputType.MouseButton1
					and input.UserInputType == Enum.UserInputType.MouseMovement
				)
			)
		then
			update(input.Position.X)
		end
	end)
	component:Connect(UserInputService.InputEnded, function(input: InputObject)
		local drag = owner._sliderDrag
		if
			drag
			and drag.Owner == component
			and (
				input == drag.Input
				or (
					input.UserInputType == Enum.UserInputType.MouseButton1
					and drag.Input.UserInputType == Enum.UserInputType.MouseButton1
				)
			)
		then
			if input.UserInputType == Enum.UserInputType.Touch then
				update(input.Position.X)
			end
			owner._sliderDrag = nil
			component:SetDragging(false)
		end
	end)
	component:Connect(UserInputService.WindowFocusReleased, function()
		if owner._sliderDrag and owner._sliderDrag.Owner == component then
			owner:_CancelSlider()
		end
	end)
	component:Connect(hit.InputBegan, function(input: InputObject)
		if input.KeyCode == Enum.KeyCode.Left or input.KeyCode == Enum.KeyCode.Right then
			component:Set(
				component.Value
					+ (input.KeyCode == Enum.KeyCode.Right and 1 or -1) * (step or (maximum - minimum) / 100),
				true
			)
		end
	end)
	component.Resize = function()
		local size = self.Compact and Theme.Mobile or Theme.Sizes
		local y = math.max(Theme.Sizes.LabelHeight, size.SliderValueHeight)
			+ size.SliderFieldGap
			- (size.SliderHitHeight - Theme.Sizes.SliderTrackHeight) / 2
		row.Size = UDim2.new(1, 0, 0, y + size.SliderHitHeight)
		hit.Size = UDim2.new(1, 0, 0, size.SliderHitHeight)
		hit.Position = UDim2.fromOffset(0, y)
		output.Size = UDim2.fromOffset(size.SliderValueWidth, size.SliderValueHeight)
		local colorWidth = if component.Colorpicker and not component.Colorpicker._dead then 37 else 0
		output.Position = UDim2.new(1, 0, 0, 0)
		sliderLabel.Size = UDim2.new(
			1,
			-size.SliderValueWidth - colorWidth - 8 - (component.Tag and component.Tag.Size.X.Offset + 8 or 0),
			0,
			Theme.Sizes.LabelHeight
		)
	end
	local cancelEdit = false
	component:Connect(output.Focused, function()
		cancelEdit = false
		output.TextTruncate = Enum.TextTruncate.None
		output.Text = formatNumber(component.Value)
		output.CursorPosition = #output.Text + 1
		component:Tween(outputStroke, Theme.Motion.Fast, { Color = "Accent" })
	end)
	component:Connect(output.InputBegan, function(input: InputObject)
		if input.KeyCode == Enum.KeyCode.Escape then
			cancelEdit = true
			output:ReleaseFocus()
		end
	end)
	component:Connect(output.FocusLost, function(_enterPressed: boolean, input: InputObject?)
		if component._dead then
			return
		end
		output.TextTruncate = Enum.TextTruncate.AtEnd
		local cancelled = cancelEdit or (input and input.KeyCode == Enum.KeyCode.Escape)
		cancelEdit = false
		local parsed = tonumber(output.Text)
		if cancelled or #output.Text > 32 or not finite(parsed) then
			output.Text = formatValue(component.Value)
			component:Tween(outputStroke, Theme.Motion.Fast, {
				Color = cancelled and "DropdownBorder" or "Danger",
			})
			return
		end
		local before = component.Value
		component:Set(parsed :: number, false)
		output.Text = formatValue(component.Value)
		component:Tween(outputStroke, Theme.Motion.Fast, { Color = "DropdownBorder" })
		if component.Value ~= before then
			window:_ControlChanged(component)
			invoke(callback, component.Value)
		end
	end)
	component.Resize()
	component:Set(component.Value, false, true)
	self:_BindLocale(output, "Text", function()
		return if output:IsFocused() then formatNumber(component.Value) else formatValue(component.Value)
	end)
	self:_RegisterConfig(component, config, "slider")
	if config.colorpicker then
		local pickerConfig = table.clone(config.colorpicker)
		pickerConfig.parent = row
		pickerConfig.text = text .. "/Color"
		if config.persist == false then
			pickerConfig.persist = false
		end
		local ok, picker = pcall(function()
			return self:CreateColorpicker(pickerConfig)
		end)
		if not ok then
			for _, child in self._components do
				if not child._dead and child.Row:IsDescendantOf(row) then
					child:Destroy()
				end
			end
			component:Destroy()
			error(picker, 0)
		end
		component.Colorpicker = picker
		picker.Row:FindFirstChild("Label").Visible = false
		picker.Row.AnchorPoint = Vector2.new(1, 0)
		picker.Resize = function()
			local size = self.Compact and Theme.Mobile or Theme.Sizes
			picker.Row.Size = UDim2.fromOffset(29, 22)
			picker.Row.Position = UDim2.new(
				1,
				-size.SliderValueWidth - 8,
				0,
				(math.max(Theme.Sizes.LabelHeight, size.SliderValueHeight) - 22) / 2
			)
		end
		picker.Resize()
		component.Resize()
	end
	self:_AttachTag(component, config)
	self:_Describe(component, config)
	return component
end
function Library:_CloseDropdown(instant: boolean?)
	local popover = self._openDropdown
	self._openDropdown = nil
	if popover then
		for _, connection in popover.Connections do
			connection:Disconnect()
		end
		if popover.Cleanup then
			popover.Cleanup()
		end
		popover.Owner.Trigger:SetAttribute("Expanded", false)
		if popover.Owner.Chevron and not popover.Owner._dead then
			self:_Animate(popover.Owner.Chevron, if instant then 0 else Theme.Motion.Release, { Rotation = 0 })
		end
		popover.Layer = self.PopoverLayer
		self:_RetireView(popover, instant)
	end
	if instant then
		self:_FinishClosingViews(self.PopoverLayer)
	end
	if self.PopoverLayer and not popover and not next(self._closingViews or {}) then
		self.PopoverLayer.Visible = false
	end
end
local dropdownMetrics = game:GetService("TextService")
local function fitDropdownText(target: any, inset: number, connect: any)
	local normal = target.TextSize
	target.TextScaled = false
	target.TextWrapped = false
	target.TextTruncate = Enum.TextTruncate.None
	local function resize()
		if not dropdownMetrics or target.AbsoluteSize.X <= 0 then
			return
		end
		-- Measure in logical pixels; the label already reserves the arrow gutter.
		local scale = guiScale(target)
		local width = math.floor((target.AbsoluteSize.X - 2) / scale) - inset
		local text = target.Text
		local function fits(size: number): boolean
			return dropdownMetrics:GetTextSize(text, size, target.Font, Vector2.new(1000000, 1000000)).X <= width
		end
		if text == "" or fits(math.ceil(normal)) then
			target.TextSize = normal
			return
		end
		local low, high = 1, math.ceil(normal) - 1
		while low < high do
			local mid = math.ceil((low + high) / 2)
			if fits(mid) then
				low = mid
			else
				high = mid - 1
			end
		end
		target.TextSize = low
	end
	connect(target:GetPropertyChangedSignal("AbsoluteSize"), resize)
	connect(target:GetPropertyChangedSignal("Text"), resize)
	resize()
end
function Library:_OpenDropdown(component: any)
	if self._popup or (self.ModalLayer and self.ModalLayer.Visible) then
		return
	end
	if self._openDropdown and self._openDropdown.Owner == component then
		self:_CloseDropdown()
		return
	end
	self:_CloseDropdown(true)
	if component._dead or not self._visible then
		return
	end
	local trigger = component.Trigger
	local rootPosition = self.Root.AbsolutePosition
	local rootSize = self.Root.AbsoluteSize
	local bounds = trigger.AbsolutePosition - rootPosition
	local scale = self.Scale.Scale
	local width = trigger.AbsoluteSize.X
	local available = math.max(1, rootSize.Y - 2 * Theme.Sizes.ViewportMargin)
	local optionHeight = self.Compact and Theme.Mobile.DropdownHeight or Theme.Sizes.DropdownHeight
	local optionCount = #component.Options
	local visibleOptions = math.min(optionCount, Theme.Sizes.DropdownVisibleOptions)
	local canvasHeight = optionCount * optionHeight + math.max(0, optionCount - 1) * 2 + 8
	local logicalHeight =
		math.min(visibleOptions * optionHeight + math.max(0, visibleOptions - 1) * 2 + 8, available / scale)
	local scrollable = canvasHeight > logicalHeight + 0.5
	local dismiss = create("TextButton", {
		Name = "DismissArea",
		Parent = self.PopoverLayer,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 1,
	})
	local host = create("CanvasGroup", {
		Name = "PopoverHost",
		Parent = self.PopoverLayer,
		Size = UDim2.fromOffset(width / scale, logicalHeight),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	})
	host.ZIndex = 2
	create("UIScale", { Parent = host, Scale = scale })
	local height = logicalHeight * scale
	local y = bounds.Y + trigger.AbsoluteSize.Y + Theme.Sizes.PopoverGap
	if y + height > rootSize.Y - Theme.Sizes.ViewportMargin then
		y = bounds.Y - height - Theme.Sizes.PopoverGap
	end
	local margin = Theme.Sizes.ViewportMargin
	host.Position = UDim2.fromOffset(
		math.clamp(bounds.X, margin, math.max(margin, rootSize.X - width - margin)),
		math.clamp(y, margin, math.max(margin, rootSize.Y - height - margin))
	)
	local menu = create("ScrollingFrame", {
		Name = "DropdownList",
		Parent = host,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = "Dropdown",
		BackgroundTransparency = Theme.Transparency.Dropdown,
		BorderSizePixel = 0,
		CanvasSize = UDim2.fromOffset(0, canvasHeight),
		AutomaticCanvasSize = Enum.AutomaticSize.None,
		ScrollingEnabled = scrollable,
		ScrollBarThickness = if scrollable then Theme.Sizes.DropdownScrollBar else 0,
		ScrollBarImageColor3 = "TextSecondary",
		ScrollBarImageTransparency = 0.2,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ClipsDescendants = true,
	})
	corner(menu, Theme.Radius.Dropdown)
	stroke(menu, "DropdownBorder")
	create("UIPadding", {
		Parent = menu,
		PaddingLeft = UDim.new(0, 4),
		PaddingRight = UDim.new(0, if scrollable then 8 else 4),
		PaddingTop = UDim.new(0, 4),
		PaddingBottom = UDim.new(0, 4),
	})
	list(menu, 2)
	local connections = {}
	local function connect(signal: any, fn: any)
		table.insert(connections, signal:Connect(fn))
	end
	self._openDropdown = { Owner = component, Host = host, Dismiss = dismiss, Connections = connections }
	self.PopoverLayer.Visible = true
	local buttons = {}
	trigger:SetAttribute("Expanded", true)
	if component.Chevron then
		self:_Animate(component.Chevron, Theme.Motion.Hover, { Rotation = 180 })
	end
	for index, option in component.Options do
		local selected = if component.Multiple
			then table.find(component.Value, option) ~= nil
			else component.Value == option
		local button = create("TextButton", {
			Name = "Option" .. index,
			Parent = menu,
			Size = UDim2.new(1, 0, 0, optionHeight),
			LayoutOrder = index,
			Text = option,
			Font = Enum.Font.GothamMedium,
			TextSize = 11 * Theme.Sizes.FontScale,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = component.OptionColors[option] or (selected and "Accent" or "DropdownText"),
			BackgroundColor3 = "Accent",
			BackgroundTransparency = selected and 0.88 or 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
		})
		corner(button, Theme.Radius.Option)
		buttons[index] = button
		create("UIPadding", { Parent = button, PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11) })
		if component.StatusText then
			self:_BindLocale(button, "Text", function()
				return component.StatusText(option)
			end)
		end
		fitDropdownText(button, 22, connect)
		connect(button.Activated, function()
			if component.Multiple then
				local values = table.clone(component.Value)
				local found = table.find(values, option)
				if found then
					table.remove(values, found)
				else
					table.insert(values, option)
				end
				component:Set(values, true)
			else
				component:Set(option, true)
			end
		end)
		connect(button.MouseEnter, function()
			if
				not (
					if component.Multiple then table.find(component.Value, option) ~= nil else component.Value == option
				)
			then
				self:_Animate(button, Theme.Motion.Hover, { BackgroundTransparency = 0.94 })
			end
		end)
		connect(button.MouseLeave, function()
			local active = if component.Multiple
				then table.find(component.Value, option) ~= nil
				else component.Value == option
			self:_Animate(button, Theme.Motion.Release, { BackgroundTransparency = active and 0.88 or 1 })
		end)
	end
	self._openDropdown.Repaint = function()
		for index, choice in buttons do
			local id = component.Options[index]
			local active = if component.Multiple then table.find(component.Value, id) ~= nil else component.Value == id
			paint(choice, "TextColor3", component.OptionColors[id] or (active and "Accent" or "DropdownText"))
			self:_Animate(choice, Theme.Motion.Hover, { BackgroundTransparency = if active then 0.88 else 1 })
		end
	end
	connect(dismiss.Activated, function()
		self:_CloseDropdown()
	end)
	connect(trigger:GetPropertyChangedSignal("AbsolutePosition"), function()
		self:_CloseDropdown()
	end)
	connect(trigger:GetPropertyChangedSignal("AbsoluteSize"), function()
		self:_CloseDropdown()
	end)
	connect(UserInputService.InputBegan, function(input: InputObject)
		if input.KeyCode == Enum.KeyCode.Escape then
			self:_CloseDropdown()
		end
	end)
	self:_EnterPopover(host)
end
function Library:CreateDropdown(config: {
	description: string?,
	flag: string?,
	persist: boolean?,
	parent: Instance,
	text: string,
	options: { string },
	subOptions: any?,
	optionColors: { [string]: Color3 }?,
	default: (string | { string })?,
	multiple: boolean?,
	callback: any,
}): any
	assert(type(config) == "table", "CreateDropdown expects a configuration table")
	assert(
		config.subOptions == nil or config.subOptions == true or type(config.subOptions) == "function",
		"Dropdown subOptions must be true or a function"
	)
	local window = self
	local parent, text, options, defaultValue, callback =
		config.parent, config.text, config.options, config.default, config.callback
	assert(
		type(options) == "table" and (#options > 0 or config.multiple == true) and #options <= 100,
		"Dropdown requires 1 to 100 options"
	)
	local seen: { [string]: boolean } = {}
	for _, option in options do
		assert(type(option) == "string" and not seen[option], "Dropdown options must be unique strings")
		seen[option] = true
	end
	local multiple = config.multiple == true
	local function normalize(value: any): any
		if not multiple then
			assert(seen[value], "Dropdown value must be an option")
			return value
		end
		assert(type(value) == "table", "Multi dropdown requires an array")
		local chosen = {}
		for key, option in value do
			assert(
				type(key) == "number" and key % 1 == 0 and key >= 1 and key <= #value and seen[option],
				"Invalid multi dropdown selection"
			)
			chosen[option] = true
		end
		local ordered = {}
		for _, option in options do
			if chosen[option] then
				table.insert(ordered, option)
			end
		end
		return ordered
	end
	local initial = normalize(if defaultValue == nil then (if multiple then {} else options[1]) else defaultValue)
	assert(callback == nil or type(callback) == "function", "Callback must be a function")
	local fieldY = Theme.Sizes.LabelHeight + Theme.Sizes.LabelGap
	local row = self:_Row(parent, "DropdownRow", fieldY + Theme.Sizes.InputHeight)
	local caption = label(row, "Label", text, 12, "Text", UDim2.new(1 - Theme.Sizes.InlineFieldWidth, -10, 1, 0))
	local trigger = create("TextButton", {
		Name = "Trigger",
		Parent = row,
		Size = UDim2.new(1, 0, 0, Theme.Sizes.InputHeight),
		Position = UDim2.fromOffset(0, fieldY),
		BackgroundColor3 = "Dropdown",
		BackgroundTransparency = Theme.Transparency.Dropdown,
		Text = "",
		BorderSizePixel = 0,
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(1, 0.5),
	})
	corner(trigger, Theme.Radius.Control)
	stroke(trigger, "DropdownBorder")
	local selected = label(
		trigger,
		"SelectedText",
		if multiple then "" else initial,
		11,
		"DropdownText",
		UDim2.new(1, -42, 1, 0),
		UDim2.fromOffset(Theme.Sizes.ControlPaddingX, 0)
	)
	local chevron = frame("Chevron", trigger, UDim2.fromOffset(14, 14), UDim2.new(1, -21, 0.5, -7))
	for index, angle in { 45, -45 } do
		local arrow =
			frame("Arrow" .. index, chevron, UDim2.fromOffset(6, 1), UDim2.fromOffset(if index == 1 then 5 else 9, 7))
		arrow.AnchorPoint = Vector2.new(0.5, 0.5)
		arrow.Rotation = angle
		paint(arrow, "BackgroundColor3", "TextMuted")
		arrow.BackgroundTransparency = 0
	end
	local component = self:_Component(row)
	fitDropdownText(selected, 0, function(signal, callback)
		component:Connect(signal, callback)
	end)
	component.OptionColors = config.optionColors or {}
	assert(type(component.OptionColors) == "table", "optionColors must be a table")
	for id, color in component.OptionColors do
		assert(type(id) == "string" and typeof(color) == "Color3", "Expected option ID and Color3")
	end
	component.Trigger = trigger
	component.Chevron = chevron
	component:Connect(chevron.Destroying, function()
		self:_CancelMotionTree(chevron, true)
	end)
	component.Options = table.clone(options)
	component.Multiple = multiple
	component.Value = initial
	function component:Set(value: any, notify: boolean?)
		value = normalize(value)
		if self._dead then
			return
		end
		self.Value = value
		local id = if not multiple then value elseif #value == 1 then value[1] else nil
		paint(selected, "TextColor3", (id and self.OptionColors[id]) or "DropdownText")
		if window._openDropdown and window._openDropdown.Owner == self and window._openDropdown.Repaint then
			window._openDropdown.Repaint()
		end
		window:_BindLocale(selected, "Text", function()
			if self.StatusText then
				return self.StatusText(value)
			end
			local current = config.parent
			local localize = true
			while current do
				if current:GetAttribute("LocaleExcluded") then
					localize = false
					break
				end
				current = current.Parent
			end
			local function display(source)
				return if localize then window:_Translate(source) else source
			end
			if not multiple then
				return display(component.Value)
			end
			local count = #component.Value
			if count ~= 1 then
				local key = if count == 0 then "None" else "Various"
				local summary = display(key)
				if summary == key and baseLocale(window.Language) == "zh" then
					return if count == 0 then "\u{65e0}" else "\u{591a}\u{9879}"
				end
				return summary
			end
			return display(component.Value[1])
		end)
		row:SetAttribute("Value", if multiple then table.concat(value, ",") else value)
		if notify then
			window:_ControlChanged(component)
			invoke(callback, if multiple then table.clone(value) else value)
		end
	end
	function component:Refresh(newOptions: { string }, value: any?)
		assert(
			type(newOptions) == "table" and (#newOptions > 0 or multiple) and #newOptions <= 100,
			"Dropdown requires 1 to 100 options unless multiple"
		)
		local nextSeen = {}
		for _, option in newOptions do
			assert(type(option) == "string" and not nextSeen[option], "Dropdown options must be unique strings")
			nextSeen[option] = true
		end
		if window._openDropdown and window._openDropdown.Owner == self then
			window:_CloseDropdown(true)
		end
		self.Options = table.clone(newOptions)
		options, seen = self.Options, nextSeen
		self:Set(if value ~= nil then value else (if multiple then {} else newOptions[1]), false)
	end
	component.Resize = function()
		local dimensions = self.Compact and Theme.Mobile or Theme.Sizes
		trigger.Size = UDim2.new(Theme.Sizes.InlineFieldWidth, 0, 0, dimensions.InputHeight)
		trigger.Position = UDim2.fromScale(1, 0.5)
		row.Size = UDim2.new(1, 0, 0, math.max(dimensions.InputHeight, dimensions.ToggleRowHeight))
	end
	component:Connect(trigger.Activated, function()
		if self._hud and self._hud.menu and self._hud.menu.control == component then
			return
		end
		self:_OpenDropdown(component)
	end)
	component:Set(initial, false)
	component.Resize()
	self:_RegisterConfig(component, config, "dropdown")
	if config.subOptions then
		self:_CreateControlOptions(component, config, config.subOptions)
		component.OptionsButton.Position = UDim2.new(1 - Theme.Sizes.InlineFieldWidth, -6, 0.5, 0)
		caption.Size = UDim2.new(1 - Theme.Sizes.InlineFieldWidth, -36, 1, 0)
	end
	self:_Describe(component, config)
	return component
end
function Library:_BindClickFeedback(component: any, button: TextButton)
	local flash = frame("ClickFeedback", button, UDim2.fromScale(1, 1))
	flash.BackgroundColor3 = Color3.new(1, 1, 1)
	flash.BackgroundTransparency = 1
	flash.ZIndex = 3
	corner(flash, Theme.Radius.Control)
	component:Connect(button.Activated, function()
		if component._dead or self._popup or not self._visible then
			return
		end
		flash.BackgroundTransparency = 0.78
		component:Tween(flash, 0.22, { BackgroundTransparency = 1 })
	end)
end
function Library:CreateButton(config: { icon: (number | string)?, description: string?, parent: Instance, text: string, callback: any }): any
	assert(type(config) == "table", "CreateButton expects a configuration table")
	local parent, text, callback = config.parent, config.text, config.callback
	assert(callback == nil or type(callback) == "function", "Callback must be a function")
	local icon = resolveIcon(config.icon)
	local row = self:_Row(parent, "ButtonRow", Theme.Sizes.ButtonHeight)
	local button = create("TextButton", {
		Name = "Button",
		Parent = row,
		Size = UDim2.fromScale(1, 1),
		Text = text,
		Font = Enum.Font.GothamMedium,
		TextSize = 11 * Theme.Sizes.FontScale,
		TextColor3 = "Text",
		BackgroundColor3 = "Control",
		BorderSizePixel = 0,
		AutoButtonColor = false,
	})
	corner(button, Theme.Radius.Control)
	stroke(button, "Border")
	if icon then
		local caption = label(button, "Caption", text, 11, "Text", UDim2.new(1, -24, 1, 0), UDim2.fromOffset(12, 0))
		caption.TextXAlignment = Enum.TextXAlignment.Center
		button.Text = ""
		addIcon(caption, icon, "Text")
	end
	local component = self:_Component(row)
	component.Button = button
	self:_BindClickFeedback(component, button)
	component.Resize = function()
		row.Size = UDim2.new(1, 0, 0, self.Compact and Theme.Mobile.ButtonHeight or Theme.Sizes.ButtonHeight)
	end
	component.Resize()
	component:Connect(button.MouseEnter, function()
		component:Tween(button, Theme.Motion.Fast, { BackgroundColor3 = "Hover" })
	end)
	component:Connect(button.MouseLeave, function()
		component:Tween(button, Theme.Motion.Fast, { BackgroundColor3 = "Control" })
	end)
	component:Connect(button.Activated, function()
		if not self._popup then
			invoke(callback, nil)
		end
	end)
	self:_Describe(component, config)
	return component
end
function Library:CreateInput(config: {
	description: string?,
	flag: string?,
	persist: boolean?,
	parent: Instance,
	text: string,
	placeholder: string,
	default: string,
	maxLength: number?,
	callback: any,
}): any
	assert(type(config) == "table", "CreateInput expects a configuration table")
	local window = self
	local parent, text, placeholder, defaultValue, callback =
		config.parent, config.text, config.placeholder, config.default, config.callback
	local maxLength = if config.maxLength == nil then 1024 else config.maxLength
	assert(
		finite(maxLength) and maxLength % 1 == 0 and maxLength >= 1 and maxLength <= 65536,
		"Input maxLength must be an integer from 1 to 65536"
	)
	assert(type(defaultValue) == "string" and #defaultValue <= maxLength, "Input default exceeds maxLength")
	assert(callback == nil or type(callback) == "function", "Callback must be a function")
	local fieldY = Theme.Sizes.LabelHeight + Theme.Sizes.LabelGap
	local row = self:_Row(parent, "InputRow", fieldY + Theme.Sizes.InputHeight)
	label(row, "Label", text, 12, "Text", UDim2.new(1 - Theme.Sizes.InlineFieldWidth, -10, 1, 0))
	local clip = frame(
		"InputClip",
		row,
		UDim2.new(Theme.Sizes.InlineFieldWidth, 0, 0, Theme.Sizes.InputHeight),
		UDim2.fromScale(1, 0.5)
	)
	clip.AnchorPoint = Vector2.new(1, 0.5)
	clip.ClipsDescendants = true
	paint(clip, "BackgroundColor3", "Dropdown")
	clip.BackgroundTransparency = Theme.Transparency.Dropdown
	corner(clip, Theme.Radius.Control)
	local box = create("TextBox", {
		Name = "TextBox",
		Parent = clip,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = "Dropdown",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = defaultValue,
		PlaceholderText = placeholder,
		ClearTextOnFocus = false,
		MultiLine = false,
		TextWrapped = false,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ClipsDescendants = true,
		TextColor3 = "DropdownText",
		PlaceholderColor3 = "TextMuted",
		TextSize = 11 * Theme.Sizes.FontScale,
		Font = Enum.Font.GothamMedium,
		TextXAlignment = Enum.TextXAlignment.Left,
	})
	corner(box, Theme.Radius.Control)
	local border = stroke(clip, "DropdownBorder")
	create("UIPadding", {
		Parent = box,
		PaddingLeft = UDim.new(0, Theme.Sizes.ControlPaddingX),
		PaddingRight = UDim.new(0, Theme.Sizes.ControlPaddingX),
	})
	local component = self:_Component(row)
	component.TextBox = box
	component.InputClip = clip
	component.Value = defaultValue
	component.MaxLength = maxLength
	local committed = defaultValue
	function component:Set(value: string, notify: boolean?)
		assert(type(value) == "string" and #value <= maxLength, "Input value exceeds maxLength")
		if self._dead then
			return
		end
		self.Value = value
		box.Text = value
		committed = value
		row:SetAttribute("Value", value)
		if notify then
			window:_ControlChanged(component)
			invoke(callback, value)
		end
	end
	component:Connect(box:GetPropertyChangedSignal("Text"), function()
		if #box.Text > maxLength then
			box.Text = component.Value
			return
		end
		component.Value = box.Text
		row:SetAttribute("Value", box.Text)
	end)
	component:Connect(box.Focused, function()
		box.TextTruncate = Enum.TextTruncate.None
		component:Tween(border, Theme.Motion.Fast, {
			Color = "Accent",
		})
	end)
	component:Connect(box.FocusLost, function()
		box.TextTruncate = Enum.TextTruncate.AtEnd
		component:Tween(border, Theme.Motion.Fast, { Color = "DropdownBorder" })
		if component.Value ~= committed then
			committed = component.Value
			window:_ControlChanged(component)
			invoke(callback, committed)
		end
	end)
	component.Resize = function()
		local dimensions = self.Compact and Theme.Mobile or Theme.Sizes
		clip.Size = UDim2.new(Theme.Sizes.InlineFieldWidth, 0, 0, dimensions.InputHeight)
		clip.Position = UDim2.fromScale(1, 0.5)
		row.Size = UDim2.new(1, 0, 0, math.max(dimensions.InputHeight, dimensions.ToggleRowHeight))
	end
	component:Set(defaultValue, false)
	component.Resize()
	self:_RegisterConfig(component, config, "input")
	self:_Describe(component, config)
	return component
end
function Library:CreateColorpicker(config: any): any
	assert(type(config) == "table", "CreateColorpicker expects a configuration table")
	validateColorpicker(config)
	local parent, text = config.parent, config.text
	local row = self:_Row(parent, "ColorpickerRow", Theme.Sizes.ColorRowHeight)
	local colorLabel = label(row, "Label", text, 12, "Text", UDim2.new(1, -45, 0, Theme.Sizes.LabelHeight))
	local trigger = create("TextButton", {
		Name = "ColorButton",
		Parent = row,
		Size = UDim2.fromOffset(29, 22),
		Position = UDim2.fromScale(1, 0),
		AnchorPoint = Vector2.new(1, 0),
		BackgroundColor3 = "Control",
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	})
	corner(trigger, 5)
	stroke(trigger, "Border")
	local swatchBase = frame("SwatchBase", trigger, UDim2.new(1, -6, 1, -6), UDim2.fromOffset(3, 3))
	checkerboard(swatchBase, 4, 2)
	corner(swatchBase, 3)
	local swatch = frame("Swatch", swatchBase, UDim2.fromScale(1, 1))
	corner(swatch, 3)
	local component = self:_Component(row)
	component.Trigger = trigger
	self:_BindClickFeedback(component, trigger)
	local owner = self
	local multiple = config.colors ~= nil
	local function refresh()
		if component._dead then
			return
		end
		if multiple then
			local active = component.Colors[component.ActiveColor]
			component.Value, component.Transparency = active.Value, active.Transparency
			component.Hue, component.Saturation, component.Brightness = active.Hue, active.Saturation, active.Brightness
		end
		row:SetAttribute("Value", component.Value)
		row:SetAttribute("Transparency", component.Transparency)
		swatch.BackgroundColor3, swatch.BackgroundTransparency = component.Value, component.Transparency
		local popover = owner._openDropdown
		if popover and popover.Owner == component and popover.Refresh then
			popover.Refresh()
		end
	end
	local function initialize(channel, definition, id)
		channel.Value = definition.default
		channel.Transparency = definition.transparency or 0
		channel.Hue, channel.Saturation, channel.Brightness = channel.Value:ToHSV()
		local function changed(notify)
			refresh()
			if notify then
				owner:_ControlChanged(channel)
				invoke(definition.callback, channel.Value, channel.Transparency)
				if multiple then
					invoke(config.callback, channel.Value, channel.Transparency, id)
				end
			end
		end
		function channel:SetTransparency(value, notify)
			assert(finite(value) and value >= 0 and value <= 1, "Transparency must be within 0\u{2013}1")
			if self._dead then
				return
			end
			self.Transparency = value
			changed(notify)
		end
		function channel:Set(value, notify, preserveHSV)
			assert(typeof(value) == "Color3", "Colorpicker value must be Color3")
			assert(
				finite(value.R)
					and finite(value.G)
					and finite(value.B)
					and value.R >= 0
					and value.R <= 1
					and value.G >= 0
					and value.G <= 1
					and value.B >= 0
					and value.B <= 1,
				"Colorpicker channels must be finite and within 0\u{2013}1"
			)
			if self._dead then
				return
			end
			if not preserveHSV then
				local hue, saturation, brightness = value:ToHSV()
				if saturation > 0 and brightness > 0 then
					self.Hue = hue
				end
				if brightness > 0 then
					self.Saturation = saturation
				end
				self.Brightness = brightness
			end
			self.Value = value
			changed(notify)
		end
	end
	if multiple then
		component.Colors, component.ColorOrder, component.ColorNames = {}, {}, {}
		component.ActiveColor = config.colors[1].id
		for _, definition in ipairs(config.colors) do
			local id = definition.id
			local channel = {
				_dead = false,
			}
			component.Colors[id] = channel
			table.insert(component.ColorOrder, id)
			component.ColorNames[id] = definition.text or id
			initialize(channel, definition, id)
		end
		function component:Set(value, notify, preserveHSV)
			self.Colors[self.ActiveColor]:Set(value, notify, preserveHSV)
		end
		function component:SetTransparency(value, notify)
			self.Colors[self.ActiveColor]:SetTransparency(value, notify)
		end
		function component:SelectColor(id)
			assert(self.Colors[id] ~= nil, "Unknown color ID")
			if self._dead or self.ActiveColor == id then
				return
			end
			local popover = owner._openDropdown
			if popover and popover.Owner == self and popover.EndColorEdit then
				popover.EndColorEdit()
			end
			self.ActiveColor = id
			refresh()
		end
		local destroy = component.Destroy
		function component:Destroy()
			if self._dead then
				return
			end
			for _, channel in pairs(self.Colors) do
				channel._dead = true
			end
			destroy(self)
		end
	else
		initialize(component, config)
	end
	component.Resize = function()
		row.Size = UDim2.new(1, 0, 0, self.Compact and Theme.Mobile.ColorRowHeight or Theme.Sizes.ColorRowHeight)
		colorLabel.Position = UDim2.new()
		colorLabel.Size = UDim2.new(1, -45, 0, Theme.Sizes.LabelHeight)
	end
	component:Connect(trigger.Activated, function()
		self:_OpenColorpicker(component)
	end)
	refresh()
	component.Resize()
	local registered, issue = pcall(function()
		if multiple then
			for _, definition in ipairs(config.colors) do
				local childConfig = table.clone(definition)
				childConfig.parent = parent
				childConfig.text = text .. "/" .. definition.id
				childConfig.flag = definition.flag or (config.flag and config.flag .. "/" .. definition.id)
				if config.persist == false then
					childConfig.persist = false
				end
				self:_RegisterConfig(component.Colors[definition.id], childConfig, "color")
			end
		else
			self:_RegisterConfig(component, config, "color")
		end
	end)
	if not registered then
		component:Destroy()
		error(issue, 0)
	end
	self:_Describe(component, config)
	return component
end
function Library:_OpenColorpicker(component: any)
	if self._popup or (self.ModalLayer and self.ModalLayer.Visible) then
		return
	end
	if self._openDropdown and self._openDropdown.Owner == component then
		self:_CloseDropdown()
		return
	end
	self:_CloseDropdown(true)
	if component._dead or not self._visible then
		return
	end
	local trigger = component.Trigger
	local margin = Theme.Sizes.ViewportMargin
	local rootSize = self.Root.AbsoluteSize
	local tabHeight = component.Colors and 38 or 0
	local function selected()
		return component.Colors and component.Colors[component.ActiveColor] or component
	end
	local width, height = 296, 362 + tabHeight
	local scale = math.min(
		self.Scale.Scale,
		math.max(1, rootSize.X - 2 * margin) / width,
		math.max(1, rootSize.Y - 2 * margin) / height
	)
	local bounds = trigger.AbsolutePosition - self.Root.AbsolutePosition
	local dismiss = create("TextButton", {
		Name = "DismissArea",
		Parent = self.PopoverLayer,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 1,
	})
	local host = create("CanvasGroup", {
		Name = "PopoverHost",
		Parent = self.PopoverLayer,
		Size = UDim2.fromOffset(width, height),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	})
	host.ZIndex = 2
	create("UIScale", { Parent = host, Scale = scale })
	local y = bounds.Y + trigger.AbsoluteSize.Y + 6
	if y + height * scale > rootSize.Y - margin then
		y = bounds.Y - height * scale - 6
	end
	host.Position = UDim2.fromOffset(
		math.clamp(
			bounds.X + trigger.AbsoluteSize.X - width * scale,
			margin,
			math.max(margin, rootSize.X - width * scale - margin)
		),
		math.clamp(y, margin, math.max(margin, rootSize.Y - height * scale - margin))
	)
	local panel = frame("ColorPicker", host, UDim2.fromScale(1, 1))
	paint(panel, "BackgroundColor3", "Popover")
	panel.BackgroundTransparency = 0
	corner(panel, Theme.Radius.Dropdown)
	stroke(panel, "DropdownBorder")
	label(panel, "Title", "Color picker", 12, "Text", UDim2.fromOffset(272, 24), UDim2.fromOffset(12, 8))
	local white = Color3.new(1, 1, 1)
	local black = Color3.new(0, 0, 0)
	local function surface(name: string, position: UDim2, size: UDim2): TextButton
		if position.Y.Offset >= 178 then
			position = position + UDim2.fromOffset(0, tabHeight)
		end
		return create("TextButton", {
			Name = name,
			Parent = panel,
			Position = position,
			Size = size,
			BackgroundColor3 = white,
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
		})
	end
	local saturationValue = surface("SaturationValue", UDim2.fromOffset(12, 36), UDim2.fromOffset(272, 130))
	corner(saturationValue, 4)
	local saturation = frame("Saturation", saturationValue, UDim2.fromScale(1, 1))
	saturation.BackgroundColor3 = white
	saturation.BackgroundTransparency = 0
	corner(saturation, 4)
	create(
		"UIGradient",
		{ Parent = saturation, Color = ColorSequence.new(white, white), Transparency = NumberSequence.new(0, 1) }
	)
	local shade = frame("ValueShade", saturationValue, UDim2.fromScale(1, 1))
	shade.BackgroundColor3 = black
	shade.BackgroundTransparency = 0
	corner(shade, 4)
	create("UIGradient", { Parent = shade, Rotation = 90, Transparency = NumberSequence.new(1, 0) })
	local cursor = frame("Cursor", saturationValue, UDim2.fromOffset(10, 10))
	cursor.AnchorPoint = Vector2.new(0.5, 0.5)
	cursor.BackgroundColor3 = white
	cursor.BackgroundTransparency = 0
	cursor.ZIndex = 3
	create("UICorner", { Parent = cursor, CornerRadius = UDim.new(0.5, 0) })
	stroke(cursor, Color3.fromRGB(139, 153, 174))
	local hue = surface("Hue", UDim2.fromOffset(12, 178), UDim2.fromOffset(272, 18))
	corner(hue, 4)
	local hueKeys = {}
	for index = 0, 6 do
		table.insert(hueKeys, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV(index / 6, 1, 1)))
	end
	create("UIGradient", { Parent = hue, Color = ColorSequence.new(hueKeys) })
	local hueCursor = frame("Cursor", hue, UDim2.new(0, 3, 1, 4))
	hueCursor.AnchorPoint = Vector2.new(0.5, 0.5)
	hueCursor.BackgroundColor3 = white
	hueCursor.BackgroundTransparency = 0
	corner(hueCursor, 2)
	stroke(hueCursor, Color3.fromRGB(139, 153, 174))
	local transparencyBar = surface("Transparency", UDim2.fromOffset(12, 208), UDim2.fromOffset(272, 18))
	checkerboard(transparencyBar, 34, 2)
	corner(transparencyBar, 4)
	local transparencyColor = frame("Color", transparencyBar, UDim2.fromScale(1, 1))
	transparencyColor.BackgroundTransparency = 0
	corner(transparencyColor, 4)
	create("UIGradient", { Parent = transparencyColor, Transparency = NumberSequence.new(0, 1) })
	local transparencyCursor = frame("Cursor", transparencyBar, UDim2.new(0, 3, 1, 4))
	transparencyCursor.AnchorPoint = Vector2.new(0.5, 0.5)
	transparencyCursor.BackgroundColor3 = white
	transparencyCursor.BackgroundTransparency = 0
	corner(transparencyCursor, 2)
	stroke(transparencyCursor, Color3.fromRGB(139, 153, 174))
	local indicators = { [saturationValue] = cursor, [hue] = hueCursor, [transparencyBar] = transparencyCursor }
	local indicatorScales = {}
	local surfaceBorders = {}
	for target, indicator in indicators do
		indicator.ZIndex = 3
		indicatorScales[target] = create("UIScale", { Parent = indicator, Scale = 1 })
		surfaceBorders[target] = stroke(target, Color3.fromRGB(139, 153, 174))
		surfaceBorders[target].Transparency = 0.65
	end
	local previewBase = frame("PreviewBase", panel, UDim2.fromOffset(44, 30), UDim2.fromOffset(240, 258 + tabHeight))
	checkerboard(previewBase, 4, 3)
	corner(previewBase, 4)
	local preview = frame("Preview", previewBase, UDim2.fromScale(1, 1))
	corner(preview, 4)
	stroke(previewBase, "Border")
	local function field(name: string, x: number, y: number, fieldWidth: number): TextBox
		local box = create("TextBox", {
			Name = name,
			Parent = panel,
			Position = UDim2.fromOffset(x, y + tabHeight),
			Size = UDim2.fromOffset(fieldWidth, 30),
			BackgroundColor3 = "Control",
			BorderSizePixel = 0,
			Font = Enum.Font.GothamMedium,
			TextSize = 11 * Theme.Sizes.FontScale,
			TextColor3 = "Text",
			Text = "",
			ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextWrapped = false,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ClipsDescendants = true,
		})
		corner(box, 4)
		stroke(box, "Border")
		create("UIPadding", { Parent = box, PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) })
		return box
	end
	label(panel, "HexLabel", "HEX", 10, "TextMuted", UDim2.fromOffset(96, 20), UDim2.fromOffset(12, 234 + tabHeight))
	label(
		panel,
		"TransparencyLabel",
		"Transp. %",
		10,
		"TextMuted",
		UDim2.fromOffset(108, 20),
		UDim2.fromOffset(120, 234 + tabHeight)
	)
	local hex = field("Hex", 12, 258, 96)
	local transparencyInput = field("TransparencyInput", 120, 258, 68)
	local red, green, blue = field("R", 12, 320, 48), field("G", 72, 320, 48), field("B", 132, 320, 48)
	for index, name in { "R", "G", "B" } do
		label(
			panel,
			name .. "Label",
			name,
			10,
			"TextMuted",
			UDim2.fromOffset(48, 20),
			UDim2.fromOffset(12 + (index - 1) * 60, 296 + tabHeight)
		)
	end
	local connections = {}
	local function connect(signal: any, fn: any)
		table.insert(connections, signal:Connect(fn))
	end
	local tabs = {}
	if component.Colors then
		local strip = create("ScrollingFrame", {
			Name = "ColorTabs",
			Parent = panel,
			Position = UDim2.fromOffset(12, 178),
			Size = UDim2.fromOffset(272, 28),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			ScrollBarThickness = 2,
			ScrollingDirection = Enum.ScrollingDirection.X,
			ClipsDescendants = true,
		})
		create("UIListLayout", {
			Parent = strip,
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 6),
		})
		local tabWidth = if #component.ColorOrder == 1 then 272 else 133
		for index, id in ipairs(component.ColorOrder) do
			local button = create("TextButton", {
				Name = "ColorTab" .. index,
				Parent = strip,
				Size = UDim2.fromOffset(tabWidth, 26),
				LayoutOrder = index,
				Text = "",
				Font = Enum.Font.GothamMedium,
				TextSize = 10 * Theme.Sizes.FontScale,
				TextColor3 = "TextSecondary",
				BackgroundColor3 = "Control",
				BorderSizePixel = 0,
				AutoButtonColor = false,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
			})
			button:SetAttribute("ColorId", id)
			corner(button, 4)
			local caption = label(
				button,
				"ColorName",
				component.ColorNames[id],
				10,
				"TextSecondary",
				UDim2.new(1, -32, 1, 0),
				UDim2.fromOffset(26, 0)
			)
			caption.TextTruncate = Enum.TextTruncate.AtEnd
			local swatch = frame("TabSwatch", button, UDim2.fromOffset(14, 14), UDim2.new(0, 6, 0.5, 0))
			swatch.AnchorPoint = Vector2.new(0, 0.5)
			corner(swatch, 3)
			tabs[id] = { Button = button, Swatch = swatch, Label = caption }
			connect(button.Activated, function()
				component:SelectColor(id)
			end)
		end
	end
	local commitFields, skipFocusLost = {}, {}
	local drag: any = nil
	local hovered: any = nil
	local function feedback(target: any, active: boolean)
		self:_Animate(indicatorScales[target], 0.12, { Scale = active and 1.25 or 1 })
		self:_Animate(
			surfaceBorders[target],
			0.12,
			{ Transparency = active and 0.1 or (hovered == target and 0.35 or 0.65) }
		)
	end
	local function refresh(instant: boolean?)
		for id, tab in pairs(tabs) do
			local color = component.Colors[id]
			local active = component.ActiveColor == id
			paint(tab.Button, "BackgroundColor3", active and "Accent" or "Control")
			paint(tab.Label, "TextColor3", active and "Text" or "TextSecondary")
			tab.Button.BackgroundTransparency = active and 0.7 or 0
			tab.Button:SetAttribute("Selected", active)
			tab.Swatch.BackgroundColor3 = color.Value
			tab.Swatch.BackgroundTransparency = color.Transparency
		end
		local value = selected().Value
		saturationValue.BackgroundColor3 = Color3.fromHSV(selected().Hue, 1, 1)
		local positions = {
			[cursor] = UDim2.fromScale(selected().Saturation, 1 - selected().Brightness),
			[hueCursor] = UDim2.fromScale(selected().Hue, 0.5),
			[transparencyCursor] = UDim2.fromScale(selected().Transparency, 0.5),
		}
		for indicator, position in positions do
			if instant then
				indicator.Position = position
			else
				self:_Animate(indicator, 0.075, { Position = position })
			end
		end
		preview.BackgroundColor3 = value
		preview.BackgroundTransparency = selected().Transparency
		transparencyColor.BackgroundColor3 = value
		transparencyInput.Text = string.format("%.1f", selected().Transparency * 100)
		hex.Text = "#" .. string.upper(value:ToHex())
		red.Text = tostring(math.round(value.R * 255))
		green.Text = tostring(math.round(value.G * 255))
		blue.Text = tostring(math.round(value.B * 255))
	end
	self._openDropdown = {
		Owner = component,
		Host = host,
		Dismiss = dismiss,
		Connections = connections,
		Refresh = refresh,
		EndColorEdit = function()
			if drag then
				feedback(drag.Surface, false)
				drag = nil
			end
			local focused = UserInputService:GetFocusedTextBox()
			if focused and focused:IsDescendantOf(host) then
				if commitFields[focused] then
					commitFields[focused]()
					skipFocusLost[focused] = true
				end
				focused:ReleaseFocus()
			end
		end,
		Cleanup = function()
			drag = nil
			local focused = UserInputService:GetFocusedTextBox()
			if focused and focused:IsDescendantOf(host) then
				focused:ReleaseFocus()
			end
		end,
	}
	self.PopoverLayer.Visible = true
	trigger:SetAttribute("Expanded", true)
	local function update(input: InputObject)
		if not drag then
			return
		end
		local target = drag.Surface
		local size = target.AbsoluteSize
		if size.X <= 0 or size.Y <= 0 then
			return
		end
		local position = target.AbsolutePosition
		local x = math.clamp((input.Position.X - position.X) / size.X, 0, 1)
		if target == transparencyBar then
			selected():SetTransparency(x, x ~= selected().Transparency)
			return
		elseif target == hue then
			selected().Hue = x
		else
			selected().Saturation = x
			selected().Brightness = 1 - math.clamp((input.Position.Y - position.Y) / size.Y, 0, 1)
		end
		local value = Color3.fromHSV(selected().Hue, selected().Saturation, selected().Brightness)
		selected():Set(value, value ~= selected().Value, true)
	end
	for _, target in
		{
			saturationValue,
			hue,
			transparencyBar,
		}
	do
		connect(target.MouseEnter, function()
			hovered = target
			feedback(target, drag and drag.Surface == target or false)
		end)
		connect(target.MouseLeave, function()
			if hovered == target then
				hovered = nil
			end
			feedback(target, drag and drag.Surface == target or false)
		end)
		connect(target.InputBegan, function(input: InputObject)
			if
				drag
				or (
					input.UserInputType ~= Enum.UserInputType.MouseButton1
					and input.UserInputType ~= Enum.UserInputType.Touch
				)
			then
				return
			end
			local focused = UserInputService:GetFocusedTextBox()
			if focused then
				focused:ReleaseFocus()
			end
			drag = { Surface = target, Input = input }
			feedback(target, true)
			update(input)
		end)
	end
	connect(UserInputService.InputChanged, function(input: InputObject)
		if
			drag
			and (
				input == drag.Input
				or (
					drag.Input.UserInputType == Enum.UserInputType.MouseButton1
					and input.UserInputType == Enum.UserInputType.MouseMovement
				)
			)
		then
			update(input)
		end
	end)
	connect(UserInputService.InputEnded, function(input: InputObject)
		if
			drag
			and (
				input == drag.Input
				or (
					drag.Input.UserInputType == Enum.UserInputType.MouseButton1
					and input.UserInputType == Enum.UserInputType.MouseButton1
				)
			)
		then
			update(input)
			feedback(drag.Surface, false)
			drag = nil
		end
	end)
	connect(UserInputService.WindowFocusReleased, function()
		if drag then
			feedback(drag.Surface, false)
		end
		drag = nil
	end)
	commitFields[hex] = function()
		local text = string.match(hex.Text, "^%s*(.-)%s*$") or ""
		text = string.gsub(text, "^#", "")
		if (#text == 3 or #text == 6) and string.match(text, "^%x+$") then
			if #text == 3 then
				text = string.gsub(text, ".", "%0%0")
			end
			local value = Color3.fromHex(text)
			selected():Set(value, value ~= selected().Value)
		end
		refresh()
	end
	local channels = { red, green, blue }
	commitFields[transparencyInput] = function()
		local number = tonumber(transparencyInput.Text)
		if finite(number) and number >= 0 and number <= 100 then
			local value = number / 100
			selected():SetTransparency(value, value ~= selected().Transparency)
		end
		refresh()
	end
	for index, box in channels do
		commitFields[box] = function()
			local number = tonumber(box.Text)
			if finite(number) and number >= 0 and number <= 255 then
				local value = selected().Value
				local rgb = { value.R, value.G, value.B }
				rgb[index] = math.round(number) / 255
				value = Color3.new(rgb[1], rgb[2], rgb[3])
				selected():Set(value, value ~= selected().Value)
			end
			refresh()
		end
	end
	for box, commit in pairs(commitFields) do
		connect(box.FocusLost, function()
			if skipFocusLost[box] then
				skipFocusLost[box] = nil
			else
				commit()
			end
		end)
	end
	connect(dismiss.Activated, function()
		self:_CloseDropdown()
	end)
	connect(trigger:GetPropertyChangedSignal("AbsolutePosition"), function()
		self:_CloseDropdown()
	end)
	connect(UserInputService.InputBegan, function(input: InputObject)
		if input.KeyCode == Enum.KeyCode.Escape then
			self:_CloseDropdown()
		end
	end)
	refresh(true)
	self:_EnterPopover(host)
end
function Library:CreateDivider(config: { parent: Instance }): Frame
	assert(type(config) == "table", "CreateDivider expects a configuration table")
	local parent = config.parent
	local row = self:_Row(parent, "DividerRow", 1)
	local line = frame("Line", row, UDim2.new(1, 0, 0, 1))
	paint(line, "BackgroundColor3", "Stroke")
	line.BackgroundTransparency = 0
	return row
end
function Library:CreateText(config: { parent: Instance, text: string, color: Color3? }): TextLabel
	assert(type(config) == "table", "CreateText expects a configuration table")
	local parent, text, color = config.parent, config.text, config.color
	local row = self:_Row(parent, "TextRow", 0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	local textLabel = label(row, "Text", text, 12, color or "TextSecondary", UDim2.new(1, 0, 0, 0))
	textLabel.AutomaticSize = Enum.AutomaticSize.Y
	textLabel.TextWrapped = true
	textLabel.TextTruncate = Enum.TextTruncate.None
	return textLabel
end
function Library:CreateTag(config: { parent: Instance, text: string, color: Color3? }): TextLabel
	assert(type(config) == "table", "CreateTag expects a configuration table")
	local parent, text, color = config.parent, config.text, config.color
	local row = self:_Row(parent, "TagRow", 22)
	local tag = label(row, "Tag", text, 9, color or "Accent", UDim2.new(0, 0, 0, 22))
	tag.AutomaticSize = Enum.AutomaticSize.X
	tag.TextXAlignment = Enum.TextXAlignment.Center
	tag.TextTruncate = Enum.TextTruncate.None
	paint(tag, "BackgroundColor3", color or "Accent")
	tag.BackgroundTransparency = 0.9
	create("UIPadding", { Parent = tag, PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) })
	corner(tag, 4)
	return tag
end
function Library:_Animate(instance: Instance, duration: number, goals: { [string]: any }, completed: (() -> ())?)
	if self._destroyed or self._destroying then
		return
	end
	self._motionGoals = self._motionGoals or {}
	self._motionGoals[instance] = { Goals = goals, Duration = duration, Completed = completed }
	goals = resolveGoals(instance, goals)
	self._motionConnections = self._motionConnections or {}
	local connection = self._motionConnections[instance]
	if connection then
		connection:Disconnect()
		self._motionConnections[instance] = nil
	end
	local previous = self._visualTweens[instance]
	if previous then
		previous:Cancel()
		previous:Destroy()
	end
	if duration <= 0 or self:_ReducedMotion() then
		self._visualTweens[instance] = nil
		self._motionGoals[instance] = nil
		for property, value in goals do
			(instance :: any)[property] = value
		end
		if completed then
			completed()
		end
		return
	end
	local tween = TweenService:Create(
		instance,
		TweenInfo.new(duration, Theme.Motion.EasingStyle, Theme.Motion.EasingDirection),
		goals
	)
	self._visualTweens[instance] = tween
	self._motionConnections[instance] = tween.Completed:Connect(function(state)
		if self._visualTweens[instance] ~= tween then
			return
		end
		self._motionConnections[instance]:Disconnect()
		self._motionConnections[instance] = nil
		self._visualTweens[instance] = nil
		self._motionGoals[instance] = nil
		tween:Destroy()
		if state == Enum.PlaybackState.Completed and completed then
			completed()
		end
	end)
	tween:Play()
end
function Library:_CancelMotionTree(root: Instance, rootOnly: boolean?)
	local remove = {}
	for instance in self._visualTweens do
		if instance == root or (not rootOnly and instance:IsDescendantOf(root)) then
			table.insert(remove, instance)
		end
	end
	for _, instance in remove do
		if self._motionGoals then
			self._motionGoals[instance] = nil
		end
		local connection = self._motionConnections and self._motionConnections[instance]
		if connection then
			connection:Disconnect()
			self._motionConnections[instance] = nil
		end
		local tween = self._visualTweens[instance]
		tween:Cancel()
		tween:Destroy()
		self._visualTweens[instance] = nil
	end
end
function Library:_EnterPopover(host: CanvasGroup)
	local destination = host.Position
	host.Position = destination + UDim2.fromOffset(0, 4)
	host.GroupTransparency = 1
	self:_Animate(host, Theme.Motion.Enter, {
		Position = destination,
		GroupTransparency = 0,
	})
end
function Library:_FinishView(view: any)
	if view.Finished then
		return
	end
	view.Finished = true
	if self._closingViews then
		self._closingViews[view] = nil
	end
	self:_CancelMotionTree(view.Host)
	view.Host:Destroy()
	local backdrop = view.Dimmer or view.Dismiss
	self:_CancelMotionTree(backdrop)
	backdrop:Destroy()
	local active = if view.Dimmer then self._popup else self._openDropdown
	local closing = false
	for other in self._closingViews or {} do
		if other.Layer == view.Layer then
			closing = true
			break
		end
	end
	view.Layer.Visible = active ~= nil or closing
	if view.OnClosed and not self._destroyed and not self._destroying then
		view.OnClosed()
	end
end
function Library:_FinishClosingViews(layer: Instance?)
	local views = {}
	for view in self._closingViews or {} do
		if layer == nil or view.Layer == layer then
			table.insert(views, view)
		end
	end
	for _, view in views do
		self:_FinishView(view)
	end
end
function Library:_RetireView(view: any, instant: boolean?)
	if instant then
		self:_FinishView(view)
		return
	end
	self._closingViews = self._closingViews or {}
	self._closingViews[view] = true
	if view.Dimmer then
		self:_Animate(view.Dimmer, Theme.Motion.Exit, { BackgroundTransparency = 1 })
	end
	self:_Animate(
		view.Host,
		Theme.Motion.Exit,
		{ Position = view.Host.Position + UDim2.fromOffset(0, 6), GroupTransparency = 1 },
		function()
			self:_FinishView(view)
		end
	)
end
function Library:SelectTab(tabName: string)
	assert(not self._destroyed, "Window destroyed")
	local selected = nil
	for _, tab in self._tabs do
		if tab.Name == tabName then
			selected = tab
			break
		end
	end
	assert(selected, "Unknown tab: " .. tabName)
	self:_ShowTab(selected)
end
function Library:_ShowTab(selected)
	self:_ClearFeedback()
	local tabName = if selected then selected.Name else nil
	local changed = self.ActiveTab ~= selected
	self:_CloseToggleOptions(true)
	self:_CloseDropdown()
	self:_CancelSlider()
	local focused = UserInputService:GetFocusedTextBox()
	if focused then
		focused:ReleaseFocus()
	end
	self.ContentScroll.Visible = false
	for _, tab in self._tabs do
		local active = tab == selected
		tab.Page.Visible = active
		tab.Fade.Visible = active
		self:_Animate(
			tab.Button,
			Theme.Motion.Fast,
			{ BackgroundColor3 = active and "TabSelected" or "TabHover", BackgroundTransparency = active and 0 or 1 }
		)
		self:_Animate(tab.Label, Theme.Motion.Fast, { TextColor3 = active and "Text" or "TextSecondary" })
		tab.Button:SetAttribute("Selected", active)
		tab.Marker.Visible = active
	end
	self.ActiveTab = selected
	local overview = self._overview
	overview.active = selected == nil
	overview.page.Visible = overview.active
	overview.button:SetAttribute("Selected", overview.active)
	paint(overview.button, "BackgroundColor3", if overview.active then "TabSelected" else "TabHover")
	overview.button.BackgroundTransparency = if overview.active then 0 else 1
	overview.marker.Visible = overview.active
	paint(overview.label, "TextColor3", if overview.active then "Text" else "TextSecondary")
	if overview.active then
		self:_RefreshOverview()
	end
	if selected then
		self:_BindLocale(self.HeaderTitle, "Text", tabName)
		self:_BindLocale(self.HeaderSubtitle, "Text", function()
			return self:_Translate(self.Title) .. " / " .. self:_Translate(tabName)
		end)
	else
		self:_OverviewTitle()
	end
	self.Gui:SetAttribute("ActiveTab", tabName)
	if changed and selected then
		selected.Fade.GroupTransparency = 1
		self:_Animate(selected.Fade, Theme.Motion.Enter, { GroupTransparency = 0 })
	end
end
function Library:_OverviewTitle()
	local overview = self._overview
	if not overview then
		return
	end
	local title = "Overview"
	for _, tab in self._tabs do
		if
			tab.Name == "Home"
			or tab.Name == "首页"
			or self:_Translate(tab.Name) == localText(self, "Home", "首页")
		then
			title = "Lunar Overview"
			break
		end
	end
	local text = if title == "Overview"
		then localText(self, "Home", "首页")
		else localText(self, title, "Lunar 概览")
	overview.label.Text = text
	if overview.active then
		self:_BindLocale(self.HeaderTitle, "Text", function()
			return text
		end)
		self:_BindLocale(self.HeaderSubtitle, "Text", function()
			return self:_Translate(self.Title) .. " / " .. text
		end)
	end
end

function Library:_LayoutOverview(dimensions)
	local overview = self._overview
	if not overview or not self.ContentScroll then
		return
	end
	local inset = dimensions.ContentPaddingX
	overview.page.Position = UDim2.fromOffset(inset, dimensions.HeaderHeight + dimensions.ContentPaddingTop)
	overview.page.Size = UDim2.new(1, -2 * inset, 1, -dimensions.HeaderHeight - dimensions.ContentPaddingTop)
	overview.button.Size = UDim2.new(1, 0, 0, dimensions.TabHeight)
	local columns = if self.Compact then 2 else 4
	overview.grid.FillDirectionMaxCells = columns
	overview.grid.CellSize = UDim2.new(1 / columns, if columns == 2 then -6 else -9, 0, 100)
	overview.metrics.Size = UDim2.new(1, 0, 0, if columns == 2 then 210 else 100)
	overview.identity.Size = UDim2.new(if self.Compact then 1 else 0.62, -108, 0, 36)
	overview.username.Size = UDim2.new(if self.Compact then 1 else 0.62, -108, 0, 22)
	overview.details.Visible = not self.Compact
end

local function metricIcon(parent, index)
	local tone = if index == 3 then "Success" else "Accent"
	local badge = frame("MetricIcon", parent, UDim2.fromOffset(27, 27), UDim2.fromOffset(12, 12))
	paint(badge, "BackgroundColor3", tone)
	badge.BackgroundTransparency = 0.88
	corner(badge, 7)
	local function mark(x, y, width, height, radius)
		local shape = frame("Mark", badge, UDim2.fromOffset(width, height), UDim2.fromOffset(x, y))
		paint(shape, "BackgroundColor3", tone)
		shape.BackgroundTransparency = 0
		corner(shape, radius)
		return shape
	end
	if index <= 2 then
		local heights = if index == 1 then { 8, 14, 11 } else { 5, 9, 14 }
		for bar, height in heights do
			mark(6 + (bar - 1) * 6, 20 - height, 3, height, 1)
		end
	elseif index == 3 then
		mark(10, 5, 7, 7, 4)
		mark(6, 14, 15, 7, 4)
	else
		local face = mark(6, 6, 15, 15, 8)
		face.BackgroundTransparency = 1
		stroke(face, tone).Thickness = 1.5
		mark(13, 9, 2, 6, 1)
		mark(13, 13, 4, 2, 1)
	end
end

function Library:_InitOverview(gameName)
	self:CreateSidebar({})
	self:CreateContentArea({})
	local overview = { active = true, started = os.time(), values = {}, chips = {} }
	self._overview = overview
	local button = create("TextButton", {
		Name = "LunarOverviewTab",
		Parent = self.Navigation,
		Text = "",
		LayoutOrder = 0,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		BackgroundColor3 = "TabSelected",
	})
	corner(button, 8)
	overview.button = button
	overview.label = label(button, "Label", "", 12, "Text", UDim2.new(1, -34, 1, 0), UDim2.fromOffset(17, 0))
	local marker = frame("Selection", button, UDim2.fromOffset(3, 20), UDim2.new(0, 4, 0.5, -10))
	marker.BackgroundTransparency = 0
	paint(marker, "BackgroundColor3", "Accent")
	corner(marker, 3)
	overview.marker = marker
	local page = create("ScrollingFrame", {
		Name = "LunarOverview",
		Parent = self.Content,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = "Border",
	})
	overview.page = page
	list(page, 14)
	local hero = frame("Identity", page, UDim2.new(1, 0, 0, 166))
	hero.LayoutOrder = 1
	hero.BackgroundTransparency = 0
	hero.BackgroundColor3 = Color3.new(1, 1, 1)
	corner(hero, 12)
	overview.gradient = create("UIGradient", { Parent = hero, Rotation = 18 })
	local avatar = create("ImageLabel", {
		Name = "Avatar",
		Parent = hero,
		Size = UDim2.fromOffset(70, 70),
		Position = UDim2.fromOffset(20, 48),
		BackgroundColor3 = "Control",
		BorderSizePixel = 0,
	})
	corner(avatar, 35)
	stroke(avatar, "Accent")
	overview.avatar = avatar
	overview.greeting =
		label(hero, "Greeting", "", 10, "TextSecondary", UDim2.new(1, -120, 0, 22), UDim2.fromOffset(106, 45))
	overview.identity = label(
		hero,
		"DisplayName",
		"",
		19,
		"Text",
		UDim2.new(0.62, -108, 0, 36),
		UDim2.fromOffset(106, 66)
	)
	overview.identity.Font = Enum.Font.GothamBold
	local username = label(
		hero,
		"Username",
		"",
		10,
		"TextSecondary",
		UDim2.new(0.62, -108, 0, 22),
		UDim2.fromOffset(106, 103)
	)
	overview.username = username
	local details = frame("Details", hero, UDim2.new(0.34, -12, 1, 0), UDim2.fromScale(0.66, 0))
	overview.details = details
	overview.clock = label(details, "Time", "—", 16, "Text", UDim2.new(1, -6, 0, 32), UDim2.fromOffset(0, 56))
	local gameLabel = label(
		details,
		"Game",
		gameName or game.Name or self.Title,
		10,
		"TextSecondary",
		UDim2.new(1, -6, 0, 26),
		UDim2.fromOffset(0, 91)
	)
	overview.clock.TextXAlignment = Enum.TextXAlignment.Right
	gameLabel.TextXAlignment = Enum.TextXAlignment.Right
	local metrics = frame("Metrics", page, UDim2.new(1, 0, 0, 100))
	metrics.LayoutOrder = 2
	overview.metrics = metrics
	overview.grid = create(
		"UIGridLayout",
		{ Parent = metrics, CellPadding = UDim2.fromOffset(10, 10), SortOrder = Enum.SortOrder.LayoutOrder }
	)
	for index, name in { "FPS", "Ping", "Players", "Session" } do
		local card = frame(name, metrics, UDim2.new())
		card.LayoutOrder = index
		self:_TintSurface(card, "Group")
		paint(card, "BackgroundColor3", "Group")
		corner(card, 12)
		stroke(card, "GroupBorder")
		metricIcon(card, index)
		local caption =
			label(card, "Caption", name, 10, "TextSecondary", UDim2.new(1, -53, 0, 27), UDim2.fromOffset(46, 12))
		local value = label(card, "Value", "—", 18, "Text", UDim2.new(1, -20, 0, 38), UDim2.fromOffset(12, 48))
		value.Font = Enum.Font.GothamBold
		overview.values[index] = { caption = caption, value = value }
	end
	local enabled = frame("Enabled", page, UDim2.new(1, 0, 0, 0))
	enabled.LayoutOrder = 3
	enabled.AutomaticSize = Enum.AutomaticSize.Y
	self:_TintSurface(enabled, "Group")
	paint(enabled, "BackgroundColor3", "Group")
	corner(enabled, 12)
	stroke(enabled, "GroupBorder")
	create("UIPadding", {
		Parent = enabled,
		PaddingLeft = UDim.new(0, 14),
		PaddingRight = UDim.new(0, 14),
		PaddingTop = UDim.new(0, 12),
		PaddingBottom = UDim.new(0, 14),
	})
	list(enabled, 8)
	local heading = frame("Heading", enabled, UDim2.new(1, 0, 0, 28))
	heading.LayoutOrder = 1
	list(heading, 8, Enum.FillDirection.Horizontal)
	local title = label(heading, "Title", "", 12, "Text", UDim2.fromOffset(0, 28))
	title.AutomaticSize = Enum.AutomaticSize.X
	title.Font = Enum.Font.GothamMedium
	overview.enabledTitle = title
	local badge = label(heading, "Count", "0", 10, "Success", UDim2.fromOffset(26, 28))
	badge.AutomaticSize = Enum.AutomaticSize.X
	badge.LayoutOrder = 2
	badge.TextXAlignment = Enum.TextXAlignment.Center
	badge.BackgroundTransparency = 0.88
	paint(badge, "BackgroundColor3", "Success")
	corner(badge, 8)
	overview.count = badge
	overview.tags = frame("Tags", enabled, UDim2.new(1, 0, 0, 0))
	overview.tags.LayoutOrder = 2
	overview.tags.AutomaticSize = Enum.AutomaticSize.Y
	create("UIListLayout", {
		Parent = overview.tags,
		FillDirection = Enum.FillDirection.Horizontal,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 6),
		Wraps = true,
	})
	self:_Connect(button.Activated, function()
		if not self._popup then
			self:_ShowTab(nil)
		end
	end)
	self:_Connect(button.MouseEnter, function()
		if not overview.active then
			button.BackgroundTransparency = 0
		end
	end)
	self:_Connect(button.MouseLeave, function()
		if not overview.active then
			button.BackgroundTransparency = 1
		end
	end)
	self:_PaintOverview()
	self:_ShowTab(nil)
end

function Library:_PaintOverview()
	local overview = self._overview
	if not overview then
		return
	end
	local colors = self._palettes[self.ThemeName]
	overview.gradient.Color = ColorSequence.new(colors.OverviewStart, colors.OverviewEnd)
end

function Library:_RefreshOverview()
	local overview, h = self._overview, self._hud
	updateClock(self, h)
	overview.clock.Text = h.time or "—"
	overview.greeting.Text = localText(self, "Welcome", "欢迎")
	local seconds = math.max(0, os.time() - overview.started)
	local playersOk, players = pcall(function()
		return Players:GetPlayers()
	end)
	local values = {
		h.fps and tostring(h.fps) or "—",
		if h.ping and h.ping ~= "--" then h.ping .. " ms" else "—",
		if playersOk then tostring(#players) else "—",
		string.format("%02d:%02d", math.floor(seconds / 60), seconds % 60),
	}
	for index, item in overview.values do
		item.value.Text = values[index]
		item.caption.Text = localText(
			self,
			({ "FPS", "Latency", "Online", "Session" })[index],
			({ "帧率", "延迟", "在线", "本次时长" })[index]
		)
	end
	local panelOwners = {}
	for _, component in self._components do
		if component.OptionsPanel then
			panelOwners[component.OptionsPanel] = component
		end
	end
	local byPage, totals, count = {}, {}, 0
	for _, component in self._components do
		if component.OverviewToggle and not component._dead and component.Value then
			local node, enabled = component.Row, true
			while node and not node:IsDescendantOf(self.Content) do
				local owner = panelOwners[node]
				if owner then
					enabled = enabled and (not owner.OverviewToggle or owner.Value == true)
					node = owner.Row
				else
					node = node.Parent
				end
			end
			if enabled and node then
				for _, tab in self._tabs do
					if node:IsDescendantOf(tab.Page) then
						local text = self:_Translate(component.OverviewToggle)
						byPage[tab] = byPage[tab] or {}
						table.insert(byPage[tab], text)
						totals[text] = (totals[text] or 0) + 1
						count += 1
						break
					end
				end
			end
		end
	end
	overview.enabledTitle.Text = localText(self, "Enabled", "已开启")
	overview.count.Text = tostring(count)
	local entries, key = {}, {}
	for _, tab in self._tabs do
		for _, text in byPage[tab] or {} do
			local caption = if totals[text] > 1 then text .. " / " .. self:_Translate(tab.Name) else text
			table.insert(entries, { tab = tab, caption = caption })
			table.insert(key, string.format("%q %q", tab.Name, caption))
		end
	end
	local signature = self.Language .. table.concat(key, " ")
	if overview.signature == signature then
		return
	end
	overview.signature = signature
	for _, chip in overview.chips do
		chip:Destroy()
	end
	table.clear(overview.chips)
	if count == 0 then
		table.insert(
			overview.chips,
			label(
				overview.tags,
				"Empty",
				localText(self, "No enabled switches", "暂无已开启的开关"),
				10,
				"TextSecondary",
				UDim2.new(1, 0, 0, 28)
			)
		)
	end
	for index, entry in entries do
		local chip = create("TextButton", {
			Name = "EnabledSwitch",
			Parent = overview.tags,
			LayoutOrder = index,
			Size = UDim2.fromOffset(math.clamp(keyWidth(entry.caption, 10) + 34, 56, 230), 30),
			Text = "",
			AutoButtonColor = false,
			BackgroundColor3 = "Control",
			BorderSizePixel = 0,
		})
		corner(chip, 8)
		local dot = frame("Status", chip, UDim2.fromOffset(6, 6), UDim2.new(0, 9, 0.5, -3))
		dot.BackgroundTransparency = 0
		paint(dot, "BackgroundColor3", "Success")
		corner(dot, 3)
		label(chip, "Caption", entry.caption, 10, "Text", UDim2.new(1, -27, 1, 0), UDim2.fromOffset(21, 0))
		chip.MouseEnter:Connect(function()
			paint(chip, "BackgroundColor3", "Hover")
		end)
		chip.MouseLeave:Connect(function()
			paint(chip, "BackgroundColor3", "Control")
		end)
		chip.Activated:Connect(function()
			if not self._popup then
				self:SelectTab(entry.tab.Name)
			end
		end)
		table.insert(overview.chips, chip)
	end
end

local rosterColors = { Whitelist = Color3.fromRGB(101, 203, 145), Blacklist = Color3.fromRGB(237, 114, 114) }
local rosterLabels = {
	None = "无",
	Whitelist = "白名单",
	Blacklist = "黑名单",
	Online = "在线",
	Offline = "离线",
	["No other players"] = "暂无其他玩家",
	Players = "玩家",
	["No matching players"] = "没有匹配的玩家",
	["Username, display name or UserID"] = "用户名、昵称或 UserID",
}
local function rosterId(player)
	assert(typeof(player) == "Instance" and player:IsA("Player"), "Expected Player")
	return tostring(player.UserId)
end
function Library:GetPlayerStatus(player)
	local id = rosterId(player)
	local entry = self._roster and self._roster.Records[id]
	return if entry then entry.Status else "None"
end
function Library:IsWhitelisted(player)
	return self:GetPlayerStatus(player) == "Whitelist"
end
function Library:IsBlacklisted(player)
	return self:GetPlayerStatus(player) == "Blacklist"
end
function Library:SetPlayerStatus(player, status)
	local roster = assert(self._roster, "Call tab:PlayerList() first")
	local id = rosterId(player)
	assert(id ~= tostring(self.Player.UserId), "Local player is excluded")
	assert(status == "None" or rosterColors[status], "Invalid player status")
	roster.Change(id, status, player)
end
function Library:_CreateRoster(tab, columns, options)
	assert(not self._destroyed and type(options) == "table", "Invalid PlayerList")
	if self._roster then
		assert(self._roster.Tab == tab, "Only one PlayerList per window")
		return self._roster.Handle
	end
	assert(options.callback == nil or type(options.callback) == "function", "Expected callback")
	assert(options.persist == nil or type(options.persist) == "boolean", "Expected persist boolean")
	assert(
		not tab.MainColumn:GetAttribute("NextLayoutOrder") and not tab.OtherColumn:GetAttribute("NextLayoutOrder"),
		"PlayerList needs an empty tab"
	)
	columns.Roster = true
	tab.OtherColumn.Visible = false
	local root = tab.MainColumn
	root.Size = UDim2.new(1, 0, 0, 0)
	columns.MainLayout.Padding = UDim.new(0, 8)
	root:SetAttribute("ConfigExcluded", true)
	root:SetAttribute("LocaleExcluded", true)
	local records, online, cards = {}, {}, {}
	local roster = { Tab = tab, Records = records, Handle = table.freeze({ Tab = tab }) }
	self._roster = roster
	local localId = tostring(self.Player.UserId)
	local config = self.Configuration
	local path = config.Folder .. "/" .. config.InitialProfile .. "/PlayerList.json"
	local persist = options.persist ~= false and config.IO ~= nil
	local function chinese()
		return baseLocale(self.Language) == "zh"
	end
	local function text(key)
		return self:_Translate(key, rosterLabels[key])
	end
	local function storageError(issue)
		persist = false
		self:Notify({ title = "PlayerList", message = tostring(issue):sub(1, 512), duration = 5 })
	end
	if persist then
		local data, issue = self:_ConfigRead(path)
		if issue or (data ~= nil and type(data) ~= "table") then
			storageError(issue or "Invalid PlayerList data")
		elseif data then
			for id, entry in data do
				if
					type(id) ~= "string"
					or not id:match("^%-?%d+$")
					or type(entry) ~= "table"
					or not rosterColors[entry.Status]
					or type(entry.Name) ~= "string"
					or type(entry.DisplayName) ~= "string"
				then
					storageError("Invalid PlayerList record")
					break
				end
				if id ~= localId then
					records[id] = entry
				end
			end
		end
	end
	local writing, dirty = false, false
	local function save()
		if not persist then
			return
		end
		if writing then
			dirty = true
			return
		end
		writing = true
		repeat
			dirty = false
			local ok, issue = self:_ConfigWrite(path, records)
			if not ok then
				if self._roster == roster then
					storageError(issue)
				end
				break
			end
		until not dirty
		writing = false
	end
	local header = frame("RosterHeader", root, UDim2.new(1, 0, 0, 30))
	local heading = label(header, "PlayerCount", "", 12, "TextSecondary", UDim2.new(0.45, -8, 1, 0))
	local search = create("TextBox", {
		Name = "PlayerSearch",
		Parent = header,
		Size = UDim2.new(0.55, 0, 1, 0),
		Position = UDim2.fromScale(0.45, 0),
		BackgroundColor3 = "Control",
		BorderSizePixel = 0,
		Font = Enum.Font.GothamMedium,
		TextSize = 11 * Theme.Sizes.FontScale,
		TextColor3 = "Text",
		PlaceholderColor3 = "TextMuted",
		Text = "",
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	corner(search, 4)
	stroke(search, "Border")
	create("UIPadding", { Parent = search, PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) })
	self:_BindLocale(search, "PlaceholderText", function()
		return text("Username, display name or UserID")
	end)
	local empty = label(root, "EmptyRoster", "", 12, "TextMuted", UDim2.new(1, 0, 0, 80))
	empty.TextXAlignment = Enum.TextXAlignment.Center
	local count, serial, matched, query = 0, 0, 0, ""
	local function updateCount()
		empty.Visible = matched == 0
		self:_BindLocale(empty, "Text", function()
			return text(if query == "" then "No other players" else "No matching players")
		end)
		self:_BindLocale(heading, "Text", function()
			return text("Players") .. "  ·  " .. (if query == "" then "" else matched .. "/") .. count
		end)
	end
	local function filterCard(id, card)
		local visible = query == ""
			or string.find(id, query, 1, true) ~= nil
			or string.find(string.lower(card.Username.Text), query, 1, true) ~= nil
			or string.find(string.lower(card.Display.Text), query, 1, true) ~= nil
		if visible ~= card.Matched then
			matched += if visible then 1 else -1
			card.Matched = visible
		end
		card.Frame.Visible = visible
	end
	self:_Connect(search:GetPropertyChangedSignal("Text"), function()
		query = string.lower(string.match(search.Text, "^%s*(.-)%s*$"))
		for id, card in cards do
			filterCard(id, card)
		end
		updateCount()
	end)
	local function render(id)
		local current, entry, card = online[id], records[id], cards[id]
		local status = if entry then entry.Status else "None"
		if not current and status ~= "Blacklist" then
			if card then
				cards[id] = nil
				local index = table.find(self._components, card.Menu)
				if index then
					table.remove(self._components, index)
				end
				card.Menu:Destroy()
				card.Frame:Destroy()
				count -= 1
				if card.Matched then
					matched -= 1
				end
				updateCount()
			end
			return
		end
		if not card then
			serial += 1
			local row = frame("Player_" .. id, root, UDim2.new(1, 0, 0, 64))
			row.BackgroundTransparency = 0
			paint(row, "BackgroundColor3", "Group")
			corner(row, Theme.Radius.Group)
			stroke(row, "Border")
			local avatar = create("ImageLabel", {
				Name = "Avatar",
				Parent = row,
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(44, 44),
				Position = UDim2.fromOffset(10, 10),
				Image = "rbxthumb://type=AvatarHeadShot&id=" .. id .. "&w=150&h=150",
				ScaleType = Enum.ScaleType.Crop,
			})
			corner(avatar, 9)
			local display = label(row, "DisplayName", "", 12, "Text", UDim2.fromOffset(0, 25), UDim2.fromOffset(66, 7))
			local username =
				label(row, "Username", "", 10, "TextSecondary", UDim2.new(0.825, -81, 0, 22), UDim2.fromOffset(66, 34))
			local presence = label(row, "Presence", "", 9, "TextMuted", UDim2.fromOffset(0, 22))
			presence.AutomaticSize = Enum.AutomaticSize.X
			presence.TextTruncate = Enum.TextTruncate.None
			presence.TextXAlignment = Enum.TextXAlignment.Center
			presence.BackgroundTransparency = 0.9
			presence.AnchorPoint = Vector2.new(0, 0.5)
			create("UIPadding", { Parent = presence, PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) })
			corner(presence, 4)
			local slot = frame("Status", row, UDim2.new(0.175, -5, 1, 0), UDim2.new(0.825, -5, 0, 0))
			local menu = self:CreateDropdown({
				parent = slot,
				text = "",
				persist = false,
				options = { "None", "Whitelist", "Blacklist" },
				default = status,
				optionColors = rosterColors,
				callback = function(value)
					if self._roster == roster and cards[id] == card then
						roster.Change(id, value, online[id])
					end
				end,
			})
			menu.StatusText = text
			local function positionTag()
				local scale = guiScale(row)
				local available =
					math.max(0, math.floor((row.AbsoluteSize.X * 0.825 - presence.AbsoluteSize.X) / scale) - 89)
				display.Size = UDim2.fromOffset(available, 25)
				local nameWidth = math.min(available, math.ceil(display.TextBounds.X / scale))
				presence.Position = UDim2.fromOffset(74 + nameWidth, 19.5)
			end
			menu:Connect(row:GetPropertyChangedSignal("AbsoluteSize"), positionTag)
			menu:Connect(presence:GetPropertyChangedSignal("AbsoluteSize"), positionTag)
			menu:Connect(display:GetPropertyChangedSignal("TextBounds"), positionTag)
			menu.Resize = function()
				positionTag()
				menu.Row.Size = UDim2.fromScale(1, 1)
				menu.Trigger.Size =
					UDim2.new(1, 0, 0, if self.Compact then Theme.Mobile.InputHeight else Theme.Sizes.InputHeight)
			end
			menu.Resize()
			card = {
				Frame = row,
				Menu = menu,
				Display = display,
				Username = username,
				Presence = presence,
				Order = serial,
				Matched = false,
			}
			cards[id] = card
			count += 1
		end
		local info = current or entry
		card.Display.Text = info.DisplayName
		card.Username.Text = "@" .. info.Name
		filterCard(id, card)
		updateCount()
		card.Frame.LayoutOrder = card.Order + (if current then 0 else 1000000)
		local tint = if current then "Success" else "TextMuted"
		paint(card.Presence, "TextColor3", tint)
		paint(card.Presence, "BackgroundColor3", tint)
		self:_BindLocale(card.Presence, "Text", function()
			return text(if online[id] then "Online" else "Offline")
		end)
		card.Menu:Set(status, false)
	end
	function roster.Change(id, status, player)
		local old = if records[id] then records[id].Status else "None"
		if status == old then
			return
		end
		local info = online[id] or records[id] or player
		records[id] = if status == "None"
			then nil
			else { Name = info.Name, DisplayName = info.DisplayName, Status = status }
		render(id)
		save()
		invoke(options.callback, online[id] or player, status, old, tonumber(id))
	end
	local function notify(player, joined)
		local suffix = if chinese()
			then (if joined then " 加入了服务器。" else " 离开了服务器。")
			else (if joined then " joined the server." else " left the server.")
		self:Notify({
			title = text("Blacklist"),
			message = player.DisplayName .. " (@" .. player.Name .. ")" .. suffix,
			duration = 5,
		})
	end
	local function join(player, initial)
		local id = rosterId(player)
		if self._roster ~= roster or id == localId or online[id] == player then
			return
		end
		local entry = records[id]
		local wasOnline = online[id] ~= nil
		online[id] = player
		local changed = entry and (entry.Name ~= player.Name or entry.DisplayName ~= player.DisplayName)
		if changed then
			entry.Name, entry.DisplayName = player.Name, player.DisplayName
		end
		render(id)
		if not initial and not wasOnline and entry and entry.Status == "Blacklist" then
			notify(player, true)
		end
		if changed and not initial then
			save()
		end
		return changed
	end
	self:_Connect(Players.PlayerAdded, function(player)
		join(player, false)
	end)
	self:_Connect(Players.PlayerRemoving, function(player)
		local id = rosterId(player)
		if self._roster ~= roster or online[id] ~= player then
			return
		end
		online[id] = nil
		render(id)
		if records[id] and records[id].Status == "Blacklist" then
			notify(player, false)
		end
	end)
	local changed = false
	for _, player in Players:GetPlayers() do
		if join(player, true) then
			changed = true
		end
	end
	for id, entry in records do
		if entry.Status == "Blacklist" and not online[id] then
			render(id)
		end
	end
	if changed then
		save()
	end
	updateCount()
	return roster.Handle
end
function Library:AddTab(config: { name: string, icon: (number | string)? }): any
	assert(type(config) == "table", "AddTab expects a configuration table")
	local tabName = config.name
	local icon = resolveIcon(config.icon)
	assert(type(tabName) == "string" and #tabName > 0 and #tabName <= 60, "Tab name must be 1 to 60 bytes")
	for _, tab in self._tabs do
		assert(tab.Name ~= tabName, "Duplicate tab: " .. tabName)
	end
	self:CreateSidebar({})
	self:CreateContentArea({})
	local button = create("TextButton", {
		Name = tabName .. "Tab",
		Parent = self.Navigation,
		Size = UDim2.new(1, 0, 0, 43),
		Text = "",
		BackgroundColor3 = "TabHover",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		LayoutOrder = #self._tabs + 1,
	})
	corner(button, 8)
	local marker = frame("Selection", button, UDim2.fromOffset(3, 20), UDim2.new(0, 4, 0.5, -10))
	marker.BackgroundTransparency = 0
	paint(marker, "BackgroundColor3", "Accent")
	corner(marker, 3)
	marker.Visible = false
	local textLabel =
		label(button, "Label", tabName, 12, "TextSecondary", UDim2.new(1, -30, 1, 0), UDim2.fromOffset(17, 0))
	addIcon(textLabel, icon, "TextSecondary")
	local fade = create("CanvasGroup", {
		Name = "PageTransition",
		Parent = self.Content,
		Size = self.ContentScroll.Size,
		Position = self.ContentScroll.Position,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.None,
		Visible = false,
	})
	local page = create("ScrollingFrame", {
		Name = tabName,
		Parent = fade,
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.new(),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 5,
		ScrollBarImageColor3 = "Border",
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ClipsDescendants = true,
		Visible = false,
	})
	page:SetAttribute("ConfigScope", tabName)
	create("UIPadding", { Parent = page, PaddingBottom = UDim.new(0, Theme.Sizes.ContentPaddingBottom) })
	self:_Connect(page:GetPropertyChangedSignal("CanvasPosition"), function()
		self:_CloseDropdown()
	end)
	local body = create("Frame", {
		Name = "PageContent",
		Parent = page,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	})
	create("UIPadding", { Name = "StrokeClearance", Parent = body, PaddingBottom = UDim.new(0, 4) })
	local columns = self:CreateColumns({ parent = body })
	local tab = {
		Name = tabName,
		Button = button,
		Label = textLabel,
		Page = page,
		Fade = fade,
		MainColumn = columns.MainColumn,
		OtherColumn = columns.OtherColumn,
		Columns = columns.Columns,
		Marker = marker,
	}
	local owner = self
	function tab:PlayerList(options)
		return owner:_CreateRoster(self, columns, options or {})
	end
	table.insert(self._tabs, tab)
	self:_Connect(button.Activated, function()
		if not self._popup then
			self:SelectTab(tabName)
		end
	end)
	self:_Connect(button.MouseEnter, function()
		if self.ActiveTab ~= tab then
			self:_Animate(button, Theme.Motion.Fast, { BackgroundColor3 = "TabHover", BackgroundTransparency = 0 })
		end
	end)
	self:_Connect(button.MouseLeave, function()
		local active = self.ActiveTab == tab
		self:_Animate(button, Theme.Motion.Fast, {
			BackgroundColor3 = active and "TabSelected" or "TabHover",
			BackgroundTransparency = active and 0 or 1,
		})
	end)
	self:_ApplyLayout()
	self:_OverviewTitle()
	return tab
end
function Library:CreateTab(config: { name: string, icon: (number | string)? }): any
	return self:AddTab(config)
end
function Library:SetLocale(locale: string)
	local language = self:_ResolveLocale(locale)
	assert(language, "Unsupported locale: " .. tostring(locale))
	if self._destroyed then
		return
	end
	local changed = self.Language ~= language
	self.Language = language
	self:_CloseBindings()
	self:_RefreshLocale()
	self:_OverviewTitle()
	Overlays.refresh(self)
	self.Gui:SetAttribute("LunarLanguage", language)
	for _, binding in self._settingsText or {} do
		binding.Instance[binding.Property] = self:_Translate(binding.English, binding.Chinese)
	end
	for _, dropdown in pairs({ self.LanguageDropdown, self.AccountLanguageDropdown }) do
		if dropdown.Value ~= language then
			dropdown:Set(language, false)
		end
	end
	if changed then
		self:_ConfigurationChanged()
	end
end
function Library:SetLanguage(language: string)
	self:SetLocale(language)
end
local function profileName(value: any): boolean
	if
		type(value) ~= "string"
		or #value == 0
		or #value > 48
		or not value:match("^[%w_%- ]+$")
		or value:match("^%s")
		or value:match("%s$")
	then
		return false
	end
	local upper = string.upper(value)
	return upper ~= "SETTINGS"
		and upper ~= "CON"
		and upper ~= "PRN"
		and upper ~= "AUX"
		and upper ~= "NUL"
		and not upper:match("^COM%d$")
		and not upper:match("^LPT%d$")
end
function Library:_ConfigRead(path: string): (any, string?)
	local state = self.Configuration
	if not state or not state.IO then
		return nil, "File storage is unavailable in this environment."
	end
	local ok, result = pcall(function()
		if not state.IO.isfile(path) and not state.IO.isfile(path .. ".bak") then
			return nil
		end
		local source = if state.IO.isfile(path) then state.IO.readfile(path) else state.IO.readfile(path .. ".bak")
		assert(type(source) == "string" and #source <= 1048576, "Configuration file is too large")
		local decoded, value = pcall(game:GetService("HttpService").JSONDecode, game:GetService("HttpService"), source)
		if decoded then
			return value
		end
		if state.IO.isfile(path .. ".bak") then
			local backup = state.IO.readfile(path .. ".bak")
			assert(type(backup) == "string" and #backup <= 1048576, "Configuration backup is too large")
			return game:GetService("HttpService"):JSONDecode(backup)
		end
		error(value)
	end)
	return if ok then result else nil, if ok then nil else tostring(result)
end
function Library:_ConfigWrite(path: string, value: any): (boolean, string?)
	local state = self.Configuration
	if not state or not state.IO then
		return false, "File storage is unavailable in this environment."
	end
	local ok, result = pcall(function()
		local cursor = ""
		for segment in path:match("^(.+)/[^/]+$"):gmatch("[^/]+") do
			cursor = if cursor == "" then segment else cursor .. "/" .. segment
			if not state.IO.isfolder(cursor) then
				state.IO.makefolder(cursor)
			end
		end
		local source = game:GetService("HttpService"):JSONEncode(value)
		assert(#source <= 1048576, "Configuration file is too large")
		local temporary = path .. ".tmp"
		state.IO.writefile(temporary, source)
		assert(state.IO.readfile(temporary) == source, "Temporary configuration verification failed")
		if state.IO.isfile(path) then
			local previous = state.IO.readfile(path)
			local valid = pcall(game:GetService("HttpService").JSONDecode, game:GetService("HttpService"), previous)
			if valid then
				state.IO.writefile(path .. ".bak", previous)
				assert(state.IO.readfile(path .. ".bak") == previous, "Configuration backup verification failed")
			end
		end
		state.IO.writefile(path, source)
		assert(state.IO.readfile(path) == source, "Configuration write verification failed")
		state.IO.delfile(temporary)
	end)
	return ok, if ok then nil else tostring(result)
end
function Library:_ReadProfile(name: string)
	local state = self.Configuration
	local saved, issue = self:_ConfigRead(state.ProfilesFolder .. "/" .. name .. ".json")
	if saved == nil and not issue and state.LegacyPending and name == state.InitialProfile then
		local legacy, failure = self:_ConfigRead(state.Folder .. "/" .. name .. ".json")
		return legacy, failure, legacy ~= nil
	end
	return saved, issue, false
end
function Library:_SaveConfigPreferences(): (boolean, string?)
	local state = self.Configuration
	return self:_ConfigWrite(state.GameFolder .. "/settings.json", {
		version = 1,
		legacyPending = state.LegacyPending,
		selected = state.Selected,
		automation = { save = state.AutoSave, load = state.AutoLoad },
		profiles = state.Profiles,
	})
end
function Library:_SyncConfigurationUI()
	local state = self.Configuration
	if not state then
		return
	end
	for _, dropdown in pairs({ self.AccountConfigDropdown, self.ConfigDropdown }) do
		dropdown:Refresh(state.Profiles, state.Selected)
	end
	local automation = {}
	if state.AutoSave then
		table.insert(automation, "Save")
	end
	if state.AutoLoad then
		table.insert(automation, "Load")
	end
	for _, dropdown in pairs({ self.AccountAutomation, self.ConfigAutomation }) do
		dropdown:Set(automation, false)
	end
end
function Library:_InitConfiguration(options: any)
	options = options or {}
	assert(type(options) == "table", "configuration must be a table")
	local name = options.fileName or "Default"
	assert(profileName(name), "Invalid configuration fileName")
	local folder = options.customFolder
		or options.folderName
		or ("Lunar/Configs/" .. (self.Title:gsub("[^%w_%-]", "_")) .. "/" .. tostring(game.PlaceId))
	assert(
		type(folder) == "string"
			and #folder <= 200
			and folder:match("^[%w_/%- ]+$")
			and folder:sub(1, 1) ~= "/"
			and folder:sub(-1) ~= "/"
			and not folder:find("//", 1, true),
		"Invalid configuration folderName"
	)
	for segment in folder:gmatch("[^/]+") do
		assert(profileName(segment), "Invalid configuration folder segment")
	end
	assert(options.storage == nil or type(options.storage) == "table", "configuration.storage must be a table")
	local environment = options.storage or getfenv()
	local io = {}
	for _, key in { "isfile", "readfile", "writefile", "isfolder", "makefolder", "delfile" } do
		if type(environment[key]) ~= "function" then
			assert(options.storage == nil, "Missing configuration storage method: " .. key)
			io = nil
			break
		end
		io[key] = environment[key]
	end
	if io then
		io.listfiles = environment.listfiles
	end
	local state = {
		Folder = folder,
		GameFolder = folder .. "/" .. name,
		ProfilesFolder = folder .. "/" .. name .. "/Profiles",
		InitialProfile = name,
		Selected = name,
		Profiles = { name },
		AutoSave = options.autoSave ~= false,
		AutoLoad = options.autoLoad ~= false,
		IO = io,
		Controls = {},
		Excluded = {},
		Stored = {},
		Ready = false,
		Busy = false,
		Dirty = false,
		Suspended = false,
	}
	self.Configuration = state
	self.Flags = setmetatable({}, {
		__index = function(_, flag)
			return self:Get(flag)
		end,
		__newindex = function(_, flag, value)
			local ok, issue = self:Set(flag, value)
			assert(ok, issue)
		end,
		__iter = function()
			local snapshot = {}
			for flag in state.Controls do
				snapshot[flag] = self:Get(flag)
			end
			return next, snapshot, nil
		end,
	})
	if io and type(io.listfiles) == "function" then
		local ok, files = pcall(io.listfiles, state.ProfilesFolder)
		if ok and type(files) == "table" then
			for _, path in files do
				if type(path) == "string" then
					local parent, profile = path:gsub("\\", "/"):match("^(.*)/([^/]+)%.json$")
					if
						parent
						and ("/" .. parent):sub(-#state.ProfilesFolder - 1) == "/" .. state.ProfilesFolder
						and profileName(profile)
						and not table.find(state.Profiles, profile)
						and #state.Profiles < 100
					then
						table.insert(state.Profiles, profile)
					end
				end
			end
		end
	end
	if io then
		local preferences, issue = self:_ConfigRead(state.GameFolder .. "/settings.json")
		state.LegacyPending = false
		if preferences == nil and not issue and #state.Profiles == 1 then
			local legacyPath = folder .. "/" .. name .. ".json"
			local ok, exists = pcall(function()
				return io.isfile(legacyPath) or io.isfile(legacyPath .. ".bak")
			end)
			if ok then
				state.LegacyPending = exists == true
			else
				issue = tostring(exists)
			end
		end
		if issue then
			state.Error = issue
			state.Suspended = true
		elseif preferences ~= nil then
			local valid = type(preferences) == "table"
				and preferences.version == 1
				and profileName(preferences.selected)
				and type(preferences.automation) == "table"
				and type(preferences.automation.save) == "boolean"
				and type(preferences.automation.load) == "boolean"
				and type(preferences.profiles) == "table"
				and #preferences.profiles <= 100
			local seen = {}
			if valid then
				for index, item in preferences.profiles do
					if
						type(index) ~= "number"
						or index % 1 ~= 0
						or index < 1
						or index > #preferences.profiles
						or not profileName(item)
						or seen[item]
					then
						valid = false
						break
					end
					seen[item] = true
				end
			end
			if valid and seen[preferences.selected] then
				state.LegacyPending = preferences.legacyPending == true
				state.Selected, state.Profiles = preferences.selected, table.clone(preferences.profiles)
				state.AutoSave = options.autoSave ~= false and preferences.automation.save
				state.AutoLoad = options.autoLoad ~= false and preferences.automation.load
			else
				state.Error = "Invalid configuration preferences"
				state.Suspended = true
			end
		end
	end
	task.defer(function()
		if self._destroyed then
			return
		end
		if state.AutoLoad and not state.Suspended and state.IO then
			local saved, issue = self:_ReadProfile(state.Selected)
			if issue then
				state.Error = issue
				state.Suspended = true
			elseif saved ~= nil then
				local ok, failure = self:LoadConfiguration(state.Selected)
				if not ok then
					state.Error = failure
					state.Suspended = true
				end
			end
		end
		state.Ready = true
		self:_SyncConfigurationUI()
		if state.Error then
			self:Notify({ message = state.Error, duration = 5 })
		end
	end)
end
function Library:_ControlChanged(component: any)
	if component.ConfigKey then
		self:_ConfigurationChanged()
	end
end
function Library:_ConfigurationChanged()
	local state = self.Configuration
	if not state or state.Busy or self._destroyed or not state.Ready then
		return
	end
	state.Dirty = true
	if not state.AutoSave or state.Suspended or not state.IO then
		return
	end
	if state.Timer then
		pcall(task.cancel, state.Timer)
	end
	state.Timer = task.delay(0.65, function()
		state.Timer = nil
		if self._destroyed or not state.AutoSave or state.Suspended then
			return
		end
		local ok, issue = self:SaveConfiguration()
		if not ok then
			state.Error = issue
			state.Suspended = true
			self:Notify({ message = tostring(issue), duration = 5 })
		end
	end)
end
function Library:_ConfigValue(component: any): any
	local value = component.Value
	if component.BindActive and sameValue(value, component.BindActive.value) then
		value = component.BindActive.previous
	end
	if component.ConfigKind == "color" then
		return { color = value:ToHex(), transparency = component.Transparency }
	end
	return if type(value) == "table" then table.clone(value) else value
end
function Library:_ValidateConfigValue(component: any, value: any): boolean
	local kind = component.ConfigKind
	if kind == "toggle" then
		return type(value) == "boolean"
	end
	if kind == "slider" then
		return finite(value) and value >= component.Minimum and value <= component.Maximum
	end
	if kind == "input" then
		return type(value) == "string" and #value <= (component.MaxLength or 1024)
	end
	if kind == "color" then
		return type(value) == "table"
			and type(value.color) == "string"
			and #value.color == 6
			and value.color:match("^%x+$") ~= nil
			and finite(value.transparency)
			and value.transparency >= 0
			and value.transparency <= 1
	end
	if kind == "dropdown" then
		if not component.Multiple then
			return table.find(component.Options, value) ~= nil
		end
		if type(value) ~= "table" or #value > #component.Options then
			return false
		end
		for key, item in value do
			if
				type(key) ~= "number"
				or key % 1 ~= 0
				or key < 1
				or key > #value
				or not table.find(component.Options, item)
			then
				return false
			end
		end
		return true
	end
	return false
end
function Library:_ApplyConfigValue(component: any, value: any)
	if component.ConfigKind == "color" then
		component:SetTransparency(value.transparency, false)
		component:Set(Color3.fromHex(value.color), true)
	else
		component:Set(value, true, true)
	end
end
function Library:_RegisterConfig(component: any, config: any, kind: string)
	assert(config.persist == nil or type(config.persist) == "boolean", "Control persist must be boolean")
	local state = self.Configuration
	if not state then
		return
	end
	local current = config.parent
	while current and current ~= self.Gui do
		if current:GetAttribute("ConfigExcluded") then
			return
		end
		current = current.Parent
	end
	local key = config.flag
	if key == nil then
		local path = { config.text }
		current = config.parent
		while current and current ~= self.Window do
			local scope = current:GetAttribute("ConfigScope")
			if scope then
				table.insert(path, 1, scope)
			end
			current = current.Parent
		end
		key = table.concat(path, "/")
	end
	assert(type(key) == "string" and #key > 0 and #key <= 256, "Configuration flag must be 1\u{2013}256 bytes")
	assert(not state.Controls[key] or state.Controls[key]._dead, "Duplicate configuration flag: " .. key)
	assert(not state.Excluded[key] or state.Excluded[key]._dead, "Duplicate configuration flag: " .. key)
	Overlays.attach(self, component, config, kind)
	if config.persist == false then
		state.Controls[key] = nil
		state.Excluded[key] = component
		return
	end
	state.Excluded[key] = nil
	component.ConfigKind, component.ConfigKey = kind, key
	component.ConfigDefault = self:_ConfigValue(component)
	state.Controls[key] = component
	local originalSet = component.Set
	component.Set = function(control: any, ...: any)
		originalSet(control, ...)
		if not control._dead then
			self:_ControlChanged(control)
		end
	end
	if kind == "color" then
		local originalTransparency = component.SetTransparency
		component.SetTransparency = function(control: any, ...: any)
			originalTransparency(control, ...)
			if not control._dead then
				self:_ControlChanged(control)
			end
		end
	end
	if state.AutoLoad and state.Stored[key] ~= nil then
		local saved = state.Stored[key]
		if saved.kind == kind and self:_ValidateConfigValue(component, saved.value) then
			local wasBusy = state.Busy
			state.Busy = true
			local ok, issue = pcall(function()
				self:_ApplyConfigValue(component, saved.value)
				restoreBinds(self, component, saved.bindings)
				if saved.bindings then
					Overlays.refresh(self)
				end
			end)
			state.Busy = wasBusy
			if not ok then
				state.Suspended = true
				state.Error = tostring(issue)
				self:Notify({ message = state.Error, duration = 5 })
			end
		else
			state.Suspended = true
			state.Error = "Invalid configuration value: " .. key
			self:Notify({ message = state.Error, duration = 5 })
		end
	end
end
function Library:Get(flag: string): any
	local component = self.Configuration.Controls[flag]
	if component and not component._dead then
		local value = component.Value
		return if type(value) == "table" then table.clone(value) else value
	end
	return nil
end
function Library:Set(flag: string, value: any): (boolean, string?)
	local component = self.Configuration.Controls[flag]
	if not component or component._dead then
		return false, "Unknown configuration flag: " .. tostring(flag)
	end
	if component.ConfigKind == "color" and typeof(value) == "Color3" then
		value = { color = value:ToHex(), transparency = component.Transparency }
	end
	if not self:_ValidateConfigValue(component, value) then
		return false, "Invalid value for configuration flag: " .. flag
	end
	self:_ApplyConfigValue(component, value)
	return true
end
function Library:ResetDefaults(): (boolean, string?)
	local state = self.Configuration
	if not state or state.Busy then
		return false, "Configuration is unavailable or busy"
	end
	for key, component in state.Controls do
		if not component._dead and not self:_ValidateConfigValue(component, component.ConfigDefault) then
			return false, "Default is no longer available for configuration flag: " .. key
		end
	end
	self:_ReleaseBindings()
	state.Busy = true
	local ok, issue = pcall(function()
		for _, component in state.Controls do
			if not component._dead then
				self:_ApplyConfigValue(component, component.ConfigDefault)
			end
		end
	end)
	state.Busy = false
	self:_ConfigurationChanged()
	if not ok then
		return false, tostring(issue)
	end
	return true
end
function Library:SaveConfiguration(name: string?): (boolean, string?)
	local state = self.Configuration
	if not state then
		return false, "Configuration is not initialized"
	end
	name = name or state.Selected
	if not profileName(name) then
		return false, "Use 1\u{2013}48 letters, digits, spaces, - or _ for a profile name."
	end
	if not table.find(state.Profiles, name) and #state.Profiles >= 100 then
		return false, "Maximum of 100 profiles reached"
	end
	local values = if state.StoredName == name then table.clone(state.Stored) else {}
	for key, component in state.Excluded do
		if not component._dead then
			values[key] = nil
		end
	end
	for key, component in state.Controls do
		if not component._dead then
			values[key] =
				{ kind = component.ConfigKind, bindings = exportBinds(component), value = self:_ConfigValue(component) }
		end
	end
	local ok, issue = self:_ConfigWrite(state.ProfilesFolder .. "/" .. name .. ".json", {
		version = 1,
		values = values,
		overlays = {
			positions = table.clone(self._hud.positions),
			windows = table.clone(self._hud.windows),
			metrics = table.clone(self._hud.metrics),
		},
		theme = self.ThemeName or DefaultTheme,
		language = self.Language or "en",
	})
	if not ok then
		return false, issue
	end
	if name == state.InitialProfile then
		state.LegacyPending = false
	end
	state.Selected, state.Stored, state.Dirty, state.Suspended, state.StoredName = name, values, false, false, name
	state.Error = nil
	if not table.find(state.Profiles, name) then
		table.insert(state.Profiles, name)
		table.sort(state.Profiles)
	end
	local preferencesOK, preferencesIssue = self:_SaveConfigPreferences()
	self:_SyncConfigurationUI()
	return preferencesOK, preferencesIssue
end
function Library:LoadConfiguration(name: string?): (boolean, string?)
	local state = self.Configuration
	if not state then
		return false, "Configuration is not initialized"
	end
	name = name or state.Selected
	if not profileName(name) then
		return false, "Invalid profile name"
	end
	local saved, issue, legacy = self:_ReadProfile(name)
	if not table.find(state.Profiles, name) and #state.Profiles >= 100 then
		return false, "Maximum of 100 profiles reached"
	end
	if issue then
		return false, issue
	end
	if saved == nil then
		return false, "Profile does not exist: " .. name
	end
	if
		type(saved) ~= "table"
		or saved.version ~= 1
		or type(saved.values) ~= "table"
		or (saved.theme ~= "Default" and not findTheme(self._palettes, saved.theme))
		or not self:_ResolveLocale(saved.language)
	then
		return false, "Invalid configuration file"
	end
	local count = 0
	for key, entry in saved.values do
		count += 1
		if
			count > 1000
			or type(key) ~= "string"
			or #key > 256
			or type(entry) ~= "table"
			or type(entry.kind) ~= "string"
		then
			return false, "Invalid configuration values"
		end
		local component = state.Controls[key]
		if
			component
			and not component._dead
			and (entry.kind ~= component.ConfigKind or not self:_ValidateConfigValue(component, entry.value))
		then
			return false, "Invalid configuration value: " .. key
		end
	end
	if state.Timer then
		pcall(task.cancel, state.Timer)
		state.Timer = nil
	end
	state.Busy = true
	self:_CloseBindings()
	self:_ReleaseBindings()
	self:_CancelSlider()
	self:_CloseDropdown(true)
	local ok, failure = pcall(function()
		self:SetTheme(if saved.theme == "Default" then "Dark" else saved.theme)
		self:SetLocale(saved.language)
		for key, component in state.Controls do
			if not component._dead then
				local entry = saved.values[key]
				if entry then
					self:_ApplyConfigValue(component, entry.value)
				end
				restoreBinds(self, component, entry and entry.bindings)
			end
		end
		Overlays.load(self, saved.overlays)
	end)
	state.Busy = false
	if not ok then
		return false, tostring(failure)
	end
	if legacy then
		local copied, failure = self:_ConfigWrite(state.ProfilesFolder .. "/" .. name .. ".json", saved)
		if not copied then
			return false, failure
		end
	end
	if name == state.InitialProfile then
		state.LegacyPending = false
	end
	state.Selected, state.Stored, state.Dirty, state.Suspended, state.StoredName =
		name, saved.values, false, false, name
	state.Error = nil
	if not table.find(state.Profiles, name) then
		table.insert(state.Profiles, name)
		table.sort(state.Profiles)
	end
	self:_SyncConfigurationUI()
	if state.Ready then
		return self:_SaveConfigPreferences()
	end
	return true
end
function Library:DeleteConfiguration(name: string?): (boolean, string?)
	local state = self.Configuration
	if not state or not state.IO then
		return false, "File storage is unavailable in this environment."
	end
	name = name or state.Selected
	if not profileName(name) then
		return false, "Invalid profile name"
	end
	local path = state.ProfilesFolder .. "/" .. name .. ".json"
	local ok, issue = pcall(function()
		assert(state.IO.isfile(path), "Profile does not exist")
		state.IO.delfile(path)
		assert(not state.IO.isfile(path), "Profile deletion failed")
		for _, suffix in
			{
				".bak",
				".tmp",
			}
		do
			if state.IO.isfile(path .. suffix) then
				state.IO.delfile(path .. suffix)
			end
		end
	end)
	if not ok then
		return false, tostring(issue)
	end
	if state.Timer then
		pcall(task.cancel, state.Timer)
		state.Timer = nil
	end
	local index = table.find(state.Profiles, name)
	if index then
		table.remove(state.Profiles, index)
	end
	if #state.Profiles == 0 then
		state.Profiles = { state.InitialProfile }
	end
	if name == state.InitialProfile then
		state.LegacyPending = false
	end
	if state.Selected == name then
		state.Selected = state.Profiles[1]
		state.Stored = {}
		state.StoredName = nil
		state.Dirty = false
	end
	self:_SyncConfigurationUI()
	return self:_SaveConfigPreferences()
end
function Library:SetAutomation(options: { string }): (boolean, string?)
	local state = self.Configuration
	if not state then
		return false, "Configuration is not initialized"
	end
	for _, item in options do
		assert(item == "Save" or item == "Load", "Invalid automation option")
	end
	state.AutoSave, state.AutoLoad = table.find(options, "Save") ~= nil, table.find(options, "Load") ~= nil
	if state.Timer then
		pcall(task.cancel, state.Timer)
		state.Timer = nil
	end
	local ok, issue = self:_SaveConfigPreferences()
	if ok and state.AutoSave and not state.Suspended then
		self:_ConfigurationChanged()
	end
	self:_SyncConfigurationUI()
	return ok, issue
end
function Library:_ConfigAction(action: string, name: string?)
	local method = if action == "Save"
		then self.SaveConfiguration
		elseif action == "Load" then self.LoadConfiguration
		else self.DeleteConfiguration
	local ok, issue = method(self, name)
	self:Notify({
		message = if ok then action .. ": " .. (name or self.Configuration.Selected) else tostring(issue),
		duration = 3,
	})
end
function Library:Save(name: string?): (boolean, string?)
	return self:SaveConfiguration(name)
end
function Library:Load(name: string?): (boolean, string?)
	return self:LoadConfiguration(name)
end
function Library:DeleteConfig(name: string?): (boolean, string?)
	return self:DeleteConfiguration(name)
end
function Library:ListConfigs(): { string }
	return if self.Configuration then table.clone(self.Configuration.Profiles) else {}
end
function Library:_SettingsText(instance: any, property: string, english: string, chinese: string)
	local properties = self._localeBindings and self._localeBindings[instance]
	local binding = properties and properties[property]
	if binding then
		if binding.Connection then
			binding.Connection:Disconnect()
		end
		if binding.Destroying then
			binding.Destroying:Disconnect()
		end
		properties[property] = nil
	end
	self._settingsText = self._settingsText or {}
	table.insert(self._settingsText, { Instance = instance, Property = property, English = english, Chinese = chinese })
	instance[property] = self:_Translate(english, chinese)
end
function Library:_CreateLanguageDropdown(parent)
	local dropdown = self:CreateDropdown({
		parent = parent,
		text = "Language",
		options = localeOptions(self),
		default = self.Language,
		persist = false,
		callback = function(locale)
			self:SetLocale(locale)
		end,
	})
	dropdown.StatusText = function(id)
		return self.LocaleNames[id] or self.LocaleNames[baseLocale(id)] or id
	end
	dropdown:Set(self.Language, false)
	return dropdown
end
function Library:SetAnonymous(enabled: boolean)
	assert(not self._destroyed, "Window destroyed")
	assert(type(enabled) == "boolean", "Anonymous mode must be a boolean")
	self.Anonymous = enabled
	local userId = if enabled then 1 else self.Player.UserId
	local displayName = if enabled then "Roblox" else self.Player.DisplayName
	local username = if enabled then "@Roblox" else "@" .. self.Player.Name
	local image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", userId)
	self.Avatar.Image = image
	self.AccountName.Text = displayName
	self.AccountExpiry.Text = username
	self._overview.avatar.Image = image
	self._overview.identity.Text = displayName
	self._overview.username.Text = username
	if self.AccountAnonymousToggle and self.AccountAnonymousToggle.Value ~= enabled then
		self.AccountAnonymousToggle:Set(enabled, false)
	end
end

function Library:_CloseAccountSettings(instant: boolean?)
	if not self.SettingsPanel then
		return
	end
	self._settingsOpen = false
	self:_CloseDropdown(true)
	local focused = UserInputService:GetFocusedTextBox()
	if focused and focused:IsDescendantOf(self.SettingsPanel) then
		focused:ReleaseFocus()
	end
	self.AccountButton:SetAttribute("Expanded", false)
	if instant then
		self:_CancelMotionTree(self.SettingsPanel)
		self.SettingsLayer.Visible = false
		self.SettingsPanel.GroupTransparency = 1
	else
		self:_Animate(
			self.SettingsPanel,
			Theme.Motion.Exit,
			{ GroupTransparency = 1, Position = self.SettingsPanel.Position + UDim2.fromOffset(0, 6) },
			function()
				if not self._settingsOpen then
					self.SettingsLayer.Visible = false
				end
			end
		)
	end
end
function Library:_CreateProfileControls(parent: Instance, account: boolean)
	local state = self.Configuration
	local selected = if state then state.Selected else "Default"
	local name = self:CreateInput({
		parent = parent,
		text = "Name",
		placeholder = "Profile name",
		default = selected,
		persist = false,
	})
	local profiles = self:CreateDropdown({
		parent = parent,
		text = "Profile",
		options = if state then state.Profiles else { "Default" },
		default = selected,
		persist = false,
		callback = function(value)
			if not state then
				return
			end
			if state.Timer then
				pcall(task.cancel, state.Timer)
				state.Timer = nil
			end
			state.Selected = value
			name:Set(value, false)
			if state.AutoLoad then
				local ok, issue = self:LoadConfiguration(value)
				if not ok then
					state.Suspended = true
					self:Notify({ message = tostring(issue) })
				end
			else
				local ok, issue = self:_SaveConfigPreferences()
				if not ok then
					self:Notify({ message = tostring(issue) })
				end
			end
			self:_SyncConfigurationUI()
		end,
	})
	local automation = {}
	if not state or state.AutoSave then
		table.insert(automation, "Save")
	end
	if state and state.AutoLoad then
		table.insert(automation, "Load")
	end
	local automate = self:CreateDropdown({
		parent = parent,
		text = "Automation",
		options = { "Save", "Load" },
		default = automation,
		multiple = true,
		persist = false,
		callback = function(values)
			local ok, issue = self:SetAutomation(values)
			if not ok then
				self:Notify({ message = tostring(issue) })
			end
		end,
	})
	if account then
		self.AccountConfigName, self.AccountConfigDropdown, self.AccountAutomation = name, profiles, automate
	else
		self.ConfigName, self.ConfigDropdown, self.ConfigAutomation = name, profiles, automate
	end
	self:_SettingsText(name.Row:FindFirstChild("Label"), "Text", "Name", "\u{540d}\u{79f0}")
	self:_SettingsText(name.TextBox, "PlaceholderText", "Profile name", "\u{914d}\u{7f6e}\u{540d}\u{79f0}")
	self:_SettingsText(profiles.Row:FindFirstChild("Label"), "Text", "Profile", "\u{9009}\u{62e9}\u{914d}\u{7f6e}")
	self:_SettingsText(automate.Row:FindFirstChild("Label"), "Text", "Automation", "\u{81ea}\u{52a8}\u{5316}")
	local actions = self:_Row(parent, "ProfileActions", Theme.Sizes.ButtonHeight)
	list(actions, 8, Enum.FillDirection.Horizontal)
	for _, names in
		{
			{ "Save", "\u{4fdd}\u{5b58}" },
			{ "Load", "\u{52a0}\u{8f7d}" },
			{ "Delete", "\u{5220}\u{9664}" },
		}
	do
		local action = self:CreateButton({
			parent = actions,
			text = names[1],
			callback = function()
				self:_ConfigAction(names[1], if names[1] == "Save" then name.Value else profiles.Value)
			end,
		})
		self:_SettingsText(action.Button, "Text", names[1], names[2])
		local resize = action.Resize
		action.Resize = function()
			resize()
			action.Row.Size = UDim2.new(1 / 3, -16 / 3, 0, action.Row.Size.Y.Offset)
			actions.Size = UDim2.new(1, 0, 0, action.Row.Size.Y.Offset)
		end
		action.Resize()
	end
end
function Library:_CreateAccountSettings()
	local dismiss = create("TextButton", {
		Name = "DismissSettings",
		Parent = self.SettingsLayer,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		ZIndex = 1,
	})
	self.SettingsPanel = create("CanvasGroup", {
		Name = "AccountSettings",
		Parent = self.SettingsLayer,
		Size = UDim2.fromOffset(400, 492),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 2,
		GroupTransparency = 1,
	})
	self.SettingsPanel:SetAttribute("ConfigExcluded", true)
	self.SettingsPanel:SetAttribute("LocaleExcluded", true)
	self.SettingsScale = create("UIScale", { Parent = self.SettingsPanel, Scale = Theme.Sizes.UIScale })
	local surface = frame("Surface", self.SettingsPanel, UDim2.fromScale(1, 1))
	paint(surface, "BackgroundColor3", "Popover")
	surface.BackgroundTransparency = 0
	corner(surface, Theme.Radius.Group)
	stroke(surface, "DropdownBorder")
	local heading =
		label(surface, "Title", "UI settings", 13, "Text", UDim2.new(1, -32, 0, 28), UDim2.fromOffset(16, 12))
	self:_SettingsText(heading, "Text", "UI settings", "\u{754c}\u{9762}\u{8bbe}\u{7f6e}")
	local body = create("ScrollingFrame", {
		Name = "SettingsContent",
		Parent = surface,
		Size = UDim2.new(1, -32, 1, -56),
		Position = UDim2.fromOffset(16, 48),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = "Border",
		ClipsDescendants = true,
	})
	list(body, 8)
	create("UIPadding", { Parent = body, PaddingBottom = UDim.new(0, 8), PaddingRight = UDim.new(0, 4) })
	local function caption(control: any, english: string, chinese: string)
		self:_SettingsText(control.Row:FindFirstChild("Label"), "Text", english, chinese)
	end
	self.AccountThemeDropdown = self:CreateDropdown({
		parent = body,
		text = "Theme",
		options = self:_ThemeOptions(),
		default = self.ThemeName or DefaultTheme,
		callback = function(name)
			self:SetTheme(name)
		end,
	})
	caption(self.AccountThemeDropdown, "Theme", "\u{4e3b}\u{9898}")
	self.AccountLanguageDropdown = self:_CreateLanguageDropdown(body)
	caption(self.AccountLanguageDropdown, "Language", "\u{8bed}\u{8a00}")
	self.AccountAnonymousToggle = self:CreateToggle({
		parent = body,
		text = "Anonymous mode",
		default = self.Anonymous,
		persist = false,
		callback = function(enabled)
			self:SetAnonymous(enabled)
		end,
	})
	self.AccountAnonymousToggle.OverviewToggle = nil
	caption(self.AccountAnonymousToggle, "Anonymous mode", "\u{533f}\u{540d}\u{6a21}\u{5f0f}")
	self:CreateDivider({
		parent = body,
	})
	Overlays.settings(self, body, caption)
	local configLabel = self:CreateText({ parent = body, text = "Configuration" })
	self:_SettingsText(configLabel, "Text", "Configuration", "\u{914d}\u{7f6e}")
	self:_CreateProfileControls(body, true)
	self:_Connect(dismiss.Activated, function()
		self:_CloseAccountSettings()
	end)
end
function Library:OpenAccountSettings()
	if self._destroyed or not self._visible or self._popup or self.ModalLayer.Visible then
		return
	end
	self:CreateSidebar({})
	if self._settingsOpen then
		return
	end
	self:_CloseToggleOptions(true)
	if not self.SettingsPanel then
		self:_CreateAccountSettings()
	end
	self:_CloseDropdown(true)
	self:_CancelSlider()
	local size = self.Root.AbsoluteSize
	local margin = Theme.Sizes.ViewportMargin
	local scale =
		math.min(self.Scale.Scale, math.max(1, size.X - margin * 2) / 400, math.max(1, size.Y - margin * 2) / 492)
	self.SettingsScale.Scale = scale
	local position = self.AccountButton.AbsolutePosition - self.Root.AbsolutePosition
	local width, height = 400 * scale, 492 * scale
	self.SettingsPanel.Position = UDim2.fromOffset(
		math.clamp(position.X, margin, math.max(margin, size.X - width - margin)),
		math.clamp(position.Y - height, margin, math.max(margin, size.Y - height - margin))
	)
	self._settingsOpen = true
	self.SettingsLayer.Visible = true
	self.AccountButton:SetAttribute("Expanded", true)
	self:_EnterPopover(self.SettingsPanel)
end
function Library:CreateConfigurationPage(config: {}): any
	assert(type(config) == "table", "CreateConfigurationPage expects a configuration table")
	if self.ConfigurationPage then
		return self.ConfigurationPage
	end
	local tab = self:AddTab({
		name = "Configuration",
	})
	tab.Page:SetAttribute("ConfigExcluded", true)
	tab.Page:SetAttribute("LocaleExcluded", true)
	local profile = self:CreateGroup({ parent = tab.MainColumn, title = "PROFILES" })
	self:_CreateProfileControls(profile, false)
	local appearance = self:CreateGroup({ parent = tab.OtherColumn, title = "APPEARANCE" })
	self.ThemeDropdown = self:CreateDropdown({
		parent = appearance,
		text = "Theme",
		options = self:_ThemeOptions(),
		default = self.ThemeName or DefaultTheme,
		callback = function(name)
			self:SetTheme(name)
		end,
	})
	self.LanguageDropdown = self:_CreateLanguageDropdown(appearance)
	self:CreateToggle({ parent = appearance, text = "Interface animations", default = true })
	self:CreateDivider({ parent = appearance })
	self:CreateTag({ parent = appearance, text = "PREVIEW" })
	self:CreateText({
		parent = appearance,
		text = [[Theme changes apply immediately. Language applies to account settings. Animation options remain previews.]],
	})
	self.ConfigurationPage = tab
	return tab
end
function Library:_InitAdvancedLayers()
	self.ToastHost = frame("ToastHost", self.ToastLayer, UDim2.new(0, 315, 1, -40), UDim2.new(1, -20, 0, 20))
	self.ToastHost.AnchorPoint = Vector2.new(1, 0)
	self.ToastScale = create("UIScale", { Parent = self.ToastHost, Scale = Theme.Sizes.UIScale })
	list(self.ToastHost, 10)
end
function Library:_ResizeAdvancedLayers()
	if self.ToastHost then
		self.ToastHost.Size =
			UDim2.new(0, math.min(315, math.max(1, (self.Root.AbsoluteSize.X - 40) / Theme.Sizes.UIScale)), 1, -40)
	end
	if self._popup then
		self._popup.Host.Size =
			UDim2.fromOffset(math.min(420, math.max(1, (self.Root.AbsoluteSize.X - 32) / self.Scale.Scale)), 0)
	end
end
function Library:Notify(config: { icon: (number | string)?, title: string?, message: string, duration: number? }): any
	assert(type(config) == "table", "Notify expects a configuration table")
	local title, message, duration = config.title, config.message, config.duration
	local icon = resolveIcon(config.icon)
	assert(not self._destroyed, "Window destroyed")
	assert(
		(title == nil or (type(title) == "string" and #title <= 256)) and type(message) == "string" and #message <= 2048,
		"Notification text too long"
	)
	local hasTitle = title ~= nil and string.find(title, "%S") ~= nil
	duration = duration or 4
	assert(finite(duration) and duration >= 0, "Duration must be finite and nonnegative")
	duration = math.clamp(duration, 0.2, 60)
	local count = 0
	local oldest = nil
	for item in self._toasts do
		count += 1
		if not oldest or item.Order < oldest.Order then
			oldest = item
		end
	end
	if count >= 4 and oldest then
		oldest:Destroy()
	end
	self._toastSerial += 1
	local padding = if hasTitle then 13 else 9
	local minimumHeight = if hasTitle then math.ceil(22 * Theme.Sizes.FontScale + 4 + padding * 2) else 22 + padding * 2
	local slot = frame("ToastSlot", self.ToastHost, UDim2.new(1, 0, 0, minimumHeight))
	slot.LayoutOrder = self._toastSerial
	local toast = create("CanvasGroup", {
		Name = "Toast",
		Parent = slot,
		Size = UDim2.new(1, 24, 0, minimumHeight + 24),
		Position = UDim2.fromOffset(4, -8),
		GroupTransparency = 1,
		BorderSizePixel = 0,
	})
	toast.BackgroundTransparency = 1
	local shadow = frame("ToastShadow", toast, UDim2.fromScale(1, 1), UDim2.fromOffset(0, 2))
	shadow.ZIndex = 1
	shadowLayers(shadow)
	local surface = frame("Surface", toast, UDim2.new(1, -24, 1, -24), UDim2.fromOffset(12, 12))
	paint(surface, "BackgroundColor3", "Popover")
	surface.BackgroundTransparency = 0.02
	surface.ZIndex = 2
	corner(surface, Theme.Radius.Window)
	stroke(surface, "WindowBorder")
	local copy = frame("Copy", toast, UDim2.new(1, -52, 0, 0), UDim2.fromOffset(26, 12))
	copy.ZIndex = 3
	copy.AutomaticSize = Enum.AutomaticSize.Y
	create("UIPadding", { Parent = copy, PaddingTop = UDim.new(0, padding), PaddingBottom = UDim.new(0, padding) })
	list(copy, 4)
	if hasTitle then
		local heading = label(copy, "Title", title :: string, 12, "Text", UDim2.new(1, 0, 0, 0))
		addIcon(heading, icon, "Text")
		heading.LayoutOrder = 1
		heading.AutomaticSize = Enum.AutomaticSize.Y
		heading.TextWrapped = true
		heading.TextTruncate = Enum.TextTruncate.None
	end
	local body = label(
		copy,
		"Message",
		message,
		if hasTitle then 10 else 11,
		if hasTitle then "TextSecondary" else "Text",
		if hasTitle then UDim2.new(1, 0, 0, 0) else UDim2.new(1, 0, 0, 22)
	)
	body.LayoutOrder = 2
	if not hasTitle then
		addIcon(body, icon, "Text")
	end
	body.AutomaticSize = if hasTitle then Enum.AutomaticSize.Y else Enum.AutomaticSize.None
	body.TextWrapped = hasTitle
	body.TextTruncate = if hasTitle then Enum.TextTruncate.None else Enum.TextTruncate.AtEnd
	local owner = self
	local item: any = {
		Order = self._toastSerial,
		Slot = slot,
		Frame = toast,
		_dead = false,
		_closing = false,
	}
	local enter = TweenService:Create(
		toast,
		TweenInfo.new(Theme.Motion.ToastEnter, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Position = UDim2.fromOffset(-12, -12), GroupTransparency = 0 }
	)
	local exit = TweenService:Create(
		toast,
		TweenInfo.new(Theme.Motion.ToastExit, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{
			GroupTransparency = 1,
		}
	)
	local collapse: Tween? = nil
	local connections = {}
	local timer: thread? = nil
	local function resize()
		if item._dead or item._closing then
			return
		end
		local scale = if owner.ToastScale then owner.ToastScale.Scale else Theme.Sizes.UIScale
		local height = math.max(minimumHeight, copy.AbsoluteSize.Y / scale)
		slot.Size = UDim2.new(1, 0, 0, height)
		toast.Size = UDim2.new(1, 24, 0, height + 24)
	end
	table.insert(connections, copy:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize))
	function item:Destroy()
		if self._dead then
			return
		end
		self._dead = true
		if timer then
			pcall(task.cancel, timer)
			timer = nil
		end
		for _, connection in connections do
			connection:Disconnect()
		end
		enter:Cancel()
		exit:Cancel()
		enter:Destroy()
		exit:Destroy()
		if collapse then
			collapse:Cancel()
			collapse:Destroy()
		end
		slot:Destroy()
		owner._toasts[self] = nil
		if not next(owner._toasts) then
			owner.ToastLayer.Visible = false
		end
	end
	function item:Dismiss()
		if self._dead or self._closing then
			return
		end
		self._closing = true
		if timer then
			pcall(task.cancel, timer)
			timer = nil
		end
		enter:Cancel()
		exit:Play()
	end
	table.insert(
		connections,
		exit.Completed:Connect(function(state)
			if state == Enum.PlaybackState.Completed then
				local scale = if owner.ToastScale then owner.ToastScale.Scale else Theme.Sizes.UIScale
				local height = slot.AbsoluteSize.Y / scale
				slot.AutomaticSize = Enum.AutomaticSize.None
				slot.Size = UDim2.new(1, 0, 0, height)
				slot.ClipsDescendants = true
				toast.Visible = false
				collapse = TweenService:Create(
					slot,
					TweenInfo.new(Theme.Motion.ToastCollapse, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
					{ Size = UDim2.new(1, 0, 0, 0) }
				)
				table.insert(
					connections,
					collapse.Completed:Connect(function(collapseState)
						if collapseState == Enum.PlaybackState.Completed then
							item:Destroy()
						end
					end)
				)
				collapse:Play()
			end
		end)
	)
	self._toasts[item] = true
	self.ToastLayer.Visible = true
	enter:Play()
	timer = task.delay(duration + Theme.Motion.ToastEnter, function()
		timer = nil
		item:Dismiss()
	end)
	return item
end
function Library:_ClosePopup(notifyCancel: boolean, instant: boolean?, afterClose: any)
	local popup = self._popup
	if not popup then
		if instant then
			self:_FinishClosingViews(self.ModalLayer)
		end
		return
	end
	self._popup = nil
	for _, connection in popup.Connections do
		connection:Disconnect()
	end
	popup.Layer = self.ModalLayer
	popup.OnClosed = function()
		invoke(if notifyCancel then popup.Cancel else afterClose, nil)
	end
	self:_RetireView(popup, instant)
end
function Library:ShowPopup(config: { icon: (number | string)?, title: string, message: string, confirmCallback: any, cancelCallback: any }): any
	assert(type(config) == "table", "ShowPopup expects a configuration table")
	local title, message, confirmCallback, cancelCallback =
		config.title, config.message, config.confirmCallback, config.cancelCallback
	local icon = resolveIcon(config.icon)
	assert(not self._destroyed, "Window destroyed")
	assert(
		type(title) == "string" and type(message) == "string" and #title <= 256 and #message <= 2048,
		"Popup text too long"
	)
	assert(confirmCallback == nil or type(confirmCallback) == "function", "Confirm callback must be function")
	assert(cancelCallback == nil or type(cancelCallback) == "function", "Cancel callback must be function")
	self:_CloseToggleOptions(true)
	self:_CloseAccountSettings(true)
	self:_ClosePopup(false, true)
	if self._destroyed or self._destroying then
		return nil
	end
	self:_CloseDropdown(true)
	self:_CancelSlider()
	self._drag = nil
	local focused = UserInputService:GetFocusedTextBox()
	if focused then
		focused:ReleaseFocus()
	end
	local dimmer = create("TextButton", {
		Name = "Dimmer",
		Parent = self.ModalLayer,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(),
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 1,
		Modal = true,
	})
	local host = create("CanvasGroup", {
		Name = "DialogHost",
		Parent = self.ModalLayer,
		Size = UDim2.fromOffset(math.min(420, (self.Root.AbsoluteSize.X - 32) / self.Scale.Scale), 0),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	})
	host.AutomaticSize = Enum.AutomaticSize.Y
	host.AnchorPoint = Vector2.new(0.5, 0.5)
	host.ZIndex = 2
	create("UIScale", { Parent = host, Scale = self.Scale.Scale })
	local dialog = create("TextButton", {
		Name = "ConfirmDialog",
		Parent = host,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Text = "",
		AutoButtonColor = false,
		Selectable = false,
		BorderSizePixel = 0,
		Active = true,
	})
	paint(dialog, "BackgroundColor3", "Group")
	dialog.BackgroundTransparency = 0
	corner(dialog, 12)
	stroke(dialog, "DropdownBorder")
	create("UIPadding", {
		Parent = dialog,
		PaddingTop = UDim.new(0, 20),
		PaddingBottom = UDim.new(0, 20),
		PaddingLeft = UDim.new(0, 22),
		PaddingRight = UDim.new(0, 22),
	})
	list(dialog, 14)
	local heading = label(dialog, "Title", title, 15, "Text", UDim2.new(1, 0, 0, 0))
	addIcon(heading, icon, "Text")
	heading.AutomaticSize = Enum.AutomaticSize.Y
	heading.TextWrapped = true
	heading.TextTruncate = Enum.TextTruncate.None
	heading.LayoutOrder = 1
	local body = label(dialog, "Message", message, 12, "TextSecondary", UDim2.new(1, 0, 0, 0))
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.TextWrapped = true
	body.TextTruncate = Enum.TextTruncate.None
	body.LayoutOrder = 2
	local actions = frame("Actions", dialog, UDim2.new(1, 0, 0, 33))
	actions.LayoutOrder = 3
	local cancel = create("TextButton", {
		Name = "Cancel",
		Parent = actions,
		Size = UDim2.new(0.5, -5, 1, 0),
		Text = "Cancel",
		BackgroundColor3 = "Control",
		TextColor3 = "TextSecondary",
		BorderSizePixel = 0,
		Font = Enum.Font.GothamMedium,
		TextSize = 12 * Theme.Sizes.FontScale,
	})
	local confirm = create("TextButton", {
		Name = "Confirm",
		Parent = actions,
		Position = UDim2.new(0.5, 5, 0, 0),
		Size = UDim2.new(0.5, -5, 1, 0),
		Text = "Confirm",
		BackgroundColor3 = "Accent",
		TextColor3 = "OnAccent",
		BorderSizePixel = 0,
		Font = Enum.Font.GothamMedium,
		TextSize = 12 * Theme.Sizes.FontScale,
	})
	corner(cancel, 6)
	corner(confirm, 6)
	local connections = {}
	local popup = { Host = host, Dimmer = dimmer, Connections = connections, Cancel = cancelCallback }
	self._popup = popup
	self.ModalLayer.Visible = true
	dimmer.BackgroundTransparency = 1
	self:_Animate(dimmer, Theme.Motion.Enter, { BackgroundTransparency = 0.4 })
	host.Position = UDim2.new(0.5, 0, 0.5, 8)
	host.GroupTransparency = 1
	self:_Animate(host, Theme.Motion.Enter, {
		Position = UDim2.fromScale(0.5, 0.5),
		GroupTransparency = 0,
	})
	table.insert(
		connections,
		cancel.Activated:Connect(function()
			if self._popup == popup then
				self:_ClosePopup(true)
			end
		end)
	)
	table.insert(
		connections,
		dimmer.Activated:Connect(function()
			if self._popup == popup then
				self:_ClosePopup(true)
			end
		end)
	)
	table.insert(
		connections,
		confirm.Activated:Connect(function()
			if self._popup == popup then
				self:_ClosePopup(false, false, confirmCallback)
			end
		end)
	)
	return {
		Close = function()
			if self._popup == popup then
				self:_ClosePopup(false)
			end
		end,
	}
end
function Library:Destroy()
	if self._destroyed or self._destroying then
		return
	end
	self:_FinishOverlayDrag()
	self._destroying = true
	self:_CloseBindings()
	self:_ReleaseBindings()
	self._roster = nil
	self:_ReleaseMouse()
	for _, properties in self._localeBindings or {} do
		for _, binding in properties do
			if binding.Connection then
				binding.Connection:Disconnect()
			end
			if binding.Destroying then
				binding.Destroying:Disconnect()
			end
		end
	end
	self._localeBindings = nil
	windows[self.Gui] = nil
	local configuration = self.Configuration
	if configuration then
		if configuration.Timer then
			pcall(task.cancel, configuration.Timer)
			configuration.Timer = nil
		end
		if configuration.Ready and configuration.AutoSave and configuration.Dirty and not configuration.Suspended then
			local ok, issue = self:SaveConfiguration()
			if not ok then
				configuration.Error = issue
			end
		end
	end
	self:_CloseToggleOptions(true)
	self:_CloseAccountSettings(true)
	self:_CloseDropdown(true)
	self:_CancelSlider()
	self:_ClosePopup(false, true)
	self:_FinishClosingViews()
	local notices = {}
	for notice in self._toasts do
		table.insert(notices, notice)
	end
	for _, notice in notices do
		notice:Destroy()
	end
	for _, connection in self._motionConnections or {} do
		connection:Disconnect()
	end
	for instance, tween in self._visualTweens do
		tween:Cancel()
		tween:Destroy()
		self._visualTweens[instance] = nil
	end
	table.clear(self._motionConnections or {})
	table.clear(self._motionGoals or {})
	self._destroyed = true
	self._drag = nil
	self._launcherDrag = nil
	for _, component in self._components do
		component:Destroy()
	end
	table.clear(self._components)
	table.clear(self._groups)
	for _, connection in self._connections do
		connection:Disconnect()
	end
	table.clear(self._connections)
	table.clear(self._columns)
	table.clear(self._tabs)
	self.Gui:Destroy()
end
return Library
