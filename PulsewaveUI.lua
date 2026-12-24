-- Pulsewave UI -- biblioteca de interface própria (nenhuma dependência externa).
-- Feita pra encaixar direto onde o LiquidGlass/WindUI eram usados: mesma forma
-- de API (CreateWindow -> AddTab -> AddSection -> AddButton/AddToggle/AddSlider/
-- AddDropdown/AddColorPicker/AddInput/AddKeybind/AddParagraph, + Notify).

local tws = game:GetService("TweenService")
local uis = game:GetService("UserInputService")
local plrs = game:GetService("Players")
local lp = plrs.LocalPlayer

local THEME = {
	bg = Color3.fromRGB(13, 15, 20),
	panel = Color3.fromRGB(20, 23, 30),
	panel2 = Color3.fromRGB(28, 32, 41),
	stroke = Color3.fromRGB(42, 47, 58),
	text = Color3.fromRGB(235, 237, 242),
	subtext = Color3.fromRGB(150, 155, 165),
	accent = Color3.fromRGB(108, 140, 255),
	accent2 = Color3.fromRGB(176, 108, 255),
}

local function mk(class, props, parent)
	local inst = Instance.new(class)
	for k, v in props or {} do
		inst[k] = v
	end
	inst.Parent = parent
	return inst
end

local function corner(inst, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 10)
	c.Parent = inst
	return c
end

local function stroke(inst, color, thick)
	local s = Instance.new("UIStroke")
	s.Color = color or THEME.stroke
	s.Thickness = thick or 1
	s.Parent = inst
	return s
end

local function gradient(inst, c1, c2, rot)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new(c1, c2)
	g.Rotation = rot or 0
	g.Parent = inst
	return g
end

local function pad(inst, a, b, c, d)
	local p = Instance.new("UIPadding")
	p.PaddingTop = UDim.new(0, a or 0)
	p.PaddingBottom = UDim.new(0, b or a or 0)
	p.PaddingLeft = UDim.new(0, c or a or 0)
	p.PaddingRight = UDim.new(0, d or c or a or 0)
	p.Parent = inst
	return p
end

local function tween(inst, props, dur, style)
	return tws:Create(inst, TweenInfo.new(dur or 0.18, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
end

local function screenGui(name)
	local gui = Instance.new("ScreenGui")
	gui.Name = name or "PulsewaveUI"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 999
	local parent
	pcall(function() parent = gethui() end)
	gui.Parent = parent or lp:WaitForChild("PlayerGui")
	return gui
end

local PulsewaveUI = {}

-- ===================== Notificações =====================
local notifyHolder
local function ensureNotifyHolder()
	if notifyHolder and notifyHolder.Parent then return notifyHolder end
	local gui = screenGui("PulsewaveUI_Notify")
	notifyHolder = mk("Frame", {
		Size = UDim2.fromOffset(300, 500), AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -20, 1, -20), BackgroundTransparency = 1,
	}, gui)
	mk("UIListLayout", {
		Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Bottom,
		HorizontalAlignment = Enum.HorizontalAlignment.Right, SortOrder = Enum.SortOrder.LayoutOrder,
	}, notifyHolder)
	return notifyHolder
end

function PulsewaveUI:Notify(n)
	n = n or {}
	local holder = ensureNotifyHolder()
	local card = mk("Frame", {
		Size = UDim2.new(0, 260, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = THEME.panel, BorderSizePixel = 0, ClipsDescendants = true,
	}, holder)
	corner(card, 8)
	stroke(card, THEME.stroke, 1)
	local bar = mk("Frame", { Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = THEME.accent, BorderSizePixel = 0 }, card)
	corner(bar, 2)
	local inner = mk("Frame", {
		Size = UDim2.new(1, -16, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1,
	}, card)
	pad(inner, 10)
	mk("TextLabel", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 18),
		Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = THEME.text,
		TextXAlignment = Enum.TextXAlignment.Left, Text = n.Title or "",
	}, inner)
	mk("TextLabel", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromOffset(0, 18), Font = Enum.Font.Gotham, TextSize = 12, TextWrapped = true,
		TextColor3 = THEME.subtext, TextXAlignment = Enum.TextXAlignment.Left, Text = n.Content or "",
	}, inner)

	card.Position = UDim2.fromOffset(40, 0)
	card.BackgroundTransparency = 1
	tween(card, { Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 0 }, 0.22):Play()

	task.delay(n.Duration or 3, function()
		pcall(function()
			local t = tween(card, { Position = UDim2.fromOffset(40, 0), BackgroundTransparency = 1 }, 0.2)
			t:Play()
			t.Completed:Wait()
			card:Destroy()
		end)
	end)
