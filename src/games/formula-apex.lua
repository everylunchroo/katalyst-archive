return function()
	return function(CTX)
		if not game:IsLoaded() then
			_pc(function()
				game.Loaded:Wait()
			end)
			local j = os.clock() + 30
			while not game:IsLoaded() and os.clock() < j do
				_tkw(0.1)
			end
		end
		if _G.Hypnosis_Cleanup then
			_pc(_G.Hypnosis_Cleanup)
		end
		local j = {}
		j._Unloaded = _F
		j._Teleporting = _F
		j.DefaultSettings = {}
		j.Connections = {}
		j.RegisteredKeybinds = {}
		j.RegisteredModules = {}
		j.TabPages = {}
		j.TabButtons = {}
		j.CurrentTab = "Dashboard"
		function j._SafeHookNamecall(q)
			if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
				return _F, nil
			end
			local u = nil
			local function z(self, ...)
				if checkcaller and checkcaller() then
					return u(self, ...)
				end
				if j._Unloaded or j._Teleporting then
					return u(self, ...)
				end
				return q(u, self, ...)
			end
			local A = z
			if type(newcclosure) == "function" then
				local B, C = _pc(newcclosure, z)
				if B and type(C) == "function" then
					A = C
				end
			end
			local B = _pc(function()
				u = hookmetamethod(game, "__namecall", A)
			end)
			if B and type(u) == "function" then
				return _T, u
			end
			return _F, nil
		end
		local q = game:GetService("Players")
		local u = game:GetService("RunService")
		local z = game:GetService("UserInputService")
		local A = game:GetService("TweenService")
		local B = game:GetService("CoreGui")
		local C = game:GetService("GuiService")
		local D = game:GetService("Lighting")
		local E = game:GetService("ReplicatedStorage")
		local F = game:GetService("CollectionService")
		local G = q.LocalPlayer
		if not G then
			local H = os.clock() + 10
			while not q.LocalPlayer and os.clock() < H do
				_tkw(0.05)
			end
			G = q.LocalPlayer
		end
		do
			local H = _F
			if G then
				if not G:FindFirstChildOfClass("PlayerGui") then
					H = _T
					_pc(function()
						G:WaitForChild("PlayerGui", 15)
					end)
				end
				local ps = G:FindFirstChildOfClass("PlayerScripts")
				if not ps then
					H = _T
					_pc(function()
						ps = G:WaitForChild("PlayerScripts", 15)
					end)
				end
				if ps and not ps:FindFirstChild("PlayerModule") then
					H = _T
					local I = os.clock() + 8
					while not ps:FindFirstChild("PlayerModule") and os.clock() < I do
						if j._Unloaded then
							break
						end
						_tkw(0.1)
					end
				end
			end
			if not workspace.CurrentCamera then
				H = _T
				local I = os.clock() + 8
				while not workspace.CurrentCamera and os.clock() < I do
					_tkw(0.1)
				end
			end
			if H then
				_tkw(0.15)
			end
		end
		function j.PrepareForTeleport()
			if j._Teleporting then
				return
			end
			j._Teleporting = _T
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
			if j.CleanupDesyncAndLag then
				_pc(j.CleanupDesyncAndLag)
			end
			if j.CleanupKillerThirdPerson then
				_pc(j.CleanupKillerThirdPerson)
			end
			if j.ResetGuiChanger then
				_pc(j.ResetGuiChanger)
			end
			if j.CleanupNameSpoofer then
				_pc(j.CleanupNameSpoofer)
			end
			if j.CleanupLocomotion then
				_pc(j.CleanupLocomotion)
			end
			if j.CleanupMoonwalk then
				_pc(j.CleanupMoonwalk)
			end
			if j.MapConnections then
				for _, H in _ip(j.MapConnections) do
					_pc(function()
						H:Disconnect()
					end)
				end
				table.clear(j.MapConnections)
			end
			if j.Connections then
				for _, H in _ip(j.Connections) do
					_pc(function()
						H:Disconnect()
					end)
				end
				table.clear(j.Connections)
			end
			if j.TagPool then
				for _, H in _pr(j.TagPool) do
					if H.Highlight then
						_pc(function()
							H.Highlight.Adornee = nil
							H.Highlight.Enabled = _F
							H.Highlight:Destroy()
						end)
					end
					if H.Label then
						_pc(function()
							H.Label:Destroy()
						end)
					end
				end
				table.clear(j.TagPool)
			end
			local H = {
				j.EspContainer,
				j.OverlaysContainer,
				j.DodgeRing,
				j.ParryRing,
				j.CureTrajectoryContainer,
				j.AbyssalTrajectoryContainer,
				j.HiddenTrajectoryContainer,
				j.VeilFOVCircle,
				j.VeilCrossIndicator,
				j.VeilTrajectoryContainer,
				j.VeilTrailHolder,
				j.GuiChangerContainer,
				j.MobileKeybindsContainer,
				j.ScreenGui,
			}
			for i = 1, #H do
				local c = H[i]
				if c then
					_pc(function()
						c:Destroy()
					end)
				end
			end
			_pc(function()
				local I = game:GetService("UserInputService")
				I.MouseBehavior = Enum.MouseBehavior.Default
				I.MouseIconEnabled = _T
			end)
		end
		function j.Unload()
			if j._Unloaded then
				return
			end
			j._Unloaded = _T
			j._Teleporting = _T
			_pc(function()
				u:UnbindFromRenderStep("Katalyst_CameraStiffness")
				u:UnbindFromRenderStep("Katalyst_EnvCamera")
				u:UnbindFromRenderStep("Katalyst_EspRender")
				u:UnbindFromRenderStep("Katalyst_AspectRatio")
				u:UnbindFromRenderStep("Katalyst_MouseSyncPre")
				u:UnbindFromRenderStep("Katalyst_MouseSync")
				u:UnbindFromRenderStep("Katalyst_DesyncPreCameraRestore")
				u:UnbindFromRenderStep("Katalyst_KillerCameraEnforce")
				u:UnbindFromRenderStep("Katalyst_KillerVisibility")
			end)
			_pc(function()
				if j.RestoreEnvironment then
					j.RestoreEnvironment()
				end
				if j.RestorePerformance then
					j.RestorePerformance()
				end
				if j.RestoreCharacter then
					j.RestoreCharacter()
				end
				if j.CleanupMoonwalk then
					j.CleanupMoonwalk()
				end
			end)
			if j.MapConnections then
				for _, H in _ip(j.MapConnections) do
					_pc(function()
						H:Disconnect()
					end)
				end
				table.clear(j.MapConnections)
			end
			if j.Connections then
				for _, H in _ip(j.Connections) do
					_pc(function()
						H:Disconnect()
					end)
				end
				table.clear(j.Connections)
			end
			if j.TagPool then
				for _, H in _pr(j.TagPool) do
					if H.Highlight then
						_pc(function()
							H.Highlight.Adornee = nil
							H.Highlight:Destroy()
						end)
					end
					if H.Label then
						_pc(function()
							H.Label:Destroy()
						end)
					end
				end
				table.clear(j.TagPool)
			end
			if j.EspContainer and j.EspContainer.Parent then
				_pc(function()
					j.EspContainer:Destroy()
				end)
			end
			if j.OverlaysContainer and j.OverlaysContainer.Parent then
				_pc(function()
					j.OverlaysContainer:Destroy()
				end)
			end
			if j.MobileButton and j.MobileButton.Parent then
				_pc(function()
					j.MobileButton:Destroy()
				end)
			end
			if j.MobileKeybindsContainer and j.MobileKeybindsContainer.Parent then
				_pc(function()
					j.MobileKeybindsContainer:Destroy()
				end)
			end
			if j.DodgeRing and j.DodgeRing.Parent then
				_pc(function()
					j.DodgeRing:Destroy()
				end)
			end
			if j.ParryOverlay and j.ParryOverlay.Parent then
				_pc(function()
					j.ParryOverlay:Destroy()
				end)
			end
			if j.ParryOverlayKeybinds and j.ParryOverlayKeybinds.Parent then
				_pc(function()
					j.ParryOverlayKeybinds:Destroy()
				end)
			end
			if j.FlowstateOverlay and j.FlowstateOverlay.Parent then
				_pc(function()
					j.FlowstateOverlay:Destroy()
				end)
			end
			if j.FlowstateOverlayKeybinds and j.FlowstateOverlayKeybinds.Parent then
				_pc(function()
					j.FlowstateOverlayKeybinds:Destroy()
				end)
			end
			if j.CureTrajectoryContainer and j.CureTrajectoryContainer.Parent then
				_pc(function()
					j.CureTrajectoryContainer:Destroy()
				end)
			end
			if j.AbyssalTrajectoryContainer and j.AbyssalTrajectoryContainer.Parent then
				_pc(function()
					j.AbyssalTrajectoryContainer:Destroy()
				end)
			end
			if j.HiddenTrajectoryContainer and j.HiddenTrajectoryContainer.Parent then
				_pc(function()
					j.HiddenTrajectoryContainer:Destroy()
				end)
			end
			if j.ParryRing and j.ParryRing.Parent then
				_pc(function()
					j.ParryRing:Destroy()
				end)
			end
			if j.VeilFOVCircle and j.VeilFOVCircle.Parent then
				_pc(function()
					j.VeilFOVCircle:Destroy()
				end)
			end
			if j.VeilCrossIndicator and j.VeilCrossIndicator.Parent then
				_pc(function()
					j.VeilCrossIndicator:Destroy()
				end)
			end
			if j.VeilTrajectoryContainer and j.VeilTrajectoryContainer.Parent then
				_pc(function()
					j.VeilTrajectoryContainer:Destroy()
				end)
			end
			if j.VeilTrailHolder and j.VeilTrailHolder.Parent then
				_pc(function()
					j.VeilTrailHolder:Destroy()
				end)
			end
			if j.ScreenGui and j.ScreenGui.Parent then
				_pc(function()
					j.ScreenGui:Destroy()
				end)
			end
			if j.GuiChangerContainer and j.GuiChangerContainer.Parent then
				_pc(function()
					j.GuiChangerContainer:Destroy()
				end)
			end
			if j.ResetGuiChanger then
				_pc(function()
					j.ResetGuiChanger()
				end)
			end
			if j.CleanupDesyncAndLag then
				_pc(function()
					j.CleanupDesyncAndLag()
				end)
			end
			if j.CleanupKillerThirdPerson then
				_pc(function()
					j.CleanupKillerThirdPerson()
				end)
			end
			if j.CleanupNameSpoofer then
				_pc(function()
					j.CleanupNameSpoofer()
				end)
			end
			_pc(function()
				u:UnbindFromRenderStep("Katalyst_CameraStiffness")
			end)
			_pc(function()
				u:UnbindFromRenderStep("Katalyst_MouseSyncPre")
			end)
			_pc(function()
				u:UnbindFromRenderStep("Katalyst_MouseSync")
			end)
			if j.RestoreEnvironment then
				_pc(function()
					j.RestoreEnvironment()
				end)
			end
			_pc(function()
				z.MouseBehavior = Enum.MouseBehavior.Default
				z.MouseIconEnabled = _T
			end)
			if _G.Hypnosis_Cleanup then
				_G.Hypnosis_Cleanup = nil
			end
			print("[katalyst] Unloaded")
		end
		_G.Hypnosis_Cleanup = function()
			j.Unload()
		end
		local H = game:GetService("Players")
		local q = game:GetService("RunService")
		local u = game:GetService("UserInputService")
		local z = game:GetService("TweenService")
		local A = game:GetService("CoreGui")
		local B = game:GetService("Lighting")
		local D = game:GetService("ReplicatedStorage")
		local E = game:GetService("CollectionService")
		local F = H.LocalPlayer
		do
			_pc(function()
				if F then
					F.OnTeleport:Connect(function(G)
						if
							G == Enum.TeleportState.Started
							or G == Enum.TeleportState.InProgress
							or G == Enum.TeleportState.RequestedFromServer
						then
							j.PrepareForTeleport()
						end
					end)
				end
			end)
			_pc(function()
				local ts = game:GetService("TeleportService")
				ts.LocalPlayerArrivedFromTeleport:Connect(function()
					j.PrepareForTeleport()
				end)
			end)
			_pc(function()
				game.Close:Connect(function()
					j.PrepareForTeleport()
				end)
			end)
		end
		local function G(I)
			return _ts(I)
		end
		local function I(J, K, L, M, N)
			local O = z:Create(J, _tw(L or 0.12, M or Enum.EasingStyle.Quad, N or Enum.EasingDirection.Out), K)
			O:Play()
			return O
		end
		local function J()
			local K = (syn and syn.identify_executor) or identify_executor or identifyexecutor or getexecutorname
			if K then
				local ok, L = _pc(K)
				if ok and L and L ~= "" then
					return _ts(L)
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
		local K = workspace.CurrentCamera
		local L = K and K.ViewportSize or _v2(1280, 720)
		local function M()
			return u.TouchEnabled and not u.KeyboardEnabled
		end
		local N = M()
		_pc(function()
			_tin(
				j.Connections,
				workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
					if workspace.CurrentCamera then
						K = workspace.CurrentCamera
					end
				end)
			)
		end)
		local O = 530
		local P = 360
		local Q = 44
		if N or L.X < 600 then
			O = _mc(L.X - 20, 310, 480)
			P = _mc(L.Y - 24, 250, 340)
			Q = 40
		end
		local R = {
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
		local S = {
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
		local T = {
			Preset = "Obsidian",
			WindowBg = S["Obsidian"].WindowBg,
			SidebarBg = S["Obsidian"].SidebarBg,
			ButtonBg = S["Obsidian"].ButtonBg,
			Border = S["Obsidian"].Border,
			Accent = S["Obsidian"].Accent,
			TextMain = S["Obsidian"].TextMain,
			TextDim = S["Obsidian"].TextDim,
		}
		local U = { Buttons = 1.0, Toggles = 1.0 }
		local V = {}
		local W = {}
		local X = { button = {}, toggle = {} }
		local function Y()
			local w = T.WindowBg
			local s = T.SidebarBg
			local b = T.ButtonBg
			local bd = T.Border
			local ac = T.Accent
			local tm = T.TextMain
			local td = T.TextDim
			R.WindowBg = w
			R.SidebarBg = s
			R.ModuleBg = s:Lerp(tm, 0.02)
			R.ButtonBg = b
			R.HoverBg = b:Lerp(ac, 0.14)
			R.Divider = s:Lerp(bd, 0.65)
			R.Border = bd
			R.BorderActive = bd:Lerp(ac, 0.25)
			R.Accent = ac
			R.TextActive = tm
			R.ButtonText = tm:Lerp(td, 0.25)
			R.TextDim = td
			R.TextMuted = td:Lerp(s, 0.08)
			R.KeybindText = td:Lerp(s, 0.35)
			R.TabActive = ac
			R.TabHover = td:Lerp(ac, 0.55)
			R.TabDim = td:Lerp(s, 0.25)
			R.TrackBg = s:Lerp(bd, 0.85)
			R.TrackFill = ac:Lerp(b, 0.15)
			R.ThumbWhite = ac
			R.PopupBg = s:Lerp(w, 0.25)
			R.PopupBorder = R.BorderActive
			R.InputBg = b:Lerp(w, 0.15)
		end
		local function Z(aa, ab, ad)
			if not aa then
				return
			end
			_tin(V, { inst = aa, prop = ab, token = ad })
			local ae = R[ad]
			if ae then
				aa[ab] = ae
			end
		end
		local function aa(fn)
			if type(fn) ~= "function" then
				return
			end
			_tin(W, fn)
			_pc(fn)
		end
		function j.RefreshTheme()
			Y()
			local ab = {}
			for i = 1, #V do
				local ad = V[i]
				local ae = ad.inst
				if ae and ae.Parent then
					local af = R[ad.token]
					if af then
						_pc(function()
							ae[ad.prop] = af
						end)
					end
					_tin(ab, ad)
				end
			end
			V = ab
			for i = 1, #W do
				_pc(W[i])
			end
		end
		local function ab(ad, fn)
			local ae = X[ad]
			if not ae or type(fn) ~= "function" then
				return
			end
			_tin(ae, fn)
			local af = (ad == "button") and U.Buttons or U.Toggles
			_pc(fn, af)
		end
		function j.SetButtonScale(ad)
			local ae = _mc(_tn(ad) or 1.0, 0.85, 2.00)
			ae = _mf(ae * 100 + 0.5) / 100
			U.Buttons = ae
			local af = X.button
			for i = 1, #af do
				_pc(af[i], ae)
			end
		end
		function j.SetToggleScale(ad)
			local ae = _mc(_tn(ad) or 1.0, 0.85, 2.00)
			ae = _mf(ae * 100 + 0.5) / 100
			U.Toggles = ae
			local af = X.toggle
			for i = 1, #af do
				_pc(af[i], ae)
			end
		end
		j.ThemePresets = S
		j.ThemeState = T
		j.ScaleState = U
		j.ThemeBind = Z
		j.ThemeHook = aa
		j.ScaleHook = ab
		Y()
		local ad = _iw("ScreenGui")
		ad.Name = "KatalystV5Gui"
		ad.ResetOnSpawn = _F
		ad.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		ad.DisplayOrder = 999999
		ad.IgnoreGuiInset = _T
		if _tf(gethui) == "function" then
			_pc(function()
				local _ = nil
				ad.Enabled = _F
				local ae = gethui()
			end)
		end
		if not ad.Parent then
			_pc(function()
				local _ = nil
				ad.Enabled = _F
				local ae = A
			end)
		end
		if not ad.Parent then
			local pg = (F and (F:FindFirstChildOfClass("PlayerGui") or F:WaitForChild("PlayerGui", 15)))
			if pg then
				_pc(function()
					local _ = nil
					ad.Enabled = _F
					local ae = pg
				end)
			end
		end
		j.ScreenGui = ad
		do
			local hud = { KatalystRaceTelemetryHUD = _T }
			local function kh(c)
				if hud[c.Name] or not c:IsA("GuiObject") then
					return
				end
				c.Visible = _F
				c:GetPropertyChangedSignal("Visible"):Connect(function()
					if c.Visible then
						c.Visible = _F
					end
				end)
			end
			for _, c in _ip(ad:GetChildren()) do
				kh(c)
			end
			ad.ChildAdded:Connect(kh)
			ad.Enabled = _T
			_pc(function()
				ad.Parent = gethui and gethui() or game:GetService("CoreGui")
			end)
			if not ad.Parent then
				ad.Parent = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui")
			end
		end
		local ae
		do
			local af = nil
			_pc(function()
				af = game:GetService("TextService")
			end)
			local ag = {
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
			local function ah()
				local ai = workspace.CurrentCamera or K
				local vp = ai and ai.ViewportSize or L or _v2(1280, 720)
				local aj = M() or vp.X < 640
				local ak = aj and _mc(_mf(vp.X - 32), 228, 272) or 284
				local settings = j.Settings or {}
				local al = _ts(settings["Notifications_Placement"] or "Bottom Right")
				local ox = _tn(settings["Notifications_OffsetX"]) or 0
				local oy = _tn(settings["Notifications_OffsetY"]) or 0
				local am = settings["Notifications_CustomAnchor"]
				if al == "Custom" and type(am) == "table" then
					local ax = _tn(am.AlignX)
					if ax ~= 0 and ax ~= 0.5 and ax ~= 1 then
						ax = 1
					end
					local ay = (_tn(am.AlignY) == 0) and 0 or 1
					local xs = _mc(_tn(am.XScale) or 0.98, 0, 1)
					local ys = _mc(_tn(am.YScale) or 0.95, 0, 1)
					local an = (ax == 0 and Enum.HorizontalAlignment.Left)
						or (ax == 1 and Enum.HorizontalAlignment.Right)
						or Enum.HorizontalAlignment.Center
					local ao = (ay == 0) and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom
					local ap = (ax == 0 and "Left") or (ax == 1 and "Right") or ((ay == 0) and "Top" or "Bottom")
					return ak, _v2(ax, ay), _un(xs, ox, ys, oy), an, ao, ap, vp
				end
				local an = ag[al] or ag["Bottom Right"]
				local ao = an.my
				if an.ay == 1 and aj then
					ao = -84
				end
				local ap = _un(an.sx, an.mx + ox, an.sy, ao + oy)
				return ak, _v2(an.ax, an.ay), ap, an.hAlign, an.vAlign, an.slide, vp
			end
			local ai = _iw("Frame")
			ai.Name = "KatalystNotifContainer"
			ai.AnchorPoint = _v2(1, 1)
			ai.Size = _un(0, 284, 0, 440)
			ai.Position = _un(1, -18, 1, -30)
			ai.BackgroundTransparency = 1
			ai.BorderSizePixel = 0
			ai.ZIndex = 200
			ai.Parent = ad
			local aj = _iw("UIListLayout", ai)
			aj.VerticalAlignment = Enum.VerticalAlignment.Bottom
			aj.HorizontalAlignment = Enum.HorizontalAlignment.Right
			aj.Padding = UDim.new(0, 8)
			aj.SortOrder = Enum.SortOrder.LayoutOrder
			local ak = "Right"
			local al = nil
			j.ComputeNotifLayoutMetrics = ah
			function j.SetNotifDragPreviewSync(fn)
				al = fn
			end
			local function am()
				if not ai or not ai.Parent then
					return
				end
				local w, an, ao, ap, aq, ar = ah()
				ak = ar
				ai.AnchorPoint = an
				ai.Size = _un(0, w, 0, 440)
				ai.Position = ao
				aj.HorizontalAlignment = ap
				aj.VerticalAlignment = aq
				if al then
					al()
				end
			end
			am()
			do
				local an = nil
				local function ao()
					if an then
						_pc(function()
							an:Disconnect()
						end)
						an = nil
					end
					local ap = workspace.CurrentCamera
					if ap then
						an = ap:GetPropertyChangedSignal("ViewportSize"):Connect(am)
						_tin(j.Connections, an)
					end
				end
				ao()
				_tin(
					j.Connections,
					workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
						am()
						ao()
					end)
				)
			end
			local an = {}
			local ao = 0
			local function ap()
				if j._Unloaded then
					return _F
				end
				local settings = j.Settings or {}
				if settings["Notifications_Enabled"] == _F then
					return _F
				end
				if settings["Notifications_OnlyWhenMenuOpen"] == _T and j.MainFrame and not j.MainFrame.Visible then
					return _F
				end
				return _T
			end
			local function aq()
				for i = #an, 1, -1 do
					local ar = an[i]
					if ar and ar.Dismiss then
						_pc(ar.Dismiss, _T)
					elseif ar and ar.Frame and ar.Frame.Parent then
						_pc(function()
							ar.Frame:Destroy()
						end)
						_trm(an, i)
					end
				end
			end
			local function ar()
				local as = ap()
				if ai and ai.Parent then
					ai.Visible = as
				end
				local settings = j.Settings or {}
				if settings["Notifications_Enabled"] == _F then
					aq()
				end
				return as
			end
			j.SyncNotificationVisibility = ar
			local function as()
				local settings = j.Settings or {}
				local at = _mc((_tn(settings["Notifications_Transparency"]) or 5) / 100, 0, 0.85)
				local au = _mc(at + 0.17, 0.12, 0.90)
				local aw = _mc(at, 0.05, 0.75)
				local az = _mc(at * 0.45, 0, 0.65)
				local aA = _mc(at * 0.50 + 0.06, 0.06, 0.72)
				local aB = (settings["Notifications_ShowProgress"] ~= _F)
				return at, au, aw, az, aA, aB
			end
			local function at()
				if ak == "Left" then
					return _un(0.5, -22, 0.5, 0), _un(0.5, -18, 0.5, 0)
				elseif ak == "Top" then
					return _un(0.5, 0, 0.5, -14), _un(0.5, 0, 0.5, -12)
				elseif ak == "Bottom" then
					return _un(0.5, 0, 0.5, 14), _un(0.5, 0, 0.5, 12)
				end
				return _un(0.5, 22, 0.5, 0), _un(0.5, 18, 0.5, 0)
			end
			local au = { success = _cr(74, 222, 128), warning = _cr(245, 178, 66), error = _cr(239, 92, 102) }
			local function aw(az)
				local t = _slw(_ts(az or "info"))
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
			local function az(aA, aB, aC, aD)
				local aE = aC
				local aF = aB
				if aE == nil and type(aF) == "string" then
					local aG = _slw(aF)
					if
						aG == "info"
						or aG == "success"
						or aG == "warning"
						or aG == "warn"
						or aG == "error"
						or aG == "err"
					then
						aE = aG
						aF = _ts(aA or "")
						aA = "Status"
					end
				end
				local aG = _ts((aA ~= nil and aA ~= "") and aA or "Notification")
				local aH = _ts(aF or "")
				local aI = aw(aE)
				local settings = j.Settings or {}
				local aJ = _tn(settings["Notifications_Duration"])
				local aK = _mc(_tn(aD) or aJ or 3.2, 0.8, 15.0)
				return aG, aH, aI, aK
			end
			local function aA(aB)
				local aC = au[aB] or R.Accent
				local bg = R.WindowBg:Lerp(R.ModuleBg, 0.55)
				local aD = R.Border:Lerp(aC, aB == "info" and 0.30 or 0.38)
				local aE = R.TextDim:Lerp(R.TextActive, 0.34)
				return bg, aD, aC, aE
			end
			local function aB(aC, aD)
				if aC == "" then
					return 0
				end
				if af then
					local ok, aE = _pc(function()
						return af:GetTextSize(aC, 10, Enum.Font.GothamMedium, _v2(aD, 160))
					end)
					if ok and aE then
						return _mc(math.ceil(aE.Y) + 2, 14, 72)
					end
				end
				local aE = _mx(18, _mf(aD / 5.4))
				local aF = _mx(1, math.ceil(#aC / aE))
				return _mc(aF * 14, 14, 72)
			end
			aa(function()
				for i = 1, #an do
					local aC = an[i]
					if aC and aC.ApplyTheme then
						_pc(aC.ApplyTheme)
					end
				end
			end)
			function j.SyncNotificationSettings(aC)
				am()
				if aC then
					ar()
				end
				local settings = j.Settings or {}
				local aD = _mc(_mf((_tn(settings["Notifications_MaxVisible"]) or 4) + 0.5), 1, 8)
				while #an > aD do
					local aE = _trm(an, 1)
					if aE and aE.Dismiss then
						_pc(aE.Dismiss, _T)
					elseif aE and aE.Frame and aE.Frame.Parent then
						_pc(function()
							aE.Frame:Destroy()
						end)
					end
				end
				for i = 1, #an do
					local aE = an[i]
					if aE and aE.ApplyAppearance then
						_pc(aE.ApplyAppearance)
					end
				end
			end
			ae = function(aC, aD, aE, aF, aG)
				if not ar() then
					return
				end
				local aH, aI, aJ, aK = az(aC, aD, aE, aF)
				am()
				if aG ~= nil then
					for i = #an, 1, -1 do
						local aL = an[i]
						if aL and aL.Tag == aG then
							if aL.Dismiss then
								_pc(aL.Dismiss, _T)
							else
								_trm(an, i)
							end
						end
					end
				end
				local settings = j.Settings or {}
				local aL = _mc(_mf((_tn(settings["Notifications_MaxVisible"]) or 4) + 0.5), 1, 8)
				while #an >= aL do
					local aM = _trm(an, 1)
					if aM and aM.Dismiss then
						aM.Dismiss(_T)
					elseif aM and aM.Frame and aM.Frame.Parent then
						_pc(function()
							aM.Frame:Destroy()
						end)
					end
				end
				ao = ao + 1
				j._NotifCount = (j._NotifCount or 0) + 1
				local aM = ai.Size.X.Offset
				local aN = (aI ~= "")
				local aO = _mx(120, aM - 44)
				local aP = aN and aB(aI, aO) or 0
				local aQ = aN and (39 + aP) or 34
				local aR, aS, aT, aU = aA(aJ)
				local aV, aW = at()
				local aX, aY, aZ, a0, a1, a2 = as()
				local a3 = _iw("Frame")
				a3.Name = "ToastSlot"
				a3.LayoutOrder = ao
				a3.Size = _un(1, 0, 0, aQ)
				a3.BackgroundTransparency = 1
				a3.BorderSizePixel = 0
				a3.ClipsDescendants = _F
				a3.ZIndex = 201
				a3.Parent = ai
				local a4 = _iw("Frame", a3)
				a4.Name = "ToastCard"
				a4.AnchorPoint = _v2(0.5, 0.5)
				a4.Size = _un(1, 0, 1, 0)
				a4.Position = aV
				a4.BackgroundColor3 = aR
				a4.BackgroundTransparency = 1
				a4.BorderSizePixel = 0
				a4.ZIndex = 202
				local a5 = _iw("UIScale", a4)
				a5.Scale = 0.96
				local a6 = _iw("UICorner", a4)
				a6.CornerRadius = UDim.new(0, 7)
				local a7 = _iw("UIStroke", a4)
				a7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				a7.Color = aS
				a7.Thickness = 1
				a7.Transparency = 1
				local a8 = _iw("Frame", a4)
				a8.Name = "AccentBar"
				a8.AnchorPoint = _v2(0, 0.5)
				a8.Size = _un(0, 3, 1, -18)
				a8.Position = _un(0, 9, 0.5, -1)
				a8.BackgroundColor3 = aT
				a8.BackgroundTransparency = 1
				a8.BorderSizePixel = 0
				a8.ZIndex = 203
				local a9 = _iw("UICorner", a8)
				a9.CornerRadius = UDim.new(1, 0)
				local a_ = _iw("TextLabel", a4)
				a_.Size = _un(1, -44, 0, 14)
				a_.Position = _un(0, 20, 0, 9)
				a_.BackgroundTransparency = 1
				a_.Font = Enum.Font.GothamBold
				a_.RichText = _F
				a_.Text = aH
				a_.TextColor3 = R.TextActive
				a_.TextTransparency = 1
				a_.TextSize = 11
				a_.TextXAlignment = Enum.TextXAlignment.Left
				a_.TextTruncate = Enum.TextTruncate.AtEnd
				a_.ZIndex = 203
				local ba = _iw("TextLabel", a4)
				ba.AnchorPoint = _v2(1, 0)
				ba.Size = _un(0, 14, 0, 14)
				ba.Position = _un(1, -9, 0, 8)
				ba.BackgroundTransparency = 1
				ba.Font = Enum.Font.GothamMedium
				ba.RichText = _F
				ba.Text = "×"
				ba.TextColor3 = R.TextMuted
				ba.TextTransparency = 1
				ba.TextSize = 12
				ba.ZIndex = 204
				local bb = nil
				if aN then
					bb = _iw("TextLabel", a4)
					bb.Size = _un(1, -34, 0, aP)
					bb.Position = _un(0, 20, 0, 25)
					bb.BackgroundTransparency = 1
					bb.Font = Enum.Font.GothamMedium
					bb.RichText = _F
					bb.Text = aI
					bb.TextColor3 = aU
					bb.TextTransparency = 1
					bb.TextSize = 10
					bb.TextWrapped = _T
					bb.TextXAlignment = Enum.TextXAlignment.Left
					bb.TextYAlignment = Enum.TextYAlignment.Top
					bb.ZIndex = 203
				end
				local bc = _iw("Frame", a4)
				bc.Size = _un(1, -20, 0, 2)
				bc.Position = _un(0, 10, 1, -6)
				bc.BackgroundColor3 = R.Border
				bc.BackgroundTransparency = 1
				bc.BorderSizePixel = 0
				bc.Visible = a2
				bc.ZIndex = 203
				local be = _iw("UICorner", bc)
				be.CornerRadius = UDim.new(1, 0)
				local bf = _iw("Frame", bc)
				bf.Size = _un(1, 0, 1, 0)
				bf.Position = _un(0, 0, 0, 0)
				bf.BackgroundColor3 = aT
				bf.BackgroundTransparency = 1
				bf.BorderSizePixel = 0
				bf.Visible = a2
				bf.ZIndex = 204
				local bh = _iw("UICorner", bf)
				bh.CornerRadius = UDim.new(1, 0)
				local bi = _F
				local bj = _F
				local bk = {
					Frame = a3,
					Tag = aG,
					ApplyTheme = function()
						if bi or not a3.Parent then
							return
						end
						local bl, bm, bn, bo = aA(aJ)
						a4.BackgroundColor3 = bl
						a7.Color = bj and bm:Lerp(bn, 0.35) or bm
						a8.BackgroundColor3 = bn
						a_.TextColor3 = R.TextActive
						ba.TextColor3 = bj and R.TextActive or R.TextMuted
						if bb then
							bb.TextColor3 = bo
						end
						bc.BackgroundColor3 = R.Border
						bf.BackgroundColor3 = bn
					end,
					ApplyAppearance = function()
						if bi or not a3.Parent then
							return
						end
						local bl, bm, bn, bo, bp, bq = as()
						a4.BackgroundTransparency = bl
						a7.Transparency = bj and 0.05 or bm
						a8.BackgroundTransparency = bn
						a_.TextTransparency = bo
						ba.TextTransparency = _mc(bo + 0.40, 0.40, 0.78)
						if bb then
							bb.TextTransparency = bp
						end
						bc.Visible = bq
						bf.Visible = bq
						bc.BackgroundTransparency = _mc(bl + 0.50, 0.45, 0.92)
						bf.BackgroundTransparency = _mc(bn + 0.10, 0.15, 0.85)
					end,
				}
				local function bl(bm)
					if bi then
						return
					end
					bi = _T
					for i = #an, 1, -1 do
						if an[i] == bk then
							_trm(an, i)
							break
						end
					end
					if bm or not a3.Parent then
						_pc(function()
							a3:Destroy()
						end)
						return
					end
					local _, bn = at()
					I(
						a4,
						{ Position = bn, BackgroundTransparency = 1 },
						0.18,
						Enum.EasingStyle.Cubic,
						Enum.EasingDirection.In
					)
					I(a5, { Scale = 0.96 }, 0.18, Enum.EasingStyle.Cubic, Enum.EasingDirection.In)
					I(a7, { Transparency = 1 }, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					I(a8, { BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					I(a_, { TextTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					I(ba, { TextTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					if bb then
						I(bb, { TextTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					end
					I(bc, { BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					I(bf, { BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					_tkw(0.16)
					if a3 and a3.Parent then
						a3.ClipsDescendants = _T
						local bo =
							I(a3, { Size = _un(1, 0, 0, 0) }, 0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
						_pc(function()
							bo.Completed:Wait()
						end)
						_pc(function()
							a3:Destroy()
						end)
					end
				end
				bk.Dismiss = bl
				_tin(an, bk)
				local bm = _iw("TextButton", a4)
				bm.Size = _un(1, 0, 1, 0)
				bm.BackgroundTransparency = 1
				bm.Text = ""
				bm.ZIndex = 205
				bm.MouseEnter:Connect(function()
					if bi then
						return
					end
					bj = _T
					local _, bn, bo = aA(aJ)
					I(a7, { Color = bn:Lerp(bo, 0.35), Transparency = 0.05 }, 0.12)
					I(ba, { TextColor3 = R.TextActive, TextTransparency = 0.05 }, 0.12)
				end)
				bm.MouseLeave:Connect(function()
					if bi then
						return
					end
					bj = _F
					local _, bn = aA(aJ)
					local _, bo, _, bp = as()
					I(a7, { Color = bn, Transparency = bo }, 0.12)
					I(ba, { TextColor3 = R.TextMuted, TextTransparency = _mc(bp + 0.40, 0.40, 0.78) }, 0.12)
				end)
				bm.MouseButton1Click:Connect(function()
					_tks(bl, _F)
				end)
				I(
					a4,
					{ Position = _un(0.5, 0, 0.5, 0), BackgroundTransparency = aX },
					0.24,
					Enum.EasingStyle.Quint,
					Enum.EasingDirection.Out
				)
				I(a5, { Scale = 1.0 }, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				I(a7, { Transparency = aY }, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				I(a8, { BackgroundTransparency = aZ }, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				I(a_, { TextTransparency = a0 }, 0.20, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				I(
					ba,
					{ TextTransparency = _mc(a0 + 0.40, 0.40, 0.78) },
					0.20,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				if bb then
					I(bb, { TextTransparency = a1 }, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				end
				I(
					bc,
					{ BackgroundTransparency = _mc(aX + 0.50, 0.45, 0.92) },
					0.20,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				I(
					bf,
					{ BackgroundTransparency = _mc(aZ + 0.10, 0.15, 0.85) },
					0.20,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				I(bf, { Size = _un(0, 0, 1, 0) }, aK, Enum.EasingStyle.Linear)
				_tks(function()
					_tkw(aK)
					if not bi then
						bl(_F)
					end
				end)
			end
			function j.InvokeKeybindToggle(aC)
				if not aC or not aC.Toggle then
					return
				end
				local aD = aC.GetActive and aC.GetActive()
				local aE = j._NotifCount or 0
				aC.Toggle()
				local aF = aC.GetActive and aC.GetActive()
				local aG = j._NotifCount or 0
				local settings = j.Settings or {}
				if
					settings["Notifications_KeybindAlerts"] ~= _F
					and aD ~= nil
					and aF ~= nil
					and aD ~= aF
					and aG == aE
				then
					local aH = _ts(aC.DisplayName or aC.Name or "Feature")
					local aI = "kb:" .. _ts(aC.SettingKey or aC.Name or aH)
					local aJ = aF and "Enabled via keybind." or "Disabled via keybind."
					ae(aH, aJ, aF and "success" or "info", nil, aI)
				end
				if j.RefreshFeatureOverlays then
					_pc(j.RefreshFeatureOverlays)
				end
			end
		end
		j.Notify = ae
		j.DoSelfHeal = function()
			if j.TriggerInstantHeal then
				j.TriggerInstantHeal()
			end
		end
		local af = "katalyst"
		local ag = af .. "/License.json"
		local ah = af .. "/Config.json"
		local ai = af .. "/Configs.json"
		local function aj()
			_pc(function()
				local ak = isfolder or (syn and syn.isfolder)
				local al = makefolder or (syn and syn.makefolder)
				if al and ak and not ak(af) then
					al(af)
				elseif al and not ak then
					_pc(al, af)
				end
			end)
		end
		aj()
		j.Settings = {}
		j.Setters = {}
		j._UserModifiedSettings = j._UserModifiedSettings or {}
		j._AwaitingStartupAuth = _F
		local ak = { Active = "Default", Configs = { ["Default"] = {} }, _PendingPremiumConfigs = {}, AutoSave = _T }
		local al = {
			["Riot Shield_Enabled"] = _T,
			["Riot Shield_Enhanced Steering"] = _T,
			["Riot Shield_Rush Speed Multiplier"] = _T,
			["Riot Shield"] = _T,
			["Abysswalker_Enabled"] = _T,
			["Abysswalker_Auto Dodge"] = _T,
			["Abysswalker_Dodge Radius"] = _T,
			["Abysswalker_Visualize Radius"] = _T,
			["Abysswalker_Dodge Duration"] = _T,
			["Abysswalker_Burst Trajectory"] = _T,
			["Abysswalker_Trajectory Style"] = _T,
			["Abysswalker_Trajectory Color"] = _T,
			["Abysswalker"] = _T,
			["Veil_Enabled"] = _T,
			["Veil_Spear Silent Aim"] = _T,
			["Veil_Silent Aim FOV"] = _T,
			["Veil_Show FOV Circle"] = _T,
			["Veil_3D Spear Trajectory"] = _T,
			["Veil_Noclip Trajectory"] = _T,
			["Veil_Trajectory Color"] = _T,
			["Veil_On-Target Color"] = _T,
			["Veil"] = _T,
			["Vault Settings_Always Vault"] = _T,
			["Vault Settings_Never Block"] = _T,
			["Always Vault"] = _T,
			["Never Block"] = _T,
			["GUI Changer_Enabled"] = _T,
			["GUI Changer_Interactive Move Mode"] = _T,
			["GUI Changer_Lock Dragging"] = _T,
			["GUI Changer_HUD Scale"] = _T,
			["GUI Changer"] = _T,
		}
		function j.RefreshPremiumBadges()
			if not j._PremiumBadgeButtons then
				return
			end
			for _, am in _ip(j._PremiumBadgeButtons) do
				if am.Btn and am.Btn.Parent and am.GetText then
					_pc(function()
						am.Btn.Text = am.GetText()
					end)
				end
			end
		end
		local function am(an)
			if not an or type(an) ~= "string" then
				return _F
			end
			if al[an] then
				return _T
			end
			for ao in _pr(al) do
				if an == ao then
					return _T
				end
				if an:find(ao, 1, _T) then
					if ao == "Riot Shield" or ao == "Abysswalker" or ao == "Veil" or ao == "GUI Changer" then
						return _T
					end
					if ao == "Always Vault" or ao == "Never Block" then
						return _T
					end
				end
			end
			return _F
		end
		function j.IsFeatureAllowed(an)
			if _T then
				return _T
			end
			if not am(an) then
				return _T
			end
			return (j.IsPremium == _T)
		end
		local function an(ao, ap, aq)
			if j.DefaultSettings[ao] == nil then
				j.DefaultSettings[ao] = ap
			end
			local ar = ap
			local as = _F
			if ar == _T and not j.IsFeatureAllowed(ao) then
				ar = _F
				as = _T
			end
			j.Settings[ao] = ar
			if aq then
				j.Setters[ao] = aq
			end
			if ak.Configs[ak.Active] and ak.Configs[ak.Active][ao] ~= nil then
				local at = ak.Configs[ak.Active][ao]
				if at == _T and not j.IsFeatureAllowed(ao) then
					at = _F
				end
				j.Settings[ao] = at
				if aq then
					_pc(aq, at)
				end
			elseif as and aq then
				_pc(aq, ar)
			end
		end
		local ao = nil
		local function ap(aq, ar)
			if ar == _T and not j.IsFeatureAllowed(aq) then
				ar = _F
				ae("Premium Required", "This feature is exclusive to Premium tier users.", "warning")
			else
				j._UserModifiedSettings[aq] = _T
			end
			j.Settings[aq] = ar
			if ak.Active and ak.Configs[ak.Active] then
				ak.Configs[ak.Active][aq] = ar
				if j.IsPremium == _T and ak._PendingPremiumConfigs and ak._PendingPremiumConfigs[ak.Active] then
					ak._PendingPremiumConfigs[ak.Active][aq] = nil
				end
			end
			if j.MobileKeybindsSync then
				_pc(j.MobileKeybindsSync, aq)
			end
			if ak.AutoSave then
				if not ao then
					ao = _tkd(0.35, function()
						ao = nil
						ak.PersistToDisk()
					end)
				end
			end
		end
		function ak.PersistToDisk()
			_pc(function()
				if writefile then
					aj()
					local aq = ak.Configs
					if j._AwaitingStartupAuth and j.IsPremium ~= _T and ak._PendingPremiumConfigs then
						local ar = {}
						for as, at in _pr(ak.Configs) do
							if type(at) == "table" then
								local au = {}
								for k, v in _pr(at) do
									au[k] = v
								end
								local aw = ak._PendingPremiumConfigs[as]
								if type(aw) == "table" then
									for pk, pv in _pr(aw) do
										if pv == _T then
											au[pk] = _T
										end
									end
								end
								ar[as] = au
							else
								ar[as] = at
							end
						end
						aq = ar
					end
					local ar = { Active = ak.Active, Configs = aq }
					writefile(ai, game:GetService("HttpService"):JSONEncode(ar))
					writefile(
						ah,
						game:GetService("HttpService")
							:JSONEncode({ ActiveConfig = ak.Active, SavedAt = os.time and os.time() or tick() })
					)
				end
			end)
		end
		function ak.LoadFromDisk()
			ak._PendingPremiumConfigs = {}
			_pc(function()
				local aq = readfile or (syn and syn.readfile)
				local ar = isfile or (syn and syn.isfile)
				if aq and ar and ar(ai) then
					local as = aq(ai)
					local at = game:GetService("HttpService"):JSONDecode(as)
					if at and at.Configs and type(at.Configs) == "table" then
						ak.Configs = at.Configs
						if at.Active and ak.Configs[at.Active] then
							ak.Active = at.Active
						end
					end
				end
			end)
			for aq, ar in _pr(ak.Configs) do
				if type(ar) == "table" then
					if ar["Auto Parry_Bind"] == "E" then
						ar["Auto Parry_Bind"] = "None"
					end
					for k, v in _pr(ar) do
						if j.IsBlockedHudPosKey and j.IsBlockedHudPosKey(k) then
							ar[k] = nil
						elseif j.IsPremium ~= _T and v == _T and not j.IsFeatureAllowed(k) then
							ak._PendingPremiumConfigs[aq] = ak._PendingPremiumConfigs[aq] or {}
							ak._PendingPremiumConfigs[aq][k] = _T
							ar[k] = _F
						end
					end
				end
			end
			if not ak.Configs["Default"] then
				ak.Configs["Default"] = {}
			end
			if not ak.Configs[ak.Active] then
				ak.Active = "Default"
			end
		end
		do
			local aq = { ["UI_Pos_MobileButton"] = _T, ["UI_Pos_MainFrame"] = _T }
			j._SavedHudPositions = j._SavedHudPositions or {}
			local function ar(as)
				if _tf(as) ~= "UDim2" then
					return nil
				end
				return {
					XScale = _mf(as.X.Scale * 10000 + 0.5) / 10000,
					XOffset = _mf(as.X.Offset + 0.5),
					YScale = _mf(as.Y.Scale * 10000 + 0.5) / 10000,
					YOffset = _mf(as.Y.Offset + 0.5),
				}
			end
			local function as(at)
				if type(at) ~= "table" then
					return nil
				end
				local xs = _tn(at.XScale)
				local xo = _tn(at.XOffset)
				local ys = _tn(at.YScale)
				local yo = _tn(at.YOffset)
				if xs and xo and ys and yo then
					return _un(xs, xo, ys, yo)
				end
				return nil
			end
			local function at(au)
				if type(au) == "function" then
					local ok, aw = _pc(au)
					if ok and _tf(aw) == "UDim2" then
						return aw
					end
					return nil
				elseif _tf(au) == "UDim2" then
					return au
				end
				return nil
			end
			function j.IsBlockedHudPosKey(au)
				return type(au) == "string" and aq[au] == _T
			end
			function j.IsDynamicPosKey(au)
				if type(au) ~= "string" then
					return _F
				end
				return au:sub(-7) == "_MobPos" or au:sub(1, 7) == "UI_Pos_"
			end
			function j.RegisterSavedPosition(au, aw, az)
				if not au or aq[au] or not aw then
					return
				end
				local aA = az or aw.Position
				j._SavedHudPositions[au] = { Key = au, Frame = aw, DefaultPos = aA }
				local aB = ak.Active and ak.Configs[ak.Active]
				local aC = (aB and aB[au]) or j.Settings[au]
				local aD = as(aC)
				if aD then
					j.Settings[au] = ar(aD)
					aw.Position = aD
				end
			end
			function j.SyncHudPositionsToSettings()
				for au in _pr(aq) do
					j.Settings[au] = nil
				end
				for au, aw in _pr(j._SavedHudPositions) do
					if not aq[au] and aw.Frame and aw.Frame.Parent then
						local az = ar(aw.Frame.Position)
						if az then
							j.Settings[au] = az
						end
					end
				end
			end
			function j.ApplySavedHudPositions()
				for au in _pr(aq) do
					j.Settings[au] = nil
				end
				for au, aw in _pr(j._SavedHudPositions) do
					if not aq[au] and aw.Frame and aw.Frame.Parent then
						local az = as(j.Settings[au])
						if az then
							aw.Frame.Position = az
						else
							local aA = at(aw.DefaultPos)
							if aA then
								aw.Frame.Position = aA
							end
						end
					end
				end
			end
			function j.MakeDraggableHud(au, aw, az)
				if not au then
					return
				end
				local aA = az and az.PosKey or nil
				if aA and aq[aA] then
					aA = nil
				end
				local aB = az and az.CanBegin or nil
				local aC = _F
				local aD = nil
				local aE, aF = nil, nil
				local aG = _F
				local function aH()
					if not aC then
						return
					end
					aC = _F
					aD = nil
					if aG and aA and not aq[aA] then
						local aI = ar(au.Position)
						if aI then
							ap(aA, aI)
						end
					end
				end
				local function aI(aJ)
					if
						aJ.UserInputType ~= Enum.UserInputType.MouseButton1
						and aJ.UserInputType ~= Enum.UserInputType.Touch
					then
						return
					end
					if aB and not aB(aJ) then
						return
					end
					aC = _T
					aD = aJ
					aE = aJ.Position
					aF = au.Position
					aG = _F
					aJ.Changed:Connect(function()
						if aJ == aD and aJ.UserInputState == Enum.UserInputState.End then
							aH()
						end
					end)
				end
				au.InputBegan:Connect(aI)
				if aw then
					aw.InputBegan:Connect(aI)
				end
				local aJ = u.InputChanged:Connect(function(aK)
					if not aC or not aD then
						return
					end
					if aD.UserInputType == Enum.UserInputType.Touch then
						if aK.UserInputType ~= Enum.UserInputType.Touch or aK ~= aD then
							return
						end
					elseif aK.UserInputType ~= Enum.UserInputType.MouseMovement then
						return
					end
					local aL = aK.Position - aE
					if aL.Magnitude > 1 then
						aG = _T
					end
					au.Position = _un(aF.X.Scale, aF.X.Offset + aL.X, aF.Y.Scale, aF.Y.Offset + aL.Y)
				end)
				_tin(j.Connections, aJ)
			end
		end
		function ak.SaveActive(aq)
			if not ak.Active then
				return
			end
			if not ak.Configs[ak.Active] then
				ak.Configs[ak.Active] = {}
			end
			j.SyncHudPositionsToSettings()
			local ar = ak.Configs[ak.Active]
			for k in _pr(ar) do
				if j.IsBlockedHudPosKey(k) or (j.IsDynamicPosKey(k) and j.Settings[k] == nil) then
					ar[k] = nil
				end
			end
			for k, v in _pr(j.Settings) do
				if not j.IsBlockedHudPosKey(k) then
					ar[k] = v
				end
			end
			ak.PersistToDisk()
			if not aq then
				ae("Configs", "Config '" .. ak.Active .. "' saved successfully.", "success")
			end
		end
		function ak.ApplyConfig(aq)
			local ar = ak.Configs[aq]
			if not ar then
				return
			end
			ak.Active = aq
			for k in _pr(ar) do
				if j.IsBlockedHudPosKey(k) then
					ar[k] = nil
				end
			end
			for k in _pr(j.Settings) do
				if j.IsBlockedHudPosKey(k) or (j.IsDynamicPosKey(k) and ar[k] == nil) then
					j.Settings[k] = nil
				end
			end
			for k, as in _pr(j.DefaultSettings) do
				if ar[k] == nil then
					local at = as
					if at == _T and not j.IsFeatureAllowed(k) then
						at = _F
					end
					j.Settings[k] = at
					local au = j.Setters[k]
					if au then
						_pc(au, at)
					end
				end
			end
			for k, v in _pr(ar) do
				if not j.IsBlockedHudPosKey(k) then
					if v == _T and not j.IsFeatureAllowed(k) then
						ak._PendingPremiumConfigs[aq] = ak._PendingPremiumConfigs[aq] or {}
						ak._PendingPremiumConfigs[aq][k] = _T
						v = _F
						ar[k] = _F
					end
					j.Settings[k] = v
					local as = j.Setters[k]
					if as then
						_pc(as, v)
					end
				end
			end
			j.ApplySavedHudPositions()
			ak.PersistToDisk()
			if j.RebuildMobileKeybinds then
				_pc(j.RebuildMobileKeybinds)
			end
			ae("Configs", "Loaded config '" .. aq .. "'.", "info")
		end
		function ak.ImportJson(aq, ar)
			if not aq or type(aq) ~= "string" or aq:match("^%s*$") then
				ae("Configs", "Please provide a valid JSON string.", "error")
				return _F
			end
			local as = aq:gsub("^%s*```json%s*", "")
				:gsub("^%s*```%s*", "")
				:gsub("%s*```%s*$", "")
				:gsub("^%s+", "")
				:gsub("%s+$", "")
			local at, au = _pc(function()
				return game:GetService("HttpService"):JSONDecode(as)
			end)
			if not at or type(au) ~= "table" then
				ae("Configs", "Invalid JSON format. Failed to parse.", "error")
				return _F
			end
			local aw = nil
			local az = (ar and ar:gsub("^%s+", ""):gsub("%s+$", "")) or nil
			if az == "" or (az and az:sub(1, 1) == "{") then
				az = nil
			end
			if au.Configs and type(au.Configs) == "table" then
				local aA = au.Active
				if aA and au.Configs[aA] and type(au.Configs[aA]) == "table" then
					aw = au.Configs[aA]
					if not az then
						az = aA
					end
				else
					for k, v in _pr(au.Configs) do
						if type(v) == "table" then
							aw = v
							if not az then
								az = k
							end
							break
						end
					end
				end
			else
				aw = au
			end
			if not aw or type(aw) ~= "table" then
				ae("Configs", "No configuration data found in JSON.", "error")
				return _F
			end
			if not az or az == "" then
				local aA = "Imported"
				local aB = 1
				az = aA
				while ak.Configs[az] do
					aB = aB + 1
					az = aA .. "_" .. _ts(aB)
				end
			end
			local aA = {}
			for k, v in _pr(aw) do
				if not j.IsBlockedHudPosKey(k) then
					if v == _T and not j.IsFeatureAllowed(k) then
						v = _F
					end
					aA[k] = v
				end
			end
			ak.Configs[az] = aA
			ak.Active = az
			ak.ApplyConfig(az)
			ak.PersistToDisk()
			ae("Configs", "Imported & loaded config '" .. az .. "'.", "success")
			return _T
		end
		function ak.CreateConfig(aq)
			local ar = aq:gsub("^%s+", ""):gsub("%s+$", "")
			if ar == "" then
				ae("Configs", "Please enter a valid config name.", "error")
				return _F
			end
			if (ar:sub(1, 1) == "{" and ar:sub(-1) == "}") or ar:find('"') then
				return ak.ImportJson(ar)
			end
			if ak.Configs[ar] then
				ae("Configs", "Config '" .. ar .. "' already exists.", "error")
				return _F
			end
			j.SyncHudPositionsToSettings()
			local as = {}
			for k, v in _pr(j.Settings) do
				if not j.IsBlockedHudPosKey(k) then
					as[k] = v
				end
			end
			ak.Configs[ar] = as
			ak.Active = ar
			ak.PersistToDisk()
			ae("Configs", "Created & activated config '" .. ar .. "'.", "success")
			return _T
		end
		function ak.RenameConfig(aq)
			local ar = aq:gsub("^%s+", ""):gsub("%s+$", "")
			if ar == "" then
				ae("Configs", "Please enter a new name.", "error")
				return _F
			end
			if ar == ak.Active then
				ae("Configs", "Name is identical to current.", "info")
				return _F
			end
			if ak.Configs[ar] then
				ae("Configs", "A config named '" .. ar .. "' already exists.", "error")
				return _F
			end
			local as = ak.Active
			ak.Configs[ar] = ak.Configs[as]
			ak.Configs[as] = nil
			ak.Active = ar
			ak.PersistToDisk()
			ae("Configs", "Renamed '" .. as .. "' to '" .. ar .. "'.", "success")
			return _T
		end
		function ak.DeleteConfig(aq)
			aq = aq or ak.Active
			local ar = 0
			for _ in _pr(ak.Configs) do
				ar = ar + 1
			end
			if ar <= 1 then
				ae("Configs", "Cannot delete the only remaining config.", "error")
				return _F
			end
			local as = aq
			ak.Configs[as] = nil
			for k in _pr(ak.Configs) do
				ak.Active = k
				break
			end
			ak.ApplyConfig(ak.Active)
			ak.PersistToDisk()
			ae("Configs", "Deleted '" .. as .. "'. Switched to '" .. ak.Active .. "'.", "success")
			return _T
		end
		function ak.ResetToFactory()
			local aq = ak.AutoSave
			ak.AutoSave = _F
			_pc(function()
				local ar = delfile or (syn and syn.delfile)
				local as = isfile or (syn and syn.isfile)
				if ar and as then
					if as(ai) then
						ar(ai)
					end
					if as(ah) then
						ar(ah)
					end
				end
			end)
			ak.Configs = { ["Default"] = {} }
			ak._PendingPremiumConfigs = {}
			j._UserModifiedSettings = {}
			ak.Active = "Default"
			ak.SurvivorConfig = nil
			ak.KillerConfig = nil
			for k in _pr(j.Settings) do
				if j.DefaultSettings[k] == nil then
					j.Settings[k] = nil
				end
			end
			for k, ar in _pr(j.DefaultSettings) do
				local as = ar
				if as == _T and not j.IsFeatureAllowed(k) then
					as = _F
				end
				j.Settings[k] = as
				local at = j.Setters[k]
				if at then
					_pc(at, as)
				end
			end
			if j.SetMenuToggleKey then
				_pc(j.SetMenuToggleKey, j.DefaultSettings["Menu_ToggleKey"] or "K")
			end
			j.ApplySavedHudPositions()
			ak.AutoSave = aq
			ak.PersistToDisk()
			if j.RebuildMobileKeybinds then
				_pc(j.RebuildMobileKeybinds)
			end
			if j.RefreshConfigsUI then
				_pc(j.RefreshConfigsUI)
			end
			ae("Configs", "Factory reset complete. All settings restored to default.", "warning")
		end
		ak.LoadFromDisk()
		-- Archive build: no licence server, HWID check or heartbeat; every feature is unlocked.
		j.IsPremium = _T
		j.SubscriptionStatus = "Free (archive)"
		j.ExpiryDays = "Never"
		j.ActiveLicense = "None"
		j.Username = (F and F.DisplayName) or "Operator"
		j.AccountTag = (F and ("@" .. F.Name)) or "@Guest"
		j.UserId = (F and F.UserId) or 0
		j.SessionId = "#" .. _ts(math.random(100000, 999999))
		j.Executor = J()
		local aq = {}
		function j.OnUIUpdate(fn)
			_tin(aq, fn)
		end
		function j.TriggerUIUpdate()
			for _, fn in _ip(aq) do
				_pc(fn)
			end
		end
		j._ValidatingKey = _F
		function j._OnPremiumActivated()
			j._AwaitingStartupAuth = _F
			if j.IsPremium ~= _T then
				return
			end
			local aF = ak._PendingPremiumConfigs
			if aF then
				for aG, aH in _pr(aF) do
					local aI = ak.Configs[aG]
					if type(aI) == "table" and type(aH) == "table" then
						for k, v in _pr(aH) do
							if v == _T and j.IsFeatureAllowed(k) then
								aI[k] = _T
							end
						end
					end
				end
				ak._PendingPremiumConfigs = {}
			end
			local aG = ak.Active and ak.Configs[ak.Active]
			local aH = j._UserModifiedSettings or {}
			for k, aI in _pr(j.DefaultSettings) do
				if am(k) and j.IsFeatureAllowed(k) then
					local aJ = aG and aG[k]
					if aJ ~= nil then
						if not aH[k] or aJ == _T then
							j.Settings[k] = aJ
							local aK = j.Setters[k]
							if aK then
								_pc(aK, aJ)
							end
						end
					elseif aI == _T and not aH[k] then
						j.Settings[k] = _T
						local aK = j.Setters[k]
						if aK then
							_pc(aK, _T)
						end
					end
				end
			end
			if aG then
				for k, v in _pr(aG) do
					if am(k) and j.IsFeatureAllowed(k) and v == _T and not aH[k] then
						j.Settings[k] = _T
						local aI = j.Setters[k]
						if aI then
							_pc(aI, _T)
						end
					end
				end
			end
			if j.RefreshPremiumBadges then
				j.RefreshPremiumBadges()
			end
		end
		function j.ValidateKey(aF, aG, aH, aI)
			j._AwaitingStartupAuth = _F
			j.TriggerUIUpdate()
			if aH then
				_pc(aH, _T, "Katalyst")
			end
			return _T
		end
		function j.LoadSavedKey()
			j._AwaitingStartupAuth = _F
		end
		local aF = _iw("TextButton")
		aF.Name = "KatalystMobileToggle"
		aF.Size = _un(0, 36, 0, 36)
		aF.Position = _un(0, 14, 0.45, 0)
		aF.BackgroundColor3 = R.SidebarBg
		aF.BorderSizePixel = 0
		aF.AutoButtonColor = _F
		aF.Font = Enum.Font.GothamBold
		aF.Text = "H"
		aF.TextColor3 = R.TextActive
		aF.TextSize = 14
		aF.ZIndex = 120
		aF.Visible = N
		aF.Parent = ad
		j.MobileButton = aF
		local aG = _iw("UICorner", aF)
		aG.CornerRadius = UDim.new(0, 8)
		local aH = _iw("UIStroke", aF)
		aH.Color = R.BorderActive
		aH.Thickness = 1
		Z(aF, "BackgroundColor3", "SidebarBg")
		Z(aF, "TextColor3", "Accent")
		Z(aH, "Color", "BorderActive")
		ab("button", function(bs)
			local sz = _mc(_mf(36 * bs + 0.5), 32, 64)
			aF.Size = _un(0, sz, 0, sz)
			aF.TextSize = _mc(_mf(14 * bs + 0.5), 12, 24)
		end)
		j._MobBtnDragged = _F
		do
			local aI = _F
			local aJ, aK
			aF.InputBegan:Connect(function(aL)
				if
					aL.UserInputType == Enum.UserInputType.MouseButton1
					or aL.UserInputType == Enum.UserInputType.Touch
				then
					aI = _T
					j._MobBtnDragged = _F
					aJ = aL.Position
					aK = aF.Position
					aL.Changed:Connect(function()
						if aL.UserInputState == Enum.UserInputState.End then
							aI = _F
						end
					end)
				end
			end)
			u.InputChanged:Connect(function(aL)
				if
					aI
					and (
						aL.UserInputType == Enum.UserInputType.MouseMovement
						or aL.UserInputType == Enum.UserInputType.Touch
					)
				then
					local aM = aL.Position - aJ
					if aM.Magnitude > 6 then
						j._MobBtnDragged = _T
					end
					aF.Position = _un(aK.X.Scale, aK.X.Offset + aM.X, aK.Y.Scale, aK.Y.Offset + aM.Y)
				end
			end)
		end
		local aI = _iw("Frame")
		aI.Name = "MainFrame"
		aI.Size = _un(0, O, 0, P)
		aI.Position = _un(0.5, -O / 2, 0.5, -P / 2)
		aI.BackgroundColor3 = R.WindowBg
		aI.BorderSizePixel = 0
		aI.Active = _T
		aI.ClipsDescendants = _T
		aI.ZIndex = 50
		aI.Parent = ad
		j.MainFrame = aI
		Z(aI, "BackgroundColor3", "WindowBg")
		local aJ = _iw("UIScale")
		aJ.Name = "KatalystUIScale"
		aJ.Scale = 1.0
		aJ.Parent = aI
		j.MainUIScale = aJ
		function j.SetUIScale(aK)
			local aL = _tn(aK) or 1.0
			if aL > 3.0 then
				aL = aL / 100.0
			end
			aL = _mc(_mf(aL * 100 + 0.5) / 100, 0.50, 1.50)
			local aM = aJ.Scale
			if _ma(aL - aM) > 0.001 then
				local aN = aI.Position
				local dx = (O * (aL - aM)) * 0.5
				local dy = (P * (aL - aM)) * 0.5
				aJ.Scale = aL
				aI.Position = _un(aN.X.Scale, aN.X.Offset - dx, aN.Y.Scale, aN.Y.Offset - dy)
			end
		end
		local aK = _iw("UICorner", aI)
		aK.CornerRadius = UDim.new(0, 8)
		local aL = _iw("UIStroke", aI)
		aL.Color = R.Border
		aL.Thickness = 1
		Z(aL, "Color", "Border")
		local aM = _F
		local function aN()
			if not F then
				return _F
			end
			local aO = _F
			if F.Team then
				local aP = _slw(F.Team.Name)
				if F.Team.Name == "Killer" or _sfi(aP, "killer", 1, _T) or _sfi(aP, "slasher", 1, _T) then
					aO = _T
				end
			end
			if not aO then
				local aP = F:GetAttribute("Role")
				if aP == "Killer" or F:GetAttribute("IsKiller") == _T or F:GetAttribute("Killer") == _T then
					aO = _T
				end
			end
			if not aO then
				local aP = F:FindFirstChild("Team")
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
				local aP = F.Character or workspace:FindFirstChild(F.Name)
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
						or (E and E:HasTag(aP, "Killer"))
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
			F:GetPropertyChangedSignal("Team"):Connect(aN)
			F:GetAttributeChangedSignal("Role"):Connect(aN)
			F:GetAttributeChangedSignal("IsKiller"):Connect(aN)
			F:GetAttributeChangedSignal("Killer"):Connect(aN)
			F.ChildAdded:Connect(function(ch)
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
			local aP = F:FindFirstChild("Team")
			if aP then
				_pc(function()
					aP.ChildAdded:Connect(aN)
					aP.ChildRemoved:Connect(aN)
					if aP:IsA("ValueBase") then
						aP.Changed:Connect(aN)
					end
				end)
			end
			F.CharacterAdded:Connect(function(c)
				aN()
				aO(c)
			end)
			if F.Character then
				aO(F.Character)
			end
		end)
		aN()
		local aP = 0
		local function aQ(aR)
			if not aR then
				return _F
			end
			if aR == F then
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
			local p = aT or F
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
		j.KillerDefs = aU
		local aV = _sm({}, { __mode = "k" })
		local aW = _sm({}, { __mode = "k" })
		local function aX(aY)
			if not aY then
				return "Killer"
			end
			local p = H:GetPlayerFromCharacter(aY)
			if not p and aY.Parent == workspace then
				p = H:FindFirstChild(aY.Name)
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
			if j.IsFeatureAllowed then
				if not j.IsFeatureAllowed(a_) or not j.IsFeatureAllowed(a9) or (a8 and not j.IsFeatureAllowed(a8)) then
					return _F
				end
			end
			if a8 and a8 ~= "" and j.Settings then
				local ba = j.Settings[a8 .. "_Enabled"]
				if ba ~= nil and ba == _F then
					return _F
				end
			end
			if not j.Settings then
				return _T
			end
			local v1 = j.Settings[a8 .. "_" .. a9]
			if type(v1) == "boolean" then
				return v1
			end
			local v2 = j.Settings[a9]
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
				local bb = ba:FindFirstChild("HumanoidRootPart")
				if bb and bb:IsA("BasePart") then
					return bb.Position
				end
				local pp = ba.PrimaryPart
				if pp then
					return pp.Position
				end
				local bc = a8[ba]
				if bc and bc.Parent and bc:IsDescendantOf(ba) then
					return bc.Position
				end
				local be = ba:FindFirstChildWhichIsA("BasePart") or ba:FindFirstChildWhichIsA("BasePart", _T)
				if be then
					a8[ba] = be
					return be.Position
				end
				local cf = ba:GetPivot()
				if cf then
					return cf.Position
				end
			elseif ba:IsA("Attachment") then
				return ba.WorldPosition
			end
			local bb = a8[ba]
			if bb and bb.Parent then
				return bb.Position
			end
			local bc = ba:FindFirstChildWhichIsA("BasePart", _T)
			if bc then
				a8[ba] = bc
				return bc.Position
			end
			return nil
		end
		local function ba()
			local bb = (j.Settings and j.Settings["Choice_Ubuntu_Gotham_GothamBold_RobotoMono"]) or 1
			if bb == 1 then
				return Enum.Font.Ubuntu
			elseif bb == 2 then
				return Enum.Font.GothamMedium
			elseif bb == 3 then
				return Enum.Font.GothamBold
			elseif bb == 4 then
				return Enum.Font.RobotoMono
			end
			return Enum.Font.Ubuntu
		end
		local function bb()
			if j._SyncMouseImpl then
				j._SyncMouseImpl()
			end
		end
		j.SyncMouseBehavior = bb
		do
			local bc = nil
			_pc(function()
				bc = game:GetService("GuiService")
			end)
			local be = nil
			_pc(function()
				if F then
					be = F:GetMouse()
				end
			end)
			local bf = _iw("TextButton")
			bf.Name = "KatalystModalUnlock"
			bf.Size = _un(0, 1, 0, 1)
			bf.Position = _un(0, 0, 0, 0)
			bf.BackgroundTransparency = 1
			bf.BorderSizePixel = 0
			bf.Text = ""
			bf.AutoButtonColor = _F
			bf.Active = _F
			bf.Modal = _T
			bf.ZIndex = 1
			bf.Visible = _F
			bf.Parent = ad
			j.ModalUnlockBtn = bf
			local bh = _F
			local bi = _F
			local bj = _F
			local bk = 0
			local function bl()
				if j._Unloaded or j._Teleporting then
					return _F
				end
				if aI and aI.Visible then
					return _T
				end
				if j.ColorPickerOverlay and j.ColorPickerOverlay.Parent then
					return _T
				end
				if j.GuiChanger and j.GuiChanger.MoveMode == _T then
					return _T
				end
				return _F
			end
			local function bm()
				if j._Unloaded or j._Teleporting then
					return _F
				end
				if bl() then
					return _F
				end
				if bc and bc.MenuIsOpen then
					return _F
				end
				if u:GetFocusedTextBox() ~= nil then
					return _F
				end
				local bn = workspace.CurrentCamera
				if bn and bn.CameraType == Enum.CameraType.Scriptable then
					return _F
				end
				if not aS(F) then
					return _F
				end
				local bo = F and F.Character
				if not bo or not bo.Parent then
					return _F
				end
				local bp = bo:FindFirstChildWhichIsA("Humanoid")
				if not bp or bp.Health <= 0 then
					return _F
				end
				if
					F:GetAttribute("Spectating") == _T
					or F:GetAttribute("Escaped") == _T
					or bo:GetAttribute("Escaped") == _T
				then
					return _F
				end
				return _T
			end
			local function bn()
				local bo, bp = _pc(function()
					return u.MouseIcon
				end)
				if bo and type(bp) == "string" and bp ~= "" then
					return _T
				end
				if be then
					local bq, br = _pc(function()
						return be.Icon
					end)
					if bq and type(br) == "string" and br ~= "" then
						return _T
					end
				end
				return _F
			end
			local function bo()
				if aS(F) then
					return _T
				end
				if F and F.CameraMode == Enum.CameraMode.LockFirstPerson then
					return _T
				end
				return _F
			end
			local function bp()
				local bq = bo()
				if bf and bf.Parent then
					bf.Modal = bq
					if bf.Visible ~= bq then
						bf.Visible = bq
					end
				end
				if u.MouseBehavior ~= Enum.MouseBehavior.Default then
					u.MouseBehavior = Enum.MouseBehavior.Default
				end
				if not u.MouseIconEnabled then
					u.MouseIconEnabled = _T
				end
			end
			local function bq()
				if bj then
					return
				end
				bj = _T
				_pc(bp)
				bj = _F
			end
			local br = _F
			local function bt()
				if bf and bf.Parent then
					bf.Modal = _F
					if bf.Visible then
						bf.Visible = _F
					end
				end
				if u.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
					u.MouseBehavior = Enum.MouseBehavior.LockCenter
				end
				if u.MouseIconEnabled then
					if br or not bn() then
						u.MouseIconEnabled = _F
					end
				end
			end
			local function bu(bv)
				if bj then
					return
				end
				bj = _T
				br = (bv == _T)
				_pc(bt)
				bj = _F
			end
			local function bv()
				if bf and bf.Parent then
					bf.Modal = _F
					if bf.Visible then
						bf.Visible = _F
					end
				end
				if u.MouseBehavior ~= Enum.MouseBehavior.Default then
					u.MouseBehavior = Enum.MouseBehavior.Default
				end
				if not u.MouseIconEnabled then
					u.MouseIconEnabled = _T
				end
			end
			local function bw()
				if bj then
					return
				end
				bj = _T
				_pc(bv)
				bj = _F
			end
			j._SyncMouseImpl = function()
				N = M()
				if N or j._Unloaded or j._Teleporting then
					return
				end
				if bl() then
					bh = _T
					bi = _F
					local bx = bo()
					if
						(bf and bf.Parent and (bf.Visible ~= bx or bf.Modal ~= bx))
						or u.MouseBehavior ~= Enum.MouseBehavior.Default
						or not u.MouseIconEnabled
					then
						bq()
					end
					return
				end
				if bf and bf.Parent and (bf.Visible or bf.Modal) then
					_pc(function()
						bf.Modal = _F
						bf.Visible = _F
					end)
				end
				if bm() then
					local bx = bh or not bi or (u.MouseBehavior ~= Enum.MouseBehavior.LockCenter)
					bh = _F
					bi = _T
					if
						u.MouseBehavior ~= Enum.MouseBehavior.LockCenter or (u.MouseIconEnabled and (bx or not bn()))
					then
						bu(bx)
					end
					return
				end
				if bh or bi then
					bh = _F
					bi = _F
					if not (bc and bc.MenuIsOpen) then
						bw()
					end
				end
			end
			_pc(function()
				q:UnbindFromRenderStep("Katalyst_MouseSyncPre")
			end)
			_pc(function()
				q:UnbindFromRenderStep("Katalyst_MouseSync")
			end)
			q:BindToRenderStep("Katalyst_MouseSync", Enum.RenderPriority.Camera.Value + 5, function()
				bk = 0
				N = M()
				if N or j._Unloaded or j._Teleporting then
					return
				end
				_pc(j._SyncMouseImpl)
			end)
			local bx = u:GetPropertyChangedSignal("MouseBehavior"):Connect(function()
				if N or bj or j._Unloaded or j._Teleporting then
					return
				end
				if bk >= 2 then
					return
				end
				if bl() then
					if u.MouseBehavior ~= Enum.MouseBehavior.Default then
						bk = bk + 1
						bh = _T
						bi = _F
						bq()
					end
				elseif bm() then
					if u.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
						bk = bk + 1
						bh = _F
						bi = _T
						bu(_T)
					end
				end
			end)
			_tin(j.Connections, bx)
			local by = u:GetPropertyChangedSignal("MouseIconEnabled"):Connect(function()
				if N or bj or j._Unloaded or j._Teleporting then
					return
				end
				if bk >= 2 then
					return
				end
				if bl() then
					if not u.MouseIconEnabled then
						bk = bk + 1
						bh = _T
						bi = _F
						bq()
					end
				elseif bm() then
					if u.MouseIconEnabled and not bn() then
						bk = bk + 1
						bh = _F
						bi = _T
						bu(_T)
					end
				end
			end)
			_tin(j.Connections, by)
			if bc then
				_pc(function()
					_tin(j.Connections, bc.MenuOpened:Connect(bb))
					_tin(j.Connections, bc.MenuClosed:Connect(bb))
				end)
			end
		end
		aI:GetPropertyChangedSignal("Visible"):Connect(function()
			if not aI.Visible then
				local bc = u:GetFocusedTextBox()
				if bc and ad and bc:IsDescendantOf(ad) then
					_pc(function()
						bc:ReleaseFocus()
					end)
				end
				if j.CloseColorPicker then
					_pc(j.CloseColorPicker)
				end
			end
			bb()
			if j.SyncNotificationVisibility then
				_pc(j.SyncNotificationVisibility)
			end
		end)
		if F then
			_pc(function()
				F:GetPropertyChangedSignal("Team"):Connect(bb)
				F:GetPropertyChangedSignal("CameraMode"):Connect(bb)
				F.CharacterAdded:Connect(function()
					task.defer(bb)
				end)
			end)
		end
		bb()
		aF.MouseButton1Click:Connect(function()
			if j._MobBtnDragged then
				j._MobBtnDragged = _F
				return
			end
			aI.Visible = not aI.Visible
			bb()
		end)
		local bc = Enum.KeyCode.K
		j.MenuToggleKey = bc
		local be = {}
		local bf = _F
		local function bh(bi)
			local bj = "K"
			local bk = Enum.KeyCode.K
			if _tf(bi) == "string" then
				_pc(function()
					bk = Enum.KeyCode[bi]
				end)
				bj = bi
			elseif _tf(bi) == "EnumItem" then
				bk = bi
				bj = bi.Name
			end
			j.MenuToggleKey = bk
			bc = bk
			j.Settings["Menu_ToggleKey"] = bj
			if ak.Active and ak.Configs[ak.Active] then
				ak.Configs[ak.Active]["Menu_ToggleKey"] = bj
			end
			if ak.AutoSave then
				_pc(ak.PersistToDisk)
			end
			for _, bl in _ip(be) do
				if bl and bl.Parent then
					bl.Text = G(bj)
				end
			end
		end
		j.SetMenuToggleKey = bh
		local function bi(bj)
			if bf then
				bf = _F
				local bk = j.MenuToggleKey or Enum.KeyCode.K
				if bj then
					bj.Text = G(bk.Name)
				end
				return
			end
			bf = _T
			if bj then
				bj.Text = G("...")
			end
			local bk
			bk = u.InputBegan:Connect(function(bl)
				local bm = bl.UserInputType == Enum.UserInputType.Keyboard
				local bn = bl.UserInputType.Name:find("Gamepad")
				if bm or bn then
					if bk then
						bk:Disconnect()
						bk = nil
					end
					bf = _F
					if bl.KeyCode == Enum.KeyCode.Escape or bl.KeyCode == Enum.KeyCode.ButtonB then
						local bo = j.MenuToggleKey or Enum.KeyCode.K
						if bj then
							bj.Text = G(bo.Name)
						end
					elseif
						bl.KeyCode == Enum.KeyCode.Backspace
						or bl.KeyCode == Enum.KeyCode.Delete
						or bl.KeyCode == Enum.KeyCode.ButtonSelect
					then
						bh(Enum.KeyCode.K)
					elseif bl.KeyCode and bl.KeyCode ~= Enum.KeyCode.Unknown then
						bh(bl.KeyCode)
					else
						local bo = j.MenuToggleKey or Enum.KeyCode.K
						if bj then
							bj.Text = G(bo.Name)
						end
					end
				end
			end)
		end
		local bj = u.InputBegan:Connect(function(bk)
			if bf or (j._ListeningBindCount or 0) > 0 then
				return
			end
			if u:GetFocusedTextBox() then
				return
			end
			if bk.UserInputType == Enum.UserInputType.Keyboard or bk.UserInputType.Name:find("Gamepad") then
				local bl = j.MenuToggleKey or bc or Enum.KeyCode.K
				if bk.KeyCode == bl or (bl == Enum.KeyCode.RightShift and bk.KeyCode == Enum.KeyCode.Insert) then
					aI.Visible = not aI.Visible
					bb()
				end
				for _, bm in _ip(j.RegisteredKeybinds or {}) do
					if bm.Key == bk.KeyCode and bm.Toggle then
						if j.InvokeKeybindToggle then
							j.InvokeKeybindToggle(bm)
						else
							bm.Toggle()
						end
					end
				end
			end
		end)
		_tin(j.Connections, bj)
		do
			local bk = _iw("Frame")
			bk.Name = "KatalystMobileKeybinds"
			bk.Size = _un(1, 0, 1, 0)
			bk.Position = _un(0, 0, 0, 0)
			bk.BackgroundTransparency = 1
			bk.BorderSizePixel = 0
			bk.ZIndex = 115
			bk.Parent = ad
			j.MobileKeybindsContainer = bk
			local bl = {}
			local bm = {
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
			local function bn(bo)
				if not bo or bo == "None" or bo == "Unknown" then
					return "M"
				end
				return bm[bo] or (#bo <= 4 and bo:upper() or bo:sub(1, 3):upper())
			end
			local function bo(bp)
				local bq = _ts(bp or "Key")
				bq = bq:gsub(" Engine$", ""):gsub(" & Max FPS Cap", "")
				if #bq > 16 then
					bq = bq:sub(1, 15) .. "."
				end
				return bq
			end
			local function bp()
				local bq = workspace.CurrentCamera or K
				return (bq and bq.ViewportSize) or _v2(1280, 720)
			end
			local function bq(br)
				if type(br) ~= "string" or br == "" then
					return nil, nil
				end
				local sx, sy = br:match("^([%d%.%-]+),([%d%.%-]+)$")
				local fx, fy = _tn(sx), _tn(sy)
				if fx and fy then
					return _mc(fx, 0, 0.98), _mc(fy, 0, 0.98)
				end
				return nil, nil
			end
			local function br(px, py, bt, vp)
				local bu = _mx(8, vp.X - bt - 6)
				local bv = _mx(8, vp.Y - bt - 6)
				return _mc(_mf(px + 0.5), 6, bu), _mc(_mf(py + 0.5), 6, bv)
			end
			local function bt(bu)
				if not bu then
					return _F
				end
				if bu.GetActive then
					local ok, bv = _pc(bu.GetActive)
					if ok then
						return bv == _T
					end
				end
				return (j.Settings[bu.Name .. "_Enabled"] == _T)
					or (j.Settings[bu.Name] == _T)
					or (bu.DisplayName ~= nil and j.Settings[bu.DisplayName] == _T)
			end
			local function bu(bv)
				if j.Settings["Mobile Keybinds_Enabled"] ~= _T then
					return _F
				end
				if not bv then
					return _F
				end
				if bv.MobPinned == _T then
					return _T
				end
				local bw = j.Settings["Mobile Keybinds_AutoShow"]
				if bw == nil then
					bw = _T
				end
				if bw and bv.Key and bv.Key ~= Enum.KeyCode.Unknown then
					return _T
				end
				return _F
			end
			local function bv(bw)
				if not bw or not bw.Button or not bw.Button.Parent then
					return
				end
				local bx = bt(bw.Bind)
				local by = _tn(j.Settings["Mobile Keybinds_ButtonTransparency"]) or 15
				local bz = _mc(by / 100, 0, 0.85)
				local bA = (bw.Bind and bw.Bind.Key and bw.Bind.Key ~= Enum.KeyCode.Unknown) and bw.Bind.Key.Name
					or "None"
				bw.Button.BackgroundColor3 = R.SidebarBg
				bw.Button.BackgroundTransparency = bz
				bw.Stroke.Color = bx and R.Accent or R.BorderActive
				bw.Stroke.Thickness = bx and 1.5 or 1
				bw.Label.TextColor3 = bx and R.TextActive or R.ButtonText
				bw.StatusBar.BackgroundColor3 = bx and R.Accent or R.Divider
				bw.StatusBar.BackgroundTransparency = bx and 0 or 0.45
				bw.KeyBadge.Text = bn(bA)
				bw.KeyBadge.TextColor3 = bx and R.Accent or R.KeybindText
			end
			local function bw(bx)
				local by = _mc(_tn(j.Settings["Mobile Keybinds_ButtonSize"]) or 46, 34, 72)
				local bz = _iw("TextButton")
				bz.Name = "MobBind_" .. _ts(bx.SettingKey or bx.Name)
				bz.Size = _un(0, by, 0, by)
				bz.BackgroundColor3 = R.SidebarBg
				bz.BackgroundTransparency = 0.15
				bz.BorderSizePixel = 0
				bz.AutoButtonColor = _F
				bz.Text = ""
				bz.ZIndex = 116
				bz.Parent = bk
				local bA = _iw("UICorner", bz)
				bA.CornerRadius = UDim.new(0, 7)
				local bB = _iw("UIStroke", bz)
				bB.Color = R.BorderActive
				bB.Thickness = 1
				local bD = _iw("TextLabel", bz)
				bD.Name = "Badge"
				bD.Size = _un(1, -6, 0, 10)
				bD.Position = _un(0, 3, 0, 3)
				bD.BackgroundTransparency = 1
				bD.Font = Enum.Font.RobotoMono
				bD.Text = "M"
				bD.TextSize = 8
				bD.TextXAlignment = Enum.TextXAlignment.Right
				bD.ZIndex = 117
				local bE = _iw("TextLabel", bz)
				bE.Name = "Title"
				bE.Size = _un(1, -8, 1, -18)
				bE.Position = _un(0, 4, 0, 11)
				bE.BackgroundTransparency = 1
				bE.Font = Enum.Font.GothamBold
				bE.Text = bo(bx.DisplayName or bx.Name)
				bE.TextWrapped = _T
				bE.TextSize = _mc(_mf(by * 0.2 + 0.5), 8, 13)
				bE.LineHeight = 0.92
				bE.ZIndex = 117
				local bF = _iw("Frame", bz)
				bF.Name = "StatusBar"
				bF.Size = _un(0.55, 0, 0, 2)
				bF.Position = _un(0.225, 0, 1, -4)
				bF.BorderSizePixel = 0
				bF.ZIndex = 117
				local bG = _iw("UICorner", bF)
				bG.CornerRadius = UDim.new(1, 0)
				local bH =
					{ Button = bz, Stroke = bB, Label = bE, KeyBadge = bD, StatusBar = bF, Bind = bx, SizePx = by }
				local bI = nil
				local bJ = _F
				local bK = _F
				local bL, bM, bN = nil, 0, 0
				bz.InputBegan:Connect(function(bO)
					if
						bO.UserInputType ~= Enum.UserInputType.Touch
						and bO.UserInputType ~= Enum.UserInputType.MouseButton1
					then
						return
					end
					if bI then
						bI:Disconnect()
						bI = nil
					end
					bJ = _T
					bK = _F
					bL = bO.Position
					local bP = bH.SizePx or by
					local vp = bp()
					local cx, cy = br(bz.Position.X.Offset, bz.Position.Y.Offset, bP, vp)
					bM, bN = cx, cy
					bI = u.InputChanged:Connect(function(bQ)
						if not bJ then
							return
						end
						if
							bQ.UserInputType ~= Enum.UserInputType.Touch
							and bQ.UserInputType ~= Enum.UserInputType.MouseMovement
						then
							return
						end
						if bQ.UserInputType == Enum.UserInputType.Touch and bQ ~= bO then
							return
						end
						local bR = bQ.Position - bL
						if bR.Magnitude > 8 and j.Settings["Mobile Keybinds_LockPositions"] ~= _T then
							bK = _T
							local bT = bp()
							local nx, ny = br(bM + bR.X, bN + bR.Y, bH.SizePx or by, bT)
							bz.Position = _un(0, nx, 0, ny)
						end
					end)
					bO.Changed:Connect(function()
						if bO.UserInputState == Enum.UserInputState.End and bJ then
							bJ = _F
							if bI then
								bI:Disconnect()
								bI = nil
							end
							if bK then
								local bQ = bp()
								local bR = (bx.SettingKey or bx.Name) .. "_MobPos"
								local fx = _mc(bz.Position.X.Offset / _mx(1, bQ.X), 0, 0.98)
								local fy = _mc(bz.Position.Y.Offset / _mx(1, bQ.Y), 0, 0.98)
								ap(bR, _sf("%.4f,%.4f", fx, fy))
							else
								if bx.Toggle then
									if j.InvokeKeybindToggle then
										j.InvokeKeybindToggle(bx)
									else
										bx.Toggle()
									end
								end
								bv(bH)
							end
						end
					end)
				end)
				bv(bH)
				return bH
			end
			function j.SyncMobileKeybindStates()
				for _, bx in _pr(bl) do
					bv(bx)
				end
			end
			function j.RefreshAllBindButtons()
				for _, bx in _ip(j.RegisteredKeybinds or {}) do
					if bx.RefreshBindVisual then
						_pc(bx.RefreshBindVisual)
					end
				end
			end
			function j.RebuildMobileKeybinds()
				local bx = N or (j.Settings["Mobile Keybinds_Enabled"] == _T)
				if aF and aF.Parent then
					aF.Visible = bx
				end
				local by = _mc(_tn(j.Settings["Mobile Keybinds_ButtonSize"]) or 46, 34, 72)
				local vp = bp()
				local bz = {}
				local bA = 0
				local bB = 8
				local bD = by + bB
				local bE = _mx(48, _mf(vp.Y * 0.18))
				local bF = _mx(2, _mf((vp.Y - bE - 24) / bD))
				for _, bG in _ip(j.RegisteredKeybinds or {}) do
					local id = bG.SettingKey or bG.Name
					if bu(bG) and not bz[id] then
						bz[id] = _T
						bA = bA + 1
						local bH = bl[id]
						if not bH or not bH.Button or not bH.Button.Parent then
							bH = bw(bG)
							bl[id] = bH
						end
						bH.Bind = bG
						bH.SizePx = by
						bH.Button.Size = _un(0, by, 0, by)
						bH.Label.TextSize = _mc(_mf(by * 0.2 + 0.5), 8, 13)
						bH.Label.Text = bo(bG.DisplayName or bG.Name)
						local bI = id .. "_MobPos"
						local fx, fy = bq(j.Settings[bI])
						local px, py
						if fx and fy then
							px, py = br(fx * vp.X, fy * vp.Y, by, vp)
						else
							local bJ = _mf((bA - 1) / bF)
							local bK = (bA - 1) % bF
							local bL = vp.X - by - 14 - (bJ * bD)
							local bM = bE + (bK * bD)
							px, py = br(bL, bM, by, vp)
						end
						bH.Button.Position = _un(0, px, 0, py)
						bv(bH)
					end
				end
				for id, bG in _pr(bl) do
					if not bz[id] then
						if bG.Button and bG.Button.Parent then
							_pc(function()
								bG.Button:Destroy()
							end)
						end
						bl[id] = nil
					end
				end
			end
			function j.MobileKeybindsSync(bx)
				if type(bx) == "string" and bx:sub(1, 15) == "Mobile Keybinds" then
					if bx == "Mobile Keybinds_ButtonTransparency" then
						j.SyncMobileKeybindStates()
					else
						j.RebuildMobileKeybinds()
					end
				else
					j.SyncMobileKeybindStates()
				end
			end
			function j.ResetMobileKeybindPositions()
				if aF and aF.Parent then
					aF.Position = _un(0, 14, 0.45, 0)
				end
				for _, bx in _ip(j.RegisteredKeybinds or {}) do
					local by = (bx.SettingKey or bx.Name) .. "_MobPos"
					if j.Settings[by] ~= nil and j.Settings[by] ~= "" then
						ap(by, "")
					end
				end
				j.RebuildMobileKeybinds()
				ae("Mobile Keybinds", "Reset mobile button positions to default layout.", "info", 2.0)
			end
			function j.IsPointOverMobileKeybinds(bx)
				if not bx or j.Settings["Mobile Keybinds_Enabled"] ~= _T then
					return _F
				end
				local by = _V2.zero
				if C then
					local ok, gi = _pc(function()
						return C:GetGuiInset()
					end)
					if ok and gi then
						by = gi
					end
				end
				for _, bz in _pr(bl) do
					local bA = bz.Button
					if bA and bA.Parent and bA.Visible then
						local p = bA.AbsolutePosition
						local s = bA.AbsoluteSize
						if s.X > 0 and s.Y > 0 then
							if
								(bx.X >= p.X and bx.X <= (p.X + s.X) and bx.Y >= p.Y and bx.Y <= (p.Y + s.Y))
								or (
									bx.X >= p.X
									and bx.X <= (p.X + s.X)
									and (bx.Y - by.Y) >= p.Y
									and (bx.Y - by.Y) <= (p.Y + s.Y)
								)
							then
								return _T
							end
						end
					end
				end
				return _F
			end
			aa(function()
				j.SyncMobileKeybindStates()
			end)
			an("Mobile Keybinds_Enabled", N, function()
				j.RebuildMobileKeybinds()
			end)
			an("Mobile Keybinds_AutoShow", _T, function()
				j.RebuildMobileKeybinds()
			end)
			an("Mobile Keybinds_TapToPin", N, function()
				j.RefreshAllBindButtons()
			end)
			an("Mobile Keybinds_LockPositions", _F)
			an("Mobile Keybinds_ButtonSize", 46, function()
				j.RebuildMobileKeybinds()
			end)
			an("Mobile Keybinds_ButtonTransparency", 15, function()
				j.SyncMobileKeybindStates()
			end)
		end
		j.MakeDraggableHud(aI, nil, {
			CanBegin = function(bk)
				local bl = bk.Position
				local bm = (j.MainUIScale and j.MainUIScale.Scale) or 1.0
				return bl.Y <= aI.AbsolutePosition.Y + (36 * bm)
			end,
		})
		local bk = _iw("Frame")
		bk.Name = "Sidebar"
		bk.Size = _un(0, Q, 1, 0)
		bk.BackgroundColor3 = R.SidebarBg
		bk.BorderSizePixel = 0
		bk.Parent = aI
		j.Sidebar = bk
		Z(bk, "BackgroundColor3", "SidebarBg")
		local bl = _iw("UICorner", bk)
		bl.CornerRadius = UDim.new(0, 8)
		local bm = _iw("Frame")
		bm.Name = "IconContainer"
		bm.Size = _un(1, 0, 1, -20)
		bm.Position = _un(0, 0, 0, 10)
		bm.BackgroundTransparency = 1
		bm.Parent = bk
		local bn = _iw("UIListLayout", bm)
		bn.HorizontalAlignment = Enum.HorizontalAlignment.Center
		bn.Padding = UDim.new(0, 4)
		bn.SortOrder = Enum.SortOrder.LayoutOrder
		local bo = _iw("TextLabel")
		bo.Name = "HeaderTitle"
		bo.Size = _un(1, -Q - 136, 0, 30)
		bo.Position = _un(0, Q + 12, 0, 6)
		bo.BackgroundTransparency = 1
		bo.Font = Enum.Font.Ubuntu
		bo.RichText = _T
		bo.Text = "<b>Dashboard</b>"
		bo.TextColor3 = R.TextActive
		bo.TextSize = 13
		bo.TextXAlignment = Enum.TextXAlignment.Left
		bo.Parent = aI
		Z(bo, "TextColor3", "TextActive")
		an("Menu_ToggleKey", "K", function(v)
			bh(v)
		end)
		local bp = _iw("TextLabel")
		bp.Name = "Watermark"
		bp.Size = _un(0, 110, 0, 22)
		bp.Position = _un(1, -122, 0, 8)
		bp.BackgroundTransparency = 1
		bp.Font = Enum.Font.Ubuntu
		bp.Text = "katalyst"
		bp.TextColor3 = R.TextDim
		bp.TextSize = 9
		bp.TextXAlignment = Enum.TextXAlignment.Right
		bp.Parent = aI
		Z(bp, "TextColor3", "TextDim")
		local bq = _iw("Frame")
		bq.Name = "ContentArea"
		bq.Size = _un(1, -Q - 14, 1, -40)
		bq.Position = _un(0, Q + 8, 0, 36)
		bq.BackgroundTransparency = 1
		bq.ClipsDescendants = _T
		bq.Parent = aI
		local br = {}
		local function bt(bu, bv, bw)
			local bx = br[bu]
			if not bx then
				return
			end
			for i = 1, #bx.strokes do
				local st = bx.strokes[i]
				if bw and bw > 0 then
					I(st, { Color = bv }, bw)
				else
					st.Color = bv
				end
			end
			for i = 1, #bx.fills do
				local fl = bx.fills[i]
				if bw and bw > 0 then
					I(fl, { BackgroundColor3 = bv }, bw)
				else
					fl.BackgroundColor3 = bv
				end
			end
		end
		local function bu(bv, bw)
			local bx = _iw("Frame")
			bx.Name = "VectorIcon"
			bx.AnchorPoint = _v2(0.5, 0.5)
			bx.Position = _un(0.5, 0, 0.5, 0)
			bx.Size = _un(0, 18, 0, 18)
			bx.BackgroundTransparency = 1
			bx.BorderSizePixel = 0
			bx.Parent = bv
			local by = {}
			local bz = {}
			local function bA(x, y, w, h, bB, bD, bE, bF)
				local f = _iw("Frame", bx)
				f.Position = _un(0, x, 0, y)
				f.Size = _un(0, w, 0, h)
				f.BorderSizePixel = 0
				f.ZIndex = bE or 1
				if bF then
					f.BackgroundColor3 = R.SidebarBg
					f.BackgroundTransparency = 0
					Z(f, "BackgroundColor3", "SidebarBg")
				else
					f.BackgroundTransparency = 1
				end
				if bB and bB > 0 then
					local c = _iw("UICorner", f)
					c.CornerRadius = (bB >= 99) and UDim.new(1, 0) or UDim.new(0, bB)
				end
				local s = _iw("UIStroke", f)
				s.Color = R.TabDim
				s.Thickness = bD or 1.2
				_tin(by, s)
				return f
			end
			local function bB(x, y, w, h, bD, bE)
				local f = _iw("Frame", bx)
				f.Position = _un(0, x, 0, y)
				f.Size = _un(0, w, 0, h)
				f.BackgroundColor3 = R.TabDim
				f.BackgroundTransparency = 0
				f.BorderSizePixel = 0
				f.ZIndex = bE or 1
				if bD and bD > 0 then
					local c = _iw("UICorner", f)
					c.CornerRadius = (bD >= 99) and UDim.new(1, 0) or UDim.new(0, bD)
				end
				_tin(bz, f)
				return f
			end
			if bw == "Dashboard" then
				bA(3, 3, 4, 5, 1, 1.2, 1)
				bA(3, 12, 4, 3, 1, 1.2, 1)
				bA(11, 3, 4, 3, 1, 1.2, 1)
				bA(11, 10, 4, 5, 1, 1.2, 1)
			elseif bw == "Visuals" then
				bA(2, 5, 14, 8, 99, 1.25, 1)
				bA(6.5, 6.5, 5, 5, 99, 1.2, 2)
				bB(8, 8, 2, 2, 99, 3)
			elseif bw == "Combat" then
				bA(4, 4, 10, 10, 99, 1.25, 1)
				bB(8, 1, 2, 4, 99, 2)
				bB(8, 13, 2, 4, 99, 2)
				bB(1, 8, 4, 2, 99, 2)
				bB(13, 8, 4, 2, 99, 2)
				bB(8, 8, 2, 2, 99, 2)
			elseif bw == "Misc" then
				bB(2, 3.25, 14, 1.5, 99, 1)
				bA(10.5, 2.25, 3.5, 3.5, 99, 1.25, 2, _T)
				bB(2, 8.25, 14, 1.5, 99, 1)
				bA(4.5, 7.25, 3.5, 3.5, 99, 1.25, 2, _T)
				bB(2, 13.25, 14, 1.5, 99, 1)
				bA(9.5, 12.25, 3.5, 3.5, 99, 1.25, 2, _T)
			elseif bw == "Lobby Statistics" then
				bB(2, 15, 14, 1.5, 99, 1)
				bB(3, 9, 2.5, 5, 1, 1)
				bB(7.75, 3, 2.5, 11, 1, 1)
				bB(12.5, 6, 2.5, 8, 1, 1)
			else
				bA(3, 4, 4, 2, 1, 1.2, 1)
				bA(3, 6, 12, 8, 1, 1.2, 2, _T)
				bB(5.5, 9.5, 7, 1.2, 99, 3)
			end
			br[bw] = { strokes = by, fills = bz }
			return bx
		end
		local function bv(bw)
			if
				j.CurrentTab == bw
				and j.TabPages[bw]
				and j.TabPages[bw].Visible
				and j.TabPages[bw].GroupTransparency == 0
			then
				return
			end
			j.CurrentTab = bw
			if bo then
				bo.Text = "<b>" .. _ts(bw) .. "</b>"
			end
			for id, bx in _pr(j.TabPages) do
				if id == bw then
					bx.Visible = _T
					bx.GroupTransparency = 0
					I(bx, { GroupTransparency = 0 }, 0.15)
				else
					bx.Visible = _F
				end
			end
			for id, bx in _pr(j.TabButtons) do
				local by = (id == bw)
				bt(id, by and R.TabActive or R.TabDim, 0.12)
				local bz = bx:FindFirstChild("ActiveBar")
				if bz then
					I(bz, { BackgroundTransparency = by and 0 or 1 }, 0.12)
				end
				bx.BackgroundTransparency = 1
			end
		end
		local function bw(id, bx, by)
			local bz = _iw("TextButton")
			bz.Name = _sf("TabBtn_%02d_%s", by or 1, id)
			bz.LayoutOrder = by or 1
			bz.Size = _un(0, 32, 0, 32)
			bz.BackgroundTransparency = 1
			bz.BorderSizePixel = 0
			bz.AutoButtonColor = _F
			bz.Text = ""
			bz.Parent = bm
			local bA = _iw("Frame", bz)
			bA.Name = "ActiveBar"
			bA.Size = _un(0, 2, 0, 16)
			bA.Position = _un(0, 0, 0.5, -8)
			bA.BackgroundColor3 = R.Accent
			bA.BorderSizePixel = 0
			bA.BackgroundTransparency = 1
			Z(bA, "BackgroundColor3", "Accent")
			bu(bz, id)
			aa(function()
				if not bz or not bz.Parent then
					return
				end
				bt(id, (j.CurrentTab == id) and R.TabActive or R.TabDim, 0)
			end)
			ab("button", function(bs)
				if not bz or not bz.Parent then
					return
				end
				bz.Size = _un(0, 32, 0, _mc(_mf(32 * bs + 0.5), 28, 52))
			end)
			bz.MouseEnter:Connect(function()
				if j.CurrentTab ~= id then
					bt(id, R.TabHover, 0.1)
				end
			end)
			bz.MouseLeave:Connect(function()
				if j.CurrentTab ~= id then
					bt(id, R.TabDim, 0.1)
				end
			end)
			bz.MouseButton1Click:Connect(function()
				bv(id)
			end)
			local bB = _iw("CanvasGroup")
			bB.Name = "Page_" .. id
			bB.Size = _un(1, 0, 1, 0)
			bB.BackgroundTransparency = 1
			bB.BorderSizePixel = 0
			bB.Visible = _F
			bB.Parent = bq
			local bD = _iw("ScrollingFrame")
			bD.Name = "Scroll"
			bD.Size = _un(1, 0, 1, 0)
			bD.BackgroundTransparency = 1
			bD.BorderSizePixel = 0
			bD.ScrollBarThickness = 2
			bD.ScrollBarImageColor3 = R.BorderActive
			bD.CanvasSize = _un(0, 0, 0, 0)
			bD.AutomaticCanvasSize = Enum.AutomaticSize.Y
			bD.Parent = bB
			Z(bD, "ScrollBarImageColor3", "BorderActive")
			local bE = _iw("UIListLayout", bD)
			bE.Padding = UDim.new(0, 4)
			bE.SortOrder = Enum.SortOrder.LayoutOrder
			local bF = _iw("UIPadding", bD)
			bF.PaddingTop = UDim.new(0, 4)
			bF.PaddingBottom = UDim.new(0, 10)
			bF.PaddingLeft = UDim.new(0, 2)
			bF.PaddingRight = UDim.new(0, 6)
			j.TabPages[id] = bB
			j.TabButtons[id] = bz
			return bD
		end
		local bx, by = nil, nil
		local function bz()
			if bx then
				bx:Destroy()
				bx = nil
			end
			if by then
				by:Destroy()
				by = nil
			end
			j.ColorPickerOverlay = nil
		end
		j.CloseColorPicker = bz
		local function bA(bB, bD, bE)
			if bx then
				bz()
				return
			end
			by = _iw("TextButton", ad)
			j.ColorPickerOverlay = by
			by.Size = _un(1, 0, 1, 0)
			by.BackgroundTransparency = 1
			by.Text = ""
			by.ZIndex = 90
			by.MouseButton1Click:Connect(bz)
			local bF = _iw("Frame", ad)
			bF.Name = "ColorPickerPopup"
			bF.Size = _un(0, 140, 0, 145)
			local ax, ay = bB.AbsolutePosition.X, bB.AbsolutePosition.Y
			bF.Position =
				_un(0, _mc(ax + 20, 10, ad.AbsoluteSize.X - 150), 0, _mc(ay - 20, 10, ad.AbsoluteSize.Y - 155))
			bF.BackgroundColor3 = R.PopupBg
			bF.BorderSizePixel = 0
			bF.ZIndex = 95
			bx = bF
			local bG = _iw("UICorner", bF)
			bG.CornerRadius = UDim.new(0, 6)
			local bH = _iw("UIStroke", bF)
			bH.Color = R.PopupBorder
			bH.Thickness = 1
			local h, s, v = _C3.toHSV(bD or _cr(255, 255, 255))
			local bI = _iw("ImageButton", bF)
			bI.Size = _un(1, -16, 0, 75)
			bI.Position = _un(0, 8, 0, 8)
			bI.Image = "rbxassetid://4155801252"
			bI.BackgroundColor3 = _C3.fromHSV(h, 1, 1)
			bI.BorderSizePixel = 0
			bI.AutoButtonColor = _F
			bI.ZIndex = 96
			local bJ = _iw("Frame", bI)
			bJ.Size = _un(0, 5, 0, 5)
			bJ.AnchorPoint = _v2(0.5, 0.5)
			bJ.Position = _un(s, 0, 1 - v, 0)
			bJ.BackgroundColor3 = _cr(255, 255, 255)
			bJ.BorderSizePixel = 0
			local bK = _iw("UICorner", bJ)
			bK.CornerRadius = UDim.new(1, 0)
			local bL = _iw("TextButton", bF)
			bL.Size = _un(1, -16, 0, 7)
			bL.Position = _un(0, 8, 0, 88)
			bL.BorderSizePixel = 0
			bL.Text = ""
			bL.AutoButtonColor = _F
			bL.ZIndex = 96
			local bM = _iw("UICorner", bL)
			bM.CornerRadius = UDim.new(1, 0)
			local bN = _iw("UIGradient", bL)
			bN.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, _cr(255, 0, 0)),
				ColorSequenceKeypoint.new(0.17, _cr(255, 255, 0)),
				ColorSequenceKeypoint.new(0.33, _cr(0, 255, 0)),
				ColorSequenceKeypoint.new(0.50, _cr(0, 255, 255)),
				ColorSequenceKeypoint.new(0.67, _cr(0, 0, 255)),
				ColorSequenceKeypoint.new(0.83, _cr(255, 0, 255)),
				ColorSequenceKeypoint.new(1.00, _cr(255, 0, 0)),
			})
			local bO = _iw("TextBox", bF)
			bO.Size = _un(1, -16, 0, 20)
			bO.Position = _un(0, 8, 0, 102)
			bO.BackgroundColor3 = R.InputBg
			bO.BorderSizePixel = 0
			bO.Font = Enum.Font.GothamMedium
			bO.RichText = _T
			bO.Text = G("#" .. (bD or _cr(255, 255, 255)):ToHex():upper())
			bO.TextColor3 = R.TextActive
			bO.TextSize = 10
			bO.ZIndex = 96
			local bP = _iw("UICorner", bO)
			bP.CornerRadius = UDim.new(0, 4)
			local function bQ(c)
				bB.BackgroundColor3 = c
				bO.Text = G("#" .. c:ToHex():upper())
				if bE then
					bE(c)
				end
			end
			local function bR()
				local c = _C3.fromHSV(h, s, v)
				bI.BackgroundColor3 = _C3.fromHSV(h, 1, 1)
				bJ.Position = _un(s, 0, 1 - v, 0)
				bQ(c)
			end
			bO.FocusLost:Connect(function()
				local bT = bO.Text:gsub("#", ""):gsub("%s+", "")
				local bU, bV = _pc(function()
					return _C3.fromHex(bT)
				end)
				if bU and bV then
					h, s, v = _C3.toHSV(bV)
					bR()
				else
					bO.Text = G("#" .. _C3.fromHSV(h, s, v):ToHex():upper())
				end
			end)
			local bT, bU = _F, _F
			bI.InputBegan:Connect(function(bV)
				if
					bV.UserInputType == Enum.UserInputType.MouseButton1
					or bV.UserInputType == Enum.UserInputType.Touch
				then
					bT = _T
					s = _mc((bV.Position.X - bI.AbsolutePosition.X) / bI.AbsoluteSize.X, 0, 1)
					v = 1 - _mc((bV.Position.Y - bI.AbsolutePosition.Y) / bI.AbsoluteSize.Y, 0, 1)
					bR()
				end
			end)
			bL.InputBegan:Connect(function(bV)
				if
					bV.UserInputType == Enum.UserInputType.MouseButton1
					or bV.UserInputType == Enum.UserInputType.Touch
				then
					bU = _T
					h = _mc((bV.Position.X - bL.AbsolutePosition.X) / bL.AbsoluteSize.X, 0, 1)
					bR()
				end
			end)
			u.InputEnded:Connect(function(bV)
				if
					bV.UserInputType == Enum.UserInputType.MouseButton1
					or bV.UserInputType == Enum.UserInputType.Touch
				then
					bT = _F
					bU = _F
				end
			end)
			u.InputChanged:Connect(function(bV)
				if
					bV.UserInputType == Enum.UserInputType.MouseMovement
					or bV.UserInputType == Enum.UserInputType.Touch
				then
					if bT then
						s = _mc((bV.Position.X - bI.AbsolutePosition.X) / bI.AbsoluteSize.X, 0, 1)
						v = 1 - _mc((bV.Position.Y - bI.AbsolutePosition.Y) / bI.AbsoluteSize.Y, 0, 1)
						bR()
					elseif bU then
						h = _mc((bV.Position.X - bL.AbsolutePosition.X) / bL.AbsoluteSize.X, 0, 1)
						bR()
					end
				end
			end)
		end
		local UI = {}
		function UI.createTwoColumnLayout(bB)
			local bD = bB:FindFirstChildOfClass("UIListLayout")
			if bD then
				bD:Destroy()
			end
			local bE = _iw("Frame", bB)
			bE.Name = "LeftColumn"
			bE.Size = _un(0.5, -6, 1, 0)
			bE.Position = _un(0, 0, 0, 0)
			bE.BackgroundTransparency = 1
			local bF = _iw("UIListLayout", bE)
			bF.Padding = UDim.new(0, 10)
			bF.SortOrder = Enum.SortOrder.LayoutOrder
			local bG = _iw("Frame", bB)
			bG.Name = "RightColumn"
			bG.Size = _un(0.5, -6, 1, 0)
			bG.Position = _un(0.5, 6, 0, 0)
			bG.BackgroundTransparency = 1
			local bH = _iw("UIListLayout", bG)
			bH.Padding = UDim.new(0, 10)
			bH.SortOrder = Enum.SortOrder.LayoutOrder
			return bE, bG
		end
		function UI.createCard(bB, bD, bE)
			local bF = _iw("Frame", bB)
			local bG = (bD ~= nil and bD ~= "")
			local bH = bG and bD:gsub("%s+", "") or "Section"
			bF.Name = "Card_" .. bH
			bF.Size = _un(1, 0, 0, bG and 44 or 16)
			bF.AutomaticSize = Enum.AutomaticSize.Y
			bF.BackgroundColor3 = R.SidebarBg
			bF.BorderSizePixel = 0
			bF.LayoutOrder = bE or 1
			Z(bF, "BackgroundColor3", "SidebarBg")
			local bI = _iw("UICorner", bF)
			bI.CornerRadius = UDim.new(0, 3)
			local bJ = _iw("UIStroke", bF)
			bJ.Color = R.Border
			bJ.Thickness = 1
			Z(bJ, "Color", "Border")
			local bK = 8
			if bG then
				local bL = _iw("TextLabel", bF)
				bL.Name = "Header"
				bL.Size = _un(1, -24, 0, 14)
				bL.Position = _un(0, 12, 0, 10)
				bL.BackgroundTransparency = 1
				bL.Font = Enum.Font.GothamBold
				bL.Text = bD
				bL.TextSize = 11
				bL.TextColor3 = R.TextDim
				bL.TextXAlignment = Enum.TextXAlignment.Left
				Z(bL, "TextColor3", "TextDim")
				local bM = _iw("Frame", bF)
				bM.Name = "Divider"
				bM.Size = _un(1, -24, 0, 1)
				bM.Position = _un(0, 12, 0, 29)
				bM.BackgroundColor3 = R.Divider
				bM.BorderSizePixel = 0
				Z(bM, "BackgroundColor3", "Divider")
				bK = 36
			end
			local bL = _iw("Frame", bF)
			bL.Name = "Content"
			bL.Size = _un(1, -24, 0, 0)
			bL.Position = _un(0, 12, 0, bK)
			bL.AutomaticSize = Enum.AutomaticSize.Y
			bL.BackgroundTransparency = 1
			local bM = _iw("UIPadding", bL)
			bM.PaddingBottom = UDim.new(0, 8)
			if not bG then
				bM.PaddingTop = UDim.new(0, 4)
			end
			local bN = _iw("UIListLayout", bL)
			bN.Padding = UDim.new(0, 6)
			bN.SortOrder = Enum.SortOrder.LayoutOrder
			return bL, bF
		end
		function UI.createCategory(bB, bD)
			local bE = _iw("Frame", bB)
			bE.Name = "Cat_" .. bD
			bE.Size = _un(1, 0, 0, 22)
			bE.BackgroundTransparency = 1
			bE.BorderSizePixel = 0
			bE.ClipsDescendants = _T
			local bF = _iw("Frame", bE)
			bF.Size = _un(1, 0, 0, 20)
			bF.BackgroundTransparency = 1
			local bG = _iw("TextLabel", bF)
			bG.Size = _un(0, 12, 1, 0)
			bG.Position = _un(0, 3, 0, 0)
			bG.BackgroundTransparency = 1
			bG.Font = Enum.Font.GothamMedium
			bG.Text = "▶"
			bG.TextColor3 = R.TextMuted
			bG.TextSize = 7
			local bH = _iw("TextLabel", bF)
			bH.Size = _un(1, -20, 1, 0)
			bH.Position = _un(0, 18, 0, 0)
			bH.BackgroundTransparency = 1
			bH.Font = Enum.Font.GothamBold
			bH.RichText = _T
			bH.Text = G(bD)
			bH.TextColor3 = R.TextDim
			bH.TextSize = 10
			bH.TextXAlignment = Enum.TextXAlignment.Left
			local bI = _iw("TextButton", bF)
			bI.Size = _un(1, 0, 1, 0)
			bI.BackgroundTransparency = 1
			bI.Text = ""
			local bJ = _iw("Frame", bE)
			bJ.Size = _un(1, -4, 0, 0)
			bJ.Position = _un(0, 4, 0, 22)
			bJ.BackgroundTransparency = 1
			bJ.Visible = _F
			local bK = _iw("UIListLayout", bJ)
			bK.Padding = UDim.new(0, 4)
			local bL = _F
			local function bM()
				return _mf(20 * (U.Toggle or 1) + 0.5)
			end
			aa(function()
				bG.TextColor3 = R.TextMuted
				bH.TextColor3 = bL and R.TextActive or R.TextDim
			end)
			ab("toggle", function(ts)
				local bN = _mf(20 * ts + 0.5)
				bF.Size = _un(1, 0, 0, bN)
				bH.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				bG.TextSize = _mc(_mf(7 * ts + 0.5), 7, 11)
				bJ.Position = _un(0, 4, 0, bN + 2)
				bE.Size = _un(1, 0, 0, bL and (bK.AbsoluteContentSize.Y + bN + 6) or (bN + 2))
			end)
			bI.MouseButton1Click:Connect(function()
				bL = not bL
				bJ.Visible = bL
				local bN = bM()
				I(bG, { Rotation = bL and 90 or 0 }, 0.15)
				I(bH, { TextColor3 = bL and R.TextActive or R.TextDim }, 0.15)
				I(bE, { Size = _un(1, 0, 0, bL and (bK.AbsoluteContentSize.Y + bN + 6) or (bN + 2)) }, 0.15)
			end)
			bK:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if bL then
					local bN = bM()
					I(bE, { Size = _un(1, 0, 0, bK.AbsoluteContentSize.Y + bN + 6) }, 0.1)
				end
			end)
			return bJ
		end
		function UI._SetupKeybindButton(bB)
			local bD = (type(bB.DefaultBind) == "string" and bB.DefaultBind ~= "") and bB.DefaultBind or "None"
			local bE = _iw("TextButton", bB.Parent)
			bE.Size = _un(0, 42, 1, 0)
			bE.Position = _un(1, -45, 0, 0)
			bE.BackgroundTransparency = 1
			bE.Font = Enum.Font.GothamMedium
			bE.RichText = _T
			bE.TextColor3 = R.KeybindText
			bE.TextSize = 9
			bE.TextXAlignment = Enum.TextXAlignment.Right
			local bF = Enum.KeyCode.Unknown
			if bD ~= "None" then
				_pc(function()
					bF = Enum.KeyCode[bD]
				end)
			end
			local bG = _F
			local bH = nil
			local bI = 0
			local bJ = _F
			local function bK(bL)
				if bL == bG then
					return
				end
				bG = bL
				if bL then
					j._ListeningBindCount = (j._ListeningBindCount or 0) + 1
				else
					j._ListeningBindCount = _mx(0, (j._ListeningBindCount or 1) - 1)
				end
			end
			local bL = {
				Name = bB.BindName,
				DisplayName = bB.DisplayName,
				SettingKey = bB.SettingKey,
				Key = bF,
				MobPinned = _F,
				Toggle = bB.Toggle,
				GetActive = bB.GetActive,
			}
			local function bM()
				if not bE or not bE.Parent then
					return
				end
				if bG then
					bE.Text = G("[...]")
					bE.TextColor3 = R.Accent
				elseif bL.MobPinned then
					if bD == "None" then
						bE.Text = G("[Mob]")
					else
						bE.Text = G("[" .. bD .. "|M]")
					end
					bE.TextColor3 = R.Accent
				else
					bE.Text = G("[" .. bD .. "]")
					bE.TextColor3 = R.KeybindText
				end
			end
			bL.RefreshBindVisual = bM
			_tin(j.RegisteredKeybinds, bL)
			bM()
			an(bB.SettingKey .. "_Bind", bD, function(v)
				bD = (type(v) == "string" and v ~= "") and v or "None"
				local pk = Enum.KeyCode.Unknown
				if bD ~= "None" then
					_pc(function()
						pk = Enum.KeyCode[bD]
					end)
				end
				bL.Key = pk
				bM()
				if bB.OnBindSet then
					_pc(bB.OnBindSet, pk)
				end
				if j.RebuildMobileKeybinds then
					_pc(j.RebuildMobileKeybinds)
				end
				if j.RefreshFeatureOverlays then
					_pc(j.RefreshFeatureOverlays)
				end
			end)
			an(bB.SettingKey .. "_MobBind", _F, function(v)
				bL.MobPinned = (v == _T)
				bM()
				if j.RebuildMobileKeybinds then
					_pc(j.RebuildMobileKeybinds)
				end
				if j.RefreshFeatureOverlays then
					_pc(j.RefreshFeatureOverlays)
				end
			end)
			local function bN()
				if bH then
					bH:Disconnect()
					bH = nil
				end
				bK(_F)
				bL.Key = Enum.KeyCode.Unknown
				bL.MobPinned = _F
				bD = "None"
				bM()
				ap(bB.SettingKey .. "_Bind", "None")
				ap(bB.SettingKey .. "_MobBind", _F)
				if bB.AltBindKey then
					ap(bB.AltBindKey, "None")
				end
				if bB.OnBindSet then
					_pc(bB.OnBindSet, nil)
				end
				if j.RebuildMobileKeybinds then
					_pc(j.RebuildMobileKeybinds)
				end
				if j.RefreshFeatureOverlays then
					_pc(j.RefreshFeatureOverlays)
				end
			end
			bE.InputBegan:Connect(function(bO)
				if bO.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				bI = bI + 1
				local bP = bI
				local bQ = _T
				bO.Changed:Connect(function()
					if bO.UserInputState == Enum.UserInputState.End then
						bQ = _F
					end
				end)
				_tkd(0.55, function()
					if bQ and bI == bP and (bL.MobPinned or bD ~= "None" or bG) then
						bJ = _T
						bN()
						ae("Keybind", _ts(bB.DisplayName or bB.BindName) .. " bind cleared.", "info", 1.5)
					end
				end)
			end)
			bE.MouseButton2Click:Connect(bN)
			bE.MouseButton1Click:Connect(function()
				if bJ then
					bJ = _F
					return
				end
				if j.Settings["Mobile Keybinds_TapToPin"] == _T then
					if bH then
						bH:Disconnect()
						bH = nil
					end
					bK(_F)
					bL.MobPinned = not bL.MobPinned
					ap(bB.SettingKey .. "_MobBind", bL.MobPinned)
					if bL.MobPinned and j.Settings["Mobile Keybinds_Enabled"] ~= _T then
						ap("Mobile Keybinds_Enabled", _T)
						if j.Setters["Mobile Keybinds_Enabled"] then
							_pc(j.Setters["Mobile Keybinds_Enabled"], _T)
						end
					end
					bM()
					if j.RebuildMobileKeybinds then
						_pc(j.RebuildMobileKeybinds)
					end
					if j.RefreshFeatureOverlays then
						_pc(j.RefreshFeatureOverlays)
					end
					return
				end
				if bG then
					bN()
					return
				end
				bK(_T)
				bM()
				if bH then
					bH:Disconnect()
				end
				bH = u.InputBegan:Connect(function(bO)
					local bP = bO.UserInputType == Enum.UserInputType.Keyboard
					local bQ = bO.UserInputType.Name:find("Gamepad")
					if bP or bQ then
						if bH then
							bH:Disconnect()
							bH = nil
						end
						bK(_F)
						if
							bO.KeyCode == Enum.KeyCode.Backspace
							or bO.KeyCode == Enum.KeyCode.Delete
							or bO.KeyCode == Enum.KeyCode.Escape
							or bO.KeyCode == Enum.KeyCode.ButtonSelect
							or bO.KeyCode == Enum.KeyCode.ButtonB
						then
							bN()
						elseif bO.KeyCode and bO.KeyCode ~= Enum.KeyCode.Unknown then
							bL.Key = bO.KeyCode
							bD = bO.KeyCode.Name
							bM()
							ap(bB.SettingKey .. "_Bind", bD)
							if bB.AltBindKey then
								ap(bB.AltBindKey, bD)
							end
							if bB.OnBindSet then
								_pc(bB.OnBindSet, bO.KeyCode)
							end
							if j.RebuildMobileKeybinds then
								_pc(j.RebuildMobileKeybinds)
							end
							if j.RefreshFeatureOverlays then
								_pc(j.RefreshFeatureOverlays)
							end
						else
							bN()
						end
					end
				end)
			end)
			return bE, bL
		end
		function UI.createFunctionModule(bB, bD, bE, bF, bG, bH, bI, bJ)
			local bK = _iw("Frame", bB)
			bK.Name = "Mod_" .. bD
			bK.Size = _un(1, 0, 0, 22)
			bK.BackgroundColor3 = R.ModuleBg
			bK.BackgroundTransparency = 1
			bK.BorderSizePixel = 0
			bK.ClipsDescendants = _T
			Z(bK, "BackgroundColor3", "ModuleBg")
			local mC = _iw("UICorner", bK)
			mC.CornerRadius = UDim.new(0, 5)
			local bL = _iw("UIStroke", bK)
			bL.Color = R.Border
			bL.Thickness = 1
			bL.Transparency = 1
			Z(bL, "Color", "Border")
			local bM = _iw("Frame", bK)
			bM.Size = _un(1, 0, 0, 20)
			bM.BackgroundTransparency = 1
			local bN = nil
			local bO = nil
			if not bJ then
				bN = _iw("TextLabel", bM)
				bN.Size = _un(0, 12, 1, 0)
				bN.Position = _un(0, 3, 0, 0)
				bN.BackgroundTransparency = 1
				bN.Font = Enum.Font.GothamMedium
				bN.Text = "▶"
				bN.TextColor3 = R.TextMuted
				bN.TextSize = 7
				bO = _iw("TextButton", bM)
				bO.Size = _un(0, 20, 0, 20)
				bO.Position = _un(0, 0, 0, 0)
				bO.BackgroundTransparency = 1
				bO.Text = ""
			end
			local bP = (bI == _T)
			local bQ = (bH == _T) and not bJ
			local bR = am(bD) or am(bD .. "_Enabled")
			local function bT()
				if j.IsPremium == _T then
					return G(bD)
				elseif bR then
					return G(bD .. ' <font color="#8E8E9E">+</font>')
				else
					return G(bD)
				end
			end
			local bU = _iw("TextButton", bM)
			bU.Size = bJ and _un(1, -55, 1, 0) or _un(1, -69, 1, 0)
			bU.Position = bJ and _un(0, 6, 0, 0) or _un(0, 20, 0, 0)
			bU.BackgroundTransparency = 1
			bU.Font = Enum.Font.GothamMedium
			bU.RichText = _T
			bU.Text = bT()
			j._PremiumBadgeButtons = j._PremiumBadgeButtons or {}
			_tin(j._PremiumBadgeButtons, { Btn = bU, GetText = bT })
			bU.TextColor3 = bP and R.Accent or R.TextMuted
			bU.TextSize = 10
			bU.TextXAlignment = Enum.TextXAlignment.Left
			local bV, bW
			local bX = function(bY)
				local bZ = bY ~= nil and bY or not bP
				if bZ == _T and (not j.IsFeatureAllowed(bD .. "_Enabled") or not j.IsFeatureAllowed(bD)) then
					ae("Premium Required", bD .. " is exclusive to Premium tier users.", "warning")
					bP = _F
					I(bU, { TextColor3 = R.TextMuted }, 0.12)
					ap(bD .. "_Enabled", _F)
					if j.RefreshFeatureOverlays then
						_pc(j.RefreshFeatureOverlays)
					end
					return
				end
				bP = bZ
				I(bU, { TextColor3 = bP and R.Accent or R.TextMuted }, 0.12)
				ap(bD .. "_Enabled", bP)
				if bF then
					bF(bP)
				end
				if j.RefreshFeatureOverlays then
					_pc(j.RefreshFeatureOverlays)
				end
			end
			bV, bW = UI._SetupKeybindButton({
				Parent = bM,
				BindName = bD,
				SettingKey = bD,
				DefaultBind = bE,
				OnBindSet = bG,
				Toggle = bX,
				GetActive = function()
					return bP
				end,
			})
			if j.RegisteredModules then
				local bY = j.TabPages and j.TabPages["Visuals"]
				local bZ = (bY and bB and bB:IsDescendantOf(bY)) == _T
				_tin(j.RegisteredModules, {
					Name = bD,
					SettingKey = bD .. "_Enabled",
					BindData = bW,
					GetActive = function()
						return bP
					end,
					IsVisual = bZ,
				})
			end
			an(bD .. "_Enabled", bP, function(v)
				if v == _T and (not j.IsFeatureAllowed(bD .. "_Enabled") or not j.IsFeatureAllowed(bD)) then
					v = _F
				end
				bP = v
				bU.TextColor3 = bP and R.Accent or R.TextMuted
				if bF then
					_pc(bF, bP)
				end
				if j.RefreshFeatureOverlays then
					_pc(j.RefreshFeatureOverlays)
				end
			end)
			local bY = _iw("Frame", bK)
			bY.Size = _un(1, -12, 0, 0)
			bY.Position = _un(0, 6, 0, 22)
			bY.BackgroundTransparency = 1
			bY.Visible = bQ
			local bZ = _iw("UIListLayout", bY)
			bZ.Padding = UDim.new(0, 4)
			if bQ then
				bN.Rotation = 90
				bL.Transparency = 0
				bK.BackgroundTransparency = 0
				bK.Size = _un(1, 0, 0, 50)
			end
			local function b0()
				return _mf(20 * (U.Toggle or 1) + 0.5)
			end
			aa(function()
				if bN then
					bN.TextColor3 = R.TextMuted
				end
				bU.TextColor3 = bP and R.Accent or R.TextMuted
				if bW and bW.RefreshBindVisual then
					bW.RefreshBindVisual()
				end
			end)
			ab("toggle", function(ts)
				local b1 = _mf(20 * ts + 0.5)
				local b2 = _mf(20 * ts + 0.5)
				local b3 = _mf(42 * (0.8 + 0.2 * ts) + 0.5)
				local b4 = bJ and 6 or _mx(20, b2)
				bM.Size = _un(1, 0, 0, b1)
				if bN and bO then
					bN.TextSize = _mc(_mf(7 * ts + 0.5), 7, 11)
					bO.Size = _un(0, b2, 0, b1)
				end
				bV.Size = _un(0, b3, 1, 0)
				bV.Position = _un(1, -(b3 + 3), 0, 0)
				bV.TextSize = _mc(_mf(9 * (0.75 + 0.25 * ts) + 0.5), 8, 13)
				bU.Position = _un(0, b4, 0, 0)
				bU.Size = _un(1, -(b4 + b3 + 7), 1, 0)
				bU.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				bY.Position = _un(0, 6, 0, b1 + 2)
				bK.Size = _un(1, 0, 0, bQ and (bZ.AbsoluteContentSize.Y + b1 + 8) or (b1 + 2))
			end)
			local function b1()
				if bJ then
					return
				end
				bQ = not bQ
				bY.Visible = bQ
				local b2 = b0()
				I(bN, { Rotation = bQ and 90 or 0 }, 0.15)
				I(bL, { Transparency = bQ and 0 or 1 }, 0.15)
				I(
					bK,
					{
						BackgroundTransparency = bQ and 0 or 1,
						Size = _un(1, 0, 0, bQ and (bZ.AbsoluteContentSize.Y + b2 + 8) or (b2 + 2)),
					},
					0.15
				)
			end
			bU.MouseButton1Click:Connect(function()
				bW.Toggle()
			end)
			if not bJ then
				bU.MouseButton2Click:Connect(b1)
				if bO then
					bO.MouseButton1Click:Connect(b1)
				end
			end
			bZ:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if bQ then
					local b2 = b0()
					I(bK, { Size = _un(1, 0, 0, bZ.AbsoluteContentSize.Y + b2 + 8) }, 0.1)
				end
			end)
			return bY, bK
		end
		function UI.addTextToggle(bB, bD, bE, bF, bG, bH)
			local bI = _iw("Frame", bB)
			bI.Size = _un(1, 0, 0, 20)
			bI.BackgroundTransparency = 1
			local bJ = (bH ~= nil)
			local bK = _iw("TextButton", bI)
			bK.Size = _un(1, bJ and -68 or -20, 1, 0)
			bK.Position = _un(0, 20, 0, 0)
			bK.BackgroundTransparency = 1
			bK.Font = Enum.Font.GothamMedium
			bK.RichText = _T
			bK.TextXAlignment = Enum.TextXAlignment.Left
			bK.TextSize = 10
			bK.Text = G(bD)
			local bL = (bE == _T)
			bK.TextColor3 = bL and R.Accent or R.TextMuted
			local bM = nil
			local bN = (bB and bB.Parent and bB.Parent.Name:match("^Mod_(.+)"))
			local bO = bG or (bN and (bN .. "_" .. bD)) or bD
			local bP = am(bO) or am(bD)
			local function bQ()
				if j.IsPremium == _T then
					return G(bD)
				elseif bP then
					return G(bD .. ' <font color="#8E8E9E">+</font>')
				else
					return G(bD)
				end
			end
			bK.Text = bQ()
			j._PremiumBadgeButtons = j._PremiumBadgeButtons or {}
			_tin(j._PremiumBadgeButtons, { Btn = bK, GetText = bQ })
			an(bO, bL, function(v)
				if v == _T and (not j.IsFeatureAllowed(bO) or not j.IsFeatureAllowed(bD)) then
					v = _F
				end
				bL = v
				bK.TextColor3 = bL and R.Accent or R.TextMuted
				if bF then
					_pc(bF, bL)
				end
				if j.RefreshFeatureOverlays then
					_pc(j.RefreshFeatureOverlays)
				end
			end)
			if j.Settings[bD] == nil then
				j.Settings[bD] = bL
			end
			local function bR(bT)
				local bU = bT ~= nil and bT or not bL
				if bU == _T and (not j.IsFeatureAllowed(bO) or not j.IsFeatureAllowed(bD)) then
					ae("Premium Required", bD .. " is exclusive to Premium tier users.", "warning")
					bL = _F
					I(bK, { TextColor3 = R.TextMuted }, 0.12)
					ap(bO, _F)
					ap(bD, _F)
					if j.RefreshFeatureOverlays then
						_pc(j.RefreshFeatureOverlays)
					end
					return
				end
				bL = bU
				I(bK, { TextColor3 = bL and R.Accent or R.TextMuted }, 0.12)
				ap(bO, bL)
				ap(bD, bL)
				if bL and bN and bN ~= "GUI Changer" and j.Settings[bN .. "_Enabled"] == _F then
					ap(bN .. "_Enabled", _T)
					if j.Setters[bN .. "_Enabled"] then
						_pc(j.Setters[bN .. "_Enabled"], _T)
					end
				end
				if bF then
					bF(bL)
				end
				if j.RefreshFeatureOverlays then
					_pc(j.RefreshFeatureOverlays)
				end
			end
			bK.MouseButton1Click:Connect(function()
				bR()
			end)
			local bT = nil
			if bJ then
				bM, bT = UI._SetupKeybindButton({
					Parent = bI,
					BindName = bO,
					DisplayName = bD,
					SettingKey = bO,
					AltBindKey = bD .. "_Bind",
					DefaultBind = bH,
					Toggle = bR,
					GetActive = function()
						return bL
					end,
				})
			end
			aa(function()
				bK.TextColor3 = bL and R.Accent or R.TextMuted
				if bT and bT.RefreshBindVisual then
					bT.RefreshBindVisual()
				end
			end)
			ab("toggle", function(ts)
				bI.Size = _un(1, 0, 0, _mf(20 * ts + 0.5))
				bK.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				if bM then
					local bU = _mf(42 * (0.8 + 0.2 * ts) + 0.5)
					bM.Size = _un(0, bU, 1, 0)
					bM.Position = _un(1, -(bU + 3), 0, 0)
					bM.TextSize = _mc(_mf(9 * (0.75 + 0.25 * ts) + 0.5), 8, 13)
					bK.Size = _un(1, -(24 + bU), 1, 0)
				end
			end)
			return bI
		end
		function UI.addInlineChoices(bB, bD, bE, bF, bG)
			local bH = _iw("Frame", bB)
			bH.Size = _un(1, 0, 0, 16)
			bH.BackgroundTransparency = 1
			local l = _iw("UIListLayout", bH)
			l.FillDirection = Enum.FillDirection.Horizontal
			l.Padding = UDim.new(0, 8)
			local bI = bE or 1
			local bJ = {}
			local bK = bG or ("Choice_" .. _tcc(bD, "_"))
			an(bK, bI, function(v)
				bI = _mc(v, 1, #bD)
				for bL, bM in _ip(bJ) do
					bM.TextColor3 = (bL == bI) and R.Accent or R.TextMuted
				end
				if bF then
					bF(bD[bI], bI)
				end
			end)
			for i, bL in _ip(bD) do
				local b = _iw("TextButton", bH)
				b.Size = _un(0, 0, 1, 0)
				b.AutomaticSize = Enum.AutomaticSize.X
				b.BackgroundTransparency = 1
				b.Font = Enum.Font.GothamMedium
				b.RichText = _T
				b.Text = G(bL)
				b.TextSize = 10
				b.TextColor3 = (i == bI) and R.Accent or R.TextMuted
				_tin(bJ, b)
				b.MouseButton1Click:Connect(function()
					bI = i
					for bM, bN in _ip(bJ) do
						I(bN, { TextColor3 = (bM == bI) and R.Accent or R.TextMuted }, 0.12)
					end
					ap(bK, i)
					if bF then
						bF(bL, i)
					end
				end)
			end
			aa(function()
				for bL, bM in _ip(bJ) do
					bM.TextColor3 = (bL == bI) and R.Accent or R.TextMuted
				end
			end)
			ab("toggle", function(ts)
				bH.Size = _un(1, 0, 0, _mf(18 * ts + 0.5))
				local sz = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				for _, bL in _ip(bJ) do
					bL.TextSize = sz
				end
			end)
			return bH
		end
		function UI.addSlider(bB, bD, bE, bF, bG, bH, bI, bJ, bK)
			bK = bK or {}
			local bL = bK.step or (bH and 0.01 or 1)
			local bM = bK.snapStep
			local bN = bK.relToVal
			local bO = bK.valToRel
			local function bP(bQ)
				if bH then
					return _sf("%.2f", bQ)
				end
				return _ts(_mf(bQ + 0.5))
			end
			local function bQ(bR, bT)
				local bU = _mc(bR, bE, bF)
				if bT and bM and bM > 0 then
					bU = _mc(_mf(bU / bM + 0.5) * bM, bE, bF)
				end
				if bH then
					bU = _mf(bU * 1000 + 0.5) / 1000
				else
					bU = _mf(bU + 0.5)
				end
				return _mc(bU, bE, bF)
			end
			local function bR(bT)
				bT = _mc(bT, 0, 1)
				if bN then
					return bN(bT)
				end
				return bE + (bT * (bF - bE))
			end
			local function bT(bU)
				if bO then
					return _mc(bO(bU), 0, 1)
				end
				local bV = bF - bE
				if bV == 0 then
					return 0
				end
				return _mc((bU - bE) / bV, 0, 1)
			end
			local s = _iw("Frame", bB)
			s.Size = _un(1, 0, 0, 24)
			s.Position = _un(0, 0, 0, 0)
			s.BackgroundTransparency = 1
			local bU = _iw("TextLabel", s)
			bU.Size = _un(0.60, 0, 0, 12)
			bU.BackgroundTransparency = 1
			bU.Font = Enum.Font.GothamMedium
			bU.RichText = _T
			bU.Text = G(bD)
			bU.TextTruncate = Enum.TextTruncate.AtEnd
			bU.TextColor3 = R.TextDim
			bU.TextSize = 9
			bU.TextXAlignment = Enum.TextXAlignment.Left
			Z(bU, "TextColor3", "TextDim")
			local bV = _iw("Frame", s)
			bV.Size = _un(0.40, 0, 0, 12)
			bV.Position = _un(0.60, 0, 0, 0)
			bV.BackgroundTransparency = 1
			local bW = _iw("UIListLayout", bV)
			bW.FillDirection = Enum.FillDirection.Horizontal
			bW.HorizontalAlignment = Enum.HorizontalAlignment.Right
			bW.VerticalAlignment = Enum.VerticalAlignment.Center
			bW.SortOrder = Enum.SortOrder.LayoutOrder
			bW.Padding = UDim.new(0, 2)
			local bX = _iw("TextButton", bV)
			bX.LayoutOrder = 1
			bX.Size = _un(0, 11, 1, 0)
			bX.BackgroundTransparency = 1
			bX.AutoButtonColor = _F
			bX.Font = Enum.Font.GothamBold
			bX.Text = "-"
			bX.TextColor3 = R.TextMuted
			bX.TextSize = 10
			Z(bX, "TextColor3", "TextMuted")
			local bY = _iw("TextButton", bV)
			bY.LayoutOrder = 2
			bY.Size = _un(0, 0, 1, 0)
			bY.AutomaticSize = Enum.AutomaticSize.X
			bY.BackgroundTransparency = 1
			bY.AutoButtonColor = _F
			bY.Font = Enum.Font.GothamMedium
			bY.RichText = _T
			bY.Text = G(bP(bG))
			bY.TextColor3 = R.TextActive
			bY.TextSize = 9
			bY.TextXAlignment = Enum.TextXAlignment.Right
			Z(bY, "TextColor3", "TextActive")
			local bZ = _iw("TextBox", bV)
			bZ.LayoutOrder = 3
			bZ.Visible = _F
			bZ.Size = _un(0, 34, 1, 0)
			bZ.BackgroundColor3 = R.ButtonBg
			bZ.BorderSizePixel = 0
			bZ.ClearTextOnFocus = _F
			bZ.Font = Enum.Font.GothamMedium
			bZ.Text = bP(bG)
			bZ.TextColor3 = R.TextActive
			bZ.TextSize = 9
			bZ.TextXAlignment = Enum.TextXAlignment.Right
			local b0 = _iw("UICorner", bZ)
			b0.CornerRadius = UDim.new(0, 2)
			Z(bZ, "BackgroundColor3", "ButtonBg")
			Z(bZ, "TextColor3", "TextActive")
			local b1 = _iw("TextButton", bV)
			b1.LayoutOrder = 4
			b1.Size = _un(0, 11, 1, 0)
			b1.BackgroundTransparency = 1
			b1.AutoButtonColor = _F
			b1.Font = Enum.Font.GothamBold
			b1.Text = "+"
			b1.TextColor3 = R.TextMuted
			b1.TextSize = 10
			Z(b1, "TextColor3", "TextMuted")
			local b2 = _iw("Frame", s)
			b2.Size = _un(1, 0, 0, 2)
			b2.Position = _un(0, 0, 0, 16)
			b2.BackgroundColor3 = R.TrackBg
			b2.BorderSizePixel = 0
			Z(b2, "BackgroundColor3", "TrackBg")
			local b3 = bT(bG)
			local b4 = _iw("Frame", b2)
			b4.Size = _un(b3, 0, 1, 0)
			b4.BackgroundColor3 = R.TrackFill
			b4.BorderSizePixel = 0
			Z(b4, "BackgroundColor3", "TrackFill")
			local b5 = _iw("Frame", b2)
			b5.Size = _un(0, 5, 0, 5)
			b5.AnchorPoint = _v2(0.5, 0.5)
			b5.Position = _un(b3, 0, 0.5, 0)
			b5.BackgroundColor3 = R.ThumbWhite
			b5.BorderSizePixel = 0
			local b6 = _iw("UICorner", b5)
			b6.CornerRadius = UDim.new(1, 0)
			Z(b5, "BackgroundColor3", "ThumbWhite")
			local b7 = _iw("TextButton", b2)
			b7.Name = "DragHitZone"
			b7.AnchorPoint = _v2(0.5, 0.5)
			b7.Position = _un(0.5, 0, 0.5, 0)
			b7.Size = _un(1, 0, 0, 14)
			b7.BackgroundTransparency = 1
			b7.Text = ""
			b7.AutoButtonColor = _F
			b7.ZIndex = b2.ZIndex + 1
			local b8 = (bB and bB.Parent and bB.Parent.Name:match("^Mod_(.+)"))
			local b9 = bJ or (b8 and (b8 .. "_" .. bD)) or bD
			local b_ = bQ(bG, _F)
			local ca = bT(b_)
			local cb = _F
			local cc = nil
			local cd = nil
			local ce = nil
			local function cg(ci, cj, ck)
				b_ = ci
				ca = _mc(cj or bT(ci), 0, 1)
				if ck then
					I(b4, { Size = _un(ca, 0, 1, 0) }, 0.07)
					I(b5, { Position = _un(ca, 0, 0.5, 0) }, 0.07)
				else
					b4.Size = _un(ca, 0, 1, 0)
					b5.Position = _un(ca, 0, 0.5, 0)
				end
				bY.Text = G(bP(b_))
				ap(b9, b_)
				ap(bD, b_)
				if bI then
					bI(b_)
				end
			end
			local function ci(cj, ck)
				local tX = cc or b2.AbsolutePosition.X
				local tW = cd or _mx(1, b2.AbsoluteSize.X)
				local cl = u:IsKeyDown(Enum.KeyCode.LeftShift) or u:IsKeyDown(Enum.KeyCode.RightShift)
				local cm
				if (not ck) and cl and ce ~= nil then
					cm = _mc(ca + (((cj.Position.X - ce) / tW) * 0.2), 0, 1)
				else
					cm = _mc((cj.Position.X - tX) / tW, 0, 1)
				end
				ce = cj.Position.X
				local co = bQ(bR(cm), _T)
				local cp = bM and bT(co) or cm
				cg(co, cp, _T)
			end
			an(b9, bG, function(v)
				local cj = _tn(v)
				if cj == nil then
					cj = bG
				end
				b_ = bQ(cj, _F)
				ca = bT(b_)
				b4.Size = _un(ca, 0, 1, 0)
				b5.Position = _un(ca, 0, 0.5, 0)
				bY.Text = G(bP(b_))
				if bD ~= b9 then
					j.Settings[bD] = b_
				end
				if bI then
					bI(b_)
				end
			end)
			if bD ~= b9 and j.Settings[bD] == nil then
				j.Settings[bD] = b_
			end
			local function cj(ck)
				local cl = b_ + ck
				local cm = _mf(cl / bL + 0.5) * bL
				local co = bQ(cm, _F)
				cg(co, bT(co), _T)
			end
			bX.MouseEnter:Connect(function()
				bX.TextColor3 = R.TextActive
			end)
			bX.MouseLeave:Connect(function()
				bX.TextColor3 = R.TextMuted
			end)
			b1.MouseEnter:Connect(function()
				b1.TextColor3 = R.TextActive
			end)
			b1.MouseLeave:Connect(function()
				b1.TextColor3 = R.TextMuted
			end)
			bX.MouseButton1Click:Connect(function()
				cj(-bL)
			end)
			b1.MouseButton1Click:Connect(function()
				cj(bL)
			end)
			bY.MouseButton1Click:Connect(function()
				bZ.Text = bP(b_)
				bY.Visible = _F
				bZ.Visible = _T
				bZ:CaptureFocus()
			end)
			bZ.FocusLost:Connect(function(ck)
				local cl = bZ.Text
				bZ.Visible = _F
				bY.Visible = _T
				local cm = _tn(cl)
				if cm ~= nil then
					local co = bQ(cm, _F)
					cg(co, bT(co), _T)
				end
			end)
			b7.InputBegan:Connect(function(ck)
				if
					ck.UserInputType == Enum.UserInputType.MouseButton1
					or ck.UserInputType == Enum.UserInputType.Touch
				then
					cb = _T
					cc = b2.AbsolutePosition.X
					cd = _mx(1, b2.AbsoluteSize.X)
					ce = ck.Position.X
					ci(ck, _T)
				end
			end)
			u.InputEnded:Connect(function(ck)
				if
					ck.UserInputType == Enum.UserInputType.MouseButton1
					or ck.UserInputType == Enum.UserInputType.Touch
				then
					cb = _F
					cc = nil
					cd = nil
					ce = nil
				end
			end)
			u.InputChanged:Connect(function(ck)
				if
					cb
					and (
						ck.UserInputType == Enum.UserInputType.MouseMovement
						or ck.UserInputType == Enum.UserInputType.Touch
					)
				then
					ci(ck, _F)
				end
			end)
			ab("toggle", function(ts)
				local ck = _mf(24 * (0.8 + 0.2 * ts) + 0.5)
				local cl = _mf(12 * (0.85 + 0.15 * ts) + 0.5)
				local cm = _mc(_mf(9 * (0.8 + 0.2 * ts) + 0.5), 9, 13)
				local co = _mc(_mf(11 * (0.85 + 0.15 * ts) + 0.5), 10, 18)
				s.Size = _un(1, 0, 0, ck)
				bU.Size = _un(0.60, 0, 0, cl)
				bV.Size = _un(0.40, 0, 0, cl)
				bV.Position = _un(0.60, 0, 0, 0)
				bU.TextSize = cm
				bY.TextSize = cm
				bZ.TextSize = cm
				bZ.Size = _un(0, _mc(_mf(34 * (0.85 + 0.15 * ts) + 0.5), 30, 52), 1, 0)
				bX.Size = _un(0, co, 1, 0)
				b1.Size = _un(0, co, 1, 0)
				bX.TextSize = _mc(cm + 1, 10, 14)
				b1.TextSize = _mc(cm + 1, 10, 14)
				b2.Position = _un(0, 0, 0, _mf(ck * 0.67 + 0.5))
				b7.Size = _un(1, 0, 0, _mf(14 * ts + 0.5))
			end)
			return s
		end
		function UI.addColorOption(bB, bD, bE, bF, bG)
			local bH = _iw("Frame", bB)
			bH.Size = _un(1, 0, 0, 16)
			bH.BackgroundTransparency = 1
			local bI = _iw("TextLabel", bH)
			bI.Size = _un(1, -20, 1, 0)
			bI.Position = _un(0, 0, 0, 0)
			bI.BackgroundTransparency = 1
			bI.Font = Enum.Font.GothamMedium
			bI.RichText = _T
			bI.Text = G(bD)
			bI.TextColor3 = R.TextDim
			bI.TextSize = 10
			bI.TextXAlignment = Enum.TextXAlignment.Left
			Z(bI, "TextColor3", "TextDim")
			local bJ = bE or _cr(255, 255, 255)
			local bK = _iw("TextButton", bH)
			bK.Size = _un(0, 10, 0, 10)
			bK.Position = _un(1, -12, 0.5, -5)
			bK.BackgroundColor3 = bJ
			bK.BorderSizePixel = 0
			bK.Text = ""
			local bL = _iw("UICorner", bK)
			bL.CornerRadius = UDim.new(0, 2)
			local bM = _iw("UIStroke", bK)
			bM.Color = R.Border
			bM.Thickness = 1
			Z(bM, "Color", "Border")
			local bN = (bB and bB.Parent and bB.Parent.Name:match("^Mod_(.+)"))
			local bO = bG or (bN and (bN .. "_" .. bD .. "_Color")) or (bD .. "_Color")
			an(bO, { bJ.R, bJ.G, bJ.B }, function(v)
				if type(v) == "table" and #v >= 3 then
					bJ = _cn(v[1], v[2], v[3])
					bK.BackgroundColor3 = bJ
					if bF then
						_pc(bF, bJ, _F)
					end
				end
			end)
			bK.MouseButton1Click:Connect(function()
				bA(bK, bK.BackgroundColor3, function(bP)
					bJ = bP
					bK.BackgroundColor3 = bP
					ap(bO, { bP.R, bP.G, bP.B })
					if bF then
						bF(bP, _T)
					end
				end)
			end)
			ab("toggle", function(ts)
				local bP = _mf(18 * ts + 0.5)
				local sw = _mc(_mf(11 * ts + 0.5), 10, 22)
				bH.Size = _un(1, 0, 0, bP)
				bI.Size = _un(1, -(sw + 10), 1, 0)
				bI.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				bK.Size = _un(0, sw, 0, sw)
				bK.Position = _un(1, -(sw + 2), 0.5, -_mf(sw * 0.5))
			end)
			return bH
		end
		function UI.addButton(bB, bD, bE)
			local bF = _iw("TextButton", bB)
			bF.Size = _un(1, 0, 0, 22)
			bF.BackgroundColor3 = R.ButtonBg
			bF.BorderSizePixel = 0
			bF.AutoButtonColor = _F
			bF.Font = Enum.Font.GothamMedium
			bF.RichText = _F
			bF.Text = _ts(bD)
			bF.TextColor3 = R.ButtonText
			bF.TextSize = 10
			local bC = _iw("UICorner", bF)
			bC.CornerRadius = UDim.new(0, 2)
			local bS = _iw("UIStroke", bF)
			bS.Color = R.Border
			bS.Thickness = 1
			local bG = _F
			bF.MouseEnter:Connect(function()
				bG = _T
				I(bF, { BackgroundColor3 = R.HoverBg, TextColor3 = R.TextActive }, 0.1)
				I(bS, { Color = R.BorderActive }, 0.1)
			end)
			bF.MouseLeave:Connect(function()
				bG = _F
				I(bF, { BackgroundColor3 = R.ButtonBg, TextColor3 = R.ButtonText }, 0.1)
				I(bS, { Color = R.Border }, 0.1)
			end)
			bF.MouseButton1Click:Connect(function()
				I(bF, { BackgroundColor3 = R.BorderActive, TextColor3 = R.TextActive }, 0.08)
				I(bS, { Color = R.BorderActive }, 0.08)
				_tkd(0.1, function()
					if not bF or not bF.Parent then
						return
					end
					local bH = bG and R.HoverBg or R.ButtonBg
					local bI = bG and R.TextActive or R.ButtonText
					local bJ = bG and R.BorderActive or R.Border
					I(bF, { BackgroundColor3 = bH, TextColor3 = bI }, 0.14)
					I(bS, { Color = bJ }, 0.14)
				end)
				if bE then
					bE()
				end
			end)
			aa(function()
				bF.BackgroundColor3 = bG and R.HoverBg or R.ButtonBg
				bF.TextColor3 = bG and R.TextActive or R.ButtonText
				bS.Color = bG and R.BorderActive or R.Border
			end)
			ab("button", function(bs)
				bF.Size = _un(1, 0, 0, _mf(22 * bs + 0.5))
				bF.TextSize = _mc(_mf(10 * (0.78 + 0.22 * bs) + 0.5), 9, 15)
			end)
			return bF
		end
		function UI.addDropdown(bB, bD, bE, bF, bG, bH)
			local bI = _iw("Frame", bB)
			bI.Name = "Dropdown_" .. bD
			bI.Size = _un(1, -16, 0, 22)
			bI.Position = _un(0, 16, 0, 0)
			bI.BackgroundColor3 = R.InputBg
			bI.BorderSizePixel = 0
			bI.ClipsDescendants = _T
			local fC = _iw("UICorner", bI)
			fC.CornerRadius = UDim.new(0, 3)
			local fS = _iw("UIStroke", bI)
			fS.Color = R.Border
			fS.Thickness = 1
			Z(bI, "BackgroundColor3", "InputBg")
			Z(fS, "Color", "Border")
			local bJ = _iw("TextButton", bI)
			bJ.Size = _un(1, 0, 0, 22)
			bJ.BackgroundTransparency = 1
			bJ.Text = ""
			local bK = _iw("TextLabel", bJ)
			bK.Size = _un(0.35, 0, 1, 0)
			bK.Position = _un(0, 6, 0, 0)
			bK.BackgroundTransparency = 1
			bK.Font = Enum.Font.GothamMedium
			bK.RichText = _T
			bK.Text = G(bD)
			bK.TextColor3 = R.TextMuted
			bK.TextSize = 9
			bK.TextXAlignment = Enum.TextXAlignment.Left
			Z(bK, "TextColor3", "TextMuted")
			local bL = _iw("TextLabel", bJ)
			bL.Size = _un(0.60, -20, 1, 0)
			bL.Position = _un(0.37, 0, 0, 0)
			bL.BackgroundTransparency = 1
			bL.Font = Enum.Font.GothamMedium
			bL.RichText = _T
			bL.Text = G(_ts(bF or "All"))
			bL.TextColor3 = R.TextActive
			bL.TextSize = 9
			bL.TextXAlignment = Enum.TextXAlignment.Right
			Z(bL, "TextColor3", "TextActive")
			local bM = _iw("ImageLabel", bJ)
			bM.Size = _un(0, 8, 0, 8)
			bM.Position = _un(1, -14, 0.5, -4)
			bM.BackgroundTransparency = 1
			bM.Image = "rbxassetid://7733717755"
			bM.ImageColor3 = R.TextMuted
			bM.ScaleType = Enum.ScaleType.Fit
			local bN = _iw("ScrollingFrame", bI)
			bN.Size = _un(1, -4, 0, 100)
			bN.Position = _un(0, 2, 0, 24)
			bN.BackgroundTransparency = 1
			bN.BorderSizePixel = 0
			bN.ScrollBarThickness = 2
			bN.ScrollBarImageColor3 = R.BorderActive
			bN.CanvasSize = _un(0, 0, 0, 0)
			Z(bN, "ScrollBarImageColor3", "BorderActive")
			local bO = _iw("UIListLayout", bN)
			bO.Padding = UDim.new(0, 2)
			bO.SortOrder = Enum.SortOrder.LayoutOrder
			local bP = _F
			local bQ = _ts(bF or "All")
			local bR = (bB and bB.Parent and bB.Parent.Name:match("^Mod_(.+)"))
			local bT = bH or (bR and (bR .. "_" .. bD)) or bD
			local function bU()
				local bs = U.Button or 1
				local bV = _mf(22 * bs + 0.5)
				local bW = _mf(18 * bs + 0.5)
				local bX = _mc(_mf(9 * (0.8 + 0.2 * bs) + 0.5), 9, 14)
				return bs, bV, bW, bX
			end
			local function bV()
				for _, bW in _ip(bN:GetChildren()) do
					if bW:IsA("TextButton") then
						bW:Destroy()
					end
				end
				local _, bW, bX, bY = bU()
				local bZ = (type(bE) == "function") and bE() or (type(bE) == "table" and bE or {})
				for _, b0 in _ip(bZ) do
					local b1 = _ts(b0)
					local b2 = _iw("TextButton", bN)
					b2.Size = _un(1, -4, 0, bX)
					b2.BackgroundColor3 = (b1 == bQ) and R.BorderActive or R.ModuleBg
					b2.BackgroundTransparency = (b1 == bQ) and 0.5 or 0.8
					b2.BorderSizePixel = 0
					b2.Font = Enum.Font.GothamMedium
					b2.RichText = _T
					b2.Text = "  " .. b1
					b2.TextColor3 = (b1 == bQ) and R.TextActive or R.TextMuted
					b2.TextSize = bY
					b2.TextXAlignment = Enum.TextXAlignment.Left
					local b3 = _iw("UICorner", b2)
					b3.CornerRadius = UDim.new(0, 2)
					b2.MouseEnter:Connect(function()
						if b1 ~= bQ then
							I(b2, { BackgroundTransparency = 0.4, TextColor3 = R.TextActive }, 0.1)
						end
					end)
					b2.MouseLeave:Connect(function()
						if b1 ~= bQ then
							I(b2, { BackgroundTransparency = 0.8, TextColor3 = R.TextMuted }, 0.1)
						end
					end)
					b2.MouseButton1Click:Connect(function()
						bQ = b1
						bL.Text = G(b1)
						bP = _F
						local _, b4 = bU()
						I(bM, { Rotation = 0, ImageColor3 = R.TextMuted }, 0.12)
						I(bI, { Size = _un(1, -16, 0, b4) }, 0.15)
						ap(bT, b1)
						if bG then
							bG(b1, _T)
						end
					end)
				end
				bN.CanvasSize = _un(0, 0, 0, bO.AbsoluteContentSize.Y + 4)
				return bW
			end
			bJ.MouseButton1Click:Connect(function()
				bP = not bP
				local bs, bW = bU()
				if bP then
					bV()
					local bX = _mc(bO.AbsoluteContentSize.Y + 8, 20, _mf(110 * bs + 0.5))
					bN.Size = _un(1, -4, 0, bX)
					I(bM, { Rotation = 180, ImageColor3 = R.TextActive }, 0.12)
					I(bI, { Size = _un(1, -16, 0, bW + 4 + bX) }, 0.15)
				else
					I(bM, { Rotation = 0, ImageColor3 = R.TextMuted }, 0.12)
					I(bI, { Size = _un(1, -16, 0, bW) }, 0.15)
				end
			end)
			aa(function()
				bM.ImageColor3 = bP and R.TextActive or R.TextMuted
				if bP then
					bV()
				end
			end)
			ab("button", function(bs)
				local _, bW, _, bX = bU()
				bJ.Size = _un(1, 0, 0, bW)
				bK.TextSize = bX
				bL.TextSize = bX
				bN.Position = _un(0, 2, 0, bW + 2)
				if bP then
					bV()
					local bY = _mc(bO.AbsoluteContentSize.Y + 8, 20, _mf(110 * bs + 0.5))
					bN.Size = _un(1, -4, 0, bY)
					bI.Size = _un(1, -16, 0, bW + 4 + bY)
				else
					bI.Size = _un(1, -16, 0, bW)
				end
			end)
			an(bT, bQ, function(v)
				bQ = _ts(v)
				bL.Text = G(bQ)
				if bG then
					bG(bQ, _F)
				end
			end)
			return bI
		end
		function UI.addInput(bB, bD, bE, bF, bG)
			local bH = _iw("Frame", bB)
			bH.Size = _un(1, -16, 0, 22)
			bH.Position = _un(0, 16, 0, 0)
			bH.BackgroundColor3 = R.InputBg
			bH.BorderSizePixel = 0
			local fC = _iw("UICorner", bH)
			fC.CornerRadius = UDim.new(0, 3)
			local fS = _iw("UIStroke", bH)
			fS.Color = R.Border
			fS.Thickness = 1
			Z(bH, "BackgroundColor3", "InputBg")
			Z(fS, "Color", "Border")
			local bI = _iw("TextBox", bH)
			bI.Size = _un(1, -12, 1, 0)
			bI.Position = _un(0, 6, 0, 0)
			bI.BackgroundTransparency = 1
			bI.Font = Enum.Font.GothamMedium
			bI.RichText = _F
			bI.Text = bE or ""
			bI.PlaceholderText = bD or "Custom Name..."
			bI.PlaceholderColor3 = R.TextDim
			bI.TextColor3 = R.TextActive
			bI.TextSize = 9
			bI.TextXAlignment = Enum.TextXAlignment.Left
			bI.ClearTextOnFocus = _F
			Z(bI, "PlaceholderColor3", "TextDim")
			Z(bI, "TextColor3", "TextActive")
			ab("button", function(bs)
				bH.Size = _un(1, -16, 0, _mf(22 * bs + 0.5))
				bI.TextSize = _mc(_mf(9 * (0.8 + 0.2 * bs) + 0.5), 9, 14)
			end)
			local bJ = (bB and bB.Parent and bB.Parent.Name:match("^Mod_(.+)"))
			local bK = bG or (bJ and (bJ .. "_" .. (bD or "CustomName"))) or bD
			if bK then
				an(bK, bE or "", function(v)
					bI.Text = _ts(v)
					if bF then
						_pc(bF, bI.Text, _F)
					end
				end)
			end
			bI.FocusLost:Connect(function(bL)
				if bK then
					ap(bK, bI.Text)
				end
				if bF then
					bF(bI.Text, bL)
				end
			end)
			return bH, bI
		end
		function UI.addCustomNameInput(bB, bD, bE, bF, bG)
			return UI.addInput(bB, bD, bE, bF, bG)
		end
		local bB = { { Id = "Dashboard" }, { Id = "Visuals" }, { Id = "Combat" }, { Id = "Misc" }, {
			Id = "Lobby Statistics",
		}, {
			Id = "Configs",
		} }
		for bD, bE in _ip(bB) do
			bw(bE.Id, nil, bD)
		end
		bv("Dashboard")
		local bD = CTX.HypnosisV2(j, an)
		UI = bD.UI
		local bE = j.TabPages["Dashboard"]:FindFirstChild("Scroll")
		if bE then
			local _colL, _colR = UI.createTwoColumnLayout(bE)
			local _cardAcc = UI.createCard(_colL, "Account & Session", 1)
			local _pls = game:GetService("Players")
			local _lp = _pls and _pls.LocalPlayer
			local _uName = (_lp and _lp.DisplayName and _lp.DisplayName ~= "" and (_lp.DisplayName .. " (@" .. _lp.Name .. ")"))
				or (_lp and _lp.Name)
				or "Player"
			local _tier = (CTX.Premium and CTX.Premium.GetTierLabel and CTX.Premium:GetTierLabel())
				or (j.IsPremium and "PREMIUM" or "FREE")
			local _exec = (j.Executor and j.Executor ~= "" and j.Executor) or "Standard"
			local _lbUser = UI.addLabel(_cardAcc, "Player: " .. _uName)
			local _lbTier = UI.addLabel(_cardAcc, "Tier: " .. _tier)
			UI.addLabel(_cardAcc, "Game: Formula Apex")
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
				ae("Community", "Archive link (github.com/everylunchroo/katalyst-archive) copied!", "success")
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
				_pc(j.Unload)
				_pc(function()
					CTX.KatalystUI():Unload()
				end)
			end)
			if j.OnUIUpdate then
				j.OnUIUpdate(function()
					local _nt = (CTX.Premium and CTX.Premium.GetTierLabel and CTX.Premium:GetTierLabel())
						or (j.IsPremium and "PREMIUM" or "FREE")
					_lbUser:Set("Player: " .. _uName)
					_lbTier:Set("Tier: " .. _nt)
					_lbExec:Set("Executor: " .. ((j.Executor and j.Executor ~= "" and j.Executor) or _exec))
				end)
			end
		end
		local bF = {
			TorqueBoostOn = _F,
			TorqueMult = 1.45,
			ThrustBoostOn = _F,
			ThrustPower = 35,
			MaxBoostKPH = 420,
			GripOverrideOn = _F,
			GripMult = 1.80,
			NoTireWear = _F,
			AeroTuneOn = _F,
			DragScale = 40,
			DownforceBoost = 1.50,
			BrakeBoostOn = _F,
			BrakePower = 45,
			HighSpeedSteerOn = _F,
			MinSteerPct = 70,
			NoDamageOn = _F,
			NoPitLimiter = _F,
			AntiSpinOn = _F,
			FlipKeyEnabled = _T,
			ShowTelemetryHUD = _T,
			SpeedUnit = "AUTO",
			OptimizedRacingLine = _F,
			ShowDRSZones = _F,
			GhostOtherCars = _F,
			LockFOV = _F,
			TargetFOV = 80,
			CleanUI = _F,
			FixRacingLineLeak = _F,
			HideLobbyAndPreview = _F,
			HideScenery = _F,
			DisableTireSmoke = _F,
			DisableRainVFX = _F,
			DisableLegacyUI = _F,
			LowGraphicsLighting = _F,
			MuteOtherCars = _F,
		}
		local bG = {}
		local bH = j.TabPages["Visuals"]:FindFirstChild("Scroll")
		if bH then
			local bI, bJ = UI.createTwoColumnLayout(bH)
			local bK = UI.createCard(bI, "Telemetry & Strategy HUD", 1)
			local bL = UI.createFunctionModule(bK, "Telemetry HUD", "None", function(on)
				bF.ShowTelemetryHUD = on
				if bG.setHudVisible then
					bG.setHudVisible(on)
				end
			end, nil, nil, _T)
			an("Telemetry HUD_Enabled", _T, function(v)
				bF.ShowTelemetryHUD = (v == _T)
				if bG.setHudVisible then
					bG.setHudVisible(bF.ShowTelemetryHUD)
				end
			end)
			UI.addInlineChoices(bL, { "AUTO", "KPH", "MPH" }, 1, function(bM)
				bF.SpeedUnit = bM
			end, "Telemetry HUD_SpeedUnit")
			local bM = UI.createCard(bI, "Track & Racing Visuals", 2)
			local bN = UI.createFunctionModule(bM, "Optimized Racing Line", "None", function(on)
				bF.OptimizedRacingLine = on
				if bG.applyOptimizedRacingLine then
					bG.applyOptimizedRacingLine(on)
				end
			end)
			an("Optimized Racing Line_Enabled", _F, function(v)
				bF.OptimizedRacingLine = (v == _T)
				if bG.applyOptimizedRacingLine then
					bG.applyOptimizedRacingLine(bF.OptimizedRacingLine)
				end
			end)
			local bO = UI.createFunctionModule(bM, "DRS Zone Highlights", "None", function(on)
				bF.ShowDRSZones = on
				if bG.applyDRSZones then
					bG.applyDRSZones(on)
				end
			end)
			an("DRS Zone Highlights_Enabled", _F, function(v)
				bF.ShowDRSZones = (v == _T)
				if bG.applyDRSZones then
					bG.applyDRSZones(bF.ShowDRSZones)
				end
			end)
			local bP = UI.createFunctionModule(bM, "Ghost Other Vehicles", "None", function(on)
				bF.GhostOtherCars = on
				if bG.applyGhostOtherCars then
					bG.applyGhostOtherCars(on)
				end
			end)
			an("Ghost Other Vehicles_Enabled", _F, function(v)
				bF.GhostOtherCars = (v == _T)
				if bG.applyGhostOtherCars then
					bG.applyGhostOtherCars(bF.GhostOtherCars)
				end
			end)
			local bQ = UI.createCard(bJ, "Camera & Interface", 1)
			local bR = UI.createFunctionModule(bQ, "Custom FOV", "None", function(on)
				bF.LockFOV = on
				if not on and workspace.CurrentCamera then
					workspace.CurrentCamera.FieldOfView = 70
				end
			end)
			an("Custom FOV_Enabled", _F, function(v)
				bF.LockFOV = (v == _T)
				if not bF.LockFOV and workspace.CurrentCamera then
					workspace.CurrentCamera.FieldOfView = 70
				end
			end)
			UI.addSlider(bR, "Field of View", 60, 110, 80, _F, function(bT)
				bF.TargetFOV = bT
			end, "Custom FOV_Value")
			local bT = UI.createFunctionModule(bQ, "Clean Interface", "None", function(on)
				bF.CleanUI = on
				if bG.applyCleanUI then
					bG.applyCleanUI(on)
				end
			end)
			an("Clean Interface_Enabled", _F, function(v)
				bF.CleanUI = (v == _T)
				if bG.applyCleanUI then
					bG.applyCleanUI(bF.CleanUI)
				end
			end)
			UI.addButton(bT, "Toggle Car Spec Sheet (DriveValues)", function()
				if bG.toggleDriveValues then
					bG.toggleDriveValues()
				end
			end)
		end
		local bI = j.TabPages["Combat"]:FindFirstChild("Scroll")
		if bI then
			local bJ, bK = UI.createTwoColumnLayout(bI)
			local bL = UI.createCard(bJ, "Power & Drivetrain", 1)
			local bM = UI.createFunctionModule(bL, "Engine Torque Multiplier", "None", function(on)
				bF.TorqueBoostOn = on
				if not on and bG.resetTorqueMult then
					bG.resetTorqueMult()
				end
			end)
			an("Engine Torque Multiplier_Enabled", _F, function(v)
				bF.TorqueBoostOn = (v == _T)
				if not bF.TorqueBoostOn and bG.resetTorqueMult then
					bG.resetTorqueMult()
				end
			end)
			UI.addSlider(bM, "Torque Multiplier", 1.00, 3.00, 1.45, _T, function(bN)
				bF.TorqueMult = bN
			end, "Engine Torque Multiplier_Mult")
			local bN = UI.createFunctionModule(bL, "Straight-Line Thrust", "None", function(on)
				bF.ThrustBoostOn = on
			end)
			an("Straight-Line Thrust_Enabled", _F, function(v)
				bF.ThrustBoostOn = (v == _T)
			end)
			UI.addSlider(bN, "Thrust Power %", 5, 100, 35, _F, function(bO)
				bF.ThrustPower = bO
			end, "Straight-Line Thrust_Power")
			UI.addSlider(bN, "Speed Cap (KPH)", 260, 550, 420, _F, function(bO)
				bF.MaxBoostKPH = bO
			end, "Straight-Line Thrust_Cap")
			local bO = UI.createFunctionModule(bL, "Pit Limiter Override", "None", function(on)
				bF.NoPitLimiter = on
			end)
			an("Pit Limiter Override_Enabled", _F, function(v)
				bF.NoPitLimiter = (v == _T)
			end)
			local bP = UI.createCard(bJ, "Protection & Recovery", 2)
			local bQ = UI.createFunctionModule(bP, "Damage Protection", "None", function(on)
				bF.NoDamageOn = on
				if bG.applyNoDamage then
					bG.applyNoDamage(on)
				end
			end)
			an("Damage Protection_Enabled", _F, function(v)
				bF.NoDamageOn = (v == _T)
				if bG.applyNoDamage then
					bG.applyNoDamage(bF.NoDamageOn)
				end
			end)
			local bR = UI.createFunctionModule(bP, "Anti-Spin Stabilizer", "None", function(on)
				bF.AntiSpinOn = on
			end)
			an("Anti-Spin Stabilizer_Enabled", _F, function(v)
				bF.AntiSpinOn = (v == _T)
			end)
			local bT = UI.createFunctionModule(bP, "Quick Car Upright", "F", function(on)
				bF.FlipKeyEnabled = on
			end, nil, nil, _T)
			an("Quick Car Upright_Enabled", _T, function(v)
				bF.FlipKeyEnabled = (v == _T)
			end)
			UI.addButton(bT, "Upright Car Now [F]", function()
				if bG.uprightCar then
					bG.uprightCar()
				end
			end)
			local bU = UI.createCard(bK, "Grip, Aero & Handling", 1)
			local bV = UI.createFunctionModule(bU, "Tire Grip & Wear", "None", function(on)
				bF.GripOverrideOn = on
			end)
			an("Tire Grip & Wear_Enabled", _F, function(v)
				bF.GripOverrideOn = (v == _T)
			end)
			UI.addSlider(bV, "Grip Multiplier", 1.00, 3.00, 1.80, _T, function(bW)
				bF.GripMult = bW
			end, "Tire Grip & Wear_Mult")
			UI.addTextToggle(bV, "Zero Wear & Ignore Rain", _F, function(on)
				bF.NoTireWear = on
				if bG.refreshCarStats then
					bG.refreshCarStats()
				end
			end, "Tire Grip & Wear_NoWear")
			local bW = UI.createFunctionModule(bU, "Aero & Downforce", "None", function(on)
				bF.AeroTuneOn = on
				if bG.refreshCarStats then
					bG.refreshCarStats()
				end
			end)
			an("Aero & Downforce_Enabled", _F, function(v)
				bF.AeroTuneOn = (v == _T)
				if bG.refreshCarStats then
					bG.refreshCarStats()
				end
			end)
			UI.addSlider(bW, "Aero Drag Scale %", 0, 100, 40, _F, function(bX)
				bF.DragScale = bX
				if bF.AeroTuneOn and bG.refreshCarStats then
					bG.refreshCarStats()
				end
			end, "Aero & Downforce_Drag")
			UI.addSlider(bW, "Downforce Multiplier", 1.00, 3.00, 1.50, _T, function(bX)
				bF.DownforceBoost = bX
				if bF.AeroTuneOn and bG.refreshCarStats then
					bG.refreshCarStats()
				end
			end, "Aero & Downforce_DF")
			local bX = UI.createFunctionModule(bU, "Enhanced Braking", "None", function(on)
				bF.BrakeBoostOn = on
			end)
			an("Enhanced Braking_Enabled", _F, function(v)
				bF.BrakeBoostOn = (v == _T)
			end)
			UI.addSlider(bX, "Brake Power %", 10, 100, 45, _F, function(bY)
				bF.BrakePower = bY
			end, "Enhanced Braking_Power")
			local bY = UI.createFunctionModule(bU, "High-Speed Steering", "None", function(on)
				bF.HighSpeedSteerOn = on
				if bG.refreshCarStats then
					bG.refreshCarStats()
				end
			end)
			an("High-Speed Steering_Enabled", _F, function(v)
				bF.HighSpeedSteerOn = (v == _T)
				if bG.refreshCarStats then
					bG.refreshCarStats()
				end
			end)
			UI.addSlider(bY, "Min Steer Retained %", 25, 100, 70, _F, function(bZ)
				bF.MinSteerPct = bZ
				if bF.HighSpeedSteerOn and bG.refreshCarStats then
					bG.refreshCarStats()
				end
			end, "High-Speed Steering_MinSteer")
		end
		local bJ = j.TabPages["Misc"]:FindFirstChild("Scroll")
		if bJ then
			local bK, bL = UI.createTwoColumnLayout(bJ)
			local bM = UI.createCard(bK, "Race Mode Optimizers", 1)
			local bN = UI.createFunctionModule(bM, "RacingLine Leak Fix", "None", function(on)
				bF.FixRacingLineLeak = on
				if bG.applyRacingLineFix then
					bG.applyRacingLineFix(on)
				end
			end)
			an("RacingLine Leak Fix_Enabled", _F, function(v)
				bF.FixRacingLineLeak = (v == _T)
				if bG.applyRacingLineFix then
					bG.applyRacingLineFix(bF.FixRacingLineLeak)
				end
			end)
			local bO = UI.createFunctionModule(bM, "World & VFX Optimizer", "None", function(on)
				if not on then
					if bG.setLobbyHidden then
						bG.setLobbyHidden(_F)
					end
					if bG.setSceneryHidden then
						bG.setSceneryHidden(_F)
					end
					if bG.applyTireSmokeDisable then
						bG.applyTireSmokeDisable(_F)
					end
					if bG.applyRainVFXDisable then
						bG.applyRainVFXDisable(_F)
					end
					if bG.applyLegacyUIDisable then
						bG.applyLegacyUIDisable(_F)
					end
					if bG.applyLowGraphicsLighting then
						bG.applyLowGraphicsLighting(_F)
					end
				else
					if bF.HideLobbyAndPreview and bG.setLobbyHidden then
						bG.setLobbyHidden(_T)
					end
					if bF.HideScenery and bG.setSceneryHidden then
						bG.setSceneryHidden(_T)
					end
					if bF.DisableTireSmoke and bG.applyTireSmokeDisable then
						bG.applyTireSmokeDisable(_T)
					end
					if bF.DisableRainVFX and bG.applyRainVFXDisable then
						bG.applyRainVFXDisable(_T)
					end
					if bF.DisableLegacyUI and bG.applyLegacyUIDisable then
						bG.applyLegacyUIDisable(_T)
					end
					if bF.LowGraphicsLighting and bG.applyLowGraphicsLighting then
						bG.applyLowGraphicsLighting(_T)
					end
				end
			end)
			an("World & VFX Optimizer_Enabled", _F)
			UI.addTextToggle(bO, "Hide Lobby & PreviewStudio", _F, function(on)
				bF.HideLobbyAndPreview = on
				if bG.setLobbyHidden then
					bG.setLobbyHidden(on)
				end
			end, "World & VFX Optimizer_Lobby")
			UI.addTextToggle(bO, "Hide Track Scenery", _F, function(on)
				bF.HideScenery = on
				if bG.setSceneryHidden then
					bG.setSceneryHidden(on)
				end
			end, "World & VFX Optimizer_Scenery")
			UI.addTextToggle(bO, "Disable Tire Smoke [FE+]", _F, function(on)
				bF.DisableTireSmoke = on
				if bG.applyTireSmokeDisable then
					bG.applyTireSmokeDisable(on)
				end
			end, "World & VFX Optimizer_Smoke")
			UI.addTextToggle(bO, "Disable Rain VFX & Sound", _F, function(on)
				bF.DisableRainVFX = on
				if bG.applyRainVFXDisable then
					bG.applyRainVFXDisable(on)
				end
			end, "World & VFX Optimizer_Rain")
			UI.addTextToggle(bO, "Disable Legacy UI Scripts", _F, function(on)
				bF.DisableLegacyUI = on
				if bG.applyLegacyUIDisable then
					bG.applyLegacyUIDisable(on)
				end
			end, "World & VFX Optimizer_LegacyUI")
			UI.addTextToggle(bO, "Low Graphics Lighting", _F, function(on)
				bF.LowGraphicsLighting = on
				if bG.applyLowGraphicsLighting then
					bG.applyLowGraphicsLighting(on)
				end
			end, "World & VFX Optimizer_Lighting")
			local bP = UI.createFunctionModule(bM, "Audio Controls", "None", function(on)
				bF.MuteOtherCars = on
				if bG.applyMuteOtherCars then
					bG.applyMuteOtherCars(on)
				end
			end)
			an("Audio Controls_Enabled", _F, function(v)
				bF.MuteOtherCars = (v == _T)
				if bG.applyMuteOtherCars then
					bG.applyMuteOtherCars(bF.MuteOtherCars)
				end
			end)
			UI.addTextToggle(bP, "Mute Other Vehicles", _T, function(on)
				bF.MuteOtherCars = on
				if bG.applyMuteOtherCars then
					bG.applyMuteOtherCars(on)
				end
			end, "Audio Controls_MuteOthers")
			local bQ = UI.createCard(bL, "Menu Settings", 2)
			local bR = UI.createFunctionModule(bQ, "Performance Mode & Max FPS Cap", "None")
			an("Performance Mode & Max FPS Cap_Enabled", _F)
			UI.addSlider(bR, "Max FPS Cap", 30, 240, 144, _F)
			UI.addTextToggle(bR, "Performance Mode (Low Graphics)", _F)
			UI.addTextToggle(bR, "Smooth Plastic Textures", _F)
			UI.addTextToggle(bR, "Disable Shadows & CastShadow", _F)
			UI.addTextToggle(bR, "Disable Particles & Emitters", _F)
			UI.addTextToggle(bR, "Low Water Detail", _F)
			do
				local bT = (j.Settings["Mobile Keybinds_Enabled"] == _T)
				local bU = UI.createFunctionModule(bQ, "Mobile Keybinds", "None", function(bV)
					if j.RebuildMobileKeybinds then
						j.RebuildMobileKeybinds()
					end
				end, nil, nil, bT)
				an("Mobile Keybinds_Enabled", N)
				UI.addTextToggle(bU, "Auto-Show Bound Keys", _T, function()
					if j.RebuildMobileKeybinds then
						j.RebuildMobileKeybinds()
					end
				end, "Mobile Keybinds_AutoShow")
				UI.addTextToggle(bU, "Tap Bind Button to Pin", N, function()
					if j.RefreshAllBindButtons then
						j.RefreshAllBindButtons()
					end
				end, "Mobile Keybinds_TapToPin")
				UI.addTextToggle(bU, "Lock Button Positions", _F, nil, "Mobile Keybinds_LockPositions")
				UI.addSlider(bU, "Button Size", 34, 72, 46, _F, function()
					if j.RebuildMobileKeybinds then
						j.RebuildMobileKeybinds()
					end
				end, "Mobile Keybinds_ButtonSize")
				UI.addSlider(bU, "Button Transparency", 0, 80, 15, _F, function()
					if j.SyncMobileKeybindStates then
						j.SyncMobileKeybindStates()
					end
				end, "Mobile Keybinds_ButtonTransparency")
				UI.addButton(bU, "Reset Mobile Positions", function()
					if j.ResetMobileKeybindPositions then
						j.ResetMobileKeybindPositions()
					end
				end)
			end
			do
				local bT = _F
				local bU = nil
				local bV = nil
				local bW = nil
				local bX = nil
				local bY = nil
				local bZ = nil
				local b0 = _F
				an("Notifications_CustomAnchor", _F, function()
					if j.SyncNotificationSettings then
						j.SyncNotificationSettings()
					end
				end)
				local function b1()
					if not bU or not bU.Parent or b0 then
						return
					end
					local w, b2, b3, _, _, _, vp = j.ComputeNotifLayoutMetrics()
					local b4 = (b3.X.Scale * vp.X) + b3.X.Offset - (b2.X * w)
					local b5 = (b3.Y.Scale * vp.Y) + b3.Y.Offset - (b2.Y == 1 and 46 or 0)
					b4 = _mc(_mf(b4 + 0.5), 6, _mx(6, vp.X - w - 6))
					b5 = _mc(_mf(b5 + 0.5), 6, _mx(6, vp.Y - 46 - 6))
					bU.Size = _un(0, w, 0, 46)
					bU.Position = _un(0, b4, 0, b5)
				end
				if j.SetNotifDragPreviewSync then
					j.SetNotifDragPreviewSync(b1)
				end
				local function b2()
					if bU and bU.Parent then
						return bU
					end
					bU = _iw("Frame")
					bU.Name = "KatalystNotifDragBox"
					bU.AnchorPoint = _v2(0, 0)
					bU.Size = _un(0, 284, 0, 46)
					bU.BackgroundColor3 = R.WindowBg:Lerp(R.ModuleBg, 0.55)
					bU.BackgroundTransparency = 0.08
					bU.BorderSizePixel = 0
					bU.Active = _T
					bU.Visible = _F
					bU.ZIndex = 199
					bU.Parent = ad
					local b3 = _iw("UICorner", bU)
					b3.CornerRadius = UDim.new(0, 7)
					bV = _iw("UIStroke", bU)
					bV.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					bV.Color = R.Border:Lerp(R.Accent, 0.55)
					bV.Thickness = 1
					bW = _iw("Frame", bU)
					bW.AnchorPoint = _v2(0, 0.5)
					bW.Size = _un(0, 3, 1, -18)
					bW.Position = _un(0, 9, 0.5, 0)
					bW.BackgroundColor3 = R.Accent
					bW.BorderSizePixel = 0
					bW.ZIndex = 200
					local b4 = _iw("UICorner", bW)
					b4.CornerRadius = UDim.new(1, 0)
					bX = _iw("TextLabel", bU)
					bX.Size = _un(1, -44, 0, 14)
					bX.Position = _un(0, 20, 0, 8)
					bX.BackgroundTransparency = 1
					bX.Font = Enum.Font.GothamBold
					bX.Text = "Notification Placement"
					bX.TextColor3 = R.TextActive
					bX.TextSize = 11
					bX.TextXAlignment = Enum.TextXAlignment.Left
					bX.ZIndex = 200
					bY = _iw("TextLabel", bU)
					bY.Size = _un(1, -44, 0, 12)
					bY.Position = _un(0, 20, 0, 25)
					bY.BackgroundTransparency = 1
					bY.Font = Enum.Font.GothamMedium
					bY.Text = "Drag anywhere • Release to snap"
					bY.TextColor3 = R.TextDim
					bY.TextSize = 9
					bY.TextXAlignment = Enum.TextXAlignment.Left
					bY.ZIndex = 200
					bZ = _iw("TextButton", bU)
					bZ.AnchorPoint = _v2(1, 0)
					bZ.Size = _un(0, 18, 0, 18)
					bZ.Position = _un(1, -6, 0, 5)
					bZ.BackgroundTransparency = 1
					bZ.Font = Enum.Font.GothamMedium
					bZ.Text = "×"
					bZ.TextColor3 = R.TextMuted
					bZ.TextSize = 13
					bZ.ZIndex = 202
					aa(function()
						if not bU or not bU.Parent then
							return
						end
						bU.BackgroundColor3 = R.WindowBg:Lerp(R.ModuleBg, 0.55)
						if bV then
							bV.Color = R.Border:Lerp(R.Accent, 0.55)
						end
						if bW then
							bW.BackgroundColor3 = R.Accent
						end
						if bX then
							bX.TextColor3 = R.TextActive
						end
						if bY then
							bY.TextColor3 = R.TextDim
						end
						if bZ then
							bZ.TextColor3 = R.TextMuted
						end
					end)
					bZ.MouseButton1Click:Connect(function()
						ap("Notifications_DragPreview", _F)
						if j.Setters["Notifications_DragPreview"] then
							_pc(j.Setters["Notifications_DragPreview"], _F)
						elseif j.SetNotificationDragPreview then
							j.SetNotificationDragPreview(_F)
						end
					end)
					local b5 = nil
					local b6 = nil
					local b7, b8 = 0, 0
					local b9 = _F
					bU.InputBegan:Connect(function(b_)
						if
							b_.UserInputType ~= Enum.UserInputType.MouseButton1
							and b_.UserInputType ~= Enum.UserInputType.Touch
						then
							return
						end
						b0 = _T
						b5 = b_
						b6 = b_.Position
						b7 = bU.Position.X.Offset
						b8 = bU.Position.Y.Offset
						b9 = _F
					end)
					_tin(
						j.Connections,
						u.InputChanged:Connect(function(b_)
							if not b0 then
								return
							end
							if b_ == b5 or b_.UserInputType == Enum.UserInputType.MouseMovement then
								local ca = workspace.CurrentCamera or K
								local vp = ca and ca.ViewportSize or L or _v2(1280, 720)
								local w = bU.Size.X.Offset
								local cb = b_.Position - b6
								if _ma(cb.X) > 2 or _ma(cb.Y) > 2 then
									b9 = _T
								end
								local cc = _mc(_mf(b7 + cb.X + 0.5), 6, _mx(6, vp.X - w - 6))
								local cd = _mc(_mf(b8 + cb.Y + 0.5), 6, _mx(6, vp.Y - 46 - 6))
								bU.Position = _un(0, cc, 0, cd)
							end
						end)
					)
					_tin(
						j.Connections,
						u.InputEnded:Connect(function(b_)
							if not b0 then
								return
							end
							if
								b_ ~= b5
								and b_.UserInputType ~= Enum.UserInputType.MouseButton1
								and b_.UserInputType ~= Enum.UserInputType.Touch
							then
								return
							end
							b0 = _F
							b5 = nil
							if b9 and bU and bU.Parent then
								local ca = workspace.CurrentCamera or K
								local vp = ca and ca.ViewportSize or L or _v2(1280, 720)
								local w = bU.Size.X.Offset
								local cb = bU.Position.X.Offset
								local cc = bU.Position.Y.Offset
								local cd = cb + w * 0.5
								local ce = cc + 23
								local ax = (cd < vp.X * 0.35 and 0) or (cd > vp.X * 0.65 and 1) or 0.5
								local ay = (ce < vp.Y * 0.50 and 0) or 1
								local cg = (ax == 0 and cb) or (ax == 1 and (cb + w)) or cd
								local ci = (ay == 0 and cc) or (cc + 46)
								local xs = _mc(_mf((cg / _mx(vp.X, 1)) * 10000 + 0.5) / 10000, 0, 1)
								local ys = _mc(_mf((ci / _mx(vp.Y, 1)) * 10000 + 0.5) / 10000, 0, 1)
								ap("Notifications_CustomAnchor", { XScale = xs, YScale = ys, AlignX = ax, AlignY = ay })
								ap("Notifications_OffsetX", 0)
								ap("Notifications_OffsetY", 0)
								ap("Notifications_Placement", "Custom")
								if j.Setters["Notifications_OffsetX"] then
									_pc(j.Setters["Notifications_OffsetX"], 0)
								end
								if j.Setters["Notifications_OffsetY"] then
									_pc(j.Setters["Notifications_OffsetY"], 0)
								end
								if j.Setters["Notifications_Placement"] then
									_pc(j.Setters["Notifications_Placement"], "Custom")
								end
								if j.SyncNotificationSettings then
									j.SyncNotificationSettings()
								end
							end
						end)
					)
					return bU
				end
				function j.SetNotificationDragPreview(b3)
					if b3 == _T and not bT then
						j.Settings["Notifications_DragPreview"] = _F
						if bU and bU.Parent then
							bU.Visible = _F
						end
						return
					end
					if b3 == _T then
						local b4 = b2()
						b1()
						b4.Visible = _T
					else
						b0 = _F
						if bU and bU.Parent then
							bU.Visible = _F
						end
					end
				end
				function j.ResetNotificationSettings()
					local b3 = {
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
					for k, v in _pr(b3) do
						ap(k, v)
						if j.Setters[k] then
							_pc(j.Setters[k], v)
						end
					end
					if j.SyncNotificationSettings then
						j.SyncNotificationSettings(_T)
					end
					ae("Notifications", "Restored default notification settings.", "info")
				end
				local b3 = UI.createFunctionModule(bQ, "Notifications", "None", function()
					if j.SyncNotificationSettings then
						j.SyncNotificationSettings(_T)
					end
				end, nil, nil, _T)
				UI.addDropdown(
					b3,
					"Placement",
					{ "Bottom Right", "Bottom Left", "Bottom Center", "Top Right", "Top Left", "Top Center", "Custom" },
					"Bottom Right",
					function()
						if j.SyncNotificationSettings then
							j.SyncNotificationSettings()
						end
					end,
					"Notifications_Placement"
				)
				UI.addTextToggle(b3, "Drag Placement", _F, function(v)
					if j.SetNotificationDragPreview then
						j.SetNotificationDragPreview(v)
					end
				end, "Notifications_DragPreview")
				UI.addTextToggle(b3, "Only When Menu Open", _F, function()
					if j.SyncNotificationVisibility then
						j.SyncNotificationVisibility()
					end
				end, "Notifications_OnlyWhenMenuOpen")
				UI.addTextToggle(b3, "Show Progress Bar", _T, function()
					if j.SyncNotificationSettings then
						j.SyncNotificationSettings()
					end
				end, "Notifications_ShowProgress")
				UI.addTextToggle(b3, "Keybind Toggle Alerts", _T, nil, "Notifications_KeybindAlerts")
				UI.addSlider(b3, "Offset X", -400, 400, 0, _F, function()
					if j.SyncNotificationSettings then
						j.SyncNotificationSettings()
					end
				end, "Notifications_OffsetX")
				UI.addSlider(b3, "Offset Y", -400, 400, 0, _F, function()
					if j.SyncNotificationSettings then
						j.SyncNotificationSettings()
					end
				end, "Notifications_OffsetY")
				UI.addSlider(b3, "Max Visible", 1, 8, 4, _F, function()
					if j.SyncNotificationSettings then
						j.SyncNotificationSettings()
					end
				end, "Notifications_MaxVisible")
				UI.addSlider(b3, "Duration (s)", 1.0, 10.0, 3.2, _T, nil, "Notifications_Duration")
				UI.addSlider(b3, "Transparency (%)", 0, 80, 5, _F, function()
					if j.SyncNotificationSettings then
						j.SyncNotificationSettings()
					end
				end, "Notifications_Transparency")
				UI.addButton(b3, "Preview Notification", function()
					if j.Settings["Notifications_Enabled"] == _F then
						return
					end
					ae("Notifications", "Preview notification at active placement.", "info")
				end)
				UI.addButton(b3, "Reset Notification Settings", function()
					if j.ResetNotificationSettings then
						j.ResetNotificationSettings()
					end
				end)
				j.DefaultSettings["Notifications_DragPreview"] = _F
				j.Settings["Notifications_DragPreview"] = _F
				if j.Setters["Notifications_DragPreview"] then
					_pc(j.Setters["Notifications_DragPreview"], _F)
				end
				if j.SyncNotificationSettings then
					j.SyncNotificationSettings(_T)
				end
				task.defer(function()
					bT = _T
				end)
			end
			if j.RebuildMobileKeybinds then
				_pc(j.RebuildMobileKeybinds)
			end
		end
		local bK = {}
		local bL = j.TabPages["Lobby Statistics"]:FindFirstChild("Scroll")
		if bL then
			local bM, bN = UI.createTwoColumnLayout(bL)
			local bO = UI.createCard(bM, "Session & Weather Telemetry", 1)
			local function bP(bQ, bR, bT)
				if type(bQ) == "table" and bQ._sec then
					local bU = bQ._sec:AddLabel(_ts(bR) .. ": " .. _ts(bT or "--"))
					local bV = _ts(bT or "--")
					return _sm({}, {
						__index = function(_, k)
							if k == "Text" then
								return bV
							end
							return nil
						end,
						__newindex = function(_, k, v)
							if k == "Text" then
								bV = _ts(v)
								_pc(function()
									if bU and type(bU.SetText) == "function" then
										bU:SetText(_ts(bR) .. ": " .. bV)
									end
								end)
							end
						end,
					})
				end
				local bU = _iw("Frame", bQ)
				bU.Size = _un(1, 0, 0, 22)
				bU.BackgroundTransparency = 1
				local bV = _iw("TextLabel", bU)
				bV.Size = _un(0.48, 0, 1, 0)
				bV.BackgroundTransparency = 1
				bV.Font = Enum.Font.GothamMedium
				bV.Text = bR
				bV.TextSize = 11
				bV.TextColor3 = R.TextDim
				bV.TextXAlignment = Enum.TextXAlignment.Left
				Z(bV, "TextColor3", "TextDim")
				local bW = _iw("TextLabel", bU)
				bW.Size = _un(0.52, 0, 1, 0)
				bW.Position = _un(0.48, 0, 0, 0)
				bW.BackgroundTransparency = 1
				bW.Font = Enum.Font.RobotoMono
				bW.Text = bT or "--"
				bW.TextSize = 11
				bW.TextColor3 = R.TextActive
				bW.TextXAlignment = Enum.TextXAlignment.Right
				Z(bW, "TextColor3", "TextActive")
				return bW
			end
			bK.Track = bP(bO, "Active Track", "--")
			bK.Weather = bP(bO, "Weather / Rain", "0%")
			bK.BestTyre = bP(bO, "Optimal Compound", "SLICKS (100%)")
			bK.DRS = bP(bO, "DRS Status", "OFF")
			bK.Vehicles = bP(bO, "Active Vehicles", "0")
			bK.FPS = bP(bO, "Client FPS", "60")
			local bQ = UI.createCard(bN, "Grid Standings (Laps / Cuts)", 1)
			bK.GridLabels = {}
			for _gi = 1, 12 do
				bK.GridLabels[_gi] = UI.addLabel(bQ, _gi == 1 and "Waiting for session telemetry..." or " ")
			end
		end
		local function _buildConfigsTab()
			local _scr = j.TabPages["Configs"]:FindFirstChild("Scroll")
			if not _scr then
				return
			end
			local _colL, _colR = UI.createTwoColumnLayout(_scr)
			local _cardProf = UI.createCard(_colL, "Active Profile & Management", 1)
			local _lbAct = UI.addLabel(_cardProf, "Active Profile: " .. (ak.Active or "Default"):upper())
			local _lbCnt = UI.addLabel(_cardProf, "Saved Profiles: 1 Profile")
			local _cfgName = ""
			local _cfgJson = ""
			local function _cfgNames()
				local _out = {}
				for k in _pr(ak.Configs) do
					_tin(_out, k)
				end
				table.sort(_out, function(a, b)
					if a == ak.Active then
						return _T
					end
					if b == ak.Active then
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
			local _cfgDrop = UI.addDropdown(_cardProf, "Load Saved Profile", _cfgNames, ak.Active or "Default", function(name, isUser)
				if isUser and name and name ~= ak.Active and ak.Configs[name] then
					ak.ApplyConfig(name)
					if _refFn then
						_refFn()
					end
				end
			end)
			UI.addInput(_cardProf, "Config Name", "", function(v)
				_cfgName = _ts(v or "")
			end)
			UI.addButton(_cardProf, "Create Config", function()
				if ak.CreateConfig(_cfgName) and _refFn then
					_refFn()
				end
			end)
			UI.addButton(_cardProf, "Save Active Config", function()
				ak.SaveActive(_F)
				if _refFn then
					_refFn()
				end
			end)
			UI.addButton(_cardProf, "Rename Active Config", function()
				if ak.RenameConfig(_cfgName) and _refFn then
					_refFn()
				end
			end)
			UI.addButton(_cardProf, "Delete Active Config", function()
				if ak.DeleteConfig() and _refFn then
					_refFn()
				end
			end)
			local _cardIO = UI.createCard(_colR, "Import / Export", 1)
			UI.addInput(_cardIO, "Paste Config JSON", "", function(v)
				_cfgJson = _ts(v or "")
			end)
			UI.addButton(_cardIO, "Export Active Config to Clipboard", function()
				_pc(function()
					local _es = ak.Configs[ak.Active] or {}
					local _et = game:GetService("HttpService"):JSONEncode(_es)
					if setclipboard then
						setclipboard(_et)
					elseif toclipboard then
						toclipboard(_et)
					end
				end)
				ae("Configs", "Config JSON copied to clipboard.", "info")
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
				if ak.ImportJson(_es, _cfgName) and _refFn then
					_refFn()
				end
			end)
			UI.addButton(_cardIO, "Reset to Factory Defaults", function()
				if ak.ResetToFactory then
					ak.ResetToFactory()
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
				if j.SetUIScale then
					j.SetUIScale(v)
				end
			end, "UI_MenuScale")
			UI.addButton(_cardUI, "Reset Menu Scale", function()
				ap("UI_MenuScale", 1.00)
				_pc(function()
					CTX.KatalystUI():SetScale(1.00)
				end)
				if j.Setters and j.Setters["UI_MenuScale"] then
					_pc(j.Setters["UI_MenuScale"], 1.00)
				end
				ae("UI Settings", "Reset Menu scale to 1.00x.", "info")
			end)
			UI.addButton(_cardUI, "Unload Script & Kill UI", function()
				_pc(j.Unload)
				_pc(function()
					CTX.KatalystUI():Unload()
				end)
			end)
			local function _doRefresh()
				local _act = ak.Active or "DEFAULT"
				_lbAct:Set("Active Profile: " .. _act:upper())
				local _n = 0
				for _ in _pr(ak.Configs) do
					_n = _n + 1
				end
				_lbCnt:Set("Saved Profiles: " .. _ts(_n) .. (_n == 1 and " Profile" or " Profiles"))
				if _cfgDrop and _cfgDrop.Refresh then
					_cfgDrop:Refresh(_cfgNames())
					_cfgDrop:SetValue(ak.Active or "Default")
				end
			end
			_refFn = _doRefresh
			j.RefreshConfigsUI = _doRefresh
			_doRefresh()
		end
		_buildConfigsTab()
		function j.InitRaceModeSuite()
			local bN = game:GetService("Players")
			local bO = game:GetService("RunService")
			local bP = game:GetService("UserInputService")
			local bQ = game:GetService("ReplicatedStorage")
			local bR = game:GetService("CollectionService")
			local bT = game:GetService("Lighting")
			local bU = game:GetService("SoundService")
			local lp = bN.LocalPlayer
			local bV = lp:WaitForChild("PlayerGui")
			local bW = lp:WaitForChild("PlayerScripts")
			local function bX(fn, ...)
				local ok, bY = _pc(fn, ...)
				return ok and bY or nil
			end
			local function bY()
				local bZ = lp:FindFirstChild("CarObject")
				if bZ and bZ:IsA("ObjectValue") and bZ.Value then
					return bZ.Value
				end
				if lp.Character then
					local b0 = lp.Character:FindFirstChildOfClass("Humanoid")
					if b0 and b0.SeatPart then
						local b1 = b0.SeatPart:FindFirstAncestorOfClass("Model")
						if b1 and b1:FindFirstChild("DriveSeat") then
							return b1
						end
					end
				end
				return nil
			end
			local function bZ()
				return bV:FindFirstChild("A-Chassis Interface")
			end
			local function b0(b1, b2)
				local r = _mc(_tn(b2) or 0, 0, 100)
				local c = _slw(_ts(b1 or ""))
				local b3
				if c == "inters" then
					if r <= 15 then
						b3 = r * (1 / 150) + 0.8
					elseif r <= 40 then
						b3 = (r - 15) * 0.004 + 0.9
					elseif r <= 70 then
						b3 = 1 - (r - 40) * 0.015
					else
						b3 = 0.55 - (r - 70) * (1 / 300)
					end
				elseif c == "wets" then
					if r <= 15 then
						b3 = r * (0.08 / 15) + 0.6
					elseif r <= 40 then
						b3 = (r - 15) * 0.0004 + 0.68
					elseif r <= 60 then
						b3 = (r - 40) * 0.003 + 0.69
					elseif r <= 70 then
						b3 = (r - 60) * 0.025 + 0.75
					else
						b3 = 1 - (r - 70) * 0.004
					end
				else
					if r <= 15 then
						b3 = 1 - r * (1 / 150)
					elseif r <= 70 then
						b3 = 0.9 - (r - 15) * (0.7 / 55)
					else
						b3 = 0.2 - (r - 70) * (1 / 300)
					end
				end
				return _mc(b3, 0.1, 1)
			end
			local function b1(b2)
				local gS = b0("slick", b2)
				local gI = b0("inters", b2)
				local gW = b0("wets", b2)
				if gW >= gI and gW >= gS then
					return "WETS", gW
				elseif gI >= gS then
					return "INTERS", gI
				end
				return "SLICKS", gS
			end
			local b2 = { car = nil, seat = nil, attach = nil, vecForce = nil }
			local function b3()
				if b2.vecForce and b2.vecForce.Parent then
					b2.vecForce:Destroy()
				end
				if b2.attach and b2.attach.Parent then
					b2.attach:Destroy()
				end
				b2.car, b2.seat, b2.attach, b2.vecForce = nil, nil, nil, nil
			end
			local function b4(b5)
				if not b5 then
					b3()
					return nil
				end
				local b6 = b5:FindFirstChild("DriveSeat")
				if not b6 or not b6:IsA("BasePart") then
					b3()
					return nil
				end
				if b2.car == b5 and b2.vecForce and b2.vecForce.Parent then
					return b2
				end
				b3()
				local b7 = _iw("Attachment")
				b7.Name = "__HypRM_Attach"
				b7.Parent = b6
				local vf = _iw("VectorForce")
				vf.Name = "__HypRM_Force"
				vf.Attachment0 = b7
				vf.RelativeTo = Enum.ActuatorRelativeTo.World
				vf.ApplyAtCenterOfMass = _T
				vf.Force = _V3.zero
				vf.Parent = b6
				b2.car, b2.seat, b2.attach, b2.vecForce = b5, b6, b7, vf
				return b2
			end
			local b5 = {}
			local function b6(b7)
				if not b7 or b5[b7] then
					return b5[b7]
				end
				local b = {}
				local b8 = b7:FindFirstChild("Information")
				local df = b8 and b8:FindFirstChild("DownforceInfo")
				if df then
					b.Drag = df:FindFirstChild("Drag") and df.Drag.Value or nil
					b.FDownforce = df:FindFirstChild("FDownforce") and df.FDownforce.Value or nil
					b.RDownforce = df:FindFirstChild("RDownforce") and df.RDownforce.Value or nil
				end
				local wi = b8 and b8:FindFirstChild("WheelInfo")
				if wi then
					b.FWear = wi:FindFirstChild("FWearSpeed") and wi.FWearSpeed.Value or nil
					b.RWear = wi:FindFirstChild("RWearSpeed") and wi.RWearSpeed.Value or nil
					b.FTarget = wi:FindFirstChild("FTargetFriction") and wi.FTargetFriction.Value or nil
					b.RTarget = wi:FindFirstChild("RTargetFriction") and wi.RTargetFriction.Value or nil
				end
				local b9 = b7:FindFirstChild("A-Chassis Tune")
				local b_ = b9 and bX(require, b9)
				if type(b_) == "table" then
					b.tune = b_
					b.SteerDecay = b_.SteerDecay
					b.MinSteer = b_.MinSteer
					b.SteerSpeed = b_.SteerSpeed
					b.ReturnSpeed = b_.ReturnSpeed
					b.IdleRPM = _tn(b_.IdleRPM) or 5000
					b.Redline = _tn(b_.Redline) or 13000
				end
				b5[b7] = b
				return b
			end
			local function b7(b8)
				local b = b8 and b5[b8]
				if not b then
					return
				end
				local b9 = b8:FindFirstChild("Information")
				local df = b9 and b9:FindFirstChild("DownforceInfo")
				if df then
					if b.Drag and df:FindFirstChild("Drag") then
						df.Drag.Value = b.Drag
					end
					if b.FDownforce and df:FindFirstChild("FDownforce") then
						df.FDownforce.Value = b.FDownforce
					end
					if b.RDownforce and df:FindFirstChild("RDownforce") then
						df.RDownforce.Value = b.RDownforce
					end
				end
				local wi = b9 and b9:FindFirstChild("WheelInfo")
				if wi then
					if b.FWear and wi:FindFirstChild("FWearSpeed") then
						wi.FWearSpeed.Value = b.FWear
					end
					if b.RWear and wi:FindFirstChild("RWearSpeed") then
						wi.RWearSpeed.Value = b.RWear
					end
				end
				if type(b.tune) == "table" then
					if b.SteerDecay then
						b.tune.SteerDecay = b.SteerDecay
					end
					if b.MinSteer then
						b.tune.MinSteer = b.MinSteer
					end
					if b.SteerSpeed then
						b.tune.SteerSpeed = b.SteerSpeed
					end
					if b.ReturnSpeed then
						b.tune.ReturnSpeed = b.ReturnSpeed
					end
				end
			end
			local function b8(b9)
				if not b9 then
					return
				end
				local b = b6(b9)
				if not b then
					return
				end
				local b_ = b9:FindFirstChild("Information")
				local df = b_ and b_:FindFirstChild("DownforceInfo")
				if df then
					if bF.AeroTuneOn then
						if b.Drag and df:FindFirstChild("Drag") then
							df.Drag.Value = b.Drag * (bF.DragScale / 100)
						end
						if b.FDownforce and df:FindFirstChild("FDownforce") then
							df.FDownforce.Value = b.FDownforce * bF.DownforceBoost
						end
						if b.RDownforce and df:FindFirstChild("RDownforce") then
							df.RDownforce.Value = b.RDownforce * bF.DownforceBoost
						end
					else
						if b.Drag and df:FindFirstChild("Drag") then
							df.Drag.Value = b.Drag
						end
						if b.FDownforce and df:FindFirstChild("FDownforce") then
							df.FDownforce.Value = b.FDownforce
						end
						if b.RDownforce and df:FindFirstChild("RDownforce") then
							df.RDownforce.Value = b.RDownforce
						end
					end
				end
				local wi = b_ and b_:FindFirstChild("WheelInfo")
				if wi then
					if bF.NoTireWear then
						if wi:FindFirstChild("FWearSpeed") then
							wi.FWearSpeed.Value = 0
						end
						if wi:FindFirstChild("RWearSpeed") then
							wi.RWearSpeed.Value = 0
						end
					else
						if b.FWear and wi:FindFirstChild("FWearSpeed") then
							wi.FWearSpeed.Value = b.FWear
						end
						if b.RWear and wi:FindFirstChild("RWearSpeed") then
							wi.RWearSpeed.Value = b.RWear
						end
					end
				end
				if type(b.tune) == "table" then
					if bF.HighSpeedSteerOn then
						b.tune.MinSteer = bF.MinSteerPct
						b.tune.SteerDecay = _mx((b.SteerDecay or 450) * 1.6, 700)
						b.tune.SteerSpeed = _mx((b.SteerSpeed or 0.11) * 1.35, 0.16)
						b.tune.ReturnSpeed = _mx((b.ReturnSpeed or 0.13) * 1.35, 0.18)
					else
						if b.MinSteer then
							b.tune.MinSteer = b.MinSteer
						end
						if b.SteerDecay then
							b.tune.SteerDecay = b.SteerDecay
						end
						if b.SteerSpeed then
							b.tune.SteerSpeed = b.SteerSpeed
						end
						if b.ReturnSpeed then
							b.tune.ReturnSpeed = b.ReturnSpeed
						end
					end
				end
			end
			local b9 = {}
			local function b_(ca, cb, cc)
				if cc then
					if b9[ca] then
						return
					end
					local cd = {}
					for _, ce in _ip(cb) do
						if ce then
							for _, cg in _ip(ce:GetDescendants()) do
								if cg:IsA("BasePart") then
									cd[#cd + 1] = { cg, "LocalTransparencyModifier", cg.LocalTransparencyModifier }
									cg.LocalTransparencyModifier = 1
								elseif cg:IsA("Decal") or cg:IsA("Texture") then
									cd[#cd + 1] = { cg, "Transparency", cg.Transparency }
									cg.Transparency = 1
								elseif cg:IsA("Light") or cg:IsA("ParticleEmitter") then
									cd[#cd + 1] = { cg, "Enabled", cg.Enabled }
									cg.Enabled = _F
								end
							end
						end
					end
					b9[ca] = cd
				else
					local cd = b9[ca]
					if not cd then
						return
					end
					for _, r in _ip(cd) do
						if r[1] and r[1].Parent then
							_pc(function()
								r[1][r[2]] = r[3]
							end)
						end
					end
					b9[ca] = nil
				end
			end
			local ca = nil
			local cb = {}
			local function cc()
				cb = {}
				local cd = workspace:FindFirstChild("Nodes")
				if not cd then
					return
				end
				for _, ce in _ip(cd:GetChildren()) do
					if ce:IsA("BasePart") then
						local sv = ce:FindFirstChild("Speed")
						local cg = sv and _tn(sv.Value) or 0
						cb[#cb + 1] = { part = ce, pos = ce.Position, speed = cg, nType = (cg > 0 and cg < 320) and 1
							or 0 }
					end
				end
			end
			local function cd(on)
				local rl = bW:FindFirstChild("RacingLine")
				if rl and rl:IsA("LocalScript") then
					if on then
						if ca == nil then
							ca = rl.Disabled
						end
						rl.Disabled = _T
					elseif not bF.OptimizedRacingLine and ca ~= nil then
						rl.Disabled = ca
						ca = nil
					end
				end
			end
			local function ce(on)
				local rl = bW:FindFirstChild("RacingLine")
				if on then
					if rl and rl:IsA("LocalScript") then
						if ca == nil then
							ca = rl.Disabled
						end
						rl.Disabled = _T
					end
					cc()
					for _, e in _ip(cb) do
						if e.part and e.part.Parent then
							e.part.Transparency = 0.25
							e.part.Material = Enum.Material.SmoothPlastic
						end
					end
				else
					for _, e in _ip(cb) do
						if e.part and e.part.Parent then
							e.part.Transparency = 1
						end
					end
					if not bF.FixRacingLineLeak and rl and rl:IsA("LocalScript") and ca ~= nil then
						rl.Disabled = ca
						ca = nil
					end
				end
			end
			local cg = {}
			local function ci(on)
				for _, b in _ip(cg) do
					if b and b.Parent then
						b:Destroy()
					end
				end
				cg = {}
				if not on then
					return
				end
				local cj = workspace:FindFirstChild("DRS")
				if not cj then
					return
				end
				for _, p in _ip(cj:GetChildren()) do
					if p:IsA("BasePart") then
						local ck = _iw("SelectionBox")
						ck.Adornee = p
						ck.LineThickness = 0.08
						ck.SurfaceTransparency = 0.72
						local n = string.upper(p.Name)
						local cl = n:find("DETECT") and _cr(0, 210, 255)
							or (n == "DISABLE" and _cr(255, 70, 70) or _cr(80, 255, 110))
						ck.Color3 = cl
						ck.SurfaceColor3 = cl
						ck.Parent = p
						cg[#cg + 1] = ck
					end
				end
			end
			local cj = {}
			local function ck(on)
				local cl = bY()
				if not on then
					for p, o in _pr(cj) do
						if p and p.Parent then
							p.LocalTransparencyModifier = o
						end
					end
					cj = {}
					return
				end
				local cm = workspace:FindFirstChild("Vehicles")
				if not cm then
					return
				end
				for _, c in _ip(cm:GetChildren()) do
					if c ~= cl then
						for _, d in _ip(c:GetDescendants()) do
							if d:IsA("BasePart") then
								if cj[d] == nil then
									cj[d] = d.LocalTransparencyModifier
								end
								d.LocalTransparencyModifier = 0.8
							end
						end
					end
				end
			end
			local cl = {}
			local function cm(on)
				local co = bY()
				if not on then
					for s, o in _pr(cl) do
						if s and s.Parent then
							s.Volume = o
						end
					end
					cl = {}
					return
				end
				local cp = workspace:FindFirstChild("Vehicles")
				if not cp then
					return
				end
				for _, c in _ip(cp:GetChildren()) do
					if c ~= co then
						for _, d in _ip(c:GetDescendants()) do
							if d:IsA("Sound") then
								if cl[d] == nil then
									cl[d] = d.Volume
								end
								d.Volume = 0
							end
						end
					end
				end
			end
			local co = {}
			local function cp(on)
				if on then
					for _, w in _ip(bR:GetTagged("DamageWalls")) do
						if w:IsA("BasePart") then
							if co[w] == nil then
								co[w] = w.CanTouch
							end
							w.CanTouch = _F
						end
					end
				else
					for w, o in _pr(co) do
						if w and w.Parent then
							_pc(function()
								w.CanTouch = o
							end)
						end
					end
					co = {}
				end
			end
			local function cq(on)
				local ac = bZ()
				if ac then
					local sm = ac:FindFirstChild("Smoke [FE+]")
					if sm and sm:IsA("LocalScript") then
						sm.Disabled = on
					end
				end
				local cr = workspace:FindFirstChild("Vehicles")
				if cr then
					for _, c in _ip(cr:GetChildren()) do
						local ws = c:FindFirstChild("Wheels")
						if ws then
							for _, w in _ip(ws:GetChildren()) do
								local pe = w:FindFirstChild("Smoke")
								if pe and pe:IsA("ParticleEmitter") then
									pe.Enabled = not on
								end
							end
						end
					end
				end
			end
			local function cr(on)
				local function cs(ct)
					if not ct then
						return
					end
					for _, cu in _ip({ "RainStraight", "RainTopDown" }) do
						local pe = ct:FindFirstChild(cu)
						if pe and pe:IsA("ParticleEmitter") then
							pe.Enabled = not on
							if on then
								pe.Rate = 0
							end
						end
					end
				end
				if workspace.CurrentCamera then
					cs(workspace.CurrentCamera:FindFirstChild("__RainEmitter"))
				end
				cs(workspace:FindFirstChild("__RainEmitter"))
				local sg = bU:FindFirstChild("__RainSoundGroup")
				if sg then
					sg.Volume = on and 0 or 1
				end
			end
			local cs = {}
			local function ct(on)
				local rg = bV:FindFirstChild("RaceGui")
				local oc = rg and rg:FindFirstChild("oldcontainer")
				if not oc then
					return
				end
				if on then
					for _, d in _ip(oc:GetDescendants()) do
						if d:IsA("LocalScript") then
							if cs[d] == nil then
								cs[d] = d.Disabled
							end
							d.Disabled = _T
						end
					end
				else
					for s, o in _pr(cs) do
						if s and s.Parent then
							s.Disabled = o
						end
					end
					cs = {}
				end
			end
			local cu = nil
			local function cv(on)
				if on then
					if not cu then
						cu = { GlobalShadows = bT.GlobalShadows, Effects = {} }
						for _, c in _ip(bT:GetChildren()) do
							if c:IsA("PostEffect") then
								cu.Effects[c] = c.Enabled
							end
						end
					end
					bT.GlobalShadows = _F
					for e in _pr(cu.Effects) do
						if e and e.Parent then
							e.Enabled = _F
						end
					end
				elseif cu then
					bT.GlobalShadows = cu.GlobalShadows
					for e, o in _pr(cu.Effects) do
						if e and e.Parent then
							e.Enabled = o
						end
					end
					cu = nil
				end
			end
			local cw = {}
			local function cz(on)
				for _, cA in _ip({ "playerList", "BadgeGUI", "WIP" }) do
					local g = bV:FindFirstChild(cA)
					if g and g:IsA("ScreenGui") then
						if on then
							if cw[g] == nil then
								cw[g] = g.Enabled
							end
							g.Enabled = _F
						elseif cw[g] ~= nil then
							g.Enabled = cw[g]
							cw[g] = nil
						end
					end
				end
			end
			local function cA()
				local cB = bY()
				local cC = cB and cB:FindFirstChild("DriveSeat")
				if cC and cC:IsA("BasePart") then
					local cD = cC.Position + _vn(0, 3.5, 0)
					local cE = cC.CFrame.LookVector
					local cF = _vn(cE.X, 0, cE.Z)
					if cF.Magnitude < 0.01 then
						cF = _vn(0, 0, -1)
					end
					cB:PivotTo(_CF.lookAt(cD, cD + cF.Unit))
					cC.AssemblyAngularVelocity = _V3.zero
					if ae then
						ae("Vehicle", "Car uprighted and stabilized.", "info", 2.0)
					end
				end
			end
			local cB = _iw("Frame")
			cB.Name = "KatalystRaceTelemetryHUD"
			cB.Size = _uo(308, 126)
			cB.Position = _un(0.5, -154, 1, -146)
			cB.BackgroundColor3 = R.SidebarBg
			cB.BackgroundTransparency = 0.08
			cB.BorderSizePixel = 0
			cB.Visible = bF.ShowTelemetryHUD
			cB.Parent = ad
			Z(cB, "BackgroundColor3", "SidebarBg")
			_iw("UICorner", cB).CornerRadius = UDim.new(0, 4)
			local cC = _iw("UIStroke", cB)
			cC.Color = R.Border
			cC.Thickness = 1
			Z(cC, "Color", "Border")
			do
				local cD, cE, cF
				_tin(
					j.Connections,
					cB.InputBegan:Connect(function(cG)
						if cG.UserInputType == Enum.UserInputType.MouseButton1 then
							cD, cE, cF = _T, cG.Position, cB.Position
						end
					end)
				)
				_tin(
					j.Connections,
					bP.InputChanged:Connect(function(cG)
						if cD and cG.UserInputType == Enum.UserInputType.MouseMovement then
							local cH = cG.Position - cE
							cB.Position = _un(cF.X.Scale, cF.X.Offset + cH.X, cF.Y.Scale, cF.Y.Offset + cH.Y)
						end
					end)
				)
				_tin(
					j.Connections,
					bP.InputEnded:Connect(function(cG)
						if cG.UserInputType == Enum.UserInputType.MouseButton1 then
							cD = _F
						end
					end)
				)
			end
			local cD = _iw("Frame", cB)
			cD.Size = _un(1, -16, 0, 5)
			cD.Position = _uo(8, 8)
			cD.BackgroundColor3 = R.ButtonBg
			cD.BorderSizePixel = 0
			Z(cD, "BackgroundColor3", "ButtonBg")
			_iw("UICorner", cD).CornerRadius = UDim.new(0, 2)
			local cE = _iw("Frame", cD)
			cE.Size = _un(0, 0, 1, 0)
			cE.BackgroundColor3 = R.Accent
			cE.BorderSizePixel = 0
			Z(cE, "BackgroundColor3", "Accent")
			_iw("UICorner", cE).CornerRadius = UDim.new(0, 2)
			local cF = _iw("TextLabel", cB)
			cF.Size = _uo(135, 32)
			cF.Position = _uo(10, 18)
			cF.BackgroundTransparency = 1
			cF.Font = Enum.Font.GothamBold
			cF.TextSize = 24
			cF.TextXAlignment = Enum.TextXAlignment.Left
			cF.TextColor3 = R.TextActive
			cF.Text = "0 KPH"
			Z(cF, "TextColor3", "TextActive")
			local cG = _iw("TextLabel", cB)
			cG.Size = _uo(38, 32)
			cG.Position = _uo(148, 18)
			cG.BackgroundColor3 = R.ButtonBg
			cG.Font = Enum.Font.RobotoMono
			cG.TextSize = 20
			cG.TextColor3 = R.Accent
			cG.Text = "N"
			Z(cG, "BackgroundColor3", "ButtonBg")
			Z(cG, "TextColor3", "Accent")
			_iw("UICorner", cG).CornerRadius = UDim.new(0, 3)
			local cH = _iw("TextLabel", cB)
			cH.Size = _uo(106, 32)
			cH.Position = _uo(192, 18)
			cH.BackgroundColor3 = R.ButtonBg
			cH.Font = Enum.Font.RobotoMono
			cH.TextSize = 10
			cH.TextColor3 = R.TextDim
			cH.Text = "60 FPS | 1.00x"
			Z(cH, "BackgroundColor3", "ButtonBg")
			Z(cH, "TextColor3", "TextDim")
			_iw("UICorner", cH).CornerRadius = UDim.new(0, 3)
			local cI = {}
			local cJ = { "FL", "FR", "RL", "RR" }
			for cK, tn in _ip(cJ) do
				local l = _iw("TextLabel", cB)
				l.Size = _uo(68, 22)
				l.Position = _uo(10 + (cK - 1) * 73, 56)
				l.BackgroundColor3 = R.ButtonBg
				l.Font = Enum.Font.RobotoMono
				l.TextSize = 10
				l.TextColor3 = R.TextActive
				l.Text = tn .. ": --"
				Z(l, "BackgroundColor3", "ButtonBg")
				_iw("UICorner", l).CornerRadius = UDim.new(0, 3)
				cI[tn] = l
			end
			local cK = _iw("TextLabel", cB)
			cK.Size = _un(1, -20, 0, 20)
			cK.Position = _uo(10, 84)
			cK.BackgroundColor3 = R.ButtonBg
			cK.Font = Enum.Font.RobotoMono
			cK.TextSize = 10
			cK.TextColor3 = R.TextActive
			cK.Text = "Tyre: -- | Rain: 0% | Grip: 100%"
			Z(cK, "BackgroundColor3", "ButtonBg")
			Z(cK, "TextColor3", "TextActive")
			_iw("UICorner", cK).CornerRadius = UDim.new(0, 3)
			local cL = _iw("TextLabel", cB)
			cL.Size = _un(1, -20, 0, 16)
			cL.Position = _uo(10, 107)
			cL.BackgroundTransparency = 1
			cL.Font = Enum.Font.RobotoMono
			cL.TextSize = 9
			cL.TextXAlignment = Enum.TextXAlignment.Left
			cL.TextColor3 = R.TextDim
			cL.Text = "Track: -- | Laps: 0 | Cuts: 0"
			Z(cL, "TextColor3", "TextDim")
			bG.setHudVisible = function(v)
				cB.Visible = v
			end
			bG.applyOptimizedRacingLine = ce
			bG.applyDRSZones = ci
			bG.applyGhostOtherCars = ck
			bG.applyCleanUI = cz
			bG.toggleDriveValues = function()
				local ac = bZ()
				local dv = ac and ac:FindFirstChild("DriveValues")
				if dv and dv:IsA("GuiObject") then
					dv.Visible = not dv.Visible
				end
			end
			bG.resetTorqueMult = function()
				local ac = bZ()
				local em = ac and ac:FindFirstChild("Values") and ac.Values:FindFirstChild("ERSMultiplier")
				if em and em:IsA("NumberValue") then
					em.Value = 1
				end
			end
			bG.applyNoDamage = cp
			bG.uprightCar = cA
			bG.refreshCarStats = function()
				b8(bY())
			end
			bG.applyRacingLineFix = cd
			bG.setLobbyHidden = function(on)
				b_("lobby", { workspace:FindFirstChild("Lobby"), workspace:FindFirstChild("PreviewStudio") }, on)
			end
			bG.setSceneryHidden = function(on)
				b_("scenery", { workspace:FindFirstChild("Scenery") }, on)
			end
			bG.applyTireSmokeDisable = cq
			bG.applyRainVFXDisable = cr
			bG.applyLegacyUIDisable = ct
			bG.applyLowGraphicsLighting = cv
			bG.applyMuteOtherCars = cm
			_tin(
				j.Connections,
				bP.InputBegan:Connect(function(cM, gp)
					if gp or j._Unloaded then
						return
					end
					if cM.KeyCode == Enum.KeyCode.F and bF.FlipKeyEnabled then
						cA()
					end
				end)
			)
			local cM = nil
			_tin(
				j.Connections,
				bO.Heartbeat:Connect(function()
					if j._Unloaded or j._Teleporting then
						return
					end
					local cN = bY()
					if cN ~= cM then
						cM = cN
						if cN then
							b8(cN)
						else
							b3()
						end
					end
					if not cN then
						return
					end
					local cO = cN:FindFirstChild("DriveSeat")
					local ac = bZ()
					local cP = ac and ac:FindFirstChild("Values")
					if cP and bF.TorqueBoostOn then
						local em = cP:FindFirstChild("ERSMultiplier")
						if em and em:IsA("NumberValue") then
							em.Value = bF.TorqueMult
						end
					end
					if bF.NoPitLimiter then
						local pl = bX(function()
							return cN.Information.PitInfo.PitLimiter
						end)
						if pl and pl:IsA("BoolValue") and pl.Value then
							pl.Value = _F
						end
						local cQ = cN:FindFirstChild("Body")
							and cN.Body:FindFirstChild("BodyMovers")
							and cN.Body.BodyMovers:FindFirstChild("Limiter")
						if cQ and cQ:IsA("BodyVelocity") then
							cQ.MaxForce = _V3.zero
						end
					end
					if bF.NoDamageOn and ac then
						local cQ = ac:FindFirstChild("IsOn")
						if cQ and cQ:IsA("BoolValue") and not cQ.Value then
							cQ.Value = _T
						end
						local cR = bV:FindFirstChild("Jump")
						local td = cR and cR:FindFirstChild("TerminalDamage")
						if td and td.Visible then
							td.Visible = _F
						end
					end
					if bF.GripOverrideOn or bF.NoTireWear then
						local cQ = cN:FindFirstChild("Wheels")
						local b = b5[cN]
						if cQ then
							local cR = (b and b.FTarget) or 1.85
							local cS = (b and b.RTarget) or 1.95
							local cT = bF.GripOverrideOn and bF.GripMult or 1.0
							local cU = not bF.NoTireWear
									and (bQ:FindFirstChild("RainPercentage") and bQ.RainPercentage.Value or 0)
								or 0
							local cV = bX(function()
								return cN.Information.Tyre.Value
							end) or "soft"
							local cW = bF.NoTireWear and 1.0 or b0(cV, cU)
							for _, w in _ip(cQ:GetChildren()) do
								if w:IsA("BasePart") then
									local cX = (w.Name == "FL" or w.Name == "FR" or w.Name == "F")
									local cY = w.CustomPhysicalProperties
									local cZ = cY and cY.Density or (cX and 0.2 or 0.35)
									w.CustomPhysicalProperties =
										PhysicalProperties.new(cZ, (cX and cR or cS) * cT * cW, 0.2, 10, 1)
								end
							end
						end
					end
					if cO and cO:IsA("BasePart") then
						local cQ = _V3.zero
						local cR = cO.AssemblyLinearVelocity
						local cS = cR.Magnitude
						local cT = cS * 0.9144
						local cU = cO.AssemblyMass
						local cV = cP and cP:FindFirstChild("Throttle") and cP.Throttle.Value or 0
						local cW = cP and cP:FindFirstChild("Brake") and cP.Brake.Value or 0
						local cX = (cV > 0.05) or bP:IsKeyDown(Enum.KeyCode.W) or bP:IsKeyDown(Enum.KeyCode.Up)
						local cY = (cW > 0.05) or bP:IsKeyDown(Enum.KeyCode.S) or bP:IsKeyDown(Enum.KeyCode.Down)
						if bF.ThrustBoostOn and cX and not cY and cT < bF.MaxBoostKPH then
							local cZ = cO.CFrame.LookVector
							local c0 = _vn(cZ.X, 0, cZ.Z)
							if c0.Magnitude > 0.01 then
								cQ = cQ + c0.Unit * (cU * (bF.ThrustPower / 100) * 95)
							end
						end
						if bF.BrakeBoostOn and cY and cS > 8 then
							local fv = _vn(cR.X, 0, cR.Z)
							if fv.Magnitude > 1 then
								cQ = cQ - fv.Unit * (cU * (bF.BrakePower / 100) * 145)
							end
						end
						if bF.AeroTuneOn and bF.DownforceBoost > 1.0 and cS > 30 then
							local cZ = (bF.DownforceBoost - 1.0) * 0.0028 * (cS * cS) * cU
							cQ = cQ - cO.CFrame.UpVector * _mn(cZ, cU * 160)
						end
						if cQ.Magnitude > 0.01 then
							local cZ = b4(cN)
							if cZ and cZ.vecForce then
								cZ.vecForce.Force = cQ
							end
						elseif b2.vecForce and b2.vecForce.Parent then
							b2.vecForce.Force = _V3.zero
						end
						if bF.AntiSpinOn and cS > 25 then
							local av = cO.AssemblyAngularVelocity
							if _ma(av.Y) > 1.6 then
								cO.AssemblyAngularVelocity = _vn(av.X, av.Y * 0.88, av.Z)
							end
						end
					end
				end)
			)
			local cN, cO, cP = 0, 0, 60
			local cQ, cR, cS = 0, 0, 0
			local cT = bQ:FindFirstChild("Track")
			_tin(
				j.Connections,
				bO.RenderStepped:Connect(function(dt)
					if j._Unloaded or j._Teleporting then
						return
					end
					cN = cN + dt
					cO = cO + 1
					if cN >= 0.5 then
						cP = _mf((cO / cN) + 0.5)
						cN, cO = 0, 0
					end
					if bF.LockFOV and workspace.CurrentCamera then
						workspace.CurrentCamera.FieldOfView = bF.TargetFOV
					end
					cQ = cQ + dt
					if bF.ShowTelemetryHUD and cQ >= 0.05 then
						cQ = 0
						local cU = bY()
						local ac = bZ()
						local cV = ac and ac:FindFirstChild("Values")
						local b = cU and b6(cU)
						local cW = bF.SpeedUnit
						if cW == "AUTO" then
							cW = bX(function()
								return lp.Settings.General.Unit.Value
							end) or "KPH"
						end
						local cX = (cW == "MPH") and 0.5681818181818181 or 0.9144
						local cY = (cV and cV:FindFirstChild("Velocity") and cV.Velocity.Value.Magnitude)
							or (cU and cU:FindFirstChild("DriveSeat") and cU.DriveSeat.AssemblyLinearVelocity.Magnitude)
							or 0
						cF.Text = _sf("%d %s", _mf(cY * cX), cW)
						local cZ = cU and bX(function()
							return cU.Information.PitInfo.PitLimiter.Value
						end)
						if cZ then
							cG.Text = "P"
						elseif cV and cV:FindFirstChild("Gear") then
							local g = cV.Gear.Value
							cG.Text = (g == -1 and "R") or (g == 0 and "N") or _ts(g)
						else
							cG.Text = "-"
						end
						cH.Text = _sf("%d FPS | %.2fx", cP, bF.TorqueBoostOn and bF.TorqueMult or 1.0)
						local c0 = (cV and cV:FindFirstChild("RPM")) and cV.RPM.Value or 0
						local c1, c2 = (b and b.IdleRPM) or 5000, (b and b.Redline) or 13000
						cE.Size = _un(_mc((c0 - c1) / _mx(c2 - c1, 1), 0, 1), 0, 1, 0)
						for _, tn in _ip(cJ) do
							local vo = cV and cV:FindFirstChild(tn)
							if vo then
								local c3 = _mc(_tn(vo.Value) or 0, 0, 100)
								cI[tn].Text = _sf("%s: %d%%", tn, c3)
								cI[tn].TextColor3 = c3 >= 70 and _cr(110, 235, 140)
									or (c3 >= 40 and _cr(245, 200, 75) or _cr(245, 85, 85))
							else
								cI[tn].Text = tn .. ": --"
								cI[tn].TextColor3 = R.TextDim
							end
						end
						local c3 = (bQ:FindFirstChild("RainPercentage") and bQ.RainPercentage.Value) or 0
						local c4 = (cU and bX(function()
							return cU.Information.Tyre.Value
						end)) or "N/A"
						local c5 = bF.NoTireWear and 1.0 or b0(c4, c3)
						local c6, c7 = b1(c3)
						local c8 = (c4 ~= "N/A" and not bF.NoTireWear and (c7 - c5) > 0.08) and (" -> " .. c6) or ""
						cK.Text = _sf("Tyre: %s | Rain: %d%% | Grip: %d%%%s", _ts(c4), _mf(c3), _mf(c5 * 100), c8)
						local ls = lp:FindFirstChild("leaderstats")
						local c9 = ls and ls:FindFirstChild("Laps") and ls.Laps.Value or 0
						local c_ = ls and ls:FindFirstChild("CornerCuts") and ls.CornerCuts.Value or 0
						local tn = (cT and cT.Value ~= "" and cT.Value) or "--"
						cL.Text = _sf("Track: %s | Laps: %s | Cuts: %s", _ts(tn), _ts(c9), _ts(c_))
					end
					cR = cR + dt
					if bF.OptimizedRacingLine and cR >= 0.066 then
						cR = 0
						local cU = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
						if cU then
							local cV, cW, cX = cU.Position, cU.AssemblyLinearVelocity.Magnitude, 350 * 350
							for i = 1, #cb do
								local n = cb[i]
								local p = n.part
								if p and p.Parent then
									local d = n.pos - cV
									if (d.X * d.X + d.Y * d.Y + d.Z * d.Z) <= cX then
										if n.nType == 0 or n.speed <= 0 then
											p.Color = _cr(40, 185, 85)
										elseif cW > n.speed + 8 then
											p.Color = _cr(215, 45, 35)
										elseif cW >= n.speed - 12 then
											p.Color = _cr(245, 205, 48)
										else
											p.Color = _cr(40, 185, 85)
										end
									end
								end
							end
						end
					end
					cS = cS + dt
					if cS >= 1.5 then
						cS = 0
						if bF.DisableRainVFX then
							cr(_T)
						end
						if bF.DisableTireSmoke then
							cq(_T)
						end
						if bF.GhostOtherCars then
							ck(_T)
						end
						if bF.MuteOtherCars then
							cm(_T)
						end
						if bF.NoDamageOn then
							cp(_T)
						end
						if bK.Track then
							local cU = (bQ:FindFirstChild("RainPercentage") and bQ.RainPercentage.Value) or 0
							local cV, cW = b1(cU)
							local cX = bX(function()
								return bQ.Values.Weather.Value
							end) or "Dry"
							local cY = bX(function()
								return bQ.Values.DRS.Value
							end)
							local cZ = workspace:FindFirstChild("Vehicles")
							bK.Track.Text = (cT and cT.Value ~= "" and cT.Value) or "--"
							bK.Weather.Text = _sf("%s (%d%%)", _ts(cX), _mf(cU))
							bK.BestTyre.Text = _sf("%s (%d%%)", cV, _mf(cW * 100))
							bK.DRS.Text = cY and "ENABLED" or "DISABLED"
							bK.Vehicles.Text = _ts(cZ and #cZ:GetChildren() or 0)
							bK.FPS.Text = _ts(cP)
						end
						if bK.GridLabels then
							local _pl = bN:GetPlayers()
							for _gi = 1, #bK.GridLabels do
								local cV = _pl[_gi]
								if cV then
									local ls = cV:FindFirstChild("leaderstats")
									local cW = ls and ls:FindFirstChild("Laps") and ls.Laps.Value or 0
									local cX = ls and ls:FindFirstChild("CornerCuts") and ls.CornerCuts.Value or 0
									local _me = (cV == lp) and " [YOU]" or ""
									bK.GridLabels[_gi]:Set(_sf("%02d. %s%s | Laps: %s | Cuts: %s", _gi, cV.Name:sub(1, 16), _me, _ts(cW), _ts(cX)))
								else
									bK.GridLabels[_gi]:Set(" ")
								end
							end
						end
					end
				end)
			)
			j.RestorePerformance = function()
				b3()
				for c in _pr(b5) do
					if c and c.Parent then
						_pc(b7, c)
					end
				end
				if bG.resetTorqueMult then
					_pc(bG.resetTorqueMult)
				end
				_pc(cp, _F)
				_pc(cd, _F)
				_pc(ce, _F)
				_pc(b_, "lobby", {}, _F)
				_pc(b_, "scenery", {}, _F)
				_pc(cq, _F)
				_pc(cr, _F)
				_pc(ct, _F)
				_pc(cv, _F)
				_pc(ci, _F)
				_pc(ck, _F)
				_pc(cm, _F)
				_pc(cz, _F)
				if bF.LockFOV and workspace.CurrentCamera then
					workspace.CurrentCamera.FieldOfView = 70
				end
				if cB and cB.Parent then
					cB:Destroy()
				end
			end
			if ae then
				ae("Race Mode", "Vehicle & Performance Suite loaded.", "success", 3.0)
			end
		end
		bv("Dashboard")
		local function bN(fn)
			if type(fn) == "function" then
				_pc(fn)
			end
		end
		bN(j.LoadSavedKey)
		bN(j.InitRaceModeSuite)
		print("[katalyst] Race Mode Edition Loaded")
		return j
	end
end
