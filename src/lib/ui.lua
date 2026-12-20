return function()
	return function(d)
		d = d or {}
		local e = (type(getgenv) == "function" and getgenv()) or _G
		local k = _rg(e, "KatalystQuietWarn") or warn
		local l = d.CFG
			or {
				SilentMode = _F,
				MenuNotifications = _T,
				NoticeLimit = 8,
				NoticeDuration = 1,
				NoticeScale = 1,
				NoticeHistory = _F,
				NoticeInfo = _T,
				NoticeSuccess = _T,
				NoticeWarning = _T,
				NoticeError = _T,
				MenuPalette = "Default",
				ChristmasTheme = _F,
				ChristmasFX = _F,
				DeveloperMode = _F,
				ExternalMenu = _F,
				MenuLayoutProfile = {},
				KatalystUIScale = 1,
				KatalystUIAccent = { r = 139, g = 92, b = 246 },
			}
		local G = d.G or {}
		if type(G.getGuiParent) ~= "function" then
			G.getGuiParent = function()
				if type(gethui) == "function" then
					local ok, m = _pc(gethui)
					if ok and m then
						return m
					end
				end
				return game:GetService("CoreGui")
			end
		end
		if type(G.queueConfigSave) ~= "function" then
			G.queueConfigSave = function() end
		end
		if not G.StarterGui then
			_pc(function()
				G.StarterGui = game:GetService("StarterGui")
			end)
		end
		if type(G.InterfaceTools) ~= "table" then
			local m = { history = {}, counts = { info = 0, success = 0, warning = 0, error = 0 } }
			local o =
				{ info = "NoticeInfo", success = "NoticeSuccess", warning = "NoticeWarning", error = "NoticeError" }
			function m.number(q, u, v, z)
				local n = _tn(q)
				if not n or n ~= n or n == math.huge or n == -math.huge then
					n = u
				end
				if n < v then
					n = v
				end
				if n > z then
					n = z
				end
				return n
			end
			function m.level(q, u)
				if o[u] then
					return u
				end
				local v = _slw(_ts(q))
				for _, w in _ip({ "failed", "error", "could not", "unable to", "not saved" }) do
					if v:find(w, 1, _T) then
						return "error"
					end
				end
				for _, w in _ip({ "warning", "paused", "unavailable", "not available" }) do
					if v:find(w, 1, _T) then
						return "warning"
					end
				end
				for _, w in _ip({ "successfully", "saved.", "copied", "completed" }) do
					if v:find(w, 1, _T) then
						return "success"
					end
				end
				return "info"
			end
			function m.allowed(q, u)
				local v = m.level(q, u)
				if l.SilentMode == _T and (v == "info" or v == "success") then
					return _F, v
				end
				return l.MenuNotifications ~= _F and l[o[v]] ~= _F, v
			end
			function m.duration(q)
				return m.number(q, 4, 0, 120) * m.number(l.NoticeDuration, 1, 0.5, 2)
			end
			function m.record(q, u)
				m.counts[u] = (m.counts[u] or 0) + 1
			end
			G.InterfaceTools = m
		end
		local m = d.EXTERNAL_MENU
		local S = d.S or {}
		local UI = d.UI or {}
		local o = (function()
			local q = {}
			local u = {}
			local v = (function()
				local z = game:GetService("UserInputService")
				local A = game:GetService("TextService")
				local B = game:GetService("Teams")
				local C = game:GetService("Players")
				local D = game:GetService("RunService")
				local E = game:GetService("TweenService")
				local F = D.RenderStepped
				local J = C.LocalPlayer
				local K = J:GetMouse()
				local L = protectgui or (syn and syn.protect_gui) or function() end
				local M = _iw("ScreenGui")
				M:SetAttribute("KatalystOwned", _T)
				M.Enabled = l.SilentMode ~= _T
				M.ZIndexBehavior = Enum.ZIndexBehavior.Global
				local N = nil
				if type(gethui) == "function" then
					local O, P = _pc(gethui)
					if O and _tf(P) == "Instance" then
						N = P
					end
				end
				if not N and G and type(G.getGuiParent) == "function" then
					N = G.getGuiParent()
				end
				if not N then
					L(M)
					N = game:GetService("CoreGui")
				end
				M.Parent = N
				local O = q
				local P = u
				local Q = {
					Registry = {},
					RegistryMap = {},
					HudRegistry = {},
					FontColor = _cr(235, 237, 242),
					MutedFontColor = _cr(142, 148, 160),
					MainColor = _cr(22, 24, 29),
					SurfaceColor = _cr(28, 31, 38),
					BackgroundColor = _cr(15, 16, 19),
					AccentColor = _cr(139, 92, 246),
					OutlineColor = _cr(40, 45, 54),
					RiskColor = _cr(235, 77, 75),
					Black = _cr(9, 10, 13),
					Font = Enum.Font.Gotham,
					FontMedium = Enum.Font.GothamMedium,
					FontBold = Enum.Font.GothamBold,
					OpenedFrames = {},
					DependencyBoxes = {},
					Signals = {},
					ScreenGui = M,
				}
				local function R()
					local U = C:GetPlayers()
					for i = 1, #U do
						U[i] = U[i].Name
					end
					table.sort(U, function(Z, aa)
						return Z < aa
					end)
					return U
				end
				local function U()
					local Z = B:GetTeams()
					for i = 1, #Z do
						Z[i] = Z[i].Name
					end
					table.sort(Z, function(aa, ab)
						return aa < ab
					end)
					return Z
				end
				function Q:SafeCallback(f, ...)
					if not f then
						return
					end
					if not Q.NotifyOnError then
						return f(...)
					end
					local Z, aa = _pc(f, ...)
					if not Z then
						local _, i = aa:find(":%d+: ")
						if not i then
							return Q:Notify(aa)
						end
						return Q:Notify(aa:sub(i + 1), 3)
					end
				end
				function Q:AttemptSave()
					if Q.SaveManager then
						Q.SaveManager:Save()
					end
				end
				local Z = {}
				function Q:BuildControl(aa, ab)
					local ac = aa.Container
					local ad = Z[ac]
					if not ad then
						ad = { active = 0, children = {} }
						Z[ac] = ad
					end
					ad.active = ad.active + 1
					local ae = #ad.children + 1
					local Ok, af = _pc(ab, aa)
					ad.active = ad.active - 1
					if ad.active == 0 then
						Z[ac] = nil
					end
					if not Ok then
						error(af, 0)
					end
					local ag = {}
					for I = ae, #ad.children do
						local ah = ad.children[I]
						if ah.Parent == ac and ah:IsA("GuiObject") then
							ag[#ag + 1] = ah
						end
					end
					return af, ag
				end
				local aa = ColorSequence.new({
					ColorSequenceKeypoint.new(0, _cr(255, 255, 255)),
					ColorSequenceKeypoint.new(1, _cr(232, 234, 238)),
				})
				function Q:Create(ab, ac)
					local ad = ab
					if type(ab) == "string" then
						ad = _iw(ab)
					end
					for ae, af in next, ac do
						if ae ~= "Parent" then
							ad[ae] = af
						end
					end
					if ac.Parent ~= nil then
						ad.Parent = ac.Parent
						local ae = Z[ac.Parent]
						if ae then
							ae.children[#ae.children + 1] = ad
						end
					end
					return ad
				end
				function Q:ApplyTextStroke(ab)
					ab.TextStrokeColor3 = _cr(6, 7, 10)
					ab.TextStrokeTransparency = 0.72
				end
				function Q:CreateLabel(ab, ac)
					local ad = Q:Create(
						"TextLabel",
						{
							BackgroundTransparency = 1,
							Font = Q.Font,
							TextColor3 = Q.FontColor,
							TextSize = 16,
							TextStrokeTransparency = 0,
						}
					)
					Q:ApplyTextStroke(ad)
					Q:AddToRegistry(ad, { TextColor3 = "FontColor" }, ac)
					return Q:Create(ad, ab)
				end
				function Q:MakeDraggable(Instance, ab)
					Instance.Active = _T
					Instance.InputBegan:Connect(function(ac)
						if ac.UserInputType == Enum.UserInputType.MouseButton1 then
							local ad = _v2(K.X - Instance.AbsolutePosition.X, K.Y - Instance.AbsolutePosition.Y)
							if ad.Y > (ab or 40) then
								return
							end
							while
								not Q._unloaded
								and Instance.Parent
								and z:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
							do
								Instance.Position = _un(
									0,
									K.X - ad.X + (Instance.Size.X.Offset * Instance.AnchorPoint.X),
									0,
									K.Y - ad.Y + (Instance.Size.Y.Offset * Instance.AnchorPoint.Y)
								)
								F:Wait()
							end
						end
					end)
				end
				local ab, ac, ad
				local ae = 0
				local function af(ag, ah)
					local x, y = K.X + 15, K.Y + 12
					local ai, aj = K.ViewSizeX, K.ViewSizeY
					if ai and ai > 0 and x + ag > ai then
						x = _mx(0, K.X - ag - 8)
					end
					if aj and aj > 0 and y + ah > aj then
						y = _mx(0, K.Y - ah - 8)
					end
					return _uo(x, y)
				end
				local ag = _v2(310, 400)
				function Q:AddToolTip(ah, ai)
					ai.MouseEnter:Connect(function()
						if Q._unloaded or Q:MouseIsOverOpenedFrame() then
							return
						end
						if not ab then
							ab = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.MainColor,
									BorderColor3 = Q.OutlineColor,
									ZIndex = 100,
									Visible = _F,
									Parent = Q.ScreenGui,
								}
							)
							Q:Create("UICorner", { CornerRadius = UDim.new(0, 4), Parent = ab })
							Q:AddToRegistry(ab, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" })
							ac = Q:CreateLabel({
								Position = _uo(7, 4),
								TextSize = 13,
								TextWrapped = _T,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextYAlignment = Enum.TextYAlignment.Top,
								ZIndex = 101,
								Parent = ab,
							})
						end
						local X, Y = Q:GetTextBounds(ah, Q.Font, 13, ag)
						local W, H = X + 14, Y + 8
						ab.Size = _uo(W, H)
						ac.Size = _uo(X + 2, Y + 2)
						ac.Text = ah
						ad = ai
						ae = ae + 1
						local aj = ae
						ab.Position = af(W, H)
						ab.Visible = _T
						while aj == ae and not Q._unloaded do
							D.Heartbeat:Wait()
							if aj ~= ae then
								return
							end
							if Q._unloaded or not ab.Parent or not ai.Parent then
								break
							end
							ab.Position = af(W, H)
						end
						if aj == ae then
							ad = nil
							if ab.Parent then
								ab.Visible = _F
							end
						end
					end)
					ai.MouseLeave:Connect(function()
						if ad ~= ai then
							return
						end
						ad = nil
						ae = ae + 1
						if ab.Parent then
							ab.Visible = _F
						end
					end)
				end
				function Q:OnHighlight(ah, Instance, ai, aj)
					ah.MouseEnter:Connect(function()
						local ak = Q.RegistryMap[Instance]
						for al, am in next, ai do
							Instance[al] = Q[am] or am
							if ak and ak.Properties[al] then
								ak.Properties[al] = am
							end
						end
					end)
					ah.MouseLeave:Connect(function()
						local ak = Q.RegistryMap[Instance]
						for al, am in next, aj do
							Instance[al] = Q[am] or am
							if ak and ak.Properties[al] then
								ak.Properties[al] = am
							end
						end
					end)
				end
				function Q:MouseIsOverOpenedFrame()
					for ah, _ in next, Q.OpenedFrames do
						local ai, aj = ah.AbsolutePosition, ah.AbsoluteSize
						if K.X >= ai.X and K.X <= ai.X + aj.X and K.Y >= ai.Y and K.Y <= ai.Y + aj.Y then
							return _T
						end
					end
				end
				function Q:IsMouseOverFrame(ah)
					local ai, aj = ah.AbsolutePosition, ah.AbsoluteSize
					if K.X >= ai.X and K.X <= ai.X + aj.X and K.Y >= ai.Y and K.Y <= ai.Y + aj.Y then
						return _T
					end
				end
				function Q:UpdateDependencyBoxes()
					for _, ah in next, Q.DependencyBoxes do
						ah:Update()
					end
				end
				function Q:MapValue(ah, ai, aj, ak, al)
					return (1 - ((ah - ai) / (aj - ai))) * ak + ((ah - ai) / (aj - ai)) * al
				end
				local ah = _v2(1920, 1080)
				local ai, aj, ak = {}, {}, 0
				function Q:GetTextBounds(al, Font, am, an)
					al = _ts(al or "")
					an = an or ah
					local ao
					if #al <= 256 then
						ao = _ts(Font) .. "\0" .. _ts(am) .. "\0" .. _ts(an.X) .. "\0" .. _ts(an.Y) .. "\0" .. al
						local ap = ai[ao]
						if ap then
							return ap.X, ap.Y
						end
					end
					local ap = A:GetTextSize(al, am, Font, an)
					if ao then
						ak = ak % 512 + 1
						local aq = aj[ak]
						if aq then
							ai[aq] = nil
						end
						aj[ak], ai[ao] = ao, ap
					end
					return ap.X, ap.Y
				end
				local al, am = {}, _F
				function Q:QueueLayout(an, ao)
					if Q._unloaded or not an.Parent then
						return
					end
					al[an] = ao
					if am then
						return
					end
					am = _T
					task.defer(function()
						local ap = al
						al, am = {}, _F
						if Q._unloaded then
							return
						end
						for aq, ar in _pr(ap) do
							if aq.Parent then
								local OK, as = _pc(ar)
								if not OK then
									warn("Katalyst UI layout failed: " .. _ts(as))
								end
							end
						end
					end)
				end
				local function an()
					local ao, ap = Q.KeybindContainer, Q.KeybindFrame
					if not ao or not ao.Parent or not ap or not ap.Parent then
						return
					end
					local aq, ar = 0, 0
					for _, as in _ip(ao:GetChildren()) do
						if as:IsA("TextLabel") and as.Visible then
							aq, ar = _mx(aq, as.TextBounds.X), ar + 18
						end
					end
					local as = _un(0, _mx(aq + 10, 210), 0, ar + 23)
					if ap.Size ~= as then
						ap.Size = as
					end
				end
				function Q:ResizeKeybindHud()
					if Q.KeybindFrame then
						Q:QueueLayout(Q.KeybindFrame, an)
					end
				end
				function Q:GetDarkerColor(ao)
					local H, S, V = _C3.toHSV(ao)
					return _C3.fromHSV(H, S, V / 1.5)
				end
				function Q:RefreshDerivedColors()
					Q.AccentColorDark = Q.MainColor:Lerp(Q.AccentColor, 0.22)
					Q.MutedFontColor = Q.FontColor:Lerp(Q.BackgroundColor, 0.44)
					Q.SurfaceColor = Q.MainColor:Lerp(Q.FontColor, 0.04)
				end
				Q:RefreshDerivedColors()
				function Q:AddToRegistry(Instance, ao, ap)
					local aq = Q.RegistryMap[Instance]
					if aq then
						for ar, as in _pr(ao) do
							aq.Properties[ar] = as
						end
					else
						aq = { Instance = Instance, Properties = ao, Idx = #Q.Registry + 1 }
						Q.Registry[aq.Idx], Q.RegistryMap[Instance] = aq, aq
					end
					if ap and not aq.HudIdx then
						aq.HudIdx = #Q.HudRegistry + 1
						Q.HudRegistry[aq.HudIdx] = aq
					end
				end
				function Q:RemoveFromRegistry(Instance)
					local ao = Q.RegistryMap[Instance]
					if ao then
						local ap = #Q.Registry
						local aq = Q.Registry[ap]
						Q.Registry[ao.Idx] = aq
						Q.Registry[ap] = nil
						if aq ~= ao then
							aq.Idx = ao.Idx
						end
						if ao.HudIdx then
							local ar = #Q.HudRegistry
							local as = Q.HudRegistry[ar]
							Q.HudRegistry[ao.HudIdx] = as
							Q.HudRegistry[ar] = nil
							if as ~= ao then
								as.HudIdx = ao.HudIdx
							end
						end
						ao.Idx, ao.HudIdx = nil, nil
						Q.RegistryMap[Instance] = nil
					end
				end
				function Q:UpdateColorsUsingRegistry()
					for ao, ap in next, Q.Registry do
						for aq, ar in next, ap.Properties do
							if type(ar) == "string" then
								local as = Q[ar]
								if ap.Instance[aq] ~= as then
									ap.Instance[aq] = as
								end
							elseif type(ar) == "function" then
								local as = ar()
								if ap.Instance[aq] ~= as then
									ap.Instance[aq] = as
								end
							end
						end
					end
				end
				function Q:GiveSignal(ao)
					if Q._unloaded then
						ao:Disconnect()
						return
					end
					_tin(Q.Signals, ao)
				end
				function Q:Unload()
					if Q._unloaded then
						return
					end
					Q._unloaded = _T
					_pc(function()
						local rs = game:GetService("RunService")
						if rs and rs.UnbindFromRenderStep then
							rs:UnbindFromRenderStep("KatalystMouseUnlock")
						end
					end)
					for ao = #Q.Signals, 1, -1 do
						local ap = _trm(Q.Signals, ao)
						ap:Disconnect()
					end
					local OK, ao = _T, nil
					if Q._onUnload then
						OK, ao = _pc(Q._onUnload)
					end
					Q._onUnload = nil
					if Q.ClearNotifications then
						Q:ClearNotifications()
					end
					table.clear(al)
					table.clear(ai)
					table.clear(aj)
					table.clear(Q.RegistryMap)
					table.clear(Q.Registry)
					table.clear(Q.HudRegistry)
					table.clear(Q.OpenedFrames)
					table.clear(Q.DependencyBoxes)
					M:Destroy()
					if not OK then
						warn("Katalyst UI cleanup failed: " .. _ts(ao))
					end
				end
				function Q:OnUnload(ao)
					Q._onUnload = ao
				end
				Q:GiveSignal(M.DescendantRemoving:Connect(function(Instance)
					if Q.RegistryMap[Instance] then
						Q:RemoveFromRegistry(Instance)
					end
				end))
				local ao = {}
				do
					local ap = {}
					local aq
					function ap:AddColorPicker(ar, as)
						local at = self.TextLabel
						assert(as.Default, "AddColorPicker: Missing default value.")
						local au = {
							Value = as.Default,
							Transparency = as.Transparency or 0,
							Type = "ColorPicker",
							Title = type(as.Title) == "string" and as.Title or "Color picker",
							Callback = as.Callback or function(av) end,
						}
						function au:SetHSVFromRGB(av)
							local H, S, V = _C3.toHSV(av)
							au.Hue = H
							au.Sat = S
							au.Vib = V
						end
						au:SetHSVFromRGB(au.Value)
						if self.ShrinkHitbox then
							self:ShrinkHitbox()
						end
						local av = Q:Create(
							"Frame",
							{
								BackgroundColor3 = au.Value,
								BorderColor3 = Q.OutlineColor,
								BorderMode = Enum.BorderMode.Inset,
								Size = _un(0, 26, 0, 14),
								ZIndex = 9,
								Parent = at,
							}
						)
						local aw = Q:Create(
							"ImageLabel",
							{
								BorderSizePixel = 0,
								Size = _un(0, 27, 0, 13),
								ZIndex = 5,
								Image = "http://www.roblox.com/asset/?id=12977615774",
								Visible = not not as.Transparency,
								Parent = av,
							}
						)
						local ax, ay, az
						local function aA()
							ax = Q:Create(
								"Frame",
								{
									Name = "Color",
									BackgroundColor3 = _cn(1, 1, 1),
									BorderColor3 = _cn(0, 0, 0),
									Position = _uo(av.AbsolutePosition.X, av.AbsolutePosition.Y + 18),
									Size = _uo(230, as.Transparency and 271 or 253),
									Visible = _F,
									ZIndex = 15,
									Parent = M,
								}
							)
							av:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
								ax.Position = _uo(av.AbsolutePosition.X, av.AbsolutePosition.Y + 18)
							end)
							local aB = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.BackgroundColor,
									BorderColor3 = Q.OutlineColor,
									BorderMode = Enum.BorderMode.Inset,
									Size = _un(1, 0, 1, 0),
									ZIndex = 16,
									Parent = ax,
								}
							)
							local aC = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.AccentColor,
									BorderSizePixel = 0,
									Size = _un(1, 0, 0, 2),
									ZIndex = 17,
									Parent = aB,
								}
							)
							local aD = Q:Create(
								"Frame",
								{
									BorderColor3 = _cn(0, 0, 0),
									Position = _un(0, 4, 0, 25),
									Size = _un(0, 200, 0, 200),
									ZIndex = 17,
									Parent = aB,
								}
							)
							local aE = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.BackgroundColor,
									BorderColor3 = Q.OutlineColor,
									BorderMode = Enum.BorderMode.Inset,
									Size = _un(1, 0, 1, 0),
									ZIndex = 18,
									Parent = aD,
								}
							)
							local aF = Q:Create(
								"ImageLabel",
								{
									BorderSizePixel = 0,
									Size = _un(1, 0, 1, 0),
									ZIndex = 18,
									Image = "rbxassetid://4155801252",
									Parent = aE,
								}
							)
							local aG = Q:Create(
								"ImageLabel",
								{
									AnchorPoint = _v2(0.5, 0.5),
									Size = _un(0, 6, 0, 6),
									BackgroundTransparency = 1,
									Image = "http://www.roblox.com/asset/?id=9619665977",
									ImageColor3 = _cn(0, 0, 0),
									ZIndex = 19,
									Parent = aF,
								}
							)
							local aH = Q:Create(
								"ImageLabel",
								{
									Size = _un(0, aG.Size.X.Offset - 2, 0, aG.Size.Y.Offset - 2),
									Position = _un(0, 1, 0, 1),
									BackgroundTransparency = 1,
									Image = "http://www.roblox.com/asset/?id=9619665977",
									ZIndex = 20,
									Parent = aG,
								}
							)
							local aI = Q:Create(
								"Frame",
								{
									BorderColor3 = _cn(0, 0, 0),
									Position = _un(0, 208, 0, 25),
									Size = _un(0, 15, 0, 200),
									ZIndex = 17,
									Parent = aB,
								}
							)
							local aJ = Q:Create(
								"Frame",
								{ BackgroundColor3 = _cn(1, 1, 1), BorderSizePixel = 0, Size = _un(1, 0, 1, 0), ZIndex = 18, Parent = aI }
							)
							local aK = Q:Create(
								"Frame",
								{
									BackgroundColor3 = _cn(1, 1, 1),
									AnchorPoint = _v2(0, 0.5),
									BorderColor3 = _cn(0, 0, 0),
									Size = _un(1, 0, 0, 1),
									ZIndex = 18,
									Parent = aJ,
								}
							)
							local aL = Q:Create(
								"Frame",
								{
									BorderColor3 = _cn(0, 0, 0),
									Position = _uo(4, 228),
									Size = _un(0.5, -6, 0, 20),
									ZIndex = 18,
									Parent = aB,
								}
							)
							local aM = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.MainColor,
									BorderColor3 = Q.OutlineColor,
									BorderMode = Enum.BorderMode.Inset,
									Size = _un(1, 0, 1, 0),
									ZIndex = 18,
									Parent = aL,
								}
							)
							Q:Create("UIGradient", { Color = aa, Rotation = 90, Parent = aM })
							local aN = Q:Create(
								"TextBox",
								{
									BackgroundTransparency = 1,
									Position = _un(0, 5, 0, 0),
									Size = _un(1, -5, 1, 0),
									Font = Q.Font,
									PlaceholderColor3 = _cr(190, 190, 190),
									PlaceholderText = "Hex color",
									Text = "#FFFFFF",
									TextColor3 = Q.FontColor,
									TextSize = 14,
									TextStrokeTransparency = 0,
									TextXAlignment = Enum.TextXAlignment.Left,
									ZIndex = 20,
									Parent = aM,
								}
							)
							Q:ApplyTextStroke(aN)
							local aO = Q:Create(
								aL:Clone(),
								{ Position = _un(0.5, 2, 0, 228), Size = _un(0.5, -6, 0, 20), Parent = aB }
							)
							local aP = Q:Create(
								aO.Frame:FindFirstChild("TextBox"),
								{ Text = "255, 255, 255", PlaceholderText = "RGB color", TextColor3 = Q.FontColor }
							)
							local aQ, aR, aS
							if as.Transparency then
								aQ = Q:Create(
									"Frame",
									{
										BorderColor3 = _cn(0, 0, 0),
										Position = _uo(4, 251),
										Size = _un(1, -8, 0, 15),
										ZIndex = 19,
										Parent = aB,
									}
								)
								aR = Q:Create(
									"Frame",
									{
										BackgroundColor3 = au.Value,
										BorderColor3 = Q.OutlineColor,
										BorderMode = Enum.BorderMode.Inset,
										Size = _un(1, 0, 1, 0),
										ZIndex = 19,
										Parent = aQ,
									}
								)
								Q:AddToRegistry(aR, { BorderColor3 = "OutlineColor" })
								Q:Create(
									"ImageLabel",
									{
										BackgroundTransparency = 1,
										Size = _un(1, 0, 1, 0),
										Image = "http://www.roblox.com/asset/?id=12978095818",
										ZIndex = 20,
										Parent = aR,
									}
								)
								aS = Q:Create(
									"Frame",
									{
										BackgroundColor3 = _cn(1, 1, 1),
										AnchorPoint = _v2(0.5, 0),
										BorderColor3 = _cn(0, 0, 0),
										Size = _un(0, 1, 1, 0),
										ZIndex = 21,
										Parent = aR,
									}
								)
							end
							local aT = Q:CreateLabel({
								Size = _un(1, 0, 0, 14),
								Position = _uo(5, 5),
								TextXAlignment = Enum.TextXAlignment.Left,
								TextSize = 14,
								Text = au.Title,
								TextWrapped = _F,
								ZIndex = 16,
								Parent = aB,
							})
							ay = {}
							do
								ay.Options = {}
								ay.Container =
									Q:Create("Frame", { BorderColor3 = _cn(), ZIndex = 14, Visible = _F, Parent = M })
								ay.Inner = Q:Create(
									"Frame",
									{
										BackgroundColor3 = Q.BackgroundColor,
										BorderColor3 = Q.OutlineColor,
										BorderMode = Enum.BorderMode.Inset,
										Size = _us(1, 1),
										ZIndex = 15,
										Parent = ay.Container,
									}
								)
								local aU = Q:Create(
									"UIListLayout",
									{
										Name = "Layout",
										FillDirection = Enum.FillDirection.Vertical,
										SortOrder = Enum.SortOrder.LayoutOrder,
										Parent = ay.Inner,
									}
								)
								Q:Create(
									"UIPadding",
									{ Name = "Padding", PaddingLeft = UDim.new(0, 4), Parent = ay.Inner }
								)
								local function aV()
									if not ay.Container.Parent or not av.Parent then
										return
									end
									ay.Container.Position =
										_uo((av.AbsolutePosition.X + av.AbsoluteSize.X) + 4, av.AbsolutePosition.Y + 1)
								end
								local function aW()
									if not ay.Container.Parent or not ay.Inner.Parent or aU.Parent ~= ay.Inner then
										return
									end
									local aX = 60
									for i, aY in next, ay.Inner:GetChildren() do
										if aY:IsA("TextLabel") then
											aX = _mx(aX, aY.TextBounds.X)
										end
									end
									ay.Container.Size = _uo(aX + 8, aU.AbsoluteContentSize.Y + 4)
								end
								Q:GiveSignal(av:GetPropertyChangedSignal("AbsolutePosition"):Connect(aV))
								Q:GiveSignal(aU:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(aW))
								_tks(aV)
								_tks(aW)
								Q:AddToRegistry(
									ay.Inner,
									{ BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" }
								)
								function ay:Show()
									self.Container.Visible = _T
								end
								function ay:Hide()
									self.Container.Visible = _F
								end
								function ay:AddOption(aX, aY)
									if type(aY) ~= "function" then
										aY = function() end
									end
									local aZ = Q:CreateLabel({
										Active = _F,
										Size = _un(1, 0, 0, 15),
										TextSize = 13,
										Text = aX,
										ZIndex = 16,
										Parent = self.Inner,
										TextXAlignment = Enum.TextXAlignment.Left,
									})
									Q:OnHighlight(aZ, aZ, { TextColor3 = "AccentColor" }, { TextColor3 = "FontColor" })
									aZ.InputBegan:Connect(function(a0)
										if a0.UserInputType ~= Enum.UserInputType.MouseButton1 then
											return
										end
										aY()
									end)
								end
								ay:AddOption("Copy color", function()
									Q.ColorClipboard = au.Value
									Q:Notify("Copied color!", 2)
								end)
								ay:AddOption("Paste color", function()
									if not Q.ColorClipboard then
										return Q:Notify("You have not copied a color!", 2)
									end
									au:SetValueRGB(Q.ColorClipboard)
								end)
								ay:AddOption("Copy HEX", function()
									_pc(setclipboard, au.Value:ToHex())
									Q:Notify("Copied hex code to clipboard!", 2)
								end)
								ay:AddOption("Copy RGB", function()
									_pc(
										setclipboard,
										_tcc(
											{ _mf(au.Value.R * 255), _mf(au.Value.G * 255), _mf(au.Value.B * 255) },
											", "
										)
									)
									Q:Notify("Copied RGB values to clipboard!", 2)
								end)
							end
							Q:AddToRegistry(aB, { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" })
							Q:AddToRegistry(aC, { BackgroundColor3 = "AccentColor" })
							Q:AddToRegistry(aE, { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" })
							Q:AddToRegistry(aM, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" })
							Q:AddToRegistry(aO.Frame, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" })
							Q:AddToRegistry(aP, { TextColor3 = "FontColor" })
							Q:AddToRegistry(aN, { TextColor3 = "FontColor" })
							if not aq then
								local aU = {}
								for aV = 0, 1, 0.1 do
									_tin(aU, ColorSequenceKeypoint.new(aV, _C3.fromHSV(aV, 1, 1)))
								end
								aq = ColorSequence.new(aU)
							end
							local aU = Q:Create("UIGradient", { Color = aq, Rotation = 90, Parent = aJ })
							aN.FocusLost:Connect(function(aV)
								if aV then
									local aW, aX = _pc(_C3.fromHex, aN.Text)
									if aW and _tf(aX) == "Color3" then
										au.Hue, au.Sat, au.Vib = _C3.toHSV(aX)
									end
								end
								au:Display()
							end)
							aP.FocusLost:Connect(function(aV)
								if aV then
									local r, g, b = aP.Text:match("(%d+),%s*(%d+),%s*(%d+)")
									if r and g and b then
										au.Hue, au.Sat, au.Vib = _C3.toHSV(_cr(r, g, b))
									end
								end
								au:Display()
							end)
							az = function()
								aF.BackgroundColor3 = _C3.fromHSV(au.Hue, 1, 1)
								if aR then
									aR.BackgroundColor3 = au.Value
									aS.Position = _un(1 - au.Transparency, 0, 0, 0)
								end
								aG.Position = _un(au.Sat, 0, 1 - au.Vib, 0)
								aK.Position = _un(0, 0, au.Hue, 0)
								aN.Text = "#" .. au.Value:ToHex()
								aP.Text =
									_tcc({ _mf(au.Value.R * 255), _mf(au.Value.G * 255), _mf(au.Value.B * 255) }, ", ")
							end
							aF.InputBegan:Connect(function(aV)
								if aV.UserInputType == Enum.UserInputType.MouseButton1 then
									while z:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
										local aW = aF.AbsolutePosition.X
										local aX = aW + aF.AbsoluteSize.X
										local aY = _mc(K.X, aW, aX)
										local aZ = aF.AbsolutePosition.Y
										local a0 = aZ + aF.AbsoluteSize.Y
										local a1 = _mc(K.Y, aZ, a0)
										au.Sat = (aY - aW) / (aX - aW)
										au.Vib = 1 - ((a1 - aZ) / (a0 - aZ))
										au:Display()
										F:Wait()
									end
									Q:AttemptSave()
								end
							end)
							aJ.InputBegan:Connect(function(aV)
								if aV.UserInputType == Enum.UserInputType.MouseButton1 then
									while z:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
										local aW = aJ.AbsolutePosition.Y
										local aX = aW + aJ.AbsoluteSize.Y
										local aY = _mc(K.Y, aW, aX)
										au.Hue = ((aY - aW) / (aX - aW))
										au:Display()
										F:Wait()
									end
									Q:AttemptSave()
								end
							end)
							if aR then
								aR.InputBegan:Connect(function(aV)
									if aV.UserInputType == Enum.UserInputType.MouseButton1 then
										while z:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
											local aW = aR.AbsolutePosition.X
											local aX = aW + aR.AbsoluteSize.X
											local aY = _mc(K.X, aW, aX)
											au.Transparency = 1 - ((aY - aW) / (aX - aW))
											au:Display()
											F:Wait()
										end
										Q:AttemptSave()
									end
								end)
							end
							Q:GiveSignal(z.InputBegan:Connect(function(aV)
								if not ax.Visible and not ay.Container.Visible then
									return
								end
								if aV.UserInputType == Enum.UserInputType.MouseButton1 then
									local aW, aX = ax.AbsolutePosition, ax.AbsoluteSize
									if
										K.X < aW.X
										or K.X > aW.X + aX.X
										or K.Y < (aW.Y - 20 - 1)
										or K.Y > aW.Y + aX.Y
									then
										au:Hide()
									end
									if not Q:IsMouseOverFrame(ay.Container) then
										ay:Hide()
									end
								end
								if aV.UserInputType == Enum.UserInputType.MouseButton2 and ay.Container.Visible then
									if not Q:IsMouseOverFrame(ay.Container) and not Q:IsMouseOverFrame(av) then
										ay:Hide()
									end
								end
							end))
							az()
						end
						function au:Display()
							au.Value = _C3.fromHSV(au.Hue, au.Sat, au.Vib)
							Q:Create(
								av,
								{
									BackgroundColor3 = au.Value,
									BackgroundTransparency = au.Transparency,
									BorderColor3 = Q:GetDarkerColor(au.Value),
								}
							)
							if az then
								az()
							end
							Q:SafeCallback(au.Callback, au.Value)
							Q:SafeCallback(au.Changed, au.Value)
						end
						function au:OnChanged(aB)
							au.Changed = aB
							aB(au.Value)
						end
						function au:Show()
							if not ax then
								aA()
							end
							for aB, aC in next, Q.OpenedFrames do
								if aB.Name == "Color" then
									aB.Visible = _F
									Q.OpenedFrames[aB] = nil
								end
							end
							ax.Visible = _T
							Q.OpenedFrames[ax] = _T
						end
						function au:Hide()
							if not ax then
								return
							end
							ax.Visible = _F
							Q.OpenedFrames[ax] = nil
						end
						function au:SetValue(aB, aC)
							local aD = _C3.fromHSV(aB[1], aB[2], aB[3])
							au.Transparency = aC or 0
							au:SetHSVFromRGB(aD)
							au:Display()
						end
						function au:SetValueRGB(aB, aC)
							au.Transparency = aC or 0
							au:SetHSVFromRGB(aB)
							au:Display()
						end
						av.InputBegan:Connect(function(aB)
							if
								aB.UserInputType == Enum.UserInputType.MouseButton1 and not Q:MouseIsOverOpenedFrame()
							then
								if ax and ax.Visible then
									au:Hide()
								else
									if ay then
										ay:Hide()
									end
									au:Show()
								end
							elseif
								aB.UserInputType == Enum.UserInputType.MouseButton2 and not Q:MouseIsOverOpenedFrame()
							then
								if not ay then
									aA()
								end
								ay:Show()
								au:Hide()
							end
						end)
						au:Display()
						au.DisplayFrame = av
						P[ar] = au
						return self
					end
					function ap:AddKeyPicker(ar, as)
						local at = self
						local au = self.TextLabel
						local av = self.Container
						assert(as.Default, "AddKeyPicker: Missing default value.")
						local aw = {
							Value = as.Default,
							Toggled = _F,
							Mode = as.Mode or "Toggle",
							Type = "KeyPicker",
							Callback = as.Callback or function(ax) end,
							ChangedCallback = as.ChangedCallback or function(ax) end,
							SyncToggleState = as.SyncToggleState or _F,
						}
						if aw.SyncToggleState then
							as.Modes = { "Toggle" }
							as.Mode = "Toggle"
						end
						if at.ShrinkHitbox then
							at:ShrinkHitbox()
						end
						local function ax(ay)
							local az = #(_ts(ay or ""))
							return _mc(az * 6 + 12, 30, 74)
						end
						local ay = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.OutlineColor,
								BorderSizePixel = 0,
								Size = _un(0, ax(as.Default), 0, 16),
								ZIndex = 9,
								Parent = au,
							}
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = ay })
						Q:AddToRegistry(ay, { BackgroundColor3 = "OutlineColor" })
						local az = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.BackgroundColor,
								BorderSizePixel = 0,
								Position = _uo(1, 1),
								Size = _un(1, -2, 1, -2),
								ZIndex = 10,
								Parent = ay,
							}
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 2), Parent = az })
						Q:AddToRegistry(az, { BackgroundColor3 = "BackgroundColor" })
						local aA = Q:CreateLabel({
							Size = _un(1, 0, 1, 0),
							Font = Q.FontMedium,
							TextSize = 11,
							Text = as.Default,
							TextWrapped = _F,
							TextTruncate = Enum.TextTruncate.AtEnd,
							ZIndex = 11,
							Parent = az,
						})
						local function aB()
							local aC = aA.Text
							ay.Size = _un(0, ax(aC), 0, 16)
							local aD = (aC == "None")
							local aE = aD and "MutedFontColor" or "FontColor"
							aA.TextColor3 = Q[aE]
							if Q.RegistryMap[aA] then
								Q.RegistryMap[aA].Properties.TextColor3 = aE
							end
						end
						aA:GetPropertyChangedSignal("Text"):Connect(aB)
						aB()
						Q:OnHighlight(
							ay,
							ay,
							{ BackgroundColor3 = "AccentColor" },
							{ BackgroundColor3 = "OutlineColor" }
						)
						aw.DisplayLabel = aA
						local aC
						if not as.NoUI then
							aC = Q:CreateLabel(
								{
									TextXAlignment = Enum.TextXAlignment.Left,
									Size = _un(1, 0, 0, 18),
									TextSize = 13,
									Visible = _F,
									ZIndex = 110,
									Parent = Q.KeybindContainer,
								},
								_T
							)
							aC:GetPropertyChangedSignal("TextBounds"):Connect(function()
								if not Q._unloaded and aC.Parent and aC.Visible then
									Q:ResizeKeybindHud()
								end
							end)
						end
						local aD = as.Modes or { "Always", "Toggle", "Hold" }
						local aE = {}
						local aF
						local function aG()
							aF = Q:Create(
								"Frame",
								{
									BorderColor3 = _cn(0, 0, 0),
									Position = _uo(
										au.AbsolutePosition.X + au.AbsoluteSize.X + 4,
										au.AbsolutePosition.Y + 1
									),
									Size = _un(0, 60, 0, 45 + 2),
									Visible = _F,
									ZIndex = 14,
									Parent = M,
								}
							)
							au:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
								if not aF.Visible then
									return
								end
								aF.Position =
									_uo(au.AbsolutePosition.X + au.AbsoluteSize.X + 4, au.AbsolutePosition.Y + 1)
							end)
							local aH = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.BackgroundColor,
									BorderColor3 = Q.OutlineColor,
									BorderMode = Enum.BorderMode.Inset,
									Size = _un(1, 0, 1, 0),
									ZIndex = 15,
									Parent = aF,
								}
							)
							Q:AddToRegistry(aH, { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" })
							Q:Create(
								"UIListLayout",
								{
									FillDirection = Enum.FillDirection.Vertical,
									SortOrder = Enum.SortOrder.LayoutOrder,
									Parent = aH,
								}
							)
							for aI, aJ in next, aD do
								local aK = {}
								local aL = Q:CreateLabel({
									Active = _F,
									Size = _un(1, 0, 0, 15),
									TextSize = 13,
									Text = aJ,
									ZIndex = 16,
									Parent = aH,
								})
								function aK:Select()
									for _, aM in next, aE do
										aM:Deselect()
									end
									aw.Mode = aJ
									aL.TextColor3 = Q.AccentColor
									Q.RegistryMap[aL].Properties.TextColor3 = "AccentColor"
									aF.Visible = _F
								end
								function aK:Deselect()
									aw.Mode = nil
									aL.TextColor3 = Q.FontColor
									Q.RegistryMap[aL].Properties.TextColor3 = "FontColor"
								end
								aL.InputBegan:Connect(function(aM)
									if aM.UserInputType == Enum.UserInputType.MouseButton1 then
										aK:Select()
										Q:AttemptSave()
									end
								end)
								if aJ == aw.Mode then
									aK:Select()
								end
								aE[aJ] = aK
							end
						end
						function aw:Update()
							if as.NoUI or Q._unloaded or not aC.Parent then
								return
							end
							local aH = aw:GetState()
							local aI = _sf("[%s] %s (%s)", aw.Value, as.Text, aw.Mode)
							local aJ = _F
							if aC.Text ~= aI then
								aC.Text = aI
								aJ = _T
							end
							if not aC.Visible then
								aC.Visible = _T
								aJ = _T
							end
							local aK = aH and Q.AccentColor or Q.FontColor
							if aC.TextColor3 ~= aK then
								aC.TextColor3 = aK
							end
							Q.RegistryMap[aC].Properties.TextColor3 = aH and "AccentColor" or "FontColor"
							if aJ then
								Q:ResizeKeybindHud()
							end
						end
						function aw:GetState()
							if aw.Mode == "Always" then
								return _T
							elseif aw.Mode == "Hold" then
								if aw.Value == "None" then
									return _F
								end
								local aH = aw.Value
								if aH == "MB1" or aH == "MB2" then
									return aH == "MB1" and z:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
										or aH == "MB2" and z:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
								else
									return z:IsKeyDown(Enum.KeyCode[aw.Value])
								end
							else
								return aw.Toggled
							end
						end
						function aw:SetValue(aH)
							local aI, aJ = aH[1], aH[2]
							aA.Text = aI
							aw.Value = aI
							if aF then
								aE[aJ]:Select()
							else
								assert(_tfd(aD, aJ), "Unknown keybind mode")
								aw.Mode = aJ
							end
							aw:Update()
						end
						function aw:OnClick(aH)
							aw.Clicked = aH
						end
						function aw:OnChanged(aH)
							aw.Changed = aH
							aH(aw.Value)
						end
						if at.Addons then
							_tin(at.Addons, aw)
						end
						function aw:DoClick()
							if at.Type == "Toggle" and aw.SyncToggleState then
								at:SetValue(not at.Value)
							end
							Q:SafeCallback(aw.Callback, aw.Toggled)
							Q:SafeCallback(aw.Clicked, aw.Toggled)
						end
						local aH = _F
						local aI, aJ = 0, 0
						ay.InputBegan:Connect(function(aK)
							if Q._unloaded or not ay.Parent or not aA.Parent then
								return
							end
							if
								aK.UserInputType == Enum.UserInputType.MouseButton1
								and not aH
								and not Q._unloaded
								and not Q:MouseIsOverOpenedFrame()
							then
								aH = _T
								aI = os.clock() + 0.2
								aJ = aJ + 1
								local aL = aJ
								aA.Text = ""
								local aM = ""
								_tks(function()
									while aH and aJ == aL and not Q._unloaded and ay.Parent and aA.Parent do
										if aM == "..." then
											aM = ""
										end
										aM = aM .. "."
										aA.Text = aM
										_tkw(0.4)
									end
									if aJ == aL then
										aH = _F
									end
								end)
							elseif
								aK.UserInputType == Enum.UserInputType.MouseButton2 and not Q:MouseIsOverOpenedFrame()
							then
								if not aF then
									aG()
								end
								aF.Position =
									_uo(au.AbsolutePosition.X + au.AbsoluteSize.X + 4, au.AbsolutePosition.Y + 1)
								aF.Visible = _T
							end
						end)
						Q:GiveSignal(z.InputBegan:Connect(function(aK)
							if Q._unloaded or not ay.Parent or not aA.Parent then
								return
							end
							if aH then
								if os.clock() < aI then
									return
								end
								local aL
								if aK.UserInputType == Enum.UserInputType.Keyboard then
									aL = aK.KeyCode.Name
								elseif aK.UserInputType == Enum.UserInputType.MouseButton1 then
									aL = "MB1"
								elseif aK.UserInputType == Enum.UserInputType.MouseButton2 then
									aL = "MB2"
								end
								if not aL then
									return
								end
								aH = _F
								aA.Text, aw.Value = aL, aL
								Q:SafeCallback(aw.ChangedCallback, aK.KeyCode or aK.UserInputType)
								Q:SafeCallback(aw.Changed, aK.KeyCode or aK.UserInputType)
								Q:AttemptSave()
								aw:Update()
							else
								if aw.Mode == "Toggle" then
									local aL = aw.Value
									if aL == "MB1" or aL == "MB2" then
										if
											aL == "MB1" and aK.UserInputType == Enum.UserInputType.MouseButton1
											or aL == "MB2" and aK.UserInputType == Enum.UserInputType.MouseButton2
										then
											aw.Toggled = not aw.Toggled
											aw:DoClick()
										end
									elseif aK.UserInputType == Enum.UserInputType.Keyboard then
										if aK.KeyCode.Name == aL then
											aw.Toggled = not aw.Toggled
											aw:DoClick()
										end
									end
								end
								aw:Update()
							end
							if aF and aF.Visible and aK.UserInputType == Enum.UserInputType.MouseButton1 then
								local aL, aM = aF.AbsolutePosition, aF.AbsoluteSize
								if K.X < aL.X or K.X > aL.X + aM.X or K.Y < (aL.Y - 20 - 1) or K.Y > aL.Y + aM.Y then
									aF.Visible = _F
								end
							end
						end))
						if not as.NoUI then
							Q:GiveSignal(z.InputEnded:Connect(function(aK)
								if not aH then
									aw:Update()
								end
							end))
						end
						aw:Update()
						P[ar] = aw
						return self
					end
					ao.__index = ap
					ao.__namecall = function(ar, as, ...)
						return ap[as](...)
					end
				end
				local ap = {}
				do
					local aq = {}
					function aq:AddBlank(ar)
						local as = self
						local at = as.Container
						Q:Create(
							"Frame",
							{ BackgroundTransparency = 1, Size = _un(1, 0, 0, ar), ZIndex = 1, Parent = at }
						)
					end
					function aq:AddLabel(ar, as)
						ar = _ts(ar or "")
						local at = {}
						local au = self
						local av = au.Container
						local aw = as and 12 or 13
						local ax = Q:CreateLabel({
							Size = _un(1, -4, 0, as and 14 or 18),
							TextSize = aw,
							LineHeight = as and 1.15 or 1,
							Text = ar,
							TextWrapped = as or _F,
							TextXAlignment = Enum.TextXAlignment.Left,
							ZIndex = 5,
							Parent = av,
						})
						if as then
							ax.TextColor3 = Q.MutedFontColor
							if Q.RegistryMap[ax] then
								Q.RegistryMap[ax].Properties.TextColor3 = "MutedFontColor"
							end
							local ay = ax.AbsoluteSize.X
							if ay <= 8 then
								ay = 300
							end
							local Y = _sl(2, Q:GetTextBounds(ar, Q.Font, aw, _v2(ay, math.huge)))
							ax.Size = _un(1, -4, 0, math.ceil(Y * 1.15))
						else
							Q:Create(
								"UIListLayout",
								{
									Padding = UDim.new(0, 4),
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									VerticalAlignment = Enum.VerticalAlignment.Center,
									SortOrder = Enum.SortOrder.LayoutOrder,
									Parent = ax,
								}
							)
						end
						at.TextLabel = ax
						at.Container = av
						function at:SetText(ay)
							ay = _ts(ay or "")
							if not as and ax.Text == ay then
								return
							end
							ax.Text = ay
							if as then
								local az = ax.AbsoluteSize.X
								if az <= 8 then
									az = 300
								end
								local Y = _sl(2, Q:GetTextBounds(ay, Q.Font, aw, _v2(az, math.huge)))
								ax.Size = _un(1, -4, 0, math.ceil(Y * 1.15))
							end
							au:Resize()
						end
						if not as then
							_sm(at, ao)
						end
						au:AddBlank(5)
						au:Resize()
						return at
					end
					function aq:AddButton(...)
						local ar = {}
						local function as(at, au, ...)
							local av = _sl(1, ...)
							if type(av) == "table" then
								au.Text = av.Text
								au.Func = av.Func
								au.DoubleClick = av.DoubleClick
								au.Tooltip = av.Tooltip
							else
								au.Text = _sl(1, ...)
								au.Func = _sl(2, ...)
							end
							assert(type(au.Func) == "function", "AddButton: `Func` callback is missing.")
						end
						as("Button", ar, ...)
						local at = self
						local au = at.Container
						local function av(aw)
							local ax = Q:Create(
								"Frame",
								{ BackgroundColor3 = Q.OutlineColor, BorderSizePixel = 0, Size = _un(1, -4, 0, 22), ZIndex = 5 }
							)
							Q:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = ax })
							local ay = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.SurfaceColor,
									BorderSizePixel = 0,
									Position = _uo(1, 1),
									Size = _un(1, -2, 1, -2),
									ZIndex = 6,
									Parent = ax,
								}
							)
							Q:Create("UICorner", { CornerRadius = UDim.new(0, 2), Parent = ay })
							local az = Q:CreateLabel({
								Size = _un(1, -8, 1, 0),
								Position = _uo(4, 0),
								Font = Q.FontMedium,
								TextSize = 12,
								Text = aw.Text,
								ZIndex = 6,
								Parent = ay,
							})
							Q:AddToRegistry(ax, { BackgroundColor3 = "OutlineColor" })
							Q:AddToRegistry(ay, { BackgroundColor3 = "SurfaceColor" })
							Q:OnHighlight(
								ax,
								ax,
								{ BackgroundColor3 = "AccentColor" },
								{ BackgroundColor3 = "OutlineColor" }
							)
							return ax, ay, az
						end
						local function aw(ax)
							local function ay(az, aA, aB)
								local aC = _iw("BindableEvent")
								local aD = az:Once(function(...)
									if type(aB) == "function" and aB(...) then
										aC:Fire(_T)
									else
										aC:Fire(_F)
									end
								end)
								_tkd(aA, function()
									aD:disconnect()
									aC:Fire(_F)
								end)
								return aC.Event:Wait()
							end
							local function az(aA)
								if Q:MouseIsOverOpenedFrame() then
									return _F
								end
								if aA.UserInputType ~= Enum.UserInputType.MouseButton1 then
									return _F
								end
								return _T
							end
							ax.Outer.InputBegan:Connect(function(aA)
								if not az(aA) then
									return
								end
								if ax.Locked then
									return
								end
								if ax.DoubleClick then
									Q:RemoveFromRegistry(ax.Label)
									Q:AddToRegistry(ax.Label, { TextColor3 = "AccentColor" })
									ax.Label.TextColor3 = Q.AccentColor
									ax.Label.Text = "Are you sure?"
									ax.Locked = _T
									local aB = ay(ax.Outer.InputBegan, 0.5, az)
									Q:RemoveFromRegistry(ax.Label)
									Q:AddToRegistry(ax.Label, { TextColor3 = "FontColor" })
									ax.Label.TextColor3 = Q.FontColor
									ax.Label.Text = ax.Text
									task.defer(rawset, ax, "Locked", _F)
									if aB then
										Q:SafeCallback(ax.Func)
									end
									return
								end
								Q:SafeCallback(ax.Func)
							end)
						end
						ar.Outer, ar.Inner, ar.Label = av(ar)
						Q:Create(ar.Outer, { Parent = au })
						aw(ar)
						function ar:AddTooltip(ax)
							if type(ax) == "string" then
								Q:AddToolTip(ax, self.Outer)
							end
							return self
						end
						function ar:AddButton(...)
							local ax = {}
							as("SubButton", ax, ...)
							self.Outer.Size = _un(0.5, -2, 0, 20)
							ax.Outer, ax.Inner, ax.Label = av(ax)
							ax.Outer.Position = _un(1, 3, 0, 0)
							ax.Outer.Size = _uo(self.Outer.AbsoluteSize.X - 2, self.Outer.AbsoluteSize.Y)
							ax.Outer.Parent = self.Outer
							function ax:AddTooltip(ay)
								if type(ay) == "string" then
									Q:AddToolTip(ay, self.Outer)
								end
								return ax
							end
							if type(ax.Tooltip) == "string" then
								ax:AddTooltip(ax.Tooltip)
							end
							aw(ax)
							return ax
						end
						if type(ar.Tooltip) == "string" then
							ar:AddTooltip(ar.Tooltip)
						end
						at:AddBlank(5)
						at:Resize()
						return ar
					end
					function aq:AddDivider()
						local ar = self
						local as = self.Container
						ar:AddBlank(4)
						local at = Q:Create(
							"Frame",
							{ BackgroundColor3 = Q.OutlineColor, BorderSizePixel = 0, Size = _un(1, -4, 0, 1), ZIndex = 5, Parent = as }
						)
						Q:AddToRegistry(at, { BackgroundColor3 = "OutlineColor" })
						ar:AddBlank(6)
						ar:Resize()
					end
					function aq:AddInput(ar, as)
						assert(as.Text, "AddInput: Missing `Text` string.")
						local at = {
							Value = as.Default or "",
							Numeric = as.Numeric or _F,
							Finished = as.Finished or _F,
							Type = "Input",
							Callback = as.Callback or function(au) end,
						}
						local au = self
						local av = au.Container
						local aw = Q:CreateLabel({
							Size = _un(1, -4, 0, 14),
							TextSize = 12,
							Text = as.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							ZIndex = 5,
							Parent = av,
						})
						au:AddBlank(2)
						local ax = Q:Create(
							"Frame",
							{ BackgroundColor3 = Q.OutlineColor, BorderSizePixel = 0, Size = _un(1, -4, 0, 22), ZIndex = 5, Parent = av }
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = ax })
						Q:AddToRegistry(ax, { BackgroundColor3 = "OutlineColor" })
						local ay = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.BackgroundColor,
								BorderSizePixel = 0,
								Position = _uo(1, 1),
								Size = _un(1, -2, 1, -2),
								ZIndex = 6,
								Parent = ax,
							}
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 2), Parent = ay })
						Q:AddToRegistry(ay, { BackgroundColor3 = "BackgroundColor" })
						Q:OnHighlight(
							ax,
							ax,
							{ BackgroundColor3 = "AccentColor" },
							{ BackgroundColor3 = "OutlineColor" }
						)
						if type(as.Tooltip) == "string" then
							Q:AddToolTip(as.Tooltip, ax)
						end
						local az = Q:Create(
							"Frame",
							{
								BackgroundTransparency = 1,
								ClipsDescendants = _T,
								Position = _un(0, 6, 0, 0),
								Size = _un(1, -12, 1, 0),
								ZIndex = 7,
								Parent = ay,
							}
						)
						local av = Q:Create(
							"TextBox",
							{
								BackgroundTransparency = 1,
								Position = _uo(0, 0),
								Size = _us(5, 1),
								Font = Q.Font,
								PlaceholderColor3 = _cr(115, 121, 134),
								PlaceholderText = as.Placeholder or "",
								Text = as.Default or "",
								TextColor3 = Q.FontColor,
								TextSize = 12,
								TextStrokeTransparency = 0.72,
								TextXAlignment = Enum.TextXAlignment.Left,
								ZIndex = 7,
								Parent = az,
							}
						)
						Q:ApplyTextStroke(av)
						function at:SetValue(aA)
							aA = _ts(aA or "")
							if as.MaxLength and #aA > as.MaxLength then
								aA = aA:sub(1, as.MaxLength)
							end
							if at.Numeric then
								if (not _tn(aA)) and aA:len() > 0 then
									aA = at.Value
								end
							end
							at.Value = aA
							av.Text = aA
							Q:SafeCallback(at.Callback, at.Value)
							Q:SafeCallback(at.Changed, at.Value)
						end
						if at.Finished then
							av.FocusLost:Connect(function(aA)
								if not aA then
									return
								end
								at:SetValue(av.Text)
								Q:AttemptSave()
							end)
						else
							av:GetPropertyChangedSignal("Text"):Connect(function()
								at:SetValue(av.Text)
								Q:AttemptSave()
							end)
						end
						local function aA()
							local aB = 2
							local aC = az.AbsoluteSize.X
							if not av:IsFocused() or av.TextBounds.X <= aC - 2 * aB then
								av.Position = _un(0, aB, 0, 0)
							else
								local aD = av.CursorPosition
								if aD ~= -1 then
									local aE = _ssb(av.Text, 1, aD - 1)
									local aF = A:GetTextSize(aE, av.TextSize, av.Font, _v2(math.huge, math.huge)).X
									local aG = av.Position.X.Offset + aF
									if aG < aB then
										av.Position = _uo(aB - aF, 0)
									elseif aG > aC - aB - 1 then
										av.Position = _uo(aC - aF - aB - 1, 0)
									end
								end
							end
						end
						_tks(aA)
						av:GetPropertyChangedSignal("Text"):Connect(aA)
						av:GetPropertyChangedSignal("CursorPosition"):Connect(aA)
						av.FocusLost:Connect(aA)
						av.Focused:Connect(aA)
						Q:AddToRegistry(av, { TextColor3 = "FontColor" })
						function at:OnChanged(aB)
							at.Changed = aB
							aB(at.Value)
						end
						au:AddBlank(5)
						au:Resize()
						P[ar] = at
						return at
					end
					function aq:AddToggle(ar, as)
						assert(as.Text, "AddInput: Missing `Text` string.")
						local at = {
							Value = as.Default or _F,
							Type = "Toggle",
							Callback = as.Callback or function(au) end,
							Addons = {},
							Risky = as.Risky,
						}
						local au = self
						local av = au.Container
						local aw = Q:Create(
							"Frame",
							{ BackgroundTransparency = 1, Size = _un(1, -4, 0, 18), ZIndex = 5, Parent = av }
						)
						local ax = Q:Create(
							"Frame",
							{
								AnchorPoint = _v2(0, 0.5),
								Position = _un(0, 0, 0.5, 0),
								BackgroundColor3 = Q.OutlineColor,
								BorderSizePixel = 0,
								Size = _un(0, 14, 0, 14),
								ZIndex = 5,
								Parent = aw,
							}
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = ax })
						Q:AddToRegistry(ax, { BackgroundColor3 = "OutlineColor" })
						local ay = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.BackgroundColor,
								BorderSizePixel = 0,
								Position = _uo(1, 1),
								Size = _un(1, -2, 1, -2),
								ZIndex = 6,
								Parent = ax,
							}
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 2), Parent = ay })
						Q:AddToRegistry(ay, { BackgroundColor3 = "BackgroundColor" })
						local az = Q:CreateLabel({
							Size = _un(1, -22, 1, 0),
							Position = _un(0, 22, 0, 0),
							TextSize = 13,
							Text = as.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							ZIndex = 6,
							Parent = aw,
						})
						Q:Create(
							"UIListLayout",
							{
								Padding = UDim.new(0, 4),
								FillDirection = Enum.FillDirection.Horizontal,
								HorizontalAlignment = Enum.HorizontalAlignment.Right,
								VerticalAlignment = Enum.VerticalAlignment.Center,
								SortOrder = Enum.SortOrder.LayoutOrder,
								Parent = az,
							}
						)
						local aA = Q:Create(
							"Frame",
							{ BackgroundTransparency = 1, Size = _un(1, 0, 1, 0), ZIndex = 8, Parent = aw }
						)
						function at:ShrinkHitbox()
							aA.Size = _un(1, -78, 1, 0)
						end
						local aB = _F
						aA.MouseEnter:Connect(function()
							aB = _T
							at:Display()
						end)
						aA.MouseLeave:Connect(function()
							aB = _F
							at:Display()
						end)
						function at:UpdateColors()
							at:Display()
						end
						if type(as.Tooltip) == "string" then
							Q:AddToolTip(as.Tooltip, aA)
						end
						function at:Display()
							local aC = (at.Value or aB) and "AccentColor" or "OutlineColor"
							local aD = at.Value and "AccentColor" or "BackgroundColor"
							ax.BackgroundColor3 = Q[aC]
							ay.BackgroundColor3 = Q[aD]
							if Q.RegistryMap[ax] then
								Q.RegistryMap[ax].Properties.BackgroundColor3 = aC
							end
							if Q.RegistryMap[ay] then
								Q.RegistryMap[ay].Properties.BackgroundColor3 = aD
							end
						end
						function at:OnChanged(aC)
							at.Changed = aC
							aC(at.Value)
						end
						function at:SetValue(aC)
							aC = not not aC
							at.Value = aC
							at:Display()
							for _, aD in next, at.Addons do
								if aD.Type == "KeyPicker" and aD.SyncToggleState then
									aD.Toggled = aC
									aD:Update()
								end
							end
							Q:SafeCallback(at.Callback, at.Value)
							Q:SafeCallback(at.Changed, at.Value)
							Q:UpdateDependencyBoxes()
						end
						aA.InputBegan:Connect(function(aC)
							if
								aC.UserInputType == Enum.UserInputType.MouseButton1 and not Q:MouseIsOverOpenedFrame()
							then
								at:SetValue(not at.Value)
								Q:AttemptSave()
							end
						end)
						if at.Risky then
							Q:RemoveFromRegistry(az)
							az.TextColor3 = Q.RiskColor
							Q:AddToRegistry(az, { TextColor3 = "RiskColor" })
						end
						at:Display()
						au:AddBlank(as.BlankSize or 5)
						au:Resize()
						at.TextLabel = az
						at.Container = av
						_sm(at, ao)
						O[ar] = at
						Q:UpdateDependencyBoxes()
						return at
					end
					function aq:AddSlider(ar, as)
						assert(as.Default, "AddSlider: Missing default value.")
						assert(as.Text, "AddSlider: Missing slider text.")
						assert(as.Min, "AddSlider: Missing minimum value.")
						assert(as.Max, "AddSlider: Missing maximum value.")
						assert(as.Rounding, "AddSlider: Missing rounding value.")
						local at = {
							Value = as.Default,
							Min = as.Min,
							Max = as.Max,
							Rounding = as.Rounding,
							MaxSize = 232,
							Type = "Slider",
							Callback = as.Callback or function(au) end,
						}
						local au = self
						local av = au.Container
						local aw
						if not as.Compact then
							local ax = Q:Create(
								"Frame",
								{ BackgroundTransparency = 1, Size = _un(1, -4, 0, 15), ZIndex = 5, Parent = av }
							)
							Q:CreateLabel({
								Size = _un(1, -76, 1, 0),
								TextSize = 12,
								Text = as.Text,
								TextTruncate = Enum.TextTruncate.AtEnd,
								TextXAlignment = Enum.TextXAlignment.Left,
								ZIndex = 5,
								Parent = ax,
							})
							aw = Q:CreateLabel({
								Position = _un(1, -74, 0, 0),
								Size = _un(0, 74, 1, 0),
								Font = Q.FontMedium,
								TextSize = 11,
								Text = "",
								TextXAlignment = Enum.TextXAlignment.Right,
								ZIndex = 6,
								Parent = ax,
							})
							aw.TextColor3 = Q.MutedFontColor
							if Q.RegistryMap[aw] then
								Q.RegistryMap[aw].Properties.TextColor3 = "MutedFontColor"
							end
							au:AddBlank(3)
						end
						local ax = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.OutlineColor,
								BorderSizePixel = 0,
								Size = _un(1, -4, 0, as.Compact and 14 or 8),
								ZIndex = 5,
								Parent = av,
							}
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = ax })
						Q:AddToRegistry(ax, { BackgroundColor3 = "OutlineColor" })
						local ay = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.BackgroundColor,
								BorderSizePixel = 0,
								Position = _uo(1, 1),
								Size = _un(1, -2, 1, -2),
								ClipsDescendants = _T,
								ZIndex = 6,
								Parent = ax,
							}
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 2), Parent = ay })
						Q:AddToRegistry(ay, { BackgroundColor3 = "BackgroundColor" })
						local az = Q:Create(
							"Frame",
							{ BackgroundColor3 = Q.AccentColor, BorderSizePixel = 0, Size = _un(0, 0, 1, 0), ZIndex = 7, Parent = ay }
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 2), Parent = az })
						Q:AddToRegistry(az, { BackgroundColor3 = "AccentColor" })
						local aA = Q:Create(
							"Frame",
							{
								AnchorPoint = _v2(1, 0),
								BackgroundColor3 = Q.FontColor,
								BackgroundTransparency = 0.25,
								BorderSizePixel = 0,
								Position = _un(1, 0, 0, 0),
								Size = _un(0, 2, 1, 0),
								ZIndex = 8,
								Parent = az,
							}
						)
						Q:AddToRegistry(aA, { BackgroundColor3 = "FontColor" })
						if as.Compact then
							aw =
								Q:CreateLabel({ Size = _un(1, 0, 1, 0), TextSize = 11, Text = "", ZIndex = 9, Parent = ay })
						end
						Q:OnHighlight(
							ax,
							ax,
							{ BackgroundColor3 = "AccentColor" },
							{ BackgroundColor3 = "OutlineColor" }
						)
						if type(as.Tooltip) == "string" then
							Q:AddToolTip(as.Tooltip, ax)
						end
						function at:UpdateColors()
							az.BackgroundColor3 = Q.AccentColor
						end
						local function aB()
							local W = ay.AbsoluteSize.X
							if W > 0 then
								at.MaxSize = W
							end
						end
						function at:Display()
							aB()
							local aC = as.Suffix or ""
							if as.Compact then
								aw.Text = as.Text .. ": " .. at.Value .. aC
							else
								aw.Text = _ts(at.Value) .. aC
							end
							local X = _mn(math.ceil(Q:MapValue(at.Value, at.Min, at.Max, 0, at.MaxSize)), at.MaxSize)
							if at.Value >= at.Max then
								X = at.MaxSize
							end
							az.Size = _un(0, _mx(0, X), 1, 0)
							aA.Visible = X > 2 and X < at.MaxSize
						end
						function at:OnChanged(aC)
							at.Changed = aC
							aC(at.Value)
						end
						local function aC(aD)
							if at.Rounding == 0 then
								return _mf(aD)
							end
							return _tn(_sf("%." .. at.Rounding .. "f", aD))
						end
						function at:GetValueFromXOffset(X)
							return aC(Q:MapValue(X, 0, at.MaxSize, at.Min, at.Max))
						end
						function at:SetValue(aD)
							local aE = _tn(aD)
							if not aE then
								return
							end
							aE = _mc(aE, at.Min, at.Max)
							at.Value = aE
							at:Display()
							Q:SafeCallback(at.Callback, at.Value)
							Q:SafeCallback(at.Changed, at.Value)
						end
						ay:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
							at:Display()
						end)
						ay.InputBegan:Connect(function(aD)
							if
								aD.UserInputType == Enum.UserInputType.MouseButton1 and not Q:MouseIsOverOpenedFrame()
							then
								aB()
								local aE = K.X
								local aF = az.Size.X.Offset
								local aG = aE - (az.AbsolutePosition.X + aF)
								while z:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
									local aH = K.X
									local nX = _mc(aF + (aH - aE) + aG, 0, at.MaxSize)
									local aI = at:GetValueFromXOffset(nX)
									local aJ = at.Value
									at.Value = aI
									at:Display()
									if aI ~= aJ then
										Q:SafeCallback(at.Callback, at.Value)
										Q:SafeCallback(at.Changed, at.Value)
									end
									F:Wait()
								end
								Q:AttemptSave()
							end
						end)
						at:Display()
						au:AddBlank(as.BlankSize or 6)
						au:Resize()
						P[ar] = at
						return at
					end
					function aq:AddDropdown(ar, as)
						if as.SpecialType == "Player" then
							as.Values = R()
							as.AllowNull = _T
						elseif as.SpecialType == "Team" then
							as.Values = U()
							as.AllowNull = _T
						end
						assert(as.Values, "AddDropdown: Missing dropdown value list.")
						assert(
							as.AllowNull or as.Default,
							"AddDropdown: Missing default value. Pass `AllowNull` as true if this was intentional."
						)
						if not as.Text then
							as.Compact = _T
						end
						local at = {
							Values = as.Values,
							Value = as.Multi and {},
							Multi = as.Multi,
							Type = "Dropdown",
							SpecialType = as.SpecialType,
							Callback = as.Callback or function(au) end,
						}
						local au = self
						local av = au.Container
						if not as.Compact then
							Q:CreateLabel({
								Size = _un(1, -4, 0, 14),
								TextSize = 12,
								Text = as.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								ZIndex = 5,
								Parent = av,
							})
							au:AddBlank(2)
						end
						local aw = Q:Create(
							"Frame",
							{ BackgroundColor3 = Q.OutlineColor, BorderSizePixel = 0, Size = _un(1, -4, 0, 22), ZIndex = 5, Parent = av }
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = aw })
						Q:AddToRegistry(aw, { BackgroundColor3 = "OutlineColor" })
						local ax = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.BackgroundColor,
								BorderSizePixel = 0,
								Position = _uo(1, 1),
								Size = _un(1, -2, 1, -2),
								ZIndex = 6,
								Parent = aw,
							}
						)
						Q:Create("UICorner", { CornerRadius = UDim.new(0, 2), Parent = ax })
						Q:AddToRegistry(ax, { BackgroundColor3 = "BackgroundColor" })
						local ay = Q:Create(
							"ImageLabel",
							{
								AnchorPoint = _v2(0, 0.5),
								BackgroundTransparency = 1,
								Position = _un(1, -17, 0.5, 0),
								Size = _un(0, 11, 0, 11),
								Image = "http://www.roblox.com/asset/?id=6282522798",
								ImageColor3 = Q.MutedFontColor,
								ZIndex = 8,
								Parent = ax,
							}
						)
						Q:AddToRegistry(ay, { ImageColor3 = "MutedFontColor" })
						local az = Q:CreateLabel({
							Position = _un(0, 7, 0, 0),
							Size = _un(1, -24, 1, 0),
							TextSize = 12,
							Text = "--",
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							TextWrapped = _F,
							ZIndex = 7,
							Parent = ax,
						})
						Q:OnHighlight(
							aw,
							aw,
							{ BackgroundColor3 = "AccentColor" },
							{ BackgroundColor3 = "OutlineColor" }
						)
						if type(as.Tooltip) == "string" then
							Q:AddToolTip(as.Tooltip, aw)
						end
						local aA = 8
						local aB, aC
						local function aD()
							aB.Position = _uo(aw.AbsolutePosition.X, aw.AbsolutePosition.Y + aw.Size.Y.Offset + 1)
						end
						local function aE(aF)
							aB.Size = _uo(aw.AbsoluteSize.X, aF)
						end
						local function aF()
							if aB then
								return
							end
							aB = Q:Create(
								"Frame",
								{ BackgroundColor3 = _cn(0, 0, 0), BorderColor3 = _cn(0, 0, 0), ZIndex = 20, Visible = _F, Parent = M }
							)
							local aG = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.MainColor,
									BorderColor3 = Q.OutlineColor,
									BorderMode = Enum.BorderMode.Inset,
									BorderSizePixel = 0,
									Size = _un(1, 0, 1, 0),
									ZIndex = 21,
									Parent = aB,
								}
							)
							Q:AddToRegistry(aG, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" })
							aC = Q:Create(
								"ScrollingFrame",
								{
									BackgroundTransparency = 1,
									BorderSizePixel = 0,
									CanvasSize = _un(0, 0, 0, 0),
									Size = _un(1, 0, 1, 0),
									ZIndex = 21,
									Parent = aG,
									TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
									BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
									ScrollBarThickness = 3,
									ScrollBarImageColor3 = Q.AccentColor,
								}
							)
							Q:AddToRegistry(aC, { ScrollBarImageColor3 = "AccentColor" })
							Q:Create(
								"UIListLayout",
								{
									Padding = UDim.new(0, 0),
									FillDirection = Enum.FillDirection.Vertical,
									SortOrder = Enum.SortOrder.LayoutOrder,
									Parent = aC,
								}
							)
							aw:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
								if aB.Parent and aB.Visible then
									aD()
								end
							end)
							aw:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
								if aB.Parent and aB.Visible then
									aE(aB.Size.Y.Offset)
								end
							end)
							Q:GiveSignal(z.InputBegan:Connect(function(aH)
								if Q._unloaded or not aB.Parent or not aB.Visible then
									return
								end
								if aH.UserInputType == Enum.UserInputType.MouseButton1 then
									local aI, aJ = aB.AbsolutePosition, aB.AbsoluteSize
									if
										K.X < aI.X
										or K.X > aI.X + aJ.X
										or K.Y < (aI.Y - 20 - 1)
										or K.Y > aI.Y + aJ.Y
									then
										at:CloseDropdown()
									end
								end
							end))
						end
						function at:Display()
							local aG = at.Values
							local aH = ""
							if as.Multi then
								for aI, aJ in next, aG do
									if at.Value[aJ] then
										aH = aH .. aJ .. ", "
									end
								end
								aH = aH:sub(1, #aH - 2)
							else
								aH = at.Value or ""
							end
							az.Text = (aH == "" and "--" or aH)
						end
						function at:GetActiveValues()
							if as.Multi then
								local T = {}
								for aG, aH in next, at.Value do
									_tin(T, aG)
								end
								return T
							else
								return at.Value and 1 or 0
							end
						end
						local aG, aH = {}, _T
						function at:BuildDropdownList()
							if Q._unloaded or not aw.Parent then
								return
							end
							aF()
							if not aB.Parent then
								return
							end
							local aI = at.Values
							aG = {}
							for _, aJ in next, aC:GetChildren() do
								if not aJ:IsA("UIListLayout") then
									aJ:Destroy()
								end
							end
							local aJ = 0
							for aK, aL in next, aI do
								local aM = {}
								aJ = aJ + 1
								local aN = Q:Create(
									"Frame",
									{
										BackgroundColor3 = Q.MainColor,
										BorderColor3 = Q.OutlineColor,
										BorderMode = Enum.BorderMode.Middle,
										Size = _un(1, -1, 0, 20),
										ZIndex = 23,
										Active = _T,
										Parent = aC,
									}
								)
								Q:AddToRegistry(aN, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" })
								local aO = Q:CreateLabel({
									Active = _F,
									Size = _un(1, -6, 1, 0),
									Position = _un(0, 6, 0, 0),
									TextSize = 14,
									Text = aL,
									TextXAlignment = Enum.TextXAlignment.Left,
									ZIndex = 25,
									Parent = aN,
								})
								Q:OnHighlight(
									aN,
									aN,
									{ BorderColor3 = "AccentColor", ZIndex = 24 },
									{ BorderColor3 = "OutlineColor", ZIndex = 23 }
								)
								local aP
								if as.Multi then
									aP = at.Value[aL]
								else
									aP = at.Value == aL
								end
								function aM:UpdateButton()
									if as.Multi then
										aP = at.Value[aL]
									else
										aP = at.Value == aL
									end
									aO.TextColor3 = aP and Q.AccentColor or Q.FontColor
									Q.RegistryMap[aO].Properties.TextColor3 = aP and "AccentColor" or "FontColor"
								end
								aO.InputBegan:Connect(function(aQ)
									if aQ.UserInputType == Enum.UserInputType.MouseButton1 then
										local aR = not aP
										if at:GetActiveValues() == 1 and not aR and not as.AllowNull then
										else
											if as.Multi then
												aP = aR
												if aP then
													at.Value[aL] = _T
												else
													at.Value[aL] = nil
												end
											else
												aP = aR
												if aP then
													at.Value = aL
												else
													at.Value = nil
												end
												for _, aS in next, aG do
													aS:UpdateButton()
												end
											end
											aM:UpdateButton()
											at:Display()
											Q:SafeCallback(at.Callback, at.Value)
											Q:SafeCallback(at.Changed, at.Value)
											Q:AttemptSave()
										end
									end
								end)
								aM:UpdateButton()
								aG[aN] = aM
							end
							aC.CanvasSize = _uo(0, (aJ * 20) + 1)
							local Y = _mc(aJ * 20, 0, aA * 20) + 1
							aE(Y)
							at:Display()
							aH = _F
						end
						function at:SetValues(aI)
							if aI then
								at.Values = aI
							end
							aH = _T
							if aB and aB.Visible then
								at:BuildDropdownList()
							else
								at:Display()
							end
						end
						function at:OpenDropdown()
							if Q._unloaded or not aw.Parent then
								return
							end
							aF()
							if not aB.Parent then
								return
							end
							if aH then
								at:BuildDropdownList()
							else
								for _, aI in _pr(aG) do
									aI:UpdateButton()
								end
								aE(aB.Size.Y.Offset)
							end
							aD()
							aB.Visible = _T
							Q.OpenedFrames[aB] = _T
							ay.Rotation = 180
						end
						function at:CloseDropdown()
							if not aB then
								return
							end
							aB.Visible = _F
							Q.OpenedFrames[aB] = nil
							ay.Rotation = 0
						end
						function at:OnChanged(aI)
							at.Changed = aI
							aI(at.Value)
						end
						function at:SetValue(aI)
							if at.Multi then
								local aJ = {}
								for aK, aL in next, aI do
									if _tfd(at.Values, aK) then
										aJ[aK] = _T
									end
								end
								at.Value = aJ
							else
								if not aI then
									at.Value = nil
								elseif _tfd(at.Values, aI) then
									at.Value = aI
								end
							end
							if aB and aB.Visible then
								if aH then
									at:BuildDropdownList()
								else
									for _, aJ in _pr(aG) do
										aJ:UpdateButton()
									end
								end
							end
							at:Display()
							Q:SafeCallback(at.Callback, at.Value)
							Q:SafeCallback(at.Changed, at.Value)
						end
						aw.InputBegan:Connect(function(aI)
							if
								aI.UserInputType == Enum.UserInputType.MouseButton1 and not Q:MouseIsOverOpenedFrame()
							then
								if aB and aB.Visible then
									at:CloseDropdown()
								else
									at:OpenDropdown()
								end
							end
						end)
						local aI = {}
						if type(as.Default) == "string" then
							local aJ = _tfd(at.Values, as.Default)
							if aJ then
								_tin(aI, aJ)
							end
						elseif type(as.Default) == "table" then
							for _, aJ in next, as.Default do
								local aK = _tfd(at.Values, aJ)
								if aK then
									_tin(aI, aK)
								end
							end
						elseif type(as.Default) == "number" and at.Values[as.Default] ~= nil then
							_tin(aI, as.Default)
						end
						if next(aI) then
							for i = 1, #aI do
								local aJ = aI[i]
								if as.Multi then
									at.Value[at.Values[aJ]] = _T
								else
									at.Value = at.Values[aJ]
								end
								if not as.Multi then
									break
								end
							end
						end
						at:Display()
						au:AddBlank(as.BlankSize or 5)
						au:Resize()
						P[ar] = at
						return at
					end
					function aq:AddDependencyBox()
						local ar = { Dependencies = {} }
						local as = self
						local at = as.Container
						local au = Q:Create(
							"Frame",
							{ BackgroundTransparency = 1, Size = _un(1, 0, 0, 0), Visible = _F, Parent = at }
						)
						local av = Q:Create(
							"Frame",
							{ BackgroundTransparency = 1, Size = _un(1, 0, 1, 0), Visible = _T, Parent = au }
						)
						local aw = Q:Create(
							"UIListLayout",
							{ FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Parent = av }
						)
						function ar:Resize()
							au.Size = _un(1, 0, 0, aw.AbsoluteContentSize.Y)
							as:Resize()
						end
						aw:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
							ar:Resize()
						end)
						au:GetPropertyChangedSignal("Visible"):Connect(function()
							ar:Resize()
						end)
						function ar:Update()
							for _, ax in next, ar.Dependencies do
								local ay = ax[1]
								local az = ax[2]
								if ay.Type == "Toggle" and ay.Value ~= az then
									au.Visible = _F
									ar:Resize()
									return
								end
							end
							au.Visible = _T
							ar:Resize()
						end
						function ar:SetupDependencies(ax)
							for _, ay in next, ax do
								assert(type(ay) == "table", "SetupDependencies: Dependency is not of type `table`.")
								assert(ay[1], "SetupDependencies: Dependency is missing element argument.")
								assert(ay[2] ~= nil, "SetupDependencies: Dependency is missing value argument.")
							end
							ar.Dependencies = ax
							ar:Update()
						end
						ar.Container = av
						_sm(ar, ap)
						_tin(Q.DependencyBoxes, ar)
						return ar
					end
					ap.__index = aq
					ap.__namecall = function(ar, as, ...)
						return aq[as](...)
					end
				end
				do
					Q.NotificationArea = Q:Create(
						"Frame",
						{ BackgroundTransparency = 1, Position = _un(0, 0, 0, 40), Size = _un(0, 300, 0, 200), ZIndex = 100, Parent = M }
					)
					Q:Create(
						"UIListLayout",
						{
							Padding = UDim.new(0, 4),
							FillDirection = Enum.FillDirection.Vertical,
							SortOrder = Enum.SortOrder.LayoutOrder,
							Parent = Q.NotificationArea,
						}
					)
					local aq = Q:Create(
						"Frame",
						{
							BorderColor3 = _cn(0, 0, 0),
							Position = _un(0, 100, 0, -25),
							Size = _un(0, 213, 0, 20),
							ZIndex = 200,
							Visible = _F,
							Parent = M,
						}
					)
					local ar = Q:Create(
						"Frame",
						{
							BackgroundColor3 = Q.MainColor,
							BorderColor3 = Q.AccentColor,
							BorderMode = Enum.BorderMode.Inset,
							Size = _un(1, 0, 1, 0),
							ZIndex = 201,
							Parent = aq,
						}
					)
					Q:AddToRegistry(ar, { BorderColor3 = "AccentColor" })
					local as = Q:Create(
						"Frame",
						{
							BackgroundColor3 = _cn(1, 1, 1),
							BorderSizePixel = 0,
							Position = _un(0, 1, 0, 1),
							Size = _un(1, -2, 1, -2),
							ZIndex = 202,
							Parent = ar,
						}
					)
					local at = Q:Create(
						"UIGradient",
						{
							Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0, Q:GetDarkerColor(Q.MainColor)),
								ColorSequenceKeypoint.new(1, Q.MainColor),
							}),
							Rotation = -90,
							Parent = as,
						}
					)
					Q:AddToRegistry(at, {
						Color = function()
							return ColorSequence.new({
								ColorSequenceKeypoint.new(0, Q:GetDarkerColor(Q.MainColor)),
								ColorSequenceKeypoint.new(1, Q.MainColor),
							})
						end,
					})
					local au = Q:CreateLabel({
						Position = _un(0, 5, 0, 0),
						Size = _un(1, -4, 1, 0),
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 203,
						Parent = as,
					})
					Q.Watermark = aq
					Q.WatermarkText = au
					Q:MakeDraggable(Q.Watermark)
					local av = Q:Create(
						"Frame",
						{
							AnchorPoint = _v2(0, 0.5),
							BorderColor3 = _cn(0, 0, 0),
							Position = _un(0, 10, 0.5, 0),
							Size = _un(0, 210, 0, 20),
							Visible = _F,
							ZIndex = 100,
							Parent = M,
						}
					)
					local aw = Q:Create(
						"Frame",
						{
							BackgroundColor3 = Q.MainColor,
							BorderColor3 = Q.OutlineColor,
							BorderMode = Enum.BorderMode.Inset,
							Size = _un(1, 0, 1, 0),
							ZIndex = 101,
							Parent = av,
						}
					)
					Q:AddToRegistry(aw, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" }, _T)
					local ax = Q:Create(
						"Frame",
						{ BackgroundColor3 = Q.AccentColor, BorderSizePixel = 0, Size = _un(1, 0, 0, 2), ZIndex = 102, Parent = aw }
					)
					Q:AddToRegistry(ax, { BackgroundColor3 = "AccentColor" }, _T)
					local ay = Q:CreateLabel({
						Size = _un(1, 0, 0, 20),
						Position = _uo(5, 2),
						TextXAlignment = Enum.TextXAlignment.Left,
						Text = "Keybinds",
						ZIndex = 104,
						Parent = aw,
					})
					local az = Q:Create(
						"Frame",
						{ BackgroundTransparency = 1, Size = _un(1, 0, 1, -20), Position = _un(0, 0, 0, 20), ZIndex = 1, Parent = aw }
					)
					Q:Create(
						"UIListLayout",
						{ FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Parent = az }
					)
					Q:Create("UIPadding", { PaddingLeft = UDim.new(0, 5), Parent = az })
					Q.KeybindFrame = av
					Q.KeybindContainer = az
					Q:MakeDraggable(av)
				end
				function Q:SetWatermarkVisibility(aq)
					Q.Watermark.Visible = aq
				end
				function Q:SetWatermark(aq)
					local X, Y = Q:GetTextBounds(aq, Q.Font, 14)
					Q.Watermark.Size = _un(0, X + 15, 0, (Y * 1.5) + 3)
					Q:SetWatermarkVisibility(_T)
					Q.WatermarkText.Text = aq
				end
				local aq, ar = {}, {}
				local function as(at)
					if at.Removed then
						return
					end
					at.Removed = _T
					al[at.Frame] = nil
					if at.Timer then
						_pc(task.cancel, at.Timer)
						at.Timer = nil
					end
					if ar[at.Text] == at then
						ar[at.Text] = nil
					end
					local au = _tfd(aq, at)
					if au then
						_trm(aq, au)
					end
					at.Frame:Destroy()
				end
				function Q:ClearNotifications()
					for at = #aq, 1, -1 do
						as(aq[at])
					end
				end
				function Q:Notify(at, au)
					if Q._unloaded or l.MenuNotifications == _F then
						return
					end
					at = _ts(at)
					local av = ar[at]
					if av and not av.Removed and av.Frame.Parent then
						av.Count = av.Count + 1
						Q:QueueLayout(av.Frame, av.Update)
						return
					end
					if av then
						as(av)
					end
					local aw = _mf(G.InterfaceTools.number(l.NoticeLimit, 8, 1, 8))
					while #aq >= aw do
						as(aq[1])
					end
					local ax, ay = Q:GetTextBounds(at, Q.Font, 14)
					ay = ay + 7
					local az = Q:Create(
						"Frame",
						{
							BorderColor3 = _cn(0, 0, 0),
							Position = _un(0, 100, 0, 10),
							Size = _un(0, 0, 0, ay),
							ClipsDescendants = _T,
							ZIndex = 100,
							Parent = Q.NotificationArea,
						}
					)
					local aA = Q:Create(
						"Frame",
						{
							BackgroundColor3 = Q.MainColor,
							BorderColor3 = Q.OutlineColor,
							BorderMode = Enum.BorderMode.Inset,
							Size = _un(1, 0, 1, 0),
							ZIndex = 101,
							Parent = az,
						}
					)
					Q:AddToRegistry(aA, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" }, _T)
					local aB = Q:Create(
						"Frame",
						{
							BackgroundColor3 = _cn(1, 1, 1),
							BorderSizePixel = 0,
							Position = _un(0, 1, 0, 1),
							Size = _un(1, -2, 1, -2),
							ZIndex = 102,
							Parent = aA,
						}
					)
					local aC = Q:Create(
						"UIGradient",
						{
							Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0, Q:GetDarkerColor(Q.MainColor)),
								ColorSequenceKeypoint.new(1, Q.MainColor),
							}),
							Rotation = -90,
							Parent = aB,
						}
					)
					Q:AddToRegistry(aC, {
						Color = function()
							return ColorSequence.new({
								ColorSequenceKeypoint.new(0, Q:GetDarkerColor(Q.MainColor)),
								ColorSequenceKeypoint.new(1, Q.MainColor),
							})
						end,
					})
					local aD = Q:CreateLabel({
						Position = _un(0, 4, 0, 0),
						Size = _un(1, -4, 1, 0),
						Text = at,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextSize = 14,
						ZIndex = 103,
						Parent = aB,
					})
					local aE = Q:Create(
						"Frame",
						{
							BackgroundColor3 = Q.AccentColor,
							BorderSizePixel = 0,
							Position = _un(0, -1, 0, -1),
							Size = _un(0, 3, 1, 2),
							ZIndex = 104,
							Parent = az,
						}
					)
					Q:AddToRegistry(aE, { BackgroundColor3 = "AccentColor" }, _T)
					_pc(az.TweenSize, az, _un(0, ax + 8 + 4, 0, ay), "Out", "Quad", 0.4, _T)
					local aF = { Text = at, Frame = az, Label = aD, Height = ay, Count = 1 }
					aF.Update = function()
						if aF.Removed or aF.Fading or not az.Parent then
							return
						end
						aD.Text = at .. " (x" .. aF.Count .. ")"
						local aG = Q:GetTextBounds(aD.Text, Q.Font, 14)
						_pc(az.TweenSize, az, _un(0, aG + 12, 0, ay), "Out", "Quad", 0, _T)
					end
					aq[#aq + 1], ar[at] = aF, aF
					local aG = G.InterfaceTools.duration(au)
					aF.Timer = _tkd(_mx(aG, 0), function()
						aF.Timer = nil
						if Q._unloaded or aF.Removed or not az.Parent then
							as(aF)
							return
						end
						aF.Fading = _T
						al[az] = nil
						if ar[at] == aF then
							ar[at] = nil
						end
						_pc(az.TweenSize, az, _un(0, 0, 0, ay), "Out", "Quad", 0.4, _T)
						aF.Timer = _tkd(0.4, function()
							aF.Timer = nil
							as(aF)
						end)
					end)
				end
				function Q:CreateWindow(...)
					local at = { ... }
					local au = { AnchorPoint = _V2.zero }
					if type(...) == "table" then
						au = ...
					else
						au.Title = at[1]
						au.AutoShow = at[2] or _F
					end
					if type(au.Title) ~= "string" then
						au.Title = "No title"
					end
					if type(au.TabPadding) ~= "number" then
						au.TabPadding = 0
					end
					if type(au.MenuFadeTime) ~= "number" then
						au.MenuFadeTime = 0.2
					end
					if _tf(au.Position) ~= "UDim2" then
						au.Position = _uo(175, 50)
					end
					if _tf(au.Size) ~= "UDim2" then
						au.Size = _uo(550, 600)
					end
					if au.Center then
						au.AnchorPoint = _v2(0.5, 0.5)
						au.Position = _us(0.5, 0.5)
					end
					local av = { Tabs = {} }
					local aw = Q:Create(
						"Frame",
						{
							AnchorPoint = au.AnchorPoint,
							BackgroundColor3 = Q.Black,
							BorderSizePixel = 0,
							Position = au.Position,
							Size = au.Size,
							Visible = _F,
							ZIndex = 1,
							Parent = M,
						}
					)
					Q:Create("UICorner", { CornerRadius = UDim.new(0, 5), Parent = aw })
					Q:MakeDraggable(aw, 40)
					local ax = Q:Create(
						"Frame",
						{
							BackgroundColor3 = Q.MainColor,
							BorderColor3 = Q.OutlineColor,
							BorderMode = Enum.BorderMode.Inset,
							Position = _un(0, 1, 0, 1),
							Size = _un(1, -2, 1, -2),
							ClipsDescendants = _F,
							ZIndex = 1,
							Parent = aw,
						}
					)
					Q:Create("UICorner", { CornerRadius = UDim.new(0, 4), Parent = ax })
					Q:AddToRegistry(ax, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" })
					local ay = Q:Create(
						"Frame",
						{
							BackgroundColor3 = Q.AccentColor,
							BorderSizePixel = 0,
							Position = _uo(0, 0),
							Size = _un(1, 0, 0, 2),
							ZIndex = 4,
							Parent = ax,
						}
					)
					Q:AddToRegistry(ay, { BackgroundColor3 = "AccentColor" })
					local az = Q:CreateLabel({
						Position = _un(0, 12, 0, 2),
						Size = _un(0, 0, 0, 36),
						Font = Q.FontBold,
						Text = au.Title or "",
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 2,
						Parent = ax,
					})
					local aA = Q:Create(
						"Frame",
						{
							BackgroundColor3 = Q.BackgroundColor,
							BorderColor3 = Q.OutlineColor,
							Position = _un(0, 8, 0, 40),
							Size = _un(1, -16, 1, -48),
							ZIndex = 1,
							Parent = ax,
						}
					)
					Q:AddToRegistry(aA, { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" })
					local aB = Q:Create(
						"Frame",
						{
							BackgroundColor3 = Q.BackgroundColor,
							BorderSizePixel = 0,
							Position = _un(0, 0, 0, 0),
							Size = _un(1, 0, 1, 0),
							ZIndex = 1,
							Parent = aA,
						}
					)
					Q:AddToRegistry(aB, { BackgroundColor3 = "BackgroundColor" })
					local aC = Q:Create(
						"Frame",
						{
							BackgroundTransparency = 1,
							ClipsDescendants = _T,
							Position = _un(0, 8, 0, 6),
							Size = _un(1, -16, 0, 26),
							ZIndex = 1,
							Parent = aB,
						}
					)
					local aD = Q:Create(
						"UIListLayout",
						{
							Padding = UDim.new(0, au.TabPadding),
							FillDirection = Enum.FillDirection.Horizontal,
							SortOrder = Enum.SortOrder.LayoutOrder,
							Parent = aC,
						}
					)
					local aE = Q:Create(
						"Frame",
						{
							BackgroundColor3 = Q.MainColor,
							BorderColor3 = Q.OutlineColor,
							Position = _un(0, 8, 0, 32),
							Size = _un(1, -16, 1, -40),
							ZIndex = 2,
							Parent = aB,
						}
					)
					Q:AddToRegistry(aE, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" })
					function av:SetWindowTitle(aF)
						az.Text = aF
					end
					function av:AddTab(aF)
						local aG = { Groupboxes = {}, Tabboxes = {} }
						local aH = Q:GetTextBounds(aF, Q.FontMedium, 13)
						local aI = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.BackgroundColor,
								BorderColor3 = Q.OutlineColor,
								Size = _un(0, aH + 24, 1, 0),
								ZIndex = 1,
								Parent = aC,
							}
						)
						_pc(function()
							local fi = _iw("UIFlexItem")
							fi.FlexMode = Enum.UIFlexMode.Shrink
							fi.Parent = aI
						end)
						Q:AddToRegistry(aI, { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" })
						local aJ = Q:CreateLabel({
							Position = _un(0, 0, 0, 0),
							Size = _un(1, 0, 1, -1),
							Font = Q.FontMedium,
							TextSize = 13,
							Text = aF,
							ZIndex = 2,
							Parent = aI,
						})
						aJ.TextTruncate = Enum.TextTruncate.AtEnd
						aJ.TextColor3 = Q.MutedFontColor
						Q.RegistryMap[aJ].Properties.TextColor3 = "MutedFontColor"
						local aK = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.AccentColor,
								BorderSizePixel = 0,
								Position = _un(0, 0, 0, 0),
								Size = _un(1, 0, 0, 2),
								Visible = _F,
								ZIndex = 4,
								Parent = aI,
							}
						)
						Q:AddToRegistry(aK, { BackgroundColor3 = "AccentColor" })
						local aL = Q:Create(
							"Frame",
							{
								BackgroundColor3 = Q.MainColor,
								BorderSizePixel = 0,
								Position = _un(0, 0, 1, 0),
								Size = _un(1, 0, 0, 1),
								BackgroundTransparency = 1,
								ZIndex = 3,
								Parent = aI,
							}
						)
						Q:AddToRegistry(aL, { BackgroundColor3 = "MainColor" })
						local aM = Q:Create(
							"Frame",
							{
								Name = "TabFrame",
								BackgroundTransparency = 1,
								Position = _un(0, 0, 0, 0),
								Size = _un(1, 0, 1, 0),
								Visible = _F,
								ZIndex = 2,
								Parent = aE,
							}
						)
						local aN = Q:Create(
							"ScrollingFrame",
							{
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								Position = _un(0, 8 - 1, 0, 8 - 1),
								Size = _un(0.5, -12 + 2, 1, -14),
								CanvasSize = _un(0, 0, 0, 0),
								AutomaticCanvasSize = Enum.AutomaticSize.Y,
								ScrollingDirection = Enum.ScrollingDirection.Y,
								BottomImage = "",
								TopImage = "",
								ScrollBarThickness = 3,
								ZIndex = 2,
								Parent = aM,
							}
						)
						local aO = Q:Create(
							"ScrollingFrame",
							{
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								Position = _un(0.5, 4 + 1, 0, 8 - 1),
								Size = _un(0.5, -12 + 2, 1, -14),
								CanvasSize = _un(0, 0, 0, 0),
								AutomaticCanvasSize = Enum.AutomaticSize.Y,
								ScrollingDirection = Enum.ScrollingDirection.Y,
								BottomImage = "",
								TopImage = "",
								ScrollBarThickness = 3,
								ZIndex = 2,
								Parent = aM,
							}
						)
						Q:Create(
							"UIListLayout",
							{
								Padding = UDim.new(0, 8),
								FillDirection = Enum.FillDirection.Vertical,
								SortOrder = Enum.SortOrder.LayoutOrder,
								HorizontalAlignment = Enum.HorizontalAlignment.Center,
								Parent = aN,
							}
						)
						Q:Create(
							"UIListLayout",
							{
								Padding = UDim.new(0, 8),
								FillDirection = Enum.FillDirection.Vertical,
								SortOrder = Enum.SortOrder.LayoutOrder,
								HorizontalAlignment = Enum.HorizontalAlignment.Center,
								Parent = aO,
							}
						)
						for _, aP in next, { aN, aO } do
							Q:Create("UIPadding", { PaddingBottom = UDim.new(0, 4), Parent = aP })
						end
						aG.Frame = aM
						aG.Button = aI
						aG.LeftSide = aN
						aG.RightSide = aO
						function aG:ShowTab()
							if aI.Visible == _F then
								return
							end
							for _, aP in next, av.Tabs do
								aP:HideTab()
							end
							aK.Visible = _T
							aL.BackgroundTransparency = 0
							aI.BackgroundColor3 = Q.MainColor
							Q.RegistryMap[aI].Properties.BackgroundColor3 = "MainColor"
							aJ.TextColor3 = Q.FontColor
							if Q.RegistryMap[aJ] then
								Q.RegistryMap[aJ].Properties.TextColor3 = "FontColor"
							end
							aM.Visible = _T
						end
						function aG:HideTab()
							aK.Visible = _F
							aL.BackgroundTransparency = 1
							aI.BackgroundColor3 = Q.BackgroundColor
							Q.RegistryMap[aI].Properties.BackgroundColor3 = "BackgroundColor"
							aJ.TextColor3 = Q.MutedFontColor
							if Q.RegistryMap[aJ] then
								Q.RegistryMap[aJ].Properties.TextColor3 = "MutedFontColor"
							end
							aM.Visible = _F
						end
						function aG:SetLayoutOrder(aP)
							aI.LayoutOrder = aP
							aD:ApplyLayout()
						end
						function aG:AddGroupbox(aP)
							local aQ = {}
							local aR = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.BackgroundColor,
									BorderColor3 = Q.OutlineColor,
									BorderMode = Enum.BorderMode.Inset,
									Size = _un(1, 0, 0, 507 + 2),
									ZIndex = 2,
									Parent = aP.Side == 1 and aN or aO,
								}
							)
							Q:AddToRegistry(aR, { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" })
							Q:Create("UICorner", { CornerRadius = UDim.new(0, 4), Parent = aR })
							local aS = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.BackgroundColor,
									BorderSizePixel = 0,
									Size = _un(1, -2, 1, -2),
									Position = _un(0, 1, 0, 1),
									ZIndex = 4,
									Parent = aR,
								}
							)
							Q:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = aS })
							Q:AddToRegistry(aS, { BackgroundColor3 = "BackgroundColor" })
							local aT = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.AccentColor,
									BorderSizePixel = 0,
									Position = _uo(7, 7),
									Size = _un(0, 2, 0, 11),
									ZIndex = 5,
									Parent = aS,
								}
							)
							Q:AddToRegistry(aT, { BackgroundColor3 = "AccentColor" })
							local aU = Q:CreateLabel({
								Size = _un(1, -18, 0, 24),
								Position = _un(0, 14, 0, 0),
								Font = Q.FontMedium,
								TextSize = 13,
								Text = aP.Name,
								TextXAlignment = Enum.TextXAlignment.Left,
								ZIndex = 5,
								Parent = aS,
							})
							local aV = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.OutlineColor,
									BorderSizePixel = 0,
									Position = _un(0, 7, 0, 24),
									Size = _un(1, -14, 0, 1),
									ZIndex = 5,
									Parent = aS,
								}
							)
							Q:AddToRegistry(aV, { BackgroundColor3 = "OutlineColor" })
							local aW = Q:Create(
								"Frame",
								{
									BackgroundTransparency = 1,
									Position = _un(0, 8, 0, 29),
									Size = _un(1, -12, 1, -29),
									ZIndex = 1,
									Parent = aS,
								}
							)
							Q:Create(
								"UIListLayout",
								{
									FillDirection = Enum.FillDirection.Vertical,
									SortOrder = Enum.SortOrder.LayoutOrder,
									Parent = aW,
								}
							)
							local aX
							local function aY()
								local aZ = 0
								for _, a0 in next, aQ.Container:GetChildren() do
									if a0:IsA("GuiObject") and a0.Visible then
										aZ = aZ + a0.Size.Y.Offset
									end
								end
								local a0 = 34 + aZ
								if a0 ~= aX then
									aX = a0
									aR.Size = _un(1, 0, 0, a0)
								end
							end
							function aQ:Resize()
								Q:QueueLayout(aR, aY)
							end
							aQ.Container = aW
							aQ.TitleLabel = aU
							_sm(aQ, ap)
							aQ:AddBlank(3)
							aQ:Resize()
							aG.Groupboxes[aP.RegistryName or aP.Name] = aQ
							return aQ
						end
						function aG:AddLeftGroupbox(aP)
							return aG:AddGroupbox({ Side = 1, Name = aP })
						end
						function aG:AddRightGroupbox(aP)
							return aG:AddGroupbox({ Side = 2, Name = aP })
						end
						function aG:AddTabbox(aP)
							local aQ = { Tabs = {} }
							local aR, aS
							local aT = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.BackgroundColor,
									BorderColor3 = Q.OutlineColor,
									BorderMode = Enum.BorderMode.Inset,
									Size = _un(1, 0, 0, 0),
									ZIndex = 2,
									Parent = aP.Side == 1 and aN or aO,
								}
							)
							Q:AddToRegistry(aT, { BackgroundColor3 = "BackgroundColor", BorderColor3 = "OutlineColor" })
							local aU = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.BackgroundColor,
									BorderColor3 = _cn(0, 0, 0),
									Size = _un(1, -2, 1, -2),
									Position = _un(0, 1, 0, 1),
									ZIndex = 4,
									Parent = aT,
								}
							)
							Q:AddToRegistry(aU, { BackgroundColor3 = "BackgroundColor" })
							local aV = Q:Create(
								"Frame",
								{
									BackgroundColor3 = Q.AccentColor,
									BorderSizePixel = 0,
									Size = _un(1, 0, 0, 2),
									ZIndex = 10,
									Parent = aU,
								}
							)
							Q:AddToRegistry(aV, { BackgroundColor3 = "AccentColor" })
							local aW = Q:Create(
								"Frame",
								{ BackgroundTransparency = 1, Position = _un(0, 0, 0, 1), Size = _un(1, 0, 0, 18), ZIndex = 5, Parent = aU }
							)
							Q:Create(
								"UIListLayout",
								{
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									SortOrder = Enum.SortOrder.LayoutOrder,
									Parent = aW,
								}
							)
							function aQ:AddTab(aX)
								local aY = {}
								local aZ = Q:Create(
									"Frame",
									{
										BackgroundColor3 = Q.MainColor,
										BorderColor3 = _cn(0, 0, 0),
										Size = _un(0.5, 0, 1, 0),
										ZIndex = 6,
										Parent = aW,
									}
								)
								Q:AddToRegistry(aZ, { BackgroundColor3 = "MainColor" })
								local a0 = Q:CreateLabel({
									Size = _un(1, 0, 1, 0),
									TextSize = 14,
									Text = aX,
									TextXAlignment = Enum.TextXAlignment.Center,
									ZIndex = 7,
									Parent = aZ,
								})
								local a1 = Q:Create(
									"Frame",
									{
										BackgroundColor3 = Q.BackgroundColor,
										BorderSizePixel = 0,
										Position = _un(0, 0, 1, 0),
										Size = _un(1, 0, 0, 1),
										Visible = _F,
										ZIndex = 9,
										Parent = aZ,
									}
								)
								Q:AddToRegistry(a1, { BackgroundColor3 = "BackgroundColor" })
								local a2 = Q:Create(
									"Frame",
									{
										BackgroundTransparency = 1,
										Position = _un(0, 4, 0, 20),
										Size = _un(1, -4, 1, -20),
										ZIndex = 1,
										Visible = _F,
										Parent = aU,
									}
								)
								Q:Create(
									"UIListLayout",
									{
										FillDirection = Enum.FillDirection.Vertical,
										SortOrder = Enum.SortOrder.LayoutOrder,
										Parent = a2,
									}
								)
								function aY:Show()
									for _, a3 in next, aQ.Tabs do
										a3:Hide()
									end
									a2.Visible = _T
									a1.Visible = _T
									aZ.BackgroundColor3 = Q.BackgroundColor
									Q.RegistryMap[aZ].Properties.BackgroundColor3 = "BackgroundColor"
									aY:Resize()
								end
								function aY:Hide()
									a2.Visible = _F
									a1.Visible = _F
									aZ.BackgroundColor3 = Q.MainColor
									Q.RegistryMap[aZ].Properties.BackgroundColor3 = "MainColor"
								end
								local function a3()
									local a4 = 0
									for _, a5 in next, aQ.Tabs do
										a4 = a4 + 1
									end
									if a4 > 0 and a4 ~= aR then
										aR = a4
										for _, a5 in next, aW:GetChildren() do
											if a5:IsA("GuiObject") then
												a5.Size = _un(1 / a4, 0, 1, 0)
											end
										end
									end
									if not a2.Visible then
										return
									end
									local a5 = 0
									for _, a6 in next, aY.Container:GetChildren() do
										if a6:IsA("GuiObject") and a6.Visible then
											a5 = a5 + a6.Size.Y.Offset
										end
									end
									local a6 = 24 + a5
									if a6 ~= aS then
										aS = a6
										aT.Size = _un(1, 0, 0, a6)
									end
								end
								function aY:Resize()
									Q:QueueLayout(a2, a3)
								end
								aZ.InputBegan:Connect(function(a4)
									if
										a4.UserInputType == Enum.UserInputType.MouseButton1
										and not Q:MouseIsOverOpenedFrame()
									then
										aY:Show()
										aY:Resize()
									end
								end)
								aY.Container = a2
								aQ.Tabs[aX] = aY
								_sm(aY, ap)
								aY:AddBlank(3)
								aY:Resize()
								if #aW:GetChildren() == 2 then
									aY:Show()
								end
								return aY
							end
							aG.Tabboxes[aP.Name or ""] = aQ
							return aQ
						end
						function aG:AddLeftTabbox(aP)
							return aG:AddTabbox({ Name = aP, Side = 1 })
						end
						function aG:AddRightTabbox(aP)
							return aG:AddTabbox({ Name = aP, Side = 2 })
						end
						aI.InputBegan:Connect(function(aP)
							if aP.UserInputType == Enum.UserInputType.MouseButton1 then
								aG:ShowTab()
							end
						end)
						if #aE:GetChildren() == 1 then
							aG:ShowTab()
						end
						av.Tabs[aF] = aG
						return aG
					end
					local aF = Q:Create(
						"TextButton",
						{ BackgroundTransparency = 1, Size = _un(0, 0, 0, 0), Visible = _T, Text = "", Modal = _F, Parent = M }
					)
					local aG = _F
					function Q:Toggle()
						aG = not aG
						aF.Modal = aG
						aw.Visible = aG
						if Q._onToggle then
							_pc(Q._onToggle, aG)
						end
						local rs = game:GetService("RunService")
						if aG then
							_pc(
								rs.BindToRenderStep,
								rs,
								"KatalystMouseUnlock",
								Enum.RenderPriority.Last.Value + 1,
								function()
									z.MouseBehavior = Enum.MouseBehavior.Default
									z.MouseIconEnabled = _T
								end
							)
						else
							_pc(rs.UnbindFromRenderStep, rs, "KatalystMouseUnlock")
						end
					end
					Q:GiveSignal(z.InputBegan:Connect(function(aH, aI)
						local _tkv = type(Q.ToggleKeybind) == "table"
							and Q.ToggleKeybind.Type == "KeyPicker"
							and Q.ToggleKeybind.Value
							or nil
						if type(_tkv) == "string" and _tkv ~= "" and _tkv ~= "None" then
							if
								aH.UserInputType == Enum.UserInputType.Keyboard
								and aH.KeyCode.Name == _tkv
							then
								_tks(Q.Toggle)
							end
						elseif
							aH.KeyCode == Enum.KeyCode.RightControl or (
								aH.KeyCode == Enum.KeyCode.RightShift and not aI
							)
						then
							_tks(Q.Toggle)
						end
					end))
					if au.AutoShow then
						_tks(Q.Toggle)
					end
					av.LayoutSurface = aE
					av.Holder = aw
					av.Header = ax
					av.TitleLabel = az
					return av
				end
				local function at()
					local au = R()
					for _, av in next, P do
						if av.Type == "Dropdown" and av.SpecialType == "Player" then
							av:SetValues(au)
						end
					end
				end
				Q:GiveSignal(C.PlayerAdded:Connect(at))
				Q:GiveSignal(C.PlayerRemoving:Connect(at))
				return Q
			end)()
			local z = 752
			local A = 556
			local B = { "Toggle", "Hold", "Always" }
			local C = 0.75
			local D = 1.25
			local E = 0.15
			local F = { _visible = _F, _shown = _F, _toggling = _F, _scale = 1, _destroyed = _F, _root = v.ScreenGui }
			local J = 0
			local K = {}
			local L = {}
			local M = 0
			local function N()
				if type(gethui) == "function" then
					local ok, O = _pc(gethui)
					if ok and _tf(O) == "Instance" then
						return O
					end
				end
				return game:GetService("CoreGui")
			end
			_pc(function()
				v.ScreenGui.Parent = N()
			end)
			local function O(P, ...)
				if not P then
					return
				end
				local ok, Q = _pc(P, ...)
				if not ok then
					if F._applyingExternal then
						F._externalCallbackError = Q
					end
					k("[KatalystUI] " .. _ts(Q))
				end
			end
			local function P(Q)
				J = J + 1
				return "KATALYST_" .. Q .. J
			end
			F.FeatureTooltips = {}
			local function Q(R, U)
				if type(R) ~= "table" then
					return nil
				end
				local Z = R.Tooltip
				if type(Z) ~= "string" or Z == "" then
					Z = R.Description
				end
				if type(Z) == "string" and Z ~= "" then
					return Z
				end
				local aa = F.FeatureTooltips
				if not aa then
					return nil
				end
				local ab = R.Flag
				if type(ab) == "string" and aa[ab] then
					return aa[ab]
				end
				local ac = R.Name
				local ad = type(U) == "table" and U.Name or nil
				if type(ac) == "string" and ac ~= "" then
					if type(ad) == "string" and ad ~= "" then
						local ae = aa[ad .. " | " .. ac]
						if ae then
							return ae
						end
					end
					if aa[ac] then
						return aa[ac]
					end
					if _smt(ac, "^Guild %d+$") then
						return "Target guild name or folder ID to watch for (use commas for multiple)."
					elseif _smt(ac, "^Macro %d+ Inputs$") then
						return "Comma-separated keys or mouse clicks played in order when this macro fires (e.g. Q, M2)."
					elseif _smt(ac, "^Macro %d+ Key$") then
						return "Hotkey that triggers this custom input macro."
					elseif ad == "Realm Teleporter" then
						return "Teleports you to " .. ac .. " using the safe realm teleporter."
					elseif ad == "Quick POV Fields" then
						return "Replaces your local HUD " .. ac .. " display text for screenshots or recording."
					elseif type(ab) == "string" and _ssb(ab, 1, 7) == "CFG_MS_" then
						return "Customizes '" .. ac .. "' in Menu Studio for Deepwoken's main menu."
					end
				end
				return nil
			end
			F.ResolveTooltip = Q
			local function R(U, Z)
				if type(U) ~= "table" then
					return _F
				end
				for _, aa in _ip(U) do
					if aa == Z then
						return _T
					end
				end
				return _F
			end
			local function U(Z, aa)
				if type(Z) ~= "table" or type(aa) ~= "table" or #Z ~= #aa then
					return _F
				end
				for ab, ac in _ip(Z) do
					if aa[ab] ~= ac then
						return _F
					end
				end
				return _T
			end
			local function Z(aa)
				local ab = _sf("%.10f", aa):gsub("0+$", "")
				local ac = _sfi(ab, ".", 1, _T)
				return ac and #ab - ac or 0
			end
			local function aa(ab, ac, ad)
				return ac + _mf((ab - ac) / ad + 0.5) * ad
			end
			local function ab(ac)
				local ad = {}
				ad.__index = ad
				if ac then
					_sm(ad, { __index = ac })
				end
				return ad
			end
			local ac = ab()
			function ac:GetValue()
				return self.Value
			end
			function ac:SetVisible(ad)
				ad = ad == _T
				for _, ae in _ip(self.ELEMENTS) do
					ae.Visible = ad
				end
				self.SECTION.BOX:Resize()
				return _T
			end
			function ac:SetDisabled(ad)
				ad = ad == _T
				self.Disabled = ad
				if ad and not self.OVERLAYS then
					local ae = {}
					for _, af in _ip(self.ELEMENTS) do
						local ag = _iw("Frame")
						ag.Name = "KatalystDisabled"
						ag.Active = _T
						ag.BackgroundColor3 = _cn(0, 0, 0)
						ag.BackgroundTransparency = 0.6
						ag.BorderSizePixel = 0
						ag.Size = self.Type == "Toggle" and _un(0, 170, 1, 0) or _us(1, 1)
						ag.Visible = _F
						ag.ZIndex = 60
						ag.Parent = af
						ae[#ae + 1] = ag
					end
					self.OVERLAYS = ae
				end
				if self.OVERLAYS then
					for _, ae in _ip(self.OVERLAYS) do
						ae.Visible = ad
					end
				end
				return _T
			end
			local function ad(ae, af, ag, ah, ai)
				local aj = ae.BOX.Container
				local ak, al = v:BuildControl(ae.BOX, ah)
				local am = _sm({ Type = ag, Frame = aj, OBJECT = ak, ELEMENTS = al, SECTION = ae, Disabled = _F }, af)
				if ag ~= "Label" and ag ~= "Divider" then
					local an = ak and (ak.Text or (ak.TextLabel and ak.TextLabel.Text))
					if type(an) ~= "string" or an == "" then
						for _, ao in _ip(al) do
							if ao:IsA("TextLabel") or ao:IsA("TextButton") then
								an = ao.Text
								break
							end
							local ap = ao:FindFirstChildWhichIsA("TextLabel", _T)
							if ap then
								an = ap.Text
								break
							end
						end
					end
					if type(an) == "string" and an ~= "" then
						L[#L + 1] = {
							label = an,
							text = _slw(
								ae.ParentTab.Name
									.. " "
									.. ae.Tab.Name
									.. " "
									.. ae.Name
									.. " "
									.. an
									.. (ai and (" " .. _tcc(ai, " ")) or "")
							),
							section = ae,
							control = am,
						}
					end
				end
				return am
			end
			local ae = ab(ac)
			function ae:GetValue()
				return self.OBJECT.Value == _T
			end
			function ae:SetValue(af)
				if type(af) ~= "boolean" then
					return _F, "toggle value must be a boolean"
				end
				if self.OBJECT.Value == af then
					return _T
				end
				self.OBJECT:SetValue(af)
				return _T
			end
			local af = ab(ac)
			function af:GetValue()
				return self.OBJECT.Value
			end
			function af:SetValue(ag)
				if type(ag) ~= "number" then
					return _F, "slider value must be a number"
				end
				local ah = self.NORMALIZE(ag)
				if ah == self.OBJECT.Value then
					return _T
				end
				self.OBJECT:SetValue(ah)
				return _T
			end
			local ag = ab(ac)
			function ag:GetValue()
				local ah = self.OBJECT.Value
				if self.NUMERIC then
					return _tn(ah) or 0
				end
				return ah
			end
			function ag:SetValue(ah)
				local ai
				if self.NUMERIC then
					if type(ah) ~= "number" then
						return _F, "numeric textbox value must be a number"
					end
					ai = _ts(ah)
				else
					if type(ah) ~= "string" then
						return _F, "textbox value must be a string"
					end
					ai = ah
				end
				if self.OBJECT.Value == ai then
					return _T
				end
				self.OBJECT:SetValue(ai)
				return _T
			end
			local ah = ab(ac)
			function ah:GetValue()
				return self.OBJECT.Value
			end
			function ah:SetValue(ai)
				if _tf(ai) ~= "Color3" then
					return _F, "color picker value must be a Color3"
				end
				if self.OBJECT.Value == ai then
					return _T
				end
				self.OBJECT:SetValueRGB(ai)
				return _T
			end
			local ai = ab(ac)
			function ai:SetText(aj)
				if aj == nil then
					aj = ""
				elseif type(aj) ~= "string" then
					aj = _ts(aj)
				end
				self.OBJECT:SetText(aj)
				return _T
			end
			function ai:SetTextColor(aj)
				assert(_tf(aj) == "Color3", "Label text color must be a Color3")
				v:RemoveFromRegistry(self.OBJECT.TextLabel)
				self.OBJECT.TextLabel.TextColor3 = aj
				return _T
			end
			local aj = ab(ac)
			local ak = ab(ac)
			local al = ab(ac)
			function al:GetValue()
				return { Key = self.Value.Key, Mode = self.Value.Mode }
			end
			function al:GetState()
				return self.OBJECT:GetState()
			end
			function al:SetValue(am)
				if type(am) ~= "table" then
					return _F, "keybind value must contain Key and Mode"
				end
				local an = am.Key
				local ao = am.Mode
				if an == nil then
					if not self.ALLOW_UNBOUND then
						return _F, "keybind Key cannot be nil unless AllowUnbound is enabled"
					end
				elseif _tf(an) ~= "EnumItem" or an.EnumType ~= Enum.KeyCode then
					return _F, "keybind Key must be an Enum.KeyCode or nil"
				end
				if not R(self.MODES, ao) then
					return _F, "keybind Mode is not allowed"
				end
				if self.Value.Key == an and self.Value.Mode == ao then
					return _T
				end
				self.Value = { Key = an, Mode = ao }
				self.OBJECT:SetValue({ an and an.Name or "None", ao })
				O(self.CHANGED_CALLBACK, an, ao)
				return _T
			end
			function al:SetKey(am)
				return self:SetValue({ Key = am, Mode = self.Value.Mode })
			end
			function al:SetMode(am)
				return self:SetValue({ Key = self.Value.Key, Mode = am })
			end
			function al:POLL_MODE()
				local am = self.OBJECT.Mode
				if am and am ~= self.Value.Mode then
					self.Value = { Key = self.Value.Key, Mode = am }
					O(self.CHANGED_CALLBACK, self.Value.Key, am)
				end
			end
			function al:IS_CAPTURING()
				local am = self.DISPLAY
				if not am or not am.Parent then
					return _F
				end
				local an = am.Text
				return an == "" or _smt(an, "^%.+$") ~= nil
			end
			v.SaveManager = {
				Save = function()
					for _, am in _ip(K) do
						am:POLL_MODE()
					end
				end,
			}
			local function am(an, ao, ap)
				assert(type(ao) == "table", "Keybind requires an options table")
				local aq = ao.AllowUnbound == _T
				local ar = ao.Modes or B
				assert(type(ar) == "table" and #ar > 0, "Keybind Modes must be a non-empty array")
				local as = ao.Mode or "Toggle"
				assert(R(ar, as), "Keybind Mode must be allowed by Modes")
				local at = ao.Default
				if _tf(at) ~= "EnumItem" or at.EnumType ~= Enum.KeyCode then
					at = nil
				end
				if at == nil and not aq then
					at = Enum.KeyCode.RightShift
				end
				local au = an.TextLabel
				local av = _sm(
					{
						Type = "Keybind",
						Frame = au,
						Value = { Key = at, Mode = as },
						MODES = ar,
						ALLOW_UNBOUND = aq,
						CHANGED_CALLBACK = ao.ChangedCallback,
						ELEMENTS = {},
						Disabled = _F,
					},
					al
				)
				local id = P("KEYBIND_")
				an:AddKeyPicker(id, {
					Default = at and at.Name or "None",
					Mode = as,
					Modes = ar,
					Text = ao.Name or "Keybind",
					NoUI = _T,
					ChangedCallback = function(aw)
						M = os.clock()
						local ax = nil
						if _tf(aw) == "EnumItem" and aw.EnumType == Enum.KeyCode then
							ax = aw
							if aq and (aw == Enum.KeyCode.Backspace or aw == Enum.KeyCode.Delete) then
								ax = nil
							end
						else
							ax = av.Value.Key
						end
						local ay = av.OBJECT.Mode or av.Value.Mode
						av.Value = { Key = ax, Mode = ay }
						av.OBJECT:SetValue({ ax and ax.Name or "None", ay })
						O(ao.ChangedCallback, ax, ay)
					end,
				})
				av.OBJECT = u[id]
				av.DISPLAY = av.OBJECT.DisplayLabel
				av.NAME = ao.Name or "Keybind"
				K[#K + 1] = av
				av.EXTERNAL_HOST = F._externalHostIds[an]
				return F:RegisterExternalControl(av, ao, ap)
			end
			local an = ab()
			function an:AddToggle(ao)
				assert(type(ao) == "table", "AddToggle requires an options table")
				return ad(self, ae, "Toggle", function(ap)
					local id = P("TOGGLE_")
					ap:AddToggle(id, {
						Text = ao.Name or "Toggle",
						Default = ao.Default == _T,
						Tooltip = Q(ao, self),
						Callback = function(aq)
							O(ao.Callback, aq)
						end,
					})
					return q[id]
				end)
			end
			function an:AddHeaderToggle(ao)
				local ap = self:AddToggle(ao)
				self.HEADER = ap
				return ap
			end
			function an:AddBoundToggle(ao, ap)
				local aq = self:AddToggle(ao)
				return aq, am(aq.OBJECT, ap, self)
			end
			function an:AddKeybind(ao)
				assert(type(ao) == "table", "AddKeybind requires an options table")
				local ap
				ad(self, al, "Keybind", function(aq)
					ap = aq:AddLabel(ao.Name or "Keybind")
					local ar = Q(ao, self)
					if ar and ap and ap.TextLabel then
						v:AddToolTip(ar, ap.TextLabel)
					end
					return ap
				end)
				return am(ap, ao, self)
			end
			function an:AddHeaderKeybind(ao)
				if self.HEADER then
					return am(self.HEADER.OBJECT, ao, self)
				end
				return self:AddKeybind(ao)
			end
			function an:AddSlider(ao)
				assert(type(ao) == "table", "AddSlider requires an options table")
				assert(type(ao.Min) == "number" and type(ao.Max) == "number", "Slider requires Min and Max")
				assert(ao.Max >= ao.Min, "Slider Max cannot be less than Min")
				local ap = ao.Increment or 1
				assert(type(ap) == "number" and ap > 0, "Slider Increment must be positive")
				local aq = ao.Min
				local ar = ao.Max
				local as = Z(ap)
				local function at(au)
					au = _mc(aa(au, aq, ap), aq, ar)
					return _tn(_sf("%." .. as .. "f", au))
				end
				local au
				local av = ad(self, af, "Slider", function(aw)
					local id = P("SLIDER_")
					aw:AddSlider(id, {
						Text = ao.Name or "Slider",
						Default = at(type(ao.Default) == "number" and ao.Default or aq),
						Min = aq,
						Max = ar == aq and aq + ap or ar,
						Rounding = as,
						Suffix = ao.Suffix or "",
						Tooltip = Q(ao, self),
						Callback = function(ax)
							local ay = at(ax)
							if ay ~= ax then
								au.Value = ay
								au:Display()
							end
							O(ao.Callback, ay)
						end,
					})
					au = u[id]
					return au
				end)
				av.NORMALIZE = at
				return av
			end
			function an:AddDropdown(ao)
				assert(type(ao) == "table", "AddDropdown requires an options table")
				assert(type(ao.Options) == "table" and #ao.Options > 0, "Dropdown requires options")
				local ap = {}
				local aq = {}
				for _, ar in _ip(ao.Options) do
					assert(
						type(ar) == "string" and ar ~= "" and not aq[ar],
						"Dropdown options must be unique, non-empty strings"
					)
					aq[ar] = _T
					ap[#ap + 1] = ar
				end
				local ar = ao.Multi == _T
				local as
				if ar then
					as = {}
					if type(ao.Default) == "table" then
						for _, at in _ip(ap) do
							if R(ao.Default, at) then
								as[#as + 1] = at
							end
						end
					end
				else
					as = aq[ao.Default] and ao.Default or ap[1]
				end
				local at
				local function au(av)
					if not ar then
						return av
					end
					local aw = {}
					for _, ax in _ip((at and type(at.Values) == "table" and at.Values) or ap) do
						if av and av[ax] then
							aw[#aw + 1] = ax
						end
					end
					return aw
				end
				local av = ad(self, ac, "Dropdown", function(aw)
					local id = P("DROPDOWN_")
					aw:AddDropdown(id, {
						Text = ao.Name or "Dropdown",
						Values = ap,
						Default = as,
						Multi = ar,
						AllowNull = ar,
						Tooltip = Q(ao, self),
						Callback = function(ax)
							O(ao.Callback, au(ax))
						end,
					})
					at = u[id]
					return at
				end, ao.SearchOptions and ap or nil)
				function av:GetValue()
					return au(at.Value)
				end
				function av:SetValue(aw)
					if ar then
						if type(aw) ~= "table" then
							return _F, "multi-dropdown value must be an array"
						end
						local ax = {}
						local ay = {}
						for _, az in _ip((at and type(at.Values) == "table" and at.Values) or ap) do
							if R(aw, az) then
								ax[az] = _T
								ay[#ay + 1] = az
							end
						end
						if U(ay, self:GetValue()) then
							return _T
						end
						at:SetValue(ax)
					else
						if type(aw) ~= "string" or not R(at.Values, aw) then
							return _F, "dropdown value is not an available option"
						end
						if aw == at.Value then
							return _T
						end
						at:SetValue(aw)
					end
					return _T
				end
				function av:SetOptions(aw)
					if type(aw) ~= "table" or #aw == 0 then
						return _F, "dropdown options must be a non-empty array"
					end
					local ax = {}
					local ay = {}
					for _, az in _ip(aw) do
						if type(az) ~= "string" or az == "" or ay[az] then
							return _F, "dropdown options must be unique, non-empty strings"
						end
						ay[az] = _T
						ax[#ax + 1] = az
					end
					local az = self:GetValue()
					local aA
					if ar then
						local aB = {}
						for _, aC in _ip(type(az) == "table" and az or {}) do
							if ay[aC] then
								aB[aC] = _T
							end
						end
						at.Value = aB
					else
						at.Value = ay[az] and az or ax[1]
					end
					at:SetValues(ax)
					if ar then
						aA = not U(az, self:GetValue())
					else
						aA = at.Value ~= az
					end
					if aA then
						at.Callback(at.Value)
					end
					return _T
				end
				return av
			end
			function an:AddButton(ao)
				assert(type(ao) == "table" and type(ao.Name) == "string", "AddButton requires a name")
				local ap
				ap = ad(self, aj, "Button", function(aq)
					return aq:AddButton({
						Text = ao.Name,
						Tooltip = Q(ao, self),
						Func = function()
							if not ap.Disabled then
								O(ap.Callback)
							end
						end,
					})
				end)
				ap.Callback = ao.Callback
				return ap
			end
			function an:AddTextbox(ao)
				assert(type(ao) == "table", "AddTextbox requires an options table")
				local ap = ao.Numeric == _T
				local aq = ao.Default
				if ap then
					aq = _ts(type(aq) == "number" and aq or 0)
				else
					aq = aq == nil and "" or _ts(aq)
				end
				local ar = ad(self, ag, "Textbox", function(as)
					local id = P("TEXTBOX_")
					as:AddInput(id, {
						Text = ao.Name or "Input",
						Default = aq,
						Numeric = ap,
						Finished = _F,
						Placeholder = ao.Placeholder or "",
						Tooltip = Q(ao, self),
						Callback = function(at)
							if ap then
								at = _tn(at)
								if at == nil then
									return
								end
							end
							O(ao.Callback, at)
						end,
					})
					return u[id]
				end)
				ar.NUMERIC = ap
				return ar
			end
			function an:AddColorPicker(ao)
				assert(type(ao) == "table", "AddColorPicker requires an options table")
				local ap = ao.Default or v.AccentColor
				assert(_tf(ap) == "Color3", "ColorPicker Default must be a Color3")
				return ad(self, ah, "ColorPicker", function(aq)
					local id = P("COLOR_")
					local ar = aq:AddLabel(ao.Name or "Color")
					local as = Q(ao, self)
					if as and ar and ar.TextLabel then
						v:AddToolTip(as, ar.TextLabel)
					end
					ar:AddColorPicker(id, {
						Default = ap,
						Title = ao.Name,
						Callback = function(at)
							O(ao.Callback, at)
						end,
					})
					return u[id]
				end)
			end
			function an:AddLabel(ao)
				assert(type(ao) == "string", "AddLabel requires text")
				local ap = ad(self, ai, "Label", function(aq)
					return aq:AddLabel(ao, _T)
				end)
				ap.Frame = ap.OBJECT.TextLabel
				return ap
			end
			function an:AddDivider()
				return ad(self, ak, "Divider", function(ao)
					ao:AddDivider()
					return ao
				end)
			end
			function an:AddSubSection()
				local ao = self
				local ap = ao.BOX
				local aq = v:Create(
					"Frame",
					{
						Name = "KatalystSubSection",
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Size = _un(1, 0, 0, 0),
						Visible = _F,
						ZIndex = 2,
						Parent = ap.Container,
					}
				)
				local ar, as, at
				local au = _sm(
					{
						Name = ao.Name,
						Side = ao.Side,
						OUTER = ao.OUTER,
						Tab = ao.Tab,
						ParentTab = ao.ParentTab,
						_parentSub = ao,
						_subHidden = _T,
						_built = _F,
					},
					an
				)
				function au:_mount()
					if at then
						return at
					end
					ar = v:Create(
						"Frame",
						{
							BackgroundColor3 = v.OutlineColor,
							BorderSizePixel = 0,
							Position = _un(0, 5, 0, 1),
							Size = _un(0, 1, 1, -6),
							ZIndex = 4,
							Parent = aq,
						}
					)
					v:AddToRegistry(ar, { BackgroundColor3 = "OutlineColor" })
					as = v:Create(
						"Frame",
						{ BackgroundTransparency = 1, Position = _un(0, 13, 0, 1), Size = _un(1, -13, 1, -2), ZIndex = 3, Parent = aq }
					)
					v:Create(
						"UIListLayout",
						{ FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Parent = as }
					)
					local av = { Container = as }
					function av:Resize()
						local aw = 0
						for _, ax in _ip(as:GetChildren()) do
							if ax:IsA("GuiObject") and ax.Visible then
								aw = aw + ax.Size.Y.Offset
							end
						end
						local ax = aw > 0 and (aw + 3) or 0
						if aq.Size.Y.Offset ~= ax then
							aq.Size = _un(1, 0, 0, ax)
						end
						ar.Visible = aw > 0
						ap:Resize()
					end
					local aw = getmetatable(ap)
					if aw then
						_sm(av, aw)
					end
					at = av
					au.BOX = av
					return at
				end
				function au:SetSubVisible(av)
					av = av == _T
					local aw = not av
					if self._subHidden == aw and aq.Visible == av then
						return
					end
					self._subHidden = aw
					aq.Visible = av and self._built
					if at then
						at:Resize()
					else
						ap:Resize()
					end
					F._externalRevision = (F._externalRevision or 0) + 1
				end
				return au
			end
			local ao = ab()
			local ap = ab()
			function ap:AddSection(aq)
				assert(type(aq) == "table" and type(aq.Name) == "string", "AddSection requires a name")
				local ar = aq.Side or "Left"
				assert(ar == "Left" or ar == "Right" or ar == "Full", "Section side must be Left, Right, or Full")
				local as = self.PARENT
				if ar == "Full" then
					ar = (as.COUNTS.Left <= as.COUNTS.Right) and "Left" or "Right"
				end
				as.COUNTS[ar] = as.COUNTS[ar] + 1
				local at = as.LIN_TAB:AddGroupbox({
					Name = aq.Name,
					Side = ar == "Left" and 1 or 2,
					RegistryName = aq.LayoutRegistryKey,
				})
				local au = Q(aq)
				if au and at.TitleLabel then
					v:AddToolTip(au, at.TitleLabel)
				end
				local av = at.Container.Parent.Parent
				av.Visible = as.SELECTED == self
				local aw = _sm({ Name = aq.Name, Side = ar, BOX = at, OUTER = av, Tab = self, ParentTab = as }, an)
				self.SECTIONS[#self.SECTIONS + 1] = aw
				return aw
			end
			function ao:_select(aq)
				local ar = self.SUBTAB_BY_NAME[aq]
				if not ar or ar.HIDDEN or ar.MODE_HIDDEN then
					return
				end
				self.SELECTED = ar
				for _, as in _ip(self.SUBTABS) do
					local at = (as == ar)
					if as.BUTTON then
						local au = at and "SurfaceColor" or "BackgroundColor"
						local av = at and "FontColor" or "MutedFontColor"
						as.BUTTON.BackgroundColor3 = v[au]
						as.BUTTON.TextColor3 = v[av]
						if v.RegistryMap[as.BUTTON] then
							v.RegistryMap[as.BUTTON].Properties.BackgroundColor3 = au
							v.RegistryMap[as.BUTTON].Properties.TextColor3 = av
						end
						if as.UNDERLINE then
							as.UNDERLINE.Visible = at
						end
					end
					for _, au in _ip(as.SECTIONS) do
						au.OUTER.Visible = at
							and not as.HIDDEN
							and not as.MODE_HIDDEN
							and not au.LayoutHidden
							and not au.SubHidden
					end
				end
			end
			function ao:AddSubTab(aq, ar)
				assert(type(aq) == "string" and aq ~= "", "AddSubTab requires a name")
				assert(not self.SUBTAB_BY_NAME[aq], "Duplicate subtab: " .. aq)
				local as = _sm({ Name = aq, PARENT = self, DEVELOPER_ONLY = ar == _T, SECTIONS = {} }, ap)
				self.SUBTABS[#self.SUBTABS + 1] = as
				self.SUBTAB_BY_NAME[aq] = as
				if not self.NAVIGATION then
					self.SELECTED = as
					local at = v:Create(
						"ScrollingFrame",
						{
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Position = _uo(7, 6),
							Size = _un(1, -14, 0, 30),
							CanvasSize = _uo(0, 0),
							AutomaticCanvasSize = Enum.AutomaticSize.X,
							ScrollingDirection = Enum.ScrollingDirection.X,
							ScrollBarThickness = 2,
							ZIndex = 5,
							Parent = self.LIN_TAB.Frame,
						}
					)
					v:Create(
						"UIListLayout",
						{
							FillDirection = Enum.FillDirection.Horizontal,
							Padding = UDim.new(0, 5),
							SortOrder = Enum.SortOrder.LayoutOrder,
							Parent = at,
						}
					)
					self.NAVIGATION = at
					for _, au in _ip({ self.LIN_TAB.LeftSide, self.LIN_TAB.RightSide }) do
						au.Position = au.Position + _uo(0, 34)
						au.Size = au.Size - _uo(0, 34)
					end
				end
				local at = v:GetTextBounds(aq, v.FontMedium, 12) + 22
				local au = v:Create(
					"TextButton",
					{
						Text = aq,
						TextSize = 12,
						Font = v.FontMedium,
						AutoButtonColor = _F,
						TextColor3 = v.MutedFontColor,
						BackgroundColor3 = v.BackgroundColor,
						BorderSizePixel = 0,
						Size = _uo(_mx(66, at), 26),
						LayoutOrder = #self.SUBTABS,
						ZIndex = 6,
						Parent = self.NAVIGATION,
					}
				)
				v:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = au })
				local av = v:Create(
					"UIStroke",
					{ Color = v.OutlineColor, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = au }
				)
				v:AddToRegistry(av, { Color = "OutlineColor" })
				local aw = v:Create(
					"Frame",
					{
						AnchorPoint = _v2(0.5, 1),
						BackgroundColor3 = v.AccentColor,
						BorderSizePixel = 0,
						Position = _un(0.5, 0, 1, 0),
						Size = _un(1, -10, 0, 2),
						Visible = _F,
						ZIndex = 7,
						Parent = au,
					}
				)
				v:AddToRegistry(aw, { BackgroundColor3 = "AccentColor" })
				v:AddToRegistry(au, { TextColor3 = "MutedFontColor", BackgroundColor3 = "BackgroundColor" })
				as.BUTTON = au
				as.UNDERLINE = aw
				v:GiveSignal(au.MouseButton1Click:Connect(function()
					self:_select(aq)
				end))
				self:_select(self.SELECTED.Name)
				return as
			end
			function ao:AddSection(aq)
				local ar = self.SUBTABS[1] or self:AddSubTab("Main")
				return ar:AddSection(aq)
			end
			local aq = ab()
			function aq:AddTab(ar, as)
				assert(type(ar) == "string" and ar ~= "", "AddTab requires a name")
				local at = _sm(
					{
						Name = ar,
						DEVELOPER_ONLY = as == _T,
						LIN_TAB = self.LIN_WINDOW:AddTab(ar),
						SUBTABS = {},
						SUBTAB_BY_NAME = {},
						COUNTS = { Left = 0, Right = 0 },
					},
					ao
				)
				self.TABS[#self.TABS + 1] = at
				return at
			end
			function F:CreateWindow(ar)
				ar = ar or {}
				assert(not self.Window, "KatalystUI window already created")
				local as = _ts(ar.Title or "KATALYST")
				for _, at in _ip({ ar.FooterStatus }) do
					if type(at) == "string" and at ~= "" then
						as = as .. "  ·  " .. at
					end
				end
				local at = _tf(ar.Size) == "UDim2" and ar.Size.X.Offset or z
				local au = v:CreateWindow({
					Title = as,
					Size = _uo(at, A),
					Center = _T,
					AutoShow = _F,
					TabPadding = 4,
					MenuFadeTime = 0.15,
				})
				local _showModes = ar.ShowModes == _T
				au.TitleLabel.Size = _un(1, _showModes and -496 or -340, 0, 36)
				au.TitleLabel.TextSize = 13
				au.TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
				self._baseTitleText = as
				local av = v:Create(
					"TextLabel",
					{
						BackgroundTransparency = 1,
						Position = _un(1, _showModes and -478 or -322, 0, 8),
						Size = _uo(116, 24),
						Text = ar.FooterText or "",
						TextSize = 12,
						Font = v.Font,
						TextColor3 = v.MutedFontColor,
						TextXAlignment = Enum.TextXAlignment.Right,
						ZIndex = 2,
						Parent = au.Header,
					}
				)
				v:AddToRegistry(av, { TextColor3 = "MutedFontColor" })
				self._headerMetaLabel = av
				self._headerFooterText = ar.FooterText or "Katalyst archive (unsupported)"
				local aw = v:Create(
					"Frame",
					{
						Name = "LoadModeBar",
						BackgroundTransparency = 1,
						Position = _un(1, -354, 0, 9),
						Size = _uo(148, 22),
						Visible = _showModes,
						ZIndex = 20,
						Parent = au.Header,
					}
				)
				v:Create(
					"UIListLayout",
					{
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Right,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						Padding = UDim.new(0, 4),
						SortOrder = Enum.SortOrder.LayoutOrder,
						Parent = aw,
					}
				)
				self._modeButtons = {}
				for ax, ay in _ip({ "Chime", "PvP", "PvE" }) do
					local az = v:Create(
						"TextButton",
						{
							Name = "Mode_" .. ay,
							Text = ay,
							Font = v.FontMedium,
							TextSize = 11,
							AutoButtonColor = _F,
							BackgroundColor3 = v.BackgroundColor,
							TextColor3 = v.MutedFontColor,
							BorderSizePixel = 0,
							Size = _uo(ay == "Chime" and 52 or 44, 22),
							LayoutOrder = ax,
							ZIndex = 21,
							Parent = aw,
						}
					)
					v:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = az })
					local aA = v:Create(
						"UIStroke",
						{ Color = v.OutlineColor, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = az }
					)
					v:AddToRegistry(az, { BackgroundColor3 = "BackgroundColor", TextColor3 = "MutedFontColor" })
					v:AddToRegistry(aA, { Color = "OutlineColor" })
					self._modeButtons[ay] = { button = az, stroke = aA }
					v:GiveSignal(az.MouseButton1Click:Connect(function()
						if self._onModeSelect then
							self._onModeSelect(ay)
						end
					end))
				end
				v.ToggleKeybind = { Type = "KeyPicker", Value = "None" }
				v._onToggle = function(open)
					self._shown = open == _T
					self._visible = open == _T
				end
				local ax = _iw("UIScale")
				ax.Scale = self._scale
				ax.Parent = au.Holder
				self._ui_scale = ax
				self.Window = _sm({ LIN_WINDOW = au, TABS = {} }, aq)
				return self.Window
			end
			function F:InstallLayoutEditor(ar, as, at)
				local au = self.Window
				local av = au.LIN_WINDOW
				local aw, ax, ay, az, aA
				local aB, aC, aD, aE = {}, {}, {}, {}
				local aF, aG = {}, {}
				local aH = {}
				local aI, aJ, aK
				local aL, aM, aN, aO
				local aP = "Katalyst/Backgrounds"
				local aQ, aR, aS
				local aT = 0
				local aU = "Drop a PNG, JPG, WebM or MP4 into workspace/" .. aP .. "."
				local aV = aU
				local aW = _sm({}, { __mode = "k" })
				local aX = _sm({}, { __mode = "k" })
				local aY = " / "
				local function aZ()
					if type(l.MenuLayoutProfile) ~= "table" then
						l.MenuLayoutProfile = {}
					end
					local p = l.MenuLayoutProfile
					for _, a0 in _ip({ "tabs", "custom", "moves", "hidden", "sides", "pages" }) do
						if type(p[a0]) ~= "table" then
							p[a0] = {}
						end
					end
					return p
				end
				local function a0(a1)
					local a2 = {}
					for a3 in _pr(a1) do
						a2[#a2 + 1] = a3
					end
					table.sort(a2)
					return a2
				end
				local function a1(p)
					return p.PARENT.Name .. aY .. p.Name
				end
				local function a2(a3)
					local a4 = a3.BOX.Container
					local a5 = a4:GetChildren()
					local a6 = {}
					for i, a7 in _ip(a5) do
						a6[a7] = i
					end
					table.sort(a5, function(a, b)
						local x = a:IsA("GuiObject") and a.LayoutOrder or 0
						local y = b:IsA("GuiObject") and b.LayoutOrder or 0
						if x == y then
							return a6[a] < a6[b]
						end
						return x < y
					end)
					for i, a7 in _ip(a5) do
						if a7:IsA("GuiObject") and not aW[a7] then
							aW[a7] = i
							a7.LayoutOrder = i
						end
					end
				end
				local function a3()
					table.clear(aB)
					table.clear(aC)
					for _, a4 in _ip(au.TABS) do
						for _, p in _ip(a4.SUBTABS) do
							if not a4.DEVELOPER_ONLY and not p.DEVELOPER_ONLY then
								local a5 = a1(p)
								aB[a5] = p
								for _, a6 in _ip(p.SECTIONS) do
									if a6 ~= aw and not a6.LayoutEditor then
										if not a6.LayoutId then
											local a7 = a5 .. aY .. a6.Name
											local id, n = a7, 1
											while aC[id] do
												n = n + 1
												id = a7 .. " (" .. n .. ")"
											end
											a6.LayoutId = id
										end
										aC[a6.LayoutId] = a6
									end
								end
							end
						end
					end
					for _, a4 in _ip(L) do
						local c, a5 = a4.control, a4.section
						if
							not aG[a4]
							and c ~= ax
							and a5.LayoutId
							and aC[a5.LayoutId] == a5
							and not a5.LayoutCustom
							and c.ELEMENTS
							and #c.ELEMENTS > 0
						then
							local a6 = a5.LayoutId .. aY .. a4.label
							local id, n = a6, 1
							while aD[id] do
								n = n + 1
								id = a6 .. " (" .. n .. ")"
							end
							aD[id] = { item = a4, home = a5, text = a4.text, label = a4.label }
							aG[a4] = _T
						end
					end
				end
				local function a4(a5, a6, a7)
					local a8 = a5.item
					local c, a9 = a8.control, a8.section
					if not a5.captured then
						a2(a5.home)
						a5.captured = _T
					end
					for i, a_ in _ip(c.ELEMENTS) do
						a_.Parent = a6.BOX.Container
						a_.LayoutOrder = a7 and a7 + i or aW[a_] or i
					end
					if c.Frame == a9.BOX.Container then
						c.Frame = a6.BOX.Container
					end
					c.SECTION, a8.section = a6, a6
					a8.text = a6 == a5.home and a5.text or _slw(a6.LayoutId) .. " " .. a5.text
					a9.BOX:Resize()
					if a9 ~= a6 then
						a6.BOX:Resize()
					end
				end
				local function a5(p)
					local a6, a7, a8 = {}, {}, {}
					for _, t in _ip(au.TABS) do
						a8[t.Name] = t
					end
					for _, a9 in _ip(p.tabs) do
						if a8[a9] and not a7[a9] then
							a6[#a6 + 1] = a9
							a7[a9] = _T
						end
					end
					for _, t in _ip(au.TABS) do
						if not a7[t.Name] then
							a6[#a6 + 1] = t.Name
						end
					end
					return a6, a8
				end
				local function a6(a7, p)
					local a8, a9 = {}, {}
					local a_ = p.pages[a7.Name]
					if type(a_) == "table" then
						for _, ba in _ip(a_) do
							if a7.SUBTAB_BY_NAME[ba] and not a9[ba] then
								a8[#a8 + 1] = ba
								a9[ba] = _T
							end
						end
					end
					for _, ba in _ip(a7.SUBTABS) do
						if not a9[ba.Name] then
							a8[#a8 + 1] = ba.Name
						end
					end
					return a8
				end
				local function a7(a8)
					return type(a8) == "string" and #a8 > 0 and #a8 <= 48 and not a8:find("[/%c]")
				end
				local function a8(a9)
					if type(a9) ~= "string" or #a9 > 2048 then
						return nil
					end
					local a_ = {}
					for ba in a9:gmatch("[^,%s]+") do
						local id = ba:match("^%d+$") or ba:match("^rbxassetid://(%d+)$")
						if not id or #id > 20 or #a_ >= 60 then
							return nil
						end
						a_[#a_ + 1] = id
					end
					return #a_ > 0 and a_ or nil
				end
				local function a9()
					if aM then
						task.cancel(aM)
						aM = nil
					end
				end
				local function a_()
					if aS then
						task.cancel(aS)
						aS = nil
					end
				end
				local function ba(bb)
					aV = bb
					if aR then
						aR:SetText(bb)
					end
				end
				local function bb(bc)
					if type(listfiles) ~= "function" then
						return nil, "This runtime cannot list workspace backgrounds."
					end
					for _, bd in _ip({ "Katalyst", aP }) do
						local be = _F
						if type(isfolder) == "function" then
							local ok, bf = _pc(isfolder, bd)
							be = ok and bf
						end
						if not be and type(makefolder) == "function" then
							_pc(makefolder, bd)
						end
					end
					if type(getcustomasset) ~= "function" then
						return nil, "Local media is unavailable in this runtime."
					end
					local ok, bd = _pc(listfiles, aP)
					if not ok or type(bd) ~= "table" then
						return nil, "Could not open workspace/" .. aP .. "."
					end
					local be = { png = "Image", jpg = "Image", jpeg = "Image", webm = "Video", mp4 = "Video" }
					local bf = {}
					for _, bh in _ip(bd) do
						if type(bh) == "string" then
							local bi = bh:gsub("\\", "/")
							local bj, bk = bi:match("^(.*)/([^/]+)$")
							bk = bk or bi
							if
								(not bj or ("/" .. bj:lower()):sub(-#aP - 1) == "/" .. aP:lower())
								and not bk:find("[/:%c]")
							then
								local bl, bm = bk:lower():match("^(.+)%.([a-z0-9]+)$")
								if be[bm] then
									bf[#bf + 1] = { name = bk, kind = be[bm], preferred = bl == "background" }
								end
							end
						end
					end
					table.sort(bf, function(a, b)
						if a.preferred ~= b.preferred then
							return a.preferred
						end
						if a.name:lower() == b.name:lower() then
							return a.name < b.name
						end
						return a.name:lower() < b.name:lower()
					end)
					for _, bh in _ip(bf) do
						local bi = aP .. "/" .. bh.name
						local bj = _T
						if type(isfile) == "function" then
							local bk, bl = _pc(isfile, bi)
							bj = bk and bl
						end
						if bj then
							local bk, bl = _pc(getcustomasset, bi)
							if bk and type(bl) == "string" and bl ~= "" then
								return { kind = bh.kind, uri = bl, version = bc, name = bh.name },
									"Selected workspace/" .. bi .. "."
							end
						end
					end
					return nil, #bf == 0 and aU or "Could not open the media in workspace/" .. aP .. "."
				end
				local function bc(p)
					local bd = p.background
					local be = type(bd) == "table" and a8(bd.id)
					local bf = be
						and (
							(#be == 1 and (bd.kind == "Image" or bd.kind == "Video"))
							or (#be > 1 and bd.kind == "Animated images")
						)
					local bh = bf and _mc(_tn(bd.fps) or 8, 1, 24) or 8
					local bi = bf and bd.kind .. _tcc(be, ",") .. "/" .. _ts(bh) or ""
					local bj = p.useWorkspaceBackground ~= _F and aQ
					if bj then
						bi, bf = "workspace:" .. bj.version, _T
					end
					if bi ~= aJ then
						a9()
						a_()
						aL = nil
						if aI then
							aI:Destroy()
							aI = nil
						end
						aJ = bi
						if bf then
							local bk = (bj and bj.kind or bd.kind) == "Video"
							local bl = bj and bj.uri or "rbxassetid://" .. be[1]
							aI = _iw(bk and "VideoFrame" or "ImageLabel")
							aI.Name = "LayoutBackground"
							aI.BackgroundTransparency = 1
							aI.BorderSizePixel = 0
							aI.Position = av.LayoutSurface.Position
							aI.Size = av.LayoutSurface.Size
							aI.ZIndex = 1
							local bm = bk and "Video" or "Image"
							if bj then
								local bn = _pc(function()
									aI[bm] = bl
								end)
								if not bn then
									aQ = nil
									ba("Could not display " .. bj.name .. ". Try another file.")
									return bc(p)
								end
							else
								aI[bm] = bl
							end
							if bk then
								aI.Looped = _T
								aI.Volume = 0
							else
								aI.ScaleType = Enum.ScaleType.Crop
								if not bj and #be > 1 then
									aL, aN, aO = be, 1, bh
								end
							end
							aI.Parent = av.LayoutSurface.Parent
							if bk then
								aI.Loaded:Connect(aK)
							elseif bj then
								aI:GetPropertyChangedSignal("IsLoaded"):Connect(aK)
							end
							aK()
						end
					end
					if not bf then
						for bk, bl in _pr(aX) do
							if bk.Parent then
								bk.BackgroundTransparency = bl
							end
						end
						table.clear(aX)
						return
					end
					local function bk(bl, bm)
						if aX[bl] == nil then
							aX[bl] = bl.BackgroundTransparency
							bl.BackgroundTransparency = _mx(bl.BackgroundTransparency, bm)
						end
					end
					bk(av.LayoutSurface, 0.82)
					for _, bl in _ip(au.TABS) do
						for _, bm in _ip(bl.SUBTABS) do
							for _, bn in _ip(bm.SECTIONS) do
								bk(bn.OUTER, 0.85)
								bk(bn.BOX.Container.Parent, 0.65)
							end
						end
					end
				end
				aK = function()
					local bd = not self._destroyed and av.Holder.Visible and v.ScreenGui.Enabled
					if not bd then
						a9()
					end
					if not aI then
						return
					end
					if aQ and aJ == "workspace:" .. aQ.version then
						if not bd or aI.IsLoaded then
							a_()
						elseif not aS then
							local be = aQ
							aS = _tkd(20, function()
								aS = nil
								if be ~= aQ or self._destroyed or not aI or aI.IsLoaded then
									return
								end
								aQ = nil
								ba(
									"Could not display "
										.. be.name
										.. ". Try a PNG, JPG or WebM, then reload the folder."
								)
								bc(type(l.MenuLayoutProfile) == "table" and l.MenuLayoutProfile or {})
							end)
						end
					end
					if aI:IsA("VideoFrame") then
						if bd and not aI.Playing then
							aI:Play()
						elseif not bd and aI.Playing then
							aI:Pause()
						end
					elseif bd and aL and not aM then
						aM = _tkd(1 / aO, function()
							aM = nil
							if self._destroyed or not aI or not aI.Parent or not aL then
								return
							end
							aN = aN % #aL + 1
							aI.Image = "rbxassetid://" .. aL[aN]
							aK()
						end)
					end
				end
				av.Holder.Destroying:Connect(a9)
				av.Holder.Destroying:Connect(function()
					aT = aT + 1
					a_()
				end)
				v:GiveSignal(av.Holder:GetPropertyChangedSignal("Visible"):Connect(aK))
				v:GiveSignal(v.ScreenGui:GetPropertyChangedSignal("Enabled"):Connect(aK))
				local function bd()
					aT = aT + 1
					local be = aT
					task.defer(function()
						if self._destroyed or aT ~= be then
							return
						end
						local p = type(l.MenuLayoutProfile) == "table" and l.MenuLayoutProfile or {}
						if p.useWorkspaceBackground == _F then
							return
						end
						local bf, bh = bb(be)
						if self._destroyed or aT ~= be then
							return
						end
						p = type(l.MenuLayoutProfile) == "table" and l.MenuLayoutProfile or {}
						if p.useWorkspaceBackground == _F then
							return
						end
						local bi = aQ or bf
						aQ = bf
						ba(bh)
						if bi then
							bc(p)
						end
					end)
				end
				local function be()
					local p = aZ()
					a3()
					local bf = {}
					for _, bh in _ip(p.custom) do
						if type(bh) == "table" and aB[bh.page] and a7(bh.name) then
							local id = bh.page .. aY .. bh.name
							if not aC[id] and not (aB[bh.page] == as and bh.name == "Layout editor") then
								local bi = aB[bh.page]:AddSection({
									Name = bh.name,
									LayoutRegistryKey = "Layout:" .. id,
									Side = bh.side == "Right" and "Right" or "Left",
								})
								bi.LayoutId, bi.LayoutCustom = id, _T
								aE[id], aC[id] = bi, bi
							end
							if aE[id] then
								bf[id] = _T
							end
						end
					end
					local bh, bi = a5(p)
					for i, bj in _ip(bh) do
						local bk = bi[bj]
						bk.LIN_TAB.Button.LayoutOrder = i
						for j, bl in _ip(a6(bk, p)) do
							bk.SUBTAB_BY_NAME[bl].BUTTON.LayoutOrder = j
						end
					end
					local bj, bk, bl = {}, {}, {}
					for _, bm in _ip(p.moves) do
						if type(bm) == "table" then
							local bn, bo = aD[bm.feature], aC[bm.to]
							if bn and bo and (not bo.LayoutCustom or bf[bm.to]) and not bj[bn] then
								local bp = bm.top == _T and bl or bk
								local bq = bp[bo] or (bm.top == _T and -100000 or 100000)
								bj[bn] = { target = bo, order = bq }
								bp[bo] = bq + #bn.item.control.ELEMENTS
							end
						end
					end
					for bm in _pr(aF) do
						if not bj[bm] then
							a4(bm, bm.home)
						end
					end
					for bm, bn in _pr(bj) do
						local bo = aF[bm]
						if not bo or bo.target ~= bn.target or bo.order ~= bn.order then
							a4(bm, bn.target, bn.order)
						end
					end
					aF = bj
					for id, bm in _pr(aE) do
						if not bf[id] then
							local bn = bm.Tab.SECTIONS
							local i = _tfd(bn, bm)
							if i then
								_trm(bn, i)
							end
							local bo = bm.ParentTab.LIN_TAB.Groupboxes
							bo["Layout:" .. id] = nil
							bm.OUTER:Destroy()
							aE[id], aC[id] = nil, nil
						end
					end
					for id, bm in _pr(aC) do
						local bn = p.sides[id]
						if bn ~= "Right" and bn ~= "Left" then
							bn = bm.Side
						end
						local bo = bm.ParentTab
						local bp = bn == "Right" and bo.LIN_TAB.RightSide or bo.LIN_TAB.LeftSide
						if bm.OUTER.Parent ~= bp then
							bm.OUTER.Parent = bp
						end
						bm.LayoutHidden = bm ~= at and p.hidden[id] == _T
						bm.OUTER.Visible = bo.SELECTED == bm.Tab
							and not bm.Tab.HIDDEN
							and not bm.Tab.MODE_HIDDEN
							and not bm.LayoutHidden
							and not bm.SubHidden
					end
					bc(p)
					if self.RefreshSearch then
						self.RefreshSearch()
					end
				end
				local function bf(bh)
					if ay then
						ay:SetText(bh)
					end
				end
				local function bh(bi)
					be()
					if az then
						az()
					end
					G.queueConfigSave()
					bf(bi)
				end
				local bi = {}
				local function bj()
					for _, bk in _ip(bi) do
						bk:Disconnect()
					end
					table.clear(bi)
				end
				local function bk()
					bj()
					local bl
					local function bm(bn, bo, bp)
						bi[#bi + 1] = bn.InputBegan:Connect(function(bq)
							local br = bq.UserInputType
							if br == Enum.UserInputType.MouseButton1 or br == Enum.UserInputType.Touch then
								bl = {
									input = bq,
									point = bq.Position,
									name = bo,
									tab = bp,
									center = bn.AbsolutePosition.X + bn.AbsoluteSize.X / 2,
									height = bn.AbsoluteSize.Y,
								}
							end
						end)
					end
					for _, bn in _ip(au.TABS) do
						bm(bn.LIN_TAB.Button, bn.Name)
						for _, bo in _ip(bn.SUBTABS) do
							bm(bo.BUTTON, bo.Name, bn)
						end
					end
					local bn = game:GetService("UserInputService")
					bi[#bi + 1] = bn.InputEnded:Connect(function(bo)
						if not bl or bo.UserInputType ~= bl.input.UserInputType then
							return
						end
						if bo.UserInputType == Enum.UserInputType.Touch and bl.input ~= bo then
							return
						end
						local bp = bl
						bl = nil
						local bq = bo.Position - bp.point
						if
							not av.Holder.Visible
							or not v.ScreenGui.Enabled
							or _ma(bq.X) < 8
							or _ma(bq.Y) > bp.height + 12
						then
							return
						end
						local x, p = bp.center + bq.X, aZ()
						local br, bs
						if bp.tab then
							br = a6(bp.tab, p)
						else
							br, bs = a5(p)
						end
						local bt = _tfd(br, bp.name)
						if not bt then
							return
						end
						for i, bu in _ip(br) do
							local bv = bp.tab and bp.tab.SUBTAB_BY_NAME[bu].BUTTON or bs[bu].LIN_TAB.Button
							if
								i ~= bt
								and bv.Visible
								and x >= bv.AbsolutePosition.X
								and x <= bv.AbsolutePosition.X + bv.AbsoluteSize.X
							then
								_trm(br, bt)
								_tin(br, i, bp.name)
								if bp.tab then
									p.pages[bp.tab.Name] = br
								else
									p.tabs = br
								end
								bh("Order saved.")
								break
							end
						end
					end)
				end
				av.Holder.Destroying:Connect(bj)
				local function bl()
					be()
					aw = as:AddSection({ Name = "Layout editor", Side = "Right" })
					aw.LayoutEditor = _T
					local bm = _F
					local bn = "(none)"
					local bo, bp = {}, "Tabs"
					local bq
					local function br(bs, bt)
						local c = aw[bs](aw, bt)
						bo[#bo + 1] = { control = c, categories = bp }
						return c
					end
					local function bs()
						if not bq then
							return
						end
						for _, bt in _ip(bo) do
							bt.control:SetVisible(bt.categories:find(bq:GetValue(), 1, _T) ~= nil)
						end
					end
					bq =
						aw:AddDropdown({ Name = "Edit", Options = { "Tabs", "Sections", "Features", "Background" }, Callback = bs })
					local function bt(bu, bv, bw)
						aH[bu] = br("AddDropdown", {
							Name = bv,
							Options = { bn },
							Callback = function()
								if not bm and bw and az then
									az()
								end
							end,
						})
						return aH[bu]
					end
					local function bu(bv)
						return aH[bv]:GetValue()
					end
					local function bv(bw, bx)
						aH[bw]:SetOptions(#bx > 0 and bx or { bn })
					end
					local function bw(bx, by)
						br("AddButton", { Name = bx, Callback = by })
					end
					ay = aw:AddLabel(
						"Drag tab or page buttons left and right while editing. Changes save automatically."
					)
					bt("tab", "Tab")
					local function bx(by)
						local p = aZ()
						local bz, bA = a5(p)
						local i = _tfd(bz, bu("tab"))
						if not i then
							return
						end
						local bB = i + by
						while bz[bB] and not bA[bz[bB]].LIN_TAB.Button.Visible do
							bB = bB + by
						end
						if bz[bB] then
							bz[i], bz[bB] = bz[bB], bz[i]
							p.tabs = bz
							bh("Tab order saved.")
						end
					end
					bw("Move tab left", function()
						bx(-1)
					end)
					bw("Move tab right", function()
						bx(1)
					end)
					bp = "Tabs Sections Features"
					bt("page", "Page", _T)
					bp = "Tabs"
					local function by(bz)
						local pg = aB[bu("page")]
						if not pg then
							return
						end
						local p = aZ()
						local bA = a6(pg.PARENT, p)
						local i = _tfd(bA, pg.Name)
						if i and bA[i + bz] then
							bA[i], bA[i + bz] = bA[i + bz], bA[i]
							p.pages[pg.PARENT.Name] = bA
							bh("Page order saved.")
						end
					end
					bw("Move page left", function()
						by(-1)
					end)
					bw("Move page right", function()
						by(1)
					end)
					bp = "Sections Features"
					bt("section", "Section on this page", _T)
					bp = "Features"
					bt("feature", "Feature in this section")
					local bz = br("AddTextbox", {
						Name = "Find destination",
						Placeholder = "Tab, page or section",
						Callback = function()
							if not bm and az then
								az()
							end
						end,
					})
					bt("destination", "Move feature to")
					local bA = br("AddDropdown", { Name = "Place feature", Options = { "At the end", "At the top" } })
					local bB = {}
					local function bC(bD)
						local bE = aZ().moves
						for i = #bE, 1, -1 do
							if type(bE[i]) == "table" and bE[i].feature == bD then
								_trm(bE, i)
							end
						end
						return bE
					end
					bw("Move selected feature", function()
						local bD, bE = bB[bu("feature")], bu("destination")
						if not bD or not aC[bE] then
							return bf("Choose a feature and a destination.")
						end
						local bF = bC(bD)
						local bG = bA:GetValue() == "At the top"
						_tin(bF, bG and 1 or #bF + 1, { feature = bD, to = bE, top = bG })
						bh("Moved to " .. bE .. ".")
					end)
					bw("Return feature to original section", function()
						local bD = bB[bu("feature")]
						if not bD then
							return
						end
						bC(bD)
						bh("Feature returned to its original position.")
					end)
					local function bD()
						return aC[bu("page") .. aY .. bu("section")]
					end
					bp = "Sections"
					local bE = br("AddTextbox", { Name = "New section name", Placeholder = "My favorites" })
					local bF = br("AddDropdown", { Name = "Column", Options = { "Left", "Right" } })
					bw("Create section on selected page", function()
						local bG = bu("page")
						local bH = _ts(bE:GetValue()):match("^%s*(.-)%s*$")
						if not aB[bG] or not a7(bH) then
							return bf("Choose a page and enter a name of 1–48 characters without slashes.")
						end
						local id = bG .. aY .. bH
						if aC[id] or (aB[bG] == as and bH == "Layout editor") then
							return bf("That page already has a section with this name.")
						end
						local bI = aZ().custom
						bI[#bI + 1] = { page = bG, name = bH, side = bF:GetValue() }
						bh("Section created.")
						aH.section:SetValue(bH)
					end)
					bw("Apply column to selected section", function()
						local bG = bD()
						if not bG then
							return
						end
						aZ().sides[bG.LayoutId] = bF:GetValue()
						bh("Column saved.")
					end)
					bw("Remove or restore selected section", function()
						local bG = bD()
						if not bG then
							return
						end
						if bG == at then
							return bf("Keep Appearance available to reopen the editor.")
						end
						local p, id = aZ(), bG.LayoutId
						if bG.LayoutCustom then
							for i = #p.custom, 1, -1 do
								local s = p.custom[i]
								if type(s) == "table" and s.page == bu("page") and s.name == bG.Name then
									_trm(p.custom, i)
								end
							end
							for i = #p.moves, 1, -1 do
								if type(p.moves[i]) == "table" and p.moves[i].to == id then
									_trm(p.moves, i)
								end
							end
							p.hidden[id], p.sides[id] = nil, nil
							bh("Custom section removed. Its features returned home.")
						else
							p.hidden[id] = not p.hidden[id] or nil
							bh(
								p.hidden[id] and "Section removed from view. Press again to restore it."
									or "Section restored."
							)
						end
					end)
					bp = "Background"
					aR = br("AddLabel", aV)
					bw("Use or reload workspace folder", function()
						aZ().useWorkspaceBackground = _T
						G.queueConfigSave()
						bd()
					end)
					local function bG()
						aT = aT + 1
						aQ = nil
						aZ().useWorkspaceBackground = _F
						ba("Workspace background is off. " .. aU)
					end
					if aZ().useWorkspaceBackground == _F then
						ba("Workspace background is off. " .. aU)
					end
					local bg = aZ().background
					local bH = br(
						"AddDropdown",
						{
							Name = "Background type",
							Options = { "Image", "Video", "Animated images" },
							Default = type(bg) == "table" and bg.kind or "Image",
						}
					)
					local bI = br(
						"AddTextbox",
						{
							Name = "Background asset IDs",
							Placeholder = "One asset ID, or image IDs separated by commas",
							Default = type(bg) == "table" and _ts(bg.id or "") or "",
						}
					)
					local bJ = br(
						"AddSlider",
						{
							Name = "Animated images FPS",
							Min = 1,
							Max = 24,
							Increment = 1,
							Default = type(bg) == "table" and _tn(bg.fps) or 8,
						}
					)
					bw("Apply background", function()
						local bK = a8(bI:GetValue())
						if bH:GetValue() == "Animated images" then
							if not bK or #bK < 2 then
								return bf("Enter 2–60 Roblox image IDs in playback order.")
							end
						elseif not bK or #bK ~= 1 then
							return bf("Enter one Roblox image or video asset ID.")
						end
						bG()
						aZ().background = { kind = bH:GetValue(), id = _tcc(bK, ","), fps = bJ:GetValue() }
						bh("Background set. The asset must be available in this experience.")
					end)
					bw("Clear background", function()
						bG()
						aZ().background = nil
						bI:SetValue("")
						bh("Background cleared.")
					end)
					bp = "Tabs Sections Features Background"
					local bK = 0
					bw("Reset entire layout", function()
						if os.clock() > bK or bK == 0 then
							bK = os.clock() + 5
							return bf("Press Reset again within five seconds to restore the original layout.")
						end
						bK = 0
						bG()
						l.MenuLayoutProfile = { useWorkspaceBackground = _F }
						bI:SetValue("")
						bH:SetValue("Image")
						bh("Original layout restored.")
					end)
					az = function()
						bm = _T
						local bL, bM = a5(aZ())
						local bN = {}
						for _, bO in _ip(bL) do
							if bM[bO].LIN_TAB.Button.Visible then
								bN[#bN + 1] = bO
							end
						end
						bv("tab", bN)
						bv("page", a0(aB))
						local pg = aB[bu("page")]
						local bO = bu("page") .. aY
						local bP, bQ = {}, {}
						local bR = _ts(bz:GetValue() or ""):lower()
						for _, id in _ip(a0(aC)) do
							local bS = aC[id]
							if bS.Tab == pg then
								bP[#bP + 1] = id:sub(#bO + 1)
							end
							if not bS.LayoutHidden and id:lower():find(bR, 1, _T) then
								bQ[#bQ + 1] = id
							end
						end
						bv("section", bP)
						table.clear(bB)
						local bS = bD()
						for _, bT in _ip(a0(aD)) do
							local bU = aD[bT]
							if bU.item.section == bS then
								local bV = bU.label
								if bB[bV] then
									bV = bT
								end
								bB[bV] = bT
							end
						end
						bv("feature", a0(bB))
						bv("destination", bQ)
						bm = _F
					end
					az()
					bs()
				end
				ax = at:AddToggle({
					Name = "Edit Menu Layout",
					Default = _F,
					LocalLayoutOnly = _T,
					Callback = function(on)
						aA = on == _T
						if aA and not aw then
							bl()
						elseif aA then
							be()
							az()
						end
						if aA then
							bk()
						else
							bj()
						end
						if aw then
							aw.LayoutHidden = not aA
							aw.OUTER.Visible = aA and as.PARENT.SELECTED == as
						end
					end,
				})
				ar:trackReconciler(function()
					if
						aA
						or next(aF)
						or next(aE)
						or aJ ~= nil
						or (type(l.MenuLayoutProfile) == "table" and next(l.MenuLayoutProfile))
					then
						be()
						if az then
							az()
						end
					end
				end)
				bd()
			end
			function F:IsSectionAvailable(ar)
				if not ar or ar.LayoutHidden or ar.SubHidden then
					return _F
				end
				local as = ar
				while as do
					if as._subHidden then
						return _F
					end
					as = as._parentSub
				end
				if ar.Tab.HIDDEN or ar.Tab.MODE_HIDDEN or ar.ParentTab.MODE_HIDDEN then
					return _F
				end
				return l.DeveloperMode == _T or not (ar.Tab.DEVELOPER_ONLY or ar.ParentTab.DEVELOPER_ONLY)
			end
			function F:UpdateModeHeader(ar, as)
				if self._modeButtons then
					for at, au in _pr(self._modeButtons) do
						local av = (ar == at)
						local aw = av and "AccentColorDark" or "BackgroundColor"
						local ax = av and "FontColor" or "MutedFontColor"
						local ay = av and "AccentColor" or "OutlineColor"
						au.button.BackgroundColor3 = v[aw]
						au.button.TextColor3 = v[ax]
						au.stroke.Color = v[ay]
						if v.RegistryMap[au.button] then
							v.RegistryMap[au.button].Properties.BackgroundColor3 = aw
							v.RegistryMap[au.button].Properties.TextColor3 = ax
						end
						if v.RegistryMap[au.stroke] then
							v.RegistryMap[au.stroke].Properties.Color = ay
						end
					end
				end
				if as ~= nil then
					self._lastBootMs = as
				end
				if self._headerMetaLabel then
					local at = self._lastBootMs and _sf("%dms", _mx(1, _mf(self._lastBootMs + 0.5))) or nil
					self._headerMetaLabel.Text = at and (at .. "  ·  " .. (ar or "Full")) or self._headerFooterText
				end
			end
			function F:UpdateSafeModeHeader(ar)
				if self._safeModeStatusUpdater then
					_pc(self._safeModeStatusUpdater, ar == _T)
				end
			end
			function F:BuildDirectory()
				local ar = self.Window.LIN_WINDOW
				local as = v:Create(
					"TextBox",
					{
						Name = "FeatureSearch",
						PlaceholderText = "Search...",
						Text = "",
						ClearTextOnFocus = _F,
						Position = _un(1, -198, 0, 9),
						Size = _uo(190, 22),
						BackgroundColor3 = v.BackgroundColor,
						BorderSizePixel = 0,
						TextColor3 = v.FontColor,
						PlaceholderColor3 = _cr(115, 121, 134),
						Font = v.Font,
						TextSize = 12,
						TextXAlignment = Enum.TextXAlignment.Left,
						ZIndex = 20,
						Parent = ar.Header,
					}
				)
				v:Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = as })
				local at = v:Create(
					"UIStroke",
					{ Color = v.OutlineColor, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = as }
				)
				v:AddToRegistry(at, { Color = "OutlineColor" })
				v:Create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = as })
				v:AddToRegistry(as, { BackgroundColor3 = "BackgroundColor", TextColor3 = "FontColor" })
				local au, av
				local function aw()
					if au then
						return
					end
					au = v:Create(
						"Frame",
						{
							Name = "SearchResults",
							Position = _un(1, -348, 0, 35),
							Size = _uo(340, 30),
							BackgroundColor3 = v.MainColor,
							BorderColor3 = v.OutlineColor,
							Visible = _F,
							ZIndex = 30,
							Parent = ar.Header,
						}
					)
					v:AddToRegistry(au, { BackgroundColor3 = "MainColor", BorderColor3 = "OutlineColor" })
					av = v:Create(
						"TextLabel",
						{
							BackgroundTransparency = 1,
							Position = _uo(10, 4),
							Size = _un(1, -20, 0, 22),
							Font = v.Font,
							TextSize = 12,
							TextColor3 = v.FontColor,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "",
							ZIndex = 31,
							Parent = au,
						}
					)
					v:AddToRegistry(av, { TextColor3 = "FontColor" })
				end
				local ax = 8
				local ay, az, aA = {}, {}, 0
				local function aB(aC)
					return self:IsSectionAvailable(aC)
				end
				local function aC(aD)
					local aE = ay[aD]
					if not au or not aE or not aB(aE.section) then
						return
					end
					au.Visible = _F
					as:ReleaseFocus()
					local aF = aE.section
					aF.ParentTab.LIN_TAB:ShowTab()
					aF.ParentTab:_select(aF.Tab.Name)
					task.defer(function()
						if self._destroyed then
							return
						end
						local aG = aF.OUTER.Parent
						local aH = aE.control.ELEMENTS[1] or aF.OUTER
						aG.CanvasPosition =
							_v2(0, _mx(0, aG.CanvasPosition.Y + aH.AbsolutePosition.Y - aG.AbsolutePosition.Y - 8))
					end)
				end
				local function aD(aE)
					for I = #az + 1, aE do
						local aF = v:Create(
							"TextButton",
							{
								BackgroundColor3 = v.BackgroundColor,
								BorderSizePixel = 0,
								AutoButtonColor = _T,
								Position = _uo(5, 28 + (I - 1) * 32),
								Size = _un(1, -10, 0, 29),
								Font = v.Font,
								TextSize = 12,
								TextColor3 = v.FontColor,
								Text = "",
								TextXAlignment = Enum.TextXAlignment.Left,
								TextTruncate = Enum.TextTruncate.AtEnd,
								ZIndex = 31,
								Visible = _F,
								Parent = au,
							}
						)
						v:Create("UIPadding", { PaddingLeft = UDim.new(0, 7), Parent = aF })
						v:AddToRegistry(aF, { BackgroundColor3 = "BackgroundColor", TextColor3 = "FontColor" })
						v:GiveSignal(aF.MouseButton1Click:Connect(function()
							aC(I)
						end))
						az[I] = aF
					end
				end
				local function aE()
					table.clear(ay)
					local aF, aG = {}, 0
					for aH in as.Text:lower():gmatch("%S+") do
						aF[#aF + 1] = aH
					end
					if #aF == 0 then
						if au then
							au.Visible = _F
						end
						return
					end
					aw()
					for _, aH in _ip(L) do
						local aI = aB(aH.section)
						for _, aJ in _ip(aF) do
							if not aH.text:find(aJ, 1, _T) then
								aI = _F
								break
							end
						end
						if aI then
							aG = aG + 1
							if #ay < ax then
								ay[#ay + 1] = aH
							end
						end
					end
					aD(#ay)
					av.Text = aG == 0 and "No matching features"
						or _sf("%d results%s", aG, aG > ax and " — keep typing to narrow" or "")
					for I, aH in _ip(az) do
						local aI = ay[I]
						aH.Visible = aI ~= nil
						aH.Text = aI and (aI.label .. "  ·  " .. aI.section.ParentTab.Name .. " / " .. aI.section.Tab.Name)
							or ""
					end
					au.Size = _uo(340, 32 + #ay * 32)
					au.Visible = as:IsFocused()
				end
				self.RefreshSearch = aE
				v:GiveSignal(as:GetPropertyChangedSignal("Text"):Connect(function()
					aA = aA + 1
					local aF = aA
					_tkd(0.12, function()
						if not self._destroyed and aF == aA then
							aE()
						end
					end)
				end))
				v:GiveSignal(as.Focused:Connect(aE))
				v:GiveSignal(as.FocusLost:Connect(function(aF)
					if aF then
						aC(1)
					end
					_tkd(0.15, function()
						if au and not self._destroyed and not as:IsFocused() then
							au.Visible = _F
						end
					end)
				end))
			end
			function F:SetDeveloperMode(ar)
				local as = _F
				for _, at in _ip(self.Window.TABS) do
					local au = not at.MODE_HIDDEN and (not at.DEVELOPER_ONLY or ar)
					at.LIN_TAB.Button.Visible = au
					if not au and at.LIN_TAB.Frame.Visible then
						at.LIN_TAB:HideTab()
						as = _T
					end
					for _, av in _ip(at.SUBTABS) do
						av.HIDDEN = av.DEVELOPER_ONLY and not ar
						av.BUTTON.Visible = not av.HIDDEN and not av.MODE_HIDDEN
					end
					if at.SELECTED and (at.SELECTED.HIDDEN or at.SELECTED.MODE_HIDDEN) then
						for _, av in _ip(at.SUBTABS) do
							if not av.HIDDEN and not av.MODE_HIDDEN then
								at:_select(av.Name)
								break
							end
						end
					end
				end
				if self.DEV_DIRECTORY then
					self.DEV_DIRECTORY.Button.Visible = ar
					if not ar and self.DEV_DIRECTORY.Frame.Visible then
						self.DEV_DIRECTORY:HideTab()
						as = _T
					end
				end
				if as then
					for _, at in _ip(self.Window.TABS) do
						if at.LIN_TAB.Button.Visible then
							at.LIN_TAB:ShowTab()
							break
						end
					end
				end
				if self.RefreshSearch then
					self.RefreshSearch()
				end
				self._externalRevision = self._externalRevision + 1
			end
			function F:BuildDevDirectory()
				local ar = self.Window.LIN_WINDOW
				local as = ar:AddTab("Find")
				self.DEV_DIRECTORY = as
				as:SetLayoutOrder(-1)
				local at = as:AddLeftGroupbox("Search settings")
				local au = as:AddRightGroupbox("Keybind list")
				local av, aw, ax = {}, {}, 1
				local ay
				local function az()
					local aA = _mx(1, math.ceil(#av / 12))
					ax = _mc(ax, 1, aA)
					if ay then
						ay:SetText(_sf("%d results | Page %d / %d", #av, ax, aA))
					end
					for i, aB in _ip(aw) do
						local aC = av[(ax - 1) * 12 + i]
						aB.Outer.Visible = aC ~= nil
						aB.Text = aC and aC.label or ""
						aB.Label.Text = aB.Text
					end
					at:Resize()
				end
				local function aA(aB)
					local aC = {}
					for aD in _slw(aB):gmatch("%S+") do
						aC[#aC + 1] = aD
					end
					table.clear(av)
					if #aC > 0 then
						for _, aD in _ip(L) do
							local aE = self:IsSectionAvailable(aD.section)
							for _, aF in _ip(aC) do
								if not aD.text:find(aF, 1, _T) then
									aE = _F
									break
								end
							end
							if aE then
								av[#av + 1] = aD
							end
						end
					end
					ax = 1
					az()
				end
				local aB = 0
				at:AddInput(P("SEARCH_"), {
					Text = "Find a feature",
					Default = "",
					Placeholder = "roll, speed, parry...",
					Finished = _F,
					Callback = function(aC)
						aB = aB + 1
						local aD = aB
						_tkd(0.12, function()
							if not self._destroyed and aB == aD then
								aA(aC)
							end
						end)
					end,
				})
				ay = at:AddLabel("Type to search all tabs.", _T)
				for i = 1, 12 do
					aw[i] = at:AddButton({
						Text = "",
						Func = function()
							local aC = av[(ax - 1) * 12 + i]
							if not aC then
								return
							end
							local aD = aC.section
							aD.ParentTab.LIN_TAB:ShowTab()
							aD.ParentTab:_select(aD.Tab.Name)
							task.defer(function()
								if self._destroyed then
									return
								end
								local aE = aD.OUTER.Parent
								local aF = aC.control.ELEMENTS[1] or aD.OUTER
								aE.CanvasPosition = _v2(
									0,
									_mx(0, aE.CanvasPosition.Y + aF.AbsolutePosition.Y - aE.AbsolutePosition.Y - 8)
								)
							end)
						end,
					})
					aw[i].Outer.Visible = _F
				end
				at:AddButton({
					Text = "Previous",
					Func = function()
						ax = ax - 1
						az()
					end,
				}):AddButton({
					Text = "Next",
					Func = function()
						ax = ax + 1
						az()
					end,
				})
				at:AddLabel("Click a result to open its setting.", _T)
				local aC, aD = {}, ""
				local function aE()
					for i, aF in _ip(K) do
						local aG = aF:GetValue()
						local aH = aF.NAME or "Keybind"
						local aI = aH .. "  [" .. (aG.Key and aG.Key.Name or "Unbound") .. "]  " .. aG.Mode
						local aJ = aC[i]
						if not aJ then
							aJ = au:AddLabel(aI, _T)
							aC[i] = aJ
						end
						aJ:SetText(aI)
						aJ.TextLabel.Visible = aD == "" or _slw(aI):find(aD, 1, _T) ~= nil
					end
					au:Resize()
				end
				au:AddInput(P("BIND_SEARCH_"), {
					Text = "Filter bindings",
					Default = "",
					Finished = _F,
					Callback = function(aF)
						aD = _slw(aF)
						aE()
					end,
				})
				au:AddButton({ Text = "Refresh bindings", Func = aE })
				self.RefreshBindings = aE
				aE()
				az()
			end
			function F:SetAccent(ar)
				if _tf(ar) ~= "Color3" then
					return _F, "accent color must be a Color3"
				end
				local as = v.MainColor:Lerp(ar, 0.22)
				if v.AccentColor == ar and v.AccentColorDark == as then
					return _T
				end
				v.AccentColor = ar
				v:RefreshDerivedColors()
				v:UpdateColorsUsingRegistry()
				return _T
			end
			do
				local ar = {
					MainColor = v.MainColor,
					BackgroundColor = v.BackgroundColor,
					OutlineColor = v.OutlineColor,
					FontColor = v.FontColor,
				}
				local as = {
					MainColor = "MenuPanel",
					BackgroundColor = "MenuBackground",
					OutlineColor = "MenuBorder",
					FontColor = "MenuText",
				}
				local at = {
					Slate = {
						MainColor = { 27, 31, 38 },
						BackgroundColor = { 18, 21, 26 },
						OutlineColor = { 50, 57, 70 },
						FontColor = { 236, 239, 245 },
					},
					Midnight = {
						MainColor = { 19, 22, 32 },
						BackgroundColor = { 12, 14, 22 },
						OutlineColor = { 44, 50, 70 },
						FontColor = { 234, 237, 248 },
					},
					Christmas = {
						MainColor = { 16, 29, 23 },
						BackgroundColor = { 10, 18, 15 },
						OutlineColor = { 42, 78, 58 },
						FontColor = { 244, 248, 245 },
					},
				}
				local au, av
				local aw, ax = 32, 18
				local ay = { Off = 0, Calm = 14, Festive = 24, Blizzard = 32 }
				local az = { _cr(255, 214, 102), _cr(255, 62, 82), _cr(56, 226, 132), _cr(130, 232, 255) }
				local aA, aB, aC, aD, aE, aF, aG, aH = {}, {}, {}, {}, {}, {}, {}, {}
				local aI, aJ, aK = {}, {}, {}
				local aL, aM, aN, aO = 0, 0, 0, 0
				local function aP(aQ)
					aQ.Active = _F
					_pc(function()
						aQ.Interactable = _F
					end)
					return aQ
				end
				local function aQ()
					if av then
						av:Disconnect()
						av = nil
					end
				end
				local function aR(dt, aS)
					if not au or not au.header.Parent then
						aQ()
						return
					end
					if dt > 0.05 then
						dt = 0.05
					end
					aM = aM + dt
					aN = aN + dt
					aO = aO + dt
					if aS or aO >= 0.05 then
						aO = 0
						local t = aM
						local aT = math.sin(t * 0.65) * 0.18
						au.ribbonGrad.Offset = _v2(aT, 0)
						au.auroraGrad.Offset = _v2(-aT * 0.6, 0)
						for i = 1, ax do
							local aU = 0.5 + 0.5 * math.sin(t * 2.7 + i * 1.37)
							local aV = 0.90 - aU * 0.22
							if aS or _ma(aV - (aK[i] or -1)) >= 0.015 then
								aK[i] = aV
								aJ[i].BackgroundTransparency = aV
								aI[i].BackgroundTransparency = 0.30 - aU * 0.24
							end
						end
					end
					if aL > 0 and (aS or aN >= 0.022) then
						local aT = aS and dt or aN
						if aT > 0.06 then
							aT = 0.06
						end
						aN = 0
						local aU = au.snowBack.AbsoluteSize
						local w = aU.X > 64 and aU.X or (z - 6)
						local h = aU.Y > 64 and aU.Y or (A - 6)
						local t = aM
						for i = 1, aL do
							local y = aC[i] + aD[i] * aT
							local x = aB[i] + aE[i] * aT
							if y > h + 10 then
								y = -12
								x = (x + i * 53) % w
							end
							if x > w + 8 then
								x = -6
							elseif x < -8 then
								x = w + 6
							end
							aC[i], aB[i] = y, x
							local aV = x + math.sin(t * aG[i] + aH[i]) * aF[i]
							aA[i].Position = _uo(_mf(aV + 0.5), _mf(y + 0.5))
						end
					end
				end
				local function aS(aT)
					if au and au.header and au.header.Parent then
						return au
					end
					if not aT.Window or not aT.Window.LIN_WINDOW then
						return nil
					end
					local aU = aT.Window.LIN_WINDOW
					local aV = aU.Header
					local aW = aU.Holder
					if not aV or not aW then
						return nil
					end
					local aX = aP(
						v:Create(
							"Frame",
							{
								Name = "XmasAuroraGlow",
								BackgroundColor3 = _cn(1, 1, 1),
								BackgroundTransparency = 0.84,
								BorderSizePixel = 0,
								Position = _uo(0, 0),
								Size = _un(1, 0, 0, 40),
								Visible = _F,
								ZIndex = 1,
								Parent = aV,
							}
						)
					)
					local aY = v:Create(
						"UIGradient",
						{
							Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0.00, _cr(224, 48, 68)),
								ColorSequenceKeypoint.new(0.36, _cr(34, 158, 96)),
								ColorSequenceKeypoint.new(0.70, _cr(248, 202, 96)),
								ColorSequenceKeypoint.new(1.00, _cr(112, 214, 250)),
							}),
							Transparency = NumberSequence.new({
								NumberSequenceKeypoint.new(0.00, 0.80),
								NumberSequenceKeypoint.new(0.68, 0.90),
								NumberSequenceKeypoint.new(1.00, 1.00),
							}),
							Parent = aX,
						}
					)
					local aZ = aP(
						v:Create(
							"Frame",
							{
								Name = "XmasTopRibbon",
								BackgroundColor3 = _cn(1, 1, 1),
								BorderSizePixel = 0,
								Position = _uo(0, 0),
								Size = _un(1, 0, 0, 3),
								Visible = _F,
								ZIndex = 5,
								Parent = aV,
							}
						)
					)
					local a0 = v:Create(
						"UIGradient",
						{
							Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0.00, _cr(232, 48, 66)),
								ColorSequenceKeypoint.new(0.25, _cr(255, 214, 102)),
								ColorSequenceKeypoint.new(0.50, _cr(246, 252, 255)),
								ColorSequenceKeypoint.new(0.75, _cr(46, 204, 118)),
								ColorSequenceKeypoint.new(1.00, _cr(232, 48, 66)),
							}),
							Parent = aZ,
						}
					)
					local a1 = aP(
						v:Create(
							"Frame",
							{
								Name = "XmasGarland",
								BackgroundTransparency = 1,
								Position = _uo(10, 38),
								Size = _un(1, -20, 0, 7),
								Visible = _F,
								ZIndex = 18,
								Parent = aV,
							}
						)
					)
					local a2 = aP(
						v:Create(
							"Frame",
							{
								BackgroundColor3 = _cr(232, 246, 255),
								BackgroundTransparency = 0.74,
								BorderSizePixel = 0,
								Position = _uo(-2, 1),
								Size = _un(1, 4, 0, 2),
								ZIndex = 17,
								Parent = a1,
							}
						)
					)
					v:Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = a2 })
					aP(
						v:Create(
							"Frame",
							{
								BackgroundColor3 = _cr(30, 66, 46),
								BackgroundTransparency = 0.22,
								BorderSizePixel = 0,
								Position = _uo(0, 1),
								Size = _un(1, 0, 0, 1),
								ZIndex = 18,
								Parent = a1,
							}
						)
					)
					table.clear(aI)
					table.clear(aJ)
					table.clear(aK)
					for i = 1, ax do
						local c = az[(i - 1) % #az + 1]
						local a3 = (i - 0.5) / ax
						local a4 = (i % 2 == 0) and 2 or 1
						local a5 = aP(
							v:Create(
								"Frame",
								{
									AnchorPoint = _v2(0.5, 0.5),
									BackgroundColor3 = c,
									BackgroundTransparency = 0.82,
									BorderSizePixel = 0,
									Position = _un(a3, 0, 0, a4 + 3),
									Size = _uo(13, 13),
									ZIndex = 17,
									Parent = a1,
								}
							)
						)
						v:Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = a5 })
						aP(
							v:Create(
								"Frame",
								{
									AnchorPoint = _v2(0.5, 0),
									BackgroundColor3 = _cr(36, 44, 38),
									BorderSizePixel = 0,
									Position = _un(a3, 0, 0, a4 - 1),
									Size = _uo(3, 2),
									ZIndex = 19,
									Parent = a1,
								}
							)
						)
						local a6 = aP(
							v:Create(
								"Frame",
								{
									AnchorPoint = _v2(0.5, 0),
									BackgroundColor3 = c:Lerp(_cn(1, 1, 1), 0.26),
									BackgroundTransparency = 0.12,
									BorderSizePixel = 0,
									Position = _un(a3, 0, 0, a4),
									Size = _uo(5, 6),
									ZIndex = 18,
									Parent = a1,
								}
							)
						)
						v:Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = a6 })
						aJ[i], aI[i], aK[i] = a5, a6, -1
					end
					local a3 = aP(
						v:Create(
							"Frame",
							{
								Name = "XmasSnowBack",
								BackgroundTransparency = 1,
								ClipsDescendants = _T,
								Position = _uo(2, 2),
								Size = _un(1, -4, 1, -4),
								Visible = _F,
								ZIndex = 3,
								Parent = aV,
							}
						)
					)
					local a4 = aP(
						v:Create(
							"Frame",
							{
								Name = "XmasSnowFront",
								BackgroundTransparency = 1,
								ClipsDescendants = _T,
								Position = _uo(2, 2),
								Size = _un(1, -4, 1, -4),
								Visible = _F,
								ZIndex = 12,
								Parent = aV,
							}
						)
					)
					table.clear(aA)
					local w, h = z - 6, A - 6
					for i = 1, aw do
						local sx = ((i * 73 + 19) % 97) / 97
						local sy = ((i * 41 + 11) % 89) / 89
						aB[i] = sx * w
						aC[i] = sy * h
						aH[i] = i * 0.91
						local a5
						if i <= 6 then
							local a6 = i > 4
							a5 = aP(
								v:Create(
									"TextLabel",
									{
										BackgroundTransparency = 1,
										Font = v.FontBold,
										Text = (i % 2 == 1) and "❄" or "✦",
										TextSize = 9 + (i % 4),
										TextColor3 = _cr(228, 245, 255),
										TextTransparency = a6 and 0.56 or 0.42,
										Size = _uo(14, 14),
										Position = _uo(aB[i], aC[i]),
										Visible = _F,
										ZIndex = a6 and 12 or 3,
										Parent = a6 and a4 or a3,
									}
								)
							)
							aD[i] = 22 + (i % 4) * 5
							aE[i] = 5 + (i % 3) * 3
							aF[i] = 7 + (i % 4) * 2
							aG[i] = 1.25 + (i % 3) * 0.25
						elseif i <= 22 then
							local sz = 3 + (i % 3)
							a5 = aP(
								v:Create(
									"Frame",
									{
										BackgroundColor3 = _cr(238, 248, 255),
										BackgroundTransparency = 0.36 + (i % 4) * 0.06,
										BorderSizePixel = 0,
										Size = _uo(sz, sz),
										Position = _uo(aB[i], aC[i]),
										Visible = _F,
										ZIndex = 3,
										Parent = a3,
									}
								)
							)
							v:Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = a5 })
							aD[i] = 18 + (i % 5) * 5
							aE[i] = 4 + (i % 4) * 2
							aF[i] = 5 + (i % 5) * 2
							aG[i] = 1.15 + (i % 4) * 0.3
						else
							local sz = 2 + (i % 2)
							a5 = aP(
								v:Create(
									"Frame",
									{
										BackgroundColor3 = _cr(244, 251, 255),
										BackgroundTransparency = 0.60 + (i % 3) * 0.06,
										BorderSizePixel = 0,
										Size = _uo(sz, sz),
										Position = _uo(aB[i], aC[i]),
										Visible = _F,
										ZIndex = 12,
										Parent = a4,
									}
								)
							)
							v:Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = a5 })
							aD[i] = 30 + (i % 4) * 5
							aE[i] = 7 + (i % 3) * 3
							aF[i] = 4 + (i % 3) * 2
							aG[i] = 1.55 + (i % 3) * 0.3
						end
						aA[i] = a5
					end
					au = {
						header = aV,
						holder = aW,
						headerGlow = aX,
						auroraGrad = aY,
						topRibbon = aZ,
						ribbonGrad = a0,
						garland = a1,
						snowBack = a3,
						snowFront = a4,
					}
					aW.Destroying:Connect(function()
						aQ()
						au = nil
					end)
					v:GiveSignal(aW:GetPropertyChangedSignal("Visible"):Connect(function()
						aT:RefreshChristmasFX()
					end))
					v:GiveSignal(v.ScreenGui:GetPropertyChangedSignal("Enabled"):Connect(function()
						aT:RefreshChristmasFX()
					end))
					return au
				end
				function F:IsChristmasActive()
					return l.MenuPalette == "Christmas" or l.ChristmasTheme == _T
				end
				function F:RefreshChristmasFX()
					if self._destroyed or not self.Window or not self.Window.LIN_WINDOW then
						aQ()
						return
					end
					local aT = self.Window.LIN_WINDOW
					local aU = self:IsChristmasActive()
					if self._baseTitleText and aT.TitleLabel then
						local aV = aU and ("❄ " .. self._baseTitleText) or self._baseTitleText
						if aT.TitleLabel.Text ~= aV then
							aT.TitleLabel.Text = aV
						end
					end
					local aV = aU and l.ChristmasFX ~= _F
					if not aV then
						aQ()
						if au then
							au.headerGlow.Visible = _F
							au.topRibbon.Visible = _F
							au.garland.Visible = _F
							au.snowBack.Visible = _F
							au.snowFront.Visible = _F
						end
						return
					end
					local aW = aS(self)
					if not aW then
						aQ()
						return
					end
					aW.headerGlow.Visible = _T
					aW.topRibbon.Visible = _T
					aW.garland.Visible = _T
					local aX = ay[_ts(l.ChristmasSnow or "Festive")]
					if aX == nil then
						aX = 24
					end
					if aL ~= aX then
						aL = aX
						for i = 1, aw do
							aA[i].Visible = (i <= aL)
						end
					else
						for i = 1, aL do
							if not aA[i].Visible then
								aA[i].Visible = _T
							end
						end
					end
					aW.snowBack.Visible = aL > 0
					aW.snowFront.Visible = aL > 4
					local aY = aW.holder.Visible and v.ScreenGui.Enabled
					if aY then
						if not av then
							aN, aO = 0, 0
							aR(0.016, _T)
							av = game:GetService("RunService").Heartbeat:Connect(function(dt)
								aR(dt, _F)
							end)
						end
					else
						aQ()
					end
				end
				function F:PaletteColor(aT, aU)
					local aV = ar[aT] or ar.MainColor
					if type(aU) ~= "table" then
						return aV
					end
					local function aW(aX, aY)
						return G.InterfaceTools.number(aU[aX], aY * 255, 0, 255)
					end
					return _cr(aW("r", aV.R), aW("g", aV.G), aW("b", aV.B))
				end
				function F:ApplyPalette()
					if self._destroyed then
						return _F
					end
					local aT = l.MenuPalette
					if l.ChristmasTheme == _T and (aT == nil or aT == "Default") then
						aT = "Christmas"
						l.MenuPalette = "Christmas"
					end
					local aU = at[aT]
					local aV = _F
					for aW, aX in _pr(as) do
						local aY = aU and aU[aW]
						local aZ = aY and _cr(aY[1], aY[2], aY[3])
							or (aT == "Custom" and self:PaletteColor(aW, l[aX]) or ar[aW])
						if v[aW] ~= aZ then
							v[aW] = aZ
							aV = _T
						end
					end
					if aV then
						v:RefreshDerivedColors()
						v:UpdateColorsUsingRegistry()
					end
					self:RefreshChristmasFX()
					return _T
				end
				function F:ApplyNoticePreferences()
					if self._destroyed then
						return
					end
					local aT = v.NotificationArea:FindFirstChild("KatalystNoticeScale")
					if not aT then
						aT = v:Create("UIScale", { Name = "KatalystNoticeScale", Parent = v.NotificationArea })
					end
					aT.Scale = G.InterfaceTools.number(l.NoticeScale, 1, 0.75, 1.5)
				end
				function F:DismissNotices()
					v:ClearNotifications()
				end
			end
			function F:SetScale(ar)
				if type(ar) ~= "number" or ar ~= ar then
					return _F, "interface scale must be a number"
				end
				self._scale = _mc(ar, C, D)
				if self._ui_scale then
					self._ui_scale.Scale = self._scale
				end
				return _T
			end
			function F:SetVisible(ar)
				self._visible = ar == _T
				if not self.Window or self._toggling then
					return _T
				end
				self._toggling = _T
				_tks(function()
					while not self._destroyed and self._shown ~= self._visible do
						self._shown = not self._shown
						v:Toggle()
					end
					self._toggling = _F
				end)
				return _T
			end
			function F:Toggle()
				return self:SetVisible(not self._visible)
			end
			function F:SetNotifications(ar)
				v.NotificationArea.Visible = ar ~= _F and l.SilentMode ~= _T
			end
			function F:Notify(ar, as)
				local at
				local au = as
				local av = type(ar) == "table" and ar.Level or nil
				if type(ar) == "table" then
					local aw = ar.Title
					local ax = ar.Description or ar.Content
					if aw and ax then
						at = _ts(aw) .. ": " .. _ts(ax)
					else
						at = _ts(aw or ax or "")
					end
					au = ar.Duration or as
				else
					at = _ts(ar)
				end
				local aw, ax = G.InterfaceTools.allowed(at, av)
				if not aw then
					return _T
				end
				G.InterfaceTools.record(at, ax)
				if m then
					m:notify(at)
				end
				if not (m and m.connected and l.ExternalMenu ~= _F) then
					if l.SilentMode == _T and (ax == "warning" or ax == "error") then
						_pc(function()
							G.StarterGui:SetCore(
								"SendNotification",
								{ Title = "Katalyst", Text = at, Duration = au or 4 }
							)
						end)
					else
						v:Notify(at, au or 4)
					end
				end
				return _T
			end
			function F:IsCapturingKeybind()
				if os.clock() - M < E then
					return _T
				end
				for _, ar in _ip(K) do
					if ar:IS_CAPTURING() then
						return _T
					end
				end
				return _F
			end
			function F:Unload()
				if self._destroyed then
					return _T
				end
				self._destroyed = _T
				self._visible = _F
				if self.RefreshChristmasFX then
					_pc(self.RefreshChristmasFX, self)
				end
				_pc(function()
					v:Unload()
				end)
				if m then
					m:stop()
				end
				table.clear(self._externalControls)
				table.clear(self._externalById)
				table.clear(self._externalHostIds)
				table.clear(K)
				table.clear(L)
				table.clear(q)
				table.clear(u)
				self._root = nil
				self.Window = nil
				return _T
			end
			F._externalControls = {}
			F._externalHostIds = {}
			F._externalById = {}
			F._externalRevision = 0
			local function ar(as, at)
				return _ssb(_ts(as or ""), 1, at or 4096)
			end
			function F:RegisterExternalControl(as, at, au)
				if au.LayoutEditor or (type(at) == "table" and at.LocalLayoutOnly) then
					return as
				end
				if as.EXTERNAL_ID then
					return as
				end
				at = type(at) == "table" and at or { Name = at }
				self._externalRevision = self._externalRevision + 1
				local ID = "c" .. self._externalRevision
				local av = {
					id = ID,
					kind = as.Type,
					label = ar(at.Name or as.NAME),
					tab = au.ParentTab.Name,
					page = au.Tab.Name,
					section = au.Name,
					side = au.Side or "Left",
					tooltip = ar(Q(at, au)),
				}
				if av.kind == "Slider" then
					av.min, av.max, av.step = at.Min, at.Max, at.Increment or 1
					av.suffix = ar(at.Suffix, 32)
				elseif av.kind == "Dropdown" then
					av.multi = at.Multi == _T
				elseif av.kind == "Textbox" then
					av.numeric = at.Numeric == _T
					av.placeholder = ar(at.Placeholder)
					av.live = at.Live == _T
				elseif av.kind == "Keybind" then
					av.host = as.EXTERNAL_HOST
					av.modes = table.clone(as.MODES)
					av.allowUnbound = as.ALLOW_UNBOUND
				end
				as.EXTERNAL_ID, as.EXTERNAL_DEFINITION = ID, av
				as.SECTION = au
				self._externalById[ID] = as
				local aw = as.OBJECT
				if aw and (as.Type == "Toggle" or as.Type == "Label") and not self._externalHostIds[aw] then
					self._externalHostIds[aw] = ID
				end
				self._externalControls[#self._externalControls + 1] = as
				return as
			end
			for as, at in _pr({
				AddToggle = "Toggle",
				AddSlider = "Slider",
				AddDropdown = "Dropdown",
				AddTextbox = "Textbox",
				AddColorPicker = "ColorPicker",
				AddButton = "Button",
				AddLabel = "Label",
				AddDivider = "Divider",
			}) do
				local au = an[as]
				an[as] = function(av, aw)
					local ax = au(av, aw)
					return F:RegisterExternalControl(ax, aw, av)
				end
			end
			function F:GetExternalSnapshot(as)
				local at = { revision = self._externalRevision, states = {} }
				if as then
					at.controls, at.keys = {}, {}
					for _, au in _ip(Enum.KeyCode:GetEnumItems()) do
						if au ~= Enum.KeyCode.Unknown then
							at.keys[#at.keys + 1] = au.Name
						end
					end
				end
				for _, au in _ip(self._externalControls) do
					local av = au.EXTERNAL_DEFINITION
					local aw = au.ELEMENTS[1] or au.Frame
					local ax = {
						id = av.id,
						label = av.label,
						visible = (not aw or aw.Visible ~= _F) and self:IsSectionAvailable(au.SECTION),
						disabled = au.Disabled == _T,
					}
					local ay = av.kind
					if ay == "Label" then
						ax.label = ar(au.OBJECT.TextLabel.Text)
					elseif ay ~= "Button" and ay ~= "Divider" then
						local az = au:GetValue()
						if ay == "ColorPicker" then
							az = { az.R, az.G, az.B }
						elseif ay == "Keybind" then
							az = { key = az.Key and az.Key.Name or "None", mode = az.Mode }
						end
						ax.value = az
						if ay == "Dropdown" then
							ax.options = table.clone(au.OBJECT.Values)
						end
					end
					at.states[#at.states + 1] = ax
					if as then
						at.controls[#at.controls + 1] = table.clone(av)
					end
				end
				return at
			end
			local function as(at)
				return type(at) == "number" and at == at and _ma(at) < math.huge
			end
			function F:ApplyExternalCommand(at)
				if self._destroyed or type(at) ~= "table" then
					return _F, "Menu unavailable"
				end
				local au = self._externalById[at.control]
				if not au then
					return _F, "Unknown control"
				end
				local av = au.ELEMENTS[1] or au.Frame
				if au.Disabled or (av and av.Visible == _F) or not self:IsSectionAvailable(au.SECTION) then
					return _F, "Control unavailable"
				end
				local aw, ax = au.Type, at.value
				if aw == "Button" then
					if at.operation ~= "press" then
						return _F, "Invalid button operation"
					end
				elseif at.operation ~= "set" then
					return _F, "Invalid setting operation"
				elseif aw == "Toggle" then
					if type(ax) ~= "boolean" then
						return _F, "Expected a toggle state"
					end
				elseif aw == "Slider" or (aw == "Textbox" and au.NUMERIC) then
					if not as(ax) then
						return _F, "Expected a finite number"
					end
				elseif aw == "Textbox" then
					if type(ax) ~= "string" or #ax > 262144 then
						return _F, "Invalid text"
					end
				elseif aw == "Dropdown" then
					local ay = type(au.OBJECT) == "table" and type(au.OBJECT.Values) == "table" and au.OBJECT.Values
						or {}
					if au.EXTERNAL_DEFINITION.multi then
						if type(ax) ~= "table" or #ax > #ay then
							return _F, "Invalid selection"
						end
						local az = {}
						for _, aA in _ip(ax) do
							if not R(ay, aA) or az[aA] then
								return _F, "Unknown selection"
							end
							az[aA] = _T
						end
					elseif not R(ay, ax) then
						return _F, "Unknown selection"
					end
				elseif aw == "ColorPicker" then
					if type(ax) ~= "table" or #ax ~= 3 then
						return _F, "Invalid color"
					end
					for _, ay in _ip(ax) do
						if not as(ay) or ay < 0 or ay > 1 then
							return _F, "Invalid color"
						end
					end
					ax = _cn(ax[1], ax[2], ax[3])
				elseif aw == "Keybind" then
					if type(ax) ~= "table" or type(ax.key) ~= "string" or not R(au.MODES, ax.mode) then
						return _F, "Invalid binding"
					end
					local ay
					if ax.key ~= "None" then
						local OK, az = _pc(function()
							return Enum.KeyCode[ax.key]
						end)
						if not OK or not az or az == Enum.KeyCode.Unknown then
							return _F, "Unknown key"
						end
						ay = az
					end
					ax = { Key = ay, Mode = ax.mode }
				else
					return _F, "Read-only control"
				end
				self._externalCallbackError = nil
				self._applyingExternal = _T
				local OK, ay, az = _pc(function()
					if aw == "Button" then
						return _pc(au.Callback)
					end
					return au:SetValue(ax)
				end)
				self._applyingExternal = _F
				if not OK then
					return _F, ar(ay)
				end
				if ay == _F then
					return _F, ar(az)
				end
				if self._externalCallbackError then
					return _F, ar(self._externalCallbackError)
				end
				return _T, "Applied: " .. au.EXTERNAL_DEFINITION.label
			end
			F._lin = v
			F._linToggles = q
			F._linOptions = u
			return F
		end)()
		return o
	end
end