end

-- ===================== Janela =====================
function PulsewaveUI:CreateWindow(opts)
	opts = opts or {}
	local gui = screenGui("PulsewaveUI")
	local size = opts.Size
	local sizeX, sizeY = 760, 560
	if typeof(size) == "Vector2" then
		sizeX, sizeY = size.X, size.Y
	end

	local root = mk("Frame", {
		Size = UDim2.fromOffset(sizeX, sizeY), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = THEME.bg,
		BorderSizePixel = 0, ClipsDescendants = true,
	}, gui)
	corner(root, 14)
	stroke(root, THEME.stroke, 1)
	gradient(mk("Frame", {
		Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
	}, root), THEME.accent, THEME.accent2, 0)

	local top = mk("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1 }, root)
	local titleX = 18
	if opts.Icon and tostring(opts.Icon) ~= "" then
		mk("ImageLabel", {
			Size = UDim2.fromOffset(22, 22), Position = UDim2.fromOffset(16, 11),
			BackgroundTransparency = 1, Image = tostring(opts.Icon),
		}, top)
		titleX = 46
	end
	local titleLbl = mk("TextLabel", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(titleX, 0),
		Size = UDim2.new(1, -titleX - 44, 1, 0), Font = Enum.Font.GothamBold, TextSize = 16,
		TextColor3 = THEME.text, TextXAlignment = Enum.TextXAlignment.Left, Text = opts.Title or "Window",
	}, top)

	local closeBtn = mk("TextButton", {
		Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -40, 0.5, -14),
		BackgroundColor3 = THEME.panel2, Text = "×", TextColor3 = THEME.subtext,
		Font = Enum.Font.GothamBold, TextSize = 18, AutoButtonColor = false,
	}, top)
	corner(closeBtn, 8)
	closeBtn.MouseEnter:Connect(function() tween(closeBtn, { BackgroundColor3 = THEME.stroke }, 0.12):Play() end)
	closeBtn.MouseLeave:Connect(function() tween(closeBtn, { BackgroundColor3 = THEME.panel2 }, 0.12):Play() end)

	do
		local dragging, start, startPos
		top.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging, start, startPos = true, i.Position, root.Position
			end
		end)
		uis.InputChanged:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - start
				root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end)
		uis.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end)
	end

	local sidebar = mk("Frame", {
		Size = UDim2.new(0, 170, 1, -44), Position = UDim2.fromOffset(0, 44),
		BackgroundColor3 = THEME.panel, BorderSizePixel = 0,
	}, root)
	mk("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, sidebar)
	pad(sidebar, 10)

	local pagesHolder = mk("Frame", {
		Size = UDim2.new(1, -170, 1, -44), Position = UDim2.fromOffset(170, 44), BackgroundTransparency = 1,
	}, root)

	local win = { _frame = root, IsOpen = true, Tabs = {} }
	closeBtn.MouseButton1Click:Connect(function() win:SetVisible(false) end)

	function win:SetVisible(v)
		win.IsOpen = not not v
		root.Visible = win.IsOpen
	end

	if opts.ToggleKey then
		uis.InputBegan:Connect(function(i, gpe)
			if gpe then return end
			if i.KeyCode == opts.ToggleKey then win:SetVisible(not win.IsOpen) end
		end)
	end

	local activeTab
	function win:AddTab(topts)
		local page = mk("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
			ScrollBarThickness = 3, ScrollBarImageColor3 = THEME.stroke,
			CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
		}, pagesHolder)
		pad(page, 16)
		mk("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, page)

		local tabBtn = mk("TextButton", {
			Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = THEME.panel, AutoButtonColor = false, Text = "",
		}, sidebar)
		corner(tabBtn, 8)
		local activeBar = mk("Frame", {
			Size = UDim2.new(0, 3, 1, -10), Position = UDim2.fromOffset(0, 5),
			BackgroundColor3 = THEME.accent, BorderSizePixel = 0, Visible = false,
		}, tabBtn)
		corner(activeBar, 2)
		local badge = mk("TextLabel", {
			Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(10, 8),
			BackgroundColor3 = THEME.panel2, Font = Enum.Font.GothamBold, TextSize = 11,
			TextColor3 = THEME.accent, Text = string.upper(string.sub(topts.Title or "T", 1, 1)),
		}, tabBtn)
		corner(badge, 6)
		local lbl = mk("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -44, 1, 0),
			Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = THEME.subtext,
			TextXAlignment = Enum.TextXAlignment.Left, Text = topts.Title or "Tab",
		}, tabBtn)

		local tab = { _page = page, _btn = tabBtn, _lbl = lbl, _bar = activeBar }
		win.Tabs[#win.Tabs + 1] = tab

		local function activate()
			for _, t in ipairs(win.Tabs) do
				local isActive = t == tab
				t._page.Visible = isActive
				t._bar.Visible = isActive
				t._lbl.TextColor3 = isActive and THEME.text or THEME.subtext
				t._btn.BackgroundColor3 = isActive and THEME.panel2 or THEME.panel
			end
			activeTab = tab
		end
		tabBtn.MouseButton1Click:Connect(activate)
		tabBtn.MouseEnter:Connect(function()
			if activeTab ~= tab then tween(tabBtn, { BackgroundColor3 = THEME.panel2 }, 0.12):Play() end
		end)
		tabBtn.MouseLeave:Connect(function()
			if activeTab ~= tab then tween(tabBtn, { BackgroundColor3 = THEME.panel }, 0.12):Play() end
		end)

		if #win.Tabs == 1 then activate() end

		function tab:AddSection(name)
			local box = mk("Frame", {
				Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = THEME.panel, BorderSizePixel = 0,
			}, page)
			corner(box, 10)
			stroke(box, THEME.stroke, 1)
			pad(box, 14)
			mk("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, box)
			mk("TextLabel", {
				BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16),
				Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = THEME.accent,
				TextXAlignment = Enum.TextXAlignment.Left, Text = string.upper(name or ""),
			}, box)

			local secObj = {}

			function secObj:AddParagraph(p)
				p = p or {}
				local holder = mk("Frame", {
					Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
				}, box)
				mk("UIListLayout", { Padding = UDim.new(0, 2) }, holder)
				if p.Title and p.Title ~= "" then
					mk("TextLabel", {
						BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16),
						Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = THEME.text,
						TextXAlignment = Enum.TextXAlignment.Left, Text = p.Title,
					}, holder)
				end
				mk("TextLabel", {
					BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y, Font = Enum.Font.Gotham, TextSize = 12,
					TextColor3 = THEME.subtext, TextXAlignment = Enum.TextXAlignment.Left,
					TextWrapped = true, Text = p.Content or "",
				}, holder)
				return secObj
			end

			function secObj:AddButton(b)
				b = b or {}
				local btn = mk("TextButton", {
					Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = THEME.panel2, AutoButtonColor = false,
					Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = THEME.text, Text = b.Title or "Button",
				}, box)
				corner(btn, 8)
				stroke(btn, THEME.stroke, 1)
				btn.MouseEnter:Connect(function() tween(btn, { BackgroundColor3 = THEME.stroke }, 0.12):Play() end)
				btn.MouseLeave:Connect(function() tween(btn, { BackgroundColor3 = THEME.panel2 }, 0.12):Play() end)
				btn.MouseButton1Click:Connect(function()
					tween(btn, { BackgroundColor3 = THEME.accent }, 0.08):Play()
					task.delay(0.12, function()
						pcall(function() tween(btn, { BackgroundColor3 = THEME.panel2 }, 0.15):Play() end)
					end)
					if b.Callback then pcall(b.Callback) end
				end)
				return secObj
			end

			function secObj:AddToggle(t)
				t = t or {}
				local row = mk("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1 }, box)
				mk("TextLabel", {
					BackgroundTransparency = 1, Size = UDim2.new(1, -50, 1, 0), Font = Enum.Font.Gotham,
					TextSize = 13, TextColor3 = THEME.text, TextXAlignment = Enum.TextXAlignment.Left, Text = t.Title or "",
				}, row)
				local pill = mk("Frame", {
					Size = UDim2.fromOffset(40, 22), Position = UDim2.new(1, -40, 0.5, -11),
					BackgroundColor3 = THEME.stroke, BorderSizePixel = 0,
				}, row)
				corner(pill, 11)
				local knob = mk("Frame", {
					Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(2, 2),
					BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
				}, pill)
				corner(knob, 9)

				local state = not not t.Default
				local function render(instant)
					local col = state and THEME.accent or THEME.stroke
					local pos = state and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)
					if instant then
						pill.BackgroundColor3, knob.Position = col, pos
					else
						tween(pill, { BackgroundColor3 = col }, 0.15):Play()
						tween(knob, { Position = pos }, 0.15):Play()
					end
				end
				render(true)

				local clickArea = mk("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "" }, row)
				clickArea.MouseButton1Click:Connect(function()
					state = not state
					render(false)
					if t.Callback then pcall(t.Callback, state) end
				end)

				local ctrl = {}
				function ctrl:Set(v)
					state = not not v
					render(false)
				end
				return ctrl
			end

			function secObj:AddKeybind(k)
				k = k or {}
				local row = mk("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1 }, box)
				mk("TextLabel", {
					BackgroundTransparency = 1, Size = UDim2.new(1, -90, 1, 0), Font = Enum.Font.Gotham,
					TextSize = 13, TextColor3 = THEME.text, TextXAlignment = Enum.TextXAlignment.Left, Text = k.Title or "",
				}, row)
				local keyBtn = mk("TextButton", {
					Size = UDim2.fromOffset(80, 24), Position = UDim2.new(1, -80, 0.5, -12),
					BackgroundColor3 = THEME.panel2, AutoButtonColor = false, Font = Enum.Font.GothamMedium,
					TextSize = 12, TextColor3 = THEME.subtext, Text = k.Default and k.Default.Name or "---",
				}, row)
				corner(keyBtn, 6)
				local listening = false
				keyBtn.MouseButton1Click:Connect(function()
					if listening then return end
					listening = true
					keyBtn.Text = "..."
					local conn
					conn = uis.InputBegan:Connect(function(i, gpe)
						if gpe then return end
						if i.UserInputType == Enum.UserInputType.Keyboard then
							keyBtn.Text = i.KeyCode.Name
							listening = false
							conn:Disconnect()
							if k.ChangedCallback then pcall(k.ChangedCallback, i.KeyCode) end
						end
					end)
				end)
				return secObj
			end

			function secObj:AddSlider(s)
				s = s or {}
				local min, max = s.Min or 0, s.Max or 100
				local step = (s.Step and s.Step > 0) and s.Step or 1
				local value = math.clamp(s.Default or min, min, max)

				local holder = mk("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1 }, box)
				mk("TextLabel", {
					BackgroundTransparency = 1, Size = UDim2.new(1, -50, 0, 18), Font = Enum.Font.Gotham,
					TextSize = 13, TextColor3 = THEME.text, TextXAlignment = Enum.TextXAlignment.Left, Text = s.Title or "",
				}, holder)
				local valLbl = mk("TextLabel", {
					BackgroundTransparency = 1, Size = UDim2.new(0, 50, 0, 18), Position = UDim2.new(1, -50, 0, 0),
					Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = THEME.accent,
					TextXAlignment = Enum.TextXAlignment.Right, Text = tostring(value),
				}, holder)

				local track = mk("Frame", {
					Size = UDim2.new(1, 0, 0, 8), Position = UDim2.fromOffset(0, 26),
					BackgroundColor3 = THEME.stroke, BorderSizePixel = 0,
				}, holder)
				corner(track, 4)
				local a0 = (value - min) / (max - min)
				local fill = mk("Frame", { Size = UDim2.new(a0, 0, 1, 0), BackgroundColor3 = THEME.accent, BorderSizePixel = 0 }, track)
				corner(fill, 4)
				local thumb = mk("Frame", {
					Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(a0, 0, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
				}, track)
				corner(thumb, 7)
				stroke(thumb, THEME.accent, 2)

				local function setFromAlpha(alpha)
					alpha = math.clamp(alpha, 0, 1)
					local raw = min + (max - min) * alpha
					value = math.clamp(math.floor(raw / step + 0.5) * step, min, max)
					local a2 = (value - min) / (max - min)
					fill.Size = UDim2.new(a2, 0, 1, 0)
					thumb.Position = UDim2.new(a2, 0, 0.5, 0)
					local isInt = step >= 1 and math.floor(step) == step
					valLbl.Text = isInt and tostring(math.floor(value)) or string.format("%.2f", value)
					if s.Callback then pcall(s.Callback, value) end
				end

				local dragging = false
				track.InputBegan:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
						dragging = true
						setFromAlpha((i.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X)
					end
				end)
				uis.InputChanged:Connect(function(i)
					if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
						setFromAlpha((i.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X)
					end
				end)
				uis.InputEnded:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
						dragging = false
					end
				end)
				return secObj
			end

			function secObj:AddDropdown(d)
				d = d or {}
				local options = d.Options or {}
				local current = d.Default or options[1] or ""

				local holder = mk("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, ZIndex = 2 }, box)
				mk("TextLabel", {
					BackgroundTransparency = 1, Size = UDim2.new(0.45, 0, 1, 0), Font = Enum.Font.Gotham,
					TextSize = 13, TextColor3 = THEME.text, TextXAlignment = Enum.TextXAlignment.Left, Text = d.Title or "",
				}, holder)
				local ddBtn = mk("TextButton", {
					Size = UDim2.new(0.55, 0, 1, 0), Position = UDim2.new(0.45, 0, 0, 0),
					BackgroundColor3 = THEME.panel2, AutoButtonColor = false, Font = Enum.Font.Gotham,
					TextSize = 12, TextColor3 = THEME.subtext, Text = "  " .. tostring(current) .. "  ▾",
				}, holder)
				corner(ddBtn, 6)

				local list, open = nil, false
				local function close()
					open = false
					if list then list:Destroy() list = nil end
				end
				ddBtn.MouseButton1Click:Connect(function()
					if open then close() return end
					open = true
					list = mk("Frame", {
						Size = UDim2.new(1, 0, 0, math.min(#options, 5) * 26 + 6), Position = UDim2.new(0, 0, 1, 4),
						BackgroundColor3 = THEME.panel2, BorderSizePixel = 0, ZIndex = 20, ClipsDescendants = true,
					}, ddBtn)
					corner(list, 6)
					stroke(list, THEME.stroke, 1)
					local scroll = mk("ScrollingFrame", {
						Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
						ScrollBarThickness = 2, CanvasSize = UDim2.new(0, 0, 0, #options * 26), ZIndex = 20,
					}, list)
					mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
					for _, opt in ipairs(options) do
						local item = mk("TextButton", {
							Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Font = Enum.Font.Gotham,
							TextSize = 12, TextColor3 = THEME.text, Text = "  " .. tostring(opt),
							TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 21,
						}, scroll)
						item.MouseEnter:Connect(function()
							item.BackgroundTransparency = 0.85
							item.BackgroundColor3 = THEME.accent
						end)
						item.MouseLeave:Connect(function() item.BackgroundTransparency = 1 end)
						item.MouseButton1Click:Connect(function()
							current = opt
							ddBtn.Text = "  " .. tostring(opt) .. "  ▾"
							close()
							if d.Callback then pcall(d.Callback, opt) end
						end)
					end
				end)
				return secObj
			end

			function secObj:AddColorPicker(cfg)
				cfg = cfg or {}
				local color = cfg.Default or Color3.fromRGB(255, 255, 255)
				local h, s2, v = color:ToHSV()

				local holder = mk("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, ZIndex = 2 }, box)
				mk("TextLabel", {
					BackgroundTransparency = 1, Size = UDim2.new(1, -40, 1, 0), Font = Enum.Font.Gotham,
					TextSize = 13, TextColor3 = THEME.text, TextXAlignment = Enum.TextXAlignment.Left, Text = cfg.Title or "",
				}, holder)
				local swatch = mk("TextButton", {
					Size = UDim2.fromOffset(28, 20), Position = UDim2.new(1, -28, 0.5, -10),
					BackgroundColor3 = color, AutoButtonColor = false, Text = "",
				}, holder)
				corner(swatch, 6)
				stroke(swatch, THEME.stroke, 1)

				local panel = nil
				local function close()
					if panel then panel:Destroy() panel = nil end
				end
				swatch.MouseButton1Click:Connect(function()
					if panel then close() return end
					panel = mk("Frame", {
						Size = UDim2.fromOffset(180, 140), Position = UDim2.new(1, -180, 1, 4),
						BackgroundColor3 = THEME.panel2, BorderSizePixel = 0, ZIndex = 30,
					}, holder)
					corner(panel, 8)
					stroke(panel, THEME.stroke, 1)
					pad(panel, 10)

					local svBox = mk("Frame", { Size = UDim2.new(1, 0, 0, 90), BackgroundColor3 = Color3.fromHSV(h, 1, 1), ZIndex = 31 }, panel)
					corner(svBox, 6)
					local whiteGrad = gradient(svBox, Color3.new(1, 1, 1), Color3.fromHSV(h, 1, 1), 0)
					local blackOverlay = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), ZIndex = 32 }, svBox)
					corner(blackOverlay, 6)
					local blackGrad = gradient(blackOverlay, Color3.new(0, 0, 0), Color3.new(0, 0, 0), 90)
					blackGrad.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0),
					})
					local svThumb = mk("Frame", {
						Size = UDim2.fromOffset(8, 8), AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(s2, 0, 1 - v, 0), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 33,
					}, svBox)
					corner(svThumb, 4)
					stroke(svThumb, Color3.new(0, 0, 0), 1)

					local hueBar = mk("Frame", { Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 98), ZIndex = 31 }, panel)
					corner(hueBar, 6)
					local hueGrad = Instance.new("UIGradient")
					hueGrad.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
						ColorSequenceKeypoint.new(1 / 6, Color3.fromHSV(1 / 6, 1, 1)),
						ColorSequenceKeypoint.new(2 / 6, Color3.fromHSV(2 / 6, 1, 1)),
						ColorSequenceKeypoint.new(3 / 6, Color3.fromHSV(3 / 6, 1, 1)),
						ColorSequenceKeypoint.new(4 / 6, Color3.fromHSV(4 / 6, 1, 1)),
						ColorSequenceKeypoint.new(5 / 6, Color3.fromHSV(5 / 6, 1, 1)),
						ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1)),
					})
					hueGrad.Parent = hueBar
					local hueThumb = mk("Frame", {
						Size = UDim2.fromOffset(6, 18), AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(h, 0, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 32,
					}, hueBar)
					corner(hueThumb, 3)

					local function updateColor()
						color = Color3.fromHSV(h, s2, v)
						swatch.BackgroundColor3 = color
						whiteGrad.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromHSV(h, 1, 1))
						if cfg.Callback then pcall(cfg.Callback, color) end
					end

					local draggingSV, draggingHue = false, false
					svBox.InputBegan:Connect(function(i)
						if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingSV = true end
					end)
					hueBar.InputBegan:Connect(function(i)
						if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingHue = true end
					end)
					uis.InputChanged:Connect(function(i)
						if i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
						if draggingSV then
							local ax = math.clamp((i.Position.X - svBox.AbsolutePosition.X) / svBox.AbsoluteSize.X, 0, 1)
							local ay = math.clamp((i.Position.Y - svBox.AbsolutePosition.Y) / svBox.AbsoluteSize.Y, 0, 1)
							s2, v = ax, 1 - ay
							svThumb.Position = UDim2.new(ax, 0, ay, 0)
							updateColor()
						elseif draggingHue then
							local ax = math.clamp((i.Position.X - hueBar.AbsolutePosition.X) / hueBar.AbsoluteSize.X, 0, 1)
							h = ax
							hueThumb.Position = UDim2.new(ax, 0, 0.5, 0)
							updateColor()
						end
					end)
					uis.InputEnded:Connect(function(i)
						if i.UserInputType == Enum.UserInputType.MouseButton1 then
							draggingSV, draggingHue = false, false
						end
					end)
				end)
				return secObj
			end

			function secObj:AddInput(cfgI)
				cfgI = cfgI or {}
				local holder = mk("Frame", { Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1 }, box)
				mk("TextLabel", {
					BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 16), Font = Enum.Font.Gotham,
					TextSize = 12, TextColor3 = THEME.subtext, TextXAlignment = Enum.TextXAlignment.Left, Text = cfgI.Title or "",
				}, holder)
				local inputBox = mk("TextBox", {
					Size = UDim2.new(1, 0, 0, 30), Position = UDim2.fromOffset(0, 20),
					BackgroundColor3 = THEME.panel2, BorderSizePixel = 0, Font = Enum.Font.Gotham, TextSize = 13,
					TextColor3 = THEME.text, PlaceholderText = cfgI.Placeholder or "", PlaceholderColor3 = THEME.subtext,
					ClearTextOnFocus = false, Text = "", TextXAlignment = Enum.TextXAlignment.Left,
				}, holder)
				corner(inputBox, 6)
				stroke(inputBox, THEME.stroke, 1)
				pad(inputBox, 0, 0, 8, 8)
				inputBox.FocusLost:Connect(function()
					if cfgI.Callback then pcall(cfgI.Callback, inputBox.Text) end
				end)
				return secObj
			end

			return secObj
		end

		return tab
	end

	return win
end

return PulsewaveUI
