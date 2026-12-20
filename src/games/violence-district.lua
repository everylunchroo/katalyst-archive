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
		function e._SafeHookNamecall(q)
			if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
				return _F, nil
			end
			local z = nil
			local function A(self, ...)
				if checkcaller and checkcaller() then
					return z(self, ...)
				end
				if e._Unloaded or e._Teleporting then
					return z(self, ...)
				end
				return q(z, self, ...)
			end
			local B = A
			if type(newcclosure) == "function" then
				local C, D = _pc(newcclosure, A)
				if C and type(D) == "function" then
					B = D
				end
			end
			local C = _pc(function()
				z = hookmetamethod(game, "__namecall", B)
			end)
			if C and type(z) == "function" then
				return _T, z
			end
			return _F, nil
		end
		local q = game:GetService("Players")
		local z = game:GetService("RunService")
		local A = game:GetService("UserInputService")
		local B = game:GetService("TweenService")
		local C = game:GetService("CoreGui")
		local D = game:GetService("GuiService")
		local E = game:GetService("Lighting")
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local CollectionService = game:GetService("CollectionService")
		local F = q.LocalPlayer
		if not F then
			local G = os.clock() + 10
			while not q.LocalPlayer and os.clock() < G do
				_tkw(0.05)
			end
			F = q.LocalPlayer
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
				z:UnbindFromRenderStep("Katalyst_CameraStiffness")
				z:UnbindFromRenderStep("Katalyst_EnvCamera")
				z:UnbindFromRenderStep("Katalyst_EspRender")
				z:UnbindFromRenderStep("Katalyst_AspectRatio")
				z:UnbindFromRenderStep("Katalyst_MouseSyncPre")
				z:UnbindFromRenderStep("Katalyst_MouseSync")
				z:UnbindFromRenderStep("Katalyst_DesyncPreCameraRestore")
				z:UnbindFromRenderStep("Katalyst_KillerCameraEnforce")
				z:UnbindFromRenderStep("Katalyst_KillerVisibility")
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
				z:UnbindFromRenderStep("Katalyst_CameraStiffness")
			end)
			_pc(function()
				z:UnbindFromRenderStep("Katalyst_MouseSyncPre")
			end)
			_pc(function()
				z:UnbindFromRenderStep("Katalyst_MouseSync")
			end)
			if e.RestoreEnvironment then
				_pc(function()
					e.RestoreEnvironment()
				end)
			end
			_pc(function()
				A.MouseBehavior = Enum.MouseBehavior.Default
				A.MouseIconEnabled = _T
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
		local q = game:GetService("RunService")
		local z = game:GetService("UserInputService")
		local A = game:GetService("TweenService")
		local B = game:GetService("CoreGui")
		local C = game:GetService("Lighting")
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local CollectionService = game:GetService("CollectionService")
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
			local N = A:Create(I, _tw(K or 0.12, L or Enum.EasingStyle.Quad, M or Enum.EasingDirection.Out), J)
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
			return z.TouchEnabled and not z.KeyboardEnabled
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
		local function Y(Z, aa, ad)
			if not Z then
				return
			end
			_tin(U, { inst = Z, prop = aa, token = ad })
			local ae = Q[ad]
			if ae then
				Z[aa] = ae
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
				local ad = U[i]
				local ae = ad.inst
				if ae and ae.Parent then
					local af = Q[ad.token]
					if af then
						_pc(function()
							ae[ad.prop] = af
						end)
					end
					_tin(aa, ad)
				end
			end
			U = aa
			for i = 1, #V do
				_pc(V[i])
			end
		end
		local function aa(ad, fn)
			local ae = W[ad]
			if not ae or type(fn) ~= "function" then
				return
			end
			_tin(ae, fn)
			local af = (ad == "button") and T.Buttons or T.Toggles
			_pc(fn, af)
		end
		function e.SetButtonScale(ad)
			local ae = _mc(_tn(ad) or 1.0, 0.85, 2.00)
			ae = _mf(ae * 100 + 0.5) / 100
			T.Buttons = ae
			local af = W.button
			for i = 1, #af do
				_pc(af[i], ae)
			end
		end
		function e.SetToggleScale(ad)
			local ae = _mc(_tn(ad) or 1.0, 0.85, 2.00)
			ae = _mf(ae * 100 + 0.5) / 100
			T.Toggles = ae
			local af = W.toggle
			for i = 1, #af do
				_pc(af[i], ae)
			end
		end
		e.ThemePresets = R
		e.ThemeState = S
		e.ScaleState = T
		e.ThemeBind = Y
		e.ThemeHook = Z
		e.ScaleHook = aa
		X()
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
				local ae = B
			end)
		end
		if not ad.Parent then
			local pg = (E and (E:FindFirstChildOfClass("PlayerGui") or E:WaitForChild("PlayerGui", 15)))
			if pg then
				_pc(function()
					local _ = nil
					ad.Enabled = _F
					local ae = pg
				end)
			end
		end
		e.ScreenGui = ad
		do
			local hud = {
				KatalystEsp = _T,
				KatalystOverlays = _T,
				Katalyst_ParryOverlay = _T,
				Veil_FOVCircle = _T,
				Veil_CrossIndicator = _T,
				Katalyst_FlowstateOverlay = _T,
				Katalyst_StatusBanner = _T,
			}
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
				local ai = workspace.CurrentCamera or J
				local vp = ai and ai.ViewportSize or K or _v2(1280, 720)
				local aj = L() or vp.X < 640
				local ak = aj and _mc(_mf(vp.X - 32), 228, 272) or 284
				local settings = e.Settings or {}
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
					local aq = (ax == 0 and "Left") or (ax == 1 and "Right") or ((ay == 0) and "Top" or "Bottom")
					return ak, _v2(ax, ay), _un(xs, ox, ys, oy), an, ao, aq, vp
				end
				local an = ag[al] or ag["Bottom Right"]
				local ao = an.my
				if an.ay == 1 and aj then
					ao = -84
				end
				local aq = _un(an.sx, an.mx + ox, an.sy, ao + oy)
				return ak, _v2(an.ax, an.ay), aq, an.hAlign, an.vAlign, an.slide, vp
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
			e.ComputeNotifLayoutMetrics = ah
			function e.SetNotifDragPreviewSync(fn)
				al = fn
			end
			local function am()
				if not ai or not ai.Parent then
					return
				end
				local w, an, ao, aq, ar, at = ah()
				ak = at
				ai.AnchorPoint = an
				ai.Size = _un(0, w, 0, 440)
				ai.Position = ao
				aj.HorizontalAlignment = aq
				aj.VerticalAlignment = ar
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
					local aq = workspace.CurrentCamera
					if aq then
						an = aq:GetPropertyChangedSignal("ViewportSize"):Connect(am)
						_tin(e.Connections, an)
					end
				end
				ao()
				_tin(
					e.Connections,
					workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
						am()
						ao()
					end)
				)
			end
			local an = {}
			local ao = 0
			local function aq()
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
			local function ar()
				for i = #an, 1, -1 do
					local at = an[i]
					if at and at.Dismiss then
						_pc(at.Dismiss, _T)
					elseif at and at.Frame and at.Frame.Parent then
						_pc(function()
							at.Frame:Destroy()
						end)
						_trm(an, i)
					end
				end
			end
			local function at()
				local au = aq()
				if ai and ai.Parent then
					ai.Visible = au
				end
				local settings = e.Settings or {}
				if settings["Notifications_Enabled"] == _F then
					ar()
				end
				return au
			end
			e.SyncNotificationVisibility = at
			local function au()
				local settings = e.Settings or {}
				local aw = _mc((_tn(settings["Notifications_Transparency"]) or 5) / 100, 0, 0.85)
				local az = _mc(aw + 0.17, 0.12, 0.90)
				local aA = _mc(aw, 0.05, 0.75)
				local aB = _mc(aw * 0.45, 0, 0.65)
				local aC = _mc(aw * 0.50 + 0.06, 0.06, 0.72)
				local aD = (settings["Notifications_ShowProgress"] ~= _F)
				return aw, az, aA, aB, aC, aD
			end
			local function aw()
				if ak == "Left" then
					return _un(0.5, -22, 0.5, 0), _un(0.5, -18, 0.5, 0)
				elseif ak == "Top" then
					return _un(0.5, 0, 0.5, -14), _un(0.5, 0, 0.5, -12)
				elseif ak == "Bottom" then
					return _un(0.5, 0, 0.5, 14), _un(0.5, 0, 0.5, 12)
				end
				return _un(0.5, 22, 0.5, 0), _un(0.5, 18, 0.5, 0)
			end
			local az = { success = _cr(74, 222, 128), warning = _cr(245, 178, 66), error = _cr(239, 92, 102) }
			local function aA(aB)
				local t = _slw(_ts(aB or "info"))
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
			local function aB(aC, aD, aE, aF)
				local aG = aE
				local aH = aD
				if aG == nil and type(aH) == "string" then
					local aI = _slw(aH)
					if
						aI == "info"
						or aI == "success"
						or aI == "warning"
						or aI == "warn"
						or aI == "error"
						or aI == "err"
					then
						aG = aI
						aH = _ts(aC or "")
						aC = "Status"
					end
				end
				local aI = _ts((aC ~= nil and aC ~= "") and aC or "Notification")
				local aJ = _ts(aH or "")
				local aK = aA(aG)
				local settings = e.Settings or {}
				local aL = _tn(settings["Notifications_Duration"])
				local aM = _mc(_tn(aF) or aL or 3.2, 0.8, 15.0)
				return aI, aJ, aK, aM
			end
			local function aC(aD)
				local aE = az[aD] or Q.Accent
				local bg = Q.WindowBg:Lerp(Q.ModuleBg, 0.55)
				local aF = Q.Border:Lerp(aE, aD == "info" and 0.30 or 0.38)
				local aG = Q.TextDim:Lerp(Q.TextActive, 0.34)
				return bg, aF, aE, aG
			end
			local function aD(aE, aF)
				if aE == "" then
					return 0
				end
				if af then
					local ok, aG = _pc(function()
						return af:GetTextSize(aE, 10, Enum.Font.GothamMedium, _v2(aF, 160))
					end)
					if ok and aG then
						return _mc(math.ceil(aG.Y) + 2, 14, 72)
					end
				end
				local aG = _mx(18, _mf(aF / 5.4))
				local aH = _mx(1, math.ceil(#aE / aG))
				return _mc(aH * 14, 14, 72)
			end
			Z(function()
				for i = 1, #an do
					local aE = an[i]
					if aE and aE.ApplyTheme then
						_pc(aE.ApplyTheme)
					end
				end
			end)
			function e.SyncNotificationSettings(aE)
				am()
				if aE then
					at()
				end
				local settings = e.Settings or {}
				local aF = _mc(_mf((_tn(settings["Notifications_MaxVisible"]) or 4) + 0.5), 1, 8)
				while #an > aF do
					local aG = _trm(an, 1)
					if aG and aG.Dismiss then
						_pc(aG.Dismiss, _T)
					elseif aG and aG.Frame and aG.Frame.Parent then
						_pc(function()
							aG.Frame:Destroy()
						end)
					end
				end
				for i = 1, #an do
					local aG = an[i]
					if aG and aG.ApplyAppearance then
						_pc(aG.ApplyAppearance)
					end
				end
			end
			ae = function(aE, aF, aG, aH, aI)
				if not at() then
					return
				end
				local aJ, aK, aL, aM = aB(aE, aF, aG, aH)
				am()
				if aI ~= nil then
					for i = #an, 1, -1 do
						local aN = an[i]
						if aN and aN.Tag == aI then
							if aN.Dismiss then
								_pc(aN.Dismiss, _T)
							else
								_trm(an, i)
							end
						end
					end
				end
				local settings = e.Settings or {}
				local aN = _mc(_mf((_tn(settings["Notifications_MaxVisible"]) or 4) + 0.5), 1, 8)
				while #an >= aN do
					local aO = _trm(an, 1)
					if aO and aO.Dismiss then
						aO.Dismiss(_T)
					elseif aO and aO.Frame and aO.Frame.Parent then
						_pc(function()
							aO.Frame:Destroy()
						end)
					end
				end
				ao = ao + 1
				e._NotifCount = (e._NotifCount or 0) + 1
				local aO = ai.Size.X.Offset
				local aP = (aK ~= "")
				local aQ = _mx(120, aO - 44)
				local aR = aP and aD(aK, aQ) or 0
				local aS = aP and (39 + aR) or 34
				local aT, aU, aV, aW = aC(aL)
				local aX, aY = aw()
				local aZ, a0, a5, a6, a7, a8 = au()
				local a9 = _iw("Frame")
				a9.Name = "ToastSlot"
				a9.LayoutOrder = ao
				a9.Size = _un(1, 0, 0, aS)
				a9.BackgroundTransparency = 1
				a9.BorderSizePixel = 0
				a9.ClipsDescendants = _F
				a9.ZIndex = 201
				a9.Parent = ai
				local a_ = _iw("Frame", a9)
				a_.Name = "ToastCard"
				a_.AnchorPoint = _v2(0.5, 0.5)
				a_.Size = _un(1, 0, 1, 0)
				a_.Position = aX
				a_.BackgroundColor3 = aT
				a_.BackgroundTransparency = 1
				a_.BorderSizePixel = 0
				a_.ZIndex = 202
				local ba = _iw("UIScale", a_)
				ba.Scale = 0.96
				local bb = _iw("UICorner", a_)
				bb.CornerRadius = UDim.new(0, 7)
				local bc = _iw("UIStroke", a_)
				bc.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				bc.Color = aU
				bc.Thickness = 1
				bc.Transparency = 1
				local be = _iw("Frame", a_)
				be.Name = "AccentBar"
				be.AnchorPoint = _v2(0, 0.5)
				be.Size = _un(0, 3, 1, -18)
				be.Position = _un(0, 9, 0.5, -1)
				be.BackgroundColor3 = aV
				be.BackgroundTransparency = 1
				be.BorderSizePixel = 0
				be.ZIndex = 203
				local bf = _iw("UICorner", be)
				bf.CornerRadius = UDim.new(1, 0)
				local bh = _iw("TextLabel", a_)
				bh.Size = _un(1, -44, 0, 14)
				bh.Position = _un(0, 20, 0, 9)
				bh.BackgroundTransparency = 1
				bh.Font = Enum.Font.GothamBold
				bh.RichText = _F
				bh.Text = aJ
				bh.TextColor3 = Q.TextActive
				bh.TextTransparency = 1
				bh.TextSize = 11
				bh.TextXAlignment = Enum.TextXAlignment.Left
				bh.TextTruncate = Enum.TextTruncate.AtEnd
				bh.ZIndex = 203
				local bi = _iw("TextLabel", a_)
				bi.AnchorPoint = _v2(1, 0)
				bi.Size = _un(0, 14, 0, 14)
				bi.Position = _un(1, -9, 0, 8)
				bi.BackgroundTransparency = 1
				bi.Font = Enum.Font.GothamMedium
				bi.RichText = _F
				bi.Text = "×"
				bi.TextColor3 = Q.TextMuted
				bi.TextTransparency = 1
				bi.TextSize = 12
				bi.ZIndex = 204
				local bj = nil
				if aP then
					bj = _iw("TextLabel", a_)
					bj.Size = _un(1, -34, 0, aR)
					bj.Position = _un(0, 20, 0, 25)
					bj.BackgroundTransparency = 1
					bj.Font = Enum.Font.GothamMedium
					bj.RichText = _F
					bj.Text = aK
					bj.TextColor3 = aW
					bj.TextTransparency = 1
					bj.TextSize = 10
					bj.TextWrapped = _T
					bj.TextXAlignment = Enum.TextXAlignment.Left
					bj.TextYAlignment = Enum.TextYAlignment.Top
					bj.ZIndex = 203
				end
				local bk = _iw("Frame", a_)
				bk.Size = _un(1, -20, 0, 2)
				bk.Position = _un(0, 10, 1, -6)
				bk.BackgroundColor3 = Q.Border
				bk.BackgroundTransparency = 1
				bk.BorderSizePixel = 0
				bk.Visible = a8
				bk.ZIndex = 203
				local bl = _iw("UICorner", bk)
				bl.CornerRadius = UDim.new(1, 0)
				local bm = _iw("Frame", bk)
				bm.Size = _un(1, 0, 1, 0)
				bm.Position = _un(0, 0, 0, 0)
				bm.BackgroundColor3 = aV
				bm.BackgroundTransparency = 1
				bm.BorderSizePixel = 0
				bm.Visible = a8
				bm.ZIndex = 204
				local bn = _iw("UICorner", bm)
				bn.CornerRadius = UDim.new(1, 0)
				local bo = _F
				local bq = _F
				local bu = {
					Frame = a9,
					Tag = aI,
					ApplyTheme = function()
						if bo or not a9.Parent then
							return
						end
						local bv, bw, by, bA = aC(aL)
						a_.BackgroundColor3 = bv
						bc.Color = bq and bw:Lerp(by, 0.35) or bw
						be.BackgroundColor3 = by
						bh.TextColor3 = Q.TextActive
						bi.TextColor3 = bq and Q.TextActive or Q.TextMuted
						if bj then
							bj.TextColor3 = bA
						end
						bk.BackgroundColor3 = Q.Border
						bm.BackgroundColor3 = by
					end,
					ApplyAppearance = function()
						if bo or not a9.Parent then
							return
						end
						local bv, bw, by, bA, bB, bD = au()
						a_.BackgroundTransparency = bv
						bc.Transparency = bq and 0.05 or bw
						be.BackgroundTransparency = by
						bh.TextTransparency = bA
						bi.TextTransparency = _mc(bA + 0.40, 0.40, 0.78)
						if bj then
							bj.TextTransparency = bB
						end
						bk.Visible = bD
						bm.Visible = bD
						bk.BackgroundTransparency = _mc(bv + 0.50, 0.45, 0.92)
						bm.BackgroundTransparency = _mc(by + 0.10, 0.15, 0.85)
					end,
				}
				local function bv(bw)
					if bo then
						return
					end
					bo = _T
					for i = #an, 1, -1 do
						if an[i] == bu then
							_trm(an, i)
							break
						end
					end
					if bw or not a9.Parent then
						_pc(function()
							a9:Destroy()
						end)
						return
					end
					local _, by = aw()
					H(
						a_,
						{ Position = by, BackgroundTransparency = 1 },
						0.18,
						Enum.EasingStyle.Cubic,
						Enum.EasingDirection.In
					)
					H(ba, { Scale = 0.96 }, 0.18, Enum.EasingStyle.Cubic, Enum.EasingDirection.In)
					H(bc, { Transparency = 1 }, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					H(be, { BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					H(bh, { TextTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					H(bi, { TextTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					if bj then
						H(bj, { TextTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					end
					H(bk, { BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					H(bm, { BackgroundTransparency = 1 }, 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					_tkw(0.16)
					if a9 and a9.Parent then
						a9.ClipsDescendants = _T
						local bA =
							H(a9, { Size = _un(1, 0, 0, 0) }, 0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
						_pc(function()
							bA.Completed:Wait()
						end)
						_pc(function()
							a9:Destroy()
						end)
					end
				end
				bu.Dismiss = bv
				_tin(an, bu)
				local bw = _iw("TextButton", a_)
				bw.Size = _un(1, 0, 1, 0)
				bw.BackgroundTransparency = 1
				bw.Text = ""
				bw.ZIndex = 205
				bw.MouseEnter:Connect(function()
					if bo then
						return
					end
					bq = _T
					local _, by, bA = aC(aL)
					H(bc, { Color = by:Lerp(bA, 0.35), Transparency = 0.05 }, 0.12)
					H(bi, { TextColor3 = Q.TextActive, TextTransparency = 0.05 }, 0.12)
				end)
				bw.MouseLeave:Connect(function()
					if bo then
						return
					end
					bq = _F
					local _, by = aC(aL)
					local _, bA, _, bB = au()
					H(bc, { Color = by, Transparency = bA }, 0.12)
					H(bi, { TextColor3 = Q.TextMuted, TextTransparency = _mc(bB + 0.40, 0.40, 0.78) }, 0.12)
				end)
				bw.MouseButton1Click:Connect(function()
					_tks(bv, _F)
				end)
				H(
					a_,
					{ Position = _un(0.5, 0, 0.5, 0), BackgroundTransparency = aZ },
					0.24,
					Enum.EasingStyle.Quint,
					Enum.EasingDirection.Out
				)
				H(ba, { Scale = 1.0 }, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				H(bc, { Transparency = a0 }, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				H(be, { BackgroundTransparency = a5 }, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				H(bh, { TextTransparency = a6 }, 0.20, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				H(
					bi,
					{ TextTransparency = _mc(a6 + 0.40, 0.40, 0.78) },
					0.20,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				if bj then
					H(bj, { TextTransparency = a7 }, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				end
				H(
					bk,
					{ BackgroundTransparency = _mc(aZ + 0.50, 0.45, 0.92) },
					0.20,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				H(
					bm,
					{ BackgroundTransparency = _mc(a5 + 0.10, 0.15, 0.85) },
					0.20,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out
				)
				H(bm, { Size = _un(0, 0, 1, 0) }, aM, Enum.EasingStyle.Linear)
				_tks(function()
					_tkw(aM)
					if not bo then
						bv(_F)
					end
				end)
			end
			function e.InvokeKeybindToggle(aE)
				if not aE or not aE.Toggle then
					return
				end
				local aF = aE.GetActive and aE.GetActive()
				local aG = e._NotifCount or 0
				aE.Toggle()
				local aH = aE.GetActive and aE.GetActive()
				local aI = e._NotifCount or 0
				local settings = e.Settings or {}
				if
					settings["Notifications_KeybindAlerts"] ~= _F
					and aF ~= nil
					and aH ~= nil
					and aF ~= aH
					and aI == aG
				then
					local aJ = _ts(aE.DisplayName or aE.Name or "Feature")
					local aK = "kb:" .. _ts(aE.SettingKey or aE.Name or aJ)
					local aL = aH and "Enabled via keybind." or "Disabled via keybind."
					ae(aJ, aL, aH and "success" or "info", nil, aK)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end
		end
		e.Notify = ae
		e.DoSelfHeal = function()
			if e.TriggerInstantHeal then
				e.TriggerInstantHeal()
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
		e.Settings = {}
		e.Setters = {}
		e._UserModifiedSettings = e._UserModifiedSettings or {}
		e._AwaitingStartupAuth = _F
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
		function e.RefreshPremiumBadges()
			if not e._PremiumBadgeButtons then
				return
			end
			for _, am in _ip(e._PremiumBadgeButtons) do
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
		function e.IsFeatureAllowed(an)
			if _T then
				return _T
			end
			if not am(an) then
				return _T
			end
			return (e.IsPremium == _T)
		end
		local function an(ao, aq, ar)
			if e.DefaultSettings[ao] == nil then
				e.DefaultSettings[ao] = aq
			end
			local at = aq
			local au = _F
			if at == _T and not e.IsFeatureAllowed(ao) then
				at = _F
				au = _T
			end
			e.Settings[ao] = at
			if ar then
				e.Setters[ao] = ar
			end
			if ak.Configs[ak.Active] and ak.Configs[ak.Active][ao] ~= nil then
				local aw = ak.Configs[ak.Active][ao]
				if aw == _T and not e.IsFeatureAllowed(ao) then
					aw = _F
				end
				e.Settings[ao] = aw
				if ar then
					_pc(ar, aw)
				end
			elseif au and ar then
				_pc(ar, at)
			end
		end
		local ao = nil
		local function aq(ar, at)
			if at == _T and not e.IsFeatureAllowed(ar) then
				at = _F
				ae("Premium Required", "This feature is exclusive to Premium tier users.", "warning")
			else
				e._UserModifiedSettings[ar] = _T
			end
			e.Settings[ar] = at
			if ak.Active and ak.Configs[ak.Active] then
				ak.Configs[ak.Active][ar] = at
				if e.IsPremium == _T and ak._PendingPremiumConfigs and ak._PendingPremiumConfigs[ak.Active] then
					ak._PendingPremiumConfigs[ak.Active][ar] = nil
				end
			end
			if e.MobileKeybindsSync then
				_pc(e.MobileKeybindsSync, ar)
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
					local ar = ak.Configs
					if e._AwaitingStartupAuth and e.IsPremium ~= _T and ak._PendingPremiumConfigs then
						local at = {}
						for au, aw in _pr(ak.Configs) do
							if type(aw) == "table" then
								local az = {}
								for k, v in _pr(aw) do
									az[k] = v
								end
								local aA = ak._PendingPremiumConfigs[au]
								if type(aA) == "table" then
									for pk, pv in _pr(aA) do
										if pv == _T then
											az[pk] = _T
										end
									end
								end
								at[au] = az
							else
								at[au] = aw
							end
						end
						ar = at
					end
					local at = { Active = ak.Active, Configs = ar }
					writefile(ai, game:GetService("HttpService"):JSONEncode(at))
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
				local ar = readfile or (syn and syn.readfile)
				local at = isfile or (syn and syn.isfile)
				if ar and at and at(ai) then
					local au = ar(ai)
					local aw = game:GetService("HttpService"):JSONDecode(au)
					if aw and aw.Configs and type(aw.Configs) == "table" then
						ak.Configs = aw.Configs
						if aw.Active and ak.Configs[aw.Active] then
							ak.Active = aw.Active
						end
					end
				end
			end)
			for ar, at in _pr(ak.Configs) do
				if type(at) == "table" then
					if at["Auto Parry_Bind"] == "E" then
						at["Auto Parry_Bind"] = "None"
					end
					for k, v in _pr(at) do
						if e.IsBlockedHudPosKey and e.IsBlockedHudPosKey(k) then
							at[k] = nil
						elseif e.IsPremium ~= _T and v == _T and not e.IsFeatureAllowed(k) then
							ak._PendingPremiumConfigs[ar] = ak._PendingPremiumConfigs[ar] or {}
							ak._PendingPremiumConfigs[ar][k] = _T
							at[k] = _F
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
			local ar = { ["UI_Pos_MobileButton"] = _T, ["UI_Pos_MainFrame"] = _T }
			e._SavedHudPositions = e._SavedHudPositions or {}
			local function at(au)
				if _tf(au) ~= "UDim2" then
					return nil
				end
				return {
					XScale = _mf(au.X.Scale * 10000 + 0.5) / 10000,
					XOffset = _mf(au.X.Offset + 0.5),
					YScale = _mf(au.Y.Scale * 10000 + 0.5) / 10000,
					YOffset = _mf(au.Y.Offset + 0.5),
				}
			end
			local function au(aw)
				if type(aw) ~= "table" then
					return nil
				end
				local xs = _tn(aw.XScale)
				local xo = _tn(aw.XOffset)
				local ys = _tn(aw.YScale)
				local yo = _tn(aw.YOffset)
				if xs and xo and ys and yo then
					return _un(xs, xo, ys, yo)
				end
				return nil
			end
			local function aw(az)
				if type(az) == "function" then
					local ok, aA = _pc(az)
					if ok and _tf(aA) == "UDim2" then
						return aA
					end
					return nil
				elseif _tf(az) == "UDim2" then
					return az
				end
				return nil
			end
			function e.IsBlockedHudPosKey(az)
				return type(az) == "string" and ar[az] == _T
			end
			function e.IsDynamicPosKey(az)
				if type(az) ~= "string" then
					return _F
				end
				return az:sub(-7) == "_MobPos" or az:sub(1, 7) == "UI_Pos_"
			end
			function e.RegisterSavedPosition(az, aA, aB)
				if not az or ar[az] or not aA then
					return
				end
				local aC = aB or aA.Position
				e._SavedHudPositions[az] = { Key = az, Frame = aA, DefaultPos = aC }
				local aD = ak.Active and ak.Configs[ak.Active]
				local aE = (aD and aD[az]) or e.Settings[az]
				local aF = au(aE)
				if aF then
					e.Settings[az] = at(aF)
					aA.Position = aF
				end
			end
			function e.SyncHudPositionsToSettings()
				for az in _pr(ar) do
					e.Settings[az] = nil
				end
				for az, aA in _pr(e._SavedHudPositions) do
					if not ar[az] and aA.Frame and aA.Frame.Parent then
						local aB = at(aA.Frame.Position)
						if aB then
							e.Settings[az] = aB
						end
					end
				end
			end
			function e.ApplySavedHudPositions()
				for az in _pr(ar) do
					e.Settings[az] = nil
				end
				for az, aA in _pr(e._SavedHudPositions) do
					if not ar[az] and aA.Frame and aA.Frame.Parent then
						local aB = au(e.Settings[az])
						if aB then
							aA.Frame.Position = aB
						else
							local aC = aw(aA.DefaultPos)
							if aC then
								aA.Frame.Position = aC
							end
						end
					end
				end
			end
			function e.MakeDraggableHud(az, aA, aB)
				if not az then
					return
				end
				local aC = aB and aB.PosKey or nil
				if aC and ar[aC] then
					aC = nil
				end
				local aD = aB and aB.CanBegin or nil
				local aE = _F
				local aF = nil
				local aG, aH = nil, nil
				local aI = _F
				local function aJ()
					if not aE then
						return
					end
					aE = _F
					aF = nil
					if aI and aC and not ar[aC] then
						local aK = at(az.Position)
						if aK then
							aq(aC, aK)
						end
					end
				end
				local function aK(aL)
					if
						aL.UserInputType ~= Enum.UserInputType.MouseButton1
						and aL.UserInputType ~= Enum.UserInputType.Touch
					then
						return
					end
					if aD and not aD(aL) then
						return
					end
					aE = _T
					aF = aL
					aG = aL.Position
					aH = az.Position
					aI = _F
					aL.Changed:Connect(function()
						if aL == aF and aL.UserInputState == Enum.UserInputState.End then
							aJ()
						end
					end)
				end
				az.InputBegan:Connect(aK)
				if aA then
					aA.InputBegan:Connect(aK)
				end
				local aL = z.InputChanged:Connect(function(aM)
					if not aE or not aF then
						return
					end
					if aF.UserInputType == Enum.UserInputType.Touch then
						if aM.UserInputType ~= Enum.UserInputType.Touch or aM ~= aF then
							return
						end
					elseif aM.UserInputType ~= Enum.UserInputType.MouseMovement then
						return
					end
					local aN = aM.Position - aG
					if aN.Magnitude > 1 then
						aI = _T
					end
					az.Position = _un(aH.X.Scale, aH.X.Offset + aN.X, aH.Y.Scale, aH.Y.Offset + aN.Y)
				end)
				_tin(e.Connections, aL)
			end
		end
		function ak.SaveActive(ar)
			if not ak.Active then
				return
			end
			if not ak.Configs[ak.Active] then
				ak.Configs[ak.Active] = {}
			end
			e.SyncHudPositionsToSettings()
			local at = ak.Configs[ak.Active]
			for k in _pr(at) do
				if e.IsBlockedHudPosKey(k) or (e.IsDynamicPosKey(k) and e.Settings[k] == nil) then
					at[k] = nil
				end
			end
			for k, v in _pr(e.Settings) do
				if not e.IsBlockedHudPosKey(k) then
					at[k] = v
				end
			end
			ak.PersistToDisk()
			if not ar then
				ae("Configs", "Config '" .. ak.Active .. "' saved successfully.", "success")
			end
		end
		function ak.ApplyConfig(ar)
			local at = ak.Configs[ar]
			if not at then
				return
			end
			ak.Active = ar
			for k in _pr(at) do
				if e.IsBlockedHudPosKey(k) then
					at[k] = nil
				end
			end
			for k in _pr(e.Settings) do
				if e.IsBlockedHudPosKey(k) or (e.IsDynamicPosKey(k) and at[k] == nil) then
					e.Settings[k] = nil
				end
			end
			for k, au in _pr(e.DefaultSettings) do
				if at[k] == nil then
					local aw = au
					if aw == _T and not e.IsFeatureAllowed(k) then
						aw = _F
					end
					e.Settings[k] = aw
					local az = e.Setters[k]
					if az then
						_pc(az, aw)
					end
				end
			end
			for k, v in _pr(at) do
				if not e.IsBlockedHudPosKey(k) then
					if v == _T and not e.IsFeatureAllowed(k) then
						ak._PendingPremiumConfigs[ar] = ak._PendingPremiumConfigs[ar] or {}
						ak._PendingPremiumConfigs[ar][k] = _T
						v = _F
						at[k] = _F
					end
					e.Settings[k] = v
					local au = e.Setters[k]
					if au then
						_pc(au, v)
					end
				end
			end
			e.ApplySavedHudPositions()
			ak.PersistToDisk()
			if e.RebuildMobileKeybinds then
				_pc(e.RebuildMobileKeybinds)
			end
			ae("Configs", "Loaded config '" .. ar .. "'.", "info")
		end
		function ak.ImportJson(ar, at)
			if not ar or type(ar) ~= "string" or ar:match("^%s*$") then
				ae("Configs", "Please provide a valid JSON string.", "error")
				return _F
			end
			local au = ar:gsub("^%s*```json%s*", "")
				:gsub("^%s*```%s*", "")
				:gsub("%s*```%s*$", "")
				:gsub("^%s+", "")
				:gsub("%s+$", "")
			local aw, az = _pc(function()
				return game:GetService("HttpService"):JSONDecode(au)
			end)
			if not aw or type(az) ~= "table" then
				ae("Configs", "Invalid JSON format. Failed to parse.", "error")
				return _F
			end
			local aA = nil
			local aB = (at and at:gsub("^%s+", ""):gsub("%s+$", "")) or nil
			if aB == "" or (aB and aB:sub(1, 1) == "{") then
				aB = nil
			end
			if az.Configs and type(az.Configs) == "table" then
				local aC = az.Active
				if aC and az.Configs[aC] and type(az.Configs[aC]) == "table" then
					aA = az.Configs[aC]
					if not aB then
						aB = aC
					end
				else
					for k, v in _pr(az.Configs) do
						if type(v) == "table" then
							aA = v
							if not aB then
								aB = k
							end
							break
						end
					end
				end
			else
				aA = az
			end
			if not aA or type(aA) ~= "table" then
				ae("Configs", "No configuration data found in JSON.", "error")
				return _F
			end
			if not aB or aB == "" then
				local aC = "Imported"
				local aD = 1
				aB = aC
				while ak.Configs[aB] do
					aD = aD + 1
					aB = aC .. "_" .. _ts(aD)
				end
			end
			local aC = {}
			for k, v in _pr(aA) do
				if not e.IsBlockedHudPosKey(k) then
					if v == _T and not e.IsFeatureAllowed(k) then
						v = _F
					end
					aC[k] = v
				end
			end
			ak.Configs[aB] = aC
			ak.Active = aB
			ak.ApplyConfig(aB)
			ak.PersistToDisk()
			ae("Configs", "Imported & loaded config '" .. aB .. "'.", "success")
			return _T
		end
		function ak.CreateConfig(ar)
			local at = ar:gsub("^%s+", ""):gsub("%s+$", "")
			if at == "" then
				ae("Configs", "Please enter a valid config name.", "error")
				return _F
			end
			if (at:sub(1, 1) == "{" and at:sub(-1) == "}") or at:find('"') then
				return ak.ImportJson(at)
			end
			if ak.Configs[at] then
				ae("Configs", "Config '" .. at .. "' already exists.", "error")
				return _F
			end
			e.SyncHudPositionsToSettings()
			local au = {}
			for k, v in _pr(e.Settings) do
				if not e.IsBlockedHudPosKey(k) then
					au[k] = v
				end
			end
			ak.Configs[at] = au
			ak.Active = at
			ak.PersistToDisk()
			ae("Configs", "Created & activated config '" .. at .. "'.", "success")
			return _T
		end
		function ak.RenameConfig(ar)
			local at = ar:gsub("^%s+", ""):gsub("%s+$", "")
			if at == "" then
				ae("Configs", "Please enter a new name.", "error")
				return _F
			end
			if at == ak.Active then
				ae("Configs", "Name is identical to current.", "info")
				return _F
			end
			if ak.Configs[at] then
				ae("Configs", "A config named '" .. at .. "' already exists.", "error")
				return _F
			end
			local au = ak.Active
			ak.Configs[at] = ak.Configs[au]
			ak.Configs[au] = nil
			ak.Active = at
			ak.PersistToDisk()
			ae("Configs", "Renamed '" .. au .. "' to '" .. at .. "'.", "success")
			return _T
		end
		function ak.DeleteConfig(ar)
			ar = ar or ak.Active
			local at = 0
			for _ in _pr(ak.Configs) do
				at = at + 1
			end
			if at <= 1 then
				ae("Configs", "Cannot delete the only remaining config.", "error")
				return _F
			end
			local au = ar
			ak.Configs[au] = nil
			for k in _pr(ak.Configs) do
				ak.Active = k
				break
			end
			ak.ApplyConfig(ak.Active)
			ak.PersistToDisk()
			ae("Configs", "Deleted '" .. au .. "'. Switched to '" .. ak.Active .. "'.", "success")
			return _T
		end
		function ak.ResetToFactory()
			local ar = ak.AutoSave
			ak.AutoSave = _F
			_pc(function()
				local at = delfile or (syn and syn.delfile)
				local au = isfile or (syn and syn.isfile)
				if at and au then
					if au(ai) then
						at(ai)
					end
					if au(ah) then
						at(ah)
					end
				end
			end)
			ak.Configs = { ["Default"] = {} }
			ak._PendingPremiumConfigs = {}
			e._UserModifiedSettings = {}
			ak.Active = "Default"
			ak.SurvivorConfig = nil
			ak.KillerConfig = nil
			for k in _pr(e.Settings) do
				if e.DefaultSettings[k] == nil then
					e.Settings[k] = nil
				end
			end
			for k, at in _pr(e.DefaultSettings) do
				local au = at
				if au == _T and not e.IsFeatureAllowed(k) then
					au = _F
				end
				e.Settings[k] = au
				local aw = e.Setters[k]
				if aw then
					_pc(aw, au)
				end
			end
			if e.SetMenuToggleKey then
				_pc(e.SetMenuToggleKey, e.DefaultSettings["Menu_ToggleKey"] or "K")
			end
			e.ApplySavedHudPositions()
			ak.AutoSave = ar
			ak.PersistToDisk()
			if e.RebuildMobileKeybinds then
				_pc(e.RebuildMobileKeybinds)
			end
			if e.RefreshConfigsUI then
				_pc(e.RefreshConfigsUI)
			end
			ae("Configs", "Factory reset complete. All settings restored to default.", "warning")
		end
		ak.LoadFromDisk()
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
		local ar = {}
		function e.OnUIUpdate(fn)
			_tin(ar, fn)
		end
		function e.TriggerUIUpdate()
			for _, fn in _ip(ar) do
				_pc(fn)
			end
		end
		e._ValidatingKey = _F
		function e._OnPremiumActivated()
			e._AwaitingStartupAuth = _F
			if e.IsPremium ~= _T then
				return
			end
			local aJ = ak._PendingPremiumConfigs
			if aJ then
				for aK, aL in _pr(aJ) do
					local aM = ak.Configs[aK]
					if type(aM) == "table" and type(aL) == "table" then
						for k, v in _pr(aL) do
							if v == _T and e.IsFeatureAllowed(k) then
								aM[k] = _T
							end
						end
					end
				end
				ak._PendingPremiumConfigs = {}
			end
			local aK = ak.Active and ak.Configs[ak.Active]
			local aL = e._UserModifiedSettings or {}
			for k, aM in _pr(e.DefaultSettings) do
				if am(k) and e.IsFeatureAllowed(k) then
					local aN = aK and aK[k]
					if aN ~= nil then
						if not aL[k] or aN == _T then
							e.Settings[k] = aN
							local aO = e.Setters[k]
							if aO then
								_pc(aO, aN)
							end
						end
					elseif aM == _T and not aL[k] then
						e.Settings[k] = _T
						local aO = e.Setters[k]
						if aO then
							_pc(aO, _T)
						end
					end
				end
			end
			if aK then
				for k, v in _pr(aK) do
					if am(k) and e.IsFeatureAllowed(k) and v == _T and not aL[k] then
						e.Settings[k] = _T
						local aM = e.Setters[k]
						if aM then
							_pc(aM, _T)
						end
					end
				end
			end
			if e.RefreshPremiumBadges then
				e.RefreshPremiumBadges()
			end
		end
		function e.ValidateKey(aJ, aK, aL, aM)
			e._AwaitingStartupAuth = _F
			e.TriggerUIUpdate()
			if aL then
				_pc(aL, _T, "Katalyst")
			end
			return _T
		end
		function e.LoadSavedKey()
			e._AwaitingStartupAuth = _F
		end
		local aJ = _iw("TextButton")
		aJ.Name = "KatalystMobileToggle"
		aJ.Size = _un(0, 36, 0, 36)
		aJ.Position = _un(0, 14, 0.45, 0)
		aJ.BackgroundColor3 = Q.SidebarBg
		aJ.BorderSizePixel = 0
		aJ.AutoButtonColor = _F
		aJ.Font = Enum.Font.GothamBold
		aJ.Text = "H"
		aJ.TextColor3 = Q.TextActive
		aJ.TextSize = 14
		aJ.ZIndex = 120
		aJ.Visible = M
		aJ.Parent = ad
		e.MobileButton = aJ
		local aK = _iw("UICorner", aJ)
		aK.CornerRadius = UDim.new(0, 8)
		local aL = _iw("UIStroke", aJ)
		aL.Color = Q.BorderActive
		aL.Thickness = 1
		Y(aJ, "BackgroundColor3", "SidebarBg")
		Y(aJ, "TextColor3", "Accent")
		Y(aL, "Color", "BorderActive")
		aa("button", function(bs)
			local sz = _mc(_mf(36 * bs + 0.5), 32, 64)
			aJ.Size = _un(0, sz, 0, sz)
			aJ.TextSize = _mc(_mf(14 * bs + 0.5), 12, 24)
		end)
		e._MobBtnDragged = _F
		do
			local aM = _F
			local aN, aO
			aJ.InputBegan:Connect(function(aP)
				if
					aP.UserInputType == Enum.UserInputType.MouseButton1
					or aP.UserInputType == Enum.UserInputType.Touch
				then
					aM = _T
					e._MobBtnDragged = _F
					aN = aP.Position
					aO = aJ.Position
					aP.Changed:Connect(function()
						if aP.UserInputState == Enum.UserInputState.End then
							aM = _F
						end
					end)
				end
			end)
			z.InputChanged:Connect(function(aP)
				if
					aM
					and (
						aP.UserInputType == Enum.UserInputType.MouseMovement
						or aP.UserInputType == Enum.UserInputType.Touch
					)
				then
					local aQ = aP.Position - aN
					if aQ.Magnitude > 6 then
						e._MobBtnDragged = _T
					end
					aJ.Position = _un(aO.X.Scale, aO.X.Offset + aQ.X, aO.Y.Scale, aO.Y.Offset + aQ.Y)
				end
			end)
		end
		local aM = _iw("Frame")
		aM.Name = "MainFrame"
		aM.Size = _un(0, N, 0, O)
		aM.Position = _un(0.5, -N / 2, 0.5, -O / 2)
		aM.BackgroundColor3 = Q.WindowBg
		aM.BorderSizePixel = 0
		aM.Active = _T
		aM.ClipsDescendants = _T
		aM.ZIndex = 50
		aM.Parent = ad
		e.MainFrame = aM
		Y(aM, "BackgroundColor3", "WindowBg")
		local aN = _iw("UIScale")
		aN.Name = "KatalystUIScale"
		aN.Scale = 1.0
		aN.Parent = aM
		e.MainUIScale = aN
		function e.SetUIScale(aO)
			local aP = _tn(aO) or 1.0
			if aP > 3.0 then
				aP = aP / 100.0
			end
			aP = _mc(_mf(aP * 100 + 0.5) / 100, 0.50, 1.50)
			local aQ = aN.Scale
			if _ma(aP - aQ) > 0.001 then
				local aR = aM.Position
				local dx = (N * (aP - aQ)) * 0.5
				local dy = (O * (aP - aQ)) * 0.5
				aN.Scale = aP
				aM.Position = _un(aR.X.Scale, aR.X.Offset - dx, aR.Y.Scale, aR.Y.Offset - dy)
			end
		end
		local aO = _iw("UICorner", aM)
		aO.CornerRadius = UDim.new(0, 8)
		local aP = _iw("UIStroke", aM)
		aP.Color = Q.Border
		aP.Thickness = 1
		Y(aP, "Color", "Border")
		local aQ = _F
		local function aR()
			if not E then
				return _F
			end
			local aS = _F
			if E.Team then
				local aT = _slw(E.Team.Name)
				if E.Team.Name == "Killer" or _sfi(aT, "killer", 1, _T) or _sfi(aT, "slasher", 1, _T) then
					aS = _T
				end
			end
			if not aS then
				local aT = E:GetAttribute("Role")
				if aT == "Killer" or E:GetAttribute("IsKiller") == _T or E:GetAttribute("Killer") == _T then
					aS = _T
				end
			end
			if not aS then
				local aT = E:FindFirstChild("Team")
				if aT then
					if aT:FindFirstChild("Killer") or aT:FindFirstChild("Killers") then
						aS = _T
					elseif aT:IsA("ValueBase") then
						local aU = _slw(_ts(aT.Value))
						if aT.Value == "Killer" or _sfi(aU, "killer", 1, _T) or _sfi(aU, "slasher", 1, _T) then
							aS = _T
						end
					end
				end
			end
			if not aS then
				local aT = E.Character or workspace:FindFirstChild(E.Name)
				if aT then
					local aU = aT:GetAttribute("MorphedKiller")
					if
						aT:FindFirstChild("MorphedKiller")
						or (aU ~= nil and aU ~= _F)
						or aT:GetAttribute("Role") == "Killer"
						or aT:GetAttribute("IsKiller") == _T
						or aT:GetAttribute("Killer") == _T
						or aT:FindFirstChild("KillerScript")
						or aT:FindFirstChild("KillerRoot")
						or (CollectionService and CollectionService:HasTag(aT, "Killer"))
					then
						aS = _T
					end
				end
			end
			aQ = aS
			return aS
		end
		local function aS(c)
			if not c then
				return
			end
			_pc(function()
				c:GetAttributeChangedSignal("Role"):Connect(aR)
				c:GetAttributeChangedSignal("IsKiller"):Connect(aR)
				c:GetAttributeChangedSignal("Killer"):Connect(aR)
				c:GetAttributeChangedSignal("MorphedKiller"):Connect(aR)
				c.ChildAdded:Connect(function(ch)
					if
						ch.Name == "MorphedKiller"
						or ch.Name == "KillerScript"
						or ch.Name == "KillerRoot"
						or ch.Name == "SurvivorScript"
					then
						aR()
					end
				end)
				c.ChildRemoved:Connect(function(ch)
					if
						ch.Name == "MorphedKiller"
						or ch.Name == "KillerScript"
						or ch.Name == "KillerRoot"
						or ch.Name == "SurvivorScript"
					then
						aR()
					end
				end)
			end)
		end
		_pc(function()
			E:GetPropertyChangedSignal("Team"):Connect(aR)
			E:GetAttributeChangedSignal("Role"):Connect(aR)
			E:GetAttributeChangedSignal("IsKiller"):Connect(aR)
			E:GetAttributeChangedSignal("Killer"):Connect(aR)
			E.ChildAdded:Connect(function(ch)
				if ch.Name == "Team" then
					aR()
					_pc(function()
						ch.ChildAdded:Connect(aR)
						ch.ChildRemoved:Connect(aR)
						if ch:IsA("ValueBase") then
							ch.Changed:Connect(aR)
						end
					end)
				end
			end)
			local aT = E:FindFirstChild("Team")
			if aT then
				_pc(function()
					aT.ChildAdded:Connect(aR)
					aT.ChildRemoved:Connect(aR)
					if aT:IsA("ValueBase") then
						aT.Changed:Connect(aR)
					end
				end)
			end
			E.CharacterAdded:Connect(function(c)
				aR()
				aS(c)
			end)
			if E.Character then
				aS(E.Character)
			end
		end)
		aR()
		local aT = 0
		local function aU(aV)
			if not aV then
				return _F
			end
			if aV == E then
				local aW = os.clock()
				if (aW - aT) >= 0.25 then
					aT = aW
					return aR()
				end
				return aQ
			end
			if aV.Team then
				local aW = _slw(aV.Team.Name)
				if aV.Team.Name == "Killer" or _sfi(aW, "killer", 1, _T) or _sfi(aW, "slasher", 1, _T) then
					return _T
				end
			end
			local aW = aV:FindFirstChild("Team")
			if
				aW
				and (
					aW:FindFirstChild("Killer")
					or aW:FindFirstChild("Killers")
					or (
						aW:IsA("ValueBase")
						and (
							aW.Value == "Killer"
							or _sfi(_slw(_ts(aW.Value)), "killer", 1, _T)
							or _sfi(_slw(_ts(aW.Value)), "slasher", 1, _T)
						)
					)
				)
			then
				return _T
			end
			local aX = aV.Character or workspace:FindFirstChild(aV.Name)
			if aX then
				local aY = aX:GetAttribute("MorphedKiller")
				if
					game:GetService("CollectionService"):HasTag(aX, "Killer")
					or aX:FindFirstChild("MorphedKiller")
					or (aY ~= nil and aY ~= _F)
					or aX:GetAttribute("Role") == "Killer"
					or aX:GetAttribute("IsKiller") == _T
					or aX:GetAttribute("Killer") == _T
					or aX:FindFirstChild("KillerScript")
					or aX:FindFirstChild("KillerRoot")
				then
					return _T
				end
			end
			if
				aV:GetAttribute("SelectedKiller")
				and aV.Team
				and aV.Team.Name ~= "Survivors"
				and aV.Team.Name ~= "Survivor"
				and aV.Team.Name ~= "Spectator"
			then
				return _T
			end
			return _F
		end
		local function aV(aW)
			if not aW then
				return _F
			end
			if
				aW.Team and (
					aW.Team.Name == "Survivors"
					or aW.Team.Name == "Survivor"
					or _sfi(_slw(aW.Team.Name), "survivor")
				)
			then
				return _T
			end
			local aX = aW:FindFirstChild("Team")
			if
				aX
				and (
					aX:FindFirstChild("Survivors")
					or aX:FindFirstChild("Survivor")
					or (aX:IsA("ValueBase") and (aX.Value == "Survivors" or aX.Value == "Survivor"))
				)
			then
				return _T
			end
			local aY = aW.Character or workspace:FindFirstChild(aW.Name)
			if
				aY
				and (
					aY:FindFirstChild("SurvivorScript")
					or aY:FindFirstChild("SurvivorRoot")
					or (aY:FindFirstChild("Health") and not aY:FindFirstChild("MorphedKiller"))
				)
			then
				return _T
			end
			return _F
		end
		local function aW(aX)
			local p = aX or E
			if not p then
				return _F
			end
			if p.Team then
				local aY = _slw(p.Team.Name)
				if
					_sfi(aY, "lobby", 1, _T)
					or _sfi(aY, "spectat", 1, _T)
					or _sfi(aY, "intermission", 1, _T)
					or _sfi(aY, "menu", 1, _T)
					or _sfi(aY, "neutral", 1, _T)
				then
					return _F
				end
				if _sfi(aY, "survivor", 1, _T) or _sfi(aY, "killer", 1, _T) or _sfi(aY, "slasher", 1, _T) then
					return _T
				end
			end
			local aY = p:FindFirstChild("Team")
			if aY then
				if aY:IsA("Team") then
					local tn = _slw(aY.Name)
					if _sfi(tn, "lobby", 1, _T) or _sfi(tn, "spectat", 1, _T) then
						return _F
					end
					if _sfi(tn, "survivor", 1, _T) or _sfi(tn, "killer", 1, _T) or _sfi(tn, "slasher", 1, _T) then
						return _T
					end
				elseif aY:IsA("ValueBase") then
					local tv = _slw(_ts(aY.Value))
					if _sfi(tv, "lobby", 1, _T) or _sfi(tv, "spectat", 1, _T) then
						return _F
					end
					if _sfi(tv, "survivor", 1, _T) or _sfi(tv, "killer", 1, _T) or _sfi(tv, "slasher", 1, _T) then
						return _T
					end
				elseif
					aY:FindFirstChild("Survivors")
					or aY:FindFirstChild("Survivor")
					or aY:FindFirstChild("Killer")
					or aY:FindFirstChild("Killers")
				then
					return _T
				end
			end
			local aZ = p.Character
			if aZ and aZ.Parent then
				if
					aZ:FindFirstChild("CheckInterractable")
					or aZ:FindFirstChild("SurvivorScript")
					or aZ:FindFirstChild("SurvivorRoot")
					or aZ:FindFirstChild("MorphedKiller")
					or aZ:FindFirstChild("KillerScript")
					or aZ:FindFirstChild("KillerRoot")
				then
					return _T
				end
				local a0 = aZ:GetAttribute("Role") or p:GetAttribute("Role")
				if a0 == "Killer" or a0 == "Survivor" or aZ:GetAttribute("IsKiller") == _T then
					return _T
				end
			end
			return _F
		end
		local aX = nil
		local KILLER_DEFS = {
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
		e.KillerDefs = KILLER_DEFS
		local aY = _sm({}, { __mode = "k" })
		local aZ = _sm({}, { __mode = "k" })
		local function a0(a5)
			if not a5 then
				return "Killer"
			end
			local p = G:GetPlayerFromCharacter(a5)
			if not p and a5.Parent == workspace then
				p = G:FindFirstChild(a5.Name)
			end
			if p then
				local a6 = p:GetAttribute("SelectedKiller")
				if a6 and _ts(a6) ~= "" then
					local a7 = _ts(a6):lower()
					if a7:find("abyss", 1, _T) then
						return "Abysswalker"
					elseif a7:find("veil", 1, _T) then
						return "Veil"
					elseif a7:find("slasher", 1, _T) then
						return "Slasher"
					elseif a7:find("butcher", 1, _T) then
						return "Butcher"
					elseif a7:find("cure", 1, _T) then
						return "Cure"
					elseif a7:find("masked", 1, _T) then
						return "Masked"
					elseif a7:find("stalker", 1, _T) then
						return "Stalker"
					elseif a7:find("hidden", 1, _T) then
						return "Hidden"
					end
					for _, a8 in _ip({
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
						if _slw(a8) == a7 then
							return a8
						end
					end
					return _ts(a6)
				end
			end
			local a6 = a5.Name:lower()
			if a6:find("abyss", 1, _T) then
				return "Abysswalker"
			elseif a6:find("veil", 1, _T) then
				return "Veil"
			elseif a6:find("slasher", 1, _T) then
				return "Slasher"
			elseif a6:find("butcher", 1, _T) then
				return "Butcher"
			elseif a6:find("cure", 1, _T) then
				return "Cure"
			elseif a6:find("masked", 1, _T) then
				return "Masked"
			elseif a6:find("stalker", 1, _T) then
				return "Stalker"
			elseif a6:find("hidden", 1, _T) then
				return "Hidden"
			end
			local mk = a5:FindFirstChild("MorphedKiller")
			if mk then
				if mk:IsA("StringValue") and mk.Value ~= "" then
					local a7 = mk.Value:lower()
					if a7:find("abyss", 1, _T) then
						return "Abysswalker"
					elseif a7:find("veil", 1, _T) then
						return "Veil"
					elseif a7:find("slasher", 1, _T) then
						return "Slasher"
					elseif a7:find("butcher", 1, _T) then
						return "Butcher"
					elseif a7:find("cure", 1, _T) then
						return "Cure"
					elseif a7:find("masked", 1, _T) then
						return "Masked"
					elseif a7:find("stalker", 1, _T) then
						return "Stalker"
					elseif a7:find("hidden", 1, _T) then
						return "Hidden"
					end
					for _, a8 in _ip({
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
						if _slw(a8) == a7 then
							return a8
						end
					end
					return mk.Value
				end
				local a7 = mk:GetChildren()
				for _, c in _ip(a7) do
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
				if #a7 > 0 then
					return a7[1].Name
				end
			end
			local a7 = a5:GetAttribute("KillerType")
				or a5:GetAttribute("Archetype")
				or a5:GetAttribute("Killer")
				or a5:GetAttribute("Character")
				or a5:GetAttribute("KillerName")
				or a5:GetAttribute("Morph")
				or a5:GetAttribute("SelectedKiller")
			if a7 and _ts(a7) ~= "" then
				local a8 = _ts(a7):lower()
				if a8:find("abyss", 1, _T) then
					return "Abysswalker"
				elseif a8:find("veil", 1, _T) then
					return "Veil"
				elseif a8:find("slasher", 1, _T) then
					return "Slasher"
				elseif a8:find("butcher", 1, _T) then
					return "Butcher"
				elseif a8:find("cure", 1, _T) then
					return "Cure"
				elseif a8:find("masked", 1, _T) then
					return "Masked"
				elseif a8:find("stalker", 1, _T) then
					return "Stalker"
				elseif a8:find("hidden", 1, _T) then
					return "Hidden"
				end
				return _ts(a7)
			end
			if
				a5:GetAttribute("AbysswalkerSlashViewmodelLevel") ~= nil
				or a5:GetAttribute("DarkSeverance") ~= nil
				or a5:GetAttribute("AbyssalBurst") ~= nil
			then
				return "Abysswalker"
			end
			if
				a5:GetAttribute("PierceWall") ~= nil
				or a5:GetAttribute("ThroughTheVeil") ~= nil
				or a5:GetAttribute("InVeil") ~= nil
			then
				return "Veil"
			end
			if a5:GetAttribute("LakeMist") ~= nil or a5:GetAttribute("Pursuit") ~= nil then
				return "Slasher"
			end
			if a5:GetAttribute("PlacingTrap") ~= nil or a5:GetAttribute("ChainThrow") ~= nil then
				return "Butcher"
			end
			if a5:GetAttribute("FlaskLandAt") ~= nil or a5:GetAttribute("corpsecharge") ~= nil then
				return "Cure"
			end
			if a5:GetAttribute("Mask") ~= nil then
				return "Masked"
			end
			if a5:GetAttribute("Stage") ~= nil or a5:GetAttribute("StalkerMode") ~= nil then
				return "Stalker"
			end
			for _, a8 in _ip(a5:GetDescendants()) do
				if a8:IsA("Tool") or a8:IsA("Model") or a8:IsA("Folder") or a8:IsA("Animation") then
					local a9 = a8.Name:lower()
					if a9:find("spear", 1, _T) or a9:find("harpoon", 1, _T) or a9:find("veil", 1, _T) then
						return "Veil"
					elseif a9:find("severance", 1, _T) or a9:find("abyss", 1, _T) then
						return "Abysswalker"
					elseif a9:find("machete", 1, _T) or a9:find("lakemist", 1, _T) then
						return "Slasher"
					elseif a9:find("cleaver", 1, _T) or a9:find("beartrap", 1, _T) then
						return "Butcher"
					elseif a9:find("syringe", 1, _T) or a9:find("flask", 1, _T) then
						return "Cure"
					elseif a9:find("richard", 1, _T) then
						return "Masked"
					end
				end
			end
			local a8 = game:GetService("ReplicatedStorage")
			local a9 = a8:FindFirstChild("Remotes")
			local a_ = a9 and a9:FindFirstChild("Killers")
			if a_ then
				if
					a_:FindFirstChild("Veil")
					and (a5:FindFirstChild("SpearState", _T) or a5:FindFirstChild("Spearthrow", _T))
				then
					return "Veil"
				elseif a_:FindFirstChild("Abysswalker") then
					return "Abysswalker"
				end
			end
			return "Killer"
		end
		local function a5(a6)
			if not a6 then
				return "Killer"
			end
			local a7 = os.clock()
			local a8 = aY[a6]
			local a9 = aZ[a6]
			if a8 and a9 and a7 < a9 then
				return a8
			end
			local a_ = a0(a6)
			aY[a6] = a_
			aZ[a6] = a7 + (a_ == "Killer" and 0.75 or 2.0)
			return a_
		end
		local function a6(a7)
			if not a7 then
				return "Unknown"
			end
			local a8 = a7:FindFirstChildOfClass("Humanoid")
			local a9 = a8 and a8.MaxHealth or 100
			local hp = a8 and a8.Health or 100
			local a_ = (hp >= a9 - 0.5)
			local ba = a7:FindFirstChild("Knocked")
			local bb = _F
			if ba then
				if _tf(ba) == "Instance" and (ba:IsA("BoolValue") or ba:IsA("ValueBase")) then
					bb = ba.Value == _T
				else
					bb = not not ba
				end
			elseif a7:GetAttribute("Knocked") ~= nil then
				bb = a7:GetAttribute("Knocked") == _T
			end
			if a_ then
				return "Healed"
			elseif bb then
				return "Knocked"
			else
				return "Injured"
			end
		end
		local function a7(a8)
			if not a8 then
				return 0
			end
			local hc = a8:FindFirstChild("HookCount")
			if hc then
				if _tf(hc) == "Instance" and hc:IsA("ValueBase") then
					return _tn(hc.Value) or 0
				end
				return _tn(hc) or 0
			end
			return a8:GetAttribute("HookCount") or 0
		end
		local function a8(a9, a_)
			if a9 then
				local ba = a9:FindFirstChild("EquippedItem")
				if ba then
					if ba:IsA("StringValue") or ba:IsA("ValueBase") then
						local v = _ts(ba.Value)
						if v ~= "" and v ~= "None" then
							return v
						end
					end
					return ba.Name
				end
				local bb = a9:GetAttribute("EquippedItem")
				if bb and _ts(bb) ~= "" then
					return _ts(bb)
				end
			end
			if a_ then
				local ba = a_:FindFirstChild("EquippedItem")
				if ba then
					if ba:IsA("StringValue") or ba:IsA("ValueBase") then
						local v = _ts(ba.Value)
						if v ~= "" and v ~= "None" then
							return v
						end
					end
					return ba.Name
				end
				local bb = a_:GetAttribute("EquippedItem")
				if bb and _ts(bb) ~= "" then
					return _ts(bb)
				end
			end
			return "None"
		end
		local function a9(a_)
			if not a_ then
				return "N/A"
			end
			local ba = a_:FindFirstChild("SurvivorElo")
			if ba and ba:IsA("ValueBase") then
				return _ts(ba.Value)
			end
			local bb = a_:GetAttribute("SurvivorElo")
			if bb then
				return _ts(bb)
			end
			return "N/A"
		end
		local function a_(ba)
			if not ba then
				return "N/A"
			end
			local bb = ba:FindFirstChild("SelectedKillerElo") or ba:FindFirstChild("KillerElo")
			if bb and bb:IsA("ValueBase") then
				return _ts(bb.Value)
			end
			local bc = ba:GetAttribute("SelectedKillerElo") or ba:GetAttribute("KillerElo")
			if bc then
				return _ts(bc)
			end
			return "N/A"
		end
		local function ba(bb)
			if not bb then
				return 0
			end
			local g = bb:FindFirstChild("Gears")
			if g and g:IsA("ValueBase") then
				return _tn(g.Value) or 0
			end
			return bb:GetAttribute("Gears") or 0
		end
		local function bb(bc)
			if not bc then
				return 0
			end
			local s = bc:FindFirstChild("Screws")
			if s and s:IsA("ValueBase") then
				return _tn(s.Value) or 0
			end
			return bc:GetAttribute("Screws") or 0
		end
		local function bc(be)
			if not be then
				return "0%"
			end
			local kc = be:FindFirstChild("KillerChance")
			if kc and kc:IsA("ValueBase") then
				local n = _tn(kc.Value)
				if n then
					return _sf("%d%%", _mf(n))
				end
				return _ts(kc.Value)
			end
			local bf = be:GetAttribute("KillerChance")
			if bf then
				return _ts(bf) .. "%"
			end
			return "0%"
		end
		local function be(bf, bh)
			local bi = (bf and bf ~= "" and (bf .. "_" .. bh)) or bh
			if e.IsFeatureAllowed then
				if not e.IsFeatureAllowed(bi) or not e.IsFeatureAllowed(bh) or (bf and not e.IsFeatureAllowed(bf)) then
					return _F
				end
			end
			if bf and bf ~= "" and e.Settings then
				local bj = e.Settings[bf .. "_Enabled"]
				if bj ~= nil and bj == _F then
					return _F
				end
			end
			if not e.Settings then
				return _T
			end
			local v1 = e.Settings[bf .. "_" .. bh]
			if type(v1) == "boolean" then
				return v1
			end
			local v2 = e.Settings[bh]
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
		local bf = _sm({}, { __mode = "k" })
		local function bh(bi)
			return bi ~= nil
				and bi.Parent ~= nil
				and bi:IsA("Model")
				and bi.Name == "Generator"
				and bi:GetAttribute("RepairProgress") ~= nil
		end
		local function bi(bj)
			if not bj then
				return nil
			end
			if bj:IsA("BasePart") then
				return bj.Position
			elseif bj:IsA("Model") then
				local bk = bj:FindFirstChild("HumanoidRootPart")
				if bk and bk:IsA("BasePart") then
					return bk.Position
				end
				local pp = bj.PrimaryPart
				if pp then
					return pp.Position
				end
				local bl = bf[bj]
				if bl and bl.Parent and bl:IsDescendantOf(bj) then
					return bl.Position
				end
				local bm = bj:FindFirstChildWhichIsA("BasePart") or bj:FindFirstChildWhichIsA("BasePart", _T)
				if bm then
					bf[bj] = bm
					return bm.Position
				end
				local cf = bj:GetPivot()
				if cf then
					return cf.Position
				end
			elseif bj:IsA("Attachment") then
				return bj.WorldPosition
			end
			local bk = bf[bj]
			if bk and bk.Parent then
				return bk.Position
			end
			local bl = bj:FindFirstChildWhichIsA("BasePart", _T)
			if bl then
				bf[bj] = bl
				return bl.Position
			end
			return nil
		end
		local function bj()
			local bk = (e.Settings and e.Settings["Choice_Ubuntu_Gotham_GothamBold_RobotoMono"]) or 1
			if bk == 1 then
				return Enum.Font.Ubuntu
			elseif bk == 2 then
				return Enum.Font.GothamMedium
			elseif bk == 3 then
				return Enum.Font.GothamBold
			elseif bk == 4 then
				return Enum.Font.RobotoMono
			end
			return Enum.Font.Ubuntu
		end
		local function bk()
			if e._SyncMouseImpl then
				e._SyncMouseImpl()
			end
		end
		e.SyncMouseBehavior = bk
		do
			local bl = nil
			_pc(function()
				bl = game:GetService("GuiService")
			end)
			local bm = nil
			_pc(function()
				if E then
					bm = E:GetMouse()
				end
			end)
			local bn = _iw("TextButton")
			bn.Name = "KatalystModalUnlock"
			bn.Size = _un(0, 1, 0, 1)
			bn.Position = _un(0, 0, 0, 0)
			bn.BackgroundTransparency = 1
			bn.BorderSizePixel = 0
			bn.Text = ""
			bn.AutoButtonColor = _F
			bn.Active = _F
			bn.Modal = _T
			bn.ZIndex = 1
			bn.Visible = _F
			bn.Parent = ad
			e.ModalUnlockBtn = bn
			local bo = _F
			local bq = _F
			local bu = _F
			local bv = 0
			local function bw()
				if e._Unloaded or e._Teleporting then
					return _F
				end
				if aM and aM.Visible then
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
			local function by()
				if e._Unloaded or e._Teleporting then
					return _F
				end
				if bw() then
					return _F
				end
				if bl and bl.MenuIsOpen then
					return _F
				end
				if z:GetFocusedTextBox() ~= nil then
					return _F
				end
				local bA = workspace.CurrentCamera
				if bA and bA.CameraType == Enum.CameraType.Scriptable then
					return _F
				end
				if not aW(E) then
					return _F
				end
				local bB = E and E.Character
				if not bB or not bB.Parent then
					return _F
				end
				local bD = bB:FindFirstChildWhichIsA("Humanoid")
				if not bD or bD.Health <= 0 then
					return _F
				end
				if
					E:GetAttribute("Spectating") == _T
					or E:GetAttribute("Escaped") == _T
					or bB:GetAttribute("Escaped") == _T
				then
					return _F
				end
				return _T
			end
			local function bA()
				local bB, bD = _pc(function()
					return z.MouseIcon
				end)
				if bB and type(bD) == "string" and bD ~= "" then
					return _T
				end
				if bm then
					local bE, bF = _pc(function()
						return bm.Icon
					end)
					if bE and type(bF) == "string" and bF ~= "" then
						return _T
					end
				end
				return _F
			end
			local function bB()
				if aW(E) then
					return _T
				end
				if E and E.CameraMode == Enum.CameraMode.LockFirstPerson then
					return _T
				end
				return _F
			end
			local function bD()
				local bE = bB()
				if bn and bn.Parent then
					bn.Modal = bE
					if bn.Visible ~= bE then
						bn.Visible = bE
					end
				end
				if z.MouseBehavior ~= Enum.MouseBehavior.Default then
					z.MouseBehavior = Enum.MouseBehavior.Default
				end
				if not z.MouseIconEnabled then
					z.MouseIconEnabled = _T
				end
			end
			local function bE()
				if bu then
					return
				end
				bu = _T
				_pc(bD)
				bu = _F
			end
			local bF = _F
			local function bG()
				if bn and bn.Parent then
					bn.Modal = _F
					if bn.Visible then
						bn.Visible = _F
					end
				end
				if z.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
					z.MouseBehavior = Enum.MouseBehavior.LockCenter
				end
				if z.MouseIconEnabled then
					if bF or not bA() then
						z.MouseIconEnabled = _F
					end
				end
			end
			local function bH(bI)
				if bu then
					return
				end
				bu = _T
				bF = (bI == _T)
				_pc(bG)
				bu = _F
			end
			local function bI()
				if bn and bn.Parent then
					bn.Modal = _F
					if bn.Visible then
						bn.Visible = _F
					end
				end
				if z.MouseBehavior ~= Enum.MouseBehavior.Default then
					z.MouseBehavior = Enum.MouseBehavior.Default
				end
				if not z.MouseIconEnabled then
					z.MouseIconEnabled = _T
				end
			end
			local function bJ()
				if bu then
					return
				end
				bu = _T
				_pc(bI)
				bu = _F
			end
			e._SyncMouseImpl = function()
				M = L()
				if M or e._Unloaded or e._Teleporting then
					return
				end
				if bw() then
					bo = _T
					bq = _F
					local bK = bB()
					if
						(bn and bn.Parent and (bn.Visible ~= bK or bn.Modal ~= bK))
						or z.MouseBehavior ~= Enum.MouseBehavior.Default
						or not z.MouseIconEnabled
					then
						bE()
					end
					return
				end
				if bn and bn.Parent and (bn.Visible or bn.Modal) then
					_pc(function()
						bn.Modal = _F
						bn.Visible = _F
					end)
				end
				if by() then
					local bK = bo or not bq or (z.MouseBehavior ~= Enum.MouseBehavior.LockCenter)
					bo = _F
					bq = _T
					if
						z.MouseBehavior ~= Enum.MouseBehavior.LockCenter or (z.MouseIconEnabled and (bK or not bA()))
					then
						bH(bK)
					end
					return
				end
				if bo or bq then
					bo = _F
					bq = _F
					if not (bl and bl.MenuIsOpen) then
						bJ()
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
				bv = 0
				M = L()
				if M or e._Unloaded or e._Teleporting then
					return
				end
				_pc(e._SyncMouseImpl)
			end)
			local bK = z:GetPropertyChangedSignal("MouseBehavior"):Connect(function()
				if M or bu or e._Unloaded or e._Teleporting then
					return
				end
				if bv >= 2 then
					return
				end
				if bw() then
					if z.MouseBehavior ~= Enum.MouseBehavior.Default then
						bv = bv + 1
						bo = _T
						bq = _F
						bE()
					end
				elseif by() then
					if z.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
						bv = bv + 1
						bo = _F
						bq = _T
						bH(_T)
					end
				end
			end)
			_tin(e.Connections, bK)
			local bL = z:GetPropertyChangedSignal("MouseIconEnabled"):Connect(function()
				if M or bu or e._Unloaded or e._Teleporting then
					return
				end
				if bv >= 2 then
					return
				end
				if bw() then
					if not z.MouseIconEnabled then
						bv = bv + 1
						bo = _T
						bq = _F
						bE()
					end
				elseif by() then
					if z.MouseIconEnabled and not bA() then
						bv = bv + 1
						bo = _F
						bq = _T
						bH(_T)
					end
				end
			end)
			_tin(e.Connections, bL)
			if bl then
				_pc(function()
					_tin(e.Connections, bl.MenuOpened:Connect(bk))
					_tin(e.Connections, bl.MenuClosed:Connect(bk))
				end)
			end
		end
		aM:GetPropertyChangedSignal("Visible"):Connect(function()
			if not aM.Visible then
				local bl = z:GetFocusedTextBox()
				if bl and ad and bl:IsDescendantOf(ad) then
					_pc(function()
						bl:ReleaseFocus()
					end)
				end
				if e.CloseColorPicker then
					_pc(e.CloseColorPicker)
				end
			end
			bk()
			if e.SyncNotificationVisibility then
				_pc(e.SyncNotificationVisibility)
			end
		end)
		if E then
			_pc(function()
				E:GetPropertyChangedSignal("Team"):Connect(bk)
				E:GetPropertyChangedSignal("CameraMode"):Connect(bk)
				E.CharacterAdded:Connect(function()
					task.defer(bk)
				end)
			end)
		end
		bk()
		aJ.MouseButton1Click:Connect(function()
			if e._MobBtnDragged then
				e._MobBtnDragged = _F
				return
			end
			aM.Visible = not aM.Visible
			bk()
		end)
		local bl = Enum.KeyCode.K
		e.MenuToggleKey = bl
		local bm = {}
		local bn = _F
		local function bo(bq)
			local bu = "K"
			local bv = Enum.KeyCode.K
			if _tf(bq) == "string" then
				_pc(function()
					bv = Enum.KeyCode[bq]
				end)
				bu = bq
			elseif _tf(bq) == "EnumItem" then
				bv = bq
				bu = bq.Name
			end
			e.MenuToggleKey = bv
			bl = bv
			e.Settings["Menu_ToggleKey"] = bu
			if ak.Active and ak.Configs[ak.Active] then
				ak.Configs[ak.Active]["Menu_ToggleKey"] = bu
			end
			if ak.AutoSave then
				_pc(ak.PersistToDisk)
			end
			for _, bw in _ip(bm) do
				if bw and bw.Parent then
					bw.Text = F(bu)
				end
			end
		end
		e.SetMenuToggleKey = bo
		local function bq(bu)
			if bn then
				bn = _F
				local bv = e.MenuToggleKey or Enum.KeyCode.K
				if bu then
					bu.Text = F(bv.Name)
				end
				return
			end
			bn = _T
			if bu then
				bu.Text = F("...")
			end
			local bv
			bv = z.InputBegan:Connect(function(bw)
				local by = bw.UserInputType == Enum.UserInputType.Keyboard
				local bA = bw.UserInputType.Name:find("Gamepad")
				if by or bA then
					if bv then
						bv:Disconnect()
						bv = nil
					end
					bn = _F
					if bw.KeyCode == Enum.KeyCode.Escape or bw.KeyCode == Enum.KeyCode.ButtonB then
						local bB = e.MenuToggleKey or Enum.KeyCode.K
						if bu then
							bu.Text = F(bB.Name)
						end
					elseif
						bw.KeyCode == Enum.KeyCode.Backspace
						or bw.KeyCode == Enum.KeyCode.Delete
						or bw.KeyCode == Enum.KeyCode.ButtonSelect
					then
						bo(Enum.KeyCode.K)
					elseif bw.KeyCode and bw.KeyCode ~= Enum.KeyCode.Unknown then
						bo(bw.KeyCode)
					else
						local bB = e.MenuToggleKey or Enum.KeyCode.K
						if bu then
							bu.Text = F(bB.Name)
						end
					end
				end
			end)
		end
		local bu = z.InputBegan:Connect(function(bv)
			if bn or (e._ListeningBindCount or 0) > 0 then
				return
			end
			if z:GetFocusedTextBox() then
				return
			end
			if bv.UserInputType == Enum.UserInputType.Keyboard or bv.UserInputType.Name:find("Gamepad") then
				local bw = e.MenuToggleKey or bl or Enum.KeyCode.K
				if bv.KeyCode == bw or (bw == Enum.KeyCode.RightShift and bv.KeyCode == Enum.KeyCode.Insert) then
					aM.Visible = not aM.Visible
					bk()
				end
				for _, by in _ip(e.RegisteredKeybinds or {}) do
					if by.Key == bv.KeyCode and by.Toggle then
						if e.InvokeKeybindToggle then
							e.InvokeKeybindToggle(by)
						else
							by.Toggle()
						end
					end
				end
			end
		end)
		_tin(e.Connections, bu)
		do
			local bv = _iw("Frame")
			bv.Name = "KatalystMobileKeybinds"
			bv.Size = _un(1, 0, 1, 0)
			bv.Position = _un(0, 0, 0, 0)
			bv.BackgroundTransparency = 1
			bv.BorderSizePixel = 0
			bv.ZIndex = 115
			bv.Parent = ad
			e.MobileKeybindsContainer = bv
			local bw = {}
			local by = {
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
			local function bA(bB)
				if not bB or bB == "None" or bB == "Unknown" then
					return "M"
				end
				return by[bB] or (#bB <= 4 and bB:upper() or bB:sub(1, 3):upper())
			end
			local function bB(bD)
				local bE = _ts(bD or "Key")
				bE = bE:gsub(" Engine$", ""):gsub(" & Max FPS Cap", "")
				if #bE > 16 then
					bE = bE:sub(1, 15) .. "."
				end
				return bE
			end
			local function bD()
				local bE = workspace.CurrentCamera or J
				return (bE and bE.ViewportSize) or _v2(1280, 720)
			end
			local function bE(bF)
				if type(bF) ~= "string" or bF == "" then
					return nil, nil
				end
				local sx, sy = bF:match("^([%d%.%-]+),([%d%.%-]+)$")
				local fx, fy = _tn(sx), _tn(sy)
				if fx and fy then
					return _mc(fx, 0, 0.98), _mc(fy, 0, 0.98)
				end
				return nil, nil
			end
			local function bF(px, py, bG, vp)
				local bH = _mx(8, vp.X - bG - 6)
				local bI = _mx(8, vp.Y - bG - 6)
				return _mc(_mf(px + 0.5), 6, bH), _mc(_mf(py + 0.5), 6, bI)
			end
			local function bG(bH)
				if not bH then
					return _F
				end
				if bH.GetActive then
					local ok, bI = _pc(bH.GetActive)
					if ok then
						return bI == _T
					end
				end
				return (e.Settings[bH.Name .. "_Enabled"] == _T)
					or (e.Settings[bH.Name] == _T)
					or (bH.DisplayName ~= nil and e.Settings[bH.DisplayName] == _T)
			end
			local function bH(bI)
				if e.Settings["Mobile Keybinds_Enabled"] ~= _T then
					return _F
				end
				if not bI then
					return _F
				end
				if bI.MobPinned == _T then
					return _T
				end
				local bJ = e.Settings["Mobile Keybinds_AutoShow"]
				if bJ == nil then
					bJ = _T
				end
				if bJ and bI.Key and bI.Key ~= Enum.KeyCode.Unknown then
					return _T
				end
				return _F
			end
			local function bI(bJ)
				if not bJ or not bJ.Button or not bJ.Button.Parent then
					return
				end
				local bK = bG(bJ.Bind)
				local bL = _tn(e.Settings["Mobile Keybinds_ButtonTransparency"]) or 15
				local bM = _mc(bL / 100, 0, 0.85)
				local bN = (bJ.Bind and bJ.Bind.Key and bJ.Bind.Key ~= Enum.KeyCode.Unknown) and bJ.Bind.Key.Name
					or "None"
				bJ.Button.BackgroundColor3 = Q.SidebarBg
				bJ.Button.BackgroundTransparency = bM
				bJ.Stroke.Color = bK and Q.Accent or Q.BorderActive
				bJ.Stroke.Thickness = bK and 1.5 or 1
				bJ.Label.TextColor3 = bK and Q.TextActive or Q.ButtonText
				bJ.StatusBar.BackgroundColor3 = bK and Q.Accent or Q.Divider
				bJ.StatusBar.BackgroundTransparency = bK and 0 or 0.45
				bJ.KeyBadge.Text = bA(bN)
				bJ.KeyBadge.TextColor3 = bK and Q.Accent or Q.KeybindText
			end
			local function bJ(bK)
				local bL = _mc(_tn(e.Settings["Mobile Keybinds_ButtonSize"]) or 46, 34, 72)
				local bM = _iw("TextButton")
				bM.Name = "MobBind_" .. _ts(bK.SettingKey or bK.Name)
				bM.Size = _un(0, bL, 0, bL)
				bM.BackgroundColor3 = Q.SidebarBg
				bM.BackgroundTransparency = 0.15
				bM.BorderSizePixel = 0
				bM.AutoButtonColor = _F
				bM.Text = ""
				bM.ZIndex = 116
				bM.Parent = bv
				local bN = _iw("UICorner", bM)
				bN.CornerRadius = UDim.new(0, 7)
				local bO = _iw("UIStroke", bM)
				bO.Color = Q.BorderActive
				bO.Thickness = 1
				local bP = _iw("TextLabel", bM)
				bP.Name = "Badge"
				bP.Size = _un(1, -6, 0, 10)
				bP.Position = _un(0, 3, 0, 3)
				bP.BackgroundTransparency = 1
				bP.Font = Enum.Font.RobotoMono
				bP.Text = "M"
				bP.TextSize = 8
				bP.TextXAlignment = Enum.TextXAlignment.Right
				bP.ZIndex = 117
				local bQ = _iw("TextLabel", bM)
				bQ.Name = "Title"
				bQ.Size = _un(1, -8, 1, -18)
				bQ.Position = _un(0, 4, 0, 11)
				bQ.BackgroundTransparency = 1
				bQ.Font = Enum.Font.GothamBold
				bQ.Text = bB(bK.DisplayName or bK.Name)
				bQ.TextWrapped = _T
				bQ.TextSize = _mc(_mf(bL * 0.2 + 0.5), 8, 13)
				bQ.LineHeight = 0.92
				bQ.ZIndex = 117
				local bR = _iw("Frame", bM)
				bR.Name = "StatusBar"
				bR.Size = _un(0.55, 0, 0, 2)
				bR.Position = _un(0.225, 0, 1, -4)
				bR.BorderSizePixel = 0
				bR.ZIndex = 117
				local bT = _iw("UICorner", bR)
				bT.CornerRadius = UDim.new(1, 0)
				local bU =
					{ Button = bM, Stroke = bO, Label = bQ, KeyBadge = bP, StatusBar = bR, Bind = bK, SizePx = bL }
				local bV = nil
				local bW = _F
				local bX = _F
				local bY, bZ, b0 = nil, 0, 0
				bM.InputBegan:Connect(function(b1)
					if
						b1.UserInputType ~= Enum.UserInputType.Touch
						and b1.UserInputType ~= Enum.UserInputType.MouseButton1
					then
						return
					end
					if bV then
						bV:Disconnect()
						bV = nil
					end
					bW = _T
					bX = _F
					bY = b1.Position
					local b2 = bU.SizePx or bL
					local vp = bD()
					local cx, cy = bF(bM.Position.X.Offset, bM.Position.Y.Offset, b2, vp)
					bZ, b0 = cx, cy
					bV = z.InputChanged:Connect(function(b3)
						if not bW then
							return
						end
						if
							b3.UserInputType ~= Enum.UserInputType.Touch
							and b3.UserInputType ~= Enum.UserInputType.MouseMovement
						then
							return
						end
						if b3.UserInputType == Enum.UserInputType.Touch and b3 ~= b1 then
							return
						end
						local b4 = b3.Position - bY
						if b4.Magnitude > 8 and e.Settings["Mobile Keybinds_LockPositions"] ~= _T then
							bX = _T
							local b5 = bD()
							local nx, ny = bF(bZ + b4.X, b0 + b4.Y, bU.SizePx or bL, b5)
							bM.Position = _un(0, nx, 0, ny)
						end
					end)
					b1.Changed:Connect(function()
						if b1.UserInputState == Enum.UserInputState.End and bW then
							bW = _F
							if bV then
								bV:Disconnect()
								bV = nil
							end
							if bX then
								local b3 = bD()
								local b4 = (bK.SettingKey or bK.Name) .. "_MobPos"
								local fx = _mc(bM.Position.X.Offset / _mx(1, b3.X), 0, 0.98)
								local fy = _mc(bM.Position.Y.Offset / _mx(1, b3.Y), 0, 0.98)
								aq(b4, _sf("%.4f,%.4f", fx, fy))
							else
								if bK.Toggle then
									if e.InvokeKeybindToggle then
										e.InvokeKeybindToggle(bK)
									else
										bK.Toggle()
									end
								end
								bI(bU)
							end
						end
					end)
				end)
				bI(bU)
				return bU
			end
			function e.SyncMobileKeybindStates()
				for _, bK in _pr(bw) do
					bI(bK)
				end
			end
			function e.RefreshAllBindButtons()
				for _, bK in _ip(e.RegisteredKeybinds or {}) do
					if bK.RefreshBindVisual then
						_pc(bK.RefreshBindVisual)
					end
				end
			end
			function e.RebuildMobileKeybinds()
				local bK = M or (e.Settings["Mobile Keybinds_Enabled"] == _T)
				if aJ and aJ.Parent then
					aJ.Visible = bK
				end
				local bL = _mc(_tn(e.Settings["Mobile Keybinds_ButtonSize"]) or 46, 34, 72)
				local vp = bD()
				local bM = {}
				local bN = 0
				local bO = 8
				local bP = bL + bO
				local bQ = _mx(48, _mf(vp.Y * 0.18))
				local bR = _mx(2, _mf((vp.Y - bQ - 24) / bP))
				for _, bT in _ip(e.RegisteredKeybinds or {}) do
					local id = bT.SettingKey or bT.Name
					if bH(bT) and not bM[id] then
						bM[id] = _T
						bN = bN + 1
						local bU = bw[id]
						if not bU or not bU.Button or not bU.Button.Parent then
							bU = bJ(bT)
							bw[id] = bU
						end
						bU.Bind = bT
						bU.SizePx = bL
						bU.Button.Size = _un(0, bL, 0, bL)
						bU.Label.TextSize = _mc(_mf(bL * 0.2 + 0.5), 8, 13)
						bU.Label.Text = bB(bT.DisplayName or bT.Name)
						local bV = id .. "_MobPos"
						local fx, fy = bE(e.Settings[bV])
						local px, py
						if fx and fy then
							px, py = bF(fx * vp.X, fy * vp.Y, bL, vp)
						else
							local bW = _mf((bN - 1) / bR)
							local bX = (bN - 1) % bR
							local bY = vp.X - bL - 14 - (bW * bP)
							local bZ = bQ + (bX * bP)
							px, py = bF(bY, bZ, bL, vp)
						end
						bU.Button.Position = _un(0, px, 0, py)
						bI(bU)
					end
				end
				for id, bT in _pr(bw) do
					if not bM[id] then
						if bT.Button and bT.Button.Parent then
							_pc(function()
								bT.Button:Destroy()
							end)
						end
						bw[id] = nil
					end
				end
			end
			function e.MobileKeybindsSync(bK)
				if type(bK) == "string" and bK:sub(1, 15) == "Mobile Keybinds" then
					if bK == "Mobile Keybinds_ButtonTransparency" then
						e.SyncMobileKeybindStates()
					else
						e.RebuildMobileKeybinds()
					end
				else
					e.SyncMobileKeybindStates()
				end
			end
			function e.ResetMobileKeybindPositions()
				if aJ and aJ.Parent then
					aJ.Position = _un(0, 14, 0.45, 0)
				end
				for _, bK in _ip(e.RegisteredKeybinds or {}) do
					local bL = (bK.SettingKey or bK.Name) .. "_MobPos"
					if e.Settings[bL] ~= nil and e.Settings[bL] ~= "" then
						aq(bL, "")
					end
				end
				e.RebuildMobileKeybinds()
				ae("Mobile Keybinds", "Reset mobile button positions to default layout.", "info", 2.0)
			end
			function e.IsPointOverMobileKeybinds(bK)
				if not bK or e.Settings["Mobile Keybinds_Enabled"] ~= _T then
					return _F
				end
				local bL = _V2.zero
				if D then
					local ok, gi = _pc(function()
						return D:GetGuiInset()
					end)
					if ok and gi then
						bL = gi
					end
				end
				for _, bM in _pr(bw) do
					local bN = bM.Button
					if bN and bN.Parent and bN.Visible then
						local p = bN.AbsolutePosition
						local s = bN.AbsoluteSize
						if s.X > 0 and s.Y > 0 then
							if
								(bK.X >= p.X and bK.X <= (p.X + s.X) and bK.Y >= p.Y and bK.Y <= (p.Y + s.Y))
								or (
									bK.X >= p.X
									and bK.X <= (p.X + s.X)
									and (bK.Y - bL.Y) >= p.Y
									and (bK.Y - bL.Y) <= (p.Y + s.Y)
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
			an("Mobile Keybinds_Enabled", M, function()
				e.RebuildMobileKeybinds()
			end)
			an("Mobile Keybinds_AutoShow", _T, function()
				e.RebuildMobileKeybinds()
			end)
			an("Mobile Keybinds_TapToPin", M, function()
				e.RefreshAllBindButtons()
			end)
			an("Mobile Keybinds_LockPositions", _F)
			an("Mobile Keybinds_ButtonSize", 46, function()
				e.RebuildMobileKeybinds()
			end)
			an("Mobile Keybinds_ButtonTransparency", 15, function()
				e.SyncMobileKeybindStates()
			end)
		end
		e.MakeDraggableHud(aM, nil, {
			CanBegin = function(bv)
				local bw = bv.Position
				local by = (e.MainUIScale and e.MainUIScale.Scale) or 1.0
				return bw.Y <= aM.AbsolutePosition.Y + (36 * by)
			end,
		})
		local bv = _iw("Frame")
		bv.Name = "Sidebar"
		bv.Size = _un(0, P, 1, 0)
		bv.BackgroundColor3 = Q.SidebarBg
		bv.BorderSizePixel = 0
		bv.Parent = aM
		e.Sidebar = bv
		Y(bv, "BackgroundColor3", "SidebarBg")
		local bw = _iw("UICorner", bv)
		bw.CornerRadius = UDim.new(0, 8)
		local by = _iw("Frame")
		by.Name = "IconContainer"
		by.Size = _un(1, 0, 1, -20)
		by.Position = _un(0, 0, 0, 10)
		by.BackgroundTransparency = 1
		by.Parent = bv
		local bA = _iw("UIListLayout", by)
		bA.HorizontalAlignment = Enum.HorizontalAlignment.Center
		bA.Padding = UDim.new(0, 4)
		bA.SortOrder = Enum.SortOrder.LayoutOrder
		local bB = _iw("TextLabel")
		bB.Name = "HeaderTitle"
		bB.Size = _un(1, -P - 136, 0, 30)
		bB.Position = _un(0, P + 12, 0, 6)
		bB.BackgroundTransparency = 1
		bB.Font = Enum.Font.Ubuntu
		bB.RichText = _T
		bB.Text = "<b>Dashboard</b>"
		bB.TextColor3 = Q.TextActive
		bB.TextSize = 13
		bB.TextXAlignment = Enum.TextXAlignment.Left
		bB.Parent = aM
		Y(bB, "TextColor3", "TextActive")
		an("Menu_ToggleKey", "K", function(v)
			bo(v)
		end)
		local bD = _iw("TextLabel")
		bD.Name = "Watermark"
		bD.Size = _un(0, 110, 0, 22)
		bD.Position = _un(1, -122, 0, 8)
		bD.BackgroundTransparency = 1
		bD.Font = Enum.Font.Ubuntu
		bD.Text = "katalyst"
		bD.TextColor3 = Q.TextDim
		bD.TextSize = 9
		bD.TextXAlignment = Enum.TextXAlignment.Right
		bD.Parent = aM
		Y(bD, "TextColor3", "TextDim")
		local bE = _iw("Frame")
		bE.Name = "ContentArea"
		bE.Size = _un(1, -P - 14, 1, -40)
		bE.Position = _un(0, P + 8, 0, 36)
		bE.BackgroundTransparency = 1
		bE.ClipsDescendants = _T
		bE.Parent = aM
		local bF = {}
		local function bG(bH, bI, bJ)
			local bK = bF[bH]
			if not bK then
				return
			end
			for i = 1, #bK.strokes do
				local st = bK.strokes[i]
				if bJ and bJ > 0 then
					H(st, { Color = bI }, bJ)
				else
					st.Color = bI
				end
			end
			for i = 1, #bK.fills do
				local fl = bK.fills[i]
				if bJ and bJ > 0 then
					H(fl, { BackgroundColor3 = bI }, bJ)
				else
					fl.BackgroundColor3 = bI
				end
			end
		end
		local function bH(bI, bJ)
			local bK = _iw("Frame")
			bK.Name = "VectorIcon"
			bK.AnchorPoint = _v2(0.5, 0.5)
			bK.Position = _un(0.5, 0, 0.5, 0)
			bK.Size = _un(0, 18, 0, 18)
			bK.BackgroundTransparency = 1
			bK.BorderSizePixel = 0
			bK.Parent = bI
			local bL = {}
			local bM = {}
			local function bN(x, y, w, h, bO, bP, bQ, bR)
				local f = _iw("Frame", bK)
				f.Position = _un(0, x, 0, y)
				f.Size = _un(0, w, 0, h)
				f.BorderSizePixel = 0
				f.ZIndex = bQ or 1
				if bR then
					f.BackgroundColor3 = Q.SidebarBg
					f.BackgroundTransparency = 0
					Y(f, "BackgroundColor3", "SidebarBg")
				else
					f.BackgroundTransparency = 1
				end
				if bO and bO > 0 then
					local c = _iw("UICorner", f)
					c.CornerRadius = (bO >= 99) and UDim.new(1, 0) or UDim.new(0, bO)
				end
				local s = _iw("UIStroke", f)
				s.Color = Q.TabDim
				s.Thickness = bP or 1.2
				_tin(bL, s)
				return f
			end
			local function bO(x, y, w, h, bP, bQ)
				local f = _iw("Frame", bK)
				f.Position = _un(0, x, 0, y)
				f.Size = _un(0, w, 0, h)
				f.BackgroundColor3 = Q.TabDim
				f.BackgroundTransparency = 0
				f.BorderSizePixel = 0
				f.ZIndex = bQ or 1
				if bP and bP > 0 then
					local c = _iw("UICorner", f)
					c.CornerRadius = (bP >= 99) and UDim.new(1, 0) or UDim.new(0, bP)
				end
				_tin(bM, f)
				return f
			end
			if bJ == "Dashboard" then
				bN(3, 3, 4, 5, 1, 1.2, 1)
				bN(3, 12, 4, 3, 1, 1.2, 1)
				bN(11, 3, 4, 3, 1, 1.2, 1)
				bN(11, 10, 4, 5, 1, 1.2, 1)
			elseif bJ == "Visuals" then
				bN(2, 5, 14, 8, 99, 1.25, 1)
				bN(6.5, 6.5, 5, 5, 99, 1.2, 2)
				bO(8, 8, 2, 2, 99, 3)
			elseif bJ == "Combat" then
				bN(4, 4, 10, 10, 99, 1.25, 1)
				bO(8, 1, 2, 4, 99, 2)
				bO(8, 13, 2, 4, 99, 2)
				bO(1, 8, 4, 2, 99, 2)
				bO(13, 8, 4, 2, 99, 2)
				bO(8, 8, 2, 2, 99, 2)
			elseif bJ == "Misc" then
				bO(2, 3.25, 14, 1.5, 99, 1)
				bN(10.5, 2.25, 3.5, 3.5, 99, 1.25, 2, _T)
				bO(2, 8.25, 14, 1.5, 99, 1)
				bN(4.5, 7.25, 3.5, 3.5, 99, 1.25, 2, _T)
				bO(2, 13.25, 14, 1.5, 99, 1)
				bN(9.5, 12.25, 3.5, 3.5, 99, 1.25, 2, _T)
			elseif bJ == "Lobby Statistics" then
				bO(2, 15, 14, 1.5, 99, 1)
				bO(3, 9, 2.5, 5, 1, 1)
				bO(7.75, 3, 2.5, 11, 1, 1)
				bO(12.5, 6, 2.5, 8, 1, 1)
			else
				bN(3, 4, 4, 2, 1, 1.2, 1)
				bN(3, 6, 12, 8, 1, 1.2, 2, _T)
				bO(5.5, 9.5, 7, 1.2, 99, 3)
			end
			bF[bJ] = { strokes = bL, fills = bM }
			return bK
		end
		local function bI(bJ)
			if
				e.CurrentTab == bJ
				and e.TabPages[bJ]
				and e.TabPages[bJ].Visible
				and e.TabPages[bJ].GroupTransparency == 0
			then
				return
			end
			e.CurrentTab = bJ
			if bB then
				bB.Text = "<b>" .. _ts(bJ) .. "</b>"
			end
			for id, bK in _pr(e.TabPages) do
				if id == bJ then
					bK.Visible = _T
					bK.GroupTransparency = 0
					H(bK, { GroupTransparency = 0 }, 0.15)
				else
					bK.Visible = _F
				end
			end
			for id, bK in _pr(e.TabButtons) do
				local bL = (id == bJ)
				bG(id, bL and Q.TabActive or Q.TabDim, 0.12)
				local bM = bK:FindFirstChild("ActiveBar")
				if bM then
					H(bM, { BackgroundTransparency = bL and 0 or 1 }, 0.12)
				end
				bK.BackgroundTransparency = 1
			end
		end
		local function bJ(id, bK, bL)
			local bM = _iw("TextButton")
			bM.Name = _sf("TabBtn_%02d_%s", bL or 1, id)
			bM.LayoutOrder = bL or 1
			bM.Size = _un(0, 32, 0, 32)
			bM.BackgroundTransparency = 1
			bM.BorderSizePixel = 0
			bM.AutoButtonColor = _F
			bM.Text = ""
			bM.Parent = by
			local bN = _iw("Frame", bM)
			bN.Name = "ActiveBar"
			bN.Size = _un(0, 2, 0, 16)
			bN.Position = _un(0, 0, 0.5, -8)
			bN.BackgroundColor3 = Q.Accent
			bN.BorderSizePixel = 0
			bN.BackgroundTransparency = 1
			Y(bN, "BackgroundColor3", "Accent")
			bH(bM, id)
			Z(function()
				if not bM or not bM.Parent then
					return
				end
				bG(id, (e.CurrentTab == id) and Q.TabActive or Q.TabDim, 0)
			end)
			aa("button", function(bs)
				if not bM or not bM.Parent then
					return
				end
				bM.Size = _un(0, 32, 0, _mc(_mf(32 * bs + 0.5), 28, 52))
			end)
			bM.MouseEnter:Connect(function()
				if e.CurrentTab ~= id then
					bG(id, Q.TabHover, 0.1)
				end
			end)
			bM.MouseLeave:Connect(function()
				if e.CurrentTab ~= id then
					bG(id, Q.TabDim, 0.1)
				end
			end)
			bM.MouseButton1Click:Connect(function()
				bI(id)
			end)
			local bO = _iw("CanvasGroup")
			bO.Name = "Page_" .. id
			bO.Size = _un(1, 0, 1, 0)
			bO.BackgroundTransparency = 1
			bO.BorderSizePixel = 0
			bO.Visible = _F
			bO.Parent = bE
			local bP = _iw("ScrollingFrame")
			bP.Name = "Scroll"
			bP.Size = _un(1, 0, 1, 0)
			bP.BackgroundTransparency = 1
			bP.BorderSizePixel = 0
			bP.ScrollBarThickness = 2
			bP.ScrollBarImageColor3 = Q.BorderActive
			bP.CanvasSize = _un(0, 0, 0, 0)
			bP.AutomaticCanvasSize = Enum.AutomaticSize.Y
			bP.Parent = bO
			Y(bP, "ScrollBarImageColor3", "BorderActive")
			local bQ = _iw("UIListLayout", bP)
			bQ.Padding = UDim.new(0, 4)
			bQ.SortOrder = Enum.SortOrder.LayoutOrder
			local bR = _iw("UIPadding", bP)
			bR.PaddingTop = UDim.new(0, 4)
			bR.PaddingBottom = UDim.new(0, 10)
			bR.PaddingLeft = UDim.new(0, 2)
			bR.PaddingRight = UDim.new(0, 6)
			e.TabPages[id] = bO
			e.TabButtons[id] = bM
			return bP
		end
		local bK, bL = nil, nil
		local function bM()
			if bK then
				bK:Destroy()
				bK = nil
			end
			if bL then
				bL:Destroy()
				bL = nil
			end
			e.ColorPickerOverlay = nil
		end
		e.CloseColorPicker = bM
		local function bN(bO, bP, bQ)
			if bK then
				bM()
				return
			end
			bL = _iw("TextButton", ad)
			e.ColorPickerOverlay = bL
			bL.Size = _un(1, 0, 1, 0)
			bL.BackgroundTransparency = 1
			bL.Text = ""
			bL.ZIndex = 90
			bL.MouseButton1Click:Connect(bM)
			local bR = _iw("Frame", ad)
			bR.Name = "ColorPickerPopup"
			bR.Size = _un(0, 140, 0, 145)
			local ax, ay = bO.AbsolutePosition.X, bO.AbsolutePosition.Y
			bR.Position =
				_un(0, _mc(ax + 20, 10, ad.AbsoluteSize.X - 150), 0, _mc(ay - 20, 10, ad.AbsoluteSize.Y - 155))
			bR.BackgroundColor3 = Q.PopupBg
			bR.BorderSizePixel = 0
			bR.ZIndex = 95
			bK = bR
			local bT = _iw("UICorner", bR)
			bT.CornerRadius = UDim.new(0, 6)
			local bU = _iw("UIStroke", bR)
			bU.Color = Q.PopupBorder
			bU.Thickness = 1
			local h, s, v = _C3.toHSV(bP or _cr(255, 255, 255))
			local bV = _iw("ImageButton", bR)
			bV.Size = _un(1, -16, 0, 75)
			bV.Position = _un(0, 8, 0, 8)
			bV.Image = "rbxassetid://4155801252"
			bV.BackgroundColor3 = _C3.fromHSV(h, 1, 1)
			bV.BorderSizePixel = 0
			bV.AutoButtonColor = _F
			bV.ZIndex = 96
			local bW = _iw("Frame", bV)
			bW.Size = _un(0, 5, 0, 5)
			bW.AnchorPoint = _v2(0.5, 0.5)
			bW.Position = _un(s, 0, 1 - v, 0)
			bW.BackgroundColor3 = _cr(255, 255, 255)
			bW.BorderSizePixel = 0
			local bX = _iw("UICorner", bW)
			bX.CornerRadius = UDim.new(1, 0)
			local bY = _iw("TextButton", bR)
			bY.Size = _un(1, -16, 0, 7)
			bY.Position = _un(0, 8, 0, 88)
			bY.BorderSizePixel = 0
			bY.Text = ""
			bY.AutoButtonColor = _F
			bY.ZIndex = 96
			local bZ = _iw("UICorner", bY)
			bZ.CornerRadius = UDim.new(1, 0)
			local b0 = _iw("UIGradient", bY)
			b0.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, _cr(255, 0, 0)),
				ColorSequenceKeypoint.new(0.17, _cr(255, 255, 0)),
				ColorSequenceKeypoint.new(0.33, _cr(0, 255, 0)),
				ColorSequenceKeypoint.new(0.50, _cr(0, 255, 255)),
				ColorSequenceKeypoint.new(0.67, _cr(0, 0, 255)),
				ColorSequenceKeypoint.new(0.83, _cr(255, 0, 255)),
				ColorSequenceKeypoint.new(1.00, _cr(255, 0, 0)),
			})
			local b1 = _iw("TextBox", bR)
			b1.Size = _un(1, -16, 0, 20)
			b1.Position = _un(0, 8, 0, 102)
			b1.BackgroundColor3 = Q.InputBg
			b1.BorderSizePixel = 0
			b1.Font = Enum.Font.GothamMedium
			b1.RichText = _T
			b1.Text = F("#" .. (bP or _cr(255, 255, 255)):ToHex():upper())
			b1.TextColor3 = Q.TextActive
			b1.TextSize = 10
			b1.ZIndex = 96
			local b2 = _iw("UICorner", b1)
			b2.CornerRadius = UDim.new(0, 4)
			local function b3(c)
				bO.BackgroundColor3 = c
				b1.Text = F("#" .. c:ToHex():upper())
				if bQ then
					bQ(c)
				end
			end
			local function b4()
				local c = _C3.fromHSV(h, s, v)
				bV.BackgroundColor3 = _C3.fromHSV(h, 1, 1)
				bW.Position = _un(s, 0, 1 - v, 0)
				b3(c)
			end
			b1.FocusLost:Connect(function()
				local b5 = b1.Text:gsub("#", ""):gsub("%s+", "")
				local b6, b7 = _pc(function()
					return _C3.fromHex(b5)
				end)
				if b6 and b7 then
					h, s, v = _C3.toHSV(b7)
					b4()
				else
					b1.Text = F("#" .. _C3.fromHSV(h, s, v):ToHex():upper())
				end
			end)
			local b5, b6 = _F, _F
			bV.InputBegan:Connect(function(b7)
				if
					b7.UserInputType == Enum.UserInputType.MouseButton1
					or b7.UserInputType == Enum.UserInputType.Touch
				then
					b5 = _T
					s = _mc((b7.Position.X - bV.AbsolutePosition.X) / bV.AbsoluteSize.X, 0, 1)
					v = 1 - _mc((b7.Position.Y - bV.AbsolutePosition.Y) / bV.AbsoluteSize.Y, 0, 1)
					b4()
				end
			end)
			bY.InputBegan:Connect(function(b7)
				if
					b7.UserInputType == Enum.UserInputType.MouseButton1
					or b7.UserInputType == Enum.UserInputType.Touch
				then
					b6 = _T
					h = _mc((b7.Position.X - bY.AbsolutePosition.X) / bY.AbsoluteSize.X, 0, 1)
					b4()
				end
			end)
			z.InputEnded:Connect(function(b7)
				if
					b7.UserInputType == Enum.UserInputType.MouseButton1
					or b7.UserInputType == Enum.UserInputType.Touch
				then
					b5 = _F
					b6 = _F
				end
			end)
			z.InputChanged:Connect(function(b7)
				if
					b7.UserInputType == Enum.UserInputType.MouseMovement
					or b7.UserInputType == Enum.UserInputType.Touch
				then
					if b5 then
						s = _mc((b7.Position.X - bV.AbsolutePosition.X) / bV.AbsoluteSize.X, 0, 1)
						v = 1 - _mc((b7.Position.Y - bV.AbsolutePosition.Y) / bV.AbsoluteSize.Y, 0, 1)
						b4()
					elseif b6 then
						h = _mc((b7.Position.X - bY.AbsolutePosition.X) / bY.AbsoluteSize.X, 0, 1)
						b4()
					end
				end
			end)
		end
		local UI = {}
		function UI.createTwoColumnLayout(bO)
			local bP = bO:FindFirstChildOfClass("UIListLayout")
			if bP then
				bP:Destroy()
			end
			local bQ = _iw("Frame", bO)
			bQ.Name = "LeftColumn"
			bQ.Size = _un(0.5, -6, 1, 0)
			bQ.Position = _un(0, 0, 0, 0)
			bQ.BackgroundTransparency = 1
			local bR = _iw("UIListLayout", bQ)
			bR.Padding = UDim.new(0, 10)
			bR.SortOrder = Enum.SortOrder.LayoutOrder
			local bT = _iw("Frame", bO)
			bT.Name = "RightColumn"
			bT.Size = _un(0.5, -6, 1, 0)
			bT.Position = _un(0.5, 6, 0, 0)
			bT.BackgroundTransparency = 1
			local bU = _iw("UIListLayout", bT)
			bU.Padding = UDim.new(0, 10)
			bU.SortOrder = Enum.SortOrder.LayoutOrder
			return bQ, bT
		end
		function UI.createCard(bO, bP, bQ)
			local bR = _iw("Frame", bO)
			local bT = (bP ~= nil and bP ~= "")
			local bU = bT and bP:gsub("%s+", "") or "Section"
			bR.Name = "Card_" .. bU
			bR.Size = _un(1, 0, 0, bT and 44 or 16)
			bR.AutomaticSize = Enum.AutomaticSize.Y
			bR.BackgroundColor3 = Q.SidebarBg
			bR.BorderSizePixel = 0
			bR.LayoutOrder = bQ or 1
			Y(bR, "BackgroundColor3", "SidebarBg")
			local bV = _iw("UICorner", bR)
			bV.CornerRadius = UDim.new(0, 3)
			local bW = _iw("UIStroke", bR)
			bW.Color = Q.Border
			bW.Thickness = 1
			Y(bW, "Color", "Border")
			local bX = 8
			if bT then
				local bY = _iw("TextLabel", bR)
				bY.Name = "Header"
				bY.Size = _un(1, -24, 0, 14)
				bY.Position = _un(0, 12, 0, 10)
				bY.BackgroundTransparency = 1
				bY.Font = Enum.Font.GothamBold
				bY.Text = bP
				bY.TextSize = 11
				bY.TextColor3 = Q.TextDim
				bY.TextXAlignment = Enum.TextXAlignment.Left
				Y(bY, "TextColor3", "TextDim")
				local bZ = _iw("Frame", bR)
				bZ.Name = "Divider"
				bZ.Size = _un(1, -24, 0, 1)
				bZ.Position = _un(0, 12, 0, 29)
				bZ.BackgroundColor3 = Q.Divider
				bZ.BorderSizePixel = 0
				Y(bZ, "BackgroundColor3", "Divider")
				bX = 36
			end
			local bY = _iw("Frame", bR)
			bY.Name = "Content"
			bY.Size = _un(1, -24, 0, 0)
			bY.Position = _un(0, 12, 0, bX)
			bY.AutomaticSize = Enum.AutomaticSize.Y
			bY.BackgroundTransparency = 1
			local bZ = _iw("UIPadding", bY)
			bZ.PaddingBottom = UDim.new(0, 8)
			if not bT then
				bZ.PaddingTop = UDim.new(0, 4)
			end
			local b0 = _iw("UIListLayout", bY)
			b0.Padding = UDim.new(0, 6)
			b0.SortOrder = Enum.SortOrder.LayoutOrder
			return bY, bR
		end
		function UI.createCategory(bO, bP)
			local bQ = _iw("Frame", bO)
			bQ.Name = "Cat_" .. bP
			bQ.Size = _un(1, 0, 0, 22)
			bQ.BackgroundTransparency = 1
			bQ.BorderSizePixel = 0
			bQ.ClipsDescendants = _T
			local bR = _iw("Frame", bQ)
			bR.Size = _un(1, 0, 0, 20)
			bR.BackgroundTransparency = 1
			local bT = _iw("TextLabel", bR)
			bT.Size = _un(0, 12, 1, 0)
			bT.Position = _un(0, 3, 0, 0)
			bT.BackgroundTransparency = 1
			bT.Font = Enum.Font.GothamMedium
			bT.Text = "▶"
			bT.TextColor3 = Q.TextMuted
			bT.TextSize = 7
			local bU = _iw("TextLabel", bR)
			bU.Size = _un(1, -20, 1, 0)
			bU.Position = _un(0, 18, 0, 0)
			bU.BackgroundTransparency = 1
			bU.Font = Enum.Font.GothamBold
			bU.RichText = _T
			bU.Text = F(bP)
			bU.TextColor3 = Q.TextDim
			bU.TextSize = 10
			bU.TextXAlignment = Enum.TextXAlignment.Left
			local bV = _iw("TextButton", bR)
			bV.Size = _un(1, 0, 1, 0)
			bV.BackgroundTransparency = 1
			bV.Text = ""
			local bW = _iw("Frame", bQ)
			bW.Size = _un(1, -4, 0, 0)
			bW.Position = _un(0, 4, 0, 22)
			bW.BackgroundTransparency = 1
			bW.Visible = _F
			local bX = _iw("UIListLayout", bW)
			bX.Padding = UDim.new(0, 4)
			local bY = _F
			local function bZ()
				return _mf(20 * (T.Toggle or 1) + 0.5)
			end
			Z(function()
				bT.TextColor3 = Q.TextMuted
				bU.TextColor3 = bY and Q.TextActive or Q.TextDim
			end)
			aa("toggle", function(ts)
				local b0 = _mf(20 * ts + 0.5)
				bR.Size = _un(1, 0, 0, b0)
				bU.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				bT.TextSize = _mc(_mf(7 * ts + 0.5), 7, 11)
				bW.Position = _un(0, 4, 0, b0 + 2)
				bQ.Size = _un(1, 0, 0, bY and (bX.AbsoluteContentSize.Y + b0 + 6) or (b0 + 2))
			end)
			bV.MouseButton1Click:Connect(function()
				bY = not bY
				bW.Visible = bY
				local b0 = bZ()
				H(bT, { Rotation = bY and 90 or 0 }, 0.15)
				H(bU, { TextColor3 = bY and Q.TextActive or Q.TextDim }, 0.15)
				H(bQ, { Size = _un(1, 0, 0, bY and (bX.AbsoluteContentSize.Y + b0 + 6) or (b0 + 2)) }, 0.15)
			end)
			bX:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if bY then
					local b0 = bZ()
					H(bQ, { Size = _un(1, 0, 0, bX.AbsoluteContentSize.Y + b0 + 6) }, 0.1)
				end
			end)
			return bW
		end
		function UI._SetupKeybindButton(bO)
			local bP = (type(bO.DefaultBind) == "string" and bO.DefaultBind ~= "") and bO.DefaultBind or "None"
			local bQ = _iw("TextButton", bO.Parent)
			bQ.Size = _un(0, 42, 1, 0)
			bQ.Position = _un(1, -45, 0, 0)
			bQ.BackgroundTransparency = 1
			bQ.Font = Enum.Font.GothamMedium
			bQ.RichText = _T
			bQ.TextColor3 = Q.KeybindText
			bQ.TextSize = 9
			bQ.TextXAlignment = Enum.TextXAlignment.Right
			local bR = Enum.KeyCode.Unknown
			if bP ~= "None" then
				_pc(function()
					bR = Enum.KeyCode[bP]
				end)
			end
			local bT = _F
			local bU = nil
			local bV = 0
			local bW = _F
			local function bX(bY)
				if bY == bT then
					return
				end
				bT = bY
				if bY then
					e._ListeningBindCount = (e._ListeningBindCount or 0) + 1
				else
					e._ListeningBindCount = _mx(0, (e._ListeningBindCount or 1) - 1)
				end
			end
			local bY = {
				Name = bO.BindName,
				DisplayName = bO.DisplayName,
				SettingKey = bO.SettingKey,
				Key = bR,
				MobPinned = _F,
				Toggle = bO.Toggle,
				GetActive = bO.GetActive,
			}
			local function bZ()
				if not bQ or not bQ.Parent then
					return
				end
				if bT then
					bQ.Text = F("[...]")
					bQ.TextColor3 = Q.Accent
				elseif bY.MobPinned then
					if bP == "None" then
						bQ.Text = F("[Mob]")
					else
						bQ.Text = F("[" .. bP .. "|M]")
					end
					bQ.TextColor3 = Q.Accent
				else
					bQ.Text = F("[" .. bP .. "]")
					bQ.TextColor3 = Q.KeybindText
				end
			end
			bY.RefreshBindVisual = bZ
			_tin(e.RegisteredKeybinds, bY)
			bZ()
			an(bO.SettingKey .. "_Bind", bP, function(v)
				bP = (type(v) == "string" and v ~= "") and v or "None"
				local pk = Enum.KeyCode.Unknown
				if bP ~= "None" then
					_pc(function()
						pk = Enum.KeyCode[bP]
					end)
				end
				bY.Key = pk
				bZ()
				if bO.OnBindSet then
					_pc(bO.OnBindSet, pk)
				end
				if e.RebuildMobileKeybinds then
					_pc(e.RebuildMobileKeybinds)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end)
			an(bO.SettingKey .. "_MobBind", _F, function(v)
				bY.MobPinned = (v == _T)
				bZ()
				if e.RebuildMobileKeybinds then
					_pc(e.RebuildMobileKeybinds)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end)
			local function b0()
				if bU then
					bU:Disconnect()
					bU = nil
				end
				bX(_F)
				bY.Key = Enum.KeyCode.Unknown
				bY.MobPinned = _F
				bP = "None"
				bZ()
				aq(bO.SettingKey .. "_Bind", "None")
				aq(bO.SettingKey .. "_MobBind", _F)
				if bO.AltBindKey then
					aq(bO.AltBindKey, "None")
				end
				if bO.OnBindSet then
					_pc(bO.OnBindSet, nil)
				end
				if e.RebuildMobileKeybinds then
					_pc(e.RebuildMobileKeybinds)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end
			bQ.InputBegan:Connect(function(b1)
				if b1.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				bV = bV + 1
				local b2 = bV
				local b3 = _T
				b1.Changed:Connect(function()
					if b1.UserInputState == Enum.UserInputState.End then
						b3 = _F
					end
				end)
				_tkd(0.55, function()
					if b3 and bV == b2 and (bY.MobPinned or bP ~= "None" or bT) then
						bW = _T
						b0()
						ae("Keybind", _ts(bO.DisplayName or bO.BindName) .. " bind cleared.", "info", 1.5)
					end
				end)
			end)
			bQ.MouseButton2Click:Connect(b0)
			bQ.MouseButton1Click:Connect(function()
				if bW then
					bW = _F
					return
				end
				if e.Settings["Mobile Keybinds_TapToPin"] == _T then
					if bU then
						bU:Disconnect()
						bU = nil
					end
					bX(_F)
					bY.MobPinned = not bY.MobPinned
					aq(bO.SettingKey .. "_MobBind", bY.MobPinned)
					if bY.MobPinned and e.Settings["Mobile Keybinds_Enabled"] ~= _T then
						aq("Mobile Keybinds_Enabled", _T)
						if e.Setters["Mobile Keybinds_Enabled"] then
							_pc(e.Setters["Mobile Keybinds_Enabled"], _T)
						end
					end
					bZ()
					if e.RebuildMobileKeybinds then
						_pc(e.RebuildMobileKeybinds)
					end
					if e.RefreshFeatureOverlays then
						_pc(e.RefreshFeatureOverlays)
					end
					return
				end
				if bT then
					b0()
					return
				end
				bX(_T)
				bZ()
				if bU then
					bU:Disconnect()
				end
				bU = z.InputBegan:Connect(function(b1)
					local b2 = b1.UserInputType == Enum.UserInputType.Keyboard
					local b3 = b1.UserInputType.Name:find("Gamepad")
					if b2 or b3 then
						if bU then
							bU:Disconnect()
							bU = nil
						end
						bX(_F)
						if
							b1.KeyCode == Enum.KeyCode.Backspace
							or b1.KeyCode == Enum.KeyCode.Delete
							or b1.KeyCode == Enum.KeyCode.Escape
							or b1.KeyCode == Enum.KeyCode.ButtonSelect
							or b1.KeyCode == Enum.KeyCode.ButtonB
						then
							b0()
						elseif b1.KeyCode and b1.KeyCode ~= Enum.KeyCode.Unknown then
							bY.Key = b1.KeyCode
							bP = b1.KeyCode.Name
							bZ()
							aq(bO.SettingKey .. "_Bind", bP)
							if bO.AltBindKey then
								aq(bO.AltBindKey, bP)
							end
							if bO.OnBindSet then
								_pc(bO.OnBindSet, b1.KeyCode)
							end
							if e.RebuildMobileKeybinds then
								_pc(e.RebuildMobileKeybinds)
							end
							if e.RefreshFeatureOverlays then
								_pc(e.RefreshFeatureOverlays)
							end
						else
							b0()
						end
					end
				end)
			end)
			return bQ, bY
		end
		function UI.createFunctionModule(bO, bP, bQ, bR, bT, bU, bV, bW)
			local bX = _iw("Frame", bO)
			bX.Name = "Mod_" .. bP
			bX.Size = _un(1, 0, 0, 22)
			bX.BackgroundColor3 = Q.ModuleBg
			bX.BackgroundTransparency = 1
			bX.BorderSizePixel = 0
			bX.ClipsDescendants = _T
			Y(bX, "BackgroundColor3", "ModuleBg")
			local mC = _iw("UICorner", bX)
			mC.CornerRadius = UDim.new(0, 5)
			local bY = _iw("UIStroke", bX)
			bY.Color = Q.Border
			bY.Thickness = 1
			bY.Transparency = 1
			Y(bY, "Color", "Border")
			local bZ = _iw("Frame", bX)
			bZ.Size = _un(1, 0, 0, 20)
			bZ.BackgroundTransparency = 1
			local b0 = nil
			local b1 = nil
			if not bW then
				b0 = _iw("TextLabel", bZ)
				b0.Size = _un(0, 12, 1, 0)
				b0.Position = _un(0, 3, 0, 0)
				b0.BackgroundTransparency = 1
				b0.Font = Enum.Font.GothamMedium
				b0.Text = "▶"
				b0.TextColor3 = Q.TextMuted
				b0.TextSize = 7
				b1 = _iw("TextButton", bZ)
				b1.Size = _un(0, 20, 0, 20)
				b1.Position = _un(0, 0, 0, 0)
				b1.BackgroundTransparency = 1
				b1.Text = ""
			end
			local b2 = (bV == _T)
			local b3 = (bU == _T) and not bW
			local b4 = am(bP) or am(bP .. "_Enabled")
			local function b5()
				if e.IsPremium == _T then
					return F(bP)
				elseif b4 then
					return F(bP .. ' <font color="#8E8E9E">+</font>')
				else
					return F(bP)
				end
			end
			local b6 = _iw("TextButton", bZ)
			b6.Size = bW and _un(1, -55, 1, 0) or _un(1, -69, 1, 0)
			b6.Position = bW and _un(0, 6, 0, 0) or _un(0, 20, 0, 0)
			b6.BackgroundTransparency = 1
			b6.Font = Enum.Font.GothamMedium
			b6.RichText = _T
			b6.Text = b5()
			e._PremiumBadgeButtons = e._PremiumBadgeButtons or {}
			_tin(e._PremiumBadgeButtons, { Btn = b6, GetText = b5 })
			b6.TextColor3 = b2 and Q.Accent or Q.TextMuted
			b6.TextSize = 10
			b6.TextXAlignment = Enum.TextXAlignment.Left
			local b7, b8
			local b9 = function(b_)
				local ca = b_ ~= nil and b_ or not b2
				if ca == _T and (not e.IsFeatureAllowed(bP .. "_Enabled") or not e.IsFeatureAllowed(bP)) then
					ae("Premium Required", bP .. " is exclusive to Premium tier users.", "warning")
					b2 = _F
					H(b6, { TextColor3 = Q.TextMuted }, 0.12)
					aq(bP .. "_Enabled", _F)
					if e.RefreshFeatureOverlays then
						_pc(e.RefreshFeatureOverlays)
					end
					return
				end
				b2 = ca
				H(b6, { TextColor3 = b2 and Q.Accent or Q.TextMuted }, 0.12)
				aq(bP .. "_Enabled", b2)
				if bR then
					bR(b2)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end
			b7, b8 = UI._SetupKeybindButton({
				Parent = bZ,
				BindName = bP,
				SettingKey = bP,
				DefaultBind = bQ,
				OnBindSet = bT,
				Toggle = b9,
				GetActive = function()
					return b2
				end,
			})
			if e.RegisteredModules then
				local b_ = e.TabPages and e.TabPages["Visuals"]
				local ca = (b_ and bO and bO:IsDescendantOf(b_)) == _T
				_tin(e.RegisteredModules, {
					Name = bP,
					SettingKey = bP .. "_Enabled",
					BindData = b8,
					GetActive = function()
						return b2
					end,
					IsVisual = ca,
				})
			end
			an(bP .. "_Enabled", b2, function(v)
				if v == _T and (not e.IsFeatureAllowed(bP .. "_Enabled") or not e.IsFeatureAllowed(bP)) then
					v = _F
				end
				b2 = v
				b6.TextColor3 = b2 and Q.Accent or Q.TextMuted
				if bR then
					_pc(bR, b2)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end)
			local b_ = _iw("Frame", bX)
			b_.Size = _un(1, -12, 0, 0)
			b_.Position = _un(0, 6, 0, 22)
			b_.BackgroundTransparency = 1
			b_.Visible = b3
			local ca = _iw("UIListLayout", b_)
			ca.Padding = UDim.new(0, 4)
			if b3 then
				b0.Rotation = 90
				bY.Transparency = 0
				bX.BackgroundTransparency = 0
				bX.Size = _un(1, 0, 0, 50)
			end
			local function cb()
				return _mf(20 * (T.Toggle or 1) + 0.5)
			end
			Z(function()
				if b0 then
					b0.TextColor3 = Q.TextMuted
				end
				b6.TextColor3 = b2 and Q.Accent or Q.TextMuted
				if b8 and b8.RefreshBindVisual then
					b8.RefreshBindVisual()
				end
			end)
			aa("toggle", function(ts)
				local ce = _mf(20 * ts + 0.5)
				local cg = _mf(20 * ts + 0.5)
				local cj = _mf(42 * (0.8 + 0.2 * ts) + 0.5)
				local cl = bW and 6 or _mx(20, cg)
				bZ.Size = _un(1, 0, 0, ce)
				if b0 and b1 then
					b0.TextSize = _mc(_mf(7 * ts + 0.5), 7, 11)
					b1.Size = _un(0, cg, 0, ce)
				end
				b7.Size = _un(0, cj, 1, 0)
				b7.Position = _un(1, -(cj + 3), 0, 0)
				b7.TextSize = _mc(_mf(9 * (0.75 + 0.25 * ts) + 0.5), 8, 13)
				b6.Position = _un(0, cl, 0, 0)
				b6.Size = _un(1, -(cl + cj + 7), 1, 0)
				b6.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				b_.Position = _un(0, 6, 0, ce + 2)
				bX.Size = _un(1, 0, 0, b3 and (ca.AbsoluteContentSize.Y + ce + 8) or (ce + 2))
			end)
			local function ce()
				if bW then
					return
				end
				b3 = not b3
				b_.Visible = b3
				local cg = cb()
				H(b0, { Rotation = b3 and 90 or 0 }, 0.15)
				H(bY, { Transparency = b3 and 0 or 1 }, 0.15)
				H(
					bX,
					{
						BackgroundTransparency = b3 and 0 or 1,
						Size = _un(1, 0, 0, b3 and (ca.AbsoluteContentSize.Y + cg + 8) or (cg + 2)),
					},
					0.15
				)
			end
			b6.MouseButton1Click:Connect(function()
				b8.Toggle()
			end)
			if not bW then
				b6.MouseButton2Click:Connect(ce)
				if b1 then
					b1.MouseButton1Click:Connect(ce)
				end
			end
			ca:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if b3 then
					local cg = cb()
					H(bX, { Size = _un(1, 0, 0, ca.AbsoluteContentSize.Y + cg + 8) }, 0.1)
				end
			end)
			return b_, bX
		end
		function UI.addTextToggle(bO, bP, bQ, bR, bT, bU)
			local bV = _iw("Frame", bO)
			bV.Size = _un(1, 0, 0, 20)
			bV.BackgroundTransparency = 1
			local bW = (bU ~= nil)
			local bX = _iw("TextButton", bV)
			bX.Size = _un(1, bW and -68 or -20, 1, 0)
			bX.Position = _un(0, 20, 0, 0)
			bX.BackgroundTransparency = 1
			bX.Font = Enum.Font.GothamMedium
			bX.RichText = _T
			bX.TextXAlignment = Enum.TextXAlignment.Left
			bX.TextSize = 10
			bX.Text = F(bP)
			local bY = (bQ == _T)
			bX.TextColor3 = bY and Q.Accent or Q.TextMuted
			local bZ = nil
			local b0 = (bO and bO.Parent and bO.Parent.Name:match("^Mod_(.+)"))
			local b1 = bT or (b0 and (b0 .. "_" .. bP)) or bP
			local b2 = am(b1) or am(bP)
			local function b3()
				if e.IsPremium == _T then
					return F(bP)
				elseif b2 then
					return F(bP .. ' <font color="#8E8E9E">+</font>')
				else
					return F(bP)
				end
			end
			bX.Text = b3()
			e._PremiumBadgeButtons = e._PremiumBadgeButtons or {}
			_tin(e._PremiumBadgeButtons, { Btn = bX, GetText = b3 })
			an(b1, bY, function(v)
				if v == _T and (not e.IsFeatureAllowed(b1) or not e.IsFeatureAllowed(bP)) then
					v = _F
				end
				bY = v
				bX.TextColor3 = bY and Q.Accent or Q.TextMuted
				if bR then
					_pc(bR, bY)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end)
			if e.Settings[bP] == nil then
				e.Settings[bP] = bY
			end
			local function b4(b5)
				local b6 = b5 ~= nil and b5 or not bY
				if b6 == _T and (not e.IsFeatureAllowed(b1) or not e.IsFeatureAllowed(bP)) then
					ae("Premium Required", bP .. " is exclusive to Premium tier users.", "warning")
					bY = _F
					H(bX, { TextColor3 = Q.TextMuted }, 0.12)
					aq(b1, _F)
					aq(bP, _F)
					if e.RefreshFeatureOverlays then
						_pc(e.RefreshFeatureOverlays)
					end
					return
				end
				bY = b6
				H(bX, { TextColor3 = bY and Q.Accent or Q.TextMuted }, 0.12)
				aq(b1, bY)
				aq(bP, bY)
				if bY and b0 and b0 ~= "GUI Changer" and e.Settings[b0 .. "_Enabled"] == _F then
					aq(b0 .. "_Enabled", _T)
					if e.Setters[b0 .. "_Enabled"] then
						_pc(e.Setters[b0 .. "_Enabled"], _T)
					end
				end
				if bR then
					bR(bY)
				end
				if e.RefreshFeatureOverlays then
					_pc(e.RefreshFeatureOverlays)
				end
			end
			bX.MouseButton1Click:Connect(function()
				b4()
			end)
			local b5 = nil
			if bW then
				bZ, b5 = UI._SetupKeybindButton({
					Parent = bV,
					BindName = b1,
					DisplayName = bP,
					SettingKey = b1,
					AltBindKey = bP .. "_Bind",
					DefaultBind = bU,
					Toggle = b4,
					GetActive = function()
						return bY
					end,
				})
			end
			Z(function()
				bX.TextColor3 = bY and Q.Accent or Q.TextMuted
				if b5 and b5.RefreshBindVisual then
					b5.RefreshBindVisual()
				end
			end)
			aa("toggle", function(ts)
				bV.Size = _un(1, 0, 0, _mf(20 * ts + 0.5))
				bX.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				if bZ then
					local b6 = _mf(42 * (0.8 + 0.2 * ts) + 0.5)
					bZ.Size = _un(0, b6, 1, 0)
					bZ.Position = _un(1, -(b6 + 3), 0, 0)
					bZ.TextSize = _mc(_mf(9 * (0.75 + 0.25 * ts) + 0.5), 8, 13)
					bX.Size = _un(1, -(24 + b6), 1, 0)
				end
			end)
			return bV
		end
		function UI.addInlineChoices(bO, bP, bQ, bR, bT)
			local bU = _iw("Frame", bO)
			bU.Size = _un(1, 0, 0, 16)
			bU.BackgroundTransparency = 1
			local l = _iw("UIListLayout", bU)
			l.FillDirection = Enum.FillDirection.Horizontal
			l.Padding = UDim.new(0, 8)
			local bV = bQ or 1
			local bW = {}
			local bX = bT or ("Choice_" .. _tcc(bP, "_"))
			an(bX, bV, function(v)
				bV = _mc(v, 1, #bP)
				for bY, bZ in _ip(bW) do
					bZ.TextColor3 = (bY == bV) and Q.Accent or Q.TextMuted
				end
				if bR then
					bR(bP[bV], bV)
				end
			end)
			for i, bY in _ip(bP) do
				local b = _iw("TextButton", bU)
				b.Size = _un(0, 0, 1, 0)
				b.AutomaticSize = Enum.AutomaticSize.X
				b.BackgroundTransparency = 1
				b.Font = Enum.Font.GothamMedium
				b.RichText = _T
				b.Text = F(bY)
				b.TextSize = 10
				b.TextColor3 = (i == bV) and Q.Accent or Q.TextMuted
				_tin(bW, b)
				b.MouseButton1Click:Connect(function()
					bV = i
					for bZ, b0 in _ip(bW) do
						H(b0, { TextColor3 = (bZ == bV) and Q.Accent or Q.TextMuted }, 0.12)
					end
					aq(bX, i)
					if bR then
						bR(bY, i)
					end
				end)
			end
			Z(function()
				for bY, bZ in _ip(bW) do
					bZ.TextColor3 = (bY == bV) and Q.Accent or Q.TextMuted
				end
			end)
			aa("toggle", function(ts)
				bU.Size = _un(1, 0, 0, _mf(18 * ts + 0.5))
				local sz = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				for _, bY in _ip(bW) do
					bY.TextSize = sz
				end
			end)
			return bU
		end
		function UI.addSlider(bO, bP, bQ, bR, bT, bU, bV, bW, bX)
			bX = bX or {}
			local bY = bX.step or (bU and 0.01 or 1)
			local bZ = bX.snapStep
			local b0 = bX.relToVal
			local b1 = bX.valToRel
			local function b2(b3)
				if bU then
					return _sf("%.2f", b3)
				end
				return _ts(_mf(b3 + 0.5))
			end
			local function b3(b4, b5)
				local b6 = _mc(b4, bQ, bR)
				if b5 and bZ and bZ > 0 then
					b6 = _mc(_mf(b6 / bZ + 0.5) * bZ, bQ, bR)
				end
				if bU then
					b6 = _mf(b6 * 1000 + 0.5) / 1000
				else
					b6 = _mf(b6 + 0.5)
				end
				return _mc(b6, bQ, bR)
			end
			local function b4(b5)
				b5 = _mc(b5, 0, 1)
				if b0 then
					return b0(b5)
				end
				return bQ + (b5 * (bR - bQ))
			end
			local function b5(b6)
				if b1 then
					return _mc(b1(b6), 0, 1)
				end
				local b7 = bR - bQ
				if b7 == 0 then
					return 0
				end
				return _mc((b6 - bQ) / b7, 0, 1)
			end
			local s = _iw("Frame", bO)
			s.Size = _un(1, 0, 0, 24)
			s.Position = _un(0, 0, 0, 0)
			s.BackgroundTransparency = 1
			local b6 = _iw("TextLabel", s)
			b6.Size = _un(0.60, 0, 0, 12)
			b6.BackgroundTransparency = 1
			b6.Font = Enum.Font.GothamMedium
			b6.RichText = _T
			b6.Text = F(bP)
			b6.TextTruncate = Enum.TextTruncate.AtEnd
			b6.TextColor3 = Q.TextDim
			b6.TextSize = 9
			b6.TextXAlignment = Enum.TextXAlignment.Left
			Y(b6, "TextColor3", "TextDim")
			local b7 = _iw("Frame", s)
			b7.Size = _un(0.40, 0, 0, 12)
			b7.Position = _un(0.60, 0, 0, 0)
			b7.BackgroundTransparency = 1
			local b8 = _iw("UIListLayout", b7)
			b8.FillDirection = Enum.FillDirection.Horizontal
			b8.HorizontalAlignment = Enum.HorizontalAlignment.Right
			b8.VerticalAlignment = Enum.VerticalAlignment.Center
			b8.SortOrder = Enum.SortOrder.LayoutOrder
			b8.Padding = UDim.new(0, 2)
			local b9 = _iw("TextButton", b7)
			b9.LayoutOrder = 1
			b9.Size = _un(0, 11, 1, 0)
			b9.BackgroundTransparency = 1
			b9.AutoButtonColor = _F
			b9.Font = Enum.Font.GothamBold
			b9.Text = "-"
			b9.TextColor3 = Q.TextMuted
			b9.TextSize = 10
			Y(b9, "TextColor3", "TextMuted")
			local b_ = _iw("TextButton", b7)
			b_.LayoutOrder = 2
			b_.Size = _un(0, 0, 1, 0)
			b_.AutomaticSize = Enum.AutomaticSize.X
			b_.BackgroundTransparency = 1
			b_.AutoButtonColor = _F
			b_.Font = Enum.Font.GothamMedium
			b_.RichText = _T
			b_.Text = F(b2(bT))
			b_.TextColor3 = Q.TextActive
			b_.TextSize = 9
			b_.TextXAlignment = Enum.TextXAlignment.Right
			Y(b_, "TextColor3", "TextActive")
			local ca = _iw("TextBox", b7)
			ca.LayoutOrder = 3
			ca.Visible = _F
			ca.Size = _un(0, 34, 1, 0)
			ca.BackgroundColor3 = Q.ButtonBg
			ca.BorderSizePixel = 0
			ca.ClearTextOnFocus = _F
			ca.Font = Enum.Font.GothamMedium
			ca.Text = b2(bT)
			ca.TextColor3 = Q.TextActive
			ca.TextSize = 9
			ca.TextXAlignment = Enum.TextXAlignment.Right
			local cb = _iw("UICorner", ca)
			cb.CornerRadius = UDim.new(0, 2)
			Y(ca, "BackgroundColor3", "ButtonBg")
			Y(ca, "TextColor3", "TextActive")
			local ce = _iw("TextButton", b7)
			ce.LayoutOrder = 4
			ce.Size = _un(0, 11, 1, 0)
			ce.BackgroundTransparency = 1
			ce.AutoButtonColor = _F
			ce.Font = Enum.Font.GothamBold
			ce.Text = "+"
			ce.TextColor3 = Q.TextMuted
			ce.TextSize = 10
			Y(ce, "TextColor3", "TextMuted")
			local cg = _iw("Frame", s)
			cg.Size = _un(1, 0, 0, 2)
			cg.Position = _un(0, 0, 0, 16)
			cg.BackgroundColor3 = Q.TrackBg
			cg.BorderSizePixel = 0
			Y(cg, "BackgroundColor3", "TrackBg")
			local cj = b5(bT)
			local cl = _iw("Frame", cg)
			cl.Size = _un(cj, 0, 1, 0)
			cl.BackgroundColor3 = Q.TrackFill
			cl.BorderSizePixel = 0
			Y(cl, "BackgroundColor3", "TrackFill")
			local co = _iw("Frame", cg)
			co.Size = _un(0, 5, 0, 5)
			co.AnchorPoint = _v2(0.5, 0.5)
			co.Position = _un(cj, 0, 0.5, 0)
			co.BackgroundColor3 = Q.ThumbWhite
			co.BorderSizePixel = 0
			local cp = _iw("UICorner", co)
			cp.CornerRadius = UDim.new(1, 0)
			Y(co, "BackgroundColor3", "ThumbWhite")
			local cq = _iw("TextButton", cg)
			cq.Name = "DragHitZone"
			cq.AnchorPoint = _v2(0.5, 0.5)
			cq.Position = _un(0.5, 0, 0.5, 0)
			cq.Size = _un(1, 0, 0, 14)
			cq.BackgroundTransparency = 1
			cq.Text = ""
			cq.AutoButtonColor = _F
			cq.ZIndex = cg.ZIndex + 1
			local cr = (bO and bO.Parent and bO.Parent.Name:match("^Mod_(.+)"))
			local cs = bW or (cr and (cr .. "_" .. bP)) or bP
			local cu = b3(bT, _F)
			local cw = b5(cu)
			local cA = _F
			local cB = nil
			local cC = nil
			local cD = nil
			local function cE(cF, cG, cH)
				cu = cF
				cw = _mc(cG or b5(cF), 0, 1)
				if cH then
					H(cl, { Size = _un(cw, 0, 1, 0) }, 0.07)
					H(co, { Position = _un(cw, 0, 0.5, 0) }, 0.07)
				else
					cl.Size = _un(cw, 0, 1, 0)
					co.Position = _un(cw, 0, 0.5, 0)
				end
				b_.Text = F(b2(cu))
				aq(cs, cu)
				aq(bP, cu)
				if bV then
					bV(cu)
				end
			end
			local function cF(cG, cH)
				local tX = cB or cg.AbsolutePosition.X
				local tW = cC or _mx(1, cg.AbsoluteSize.X)
				local cI = z:IsKeyDown(Enum.KeyCode.LeftShift) or z:IsKeyDown(Enum.KeyCode.RightShift)
				local cJ
				if (not cH) and cI and cD ~= nil then
					cJ = _mc(cw + (((cG.Position.X - cD) / tW) * 0.2), 0, 1)
				else
					cJ = _mc((cG.Position.X - tX) / tW, 0, 1)
				end
				cD = cG.Position.X
				local cK = b3(b4(cJ), _T)
				local cL = bZ and b5(cK) or cJ
				cE(cK, cL, _T)
			end
			an(cs, bT, function(v)
				local cG = _tn(v)
				if cG == nil then
					cG = bT
				end
				cu = b3(cG, _F)
				cw = b5(cu)
				cl.Size = _un(cw, 0, 1, 0)
				co.Position = _un(cw, 0, 0.5, 0)
				b_.Text = F(b2(cu))
				if bP ~= cs then
					e.Settings[bP] = cu
				end
				if bV then
					bV(cu)
				end
			end)
			if bP ~= cs and e.Settings[bP] == nil then
				e.Settings[bP] = cu
			end
			local function cG(cH)
				local cI = cu + cH
				local cJ = _mf(cI / bY + 0.5) * bY
				local cK = b3(cJ, _F)
				cE(cK, b5(cK), _T)
			end
			b9.MouseEnter:Connect(function()
				b9.TextColor3 = Q.TextActive
			end)
			b9.MouseLeave:Connect(function()
				b9.TextColor3 = Q.TextMuted
			end)
			ce.MouseEnter:Connect(function()
				ce.TextColor3 = Q.TextActive
			end)
			ce.MouseLeave:Connect(function()
				ce.TextColor3 = Q.TextMuted
			end)
			b9.MouseButton1Click:Connect(function()
				cG(-bY)
			end)
			ce.MouseButton1Click:Connect(function()
				cG(bY)
			end)
			b_.MouseButton1Click:Connect(function()
				ca.Text = b2(cu)
				b_.Visible = _F
				ca.Visible = _T
				ca:CaptureFocus()
			end)
			ca.FocusLost:Connect(function(cH)
				local cI = ca.Text
				ca.Visible = _F
				b_.Visible = _T
				local cJ = _tn(cI)
				if cJ ~= nil then
					local cK = b3(cJ, _F)
					cE(cK, b5(cK), _T)
				end
			end)
			cq.InputBegan:Connect(function(cH)
				if
					cH.UserInputType == Enum.UserInputType.MouseButton1
					or cH.UserInputType == Enum.UserInputType.Touch
				then
					cA = _T
					cB = cg.AbsolutePosition.X
					cC = _mx(1, cg.AbsoluteSize.X)
					cD = cH.Position.X
					cF(cH, _T)
				end
			end)
			z.InputEnded:Connect(function(cH)
				if
					cH.UserInputType == Enum.UserInputType.MouseButton1
					or cH.UserInputType == Enum.UserInputType.Touch
				then
					cA = _F
					cB = nil
					cC = nil
					cD = nil
				end
			end)
			z.InputChanged:Connect(function(cH)
				if
					cA
					and (
						cH.UserInputType == Enum.UserInputType.MouseMovement
						or cH.UserInputType == Enum.UserInputType.Touch
					)
				then
					cF(cH, _F)
				end
			end)
			aa("toggle", function(ts)
				local cH = _mf(24 * (0.8 + 0.2 * ts) + 0.5)
				local cI = _mf(12 * (0.85 + 0.15 * ts) + 0.5)
				local cJ = _mc(_mf(9 * (0.8 + 0.2 * ts) + 0.5), 9, 13)
				local cK = _mc(_mf(11 * (0.85 + 0.15 * ts) + 0.5), 10, 18)
				s.Size = _un(1, 0, 0, cH)
				b6.Size = _un(0.60, 0, 0, cI)
				b7.Size = _un(0.40, 0, 0, cI)
				b7.Position = _un(0.60, 0, 0, 0)
				b6.TextSize = cJ
				b_.TextSize = cJ
				ca.TextSize = cJ
				ca.Size = _un(0, _mc(_mf(34 * (0.85 + 0.15 * ts) + 0.5), 30, 52), 1, 0)
				b9.Size = _un(0, cK, 1, 0)
				ce.Size = _un(0, cK, 1, 0)
				b9.TextSize = _mc(cJ + 1, 10, 14)
				ce.TextSize = _mc(cJ + 1, 10, 14)
				cg.Position = _un(0, 0, 0, _mf(cH * 0.67 + 0.5))
				cq.Size = _un(1, 0, 0, _mf(14 * ts + 0.5))
			end)
			return s
		end
		function UI.addColorOption(bO, bP, bQ, bR, bT)
			local bU = _iw("Frame", bO)
			bU.Size = _un(1, 0, 0, 16)
			bU.BackgroundTransparency = 1
			local bV = _iw("TextLabel", bU)
			bV.Size = _un(1, -20, 1, 0)
			bV.Position = _un(0, 0, 0, 0)
			bV.BackgroundTransparency = 1
			bV.Font = Enum.Font.GothamMedium
			bV.RichText = _T
			bV.Text = F(bP)
			bV.TextColor3 = Q.TextDim
			bV.TextSize = 10
			bV.TextXAlignment = Enum.TextXAlignment.Left
			Y(bV, "TextColor3", "TextDim")
			local bW = bQ or _cr(255, 255, 255)
			local bX = _iw("TextButton", bU)
			bX.Size = _un(0, 10, 0, 10)
			bX.Position = _un(1, -12, 0.5, -5)
			bX.BackgroundColor3 = bW
			bX.BorderSizePixel = 0
			bX.Text = ""
			local bY = _iw("UICorner", bX)
			bY.CornerRadius = UDim.new(0, 2)
			local bZ = _iw("UIStroke", bX)
			bZ.Color = Q.Border
			bZ.Thickness = 1
			Y(bZ, "Color", "Border")
			local b0 = (bO and bO.Parent and bO.Parent.Name:match("^Mod_(.+)"))
			local b1 = bT or (b0 and (b0 .. "_" .. bP .. "_Color")) or (bP .. "_Color")
			an(b1, { bW.R, bW.G, bW.B }, function(v)
				if type(v) == "table" and #v >= 3 then
					bW = _cn(v[1], v[2], v[3])
					bX.BackgroundColor3 = bW
					if bR then
						_pc(bR, bW, _F)
					end
				end
			end)
			bX.MouseButton1Click:Connect(function()
				bN(bX, bX.BackgroundColor3, function(b2)
					bW = b2
					bX.BackgroundColor3 = b2
					aq(b1, { b2.R, b2.G, b2.B })
					if bR then
						bR(b2, _T)
					end
				end)
			end)
			aa("toggle", function(ts)
				local b2 = _mf(18 * ts + 0.5)
				local sw = _mc(_mf(11 * ts + 0.5), 10, 22)
				bU.Size = _un(1, 0, 0, b2)
				bV.Size = _un(1, -(sw + 10), 1, 0)
				bV.TextSize = _mc(_mf(10 * (0.75 + 0.25 * ts) + 0.5), 9, 15)
				bX.Size = _un(0, sw, 0, sw)
				bX.Position = _un(1, -(sw + 2), 0.5, -_mf(sw * 0.5))
			end)
			return bU
		end
		function UI.addButton(bO, bP, bQ)
			local bR = _iw("TextButton", bO)
			bR.Size = _un(1, 0, 0, 22)
			bR.BackgroundColor3 = Q.ButtonBg
			bR.BorderSizePixel = 0
			bR.AutoButtonColor = _F
			bR.Font = Enum.Font.GothamMedium
			bR.RichText = _F
			bR.Text = _ts(bP)
			bR.TextColor3 = Q.ButtonText
			bR.TextSize = 10
			local bC = _iw("UICorner", bR)
			bC.CornerRadius = UDim.new(0, 2)
			local bS = _iw("UIStroke", bR)
			bS.Color = Q.Border
			bS.Thickness = 1
			local bT = _F
			bR.MouseEnter:Connect(function()
				bT = _T
				H(bR, { BackgroundColor3 = Q.HoverBg, TextColor3 = Q.TextActive }, 0.1)
				H(bS, { Color = Q.BorderActive }, 0.1)
			end)
			bR.MouseLeave:Connect(function()
				bT = _F
				H(bR, { BackgroundColor3 = Q.ButtonBg, TextColor3 = Q.ButtonText }, 0.1)
				H(bS, { Color = Q.Border }, 0.1)
			end)
			bR.MouseButton1Click:Connect(function()
				H(bR, { BackgroundColor3 = Q.BorderActive, TextColor3 = Q.TextActive }, 0.08)
				H(bS, { Color = Q.BorderActive }, 0.08)
				_tkd(0.1, function()
					if not bR or not bR.Parent then
						return
					end
					local bU = bT and Q.HoverBg or Q.ButtonBg
					local bV = bT and Q.TextActive or Q.ButtonText
					local bW = bT and Q.BorderActive or Q.Border
					H(bR, { BackgroundColor3 = bU, TextColor3 = bV }, 0.14)
					H(bS, { Color = bW }, 0.14)
				end)
				if bQ then
					bQ()
				end
			end)
			Z(function()
				bR.BackgroundColor3 = bT and Q.HoverBg or Q.ButtonBg
				bR.TextColor3 = bT and Q.TextActive or Q.ButtonText
				bS.Color = bT and Q.BorderActive or Q.Border
			end)
			aa("button", function(bs)
				bR.Size = _un(1, 0, 0, _mf(22 * bs + 0.5))
				bR.TextSize = _mc(_mf(10 * (0.78 + 0.22 * bs) + 0.5), 9, 15)
			end)
			return bR
		end
		function UI.addDropdown(bO, bP, bQ, bR, bT, bU)
			local bV = _iw("Frame", bO)
			bV.Name = "Dropdown_" .. bP
			bV.Size = _un(1, -16, 0, 22)
			bV.Position = _un(0, 16, 0, 0)
			bV.BackgroundColor3 = Q.InputBg
			bV.BorderSizePixel = 0
			bV.ClipsDescendants = _T
			local fC = _iw("UICorner", bV)
			fC.CornerRadius = UDim.new(0, 3)
			local fS = _iw("UIStroke", bV)
			fS.Color = Q.Border
			fS.Thickness = 1
			Y(bV, "BackgroundColor3", "InputBg")
			Y(fS, "Color", "Border")
			local bW = _iw("TextButton", bV)
			bW.Size = _un(1, 0, 0, 22)
			bW.BackgroundTransparency = 1
			bW.Text = ""
			local bX = _iw("TextLabel", bW)
			bX.Size = _un(0.35, 0, 1, 0)
			bX.Position = _un(0, 6, 0, 0)
			bX.BackgroundTransparency = 1
			bX.Font = Enum.Font.GothamMedium
			bX.RichText = _T
			bX.Text = F(bP)
			bX.TextColor3 = Q.TextMuted
			bX.TextSize = 9
			bX.TextXAlignment = Enum.TextXAlignment.Left
			Y(bX, "TextColor3", "TextMuted")
			local bY = _iw("TextLabel", bW)
			bY.Size = _un(0.60, -20, 1, 0)
			bY.Position = _un(0.37, 0, 0, 0)
			bY.BackgroundTransparency = 1
			bY.Font = Enum.Font.GothamMedium
			bY.RichText = _T
			bY.Text = F(_ts(bR or "All"))
			bY.TextColor3 = Q.TextActive
			bY.TextSize = 9
			bY.TextXAlignment = Enum.TextXAlignment.Right
			Y(bY, "TextColor3", "TextActive")
			local bZ = _iw("ImageLabel", bW)
			bZ.Size = _un(0, 8, 0, 8)
			bZ.Position = _un(1, -14, 0.5, -4)
			bZ.BackgroundTransparency = 1
			bZ.Image = "rbxassetid://7733717755"
			bZ.ImageColor3 = Q.TextMuted
			bZ.ScaleType = Enum.ScaleType.Fit
			local b0 = _iw("ScrollingFrame", bV)
			b0.Size = _un(1, -4, 0, 100)
			b0.Position = _un(0, 2, 0, 24)
			b0.BackgroundTransparency = 1
			b0.BorderSizePixel = 0
			b0.ScrollBarThickness = 2
			b0.ScrollBarImageColor3 = Q.BorderActive
			b0.CanvasSize = _un(0, 0, 0, 0)
			Y(b0, "ScrollBarImageColor3", "BorderActive")
			local b1 = _iw("UIListLayout", b0)
			b1.Padding = UDim.new(0, 2)
			b1.SortOrder = Enum.SortOrder.LayoutOrder
			local b2 = _F
			local b3 = _ts(bR or "All")
			local b4 = (bO and bO.Parent and bO.Parent.Name:match("^Mod_(.+)"))
			local b5 = bU or (b4 and (b4 .. "_" .. bP)) or bP
			local function b6()
				local bs = T.Button or 1
				local b7 = _mf(22 * bs + 0.5)
				local b8 = _mf(18 * bs + 0.5)
				local b9 = _mc(_mf(9 * (0.8 + 0.2 * bs) + 0.5), 9, 14)
				return bs, b7, b8, b9
			end
			local function b7()
				for _, b8 in _ip(b0:GetChildren()) do
					if b8:IsA("TextButton") then
						b8:Destroy()
					end
				end
				local _, b8, b9, b_ = b6()
				local ca = (type(bQ) == "function") and bQ() or (type(bQ) == "table" and bQ or {})
				for _, cb in _ip(ca) do
					local ce = _ts(cb)
					local cg = _iw("TextButton", b0)
					cg.Size = _un(1, -4, 0, b9)
					cg.BackgroundColor3 = (ce == b3) and Q.BorderActive or Q.ModuleBg
					cg.BackgroundTransparency = (ce == b3) and 0.5 or 0.8
					cg.BorderSizePixel = 0
					cg.Font = Enum.Font.GothamMedium
					cg.RichText = _T
					cg.Text = "  " .. ce
					cg.TextColor3 = (ce == b3) and Q.TextActive or Q.TextMuted
					cg.TextSize = b_
					cg.TextXAlignment = Enum.TextXAlignment.Left
					local cj = _iw("UICorner", cg)
					cj.CornerRadius = UDim.new(0, 2)
					cg.MouseEnter:Connect(function()
						if ce ~= b3 then
							H(cg, { BackgroundTransparency = 0.4, TextColor3 = Q.TextActive }, 0.1)
						end
					end)
					cg.MouseLeave:Connect(function()
						if ce ~= b3 then
							H(cg, { BackgroundTransparency = 0.8, TextColor3 = Q.TextMuted }, 0.1)
						end
					end)
					cg.MouseButton1Click:Connect(function()
						b3 = ce
						bY.Text = F(ce)
						b2 = _F
						local _, cl = b6()
						H(bZ, { Rotation = 0, ImageColor3 = Q.TextMuted }, 0.12)
						H(bV, { Size = _un(1, -16, 0, cl) }, 0.15)
						aq(b5, ce)
						if bT then
							bT(ce, _T)
						end
					end)
				end
				b0.CanvasSize = _un(0, 0, 0, b1.AbsoluteContentSize.Y + 4)
				return b8
			end
			bW.MouseButton1Click:Connect(function()
				b2 = not b2
				local bs, b8 = b6()
				if b2 then
					b7()
					local b9 = _mc(b1.AbsoluteContentSize.Y + 8, 20, _mf(110 * bs + 0.5))
					b0.Size = _un(1, -4, 0, b9)
					H(bZ, { Rotation = 180, ImageColor3 = Q.TextActive }, 0.12)
					H(bV, { Size = _un(1, -16, 0, b8 + 4 + b9) }, 0.15)
				else
					H(bZ, { Rotation = 0, ImageColor3 = Q.TextMuted }, 0.12)
					H(bV, { Size = _un(1, -16, 0, b8) }, 0.15)
				end
			end)
			Z(function()
				bZ.ImageColor3 = b2 and Q.TextActive or Q.TextMuted
				if b2 then
					b7()
				end
			end)
			aa("button", function(bs)
				local _, b8, _, b9 = b6()
				bW.Size = _un(1, 0, 0, b8)
				bX.TextSize = b9
				bY.TextSize = b9
				b0.Position = _un(0, 2, 0, b8 + 2)
				if b2 then
					b7()
					local b_ = _mc(b1.AbsoluteContentSize.Y + 8, 20, _mf(110 * bs + 0.5))
					b0.Size = _un(1, -4, 0, b_)
					bV.Size = _un(1, -16, 0, b8 + 4 + b_)
				else
					bV.Size = _un(1, -16, 0, b8)
				end
			end)
			an(b5, b3, function(v)
				b3 = _ts(v)
				bY.Text = F(b3)
				if bT then
					bT(b3, _F)
				end
			end)
			return bV
		end
		function UI.addInput(bO, bP, bQ, bR, bT)
			local bU = _iw("Frame", bO)
			bU.Size = _un(1, -16, 0, 22)
			bU.Position = _un(0, 16, 0, 0)
			bU.BackgroundColor3 = Q.InputBg
			bU.BorderSizePixel = 0
			local fC = _iw("UICorner", bU)
			fC.CornerRadius = UDim.new(0, 3)
			local fS = _iw("UIStroke", bU)
			fS.Color = Q.Border
			fS.Thickness = 1
			Y(bU, "BackgroundColor3", "InputBg")
			Y(fS, "Color", "Border")
			local bV = _iw("TextBox", bU)
			bV.Size = _un(1, -12, 1, 0)
			bV.Position = _un(0, 6, 0, 0)
			bV.BackgroundTransparency = 1
			bV.Font = Enum.Font.GothamMedium
			bV.RichText = _F
			bV.Text = bQ or ""
			bV.PlaceholderText = bP or "Custom Name..."
			bV.PlaceholderColor3 = Q.TextDim
			bV.TextColor3 = Q.TextActive
			bV.TextSize = 9
			bV.TextXAlignment = Enum.TextXAlignment.Left
			bV.ClearTextOnFocus = _F
			Y(bV, "PlaceholderColor3", "TextDim")
			Y(bV, "TextColor3", "TextActive")
			aa("button", function(bs)
				bU.Size = _un(1, -16, 0, _mf(22 * bs + 0.5))
				bV.TextSize = _mc(_mf(9 * (0.8 + 0.2 * bs) + 0.5), 9, 14)
			end)
			local bW = (bO and bO.Parent and bO.Parent.Name:match("^Mod_(.+)"))
			local bX = bT or (bW and (bW .. "_" .. (bP or "CustomName"))) or bP
			if bX then
				an(bX, bQ or "", function(v)
					bV.Text = _ts(v)
					if bR then
						_pc(bR, bV.Text, _F)
					end
				end)
			end
			bV.FocusLost:Connect(function(bY)
				if bX then
					aq(bX, bV.Text)
				end
				if bR then
					bR(bV.Text, bY)
				end
			end)
			return bU, bV
		end
		function UI.addCustomNameInput(bO, bP, bQ, bR, bT)
			return UI.addInput(bO, bP, bQ, bR, bT)
		end
		local bO = { { Id = "Dashboard" }, { Id = "Visuals" }, { Id = "Combat" }, { Id = "Misc" }, {
			Id = "Lobby Statistics",
		}, {
			Id = "Configs",
		} }
		for bP, bQ in _ip(bO) do
			bJ(bQ.Id, nil, bP)
		end
		bI("Dashboard")
		local bP = CTX.HypnosisV2(e, an)
		UI = bP.UI
		local bQ = e.TabPages["Dashboard"]:FindFirstChild("Scroll")
		if bQ then
			local _colL, _colR = UI.createTwoColumnLayout(bQ)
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
			UI.addLabel(_cardAcc, "Game: Violence District")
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
		local bR = e.TabPages["Visuals"]:FindFirstChild("Scroll")
		if bR then
			local bT, bU = UI.createTwoColumnLayout(bR)
			local bV = UI.createCard(bT, "Player ESP", 1)
			local bW = UI.createFunctionModule(bV, "Master Switch", "None", nil, nil, nil, _T)
			an("Master Switch_Enabled", _T)
			UI.addTextToggle(bW, "Hide Text", _F, nil, "Master Switch_Hide Text")
			local bX = UI.createFunctionModule(bV, "Killer ESP", "None", nil, nil, nil, _T)
			an("Killer ESP_Enabled", _T)
			UI.addTextToggle(bX, "Highlight Silhouette", _T)
			UI.addColorOption(bX, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(bX, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(bX, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(bX, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(bX, "Hide Text", _F)
			UI.addTextToggle(bX, "View Name", _T, nil, "Killer ESP_View Name")
			UI.addTextToggle(bX, "View Distance", _F)
			UI.addTextToggle(bX, "View Killer", _F)
			UI.addCustomNameInput(bX, "Custom Name", "Killer")
			UI.addColorOption(bX, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(bX, "Text Stroke Color", _cr(0, 0, 0))
			local bY = UI.createFunctionModule(bV, "Survivor ESP", "None", nil, nil, nil, _T)
			an("Survivor ESP_Enabled", _T)
			UI.addTextToggle(bY, "Highlight Silhouette", _T)
			UI.addColorOption(bY, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(bY, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(bY, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(bY, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(bY, "Health State Colors", _F, nil, "Survivor ESP_Health State Colors")
			UI.addColorOption(bY, "Healthy Color", _cr(110, 235, 140), nil, "Survivor ESP_Healthy Color_Color")
			UI.addColorOption(bY, "Injured Color", _cr(255, 110, 95), nil, "Survivor ESP_Injured Color_Color")
			UI.addTextToggle(bY, "Hide Text", _F)
			UI.addTextToggle(bY, "View Distance", _F)
			UI.addTextToggle(bY, "Hooks", _F)
			UI.addTextToggle(bY, "View State", _T)
			UI.addTextToggle(bY, "View Item", _F)
			UI.addTextToggle(bY, "View Survivor Elo", _F)
			UI.addTextToggle(bY, "View Killer Elo", _F)
			UI.addCustomNameInput(bY, "Custom Name", "Survivor")
			UI.addColorOption(bY, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(bY, "Text Stroke Color", _cr(0, 0, 0))
			local bZ = UI.createFunctionModule(bV, "Me ESP", "None")
			an("Me ESP_Enabled", _F)
			UI.addTextToggle(bZ, "Highlight Silhouette", _T)
			UI.addColorOption(bZ, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(bZ, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(bZ, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(bZ, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(bZ, "Hide Text", _F)
			UI.addTextToggle(bZ, "View Role & State", _T)
			UI.addCustomNameInput(bZ, "Custom Name", "Me")
			UI.addColorOption(bZ, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(bZ, "Text Stroke Color", _cr(0, 0, 0))
			local b0 = UI.createFunctionModule(bV, "Tracers", "None")
			an("Tracers_Enabled", _F)
			UI.addInlineChoices(b0, { "Bottom", "Center", "Mouse", "Top" }, 1, nil, "Tracers_Origin")
			UI.addInlineChoices(b0, { "All Players", "Killer", "Survivors", "Objectives" }, 1, nil, "Tracers_Filter")
			UI.addSlider(b0, "Tracer Thickness", 1, 5, 1, _F)
			UI.addSlider(b0, "Tracer Transparency", 0, 100, 30, _F)
			UI.addColorOption(b0, "Tracer Color", _cr(255, 255, 255))
			UI.addTextToggle(b0, "Team Adaptive Colors", _T)
			local b1 = UI.createCard(bT, "ESP Settings", 2)
			local b2 = UI.createFunctionModule(b1, "ESP Text Font", "None")
			UI.addInlineChoices(b2, { "Ubuntu", "Gotham", "GothamBold", "RobotoMono" }, 1)
			UI.addTextToggle(b2, "Hide Text", _F, nil, "ESP Text Font_Hide Text")
			local b3 = UI.createCard(bT, "Overlays", 3)
			local b4 = UI.createFunctionModule(b3, "Custom Crosshair", "None")
			an("Custom Crosshair_Enabled", _F)
			UI.addTextToggle(b4, "Center Dot", _T)
			UI.addTextToggle(b4, "T-Shape (No Top)", _F)
			UI.addSlider(b4, "Crosshair Length", 2, 30, 8, _F)
			UI.addSlider(b4, "Crosshair Thickness", 1, 8, 2, _F)
			UI.addSlider(b4, "Crosshair Gap", 0, 20, 4, _F)
			UI.addSlider(b4, "Crosshair Transparency", 0, 100, 0, _F)
			UI.addColorOption(b4, "Crosshair Color", _cr(255, 255, 255))
			local b5 = UI.createFunctionModule(b3, "Status Banner", "None", function(b6)
				if e.ToggleStatusBanner then
					e.ToggleStatusBanner(b6)
				end
			end, nil, nil, _T)
			an("Status Banner_Enabled", _T)
			UI.addTextToggle(b5, "Show Map", _T, nil, "Status Banner_Show Map")
			UI.addTextToggle(b5, "Show Killer", _T, nil, "Status Banner_Show Killer")
			UI.addTextToggle(b5, "Show Ability Cooldowns", _T, nil, "Status Banner_Show Ability Cooldowns")
			UI.addTextToggle(b5, "Show Performance Stats", _T, nil, "Status Banner_Show Performance Stats")
			local b6 = UI.createFunctionModule(b3, "Killer Ability Notifications", "None", function(b7)
				if e.ToggleKillerNotifications then
					e.ToggleKillerNotifications(b7)
				end
			end, nil, nil, _T)
			an("Killer Ability Notifications_Enabled", _T)
			UI.addSlider(b6, "Notification Duration", 1.5, 8.0, 3.5, _T, function(b7)
				if e.SetNotificationDuration then
					e.SetNotificationDuration(b7)
				end
			end, "Killer Ability Notifications_Duration")
			do
				local b7 = UI.createFunctionModule(b3, "Enabled Features Overlay", "None", function()
					if e.RefreshFeatureOverlays then
						_pc(e.RefreshFeatureOverlays)
					end
				end)
				an("Enabled Features Overlay_Enabled", _F)
				UI.addTextToggle(b7, "Show Visuals", _T, nil, "Enabled Features Overlay_Show Visuals")
				UI.addTextToggle(b7, "Show Bound Sub-Toggles", _T, nil, "Enabled Features Overlay_Show SubToggles")
				UI.addTextToggle(b7, "Show Keybinds & Info", _T, nil, "Enabled Features Overlay_Show Info")
				UI.addTextToggle(b7, "Show Title Header", _T, nil, "Enabled Features Overlay_Show Title Header")
				UI.addTextToggle(b7, "Show When Empty", _F, nil, "Enabled Features Overlay_Show When Empty")
				local b8 = UI.createFunctionModule(b3, "Keybinds Overlay", "None", function()
					if e.RefreshFeatureOverlays then
						_pc(e.RefreshFeatureOverlays)
					end
				end)
				an("Keybinds Overlay_Enabled", _F)
				UI.addTextToggle(b8, "Show Unbound / Inactive", _F, nil, "Keybinds Overlay_Show Unbound / Inactive")
				UI.addTextToggle(b8, "Show Title Header", _T, nil, "Keybinds Overlay_Show Title Header")
				UI.addTextToggle(b8, "Highlight Active State", _T, nil, "Keybinds Overlay_Highlight Active State")
				UI.addTextToggle(b8, "Include Menu Key", _T, nil, "Keybinds Overlay_Include Menu Key")
			end
			local b7 = UI.createCard(bU, "Objective ESP", 1)
			local b8 = UI.createFunctionModule(b7, "Generator ESP", "None", nil, nil, nil, _T)
			an("Generator ESP_Enabled", _T)
			UI.addTextToggle(b8, "Highlight Silhouette", _T)
			UI.addColorOption(b8, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(b8, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(b8, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(b8, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(b8, "Hide Text", _F)
			UI.addTextToggle(b8, "View Name", _T, nil, "Generator ESP_View Name")
			UI.addTextToggle(b8, "View Progress", _T)
			UI.addTextToggle(b8, "View Repairing Count", _T)
			UI.addTextToggle(b8, "View Distance", _F)
			UI.addTextToggle(b8, "View Completed Generators", _F)
			UI.addCustomNameInput(b8, "Custom Name", "Generator")
			UI.addColorOption(b8, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(b8, "Text Stroke Color", _cr(0, 0, 0))
			local b9 = UI.createFunctionModule(b7, "Exit Gate ESP", "None", nil, nil, nil, _T)
			an("Exit Gate ESP_Enabled", _T)
			UI.addTextToggle(b9, "Highlight Silhouette", _T)
			UI.addColorOption(b9, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(b9, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(b9, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(b9, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(b9, "Hide Text", _F)
			UI.addTextToggle(b9, "View Name", _T, nil, "Exit Gate ESP_View Name")
			UI.addTextToggle(b9, "View Progress", _T)
			UI.addTextToggle(b9, "View Distance", _F)
			UI.addCustomNameInput(b9, "Custom Name", "Exit Gate")
			UI.addColorOption(b9, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(b9, "Text Stroke Color", _cr(0, 0, 0))
			local b_ = UI.createFunctionModule(b7, "Hook ESP", "None")
			an("Hook ESP_Enabled", _F)
			UI.addTextToggle(b_, "Highlight Silhouette", _T)
			UI.addColorOption(b_, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(b_, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(b_, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(b_, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(b_, "Hide Text", _F)
			UI.addTextToggle(b_, "View Distance", _F)
			UI.addCustomNameInput(b_, "Custom Name", "Hook")
			UI.addColorOption(b_, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(b_, "Text Stroke Color", _cr(0, 0, 0))
			local ca = UI.createCard(bU, "World", 2)
			local cb = UI.createFunctionModule(ca, "Pallet ESP", "None")
			an("Pallet ESP_Enabled", _F)
			UI.addTextToggle(cb, "Highlight Silhouette", _T)
			UI.addColorOption(cb, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(cb, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(cb, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(cb, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(cb, "Hide Text", _F)
			UI.addTextToggle(cb, "View Distance", _F)
			UI.addCustomNameInput(cb, "Custom Name", "Pallet")
			UI.addColorOption(cb, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(cb, "Text Stroke Color", _cr(0, 0, 0))
			local ce = UI.createFunctionModule(ca, "Vaults ESP", "None")
			an("Vaults ESP_Enabled", _F)
			UI.addTextToggle(ce, "Highlight Silhouette", _T)
			UI.addColorOption(ce, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(ce, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(ce, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(ce, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(ce, "Hide Text", _F)
			UI.addTextToggle(ce, "View Distance", _F)
			UI.addCustomNameInput(ce, "Custom Name", "Vault")
			UI.addColorOption(ce, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(ce, "Text Stroke Color", _cr(0, 0, 0))
			local cg = UI.createFunctionModule(ca, "Bear Trap ESP", "None")
			an("Bear Trap ESP_Enabled", _F)
			UI.addTextToggle(cg, "Highlight Silhouette", _T)
			UI.addColorOption(cg, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(cg, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(cg, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(cg, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(cg, "Hide Text", _F)
			UI.addTextToggle(cg, "View Distance", _F)
			UI.addTextToggle(cg, "View Armed State", _T)
			UI.addCustomNameInput(cg, "Custom Name", "Bear Trap")
			UI.addColorOption(cg, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(cg, "Text Stroke Color", _cr(0, 0, 0))
			local cj = UI.createFunctionModule(ca, "Zombie ESP", "None")
			an("Zombie ESP_Enabled", _F)
			UI.addTextToggle(cj, "Highlight Silhouette", _T)
			UI.addColorOption(cj, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(cj, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(cj, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(cj, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(cj, "Hide Text", _F)
			UI.addTextToggle(cj, "View Distance", _F)
			UI.addCustomNameInput(cj, "Custom Name", "Zombie")
			UI.addColorOption(cj, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(cj, "Text Stroke Color", _cr(0, 0, 0))
			local cl = UI.createFunctionModule(ca, "Pumpkin ESP", "None")
			an("Pumpkin ESP_Enabled", _F)
			UI.addTextToggle(cl, "Highlight Silhouette", _T)
			UI.addColorOption(cl, "Fill Color", _cr(255, 255, 255))
			UI.addSlider(cl, "Fill Transparency", 0, 100, 50, _F)
			UI.addColorOption(cl, "Outline Color", _cr(255, 255, 255))
			UI.addSlider(cl, "Outline Transparency", 0, 100, 0, _F)
			UI.addTextToggle(cl, "Hide Text", _F)
			UI.addTextToggle(cl, "View Distance", _F)
			UI.addCustomNameInput(cl, "Custom Name", "Pumpkin")
			UI.addColorOption(cl, "Text Color", _cr(255, 255, 255))
			UI.addColorOption(cl, "Text Stroke Color", _cr(0, 0, 0))
			local co = UI.createFunctionModule(ca, "Environment Overrides", "None")
			an("Environment Overrides_Enabled", _F)
			UI.addTextToggle(co, "Field of View", _T, nil, "Environment Overrides_FOV_Enabled")
			UI.addSlider(co, "Field of View", 70, 120, 96, _F)
			UI.addSlider(co, "Aspect Ratio", 0.2, 2.0, 1.0, _T)
			UI.addTextToggle(co, "Full Bright", _F)
			UI.addTextToggle(co, "No Fog", _F)
			UI.addTextToggle(co, "Infinite Zoom", _F)
			UI.addTextToggle(co, "No Depth of Field (DOF)", _F)
			UI.addTextToggle(co, "Camera Stiffness", _F, nil, "Environment Overrides_Camera Stiffness_Enabled")
			UI.addSlider(
				co,
				"Camera Stiffness",
				0.00,
				1.00,
				0.50,
				_T,
				nil,
				"Environment Overrides_Camera Stiffness_Value"
			)
			local cp = UI.createFunctionModule(ca, "Color Correction", "None", function(on)
				if e.UpdateColorCorrection then
					e.UpdateColorCorrection(on)
				end
			end)
			an("Color Correction_Enabled", _F)
			UI.addSlider(cp, "Brightness", -1, 1, -0.05, _T, function(v)
				if e.Settings["Color Correction_Enabled"] and e.UpdateColorCorrection then
					e.UpdateColorCorrection(_T)
				end
			end)
			UI.addSlider(cp, "Contrast", -1, 1, 0.15, _T, function(v)
				if e.Settings["Color Correction_Enabled"] and e.UpdateColorCorrection then
					e.UpdateColorCorrection(_T)
				end
			end)
			UI.addSlider(cp, "Saturation", -1, 1, -0.70, _T, function(v)
				if e.Settings["Color Correction_Enabled"] and e.UpdateColorCorrection then
					e.UpdateColorCorrection(_T)
				end
			end)
			UI.addColorOption(cp, "Tint Color", _cr(255, 255, 255), function(c)
				if e.Settings["Color Correction_Enabled"] and e.UpdateColorCorrection then
					e.UpdateColorCorrection(_T)
				end
			end)
			local cq = UI.createFunctionModule(ca, "Atmosphere", "None", function(on)
				if e.UpdateAtmosphere then
					e.UpdateAtmosphere(on)
				end
			end)
			an("Atmosphere_Enabled", _F)
			UI.addColorOption(cq, "Color", _cr(200, 200, 220), function(c)
				if e.Settings["Atmosphere_Enabled"] and e.UpdateAtmosphere then
					e.UpdateAtmosphere(_T)
				end
			end)
			UI.addColorOption(cq, "Decay", _cr(120, 120, 140), function(c)
				if e.Settings["Atmosphere_Enabled"] and e.UpdateAtmosphere then
					e.UpdateAtmosphere(_T)
				end
			end)
			UI.addSlider(cq, "Glare", 0, 1, 0.17, _T, function(v)
				if e.Settings["Atmosphere_Enabled"] and e.UpdateAtmosphere then
					e.UpdateAtmosphere(_T)
				end
			end)
			UI.addSlider(cq, "Haze", 0, 20, 10.00, _T, function(v)
				if e.Settings["Atmosphere_Enabled"] and e.UpdateAtmosphere then
					e.UpdateAtmosphere(_T)
				end
			end)
			UI.addSlider(cq, "Density", 0, 1, 0.51, _T, function(v)
				if e.Settings["Atmosphere_Enabled"] and e.UpdateAtmosphere then
					e.UpdateAtmosphere(_T)
				end
			end)
			UI.addSlider(cq, "Offset", 0, 1, 0.00, _T, function(v)
				if e.Settings["Atmosphere_Enabled"] and e.UpdateAtmosphere then
					e.UpdateAtmosphere(_T)
				end
			end)
		end
		local bT = e.TabPages["Combat"]:FindFirstChild("Scroll")
		if bT then
			local bU, bV = UI.createTwoColumnLayout(bT)
			local bW = UI.createCard(bU, "Survivors", 1)
			local bX = UI.createFunctionModule(bW, "Auto Skill Check", "None")
			an("Auto Skill Check_Enabled", _F)
			UI.addInlineChoices(bX, { "Perfect", "Normal", "Custom" }, 1)
			UI.addSlider(bX, "Custom Perfect Chance %", 0, 100, 24, _F, nil, "Auto Skill Check_Custom Perfect Chance %")
			UI.addTextToggle(bX, "During King's Scourge", _T, nil, "Auto Skill Check_During Kings Scourge")
			UI.addInlineChoices(
				bX,
				{ "Match Main", "Perfect", "Normal", "Custom" },
				2,
				nil,
				"Auto Skill Check_Scourge Mode"
			)
			UI.addSlider(
				bX,
				"Scourge Perfect Chance %",
				0,
				100,
				50,
				_F,
				nil,
				"Auto Skill Check_Scourge Perfect Chance %"
			)
			local bY = UI.createFunctionModule(bW, "Auto Parry", "None")
			an("Auto Parry_Enabled", _F)
			UI.addTextToggle(bY, "Face Directional Check", _T)
			UI.addSlider(bY, "Directional Angle", 30, 180, 80, _F)
			UI.addSlider(bY, "Parry Radius", 6, 30, 14, _F)
			UI.addTextToggle(bY, "View Parry Radius", _F)
			UI.addTextToggle(bY, "View Radius In-Range", _T)
			UI.addColorOption(bY, "Radius Color", _cr(255, 255, 255))
			UI.addTextToggle(bY, "Parry Cooldown Overlay", _T)
			UI.addInlineChoices(bY, { "Bar", "Keybinds" }, 1, nil, "Auto Parry_Overlay Type")
			local bZ = UI.createFunctionModule(bW, "Instant Heal", "None", function(b0)
				if e.ToggleInstantHeal then
					e.ToggleInstantHeal(b0)
				end
			end)
			an("Instant Heal_Enabled", _F)
			UI.addButton(bZ, "Heal (Fire Remote)", function()
				if e.DoSelfHeal then
					e.DoSelfHeal()
				end
			end)
			UI.addButton(bW, "Heal", function()
				if e.DoSelfHeal then
					e.DoSelfHeal()
				end
			end)
			local b0 = UI.createFunctionModule(bW, "Speed Boost", "None", function(b1)
				if e.ToggleSpeedBoost then
					e.ToggleSpeedBoost(b1)
				end
			end)
			an("Speed Boost_Enabled", _F)
			UI.addSlider(b0, "Speed Multiplier", 0.1, 10.0, 1.35, _T, nil, "Speed Boost_Speed Multiplier", {
				step = 0.01,
				snapStep = 0.01,
				relToVal = function(b1)
					if b1 <= 0.12 then
						return 0.10 + (b1 / 0.12) * 0.90
					elseif b1 <= 0.62 then
						return 1.00 + ((b1 - 0.12) / 0.50) * 0.50
					elseif b1 <= 0.82 then
						return 1.50 + ((b1 - 0.62) / 0.20) * 1.50
					else
						return 3.00 + ((b1 - 0.82) / 0.18) * 7.00
					end
				end,
				valToRel = function(b1)
					if b1 <= 1.00 then
						return ((b1 - 0.10) / 0.90) * 0.12
					elseif b1 <= 1.50 then
						return 0.12 + ((b1 - 1.00) / 0.50) * 0.50
					elseif b1 <= 3.00 then
						return 0.62 + ((b1 - 1.50) / 1.50) * 0.20
					else
						return 0.82 + ((b1 - 3.00) / 7.00) * 0.18
					end
				end,
			})
			local b1 = UI.createFunctionModule(bW, "Moonwalk", "None", function(b2)
				if e.ToggleMoonwalk then
					e.ToggleMoonwalk(b2)
				end
			end)
			an("Moonwalk_Enabled", _F)
			UI.addInlineChoices(
				b1,
				{ "Opposite Move", "Camera Back", "Camera Look" },
				1,
				nil,
				"Moonwalk_Direction Mode"
			)
			UI.addSlider(b1, "Angle Offset", -180, 180, 0, _F, nil, "Moonwalk_Angle Offset")
			UI.addSlider(b1, "Turn Smoothness", 0.0, 1.0, 0.30, _T, nil, "Moonwalk_Turn Smoothness")
			UI.addTextToggle(b1, "Legit A/D Sway", _T, nil, "Moonwalk_Legit A/D Sway")
			UI.addSlider(b1, "A/D Sway Angle", 0, 70, 44, _F, nil, "Moonwalk_A/D Sway Angle")
			UI.addSlider(b1, "A/D Sway Speed", 1.0, 10.0, 3.9, _T, nil, "Moonwalk_A/D Sway Speed")
			UI.addSlider(b1, "A/D Path Weave", 0, 28, 12, _F, nil, "Moonwalk_A/D Path Weave")
			UI.addTextToggle(b1, "Movement-Based", _T, nil, "Moonwalk_Movement-Based")
			UI.addTextToggle(b1, "Only While Sprinting", _F, nil, "Moonwalk_Only While Sprinting")
			UI.addTextToggle(b1, "Disable Near Vaults", _T, nil, "Moonwalk_Disable Near Vaults")
			UI.addSlider(b1, "Vault Disable Radius", 4, 25, 12, _F, nil, "Moonwalk_Vault Disable Radius")
			UI.addTextToggle(b1, "Disable Near Pallets", _F, nil, "Moonwalk_Disable Near Pallets")
			UI.addTextToggle(b1, "Lock Head Look", _F, nil, "Moonwalk_Lock Head Look")
			UI.addTextToggle(b1, "Work As Killer", _F, nil, "Moonwalk_Work As Killer")
			local b2 = UI.createFunctionModule(bW, "Flowstate", "None", function(b3)
				if e.ToggleFlowstate then
					e.ToggleFlowstate(b3)
				end
			end)
			an("Flowstate_Enabled", _F)
			UI.addSlider(b2, "Cooldown (s)", 1, 60, 15, _F, nil, "Flowstate_Cooldown")
			UI.addTextToggle(b2, "Cooldown Overlay", _T, nil, "Flowstate_Cooldown Overlay")
			UI.addInlineChoices(b2, { "Bar", "Keybinds" }, 1, nil, "Flowstate_Overlay Type")
			local b3 = UI.createFunctionModule(bW, "Vault Settings", "None", function(b4)
				if e.ToggleVaultSettings then
					e.ToggleVaultSettings(b4)
				end
			end)
			an("Vault Settings_Enabled", _F)
			UI.addTextToggle(b3, "Fast Vault", _F, nil, nil, "None")
			UI.addTextToggle(b3, "Always Vault", _F, nil, nil, "None")
			UI.addTextToggle(b3, "Never Block", _F, nil, nil, "None")
			UI.addSlider(b3, "Vault Speed", 1.0, 2.5, 1.0, _T)
			UI.addSlider(b3, "Vault Endlag (s)", 0.0, 0.25, 0.0, _T)
			local b4 = UI.createFunctionModule(bW, "Twist of Fate Instant Charge", "None", function(b5)
				if e.ToggleTwistOfFateInstantCharge then
					e.ToggleTwistOfFateInstantCharge(b5)
				end
			end)
			an("Twist of Fate Instant Charge_Enabled", _F)
			UI.addTextToggle(b4, "Enforce Stage 3", _T, nil, "Twist of Fate Instant Charge_Enforce Stage 3")
			UI.addTextToggle(b4, "Auto Aim-Hold Sync", _T, nil, "Twist of Fate Instant Charge_Auto Aim-Hold Sync")
			local b5 = UI.createCard(bU, "Network & Desync", 2)
			local b6 = UI.createFunctionModule(b5, "Fake Lag", "None", function(b7)
				if e.ToggleFakeLag then
					e.ToggleFakeLag(b7)
				end
			end)
			an("Fake Lag_Enabled", _F)
			UI.addSlider(b6, "Simulated Ping", 50, 1500, 300, _F, nil, "Fake Lag_Simulated Ping")
			UI.addTextToggle(b6, "View Last Position", _T, nil, "Fake Lag_View Last Position")
			UI.addColorOption(b6, "Ghost Color", _cr(255, 255, 255), nil, "Fake Lag_Ghost Color")
			UI.addSlider(b6, "Ghost Transparency", 10, 90, 50, _F, nil, "Fake Lag_Ghost Transparency")
			UI.addTextToggle(b6, "Draw Sync Line", _T, nil, "Fake Lag_Draw Sync Line")
			local b7 = UI.createFunctionModule(b5, "Network Desync", "None", function(b8)
				if e.ToggleNetworkDesync then
					e.ToggleNetworkDesync(b8)
				end
			end)
			an("Network Desync_Enabled", _F)
			UI.addInlineChoices(b7, { "Static", "Delayed Step", "Pulse" }, 1, nil, "Network Desync_Desync Mode")
			UI.addSlider(b7, "Update Interval", 0.5, 5.0, 1.5, _T, nil, "Network Desync_Update Interval")
			UI.addTextToggle(b7, "Visualize Server Position", _T, nil, "Network Desync_Visualize Server Position")
			UI.addColorOption(b7, "Server Ghost Color", _cr(200, 200, 200), nil, "Network Desync_Server Ghost Color")
			UI.addTextToggle(b7, "Sync On Action / Parry", _T, nil, "Network Desync_Sync On Action / Parry")
			UI.addButton(b7, "Resync Server Position", function()
				if e.ResyncDesyncPosition then
					e.ResyncDesyncPosition()
				end
			end)
			local b8 = UI.createCard(bV, "Killers", 1)
			local b9 = UI.createFunctionModule(b8, "Abysswalker", "None")
			an("Abysswalker_Enabled", _F)
			UI.addTextToggle(b9, "Auto Dodge", _T)
			UI.addSlider(b9, "Dodge Radius", 10, 50, 28, _F)
			UI.addSlider(b9, "Dodge Duration", 0.2, 2.0, 0.8, _T)
			UI.addTextToggle(b9, "Visualize Radius", _F)
			UI.addColorOption(b9, "Radius Color", _cr(150, 200, 255))
			UI.addTextToggle(b9, "Abysswalker Trajectory", _T)
			UI.addColorOption(b9, "Windup Color", _cr(255, 170, 0))
			UI.addColorOption(b9, "Lunge Color", _cr(255, 50, 50))
			local b_ = UI.createFunctionModule(b8, "The Cure", "None")
			an("The Cure_Enabled", _F)
			UI.addTextToggle(b_, "Bottle Trajectory", _T)
			UI.addColorOption(b_, "Trajectory Color", _cr(80, 220, 120))
			UI.addColorOption(b_, "Impact Ring Color", _cr(255, 230, 80))
			local ca = UI.createFunctionModule(b8, "Riot Shield", "None")
			an("Riot Shield_Enabled", _F)
			UI.addTextToggle(ca, "Enhanced Steering", _T)
			UI.addSlider(ca, "Rush Speed Multiplier", 1.00, 2.50, 1.35, _T)
			local cb = UI.createFunctionModule(b8, "Veil", "None")
			an("Veil_Enabled", _F)
			UI.addTextToggle(cb, "Spear Silent Aim", _T)
			UI.addSlider(cb, "Silent Aim FOV", 40, 300, 140, _F)
			UI.addTextToggle(cb, "Show FOV Circle", _F)
			UI.addTextToggle(cb, "3D Spear Trajectory", _T)
			UI.addTextToggle(cb, "Noclip Trajectory", _T)
			UI.addColorOption(cb, "Trajectory Color", _cr(215, 225, 235))
			UI.addColorOption(cb, "On-Target Color", _cr(255, 55, 60))
			local ce = UI.createFunctionModule(b8, "Killer Third-Person", "None", function(cg)
				if e.ToggleKillerThirdPerson then
					e.ToggleKillerThirdPerson(cg)
				end
			end)
			an("Killer Third-Person_Enabled", _F)
			UI.addSlider(ce, "Camera Distance", 5, 25, 12, _F, function(cg)
				if e.SetKillerCamDistance then
					e.SetKillerCamDistance(cg)
				end
			end, "Killer Third-Person_Camera Distance")
			UI.addTextToggle(ce, "Auto Detect Killer", _T, nil, "Killer Third-Person_Auto Detect Killer")
			UI.addTextToggle(ce, "Always Third-Person", _F, nil, "Killer Third-Person_Always Third-Person")
			UI.addTextToggle(ce, "Make Killer Visible", _T, nil, "Killer Third-Person_Make Killer Visible")
			local cg = UI.createFunctionModule(b8, "Break Pallet/Generator Speed", "None", function(cj)
				if e.ToggleBreakSpeed then
					e.ToggleBreakSpeed(cj)
				end
			end)
			an("Break Pallet/Generator Speed_Enabled", _F)
			UI.addSlider(cg, "Speed Multiplier", 1.00, 10.00, 2.50, _T, function(cj)
				if e.SetBreakSpeedMultiplier then
					e.SetBreakSpeedMultiplier(cj)
				end
			end, "Break Pallet/Generator Speed_Speed Multiplier")
			UI.addTextToggle(cg, "Break Pallets", _T, nil, "Break Pallet/Generator Speed_Break Pallets")
			UI.addTextToggle(cg, "Damage Generators", _T, nil, "Break Pallet/Generator Speed_Damage Generators")
			UI.addTextToggle(cg, "Fast Endlag Recovery", _T, nil, "Break Pallet/Generator Speed_Fast Endlag Recovery")
			UI.addTextToggle(
				cg,
				"Unblock Generator Kick",
				_T,
				nil,
				"Break Pallet/Generator Speed_Unblock Generator Kick"
			)
			local cj = UI.createFunctionModule(b8, "Killer Arm Visuals", "None", function(cl)
				if e.ToggleKillerArmVisuals then
					e.ToggleKillerArmVisuals(cl)
				end
			end)
			an("Killer Arm Visuals_Enabled", _F)
			UI.addTextToggle(cj, "Arm Stretch", _F, nil, "Killer Arm Visuals_Arm Stretch")
			UI.addSlider(cj, "Arm Length", 0.5, 3.0, 1.0, _T, nil, "Killer Arm Visuals_Arm Length")
			UI.addSlider(cj, "Arm Thickness", 0.2, 2.0, 1.0, _T, nil, "Killer Arm Visuals_Arm Thickness")
			UI.addTextToggle(cj, "Material Chams", _F, nil, "Killer Arm Visuals_Material Chams")
			UI.addInlineChoices(cj, { "ForceField", "Glass", "Neon" }, 1, nil, "Killer Arm Visuals_Chams Material")
			UI.addSlider(cj, "Chams Transparency", 0, 100, 75, _F, nil, "Killer Arm Visuals_Chams Transparency")
			UI.addColorOption(cj, "Chams Color", _cr(255, 255, 255), nil, "Killer Arm Visuals_Chams Color")
			UI.addTextToggle(cj, "Affect Weapon", _F, nil, "Killer Arm Visuals_Affect Weapon")
		end
		local bU = e.TabPages["Misc"]:FindFirstChild("Scroll")
		if bU then
			local bV, bW = UI.createTwoColumnLayout(bU)
			local bX = UI.createCard(bV, "Player Customizer", 1)
			local bY = UI.createFunctionModule(bX, "Player Customizer", "None")
			an("Player Customizer_Enabled", _F)
			UI.addInlineChoices(bY, { "SmoothPlastic", "Neon", "ForceField", "Glass" }, 1)
			UI.addSlider(bY, "Body Transparency", 0, 100, 0, _F)
			UI.addColorOption(bY, "Body Color Tint", _cr(255, 255, 255))
			UI.addTextToggle(bY, "Rainbow", _F)
			UI.addSlider(bY, "Rainbow Speed", 1, 20, 5, _F)
			UI.addTextToggle(bY, "Apply To Accessories", _T)
			local bZ = UI.createCard(bV, "Player Identity & Name Spoof", 2)
			local b0 = UI.createFunctionModule(bZ, "Spoof Names", "None", function(b1)
				if e.ToggleNameSpoofer then
					e.ToggleNameSpoofer(b1)
				end
			end)
			an("Spoof Names_Enabled", _F)
			UI.addCustomNameInput(b0, "Spoofed Name", "KatalystUser", function(b1)
				if e.SetNameSpooferTarget then
					e.SetNameSpooferTarget(b1)
				end
			end, "Spoof Names_Spoofed Name")
			UI.addTextToggle(b0, "Overhead Nametags", _T, nil, "Spoof Names_Overhead Nametags")
			UI.addTextToggle(b0, "PlayerGui & In-Game HUD", _T, nil, "Spoof Names_PlayerGui & In-Game HUD")
			UI.addTextToggle(b0, "CoreGui Leaderboard", _T, nil, "Spoof Names_CoreGui Leaderboard")
			UI.addButton(b0, "Apply / Refresh Names", function()
				if e.ApplyNameSpooferImmediate then
					e.ApplyNameSpooferImmediate()
					ae("Name Spoofer", "Spoofed identity active across all game labels.", "success", 2.0)
				end
			end)
			UI.addButton(b0, "Reset To Real Names", function()
				if e.ResetNameSpooferImmediate then
					e.ResetNameSpooferImmediate()
					ae("Name Spoofer", "Restored authentic character identity.", "info", 2.0)
				end
			end)
			local b1 = UI.createCard(bW, "Game Interface & HUD", 1)
			local b2 = UI.createFunctionModule(b1, "GUI Changer", "None", function(b3)
				if e.ToggleGuiChanger then
					e.ToggleGuiChanger(b3)
				end
			end)
			an("GUI Changer_Enabled", _F)
			UI.addTextToggle(b2, "Interactive Move Mode", _F, function(v)
				if e.SetGuiChangerMoveMode then
					e.SetGuiChangerMoveMode(v)
				end
			end, "GUI Changer_Interactive Move Mode")
			UI.addTextToggle(b2, "Lock Dragging", _F)
			UI.addInlineChoices(
				b2,
				{ "All", "Item Slot", "Objectives", "Stamina Bar", "Health / State" },
				1,
				function(b3, b4)
					if e.SetGuiChangerTargetFilter then
						e.SetGuiChangerTargetFilter(b4)
					end
				end,
				"GUI Changer_Target Element"
			)
			UI.addSlider(b2, "Offset X", -400, 400, 0, _F, function(v)
				if e.SetGuiChangerNudgeX then
					e.SetGuiChangerNudgeX(v)
				end
			end, "GUI Changer_Offset X")
			UI.addSlider(b2, "Offset Y", -400, 400, 0, _F, function(v)
				if e.SetGuiChangerNudgeY then
					e.SetGuiChangerNudgeY(v)
				end
			end, "GUI Changer_Offset Y")
			UI.addSlider(b2, "Scale Multiplier", 0.5, 2.0, 1.0, _T, function(v)
				if e.SetGuiChangerScale then
					e.SetGuiChangerScale(v)
				end
			end, "GUI Changer_Scale Multiplier")
			UI.addSlider(b2, "HUD Transparency", 0, 90, 0, _F, function(v)
				if e.SetGuiChangerTransparency then
					e.SetGuiChangerTransparency(v / 100)
				end
			end, "GUI Changer_HUD Transparency")
			UI.addTextToggle(b2, "Snap To Grid (10px)", _T)
			UI.addTextToggle(b2, "Show Outline Handles", _T, function(v)
				if e.SetGuiChangerShowHandles then
					e.SetGuiChangerShowHandles(v)
				end
			end, "GUI Changer_Show Outline Handles")
			UI.addButton(b2, "Unhide All Hidden Items", function()
				if e.UnhideAllGuiChangerWidgets then
					e.UnhideAllGuiChangerWidgets()
					ae("GUI Changer", "Restored all hidden game widgets.", "info", 2.0)
				end
			end)
			UI.addButton(b2, "Reset All Positions", function()
				if e.ResetAllGuiChangerWidgets then
					e.ResetAllGuiChangerWidgets()
					ae("GUI Changer", "Reset all widget positions to defaults.", "info", 2.0)
				end
			end)
			local b3 = UI.createCard(bW, "Menu Settings", 2)
			local b4 = UI.createFunctionModule(b3, "Performance Mode & Max FPS Cap", "None")
			an("Performance Mode & Max FPS Cap_Enabled", _F)
			UI.addSlider(b4, "Max FPS Cap", 30, 240, 144, _F)
			UI.addTextToggle(b4, "Performance Mode (Low Graphics)", _F)
			UI.addTextToggle(b4, "Smooth Plastic Textures", _F)
			UI.addTextToggle(b4, "Disable Shadows & CastShadow", _F)
			UI.addTextToggle(b4, "Disable Particles & Emitters", _F)
			UI.addTextToggle(b4, "Low Water Detail", _F)
			do
				local b5 = (e.Settings["Mobile Keybinds_Enabled"] == _T)
				local b6 = UI.createFunctionModule(b3, "Mobile Keybinds", "None", function(b7)
					if e.RebuildMobileKeybinds then
						e.RebuildMobileKeybinds()
					end
				end, nil, nil, b5)
				an("Mobile Keybinds_Enabled", M)
				UI.addTextToggle(b6, "Auto-Show Bound Keys", _T, function()
					if e.RebuildMobileKeybinds then
						e.RebuildMobileKeybinds()
					end
				end, "Mobile Keybinds_AutoShow")
				UI.addTextToggle(b6, "Tap Bind Button to Pin", M, function()
					if e.RefreshAllBindButtons then
						e.RefreshAllBindButtons()
					end
				end, "Mobile Keybinds_TapToPin")
				UI.addTextToggle(b6, "Lock Button Positions", _F, nil, "Mobile Keybinds_LockPositions")
				UI.addSlider(b6, "Button Size", 34, 72, 46, _F, function()
					if e.RebuildMobileKeybinds then
						e.RebuildMobileKeybinds()
					end
				end, "Mobile Keybinds_ButtonSize")
				UI.addSlider(b6, "Button Transparency", 0, 80, 15, _F, function()
					if e.SyncMobileKeybindStates then
						e.SyncMobileKeybindStates()
					end
				end, "Mobile Keybinds_ButtonTransparency")
				UI.addButton(b6, "Reset Mobile Positions", function()
					if e.ResetMobileKeybindPositions then
						e.ResetMobileKeybindPositions()
					end
				end)
			end
			do
				local b5 = _F
				local b6 = nil
				local b7 = nil
				local b8 = nil
				local b9 = nil
				local b_ = nil
				local ca = nil
				local cb = _F
				an("Notifications_CustomAnchor", _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end)
				local function ce()
					if not b6 or not b6.Parent or cb then
						return
					end
					local w, cg, cj, _, _, _, vp = e.ComputeNotifLayoutMetrics()
					local cl = (cj.X.Scale * vp.X) + cj.X.Offset - (cg.X * w)
					local co = (cj.Y.Scale * vp.Y) + cj.Y.Offset - (cg.Y == 1 and 46 or 0)
					cl = _mc(_mf(cl + 0.5), 6, _mx(6, vp.X - w - 6))
					co = _mc(_mf(co + 0.5), 6, _mx(6, vp.Y - 46 - 6))
					b6.Size = _un(0, w, 0, 46)
					b6.Position = _un(0, cl, 0, co)
				end
				if e.SetNotifDragPreviewSync then
					e.SetNotifDragPreviewSync(ce)
				end
				local function cg()
					if b6 and b6.Parent then
						return b6
					end
					b6 = _iw("Frame")
					b6.Name = "KatalystNotifDragBox"
					b6.AnchorPoint = _v2(0, 0)
					b6.Size = _un(0, 284, 0, 46)
					b6.BackgroundColor3 = Q.WindowBg:Lerp(Q.ModuleBg, 0.55)
					b6.BackgroundTransparency = 0.08
					b6.BorderSizePixel = 0
					b6.Active = _T
					b6.Visible = _F
					b6.ZIndex = 199
					b6.Parent = ad
					local cj = _iw("UICorner", b6)
					cj.CornerRadius = UDim.new(0, 7)
					b7 = _iw("UIStroke", b6)
					b7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					b7.Color = Q.Border:Lerp(Q.Accent, 0.55)
					b7.Thickness = 1
					b8 = _iw("Frame", b6)
					b8.AnchorPoint = _v2(0, 0.5)
					b8.Size = _un(0, 3, 1, -18)
					b8.Position = _un(0, 9, 0.5, 0)
					b8.BackgroundColor3 = Q.Accent
					b8.BorderSizePixel = 0
					b8.ZIndex = 200
					local cl = _iw("UICorner", b8)
					cl.CornerRadius = UDim.new(1, 0)
					b9 = _iw("TextLabel", b6)
					b9.Size = _un(1, -44, 0, 14)
					b9.Position = _un(0, 20, 0, 8)
					b9.BackgroundTransparency = 1
					b9.Font = Enum.Font.GothamBold
					b9.Text = "Notification Placement"
					b9.TextColor3 = Q.TextActive
					b9.TextSize = 11
					b9.TextXAlignment = Enum.TextXAlignment.Left
					b9.ZIndex = 200
					b_ = _iw("TextLabel", b6)
					b_.Size = _un(1, -44, 0, 12)
					b_.Position = _un(0, 20, 0, 25)
					b_.BackgroundTransparency = 1
					b_.Font = Enum.Font.GothamMedium
					b_.Text = "Drag anywhere • Release to snap"
					b_.TextColor3 = Q.TextDim
					b_.TextSize = 9
					b_.TextXAlignment = Enum.TextXAlignment.Left
					b_.ZIndex = 200
					ca = _iw("TextButton", b6)
					ca.AnchorPoint = _v2(1, 0)
					ca.Size = _un(0, 18, 0, 18)
					ca.Position = _un(1, -6, 0, 5)
					ca.BackgroundTransparency = 1
					ca.Font = Enum.Font.GothamMedium
					ca.Text = "×"
					ca.TextColor3 = Q.TextMuted
					ca.TextSize = 13
					ca.ZIndex = 202
					Z(function()
						if not b6 or not b6.Parent then
							return
						end
						b6.BackgroundColor3 = Q.WindowBg:Lerp(Q.ModuleBg, 0.55)
						if b7 then
							b7.Color = Q.Border:Lerp(Q.Accent, 0.55)
						end
						if b8 then
							b8.BackgroundColor3 = Q.Accent
						end
						if b9 then
							b9.TextColor3 = Q.TextActive
						end
						if b_ then
							b_.TextColor3 = Q.TextDim
						end
						if ca then
							ca.TextColor3 = Q.TextMuted
						end
					end)
					ca.MouseButton1Click:Connect(function()
						aq("Notifications_DragPreview", _F)
						if e.Setters["Notifications_DragPreview"] then
							_pc(e.Setters["Notifications_DragPreview"], _F)
						elseif e.SetNotificationDragPreview then
							e.SetNotificationDragPreview(_F)
						end
					end)
					local co = nil
					local cp = nil
					local cq, cr = 0, 0
					local cs = _F
					b6.InputBegan:Connect(function(cu)
						if
							cu.UserInputType ~= Enum.UserInputType.MouseButton1
							and cu.UserInputType ~= Enum.UserInputType.Touch
						then
							return
						end
						cb = _T
						co = cu
						cp = cu.Position
						cq = b6.Position.X.Offset
						cr = b6.Position.Y.Offset
						cs = _F
					end)
					_tin(
						e.Connections,
						z.InputChanged:Connect(function(cu)
							if not cb then
								return
							end
							if cu == co or cu.UserInputType == Enum.UserInputType.MouseMovement then
								local cw = workspace.CurrentCamera or J
								local vp = cw and cw.ViewportSize or K or _v2(1280, 720)
								local w = b6.Size.X.Offset
								local cA = cu.Position - cp
								if _ma(cA.X) > 2 or _ma(cA.Y) > 2 then
									cs = _T
								end
								local cB = _mc(_mf(cq + cA.X + 0.5), 6, _mx(6, vp.X - w - 6))
								local cC = _mc(_mf(cr + cA.Y + 0.5), 6, _mx(6, vp.Y - 46 - 6))
								b6.Position = _un(0, cB, 0, cC)
							end
						end)
					)
					_tin(
						e.Connections,
						z.InputEnded:Connect(function(cu)
							if not cb then
								return
							end
							if
								cu ~= co
								and cu.UserInputType ~= Enum.UserInputType.MouseButton1
								and cu.UserInputType ~= Enum.UserInputType.Touch
							then
								return
							end
							cb = _F
							co = nil
							if cs and b6 and b6.Parent then
								local cw = workspace.CurrentCamera or J
								local vp = cw and cw.ViewportSize or K or _v2(1280, 720)
								local w = b6.Size.X.Offset
								local cA = b6.Position.X.Offset
								local cB = b6.Position.Y.Offset
								local cC = cA + w * 0.5
								local cD = cB + 23
								local ax = (cC < vp.X * 0.35 and 0) or (cC > vp.X * 0.65 and 1) or 0.5
								local ay = (cD < vp.Y * 0.50 and 0) or 1
								local cE = (ax == 0 and cA) or (ax == 1 and (cA + w)) or cC
								local cF = (ay == 0 and cB) or (cB + 46)
								local xs = _mc(_mf((cE / _mx(vp.X, 1)) * 10000 + 0.5) / 10000, 0, 1)
								local ys = _mc(_mf((cF / _mx(vp.Y, 1)) * 10000 + 0.5) / 10000, 0, 1)
								aq("Notifications_CustomAnchor", { XScale = xs, YScale = ys, AlignX = ax, AlignY = ay })
								aq("Notifications_OffsetX", 0)
								aq("Notifications_OffsetY", 0)
								aq("Notifications_Placement", "Custom")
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
					return b6
				end
				function e.SetNotificationDragPreview(cj)
					if cj == _T and not b5 then
						e.Settings["Notifications_DragPreview"] = _F
						if b6 and b6.Parent then
							b6.Visible = _F
						end
						return
					end
					if cj == _T then
						local cl = cg()
						ce()
						cl.Visible = _T
					else
						cb = _F
						if b6 and b6.Parent then
							b6.Visible = _F
						end
					end
				end
				function e.ResetNotificationSettings()
					local cj = {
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
					for k, v in _pr(cj) do
						aq(k, v)
						if e.Setters[k] then
							_pc(e.Setters[k], v)
						end
					end
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings(_T)
					end
					ae("Notifications", "Restored default notification settings.", "info")
				end
				local cj = UI.createFunctionModule(b3, "Notifications", "None", function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings(_T)
					end
				end, nil, nil, _T)
				UI.addDropdown(
					cj,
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
				UI.addTextToggle(cj, "Drag Placement", _F, function(v)
					if e.SetNotificationDragPreview then
						e.SetNotificationDragPreview(v)
					end
				end, "Notifications_DragPreview")
				UI.addTextToggle(cj, "Only When Menu Open", _F, function()
					if e.SyncNotificationVisibility then
						e.SyncNotificationVisibility()
					end
				end, "Notifications_OnlyWhenMenuOpen")
				UI.addTextToggle(cj, "Show Progress Bar", _T, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_ShowProgress")
				UI.addTextToggle(cj, "Keybind Toggle Alerts", _T, nil, "Notifications_KeybindAlerts")
				UI.addSlider(cj, "Offset X", -400, 400, 0, _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_OffsetX")
				UI.addSlider(cj, "Offset Y", -400, 400, 0, _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_OffsetY")
				UI.addSlider(cj, "Max Visible", 1, 8, 4, _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_MaxVisible")
				UI.addSlider(cj, "Duration (s)", 1.0, 10.0, 3.2, _T, nil, "Notifications_Duration")
				UI.addSlider(cj, "Transparency (%)", 0, 80, 5, _F, function()
					if e.SyncNotificationSettings then
						e.SyncNotificationSettings()
					end
				end, "Notifications_Transparency")
				UI.addButton(cj, "Preview Notification", function()
					if e.Settings["Notifications_Enabled"] == _F then
						return
					end
					ae("Notifications", "Preview notification at active placement.", "info")
				end)
				UI.addButton(cj, "Reset Notification Settings", function()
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
					b5 = _T
				end)
			end
			if e.RebuildMobileKeybinds then
				_pc(e.RebuildMobileKeybinds)
			end
		end
		local bV = e.TabPages["Lobby Statistics"]:FindFirstChild("Scroll")
		if bV then
			local _colL, _colR = UI.createTwoColumnLayout(bV)
			local _cardList = UI.createCard(_colL, "Players in Session", 1)
			local _cardOv = UI.createCard(_colR, "Player Overview", 1)
			local _pls = game:GetService("Players")
			local _lp = _pls and _pls.LocalPlayer
			local _lbTgt = UI.addLabel(_cardOv, "Target: —")
			local _ov = {
				Role = UI.addLabel(_cardOv, "Role / Archetype: —"),
				State = UI.addLabel(_cardOv, "Health State: —"),
				SurvElo = UI.addLabel(_cardOv, "Survivor Elo: —"),
				KillElo = UI.addLabel(_cardOv, "Killer Elo: —"),
				Item = UI.addLabel(_cardOv, "Equipped Item: —"),
				Gears = UI.addLabel(_cardOv, "Gears: —"),
				Screws = UI.addLabel(_cardOv, "Screws: —"),
				Chance = UI.addLabel(_cardOv, "Killer Chance: —"),
				Hooks = UI.addLabel(_cardOv, "Hook Count: —"),
			}
			local _selP = _lp
			local _pMap = {}
			local function _getList()
				_pMap = {}
				local _out = {}
				for _, p in _ip(_pls:GetPlayers()) do
					local _k = (aU and aU(p)) and " [Killer]" or " [Survivor]"
					local _lbl = _ts(p.DisplayName or p.Name) .. " (@" .. _ts(p.Name) .. ")" .. _k
					_pMap[_lbl] = p
					_out[#_out + 1] = _lbl
				end
				if #_out == 0 then
					_out[1] = "No players"
				end
				return _out
			end
			local function _updOv()
				if not _selP or not _selP.Parent then
					_selP = _lp
				end
				if not _selP then
					return
				end
				_pc(function()
					_lbTgt:Set("Target: " .. _ts(_selP.DisplayName or "") .. " (@" .. _ts(_selP.Name or "") .. ")")
					local _ch = _selP.Character or (workspace and workspace:FindFirstChild(_selP.Name))
					local _isK = (aU and aU(_selP)) or _F
					if _isK then
						_ov.Role:Set("Role / Archetype: Killer (" .. _ts((a5 and a5(_ch)) or "Killer") .. ")")
					else
						_ov.Role:Set("Role / Archetype: Survivor")
					end
					_ov.State:Set("Health State: " .. _ts((a6 and a6(_ch)) or "Unknown"))
					_ov.SurvElo:Set("Survivor Elo: " .. _ts((a9 and a9(_selP)) or "N/A"))
					_ov.KillElo:Set("Killer Elo: " .. _ts((a_ and a_(_selP)) or "N/A"))
					_ov.Item:Set("Equipped Item: " .. _ts((a8 and a8(_selP)) or "None"))
					_ov.Gears:Set("Gears: " .. _ts((ba and ba(_selP)) or "0"))
					_ov.Screws:Set("Screws: " .. _ts((bb and bb(_selP)) or "0"))
					_ov.Chance:Set("Killer Chance: " .. _ts((bc and bc(_selP)) or "0%"))
					_ov.Hooks:Set("Hook Count: " .. _ts((a7 and a7(_ch)) or "0"))
				end)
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
			UI.addButton(_cardList, "Refresh Players & Stats", function()
				_refList()
				_updOv()
			end)
			_pc(_refList)
			_pc(_updOv)
			_tin(e.Connections, _pls.PlayerAdded:Connect(function()
				_tkw(0.5)
				_refList()
				_updOv()
			end))
			_tin(e.Connections, _pls.PlayerRemoving:Connect(function(rp)
				if _selP == rp then
					_selP = _lp
				end
				_refList()
				_updOv()
			end))
		end
		local function _buildConfigsTab()
			local _scr = e.TabPages["Configs"]:FindFirstChild("Scroll")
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
			local _cardRole = UI.createCard(_colL, "Role Configs", 2)
			local _lbSurv = UI.addLabel(_cardRole, "Survivor Role: " .. (ak.SurvivorConfig or "Default"):upper())
			local _lbKill = UI.addLabel(_cardRole, "Killer Role: " .. (ak.KillerConfig or "Default"):upper())
			UI.addButton(_cardRole, "Bind Active to Survivor Role", function()
				ak.SurvivorConfig = ak.Active
				ak.PersistToDisk()
				_lbSurv:Set("Survivor Role: " .. (ak.SurvivorConfig or "Default"):upper())
				ae("Roles Config", "Bound Survivor role to '" .. ak.Active .. "'.", "success")
			end)
			UI.addButton(_cardRole, "Bind Active to Killer Role", function()
				ak.KillerConfig = ak.Active
				ak.PersistToDisk()
				_lbKill:Set("Killer Role: " .. (ak.KillerConfig or "Default"):upper())
				ae("Roles Config", "Bound Killer role to '" .. ak.Active .. "'.", "success")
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
				if e.SetUIScale then
					e.SetUIScale(v)
				end
			end, "UI_MenuScale")
			UI.addButton(_cardUI, "Reset Menu Scale", function()
				aq("UI_MenuScale", 1.00)
				_pc(function()
					CTX.KatalystUI():SetScale(1.00)
				end)
				if e.Setters and e.Setters["UI_MenuScale"] then
					_pc(e.Setters["UI_MenuScale"], 1.00)
				end
				ae("UI Settings", "Reset Menu scale to 1.00x.", "info")
			end)
			UI.addButton(_cardUI, "Unload Script & Kill UI", function()
				_pc(e.Unload)
				_pc(function()
					CTX.KatalystUI():Unload()
				end)
			end)
			local function _doRefresh()
				local _act = ak.Active or "DEFAULT"
				_lbAct:Set("Active Profile: " .. _act:upper())
				_lbSurv:Set("Survivor Role: " .. (ak.SurvivorConfig or "Default"):upper())
				_lbKill:Set("Killer Role: " .. (ak.KillerConfig or "Default"):upper())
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
			e.RefreshConfigsUI = _doRefresh
			_doRefresh()
		end
		_buildConfigsTab()
		function e.InitAutoSkillCheck()
			local bX = nil
			_pc(function()
				bX = game:GetService("VirtualInputManager")
			end)
			local bY = nil
			_pc(function()
				bY = game:GetService("VirtualUser")
			end)
			local bZ = getfenv and getfenv(1) or nil
			local function b0()
				return _F
			end
			local b1 = nil
			local function b2()
				if b1 ~= nil then
					return b1 or nil
				end
				local ok, b3 = _pc(function()
					local b4 = game:GetService("ReplicatedStorage")
					local b5 = b4:FindFirstChild("Modules")
					local b6 = b5 and b5:FindFirstChild("Survivors")
					local kc = b6 and b6:FindFirstChild("KeybindsConfig")
					if kc then
						return require(kc)
					end
				end)
				if ok and type(b3) == "table" then
					b1 = b3
					return b3
				end
				b1 = _F
				return nil
			end
			local b3 = { MouseButton1 = 0, MouseButton2 = 1, MouseButton3 = 2 }
			local b4 = {
				MouseButton1 = Enum.UserInputType.MouseButton1,
				MouseButton2 = Enum.UserInputType.MouseButton2,
				MouseButton3 = Enum.UserInputType.MouseButton3,
			}
			local b5 = {}
			local function b6(b7)
				local b8 = nil
				if _tf(b7) == "EnumItem" then
					if b7.EnumType == Enum.KeyCode and b7 ~= Enum.KeyCode.Unknown then
						b8 = b7.Name
					elseif b7.EnumType == Enum.UserInputType and b3[b7.Name] ~= nil then
						b8 = b7.Name
					end
				elseif type(b7) == "string" and b7 ~= "" then
					b8 = b7
				end
				if not b8 then
					return nil
				end
				local b9 = b5[b8]
				if b9 ~= nil then
					return b9 or nil
				end
				local b_ = b3[b8]
				if b_ ~= nil then
					local ca = b4[b8]
					local cb = {
						name = b8,
						kind = "Mouse",
						keyCode = Enum.KeyCode.Unknown,
						userInputType = ca,
						mouseBtn = b_,
						fakeInput = {
							KeyCode = Enum.KeyCode.Unknown,
							UserInputType = ca,
							UserInputState = Enum.UserInputState.Begin,
							Position = _V3.zero,
							Delta = _V3.zero,
							IsModifierKeyDown = b0,
						},
					}
					b5[b8] = cb
					return cb
				end
				local ca, kc = _pc(function()
					return Enum.KeyCode[b8]
				end)
				if ca and _tf(kc) == "EnumItem" and kc ~= Enum.KeyCode.Unknown then
					local cb = (_ssb(b8, 1, 6) == "Button")
						or (_ssb(b8, 1, 4) == "DPad")
						or (_ssb(b8, 1, 10) == "Thumbstick")
					local ce = cb and Enum.UserInputType.Gamepad1 or Enum.UserInputType.Keyboard
					local cg = {
						name = b8,
						kind = cb and "Pad" or "Key",
						keyCode = kc,
						userInputType = ce,
						fakeInput = {
							KeyCode = kc,
							UserInputType = ce,
							UserInputState = Enum.UserInputState.Begin,
							Position = _V3.zero,
							Delta = _V3.zero,
							IsModifierKeyDown = b0,
						},
					}
					b5[b8] = cg
					return cg
				end
				b5[b8] = _F
				return nil
			end
			local function b7(b8)
				local b9 = {}
				local b_ = {}
				local function ca(cb)
					local ce = b6(cb)
					if ce and not b_[ce.name] then
						b_[ce.name] = _T
						_tin(b9, ce)
					end
				end
				local cb = b2()
				if cb and type(cb.getRaw) == "function" then
					local ce, cg = _pc(cb.getRaw, "skillcheck")
					if ce and cg then
						ca(cg)
					end
				end
				if E then
					ca(E:GetAttribute("kb_skillcheck"))
				end
				if cb and cb.Keybinds and cb.Keybinds.skillcheck then
					local b = cb.Keybinds.skillcheck
					if _tf(b) == "EnumItem" or type(b) == "string" then
						ca(b)
					elseif type(b) == "table" then
						for _, k in _pr(b) do
							ca(k)
						end
					end
				end
				ca("Space")
				if b8 then
					if cb and type(cb.getPadRaw) == "function" then
						local ce, cg = _pc(cb.getPadRaw, "skillcheck")
						if ce and cg then
							ca(cg)
						end
					end
					if E then
						ca(E:GetAttribute("pad_skillcheck"))
					end
					ca("ButtonL1")
					ca("ButtonX")
				end
				return b9
			end
			local function b8(b9)
				local b_ = b2()
				local ca = (b_ and type(b_.matches) == "function") and b_.matches or nil
				if not ca then
					return b9, _F
				end
				local cb = {}
				for _, ce in _ip(b9) do
					local ok, cg = _pc(ca, "skillcheck", ce.fakeInput)
					if ok and cg then
						_tin(cb, ce)
					end
				end
				if #cb > 0 then
					return cb, _T
				end
				return b9, _F
			end
			local b9 = _F
			local b_ = 0
			_pc(function()
				local ca = game:GetService("ReplicatedStorage")
				local cb = ca:FindFirstChild("Remotes")
				local kp = cb and cb:FindFirstChild("KillerPerks")
				local ks = kp and kp:FindFirstChild("kingscourge")
				if ks then
					local ce = ks:FindFirstChild("KingScourgeStart")
					if ce then
						_tin(
							e.Connections,
							ce.OnClientEvent:Connect(function()
								if e._Unloaded then
									return
								end
								b9 = _T
								b_ = os.clock()
							end)
						)
					end
					local cg = ks:FindFirstChild("KingScourgeEnd")
					if cg then
						_tin(
							e.Connections,
							cg.OnClientEvent:Connect(function()
								if e._Unloaded then
									return
								end
								b9 = _F
							end)
						)
					end
				end
			end)
			local ca = 0
			local cb = _F
			local function ce()
				local cg = os.clock()
				if cg - ca < 3.0 then
					return cb
				end
				ca = cg
				for _, p in _ip(G:GetPlayers()) do
					local cj = p.Character
					if
						cj
						and (
							cj:FindFirstChild("King's Scourge", _T)
							or (p.Team and _sfi(_slw(p.Team.Name), "killer") and p:FindFirstChild("King's Scourge", _T))
						)
					then
						cb = _T
						return _T
					end
				end
				cb = _F
				return _F
			end
			local cg = 0
			local cj = _F
			local function cl(co, cp)
				if not bh(co) then
					return _F
				end
				local cq = bi(co)
				if cq and (cq - cp).Magnitude <= 15 then
					local cr = co:GetAttribute("RepairProgress") or co:GetAttribute("Progress")
					if not cr then
						local c = co:FindFirstChild("RepairProgress") or co:FindFirstChild("Progress")
						if c and c:IsA("ValueBase") then
							cr = c.Value
						end
					end
					local n = _tn(cr)
					if n and (n >= 80 or (n <= 1.01 and n >= 0.80)) then
						return _T
					end
				end
				return _F
			end
			local function co()
				local cp = os.clock()
				if cp - cg < 0.25 then
					return cj
				end
				cg = cp
				local cq = E and E.Character
				local cr = cq and cq:FindFirstChild("HumanoidRootPart")
				if not cr then
					cj = _F
					return _F
				end
				local cs = workspace:FindFirstChild("Map")
					or workspace:FindFirstChild("CurrentMap")
					or workspace:FindFirstChild("map")
				if not cs then
					cj = _F
					return _F
				end
				local cu = cr.Position
				local cw = (e._CachedMap == cs) and e._CachedGenerators
				if cw then
					for _, cA in _ip(cw) do
						if cl(cA, cu) then
							cj = _T
							return _T
						end
					end
				else
					for _, cA in _ip(cs:GetDescendants()) do
						if cl(cA, cu) then
							cj = _T
							return _T
						end
					end
				end
				cj = _F
				return _F
			end
			local function cp()
				if b9 then
					if os.clock() - b_ < 25 then
						return _T
					else
						b9 = _F
					end
				end
				if (cb or ce()) and co() then
					return _T
				end
				return _F
			end
			local cq = _F
			local cr = 0
			local cs = {}
			local cu = {}
			local cw = _F
			local function cA()
				if not cq then
					return
				end
				cq = _F
				local cB = cs
				local cC = cu
				local cD = cw
				cs = {}
				cu = {}
				cw = _F
				_pc(function()
					if bX then
						for _, kc in _ip(cB) do
							bX:SendKeyEvent(_F, kc, _F, game)
						end
						if bX.SendMouseButtonEvent then
							for _, mb in _ip(cC) do
								bX:SendMouseButtonEvent(mb.x, mb.y, mb.btn, _F, game, 1)
							end
						end
					end
					if cD and bY then
						bY:SetKeyUp("0x20")
					end
				end)
			end
			local cB, cC, cD, cE, cF, cG = nil, nil, nil, nil, nil, nil
			local cH = _F
			local cI = nil
			local function cJ()
				if not cC or not cC.Parent or not cC.Visible then
					return _T
				end
				if cB and cB:IsA("LayerCollector") and not cB.Enabled then
					return _T
				end
				local cK = (cH and ((cG and cG.Visible and cG) or cF)) or cE
				if cK and cI and _ma(cK.Rotation - cI) > 0.5 then
					return _T
				end
				return _F
			end
			local function cK(fn)
				if not bZ or type(fn) ~= "function" then
					return _F
				end
				local cL, cM = _pc(getfenv, fn)
				return cL and cM == bZ
			end
			local cL = nil
			local cM = _F
			local cN = nil
			local cO = nil
			local cP = _F
			_tin(
				e.Connections,
				z.InputBegan:Connect(function(cQ, cR)
					if e._Unloaded then
						return
					end
					if cL and cQ == cL then
						cM = _T
					elseif not cR and cQ then
						if cN and cQ.KeyCode == cN then
							cP = _T
						elseif cO and cQ.UserInputType == cO then
							cP = _T
						end
					end
				end)
			)
			local function cQ(cR)
				local cS = cR
				while cS and not cS:IsA("PlayerGui") do
					if cS:IsA("GuiObject") and not cS.Visible then
						return _F
					elseif cS:IsA("LayerCollector") and not cS.Enabled then
						return _F
					end
					cS = cS.Parent
				end
				return cS ~= nil
			end
			local function cR()
				local cS = E and E:GetAttribute("platform")
				if cS == "Mobile" then
					return _T
				elseif cS == "PC" or cS == "Console" then
					return cB ~= nil and cB.Name == "SkillCheckPromptGui-mob"
				end
				return L()
			end
			local function cS(cT, cU)
				if not cT then
					return nil
				end
				local ok, cV = _pc(function()
					return cT[cU]
				end)
				if ok and cV ~= nil then
					return cV
				end
				return nil
			end
			local function cT(cU)
				local pg = E and E:FindFirstChild("PlayerGui")
				if not pg then
					return {}
				end
				local cV, cW = {}, {}
				local function cX(cY, cZ)
					if cY and not cW[cY] and cY:IsA("GuiObject") and ((not cZ) or cQ(cY)) then
						cW[cY] = _T
						_tin(cV, cY)
					end
				end
				local function cY(cZ, c0)
					if not cZ then
						return
					end
					if cZ:IsA("GuiButton") then
						cX(cZ, c0)
					end
					for _, c5 in _ip(cZ:GetDescendants()) do
						if c5:IsA("GuiButton") then
							cX(c5, c0)
						end
					end
					if not cZ:IsA("GuiButton") then
						cX(cZ, c0)
					end
				end
				local cZ = cH and { "beartrapfreeyourself", "check", "skillcheck", "SkillCheck" }
					or { "check", "skillcheck", "SkillCheck", "beartrapfreeyourself" }
				local c0 = pg:FindFirstChild("Survivor-mob")
				local c5 = c0 and ((not c0:IsA("LayerCollector")) or c0.Enabled)
				local c6 = c0 and c0:FindFirstChild("Controls")
				local c7 = (c6 and c6:FindFirstChild("action")) or (c0 and c0:FindFirstChild("action", _T))
				if c0 and c5 then
					if c7 then
						cX(c7, _T)
						for _, nm in _ip(cZ) do
							cY(c7:FindFirstChild(nm), _T)
						end
					end
					for _, nm in _ip(cZ) do
						cY(c0:FindFirstChild(nm, _T), _T)
					end
				end
				if cB and cB.Parent then
					for _, c8 in _ip(cB:GetDescendants()) do
						if c8:IsA("GuiButton") then
							cX(c8, _T)
						end
					end
				end
				if #cV == 0 and cU and c0 and c5 then
					if c7 then
						cX(c7, _F)
						for _, nm in _ip(cZ) do
							cY(c7:FindFirstChild(nm), _F)
						end
					end
					for _, nm in _ip(cZ) do
						cY(c0:FindFirstChild(nm, _T), _F)
					end
				end
				return cV
			end
			local function cU(fn, cV, cW, cX)
				if type(fn) ~= "function" or cW > 2 then
					return _F
				end
				if cX[fn] then
					return _F
				end
				cX[fn] = _T
				if cW == 0 and getfenv then
					local cY, cZ = _pc(getfenv, fn)
					local c0 = cY and type(cZ) == "table" and _rg(cZ, "script") or nil
					if _tf(c0) == "Instance" and _sfi(_slw(c0.Name), "skillcheck") then
						return _T
					end
				end
				local cY = (_tf(getupvalues) == "function" and getupvalues)
					or (debug and _tf(debug.getupvalues) == "function" and debug.getupvalues)
				if not cY then
					return _F
				end
				local ok, cZ = _pc(cY, fn)
				if not ok or type(cZ) ~= "table" then
					return _F
				end
				for _, v in _pr(cZ) do
					if
						(cC and v == cC)
						or (cD and v == cD)
						or (cE and v == cE)
						or (cF and v == cF)
						or (cG and v == cG)
						or (cB and v == cB)
						or (cV and v == cV)
					then
						return _T
					elseif _tf(v) == "Instance" and v:IsA("RemoteEvent") and _sfi(_slw(v.Name), "skill") then
						return _T
					elseif cW < 2 and type(v) == "function" then
						if cU(v, cV, cW + 1, cX) then
							return _T
						end
					end
				end
				return _F
			end
			local function cV(cW)
				local fn = cW and cW.Function
				if type(fn) ~= "function" then
					return _F
				end
				return cU(fn, b2(), 0, {})
			end
			local function cW(cX, cY, cZ, c0, ...)
				if not cX then
					return _F, _F
				end
				local c5 = _F
				local c6 = _F
				if _tf(getconnections) == "function" then
					local ok, c7 = _pc(getconnections, cX)
					if ok and type(c7) == "table" then
						local c8, c9 = {}, {}
						for _, c_ in _ip(c7) do
							if c_ and (c_.Enabled ~= _F) and (c_.Connected ~= _F) then
								local fn = c_.Function
								if not (cY and cK(fn)) then
									if cV(c_) then
										_tin(c8, c_)
									elseif not c0 then
										_tin(c9, c_)
									end
								end
							end
						end
						local function c_(da, db, ...)
							for _, dd in _ip(da) do
								if cJ() then
									return _T
								end
								local fn = dd.Function
								local de = _F
								if type(fn) == "function" and not (cZ and dd.Fire) then
									if _pc(fn, ...) then
										de = _T
										c5 = _T
										if db then
											c6 = _T
										end
									end
								end
								if not de and dd.Fire then
									if _pc(dd.Fire, dd, ...) then
										c5 = _T
										if db then
											c6 = _T
										end
									end
								end
							end
							return _F
						end
						if c_(c8, _T, ...) then
							return _T, _T
						end
						if not c0 and not c6 then
							if c_(c9, _F, ...) then
								return _T, _F
							end
						end
					end
				end
				if not c0 and (cZ or not c5) and not c6 and not cJ() and _tf(firesignal) == "function" then
					if _pc(firesignal, cX, ...) then
						c5 = _T
					end
				end
				return c5, c6
			end
			local function cX(cY, cZ, c0)
				local c5 = _F
				local c6 = cZ and 1 or #cY
				for c7 = 1, c6 do
					local c8 = cY[c7]
					local c9 = c8 and c8.fakeInput
					if c9 then
						if not c0 and cJ() then
							return _T
						end
						local c_ = _F
						if _tf(firesignal) == "function" then
							cL = c9
							cM = _F
							local da = _pc(firesignal, z.InputBegan, c9, _F)
							cL = nil
							if da then
								c5 = _T
								if cM then
									c_ = _T
								end
							end
						end
						if (c0 or not c_) and _tf(getconnections) == "function" then
							local da, db = _pc(getconnections, z.InputBegan)
							if da and type(db) == "table" then
								for _, dd in _ip(db) do
									if not c0 and cJ() then
										return _T
									end
									if dd and (dd.Enabled ~= _F) and (dd.Connected ~= _F) then
										local fn = dd.Function
										if not cK(fn) then
											local de = _F
											if c0 then
												if type(fn) == "function" and _pc(fn, c9, _F) then
													de = _T
												elseif dd.Fire and _pc(dd.Fire, dd, c9, _F) then
													de = _T
												end
											else
												if dd.Fire and _pc(dd.Fire, dd, c9, _F) then
													de = _T
												elseif type(fn) == "function" and _pc(fn, c9, _F) then
													de = _T
												end
											end
											if de then
												c5 = _T
											end
										end
									end
								end
							end
						end
						if cZ then
							break
						end
					end
				end
				return c5
			end
			local function cY(cZ, c0)
				cZ = cZ or cT(cR())
				if #cZ == 0 then
					return _F, _F
				end
				local c5 = _F
				local c6 = _F
				local function c7(c8, ...)
					if not c8 or cJ() then
						return _F
					end
					local c9, c_ = cW(c8, _F, c0, _T, ...)
					if c9 then
						c5 = _T
					end
					if c_ then
						c6 = _T
						return _T
					end
					return _F
				end
				local function c8(c9, c_, ...)
					if not c9 or cJ() then
						return
					end
					local da, db = cW(c9, _F, (c0 and c_) or _F, _F, ...)
					if da then
						c5 = _T
					end
					if db then
						c6 = _T
					end
				end
				for _, c9 in _ip(cZ) do
					if cJ() then
						return _T, c6
					end
					local c_ = c9.AbsolutePosition + (c9.AbsoluteSize * 0.5)
					local px, py = _mf(c_.X + 0.5), _mf(c_.Y + 0.5)
					local da = {
						KeyCode = Enum.KeyCode.Unknown,
						UserInputType = Enum.UserInputType.Touch,
						UserInputState = Enum.UserInputState.Begin,
						Position = _vn(c_.X, c_.Y, 0),
						Delta = _V3.zero,
						IsModifierKeyDown = b0,
					}
					local db = cS(c9, "MouseButton1Down")
					local dd = cS(c9, "Activated")
					local de = cS(c9, "TouchTap")
					local df = cS(c9, "MouseButton1Click")
					local dg = cS(c9, "InputBegan")
					local dh = cS(c9, "MouseButton1Up")
					if c7(db, px, py) then
						break
					end
					if c7(dd, da, 0) then
						break
					end
					if c7(de, { _v2(c_.X, c_.Y) }, _F) then
						break
					end
					if c7(df) then
						break
					end
					if c7(dg, da) then
						break
					end
					if c7(dh, px, py) then
						break
					end
				end
				if (c0 or not c6) and not cJ() then
					for _, c9 in _ip(cZ) do
						if cJ() then
							return _T, c6
						end
						local c_ = c9.AbsolutePosition + (c9.AbsoluteSize * 0.5)
						local px, py = _mf(c_.X + 0.5), _mf(c_.Y + 0.5)
						local da = {
							KeyCode = Enum.KeyCode.Unknown,
							UserInputType = Enum.UserInputType.Touch,
							UserInputState = Enum.UserInputState.Begin,
							Position = _vn(c_.X, c_.Y, 0),
							Delta = _V3.zero,
							IsModifierKeyDown = b0,
						}
						local db = {
							KeyCode = Enum.KeyCode.Unknown,
							UserInputType = Enum.UserInputType.MouseButton1,
							UserInputState = Enum.UserInputState.Begin,
							Position = _vn(c_.X, c_.Y, 0),
							Delta = _V3.zero,
							IsModifierKeyDown = b0,
						}
						local dd = cS(c9, "Activated")
						local de = cS(c9, "TouchTap")
						local df = cS(c9, "MouseButton1Click")
						local dg = cS(c9, "MouseButton1Down")
						local dh = cS(c9, "MouseButton1Up")
						local di = cS(c9, "InputBegan")
						if not c0 then
							c8(dg, _T, px, py)
							c8(dd, _F, da, 0)
							c8(de, _T, { _v2(c_.X, c_.Y) }, _F)
							c8(df, _T)
							c8(di, _F, da)
							c8(dh, _T, px, py)
						elseif c0 then
							c8(di, _F, db)
						end
						if not cJ() and _tf(firesignal) == "function" then
							if dg and (c0 or not c5) then
								if _pc(firesignal, dg, px, py) then
									c5 = _T
								end
							end
							if dd then
								if _pc(firesignal, dd) then
									c5 = _T
								end
							end
							if c0 or not c5 then
								if de then
									_pc(firesignal, de, { _v2(c_.X, c_.Y) }, _F)
								end
								if df then
									_pc(firesignal, df)
								end
								if dh then
									_pc(firesignal, dh, px, py)
								end
							end
						end
					end
				end
				local c9 = nil
				for _, b in _ip(cZ) do
					if b:IsA("GuiButton") and cQ(b) and b.AbsoluteSize.X > 1 and b.AbsoluteSize.Y > 1 then
						c9 = b
						break
					end
				end
				if not c9 then
					for _, b in _ip(cZ) do
						if cQ(b) and b.AbsoluteSize.X > 1 and b.AbsoluteSize.Y > 1 then
							c9 = b
							break
						end
					end
				end
				if c9 and (c0 or not c6) and not cJ() and bX then
					local c_ = c9.AbsolutePosition + (c9.AbsoluteSize * 0.5)
					local sg = c9:FindFirstAncestorWhichIsA("ScreenGui")
					local da = _V2.zero
					if sg and not sg.IgnoreGuiInset and D then
						local ok, gi = _pc(function()
							return D:GetGuiInset()
						end)
						if ok and gi then
							da = gi
						end
					end
					local sx = _mf(c_.X + da.X + 0.5)
					local sy = _mf(c_.Y + da.Y + 0.5)
					if bX.SendTouchEvent then
						local db = c0 and 0 or 1
						if
							_pc(function()
								bX:SendTouchEvent(db, 0, sx, sy)
								_tkd(0.01, function()
									_pc(function()
										bX:SendTouchEvent(db, 2, sx, sy)
									end)
								end)
							end)
						then
							c5 = _T
						end
					end
					if c0 and bX.SendMouseButtonEvent then
						_pc(function()
							bX:SendMouseButtonEvent(sx, sy, 0, _T, game, 1)
							_tkd(0.01, function()
								_pc(function()
									bX:SendMouseButtonEvent(sx, sy, 0, _F, game, 1)
								end)
							end)
						end)
					end
				end
				return c5, c6
			end
			local function cZ(c0)
				if cq then
					cA()
				end
				cq = _T
				cr = cr + 1
				local c5 = cr
				local c6 = z.GamepadEnabled
				local c7 = b7(c6)
				local c8, c9 = b8(c7)
				local c_ = cR()
				local da = cT(c_)
				local db = _F
				for _, b in _ip(da) do
					if cQ(b) then
						db = _T
						break
					end
				end
				local dd = c_ or db
				if dd then
					local de, df = _F, _F
					if #da > 0 then
						de, df = cY(da, c0)
					end
					if not cJ() and not df then
						local dg = cX(c8, c9, c0)
						if not cJ() and (c0 or (not de and not dg)) and bX then
							for _, dh in _ip(c8) do
								if cJ() then
									break
								end
								if dh.kind ~= "Mouse" then
									if _pc(bX.SendKeyEvent, bX, _T, dh.keyCode, _F, game) then
										_tin(cs, dh.keyCode)
									end
								end
							end
						end
					end
				else
					local de = _F
					local df = _F
					local dg = c9 and 1 or #c8
					for dh = 1, dg do
						local di = c8[dh]
						if di and (c6 or di.kind ~= "Pad") then
							if di.kind == "Mouse" then
								if bX and bX.SendMouseButtonEvent then
									local mp = z:GetMouseLocation()
									local mx, my = _mf(mp.X + 0.5), _mf(mp.Y + 0.5)
									cN = nil
									cO = di.userInputType
									cP = _F
									if _pc(bX.SendMouseButtonEvent, bX, mx, my, di.mouseBtn, _T, game, 1) then
										_tin(cu, { x = mx, y = my, btn = di.mouseBtn })
									end
									cO = nil
									if cP then
										de = _T
									end
								end
							else
								if di.keyCode == Enum.KeyCode.Space then
									df = _T
								end
								if bX then
									cN = di.keyCode
									cO = nil
									cP = _F
									if _pc(bX.SendKeyEvent, bX, _T, di.keyCode, _F, game) then
										_tin(cs, di.keyCode)
									end
									cN = nil
									if cP then
										de = _T
									end
								end
							end
						end
					end
					if c6 and bX then
						if _pc(bX.SendKeyEvent, bX, _T, Enum.KeyCode.ButtonX, _F, game) then
							_tin(cs, Enum.KeyCode.ButtonX)
						end
					end
					if df and bY and not de and not cJ() then
						_pc(function()
							bY:CaptureController()
							bY:SetKeyDown("0x20")
							cw = _T
						end)
					end
					if c0 or (not de and not cJ()) then
						cX(c8, c9, c0)
					end
					if db and not cJ() then
						cY(da, c0)
					end
				end
				_tkd(0.015, function()
					if cr == c5 then
						cA()
					end
				end)
			end
			local c0 = { "SkillCheckPromptGui", "SkillCheckPromptGui-mob", "SkillCheckPromptGui-con" }
			local c5, c6, c7, c8, c9, c_ = nil, nil, nil, nil, nil, nil
			local function da(db)
				if not db then
					return nil
				end
				if db:IsA("LayerCollector") and not db.Enabled then
					return nil
				end
				local dd = db:FindFirstChild("Check") or db:FindFirstChild("Check", _T)
				if not dd then
					return nil
				end
				local de = dd:FindFirstChild("Line")
				if not de then
					return nil
				end
				return db,
					dd,
					de,
					dd:FindFirstChild("Goal"),
					dd:FindFirstChild("TrapGoal"),
					dd:FindFirstChild("TrapPerfect")
			end
			local function db()
				if
					c6
					and c6.Parent
					and c7
					and c7.Parent
					and c6.Visible
					and (not c5 or not c5:IsA("LayerCollector") or c5.Enabled)
				then
					return c5, c6, c7, c8, c9, c_
				end
				local pg = E and E:FindFirstChild("PlayerGui")
				if not pg then
					return nil
				end
				local dd, de, df, dg, dh, di = nil, nil, nil, nil, nil, nil
				for _, dj in _ip(c0) do
					local dl = pg:FindFirstChild(dj)
					if dl then
						local dm, dp, ln, gl, dq, dr = da(dl)
						if dp and ln then
							if dp.Visible then
								c5, c6, c7, c8, c9, c_ = dm, dp, ln, gl, dq, dr
								return dm, dp, ln, gl, dq, dr
							elseif not de then
								dd, de, df, dg, dh, di = dm, dp, ln, gl, dq, dr
							end
						end
					end
				end
				if de then
					c5, c6, c7, c8, c9, c_ = dd, de, df, dg, dh, di
					return dd, de, df, dg, dh, di
				end
				return nil
			end
			local dd = _F
			local de = "Perfect"
			local df = _F
			local dg = -9999
			local dh = nil
			local di = nil
			local dj = 0
			local dl = _F
			local dm = _F
			local dp = _F
			local function dq()
				dd = _F
				df = _F
				dl = _F
				dm = _F
				dp = _F
				dg = -9999
				dh = nil
				di = nil
				dj = 0
				cB = nil
				cC = nil
				cD = nil
				cE = nil
				cF = nil
				cG = nil
				cH = _F
				cI = -9999
				cA()
			end
			local function dr(ds, du, dw)
				local dA = _tn(e.Settings[ds])
				if dA == nil and du then
					dA = _tn(e.Settings[du])
				end
				if dA == nil then
					dA = dw
				end
				dA = _mc(dA, 0, 100)
				if dA <= 0 then
					return "Normal"
				elseif dA >= 100 then
					return "Perfect"
				elseif math.random(1, 100) <= dA then
					return "Perfect"
				end
				return "Normal"
			end
			local function ds()
				local du = e.Settings["Choice_Perfect_Normal_Custom"] or 1
				if du == 1 then
					return "Perfect"
				elseif du == 2 then
					return "Normal"
				end
				return dr("Auto Skill Check_Custom Perfect Chance %", "Custom Perfect Chance %", 24)
			end
			local function du(dw)
				if dw then
					local dA = e.Settings["Auto Skill Check_Scourge Mode"] or 2
					if dA == 1 then
						return ds()
					elseif dA == 2 then
						return "Perfect"
					elseif dA == 3 then
						return "Normal"
					else
						return dr("Auto Skill Check_Scourge Perfect Chance %", "Scourge Perfect Chance %", 50)
					end
				end
				return ds()
			end
			local dw = q.RenderStepped:Connect(function()
				if e._Unloaded then
					return
				end
				if aU(E) then
					return
				end
				local dA = e.Settings["Auto Skill Check_Enabled"]
				if dA == nil then
					dA = e.Settings["Auto Skill Check Engine_Enabled"]
				end
				if not dA then
					if dd then
						dq()
					end
					return
				end
				local dB, dC, dD, dE, dF, dG = db()
				if not dC or not dC.Visible then
					if dd then
						dq()
					end
					return
				end
				local dH = (dG and dG.Visible == _T) or (dF and dF.Visible == _T)
				local dI = (dE and dE.Visible == _T)
				if not dH and not dI then
					return
				end
				local dJ = 0
				local dK = _F
				if dH then
					local dL = (dG and dG.Visible and dG) or dF
					dJ = dL and dL.Rotation or 0
					dK = (dG and dG.Visible == _T)
				else
					dJ = dE and dE.Rotation or 0
				end
				local dL = (not dH) and cp()
				if dL and e.Settings["Auto Skill Check_During Kings Scourge"] == _F then
					if dd then
						dq()
					end
					return
				end
				local dM = dD.Rotation
				local dN = os.clock()
				local dO = di and _ma(dM - di) or 0
				local dP = (dO > 0.25)
				local dQ = _F
				if not dd then
					dQ = _T
				elseif _ma(dJ - dg) > 0.5 then
					dQ = _T
				elseif dH and dh ~= nil and dK ~= dh then
					dQ = _T
				elseif di and (dM < di - 35 or (di > 120 and dM < 45)) then
					dQ = _T
				elseif df and (dN - dj > 0.08) then
					local dR = (dM - dJ) % 360
					if dR < 85 or dR > 175 or ((dP or dm) and (dN - dj > 0.15)) then
						df = _F
						dl = _F
					end
				end
				if dQ then
					dd = _T
					df = _F
					dl = _F
					dp = dL
					dg = dJ
					dh = dH and dK or nil
					de = du(dL)
					cA()
				elseif dL ~= dp and not df then
					dp = dL
					de = du(dL)
				end
				dm = dP
				di = dM
				cB = dB
				cC = dC
				cD = dD
				cE = dE
				cF = dF
				cG = dG
				cH = dH
				cI = dJ
				if not df then
					local dR = (dM - dJ) % 360
					if dH then
						local dS = dK or (de == "Perfect")
						local dT = dS and 102.5 or 118.5
						local dU = dS and 115.8 or 138
						if (dR >= dT and dR <= dU) or (dS and not dK and dR > dU and dR <= 138) then
							df = _T
							dl = _F
							dj = dN
							dg = dJ
							_pc(cZ, _F)
						end
					elseif dL then
						if de == "Normal" then
							if dR >= 120 and dR <= 152 then
								df = _T
								dl = _F
								dj = dN
								dg = dJ
								_pc(cZ, _F)
							end
						elseif (dR >= 106 and dR <= 112) or (dR > 112 and dR <= 152) then
							df = _T
							dl = _F
							dj = dN
							dg = dJ
							_pc(cZ, _F)
						end
					else
						local dS = (de == "Perfect") and 104 or 120
						local dT = (de == "Perfect") and 115 or 154
						if (dR >= dS and dR <= dT) or (de == "Perfect" and dR > dT and dR <= 156) then
							df = _T
							dl = _F
							dj = dN
							dg = dJ
							_pc(cZ, _F)
						end
					end
				elseif not dl and not dH and not dL and dm and (dN - dj >= 0.025) and (dN - dj < 0.095) then
					local dR = (dM - dJ) % 360
					if dR >= 102 and dR <= 159 then
						dl = _T
						dj = dN
						_pc(cZ, _T)
					end
				end
			end)
			_tin(e.Connections, dw)
		end
		local function bX()
			local s = e.Settings["Master Switch_Enabled"]
			if s == nil then
				return _T
			end
			return s == _T
		end
		local function bY(bZ, b0)
			local v = e.Settings[bZ .. "_Custom Name"]
			if type(v) == "string" and v ~= "" then
				return v
			end
			return b0 or ""
		end
		local function bZ(v, b0)
			if _tf(v) == "Color3" then
				return v
			elseif type(v) == "table" and #v >= 3 then
				local r = _tn(v[1]) or 1
				local g = _tn(v[2]) or 1
				local b = _tn(v[3]) or 1
				if r > 1 or g > 1 or b > 1 then
					return _cr(r, g, b)
				else
					return _cn(r, g, b)
				end
			end
			return b0
		end
		local function b0(b1)
			local v = e.Settings[b1 .. "_Text Color_Color"]
			return bZ(v, _cr(255, 255, 255))
		end
		local function b1(b2)
			local v = e.Settings[b2 .. "_Text Stroke Color_Color"]
			return bZ(v, _cr(0, 0, 0))
		end
		local function b2(b3)
			local v = e.Settings[b3 .. "_Fill Color_Color"] or e.Settings[b3 .. "_Highlight Color_Color"]
			return bZ(v, _cr(255, 255, 255))
		end
		local function b3(b4)
			local v = e.Settings[b4 .. "_Fill Transparency"] or e.Settings[b4 .. "_Highlight Transparency"]
			if type(v) == "number" then
				return _mc(v / 100, 0, 1)
			end
			return 0.5
		end
		local function b4(b5)
			local v = e.Settings[b5 .. "_Outline Color_Color"]
			return bZ(v, _cr(255, 255, 255))
		end
		local function b5(b6)
			local v = e.Settings[b6 .. "_Outline Transparency"]
			if type(v) == "number" then
				return _mc(v / 100, 0, 1)
			end
			return 0.0
		end
		local b6 = b2
		local function b7(b8)
			return b3(b8) * 100
		end
		local function b8(b9, b_, ca, cb)
			if b9 == "White" then
				return _cr(255, 255, 255)
			elseif b9 == "Rainbow" then
				local ce = (tick() * 0.25) % 1
				return _C3.fromHSV(ce, 0.85, 1.0)
			elseif b9 == "Team" then
				if cb == "Killer" then
					return _cr(240, 240, 240)
				elseif cb == "Survivor" then
					return _cr(150, 150, 150)
				elseif cb == "Objective" then
					return _cr(200, 200, 200)
				else
					return _cr(180, 180, 180)
				end
			elseif b9 == "Fade" then
				local t = _mc((ca or 40) / 250, 0, 1)
				local r = _mf(255 - (t * 140) + 0.5)
				return _cr(r, r, r)
			end
			return b_ or _cr(255, 255, 255)
		end
		function e.InitEsp()
			local b9 = _iw("Folder")
			b9.Name = "KatalystEsp"
			b9.Parent = ad
			e.EspContainer = b9
			local b_ = {}
			e.TagPool = b_
			e.MapConnections = {}
			local ca = _iw("Folder", b9)
			ca.Name = "Tracers"
			local cb = {}
			local ce = _iw("Folder", b9)
			ce.Name = "VaultBoxes"
			local function cg(id)
				local t = cb[id]
				if not t then
					local f = _iw("Frame")
					f.Name = "Tracer_" .. _ts(id)
					f.AnchorPoint = _v2(0.5, 0.5)
					f.BorderSizePixel = 0
					f.BackgroundColor3 = _cr(255, 255, 255)
					f.BackgroundTransparency = 0.3
					f.ZIndex = 1
					f.Visible = _F
					f.Parent = ca
					cb[id] = f
					t = f
				end
				return t
			end
			local function cj(id)
				local cl = b_[id]
				if not cl then
					local co = _iw("TextLabel")
					co.Name = "Tag_" .. _ts(id)
					co.Size = _un(0, 240, 0, 50)
					co.AnchorPoint = _v2(0.5, 0.5)
					co.BackgroundTransparency = 1
					co.BorderSizePixel = 0
					co.Font = bj()
					co.TextSize = 10
					co.TextColor3 = _cr(255, 255, 255)
					co.TextStrokeColor3 = _cr(0, 0, 0)
					co.TextStrokeTransparency = 0.4
					co.RichText = _T
					co.Visible = _F
					co.ZIndex = 2
					co.Parent = b9
					local cp = nil
					_pc(function()
						cp = _iw("Highlight")
						cp.Name = "Highlight_" .. _ts(id)
						cp.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						cp.FillColor = _cr(255, 255, 255)
						cp.OutlineColor = _cr(255, 255, 255)
						cp.FillTransparency = 0.5
						cp.OutlineTransparency = 0.0
						cp.Enabled = _F
						cp.Parent = b9
					end)
					cl = {
						Label = co,
						Highlight = cp,
						Alpha = 0.0,
						TargetAlpha = 0.0,
						Adornee = nil,
						HighlightEnabled = _F,
						FillColor = _cr(255, 255, 255),
						FillTrans = 0.5,
						OutlineColor = _cr(255, 255, 255),
						OutlineTrans = 0.0,
						HighlightColor = _cr(255, 255, 255),
						HighlightTrans = 0.5,
						TextColor = _cr(255, 255, 255),
						TextStrokeColor = _cr(0, 0, 0),
						LastText = "",
						LastScreenX = -9999,
						LastScreenY = -9999,
						LastFont = nil,
						LastVisible = _F,
						LastHlEnabled = _F,
						LastHlAdornee = nil,
						LastFillColor = nil,
						LastOutlineColor = nil,
						LastFillTrans = -1,
						LastOutlineTrans = -1,
						LastTextTrans = -1,
						LastStrokeTrans = -1,
						LastTextColor = nil,
						LastStrokeColor = nil,
						FallbackBoxes = nil,
						FallbackParts = nil,
						LastFallbackVis = _F,
						IsVault = _F,
						CanUseHighlight = _T,
						LabelOnScreen = _T,
						HlAdornee = nil,
						Prefix = _smt(_ts(id), "^([A-Z]+)_") or "",
					}
					b_[id] = cl
				end
				return cl
			end
			aX = nil
			local cl = {}
			local co = _sm({}, { __mode = "k" })
			local cp = {}
			local cq = {}
			local cr = {}
			local cs = {}
			local cu = {}
			local cw = {}
			local cA = _sm({}, { __mode = "k" })
			local cB = _sm({}, { __mode = "k" })
			local cC = _sm({}, { __mode = "k" })
			local cD = 0
			local cE = {}
			local cF = {}
			local cG = {}
			e._CachedGenerators = cp
			e._CachedMap = nil
			local function cH(cI)
				if not cI then
					return _F
				end
				if _tf(cI) == "Instance" and cI:GetAttribute("FootstepVolume") ~= nil then
					return _T
				end
				if cI:FindFirstChild("FootstepVolume") then
					return _T
				end
				return _F
			end
			local cI = { "RepairProgress", "Progress", "ActivationProgress" }
			local cJ = { RepairProgress = _T, Progress = _T, ActivationProgress = _T }
			local cK = { "MaxRepairProgress", "MaxProgress" }
			local cL = { "PlayersRepairingCount", "RepairingCount" }
			local cM = { PlayersRepairingCount = _T, RepairingCount = _T }
			local cN = { "Value", "Progress", "RepairProgress" }
			local cO = { mode = "none" }
			local cP = _sm({}, { __mode = "k" })
			local cQ = _sm({}, { __mode = "k" })
			local cR = _sm({}, { __mode = "k" })
			local cS = _sm({}, { __mode = "k" })
			local cT = _sm({}, { __mode = "k" })
			local cU = _sm({}, { __mode = "k" })
			local function cV(cW, cX, cY, cZ, c0, c5)
				local c6 = cZ[cW]
				if c6 then
					if c6.mode == "attr" then
						local v = c6.inst:GetAttribute(c6.key)
						if v ~= nil then
							return v
						end
					elseif c6.mode == "value" then
						if c6.inst.Parent then
							return c6.inst.Value
						end
					elseif c6.mode == "attrchild" then
						if c6.inst.Parent then
							local v = c6.inst:GetAttribute(c6.key)
							if v ~= nil then
								return v
							end
						end
					elseif c6.mode == "none" then
						if (tick() - (c0[cW] or 0)) < 1.5 then
							return nil
						end
					end
				end
				for _, k in _ip(cX) do
					local v = cW:GetAttribute(k)
					if v ~= nil then
						cZ[cW] = { mode = "attr", inst = cW, key = k }
						return v
					end
				end
				for _, k in _ip(cX) do
					local c7 = cW:FindFirstChild(k)
					if c7 then
						if c7:IsA("ValueBase") then
							cZ[cW] = { mode = "value", inst = c7 }
							return c7.Value
						end
						for _, c8 in _ip(cN) do
							local av = c7:GetAttribute(c8)
							if av ~= nil then
								cZ[cW] = { mode = "attrchild", inst = c7, key = c8 }
								return av
							end
						end
					end
				end
				if c5 and cW:IsA("Model") then
					for _, c in _ip(cW:GetDescendants()) do
						if cY[c.Name] then
							if c:IsA("ValueBase") then
								cZ[cW] = { mode = "value", inst = c }
								return c.Value
							end
							for _, c7 in _ip(cN) do
								local av = c:GetAttribute(c7)
								if av ~= nil then
									cZ[cW] = { mode = "attrchild", inst = c, key = c7 }
									return av
								end
							end
						end
					end
				end
				cZ[cW] = cO
				c0[cW] = tick()
				return nil
			end
			local function cW(cX)
				if not cX then
					return 0
				end
				local cY = cV(cX, cI, cJ, cP, cQ, _T)
				if cY == nil then
					return 0
				end
				local cZ = _tn(cY)
				if not cZ then
					return 0
				end
				local c0 = cV(cX, cK, cJ, cR, cS, _F)
				local c5 = _tn(c0)
				if c5 and c5 > 0 then
					local c6 = cZ / c5
					return _mc(_mf(c6 * 100 + 0.5), 0, 100)
				end
				if cZ > 0 and cZ <= 1.01 then
					return _mc(_mf(cZ * 100 + 0.5), 0, 100)
				end
				if cZ > 1.01 then
					return _mc(_mf(cZ + 0.5), 0, 100)
				end
				return 0
			end
			local function cX(cY)
				if not cY then
					return _F, 0
				end
				local cZ = cY:GetAttribute("RepairProgress")
				if cZ ~= nil then
					local c0 = _tn(cZ)
					if c0 and c0 >= 100 then
						return _T, 100
					end
				end
				local c0 = cW(cY)
				return (c0 >= 100), c0
			end
			local function cY(cZ)
				if not cZ then
					return 0
				end
				local c0 = cV(cZ, cL, cM, cT, cU, _T)
				if c0 == nil then
					return 0
				end
				return _mx(_mf(_tn(c0) or 0), 0)
			end
			local cZ = _pc(function()
				return CollectionService:HasTag(workspace, "_probe")
			end)
			local c0 = {
				NoAuraCount = 0,
				Tier1Hl = {},
				Tier2Hl = {},
				GrantedHl = {},
				DeadTagIds = {},
				CompareDist = function(a, b)
					return (a.Distance or 9999) < (b.Distance or 9999)
				end,
			}
			local function c5(c6, c7)
				if not cZ or not c6 then
					return _F
				end
				return CollectionService:HasTag(c6, c7) == _T
			end
			local function c6(c7)
				local c8 = c7
				local c9 = 0
				while c8 and c8 ~= workspace and c8 ~= aX and c9 < 8 do
					local ln = _slw(c8.Name)
					if _sfi(ln, "pallet", 1, _T) or c5(c8, "pallet") then
						return _T
					end
					if
						c8:IsA("Model")
						and (G:GetPlayerFromCharacter(c8) ~= nil or c8:FindFirstChildOfClass("Humanoid") ~= nil)
					then
						return _T
					end
					c8 = c8.Parent
					c9 = c9 + 1
				end
				return _F
			end
			local function c7(c8)
				return c8 == "vaulttrigger"
					or c8 == "leapvaulttrigger"
					or c8 == "vaultpointinuse"
					or c8 == "vaultpoint"
					or c8 == "bottom"
					or c8 == "inviswall"
			end
			local function c8(c9)
				return _sfi(c9, "trigger", 1, _T) ~= nil
					or c9 == "inviswall"
					or c9 == "vaultpoint"
					or _sfi(c9, "spike", 1, _T) ~= nil
					or _sfi(c9, "block", 1, _T) ~= nil
					or _sfi(c9, "bamboozle", 1, _T) ~= nil
					or _sfi(c9, "entity", 1, _T) ~= nil
			end
			local function c9(c)
				if not c or not c.Parent or c == workspace or c == aX then
					return _F
				end
				if not (c:IsA("Model") or c:IsA("Folder") or c:IsA("BasePart")) then
					return _F
				end
				local ln = _slw(c.Name)
				local c_ = (ln == "window")
				local da = c_ or c5(c, "window")
				local db = c5(c, "vaultbox")
				if not da and not db then
					return _F
				end
				if c6(c) then
					return _F
				end
				if da then
					if
						c5(c, "window")
						or db
						or c:FindFirstChild("VaultTrigger")
						or c:FindFirstChild("LeapVaultTrigger")
						or c:FindFirstChild("VaultPointInUse")
						or c:FindFirstChild("VaultPoint", _T)
						or (c:FindFirstChild("Bottom") and c:FindFirstChild("inviswall"))
					then
						return _T
					end
				elseif db then
					return _T
				end
				return _F
			end
			local function c_(da)
				if not da or not da.Parent or da == workspace or da == aX then
					return nil
				end
				local ln = _slw(da.Name)
				local db = (ln == "window") or c7(ln) or c5(da, "window") or c5(da, "vaultbox") or c5(da, "VaultPoint")
				if not db then
					return nil
				end
				if c6(da) then
					return nil
				end
				if c9(da) then
					if da:IsA("BasePart") and da.Parent and da.Parent ~= workspace and da.Parent ~= aX then
						local p = da.Parent
						if _slw(p.Name) == "window" or c5(p, "window") then
							return p
						end
					end
					return da
				end
				local p1 = da.Parent
				if c9(p1) then
					return p1
				end
				local p2 = p1 and p1.Parent
				if c9(p2) then
					return p2
				end
				if (ln == "vaulttrigger" or ln == "leapvaulttrigger") and da:IsA("BasePart") then
					if p1 and (p1 == aX or p1 == workspace) then
						return da
					elseif
						p1
						and p1 ~= aX
						and p1 ~= workspace
						and (p1:IsA("Model") or p1:IsA("Folder"))
						and (p1:FindFirstChild("Bottom") or p1:FindFirstChild("inviswall"))
						and #p1:GetChildren() <= 40
					then
						return p1
					end
					return da
				end
				return nil
			end
			local function da(vl)
				if not vl or not vl.Parent or cw[vl] then
					return
				end
				if c6(vl) then
					return
				end
				cw[vl] = _T
				_tin(cu, vl)
				if not cA[vl] then
					cA[vl] = _T
					_tin(
						cl,
						vl.DescendantAdded:Connect(function()
							cB[vl] = nil
						end)
					)
					_tin(
						cl,
						vl.DescendantRemoving:Connect(function()
							cB[vl] = nil
						end)
					)
				end
			end
			local function db(vl)
				if not vl then
					return
				end
				cB[vl] = nil
				if cw[vl] then
					cw[vl] = nil
					for i = #cu, 1, -1 do
						if cu[i] == vl then
							_trm(cu, i)
							break
						end
					end
				end
			end
			local function dd(vl)
				local id = cC[vl]
				if not id then
					cD = cD + 1
					id = cD
					cC[vl] = id
				end
				return id
			end
			local function de(vl)
				local df = cB[vl]
				if df then
					return df
				end
				local dg = {}
				local dh = {}
				local di = nil
				local dj = nil
				local dl = nil
				local dm = nil
				local function dp(p)
					if not p:IsA("BasePart") then
						return
					end
					if not dm then
						dm = p
					end
					local ln = _slw(p.Name)
					if ln == "bottom" then
						if not di then
							di = p
						end
						_tin(dg, 1, p)
						return
					elseif ln == "inviswall" then
						if not dj then
							dj = p
						end
						return
					elseif ln == "vaulttrigger" or ln == "leapvaulttrigger" or ln == "vaultpointinuse" then
						if not dl then
							dl = p
						end
						return
					end
					if not c8(ln) then
						_tin(dg, p)
					end
				end
				if vl:IsA("BasePart") then
					dp(vl)
				end
				for _, d in _ip(vl:GetDescendants()) do
					if d:IsA("BasePart") then
						dp(d)
					elseif d:IsA("Highlight") then
						_tin(dh, d)
					end
				end
				local dq = {}
				if #dg > 0 then
					for i = 1, _mn(#dg, 6) do
						_tin(dq, dg[i])
					end
				elseif di then
					_tin(dq, di)
				elseif dj then
					_tin(dq, dj)
				elseif dl then
					_tin(dq, dl)
				elseif dm then
					_tin(dq, dm)
				end
				local dr = di or dg[1] or dl or dj or dm
				df = { bottomPart = di, visibleParts = dg, fallbackParts = dq, childHighlights = dh, posPart = dr }
				cB[vl] = df
				return df
			end
			local function df(dg)
				if not dg or not dg.FallbackBoxes or not dg.LastFallbackVis then
					return
				end
				for i = 1, #dg.FallbackBoxes do
					local dh = dg.FallbackBoxes[i]
					if dh then
						dh.Visible = _F
						dh.Adornee = nil
					end
				end
				dg.LastFallbackVis = _F
			end
			local function dg(dh, di, dj, dl, dm, dp)
				if not di or not dh.FallbackParts or #dh.FallbackParts == 0 then
					df(dh)
					return
				end
				local dq = dh.FallbackBoxes
				if not dq then
					dq = {}
					dh.FallbackBoxes = dq
				end
				local dr = dj
				local ds = dm
				if dm >= 0.96 and dp < 0.96 then
					dr = dl
					ds = dp
				end
				ds = _mc(ds, 0, 1)
				local du = 0
				local dw = _mn(#dh.FallbackParts, 6)
				for i = 1, dw do
					local dA = dh.FallbackParts[i]
					if dA and dA.Parent and dA:IsA("BasePart") then
						du = du + 1
						local dB = dq[du]
						if not dB then
							dB = _iw("BoxHandleAdornment")
							dB.Name = "VaultBox_" .. _ts(du)
							dB.AlwaysOnTop = _T
							dB.ZIndex = 2
							dB.Visible = _F
							dB.Parent = ce
							dq[du] = dB
						end
						if dB.Adornee ~= dA then
							dB.Adornee = dA
						end
						if dB.Size ~= dA.Size then
							dB.Size = dA.Size
						end
						if dB.Color3 ~= dr then
							dB.Color3 = dr
						end
						if _ma(dB.Transparency - ds) > 0.02 or dh.Alpha == 1.0 then
							dB.Transparency = ds
						end
						if not dB.Visible then
							dB.Visible = _T
						end
					end
				end
				for i = du + 1, #dq do
					local dA = dq[i]
					if dA and dA.Visible then
						dA.Visible = _F
						dA.Adornee = nil
					end
				end
				dh.LastFallbackVis = du > 0
			end
			c0.GetObjId = dd
			c0.GetVisualInfo = de
			c0.HideBoxes = df
			c0.ApplyBoxes = dg
			c0.ExtHlSet = {}
			c0.ExtActiveList = {}
			c0.ExtActiveCount = 0
			c0.ExtHlDirty = _T
			c0.SuppressedChildHls = _sm({}, { __mode = "k" })
			c0.PersistentExtHls = _sm({}, { __mode = "k" })
			c0.HlEnable = {}
			do
				local dh = {}
				local di = _sm({}, { __mode = "k" })
				local function dj(hl)
					local dl = c0.ExtHlSet[hl]
					if dl then
						for i = 1, #dl do
							_pc(function()
								dl[i]:Disconnect()
							end)
						end
						c0.ExtHlSet[hl] = nil
						c0.ExtHlDirty = _T
					end
				end
				local function dl(dm)
					if not dm or not dm:IsA("Highlight") then
						return
					end
					if b9 and dm:IsDescendantOf(b9) then
						return
					end
					if c0.ExtHlSet[dm] then
						return
					end
					local dp = dm:GetPropertyChangedSignal("Enabled"):Connect(function()
						c0.ExtHlDirty = _T
					end)
					local dq = dm:GetPropertyChangedSignal("Adornee"):Connect(function()
						c0.ExtHlDirty = _T
					end)
					local dr = dm.AncestryChanged:Connect(function()
						if not dm.Parent or (b9 and dm:IsDescendantOf(b9)) then
							dj(dm)
						else
							c0.ExtHlDirty = _T
						end
					end)
					c0.ExtHlSet[dm] = { dp, dq, dr }
					c0.ExtHlDirty = _T
				end
				local function dm(dp)
					if not dp or di[dp] then
						return
					end
					di[dp] = _T
					for _, d in _ip(dp:GetDescendants()) do
						if d:IsA("Highlight") then
							dl(d)
						end
					end
					_tin(dh, dp.DescendantAdded:Connect(dl))
					_tin(
						dh,
						dp.DescendantRemoving:Connect(function(d)
							if c0.ExtHlSet[d] then
								dj(d)
							end
						end)
					)
				end
				function c0.RefreshExtHl()
					if not c0.ExtHlDirty then
						return
					end
					local dp = c0.ExtActiveList
					table.clear(dp)
					local n = 0
					for hl in _pr(c0.ExtHlSet) do
						if not hl or not hl.Parent or (b9 and hl:IsDescendantOf(b9)) then
							dj(hl)
						elseif hl.Enabled == _T then
							n = n + 1
							dp[n] = hl
						end
					end
					c0.ExtActiveCount = n
					c0.ExtHlDirty = _F
				end
				function c0.HasConflictingExtHighlight(vl)
					local dp = c0.ExtActiveCount or 0
					if dp == 0 or not vl then
						return _F
					end
					local dq = c0.ExtActiveList
					for i = 1, dp do
						local hl = dq[i]
						if hl and hl.Parent and hl.Enabled == _T then
							local dr = hl:IsDescendantOf(vl)
							if (not dr) or c0.PersistentExtHls[hl] then
								local ds = hl.Adornee
								if not ds then
									ds = hl.Parent
								end
								if ds and ds ~= workspace and ds ~= aX then
									if ds == vl or ds:IsDescendantOf(vl) then
										return _T
									elseif vl:IsDescendantOf(ds) and (ds:IsA("Model") or ds:IsA("BasePart")) then
										return _T
									end
								end
							end
						end
					end
					return _F
				end
				dm(workspace)
				local pg = E and E:FindFirstChildOfClass("PlayerGui")
				if pg then
					dm(pg)
				elseif E then
					_tin(
						dh,
						E.ChildAdded:Connect(function(ch)
							if ch and ch:IsA("PlayerGui") then
								dm(ch)
							end
						end)
					)
				end
				local dp = b9.AncestryChanged:Connect(function()
					if not b9.Parent then
						for i = 1, #dh do
							_pc(function()
								dh[i]:Disconnect()
							end)
						end
						table.clear(dh)
						for hl in _pr(c0.ExtHlSet) do
							dj(hl)
						end
					end
				end)
				_tin(dh, dp)
				for i = 1, #dh do
					_tin(e.Connections, dh[i])
				end
			end
			local function dh(di)
				if not di or not di.Parent then
					return
				end
				local dj = di.Name
				local dl = _slw(dj)
				if di:IsA("Model") and dj == "Generator" then
					if not co[di] then
						co[di] = _T
						local dm = di:GetAttributeChangedSignal("RepairProgress"):Connect(function()
							if di.Parent and bh(di) then
								if not _tfd(cp, di) then
									_tin(cp, di)
								end
							else
								for i = #cp, 1, -1 do
									if cp[i] == di then
										_trm(cp, i)
										break
									end
								end
							end
						end)
						_tin(cl, dm)
					end
					if bh(di) and not _tfd(cp, di) then
						_tin(cp, di)
					end
				end
				if dj == "ExitLever" then
					if not _tfd(cq, di) then
						_tin(cq, di)
					end
				end
				local dm = _F
				local dp = di.Parent and _slw(di.Parent.Name) or ""
				local dq = di:FindFirstChild("hitbox") or di:FindFirstChild("Hitbox") or di:FindFirstChild("HitBox")
				if dp == "pallets" then
					if dq or dj == "Newpallet" or dl == "newpallet" or di:IsA("Model") then
						dm = _T
					end
				elseif dq and (dj == "Newpallet" or dl == "newpallet" or _sfi(dl, "pallet", 1, _T)) then
					if not _sfi(dl, "crate", 1, _T) then
						dm = _T
					end
				elseif (dj == "hitbox" or dl == "hitbox") and di.Parent and di.Parent:IsA("Model") then
					local dr = di.Parent
					local ds = _slw(dr.Name)
					local du = dr.Parent and _slw(dr.Parent.Name) or ""
					if du == "pallets" or _sfi(ds, "pallet", 1, _T) then
						if not _sfi(ds, "crate", 1, _T) then
							if not _tfd(cr, dr) then
								_tin(cr, dr)
							end
						end
					end
				end
				if dm and not _sfi(dl, "crate", 1, _T) then
					if not _tfd(cr, di) then
						_tin(cr, di)
					end
				end
				if dj == "Hook" and (di:FindFirstChild("HookPoint") or di:IsA("Model")) then
					if not _tfd(cs, di) then
						_tin(cs, di)
					end
				end
				local dr = c_(di)
				if dr then
					da(dr)
				end
				local ds = _F
				if di.Parent and (di.Parent.Name == "Pumpkins" or _slw(di.Parent.Name) == "pumpkins") then
					ds = _T
				elseif _sfi(dl, "pumpkin") then
					ds = _T
				elseif dj == "Pumpkins" or dl == "pumpkins" then
					for _, du in _ip(di:GetChildren()) do
						dh(du)
					end
				end
				if ds and not (dj == "Pumpkins" or dl == "pumpkins") then
					if not _tfd(cF, di) then
						_tin(cF, di)
					end
				end
				local du = _F
				if cH(di) then
					du = _T
				elseif _sfi(dl, "^scp") or _sfi(dl, "zombie") then
					du = _T
				end
				if du and (di:IsA("Model") or di:IsA("BasePart") or di:IsA("Folder")) then
					if not _tfd(cE, di) then
						_tin(cE, di)
					end
				end
				local dw = _F
				_pc(function()
					if CollectionService:HasTag(di, "BearTrap") then
						dw = _T
					end
				end)
				if not dw then
					if dj == "BearTrap" or dl == "beartrap" or _sfi(dl, "beartrap") then
						dw = _T
					elseif di:GetAttribute("Armed") ~= nil or di:GetAttribute("Triggered") ~= nil then
						dw = _T
					end
				end
				if dw and (di:IsA("Model") or di:IsA("BasePart")) then
					local dA = di.Parent
					if
						not (
							dA and (
								dA.Name == "BearTrap"
								or _sfi(_slw(dA.Name), "beartrap")
								or dA:GetAttribute("Armed") ~= nil
							)
						)
					then
						if not _tfd(cG, di) then
							_tin(cG, di)
						end
					end
				end
			end
			local function di(dj)
				for i = #cp, 1, -1 do
					if cp[i] == dj then
						_trm(cp, i)
						break
					end
				end
				for i = #cq, 1, -1 do
					if cq[i] == dj then
						_trm(cq, i)
						break
					end
				end
				for i = #cr, 1, -1 do
					if cr[i] == dj then
						_trm(cr, i)
						break
					end
				end
				for i = #cs, 1, -1 do
					if cs[i] == dj then
						_trm(cs, i)
						break
					end
				end
				db(dj)
				for i = #cE, 1, -1 do
					if cE[i] == dj then
						_trm(cE, i)
						break
					end
				end
				for i = #cF, 1, -1 do
					if cF[i] == dj then
						_trm(cF, i)
						break
					end
				end
				for i = #cG, 1, -1 do
					if cG[i] == dj then
						_trm(cG, i)
						break
					end
				end
			end
			local function dj()
				for _, c in _ip(cl) do
					_pc(function()
						c:Disconnect()
					end)
				end
				cl = {}
				e.MapConnections = cl
				table.clear(co)
				cp = {}
				cq = {}
				cr = {}
				cs = {}
				cu = {}
				cw = {}
				table.clear(cA)
				table.clear(cB)
				cE = {}
				cF = {}
				cG = {}
				e._CachedGenerators = cp
				aX = nil
				e._CachedMap = nil
				local function dl(dm)
					if not dm then
						return
					end
					dh(dm)
					for _, dp in _ip(dm:GetDescendants()) do
						dh(dp)
					end
				end
				_pc(function()
					for _, bt in _ip(CollectionService:GetTagged("BearTrap")) do
						dh(bt)
					end
				end)
				local function dm(ch)
					if not ch then
						return _F
					end
					local dp = ch.Name
					return (ch:IsA("Model") and dp == "Generator")
						or dp == "Generator"
						or dp == "generator"
						or dp == "Generators"
						or dp == "generators"
						or dp == "newGenerators"
						or dp == "newgenerators"
						or dp == "NewGenerators"
						or dp == "Pumpkins"
						or dp == "pumpkins"
						or dp == "BearTraps"
						or dp == "beartraps"
						or dp == "BearTrap"
				end
				for _, dp in _ip(workspace:GetChildren()) do
					if dm(dp) then
						dl(dp)
						_tin(cl, dp.DescendantAdded:Connect(dh))
						_tin(cl, dp.DescendantRemoving:Connect(di))
					elseif
						dp.Name == "BearTrap"
						or _sfi(_slw(dp.Name), "beartrap")
						or dp:GetAttribute("Armed") ~= nil
					then
						dh(dp)
					end
				end
				local dp = workspace.ChildAdded:Connect(function(ch)
					if not ch then
						return
					end
					local dq = ch.Name
					if dq == "Map" or dq == "CurrentMap" or dq == "map" then
						task.defer(dj)
					elseif dm(ch) then
						dl(ch)
						_tin(cl, ch.DescendantAdded:Connect(dh))
						_tin(cl, ch.DescendantRemoving:Connect(di))
					end
				end)
				local dq = workspace.ChildRemoved:Connect(function(ch)
					if not ch then
						return
					end
					if ch == aX then
						task.defer(dj)
					elseif dm(ch) then
						di(ch)
						for _, dr in _ip(ch:GetDescendants()) do
							di(dr)
						end
					end
				end)
				_tin(cl, dp)
				_tin(cl, dq)
				local dr = workspace:FindFirstChild("Map")
					or workspace:FindFirstChild("CurrentMap")
					or workspace:FindFirstChild("map")
				if dr then
					aX = dr
					e._CachedMap = dr
					dl(dr)
					local ds = dr.DescendantAdded:Connect(dh)
					local du = dr.DescendantRemoving:Connect(di)
					_tin(cl, ds)
					_tin(cl, du)
				end
				_pc(function()
					local ds = CollectionService:GetInstanceAddedSignal("BearTrap"):Connect(dh)
					local du = CollectionService:GetInstanceRemovedSignal("BearTrap"):Connect(di)
					_tin(cl, ds)
					_tin(cl, du)
				end)
				_pc(function()
					local ds = { "vaultbox", "window", "VaultPoint" }
					for _, du in _ip(ds) do
						for _, dw in _ip(CollectionService:GetTagged(du)) do
							dh(dw)
						end
						local dw = CollectionService:GetInstanceAddedSignal(du):Connect(dh)
						local dA = CollectionService:GetInstanceRemovedSignal(du):Connect(function(dB)
							if cw[dB] and not c9(dB) then
								db(dB)
							end
						end)
						_tin(cl, dw)
						_tin(cl, dA)
					end
					c0.NoAuraCount = #CollectionService:GetTagged("NoAura")
					local du = CollectionService:GetInstanceAddedSignal("NoAura"):Connect(function()
						c0.NoAuraCount = #CollectionService:GetTagged("NoAura")
					end)
					local dw = CollectionService:GetInstanceRemovedSignal("NoAura"):Connect(function()
						c0.NoAuraCount = #CollectionService:GetTagged("NoAura")
					end)
					_tin(cl, du)
					_tin(cl, dw)
				end)
				e.MapConnections = cl
			end
			dj()
			local dl = {}
			local dm = {}
			local dp = {}
			local dq = {}
			local dr = {}
			local ds = {}
			local du = {}
			local dw = {}
			local dA = { SurvBots = {}, KillerBots = {} }
			do
				local dB = dA.SurvBots
				local dC = dA.KillerBots
				local dD = {}
				local dE = {}
				local dF = _sm({}, { __mode = "k" })
				local dG = 0
				local dH = _T
				local dI = 0
				local dJ = {}
				local dK = _sm({}, { __mode = "k" })
				function dA.GetId(dL)
					local id = dF[dL]
					if not id then
						dG = dG + 1
						id = _ts(dG)
						dF[dL] = id
					end
					return id
				end
				function dA.GetDisplayName(dL)
					if not dL then
						return "Bot"
					end
					local dM = dL:FindFirstChildOfClass("Humanoid")
					local dn = dM and dM.DisplayName
					if type(dn) == "string" and dn ~= "" then
						return dn
					end
					local dN = dL:GetAttribute("DisplayName")
					if type(dN) == "string" and dN ~= "" then
						return dN
					end
					return dL.Name
				end
				local function dL(dM)
					if not dM or not dM:IsA("Model") then
						return _F
					end
					if
						dM:GetAttribute("Role") == "Killer"
						or dM:GetAttribute("IsKiller") == _T
						or dM:GetAttribute("Killer") == _T
					then
						return _T
					end
					local dN = dM:GetAttribute("MorphedKiller")
					if
						(dN ~= nil and dN ~= _F)
						or dM:FindFirstChild("MorphedKiller") ~= nil
						or dM:FindFirstChild("KillerScript") ~= nil
						or dM:FindFirstChild("KillerRoot") ~= nil
					then
						return _T
					end
					if c5(dM, "Killer") or c5(dM, "KillerBot") then
						return _T
					end
					return _F
				end
				local function dM(dN, dO, dP)
					if not dN or not dN.Parent or not dN:IsA("Model") then
						return _F
					end
					if not dN:IsDescendantOf(workspace) then
						return _F
					end
					local dQ = workspace:FindFirstChild("Lobby")
					if dQ and (dN == dQ or dN:IsDescendantOf(dQ)) then
						return _F
					end
					if E and dN == E.Character then
						return _F
					end
					if G:GetPlayerFromCharacter(dN) ~= nil then
						return _F
					end
					local dR = dL(dN)
					if dO then
						if not dR then
							return _F
						end
					else
						if dR then
							return _F
						end
						if dP then
							local dS = (dN:GetAttribute("RoundBot") == _T)
								or (dN:GetAttribute("BotId") ~= nil)
								or (dN:GetAttribute("BotNetId") ~= nil)
								or (dN:GetAttribute("PlayingRound") == _T)
								or c5(dN, "PlayingRound")
								or (dN:FindFirstChild("BotAnimate") ~= nil)
								or (dN:FindFirstChild("SurvivorScript") ~= nil)
								or (dN:FindFirstChild("SurvivorRoot") ~= nil)
							if not dS then
								return _F
							end
						end
					end
					if
						dN:GetAttribute("IsDead") == _T
						or dN:GetAttribute("Dead") == _T
						or dN:GetAttribute("Escaped") == _T
					then
						return _F
					end
					local dS = dN:FindFirstChildOfClass("Humanoid")
					if dS and dS.Health <= 0 then
						return _F
					end
					if not dS and not dO and not c5(dN, "SurvivorBot") then
						return _F
					end
					return _T
				end
				local function dN()
					table.clear(dB)
					table.clear(dC)
					for k in _pr(dD) do
						dD[k] = nil
					end
					for k in _pr(dE) do
						dE[k] = nil
					end
					_pc(function()
						for _, dO in _ip(CollectionService:GetTagged("SurvivorBot")) do
							if not dD[dO] and dM(dO, _F, _F) then
								dD[dO] = _T
								dB[#dB + 1] = dO
							end
						end
					end)
					_pc(function()
						for _, dO in _ip(CollectionService:GetTagged("Survivor")) do
							if not dD[dO] and dM(dO, _F, _T) then
								dD[dO] = _T
								dB[#dB + 1] = dO
							end
						end
					end)
					_pc(function()
						for _, dO in _ip(CollectionService:GetTagged("Killer")) do
							if not dE[dO] and dM(dO, _T, _F) then
								dE[dO] = _T
								dC[#dC + 1] = dO
							end
						end
					end)
					_pc(function()
						for _, dO in _ip(CollectionService:GetTagged("KillerBot")) do
							if not dE[dO] and dM(dO, _T, _F) then
								dE[dO] = _T
								dC[#dC + 1] = dO
							end
						end
					end)
					local dO = workspace:FindFirstChild("Killers")
					if dO then
						if not dK[dO] then
							dK[dO] = _T
							local dP = dO.ChildAdded:Connect(function()
								dH = _T
							end)
							local dQ = dO.ChildRemoved:Connect(function()
								dH = _T
							end)
							dJ[#dJ + 1] = dP
							dJ[#dJ + 1] = dQ
							_tin(e.Connections, dP)
							_tin(e.Connections, dQ)
						end
						for _, ch in _ip(dO:GetChildren()) do
							if not dE[ch] and dM(ch, _T, _F) then
								dE[ch] = _T
								dC[#dC + 1] = ch
							end
						end
					end
				end
				local function dO()
					dH = _T
				end
				local dP = { "SurvivorBot", "Survivor", "Killer", "KillerBot" }
				_pc(function()
					for _, dQ in _ip(dP) do
						local dR = CollectionService:GetInstanceAddedSignal(dQ):Connect(dO)
						local dS = CollectionService:GetInstanceRemovedSignal(dQ):Connect(dO)
						dJ[#dJ + 1] = dR
						dJ[#dJ + 1] = dS
					end
				end)
				local dQ = G.PlayerRemoving:Connect(function()
					dH = _T
					_tkd(0.25, dO)
					_tkd(1.0, dO)
				end)
				dJ[#dJ + 1] = dQ
				local dR = b9.AncestryChanged:Connect(function()
					if not b9.Parent then
						for i = 1, #dJ do
							_pc(function()
								dJ[i]:Disconnect()
							end)
						end
						table.clear(dJ)
					end
				end)
				dJ[#dJ + 1] = dR
				for i = 1, #dJ do
					_tin(e.Connections, dJ[i])
				end
				function dA.SyncIfNeeded(dS)
					if dH or (dS - dI) >= 1.0 then
						dH = _F
						dI = dS
						dN()
					end
				end
			end
			local function dB(t)
				for k in _pr(t) do
					t[k] = nil
				end
			end
			local dC = 0
			_pc(function()
				q:UnbindFromRenderStep("Katalyst_EspRender")
			end)
			q:BindToRenderStep("Katalyst_EspRender", Enum.RenderPriority.Camera.Value + 15, function(dt)
				if e._Unloaded or e._Teleporting then
					return
				end
				J = workspace.CurrentCamera or J
				if not J then
					return
				end
				local dD = tick()
				if dD - dC > 2.0 then
					dC = dD
					local dE = workspace:FindFirstChild("Map")
						or workspace:FindFirstChild("CurrentMap")
						or workspace:FindFirstChild("map")
					if dE ~= aX then
						dj()
					end
				end
				local dE = bX()
				if not dE then
					for _, t in _pr(cb) do
						if t.Visible then
							t.Visible = _F
						end
					end
					local dF = _T
					for dG, dH in _pr(b_) do
						if dH.Alpha > 0.005 then
							dF = _F
							dH.TargetAlpha = 0.0
							dH.Alpha = dH.Alpha + (0.0 - dH.Alpha) * _mc(dt * 14, 0, 1)
							if dH.Alpha > 0.01 then
								if not dH.LastVisible then
									dH.Label.Visible = _T
									dH.LastVisible = _T
								end
								dH.Label.TextTransparency = 1 - dH.Alpha
								dH.Label.TextStrokeTransparency = 1 - (dH.Alpha * 0.7)
							else
								if dH.LastVisible then
									dH.Label.Visible = _F
									dH.LastVisible = _F
								end
								if dH.Highlight and dH.LastHlEnabled then
									dH.Highlight.Enabled = _F
									dH.Highlight.Adornee = nil
									dH.LastHlEnabled = _F
									dH.LastHlAdornee = nil
								end
								c0.HideBoxes(dH)
								dH.Alpha = 0.0
							end
						else
							if dH.Alpha ~= 0.0 then
								dH.Alpha = 0.0
							end
							if dH.LastVisible then
								dH.Label.Visible = _F
								dH.LastVisible = _F
							end
							if dH.Highlight and dH.LastHlEnabled then
								dH.Highlight.Enabled = _F
								dH.Highlight.Adornee = nil
								dH.LastHlEnabled = _F
								dH.LastHlAdornee = nil
							end
							c0.HideBoxes(dH)
						end
					end
					return
				end
				local dF = J and J.CFrame or _cf()
				local dG = dF.Position
				local dH = dF.LookVector
				dA.SyncIfNeeded(dD)
				dB(dl)
				local dI = dl
				local dJ = bj()
				local dK = e.Settings["Killer ESP_Enabled"] == _T
				if dK then
					local dL = be("Killer ESP", "View Distance")
					local dM = be("Killer ESP", "View Killer")
					local dN = be("Killer ESP", "View Name")
					local dO = be("Killer ESP", "Highlight Silhouette")
					local dP = b2("Killer ESP")
					local dQ = b3("Killer ESP")
					local dR = b4("Killer ESP")
					local dS = b5("Killer ESP")
					local dT = b0("Killer ESP")
					local dU = b1("Killer ESP")
					local dV = dN and bY("Killer ESP", "Killer") or ""
					local function dW(id, dX, dY)
						if not dX or dw[dX] then
							return
						end
						local dZ = bi(dX)
						if not dZ then
							return
						end
						dw[dX] = _T
						dI[id] = _T
						local d0 = cj(id)
						d0.IsTempBot = dY == _T
						local d1 = dZ - dG
						local d2 = d1.X * dH.X + d1.Y * dH.Y + d1.Z * dH.Z
						local d3 = d1.X * d1.X + d1.Y * d1.Y + d1.Z * d1.Z
						d0.Adornee = dX
						d0.HighlightEnabled = dO
						d0.FillColor = dP
						d0.FillTrans = dQ
						d0.OutlineColor = dR
						d0.OutlineTrans = dS
						d0.HighlightColor = dP
						d0.HighlightTrans = dQ
						d0.TextColor = dT
						d0.TextStrokeColor = dU
						d0.TeamType = "Killer"
						if d2 > 0 and d3 > 1 and d3 <= 12250000 then
							local d4, d5 = J:WorldToViewportPoint(dZ + _vn(0, 1.5, 0))
							if d5 then
								local d6 = _mq(d3)
								d0.Distance = d6
								d0.TargetAlpha = 1.0
								if d0.LastScreenX ~= d4.X or d0.LastScreenY ~= d4.Y then
									d0.Label.Position = _un(0, d4.X, 0, d4.Y)
									d0.LastScreenX = d4.X
									d0.LastScreenY = d4.Y
								end
								if d0.LastFont ~= dJ then
									d0.Label.Font = dJ
									d0.LastFont = dJ
								end
								local d7 = dM and a5(dX) or nil
								local d8 = ""
								if dN then
									d8 = (dM and d7) and ("[" .. dV .. ": " .. d7 .. "]") or ("[" .. dV .. "]")
								elseif dM and d7 then
									d8 = "[" .. d7 .. "]"
								end
								local d9 = dL and ("[" .. _ts(_mf(d6 * 0.28)) .. "m]") or ""
								local d_ = d8
								if d9 ~= "" then
									d_ = (d_ ~= "") and (d_ .. "\n" .. d9) or d9
								end
								if d0.LastText ~= d_ then
									d0.Label.Text = d_
									d0.LastText = d_
								end
							else
								d0.TargetAlpha = 0.0
							end
						else
							d0.TargetAlpha = 0.0
						end
					end
					dB(dw)
					for _, p in _ip(G:GetPlayers()) do
						if aU(p) and p ~= E then
							local dX = p.Character or workspace:FindFirstChild(p.Name)
							dW("K_" .. p.Name, dX, _F)
						end
					end
					for _, dX in _ip(dA.KillerBots) do
						if dX and dX.Parent and not dw[dX] then
							local dY = dX:FindFirstChildOfClass("Humanoid")
							if not dY or dY.Health > 0 then
								dW("K_BOT_" .. dA.GetId(dX), dX, _T)
							end
						end
					end
				end
				local dL = e.Settings["Survivor ESP_Enabled"] == _T
				local dM = be("Survivor ESP", "Health State Colors")
				local dN = bZ(e.Settings["Survivor ESP_Healthy Color_Color"], _cr(110, 235, 140))
				local dO = bZ(e.Settings["Survivor ESP_Injured Color_Color"], _cr(255, 110, 95))
				if dL then
					local dP = be("Survivor ESP", "View Distance")
					local dQ = be("Survivor ESP", "Hooks")
					local dR = be("Survivor ESP", "View State")
					local dS = be("Survivor ESP", "View Item")
					local dT = be("Survivor ESP", "View Survivor Elo")
					local dU = be("Survivor ESP", "View Killer Elo")
					local dV = be("Survivor ESP", "Highlight Silhouette")
					local dW = b2("Survivor ESP")
					local dX = b3("Survivor ESP")
					local dY = b4("Survivor ESP")
					local dZ = b5("Survivor ESP")
					local d0 = b0("Survivor ESP")
					local d1 = b1("Survivor ESP")
					local d2 = bY("Survivor ESP", "Survivor")
					local function d3(id, d4, d5, d6)
						if not d4 or dw[d4] then
							return
						end
						local d7 = bi(d4)
						if not d7 then
							return
						end
						dw[d4] = _T
						dI[id] = _T
						local d8 = cj(id)
						d8.IsTempBot = (d6 == nil)
						local d9 = d7 - dG
						local d_ = d9.X * dH.X + d9.Y * dH.Y + d9.Z * dH.Z
						local ea = d9.X * d9.X + d9.Y * d9.Y + d9.Z * d9.Z
						local eb = (dM or dR) and a6(d4) or nil
						local ec = dW
						local ed = dY
						local ee = d0
						if dM then
							local ef = (eb == "Healed") and dN or dO
							ec = ef
							ed = ef
							ee = ef
						end
						d8.Adornee = d4
						d8.HighlightEnabled = dV
						d8.FillColor = ec
						d8.FillTrans = dX
						d8.OutlineColor = ed
						d8.OutlineTrans = dZ
						d8.HighlightColor = ec
						d8.HighlightTrans = dX
						d8.TextColor = ee
						d8.TextStrokeColor = d1
						d8.TeamType = "Survivor"
						if d_ > 0 and ea > 1 and ea <= 12250000 then
							local ef, eg = J:WorldToViewportPoint(d7 + _vn(0, 1.5, 0))
							if eg then
								local eh = _mq(ea)
								d8.Distance = eh
								d8.TargetAlpha = 1.0
								if d8.LastScreenX ~= ef.X or d8.LastScreenY ~= ef.Y then
									d8.Label.Position = _un(0, ef.X, 0, ef.Y)
									d8.LastScreenX = ef.X
									d8.LastScreenY = ef.Y
								end
								if d8.LastFont ~= dJ then
									d8.Label.Font = dJ
									d8.LastFont = dJ
								end
								local ei = dR and (" [" .. (eb or a6(d4)) .. "]") or ""
								local ej = d5
								if d2 ~= "Survivor" then
									ej = d2 .. " (" .. d5 .. ")"
								end
								local ek = ej .. ei
								local s1 = 0
								if dP then
									s1 = s1 + 1
									dq[s1] = "[" .. _ts(_mf(eh * 0.28)) .. "m]"
								end
								if dQ then
									s1 = s1 + 1
									dq[s1] = "Hooks: " .. a7(d4)
								end
								if dS then
									s1 = s1 + 1
									dq[s1] = "Item: " .. a8(d6, d4)
								end
								local s2 = 0
								if d6 then
									if dT then
										s2 = s2 + 1
										dr[s2] = "Surv: " .. a9(d6)
									end
									if dU then
										s2 = s2 + 1
										dr[s2] = "Kill: " .. a_(d6)
									end
								end
								local el = ek
								if s1 > 0 then
									el = el .. "\n" .. _tcc(dq, "  ", 1, s1)
								end
								if s2 > 0 then
									el = el .. "\nElo: " .. _tcc(dr, " | ", 1, s2)
								end
								if d8.LastText ~= el then
									d8.Label.Text = el
									d8.LastText = el
								end
							else
								d8.TargetAlpha = 0.0
							end
						else
							d8.TargetAlpha = 0.0
						end
					end
					dB(dw)
					for _, p in _ip(G:GetPlayers()) do
						if p ~= E and not aU(p) then
							local d4 = p.Character or workspace:FindFirstChild(p.Name)
							d3("S_" .. p.Name, d4, p.DisplayName, p)
						end
					end
					for _, d4 in _ip(dA.SurvBots) do
						if d4 and d4.Parent and not dw[d4] and G:GetPlayerFromCharacter(d4) == nil then
							local d5 = d4:FindFirstChildOfClass("Humanoid")
							if not d5 or d5.Health > 0 then
								d3("S_BOT_" .. dA.GetId(d4), d4, dA.GetDisplayName(d4) .. " [BOT]", nil)
							end
						end
					end
				end
				local dP = e.Settings["Me ESP_Enabled"]
				if dP and E then
					local dQ = be("Me ESP", "Highlight Silhouette")
					local dR = be("Me ESP", "View Role & State")
					local dS = b2("Me ESP")
					local dT = b3("Me ESP")
					local dU = b4("Me ESP")
					local dV = b5("Me ESP")
					local dW = b0("Me ESP")
					local dX = b1("Me ESP")
					local dY = bY("Me ESP", "Me")
					local dZ = E.Character or workspace:FindFirstChild(E.Name)
					local d0 = bi(dZ)
					if d0 then
						local id = "ME_LocalPlayer"
						dI[id] = _T
						local d1 = cj(id)
						local d2 = d0 - dG
						local d3 = d2.X * dH.X + d2.Y * dH.Y + d2.Z * dH.Z
						local d4 = d2.X * d2.X + d2.Y * d2.Y + d2.Z * d2.Z
						d1.Adornee = dZ
						d1.HighlightEnabled = dQ
						d1.FillColor = dS
						d1.FillTrans = dT
						d1.OutlineColor = dU
						d1.OutlineTrans = dV
						d1.HighlightColor = dS
						d1.HighlightTrans = dT
						d1.TextColor = dW
						d1.TextStrokeColor = dX
						d1.TeamType = aU(E) and "Killer" or "Survivor"
						if d3 > 0 and d4 <= 12250000 then
							local d5, d6 = J:WorldToViewportPoint(d0 + _vn(0, 1.5, 0))
							if d6 then
								local d7 = _mq(d4)
								d1.Distance = d7
								d1.TargetAlpha = 1.0
								if d1.LastScreenX ~= d5.X or d1.LastScreenY ~= d5.Y then
									d1.Label.Position = _un(0, d5.X, 0, d5.Y)
									d1.LastScreenX = d5.X
									d1.LastScreenY = d5.Y
								end
								if d1.LastFont ~= dJ then
									d1.Label.Font = dJ
									d1.LastFont = dJ
								end
								local d8 = (dY and dY ~= "") and dY or "Me"
								local d9 = ""
								if dR then
									local d_ = aU(E) and "Killer" or "Survivor"
									local ea = a6(dZ)
									d9 = "[" .. d8 .. " - " .. d_ .. " | " .. ea .. "]"
								else
									d9 = "[" .. d8 .. "]"
								end
								if d1.LastText ~= d9 then
									d1.Label.Text = d9
									d1.LastText = d9
								end
							else
								d1.TargetAlpha = 0.0
							end
						else
							d1.TargetAlpha = 0.0
						end
					end
				end
				local dQ = e.Settings["Generator ESP_Enabled"] == _T
				local dR = be("Generator ESP", "View Completed Generators") == _T
				if dQ then
					local dS = be("Generator ESP", "View Name")
					local dT = be("Generator ESP", "View Progress")
					local dU = be("Generator ESP", "View Repairing Count")
					local dV = be("Generator ESP", "View Distance")
					local dW = be("Generator ESP", "Highlight Silhouette")
					local dX = b2("Generator ESP")
					local dY = b3("Generator ESP")
					local dZ = b4("Generator ESP")
					local d0 = b5("Generator ESP")
					local d1 = b0("Generator ESP")
					local d2 = b1("Generator ESP")
					local d3 = dS and bY("Generator ESP", "Generator") or ""
					for i, d4 in _ip(cp) do
						if d4 and d4.Parent then
							local d5, d6 = _F, nil
							if not dR then
								d5, d6 = cX(d4)
							end
							if not d5 then
								local d7 = bi(d4)
								if d7 then
									local id = "G_" .. _ts(i)
									dI[id] = _T
									local d8 = cj(id)
									local d9 = d7 - dG
									local d_ = d9.X * dH.X + d9.Y * dH.Y + d9.Z * dH.Z
									local ea = d9.X * d9.X + d9.Y * d9.Y + d9.Z * d9.Z
									d8.Adornee = d4
									d8.HighlightEnabled = dW
									d8.FillColor = dX
									d8.FillTrans = dY
									d8.OutlineColor = dZ
									d8.OutlineTrans = d0
									d8.HighlightColor = dX
									d8.HighlightTrans = dY
									d8.TextColor = d1
									d8.TextStrokeColor = d2
									d8.TeamType = "Objective"
									if d_ > 0 and ea <= 12250000 then
										local eb, ec = J:WorldToViewportPoint(d7 + _vn(0, 2, 0))
										if ec then
											local ed = _mq(ea)
											d8.Distance = ed
											d8.TargetAlpha = 1.0
											if d8.LastScreenX ~= eb.X or d8.LastScreenY ~= eb.Y then
												d8.Label.Position = _un(0, eb.X, 0, eb.Y)
												d8.LastScreenX = eb.X
												d8.LastScreenY = eb.Y
											end
											if d8.LastFont ~= dJ then
												d8.Label.Font = dJ
												d8.LastFont = dJ
											end
											local ee = d6 or cW(d4)
											local ef = cY(d4)
											local eg = ""
											if dS then
												eg = dT and ("[" .. d3 .. "] " .. _ts(ee) .. "%") or ("[" .. d3 .. "]")
											elseif dT then
												eg = _ts(ee) .. "%"
											end
											local dc = 0
											if dV then
												dc = dc + 1
												ds[dc] = "[" .. _ts(_mf(ed * 0.28)) .. "m]"
											end
											if dU and ef > 0 then
												dc = dc + 1
												ds[dc] = "Repairing: " .. _ts(ef)
											end
											local eh = eg
											if dc > 0 then
												local ei = _tcc(ds, "  ", 1, dc)
												eh = (eh ~= "") and (eh .. "\n" .. ei) or ei
											end
											if d8.LastText ~= eh then
												d8.Label.Text = eh
												d8.LastText = eh
											end
										else
											d8.TargetAlpha = 0.0
										end
									else
										d8.TargetAlpha = 0.0
									end
								end
							end
						end
					end
				end
				local dS = e.Settings["Exit Gate ESP_Enabled"] == _T
				if dS then
					local dT = be("Exit Gate ESP", "View Name")
					local dU = be("Exit Gate ESP", "View Progress")
					local dV = be("Exit Gate ESP", "View Distance")
					local dW = be("Exit Gate ESP", "Highlight Silhouette")
					local dX = b2("Exit Gate ESP")
					local dY = b3("Exit Gate ESP")
					local dZ = b4("Exit Gate ESP")
					local d0 = b5("Exit Gate ESP")
					local d1 = b0("Exit Gate ESP")
					local d2 = b1("Exit Gate ESP")
					local d3 = dT and bY("Exit Gate ESP", "Exit Gate") or ""
					for i, d4 in _ip(cq) do
						if d4 and d4.Parent then
							local d5 = bi(d4)
							if d5 then
								local id = "EG_" .. _ts(i)
								dI[id] = _T
								local d6 = cj(id)
								local d7 = d5 - dG
								local d8 = d7.X * dH.X + d7.Y * dH.Y + d7.Z * dH.Z
								local d9 = d7.X * d7.X + d7.Y * d7.Y + d7.Z * d7.Z
								d6.Adornee = d4
								d6.HighlightEnabled = dW
								d6.FillColor = dX
								d6.FillTrans = dY
								d6.OutlineColor = dZ
								d6.OutlineTrans = d0
								d6.HighlightColor = dX
								d6.HighlightTrans = dY
								d6.TextColor = d1
								d6.TextStrokeColor = d2
								d6.TeamType = "Objective"
								local d_ = d4:FindFirstChild("Main")
								if d_ then
									local ea = d_:FindFirstChildOfClass("Highlight")
									if ea and ea ~= d6.Highlight then
										ea.Enabled = _F
									end
								end
								local ea = d4:FindFirstChildOfClass("Highlight")
								if ea and ea ~= d6.Highlight then
									ea.Enabled = _F
								end
								if d8 > 0 and d9 <= 12250000 then
									local eb, ec = J:WorldToViewportPoint(d5 + _vn(0, 1.2, 0))
									if ec then
										local ed = _mq(d9)
										d6.Distance = ed
										d6.TargetAlpha = 1.0
										if d6.LastScreenX ~= eb.X or d6.LastScreenY ~= eb.Y then
											d6.Label.Position = _un(0, eb.X, 0, eb.Y)
											d6.LastScreenX = eb.X
											d6.LastScreenY = eb.Y
										end
										if d6.LastFont ~= dJ then
											d6.Label.Font = dJ
											d6.LastFont = dJ
										end
										local ee = (d_ and d_:FindFirstChild("ActivationProgress"))
											or d4:FindFirstChild("ActivationProgress")
										local ef = _mf(_tn(ee and (ee.Value or ee)) or 0)
										local eg = ""
										if dT then
											local dc = 0
											if dV then
												dc = dc + 1
												ds[dc] = "[" .. _ts(_mf(ed * 0.28)) .. "m]"
											end
											if dU and ef > 0 then
												dc = dc + 1
												ds[dc] = "Progress: " .. _ts(ef) .. "%"
											end
											eg = "[" .. d3 .. "]"
											if dc > 0 then
												eg = eg .. "\n" .. _tcc(ds, "  ", 1, dc)
											end
										else
											local eh = dU and (_ts(ef) .. "%") or ""
											local dc = 0
											if dV then
												dc = dc + 1
												ds[dc] = "[" .. _ts(_mf(ed * 0.28)) .. "m]"
											end
											eg = eh
											if dc > 0 then
												local ei = _tcc(ds, "  ", 1, dc)
												eg = (eg ~= "") and (eg .. "\n" .. ei) or ei
											end
										end
										if d6.LastText ~= eg then
											d6.Label.Text = eg
											d6.LastText = eg
										end
									else
										d6.TargetAlpha = 0.0
									end
								else
									d6.TargetAlpha = 0.0
								end
							end
						end
					end
				end
				local dT = e.Settings["Pallet ESP_Enabled"] == _T
				if dT then
					local dU = be("Pallet ESP", "View Distance")
					local dV = be("Pallet ESP", "Highlight Silhouette")
					local dW = b2("Pallet ESP")
					local dX = b3("Pallet ESP")
					local dY = b4("Pallet ESP")
					local dZ = b5("Pallet ESP")
					local d0 = b0("Pallet ESP")
					local d1 = b1("Pallet ESP")
					local d2 = bY("Pallet ESP", "Pallet")
					for i, d3 in _ip(cr) do
						if d3 and d3.Parent then
							local d4 = bi(d3)
							if d4 then
								local id = "P_" .. _ts(i)
								dI[id] = _T
								local d5 = cj(id)
								local d6 = d4 - dG
								local d7 = d6.X * dH.X + d6.Y * dH.Y + d6.Z * dH.Z
								local d8 = d6.X * d6.X + d6.Y * d6.Y + d6.Z * d6.Z
								d5.Adornee = d3
								d5.HighlightEnabled = dV
								d5.FillColor = dW
								d5.FillTrans = dX
								d5.OutlineColor = dY
								d5.OutlineTrans = dZ
								d5.HighlightColor = dW
								d5.HighlightTrans = dX
								d5.TextColor = d0
								d5.TextStrokeColor = d1
								d5.TeamType = "World"
								if d7 > 0 and d8 <= 250000 then
									local d9, d_ = J:WorldToViewportPoint(d4 + _vn(0, 1, 0))
									if d_ then
										local ea = _mq(d8)
										d5.Distance = ea
										d5.TargetAlpha = 1.0
										if d5.LastScreenX ~= d9.X or d5.LastScreenY ~= d9.Y then
											d5.Label.Position = _un(0, d9.X, 0, d9.Y)
											d5.LastScreenX = d9.X
											d5.LastScreenY = d9.Y
										end
										if d5.LastFont ~= dJ then
											d5.Label.Font = dJ
											d5.LastFont = dJ
										end
										local eb = dU and (" [" .. _ts(_mf(ea * 0.28)) .. "m]") or ""
										local ec = "[" .. d2 .. "]" .. eb
										if d5.LastText ~= ec then
											d5.Label.Text = ec
											d5.LastText = ec
										end
									else
										d5.TargetAlpha = 0.0
									end
								else
									d5.TargetAlpha = 0.0
								end
							end
						end
					end
				end
				local dU = e.Settings["Hook ESP_Enabled"] == _T
				if dU then
					local dV = be("Hook ESP", "View Distance")
					local dW = be("Hook ESP", "Highlight Silhouette")
					local dX = b2("Hook ESP")
					local dY = b3("Hook ESP")
					local dZ = b4("Hook ESP")
					local d0 = b5("Hook ESP")
					local d1 = b0("Hook ESP")
					local d2 = b1("Hook ESP")
					local d3 = bY("Hook ESP", "Hook")
					for i, hk in _ip(cs) do
						if hk and hk.Parent then
							local d4 = bi(hk)
							if d4 then
								local id = "H_" .. _ts(i)
								dI[id] = _T
								local d5 = cj(id)
								local d6 = d4 - dG
								local d7 = d6.X * dH.X + d6.Y * dH.Y + d6.Z * dH.Z
								local d8 = d6.X * d6.X + d6.Y * d6.Y + d6.Z * d6.Z
								d5.Adornee = hk
								d5.HighlightEnabled = dW
								d5.FillColor = dX
								d5.FillTrans = dY
								d5.OutlineColor = dZ
								d5.OutlineTrans = d0
								d5.HighlightColor = dX
								d5.HighlightTrans = dY
								d5.TextColor = d1
								d5.TextStrokeColor = d2
								d5.TeamType = "World"
								if d7 > 0 and d8 <= 250000 then
									local d9, d_ = J:WorldToViewportPoint(d4 + _vn(0, 2, 0))
									if d_ then
										local ea = _mq(d8)
										d5.Distance = ea
										d5.TargetAlpha = 1.0
										if d5.LastScreenX ~= d9.X or d5.LastScreenY ~= d9.Y then
											d5.Label.Position = _un(0, d9.X, 0, d9.Y)
											d5.LastScreenX = d9.X
											d5.LastScreenY = d9.Y
										end
										if d5.LastFont ~= dJ then
											d5.Label.Font = dJ
											d5.LastFont = dJ
										end
										local eb = dV and (" [" .. _ts(_mf(ea * 0.28)) .. "m]") or ""
										local ec = "[" .. d3 .. "]" .. eb
										if d5.LastText ~= ec then
											d5.Label.Text = ec
											d5.LastText = ec
										end
									else
										d5.TargetAlpha = 0.0
									end
								else
									d5.TargetAlpha = 0.0
								end
							end
						end
					end
				end
				local dV = e.Settings["Vaults ESP_Enabled"] == _T
				if dV then
					c0.RefreshExtHl()
					local dW = be("Vaults ESP", "View Distance")
					local dX = be("Vaults ESP", "Highlight Silhouette")
					local dY = b2("Vaults ESP")
					local dZ = b3("Vaults ESP")
					local d0 = b4("Vaults ESP")
					local d1 = b5("Vaults ESP")
					local d2 = b0("Vaults ESP")
					local d3 = b1("Vaults ESP")
					local d4 = bY("Vaults ESP", "Vault")
					for _, vl in _ip(cu) do
						if vl and vl.Parent then
							local d5 = c0.GetVisualInfo(vl)
							local d6 = d5.posPart
							local d7 = (d6 and d6.Parent and d6.Position) or bi(vl)
							if d7 then
								local id = "V_" .. _ts(c0.GetObjId(vl))
								dI[id] = _T
								local d8 = cj(id)
								local d9 = d7 - dG
								local d_ = d9.X * dH.X + d9.Y * dH.Y + d9.Z * dH.Z
								local ea = d9.X * d9.X + d9.Y * d9.Y + d9.Z * d9.Z
								local eb = nil
								local ec = 0
								for k = 1, #d5.visibleParts do
									local vp = d5.visibleParts[k]
									if vp and vp.Parent and vp.Transparency < 0.85 and vp.Size.Magnitude > 0.25 then
										ec = ec + 1
										if not eb then
											eb = vp
										end
									end
								end
								d8.IsVault = _T
								d8.Adornee = vl
								d8.FallbackParts = d5.fallbackParts
								if dX and d5.childHighlights then
									for k = 1, #d5.childHighlights do
										local ed = d5.childHighlights[k]
										if ed and ed.Parent and ed ~= d8.Highlight and ed.Enabled then
											if c0.SuppressedChildHls[ed] then
												c0.PersistentExtHls[ed] = _T
											else
												c0.SuppressedChildHls[ed] = _T
												ed.Enabled = _F
												c0.ExtHlDirty = _T
											end
										end
									end
								end
								if c0.HasConflictingExtHighlight(vl) then
									d8.CanUseHighlight = _F
									d8.HlAdornee = nil
								elseif vl:IsA("Model") or vl:IsA("BasePart") then
									if eb then
										d8.CanUseHighlight = _T
										d8.HlAdornee = vl
									else
										d8.CanUseHighlight = _F
										d8.HlAdornee = nil
									end
								else
									if ec == 1 and eb then
										d8.CanUseHighlight = _T
										d8.HlAdornee = eb
									else
										d8.CanUseHighlight = _F
										d8.HlAdornee = nil
									end
								end
								d8.HighlightEnabled = dX
								d8.FillColor = dY
								d8.FillTrans = dZ
								d8.OutlineColor = d0
								d8.OutlineTrans = d1
								d8.HighlightColor = dY
								d8.HighlightTrans = dZ
								d8.TextColor = d2
								d8.TextStrokeColor = d3
								d8.TeamType = "World"
								if ea <= 250000 then
									local ed, ee = J:WorldToViewportPoint(d7 + _vn(0, 1, 0))
									local ef = (d_ > 0 and ee == _T)
									if ef or ea <= 3600 then
										local eg = _mq(ea)
										d8.Distance = eg
										d8.TargetAlpha = 1.0
										d8.LabelOnScreen = ef
										if ef then
											if d8.LastScreenX ~= ed.X or d8.LastScreenY ~= ed.Y then
												d8.Label.Position = _un(0, ed.X, 0, ed.Y)
												d8.LastScreenX = ed.X
												d8.LastScreenY = ed.Y
											end
											if d8.LastFont ~= dJ then
												d8.Label.Font = dJ
												d8.LastFont = dJ
											end
											local eh = dW and (" [" .. _ts(_mf(eg * 0.28)) .. "m]") or ""
											local ei = "[" .. d4 .. "]" .. eh
											if d8.LastText ~= ei then
												d8.Label.Text = ei
												d8.LastText = ei
											end
										end
									else
										d8.LabelOnScreen = _F
										d8.TargetAlpha = 0.0
									end
								else
									d8.LabelOnScreen = _F
									d8.TargetAlpha = 0.0
								end
							end
						end
					end
				end
				local dW = e.Settings["Zombie ESP_Enabled"] == _T
				if dW then
					local dX = be("Zombie ESP", "View Distance")
					local dY = be("Zombie ESP", "Highlight Silhouette")
					local dZ = b2("Zombie ESP")
					local d0 = b3("Zombie ESP")
					local d1 = b4("Zombie ESP")
					local d2 = b5("Zombie ESP")
					local d3 = b0("Zombie ESP")
					local d4 = b1("Zombie ESP")
					local d5 = bY("Zombie ESP", "Zombie")
					for i, d6 in _ip(cE) do
						if d6 and d6.Parent then
							if cH(d6) then
								local d7 = bi(d6)
								if d7 then
									local id = "ZB_" .. _ts(i)
									dI[id] = _T
									local d8 = cj(id)
									local d9 = d7 - dG
									local d_ = d9.X * dH.X + d9.Y * dH.Y + d9.Z * dH.Z
									local ea = d9.X * d9.X + d9.Y * d9.Y + d9.Z * d9.Z
									d8.Adornee = d6
									d8.HighlightEnabled = dY
									d8.FillColor = dZ
									d8.FillTrans = d0
									d8.OutlineColor = d1
									d8.OutlineTrans = d2
									d8.HighlightColor = dZ
									d8.HighlightTrans = d0
									d8.TextColor = d3
									d8.TextStrokeColor = d4
									d8.TeamType = "World"
									if d_ > 0 and ea <= 250000 then
										local eb, ec = J:WorldToViewportPoint(d7 + _vn(0, 1.5, 0))
										if ec then
											local ed = _mq(ea)
											d8.Distance = ed
											d8.TargetAlpha = 1.0
											if d8.LastScreenX ~= eb.X or d8.LastScreenY ~= eb.Y then
												d8.Label.Position = _un(0, eb.X, 0, eb.Y)
												d8.LastScreenX = eb.X
												d8.LastScreenY = eb.Y
											end
											if d8.LastFont ~= dJ then
												d8.Label.Font = dJ
												d8.LastFont = dJ
											end
											local ee = dX and (" [" .. _ts(_mf(ed * 0.28)) .. "m]") or ""
											local ef = "[" .. d5 .. "]" .. ee
											if d8.LastText ~= ef then
												d8.Label.Text = ef
												d8.LastText = ef
											end
										else
											d8.TargetAlpha = 0.0
										end
									else
										d8.TargetAlpha = 0.0
									end
								end
							end
						end
					end
				end
				local dX = e.Settings["Pumpkin ESP_Enabled"] == _T
				if dX then
					local dY = be("Pumpkin ESP", "View Distance")
					local dZ = be("Pumpkin ESP", "Highlight Silhouette")
					local d0 = b2("Pumpkin ESP")
					local d1 = b3("Pumpkin ESP")
					local d2 = b4("Pumpkin ESP")
					local d3 = b5("Pumpkin ESP")
					local d4 = b0("Pumpkin ESP")
					local d5 = b1("Pumpkin ESP")
					local d6 = bY("Pumpkin ESP", "Pumpkin")
					for i, d7 in _ip(cF) do
						if d7 and d7.Parent then
							local d8 = bi(d7)
							if d8 then
								local id = "PK_" .. _ts(i)
								dI[id] = _T
								local d9 = cj(id)
								local d_ = d8 - dG
								local ea = d_.X * dH.X + d_.Y * dH.Y + d_.Z * dH.Z
								local eb = d_.X * d_.X + d_.Y * d_.Y + d_.Z * d_.Z
								d9.Adornee = d7
								d9.HighlightEnabled = dZ
								d9.FillColor = d0
								d9.FillTrans = d1
								d9.OutlineColor = d2
								d9.OutlineTrans = d3
								d9.HighlightColor = d0
								d9.HighlightTrans = d1
								d9.TextColor = d4
								d9.TextStrokeColor = d5
								d9.TeamType = "World"
								if ea > 0 and eb <= 250000 then
									local ec, ed = J:WorldToViewportPoint(d8 + _vn(0, 1, 0))
									if ed then
										local ee = _mq(eb)
										d9.Distance = ee
										d9.TargetAlpha = 1.0
										if d9.LastScreenX ~= ec.X or d9.LastScreenY ~= ec.Y then
											d9.Label.Position = _un(0, ec.X, 0, ec.Y)
											d9.LastScreenX = ec.X
											d9.LastScreenY = ec.Y
										end
										if d9.LastFont ~= dJ then
											d9.Label.Font = dJ
											d9.LastFont = dJ
										end
										local ef = dY and (" [" .. _ts(_mf(ee * 0.28)) .. "m]") or ""
										local eg = "[" .. d6 .. "]" .. ef
										if d9.LastText ~= eg then
											d9.Label.Text = eg
											d9.LastText = eg
										end
									else
										d9.TargetAlpha = 0.0
									end
								else
									d9.TargetAlpha = 0.0
								end
							end
						end
					end
				end
				local dY = e.Settings["Bear Trap ESP_Enabled"] == _T
				if dY then
					local dZ = be("Bear Trap ESP", "View Distance")
					local d0 = be("Bear Trap ESP", "View Armed State")
					local d1 = be("Bear Trap ESP", "Highlight Silhouette")
					local d2 = b2("Bear Trap ESP")
					local d3 = b3("Bear Trap ESP")
					local d4 = b4("Bear Trap ESP")
					local d5 = b5("Bear Trap ESP")
					local d6 = b0("Bear Trap ESP")
					local d7 = b1("Bear Trap ESP")
					local d8 = bY("Bear Trap ESP", "Bear Trap")
					for i, d9 in _ip(cG) do
						if d9 and d9.Parent then
							local d_ = bi(d9)
							if d_ then
								local id = "BT_" .. _ts(i)
								dI[id] = _T
								local ea = cj(id)
								local eb = d_ - dG
								local ec = eb.X * dH.X + eb.Y * dH.Y + eb.Z * dH.Z
								local ed = eb.X * eb.X + eb.Y * eb.Y + eb.Z * eb.Z
								ea.Adornee = d9
								ea.HighlightEnabled = d1
								ea.FillColor = d2
								ea.FillTrans = d3
								ea.OutlineColor = d4
								ea.OutlineTrans = d5
								ea.HighlightColor = d2
								ea.HighlightTrans = d3
								ea.TextColor = d6
								ea.TextStrokeColor = d7
								ea.TeamType = "World"
								if ec > 0 and ed <= 250000 then
									local ee, ef = J:WorldToViewportPoint(d_ + _vn(0, 0.8, 0))
									if ef then
										local eg = _mq(ed)
										ea.Distance = eg
										ea.TargetAlpha = 1.0
										if ea.LastScreenX ~= ee.X or ea.LastScreenY ~= ee.Y then
											ea.Label.Position = _un(0, ee.X, 0, ee.Y)
											ea.LastScreenX = ee.X
											ea.LastScreenY = ee.Y
										end
										if ea.LastFont ~= dJ then
											ea.Label.Font = dJ
											ea.LastFont = dJ
										end
										local eh = ""
										if d0 then
											local ei = d9:GetAttribute("Triggered") == _T
											local ej = d9:GetAttribute("Armed")
											if ei then
												eh = " [TRIGGERED]"
											elseif ej == _T then
												eh = " [ARMED]"
											elseif ej == _F then
												eh = " [DISARMED]"
											end
										end
										local ei = dZ and (" [" .. _ts(_mf(eg * 0.28)) .. "m]") or ""
										local ej = "[" .. d8 .. "]" .. eh .. ei
										if ea.LastText ~= ej then
											ea.Label.Text = ej
											ea.LastText = ej
										end
									else
										ea.TargetAlpha = 0.0
									end
								else
									ea.TargetAlpha = 0.0
								end
							end
						end
					end
				end
				local dZ = e.Settings["Tracers_Enabled"] == _T
				dB(dm)
				local d0 = dm
				if dZ then
					local d1 = e.Settings["Tracers_Origin"] or 1
					local d2 = e.Settings["Tracers_Filter"] or e.Settings["Tracers_Target"] or 1
					if type(d2) == "string" then
						if d2 == "Killer" then
							d2 = 2
						elseif d2 == "Survivors" then
							d2 = 3
						elseif d2 == "Objectives" then
							d2 = 4
						else
							d2 = 1
						end
					end
					local d3 = _tn(e.Settings["Tracers_Tracer Thickness"]) or 1
					local d4 = (_tn(e.Settings["Tracers_Tracer Transparency"]) or 30) / 100
					local d5 = bZ(
						e.Settings["Tracers_Tracer Color_Color"] or e.Settings["Tracers_Fill Color_Color"],
						_cr(255, 255, 255)
					)
					local d6 = be("Tracers", "Team Adaptive Colors")
					local d7 = J.ViewportSize
					local x1, y1 = d7.X * 0.5, d7.Y
					if d1 == 2 then
						x1, y1 = d7.X * 0.5, d7.Y * 0.5
					elseif d1 == 3 then
						local d8 = z:GetMouseLocation()
						x1, y1 = d8.X, d8.Y
					elseif d1 == 4 then
						x1, y1 = d7.X * 0.5, 0
					end
					local d8 = 0
					local function d9(d_, ea, eb)
						d8 = d8 + 1
						local ec = dp[d8]
						if not ec then
							ec = {}
							dp[d8] = ec
						end
						ec.Id = d_
						ec.Pos = ea
						ec.Color = eb
					end
					if d2 == 1 or d2 == 2 or d2 == 3 then
						dB(dw)
						for _, p in _ip(G:GetPlayers()) do
							if p ~= E then
								local d_ = aU(p)
								local ea = _F
								if d2 == 1 then
									ea = _T
								elseif d2 == 2 and d_ then
									ea = _T
								elseif d2 == 3 and not d_ then
									ea = _T
								end
								if ea then
									local eb = p.Character or workspace:FindFirstChild(p.Name)
									local ec = bi(eb)
									if ec then
										dw[eb] = _T
										local c = d5
										if d6 then
											if d_ then
												c = _cr(240, 240, 240)
											elseif dM then
												local ed = a6(eb)
												c = (ed == "Healed") and dN or dO
											else
												c = _cr(160, 160, 160)
											end
										end
										d9("P_" .. p.Name, ec, c)
									end
								end
							end
						end
						if d2 == 1 or d2 == 2 then
							for _, d_ in _ip(dA.KillerBots) do
								if d_ and d_.Parent and not dw[d_] then
									local ea = d_:FindFirstChildOfClass("Humanoid")
									if not ea or ea.Health > 0 then
										local eb = bi(d_)
										if eb then
											dw[d_] = _T
											local c = d6 and _cr(240, 240, 240) or d5
											d9("KB_" .. dA.GetId(d_), eb, c)
										end
									end
								end
							end
						end
						if d2 == 1 or d2 == 3 then
							for _, d_ in _ip(dA.SurvBots) do
								if d_ and d_.Parent and not dw[d_] and G:GetPlayerFromCharacter(d_) == nil then
									local ea = d_:FindFirstChildOfClass("Humanoid")
									if not ea or ea.Health > 0 then
										local eb = bi(d_)
										if eb then
											dw[d_] = _T
											local c = d5
											if d6 then
												if dM then
													local ec = a6(d_)
													c = (ec == "Healed") and dN or dO
												else
													c = _cr(160, 160, 160)
												end
											end
											d9("SB_" .. dA.GetId(d_), eb, c)
										end
									end
								end
							end
						end
					end
					if d2 == 4 then
						for i, d_ in _ip(cp) do
							if d_ and d_.Parent and (dR or not cX(d_)) then
								local ea = bi(d_)
								if ea then
									d9("G_" .. i, ea, d6 and _cr(210, 210, 210) or d5)
								end
							end
						end
						for i, d_ in _ip(cq) do
							local ea = bi(d_)
							if ea then
								d9("EG_" .. i, ea, d6 and _cr(210, 210, 210) or d5)
							end
						end
					end
					for d_ = 1, d8 do
						local ea = dp[d_]
						local eb = ea.Pos - dG
						local ec = eb.X * dH.X + eb.Y * dH.Y + eb.Z * dH.Z
						if ec > 0 then
							local ed, ee = J:WorldToViewportPoint(ea.Pos)
							if ee and ed.Z > 0 then
								d0[ea.Id] = _T
								local ef = cg(ea.Id)
								local dx = ed.X - x1
								local dy = ed.Y - y1
								local eg = _mq(dx * dx + dy * dy)
								local eh = math.deg(math.atan2(dy, dx))
								ef.Size = _un(0, eg, 0, d3)
								ef.Position = _un(0, (x1 + ed.X) * 0.5, 0, (y1 + ed.Y) * 0.5)
								ef.Rotation = eh
								ef.BackgroundColor3 = ea.Color
								ef.BackgroundTransparency = d4
								if not ef.Visible then
									ef.Visible = _T
								end
							end
						end
					end
				end
				for d1, d2 in _pr(cb) do
					if not d0[d1] and d2.Visible then
						d2.Visible = _F
					end
				end
				local d1 = (e.Settings["Master Switch_Hide Text"] == _T)
					or (e.Settings["ESP Text Font_Hide Text"] == _T)
				du.K = d1 or (be("Killer ESP", "Hide Text") == _T)
				du.S = d1 or (be("Survivor ESP", "Hide Text") == _T)
				du.ME = d1 or (be("Me ESP", "Hide Text") == _T)
				du.G = d1 or (be("Generator ESP", "Hide Text") == _T)
				du.EG = d1 or (be("Exit Gate ESP", "Hide Text") == _T)
				du.P = d1 or (be("Pallet ESP", "Hide Text") == _T)
				du.H = d1 or (be("Hook ESP", "Hide Text") == _T)
				du.V = d1 or (be("Vaults ESP", "Hide Text") == _T)
				du.ZB = d1 or (be("Zombie ESP", "Hide Text") == _T)
				du.PK = d1 or (be("Pumpkin ESP", "Hide Text") == _T)
				du.BT = d1 or (be("Bear Trap ESP", "Hide Text") == _T)
				local d2 = c0.Tier1Hl
				local d3 = c0.Tier2Hl
				local d4 = c0.GrantedHl
				local d5 = c0.DeadTagIds
				table.clear(d2)
				table.clear(d3)
				dB(d4)
				table.clear(d5)
				for d6, d7 in _pr(b_) do
					if not dI[d6] then
						d7.TargetAlpha = 0.0
					end
					if d7.Alpha > 0.005 or d7.TargetAlpha > 0.005 then
						d7.Alpha = d7.Alpha + (d7.TargetAlpha - d7.Alpha) * _mc(dt * 14, 0, 1)
						if d7.TargetAlpha == 1.0 and d7.Alpha > 0.95 then
							d7.Alpha = 1.0
						elseif d7.TargetAlpha == 0.0 and d7.Alpha < 0.05 then
							d7.Alpha = 0.0
						end
						if d7.Alpha > 0.01 then
							local d8 = d7.Prefix
							local d9 = d1 or (d7.LabelOnScreen == _F) or (d8 ~= "" and du[d8] == _T)
							if d9 then
								if d7.LastVisible then
									d7.Label.Visible = _F
									d7.LastVisible = _F
								end
							else
								if not d7.LastVisible then
									d7.Label.Visible = _T
									d7.LastVisible = _T
								end
								local d_ = d7.TextColor or _cr(255, 255, 255)
								if d7.LastTextColor ~= d_ then
									d7.Label.TextColor3 = d_
									d7.LastTextColor = d_
								end
								local ea = d7.TextStrokeColor or _cr(0, 0, 0)
								if d7.LastStrokeColor ~= ea then
									d7.Label.TextStrokeColor3 = ea
									d7.LastStrokeColor = ea
								end
								local eb = 1 - d7.Alpha
								if _ma(d7.LastTextTrans - eb) > 0.015 or d7.Alpha == 1.0 then
									d7.Label.TextTransparency = eb
									d7.LastTextTrans = eb
								end
								local ec = 1 - (d7.Alpha * 0.7)
								if _ma(d7.LastStrokeTrans - ec) > 0.015 or d7.Alpha == 1.0 then
									d7.Label.TextStrokeTransparency = ec
									d7.LastStrokeTrans = ec
								end
							end
							local d_ = d7.HlAdornee or d7.Adornee
							if
								d7.Highlight
								and d7.CanUseHighlight ~= _F
								and d7.HighlightEnabled == _T
								and d_ ~= nil
								and d_.Parent ~= nil
								and d7.Alpha > 0.1
							then
								if d7.TeamType == "World" then
									_tin(d3, d7)
								else
									_tin(d2, d7)
								end
							end
						else
							if d7.LastVisible then
								d7.Label.Visible = _F
								d7.LastVisible = _F
							end
							if d7.Highlight and d7.LastHlEnabled then
								d7.Highlight.Enabled = _F
								d7.Highlight.Adornee = nil
								d7.LastHlEnabled = _F
								d7.LastHlAdornee = nil
							end
							c0.HideBoxes(d7)
							d7.Alpha = 0.0
							if
								(d7.IsVault or d7.IsTempBot) and (not dI[d6] or not d7.Adornee or not d7.Adornee.Parent)
							then
								_tin(d5, d6)
							end
						end
					else
						if d7.Alpha ~= 0.0 then
							d7.Alpha = 0.0
						end
						if d7.LastVisible then
							d7.Label.Visible = _F
							d7.LastVisible = _F
						end
						if d7.Highlight and d7.LastHlEnabled then
							d7.Highlight.Enabled = _F
							d7.Highlight.Adornee = nil
							d7.LastHlEnabled = _F
							d7.LastHlAdornee = nil
						end
						c0.HideBoxes(d7)
						if (d7.IsVault or d7.IsTempBot) and (not dI[d6] or not d7.Adornee or not d7.Adornee.Parent) then
							_tin(d5, d6)
						end
					end
				end
				if #d2 > 1 then
					table.sort(d2, c0.CompareDist)
				end
				if #d3 > 1 then
					table.sort(d3, c0.CompareDist)
				end
				c0.RefreshExtHl()
				local d6 = _mx(c0.ExtActiveCount or 0, c0.NoAuraCount or 0)
				local d7 = _mc(29 - d6, 0, 26)
				local d8 = 0
				for i = 1, #d2 do
					if d8 >= d7 then
						break
					end
					d4[d2[i]] = _T
					d8 = d8 + 1
				end
				for i = 1, #d3 do
					if d8 >= d7 then
						break
					end
					d4[d3[i]] = _T
					d8 = d8 + 1
				end
				local d9 = c0.HlEnable
				local d_ = 0
				for _, ea in _pr(b_) do
					if ea.Alpha > 0.01 then
						local eb = (ea.HighlightEnabled == _T)
							and (ea.Adornee ~= nil)
							and (ea.Adornee.Parent ~= nil)
							and (ea.Alpha > 0.1)
						local ec = eb and (ea.Highlight ~= nil) and (d4[ea] == _T)
						local ed = ea.HlAdornee or ea.Adornee
						if ec and (not ed or not ed.Parent) then
							ec = _F
						end
						local ee = ea.FillColor or ea.HighlightColor or _cr(255, 255, 255)
						local ef = ea.OutlineColor or _cr(255, 255, 255)
						local eg = _mc(ea.FillTrans or ea.HighlightTrans or 0.5, 0, 1)
						local eh = 1 - (ea.Alpha * (1 - eg))
						local ei = _mc(ea.OutlineTrans or 0.0, 0, 1)
						local ej = 1 - (ea.Alpha * (1 - ei))
						if ec and ea.Highlight then
							d_ = d_ + 1
							d9[d_] = ea
							ea._PendHlTarget = ed
							ea._PendFillColor = ee
							ea._PendOutlineColor = ef
							ea._PendFillTrans = eh
							ea._PendOutlineTrans = ej
						elseif ea.Highlight then
							if ea.LastHlEnabled then
								ea.Highlight.Enabled = _F
								ea.LastHlEnabled = _F
							end
							if ea.LastHlAdornee ~= nil then
								ea.Highlight.Adornee = nil
								ea.LastHlAdornee = nil
							end
						end
						if ea.IsVault then
							local ek = eb and not ec
							c0.ApplyBoxes(ea, ek, ee, ef, eh, ej)
						end
					end
				end
				for i = 1, d_ do
					local ea = d9[i]
					local hl = ea.Highlight
					local eb = ea._PendHlTarget
					local ec = ea._PendFillColor
					local ed = ea._PendOutlineColor
					local ee = ea._PendFillTrans
					local ef = ea._PendOutlineTrans
					if ea.LastHlAdornee ~= eb then
						hl.Adornee = eb
						ea.LastHlAdornee = eb
					end
					if ea.LastFillColor ~= ec then
						hl.FillColor = ec
						ea.LastFillColor = ec
					end
					if ea.LastOutlineColor ~= ed then
						hl.OutlineColor = ed
						ea.LastOutlineColor = ed
					end
					if _ma(ea.LastFillTrans - ee) > 0.02 or ea.Alpha == 1.0 then
						hl.FillTransparency = ee
						ea.LastFillTrans = ee
					end
					if _ma(ea.LastOutlineTrans - ef) > 0.02 or ea.Alpha == 1.0 then
						hl.OutlineTransparency = ef
						ea.LastOutlineTrans = ef
					end
					if not ea.LastHlEnabled then
						hl.Enabled = _T
						ea.LastHlEnabled = _T
					end
					d9[i] = nil
				end
				for i = 1, #d5 do
					local ea = d5[i]
					local eb = b_[ea]
					if eb then
						if eb.Highlight then
							_pc(function()
								eb.Highlight.Enabled = _F
								eb.Highlight.Adornee = nil
								eb.Highlight:Destroy()
							end)
						end
						if eb.Label then
							_pc(function()
								eb.Label:Destroy()
							end)
						end
						if eb.FallbackBoxes then
							for j = 1, #eb.FallbackBoxes do
								local b = eb.FallbackBoxes[j]
								if b then
									_pc(function()
										b.Visible = _F
										b.Adornee = nil
										b:Destroy()
									end)
								end
							end
						end
						b_[ea] = nil
					end
				end
			end)
		end
		function e.InitEnvironmentOverrides()
			local b9 = game:GetService("Lighting")
			local b_ = _F
			local ca = _F
			local cb = (workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView) or 70
			local ce = {
				Ambient = b9.Ambient,
				OutdoorAmbient = b9.OutdoorAmbient,
				Brightness = b9.Brightness,
				ClockTime = b9.ClockTime,
				FogEnd = b9.FogEnd,
				FogStart = b9.FogStart,
				FogColor = b9.FogColor,
				GlobalShadows = b9.GlobalShadows,
				ExposureCompensation = b9.ExposureCompensation,
				EnvironmentDiffuseScale = b9.EnvironmentDiffuseScale,
				EnvironmentSpecularScale = b9.EnvironmentSpecularScale,
			}
			local cg = {}
			local function cj(cl)
				if cl and cl:IsA("Atmosphere") and not cg[cl] then
					cg[cl] = {
						Density = cl.Density,
						Offset = cl.Offset,
						Haze = cl.Haze,
						Glare = cl.Glare,
						Color = cl.Color,
						Decay = cl.Decay,
					}
				end
			end
			local cl = {}
			local co = b9:FindFirstChild("MinimalistUI_CC")
			if not co then
				co = _iw("ColorCorrectionEffect")
				co.Name = "MinimalistUI_CC"
				co.Enabled = _F
				co.Parent = b9
			end
			local function cp(cq)
				if cq and cq:IsA("ColorCorrectionEffect") and cq ~= co and not cl[cq] then
					cl[cq] = {
						Brightness = cq.Brightness,
						Contrast = cq.Contrast,
						Saturation = cq.Saturation,
						TintColor = cq.TintColor,
						Enabled = cq.Enabled,
					}
				end
			end
			local cq = {}
			local function cr(cs)
				if cs and cs:IsA("DepthOfFieldEffect") and not cq[cs] then
					cq[cs] = {
						Enabled = cs.Enabled,
						FarIntensity = cs.FarIntensity,
						NearIntensity = cs.NearIntensity,
						InFocusRadius = cs.InFocusRadius,
						FocusDistance = cs.FocusDistance,
					}
				end
			end
			local function cs()
				for _, cu in _ip(b9:GetDescendants()) do
					cj(cu)
					cp(cu)
					cr(cu)
				end
				local cu = workspace.CurrentCamera or J
				if cu then
					for _, cw in _ip(cu:GetDescendants()) do
						cp(cw)
						cr(cw)
					end
				end
			end
			cs()
			local cu = E and E.CameraMaxZoomDistance or 128
			local cw = E and E.CameraMinZoomDistance or 0.5
			local function cA()
				return (e.Settings["Environment Overrides_Enabled"] == _T)
					and (e.Settings["Environment Overrides_Full Bright"] == _T or e.Settings["Full Bright"] == _T)
			end
			local function cB()
				return (e.Settings["Environment Overrides_Enabled"] == _T)
					and (e.Settings["Environment Overrides_No Fog"] == _T or e.Settings["No Fog"] == _T)
			end
			local function cC()
				return (e.Settings["Environment Overrides_Enabled"] == _T)
					and (
						e.Settings["Environment Overrides_No Depth of Field (DOF)"] == _T
						or e.Settings["No Depth of Field (DOF)"] == _T
					)
			end
			local function cD()
				if e.Settings["Environment Overrides_Enabled"] ~= _T then
					return _F
				end
				if e.Settings["Environment Overrides_FOV_Enabled"] == _F then
					return _F
				end
				return _T
			end
			e.IsEnvFovActive = cD
			local function cE()
				local cF = e.Settings["Environment Overrides_Field of View"]
				if cF == nil then
					cF = e.Settings["Field of View"]
				end
				if cF == nil then
					cF = 96
				end
				return _mc(_tn(cF) or 96, 40, 120)
			end
			local cF = b9.Changed:Connect(function(cG)
				if b_ or e._Unloaded or e._Teleporting then
					return
				end
				local fb = cA()
				local nf = cB()
				if
					cG == "Ambient"
					or cG == "OutdoorAmbient"
					or cG == "Brightness"
					or cG == "ClockTime"
					or cG == "GlobalShadows"
					or cG == "ExposureCompensation"
					or cG == "EnvironmentDiffuseScale"
					or cG == "EnvironmentSpecularScale"
				then
					if not fb then
						_pc(function()
							ce[cG] = b9[cG]
						end)
					end
				elseif cG == "FogEnd" or cG == "FogStart" then
					if not fb and not nf then
						_pc(function()
							ce[cG] = b9[cG]
						end)
					end
				end
			end)
			_tin(e.Connections, cF)
			local cG = b9.DescendantAdded:Connect(function(cH)
				if e._Unloaded or e._Teleporting then
					return
				end
				cj(cH)
				cp(cH)
				cr(cH)
			end)
			_tin(e.Connections, cG)
			function e.UpdateColorCorrection(on)
				if not co or not co.Parent then
					co = b9:FindFirstChild("MinimalistUI_CC") or _iw("ColorCorrectionEffect")
					co.Name = "MinimalistUI_CC"
					co.Parent = b9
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
					local cH = _tn(e.Settings["Color Correction_Saturation"])
					if cH == nil then
						cH = -0.70
					end
					local cI = e.Settings["Color Correction_Tint Color"]
					if type(cI) == "table" and #cI >= 3 then
						cI = _cn(cI[1], cI[2], cI[3])
					elseif _tf(cI) ~= "Color3" then
						cI = _cr(255, 255, 255)
					end
					co.Brightness = _mc(br, -1, 1)
					co.Contrast = _mc(ct, -1, 1)
					co.Saturation = _mc(cH, -1, 1)
					co.TintColor = cI
					co.Enabled = _T
					for cc, cJ in _pr(cl) do
						if cc and cc.Parent and cc ~= co then
							cc.Enabled = _F
						end
					end
				else
					co.Enabled = _F
					for cc, cH in _pr(cl) do
						if cc and cc.Parent and cc ~= co then
							cc.Brightness = cH.Brightness
							cc.Contrast = cH.Contrast
							cc.Saturation = cH.Saturation
							cc.TintColor = cH.TintColor
							cc.Enabled = cH.Enabled
						end
					end
				end
			end
			function e.UpdateAtmosphere(on)
				local a = b9:FindFirstChildOfClass("Atmosphere")
				if on then
					if not a then
						a = _iw("Atmosphere", b9)
					end
					cj(a)
					local cH = e.Settings["Atmosphere_Color"]
					if type(cH) == "table" and #cH >= 3 then
						cH = _cn(cH[1], cH[2], cH[3])
					elseif _tf(cH) ~= "Color3" then
						cH = _cr(200, 200, 220)
					end
					local cI = e.Settings["Atmosphere_Decay"]
					if type(cI) == "table" and #cI >= 3 then
						cI = _cn(cI[1], cI[2], cI[3])
					elseif _tf(cI) ~= "Color3" then
						cI = _cr(120, 120, 140)
					end
					local gl = _tn(e.Settings["Atmosphere_Glare"]) or 0.17
					local hz = _tn(e.Settings["Atmosphere_Haze"]) or 10.00
					local cJ = _tn(e.Settings["Atmosphere_Density"]) or 0.51
					local cK = _tn(e.Settings["Atmosphere_Offset"]) or 0.00
					a.Color = cH
					a.Decay = cI
					a.Glare = gl
					a.Haze = hz
					a.Density = cJ
					a.Offset = cK
				else
					local cH = _F
					for cI, cJ in _pr(cg) do
						if cI and cI.Parent then
							cI.Color = cJ.Color
							cI.Decay = cJ.Decay
							cI.Glare = cJ.Glare
							cI.Haze = cJ.Haze
							cI.Density = cJ.Density
							cI.Offset = cJ.Offset
							cH = _T
						end
					end
					_pc(function()
						local cI = (ce.FogStart and ce.FogStart < 2000 and ce.FogStart) or 0
						local cJ = (ce.FogEnd and ce.FogEnd < 10000 and ce.FogEnd) or 600
						b9.FogStart = cI
						b9.FogEnd = cJ
						b9.FogColor = ce.FogColor or _cr(130, 135, 145)
						if a and not cH then
							a.Density = 0.35
							a.Haze = 2.0
							a.Glare = 0.0
							a.Color = _cr(190, 195, 205)
							a.Decay = _cr(100, 105, 115)
						end
					end)
				end
			end
			local cH = nil
			local cI = _V3.zero
			local cJ = _V3.zero
			local cK = nil
			local cL = os.clock()
			local function cM(cN)
				if not cN then
					return
				end
				local cf = cN.CFrame
				if cf.X == cf.X and cf.Y == cf.Y and cf.Z == cf.Z then
					local r = cf.RightVector
					local u = cf.UpVector
					if r.Magnitude > 0.01 and u.Magnitude > 0.01 then
						cN.CFrame = _CF.fromMatrix(cf.Position, r.Unit, u.Unit)
					end
				end
			end
			local function cN(cO, cP, cQ)
				b_ = _T
				_pc(function()
					if cO then
						b9.Ambient = ce.Ambient
						b9.OutdoorAmbient = ce.OutdoorAmbient
						b9.Brightness = ce.Brightness
						b9.ClockTime = ce.ClockTime
						b9.GlobalShadows = ce.GlobalShadows
						b9.ExposureCompensation = ce.ExposureCompensation
						b9.EnvironmentDiffuseScale = ce.EnvironmentDiffuseScale
						b9.EnvironmentSpecularScale = ce.EnvironmentSpecularScale
						if e.Settings["Color Correction_Enabled"] ~= _T then
							for cc, cR in _pr(cl) do
								if cc and cc.Parent and cc ~= co then
									cc.Brightness = cR.Brightness
									cc.Contrast = cR.Contrast
									cc.Saturation = cR.Saturation
									cc.TintColor = cR.TintColor
									cc.Enabled = cR.Enabled
								end
							end
						end
					end
					if cP then
						b9.FogEnd = ce.FogEnd
						b9.FogStart = ce.FogStart
					end
					if (cO or cP) and not cA() and not cB() and e.Settings["Atmosphere_Enabled"] ~= _T then
						for cR, cS in _pr(cg) do
							if cR and cR.Parent then
								cR.Density = cS.Density
								cR.Offset = cS.Offset
								cR.Haze = cS.Haze
								cR.Glare = cS.Glare
								cR.Color = cS.Color
								cR.Decay = cS.Decay
							end
						end
					end
					if cQ then
						for cR, cS in _pr(cq) do
							if cR and cR.Parent then
								cR.Enabled = cS.Enabled
								cR.FarIntensity = cS.FarIntensity
								cR.NearIntensity = cS.NearIntensity
								cR.InFocusRadius = cS.InFocusRadius
								cR.FocusDistance = cS.FocusDistance
							end
						end
					end
				end)
				b_ = _F
			end
			local cO = _F
			local cP = _F
			local cQ = _F
			local cR = _F
			local cS = _F
			local cT = _F
			local cU = _F
			local cV = _F
			e.RestoreEnvironment = function()
				local cW = workspace.CurrentCamera or J
				if cW then
					if cT then
						ca = _T
						_pc(function()
							cW.FieldOfView = cb or 70
						end)
						ca = _F
						cT = _F
					end
					if cU then
						cM(cW)
						cU = _F
					end
				end
				cN(_T, _T, _T)
				if co then
					co.Enabled = _F
				end
				if cR and E then
					_pc(function()
						E.CameraMaxZoomDistance = cu
						E.CameraMinZoomDistance = cw
					end)
					cR = _F
					cV = _F
				end
				if cJ and cJ.Magnitude > 0.001 then
					_pc(function()
						if cW then
							cW.CFrame = cW.CFrame - cJ
							cW.Focus = cW.Focus - cJ
						end
					end)
				end
				cJ = _V3.zero
				cH = nil
				cI = _V3.zero
				cK = nil
			end
			local cW = "Katalyst_CameraStiffness"
			_pc(function()
				q:UnbindFromRenderStep(cW)
			end)
			q:BindToRenderStep(cW, Enum.RenderPriority.Camera.Value + 1, function(dt)
				if e._Unloaded or e._Teleporting then
					return
				end
				local cX = _mc(dt, 0.001, 0.05)
				local cY = workspace.CurrentCamera or J
				if not cY or cY.CameraType == Enum.CameraType.Scriptable then
					cH = nil
					cI = _V3.zero
					cJ = _V3.zero
					return
				end
				local cZ = (e.Settings["Environment Overrides_Enabled"] == _T)
				local c0 = (e.Settings["Environment Overrides_Camera Stiffness_Enabled"] == _T)
					or (e.Settings["Environment Overrides_Camera Stiffness Adjustment"] == _T)
				local c5 = cZ and c0
				local c6 = _tn(e.Settings["Environment Overrides_Camera Stiffness_Value"])
					or _tn(e.Settings["Environment Overrides_Camera Stiffness"])
					or 0.50
				if c6 > 1.0 then
					c6 = _mc(c6 / 20.0, 0.00, 1.00)
				end
				local s = _mc(c6, 0.00, 1.00)
				local c7 = E and E.Character
				local c8 = c7 and c7:FindFirstChild("HumanoidRootPart")
				local c9 = c7 and c7:FindFirstChildOfClass("Humanoid")
				if not c7 or not c8 or not c9 or c9.Health <= 0 then
					cH = nil
					cI = _V3.zero
					cJ = _V3.zero
					return
				end
				local c_ = cY.Focus.Position
				local da = os.clock()
				local db = 0
				if cK and cL then
					local dd = _mx(da - cL, 0.001)
					local de = _vn(c_.X - cK.X, 0, c_.Z - cK.Z)
					db = de.Magnitude / dd
				end
				cK = c_
				cL = da
				if not cH or (cH - c_).Magnitude > 25.0 then
					cH = c_
					cI = _V3.zero
					cJ = _V3.zero
					return
				end
				if not c5 or s >= 0.999 then
					if cJ.Magnitude > 0.001 then
						local dd = math.exp(-28.0 * cX)
						cJ = cJ * dd
						cH = c_ + cJ
						cI = _V3.zero
						cY.CFrame = cY.CFrame + cJ
						cY.Focus = cY.Focus + cJ
					else
						cJ = _V3.zero
						cH = c_
						cI = _V3.zero
					end
					return
				end
				local u = 1.00 - s
				local dd = 7.5 * math.pow(u, 1.10)
				local de = dd
				local df = _vn(cH.X - c_.X, 0, cH.Z - c_.Z)
				local dg = db > 1.2 or c9.MoveDirection.Magnitude > 0.05
				local dh
				if dg then
					dh = _mc(32.0 / _mx(de, 0.5), 4.5, 45.0)
				else
					dh = 14.0
				end
				local h = dh * cX
				local di = math.exp(-h)
				local c1 = (1 + h) * di
				local c2 = cX * di
				local c3 = -dh * h * di
				local c4 = (1 - h) * di
				local dj = df * c1 + cI * c2
				local dl = df * c3 + cI * c4
				local dm = dj.Magnitude
				if dm > de and dm > 0.001 then
					local dp = dj / dm
					dj = dp * de
					local dq = dl:Dot(dp)
					if dq > 0 then
						dl = dl - dp * dq
					end
				end
				cI = _vn(dl.X, 0, dl.Z)
				cH = _vn(c_.X + dj.X, c_.Y, c_.Z + dj.Z)
				cJ = cH - c_
				cY.CFrame = cY.CFrame + cJ
				cY.Focus = cY.Focus + cJ
			end)
			local cX = nil
			local cY = nil
			local cZ = nil
			local function c0(c5)
				if c5 == cX then
					return
				end
				if cY then
					_pc(function()
						cY:Disconnect()
					end)
					cY = nil
				end
				if cZ then
					_pc(function()
						cZ:Disconnect()
					end)
					cZ = nil
				end
				cX = c5
				if not c5 then
					return
				end
				for _, c6 in _ip(c5:GetDescendants()) do
					cp(c6)
					cr(c6)
				end
				cZ = c5.DescendantAdded:Connect(function(c6)
					if e._Unloaded or e._Teleporting then
						return
					end
					cp(c6)
					cr(c6)
				end)
				cY = c5:GetPropertyChangedSignal("FieldOfView"):Connect(function()
					if ca or e._Unloaded or e._Teleporting then
						return
					end
					if cD() then
						local c6 = cE()
						if _ma(c5.FieldOfView - c6) > 0.01 then
							ca = _T
							c5.FieldOfView = c6
							ca = _F
						end
					else
						local c6 = c5.FieldOfView
						if c6 and c6 >= 40 and c6 <= 120 then
							cb = c6
						end
					end
				end)
			end
			c0(workspace.CurrentCamera or J)
			local c5 = _cr(195, 195, 195)
			local c6 = 0
			_pc(function()
				q:UnbindFromRenderStep("Katalyst_EnvCamera")
			end)
			q:BindToRenderStep("Katalyst_EnvCamera", Enum.RenderPriority.Camera.Value + 10, function()
				if e._Unloaded or e._Teleporting then
					return
				end
				local c7 = workspace.CurrentCamera or J
				if not c7 then
					return
				end
				if c7 ~= cX then
					c0(c7)
				end
				if cU then
					cM(c7)
				end
				local c8 = (e.Settings["Environment Overrides_Enabled"] == _T)
				local c9 = tick()
				if c8 and (c9 - c6 > 5.0) then
					c6 = c9
					cs()
				end
				local c_ = cD()
				if c_ then
					local da = cE()
					if _ma(c7.FieldOfView - da) > 0.01 then
						ca = _T
						c7.FieldOfView = da
						ca = _F
					end
					cT = _T
				elseif cT then
					cT = _F
					ca = _T
					c7.FieldOfView = cb or 70
					ca = _F
				end
				if c8 then
					local da = cA()
					local db = cB()
					if da then
						b_ = _T
						if b9.Ambient ~= c5 then
							b9.Ambient = c5
						end
						if b9.OutdoorAmbient ~= c5 then
							b9.OutdoorAmbient = c5
						end
						if b9.Brightness ~= 2 then
							b9.Brightness = 2
						end
						if b9.ClockTime ~= 14 then
							b9.ClockTime = 14
						end
						if b9.GlobalShadows ~= _F then
							b9.GlobalShadows = _F
						end
						if b9.ExposureCompensation < 0 then
							b9.ExposureCompensation = 0
						end
						if b9.EnvironmentDiffuseScale ~= 0 then
							b9.EnvironmentDiffuseScale = 0
						end
						if b9.EnvironmentSpecularScale ~= 0 then
							b9.EnvironmentSpecularScale = 0
						end
						if not db and b9.FogEnd < 100000 then
							b9.FogEnd = 100000
						end
						if e.Settings["Atmosphere_Enabled"] ~= _T then
							for dd in _pr(cg) do
								if dd and dd.Parent then
									if dd.Density ~= 0 then
										dd.Density = 0
									end
									if dd.Haze ~= 0 then
										dd.Haze = 0
									end
									if dd.Glare ~= 0 then
										dd.Glare = 0
									end
								end
							end
						end
						if e.Settings["Color Correction_Enabled"] ~= _T then
							for cc in _pr(cl) do
								if cc and cc.Parent and cc ~= co and cc.Enabled then
									if cc.Brightness < 0 then
										cc.Brightness = 0
									end
									if cc.TintColor.R < 0.75 or cc.TintColor.G < 0.75 or cc.TintColor.B < 0.75 then
										cc.TintColor = _cr(255, 255, 255)
									end
								end
							end
						end
						b_ = _F
						cP = _T
					elseif cP then
						cP = _F
						cN(_T, not db, _F)
					end
					if db then
						b_ = _T
						if b9.FogEnd ~= 1000000 then
							b9.FogEnd = 1000000
						end
						if b9.FogStart ~= 0 then
							b9.FogStart = 0
						end
						if e.Settings["Atmosphere_Enabled"] ~= _T then
							for dd in _pr(cg) do
								if dd and dd.Parent then
									if dd.Density ~= 0 then
										dd.Density = 0
									end
									if dd.Haze ~= 0 then
										dd.Haze = 0
									end
									if dd.Glare ~= 0 then
										dd.Glare = 0
									end
								end
							end
						end
						b_ = _F
						cQ = _T
					elseif cQ then
						cQ = _F
						cN(_F, _T, _F)
					end
					local dd = be("Environment Overrides", "Infinite Zoom")
					if dd and E then
						if not cV then
							cV = _T
							if E.CameraMaxZoomDistance < 100000 then
								cu = E.CameraMaxZoomDistance
							end
							cw = E.CameraMinZoomDistance
						end
						if E.CameraMaxZoomDistance < 100000 then
							E.CameraMaxZoomDistance = 1000000
							E.CameraMinZoomDistance = 0.5
						end
						cR = _T
					elseif cR and E then
						cR = _F
						cV = _F
						E.CameraMaxZoomDistance = cu
						E.CameraMinZoomDistance = cw
					end
					local de = cC()
					if de then
						for df in _pr(cq) do
							if df and df.Parent and df.Enabled then
								df.Enabled = _F
								df.FarIntensity = 0
								df.NearIntensity = 0
							end
						end
						cS = _T
					elseif cS then
						cS = _F
						cN(_F, _F, _T)
					end
					cO = _T
				elseif cO then
					cO = _F
					cP = _F
					cQ = _F
					cS = _F
					cN(_T, _T, _T)
					if cR and E then
						cR = _F
						cV = _F
						E.CameraMaxZoomDistance = cu
						E.CameraMinZoomDistance = cw
					end
				end
			end)
			_pc(function()
				q:UnbindFromRenderStep("Katalyst_AspectRatio")
			end)
			q:BindToRenderStep("Katalyst_AspectRatio", Enum.RenderPriority.Camera.Value + 20, function()
				if e._Unloaded or e._Teleporting then
					return
				end
				local c7 = workspace.CurrentCamera or J
				if not c7 then
					return
				end
				local c8 = (e.Settings["Environment Overrides_Enabled"] == _T)
				if not c8 then
					if cU then
						cU = _F
						cM(c7)
					end
					return
				end
				local c9 = e.Settings["Environment Overrides_Aspect Ratio"]
				if c9 == nil then
					c9 = e.Settings["Aspect Ratio"]
				end
				c9 = _tn(c9) or 1.0
				if _ma(c9 - 1.0) > 0.01 then
					local cf = c7.CFrame
					if cf.X == cf.X and cf.Y == cf.Y and cf.Z == cf.Z then
						local r = cf.RightVector
						local u = cf.UpVector
						if r.Magnitude > 0.01 and u.Magnitude > 0.01 then
							local c_ = _CF.fromMatrix(cf.Position, r.Unit, u.Unit)
							local da = _mc(c9, 0.1, 3.0)
							c7.CFrame = c_ * _cf(0, 0, 0, 1, 0, 0, 0, da, 0, 0, 0, 1)
							cU = _T
						end
					end
				elseif cU then
					cU = _F
					cM(c7)
				end
			end)
		end
		function e.InitOverlays()
			local b9 = _iw("Folder")
			b9.Name = "KatalystOverlays"
			b9.Parent = ad
			e.OverlaysContainer = b9
			local function b_(ca, cb, ce)
				e.MakeDraggableHud(ca, cb, { PosKey = ce })
			end
			local function ca(cb, ce, cg)
				local cj = nil
				_pc(function()
					cj = _iw("CanvasGroup")
					cj.GroupTransparency = 1
				end)
				if not cj then
					cj = _iw("Frame")
				end
				cj.Name = cb
				cj.Size = ce
				cj.Position = cg
				cj.BackgroundColor3 = _cr(10, 10, 12)
				cj.BackgroundTransparency = 0.15
				cj.BorderSizePixel = 0
				cj.ZIndex = 5
				cj.Visible = _F
				cj.Parent = b9
				local cl = _iw("UICorner", cj)
				cl.CornerRadius = UDim.new(0, 5)
				local co = _iw("UIStroke", cj)
				co.Color = _cr(255, 255, 255)
				co.Transparency = 0.92
				co.Thickness = 1
				return cj
			end
			local function cb(ce, cg)
				if cg then
					ce.Visible = _T
					_pc(function()
						H(ce, { GroupTransparency = 0 }, 0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					end)
				else
					_pc(function()
						local tw =
							H(ce, { GroupTransparency = 1 }, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
						tw.Completed:Connect(function()
							if ce.GroupTransparency >= 0.95 then
								ce.Visible = _F
							end
						end)
					end)
					if not _pc(function()
						return ce.GroupTransparency
					end) then
						ce.Visible = _F
					end
				end
			end
			local function ce(cg)
				if not cg or cg == "" or cg == "None" or cg == "Unknown" then
					return "None"
				end
				local cj = {
					RightShift = "R-Shift",
					LeftShift = "L-Shift",
					RightControl = "R-Ctrl",
					LeftControl = "L-Ctrl",
					RightAlt = "R-Alt",
					LeftAlt = "L-Alt",
					Return = "Enter",
					Escape = "Esc",
					Backquote = "~",
					CapsLock = "Caps",
					Backspace = "Bksp",
					Delete = "Del",
					Insert = "Ins",
					PageUp = "PgUp",
					PageDown = "PgDn",
				}
				return cj[cg] or cg
			end
			local cg = _iw("Frame", b9)
			cg.Name = "CustomCrosshair"
			cg.Size = _un(0, 0, 0, 0)
			cg.Position = _un(0.5, 0, 0.5, 0)
			cg.AnchorPoint = _v2(0.5, 0.5)
			cg.BackgroundTransparency = 1
			cg.ZIndex = 4
			cg.Visible = _F
			local cj = _iw("Frame", cg)
			cj.Name = "Dot"
			cj.BorderSizePixel = 0
			cj.AnchorPoint = _v2(0.5, 0.5)
			local cl = _iw("Frame", cg)
			cl.Name = "LineTop"
			cl.BorderSizePixel = 0
			cl.AnchorPoint = _v2(0.5, 1)
			local co = _iw("Frame", cg)
			co.Name = "LineBottom"
			co.BorderSizePixel = 0
			co.AnchorPoint = _v2(0.5, 0)
			local cp = _iw("Frame", cg)
			cp.Name = "LineLeft"
			cp.BorderSizePixel = 0
			cp.AnchorPoint = _v2(1, 0.5)
			local cq = _iw("Frame", cg)
			cq.Name = "LineRight"
			cq.BorderSizePixel = 0
			cq.AnchorPoint = _v2(0, 0.5)
			local cr = 0.0
			local function cs(dt)
				local cu = e.Settings["Custom Crosshair_Enabled"] == _T
				local cw = cu and 1.0 or 0.0
				cr = cr + (cw - cr) * _mc((dt or 0.016) * 14, 0, 1)
				if cr <= 0.005 then
					cg.Visible = _F
					return
				end
				cg.Visible = _T
				local cA = workspace.CurrentCamera or J
				local vp = (cA and cA.ViewportSize) or _v2(1920, 1080)
				local cx = _mf(vp.X * 0.5)
				local cy = _mf(vp.Y * 0.5)
				cg.Position = _un(0, cx, 0, cy)
				local cB = be("Custom Crosshair", "Center Dot")
				local cC = be("Custom Crosshair", "T-Shape (No Top)")
				local cD = _tn(e.Settings["Custom Crosshair_Crosshair Length"]) or 8
				local cE = _tn(e.Settings["Custom Crosshair_Crosshair Thickness"]) or 2
				local cF = _tn(e.Settings["Custom Crosshair_Crosshair Gap"]) or 4
				local cG = _tn(e.Settings["Custom Crosshair_Crosshair Transparency"]) or 0
				local cH = _mc(cG / 100, 0, 1)
				local cI = (1 - cr) + (cr * cH)
				local cJ = _cr(255, 255, 255)
				local cv = e.Settings["Custom Crosshair_Crosshair Color_Color"]
				if _tf(cv) == "Color3" then
					cJ = cv
				elseif type(cv) == "table" and #cv >= 3 then
					cJ = _cn(cv[1], cv[2], cv[3])
				end
				cj.Visible = cB
				cj.Size = _un(0, cE, 0, cE)
				cj.Position = _un(0, 0, 0, 0)
				cj.BackgroundColor3 = cJ
				cj.BackgroundTransparency = cI
				cl.Visible = not cC
				cl.Size = _un(0, cE, 0, cD)
				cl.Position = _un(0, 0, 0, -cF)
				cl.BackgroundColor3 = cJ
				cl.BackgroundTransparency = cI
				co.Visible = _T
				co.Size = _un(0, cE, 0, cD)
				co.Position = _un(0, 0, 0, cF)
				co.BackgroundColor3 = cJ
				co.BackgroundTransparency = cI
				cp.Visible = _T
				cp.Size = _un(0, cD, 0, cE)
				cp.Position = _un(0, -cF, 0, 0)
				cp.BackgroundColor3 = cJ
				cp.BackgroundTransparency = cI
				cq.Visible = _T
				cq.Size = _un(0, cD, 0, cE)
				cq.Position = _un(0, cF, 0, 0)
				cq.BackgroundColor3 = cJ
				cq.BackgroundTransparency = cI
			end
			local cu = ca("SpectatorOverlay", _un(0, 175, 0, 30), _un(1, -195, 0, 60))
			local cw = _iw("Frame", cu)
			cw.Name = "Header"
			cw.Size = _un(1, 0, 0, 22)
			cw.BackgroundTransparency = 1
			local cA = _iw("TextLabel", cw)
			cA.Size = _un(1, -16, 1, 0)
			cA.Position = _un(0, 8, 0, 0)
			cA.BackgroundTransparency = 1
			cA.Font = Enum.Font.GothamBold
			cA.Text = "SPECTATORS"
			cA.TextColor3 = _cr(240, 240, 240)
			cA.TextSize = 9
			cA.TextXAlignment = Enum.TextXAlignment.Left
			local cB = _iw("Frame", cu)
			cB.Name = "Divider"
			cB.Size = _un(1, -16, 0, 1)
			cB.Position = _un(0, 8, 0, 22)
			cB.BackgroundColor3 = _cr(255, 255, 255)
			cB.BackgroundTransparency = 0.94
			cB.BorderSizePixel = 0
			local cC = _iw("Frame", cu)
			cC.Name = "List"
			cC.Size = _un(1, -16, 0, 0)
			cC.Position = _un(0, 8, 0, 26)
			cC.BackgroundTransparency = 1
			local cD = _iw("UIListLayout", cC)
			cD.Padding = UDim.new(0, 3)
			cD.SortOrder = Enum.SortOrder.LayoutOrder
			local cE = _iw("TextLabel", cC)
			cE.Name = "EmptyLabel"
			cE.Size = _un(1, 0, 0, 16)
			cE.BackgroundTransparency = 1
			cE.Font = Enum.Font.GothamMedium
			cE.Text = "None"
			cE.TextColor3 = _cr(136, 136, 136)
			cE.TextTransparency = 0.5
			cE.TextSize = 9
			cE.TextXAlignment = Enum.TextXAlignment.Left
			cE.Visible = _F
			local cF = {}
			e.RegisterSavedPosition("UI_Pos_SpectatorOverlay", cu, _un(1, -195, 0, 60))
			b_(cu, cw, "UI_Pos_SpectatorOverlay")
			local function cG()
				local cH = e.Settings["Spectator List Overlay_Enabled"] == _T
				if not cH then
					if cu.Visible then
						cb(cu, _F)
					end
					return
				end
				local cI = be("Spectator List Overlay", "Show When Empty")
				local cJ = be("Spectator List Overlay", "Show Title Header")
				cw.Visible = cJ
				cB.Visible = cJ
				cC.Position = cJ and _un(0, 8, 0, 26) or _un(0, 8, 0, 8)
				local cK = {}
				for _, p in _ip(G:GetPlayers()) do
					if not aU(p) and not aV(p) then
						_tin(cK, p)
					end
				end
				if #cK == 0 then
					if cI then
						cE.Visible = _T
						for _, cL in _ip(cF) do
							cL.Row.Visible = _F
						end
						local cL = cJ and _un(0, 175, 0, 46) or _un(0, 175, 0, 28)
						if cu.Size ~= cL then
							H(cu, { Size = cL }, 0.2, Enum.EasingStyle.Quad)
						end
						if not cu.Visible or (cu:IsA("CanvasGroup") and cu.GroupTransparency > 0.05) then
							cb(cu, _T)
						end
					else
						if cu.Visible then
							cb(cu, _F)
						end
					end
				else
					cE.Visible = _F
					for cL, sp in _ip(cK) do
						local cM = cF[cL]
						if not cM then
							local cN = _iw("Frame", cC)
							cN.Name = "SpecRow_" .. _ts(cL)
							cN.Size = _un(1, 0, 0, 16)
							cN.BackgroundTransparency = 1
							cN.BorderSizePixel = 0
							local cO = _iw("TextLabel", cN)
							cO.Size = _un(1, -44, 1, 0)
							cO.Position = _un(0, 2, 0, 0)
							cO.BackgroundTransparency = 1
							cO.Font = Enum.Font.GothamMedium
							cO.TextColor3 = _cr(240, 240, 240)
							cO.TextSize = 9
							cO.TextXAlignment = Enum.TextXAlignment.Left
							cO.TextTruncate = Enum.TextTruncate.AtEnd
							local cP = _iw("TextLabel", cN)
							cP.Size = _un(0, 40, 1, 0)
							cP.Position = _un(1, -40, 0, 0)
							cP.BackgroundTransparency = 1
							cP.Font = Enum.Font.GothamMedium
							cP.Text = "Watching"
							cP.TextColor3 = _cr(136, 136, 136)
							cP.TextSize = 9
							cP.TextXAlignment = Enum.TextXAlignment.Right
							cM = { Row = cN, Label = cO, Status = cP }
							cF[cL] = cM
						end
						cM.Row.Visible = _T
						if cM.Label.Text ~= sp.DisplayName then
							cM.Label.Text = sp.DisplayName
						end
					end
					for i = #cK + 1, #cF do
						cF[i].Row.Visible = _F
					end
					local cL = cJ and 30 or 14
					local cM = _un(0, 175, 0, cL + (#cK * 19))
					if cu.Size ~= cM then
						H(cu, { Size = cM }, 0.2, Enum.EasingStyle.Quad)
					end
					if not cu.Visible or (cu:IsA("CanvasGroup") and cu.GroupTransparency > 0.05) then
						cb(cu, _T)
					end
				end
			end
			local function cH(cI, cJ, cK, cL, cM, cN)
				local w = cN or 192
				local cO = ca(cI, _un(0, w, 0, 30), cK)
				local cP = _iw("Frame", cO)
				cP.Name = "Header"
				cP.Size = _un(1, 0, 0, 22)
				cP.BackgroundTransparency = 1
				local cQ = _iw("TextLabel", cP)
				cQ.Size = _un(1, -16, 1, 0)
				cQ.Position = _un(0, 8, 0, 0)
				cQ.BackgroundTransparency = 1
				cQ.Font = Enum.Font.GothamBold
				cQ.Text = cJ
				cQ.TextColor3 = _cr(240, 240, 240)
				cQ.TextSize = 9
				cQ.TextXAlignment = Enum.TextXAlignment.Left
				local cR = _iw("Frame", cO)
				cR.Name = "Divider"
				cR.Size = _un(1, -16, 0, 1)
				cR.Position = _un(0, 8, 0, 22)
				cR.BackgroundColor3 = _cr(255, 255, 255)
				cR.BackgroundTransparency = 0.94
				cR.BorderSizePixel = 0
				local cS = _iw("Frame", cO)
				cS.Name = "List"
				cS.Size = _un(1, -16, 0, 0)
				cS.Position = _un(0, 8, 0, 26)
				cS.BackgroundTransparency = 1
				local cT = _iw("UIListLayout", cS)
				cT.Padding = UDim.new(0, 3)
				cT.SortOrder = Enum.SortOrder.LayoutOrder
				local cU = _iw("TextLabel", cS)
				cU.Name = "EmptyLabel"
				cU.Size = _un(1, 0, 0, 16)
				cU.BackgroundTransparency = 1
				cU.Font = Enum.Font.GothamMedium
				cU.Text = cM
				cU.TextColor3 = _cr(136, 136, 136)
				cU.TextTransparency = 0.5
				cU.TextSize = 9
				cU.TextXAlignment = Enum.TextXAlignment.Left
				cU.Visible = _F
				e.RegisterSavedPosition(cL, cO, cK)
				b_(cO, cP, cL)
				return { Card = cO, Header = cP, Divider = cR, List = cS, EmptyLabel = cU, Rows = {}, Width = w, LastTargetSize = nil }
			end
			local function cI(cJ, cK, cL, cM)
				local cN = cJ.Card
				cJ.Header.Visible = cL
				cJ.Divider.Visible = cL
				cJ.List.Position = cL and _un(0, 8, 0, 26) or _un(0, 8, 0, 8)
				if #cK == 0 then
					if cM then
						cJ.EmptyLabel.Visible = _T
						for _, cO in _ip(cJ.Rows) do
							cO.Row.Visible = _F
						end
						local cO = cL and _un(0, cJ.Width, 0, 46) or _un(0, cJ.Width, 0, 28)
						if cJ.LastTargetSize ~= cO then
							cJ.LastTargetSize = cO
							H(cN, { Size = cO }, 0.2, Enum.EasingStyle.Quad)
						end
						if not cN.Visible or (cN:IsA("CanvasGroup") and cN.GroupTransparency > 0.05) then
							cb(cN, _T)
						end
					elseif cN.Visible then
						cJ.LastTargetSize = nil
						cb(cN, _F)
					end
					return
				end
				cJ.EmptyLabel.Visible = _F
				for cO, cP in _ip(cK) do
					local cQ = cJ.Rows[cO]
					if not cQ then
						local cR = _iw("Frame", cJ.List)
						cR.Name = "Row_" .. _ts(cO)
						cR.LayoutOrder = cO
						cR.Size = _un(1, 0, 0, 16)
						cR.BackgroundTransparency = 1
						cR.BorderSizePixel = 0
						local cS = _iw("Frame", cR)
						cS.Name = "Dot"
						cS.Size = _un(0, 4, 0, 4)
						cS.Position = _un(0, 1, 0.5, -2)
						cS.BackgroundColor3 = Q.Accent
						cS.BorderSizePixel = 0
						local cT = _iw("UICorner", cS)
						cT.CornerRadius = UDim.new(1, 0)
						local cU = _iw("TextLabel", cR)
						cU.Size = _un(1, -80, 1, 0)
						cU.Position = _un(0, 9, 0, 0)
						cU.BackgroundTransparency = 1
						cU.Font = Enum.Font.GothamMedium
						cU.TextColor3 = _cr(255, 255, 255)
						cU.TextTransparency = 0
						cU.TextSize = 9
						cU.TextXAlignment = Enum.TextXAlignment.Left
						cU.TextTruncate = Enum.TextTruncate.AtEnd
						local cV = _iw("TextLabel", cR)
						cV.Size = _un(0, 74, 1, 0)
						cV.Position = _un(1, -74, 0, 0)
						cV.BackgroundTransparency = 1
						cV.Font = Enum.Font.GothamMedium
						cV.TextColor3 = _cr(136, 136, 136)
						cV.TextSize = 9
						cV.TextXAlignment = Enum.TextXAlignment.Right
						cV.TextTruncate = Enum.TextTruncate.AtEnd
						cQ = { Row = cR, Dot = cS, NameLabel = cU, BadgeLabel = cV, LastTrans = nil }
						cJ.Rows[cO] = cQ
					end
					cQ.Row.Visible = _T
					local cR = (cP.ShowDot == _T)
					if cQ.Dot.Visible ~= cR then
						cQ.Dot.Visible = cR
					end
					local cS = cR and 9 or 2
					local cT = cP.BadgeText or ""
					local cU = (cT ~= "") and 74 or 0
					local cV = _un(0, cS, 0, 0)
					local cW = _un(1, -(cS + (cU > 0 and (cU + 4) or 2)), 1, 0)
					if cQ.NameLabel.Position ~= cV then
						cQ.NameLabel.Position = cV
					end
					if cQ.NameLabel.Size ~= cW then
						cQ.NameLabel.Size = cW
					end
					local cX = cP.DotColor or Q.Accent
					if cQ.Dot.BackgroundColor3 ~= cX then
						cQ.Dot.BackgroundColor3 = cX
					end
					if cQ.NameLabel.Text ~= cP.Name then
						cQ.NameLabel.Text = cP.Name
					end
					local cY = cP.NameColor or _cr(255, 255, 255)
					if cQ.NameLabel.TextColor3 ~= cY then
						cQ.NameLabel.TextColor3 = cY
					end
					if cQ.BadgeLabel.Text ~= cT then
						cQ.BadgeLabel.Text = cT
					end
					local cZ = cP.BadgeColor or _cr(136, 136, 136)
					if cQ.BadgeLabel.TextColor3 ~= cZ then
						cQ.BadgeLabel.TextColor3 = cZ
					end
					local c0 = cP.NameTrans or 0.0
					if cQ.LastTrans ~= c0 then
						cQ.LastTrans = c0
						H(cQ.NameLabel, { TextTransparency = c0 }, 0.16, Enum.EasingStyle.Quad)
					end
				end
				for i = #cK + 1, #cJ.Rows do
					cJ.Rows[i].Row.Visible = _F
					cJ.Rows[i].LastTrans = nil
				end
				local cO = cL and 30 or 14
				local cP = _un(0, cJ.Width, 0, cO + (#cK * 19))
				if cJ.LastTargetSize ~= cP then
					cJ.LastTargetSize = cP
					H(cN, { Size = cP }, 0.2, Enum.EasingStyle.Quad)
				end
				if not cN.Visible or (cN:IsA("CanvasGroup") and cN.GroupTransparency > 0.05) then
					cb(cN, _T)
				end
			end
			local cJ = cH("HotkeyOverlay", "KEYBINDS", _un(1, -212, 0, 160), "UI_Pos_HotkeyOverlay", "No Keybinds", 192)
			local cK = cH(
				"EnabledFeaturesOverlay",
				"ENABLED FEATURES",
				_un(0, 18, 0, 140),
				"UI_Pos_EnabledFeaturesOverlay",
				"None Enabled",
				192
			)
			local cL = {
				["Enabled Features Overlay"] = _T,
				["Keybinds Overlay"] = _T,
				["Hotkey Overlay"] = _T,
				["Notifications"] = _T,
				["Mobile Keybinds"] = _T,
				["ESP Text Font"] = _T,
				["Master Switch"] = _T,
			}
			local cM = {}
			local cN = {}
			local cO = {}
			local cP = {}
			local function cQ()
				local cR = (e.Settings["Keybinds Overlay_Enabled"] == _T)
					or (e.Settings["Hotkey Overlay_Enabled"] == _T)
				local cS = (
					e.Settings["Auto Parry_Enabled"] == _T
					and be("Auto Parry", "Parry Cooldown Overlay") == _T
					and _tn(e.Settings["Auto Parry_Overlay Type"]) == 2
				)
				local cT = (
					e.Settings["Flowstate_Enabled"] == _T
					and be("Flowstate", "Cooldown Overlay") == _T
					and _tn(e.Settings["Flowstate_Overlay Type"]) == 2
				)
				if not (cR or cS or cT) then
					if cJ.Card.Visible then
						cJ.LastTargetSize = nil
						cb(cJ.Card, _F)
					end
					return
				end
				local cU = (e.Settings["Keybinds Overlay_Show Unbound / Inactive"] == _T)
					or (e.Settings["Hotkey Overlay_Show Unbound / Inactive"] == _T)
				local cV = (e.Settings["Keybinds Overlay_Show Title Header"] ~= _F)
					and (e.Settings["Hotkey Overlay_Show Title Header"] ~= _F)
				local cW = e.Settings["Keybinds Overlay_Highlight Active State"] ~= _F
				local cX = e.Settings["Keybinds Overlay_Include Menu Key"] ~= _F
				table.clear(cN)
				local cY = cN
				if cR and cX then
					local cZ = (e.MenuToggleKey and e.MenuToggleKey ~= Enum.KeyCode.Unknown) and e.MenuToggleKey.Name
						or (e.Settings["Menu_ToggleKey"] or "K")
					local c0 = aM and aM.Visible or _F
					_tin(
						cY,
						{
							Name = "Menu",
							BadgeText = ce(cZ),
							BadgeColor = _cr(150, 150, 156),
							NameColor = _cr(245, 245, 250),
							NameTrans = c0 and 0.0 or 0.58,
							ShowDot = cW,
							DotColor = c0 and Q.Accent or _cr(70, 70, 76),
						}
					)
				end
				for _, cZ in _ip(e.RegisteredKeybinds or {}) do
					local c0 = (cZ.Key and cZ.Key ~= Enum.KeyCode.Unknown) and cZ.Key.Name or "None"
					local c5 = ce(c0)
					if cZ.MobPinned then
						c5 = (c5 ~= "None") and (c5 .. "|M") or "MOB"
					end
					local c6 = cZ.DisplayName or cZ.Name
					local c7 = _F
					if cZ.GetActive then
						c7 = (cZ.GetActive() == _T)
					else
						c7 = (e.Settings[cZ.Name .. "_Enabled"] == _T)
							or (e.Settings[cZ.Name] == _T)
							or (cZ.DisplayName and e.Settings[cZ.DisplayName] == _T)
					end
					local c8 = (c6 == "Auto Parry")
					local c9 = (c6 == "Flowstate")
					if c8 and cS then
						local c_ = e.ParryLiveStatus or "READY"
						local da = e.ParryLiveColor or _cr(255, 255, 255)
						local db = (c5 ~= "None") and (c5 .. " [" .. _ts(c_) .. "]") or ("[" .. _ts(c_) .. "]")
						_tin(
							cY,
							{
								Name = c6,
								BadgeText = db,
								BadgeColor = da,
								NameColor = cW and Q.Accent or _cr(255, 255, 255),
								NameTrans = 0.0,
								ShowDot = cW,
								DotColor = Q.Accent,
							}
						)
					elseif c9 and cT then
						local c_ = e.FlowstateLiveStatus or "READY"
						local da = e.FlowstateLiveColor or _cr(255, 255, 255)
						local db = (c5 ~= "None") and (c5 .. " [" .. _ts(c_) .. "]") or ("[" .. _ts(c_) .. "]")
						_tin(
							cY,
							{
								Name = c6,
								BadgeText = db,
								BadgeColor = da,
								NameColor = cW and Q.Accent or _cr(255, 255, 255),
								NameTrans = 0.0,
								ShowDot = cW,
								DotColor = Q.Accent,
							}
						)
					elseif cR then
						if c5 ~= "None" or cU then
							_tin(
								cY,
								{
									Name = c6,
									BadgeText = c5,
									BadgeColor = c7 and Q.Accent:Lerp(_cr(215, 215, 220), 0.35) or _cr(136, 136, 142),
									NameColor = (c7 and cW) and Q.Accent or _cr(245, 245, 250),
									NameTrans = c7 and 0.0 or 0.62,
									ShowDot = cW,
									DotColor = c7 and Q.Accent or _cr(68, 68, 74),
								}
							)
						end
					end
				end
				cI(cJ, cY, cV, cU)
			end
			local function cR(cS)
				local cT = nil
				if cS.BindData then
					local k = cS.BindData.Key
					if k and k ~= Enum.KeyCode.Unknown then
						cT = ce(k.Name)
					elseif cS.BindData.MobPinned then
						cT = "MOB"
					end
				end
				local cU = nil
				if cS.Name == "Speed Boost" then
					local cV = _tn(e.Settings["Speed Boost_Speed Multiplier"]) or 1.35
					cU = _sf("%.2f", cV):gsub("%.?0+$", "") .. "x"
				elseif cS.Name == "Flowstate" and e.FlowstateLiveStatus then
					cU = _ts(e.FlowstateLiveStatus)
				elseif cS.Name == "Auto Parry" and e.ParryLiveStatus then
					cU = _ts(e.ParryLiveStatus)
				elseif cS.Name == "Break Pallet/Generator Speed" then
					cU = _sf("%.2gx", _tn(e.Settings["Break Pallet/Generator Speed_Speed Multiplier"]) or 2.5)
				end
				if cT and cU then
					return cT .. " | " .. cU
				elseif cU then
					return cU
				elseif cT then
					return cT
				end
				return "ON"
			end
			local function cS()
				if e.Settings["Enabled Features Overlay_Enabled"] ~= _T then
					if cK.Card.Visible then
						cK.LastTargetSize = nil
						cb(cK.Card, _F)
					end
					return
				end
				local cT = e.Settings["Enabled Features Overlay_Show Visuals"] ~= _F
				local cU = e.Settings["Enabled Features Overlay_Show SubToggles"] ~= _F
				local cV = e.Settings["Enabled Features Overlay_Show Info"] ~= _F
				local cW = e.Settings["Enabled Features Overlay_Show Title Header"] ~= _F
				local cX = e.Settings["Enabled Features Overlay_Show When Empty"] == _T
				local cY = bX()
				table.clear(cM)
				table.clear(cO)
				table.clear(cP)
				local cZ = cO
				local c0 = cP
				for _, c5 in _ip(e.RegisteredModules or {}) do
					cM[c5.Name] = c5.IsVisual
					if not cL[c5.Name] then
						if (not c5.IsVisual) or (cT and cY) then
							local c6 = (c5.GetActive and c5.GetActive() == _T) or (e.Settings[c5.SettingKey] == _T)
							if c6 and not c0[c5.Name] then
								c0[c5.Name] = _T
								_tin(
									cZ,
									{
										Name = c5.Name,
										BadgeText = cV and cR(c5) or "",
										BadgeColor = Q.Accent:Lerp(_cr(205, 205, 210), 0.35),
										NameColor = _cr(248, 248, 252),
										NameTrans = 0.0,
										ShowDot = _T,
										DotColor = Q.Accent,
									}
								)
							end
						end
					end
				end
				if cU then
					for _, c5 in _ip(e.RegisteredKeybinds or {}) do
						if c5.DisplayName and c5.SettingKey then
							local c6 = c5.SettingKey:match("^(.+)_[^_]+$")
							local c7 = not (c6 and e.Settings[c6 .. "_Enabled"] == _F)
							if c7 and (not c6 or not cL[c6]) then
								local c8 = c6 and cM[c6] == _T
								if (not c8) or (cT and cY) then
									local c9 = (c5.GetActive and c5.GetActive() == _T)
										or (e.Settings[c5.SettingKey] == _T)
									if c9 then
										local c_ = (c5.Key and c5.Key ~= Enum.KeyCode.Unknown) or c5.MobPinned
										local da = (c6 == "Vault Settings")
										if c_ or da then
											local db = c5.DisplayName
											if c0[db] and c6 then
												db = c6 .. ": " .. db
											end
											if not c0[db] then
												c0[db] = _T
												local dd = ""
												if cV then
													if c5.Key and c5.Key ~= Enum.KeyCode.Unknown then
														dd = ce(c5.Key.Name)
													elseif c5.MobPinned then
														dd = "MOB"
													else
														dd = "ON"
													end
												end
												_tin(
													cZ,
													{
														Name = db,
														BadgeText = dd,
														BadgeColor = _cr(165, 165, 172),
														NameColor = _cr(228, 228, 234),
														NameTrans = 0.0,
														ShowDot = _T,
														DotColor = Q.Accent,
													}
												)
											end
										end
									end
								end
							end
						end
					end
				end
				cI(cK, cZ, cW, cX)
			end
			function e.RefreshFeatureOverlays()
				_pc(cQ)
				_pc(cS)
			end
			local cT = nil
			local function cU()
				if not ak.AutoRoleSwitch then
					return
				end
				if not E then
					return
				end
				local cV = nil
				if aU(E) then
					cV = "Killer"
				elseif aV(E) then
					cV = "Survivor"
				end
				if cV and cV ~= cT then
					cT = cV
					local cW = (cV == "Killer") and ak.KillerConfig or ak.SurvivorConfig
					if cW and cW ~= "" and cW ~= ak.Active then
						if ak.Configs[cW] then
							ak.ApplyConfig(cW)
							ae("Roles Config", "Auto-loaded " .. cV .. " config '" .. cW .. "'.", "info")
							if e.RefreshConfigsUI then
								_pc(e.RefreshConfigsUI)
							elseif refreshConfigsUI then
								_pc(refreshConfigsUI)
							end
						end
					end
				end
			end
			if E then
				local cV = E:GetPropertyChangedSignal("Team"):Connect(function()
					_tkw(0.2)
					cU()
				end)
				local cW = E.CharacterAdded:Connect(function()
					_tkw(0.5)
					cU()
				end)
				_tin(e.Connections, cV)
				_tin(e.Connections, cW)
			end
			local cV = 0
			local cW = q.RenderStepped:Connect(function(dt)
				cs(dt)
				local cX = tick()
				local cY = (
					e.Settings["Auto Parry_Enabled"] == _T
					and be("Auto Parry", "Parry Cooldown Overlay") == _T
					and _tn(e.Settings["Auto Parry_Overlay Type"]) == 2
				)
				local cZ = (
					e.Settings["Flowstate_Enabled"] == _T
					and be("Flowstate", "Cooldown Overlay") == _T
					and _tn(e.Settings["Flowstate_Overlay Type"]) == 2
				)
				local c0 = (cY or cZ) and 0.05 or 0.25
				if cX - cV >= c0 then
					cV = cX
					cG()
					cQ()
					cS()
					cU()
				end
			end)
			_tin(e.Connections, cW)
		end
		function e.InitPerformanceOptimization()
			local b9 = {}
			local b_ = _F
			local ca = nil
			local function cb(ce)
				local cg = _mc(_tn(ce) or 144, 15, 360)
				if setfpscap and ca ~= cg then
					ca = cg
					_pc(setfpscap, cg)
				end
			end
			cb(144)
			local function ce(cg, cj, cl, co)
				if not cg or not cg.Parent then
					return
				end
				if E and E.Character and cg:IsDescendantOf(E.Character) then
					return
				end
				if cg:IsA("BasePart") then
					if not b9[cg] then
						b9[cg] = { Material = cg.Material, CastShadow = cg.CastShadow, Reflectance = cg.Reflectance }
					end
					if cj and cg.Material ~= Enum.Material.SmoothPlastic then
						cg.Material = Enum.Material.SmoothPlastic
					end
					if cl and cg.CastShadow then
						cg.CastShadow = _F
					end
					if cg.Reflectance ~= 0 then
						cg.Reflectance = 0
					end
				elseif cg:IsA("Decal") or cg:IsA("Texture") then
					if not b9[cg] then
						b9[cg] = { Transparency = cg.Transparency }
					end
					if cj and cg.Transparency ~= 1 then
						cg.Transparency = 1
					end
				elseif
					cg:IsA("ParticleEmitter")
					or cg:IsA("Trail")
					or cg:IsA("Smoke")
					or cg:IsA("Fire")
					or cg:IsA("Sparkles")
					or cg:IsA("Beam")
				then
					if not b9[cg] then
						b9[cg] = { Enabled = cg.Enabled }
					end
					if co and cg.Enabled then
						cg.Enabled = _F
					end
				elseif
					cg:IsA("PostEffect")
					or cg:IsA("BloomEffect")
					or cg:IsA("BlurEffect")
					or cg:IsA("SunRaysEffect")
					or cg:IsA("ColorCorrectionEffect")
				then
					if not b9[cg] then
						b9[cg] = { Enabled = cg.Enabled }
					end
					if cg.Enabled then
						cg.Enabled = _F
					end
				end
			end
			local function cg()
				for cj, cl in _pr(b9) do
					if cj and cj.Parent then
						_pc(function()
							if cl.Material ~= nil then
								cj.Material = cl.Material
							end
							if cl.CastShadow ~= nil then
								cj.CastShadow = cl.CastShadow
							end
							if cl.Reflectance ~= nil then
								cj.Reflectance = cl.Reflectance
							end
							if cl.Transparency ~= nil then
								cj.Transparency = cl.Transparency
							end
							if cl.Enabled ~= nil then
								cj.Enabled = cl.Enabled
							end
						end)
					end
				end
				table.clear(b9)
				_pc(function()
					local cj = workspace:FindFirstChildOfClass("Terrain")
					if cj then
						cj.WaterWaveSize = 0.15
						cj.WaterWaveSpeed = 10
						cj.WaterReflectance = 1
						cj.WaterTransparency = 1
					end
				end)
			end
			e.RestorePerformance = cg
			local cj = workspace.DescendantAdded:Connect(function(cl)
				if b_ then
					local co = be("Performance Mode & Max FPS Cap", "Smooth Plastic Textures")
					local cp = be("Performance Mode & Max FPS Cap", "Disable Shadows & CastShadow")
					local cq = be("Performance Mode & Max FPS Cap", "Disable Particles & Emitters")
					ce(cl, co, cp, cq)
				end
			end)
			_tin(e.Connections, cj)
			local cl = q.RenderStepped:Connect(function()
				local co = e.Settings["Performance Mode & Max FPS Cap_Enabled"] == _T
				local cp = _tn(e.Settings["Performance Mode & Max FPS Cap_Max FPS Cap"]) or 144
				if cp ~= ca then
					cb(cp)
				end
				local cq = co and (be("Performance Mode & Max FPS Cap", "Performance Mode (Low Graphics)") == _T)
				if not cq and not b_ then
					return
				end
				if cq then
					if not b_ then
						b_ = _T
						local cr = be("Performance Mode & Max FPS Cap", "Smooth Plastic Textures")
						local cs = be("Performance Mode & Max FPS Cap", "Disable Shadows & CastShadow")
						local cu = be("Performance Mode & Max FPS Cap", "Disable Particles & Emitters")
						local cw = be("Performance Mode & Max FPS Cap", "Low Water Detail")
						_pc(function()
							settings().Rendering.QualityLevel = 1
						end)
						_pc(function()
							C.GlobalShadows = _F
						end)
						if cw then
							_pc(function()
								local cA = workspace:FindFirstChildOfClass("Terrain")
								if cA then
									cA.WaterWaveSize = 0
									cA.WaterWaveSpeed = 0
									cA.WaterReflectance = 0
									cA.WaterTransparency = 0
								end
							end)
						end
						for _, cA in _ip(workspace:GetDescendants()) do
							ce(cA, cr, cs, cu)
						end
						for _, cA in _ip(C:GetDescendants()) do
							ce(cA, cr, cs, cu)
						end
					end
				else
					if b_ then
						b_ = _F
						cg()
					end
				end
			end)
			_tin(e.Connections, cl)
		end
		function e.InitCharacterCustomization()
			local b9 = {}
			local b_ = _F
			local function ca()
				for cb, ce in _pr(b9) do
					if cb and cb.Parent then
						_pc(function()
							cb.Color = ce.Color
							cb.Material = ce.Material
							cb.Transparency = ce.Transparency
						end)
					end
				end
				table.clear(b9)
				b_ = _F
			end
			e.RestoreCharacter = ca
			local cb = {
				[1] = Enum.Material.SmoothPlastic,
				[2] = Enum.Material.Neon,
				[3] = Enum.Material.ForceField,
				[4] = Enum.Material.Glass,
			}
			local ce = q.RenderStepped:Connect(function()
				if aU(E) then
					if b_ then
						ca()
					end
					return
				end
				local cg = e.Settings["Player Customizer_Enabled"] == _T
				if not cg and not b_ then
					return
				end
				local cj = E and (E.Character or workspace:FindFirstChild(E.Name))
				if not cj then
					return
				end
				if cg then
					b_ = _T
					local cl = be("Player Customizer", "Rainbow") == _T
					local co = _tn(e.Settings["Player Customizer_Body Transparency"]) or 0
					local cp = _mc(co / 100, 0, 1)
					local cq = e.Settings["Choice_SmoothPlastic_Neon_ForceField_Glass"] or 1
					local cr = cb[cq] or Enum.Material.SmoothPlastic
					local cs = be("Player Customizer", "Apply To Accessories")
					local cu
					if cl then
						local cw = _tn(e.Settings["Player Customizer_Rainbow Speed"]) or 5
						local cA = (tick() * (cw / 5)) % 1
						cu = _C3.fromHSV(cA, 0.9, 1.0)
					else
						cu = _cr(255, 255, 255)
						local cv = e.Settings["Player Customizer_Body Color Tint_Color"]
						if _tf(cv) == "Color3" then
							cu = cv
						elseif type(cv) == "table" and #cv >= 3 then
							cu = _cn(cv[1], cv[2], cv[3])
						end
					end
					for _, cw in _ip(cj:GetChildren()) do
						if cw:IsA("BasePart") then
							local cA = cw.Name:lower()
							if
								cw.Name ~= "HumanoidRootPart"
								and cw.Name ~= "RootPart"
								and not cw.Name:find("Root")
								and not cA:find("inter")
								and not cA:find("hitbox")
								and not cA:find("collider")
								and not cA:find("sensor")
								and not cA:find("prompt")
							then
								if not b9[cw] then
									b9[cw] =
										{ Color = cw.Color, Material = cw.Material, Transparency = cw.Transparency }
								end
								cw.Color = cu
								cw.Material = cr
								cw.Transparency = cp
							end
						elseif cs and cw:IsA("Accessory") then
							local cA = cw:FindFirstChildWhichIsA("BasePart")
							if cA and cA.Name ~= "HumanoidRootPart" then
								if not b9[cA] then
									b9[cA] =
										{ Color = cA.Color, Material = cA.Material, Transparency = cA.Transparency }
								end
								cA.Color = cu
								cA.Material = cr
								cA.Transparency = cp
							end
						end
					end
				else
					if b_ then
						ca()
					end
				end
			end)
			_tin(e.Connections, ce)
			if E then
				local cg = E.CharacterAdded:Connect(function()
					table.clear(b9)
					b_ = _F
				end)
				_tin(e.Connections, cg)
			end
		end
		function e.InitAutoParry()
			if e.ParryRing and e.ParryRing.Parent then
				_pc(function()
					e.ParryRing:Destroy()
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
			local b9 = nil
			_pc(function()
				b9 = game:GetService("VirtualInputManager")
			end)
			local b_ = _iw("CylinderHandleAdornment")
			b_.Name = "Katalyst_AutoParryRadius"
			b_.Height = 0.08
			b_.Color3 = _cr(255, 255, 255)
			b_.Transparency = 1
			b_.ZIndex = 5
			b_.AlwaysOnTop = _F
			b_.Visible = _F
			b_.Parent = J
			e.ParryRing = b_
			local ca = nil
			_pc(function()
				ca = _iw("CanvasGroup")
				ca.GroupTransparency = 0
			end)
			if not ca then
				ca = _iw("Frame")
			end
			ca.Name = "Katalyst_ParryOverlay"
			ca.Size = _un(0, 160, 0, 48)
			ca.Position = _un(0.5, -80, 0.84, 0)
			ca.BackgroundColor3 = _cr(10, 10, 12)
			ca.BackgroundTransparency = 0.15
			ca.BorderSizePixel = 0
			ca.ZIndex = 6
			ca.Visible = _F
			ca.Parent = ad
			e.ParryOverlay = ca
			local cb = _iw("UICorner", ca)
			cb.CornerRadius = UDim.new(0, 5)
			local ce = _iw("UIStroke", ca)
			ce.Color = _cr(255, 255, 255)
			ce.Transparency = 0.90
			ce.Thickness = 1
			local cg = _iw("TextLabel", ca)
			cg.Size = _un(1, -70, 0, 14)
			cg.Position = _un(0, 8, 0, 6)
			cg.BackgroundTransparency = 1
			cg.Font = Enum.Font.GothamBold
			cg.Text = "PARRY STATUS"
			cg.TextSize = 10
			cg.TextColor3 = _cr(160, 160, 165)
			cg.TextXAlignment = Enum.TextXAlignment.Left
			local cj = _iw("TextLabel", ca)
			cj.Size = _un(0, 62, 0, 14)
			cj.Position = _un(1, -70, 0, 6)
			cj.BackgroundTransparency = 1
			cj.Font = Enum.Font.GothamBold
			cj.Text = "READY"
			cj.TextSize = 10
			cj.TextColor3 = _cr(255, 255, 255)
			cj.TextXAlignment = Enum.TextXAlignment.Right
			local cl = _iw("Frame", ca)
			cl.Size = _un(1, -16, 0, 5)
			cl.Position = _un(0, 8, 0, 28)
			cl.BackgroundColor3 = _cr(26, 26, 30)
			cl.BorderSizePixel = 0
			local co = _iw("UICorner", cl)
			co.CornerRadius = UDim.new(0, 3)
			local cp = _iw("Frame", cl)
			cp.Size = _un(1, 0, 1, 0)
			cp.BackgroundColor3 = _cr(255, 255, 255)
			cp.BorderSizePixel = 0
			local cq = _iw("UICorner", cp)
			cq.CornerRadius = UDim.new(0, 3)
			e.RegisterSavedPosition("UI_Pos_ParryOverlay", ca, _un(0.5, -80, 0.84, 0))
			e.MakeDraggableHud(ca, nil, { PosKey = "UI_Pos_ParryOverlay" })
			local cr = 0.0
			local cs = 14.0
			local cu = _F
			local cw = _F
			local cA = _F
			local cB = 0
			local cC = 60
			local cD = 0
			local cE = nil
			local cF = nil
			local cG = nil
			local function cH()
				_pc(function()
					local cI = ReplicatedStorage:FindFirstChild("Remotes")
					local cJ = cI and cI:FindFirstChild("Items")
					local cK = cJ and (cJ:FindFirstChild("Parrying Dagger") or cJ:FindFirstChild("ParryingDagger"))
					if cK then
						cE = cK:FindFirstChild("parry")
						cF = cK:FindFirstChild("parryResult")
					end
					local cL = cI and cI:FindFirstChild("Mechanics")
					if cL then
						cG = cL:FindFirstChild("Slow")
					end
				end)
				if not cE then
					for _, cI in _ip(ReplicatedStorage:GetDescendants()) do
						if cI.Name == "parry" and cI:IsA("RemoteEvent") then
							cE = cI
							break
						end
					end
				end
				if not cF then
					for _, cI in _ip(ReplicatedStorage:GetDescendants()) do
						if cI.Name == "parryResult" and cI:IsA("RemoteEvent") then
							cF = cI
							break
						end
					end
				end
				if not cG then
					for _, cI in _ip(ReplicatedStorage:GetDescendants()) do
						if cI.Name == "Slow" and (cI:IsA("RemoteEvent") or cI:IsA("BindableEvent")) then
							cG = cI
							break
						end
					end
				end
			end
			cH()
			local function cI()
				_pc(function()
					if not cF or not cF.Parent then
						cH()
					end
					if cF then
						local cJ = cF.OnClientEvent:Connect(function(cK, cd, cL, cM, cN)
							if cN and cN ~= E.Character then
								return
							end
							if cM == _T then
								cw = _F
								cu = _F
								cA = _F
								cB = 0
							elseif cL == _T then
								cw = _T
								cu = _T
								cA = _F
								cB = math.huge
							else
								cw = _F
								local cO = _tn(cd)
								if cO and cO > 0 then
									cC = cO
									cu = _T
									cA = _F
									cB = tick() + cO
								else
									cA = _F
									cu = _F
									cB = 0
								end
							end
						end)
						_tin(e.Connections, cJ)
					end
				end)
			end
			cI()
			local function cJ()
				local cv = e.Settings["Auto Parry_Radius Color_Color"]
				if _tf(cv) == "Color3" then
					return cv
				end
				if type(cv) == "table" and #cv >= 3 then
					return _cn(cv[1], cv[2], cv[3])
				end
				return _cr(255, 255, 255)
			end
			local function cK()
				local cv = e.Settings["Auto Parry_In-Range Color_Color"]
				if _tf(cv) == "Color3" then
					return cv
				end
				if type(cv) == "table" and #cv >= 3 then
					return _cn(cv[1], cv[2], cv[3])
				end
				return _cr(255, 55, 60)
			end
			local function cL(cM)
				if not cM then
					return nil
				end
				local cN = cM:FindFirstChild("Parrying Dagger")
					or cM:FindFirstChild("ParryingDagger")
					or cM:FindFirstChild("Parry Dagger")
				if not cN then
					local bp = E:FindFirstChildOfClass("Backpack")
					cN = bp
						and (
							bp:FindFirstChild("Parrying Dagger")
							or bp:FindFirstChild("ParryingDagger")
							or bp:FindFirstChild("Parry Dagger")
						)
				end
				if not cN then
					for _, cO in _ip(cM:GetChildren()) do
						if cO:IsA("Tool") and (_sfi(cO.Name:lower(), "parry") or _sfi(cO.Name:lower(), "dagger")) then
							cN = cO
							break
						end
					end
				end
				if not cN then
					local bp = E:FindFirstChildOfClass("Backpack")
					if bp then
						for _, cO in _ip(bp:GetChildren()) do
							if
								cO:IsA("Tool") and (_sfi(cO.Name:lower(), "parry") or _sfi(cO.Name:lower(), "dagger"))
							then
								cN = cO
								break
							end
						end
					end
				end
				return cN
			end
			local function cM(cN, cO, cP)
				if not cN or not cO or not cP or cO.Health <= 0 then
					return _F
				end
				if cA then
					return _F
				end
				if cw then
					return _F
				end
				if cu and tick() < cB then
					return _F
				end
				if (tick() - cD) < 0.95 then
					return _F
				end
				if CollectionService and CollectionService:HasTag(cN, "Silenced") then
					return _F
				end
				if
					cN:GetAttribute("Trapped")
					or E:GetAttribute("IsDead")
					or cN:GetAttribute("IsCarried")
					or cN:GetAttribute("IsHooked")
				then
					return _F
				end
				local cQ = cN:FindFirstChild("CheckInterractable")
				if cQ then
					for _, cR in _ip({
						"isVaulting",
						"isSliding",
						"isDroppingPallet",
						"isRepairing",
						"isHealing",
						"isUnhooking",
						"isExiting",
					}) do
						if cQ:GetAttribute(cR) == _T then
							return _F
						end
					end
				end
				return _T
			end
			local function cN(cO, cP, cQ, cR)
				cD = tick()
				cA = _T
				local cS = cL(cO)
				if cS and cS.Parent ~= cO then
					cS.Parent = cO
					if cP then
						_pc(function()
							cP:EquipTool(cS)
						end)
					end
				end
				if cR and cQ then
					_pc(function()
						local cT = _vn(cR.X, cQ.Position.Y, cR.Z)
						cQ.CFrame = _CF.lookAt(cQ.Position, cT)
					end)
				end
				if _tf(getgc) == "function" then
					_pc(function()
						for _, cT in _ip(getgc(_T)) do
							if
								type(cT) == "table"
								and type(cT.Parry) == "function"
								and (_rg(cT, "parryEvent") or _rg(cT, "daggerFolder") or _rg(cT, "tool"))
							then
								cT.isParryResolving = _F
								cT.isParryOnCooldown = _F
								cT.isParryLocked = _F
								_pc(cT.Parry, cT)
								break
							end
						end
					end)
				end
				if be("Network Desync", "Sync On Action / Parry") then
					if e.ResyncDesyncPosition then
						e.ResyncDesyncPosition()
					end
				end
				_pc(function()
					local cT = cE
					if not cT or not cT.Parent then
						cH()
						cT = cE
					end
					if cT then
						cT:FireServer(cO)
					end
					if cG then
						_pc(function()
							cG:Fire(0, 1, 0)
						end)
					end
				end)
				if e.ResyncDesyncSilent and be("Network Desync", "Sync On Action / Parry") ~= _F then
					_pc(e.ResyncDesyncSilent)
				end
				_pc(function()
					if cS and cS:IsA("Tool") then
						cS:Activate()
					end
					local cT = cP and cP:FindFirstChildOfClass("Animator")
					if cT and cS then
						local cU = cS:GetAttribute("useanim") or "109133187196613"
						local cV = _smt(_ts(cU), "%d+") or "109133187196613"
						local cW = _iw("Animation")
						cW.AnimationId = "rbxassetid://" .. cV
						local cX = cT:LoadAnimation(cW)
						cX.Priority = Enum.AnimationPriority.Action4
						cX:Play(0.05, 1, 1)
					end
				end)
				_pc(function()
					local cT = E:FindFirstChildOfClass("PlayerGui")
					local cU = cT and cT:FindFirstChild("Survivor-mob")
					if cU then
						local cV = cU:FindFirstChild("Controls") or cU
						for _, cW in _ip(cV:GetDescendants()) do
							local cX = cW.Name:lower()
							if cW:IsA("GuiButton") and (cX:find("parry") or cX:find("dagger")) then
								local cY = cW.AbsolutePosition + (cW.AbsoluteSize / 2)
								local cZ = {
									UserInputType = Enum.UserInputType.MouseButton1,
									UserInputState = Enum.UserInputState.End,
									KeyCode = Enum.KeyCode.Unknown,
									Position = _vn(cY.X, cY.Y, 0),
									Delta = _V3.zero,
								}
								_pc(function()
									firesignal(cW.MouseButton1Down, cY.X, cY.Y)
								end)
								_pc(function()
									firesignal(cW.MouseButton1Click)
								end)
								_pc(function()
									firesignal(cW.Activated, cZ, 1)
								end)
								_pc(function()
									cW.MouseButton1Down:Fire(cY.X, cY.Y)
								end)
								_pc(function()
									cW.MouseButton1Click:Fire()
								end)
							end
						end
					end
				end)
				_pc(function()
					if b9 and z.GamepadEnabled then
						for _, cT in _ip({ Enum.KeyCode.ButtonR1, Enum.KeyCode.ButtonR2, Enum.KeyCode.ButtonY }) do
							_pc(function()
								b9:SendKeyEvent(_T, cT, _F, game)
								_tkd(0.04, function()
									_pc(function()
										b9:SendKeyEvent(_F, cT, _F, game)
									end)
								end)
							end)
						end
					end
				end)
				_pc(function()
					local cT = game:GetService("ContextActionService")
					for _, cU in _ip({ "item", "Item", "parry", "Parry", "Dagger", "dagger" }) do
						_pc(function()
							cT:CallFunction(cU, Enum.UserInputState.Begin, nil)
							_tkd(0.04, function()
								_pc(function()
									cT:CallFunction(cU, Enum.UserInputState.End, nil)
								end)
							end)
						end)
					end
				end)
				_tkd(0.85, function()
					if cA then
						cA = _F
					end
				end)
			end
			if e.Settings["Auto Parry_Bind"] == "E" then
				aq("Auto Parry_Bind", "None")
				if e.Setters["Auto Parry_Bind"] then
					_pc(e.Setters["Auto Parry_Bind"], "None")
				end
			end
			local cO = {}
			local cP = 0
			local function cQ()
				local cR = tick()
				if (cR - cP) < 0.5 and #cO > 0 then
					local cS = _T
					for _, k in _ip(cO) do
						if not k or not k.Parent then
							cS = _F
							break
						end
					end
					if cS then
						return cO
					end
				end
				cP = cR
				table.clear(cO)
				for _, p in _ip(G:GetPlayers()) do
					if p ~= E then
						local cS = aU(p)
						if not cS then
							if p:GetAttribute("Role") == "Killer" or p:GetAttribute("IsKiller") == _T then
								cS = _T
							elseif
								p.Character
								and (
									p.Character:GetAttribute("Role") == "Killer"
									or p.Character:GetAttribute("IsKiller") == _T
									or p.Character:GetAttribute("MorphedKiller") ~= nil
								)
							then
								cS = _T
							end
						end
						if not cS then
							local cT = p.Team
							if cT then
								local cU = cT.Name:lower()
								if
									cU:find("killer")
									or cU:find("slasher")
									or cU:find("hunter")
									or cU:find("monster")
								then
									cS = _T
								end
							end
						end
						if cS and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
							_tin(cO, p.Character)
						end
					end
				end
				if #cO == 0 then
					local cS = workspace:FindFirstChild("Killers")
					if cS then
						for _, cT in _ip(cS:GetChildren()) do
							if
								cT:IsA("Model")
								and cT:FindFirstChildOfClass("Humanoid")
								and cT:FindFirstChild("HumanoidRootPart")
							then
								_tin(cO, cT)
							end
						end
					end
				end
				if #cO == 0 then
					for _, c in _ip(workspace:GetChildren()) do
						if c:IsA("Model") and c ~= E.Character then
							local cS = _F
							if
								c:FindFirstChild("MorphedKiller")
								or c:GetAttribute("MorphedKiller")
								or (CollectionService and CollectionService:HasTag(c, "Killer"))
							then
								cS = _T
							else
								local cT = c.Name:lower()
								if
									cT == "killer"
									or _sfi(cT, "slasher")
									or _sfi(cT, "veil")
									or _sfi(cT, "stalker")
									or _sfi(cT, "masked")
									or _sfi(cT, "abysswalker")
								then
									cS = _T
								end
							end
							if cS and c:FindFirstChildOfClass("Humanoid") and c:FindFirstChild("HumanoidRootPart") then
								_tin(cO, c)
							end
						end
					end
				end
				return cO
			end
			e.GetCachedKillers = cQ
			local function cR(cS)
				if not cS then
					return _F
				end
				local cT = (cS.Name or ""):lower()
				local cU = cS.Animation
				local cV = cU and (cU.Name or ""):lower() or ""
				local cW = cU and _smt(_ts(cU.AnimationId), "%d+") or ""
				if cW == "100014992013740" then
					return _T
				end
				if
					cT:find("idle")
					or cT:find("walk")
					or cT:find("run")
					or cT:find("locomotion")
					or cT:find("crouch")
					or cT:find("jump")
					or cT:find("fall")
				then
					return _F
				end
				if
					cV:find("idle")
					or cV:find("walk")
					or cV:find("run")
					or cV:find("locomotion")
					or cV:find("crouch")
					or cV:find("jump")
					or cV:find("fall")
				then
					return _F
				end
				if
					cT:find("vault")
					or cT:find("break")
					or cT:find("pallet")
					or cT:find("carry")
					or cT:find("hook")
					or cT:find("pickup")
					or cT:find("drop")
				then
					return _F
				end
				if
					cT:find("attack")
					or cT:find("slash")
					or cT:find("swing")
					or cT:find("m1")
					or cT:find("m2")
					or cT:find("lunge")
					or cT:find("strike")
					or cT:find("heavy")
					or cT:find("hit")
					or cT:find("slice")
					or cT:find("chop")
					or cT:find("stab")
				then
					return _T
				end
				if
					cV:find("attack")
					or cV:find("slash")
					or cV:find("swing")
					or cV:find("m1")
					or cV:find("m2")
					or cV:find("lunge")
					or cV:find("strike")
					or cV:find("heavy")
					or cV:find("hit")
					or cV:find("slice")
					or cV:find("chop")
					or cV:find("stab")
				then
					return _T
				end
				local cX = cS.Priority
				if
					cX == Enum.AnimationPriority.Action
					or cX == Enum.AnimationPriority.Action2
					or cX == Enum.AnimationPriority.Action3
					or cX == Enum.AnimationPriority.Action4
				then
					return _T
				end
				return _F
			end
			local cS = {}
			local cT = ""
			local cU = nil
			local cV = -1
			local cW = aX
			local function cX()
				cu = _F
				cw = _F
				cA = _F
				cB = 0
				cC = 60
				cD = 0
				cT = ""
				cU = nil
				cV = -1
				if cj then
					cj.Text = "READY"
					cj.TextColor3 = _cr(255, 255, 255)
				end
				if cp then
					cp.Size = _un(1, 0, 1, 0)
					cp.BackgroundColor3 = _cr(255, 255, 255)
				end
				e.ParryLiveStatus = "READY"
				e.ParryLiveColor = _cr(255, 255, 255)
			end
			e.ResetParryState = cX
			local function cY(c)
				if not c then
					return
				end
				_pc(function()
					local cZ = c:FindFirstChildWhichIsA("Humanoid") or c:WaitForChild("Humanoid", 5)
					if cZ then
						cZ.Died:Connect(cX)
					end
				end)
			end
			_pc(function()
				E:GetPropertyChangedSignal("Team"):Connect(cX)
				local cZ = E:FindFirstChild("Team")
				if cZ then
					cZ.ChildAdded:Connect(cX)
					cZ.ChildRemoved:Connect(cX)
					if cZ:IsA("ValueBase") then
						cZ.Changed:Connect(cX)
					end
				end
				E.CharacterAdded:Connect(function(c0)
					cX()
					_tks(cY, c0)
				end)
				if E.Character then
					_tks(cY, E.Character)
				end
			end)
			local cZ = q.RenderStepped:Connect(function(dt)
				if aX ~= cW then
					cW = aX
					cX()
				end
				if aU(E) or not aW(E) then
					if cw or cu or cA then
						cX()
					end
					if b_.Visible then
						b_.Visible = _F
					end
					if ca.Visible then
						ca.Visible = _F
					end
					e.ParryLiveStatus = nil
					cr = 0.0
					return
				end
				local c0 = (e.Settings["Auto Parry_Enabled"] == _T)
				if not c0 then
					if b_.Visible then
						b_.Visible = _F
					end
					if ca.Visible then
						ca.Visible = _F
					end
					e.ParryLiveStatus = nil
					cr = 0.0
					return
				end
				local c5 = _tn(e.Settings["Auto Parry_Parry Radius"]) or 14
				local c6 = be("Auto Parry", "View Parry Radius") == _T
				local c7 = be("Auto Parry", "View Radius In-Range") == _T
				local c8 = be("Auto Parry", "Face Directional Check") == _T
				local c9 = be("Auto Parry", "Parry Cooldown Overlay") == _T
				local c_ = _tn(e.Settings["Auto Parry_Overlay Type"]) or 1
				local da = _tn(e.Settings["Auto Parry_Directional Angle"]) or 80
				local db = E.Character or workspace:FindFirstChild(E.Name)
				local dd = db and (db:FindFirstChild("HumanoidRootPart") or db:FindFirstChild("Torso"))
				local de = db and db:FindFirstChildWhichIsA("Humanoid")
				local df = db and dd and de and (de.Health > 0)
				if not df and (cw or cu or cA) then
					cX()
				end
				if c9 and df then
					local dg = (c_ == 2)
					if dg then
						if ca.Visible then
							ca.Visible = _F
						end
					else
						if not ca.Visible then
							ca.Visible = _T
						end
					end
					local dh = "READY"
					local di = _cr(255, 255, 255)
					local dj = 1.0
					if cA then
						dh = "PARRYING"
						di = _cr(255, 200, 50)
						dj = 1.0
					elseif cw then
						dh = "LOCKED"
						di = _cr(255, 55, 60)
						dj = 0.0
					elseif cu and cB > tick() then
						local dl = cB - tick()
						local dm = _mx(1, cC)
						dj = _mc(1 - (dl / dm), 0, 1)
						dh = _sf("%.1fs", dl)
						di = _cr(200, 200, 205)
					end
					e.ParryLiveStatus = dh
					e.ParryLiveColor = di
					if not dg then
						if cT ~= dh then
							cT = dh
							cj.Text = dh
						end
						if cU ~= di then
							cU = di
							cj.TextColor3 = di
							cp.BackgroundColor3 = di
						end
						local dl = _mf(dj * 100) / 100
						if cV ~= dl then
							cV = dl
							cp.Size = _un(dj, 0, 1, 0)
						end
					end
				else
					if ca.Visible then
						ca.Visible = _F
					end
					e.ParryLiveStatus = nil
				end
				local dg = df and cQ() or {}
				local dh = nil
				local di = math.huge
				local dj = _F
				if df and dd then
					for _, k in _ip(dg) do
						local dl = k:FindFirstChild("HumanoidRootPart") or k:FindFirstChild("Torso") or k.PrimaryPart
						local dm = k:FindFirstChildOfClass("Humanoid")
						if dl and dm and dm.Health > 0 then
							local d = (dl.Position - dd.Position).Magnitude
							if d < di then
								di = d
								dh = k
							end
						end
					end
					if dh and di <= c5 then
						local dl = dh:FindFirstChild("HumanoidRootPart") or dh:FindFirstChild("Torso") or dh.PrimaryPart
						if dl then
							local dm = _T
							if c8 then
								local dp = dd.Position - dl.Position
								local dq = _vn(dp.X, 0, dp.Z)
								if dq.Magnitude > 0.05 then
									dq = dq.Unit
									local dr = _vn(dl.CFrame.LookVector.X, 0, dl.CFrame.LookVector.Z).Unit
									local ds = _mc(dr:Dot(dq), -1, 1)
									local du = math.deg(math.acos(ds))
									if du > da then
										dm = _F
									end
								end
							end
							if dm then
								dj = _T
							end
						end
					end
				end
				cs = cs + (c5 - cs) * _mc(dt * 12, 0, 1)
				local dl = _F
				if c6 and df then
					if c7 then
						dl = dj
					else
						dl = _T
					end
				end
				local dm = dl and 0.55 or 0.0
				cr = cr + (dm - cr) * _mc(dt * 7, 0, 1)
				if cr > 0.005 and df then
					local dp = workspace.CurrentCamera or J
					if dp and b_.Parent ~= dp then
						b_.Parent = dp
					end
					b_.Visible = _T
					b_.Adornee = dd
					b_.CFrame = _cf(0, -2.5, 0) * _ca(_mr(90), 0, 0)
					b_.Radius = cs
					b_.InnerRadius = _mx(0, cs - 0.3)
					local dq = cJ()
					b_.Color3 = dq
					b_.Transparency = 1 - cr
				else
					if b_.Visible then
						b_.Visible = _F
					end
				end
				if not c0 or not df then
					return
				end
				if not dh or di > cs then
					return
				end
				local dp = dh:FindFirstChild("HumanoidRootPart") or dh:FindFirstChild("Torso") or dh.PrimaryPart
				local dq = dh:FindFirstChildOfClass("Humanoid")
				if not dp or not dq or dq.Health <= 0 then
					return
				end
				if c8 then
					local dr = dd.Position - dp.Position
					local ds = _vn(dr.X, 0, dr.Z)
					if ds.Magnitude > 0.05 then
						ds = ds.Unit
						local du = _vn(dp.CFrame.LookVector.X, 0, dp.CFrame.LookVector.Z).Unit
						local dw = _mc(du:Dot(ds), -1, 1)
						local dA = math.deg(math.acos(dw))
						if dA > da then
							return
						end
					end
				end
				local dr = dq:FindFirstChildOfClass("Animator")
				if dr and not cS[dr] then
					cS[dr] = _T
					local ds = dr.AnimationPlayed:Connect(function(du)
						if cR(du) and cM(db, de, dd) then
							local dw = (dp.Position - dd.Position).Magnitude
							if dw <= cs then
								cN(db, de, dd, dp.Position)
							end
						end
					end)
					_tin(e.Connections, ds)
				end
				if cM(db, de, dd) then
					local ds = _F
					if dr then
						for _, du in _ip(dr:GetPlayingAnimationTracks()) do
							if cR(du) then
								ds = _T
								break
							end
						end
					end
					if not ds then
						if
							dh:GetAttribute("Attacking") == _T
							or dh:GetAttribute("m1") == _T
							or dh:GetAttribute("M1") == _T
							or dh:GetAttribute("m2") == _T
							or dh:GetAttribute("M2") == _T
							or dh:GetAttribute("Slash") == _T
							or dh:GetAttribute("Slashing") == _T
							or dh:GetAttribute("Swing") == _T
							or dh:GetAttribute("AbysswalkerSlashViewmodelLevel") == _T
							or dh:GetAttribute("Lunge") == _T
							or dh:GetAttribute("Lunging") == _T
							or dh:GetAttribute("HeavyAttacking") == _T
						then
							ds = _T
						end
					end
					if ds then
						cN(db, de, dd, dp.Position)
					end
				end
			end)
			_tin(e.Connections, cZ)
		end
		function e.InitRiotShield()
			local b9 = q.RenderStepped:Connect(function()
				if aU(E) then
					return
				end
				if e.IsPremium ~= _T then
					return
				end
				local b_ = (e.Settings["Riot Shield_Enabled"] == _T)
				if not b_ then
					return
				end
				local ca = be("Riot Shield", "Enhanced Steering") ~= _F
				local cb = _tn(e.Settings["Riot Shield_Rush Speed Multiplier"]) or 1.00
				local ce = E.Character or workspace:FindFirstChild(E.Name)
				local cg = ce and (ce:FindFirstChild("HumanoidRootPart") or ce.PrimaryPart)
				local cj = ce and ce:FindFirstChildWhichIsA("Humanoid")
				if not ce or not cg or not cj or cj.Health <= 0 then
					return
				end
				local cl = cg:FindFirstChild("RushVelocity")
				if cl and cl:IsA("LinearVelocity") then
					if ca or cb > 1.001 then
						local co = workspace.CurrentCamera or J
						local cp = co and co.CFrame or _cf()
						local cq = cp.LookVector
						local cr = _vn(cq.X, 0, cq.Z)
						local cs = cj.MoveDirection
						local cu = nil
						if cs.Magnitude > 0.1 then
							cu = _vn(cs.X, 0, cs.Z).Unit
						elseif cr.Magnitude > 0.01 then
							cu = cr.Unit
						end
						if cu then
							local cw = cl.VectorVelocity.Magnitude
							local cA = _mx(cw, 10)
							local cB = cA * _mc(cb, 1.00, 1.20)
							if ca then
								cl.VectorVelocity = cu * cB
								cg.CFrame = _CF.lookAt(cg.Position, cg.Position + cu)
							elseif cb > 1.001 and cw > 0.5 then
								local cC = cl.VectorVelocity.Unit
								cl.VectorVelocity = cC * cB
							end
						end
					end
				end
			end)
			_tin(e.Connections, b9)
			function e.ToggleRiotShield(b_)
				if b_ == _T and e.IsPremium ~= _T then
					ae("Premium Required", "Riot Shield is exclusive to Premium tier users.", "warning")
					return
				end
				aq("Riot Shield_Enabled", b_)
			end
		end
		function e.InitAbysswalkerAutoDodge()
			local b9 = nil
			_pc(function()
				b9 = game:GetService("VirtualInputManager")
			end)
			local b_ = game:GetService("ContextActionService")
			local ca = _iw("CylinderHandleAdornment")
			ca.Name = "Katalyst_AbysswalkerRadius"
			ca.Height = 0.08
			ca.Color3 = _cr(255, 255, 255)
			ca.Transparency = 1
			ca.ZIndex = 5
			ca.AlwaysOnTop = _F
			ca.Visible = _F
			_pc(function()
				ca.Parent = workspace.CurrentCamera or J
			end)
			e.DodgeRing = ca
			local cb = 0.0
			local ce = 28.0
			local cg = _F
			local cj = 0
			local function cl()
				local cv = e.Settings["Abysswalker_Radius Color_Color"]
				if _tf(cv) == "Color3" then
					return cv
				end
				if type(cv) == "table" and #cv >= 3 then
					return _cn(cv[1], cv[2], cv[3])
				end
				return _cr(255, 255, 255)
			end
			local function co(cp)
				local cq = E.Character or workspace:FindFirstChild(E.Name)
				local cr = cq and cq:FindFirstChildWhichIsA("Humanoid")
				_pc(function()
					if cq and cr then
						cq:SetAttribute("Crouching", cp)
						local cs = ReplicatedStorage:FindFirstChild("Remotes")
						local cu = cs
							and cs:FindFirstChild("Mechanics")
							and cs.Mechanics:FindFirstChild("ChangeAttribute")
						if cu then
							cu:FireServer("Crouchingserver", cp)
						end
						if cp then
							local cw = cs and cs:FindFirstChild("Chase") and cs.Chase:FindFirstChild("Runevent")
							if cw then
								cw:FireServer(cq, _F)
							end
							cq:SetAttribute("Sprinting", _F)
						end
						cr:ChangeState(Enum.HumanoidStateType.Landed)
					end
				end)
				_pc(function()
					local cs = E:FindFirstChildOfClass("PlayerGui")
					local cu = cs and cs:FindFirstChild("Survivor-mob")
					local cw = cu and (cu:FindFirstChild("Controls") or cu)
					local cA = cw and (cw:FindFirstChild("crouch") or cw:FindFirstChild("Crouch"))
					if cA and cA:IsA("GuiButton") then
						local cB = cA.AbsolutePosition + (cA.AbsoluteSize * 0.5)
						if cp then
							_pc(function()
								cA.MouseButton1Down:Fire(cB.X, cB.Y)
							end)
							_pc(function()
								cA.MouseButton1Click:Fire()
							end)
						else
							_pc(function()
								cA.MouseButton1Up:Fire(cB.X, cB.Y)
							end)
						end
					end
				end)
				_pc(function()
					if b9 then
						b9:SendKeyEvent(cp, Enum.KeyCode.C, _F, game)
						b9:SendKeyEvent(cp, Enum.KeyCode.LeftControl, _F, game)
						b9:SendKeyEvent(cp, Enum.KeyCode.ButtonB, _F, game)
					end
				end)
				_pc(function()
					local cs = cp and Enum.UserInputState.Begin or Enum.UserInputState.End
					b_:CallFunction("crouch", cs, nil)
					b_:CallFunction("Crouch", cs, nil)
				end)
			end
			local function cp(cq)
				if cg then
					return
				end
				cg = _T
				cj = tick()
				co(_T)
				_tkd(cq, function()
					co(_F)
					cg = _F
				end)
			end
			local cq = nil
			local cr = 0
			local function cs()
				local cu = tick()
				if cq and cq.Parent and (cu - cr) < 0.5 then
					return cq
				end
				cr = cu
				for _, p in _ip(G:GetPlayers()) do
					if p ~= E and aU(p) then
						local c = p.Character or workspace:FindFirstChild(p.Name)
						if c and c.Parent then
							cq = c
							return c
						end
					end
				end
				local cw = workspace:FindFirstChild("Killers")
				if cw then
					for _, cA in _ip(cw:GetChildren()) do
						if cA:IsA("Model") and cA:FindFirstChildOfClass("Humanoid") then
							cq = cA
							return cA
						end
					end
				end
				for _, c in _ip(workspace:GetChildren()) do
					if c:FindFirstChild("MorphedKiller") or (c:IsA("Model") and c.Name == "Killer") then
						cq = c
						return c
					end
				end
				cq = nil
				return nil
			end
			local cu = {}
			local cw = q.RenderStepped:Connect(function(dt)
				if aU(E) or e.IsPremium ~= _T then
					if ca.Visible then
						ca.Visible = _F
					end
					cb = 0.0
					return
				end
				local cA = (e.IsPremium == _T) and (e.Settings["Abysswalker_Enabled"] == _T)
				if not cA then
					if ca.Visible then
						ca.Visible = _F
					end
					cb = 0.0
					return
				end
				local cB = be("Abysswalker", "Auto Dodge") == _T
				local cC = _tn(e.Settings["Abysswalker_Dodge Radius"]) or 28
				local cD = be("Abysswalker", "Visualize Radius") == _T
				local cE = _tn(e.Settings["Abysswalker_Dodge Duration"]) or 0.8
				local cF = cl()
				local cG = E.Character or workspace:FindFirstChild(E.Name)
				local cH = cG and (cG:FindFirstChild("HumanoidRootPart") or cG:FindFirstChild("Torso"))
				local cI = cG and cG:FindFirstChildWhichIsA("Humanoid")
				local cJ = cG and cH and cI and (cI.Health > 0) and not aU(E)
				ce = ce + (cC - ce) * _mc(dt * 12, 0, 1)
				local cK = (cD and cJ) and 0.55 or 0.0
				cb = cb + (cK - cb) * _mc(dt * 7, 0, 1)
				if cb > 0.005 and cJ then
					local cL = workspace.CurrentCamera or J
					if cL and ca.Parent ~= cL then
						ca.Parent = cL
					end
					ca.Visible = _T
					ca.Adornee = cH
					ca.CFrame = _cf(0, -2.5, 0) * _ca(_mr(90), 0, 0)
					ca.Radius = ce
					ca.InnerRadius = _mx(0, ce - 0.3)
					ca.Color3 = cF
					ca.Transparency = 1 - cb
				else
					ca.Visible = _F
				end
				if not cB or not cJ then
					return
				end
				local cL = cs()
				if not cL then
					return
				end
				local cM = cL:FindFirstChild("HumanoidRootPart") or cL:FindFirstChild("Torso") or cL.PrimaryPart
				local cN = cL:FindFirstChildWhichIsA("Humanoid")
				if not cM or not cN or cN.Health <= 0 then
					return
				end
				local cO = (cM.Position - cH.Position).Magnitude
				if cO > ce then
					return
				end
				local cP = cN:FindFirstChildOfClass("Animator")
				if cP and not cu[cP] then
					cu[cP] = _T
					local cQ = cP.AnimationPlayed:Connect(function(cR)
						local id = cR.Animation and cR.Animation.AnimationId or ""
						if _sfi(id, "100014992013740") or cR.Name == "slash" then
							if (tick() - cj) > 1.8 then
								local cS = (cM.Position - cH.Position).Magnitude
								if cS <= ce then
									cp(cE)
								end
							end
						end
					end)
					_tin(e.Connections, cQ)
				end
				if (tick() - cj) > 1.8 then
					local cQ = _F
					if cP then
						for _, cR in _ip(cP:GetPlayingAnimationTracks()) do
							local id = cR.Animation and cR.Animation.AnimationId or ""
							if _sfi(id, "100014992013740") or cR.Name == "slash" then
								cQ = _T
								break
							end
						end
					end
					if not cQ and cL:GetAttribute("AbysswalkerSlashViewmodelLevel") == _T then
						cQ = _T
					end
					if cQ then
						cp(cE)
					end
				end
			end)
			_tin(e.Connections, cw)
		end
		function e.InitVeilSpearEngine()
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
			local ReplicatedStorage = ReplicatedStorage or game:GetService("ReplicatedStorage")
			local CollectionService = CollectionService or game:GetService("CollectionService")
			local b9 = nil
			local b_ = 0
			local ca = {
				Speed = 165.0,
				Gravity = _vn(0, -98.0999984741211, 0),
				GravityY = 98.0999984741211,
				SpawnOffset = 3.0,
				MinChargeTime = 0.4,
				FullChargeTime = 1.0,
				SegmentsCount = 48,
				StepDt = 0.052,
				StripThickness = 0.09,
			}
			local function cb()
				if b9 then
					return b9
				end
				local ce = os.clock()
				if (ce - b_) < 1.0 then
					return nil
				end
				b_ = ce
				local ok, cg = _pc(function()
					local cj = ReplicatedStorage:FindFirstChild("Modules")
					local cl = cj and cj:FindFirstChild("Killers")
					local co = cl and cl:FindFirstChild("Veil")
					local cp = co and co:FindFirstChild("SpearMath")
					if cp then
						return require(cp)
					end
					return nil
				end)
				if ok and type(cg) == "table" then
					b9 = cg
					if type(cg.Speed) == "number" and cg.Speed > 10 then
						ca.Speed = cg.Speed
					end
					if _tf(cg.Gravity) == "Vector3" and _ma(cg.Gravity.Y) > 1 then
						ca.Gravity = cg.Gravity
						ca.GravityY = _ma(cg.Gravity.Y)
					elseif type(cg.Gravity) == "number" and _ma(cg.Gravity) > 1 then
						ca.GravityY = _ma(cg.Gravity)
						ca.Gravity = _vn(0, -ca.GravityY, 0)
					end
					if type(cg.SpawnOffset) == "number" and cg.SpawnOffset >= 0 then
						ca.SpawnOffset = cg.SpawnOffset
					end
					if type(cg.MinChargeTime) == "number" and cg.MinChargeTime > 0 then
						ca.MinChargeTime = cg.MinChargeTime
					end
					local cj = cg.FullChargeTime or cg.MaxChargeTime
					if type(cj) == "number" and cj > ca.MinChargeTime then
						ca.FullChargeTime = cj
					end
				end
				return b9
			end
			local ce = { "Head", "Torso", "UpperTorso", "LowerTorso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }
			local cg = { "X", "Y", "Z" }
			local function cj(cl, co, cf, cp)
				local v1 = cf:PointToObjectSpace(cl)
				local v2 = cf:VectorToObjectSpace(co)
				local cq = 0
				local cr = 1
				for i = 1, 3 do
					local cs = cg[i]
					local v3 = v1[cs]
					local v4 = v2[cs]
					local v5 = cp[cs] * 0.5
					if _ma(v4) < 1e-08 then
						if v3 < -v5 or v3 > v5 then
							return nil
						end
					else
						local v6 = (-v5 - v3) / v4
						local v7 = (v5 - v3) / v4
						if v7 < v6 then
							local cu = v7
							v7 = v6
							v6 = cu
						end
						cq = _mx(cq, v6)
						cr = _mn(cr, v7)
						if cr < cq then
							return nil
						end
					end
				end
				return cq
			end
			local cl = _iw("Folder")
			cl.Name = "Katalyst_Veil3D"
			cl.Parent = workspace
			e.VeilTrajectoryContainer = cl
			local co = _iw("Folder")
			co.Name = "Katalyst_VeilTrail"
			co.Parent = workspace
			e.VeilTrailHolder = co
			local cp = table.create(ca.SegmentsCount)
			for i = 1, ca.SegmentsCount do
				local p = _iw("Part")
				p.Name = "VeilBar_" .. i
				p.Anchored = _T
				p.CanCollide = _F
				p.CanTouch = _F
				p.CanQuery = _F
				p.CastShadow = _F
				p.Material = Enum.Material.SmoothPlastic
				p.Transparency = 1
				p.Size = _vn(ca.StripThickness, ca.StripThickness, 1)
				p.CFrame = _cf(0, -99999, 0)
				p.Parent = cl
				cp[i] = p
			end
			local cq = _iw("Part")
			cq.Name = "VeilHitMarker"
			cq.Shape = Enum.PartType.Ball
			cq.Size = _vn(0.26, 0.26, 0.26)
			cq.Anchored = _T
			cq.CanCollide = _F
			cq.CanTouch = _F
			cq.CanQuery = _F
			cq.CastShadow = _F
			cq.Material = Enum.Material.SmoothPlastic
			cq.Transparency = 1
			cq.CFrame = _cf(0, -99999, 0)
			cq.Parent = cl
			local cr = _iw("Frame")
			cr.Name = "Veil_FOVCircle"
			cr.AnchorPoint = _v2(0.5, 0.5)
			cr.BackgroundTransparency = 1
			cr.BorderSizePixel = 0
			cr.ZIndex = 3
			cr.Visible = _F
			cr.Parent = ad
			e.VeilFOVCircle = cr
			local cs = _iw("UICorner", cr)
			cs.CornerRadius = UDim.new(1, 0)
			local cu = _iw("UIStroke", cr)
			cu.Thickness = 1.2
			cu.Color = _cr(255, 255, 255)
			cu.Transparency = 0.7
			local cw = _iw("Frame")
			cw.Name = "Veil_CrossIndicator"
			cw.AnchorPoint = _v2(0.5, 0.5)
			cw.Size = _un(0, 28, 0, 28)
			cw.BackgroundTransparency = 1
			cw.ZIndex = 4
			cw.Visible = _F
			cw.Parent = ad
			e.VeilCrossIndicator = cw
			local cA = _iw("Frame", cw)
			cA.AnchorPoint = _v2(0.5, 0.5)
			cA.Position = _un(0.5, 0, 0.5, 0)
			cA.Size = _un(0, 24, 0, 2)
			cA.BackgroundColor3 = _cr(255, 255, 255)
			cA.BorderSizePixel = 0
			cA.ZIndex = 4
			local cB = _iw("Frame", cw)
			cB.AnchorPoint = _v2(0.5, 0.5)
			cB.Position = _un(0.5, 0, 0.5, 0)
			cB.Size = _un(0, 2, 0, 24)
			cB.BackgroundColor3 = _cr(255, 255, 255)
			cB.BorderSizePixel = 0
			cB.ZIndex = 4
			local cC = 0
			local cD = _RP.new()
			cD.FilterType = Enum.RaycastFilterType.Exclude
			cD.IgnoreWater = _T
			local cE = {}
			local cF = table.create(ca.SegmentsCount + 1)
			local cG = {}
			local cH = {
				ActiveTarget = nil,
				CalculatedLaunchDir = nil,
				TargetPart = nil,
				PredictedHitPos = nil,
				FlightTime = 0,
				LastValidLaunchDir = nil,
				LastValidTarget = nil,
				LastValidTime = 0,
				RecentThrowDir = nil,
				RecentThrowTime = 0,
			}
			local cI = {
				IsCharging = _F,
				ChargeStartTime = 0,
				CurrentChargeDuration = ca.FullChargeTime,
				MaxChargeReached = _F,
				RemoteCharging = _F,
				RemoteChargeStartTime = 0,
				LastChar = nil,
			}
			local function cJ(cK)
				if not cK then
					return _F
				end
				if cK:IsA("BasePart") then
					return cK.Transparency < 0.5
				end
				local cL = cK:FindFirstChild("Spear") or cK:FindFirstChild("SpearHandle")
				if cL and cL:IsA("BasePart") and cL.Transparency < 0.5 then
					return _T
				end
				for _, cM in _ip(cK:GetDescendants()) do
					if cM:IsA("BasePart") and cM.Transparency < 0.5 then
						return _T
					end
				end
				return _F
			end
			local function cK(cL)
				if not cL then
					return _F
				end
				if
					cL:FindFirstChild("Spear")
					or cL:GetAttribute("PierceWall") ~= nil
					or cL:GetAttribute("ThroughTheVeil") ~= nil
					or cL:GetAttribute("InVeil") ~= nil
					or cL:GetAttribute("Spears") ~= nil
					or cL:GetAttribute("spearmode") ~= nil
					or cL:GetAttribute("SpearMode") ~= nil
					or cL:GetAttribute("VeilSpearEquipped") ~= nil
				then
					return _T
				end
				if _tf(a5) == "function" and a5(cL) == "Veil" then
					return _T
				end
				local cM = workspace.CurrentCamera or J
				local vm = cM
					and (cM:FindFirstChild("VM") or cM:FindFirstChild("ViewModel") or cM:FindFirstChild("Viewmodel"))
				if vm and (vm:FindFirstChild("Spear") or vm:FindFirstChild("Harpoon")) then
					return _T
				end
				return _F
			end
			local function cL(cM)
				if not cM then
					return _F
				end
				if cI.IsCharging or cI.RemoteCharging then
					return _T
				end
				if
					cM:GetAttribute("spearmode") == _T
					or cM:GetAttribute("Spearmode") == _T
					or cM:GetAttribute("SpearMode") == _T
					or cM:GetAttribute("VeilSpearEquipped") == _T
					or cM:GetAttribute("PierceWall") == _T
					or cM:GetAttribute("ChargingSpear") == _T
					or cM:GetAttribute("SpearCharging") == _T
				then
					return _T
				end
				local cN = cM:FindFirstChild("Spear")
				if cN and cJ(cN) then
					return _T
				end
				local cO = cM:FindFirstChildOfClass("Tool")
				if cO then
					local cP = cO.Name:lower()
					if _sfi(cP, "spear", 1, _T) or _sfi(cP, "harpoon", 1, _T) then
						return _T
					end
				end
				local cP = workspace.CurrentCamera or J
				local vm = cP
					and (cP:FindFirstChild("VM") or cP:FindFirstChild("ViewModel") or cP:FindFirstChild("Viewmodel"))
				if vm then
					local cQ = vm:FindFirstChild("Spear") or vm:FindFirstChild("Harpoon")
					if cQ and cJ(cQ) then
						return _T
					end
				end
				return _F
			end
			local cM = nil
			local function cN(cO)
				if not cO then
					return _F, 0
				end
				local cP = (cO:GetAttribute("ChargingSpear") == _T or cO:GetAttribute("SpearCharging") == _T)
				local cQ = _tn(cO:GetAttribute("ChargeStartTime") or cO:GetAttribute("VeilChargeStart")) or 0
				if cP and cQ > 0 then
					return _T, cQ
				end
				local cR = cO:FindFirstChild("Animations")
				if not cR then
					return _F, 0
				end
				if not cM or (_tf(getfenv) == "function" and getfenv(cM).script ~= cR) then
					cM = nil
					if _tf(getgc) == "function" then
						for _, f in _ip(getgc()) do
							if type(f) == "function" and (not islclosure or islclosure(f)) then
								if
									debug
									and debug.info
									and debug.info(f, "n") == "endAttack"
									and getfenv(f).script == cR
								then
									cM = f
									break
								end
							end
						end
					end
				end
				if cM and debug and debug.getupvalues then
					local ok, cS = _pc(debug.getupvalues, cM)
					if ok and cS then
						local cT = (cS[2] == _T)
						local cU = _tn(cS[9]) or 0
						return cT, cU
					end
				end
				return _F, 0
			end
			local function cO(cP)
				if cP ~= cI.LastChar then
					cI.LastChar = cP
					cI.IsCharging = _F
					cI.RemoteCharging = _F
					cI.ChargeStartTime = 0
					cI.RemoteChargeStartTime = 0
					cI.MaxChargeReached = _F
					cI.CurrentChargeDuration = ca.FullChargeTime
				end
				local cQ = workspace:GetServerTimeNow()
				local cR, cS = cN(cP)
				local cT = 0
				if cR and cS > 0 then
					cT = cS
				elseif cI.RemoteCharging and cI.RemoteChargeStartTime > 0 then
					if (cQ - cI.RemoteChargeStartTime) <= 8.0 then
						cT = cI.RemoteChargeStartTime
					else
						cI.RemoteCharging = _F
						cI.RemoteChargeStartTime = 0
					end
				end
				if cT > 0 then
					if not cI.IsCharging or cI.ChargeStartTime ~= cT then
						cI.IsCharging = _T
						cI.ChargeStartTime = cT
						cI.CurrentChargeDuration = ca.MinChargeTime
						cI.MaxChargeReached = _F
					end
					local cU = _mx(0, cQ - cI.ChargeStartTime)
					local cV = _mc(cU, ca.MinChargeTime, ca.FullChargeTime)
					if cV > cI.CurrentChargeDuration then
						cI.CurrentChargeDuration = cV
					end
					if cI.CurrentChargeDuration >= ca.FullChargeTime then
						cI.MaxChargeReached = _T
						cI.CurrentChargeDuration = ca.FullChargeTime
					end
				else
					if cI.IsCharging then
						cI.IsCharging = _F
						cI.ChargeStartTime = 0
						cI.MaxChargeReached = _F
					end
					cI.CurrentChargeDuration = ca.FullChargeTime
				end
				return cI.IsCharging, cI.CurrentChargeDuration
			end
			local function cP(cQ, cR, cS)
				local cT = (cR - cQ).Magnitude
				if cT < 1.0 then
					return
				end
				local cU = _iw("Part")
				cU.Name = "SpearRibbonTrail"
				cU.Anchored = _T
				cU.CanCollide = _F
				cU.CanTouch = _F
				cU.CanQuery = _F
				cU.CastShadow = _F
				cU.Material = Enum.Material.SmoothPlastic
				cU.Color = _cr(255, 255, 255)
				cU.Transparency = 1
				cU.Size = _vn(0.02, 0.02, cT)
				cU.CFrame = _CF.lookAt((cQ + cR) * 0.5, cR)
				cU.Parent = co
				local cV = A:Create(
					cU,
					_tw(0.12, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
					{ Transparency = 0.72, Size = _vn(0.22, 0.06, cT) }
				)
				cV:Play()
				_tkd(0.65, function()
					if not cU.Parent then
						return
					end
					local cW = A:Create(
						cU,
						_tw(0.50, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
						{ Transparency = 1, Size = _vn(0.01, 0.01, cT) }
					)
					cW:Play()
					cW.Completed:Connect(function()
						cU:Destroy()
					end)
				end)
			end
			local function cQ()
				local cR = tick()
				if cH.ActiveTarget ~= nil and cH.CalculatedLaunchDir then
					return cH.CalculatedLaunchDir
				end
				if cH.LastValidLaunchDir and (cR - cH.LastValidTime <= 0.6) then
					return cH.LastValidLaunchDir
				end
				if cH.RecentThrowDir and (cR - cH.RecentThrowTime <= 0.35) then
					return cH.RecentThrowDir
				end
				return nil
			end
			local function cR(cS)
				if not cS then
					return nil
				end
				local cT = cS:FindFirstChild("Spear")
				if cT then
					if cT:IsA("BasePart") and cT.Transparency < 0.5 then
						return cT.Position
					end
					local cU = cT:FindFirstChild("Spear") or cT:FindFirstChild("SpearHandle")
					if cU and cU:IsA("BasePart") and cU.Transparency < 0.5 then
						return cU.Position
					end
					for _, cV in _ip(cT:GetDescendants()) do
						if cV:IsA("BasePart") and cV.Transparency < 0.5 then
							return cV.Position
						end
					end
				end
				local cU = workspace.CurrentCamera or J
				local vm = cU
					and (cU:FindFirstChild("VM") or cU:FindFirstChild("ViewModel") or cU:FindFirstChild("Viewmodel"))
				if vm then
					local cV = vm:FindFirstChild("Spear") or vm:FindFirstChild("Harpoon")
					if cV then
						if cV:IsA("BasePart") and cV.Transparency < 0.5 then
							return cV.Position
						end
						local cW = cV:FindFirstChildWhichIsA("BasePart", _T)
						if cW and cW.Transparency < 0.5 then
							return cW.Position
						end
					end
				end
				local cV = cS:FindFirstChild("RightHand") or cS:FindFirstChild("Right Arm")
				if cV and cV:IsA("BasePart") then
					return cV.Position
				end
				if J then
					return J.CFrame.Position + J.CFrame.LookVector * ca.SpawnOffset
				end
				return nil
			end
			local cS = _F
			local cT = 0
			local function cU()
				if cS then
					return
				end
				local cV = os.clock()
				if (cV - cT) < 1.0 then
					return
				end
				cT = cV
				cS = _T
				_pc(function()
					local cW = ReplicatedStorage:FindFirstChild("Modules")
					local cX = cW and cW:FindFirstChild("World")
					local cY = cX and cX:FindFirstChild("ProjectileVisualsClient")
					if not cY then
						cS = _F
						return
					end
					local pv = require(cY)
					if not pv or type(pv.predict) ~= "function" then
						cS = _F
						return
					end
					if pv._hypnosisPredictHooked then
						return
					end
					pv._hypnosisPredictHooked = _T
					local cZ = pv.predict
					pv.predict = function(c0, c5, c6, c7, c8, c9, c_)
						if e._Unloaded or e._Teleporting then
							return cZ(c0, c5, c6, c7, c8, c9, c_)
						end
						local da = (c0 == E.Character)
						local db = c7
						local dd = (e.IsPremium == _T)
							and (e.Settings["Veil_Enabled"] == _T)
							and (be("Veil", "Spear Silent Aim") == _T)
						local de = cQ()
						if da and dd and de then
							db = de
						end
						local df = (table.pack or function(...)
							return { n = _sl("#", ...), ... }
						end)(cZ(c0, c5, c6, db, c8, c9, c_))
						if da then
							_tks(function()
								_pc(function()
									local dg = cR(c0) or (c6 + db * ca.SpawnOffset)
									local dh = dg
									local di = db * ca.Speed
									local dt = 0.04
									local dj = dh + di * 1.5
									local dl = _RP.new()
									dl.FilterType = Enum.RaycastFilterType.Exclude
									dl.FilterDescendantsInstances = { c0, cl, co }
									for _ = 1, 45 do
										local dm = dh + di * dt + 0.5 * ca.Gravity * (dt * dt)
										di = di + ca.Gravity * dt
										local dp = workspace:Raycast(dh, dm - dh, dl)
										if dp then
											dj = dp.Position
											break
										end
										dh = dm
									end
									cP(dg, dj, 1.2)
								end)
							end)
						end
						return (table.unpack or unpack)(df, 1, df.n)
					end
				end)
			end
			local function cV(cW)
				if not cW then
					return _F
				end
				if cW:GetAttribute("Killer") == _T or cW:GetAttribute("IsKiller") == _T then
					return _T
				end
				if CollectionService then
					local ok, cX = _pc(function()
						return CollectionService:HasTag(cW, "Killer")
					end)
					if ok and cX then
						return _T
					end
				end
				if _tf(cW.HasTag) == "function" then
					local ok, cX = _pc(cW.HasTag, cW, "Killer")
					if ok and cX then
						return _T
					end
				end
				return _F
			end
			local function cW(cX)
				table.clear(cG)
				local cY = G:GetPlayers()
				for _, p in _ip(cY) do
					if p ~= E and p.Character and p.Character ~= cX then
						local c = p.Character
						local cZ = (_tf(aU) == "function" and aU(p)) or cV(c)
						if not cZ and not c:GetAttribute("Knocked") and not c:GetAttribute("IsHooked") then
							local c0 = c:FindFirstChildOfClass("Humanoid")
							local c5 = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso")
							local c6 = c:FindFirstChild("Head")
							if c0 and c0.Health > 0 and c5 and c6 then
								local c7 = {}
								for _, c8 in _ip(ce) do
									local pt = c:FindFirstChild(c8)
									if pt and pt:IsA("BasePart") and pt.Transparency < 1 then
										_tin(c7, pt)
									end
								end
								if #c7 > 0 then
									_tin(
										cG,
										{
											char = c,
											root = c5,
											head = c6,
											rootPos = c5.Position,
											headPos = c6.Position,
											velocity = c5.AssemblyLinearVelocity or c5.Velocity or _vn(),
											parts = c7,
										}
									)
								end
							end
						end
					end
				end
				local cZ = {}
				if CollectionService then
					_pc(function()
						cZ = CollectionService:GetTagged("SurvivorBot") or {}
					end)
				end
				for _, c0 in _ip(cZ) do
					if
						c0:IsA("Model")
						and c0 ~= cX
						and not c0:GetAttribute("Knocked")
						and not c0:GetAttribute("IsHooked")
						and not cV(c0)
					then
						local c5 = c0:FindFirstChildOfClass("Humanoid")
						local c6 = c0:FindFirstChild("HumanoidRootPart") or c0:FindFirstChild("Torso")
						local c7 = c0:FindFirstChild("Head")
						if c5 and c5.Health > 0 and c6 and c7 then
							local c8 = {}
							for _, c9 in _ip(ce) do
								local pt = c0:FindFirstChild(c9)
								if pt and pt:IsA("BasePart") and pt.Transparency < 1 then
									_tin(c8, pt)
								end
							end
							if #c8 > 0 then
								_tin(
									cG,
									{
										char = c0,
										root = c6,
										head = c7,
										rootPos = c6.Position,
										headPos = c7.Position,
										velocity = c6.AssemblyLinearVelocity or c6.Velocity or _vn(),
										parts = c8,
									}
								)
							end
						end
					end
				end
			end
			local function cX(cY, cZ, c0, c5)
				local g = ca.GravityY
				local v = _mx(10, c5)
				local c6 = ca.SpawnOffset
				local c7 = cZ - cY
				local c8 = (c7.Magnitude > 1e-4) and c7.Unit or _vn(0, 0, -1)
				local p0 = cY + c8 * c6
				local t = _mc((cZ - p0).Magnitude / v, 0.01, 2.0)
				local c9 = cZ
				for _ = 1, 4 do
					c9 = cZ + c0 * t
					p0 = cY + c8 * c6
					local c_ = c9 - p0
					if c_.Magnitude < 1e-4 then
						break
					end
					local x = _vn(c_.X, 0, c_.Z).Magnitude
					local y = c_.Y
					if x < 0.001 then
						c8 = c_.Unit
						t = _mc(_ma(y) / v, 0.01, 2.0)
					else
						local v2 = v * v
						local da = v2 * v2 - g * (g * x * x + 2 * y * v2)
						if da >= 0 then
							local db = (v2 - _mq(da)) / (g * x)
							local dd = 1 / _mq(1 + db * db)
							local de = db * dd
							local df = _vn(c_.X, 0, c_.Z) / x
							c8 = df * dd + _vn(0, de, 0)
							t = _mc(x / _mx(1e-4, v * dd), 0.01, 2.0)
						else
							c8 = c_.Unit
							t = _mc(c_.Magnitude / v, 0.01, 2.0)
						end
					end
				end
				return c8, c9, t
			end
			local function cY(cZ)
				if not J then
					return nil
				end
				local vp = J.ViewportSize
				local c0 = _v2(vp.X / 2, vp.Y / 2)
				local c5 = nil
				local c6 = math.huge
				local c7 = cH.ActiveTarget and cH.ActiveTarget.char
				local c8 = nil
				local c9 = math.huge
				for _, t in _ip(cG) do
					local c_ = t.head and t.head.Position or t.rootPos
					local sp, da = J:WorldToViewportPoint(c_)
					if da and sp.Z > 0 then
						local db = _v2(sp.X, sp.Y)
						local dd = (db - c0).Magnitude
						if dd <= cZ then
							if c7 and t.char == c7 then
								c8 = t
								c9 = dd
							end
							if dd < c6 then
								c6 = dd
								c5 = t
							end
						end
					end
				end
				if c8 and c9 <= (c6 + 18) then
					return c8
				end
				return c5
			end
			local cZ = {
				"Direction",
				"direction",
				"Dir",
				"dir",
				"LookVector",
				"lookVector",
				"lookVec",
				"LookVec",
				"AimDir",
				"aimDir",
			}
			local c0 = { "Velocity", "velocity", "Vel", "vel" }
			local c5 = { "CFrame", "cframe" }
			local function c6(c7, c8)
				local c9 = _F
				for i = 1, #c7 do
					local v = c7[i]
					if type(v) == "table" then
						for _, dk in _ip(cZ) do
							if v[dk] ~= nil then
								v[dk] = c8
								c9 = _T
							end
						end
						for _, vk in _ip(c0) do
							local vv = v[vk]
							if _tf(vv) == "Vector3" then
								v[vk] = c8 * vv.Magnitude
								c9 = _T
							end
						end
						for _, ck in _ip(c5) do
							local cv = v[ck]
							if _tf(cv) == "CFrame" then
								v[ck] = _CF.lookAt(cv.Position, cv.Position + c8)
								c9 = _T
							end
						end
					elseif _tf(v) == "Vector3" then
						local c_ = v.Magnitude
						if c_ > 0.1 and _ma(c_ - 1.0) <= 0.15 then
							c7[i] = c8
							c9 = _T
						end
					end
				end
				if not c9 then
					for i = 1, #c7 do
						local v = c7[i]
						if _tf(v) == "CFrame" then
							c7[i] = _CF.lookAt(v.Position, v.Position + c8)
							c9 = _T
						end
					end
				end
				if not c9 then
					local c_ = J and J.CFrame.Position
					local da = E and E.Character
					local db = da and (da:FindFirstChild("HumanoidRootPart") or da:FindFirstChild("Torso"))
					local dd = db and db.Position
					for i = 1, #c7 do
						local v = c7[i]
						if _tf(v) == "Vector3" then
							local de = (c_ and (v - c_).Magnitude < 30) or (dd and (v - dd).Magnitude < 30)
							if not de then
								c7[i] = (v.Magnitude > 2.0) and (c8 * v.Magnitude) or c8
								c9 = _T
								break
							end
						end
					end
				end
				if not c9 and type(c7[1]) == "table" then
					c7[1].Direction = c8
				end
			end
			local c7 = _F
			local function c8()
				if c7 or e._VeilHookInstalled then
					return
				end
				local c9 = ReplicatedStorage:FindFirstChild("Remotes")
				local c_ = c9 and c9:FindFirstChild("Killers") and c9.Killers:FindFirstChild("Veil")
				local da = c_ and c_:FindFirstChild("Spearthrow")
				local db = c_ and c_:FindFirstChild("SpearState")
				local dd = e._SafeHookNamecall(function(de, self, ...)
					local df = getnamecallmethod()
					if (df ~= "FireServer" and df ~= "fireServer") or _tf(self) ~= "Instance" then
						return de(self, ...)
					end
					local dg = self.Name
					if dg == "KingScourgeHit" then
						if
							aW(E)
							and not aU(E)
							and (e.Settings["Auto Skill Check_Enabled"] == _T or e.Settings["Auto Skill Check Engine_Enabled"] == _T)
							and (e.Settings["Auto Skill Check_During Kings Scourge"] ~= _F)
						then
							local dh = { ... }
							if dh[2] == "fail" then
								dh[2] = "success"
							end
							return de(self, (table.unpack or unpack)(dh))
						end
						return de(self, ...)
					elseif self == db or dg == "SpearState" then
						local dh = { ... }
						local di = type(dh[1]) == "string" and dh[1]:lower() or nil
						if di == "charge" or di == "start" then
							local dj = _tn(dh[3]) or _tn(dh[2]) or workspace:GetServerTimeNow()
							cI.RemoteCharging = _T
							cI.RemoteChargeStartTime = dj
							cI.IsCharging = _T
							cI.ChargeStartTime = dj
							cI.CurrentChargeDuration = ca.MinChargeTime
							cI.MaxChargeReached = _F
						elseif di == "cancel" or di == "stop" or di == "end" then
							cI.RemoteCharging = _F
							cI.RemoteChargeStartTime = 0
							cI.IsCharging = _F
							cI.ChargeStartTime = 0
							cI.MaxChargeReached = _F
							cI.CurrentChargeDuration = ca.FullChargeTime
						end
						return de(self, (table.unpack or unpack)(dh))
					elseif self == da or dg == "Spearthrow" then
						local dh = { ... }
						cI.RemoteCharging = _F
						cI.RemoteChargeStartTime = 0
						cI.IsCharging = _F
						cI.ChargeStartTime = 0
						cI.MaxChargeReached = _F
						cI.CurrentChargeDuration = ca.FullChargeTime
						local di = (e.IsPremium == _T)
							and (e.Settings["Veil_Enabled"] == _T)
							and (be("Veil", "Spear Silent Aim") == _T)
						if di then
							local dj = cQ()
							if dj then
								c6(dh, dj)
								cH.RecentThrowDir = dj
								cH.RecentThrowTime = tick()
								cH.LastValidLaunchDir = nil
								cH.LastValidTarget = nil
							end
						end
						return de(self, (table.unpack or unpack)(dh))
					end
					return de(self, ...)
				end)
				if dd then
					c7 = _T
					e._VeilHookInstalled = _T
				end
			end
			local function c9()
				local cv = e.Settings["Veil_Trajectory Color_Color"]
				if _tf(cv) == "Color3" then
					return cv
				end
				if type(cv) == "table" and #cv >= 3 then
					return _cn(cv[1], cv[2], cv[3])
				end
				return _cr(215, 225, 235)
			end
			local function c_()
				local cv = e.Settings["Veil_On-Target Color_Color"]
				if _tf(cv) == "Color3" then
					return cv
				end
				if type(cv) == "table" and #cv >= 3 then
					return _cn(cv[1], cv[2], cv[3])
				end
				return _cr(255, 55, 60)
			end
			local da = _F
			local function db()
				if da then
					da = _F
					for i = 1, ca.SegmentsCount do
						cp[i].Transparency = 1
						cp[i].CFrame = _cf(0, -99999, 0)
					end
					cq.Transparency = 1
				end
			end
			local function dd(de)
				if cr.Visible then
					cr.Visible = _F
				end
				if cw.Visible then
					cw.Visible = _F
				end
				db()
				if de then
					cH.ActiveTarget = nil
					cH.CalculatedLaunchDir = nil
				end
			end
			local de = q.RenderStepped:Connect(function(df)
				if e._Unloaded or e._Teleporting then
					return
				end
				local dg = (e.IsPremium == _T) and (e.Settings["Veil_Enabled"] == _T)
				local dh = E and E.Character
				local di = dg and cL(dh) or _F
				local dj = dg and (aU(E) or di or cK(dh)) or _F
				local dl = aW(E)
				if not c7 then
					local dm = (e.Settings["Auto Skill Check_Enabled"] == _T)
						or (e.Settings["Auto Skill Check Engine_Enabled"] == _T)
					if dj or (dl and dm and not aU(E)) then
						c8()
					end
				end
				if not dg then
					dd(_T)
					return
				end
				if dj then
					cb()
					cU()
				end
				local dm = be("Veil", "Spear Silent Aim") == _T
				local dp = be("Veil", "3D Spear Trajectory") == _T
				local dq = be("Veil", "Noclip Trajectory") == _T
				local dr = be("Veil", "Show FOV Circle") == _T
				local ds = _tn(e.Settings["Veil_Silent Aim FOV"]) or 140
				local du = c9()
				local dw = c_()
				local dA = workspace.CurrentCamera or J
				J = dA
				local vp = dA and dA.ViewportSize or _v2(1920, 1080)
				local cx = _mf(vp.X * 0.5)
				local cy = _mf(vp.Y * 0.5)
				if not dh or not di or not J then
					dd(_T)
					return
				end
				if dr and dm then
					cr.Visible = _T
					cr.Position = _un(0, cx, 0, cy)
					cr.Size = _un(0, ds * 2, 0, ds * 2)
					cu.Color = (cH.ActiveTarget ~= nil) and dw or _cr(255, 255, 255)
					cu.Transparency = 0.65
				else
					cr.Visible = _F
				end
				cW(dh)
				local _, dB = cO(dh)
				local dC = _mc(dB * ca.Speed, 1, ca.Speed)
				local dD = nil
				if dm then
					dD = cY(ds)
				end
				cH.ActiveTarget = dD
				if dD and dD.head then
					local sp, dE = J:WorldToViewportPoint(dD.head.Position)
					if dE and sp.Z > 0 then
						cw.Visible = _T
						cw.Position = _un(0, sp.X, 0, sp.Y)
						cC = (cC + df * 180) % 360
						cw.Rotation = cC
					else
						cw.Visible = _F
					end
					local dF = J.CFrame.Position
					local dG = dD.root and (dD.root.AssemblyLinearVelocity or dD.root.Velocity) or dD.velocity or _vn()
					local dH, dI, dJ = cX(dF, dD.head.Position, dG, dC)
					cH.CalculatedLaunchDir = dH
					cH.PredictedHitPos = dI
					cH.FlightTime = dJ
					cH.LastValidLaunchDir = dH
					cH.LastValidTarget = dD
					cH.LastValidTime = tick()
				else
					cw.Visible = _F
					cH.CalculatedLaunchDir = nil
					cH.PredictedHitPos = nil
				end
				if not dp then
					db()
					return
				end
				local dE = J.CFrame
				local dF = dE.LookVector
				local dG = dE.Position + dF * ca.SpawnOffset
				local dH = dF * dC
				local dI = ca.Gravity
				local dt = ca.StepDt
				local dJ = ca.SegmentsCount
				cF[1] = dG
				for i = 1, dJ do
					local t = i * dt
					cF[i + 1] = dG + dH * t + 0.5 * dI * (t * t)
				end
				local dK = (dm and dD ~= nil)
				local dL = nil
				local dM = dJ
				for dN = 1, dJ do
					local p1 = cF[dN]
					local p2 = cF[dN + 1]
					local dO = p2 - p1
					local dP = dO.Magnitude
					if dP > 0.0001 then
						local dQ = dO / dP
						for _, dR in _ip(cG) do
							local dS = dR.rootPos - p1
							local dT = dS:Dot(dQ)
							if dT >= -3 and dT <= dP + 3 then
								local dU = p1 + dQ * _mc(dT, 0, dP)
								local dV = (dR.rootPos - dU).Magnitude
								if dV <= 8.5 then
									local dW = 1
									local dX = nil
									for _, dY in _ip(dR.parts) do
										local dZ = cj(p1, dO, dY.CFrame, dY.Size)
										if dZ and dZ < dW then
											dW = dZ
											dX = dY
										end
									end
									if dX then
										dK = _T
										dL = p1 + dO * dW
										dM = dN
										break
									end
								end
							end
						end
						if dK and dL then
							break
						end
					end
				end
				if not dq and not dL then
					cE[1] = dh
					cE[2] = J
					cE[3] = cl
					cE[4] = co
					cD.FilterDescendantsInstances = cE
					for i = 1, dJ do
						local p1 = cF[i]
						local p2 = cF[i + 1]
						local dN = workspace:Raycast(p1, p2 - p1, cD)
						if dN then
							local dO = dN.Instance
							if dO and dO.CanCollide and dO.Transparency < 0.95 then
								dL = dN.Position
								dM = i
								break
							end
						end
					end
				end
				da = _T
				local dN = dK and dw or du
				local dO = dK and 0.32 or 0.45
				for i = 1, dJ do
					local p = cp[i]
					if i <= dM then
						local p1 = cF[i]
						local p2 = (i == dM and dL) or cF[i + 1]
						if p2 then
							local dP = p2 - p1
							local dQ = dP.Magnitude
							if dQ > 0.001 then
								p.Size = _vn(ca.StripThickness, ca.StripThickness, dQ)
								p.CFrame = _CF.lookAt(p1 + dP * 0.5, p2)
								p.Color = dN
								p.Transparency = dO
							else
								p.Transparency = 1
							end
						else
							p.Transparency = 1
						end
					else
						p.Transparency = 1
						p.CFrame = _cf(0, -99999, 0)
					end
				end
				local dP = dL or (dq and cF[dJ + 1] or nil)
				if dP then
					cq.Position = dP
					cq.Color = dN
					cq.Size = dK and _vn(0.32, 0.32, 0.32) or _vn(0.24, 0.24, 0.24)
					cq.Transparency = dO
				else
					cq.Transparency = 1
				end
			end)
			_tin(e.Connections, de)
		end
		function e.InitGuiChanger()
			if e.GuiChangerContainer and e.GuiChangerContainer.Parent then
				_pc(function()
					e.GuiChangerContainer:Destroy()
				end)
			end
			e.GuiChanger = {
				Tracked = {},
				HiddenList = {},
				SelectedEntry = nil,
				HoverEntry = nil,
				ActiveCategory = "All",
				MoveMode = _F,
				OutlinesVisible = _T,
				SnapGrid = 10,
				CategoryOffsets = {
					["All"] = { X = 0, Y = 0, Scale = 1.0, Transparency = 0 },
					["Item Slot"] = { X = 0, Y = 0, Scale = 1.0, Transparency = 0 },
					["Objectives"] = { X = 0, Y = 0, Scale = 1.0, Transparency = 0 },
					["Stamina Bar"] = { X = 0, Y = 0, Scale = 1.0, Transparency = 0 },
					["Health / State"] = { X = 0, Y = 0, Scale = 1.0, Transparency = 0 },
					["Controls"] = { X = 0, Y = 0, Scale = 1.0, Transparency = 0 },
					["Team Status"] = { X = 0, Y = 0, Scale = 1.0, Transparency = 0 },
				},
				Toolbar = nil,
				SelectionBox = nil,
				HoverBox = nil,
				ActionToolbar = nil,
				HiddenDrawer = nil,
				HitCatcher = nil,
				Container = nil,
				Connections = {},
			}
			local function b9()
				if e._Unloaded or e._Teleporting then
					return _F
				end
				return (e.IsPremium == _T) and (e.Settings["GUI Changer_Enabled"] == _T)
			end
			local b_ = _iw("ScreenGui")
			b_.Name = "Katalyst_GuiChangerContainer"
			b_.ResetOnSpawn = _F
			b_.DisplayOrder = 999900
			b_.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			b_.IgnoreGuiInset = _F
			b_.Enabled = _F
			if _tf(gethui) == "function" then
				_pc(function()
					b_.Parent = gethui()
				end)
			end
			if not b_.Parent then
				_pc(function()
					b_.Parent = B
				end)
			end
			if not b_.Parent then
				local ca = E and E:FindFirstChildOfClass("PlayerGui")
				if ca then
					_pc(function()
						b_.Parent = ca
					end)
				end
			end
			e.GuiChangerContainer = b_
			e.GuiChanger.Container = b_
			local function ca(cb)
				if not cb then
					return _T
				end
				if
					cb == e.ScreenGui
					or cb == e.GuiChangerContainer
					or cb == e.OverlaysContainer
					or cb == e.EspContainer
				then
					return _T
				end
				if e.ScreenGui and cb:IsDescendantOf(e.ScreenGui) then
					return _T
				end
				if b_ and cb:IsDescendantOf(b_) then
					return _T
				end
				if cb:FindFirstAncestorOfClass("BillboardGui") or cb:FindFirstAncestorOfClass("SurfaceGui") then
					return _T
				end
				local ce = cb
				while ce and ce ~= game and not ce:IsA("PlayerGui") do
					local cg = ce.Name:lower()
					if
						cg:find("katalyst")
						or cg:find("coregui")
						or cg:find("chat")
						or cg:find("freecam")
						or cg:find("robloxgui")
						or cg:find("devtools")
						or cg:find("console")
						or cg:find("prompt")
						or cg:find("skillcheck")
						or cg:find("loading")
						or cg:find("teleport")
						or cg:find("transition")
						or cg:find("cutscene")
						or cg:find("fade")
						or cg:find("touchgui")
					then
						return _T
					end
					ce = ce.Parent
				end
				return _F
			end
			local function cb(ce)
				if not ce or not ce:IsA("GuiObject") then
					return _F
				end
				if ce.Size.X.Scale >= 0.85 and ce.Size.Y.Scale >= 0.85 then
					return _T
				end
				local cg = workspace.CurrentCamera
				local vp = cg and cg.ViewportSize or _v2(1920, 1080)
				if vp.X > 0 and vp.Y > 0 then
					local as = ce.AbsoluteSize
					if as.X >= (vp.X * 0.85) and as.Y >= (vp.Y * 0.85) then
						return _T
					end
				end
				return _F
			end
			local function ce(cg)
				local p = cg and cg.Parent
				if not p then
					return _F
				end
				if
					p:FindFirstChildOfClass("UIListLayout")
					or p:FindFirstChildOfClass("UIGridLayout")
					or p:FindFirstChildOfClass("UITableLayout")
					or p:FindFirstChildOfClass("UIPageLayout")
				then
					return _T
				end
				return _F
			end
			local function cg(cj)
				if not cj or not cj:IsA("GuiObject") or cj:IsA("UIComponent") then
					return _F
				end
				if ca(cj) then
					return _F
				end
				if ce(cj) then
					return _F
				end
				if cb(cj) then
					return _F
				end
				local cl = cj.Parent
				if not cl then
					return _F
				end
				if cl:IsA("ScreenGui") then
					return not ca(cl)
				end
				if cl:IsA("GuiObject") and cb(cl) then
					local co = cl.Parent
					if co and co:IsA("ScreenGui") and not ca(co) then
						return _T
					end
					if co and co:IsA("GuiObject") and cb(co) then
						local cp = co.Parent
						if cp and cp:IsA("ScreenGui") and not ca(cp) then
							return _T
						end
					end
				end
				return _F
			end
			local function cj(cl)
				local co = cl
				while co and co ~= workspace and not co:IsA("PlayerGui") do
					local cp = co.Name:lower()
					if
						cp:find("item")
						or cp:find("slot")
						or cp:find("inventory")
						or cp:find("tool")
						or cp:find("activeitem")
						or cp:find("ability")
						or cp:find("power")
						or cp:find("weapon")
					then
						return "Item Slot"
					elseif
						cp:find("gen")
						or cp:find("generator")
						or cp:find("objective")
						or cp:find("progress")
						or cp:find("motor")
						or cp:find("machine")
						or cp:find("repair")
					then
						return "Objectives"
					elseif
						cp:find("stamina")
						or cp:find("sprint")
						or cp:find("energy")
						or cp:find("run")
						or cp:find("exhaust")
					then
						return "Stamina Bar"
					elseif
						cp:find("health")
						or cp:find("state")
						or cp:find("heart")
						or cp:find("terror")
						or cp:find("bleed")
						or cp:find("downed")
						or cp:find("wounded")
						or cp:find("injury")
						or cp:find("status")
						or cp:find("damage")
					then
						return "Health / State"
					elseif
						cp:find("control")
						or cp:find("mob")
						or cp:find("touch")
						or cp:find("button")
						or cp:find("dpad")
						or cp:find("action")
						or cp:find("crouch")
						or cp:find("vault")
					then
						return "Controls"
					elseif
						cp:find("team")
						or cp:find("survivor")
						or cp:find("teammate")
						or cp:find("playerlist")
						or cp:find("allies")
						or cp:find("party")
						or cp:find("portrait")
						or cp:find("spectate")
					then
						return "Team Status"
					end
					co = co.Parent
				end
				return "Other"
			end
			local function cl(co, cp)
				if not cp or not cp.Parent or not cp.Visible then
					return _F
				end
				local p = cp.AbsolutePosition
				local s = cp.AbsoluteSize
				if co.X >= p.X and co.X <= (p.X + s.X) and co.Y >= p.Y and co.Y <= (p.Y + s.Y) then
					return _T
				end
				local cq = z:GetMouseLocation()
				if cq.X >= p.X and cq.X <= (p.X + s.X) and cq.Y >= p.Y and cq.Y <= (p.Y + s.Y) then
					return _T
				end
				local ok, cr = _pc(function()
					return game:GetService("GuiService"):GetGuiInset()
				end)
				if ok and cr then
					local cs = cq - cr
					if cs.X >= p.X and cs.X <= (p.X + s.X) and cs.Y >= p.Y and cs.Y <= (p.Y + s.Y) then
						return _T
					end
				end
				return _F
			end
			local function co(cp)
				if cl(cp, aM) then
					return _T
				end
				if cl(cp, aJ) then
					return _T
				end
				if e.IsPointOverMobileKeybinds and e.IsPointOverMobileKeybinds(cp) then
					return _T
				end
				if cl(cp, e.ColorPickerOverlay) then
					return _T
				end
				if cl(cp, e.GuiChanger.Toolbar) then
					return _T
				end
				if cl(cp, e.GuiChanger.ActionToolbar) then
					return _T
				end
				if cl(cp, e.GuiChanger.HiddenDrawer) then
					return _T
				end
				return _F
			end
			local function cp(cq)
				if not cq then
					return
				end
				local cr = cq.Element
				if cr and cr.Parent and cq.WasModifiedByUs then
					if cq.AppliedOffsetX ~= 0 or cq.AppliedOffsetY ~= 0 then
						local ox, oy = cq.AppliedOffsetX, cq.AppliedOffsetY
						cq.AppliedOffsetX = 0
						cq.AppliedOffsetY = 0
						_pc(function()
							local cs = cr.Position
							cr.Position = _un(cs.X.Scale, cs.X.Offset - ox, cs.Y.Scale, cs.Y.Offset - oy)
						end)
					end
					if cq.WasHiddenByUs then
						cq.WasHiddenByUs = _F
						_pc(function()
							cr.Visible = _T
						end)
					end
					if cq.UIScaleObj then
						local sc = cq.UIScaleObj
						cq.UIScaleObj = nil
						_pc(function()
							sc.Scale = 1.0
							sc:Destroy()
						end)
					end
					cq.AppliedScale = 1.0
					if cq.AppliedTransDelta and cq.AppliedTransDelta ~= 0 then
						local dt = cq.AppliedTransDelta
						cq.AppliedTransDelta = 0
						_pc(function()
							if cr:IsA("CanvasGroup") then
								cr.GroupTransparency = _mc(cr.GroupTransparency - dt, 0, 1)
							elseif cq.BaseTransparency ~= nil then
								cr.BackgroundTransparency = cq.BaseTransparency
							end
						end)
						cq.BaseTransparency = nil
					end
				else
					cq.AppliedOffsetX = 0
					cq.AppliedOffsetY = 0
					cq.WasHiddenByUs = _F
					cq.AppliedScale = 1.0
					cq.AppliedTransDelta = 0
					cq.BaseTransparency = nil
					if cq.UIScaleObj then
						local sc = cq.UIScaleObj
						cq.UIScaleObj = nil
						_pc(function()
							sc:Destroy()
						end)
					end
				end
				cq.WasModifiedByUs = _F
			end
			local function cq(cr)
				if not cr or not cr.Element or not cr.Element.Parent then
					return
				end
				if ce(cr.Element) then
					return
				end
				if not b9() then
					if cr.WasModifiedByUs then
						cp(cr)
					end
					return
				end
				local cs = cr.Category or "Other"
				local cu = e.GuiChanger.CategoryOffsets[cs] or { X = 0, Y = 0, Scale = 1.0, Transparency = 0 }
				local cw = e.GuiChanger.CategoryOffsets["All"] or { X = 0, Y = 0, Scale = 1.0, Transparency = 0 }
				local cA = (cr.DragOffsetX or 0) + (cu.X or 0) + (cw.X or 0)
				local cB = (cr.DragOffsetY or 0) + (cu.Y or 0) + (cw.Y or 0)
				local cC = (cu.Scale or 1.0) * (cw.Scale or 1.0)
				local cD = _mc((cu.Transparency or 0) + (cw.Transparency or 0), 0, 0.9)
				local cE = (cA ~= 0) or (cB ~= 0) or (_ma(cC - 1.0) > 0.01) or (cD > 0.001) or (cr.IsHidden == _T)
				if not cE then
					if cr.WasModifiedByUs then
						cp(cr)
					end
					return
				end
				local cF = cr.Element
				local dx = cA - (cr.AppliedOffsetX or 0)
				local dy = cB - (cr.AppliedOffsetY or 0)
				if dx ~= 0 or dy ~= 0 then
					cr.AppliedOffsetX = cA
					cr.AppliedOffsetY = cB
					cr.WasModifiedByUs = _T
					_pc(function()
						local cG = cF.Position
						cF.Position = _un(cG.X.Scale, cG.X.Offset + dx, cG.Y.Scale, cG.Y.Offset + dy)
					end)
				end
				if cr.IsHidden then
					cr.WasHiddenByUs = _T
					cr.WasModifiedByUs = _T
					if cF.Visible then
						_pc(function()
							cF.Visible = _F
						end)
					end
				elseif cr.WasHiddenByUs then
					cr.WasHiddenByUs = _F
					_pc(function()
						cF.Visible = _T
					end)
				end
				if _ma(cC - 1.0) > 0.01 then
					if not cr.UIScaleObj or not cr.UIScaleObj.Parent then
						local sc = cF:FindFirstChild("Katalyst_UIScale") or _iw("UIScale")
						sc.Name = "Katalyst_UIScale"
						sc.Parent = cF
						cr.UIScaleObj = sc
					end
					cr.UIScaleObj.Scale = cC
					cr.AppliedScale = cC
					cr.WasModifiedByUs = _T
				elseif cr.UIScaleObj then
					local sc = cr.UIScaleObj
					cr.UIScaleObj = nil
					cr.AppliedScale = 1.0
					_pc(function()
						sc.Scale = 1.0
						sc:Destroy()
					end)
				end
				if cD > 0.001 then
					_pc(function()
						if cF:IsA("CanvasGroup") then
							local cG = cr.AppliedTransDelta or 0
							local cH = _mc(cF.GroupTransparency - cG, 0, 1)
							local cI = _mc(cH + cD, 0, 0.95)
							cF.GroupTransparency = cI
							cr.AppliedTransDelta = cI - cH
							cr.WasModifiedByUs = _T
						elseif cF.BackgroundTransparency < 0.99 then
							if cr.BaseTransparency == nil then
								cr.BaseTransparency = cF.BackgroundTransparency
							end
							local cG = _mc(cr.BaseTransparency + cD, 0, 0.95)
							cF.BackgroundTransparency = cG
							cr.AppliedTransDelta = cG - cr.BaseTransparency
							cr.WasModifiedByUs = _T
						end
					end)
				elseif cr.AppliedTransDelta and cr.AppliedTransDelta ~= 0 then
					local dt = cr.AppliedTransDelta
					cr.AppliedTransDelta = 0
					_pc(function()
						if cF:IsA("CanvasGroup") then
							cF.GroupTransparency = _mc(cF.GroupTransparency - dt, 0, 1)
						elseif cr.BaseTransparency ~= nil then
							cF.BackgroundTransparency = cr.BaseTransparency
						end
					end)
					cr.BaseTransparency = nil
				end
			end
			local function cr(cs, cu, cw)
				if not cs or not cs:IsA("GuiObject") or cs:IsA("UIComponent") then
					return nil
				end
				if ca(cs) then
					return nil
				end
				if ce(cs) then
					return nil
				end
				if not cw and not cg(cs) then
					return nil
				end
				local cA = e.GuiChanger.Tracked[cs]
				if cA then
					return cA
				end
				local cB = {
					Element = cs,
					Category = cu or cj(cs),
					DragOffsetX = 0,
					DragOffsetY = 0,
					AppliedOffsetX = 0,
					AppliedOffsetY = 0,
					AppliedScale = 1.0,
					AppliedTransDelta = 0,
					BaseTransparency = nil,
					IsHidden = _F,
					WasHiddenByUs = _F,
					WasModifiedByUs = _F,
					UIScaleObj = nil,
					AncestryConn = nil,
				}
				e.GuiChanger.Tracked[cs] = cB
				cB.AncestryConn = cs.AncestryChanged:Connect(function(_, cC)
					if not cC then
						if cB.AncestryConn then
							cB.AncestryConn:Disconnect()
							cB.AncestryConn = nil
						end
						e.GuiChanger.Tracked[cs] = nil
						e.GuiChanger.HiddenList[cs] = nil
						if e.GuiChanger.SelectedEntry and e.GuiChanger.SelectedEntry.Element == cs then
							e.GuiChanger.SelectedEntry = nil
							if e.GuiChanger.SelectionBox then
								e.GuiChanger.SelectionBox.Visible = _F
							end
							if e.GuiChanger.ActionToolbar then
								e.GuiChanger.ActionToolbar.Visible = _F
							end
						end
					end
				end)
				return cB
			end
			local function cs(cu)
				if not cu or not cu:IsA("ScreenGui") or ca(cu) then
					return
				end
				for _, cw in _ip(cu:GetChildren()) do
					if cw:IsA("GuiObject") and not ca(cw) then
						if cb(cw) then
							for _, cA in _ip(cw:GetChildren()) do
								if cA:IsA("GuiObject") and not ca(cA) then
									if cb(cA) then
										for _, cB in _ip(cA:GetChildren()) do
											if cg(cB) then
												cr(cB)
											end
										end
									elseif cg(cA) then
										cr(cA)
									end
								end
							end
						elseif cg(cw) then
							cr(cw)
						end
					end
				end
			end
			local function cu()
				if not b9() then
					return
				end
				local cw = E and E:FindFirstChildOfClass("PlayerGui")
				if not cw then
					return
				end
				for _, cA in _ip(cw:GetChildren()) do
					cs(cA)
				end
			end
			local function cw(cA)
				local cB = {}
				local cC = e.GuiChanger.ActiveCategory or "All"
				for cD, cE in _pr(e.GuiChanger.Tracked) do
					if cD and cD.Parent and cD.Visible then
						local cF = cD:FindFirstAncestorOfClass("ScreenGui")
						if not cF or cF.Enabled ~= _F then
							local cG = cD.AbsolutePosition
							local cH = cD.AbsoluteSize
							if
								cH.X >= 6
								and cH.Y >= 6
								and cA.X >= cG.X
								and cA.X <= (cG.X + cH.X)
								and cA.Y >= cG.Y
								and cA.Y <= (cG.Y + cH.Y)
							then
								local cI = 0
								local cJ = cD
								while cJ and cJ ~= workspace and not cJ:IsA("PlayerGui") do
									cI = cI + 1
									cJ = cJ.Parent
								end
								local cK = cH.X * cH.Y
								local cL = (cC == "All" or cE.Category == cC)
								_tin(cB, { Entry = cE, Area = cK, Depth = cI, ZIndex = cD.ZIndex or 1, CatMatch = cL })
							end
						end
					end
				end
				if #cB == 0 then
					return nil
				end
				table.sort(cB, function(a, b)
					if a.CatMatch ~= b.CatMatch then
						return a.CatMatch == _T
					end
					if _ma(a.Area - b.Area) > 40 then
						return a.Area < b.Area
					end
					if a.Depth ~= b.Depth then
						return a.Depth > b.Depth
					end
					return a.ZIndex > b.ZIndex
				end)
				return cB[1].Entry
			end
			local cA = nil
			local cB = nil
			local cC = nil
			local cD = nil
			local function cE()
				if e.GuiChanger.Toolbar then
					local cF = e.GuiChanger.Toolbar:FindFirstChild("HiddenBtn")
					if cF then
						local cG = 0
						for _ in _pr(e.GuiChanger.HiddenList) do
							cG = cG + 1
						end
						cF.Text = "Hidden: " .. cG
						cF.TextColor3 = (cG > 0) and _cr(255, 180, 80) or Q.TextMuted
					end
				end
			end
			local cF = _F
			local function cG(cH)
				if cF then
					return
				end
				cF = _T
				aq("GUI Changer_Interactive Move Mode", cH)
				local cI = e.Setters["GUI Changer_Interactive Move Mode"]
				if cI then
					_pc(cI, cH)
				end
				cF = _F
			end
			local function cH(cI)
				if not cI or not cI.Element then
					return
				end
				cI.IsHidden = not cI.IsHidden
				cq(cI)
				if cI.IsHidden then
					e.GuiChanger.HiddenList[cI.Element] = cI
					ae(
						"Element Hidden",
						"Hidden: " .. cI.Element.Name .. " (" .. cI.Element.ClassName .. ")",
						"Info",
						2.2
					)
				else
					e.GuiChanger.HiddenList[cI.Element] = nil
					ae("Element Visible", "Restored: " .. cI.Element.Name, "Info", 2.0)
				end
				cE()
				if cA then
					cA(cI)
				end
				if cB then
					cB()
				end
			end
			cA = function(cI)
				cI = cI or e.GuiChanger.SelectedEntry
				if not cI or not cI.Element or not cI.Element.Parent then
					if e.GuiChanger.SelectionBox then
						e.GuiChanger.SelectionBox.Visible = _F
					end
					if e.GuiChanger.ActionToolbar then
						e.GuiChanger.ActionToolbar.Visible = _F
					end
					return
				end
				local cJ = cI.Element
				local cK = cJ.AbsolutePosition
				local cL = cJ.AbsoluteSize
				local cM = e.GuiChanger.SelectionBox
				if not cM or not cM.Parent then
					cM = _iw("Frame", b_)
					cM.Name = "SelectionBox"
					cM.BackgroundColor3 = _cr(0, 0, 0)
					cM.BackgroundTransparency = 0.88
					cM.BorderSizePixel = 0
					cM.ZIndex = 999995
					local cN = _iw("UICorner", cM)
					cN.CornerRadius = UDim.new(0, 3)
					local cO = _iw("UIStroke", cM)
					cO.Color = Q.TextActive
					cO.Thickness = 1.2
					e.GuiChanger.SelectionBox = cM
				end
				local cN = e.GuiChanger.OutlinesVisible
				cM.Visible = e.GuiChanger.MoveMode and cN
				cM.Position = _un(0, cK.X, 0, cK.Y)
				cM.Size = _un(0, _mx(cL.X, 16), 0, _mx(cL.Y, 16))
				local cO = e.GuiChanger.ActionToolbar
				if not cO or not cO.Parent then
					cO = _iw("Frame", b_)
					cO.Name = "ActionToolbar"
					cO.Size = _un(0, 0, 0, 24)
					cO.AutomaticSize = Enum.AutomaticSize.X
					cO.BackgroundColor3 = Q.WindowBg
					cO.BorderSizePixel = 0
					cO.ZIndex = 999999
					local cP = _iw("UICorner", cO)
					cP.CornerRadius = UDim.new(0, 4)
					local cQ = _iw("UIStroke", cO)
					cQ.Color = Q.BorderActive
					cQ.Thickness = 1
					local cR = _iw("UIListLayout", cO)
					cR.FillDirection = Enum.FillDirection.Horizontal
					cR.VerticalAlignment = Enum.VerticalAlignment.Center
					cR.Padding = UDim.new(0, 4)
					local cS = _iw("UIPadding", cO)
					cS.PaddingLeft = UDim.new(0, 6)
					cS.PaddingRight = UDim.new(0, 6)
					cS.PaddingTop = UDim.new(0, 2)
					cS.PaddingBottom = UDim.new(0, 2)
					local cT = _iw("TextLabel", cO)
					cT.Name = "NameBadge"
					cT.Size = _un(0, 0, 1, 0)
					cT.AutomaticSize = Enum.AutomaticSize.X
					cT.BackgroundTransparency = 1
					cT.Font = Enum.Font.Ubuntu
					cT.RichText = _T
					cT.Text = ""
					cT.TextColor3 = Q.TextActive
					cT.TextSize = 9
					local cU = _iw("TextButton", cO)
					cU.Name = "HideBtn"
					cU.Size = _un(0, 46, 0, 18)
					cU.BackgroundColor3 = Q.ModuleBg
					cU.BorderSizePixel = 0
					cU.Active = _T
					cU.ZIndex = 10
					cU.Font = Enum.Font.Ubuntu
					cU.RichText = _T
					cU.Text = "Hide"
					cU.TextColor3 = Q.TextMuted
					cU.TextSize = 9
					local cV = _iw("UICorner", cU)
					cV.CornerRadius = UDim.new(0, 3)
					local cW = _iw("UIStroke", cU)
					cW.Color = Q.Border
					cW.Thickness = 1
					cU.MouseButton1Click:Connect(function()
						if e.GuiChanger.SelectedEntry then
							cH(e.GuiChanger.SelectedEntry)
						end
					end)
					local cX = _iw("TextButton", cO)
					cX.Name = "ParentBtn"
					cX.Size = _un(0, 48, 0, 18)
					cX.BackgroundColor3 = Q.ModuleBg
					cX.BorderSizePixel = 0
					cX.Active = _T
					cX.ZIndex = 10
					cX.Font = Enum.Font.Ubuntu
					cX.RichText = _T
					cX.Text = "Parent"
					cX.TextColor3 = Q.TextMuted
					cX.TextSize = 9
					local cY = _iw("UICorner", cX)
					cY.CornerRadius = UDim.new(0, 3)
					local cZ = _iw("UIStroke", cX)
					cZ.Color = Q.Border
					cZ.Thickness = 1
					cX.MouseButton1Click:Connect(function()
						local c0 = e.GuiChanger.SelectedEntry
						if c0 and c0.Element and c0.Element.Parent then
							local p = c0.Element.Parent
							while p and p ~= workspace and not p:IsA("PlayerGui") and not p:IsA("ScreenGui") do
								if p:IsA("GuiObject") and not ca(p) and not cb(p) and not ce(p) then
									local c5 = cr(p, nil, _T)
									if c5 then
										cD(c5)
										break
									end
								end
								p = p.Parent
							end
						end
					end)
					local c0 = _iw("TextButton", cO)
					c0.Name = "ResetBtn"
					c0.Size = _un(0, 42, 0, 18)
					c0.BackgroundColor3 = Q.ModuleBg
					c0.BorderSizePixel = 0
					c0.Active = _T
					c0.ZIndex = 10
					c0.Font = Enum.Font.Ubuntu
					c0.RichText = _T
					c0.Text = "Reset"
					c0.TextColor3 = Q.TextMuted
					c0.TextSize = 9
					local c5 = _iw("UICorner", c0)
					c5.CornerRadius = UDim.new(0, 3)
					local c6 = _iw("UIStroke", c0)
					c6.Color = Q.Border
					c6.Thickness = 1
					c0.MouseButton1Click:Connect(function()
						local c7 = e.GuiChanger.SelectedEntry
						if c7 and c7.Element then
							c7.DragOffsetX = 0
							c7.DragOffsetY = 0
							c7.IsHidden = _F
							e.GuiChanger.HiddenList[c7.Element] = nil
							cp(c7)
							cq(c7)
							cA(c7)
							cE()
							if cB then
								cB()
							end
							ae("Element Reset", "Restored: " .. c7.Element.Name, "Info", 2.0)
						end
					end)
					local c7 = _iw("TextButton", cO)
					c7.Name = "CloseBtn"
					c7.Size = _un(0, 18, 0, 18)
					c7.BackgroundColor3 = Q.ModuleBg
					c7.BorderSizePixel = 0
					c7.Active = _T
					c7.ZIndex = 10
					c7.Font = Enum.Font.Ubuntu
					c7.RichText = _T
					c7.Text = "X"
					c7.TextColor3 = Q.TextMuted
					c7.TextSize = 9
					local xC = _iw("UICorner", c7)
					xC.CornerRadius = UDim.new(0, 3)
					local xS = _iw("UIStroke", c7)
					xS.Color = Q.Border
					xS.Thickness = 1
					c7.MouseButton1Click:Connect(function()
						cC()
					end)
					e.GuiChanger.ActionToolbar = cO
				end
				local cP = cO:FindFirstChild("NameBadge")
				if cP then
					cP.Text = "<b>" .. cJ.ClassName .. ":</b> " .. cJ.Name .. "  |"
				end
				local cQ = cO:FindFirstChild("HideBtn")
				if cQ then
					cQ.Text = cI.IsHidden and "Unhide" or "Hide"
					cQ.TextColor3 = cI.IsHidden and _cr(240, 160, 60) or Q.TextMuted
				end
				cO.Visible = e.GuiChanger.MoveMode
				if cK.Y < 32 then
					cO.Position = _un(0, _mx(4, cK.X), 0, cK.Y + cL.Y + 4)
				else
					cO.Position = _un(0, _mx(4, cK.X), 0, cK.Y - 28)
				end
			end
			cC = function()
				e.GuiChanger.SelectedEntry = nil
				if e.GuiChanger.SelectionBox then
					e.GuiChanger.SelectionBox.Visible = _F
				end
				if e.GuiChanger.ActionToolbar then
					e.GuiChanger.ActionToolbar.Visible = _F
				end
				if e.GuiChanger.Toolbar then
					local cI = e.GuiChanger.Toolbar:FindFirstChild("StatusLbl")
					if cI then
						cI.Text = "Click any HUD widget to drag & modify"
					end
				end
			end
			cD = function(cI)
				if not cI or not cI.Element or not cI.Element.Parent then
					cC()
					return
				end
				e.GuiChanger.SelectedEntry = cI
				cA(cI)
				if e.GuiChanger.Toolbar then
					local cJ = e.GuiChanger.Toolbar:FindFirstChild("StatusLbl")
					if cJ then
						cJ.Text = "Selected: <b>" .. cI.Element.Name .. "</b> (" .. cI.Element.ClassName .. ")"
					end
				end
			end
			local function cI(cJ, cK)
				if not cJ or not cJ.Element then
					return
				end
				local cL = _v2(cK.Position.X, cK.Position.Y)
				local cM = cJ.DragOffsetX or 0
				local cN = cJ.DragOffsetY or 0
				if e.GuiChanger.SelectionBox then
					e.GuiChanger.SelectionBox.BackgroundTransparency = 0.65
					local cO = e.GuiChanger.SelectionBox:FindFirstChildOfClass("UIStroke")
					if cO then
						cO.Thickness = 1.8
					end
				end
				if e.GuiChanger.ActionToolbar then
					e.GuiChanger.ActionToolbar.Visible = _F
				end
				if e.GuiChanger.HoverBox then
					e.GuiChanger.HoverBox.Visible = _F
				end
				local cO = nil
				local cP = nil
				cO = z.InputChanged:Connect(function(cQ)
					if not e.GuiChanger.MoveMode or not b9() then
						if cO then
							cO:Disconnect()
							cO = nil
						end
						if cP then
							cP:Disconnect()
							cP = nil
						end
						return
					end
					if
						(
							cQ.UserInputType == Enum.UserInputType.MouseMovement
							and cK.UserInputType == Enum.UserInputType.MouseButton1
						) or (cQ.UserInputType == Enum.UserInputType.Touch and cQ == cK)
					then
						local cR = cQ.Position.X - cL.X
						local cS = cQ.Position.Y - cL.Y
						local cT = e.Settings["GUI Changer_Snap To Grid (10px)"]
						if cT ~= _F then
							local cU = e.GuiChanger.SnapGrid or 10
							cR = _mf((cR + (cU / 2)) / cU) * cU
							cS = _mf((cS + (cU / 2)) / cU) * cU
						end
						cJ.DragOffsetX = cM + cR
						cJ.DragOffsetY = cN + cS
						cq(cJ)
						cA(cJ)
					end
				end)
				cP = z.InputEnded:Connect(function(cQ)
					if
						(
							cQ.UserInputType == Enum.UserInputType.MouseButton1
							and cK.UserInputType == Enum.UserInputType.MouseButton1
						) or (cQ.UserInputType == Enum.UserInputType.Touch and cQ == cK)
					then
						if cO then
							cO:Disconnect()
							cO = nil
						end
						if cP then
							cP:Disconnect()
							cP = nil
						end
						if e.GuiChanger.SelectionBox then
							e.GuiChanger.SelectionBox.BackgroundTransparency = 0.88
							local cR = e.GuiChanger.SelectionBox:FindFirstChildOfClass("UIStroke")
							if cR then
								cR.Thickness = 1.2
							end
						end
						cA(cJ)
					end
				end)
			end
			local cJ = 0
			local function cK(cL)
				if not e.GuiChanger.MoveMode or not b9() then
					return
				end
				local cM = tick()
				if (cM - cJ) < 0.04 then
					return
				end
				cJ = cM
				if
					cl(cL, aM)
					or cl(cL, aJ)
					or (e.IsPointOverMobileKeybinds and e.IsPointOverMobileKeybinds(cL))
					or cl(cL, e.ColorPickerOverlay)
					or cl(cL, e.GuiChanger.Toolbar)
					or cl(cL, e.GuiChanger.ActionToolbar)
					or cl(cL, e.GuiChanger.HiddenDrawer)
				then
					if e.GuiChanger.HoverBox then
						e.GuiChanger.HoverBox.Visible = _F
					end
					return
				end
				local cN = cw(cL)
				if cN and cN ~= e.GuiChanger.SelectedEntry and cN.Element and cN.Element.Parent then
					local cO = e.GuiChanger.HoverBox
					if not cO or not cO.Parent then
						cO = _iw("Frame", b_)
						cO.Name = "HoverBox"
						cO.BackgroundTransparency = 1
						cO.BorderSizePixel = 0
						cO.ZIndex = 999992
						local hC = _iw("UICorner", cO)
						hC.CornerRadius = UDim.new(0, 3)
						local hS = _iw("UIStroke", cO)
						hS.Color = _cr(75, 75, 75)
						hS.Thickness = 1
						e.GuiChanger.HoverBox = cO
					end
					local ap = cN.Element.AbsolutePosition
					local as = cN.Element.AbsoluteSize
					cO.Position = _un(0, ap.X, 0, ap.Y)
					cO.Size = _un(0, _mx(as.X, 16), 0, _mx(as.Y, 16))
					cO.Visible = e.GuiChanger.OutlinesVisible
				else
					if e.GuiChanger.HoverBox then
						e.GuiChanger.HoverBox.Visible = _F
					end
				end
			end
			local function cL()
				if e.GuiChanger.HiddenDrawer and e.GuiChanger.HiddenDrawer.Parent then
					return e.GuiChanger.HiddenDrawer
				end
				local cM = _iw("Frame", b_)
				cM.Name = "Katalyst_HiddenDrawer"
				cM.Size = _un(0, 360, 0, 220)
				cM.Position = _un(0.5, 0, 0, 56)
				cM.AnchorPoint = _v2(0.5, 0)
				cM.BackgroundColor3 = Q.WindowBg
				cM.BorderSizePixel = 0
				cM.Visible = _F
				cM.ZIndex = 999999
				local cN = _iw("UICorner", cM)
				cN.CornerRadius = UDim.new(0, 6)
				local cO = _iw("UIStroke", cM)
				cO.Color = Q.BorderActive
				cO.Thickness = 1
				local cP = _iw("Frame", cM)
				cP.Size = _un(1, 0, 0, 28)
				cP.BackgroundTransparency = 1
				local cQ = _iw("TextLabel", cP)
				cQ.Size = _un(0.55, 0, 1, 0)
				cQ.Position = _un(0, 10, 0, 0)
				cQ.BackgroundTransparency = 1
				cQ.Font = Enum.Font.Ubuntu
				cQ.RichText = _T
				cQ.Text = "<b>[HIDDEN HUD ELEMENTS]</b>"
				cQ.TextColor3 = Q.TextActive
				cQ.TextSize = 10
				cQ.TextXAlignment = Enum.TextXAlignment.Left
				local cR = _iw("TextButton", cP)
				cR.Size = _un(0, 75, 0, 20)
				cR.Position = _un(1, -110, 0, 4)
				cR.BackgroundColor3 = Q.ModuleBg
				cR.BorderSizePixel = 0
				cR.Font = Enum.Font.Ubuntu
				cR.RichText = _T
				cR.Text = "Unhide All"
				cR.TextColor3 = Q.TextActive
				cR.TextSize = 9
				local cS = _iw("UICorner", cR)
				cS.CornerRadius = UDim.new(0, 4)
				local cT = _iw("UIStroke", cR)
				cT.Color = Q.Border
				cT.Thickness = 1
				cR.MouseButton1Click:Connect(function()
					e.UnhideAllGuiElements()
				end)
				local cU = _iw("TextButton", cP)
				cU.Size = _un(0, 24, 0, 20)
				cU.Position = _un(1, -30, 0, 4)
				cU.BackgroundColor3 = Q.ModuleBg
				cU.BorderSizePixel = 0
				cU.Font = Enum.Font.Ubuntu
				cU.RichText = _T
				cU.Text = "X"
				cU.TextColor3 = Q.TextMuted
				cU.TextSize = 9
				local cV = _iw("UICorner", cU)
				cV.CornerRadius = UDim.new(0, 4)
				local cW = _iw("UIStroke", cU)
				cW.Color = Q.Border
				cW.Thickness = 1
				cU.MouseButton1Click:Connect(function()
					cM.Visible = _F
				end)
				local cX = _iw("ScrollingFrame", cM)
				cX.Name = "Scroll"
				cX.Size = _un(1, -16, 1, -36)
				cX.Position = _un(0, 8, 0, 30)
				cX.BackgroundTransparency = 1
				cX.BorderSizePixel = 0
				cX.ScrollBarThickness = 2
				cX.ScrollBarImageColor3 = Q.BorderActive
				local cY = _iw("UIListLayout", cX)
				cY.Padding = UDim.new(0, 4)
				local cZ = _iw("TextLabel", cX)
				cZ.Name = "EmptyLbl"
				cZ.Size = _un(1, 0, 0, 40)
				cZ.BackgroundTransparency = 1
				cZ.Font = Enum.Font.Ubuntu
				cZ.RichText = _T
				cZ.Text = "<i>No hidden HUD elements</i>"
				cZ.TextColor3 = Q.TextMuted
				cZ.TextSize = 9
				cY:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
					cX.CanvasSize = _un(0, 0, 0, cY.AbsoluteContentSize.Y + 10)
				end)
				e.GuiChanger.HiddenDrawer = cM
				return cM
			end
			cB = function()
				local cM = cL()
				local cN = cM:FindFirstChild("Scroll")
				if not cN then
					return
				end
				for _, c in _ip(cN:GetChildren()) do
					if c:IsA("GuiObject") and c.Name:find("Row_") then
						c:Destroy()
					end
				end
				local cO = 0
				for cP, cQ in _pr(e.GuiChanger.HiddenList) do
					if cP and cP.Parent then
						cO = cO + 1
						local cR = _iw("Frame", cN)
						cR.Name = "Row_" .. cP.Name
						cR.Size = _un(1, 0, 0, 24)
						cR.BackgroundColor3 = Q.ModuleBg
						cR.BorderSizePixel = 0
						local rC = _iw("UICorner", cR)
						rC.CornerRadius = UDim.new(0, 3)
						local rS = _iw("UIStroke", cR)
						rS.Color = Q.Border
						rS.Thickness = 1
						local cS = _iw("TextLabel", cR)
						cS.Size = _un(1, -70, 1, 0)
						cS.Position = _un(0, 8, 0, 0)
						cS.BackgroundTransparency = 1
						cS.Font = Enum.Font.Ubuntu
						cS.RichText = _T
						cS.Text = "<b>" .. cP.Name .. '</b> <font color="#737373">(' .. cP.ClassName .. ")</font>"
						cS.TextColor3 = Q.TextActive
						cS.TextSize = 9
						cS.TextXAlignment = Enum.TextXAlignment.Left
						local cT = _iw("TextButton", cR)
						cT.Size = _un(0, 56, 0, 18)
						cT.Position = _un(1, -62, 0, 3)
						cT.BackgroundColor3 = _cr(24, 24, 24)
						cT.BorderSizePixel = 0
						cT.Font = Enum.Font.Ubuntu
						cT.RichText = _T
						cT.Text = "Unhide"
						cT.TextColor3 = Q.TextActive
						cT.TextSize = 9
						local cU = _iw("UICorner", cT)
						cU.CornerRadius = UDim.new(0, 3)
						local cV = _iw("UIStroke", cT)
						cV.Color = Q.BorderActive
						cV.Thickness = 1
						cT.MouseButton1Click:Connect(function()
							cH(cQ)
						end)
					else
						e.GuiChanger.HiddenList[cP] = nil
					end
				end
				local cP = cN:FindFirstChild("EmptyLbl")
				if cP then
					cP.Visible = (cO == 0)
				end
			end
			local cM = nil
			local cN = nil
			local function cO()
				if e.GuiChanger.HitCatcher and e.GuiChanger.HitCatcher.Parent then
					return e.GuiChanger.HitCatcher
				end
				local hc = _iw("Frame", b_)
				hc.Name = "HitCatcher"
				hc.Size = _un(0, 0, 0, 0)
				hc.BackgroundTransparency = 1
				hc.ZIndex = 1
				hc.Active = _F
				hc.Visible = _F
				if not cM then
					cM = z.InputBegan:Connect(function(cP, cQ)
						if cP.KeyCode == Enum.KeyCode.Escape then
							if e.GuiChanger.MoveMode then
								e.SetGuiMoveMode(_F)
								cG(_F)
								ae("HUD Layout Locked", "Interactive move mode exited via Escape key.", "Info", 2.2)
								return
							end
						end
						if
							cP.UserInputType == Enum.UserInputType.MouseButton1
							or cP.UserInputType == Enum.UserInputType.Touch
						then
							if not b9() or not e.GuiChanger.MoveMode then
								return
							end
							if cQ then
								return
							end
							local cR = _v2(cP.Position.X, cP.Position.Y)
							if co(cR) then
								return
							end
							if aM and aM.Visible and cl(cR, aM) then
								return
							end
							cu()
							local cS = cw(cR)
							if cS then
								cD(cS)
								if e.Settings["GUI Changer_Lock Dragging"] then
									ae(
										"HUD Locked",
										"Unlock dragging in the GUI Changer menu to reposition.",
										"Warning",
										2.2
									)
									return
								end
								cI(cS, cP)
							else
								cC()
							end
						end
					end)
					_tin(e.Connections, cM)
				end
				if not cN then
					cN = z.InputChanged:Connect(function(cP)
						if cP.UserInputType == Enum.UserInputType.MouseMovement then
							if not b9() or not e.GuiChanger.MoveMode then
								return
							end
							local cQ = _v2(cP.Position.X, cP.Position.Y)
							if not co(cQ) and not (aM and aM.Visible and cl(cQ, aM)) then
								cK(cQ)
							elseif e.GuiChanger.HoverBox then
								e.GuiChanger.HoverBox.Visible = _F
							end
						end
					end)
					_tin(e.Connections, cN)
				end
				e.GuiChanger.HitCatcher = hc
				return hc
			end
			local function cP()
				if e.GuiChanger.Toolbar and e.GuiChanger.Toolbar.Parent then
					return e.GuiChanger.Toolbar
				end
				local tb = _iw("Frame", b_)
				tb.Name = "Katalyst_GuiChangerToolbar"
				tb.Size = _un(0, 520, 0, 34)
				tb.Position = _un(0.5, 0, 0, 16)
				tb.AnchorPoint = _v2(0.5, 0)
				tb.BackgroundColor3 = Q.WindowBg
				tb.BorderSizePixel = 0
				tb.ZIndex = 999999
				local cQ = _iw("UICorner", tb)
				cQ.CornerRadius = UDim.new(0, 6)
				local cR = _iw("UIStroke", tb)
				cR.Color = Q.BorderActive
				cR.Thickness = 1
				local cS = _iw("UIListLayout", tb)
				cS.FillDirection = Enum.FillDirection.Horizontal
				cS.VerticalAlignment = Enum.VerticalAlignment.Center
				cS.HorizontalAlignment = Enum.HorizontalAlignment.Center
				cS.Padding = UDim.new(0, 8)
				local cT = _iw("TextLabel", tb)
				cT.Name = "Title"
				cT.Size = _un(0, 110, 1, 0)
				cT.BackgroundTransparency = 1
				cT.Font = Enum.Font.Ubuntu
				cT.RichText = _T
				cT.Text = "<b>[GUI CHANGER]</b>"
				cT.TextColor3 = Q.TextActive
				cT.TextSize = 10
				cT.TextXAlignment = Enum.TextXAlignment.Center
				local cU = _iw("TextLabel", tb)
				cU.Name = "StatusLbl"
				cU.Size = _un(0, 120, 1, 0)
				cU.BackgroundTransparency = 1
				cU.Font = Enum.Font.Ubuntu
				cU.RichText = _T
				cU.Text = "Click any HUD widget to drag & modify"
				cU.TextColor3 = Q.TextMuted
				cU.TextSize = 8
				cU.TextXAlignment = Enum.TextXAlignment.Center
				local cV = _iw("TextButton", tb)
				cV.Name = "SnapBtn"
				cV.Size = _un(0, 68, 0, 22)
				local cW = e.Settings["GUI Changer_Snap To Grid (10px)"] ~= _F
				cV.BackgroundColor3 = cW and _cr(26, 26, 26) or Q.ModuleBg
				cV.BorderSizePixel = 0
				cV.AutoButtonColor = _F
				cV.Active = _T
				cV.ZIndex = 10
				cV.Font = Enum.Font.Ubuntu
				cV.RichText = _T
				cV.Text = "Snap: 10px"
				cV.TextColor3 = cW and Q.TextActive or Q.TextMuted
				cV.TextSize = 9
				local cX = _iw("UICorner", cV)
				cX.CornerRadius = UDim.new(0, 4)
				local cY = _iw("UIStroke", cV)
				cY.Color = cW and Q.BorderActive or Q.Border
				cY.Thickness = 1
				cV.MouseButton1Click:Connect(function()
					local cZ = e.Settings["GUI Changer_Snap To Grid (10px)"] ~= _F
					local c0 = not cZ
					aq("GUI Changer_Snap To Grid (10px)", c0)
					cV.TextColor3 = c0 and Q.TextActive or Q.TextMuted
					cV.BackgroundColor3 = c0 and _cr(26, 26, 26) or Q.ModuleBg
					cY.Color = c0 and Q.BorderActive or Q.Border
				end)
				local cZ = _iw("TextButton", tb)
				cZ.Name = "HiddenBtn"
				cZ.Size = _un(0, 65, 0, 22)
				cZ.BackgroundColor3 = Q.ModuleBg
				cZ.BorderSizePixel = 0
				cZ.AutoButtonColor = _F
				cZ.Active = _T
				cZ.ZIndex = 10
				cZ.Font = Enum.Font.Ubuntu
				cZ.RichText = _T
				cZ.Text = "Hidden: 0"
				cZ.TextColor3 = Q.TextMuted
				cZ.TextSize = 9
				local c0 = _iw("UICorner", cZ)
				c0.CornerRadius = UDim.new(0, 4)
				local c5 = _iw("UIStroke", cZ)
				c5.Color = Q.Border
				c5.Thickness = 1
				cZ.MouseButton1Click:Connect(function()
					local c6 = cL()
					c6.Visible = not c6.Visible
					if c6.Visible then
						cB()
					end
				end)
				local c6 = _iw("TextButton", tb)
				c6.Name = "ResetBtn"
				c6.Size = _un(0, 60, 0, 22)
				c6.BackgroundColor3 = Q.ModuleBg
				c6.BorderSizePixel = 0
				c6.AutoButtonColor = _F
				c6.Active = _T
				c6.ZIndex = 10
				c6.Font = Enum.Font.Ubuntu
				c6.RichText = _T
				c6.Text = "Reset All"
				c6.TextColor3 = Q.TextMuted
				c6.TextSize = 9
				local c7 = _iw("UICorner", c6)
				c7.CornerRadius = UDim.new(0, 4)
				local c8 = _iw("UIStroke", c6)
				c8.Color = Q.Border
				c8.Thickness = 1
				c6.MouseButton1Click:Connect(function()
					e.ResetGuiChanger()
				end)
				local c9 = _iw("TextButton", tb)
				c9.Name = "DoneBtn"
				c9.Size = _un(0, 75, 0, 22)
				c9.BackgroundColor3 = _cr(24, 24, 24)
				c9.BorderSizePixel = 0
				c9.AutoButtonColor = _F
				c9.Active = _T
				c9.ZIndex = 10
				c9.Font = Enum.Font.Ubuntu
				c9.RichText = _T
				c9.Text = "Done & Lock"
				c9.TextColor3 = Q.TextActive
				c9.TextSize = 9
				local c_ = _iw("UICorner", c9)
				c_.CornerRadius = UDim.new(0, 4)
				local da = _iw("UIStroke", c9)
				da.Color = Q.BorderActive
				da.Thickness = 1
				c9.MouseButton1Click:Connect(function()
					e.SetGuiMoveMode(_F)
					cG(_F)
					ae("HUD Layout Locked", "Interactive move mode exited. Custom positions preserved.", "Info", 2.6)
				end)
				local db = _F
				local dd, de
				tb.InputBegan:Connect(function(df)
					if
						df.UserInputType == Enum.UserInputType.MouseButton1
						or df.UserInputType == Enum.UserInputType.Touch
					then
						db = _T
						de = df.Position
						dd = tb.Position
						local dg, dh
						dg = z.InputChanged:Connect(function(di)
							if
								db
								and (
									(
										di.UserInputType == Enum.UserInputType.MouseMovement
										and df.UserInputType == Enum.UserInputType.MouseButton1
									) or (di.UserInputType == Enum.UserInputType.Touch and di == df)
								)
							then
								local dj = di.Position - de
								tb.Position = _un(dd.X.Scale, dd.X.Offset + dj.X, dd.Y.Scale, dd.Y.Offset + dj.Y)
							end
						end)
						dh = z.InputEnded:Connect(function(di)
							if di == df then
								db = _F
								if dg then
									dg:Disconnect()
								end
								if dh then
									dh:Disconnect()
								end
							end
						end)
					end
				end)
				e.GuiChanger.Toolbar = tb
				cE()
				return tb
			end
			local cQ = nil
			local function cR()
				if cQ then
					_pc(function()
						cQ:Disconnect()
					end)
					cQ = nil
				end
			end
			local function cS()
				cR()
				if not b9() then
					return
				end
				local cT = E and E:FindFirstChildOfClass("PlayerGui")
				if not cT then
					return
				end
				cQ = cT.DescendantAdded:Connect(function(cU)
					if not b9() then
						return
					end
					task.defer(function()
						if not b9() then
							return
						end
						if not cU or not cU.Parent then
							return
						end
						if cU:IsA("ScreenGui") then
							cs(cU)
							for _, cV in _pr(e.GuiChanger.Tracked) do
								cq(cV)
							end
						elseif cg(cU) then
							local cV = cr(cU)
							if cV then
								cq(cV)
							end
						end
					end)
				end)
			end
			function e.SetGuiMoveMode(cT)
				if cF and e.GuiChanger.MoveMode == (cT == _T) then
					return
				end
				if cT and e.IsPremium ~= _T then
					ae("Premium Required", "GUI Changer is exclusive to Premium tier users.", "warning")
					cG(_F)
					cT = _F
				end
				if cT and not b9() then
					ae(
						"GUI Changer Disabled",
						"Enable GUI Changer first before entering Interactive Move Mode.",
						"info",
						2.2
					)
					cG(_F)
					cT = _F
				end
				e.GuiChanger.MoveMode = (cT == _T)
				b_.Enabled = (cT == _T)
				if cT then
					cu()
					cO()
					cP()
					cL()
					if e.GuiChanger.Toolbar then
						e.GuiChanger.Toolbar.Visible = _T
					end
				else
					cC()
					if e.GuiChanger.Toolbar and e.GuiChanger.Toolbar.Parent then
						e.GuiChanger.Toolbar.Visible = _F
					end
					if e.GuiChanger.HiddenDrawer and e.GuiChanger.HiddenDrawer.Parent then
						e.GuiChanger.HiddenDrawer.Visible = _F
					end
					if e.GuiChanger.HoverBox and e.GuiChanger.HoverBox.Parent then
						e.GuiChanger.HoverBox.Visible = _F
					end
					if e.GuiChanger.SelectionBox and e.GuiChanger.SelectionBox.Parent then
						e.GuiChanger.SelectionBox.Visible = _F
					end
					if e.GuiChanger.ActionToolbar and e.GuiChanger.ActionToolbar.Parent then
						e.GuiChanger.ActionToolbar.Visible = _F
					end
				end
				if e.SyncMouseBehavior then
					_pc(e.SyncMouseBehavior)
				end
			end
			function e.SetGuiTargetCategory(cT)
				e.GuiChanger.ActiveCategory = cT
				if e.GuiChanger.Toolbar and e.GuiChanger.Toolbar.Parent then
					local cU = e.GuiChanger.Toolbar:FindFirstChild("StatusLbl")
					if cU then
						cU.Text = "Filter: " .. cT
					end
				end
			end
			function e.SetGuiOutlineVisible(cT)
				e.GuiChanger.OutlinesVisible = cT
				if e.GuiChanger.SelectionBox then
					e.GuiChanger.SelectionBox.Visible = cT
						and e.GuiChanger.MoveMode
						and (e.GuiChanger.SelectedEntry ~= nil)
				end
			end
			function e.UnhideAllGuiElements()
				for _, cT in _pr(e.GuiChanger.HiddenList) do
					cT.IsHidden = _F
					cq(cT)
				end
				table.clear(e.GuiChanger.HiddenList)
				cE()
				if cA then
					cA()
				end
				if cB then
					cB()
				end
				ae("All Elements Restored", "All game interface elements are now visible.", "Info", 2.5)
			end
			function e.ApplyGuiSliderTransform(cT, cU)
				if e.IsPremium ~= _T then
					return
				end
				local cV = e.GuiChanger.ActiveCategory or "All"
				local cW = e.GuiChanger.CategoryOffsets[cV]
				if not cW then
					cW = { X = 0, Y = 0, Scale = 1.0, Transparency = 0 }
					e.GuiChanger.CategoryOffsets[cV] = cW
				end
				if cT == "X" then
					cW.X = cU
				elseif cT == "Y" then
					cW.Y = cU
				elseif cT == "Scale" then
					cW.Scale = cU
				elseif cT == "Transparency" then
					cW.Transparency = cU
				end
				if not b9() then
					return
				end
				cu()
				for _, cX in _pr(e.GuiChanger.Tracked) do
					if cV == "All" or cX.Category == cV then
						cq(cX)
					end
				end
				if e.GuiChanger.SelectedEntry then
					cA(e.GuiChanger.SelectedEntry)
				end
			end
			local function cT()
				for _, cU in _pr(e.GuiChanger.Tracked) do
					cp(cU)
					if cU.AncestryConn then
						_pc(function()
							cU.AncestryConn:Disconnect()
						end)
						cU.AncestryConn = nil
					end
				end
				table.clear(e.GuiChanger.Tracked)
				table.clear(e.GuiChanger.HiddenList)
				cC()
				cE()
				if cB then
					_pc(cB)
				end
			end
			function e.ToggleGuiChanger(cU)
				if cU == _T and e.IsPremium ~= _T then
					ae("Premium Required", "GUI Changer is exclusive to Premium tier users.", "warning")
					return
				end
				if cU == _T then
					cS()
					cu()
					for _, cV in _pr(e.GuiChanger.Tracked) do
						cq(cV)
					end
					if e.Settings["GUI Changer_Interactive Move Mode"] == _T then
						e.SetGuiMoveMode(_T)
					end
				else
					cR()
					e.SetGuiMoveMode(_F)
					cG(_F)
					cT()
				end
			end
			function e.ResetGuiChanger()
				for _, cU in _pr(e.GuiChanger.CategoryOffsets) do
					cU.X = 0
					cU.Y = 0
					cU.Scale = 1.0
					cU.Transparency = 0
				end
				for _, cU in _pr(e.GuiChanger.Tracked) do
					cU.DragOffsetX = 0
					cU.DragOffsetY = 0
					cU.IsHidden = _F
					cp(cU)
				end
				table.clear(e.GuiChanger.HiddenList)
				cC()
				cE()
				if cB then
					_pc(cB)
				end
				aq("GUI Changer_Offset X", 0)
				aq("GUI Changer_Offset Y", 0)
				aq("GUI Changer_Scale Multiplier", 1.0)
				aq("GUI Changer_HUD Transparency", 0)
				if e.Setters["GUI Changer_Offset X"] then
					_pc(e.Setters["GUI Changer_Offset X"], 0)
				end
				if e.Setters["GUI Changer_Offset Y"] then
					_pc(e.Setters["GUI Changer_Offset Y"], 0)
				end
				if e.Setters["GUI Changer_Scale Multiplier"] then
					_pc(e.Setters["GUI Changer_Scale Multiplier"], 1.0)
				end
				if e.Setters["GUI Changer_HUD Transparency"] then
					_pc(e.Setters["GUI Changer_HUD Transparency"], 0)
				end
				if not e._Teleporting and not e._Unloaded then
					ae(
						"HUD Positions Reset",
						"All game interface elements restored to stock positions & visibility.",
						"Info",
						3.0
					)
				end
			end
			local cU = 0
			local function cV()
				if not b9() then
					if e.GuiChanger.MoveMode or b_.Enabled then
						e.SetGuiMoveMode(_F)
					end
					return
				end
				local cW = tick()
				if (cW - cU) < 0.8 then
					return
				end
				cU = cW
				cS()
				cu()
				for _, cX in _pr(e.GuiChanger.Tracked) do
					cq(cX)
				end
			end
			if E then
				local cW = E.CharacterAdded:Connect(function()
					_tkd(1.0, cV)
				end)
				_tin(e.Connections, cW)
				local cX = E.ChildAdded:Connect(function(ch)
					if ch and ch:IsA("PlayerGui") and b9() then
						task.defer(cV)
					end
				end)
				_tin(e.Connections, cX)
			end
			local cW = workspace.CurrentCamera
			if cW then
				local cX = cW:GetPropertyChangedSignal("ViewportSize"):Connect(function()
					if e.GuiChanger.MoveMode and e.GuiChanger.SelectedEntry then
						cA(e.GuiChanger.SelectedEntry)
					end
				end)
				_tin(e.Connections, cX)
			end
			if b9() then
				cS()
				cu()
				for _, cX in _pr(e.GuiChanger.Tracked) do
					cq(cX)
				end
			end
		end
		function e.InitFakeLagAndDesync()
			if e.GhostContainer and e.GhostContainer.Parent then
				_pc(function()
					e.GhostContainer:Destroy()
				end)
			end
			_pc(function()
				q:UnbindFromRenderStep("Katalyst_DesyncPreCameraRestore")
			end)
			local b9 = _iw("Folder")
			b9.Name = "Katalyst_NetworkGhostVisualizer"
			_pc(function()
				b9.Parent = workspace
			end)
			e.GhostContainer = b9
			local function b_()
				if not b9 or not b9.Parent then
					b9 = _iw("Folder")
					b9.Name = "Katalyst_NetworkGhostVisualizer"
					_pc(function()
						b9.Parent = workspace
					end)
					e.GhostContainer = b9
				end
				return b9
			end
			local ca = nil
			local cb = nil
			local ce = nil
			local cg = nil
			local cj = _F
			local cl = _F
			local co = tick()
			local cp = 0
			local function cq(cr, cs)
				if _tf and _tf(cr) == "Color3" then
					return cr
				end
				if type(cr) == "table" then
					local r = _tn(cr.R or cr[1]) or 1
					local g = _tn(cr.G or cr[2]) or 1
					local b = _tn(cr.B or cr[3]) or 1
					if r > 1 or g > 1 or b > 1 then
						return _cr(_mc(_mf(r), 0, 255), _mc(_mf(g), 0, 255), _mc(_mf(b), 0, 255))
					else
						return _cn(_mc(r, 0, 1), _mc(g, 0, 1), _mc(b, 0, 1))
					end
				end
				return cs or _cr(255, 255, 255)
			end
			local function cr()
				local cs = E.Character
				if not cs then
					return nil, nil, nil
				end
				local cu = cs:FindFirstChild("HumanoidRootPart") or cs:FindFirstChild("Torso")
				local cw = cs:FindFirstChildOfClass("Humanoid")
				return cs, cu, cw
			end
			local function cs()
				if ca and ca.Parent then
					_pc(function()
						ca:Destroy()
					end)
				end
				ca = nil
				if cb and cb.Parent then
					_pc(function()
						cb:Destroy()
					end)
				end
				cb = nil
				ce = nil
			end
			local function cu(cw, cA, cB, cC, cD)
				if not cw or not cA then
					return
				end
				cs()
				local cE = cq(cB, _cr(255, 255, 255))
				cC = (type(cC) == "number") and cC or 0.5
				local cF = cw:FindFirstChild("HumanoidRootPart") or cw:FindFirstChild("Torso")
				if not cF then
					return
				end
				local cG = _iw("Model")
				cG.Name = "Katalyst_GhostMannequin"
				local cH = _iw("Humanoid")
				cH.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				cH.Parent = cG
				local cI = cF.CFrame
				for _, cJ in _ip(cw:GetChildren()) do
					if cJ:IsA("BasePart") and cJ.Name ~= "HumanoidRootPart" and cJ.Name ~= "CheckInterractable" then
						local cK = cJ:Clone()
						cK.Anchored = _T
						cK.CanCollide = _F
						cK.CanTouch = _F
						cK.CanQuery = _F
						cK.CastShadow = _F
						cK.Transparency = 0.99
						cK.Color = cE
						cK.Material = Enum.Material.SmoothPlastic
						cK:SetAttribute("OriginalPartName", cJ.Name)
						for _, cL in _ip(cK:GetChildren()) do
							if cL:IsA("SpecialMesh") then
								cL.TextureId = ""
							else
								cL:Destroy()
							end
						end
						local cL = cI:ToObjectSpace(cJ.CFrame)
						cK.CFrame = cA * cL
						cK.Parent = cG
					elseif cJ:IsA("Accessory") then
						local cK = cJ:FindFirstChild("Handle")
						if cK and cK:IsA("BasePart") then
							local cL = cK:Clone()
							cL.Anchored = _T
							cL.CanCollide = _F
							cL.CanTouch = _F
							cL.CanQuery = _F
							cL.CastShadow = _F
							cL.Transparency = 0.99
							cL.Color = cE
							cL.Material = Enum.Material.SmoothPlastic
							cL:SetAttribute("OriginalPartName", cK.Name)
							for _, cM in _ip(cL:GetChildren()) do
								if cM:IsA("SpecialMesh") or cM:IsA("Mesh") then
									_pc(function()
										cM.TextureId = ""
									end)
								else
									cM:Destroy()
								end
							end
							local cM = cI:ToObjectSpace(cK.CFrame)
							cL.CFrame = cA * cM
							cL.Parent = cG
						end
					end
				end
				local hl = _iw("Highlight")
				hl.Name = "GhostHighlight"
				hl.FillColor = cE
				hl.OutlineColor = _cr(240, 240, 240)
				hl.FillTransparency = cC
				hl.OutlineTransparency = 0.2
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.Adornee = cG
				hl.Parent = cG
				cG.Parent = b_()
				ca = cG
				local cJ = _iw("BillboardGui")
				cJ.Name = "GhostTag"
				cJ.Size = _un(0, 130, 0, 18)
				cJ.StudsOffset = _vn(0, 3.2, 0)
				cJ.AlwaysOnTop = _T
				cJ.Adornee = cG:FindFirstChild("Head") or cG:FindFirstChildWhichIsA("BasePart")
				cJ.Parent = b_()
				cb = cJ
				local cK = _iw("Frame", cJ)
				cK.Size = _un(1, 0, 1, 0)
				cK.BackgroundColor3 = Q.WindowBg
				cK.BorderSizePixel = 0
				local cL = _iw("UICorner", cK)
				cL.CornerRadius = UDim.new(0, 3)
				local cM = _iw("UIStroke", cK)
				cM.Color = Q.BorderActive
				cM.Thickness = 1
				local cN = _iw("TextLabel", cK)
				cN.Size = _un(1, 0, 1, 0)
				cN.BackgroundTransparency = 1
				cN.Font = Enum.Font.Ubuntu
				cN.RichText = _T
				cN.Text = cD or "<b>[SERVER POSITION]</b>"
				cN.TextColor3 = Q.TextActive
				cN.TextSize = 8
				cN.TextXAlignment = Enum.TextXAlignment.Center
				ce = cN
			end
			local function cw(cA, cB, cC, cD)
				if ca and ca.Parent and cA then
					local cE = cq(cD, _cr(255, 255, 255))
					local hl = ca:FindFirstChildOfClass("Highlight")
					if hl then
						_pc(function()
							hl.FillColor = cE
						end)
					end
				end
				if ce and cC then
					ce.Text = cC
				end
			end
			local function cA()
				local _, cB = cr()
				if cB then
					cB.Anchored = _F
				end
				cl = _F
				cj = _F
				cs()
				cg = nil
				co = tick()
			end
			e.ResyncDesyncSilent = cA
			local cB = nil
			_pc(function()
				cB = game:GetService("ProximityPromptService")
			end)
			if cB then
				local cC = cB.PromptButtonHoldBegan:Connect(cA)
				local cD = cB.PromptTriggered:Connect(cA)
				_tin(e.Connections, cC)
				_tin(e.Connections, cD)
			end
			local cC = z.InputBegan:Connect(function(cD)
				if e._Unloaded or e._Teleporting then
					return
				end
				if z:GetFocusedTextBox() then
					return
				end
				if cD.KeyCode == Enum.KeyCode.E or cD.KeyCode == Enum.KeyCode.ButtonX then
					cA()
				end
			end)
			_tin(e.Connections, cC)
			local cD = q.Heartbeat:Connect(function(cE)
				if e._Unloaded or e._Teleporting then
					return
				end
				local cF, cG, cH = cr()
				local cI = workspace.CurrentCamera
				local cJ = cI and cI.CameraType == Enum.CameraType.Scriptable
				if not cF or not cG or not cH or cH.Health <= 0 or not aW(E) or cJ then
					if cl or cj then
						cG.Anchored = _F
						cl = _F
						cj = _F
						cs()
					end
					return
				end
				local cK = be("Network Desync", "Network Desync_Enabled") == _T
				local cL = be("Fake Lag", "Fake Lag_Enabled") == _T
				if cK then
					if cl then
						cl = _F
						cs()
					end
					local cM = cq(e.Settings["Network Desync_Server Ghost Color"], _cr(200, 200, 200))
					local cN = be("Network Desync", "Visualize Server Position") ~= _F
					if not cj then
						cj = _T
						cg = cG.CFrame
						cG.Anchored = _T
						if cN then
							cu(cF, cg, cM, 0.5, "<b>[DESYNC SERVER]</b>")
						end
					end
					if cG.Anchored then
						local cO = cH.MoveDirection
						if cO.Magnitude > 0 then
							local cP = cH.WalkSpeed
							cG.CFrame = cG.CFrame + (cO * (cP * cE))
						end
					end
					if cN and cg then
						local cO = (cG.Position - cg.Position).Magnitude
						cw(cg, cG.Position, _sf('<b>[DESYNC SERVER]</b> <font color="#737373">(%.1fm)</font>', cO), cM)
					end
				elseif cL then
					if cj then
						cj = _F
						cs()
					end
					local cM = _tn(e.Settings["Fake Lag_Simulated Ping"]) or 300
					local cN = _mc(cM / 1000, 0.05, 1.5)
					local cO = cq(e.Settings["Fake Lag_Ghost Color"], _cr(255, 255, 255))
					local cP = _tn(e.Settings["Fake Lag_Ghost Transparency"]) or 50
					local cQ = _mc(cP / 100, 0, 0.95)
					local cR = be("Fake Lag", "View Last Position") ~= _F
					if not cl then
						cl = _T
						co = tick()
						cg = cG.CFrame
						cG.Anchored = _T
						if cR then
							cu(cF, cg, cO, cQ, _sf("<b>[FAKE LAG: %dms]</b>", cM))
						end
					end
					if cG.Anchored then
						local cS = cH.MoveDirection
						if cS.Magnitude > 0 then
							local cT = cH.WalkSpeed
							cG.CFrame = cG.CFrame + (cS * (cT * cE))
						end
					end
					local cS = tick()
					if cS - co >= cN then
						cG.Anchored = _F
						_tkw(0.06)
						if not cG or not cG.Parent then
							return
						end
						cG.Anchored = _T
						cg = cG.CFrame
						co = tick()
						if cR then
							cu(cF, cg, cO, cQ, _sf("<b>[FAKE LAG: %dms]</b>", cM))
						end
					end
					if cR and cg then
						local cT = (cG.Position - cg.Position).Magnitude
						cw(
							cg,
							cG.Position,
							_sf('<b>[FAKE LAG: %dms]</b> <font color="#737373">(%.1fm)</font>', cM, cT),
							cO
						)
					end
				else
					if cl or cj then
						cG.Anchored = _F
						cl = _F
						cj = _F
						cs()
					end
				end
			end)
			_tin(e.Connections, cD)
			function e.ToggleFakeLag(cE)
				aq("Fake Lag_Enabled", cE)
				if not cE then
					cA()
				end
			end
			function e.ToggleNetworkDesync(cE)
				aq("Network Desync_Enabled", cE)
				if not cE then
					cA()
				end
			end
			function e.ResyncDesyncPosition()
				cA()
				ae("Position Resync", "Character resynchronized to real coordinates.", "success", 1.8)
			end
			e.CleanupDesyncAndLag = function()
				cA()
			end
		end
		function e.InitKillerThirdPerson()
			local b9 = _F
			local b_ = 70
			local ca = 14
			local cb = _vn(0, 1.2, 0)
			local ce = 80
			local cg = _F
			local cj = {}
			local cl = {}
			local co = {}
			local function cp(cq)
				table.clear(cj)
				table.clear(cl)
				if not cq then
					return
				end
				for _, cr in _ip(cq:GetDescendants()) do
					if cr:IsA("BasePart") then
						_tin(cj, cr)
					elseif cr:IsA("Decal") then
						_tin(cl, cr)
					end
				end
			end
			local function cq()
				table.clear(co)
				local cr = workspace.CurrentCamera
				if not cr then
					return
				end
				for _, cs in _ip(cr:GetChildren()) do
					if cs:IsA("Model") then
						local cu = cs.Name:lower()
						if cu:find("viewmodel") or cu:find("arms") or cu:find("fp") or cu:find("weapon") then
							for _, p in _ip(cs:GetDescendants()) do
								if p:IsA("BasePart") then
									_tin(co, p)
								end
							end
						end
					end
				end
			end
			local function cr()
				local cs = E.Character
				if not cs then
					return nil, nil
				end
				local cu = cs:FindFirstChildOfClass("Humanoid")
				local cw = cs:FindFirstChild("HumanoidRootPart") or cs:FindFirstChild("Torso")
				return cs, cu, cw
			end
			local function cs(cu)
				if not cu then
					return _F
				end
				return aU(cu)
			end
			local function cu()
				local cw = be("Killer Third-Person", "Killer Third-Person_Enabled")
				if not cw then
					return _F
				end
				if not aW(E) then
					return _F
				end
				local cA = workspace.CurrentCamera
				if cA and cA.CameraType == Enum.CameraType.Scriptable then
					return _F
				end
				local cB, cC = cr()
				if not cB or not cC or cC.Health <= 0 then
					return _F
				end
				local cD = be("Killer Third-Person", "Always Third-Person")
				if cD == nil then
					cD = be("Killer Third-Person", "Always In Third-Person")
				end
				if cD then
					return _T
				end
				local cE = be("Killer Third-Person", "Auto Detect Killer")
				if cE ~= _F then
					return cs(E)
				end
				return _T
			end
			local function cw()
				for i = 1, #cj do
					local cA = cj[i]
					if cA.Parent then
						if cA.Name == "Head" or cA.Name:find("Arm") or cA.Name:find("Torso") then
							cA.LocalTransparencyModifier = 1
						end
					end
				end
				for i = 1, #co do
					local p = co[i]
					if p.Parent then
						p.LocalTransparencyModifier = 0
					end
				end
			end
			local function cA()
				if not be("Killer Third-Person", "Make Killer Visible") then
					return
				end
				for i = 1, #cj do
					local cB = cj[i]
					if cB.Parent then
						if cB.LocalTransparencyModifier > 0 then
							cB.LocalTransparencyModifier = 0
						end
						if cB.Name ~= "HumanoidRootPart" and cB.Transparency >= 0.95 then
							cB.Transparency = 0
						end
					end
				end
				for i = 1, #cl do
					local d = cl[i]
					if d.Parent and d.Transparency >= 0.95 then
						d.Transparency = 0
					end
				end
				for i = 1, #co do
					local p = co[i]
					if p.Parent and p.LocalTransparencyModifier < 1 then
						p.LocalTransparencyModifier = 1
					end
				end
			end
			local function cB()
				cg = _F
				local cC = workspace.CurrentCamera
				local cD, cE = cr()
				if cE then
					_pc(function()
						cE.CameraOffset = _V3.zero
					end)
				end
				local cF = cs(E)
				if cF then
					_pc(function()
						E.CameraMode = Enum.CameraMode.LockFirstPerson
						E.CameraMinZoomDistance = 0.5
						E.CameraMaxZoomDistance = 0.5
					end)
				else
					_pc(function()
						E.CameraMode = Enum.CameraMode.Classic
						E.CameraMinZoomDistance = 0.5
						E.CameraMaxZoomDistance = 128
					end)
				end
				if cC and cC.CameraType ~= Enum.CameraType.Scriptable then
					_pc(function()
						cC.CameraType = Enum.CameraType.Custom
						if cE then
							cC.CameraSubject = cE
						end
						if not (e.IsEnvFovActive and e.IsEnvFovActive()) then
							cC.FieldOfView = b_
						end
					end)
				end
				cw()
				b9 = _F
			end
			local function cC()
				local cD = cu()
				local cE = workspace.CurrentCamera
				local cF, cG = cr()
				if not cD then
					if b9 then
						cB()
					end
					return
				end
				b9 = _T
				if not cE or not cF or not cG then
					return
				end
				if cE.CameraType ~= Enum.CameraType.Custom then
					_pc(function()
						cE.CameraType = Enum.CameraType.Custom
					end)
				end
				if cE.CameraSubject ~= cG then
					_pc(function()
						cE.CameraSubject = cG
					end)
				end
				if E.CameraMode ~= Enum.CameraMode.Classic then
					_pc(function()
						E.CameraMode = Enum.CameraMode.Classic
					end)
				end
				if E.CameraMaxZoomDistance < ca then
					_pc(function()
						E.CameraMaxZoomDistance = 128
					end)
				end
				if not cg then
					cg = _T
					_pc(function()
						E.CameraMinZoomDistance = ca
						_tkd(0.25, function()
							if cu() then
								E.CameraMinZoomDistance = 0.5
							end
						end)
					end)
				end
				if (cG.CameraOffset - cb).Magnitude > 0.05 then
					cG.CameraOffset = cG.CameraOffset:Lerp(cb, 0.25)
				else
					cG.CameraOffset = cb
				end
				if not (e.IsEnvFovActive and e.IsEnvFovActive()) then
					if _ma(cE.FieldOfView - ce) > 0.5 then
						cE.FieldOfView = ce
					end
				end
			end
			q:BindToRenderStep("Katalyst_KillerCameraEnforce", Enum.RenderPriority.Camera.Value - 1, function()
				if e._Unloaded or e._Teleporting then
					return
				end
				if not b9 and not cu() then
					return
				end
				_pc(cC)
			end)
			q:BindToRenderStep("Katalyst_KillerVisibility", Enum.RenderPriority.Last.Value, function()
				if e._Unloaded or e._Teleporting then
					return
				end
				if b9 then
					cA()
				end
			end)
			local cD = nil
			local cE, cF = nil, nil
			local function cG(cH)
				if not cH or cH == cD then
					return
				end
				cD = cH
				if cE then
					_pc(function()
						cE:Disconnect()
					end)
					cE = nil
				end
				if cF then
					_pc(function()
						cF:Disconnect()
					end)
					cF = nil
				end
				cq()
				cE = cH.ChildAdded:Connect(cq)
				cF = cH.ChildRemoved:Connect(cq)
				_tin(e.Connections, cE)
				_tin(e.Connections, cF)
			end
			_pc(function()
				cG(workspace.CurrentCamera)
				_tin(
					e.Connections,
					workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
						cG(workspace.CurrentCamera)
					end)
				)
			end)
			local function cH(cI)
				cp(cI)
				cI.DescendantAdded:Connect(function(cJ)
					if cJ:IsA("BasePart") then
						_tin(cj, cJ)
					elseif cJ:IsA("Decal") then
						_tin(cl, cJ)
					end
				end)
				cI.DescendantRemoving:Connect(function(cJ)
					if cJ:IsA("BasePart") then
						for i = #cj, 1, -1 do
							if cj[i] == cJ then
								_trm(cj, i)
								break
							end
						end
					elseif cJ:IsA("Decal") then
						for i = #cl, 1, -1 do
							if cl[i] == cJ then
								_trm(cl, i)
								break
							end
						end
					end
				end)
			end
			if E.Character then
				cH(E.Character)
			end
			local cI = E.CharacterAdded:Connect(function(cJ)
				if b9 then
					cB()
				end
				cH(cJ)
				local cK = cJ:WaitForChild("Humanoid", 3)
				if cK then
					cK.Died:Connect(function()
						if b9 then
							cB()
						end
					end)
				end
			end)
			_tin(e.Connections, cI)
			local cJ, cK = cr()
			if cK then
				local cL = cK.Died:Connect(function()
					if b9 then
						cB()
					end
				end)
				_tin(e.Connections, cL)
			end
			function e.ToggleKillerThirdPerson(cL)
				if cL then
					local cM = workspace.CurrentCamera
					if cM then
						b_ = cM.FieldOfView
					end
					cg = _F
					ae("Killer Third-Person", "Third-person perspective active for Killer.", "Info", 2.0)
				else
					cB()
					ae("Killer Third-Person", "Restored standard first-person camera.", "Info", 2.0)
				end
			end
			function e.CleanupKillerThirdPerson()
				_pc(function()
					q:UnbindFromRenderStep("Katalyst_KillerCameraEnforce")
				end)
				_pc(function()
					q:UnbindFromRenderStep("Katalyst_KillerVisibility")
				end)
				cB()
			end
		end
		function e.InitBreakSpeed()
			local b9 = nil
			local b_ = 0
			local ca = _F
			local cb = nil
			local ce = 0
			local cg = _F
			local cj = 0
			local cl = nil
			local function co()
				local cp = E and E.Character
				if not cp or not cp:FindFirstChild("Humanoid") or not cp:FindFirstChild("HumanoidRootPart") then
					cg = _F
					return _F
				end
				if b9 and b9.character == cp and b9.state then
					cg = _T
					return _T
				end
				local cq = tick()
				if cp == cl and (cq - cj < 0.5) then
					return cg
				end
				cj = cq
				cl = cp
				local cr = E.Team
				if cr then
					local cs = cr.Name:lower()
					if cs == "survivors" or cs:find("survivor") or cs:find("spectat") or cs:find("lobby") then
						cg = _F
						return _F
					end
					if cs == "killer" or cs == "killers" or cs:find("killer") or cs:find("slasher") then
						cg = _T
						return _T
					end
				end
				if
					cp:GetAttribute("Killer") == _T
					or cp:GetAttribute("Role") == "Killer"
					or E:GetAttribute("Role") == "Killer"
					or cp:FindFirstChild("Machete")
					or cp:FindFirstChild("Knife")
					or cp:FindFirstChild("Weapon")
					or aU(E)
				then
					cg = _T
					return _T
				end
				local pg = E:FindFirstChildOfClass("PlayerGui")
				if pg then
					for _, cs in _ip(pg:GetChildren()) do
						if cs:IsA("ScreenGui") then
							local cu = cs.Name:lower()
							if
								not cu:find("survivor")
								and (
									_sfi(cu, "killer")
									or _sfi(cu, "slasher")
									or _sfi(cu, "stalker")
									or _sfi(cu, "hidden")
									or _sfi(cu, "abyss")
									or _sfi(cu, "cure")
									or _sfi(cu, "veil")
								)
							then
								cg = _T
								return _T
							end
						end
					end
				end
				cg = _F
				return _F
			end
			local cp = _F
			local function cq(cr)
				local cs = E and E.Character
				local cu = co()
				local cw = (e.Settings["Break Pallet/Generator Speed_Enabled"] == _T)
				local cA = _tn(e.Settings["Break Pallet/Generator Speed_Speed Multiplier"]) or 2.0
				cA = _mc(cA, 1.0, 10.0)
				if cu and cs then
					if cw then
						if cs:GetAttribute("breakspeed") ~= cA then
							_pc(function()
								cs:SetAttribute("breakspeed", cA)
							end)
						end
					else
						if cs:GetAttribute("breakspeed") and cs:GetAttribute("breakspeed") > 1 then
							_pc(function()
								cs:SetAttribute("breakspeed", 1)
							end)
						end
					end
					if cw or cp then
						_pc(function()
							local RS = game:GetService("ReplicatedStorage")
							local cB = RS:FindFirstChild("Modules") and RS.Modules:FindFirstChild("Killers")
							local cC = cB and cB:FindFirstChild("KillerConfig")
							if cC then
								local cD = require(cC)
								if cD then
									if _rg(cD, "_origPalletBreakDur") == nil then
										_rs(cD, "_origPalletBreakDur", cD.PALLET_BREAK_DURATION or 2.16)
									end
									local cE = _rg(cD, "_origPalletBreakDur") or 2.16
									if cw then
										cD.PALLET_BREAK_DURATION = _mx(0.1, cE / cA)
										cp = _T
									else
										cD.PALLET_BREAK_DURATION = cE
										cp = _F
									end
								end
							end
						end)
					end
				end
				if not cw or not cu then
					if b9 and type(b9.palletBreak) == "table" then
						local pb = b9.palletBreak
						local cB = _rg(pb, "_origAnimMult") or 1
						local cC = _rg(pb, "_origDurMult") or 1
						pb.animationSpeedMultiplier = cB
						pb.durationSpeedMultiplier = cC
					end
					return
				end
				if b9 and b9.character == cs and type(b9.palletBreak) == "table" then
					local pb = b9.palletBreak
					if _rg(pb, "_origAnimMult") == nil then
						_rs(pb, "_origAnimMult", pb.animationSpeedMultiplier or 1)
						_rs(pb, "_origDurMult", pb.durationSpeedMultiplier or 1)
					end
					local cB = _rg(pb, "_origAnimMult") or 1
					local cC = _rg(pb, "_origDurMult") or 1
					pb.animationSpeedMultiplier = cB * cA
					pb.durationSpeedMultiplier = cC * cA
					return
				end
				local cB = tick()
				if ca or (not cr and (cB - b_ < 2.5)) then
					return
				end
				b_ = cB
				ca = _T
				if getgc and cs then
					_pc(function()
						local cC = getgc(_T)
						if not cC then
							return
						end
						for _, cD in _ip(cC) do
							if type(cD) == "table" then
								if
									_rg(cD, "character") == cs
									and _rg(cD, "state") ~= nil
									and _rg(cD, "humanoid") ~= nil
									and (_rg(cD, "playAnimation") ~= nil or _rg(cD, "playAnimationNoStop") ~= nil)
								then
									b9 = cD
									if cD.humanoid and cD.humanoid.JumpPower ~= 0 then
										cD.humanoid.JumpPower = 0
									end
									if type(cD.palletBreak) == "table" then
										local pb = cD.palletBreak
										if _rg(pb, "_origAnimMult") == nil then
											_rs(pb, "_origAnimMult", pb.animationSpeedMultiplier or 1)
											_rs(pb, "_origDurMult", pb.durationSpeedMultiplier or 1)
										end
										local cE = _rg(pb, "_origAnimMult") or 1
										local cF = _rg(pb, "_origDurMult") or 1
										if cw then
											pb.animationSpeedMultiplier = cE * cA
											pb.durationSpeedMultiplier = cF * cA
										else
											pb.animationSpeedMultiplier = cE
											pb.durationSpeedMultiplier = cF
										end
									end
									break
								end
							end
						end
						table.clear(cC)
					end)
				end
				ca = _F
			end
			local cr = E.CharacterAdded:Connect(function(cs)
				b9 = nil
				cg = _F
				cl = nil
				ce = 0
				cb = cs
				for _, cu in _ip({ 1.2, 3.0 }) do
					_tkd(cu, function()
						if E and E.Character == cs and co() then
							_pc(cq, _T)
						end
					end)
				end
			end)
			_tin(e.Connections, cr)
			_tks(function()
				while not e._Unloaded and not e._Teleporting do
					_tkw(2.5)
					if e._Unloaded or e._Teleporting then
						break
					end
					local cs = (e.Settings["Break Pallet/Generator Speed_Enabled"] == _T)
					if cs and E and E.Character then
						local cu = E.Character
						if cu ~= cb then
							cb = cu
							ce = 0
						end
						local cw = _F
						if not b9 or b9.character ~= cu or not b9.state then
							cw = _T
						elseif b9 and type(b9.palletBreak) == "table" then
							local pb = b9.palletBreak
							local cA = _tn(e.Settings["Break Pallet/Generator Speed_Speed Multiplier"]) or 2.0
							cA = _mc(cA, 1.0, 10.0)
							if pb.durationSpeedMultiplier ~= cA then
								cw = _T
							end
						end
						if cw and ce < 3 and co() then
							ce = ce + 1
							_pc(cq, _T)
						end
					end
				end
			end)
			if E.Character and co() then
				_pc(cq, _T)
			end
			function e.ToggleBreakSpeed(cs)
				aq("Break Pallet/Generator Speed_Enabled", cs)
				_pc(cq, _T)
			end
			function e.UpdateBreakSpeedMultiplier(cs)
				aq("Break Pallet/Generator Speed_Speed Multiplier", cs)
				_pc(cq, _F)
			end
		end
		function e.InitNameSpoofer()
			local b9 = _sm({}, { __mode = "k" })
			local b_ = _sm({}, { __mode = "k" })
			local ca = _F
			local function cb(ce)
				if not ce then
					return _T
				end
				if ad and (ce == ad or ce:IsDescendantOf(ad)) then
					return _T
				end
				if e.GhostContainer and (ce == e.GhostContainer or ce:IsDescendantOf(e.GhostContainer)) then
					return _T
				end
				return _F
			end
			local function ce(cg)
				if not cg or cg == "" then
					return ""
				end
				return (cg:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"))
			end
			local function cg(cj)
				if not cj or #cj < 2 then
					return nil
				end
				local cl = cj:match("^%s*(.-)%s*$")
				if not cl or #cl < 2 then
					return nil
				end
				local co = ce(cl)
				local ci = co:gsub("%a", function(c)
					return _sf("[%s%s]", c:lower(), c:upper())
				end)
				local cp = cl:sub(1, 1):match("%w") ~= nil
				local cq = cl:sub(-1, -1):match("%w") ~= nil
				local cr = ci
				if cp then
					cr = "%f[%w]" .. cr
				end
				if cq then
					cr = cr .. "%f[%W]"
				end
				return cr
			end
			local function cj(cl)
				if not cl then
					return _F
				end
				if aU(cl) then
					return _T
				end
				local co = cl.Character
				if co then
					if co:GetAttribute("Role") == "Killer" or co:GetAttribute("IsKiller") == _T then
						return _T
					end
					if
						co:FindFirstChild("MorphedKiller")
						or co:FindFirstChild("KillerScript")
						or co:FindFirstChild("KillerRoot")
					then
						return _T
					end
				end
				if cl:GetAttribute("Role") == "Killer" or cl:GetAttribute("IsKiller") == _T then
					return _T
				end
				return _F
			end
			local function cl()
				local co = e.Settings["Spoof Names_Target Category"] or "All"
				local cp = e.Settings["Spoof Names_Spoofed Name"] or "Champion"
				if cp == "" then
					cp = "Champion"
				end
				local cq = e.Settings["Spoof Names_Custom Target"] or ""
				local cr = {}
				local function cs(p)
					if not p then
						return
					end
					if p.Name and #p.Name >= 2 then
						_tin(cr, p.Name)
					end
					if p.DisplayName and #p.DisplayName >= 2 and p.DisplayName ~= p.Name then
						_tin(cr, p.DisplayName)
					end
				end
				if cq ~= "" and #cq >= 2 then
					_tin(cr, cq)
				end
				if co == "All" then
					for _, p in _ip(G:GetPlayers()) do
						cs(p)
					end
				elseif co == "Killer" then
					for _, p in _ip(G:GetPlayers()) do
						if cj(p) then
							cs(p)
						end
					end
				elseif co == "Survivors" then
					for _, p in _ip(G:GetPlayers()) do
						if not cj(p) then
							cs(p)
						end
					end
				elseif co:find("%(You%)") then
					cs(E)
				else
					local cu = _F
					for _, p in _ip(G:GetPlayers()) do
						if p.Name:lower() == co:lower() or p.DisplayName:lower() == co:lower() then
							cs(p)
							cu = _T
							break
						end
					end
					if not cu and co ~= "" and co ~= "None" and #co >= 2 then
						_tin(cr, co)
					end
				end
				table.sort(cr, function(a, b)
					return #a > #b
				end)
				local cu = {}
				local cw = {}
				for _, cA in _ip(cr) do
					local cB = cg(cA)
					if cB and not cw[cB] then
						cw[cB] = _T
						_tin(cu, cB)
					end
				end
				return cu, cp
			end
			local function co(cp, cq, cr)
				if not cp or cp == "" or not cq or #cq == 0 then
					return cp
				end
				local cs = cp
				local cu = {}
				local cw = 0
				for _, cA in _ip(cq) do
					if cA and cA ~= "" then
						cs = cs:gsub(cA, function()
							cw = cw + 1
							local cB = _sf("\1__SPOOF_%d__\1", cw)
							cu[cB] = cr
							return cB
						end)
					end
				end
				if cw > 0 then
					for cA, cB in _pr(cu) do
						cs = cs:gsub(cA, function()
							return cB
						end)
					end
				end
				return cs
			end
			local function cp(cq, cr, cs)
				if not cq or not cq.Parent then
					return
				end
				if cb(cq) then
					return
				end
				if not (cq:IsA("TextLabel") or cq:IsA("TextButton") or cq:IsA("TextBox")) then
					return
				end
				if not cr or not cs then
					cr, cs = cl()
				end
				if not cr or #cr == 0 then
					return
				end
				if b9[cq] == nil then
					b9[cq] = cq.Text
				end
				local cu = b9[cq] or cq.Text
				local cw = co(cu, cr, cs)
				if cq.Text ~= cw then
					ca = _T
					_pc(function()
						cq.Text = cw
					end)
					ca = _F
				end
				if not b_[cq] then
					b_[cq] = cq:GetPropertyChangedSignal("Text"):Connect(function()
						if ca then
							return
						end
						if not be("Spoof Names", "Spoof Names_Enabled") then
							return
						end
						if cb(cq) then
							return
						end
						local cA = cq.Text
						local cB, cC = cl()
						if cC and cC ~= "" and not cA:find(cC, 1, _T) then
							b9[cq] = cA
						end
						local cD = co(b9[cq] or cq.Text, cB, cC)
						if cq.Text ~= cD then
							ca = _T
							_pc(function()
								cq.Text = cD
							end)
							ca = _F
						end
					end)
				end
			end
			local function cq(cr, cs, cu)
				if not cr or cb(cr) then
					return
				end
				cs = cs or cl()
				_pc(function()
					for _, cw in _ip(cr:GetDescendants()) do
						if not cb(cw) and (cw:IsA("TextLabel") or cw:IsA("TextButton") or cw:IsA("TextBox")) then
							cp(cw, cs, cu)
						end
					end
				end)
			end
			local function cr()
				if not be("Spoof Names", "Spoof Names_Enabled") then
					return
				end
				local cs, cu = cl()
				if not cs or #cs == 0 then
					return
				end
				local cw = be("Spoof Names", "PlayerGui & In-Game HUD") ~= _F
				local cA = be("Spoof Names", "Overhead Nametags") ~= _F
				local cB = be("Spoof Names", "CoreGui Leaderboard") ~= _F
				if cw then
					local pg = E:FindFirstChildOfClass("PlayerGui")
					if pg then
						cq(pg, cs, cu)
					end
				end
				if cA then
					_pc(function()
						for _, p in _ip(G:GetPlayers()) do
							local cC = p.Character
							if cC then
								for _, cD in _ip(cC:GetDescendants()) do
									if cD:IsA("BillboardGui") or cD:IsA("SurfaceGui") then
										cq(cD, cs, cu)
									end
								end
							end
						end
					end)
				end
				if cB then
					_pc(function()
						for _, cC in _ip(B:GetChildren()) do
							if not cb(cC) then
								cq(cC, cs, cu)
							end
						end
					end)
				end
			end
			local function cs()
				ca = _T
				for cu, cw in _pr(b9) do
					if cu and cu.Parent and not cb(cu) then
						_pc(function()
							cu.Text = cw
						end)
					end
				end
				ca = _F
				b9 = _sm({}, { __mode = "k" })
			end
			local cu = nil
			local function cw(pg)
				if not pg or cu == pg then
					return
				end
				cu = pg
				local cA = pg.DescendantAdded:Connect(function(cB)
					if not be("Spoof Names", "Spoof Names_Enabled") then
						return
					end
					if be("Spoof Names", "PlayerGui & In-Game HUD") == _F then
						return
					end
					if cb(cB) then
						return
					end
					if cB:IsA("TextLabel") or cB:IsA("TextButton") or cB:IsA("TextBox") then
						task.defer(function()
							cp(cB)
						end)
					end
				end)
				_tin(e.Connections, cA)
			end
			local cA = E and E:FindFirstChildOfClass("PlayerGui")
			if cA then
				cw(cA)
			elseif E then
				_tin(
					e.Connections,
					E.ChildAdded:Connect(function(ch)
						if ch and ch:IsA("PlayerGui") then
							cw(ch)
						end
					end)
				)
			end
			local function cB(cC)
				if not cC then
					return
				end
				if be("Spoof Names", "Spoof Names_Enabled") and be("Spoof Names", "Overhead Nametags") ~= _F then
					task.defer(function()
						for _, cD in _ip(cC:GetDescendants()) do
							if cD:IsA("BillboardGui") or cD:IsA("SurfaceGui") then
								cq(cD)
							end
						end
					end)
				end
				local cD = cC.DescendantAdded:Connect(function(cE)
					if not be("Spoof Names", "Spoof Names_Enabled") then
						return
					end
					if be("Spoof Names", "Overhead Nametags") == _F then
						return
					end
					if cE:IsA("BillboardGui") or cE:IsA("SurfaceGui") then
						task.defer(function()
							cq(cE)
						end)
					elseif cE:IsA("TextLabel") or cE:IsA("TextButton") or cE:IsA("TextBox") then
						if cE:FindFirstAncestorOfClass("BillboardGui") or cE:FindFirstAncestorOfClass("SurfaceGui") then
							task.defer(function()
								cp(cE)
							end)
						end
					end
				end)
				_tin(e.Connections, cD)
			end
			local function cC(p)
				if not p then
					return
				end
				if p.Character then
					cB(p.Character)
				end
				local cD = p.CharacterAdded:Connect(cB)
				_tin(e.Connections, cD)
			end
			for _, p in _ip(G:GetPlayers()) do
				cC(p)
			end
			local cD = G.PlayerAdded:Connect(cC)
			_tin(e.Connections, cD)
			_pc(function()
				local cE = B.DescendantAdded:Connect(function(cF)
					if not be("Spoof Names", "Spoof Names_Enabled") then
						return
					end
					if be("Spoof Names", "CoreGui Leaderboard") == _F then
						return
					end
					if cb(cF) then
						return
					end
					if cF:IsA("TextLabel") or cF:IsA("TextButton") or cF:IsA("TextBox") then
						task.defer(function()
							cp(cF)
						end)
					end
				end)
				_tin(e.Connections, cE)
			end)
			function e.ToggleNameSpoofer(cE)
				if cE then
					cr()
					local cF = e.Settings["Spoof Names_Target Category"] or "All"
					local cG = e.Settings["Spoof Names_Spoofed Name"] or "Champion"
					ae("Name Spoofer Active", _sf("Target '%s' -> '%s' across all UIs.", cF, cG), "Info", 2.5)
				else
					cs()
					ae("Name Spoofer Disabled", "Restored all player names across UIs.", "Info", 2.0)
				end
			end
			function e.SetSpooferTargetCategory(cE)
				if be("Spoof Names", "Spoof Names_Enabled") then
					cs()
					cr()
				end
			end
			function e.UpdateCustomSpoofTarget(cE)
				if be("Spoof Names", "Spoof Names_Enabled") then
					cs()
					cr()
				end
			end
			function e.UpdateSpoofedName(cE)
				if be("Spoof Names", "Spoof Names_Enabled") then
					cs()
					cr()
				end
			end
			function e.RefreshNameSpoofing()
				cs()
				cr()
				ae("Names Refreshed", "Rescanned and updated all UI name labels.", "Info", 2.0)
			end
			function e.ResetNameSpoofing()
				cs()
				ae("Names Reverted", "All spoofed labels restored to original values.", "Info", 2.0)
			end
			function e.CleanupNameSpoofer()
				cs()
				for _, cE in _pr(b_) do
					_pc(function()
						cE:Disconnect()
					end)
				end
				b_ = _sm({}, { __mode = "k" })
			end
		end
		function e.InitFlowstateEngine()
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
			local b9 = nil
			_pc(function()
				b9 = _iw("CanvasGroup")
				b9.GroupTransparency = 0
			end)
			if not b9 then
				b9 = _iw("Frame")
			end
			b9.Name = "Katalyst_FlowstateOverlay"
			b9.Size = _un(0, 160, 0, 48)
			b9.Position = _un(0.5, -80, 0.77, 0)
			b9.BackgroundColor3 = _cr(10, 10, 12)
			b9.BackgroundTransparency = 0.15
			b9.BorderSizePixel = 0
			b9.ZIndex = 6
			b9.Visible = _F
			b9.Parent = ad
			e.FlowstateOverlay = b9
			local b_ = _iw("UICorner", b9)
			b_.CornerRadius = UDim.new(0, 5)
			local ca = _iw("UIStroke", b9)
			ca.Color = _cr(255, 255, 255)
			ca.Transparency = 0.90
			ca.Thickness = 1
			local cb = _iw("TextLabel", b9)
			cb.Size = _un(1, -70, 0, 14)
			cb.Position = _un(0, 8, 0, 6)
			cb.BackgroundTransparency = 1
			cb.Font = Enum.Font.GothamBold
			cb.Text = "FLOWSTATE"
			cb.TextSize = 10
			cb.TextColor3 = _cr(160, 160, 165)
			cb.TextXAlignment = Enum.TextXAlignment.Left
			local ce = _iw("TextLabel", b9)
			ce.Size = _un(0, 62, 0, 14)
			ce.Position = _un(1, -70, 0, 6)
			ce.BackgroundTransparency = 1
			ce.Font = Enum.Font.GothamBold
			ce.Text = "READY"
			ce.TextSize = 10
			ce.TextColor3 = _cr(255, 255, 255)
			ce.TextXAlignment = Enum.TextXAlignment.Right
			local cg = _iw("Frame", b9)
			cg.Size = _un(1, -16, 0, 5)
			cg.Position = _un(0, 8, 0, 28)
			cg.BackgroundColor3 = _cr(26, 26, 30)
			cg.BorderSizePixel = 0
			local cj = _iw("UICorner", cg)
			cj.CornerRadius = UDim.new(0, 3)
			local cl = _iw("Frame", cg)
			cl.Size = _un(1, 0, 1, 0)
			cl.BackgroundColor3 = _cr(255, 255, 255)
			cl.BorderSizePixel = 0
			local co = _iw("UICorner", cl)
			co.CornerRadius = UDim.new(0, 3)
			e.RegisterSavedPosition("UI_Pos_FlowstateOverlay", b9, _un(0.5, -80, 0.77, 0))
			e.MakeDraggableHud(b9, nil, { PosKey = "UI_Pos_FlowstateOverlay" })
			local cp = 0
			local cq = 0
			local cr = _F
			local cs = ""
			local cu = nil
			local cw = -1
			local cA = ""
			local cB = nil
			local cC = nil
			local cD = { "climb_obsessing", "climb_collisoning", "climb_collisioning", "climb_colliding" }
			local function cE()
				cC = nil
				_pc(function()
					E:SetAttribute("Flowstate", nil)
				end)
				local cF = E.Character
				if cF then
					_pc(function()
						cF:SetAttribute("Flowstate", nil)
					end)
				end
				local cG = workspace:FindFirstChild(E.Name)
				if cG and cG:IsA("Model") and cG ~= cF then
					_pc(function()
						cG:SetAttribute("Flowstate", nil)
					end)
				end
				for _, cH in _ip(cD) do
					local cI = workspace:FindFirstChild(cH)
					if cI then
						local cJ = cI:FindFirstChild(E.Name)
						if cJ and cJ:IsA("Model") then
							_pc(function()
								cJ:SetAttribute("Flowstate", nil)
							end)
						end
					end
				end
			end
			local function cF(cG)
				if not cG then
					return _F
				end
				local cH = cG:FindFirstChild("CheckInterractable")
				if cH then
					if cH:GetAttribute("isVaulting") == _T or cH:GetAttribute("isSliding") == _T then
						return _T
					end
				end
				if cG:GetAttribute("isVaulting") == _T or E:GetAttribute("isVaulting") == _T then
					return _T
				end
				for _, cI in _ip(cD) do
					local cJ = workspace:FindFirstChild(cI)
					if cJ and cJ:FindFirstChild(E.Name) then
						return _T
					end
				end
				return _F
			end
			local cG = q.RenderStepped:Connect(function()
				local cH = be("Flowstate", "Flowstate_Enabled")
				if not cH then
					if b9.Visible then
						b9.Visible = _F
					end
					e.FlowstateLiveStatus = nil
					return
				end
				if aU(E) then
					if b9.Visible then
						b9.Visible = _F
					end
					e.FlowstateLiveStatus = nil
					cE()
					return
				end
				local cI = E.Character or workspace:FindFirstChild(E.Name)
				local cJ = cI and cI:FindFirstChildWhichIsA("Humanoid")
				local cK = cI and cJ and cJ.Health > 0
				if not cK then
					if b9.Visible then
						b9.Visible = _F
					end
					e.FlowstateLiveStatus = nil
					return
				end
				local cL = cF(cI)
				local cM = tick()
				if cL and not cr then
					if cM >= cp then
						local cN = _tn(e.Settings["Flowstate_Cooldown"]) or 15
						cq = cM + 0.55
						cp = cM + cN
					end
				end
				cr = cL
				local cN = (cM < cp)
				local cO = (cM < cq)
				local cP = cO or not cN
				if cC ~= cP then
					cC = cP
					if E:GetAttribute("Flowstate") ~= cP then
						_pc(function()
							E:SetAttribute("Flowstate", cP)
						end)
					end
					if cI:GetAttribute("Flowstate") ~= cP then
						_pc(function()
							cI:SetAttribute("Flowstate", cP)
						end)
					end
					local cQ = workspace:FindFirstChild(E.Name)
					if cQ and cQ:IsA("Model") and cQ ~= cI then
						if cQ:GetAttribute("Flowstate") ~= cP then
							_pc(function()
								cQ:SetAttribute("Flowstate", cP)
							end)
						end
					end
					for _, cR in _ip(cD) do
						local cS = workspace:FindFirstChild(cR)
						if cS then
							local cT = cS:FindFirstChild(E.Name)
							if cT and cT:IsA("Model") then
								if cT:GetAttribute("Flowstate") ~= cP then
									_pc(function()
										cT:SetAttribute("Flowstate", cP)
									end)
								end
							end
						end
					end
				end
				local cQ = be("Flowstate", "Cooldown Overlay") ~= _F
				if cQ then
					local cR = _tn(e.Settings["Flowstate_Overlay Type"]) or 1
					local cS = (cR == 2)
					if cS then
						if b9.Visible then
							b9.Visible = _F
						end
					else
						if not b9.Visible then
							b9.Visible = _T
						end
					end
					local cT = "READY"
					local cU = _cr(255, 255, 255)
					local cV = 1.0
					if cM < cq then
						cT = "ACTIVE"
						cU = _cr(255, 255, 255)
						cV = 1.0
					elseif cM < cp then
						local cW = _tn(e.Settings["Flowstate_Cooldown"]) or 15
						local cX = cp - cM
						cV = _mc(1 - (cX / _mx(1, cW)), 0, 1)
						cT = _sf("%.1fs", cX)
						cU = _cr(180, 180, 185)
					end
					e.FlowstateLiveStatus = cT
					e.FlowstateLiveColor = cU
					if not cS then
						if cs ~= cT then
							cs = cT
							ce.Text = cT
						end
						if cu ~= cU then
							cu = cU
							ce.TextColor3 = cU
							cl.BackgroundColor3 = cU
						end
						local cW = _mf(cV * 100) / 100
						if cw ~= cW then
							cw = cW
							cl.Size = _un(cV, 0, 1, 0)
						end
					end
				else
					if b9.Visible then
						b9.Visible = _F
					end
					e.FlowstateLiveStatus = nil
				end
			end)
			_tin(e.Connections, cG)
			function e.ToggleFlowstate(cH)
				if cH then
					local cd = _tn(e.Settings["Flowstate_Cooldown"]) or 15
					ae("Flowstate Active", _sf("Perk force-enabled with %.0fs cooldown overlay.", cd), "Info", 2.0)
				else
					cE()
					if b9.Visible then
						b9.Visible = _F
					end
					e.FlowstateLiveStatus = nil
					ae("Flowstate Disabled", "Restored default perk attributes.", "Info", 2.0)
				end
			end
			function e.CleanupFlowstate()
				cE()
				if b9 and b9.Parent then
					_pc(function()
						b9:Destroy()
					end)
				end
			end
		end
		function e.InitObstacleTraversal()
			local function b9(w)
				if not w or not w:IsDescendantOf(workspace) then
					return _F
				end
				local b_ = _slw(w.Name)
				if
					b_ == "window"
					or CollectionService:HasTag(w, "window")
					or CollectionService:HasTag(w, "vaultbox")
				then
					return _T
				end
				if
					w:FindFirstChild("inviswall")
					or w:FindFirstChild("VaultTrigger")
					or w:FindFirstChild("LeapVaultTrigger")
					or w:FindFirstChild("VaultPoint", _T)
				then
					return _T
				end
				return _F
			end
			local function b_(w)
				if not b9(w) then
					return
				end
				if CollectionService:HasTag(w, "Blocked") then
					CollectionService:RemoveTag(w, "Blocked")
				end
				local iw = w:FindFirstChild("inviswall")
				if iw and not iw.CanCollide then
					iw.CanCollide = _T
				end
				local ca = w:FindFirstChild("Bottom")
				if ca and not ca.CanCollide then
					ca.CanCollide = _T
				end
				for _, ch in _ip(w:GetChildren()) do
					local cb = ch.Name:lower()
					if cb:find("spike") or cb:find("block") or cb:find("entity") or cb:find("bamboozle") then
						if ch:IsA("BasePart") then
							ch.Transparency = 1
							ch.CanCollide = _F
						elseif ch:IsA("Model") then
							for _, p in _ip(ch:GetDescendants()) do
								if p:IsA("BasePart") then
									p.Transparency = 1
									p.CanCollide = _F
								end
							end
						end
					end
				end
			end
			local ca = CollectionService:GetInstanceAddedSignal("Blocked"):Connect(function(cb)
				local ce = (e.IsPremium == _T) and (be("Vault Settings", "Never Block") == _T)
				local cg = e.Settings["Vault Settings_Enabled"] == _T
				if cg and ce and not aU(E) and aW(E) then
					b_(cb)
				end
			end)
			_tin(e.Connections, ca)
			local cb = 0
			local ce = q.Heartbeat:Connect(function()
				local cg = tick()
				if cg - cb < 1.5 then
					return
				end
				cb = cg
				local cj = (e.IsPremium == _T) and (be("Vault Settings", "Never Block") == _T)
				local cl = e.Settings["Vault Settings_Enabled"] == _T
				if cl and cj and not aU(E) and aW(E) then
					for _, w in _ip(CollectionService:GetTagged("Blocked")) do
						b_(w)
					end
				end
			end)
			_tin(e.Connections, ce)
			local cg, cj, cl, co = nil, nil, nil, nil
			local cp = _F
			local cq = 0
			local cr = { claimedLook = _F, claimedRotate = _F, origAutoRotate = nil }
			function cr.claim(cs, cu)
				if cs and not cr.claimedRotate then
					cr.origAutoRotate = cs.AutoRotate
					cr.claimedRotate = _T
				end
				if cs then
					cs.AutoRotate = _F
				end
				if cu then
					cu:SetAttribute("overridelookscript", _T)
					cr.claimedLook = _T
				end
			end
			function cr.release(cs, cu)
				if cr.claimedLook then
					cr.claimedLook = _F
					if cu and cu.Parent and cu:GetAttribute("overridelookscript") == _T then
						cu:SetAttribute("overridelookscript", _F)
					end
				end
				if cr.claimedRotate then
					local cw = cr.origAutoRotate
					cr.claimedRotate = _F
					cr.origAutoRotate = nil
					if cs and cs.Parent then
						cs.AutoRotate = (cw ~= nil) and cw or _T
					end
				end
			end
			local function cs()
				if e._Unloaded or e._Teleporting then
					return _F
				end
				if aU(E) or not aW(E) then
					return _F
				end
				local cu = E and E.Character
				if not cu or not cu.Parent then
					return _F
				end
				local cw = cu:GetAttribute("MorphedKiller")
				if
					cu:FindFirstChild("KillerScript")
					or cu:FindFirstChild("KillerRoot")
					or cu:FindFirstChild("MorphedKiller")
					or (cw ~= nil and cw ~= _F)
					or cu:GetAttribute("Killer") == _T
					or cu:GetAttribute("IsKiller") == _T
					or cu:GetAttribute("Role") == "Killer"
				then
					return _F
				end
				if
					not (
						cu:FindFirstChild("SurvivorScript")
						or cu:FindFirstChild("SurvivorRoot")
						or cu:FindFirstChild("CheckInterractable")
					)
				then
					return _F
				end
				return _T
			end
			local function cu()
				if cg and cg._hypnosisOrigEvaluate and cg.evaluate == cg._hypnosisWrappedEvaluate then
					cg.evaluate = cg._hypnosisOrigEvaluate
				end
				if cj then
					if cj._hypnosisOrigValidate and cj._validateFastVault == cj._hypnosisWrappedValidate then
						cj._validateFastVault = cj._hypnosisOrigValidate
					end
					if
						cj._hypnosisOrigCancelVaultTraversal
						and cj._cancelVaultTraversal == cj._hypnosisWrappedCancel
					then
						cj._cancelVaultTraversal = cj._hypnosisOrigCancelVaultTraversal
					end
					if cj._origOnVaultAnimation and cj._onVaultAnimation == cj._hypnosisWrappedOnVault then
						cj._onVaultAnimation = cj._origOnVaultAnimation
					end
					if cj._origOnPalletSlide and cj._onPalletSlide == cj._hypnosisWrappedOnPallet then
						cj._onPalletSlide = cj._origOnPalletSlide
					end
				end
				if cl and cl._hypnosisOrigIsBlocked and cl.isBlocked == cl._hypnosisWrappedIsBlocked then
					cl.isBlocked = cl._hypnosisOrigIsBlocked
				end
				if
					co
					and co._hypnosisOrigFindNearestPoint
					and co.findNearestPoint == co._hypnosisWrappedFindNearestPoint
				then
					co.findNearestPoint = co._hypnosisOrigFindNearestPoint
				end
				cp = _F
			end
			local function cw()
				if e._VaultCompleteHooked then
					return
				end
				local cA = ReplicatedStorage:FindFirstChild("Remotes")
				local cB = cA and cA:FindFirstChild("Window")
				local cC = cB and cB:FindFirstChild("VaultCompleteEvent")
				local cD = e._SafeHookNamecall(function(cE, self, ...)
					local cF = getnamecallmethod()
					if
						cF == "FireServer"
						and _tf(self) == "Instance"
						and (self == cC or self.Name == "VaultCompleteEvent")
					then
						local cG = (e.IsPremium == _T) and (be("Vault Settings", "Never Block") == _T)
						local cH = e.Settings["Vault Settings_Enabled"] == _T
						if cH and cG and not aU(E) and aW(E) then
							return
						end
					end
					return cE(self, ...)
				end)
				if cD then
					e._VaultCompleteHooked = _T
				end
			end
			local function cA()
				if not cs() then
					return
				end
				local cB = ReplicatedStorage:FindFirstChild("Modules")
				local cC = cB and cB:FindFirstChild("Survivors")
				if not cC then
					return
				end
				_pc(function()
					local cD = cC:FindFirstChild("SurvivorVault")
					local SV = cD and require(cD)
					if SV and type(SV.evaluate) == "function" then
						cg = SV
						if not SV._hypnosisOrigEvaluate then
							SV._hypnosisOrigEvaluate = SV.evaluate
						end
						if not SV._hypnosisWrappedEvaluate then
							SV._hypnosisWrappedEvaluate = function(cE, cF)
								if aU(E) or not aW(E) then
									if SV._hypnosisOrigEvaluate then
										return SV._hypnosisOrigEvaluate(cE, cF)
									end
									return _F, "failed", 0
								end
								local cG = be("Vault Settings", "Fast Vault") ~= _F
								local cH = e.Settings["Vault Settings_Enabled"] == _T
								if cH and cG then
									return _T, "ready", 5
								end
								if SV._hypnosisOrigEvaluate then
									return SV._hypnosisOrigEvaluate(cE, cF)
								end
								return _F, "failed", 0
							end
						end
						SV.evaluate = SV._hypnosisWrappedEvaluate
					end
				end)
				_pc(function()
					local cD = cC:FindFirstChild("SurvivorAnimationsController")
					local cE = cD and require(cD)
					if cE and type(cE._validateFastVault) == "function" then
						cj = cE
						if not cE._hypnosisOrigValidate then
							cE._hypnosisOrigValidate = cE._validateFastVault
						end
						if not cE._hypnosisWrappedValidate then
							cE._hypnosisWrappedValidate = function(self, cF, cG)
								if aU(E) or not aW(E) then
									if cE._hypnosisOrigValidate then
										return cE._hypnosisOrigValidate(self, cF, cG)
									end
									return _F, "failed", 0
								end
								local cH = be("Vault Settings", "Fast Vault") ~= _F
								local cI = e.Settings["Vault Settings_Enabled"] == _T
								if cI and cH then
									return _T, "ready", 5
								end
								if cE._hypnosisOrigValidate then
									return cE._hypnosisOrigValidate(self, cF, cG)
								end
								return _F, "failed", 0
							end
						end
						cE._validateFastVault = cE._hypnosisWrappedValidate
					end
				end)
				_pc(function()
					local cD = cC:FindFirstChild("ActionLocks")
					local AL = cD and require(cD)
					if AL and type(AL.isBlocked) == "function" then
						cl = AL
						if not AL._hypnosisOrigIsBlocked then
							AL._hypnosisOrigIsBlocked = AL.isBlocked
						end
						if not AL._hypnosisWrappedIsBlocked then
							AL._hypnosisWrappedIsBlocked = function(cE, cF)
								if aU(E) or not aW(E) then
									if AL._hypnosisOrigIsBlocked then
										return AL._hypnosisOrigIsBlocked(cE, cF)
									end
									return _F
								end
								local cG = (e.IsPremium == _T) and (be("Vault Settings", "Always Vault") == _T)
								local cH = e.Settings["Vault Settings_Enabled"] == _T
								if cH and cG and (cF == "vault" or cF == "palletslide") then
									return _F
								end
								if AL._hypnosisOrigIsBlocked then
									return AL._hypnosisOrigIsBlocked(cE, cF)
								end
								return _F
							end
						end
						AL.isBlocked = AL._hypnosisWrappedIsBlocked
					end
				end)
				_pc(function()
					local cD = cC:FindFirstChild("SurvivorProximity")
					local SP = cD and require(cD)
					if SP and type(SP.findNearestPoint) == "function" then
						co = SP
						if not SP._hypnosisOrigFindNearestPoint then
							SP._hypnosisOrigFindNearestPoint = SP.findNearestPoint
						end
						local cE = SP._hypnosisOrigFindNearestPoint
						if not SP._hypnosisWrappedFindNearestPoint then
							SP._hypnosisWrappedFindNearestPoint = function(self, a2, a3)
								if e._Unloaded or e._Teleporting or e._IsInteractingPrompt or aU(E) or not aW(E) then
									return cE(self, a2, a3)
								end
								local cF = workspace.CurrentCamera
								if cF and cF.CameraType == Enum.CameraType.Scriptable then
									return cE(self, a2, a3)
								end
								local cG = (e.IsPremium == _T) and (be("Vault Settings", "Always Vault") == _T)
								local cH = e.Settings["Vault Settings_Enabled"] == _T
								if cH and cG then
									local cI = self.humanoidRootPart
										or (self.character and self.character:FindFirstChild("HumanoidRootPart"))
									if cI and CollectionService and CollectionService:HasTag(cI, "doing action") then
										return cE(self, a2, a3)
									end
									local cJ = cI and cI.Position
									local cK = 7.5
									if cJ then
										if a2 == "VaultPoint" then
											local cL = nil
											local cM = cK
											for _, v in _ip(CollectionService:GetTagged("VaultPoint")) do
												if v:IsA("BasePart") and not v:IsDescendantOf(self.character) then
													local d = (v.Position - cJ).Magnitude
													if d <= cM then
														cM = d
														cL = v
													end
												end
											end
											if cL then
												return cL
											end
											return nil
										elseif a2 == "PalletPointSlide" then
											local cL = nil
											local cM = cK
											for _, p in _ip(CollectionService:GetTagged("pallet")) do
												local cN = p:GetAttribute("PalletState")
												local cO = (
													cN == "Down"
													or cN == "Dropped"
													or cN == "Fallen"
													or p:GetAttribute("Dropped") == _T
													or p:GetAttribute("IsDropped") == _T
													or p:GetAttribute("DroppedAt") ~= nil
												)
												if cO then
													local cP = p:FindFirstChild("Intact")
													if cP then
														for _, ch in _ip(cP:GetChildren()) do
															if
																ch:IsA("BasePart")
																and (
																	ch.Name == "PalletPoint"
																	or ch.Name == "PalletPointSlide"
																)
															then
																local d = (ch.Position - cJ).Magnitude
																if d <= cM then
																	cM = d
																	cL = ch
																end
															end
														end
													else
														for _, ch in _ip(p:GetDescendants()) do
															if
																ch:IsA("BasePart")
																and (
																	ch.Name == "PalletPoint"
																	or ch.Name == "PalletPointSlide"
																	or ch.Name == "RootPart"
																)
															then
																local d = (ch.Position - cJ).Magnitude
																if d <= cM then
																	cM = d
																	cL = ch
																end
															end
														end
													end
												end
											end
											if cL then
												return cL
											end
											return nil
										end
									end
								end
								return cE(self, a2, a3)
							end
						end
						SP.findNearestPoint = SP._hypnosisWrappedFindNearestPoint
					end
				end)
				_pc(function()
					local cD = cC:FindFirstChild("SurvivorAnimationsController")
					local cE = cD and require(cD)
					if cE and type(cE._cancelVaultTraversal) == "function" then
						cj = cE
						if not cE._hypnosisOrigCancelVaultTraversal then
							cE._hypnosisOrigCancelVaultTraversal = cE._cancelVaultTraversal
						end
						if not cE._hypnosisWrappedCancel then
							cE._hypnosisWrappedCancel = function(self)
								if aU(E) or not aW(E) then
									if cE._hypnosisOrigCancelVaultTraversal then
										return cE._hypnosisOrigCancelVaultTraversal(self)
									end
									return
								end
								local cF = workspace.CurrentCamera
								if cF and cF.CameraType == Enum.CameraType.Scriptable then
									if cE._hypnosisOrigCancelVaultTraversal then
										return cE._hypnosisOrigCancelVaultTraversal(self)
									end
									return
								end
								local cG = (e.IsPremium == _T) and (be("Vault Settings", "Never Block") == _T)
								local cH = e.Settings["Vault Settings_Enabled"] == _T
								if
									cH
									and cG
									and self
									and self.isVaulting
									and not (self.character and self.character:GetAttribute("Knocked") == _T)
								then
									return
								end
								if cE._hypnosisOrigCancelVaultTraversal then
									return cE._hypnosisOrigCancelVaultTraversal(self)
								end
							end
						end
						cE._cancelVaultTraversal = cE._hypnosisWrappedCancel
					end
				end)
				_pc(function()
					local cD = cC:FindFirstChild("SurvivorAnimationsController")
					local cE = cC:FindFirstChild("SurvivorVault")
					local cF = cD and require(cD)
					local SV = cE and require(cE)
					if not (cF and SV) then
						return
					end
					cj = cF
					cg = SV
					local cG = nil
					local cH = cF._origOnVaultAnimation or cF._onVaultAnimation
					local cI = (type(debug) == "table" and debug.getupvalues) or getupvalues
					if cH and type(cI) == "function" then
						local cJ, cK = _pc(cI, cH)
						if cJ and cK then
							for _, v in _pr(cK) do
								if type(v) == "function" and not cG then
									cG = v
									break
								end
							end
						end
					end
					if not cF._origOnVaultAnimation then
						cF._origOnVaultAnimation = cF._onVaultAnimation
					end
					if not cF._origOnPalletSlide then
						cF._origOnPalletSlide = cF._onPalletSlide
					end
					if not cF._hypnosisWrappedOnVault then
						cF._hypnosisWrappedOnVault = function(self, a2, a3, a4)
							if aU(E) or not aW(E) then
								return cF._origOnVaultAnimation(self, a2, a3, a4)
							end
							local cJ = workspace.CurrentCamera
							if cJ and cJ.CameraType == Enum.CameraType.Scriptable then
								return cF._origOnVaultAnimation(self, a2, a3, a4)
							end
							local cK = e.Settings["Vault Settings_Enabled"] == _T
							local cL = _tn(e.Settings["Vault Settings_Vault Speed"])
								or _tn(e.Settings["Vault Speed"])
								or _tn(e.Settings["Universal Obstacle Vault_Vault Speed Factor"])
								or 1.0
							local cM = _tn(e.Settings["Vault Settings_Vault Endlag (s)"])
								or _tn(e.Settings["Vault Endlag (s)"])
								or 0.0
							local cN = (e.IsPremium == _T) and (be("Vault Settings", "Never Block") == _T)
							if not cK or (cL == 1.0 and cM == 0.0 and not cN) then
								return cF._origOnVaultAnimation(self, a2, a3, a4)
							end
							if not (self.character and self.humanoid and self.humanoidRootPart and self.animator) then
								return
							end
							if self.isVaulting or self.humanoidRootPart:HasTag("doing action") then
								return
							end
							local v2, v3 = self:_validateFastVault(a2, a3)
							self.character:SetAttribute(
								"__VaultFireCount",
								((self.character:GetAttribute("__VaultFireCount")) or 0) + 1
							)
							local cO = "fast"
							if not v2 then
								cO = not a3 and "slow" or "medium"
							end
							self.character:SetAttribute("VaultTier", cO)
							self.character:SetAttribute("VaultReason", v3)
							table.clear(self._runUpSamples)
							self:_stopAllAnimations()
							self.isVaulting = _T
							self.vaultToken = (self.vaultToken or 0) + 1
							local cP = self.vaultToken
							local cQ = a2.Parent
							local cR = cQ and cQ:FindFirstChild("inviswall")
							local cS = cQ and cQ:FindFirstChild("Bottom")
							local cT = self.character.HumanoidRootPart
							self.vaultEntryCFrame = cT.CFrame
							self.activeVaultPoint = a2
							self.activeVaultRequestId = a4
							self.activeVaultWall = cR
							self.activeVaultBottom = cS
							self.activeVaultWallCollision = cR and cR.CanCollide
							self.activeVaultBottomCollision = cS and cS.CanCollide
							local v1 = a2.CFrame * _cf(0, 2, -1)
							self.vaultEvent:FireServer(a2, a3, a4, self.character, v1)
							self.character:SetAttribute("ChainPullbackFacePoint", cT.Position)
							self.character:SetAttribute("ChainPullbackAxis", a2.CFrame.LookVector)
							self:_setWalkSpeedInstant(0)
							self.humanoid.JumpPower = 0
							cr.claim(self.humanoid, self.character)
							local cU = cT.Position - v1.Position
							local v5 = _mx(
								_vn(cU.X, 0, cU.Z).Magnitude
									/ _mx((a3 and self.runSpeed or self.normalWalkSpeed) * (self:_getSpeedBoost()), 1),
								0.016666666666666666
							)
							local cV = self:_getWindupStride(a3)
							local cW = _T
							if cG then
								cW = cG(cT, self.humanoid, _tw(v5, Enum.EasingStyle.Linear), v1, function()
									return self.vaultToken == cP and self.isVaulting
								end)
							end
							if cW and self.vaultToken == cP and self.isVaulting then
								local cX = "WalkingVaultAnimation"
								if v2 then
									cX = (math.random() < 0.5) and "RunningVaultAnimation" or "RunningVaultAnimation2"
								end
								if v2 then
									_tkd(0.1, function()
										self.fastvault:FireServer(self.player)
									end)
								end
								local cY = self.smartAnimations[cX] or self:_tryLoadSmartAnimation(cX)
								self.activeVaultTrack = cY
								if cY then
									if cR then
										cR.CanCollide = _F
									end
									if cS then
										cS.CanCollide = _F
									end
									cY:GetMarkerReachedSignal("isvaulting"):Connect(function()
										if self.vaultToken == cP and self.isVaulting then
											self.VaultCompleteEventpart1:FireServer(a4, self.character)
										end
									end)
									if cV and cV.IsPlaying then
										cV:Stop(0.25)
									end
									local cZ = _mc(cL, 1.0, 2.5)
									local c0 = 1.0
									if v2 then
										c0 = 1.0
									elseif a3 then
										c0 = 1.7
									end
									local c5 = cY.Length
									if not c5 then
										if v2 then
											c5 = 0.525
										elseif not a3 then
											c5 = 1.417
										else
											c5 = 0.725
										end
									end
									local c6 = c5 / (c0 * cZ)
									local c7 = _F
									local c8
									if cY.Completed and type(cY.Completed.Connect) == "function" then
										c8 = cY.Completed:Connect(function()
											c7 = _T
											if c8 then
												c8:Disconnect()
												c8 = nil
											end
										end)
									end
									cY:Play(c0 * cZ, _F)
									local c9 = os.clock()
									local c_ = c6 + 0.05
									while not c7 and (os.clock() - c9) < c_ do
										q.Heartbeat:Wait()
									end
									if c8 then
										c8:Disconnect()
										c8 = nil
									end
									if cM > 0 then
										_tkw(cM)
									end
									if cY.Track and cY.Track.IsPlaying then
										cY.Track:Stop(0.10)
									end
								end
								if cV and cV.IsPlaying then
									cV:Stop(0.25)
								end
								if self.vaultToken ~= cP then
									return
								end
								if cN then
									self._lastVaultWindow = nil
									self._lastVaultWindowUntil = nil
								else
									self._lastVaultWindow = cQ
									self._lastVaultWindowUntil = os.clock() + (SV and SV.REPEAT_WINDOW_TIME or 1.0)
								end
								self.isVaulting = _F
								self.humanoid.JumpPower = 0
								cr.release(self.humanoid, self.character)
								self:_finishVaultOrSlideSpeed(_T)
								_tkd(0.08, function()
									if cR then
										cR.CanCollide = _T
									end
									if cS then
										cS.CanCollide = _T
									end
								end)
								self.activeVaultTrack = nil
								self.activeVaultPoint = nil
								self.activeVaultWall = nil
								self.activeVaultBottom = nil
								if self.motherscript then
									self.motherscript:SetAttribute("isVaulting", _F)
								end
								self:_checkConditions()
								if not cN then
									_tkw(0.05)
									self.VaultCompleteEvent:FireServer(a2, _F, a4, self.character)
								end
								return
							end
							if cV and cV.IsPlaying then
								cV:Stop(0.1)
							end
							if self.isVaulting and self.activeVaultRequestId == a4 then
								self:_cancelVaultTraversal()
							end
							if self.vaultToken == cP then
								cr.release(self.humanoid, self.character)
							end
						end
					end
					if not cF._hypnosisWrappedOnPallet then
						cF._hypnosisWrappedOnPallet = function(self, a2, a3, a4)
							if aU(E) or not aW(E) then
								return cF._origOnPalletSlide(self, a2, a3, a4)
							end
							local cJ = workspace.CurrentCamera
							if cJ and cJ.CameraType == Enum.CameraType.Scriptable then
								return cF._origOnPalletSlide(self, a2, a3, a4)
							end
							local cK = e.Settings["Vault Settings_Enabled"] == _T
							local cL = _tn(e.Settings["Vault Settings_Vault Speed"])
								or _tn(e.Settings["Vault Speed"])
								or _tn(e.Settings["Universal Obstacle Vault_Vault Speed Factor"])
								or 1.0
							local cM = _tn(e.Settings["Vault Settings_Vault Endlag (s)"])
								or _tn(e.Settings["Vault Endlag (s)"])
								or 0.0
							if not cK or (cL == 1.0 and cM == 0.0) then
								return cF._origOnPalletSlide(self, a2, a3, a4)
							end
							if self.isSlideingPallet or self.humanoidRootPart:HasTag("doing action") then
								return
							end
							self:_stopAllAnimations()
							local cN = a2.Parent and a2.Parent.PrimaryPart
							local cO = not not a2:FindFirstChild("Reversed")
							local cP = cN and cN:FindFirstChild("inviswall")
							self.isSlideingPallet = _T
							self.characterspeed = self.character.HumanoidRootPart.Velocity.Magnitude
							self.slideToken = (self.slideToken or 0) + 1
							local cQ = self.slideToken
							self.slideEntryCFrame = self.character.HumanoidRootPart.CFrame
							self.activeSlidePoint = a2
							self.activeSlideRequestId = a4
							self.activeSlideWall = cP
							self.activeSlideWallCollision = cP and cP.CanCollide
							self.character:SetAttribute(
								"ChainPullbackFacePoint",
								self.character.HumanoidRootPart.Position
							)
							self.character:SetAttribute("ChainPullbackAxis", a2.CFrame.LookVector)
							self:_setWalkSpeedInstant(0)
							self.humanoid.JumpPower = 0
							cr.claim(self.humanoid, self.character)
							local cR = self:_getWindupStride(a3)
							local cS = a2.CFrame * _cf(0.05, 0.9, 0.4)
							local cT = self.character.HumanoidRootPart.Position - cS.Position
							local cU = _vn(cT.X, 0, cT.Z).Magnitude
							local cV = a3 and self.runSpeed or self.normalWalkSpeed
							local cW = cV * self:_getSpeedBoost()
							local cX = _T
							if cG then
								cX = cG(
									self.character.HumanoidRootPart,
									self.humanoid,
									_tw(_mx(cU / _mx(cW, 1), 0.016666666666666666), Enum.EasingStyle.Linear),
									cS,
									function()
										return self.slideToken == cQ and self.isSlideingPallet
									end
								)
							end
							if cX and self.slideToken == cQ and self.isSlideingPallet then
								local cY
								if not cO then
									cY = not a3 and "RunningSlideWalkAnimation2" or "RunningSlideAnimation2"
								else
									cY = not a3 and "RunningSlideWalkAnimationRe2" or "RunningSlideAnimationReversed2"
								end
								local cZ = self.smartAnimations[cY] or self:_tryLoadSmartAnimation(cY)
								self.activeSlideTrack = cZ
								if cZ then
									if cP then
										cP.CanCollide = _F
									end
									if cR and cR.IsPlaying then
										cR:Stop(0.25)
									end
									local c0 = _mc(cL, 1.0, 2.5)
									local c5 = 1.0
									local c6 = cZ.Length or 0.8
									local c7 = c6 / (c5 * c0)
									local c8 = _F
									local c9
									if cZ.Completed and type(cZ.Completed.Connect) == "function" then
										c9 = cZ.Completed:Connect(function()
											c8 = _T
											if c9 then
												c9:Disconnect()
												c9 = nil
											end
										end)
									end
									cZ:Play(c5 * c0, _F)
									local c_ = os.clock()
									local da = c7 + 0.05
									while not c8 and (os.clock() - c_) < da do
										q.Heartbeat:Wait()
									end
									if c9 then
										c9:Disconnect()
										c9 = nil
									end
									if cM > 0 then
										_tkw(cM)
									end
									if cZ.Track and cZ.Track.IsPlaying then
										cZ.Track:Stop(0.10)
									end
								end
								if cR and cR.IsPlaying then
									cR:Stop(0.25)
								end
								if self.slideToken ~= cQ then
									return
								end
								self.isSlideingPallet = _F
								self.humanoid.JumpPower = 0
								cr.release(self.humanoid, self.character)
								self:_finishVaultOrSlideSpeed(_F)
								_tkd(0.08, function()
									if cP then
										cP.CanCollide = _T
									end
								end)
								self.activeSlideTrack = nil
								self.activeSlidePoint = nil
								self.activeSlideWall = nil
								if self.motherscript then
									self.motherscript:SetAttribute("isSliding", _F)
								end
								self:_checkConditions()
								return
							end
							if cR and cR.IsPlaying then
								cR:Stop(0.1)
							end
							if self.slideToken == cQ then
								self.isSlideingPallet = _F
								cr.release(self.humanoid, self.character)
							end
						end
					end
					cF._onVaultAnimation = cF._hypnosisWrappedOnVault
					cF._onPalletSlide = cF._hypnosisWrappedOnPallet
				end)
				cp = (cg ~= nil or cj ~= nil or cl ~= nil or co ~= nil)
			end
			local cB = q.Heartbeat:Connect(function()
				if e._Unloaded or e._Teleporting then
					if cp then
						cu()
					end
					if cr.claimedLook or cr.claimedRotate then
						local cC = E and E.Character
						local cD = cC and cC:FindFirstChildOfClass("Humanoid")
						cr.release(cD, cC)
					end
					return
				end
				local cC = e.Settings["Vault Settings_Enabled"] == _T
				local cD = cC and cs()
				if cD then
					local cE = os.clock()
					if not cp or (cE - cq) >= 1.5 then
						cq = cE
						cA()
						if e.IsPremium == _T and be("Vault Settings", "Never Block") == _T then
							cw()
						end
					end
				elseif cp then
					cu()
				end
				if cr.claimedLook or cr.claimedRotate then
					local cE = E and E.Character
					local cF = cE and cE:FindFirstChildOfClass("Humanoid")
					local cG = cE and cE:FindFirstChild("HumanoidRootPart")
					local cH = workspace.CurrentCamera
					local cI = cH and cH.CameraType == Enum.CameraType.Scriptable
					local cJ = not aW(E)
					local cK = aU(E)
					local cL = cG and CollectionService and CollectionService:HasTag(cG, "doing action")
					if cK or cJ then
						cr.release(cF, cE)
					elseif cI or cL then
						cr.claimedLook = _F
						cr.claimedRotate = _F
						cr.origAutoRotate = nil
					elseif not cD then
						cr.release(cF, cE)
					end
				end
			end)
			_tin(e.Connections, cB)
			function e.ToggleObstacleTraversal(cC)
				aq("Vault Settings_Enabled", cC == _T)
				if cC then
					if cs() then
						cA()
						if e.IsPremium == _T and be("Vault Settings", "Never Block") == _T then
							cw()
						end
					end
					ae("Obstacle Traversal Active", "Fast Vault, Always Vault, and Never Block enabled.", "Info", 2.2)
				else
					cu()
					if cr.claimedLook or cr.claimedRotate then
						local cD = E and E.Character
						local cE = cD and cD:FindFirstChildOfClass("Humanoid")
						cr.release(cE, cD)
					end
					ae("Obstacle Traversal Disabled", "Default vault and obstacle mechanics restored.", "Info", 2.0)
				end
			end
			e.ToggleVaultSettings = e.ToggleObstacleTraversal
		end
		function e.InitAbilityTrajectories()
			local b9 = _iw("Folder")
			b9.Name = "Katalyst_CureTrajectory"
			_pc(function()
				b9.Parent = workspace.Terrain
			end)
			e.CureTrajectoryContainer = b9
			local b_ = _iw("Folder")
			b_.Name = "Katalyst_AbyssalTrajectory"
			_pc(function()
				b_.Parent = workspace.Terrain
			end)
			e.AbyssalTrajectoryContainer = b_
			local ca = _iw("Folder")
			ca.Name = "Katalyst_HiddenTrajectory"
			_pc(function()
				ca.Parent = workspace.Terrain
			end)
			e.HiddenTrajectoryContainer = ca
			local cb = nil
			local ce = nil
			local cg = nil
			local cj = 0
			local function cl()
				local co, cp, cq = nil, nil, nil
				for _, pl in _ip(G:GetPlayers()) do
					local c = pl.Character
					if c then
						local cr = c:GetAttribute("MorphedKiller")
						if cr == "Cure" or c:GetAttribute("Cure") == _T or c:FindFirstChild("Flask") then
							co = c
						elseif cr == "Abysswalker" or c:GetAttribute("Abysswalker") == _T then
							cp = c
						elseif cr == "TheHidden" or cr == "Hidden" or c:GetAttribute("Hidden") == _T then
							cq = c
						end
					end
				end
				if not co or not cp or not cq then
					for _, cr in _ip(workspace:GetChildren()) do
						if cr:IsA("Model") then
							local cs = cr:GetAttribute("MorphedKiller")
							if
								not co and (cs == "Cure" or cr:GetAttribute("Cure") == _T or cr:FindFirstChild("Flask"))
							then
								co = cr
							elseif not cp and (cs == "Abysswalker" or cr:GetAttribute("Abysswalker") == _T) then
								cp = cr
							elseif
								not cq and (cs == "TheHidden" or cs == "Hidden" or cr:GetAttribute("Hidden") == _T)
							then
								cq = cr
							end
						end
					end
				end
				cb = co
				ce = cp
				cg = cq
			end
			local function co()
				local cp = tick()
				local cq = (cb and not cb.Parent) or (ce and not ce.Parent) or (cg and not cg.Parent)
				if cq or (cp - cj) >= 1.5 then
					cj = cp
					cl()
				end
			end
			local function cp()
				co()
				return cb
			end
			local function cq()
				co()
				return ce
			end
			local function cr()
				co()
				return cg
			end
			local function cs(cu, cw)
				if _tf(cu) == "Color3" then
					return cu
				end
				if type(cu) == "table" and #cu >= 3 then
					local r = _tn(cu[1]) or 1
					local g = _tn(cu[2]) or 1
					local b = _tn(cu[3]) or 1
					if r > 1 or g > 1 or b > 1 then
						return _cr(r, g, b)
					end
					return _cn(r, g, b)
				end
				return cw or _cr(255, 255, 255)
			end
			local cu = {}
			local cw = nil
			local FT = nil
			local function cA()
				for _, cB in _ip(cu) do
					if cB and cB.Parent then
						cB:Destroy()
					end
				end
				table.clear(cu)
				if cw and cw.Parent then
					cw:Destroy()
					cw = nil
				end
			end
			local function cB(cC, cD)
				if not cC or #cC < 2 then
					cA()
					return
				end
				local cE = #cC - 1
				for i = 1, cE do
					local cF = cu[i]
					if not cF or not cF.Parent then
						cF = _iw("LineHandleAdornment")
						cF.Name = "CureSeg_" .. i
						cF.Adornee = workspace.Terrain
						cF.Thickness = 3.5
						cF.AlwaysOnTop = _T
						cF.ZIndex = 5
						cF.Parent = b9
						cu[i] = cF
					end
					local p1 = cC[i]
					local p2 = cC[i + 1]
					local cG = (p2 - p1).Magnitude
					cF.Length = cG
					cF.Color3 = cD
					cF.Visible = cG > 0.01
					if cG > 0.01 then
						cF.CFrame = _CF.lookAt(p1, p2)
					end
				end
				for i = cE + 1, #cu do
					if cu[i] and cu[i].Parent then
						cu[i]:Destroy()
					end
					cu[i] = nil
				end
				local cF = cC[#cC]
				if not cw or not cw.Parent then
					local cG = _iw("SphereHandleAdornment")
					cG.Name = "CureImpactMarker"
					cG.Adornee = workspace.Terrain
					cG.Radius = 0.65
					cG.AlwaysOnTop = _T
					cG.ZIndex = 6
					cG.Parent = b9
					cw = cG
				end
				cw.CFrame = _cf(cF)
				cw.Color3 = cD
				cw.Visible = _T
			end
			local function cC(cD)
				if not cD or not cD.Parent then
					return _F
				end
				local cE = cD:FindFirstChild("Flask")
					or (cD:FindFirstChild("Weapon") and cD.Weapon:FindFirstChild("Flask"))
				if cE then
					local cF = cE:FindFirstChild("main")
						or cE:FindFirstChild("FallbackFlask")
						or cE.PrimaryPart
						or cE:FindFirstChildWhichIsA("BasePart")
					if cF and cF:IsA("BasePart") and cF.Transparency < 0.5 then
						return _T
					end
				end
				local cF = cD:FindFirstChildOfClass("Humanoid")
				local cG = cF and cF:FindFirstChildOfClass("Animator")
				if cG then
					for _, cH in _ip(cG:GetPlayingAnimationTracks()) do
						local cI = cH.Animation
						local cJ = cI and cI.AnimationId or ""
						if
							cJ:find("121108316060822")
							or cJ:find("79390410596403")
							or cJ:find("99210996402874")
							or cJ:find("134502209203983")
							or cJ:find("112368965487482")
							or cJ:find("80719429000028")
						then
							return _T
						end
					end
				end
				return _F
			end
			local cD = {}
			local function cE(cF)
				if not cF or not cF.Parent then
					return
				end
				if cF.Name == "FlaskZone" and cF:IsA("BasePart") and not cD[cF] then
					local cG = be("The Cure", "Poison Cloud Hitbox") ~= _F
					local cH = cs(e.Settings["The Cure_Cloud Color_Color"], _cr(80, 220, 60))
					local cI = (_tn(e.Settings["The Cure_Cloud Transparency (%)"]) or 85) / 100
					local cJ = cF:GetAttribute("HazardRadius") or (cF.Size.X / 2)
					if cJ <= 0 then
						cJ = 12
					end
					local cK = _iw("SphereHandleAdornment")
					cK.Name = "CloudVisual"
					cK.Adornee = cF
					cK.Radius = cJ
					cK.Color3 = cH
					cK.Transparency = cI
					cK.AlwaysOnTop = _T
					cK.ZIndex = 3
					cK.Visible = cG
					cK.Parent = b9
					local cL
					cL = cF.AncestryChanged:Connect(function(_, cM)
						if not cM then
							if cL then
								cL:Disconnect()
							end
							if cK and cK.Parent then
								cK:Destroy()
							end
							cD[cF] = nil
						end
					end)
					cD[cF] = { adorn = cK, conn = cL }
				end
			end
			local cF = workspace.ChildAdded:Connect(cE)
			_tin(e.Connections, cF)
			for _, cG in _ip(workspace:GetChildren()) do
				if cG.Name == "FlaskZone" then
					cE(cG)
				end
			end
			local function cG()
				local cH = be("The Cure", "Poison Cloud Hitbox") ~= _F
				for fz, cI in _pr(cD) do
					if cI.adorn and cI.adorn.Parent then
						if cI.adorn.Visible ~= cH then
							cI.adorn.Visible = cH
						end
					end
				end
			end
			local cH = 2.4
			local cI = 3.8
			local cJ = nil
			local cK = "IDLE"
			local cL = 0
			local cM = nil
			local function cN(cO, cP)
				local cQ = _RP.new()
				if cP then
					cQ.FilterDescendantsInstances = { cP }
				end
				cQ.FilterType = Enum.RaycastFilterType.Exclude
				local cR = cO + _vn(0, 1.0, 0)
				local cS = workspace:Raycast(cR, _vn(0, -12.0, 0), cQ)
				local cT = cS and cS.Position.Y or (cO.Y - 4.0)
				local cU = cT + (cH / 2)
				return _vn(cO.X, cU, cO.Z)
			end
			local function cO()
				if cM then
					cM:Disconnect()
					cM = nil
				end
				for _, ch in _ip(b_:GetChildren()) do
					ch:Destroy()
				end
				cJ = nil
				cK = "IDLE"
			end
			local function cP(cQ, cR, cS)
				if not cQ or not cQ.startPos or not cQ.dir then
					cO()
					return
				end
				local cT = cQ.startPos
				local cU = cQ.dir.Unit
				local cV = cQ.range or 245.0
				local cW = cT + cU * cV
				local cX = cT + cU * (cV / 2)
				local cY = _CF.lookAt(cX, cX + cU)
				if cR == "Hitbox" then
					local cZ = b_:FindFirstChild("CenterLine")
					if cZ then
						cZ:Destroy()
					end
					local c0 = b_:FindFirstChild("ImpactMarker")
					if c0 then
						c0:Destroy()
					end
					local c5 = b_:FindFirstChild("SweptHitbox")
					if not c5 then
						c5 = _iw("BoxHandleAdornment")
						c5.Name = "SweptHitbox"
						c5.Adornee = workspace.Terrain
						c5.Transparency = 0.80
						c5.AlwaysOnTop = _T
						c5.ZIndex = 4
						c5.Parent = b_
					end
					c5.CFrame = cY
					c5.Size = _vn(cI, cH, cV)
					c5.Color3 = cS
					local c6 = b_:FindFirstChild("ImpactFace")
					if not c6 then
						c6 = _iw("BoxHandleAdornment")
						c6.Name = "ImpactFace"
						c6.Adornee = workspace.Terrain
						c6.Transparency = 0.50
						c6.AlwaysOnTop = _T
						c6.ZIndex = 5
						c6.Parent = b_
					end
					c6.CFrame = _CF.lookAt(cW, cW + cU)
					c6.Size = _vn(cI, cH, 0.3)
					c6.Color3 = cS
				else
					local cZ = b_:FindFirstChild("SweptHitbox")
					if cZ then
						cZ:Destroy()
					end
					local c0 = b_:FindFirstChild("ImpactFace")
					if c0 then
						c0:Destroy()
					end
					local c5 = b_:FindFirstChild("CenterLine")
					if not c5 then
						c5 = _iw("LineHandleAdornment")
						c5.Name = "CenterLine"
						c5.Adornee = workspace.Terrain
						c5.AlwaysOnTop = _T
						c5.ZIndex = 5
						c5.Thickness = 4.0
						c5.Parent = b_
					end
					c5.Length = cV
					c5.Color3 = cS
					c5.CFrame = _CF.lookAt(cT, cW)
					local c6 = b_:FindFirstChild("ImpactMarker")
					if not c6 then
						c6 = _iw("SphereHandleAdornment")
						c6.Name = "ImpactMarker"
						c6.Adornee = workspace.Terrain
						c6.Radius = 0.6
						c6.AlwaysOnTop = _T
						c6.ZIndex = 6
						c6.Parent = b_
					end
					c6.Color3 = cS
					c6.CFrame = _cf(cW)
				end
			end
			local cQ = "IDLE"
			local cR = 0
			local cS = nil
			local cT = nil
			local function cU()
				for _, ch in _ip(ca:GetChildren()) do
					ch:Destroy()
				end
				cQ = "IDLE"
			end
			local function cV(cW, cX, cY, cZ)
				local c0 = ca:FindFirstChild("MarkLine")
				if not c0 then
					c0 = _iw("LineHandleAdornment")
					c0.Name = "MarkLine"
					c0.Adornee = workspace.Terrain
					c0.AlwaysOnTop = _T
					c0.ZIndex = 5
					c0.Thickness = 3.5
					c0.Parent = ca
				end
				c0.Color3 = cZ
				c0.Length = cY
				c0.CFrame = _CF.lookAt(cW, cW + cX * cY)
			end
			local function cW(cX, cY, cZ)
				local c0 = _RP.new()
				if cZ then
					c0.FilterDescendantsInstances = { cZ }
				end
				c0.FilterType = Enum.RaycastFilterType.Exclude
				c0.RespectCanCollide = _T
				local c5 = workspace:Raycast(cX, cY * 160.0, c0)
				if c5 then
					return _mx(1.0, (c5.Position - cX).Magnitude)
				end
				return 160.0
			end
			local cX = 0
			local cY = 0
			local cZ = q.RenderStepped:Connect(function()
				local c0 = e.Settings["The Cure_Enabled"] == _T
				local c5 = e.Settings["Abysswalker_Enabled"] == _T
				local c6 = e.Settings["The Hidden_Enabled"] == _T
				if not c0 and not c5 and not c6 then
					if wasTrajActive then
						wasTrajActive = _F
						cA()
						cO()
						cU()
					end
					return
				end
				wasTrajActive = _T
				if aU(E) then
					return
				end
				local c7 = c0 and (be("The Cure", "Bottle Trajectory") ~= _F)
				local c8 = cs(e.Settings["The Cure_Bottle Color_Color"], _cr(0, 255, 170))
				if c7 then
					local c9 = cp()
					if c9 and cC(c9) then
						if not FT then
							_pc(function()
								FT = require(ReplicatedStorage.Modules.Killers.Cure.FlaskTrajectory)
							end)
						end
						if FT then
							local c_ = c9:FindFirstChild("Head") or c9:FindFirstChild("HumanoidRootPart")
							local da = c9:GetAttribute("CamPos")
								or (c_ and c_.Position)
								or (c9.PrimaryPart and c9.PrimaryPart.Position + _vn(0, 1.5, 0))
							local db = c9:GetAttribute("CamLook")
								or (c_ and c_.CFrame.LookVector)
								or (c9.PrimaryPart and c9.PrimaryPart.CFrame.LookVector)
							if da and db then
								local ok, dd = _pc(function()
									return FT.trace(da, db, function(p, d)
										return FT.cast(workspace, p, d, { c9 })
									end)
								end)
								if ok and dd and type(dd.Points) == "table" and #dd.Points >= 2 then
									cB(dd.Points, c8)
								end
							end
						end
					else
						if #cu > 0 then
							cA()
						end
					end
				else
					if #cu > 0 then
						cA()
					end
				end
				cG()
				local c9 = (e.IsPremium == _T) and (be("Abysswalker", "Abyssal Burst Trajectory") ~= _F)
				local c_ = (_tn(e.Settings["Abysswalker_Trajectory Style"]) == 2) and "Thin Line" or "Hitbox"
				local da = cs(e.Settings["Abysswalker_Trajectory Color_Color"], _cr(150, 60, 240))
				if c9 then
					local db = cq()
					if db then
						local dd = db:GetAttribute("CorruptWaveAt")
						local de = db:GetAttribute("CorruptWindupAt")
						if type(dd) == "number" and dd > cX then
							cX = dd
							cL = cL + 1
							local df = cL
							cK = "RELEASED"
							local dg = db:FindFirstChild("HumanoidRootPart")
							local dh = db:GetAttribute("CorruptWaveFrom") or (dg and dg.Position) or _vn()
							local di = db:GetAttribute("CorruptWaveDir")
								or (dg and dg.CFrame.LookVector)
								or _vn(0, 0, -1)
							local dj = cN(dh, db)
							local dl = _vn(di.X, 0, di.Z).Unit
							cJ = { startPos = dj, dir = dl, range = 245.0 }
							cP(cJ, c_, da)
							_tkd(5.0, function()
								if cL == df and cK == "RELEASED" then
									cO()
								end
							end)
						elseif type(de) == "number" and de > cY then
							cY = de
							if cK ~= "RELEASED" then
								cK = "AIMING"
								cL = cL + 1
							end
						end
						if cK == "AIMING" then
							local df = db:FindFirstChild("HumanoidRootPart")
							if df then
								local dg = db:GetAttribute("CamLook") or df.CFrame.LookVector
								local dh = _vn(dg.X, 0, dg.Z)
								if dh.Magnitude > 0.001 then
									dh = dh.Unit
								else
									dh = _vn(0, 0, -1)
								end
								local di = cN(df.Position, db)
								cJ = { startPos = di, dir = dh, range = 245.0 }
								cP(cJ, c_, da)
							end
						end
					end
				else
					if cK ~= "IDLE" then
						cO()
					end
				end
				local db = be("The Hidden", "Mark Trajectory") ~= _F
				local dd = cs(e.Settings["The Hidden_Mark Color_Color"], _cr(255, 60, 60))
				if db then
					local de = cr()
					if de then
						local df = de:GetAttribute("MarkWindupAt")
						local dg = de:FindFirstChild("HumanoidRootPart")
						if dg then
							local dh = de:GetAttribute("IsMarking") == _T
								or (type(df) == "number" and (workspace:GetServerTimeNow() - df) <= 3.0)
							if dh then
								local di = de:GetAttribute("CamLook") or dg.CFrame.LookVector
								local dj = _vn(di.X, 0, di.Z).Unit
								local dl = cN(dg.Position, de)
								local dm = cW(dl, dj, de)
								cS = dl
								cT = dj
								cV(dl, dj, dm, dd)
							else
								if ca:FindFirstChild("MarkLine") and cQ ~= "RELEASED" then
									cU()
								end
							end
						end
					end
				else
					if ca:FindFirstChild("MarkLine") then
						cU()
					end
				end
			end)
			_tin(e.Connections, cZ)
		end
		function e.InitLocomotionEngine()
			local b9 = _F
			local b_ = nil
			local ca = 0
			local cb = _RP.new()
			cb.FilterType = Enum.RaycastFilterType.Exclude
			cb.IgnoreWater = _T
			_pc(function()
				cb.RespectCanCollide = _T
			end)
			local ce = nil
			local cg = 0
			local cj = { "climb_obsessing", "climb_collisoning", "climb_collisioning", "climb_colliding" }
			local function cl(co, cp)
				if co == ce and (cp - cg) < 2.0 then
					return
				end
				ce = co
				cg = cp
				local cq = { co }
				local cr = workspace:FindFirstChild("Katalyst_GhostVisuals")
				if cr then
					cq[#cq + 1] = cr
				end
				for i = 1, #cj do
					local cs = workspace:FindFirstChild(cj[i])
					if cs then
						local cm = cs:FindFirstChild(E.Name)
						if cm then
							cq[#cq + 1] = cm
						end
					end
				end
				cb.FilterDescendantsInstances = cq
			end
			local function co(cp)
				if not cp then
					return
				end
				_pc(cp.SetAttribute, cp, "donttrack", nil)
				_pc(cp.SetAttribute, cp, "AC_MovementGraceUntil", nil)
				_pc(cp.SetAttribute, cp, "AC_AllowedSpeed", nil)
				_pc(cp.SetAttribute, cp, "NetTraversalUntil", nil)
				_pc(cp.SetAttribute, cp, "ForensicsLaunch", nil)
			end
			local function cp()
				b9 = _F
				ca = 0
				if b_ then
					co(b_)
					b_ = nil
				end
			end
			if E and E.Character then
				co(E.Character)
			end
			local function cq(cr, cs)
				if not cr then
					return _T
				end
				if e._IsInteractingPrompt then
					return _T
				end
				if cs and CollectionService then
					local ok, cu = _pc(CollectionService.HasTag, CollectionService, cs, "doing action")
					if ok and cu then
						return _T
					end
				end
				local ci = cr:FindFirstChild("CheckInterractable")
				if ci then
					if
						ci:GetAttribute("isVaulting") == _T
						or ci:GetAttribute("isSliding") == _T
						or ci:GetAttribute("isRepairing") == _T
						or ci:GetAttribute("isHealing") == _T
						or ci:GetAttribute("isUnhooking") == _T
						or ci:GetAttribute("isCarried") == _T
						or ci:GetAttribute("isDisarming") == _T
						or ci:GetAttribute("isExiting") == _T
					then
						return _T
					end
				end
				if
					cr:GetAttribute("isvaulting") == _T
					or cr:GetAttribute("issliding") == _T
					or cr:GetAttribute("IsStunned") == _T
					or cr:GetAttribute("Immobile") == _T
					or cr:GetAttribute("IsHooked") == _T
					or cr:GetAttribute("Knocked") == _T
					or cr:GetAttribute("IsCarried") == _T
					or cr:GetAttribute("downed") == _T
					or cr:GetAttribute("hooked") == _T
					or cr:GetAttribute("Trapped") == _T
					or cr:GetAttribute("Repairing") == _T
					or cr:GetAttribute("Healing") == _T
				then
					return _T
				end
				if
					E:GetAttribute("downed") == _T
					or E:GetAttribute("hooked") == _T
					or E:GetAttribute("Knocked") == _T
				then
					return _T
				end
				return _F
			end
			local cr = aU(E)
			local cs = q.PostSimulation or q.Heartbeat
			local cu = cs:Connect(function(dt)
				if e._Unloaded or e._Teleporting then
					return
				end
				local cw = workspace.CurrentCamera
				local cA = cw and cw.CameraType == Enum.CameraType.Scriptable
				if cA or not aW(E) then
					if b9 then
						cp()
					end
					return
				end
				local cB = aU(E)
				if cB ~= cr then
					cr = cB
					if b9 then
						cp()
					end
				end
				if e.Settings["Speed Boost_Enabled"] ~= _T then
					if b9 then
						cp()
					end
					return
				end
				local cC = _tn(e.Settings["Speed Boost_Speed Multiplier"])
				if cC == nil then
					cC = 1.35
				end
				local cD = _mc(_mf(cC * 100 + 0.5) / 100, 0.1, 10.0)
				local cE = cD - 1.0
				if _ma(cE) < 0.001 then
					if b9 then
						cp()
					end
					return
				end
				local cF = E.Character
				if not cF or not cF.Parent then
					if b9 then
						cp()
					end
					return
				end
				local cG = cF:FindFirstChild("HumanoidRootPart") or cF:FindFirstChild("Torso")
				local cH = cF:FindFirstChildWhichIsA("Humanoid")
				if not cG or not cH or cH.Health <= 0 or cG.Anchored then
					if b9 then
						cp()
					end
					return
				end
				if cq(cF, cG) or cG:FindFirstChild("RushVelocity") ~= nil then
					if b9 then
						cp()
					end
					return
				end
				local cI = cH.MoveDirection
				local cJ = cI.X * cI.X + cI.Z * cI.Z
				if cJ < 0.0025 then
					if b9 then
						cp()
					end
					return
				end
				local cK = cH.WalkSpeed
				if cK <= 0.1 then
					if b9 then
						cp()
					end
					return
				end
				local cL = _mc(cK, 0, 26)
				local cM = 1 / _mq(cJ)
				local cN = cI.X * cM
				local cO = cI.Z * cM
				local cP = cG.AssemblyLinearVelocity
				local cQ = _mq(cP.X * cP.X + cP.Z * cP.Z)
				local cR = _mx(cL + 3.5, 21.5)
				if cQ > cR then
					local cS = cR / cQ
					cP = _vn(cP.X * cS, _mc(cP.Y, -75, 55), cP.Z * cS)
					cG.AssemblyLinearVelocity = cP
					cQ = cR
				end
				local cS = cP.X * cN + cP.Z * cO
				local cT = _mc(cS, 0, cL)
				if cT <= 0.05 then
					return
				end
				local cU = os.clock()
				if b_ and b_ ~= cF then
					co(b_)
				end
				b_ = cF
				b9 = _T
				if cE > 0 and (cU - ca) >= 0.4 then
					ca = cU
					local cV = math.ceil(_mx(24, cL * cD + 6))
					local cW = cU + 1.2
					_pc(cF.SetAttribute, cF, "donttrack", _T)
					_pc(cF.SetAttribute, cF, "AC_AllowedSpeed", cV)
					_pc(cF.SetAttribute, cF, "AC_MovementGraceUntil", cW)
					_pc(cF.SetAttribute, cF, "NetTraversalUntil", cW)
				end
				local cV = _mc(dt or 0.0166667, 0.0005, 0.05)
				local cW = cT * _ma(cE) * cV
				if cW <= 0.00005 then
					return
				end
				cl(cF, cU)
				local cX = (cE >= 0) and 1 or -1
				local cY = cN * cX
				local cZ = cO * cX
				local c0 = cG.Position
				local c5 = 1.25
				local c6 = cW + c5
				local c7 = _vn(cY * c6, 0, cZ * c6)
				local c8 = workspace:Raycast(c0, c7, cb)
				local c9 = workspace:Raycast(_vn(c0.X, c0.Y - 1.25, c0.Z), c7, cb)
				local c_ = nil
				if c8 and c8.Normal.Y < 0.48 then
					c_ = c8
				end
				if c9 and c9.Normal.Y < 0.48 then
					if not c_ or c9.Distance < c_.Distance then
						c_ = c9
					end
				end
				local da = cY * cW
				local db = cZ * cW
				if c_ then
					local dd = _mx(0, c_.Distance - c5)
					da = cY * dd
					db = cZ * dd
					local de = cW - dd
					if cX > 0 and de > 0.0005 then
						local nx = c_.Normal.X
						local nz = c_.Normal.Z
						local df = nx * nx + nz * nz
						if df > 0.001 then
							local dg = 1 / _mq(df)
							nx = nx * dg
							nz = nz * dg
							local dh = cY * nx + cZ * nz
							local di = cY - nx * dh
							local dj = cZ - nz * dh
							local dl = _mq(di * di + dj * dj)
							if dl > 0.15 then
								local dm = de * dl
								local dp = di / dl
								local dq = dj / dl
								local dr = _vn(c0.X + da, c0.Y, c0.Z + db)
								local ds = _vn(dp * (dm + c5), 0, dq * (dm + c5))
								local du = workspace:Raycast(dr, ds, cb)
								local dw = dm
								if du and du.Normal.Y < 0.48 then
									dw = _mx(0, du.Distance - c5)
								end
								da = da + dp * dw
								db = db + dq * dw
							end
						end
					end
				end
				local dd = 0
				local de = _mq(da * da + db * db)
				if de > 0.0002 and cH.FloorMaterial ~= Enum.Material.Air and _ma(cP.Y) < 12 then
					local df = workspace:Raycast(c0, _vn(0, -5.5, 0), cb)
					if df and df.Normal.Y >= 0.45 then
						local dg = c0.Y - df.Position.Y
						if dg >= 1.4 and dg <= 4.8 then
							local dh = _vn(c0.X + da, c0.Y + 0.9, c0.Z + db)
							local di = workspace:Raycast(dh, _vn(0, -(dg + 1.8), 0), cb)
							if di and di.Normal.Y >= 0.45 then
								local dj = (di.Position.Y + dg) - c0.Y
								local dl = de * 1.35
								if dj >= -dl and dj <= dl then
									dd = dj
								end
							end
						end
					end
				end
				if (da * da + dd * dd + db * db) > 1e-8 then
					cG.CFrame = cG.CFrame + _vn(da, dd, db)
				end
			end)
			_tin(e.Connections, cu)
			e.CleanupLocomotion = cp
			function e.ToggleSpeedBoost(cw)
				aq("Speed Boost_Enabled", cw)
				if not cw then
					cp()
				end
			end
		end
		function e.InitInstantHeal()
			local b9 = _F
			local function b_(ca)
				if b9 or aU(E) then
					return
				end
				ca = ca or E.Character or workspace:FindFirstChild(E.Name)
				if not ca or not ca.Parent then
					return
				end
				local cb = ca:FindFirstChildWhichIsA("Humanoid")
				local ce = ca:FindFirstChild("HumanoidRootPart") or ca:FindFirstChild("Torso")
				if not cb or cb.Health <= 0 then
					return
				end
				b9 = _T
				_pc(function()
					if ce then
						local cg = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
						local cj = cg and cg:FindFirstChild("Healing") and cg.Healing:FindFirstChild("HealEvent")
						if cj and cj:IsA("RemoteEvent") then
							cj:FireServer(ce, _T)
						else
							for _, cl in _ip(game:GetService("ReplicatedStorage"):GetDescendants()) do
								if cl.Name == "HealEvent" and cl:IsA("RemoteEvent") then
									cl:FireServer(ce, _T)
									break
								end
							end
						end
					end
					if cb.MaxHealth and cb.MaxHealth > 0 then
						cb.Health = cb.MaxHealth
					else
						cb.Health = 100
					end
					ca:SetAttribute("Knocked", _F)
					ca:SetAttribute("downed", _F)
					ca:SetAttribute("Immobile", _F)
					ca:SetAttribute("Bleeding", _F)
					E:SetAttribute("Knocked", _F)
					E:SetAttribute("downed", _F)
					E:SetAttribute("Bleeding", _F)
					local kv = ca:FindFirstChild("Knocked")
					if kv and kv:IsA("BoolValue") then
						kv.Value = _F
					end
					local dv = ca:FindFirstChild("downed")
					if dv and dv:IsA("BoolValue") then
						dv.Value = _F
					end
					cb.PlatformStand = _F
					cb.Sit = _F
					_pc(function()
						cb:ChangeState(Enum.HumanoidStateType.GettingUp)
					end)
					_pc(function()
						cb:ChangeState(Enum.HumanoidStateType.Running)
					end)
					local cg = cb:FindFirstChildOfClass("Animator")
					if cg then
						for _, cj in _ip(cg:GetPlayingAnimationTracks()) do
							local cl = cj.Name:lower()
							if cl:find("knock") or cl:find("crawl") or cl:find("down") or cl:find("bleed") then
								_pc(function()
									cj:Stop(0)
								end)
							end
						end
					end
					for _, cj in _ip(ca:GetDescendants()) do
						if cj:IsA("BasePart") and not cj.CanCollide then
							local cl = cj.Name:lower()
							if cl ~= "humanoidrootpart" and not cl:find("inter") and not cl:find("sensor") then
								cj.CanCollide = _T
							end
						end
					end
				end)
				_tkd(0.2, function()
					b9 = _F
				end)
			end
			local function ca(cb)
				if e.Settings["Instant Heal_Enabled"] ~= _T or aU(E) or not aW(E) then
					return
				end
				cb = cb or E.Character
				if not cb then
					return
				end
				local ce = cb:FindFirstChildWhichIsA("Humanoid")
				if not ce or ce.Health <= 0 then
					return
				end
				local cg = ce.MaxHealth or 100
				local cj = _F
				if cb:GetAttribute("Knocked") == _T or E:GetAttribute("Knocked") == _T then
					cj = _T
				elseif cb:GetAttribute("downed") == _T or E:GetAttribute("downed") == _T then
					cj = _T
				elseif cb:FindFirstChild("Knocked") and cb.Knocked.Value == _T then
					cj = _T
				end
				if cj or ce.Health < cg or ce.PlatformStand or ce.Sit then
					b_(cb)
				end
			end
			local function cb(ce)
				if not ce then
					return
				end
				local cg = ce:GetAttributeChangedSignal("Knocked"):Connect(function()
					ca(ce)
				end)
				_tin(e.Connections, cg)
				local cj = ce:GetAttributeChangedSignal("downed"):Connect(function()
					ca(ce)
				end)
				_tin(e.Connections, cj)
				local cl = ce:WaitForChild("Humanoid", 3)
				if cl then
					local co = cl.HealthChanged:Connect(function(cp)
						if e.Settings["Instant Heal_Enabled"] == _T and cp < (cl.MaxHealth or 100) then
							ca(ce)
						end
					end)
					_tin(e.Connections, co)
					local cp = cl.StateChanged:Connect(function(_, cq)
						if e.Settings["Instant Heal_Enabled"] == _T then
							if cq == Enum.HumanoidStateType.PlatformStanding or cq == Enum.HumanoidStateType.Seated then
								ca(ce)
							end
						end
					end)
					_tin(e.Connections, cp)
				end
				ca(ce)
			end
			if E.Character then
				cb(E.Character)
			end
			local ce = E.CharacterAdded:Connect(function(cg)
				_tkw(0.2)
				cb(cg)
			end)
			_tin(e.Connections, ce)
			local cg = E:GetAttributeChangedSignal("Knocked"):Connect(function()
				ca(E.Character)
			end)
			_tin(e.Connections, cg)
			local cj = 0
			local cl = q.Heartbeat:Connect(function()
				if e.Settings["Instant Heal_Enabled"] ~= _T then
					return
				end
				local co = tick()
				if co - cj < 0.05 then
					return
				end
				cj = co
				ca(E.Character)
			end)
			_tin(e.Connections, cl)
			local function co()
				_pc(function()
					local cp = E.Character or workspace:FindFirstChild(E.Name)
					local cq = cp and (cp:FindFirstChild("HumanoidRootPart") or cp:FindFirstChild("Torso"))
					if not cq then
						ae("Heal", "HumanoidRootPart not found!", "warning")
						return
					end
					local cr = game:GetService("ReplicatedStorage")
					local cs = cr:FindFirstChild("Remotes")
					local cu = cs and cs:FindFirstChild("Healing") and cs.Healing:FindFirstChild("HealEvent")
					if cu and cu:IsA("RemoteEvent") then
						cu:FireServer(cq, _T)
					else
						for _, cw in _ip(cr:GetDescendants()) do
							if cw.Name == "HealEvent" and cw:IsA("RemoteEvent") then
								cw:FireServer(cq, _T)
								break
							end
						end
					end
					b_(cp)
					ae("Heal", "Heal event sent!", "success")
				end)
			end
			e.DoSelfHeal = co
			function e.TriggerInstantHeal()
				co()
			end
			function e.ToggleInstantHeal(cp)
				aq("Instant Heal_Enabled", cp)
				if cp then
					co()
				end
			end
		end
		function e.InitTwistOfFateInstantCharge()
			local b9 = nil
			local b_ = nil
			local ca = nil
			local cb = 0
			local ce = _F
			local function cg()
				if b9 and b9.STEPS then
					return b9
				end
				local ok, cj = _pc(function()
					local cl = ReplicatedStorage:FindFirstChild("Modules")
					local co = cl and cl:FindFirstChild("Items")
					local cp = co and co:FindFirstChild("TwistOfFate")
					local cq = cp and cp:FindFirstChild("TwistoffateTuning")
					return cq and require(cq) or nil
				end)
				if ok and cj and cj.STEPS then
					b9 = cj
				end
				return b9
			end
			local function cj(cl)
				_pc(function()
					if not getgc or not debug or not debug.getupvalues or not debug.setupvalue then
						return
					end
					for _, co in _ip(getgc()) do
						if type(co) == "function" and (not islclosure or islclosure(co)) then
							local cp = debug.getinfo(co)
							if cp and cp.source and cp.source:find("TwistoffateClient") then
								local u = debug.getupvalues(co)
								for k, v in _pr(u) do
									if (cl == 0 and v == 0.75) or (cl == 0.75 and v == 0) then
										debug.setupvalue(co, k, cl)
									end
								end
							end
						end
					end
				end)
			end
			local function cl(co)
				local cp = co and cg() or b9
				if not cp or not cp.STEPS then
					return
				end
				if co then
					if not b_ then
						b_ = {}
						for i, cq in _ip(cp.STEPS) do
							b_[i] =
								{ at = cq.at, casual = cq.casual, ranked = cq.ranked, jam = cq.jam, empty = cq.empty }
						end
					end
					if not ca then
						ca = cp.stepFor
					end
					for _, cq in _ip(cp.STEPS) do
						cq.at = 0
						cq.casual = 0
						if cq.ranked ~= nil then
							cq.ranked = 0
						end
						cq.jam = 0
						cq.empty = 0
					end
					cp.stepFor = function()
						return 3
					end
					cj(0)
				else
					if b_ then
						for i, cq in _ip(cp.STEPS) do
							local o = b_[i]
							if o then
								cq.at = o.at
								cq.casual = o.casual
								if cq.ranked ~= nil then
									cq.ranked = o.ranked
								end
								cq.jam = o.jam
								cq.empty = o.empty
							end
						end
					else
						if cp.STEPS[1] then
							cp.STEPS[1].at = 0.75
							cp.STEPS[1].casual = 0.75
							cp.STEPS[1].jam = 0.4
							cp.STEPS[1].empty = 0.8
						end
						if cp.STEPS[2] then
							cp.STEPS[2].at = 1.8
							cp.STEPS[2].casual = 1.8
							cp.STEPS[2].jam = 0.2
							cp.STEPS[2].empty = 0.65
						end
						if cp.STEPS[3] then
							cp.STEPS[3].at = 3.0
							cp.STEPS[3].casual = 3.0
							cp.STEPS[3].jam = 0.0
							cp.STEPS[3].empty = 0.5
						end
					end
					if ca then
						cp.stepFor = ca
					else
						cp.stepFor = function(a1)
							local v1 = 1
							for i, j in _ip(cp.STEPS) do
								if j.at <= a1 then
									v1 = i
								end
							end
							return v1
						end
					end
					cj(0.75)
				end
			end
			local function co()
				if ce or e._TofHookInstalled then
					return
				end
				local cp = e._SafeHookNamecall(function(cq, cr, ...)
					local cs = getnamecallmethod()
					if (cs == "FireServer" or cs == "fireServer") and _tf(cr) == "Instance" and cr.Name == "Fire" then
						local cu = e.Settings["Twist of Fate Instant Charge_Enabled"] == _T
						local cw = e.Settings["Twist of Fate Instant Charge_Enforce Stage 3"] ~= _F
						if cu and cw then
							local cA = cr.Parent
							if cA and cA.Name == "Twist of Fate" then
								local cB = { ... }
								if #cB >= 3 then
									cB[3] = 3
									return cq(cr, (table.unpack or unpack)(cB))
								end
							end
						end
					end
					return cq(cr, ...)
				end)
				if cp then
					ce = _T
					e._TofHookInstalled = _T
				end
			end
			local cp = q.Heartbeat:Connect(function()
				if e.Settings["Twist of Fate Instant Charge_Enabled"] ~= _T then
					return
				end
				if not ce and e.Settings["Twist of Fate Instant Charge_Enforce Stage 3"] ~= _F then
					co()
				end
				if e.Settings["Twist of Fate Instant Charge_Auto Aim-Hold Sync"] == _F then
					return
				end
				local cq = os.clock()
				if cq - cb < 1.5 then
					return
				end
				cb = cq
				_pc(function()
					local cr = E.Character
					if not cr then
						return
					end
					local cs = cr:FindFirstChild("Twist of Fate")
					if cs and cs:GetAttribute("tofState") == "ready" then
						local cu = ReplicatedStorage:FindFirstChild("Remotes")
						local cw = cu and cu:FindFirstChild("Items")
						local cA = cw and cw:FindFirstChild("Twist of Fate")
						local cB = cA and cA:FindFirstChild("AimHold")
						if cB and cB:IsA("RemoteEvent") then
							cB:FireServer(cs, _T)
						end
					end
				end)
			end)
			_tin(e.Connections, cp)
			function e.ToggleTwistOfFateInstantCharge(cq)
				aq("Twist of Fate Instant Charge_Enabled", cq)
				if cq then
					co()
				end
				cl(cq)
			end
		end
		function e.InitKillerArmVisuals()
			local b9 = {}
			local b_ = {}
			local ca = {}
			local cb = {}
			local ce = workspace.CurrentCamera
			local function cg(cj)
				local n = _slw(cj.Name)
				local p = _slw(cj.Parent and cj.Parent.Name or "")
				if n == "humanoidrootpart" or n == "camera" then
					return _F
				end
				if _sfi(n, "handle") or _sfi(p, "handle") then
					return _F
				end
				if _sfi(n, "spear") or _sfi(p, "spear") then
					return _F
				end
				if _sfi(n, "knife") or _sfi(p, "knife") then
					return _F
				end
				if _sfi(n, "blade") or _sfi(p, "blade") then
					return _F
				end
				if _sfi(n, "weapon") or _sfi(p, "weapon") then
					return _F
				end
				if _sfi(n, "gun") or _sfi(p, "gun") then
					return _F
				end
				if _sfi(n, "bat") or _sfi(p, "bat") then
					return _F
				end
				if _sfi(n, "arm") or _sfi(p, "arm") then
					return _T
				end
				if _sfi(n, "hand") or _sfi(p, "hand") then
					return _T
				end
				if _sfi(n, "glove") or _sfi(p, "glove") then
					return _T
				end
				if _sfi(n, "sleeve") or _sfi(p, "sleeve") then
					return _T
				end
				if _sfi(n, "wrist") or _sfi(p, "wrist") then
					return _T
				end
				if _sfi(n, "finger") or _sfi(p, "finger") then
					return _T
				end
				return _F
			end
			local function cj(cl)
				if not cl then
					return
				end
				local co = b_[cl]
				if co then
					_pc(function()
						if cl.Parent then
							cl.Color = co.Color
							cl.Material = co.Material
							cl.Transparency = co.Transparency
							cl.Reflectance = co.Reflectance
							if cl:IsA("MeshPart") and co.TextureID then
								cl.TextureID = co.TextureID
							end
							local cp = cl:FindFirstChildOfClass("SpecialMesh")
							if cp and co.MeshTextureId then
								cp.TextureId = co.MeshTextureId
							end
						end
					end)
					b_[cl] = nil
				end
				local sa = ca[cl]
				if sa and cl and cl.Parent then
					_pc(function()
						sa.Parent = cl
					end)
					ca[cl] = nil
				end
				local cp = cb[cl]
				if cp and cl and cl.Parent then
					_pc(function()
						for _, t in _ip(cp) do
							if t.Parent == cl then
								t.Transparency = 0
							end
						end
					end)
					cb[cl] = nil
				end
			end
			local function cl()
				for co, _ in _pr(b_) do
					cj(co)
				end
				for co, sa in _pr(ca) do
					if sa and co and co.Parent then
						_pc(function()
							sa.Parent = co
						end)
					end
				end
				for co, cp in _pr(cb) do
					if cp and co and co.Parent then
						_pc(function()
							for _, t in _ip(cp) do
								if t.Parent == co then
									t.Transparency = 0
								end
							end
						end)
					end
				end
				table.clear(b_)
				table.clear(ca)
				table.clear(cb)
			end
			local function co()
				for cp, cq in _pr(b9) do
					if cp and cp.Parent then
						_pc(function()
							cp.Size = cq
						end)
					end
				end
				table.clear(b9)
			end
			local cp = nil
			local cq = nil
			local cr = nil
			local cs = 0
			local cu = {}
			local cw = {}
			local cA = {}
			local cB = {}
			local function cC()
				local cD = e.Settings["Killer Arm Visuals_Arm Stretch"] == _T
				local cE = e.Settings["Killer Arm Visuals_Material Chams"] == _T
				if not cD and next(b9) ~= nil then
					co()
				end
				if not cE and (next(b_) ~= nil or next(ca) ~= nil or next(cb) ~= nil) then
					cl()
				end
				if not cD and not cE then
					return
				end
				ce = workspace.CurrentCamera
				if not ce then
					return
				end
				local vm = ce:FindFirstChild("VM") or ce:FindFirstChild("ViewModel") or ce:FindFirstChild("Viewmodel")
				if not vm then
					cp = nil
					return
				end
				local cF = e.Settings["Killer Arm Visuals_Affect Weapon"] == _T
				local cG = cF and E.Character or nil
				local cH = os.clock()
				if vm ~= cp or cG ~= cq or cF ~= cr or (cH - cs) >= 1.0 then
					cp = vm
					cq = cG
					cr = cF
					cs = cH
					table.clear(cu)
					table.clear(cw)
					for _, cI in _ip(vm:GetDescendants()) do
						if cI:IsA("BasePart") then
							local n = _slw(cI.Name)
							if n ~= "humanoidrootpart" and n ~= "camera" and not _sfi(n, "root") then
								if cg(cI) then
									_tin(cu, cI)
								else
									_tin(cw, cI)
								end
							end
						end
					end
					table.clear(cA)
					if cF and cG then
						for _, cI in _ip(cG:GetChildren()) do
							if cI:IsA("Tool") or cI.Name == "Spear" or cI.Name == "Knife" or cI.Name == "Weapon" then
								for _, cJ in _ip(cI:GetDescendants()) do
									if cJ:IsA("BasePart") and not _sfi(_slw(cJ.Name), "root") then
										_tin(cA, cJ)
									end
								end
							end
						end
					end
				end
				if not cF then
					for _, cI in _ip(cw) do
						if cI.Parent and (b_[cI] or ca[cI] or cb[cI]) then
							cj(cI)
						end
					end
				end
				if cD then
					local cI = _mc(_tn(e.Settings["Killer Arm Visuals_Arm Length"]) or 1.0, 0.5, 3.0)
					local cJ = _mc(_tn(e.Settings["Killer Arm Visuals_Arm Thickness"]) or 1.0, 0.2, 2.0)
					for _, cK in _ip(cu) do
						if cK.Parent then
							if not b9[cK] then
								b9[cK] = cK.Size
							end
							local cL = b9[cK]
							local cM = _vn(cL.X * cJ, cL.Y * cI, cL.Z * cJ)
							if (cK.Size - cM).Magnitude > 0.001 then
								cK.Size = cM
							end
						end
					end
				end
				if cE then
					local cI = cB
					table.clear(cI)
					for _, p in _ip(cu) do
						if p.Parent then
							_tin(cI, p)
						end
					end
					if cF then
						for _, p in _ip(cw) do
							if p.Parent then
								_tin(cI, p)
							end
						end
						for _, p in _ip(cA) do
							if p.Parent then
								_tin(cI, p)
							end
						end
					end
					local cJ = _tn(e.Settings["Killer Arm Visuals_Chams Material"]) or 1
					local cK = { "ForceField", "Glass", "Neon" }
					local cL = Enum.Material[cK[cJ] or "ForceField"] or Enum.Material.ForceField
					local cM = _mc((_tn(e.Settings["Killer Arm Visuals_Chams Transparency"]) or 75) / 100, 0, 1)
					local cN = e.Settings["Killer Arm Visuals_Chams Color_Color"] or _cr(255, 255, 255)
					for _, cO in _ip(cI) do
						if not b_[cO] then
							local cP = cO:FindFirstChildOfClass("SpecialMesh")
							b_[cO] = {
								Color = cO.Color,
								Material = cO.Material,
								Transparency = cO.Transparency,
								Reflectance = cO.Reflectance,
								TextureID = cO:IsA("MeshPart") and cO.TextureID or nil,
								MeshTextureId = cP and cP.TextureId or nil,
								WasInvisible = (cO.Transparency >= 0.98),
							}
						end
						local cP = b_[cO]
						if not cP.WasInvisible then
							local cQ = _slw(cO.Name)
							local cR = cO:IsA("MeshPart") or (cO:FindFirstChildOfClass("SpecialMesh") ~= nil)
							if not cR and (cQ == "left arm" or cQ == "right arm") then
								cO.Transparency = 1
							else
								local sa = cO:FindFirstChildOfClass("SurfaceAppearance")
								if sa and not ca[cO] then
									ca[cO] = sa
									sa.Parent = nil
								end
								local cS = {}
								for _, ch in _ip(cO:GetChildren()) do
									if ch:IsA("Decal") or ch:IsA("Texture") then
										_tin(cS, ch)
										ch.Transparency = 1
									end
								end
								if #cS > 0 and not cb[cO] then
									cb[cO] = cS
								end
								if cO:IsA("MeshPart") and cO.TextureID ~= "" then
									cO.TextureID = ""
								end
								local cT = cO:FindFirstChildOfClass("SpecialMesh")
								if cT and cT.TextureId ~= "" then
									cT.TextureId = ""
								end
								cO.Material = cL
								cO.Color = cN
								cO.Transparency = cM
								cO.Reflectance = 0
							end
						end
					end
				end
			end
			local cD = q.RenderStepped:Connect(function()
				local cE = e.Settings["Killer Arm Visuals_Enabled"] == _T
				if not cE then
					if next(b9) ~= nil then
						co()
					end
					if next(b_) ~= nil or next(ca) ~= nil or next(cb) ~= nil then
						cl()
					end
					return
				end
				cC()
			end)
			_tin(e.Connections, cD)
			function e.ToggleKillerArmVisuals(cE)
				aq("Killer Arm Visuals_Enabled", cE)
				if not cE then
					co()
					cl()
				end
			end
		end
		function e.InitKillerAbilityEngine()
			local b9 = { name = "Unknown Killer", morphKey = "Killer", character = nil, player = nil, abilities = {} }
			e.ActiveKillerData = b9
			local KILLER_DEFS = e.KillerDefs or KILLER_DEFS
			local b_ = {}
			local function ca(cb, ce)
				local cg = os.clock()
				local cj = b_[cb] or 0
				if cg - cj >= (ce or 0.6) then
					b_[cb] = cg
					return _T
				end
				return _F
			end
			local function cb(ce, cg, cj)
				if e.Settings["Killer Ability Notifications_Enabled"] == _F then
					return
				end
				local cl = _tn(e.Settings["Killer Ability Notifications_Duration"]) or 3.2
				local co = ce or "Killer"
				local cp = (cg and cg ~= "") and cg or "Ability Activated"
				if cj and cj ~= "" then
					cp = cp .. " (" .. cj .. ")"
				end
				ae(co, cp, "info", cl)
			end
			e.PushKillerNotification = cb
			local ce = {}
			local function cg(cj, p, cl)
				if not cj then
					return
				end
				if ce[cj] and b9.character == cj and b9.morphKey == cl then
					return
				end
				ce[cj] = _T
				ce[cj] = _T
				local co = KILLER_DEFS[cl]
				if not co and cl then
					for k, v in _pr(KILLER_DEFS) do
						if _slw(k) == _slw(_ts(cl)) then
							co = v
							cl = k
							break
						end
					end
				end
				co = co or KILLER_DEFS.Killer
				b9.name = co.name
				b9.morphKey = cl
				b9.character = cj
				b9.player = p
				b9.abilities = {}
				for cp, cq in _pr(co.abilities) do
					b9.abilities[cp] = {
						name = cq.name,
						baseCooldown = cq.baseCooldown or 0,
						duration = cq.duration or 0,
						fatigue = cq.fatigue or 0,
						maxCharges = cq.maxCharges or 1,
						currentCharges = cq.currentCharges or 1,
						state = "READY",
						cdEnd = 0,
						activeEnd = 0,
						fatigueEnd = 0,
						nextChargeTime = 0,
						secondChargeTime = 0,
					}
				end
				local cp = co.name .. (p and (" (" .. p.DisplayName .. ")") or "")
				local cq = cj:GetAttributeChangedSignal("Frenzy"):Connect(function()
					local cr = cj:GetAttribute("Frenzy") == _T
					local ab = b9.abilities["Frenzy"]
					if cr then
						if ca("FrenzyActive", 0.6) then
							if ab then
								ab.state = "ACTIVE"
								ab.activeEnd = os.clock() + (ab.duration or 13.0)
							end
							cb(cp, "Feral Frenzy Activated", "Sprint & fast vault active (13.0s)")
						end
					else
						if ab and ab.state == "ACTIVE" then
							if ca("FrenzyFatigue", 0.6) then
								ab.state = "FATIGUE"
								ab.fatigueEnd = os.clock() + (ab.fatigue or 2.5)
								cb(cp, "Frenzy Fatigue", "Fatigue recovery initiated (2.5s)")
								_tkd(ab.fatigue or 2.5, function()
									if ab.state == "FATIGUE" then
										ab.state = "COOLDOWN"
										ab.cdEnd = os.clock() + (ab.baseCooldown or 15.0)
									end
								end)
							end
						end
					end
				end)
				_tin(e.Connections, cq)
				if cl == "Veil" then
					local cr = cj:GetAttributeChangedSignal("Spears"):Connect(function()
						local cs = cj:GetAttribute("Spears")
						local ab = b9.abilities["PierceWall"]
						if cs ~= nil and ab then
							ab.currentCharges = cs
							local cu = os.clock()
							local cw = cj:GetAttribute("VeilSpearRecoverUntil") or 0
							local cA = workspace:GetServerTimeNow()
							local cB = _mx(0, cw - cA)
							if cs == 2 then
								ab.state = "READY"
								ab.cdEnd = 0
								ab.nextChargeTime = 0
								ab.secondChargeTime = 0
								cb(cp, "Spears Replenished", "Full ammo available (2/2)")
							elseif cs == 1 then
								ab.state = "COOLDOWN"
								local cd = (cB > 0) and cB or 15.0
								ab.nextChargeTime = cu + cd
								ab.cdEnd = ab.nextChargeTime
								cb(cp, "Spear Discharged", _sf("1/2 remaining (%.1fs cooldown)", cd))
							elseif cs == 0 then
								ab.state = "COOLDOWN"
								local cd = (cB > 0) and cB or 15.0
								ab.nextChargeTime = cu + cd
								ab.secondChargeTime = ab.nextChargeTime + 15.0
								ab.cdEnd = ab.nextChargeTime
								cb(cp, "Spears Depleted", _sf("0/2 ammo (%.1fs cooldown)", cd))
							end
						end
					end)
					_tin(e.Connections, cr)
				end
				if cl == "Slasher" then
					local cr = cj:GetAttributeChangedSignal("LakeMist"):Connect(function()
						local cs = cj:GetAttribute("LakeMist") == _T
						local ab = b9.abilities["LakeMist"]
						if cs then
							if ca("LakeMistActive", 0.5) then
								if ab then
									ab.state = "ACTIVE"
									ab.activeEnd = os.clock() + 13.0
								end
								cb(cp, "Lake of Mist Activated", "Invisibility active (up to 13s)")
							end
						else
							if ab and ab.state == "ACTIVE" and ca("LakeMistEnd", 0.5) then
								ab.state = "COOLDOWN"
								ab.cdEnd = os.clock() + (ab.baseCooldown or 30.0)
								cb(cp, "Lake of Mist Ended", _sf("%.0fs Cooldown initiated", ab.baseCooldown or 30))
							end
						end
					end)
					_tin(e.Connections, cr)
					local cs = cj:GetAttributeChangedSignal("Pursuit"):Connect(function()
						if cj:GetAttribute("Pursuit") == _T and ca("PursuitActive", 0.8) then
							local ab = b9.abilities["Pursuit"]
							if ab then
								ab.state = "ACTIVE"
								ab.activeEnd = os.clock() + 22.0
								_tkd(22.0, function()
									if ab.state == "ACTIVE" then
										ab.state = "COOLDOWN"
										ab.cdEnd = os.clock() + (ab.baseCooldown or 60.0)
									end
								end)
							end
							cb(cp, "Pursuit Activated", "Speed surge active (22.0s)")
						end
					end)
					_tin(e.Connections, cs)
				end
				if cl == "Cure" then
					local cr = 0
					local cs = cj:GetAttributeChangedSignal("FlaskLandAt"):Connect(function()
						local cu = cj:GetAttribute("FlaskLandAt")
						if type(cu) == "number" and cu > 0 and cu ~= cr then
							cr = cu
							local ab = b9.abilities["Elucidation"]
							if ab and ca("CureFlask", 0.8) then
								ab.state = "COOLDOWN"
								ab.cdEnd = os.clock() + 15.0
								cb(cp, "Elucidation", "Pestilence flask thrown (15s cd)")
							end
						end
					end)
					_tin(e.Connections, cs)
					local cu = cj:GetAttributeChangedSignal("corpsecharge"):Connect(function()
						local cw = cj:GetAttribute("corpsecharge") or 0
						local ab = b9.abilities["Syringe"]
						if ab then
							local cA = ab.currentCharges or 0
							ab.currentCharges = cw
							if cw > cA then
								cb(cp, "Syringe Refilled", _sf("Syringe gained charge (%d available)", cw))
							elseif cw < cA then
								cb(cp, "Syringe Used", _sf("Syringe charge used (%d remaining)", cw))
							end
						end
					end)
					_tin(e.Connections, cu)
				end
				if cl == "Butcher" then
					local cr = cj:GetAttributeChangedSignal("PlacingTrap"):Connect(function()
						local cs = cj:GetAttribute("PlacingTrap") == _T
						if cs and ca("ButcherTrap", 1.0) then
							local ab = b9.abilities["PlaceTrap"]
							if ab then
								ab.currentCharges = _mx(0, (ab.currentCharges or 2) - 1)
								ab.state = "COOLDOWN"
								ab.nextChargeTime = os.clock() + 45.0
								ab.cdEnd = ab.nextChargeTime
							end
							cb(cp, "Bear Trap Set", "Trap installed (45s recharge)")
						end
					end)
					_tin(e.Connections, cr)
				end
				if cl == "Masked" then
					local cr = cj:GetAttributeChangedSignal("Mask"):Connect(function()
						local cs = cj:GetAttribute("Mask")
						local ab = b9.abilities["MaskUp"]
						if type(cs) == "string" and cs ~= "" and cs ~= "Richard" and ca("MaskEquip", 1.0) then
							if ab then
								ab.state = "ACTIVE"
								ab.activeEnd = os.clock() + 64.0
							end
							cb(cp, "Mask Equipped", "Equipped: " .. cs .. " (64s duration)")
						elseif cs == "Richard" and ca("MaskRemove", 1.0) then
							if ab then
								ab.state = "COOLDOWN"
								ab.cdEnd = os.clock() + 30.0
							end
							cb(cp, "Mask Expired", "Returned to Richard (30s cd)")
						end
					end)
					_tin(e.Connections, cr)
				end
				if cl == "Stalker" then
					local cr = cj:GetAttributeChangedSignal("Stage"):Connect(function()
						local st = cj:GetAttribute("Stage")
						if st == 2 and ca("StalkerStage2", 1.0) then
							local ab = b9.abilities["StalkerMode"]
							if ab then
								ab.state = "COOLDOWN"
								ab.cdEnd = os.clock() + 70.0
							end
							cb(cp, "Evil's Grasp Landed", "Entered Phase 2 surge (70s cd)")
						end
					end)
					_tin(e.Connections, cr)
				end
			end
			local function cj()
				for _, p in _ip(G:GetPlayers()) do
					local cl = p.Character or (workspace and workspace:FindFirstChild(p.Name))
					if cl and aU(p) then
						local co = a5(cl)
						cg(cl, p, co)
						return
					end
				end
				for _, cl in _ip(workspace:GetChildren()) do
					if
						cl:IsA("Model")
						and (
							cl:FindFirstChild("MorphedKiller")
							or cl:FindFirstChild("KillerScript")
							or cl:FindFirstChild("KillerRoot")
						)
					then
						local p = G:GetPlayerFromCharacter(cl)
						local co = a5(cl)
						cg(cl, p, co)
						return
					end
				end
			end
			local cl = 0
			local co = q.Heartbeat:Connect(function()
				local cp = os.clock()
				if cp - cl >= 2.0 then
					cl = cp
					cj()
				end
				if b9.abilities then
					for _, ab in _pr(b9.abilities) do
						if ab.state == "ACTIVE" and ab.activeEnd and cp >= ab.activeEnd then
							if ab.baseCooldown and ab.baseCooldown > 0 then
								ab.state = "COOLDOWN"
								ab.cdEnd = cp + ab.baseCooldown
							else
								ab.state = "READY"
							end
						elseif ab.state == "COOLDOWN" and ab.cdEnd and cp >= ab.cdEnd then
							ab.state = "READY"
						end
					end
				end
			end)
			_tin(e.Connections, co)
			cj()
		end
		function e.InitStatusBanner()
			local b9 = _iw("Frame")
			b9.Name = "Katalyst_StatusBanner"
			b9.Size = _un(0, 0, 0, 28)
			b9.AutomaticSize = Enum.AutomaticSize.X
			b9.Position = _un(0.5, 0, 0, 10)
			b9.AnchorPoint = _v2(0.5, 0)
			b9.BackgroundColor3 = Q.WindowBg
			b9.BackgroundTransparency = 0.10
			b9.BorderSizePixel = 0
			b9.ZIndex = 15
			b9.Parent = ad
			Y(b9, "BackgroundColor3", "WindowBg")
			local b_ = _iw("UICorner", b9)
			b_.CornerRadius = UDim.new(0, 4)
			local ca = _iw("UIStroke", b9)
			ca.Color = Q.Border
			ca.Thickness = 1
			ca.Transparency = 0.2
			Y(ca, "Color", "Border")
			local cb = _iw("UIPadding", b9)
			cb.PaddingLeft = UDim.new(0, 10)
			cb.PaddingRight = UDim.new(0, 10)
			cb.PaddingTop = UDim.new(0, 4)
			cb.PaddingBottom = UDim.new(0, 4)
			local ce = _iw("UIListLayout", b9)
			ce.FillDirection = Enum.FillDirection.Horizontal
			ce.HorizontalAlignment = Enum.HorizontalAlignment.Center
			ce.VerticalAlignment = Enum.VerticalAlignment.Center
			ce.SortOrder = Enum.SortOrder.LayoutOrder
			ce.Padding = UDim.new(0, 8)
			local function cg(cj)
				local cl = _iw("Frame", b9)
				cl.Name = "Sep_" .. _ts(cj)
				cl.Size = _un(0, 1, 0, 14)
				cl.BackgroundColor3 = Q.Divider
				cl.BorderSizePixel = 0
				cl.LayoutOrder = cj
				Y(cl, "BackgroundColor3", "Divider")
				return cl
			end
			local cj = _iw("TextLabel", b9)
			cj.Name = "Brand"
			cj.Size = _un(0, 0, 1, 0)
			cj.AutomaticSize = Enum.AutomaticSize.X
			cj.BackgroundTransparency = 1
			cj.Font = Enum.Font.GothamBold
			cj.Text = "KATALYST"
			cj.TextColor3 = Q.Accent
			cj.TextSize = 10.5
			cj.LayoutOrder = 1
			Y(cj, "TextColor3", "Accent")
			local cl = cg(2)
			local co = _iw("TextLabel", b9)
			co.Name = "MapLabel"
			co.Size = _un(0, 0, 1, 0)
			co.AutomaticSize = Enum.AutomaticSize.X
			co.BackgroundTransparency = 1
			co.Font = Enum.Font.GothamMedium
			co.RichText = _T
			co.Text = '<font color="#808088">MAP</font> <font color="#FFFFFF">LOBBY</font>'
			co.TextSize = 10.5
			co.LayoutOrder = 3
			local cp = cg(4)
			local cq = _iw("TextLabel", b9)
			cq.Name = "KillerLabel"
			cq.Size = _un(0, 0, 1, 0)
			cq.AutomaticSize = Enum.AutomaticSize.X
			cq.BackgroundTransparency = 1
			cq.Font = Enum.Font.GothamMedium
			cq.RichText = _T
			cq.Text = '<font color="#808088">KILLER</font> <font color="#FFFFFF">NONE</font>'
			cq.TextSize = 10.5
			cq.LayoutOrder = 5
			local cr = cg(6)
			local cs = _iw("Frame", b9)
			cs.Name = "Abilities"
			cs.Size = _un(0, 0, 1, 0)
			cs.AutomaticSize = Enum.AutomaticSize.X
			cs.BackgroundTransparency = 1
			cs.LayoutOrder = 7
			local cu = _iw("UIListLayout", cs)
			cu.FillDirection = Enum.FillDirection.Horizontal
			cu.VerticalAlignment = Enum.VerticalAlignment.Center
			cu.SortOrder = Enum.SortOrder.LayoutOrder
			cu.Padding = UDim.new(0, 5)
			local cw = cg(8)
			local cA = _iw("TextLabel", b9)
			cA.Name = "StatsLabel"
			cA.Size = _un(0, 0, 1, 0)
			cA.AutomaticSize = Enum.AutomaticSize.X
			cA.BackgroundTransparency = 1
			cA.Font = Enum.Font.GothamMedium
			cA.RichText = _T
			cA.Text =
				'<font color="#808088">FPS</font> <font color="#FFFFFF">60</font>  <font color="#808088">PING</font> <font color="#FFFFFF">50ms</font>'
			cA.TextSize = 10.5
			cA.LayoutOrder = 9
			e.RegisterSavedPosition("UI_Pos_StatusBanner", b9, _un(0.5, 0, 0, 10))
			e.MakeDraggableHud(b9, nil, { PosKey = "UI_Pos_StatusBanner" })
			local cB = nil
			local cC = 0
			local cD = "Lobby / Voting"
			local cE = nil
			local cF = 0
			local function cG()
				if cB and cB.Parent then
					return cB.Text
				end
				local cH = os.clock()
				if cH - cC < 1.0 then
					return nil
				end
				cC = cH
				local pg = E and E:FindFirstChild("PlayerGui")
				local cI = pg and pg:FindFirstChild("Darkness")
				local cJ = cI and cI:FindFirstChild("Frame")
				local cK = cJ and cJ:FindFirstChild("MapInfo")
				local cL = cK and cK:FindFirstChild("MapTitle")
				if cL then
					cB = cL
					return cL.Text
				end
				return nil
			end
			local function cH(cI)
				local cJ = cG()
				if cJ and cJ ~= "" and cJ:upper() ~= "NOSTROMO" then
					cD = cJ
					cF = cI
					return cJ
				end
				local cK = workspace:FindFirstChild("Map")
				if cK ~= cE or (cI - cF) >= 2.0 then
					cE = cK
					cF = cI
					if cK then
						if cK:FindFirstChild("HooksMeat", _T) then
							cD = "Bloodbath Club"
						elseif cK:FindFirstChild("Rooftop", _T) then
							cD = "Mercy Hospital"
						else
							local cL = cK:FindFirstChildOfClass("Model") or cK:FindFirstChildOfClass("Folder")
							cD = cL and cL.Name or "Lobby / Voting"
						end
					else
						cD = "Lobby / Voting"
					end
				end
				return cD
			end
			local cI = 0
			local cJ = 60
			local cK = 0
			local cL = os.clock()
			local cM = {}
			local cN = {}
			local cO = nil
			local cP = nil
			local cQ = nil
			local cR = "None"
			local cS = 0
			local cT = nil
			local cU = nil
			local cV = game:GetService("Stats")
			local cW = nil
			local cX = 0
			local function cY(id, cZ)
				local c0 = cM[id]
				if not c0 or not c0.frame or not c0.frame.Parent then
					local c5 = _iw("Frame", cs)
					c5.Name = "Pill_" .. id
					c5.Size = _un(0, 0, 0, 18)
					c5.AutomaticSize = Enum.AutomaticSize.X
					c5.BackgroundColor3 = _cr(18, 18, 22)
					c5.BorderSizePixel = 0
					local c6 = _iw("UICorner", c5)
					c6.CornerRadius = UDim.new(0, 3)
					local c7 = _iw("UIStroke", c5)
					c7.Color = _cr(42, 42, 50)
					c7.Thickness = 0.8
					local c8 = _iw("UIPadding", c5)
					c8.PaddingLeft = UDim.new(0, 6)
					c8.PaddingRight = UDim.new(0, 6)
					c8.PaddingTop = UDim.new(0, 2)
					c8.PaddingBottom = UDim.new(0, 2)
					local c9 = _iw("TextLabel", c5)
					c9.Name = "Text"
					c9.Size = _un(0, 0, 1, 0)
					c9.AutomaticSize = Enum.AutomaticSize.X
					c9.BackgroundTransparency = 1
					c9.Font = Enum.Font.GothamBold
					c9.TextSize = 9.5
					c9.TextColor3 = _cr(240, 240, 245)
					c0 = { frame = c5, label = c9, stroke = c7, lastText = nil, lastVisualState = nil }
					cM[id] = c0
				end
				if c0.lastText ~= cZ then
					c0.lastText = cZ
					c0.label.Text = cZ
				end
				if not c0.frame.Visible then
					c0.frame.Visible = _T
				end
				return c0
			end
			local function cZ(c0)
				if not c0 or c0 == "None" or c0 == "Killer" then
					return nil
				end
				local c5 = e.KillerDefs or KILLER_DEFS
				local c6 = c5 and c5[c0]
				if not c6 and c5 then
					local c7 = _slw(_ts(c0))
					for k, v in _pr(c5) do
						if _slw(k) == c7 then
							c6 = v
							break
						end
					end
				end
				return (c6 and c6.name) or _ts(c0)
			end
			local c0 = q.RenderStepped:Connect(function()
				local c5 = e.Settings["Status Banner_Enabled"] ~= _F
				if not c5 then
					if b9.Visible then
						b9.Visible = _F
					end
					return
				end
				if not b9.Visible then
					b9.Visible = _T
				end
				local c6 = os.clock()
				cK = cK + 1
				if c6 - cL >= 0.5 then
					cJ = _mf(cK / (c6 - cL))
					cK = 0
					cL = c6
				end
				local c7 = e.Settings["Status Banner_Show Map"] ~= _F
				if co.Visible ~= c7 then
					co.Visible = c7
					cl.Visible = c7
				end
				if c7 then
					local c8 = cH(c6)
					if c8 ~= cO then
						cO = c8
						co.Text = _sf('<font color="#808088">MAP</font> <font color="#FFFFFF">%s</font>', c8)
					end
				end
				local c8 = e.Settings["Status Banner_Show Killer"] ~= _F
				if cq.Visible ~= c8 then
					cq.Visible = c8
					cp.Visible = c8
				end
				local c9 = e.ActiveKillerData
				if c8 then
					local c_ = c9 and c9.character or nil
					if c9 ~= cU or c_ ~= cT or (c6 - cS) >= 0.75 then
						cU = c9
						cT = c_
						cS = c6
						local da = nil
						if c_ then
							local db = a5(c_)
							da = cZ(db)
						end
						if not da or da == "None" or da == "Killer" or da == "The Killer" then
							if c9 and c9.name and c9.name ~= "The Killer" and c9.name ~= "Killer" then
								da = c9.name
							else
								for _, p in _ip(G:GetPlayers()) do
									if aU(p) then
										local c = p.Character or (workspace and workspace:FindFirstChild(p.Name))
										local db = (c and a5(c)) or p:GetAttribute("SelectedKiller")
										local dd = cZ(db)
										if dd then
											da = dd
											break
										end
									end
								end
							end
						end
						cR = da or (c9 and c9.name) or "None"
					end
					if cR ~= cP then
						cP = cR
						cq.Text =
							_sf('<font color="#808088">KILLER</font> <font color="#FFFFFF">%s</font>', string.upper(cR))
					end
				end
				local c_ = e.Settings["Status Banner_Show Ability Cooldowns"] ~= _F
				if cs.Visible ~= c_ then
					cs.Visible = c_
					cr.Visible = c_
				end
				if c_ and c9 and c9.abilities then
					for k in _pr(cN) do
						cN[k] = nil
					end
					for da, ab in _pr(c9.abilities) do
						cN[da] = _T
						local db = ab.state or "READY"
						local dd
						local de = 0
						if db == "ACTIVE" then
							de = 2
							local df = _mx(0, (ab.activeEnd or 0) - c6)
							dd = _sf("%s: ACTIVE (%.1fs)", ab._upperName or string.upper(ab.name or da), df)
						elseif db == "FATIGUE" then
							local df = _mx(0, (ab.fatigueEnd or 0) - c6)
							dd = _sf("%s: FATIGUE (%.1fs)", ab._upperName or string.upper(ab.name or da), df)
						elseif db == "COOLDOWN" then
							local df = _mx(0, (ab.cdEnd or 0) - c6)
							local dg = ab._upperName
							if not dg then
								dg = string.upper(ab.name or da)
								ab._upperName = dg
							end
							if ab.maxCharges and ab.maxCharges > 1 then
								dd = _sf("%s: %d/%d (%.1fs)", dg, ab.currentCharges or 0, ab.maxCharges, df)
							else
								dd = _sf("%s: %.1fs", dg, df)
							end
						else
							de = 1
							local df = ab._upperName
							if not df then
								df = string.upper(ab.name or da)
								ab._upperName = df
							end
							if ab.maxCharges and ab.maxCharges > 1 then
								dd = _sf("%s: %d/%d READY", df, ab.currentCharges or ab.maxCharges, ab.maxCharges)
							else
								dd = df .. ": READY"
							end
						end
						if not ab._upperName then
							ab._upperName = string.upper(ab.name or da)
						end
						local df = cY(da, dd)
						if df.lastVisualState ~= de then
							df.lastVisualState = de
							if de == 1 then
								df.frame.BackgroundColor3 = _cr(24, 24, 30)
								df.stroke.Color = _cr(60, 60, 72)
								df.label.TextColor3 = _cr(255, 255, 255)
							elseif de == 2 then
								df.frame.BackgroundColor3 = _cr(35, 35, 45)
								df.stroke.Color = _cr(120, 120, 140)
								df.label.TextColor3 = _cr(255, 255, 255)
							else
								df.frame.BackgroundColor3 = _cr(14, 14, 18)
								df.stroke.Color = _cr(34, 34, 40)
								df.label.TextColor3 = _cr(160, 160, 170)
							end
						end
					end
					for da, db in _pr(cM) do
						if not cN[da] and db.frame.Visible then
							db.frame.Visible = _F
						end
					end
				else
					for _, da in _pr(cM) do
						if da.frame.Visible then
							da.frame.Visible = _F
						end
					end
				end
				local da = e.Settings["Status Banner_Show Performance Stats"] ~= _F
				if cA.Visible ~= da then
					cA.Visible = da
					cw.Visible = da
				end
				if da and c6 - cI >= 0.25 then
					cI = c6
					local db = 50
					if (not cW or not cW.Parent) and (c6 - cX >= 2.0) then
						cX = c6
						local dd = cV and cV:FindFirstChild("Network")
						local de = dd and dd:FindFirstChild("ServerStatsItem")
						cW = de and de:FindFirstChild("Data Ping")
					end
					if cW then
						db = _mf(cW:GetValue())
					end
					local dd = _sf(
						'<font color="#808088">FPS</font> <font color="#FFFFFF">%d</font>  <font color="#808088">PING</font> <font color="#FFFFFF">%dms</font>',
						cJ,
						db
					)
					if dd ~= cQ then
						cQ = dd
						cA.Text = dd
					end
				end
			end)
			_tin(e.Connections, c0)
			function e.ToggleStatusBanner(c5)
				aq("Status Banner_Enabled", c5)
				b9.Visible = c5
			end
		end
		function e.InitMoonwalk()
			local b9 = _F
			local b_ = nil
			local ca = nil
			local cb = nil
			local ce = nil
			local cg = 0
			local cj = 0
			local cl = _F
			local co = _F
			local cp = nil
			local cq = _F
			local cr = _F
			local cs = 0
			local cu = 0
			local cw = 1.0
			local cA = 1.0
			local cB = 0
			local cC = -1
			local cD = 0
			local cE = nil
			local cF = nil
			local cG = nil
			local cH = nil
			local cI = nil
			local cJ = nil
			local cK = {}
			local cL = {}
			local cM = {}
			local cN = {}
			local function cO(cP)
				if not cP then
					return nil
				end
				if cP:IsA("BasePart") then
					return cP
				end
				if cP:IsA("Model") then
					return cP.PrimaryPart or cP:FindFirstChildWhichIsA("BasePart")
				end
				return cP:FindFirstChildWhichIsA("BasePart", _T)
			end
			local function cP(cQ, cR, cS)
				if not cS or cR[cS] then
					return
				end
				local cT = { inst = cS, part = cO(cS) }
				local n = #cQ + 1
				cQ[n] = cT
				cR[cS] = n
			end
			local function cQ(cR, cS, cT)
				local cU = cS[cT]
				if not cU then
					return
				end
				local n = #cR
				if cU ~= n then
					local cV = cR[n]
					cR[cU] = cV
					cS[cV.inst] = cU
				end
				cR[n] = nil
				cS[cT] = nil
			end
			_pc(function()
				for _, cR in _ip(CollectionService:GetTagged("VaultPoint")) do
					cP(cK, cL, cR)
				end
				_tin(
					e.Connections,
					CollectionService:GetInstanceAddedSignal("VaultPoint"):Connect(function(cR)
						cP(cK, cL, cR)
					end)
				)
				_tin(
					e.Connections,
					CollectionService:GetInstanceRemovedSignal("VaultPoint"):Connect(function(cR)
						cQ(cK, cL, cR)
					end)
				)
				for _, cR in _ip(CollectionService:GetTagged("pallet")) do
					cP(cM, cN, cR)
				end
				_tin(
					e.Connections,
					CollectionService:GetInstanceAddedSignal("pallet"):Connect(function(cR)
						cP(cM, cN, cR)
					end)
				)
				_tin(
					e.Connections,
					CollectionService:GetInstanceRemovedSignal("pallet"):Connect(function(cR)
						cQ(cM, cN, cR)
					end)
				)
			end)
			local function cR(cS)
				local cT = cS.part
				if cT and cT.Parent then
					return cT.Position
				end
				local cU = cS.inst
				if not cU or not cU.Parent then
					return nil
				end
				local cV = cO(cU)
				if cV then
					cS.part = cV
					return cV.Position
				end
				if cU:IsA("PVInstance") then
					return cU:GetPivot().Position
				end
				return nil
			end
			local function cS(cT, cU, cV, cW)
				local cX = cV * cV
				local rx, ry, rz = cU.X, cU.Y, cU.Z
				for i = 1, #cT do
					local cY = cT[i]
					local cZ = cY.inst
					if cZ and cZ.Parent then
						local c0 = _F
						if cW then
							if
								cZ:GetAttribute("PalletState") == "Broken"
								or cZ:GetAttribute("BreakthroughSmashed") == _T
								or cZ:GetAttribute("PursuitSmashed") == _T
							then
								c0 = _T
							end
						end
						if not c0 then
							local c5 = cR(cY)
							if c5 then
								local dy = c5.Y - ry
								if dy >= -8 and dy <= 8 then
									local dx = c5.X - rx
									local dz = c5.Z - rz
									if (dx * dx + dz * dz) <= cX then
										return _T
									end
								end
							end
						end
					end
				end
				return _F
			end
			local function cT(cU, cV, cW, cX)
				if cV.Health <= 0 or cV.PlatformStand or cV.Sit then
					return _T
				end
				if CollectionService:HasTag(cW, "doing action") then
					return _T
				end
				if cX then
					if
						cX.isVaulting
						or cX.isSliding
						or cX.isSlideingPallet
						or cX.isDroppingPallet
						or cX.isHealingActive
						or cX.isHealing
						or cX.isRepairing
						or cX.isUnhooking
						or cX.isExiting
						or cX.isEmoting
					then
						return _T
					end
				end
				local cY = cU:FindFirstChild("Knocked")
				if cY then
					if _tf(cY) == "Instance" and cY:IsA("ValueBase") then
						if cY.Value == _T then
							return _T
						end
					else
						return _T
					end
				end
				if
					cU:GetAttribute("IsCarried") == _T
					or cU:GetAttribute("IsHooked") == _T
					or cU:GetAttribute("IsUnhooking") == _T
					or cU:GetAttribute("Ragdolled") == _T
					or cU:GetAttribute("IsStunned") == _T
					or cU:GetAttribute("MovementLocked") == _T
					or cU:GetAttribute("Knocked") == _T
					or cU:GetAttribute("downed") == _T
					or cU:GetAttribute("Aiming") == _T
					or (
						E
						and (
							E:GetAttribute("downed") == _T
							or E:GetAttribute("hooked") == _T
							or E:GetAttribute("Knocked") == _T
						)
					)
				then
					return _T
				end
				if not co and cU:GetAttribute("overridelookscript") == _T then
					return _T
				end
				return _F
			end
			local function cU(cV, cW, cX, cY)
				local cZ = b9
				b9 = _F
				b_ = nil
				ca = nil
				cs = 0
				cu = 0
				cB = 0
				cC = -1
				cD = 0
				if not cZ and not cl and not co then
					return
				end
				local c0 = _F
				if cX and cX.Parent and CollectionService:HasTag(cX, "doing action") then
					c0 = _T
				end
				if cY and (cY.isVaulting or cY.isSliding or cY.isSlideingPallet or cY.isDroppingPallet) then
					c0 = _T
				end
				if cl then
					cl = _F
					if cW and cW.Parent and cW.Health > 0 and not c0 and not cq then
						if cp ~= nil then
							cW.AutoRotate = cp
						else
							cW.AutoRotate = _T
						end
					end
					cp = nil
				end
				if co then
					co = _F
					if cV and cV.Parent and not c0 and not cq then
						cV:SetAttribute("overridelookscript", _F)
					end
				end
			end
			local function cV(cW, cX, cY, cZ, c0)
				if e._Unloaded or e._Teleporting then
					return _F
				end
				if not be("Moonwalk", "Enabled") then
					return _F
				end
				if not cW or not cW.Parent or not cX or not cX.Parent or not cY or not cY.Parent then
					return _F
				end
				local c5 = workspace.CurrentCamera
				if c5 and c5.CameraType == Enum.CameraType.Scriptable then
					return _F
				end
				if not be("Moonwalk", "Work As Killer") and aU(E) then
					return _F
				end
				if cq then
					return _F
				end
				if cT(cW, cX, cY, c0) then
					return _F
				end
				if be("Moonwalk", "Only While Sprinting") then
					local c6 = (cW:GetAttribute("Sprinting") == _T)
						or z:IsKeyDown(Enum.KeyCode.LeftShift)
						or (c0 ~= nil and c0.isShiftHeld == _T)
					if not c6 then
						return _F
					end
				end
				local c6 = (cZ.X * cZ.X) + (cZ.Z * cZ.Z)
				if be("Moonwalk", "Movement-Based") and c6 < 0.0025 then
					return _F
				end
				local c7 = _tn(e.Settings["Moonwalk_Vault Disable Radius"]) or 12
				local c8 = cY.Position
				if be("Moonwalk", "Disable Near Vaults") then
					if cS(cK, c8, c7, _F) then
						return _F
					end
				end
				if be("Moonwalk", "Disable Near Pallets") then
					if cS(cM, c8, c7, _T) then
						return _F
					end
				end
				return _T
			end
			local function cW(cX, cY)
				local cZ = _tn(e.Settings["Moonwalk_Direction Mode"]) or 1
				local bx, bz
				if cZ == 2 or cZ == 3 then
					local c0 = workspace.CurrentCamera
					if c0 then
						local c5 = c0.CFrame.LookVector
						local cx, cz = c5.X, c5.Z
						local c6 = cx * cx + cz * cz
						if c6 > 0.0001 then
							local c7 = 1 / _mq(c6)
							if cZ == 2 then
								bx = -cx * c7
								bz = -cz * c7
							else
								bx = cx * c7
								bz = cz * c7
							end
						end
					end
				else
					local mx, mz = cY.X, cY.Z
					local c0 = mx * mx + mz * mz
					if c0 > 0.0025 then
						local c5 = 1 / _mq(c0)
						bx = -mx * c5
						bz = -mz * c5
					elseif cb and ce then
						bx = cb
						bz = ce
					else
						local c5 = workspace.CurrentCamera
						if c5 then
							local c6 = c5.CFrame.LookVector
							local cx, cz = c6.X, c6.Z
							local c7 = cx * cx + cz * cz
							if c7 > 0.0001 then
								local c8 = 1 / _mq(c7)
								bx = -cx * c8
								bz = -cz * c8
							end
						end
					end
				end
				if not bx or not bz then
					local c0 = cX.CFrame.LookVector
					local lx, lz = c0.X, c0.Z
					local c5 = lx * lx + lz * lz
					if c5 > 0.0001 then
						local c6 = 1 / _mq(c5)
						bx = lx * c6
						bz = lz * c6
					else
						bx, bz = 0, -1
					end
				end
				cb = bx
				ce = bz
				local c0 = _tn(e.Settings["Moonwalk_Angle Offset"]) or 0
				if c0 ~= 0 then
					local c5 = _mr(c0)
					local c6 = math.cos(c5)
					local c7 = math.sin(c5)
					local rx = bx * c6 + bz * c7
					local rz = -bx * c7 + bz * c6
					bx, bz = rx, rz
				end
				local c5 = math.atan2(-bx, -bz)
				return bx, bz, c5
			end
			local function cX(cY)
				local cZ = (cY >= math.pi) and -1 or 1
				local u = (cY % math.pi) / math.pi
				local c0
				if u < 0.24 then
					local t = u / 0.24
					local c5 = 1 - (1 - t) * (1 - t)
					c0 = -0.88 + 1.24 * c5
				elseif u < 0.86 then
					local t = (u - 0.24) / 0.62
					c0 = 0.36 + 0.64 * math.sin(t * 1.5707963267948966)
				else
					local t = (u - 0.86) / 0.14
					c0 = 1.0 - 0.12 * (1 - math.cos(t * 1.5707963267948966))
				end
				return cZ * c0
			end
			local function cY(cZ, c0, c5, c6, dt, c7)
				if not cV(cZ, c0, c5, c6, c7) then
					cU(cZ, c0, c5, c7)
					return _F
				end
				if not cl then
					cp = c0.AutoRotate
					cl = _T
				end
				if c0.AutoRotate ~= _F then
					c0.AutoRotate = _F
				end
				if be("Moonwalk", "Lock Head Look") then
					if cZ:GetAttribute("overridelookscript") ~= _T then
						cZ:SetAttribute("overridelookscript", _T)
					end
					co = _T
				elseif co then
					co = _F
					cZ:SetAttribute("overridelookscript", _F)
				end
				local dx, dz, c8 = cW(c5, c6)
				if not ca then
					if c7 and type(c7.currentYaw) == "number" then
						ca = c7.currentYaw
					else
						local _, c9, _ = c5.CFrame:ToEulerAnglesYXZ()
						ca = c9
					end
				end
				local c9 = _tn(e.Settings["Moonwalk_Turn Smoothness"])
				if c9 == nil then
					c9 = 0.30
				end
				local c_ = _mc(dt or 0.016, 0.001, 0.1)
				local da
				if c9 <= 0.01 then
					da = c8
				else
					local db = 3.5 + ((1 - _mc(c9, 0, 1)) ^ 1.8) * 32
					local dd = 1 - math.exp(-db * c_)
					local de = (c8 - ca + math.pi) % (2 * math.pi) - math.pi
					da = ca + de * dd
				end
				ca = da
				local db = 0
				cD = 0
				local dd = ((c6.X * c6.X) + (c6.Z * c6.Z)) >= 0.0025
				local de = _tn(e.Settings["Moonwalk_A/D Sway Angle"])
				if de == nil then
					de = 44
				end
				local df = _tn(e.Settings["Moonwalk_A/D Sway Speed"])
				if df == nil then
					df = 3.9
				end
				local dg = _tn(e.Settings["Moonwalk_A/D Path Weave"])
				if dg == nil then
					dg = 12
				end
				if be("Moonwalk", "Legit A/D Sway") and dd then
					cu = _mn(1, cu + c_ * 7.5)
					local dh = 6.283185307179586
					cs = cs + c_ * df * cw * dh
					if cs >= dh then
						cs = cs % dh
					end
					local di = (cs >= math.pi) and 1 or 0
					if di ~= cC then
						cC = di
						cw = 0.86 + math.random() * 0.32
						cA = 0.84 + math.random() * 0.28
					end
					local dj = cX(cs)
					db = _mr(de) * dj * cA * cu
					if dg > 0 then
						cD = _mr(_mc(dg, 0, 28)) * math.sin(cs - 1.15) * cu
					end
				else
					cu = _mx(0, cu - c_ * 8.0)
					if cu > 0.001 then
						local dh = cX(cs)
						db = _mr(de) * dh * cA * cu
					else
						cC = -1
					end
				end
				local dh = da + db
				b_ = _vn(-math.sin(dh), 0, -math.cos(dh))
				b9 = _T
				if c7 then
					c7.currentYaw = dh
					c7.targetYaw = c8 + db
				end
				c5.CFrame = _cf(c5.Position) * _ca(0, dh, 0)
				return _T
			end
			local function cZ()
				if cr or e._Unloaded or e._Teleporting then
					return _F
				end
				if not aW(E) then
					return _F
				end
				local c0 = be("Moonwalk", "Work As Killer")
				if not c0 and aU(E) then
					return _F
				end
				local c5 = E and E.Character
				if not c5 or not c5.Parent then
					return _F
				end
				if
					c5:FindFirstChild("SurvivorScript")
					or c5:FindFirstChild("SurvivorRoot")
					or c5:FindFirstChild("CheckInterractable")
				then
					return _T
				end
				if
					c0
					and (
						c5:FindFirstChild("KillerScript")
						or c5:FindFirstChild("MorphedKiller")
						or c5:FindFirstChild("KillerRoot")
					)
				then
					return _T
				end
				return _F
			end
			local function c0()
				if cF and cJ and cF.get == cJ and cI then
					cF.get = cI
				end
				if cE and cH and cE._applyGroundMovement == cH and cG then
					cE._applyGroundMovement = cG
				end
			end
			local function c5()
				if cr then
					return _T
				end
				if not cZ() then
					return _F
				end
				local c6 = ReplicatedStorage:FindFirstChild("Modules")
				local c7 = c6 and c6:FindFirstChild("Survivors")
				if not c7 then
					return _F
				end
				if not cF then
					local c8 = c7:FindFirstChild("SurvivorFacing")
					if c8 then
						local ok, c9 = _pc(require, c8)
						if ok and type(c9) == "table" and type(c9.get) == "function" then
							cF = c9
						end
					end
				end
				if cF and type(cF.get) == "function" then
					if not cF._hypnosisMwOrigGet then
						cF._hypnosisMwOrigGet = cF.get
					end
					cI = cF._hypnosisMwOrigGet
					if not cJ then
						cJ = function(c8)
							local c9 = cI(c8)
							local c_ = E and E.Character
							local da = c_ and c_:FindFirstChild("HumanoidRootPart")
							if da and c8 == da then
								cq = (c9 ~= nil)
							end
							if c9 ~= nil then
								return c9
							end
							if
								not cr
								and not e._Unloaded
								and not e._Teleporting
								and be("Moonwalk", "Enabled")
								and aW(E)
								and b_
								and da
								and c8 == da
							then
								return b_
							end
							return nil
						end
					end
					if cF.get ~= cJ then
						cF.get = cJ
					end
				end
				if not cE then
					local c8 = c7:FindFirstChild("SurvivorAnimationsController")
					if c8 then
						local ok, c9 = _pc(require, c8)
						if ok and type(c9) == "table" and type(c9._applyGroundMovement) == "function" then
							cE = c9
						end
					end
				end
				if cE and type(cE._applyGroundMovement) == "function" then
					if not cE._hypnosisMwOrigApply then
						cE._hypnosisMwOrigApply = cE._applyGroundMovement
					end
					cG = cE._hypnosisMwOrigApply
					if not cH then
						cH = function(self, c8, dt)
							if cr or e._Unloaded or e._Teleporting or not be("Moonwalk", "Enabled") or not aW(E) then
								return cG(self, c8, dt)
							end
							local c9 = c8
							local c_ = _F
							local da = E and E.Character
							if da and self and self.character == da then
								local db = self.humanoid
								local dd = self.humanoidRootPart
								if db and dd then
									cg = os.clock()
									c_ = cY(da, db, dd, c8 or _vn(0, 0, 0), dt, self)
								end
							end
							if c_ and c9 and cD ~= 0 then
								local ix, iy, iz = c9.X, c9.Y, c9.Z
								if (ix * ix + iz * iz) > 0.0025 then
									local c = math.cos(cD)
									local s = math.sin(cD)
									c9 = _vn(ix * c + iz * s, iy, -ix * s + iz * c)
								end
							end
							return cG(self, c9, dt)
						end
					end
					if cE._applyGroundMovement ~= cH then
						cE._applyGroundMovement = cH
					end
				end
				return (cF ~= nil and cE ~= nil)
			end
			_tin(
				e.Connections,
				q.RenderStepped:Connect(function(dt)
					if e._Unloaded or e._Teleporting then
						c0()
						local c6 = E and E.Character
						local c7 = c6 and c6:FindFirstChildOfClass("Humanoid")
						local c8 = c6 and c6:FindFirstChild("HumanoidRootPart")
						cU(c6, c7, c8, nil)
						return
					end
					local c6 = E and E.Character
					local c7 = c6 and c6:FindFirstChildOfClass("Humanoid")
					local c8 = c6 and c6:FindFirstChild("HumanoidRootPart")
					if not be("Moonwalk", "Enabled") then
						c0()
						if b9 or cl or co then
							cU(c6, c7, c8, nil)
						end
						cq = _F
						return
					end
					local c9 = os.clock()
					if cZ() then
						local c_ = (cF and cF.get == cJ) and (cE and cE._applyGroundMovement == cH)
						if not c_ and (c9 - cj) >= 1.5 then
							cj = c9
							c5()
						end
					else
						c0()
					end
					if (c9 - cg) <= 0.05 then
						return
					end
					cq = _F
					if not c6 or not c7 or not c8 then
						cU(c6, c7, c8, nil)
						return
					end
					cY(c6, c7, c8, c7.MoveDirection, dt, nil)
				end)
			)
			_tin(
				e.Connections,
				E.CharacterAdded:Connect(function()
					c0()
					b9 = _F
					b_ = nil
					ca = nil
					cb = nil
					ce = nil
					cg = 0
					cs = 0
					cu = 0
					cB = 0
					cC = -1
					cD = 0
					cl = _F
					co = _F
					cp = nil
					cq = _F
				end)
			)
			function e.ToggleMoonwalk(c6)
				aq("Moonwalk_Enabled", c6)
				if c6 then
					if cZ() then
						c5()
					end
					if ae then
						ae("Moonwalk", "Moonwalk enabled.", "success", 2.0)
					end
				else
					c0()
					local c7 = E and E.Character
					local c8 = c7 and c7:FindFirstChildOfClass("Humanoid")
					local c9 = c7 and c7:FindFirstChild("HumanoidRootPart")
					cU(c7, c8, c9, nil)
					if ae then
						ae("Moonwalk", "Moonwalk disabled.", "info", 2.0)
					end
				end
			end
			function e.CleanupMoonwalk()
				cr = _T
				c0()
				local c6 = E and E.Character
				local c7 = c6 and c6:FindFirstChildOfClass("Humanoid")
				local c8 = c6 and c6:FindFirstChild("HumanoidRootPart")
				cU(c6, c7, c8, nil)
			end
		end
		bI("Dashboard")
		local function b9(fn)
			if type(fn) == "function" then
				_pc(fn)
			end
		end
		b9(e.LoadSavedKey)
		b9(e.InitTwistOfFateInstantCharge)
		b9(e.InitKillerArmVisuals)
		b9(e.InitKillerAbilityEngine)
		b9(e.InitStatusBanner)
		b9(e.InitAutoSkillCheck)
		b9(e.InitEnvironmentOverrides)
		b9(e.InitEsp)
		b9(e.InitOverlays)
		b9(e.InitPerformanceOptimization)
		b9(e.InitCharacterCustomization)
		b9(e.InitAutoParry)
		b9(e.InitRiotShield)
		b9(e.InitAbysswalkerAutoDodge)
		b9(e.InitVeilSpearEngine)
		b9(e.InitGuiChanger)
		b9(e.InitLocomotionEngine)
		b9(e.InitFakeLagAndDesync)
		b9(e.InitKillerThirdPerson)
		b9(e.InitBreakSpeed)
		b9(e.InitNameSpoofer)
		b9(e.InitFlowstateEngine)
		b9(e.InitObstacleTraversal)
		b9(e.InitAbilityTrajectories)
		b9(e.InitInstantHeal)
		b9(e.InitMoonwalk)
		print("[katalyst] Loaded")
		return e
	end
end
