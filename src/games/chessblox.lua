return function()
	return function(CTX)
		if not game:IsLoaded() then
			_pc(function()
				game.Loaded:Wait()
			end)
			local e = os.clock() + 30
			while not game:IsLoaded() and os.clock() < e do
				_tkw(0.1)
			end
		end
		if _G.Hypnosis_Cleanup then
			_pc(_G.Hypnosis_Cleanup)
		end
		local e = {}
		e._Unloaded = _F
		e._Teleporting = _F
		e.DefaultSettings = {}
		e.Connections = {}
		e.RegisteredKeybinds = {}
		e.RegisteredModules = {}
		e.TabPages = {}
		e.TabButtons = {}
		e.CurrentTab = "Dashboard"
		function e._SafeHookNamecall(j)
			if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
				return _F, nil
			end
			local o = nil
			local function q(self, ...)
				if checkcaller and checkcaller() then
					return o(self, ...)
				end
				if e._Unloaded or e._Teleporting then
					return o(self, ...)
				end
				return j(o, self, ...)
			end
			local z = q
			if type(newcclosure) == "function" then
				local A, B = _pc(newcclosure, q)
				if A and type(B) == "function" then
					z = B
				end
			end
			local A = _pc(function()
				o = hookmetamethod(game, "__namecall", z)
			end)
			if A and type(o) == "function" then
				return _T, o
			end
			return _F, nil
		end
		local j = game:GetService("Players")
		local o = game:GetService("RunService")
		local q = game:GetService("UserInputService")
		local z = game:GetService("TweenService")
		local A = game:GetService("CoreGui")
		local B = game:GetService("GuiService")
		local C = game:GetService("Lighting")
		local D = game:GetService("ReplicatedStorage")
		local E = game:GetService("CollectionService")
		local F = j.LocalPlayer
		if not F then
			local G = os.clock() + 10
			while not j.LocalPlayer and os.clock() < G do
				_tkw(0.05)
			end
			F = j.LocalPlayer
		end
		do
			local G = _F
			if F then
				if not F:FindFirstChildOfClass("PlayerGui") then
					G = _T
					_pc(function()
						F:WaitForChild("PlayerGui", 15)
					end)
				end
				local ps = F:FindFirstChildOfClass("PlayerScripts")
				if not ps then
					G = _T
					_pc(function()
						ps = F:WaitForChild("PlayerScripts", 15)
					end)
				end
				if ps and not ps:FindFirstChild("PlayerModule") then
					G = _T
					local H = os.clock() + 8
					while not ps:FindFirstChild("PlayerModule") and os.clock() < H do
						if e._Unloaded then
							break
						end
						_tkw(0.1)
					end
				end
			end
			if not workspace.CurrentCamera then
				G = _T
				local H = os.clock() + 8
				while not workspace.CurrentCamera and os.clock() < H do
					_tkw(0.1)
				end
			end
			if G then
				_tkw(0.15)
			end
		end
		function e.PrepareForTeleport()
			if e._Teleporting then
				return
			end
			e._Teleporting = _T
			_pc(function()
				local rs = game:GetService("RunService")
				rs:UnbindFromRenderStep("Katalyst_CameraStiffness")
				rs:UnbindFromRenderStep("Katalyst_EnvCamera")
				rs:UnbindFromRenderStep("Katalyst_EspRender")
				rs:UnbindFromRenderStep("Katalyst_AspectRatio")
				rs:UnbindFromRenderStep("Katalyst_MouseSyncPre")
				rs:UnbindFromRenderStep("Katalyst_MouseSync")
				rs:UnbindFromRenderStep("Katalyst_DesyncPreCameraRestore")
				rs:UnbindFromRenderStep("Katalyst_KillerCameraEnforce")
				rs:UnbindFromRenderStep("Katalyst_KillerVisibility")
			end)
			if e.CleanupDesyncAndLag then
				_pc(e.CleanupDesyncAndLag)
			end
			if e.CleanupKillerThirdPerson then
				_pc(e.CleanupKillerThirdPerson)
			end
			if e.ResetGuiChanger then
				_pc(e.ResetGuiChanger)
			end
			if e.CleanupNameSpoofer then
				_pc(e.CleanupNameSpoofer)
			end
			if e.CleanupLocomotion then
				_pc(e.CleanupLocomotion)
			end
			if e.CleanupMoonwalk then
				_pc(e.CleanupMoonwalk)
			end
			if e.MapConnections then
				for _, G in _ip(e.MapConnections) do
					_pc(function()
						G:Disconnect()
					end)
				end
				table.clear(e.MapConnections)
			end
			if e.Connections then
				for _, G in _ip(e.Connections) do
					_pc(function()
						G:Disconnect()
					end)
				end
				table.clear(e.Connections)
			end
			if e.TagPool then
				for _, G in _pr(e.TagPool) do
					if G.Highlight then
						_pc(function()
							G.Highlight.Adornee = nil
							G.Highlight.Enabled = _F
							G.Highlight:Destroy()
						end)
					end
					if G.Label then
						_pc(function()
							G.Label:Destroy()
						end)
					end
				end
				table.clear(e.TagPool)
			end
			local G = {
				e.EspContainer,
				e.OverlaysContainer,
				e.DodgeRing,
				e.ParryRing,
				e.CureTrajectoryContainer,
				e.AbyssalTrajectoryContainer,
				e.HiddenTrajectoryContainer,
				e.VeilFOVCircle,
				e.VeilCrossIndicator,
				e.VeilTrajectoryContainer,
				e.VeilTrailHolder,
				e.GuiChangerContainer,
				e.MobileKeybindsContainer,
				e.ScreenGui,
			}
			for i = 1, #G do
				local c = G[i]
				if c then
					_pc(function()
						c:Destroy()
					end)
				end
			end
			_pc(function()
				local H = game:GetService("UserInputService")
				H.MouseBehavior = Enum.MouseBehavior.Default
				H.MouseIconEnabled = _T
			end)
		end
		function e.Unload()
			if e._Unloaded then
				return
			end
			e._Unloaded = _T
			e._Teleporting = _T
			_pc(function()
				o:UnbindFromRenderStep("Katalyst_CameraStiffness")
				o:UnbindFromRenderStep("Katalyst_EnvCamera")
				o:UnbindFromRenderStep("Katalyst_EspRender")
				o:UnbindFromRenderStep("Katalyst_AspectRatio")
				o:UnbindFromRenderStep("Katalyst_MouseSyncPre")
				o:UnbindFromRenderStep("Katalyst_MouseSync")
				o:UnbindFromRenderStep("Katalyst_DesyncPreCameraRestore")
				o:UnbindFromRenderStep("Katalyst_KillerCameraEnforce")
				o:UnbindFromRenderStep("Katalyst_KillerVisibility")
			end)
			_pc(function()
				if e.RestoreEnvironment then
					e.RestoreEnvironment()
				end
				if e.RestorePerformance then
					e.RestorePerformance()
				end
				if e.RestoreCharacter then
					e.RestoreCharacter()
				end
				if e.CleanupMoonwalk then
					e.CleanupMoonwalk()
				end
			end)
			if e.MapConnections then
				for _, G in _ip(e.MapConnections) do
					_pc(function()
						G:Disconnect()
					end)
				end
				table.clear(e.MapConnections)
			end
			if e.Connections then
				for _, G in _ip(e.Connections) do
					_pc(function()
						G:Disconnect()
					end)
				end
				table.clear(e.Connections)
			end
			if e.TagPool then
				for _, G in _pr(e.TagPool) do
					if G.Highlight then
						_pc(function()
							G.Highlight.Adornee = nil
							G.Highlight:Destroy()
						end)
					end
					if G.Label then
						_pc(function()
							G.Label:Destroy()
						end)
					end
				end
				table.clear(e.TagPool)
			end
			if e.EspContainer and e.EspContainer.Parent then
				_pc(function()
					e.EspContainer:Destroy()
				end)
			end
			if e.OverlaysContainer and e.OverlaysContainer.Parent then
				_pc(function()
					e.OverlaysContainer:Destroy()
				end)
			end
			if e.MobileButton and e.MobileButton.Parent then
				_pc(function()
					e.MobileButton:Destroy()
				end)
			end
			if e.MobileKeybindsContainer and e.MobileKeybindsContainer.Parent then
				_pc(function()
					e.MobileKeybindsContainer:Destroy()
				end)
			end
			if e.DodgeRing and e.DodgeRing.Parent then
				_pc(function()
					e.DodgeRing:Destroy()
				end)
			end
			if e.ParryOverlay and e.ParryOverlay.Parent then
				_pc(function()
					e.ParryOverlay:Destroy()
				end)
			end
			if e.ParryOverlayKeybinds and e.ParryOverlayKeybinds.Parent then
				_pc(function()
					e.ParryOverlayKeybinds:Destroy()
				end)
			end
			if e.FlowstateOverlay and e.FlowstateOverlay.Parent then
				_pc(function()
					e.FlowstateOverlay:Destroy()
				end)
			end
			if e.FlowstateOverlayKeybinds and e.FlowstateOverlayKeybinds.Parent then
				_pc(function()
					e.FlowstateOverlayKeybinds:Destroy()
				end)
			end
			if e.CureTrajectoryContainer and e.CureTrajectoryContainer.Parent then
				_pc(function()
					e.CureTrajectoryContainer:Destroy()
				end)
			end
			if e.AbyssalTrajectoryContainer and e.AbyssalTrajectoryContainer.Parent then
				_pc(function()
					e.AbyssalTrajectoryContainer:Destroy()
				end)
			end
			if e.HiddenTrajectoryContainer and e.HiddenTrajectoryContainer.Parent then
				_pc(function()
					e.HiddenTrajectoryContainer:Destroy()
				end)
			end
			if e.ParryRing and e.ParryRing.Parent then
				_pc(function()
					e.ParryRing:Destroy()
				end)
			end
			if e.VeilFOVCircle and e.VeilFOVCircle.Parent then
				_pc(function()
					e.VeilFOVCircle:Destroy()
				end)
			end
			if e.VeilCrossIndicator and e.VeilCrossIndicator.Parent then
				_pc(function()
					e.VeilCrossIndicator:Destroy()
				end)
			end
			if e.VeilTrajectoryContainer and e.VeilTrajectoryContainer.Parent then
				_pc(function()
					e.VeilTrajectoryContainer:Destroy()
				end)
			end
			if e.VeilTrailHolder and e.VeilTrailHolder.Parent then
				_pc(function()
					e.VeilTrailHolder:Destroy()
				end)
			end
			if e.ScreenGui and e.ScreenGui.Parent then
				_pc(function()
					e.ScreenGui:Destroy()
				end)
			end
			if e.GuiChangerContainer and e.GuiChangerContainer.Parent then
				_pc(function()
					e.GuiChangerContainer:Destroy()
				end)
			end
			if e.ResetGuiChanger then
				_pc(function()
					e.ResetGuiChanger()
				end)
			end
			if e.CleanupDesyncAndLag then
				_pc(function()
					e.CleanupDesyncAndLag()
				end)
			end
			if e.CleanupKillerThirdPerson then
				_pc(function()
					e.CleanupKillerThirdPerson()
				end)
			end
			if e.CleanupNameSpoofer then
				_pc(function()
					e.CleanupNameSpoofer()
				end)
			end
			_pc(function()
				o:UnbindFromRenderStep("Katalyst_CameraStiffness")
			end)
			_pc(function()
				o:UnbindFromRenderStep("Katalyst_MouseSyncPre")
			end)
			_pc(function()
				o:UnbindFromRenderStep("Katalyst_MouseSync")
			end)
			if e.RestoreEnvironment then
				_pc(function()
					e.RestoreEnvironment()
				end)
			end
			_pc(function()
				q.MouseBehavior = Enum.MouseBehavior.Default
				q.MouseIconEnabled = _T
			end)
			if _G.Hypnosis_Cleanup then
				_G.Hypnosis_Cleanup = nil
			end
			print("[katalyst] Unloaded")
		end
		_G.Hypnosis_Cleanup = function()
			e.Unload()
		end
		local G = game:GetService("Players")
		local j = game:GetService("RunService")
		local o = game:GetService("UserInputService")
		local q = game:GetService("TweenService")
		local z = game:GetService("CoreGui")
		local A = game:GetService("Lighting")
		local C = game:GetService("ReplicatedStorage")
		local D = game:GetService("CollectionService")
		local E = G.LocalPlayer
		do
			_pc(function()
				if E then
					E.OnTeleport:Connect(function(F)
						if
							F == Enum.TeleportState.Started
							or F == Enum.TeleportState.InProgress
							or F == Enum.TeleportState.RequestedFromServer
						then
							e.PrepareForTeleport()
						end
					end)
				end
			end)
			_pc(function()
				local ts = game:GetService("TeleportService")
				ts.LocalPlayerArrivedFromTeleport:Connect(function()
					e.PrepareForTeleport()
				end)
			end)
			_pc(function()
				game.Close:Connect(function()
					e.PrepareForTeleport()
				end)
			end)
		end
		local function F(H)
			return _ts(H)
		end
		local function H(I, J, K, L, M)
			local N = q:Create(I, _tw(K or 0.12, L or Enum.EasingStyle.Quad, M or Enum.EasingDirection.Out), J)
			N:Play()
			return N
		end
		local function I()
			local J = (syn and syn.identify_executor) or identify_executor or identifyexecutor or getexecutorname
			if J then
				local ok, K = _pc(J)
				if ok and K and K ~= "" then
					return _ts(K)
				end
			end
			if syn and syn.request then
				return "Synapse X"
			end
			if Krnl then
				return "Krnl"
			end
			if fluxus then
				return "Fluxus"
			end
			if electron then
				return "Electron"
			end
			if solara then
				return "Solara"
			end
			return "Native / Studio"
		end
		local J = workspace.CurrentCamera
		local K = J and J.ViewportSize or _v2(1280, 720)
		local function L()
			return o.TouchEnabled and not o.KeyboardEnabled
		end
		local M = L()
		_pc(function()
			_tin(
				e.Connections,
				workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
					if workspace.CurrentCamera then
						J = workspace.CurrentCamera
					end
				end)
			)
		end)
		local N = 530
		local O = 360
		local P = 44
		if M or K.X < 600 then
			N = _mc(K.X - 20, 310, 480)
			O = _mc(K.Y - 24, 250, 340)
			P = 40
		end
		local Q = {
			WindowBg = _cr(12, 12, 12),
			SidebarBg = _cr(14, 14, 14),
			ModuleBg = _cr(16, 16, 16),
			ButtonBg = _cr(20, 20, 20),
			HoverBg = _cr(30, 30, 30),
			Divider = _cr(22, 22, 22),
			Border = _cr(28, 28, 28),
			BorderActive = _cr(48, 48, 48),
			Accent = _cr(255, 255, 255),
			TextActive = _cr(255, 255, 255),
			ButtonText = _cr(210, 210, 210),
			TextMuted = _cr(110, 110, 120),
			TextDim = _cr(120, 120, 130),
			KeybindText = _cr(80, 80, 90),
			TabActive = _cr(255, 255, 255),
			TabHover = _cr(168, 168, 175),
			TabDim = _cr(92, 92, 98),
			TrackBg = _cr(25, 25, 30),
			TrackFill = _cr(200, 200, 205),
			ThumbWhite = _cr(255, 255, 255),
			StatusGreen = _cr(220, 220, 220),
			StatusRed = _cr(140, 140, 140),
			StatusAmber = _cr(180, 180, 180),
			PopupBg = _cr(16, 16, 20),
			PopupBorder = _cr(38, 38, 45),
			InputBg = _cr(22, 22, 28),
		}
		local R = {
			["Obsidian"] = {
				WindowBg = _cr(12, 12, 12),
				SidebarBg = _cr(14, 14, 14),
				ButtonBg = _cr(20, 20, 20),
				Border = _cr(28, 28, 28),
				Accent = _cr(255, 255, 255),
				TextMain = _cr(255, 255, 255),
				TextDim = _cr(120, 120, 130),
			},
			["Midnight"] = {
				WindowBg = _cr(10, 12, 18),
				SidebarBg = _cr(14, 17, 25),
				ButtonBg = _cr(20, 25, 36),
				Border = _cr(32, 40, 58),
				Accent = _cr(96, 165, 250),
				TextMain = _cr(242, 246, 255),
				TextDim = _cr(124, 136, 164),
			},
			["Crimson"] = {
				WindowBg = _cr(13, 10, 11),
				SidebarBg = _cr(17, 13, 14),
				ButtonBg = _cr(24, 18, 20),
				Border = _cr(42, 28, 32),
				Accent = _cr(225, 72, 86),
				TextMain = _cr(250, 240, 242),
				TextDim = _cr(140, 115, 120),
			},
			["Emerald"] = {
				WindowBg = _cr(10, 14, 12),
				SidebarBg = _cr(13, 19, 16),
				ButtonBg = _cr(19, 27, 23),
				Border = _cr(28, 44, 36),
				Accent = _cr(68, 214, 148),
				TextMain = _cr(238, 250, 244),
				TextDim = _cr(115, 142, 128),
			},
			["Violet"] = {
				WindowBg = _cr(13, 11, 18),
				SidebarBg = _cr(17, 14, 24),
				ButtonBg = _cr(24, 20, 34),
				Border = _cr(40, 34, 58),
				Accent = _cr(168, 124, 250),
				TextMain = _cr(246, 242, 255),
				TextDim = _cr(132, 122, 156),
			},
		}
		local S = {
			Preset = "Obsidian",
			WindowBg = R["Obsidian"].WindowBg,
			SidebarBg = R["Obsidian"].SidebarBg,
			ButtonBg = R["Obsidian"].ButtonBg,
			Border = R["Obsidian"].Border,
			Accent = R["Obsidian"].Accent,
			TextMain = R["Obsidian"].TextMain,
			TextDim = R["Obsidian"].TextDim,
		}
		local T = { Buttons = 1.0, Toggles = 1.0 }
		local U = {}
		local V = {}
		local W = { button = {}, toggle = {} }
		local function X()
			local w = S.WindowBg
			local s = S.SidebarBg
			local b = S.ButtonBg
			local bd = S.Border
			local ac = S.Accent
			local tm = S.TextMain
			local td = S.TextDim
			Q.WindowBg = w
			Q.SidebarBg = s
			Q.ModuleBg = s:Lerp(tm, 0.02)
			Q.ButtonBg = b
			Q.HoverBg = b:Lerp(ac, 0.14)
			Q.Divider = s:Lerp(bd, 0.65)
			Q.Border = bd
			Q.BorderActive = bd:Lerp(ac, 0.25)
			Q.Accent = ac
			Q.TextActive = tm
			Q.ButtonText = tm:Lerp(td, 0.25)
			Q.TextDim = td
			Q.TextMuted = td:Lerp(s, 0.08)
			Q.KeybindText = td:Lerp(s, 0.35)
			Q.TabActive = ac
			Q.TabHover = td:Lerp(ac, 0.55)
			Q.TabDim = td:Lerp(s, 0.25)
			Q.TrackBg = s:Lerp(bd, 0.85)
			Q.TrackFill = ac:Lerp(b, 0.15)
			Q.ThumbWhite = ac
			Q.PopupBg = s:Lerp(w, 0.25)
			Q.PopupBorder = Q.BorderActive
			Q.InputBg = b:Lerp(w, 0.15)
		end
		local function Y(Z, aa, ab)
			if not Z then
				return
			end
			_tin(U, { inst = Z, prop = aa, token = ab })
			local ad = Q[ab]
			if ad then
				Z[aa] = ad
			end
		end
		local function Z(fn)
			if type(fn) ~= "function" then
				return
			end
			_tin(V, fn)
			_pc(fn)
		end
		function e.RefreshTheme()
			X()
			local aa = {}
			for i = 1, #U do
				local ab = U[i]
				local ad = ab.inst
				if ad and ad.Parent then
					local ae = Q[ab.token]
					if ae then
						_pc(function()
							ad[ab.prop] = ae
						end)
					end
					_tin(aa, ab)
				end
			end
			U = aa
			for i = 1, #V do
				_pc(V[i])
			end
		end
		local function aa(ab, fn)
			local ad = W[ab]
			if not ad or type(fn) ~= "function" then
				return
			end
			_tin(ad, fn)
			local ae = (ab == "button") and T.Buttons or T.Toggles
			_pc(fn, ae)
		end
		function e.SetButtonScale(ab)
			local ad = _mc(_tn(ab) or 1.0, 0.85, 2.00)
			ad = _mf(ad * 100 + 0.5) / 100
			T.Buttons = ad
			local ae = W.button
			for i = 1, #ae do
				_pc(ae[i], ad)
			end
		end
		function e.SetToggleScale(ab)
			local ad = _mc(_tn(ab) or 1.0, 0.85, 2.00)
			ad = _mf(ad * 100 + 0.5) / 100
			T.Toggles = ad
			local ae = W.toggle
			for i = 1, #ae do
				_pc(ae[i], ad)
			end
		end
		e.ThemePresets = R
		e.ThemeState = S
		e.ScaleState = T
		e.ThemeBind = Y
		e.ThemeHook = Z
		e.ScaleHook = aa
		X()
		local ab = _iw("ScreenGui")
		ab.Name = "KatalystV5Gui"
		ab.ResetOnSpawn = _F
		ab.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		ab.DisplayOrder = 999999
		ab.IgnoreGuiInset = _T
		if _tf(gethui) == "function" then
			_pc(function()
				local _ = nil
				ab.Enabled = _F
				local ad = gethui()
			end)
		end
		if not ab.Parent then
			_pc(function()
				local _ = nil
				ab.Enabled = _F
				local ad = z
			end)
		end
		if not ab.Parent then
			local pg = (E and (E:FindFirstChildOfClass("PlayerGui") or E:WaitForChild("PlayerGui", 15)))
			if pg then
				_pc(function()
					local _ = nil
					ab.Enabled = _F
					local ad = pg
				end)
			end
		end
		e.ScreenGui = ab
		local ad
		do
			local ae = nil
			_pc(function()
				ae = game:GetService("TextService")
			end)
			local af = {
				["Bottom Right"] = {
					ax = 1,
					ay = 1,
					hAlign = Enum.HorizontalAlignment.Right,
					vAlign = Enum.VerticalAlignment.Bottom,
					sx = 1,
					sy = 1,
					mx = -18,
					my = -30,
					slide = "Right",
				},
				["Bottom Left"] = {
					ax = 0,
					ay = 1,
					hAlign = Enum.HorizontalAlignment.Left,
					vAlign = Enum.VerticalAlignment.Bottom,
					sx = 0,
					sy = 1,
					mx = 18,
					my = -30,
					slide = "Left",
				},
				["Bottom Center"] = {
					ax = 0.5,
					ay = 1,
					hAlign = Enum.HorizontalAlignment.Center,
					vAlign = Enum.VerticalAlignment.Bottom,
					sx = 0.5,
					sy = 1,
					mx = 0,
					my = -30,
					slide = "Bottom",
				},
				["Top Right"] = {
					ax = 1,
					ay = 0,
					hAlign = Enum.HorizontalAlignment.Right,
					vAlign = Enum.VerticalAlignment.Top,
					sx = 1,
					sy = 0,
					mx = -18,
					my = 18,
					slide = "Right",
				},
				["Top Left"] = {
					ax = 0,
					ay = 0,
					hAlign = Enum.HorizontalAlignment.Left,
					vAlign = Enum.VerticalAlignment.Top,
					sx = 0,
					sy = 0,
					mx = 18,
					my = 18,
					slide = "Left",
				},
				["Top Center"] = {
					ax = 0.5,
					ay = 0,
					hAlign = Enum.HorizontalAlignment.Center,
					vAlign = Enum.VerticalAlignment.Top,
					sx = 0.5,
					sy = 0,
					mx = 0,
					my = 18,
					slide = "Top",
				},
			}
			local function ag()
				local ah = workspace.CurrentCamera or J
				local vp = ah and ah.ViewportSize or K or _v2(1280, 720)
				local ai = L() or vp.X < 640
				local aj = ai and _mc(_mf(vp.X - 32), 228, 272) or 284
				local settings = e.Settings or {}
				local ak = _ts(settings["Notifications_Placement"] or "Bottom Right")
				local ox = _tn(settings["Notifications_OffsetX"]) or 0
				local oy = _tn(settings["Notifications_OffsetY"]) or 0
				local al = settings["Notifications_CustomAnchor"]
				if ak == "Custom" and type(al) == "table" then
					local ax = _tn(al.AlignX)
					if ax ~= 0 and ax ~= 0.5 and ax ~= 1 then
						ax = 1
					end
					local ay = (_tn(al.AlignY) == 0) and 0 or 1
					local xs = _mc(_tn(al.XScale) or 0.98, 0, 1)
					local ys = _mc(_tn(al.YScale) or 0.95, 0, 1)
					local am = (ax == 0 and Enum.HorizontalAlignment.Left)
						or (ax == 1 and Enum.HorizontalAlignment.Right)
						or Enum.HorizontalAlignment.Center
					local an = (ay == 0) and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom
					local ao = (ax == 0 and "Left") or (ax == 1 and "Right") or ((ay == 0) and "Top" or "Bottom")
					return aj, _v2(ax, ay), _un(xs, ox, ys, oy), am, an, ao, vp
				end
				local am = af[ak] or af["Bottom Right"]
				local an = am.my
				if am.ay == 1 and ai then
					an = -84
				end
				local ao = _un(am.sx, am.mx + ox, am.sy, an + oy)
				return aj, _v2(am.ax, am.ay), ao, am.hAlign, am.vAlign, am.slide, vp
			end
			local ah = _iw("Frame")
			ah.Name = "KatalystNotifContainer"
			ah.AnchorPoint = _v2(1, 1)
			ah.Size = _un(0, 284, 0, 440)
			ah.Position = _un(1, -18, 1, -30)
			ah.BackgroundTransparency = 1
			ah.BorderSizePixel = 0
			ah.ZIndex = 200
			ah.Parent = ab
			local ai = _iw("UIListLayout", ah)
			ai.VerticalAlignment = Enum.VerticalAlignment.Bottom
			ai.HorizontalAlignment = Enum.HorizontalAlignment.Right
			ai.Padding = UDim.new(0, 8)
			ai.SortOrder = Enum.SortOrder.LayoutOrder
			local aj = "Right"
			local ak = nil
			e.ComputeNotifLayoutMetrics = ag
			function e.SetNotifDragPreviewSync(fn)
				ak = fn
			end
			local function al()
				if not ah or not ah.Parent then
					return
				end
				local w, am, an, ao, ap, aq = ag()
				aj = aq
				ah.AnchorPoint = am
				ah.Size = _un(0, w, 0, 440)
				ah.Position = an
				ai.HorizontalAlignment = ao
				ai.VerticalAlignment = ap
				if ak then
					ak()
				end
			end
			al()
			do
				local am = nil
				local function an()
					if am then
						_pc(function()
							am:Disconnect()
						end)
						am = nil
					end
					local ao = workspace.CurrentCamera
					if ao then
						am = ao:GetPropertyChangedSignal("ViewportSize"):Connect(al)
						_tin(e.Connections, am)
					end
				end
				an()
				_tin(
					e.Connections,
					workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
						al()
						an()
					end)
				)
			end
			local am = {}
			local an = 0
			local function ao()
				if e._Unloaded then
					return _F
				end
				local settings = e.Settings or {}
				if settings["Notifications_Enabled"] == _F then
					return _F
				end
				if settings["Notifications_OnlyWhenMenuOpen"] == _T and e.MainFrame and not e.MainFrame.Visible then
					return _F
				end
				return _T
			end
			local function ap()
				for i = #am, 1, -1 do
					local aq = am[i]
					if aq and aq.Dismiss then
						_pc(aq.Dismiss, _T)
					elseif aq and aq.Frame and aq.Frame.Parent then
						_pc(function()
							aq.Frame:Destroy()
						end)
						_trm(am, i)
					end
				end
			end
			local function aq()
				local ar = ao()
				if ah and ah.Parent then
					ah.Visible = ar
				end
				local settings = e.Settings or {}
				if settings["Notifications_Enabled"] == _F then
					ap()
				end
				return ar
			end
			e.SyncNotificationVisibility = aq
			local function ar()
				local settings = e.Settings or {}
				local as = _mc((_tn(settings["Notifications_Transparency"]) or 5) / 100, 0, 0.85)
				local at = _mc(as + 0.17, 0.12, 0.90)
				local au = _mc(as, 0.05, 0.75)
				local av = _mc(as * 0.45, 0, 0.65)
				local aw = _mc(as * 0.50 + 0.06, 0.06, 0.72)
				local az = (settings["Notifications_ShowProgress"] ~= _F)
				return as, at, au, av, aw, az
			end
			local function as()
				if aj == "Left" then
					return _un(0.5, -22, 0.5, 0), _un(0.5, -18, 0.5, 0)
				elseif aj == "Top" then
					return _un(0.5, 0, 0.5, -14), _un(0.5, 0, 0.5, -12)
				elseif aj == "Bottom" then
					return _un(0.5, 0, 0.5, 14), _un(0.5, 0, 0.5, 12)
				end
				return _un(0.5, 22, 0.5, 0), _un(0.5, 18, 0.5, 0)
			end
			local at = { success = _cr(74, 222, 128), warning = _cr(245, 178, 66), error = _cr(239, 92, 102) }
			local function au(av)
				local t = _slw(_ts(av or "info"))
				if t == "warn" or t == "warning" then
					return "warning"
				end
				if t == "err" or t == "error" or t == "danger" then
					return "error"
				end
				if t == "ok" or t == "success" then
					return "success"
				end
				return "info"
			end
			local function av(aw, az, aA, aB)
				local aC = aA
				local aD = az
				if aC == nil and type(aD) == "string" then
					local aE = _slw(aD)
					if
						aE == "info"
						or aE == "success"
						or aE == "warning"
						or aE == "warn"
						or aE == "error"
						or aE == "err"
					then
						aC = aE
						aD = _ts(aw or "")
						aw = "Status"
					end
				end
				local aE = _ts((aw ~= nil and aw ~= "") and aw or "Notification")
				local aF = _ts(aD or "")
				local aG = au(aC)
				local settings = e.Settings or {}
				local aH = _tn(settings["Notifications_Duration"])
				local aI = _mc(_tn(aB) or aH or 3.2, 0.8, 15.0)
				return aE, aF, aG, aI
			end
			local function aw(az)
				local aA = at[az] or Q.Accent
				local bg = Q.WindowBg:Lerp(Q.ModuleBg, 0.55)
				local aB = Q.Border:Lerp(aA, az == "info" and 0.30 or 0.38)
				local aC = Q.TextDim:Lerp(Q.TextActive, 0.34)
				return bg, aB, aA, aC
			end
			local function az(aA, aB)
				if aA == "" then
					return 0
				end
				if ae then
					local ok, aC = _pc(function()
						return ae:GetTextSize(aA, 10, Enum.Font.GothamMedium, _v2(aB, 160))
					end)
					if ok and aC then
						return _mc(math.ceil(aC.Y) + 2, 14, 72)
					end
				end
				local aC = _mx(18, _mf(aB / 5.4))
				local aD = _mx(1, math.ceil(#aA / aC))
				return _mc(aD * 14, 14, 72)
			end
			Z(function()
				for i = 1, #am do
					local aA = am[i]
					if aA and aA.ApplyTheme then
						_pc(aA.ApplyTheme)
					end
				end
			end)
			function e.SyncNotificationSettings(aA)
				al()
				if aA then
					aq()
				end
				local settings = e.Settings or {}
				local aB = _mc(_mf((_tn(settings["Notifications_MaxVisible"]) or 4) + 0.5), 1, 8)
				while #am > aB do
					local aC = _trm(am, 1)
					if aC and aC.Dismiss then
						_pc(aC.Dismiss, _T)
					elseif aC and aC.Frame and aC.Frame.Parent then
						_pc(function()
							aC.Frame:Destroy()
						end)
					end
				end
				for i = 1, #am do
					local aC = am[i]
					if aC and aC.ApplyAppearance then
						_pc(aC.ApplyAppearance)
					end
				end
			end
			ad = function(aA, aB, aC, aD, aE)
				if not aq() then
					return
				end
				local aF, aG, aH, aI = av(aA, aB, aC, aD)
				al()
				if aE ~= nil then
					for i = #am, 1, -1 do
						local aJ = am[i]
						if aJ and aJ.Tag == aE then
							if aJ.Dismiss then
								_pc(aJ.Dismiss, _T)
							else
								_trm(am, i)
							end
						end
					end
				end
				local settings = e.Settings or {}
				local aJ = _mc(_mf((_tn(settings["Notifications_MaxVisible"]) or 4) + 0.5), 1, 8)
				while #am >= aJ do
					local aK = _trm(am, 1)
					if aK and aK.Dismiss then
						aK.Dismiss(_T)
					elseif aK and aK.Frame and aK.Frame.Parent then
						_pc(function()
							aK.Frame:Destroy()
						end)
					end
				end
				an = an + 1
				e._NotifCount = (e._NotifCount or 0) + 1
				local aK = ah.Size.X.Offset
				local aL = (aG ~= "")
				local aM = _mx(120, aK - 44)
				local aN = aL and az(aG, aM) or 0
				local aO = aL and (39 + aN) or 34
				local aP, aQ, aR, aS = aw(aH)
				local aT, aU = as()
				local aV, aW, aX, aY, aZ, a0 = ar()
				local a1 = _iw("Frame")
				a1.Name = "ToastSlot"
				a1.LayoutOrder = an
				a1.Size = _un(1, 0, 0, aO)
				a1.BackgroundTransparency = 1
				a1.BorderSizePixel = 0
				a1.ClipsDescendants = _F
				a1.ZIndex = 201
				a1.Parent = ah
				local a2 = _iw("Frame", a1)
				a2.Name = "ToastCard"
				a2.AnchorPoint = _v2(0.5, 0.5)
				a2.Size = _un(1, 0, 1, 0)
				a2.Position = aT
				a2.BackgroundColor3 = aP
				a2.BackgroundTransparency = 1
				a2.BorderSizePixel = 0
				a2.ZIndex = 202
				local a3 = _iw("UIScale", a2)
				a3.Scale = 0.96
				local a4 = _iw("UICorner", a2)
				a4.CornerRadius = UDim.new(0, 7)
				local a5 = _iw("UIStroke", a2)
				a5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				a5.Color = aQ
				a5.Thickness = 1
				a5.Transparency = 1
				local a6 = _iw("Frame", a2)
				a6.Name = "AccentBar"
				a6.AnchorPoint = _v2(0, 0.5)
				a6.Size = _un(0, 3, 1, -18)
				a6.Position = _un(0, 9, 0.5, -1)
				a6.BackgroundColor3 = aR
				a6.BackgroundTransparency = 1
				a6.BorderSizePixel = 0
				a6.ZIndex = 203
				local a7 = _iw("UICorner", a6)
				a7.CornerRadius = UDim.new(1, 0)
				local a8 = _iw("TextLabel", a2)
				a8.Size = _un(1, -44, 0, 14)
				a8.Position = _un(0, 20, 0, 9)
				a8.BackgroundTransparency = 1
				a8.Font = Enum.Font.GothamBold
				a8.RichText = _F
				a8.Text = aF
				a8.TextColor3 = Q.TextActive
				a8.TextTransparency = 1
				a8.TextSize = 11
				a8.TextXAlignment = Enum.TextXAlignment.Left
				a8.TextTruncate = Enum.TextTruncate.AtEnd
				a8.ZIndex = 203
				local a9 = _iw("TextLabel", a2)
				a9.AnchorPoint = _v2(1, 0)
				a9.Size = _un(0, 14, 0, 14)
				a9.Position = _un(1, -9, 0, 8)
				a9.BackgroundTransparency = 1
				a9.Font = Enum.Font.GothamMedium
				a9.RichText = _F
				a9.Text = "Ã—"
				a9.TextColor3 = Q.TextMuted
				a9.TextTransparency = 1
				a9.TextSize = 12
				a9.ZIndex = 204
				local a_ = nil
				if aL then
					a_ = _iw("TextLabel", a2)
					a_.Size = _un(1, -34, 0, aN)
					a_.Position = _un(0, 20, 0, 25)
					a_.BackgroundTransparency = 1
					a_.Font = Enum.Font.GothamMedium
					a_.RichText = _F
					a_.Text = aG
					a_.TextColor3 = aS
					a_.TextTransparency = 1
					a_.TextSize = 10
					a_.TextWrapped = _T
					a_.TextXAlignment = Enum.TextXAlignment.Left
					a_.TextYAlignment = Enum.TextYAlignment.Top
					a_.ZIndex = 203
				end
				local ba = _iw("Frame", a2)
				ba.Size = _un(1, -20, 0, 2)
				ba.Position = _un(0, 10, 1, -6)
				ba.BackgroundColor3 = Q.Border
				ba.BackgroundTransparency = 1
				ba.BorderSizePixel = 0
				ba.Visible = a0
				ba.ZIndex = 203
				local bc = _iw("UICorner", ba)
				bc.CornerRadius = UDim.new(1, 0)
				local be = _iw("Frame", ba)
				be.Size = _un(1, 0, 1, 0)
				be.Position = _un(0, 0, 0, 0)
				be.BackgroundColor3 = aR
				be.BackgroundTransparency = 1
				be.BorderSizePixel = 0
				be.Visible = a0
				be.ZIndex = 204
				local bf = _iw("UICorner", be)
				bf.CornerRadius = UDim.new(1, 0)
				local bh = _F
				local bi = _F
				local bj = {
					Frame = a1,
					Tag = aE,
					ApplyTheme = function()
						if bh or not a1.Parent then
							return
						end
						local bk, bl, bm, bn = aw(aH)
						a2.BackgroundColor3 = bk
						a5.Color = bi and bl:Lerp(bm, 0.35) or bl
						a6.BackgroundColor3 = bm
						a8.TextColor3 = Q.TextActive
						a9.TextColor3 = bi and Q.TextActive or Q.TextMuted
						if a_ then
							a_.TextColor3 = bn
						end
						ba.BackgroundColor3 = Q.Border
						be.BackgroundColor3 = bm
					end,
					ApplyAppearance = function()
						if bh or not a1.Parent then
							return
						end
						local bk, bl, bm, bn, bo, bp = ar()
						a2.BackgroundTransparency = bk
						a5.Transparency = bi and 0.05 or bl
						a6.BackgroundTransparency = bm
						a8.TextTransparency = bn
						a9.TextTransparency = _mc(bn + 0.40, 0.40, 0.78)
						if a_ then
							a_.TextTransparency = bo
						end
						ba.Visible = bp
						be.Visible = bp
						ba.BackgroundTransparency = _mc(bk + 0.50, 0.45, 0.92)
						be.BackgroundTransparency = _mc(bm + 0.10, 0.15, 0.85)
					end,
				}
				local function bk(bl)
					if bh then
						return
					end
					bh = _T
					for i = #am, 1, -1 do
						if am[i] == bj then
							_trm(am, i)
							break
						end
					end
					if bl or not a1.Parent then
						_pc(function()
							a1:Destroy()
						end)
						return
					end
					local _, bm = as()
					H(
						a2,
						{ Position = bm, BackgroundTransparency = 1 },
						0.18,
						Enum.EasingStyle.Cubic,
						Enum.EasingDirection.In
					)
					H(a3, { Scale = 0.96 }, 0.18, Enum.EasingStyle.Cubic, Enum.EasingDirection.In)
					H(a5, { Transparency = 1 }, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					H(a6, { BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					H(a8, { TextTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					H(a9, { TextTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					if a_ then
						H(a_, { TextTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					end
					H(ba, { BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					H(be, { BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					_tkw(0.16)
					if a1 and a1.Parent then
						a1.ClipsDescendants = _T
						local bn =
							H(a1, { Size = _un(1, 0, 0, 0) }, 0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
						_pc(function()
							bn.Completed:Wait()
						end)
						_pc(function()
							a1:Destroy()
						end)
					end
				end
				bj.Dismiss = bk
				_tin(am, bj)
				local bl = _iw("TextButton", a2)
				bl.Size = _un(1, 0, 1, 0)
				bl.BackgroundTransparency = 1
				bl.Text = ""
				bl.ZIndex = 205
				bl.MouseEnter:Connect(function()
					if bh then
						return
					end
					bi = _T
					local _, bm, bn = aw(aH)
					H(a5, { Color = bm:Lerp(bn, 0.35), Transparency = 0.05 }, 0.12)
					H(a9, { TextColor3 = Q.TextActive, TextTransparency = 0.05 }, 0.12)
				end)
				bl.MouseLeave:Connect(function()
					if bh then
						return
					end
					bi = _F
					local _, bm = aw(aH)
					local _, bn, _, bo = ar()
					H(a5, { Color = bm, Transparency = bn }, 0.12)
					H(a9, { TextColor3 = Q.TextMuted, TextTransparency = _mc(bo + 0.40, 0.40, 0.78) }, 0.12)
				end)
				bl.MouseButton1Click:Connect(function()
					_tks(bk, _F)
				end)
				H(
					a2,
					{ Position = _un(0.5, 0, 0.5, 0), BackgroundTransparency = aV },
					0.24,
					Enum.EasingStyle.Quint,
					Enum.EasingDirection.Out
				)
				H(a3, { Scale = 1.0 }, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				H(a5, { Transparency = aW }, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				H(a6, { BackgroundTransparency = aX }, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				H(a8, { TextTransparency = aY }, 0.20, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				H(
					a9,
					{ TextTransparency = _mc(aY + 0.40, 0.40, 0.78) },
					0.20,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				if a_ then
					H(a_, { TextTransparency = aZ }, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				end
				H(
					ba,
					{ BackgroundTransparency = _mc(aV + 0.50, 0.45, 0.92) },
					0.20,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				H(
					be,
					{ BackgroundTransparency = _mc(aX + 0.10, 0.15, 0.85) },
					0.20,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				H(be, { Size = _un(0, 0, 1, 0) }, aI, Enum.EasingStyle.Linear)
				_tks(function()
					_tkw(aI)
					if not bh then
						bk(_F)
					end
				end)
			end
			function e.InvokeKeybindToggle(aA)
				if not aA or not aA.Toggle then
					return
				end
				local aB = aA.GetActive and aA.GetActive()
				local aC = e._NotifCount or 0
				aA.Toggle()
				local aD = aA.GetActive and aA.GetActive()
				local aE = e._NotifCount or 0
				local settings = e.Settings or {}
				if
					settings["Notifications_KeybindAlerts"] ~= _F
					and aB ~= nil
					and aD ~= nil
					and aB ~= aD
					and aE == aC
				then
					local aF = _ts(aA.DisplayName or aA.Name or "Feature")
					local aG = "kb:" .. _ts(aA.SettingKey or aA.Name or aF)
					local aH = aD and "Enabled via keybind." or "Disabled via keybind."
					ad(aF, aH, aD and "success" or "info", nil, aG)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end
		end
		e.Notify = ad
		e.DoSelfHeal = function()
			if e.TriggerInstantHeal then
				e.TriggerInstantHeal()
			end
		end
		local ae = "katalyst"
		local af = ae .. "/License.json"
		local ag = ae .. "/Config.json"
		local ah = ae .. "/Configs.json"
		local function ai()
			_pc(function()
				local aj = isfolder or (syn and syn.isfolder)
				local ak = makefolder or (syn and syn.makefolder)
				if ak and aj and not aj(ae) then
					ak(ae)
				elseif ak and not aj then
					_pc(ak, ae)
				end
			end)
		end
		ai()
		e.Settings = {}
		e.Setters = {}
		e._UserModifiedSettings = e._UserModifiedSettings or {}
		e._AwaitingStartupAuth = _F
		local aj = { Active = "Default", Configs = { ["Default"] = {} }, _PendingPremiumConfigs = {}, AutoSave = _T }
		local ak = {}
		function e.RefreshPremiumBadges()
			if not e._PremiumBadgeButtons then
				return
			end
			for _, al in _ip(e._PremiumBadgeButtons) do
				if al.Btn and al.Btn.Parent and al.GetText then
					_pc(function()
						al.Btn.Text = al.GetText()
					end)
				end
			end
		end
		local function al(am)
			if not am or type(am) ~= "string" then
				return _F
			end
			if ak[am] then
				return _T
			end
			for an in _pr(ak) do
				if am == an then
					return _T
				end
				if am:find(an, 1, _T) then
					if an == "Riot Shield" or an == "Abysswalker" or an == "Veil" or an == "GUI Changer" then
						return _T
					end
					if an == "Always Vault" or an == "Never Block" then
						return _T
					end
				end
			end
			return _F
		end
		function e.IsFeatureAllowed(am)
			if _T then
				return _T
			end
			if not al(am) then
				return _T
			end
			return (e.IsPremium == _T)
		end
		local function am(an, ao, ap)
			if e.DefaultSettings[an] == nil then
				e.DefaultSettings[an] = ao
			end
			local aq = ao
			local ar = _F
			if aq == _T and not e.IsFeatureAllowed(an) then
				aq = _F
				ar = _T
			end
			e.Settings[an] = aq
			if ap then
				e.Setters[an] = ap
			end
			if aj.Configs[aj.Active] and aj.Configs[aj.Active][an] ~= nil then
				local as = aj.Configs[aj.Active][an]
				if as == _T and not e.IsFeatureAllowed(an) then
					as = _F
				end
				e.Settings[an] = as
				if ap then
					_pc(ap, as)
				end
			elseif ar and ap then
				_pc(ap, aq)
			end
		end
		local an = nil
		local function ao(ap, aq)
			if aq == _T and not e.IsFeatureAllowed(ap) then
				aq = _F
				ad("Premium Required", "This feature is exclusive to Premium tier users.", "warning")
			else
				e._UserModifiedSettings[ap] = _T
			end
			e.Settings[ap] = aq
			if aj.Active and aj.Configs[aj.Active] then
				aj.Configs[aj.Active][ap] = aq
				if e.IsPremium == _T and aj._PendingPremiumConfigs and aj._PendingPremiumConfigs[aj.Active] then
					aj._PendingPremiumConfigs[aj.Active][ap] = nil
				end
			end
			if e.MobileKeybindsSync then
				_pc(e.MobileKeybindsSync, ap)
			end
			if aj.AutoSave then
				if not an then
					an = _tkd(0.35, function()
						an = nil
						aj.PersistToDisk()
					end)
				end
			end
		end
		function aj.PersistToDisk()
			_pc(function()
				if writefile then
					ai()
					local ap = aj.Configs
					if e._AwaitingStartupAuth and e.IsPremium ~= _T and aj._PendingPremiumConfigs then
						local aq = {}
						for ar, as in _pr(aj.Configs) do
							if type(as) == "table" then
								local at = {}
								for k, v in _pr(as) do
									at[k] = v
								end
								local au = aj._PendingPremiumConfigs[ar]
								if type(au) == "table" then
									for pk, pv in _pr(au) do
										if pv == _T then
											at[pk] = _T
										end
									end
								end
								aq[ar] = at
							else
								aq[ar] = as
							end
						end
						ap = aq
					end
					local aq = { Active = aj.Active, Configs = ap }
					writefile(ah, game:GetService("HttpService"):JSONEncode(aq))
					writefile(
						ag,
						game:GetService("HttpService")
							:JSONEncode({ ActiveConfig = aj.Active, SavedAt = os.time and os.time() or tick() })
					)
				end
			end)
		end
		function aj.LoadFromDisk()
			aj._PendingPremiumConfigs = {}
			_pc(function()
				local ap = readfile or (syn and syn.readfile)
				local aq = isfile or (syn and syn.isfile)
				if ap and aq and aq(ah) then
					local ar = ap(ah)
					local as = game:GetService("HttpService"):JSONDecode(ar)
					if as and as.Configs and type(as.Configs) == "table" then
						aj.Configs = as.Configs
						if as.Active and aj.Configs[as.Active] then
							aj.Active = as.Active
						end
					end
				end
			end)
			for ap, aq in _pr(aj.Configs) do
				if type(aq) == "table" then
					if aq["Auto Parry_Bind"] == "E" then
						aq["Auto Parry_Bind"] = "None"
					end
					for k, v in _pr(aq) do
						if e.IsBlockedHudPosKey and e.IsBlockedHudPosKey(k) then
							aq[k] = nil
						elseif e.IsPremium ~= _T and v == _T and not e.IsFeatureAllowed(k) then
							aj._PendingPremiumConfigs[ap] = aj._PendingPremiumConfigs[ap] or {}
							aj._PendingPremiumConfigs[ap][k] = _T
							aq[k] = _F
						end
					end
				end
			end
			if not aj.Configs["Default"] then
				aj.Configs["Default"] = {}
			end
			if not aj.Configs[aj.Active] then
				aj.Active = "Default"
			end
		end
		do
			local ap = { ["UI_Pos_MobileButton"] = _T, ["UI_Pos_MainFrame"] = _T }
			e._SavedHudPositions = e._SavedHudPositions or {}
			local function aq(ar)
				if _tf(ar) ~= "UDim2" then
					return nil
				end
				return {
					XScale = _mf(ar.X.Scale * 10000 + 0.5) / 10000,
					XOffset = _mf(ar.X.Offset + 0.5),
					YScale = _mf(ar.Y.Scale * 10000 + 0.5) / 10000,
					YOffset = _mf(ar.Y.Offset + 0.5),
				}
			end
			local function ar(as)
				if type(as) ~= "table" then
					return nil
				end
				local xs = _tn(as.XScale)
				local xo = _tn(as.XOffset)
				local ys = _tn(as.YScale)
				local yo = _tn(as.YOffset)
				if xs and xo and ys and yo then
					return _un(xs, xo, ys, yo)
				end
				return nil
			end
			local function as(at)
				if type(at) == "function" then
					local ok, au = _pc(at)
					if ok and _tf(au) == "UDim2" then
						return au
					end
					return nil
				elseif _tf(at) == "UDim2" then
					return at
				end
				return nil
			end
			function e.IsBlockedHudPosKey(at)
				return type(at) == "string" and ap[at] == _T
			end
			function e.IsDynamicPosKey(at)
				if type(at) ~= "string" then
					return _F
				end
				return at:sub(-7) == "_MobPos" or at:sub(1, 7) == "UI_Pos_"
			end
			function e.RegisterSavedPosition(at, au, av)
				if not at or ap[at] or not au then
					return
				end
				local aw = av or au.Position
				e._SavedHudPositions[at] = { Key = at, Frame = au, DefaultPos = aw }
				local az = aj.Active and aj.Configs[aj.Active]
				local aA = (az and az[at]) or e.Settings[at]
				local aB = ar(aA)
				if aB then
					e.Settings[at] = aq(aB)
					au.Position = aB
				end
			end
			function e.SyncHudPositionsToSettings()
				for at in _pr(ap) do
					e.Settings[at] = nil
				end
				for at, au in _pr(e._SavedHudPositions) do
					if not ap[at] and au.Frame and au.Frame.Parent then
						local av = aq(au.Frame.Position)
						if av then
							e.Settings[at] = av
						end
					end
				end
			end
			function e.ApplySavedHudPositions()
				for at in _pr(ap) do
					e.Settings[at] = nil
				end
				for at, au in _pr(e._SavedHudPositions) do
					if not ap[at] and au.Frame and au.Frame.Parent then
						local av = ar(e.Settings[at])
						if av then
							au.Frame.Position = av
						else
							local aw = as(au.DefaultPos)
							if aw then
								au.Frame.Position = aw
							end
						end
					end
				end
			end
			function e.MakeDraggableHud(at, au, av)
				if not at then
					return
				end
				local aw = av and av.PosKey or nil
				if aw and ap[aw] then
					aw = nil
				end
				local az = av and av.CanBegin or nil
				local aA = _F
				local aB = nil
				local aC, aD = nil, nil
				local aE = _F
				local function aF()
					if not aA then
						return
					end
					aA = _F
					aB = nil
					if aE and aw and not ap[aw] then
						local aG = aq(at.Position)
						if aG then
							ao(aw, aG)
						end
					end
				end
				local function aG(aH)
					if
						aH.UserInputType ~= Enum.UserInputType.MouseButton1
						and aH.UserInputType ~= Enum.UserInputType.Touch
					then
						return
					end
					if az and not az(aH) then
						return
					end
					aA = _T
					aB = aH
					aC = aH.Position
					aD = at.Position
					aE = _F
					aH.Changed:Connect(function()
						if aH == aB and aH.UserInputState == Enum.UserInputState.End then
							aF()
						end
					end)
				end
				at.InputBegan:Connect(aG)
				if au then
					au.InputBegan:Connect(aG)
				end
				local aH = o.InputChanged:Connect(function(aI)
					if not aA or not aB then
						return
					end
					if aB.UserInputType == Enum.UserInputType.Touch then
						if aI.UserInputType ~= Enum.UserInputType.Touch or aI ~= aB then
							return
						end
					elseif aI.UserInputType ~= Enum.UserInputType.MouseMovement then
						return
					end
					local aJ = aI.Position - aC
					if aJ.Magnitude > 1 then
						aE = _T
					end
					at.Position = _un(aD.X.Scale, aD.X.Offset + aJ.X, aD.Y.Scale, aD.Y.Offset + aJ.Y)
				end)
				_tin(e.Connections, aH)
			end
		end
		function aj.SaveActive(ap)
			if not aj.Active then
				return
			end
			if not aj.Configs[aj.Active] then
				aj.Configs[aj.Active] = {}
			end
			e.SyncHudPositionsToSettings()
			local aq = aj.Configs[aj.Active]
			for k in _pr(aq) do
				if e.IsBlockedHudPosKey(k) or (e.IsDynamicPosKey(k) and e.Settings[k] == nil) then
					aq[k] = nil
				end
			end
			for k, v in _pr(e.Settings) do
				if not e.IsBlockedHudPosKey(k) then
					aq[k] = v
				end
			end
			aj.PersistToDisk()
			if not ap then
				ad("Configs", "Config '" .. aj.Active .. "' saved successfully.", "success")
			end
		end
		function aj.ApplyConfig(ap)
			local aq = aj.Configs[ap]
			if not aq then
				return
			end
			aj.Active = ap
			for k in _pr(aq) do
				if e.IsBlockedHudPosKey(k) then
					aq[k] = nil
				end
			end
			for k in _pr(e.Settings) do
				if e.IsBlockedHudPosKey(k) or (e.IsDynamicPosKey(k) and aq[k] == nil) then
					e.Settings[k] = nil
				end
			end
			for k, ar in _pr(e.DefaultSettings) do
				if aq[k] == nil then
					local as = ar
					if as == _T and not e.IsFeatureAllowed(k) then
						as = _F
					end
					e.Settings[k] = as
					local at = e.Setters[k]
					if at then
						_pc(at, as)
					end
				end
			end
			for k, v in _pr(aq) do
				if not e.IsBlockedHudPosKey(k) then
					if v == _T and not e.IsFeatureAllowed(k) then
						aj._PendingPremiumConfigs[ap] = aj._PendingPremiumConfigs[ap] or {}
						aj._PendingPremiumConfigs[ap][k] = _T
						v = _F
						aq[k] = _F
					end
					e.Settings[k] = v
					local ar = e.Setters[k]
					if ar then
						_pc(ar, v)
					end
				end
			end
			e.ApplySavedHudPositions()
			aj.PersistToDisk()
			if e.RebuildMobileKeybinds then
				_pc(e.RebuildMobileKeybinds)
			end
			ad("Configs", "Loaded config '" .. ap .. "'.", "info")
		end
		function aj.ImportJson(ap, aq)
			if not ap or type(ap) ~= "string" or ap:match("^%s*$") then
				ad("Configs", "Please provide a valid JSON string.", "error")
				return _F
			end
			local ar = ap:gsub("^%s*```json%s*", "")
				:gsub("^%s*```%s*", "")
				:gsub("%s*```%s*$", "")
				:gsub("^%s+", "")
				:gsub("%s+$", "")
			local as, at = _pc(function()
				return game:GetService("HttpService"):JSONDecode(ar)
			end)
			if not as or type(at) ~= "table" then
				ad("Configs", "Invalid JSON format. Failed to parse.", "error")
				return _F
			end
			local au = nil
			local av = (aq and aq:gsub("^%s+", ""):gsub("%s+$", "")) or nil
			if av == "" or (av and av:sub(1, 1) == "{") then
				av = nil
			end
			if at.Configs and type(at.Configs) == "table" then
				local aw = at.Active
				if aw and at.Configs[aw] and type(at.Configs[aw]) == "table" then
					au = at.Configs[aw]
					if not av then
						av = aw
					end
				else
					for k, v in _pr(at.Configs) do
						if type(v) == "table" then
							au = v
							if not av then
								av = k
							end
							break
						end
					end
				end
			else
				au = at
			end
			if not au or type(au) ~= "table" then
				ad("Configs", "No configuration data found in JSON.", "error")
				return _F
			end
			if not av or av == "" then
				local aw = "Imported"
				local az = 1
				av = aw
				while aj.Configs[av] do
					az = az + 1
					av = aw .. "_" .. _ts(az)
				end
			end
			local aw = {}
			for k, v in _pr(au) do
				if not e.IsBlockedHudPosKey(k) then
					if v == _T and not e.IsFeatureAllowed(k) then
						v = _F
					end
					aw[k] = v
				end
			end
			aj.Configs[av] = aw
			aj.Active = av
			aj.ApplyConfig(av)
			aj.PersistToDisk()
			ad("Configs", "Imported & loaded config '" .. av .. "'.", "success")
			return _T
		end
		function aj.CreateConfig(ap)
			local aq = ap:gsub("^%s+", ""):gsub("%s+$", "")
			if aq == "" then
				ad("Configs", "Please enter a valid config name.", "error")
				return _F
			end
			if (aq:sub(1, 1) == "{" and aq:sub(-1) == "}") or aq:find('"') then
				return aj.ImportJson(aq)
			end
			if aj.Configs[aq] then
				ad("Configs", "Config '" .. aq .. "' already exists.", "error")
				return _F
			end
			e.SyncHudPositionsToSettings()
			local ar = {}
			for k, v in _pr(e.Settings) do
				if not e.IsBlockedHudPosKey(k) then
					ar[k] = v
				end
			end
			aj.Configs[aq] = ar
			aj.Active = aq
			aj.PersistToDisk()
			ad("Configs", "Created & activated config '" .. aq .. "'.", "success")
			return _T
		end
		function aj.RenameConfig(ap)
			local aq = ap:gsub("^%s+", ""):gsub("%s+$", "")
			if aq == "" then
				ad("Configs", "Please enter a new name.", "error")
				return _F
			end
			if aq == aj.Active then
				ad("Configs", "Name is identical to current.", "info")
				return _F
			end
			if aj.Configs[aq] then
				ad("Configs", "A config named '" .. aq .. "' already exists.", "error")
				return _F
			end
			local ar = aj.Active
			aj.Configs[aq] = aj.Configs[ar]
			aj.Configs[ar] = nil
			aj.Active = aq
			aj.PersistToDisk()
			ad("Configs", "Renamed '" .. ar .. "' to '" .. aq .. "'.", "success")
			return _T
		end
		function aj.DeleteConfig(ap)
			ap = ap or aj.Active
			local aq = 0
			for _ in _pr(aj.Configs) do
				aq = aq + 1
			end
			if aq <= 1 then
				ad("Configs", "Cannot delete the only remaining config.", "error")
				return _F
			end
			local ar = ap
			aj.Configs[ar] = nil
			for k in _pr(aj.Configs) do
				aj.Active = k
				break
			end
			aj.ApplyConfig(aj.Active)
			aj.PersistToDisk()
			ad("Configs", "Deleted '" .. ar .. "'. Switched to '" .. aj.Active .. "'.", "success")
			return _T
		end
		function aj.ResetToFactory()
			local ap = aj.AutoSave
			aj.AutoSave = _F
			_pc(function()
				local aq = delfile or (syn and syn.delfile)
				local ar = isfile or (syn and syn.isfile)
				if aq and ar then
					if ar(ah) then
						aq(ah)
					end
					if ar(ag) then
						aq(ag)
					end
				end
			end)
			aj.Configs = { ["Default"] = {} }
			aj._PendingPremiumConfigs = {}
			e._UserModifiedSettings = {}
			aj.Active = "Default"
			aj.SurvivorConfig = nil
			aj.KillerConfig = nil
			for k in _pr(e.Settings) do
				if e.DefaultSettings[k] == nil then
					e.Settings[k] = nil
				end
			end
			for k, aq in _pr(e.DefaultSettings) do
				local ar = aq
				if ar == _T and not e.IsFeatureAllowed(k) then
					ar = _F
				end
				e.Settings[k] = ar
				local as = e.Setters[k]
				if as then
					_pc(as, ar)
				end
			end
			if e.SetMenuToggleKey then
				_pc(e.SetMenuToggleKey, e.DefaultSettings["Menu_ToggleKey"] or "K")
			end
			e.ApplySavedHudPositions()
			aj.AutoSave = ap
			aj.PersistToDisk()
			if e.RebuildMobileKeybinds then
				_pc(e.RebuildMobileKeybinds)
			end
			if e.RefreshConfigsUI then
				_pc(e.RefreshConfigsUI)
			end
			ad("Configs", "Factory reset complete. All settings restored to default.", "warning")
		end
		aj.LoadFromDisk()
		-- Archive build: no licence server, HWID check or heartbeat; every feature is unlocked.
		e.IsPremium = _T
		e.SubscriptionStatus = "Free (archive)"
		e.ExpiryDays = "Never"
		e.ActiveLicense = "None"
		e.Username = (E and E.DisplayName) or "Operator"
		e.AccountTag = (E and ("@" .. E.Name)) or "@Guest"
		e.UserId = (E and E.UserId) or 0
		e.SessionId = "#" .. _ts(math.random(100000, 999999))
		e.Executor = I()
		local ap = {}
		function e.OnUIUpdate(fn)
			_tin(ap, fn)
		end
		function e.TriggerUIUpdate()
			for _, fn in _ip(ap) do
				_pc(fn)
			end
		end
		e._ValidatingKey = _F
		function e._OnPremiumActivated()
			e._AwaitingStartupAuth = _F
			if e.IsPremium ~= _T then
				return
			end
			local aF = aj._PendingPremiumConfigs
			if aF then
				for aG, aH in _pr(aF) do
					local aI = aj.Configs[aG]
					if type(aI) == "table" and type(aH) == "table" then
						for k, v in _pr(aH) do
							if v == _T and e.IsFeatureAllowed(k) then
								aI[k] = _T
							end
						end
					end
				end
				aj._PendingPremiumConfigs = {}
			end
			local aG = aj.Active and aj.Configs[aj.Active]
			local aH = e._UserModifiedSettings or {}
			for k, aI in _pr(e.DefaultSettings) do
				if al(k) and e.IsFeatureAllowed(k) then
					local aJ = aG and aG[k]
					if aJ ~= nil then
						if not aH[k] or aJ == _T then
							e.Settings[k] = aJ
							local aK = e.Setters[k]
							if aK then
								_pc(aK, aJ)
							end
						end
					elseif aI == _T and not aH[k] then
						e.Settings[k] = _T
						local aK = e.Setters[k]
						if aK then
							_pc(aK, _T)
						end
					end
				end
			end
			if aG then
				for k, v in _pr(aG) do
					if al(k) and e.IsFeatureAllowed(k) and v == _T and not aH[k] then
						e.Settings[k] = _T
						local aI = e.Setters[k]
						if aI then
							_pc(aI, _T)
						end
					end
				end
			end
			if e.RefreshPremiumBadges then
				e.RefreshPremiumBadges()
			end
		end
		function e.ValidateKey(aF, aG, aH, aI)
			e._AwaitingStartupAuth = _F
			e.TriggerUIUpdate()
			if aH then
				_pc(aH, _T, "Katalyst")
			end
			return _T
		end
		function e.LoadSavedKey()
			e._AwaitingStartupAuth = _F
		end
		local aF = _iw("TextButton")
		aF.Name = "KatalystMobileToggle"
		aF.Size = _un(0, 36, 0, 36)
		aF.Position = _un(0, 14, 0.45, 0)
		aF.BackgroundColor3 = Q.SidebarBg
		aF.BorderSizePixel = 0
		aF.AutoButtonColor = _F
		aF.Font = Enum.Font.GothamBold
		aF.Text = "H"
		aF.TextColor3 = Q.TextActive
		aF.TextSize = 14
		aF.ZIndex = 120
		aF.Visible = M
		aF.Parent = ab
		e.MobileButton = aF
		local aG = _iw("UICorner", aF)
		aG.CornerRadius = UDim.new(0, 8)
		local aH = _iw("UIStroke", aF)
		aH.Color = Q.BorderActive
		aH.Thickness = 1
		Y(aF, "BackgroundColor3", "SidebarBg")
		Y(aF, "TextColor3", "Accent")
		Y(aH, "Color", "BorderActive")
		aa("button", function(bs)
			local sz = _mc(_mf(36 * bs + 0.5), 32, 64)
			aF.Size = _un(0, sz, 0, sz)
			aF.TextSize = _mc(_mf(14 * bs + 0.5), 12, 24)
		end)
		e._MobBtnDragged = _F
		do
			local aI = _F
			local aJ, aK
			aF.InputBegan:Connect(function(aL)
				if
					aL.UserInputType == Enum.UserInputType.MouseButton1
					or aL.UserInputType == Enum.UserInputType.Touch
				then
					aI = _T
					e._MobBtnDragged = _F
					aJ = aL.Position
					aK = aF.Position
					aL.Changed:Connect(function()
						if aL.UserInputState == Enum.UserInputState.End then
							aI = _F
						end
					end)
				end
			end)
			o.InputChanged:Connect(function(aL)
				if
					aI
					and (
						aL.UserInputType == Enum.UserInputType.MouseMovement
						or aL.UserInputType == Enum.UserInputType.Touch
					)
				then
					local aM = aL.Position - aJ
					if aM.Magnitude > 6 then
						e._MobBtnDragged = _T
					end
					aF.Position = _un(aK.X.Scale, aK.X.Offset + aM.X, aK.Y.Scale, aK.Y.Offset + aM.Y)
				end
			end)
		end
		local aI = _iw("Frame")
		aI.Name = "MainFrame"
		aI.Size = _un(0, N, 0, O)
		aI.Position = _un(0.5, -N / 2, 0.5, -O / 2)
		aI.BackgroundColor3 = Q.WindowBg
		aI.BorderSizePixel = 0
		aI.Active = _T
		aI.ClipsDescendants = _T
		aI.ZIndex = 50
		aI.Parent = ab
		e.MainFrame = aI
		Y(aI, "BackgroundColor3", "WindowBg")
		local aJ = _iw("UIScale")
		aJ.Name = "KatalystUIScale"
		aJ.Scale = 1.0
		aJ.Parent = aI
		e.MainUIScale = aJ
		function e.SetUIScale(aK)
			local aL = _tn(aK) or 1.0
			if aL > 3.0 then
				aL = aL / 100.0
			end
			aL = _mc(_mf(aL * 100 + 0.5) / 100, 0.50, 1.50)
			local aM = aJ.Scale
			if _ma(aL - aM) > 0.001 then
				local aN = aI.Position
				local dx = (N * (aL - aM)) * 0.5
				local dy = (O * (aL - aM)) * 0.5
				aJ.Scale = aL
				aI.Position = _un(aN.X.Scale, aN.X.Offset - dx, aN.Y.Scale, aN.Y.Offset - dy)
			end
		end
		local aK = _iw("UICorner", aI)
		aK.CornerRadius = UDim.new(0, 8)
		local aL = _iw("UIStroke", aI)
		aL.Color = Q.Border
		aL.Thickness = 1
		Y(aL, "Color", "Border")
		local aM = _F
		local function aN()
			if not E then
				return _F
			end
			local aO = _F
			if E.Team then
				local aP = _slw(E.Team.Name)
				if E.Team.Name == "Killer" or _sfi(aP, "killer", 1, _T) or _sfi(aP, "slasher", 1, _T) then
					aO = _T
				end
			end
			if not aO then
				local aP = E:GetAttribute("Role")
				if aP == "Killer" or E:GetAttribute("IsKiller") == _T or E:GetAttribute("Killer") == _T then
					aO = _T
				end
			end
			if not aO then
				local aP = E:FindFirstChild("Team")
				if aP then
					if aP:FindFirstChild("Killer") or aP:FindFirstChild("Killers") then
						aO = _T
					elseif aP:IsA("ValueBase") then
						local aQ = _slw(_ts(aP.Value))
						if aP.Value == "Killer" or _sfi(aQ, "killer", 1, _T) or _sfi(aQ, "slasher", 1, _T) then
							aO = _T
						end
					end
				end
			end
			if not aO then
				local aP = E.Character or workspace:FindFirstChild(E.Name)
				if aP then
					local aQ = aP:GetAttribute("MorphedKiller")
					if
						aP:FindFirstChild("MorphedKiller")
						or (aQ ~= nil and aQ ~= _F)
						or aP:GetAttribute("Role") == "Killer"
						or aP:GetAttribute("IsKiller") == _T
						or aP:GetAttribute("Killer") == _T
						or aP:FindFirstChild("KillerScript")
						or aP:FindFirstChild("KillerRoot")
						or (D and D:HasTag(aP, "Killer"))
					then
						aO = _T
					end
				end
			end
			aM = aO
			return aO
		end
		local function aO(c)
			if not c then
				return
			end
			_pc(function()
				c:GetAttributeChangedSignal("Role"):Connect(aN)
				c:GetAttributeChangedSignal("IsKiller"):Connect(aN)
				c:GetAttributeChangedSignal("Killer"):Connect(aN)
				c:GetAttributeChangedSignal("MorphedKiller"):Connect(aN)
				c.ChildAdded:Connect(function(ch)
					if
						ch.Name == "MorphedKiller"
						or ch.Name == "KillerScript"
						or ch.Name == "KillerRoot"
						or ch.Name == "SurvivorScript"
					then
						aN()
					end
				end)
				c.ChildRemoved:Connect(function(ch)
					if
						ch.Name == "MorphedKiller"
						or ch.Name == "KillerScript"
						or ch.Name == "KillerRoot"
						or ch.Name == "SurvivorScript"
					then
						aN()
					end
				end)
			end)
		end
		_pc(function()
			E:GetPropertyChangedSignal("Team"):Connect(aN)
			E:GetAttributeChangedSignal("Role"):Connect(aN)
			E:GetAttributeChangedSignal("IsKiller"):Connect(aN)
			E:GetAttributeChangedSignal("Killer"):Connect(aN)
			E.ChildAdded:Connect(function(ch)
				if ch.Name == "Team" then
					aN()
					_pc(function()
						ch.ChildAdded:Connect(aN)
						ch.ChildRemoved:Connect(aN)
						if ch:IsA("ValueBase") then
							ch.Changed:Connect(aN)
						end
					end)
				end
			end)
			local aP = E:FindFirstChild("Team")
			if aP then
				_pc(function()
					aP.ChildAdded:Connect(aN)
					aP.ChildRemoved:Connect(aN)
					if aP:IsA("ValueBase") then
						aP.Changed:Connect(aN)
					end
				end)
			end
			E.CharacterAdded:Connect(function(c)
				aN()
				aO(c)
			end)
			if E.Character then
				aO(E.Character)
			end
		end)
		aN()
		local aP = 0
		local function aQ(aR)
			if not aR then
				return _F
			end
			if aR == E then
				local aS = os.clock()
				if (aS - aP) >= 0.25 then
					aP = aS
					return aN()
				end
				return aM
			end
			if aR.Team then
				local aS = _slw(aR.Team.Name)
				if aR.Team.Name == "Killer" or _sfi(aS, "killer", 1, _T) or _sfi(aS, "slasher", 1, _T) then
					return _T
				end
			end
			local aS = aR:FindFirstChild("Team")
			if
				aS
				and (
					aS:FindFirstChild("Killer")
					or aS:FindFirstChild("Killers")
					or (
						aS:IsA("ValueBase")
						and (
							aS.Value == "Killer"
							or _sfi(_slw(_ts(aS.Value)), "killer", 1, _T)
							or _sfi(_slw(_ts(aS.Value)), "slasher", 1, _T)
						)
					)
				)
			then
				return _T
			end
			local aT = aR.Character or workspace:FindFirstChild(aR.Name)
			if aT then
				local aU = aT:GetAttribute("MorphedKiller")
				if
					game:GetService("CollectionService"):HasTag(aT, "Killer")
					or aT:FindFirstChild("MorphedKiller")
					or (aU ~= nil and aU ~= _F)
					or aT:GetAttribute("Role") == "Killer"
					or aT:GetAttribute("IsKiller") == _T
					or aT:GetAttribute("Killer") == _T
					or aT:FindFirstChild("KillerScript")
					or aT:FindFirstChild("KillerRoot")
				then
					return _T
				end
			end
			if
				aR:GetAttribute("SelectedKiller")
				and aR.Team
				and aR.Team.Name ~= "Survivors"
				and aR.Team.Name ~= "Survivor"
				and aR.Team.Name ~= "Spectator"
			then
				return _T
			end
			return _F
		end
		local function aR(aS)
			if not aS then
				return _F
			end
			if
				aS.Team and (
					aS.Team.Name == "Survivors"
					or aS.Team.Name == "Survivor"
					or _sfi(_slw(aS.Team.Name), "survivor")
				)
			then
				return _T
			end
			local aT = aS:FindFirstChild("Team")
			if
				aT
				and (
					aT:FindFirstChild("Survivors")
					or aT:FindFirstChild("Survivor")
					or (aT:IsA("ValueBase") and (aT.Value == "Survivors" or aT.Value == "Survivor"))
				)
			then
				return _T
			end
			local aU = aS.Character or workspace:FindFirstChild(aS.Name)
			if
				aU
				and (
					aU:FindFirstChild("SurvivorScript")
					or aU:FindFirstChild("SurvivorRoot")
					or (aU:FindFirstChild("Health") and not aU:FindFirstChild("MorphedKiller"))
				)
			then
				return _T
			end
			return _F
		end
		local function aS(aT)
			local p = aT or E
			if not p then
				return _F
			end
			if p.Team then
				local aU = _slw(p.Team.Name)
				if
					_sfi(aU, "lobby", 1, _T)
					or _sfi(aU, "spectat", 1, _T)
					or _sfi(aU, "intermission", 1, _T)
					or _sfi(aU, "menu", 1, _T)
					or _sfi(aU, "neutral", 1, _T)
				then
					return _F
				end
				if _sfi(aU, "survivor", 1, _T) or _sfi(aU, "killer", 1, _T) or _sfi(aU, "slasher", 1, _T) then
					return _T
				end
			end
			local aU = p:FindFirstChild("Team")
			if aU then
				if aU:IsA("Team") then
					local tn = _slw(aU.Name)
					if _sfi(tn, "lobby", 1, _T) or _sfi(tn, "spectat", 1, _T) then
						return _F
					end
					if _sfi(tn, "survivor", 1, _T) or _sfi(tn, "killer", 1, _T) or _sfi(tn, "slasher", 1, _T) then
						return _T
					end
				elseif aU:IsA("ValueBase") then
					local tv = _slw(_ts(aU.Value))
					if _sfi(tv, "lobby", 1, _T) or _sfi(tv, "spectat", 1, _T) then
						return _F
					end
					if _sfi(tv, "survivor", 1, _T) or _sfi(tv, "killer", 1, _T) or _sfi(tv, "slasher", 1, _T) then
						return _T
					end
				elseif
					aU:FindFirstChild("Survivors")
					or aU:FindFirstChild("Survivor")
					or aU:FindFirstChild("Killer")
					or aU:FindFirstChild("Killers")
				then
					return _T
				end
			end
			local aV = p.Character
			if aV and aV.Parent then
				if
					aV:FindFirstChild("CheckInterractable")
					or aV:FindFirstChild("SurvivorScript")
					or aV:FindFirstChild("SurvivorRoot")
					or aV:FindFirstChild("MorphedKiller")
					or aV:FindFirstChild("KillerScript")
					or aV:FindFirstChild("KillerRoot")
				then
					return _T
				end
				local aW = aV:GetAttribute("Role") or p:GetAttribute("Role")
				if aW == "Killer" or aW == "Survivor" or aV:GetAttribute("IsKiller") == _T then
					return _T
				end
			end
			return _F
		end
		local aT = nil
		local aU = {
			Veil = {
				name = "Veil",
				abilities = {
					PierceWall = {
						name = "Pierce Wall",
						baseCooldown = 15.0,
						maxCharges = 2,
						currentCharges = 2,
						state = "READY",
						cdEnd = 0,
						nextChargeTime = 0,
						secondChargeTime = 0,
					},
					ThroughTheVeil = { name = "Through The Veil", baseCooldown = 45.0, state = "READY", cdEnd = 0 },
				},
			},
			Slasher = {
				name = "The Slasher",
				abilities = {
					LakeMist = { name = "Lake of Mist", baseCooldown = 30.0, duration = 13.0, state = "READY", cdEnd = 0, activeEnd = 0 },
					Pursuit = { name = "Pursuit", baseCooldown = 60.0, duration = 22.0, state = "READY", cdEnd = 0, activeEnd = 0 },
				},
			},
			Butcher = {
				name = "The Butcher",
				abilities = {
					ChainThrow = { name = "Chain Throw", baseCooldown = 15.0, state = "READY", cdEnd = 0 },
					PlaceTrap = {
						name = "Bear Trap",
						baseCooldown = 45.0,
						maxCharges = 2,
						currentCharges = 2,
						state = "READY",
						cdEnd = 0,
						nextChargeTime = 0,
					},
				},
			},
			Cure = {
				name = "The Cure",
				abilities = {
					Elucidation = { name = "Elucidation", baseCooldown = 15.0, state = "READY", cdEnd = 0 },
					Syringe = { name = "Syringe", maxCharges = 3, currentCharges = 0, state = "READY" },
				},
			},
			Masked = {
				name = "The Masked",
				abilities = {
					MaskUp = { name = "Mask Up", baseCooldown = 30.0, duration = 64.0, state = "READY", cdEnd = 0, activeEnd = 0 },
				},
			},
			Stalker = {
				name = "The Stalker",
				abilities = {
					StalkerMode = { name = "Stalker Mode", baseCooldown = 70.0, state = "READY", cdEnd = 0 },
					EvilsGrasp = { name = "Evil's Grasp", state = "READY", percent = 0 },
				},
			},
			Abysswalker = {
				name = "The Abysswalker",
				abilities = {
					DarkSeverance = {
						name = "Dark Severance",
						baseCooldown = 25.0,
						duration = 3.6,
						state = "READY",
						cdEnd = 0,
						activeEnd = 0,
					},
					AbyssalBurst = {
						name = "Abyssal Burst",
						baseCooldown = 25.0,
						duration = 1.5,
						state = "READY",
						cdEnd = 0,
						activeEnd = 0,
					},
				},
			},
			Hidden = {
				name = "The Hidden",
				abilities = {
					Mark = { name = "Mark", baseCooldown = 17.0, duration = 0.8, state = "READY", cdEnd = 0, activeEnd = 0 },
					Leap = { name = "Leap", baseCooldown = 25.0, state = "READY", cdEnd = 0 },
				},
			},
			Killer = {
				name = "The Killer",
				abilities = {
					Frenzy = {
						name = "Feral Frenzy",
						baseCooldown = 15.0,
						duration = 13.0,
						fatigue = 2.5,
						state = "READY",
						cdEnd = 0,
						activeEnd = 0,
						fatigueEnd = 0,
					},
				},
			},
		}
		e.KillerDefs = aU
		local aV = _sm({}, { __mode = "k" })
		local aW = _sm({}, { __mode = "k" })
		local function aX(aY)
			if not aY then
				return "Killer"
			end
			local p = G:GetPlayerFromCharacter(aY)
			if not p and aY.Parent == workspace then
				p = G:FindFirstChild(aY.Name)
			end
			if p then
				local aZ = p:GetAttribute("SelectedKiller")
				if aZ and _ts(aZ) ~= "" then
					local a0 = _ts(aZ):lower()
					if a0:find("abyss", 1, _T) then
						return "Abysswalker"
					elseif a0:find("veil", 1, _T) then
						return "Veil"
					elseif a0:find("slasher", 1, _T) then
						return "Slasher"
					elseif a0:find("butcher", 1, _T) then
						return "Butcher"
					elseif a0:find("cure", 1, _T) then
						return "Cure"
					elseif a0:find("masked", 1, _T) then
						return "Masked"
					elseif a0:find("stalker", 1, _T) then
						return "Stalker"
					elseif a0:find("hidden", 1, _T) then
						return "Hidden"
					end
					for _, a1 in _ip({
						"Abysswalker",
						"Veil",
						"Slasher",
						"Butcher",
						"Cure",
						"Masked",
						"Stalker",
						"Hidden",
						"Killer",
					}) do
						if _slw(a1) == a0 then
							return a1
						end
					end
					return _ts(aZ)
				end
			end
			local aZ = aY.Name:lower()
			if aZ:find("abyss", 1, _T) then
				return "Abysswalker"
			elseif aZ:find("veil", 1, _T) then
				return "Veil"
			elseif aZ:find("slasher", 1, _T) then
				return "Slasher"
			elseif aZ:find("butcher", 1, _T) then
				return "Butcher"
			elseif aZ:find("cure", 1, _T) then
				return "Cure"
			elseif aZ:find("masked", 1, _T) then
				return "Masked"
			elseif aZ:find("stalker", 1, _T) then
				return "Stalker"
			elseif aZ:find("hidden", 1, _T) then
				return "Hidden"
			end
			local mk = aY:FindFirstChild("MorphedKiller")
			if mk then
				if mk:IsA("StringValue") and mk.Value ~= "" then
					local a0 = mk.Value:lower()
					if a0:find("abyss", 1, _T) then
						return "Abysswalker"
					elseif a0:find("veil", 1, _T) then
						return "Veil"
					elseif a0:find("slasher", 1, _T) then
						return "Slasher"
					elseif a0:find("butcher", 1, _T) then
						return "Butcher"
					elseif a0:find("cure", 1, _T) then
						return "Cure"
					elseif a0:find("masked", 1, _T) then
						return "Masked"
					elseif a0:find("stalker", 1, _T) then
						return "Stalker"
					elseif a0:find("hidden", 1, _T) then
						return "Hidden"
					end
					for _, a1 in _ip({
						"Abysswalker",
						"Veil",
						"Slasher",
						"Butcher",
						"Cure",
						"Masked",
						"Stalker",
						"Hidden",
						"Killer",
					}) do
						if _slw(a1) == a0 then
							return a1
						end
					end
					return mk.Value
				end
				local a0 = mk:GetChildren()
				for _, c in _ip(a0) do
					local cn = c.Name:lower()
					if cn:find("abyss", 1, _T) then
						return "Abysswalker"
					elseif cn:find("veil", 1, _T) then
						return "Veil"
					elseif cn:find("slasher", 1, _T) then
						return "Slasher"
					elseif cn:find("butcher", 1, _T) then
						return "Butcher"
					elseif cn:find("cure", 1, _T) then
						return "Cure"
					elseif cn:find("masked", 1, _T) then
						return "Masked"
					elseif cn:find("stalker", 1, _T) then
						return "Stalker"
					elseif cn:find("hidden", 1, _T) then
						return "Hidden"
					end
					if c:IsA("Model") or c:IsA("Folder") or c:IsA("Configuration") or c:IsA("StringValue") then
						return c.Name
					end
				end
				if #a0 > 0 then
					return a0[1].Name
				end
			end
			local a0 = aY:GetAttribute("KillerType")
				or aY:GetAttribute("Archetype")
				or aY:GetAttribute("Killer")
				or aY:GetAttribute("Character")
				or aY:GetAttribute("KillerName")
				or aY:GetAttribute("Morph")
				or aY:GetAttribute("SelectedKiller")
			if a0 and _ts(a0) ~= "" then
				local a1 = _ts(a0):lower()
				if a1:find("abyss", 1, _T) then
					return "Abysswalker"
				elseif a1:find("veil", 1, _T) then
					return "Veil"
				elseif a1:find("slasher", 1, _T) then
					return "Slasher"
				elseif a1:find("butcher", 1, _T) then
					return "Butcher"
				elseif a1:find("cure", 1, _T) then
					return "Cure"
				elseif a1:find("masked", 1, _T) then
					return "Masked"
				elseif a1:find("stalker", 1, _T) then
					return "Stalker"
				elseif a1:find("hidden", 1, _T) then
					return "Hidden"
				end
				return _ts(a0)
			end
			if
				aY:GetAttribute("AbysswalkerSlashViewmodelLevel") ~= nil
				or aY:GetAttribute("DarkSeverance") ~= nil
				or aY:GetAttribute("AbyssalBurst") ~= nil
			then
				return "Abysswalker"
			end
			if
				aY:GetAttribute("PierceWall") ~= nil
				or aY:GetAttribute("ThroughTheVeil") ~= nil
				or aY:GetAttribute("InVeil") ~= nil
			then
				return "Veil"
			end
			if aY:GetAttribute("LakeMist") ~= nil or aY:GetAttribute("Pursuit") ~= nil then
				return "Slasher"
			end
			if aY:GetAttribute("PlacingTrap") ~= nil or aY:GetAttribute("ChainThrow") ~= nil then
				return "Butcher"
			end
			if aY:GetAttribute("FlaskLandAt") ~= nil or aY:GetAttribute("corpsecharge") ~= nil then
				return "Cure"
			end
			if aY:GetAttribute("Mask") ~= nil then
				return "Masked"
			end
			if aY:GetAttribute("Stage") ~= nil or aY:GetAttribute("StalkerMode") ~= nil then
				return "Stalker"
			end
			for _, a1 in _ip(aY:GetDescendants()) do
				if a1:IsA("Tool") or a1:IsA("Model") or a1:IsA("Folder") or a1:IsA("Animation") then
					local a2 = a1.Name:lower()
					if a2:find("spear", 1, _T) or a2:find("harpoon", 1, _T) or a2:find("veil", 1, _T) then
						return "Veil"
					elseif a2:find("severance", 1, _T) or a2:find("abyss", 1, _T) then
						return "Abysswalker"
					elseif a2:find("machete", 1, _T) or a2:find("lakemist", 1, _T) then
						return "Slasher"
					elseif a2:find("cleaver", 1, _T) or a2:find("beartrap", 1, _T) then
						return "Butcher"
					elseif a2:find("syringe", 1, _T) or a2:find("flask", 1, _T) then
						return "Cure"
					elseif a2:find("richard", 1, _T) then
						return "Masked"
					end
				end
			end
			local a1 = game:GetService("ReplicatedStorage")
			local a2 = a1:FindFirstChild("Remotes")
			local a3 = a2 and a2:FindFirstChild("Killers")
			if a3 then
				if
					a3:FindFirstChild("Veil")
					and (aY:FindFirstChild("SpearState", _T) or aY:FindFirstChild("Spearthrow", _T))
				then
					return "Veil"
				elseif a3:FindFirstChild("Abysswalker") then
					return "Abysswalker"
				end
			end
			return "Killer"
		end
		local function aY(aZ)
			if not aZ then
				return "Killer"
			end
			local a0 = os.clock()
			local a1 = aV[aZ]
			local a2 = aW[aZ]
			if a1 and a2 and a0 < a2 then
				return a1
			end
			local a3 = aX(aZ)
			aV[aZ] = a3
			aW[aZ] = a0 + (a3 == "Killer" and 0.75 or 2.0)
			return a3
		end
		local function aZ(a0)
			if not a0 then
				return "Unknown"
			end
			local a1 = a0:FindFirstChildOfClass("Humanoid")
			local a2 = a1 and a1.MaxHealth or 100
			local hp = a1 and a1.Health or 100
			local a3 = (hp >= a2 - 0.5)
			local a4 = a0:FindFirstChild("Knocked")
			local a5 = _F
			if a4 then
				if _tf(a4) == "Instance" and (a4:IsA("BoolValue") or a4:IsA("ValueBase")) then
					a5 = a4.Value == _T
				else
					a5 = not not a4
				end
			elseif a0:GetAttribute("Knocked") ~= nil then
				a5 = a0:GetAttribute("Knocked") == _T
			end
			if a3 then
				return "Healed"
			elseif a5 then
				return "Knocked"
			else
				return "Injured"
			end
		end
		local function a0(a1)
			if not a1 then
				return 0
			end
			local hc = a1:FindFirstChild("HookCount")
			if hc then
				if _tf(hc) == "Instance" and hc:IsA("ValueBase") then
					return _tn(hc.Value) or 0
				end
				return _tn(hc) or 0
			end
			return a1:GetAttribute("HookCount") or 0
		end
		local function a1(a2, a3)
			if a2 then
				local a4 = a2:FindFirstChild("EquippedItem")
				if a4 then
					if a4:IsA("StringValue") or a4:IsA("ValueBase") then
						local v = _ts(a4.Value)
						if v ~= "" and v ~= "None" then
							return v
						end
					end
					return a4.Name
				end
				local a5 = a2:GetAttribute("EquippedItem")
				if a5 and _ts(a5) ~= "" then
					return _ts(a5)
				end
			end
			if a3 then
				local a4 = a3:FindFirstChild("EquippedItem")
				if a4 then
					if a4:IsA("StringValue") or a4:IsA("ValueBase") then
						local v = _ts(a4.Value)
						if v ~= "" and v ~= "None" then
							return v
						end
					end
					return a4.Name
				end
				local a5 = a3:GetAttribute("EquippedItem")
				if a5 and _ts(a5) ~= "" then
					return _ts(a5)
				end
			end
			return "None"
		end
		local function a2(a3)
			if not a3 then
				return "N/A"
			end
			local a4 = a3:FindFirstChild("SurvivorElo")
			if a4 and a4:IsA("ValueBase") then
				return _ts(a4.Value)
			end
			local a5 = a3:GetAttribute("SurvivorElo")
			if a5 then
				return _ts(a5)
			end
			return "N/A"
		end
		local function a3(a4)
			if not a4 then
				return "N/A"
			end
			local a5 = a4:FindFirstChild("SelectedKillerElo") or a4:FindFirstChild("KillerElo")
			if a5 and a5:IsA("ValueBase") then
				return _ts(a5.Value)
			end
			local a6 = a4:GetAttribute("SelectedKillerElo") or a4:GetAttribute("KillerElo")
			if a6 then
				return _ts(a6)
			end
			return "N/A"
		end
		local function a4(a5)
			if not a5 then
				return 0
			end
			local g = a5:FindFirstChild("Gears")
			if g and g:IsA("ValueBase") then
				return _tn(g.Value) or 0
			end
			return a5:GetAttribute("Gears") or 0
		end
		local function a5(a6)
			if not a6 then
				return 0
			end
			local s = a6:FindFirstChild("Screws")
			if s and s:IsA("ValueBase") then
				return _tn(s.Value) or 0
			end
			return a6:GetAttribute("Screws") or 0
		end
		local function a6(a7)
			if not a7 then
				return "0%"
			end
			local kc = a7:FindFirstChild("KillerChance")
			if kc and kc:IsA("ValueBase") then
				local n = _tn(kc.Value)
				if n then
					return _sf("%d%%", _mf(n))
				end
				return _ts(kc.Value)
			end
			local a8 = a7:GetAttribute("KillerChance")
			if a8 then
				return _ts(a8) .. "%"
			end
			return "0%"
		end
		local function a7(a8, a9)
			local a_ = (a8 and a8 ~= "" and (a8 .. "_" .. a9)) or a9
			if e.IsFeatureAllowed then
				if not e.IsFeatureAllowed(a_) or not e.IsFeatureAllowed(a9) or (a8 and not e.IsFeatureAllowed(a8)) then
					return _F
				end
			end
			if a8 and a8 ~= "" and e.Settings then
				local ba = e.Settings[a8 .. "_Enabled"]
				if ba ~= nil and ba == _F then
					return _F
				end
			end
			if not e.Settings then
				return _T
			end
			local v1 = e.Settings[a8 .. "_" .. a9]
			if type(v1) == "boolean" then
				return v1
			end
			local v2 = e.Settings[a9]
			if type(v2) == "boolean" then
				return v2
			end
			if v1 ~= nil then
				return (v1 == _T)
			end
			if v2 ~= nil then
				return (v2 == _T)
			end
			return _T
		end
		local a8 = _sm({}, { __mode = "k" })
		local function a9(a_)
			return a_ ~= nil
				and a_.Parent ~= nil
				and a_:IsA("Model")
				and a_.Name == "Generator"
				and a_:GetAttribute("RepairProgress") ~= nil
		end
		local function a_(ba)
			if not ba then
				return nil
			end
			if ba:IsA("BasePart") then
				return ba.Position
			elseif ba:IsA("Model") then
				local bc = ba:FindFirstChild("HumanoidRootPart")
				if bc and bc:IsA("BasePart") then
					return bc.Position
				end
				local pp = ba.PrimaryPart
				if pp then
					return pp.Position
				end
				local be = a8[ba]
				if be and be.Parent and be:IsDescendantOf(ba) then
					return be.Position
				end
				local bf = ba:FindFirstChildWhichIsA("BasePart") or ba:FindFirstChildWhichIsA("BasePart", _T)
				if bf then
					a8[ba] = bf
					return bf.Position
				end
				local cf = ba:GetPivot()
				if cf then
					return cf.Position
				end
			elseif ba:IsA("Attachment") then
				return ba.WorldPosition
			end
			local bc = a8[ba]
			if bc and bc.Parent then
				return bc.Position
			end
			local be = ba:FindFirstChildWhichIsA("BasePart", _T)
			if be then
				a8[ba] = be
				return be.Position
			end
			return nil
		end
		local function ba()
			local bc = (e.Settings and e.Settings["Choice_Ubuntu_Gotham_GothamBold_RobotoMono"]) or 1
			if bc == 1 then
				return Enum.Font.Ubuntu
			elseif bc == 2 then
				return Enum.Font.GothamMedium
			elseif bc == 3 then
				return Enum.Font.GothamBold
			elseif bc == 4 then
				return Enum.Font.RobotoMono
			end
			return Enum.Font.Ubuntu
		end
		local function bc()
			if e._SyncMouseImpl then
				e._SyncMouseImpl()
			end
		end
		e.SyncMouseBehavior = bc
		do
			local be = nil
			_pc(function()
				be = game:GetService("GuiService")
			end)
			local bf = nil
			_pc(function()
				if E then
					bf = E:GetMouse()
				end
			end)
			local bh = _iw("TextButton")
			bh.Name = "KatalystModalUnlock"
			bh.Size = _un(0, 1, 0, 1)
			bh.Position = _un(0, 0, 0, 0)
			bh.BackgroundTransparency = 1
			bh.BorderSizePixel = 0
			bh.Text = ""
			bh.AutoButtonColor = _F
			bh.Active = _F
			bh.Modal = _T
			bh.ZIndex = 1
			bh.Visible = _F
			bh.Parent = ab
			e.ModalUnlockBtn = bh
			local bi = _F
			local bj = _F
			local bk = _F
			local bl = 0
			local function bm()
				if e._Unloaded or e._Teleporting then
					return _F
				end
				if aI and aI.Visible then
					return _T
				end
				if e.ColorPickerOverlay and e.ColorPickerOverlay.Parent then
					return _T
				end
				if e.GuiChanger and e.GuiChanger.MoveMode == _T then
					return _T
				end
				return _F
			end
			local function bn()
				if e._Unloaded or e._Teleporting then
					return _F
				end
				if bm() then
					return _F
				end
				if be and be.MenuIsOpen then
					return _F
				end
				if o:GetFocusedTextBox() ~= nil then
					return _F
				end
				local bo = workspace.CurrentCamera
				if bo and bo.CameraType == Enum.CameraType.Scriptable then
					return _F
				end
				if not aS(E) then
					return _F
				end
				local bp = E and E.Character
				if not bp or not bp.Parent then
					return _F
				end
				local bq = bp:FindFirstChildWhichIsA("Humanoid")
				if not bq or bq.Health <= 0 then
					return _F
				end
				if
					E:GetAttribute("Spectating") == _T
					or E:GetAttribute("Escaped") == _T
					or bp:GetAttribute("Escaped") == _T
				then
					return _F
				end
				return _T
			end
			local function bo()
				local bp, bq = _pc(function()
					return o.MouseIcon
				end)
				if bp and type(bq) == "string" and bq ~= "" then
					return _T
				end
				if bf then
					local bt, bu = _pc(function()
						return bf.Icon
					end)
					if bt and type(bu) == "string" and bu ~= "" then
						return _T
					end
				end
				return _F
			end
			local function bp()
				if aS(E) then
					return _T
				end
				if E and E.CameraMode == Enum.CameraMode.LockFirstPerson then
					return _T
				end
				return _F
			end
			local function bq()
				local bt = bp()
				if bh and bh.Parent then
					bh.Modal = bt
					if bh.Visible ~= bt then
						bh.Visible = bt
					end
				end
				if o.MouseBehavior ~= Enum.MouseBehavior.Default then
					o.MouseBehavior = Enum.MouseBehavior.Default
				end
				if not o.MouseIconEnabled then
					o.MouseIconEnabled = _T
				end
			end
			local function bt()
				if bk then
					return
				end
				bk = _T
				_pc(bq)
				bk = _F
			end
			local bu = _F
			local function bv()
				if bh and bh.Parent then
					bh.Modal = _F
					if bh.Visible then
						bh.Visible = _F
					end
				end
				if o.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
					o.MouseBehavior = Enum.MouseBehavior.LockCenter
				end
				if o.MouseIconEnabled then
					if bu or not bo() then
						o.MouseIconEnabled = _F
					end
				end
			end
			local function bw(bx)
				if bk then
					return
				end
				bk = _T
				bu = (bx == _T)
				_pc(bv)
				bk = _F
			end
			local function bx()
				if bh and bh.Parent then
					bh.Modal = _F
					if bh.Visible then
						bh.Visible = _F
					end
				end
				if o.MouseBehavior ~= Enum.MouseBehavior.Default then
					o.MouseBehavior = Enum.MouseBehavior.Default
				end
				if not o.MouseIconEnabled then
					o.MouseIconEnabled = _T
				end
			end
			local function by()
				if bk then
					return
				end
				bk = _T
				_pc(bx)
				bk = _F
			end
			e._SyncMouseImpl = function()
				M = L()
				if M or e._Unloaded or e._Teleporting then
					return
				end
				if bm() then
					bi = _T
					bj = _F
					local bz = bp()
					if
						(bh and bh.Parent and (bh.Visible ~= bz or bh.Modal ~= bz))
						or o.MouseBehavior ~= Enum.MouseBehavior.Default
						or not o.MouseIconEnabled
					then
						bt()
					end
					return
				end
				if bh and bh.Parent and (bh.Visible or bh.Modal) then
					_pc(function()
						bh.Modal = _F
						bh.Visible = _F
					end)
				end
				if bn() then
					local bz = bi or not bj or (o.MouseBehavior ~= Enum.MouseBehavior.LockCenter)
					bi = _F
					bj = _T
					if
						o.MouseBehavior ~= Enum.MouseBehavior.LockCenter or (o.MouseIconEnabled and (bz or not bo()))
					then
						bw(bz)
					end
					return
				end
				if bi or bj then
					bi = _F
					bj = _F
					if not (be and be.MenuIsOpen) then
						by()
					end
				end
			end
			_pc(function()
				j:UnbindFromRenderStep("Katalyst_MouseSyncPre")
			end)
			_pc(function()
				j:UnbindFromRenderStep("Katalyst_MouseSync")
			end)
			j:BindToRenderStep("Katalyst_MouseSync", Enum.RenderPriority.Camera.Value + 5, function()
				bl = 0
				M = L()
				if M or e._Unloaded or e._Teleporting then
					return
				end
				_pc(e._SyncMouseImpl)
			end)
			local bz = o:GetPropertyChangedSignal("MouseBehavior"):Connect(function()
				if M or bk or e._Unloaded or e._Teleporting then
					return
				end
				if bl >= 2 then
					return
				end
				if bm() then
					if o.MouseBehavior ~= Enum.MouseBehavior.Default then
						bl = bl + 1
						bi = _T
						bj = _F
						bt()
					end
				elseif bn() then
					if o.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
						bl = bl + 1
						bi = _F
						bj = _T
						bw(_T)
					end
				end
			end)
			_tin(e.Connections, bz)
			local bA = o:GetPropertyChangedSignal("MouseIconEnabled"):Connect(function()
				if M or bk or e._Unloaded or e._Teleporting then
					return
				end
				if bl >= 2 then
					return
				end
				if bm() then
					if not o.MouseIconEnabled then
						bl = bl + 1
						bi = _T
						bj = _F
						bt()
					end
				elseif bn() then
					if o.MouseIconEnabled and not bo() then
						bl = bl + 1
						bi = _F
						bj = _T
						bw(_T)
					end
				end
			end)
			_tin(e.Connections, bA)
			if be then
				_pc(function()
					_tin(e.Connections, be.MenuOpened:Connect(bc))
					_tin(e.Connections, be.MenuClosed:Connect(bc))
				end)
			end
		end
		aI:GetPropertyChangedSignal("Visible"):Connect(function()
			if not aI.Visible then
				local be = o:GetFocusedTextBox()
				if be and ab and be:IsDescendantOf(ab) then
					_pc(function()
						be:ReleaseFocus()
					end)
				end
				if e.CloseColorPicker then
					_pc(e.CloseColorPicker)
				end
			end
			bc()
			if e.SyncNotificationVisibility then
				_pc(e.SyncNotificationVisibility)
			end
		end)
		if E then
			_pc(function()
				E:GetPropertyChangedSignal("Team"):Connect(bc)
				E:GetPropertyChangedSignal("CameraMode"):Connect(bc)
				E.CharacterAdded:Connect(function()
					task.defer(bc)
				end)
			end)
		end
		bc()
		aF.MouseButton1Click:Connect(function()
			if e._MobBtnDragged then
				e._MobBtnDragged = _F
				return
			end
			aI.Visible = not aI.Visible
			bc()
		end)
		local be = Enum.KeyCode.K
		e.MenuToggleKey = be
		local bf = {}
		local bh = _F
		local function bi(bj)
			local bk = "K"
			local bl = Enum.KeyCode.K
			if _tf(bj) == "string" then
				_pc(function()
					bl = Enum.KeyCode[bj]
				end)
				bk = bj
			elseif _tf(bj) == "EnumItem" then
				bl = bj
				bk = bj.Name
			end
			e.MenuToggleKey = bl
			be = bl
			e.Settings["Menu_ToggleKey"] = bk
			if aj.Active and aj.Configs[aj.Active] then
				aj.Configs[aj.Active]["Menu_ToggleKey"] = bk
			end
			if aj.AutoSave then
				_pc(aj.PersistToDisk)
			end
			for _, bm in _ip(bf) do
				if bm and bm.Parent then
					bm.Text = F(bk)
				end
			end
		end
		e.SetMenuToggleKey = bi
		local function bj(bk)
			if bh then
				bh = _F
				local bl = e.MenuToggleKey or Enum.KeyCode.K
				if bk then
					bk.Text = F(bl.Name)
				end
				return
			end
			bh = _T
			if bk then
				bk.Text = F("...")
			end
			local bl
			bl = o.InputBegan:Connect(function(bm)
				local bn = bm.UserInputType == Enum.UserInputType.Keyboard
				local bo = bm.UserInputType.Name:find("Gamepad")
				if bn or bo then
					if bl then
						bl:Disconnect()
						bl = nil
					end
					bh = _F
					if bm.KeyCode == Enum.KeyCode.Escape or bm.KeyCode == Enum.KeyCode.ButtonB then
						local bp = e.MenuToggleKey or Enum.KeyCode.K
						if bk then
							bk.Text = F(bp.Name)
						end
					elseif
						bm.KeyCode == Enum.KeyCode.Backspace
						or bm.KeyCode == Enum.KeyCode.Delete
						or bm.KeyCode == Enum.KeyCode.ButtonSelect
					then
						bi(Enum.KeyCode.K)
					elseif bm.KeyCode and bm.KeyCode ~= Enum.KeyCode.Unknown then
						bi(bm.KeyCode)
					else
						local bp = e.MenuToggleKey or Enum.KeyCode.K
						if bk then
							bk.Text = F(bp.Name)
						end
					end
				end
			end)
		end
		local bk = o.InputBegan:Connect(function(bl)
			if bh or (e._ListeningBindCount or 0) > 0 then
				return
			end
			if o:GetFocusedTextBox() then
				return
			end
			if bl.UserInputType == Enum.UserInputType.Keyboard or bl.UserInputType.Name:find("Gamepad") then
				local bm = e.MenuToggleKey or be or Enum.KeyCode.K
				if bl.KeyCode == bm or (bm == Enum.KeyCode.RightShift and bl.KeyCode == Enum.KeyCode.Insert) then
					aI.Visible = not aI.Visible
					bc()
				end
				for _, bn in _ip(e.RegisteredKeybinds or {}) do
					if bn.Key == bl.KeyCode and bn.Toggle then
						if e.InvokeKeybindToggle then
							e.InvokeKeybindToggle(bn)
						else
							bn.Toggle()
						end
					end
				end
			end
		end)
		_tin(e.Connections, bk)
		do
			local bl = _iw("Frame")
			bl.Name = "KatalystMobileKeybinds"
			bl.Size = _un(1, 0, 1, 0)
			bl.Position = _un(0, 0, 0, 0)
			bl.BackgroundTransparency = 1
			bl.BorderSizePixel = 0
			bl.ZIndex = 115
			bl.Parent = ab
			e.MobileKeybindsContainer = bl
			local bm = {}
			local bn = {
				LeftShift = "LSH",
				RightShift = "RSH",
				LeftControl = "LCT",
				RightControl = "RCT",
				LeftAlt = "LAL",
				RightAlt = "RAL",
				BackSlash = "\\",
				Backquote = "`",
				ButtonL1 = "L1",
				ButtonR1 = "R1",
				ButtonL2 = "L2",
				ButtonR2 = "R2",
				ButtonX = "X",
				ButtonY = "Y",
				ButtonA = "A",
				ButtonB = "B",
				Space = "SPC",
			}
			local function bo(bp)
				if not bp or bp == "None" or bp == "Unknown" then
					return "M"
				end
				return bn[bp] or (#bp <= 4 and bp:upper() or bp:sub(1, 3):upper())
			end
			local function bp(bq)
				local bt = _ts(bq or "Key")
				bt = bt:gsub(" Engine$", ""):gsub(" & Max FPS Cap", "")
				if #bt > 16 then
					bt = bt:sub(1, 15) .. "."
				end
				return bt
			end
			local function bq()
				local bt = workspace.CurrentCamera or J
				return (bt and bt.ViewportSize) or _v2(1280, 720)
			end
			local function bt(bu)
				if type(bu) ~= "string" or bu == "" then
					return nil, nil
				end
				local sx, sy = bu:match("^([%d%.%-]+),([%d%.%-]+)$")
				local fx, fy = _tn(sx), _tn(sy)
				if fx and fy then
					return _mc(fx, 0, 0.98), _mc(fy, 0, 0.98)
				end
				return nil, nil
			end
			local function bu(px, py, bv, vp)
				local bw = _mx(8, vp.X - bv - 6)
				local bx = _mx(8, vp.Y - bv - 6)
				return _mc(_mf(px + 0.5), 6, bw), _mc(_mf(py + 0.5), 6, bx)
			end
			local function bv(bw)
				if not bw then
					return _F
				end
				if bw.GetActive then
					local ok, bx = _pc(bw.GetActive)
					if ok then
						return bx == _T
					end
				end
				return (e.Settings[bw.Name .. "_Enabled"] == _T)
					or (e.Settings[bw.Name] == _T)
					or (bw.DisplayName ~= nil and e.Settings[bw.DisplayName] == _T)
			end
			local function bw(bx)
				if e.Settings["Mobile Keybinds_Enabled"] ~= _T then
					return _F
				end
				if not bx then
					return _F
				end
				if bx.MobPinned == _T then
					return _T
				end
				local by = e.Settings["Mobile Keybinds_AutoShow"]
				if by == nil then
					by = _T
				end
				if by and bx.Key and bx.Key ~= Enum.KeyCode.Unknown then
					return _T
				end
				return _F
			end
			local function bx(by)
				if not by or not by.Button or not by.Button.Parent then
					return
				end
				local bz = bv(by.Bind)
				local bA = _tn(e.Settings["Mobile Keybinds_ButtonTransparency"]) or 15
				local bB = _mc(bA / 100, 0, 0.85)
				local bD = (by.Bind and by.Bind.Key and by.Bind.Key ~= Enum.KeyCode.Unknown) and by.Bind.Key.Name
					or "None"
				by.Button.BackgroundColor3 = Q.SidebarBg
				by.Button.BackgroundTransparency = bB
				by.Stroke.Color = bz and Q.Accent or Q.BorderActive
				by.Stroke.Thickness = bz and 1.5 or 1
				by.Label.TextColor3 = bz and Q.TextActive or Q.ButtonText
				by.StatusBar.BackgroundColor3 = bz and Q.Accent or Q.Divider
				by.StatusBar.BackgroundTransparency = bz and 0 or 0.45
				by.KeyBadge.Text = bo(bD)
				by.KeyBadge.TextColor3 = bz and Q.Accent or Q.KeybindText
			end
			local function by(bz)
				local bA = _mc(_tn(e.Settings["Mobile Keybinds_ButtonSize"]) or 46, 34, 72)
				local bB = _iw("TextButton")
				bB.Name = "MobBind_" .. _ts(bz.SettingKey or bz.Name)
				bB.Size = _un(0, bA, 0, bA)
				bB.BackgroundColor3 = Q.SidebarBg
				bB.BackgroundTransparency = 0.15
				bB.BorderSizePixel = 0
				bB.AutoButtonColor = _F
				bB.Text = ""
				bB.ZIndex = 116
				bB.Parent = bl
				local bD = _iw("UICorner", bB)
				bD.CornerRadius = UDim.new(0, 7)
				local bE = _iw("UIStroke", bB)
				bE.Color = Q.BorderActive
				bE.Thickness = 1
				local bF = _iw("TextLabel", bB)
				bF.Name = "Badge"
				bF.Size = _un(1, -6, 0, 10)
				bF.Position = _un(0, 3, 0, 3)
				bF.BackgroundTransparency = 1
				bF.Font = Enum.Font.RobotoMono
				bF.Text = "M"
				bF.TextSize = 8
				bF.TextXAlignment = Enum.TextXAlignment.Right
				bF.ZIndex = 117
				local bG = _iw("TextLabel", bB)
				bG.Name = "Title"
				bG.Size = _un(1, -8, 1, -18)
				bG.Position = _un(0, 4, 0, 11)
				bG.BackgroundTransparency = 1
				bG.Font = Enum.Font.GothamBold
				bG.Text = bp(bz.DisplayName or bz.Name)
				bG.TextWrapped = _T
				bG.TextSize = _mc(_mf(bA * 0.2 + 0.5), 8, 13)
				bG.LineHeight = 0.92
				bG.ZIndex = 117
				local bH = _iw("Frame", bB)
				bH.Name = "StatusBar"
				bH.Size = _un(0.55, 0, 0, 2)
				bH.Position = _un(0.225, 0, 1, -4)
				bH.BorderSizePixel = 0
				bH.ZIndex = 117
				local bI = _iw("UICorner", bH)
				bI.CornerRadius = UDim.new(1, 0)
				local bJ =
					{ Button = bB, Stroke = bE, Label = bG, KeyBadge = bF, StatusBar = bH, Bind = bz, SizePx = bA }
				local bK = nil
				local bL = _F
				local bM = _F
				local bN, bO, bP = nil, 0, 0
				bB.InputBegan:Connect(function(bQ)
					if
						bQ.UserInputType ~= Enum.UserInputType.Touch
						and bQ.UserInputType ~= Enum.UserInputType.MouseButton1
					then
						return
					end
					if bK then
						bK:Disconnect()
						bK = nil
					end
					bL = _T
					bM = _F
					bN = bQ.Position
					local bR = bJ.SizePx or bA
					local vp = bq()
					local cx, cy = bu(bB.Position.X.Offset, bB.Position.Y.Offset, bR, vp)
					bO, bP = cx, cy
					bK = o.InputChanged:Connect(function(bT)
						if not bL then
							return
						end
						if
							bT.UserInputType ~= Enum.UserInputType.Touch
							and bT.UserInputType ~= Enum.UserInputType.MouseMovement
						then
							return
						end
						if bT.UserInputType == Enum.UserInputType.Touch and bT ~= bQ then
							return
						end
						local bU = bT.Position - bN
						if bU.Magnitude > 8 and e.Settings["Mobile Keybinds_LockPositions"] ~= _T then
							bM = _T
							local bV = bq()
							local nx, ny = bu(bO + bU.X, bP + bU.Y, bJ.SizePx or bA, bV)
							bB.Position = _un(0, nx, 0, ny)
						end
					end)
					bQ.Changed:Connect(function()
						if bQ.UserInputState == Enum.UserInputState.End and bL then
							bL = _F
							if bK then
								bK:Disconnect()
								bK = nil
							end
							if bM then
								local bT = bq()
								local bU = (bz.SettingKey or bz.Name) .. "_MobPos"
								local fx = _mc(bB.Position.X.Offset / _mx(1, bT.X), 0, 0.98)
								local fy = _mc(bB.Position.Y.Offset / _mx(1, bT.Y), 0, 0.98)
								ao(bU, _sf("%.4f,%.4f", fx, fy))
							else
								if bz.Toggle then
									if e.InvokeKeybindToggle then
										e.InvokeKeybindToggle(bz)
									else
										bz.Toggle()
									end
								end
								bx(bJ)
							end
						end
					end)
				end)
				bx(bJ)
				return bJ
			end
			function e.SyncMobileKeybindStates()
				for _, bz in _pr(bm) do
					bx(bz)
				end
			end
			function e.RefreshAllBindButtons()
				for _, bz in _ip(e.RegisteredKeybinds or {}) do
					if bz.RefreshBindVisual then
						_pc(bz.RefreshBindVisual)
					end
				end
			end
			function e.RebuildMobileKeybinds()
				local bz = M or (e.Settings["Mobile Keybinds_Enabled"] == _T)
				if aF and aF.Parent then
					aF.Visible = bz
				end
				local bA = _mc(_tn(e.Settings["Mobile Keybinds_ButtonSize"]) or 46, 34, 72)
				local vp = bq()
				local bB = {}
				local bD = 0
				local bE = 8
				local bF = bA + bE
				local bG = _mx(48, _mf(vp.Y * 0.18))
				local bH = _mx(2, _mf((vp.Y - bG - 24) / bF))
				for _, bI in _ip(e.RegisteredKeybinds or {}) do
					local id = bI.SettingKey or bI.Name
					if bw(bI) and not bB[id] then
						bB[id] = _T
						bD = bD + 1
						local bJ = bm[id]
						if not bJ or not bJ.Button or not bJ.Button.Parent then
							bJ = by(bI)
							bm[id] = bJ
						end
						bJ.Bind = bI
						bJ.SizePx = bA
						bJ.Button.Size = _un(0, bA, 0, bA)
						bJ.Label.TextSize = _mc(_mf(bA * 0.2 + 0.5), 8, 13)
						bJ.Label.Text = bp(bI.DisplayName or bI.Name)
						local bK = id .. "_MobPos"
						local fx, fy = bt(e.Settings[bK])
						local px, py
						if fx and fy then
							px, py = bu(fx * vp.X, fy * vp.Y, bA, vp)
						else
							local bL = _mf((bD - 1) / bH)
							local bM = (bD - 1) % bH
							local bN = vp.X - bA - 14 - (bL * bF)
							local bO = bG + (bM * bF)
							px, py = bu(bN, bO, bA, vp)
						end
						bJ.Button.Position = _un(0, px, 0, py)
						bx(bJ)
					end
				end
				for id, bI in _pr(bm) do
					if not bB[id] then
						if bI.Button and bI.Button.Parent then
							_pc(function()
								bI.Button:Destroy()
							end)
						end
						bm[id] = nil
					end
				end
			end
			function e.MobileKeybindsSync(bz)
				if type(bz) == "string" and bz:sub(1, 15) == "Mobile Keybinds" then
					if bz == "Mobile Keybinds_ButtonTransparency" then
						e.SyncMobileKeybindStates()
					else
						e.RebuildMobileKeybinds()
					end
				else
					e.SyncMobileKeybindStates()
				end
			end
			function e.ResetMobileKeybindPositions()
				if aF and aF.Parent then
					aF.Position = _un(0, 14, 0.45, 0)
				end
				for _, bz in _ip(e.RegisteredKeybinds or {}) do
					local bA = (bz.SettingKey or bz.Name) .. "_MobPos"
					if e.Settings[bA] ~= nil and e.Settings[bA] ~= "" then
						ao(bA, "")
					end
				end
				e.RebuildMobileKeybinds()
				ad("Mobile Keybinds", "Reset mobile button positions to default layout.", "info", 2.0)
			end
			function e.IsPointOverMobileKeybinds(bz)
				if not bz or e.Settings["Mobile Keybinds_Enabled"] ~= _T then
					return _F
				end
				local bA = _V2.zero
				if B then
					local ok, gi = _pc(function()
						return B:GetGuiInset()
					end)
					if ok and gi then
						bA = gi
					end
				end
				for _, bB in _pr(bm) do
					local bD = bB.Button
					if bD and bD.Parent and bD.Visible then
						local p = bD.AbsolutePosition
						local s = bD.AbsoluteSize
						if s.X > 0 and s.Y > 0 then
							if
								(bz.X >= p.X and bz.X <= (p.X + s.X) and bz.Y >= p.Y and bz.Y <= (p.Y + s.Y))
								or (
									bz.X >= p.X
									and bz.X <= (p.X + s.X)
									and (bz.Y - bA.Y) >= p.Y
									and (bz.Y - bA.Y) <= (p.Y + s.Y)
								)
							then
								return _T
							end
						end
					end
				end
				return _F
			end
			Z(function()
				e.SyncMobileKeybindStates()
			end)
			am("Mobile Keybinds_Enabled", M, function()
				e.RebuildMobileKeybinds()
			end)
			am("Mobile Keybinds_AutoShow", _T, function()
				e.RebuildMobileKeybinds()
			end)
			am("Mobile Keybinds_TapToPin", M, function()
				e.RefreshAllBindButtons()
			end)
			am("Mobile Keybinds_LockPositions", _F)
			am("Mobile Keybinds_ButtonSize", 46, function()
				e.RebuildMobileKeybinds()
			end)
			am("Mobile Keybinds_ButtonTransparency", 15, function()
				e.SyncMobileKeybindStates()
			end)
		end
		e.MakeDraggableHud(aI, nil, {
			CanBegin = function(bl)
				local bm = bl.Position
				local bn = (e.MainUIScale and e.MainUIScale.Scale) or 1.0
				return bm.Y <= aI.AbsolutePosition.Y + (36 * bn)
			end,
		})
		local bl = _iw("Frame")
		bl.Name = "Sidebar"
		bl.Size = _un(0, P, 1, 0)
		bl.BackgroundColor3 = Q.SidebarBg
		bl.BorderSizePixel = 0
		bl.Parent = aI
		e.Sidebar = bl
		Y(bl, "BackgroundColor3", "SidebarBg")
		local bm = _iw("UICorner", bl)
		bm.CornerRadius = UDim.new(0, 8)
		local bn = _iw("Frame")
		bn.Name = "IconContainer"
		bn.Size = _un(1, 0, 1, -20)
		bn.Position = _un(0, 0, 0, 10)
		bn.BackgroundTransparency = 1
		bn.Parent = bl
		local bo = _iw("UIListLayout", bn)
		bo.HorizontalAlignment = Enum.HorizontalAlignment.Center
		bo.Padding = UDim.new(0, 4)
		bo.SortOrder = Enum.SortOrder.LayoutOrder
		local bp = _iw("TextLabel")
		bp.Name = "HeaderTitle"
		bp.Size = _un(1, -P - 136, 0, 30)
		bp.Position = _un(0, P + 12, 0, 6)
		bp.BackgroundTransparency = 1
		bp.Font = Enum.Font.Ubuntu
		bp.RichText = _T
		bp.Text = "<b>Dashboard</b>"
		bp.TextColor3 = Q.TextActive
		bp.TextSize = 13
		bp.TextXAlignment = Enum.TextXAlignment.Left
		bp.Parent = aI
		Y(bp, "TextColor3", "TextActive")
		am("Menu_ToggleKey", "K", function(v)
			bi(v)
		end)
		local bq = _iw("TextLabel")
		bq.Name = "Watermark"
		bq.Size = _un(0, 110, 0, 22)
		bq.Position = _un(1, -122, 0, 8)
		bq.BackgroundTransparency = 1
		bq.Font = Enum.Font.Ubuntu
		bq.Text = "katalyst"
		bq.TextColor3 = Q.TextDim
		bq.TextSize = 9
		bq.TextXAlignment = Enum.TextXAlignment.Right
		bq.Parent = aI
		Y(bq, "TextColor3", "TextDim")
		local bt = _iw("Frame")
		bt.Name = "ContentArea"
		bt.Size = _un(1, -P - 14, 1, -40)
		bt.Position = _un(0, P + 8, 0, 36)
		bt.BackgroundTransparency = 1
		bt.ClipsDescendants = _T
		bt.Parent = aI
		local bu = {}
		local function bv(bw, bx, by)
			local bz = bu[bw]
			if not bz then
				return
			end
			for i = 1, #bz.strokes do
				local st = bz.strokes[i]
				if by and by > 0 then
					H(st, { Color = bx }, by)
				else
					st.Color = bx
				end
			end
			for i = 1, #bz.fills do
				local fl = bz.fills[i]
				if by and by > 0 then
					H(fl, { BackgroundColor3 = bx }, by)
				else
					fl.BackgroundColor3 = bx
				end
			end
		end
		local function bw(bx, by)
			local bz = _iw("Frame")
			bz.Name = "VectorIcon"
			bz.AnchorPoint = _v2(0.5, 0.5)
			bz.Position = _un(0.5, 0, 0.5, 0)
			bz.Size = _un(0, 18, 0, 18)
			bz.BackgroundTransparency = 1
			bz.BorderSizePixel = 0
			bz.Parent = bx
			local bA = {}
			local bB = {}
			local function bD(x, y, w, h, bE, bF, bG, bH)
				local f = _iw("Frame", bz)
				f.Position = _un(0, x, 0, y)
				f.Size = _un(0, w, 0, h)
				f.BorderSizePixel = 0
				f.ZIndex = bG or 1
				if bH then
					f.BackgroundColor3 = Q.SidebarBg
					f.BackgroundTransparency = 0
					Y(f, "BackgroundColor3", "SidebarBg")
				else
					f.BackgroundTransparency = 1
				end
				if bE and bE > 0 then
					local c = _iw("UICorner", f)
					c.CornerRadius = (bE >= 99) and UDim.new(1, 0) or UDim.new(0, bE)
				end
				local s = _iw("UIStroke", f)
				s.Color = Q.TabDim
				s.Thickness = bF or 1.2
				_tin(bA, s)
				return f
			end
			local function bE(x, y, w, h, bF, bG)
				local f = _iw("Frame", bz)
				f.Position = _un(0, x, 0, y)
				f.Size = _un(0, w, 0, h)
				f.BackgroundColor3 = Q.TabDim
				f.BackgroundTransparency = 0
				f.BorderSizePixel = 0
				f.ZIndex = bG or 1
				if bF and bF > 0 then
					local c = _iw("UICorner", f)
					c.CornerRadius = (bF >= 99) and UDim.new(1, 0) or UDim.new(0, bF)
				end
				_tin(bB, f)
				return f
			end
			if by == "Dashboard" then
				bD(3, 3, 4, 5, 1, 1.2, 1)
				bD(3, 12, 4, 3, 1, 1.2, 1)
				bD(11, 3, 4, 3, 1, 1.2, 1)
				bD(11, 10, 4, 5, 1, 1.2, 1)
			elseif by == "Visuals" then
				bD(2, 5, 14, 8, 99, 1.25, 1)
				bD(6.5, 6.5, 5, 5, 99, 1.2, 2)
				bE(8, 8, 2, 2, 99, 3)
			elseif by == "Combat" then
				bD(4, 4, 10, 10, 99, 1.25, 1)
				bE(8, 1, 2, 4, 99, 2)
				bE(8, 13, 2, 4, 99, 2)
				bE(1, 8, 4, 2, 99, 2)
				bE(13, 8, 4, 2, 99, 2)
				bE(8, 8, 2, 2, 99, 2)
			elseif by == "Misc" then
				bE(2, 3.25, 14, 1.5, 99, 1)
				bD(10.5, 2.25, 3.5, 3.5, 99, 1.25, 2, _T)
				bE(2, 8.25, 14, 1.5, 99, 1)
				bD(4.5, 7.25, 3.5, 3.5, 99, 1.25, 2, _T)
				bE(2, 13.25, 14, 1.5, 99, 1)
				bD(9.5, 12.25, 3.5, 3.5, 99, 1.25, 2, _T)
			elseif by == "Lobby Statistics" then
				bE(2, 15, 14, 1.5, 99, 1)
				bE(3, 9, 2.5, 5, 1, 1)
				bE(7.75, 3, 2.5, 11, 1, 1)
				bE(12.5, 6, 2.5, 8, 1, 1)
			else
				bD(3, 4, 4, 2, 1, 1.2, 1)
				bD(3, 6, 12, 8, 1, 1.2, 2, _T)
				bE(5.5, 9.5, 7, 1.2, 99, 3)
			end
			bu[by] = { strokes = bA, fills = bB }
			return bz
		end
		local function bx(by)
			if
				e.CurrentTab == by
				and e.TabPages[by]
				and e.TabPages[by].Visible
				and e.TabPages[by].GroupTransparency == 0
			then
				return
			end
			e.CurrentTab = by
			if bp then
				bp.Text = "<b>" .. _ts(by) .. "</b>"
			end
			for id, bz in _pr(e.TabPages) do
				if id == by then
					bz.Visible = _T
					bz.GroupTransparency = 0
					H(bz, { GroupTransparency = 0 }, 0.15)
				else
					bz.Visible = _F
				end
			end
			for id, bz in _pr(e.TabButtons) do
				local bA = (id == by)
				bv(id, bA and Q.TabActive or Q.TabDim, 0.12)
				local bB = bz:FindFirstChild("ActiveBar")
				if bB then
					H(bB, { BackgroundTransparency = bA and 0 or 1 }, 0.12)
				end
				bz.BackgroundTransparency = 1
			end
		end
		local function by(id, bz, bA)
			local bB = _iw("TextButton")
			bB.Name = _sf("TabBtn_%02d_%s", bA or 1, id)
			bB.LayoutOrder = bA or 1
			bB.Size = _un(0, 32, 0, 32)
			bB.BackgroundTransparency = 1
			bB.BorderSizePixel = 0
			bB.AutoButtonColor = _F
			bB.Text = ""
			bB.Parent = bn
			local bD = _iw("Frame", bB)
			bD.Name = "ActiveBar"
			bD.Size = _un(0, 2, 0, 16)
			bD.Position = _un(0, 0, 0.5, -8)
			bD.BackgroundColor3 = Q.Accent
			bD.BorderSizePixel = 0
			bD.BackgroundTransparency = 1
			Y(bD, "BackgroundColor3", "Accent")
			bw(bB, id)
			Z(function()
				if not bB or not bB.Parent then
					return
				end
				bv(id, (e.CurrentTab == id) and Q.TabActive or Q.TabDim, 0)
			end)
			aa("button", function(bs)
				if not bB or not bB.Parent then
					return
				end
				bB.Size = _un(0, 32, 0, _mc(_mf(32 * bs + 0.5), 28, 52))
			end)
			bB.MouseEnter:Connect(function()
				if e.CurrentTab ~= id then
					bv(id, Q.TabHover, 0.1)
				end
			end)
			bB.MouseLeave:Connect(function()
				if e.CurrentTab ~= id then
					bv(id, Q.TabDim, 0.1)
				end
			end)
			bB.MouseButton1Click:Connect(function()
				bx(id)
			end)
			local bE = _iw("CanvasGroup")
			bE.Name = "Page_" .. id
			bE.Size = _un(1, 0, 1, 0)
			bE.BackgroundTransparency = 1
			bE.BorderSizePixel = 0
			bE.Visible = _F
			bE.Parent = bt
			local bF = _iw("ScrollingFrame")
			bF.Name = "Scroll"
			bF.Size = _un(1, 0, 1, 0)
			bF.BackgroundTransparency = 1
			bF.BorderSizePixel = 0
			bF.ScrollBarThickness = 2
			bF.ScrollBarImageColor3 = Q.BorderActive
			bF.CanvasSize = _un(0, 0, 0, 0)
			bF.AutomaticCanvasSize = Enum.AutomaticSize.Y
			bF.Parent = bE
			Y(bF, "ScrollBarImageColor3", "BorderActive")
			local bG = _iw("UIListLayout", bF)
			bG.Padding = UDim.new(0, 4)
			bG.SortOrder = Enum.SortOrder.LayoutOrder
			local bH = _iw("UIPadding", bF)
			bH.PaddingTop = UDim.new(0, 4)
			bH.PaddingBottom = UDim.new(0, 10)
			bH.PaddingLeft = UDim.new(0, 2)
			bH.PaddingRight = UDim.new(0, 6)
			e.TabPages[id] = bE
			e.TabButtons[id] = bB
			return bF
		end
		local bz, bA = nil, nil
		local function bB()
			if bz then
				bz:Destroy()
				bz = nil
			end
			if bA then
				bA:Destroy()
				bA = nil
			end
			e.ColorPickerOverlay = nil
		end
		e.CloseColorPicker = bB
		local function bD(bE, bF, bG)
			if bz then
				bB()
				return
			end
			bA = _iw("TextButton", ab)
			e.ColorPickerOverlay = bA
			bA.Size = _un(1, 0, 1, 0)
			bA.BackgroundTransparency = 1
			bA.Text = ""
			bA.ZIndex = 90
			bA.MouseButton1Click:Connect(bB)
			local bH = _iw("Frame", ab)
			bH.Name = "ColorPickerPopup"
			bH.Size = _un(0, 140, 0, 145)
			local ax, ay = bE.AbsolutePosition.X, bE.AbsolutePosition.Y
			bH.Position =
				_un(0, _mc(ax + 20, 10, ab.AbsoluteSize.X - 150), 0, _mc(ay - 20, 10, ab.AbsoluteSize.Y - 155))
			bH.BackgroundColor3 = Q.PopupBg
			bH.BorderSizePixel = 0
			bH.ZIndex = 95
			bz = bH
			local bI = _iw("UICorner", bH)
			bI.CornerRadius = UDim.new(0, 6)
			local bJ = _iw("UIStroke", bH)
			bJ.Color = Q.PopupBorder
			bJ.Thickness = 1
			local h, s, v = _C3.toHSV(bF or _cr(255, 255, 255))
			local bK = _iw("ImageButton", bH)
			bK.Size = _un(1, -16, 0, 75)
			bK.Position = _un(0, 8, 0, 8)
			bK.Image = "rbxassetid://4155801252"
			bK.BackgroundColor3 = _C3.fromHSV(h, 1, 1)
			bK.BorderSizePixel = 0
			bK.AutoButtonColor = _F
			bK.ZIndex = 96
			local bL = _iw("Frame", bK)
			bL.Size = _un(0, 5, 0, 5)
			bL.AnchorPoint = _v2(0.5, 0.5)
			bL.Position = _un(s, 0, 1 - v, 0)
			bL.BackgroundColor3 = _cr(255, 255, 255)
			bL.BorderSizePixel = 0
			local bM = _iw("UICorner", bL)
			bM.CornerRadius = UDim.new(1, 0)
			local bN = _iw("TextButton", bH)
			bN.Size = _un(1, -16, 0, 7)
			bN.Position = _un(0, 8, 0, 88)
			bN.BorderSizePixel = 0
			bN.Text = ""
			bN.AutoButtonColor = _F
			bN.ZIndex = 96
			local bO = _iw("UICorner", bN)
			bO.CornerRadius = UDim.new(1, 0)
			local bP = _iw("UIGradient", bN)
			bP.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, _cr(255, 0, 0)),
				ColorSequenceKeypoint.new(0.17, _cr(255, 255, 0)),
				ColorSequenceKeypoint.new(0.33, _cr(0, 255, 0)),
				ColorSequenceKeypoint.new(0.50, _cr(0, 255, 255)),
				ColorSequenceKeypoint.new(0.67, _cr(0, 0, 255)),
				ColorSequenceKeypoint.new(0.83, _cr(255, 0, 255)),
				ColorSequenceKeypoint.new(1.00, _cr(255, 0, 0)),
			})
			local bQ = _iw("TextBox", bH)
			bQ.Size = _un(1, -16, 0, 20)
			bQ.Position = _un(0, 8, 0, 102)
			bQ.BackgroundColor3 = Q.InputBg
			bQ.BorderSizePixel = 0
			bQ.Font = Enum.Font.GothamMedium
			bQ.RichText = _T
			bQ.Text = F("#" .. (bF or _cr(255, 255, 255)):ToHex():upper())
			bQ.TextColor3 = Q.TextActive
			bQ.TextSize = 10
			bQ.ZIndex = 96
			local bR = _iw("UICorner", bQ)
			bR.CornerRadius = UDim.new(0, 4)
			local function bT(c)
				bE.BackgroundColor3 = c
				bQ.Text = F("#" .. c:ToHex():upper())
				if bG then
					bG(c)
				end
			end
			local function bU()
				local c = _C3.fromHSV(h, s, v)
				bK.BackgroundColor3 = _C3.fromHSV(h, 1, 1)
				bL.Position = _un(s, 0, 1 - v, 0)
				bT(c)
			end
			bQ.FocusLost:Connect(function()
				local bV = bQ.Text:gsub("#", ""):gsub("%s+", "")
				local bW, bX = _pc(function()
					return _C3.fromHex(bV)
				end)
				if bW and bX then
					h, s, v = _C3.toHSV(bX)
					bU()
				else
					bQ.Text = F("#" .. _C3.fromHSV(h, s, v):ToHex():upper())
				end
			end)
			local bV, bW = _F, _F
			bK.InputBegan:Connect(function(bX)
				if
					bX.UserInputType == Enum.UserInputType.MouseButton1
					or bX.UserInputType == Enum.UserInputType.Touch
				then
					bV = _T
					s = _mc((bX.Position.X - bK.AbsolutePosition.X) / bK.AbsoluteSize.X, 0, 1)
					v = 1 - _mc((bX.Position.Y - bK.AbsolutePosition.Y) / bK.AbsoluteSize.Y, 0, 1)
					bU()
				end
			end)
			bN.InputBegan:Connect(function(bX)
				if
					bX.UserInputType == Enum.UserInputType.MouseButton1
					or bX.UserInputType == Enum.UserInputType.Touch
				then
					bW = _T
					h = _mc((bX.Position.X - bN.AbsolutePosition.X) / bN.AbsoluteSize.X, 0, 1)
					bU()
				end
			end)
			o.InputEnded:Connect(function(bX)
				if
					bX.UserInputType == Enum.UserInputType.MouseButton1
					or bX.UserInputType == Enum.UserInputType.Touch
				then
					bV = _F
					bW = _F
				end
			end)
			o.InputChanged:Connect(function(bX)
				if
					bX.UserInputType == Enum.UserInputType.MouseMovement
					or bX.UserInputType == Enum.UserInputType.Touch
				then
					if bV then
						s = _mc((bX.Position.X - bK.AbsolutePosition.X) / bK.AbsoluteSize.X, 0, 1)
						v = 1 - _mc((bX.Position.Y - bK.AbsolutePosition.Y) / bK.AbsoluteSize.Y, 0, 1)
						bU()
					elseif bW then
						h = _mc((bX.Position.X - bN.AbsolutePosition.X) / bN.AbsoluteSize.X, 0, 1)
						bU()
					end
				end
			end)
		end
		local UI = {}
		function UI.createTwoColumnLayout(bE)
			local bF = bE:FindFirstChildOfClass("UIListLayout")
			if bF then
				bF:Destroy()
			end
			local bG = _iw("Frame", bE)
			bG.Name = "LeftColumn"
			bG.Size = _un(0.5, -6, 1, 0)
			bG.Position = _un(0, 0, 0, 0)
			bG.BackgroundTransparency = 1
			local bH = _iw("UIListLayout", bG)
			bH.Padding = UDim.new(0, 10)
			bH.SortOrder = Enum.SortOrder.LayoutOrder
			local bI = _iw("Frame", bE)
			bI.Name = "RightColumn"
			bI.Size = _un(0.5, -6, 1, 0)
			bI.Position = _un(0.5, 6, 0, 0)
			bI.BackgroundTransparency = 1
			local bJ = _iw("UIListLayout", bI)
			bJ.Padding = UDim.new(0, 10)
			bJ.SortOrder = Enum.SortOrder.LayoutOrder
			return bG, bI
		end
		function UI.createCard(bE, bF, bG)
			local bH = _iw("Frame", bE)
			local bI = (bF ~= nil and bF ~= "")
			local bJ = bI and bF:gsub("%s+", "") or "Section"
			bH.Name = "Card_" .. bJ
			bH.Size = _un(1, 0, 0, bI and 44 or 16)
			bH.AutomaticSize = Enum.AutomaticSize.Y
			bH.BackgroundColor3 = Q.SidebarBg
			bH.BorderSizePixel = 0
			bH.LayoutOrder = bG or 1
			Y(bH, "BackgroundColor3", "SidebarBg")
			local bK = _iw("UICorner", bH)
			bK.CornerRadius = UDim.new(0, 3)
			local bL = _iw("UIStroke", bH)
			bL.Color = Q.Border
			bL.Thickness = 1
			Y(bL, "Color", "Border")
			local bM = 8
			if bI then
				local bN = _iw("TextLabel", bH)
				bN.Name = "Header"
				bN.Size = _un(1, -24, 0, 14)
				bN.Position = _un(0, 12, 0, 10)
				bN.BackgroundTransparency = 1
				bN.Font = Enum.Font.GothamBold
				bN.Text = bF
				bN.TextSize = 11
				bN.TextColor3 = Q.TextDim
				bN.TextXAlignment = Enum.TextXAlignment.Left
				Y(bN, "TextColor3", "TextDim")
				local bO = _iw("Frame", bH)
				bO.Name = "Divider"
				bO.Size = _un(1, -24, 0, 1)
				bO.Position = _un(0, 12, 0, 29)
				bO.BackgroundColor3 = Q.Divider
				bO.BorderSizePixel = 0
				Y(bO, "BackgroundColor3", "Divider")
				bM = 36
			end
			local bN = _iw("Frame", bH)
			bN.Name = "Content"
			bN.Size = _un(1, -24, 0, 0)
			bN.Position = _un(0, 12, 0, bM)
			bN.AutomaticSize = Enum.AutomaticSize.Y
			bN.BackgroundTransparency = 1
			local bO = _iw("UIPadding", bN)
			bO.PaddingBottom = UDim.new(0, 8)
			if not bI then
				bO.PaddingTop = UDim.new(0, 4)
			end
			local bP = _iw("UIListLayout", bN)
			bP.Padding = UDim.new(0, 6)
			bP.SortOrder = Enum.SortOrder.LayoutOrder
			return bN, bH
		end
		function UI.createCategory(bE, bF)
			local bG = _iw("Frame", bE)
			bG.Name = "Cat_" .. bF
			bG.Size = _un(1, 0, 0, 22)
			bG.BackgroundTransparency = 1
			bG.BorderSizePixel = 0
			bG.ClipsDescendants = _T
			local bH = _iw("Frame", bG)
			bH.Size = _un(1, 0, 0, 20)
			bH.BackgroundTransparency = 1
			local bI = _iw("TextLabel", bH)
			bI.Size = _un(0, 12, 1, 0)
			bI.Position = _un(0, 3, 0, 0)
			bI.BackgroundTransparency = 1
			bI.Font = Enum.Font.GothamMedium
			bI.Text = "â–¶"
			bI.TextColor3 = Q.TextMuted
			bI.TextSize = 7
			local bJ = _iw("TextLabel", bH)
			bJ.Size = _un(1, -20, 1, 0)
			bJ.Position = _un(0, 18, 0, 0)
			bJ.BackgroundTransparency = 1
			bJ.Font = Enum.Font.GothamBold
			bJ.RichText = _T
			bJ.Text = F(bF)
			bJ.TextColor3 = Q.TextDim
			bJ.TextSize = 10
			bJ.TextXAlignment = Enum.TextXAlignment.Left
			local bK = _iw("TextButton", bH)
			bK.Size = _un(1, 0, 1, 0)
			bK.BackgroundTransparency = 1
			bK.Text = ""
			local bL = _iw("Frame", bG)
			bL.Size = _un(1, -4, 0, 0)
			bL.Position = _un(0, 4, 0, 22)
			bL.BackgroundTransparency = 1
			bL.Visible = _F
			local bM = _iw("UIListLayout", bL)
			bM.Padding = UDim.new(0, 4)
			local bN = _F
			local function bO()
				return _mf(20 * (T.Toggle or 1) + 0.5)
			end
			Z(function()
				bI.TextColor3 = Q.TextMuted
				bJ.TextColor3 = bN and Q.TextActive or Q.TextDim
			end)
			aa("toggle", function(ts)
				local bP = _mf(20 * ts + 0.5)
				bH.Size = _un(1, 0, 0, bP)
				bJ.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				bI.TextSize = _mc(_mf(7 * ts + 0.5), 7, 11)
				bL.Position = _un(0, 4, 0, bP + 2)
				bG.Size = _un(1, 0, 0, bN and (bM.AbsoluteContentSize.Y + bP + 6) or (bP + 2))
			end)
			bK.MouseButton1Click:Connect(function()
				bN = not bN
				bL.Visible = bN
				local bP = bO()
				H(bI, { Rotation = bN and 90 or 0 }, 0.15)
				H(bJ, { TextColor3 = bN and Q.TextActive or Q.TextDim }, 0.15)
				H(bG, { Size = _un(1, 0, 0, bN and (bM.AbsoluteContentSize.Y + bP + 6) or (bP + 2)) }, 0.15)
			end)
			bM:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if bN then
					local bP = bO()
					H(bG, { Size = _un(1, 0, 0, bM.AbsoluteContentSize.Y + bP + 6) }, 0.1)
				end
			end)
			return bL
		end
		function UI._SetupKeybindButton(bE)
			local bF = (type(bE.DefaultBind) == "string" and bE.DefaultBind ~= "") and bE.DefaultBind or "None"
			local bG = _iw("TextButton", bE.Parent)
			bG.Size = _un(0, 42, 1, 0)
			bG.Position = _un(1, -45, 0, 0)
			bG.BackgroundTransparency = 1
			bG.Font = Enum.Font.GothamMedium
			bG.RichText = _T
			bG.TextColor3 = Q.KeybindText
			bG.TextSize = 9
			bG.TextXAlignment = Enum.TextXAlignment.Right
			local bH = Enum.KeyCode.Unknown
			if bF ~= "None" then
				_pc(function()
					bH = Enum.KeyCode[bF]
				end)
			end
			local bI = _F
			local bJ = nil
			local bK = 0
			local bL = _F
			local function bM(bN)
				if bN == bI then
					return
				end
				bI = bN
				if bN then
					e._ListeningBindCount = (e._ListeningBindCount or 0) + 1
				else
					e._ListeningBindCount = _mx(0, (e._ListeningBindCount or 1) - 1)
				end
			end
			local bN = {
				Name = bE.BindName,
				DisplayName = bE.DisplayName,
				SettingKey = bE.SettingKey,
				Key = bH,
				MobPinned = _F,
				Toggle = bE.Toggle,
				GetActive = bE.GetActive,
			}
			local function bO()
				if not bG or not bG.Parent then
					return
				end
				if bI then
					bG.Text = F("[...]")
					bG.TextColor3 = Q.Accent
				elseif bN.MobPinned then
					if bF == "None" then
						bG.Text = F("[Mob]")
					else
						bG.Text = F("[" .. bF .. "|M]")
					end
					bG.TextColor3 = Q.Accent
				else
					bG.Text = F("[" .. bF .. "]")
					bG.TextColor3 = Q.KeybindText
				end
			end
			bN.RefreshBindVisual = bO
			_tin(e.RegisteredKeybinds, bN)
			bO()
			am(bE.SettingKey .. "_Bind", bF, function(v)
				bF = (type(v) == "string" and v ~= "") and v or "None"
				local pk = Enum.KeyCode.Unknown
				if bF ~= "None" then
					_pc(function()
						pk = Enum.KeyCode[bF]
					end)
				end
				bN.Key = pk
				bO()
				if bE.OnBindSet then
					_pc(bE.OnBindSet, pk)
				end
				if e.RebuildMobileKeybinds then
					_pc(e.RebuildMobileKeybinds)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end)
			am(bE.SettingKey .. "_MobBind", _F, function(v)
				bN.MobPinned = (v == _T)
				bO()
				if e.RebuildMobileKeybinds then
					_pc(e.RebuildMobileKeybinds)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end)
			local function bP()
				if bJ then
					bJ:Disconnect()
					bJ = nil
				end
				bM(_F)
				bN.Key = Enum.KeyCode.Unknown
				bN.MobPinned = _F
				bF = "None"
				bO()
				ao(bE.SettingKey .. "_Bind", "None")
				ao(bE.SettingKey .. "_MobBind", _F)
				if bE.AltBindKey then
					ao(bE.AltBindKey, "None")
				end
				if bE.OnBindSet then
					_pc(bE.OnBindSet, nil)
				end
				if e.RebuildMobileKeybinds then
					_pc(e.RebuildMobileKeybinds)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end
			bG.InputBegan:Connect(function(bQ)
				if bQ.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				bK = bK + 1
				local bR = bK
				local bT = _T
				bQ.Changed:Connect(function()
					if bQ.UserInputState == Enum.UserInputState.End then
						bT = _F
					end
				end)
				_tkd(0.55, function()
					if bT and bK == bR and (bN.MobPinned or bF ~= "None" or bI) then
						bL = _T
						bP()
						ad("Keybind", _ts(bE.DisplayName or bE.BindName) .. " bind cleared.", "info", 1.5)
					end
				end)
			end)
			bG.MouseButton2Click:Connect(bP)
			bG.MouseButton1Click:Connect(function()
				if bL then
					bL = _F
					return
				end
				if e.Settings["Mobile Keybinds_TapToPin"] == _T then
					if bJ then
						bJ:Disconnect()
						bJ = nil
					end
					bM(_F)
					bN.MobPinned = not bN.MobPinned
					ao(bE.SettingKey .. "_MobBind", bN.MobPinned)
					if bN.MobPinned and e.Settings["Mobile Keybinds_Enabled"] ~= _T then
						ao("Mobile Keybinds_Enabled", _T)
						if e.Setters["Mobile Keybinds_Enabled"] then
							_pc(e.Setters["Mobile Keybinds_Enabled"], _T)
						end
					end
					bO()
					if e.RebuildMobileKeybinds then
						_pc(e.RebuildMobileKeybinds)
					end
					if e.RefreshFeatureOverlays then
						_pc(e.RefreshFeatureOverlays)
					end
					return
				end
				if bI then
					bP()
					return
				end
				bM(_T)
				bO()
				if bJ then
					bJ:Disconnect()
				end
				bJ = o.InputBegan:Connect(function(bQ)
					local bR = bQ.UserInputType == Enum.UserInputType.Keyboard
					local bT = bQ.UserInputType.Name:find("Gamepad")
					if bR or bT then
						if bJ then
							bJ:Disconnect()
							bJ = nil
						end
						bM(_F)
						if
							bQ.KeyCode == Enum.KeyCode.Backspace
							or bQ.KeyCode == Enum.KeyCode.Delete
							or bQ.KeyCode == Enum.KeyCode.Escape
							or bQ.KeyCode == Enum.KeyCode.ButtonSelect
							or bQ.KeyCode == Enum.KeyCode.ButtonB
						then
							bP()
						elseif bQ.KeyCode and bQ.KeyCode ~= Enum.KeyCode.Unknown then
							bN.Key = bQ.KeyCode
							bF = bQ.KeyCode.Name
							bO()
							ao(bE.SettingKey .. "_Bind", bF)
							if bE.AltBindKey then
								ao(bE.AltBindKey, bF)
							end
							if bE.OnBindSet then
								_pc(bE.OnBindSet, bQ.KeyCode)
							end
							if e.RebuildMobileKeybinds then
								_pc(e.RebuildMobileKeybinds)
							end
							if e.RefreshFeatureOverlays then
								_pc(e.RefreshFeatureOverlays)
							end
						else
							bP()
						end
					end
				end)
			end)
			return bG, bN
		end
		function UI.createFunctionModule(bE, bF, bG, bH, bI, bJ, bK, bL)
			local bM = _iw("Frame", bE)
			bM.Name = "Mod_" .. bF
			bM.Size = _un(1, 0, 0, 22)
			bM.BackgroundColor3 = Q.ModuleBg
			bM.BackgroundTransparency = 1
			bM.BorderSizePixel = 0
			bM.ClipsDescendants = _T
			Y(bM, "BackgroundColor3", "ModuleBg")
			local mC = _iw("UICorner", bM)
			mC.CornerRadius = UDim.new(0, 5)
			local bN = _iw("UIStroke", bM)
			bN.Color = Q.Border
			bN.Thickness = 1
			bN.Transparency = 1
			Y(bN, "Color", "Border")
			local bO = _iw("Frame", bM)
			bO.Size = _un(1, 0, 0, 20)
			bO.BackgroundTransparency = 1
			local bP = nil
			local bQ = nil
			if not bL then
				bP = _iw("TextLabel", bO)
				bP.Size = _un(0, 12, 1, 0)
				bP.Position = _un(0, 3, 0, 0)
				bP.BackgroundTransparency = 1
				bP.Font = Enum.Font.GothamMedium
				bP.Text = "â–¶"
				bP.TextColor3 = Q.TextMuted
				bP.TextSize = 7
				bQ = _iw("TextButton", bO)
				bQ.Size = _un(0, 20, 0, 20)
				bQ.Position = _un(0, 0, 0, 0)
				bQ.BackgroundTransparency = 1
				bQ.Text = ""
			end
			local bR = (bK == _T)
			local bT = (bJ == _T) and not bL
			local bU = al(bF) or al(bF .. "_Enabled")
			local function bV()
				if e.IsPremium == _T then
					return F(bF)
				elseif bU then
					return F(bF .. ' <font color="#8E8E9E">+</font>')
				else
					return F(bF)
				end
			end
			local bW = _iw("TextButton", bO)
			bW.Size = bL and _un(1, -55, 1, 0) or _un(1, -69, 1, 0)
			bW.Position = bL and _un(0, 6, 0, 0) or _un(0, 20, 0, 0)
			bW.BackgroundTransparency = 1
			bW.Font = Enum.Font.GothamMedium
			bW.RichText = _T
			bW.Text = bV()
			e._PremiumBadgeButtons = e._PremiumBadgeButtons or {}
			_tin(e._PremiumBadgeButtons, { Btn = bW, GetText = bV })
			bW.TextColor3 = bR and Q.Accent or Q.TextMuted
			bW.TextSize = 10
			bW.TextXAlignment = Enum.TextXAlignment.Left
			local bX, bY
			local bZ = function(b0)
				local b1 = b0 ~= nil and b0 or not bR
				if b1 == _T and (not e.IsFeatureAllowed(bF .. "_Enabled") or not e.IsFeatureAllowed(bF)) then
					ad("Premium Required", bF .. " is exclusive to Premium tier users.", "warning")
					bR = _F
					H(bW, { TextColor3 = Q.TextMuted }, 0.12)
					ao(bF .. "_Enabled", _F)
					if e.RefreshFeatureOverlays then
						_pc(e.RefreshFeatureOverlays)
					end
					return
				end
				bR = b1
				H(bW, { TextColor3 = bR and Q.Accent or Q.TextMuted }, 0.12)
				ao(bF .. "_Enabled", bR)
				if bH then
					bH(bR)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end
			bX, bY = UI._SetupKeybindButton({
				Parent = bO,
				BindName = bF,
				SettingKey = bF,
				DefaultBind = bG,
				OnBindSet = bI,
				Toggle = bZ,
				GetActive = function()
					return bR
				end,
			})
			if e.RegisteredModules then
				local b0 = e.TabPages and e.TabPages["Visuals"]
				local b1 = (b0 and bE and bE:IsDescendantOf(b0)) == _T
				_tin(e.RegisteredModules, {
					Name = bF,
					SettingKey = bF .. "_Enabled",
					BindData = bY,
					GetActive = function()
						return bR
					end,
					IsVisual = b1,
				})
			end
			am(bF .. "_Enabled", bR, function(v)
				if v == _T and (not e.IsFeatureAllowed(bF .. "_Enabled") or not e.IsFeatureAllowed(bF)) then
					v = _F
				end
				bR = v
				bW.TextColor3 = bR and Q.Accent or Q.TextMuted
				if bH then
					_pc(bH, bR)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end)
			local b0 = _iw("Frame", bM)
			b0.Size = _un(1, -12, 0, 0)
			b0.Position = _un(0, 6, 0, 22)
			b0.BackgroundTransparency = 1
			b0.Visible = bT
			local b1 = _iw("UIListLayout", b0)
			b1.Padding = UDim.new(0, 4)
			if bT then
				bP.Rotation = 90
				bN.Transparency = 0
				bM.BackgroundTransparency = 0
				bM.Size = _un(1, 0, 0, 50)
			end
			local function b2()
				return _mf(20 * (T.Toggle or 1) + 0.5)
			end
			Z(function()
				if bP then
					bP.TextColor3 = Q.TextMuted
				end
				bW.TextColor3 = bR and Q.Accent or Q.TextMuted
				if bY and bY.RefreshBindVisual then
					bY.RefreshBindVisual()
				end
			end)
			aa("toggle", function(ts)
				local b3 = _mf(20 * ts + 0.5)
				local b4 = _mf(20 * ts + 0.5)
				local b5 = _mf(42 * (0.8 + 0.2 * ts) + 0.5)
				local b6 = bL and 6 or _mx(20, b4)
				bO.Size = _un(1, 0, 0, b3)
				if bP and bQ then
					bP.TextSize = _mc(_mf(7 * ts + 0.5), 7, 11)
					bQ.Size = _un(0, b4, 0, b3)
				end
				bX.Size = _un(0, b5, 1, 0)
				bX.Position = _un(1, -(b5 + 3), 0, 0)
				bX.TextSize = _mc(_mf(9 * (0.75 + 0.25 * ts) + 0.5), 8, 13)
				bW.Position = _un(0, b6, 0, 0)
				bW.Size = _un(1, -(b6 + b5 + 7), 1, 0)
				bW.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				b0.Position = _un(0, 6, 0, b3 + 2)
				bM.Size = _un(1, 0, 0, bT and (b1.AbsoluteContentSize.Y + b3 + 8) or (b3 + 2))
			end)
			local function b3()
				if bL then
					return
				end
				bT = not bT
				b0.Visible = bT
				local b4 = b2()
				H(bP, { Rotation = bT and 90 or 0 }, 0.15)
				H(bN, { Transparency = bT and 0 or 1 }, 0.15)
				H(
					bM,
					{
						BackgroundTransparency = bT and 0 or 1,
						Size = _un(1, 0, 0, bT and (b1.AbsoluteContentSize.Y + b4 + 8) or (b4 + 2)),
					},
					0.15
				)
			end
			bW.MouseButton1Click:Connect(function()
				bY.Toggle()
			end)
			if not bL then
				bW.MouseButton2Click:Connect(b3)
				if bQ then
					bQ.MouseButton1Click:Connect(b3)
				end
			end
			b1:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if bT then
					local b4 = b2()
					H(bM, { Size = _un(1, 0, 0, b1.AbsoluteContentSize.Y + b4 + 8) }, 0.1)
				end
			end)
			return b0, bM
		end
		function UI.addTextToggle(bE, bF, bG, bH, bI, bJ)
			local bK = _iw("Frame", bE)
			bK.Size = _un(1, 0, 0, 20)
			bK.BackgroundTransparency = 1
			local bL = (bJ ~= nil)
			local bM = _iw("TextButton", bK)
			bM.Size = _un(1, bL and -68 or -20, 1, 0)
			bM.Position = _un(0, 20, 0, 0)
			bM.BackgroundTransparency = 1
			bM.Font = Enum.Font.GothamMedium
			bM.RichText = _T
			bM.TextXAlignment = Enum.TextXAlignment.Left
			bM.TextSize = 10
			bM.Text = F(bF)
			local bN = (bG == _T)
			bM.TextColor3 = bN and Q.Accent or Q.TextMuted
			local bO = nil
			local bP = (bE and bE.Parent and bE.Parent.Name:match("^Mod_(.+)"))
			local bQ = bI or (bP and (bP .. "_" .. bF)) or bF
			local bR = al(bQ) or al(bF)
			local function bT()
				if e.IsPremium == _T then
					return F(bF)
				elseif bR then
					return F(bF .. ' <font color="#8E8E9E">+</font>')
				else
					return F(bF)
				end
			end
			bM.Text = bT()
			e._PremiumBadgeButtons = e._PremiumBadgeButtons or {}
			_tin(e._PremiumBadgeButtons, { Btn = bM, GetText = bT })
			am(bQ, bN, function(v)
				if v == _T and (not e.IsFeatureAllowed(bQ) or not e.IsFeatureAllowed(bF)) then
					v = _F
				end
				bN = v
				bM.TextColor3 = bN and Q.Accent or Q.TextMuted
				if bH then
					_pc(bH, bN)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end)
			if e.Settings[bF] == nil then
				e.Settings[bF] = bN
			end
			local function bU(bV)
				local bW = bV ~= nil and bV or not bN
				if bW == _T and (not e.IsFeatureAllowed(bQ) or not e.IsFeatureAllowed(bF)) then
					ad("Premium Required", bF .. " is exclusive to Premium tier users.", "warning")
					bN = _F
					H(bM, { TextColor3 = Q.TextMuted }, 0.12)
					ao(bQ, _F)
					ao(bF, _F)
					if e.RefreshFeatureOverlays then
						_pc(e.RefreshFeatureOverlays)
					end
					return
				end
				bN = bW
				H(bM, { TextColor3 = bN and Q.Accent or Q.TextMuted }, 0.12)
				ao(bQ, bN)
				ao(bF, bN)
				if bN and bP and bP ~= "GUI Changer" and e.Settings[bP .. "_Enabled"] == _F then
					ao(bP .. "_Enabled", _T)
					if e.Setters[bP .. "_Enabled"] then
						_pc(e.Setters[bP .. "_Enabled"], _T)
					end
				end
				if bH then
					bH(bN)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end
			bM.MouseButton1Click:Connect(function()
				bU()
			end)
			local bV = nil
			if bL then
				bO, bV = UI._SetupKeybindButton({
					Parent = bK,
					BindName = bQ,
					DisplayName = bF,
					SettingKey = bQ,
					AltBindKey = bF .. "_Bind",
					DefaultBind = bJ,
					Toggle = bU,
					GetActive = function()
						return bN
					end,
				})
			end
			Z(function()
				bM.TextColor3 = bN and Q.Accent or Q.TextMuted
				if bV and bV.RefreshBindVisual then
					bV.RefreshBindVisual()
				end
			end)
			aa("toggle", function(ts)
				bK.Size = _un(1, 0, 0, _mf(20 * ts + 0.5))
				bM.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				if bO then
					local bW = _mf(42 * (0.8 + 0.2 * ts) + 0.5)
					bO.Size = _un(0, bW, 1, 0)
					bO.Position = _un(1, -(bW + 3), 0, 0)
					bO.TextSize = _mc(_mf(9 * (0.75 + 0.25 * ts) + 0.5), 8, 13)
					bM.Size = _un(1, -(24 + bW), 1, 0)
				end
			end)
			return bK
		end
		function UI.addInlineChoices(bE, bF, bG, bH, bI)
			local bJ = _iw("Frame", bE)
			bJ.Size = _un(1, 0, 0, 16)
			bJ.BackgroundTransparency = 1
			local l = _iw("UIListLayout", bJ)
			l.FillDirection = Enum.FillDirection.Horizontal
			l.Padding = UDim.new(0, 8)
			local bK = bG or 1
			local bL = {}
			local bM = bI or ("Choice_" .. _tcc(bF, "_"))
			am(bM, bK, function(v)
				bK = _mc(v, 1, #bF)
				for bN, bO in _ip(bL) do
					bO.TextColor3 = (bN == bK) and Q.Accent or Q.TextMuted
				end
				if bH then
					bH(bF[bK], bK)
				end
			end)
			for i, bN in _ip(bF) do
				local b = _iw("TextButton", bJ)
				b.Size = _un(0, 0, 1, 0)
				b.AutomaticSize = Enum.AutomaticSize.X
				b.BackgroundTransparency = 1
				b.Font = Enum.Font.GothamMedium
				b.RichText = _T
				b.Text = F(bN)
				b.TextSize = 10
				b.TextColor3 = (i == bK) and Q.Accent or Q.TextMuted
				_tin(bL, b)
				b.MouseButton1Click:Connect(function()
					bK = i
					for bO, bP in _ip(bL) do
						H(bP, { TextColor3 = (bO == bK) and Q.Accent or Q.TextMuted }, 0.12)
					end
					ao(bM, i)
					if bH then
						bH(bN, i)
					end
				end)
			end
			Z(function()
				for bN, bO in _ip(bL) do
					bO.TextColor3 = (bN == bK) and Q.Accent or Q.TextMuted
				end
			end)
			aa("toggle", function(ts)
				bJ.Size = _un(1, 0, 0, _mf(18 * ts + 0.5))
				local sz = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				for _, bN in _ip(bL) do
					bN.TextSize = sz
				end
			end)
			return bJ
		end
		function UI.addSlider(bE, bF, bG, bH, bI, bJ, bK, bL, bM)
			bM = bM or {}
			local bN = bM.step or (bJ and 0.01 or 1)
			local bO = bM.snapStep
			local bP = bM.relToVal
			local bQ = bM.valToRel
			local function bR(bT)
				if bJ then
					return _sf("%.2f", bT)
				end
				return _ts(_mf(bT + 0.5))
			end
			local function bT(bU, bV)
				local bW = _mc(bU, bG, bH)
				if bV and bO and bO > 0 then
					bW = _mc(_mf(bW / bO + 0.5) * bO, bG, bH)
				end
				if bJ then
					bW = _mf(bW * 1000 + 0.5) / 1000
				else
					bW = _mf(bW + 0.5)
				end
				return _mc(bW, bG, bH)
			end
			local function bU(bV)
				bV = _mc(bV, 0, 1)
				if bP then
					return bP(bV)
				end
				return bG + (bV * (bH - bG))
			end
			local function bV(bW)
				if bQ then
					return _mc(bQ(bW), 0, 1)
				end
				local bX = bH - bG
				if bX == 0 then
					return 0
				end
				return _mc((bW - bG) / bX, 0, 1)
			end
			local s = _iw("Frame", bE)
			s.Size = _un(1, 0, 0, 24)
			s.Position = _un(0, 0, 0, 0)
			s.BackgroundTransparency = 1
			local bW = _iw("TextLabel", s)
			bW.Size = _un(0.60, 0, 0, 12)
			bW.BackgroundTransparency = 1
			bW.Font = Enum.Font.GothamMedium
			bW.RichText = _T
			bW.Text = F(bF)
			bW.TextTruncate = Enum.TextTruncate.AtEnd
			bW.TextColor3 = Q.TextDim
			bW.TextSize = 9
			bW.TextXAlignment = Enum.TextXAlignment.Left
			Y(bW, "TextColor3", "TextDim")
			local bX = _iw("Frame", s)
			bX.Size = _un(0.40, 0, 0, 12)
			bX.Position = _un(0.60, 0, 0, 0)
			bX.BackgroundTransparency = 1
			local bY = _iw("UIListLayout", bX)
			bY.FillDirection = Enum.FillDirection.Horizontal
			bY.HorizontalAlignment = Enum.HorizontalAlignment.Right
			bY.VerticalAlignment = Enum.VerticalAlignment.Center
			bY.SortOrder = Enum.SortOrder.LayoutOrder
			bY.Padding = UDim.new(0, 2)
			local bZ = _iw("TextButton", bX)
			bZ.LayoutOrder = 1
			bZ.Size = _un(0, 11, 1, 0)
			bZ.BackgroundTransparency = 1
			bZ.AutoButtonColor = _F
			bZ.Font = Enum.Font.GothamBold
			bZ.Text = "-"
			bZ.TextColor3 = Q.TextMuted
			bZ.TextSize = 10
			Y(bZ, "TextColor3", "TextMuted")
			local b0 = _iw("TextButton", bX)
			b0.LayoutOrder = 2
			b0.Size = _un(0, 0, 1, 0)
			b0.AutomaticSize = Enum.AutomaticSize.X
			b0.BackgroundTransparency = 1
			b0.AutoButtonColor = _F
			b0.Font = Enum.Font.GothamMedium
			b0.RichText = _T
			b0.Text = F(bR(bI))
			b0.TextColor3 = Q.TextActive
			b0.TextSize = 9
			b0.TextXAlignment = Enum.TextXAlignment.Right
			Y(b0, "TextColor3", "TextActive")
			local b1 = _iw("TextBox", bX)
			b1.LayoutOrder = 3
			b1.Visible = _F
			b1.Size = _un(0, 34, 1, 0)
			b1.BackgroundColor3 = Q.ButtonBg
			b1.BorderSizePixel = 0
			b1.ClearTextOnFocus = _F
			b1.Font = Enum.Font.GothamMedium
			b1.Text = bR(bI)
			b1.TextColor3 = Q.TextActive
			b1.TextSize = 9
			b1.TextXAlignment = Enum.TextXAlignment.Right
			local b2 = _iw("UICorner", b1)
			b2.CornerRadius = UDim.new(0, 2)
			Y(b1, "BackgroundColor3", "ButtonBg")
			Y(b1, "TextColor3", "TextActive")
			local b3 = _iw("TextButton", bX)
			b3.LayoutOrder = 4
			b3.Size = _un(0, 11, 1, 0)
			b3.BackgroundTransparency = 1
			b3.AutoButtonColor = _F
			b3.Font = Enum.Font.GothamBold
			b3.Text = "+"
			b3.TextColor3 = Q.TextMuted
			b3.TextSize = 10
			Y(b3, "TextColor3", "TextMuted")
			local b4 = _iw("Frame", s)
			b4.Size = _un(1, 0, 0, 2)
			b4.Position = _un(0, 0, 0, 16)
			b4.BackgroundColor3 = Q.TrackBg
			b4.BorderSizePixel = 0
			Y(b4, "BackgroundColor3", "TrackBg")
			local b5 = bV(bI)
			local b6 = _iw("Frame", b4)
			b6.Size = _un(b5, 0, 1, 0)
			b6.BackgroundColor3 = Q.TrackFill
			b6.BorderSizePixel = 0
			Y(b6, "BackgroundColor3", "TrackFill")
			local b7 = _iw("Frame", b4)
			b7.Size = _un(0, 5, 0, 5)
			b7.AnchorPoint = _v2(0.5, 0.5)
			b7.Position = _un(b5, 0, 0.5, 0)
			b7.BackgroundColor3 = Q.ThumbWhite
			b7.BorderSizePixel = 0
			local b8 = _iw("UICorner", b7)
			b8.CornerRadius = UDim.new(1, 0)
			Y(b7, "BackgroundColor3", "ThumbWhite")
			local b9 = _iw("TextButton", b4)
			b9.Name = "DragHitZone"
			b9.AnchorPoint = _v2(0.5, 0.5)
			b9.Position = _un(0.5, 0, 0.5, 0)
			b9.Size = _un(1, 0, 0, 14)
			b9.BackgroundTransparency = 1
			b9.Text = ""
			b9.AutoButtonColor = _F
			b9.ZIndex = b4.ZIndex + 1
			local b_ = (bE and bE.Parent and bE.Parent.Name:match("^Mod_(.+)"))
			local ca = bL or (b_ and (b_ .. "_" .. bF)) or bF
			local cb = bT(bI, _F)
			local cd = bV(cb)
			local ce = _F
			local cg = nil
			local ci = nil
			local cj = nil
			local function ck(cl, cm, co)
				cb = cl
				cd = _mc(cm or bV(cl), 0, 1)
				if co then
					H(b6, { Size = _un(cd, 0, 1, 0) }, 0.07)
					H(b7, { Position = _un(cd, 0, 0.5, 0) }, 0.07)
				else
					b6.Size = _un(cd, 0, 1, 0)
					b7.Position = _un(cd, 0, 0.5, 0)
				end
				b0.Text = F(bR(cb))
				ao(ca, cb)
				ao(bF, cb)
				if bK then
					bK(cb)
				end
			end
			local function cl(cm, co)
				local tX = cg or b4.AbsolutePosition.X
				local tW = ci or _mx(1, b4.AbsoluteSize.X)
				local cp = o:IsKeyDown(Enum.KeyCode.LeftShift) or o:IsKeyDown(Enum.KeyCode.RightShift)
				local cq
				if (not co) and cp and cj ~= nil then
					cq = _mc(cd + (((cm.Position.X - cj) / tW) * 0.2), 0, 1)
				else
					cq = _mc((cm.Position.X - tX) / tW, 0, 1)
				end
				cj = cm.Position.X
				local cr = bT(bU(cq), _T)
				local cu = bO and bV(cr) or cq
				ck(cr, cu, _T)
			end
			am(ca, bI, function(v)
				local cm = _tn(v)
				if cm == nil then
					cm = bI
				end
				cb = bT(cm, _F)
				cd = bV(cb)
				b6.Size = _un(cd, 0, 1, 0)
				b7.Position = _un(cd, 0, 0.5, 0)
				b0.Text = F(bR(cb))
				if bF ~= ca then
					e.Settings[bF] = cb
				end
				if bK then
					bK(cb)
				end
			end)
			if bF ~= ca and e.Settings[bF] == nil then
				e.Settings[bF] = cb
			end
			local function cm(co)
				local cp = cb + co
				local cq = _mf(cp / bN + 0.5) * bN
				local cr = bT(cq, _F)
				ck(cr, bV(cr), _T)
			end
			bZ.MouseEnter:Connect(function()
				bZ.TextColor3 = Q.TextActive
			end)
			bZ.MouseLeave:Connect(function()
				bZ.TextColor3 = Q.TextMuted
			end)
			b3.MouseEnter:Connect(function()
				b3.TextColor3 = Q.TextActive
			end)
			b3.MouseLeave:Connect(function()
				b3.TextColor3 = Q.TextMuted
			end)
			bZ.MouseButton1Click:Connect(function()
				cm(-bN)
			end)
			b3.MouseButton1Click:Connect(function()
				cm(bN)
			end)
			b0.MouseButton1Click:Connect(function()
				b1.Text = bR(cb)
				b0.Visible = _F
				b1.Visible = _T
				b1:CaptureFocus()
			end)
			b1.FocusLost:Connect(function(co)
				local cp = b1.Text
				b1.Visible = _F
				b0.Visible = _T
				local cq = _tn(cp)
				if cq ~= nil then
					local cr = bT(cq, _F)
					ck(cr, bV(cr), _T)
				end
			end)
			b9.InputBegan:Connect(function(co)
				if
					co.UserInputType == Enum.UserInputType.MouseButton1
					or co.UserInputType == Enum.UserInputType.Touch
				then
					ce = _T
					cg = b4.AbsolutePosition.X
					ci = _mx(1, b4.AbsoluteSize.X)
					cj = co.Position.X
					cl(co, _T)
				end
			end)
			o.InputEnded:Connect(function(co)
				if
					co.UserInputType == Enum.UserInputType.MouseButton1
					or co.UserInputType == Enum.UserInputType.Touch
				then
					ce = _F
					cg = nil
					ci = nil
					cj = nil
				end
			end)
			o.InputChanged:Connect(function(co)
				if
					ce
					and (
						co.UserInputType == Enum.UserInputType.MouseMovement
						or co.UserInputType == Enum.UserInputType.Touch
					)
				then
					cl(co, _F)
				end
			end)
			aa("toggle", function(ts)
				local co = _mf(24 * (0.8 + 0.2 * ts) + 0.5)
				local cp = _mf(12 * (0.85 + 0.15 * ts) + 0.5)
				local cq = _mc(_mf(9 * (0.8 + 0.2 * ts) + 0.5), 9, 13)
				local cr = _mc(_mf(11 * (0.85 + 0.15 * ts) + 0.5), 10, 18)
				s.Size = _un(1, 0, 0, co)
				bW.Size = _un(0.60, 0, 0, cp)
				bX.Size = _un(0.40, 0, 0, cp)
				bX.Position = _un(0.60, 0, 0, 0)
				bW.TextSize = cq
				b0.TextSize = cq
				b1.TextSize = cq
				b1.Size = _un(0, _mc(_mf(34 * (0.85 + 0.15 * ts) + 0.5), 30, 52), 1, 0)
				bZ.Size = _un(0, cr, 1, 0)
				b3.Size = _un(0, cr, 1, 0)
				bZ.TextSize = _mc(cq + 1, 10, 14)
				b3.TextSize = _mc(cq + 1, 10, 14)
				b4.Position = _un(0, 0, 0, _mf(co * 0.67 + 0.5))
				b9.Size = _un(1, 0, 0, _mf(14 * ts + 0.5))
			end)
			return s
		end
		function UI.addColorOption(bE, bF, bG, bH, bI)
			local bJ = _iw("Frame", bE)
			bJ.Size = _un(1, 0, 0, 16)
			bJ.BackgroundTransparency = 1
			local bK = _iw("TextLabel", bJ)
			bK.Size = _un(1, -20, 1, 0)
			bK.Position = _un(0, 0, 0, 0)
			bK.BackgroundTransparency = 1
			bK.Font = Enum.Font.GothamMedium
			bK.RichText = _T
			bK.Text = F(bF)
			bK.TextColor3 = Q.TextDim
			bK.TextSize = 10
			bK.TextXAlignment = Enum.TextXAlignment.Left
			Y(bK, "TextColor3", "TextDim")
			local bL = bG or _cr(255, 255, 255)
			local bM = _iw("TextButton", bJ)
			bM.Size = _un(0, 10, 0, 10)
			bM.Position = _un(1, -12, 0.5, -5)
			bM.BackgroundColor3 = bL
			bM.BorderSizePixel = 0
			bM.Text = ""
			local bN = _iw("UICorner", bM)
			bN.CornerRadius = UDim.new(0, 2)
			local bO = _iw("UIStroke", bM)
			bO.Color = Q.Border
			bO.Thickness = 1
			Y(bO, "Color", "Border")
			local bP = (bE and bE.Parent and bE.Parent.Name:match("^Mod_(.+)"))
			local bQ = bI or (bP and (bP .. "_" .. bF .. "_Color")) or (bF .. "_Color")
			am(bQ, { bL.R, bL.G, bL.B }, function(v)
				if type(v) == "table" and #v >= 3 then
					bL = _cn(v[1], v[2], v[3])
					bM.BackgroundColor3 = bL
					if bH then
						_pc(bH, bL, _F)
					end
				end
			end)
			bM.MouseButton1Click:Connect(function()
				bD(bM, bM.BackgroundColor3, function(bR)
					bL = bR
					bM.BackgroundColor3 = bR
					ao(bQ, { bR.R, bR.G, bR.B })
					if bH then
						bH(bR, _T)
					end
				end)
			end)
			aa("toggle", function(ts)
				local bR = _mf(18 * ts + 0.5)
				local sw = _mc(_mf(11 * ts + 0.5), 10, 22)
				bJ.Size = _un(1, 0, 0, bR)
				bK.Size = _un(1, -(sw + 10), 1, 0)
				bK.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				bM.Size = _un(0, sw, 0, sw)
				bM.Position = _un(1, -(sw + 2), 0.5, -_mf(sw * 0.5))
			end)
			return bJ
		end
		function UI.addButton(bE, bF, bG)
			local bH = _iw("TextButton", bE)
			bH.Size = _un(1, 0, 0, 22)
			bH.BackgroundColor3 = Q.ButtonBg
			bH.BorderSizePixel = 0
			bH.AutoButtonColor = _F
			bH.Font = Enum.Font.GothamMedium
			bH.RichText = _F
			bH.Text = _ts(bF)
			bH.TextColor3 = Q.ButtonText
			bH.TextSize = 10
			local bC = _iw("UICorner", bH)
			bC.CornerRadius = UDim.new(0, 2)
			local bS = _iw("UIStroke", bH)
			bS.Color = Q.Border
			bS.Thickness = 1
			local bI = _F
			bH.MouseEnter:Connect(function()
				bI = _T
				H(bH, { BackgroundColor3 = Q.HoverBg, TextColor3 = Q.TextActive }, 0.1)
				H(bS, { Color = Q.BorderActive }, 0.1)
			end)
			bH.MouseLeave:Connect(function()
				bI = _F
				H(bH, { BackgroundColor3 = Q.ButtonBg, TextColor3 = Q.ButtonText }, 0.1)
				H(bS, { Color = Q.Border }, 0.1)
			end)
			bH.MouseButton1Click:Connect(function()
				H(bH, { BackgroundColor3 = Q.BorderActive, TextColor3 = Q.TextActive }, 0.08)
				H(bS, { Color = Q.BorderActive }, 0.08)
				_tkd(0.1, function()
					if not bH or not bH.Parent then
						return
					end
					local bJ = bI and Q.HoverBg or Q.ButtonBg
					local bK = bI and Q.TextActive or Q.ButtonText
					local bL = bI and Q.BorderActive or Q.Border
					H(bH, { BackgroundColor3 = bJ, TextColor3 = bK }, 0.14)
					H(bS, { Color = bL }, 0.14)
				end)
				if bG then
					bG()
				end
			end)
			Z(function()
				bH.BackgroundColor3 = bI and Q.HoverBg or Q.ButtonBg
				bH.TextColor3 = bI and Q.TextActive or Q.ButtonText
				bS.Color = bI and Q.BorderActive or Q.Border
			end)
			aa("button", function(bs)
				bH.Size = _un(1, 0, 0, _mf(22 * bs + 0.5))
				bH.TextSize = _mc(_mf(10 * (0.78 + 0.22 * bs) + 0.5), 9, 15)
			end)
			return bH
		end
		function UI.addDropdown(bE, bF, bG, bH, bI, bJ)
			local bK = _iw("Frame", bE)
			bK.Name = "Dropdown_" .. bF
			bK.Size = _un(1, -16, 0, 22)
			bK.Position = _un(0, 16, 0, 0)
			bK.BackgroundColor3 = Q.InputBg
			bK.BorderSizePixel = 0
			bK.ClipsDescendants = _T
			local fC = _iw("UICorner", bK)
			fC.CornerRadius = UDim.new(0, 3)
			local fS = _iw("UIStroke", bK)
			fS.Color = Q.Border
			fS.Thickness = 1
			Y(bK, "BackgroundColor3", "InputBg")
			Y(fS, "Color", "Border")
			local bL = _iw("TextButton", bK)
			bL.Size = _un(1, 0, 0, 22)
			bL.BackgroundTransparency = 1
			bL.Text = ""
			local bM = _iw("TextLabel", bL)
			bM.Size = _un(0.35, 0, 1, 0)
			bM.Position = _un(0, 6, 0, 0)
			bM.BackgroundTransparency = 1
			bM.Font = Enum.Font.GothamMedium
			bM.RichText = _T
			bM.Text = F(bF)
			bM.TextColor3 = Q.TextMuted
			bM.TextSize = 9
			bM.TextXAlignment = Enum.TextXAlignment.Left
			Y(bM, "TextColor3", "TextMuted")
			local bN = _iw("TextLabel", bL)
			bN.Size = _un(0.60, -20, 1, 0)
			bN.Position = _un(0.37, 0, 0, 0)
			bN.BackgroundTransparency = 1
			bN.Font = Enum.Font.GothamMedium
			bN.RichText = _T
			bN.Text = F(_ts(bH or "All"))
			bN.TextColor3 = Q.TextActive
			bN.TextSize = 9
			bN.TextXAlignment = Enum.TextXAlignment.Right
			Y(bN, "TextColor3", "TextActive")
			local bO = _iw("ImageLabel", bL)
			bO.Size = _un(0, 8, 0, 8)
			bO.Position = _un(1, -14, 0.5, -4)
			bO.BackgroundTransparency = 1
			bO.Image = "rbxassetid://7733717755"
			bO.ImageColor3 = Q.TextMuted
			bO.ScaleType = Enum.ScaleType.Fit
			local bP = _iw("ScrollingFrame", bK)
			bP.Size = _un(1, -4, 0, 100)
			bP.Position = _un(0, 2, 0, 24)
			bP.BackgroundTransparency = 1
			bP.BorderSizePixel = 0
			bP.ScrollBarThickness = 2
			bP.ScrollBarImageColor3 = Q.BorderActive
			bP.CanvasSize = _un(0, 0, 0, 0)
			Y(bP, "ScrollBarImageColor3", "BorderActive")
			local bQ = _iw("UIListLayout", bP)
			bQ.Padding = UDim.new(0, 2)
			bQ.SortOrder = Enum.SortOrder.LayoutOrder
			local bR = _F
			local bT = _ts(bH or "All")
			local bU = (bE and bE.Parent and bE.Parent.Name:match("^Mod_(.+)"))
			local bV = bJ or (bU and (bU .. "_" .. bF)) or bF
			local function bW()
				local bs = T.Button or 1
				local bX = _mf(22 * bs + 0.5)
				local bY = _mf(18 * bs + 0.5)
				local bZ = _mc(_mf(9 * (0.8 + 0.2 * bs) + 0.5), 9, 14)
				return bs, bX, bY, bZ
			end
			local function bX()
				for _, bY in _ip(bP:GetChildren()) do
					if bY:IsA("TextButton") then
						bY:Destroy()
					end
				end
				local _, bY, bZ, b0 = bW()
				local b1 = (type(bG) == "function") and bG() or (type(bG) == "table" and bG or {})
				for _, b2 in _ip(b1) do
					local b3 = _ts(b2)
					local b4 = _iw("TextButton", bP)
					b4.Size = _un(1, -4, 0, bZ)
					b4.BackgroundColor3 = (b3 == bT) and Q.BorderActive or Q.ModuleBg
					b4.BackgroundTransparency = (b3 == bT) and 0.5 or 0.8
					b4.BorderSizePixel = 0
					b4.Font = Enum.Font.GothamMedium
					b4.RichText = _T
					b4.Text = "  " .. b3
					b4.TextColor3 = (b3 == bT) and Q.TextActive or Q.TextMuted
					b4.TextSize = b0
					b4.TextXAlignment = Enum.TextXAlignment.Left
					local b5 = _iw("UICorner", b4)
					b5.CornerRadius = UDim.new(0, 2)
					b4.MouseEnter:Connect(function()
						if b3 ~= bT then
							H(b4, { BackgroundTransparency = 0.4, TextColor3 = Q.TextActive }, 0.1)
						end
					end)
					b4.MouseLeave:Connect(function()
						if b3 ~= bT then
							H(b4, { BackgroundTransparency = 0.8, TextColor3 = Q.TextMuted }, 0.1)
						end
					end)
					b4.MouseButton1Click:Connect(function()
						bT = b3
						bN.Text = F(b3)
						bR = _F
						local _, b6 = bW()
						H(bO, { Rotation = 0, ImageColor3 = Q.TextMuted }, 0.12)
						H(bK, { Size = _un(1, -16, 0, b6) }, 0.15)
						ao(bV, b3)
						if bI then
							bI(b3, _T)
						end
					end)
				end
				bP.CanvasSize = _un(0, 0, 0, bQ.AbsoluteContentSize.Y + 4)
				return bY
			end
			bL.MouseButton1Click:Connect(function()
				bR = not bR
				local bs, bY = bW()
				if bR then
					bX()
					local bZ = _mc(bQ.AbsoluteContentSize.Y + 8, 20, _mf(110 * bs + 0.5))
					bP.Size = _un(1, -4, 0, bZ)
					H(bO, { Rotation = 180, ImageColor3 = Q.TextActive }, 0.12)
					H(bK, { Size = _un(1, -16, 0, bY + 4 + bZ) }, 0.15)
				else
					H(bO, { Rotation = 0, ImageColor3 = Q.TextMuted }, 0.12)
					H(bK, { Size = _un(1, -16, 0, bY) }, 0.15)
				end
			end)
			Z(function()
				bO.ImageColor3 = bR and Q.TextActive or Q.TextMuted
				if bR then
					bX()
				end
			end)
			aa("button", function(bs)
				local _, bY, _, bZ = bW()
				bL.Size = _un(1, 0, 0, bY)
				bM.TextSize = bZ
				bN.TextSize = bZ
				bP.Position = _un(0, 2, 0, bY + 2)
				if bR then
					bX()
					local b0 = _mc(bQ.AbsoluteContentSize.Y + 8, 20, _mf(110 * bs + 0.5))
					bP.Size = _un(1, -4, 0, b0)
					bK.Size = _un(1, -16, 0, bY + 4 + b0)
				else
					bK.Size = _un(1, -16, 0, bY)
				end
			end)
			am(bV, bT, function(v)
				bT = _ts(v)
				bN.Text = F(bT)
				if bI then
					bI(bT, _F)
				end
			end)
			return bK
		end
		function UI.addInput(bE, bF, bG, bH, bI)
			local bJ = _iw("Frame", bE)
			bJ.Size = _un(1, -16, 0, 22)
			bJ.Position = _un(0, 16, 0, 0)
			bJ.BackgroundColor3 = Q.InputBg
			bJ.BorderSizePixel = 0
			local fC = _iw("UICorner", bJ)
			fC.CornerRadius = UDim.new(0, 3)
			local fS = _iw("UIStroke", bJ)
			fS.Color = Q.Border
			fS.Thickness = 1
			Y(bJ, "BackgroundColor3", "InputBg")
			Y(fS, "Color", "Border")
			local bK = _iw("TextBox", bJ)
			bK.Size = _un(1, -12, 1, 0)
			bK.Position = _un(0, 6, 0, 0)
			bK.BackgroundTransparency = 1
			bK.Font = Enum.Font.GothamMedium
			bK.RichText = _F
			bK.Text = bG or ""
			bK.PlaceholderText = bF or "Custom Name..."
			bK.PlaceholderColor3 = Q.TextDim
			bK.TextColor3 = Q.TextActive
			bK.TextSize = 9
			bK.TextXAlignment = Enum.TextXAlignment.Left
			bK.ClearTextOnFocus = _F
			Y(bK, "PlaceholderColor3", "TextDim")
			Y(bK, "TextColor3", "TextActive")
			aa("button", function(bs)
				bJ.Size = _un(1, -16, 0, _mf(22 * bs + 0.5))
				bK.TextSize = _mc(_mf(9 * (0.8 + 0.2 * bs) + 0.5), 9, 14)
			end)
			local bL = (bE and bE.Parent and bE.Parent.Name:match("^Mod_(.+)"))
			local bM = bI or (bL and (bL .. "_" .. (bF or "CustomName"))) or bF
			if bM then
				am(bM, bG or "", function(v)
					bK.Text = _ts(v)
					if bH then
						_pc(bH, bK.Text, _F)
					end
				end)
			end
			bK.FocusLost:Connect(function(bN)
				if bM then
					ao(bM, bK.Text)
				end
				if bH then
					bH(bK.Text, bN)
				end
			end)
			return bJ, bK
		end
		function UI.addCustomNameInput(bE, bF, bG, bH, bI)
			return UI.addInput(bE, bF, bG, bH, bI)
		end
		local bE = { { Id = "Dashboard" }, { Id = "Visuals" }, { Id = "Combat" }, { Id = "Misc" }, {
			Id = "Lobby Statistics",
		}, {
			Id = "Configs",
		} }
		for bF, bG in _ip(bE) do
			by(bG.Id, nil, bF)
		end
		bx("Dashboard")
		local bF = CTX.HypnosisV2(e, am)
		UI = bF.UI
		local bG = e.TabPages["Dashboard"]:FindFirstChild("Scroll")
		if bG then
			local _colL, _colR = UI.createTwoColumnLayout(bG)
			local _cardAcc = UI.createCard(_colL, "Account & Session", 1)
			local _pls = game:GetService("Players")
			local _lp = _pls and _pls.LocalPlayer
			local _uName = (_lp and _lp.DisplayName and _lp.DisplayName ~= "" and (_lp.DisplayName .. " (@" .. _lp.Name .. ")"))
				or (_lp and _lp.Name)
				or "Player"
			local _tier = (CTX.Premium and CTX.Premium.GetTierLabel and CTX.Premium:GetTierLabel())
				or (e.IsPremium and "PREMIUM" or "FREE")
			local _exec = (e.Executor and e.Executor ~= "" and e.Executor) or "Standard"
			local _lbUser = UI.addLabel(_cardAcc, "Player: " .. _uName)
			local _lbTier = UI.addLabel(_cardAcc, "Tier: " .. _tier)
			UI.addLabel(_cardAcc, "Game: ChessBlox")
			local _lbExec = UI.addLabel(_cardAcc, "Executor: " .. _exec)
			UI.addLabel(_cardAcc, "PlaceId: " .. _ts(game and game.PlaceId or 0))
			UI.addLabel(_cardAcc, "Menu Toggle: RightShift / RightControl")
			local _cardAct = UI.createCard(_colR, "Quick Actions", 1)
			UI.addButton(_cardAct, "Copy archive link (github.com/everylunchroo/katalyst-archive)", function()
				local _url = "https://github.com/everylunchroo/katalyst-archive"
				_pc(function()
					if setclipboard then
						setclipboard(_url)
					elseif toclipboard then
						toclipboard(_url)
					end
				end)
				ad("Community", "Archive link (github.com/everylunchroo/katalyst-archive) copied!", "success")
			end)
			UI.addButton(_cardAct, "Rejoin Server", function()
				_pc(function()
					local _tsvc = game:GetService("TeleportService")
					if _tsvc and _pls and _pls.LocalPlayer then
						_tsvc:TeleportToPlaceInstance(game.PlaceId, game.JobId, _pls.LocalPlayer)
					end
				end)
			end)
			UI.addButton(_cardAct, "Unload Script & UI", function()
				_pc(e.Unload)
				_pc(function()
					CTX.KatalystUI():Unload()
				end)
			end)
			if e.OnUIUpdate then
				e.OnUIUpdate(function()
					local _nt = (CTX.Premium and CTX.Premium.GetTierLabel and CTX.Premium:GetTierLabel())
						or (e.IsPremium and "PREMIUM" or "FREE")
					_lbUser:Set("Player: " .. _uName)
					_lbTier:Set("Tier: " .. _nt)
					_lbExec:Set("Executor: " .. ((e.Executor and e.Executor ~= "" and e.Executor) or _exec))
				end)
			end
		end
		local bH = e.TabPages["Visuals"]:FindFirstChild("Scroll")
		if bH then
			local bI, bJ = UI.createTwoColumnLayout(bH)
			local function bK()
				if e.RefreshChessVisuals then
					_pc(e.RefreshChessVisuals)
				end
			end
			local bL = UI.createCard(bI, "Board Visuals", 1)
			local bM = UI.createFunctionModule(bL, "Best Move Visualizer", "None", bK, nil, nil, _T)
			am("Best Move Visualizer_Enabled", _T)
			UI.addInlineChoices(
				bM,
				{ "Highlight + Line", "Outline Only", "Clean Arrow", "Dots" },
				1,
				bK,
				"Best Move Visualizer_Style"
			)
			UI.addTextToggle(bM, "Show From/To Squares", _T, bK, "Best Move Visualizer_Show From/To Squares")
			UI.addTextToggle(bM, "Show Alt Moves (Top 3)", _F, bK, "Best Move Visualizer_Show Alt Moves (Top 3)")
			UI.addTextToggle(bM, "Show Move Label", _F, bK, "Best Move Visualizer_Show Move Label")
			UI.addColorOption(
				bM,
				"Best Move Color",
				_cr(235, 235, 240),
				bK,
				"Best Move Visualizer_Best Move Color_Color"
			)
			UI.addColorOption(bM, "Alt Move Color", _cr(145, 145, 160), bK, "Best Move Visualizer_Alt Move Color_Color")
			UI.addSlider(bM, "Line / Arrow Width", 1, 10, 3, _F, bK, "Best Move Visualizer_Line / Arrow Width")
			UI.addSlider(bM, "Transparency (%)", 0, 90, 25, _F, bK, "Best Move Visualizer_Transparency (%)")
			local bN = UI.createFunctionModule(bL, "Threat & Hanging ESP", "None", bK)
			am("Threat & Hanging ESP_Enabled", _F)
			UI.addTextToggle(bN, "Highlight Hanging Enemy", _T, bK, "Threat & Hanging ESP_Highlight Hanging Enemy")
			UI.addTextToggle(bN, "Highlight My Threatened", _T, bK, "Threat & Hanging ESP_Highlight My Threatened")
			UI.addColorOption(bN, "Hanging Color", _cr(220, 220, 230), bK, "Threat & Hanging ESP_Hanging Color_Color")
			UI.addColorOption(bN, "Threat Color", _cr(235, 95, 95), bK, "Threat & Hanging ESP_Threat Color_Color")
			UI.addSlider(bN, "Transparency (%)", 0, 90, 45, _F, bK, "Threat & Hanging ESP_Transparency (%)")
			local bO = UI.createFunctionModule(bL, "Table Status ESP", "None")
			am("Table Status ESP_Enabled", _F)
			UI.addTextToggle(bO, "Show Empty Tables", _F, nil, "Table Status ESP_Show Empty Tables")
			UI.addTextToggle(bO, "Show Match Status", _T, nil, "Table Status ESP_Show Match Status")
			UI.addSlider(bO, "Text Size", 9, 14, 10, _F, nil, "Table Status ESP_Text Size")
			UI.addSlider(bO, "Max Distance", 30, 300, 100, _F, nil, "Table Status ESP_Max Distance")
			local bP = UI.createCard(bJ, "Analysis HUD", 1)
			local bQ = UI.createFunctionModule(bP, "Eval Bar & Analysis HUD", "None", bK, nil, nil, _T)
			am("Eval Bar & Analysis HUD_Enabled", _T)
			UI.addTextToggle(bQ, "Show Eval Bar", _T, bK, "Eval Bar & Analysis HUD_Show Eval Bar")
			UI.addTextToggle(bQ, "Show Top 3 Lines", _F, bK, "Eval Bar & Analysis HUD_Show Top 3 Lines")
			UI.addTextToggle(bQ, "Show Depth & Nodes", _T, bK, "Eval Bar & Analysis HUD_Show Depth & Nodes")
			UI.addTextToggle(bQ, "Compact Mode", _F, bK, "Eval Bar & Analysis HUD_Compact Mode")
			UI.addSlider(bQ, "HUD Transparency (%)", 0, 80, 0, _F, bK, "Eval Bar & Analysis HUD_HUD Transparency (%)")
			UI.addTextToggle(bQ, "Lock HUD Position", _F, bK, "Eval Bar & Analysis HUD_Lock HUD Position")
			local bR = UI.createCard(bJ, "Environment", 2)
			local bT = UI.createFunctionModule(bR, "Environment Overrides", "None")
			am("Environment Overrides_Enabled", _F)
			UI.addTextToggle(bT, "Full Bright", _F, nil, "Environment Overrides_Full Bright")
			UI.addTextToggle(bT, "No Fog", _F, nil, "Environment Overrides_No Fog")
			UI.addSlider(bT, "Field of View", 40, 120, 70, _F, nil, "Environment Overrides_Field of View")
			UI.addSlider(bT, "Max Zoom Distance", 15, 250, 60, _F, nil, "Environment Overrides_Max Zoom Distance")
		end
		local bI = e.TabPages["Combat"]:FindFirstChild("Scroll")
		if bI then
			local bJ, bK = UI.createTwoColumnLayout(bI)
			local bL = UI.createCard(bJ, "Chess Engine", 1)
			local bM = UI.createFunctionModule(bL, "Chess Engine", "None", nil, nil, nil, _T)
			am("Chess Engine_Enabled", _T)
			UI.addSlider(bM, "Search Depth", 1, 6, 4, _F, nil, "Chess Engine_Search Depth")
			UI.addSlider(bM, "Max Think Time (s)", 0.2, 5.0, 1.5, _T, nil, "Chess Engine_Max Think Time (s)")
			UI.addTextToggle(bM, "Quiescence Search", _T, nil, "Chess Engine_Quiescence Search")
			UI.addTextToggle(bM, "Auto-Calculate on Turn", _T, nil, "Chess Engine_Auto-Calculate on Turn")
			UI.addButton(bM, "Recalculate Now", function()
				if e.ChessRecalculate then
					e.ChessRecalculate(_T)
				end
			end)
			local bN = UI.createCard(bJ, "Auto Play", 2)
			local bO = UI.createFunctionModule(bN, "Auto Play", "None", function(bP)
				if bP and e.ChessState and e.OnChessSearchComplete then
					local cs = e.ChessState
					local st = cs.myTableId and cs.tables[cs.myTableId]
					if st and st.status == "playing" and st.turn == cs.myColor then
						if cs.bestMove then
							_tks(e.OnChessSearchComplete, st)
						elseif e.ChessRecalculate then
							e.ChessRecalculate(_T)
						end
					end
				end
			end)
			am("Auto Play_Enabled", _F)
			UI.addSlider(bO, "Min Delay (s)", 0.0, 4.0, 0.4, _T, nil, "Auto Play_Min Delay (s)")
			UI.addSlider(bO, "Max Delay (s)", 0.0, 6.0, 1.4, _T, nil, "Auto Play_Max Delay (s)")
			UI.addSlider(bO, "Blunder Chance (%)", 0, 35, 0, _F, nil, "Auto Play_Blunder Chance (%)")
			UI.addInlineChoices(bO, { "Queen", "Rook", "Bishop", "Knight" }, 1, nil, "Auto Play_Promo")
			UI.addButton(bO, "Play Best Move Now", function()
				if e.ChessPlayBestMove then
					e.ChessPlayBestMove()
				end
			end)
			local bP = UI.createCard(bK, "Puzzle Solver", 1)
			local bQ = UI.createFunctionModule(bP, "Puzzle Auto-Solver", "None")
			am("Puzzle Auto-Solver_Enabled", _F)
			UI.addSlider(bQ, "Step Delay (s)", 0.2, 2.5, 0.6, _T, nil, "Puzzle Auto-Solver_Step Delay (s)")
			UI.addButton(bQ, "Solve Daily Puzzle Now", function()
				if e.SolveDailyPuzzle then
					_tks(e.SolveDailyPuzzle)
				end
			end)
			local bR = UI.createCard(bK, "Match Automation", 2)
			local bT = UI.createFunctionModule(bR, "Match Actions", "None", nil, nil, nil, _T)
			am("Match Actions_Enabled", _T)
			UI.addTextToggle(bT, "Auto Accept Rematch", _F, nil, "Match Actions_Auto Accept Rematch")
			UI.addTextToggle(bT, "Auto Vote Time Control", _F, nil, "Match Actions_Auto Vote Time Control")
			UI.addInlineChoices(bT, { "bullet1", "blitz3", "blitz5", "rapid10" }, 3, nil, "Match Actions_VoteTC")
			UI.addButton(bT, "Offer Draw", function()
				if e.ChessOfferDraw then
					e.ChessOfferDraw()
				end
			end)
			UI.addButton(bT, "Instant Resign", function()
				if e.ChessResign then
					e.ChessResign()
				end
			end)
		end
		local bJ = e.TabPages["Misc"]:FindFirstChild("Scroll")
		if bJ then
			local bK, bL = UI.createTwoColumnLayout(bJ)
			local bM = UI.createCard(bK, "FairPlay & Privacy", 1)
			local bN = UI.createFunctionModule(bM, "FairPlay Blur Blocker", "None", nil, nil, nil, _T)
			am("FairPlay Blur Blocker_Enabled", _T)
			UI.addTextToggle(
				bN,
				"Block Window Blur Telemetry",
				_T,
				nil,
				"FairPlay Blur Blocker_Block Window Blur Telemetry"
			)
			local bO = UI.createCard(bK, "Table & Lobby Utilities", 2)
			local bP = UI.createFunctionModule(bO, "Quick Match & Rewards", "None", nil, nil, nil, _T)
			am("Quick Match & Rewards_Enabled", _T)
			UI.addInlineChoices(
				bP,
				{ "Pebble", "Rookie Rex", "Knightly Nia", "Bishop Bo", "Castle Cass", "Grandmaster Gus" },
				6,
				nil,
				"Quick Match & Rewards_Bot"
			)
			UI.addButton(bP, "Join Free Table", function()
				if e.JoinFreeTable then
					e.JoinFreeTable()
				end
			end)
			UI.addButton(bP, "Start Bot Match (At Table)", function()
				if e.StartBotMatch then
					e.StartBotMatch()
				end
			end)
			UI.addButton(bP, "Claim Daily Reward", function()
				if e.ClaimDailyReward then
					e.ClaimDailyReward()
				end
			end)
			local bQ = UI.createFunctionModule(bO, "Auto Redeem Codes", "None", function(bR)
				if bR and e.RedeemAllKnownCodes then
					_tks(e.RedeemAllKnownCodes, _F)
				end
			end, nil, nil, _T)
			am("Auto Redeem Codes_Enabled", _T)
			UI.addButton(bQ, "Redeem All Known Codes", function()
				if e.RedeemAllKnownCodes then
					_tks(e.RedeemAllKnownCodes, _F)
				end
			end)
			UI.addCustomNameInput(bQ, "Custom Code", "", nil, "Quick Match & Rewards_PromoCode")
			UI.addButton(bQ, "Redeem Custom Code", function()
				if e.RedeemChessCode then
					e.RedeemChessCode(e.Settings["Quick Match & Rewards_PromoCode"] or "")
				end
			end)
			UI.addButton(bP, "Teleport Back to Lobby", function()
				local bR = E and E.Character and E.Character:FindFirstChild("HumanoidRootPart")
				if bR then
					bR.CFrame = _cf(0, 6, 0)
				end
			end)
			local bR = UI.createCard(bL, "Menu Settings", 2)
			local bT = UI.createFunctionModule(bR, "Performance Mode & Max FPS Cap", "None")
			am("Performance Mode & Max FPS Cap_Enabled", _F)
			UI.addSlider(bT, "Max FPS Cap", 30, 240, 144, _F)
			UI.addTextToggle(bT, "Performance Mode (Low Graphics)", _F)
			UI.addTextToggle(bT, "Smooth Plastic Textures", _F)
			UI.addTextToggle(bT, "Disable Shadows & CastShadow", _F)
			UI.addTextToggle(bT, "Disable Particles & Emitters", _F)
			UI.addTextToggle(bT, "Low Water Detail", _F)
			do
				local bU = (e.Settings["Mobile Keybinds_Enabled"] == _T)
				local bV = UI.createFunctionModule(bR, "Mobile Keybinds", "None", function(bW)
					if e.RebuildMobileKeybinds then
						e.RebuildMobileKeybinds()
					end
				end, nil, nil, bU)
				am("Mobile Keybinds_Enabled", M)
				UI.addTextToggle(bV, "Auto-Show Bound Keys", _T, function()
					if e.RebuildMobileKeybinds then
						e.RebuildMobileKeybinds()
					end
				end, "Mobile Keybinds_AutoShow")
				UI.addTextToggle(bV, "Tap Bind Button to Pin", M, function()
					if e.RefreshAllBindButtons then
						e.RefreshAllBindButtons()
					end
				end, "Mobile Keybinds_TapToPin")
				UI.addTextToggle(bV, "Lock Button Positions", _F, nil, "Mobile Keybinds_LockPositions")
				UI.addSlider(bV, "Button Size", 34, 72, 46, _F, function()
					if e.RebuildMobileKeybinds then
						e.RebuildMobileKeybinds()
					end
				end, "Mobile Keybinds_ButtonSize")
				UI.addSlider(bV, "Button Transparency", 0, 80, 15, _F, function()
					if e.SyncMobileKeybindStates then
						e.SyncMobileKeybindStates()
					end
				end, "Mobile Keybinds_ButtonTransparency")
				UI.addButton(bV, "Reset Mobile Positions", function()
					if e.ResetMobileKeybindPositions then
						e.ResetMobileKeybindPositions()
					end
				end)
			end
			do
				local bU = _F
				local bV = nil
				local bW = nil
				local bX = nil
				local bY = nil
				local bZ = nil
				local b0 = nil
				local b1 = _F
				am("Notifications_CustomAnchor", _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end)
				local function b2()
					if not bV or not bV.Parent or b1 then
						return
					end
					local w, b3, b4, _, _, _, vp = e.ComputeNotifLayoutMetrics()
					local b5 = (b4.X.Scale * vp.X) + b4.X.Offset - (b3.X * w)
					local b6 = (b4.Y.Scale * vp.Y) + b4.Y.Offset - (b3.Y == 1 and 46 or 0)
					b5 = _mc(_mf(b5 + 0.5), 6, _mx(6, vp.X - w - 6))
					b6 = _mc(_mf(b6 + 0.5), 6, _mx(6, vp.Y - 46 - 6))
					bV.Size = _un(0, w, 0, 46)
					bV.Position = _un(0, b5, 0, b6)
				end
				if e.SetNotifDragPreviewSync then
					e.SetNotifDragPreviewSync(b2)
				end
				local function b3()
					if bV and bV.Parent then
						return bV
					end
					bV = _iw("Frame")
					bV.Name = "KatalystNotifDragBox"
					bV.AnchorPoint = _v2(0, 0)
					bV.Size = _un(0, 284, 0, 46)
					bV.BackgroundColor3 = Q.WindowBg:Lerp(Q.ModuleBg, 0.55)
					bV.BackgroundTransparency = 0.08
					bV.BorderSizePixel = 0
					bV.Active = _T
					bV.Visible = _F
					bV.ZIndex = 199
					bV.Parent = ab
					local b4 = _iw("UICorner", bV)
					b4.CornerRadius = UDim.new(0, 7)
					bW = _iw("UIStroke", bV)
					bW.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					bW.Color = Q.Border:Lerp(Q.Accent, 0.55)
					bW.Thickness = 1
					bX = _iw("Frame", bV)
					bX.AnchorPoint = _v2(0, 0.5)
					bX.Size = _un(0, 3, 1, -18)
					bX.Position = _un(0, 9, 0.5, 0)
					bX.BackgroundColor3 = Q.Accent
					bX.BorderSizePixel = 0
					bX.ZIndex = 200
					local b5 = _iw("UICorner", bX)
					b5.CornerRadius = UDim.new(1, 0)
					bY = _iw("TextLabel", bV)
					bY.Size = _un(1, -44, 0, 14)
					bY.Position = _un(0, 20, 0, 8)
					bY.BackgroundTransparency = 1
					bY.Font = Enum.Font.GothamBold
					bY.Text = "Notification Placement"
					bY.TextColor3 = Q.TextActive
					bY.TextSize = 11
					bY.TextXAlignment = Enum.TextXAlignment.Left
					bY.ZIndex = 200
					bZ = _iw("TextLabel", bV)
					bZ.Size = _un(1, -44, 0, 12)
					bZ.Position = _un(0, 20, 0, 25)
					bZ.BackgroundTransparency = 1
					bZ.Font = Enum.Font.GothamMedium
					bZ.Text = "Drag anywhere â€¢ Release to snap"
					bZ.TextColor3 = Q.TextDim
					bZ.TextSize = 9
					bZ.TextXAlignment = Enum.TextXAlignment.Left
					bZ.ZIndex = 200
					b0 = _iw("TextButton", bV)
					b0.AnchorPoint = _v2(1, 0)
					b0.Size = _un(0, 18, 0, 18)
					b0.Position = _un(1, -6, 0, 5)
					b0.BackgroundTransparency = 1
					b0.Font = Enum.Font.GothamMedium
					b0.Text = "Ã—"
					b0.TextColor3 = Q.TextMuted
					b0.TextSize = 13
					b0.ZIndex = 202
					Z(function()
						if not bV or not bV.Parent then
							return
						end
						bV.BackgroundColor3 = Q.WindowBg:Lerp(Q.ModuleBg, 0.55)
						if bW then
							bW.Color = Q.Border:Lerp(Q.Accent, 0.55)
						end
						if bX then
							bX.BackgroundColor3 = Q.Accent
						end
						if bY then
							bY.TextColor3 = Q.TextActive
						end
						if bZ then
							bZ.TextColor3 = Q.TextDim
						end
						if b0 then
							b0.TextColor3 = Q.TextMuted
						end
					end)
					b0.MouseButton1Click:Connect(function()
						ao("Notifications_DragPreview", _F)
						if e.Setters["Notifications_DragPreview"] then
							_pc(e.Setters["Notifications_DragPreview"], _F)
						elseif e.SetNotificationDragPreview then
							e.SetNotificationDragPreview(_F)
						end
					end)
					local b6 = nil
					local b7 = nil
					local b8, b9 = 0, 0
					local b_ = _F
					bV.InputBegan:Connect(function(ca)
						if
							ca.UserInputType ~= Enum.UserInputType.MouseButton1
							and ca.UserInputType ~= Enum.UserInputType.Touch
						then
							return
						end
						b1 = _T
						b6 = ca
						b7 = ca.Position
						b8 = bV.Position.X.Offset
						b9 = bV.Position.Y.Offset
						b_ = _F
					end)
					_tin(
						e.Connections,
						o.InputChanged:Connect(function(ca)
							if not b1 then
								return
							end
							if ca == b6 or ca.UserInputType == Enum.UserInputType.MouseMovement then
								local cb = workspace.CurrentCamera or J
								local vp = cb and cb.ViewportSize or K or _v2(1280, 720)
								local w = bV.Size.X.Offset
								local cd = ca.Position - b7
								if _ma(cd.X) > 2 or _ma(cd.Y) > 2 then
									b_ = _T
								end
								local ce = _mc(_mf(b8 + cd.X + 0.5), 6, _mx(6, vp.X - w - 6))
								local cg = _mc(_mf(b9 + cd.Y + 0.5), 6, _mx(6, vp.Y - 46 - 6))
								bV.Position = _un(0, ce, 0, cg)
							end
						end)
					)
					_tin(
						e.Connections,
						o.InputEnded:Connect(function(ca)
							if not b1 then
								return
							end
							if
								ca ~= b6
								and ca.UserInputType ~= Enum.UserInputType.MouseButton1
								and ca.UserInputType ~= Enum.UserInputType.Touch
							then
								return
							end
							b1 = _F
							b6 = nil
							if b_ and bV and bV.Parent then
								local cb = workspace.CurrentCamera or J
								local vp = cb and cb.ViewportSize or K or _v2(1280, 720)
								local w = bV.Size.X.Offset
								local cd = bV.Position.X.Offset
								local ce = bV.Position.Y.Offset
								local cg = cd + w * 0.5
								local ci = ce + 23
								local ax = (cg < vp.X * 0.35 and 0) or (cg > vp.X * 0.65 and 1) or 0.5
								local ay = (ci < vp.Y * 0.50 and 0) or 1
								local cj = (ax == 0 and cd) or (ax == 1 and (cd + w)) or cg
								local ck = (ay == 0 and ce) or (ce + 46)
								local xs = _mc(_mf((cj / _mx(vp.X, 1)) * 10000 + 0.5) / 10000, 0, 1)
								local ys = _mc(_mf((ck / _mx(vp.Y, 1)) * 10000 + 0.5) / 10000, 0, 1)
								ao("Notifications_CustomAnchor", { XScale = xs, YScale = ys, AlignX = ax, AlignY = ay })
								ao("Notifications_OffsetX", 0)
								ao("Notifications_OffsetY", 0)
								ao("Notifications_Placement", "Custom")
								if e.Setters["Notifications_OffsetX"] then
									_pc(e.Setters["Notifications_OffsetX"], 0)
								end
								if e.Setters["Notifications_OffsetY"] then
									_pc(e.Setters["Notifications_OffsetY"], 0)
								end
								if e.Setters["Notifications_Placement"] then
									_pc(e.Setters["Notifications_Placement"], "Custom")
								end
								if e.SyncNotificationSettings then
									e.SyncNotificationSettings()
								end
							end
						end)
					)
					return bV
				end
				function e.SetNotificationDragPreview(b4)
					if b4 == _T and not bU then
						e.Settings["Notifications_DragPreview"] = _F
						if bV and bV.Parent then
							bV.Visible = _F
						end
						return
					end
					if b4 == _T then
						local b5 = b3()
						b2()
						b5.Visible = _T
					else
						b1 = _F
						if bV and bV.Parent then
							bV.Visible = _F
						end
					end
				end
				function e.ResetNotificationSettings()
					local b4 = {
						["Notifications_Enabled"] = _T,
						["Notifications_OnlyWhenMenuOpen"] = _F,
						["Notifications_DragPreview"] = _F,
						["Notifications_Placement"] = "Bottom Right",
						["Notifications_CustomAnchor"] = _F,
						["Notifications_OffsetX"] = 0,
						["Notifications_OffsetY"] = 0,
						["Notifications_MaxVisible"] = 4,
						["Notifications_Duration"] = 3.2,
						["Notifications_Transparency"] = 5,
						["Notifications_ShowProgress"] = _T,
						["Notifications_KeybindAlerts"] = _T,
					}
					for k, v in _pr(b4) do
						ao(k, v)
						if e.Setters[k] then
							_pc(e.Setters[k], v)
						end
					end
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings(_T)
					end
					ad("Notifications", "Restored default notification settings.", "info")
				end
				local b4 = UI.createFunctionModule(bR, "Notifications", "None", function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings(_T)
					end
				end, nil, nil, _T)
				UI.addDropdown(
					b4,
					"Placement",
					{ "Bottom Right", "Bottom Left", "Bottom Center", "Top Right", "Top Left", "Top Center", "Custom" },
					"Bottom Right",
					function()
						if e.SyncNotificationSettings then
							e.SyncNotificationSettings()
						end
					end,
					"Notifications_Placement"
				)
				UI.addTextToggle(b4, "Drag Placement", _F, function(v)
					if e.SetNotificationDragPreview then
						e.SetNotificationDragPreview(v)
					end
				end, "Notifications_DragPreview")
				UI.addTextToggle(b4, "Only When Menu Open", _F, function()
					if e.SyncNotificationVisibility then
						e.SyncNotificationVisibility()
					end
				end, "Notifications_OnlyWhenMenuOpen")
				UI.addTextToggle(b4, "Show Progress Bar", _T, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_ShowProgress")
				UI.addTextToggle(b4, "Keybind Toggle Alerts", _T, nil, "Notifications_KeybindAlerts")
				UI.addSlider(b4, "Offset X", -400, 400, 0, _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_OffsetX")
				UI.addSlider(b4, "Offset Y", -400, 400, 0, _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_OffsetY")
				UI.addSlider(b4, "Max Visible", 1, 8, 4, _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_MaxVisible")
				UI.addSlider(b4, "Duration (s)", 1.0, 10.0, 3.2, _T, nil, "Notifications_Duration")
				UI.addSlider(b4, "Transparency (%)", 0, 80, 5, _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_Transparency")
				UI.addButton(b4, "Preview Notification", function()
					if e.Settings["Notifications_Enabled"] == _F then
						return
					end
					ad("Notifications", "Preview notification at active placement.", "info")
				end)
				UI.addButton(b4, "Reset Notification Settings", function()
					if e.ResetNotificationSettings then
						e.ResetNotificationSettings()
					end
				end)
				e.DefaultSettings["Notifications_DragPreview"] = _F
				e.Settings["Notifications_DragPreview"] = _F
				if e.Setters["Notifications_DragPreview"] then
					_pc(e.Setters["Notifications_DragPreview"], _F)
				end
				if e.SyncNotificationSettings then
					e.SyncNotificationSettings(_T)
				end
				task.defer(function()
					bU = _T
				end)
			end
			if e.RebuildMobileKeybinds then
				_pc(e.RebuildMobileKeybinds)
			end
		end
		local bK = e.TabPages["Lobby Statistics"]:FindFirstChild("Scroll")
		if bK then
			local _colL, _colR = UI.createTwoColumnLayout(bK)
			local _cardList = UI.createCard(_colL, "Players in Session", 1)
			local _cardOv = UI.createCard(_colR, "Player Overview", 1)
			local _pls = game:GetService("Players")
			local _lp = _pls and _pls.LocalPlayer
			local _lbPlr = UI.addLabel(_cardOv, "Player: -")
			local _lbTbl = UI.addLabel(_cardOv, "Active Table: None (Lobby)")
			local _lbSide = UI.addLabel(_cardOv, "Side: Lobby")
			local _lbStat = UI.addLabel(_cardOv, "Match Status: IDLE")
			local _lbOpp = UI.addLabel(_cardOv, "Opponent: -")
			local _lbAge = UI.addLabel(_cardOv, "Account Age: -")
			local _selP = _lp
			local _pMap = {}
			local function _findTbl(p)
				local cs = e.ChessState
				if not cs or not cs.tables or not p then
					return nil, "Lobby", nil
				end
				for tid, st in _pr(cs.tables) do
					if st.white and st.white.userId == p.UserId then
						return tid, "White", st
					elseif st.black and st.black.userId == p.UserId then
						return tid, "Black", st
					end
				end
				return nil, "Lobby", nil
			end
			local function _getList()
				_pMap = {}
				local _out = {}
				for _, p in _ip(_pls:GetPlayers()) do
					local tid = _findTbl(p)
					local _tag = tid and (" [T" .. _ts(tid) .. "]") or " [Lobby]"
					local _lbl = _ts(p.DisplayName or p.Name) .. " (@" .. _ts(p.Name) .. ")" .. _tag
					_pMap[_lbl] = p
					_out[#_out + 1] = _lbl
				end
				if #_out == 0 then
					_out[1] = "No players"
				end
				return _out
			end
			local function _updOv()
				local p = _selP
				if not p or not p.Parent then
					p = _lp
					_selP = p
				end
				if not p then
					return
				end
				local tid, side, st = _findTbl(p)
				_lbPlr:Set(_sf("Player: %s (@%s)", p.DisplayName, p.Name))
				_lbTbl:Set("Active Table: " .. (tid and _ts(tid) or "None (Lobby)"))
				_lbSide:Set("Side: " .. _ts(side or "Lobby"))
				_lbStat:Set("Match Status: " .. ((st and st.status) and string.upper(_ts(st.status)) or "IDLE"))
				if st then
					local opp = (side == "White") and st.black or st.white
					_lbOpp:Set("Opponent: " .. (opp and (opp.name or opp.displayName or "Bot / Player") or "Waiting..."))
				else
					_lbOpp:Set("Opponent: -")
				end
				_lbAge:Set("Account Age: " .. _ts(p.AccountAge) .. " days")
			end
			local _lbCnt = UI.addLabel(_cardList, "Players Online: " .. _ts(#_pls:GetPlayers()))
			local _pDrop = UI.addDropdown(_cardList, "Inspect Player", _getList, nil, function(lbl)
				if _pMap[lbl] then
					_selP = _pMap[lbl]
					_updOv()
				end
			end)
			local function _refList()
				_lbCnt:Set("Players Online: " .. _ts(#_pls:GetPlayers()))
				if _pDrop and _pDrop.Refresh then
					_pDrop:Refresh(_getList())
				end
			end
			UI.addButton(_cardList, "Refresh Players & Tables", function()
				_refList()
				_updOv()
			end)
			UI.addButton(_cardOv, "Teleport to Player / Table", function()
				local p = _selP
				if not p then
					return
				end
				local hrp = _lp and _lp.Character and _lp.Character:FindFirstChild("HumanoidRootPart")
				local thrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
				if hrp and thrp then
					hrp.CFrame = thrp.CFrame * _cf(0, 4, 3)
					ad("Lobby", "Teleported to " .. p.DisplayName, "success")
				end
			end)
			e.RefreshChessLobbyStats = function()
				_pc(_refList)
				_pc(_updOv)
			end
			_tin(e.Connections, _pls.PlayerAdded:Connect(function()
				_tkw(0.4)
				e.RefreshChessLobbyStats()
			end))
			_tin(e.Connections, _pls.PlayerRemoving:Connect(function(rp)
				if _selP == rp then
					_selP = _lp
				end
				e.RefreshChessLobbyStats()
			end))
			task.defer(e.RefreshChessLobbyStats)
		end
		local function _buildConfigsTab()
			local _scr = e.TabPages["Configs"]:FindFirstChild("Scroll")
			if not _scr then
				return
			end
			local _colL, _colR = UI.createTwoColumnLayout(_scr)
			local _cardProf = UI.createCard(_colL, "Active Profile & Management", 1)
			local _lbAct = UI.addLabel(_cardProf, "Active Profile: " .. (aj.Active or "Default"):upper())
			local _lbCnt = UI.addLabel(_cardProf, "Saved Profiles: 1 Profile")
			local _cfgName = ""
			local _cfgJson = ""
			local function _cfgNames()
				local _out = {}
				for k in _pr(aj.Configs) do
					_tin(_out, k)
				end
				table.sort(_out, function(a, b)
					if a == aj.Active then
						return _T
					end
					if b == aj.Active then
						return _F
					end
					return a < b
				end)
				if #_out == 0 then
					_out[1] = "Default"
				end
				return _out
			end
			local _refFn
			local _cfgDrop = UI.addDropdown(_cardProf, "Load Saved Profile", _cfgNames, aj.Active or "Default", function(name, isUser)
				if isUser and name and name ~= aj.Active and aj.Configs[name] then
					aj.ApplyConfig(name)
					if _refFn then
						_refFn()
					end
				end
			end)
			UI.addInput(_cardProf, "Config Name", "", function(v)
				_cfgName = _ts(v or "")
			end)
			UI.addButton(_cardProf, "Create Config", function()
				if aj.CreateConfig(_cfgName) and _refFn then
					_refFn()
				end
			end)
			UI.addButton(_cardProf, "Save Active Config", function()
				aj.SaveActive(_F)
				if _refFn then
					_refFn()
				end
			end)
			UI.addButton(_cardProf, "Rename Active Config", function()
				if aj.RenameConfig(_cfgName) and _refFn then
					_refFn()
				end
			end)
			UI.addButton(_cardProf, "Delete Active Config", function()
				if aj.DeleteConfig() and _refFn then
					_refFn()
				end
			end)
			local _cardIO = UI.createCard(_colR, "Import / Export", 1)
			UI.addInput(_cardIO, "Paste Config JSON", "", function(v)
				_cfgJson = _ts(v or "")
			end)
			UI.addButton(_cardIO, "Export Active Config to Clipboard", function()
				_pc(function()
					local _es = aj.Configs[aj.Active] or {}
					local _et = game:GetService("HttpService"):JSONEncode(_es)
					if setclipboard then
						setclipboard(_et)
					elseif toclipboard then
						toclipboard(_et)
					end
				end)
				ad("Configs", "Config JSON copied to clipboard.", "info")
			end)
			UI.addButton(_cardIO, "Import Config JSON", function()
				local _es = _cfgJson
				if not _es or _es:match("^%s*$") then
					_pc(function()
						if getclipboard then
							_es = getclipboard()
						elseif syn and syn.getclipboard then
							_es = syn.getclipboard()
						elseif Clipboard and Clipboard.get then
							_es = Clipboard.get()
						end
					end)
				end
				if aj.ImportJson(_es, _cfgName) and _refFn then
					_refFn()
				end
			end)
			UI.addButton(_cardIO, "Reset to Factory Defaults", function()
				if aj.ResetToFactory then
					aj.ResetToFactory()
				end
				if _refFn then
					_refFn()
				end
			end)
			local _cardUI = UI.createCard(_colR, "Interface & Session", 2)
			UI.addSlider(_cardUI, "Menu Scale", 0.75, 1.25, 1.00, _T, function(v)
				_pc(function()
					CTX.KatalystUI():SetScale(v)
				end)
				if e.SetUIScale then
					e.SetUIScale(v)
				end
			end, "UI_MenuScale")
			UI.addButton(_cardUI, "Reset Menu Scale", function()
				ao("UI_MenuScale", 1.00)
				_pc(function()
					CTX.KatalystUI():SetScale(1.00)
				end)
				if e.Setters and e.Setters["UI_MenuScale"] then
					_pc(e.Setters["UI_MenuScale"], 1.00)
				end
				ad("UI Settings", "Reset Menu scale to 1.00x.", "info")
			end)
			UI.addButton(_cardUI, "Unload Script & Kill UI", function()
				_pc(e.Unload)
				_pc(function()
					CTX.KatalystUI():Unload()
				end)
			end)
			local function _doRefresh()
				local _act = aj.Active or "DEFAULT"
				_lbAct:Set("Active Profile: " .. _act:upper())
				local _n = 0
				for _ in _pr(aj.Configs) do
					_n = _n + 1
				end
				_lbCnt:Set("Saved Profiles: " .. _ts(_n) .. (_n == 1 and " Profile" or " Profiles"))
				if _cfgDrop and _cfgDrop.Refresh then
					_cfgDrop:Refresh(_cfgNames())
					_cfgDrop:SetValue(aj.Active or "Default")
				end
			end
			_refFn = _doRefresh
			e.RefreshConfigsUI = _doRefresh
			_doRefresh()
		end
		_buildConfigsTab()
		function e.InitEnvironmentOverrides()
			local bM = game:GetService("Lighting")
			local bN = _F
			local bO = _F
			local bP = (workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView) or 70
			local bQ = {
				Ambient = bM.Ambient,
				OutdoorAmbient = bM.OutdoorAmbient,
				Brightness = bM.Brightness,
				ClockTime = bM.ClockTime,
				FogEnd = bM.FogEnd,
				FogStart = bM.FogStart,
				FogColor = bM.FogColor,
				GlobalShadows = bM.GlobalShadows,
				ExposureCompensation = bM.ExposureCompensation,
				EnvironmentDiffuseScale = bM.EnvironmentDiffuseScale,
				EnvironmentSpecularScale = bM.EnvironmentSpecularScale,
			}
			local bR = {}
			local function bT(bU)
				if bU and bU:IsA("Atmosphere") and not bR[bU] then
					bR[bU] = {
						Density = bU.Density,
						Offset = bU.Offset,
						Haze = bU.Haze,
						Glare = bU.Glare,
						Color = bU.Color,
						Decay = bU.Decay,
					}
				end
			end
			local bU = {}
			local bV = bM:FindFirstChild("MinimalistUI_CC")
			if not bV then
				bV = _iw("ColorCorrectionEffect")
				bV.Name = "MinimalistUI_CC"
				bV.Enabled = _F
				bV.Parent = bM
			end
			local function bW(bX)
				if bX and bX:IsA("ColorCorrectionEffect") and bX ~= bV and not bU[bX] then
					bU[bX] = {
						Brightness = bX.Brightness,
						Contrast = bX.Contrast,
						Saturation = bX.Saturation,
						TintColor = bX.TintColor,
						Enabled = bX.Enabled,
					}
				end
			end
			local bX = {}
			local function bY(bZ)
				if bZ and bZ:IsA("DepthOfFieldEffect") and not bX[bZ] then
					bX[bZ] = {
						Enabled = bZ.Enabled,
						FarIntensity = bZ.FarIntensity,
						NearIntensity = bZ.NearIntensity,
						InFocusRadius = bZ.InFocusRadius,
						FocusDistance = bZ.FocusDistance,
					}
				end
			end
			local function bZ()
				for _, b0 in _ip(bM:GetDescendants()) do
					bT(b0)
					bW(b0)
					bY(b0)
				end
				local b0 = workspace.CurrentCamera or J
				if b0 then
					for _, b1 in _ip(b0:GetDescendants()) do
						bW(b1)
						bY(b1)
					end
				end
			end
			bZ()
			local b0 = E and E.CameraMaxZoomDistance or 128
			local b1 = E and E.CameraMinZoomDistance or 0.5
			local function b2()
				return (e.Settings["Environment Overrides_Enabled"] == _T)
					and (e.Settings["Environment Overrides_Full Bright"] == _T or e.Settings["Full Bright"] == _T)
			end
			local function b3()
				return (e.Settings["Environment Overrides_Enabled"] == _T)
					and (e.Settings["Environment Overrides_No Fog"] == _T or e.Settings["No Fog"] == _T)
			end
			local function b4()
				return (e.Settings["Environment Overrides_Enabled"] == _T)
					and (
						e.Settings["Environment Overrides_No Depth of Field (DOF)"] == _T
						or e.Settings["No Depth of Field (DOF)"] == _T
					)
			end
			local function b5()
				if e.Settings["Environment Overrides_Enabled"] ~= _T then
					return _F
				end
				if e.Settings["Environment Overrides_FOV_Enabled"] == _F then
					return _F
				end
				return _T
			end
			e.IsEnvFovActive = b5
			local function b6()
				local b7 = e.Settings["Environment Overrides_Field of View"]
				if b7 == nil then
					b7 = e.Settings["Field of View"]
				end
				if b7 == nil then
					b7 = 96
				end
				return _mc(_tn(b7) or 96, 40, 120)
			end
			local b7 = bM.Changed:Connect(function(b8)
				if bN or e._Unloaded or e._Teleporting then
					return
				end
				local fb = b2()
				local nf = b3()
				if
					b8 == "Ambient"
					or b8 == "OutdoorAmbient"
					or b8 == "Brightness"
					or b8 == "ClockTime"
					or b8 == "GlobalShadows"
					or b8 == "ExposureCompensation"
					or b8 == "EnvironmentDiffuseScale"
					or b8 == "EnvironmentSpecularScale"
				then
					if not fb then
						_pc(function()
							bQ[b8] = bM[b8]
						end)
					end
				elseif b8 == "FogEnd" or b8 == "FogStart" then
					if not fb and not nf then
						_pc(function()
							bQ[b8] = bM[b8]
						end)
					end
				end
			end)
			_tin(e.Connections, b7)
			local b8 = bM.DescendantAdded:Connect(function(b9)
				if e._Unloaded or e._Teleporting then
					return
				end
				bT(b9)
				bW(b9)
				bY(b9)
			end)
			_tin(e.Connections, b8)
			function e.UpdateColorCorrection(on)
				if not bV or not bV.Parent then
					bV = bM:FindFirstChild("MinimalistUI_CC") or _iw("ColorCorrectionEffect")
					bV.Name = "MinimalistUI_CC"
					bV.Parent = bM
				end
				if on then
					local br = _tn(e.Settings["Color Correction_Brightness"])
					if br == nil then
						br = -0.05
					end
					local ct = _tn(e.Settings["Color Correction_Contrast"])
					if ct == nil then
						ct = 0.15
					end
					local b9 = _tn(e.Settings["Color Correction_Saturation"])
					if b9 == nil then
						b9 = -0.70
					end
					local b_ = e.Settings["Color Correction_Tint Color"]
					if type(b_) == "table" and #b_ >= 3 then
						b_ = _cn(b_[1], b_[2], b_[3])
					elseif _tf(b_) ~= "Color3" then
						b_ = _cr(255, 255, 255)
					end
					bV.Brightness = _mc(br, -1, 1)
					bV.Contrast = _mc(ct, -1, 1)
					bV.Saturation = _mc(b9, -1, 1)
					bV.TintColor = b_
					bV.Enabled = _T
					for cc, ca in _pr(bU) do
						if cc and cc.Parent and cc ~= bV then
							cc.Enabled = _F
						end
					end
				else
					bV.Enabled = _F
					for cc, b9 in _pr(bU) do
						if cc and cc.Parent and cc ~= bV then
							cc.Brightness = b9.Brightness
							cc.Contrast = b9.Contrast
							cc.Saturation = b9.Saturation
							cc.TintColor = b9.TintColor
							cc.Enabled = b9.Enabled
						end
					end
				end
			end
			function e.UpdateAtmosphere(on)
				local a = bM:FindFirstChildOfClass("Atmosphere")
				if on then
					if not a then
						a = _iw("Atmosphere", bM)
					end
					bT(a)
					local b9 = e.Settings["Atmosphere_Color"]
					if type(b9) == "table" and #b9 >= 3 then
						b9 = _cn(b9[1], b9[2], b9[3])
					elseif _tf(b9) ~= "Color3" then
						b9 = _cr(200, 200, 220)
					end
					local b_ = e.Settings["Atmosphere_Decay"]
					if type(b_) == "table" and #b_ >= 3 then
						b_ = _cn(b_[1], b_[2], b_[3])
					elseif _tf(b_) ~= "Color3" then
						b_ = _cr(120, 120, 140)
					end
					local gl = _tn(e.Settings["Atmosphere_Glare"]) or 0.17
					local hz = _tn(e.Settings["Atmosphere_Haze"]) or 10.00
					local ca = _tn(e.Settings["Atmosphere_Density"]) or 0.51
					local cb = _tn(e.Settings["Atmosphere_Offset"]) or 0.00
					a.Color = b9
					a.Decay = b_
					a.Glare = gl
					a.Haze = hz
					a.Density = ca
					a.Offset = cb
				else
					local b9 = _F
					for b_, ca in _pr(bR) do
						if b_ and b_.Parent then
							b_.Color = ca.Color
							b_.Decay = ca.Decay
							b_.Glare = ca.Glare
							b_.Haze = ca.Haze
							b_.Density = ca.Density
							b_.Offset = ca.Offset
							b9 = _T
						end
					end
					_pc(function()
						local b_ = (bQ.FogStart and bQ.FogStart < 2000 and bQ.FogStart) or 0
						local ca = (bQ.FogEnd and bQ.FogEnd < 10000 and bQ.FogEnd) or 600
						bM.FogStart = b_
						bM.FogEnd = ca
						bM.FogColor = bQ.FogColor or _cr(130, 135, 145)
						if a and not b9 then
							a.Density = 0.35
							a.Haze = 2.0
							a.Glare = 0.0
							a.Color = _cr(190, 195, 205)
							a.Decay = _cr(100, 105, 115)
						end
					end)
				end
			end
			local b9 = nil
			local b_ = _V3.zero
			local ca = _V3.zero
			local cb = nil
			local cd = os.clock()
			local function ce(cg)
				if not cg then
					return
				end
				local cf = cg.CFrame
				if cf.X == cf.X and cf.Y == cf.Y and cf.Z == cf.Z then
					local r = cf.RightVector
					local u = cf.UpVector
					if r.Magnitude > 0.01 and u.Magnitude > 0.01 then
						cg.CFrame = _CF.fromMatrix(cf.Position, r.Unit, u.Unit)
					end
				end
			end
			local function cg(ci, cj, ck)
				bN = _T
				_pc(function()
					if ci then
						bM.Ambient = bQ.Ambient
						bM.OutdoorAmbient = bQ.OutdoorAmbient
						bM.Brightness = bQ.Brightness
						bM.ClockTime = bQ.ClockTime
						bM.GlobalShadows = bQ.GlobalShadows
						bM.ExposureCompensation = bQ.ExposureCompensation
						bM.EnvironmentDiffuseScale = bQ.EnvironmentDiffuseScale
						bM.EnvironmentSpecularScale = bQ.EnvironmentSpecularScale
						if e.Settings["Color Correction_Enabled"] ~= _T then
							for cc, cl in _pr(bU) do
								if cc and cc.Parent and cc ~= bV then
									cc.Brightness = cl.Brightness
									cc.Contrast = cl.Contrast
									cc.Saturation = cl.Saturation
									cc.TintColor = cl.TintColor
									cc.Enabled = cl.Enabled
								end
							end
						end
					end
					if cj then
						bM.FogEnd = bQ.FogEnd
						bM.FogStart = bQ.FogStart
					end
					if (ci or cj) and not b2() and not b3() and e.Settings["Atmosphere_Enabled"] ~= _T then
						for cl, cm in _pr(bR) do
							if cl and cl.Parent then
								cl.Density = cm.Density
								cl.Offset = cm.Offset
								cl.Haze = cm.Haze
								cl.Glare = cm.Glare
								cl.Color = cm.Color
								cl.Decay = cm.Decay
							end
						end
					end
					if ck then
						for cl, cm in _pr(bX) do
							if cl and cl.Parent then
								cl.Enabled = cm.Enabled
								cl.FarIntensity = cm.FarIntensity
								cl.NearIntensity = cm.NearIntensity
								cl.InFocusRadius = cm.InFocusRadius
								cl.FocusDistance = cm.FocusDistance
							end
						end
					end
				end)
				bN = _F
			end
			local ci = _F
			local cj = _F
			local ck = _F
			local cl = _F
			local cm = _F
			local co = _F
			local cp = _F
			local cq = _F
			e.RestoreEnvironment = function()
				local cr = workspace.CurrentCamera or J
				if cr then
					if co then
						bO = _T
						_pc(function()
							cr.FieldOfView = bP or 70
						end)
						bO = _F
						co = _F
					end
					if cp then
						ce(cr)
						cp = _F
					end
				end
				cg(_T, _T, _T)
				if bV then
					bV.Enabled = _F
				end
				if cl and E then
					_pc(function()
						E.CameraMaxZoomDistance = b0
						E.CameraMinZoomDistance = b1
					end)
					cl = _F
					cq = _F
				end
				if ca and ca.Magnitude > 0.001 then
					_pc(function()
						if cr then
							cr.CFrame = cr.CFrame - ca
							cr.Focus = cr.Focus - ca
						end
					end)
				end
				ca = _V3.zero
				b9 = nil
				b_ = _V3.zero
				cb = nil
			end
			local cr = "Katalyst_CameraStiffness"
			_pc(function()
				j:UnbindFromRenderStep(cr)
			end)
			j:BindToRenderStep(cr, Enum.RenderPriority.Camera.Value + 1, function(dt)
				if e._Unloaded or e._Teleporting then
					return
				end
				local cu = _mc(dt, 0.001, 0.05)
				local cv = workspace.CurrentCamera or J
				if not cv or cv.CameraType == Enum.CameraType.Scriptable then
					b9 = nil
					b_ = _V3.zero
					ca = _V3.zero
					return
				end
				local cw = (e.Settings["Environment Overrides_Enabled"] == _T)
				local cz = (e.Settings["Environment Overrides_Camera Stiffness_Enabled"] == _T)
					or (e.Settings["Environment Overrides_Camera Stiffness Adjustment"] == _T)
				local cA = cw and cz
				local cB = _tn(e.Settings["Environment Overrides_Camera Stiffness_Value"])
					or _tn(e.Settings["Environment Overrides_Camera Stiffness"])
					or 0.50
				if cB > 1.0 then
					cB = _mc(cB / 20.0, 0.00, 1.00)
				end
				local s = _mc(cB, 0.00, 1.00)
				local cC = E and E.Character
				local cD = cC and cC:FindFirstChild("HumanoidRootPart")
				local cE = cC and cC:FindFirstChildOfClass("Humanoid")
				if not cC or not cD or not cE or cE.Health <= 0 then
					b9 = nil
					b_ = _V3.zero
					ca = _V3.zero
					return
				end
				local cF = cv.Focus.Position
				local cG = os.clock()
				local cH = 0
				if cb and cd then
					local cI = _mx(cG - cd, 0.001)
					local cJ = _vn(cF.X - cb.X, 0, cF.Z - cb.Z)
					cH = cJ.Magnitude / cI
				end
				cb = cF
				cd = cG
				if not b9 or (b9 - cF).Magnitude > 25.0 then
					b9 = cF
					b_ = _V3.zero
					ca = _V3.zero
					return
				end
				if not cA or s >= 0.999 then
					if ca.Magnitude > 0.001 then
						local cI = math.exp(-28.0 * cu)
						ca = ca * cI
						b9 = cF + ca
						b_ = _V3.zero
						cv.CFrame = cv.CFrame + ca
						cv.Focus = cv.Focus + ca
					else
						ca = _V3.zero
						b9 = cF
						b_ = _V3.zero
					end
					return
				end
				local u = 1.00 - s
				local cI = 7.5 * math.pow(u, 1.10)
				local cJ = cI
				local cK = _vn(b9.X - cF.X, 0, b9.Z - cF.Z)
				local cL = cH > 1.2 or cE.MoveDirection.Magnitude > 0.05
				local cM
				if cL then
					cM = _mc(32.0 / _mx(cJ, 0.5), 4.5, 45.0)
				else
					cM = 14.0
				end
				local h = cM * cu
				local cN = math.exp(-h)
				local c1 = (1 + h) * cN
				local c2 = cu * cN
				local c3 = -cM * h * cN
				local c4 = (1 - h) * cN
				local cO = cK * c1 + b_ * c2
				local cP = cK * c3 + b_ * c4
				local cQ = cO.Magnitude
				if cQ > cJ and cQ > 0.001 then
					local cR = cO / cQ
					cO = cR * cJ
					local cS = cP:Dot(cR)
					if cS > 0 then
						cP = cP - cR * cS
					end
				end
				b_ = _vn(cP.X, 0, cP.Z)
				b9 = _vn(cF.X + cO.X, cF.Y, cF.Z + cO.Z)
				ca = b9 - cF
				cv.CFrame = cv.CFrame + ca
				cv.Focus = cv.Focus + ca
			end)
			local cu = nil
			local cv = nil
			local cw = nil
			local function cz(cA)
				if cA == cu then
					return
				end
				if cv then
					_pc(function()
						cv:Disconnect()
					end)
					cv = nil
				end
				if cw then
					_pc(function()
						cw:Disconnect()
					end)
					cw = nil
				end
				cu = cA
				if not cA then
					return
				end
				for _, cB in _ip(cA:GetDescendants()) do
					bW(cB)
					bY(cB)
				end
				cw = cA.DescendantAdded:Connect(function(cB)
					if e._Unloaded or e._Teleporting then
						return
					end
					bW(cB)
					bY(cB)
				end)
				cv = cA:GetPropertyChangedSignal("FieldOfView"):Connect(function()
					if bO or e._Unloaded or e._Teleporting then
						return
					end
					if b5() then
						local cB = b6()
						if _ma(cA.FieldOfView - cB) > 0.01 then
							bO = _T
							cA.FieldOfView = cB
							bO = _F
						end
					else
						local cB = cA.FieldOfView
						if cB and cB >= 40 and cB <= 120 then
							bP = cB
						end
					end
				end)
			end
			cz(workspace.CurrentCamera or J)
			local cA = _cr(195, 195, 195)
			local cB = 0
			_pc(function()
				j:UnbindFromRenderStep("Katalyst_EnvCamera")
			end)
			j:BindToRenderStep("Katalyst_EnvCamera", Enum.RenderPriority.Camera.Value + 10, function()
				if e._Unloaded or e._Teleporting then
					return
				end
				local cC = workspace.CurrentCamera or J
				if not cC then
					return
				end
				if cC ~= cu then
					cz(cC)
				end
				if cp then
					ce(cC)
				end
				local cD = (e.Settings["Environment Overrides_Enabled"] == _T)
				local cE = tick()
				if cD and (cE - cB > 5.0) then
					cB = cE
					bZ()
				end
				local cF = b5()
				if cF then
					local cG = b6()
					if _ma(cC.FieldOfView - cG) > 0.01 then
						bO = _T
						cC.FieldOfView = cG
						bO = _F
					end
					co = _T
				elseif co then
					co = _F
					bO = _T
					cC.FieldOfView = bP or 70
					bO = _F
				end
				if cD then
					local cG = b2()
					local cH = b3()
					if cG then
						bN = _T
						if bM.Ambient ~= cA then
							bM.Ambient = cA
						end
						if bM.OutdoorAmbient ~= cA then
							bM.OutdoorAmbient = cA
						end
						if bM.Brightness ~= 2 then
							bM.Brightness = 2
						end
						if bM.ClockTime ~= 14 then
							bM.ClockTime = 14
						end
						if bM.GlobalShadows ~= _F then
							bM.GlobalShadows = _F
						end
						if bM.ExposureCompensation < 0 then
							bM.ExposureCompensation = 0
						end
						if bM.EnvironmentDiffuseScale ~= 0 then
							bM.EnvironmentDiffuseScale = 0
						end
						if bM.EnvironmentSpecularScale ~= 0 then
							bM.EnvironmentSpecularScale = 0
						end
						if not cH and bM.FogEnd < 100000 then
							bM.FogEnd = 100000
						end
						if e.Settings["Atmosphere_Enabled"] ~= _T then
							for cI in _pr(bR) do
								if cI and cI.Parent then
									if cI.Density ~= 0 then
										cI.Density = 0
									end
									if cI.Haze ~= 0 then
										cI.Haze = 0
									end
									if cI.Glare ~= 0 then
										cI.Glare = 0
									end
								end
							end
						end
						if e.Settings["Color Correction_Enabled"] ~= _T then
							for cc in _pr(bU) do
								if cc and cc.Parent and cc ~= bV and cc.Enabled then
									if cc.Brightness < 0 then
										cc.Brightness = 0
									end
									if cc.TintColor.R < 0.75 or cc.TintColor.G < 0.75 or cc.TintColor.B < 0.75 then
										cc.TintColor = _cr(255, 255, 255)
									end
								end
							end
						end
						bN = _F
						cj = _T
					elseif cj then
						cj = _F
						cg(_T, not cH, _F)
					end
					if cH then
						bN = _T
						if bM.FogEnd ~= 1000000 then
							bM.FogEnd = 1000000
						end
						if bM.FogStart ~= 0 then
							bM.FogStart = 0
						end
						if e.Settings["Atmosphere_Enabled"] ~= _T then
							for cI in _pr(bR) do
								if cI and cI.Parent then
									if cI.Density ~= 0 then
										cI.Density = 0
									end
									if cI.Haze ~= 0 then
										cI.Haze = 0
									end
									if cI.Glare ~= 0 then
										cI.Glare = 0
									end
								end
							end
						end
						bN = _F
						ck = _T
					elseif ck then
						ck = _F
						cg(_F, _T, _F)
					end
					local cI = a7("Environment Overrides", "Infinite Zoom")
					if cI and E then
						if not cq then
							cq = _T
							if E.CameraMaxZoomDistance < 100000 then
								b0 = E.CameraMaxZoomDistance
							end
							b1 = E.CameraMinZoomDistance
						end
						if E.CameraMaxZoomDistance < 100000 then
							E.CameraMaxZoomDistance = 1000000
							E.CameraMinZoomDistance = 0.5
						end
						cl = _T
					elseif cl and E then
						cl = _F
						cq = _F
						E.CameraMaxZoomDistance = b0
						E.CameraMinZoomDistance = b1
					end
					local cJ = b4()
					if cJ then
						for cK in _pr(bX) do
							if cK and cK.Parent and cK.Enabled then
								cK.Enabled = _F
								cK.FarIntensity = 0
								cK.NearIntensity = 0
							end
						end
						cm = _T
					elseif cm then
						cm = _F
						cg(_F, _F, _T)
					end
					ci = _T
				elseif ci then
					ci = _F
					cj = _F
					ck = _F
					cm = _F
					cg(_T, _T, _T)
					if cl and E then
						cl = _F
						cq = _F
						E.CameraMaxZoomDistance = b0
						E.CameraMinZoomDistance = b1
					end
				end
			end)
			_pc(function()
				j:UnbindFromRenderStep("Katalyst_AspectRatio")
			end)
			j:BindToRenderStep("Katalyst_AspectRatio", Enum.RenderPriority.Camera.Value + 20, function()
				if e._Unloaded or e._Teleporting then
					return
				end
				local cC = workspace.CurrentCamera or J
				if not cC then
					return
				end
				local cD = (e.Settings["Environment Overrides_Enabled"] == _T)
				if not cD then
					if cp then
						cp = _F
						ce(cC)
					end
					return
				end
				local cE = e.Settings["Environment Overrides_Aspect Ratio"]
				if cE == nil then
					cE = e.Settings["Aspect Ratio"]
				end
				cE = _tn(cE) or 1.0
				if _ma(cE - 1.0) > 0.01 then
					local cf = cC.CFrame
					if cf.X == cf.X and cf.Y == cf.Y and cf.Z == cf.Z then
						local r = cf.RightVector
						local u = cf.UpVector
						if r.Magnitude > 0.01 and u.Magnitude > 0.01 then
							local cF = _CF.fromMatrix(cf.Position, r.Unit, u.Unit)
							local cG = _mc(cE, 0.1, 3.0)
							cC.CFrame = cF * _cf(0, 0, 0, 1, 0, 0, 0, cG, 0, 0, 0, 1)
							cp = _T
						end
					end
				elseif cp then
					cp = _F
					ce(cC)
				end
			end)
		end
		function e.InitPerformanceOptimization()
			local bM = {}
			local bN = _F
			local bO = nil
			local function bP(bQ)
				local bR = _mc(_tn(bQ) or 144, 15, 360)
				if setfpscap and bO ~= bR then
					bO = bR
					_pc(setfpscap, bR)
				end
			end
			bP(144)
			local function bQ(bR, bT, bU, bV)
				if not bR or not bR.Parent then
					return
				end
				if E and E.Character and bR:IsDescendantOf(E.Character) then
					return
				end
				if bR:IsA("BasePart") then
					if not bM[bR] then
						bM[bR] = { Material = bR.Material, CastShadow = bR.CastShadow, Reflectance = bR.Reflectance }
					end
					if bT and bR.Material ~= Enum.Material.SmoothPlastic then
						bR.Material = Enum.Material.SmoothPlastic
					end
					if bU and bR.CastShadow then
						bR.CastShadow = _F
					end
					if bR.Reflectance ~= 0 then
						bR.Reflectance = 0
					end
				elseif bR:IsA("Decal") or bR:IsA("Texture") then
					if not bM[bR] then
						bM[bR] = { Transparency = bR.Transparency }
					end
					if bT and bR.Transparency ~= 1 then
						bR.Transparency = 1
					end
				elseif
					bR:IsA("ParticleEmitter")
					or bR:IsA("Trail")
					or bR:IsA("Smoke")
					or bR:IsA("Fire")
					or bR:IsA("Sparkles")
					or bR:IsA("Beam")
				then
					if not bM[bR] then
						bM[bR] = { Enabled = bR.Enabled }
					end
					if bV and bR.Enabled then
						bR.Enabled = _F
					end
				elseif
					bR:IsA("PostEffect")
					or bR:IsA("BloomEffect")
					or bR:IsA("BlurEffect")
					or bR:IsA("SunRaysEffect")
					or bR:IsA("ColorCorrectionEffect")
				then
					if not bM[bR] then
						bM[bR] = { Enabled = bR.Enabled }
					end
					if bR.Enabled then
						bR.Enabled = _F
					end
				end
			end
			local function bR()
				for bT, bU in _pr(bM) do
					if bT and bT.Parent then
						_pc(function()
							if bU.Material ~= nil then
								bT.Material = bU.Material
							end
							if bU.CastShadow ~= nil then
								bT.CastShadow = bU.CastShadow
							end
							if bU.Reflectance ~= nil then
								bT.Reflectance = bU.Reflectance
							end
							if bU.Transparency ~= nil then
								bT.Transparency = bU.Transparency
							end
							if bU.Enabled ~= nil then
								bT.Enabled = bU.Enabled
							end
						end)
					end
				end
				table.clear(bM)
				_pc(function()
					local bT = workspace:FindFirstChildOfClass("Terrain")
					if bT then
						bT.WaterWaveSize = 0.15
						bT.WaterWaveSpeed = 10
						bT.WaterReflectance = 1
						bT.WaterTransparency = 1
					end
				end)
			end
			e.RestorePerformance = bR
			local bT = workspace.DescendantAdded:Connect(function(bU)
				if bN then
					local bV = a7("Performance Mode & Max FPS Cap", "Smooth Plastic Textures")
					local bW = a7("Performance Mode & Max FPS Cap", "Disable Shadows & CastShadow")
					local bX = a7("Performance Mode & Max FPS Cap", "Disable Particles & Emitters")
					bQ(bU, bV, bW, bX)
				end
			end)
			_tin(e.Connections, bT)
			local bU = j.RenderStepped:Connect(function()
				local bV = e.Settings["Performance Mode & Max FPS Cap_Enabled"] == _T
				local bW = _tn(e.Settings["Performance Mode & Max FPS Cap_Max FPS Cap"]) or 144
				if bW ~= bO then
					bP(bW)
				end
				local bX = bV and (a7("Performance Mode & Max FPS Cap", "Performance Mode (Low Graphics)") == _T)
				if not bX and not bN then
					return
				end
				if bX then
					if not bN then
						bN = _T
						local bY = a7("Performance Mode & Max FPS Cap", "Smooth Plastic Textures")
						local bZ = a7("Performance Mode & Max FPS Cap", "Disable Shadows & CastShadow")
						local b0 = a7("Performance Mode & Max FPS Cap", "Disable Particles & Emitters")
						local b1 = a7("Performance Mode & Max FPS Cap", "Low Water Detail")
						_pc(function()
							settings().Rendering.QualityLevel = 1
						end)
						_pc(function()
							A.GlobalShadows = _F
						end)
						if b1 then
							_pc(function()
								local b2 = workspace:FindFirstChildOfClass("Terrain")
								if b2 then
									b2.WaterWaveSize = 0
									b2.WaterWaveSpeed = 0
									b2.WaterReflectance = 0
									b2.WaterTransparency = 0
								end
							end)
						end
						for _, b2 in _ip(workspace:GetDescendants()) do
							bQ(b2, bY, bZ, b0)
						end
						for _, b2 in _ip(A:GetDescendants()) do
							bQ(b2, bY, bZ, b0)
						end
					end
				else
					if bN then
						bN = _F
						bR()
					end
				end
			end)
			_tin(e.Connections, bU)
		end
		function e.InitChessCore()
			local bM = C:WaitForChild("ChessShared", 10)
			local bN = C:WaitForChild("ChessRemotes", 10)
			if not bM or not bN then
				warn("[Katalyst Chess] ChessShared or ChessRemotes not found.")
				return
			end
			local bO, bP = _pc(function()
				return require(bM:WaitForChild("ChessEngine", 5))
			end)
			if not bO or type(bP) ~= "table" then
				bP = {
					fileOf = function(sq)
						return ((sq - 1) % 8) + 1
					end,
					rankOf = function(sq)
						return _mf((sq - 1) / 8) + 1
					end,
					generateLegalMoves = function()
						return {}
					end,
					makeMove = function(bQ)
						return bQ
					end,
					isInCheck = function()
						return _F
					end,
					sqToUci = function()
						return ""
					end,
					loadFEN = function()
						return nil
					end,
				}
			end
			local bQ = bN:WaitForChild("TableState")
			local bR = bN:WaitForChild("GetAll")
			local cs = {
				tables = {},
				myTableId = nil,
				myColor = nil,
				bestMove = nil,
				topMoves = {},
				evalCp = 0,
				mateIn = nil,
				depth = 0,
				nodes = 0,
				searching = _F,
				lastSearchKey = nil,
				searchToken = 0,
				lastPlayedPly = -1,
			}
			e.ChessState = cs
			e.ChessEngine = bP
			local bT = { 100, 320, 330, 500, 900, 20000 }
			local bU = {
				{
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					50,
					50,
					50,
					50,
					50,
					50,
					50,
					50,
					10,
					10,
					20,
					30,
					30,
					20,
					10,
					10,
					5,
					5,
					10,
					25,
					25,
					10,
					5,
					5,
					0,
					0,
					0,
					20,
					20,
					0,
					0,
					0,
					5,
					-5,
					-10,
					0,
					0,
					-10,
					-5,
					5,
					5,
					10,
					10,
					-20,
					-20,
					10,
					10,
					5,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
				},
				{
					-50,
					-40,
					-30,
					-30,
					-30,
					-30,
					-40,
					-50,
					-40,
					-20,
					0,
					0,
					0,
					0,
					-20,
					-40,
					-30,
					0,
					10,
					15,
					15,
					10,
					0,
					-30,
					-30,
					5,
					15,
					20,
					20,
					15,
					5,
					-30,
					-30,
					0,
					15,
					20,
					20,
					15,
					0,
					-30,
					-30,
					5,
					10,
					15,
					15,
					10,
					5,
					-30,
					-40,
					-20,
					0,
					5,
					5,
					0,
					-20,
					-40,
					-50,
					-40,
					-30,
					-30,
					-30,
					-30,
					-40,
					-50,
				},
				{
					-20,
					-10,
					-10,
					-10,
					-10,
					-10,
					-10,
					-20,
					-10,
					0,
					0,
					0,
					0,
					0,
					0,
					-10,
					-10,
					0,
					5,
					10,
					10,
					5,
					0,
					-10,
					-10,
					5,
					5,
					10,
					10,
					5,
					5,
					-10,
					-10,
					0,
					10,
					10,
					10,
					10,
					0,
					-10,
					-10,
					10,
					10,
					10,
					10,
					10,
					10,
					-10,
					-10,
					5,
					0,
					0,
					0,
					0,
					5,
					-10,
					-20,
					-10,
					-10,
					-10,
					-10,
					-10,
					-10,
					-20,
				},
				{
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					5,
					10,
					10,
					10,
					10,
					10,
					10,
					5,
					-5,
					0,
					0,
					0,
					0,
					0,
					0,
					-5,
					-5,
					0,
					0,
					0,
					0,
					0,
					0,
					-5,
					-5,
					0,
					0,
					0,
					0,
					0,
					0,
					-5,
					-5,
					0,
					0,
					0,
					0,
					0,
					0,
					-5,
					-5,
					0,
					0,
					0,
					0,
					0,
					0,
					-5,
					0,
					0,
					0,
					5,
					5,
					0,
					0,
					0,
				},
				{
					-20,
					-10,
					-10,
					-5,
					-5,
					-10,
					-10,
					-20,
					-10,
					0,
					0,
					0,
					0,
					0,
					0,
					-10,
					-10,
					0,
					5,
					5,
					5,
					5,
					0,
					-10,
					-5,
					0,
					5,
					5,
					5,
					5,
					0,
					-5,
					0,
					0,
					5,
					5,
					5,
					5,
					0,
					-5,
					-10,
					5,
					5,
					5,
					5,
					5,
					0,
					-10,
					-10,
					0,
					5,
					0,
					0,
					0,
					0,
					-10,
					-20,
					-10,
					-10,
					-5,
					-5,
					-10,
					-10,
					-20,
				},
				{
					-30,
					-40,
					-40,
					-50,
					-50,
					-40,
					-40,
					-30,
					-30,
					-40,
					-40,
					-50,
					-50,
					-40,
					-40,
					-30,
					-30,
					-40,
					-40,
					-50,
					-50,
					-40,
					-40,
					-30,
					-30,
					-40,
					-40,
					-50,
					-50,
					-40,
					-40,
					-30,
					-20,
					-30,
					-30,
					-40,
					-40,
					-30,
					-30,
					-20,
					-10,
					-20,
					-20,
					-20,
					-20,
					-20,
					-20,
					-10,
					20,
					20,
					0,
					0,
					0,
					0,
					20,
					20,
					20,
					30,
					10,
					0,
					0,
					10,
					30,
					20,
				},
				{
					-50,
					-40,
					-30,
					-20,
					-20,
					-30,
					-40,
					-50,
					-30,
					-20,
					-10,
					0,
					0,
					-10,
					-20,
					-30,
					-30,
					-10,
					20,
					30,
					30,
					20,
					-10,
					-30,
					-30,
					-10,
					30,
					40,
					40,
					30,
					-10,
					-30,
					-30,
					-10,
					30,
					40,
					40,
					30,
					-10,
					-30,
					-30,
					-10,
					20,
					30,
					30,
					20,
					-10,
					-30,
					-30,
					-30,
					0,
					0,
					0,
					0,
					-30,
					-30,
					-50,
					-30,
					-30,
					-30,
					-30,
					-30,
					-30,
					-50,
				},
			}
			local bV, bW = {}, {}
			for k, bX in _ip(bU) do
				local w, b = table.create(64, 0), table.create(64, 0)
				for sq = 1, 64 do
					local f = bP.fileOf(sq)
					local r = bP.rankOf(sq)
					w[sq] = bX[(8 - r) * 8 + f]
					b[sq] = bX[(r - 1) * 8 + f]
				end
				bV[k] = w
				bW[k] = b
			end
			local function bX(bY)
				local bZ = bY.board
				local b0 = 0
				for sq = 1, 64 do
					local p = _ma(bZ[sq])
					if p >= 2 and p <= 5 then
						b0 = b0 + bT[p]
					end
				end
				local b1 = (b0 <= 2600)
				local b2 = 0
				for sq = 1, 64 do
					local v = bZ[sq]
					if v ~= 0 then
						local b3 = v > 0 and v or -v
						local b4 = (b3 == 6 and b1) and 7 or b3
						if v > 0 then
							b2 = b2 + bT[b3] + bV[b4][sq]
						else
							b2 = b2 - (bT[b3] + bW[b4][sq])
						end
					end
				end
				return b2 * bY.turn
			end
			local function bY(bZ, b0, b1)
				for _, m in _ip(b0) do
					if b1 and m.from == b1.from and m.to == b1.to and m.promo == b1.promo then
						m._sc = 1000000
					else
						local b2 = bZ[m.to]
						local sc = 0
						if b2 ~= 0 then
							sc = bT[_ma(b2)] * 10 - _mf(bT[_ma(bZ[m.from])] / 10)
						elseif m.kind == "ep" then
							sc = 990
						end
						if m.promo then
							sc = sc + bT[m.promo] * 10
						end
						m._sc = sc
					end
				end
				table.sort(b0, function(a, b)
					return a._sc > b._sc
				end)
			end
			function e.BuildEnginePos(bZ)
				if not bZ or type(bZ.board) ~= "table" then
					return nil
				end
				local b0 = {
					board = table.clone(bZ.board),
					turn = bZ.turn or 1,
					castle = bZ.castle or 0,
					ep = bZ.ep,
					halfmove = bZ.halfmove or 0,
					fullmove = bZ.fullmove or 1,
					kingSq = { [1] = 5, [-1] = 61 },
					rep = {},
					moves = {},
				}
				for sq = 1, 64 do
					local v = b0.board[sq]
					if v == 6 then
						b0.kingSq[1] = sq
					elseif v == -6 then
						b0.kingSq[-1] = sq
					end
				end
				return b0
			end
			function e.RunChessSearch(bZ, b0, b1, b2, b3)
				local b4 = bP.copy(bZ)
				local b5 = bP.legalMoves(b4)
				if #b5 == 0 then
					return nil, {}, 0, 0, 0
				end
				local b6 = { nodes = 0, aborted = _F, deadline = os.clock() + (b1 or 1.5) }
				local function b7()
					b6.nodes = b6.nodes + 1
					if b6.nodes % 2500 == 0 then
						_tkw()
						if e._Unloaded or (b3 and not b3()) or os.clock() > b6.deadline then
							b6.aborted = _T
						end
					end
				end
				local function b8(p, b9, b_, ca)
					b7()
					if b6.aborted then
						return 0
					end
					local cb = bX(p)
					if cb >= b_ then
						return b_
					end
					if cb > b9 then
						b9 = cb
					end
					if ca <= 0 then
						return b9
					end
					local cd = bP.genMoves(p, _T)
					bY(p.board, cd, nil)
					local ce = p.turn
					for _, m in _ip(cd) do
						local cg = bP.makeMove(p, m)
						if bP.isAttacked(p.board, p.kingSq[ce], -ce) then
							bP.unmakeMove(p, m, cg)
						else
							local sc = -b8(p, -b_, -b9, ca - 1)
							bP.unmakeMove(p, m, cg)
							if b6.aborted then
								return 0
							end
							if sc >= b_ then
								return b_
							end
							if sc > b9 then
								b9 = sc
							end
						end
					end
					return b9
				end
				local function b9(p, b_, ca, cb, cd)
					b7()
					if b6.aborted then
						return 0
					end
					if b_ <= 0 then
						return b2 and b8(p, ca, cb, 4) or bX(p)
					end
					if p.halfmove >= 100 then
						return 0
					end
					local ce = bP.genMoves(p, _F)
					bY(p.board, ce, nil)
					local cg = p.turn
					local ci = 0
					for _, m in _ip(ce) do
						local cj = bP.makeMove(p, m)
						if bP.isAttacked(p.board, p.kingSq[cg], -cg) then
							bP.unmakeMove(p, m, cj)
						else
							ci = ci + 1
							local sc = -b9(p, b_ - 1, -cb, -ca, cd + 1)
							bP.unmakeMove(p, m, cj)
							if b6.aborted then
								return 0
							end
							if sc >= cb then
								return cb
							end
							if sc > ca then
								ca = sc
							end
						end
					end
					if ci == 0 then
						if bP.isAttacked(p.board, p.kingSq[cg], -cg) then
							return -100000 + cd
						end
						return 0
					end
					return ca
				end
				bY(b4.board, b5, nil)
				local b_ = b5[1]
				local ca = 0
				local cb = 0
				local cd = {}
				for d = 1, (b0 or 4) do
					local ce = -200000
					local cg = nil
					local ci = -math.huge
					for _, m in _ip(b5) do
						local cj = bP.makeMove(b4, m)
						local sc = -b9(b4, d - 1, -200000, -ce, 1)
						bP.unmakeMove(b4, m, cj)
						if b6.aborted then
							break
						end
						m._rootScore = sc
						if sc > ci then
							ci = sc
							cg = m
						end
						if sc > ce then
							ce = sc
						end
					end
					if b6.aborted then
						break
					end
					b_ = cg or b_
					ca = ci
					cb = d
					table.sort(b5, function(a, b)
						return (a._rootScore or -math.huge) > (b._rootScore or -math.huge)
					end)
					cd = {}
					for i = 1, _mn(3, #b5) do
						_tin(
							cd,
							{ from = b5[i].from, to = b5[i].to, promo = b5[i].promo, score = b5[i]._rootScore or 0 }
						)
					end
					if ca >= 99900 then
						break
					end
				end
				return b_, cd, ca, cb, b6.nodes
			end
			local function bZ()
				if not E then
					return
				end
				local b0 = E.UserId
				local b1, b2 = nil, nil
				for b3, st in _pr(cs.tables) do
					if st.white and st.white.userId == b0 then
						b1 = b3
						b2 = 1
						break
					elseif st.black and st.black.userId == b0 then
						b1 = b3
						b2 = -1
						break
					end
				end
				cs.myTableId = b1
				cs.myColor = b2
			end
			function e.ChessRecalculate(b0)
				if e._Unloaded then
					return
				end
				if e.Settings["Chess Engine_Enabled"] == _F then
					cs.bestMove = nil
					cs.topMoves = {}
					return
				end
				local st = cs.myTableId and cs.tables[cs.myTableId]
				if not st or st.status ~= "playing" or type(st.board) ~= "table" then
					cs.bestMove = nil
					cs.topMoves = {}
					cs.evalCp = 0
					cs.mateIn = nil
					cs.depth = 0
					cs.nodes = 0
					return
				end
				local b1 = _ts(cs.myTableId) .. ":" .. _ts(st.ply or 0) .. ":" .. _ts(st.turn)
				if not b0 and cs.lastSearchKey == b1 then
					return
				end
				cs.lastSearchKey = b1
				cs.searchToken = cs.searchToken + 1
				local b2 = cs.searchToken
				_tks(function()
					local b3 = e.BuildEnginePos(st)
					if not b3 then
						return
					end
					cs.searching = _T
					local b4 = _mc(_mf(e.Settings["Chess Engine_Search Depth"] or 4), 1, 6)
					local b5 = _mc(_tn(e.Settings["Chess Engine_Max Think Time (s)"]) or 1.5, 0.2, 6.0)
					local b6 = (e.Settings["Chess Engine_Quiescence Search"] ~= _F)
					local b7, b8, sc, d, b9 = e.RunChessSearch(b3, b4, b5, b6, function()
						return cs.searchToken == b2
					end)
					if cs.searchToken ~= b2 or e._Unloaded then
						return
					end
					cs.searching = _F
					cs.bestMove = b7
					cs.topMoves = b8
					cs.depth = d
					cs.nodes = b9
					local b_ = sc * (b3.turn or 1)
					cs.evalCp = b_
					if _ma(b_) >= 99000 then
						local ca = 100000 - _ma(b_)
						cs.mateIn = (b_ > 0 and 1 or -1) * _mx(1, math.ceil(ca / 2))
					else
						cs.mateIn = nil
					end
					if e.RefreshChessVisuals then
						_pc(e.RefreshChessVisuals)
					end
					if e.OnChessSearchComplete then
						_pc(e.OnChessSearchComplete, st)
					end
				end)
			end
			local function b0(b1, b2)
				if e._Unloaded then
					return
				end
				if type(b2) == "table" then
					cs.tables[b1] = b2
				else
					cs.tables[b1] = nil
				end
				bZ()
				local st = cs.myTableId and cs.tables[cs.myTableId]
				if st and st.status == "playing" then
					if e.Settings["Chess Engine_Auto-Calculate on Turn"] ~= _F then
						e.ChessRecalculate(_F)
					end
				else
					cs.bestMove = nil
					cs.topMoves = {}
					cs.lastSearchKey = nil
					cs.lastPlayedPly = -1
					if e.RefreshChessVisuals then
						_pc(e.RefreshChessVisuals)
					end
				end
				if e.OnChessTableState then
					_pc(e.OnChessTableState, b1, b2)
				end
				if e.RefreshChessLobbyStats then
					_pc(e.RefreshChessLobbyStats)
				end
			end
			_tin(e.Connections, bQ.OnClientEvent:Connect(b0))
			_tks(function()
				local ok, b1 = _pc(function()
					return bR:InvokeServer()
				end)
				if ok and type(b1) == "table" then
					for b2, st in _pr(b1) do
						cs.tables[b2] = st
					end
					bZ()
					if cs.myTableId and cs.tables[cs.myTableId] and cs.tables[cs.myTableId].status == "playing" then
						e.ChessRecalculate(_T)
					end
					if e.RefreshChessLobbyStats then
						_pc(e.RefreshChessLobbyStats)
					end
				end
			end)
		end
		function e.InitChessVisuals()
			local cs = e.ChessState
			local bM = e.ChessEngine
			if not cs or not bM then
				return
			end
			local bN = _iw("Folder")
			bN.Name = "Katalyst_ChessVisuals"
			bN.Parent = workspace
			local function bO()
				for _, ch in _ip(bN:GetChildren()) do
					ch:Destroy()
				end
			end
			local function bP(v, bQ)
				if _tf(v) == "Color3" then
					return v
				end
				if type(v) == "table" and #v >= 3 then
					return _cn(_tn(v[1]) or 1, _tn(v[2]) or 1, _tn(v[3]) or 1)
				end
				return bQ
			end
			local function bQ(bR)
				local bT = workspace:FindFirstChild("ChessTables")
				if not bT or not bR then
					return nil
				end
				for _, m in _ip(bT:GetChildren()) do
					if m:GetAttribute("TableId") == bR then
						return m
					end
				end
				return nil
			end
			local function bR(bT, sq)
				if not bT or not sq then
					return nil
				end
				local bU = bT:FindFirstChild("Squares")
				if bU then
					local p = bU:FindFirstChild(_ts(sq))
					if p and p:IsA("BasePart") then
						return p.Position + _vn(0, p.Size.Y * 0.5 + 0.025, 0), p.Size
					end
				end
				local bV = bT:FindFirstChild("Board") or bT.PrimaryPart
				if bV and bV:IsA("BasePart") then
					local bW = bV.Size.X / 8.5
					local f = bM.fileOf(sq)
					local r = bM.rankOf(sq)
					local cf = bV.CFrame * _cf((f - 4.5) * bW, bV.Size.Y * 0.5 + 0.025, -(r - 4.5) * bW)
					return cf.Position, _vn(bW, 0.04, bW)
				end
				return nil
			end
			local function bT(bU, bV, bW, bX, bY)
				local p = _iw("Part")
				p.Anchored = _T
				p.CanCollide = _F
				p.CanQuery = _F
				p.CanTouch = _F
				p.Material = Enum.Material.SmoothPlastic
				p.Color = bW
				p.Transparency = bY or _mn(0.92, bX + 0.55)
				p.Size = _vn(bV.X * 0.88, 0.02, bV.Z * 0.88)
				p.CFrame = _cf(bU)
				p.Parent = bN
				local bZ = _iw("SelectionBox", p)
				bZ.Adornee = p
				bZ.Color3 = bW
				bZ.Transparency = bX
				bZ.LineThickness = 0.025
				bZ.SurfaceTransparency = 1
			end
			local function bU(bV, bW, bX, bY)
				local p = _iw("Part")
				p.Shape = Enum.PartType.Cylinder
				p.Anchored = _T
				p.CanCollide = _F
				p.CanQuery = _F
				p.CanTouch = _F
				p.Material = Enum.Material.SmoothPlastic
				p.Color = bX
				p.Transparency = bY
				local d = _mn(bW.X, bW.Z) * 0.34
				p.Size = _vn(0.03, d, d)
				p.CFrame = _cf(bV) * _ca(0, 0, _mr(90))
				p.Parent = bN
			end
			local function bV(p1, p2, bW, bX, bY, bZ, b0)
				local b1 = b0 or 0.09
				local a = p1 + _vn(0, b1, 0)
				local b = p2 + _vn(0, b1, 0)
				local b2 = b - a
				local b3 = b2.Magnitude
				if b3 < 0.05 then
					return
				end
				local b4 = b2.Unit
				local w = _mc((bY or 3) * 0.024, 0.02, 0.25)
				local b5 = bZ and _mx(0.04, b3 - 0.28) or b3
				local b6 = a + b4 * (b5 * 0.5)
				local b7 = _iw("Part")
				b7.Anchored = _T
				b7.CanCollide = _F
				b7.CanQuery = _F
				b7.CanTouch = _F
				b7.Material = Enum.Material.SmoothPlastic
				b7.Color = bW
				b7.Transparency = bX
				b7.Size = _vn(w, 0.022, b5)
				b7.CFrame = _CF.lookAt(b6, b)
				b7.Parent = bN
				if bZ then
					for _, b8 in _ip({ 145, -145 }) do
						local b9 = (_ca(0, _mr(b8), 0) * b4)
						local b_ = _iw("Part")
						b_.Anchored = _T
						b_.CanCollide = _F
						b_.CanQuery = _F
						b_.CanTouch = _F
						b_.Material = Enum.Material.SmoothPlastic
						b_.Color = bW
						b_.Transparency = bX
						b_.Size = _vn(w * 0.9, 0.022, 0.32)
						b_.CFrame = _CF.lookAt(b + b9 * 0.14, b)
						b_.Parent = bN
					end
				end
			end
			local function bW(bX, bY, bZ, b0)
				local b1 = _iw("Part")
				b1.Anchored = _T
				b1.CanCollide = _F
				b1.CanQuery = _F
				b1.CanTouch = _F
				b1.Transparency = 1
				b1.Size = _vn(0.1, 0.1, 0.1)
				b1.CFrame = _cf(bX + _vn(0, 0.45, 0))
				b1.Parent = bN
				local bb = _iw("BillboardGui", b1)
				bb.Adornee = b1
				bb.Size = _un(0, 64, 0, 20)
				bb.AlwaysOnTop = _T
				local b2 = _iw("TextLabel", bb)
				b2.Size = _us(1, 1)
				b2.BackgroundColor3 = Q.SidebarBg
				b2.BackgroundTransparency = _mn(0.85, b0 + 0.15)
				b2.Font = Enum.Font.GothamBold
				b2.Text = bY
				b2.TextColor3 = bZ
				b2.TextSize = 10
				_iw("UICorner", b2).CornerRadius = UDim.new(0, 3)
				local st = _iw("UIStroke", b2)
				st.Color = Q.Border
				st.Thickness = 1
			end
			local bX = _iw("ScreenGui")
			bX.Name = "Katalyst_ChessHUD"
			bX.ResetOnSpawn = _F
			bX.IgnoreGuiInset = _T
			_pc(function()
				if type(gethui) == "function" then
					bX.Parent = gethui()
				else
					bX.Parent = z
				end
			end)
			if not bX.Parent and E then
				bX.Parent = E:WaitForChild("PlayerGui")
			end
			local bY = _iw("Frame", bX)
			bY.Size = _un(0, 204, 0, 96)
			bY.Position = _un(1, -220, 0.5, -48)
			bY.BackgroundColor3 = Q.SidebarBg
			bY.BorderSizePixel = 0
			Y(bY, "BackgroundColor3", "SidebarBg")
			_iw("UICorner", bY).CornerRadius = UDim.new(0, 4)
			local bZ = _iw("UIStroke", bY)
			bZ.Color = Q.Border
			bZ.Thickness = 1
			Y(bZ, "Color", "Border")
			do
				local b0, b1, b2
				bY.InputBegan:Connect(function(b3)
					if e.Settings["Eval Bar & Analysis HUD_Lock HUD Position"] then
						return
					end
					if
						b3.UserInputType == Enum.UserInputType.MouseButton1
						or b3.UserInputType == Enum.UserInputType.Touch
					then
						b0 = _T
						b1 = b3.Position
						b2 = bY.Position
					end
				end)
				o.InputChanged:Connect(function(b3)
					if
						b0
						and (
							b3.UserInputType == Enum.UserInputType.MouseMovement
							or b3.UserInputType == Enum.UserInputType.Touch
						)
					then
						local b4 = b3.Position - b1
						bY.Position = _un(b2.X.Scale, b2.X.Offset + b4.X, b2.Y.Scale, b2.Y.Offset + b4.Y)
					end
				end)
				o.InputEnded:Connect(function(b3)
					if
						b3.UserInputType == Enum.UserInputType.MouseButton1
						or b3.UserInputType == Enum.UserInputType.Touch
					then
						b0 = _F
					end
				end)
			end
			local b0 = _iw("Frame", bY)
			b0.Size = _un(0, 6, 1, -16)
			b0.Position = _un(0, 8, 0, 8)
			b0.BackgroundColor3 = _cr(24, 24, 28)
			b0.BorderSizePixel = 0
			_iw("UICorner", b0).CornerRadius = UDim.new(0, 2)
			local b1 = _iw("Frame", b0)
			b1.Size = _un(1, 0, 0.5, 0)
			b1.Position = _un(0, 0, 0.5, 0)
			b1.BackgroundColor3 = _cr(235, 235, 240)
			b1.BorderSizePixel = 0
			_iw("UICorner", b1).CornerRadius = UDim.new(0, 2)
			local b2 = _iw("TextLabel", bY)
			b2.Size = _un(1, -28, 0, 14)
			b2.Position = _un(0, 20, 0, 8)
			b2.BackgroundTransparency = 1
			b2.Font = Enum.Font.GothamBold
			b2.Text = "CHESS  |  IDLE"
			b2.TextColor3 = Q.TextDim
			b2.TextSize = 9
			b2.TextXAlignment = Enum.TextXAlignment.Left
			Y(b2, "TextColor3", "TextDim")
			local b3 = _iw("TextLabel", bY)
			b3.Size = _un(1, -28, 0, 18)
			b3.Position = _un(0, 20, 0, 24)
			b3.BackgroundTransparency = 1
			b3.Font = Enum.Font.GothamBold
			b3.Text = "0.00   ·   -"
			b3.TextColor3 = Q.TextActive
			b3.TextSize = 12
			b3.TextXAlignment = Enum.TextXAlignment.Left
			Y(b3, "TextColor3", "TextActive")
			local b4 = _iw("TextLabel", bY)
			b4.Size = _un(1, -28, 1, -48)
			b4.Position = _un(0, 20, 0, 44)
			b4.BackgroundTransparency = 1
			b4.Font = Enum.Font.Code
			b4.Text = "Waiting for match..."
			b4.TextColor3 = Q.TextMuted
			b4.TextSize = 9
			b4.TextXAlignment = Enum.TextXAlignment.Left
			b4.TextYAlignment = Enum.TextYAlignment.Top
			b4.TextWrapped = _T
			Y(b4, "TextColor3", "TextMuted")
			local function b5(m)
				if not m then
					return "-"
				end
				local b6 = { [2] = "N", [3] = "B", [4] = "R", [5] = "Q" }
				local s = bM.squareName(m.from) .. " -> " .. bM.squareName(m.to)
				if m.promo and b6[m.promo] then
					s = s .. "=" .. b6[m.promo]
				end
				return s
			end
			function e.RefreshChessVisuals()
				bO()
				local b6 = (e.Settings["Eval Bar & Analysis HUD_Enabled"] ~= _F)
				bX.Enabled = b6
				local b7 = (e.Settings["Eval Bar & Analysis HUD_Show Eval Bar"] ~= _F)
				b0.Visible = b7
				local b8 = (e.Settings["Eval Bar & Analysis HUD_Compact Mode"] == _T)
				local b9 = (e.Settings["Eval Bar & Analysis HUD_Show Top 3 Lines"] == _T)
				local b_ = (e.Settings["Eval Bar & Analysis HUD_Show Depth & Nodes"] ~= _F)
				local ca = _mc((e.Settings["Eval Bar & Analysis HUD_HUD Transparency (%)"] or 0) / 100, 0, 0.85)
				bY.BackgroundTransparency = ca
				bZ.Transparency = ca
				local cb = b7 and 20 or 10
				b2.Position = _un(0, cb, 0, 8)
				b2.Size = _un(1, -(cb + 8), 0, 14)
				b3.Position = _un(0, cb, 0, 24)
				b3.Size = _un(1, -(cb + 8), 0, 18)
				b4.Position = _un(0, cb, 0, 44)
				b4.Size = _un(1, -(cb + 8), 1, -48)
				if b8 then
					bY.Size = _un(0, 184, 0, 48)
					b4.Visible = _F
				else
					bY.Size = _un(0, 204, 0, b9 and 104 or 72)
					b4.Visible = _T
				end
				local st = cs.myTableId and cs.tables[cs.myTableId]
				if not st or st.status ~= "playing" then
					b2.Text = "CHESS  |  IDLE"
					b3.Text = "0.00   ·   -"
					b4.Text = "Sit at a table to analyze."
					b1.Size = _un(1, 0, 0.5, 0)
					b1.Position = _un(0, 0, 0.5, 0)
					return
				end
				local cd = (st.turn == cs.myColor) and "YOUR TURN" or "OPPONENT"
				b2.Text = b_ and _sf("CHESS  |  %s  ·  D%d", cd, cs.depth or 0) or ("CHESS  |  " .. cd)
				local ce
				if cs.mateIn then
					ce = (cs.mateIn > 0 and "+M" or "-M") .. _ts(_ma(cs.mateIn))
				else
					ce = _sf("%+.2f", (cs.evalCp or 0) / 100)
				end
				b3.Text = _sf("%s   ·   %s", ce, b5(cs.bestMove))
				local cg = 0.5
				if cs.mateIn then
					cg = cs.mateIn > 0 and 0.96 or 0.04
				else
					cg = _mc(0.5 + (cs.evalCp or 0) / 1600, 0.05, 0.95)
				end
				b1.Size = _un(1, 0, cg, 0)
				b1.Position = _un(0, 0, 1 - cg, 0)
				if not b8 then
					local ci = {}
					if b9 and #cs.topMoves > 0 then
						for i, m in _ip(cs.topMoves) do
							local cj = (m.score or 0) * (st.turn or 1)
							_tin(ci, _sf("%d. %s (%+.2f)", i, b5(m), cj / 100))
						end
					end
					if b_ then
						_tin(ci, _sf("nodes %d  ·  ply %d", cs.nodes or 0, st.ply or 0))
					end
					b4.Text = #ci > 0 and _tcc(ci, "\n") or ""
				end
				local ci = bQ(cs.myTableId)
				if not ci then
					return
				end
				if e.Settings["Best Move Visualizer_Enabled"] ~= _F and cs.bestMove then
					local cj = e.Settings["Best Move Visualizer_Style"] or "Highlight + Line"
					local ck = bP(e.Settings["Best Move Visualizer_Best Move Color_Color"], _cr(235, 235, 240))
					local cl = bP(e.Settings["Best Move Visualizer_Alt Move Color_Color"], _cr(145, 145, 160))
					local cm = _mc((e.Settings["Best Move Visualizer_Transparency (%)"] or 25) / 100, 0, 0.92)
					local co = _tn(e.Settings["Best Move Visualizer_Line / Arrow Width"]) or 3
					local cp, cq = bR(ci, cs.bestMove.from)
					local cr, cu = bR(ci, cs.bestMove.to)
					if cj == "Dots" then
						if cp and cq then
							bU(cp, cq, ck, cm)
						end
						if cr and cu then
							bU(cr, cu, ck, cm)
						end
					else
						if e.Settings["Best Move Visualizer_Show From/To Squares"] ~= _F then
							if cp and cq then
								bT(cp, cq, ck, cm, _mn(0.95, cm + 0.60))
							end
							if cr and cu then
								bT(cr, cu, ck, cm, _mn(0.92, cm + 0.50))
							end
						end
						if cj == "Highlight + Line" and cp and cr then
							bV(cp, cr, ck, cm, co, _F, 0.08)
						elseif cj == "Clean Arrow" and cp and cr then
							bV(cp, cr, ck, cm, co, _T, 0.10)
						end
					end
					if e.Settings["Best Move Visualizer_Show Move Label"] == _T and cr then
						bW(cr, b5(cs.bestMove), ck, cm)
					end
					if e.Settings["Best Move Visualizer_Show Alt Moves (Top 3)"] == _T then
						for i = 2, #cs.topMoves do
							local cv = cs.topMoves[i]
							local cw = bR(ci, cv.from)
							local cz = bR(ci, cv.to)
							if cw and cz then
								bV(cw, cz, cl, _mn(0.88, cm + 0.35), _mx(1, co - 1), cj == "Clean Arrow", 0.06)
							end
						end
					end
				end
				if e.Settings["Threat & Hanging ESP_Enabled"] == _T and cs.myColor then
					local cj = bP(e.Settings["Threat & Hanging ESP_Hanging Color_Color"], _cr(220, 220, 230))
					local ck = bP(e.Settings["Threat & Hanging ESP_Threat Color_Color"], _cr(235, 95, 95))
					local cl = _mc((e.Settings["Threat & Hanging ESP_Transparency (%)"] or 45) / 100, 0, 0.92)
					local cm = cs.myColor
					local co = -cm
					for sq = 1, 64 do
						local v = st.board[sq]
						if v ~= 0 then
							if
								e.Settings["Threat & Hanging ESP_Highlight Hanging Enemy"] ~= _F
								and math.sign(v) == co
							then
								if bM.isAttacked(st.board, sq, cm) and not bM.isAttacked(st.board, sq, co) then
									local p, sz = bR(ci, sq)
									if p and sz then
										bT(p, sz, cj, cl, 0.92)
									end
								end
							elseif
								e.Settings["Threat & Hanging ESP_Highlight My Threatened"] ~= _F
								and math.sign(v) == cm
							then
								if bM.isAttacked(st.board, sq, co) and not bM.isAttacked(st.board, sq, cm) then
									local p, sz = bR(ci, sq)
									if p and sz then
										bT(p, sz, ck, cl, 0.92)
									end
								end
							end
						end
					end
				end
			end
			_tin(
				e.Connections,
				bN.AncestryChanged:Connect(function(_, b6)
					if not b6 and not e._Unloaded then
						bN = _iw("Folder")
						bN.Name = "Katalyst_ChessVisuals"
						bN.Parent = workspace
					end
				end)
			)
			local b6 = _iw("Folder")
			b6.Name = "Katalyst_TableESP"
			_pc(function()
				if type(gethui) == "function" then
					b6.Parent = gethui()
				else
					b6.Parent = z
				end
			end)
			if not b6.Parent and E then
				b6.Parent = E:WaitForChild("PlayerGui")
			end
			local function b7()
				for _, ch in _ip(b6:GetChildren()) do
					ch:Destroy()
				end
				if e.Settings["Table Status ESP_Enabled"] ~= _T then
					return
				end
				local b8 = workspace:FindFirstChild("ChessTables")
				if not b8 then
					return
				end
				local b9 = (e.Settings["Table Status ESP_Show Empty Tables"] == _T)
				local b_ = (e.Settings["Table Status ESP_Show Match Status"] ~= _F)
				local ca = _mc(_tn(e.Settings["Table Status ESP_Text Size"]) or 10, 9, 14)
				local cb = _tn(e.Settings["Table Status ESP_Max Distance"]) or 100
				for _, m in _ip(b8:GetChildren()) do
					local cd = m:GetAttribute("TableId")
					local st = cd and cs.tables[cd]
					local ce = not st or (not st.white and not st.black)
					if not ce or b9 then
						local cg = m:FindFirstChild("Board") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
						if cg then
							local bb = _iw("BillboardGui", b6)
							bb.Adornee = cg
							bb.Size = _un(0, 156, 0, b_ and 32 or 20)
							bb.StudsOffset = _vn(0, 3.8, 0)
							bb.MaxDistance = cb
							bb.AlwaysOnTop = _T
							local ci = _iw("TextLabel", bb)
							ci.Size = _us(1, 1)
							ci.BackgroundColor3 = Q.SidebarBg
							ci.BackgroundTransparency = 0.15
							ci.Font = Enum.Font.GothamMedium
							ci.TextSize = ca
							ci.TextColor3 = Q.TextActive
							_iw("UICorner", ci).CornerRadius = UDim.new(0, 3)
							local cj = _iw("UIStroke", ci)
							cj.Color = Q.Border
							cj.Thickness = 1
							local ck = st and st.white and (st.white.name or st.white.displayName or "White") or "Empty"
							local cl = st and st.black and (st.black.name or st.black.displayName or "Black") or "Empty"
							if b_ then
								local cm = st and st.status and string.upper(_ts(st.status)) or "IDLE"
								ci.Text = _sf("T%s · %s\n%s vs %s", _ts(cd or "?"), cm, ck, cl)
							else
								ci.Text = _sf("%s vs %s", ck, cl)
							end
						end
					end
				end
			end
			_tks(function()
				while not e._Unloaded do
					_pc(b7)
					_tkw(0.75)
				end
			end)
			e._ChessCleanupVisuals = function()
				_pc(function()
					b6:Destroy()
				end)
				_pc(function()
					bN:Destroy()
				end)
				_pc(function()
					bX:Destroy()
				end)
			end
		end
		function e.InitChessAutoPlay()
			local cs = e.ChessState
			local bM = e.ChessEngine
			local bN = C:FindFirstChild("ChessShared")
			local bO = C:FindFirstChild("ChessRemotes")
			if not cs or not bM or not bO then
				return
			end
			local bP = bO:WaitForChild("Move")
			local bQ = bO:WaitForChild("Rematch")
			local bR = bO:WaitForChild("Vote")
			local bT = bO:WaitForChild("Draw")
			local bU = bO:WaitForChild("Resign")
			local bV = bO:WaitForChild("Puzzle")
			local bW = { Queen = 5, Rook = 4, Bishop = 3, Knight = 2 }
			local function bX(bY, bZ)
				if not bY or not bZ then
					return
				end
				local b0 = bZ.promo
				if b0 then
					local b1 = e.Settings["Auto Play_Promo"] or "Queen"
					b0 = bW[b1] or 5
				end
				bP:FireServer(bY, bZ.from, bZ.to, b0)
			end
			function e.ChessPlayBestMove()
				local st = cs.myTableId and cs.tables[cs.myTableId]
				if not st or st.status ~= "playing" or st.turn ~= cs.myColor then
					ad("Auto Play", "Not currently your turn.", "warning")
					return
				end
				if not cs.bestMove then
					ad("Auto Play", "Engine still calculating...", "info")
					return
				end
				bX(cs.myTableId, cs.bestMove)
			end
			function e.ChessOfferDraw()
				if cs.myTableId then
					bT:FireServer(cs.myTableId, "offer")
					ad("Match", "Draw offered.", "info")
				end
			end
			function e.ChessResign()
				if cs.myTableId then
					bU:FireServer(cs.myTableId)
					ad("Match", "Resigned current match.", "info")
				end
			end
			e.OnChessSearchComplete = function(st)
				if e._Unloaded then
					return
				end
				if e.Settings["Auto Play_Enabled"] ~= _T then
					return
				end
				if not cs.myTableId or not cs.myColor or not st or st.status ~= "playing" then
					return
				end
				if st.turn ~= cs.myColor or not cs.bestMove then
					return
				end
				local bY = st.ply or 0
				if cs.lastPlayedPly == bY then
					return
				end
				cs.lastPlayedPly = bY
				local bZ = _tn(e.Settings["Auto Play_Min Delay (s)"]) or 0.4
				local b0 = _tn(e.Settings["Auto Play_Max Delay (s)"]) or 1.4
				if b0 < bZ then
					b0 = bZ
				end
				local delay = bZ + math.random() * (b0 - bZ)
				local b1 = cs.bestMove
				local b2 = _tn(e.Settings["Auto Play_Blunder Chance (%)"]) or 0
				if b2 > 0 and #cs.topMoves > 1 and (math.random() * 100) < b2 then
					b1 = cs.topMoves[math.random(2, #cs.topMoves)] or cs.bestMove
				end
				local b3 = cs.myTableId
				_tkd(delay, function()
					if e._Unloaded or e.Settings["Auto Play_Enabled"] ~= _T then
						return
					end
					local b4 = cs.tables[b3]
					if b4 and b4.status == "playing" and b4.turn == cs.myColor and (b4.ply or 0) == bY then
						bX(b3, b1)
					end
				end)
			end
			e.OnChessTableState = function(bY, bZ)
				if bY ~= cs.myTableId or type(bZ) ~= "table" then
					return
				end
				if e.Settings["Match Actions_Enabled"] == _F then
					return
				end
				if bZ.status == "over" and e.Settings["Match Actions_Auto Accept Rematch"] == _T then
					_tkd(0.6, function()
						if cs.myTableId == bY then
							bQ:FireServer(bY)
						end
					end)
				elseif bZ.mode == "vote" and e.Settings["Match Actions_Auto Vote Time Control"] == _T then
					local tc = e.Settings["Match Actions_VoteTC"] or "blitz5"
					_tkd(0.3, function()
						if cs.myTableId == bY then
							bR:FireServer(bY, tc, _F)
						end
					end)
				end
			end
			function e.SolveDailyPuzzle()
				if not bN then
					return
				end
				local bY, bZ = _pc(function()
					return require(bN:WaitForChild("Puzzles", 5))
				end)
				if not bY or type(bZ) ~= "table" or type(bZ.load) ~= "function" then
					ad("Puzzle Solver", "Executor does not support ModuleScript require().", "warning")
					return
				end
				local b0 = workspace:GetAttribute("PuzzleFEN")
				if not b0 then
					ad("Puzzle Solver", "No active PuzzleFEN found.", "warning")
					return
				end
				local b1 = bZ.load(b0)
				local b2 = 1
				local b3 = _tn(e.Settings["Puzzle Auto-Solver_Step Delay (s)"]) or 0.6
				ad("Puzzle Solver", "Solving daily puzzle...", "info")
				for _ = 1, 10 do
					if e._Unloaded then
						break
					end
					local b4 = e.RunChessSearch(b1, 5, 2.0, _T, nil)
					if not b4 then
						break
					end
					local b5 = b4.promo or nil
					local b6 = bM.findLegal(b1, b4.from, b4.to, b5)
					if b6 then
						bM.play(b1, b6)
					end
					local ok, b7 = _pc(function()
						return table.pack(bV:InvokeServer("move", b2, b4.from, b4.to, b5))
					end)
					if not ok or not b7[1] then
						ad("Puzzle Solver", "Server rejected move at step " .. _ts(b2), "warning")
						break
					end
					local b8 = b7[2] or {}
					if b8.done then
						ad("Puzzle Solver", "Puzzle solved!", "success")
						break
					elseif b8.reply then
						_tkw(b3)
						local rf, rt, rp = bZ.move(b8.reply)
						local b9 = bM.findLegal(b1, rf, rt, rp)
						if b9 then
							bM.play(b1, b9)
						end
						b2 = b2 + 1
					else
						break
					end
					_tkw(b3)
				end
			end
		end
		function e.InitChessUtilities()
			local bM = C:FindFirstChild("ChessShared")
			local bN = C:FindFirstChild("ChessRemotes")
			if not bN then
				return
			end
			local bO = bN:FindFirstChild("FairPlay")
			local bP = bN:FindFirstChild("ChooseMode")
			local bQ = bN:FindFirstChild("Perks")
			local bR = bN:FindFirstChild("RedeemCode")
			e._SafeHookNamecall(function(bT, self, ...)
				local bU = getnamecallmethod()
				if bU == "FireServer" and self == bO then
					if
						e.Settings["FairPlay Blur Blocker_Enabled"] ~= _F
						and e.Settings["FairPlay Blur Blocker_Block Window Blur Telemetry"] ~= _F
					then
						local bV = _sl(1, ...)
						if bV == "blur" or bV == "focus" then
							return nil
						end
					end
				end
				return bT(self, ...)
			end)
			function e.JoinFreeTable()
				local cs = e.ChessState
				local bT = workspace:FindFirstChild("ChessTables")
				if not bT then
					return
				end
				local bU = E and E.Character and E.Character:FindFirstChild("HumanoidRootPart")
				if not bU then
					return
				end
				for _, m in _ip(bT:GetChildren()) do
					local bV = m:GetAttribute("TableId")
					local st = bV and cs and cs.tables[bV]
					if
						not st
						or (not st.white and not st.black)
						or (st.status ~= "playing" and (not st.white or not st.black))
					then
						local bW = m:FindFirstChildWhichIsA("Seat", _T)
						if bW then
							bU.CFrame = bW.CFrame + _vn(0, 2, 0)
							ad("Tables", "Teleported to free table " .. _ts(bV), "success")
							return
						end
					end
				end
				ad("Tables", "No open tables found right now.", "warning")
			end
			function e.StartBotMatch()
				local cs = e.ChessState
				if not cs or not cs.myTableId or not bP then
					ad("Bot Match", "Sit at a table first.", "warning")
					return
				end
				local bT = e.Settings["Quick Match & Rewards_Bot"] or "Grandmaster Gus"
				local bU = 6
				if bM then
					local ok, bV = _pc(require, bM:FindFirstChild("ChessAI"))
					if ok and bV and bV.Bots then
						for _, b in _ip(bV.Bots) do
							if b.name == bT then
								bU = b.id
								break
							end
						end
					end
				end
				local tc = e.Settings["Match Actions_VoteTC"] or "blitz5"
				bP:FireServer(cs.myTableId, "bot", bU, tc)
				ad("Bot Match", "Started match vs " .. _ts(bT), "success")
			end
			function e.ClaimDailyReward()
				if not bQ then
					return
				end
				local ok, bT = _pc(function()
					return bQ:InvokeServer("daily")
				end)
				if ok then
					ad("Rewards", "Daily reward request sent!", "success")
				else
					ad("Rewards", "Failed to claim daily reward.", "warning")
				end
			end
			local bT = { "DELAY1", "BOBBYFISCHER", "MAGMA", "CHESSBLOX" }
			function e.RedeemChessCode(bU)
				if not bR or type(bU) ~= "string" or bU:match("^%s*$") then
					ad("Redeem", "Enter a valid promo code first.", "warning")
					return
				end
				local ok, bV, bW = _pc(function()
					return bR:InvokeServer(bU)
				end)
				if ok then
					ad(
						"Redeem",
						_ts(bU) .. ": " .. _ts(bW or (bV and "Redeemed" or "Invalid/Used")),
						bV and "success" or "info"
					)
				end
			end
			function e.RedeemAllKnownCodes(bU)
				if not bR then
					return
				end
				local bV = 0
				for _, bW in _ip(bT) do
					if e._Unloaded then
						break
					end
					local ok, bX, bY = _pc(function()
						return bR:InvokeServer(bW)
					end)
					if ok and bX then
						bV = bV + 1
						if not bU then
							ad("Codes", "Redeemed " .. bW .. ": " .. _ts(bY or "OK"), "success")
						end
					end
					_tkw(0.25)
				end
				if not bU or bV > 0 then
					ad("Codes", _sf("Checked %d codes (%d redeemed).", #bT, bV), bV > 0 and "success" or "info")
				end
			end
			if e.Settings["Auto Redeem Codes_Enabled"] ~= _F then
				_tkd(1.5, function()
					if not e._Unloaded and e.Settings["Auto Redeem Codes_Enabled"] ~= _F then
						e.RedeemAllKnownCodes(_T)
					end
				end)
			end
		end
		local bM = e.Unload
		e.Unload = function(...)
			if e._ChessCleanupVisuals then
				_pc(e._ChessCleanupVisuals)
			end
			if bM then
				return bM(...)
			end
		end
		bx("Dashboard")
		local function bN(fn)
			if type(fn) == "function" then
				local ok, bO = _pc(fn)
				if not ok then
					warn("[katalyst] Init error:", bO)
				end
			end
		end
		bN(e.LoadSavedKey)
		bN(e.InitEnvironmentOverrides)
		bN(e.InitPerformanceOptimization)
		bN(e.InitChessCore)
		bN(e.InitChessVisuals)
		bN(e.InitChessAutoPlay)
		bN(e.InitChessUtilities)
		print("[katalyst] ChessBlox Loaded")
		return e
	end
end
