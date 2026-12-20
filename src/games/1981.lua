return function()
	return function(CTX)
		local Bc = {}
		local Cc
		local c = game:GetService("Players")
		local d = game:GetService("UserInputService")
		local f = game:GetService("TweenService")
		local g = game:GetService("RunService")
		local h = game:GetService("CoreGui")
		local i = game:GetService("HttpService")
		local j = game:GetService("SoundService")
		local k = c.LocalPlayer
		local l = workspace.CurrentCamera
		if _G.VD_1981_Cleanup then
			_pc(_G.VD_1981_Cleanup)
			_G.VD_1981_Cleanup = nil
		end
		if _G.VD_1981_ActiveConnections then
			for c, d in _ip(_G.VD_1981_ActiveConnections) do
				_pc(function()
					d:Disconnect()
				end)
			end
			table.clear(_G.VD_1981_ActiveConnections)
		else
			_G.VD_1981_ActiveConnections = {}
		end
		local function m()
			local c = {}
			_pc(function()
				if gethui then
					_tin(c, gethui())
				end
			end)
			_pc(function()
				if h then
					_tin(c, h)
				end
			end)
			_pc(function()
				local d = k and k:FindFirstChildOfClass("PlayerGui")
				if d then
					_tin(c, d)
				end
			end)
			for c, d in _ip(c) do
				_pc(function()
					for c, d in _ip(d:GetChildren()) do
						if d.Name == "KatalystHelperGui_1981" or d.Name:find("1981") then
							d:Destroy()
						end
					end
				end)
			end
		end
		_pc(m)
		local function n()
			local c, d = _pc(function()
				return (gethui and gethui()) or h
			end)
			if c and d then
				return d
			end
			return k:WaitForChild("PlayerGui")
		end
		local o = n()
		local p = _F
		_pc(function()
			local c = d:GetPlatform()
			if c == Enum.Platform.Android or c == Enum.Platform.IOS then
				p = _T
			end
		end)
		if d.TouchEnabled and not d.MouseEnabled then
			p = _T
		end
		-- Archive build: the licence server check, HWID lookup and saved key are gone; every feature is unlocked.
		local function z()
			return _T
		end
		local function B(c)
			if c then
				c(_T, "All features unlocked")
			end
		end
		local C = getcustomasset or getsynasset
		local function D(c, d, f)
			local g = writefile and (readfile and (isfile and C))
			if not g then
				return f
			end
			if not isfile(d) then
				local g, h = _pc(function()
					local d = (syn and syn.request)
						or (http and http.request)
						or http_request
						or (fluxus and fluxus.request)
						or request
					if d then
						local f = d({ Url = c, Method = "GET", Timeout = 3 })
						if f and f.StatusCode == 200 then
							return f.Body
						end
					end
					return game:HttpGet(c)
				end)
				if g and (h and #h > 0) then
					_pc(writefile, d, h)
				else
					return f
				end
			end
			local h, i = _pc(C, d)
			return h and i or f
		end
		local E = {
			Bg = _cr(13, 14, 17),
			Sidebar = _cr(10, 11, 14),
			Card = _cr(17, 18, 23),
			CardHover = _cr(24, 25, 33),
			Elevated = _cr(22, 23, 29),
			HoverCard = _cr(28, 29, 38),
			Accent = _cr(255, 255, 255),
			AccentCyan = _cr(240, 242, 250),
			AccentGreen = _cr(34, 197, 94),
			AccentRed = _cr(239, 68, 68),
			Stroke = _cr(32, 34, 43),
			StrokeDim = _cr(24, 25, 33),
			StrokeActive = _cr(42, 45, 58),
			Text = _cr(255, 255, 255),
			TextSub = _cr(123, 126, 140),
			Muted = _cr(75, 78, 90),
			Danger = _cr(239, 68, 68),
			Success = _cr(34, 197, 94),
			Warning = _cr(245, 158, 11),
			Font = Enum.Font.Ubuntu,
			FontBold = Enum.Font.Ubuntu,
			FontMedium = Enum.Font.Ubuntu,
			Radius = 12,
			CardRadius = 8,
			MainW = p and 520 or 720,
			MainH = p and 330 or 470,
			TitleH = 38,
		}
		local F = _iw("ScreenGui")
		F.Enabled = _F
		F.Name = "KatalystHelperGui_1981"
		F.ResetOnSpawn = _F
		F.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		F.DisplayOrder = 99999
		F.Parent = nil
		local G = _iw("Folder")
		G.Name = "KAT_1981_ESP_Folder"
		do
			local eg = _iw("ScreenGui")
			eg.Name = "KAT_1981_ESP"
			eg.ResetOnSpawn = _F
			_pc(function()
				eg.Parent = gethui and gethui() or game:GetService("CoreGui")
			end)
			if not eg.Parent then
				eg.Parent = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui")
			end
			G.Parent = eg
			G.Destroying:Connect(function()
				eg:Destroy()
			end)
		end
		_G.VD_1981_ESP_Container = G
		local H = _iw("Frame")
		H.Name = "MainFrame"
		H.Size = _un(0, E.MainW, 0, E.MainH)
		H.Position = _un(0.5, -E.MainW / 2, 0.5, -E.MainH / 2)
		H.BackgroundColor3 = E.Bg
		H.BackgroundTransparency = 0.02
		H.BorderSizePixel = 0
		H.ClipsDescendants = _T
		H.Active = _T
		H.Visible = _F
		H.Parent = F;
		(_iw("UICorner", H)).CornerRadius = UDim.new(0, E.Radius)
		local I = _iw("UIStroke", H)
		I.Thickness = 1
		I.Color = E.Stroke
		local J = _iw("TextButton")
		J.Name = "ModalButton"
		J.Size = _un(0, 0, 0, 0)
		J.BackgroundTransparency = 1
		J.Text = ""
		J.Modal = _F
		J.Parent = H
		local K = _iw("Frame")
		K.Name = "TitleBar"
		K.Size = _un(1, 0, 0, E.TitleH)
		K.BackgroundColor3 = E.Sidebar
		K.BackgroundTransparency = 0.05
		K.BorderSizePixel = 0
		K.Parent = H
		local L = _iw("Frame")
		L.Size = _un(1, 0, 0, 1)
		L.Position = _un(0, 0, 1, -1)
		L.BackgroundColor3 = E.StrokeDim
		L.BorderSizePixel = 0
		L.Parent = K
		local M = _iw("TextLabel")
		M.Name = "TitleLogo"
		M.Size = _un(0, 150, 1, 0)
		M.Position = _un(0, 16, 0, 0)
		M.BackgroundTransparency = 1
		M.RichText = _T
		M.Text = "<b>KATALYST</b>  <font color='#7b7e8c'><font size='10'>v1.0.0 BETA</font></font>"
		M.TextColor3 = E.Text
		M.Font = Enum.Font.Ubuntu
		M.TextSize = 13.5
		M.TextXAlignment = Enum.TextXAlignment.Left
		M.Parent = K
		local N = _iw("TextButton")
		N.Size = _un(0, 24, 0, 24)
		N.Position = _un(1, -54, 0.5, -12)
		N.BackgroundTransparency = 1
		N.Text = "—"
		N.TextColor3 = E.TextSub
		N.Font = Enum.Font.Ubuntu
		N.TextSize = 14
		N.AutoButtonColor = _F
		N.Parent = K
		N.MouseEnter:Connect(function()
			(f:Create(N, _tw(0.15), { TextColor3 = _cr(255, 255, 255) })):Play()
		end)
		N.MouseLeave:Connect(function()
			(f:Create(N, _tw(0.15), { TextColor3 = E.TextSub })):Play()
		end)
		local O = _iw("ImageButton")
		O.Size = _un(0, 20, 0, 20)
		O.Position = _un(1, -24, 0.5, -10)
		O.BackgroundTransparency = 1
		O.Image = "rbxassetid://7743878857"
		O.ImageColor3 = E.TextSub
		O.ScaleType = Enum.ScaleType.Fit
		O.AutoButtonColor = _F
		O.Parent = K
		O.MouseEnter:Connect(function()
			(f:Create(O, _tw(0.15), { ImageColor3 = E.Danger })):Play()
		end)
		O.MouseLeave:Connect(function()
			(f:Create(O, _tw(0.15), { ImageColor3 = E.TextSub })):Play()
		end)
		local P = _F
		local Q = nil
		local R = nil
		K.InputBegan:Connect(function(c)
			if c.UserInputType == Enum.UserInputType.MouseButton1 or c.UserInputType == Enum.UserInputType.Touch then
				P = _T
				Q = c.Position
				R = H.Position
				c.Changed:Connect(function()
					if c.UserInputState == Enum.UserInputState.End then
						P = _F
					end
				end)
			end
		end)
		K.InputChanged:Connect(function(c)
			if
				P and (
					c.UserInputType == Enum.UserInputType.MouseMovement
					or c.UserInputType == Enum.UserInputType.Touch
				)
			then
				local d = c.Position - Q
				H.Position = _un(R.X.Scale, R.X.Offset + d.X, R.Y.Scale, R.Y.Offset + d.Y)
			end
		end)
		local S = 50
		local T = _iw("Frame")
		T.Name = "Sidebar"
		T.Size = _un(0, S, 1, -E.TitleH)
		T.Position = _un(0, 0, 0, E.TitleH)
		T.BackgroundColor3 = E.Sidebar
		T.BackgroundTransparency = 0.05
		T.BorderSizePixel = 0
		T.ClipsDescendants = _T
		T.Parent = H
		local U = _iw("Frame")
		U.Size = _un(0, 1, 1, 0)
		U.Position = _un(1, -1, 0, 0)
		U.BackgroundColor3 = E.StrokeDim
		U.BorderSizePixel = 0
		U.Parent = T
		local V = _iw("ScrollingFrame")
		V.Name = "SidebarContainer"
		V.Size = _un(1, 0, 1, -8)
		V.Position = _un(0, 0, 0, 4)
		V.BackgroundTransparency = 1
		V.BorderSizePixel = 0
		V.ScrollBarThickness = p and 2 or 0
		V.ScrollBarImageColor3 = E.Accent
		V.ScrollBarImageTransparency = 0.4
		V.ScrollingDirection = Enum.ScrollingDirection.Y
		V.ElasticBehavior = Enum.ElasticBehavior.Always
		V.CanvasSize = _un(0, 0, 0, 0)
		V.AutomaticCanvasSize = Enum.AutomaticSize.Y
		V.Parent = T
		local W = _iw("UIPadding")
		W.PaddingTop = UDim.new(0, 4)
		W.PaddingBottom = UDim.new(0, 14)
		W.Parent = V
		local X = _iw("UIListLayout")
		X.Padding = UDim.new(0, 4)
		X.HorizontalAlignment = Enum.HorizontalAlignment.Center
		X.SortOrder = Enum.SortOrder.LayoutOrder
		X.Parent = V;
		(X:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
			V.CanvasSize = _un(0, 0, 0, X.AbsoluteContentSize.Y + 20)
		end)
		local Y = _iw("Frame")
		Y.Name = "ContentArea"
		Y.Size = _un(1, -S - 16, 1, -E.TitleH - 12)
		Y.Position = _un(0, S + 8, 0, E.TitleH + 6)
		Y.BackgroundTransparency = 1
		Y.Parent = H
		local Z = {}
		local ab = {}
		local bb = "Dashboard"
		local function cb(c)
			for d, g in _pr(Z) do
				local h = g:FindFirstChild("Icon")
				local i = g:FindFirstChild("ActiveIndicator")
				local j = g:FindFirstChildOfClass("UIStroke")
				if d == c then
					(f:Create(g, _tw(0.18), { BackgroundColor3 = _cr(18, 20, 26), BackgroundTransparency = 0.1 })):Play()
					if j then
						(f:Create(j, _tw(0.18), { Transparency = 0, Color = _cr(255, 255, 255) })):Play()
					end
					if h then
						(f:Create(h, _tw(0.18), { ImageColor3 = _cr(255, 255, 255), ImageTransparency = 0 })):Play()
					end
					if i then
						(f:Create(i, _tw(0.18), { BackgroundTransparency = 0, Size = _un(0, 3, 0.7, 0) })):Play()
					end
				else
					(f:Create(g, _tw(0.18), { BackgroundColor3 = _cr(15, 16, 21), BackgroundTransparency = 1 })):Play()
					if j then
						(f:Create(j, _tw(0.18), { Transparency = 1 })):Play()
					end
					if h then
						(f:Create(h, _tw(0.18), { ImageColor3 = _cr(255, 255, 255), ImageTransparency = 0.35 })):Play()
					end
					if i then
						(f:Create(i, _tw(0.18), { BackgroundTransparency = 1, Size = _un(0, 0, 0.7, 0) })):Play()
					end
				end
			end
			for d, g in _pr(ab) do
				if d == c then
					g.Visible = _T
					g.GroupTransparency = 1
					(f:Create(g, _tw(0.2), { GroupTransparency = 0 })):Play()
				else
					g.Visible = _F
				end
			end
			bb = c
		end
		local function db(c, d, g)
			local h = _iw("TextButton")
			h.Name = c .. "TabBtn"
			h.Size = _un(0, 34, 0, 34)
			h.BackgroundColor3 = _cr(15, 16, 21)
			h.BackgroundTransparency = 1
			h.Text = ""
			h.AutoButtonColor = _F
			h.Parent = V;
			(_iw("UICorner", h)).CornerRadius = UDim.new(0, 7)
			local i = _iw("UIStroke", h)
			i.Color = _cr(255, 255, 255)
			i.Thickness = 1.2
			i.Transparency = 1
			local j = _iw("Frame")
			j.Name = "ActiveIndicator"
			j.Size = _un(0, 0, 0.7, 0)
			j.Position = _un(0, -6, 0.15, 0)
			j.BackgroundColor3 = _cr(255, 255, 255)
			j.BorderSizePixel = 0
			j.BackgroundTransparency = 1
			j.Parent = h;
			(_iw("UICorner", j)).CornerRadius = UDim.new(1, 0)
			local k = _iw("ImageLabel")
			k.Name = "Icon"
			k.Size = _un(0, 20, 0, 20)
			k.Position = _un(0.5, -10, 0.5, -10)
			k.BackgroundTransparency = 1
			k.Image = d
			k.ImageColor3 = _cr(255, 255, 255)
			k.ImageTransparency = 0.35
			k.ScaleType = Enum.ScaleType.Fit
			k.Parent = h
			h.MouseEnter:Connect(function()
				if bb ~= c then
					(f:Create(h, _tw(0.15), { BackgroundTransparency = 0.5, BackgroundColor3 = _cr(20, 21, 28) })):Play();
					(f:Create(k, _tw(0.15), { ImageTransparency = 0 })):Play()
				end
			end)
			h.MouseLeave:Connect(function()
				if bb ~= c then
					(f:Create(h, _tw(0.15), { BackgroundTransparency = 1, BackgroundColor3 = _cr(15, 16, 21) })):Play();
					(f:Create(k, _tw(0.15), { ImageTransparency = 0.35 })):Play()
				end
			end)
			h.MouseButton1Click:Connect(function()
				cb(c)
			end)
			Z[c] = h
			local l = _iw("CanvasGroup")
			l.Name = c .. "TabContainer"
			l.Size = _un(1, 0, 1, 0)
			l.BackgroundTransparency = 1
			l.BorderSizePixel = 0
			l.Visible = _F
			l.Parent = Y
			local m = _iw("ScrollingFrame")
			m.Size = _un(1, 0, 1, 0)
			m.BackgroundTransparency = 1
			m.BorderSizePixel = 0
			m.ScrollBarThickness = 2
			m.ScrollBarImageColor3 = E.Accent
			m.ScrollBarImageTransparency = 0.5
			m.Parent = l
			local n = _iw("UIPadding")
			n.PaddingTop = UDim.new(0, 4)
			n.PaddingBottom = UDim.new(0, 30)
			n.PaddingRight = UDim.new(0, 6)
			n.Parent = m
			local o = _iw("UIListLayout")
			o.Padding = UDim.new(0, 8)
			o.SortOrder = Enum.SortOrder.LayoutOrder
			o.Parent = m;
			(o:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				m.CanvasSize = _un(0, 0, 0, o.AbsoluteContentSize.Y + 36)
			end)
			local p = _iw("Frame")
			p.Name = "HeaderBanner"
			p.Size = _un(1, 0, 0, 32)
			p.BackgroundTransparency = 1
			p.LayoutOrder = -100
			p.Parent = m
			local q = _iw("ImageLabel")
			q.Size = _un(0, 18, 0, 18)
			q.Position = _un(0, 4, 0.5, -9)
			q.BackgroundTransparency = 1
			q.Image = d
			q.ImageColor3 = E.Text
			q.ScaleType = Enum.ScaleType.Fit
			q.Parent = p
			local r = _iw("TextLabel")
			r.Size = _un(1, -30, 1, 0)
			r.Position = _un(0, 28, 0, 0)
			r.BackgroundTransparency = 1
			r.Text = g
			r.TextColor3 = E.Text
			r.Font = Enum.Font.Ubuntu
			r.TextSize = 14
			r.TextXAlignment = Enum.TextXAlignment.Left
			r.Parent = p
			ab[c] = l
			return m
		end
		local function eb(c, d, g, h)
			local i = _iw("Frame")
			i.Size = _un(1, 0, 0, 32)
			i.BackgroundColor3 = E.Card
			i.BackgroundTransparency = 0.5
			i.BorderSizePixel = 0
			i.Parent = c;
			(_iw("UICorner", i)).CornerRadius = UDim.new(0, E.CardRadius)
			local j = _iw("UIStroke", i)
			j.Color = E.StrokeDim
			j.Thickness = 0.9
			local k = _iw("TextLabel")
			k.RichText = _T
			k.Size = _un(1, -110, 1, 0)
			k.Position = _un(0, 10, 0, 0)
			k.BackgroundTransparency = 1
			k.Text = d
			k.TextColor3 = E.Text
			k.Font = Enum.Font.Ubuntu
			k.TextSize = 12
			k.TextXAlignment = Enum.TextXAlignment.Left
			k.Parent = i
			local l = _iw("Frame")
			l.Size = _un(0, 90, 0, 20)
			l.Position = _un(1, -98, 0.5, -10)
			l.BackgroundColor3 = E.Elevated
			l.BorderSizePixel = 0
			l.Parent = i;
			(_iw("UICorner", l)).CornerRadius = UDim.new(0, 5)
			local m = _iw("UIStroke", l)
			m.Color = E.Stroke
			m.Thickness = 0.8
			local n = _iw("TextButton")
			n.Size = _un(1, 0, 1, 0)
			n.BackgroundTransparency = 1
			n.Text = ((g or "TRIGGER")):upper()
			n.TextColor3 = E.Text
			n.Font = Enum.Font.Ubuntu
			n.TextSize = 10.5
			n.AutoButtonColor = _F
			n.Parent = l
			n.MouseEnter:Connect(function()
				(f:Create(l, _tw(0.15), { BackgroundColor3 = _cr(34, 36, 46) })):Play()
			end)
			n.MouseLeave:Connect(function()
				(f:Create(l, _tw(0.15), { BackgroundColor3 = E.Elevated })):Play()
			end)
			n.MouseButton1Click:Connect(function()
				if h then
					_pc(h)
				end
			end)
			return i
		end
		local function fb(c, d)
			local f = _iw("Frame")
			f.Size = _un(1, 0, 0, 22)
			f.BackgroundTransparency = 1
			f.BorderSizePixel = 0
			f.Parent = c
			local g = _iw("TextLabel")
			g.Size = _un(1, -8, 1, 0)
			g.Position = _un(0, 4, 0, 0)
			g.BackgroundTransparency = 1
			g.Text = d:upper()
			g.TextColor3 = E.TextSub
			g.Font = Enum.Font.Ubuntu
			g.TextSize = 10.5
			g.TextXAlignment = Enum.TextXAlignment.Left
			g.Parent = f
		end
		local gb = {}
		local function hb(c, d, g, h, i)
			local j = _iw("Frame")
			j.Size = _un(1, 0, 0, 32)
			j.BackgroundColor3 = E.Card
			j.BackgroundTransparency = 0.5
			j.BorderSizePixel = 0
			j.Parent = c;
			(_iw("UICorner", j)).CornerRadius = UDim.new(0, E.CardRadius)
			local k = _iw("UIStroke", j)
			k.Color = E.StrokeDim
			k.Thickness = 0.9
			local l = _iw("TextButton")
			l.Size = _un(0, 16, 0, 16)
			l.Position = _un(0, 10, 0.5, -8)
			l.BackgroundColor3 = g and E.Text or E.Elevated
			l.BackgroundTransparency = g and 0 or 0.6
			l.Text = ""
			l.AutoButtonColor = _F
			l.Parent = j;
			(_iw("UICorner", l)).CornerRadius = UDim.new(0, 4)
			local m = _iw("UIStroke", l)
			m.Color = g and E.Text or E.Stroke
			m.Thickness = 0.8
			local n = _iw("ImageLabel")
			n.Size = _un(0, 12, 0, 12)
			n.Position = _un(0.5, -6, 0.5, -6)
			n.BackgroundTransparency = 1
			n.Image = "rbxassetid://7733715400"
			n.ImageColor3 = _cr(15, 16, 21)
			n.ScaleType = Enum.ScaleType.Fit
			n.Visible = not not g
			n.Parent = l
			local o = _iw("TextLabel")
			o.RichText = _T
			o.Size = _un(1, -50, 1, 0)
			o.Position = _un(0, 34, 0, 0)
			o.BackgroundTransparency = 1
			o.Text = d
			o.TextColor3 = E.Text
			o.Font = Enum.Font.Ubuntu
			o.TextSize = 12
			o.TextXAlignment = Enum.TextXAlignment.Left
			o.Parent = j
			local p = g
			local function q(c, d)
				p = not not c;
				(f:Create(
					l,
					_tw(0.15),
					{ BackgroundColor3 = p and E.Text or E.Elevated, BackgroundTransparency = p and 0 or 0.6 }
				)):Play()
				n.Visible = p;
				(f:Create(m, _tw(0.15), { Color = p and E.Text or E.Stroke })):Play()
				if d and h then
					_pc(h, p)
				end
			end
			local function r()
				q(not p, _T)
			end
			l.MouseButton1Click:Connect(r)
			local s = _iw("TextButton")
			s.Size = _un(1, 0, 1, 0)
			s.BackgroundTransparency = 1
			s.Text = ""
			s.Parent = j
			s.MouseButton1Click:Connect(r)
			j.MouseEnter:Connect(function()
				(f:Create(k, _tw(0.15), { Color = E.Stroke, Thickness = 1 })):Play();
				(f:Create(j, _tw(0.15), { BackgroundTransparency = 0.3 })):Play()
			end)
			j.MouseLeave:Connect(function()
				(f:Create(k, _tw(0.15), { Color = E.StrokeDim, Thickness = 0.9 })):Play();
				(f:Create(j, _tw(0.15), { BackgroundTransparency = 0.5 })):Play()
			end)
			local t = { setValue = q, container = j }
			if i then
				gb[i] = t
			end
			return t
		end
		local function ib(c, d, g, h, i)
			local j = _iw("Frame")
			j.Size = _un(1, 0, 0, 0)
			j.BackgroundTransparency = 1
			j.AutomaticSize = Enum.AutomaticSize.Y
			j.BorderSizePixel = 0
			j.Parent = c
			local k = _iw("UIListLayout")
			k.SortOrder = Enum.SortOrder.LayoutOrder
			k.Padding = UDim.new(0, 4)
			k.Parent = j
			local l = _iw("TextButton")
			l.Size = _un(1, 0, 0, 32)
			l.BackgroundTransparency = 1
			l.BorderSizePixel = 0
			l.Text = ""
			l.AutoButtonColor = _F
			l.LayoutOrder = 1
			l.Parent = j
			local m = _iw("Frame")
			m.Size = _un(1, 0, 1, 0)
			m.BackgroundColor3 = E.Card
			m.BackgroundTransparency = 0.5
			m.BorderSizePixel = 0
			m.Parent = l;
			(_iw("UICorner", m)).CornerRadius = UDim.new(0, E.CardRadius)
			local n = _iw("UIStroke", m)
			n.Color = E.StrokeDim
			n.Thickness = g and 1.1 or 0.9
			local o = _iw("ImageLabel")
			o.Size = _un(0, 14, 0, 14)
			o.Position = _un(0, 10, 0.5, -7)
			o.BackgroundTransparency = 1
			o.Image = "rbxassetid://7733717755"
			o.ImageColor3 = E.TextSub
			o.ScaleType = Enum.ScaleType.Fit
			o.Parent = m
			local p = _iw("TextLabel")
			p.RichText = _T
			p.Size = _un(1, -80, 1, 0)
			p.Position = _un(0, 28, 0, 0)
			p.BackgroundTransparency = 1
			p.Text = d
			p.TextColor3 = E.Text
			p.Font = Enum.Font.Ubuntu
			p.TextSize = 12
			p.TextXAlignment = Enum.TextXAlignment.Left
			p.Parent = m
			local q = _iw("TextButton")
			q.Size = _un(0, 28, 0, 14)
			q.Position = _un(1, -38, 0.5, -7)
			q.BackgroundColor3 = g and E.Text or E.Elevated
			q.Text = ""
			q.AutoButtonColor = _F
			q.Parent = m;
			(_iw("UICorner", q)).CornerRadius = UDim.new(1, 0)
			local r = _iw("Frame")
			r.Size = _un(0, 10, 0, 10)
			r.Position = g and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5)
			r.BackgroundColor3 = g and _cr(15, 16, 21) or _cr(180, 180, 190)
			r.BorderSizePixel = 0
			r.Parent = q;
			(_iw("UICorner", r)).CornerRadius = UDim.new(1, 0)
			local s = _iw("Frame")
			s.Size = _un(1, 0, 0, 0)
			s.BackgroundTransparency = 1
			s.BorderSizePixel = 0
			s.ClipsDescendants = _T
			s.LayoutOrder = 2
			s.Parent = j
			local t = _iw("UIListLayout")
			t.SortOrder = Enum.SortOrder.LayoutOrder
			t.Padding = UDim.new(0, 4)
			t.Parent = s
			local u = _iw("UIPadding")
			u.PaddingLeft = UDim.new(0, 12)
			u.PaddingRight = UDim.new(0, 2)
			u.Parent = s
			local v = g
			local w = _F
			local function x(c, d)
				v = not not c;
				(f:Create(q, _tw(0.15), { BackgroundColor3 = v and E.Text or E.Elevated })):Play();
				(f:Create(
					r,
					_tw(0.15),
					{
						Position = v and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5),
						BackgroundColor3 = v and _cr(15, 16, 21) or _cr(180, 180, 190),
					}
				)):Play()
				if d and h then
					_pc(h, v)
				end
			end
			local function y(c)
				if c == nil then
					w = not w
				else
					w = c
				end
				(f:Create(o, _tw(0.2), { Rotation = w and 90 or 0, ImageColor3 = w and E.Text or E.TextSub })):Play();
				(f:Create(n, _tw(0.2), { Color = w and E.Stroke or E.StrokeDim, Thickness = w and 1.1 or 0.9 })):Play()
				local d = w and t.AbsoluteContentSize.Y or 0
				(f:Create(s, _tw(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = _un(1, 0, 0, d) })):Play()
			end
			(t:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				if w then
					s.Size = _un(1, 0, 0, t.AbsoluteContentSize.Y)
				end
			end)
			l.MouseButton1Click:Connect(function()
				y()
			end)
			q.MouseButton1Click:Connect(function()
				x(not v, _T)
			end)
			local z = {
				content = s,
				setValue = function(c, d)
					x(c, d)
				end,
				toggleExpand = y,
				container = j,
			}
			if i then
				gb[i] = z
			end
			return z
		end
		local jb = "KAT_1981_Configs.json"
		local kb = "KAT_1981_Settings.json"
		local lb = {
			Master = _T,
			Players = {
				Enabled = _T,
				Aura = _T,
				ShowName = _T,
				ShowDistance = _T,
				OutlineColor = _cr(255, 255, 255),
				FillColor = _cr(255, 255, 255),
				FillTransparency = 0.6,
				OutlineTransparency = 0,
			},
			Killer = {
				Enabled = _T,
				Aura = _T,
				ShowName = _T,
				ShowDistance = _T,
				OutlineColor = _cr(255, 255, 255),
				FillColor = _cr(255, 255, 255),
				FillTransparency = 0.6,
				OutlineTransparency = 0,
			},
			Items = {
				Enabled = _T,
				HighlightWeapons = _T,
				HighlightObjectives = _T,
				HighlightSurvival = _T,
				ShowName = _T,
				ShowDistance = _T,
				OutlineColor = _cr(255, 255, 255),
				FillColor = _cr(255, 255, 255),
				FillTransparency = 0.6,
				OutlineTransparency = 0,
			},
			Minimap = { Enabled = _T, ShowPlayers = _T, ShowKiller = _T, ShowNames = _T, ShowDistance = _T },
		}
		local mb = { AutoCheck = _T, Silent = _T, FastCheck = _T }
		_G.VD_1981_MinigameSettings = mb
		local function nb(c, d)
			if type(c) ~= "table" then
				return c
			end
			d = d or {}
			if d[c] then
				return nil
			end
			d[c] = _T
			local f = {}
			for c, g in _pr(c) do
				if _tf(g) == "Color3" then
					f[c] = { __type = "Color3", r = math.round(g.R * 255), g = math.round(g.G * 255), b = math.round(
						g.B * 255
					) }
				elseif type(g) == "table" then
					local h = nb(g, d)
					if h ~= nil then
						f[c] = h
					end
				elseif type(g) == "boolean" or type(g) == "number" or type(g) == "string" then
					f[c] = g
				end
			end
			return f
		end
		local function ob(c)
			if type(c) ~= "table" then
				return _F
			end
			if c.__type == "Color3" then
				return _T
			end
			if (c.r or c.R) and ((c.g or c.G) and (c.b or c.B)) then
				return _T
			end
			if #c == 3 and (type(c[1]) == "number" and (type(c[2]) == "number" and type(c[3]) == "number")) then
				return _T
			end
			return _F
		end
		local function pb(c)
			local d = c.r or c.R or c[1]
			local f = c.g or c.G or c[2]
			local g = c.b or c.B or c[3]
			d = _tn(d) or 255
			f = _tn(f) or 255
			g = _tn(g) or 255
			if d > 1 or f > 1 or g > 1 then
				return _cr(d, f, g)
			else
				return _cn(d, f, g)
			end
		end
		local function qb(c, d)
			if type(c) ~= "table" or type(d) ~= "table" then
				return
			end
			for d, f in _pr(d) do
				if type(f) == "table" then
					if ob(f) then
						c[d] = pb(f)
					else
						if type(c[d]) ~= "table" then
							c[d] = {}
						end
						qb(c[d], f)
					end
				else
					c[d] = f
				end
			end
		end
		local rb = { activeProfile = "Default", profiles = {} }
		local function sb()
			return { ESP = lb, Minigame = mb }
		end
		local function tb()
			for c, d in _pr(gb) do
				local f = string.split(c, ".")
				local g = sb()
				for c, d in _ip(f) do
					if g ~= nil then
						g = g[d]
					end
				end
				if g ~= nil and d.setValue then
					local c = g
					if type(g) == "table" and g.Enabled ~= nil then
						c = g.Enabled
					end
					_pc(function()
						d.setValue(c, _F)
					end)
				end
			end
		end
		local function ub()
			_pc(function()
				local c = writefile or make_writefile or (syn and syn.writefile)
				if not c then
					return
				end
				local d = { activeProfile = rb.activeProfile, profiles = {} }
				for c, f in _pr(rb.profiles) do
					d.profiles[c] = nb(f)
				end
				c(jb, i:JSONEncode(d))
			end)
		end
		local function vb()
			if rb.profiles[rb.activeProfile] == nil then
				rb.profiles[rb.activeProfile] = {}
			end
			rb.profiles[rb.activeProfile] = nb(sb())
			ub()
		end
		local function wb(c)
			if not c then
				return
			end
			if c.ESP then
				qb(lb, c.ESP)
			end
			if c.Minigame then
				qb(mb, c.Minigame)
			end
			_pc(tb)
		end
		local function xb()
			rb.profiles.Default = nb(sb())
			local c = readfile or make_readfile or (syn and syn.readfile)
			local d = isfile or (syn and syn.isfile)
			if c and (d and d(jb)) then
				_pc(function()
					local d = c(jb)
					if d and d ~= "" then
						local c = i:JSONDecode(d)
						if c and c.profiles then
							rb.activeProfile = c.activeProfile or "Default"
							for c, d in _pr(c.profiles) do
								local f = {}
								qb(f, nb(sb()))
								qb(f, d)
								rb.profiles[c] = f
							end
						end
					end
				end)
			end
			if rb.profiles[rb.activeProfile] then
				wb(rb.profiles[rb.activeProfile])
			end
		end
		_pc(xb)
		local e = CTX.HypnosisClassic()
		db = e.createTab
		fb = e.createSection
		hb = e.createToggle
		eb = e.createButton
		ib = function(aa, ad, ae, cb)
			local t = e.createCollapsibleToggle(aa, ad, ae, cb)
			return { toggle = t, content = aa, frame = t }
		end
		local yb = db("Dashboard", "rbxassetid://7733960981", "Dashboard")
		fb(yb, "Session Overview")
		e.createLabel(yb, "Welcome back, " .. ((k and k.DisplayName or "Player") .. "!"))
		e.createLabel(yb, "Account: " .. (k and k.DisplayName or "Player") .. " (@" .. (k and k.Name or "Unknown") .. ")")
		e.createLabel(yb, "Toggle Menu: RightShift / RightControl")
		eb(yb, "Copy archive link (github.com/everylunchroo/katalyst-archive)", function()
			if setclipboard then _pc(setclipboard, "https://github.com/everylunchroo/katalyst-archive")
			elseif toclipboard then _pc(toclipboard, "https://github.com/everylunchroo/katalyst-archive") end
			e.showNotification("KATALYST", "Copied https://github.com/everylunchroo/katalyst-archive", 4)
		end)
		eb(yb, "Rejoin Server", function()
			_pc(function()
				local _tsvc = game:GetService("TeleportService")
				if _tsvc and k then _tsvc:TeleportToPlaceInstance(game.PlaceId, game.JobId, k) end
			end)
		end)
		fb(yb, "Player Attributes & Stats")
		local function Kb(lbl, attr, def)
			local _lb = e.createLabel(yb, lbl .. ": " .. _ts(def))
			local function _upd()
				local h = k and k:GetAttribute(attr)
				if h == nil and k then h = k:GetAttribute(attr:lower()) end
				if h == nil and k then h = k:GetAttribute(attr:gsub(" ", "")) end
				if h == nil then h = def end
				local val = (_tf(h) == "boolean") and (h and "YES" or "NO") or _ts(h)
				_lb:Set(lbl .. ": " .. val)
			end
			_upd()
			if k and k.AttributeChanged then
				local conn = k.AttributeChanged:Connect(function(an)
					if an == attr or an:lower() == attr:lower() or an:gsub(" ", "") == attr:gsub(" ", "") then
						_upd()
					end
				end)
				_tin(_G.VD_1981_ActiveConnections, conn)
			end
		end
		Kb("Level", "Level", "1")
		Kb("Current Counselor", "CurrentCounselor", "None")
		Kb("Has Walkie", "HasWalkie", _F)
		Kb("Platform", "Platform", "PC")
		Kb("Status", "Status", "In Game")
		Kb("Selected Role", "Role", "Counselor")
		local Lb = db("ESP", "rbxassetid://7733774602", "ESP")
		fb(Lb, "Master Controls")
		hb(Lb, "Master ESP Switch", lb.Master, function(c)
			lb.Master = c
			_pc(vb)
		end, "ESP.Master")
		fb(Lb, "Players & Killer ESP")
		local Mb = ib(Lb, "ESP Players", lb.Players.Enabled, function(c)
			lb.Players.Enabled = c
			_pc(vb)
		end, "ESP.Players.Enabled")
		hb(Mb.content, "Highlight Aura", lb.Players.Aura, function(c)
			lb.Players.Aura = c
			_pc(vb)
		end, "ESP.Players.Aura")
		hb(Mb.content, "Show Player Name", lb.Players.ShowName, function(c)
			lb.Players.ShowName = c
			_pc(vb)
		end, "ESP.Players.ShowName")
		hb(Mb.content, "Show Distance", lb.Players.ShowDistance, function(c)
			lb.Players.ShowDistance = c
			_pc(vb)
		end, "ESP.Players.ShowDistance")
		local Nb = ib(Lb, "ESP Killer", lb.Killer.Enabled, function(c)
			lb.Killer.Enabled = c
			_pc(vb)
		end, "ESP.Killer.Enabled")
		hb(Nb.content, "Highlight Aura", lb.Killer.Aura, function(c)
			lb.Killer.Aura = c
			_pc(vb)
		end, "ESP.Killer.Aura")
		hb(Nb.content, "Show Player Name", lb.Killer.ShowName, function(c)
			lb.Killer.ShowName = c
			_pc(vb)
		end, "ESP.Killer.ShowName")
		hb(Nb.content, "Show Distance", lb.Killer.ShowDistance, function(c)
			lb.Killer.ShowDistance = c
			_pc(vb)
		end, "ESP.Killer.ShowDistance")
		fb(Lb, "Items ESP")
		local Ob = ib(Lb, "ESP Items", lb.Items.Enabled, function(c)
			lb.Items.Enabled = c
			_pc(vb)
		end, "ESP.Items.Enabled")
		hb(Ob.content, "Highlight Weapons", lb.Items.HighlightWeapons, function(c)
			lb.Items.HighlightWeapons = c
			_pc(vb)
		end, "ESP.Items.HighlightWeapons")
		hb(Ob.content, "Highlight Objectives", lb.Items.HighlightObjectives, function(c)
			lb.Items.HighlightObjectives = c
			_pc(vb)
		end, "ESP.Items.HighlightObjectives")
		hb(Ob.content, "Highlight Survival / Tools", lb.Items.HighlightSurvival, function(c)
			lb.Items.HighlightSurvival = c
			_pc(vb)
		end, "ESP.Items.HighlightSurvival")
		hb(Ob.content, "Show Item Name", lb.Items.ShowName, function(c)
			lb.Items.ShowName = c
			_pc(vb)
		end, "ESP.Items.ShowName")
		hb(Ob.content, "Show Distance", lb.Items.ShowDistance, function(c)
			lb.Items.ShowDistance = c
			_pc(vb)
		end, "ESP.Items.ShowDistance")
		fb(Lb, "Minimap & Radar ESP")
		local Pb = ib(Lb, "ESP Minimap (Morph / Map)", lb.Minimap.Enabled, function(c)
			lb.Minimap.Enabled = c
			_pc(vb)
		end, "ESP.Minimap.Enabled")
		hb(Pb.content, "Show Players on Minimap", lb.Minimap.ShowPlayers, function(c)
			lb.Minimap.ShowPlayers = c
			_pc(vb)
		end, "ESP.Minimap.ShowPlayers")
		hb(Pb.content, "Show Killer on Minimap", lb.Minimap.ShowKiller, function(c)
			lb.Minimap.ShowKiller = c
			_pc(vb)
		end, "ESP.Minimap.ShowKiller")
		hb(Pb.content, "Show Blip Names", lb.Minimap.ShowNames, function(c)
			lb.Minimap.ShowNames = c
			_pc(vb)
		end, "ESP.Minimap.ShowNames")
		hb(Pb.content, "Show Blip Distance", lb.Minimap.ShowDistance, function(c)
			lb.Minimap.ShowDistance = c
			_pc(vb)
		end, "ESP.Minimap.ShowDistance")
		local Qb = db("Automations", "rbxassetid://7734091286", "Automations")
		fb(Qb, "Automation & Minigame")
		hb(Qb, "Auto Minigame (Repair Checks)", mb.AutoCheck, function(c)
			mb.AutoCheck = c
			_pc(vb)
		end, "Minigame.AutoCheck")
		local Rb = db("Teleports", "rbxassetid://7733992789", "Teleports")
		local function Sb()
			local c = nil
			if k and k.Character then
				c = k.Character
			end
			if not c or not c.Parent then
				local d = workspace:FindFirstChild("InGameHousing")
				local f = d and d:FindFirstChild("Players")
				if f and k then
					c = f:FindFirstChild(k.Name)
				end
			end
			if not c or not c.Parent then
				if k and k.Name then
					c = workspace:FindFirstChild(k.Name)
				end
			end
			if not c or not c.Parent then
				local d = workspace:FindFirstChild("InGameHousing")
				local f = d and d:FindFirstChild("Killers")
				if f and k then
					c = f:FindFirstChild(k.Name)
				end
			end
			if not c then
				return nil, nil
			end
			local d = c:FindFirstChild("HumanoidRootPart")
				or c:FindFirstChild("Torso")
				or c:FindFirstChild("UpperTorso")
				or c.PrimaryPart
				or c:FindFirstChildWhichIsA("BasePart")
			return d, c
		end
		local function Tb(c)
			if not c then
				return
			end
			local d, f = Sb()
			if not d or not f then
				return
			end
			local g = nil
			if _tf(c) == "CFrame" then
				g = c + _vn(0, 3.2, 0)
			elseif _tf(c) == "Vector3" then
				g = _cf(c + _vn(0, 3.2, 0))
			end
			if not g then
				return
			end
			_pc(function()
				local c = f:FindFirstChildOfClass("Humanoid")
				if c then
					c.Sit = _F
					c:ChangeState(Enum.HumanoidStateType.Running)
				end
			end)
			_pc(function()
				d.AssemblyLinearVelocity = _V3.zero
				d.AssemblyAngularVelocity = _V3.zero
			end)
			_pc(function()
				d.CFrame = g
			end)
			_pc(function()
				f:PivotTo(g)
			end)
			task.defer(function()
				_pc(function()
					if d and d.Parent then
						d.CFrame = g
						d.AssemblyLinearVelocity = _V3.zero
					end
				end)
			end)
		end
		local function Ub(c)
			if not c or not c.Parent then
				return nil
			end
			if c:IsA("BasePart") then
				return c
			end
			if c:IsA("Model") then
				return c:FindFirstChild("Detector")
					or c:FindFirstChild("Handle")
					or c.PrimaryPart
					or c:FindFirstChild("HumanoidRootPart")
					or c:FindFirstChildWhichIsA("BasePart", _T)
			end
			if c:IsA("Folder") or c:IsA("Configuration") then
				return c:FindFirstChildWhichIsA("BasePart", _T)
			end
			return c:FindFirstChildWhichIsA("BasePart", _T)
		end
		local function Vb(c)
			local d = Sb()
			local f = (d and d.Position) or (l and (l.CFrame and l.CFrame.Position)) or _vn(0, 0, 0)
			local g = nil
			local h = math.huge
			local function i(d)
				if not d or not d.Parent then
					return
				end
				local i = d.Name:lower()
				local j = _F
				for a, b in _ip(c) do
					if i:find(b:lower()) then
						j = _T
						break
					end
				end
				if j then
					local c = Ub(d)
					if c and c.Position then
						local d = ((f - c.Position)).Magnitude
						if d < h then
							h = d
							g = c
						end
					end
				end
			end
			_pc(function()
				for c, d in _pr(Bc) do
					i(c)
					if d and d.posPart then
						i(d.posPart)
					end
				end
			end)
			_pc(function()
				for c, d in _ip(workspace:GetChildren()) do
					local f = d:FindFirstChild("Items")
					local g = f and f:FindFirstChild("StoredItems")
					if g then
						for a, b in _ip(g:GetChildren()) do
							i(b)
						end
					end
				end
			end)
			_pc(function()
				for c, d in _ip(workspace:GetChildren()) do
					local f = d:FindFirstChild("Cabins")
					if f then
						for c, d in _ip(f:GetDescendants()) do
							if d.Name == "ItemContainer" or d.Name:find("Drawer") or d.Name:find("Desk") then
								for a, b in _ip(d:GetChildren()) do
									i(b)
								end
							end
						end
					end
				end
			end)
			if not g then
				_pc(function()
					for d, i in _ip(workspace:GetDescendants()) do
						if not i:IsDescendantOf(workspace.Terrain) then
							local d = i.Name:lower()
							for c, j in _ip(c) do
								if d:find(j:lower()) then
									local c = Ub(i)
									if c and c.Position then
										local d = ((f - c.Position)).Magnitude
										if d < h then
											h = d
											g = c
										end
									end
									break
								end
							end
						end
					end
				end)
			end
			return g
		end
		fb(Rb, "Entity Teleports")
		eb(Rb, "Teleport to Killer", "TP", function()
			local d = nil
			_pc(function()
				local c = workspace:FindFirstChild("InGameHousing")
				local f = c and c:FindFirstChild("Killers")
				if f then
					for c, f in _ip(f:GetChildren()) do
						if f:IsA("Model") and f.Name ~= k.Name then
							d = f
							break
						end
					end
				end
			end)
			if not d then
				for c, f in _ip(c:GetPlayers()) do
					if f ~= k and f.Character then
						local c = f.Team
						if
							(c and c.Name == "Killer") or (f.Character.Parent and f.Character.Parent.Name == "Killers")
						then
							d = f.Character
							break
						end
					end
				end
			end
			if d then
				local c = d:FindFirstChild("HumanoidRootPart")
					or d:FindFirstChild("Torso")
					or d.PrimaryPart
					or d:FindFirstChildWhichIsA("BasePart")
				if c and c.CFrame then
					Tb(c.CFrame)
				end
			end
		end)
		eb(Rb, "Teleport to Nearest Player", "TP", function()
			local d = Sb()
			local f = (d and d.Position) or (l and (l.CFrame and l.CFrame.Position)) or _vn(0, 0, 0)
			local g = nil
			local h = math.huge
			_pc(function()
				local c = workspace:FindFirstChild("InGameHousing")
				local d = c and c:FindFirstChild("Players")
				if d then
					for c, d in _ip(d:GetChildren()) do
						if d:IsA("Model") and d.Name ~= k.Name then
							local c = d:FindFirstChild("HumanoidRootPart")
								or d:FindFirstChild("Torso")
								or d.PrimaryPart
								or d:FindFirstChildWhichIsA("BasePart")
							if c and c.Position then
								local d = ((f - c.Position)).Magnitude
								if d < h then
									h = d
									g = c
								end
							end
						end
					end
				end
			end)
			for c, i in _ip(c:GetPlayers()) do
				if i ~= k and i.Character then
					local c = i.Character:FindFirstChild("HumanoidRootPart")
						or i.Character:FindFirstChild("Torso")
						or i.Character.PrimaryPart
						or i.Character:FindFirstChildWhichIsA("BasePart")
					if c and (c.Position and c ~= d) then
						local d = ((f - c.Position)).Magnitude
						if d < h then
							h = d
							g = c
						end
					end
				end
			end
			if g and g.CFrame then
				Tb(g.CFrame)
			end
		end)
		fb(Rb, "Objective & Item Teleports")
		eb(Rb, "Teleport to Car Battery", "TP", function()
			if Cc then
				_pc(Cc)
			end
			local c = Vb({ "battery", "car battery" })
			if c and c.CFrame then
				Tb(c.CFrame)
			end
		end)
		eb(Rb, "Teleport to Gas Can", "TP", function()
			if Cc then
				_pc(Cc)
			end
			local c = Vb({ "gas", "gas can", "fuel", "gasoline" })
			if c and c.CFrame then
				Tb(c.CFrame)
			end
		end)
		eb(Rb, "Teleport to Car Keys", "TP", function()
			if Cc then
				_pc(Cc)
			end
			local c = Vb({ "car keys", "key" })
			if c and c.CFrame then
				Tb(c.CFrame)
			end
		end)
		eb(Rb, "Teleport to Fuse", "TP", function()
			if Cc then
				_pc(Cc)
			end
			local c = Vb({ "fuse", "phone fuse" })
			if c and c.CFrame then
				Tb(c.CFrame)
			end
		end)
		eb(Rb, "Teleport to Propeller", "TP", function()
			if Cc then
				_pc(Cc)
			end
			local c = Vb({ "propeller", "boat propeller" })
			if c and c.CFrame then
				Tb(c.CFrame)
			end
		end)
		eb(Rb, "Teleport to Nearest Weapon", "TP", function()
			if Cc then
				_pc(Cc)
			end
			local c = {
				"bat",
				"baseball",
				"axe",
				"machete",
				"wrench",
				"pipe",
				"shotgun",
				"poker",
				"plank",
				"pan",
				"spear",
				"flare gun",
			}
			local d = Sb()
			local f = (d and d.Position) or (l and (l.CFrame and l.CFrame.Position)) or _vn(0, 0, 0)
			local g = nil
			local h = math.huge
			for c, d in _pr(Bc) do
				if c and (c.Parent and (d.posPart and (d.category == "Weapon" and d.posPart.Position))) then
					local c = ((f - d.posPart.Position)).Magnitude
					if c < h then
						h = c
						g = d.posPart
					end
				end
			end
			if not g then
				g = Vb(c)
			end
			if g and g.CFrame then
				Tb(g.CFrame)
			end
		end)
		local Wb = db("Config", "rbxassetid://7734058803", "Configs")
		fb(Wb, "Session")
		eb(Wb, "Unload Script & UI", function()
			if _G.VD_1981_Cleanup then _pc(_G.VD_1981_Cleanup) end
			_pc(function() CTX.KatalystUI():Unload() end)
		end)
		fb(Wb, "Profile Management & Auto-Save")
		local _actLbl = e.createLabel(Wb, "Active Profile: " .. _ts(rb.activeProfile or "Default"))
		local _profName = ""
		local _selProf = rb.activeProfile or "Default"
		local function _listProfs()
			local out = {}
			for k in _pr(rb.profiles) do _tin(out, k) end
			table.sort(out, function(a, b)
				if a == "Default" then return _T end
				if b == "Default" then return _F end
				return a:lower() < b:lower()
			end)
			if #out == 0 then out[1] = "Default" end
			return out
		end
		local _profDrop = e.createSelector(Wb, "Saved Profiles", _listProfs(), _selProf, function(v)
			_selProf = v
		end)
		e.createInput(Wb, "New Profile Name", "", "e.g. Killer, Safe...", function(v)
			_profName = _ts(v or "")
		end)
		local function qc()
			_actLbl:Set("Active Profile: " .. _ts(rb.activeProfile or "Default"))
			_profDrop:Refresh(_listProfs())
			_profDrop:Set(rb.activeProfile or "Default")
		end
		eb(Wb, "Save Current Settings", function()
			local nm = _profName:gsub("^%s*(.-)%s*$", "%1")
			if nm == "" then nm = rb.activeProfile or "Default" end
			if nm:len() > 20 then return end
			rb.profiles[nm] = nb(sb())
			rb.activeProfile = nm
			_selProf = nm
			ub()
			qc()
			e.showNotification("Configs", "Saved profile '" .. nm .. "'.", 4)
		end)
		eb(Wb, "Load Selected Profile", function()
			local nm = _selProf
			if nm and rb.profiles[nm] then
				rb.activeProfile = nm
				wb(rb.profiles[nm])
				ub()
				qc()
				e.showNotification("Configs", "Loaded profile '" .. nm .. "'.", 4)
			end
		end)
		eb(Wb, "Delete Selected Profile", function()
			local nm = _selProf
			if nm and nm ~= "Default" and rb.profiles[nm] then
				rb.profiles[nm] = nil
				if rb.activeProfile == nm then
					rb.activeProfile = "Default"
					wb(rb.profiles.Default)
				end
				_selProf = rb.activeProfile
				ub()
				qc()
				e.showNotification("Configs", "Deleted profile '" .. nm .. "'.", 4)
			end
		end)
		qc()
		local rc = _G.VD_1981_Cleanup
		_G.VD_1981_Cleanup = function()
			_pc(function()
				rb.profiles[rb.activeProfile] = nb(sb())
				ub()
			end)
			if rc then
				_pc(rc)
			end
		end
		cb("Dashboard")
		local sc = { Entities = {}, Items = {}, MinimapBlips = {} }
		local function tc(c)
			if
				c:find("gas")
				or c:find("fuel")
				or c:find("battery")
				or c:find("fuse")
				or c:find("propeller")
				or c:find("key")
			then
				return "Objective"
			end
			if
				c:find("bat")
				or c:find("axe")
				or c:find("machete")
				or c:find("wrench")
				or c:find("pipe")
				or c:find("shotgun")
				or c:find("poker")
				or c:find("plank")
				or c:find("pan")
				or c:find("spear")
			then
				return "Weapon"
			end
			if
				c:find("knife")
				or c:find("medkit")
				or c:find("spray")
				or c:find("firstaid")
				or c:find("cracker")
				or c:find("walkie")
				or c:find("radio")
				or c:find("flare")
			then
				return "Survival"
			end
			return "Other"
		end
		local function uc(c, d, f)
			local g = sc.MinimapBlips[c]
			if g and (g.Container and g.Container.Parent) then
				if g.Container.Parent ~= f then
					g.Container.Parent = f
				end
				return g
			end
			local h = d and 10 or 8
			local i = _iw("Frame")
			i.Name = "Blip_" .. c.Name
			i.Size = _un(0, h, 0, h)
			i.AnchorPoint = _v2(0.5, 0.5)
			i.BackgroundColor3 = d and _cr(244, 63, 94) or _cr(59, 130, 246)
			i.BorderSizePixel = 0
			i.ZIndex = 120
			i.Parent = f
			local j = _iw("UICorner")
			j.CornerRadius = UDim.new(1, 0)
			j.Parent = i
			local k = _iw("UIStroke")
			k.Thickness = 1.2
			k.Color = _cr(255, 255, 255)
			k.Parent = i
			local l = _iw("TextLabel")
			l.Name = "BlipLabel"
			l.Size = _un(0, 100, 0, 14)
			l.Position = _un(0.5, -50, 1, 3)
			l.BackgroundTransparency = 1
			l.TextColor3 = _cr(255, 255, 255)
			l.Font = Enum.Font.Ubuntu
			l.TextSize = 10
			l.TextStrokeColor3 = _cr(0, 0, 0)
			l.TextStrokeTransparency = 0.4
			l.ZIndex = 121
			l.Parent = i
			g = { Container = i, Label = l, Entity = c, IsKiller = d }
			sc.MinimapBlips[c] = g
			return g
		end
		local function vc()
			for c, d in _pr(sc.MinimapBlips) do
				if d.Container then
					_pc(function()
						d.Container:Destroy()
					end)
				end
			end
			table.clear(sc.MinimapBlips)
		end
		local function wc(c)
			local d = sc.Entities[c]
			if d then
				if d.Highlight then
					_pc(function()
						d.Highlight:Destroy()
					end)
				end
				if d.Billboard then
					_pc(function()
						d.Billboard:Destroy()
					end)
				end
				sc.Entities[c] = nil
			end
			local f = sc.MinimapBlips[c]
			if f then
				if f.Container then
					_pc(function()
						f.Container:Destroy()
					end)
				end
				sc.MinimapBlips[c] = nil
			end
		end
		local function xc(c)
			local d = sc.Items[c]
			if d then
				if d.Highlight then
					_pc(function()
						d.Highlight:Destroy()
					end)
				end
				if d.Billboard then
					_pc(function()
						d.Billboard:Destroy()
					end)
				end
				sc.Items[c] = nil
			end
		end
		local function yc(c, d)
			local f = sc.Entities[c]
			if f then
				return f
			end
			local g = _iw("Highlight")
			g.Name = "ESP_Highlight_" .. c.Name
			g.FillTransparency = 0.6
			g.OutlineTransparency = 0
			g.OutlineColor = _cr(255, 255, 255)
			g.FillColor = _cr(255, 255, 255)
			g.Adornee = c
			g.Enabled = _F
			g.Parent = G
			local h = _iw("BillboardGui")
			h.Name = "ESP_Billboard_" .. c.Name
			h.AlwaysOnTop = _T
			h.Size = p and _un(0, 130, 0, 36) or _un(0, 170, 0, 42)
			h.StudsOffset = _vn(0, 3.5, 0)
			h.Enabled = _F
			h.Parent = G
			local i = _iw("Frame")
			i.Size = _un(1, 0, 1, 0)
			i.BackgroundTransparency = 1
			i.BorderSizePixel = 0
			i.Parent = h
			local j = _iw("TextLabel")
			j.Size = _un(1, 0, 0.5, 0)
			j.Position = _un(0, 0, 0, 0)
			j.BackgroundTransparency = 1
			j.TextColor3 = _cr(255, 255, 255)
			j.Font = Enum.Font.Ubuntu
			j.TextSize = p and 11 or 13
			j.TextStrokeColor3 = _cr(0, 0, 0)
			j.TextStrokeTransparency = 0.3
			j.Parent = i
			local k = _iw("TextLabel")
			k.Size = _un(1, 0, 0.5, 0)
			k.Position = _un(0, 0, 0.5, 0)
			k.BackgroundTransparency = 1
			k.TextColor3 = _cr(220, 220, 220)
			k.Font = Enum.Font.Ubuntu
			k.TextSize = p and 9.5 or 11
			k.TextStrokeColor3 = _cr(0, 0, 0)
			k.TextStrokeTransparency = 0.4
			k.Parent = i
			f = { Highlight = g, Billboard = h, NameLabel = j, DistLabel = k, Entity = c, IsKiller = d }
			sc.Entities[c] = f
			return f
		end
		local function zc(c, d, f)
			local g = sc.Items[c]
			if g then
				return g
			end
			local h = _iw("Highlight")
			h.Name = "ESP_ItemHighlight_" .. c.Name
			h.FillTransparency = 0.6
			h.OutlineTransparency = 0
			h.OutlineColor = _cr(255, 255, 255)
			h.FillColor = _cr(255, 255, 255)
			h.Adornee = c
			h.Enabled = _F
			h.Parent = G
			local i = _iw("BillboardGui")
			i.Name = "ESP_ItemBillboard_" .. c.Name
			i.AlwaysOnTop = _T
			i.Size = p and _un(0, 120, 0, 30) or _un(0, 150, 0, 36)
			i.StudsOffset = _vn(0, 1.2, 0)
			i.Enabled = _F
			i.Parent = G
			local j = _iw("Frame")
			j.Size = _un(1, 0, 1, 0)
			j.BackgroundTransparency = 1
			j.BorderSizePixel = 0
			j.Parent = i
			local k = _iw("TextLabel")
			k.Size = _un(1, 0, 0.5, 0)
			k.Position = _un(0, 0, 0, 0)
			k.BackgroundTransparency = 1
			k.TextColor3 = _cr(255, 255, 255)
			k.Font = Enum.Font.Ubuntu
			k.TextSize = p and 10.5 or 12
			k.TextStrokeColor3 = _cr(0, 0, 0)
			k.TextStrokeTransparency = 0.3
			k.Text = d
			k.Parent = j
			local l = _iw("TextLabel")
			l.Size = _un(1, 0, 0.5, 0)
			l.Position = _un(0, 0, 0.5, 0)
			l.BackgroundTransparency = 1
			l.TextColor3 = _cr(220, 220, 220)
			l.Font = Enum.Font.Ubuntu
			l.TextSize = p and 9 or 10.5
			l.TextStrokeColor3 = _cr(0, 0, 0)
			l.TextStrokeTransparency = 0.4
			l.Parent = j
			g = { Highlight = h, Billboard = i, NameLabel = k, DistLabel = l, Item = c, DisplayName = d, Category = f }
			sc.Items[c] = g
			return g
		end
		local Ac = 0
		Bc = Bc or {}
		Cc = function()
			local c = {}
			local function d(d, f, g)
				if not d or not d.Parent then
					return
				end
				local h = d
				local i = nil
				if d:IsA("BasePart") then
					i = d
				elseif d:IsA("Model") then
					i = d:FindFirstChild("Detector")
						or d:FindFirstChild("Handle")
						or d.PrimaryPart
						or d:FindFirstChildWhichIsA("BasePart")
					if not i then
						i = d:FindFirstChildWhichIsA("BasePart", _T)
					end
				elseif d:IsA("Folder") or d:IsA("Configuration") then
					i = d:FindFirstChildWhichIsA("BasePart", _T)
					if i then
						h = i
					end
				end
				if i then
					c[d] = { displayName = f, category = g, adornee = h, posPart = i }
				end
			end
			_pc(function()
				for c, f in _ip(workspace:GetChildren()) do
					local g = f:FindFirstChild("Items")
					local h = g and g:FindFirstChild("StoredItems")
					if h then
						for c, f in _ip(h:GetChildren()) do
							local g = f.Name
							local h = tc(g:lower())
							d(f, g, h)
						end
					end
				end
			end)
			_pc(function()
				for c, f in _ip(workspace:GetChildren()) do
					local g = f:FindFirstChild("Cabins")
					if g then
						for c, f in _ip(g:GetDescendants()) do
							if f.Name == "ItemContainer" then
								for c, f in _ip(f:GetChildren()) do
									local g = f.Name
									local h = tc(g:lower())
									d(f, g, h)
								end
							end
						end
					end
				end
			end)
			_pc(function()
				for f, g in _ip(workspace:GetDescendants()) do
					if g.Name == "ItemContainer" and (not g:IsDescendantOf(workspace.Terrain)) then
						for f, g in _ip(g:GetChildren()) do
							if not c[g] then
								local c = g.Name
								local f = tc(c:lower())
								d(g, c, f)
							end
						end
					end
				end
			end)
			Bc = c
		end
		local function Dc()
			if not lb.Master then
				for c, d in _pr(sc.Entities) do
					d.Highlight.Enabled = _F
					d.Billboard.Enabled = _F
				end
				for c, d in _pr(sc.Items) do
					d.Highlight.Enabled = _F
					d.Billboard.Enabled = _F
				end
				return
			end
			local d = k and k.Character
			local f = d and d:FindFirstChild("HumanoidRootPart")
			local g = f and f.Position or (l and l.CFrame.Position) or _vn(0, 0, 0)
			local h = {}
			_pc(function()
				local c = workspace:FindFirstChild("InGameHousing")
				local d = c and c:FindFirstChild("Killers")
				if d then
					for c, d in _ip(d:GetChildren()) do
						if d:IsA("Model") then
							h[d] = { isKiller = _T, name = d.Name }
						end
					end
				end
			end)
			_pc(function()
				local c = workspace:FindFirstChild("InGameHousing")
				local f = c and c:FindFirstChild("Players")
				if f then
					for c, f in _ip(f:GetChildren()) do
						if f:IsA("Model") and f ~= d then
							h[f] = { isKiller = _F, name = f.Name }
						end
					end
				end
			end)
			for c, d in _ip(c:GetPlayers()) do
				if d ~= k and d.Character then
					local c = d.Character
					if not h[c] then
						local f = _F
						local g = d.Team
						if g and g.Name == "Killer" then
							f = _T
						elseif c.Parent and c.Parent.Name == "Killers" then
							f = _T
						end
						h[c] = { isKiller = f, name = d.DisplayName or d.Name }
					end
				end
			end
			for c, d in _pr(sc.Entities) do
				if not c or not c.Parent or not h[c] then
					wc(c)
				end
			end
			for c, d in _pr(h) do
				local f = d.isKiller
				local h = f and lb.Killer or lb.Players
				local i = c:FindFirstChild("HumanoidRootPart")
					or c:FindFirstChild("Torso")
					or c:FindFirstChild("UpperTorso")
					or c.PrimaryPart
				if not i then
					i = c:FindFirstChildWhichIsA("BasePart")
				end
				if i and h.Enabled then
					local j = yc(c, f)
					local k = _mf(((g - i.Position)).Magnitude)
					if h.Aura then
						j.Highlight.Enabled = _T
						j.Highlight.Adornee = c
						j.Highlight.OutlineColor = h.OutlineColor or _cr(255, 255, 255)
						j.Highlight.OutlineTransparency = h.OutlineTransparency or 0
						j.Highlight.FillColor = h.FillColor
						j.Highlight.FillTransparency = h.FillTransparency
					else
						j.Highlight.Enabled = _F
					end
					if h.ShowName or h.ShowDistance then
						j.Billboard.Enabled = _T
						j.Billboard.Adornee = i
						if h.ShowName then
							j.NameLabel.Text = (f and "[KILLER] " or "") .. d.name
							j.NameLabel.Visible = _T
						else
							j.NameLabel.Visible = _F
						end
						if h.ShowDistance then
							j.DistLabel.Text = _sf("%dm", k)
							j.DistLabel.Visible = _T
						else
							j.DistLabel.Visible = _F
						end
					else
						j.Billboard.Enabled = _F
					end
				else
					local d = sc.Entities[c]
					if d then
						d.Highlight.Enabled = _F
						d.Billboard.Enabled = _F
					end
				end
			end
			if lb.Items.Enabled then
				if tick() - Ac > 1.5 then
					Ac = tick()
					_pc(Cc)
				end
				for c, d in _pr(sc.Items) do
					if not c or not c.Parent or not Bc[c] then
						xc(c)
					end
				end
				local c = lb.Items
				for d, f in _pr(Bc) do
					local h = f.category
					local i = _F
					if h == "Weapon" and c.HighlightWeapons then
						i = _T
					elseif h == "Objective" and c.HighlightObjectives then
						i = _T
					elseif h == "Survival" and c.HighlightSurvival then
						i = _T
					elseif h == "Other" and (c.HighlightWeapons or c.HighlightObjectives or c.HighlightSurvival) then
						i = _T
					end
					if i and f.posPart then
						local i = zc(d, f.displayName, h)
						local j = _mf(((g - f.posPart.Position)).Magnitude)
						i.Highlight.Enabled = _T
						i.Highlight.Adornee = f.adornee
						i.Highlight.OutlineColor = c.OutlineColor or _cr(255, 255, 255)
						i.Highlight.OutlineTransparency = c.OutlineTransparency or 0
						i.Highlight.FillColor = c.FillColor or _cr(255, 255, 255)
						i.Highlight.FillTransparency = c.FillTransparency or 0.6
						if c.ShowName or c.ShowDistance then
							i.Billboard.Enabled = _T
							i.Billboard.Adornee = f.posPart
							if c.ShowName then
								i.NameLabel.Text = f.displayName
								i.NameLabel.Visible = _T
							else
								i.NameLabel.Visible = _F
							end
							if c.ShowDistance then
								i.DistLabel.Text = _sf("%dm", j)
								i.DistLabel.Visible = _T
							else
								i.DistLabel.Visible = _F
							end
						else
							i.Billboard.Enabled = _F
						end
					else
						local c = sc.Items[d]
						if c then
							c.Highlight.Enabled = _F
							c.Billboard.Enabled = _F
						end
					end
				end
			else
				for c, d in _pr(sc.Items) do
					d.Highlight.Enabled = _F
					d.Billboard.Enabled = _F
				end
			end
			if lb.Master and lb.Minimap.Enabled then
				local c = k.PlayerGui:FindFirstChild("MorphUI")
				local d = workspace:FindFirstChild("MapCamera")
				local f = c and (c.Enabled and (c:GetAttribute("MapOpened") == _T))
				local i = nil
				if f then
					_pc(function()
						local d = c:FindFirstChild("Frame")
						i = d and (d:FindFirstChild("Minimap") or d)
					end)
				end
				if f and (i and d) then
					local c = i:FindFirstChild("KAT_MinimapBlipOverlay")
					if not c then
						c = _iw("Frame")
						c.Name = "KAT_MinimapBlipOverlay"
						c.Size = _un(1, 0, 1, 0)
						c.Position = _un(0, 0, 0, 0)
						c.BackgroundTransparency = 1
						c.BorderSizePixel = 0
						c.ZIndex = 115
						c.ClipsDescendants = _T
						c.Parent = i
					end
					for f, h in _pr(h) do
						local i = h.isKiller
						local j = (i and lb.Minimap.ShowKiller) or ((not i) and lb.Minimap.ShowPlayers)
						local k = f:FindFirstChild("HumanoidRootPart")
							or f:FindFirstChild("Torso")
							or f:FindFirstChild("UpperTorso")
							or f.PrimaryPart
						if not k then
							k = f:FindFirstChildWhichIsA("BasePart")
						end
						if j and k then
							local j, l = d:WorldToViewportPoint(k.Position)
							local m = uc(f, i, c)
							if l then
								local f = d.ViewportSize
								local l = 0.5
								local n = 0.5
								if f.X > 0 and f.Y > 0 then
									l = j.X / f.X
									n = j.Y / f.Y
								else
									local d = c.AbsoluteSize
									if d.X > 0 and d.Y > 0 then
										l = j.X / d.X
										n = j.Y / d.Y
									end
								end
								m.Container.Position = _un(_mc(l, 0.02, 0.98), 0, _mc(n, 0.02, 0.98), 0)
								m.Container.Visible = _T
								local o = _mf(((g - k.Position)).Magnitude)
								local p = ""
								if lb.Minimap.ShowNames then
									p = (i and "[K] " or "") .. h.name
								end
								if lb.Minimap.ShowDistance then
									p = (p ~= "" and (p .. " ") or "") .. _sf("(%dm)", o)
								end
								m.Label.Text = p
								m.Label.Visible = (p ~= "")
							else
								m.Container.Visible = _F
							end
						else
							local c = sc.MinimapBlips[f]
							if c and c.Container then
								c.Container.Visible = _F
							end
						end
					end
				else
					for c, d in _pr(sc.MinimapBlips) do
						if d.Container then
							d.Container.Visible = _F
						end
					end
				end
			else
				for c, d in _pr(sc.MinimapBlips) do
					if d.Container then
						d.Container.Visible = _F
					end
				end
			end
		end
		local Ec = g.RenderStepped:Connect(function()
			_pc(Dc)
		end)
		_tin(_G.VD_1981_ActiveConnections, Ec)
		local Fc = nil
		local Gc = nil
		local function Hc()
			if Fc then
				return Fc
			end
			_pc(function()
				local c = k:WaitForChild("PlayerScripts", 1)
					and (
						k.PlayerScripts:WaitForChild("Controllers", 1)
						and (
							k.PlayerScripts.Controllers:WaitForChild("MinigameController", 1)
							and k.PlayerScripts.Controllers.MinigameController:FindFirstChild("MiniGameMod")
						)
					)
				if c then
					Fc = require(c)
				end
			end)
			return Fc
		end
		local Ic = g.Heartbeat:Connect(function()
			if not _G.VD_1981_MinigameSettings or not _G.VD_1981_MinigameSettings.AutoCheck then
				return
			end
			local c = k:FindFirstChild("PlayerGui")
			local d = c and c:FindFirstChild("MinigameUI")
			if not d or not d.Enabled then
				Gc = nil
				return
			end
			local f = Hc()
			if not f or not f.MainTable then
				return
			end
			local g = d:FindFirstChild("MainFrame")
			local h = g and g:FindFirstChild("InvisibleFrame")
			if not h then
				return
			end
			local i = f.GetOverlappingPoint and f.GetOverlappingPoint(h.Rotation)
			if not i then
				return
			end
			if i == Gc then
				return
			end
			Gc = i
			local j = i.ExpectedInputKey or "1"
			local l = (j == "2") and Enum.UserInputType.MouseButton2 or Enum.UserInputType.MouseButton1
			_pc(function()
				f.BindFunctions(
					"MinigameTrigger",
					Enum.UserInputState.Begin,
					{ UserInputType = l, KeyCode = Enum.KeyCode.Unknown }
				)
			end)
		end)
		_tin(_G.VD_1981_ActiveConnections, Ic)
		local Jc = _F
		local Kc = _F
		local function Lc(c)
			if Kc then
				return
			end
			local g = (c ~= nil) and c or not Jc
			if Jc == g and c ~= nil then
				return
			end
			Kc = _T
			local h = k and k:GetMouse()
			if not g then
				Jc = _F
				_pc(function()
					if J then
						J.Modal = _F
					end
					d.MouseBehavior = Enum.MouseBehavior.LockCenter
					d.MouseIconEnabled = _F
				end)
				local c = f:Create(
					H,
					_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{
						Size = _un(0, E.MainW * 0.85, 0, E.MainH * 0.85),
						Position = _un(0.5, -(E.MainW * 0.85) / 2, 0.5, -(E.MainH * 0.85) / 2),
					}
				)
				local g = f:Create(
					H,
					_tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ BackgroundTransparency = 1 }
				)
				c:Play()
				g:Play()
				c.Completed:Connect(function()
					H.Visible = _F
					Kc = _F
				end)
			else
				Jc = _T
				H.Visible = _T
				_pc(function()
					if J then
						J.Modal = _T
					end
					if h then
						h.Icon = "rbxassetid://26140499"
					end
					d.MouseBehavior = Enum.MouseBehavior.Default
					d.MouseIconEnabled = _T
				end)
				H.Size = _un(0, E.MainW * 0.85, 0, E.MainH * 0.85)
				H.Position = _un(0.5, -(E.MainW * 0.85) / 2, 0.5, -(E.MainH * 0.85) / 2)
				H.BackgroundTransparency = 1
				local c = f:Create(
					H,
					_tw(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
					{ Size = _un(0, E.MainW, 0, E.MainH), Position = _un(0.5, -E.MainW / 2, 0.5, -E.MainH / 2) }
				)
				local g = f:Create(
					H,
					_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ BackgroundTransparency = 0.02 }
				)
				c:Play()
				g:Play()
				c.Completed:Connect(function()
					Kc = _F
				end)
			end
		end
		local function Mc()
			_pc(function()
				if sc then
					if sc.Entities then
						for c, d in _pr(sc.Entities) do
							if d.Highlight then
								_pc(function()
									d.Highlight:Destroy()
								end)
							end
							if d.Billboard then
								_pc(function()
									d.Billboard:Destroy()
								end)
							end
						end
						table.clear(sc.Entities)
					end
					if sc.Items then
						for c, d in _pr(sc.Items) do
							if d.Highlight then
								_pc(function()
									d.Highlight:Destroy()
								end)
							end
							if d.Billboard then
								_pc(function()
									d.Billboard:Destroy()
								end)
							end
						end
						table.clear(sc.Items)
					end
					if vc then
						_pc(vc)
					end
				end
			end)
			_pc(function()
				if G and G.Parent then
					G:Destroy()
				end
			end)
			_pc(function()
				local c = k.PlayerGui:FindFirstChild("MorphUI")
				local d = c and (c:FindFirstChild("Frame") and c.Frame:FindFirstChild("KAT_MinimapBlipOverlay", _T))
				if d then
					d:Destroy()
				end
			end)
		end
		local function Nc()
			_pc(function()
				if rb and (rb.activeProfile and (nb and (sb and ub))) then
					rb.profiles[rb.activeProfile] = nb(sb())
					ub()
				end
			end)
			if _G.VD_1981_ActiveConnections then
				for c, d in _ip(_G.VD_1981_ActiveConnections) do
					_pc(function()
						d:Disconnect()
					end)
				end
				table.clear(_G.VD_1981_ActiveConnections)
			end
			Mc()
			_pc(function()
				if J then
					J.Modal = _F
				end
				d.MouseBehavior = Enum.MouseBehavior.LockCenter
				d.MouseIconEnabled = _F
			end)
			_pc(function()
				(f:Create(
					H,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0), BackgroundTransparency = 1 }
				)):Play()
			end)
			_tks(function()
				_tkw(0.22)
				_pc(function()
					if F and F.Parent then
						F:Destroy()
					end
				end)
				m()
			end)
			_G.VD_1981_Cleanup = nil
		end
		_G.VD_1981_Cleanup = Nc
		N.MouseButton1Click:Connect(function()
			Lc(_F)
		end)
		O.MouseButton1Click:Connect(function()
			Nc()
		end)
		local Oc = d.InputBegan:Connect(function(c, d)
			if d then
				return
			end
			if
				c.KeyCode == Enum.KeyCode.K
				or c.KeyCode == Enum.KeyCode.RightShift
				or c.KeyCode == Enum.KeyCode.Insert
			then
				Lc()
			end
		end)
		_tin(_G.VD_1981_ActiveConnections, Oc)
		local function Pc()
			local c = _iw("Frame")
			c.Name = "KATALYST_Loader"
			c.Size = _un(0, 360, 0, 160)
			c.Position = _un(0.5, 0, 0.5, 0)
			c.AnchorPoint = _v2(0.5, 0.5)
			c.BackgroundColor3 = _cr(14, 15, 20)
			c.BackgroundTransparency = 1
			c.BorderSizePixel = 0
			c.ZIndex = 200
			c.Parent = F;
			(_iw("UICorner", c)).CornerRadius = UDim.new(0, 12)
			local d = _iw("UIStroke", c)
			d.Color = E.Stroke
			d.Thickness = 1
			d.Transparency = 1
			local g = _iw("TextLabel", c)
			g.Size = _un(1, -40, 0, 24)
			g.Position = _un(0, 20, 0, 22)
			g.BackgroundTransparency = 1
			g.RichText = _T
			g.Text = "<b>KATALYST</b>  <font color='#7b7e8c'><font size='11'>v1.0.0 BETA</font></font>"
			g.TextColor3 = _cr(255, 255, 255)
			g.Font = Enum.Font.Ubuntu
			g.TextSize = 16
			g.TextXAlignment = Enum.TextXAlignment.Left
			g.TextTransparency = 1
			g.ZIndex = 202
			local h = _iw("TextLabel", c)
			h.Size = _un(1, -100, 0, 18)
			h.Position = _un(0, 20, 0, 68)
			h.BackgroundTransparency = 1
			h.Text = "Initializing core systems..."
			h.TextColor3 = E.TextSub
			h.Font = Enum.Font.Ubuntu
			h.TextSize = 11.5
			h.TextXAlignment = Enum.TextXAlignment.Left
			h.TextTransparency = 1
			h.ZIndex = 202
			local i = _iw("TextLabel", c)
			i.Size = _un(0, 60, 0, 18)
			i.Position = _un(1, -80, 0, 68)
			i.BackgroundTransparency = 1
			i.Text = "0%"
			i.TextColor3 = _cr(240, 242, 250)
			i.Font = Enum.Font.Ubuntu
			i.TextSize = 11.5
			i.TextXAlignment = Enum.TextXAlignment.Right
			i.TextTransparency = 1
			i.ZIndex = 202
			local k = _iw("Frame", c)
			k.Size = _un(1, -40, 0, 4)
			k.Position = _un(0, 20, 0, 96)
			k.BackgroundColor3 = _cr(24, 25, 33)
			k.BackgroundTransparency = 1
			k.BorderSizePixel = 0
			k.ZIndex = 202
			(_iw("UICorner", k)).CornerRadius = UDim.new(1, 0)
			local l = _iw("Frame", k)
			l.Size = _un(0, 0, 1, 0)
			l.BackgroundColor3 = _cr(255, 255, 255)
			l.BackgroundTransparency = 1
			l.BorderSizePixel = 0
			l.ZIndex = 203
			(_iw("UICorner", l)).CornerRadius = UDim.new(1, 0)
			local m = _iw("TextLabel", c)
			m.Size = _un(1, -40, 0, 16)
			m.Position = _un(0, 20, 0, 118)
			m.BackgroundTransparency = 1
			m.Text = "Loading standalone interface..."
			m.TextColor3 = _cr(80, 83, 96)
			m.Font = Enum.Font.Ubuntu
			m.TextSize = 10.5
			m.TextXAlignment = Enum.TextXAlignment.Left
			m.TextTransparency = 1
			m.ZIndex = 202
			local n = _iw("Sound")
			n.Looped = _T
			n.Parent = j
			local function o(j, n)
				local o = _tw(n, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
				(f:Create(c, o, { BackgroundTransparency = (j == 1) and 1 or 0.05 })):Play();
				(f:Create(d, o, { Transparency = j })):Play();
				(f:Create(g, o, { TextTransparency = j })):Play();
				(f:Create(h, o, { TextTransparency = j })):Play();
				(f:Create(i, o, { TextTransparency = j })):Play();
				(f:Create(k, o, { BackgroundTransparency = j })):Play();
				(f:Create(l, o, { BackgroundTransparency = j })):Play();
				(f:Create(m, o, { TextTransparency = j })):Play()
			end
			o(0, 0.4)
			local p = {
				{ pct = 15, text = "Establishing secure environment..." },
				{ pct = 35, text = "Loading features..." },
				{ pct = 55, text = "Loading visual themes..." },
				{ pct = 75, text = "Preparing UI modules..." },
				{ pct = 90, text = "Synchronizing configuration profiles..." },
				{ pct = 100, text = "Ready!" },
			}
			_tks(function()
				_tks(function()
					local c = {
						{
							url = "",
							file = "KAT_Loading.mp3",
							fallback = "rbxassetid://107835950539866",
						},
						{
							url = "https://ia600609.us.archive.org/31/items/death3_202607/death3.ogg",
							file = "KAT_Loading_2.ogg",
							fallback = "rbxassetid://107835950539866",
						},
						{
							url = "https://ia601905.us.archive.org/21/items/death4/death4.ogg",
							file = "KAT_Loading_3.ogg",
							fallback = "rbxassetid://107835950539866",
						},
						{
							url = "https://ia802905.us.archive.org/19/items/death5_202607/death5.ogg",
							file = "KAT_Loading_4.ogg",
							fallback = "rbxassetid://107835950539866",
						},
					}
					local d = c[math.random(1, #c)]
					local g = D(d.url, d.file, d.fallback)
					if g then
						n.SoundId = g
						n:Play();
						(f:Create(n, _tw(0.8), { Volume = 0.4 })):Play()
					end
				end)
				_tks(function()
					B(function(c, d)
						if c then
							m.Text = "All features unlocked"
							m.TextColor3 = E.Success
						end
					end)
				end)
				local d = 100
				local g = 1
				for c = 1, d, 1 do
					local j = c / d;
					(f:Create(l, _tw(0.03, Enum.EasingStyle.Quad), { Size = _un(j, 0, 1, 0) })):Play()
					i.Text = _ts(c) .. "%"
					if g <= #p and c >= p[g].pct then
						h.Text = p[g].text
						g = g + 1
					end
					_tkw(0.025)
				end
				_tkw(0.3)
				o(1, 0.4);
				(f:Create(n, _tw(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Volume = 0 })):Play()
				_tkw(0.6)
				c:Destroy()
				n:Stop()
				n:Destroy()
				Lc(_T)
			end)
		end
		_G.VD_1981_Cleanup = Nc
		_tks(Pc)
	end
end
