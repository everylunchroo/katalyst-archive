return function()
	return function(CTX)
		local a = "_HYP_BB_R"
		if _tf(getgenv) == "function" then
			local c = getgenv()
			if c and c[a] and type(c[a].Destroy) == "function" then
				_pc(function()
					c[a]:Destroy()
				end)
				c[a] = nil
			end
		end
		local c = {
			Workspace = game:GetService("Workspace"),
			RunService = game:GetService("RunService"),
			Players = game:GetService("Players"),
			UserInputService = game:GetService("UserInputService"),
			Stats = game:GetService("Stats"),
			CoreGui = game:GetService("CoreGui"),
			TweenService = game:GetService("TweenService"),
			ReplicatedStorage = game:GetService("ReplicatedStorage"),
		}
		local e = c.Players.LocalPlayer
		assert(e, "LocalPlayer required")
		local f = c.Workspace.CurrentCamera
		local g = isexecutorclosure or checkclosure or function()
			return _F
		end
		local h = (type(Drawing) == "table" and type(Drawing.new) == "function")
		local function j()
			local l = (syn and syn.identify_executor) or identify_executor or identifyexecutor or getexecutorname
			if l then
				local ok, m = _pc(l)
				if ok and m and m ~= "" then
					return _ts(m)
				end
			end
			return "Universal"
		end
		local l = {
			Default = {
				Bg = _cr(13, 14, 17),
				Sidebar = _cr(10, 11, 14),
				Card = _cr(17, 18, 23),
				CardHover = _cr(24, 25, 33),
				Elevated = _cr(22, 23, 29),
				HoverCard = _cr(28, 29, 38),
				Stroke = _cr(32, 34, 43),
				StrokeDim = _cr(24, 25, 33),
				StrokeActive = _cr(42, 45, 58),
				Accent = _cr(255, 255, 255),
				AccentCyan = _cr(240, 242, 250),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(239, 68, 68),
				Text = _cr(255, 255, 255),
				TextSub = _cr(123, 126, 140),
				Muted = _cr(75, 78, 90),
				Danger = _cr(239, 68, 68),
				Success = _cr(34, 197, 94),
				Warning = _cr(245, 158, 11),
			},
			Neverlose = {
				Bg = _cr(10, 12, 18),
				Sidebar = _cr(8, 10, 15),
				Card = _cr(14, 18, 26),
				CardHover = _cr(20, 26, 38),
				Elevated = _cr(18, 24, 36),
				HoverCard = _cr(24, 32, 46),
				Stroke = _cr(28, 38, 56),
				StrokeDim = _cr(20, 28, 42),
				StrokeActive = _cr(36, 50, 75),
				Accent = _cr(0, 162, 255),
				AccentCyan = _cr(0, 220, 255),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(239, 68, 68),
				Text = _cr(255, 255, 255),
				TextSub = _cr(130, 145, 170),
				Muted = _cr(80, 95, 120),
				Danger = _cr(239, 68, 68),
				Success = _cr(34, 197, 94),
				Warning = _cr(245, 158, 11),
			},
			Cyberpunk = {
				Bg = _cr(14, 11, 19),
				Sidebar = _cr(11, 8, 15),
				Card = _cr(20, 16, 28),
				CardHover = _cr(28, 22, 38),
				Elevated = _cr(27, 21, 38),
				HoverCard = _cr(36, 28, 50),
				Stroke = _cr(48, 36, 68),
				StrokeDim = _cr(32, 24, 46),
				StrokeActive = _cr(65, 48, 92),
				Accent = _cr(168, 85, 247),
				AccentCyan = _cr(192, 132, 252),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(239, 68, 68),
				Text = _cr(255, 255, 255),
				TextSub = _cr(150, 135, 165),
				Muted = _cr(95, 80, 110),
				Danger = _cr(239, 68, 68),
				Success = _cr(34, 197, 94),
				Warning = _cr(245, 158, 11),
			},
			Vampire = {
				Bg = _cr(16, 10, 12),
				Sidebar = _cr(12, 7, 9),
				Card = _cr(24, 14, 17),
				CardHover = _cr(34, 19, 24),
				Elevated = _cr(34, 18, 22),
				HoverCard = _cr(45, 24, 30),
				Stroke = _cr(56, 28, 34),
				StrokeDim = _cr(38, 18, 22),
				StrokeActive = _cr(78, 38, 48),
				Accent = _cr(255, 42, 66),
				AccentCyan = _cr(255, 75, 95),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(255, 42, 66),
				Text = _cr(255, 255, 255),
				TextSub = _cr(165, 135, 140),
				Muted = _cr(110, 80, 85),
				Danger = _cr(255, 42, 66),
				Success = _cr(34, 197, 94),
				Warning = _cr(245, 158, 11),
			},
			Old = {
				Bg = _cr(15, 15, 15),
				Sidebar = _cr(22, 22, 22),
				Card = _cr(28, 28, 28),
				CardHover = _cr(36, 36, 36),
				Elevated = _cr(35, 35, 35),
				HoverCard = _cr(44, 44, 44),
				Stroke = _cr(50, 50, 50),
				StrokeDim = _cr(40, 40, 40),
				StrokeActive = _cr(65, 65, 65),
				Accent = _cr(160, 160, 160),
				AccentCyan = _cr(190, 190, 190),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(239, 68, 68),
				Text = _cr(255, 255, 255),
				TextSub = _cr(140, 140, 140),
				Muted = _cr(90, 90, 90),
				Danger = _cr(239, 68, 68),
				Success = _cr(34, 197, 94),
				Warning = _cr(245, 158, 11),
			},
		}
		local m = "Default"
		local UI = {
			Bg = l.Default.Bg,
			Sidebar = l.Default.Sidebar,
			Card = l.Default.Card,
			CardHover = l.Default.CardHover,
			Elevated = l.Default.Elevated,
			HoverCard = l.Default.HoverCard,
			Accent = l.Default.Accent,
			AccentCyan = l.Default.AccentCyan,
			AccentGreen = l.Default.AccentGreen,
			AccentRed = l.Default.AccentRed,
			Stroke = l.Default.Stroke,
			StrokeDim = l.Default.StrokeDim,
			StrokeActive = l.Default.StrokeActive,
			Text = l.Default.Text,
			TextSub = l.Default.TextSub,
			Muted = l.Default.Muted,
			Danger = l.Default.Danger,
			Success = l.Default.Success,
			Warning = l.Default.Warning,
			Font = Enum.Font.Ubuntu,
			FontBold = Enum.Font.Ubuntu,
			Radius = 12,
			CardRadius = 8,
			MainW = 720,
			MainH = 470,
			TitleH = 38,
		}
		local o = {
			ActivePreset = "Competitive",
			TimingOffset = 0.0,
			AutoParry = _T,
			ClashMode = _T,
			ClashDistance = 28.0,
			HeadingCheck = _T,
			CurvePrediction = _T,
			AutoTarget = _T,
			AutoTargetMode = "Closest",
			CustomTargetPlayer = "",
			AutoTargetSilent = _T,
			AutoTargetVisual = _T,
			TrainingBallSupport = _F,
			AutoAbility = _F,
			UseCooldown = _F,
			FrameDebounce = 0.010,
			ClashDebounce = 0.003,
			DirectionResetGuard = _T,
			LegacyCooldown = 0.25,
			BaseReactionWindow = 0.14,
			ParryHitboxRadius = 4.5,
			FastBallLeadFactor = 0.0006,
			PingMultiplier = 0.50,
			VisualsEnabled = _T,
			VisualRangeRing = _T,
			VisualThickness = 2,
			BallHighlight = _T,
			BallTracers = _F,
			BallDistanceTag = _T,
			PlayerESP = _F,
			AutoFaceBall = _F,
			AutoJumpOnParry = _F,
			AutoOpenCrates = _F,
			AntiAFK = _F,
			CustomSpeed = _F,
			WalkSpeedValue = 16,
			CustomJump = _F,
			JumpPowerValue = 50,
			InfiniteJump = _F,
			CustomFOV = _F,
			FOVValue = 70,
			EmergencyDodge = _F,
			ActiveMatchGuard = _T,
			StreamerMode = _F,
			MenuKeybind = Enum.KeyCode.RightShift,
		}
		local q = {
			LastParryTime = 0,
			WasMovingAway = _F,
			LastTargetAttribute = nil,
			HasParriedCurrentFlight = _F,
			LastDeflectionTick = 0,
			ActiveBall = nil,
			LastBallPos = nil,
			LastBallTime = 0,
			LastDistance = math.huge,
			SmoothedVelocity = _V3.zero,
			History = {},
			OpponentCooldowns = {},
			BountiedPlayer = nil,
			AbilityOnCooldown = _F,
			LastAbilityTime = 0,
			Connections = {},
			ScreenGui = nil,
			MainFrame = nil,
			IsMenuOpen = _T,
			ActiveTab = "Home",
			TabContainers = {},
			TabButtons = {},
			TabScrolls = {},
			DrawingElements = {},
			SearchFeatures = {},
			SearchContainer = nil,
			SearchScroll = nil,
			SearchBox = nil,
			ClearSearchBtn = nil,
			Stats = {
				BallName = "Awaiting match...",
				Distance = 0,
				Speed = 0,
				ETA = 0,
				TriggerWindow = 0.14,
				TargetingYou = _F,
				PingMs = 0,
				Status = "Ready",
				ParryCount = 0,
				InMatch = _F,
			},
		}
		local r = "RobloxHUD_" .. _sf("%08X", math.random(10000000, 99999999))
		local function u(w)
			local x = protectgui or protect_gui or (syn and syn.protect_gui)
			if type(x) == "function" then
				_pc(x, w)
			end
		end
		local function w()
			local gh = gethui or (getgenv and getgenv().gethui) or get_hidden_gui or get_hidden_ui
			if type(gh) == "function" then
				local ok, p = _pc(gh)
				if ok and p then
					return p
				end
			end
			local x, _ = _pc(function()
				return c.CoreGui.Name
			end)
			if x then
				return c.CoreGui
			end
			return nil
		end
		local function x()
			local z = e.Character
			if not z then
				return nil
			end
			local A = z:FindFirstChild("HumanoidRootPart")
			if A and A:IsA("BasePart") then
				return A
			end
			return nil
		end
		local function z()
			local A = e.Character
			if not A then
				return nil
			end
			return A:FindFirstChildOfClass("Humanoid")
		end
		local function A()
			if o.TrainingBallSupport then
				local tb = c.Workspace:FindFirstChild("TrainingBalls")
				if tb and #tb:GetChildren() > 0 then
					return _T
				end
			end
			if not o.ActiveMatchGuard then
				return _T
			end
			local B = e.Character
			if not B then
				return _F
			end
			local C = c.Workspace:FindFirstChild("Alive")
			if C and B.Parent == C then
				return _T
			end
			if B.Parent == c.Workspace and not B:FindFirstChild("ForceField") then
				return _T
			end
			return _F
		end
		local function B()
			local ok, C = _pc(function()
				local D = c.ReplicatedStorage:FindFirstChild("Shared")
				local E = D and D:FindFirstChild("Ping")
				local F = E and E:GetAttribute("LocalPlayerPing")
				if type(F) == "number" and F > 0 then
					return F
				end
				local G = c.Stats:FindFirstChild("ServerStatsItem")
				if G then
					local H = G:FindFirstChild("Data Ping")
					if H and H:IsA("DoubleConstValue") then
						return H:GetValue() / 1000
					end
				end
				return e:GetNetworkPing()
			end)
			if ok and type(C) == "number" and C > 0 then
				q.Stats.PingMs = _mf(C * 1000)
				return C
			end
			q.Stats.PingMs = 45
			return 0.045
		end
		local function C()
			_pc(function()
				local D = z()
				local E = D and D:FindFirstChildOfClass("Animator")
				if not E then
					return
				end
				for _, F in _ip(E:GetPlayingAnimationTracks()) do
					local G = F.Name:lower()
					if G:find("parry") or G:find("slash") or G:find("swing") then
						F:Play()
						return
					end
				end
			end)
		end
		local function D()
			local pg = e:FindFirstChildOfClass("PlayerGui")
			if not pg then
				return nil
			end
			local E = pg:FindFirstChild("Hotbar")
			if E then
				local F = E:FindFirstChild("Block") or E:FindFirstChild("Parry")
				if F then
					return F
				end
			end
			local F = pg:FindFirstChild("MobileButtons") or pg:FindFirstChild("MobileHUD")
			if F then
				local G = F:FindFirstChild("Block") or F:FindFirstChild("Parry")
				if G then
					return G
				end
			end
			for _, G in _ip(pg:GetChildren()) do
				if G:IsA("ScreenGui") then
					local b = G:FindFirstChild("Block", _T) or G:FindFirstChild("Parry", _T)
					if b and (b:IsA("TextButton") or b:IsA("ImageButton")) then
						return b
					end
				end
			end
			return nil
		end
		local function E()
			local F = x()
			if not F then
				return nil, nil, _F
			end
			local G = F.Position
			local H = {}
			local I = c.Workspace:FindFirstChild("Alive")
			if I then
				for _, J in _ip(I:GetChildren()) do
					if J:IsA("Model") and J ~= e.Character then
						local K = J:FindFirstChild("HumanoidRootPart")
						local L = J:FindFirstChildOfClass("Humanoid")
						if K and L and L.Health > 0 and not J:FindFirstChild("ForceField") then
							_tin(H, { char = J, root = K, hum = L })
						end
					end
				end
			end
			if #H == 0 then
				for _, pl in _ip(c.Players:GetPlayers()) do
					if pl ~= e and pl.Character and pl.Character ~= e.Character then
						local J = pl.Character
						local K = J:FindFirstChild("HumanoidRootPart")
						local L = J:FindFirstChildOfClass("Humanoid")
						if K and L and L.Health > 0 and not J:FindFirstChild("ForceField") then
							_tin(H, { char = J, root = K, hum = L })
						end
					end
				end
			end
			if #H == 0 then
				return nil, nil, _F
			end
			if
				o.AutoTargetMode == "Specific"
				or (o.CustomTargetPlayer and o.CustomTargetPlayer ~= "" and o.CustomTargetPlayer ~= "None")
			then
				local J = _ts(o.CustomTargetPlayer):lower():gsub("^%s*(.-)%s*$", "%1")
				if J ~= "" then
					for _, K in _ip(H) do
						local L = K.char.Name:lower()
						local pl = c.Players:GetPlayerFromCharacter(K.char)
						local M = pl and pl.DisplayName:lower()
							or (
								K.char:GetAttribute("DisplayName")
									and _ts(K.char:GetAttribute("DisplayName")):lower()
								or L
							)
						if L == J or M == J then
							return K.root, K.char, _T
						end
					end
					for _, K in _ip(H) do
						local L = K.char.Name:lower()
						local pl = c.Players:GetPlayerFromCharacter(K.char)
						local M = pl and pl.DisplayName:lower()
							or (
								K.char:GetAttribute("DisplayName")
									and _ts(K.char:GetAttribute("DisplayName")):lower()
								or L
							)
						if L:find(J, 1, _T) or M:find(J, 1, _T) then
							return K.root, K.char, _T
						end
					end
					for _, pl in _ip(c.Players:GetPlayers()) do
						if pl ~= e then
							if pl.Name:lower():find(J, 1, _T) or pl.DisplayName:lower():find(J, 1, _T) then
								if pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") then
									local K = pl.Character:FindFirstChildOfClass("Humanoid")
									if K and K.Health > 0 and not pl.Character:FindFirstChild("ForceField") then
										return pl.Character.HumanoidRootPart, pl.Character, _T
									end
								end
							end
						end
					end
				end
			end
			local J = nil
			local K = nil
			if o.AutoTargetMode == "Cursor" and f then
				local L = c.UserInputService:GetMouseLocation()
				local M = math.huge
				for _, N in _ip(H) do
					local O, P = f:WorldToViewportPoint(N.root.Position)
					if P then
						local Q = (_v2(O.X, O.Y) - L).Magnitude
						if Q < M then
							M = Q
							J = N.root
							K = N.char
						end
					end
				end
			elseif o.AutoTargetMode == "Random" then
				local L = math.random(1, #H)
				J = H[L].root
				K = H[L].char
			elseif o.AutoTargetMode == "Bountied" then
				if q.BountiedPlayer then
					for _, L in _ip(H) do
						if L.char == q.BountiedPlayer or L.char.Name == _ts(q.BountiedPlayer) then
							J = L.root
							K = L.char
							break
						end
					end
				end
				if not J then
					local L = math.huge
					for _, M in _ip(H) do
						local N = (M.root.Position - G).Magnitude
						if N < L then
							L = N
							J = M.root
							K = M.char
						end
					end
				end
			elseif o.AutoTargetMode == "Vulnerable" then
				local L = os.clock()
				local M = math.huge
				local N = math.huge
				local O, P = nil, nil
				for _, Q in _ip(H) do
					local R = (Q.root.Position - G).Magnitude
					local S = q.OpponentCooldowns[Q.char.Name] or 0
					if S > L and R < M then
						M = R
						J = Q.root
						K = Q.char
					end
					if R < N then
						N = R
						O = Q.root
						P = Q.char
					end
				end
				if not J then
					J = O
					K = P
				end
			else
				local L = math.huge
				for _, M in _ip(H) do
					local N = (M.root.Position - G).Magnitude
					if N < L then
						L = N
						J = M.root
						K = M.char
					end
				end
			end
			return J, K, _F
		end
		local function F()
			if not o.AutoTarget then
				return
			end
			local G, H = E()
			if not G or not f then
				return
			end
			local I = x()
			local J = G.Position + _vn(0, 1.5, 0)
			local K = f.CFrame
			if I then
				I.CFrame = _CF.lookAt(I.Position, _vn(J.X, I.Position.Y, J.Z))
			end
			local L = e.Character
			if L then
				local M = _CF.lookAt(I and I.Position or f.CFrame.Position, J)
				local N = L:FindFirstChild("SetPointer")
				if N and N:IsA("RemoteEvent") then
					_pc(N.FireServer, N, M)
				end
				local O = L:FindFirstChild("SetLook")
				if O and O:IsA("RemoteEvent") then
					_pc(O.FireServer, O, M)
				end
			end
			f.CFrame = _CF.lookAt(f.CFrame.Position, J)
			if o.AutoTargetSilent then
				task.defer(function()
					if f and K then
						f.CFrame = K
					end
				end)
			end
		end
		local function G(H)
			local I = os.clock()
			if (I - q.LastParryTime) < 0.040 then
				return
			end
			q.LastParryTime = I
			q.HasParriedCurrentFlight = _T
			q.LastDeflectionTick = I
			q.Stats.ParryCount = q.Stats.ParryCount + 1
			q.Stats.Status = H and "CLASH DEFLECTION" or "PRECISION DEFLECTION"
			F()
			local J = _F
			local kp = (getgenv and getgenv().keypress) or keypress or key_press
			local kr = (getgenv and getgenv().keyrelease) or keyrelease or key_release
			local K = (getgenv and getgenv().mouse1click) or mouse1click
			local L = (getgenv and getgenv().mouse1press) or mouse1press or mouse_press
			local M = (getgenv and getgenv().mouse1release) or mouse1release or mouse_release
			if type(kp) == "function" and type(kr) == "function" then
				_pc(kr, 0x46)
				_pc(kp, 0x46)
				task.defer(function()
					_pc(kr, 0x46)
				end)
				J = _T
			end
			if type(K) == "function" then
				_pc(K)
				J = _T
			elseif type(L) == "function" and type(M) == "function" then
				_pc(M)
				_pc(L)
				task.defer(function()
					_pc(M)
				end)
				J = _T
			end
			if not J then
				local N = D()
				if N then
					local O = (getgenv and getgenv().firesignal) or firesignal
					if type(O) == "function" then
						_pc(
							O,
							N.InputBegan,
							{
								UserInputType = Enum.UserInputType.MouseButton1,
								UserInputState = Enum.UserInputState.Begin,
								Position = _vn(0, 0, 0),
							}
						)
						_pc(O, N.Activated)
						J = _T
					elseif type(getconnections) == "function" then
						_pc(function()
							for _, P in _ip(getconnections(N.Activated)) do
								if type(P.Fire) == "function" then
									P:Fire()
									J = _T
								end
							end
						end)
					end
				end
			end
			C()
			if o.AutoJumpOnParry then
				local N = z()
				if N then
					N:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end
		end
		local function H()
			local I = x()
			local J = I and I.Position or _V3.zero
			local K = c.Workspace:FindFirstChild("Balls")
			if (not K or #K:GetChildren() == 0) and o.TrainingBallSupport then
				K = c.Workspace:FindFirstChild("TrainingBalls")
			end
			if not K then
				return nil
			end
			local L = nil
			local M = math.huge
			local N = nil
			local O = math.huge
			for _, P in _ip(K:GetChildren()) do
				local Q = P:GetAttribute("realBall")
				if Q ~= _F then
					local R = nil
					if P:IsA("BasePart") then
						R = P
					elseif P:IsA("Model") then
						R = P.PrimaryPart or P:FindFirstChildWhichIsA("BasePart")
					end
					if R then
						local S = (R.Position - J).Magnitude
						if Q == _T then
							if S < M then
								M = S
								L = R
							end
						elseif S < O then
							O = S
							N = R
						end
					end
				end
			end
			return L or N
		end
		local function I(J, K)
			local L = J.Position
			local M = _V3.zero
			local N = _V3.zero
			if q.LastBallPos and q.LastBallTime > 0 then
				local dt = K - q.LastBallTime
				if dt > 1e-4 and dt < 0.3 then
					M = (L - q.LastBallPos) / dt
				end
			end
			if M.Magnitude < 1 and J.AssemblyLinearVelocity.Magnitude > 1 then
				M = J.AssemblyLinearVelocity
			end
			if q.SmoothedVelocity.Magnitude > 2 and M.Magnitude > 2 then
				local O = q.SmoothedVelocity.Unit:Dot(M.Unit)
				if O < 0.20 then
					q.SmoothedVelocity = M
					table.clear(q.History)
				else
					q.SmoothedVelocity = q.SmoothedVelocity:Lerp(M, 0.75)
				end
			else
				q.SmoothedVelocity = M
			end
			local O = q.SmoothedVelocity.Magnitude
			q.LastBallPos = L
			q.LastBallTime = K
			_tin(q.History, { pos = L, time = K })
			while #q.History > 8 do
				_trm(q.History, 1)
			end
			local n = #q.History
			if n >= 3 then
				local P = q.History[n].time - q.History[n - 1].time
				local Q = q.History[n - 1].time - q.History[n - 2].time
				if P > 1e-4 and Q > 1e-4 then
					local v1 = (q.History[n].pos - q.History[n - 1].pos) / P
					local v0 = (q.History[n - 1].pos - q.History[n - 2].pos) / Q
					N = (v1 - v0) / ((P + Q) * 0.5)
				end
			end
			return q.SmoothedVelocity, O, N
		end
		local function J(K, L, M, N, O)
			local P = {}
			local Q = (L - K).Magnitude
			local R = 0
			local p = L
			local v = M
			local S = 0.025
			local T = 28
			_tin(P, p)
			for U = 1, T do
				local t = U * S
				local V = math.exp(-t * 0.40)
				v = v + (N * V) * S
				p = p + v * S
				_tin(P, p)
				local W = K + O * t
				local d = (p - W).Magnitude
				if d < Q then
					Q = d
					R = t
				end
			end
			return R, Q, P
		end
		local function K()
			for _, el in _pr(q.DrawingElements) do
				_pc(function()
					el:Remove()
				end)
			end
			table.clear(q.DrawingElements)
		end
		local function L(M, N, O, P, Q, R)
			if not o.VisualsEnabled or not h or not f then
				K()
				return
			end
			local S = Q and UI.Danger or (P and UI.Warning or UI.AccentCyan)
			local T = _mx(0, #M - 1)
			for i = 1, T do
				local U = "Line_" .. _ts(i)
				local V = q.DrawingElements[U]
				if not V then
					V = Drawing.new("Line")
					V.Thickness = o.VisualThickness
					q.DrawingElements[U] = V
				end
				local W, X = f:WorldToViewportPoint(M[i])
				local Y, Z = f:WorldToViewportPoint(M[i + 1])
				if X and Z then
					V.Visible = _T
					V.Thickness = o.VisualThickness
					V.From = _v2(W.X, W.Y)
					V.To = _v2(Y.X, Y.Y)
					V.Color = S
					V.Transparency = _mc(1.0 - (i / T) * 0.6, 0.4, 1.0)
				else
					V.Visible = _F
				end
			end
			for i = T + 1, 30 do
				local U = "Line_" .. _ts(i)
				local V = q.DrawingElements[U]
				if V then
					V.Visible = _F
				end
			end
			if o.VisualRangeRing then
				local U = q.DrawingElements["RangeRing"]
				if not U then
					U = Drawing.new("Circle")
					U.Thickness = 1.5
					U.NumSides = 36
					U.Filled = _F
					q.DrawingElements["RangeRing"] = U
				end
				local V, W = f:WorldToViewportPoint(N)
				if W then
					local X = N + f.CFrame.RightVector * O
					local Y, Z = f:WorldToViewportPoint(X)
					local aa = Z and (_v2(Y.X, Y.Y) - _v2(V.X, V.Y)).Magnitude or 80
					U.Visible = _T
					U.Position = _v2(V.X, V.Y)
					U.Radius = aa
					U.Color = S
					U.Transparency = Q and 0.85 or 0.45
				else
					U.Visible = _F
				end
			else
				local U = q.DrawingElements["RangeRing"]
				if U then
					U.Visible = _F
				end
			end
			if R and R:IsDescendantOf(c.Workspace) then
				local U = R.Position
				local V, W = f:WorldToViewportPoint(U)
				if o.BallHighlight and W then
					local X = q.DrawingElements["BallCircle"]
					if not X then
						X = Drawing.new("Circle")
						X.Thickness = 2
						X.NumSides = 24
						X.Filled = _F
						q.DrawingElements["BallCircle"] = X
					end
					X.Visible = _T
					X.Position = _v2(V.X, V.Y)
					X.Radius = 14
					X.Color = S
				else
					local X = q.DrawingElements["BallCircle"]
					if X then
						X.Visible = _F
					end
				end
				if o.BallTracers and W then
					local X = q.DrawingElements["BallTracer"]
					if not X then
						X = Drawing.new("Line")
						X.Thickness = 1.5
						q.DrawingElements["BallTracer"] = X
					end
					X.Visible = _T
					X.From = _v2(f.ViewportSize.X / 2, f.ViewportSize.Y)
					X.To = _v2(V.X, V.Y)
					X.Color = S
				else
					local X = q.DrawingElements["BallTracer"]
					if X then
						X.Visible = _F
					end
				end
				if o.BallDistanceTag and W then
					local X = q.DrawingElements["BallText"]
					if not X then
						X = Drawing.new("Text")
						X.Size = 13
						X.Center = _T
						X.Outline = _T
						q.DrawingElements["BallText"] = X
					end
					X.Visible = _T
					X.Position = _v2(V.X, V.Y - 26)
					X.Text = _sf("[%d studs | %d spd]", q.Stats.Distance, q.Stats.Speed)
					X.Color = S
				else
					local X = q.DrawingElements["BallText"]
					if X then
						X.Visible = _F
					end
				end
			else
				local U = q.DrawingElements["BallCircle"]
				if U then
					U.Visible = _F
				end
				local V = q.DrawingElements["BallTracer"]
				if V then
					V.Visible = _F
				end
				local W = q.DrawingElements["BallText"]
				if W then
					W.Visible = _F
				end
			end
			if o.AutoTarget and o.AutoTargetVisual and f then
				local U, V, W = E()
				if U then
					local X, Y = f:WorldToViewportPoint(U.Position + _vn(0, 1.5, 0))
					if Y then
						local Z = q.DrawingElements["TargetLockCircle"]
						if not Z then
							Z = Drawing.new("Circle")
							Z.Thickness = 2.0
							Z.NumSides = 24
							Z.Filled = _F
							q.DrawingElements["TargetLockCircle"] = Z
						end
						Z.Visible = _T
						Z.Position = _v2(X.X, X.Y)
						Z.Radius = W and 18 or 14
						Z.Color = W and _cr(255, 45, 85) or UI.Danger
						Z.Transparency = 0.9
						local aa = q.DrawingElements["TargetLockTag"]
						if not aa then
							aa = Drawing.new("Text")
							aa.Size = 12
							aa.Center = _T
							aa.Outline = _T
							q.DrawingElements["TargetLockTag"] = aa
						end
						aa.Visible = _T
						aa.Position = _v2(X.X, X.Y + 16)
						local ab = W and "[CUSTOM LOCKED: " or "[AUTO TARGET: "
						aa.Text = ab .. (V and V.Name or "OPPONENT") .. "]"
						aa.Color = W and _cr(255, 45, 85) or UI.Danger
					else
						if q.DrawingElements["TargetLockCircle"] then
							q.DrawingElements["TargetLockCircle"].Visible = _F
						end
						if q.DrawingElements["TargetLockTag"] then
							q.DrawingElements["TargetLockTag"].Visible = _F
						end
					end
				else
					if q.DrawingElements["TargetLockCircle"] then
						q.DrawingElements["TargetLockCircle"].Visible = _F
					end
					if q.DrawingElements["TargetLockTag"] then
						q.DrawingElements["TargetLockTag"].Visible = _F
					end
				end
			else
				if q.DrawingElements["TargetLockCircle"] then
					q.DrawingElements["TargetLockCircle"].Visible = _F
				end
				if q.DrawingElements["TargetLockTag"] then
					q.DrawingElements["TargetLockTag"].Visible = _F
				end
			end
		end
		local function M(N, O, P, Q, R)
			if not o.HeadingCheck then
				return _T
			end
			local S = N:GetAttribute("target") or N:GetAttribute("Target")
			if S then
				if S == e.Name or S == _ts(e.UserId) then
					return _T
				else
					return _F
				end
			end
			if Q.Magnitude > 5 then
				local T = (O - P).Unit
				local U = Q.Unit:Dot(T)
				if U > 0.60 then
					return _T
				end
			end
			if o.CurvePrediction and R <= 14.0 then
				return _T
			end
			return _F
		end
		local function N()
			if not o.AutoParry then
				q.Stats.Status = "Disabled"
				K()
				return
			end
			local O = x()
			if not O then
				q.ActiveBall = nil
				q.Stats.Status = "Searching Character..."
				K()
				return
			end
			local P = A()
			q.Stats.InMatch = P
			if not P then
				q.ActiveBall = nil
				q.Stats.Status = "Lobby Mode (Dormant)"
				q.Stats.BallName = "Lobby"
				K()
				return
			end
			local Q = q.ActiveBall
			if not Q or not Q:IsDescendantOf(c.Workspace) then
				Q = H()
				q.ActiveBall = Q
				q.LastBallPos = nil
				q.LastBallTime = 0
				q.LastDistance = math.huge
				q.WasMovingAway = _F
				q.SmoothedVelocity = _V3.zero
				table.clear(q.History)
				if not Q then
					q.Stats.BallName = "Awaiting Ball in workspace.Balls"
					q.Stats.Distance = 0
					q.Stats.Speed = 0
					q.Stats.ETA = 0
					q.Stats.TargetingYou = _F
					q.Stats.Status = "Waiting for Round"
					K()
					return
				end
			end
			q.Stats.BallName = Q.Name .. " (" .. Q.ClassName .. ")"
			local R = os.clock()
			local S = O.Position
			local T = O.AssemblyLinearVelocity
			local U = Q.Position
			local V = (U - S).Magnitude
			local W = Q:GetAttribute("target") or Q:GetAttribute("Target")
			local X = (W == e.Name or W == _ts(e.UserId))
			if W ~= q.LastTargetAttribute then
				q.LastTargetAttribute = W
				if X then
					q.HasParriedCurrentFlight = _F
					q.WasMovingAway = _F
					if o.DirectionResetGuard then
						q.LastParryTime = 0
					end
					if V <= 9.0 then
						G(_T)
						return
					end
				else
					q.HasParriedCurrentFlight = _F
				end
			end
			if Q:GetAttribute("IsInTimeHoleAOE") == _T then
				q.Stats.Distance = _mf(V)
				q.Stats.Speed = 0
				q.Stats.ETA = 0
				q.Stats.Status = "Time Hole Hold (Dormant)"
				L({}, S, 20, _F, _F, Q)
				return
			end
			local Y, Z, aa = I(Q, R)
			local ab, ac, ad = J(S, U, Y, aa, T)
			if Z < 4.0 then
				q.Stats.Distance = _mf(V)
				q.Stats.Speed = _mf(Z)
				q.Stats.ETA = 0
				q.Stats.TargetingYou = _F
				q.Stats.Status = "Ball Static"
				L(ad, S, 20, _F, _F, Q)
				return
			end
			local ae = _F
			if q.LastDistance < math.huge then
				local af = V - q.LastDistance
				if af > 0.08 then
					q.WasMovingAway = _T
					q.HasParriedCurrentFlight = _F
				elseif af < -0.04 then
					ae = _T
					if q.WasMovingAway then
						q.HasParriedCurrentFlight = _F
						if o.DirectionResetGuard then
							q.LastParryTime = 0
						end
						q.WasMovingAway = _F
					end
				end
			end
			q.LastDistance = V
			local af = (S - U).Unit
			local ag = Y:Dot(af)
			local ah = T:Dot(af)
			local ai = _mx(0.1, ag - ah)
			local aj = _mx(0, V - o.ParryHitboxRadius)
			local ak = aj / ai
			local al = M(Q, S, U, Y, ac)
			local am = B()
			local an = _mc(am * o.PingMultiplier, 0.015, 0.120)
			local ao = 0
			if ai > 60.0 then
				ao = _mn(0.090, (ai - 60.0) * o.FastBallLeadFactor)
			end
			local ap = _mx(0.06, o.BaseReactionWindow + o.TimingOffset + an + ao)
			q.Stats.Distance = _mf(V)
			q.Stats.Speed = _mf(Z)
			q.Stats.ETA = _tn(_sf("%.3f", ak)) or 0
			q.Stats.TriggerWindow = _tn(_sf("%.3f", ap)) or 0.14
			q.Stats.TargetingYou = al
			if o.AutoFaceBall and ae and al then
				local aq = _vn(U.X, S.Y, U.Z)
				O.CFrame = _CF.lookAt(S, aq)
			end
			local aq = _mc(ai * ap + o.ParryHitboxRadius, 8.0, 75.0)
			local ar = o.ClashMode and (V <= o.ClashDistance or (V <= 32.0 and ai >= 35.0))
			local as = not q.HasParriedCurrentFlight or (R - q.LastDeflectionTick > 0.35)
			if not al or (not ae and V > 10.0) or not as then
				q.Stats.Status = not al and "Ball Heading to Other Player"
					or (not as and "Shield Active (Awaiting Contact)" or "Ball Moving Away")
				L(ad, S, aq, _F, _F, Q)
				return
			end
			local at = _F
			local au = ak
			if o.CurvePrediction and ab > 0 and ac <= (o.ParryHitboxRadius + 2.5) and ab < ak then
				au = ab
			end
			if V <= 9.0 and ae then
				at = _T
			elseif au <= ap then
				at = _T
			elseif V <= (o.ParryHitboxRadius + 1.2) and ae then
				at = _T
			end
			L(ad, S, aq, al, at, Q)
			if at then
				if
					o.AutoAbility
					and not q.AbilityOnCooldown
					and (ar or V <= 18.0)
					and (R - q.LastAbilityTime) > 1.0
				then
					q.LastAbilityTime = R
					_pc(function()
						local kp = (getgenv and getgenv().keypress) or keypress or key_press
						local kr = (getgenv and getgenv().keyrelease) or keyrelease or key_release
						if type(kp) == "function" and type(kr) == "function" then
							kp(0x51)
							task.defer(function()
								_pc(kr, 0x51)
							end)
						end
					end)
				end
				G(ar)
			else
				q.Stats.Status = _sf("Approaching (Dist: %d, Spd: %d, ETA: %.2fs, Lead: %.3fs)", _mf(V), _mf(Z), au, ap)
			end
		end
		local function O(P, Q, R, S)
			_tin(q.SearchFeatures, { name = P, tab = Q, section = R, container = S })
		end
		local function P(Q, R, S)
			local T = S or UI.TextSub
			local U = _iw("Frame")
			U.Size = _un(1, 0, 0, 22)
			U.BackgroundTransparency = 1
			U.BorderSizePixel = 0
			U.Parent = Q
			local V = _iw("TextLabel")
			V.Size = _un(1, -8, 1, 0)
			V.Position = _un(0, 4, 0, 0)
			V.BackgroundTransparency = 1
			V.Text = R:upper()
			V.TextColor3 = T
			V.Font = UI.Font
			V.TextSize = 10.5
			V.TextXAlignment = Enum.TextXAlignment.Left
			V.Parent = U
			return U
		end
		local function Q(R, S, T, U, V, W)
			local X = _iw("Frame")
			X.Size = _un(1, 0, 0, 32)
			X.BackgroundColor3 = UI.Card
			X.BackgroundTransparency = 0.5
			X.BorderSizePixel = 0
			X.Parent = R
			_iw("UICorner", X).CornerRadius = UDim.new(0, UI.CardRadius)
			local Y = _iw("UIStroke", X)
			Y.Color = UI.StrokeDim
			Y.Thickness = 0.9
			local Z = _iw("TextButton")
			Z.Size = _un(0, 16, 0, 16)
			Z.Position = _un(0, 10, 0.5, -8)
			Z.BackgroundColor3 = T and UI.Text or UI.Elevated
			Z.BackgroundTransparency = T and 0 or 0.6
			Z.Text = ""
			Z.AutoButtonColor = _F
			Z.Parent = X
			_iw("UICorner", Z).CornerRadius = UDim.new(0, 4)
			local aa = _iw("UIStroke", Z)
			aa.Color = T and UI.Text or UI.Stroke
			aa.Thickness = 0.8
			local ab = _iw("ImageLabel")
			ab.Size = _un(0, 12, 0, 12)
			ab.Position = _un(0.5, -6, 0.5, -6)
			ab.BackgroundTransparency = 1
			ab.Image = "rbxassetid://7733715400"
			ab.ImageColor3 = _cr(15, 16, 21)
			ab.ScaleType = Enum.ScaleType.Fit
			ab.Visible = T
			ab.Parent = Z
			local ac = _iw("TextLabel")
			ac.Size = _un(1, -50, 1, 0)
			ac.Position = _un(0, 34, 0, 0)
			ac.BackgroundTransparency = 1
			ac.Text = S
			ac.TextColor3 = UI.Text
			ac.Font = UI.Font
			ac.TextSize = 12
			ac.TextXAlignment = Enum.TextXAlignment.Left
			ac.Parent = X
			local ad = T
			local function ae()
				ad = not ad
				c.TweenService
					:Create(
						Z,
						_tw(0.15),
						{ BackgroundColor3 = ad and UI.Text or UI.Elevated, BackgroundTransparency = ad and 0 or 0.6 }
					)
					:Play()
				ab.Visible = ad
				c.TweenService:Create(aa, _tw(0.15), { Color = ad and UI.Text or UI.Stroke }):Play()
				_pc(U, ad)
			end
			Z.MouseButton1Click:Connect(ae)
			local af = _iw("TextButton")
			af.Size = _un(1, 0, 1, 0)
			af.BackgroundTransparency = 1
			af.Text = ""
			af.Parent = X
			af.MouseButton1Click:Connect(ae)
			X.MouseEnter:Connect(function()
				c.TweenService:Create(Y, _tw(0.15), { Color = UI.Stroke, Thickness = 1.0 }):Play()
				c.TweenService:Create(X, _tw(0.15), { BackgroundTransparency = 0.3 }):Play()
			end)
			X.MouseLeave:Connect(function()
				c.TweenService:Create(Y, _tw(0.15), { Color = UI.StrokeDim, Thickness = 0.9 }):Play()
				c.TweenService:Create(X, _tw(0.15), { BackgroundTransparency = 0.5 }):Play()
			end)
			if V and W then
				O(S, V, W, X)
			end
			return X
		end
		local function R(S, T, U, V, W, X, Y, Z, aa, ab)
			local ac = Y or 1
			local ad = Z or ""
			local ae = _iw("Frame")
			ae.Size = _un(1, 0, 0, 38)
			ae.BackgroundColor3 = UI.Card
			ae.BackgroundTransparency = 0.5
			ae.BorderSizePixel = 0
			ae.Parent = S
			_iw("UICorner", ae).CornerRadius = UDim.new(0, UI.CardRadius)
			local af = _iw("UIStroke", ae)
			af.Color = UI.StrokeDim
			af.Thickness = 0.9
			local ag = _iw("TextLabel")
			ag.Size = _un(0.6, 0, 0, 18)
			ag.Position = _un(0, 10, 0, 4)
			ag.BackgroundTransparency = 1
			ag.Text = T
			ag.TextColor3 = UI.Text
			ag.Font = UI.Font
			ag.TextSize = 12
			ag.TextXAlignment = Enum.TextXAlignment.Left
			ag.Parent = ae
			local function ah(v)
				if ac < 0.001 then
					return _sf("%.4f%s", v, ad)
				elseif ac < 0.01 then
					return _sf("%.3f%s", v, ad)
				elseif ac < 0.1 then
					return _sf("%.2f%s", v, ad)
				end
				return _ts(math.round(v * 100) / 100) .. ad
			end
			local ai = _iw("TextLabel")
			ai.Size = _un(0, 120, 0, 18)
			ai.Position = _un(1, -130, 0, 4)
			ai.BackgroundTransparency = 1
			ai.Text = ah(W)
			ai.TextColor3 = UI.TextSub
			ai.Font = UI.Font
			ai.TextSize = 11
			ai.TextXAlignment = Enum.TextXAlignment.Right
			ai.Parent = ae
			local aj = _iw("TextButton")
			aj.Size = _un(1, -20, 0, 3)
			aj.Position = _un(0, 10, 0, 26)
			aj.BackgroundColor3 = _cr(32, 34, 43)
			aj.BorderSizePixel = 0
			aj.Text = ""
			aj.AutoButtonColor = _F
			aj.Parent = ae
			_iw("UICorner", aj).CornerRadius = UDim.new(1, 0)
			local ak = _iw("Frame")
			local al = _mc((W - U) / (V - U), 0, 1)
			ak.Size = _un(al, 0, 1, 0)
			ak.BackgroundColor3 = UI.Text
			ak.BorderSizePixel = 0
			ak.Parent = aj
			_iw("UICorner", ak).CornerRadius = UDim.new(1, 0)
			local am = _iw("Frame")
			am.Size = _un(0, 9, 0, 9)
			am.Position = _un(al, -4, 0.5, -4)
			am.BackgroundColor3 = _cr(255, 255, 255)
			am.BorderSizePixel = 0
			am.Parent = aj
			_iw("UICorner", am).CornerRadius = UDim.new(1, 0)
			local an = _F
			local function ao(ap)
				local aq = _mc((ap.X - aj.AbsolutePosition.X) / aj.AbsoluteSize.X, 0, 1)
				local ar = U + (V - U) * aq
				local as = math.round(ar / ac) * ac
				as = _mc(as, U, V)
				local at = (as - U) / (V - U)
				ak.Size = _un(at, 0, 1, 0)
				am.Position = _un(at, -4, 0.5, -4)
				ai.Text = ah(as)
				_pc(X, as)
			end
			aj.InputBegan:Connect(function(ap)
				if
					ap.UserInputType == Enum.UserInputType.MouseButton1
					or ap.UserInputType == Enum.UserInputType.Touch
				then
					an = _T
					ao(ap.Position)
				end
			end)
			c.UserInputService.InputChanged:Connect(function(ap)
				if
					an
					and (
						ap.UserInputType == Enum.UserInputType.MouseMovement
						or ap.UserInputType == Enum.UserInputType.Touch
					)
				then
					ao(ap.Position)
				end
			end)
			c.UserInputService.InputEnded:Connect(function(ap)
				if
					ap.UserInputType == Enum.UserInputType.MouseButton1
					or ap.UserInputType == Enum.UserInputType.Touch
				then
					an = _F
				end
			end)
			ae.MouseEnter:Connect(function()
				c.TweenService:Create(af, _tw(0.15), { Color = UI.Stroke, Thickness = 1.0 }):Play()
				c.TweenService:Create(ae, _tw(0.15), { BackgroundTransparency = 0.3 }):Play()
			end)
			ae.MouseLeave:Connect(function()
				c.TweenService:Create(af, _tw(0.15), { Color = UI.StrokeDim, Thickness = 0.9 }):Play()
				c.TweenService:Create(ae, _tw(0.15), { BackgroundTransparency = 0.5 }):Play()
			end)
			if aa and ab then
				O(T, aa, ab, ae)
			end
			return ae
		end
		local function S(T, U, V, W, X, Y)
			local Z = _iw("Frame")
			Z.Size = _un(1, 0, 0, 32)
			Z.BackgroundColor3 = UI.Card
			Z.BackgroundTransparency = 0.5
			Z.BorderSizePixel = 0
			Z.Parent = T
			_iw("UICorner", Z).CornerRadius = UDim.new(0, UI.CardRadius)
			local aa = _iw("UIStroke", Z)
			aa.Color = UI.StrokeDim
			aa.Thickness = 0.9
			local ab = _iw("TextLabel")
			ab.Size = _un(1, -110, 1, 0)
			ab.Position = _un(0, 10, 0, 0)
			ab.BackgroundTransparency = 1
			ab.Text = U
			ab.TextColor3 = UI.Text
			ab.Font = UI.Font
			ab.TextSize = 12
			ab.TextXAlignment = Enum.TextXAlignment.Left
			ab.Parent = Z
			local ac = _iw("Frame")
			ac.Size = _un(0, 90, 0, 20)
			ac.Position = _un(1, -98, 0.5, -10)
			ac.BackgroundColor3 = UI.Elevated
			ac.BorderSizePixel = 0
			ac.Parent = Z
			_iw("UICorner", ac).CornerRadius = UDim.new(0, 5)
			local ad = _iw("UIStroke", ac)
			ad.Color = UI.Stroke
			ad.Thickness = 0.8
			local ae = _iw("TextButton")
			ae.Size = _un(1, 0, 1, 0)
			ae.BackgroundTransparency = 1
			ae.Text = (V or "TRIGGER"):upper()
			ae.TextColor3 = UI.Text
			ae.Font = UI.Font
			ae.TextSize = 10.5
			ae.AutoButtonColor = _F
			ae.Parent = ac
			ae.MouseEnter:Connect(function()
				c.TweenService:Create(ac, _tw(0.15), { BackgroundColor3 = _cr(34, 36, 46) }):Play()
			end)
			ae.MouseLeave:Connect(function()
				c.TweenService:Create(ac, _tw(0.15), { BackgroundColor3 = UI.Elevated }):Play()
			end)
			ae.MouseButton1Click:Connect(W)
			Z.MouseEnter:Connect(function()
				c.TweenService:Create(aa, _tw(0.15), { Color = UI.Stroke, Thickness = 1.0 }):Play()
				c.TweenService:Create(Z, _tw(0.15), { BackgroundTransparency = 0.3 }):Play()
			end)
			Z.MouseLeave:Connect(function()
				c.TweenService:Create(aa, _tw(0.15), { Color = UI.StrokeDim, Thickness = 0.9 }):Play()
				c.TweenService:Create(Z, _tw(0.15), { BackgroundTransparency = 0.5 }):Play()
			end)
			if X and Y then
				O(U, X, Y, Z)
			end
			return Z
		end
		local function T(U, V, W, X, Y, Z, aa, ab)
			local ac = X or W
			local ad = _iw("Frame")
			ad.Size = _un(1, 0, 0, 0)
			ad.BackgroundTransparency = 1
			ad.AutomaticSize = Enum.AutomaticSize.Y
			ad.BorderSizePixel = 0
			ad.Parent = (_tf(U) == "Instance") and U or nil
			local ae = _iw("UIListLayout")
			ae.SortOrder = Enum.SortOrder.LayoutOrder
			ae.Padding = UDim.new(0, 3)
			ae.Parent = ad
			local af = _iw("TextButton")
			af.Size = _un(1, 0, 0, 32)
			af.BackgroundColor3 = UI.Card
			af.BackgroundTransparency = 0.5
			af.BorderSizePixel = 0
			af.Text = ""
			af.AutoButtonColor = _F
			af.LayoutOrder = 1
			af.Parent = ad
			_iw("UICorner", af).CornerRadius = UDim.new(0, UI.CardRadius)
			local ag = _iw("UIStroke", af)
			ag.Color = UI.StrokeDim
			ag.Thickness = 0.9
			local ah = _iw("TextLabel")
			ah.Size = _un(1, -155, 1, 0)
			ah.Position = _un(0, 10, 0, 0)
			ah.BackgroundTransparency = 1
			ah.Text = V
			ah.TextColor3 = UI.Text
			ah.Font = UI.Font
			ah.TextSize = 12
			ah.TextXAlignment = Enum.TextXAlignment.Left
			ah.Parent = af
			local ai = _iw("Frame")
			ai.Size = _un(0, 130, 0, 22)
			ai.Position = _un(1, -138, 0.5, -11)
			ai.BackgroundColor3 = UI.Elevated
			ai.BorderSizePixel = 0
			ai.Parent = af
			_iw("UICorner", ai).CornerRadius = UDim.new(0, 5)
			local aj = _iw("UIStroke", ai)
			aj.Color = UI.Stroke
			aj.Thickness = 0.8
			local ak = _iw("TextLabel")
			ak.Size = _un(1, -22, 1, 0)
			ak.Position = _un(0, 8, 0, 0)
			ak.BackgroundTransparency = 1
			ak.Text = _ts(Y)
			ak.TextColor3 = _cr(240, 242, 250)
			ak.Font = UI.Font
			ak.TextSize = 11
			ak.TextXAlignment = Enum.TextXAlignment.Left
			ak.TextTruncate = Enum.TextTruncate.AtEnd
			ak.Parent = ai
			local al = _iw("ImageLabel")
			al.Size = _un(0, 14, 0, 14)
			al.Position = _un(1, -18, 0.5, -7)
			al.BackgroundTransparency = 1
			al.Image = "rbxassetid://7733717447"
			al.ImageColor3 = UI.TextSub
			al.ScaleType = Enum.ScaleType.Fit
			al.Parent = ai
			local am = _iw("Frame")
			am.Name = "DropdownMenu"
			am.Size = _un(1, 0, 0, 0)
			am.BackgroundColor3 = _cr(15, 16, 21)
			am.BackgroundTransparency = 0.15
			am.BorderSizePixel = 0
			am.ClipsDescendants = _T
			am.Visible = _F
			am.AutomaticSize = Enum.AutomaticSize.Y
			am.LayoutOrder = 2
			am.Parent = ad
			_iw("UICorner", am).CornerRadius = UDim.new(0, UI.CardRadius)
			local an = _iw("UIStroke", am)
			an.Color = UI.Stroke
			an.Thickness = 0.9
			local ao = _iw("UIListLayout")
			ao.SortOrder = Enum.SortOrder.LayoutOrder
			ao.Padding = UDim.new(0, 2)
			ao.Parent = am
			local ap = _iw("UIPadding", am)
			ap.PaddingTop = UDim.new(0, 4)
			ap.PaddingBottom = UDim.new(0, 4)
			ap.PaddingLeft = UDim.new(0, 4)
			ap.PaddingRight = UDim.new(0, 4)
			local aq = _F
			local ar = Y
			local function as(at)
				aq = (at ~= nil) and at or not aq
				am.Visible = aq
				c.TweenService:Create(al, _tw(0.15), { Rotation = aq and 180 or 0 }):Play()
				c.TweenService:Create(aj, _tw(0.15), { Color = aq and UI.Accent or UI.Stroke }):Play()
			end
			local function at()
				for _, au in _ip(am:GetChildren()) do
					if au:IsA("TextButton") then
						au:Destroy()
					end
				end
				for i, au in _ip(W) do
					local av = ac[i]
					local aw = (av == ar)
					local ax = _iw("TextButton")
					ax.Size = _un(1, 0, 0, 26)
					ax.BackgroundColor3 = aw and _cr(28, 30, 40) or _cr(15, 16, 21)
					ax.BackgroundTransparency = aw and 0 or 1
					ax.BorderSizePixel = 0
					ax.Text = ""
					ax.AutoButtonColor = _F
					ax.Parent = am
					_iw("UICorner", ax).CornerRadius = UDim.new(0, 5)
					local ay = _iw("TextLabel")
					ay.Size = _un(1, -26, 1, 0)
					ay.Position = _un(0, 8, 0, 0)
					ay.BackgroundTransparency = 1
					ay.Text = _ts(au)
					ay.TextColor3 = aw and _cr(255, 255, 255) or _cr(160, 165, 180)
					ay.Font = UI.Font
					ay.TextSize = 11.5
					ay.TextXAlignment = Enum.TextXAlignment.Left
					ay.Parent = ax
					local az = _iw("ImageLabel")
					az.Size = _un(0, 14, 0, 14)
					az.Position = _un(1, -20, 0.5, -7)
					az.BackgroundTransparency = 1
					az.Image = "rbxassetid://7733715400"
					az.ImageColor3 = _cr(255, 255, 255)
					az.ScaleType = Enum.ScaleType.Fit
					az.Visible = aw
					az.Parent = ax
					ax.MouseButton1Click:Connect(function()
						ar = av
						ak.Text = _ts(au)
						as(_F)
						at()
						_pc(Z, av)
					end)
					if aw then
						ak.Text = _ts(au)
					end
				end
			end
			af.MouseButton1Click:Connect(function()
				as()
			end)
			at()
			if aa and ab then
				O(V, aa, ab, ad)
			end
			return ad
		end
		local function U(V, W, X, Y, Z, aa, ab)
			local ac = _iw("Frame")
			ac.Size = _un(1, 0, 0, 32)
			ac.BackgroundColor3 = UI.Card
			ac.BackgroundTransparency = 0.5
			ac.BorderSizePixel = 0
			ac.Parent = V
			_iw("UICorner", ac).CornerRadius = UDim.new(0, UI.CardRadius)
			local ad = _iw("UIStroke", ac)
			ad.Color = UI.StrokeDim
			ad.Thickness = 0.9
			local ae = _iw("TextLabel")
			ae.Size = _un(0.48, -10, 1, 0)
			ae.Position = _un(0, 10, 0, 0)
			ae.BackgroundTransparency = 1
			ae.Text = W
			ae.TextColor3 = UI.Text
			ae.Font = UI.Font
			ae.TextSize = 12
			ae.TextXAlignment = Enum.TextXAlignment.Left
			ae.Parent = ac
			local af = _iw("Frame")
			af.Size = _un(0.50, 0, 0, 22)
			af.Position = _un(1, -8, 0.5, 0)
			af.AnchorPoint = _v2(1, 0.5)
			af.BackgroundColor3 = UI.Elevated
			af.BorderSizePixel = 0
			af.Parent = ac
			_iw("UICorner", af).CornerRadius = UDim.new(0, 5)
			local ag = _iw("UIStroke", af)
			ag.Color = UI.Stroke
			ag.Thickness = 0.8
			local ah = _iw("TextBox")
			ah.Size = _un(1, -12, 1, 0)
			ah.Position = _un(0, 6, 0, 0)
			ah.BackgroundTransparency = 1
			ah.Text = X or ""
			ah.PlaceholderText = Y or "Player name..."
			ah.PlaceholderColor3 = UI.Muted
			ah.TextColor3 = UI.Text
			ah.Font = UI.Font
			ah.TextSize = 11.5
			ah.TextXAlignment = Enum.TextXAlignment.Left
			ah.ClearTextOnFocus = _F
			ah.Parent = af
			ah.FocusLost:Connect(function(ai)
				_pc(Z, ah.Text)
			end)
			ac.MouseEnter:Connect(function()
				c.TweenService:Create(ad, _tw(0.15), { Color = UI.Stroke, Thickness = 1.0 }):Play()
				c.TweenService:Create(ac, _tw(0.15), { BackgroundTransparency = 0.3 }):Play()
			end)
			ac.MouseLeave:Connect(function()
				c.TweenService:Create(ad, _tw(0.15), { Color = UI.StrokeDim, Thickness = 0.9 }):Play()
				c.TweenService:Create(ac, _tw(0.15), { BackgroundTransparency = 0.5 }):Play()
			end)
			if aa and ab then
				O(W, aa, ab, ac)
			end
			return ac, ah
		end
		local function V(W)
			q.ActiveTab = W
			if q.SearchContainer then
				q.SearchContainer.Visible = _F
			end
			for X, Y in _pr(q.TabContainers) do
				Y.Visible = (X == W)
			end
			for X, Y in _pr(q.TabButtons) do
				local Z = Y:FindFirstChild("ActiveIndicator")
				local aa = Y:FindFirstChild("Icon")
				if X == W then
					c.TweenService
						:Create(Y, _tw(0.18), { BackgroundTransparency = 0.1, BackgroundColor3 = _cr(18, 20, 26) })
						:Play()
					if Z then
						Z.BackgroundTransparency = 0
						c.TweenService:Create(Z, _tw(0.18), { Size = _un(0, 3, 0.7, 0) }):Play()
					end
					if aa then
						aa.ImageTransparency = 0
					end
				else
					c.TweenService
						:Create(Y, _tw(0.18), { BackgroundTransparency = 1, BackgroundColor3 = _cr(15, 16, 21) })
						:Play()
					if Z then
						Z.BackgroundTransparency = 1
						c.TweenService:Create(Z, _tw(0.18), { Size = _un(0, 0, 0.7, 0) }):Play()
					end
					if aa then
						aa.ImageTransparency = 0.35
					end
				end
			end
		end
		local function W(X)
			if not q.MainFrame then
				return
			end
			local Y = (X ~= nil) and X or not q.MainFrame.Visible
			q.IsMenuOpen = Y
			if Y then
				q.MainFrame.Visible = _T
				c.TweenService
					:Create(
						q.MainFrame,
						_tw(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
						{
							Size = _un(0, UI.MainW, 0, UI.MainH),
							Position = _un(0.5, -UI.MainW / 2, 0.5, -UI.MainH / 2),
							BackgroundTransparency = 0.02,
						}
					)
					:Play()
			else
				local tw = c.TweenService:Create(
					q.MainFrame,
					_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{
						Size = _un(0, UI.MainW * 0.85, 0, UI.MainH * 0.85),
						Position = _un(0.5, -(UI.MainW * 0.85) / 2, 0.5, -(UI.MainH * 0.85) / 2),
						BackgroundTransparency = 1,
					}
				)
				tw:Play()
				tw.Completed:Connect(function()
					if not q.IsMenuOpen then
						q.MainFrame.Visible = _F
					end
				end)
			end
		end
		local function X(Y)
			local t = l[Y]
			if not t then
				return
			end
			m = Y
			UI.Bg = t.Bg
			UI.Sidebar = t.Sidebar
			UI.Card = t.Card
			UI.CardHover = t.CardHover
			UI.Elevated = t.Elevated
			UI.Stroke = t.Stroke
			UI.StrokeDim = t.StrokeDim
			UI.Accent = t.Accent
			UI.AccentCyan = t.AccentCyan
			if q.MainFrame then
				q.MainFrame.BackgroundColor3 = UI.Bg
				local Z = q.MainFrame:FindFirstChildOfClass("UIStroke")
				if Z then
					Z.Color = UI.Stroke
				end
			end
		end
		local function Y(Z)
			o.ActivePreset = Z
			if Z == "Legit" then
				o.AutoParry = _T
				o.ClashMode = _T
				o.AutoTarget = _T
				o.AutoTargetMode = "Cursor"
				o.AutoTargetSilent = _T
				o.UseCooldown = _F
				o.FrameDebounce = 0.014
				o.ClashDebounce = 0.008
				o.ClashDistance = 24.0
				o.BaseReactionWindow = 0.12
				o.ParryHitboxRadius = 4.0
				o.FastBallLeadFactor = 0.0005
				o.HeadingCheck = _T
				o.CurvePrediction = _T
				o.AutoFaceBall = _F
			elseif Z == "Competitive" then
				o.AutoParry = _T
				o.ClashMode = _T
				o.AutoTarget = _T
				o.AutoTargetMode = "Closest"
				o.AutoTargetSilent = _T
				o.UseCooldown = _F
				o.FrameDebounce = 0.010
				o.ClashDebounce = 0.003
				o.ClashDistance = 28.0
				o.BaseReactionWindow = 0.14
				o.ParryHitboxRadius = 4.5
				o.FastBallLeadFactor = 0.0006
				o.HeadingCheck = _T
				o.CurvePrediction = _T
				o.AutoFaceBall = _F
			elseif Z == "Clasher" or Z == "Blatant" then
				o.AutoParry = _T
				o.ClashMode = _T
				o.AutoTarget = _T
				o.AutoTargetMode = "Closest"
				o.AutoTargetSilent = _T
				o.UseCooldown = _F
				o.FrameDebounce = 0.004
				o.ClashDebounce = 0.001
				o.ClashDistance = 32.0
				o.BaseReactionWindow = 0.17
				o.ParryHitboxRadius = 5.5
				o.FastBallLeadFactor = 0.0009
				o.HeadingCheck = _T
				o.CurvePrediction = _T
				o.AutoFaceBall = _T
			end
		end
		local function Z()
			local aa = w()
			if not aa then
				return nil
			end
			local ab = aa:FindFirstChild(r)
			if ab then
				ab:Destroy()
			end
			local ac = _iw("ScreenGui")
			ac.Enabled = _F
			ac.Name = r
			ac.ResetOnSpawn = _F
			ac.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			ac.DisplayOrder = 99999
			local ad = _iw("Frame")
			ad.Name = "MainFrame"
			ad.Size = _un(0, UI.MainW, 0, UI.MainH)
			ad.Position = _un(0.5, -UI.MainW / 2, 0.5, -UI.MainH / 2)
			ad.BackgroundColor3 = UI.Bg
			ad.BackgroundTransparency = 0.02
			ad.BorderSizePixel = 0
			ad.ClipsDescendants = _T
			ad.Active = _T
			ad.Visible = _T
			ad.Parent = ac
			q.MainFrame = ad
			_iw("UICorner", ad).CornerRadius = UDim.new(0, UI.Radius)
			local ae = _iw("UIStroke", ad)
			ae.Thickness = 1.0
			ae.Color = UI.Stroke
			local af = _iw("Frame")
			af.Size = _un(1, 0, 0, UI.TitleH)
			af.BackgroundColor3 = UI.Sidebar
			af.BackgroundTransparency = 0.05
			af.BorderSizePixel = 0
			af.Parent = ad
			local ag = _iw("Frame")
			ag.Size = _un(1, 0, 0, 1)
			ag.Position = _un(0, 0, 1, -1)
			ag.BackgroundColor3 = UI.StrokeDim
			ag.BorderSizePixel = 0
			ag.Parent = af
			local ah = _iw("TextLabel")
			ah.Name = "TitleLogo"
			ah.Size = _un(0, 180, 1, 0)
			ah.Position = _un(0, 16, 0, 0)
			ah.BackgroundTransparency = 1
			ah.RichText = _T
			ah.Text = "<b>KATALYST</b>  <font color='#7b7e8c'><font size='10'>v1.0.0</font></font>"
			ah.TextColor3 = UI.Text
			ah.Font = UI.Font
			ah.TextSize = 13.5
			ah.TextXAlignment = Enum.TextXAlignment.Left
			ah.Parent = af
			local ai = _iw("TextButton")
			ai.Size = _un(0, 24, 0, 24)
			ai.Position = _un(1, -54, 0.5, -12)
			ai.BackgroundTransparency = 1
			ai.Text = "—"
			ai.TextColor3 = UI.TextSub
			ai.Font = UI.Font
			ai.TextSize = 14
			ai.AutoButtonColor = _F
			ai.Parent = af
			ai.MouseButton1Click:Connect(function()
				W(_F)
			end)
			local aj = _iw("ImageButton")
			aj.Size = _un(0, 20, 0, 20)
			aj.Position = _un(1, -24, 0.5, -10)
			aj.BackgroundTransparency = 1
			aj.Image = "rbxassetid://7743878857"
			aj.ImageColor3 = UI.TextSub
			aj.ScaleType = Enum.ScaleType.Fit
			aj.AutoButtonColor = _F
			aj.Parent = af
			aj.MouseButton1Click:Connect(function()
				W(_F)
			end)
			local ak = _iw("Frame")
			ak.Name = "TitleSearchBar"
			ak.Size = _un(0, 210, 0, 24)
			ak.Position = _un(1, -66, 0.5, 0)
			ak.AnchorPoint = _v2(1, 0.5)
			ak.BackgroundColor3 = UI.Card
			ak.BackgroundTransparency = 0.45
			ak.BorderSizePixel = 0
			ak.Active = _T
			ak.Parent = af
			_iw("UICorner", ak).CornerRadius = UDim.new(0, 6)
			local al = _iw("UIStroke", ak)
			al.Color = UI.StrokeDim
			al.Thickness = 0.85
			local am = _iw("ImageLabel")
			am.Name = "SearchIcon"
			am.Size = _un(0, 13, 0, 13)
			am.Position = _un(0, 7, 0.5, -6.5)
			am.BackgroundTransparency = 1
			am.Image = "rbxassetid://7733954760"
			am.ImageColor3 = UI.TextSub
			am.ImageTransparency = 0.3
			am.ScaleType = Enum.ScaleType.Fit
			am.Parent = ak
			local an = _iw("TextBox")
			an.Name = "SearchBox"
			an.Size = _un(1, -44, 1, 0)
			an.Position = _un(0, 24, 0, 0)
			an.BackgroundTransparency = 1
			an.Text = ""
			an.PlaceholderText = "Search... (Ctrl+F)"
			an.PlaceholderColor3 = UI.Muted
			an.TextColor3 = UI.Text
			an.Font = UI.Font
			an.TextSize = 11
			an.TextXAlignment = Enum.TextXAlignment.Left
			an.ClearTextOnFocus = _F
			an.Active = _T
			an.Parent = ak
			q.SearchBox = an
			local ao = _iw("TextButton")
			ao.Name = "ClearSearchBtn"
			ao.Size = _un(0, 16, 0, 16)
			ao.Position = _un(1, -19, 0.5, -8)
			ao.BackgroundTransparency = 1
			ao.Text = "×"
			ao.TextColor3 = UI.TextSub
			ao.Font = UI.Font
			ao.TextSize = 14
			ao.AutoButtonColor = _F
			ao.Visible = _F
			ao.Parent = ak
			q.ClearSearchBtn = ao
			ao.MouseButton1Click:Connect(function()
				an.Text = ""
				an:ReleaseFocus()
				ao.Visible = _F
				if q.SearchContainer then
					q.SearchContainer.Visible = _F
				end
				if q.TabContainers[q.ActiveTab] then
					q.TabContainers[q.ActiveTab].Visible = _T
				end
			end)
			local ap, aq, ar = _F, nil, nil
			af.InputBegan:Connect(function(as)
				if
					as.UserInputType == Enum.UserInputType.MouseButton1
					or as.UserInputType == Enum.UserInputType.Touch
				then
					ap = _T
					aq = as.Position
					ar = ad.Position
				end
			end)
			c.UserInputService.InputChanged:Connect(function(as)
				if
					ap
					and (
						as.UserInputType == Enum.UserInputType.MouseMovement
						or as.UserInputType == Enum.UserInputType.Touch
					)
				then
					local at = as.Position - aq
					ad.Position = _un(ar.X.Scale, ar.X.Offset + at.X, ar.Y.Scale, ar.Y.Offset + at.Y)
				end
			end)
			c.UserInputService.InputEnded:Connect(function(as)
				if
					as.UserInputType == Enum.UserInputType.MouseButton1
					or as.UserInputType == Enum.UserInputType.Touch
				then
					ap = _F
				end
			end)
			local as = 50
			local at = _iw("Frame")
			at.Name = "Sidebar"
			at.Size = _un(0, as, 1, -UI.TitleH)
			at.Position = _un(0, 0, 0, UI.TitleH)
			at.BackgroundColor3 = UI.Sidebar
			at.BackgroundTransparency = 0.05
			at.BorderSizePixel = 0
			at.ClipsDescendants = _T
			at.Parent = ad
			local au = _iw("Frame")
			au.Size = _un(0, 1, 1, 0)
			au.Position = _un(1, -1, 0, 0)
			au.BackgroundColor3 = UI.StrokeDim
			au.BorderSizePixel = 0
			au.Parent = at
			local av = _iw("ScrollingFrame")
			av.Name = "SidebarContainer"
			av.Size = _un(1, 0, 1, -8)
			av.Position = _un(0, 0, 0, 4)
			av.BackgroundTransparency = 1
			av.BorderSizePixel = 0
			av.ScrollBarThickness = 0
			av.ScrollingDirection = Enum.ScrollingDirection.Y
			av.ElasticBehavior = Enum.ElasticBehavior.Always
			av.CanvasSize = _un(0, 0, 0, 0)
			av.AutomaticCanvasSize = Enum.AutomaticSize.Y
			av.Parent = at
			local aw = _iw("UIPadding")
			aw.PaddingTop = UDim.new(0, 4)
			aw.PaddingBottom = UDim.new(0, 14)
			aw.Parent = av
			local ax = _iw("UIListLayout")
			ax.Padding = UDim.new(0, 4)
			ax.HorizontalAlignment = Enum.HorizontalAlignment.Center
			ax.SortOrder = Enum.SortOrder.LayoutOrder
			ax.Parent = av
			local ay = _iw("Frame")
			ay.Size = _un(1, -as - 16, 1, -UI.TitleH - 12)
			ay.Position = _un(0, as + 8, 0, UI.TitleH + 6)
			ay.BackgroundTransparency = 1
			ay.Parent = ad
			local az = _iw("Folder")
			az.Name = "Tabs"
			az.Parent = ay
			local aA = _iw("CanvasGroup")
			aA.Name = "SearchTabContainer"
			aA.Size = _un(1, 0, 1, 0)
			aA.BackgroundTransparency = 1
			aA.BorderSizePixel = 0
			aA.Visible = _F
			aA.Parent = ay
			q.SearchContainer = aA
			local aB = _iw("ScrollingFrame")
			aB.Name = "SearchScroll"
			aB.Size = _un(1, 0, 1, 0)
			aB.BackgroundTransparency = 1
			aB.BorderSizePixel = 0
			aB.ScrollBarThickness = 2
			aB.ScrollBarImageColor3 = UI.Accent
			aB.ScrollBarImageTransparency = 0.4
			aB.Parent = aA
			q.SearchScroll = aB
			local aC = _iw("UIPadding")
			aC.PaddingTop = UDim.new(0, 4)
			aC.PaddingBottom = UDim.new(0, 24)
			aC.PaddingRight = UDim.new(0, 6)
			aC.Parent = aB
			local aD = _iw("UIListLayout")
			aD.Padding = UDim.new(0, 6)
			aD.SortOrder = Enum.SortOrder.LayoutOrder
			aD.Parent = aB
			aD:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				aB.CanvasSize = _un(0, 0, 0, aD.AbsoluteContentSize.Y + 30)
			end)
			an:GetPropertyChangedSignal("Text"):Connect(function()
				local aE = an.Text:gsub("^%s*(.-)%s*$", "%1"):lower()
				if #aE == 0 then
					ao.Visible = _F
					aA.Visible = _F
					if q.TabContainers[q.ActiveTab] then
						q.TabContainers[q.ActiveTab].Visible = _T
					end
				else
					ao.Visible = _T
					for _, aF in _pr(q.TabContainers) do
						aF.Visible = _F
					end
					aA.Visible = _T
					for _, aF in _ip(aB:GetChildren()) do
						if aF:IsA("Frame") then
							aF:Destroy()
						end
					end
					local aF = 0
					for _, aG in _ip(q.SearchFeatures) do
						if aG.name:lower():find(aE) or aG.section:lower():find(aE) or aG.tab:lower():find(aE) then
							aF = aF + 1
							local aH = _iw("Frame")
							aH.Size = _un(1, 0, 0, 32)
							aH.BackgroundColor3 = UI.Card
							aH.BackgroundTransparency = 0.5
							aH.BorderSizePixel = 0
							aH.Parent = aB
							_iw("UICorner", aH).CornerRadius = UDim.new(0, UI.CardRadius)
							local s = _iw("UIStroke", aH)
							s.Color = UI.StrokeDim
							s.Thickness = 0.85
							local aI = _iw("TextLabel")
							aI.Size = _un(0.65, 0, 1, 0)
							aI.Position = _un(0, 10, 0, 0)
							aI.BackgroundTransparency = 1
							aI.Text = aG.name
								.. "  <font color='#7b7e8c'>("
								.. aG.tab
								.. " > "
								.. aG.section
								.. ")</font>"
							aI.RichText = _T
							aI.TextColor3 = UI.Text
							aI.Font = UI.Font
							aI.TextSize = 11.5
							aI.TextXAlignment = Enum.TextXAlignment.Left
							aI.Parent = aH
							local aJ = _iw("TextButton")
							aJ.Size = _un(0, 70, 0, 20)
							aJ.Position = _un(1, -78, 0.5, -10)
							aJ.BackgroundColor3 = UI.Elevated
							aJ.Text = "OPEN TAB"
							aJ.TextColor3 = UI.TextSub
							aJ.Font = UI.Font
							aJ.TextSize = 10
							aJ.AutoButtonColor = _F
							aJ.Parent = aH
							_iw("UICorner", aJ).CornerRadius = UDim.new(0, 4)
							aJ.MouseButton1Click:Connect(function()
								an.Text = ""
								an:ReleaseFocus()
								V(aG.tab)
							end)
						end
					end
				end
			end)
			local function aE(aF, aG, aH)
				local aI = _iw("TextButton")
				aI.Name = aF .. "TabBtn"
				aI.Size = _un(0, 34, 0, 34)
				aI.BackgroundColor3 = _cr(18, 20, 26)
				aI.BackgroundTransparency = 1
				aI.Text = ""
				aI.AutoButtonColor = _F
				aI.Parent = av
				_iw("UICorner", aI).CornerRadius = UDim.new(0, 7)
				local aJ = _iw("Frame")
				aJ.Name = "ActiveIndicator"
				aJ.Size = _un(0, 0, 0.7, 0)
				aJ.Position = _un(0, -6, 0.15, 0)
				aJ.BackgroundColor3 = _cr(255, 255, 255)
				aJ.BorderSizePixel = 0
				aJ.BackgroundTransparency = 1
				aJ.Parent = aI
				_iw("UICorner", aJ).CornerRadius = UDim.new(1, 0)
				local aK = _iw("ImageLabel")
				aK.Name = "Icon"
				aK.Size = _un(0, 20, 0, 20)
				aK.Position = _un(0.5, -10, 0.5, -10)
				aK.BackgroundTransparency = 1
				aK.Image = aG
				aK.ImageColor3 = _cr(255, 255, 255)
				aK.ImageTransparency = 0.35
				aK.ScaleType = Enum.ScaleType.Fit
				aK.Parent = aI
				aI.MouseEnter:Connect(function()
					if q.ActiveTab ~= aF then
						c.TweenService
							:Create(aI, _tw(0.15), { BackgroundTransparency = 0.5, BackgroundColor3 = _cr(20, 21, 28) })
							:Play()
						c.TweenService:Create(aK, _tw(0.15), { ImageTransparency = 0 }):Play()
					end
				end)
				aI.MouseLeave:Connect(function()
					if q.ActiveTab ~= aF then
						c.TweenService
							:Create(aI, _tw(0.15), { BackgroundTransparency = 1, BackgroundColor3 = _cr(15, 16, 21) })
							:Play()
						c.TweenService:Create(aK, _tw(0.15), { ImageTransparency = 0.35 }):Play()
					end
				end)
				aI.MouseButton1Click:Connect(function()
					V(aF)
				end)
				q.TabButtons[aF] = aI
				local aL = _iw("CanvasGroup")
				aL.Name = aF .. "TabContainer"
				aL.Size = _un(1, 0, 1, 0)
				aL.BackgroundTransparency = 1
				aL.BorderSizePixel = 0
				aL.Visible = _F
				aL.Parent = az
				local aM = _iw("ScrollingFrame")
				aM.Name = aF .. "Scroll"
				aM.Size = _un(1, 0, 1, 0)
				aM.BackgroundTransparency = 1
				aM.BorderSizePixel = 0
				aM.ScrollBarThickness = 2
				aM.ScrollBarImageColor3 = UI.Accent
				aM.ScrollBarImageTransparency = 0.5
				aM.Parent = aL
				local aN = _iw("UIPadding")
				aN.PaddingTop = UDim.new(0, 4)
				aN.PaddingBottom = UDim.new(0, 24)
				aN.PaddingRight = UDim.new(0, 6)
				aN.Parent = aM
				local aO = _iw("UIListLayout")
				aO.Padding = UDim.new(0, 8)
				aO.SortOrder = Enum.SortOrder.LayoutOrder
				aO.Parent = aM
				aO:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
					aM.CanvasSize = _un(0, 0, 0, aO.AbsoluteContentSize.Y + 30)
				end)
				local aP = _iw("Frame")
				aP.Name = "HeaderBanner"
				aP.Size = _un(1, 0, 0, 32)
				aP.BackgroundTransparency = 1
				aP.LayoutOrder = -100
				aP.Parent = aM
				local aQ = _iw("ImageLabel")
				aQ.Size = _un(0, 18, 0, 18)
				aQ.Position = _un(0, 4, 0.5, -9)
				aQ.BackgroundTransparency = 1
				aQ.Image = aG
				aQ.ImageColor3 = UI.Text
				aQ.ScaleType = Enum.ScaleType.Fit
				aQ.Parent = aP
				local aR = _iw("TextLabel")
				aR.Size = _un(1, -30, 1, 0)
				aR.Position = _un(0, 28, 0, 0)
				aR.BackgroundTransparency = 1
				aR.Text = aH
				aR.TextColor3 = UI.Text
				aR.Font = UI.Font
				aR.TextSize = 14
				aR.TextXAlignment = Enum.TextXAlignment.Left
				aR.Parent = aP
				q.TabContainers[aF] = aL
				q.TabScrolls[aF] = aM
				return aM
			end
			local aF = CTX.HypnosisClassic()
			showNotification = aF.showNotification
			V = aF.switchTab
			W = aF.toggleUI
			aE = aF.createTab
			P = aF.createSection
			Q = aF.createToggle
			R = aF.createSlider
			S = aF.createButton
			T = aF.createSelector
			U = aF.createInput
			local aG = aE("Home", "rbxassetid://7733960981", "Dashboard")
			do
				P(aG, "SESSION OVERVIEW", UI.Accent)
				aF.createLabel(aG, "Welcome back, " .. e.DisplayName .. "!")
				aF.createLabel(aG, "Katalyst Blade Ball | Executor: " .. _ts(j()))
				P(aG, "SYSTEM DASHBOARD & TELEMETRY", UI.Accent)
				local aQ = aF.createLabel(aG, "Engine State: Ready (Awaiting round...)")
				local aR = aF.createLabel(aG, "Active Ball: None")
				local aS = aF.createLabel(aG, "Dist: 0 studs | Speed: 0 studs/s | Lead: 0.000s")
				local aT = aF.createLabel(aG, "Deflections: 0 | Ping: " .. _ts(q.Stats.PingMs) .. "ms")
				local _lastHomeT = 0
				q.Connections["HomeTelemetry"] = c.RunService.RenderStepped:Connect(function()
					local now = os.clock()
					if now - _lastHomeT < 0.25 then return end
					_lastHomeT = now
					aQ:Set("Engine State: " .. _ts(q.Stats.Status) .. " (" .. (q.Stats.InMatch and "Armed" or "Lobby") .. ")")
					aR:Set("Active Ball: " .. _ts(q.Stats.BallName) .. " | Target: " .. (q.Stats.TargetingYou and "YOU" or "Opponent"))
					aS:Set("Dist: " .. _ts(q.Stats.Distance) .. " studs | Speed: " .. _ts(q.Stats.Speed) .. " studs/s | Lead: " .. _ts(q.Stats.TriggerWindow) .. "s")
					aT:Set("Deflections: " .. _ts(q.Stats.ParryCount) .. " | Ping: " .. _ts(q.Stats.PingMs) .. "ms")
				end)
				P(aG, "EASY COMBAT MODIFIER", UI.Accent)
				T(
					aG,
					"Active Combat Profile",
					{ "Competitive (Default)", "Legit (Humanized)", "Clasher (Instant Spam)" },
					{ "Competitive", "Legit", "Clasher" },
					o.ActivePreset,
					function(aU)
						Y(aU)
					end,
					"Home",
					"Quick Profile"
				)
				R(aG, "Reaction Timing Offset", -60, 60, _mf(o.TimingOffset * 1000), function(v)
					o.TimingOffset = v / 1000
				end, 5, " ms", "Home", "Quick Profile")
				Q(aG, "Auto Parry Deflection", o.AutoParry, function(v)
					o.AutoParry = v
				end, "Home", "Quick Profile")
				Q(aG, "Auto Target Redirection", o.AutoTarget, function(v)
					o.AutoTarget = v
				end, "Home", "Quick Profile")
				U(aG, "Custom Target Player", o.CustomTargetPlayer, "Username / DisplayName...", function(aU)
					o.CustomTargetPlayer = aU
					if aU and aU ~= "" and aU ~= "None" then
						o.AutoTargetMode = "Specific"
					end
				end, "Home", "Quick Profile")
				Q(aG, "Clash Fast Spam Mode", o.ClashMode, function(v)
					o.ClashMode = v
				end, "Home", "Quick Profile")
				P(aG, "QUICK ACTIONS", UI.Accent)
				S(aG, "Trigger Test Deflection", "TRIGGER", function()
					G(_F)
				end, "Home", "Quick Actions")
			end
			local aH = aE("Combat", "rbxassetid://10734975692", "Combat Deflection")
			do
				P(aH, "EASY PLAYSTYLE MODIFIER (1-CLICK PROFILES)", UI.Accent)
				T(
					aH,
					"Combat Preset Profile",
					{ "Competitive (Ranked / Default)", "Legit (Humanized)", "Clasher (Instant Spam)" },
					{ "Competitive", "Legit", "Clasher" },
					o.ActivePreset,
					function(aI)
						Y(aI)
					end,
					"Combat",
					"Quick Profile"
				)
				R(aH, "Reaction Timing Offset", -60, 60, _mf(o.TimingOffset * 1000), function(v)
					o.TimingOffset = v / 1000
				end, 5, " ms", "Combat", "Quick Profile")
				Q(aH, "Auto Parry Deflection", o.AutoParry, function(v)
					o.AutoParry = v
				end, "Combat", "Autoparry Engine")
				Q(aH, "Clash Fast Spam Mode", o.ClashMode, function(v)
					o.ClashMode = v
				end, "Combat", "Autoparry Engine")
				P(aH, "AUTO TARGET & BALL REDIRECTION (CUSTOMIZABLE CURVE AIM)", UI.Accent)
				Q(aH, "Enable Auto Target Redirection", o.AutoTarget, function(v)
					o.AutoTarget = v
				end, "Combat", "Auto Target")
				T(
					aH,
					"Target Priority Mode",
					{
						"Closest Opponent",
						"Specific Player",
						"Cursor Aim",
						"Random Opponent",
						"Vulnerable (On CD)",
						"Bountied Player",
					},
					{ "Closest", "Specific", "Cursor", "Random", "Vulnerable", "Bountied" },
					o.AutoTargetMode,
					function(v)
						o.AutoTargetMode = v
					end,
					"Combat",
					"Auto Target"
				)
				U(aH, "Custom Target Name", o.CustomTargetPlayer, "Username or DisplayName...", function(aI)
					o.CustomTargetPlayer = aI
					if aI and aI ~= "" and aI ~= "None" then
						o.AutoTargetMode = "Specific"
					end
				end, "Combat", "Auto Target")
				S(aH, "Lock Nearest Player as Custom Target", "LOCK NEAREST", function()
					local aI, aJ = E()
					if aJ then
						o.CustomTargetPlayer = aJ.Name
						o.AutoTargetMode = "Specific"
					end
				end, "Combat", "Auto Target")
				S(aH, "Clear Custom Target (Reset to Closest)", "RESET TARGET", function()
					o.CustomTargetPlayer = ""
					o.AutoTargetMode = "Closest"
				end, "Combat", "Auto Target")
				Q(aH, "Silent Redirection (Restore View)", o.AutoTargetSilent, function(v)
					o.AutoTargetSilent = v
				end, "Combat", "Auto Target")
				Q(aH, "Show Target Lock Indicator", o.AutoTargetVisual, function(v)
					o.AutoTargetVisual = v
				end, "Combat", "Auto Target")
				P(aH, "ADVANCED HITBOX & KINEMATICS (OPTIONAL TUNING)", UI.TextSub)
				R(aH, "Base Reaction Window", 0.08, 0.28, o.BaseReactionWindow, function(v)
					o.BaseReactionWindow = v
				end, 0.005, "s", "Combat", "Timing Calibration")
				R(aH, "Clash Trigger Proximity", 15, 45, o.ClashDistance, function(v)
					o.ClashDistance = v
				end, 1, " studs", "Combat", "Debounce Calibration")
				R(aH, "Parry Hitbox Reach (Sword)", 2.0, 7.5, o.ParryHitboxRadius, function(v)
					o.ParryHitboxRadius = v
				end, 0.5, " studs", "Combat", "Timing Calibration")
				R(aH, "Fast Ball Lead Factor", 0.0002, 0.0020, o.FastBallLeadFactor, function(v)
					o.FastBallLeadFactor = v
				end, 0.0001, "", "Combat", "Timing Calibration")
				R(aH, "Ping Compensation Multiplier", 0.20, 1.00, o.PingMultiplier, function(v)
					o.PingMultiplier = v
				end, 0.05, "x", "Combat", "Timing Calibration")
				P(aH, "ENGINE GUARDS & VERIFICATION", UI.TextSub)
				Q(aH, "Direction Reset Guard (Zero Lockout)", o.DirectionResetGuard, function(v)
					o.DirectionResetGuard = v
				end, "Combat", "Autoparry Engine")
				Q(aH, "Heading & Velocity Verification", o.HeadingCheck, function(v)
					o.HeadingCheck = v
				end, "Combat", "Autoparry Engine")
				Q(aH, "Curve Trajectory Math (Arc Predictor)", o.CurvePrediction, function(v)
					o.CurvePrediction = v
				end, "Combat", "Autoparry Engine")
				Q(aH, "Training Mode Ball Support (Lobby)", o.TrainingBallSupport, function(v)
					o.TrainingBallSupport = v
				end, "Combat", "Autoparry Engine")
				Q(aH, "Auto Ability on Close Clash (Q)", o.AutoAbility, function(v)
					o.AutoAbility = v
				end, "Combat", "Autoparry Engine")
				P(aH, "TESTING & DEFLECTION ACTIONS", UI.Accent)
				S(aH, "Manual Precision Deflection", "TRIGGER", function()
					G(_F)
				end, "Combat", "Testing")
				S(aH, "Manual Clash Spam Pulse", "PULSE", function()
					G(_T)
				end, "Combat", "Testing")
			end
			local aI = aE("Visuals", "rbxassetid://7743868936", "Visuals & HUD")
			do
				P(aI, "TRAJECTORY VISUALIZER (DRAWING API)", UI.Accent)
				Q(aI, "Enable 3D Trajectory Curve Arc", o.VisualsEnabled, function(v)
					o.VisualsEnabled = v
					if not v then
						K()
					end
				end, "Visuals", "Trajectory")
				Q(aI, "Show 3D Parry Range Ring", o.VisualRangeRing, function(v)
					o.VisualRangeRing = v
					if not v and q.DrawingElements["RangeRing"] then
						q.DrawingElements["RangeRing"].Visible = _F
					end
				end, "Visuals", "Trajectory")
				R(aI, "Visual Line Thickness", 1, 5, o.VisualThickness, function(v)
					o.VisualThickness = v
				end, 1, "px", "Visuals", "Trajectory")
				P(aI, "LIVE HUD TELEMETRY", UI.Accent)
				local aM = aF.createLabel(aI, "Status: Ready")
				local aN = aF.createLabel(aI, "Active Ball: Searching...")
				local aO = aF.createLabel(aI, "Dist: -- | Speed: --")
				local aP = aF.createLabel(aI, "True ETA: -- | Lead Window: --")
				local _lastVisT = 0
				q.Connections["VisTelemetry"] = c.RunService.RenderStepped:Connect(function()
					local now = os.clock()
					if now - _lastVisT < 0.25 then return end
					_lastVisT = now
					aM:Set("Status: " .. _ts(q.Stats.Status))
					aN:Set("Active Ball: " .. _ts(q.Stats.BallName))
					aO:Set("Dist: " .. _ts(q.Stats.Distance) .. " studs | Speed: " .. _ts(q.Stats.Speed) .. " studs/s")
					aP:Set("True ETA: " .. _ts(q.Stats.ETA) .. "s | Lead Window: " .. _ts(q.Stats.TriggerWindow) .. "s")
				end)
			end
			local aJ = aE("ESP", "rbxassetid://7733774602", "ESP Modules")
			do
				P(aJ, "BALL VISUAL MODULES (DRAWING API OVERLAY)", UI.Accent)
				Q(aJ, "Ball Target Circle Marker", o.BallHighlight, function(v)
					o.BallHighlight = v
				end, "ESP", "Ball Visuals")
				Q(aJ, "Ball Tracer Line", o.BallTracers, function(v)
					o.BallTracers = v
				end, "ESP", "Ball Visuals")
				Q(aJ, "Ball Distance & Speed Tag", o.BallDistanceTag, function(v)
					o.BallDistanceTag = v
				end, "ESP", "Ball Visuals")
			end
			local aK = aE("Farm", "rbxassetid://7734091286", "Auto Farm")
			do
				P(aK, "COMBAT AUTOMATION", UI.Accent)
				Q(aK, "Auto Face Ball Direction", o.AutoFaceBall, function(v)
					o.AutoFaceBall = v
				end, "Farm", "Combat Automation")
				Q(aK, "Auto Jump on Successful Deflection", o.AutoJumpOnParry, function(v)
					o.AutoJumpOnParry = v
				end, "Farm", "Combat Automation")
				Q(aK, "Auto Open Crates (Lobby Keys > 0)", o.AutoOpenCrates, function(v)
					o.AutoOpenCrates = v
				end, "Farm", "Lobby Automation")
				P(aK, "AFK & IDLE DEFENSE", UI.Accent)
				Q(aK, "Anti-AFK Protection (Passive Hardware Keepalive)", o.AntiAFK, function(v)
					o.AntiAFK = v
				end, "Farm", "AFK Defense")
			end
			local aL = aE("Self", "rbxassetid://7733655755", "Modifiers")
			do
				P(aL, "MOBILITY MODIFIERS", UI.Accent)
				Q(aL, "Enable Custom WalkSpeed", o.CustomSpeed, function(v)
					o.CustomSpeed = v
					local aM = z()
					if aM then
						aM.WalkSpeed = v and o.WalkSpeedValue or 16
					end
				end, "Self", "Mobility")
				R(aL, "WalkSpeed Value", 16, 120, o.WalkSpeedValue, function(v)
					o.WalkSpeedValue = v
					if o.CustomSpeed then
						local aM = z()
						if aM then
							aM.WalkSpeed = v
						end
					end
				end, 1, " studs/s", "Self", "Mobility")
				Q(aL, "Enable Custom JumpPower", o.CustomJump, function(v)
					o.CustomJump = v
					local aM = z()
					if aM then
						aM.JumpPower = v and o.JumpPowerValue or 50
					end
				end, "Self", "Mobility")
				R(aL, "JumpPower Value", 50, 180, o.JumpPowerValue, function(v)
					o.JumpPowerValue = v
					if o.CustomJump then
						local aM = z()
						if aM then
							aM.JumpPower = v
						end
					end
				end, 1, "", "Self", "Mobility")
				local aM = nil
				Q(aL, "Infinite Jump in Mid-Air", o.InfiniteJump, function(v)
					o.InfiniteJump = v
					if aM then
						aM:Disconnect()
						aM = nil
						q.Connections["InfiniteJump"] = nil
					end
					if v then
						aM = c.UserInputService.JumpRequest:Connect(function()
							if o.InfiniteJump then
								local aN = z()
								if aN then
									aN:ChangeState(Enum.HumanoidStateType.Jumping)
								end
							end
						end)
						q.Connections["InfiniteJump"] = aM
					end
				end, "Self", "Mobility")
				P(aL, "ENVIRONMENT & CAMERA", UI.Accent)
				Q(aL, "Enable Custom Field of View", o.CustomFOV, function(v)
					o.CustomFOV = v
					if not v and f then
						f.FieldOfView = 70
					end
				end, "Self", "Camera")
				R(aL, "Field of View (FOV)", 70, 120, o.FOVValue, function(v)
					o.FOVValue = v
					if o.CustomFOV and f then
						f.FieldOfView = v
					end
				end, 1, " deg", "Self", "Camera")
			end
			local aM = aE("Teleport", "rbxassetid://7733992789", "Teleports")
			do
				P(aM, "ARENA TELEPORTS", UI.Accent)
				S(aM, "Teleport to Arena Center", "TELEPORT", function()
					local aN = x()
					if aN then
						aN.CFrame = _cf(0, 22, 0)
					end
				end, "Teleport", "Arena")
				S(aM, "Teleport to Sky Safezone", "TELEPORT", function()
					local aN = x()
					if aN then
						aN.CFrame = aN.CFrame + _vn(0, 140, 0)
					end
				end, "Teleport", "Arena")
				S(aM, "Emergency Dodge Away from Ball", "DODGE", function()
					local aN = x()
					if aN and f then
						aN.CFrame = aN.CFrame + f.CFrame.RightVector * 35
					end
				end, "Teleport", "Arena")
				P(aM, "OPPONENT TELEPORTS", UI.Accent)
				S(aM, "Teleport Behind Nearest Opponent", "TELEPORT", function()
					local aN = x()
					if not aN then
						return
					end
					local aO = math.huge
					local aP = nil
					for _, pl in _ip(c.Players:GetPlayers()) do
						if pl ~= e and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") then
							local aQ = pl.Character:FindFirstChild("HumanoidRootPart")
							local aR = (aQ.Position - aN.Position).Magnitude
							if aR < aO then
								aO = aR
								aP = pl
							end
						end
					end
					if aP and aP.Character and aP.Character:FindFirstChild("HumanoidRootPart") then
						local aQ = aP.Character:FindFirstChild("HumanoidRootPart")
						aN.CFrame = aQ.CFrame * _cf(0, 0, 4)
					end
				end, "Teleport", "Opponents")
			end
			local aN = aE("Config", "rbxassetid://7734058803", "Configs")
			do
				P(aN, "ENGINE DEFENSE & INTEGRITY", UI.Accent)
				Q(aN, "Active Match Guard (Lobby Dormancy)", o.ActiveMatchGuard, function(v)
					o.ActiveMatchGuard = v
				end, "Config", "Integrity")
				Q(aN, "Streamer Mode (Mask Identity)", o.StreamerMode, function(v)
					o.StreamerMode = v
				end, "Config", "Integrity")
				P(aN, "THEME CUSTOMIZATION", UI.Accent)
				T(aN, "Active UI Theme", { "Default", "Neverlose", "Cyberpunk", "Vampire", "Old" }, nil, m, function(aO)
					X(aO)
				end, "Config", "Themes")
				P(aN, "HOTKEYS & INTERFACE", UI.Accent)
				T(
					aN,
					"Menu Keybind",
					{ "RightShift", "Insert", "RightControl", "F4", "P" },
					{
						Enum.KeyCode.RightShift,
						Enum.KeyCode.Insert,
						Enum.KeyCode.RightControl,
						Enum.KeyCode.F4,
						Enum.KeyCode.P,
					},
					o.MenuKeybind,
					function(k)
						o.MenuKeybind = k
					end,
					"Config",
					"Hotkeys"
				)
				S(aN, "Toggle UI Menu Visibility", "TOGGLE", function()
					W()
				end, "Config", "Hotkeys")
				P(aN, "MAINTENANCE & ENGINE RESTART", UI.Danger)
				S(aN, "Restart Katalyst Engine", "RESTART", function()
					local aO = (_tf(getgenv) == "function") and getgenv() or nil
					if aO and aO[a] and type(aO[a].Restart) == "function" then
						aO[a].Restart()
					end
				end, "Config", "Maintenance")
				S(aN, "Unload Katalyst Engine Completely", "UNLOAD", function()
					local aO = (_tf(getgenv) == "function") and getgenv() or nil
					if aO and aO[a] and type(aO[a].Destroy) == "function" then
						aO[a].Destroy()
					end
				end, "Config", "Maintenance")
			end
			local aO = aE("Community", "rbxassetid://7733746980", "Config Hub")
			do
				P(aO, "BLADE BALL PLAYSTYLE PRESETS", UI.Accent)
				S(aO, "Load Competitive Preset (Optimal Default)", "LOAD", function()
					Y("Competitive")
				end, "Community", "Presets")
				S(aO, "Load Legit Preset (Tight Window, Humanized)", "LOAD", function()
					Y("Legit")
				end, "Community", "Presets")
				S(aO, "Load Blatant / Clasher Preset (Zero Debounce, Max Window)", "LOAD", function()
					Y("Clasher")
				end, "Community", "Presets")
				S(aO, "Load Safe AFK Preset (Auto Face, Anti-AFK)", "LOAD", function()
					o.AutoParry = _T
					o.UseCooldown = _F
					o.AutoFaceBall = _T
					o.AntiAFK = _T
					o.ActiveMatchGuard = _T
				end, "Community", "Presets")
				P(aO, "ABOUT KATALYST BLADE BALL", UI.Accent)
				aF.createLabel(aO, "Katalyst Blade Ball Edition")
				aF.createLabel(aO, "Zero-cooldown clash deflection, curve arc visualizer, and live telemetry.")
				S(aO, "Copy archive link (github.com/everylunchroo/katalyst-archive)", "COPY", function()
					if setclipboard then _pc(setclipboard, "https://github.com/everylunchroo/katalyst-archive")
					elseif toclipboard then _pc(toclipboard, "https://github.com/everylunchroo/katalyst-archive") end
					showNotification("KATALYST", "Discord link copied!", 4)
				end)
			end
			local aP = c.UserInputService.InputBegan:Connect(function(aQ, aR)
				if aR then
					return
				end
				if aQ.KeyCode == o.MenuKeybind then
					W()
				end
			end)
			q.Connections["ToggleHotkey"] = aP
			u(ac)
			ac.Parent = nil
			V("Home")
			return ac
		end
		local function aa()
			for _, ab in _pr(q.Connections) do
				_pc(function()
					ab:Disconnect()
				end)
			end
			table.clear(q.Connections)
			K()
			if q.ScreenGui then
				_pc(function()
					q.ScreenGui:Destroy()
				end)
				q.ScreenGui = nil
			end
			local ab = w()
			if ab then
				local ac = ab:FindFirstChild(r)
				if ac then
					_pc(function()
						ac:Destroy()
					end)
				end
			end
		end
		local function ab()
			aa()
			q.Connections["Heartbeat"] = c.RunService.Heartbeat:Connect(N)
			local ac = c.ReplicatedStorage:FindFirstChild("Remotes")
			if ac then
				local ad = ac:FindFirstChild("EndCD")
				if ad and ad:IsA("RemoteEvent") then
					q.Connections["EndCD"] = ad.OnClientEvent:Connect(function()
						q.HasParriedCurrentFlight = _F
						if o.DirectionResetGuard then
							q.LastParryTime = 0
						end
					end)
				end
				local ae = ac:FindFirstChild("BallExplode")
				if ae and ae:IsA("RemoteEvent") then
					q.Connections["BallExplode"] = ae.OnClientEvent:Connect(function(af)
						if q.ActiveBall and (af == q.ActiveBall or not q.ActiveBall:IsDescendantOf(c.Workspace)) then
							q.ActiveBall = nil
							q.HasParriedCurrentFlight = _F
							q.WasMovingAway = _F
						end
					end)
				end
				local af = ac:FindFirstChild("ParryAttemptAll")
				if af and af:IsA("RemoteEvent") then
					q.Connections["ParryAttemptAll"] = af.OnClientEvent:Connect(function(_, ag)
						if _tf(ag) == "Instance" and ag.Name ~= e.Name then
							q.OpponentCooldowns[ag.Name] = os.clock() + 1.5
						end
					end)
				end
				local ag = ac:FindFirstChild("ParrySuccessAll")
				if ag and ag:IsA("RemoteEvent") then
					q.Connections["ParrySuccessAll"] = ag.OnClientEvent:Connect(function(_, _, _, ah)
						if _tf(ah) == "Instance" and ah:IsA("Player") then
							q.OpponentCooldowns[ah.Name] = 0
						end
					end)
				end
				local ah = ac:FindFirstChild("PlrBountied")
				if ah and ah:IsA("RemoteEvent") then
					q.Connections["PlrBountied"] = ah.OnClientEvent:Connect(function(_, ai, aj)
						if aj == _F then
							if q.BountiedPlayer == ai then
								q.BountiedPlayer = nil
							end
						elseif _tf(ai) == "Instance" then
							q.BountiedPlayer = ai
						end
					end)
				end
				local ai = ac:FindFirstChild("SecondaryVisualCD")
				if ai and ai:IsA("RemoteEvent") then
					q.Connections["SecondaryVisualCD"] = ai.OnClientEvent:Connect(function(aj)
						q.AbilityOnCooldown = (aj ~= _F)
					end)
				end
				local aj = ac:FindFirstChild("SecondaryEndCD")
				if aj and aj:IsA("RemoteEvent") then
					q.Connections["SecondaryEndCD"] = aj.OnClientEvent:Connect(function()
						q.AbilityOnCooldown = _F
					end)
				end
				local ak = ac:FindFirstChild("Store")
				if ak then
					local al = ak:FindFirstChild("UpdateCrateKeys")
					if al and al:IsA("RemoteEvent") then
						q.Connections["UpdateCrateKeys"] = al.OnClientEvent:Connect(function(am)
							if not o.AutoOpenCrates or q.Stats.InMatch or type(am) ~= "table" then
								return
							end
							_tks(function()
								local an = ak:FindFirstChild("RequestOpenSwordBox")
								local ao = ak:FindFirstChild("RequestOpenExplosionBox")
								if (am.Sword or 0) > 0 and an and an:IsA("RemoteFunction") then
									_pc(an.InvokeServer, an)
								end
								if (am.Explosion or 0) > 0 and ao and ao:IsA("RemoteFunction") then
									_pc(ao.InvokeServer, ao)
								end
							end)
						end)
					end
				end
			end
			q.ScreenGui = Z()
			_tks(function()
				while q.ScreenGui do
					_tkw(240)
					if o.AntiAFK and not q.Stats.InMatch then
						_pc(function()
							local kp = (getgenv and getgenv().keypress) or keypress
							local kr = (getgenv and getgenv().keyrelease) or keyrelease
							if type(kp) == "function" and type(kr) == "function" then
								kp(0x20)
								_tkw(0.05)
								kr(0x20)
							end
						end)
					end
				end
			end)
		end
		ab()
		local ac = {
			Settings = o,
			State = q,
			Trigger = function()
				G(_F)
			end,
			ToggleUI = W,
			Destroy = aa,
			Restart = ab,
		}
		if _tf(getgenv) == "function" then
			local ad = getgenv()
			if ad then
				ad[a] = ac
			end
		end
		return ac
	end
end
