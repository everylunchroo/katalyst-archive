return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local o = game:GetService("UserInputService")
		local q = game:GetService("Lighting")
		local u = game:GetService("TeleportService")
		local A = game:GetService("HttpService")
		local B = game:GetService("VirtualUser")
		local C = game:GetService("VirtualInputManager")
		local D = e.LocalPlayer
		local E = CTX.ZeroUI()
		local F = "RH2_The_Journey_BETA"
		local G = {
			AutoGreen = _F,
			AutoCalibrate = _F,
			ShotTimingOffset = 0,
			ShotGlide = _F,
			ShotGlideSpeed = 14,
			DribGlide = _F,
			DribGlideSpeed = 14,
			InfStamina = _F,
			AntiSteal = _F,
			AutoGuard = _F,
			GuardDist = 5,
			GuardSprint = _T,
			Speedhack = _F,
			SpeedhackSpeed = 32,
			NoSlow = _F,
			InfiniteJump = _F,
			InfiniteJumpHeight = 50,
			JumpFix = _F,
			AnimSpeed = 1.0,
			StopAnimations = _F,
			Fly = _F,
			FlyMode = "Camera",
			FlySpeed = 80,
			Noclip = _F,
			ClickTP = _F,
			FOVChanger = _F,
			FOVVal = 70,
			Force3rdPerson = _F,
			FreeCam = _F,
			FreeCamSpeed = 60,
			FullBright = _F,
			FullBrightLevel = 2,
			NoFog = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			ESPChams = _T,
			ESPShowName = _T,
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPNearestOnly = _F,
			ShowLocalESP = _F,
			ESPDist = 1500,
			ESPWhitelist = "",
			SavedSpot = nil,
			LastDeathPos = nil,
			TPOnDeath = _F,
			AutoTPHP = _F,
			AutoTPSafe = 30,
			NearbyNotifier = _F,
			NearbyDist = 250,
			AntiAFK = _F,
			HopTo = "Random",
		}
		local H = {}
		local I = {}
		local J = {}
		local K = {
			WalkSpeed = nil,
			JumpPower = nil,
			UseJumpPower = nil,
			FOV = nil,
			CameraMode = nil,
			CameraMinZoom = nil,
			CameraType = nil,
			CameraSubject = nil,
			Lighting = nil,
			FogEnd = nil,
			FogStart = nil,
			CanCollideParts = {},
			FlyBV = nil,
			FlyBG = nil,
			NotifiedPlayers = {},
			LastShotFeedback = "",
			LastStealCounterAt = 0,
			LastGreenPressAt = 0,
		}
		local function L(M, fn, ...)
			local ok, N = _pc(fn, ...)
			if not ok and not I[M] then
				I[M] = _T
				warn("[KatalystHub:" .. F .. "] " .. _ts(M) .. ": " .. _ts(N))
			end
			return ok, N
		end
		local function M(N)
			local O = H[N]
			if O then
				if _tf(O) == "RBXScriptConnection" or (type(O) == "table" and type(O.Disconnect) == "function") then
					_pc(function()
						O:Disconnect()
					end)
				end
				H[N] = nil
			end
		end
		local function N()
			return D and D.Character or nil
		end
		local function O()
			local P = N()
			return P and (P:FindFirstChild("HumanoidRootPart") or P.PrimaryPart) or nil
		end
		local function P()
			local Q = N()
			return Q and Q:FindFirstChildOfClass("Humanoid") or nil
		end
		local function Q()
			return workspace and workspace.CurrentCamera or nil
		end
		local function R(T, U, fn)
			M(T)
			G[T] = _T
			_tks(function()
				while G[T] and not E.Unloaded do
					L("Loop:" .. T, fn)
					_tkw(U)
				end
			end)
		end
		local function T(U, V)
			if not C then
				return
			end
			L("Input:" .. _ts(U), function()
				C:SendKeyEvent(_T, U, _F, game)
				if V and V > 0 then
					_tkw(V)
				end
				C:SendKeyEvent(_F, U, _F, game)
			end)
		end
		local function U(V)
			local W = O()
			if not W then
				return nil, math.huge
			end
			local X, Y, Z = nil, nil, V or math.huge
			for _, aa in _ip(e:GetPlayers()) do
				if aa ~= D and aa.Character then
					local ab = D and D.Team ~= nil and aa.Team == D.Team
					if not ab then
						local ac = aa.Character:FindFirstChild("HumanoidRootPart") or aa.Character.PrimaryPart
						local ad = aa.Character:FindFirstChildOfClass("Humanoid")
						if ac and (not ad or ad.Health > 0) then
							local d = (ac.Position - W.Position).Magnitude
							if d < Z then
								Z = d
								X = aa
								Y = ac
							end
						end
					end
				end
			end
			return X, Z, Y
		end
		local function V()
			local W = D and D:FindFirstChildOfClass("PlayerGui")
			if not W then
				return nil
			end
			for _, X in _ip(W:GetDescendants()) do
				if X:IsA("TextLabel") and X.Visible then
					local Y = X.Name:lower()
					if Y:find("feedback") or Y:find("shot") or Y:find("timing") then
						local Z = X.Text:upper()
						if Z:find("PERFECT") or Z:find("EARLY") or Z:find("LATE") or Z:find("GOOD") then
							return Z
						end
					end
				end
			end
			return nil
		end
		local function W()
			local X = D and D:FindFirstChildOfClass("PlayerGui")
			if not X then
				return nil
			end
			for _, Y in _ip(X:GetDescendants()) do
				if Y:IsA("GuiObject") and Y.Visible then
					local n = Y.Name:lower()
					if n:find("meter") or n:find("shotbar") then
						local Z = Y:FindFirstChild("Fill") or Y:FindFirstChild("Bar")
						if Z and Z:IsA("GuiObject") then
							return _mx(Z.Size.X.Scale, Z.Size.Y.Scale)
						end
					end
				end
			end
			return nil
		end
		local function X(Y)
			local Z = N()
			local aa = O()
			local ab = P()
			if not Z or not aa or not ab then
				return
			end
			local ac = ab.MoveDirection
			if ac.Magnitude < 0.05 then
				ac = aa.CFrame.LookVector
			end
			local ad = _vn(ac.X, 0, ac.Z)
			if ad.Magnitude > 0.01 then
				ad = ad.Unit
				local ae = aa.AssemblyLinearVelocity
				aa.AssemblyLinearVelocity = _vn(ad.X * Y, ae.Y, ad.Z * Y)
			end
		end
		local function Y(Z, aa)
			local ab = Z and Z:FindFirstChildOfClass("Animator")
			local ac = ab and ab:GetPlayingAnimationTracks() or (Z and Z:GetPlayingAnimationTracks())
			if type(ac) ~= "table" then
				return _F
			end
			for _, ad in _ip(ac) do
				local ae = (ad.Name or ""):lower()
				for _, kw in _ip(aa) do
					if ae:find(kw, 1, _T) then
						return _T
					end
				end
			end
			return _F
		end
		local function Z()
			local aa = P()
			if aa then
				if K.WalkSpeed ~= nil then
					aa.WalkSpeed = K.WalkSpeed
				else
					aa.WalkSpeed = 16
				end
				if K.JumpPower ~= nil then
					aa.JumpPower = K.JumpPower
				end
				if K.UseJumpPower ~= nil then
					aa.UseJumpPower = K.UseJumpPower
				end
			end
		end
		local function aa()
			M("QDFly")
			if K.FlyBV and K.FlyBV.Parent then
				K.FlyBV:Destroy()
			end
			if K.FlyBG and K.FlyBG.Parent then
				K.FlyBG:Destroy()
			end
			K.FlyBV = nil
			K.FlyBG = nil
			local ab = P()
			if ab then
				ab.PlatformStand = _F
			end
		end
		local function ab()
			M("FreeCam")
			local ac = Q()
			if ac then
				ac.CameraType = K.CameraType or Enum.CameraType.Custom
				local ad = P()
				if ad then
					ac.CameraSubject = ad
				elseif K.CameraSubject then
					ac.CameraSubject = K.CameraSubject
				end
			end
			local ad = O()
			if ad then
				ad.Anchored = _F
			end
		end
		local function ac()
			M("noclipLoop")
			for ad, ae in _pr(K.CanCollideParts) do
				if _tf(ad) == "Instance" and ad.Parent and ad:IsA("BasePart") then
					ad.CanCollide = ae
				end
			end
			table.clear(K.CanCollideParts)
		end
		local function ad()
			M("ESPRender")
			M("ESPPlayerAdded")
			for ae, af in _pr(J) do
				if af.Billboard and af.Billboard.Parent then
					af.Billboard:Destroy()
				end
				if af.Highlight and af.Highlight.Parent then
					af.Highlight:Destroy()
				end
				J[ae] = nil
			end
		end
		local function ae()
			local af = {}
			for ag in string.gmatch(G.ESPWhitelist or "", "[^,]+") do
				local ah = ag:match("^%s*(.-)%s*$"):lower()
				if #ah > 0 then
					af[ah] = _T
				end
			end
			return af
		end
		local function af()
			if not G.PlayerESPEnabled then
				ad()
				return
			end
			local ag = O()
			local wl = ae()
			local ah = nil
			local ai = math.huge
			if G.ESPNearestOnly and ag then
				for _, aj in _ip(e:GetPlayers()) do
					if aj ~= D and aj.Character then
						local r = aj.Character:FindFirstChild("HumanoidRootPart") or aj.Character.PrimaryPart
						if r then
							local d = (r.Position - ag.Position).Magnitude
							if d < ai then
								ai = d
								ah = aj
							end
						end
					end
				end
			end
			for _, aj in _ip(e:GetPlayers()) do
				local ak = (aj == D)
				local al = aj.Character
				local am = al and (al:FindFirstChild("HumanoidRootPart") or al:FindFirstChild("Head") or al.PrimaryPart)
				local an = al and al:FindFirstChildOfClass("Humanoid")
				local ao = (ak and not G.ShowLocalESP)
					or wl[aj.Name:lower()]
					or wl[aj.DisplayName:lower()]
					or (G.ESPNearestOnly and ah ~= nil and aj ~= ah)
				local ap = (ag and am) and (am.Position - ag.Position).Magnitude or 0
				if not al or not am or ao or (not ak and ap > G.ESPDist) or (an and an.Health <= 0) then
					if J[aj] then
						if J[aj].Billboard then
							J[aj].Billboard:Destroy()
						end
						if J[aj].Highlight then
							J[aj].Highlight:Destroy()
						end
						J[aj] = nil
					end
				else
					local aq = J[aj]
					if not aq then
						aq = {}
						local bb = _iw("BillboardGui")
						bb.Name = "_ZHRH2Esp"
						bb.Size = _uo(180, 48)
						bb.StudsOffset = _vn(0, 3.2, 0)
						bb.AlwaysOnTop = _T
						bb.Parent = am
						local ar = _iw("TextLabel")
						ar.Size = _us(1, 1)
						ar.BackgroundTransparency = 1
						ar.Font = Enum.Font.GothamBold
						ar.TextSize = 13
						ar.TextStrokeTransparency = 0.25
						ar.TextColor3 = G.PlayerESPColor
						ar.Parent = bb
						aq.Billboard = bb
						aq.Label = ar
						J[aj] = aq
					end
					if aq.Billboard.Parent ~= am then
						aq.Billboard.Parent = am
					end
					if G.ESPChams then
						if not aq.Highlight or not aq.Highlight.Parent then
							local hl = _iw("Highlight")
							hl.Name = "_ZHRH2Cham"
							hl.FillColor = G.PlayerESPColor
							hl.FillTransparency = 0.65
							hl.OutlineColor = G.PlayerESPColor
							hl.OutlineTransparency = 0.1
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Parent = al
							aq.Highlight = hl
						else
							aq.Highlight.FillColor = G.PlayerESPColor
							aq.Highlight.OutlineColor = G.PlayerESPColor
						end
					elseif aq.Highlight then
						aq.Highlight:Destroy()
						aq.Highlight = nil
					end
					local ar = {}
					if G.ESPShowName then
						_tin(ar, aj.DisplayName)
					end
					if G.ESPShowHP and an then
						_tin(ar, _sf("[%d/%d]", _mf(an.Health), _mf(an.MaxHealth)))
					end
					if G.ESPShowDist and not ak then
						_tin(ar, _sf("%.0fm", ap))
					end
					aq.Label.TextColor3 = G.PlayerESPColor
					aq.Label.Text = _tcc(ar, " ")
				end
			end
			for aj, ak in _pr(J) do
				if _tf(aj) == "Instance" and not aj.Parent then
					if ak.Billboard then
						ak.Billboard:Destroy()
					end
					if ak.Highlight then
						ak.Highlight:Destroy()
					end
					J[aj] = nil
				end
			end
		end
		local function ag()
			if K.Lighting then
				q.Brightness = K.Lighting.Brightness
				q.ClockTime = K.Lighting.ClockTime
				q.GlobalShadows = K.Lighting.GlobalShadows
				q.Ambient = K.Lighting.Ambient
				K.Lighting = nil
			end
			if K.FogEnd ~= nil then
				q.FogEnd = K.FogEnd
				q.FogStart = K.FogStart or 0
				K.FogEnd = nil
				K.FogStart = nil
			end
		end
		local function ah(ai)
			L("ServerHop", function()
				local aj = (ai == "Smallest") and "Asc" or "Desc"
				local ak = _sf(
					"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
					game.PlaceId,
					aj
				)
				local ok, al = _pc(game.HttpGet, game, ak)
				if ok and type(al) == "string" then
					local am = A:JSONDecode(al)
					local an = (type(am) == "table" and am.data) or {}
					local ao = nil
					for _, ap in _ip(an) do
						if ap.id ~= game.JobId and (ap.playing or 0) < (ap.maxPlayers or 100) then
							if ai == "Smallest" or ai == "Fullest" then
								ao = ap
								break
							elseif ai == "Lowest Ping" then
								if not ao or (ap.ping or 9999) < (ao.ping or 9999) then
									ao = ap
								end
							else
								ao = ap
								break
							end
						end
					end
					if ao then
						E:Notify({
							Title = "Server Hop",
							Description = _sf("Hopping to server (%d/%d players)", ao.playing or 0, ao.maxPlayers or 0),
							Time = 3,
						})
						u:TeleportToPlaceInstance(game.PlaceId, ao.id, D)
						return
					end
				end
				E:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
			end)
		end
		local ai = {}
		local aj = E:CreateWindow({
			Title = "KATALYST",
			SubTitle = "RH2: THE JOURNEY",
			ConfigFolder = "KatalystHub_RH2_The_Journey_BETA",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		aj:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Shooting: Auto Green, Auto Calibrate, Shot Timing & Shot Glide",
				"Dribble & Defense: Dribble Glide, Infinite Stamina, Anti Steal & Auto Guard",
				"Movement & Camera: Speed, No Slow, Inf Jump, Fly, Noclip, FOV & FreeCam",
				"ESP & Safety: Player ESP, Save/TP Spot, Auto Retreat & Server Hop",
			},
		})
		local ak = aj:AddCategory("Basketball")
		local al = ak:AddTab("Shooting", "crosshair")
		ai.ShootingTab = al
		local am = ak:AddTab("Dribble", "footprints")
		ai.DribbleTab = am
		local an = ak:AddTab("Guard", "shield")
		ai.GuardTab = an
		local ao = aj:AddCategory("Player")
		local ap = ao:AddTab("Movement", "move")
		ai.MovementTab = ap
		local aq = ao:AddTab("Camera & Visuals", "eye")
		ai.CameraTab = aq
		local ar = ao:AddTab("ESP", "scan-eye")
		ai.ESPTab = ar
		local as = aj:AddCategory("Misc")
		local at = as:AddTab("Safety & Server", "shield-check")
		ai.UtilityTab = at
		do
			local au = al:AddGroupbox("Shot Timing & Auto Green", "crosshair")
			local av = au:AddToggle("AutoGreen", {
				Text = "Auto Green",
				Description = "Releases your shot automatically inside the green timing window",
				Default = _F,
				Callback = function(aw)
					G.AutoGreen = aw
					M("AutoGreen")
					if aw then
						H.AutoGreen = l.Heartbeat:Connect(function()
							if not G.AutoGreen then
								return
							end
							if G.AutoCalibrate then
								local fb = V()
								if fb and fb ~= K.LastShotFeedback then
									K.LastShotFeedback = fb
									if fb:find("VERY LATE") then
										G.ShotTimingOffset = _mc(G.ShotTimingOffset - 8, -100, 100)
									elseif fb:find("LATE") then
										G.ShotTimingOffset = _mc(G.ShotTimingOffset - 4, -100, 100)
									elseif fb:find("EARLY") then
										G.ShotTimingOffset = _mc(G.ShotTimingOffset + 4, -100, 100)
									end
									if E.Options.ShotTimingOffset then
										E.Options.ShotTimingOffset:SetValue(G.ShotTimingOffset, _T)
									end
								end
							end
							local ax = W()
							local ay = _mc(0.92 + (G.ShotTimingOffset / 1000), 0.72, 0.99)
							if ax and ax >= ay and (os.clock() - K.LastGreenPressAt) > 0.6 then
								K.LastGreenPressAt = os.clock()
								L("AutoGreenRelease", function()
									if C then
										C:SendKeyEvent(_F, Enum.KeyCode.E, _F, game)
										C:SendMouseButtonEvent(0, 0, 0, _F, game, 0)
									end
								end)
							end
						end)
					end
				end,
			})
			E:BindKeybind(av, { Mode = "Toggle" })
			au:AddToggle("AutoCalibrate", {
				Text = "Auto Calibrate",
				Description = "Adjusts timing offset automatically from shot feedback",
				Default = _F,
				Callback = function(aw)
					G.AutoCalibrate = aw
				end,
			})
			au:AddSlider("ShotTimingOffset", {
				Text = "Shot Timing Offset",
				Description = "Late: lower it. Early: raise it",
				Default = 0,
				Min = -100,
				Max = 100,
				Decimals = 0,
				Suffix = "ms",
				Callback = function(aw)
					G.ShotTimingOffset = _tn(aw) or 0
				end,
			})
			au:AddToggle("ShotGlide", {
				Text = "Shot Glide",
				Description = "Step backs and fadeaways go further",
				Default = _F,
				Callback = function(aw)
					G.ShotGlide = aw
					M("KH_ShotGlide")
					if aw then
						H.ZH_ShotGlide = l.Heartbeat:Connect(function()
							local ax = P()
							if ax and Y(ax, { "fade", "stepback", "step", "hop", "shoot", "jumper" }) then
								X(G.ShotGlideSpeed)
							end
						end)
					end
				end,
			})
			au:AddSlider("ShotGlideSpeed", {
				Text = "Shot Glide Speed",
				Description = "How far shots slide you",
				Default = 14,
				Min = 10,
				Max = 24,
				Decimals = 1,
				Callback = function(aw)
					G.ShotGlideSpeed = _tn(aw) or 14
				end,
			})
		end
		do
			local au = am:AddGroupbox("Dribble & Stamina", "footprints")
			au:AddToggle("DribGlide", {
				Text = "Dribble Glide",
				Description = "Dribble moves carry you further",
				Default = _F,
				Callback = function(av)
					G.DribGlide = av
					M("DribGlide")
					if av then
						H.DribGlide = l.Heartbeat:Connect(function()
							local aw = P()
							if aw and Y(aw, { "dribble", "cross", "hesi", "spin", "btb", "snatch" }) then
								X(G.DribGlideSpeed)
							end
						end)
					end
				end,
			})
			au:AddSlider("DribGlideSpeed", {
				Text = "Dribble Glide Speed",
				Description = "How far dribble moves slide you",
				Default = 14,
				Min = 10,
				Max = 24,
				Decimals = 1,
				Callback = function(av)
					G.DribGlideSpeed = _tn(av) or 14
				end,
			})
			au:AddToggle("InfStamina", {
				Text = "Infinite Stamina",
				Description = "Keeps your stamina bar full",
				Default = _F,
				Callback = function(av)
					G.InfStamina = av
					M("InfStamina")
					if av then
						H.InfStamina = l.Heartbeat:Connect(function()
							local aw = N()
							if aw then
								if aw:GetAttribute("Stamina") ~= nil then
									aw:SetAttribute("Stamina", 100)
								end
								local ax = aw:FindFirstChild("Stamina", _T)
								if ax and (ax:IsA("NumberValue") or ax:IsA("IntValue")) then
									ax.Value = 100
								end
							end
							if D then
								if D:GetAttribute("Stamina") ~= nil then
									D:SetAttribute("Stamina", 100)
								end
								local ax = D:FindFirstChild("Stamina", _T)
								if ax and (ax:IsA("NumberValue") or ax:IsA("IntValue")) then
									ax.Value = 100
								end
							end
						end)
					end
				end,
			})
			au:AddToggle("AntiSteal", {
				Text = "Anti Steal",
				Description = "Counter steal attempts automatically",
				Default = _F,
				Callback = function(av)
					G.AntiSteal = av
					M("AntiSteal")
					if av then
						H.AntiSteal = l.Heartbeat:Connect(function()
							local aw = O()
							if not aw then
								return
							end
							local _, ax, ay = U(9)
							if ay and ax <= 7.5 and (os.clock() - K.LastStealCounterAt) > 0.45 then
								local az = ay.Parent
								local aA = az and az:FindFirstChildOfClass("Humanoid")
								if aA and Y(aA, { "steal", "reach", "swipe", "lunge" }) then
									K.LastStealCounterAt = os.clock()
									local aB = _vn(aw.Position.X - ay.Position.X, 0, aw.Position.Z - ay.Position.Z)
									if aB.Magnitude > 0.05 then
										aw.CFrame = _CF.lookAt(aw.Position, aw.Position + aB.Unit)
									end
									T(Enum.KeyCode.C, 0.03)
								end
							end
						end)
					end
				end,
			})
		end
		do
			local au = an:AddGroupbox("Auto Guard", "shield")
			au:AddToggle("AutoGuard", {
				Text = "Auto Guard",
				Description = "Follow the nearest player and guard them",
				Default = _F,
				Callback = function(av)
					G.AutoGuard = av
					M("AutoGuard")
					if av then
						H.AutoGuard = l.Heartbeat:Connect(function()
							local aw = O()
							local ax = P()
							if not aw or not ax then
								return
							end
							local _, ay, az = U(45)
							if not az then
								return
							end
							local aA = az.Position + az.CFrame.LookVector * G.GuardDist
							local aB = _vn(aA.X - aw.Position.X, 0, aA.Z - aw.Position.Z)
							if aB.Magnitude > 1.2 then
								ax:Move(aB.Unit, _F)
								if G.GuardSprint and ay > G.GuardDist + 3 then
									ax.WalkSpeed = _mx(ax.WalkSpeed, 22)
								end
							else
								ax:Move(_V3.zero, _F)
							end
						end)
					else
						local aw = P()
						if aw then
							aw:Move(_V3.zero, _F)
						end
						Z()
					end
				end,
			})
			au:AddSlider("GuardDist", {
				Text = "Guard Distance",
				Description = "How close to stay when guarding",
				Default = 5,
				Min = 2,
				Max = 15,
				Decimals = 1,
				Suffix = " studs",
				Callback = function(av)
					G.GuardDist = _tn(av) or 5
				end,
			})
			au:AddToggle("GuardSprint", {
				Text = "Guard Sprint",
				Description = "Sprints when closing distance on your matchup",
				Default = _T,
				Callback = function(av)
					G.GuardSprint = av
				end,
			})
		end
		do
			local au = ap:AddGroupbox("Speed & Jump", "move")
			au:AddToggle("Speedhack", {
				Text = "Speedhack",
				Description = "Move faster than normal walk speed",
				Default = _F,
				Callback = function(av)
					G.Speedhack = av
					M("speedLoop")
					local aw = P()
					if av then
						if aw and K.WalkSpeed == nil then
							K.WalkSpeed = aw.WalkSpeed
						end
						H.speedLoop = l.Heartbeat:Connect(function()
							local h = P()
							if h then
								h.WalkSpeed = G.SpeedhackSpeed
							end
						end)
					else
						Z()
					end
				end,
			})
			au:AddSlider("SpeedhackSpeed", {
				Text = "Speedhack Speed",
				Default = 32,
				Min = 16,
				Max = 80,
				Decimals = 0,
				Callback = function(av)
					G.SpeedhackSpeed = _tn(av) or 32
				end,
			})
			au:AddToggle("NoSlow", {
				Text = "No Slow",
				Description = "Prevents movement slowdown penalties",
				Default = _F,
				Callback = function(av)
					G.NoSlow = av
					M("QDNoSlow")
					if av then
						H.QDNoSlow = l.Heartbeat:Connect(function()
							local aw = P()
							if aw and aw.WalkSpeed < 16 then
								aw.WalkSpeed = 16
							end
						end)
					end
				end,
			})
			au:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Description = "Jump unlimited times in the air",
				Default = _F,
				Callback = function(av)
					G.InfiniteJump = av
					M("InfiniteJump")
					if av then
						H.InfiniteJump = o.JumpRequest:Connect(function()
							local aw = O()
							local ax = P()
							if aw and ax and ax.Health > 0 then
								local ay = aw.AssemblyLinearVelocity
								aw.AssemblyLinearVelocity = _vn(ay.X, G.InfiniteJumpHeight, ay.Z)
							end
						end)
					end
				end,
			})
			au:AddSlider("InfiniteJumpHeight", {
				Text = "Jump Height",
				Description = "How high each jump takes you",
				Default = 50,
				Min = 20,
				Max = 150,
				Decimals = 0,
				Callback = function(av)
					G.InfiniteJumpHeight = _tn(av) or 50
				end,
			})
			au:AddToggle("JumpFix", {
				Text = "Jump Fix",
				Description = "Keeps jumping enabled even when locked",
				Default = _F,
				Callback = function(av)
					G.JumpFix = av
					M("JumpFix")
					local aw = P()
					if av then
						if aw and K.UseJumpPower == nil then
							K.UseJumpPower = aw.UseJumpPower
							K.JumpPower = aw.JumpPower
						end
						H.JumpFix = l.Heartbeat:Connect(function()
							local h = P()
							if h then
								h:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
							end
						end)
					else
						Z()
					end
				end,
			})
			au:AddSlider("AnimSpeedSlider", {
				Text = "Anim Speed",
				Description = "Speed up or slow down your animations",
				Default = 1,
				Min = 0.2,
				Max = 3,
				Decimals = 2,
				Suffix = "x",
				Callback = function(av)
					G.AnimSpeed = _tn(av) or 1
					local aw = P()
					local ax = aw and aw:FindFirstChildOfClass("Animator")
					if ax then
						for _, t in _ip(ax:GetPlayingAnimationTracks()) do
							_pc(t.AdjustSpeed, t, G.AnimSpeed)
						end
					end
				end,
			})
			au:AddToggle("StopAnimations", {
				Text = "Stop Animations",
				Description = "Stop all character animations (survives respawn)",
				Default = _F,
				Callback = function(av)
					G.StopAnimations = av
					M("StopAnimations")
					if av then
						H.StopAnimations = l.Heartbeat:Connect(function()
							local aw = P()
							local ax = aw and aw:FindFirstChildOfClass("Animator")
							if ax then
								for _, t in _ip(ax:GetPlayingAnimationTracks()) do
									_pc(t.Stop, t, 0)
								end
							end
						end)
					end
				end,
			})
		end
		do
			local au = ap:AddGroupbox("Fly & Noclip", "wind")
			au:AddToggle("Fly", {
				Text = "Fly",
				Description = "Fly around the map freely",
				Default = _F,
				Callback = function(av)
					G.Fly = av
					aa()
					if av then
						H.QDFly = l.RenderStepped:Connect(function()
							local aw = O()
							local ax = P()
							local ay = Q()
							if not aw or not ax or not ay then
								return
							end
							if not K.FlyBV or K.FlyBV.Parent ~= aw then
								aa()
								local bv = _iw("BodyVelocity")
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Velocity = _V3.zero
								bv.Parent = aw
								K.FlyBV = bv
								local bg = _iw("BodyGyro")
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9e4
								bg.CFrame = ay.CFrame
								bg.Parent = aw
								K.FlyBG = bg
							end
							ax.PlatformStand = _T
							local az = _V3.zero
							if G.FlyMode == "MoveDirection" then
								az = ax.MoveDirection
							else
								if o:IsKeyDown(Enum.KeyCode.W) then
									az += ay.CFrame.LookVector
								end
								if o:IsKeyDown(Enum.KeyCode.S) then
									az -= ay.CFrame.LookVector
								end
								if o:IsKeyDown(Enum.KeyCode.A) then
									az -= ay.CFrame.RightVector
								end
								if o:IsKeyDown(Enum.KeyCode.D) then
									az += ay.CFrame.RightVector
								end
								if o:IsKeyDown(Enum.KeyCode.Space) then
									az += _V3.yAxis
								end
								if o:IsKeyDown(Enum.KeyCode.LeftControl) then
									az -= _V3.yAxis
								end
							end
							if az.Magnitude > 0 then
								az = az.Unit
							end
							K.FlyBV.Velocity = az * G.FlySpeed
							K.FlyBG.CFrame = ay.CFrame
						end)
					end
				end,
			})
			au:AddDropdown("FlyMode", {
				Text = "Fly Mode",
				Description = "Choose how fly direction works",
				Values = { "Camera", "MoveDirection" },
				Default = "Camera",
				Callback = function(av)
					G.FlyMode = av or "Camera"
				end,
			})
			au:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Description = "How fast you fly",
				Default = 80,
				Min = 20,
				Max = 250,
				Decimals = 0,
				Callback = function(av)
					G.FlySpeed = _tn(av) or 80
				end,
			})
			au:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Pass through walls and obstacles",
				Default = _F,
				Callback = function(av)
					G.Noclip = av
					if av then
						M("noclipLoop")
						H.noclipLoop = l.Stepped:Connect(function()
							local aw = N()
							if not aw then
								return
							end
							for _, ax in _ip(aw:GetDescendants()) do
								if ax:IsA("BasePart") then
									if K.CanCollideParts[ax] == nil then
										K.CanCollideParts[ax] = ax.CanCollide
									end
									ax.CanCollide = _F
								end
							end
						end)
					else
						ac()
					end
				end,
			})
			au:AddToggle("ClickTP", {
				Text = "Click TP",
				Description = "Right-click to teleport anywhere on the map",
				Default = _F,
				Callback = function(av)
					G.ClickTP = av
					M("ClickTP")
					if av then
						H.ClickTP = o.InputBegan:Connect(function(aw, ax)
							if ax or aw.UserInputType ~= Enum.UserInputType.MouseButton2 then
								return
							end
							local ay = O()
							local az = Q()
							if not ay or not az then
								return
							end
							local aA = o:GetMouseLocation()
							local aB = az:ViewportPointToRay(aA.X, aA.Y)
							local aC = _RP.new()
							aC.FilterType = Enum.RaycastFilterType.Exclude
							local aD = N()
							if aD then
								aC.FilterDescendantsInstances = { aD }
							end
							local aE = workspace:Raycast(aB.Origin, aB.Direction * 1500, aC)
							if aE then
								ay.CFrame = _cf(aE.Position + _vn(0, 3, 0))
							end
						end)
					end
				end,
			})
		end
		do
			local au = aq:AddGroupbox("Camera", "camera")
			au:AddToggle("FOVChanger", {
				Text = "Camera FOV",
				Default = _F,
				Callback = function(av)
					G.FOVChanger = av
					M("FOVChanger")
					local aw = Q()
					if av then
						if aw and K.FOV == nil then
							K.FOV = aw.FieldOfView
						end
						H.FOVChanger = l.RenderStepped:Connect(function()
							local c = Q()
							if c then
								c.FieldOfView = G.FOVVal
							end
						end)
					elseif aw and K.FOV ~= nil then
						aw.FieldOfView = K.FOV
						K.FOV = nil
					end
				end,
			})
			au:AddSlider("fovVal", {
				Text = "FOV",
				Default = 70,
				Min = 40,
				Max = 120,
				Decimals = 0,
				Callback = function(av)
					G.FOVVal = _tn(av) or 70
				end,
			})
			au:AddToggle("Force3rdPerson", {
				Text = "Force 3rd Person",
				Default = _F,
				Callback = function(av)
					G.Force3rdPerson = av
					M("Force3rdPerson")
					if av and D then
						if K.CameraMode == nil then
							K.CameraMode = D.CameraMode
							K.CameraMinZoom = D.CameraMinZoomDistance
						end
						H.Force3rdPerson = l.RenderStepped:Connect(function()
							if D then
								D.CameraMode = Enum.CameraMode.Classic
								D.CameraMinZoomDistance = _mx(D.CameraMinZoomDistance, 8)
							end
						end)
					elseif D and K.CameraMode ~= nil then
						D.CameraMode = K.CameraMode
						D.CameraMinZoomDistance = K.CameraMinZoom or 0.5
						K.CameraMode = nil
						K.CameraMinZoom = nil
					end
				end,
			})
			au:AddToggle("FreeCam", {
				Text = "Free Cam",
				Description = "Fly the camera around freely with WASD",
				Default = _F,
				Callback = function(av)
					G.FreeCam = av
					ab()
					if av then
						local aw = Q()
						local ax = O()
						if not aw then
							return
						end
						K.CameraType = aw.CameraType
						K.CameraSubject = aw.CameraSubject
						aw.CameraType = Enum.CameraType.Scriptable
						if ax then
							ax.Anchored = _T
						end
						local cf = aw.CFrame
						H.FreeCam = l.RenderStepped:Connect(function(dt)
							local c = Q()
							if not c then
								return
							end
							local ay = _V3.zero
							if o:IsKeyDown(Enum.KeyCode.W) then
								ay += cf.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.S) then
								ay -= cf.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.A) then
								ay -= cf.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.D) then
								ay += cf.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.E) then
								ay += _V3.yAxis
							end
							if o:IsKeyDown(Enum.KeyCode.Q) then
								ay -= _V3.yAxis
							end
							if ay.Magnitude > 0 then
								cf = cf + ay.Unit * G.FreeCamSpeed * dt
							end
							c.CFrame = cf
						end)
					end
				end,
			})
			au:AddSlider("freeCamSpeed", {
				Text = "Free Cam Speed",
				Default = 60,
				Min = 10,
				Max = 250,
				Decimals = 0,
				Callback = function(av)
					G.FreeCamSpeed = _tn(av) or 60
				end,
			})
		end
		do
			local au = aq:AddGroupbox("Lighting", "sun")
			au:AddToggle("FullBright", {
				Text = "FullBright",
				Description = "Brightens the court and arena",
				Default = _F,
				Callback = function(av)
					G.FullBright = av
					M("FullBright")
					if av then
						if not K.Lighting then
							K.Lighting = {
								Brightness = q.Brightness,
								ClockTime = q.ClockTime,
								GlobalShadows = q.GlobalShadows,
								Ambient = q.Ambient,
							}
						end
						H.FullBright = l.RenderStepped:Connect(function()
							q.Brightness = G.FullBrightLevel
							q.ClockTime = 14
							q.GlobalShadows = _F
							q.Ambient = _cr(200, 200, 200)
						end)
					else
						ag()
					end
				end,
			})
			au:AddSlider("FullBrightLevel", {
				Text = "FullBright Brightness",
				Description = "How bright FullBright gets",
				Default = 2,
				Min = 1,
				Max = 5,
				Decimals = 1,
				Callback = function(av)
					G.FullBrightLevel = _tn(av) or 2
				end,
			})
			au:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(av)
					G.NoFog = av
					M("NoFog")
					if av then
						if K.FogEnd == nil then
							K.FogEnd = q.FogEnd
							K.FogStart = q.FogStart
						end
						H.NoFog = l.RenderStepped:Connect(function()
							q.FogEnd = 1e6
							q.FogStart = 1e6
						end)
					else
						ag()
					end
				end,
			})
		end
		do
			local au = ar:AddGroupbox("Player ESP", "scan-eye")
			au:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(av)
					G.PlayerESPEnabled = av
					if av then
						M("ESPRender")
						H.ESPRender = l.Heartbeat:Connect(function()
							L("ESPUpdate", af)
						end)
					else
						ad()
					end
				end,
			})
			au:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = _cr(0, 210, 255),
				Callback = function(c)
					G.PlayerESPColor = c
				end,
			})
			au:AddToggle("ESPChams", {
				Text = "ESP Chams",
				Default = _T,
				Callback = function(av)
					G.ESPChams = av
				end,
			})
			au:AddToggle("ESPShowName", {
				Text = "Show Names",
				Default = _T,
				Callback = function(av)
					G.ESPShowName = av
				end,
			})
			au:AddToggle("ESPShowDist", {
				Text = "Show Distance",
				Default = _T,
				Callback = function(av)
					G.ESPShowDist = av
				end,
			})
			au:AddToggle("ESPShowHP", {
				Text = "Show Health",
				Default = _T,
				Callback = function(av)
					G.ESPShowHP = av
				end,
			})
			au:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Description = "Only show ESP on whoever is closest to you",
				Default = _F,
				Callback = function(av)
					G.ESPNearestOnly = av
				end,
			})
			au:AddToggle("ShowLocalESP", {
				Text = "Local Player ESP",
				Description = "See ESP on your own character too",
				Default = _F,
				Callback = function(av)
					G.ShowLocalESP = av
				end,
			})
			au:AddSlider("ESPDist", {
				Text = "ESP Distance",
				Description = "How far ESP shows",
				Default = 1500,
				Min = 100,
				Max = 5000,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(av)
					G.ESPDist = _tn(av) or 1500
				end,
			})
			au:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Description = "Comma separated usernames to leave off",
				Default = "",
				Placeholder = "user1, user2",
				Callback = function(av)
					G.ESPWhitelist = _ts(av or "")
				end,
			})
		end
		do
			local au = at:AddGroupbox("Positions & Safety", "map-pin")
			au:AddButton({
				Text = "Save Position",
				Callback = function()
					local av = O()
					if av then
						G.SavedSpot = av.CFrame
						E:Notify({ Title = "Position Saved", Description = "Saved your current CFrame", Time = 2 })
					else
						E:Notify({ Title = "Save Position", Description = "You don't have a character right now", Time = 3 })
					end
				end,
			})
			au:AddButton({
				Text = "TP to Saved",
				Callback = function()
					local av = O()
					if av and G.SavedSpot then
						av.CFrame = G.SavedSpot
					else
						E:Notify({ Title = "TP to Saved", Description = "No saved position or character unavailable", Time = 3 })
					end
				end,
			})
			au:AddToggle("TPOnDeath", {
				Text = "TP Back on Death",
				Default = _F,
				Callback = function(av)
					G.TPOnDeath = av
					M("TPOnDeath")
					if av and D then
						H.TPOnDeath = D.CharacterAdded:Connect(function(aw)
							local ax = aw:WaitForChild("HumanoidRootPart", 5)
							if ax and G.LastDeathPos then
								_tkw(0.2)
								ax.CFrame = G.LastDeathPos
							end
							local ay = aw:WaitForChild("Humanoid", 5)
							if ay then
								ay.Died:Connect(function()
									if ax and ax.Parent then
										G.LastDeathPos = ax.CFrame
									end
								end)
							end
						end)
					end
				end,
			})
			au:AddToggle("AutoTPHP", {
				Text = "Auto Escape Low HP",
				Description = "Auto-escape to your saved spot when low HP",
				Default = _F,
				Callback = function(av)
					G.AutoTPHP = av
					M("AutoTPHP")
					if av then
						H.AutoTPHP = l.Heartbeat:Connect(function()
							local aw = P()
							local ax = O()
							if aw and ax and aw.MaxHealth > 0 and G.SavedSpot then
								local ay = (aw.Health / aw.MaxHealth) * 100
								if ay > 0 and ay <= G.AutoTPSafe then
									ax.CFrame = G.SavedSpot
								end
							end
						end)
					end
				end,
			})
			au:AddSlider("AutoTPSafe", {
				Text = "Retreat HP %",
				Description = "Health percent Auto Retreat kicks in at",
				Default = 30,
				Min = 10,
				Max = 80,
				Decimals = 0,
				Suffix = "%",
				Callback = function(av)
					G.AutoTPSafe = _tn(av) or 30
				end,
			})
			au:AddToggle("NearbyNotifier", {
				Text = "Nearby Notifier",
				Default = _F,
				Callback = function(av)
					G.NearbyNotifier = av
					if av then
						R("NearbyNotifier", 1.0, function()
							local aw = O()
							if not aw then
								return
							end
							for _, ax in _ip(e:GetPlayers()) do
								if ax ~= D and ax.Character then
									local r = ax.Character:FindFirstChild("HumanoidRootPart")
									if r then
										local d = (r.Position - aw.Position).Magnitude
										if d <= G.NearbyDist then
											if not K.NotifiedPlayers[ax] then
												K.NotifiedPlayers[ax] = _T
												E:Notify({
													Title = "Nearby Player",
													Description = _sf("%s is %.0f studs away", ax.DisplayName, d),
													Time = 3,
												})
											end
										else
											K.NotifiedPlayers[ax] = nil
										end
									end
								end
							end
						end)
					else
						M("NearbyNotifier")
						table.clear(K.NotifiedPlayers)
					end
				end,
			})
			au:AddSlider("NearbyDist", {
				Text = "Alert Range",
				Default = 250,
				Min = 30,
				Max = 1000,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(av)
					G.NearbyDist = _tn(av) or 250
				end,
			})
			au:AddButton({
				Text = "Kill Self",
				Description = "Resets your character",
				Callback = function()
					local av = P()
					if av then
						av.Health = 0
					end
				end,
			})
		end
		do
			local au = at:AddGroupbox("Server & Anti-AFK", "server")
			au:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Description = "Prevent being kicked for inactivity",
				Default = _F,
				Callback = function(av)
					G.AntiAFK = av
					M("AntiAFK")
					if av and D and D.Idled then
						H.AntiAFK = D.Idled:Connect(function()
							L("AntiAFK", function()
								B:CaptureController()
								B:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			au:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Which server a hop picks",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(av)
					G.HopTo = av or "Random"
				end,
			})
			au:AddButton({
				Text = "Rejoin Server",
				Description = "Rejoins this same server",
				Callback = function()
					L("Rejoin", function()
						u:TeleportToPlaceInstance(game.PlaceId, game.JobId, D)
					end)
				end,
			})
			au:AddButton({
				Text = "Server Hop",
				Description = "Joins another server based on Hop To",
				Callback = function()
					ah(G.HopTo)
				end,
			})
		end
		E:OnUnload(function()
			for k in _pr(G) do
				if type(G[k]) == "boolean" then
					G[k] = _F
				end
			end
			for au in _pr(H) do
				M(au)
			end
			aa()
			ab()
			ac()
			ad()
			Z()
			ag()
			local au = Q()
			if au and K.FOV ~= nil then
				au.FieldOfView = K.FOV
			end
			if D and K.CameraMode ~= nil then
				D.CameraMode = K.CameraMode
				D.CameraMinZoomDistance = K.CameraMinZoom or 0.5
			end
		end)
		local S =
			{ Unloaded = _F, Connections = H, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = G }
		local function au(av, aw)
			if type(G) == "table" and G[av] ~= nil then
				return G[av]
			end
			local ax = E and E.Flags or {}
			if ax[av] ~= nil then
				return ax[av]
			end
			local ay = E and E.Options and E.Options[av]
			if type(ay) == "table" and ay.Value ~= nil then
				return ay.Value
			end
			return aw
		end
		local av = {
			CLEAN_SLUG = F,
			Library = E,
			Window = aj,
			Tabs = ai,
			S = S,
			safeCall = L,
			getFlag = au,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			UserInputService = o,
			Lighting = q,
			TeleportService = u,
			HttpService = A,
			VirtualUser = B,
			VirtualInputManager = C,
			LocalPlayer = D,
			State = G,
			Connections = H,
			WarnedTags = I,
			EspObjects = J,
			SavedOriginals = K,
			clearConnection = M,
			getCharacter = N,
			getRoot = O,
			getHumanoid = P,
			getCamera = Q,
			startWorkerLoop = R,
			tapKey = T,
			findNearestOpponent = U,
			findShotFeedbackLabel = V,
			findActiveShotMeterRatio = W,
			applyGlideVelocity = X,
			isPlayingAnimMatch = Y,
			restoreHumanoidState = Z,
			cleanupFly = aa,
			cleanupFreeCam = ab,
			cleanupNoclip = ac,
			cleanupESP = ad,
			parseWhitelist = ae,
			updateESP = af,
			restoreLighting = ag,
			serverHop = ah,
			BasketballCategory = ak,
			ShootingTab = al,
			DribbleTab = am,
			GuardTab = an,
			PlayerCategory = ao,
			MovementTab = ap,
			CameraTab = aq,
			ESPTab = ar,
			MiscCategory = as,
			UtilityTab = at,
		}
		do
			local aw = (function()
				return function(ax)
					assert(type(ax) == "table", "[RH2_The_Journey_BETA:01] ctx table required")
					local ay = type(ax.Library) == "table" and ax.Library or nil
					local az = type(ax.Window) == "table" and ax.Window or nil
					local aA = type(ax.Tabs) == "table" and ax.Tabs or {}
					local S = type(ax.S) == "table" and ax.S or {}
					local aB = type(ax.State) == "table" and ax.State or (type(S.State) == "table" and S.State or {})
					local aC = type(ax.Connections) == "table" and ax.Connections
						or (type(S.Connections) == "table" and S.Connections or {})
					local aD = type(ax.SavedOriginals) == "table" and ax.SavedOriginals or {}
					ax.S = S
					ax.State = aB
					ax.Connections = aC
					ax.SavedOriginals = aD
					local aE = type(ax.safeCall) == "function" and ax.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							return _pc(fn, ...)
						end
					local aF = type(ax.getFlag) == "function" and ax.getFlag
						or function(aG, aH)
							if type(aB) == "table" and aB[aG] ~= nil then
								return aB[aG]
							end
							if type(ay) == "table" then
								local aI = _rg(ay, "Flags")
								if type(aI) == "table" and aI[aG] ~= nil then
									return aI[aG]
								end
								local aJ = _rg(ay, "Options")
								if type(aJ) == "table" and type(aJ[aG]) == "table" and aJ[aG].Value ~= nil then
									return aJ[aG].Value
								end
								local aK = _rg(ay, "Toggles")
								if type(aK) == "table" and type(aK[aG]) == "table" and aK[aG].Value ~= nil then
									return aK[aG].Value
								end
							end
							return aH
						end
					local aG = type(ax.clearConnection) == "function" and ax.clearConnection
						or function(aH)
							local aI = aC[aH]
							if aI then
								if
									_tf(aI) == "RBXScriptConnection"
									or (type(aI) == "table" and type(aI.Disconnect) == "function")
								then
									_pc(aI.Disconnect, aI)
								end
								aC[aH] = nil
							end
						end
					local aH = type(ax.CLEAN_SLUG) == "string" and ax.CLEAN_SLUG or "RH2_The_Journey_BETA"
					local function aI(aJ, aK)
						if _tf(aK) == "Instance" then
							return aK
						end
						if game and type(game.GetService) == "function" then
							local ok, aL = _pc(game.GetService, game, aJ)
							if ok and _tf(aL) == "Instance" then
								return aL
							end
						end
						return nil
					end
					local aJ = aI("Players", ax.Players)
					local aK = aI("ReplicatedStorage", ax.ReplicatedStorage)
					local aL = aI("RunService", ax.RunService)
					local aM = aI("UserInputService", ax.UserInputService)
					local aN = aI("VirtualInputManager", ax.VirtualInputManager)
					local aO = aI("VirtualUser", ax.VirtualUser)
					local aP = aI("Lighting", ax.Lighting)
					local aQ = aI("TeleportService", ax.TeleportService)
					local aR = aI("HttpService", ax.HttpService)
					local aS = aI("TweenService", ax.TweenService)
					local aT = aI("Stats", ax.Stats)
					local aU = aI("GuiService", ax.GuiService)
					local aV = aI("ScriptContext", ax.ScriptContext)
					local aW = aI("CoreGui", ax.CoreGui)
					local aX = aI("LogService", ax.LogService)
					local aY = ax.LocalPlayer or (aJ and aJ.LocalPlayer) or nil
					local aZ = aA.ShootingTab or ax.ShootingTab
					local a0 = aA.DribbleTab or ax.DribbleTab
					local a3 = aA.GuardTab or ax.GuardTab
					local a4 = aA.MovementTab or ax.MovementTab
					local a5 = aA.CameraTab or ax.CameraTab
					local a6 = aA.ESPTab or ax.ESPTab
					local a7 = aA.UtilityTab or ax.UtilityTab
					S.StepHooks = type(S.StepHooks) == "table" and S.StepHooks or {}
					S.RenderHooks = type(S.RenderHooks) == "table" and S.RenderHooks or {}
					S.UnloadHooks = type(S.UnloadHooks) == "table" and S.UnloadHooks or {}
					S.TempConnections = type(S.TempConnections) == "table" and S.TempConnections or {}
					S.Hooks = type(S.Hooks) == "table" and S.Hooks or {}
					S.Remotes = type(S.Remotes) == "table" and S.Remotes or {}
					local a8 = type(ax.RemotesExt) == "table" and ax.RemotesExt or {}
					local a9 = type(ax.HooksExt) == "table" and ax.HooksExt or {}
					local a_ = type(ax.ShootingExt) == "table" and ax.ShootingExt or {}
					local ba = type(ax.Framework) == "table" and ax.Framework or {}
					ax.RemotesExt = a8
					ax.HooksExt = a9
					ax.Hooks = ax.Hooks or a9
					ax.ShootingExt = a_
					ax.Framework = ba
					local bc = type(ba.ExecBridge) == "table" and ba.ExecBridge or {}
					local bd = type(ba.ModuleRegistry) == "table" and ba.ModuleRegistry or {}
					local be = type(ba.ServerBrowser) == "table" and ba.ServerBrowser or {}
					local bf = type(ba.UIHelpers) == "table" and ba.UIHelpers or {}
					local bh = type(ba.ESPBridge) == "table" and ba.ESPBridge or {}
					ba.ExecBridge = bc
					ba.ModuleRegistry = bd
					ba.ServerBrowser = be
					ba.UIHelpers = bf
					ba.ESPBridge = bh
					local function bi(bj, bk, bl, bm)
						if type(ay) == "table" and type(ay.Notify) == "function" then
							_pc(
								ay.Notify,
								ay,
								{ Title = _ts(bj or "Katalyst"), Description = _ts(bk or ""), Time = _tn(bl) or 3, Type = bm }
							)
						end
					end
					local function bj(bk)
						if type(ay) ~= "table" or type(bk) ~= "string" or bk == "" then
							return _F
						end
						local bl = _rg(ay, "Options")
						local bm = _rg(ay, "Toggles")
						if type(bl) == "table" and bl[bk] ~= nil then
							return _F
						end
						if type(bm) == "table" and bm[bk] ~= nil then
							return _F
						end
						return _T
					end
					local bk = {}
					local function bl(bm, bn)
						if type(ay) ~= "table" or type(bm) ~= "string" or bm == "" then
							return _F
						end
						if bk[bm] then
							return _F
						end
						local bo = _rg(ay, "Options")
						local bq = _rg(ay, "Toggles")
						local bs = (type(bo) == "table" and bo[bm]) or (type(bq) == "table" and bq[bm]) or nil
						if type(bs) == "table" and type(bs.SetValue) == "function" and bs.Value ~= bn then
							bk[bm] = _T
							local ok = _pc(bs.SetValue, bs, bn)
							bk[bm] = nil
							return ok
						end
						return _F
					end
					local bm = {}
					local function bn(bo, bq)
						if not bq then
							return nil
						end
						if type(bo) == "string" and bo ~= "" then
							aG(bo)
							aC[bo] = bq
						end
						_tin(bm, bq)
						return bq
					end
					do
						local bo = type(ax.Exec) == "table" and ax.Exec or nil
						local bq = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						local bs = nil
						if type(bq) == "function" then
							local bt, bu = _pc(bq)
							if bt and type(bu) == "table" then
								bs = bu
							end
						end
						local function bt(bu)
							if type(bu) ~= "string" or bu == "" then
								return nil
							end
							if type(bo) == "table" then
								local ev = _rg(bo, bu)
								if ev ~= nil then
									return ev
								end
							end
							if type(bs) == "table" then
								local gv = _rg(bs, bu)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bu)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						bc.resolveExec = bt
						bc.gEnv = bs
						bc.getgenv = bq
						bc.hookmetamethod = bt("hookmetamethod")
						bc.hookfunction = bt("hookfunction") or bt("replaceclosure")
						bc.restorefunction = bt("restorefunction")
						bc.getgc = bt("getgc")
						bc.filtergc = bt("filtergc")
						bc.getconnections = bt("getconnections")
						bc.newcclosure = bt("newcclosure") or function(fn)
							return fn
						end
						bc.checkcaller = bt("checkcaller") or function()
							return _F
						end
						bc.islclosure = bt("islclosure") or function()
							return _T
						end
						bc.iscclosure = bt("iscclosure") or function()
							return _F
						end
						bc.getnamecallmethod = bt("getnamecallmethod")
						bc.getrawmetatable = bt("getrawmetatable")
						bc.setreadonly = bt("setreadonly")
						bc.isreadonly = bt("isreadonly")
						bc.make_writeable = bt("make_writeable")
						bc.getnilinstances = bt("getnilinstances")
						bc.gethiddenproperty = bt("gethiddenproperty")
						bc.sethiddenproperty = bt("sethiddenproperty")
						bc.fireproximityprompt = bt("fireproximityprompt")
						bc.firetouchinterest = bt("firetouchinterest")
						bc.fireclickdetector = bt("fireclickdetector")
						bc.firesignal = bt("firesignal")
						bc.replicatesignal = bt("replicatesignal")
						bc.getthreadidentity = bt("getthreadidentity") or bt("getidentity")
						bc.setthreadidentity = bt("setthreadidentity")
							or bt("set_thread_identity")
							or bt("setthreadcontext")
						bc.getcallingscript = bt("getcallingscript")
						bc.cloneref = bt("cloneref") or bt("clonereference") or function(bu)
							return bu
						end
						bc.getrenv = bt("getrenv")
						bc.getsenv = bt("getsenv")
						bc.gethui = bt("gethui")
						bc.isfile = bt("isfile")
						bc.readfile = bt("readfile")
						bc.writefile = bt("writefile")
						bc.appendfile = bt("appendfile")
						bc.delfile = bt("delfile")
						bc.listfiles = bt("listfiles")
						bc.makefolder = bt("makefolder")
						bc.isfolder = bt("isfolder")
						bc.getcustomasset = bt("getcustomasset") or bt("getsynasset")
						bc.loadstring = bt("loadstring")
						bc.queue_on_teleport = bt("queue_on_teleport") or bt("queueonteleport")
						bc.setclipboard = bt("setclipboard") or bt("toclipboard")
						bc.setfpscap = bt("setfpscap")
						bc.mouse1press = bt("mouse1press")
						bc.mouse1release = bt("mouse1release")
						bc.mousemoverel = bt("mousemoverel")
						bc.keypress = bt("keypress")
						bc.keyrelease = bt("keyrelease")
						bc.Drawing = bt("Drawing")
						bc.raknet = bt("raknet")
						bc.identifyexecutor = bt("identifyexecutor") or bt("getexecutorname")
						local bu = bt("syn")
						local bw = bt("http")
						local bx = bt("fluxus")
						bc.request = bt("request")
							or (type(bu) == "table" and _rg(bu, "request"))
							or (type(bw) == "table" and _rg(bw, "request"))
							or bt("http_request")
							or (type(bx) == "table" and _rg(bx, "request"))
						if
							type(bu) == "table"
							and type(_rg(bu, "queue_on_teleport")) == "function"
							and not bc.queue_on_teleport
						then
							bc.queue_on_teleport = _rg(bu, "queue_on_teleport")
						end
						local by = type(debug) == "table" and debug or nil
						bc.getinfo = (by and type(by.getinfo) == "function" and by.getinfo) or bt("getinfo")
						bc.getconstants = (by and type(by.getconstants) == "function" and by.getconstants)
							or bt("getconstants")
						bc.setconstant = (by and type(by.setconstant) == "function" and by.setconstant)
							or bt("setconstant")
						function bc.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return 0
						end
						function bc.notify(bz, bA, bB, bC)
							bi(bz, bA, bB, bC)
						end
						function bc.notifyDeferred(bz, bA, bB, bC)
							task.defer(function()
								bi(bB or "Katalyst", bz, bA or 3, bC)
							end)
						end
						function bc.clonerefSafe(bz)
							if _tf(bz) ~= "Instance" then
								return bz
							end
							if type(bc.cloneref) == "function" then
								local ok, bA = _pc(bc.cloneref, bz)
								if ok and _tf(bA) == "Instance" then
									return bA
								end
							end
							return bz
						end
						function bc.getServiceSafe(bz)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bA = _pc(game.GetService, game, bz)
							if ok and _tf(bA) == "Instance" then
								return bc.clonerefSafe(bA)
							end
							return nil
						end
						function bc.withThreadIdentity(bz, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local bA = nil
							if type(bc.getthreadidentity) == "function" then
								local bB, id = _pc(bc.getthreadidentity)
								if bB then
									bA = id
								end
							end
							if type(bc.setthreadidentity) == "function" and type(bz) == "number" then
								_pc(bc.setthreadidentity, bz)
							end
							local bB = table.pack(_pc(fn, ...))
							if type(bc.setthreadidentity) == "function" and bA ~= nil then
								_pc(bc.setthreadidentity, bA)
							end
							return table.unpack(bB, 1, bB.n)
						end
						function bc.getGuiParent()
							if type(bc.gethui) == "function" then
								local bz, bA = _pc(bc.gethui)
								if bz and _tf(bA) == "Instance" then
									return bA
								end
							end
							local bz = aW or bc.getServiceSafe("CoreGui")
							if _tf(bz) == "Instance" then
								return bz
							end
							if aY and type(aY.FindFirstChildOfClass) == "function" then
								local bA, pg = _pc(aY.FindFirstChildOfClass, aY, "PlayerGui")
								if bA and _tf(pg) == "Instance" then
									return pg
								end
							end
							return nil
						end
						function bc.getExecutorLabel()
							if type(bc.identifyexecutor) ~= "function" then
								return "Unknown Executor"
							end
							local ok, bz, bA = _pc(bc.identifyexecutor)
							if not ok or not bz then
								return "Unknown Executor"
							end
							local bB = _ts(bz)
							if bA ~= nil and _ts(bA) ~= "" then
								return bB .. " " .. _ts(bA)
							end
							return bB
						end
						function bc.getMemoryUsageMb()
							if not aT or type(aT.GetTotalMemoryUsageMb) ~= "function" then
								return nil
							end
							local ok, mb = _pc(aT.GetTotalMemoryUsageMb, aT)
							if ok and type(mb) == "number" then
								return mb
							end
							return nil
						end
						function bc.copyToClipboard(bz, bA)
							if type(bc.setclipboard) ~= "function" then
								bi(bA or "Clipboard", "Executor missing setclipboard", 2, "Error")
								return _F
							end
							local ok = _pc(bc.setclipboard, _ts(bz or ""))
							if ok then
								bi(bA or "Clipboard", "Copied: " .. _ts(bz or ""), 2, "Success")
							else
								bi(bA or "Clipboard", "Couldn't copy it", 2, "Error")
							end
							return ok
						end
						function bc.ensureFolder(bz)
							if type(bc.makefolder) ~= "function" then
								return _F
							end
							local bA = ""
							for bB in _ts(bz or ""):gmatch("[^/\\]+") do
								bA = (bA == "") and bB or (bA .. "/" .. bB)
								_pc(function()
									if type(bc.isfolder) == "function" and bc.isfolder(bA) then
										return
									end
									bc.makefolder(bA)
								end)
							end
							return bA ~= ""
						end
						function bc.readJsonFile(bz, bA)
							if type(bc.isfile) ~= "function" or type(bc.readfile) ~= "function" or not aR then
								return bA
							end
							local bB, bC = _pc(bc.isfile, bz)
							if not bB or not bC then
								return bA
							end
							local bD, bE = _pc(bc.readfile, bz)
							if not bD or type(bE) ~= "string" or #bE == 0 then
								return bA
							end
							local bF, bG = _pc(aR.JSONDecode, aR, bE)
							if bF and type(bG) == "table" then
								return bG
							end
							return bA
						end
						function bc.writeJsonFile(bz, bA)
							if type(bc.writefile) ~= "function" or not aR then
								return _F
							end
							local bB = _ts(bz or ""):match("^(.*)[/\\]")
							if bB and bB ~= "" then
								bc.ensureFolder(bB)
							end
							local bC, bD = _pc(aR.JSONEncode, aR, bA)
							if not bC or type(bD) ~= "string" then
								return _F
							end
							return _pc(bc.writefile, bz, bD)
						end
						function bc.getAutoloadPath(bz, bA)
							local bB = bz or ("KatalystHub/" .. aH)
							if bA and aY then
								local bC, bD = _pc(function()
									return aY.UserId
								end)
								if bC and bD ~= nil then
									return bB .. "/autoload_" .. _ts(bD) .. ".txt"
								end
							end
							return bB .. "/autoload.txt"
						end
						function bc.readAutoloadName(bz)
							if type(bc.readfile) ~= "function" then
								return nil, _F
							end
							for _, bA in _ip({ _T, _F }) do
								local bB = bc.getAutoloadPath(bz, bA)
								local bC, bD = _pc(bc.readfile, bB)
								if bC and type(bD) == "string" then
									local bE = bD:match("^%s*(.-)%s*$")
									if bE and bE ~= "" then
										return bE, bA
									end
								end
							end
							return nil, _F
						end
						function bc.clearAutoload(bz)
							if type(bc.delfile) ~= "function" then
								return _F
							end
							_pc(bc.delfile, bc.getAutoloadPath(bz, _T))
							_pc(bc.delfile, bc.getAutoloadPath(bz, _F))
							if type(ay) == "table" then
								ay.AutoloadName = nil
							end
							bi("Configs", "Autoload cleared", 3, "Info")
							return _T
						end
						function bc.filterConfigKey(bz)
							if type(bz) ~= "string" or bz == "" then
								return _F
							end
							if bz:find("^_ZeroColor_") or bz:find("^_ZeroFav") then
								return _F
							end
							if bz:sub(1, 2) == "__" or bz:sub(1, 5) == "_Zero" then
								return _F
							end
							return _T
						end
						function bc.serializeValue(bz)
							local t = _tf(bz)
							if t == "Color3" then
								return { __t = "Color3", r = bz.R, g = bz.G, b = bz.B }
							elseif t == "EnumItem" then
								return { __t = "Enum", v = _ts(bz) }
							end
							return bz
						end
						function bc.deserializeValue(bz)
							if type(bz) ~= "table" then
								return bz
							end
							if bz.__t == "Color3" then
								return _cn(
									_tn(bz.r or bz[1] or bz["1"]) or 0,
									_tn(bz.g or bz[2] or bz["2"]) or 0,
									_tn(bz.b or bz[3] or bz["3"]) or 0
								)
							elseif bz.__t == "Enum" then
								local bA = bz.v or bz[1] or bz["1"]
								if type(bA) ~= "string" then
									return nil
								end
								local bB, bC = _pc(function()
									local bD = Enum
									local bE = 0
									for bF in string.gmatch(bA, "[^%.]+") do
										bE += 1
										if bE > 1 then
											bD = bD[bF]
										end
									end
									return bD
								end)
								if bB and bC ~= nil then
									return bC
								end
								return nil
							end
							return bz
						end
						function bc.tablesEqualJson(bz, bA)
							if bz == bA then
								return _T
							end
							if type(bz) ~= "table" or type(bA) ~= "table" or not aR then
								return _F
							end
							local bB, bC = _pc(aR.JSONEncode, aR, bz)
							local bD, bE = _pc(aR.JSONEncode, aR, bA)
							if bB and bD then
								return bC == bE
							end
							return _F
						end
						function bc.httpGetJson(bz)
							if type(bc.request) == "function" and aR then
								local bA, bB = _pc(bc.request, { Url = bz, Method = "GET" })
								if
									bA
									and type(bB) == "table"
									and _tn(bB.StatusCode) == 200
									and type(bB.Body) == "string"
								then
									local bC, bD = _pc(aR.JSONDecode, aR, bB.Body)
									if bC and type(bD) == "table" then
										return _T, bD
									end
								end
							end
							if game and type(game.HttpGet) == "function" and aR then
								local bA, bB = _pc(game.HttpGet, game, bz)
								if bA and type(bB) == "string" then
									local bC, bD = _pc(aR.JSONDecode, aR, bB)
									if bC and type(bD) == "table" then
										return _T, bD
									end
								end
							end
							return _F, nil
						end
						function bc.postJson(bz, bA)
							if type(bc.request) ~= "function" or not aR then
								return _F
							end
							local bB, bC = _pc(aR.JSONEncode, aR, bA)
							if not bB or type(bC) ~= "string" then
								return _F
							end
							local bD, bE = _pc(
								bc.request,
								{ Url = bz, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bC }
							)
							if bD and type(bE) == "table" then
								return bE.StatusCode == 200 or bE.StatusCode == nil
							end
							return _F
						end
						function bc.loadImageAsset(bz, bA, bB)
							if
								type(bc.request) ~= "function"
								or type(bc.writefile) ~= "function"
								or type(bc.getcustomasset) ~= "function"
							then
								return nil
							end
							local bC, bD = _pc(bc.request, { Url = bz, Method = "GET" })
							if
								not bC
								or type(bD) ~= "table"
								or _tn(bD.StatusCode) ~= 200
								or type(bD.Body) ~= "string"
							then
								return nil
							end
							local bE = (bB or ("KatalystHub/" .. aH)) .. "/assets"
							bc.ensureFolder(bE)
							local bF = bE .. "/" .. _ts(bA or "image") .. ".png"
							local bG = _pc(bc.writefile, bF, bD.Body)
							if not bG then
								return nil
							end
							local bH, bI = _pc(bc.getcustomasset, bF)
							if bH and bI then
								return bI
							end
							return nil
						end
						function bc.getCompatibilityMatrix()
							local bz = {
								{ name = "writefile", fn = bc.writefile },
								{ name = "readfile", fn = bc.readfile },
								{ name = "isfile", fn = bc.isfile },
								{ name = "makefolder", fn = bc.makefolder },
								{ name = "delfile", fn = bc.delfile },
								{ name = "listfiles", fn = bc.listfiles },
								{ name = "getcustomasset", fn = bc.getcustomasset },
								{ name = "loadstring", fn = bc.loadstring },
								{ name = "hookmetamethod", fn = bc.hookmetamethod },
								{ name = "hookfunction", fn = bc.hookfunction },
								{ name = "getnamecallmethod", fn = bc.getnamecallmethod },
								{ name = "newcclosure", fn = bc.newcclosure },
								{ name = "checkcaller", fn = bc.checkcaller },
								{ name = "getgc", fn = bc.getgc },
								{ name = "getconnections", fn = bc.getconnections },
								{ name = "getsenv", fn = bc.getsenv },
								{ name = "getthreadidentity", fn = bc.getthreadidentity },
								{ name = "setthreadidentity", fn = bc.setthreadidentity },
								{ name = "cloneref", fn = bt("cloneref") },
								{ name = "gethui", fn = bc.gethui },
								{ name = "setclipboard", fn = bc.setclipboard },
								{ name = "setfpscap", fn = bc.setfpscap },
								{ name = "request", fn = bc.request },
							}
							local bA = 0
							local bB = {}
							local bC = {}
							for _, bD in _ip(bz) do
								local ok = type(bD.fn) == "function"
								if ok then
									bA += 1
								else
									_tin(bB, bD.name)
								end
								bC[bD.name] = ok
							end
							return { passed = bA, total = #bz, missing = bB, details = bC, executor = bc.getExecutorLabel() }
						end
					end
					do
						local bo = {}
						local bq = {}
						bd.Cache = type(bd.Cache) == "table" and bd.Cache or {}
						bd.Loaders = type(bd.Loaders) == "table" and bd.Loaders or {}
						bd.Fallback = bd.Fallback or nil
						function bd.Register(bs, bt)
							if type(bs) ~= "string" or type(bt) ~= "function" then
								return _F
							end
							bd.Loaders[bs] = bt
							return _T
						end
						function bd.Require(bs)
							local bt = bd.Cache[bs]
							if bt ~= nil then
								if bt == bo or bt == bq then
									return nil
								end
								return bt
							end
							local bu = bd.Loaders[bs]
							if not bu then
								if type(bd.Fallback) == "function" then
									return bd.Fallback(bs)
								end
								local bw = type(bs) == "string" and ('"' .. bs .. '"') or _ts(bs)
								error("Tried to require " .. bw .. ", but no such module has been registered")
							end
							bd.Cache[bs] = bo
							local bw = bu(bd.Require, bd.Cache, bd, bd.Loaders)
							bd.Cache[bs] = (bw ~= nil) and bw or bq
							return bw
						end
						function bd.ClearCache()
							table.clear(bd.Cache)
						end
						function bd.ResolveInstancePath(bs)
							if _tf(bs) == "Instance" then
								return bs
							end
							local bt = game
							for bu in _ts(bs or ""):gmatch("[^%.]+") do
								if not bt then
									return nil
								end
								if bu ~= "game" then
									if type(bt.FindFirstChild) == "function" then
										local ok, bw = _pc(bt.FindFirstChild, bt, bu)
										bt = ok and bw or nil
									else
										return nil
									end
								end
							end
							return bt
						end
						function bd.ElevatedRequire(...)
							local bs = table.pack(...)
							local bt = {}
							local bu = _F
							local bw = require
							if type(bw) ~= "function" then
								return nil
							end
							_tks(function()
								if type(bc.setthreadidentity) == "function" then
									_pc(bc.setthreadidentity, 8)
								end
								for i = 1, bs.n do
									local bx = bd.ResolveInstancePath(bs[i])
									if _tf(bx) == "Instance" and bx:IsA("ModuleScript") then
										local by, bz = _pc(bw, bx)
										if by then
											bt[i] = bz
										end
									end
								end
								bu = _T
							end)
							local bx = bc.now()
							local by = 0
							while not bu and (bc.now() - bx) < 15 and by < 900 and not S.Unloaded do
								by += 1
								_tkw()
							end
							return table.unpack(bt, 1, bs.n)
						end
						function bd.FormatDuration(bs)
							local s = _mx(0, _mf(_tn(bs) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						function bd.FormatCompactDuration(bs)
							local s = _mx(0, _mf(_tn(bs) or 0))
							if s >= 3600 then
								return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
							elseif s >= 60 then
								return _ts(_mf(s / 60)) .. "m"
							end
							return _ts(s) .. "s"
						end
						function bd.AnonymizePlayerNames(bs)
							local bt = _ts(bs or "")
							if not aJ or type(aJ.GetPlayers) ~= "function" then
								return bt
							end
							local bu, bw = _pc(aJ.GetPlayers, aJ)
							if not bu or type(bw) ~= "table" then
								return bt
							end
							for _, bx in _ip(bw) do
								if _tf(bx) == "Instance" then
									for _, by in _ip({ bx.Name, bx.DisplayName }) do
										if type(by) == "string" and #by >= 3 then
											local bz = by:gsub("[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%0")
											local bA = (bx == aY) and "me" or "a player"
											bt = bt:gsub(bz, bA)
										end
									end
								end
							end
							return bt
						end
						function bd.InspectAttributes(bs, bt)
							local bu = {}
							if _tf(bs) ~= "Instance" or type(bs.GetAttributes) ~= "function" then
								return bu
							end
							local ok, bw = _pc(bs.GetAttributes, bs)
							if not ok or type(bw) ~= "table" then
								return bu
							end
							local bx = _tn(bt) or 12
							local by = {}
							for k, v in _pr(bw) do
								_tin(by, _ts(k) .. "=" .. _ts(v):sub(1, 40))
							end
							table.sort(by)
							while #by > bx do
								_trm(by)
							end
							return by
						end
						function bd.InspectModule(bs)
							local bt = bd.ResolveInstancePath(bs)
							if _tf(bt) ~= "Instance" or not bt:IsA("ModuleScript") then
								return "No module at " .. _ts(bs)
							end
							local bu = require
							if type(bu) ~= "function" then
								return "require unavailable"
							end
							local bw, bx = _pc(bu, bt)
							if not bw then
								return "That module wouldn't load: " .. _ts(bx):sub(1, 120)
							end
							if type(bx) ~= "table" then
								return bt:GetFullName() .. " = " .. _ts(bx):sub(1, 80)
							end
							local by = {}
							for k, v in _pr(bx) do
								if #by >= 24 then
									_tin(by, "(cut here)")
									break
								end
								_tin(by, _ts(k) .. " (" .. _tf(v) .. ")")
							end
							if #by == 0 then
								return "It holds an empty table"
							end
							return _tcc(by, "\n")
						end
						function bd.CreatePRNG(bs)
							local a = 1103515245
							local c = 12345
							local m = 99999999
							local bt = (_tn(bs) or 1) % 2147483648
							local bu = 1
							return function(bw, bx)
								local lo = _tn(bw) or 1
								local hi = _tn(bx) or 100
								local by = a * bt + c
								local bz = by % m + bu
								bu += 1
								bt = bz
								c = by % 4859 * m % 5781
								if hi <= lo then
									return lo
								end
								return lo + (bz % (hi - lo + 1))
							end
						end
					end
					do
						local bo = S.Remotes
						bo.Cache = type(bo.Cache) == "table" and bo.Cache or {}
						bo.Aliases = type(bo.Aliases) == "table" and bo.Aliases or {}
						bo.CourtCache = type(bo.CourtCache) == "table" and bo.CourtCache
							or { LastScan = 0, Hoops = {}, Balls = {} }
						bo.MissingWarned = type(bo.MissingWarned) == "table" and bo.MissingWarned or {}
						a8.State = bo
						a8.Cache = bo.Cache
						a8.Aliases = bo.Aliases
						a8.CourtCache = bo.CourtCache
						local function bq(bs, bt, bu)
							if _tf(bs) ~= "Instance" or type(bt) ~= "string" then
								return nil
							end
							if type(bs.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, bw = _pc(bs.FindFirstChild, bs, bt, bu == _T)
							if ok and _tf(bw) == "Instance" then
								return bw
							end
							return nil
						end
						local function bs(bt, bu)
							if _tf(bt) ~= "Instance" or type(bu) ~= "string" then
								return nil
							end
							if type(bt.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local ok, bw = _pc(bt.FindFirstChildOfClass, bt, bu)
							if ok and _tf(bw) == "Instance" then
								return bw
							end
							return nil
						end
						local function bt(bu, bw, bx)
							if _tf(bu) ~= "Instance" or type(bw) ~= "string" then
								return nil
							end
							if type(bu.FindFirstChildWhichIsA) ~= "function" then
								return nil
							end
							local ok, by = _pc(bu.FindFirstChildWhichIsA, bu, bw, bx == _T)
							if ok and _tf(by) == "Instance" then
								return by
							end
							return nil
						end
						local function bu(bw, bx)
							if _tf(bw) ~= "Instance" then
								return _F
							end
							if bx then
								return bw:IsA(bx)
							end
							return bw:IsA("RemoteEvent")
								or bw:IsA("RemoteFunction")
								or bw:IsA("UnreliableRemoteEvent")
								or bw:IsA("BindableEvent")
						end
						function a8.getCharacter(bw)
							local bx = bw or aY
							if _tf(bx) ~= "Instance" then
								return nil
							end
							local by, ch = _pc(function()
								return bx.Character
							end)
							if by and _tf(ch) == "Instance" then
								return ch
							end
							if workspace and type(workspace.FindFirstChild) == "function" then
								local bz = bq(workspace, "Humanoids", _F)
								if bz and type(bx.Name) == "string" then
									local bA = bq(bz, bx.Name, _F)
									if bA then
										return bA
									end
								end
							end
							return nil
						end
						function a8.getRH2HumanoidModel(bw)
							local bx = bw or aY
							if _tf(bx) ~= "Instance" or not workspace then
								return a8.getCharacter(bx)
							end
							local by = bq(workspace, "Humanoids", _F)
							if by then
								local bz, bA = _pc(function()
									return bx.Name
								end)
								if bz and type(bA) == "string" then
									local bB = bq(by, bA, _F)
									if bB then
										return bB
									end
								end
							end
							return a8.getCharacter(bx)
						end
						function a8.getGameplayHandlerScript(bw)
							local bx = a8.getRH2HumanoidModel(bw)
							if not bx then
								return nil
							end
							local by = bq(bx, "GameplayScripts", _F)
							if by then
								local bz = bq(by, "Gameplay.Handler", _F)
								if bz then
									return bz
								end
							end
							return bq(bx, "Gameplay.Handler", _T)
						end
						function a8.getRoot(bw)
							local c = bw or a8.getCharacter()
							if _tf(c) ~= "Instance" then
								return nil
							end
							local bx = bq(c, "HumanoidRootPart", _F)
							if bx and bx:IsA("BasePart") then
								return bx
							end
							if c:IsA("Model") then
								local by, bz = _pc(function()
									return c.PrimaryPart
								end)
								if by and _tf(bz) == "Instance" and bz:IsA("BasePart") then
									return bz
								end
							end
							return bt(c, "BasePart", _F)
						end
						function a8.getHumanoid(bw)
							local c = bw or a8.getCharacter()
							return bs(c, "Humanoid")
						end
						function a8.getAnimator(bw)
							local bx = a8.getHumanoid(bw)
							return bs(bx, "Animator")
						end
						function a8.getEquippedTool(bw)
							local c = bw or a8.getCharacter()
							return bs(c, "Tool")
						end
						function a8.getAttributeSafe(bw, bx)
							if _tf(bw) ~= "Instance" or type(bx) ~= "string" or type(bw.GetAttribute) ~= "function" then
								return nil
							end
							local ok, by = _pc(bw.GetAttribute, bw, bx)
							if ok then
								return by
							end
							return nil
						end
						function a8.setAttributeSafe(bw, bx, by)
							if _tf(bw) ~= "Instance" or type(bx) ~= "string" or type(bw.SetAttribute) ~= "function" then
								return _F
							end
							return _pc(bw.SetAttribute, bw, bx, by)
						end
						function a8.getInstancePath(bw, bx)
							if _tf(bw) ~= "Instance" then
								return _ts(bw)
							end
							local by = {}
							local bz = bw
							local bA = 0
							while bz and bz ~= bx and bz ~= game and bA < 32 do
								bA += 1
								_tin(by, 1, bz.Name .. ":" .. bz.ClassName)
								bz = bz.Parent
							end
							return _tcc(by, "/")
						end
						function a8.resolveWorldPosition(bw)
							local t = _tf(bw)
							if t == "Vector3" then
								return bw
							elseif t == "CFrame" then
								return bw.Position
							elseif t ~= "Instance" then
								return nil
							end
							if bw:IsA("Player") then
								bw = a8.getCharacter(bw)
								if not bw then
									return nil
								end
							end
							if bw:IsA("BasePart") then
								return bw.Position
							elseif bw:IsA("Model") then
								local bx, by = _pc(bw.GetPivot, bw)
								if bx and _tf(by) == "CFrame" then
									return by.Position
								end
							elseif bw:IsA("Attachment") then
								return bw.WorldPosition
							end
							local bx = bt(bw, "BasePart", _T)
							return bx and bx.Position or nil
						end
						function a8.toLocalSpace(bw, bx)
							local by = a8.resolveWorldPosition(bw)
							if not by then
								return nil
							end
							if _tf(bx) == "Instance" and bx:IsA("BasePart") then
								return bx.CFrame:PointToObjectSpace(by)
							end
							return by
						end
						function a8.getSearchRoots()
							local bw = {}
							if aK then
								_tin(bw, aK)
							end
							if workspace then
								_tin(bw, workspace)
							end
							local bx = a8.getRH2HumanoidModel(aY)
							if bx then
								_tin(bw, bx)
							end
							if aY then
								local by = a8.getCharacter(aY)
								if by and by ~= bx then
									_tin(bw, by)
								end
								local bp = bs(aY, "Backpack")
								if bp then
									_tin(bw, bp)
								end
								local pg = bs(aY, "PlayerGui")
								if pg then
									_tin(bw, pg)
								end
							end
							return bw
						end
						function a8.findRemote(bw, bx)
							if type(bw) ~= "string" or bw == "" then
								return nil
							end
							local by = _ts(bx or "ANY") .. "::" .. bw
							local bz = bo.Cache[by]
							if _tf(bz) == "Instance" and bz.Parent then
								return bz
							end
							bo.Cache[by] = nil
							local bA = _slw(bw)
							for _, bB in _ip(a8.getSearchRoots()) do
								if type(bB.GetDescendants) == "function" then
									local bC, bD = _pc(bB.GetDescendants, bB)
									if bC and type(bD) == "table" then
										for _, bE in _ip(bD) do
											if bu(bE, bx) and _slw(bE.Name) == bA then
												bo.Cache[by] = bE
												return bE
											end
										end
									end
								end
							end
							if type(bc.getnilinstances) == "function" then
								local bB, bC = _pc(bc.getnilinstances)
								if bB and type(bC) == "table" then
									for _, bD in _ip(bC) do
										if bu(bD, bx) and _slw(bD.Name) == bA then
											bo.Cache[by] = bD
											return bD
										end
									end
								end
							end
							return nil
						end
						function a8.findRemotesMatching(bw, bx)
							local by = {}
							local bz = {}
							if type(bw) ~= "table" then
								return by
							end
							for _, bA in _ip(a8.getSearchRoots()) do
								if type(bA.GetDescendants) == "function" then
									local bB, bC = _pc(bA.GetDescendants, bA)
									if bB and type(bC) == "table" then
										for _, bD in _ip(bC) do
											if bu(bD, bx) and not bz[bD] then
												local bE = _slw(bD.Name)
												for _, bF in _ip(bw) do
													if bE:find(_slw(bF), 1, _T) then
														bz[bD] = _T
														_tin(by, bD)
														break
													end
												end
											end
										end
									end
								end
							end
							return by
						end
						function a8.resolveAliasRemote(bw, bx, by)
							local bz = bo.Aliases[bw]
							if _tf(bz) == "Instance" and bz.Parent then
								return bz
							end
							bo.Aliases[bw] = nil
							for _, bA in _ip(bx) do
								local bB = a8.findRemote(bA, by)
								if bB then
									bo.Aliases[bw] = bB
									return bB
								end
							end
							local bA = a8.findRemotesMatching(bx, by)
							if #bA > 0 then
								bo.Aliases[bw] = bA[1]
								return bA[1]
							end
							return nil
						end
						function a8.listAllRemotes()
							local bw = {}
							local bx = {}
							for _, by in _ip(a8.getSearchRoots()) do
								if type(by.GetDescendants) == "function" then
									local bz, bA = _pc(by.GetDescendants, by)
									if bz and type(bA) == "table" then
										for _, bB in _ip(bA) do
											if bu(bB, nil) and not bx[bB] then
												bx[bB] = _T
												_tin(
													bw,
													{
														name = bB.Name,
														className = bB.ClassName,
														path = a8.getInstancePath(bB, game),
														instance = bB,
													}
												)
											end
										end
									end
								end
							end
							table.sort(bw, function(a, b)
								return a.path < b.path
							end)
							return bw
						end
						function a8.notifyMissingRemote(bw)
							if bo.MissingWarned[bw] then
								return
							end
							bo.MissingWarned[bw] = _T
							bi("Remotes", "Live remote '" .. _ts(bw) .. "' not found in current scene", 3, "Warning")
						end
						function a8.fireServerSafe(bw, ...)
							if _tf(bw) ~= "Instance" then
								return _F, "missing remote"
							end
							if bw:IsA("RemoteEvent") or bw:IsA("UnreliableRemoteEvent") then
								return _pc(bw.FireServer, bw, ...)
							elseif bw:IsA("BindableEvent") then
								return _pc(bw.Fire, bw, ...)
							end
							return _F, "unsupported class " .. _ts(bw.ClassName)
						end
						function a8.invokeServerSafe(bw, ...)
							if _tf(bw) ~= "Instance" or not bw:IsA("RemoteFunction") then
								return _F, nil
							end
							return _pc(bw.InvokeServer, bw, ...)
						end
						function a8.getRH2ActionRemote()
							return a8.resolveAliasRemote(
								"RH2Action",
								{
									"PlayerAction",
									"GameplayEvent",
									"GameplayRemote",
									"Action",
									"Input",
									"MainEvent",
									"RemoteEvent",
								},
								"RemoteEvent"
							)
						end
						function a8.getShootRemote()
							return a8.resolveAliasRemote(
								"Shoot",
								{ "Shoot", "Shooting", "Shot", "TakeShot", "ReleaseShot", "PlayerAction", "GameplayEvent" }
							)
						end
						function a8.getDribbleRemote()
							return a8.resolveAliasRemote(
								"Dribble",
								{ "Dribble", "Dribbling", "Crossover", "Stepback", "PlayerAction" }
							)
						end
						function a8.getGuardRemote()
							return a8.resolveAliasRemote(
								"Guard",
								{ "Guard", "Guarding", "Defense", "Contest", "Steal", "PlayerAction" }
							)
						end
						function a8.getReboundRemote()
							return a8.resolveAliasRemote(
								"Rebound",
								{ "Rebound", "Grab", "Pickup", "BallPickup", "PlayerAction" }
							)
						end
						function a8.dispatchRH2Shooting(bw, bx)
							local by = a8.getShootRemote() or a8.getRH2ActionRemote()
							if not by then
								a8.notifyMissingRemote("Shooting")
								return _F
							end
							if bx ~= nil then
								return a8.fireServerSafe(by, bw == _T, "Shooting", bx)
							end
							return a8.fireServerSafe(by, bw == _T, "Shooting")
						end
						function a8.dispatchRH2Action(bw, bx, by)
							local bz = a8.getRH2ActionRemote() or a8.getShootRemote()
							if not bz then
								a8.notifyMissingRemote(_ts(bx or "Action"))
								return _F
							end
							if by ~= nil then
								return a8.fireServerSafe(bz, bw == _T, _ts(bx or "Action"), by)
							end
							return a8.fireServerSafe(bz, bw == _T, _ts(bx or "Action"))
						end
						function a8.refreshCourtObjects(bw)
							local bx = bc.now()
							if not bw and (bx - (bo.CourtCache.LastScan or 0)) < 2.5 then
								return bo.CourtCache
							end
							bo.CourtCache.LastScan = bx
							local by = {}
							local bz = {}
							local bA = {}
							local bB = {}
							if workspace and type(workspace.GetDescendants) == "function" then
								local bC, bD = _pc(workspace.GetDescendants, workspace)
								if bC and type(bD) == "table" then
									for _, bE in _ip(bD) do
										local bF = _slw(bE.Name)
										if (bE:IsA("BasePart") or bE:IsA("Model")) and not bA[bE] then
											if
												bF == "rim"
												or bF == "hoop"
												or bF == "goal"
												or bF == "basket"
												or bF:find("rim", 1, _T)
												or bF:find("hoop", 1, _T)
											then
												local bG = a8.resolveWorldPosition(bE)
												if bG then
													bA[bE] = _T
													_tin(by, { instance = bE, position = bG, name = bE.Name })
												end
											end
										end
										if (bE:IsA("BasePart") or bE:IsA("Model") or bE:IsA("Tool")) and not bB[bE] then
											if
												bF == "ball"
												or bF == "basketball"
												or bF:find("basketball", 1, _T)
												or a8.getAttributeSafe(bE, "IsBall") == _T
											then
												local bG = a8.resolveWorldPosition(bE)
												if bG then
													bB[bE] = _T
													_tin(bz, { instance = bE, position = bG, name = bE.Name })
												end
											end
										end
									end
								end
							end
							bo.CourtCache.Hoops = by
							bo.CourtCache.Balls = bz
							return bo.CourtCache
						end
						function a8.findHoops()
							return a8.refreshCourtObjects(_F).Hoops
						end
						function a8.findBasketballs()
							return a8.refreshCourtObjects(_F).Balls
						end
						function a8.getNearestHoop(bw)
							local bx = bw
							if not bx then
								local by = a8.getRoot()
								bx = by and by.Position or nil
							end
							if not bx then
								return nil, math.huge
							end
							local by = nil
							local bz = math.huge
							for _, bA in _ip(a8.findHoops()) do
								local bB = a8.resolveWorldPosition(bA.instance) or bA.position
								if bB then
									local d = (bB - bx).Magnitude
									if d < bz then
										bz = d
										by = bA.instance
									end
								end
							end
							return by, bz
						end
						function a8.hasBallPossession(bw)
							local bx = bw or aY
							if _tf(bx) ~= "Instance" then
								return _F
							end
							local by = a8.getRH2HumanoidModel(bx)
							for _, bz in _ip({ "HasBall", "Possession", "WithBall", "HoldingBall", "Ball" }) do
								if a8.getAttributeSafe(bx, bz) == _T then
									return _T
								end
								if by and a8.getAttributeSafe(by, bz) == _T then
									return _T
								end
							end
							if by and type(by.GetChildren) == "function" then
								local bz, bA = _pc(by.GetChildren, by)
								if bz and type(bA) == "table" then
									for _, bB in _ip(bA) do
										local bC = _slw(bB.Name)
										if
											(bB:IsA("Tool") or bB:IsA("Model") or bB:IsA("BasePart"))
											and (bC:find("ball", 1, _T) or a8.getAttributeSafe(bB, "IsBall") == _T)
										then
											return _T
										end
									end
								end
							end
							return _F
						end
						function a8.findNearestOpponent(bw)
							local bx = a8.getRoot()
							if not bx or not aJ or type(aJ.GetPlayers) ~= "function" then
								return nil, math.huge, nil
							end
							local by, bz = _pc(aJ.GetPlayers, aJ)
							if not by or type(bz) ~= "table" then
								return nil, math.huge, nil
							end
							local bA, bB, bC = nil, _tn(bw) or math.huge, nil
							for _, bD in _ip(bz) do
								if bD ~= aY then
									local bE = aY and aY.Team ~= nil and bD.Team == aY.Team
									if not bE then
										local ch = a8.getRH2HumanoidModel(bD)
										local bF = ch and a8.getRoot(ch)
										local bG = ch and a8.getHumanoid(ch)
										if bF and (not bG or bG.Health > 0) then
											local d = (bF.Position - bx.Position).Magnitude
											if d < bB then
												bB = d
												bA = bD
												bC = bF
											end
										end
									end
								end
							end
							return bA, bB, bC
						end
						function a8.fireProximityPromptSafe(bw)
							if _tf(bw) ~= "Instance" or type(bc.fireproximityprompt) ~= "function" then
								return _F
							end
							local bx = bw:IsA("ProximityPrompt") and bw or bt(bw, "ProximityPrompt", _T)
							if not bx then
								return _F
							end
							return _pc(bc.fireproximityprompt, bx)
						end
						function a8.fireClickDetectorSafe(bw)
							if _tf(bw) ~= "Instance" or type(bc.fireclickdetector) ~= "function" then
								return _F
							end
							local cd = bw:IsA("ClickDetector") and bw or bt(bw, "ClickDetector", _T)
							if not cd then
								return _F
							end
							return _pc(bc.fireclickdetector, cd)
						end
						function a8.fireTouchInterestSafe(bw)
							local bx = a8.getRoot()
							if not bx or _tf(bw) ~= "Instance" or type(bc.firetouchinterest) ~= "function" then
								return _F
							end
							local by = bw:IsA("BasePart") and bw or bt(bw, "BasePart", _T)
							if not by then
								return _F
							end
							local bz = _pc(bc.firetouchinterest, bx, by, 0)
							_tkw()
							local bA = _pc(bc.firetouchinterest, bx, by, 1)
							return bz and bA
						end
					end
					do
						local bo = S.Hooks
						bo.Originals = type(bo.Originals) == "table" and bo.Originals or {}
						bo.Installed = type(bo.Installed) == "table" and bo.Installed or {}
						bo.SendHooks = type(bo.SendHooks) == "table" and bo.SendHooks or {}
						bo.BlockedRemotes = type(bo.BlockedRemotes) == "table" and bo.BlockedRemotes or {}
						bo.TrafficLog = type(bo.TrafficLog) == "table" and bo.TrafficLog or {}
						bo.DisabledConnections = type(bo.DisabledConnections) == "table" and bo.DisabledConnections
							or {}
						bo.ErrorConnections = type(bo.ErrorConnections) == "table" and bo.ErrorConnections or {}
						bo.HookedFunctions = type(bo.HookedFunctions) == "table" and bo.HookedFunctions or {}
						bo.GCHandlerTables = type(bo.GCHandlerTables) == "table" and bo.GCHandlerTables or {}
						bo.NamecallActive = bo.NamecallActive == _T
						bo.KickBlockedCount = bo.KickBlockedCount or 0
						bo.ShotReleaseBlockedCount = bo.ShotReleaseBlockedCount or 0
						bo.CurrentTool = bo.CurrentTool or nil
						bo.LastToolActivatedAt = bo.LastToolActivatedAt or 0
						bo.LastHumanoidState = bo.LastHumanoidState or nil
						bo.LastJumpAt = bo.LastJumpAt or 0
						bo.LastLandAt = bo.LastLandAt or 0
						bo.HandlerScript = bo.HandlerScript or nil
						bo.HandlerEnv = bo.HandlerEnv or nil
						bo.RakNetHooked = bo.RakNetHooked == _T
						bo.RakNetSendFn = bo.RakNetSendFn or nil
						a9.Exec = bc
						a9.State = bo
						function a9.addSendHook(id, fn)
							if type(id) ~= "string" or type(fn) ~= "function" then
								return _F
							end
							bo.SendHooks[id] = fn
							return _T
						end
						function a9.removeSendHook(id)
							if type(id) ~= "string" then
								return _F
							end
							bo.SendHooks[id] = nil
							return _T
						end
						function a9.setRemoteBlocked(bq, bs)
							if type(bq) ~= "string" then
								return
							end
							bo.BlockedRemotes[_slw(bq)] = bs and _T or nil
						end
						function a9.getTrafficLog()
							return bo.TrafficLog
						end
						function a9.clearTrafficLog()
							table.clear(bo.TrafficLog)
						end
						function a9.getGameplayHandlerEnv(bq)
							local bs = a8.getGameplayHandlerScript(aY)
							if _tf(bs) ~= "Instance" then
								bo.HandlerScript = nil
								bo.HandlerEnv = nil
								return nil
							end
							if not bq and bo.HandlerScript == bs and type(bo.HandlerEnv) == "table" then
								return bo.HandlerEnv
							end
							bo.HandlerScript = bs
							bo.HandlerEnv = nil
							if type(bc.getsenv) == "function" then
								local bt, bu = _pc(bc.getsenv, bs)
								if bt and type(bu) == "table" then
									bo.HandlerEnv = bu
									return bu
								end
							end
							return nil
						end
						function a9.installNamecallHook()
							if bo.Installed.Namecall or aD.OldNamecall then
								bo.NamecallActive = _T
								bo.Installed.Namecall = _T
								return _T
							end
							if type(bc.hookmetamethod) ~= "function" or type(bc.getnamecallmethod) ~= "function" then
								return _F, "Executor missing hookmetamethod/getnamecallmethod"
							end
							bo.NamecallActive = _T
							local bq = nil
							local bs = bc.newcclosure(function(self, ...)
								if bo.NamecallActive and _tf(self) == "Instance" then
									local bt, bu = _pc(bc.getnamecallmethod)
									local bw = bt and _ts(bu or "") or ""
									local bx = _slw(bw)
									if
										(aF("AntiKick", _F) or aD.AntiKickActive)
										and self == aY
										and not bc.checkcaller()
									then
										if bx == "kick" then
											bo.KickBlockedCount += 1
											bc.notifyDeferred(
												"Blocked client kick (" .. _ts(bo.KickBlockedCount) .. ")",
												3,
												"Anti Kick",
												"Info"
											)
											return nil
										end
									end
									if
										(bx == "fireserver" or bx == "invokeserver")
										and (
											self:IsA("RemoteEvent")
											or self:IsA("RemoteFunction")
											or self:IsA("UnreliableRemoteEvent")
										)
									then
										local by = self.Name
										local bz = _slw(by)
										local bA, bB = ...
										if
											aF("ShotTimingBlock", _F)
											and bx == "fireserver"
											and not bc.checkcaller()
										then
											if
												(bA == _F and bB == "Shooting")
												or (
													(bA == _F or bA == "Early")
													and (
														bz:find("shoot", 1, _T)
														or bz:find("shot", 1, _T)
														or bz:find("meter", 1, _T)
													)
												)
											then
												bo.ShotReleaseBlockedCount += 1
												return nil
											end
										end
										if bo.BlockedRemotes[bz] and not bc.checkcaller() then
											return nil
										end
										if aF("NetSpy", _F) and not bc.checkcaller() then
											_tin(
												bo.TrafficLog,
												{ t = bc.now(), remote = by, method = bw, args = table.pack(...) }
											)
											if #bo.TrafficLog > 120 then
												_trm(bo.TrafficLog, 1)
											end
										end
										for _, bC in _pr(bo.SendHooks) do
											if type(bC) == "function" then
												local bD, bE = _pc(bC, self, bw, ...)
												if bD and bE == _F then
													return nil
												end
											end
										end
									end
								end
								if bq then
									return bq(self, ...)
								end
								return nil
							end)
							local bt, bu = _pc(bc.hookmetamethod, game, "__namecall", bs)
							if not bt or type(bu) ~= "function" then
								bo.NamecallActive = _F
								return _F, _ts(bu)
							end
							bq = bu
							bo.Originals.Namecall = bu
							bo.Installed.Namecall = _T
							aD.OldNamecall = bu
							return _T
						end
						function a9.restoreNamecallHook()
							bo.NamecallActive = _F
							if type(bo.Originals.Namecall) == "function" and type(bc.hookmetamethod) == "function" then
								_pc(bc.hookmetamethod, game, "__namecall", bo.Originals.Namecall)
							end
							bo.Originals.Namecall = nil
							bo.Installed.Namecall = _F
							aD.OldNamecall = nil
						end
						function a9.disableErrorConnections()
							if not aV or type(bc.getconnections) ~= "function" then
								return 0
							end
							local bq, bs = _pc(function()
								return aV.Error
							end)
							if not bq or not bs then
								return 0
							end
							local bt, bu = _pc(bc.getconnections, bs)
							if not bt or type(bu) ~= "table" then
								return 0
							end
							local bw = 0
							for _, bx in _ip(bu) do
								if bx then
									local by = _F
									if type(bx.Disable) == "function" then
										local bz = _pc(bx.Disable, bx)
										if bz then
											_tin(bo.ErrorConnections, bx)
											by = _T
										end
									elseif type(bx.Disconnect) == "function" then
										local bz = _pc(bx.Disconnect, bx)
										if bz then
											by = _T
										end
									end
									if by then
										bw += 1
									end
								end
							end
							return bw
						end
						function a9.restoreErrorConnections()
							for _, bq in _ip(bo.ErrorConnections) do
								if bq and type(bq.Enable) == "function" then
									_pc(bq.Enable, bq)
								end
							end
							table.clear(bo.ErrorConnections)
						end
						function a9.disableIdleConnections()
							if not aY or type(bc.getconnections) ~= "function" then
								return 0
							end
							local bq, bs = _pc(function()
								return aY.Idled
							end)
							if not bq or not bs then
								return 0
							end
							local bt = 0
							local bu, bw = _pc(bc.getconnections, bs)
							if bu and type(bw) == "table" then
								for _, bx in _ip(bw) do
									if bx and type(bx.Disable) == "function" then
										local by = _pc(bx.Disable, bx)
										if by then
											_tin(bo.DisabledConnections, bx)
											bt += 1
										end
									end
								end
							end
							return bt
						end
						function a9.restoreDisabledConnections()
							for _, bq in _ip(bo.DisabledConnections) do
								if bq and type(bq.Enable) == "function" then
									_pc(bq.Enable, bq)
								end
							end
							table.clear(bo.DisabledConnections)
						end
						function a9.scanGCTables(bq)
							local bs = {}
							if type(bq) ~= "function" then
								return bs
							end
							if type(bc.filtergc) == "function" then
								local bt, bu = _pc(bc.filtergc, "table", {})
								if bt and type(bu) == "table" then
									for _, bw in _ip(bu) do
										if type(bw) == "table" then
											local bx, by = _pc(bq, bw)
											if bx and by then
												_tin(bs, bw)
											end
										end
									end
									return bs
								end
							end
							if type(bc.getgc) == "function" then
								local bt, bu = _pc(bc.getgc, _T)
								if bt and type(bu) == "table" then
									for _, bw in _ip(bu) do
										if type(bw) == "table" then
											local bx, by = _pc(bq, bw)
											if bx and by then
												_tin(bs, bw)
											end
										end
									end
								end
							end
							return bs
						end
						function a9.scanGCFunctions(bq)
							local bs = {}
							if type(bq) ~= "string" then
								return bs
							end
							if type(bc.getgc) ~= "function" or type(bc.getconstants) ~= "function" then
								return bs
							end
							local bt, bu = _pc(bc.getgc, _F)
							if not bt or type(bu) ~= "table" then
								return bs
							end
							for _, fn in _ip(bu) do
								if type(fn) == "function" and bc.islclosure(fn) then
									local bw, bx = _pc(bc.getconstants, fn)
									if bw and type(bx) == "table" then
										for _, c in _pr(bx) do
											if c == bq then
												_tin(bs, fn)
												break
											end
										end
									end
								end
							end
							return bs
						end
						function a9.scanRH2GameplayTables()
							local bq = a9.scanGCTables(function(bs)
								if _rg(bs, "smoothStaminaMeterTo") ~= nil or _rg(bs, "Shooting") ~= nil then
									return _T
								end
								if
									_rg(bs, "ShotMeter") ~= nil
									or _rg(bs, "GreenWindow") ~= nil
									or _rg(bs, "MeterTiming") ~= nil
								then
									return _T
								end
								return _F
							end)
							bo.GCHandlerTables = bq
							return bq
						end
						function a9.hookFunctionSafe(bq, bs, bt)
							if type(bq) ~= "string" or type(bs) ~= "function" or type(bt) ~= "function" then
								return _F, "invalid arguments"
							end
							if bo.HookedFunctions[bq] then
								return _T
							end
							if type(bc.hookfunction) ~= "function" then
								return _F, "Executor missing hookfunction"
							end
							local ok, bu = _pc(bc.hookfunction, bs, bc.newcclosure(bt))
							if ok and type(bu) == "function" then
								bo.HookedFunctions[bq] = { target = bs, original = bu }
								return _T, bu
							end
							return _F, _ts(bu)
						end
						function a9.restoreFunctionSafe(bq)
							local bs = bo.HookedFunctions[bq]
							if type(bs) ~= "table" then
								return _F
							end
							if type(bc.restorefunction) == "function" and type(bs.target) == "function" then
								_pc(bc.restorefunction, bs.target)
							elseif
								type(bc.hookfunction) == "function"
								and type(bs.target) == "function"
								and type(bs.original) == "function"
							then
								_pc(bc.hookfunction, bs.target, bs.original)
							end
							bo.HookedFunctions[bq] = nil
							return _T
						end
						function a9.setRakNetDesync(bq)
							local rk = bc.resolveExec("raknet")
							if type(rk) ~= "table" then
								if bq then
									aB.RakNetDesync = _F
									bi("RakNet Desync", "RakNet not found on this executor", 3, "Warning")
									bl("RakNetDesync", _F)
								end
								bo.RakNetHooked = _F
								aD.RakNetHooked = _F
								return _F
							end
							if bq and not bo.RakNetHooked then
								if type(bo.RakNetSendFn) ~= "function" then
									bo.RakNetSendFn = function()
										return _F
									end
								end
								if type(rk.add_send_hook) == "function" then
									local bs = _pc(rk.add_send_hook, bo.RakNetSendFn)
									if bs then
										bo.RakNetHooked = _T
										aD.RakNetHooked = _T
										aD.RakNetSendFn = bo.RakNetSendFn
										return _T
									end
								end
							elseif not bq and bo.RakNetHooked then
								if type(rk.remove_send_hook) == "function" and type(bo.RakNetSendFn) == "function" then
									_pc(rk.remove_send_hook, bo.RakNetSendFn)
								end
								bo.RakNetHooked = _F
								aD.RakNetHooked = _F
								return _T
							end
							return _F
						end
						function a9.bindToolWatcher(bq)
							aG("Mod01_ToolAdded")
							aG("Mod01_ToolRemoved")
							aG("Mod01_ToolActivated")
							bo.CurrentTool = nil
							if _tf(bq) ~= "Instance" then
								return
							end
							local function bs(bt)
								if _tf(bt) ~= "Instance" or not bt:IsA("Tool") then
									return
								end
								bo.CurrentTool = bt.Name
								aG("Mod01_ToolActivated")
								local bu, bw = _pc(function()
									return bt.Activated
								end)
								if bu and bw and type(bw.Connect) == "function" then
									bn(
										"Mod01_ToolActivated",
										bw:Connect(function()
											bo.LastToolActivatedAt = bc.now()
										end)
									)
								end
							end
							local bt = a8.getEquippedTool(bq)
							if bt then
								bs(bt)
							end
							local bu, bw = _pc(function()
								return bq.ChildAdded
							end)
							if bu and bw and type(bw.Connect) == "function" then
								bn(
									"Mod01_ToolAdded",
									bw:Connect(function(bx)
										if _tf(bx) == "Instance" and bx:IsA("Tool") then
											bs(bx)
										end
									end)
								)
							end
							local bx, by = _pc(function()
								return bq.ChildRemoved
							end)
							if bx and by and type(by.Connect) == "function" then
								bn(
									"Mod01_ToolRemoved",
									by:Connect(function(bz)
										if _tf(bz) == "Instance" and bz:IsA("Tool") and bo.CurrentTool == bz.Name then
											bo.CurrentTool = nil
											aG("Mod01_ToolActivated")
										end
									end)
								)
							end
						end
						function a9.bindHumanoidWatcher(bq)
							aG("Mod01_HumStateChanged")
							local bs = a8.getHumanoid(bq)
							if _tf(bs) ~= "Instance" then
								return
							end
							local bt, bu = _pc(function()
								return bs.StateChanged
							end)
							if bt and bu and type(bu.Connect) == "function" then
								bn(
									"Mod01_HumStateChanged",
									bu:Connect(function(_, bw)
										bo.LastHumanoidState = bw
										if bw == Enum.HumanoidStateType.Jumping then
											bo.LastJumpAt = bc.now()
										elseif bw == Enum.HumanoidStateType.Landed then
											bo.LastLandAt = bc.now()
										end
									end)
								)
							end
						end
						function a9.bindLocalCharacterLifecycle(bq)
							aG("Mod01_CharAdded")
							aG("Mod01_CharPartAdded")
							if not aY then
								return
							end
							local function bs(bt)
								if _tf(bt) ~= "Instance" then
									return
								end
								bo.HandlerScript = nil
								bo.HandlerEnv = nil
								a9.bindToolWatcher(bt)
								a9.bindHumanoidWatcher(bt)
								aG("Mod01_CharPartAdded")
								local bu, bw = _pc(function()
									return bt.ChildAdded
								end)
								if bu and bw and type(bw.Connect) == "function" then
									bn(
										"Mod01_CharPartAdded",
										bw:Connect(function(bx)
											local by = a8.getCharacter(aY)
											if by == bt and _tf(bx) == "Instance" then
												if bx:IsA("Humanoid") then
													a9.bindHumanoidWatcher(bt)
												end
												if bx.Name == "HumanoidRootPart" or bx:IsA("Humanoid") then
													if type(bq) == "function" then
														task.defer(bq, bt)
													end
												end
											end
										end)
									)
								end
								_tks(function()
									local bx = a8.getHumanoid(bt)
									if not bx and type(bt.WaitForChild) == "function" then
										local by, bz = _pc(bt.WaitForChild, bt, "Humanoid", 5)
										if by and _tf(bz) == "Instance" then
											bx = bz
										end
									end
									if bx then
										a9.bindHumanoidWatcher(bt)
									end
									if type(bq) == "function" then
										bq(bt)
									end
								end)
							end
							local bt = a8.getCharacter(aY)
							if bt then
								bs(bt)
							end
							local bu, bw = _pc(function()
								return aY.CharacterAdded
							end)
							if bu and bw and type(bw.Connect) == "function" then
								bn("Mod01_CharAdded", bw:Connect(bs))
							end
						end
						function a9.uninstallAll()
							a9.setRakNetDesync(_F)
							a9.restoreDisabledConnections()
							a9.restoreErrorConnections()
							for bq in _pr(bo.HookedFunctions) do
								a9.restoreFunctionSafe(bq)
							end
							a9.restoreNamecallHook()
							table.clear(bo.SendHooks)
							table.clear(bo.BlockedRemotes)
							table.clear(bo.GCHandlerTables)
						end
					end
					do
						local bo = {
							LastReleaseAt = 0,
							LastMeterRatio = nil,
							LastMeterTime = 0,
							MeterVelocity = 0,
							SmoothedPingMs = 0,
							LastPingSample = 0,
							LastFeedbackSeen = "",
							LastFeedbackAt = 0,
							ActiveMeterSource = "None",
							LastReleaseInfo = nil,
							WatchedNodes = {},
							WatcherConns = {},
							ShotHistory = {},
							TotalShotsTracked = 0,
							PerfectShotsTracked = 0,
						}
						local bq = {
							JumpShot = { baseRatio = 0.92, minRatio = 0.72, maxRatio = 0.99, pingScale = 0.00045 },
							Fadeaway = { baseRatio = 0.905, minRatio = 0.70, maxRatio = 0.99, pingScale = 0.00050 },
							Stepback = { baseRatio = 0.91, minRatio = 0.70, maxRatio = 0.99, pingScale = 0.00048 },
							MovingShot = { baseRatio = 0.90, minRatio = 0.70, maxRatio = 0.985, pingScale = 0.00052 },
							CatchAndShoot = { baseRatio = 0.925, minRatio = 0.74, maxRatio = 0.99, pingScale = 0.00042 },
							Layup = { baseRatio = 0.89, minRatio = 0.68, maxRatio = 0.985, pingScale = 0.00052 },
							Dunk = { baseRatio = 0.885, minRatio = 0.68, maxRatio = 0.98, pingScale = 0.00055 },
							FreeThrow = { baseRatio = 0.935, minRatio = 0.76, maxRatio = 0.995, pingScale = 0.00035 },
							Custom = { baseRatio = 0.92, minRatio = 0.65, maxRatio = 0.995, pingScale = 0.00045 },
						}
						a_.State = bo
						a_.TimingProfiles = bq
						local bs = {
							"MeterRatio",
							"ShotMeter",
							"MeterTiming",
							"Meter",
							"Charge",
							"ShotCharge",
							"ReleaseTiming",
						}
						local bt = { "GreenRatio", "TargetRatio", "SweetSpot", "PerfectTiming", "TargetTiming" }
						function a_.getPingMs()
							local bu = bc.now()
							if bu - bo.LastPingSample < 0.25 and bo.SmoothedPingMs > 0 then
								return bo.SmoothedPingMs
							end
							bo.LastPingSample = bu
							local bw = nil
							if aT and type(aT.FindFirstChild) == "function" then
								local bx, by = _pc(aT.FindFirstChild, aT, "Network")
								if bx and _tf(by) == "Instance" then
									local bz = by:FindFirstChild("ServerStatsItem")
									if _tf(bz) == "Instance" then
										local dp = bz:FindFirstChild("Data Ping")
										if dp and type(dp.GetValue) == "function" then
											local bA, bB = _pc(dp.GetValue, dp)
											if bA and type(bB) == "number" then
												bw = bB
											end
										end
									end
								end
							end
							if bw == nil and aY and type(aY.GetNetworkPing) == "function" then
								local bx, by = _pc(aY.GetNetworkPing, aY)
								if bx and type(by) == "number" then
									bw = by * 1000
								end
							end
							if type(bw) == "number" and bw >= 0 and bw < 2000 then
								if bo.SmoothedPingMs <= 0 then
									bo.SmoothedPingMs = bw
								else
									bo.SmoothedPingMs = bo.SmoothedPingMs * 0.75 + bw * 0.25
								end
							end
							return bo.SmoothedPingMs
						end
						function a_.getProfileConfig(bu)
							local bw = type(bu) == "string" and bu or _ts(aF("ShotProfile", "JumpShot"))
							return bq[bw] or bq.JumpShot, bw
						end
						function a_.readFeedbackLabel()
							if type(ax.findShotFeedbackLabel) == "function" then
								local ok, bu = _pc(ax.findShotFeedbackLabel)
								if ok and type(bu) == "string" and bu ~= "" then
									return bu
								end
							end
							if not aY or type(aY.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local bu, bw = _pc(aY.FindFirstChildOfClass, aY, "PlayerGui")
							if not bu or _tf(bw) ~= "Instance" or type(bw.GetDescendants) ~= "function" then
								return nil
							end
							local bx, by = _pc(bw.GetDescendants, bw)
							if not bx or type(by) ~= "table" then
								return nil
							end
							for _, bz in _ip(by) do
								if bz:IsA("TextLabel") and bz.Visible then
									local bA = _slw(bz.Name)
									if
										bA:find("feedback", 1, _T)
										or bA:find("shot", 1, _T)
										or bA:find("timing", 1, _T)
									then
										local bB = string.upper(_ts(bz.Text or ""))
										if
											bB:find("PERFECT", 1, _T)
											or bB:find("EARLY", 1, _T)
											or bB:find("LATE", 1, _T)
											or bB:find("GOOD", 1, _T)
										then
											return bB
										end
									end
								end
							end
							return nil
						end
						function a_.applyAutoCalibrate(bu)
							if type(bu) ~= "string" or bu == "" then
								return _F
							end
							if bu == bo.LastFeedbackSeen and (bc.now() - bo.LastFeedbackAt) < 1.2 then
								return _F
							end
							bo.LastFeedbackSeen = bu
							bo.LastFeedbackAt = bc.now()
							bo.TotalShotsTracked += 1
							local bw = _tn(aF("AutoCalibrateStep", 4)) or 4
							local bx = _tn(aF("ShotTimingOffset", 0)) or 0
							local by = bx
							local bz = string.upper(bu)
							if bz:find("PERFECT", 1, _T) or bz:find("GREEN", 1, _T) then
								bo.PerfectShotsTracked += 1
							elseif bz:find("VERY LATE", 1, _T) then
								by = _mc(bx - (bw * 2), -100, 100)
							elseif bz:find("SLIGHTLY LATE", 1, _T) then
								by = _mc(bx - _mx(1, _mf(bw * 0.5)), -100, 100)
							elseif bz:find("LATE", 1, _T) then
								by = _mc(bx - bw, -100, 100)
							elseif bz:find("SLIGHTLY EARLY", 1, _T) then
								by = _mc(bx + _mx(1, _mf(bw * 0.5)), -100, 100)
							elseif bz:find("EARLY", 1, _T) then
								by = _mc(bx + bw, -100, 100)
							end
							if by ~= bx then
								aB.ShotTimingOffset = by
								bl("ShotTimingOffset", by)
							end
							return _T
						end
						function a_.readAttributeMeterOnNode(bu)
							if _tf(bu) ~= "Instance" then
								return nil, nil
							end
							local bw = nil
							for _, bx in _ip(bs) do
								local v = a8.getAttributeSafe(bu, bx)
								if type(v) == "number" then
									bw = v > 1.2 and (v / 100) or v
									break
								end
							end
							if bw == nil then
								return nil, nil
							end
							local bx = nil
							for _, by in _ip(bt) do
								local tv = a8.getAttributeSafe(bu, by)
								if type(tv) == "number" then
									bx = tv > 1.2 and (tv / 100) or tv
									break
								end
							end
							return _mc(bw, 0, 1.2), bx
						end
						function a_.readHandlerShotState()
							local bu = a9.getGameplayHandlerEnv(_F)
							if type(bu) ~= "table" then
								return nil, nil
							end
							for _, bw in _ip({ "ShotMeter", "shotMeter", "MeterRatio", "meterRatio", "Charge", "charge" }) do
								local bx = _rg(bu, bw)
								if type(bx) == "number" and bx > 0 then
									local by = bx > 1.2 and (bx / 100) or bx
									return _mc(by, 0, 1.2), nil
								end
							end
							return nil, nil
						end
						function a_.readGuiShotMeter()
							if not aY or type(aY.FindFirstChildOfClass) ~= "function" then
								return nil, nil
							end
							local bu, bw = _pc(aY.FindFirstChildOfClass, aY, "PlayerGui")
							if not bu or _tf(bw) ~= "Instance" or type(bw.GetDescendants) ~= "function" then
								return nil, nil
							end
							local bx, by = _pc(bw.GetDescendants, bw)
							if not bx or type(by) ~= "table" then
								return nil, nil
							end
							for _, bz in _ip(by) do
								if bz:IsA("GuiObject") and bz.Visible then
									local bA = _slw(bz.Name)
									if
										bA:find("meter", 1, _T)
										or bA:find("shotbar", 1, _T)
										or bA:find("timing", 1, _T)
									then
										local bB, bC = a_.readAttributeMeterOnNode(bz)
										if type(bB) == "number" then
											return bB, bC
										end
										local bD = bz:FindFirstChild("Fill")
											or bz:FindFirstChild("Bar")
											or bz:FindFirstChild("Progress")
										if bD and bD:IsA("GuiObject") and bD.Visible then
											local bE = 0
											if bz.AbsoluteSize.Y > bz.AbsoluteSize.X and bz.AbsoluteSize.Y > 0 then
												bE = bD.AbsoluteSize.Y / bz.AbsoluteSize.Y
											elseif bz.AbsoluteSize.X > 0 then
												bE = bD.AbsoluteSize.X / bz.AbsoluteSize.X
											else
												bE = _mx(bD.Size.X.Scale, bD.Size.Y.Scale)
											end
											if bE > 0.01 and bE <= 1.2 then
												local bF = bz:FindFirstChild("GreenZone")
													or bz:FindFirstChild("SweetSpot")
													or bz:FindFirstChild("Green")
												local bG = nil
												if bF and bF:IsA("GuiObject") then
													if
														bz.AbsoluteSize.Y > bz.AbsoluteSize.X
														and bz.AbsoluteSize.Y > 0
													then
														local bH = (bF.AbsolutePosition.Y + bF.AbsoluteSize.Y * 0.5)
															- bz.AbsolutePosition.Y
														bG = _mc(1 - (bH / bz.AbsoluteSize.Y), 0.70, 0.995)
													elseif bz.AbsoluteSize.X > 0 then
														local bH = (bF.AbsolutePosition.X + bF.AbsoluteSize.X * 0.5)
															- bz.AbsolutePosition.X
														bG = _mc(bH / bz.AbsoluteSize.X, 0.70, 0.995)
													end
												end
												return bE, bG
											end
										end
									end
								end
							end
							return nil, nil
						end
						function a_.sampleShotMeter()
							local bu = a8.getRH2HumanoidModel(aY)
							if aY then
								local lv, lt = a_.readAttributeMeterOnNode(aY)
								if type(lv) == "number" and lv > 0.01 then
									bo.ActiveMeterSource = "LocalPlayerAttribute"
									return lv, lt
								end
							end
							if bu then
								local cv, ct = a_.readAttributeMeterOnNode(bu)
								if type(cv) == "number" and cv > 0.01 then
									bo.ActiveMeterSource = "CharacterAttribute"
									return cv, ct
								end
								for bw in _pr(bo.WatchedNodes) do
									if _tf(bw) == "Instance" and bw.Parent then
										local nv, nt = a_.readAttributeMeterOnNode(bw)
										if type(nv) == "number" and nv > 0.01 then
											bo.ActiveMeterSource = "WatchedNode:" .. bw.Name
											return nv, nt
										end
									else
										bo.WatchedNodes[bw] = nil
									end
								end
							end
							local hv, ht = a_.readHandlerShotState()
							if type(hv) == "number" and hv > 0.01 then
								bo.ActiveMeterSource = "GameplayHandler"
								return hv, ht
							end
							if aF("GuiMeterFallback", _T) then
								local gv, gt = a_.readGuiShotMeter()
								if type(gv) == "number" and gv > 0.01 then
									bo.ActiveMeterSource = "PlayerGui"
									return gv, gt
								end
							end
							if type(ax.findActiveShotMeterRatio) == "function" then
								local bw, br = _pc(ax.findActiveShotMeterRatio)
								if bw and type(br) == "number" and br > 0.01 then
									bo.ActiveMeterSource = "BootstrapGui"
									return br, nil
								end
							end
							bo.ActiveMeterSource = "None"
							return nil, nil
						end
						function a_.computeDefenderAdjustment()
							if not aF("DefenderCompensation", _F) then
								return 0
							end
							local _, bu = a8.findNearestOpponent(18)
							if type(bu) ~= "number" or bu >= 16 then
								return 0
							end
							local bw = _mc(1 - (bu / 16), 0, 1)
							return -bw * 0.018
						end
						function a_.computeTargetRatio(bu)
							local bw, bx = a_.getProfileConfig()
							local by = bw.baseRatio
							if type(bu) == "number" and bu >= 0.60 and bu <= 1.0 then
								by = bu
							end
							local bz = (_tn(aF("ShotTimingOffset", 0)) or 0) / 1000
							local bA = 0
							if aF("PingCompensation", _T) then
								local bB = a_.getPingMs()
								local bC = _tn(aF("ShotPingScale", bw.pingScale)) or bw.pingScale
								bA = _mc(bB * bC, 0, 0.12)
							end
							local bB = a_.computeDefenderAdjustment()
							local bC = _tn(aF("MinGreenRatio", bw.minRatio)) or bw.minRatio
							local bD = _mc(by + bz - bA + bB, bC, bw.maxRatio)
							return bD, bx
						end
						function a_.releaseShot(bu, bw, bx)
							local by = bc.now()
							if by - bo.LastReleaseAt < 0.55 then
								return _F
							end
							bo.LastReleaseAt = by
							aD.LastGreenPressAt = by
							aE("RH2:AutoGreenRelease", function()
								if aN then
									_pc(aN.SendKeyEvent, aN, _F, Enum.KeyCode.E, _F, game)
									if aM and type(aM.IsMouseButtonPressed) == "function" then
										local bz, bA = _pc(aM.IsMouseButtonPressed, aM, Enum.UserInputType.MouseButton1)
										if bz and bA then
											_pc(aN.SendMouseButtonEvent, aN, 0, 0, 0, _F, game, 0)
										end
									end
								end
								if type(bc.keyrelease) == "function" then
									_pc(bc.keyrelease, 0x45)
								end
								if type(bc.mouse1release) == "function" then
									_pc(bc.mouse1release)
								end
								if aF("AutoReleaseRemote", _F) then
									a8.dispatchRH2Shooting(
										_F,
										{ ratio = bu or bw, profile = bx, pingMs = a_.getPingMs() }
									)
								end
							end)
							local bz = {
								ratio = bu,
								target = bw,
								profile = bx,
								pingMs = a_.getPingMs(),
								source = bo.ActiveMeterSource,
								at = by,
							}
							bo.LastReleaseInfo = bz
							_tin(bo.ShotHistory, bz)
							if #bo.ShotHistory > 25 then
								_trm(bo.ShotHistory, 1)
							end
							return _T
						end
						function a_.evaluateShotMeterTick(dt)
							if not aF("AutoGreen", _F) then
								return _F
							end
							if aF("AutoCalibrate", _F) then
								local fb = a_.readFeedbackLabel()
								if fb then
									a_.applyAutoCalibrate(fb)
								end
							end
							local bu, bw = a_.sampleShotMeter()
							if type(bu) ~= "number" or bu <= 0 then
								bo.LastMeterRatio = nil
								bo.MeterVelocity = 0
								return _F
							end
							local bx = bc.now()
							if type(bo.LastMeterRatio) == "number" and bx > bo.LastMeterTime then
								local by = bx - bo.LastMeterTime
								if by > 0.001 and by < 0.5 then
									local bz = (bu - bo.LastMeterRatio) / by
									bo.MeterVelocity = bo.MeterVelocity * 0.5 + bz * 0.5
								end
							end
							bo.LastMeterRatio = bu
							bo.LastMeterTime = bx
							local by, bz = a_.computeTargetRatio(bw)
							local bA = 0
							if bo.MeterVelocity > 0 then
								local bB = _mc(_tn(dt) or (1 / 60), 0.004, 0.05)
								bA = bo.MeterVelocity * bB * 0.5
							end
							if (bu + bA) >= by then
								return a_.releaseShot(bu, by, bz)
							end
							return _F
						end
						function a_.applyInfiniteStamina()
							if not aF("InfStamina", _F) then
								return
							end
							local bu = a9.getGameplayHandlerEnv(_F)
							if type(bu) == "table" then
								if type(_rg(bu, "Stamina")) == "number" then
									_rs(bu, "Stamina", 100)
								end
								if type(_rg(bu, "stamina")) == "number" then
									_rs(bu, "stamina", 100)
								end
							end
							for _, bw in _ip(a9.State.GCHandlerTables or {}) do
								if type(bw) == "table" then
									if type(_rg(bw, "Stamina")) == "number" then
										_rs(bw, "Stamina", 100)
									end
									if type(_rg(bw, "stamina")) == "number" then
										_rs(bw, "stamina", 100)
									end
								end
							end
						end
						function a_.detachWatchers()
							for _, bu in _ip(bo.WatcherConns) do
								if bu and type(bu.Disconnect) == "function" then
									_pc(bu.Disconnect, bu)
								end
							end
							table.clear(bo.WatcherConns)
							table.clear(bo.WatchedNodes)
							aG("Mod01_ShotAttrLP")
							aG("Mod01_ShotAttrDesc")
						end
						function a_.attachWatchers()
							a_.detachWatchers()
							local function bu(bw)
								if _tf(bw) ~= "Instance" or bo.WatchedNodes[bw] then
									return
								end
								local bx = _F
								for _, by in _ip(bs) do
									if a8.getAttributeSafe(bw, by) ~= nil then
										bx = _T
										local bz, bA = _pc(bw.GetAttributeChangedSignal, bw, by)
										if bz and bA and type(bA.Connect) == "function" then
											local c = bA:Connect(function()
												if aF("AutoGreen", _F) then
													a_.evaluateShotMeterTick(1 / 60)
												end
											end)
											_tin(bo.WatcherConns, c)
										end
									end
								end
								if bx then
									bo.WatchedNodes[bw] = _T
								end
							end
							if aY then
								bu(aY)
							end
							local bw = a8.getRH2HumanoidModel(aY)
							if bw then
								bu(bw)
								if type(bw.GetDescendants) == "function" then
									local bx, by = _pc(bw.GetDescendants, bw)
									if bx and type(by) == "table" then
										for _, bz in _ip(by) do
											bu(bz)
										end
									end
								end
								local bx, by = _pc(function()
									return bw.DescendantAdded
								end)
								if bx and by and type(by.Connect) == "function" then
									bn(
										"Mod01_ShotAttrDesc",
										by:Connect(function(bz)
											bu(bz)
										end)
									)
								end
							end
						end
					end
					do
						local bo = {
							CFrameSpeedEnabled = _F,
							CFrameSpeedValue = 28,
							SpinEnabled = _F,
							SpinSpeed = 40,
							FreezeEnabled = _F,
							RagdollEnabled = _F,
							NoAtmosphere = _F,
							CustomAmbient = _F,
							WorldAmbientColor = _cr(128, 128, 128),
						}
						ba.MovementState = bo
						function ba.setCharacterScale(bq)
							local bs = _mc(_tn(bq) or 1, 0.3, 5)
							local bt = a8.getCharacter(aY)
							if not bt then
								return _F, "no character"
							end
							local bu = _F
							for _, bw in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local bx = bt:FindFirstChild(bw)
								if bx and bx:IsA("NumberValue") then
									bx.Value = bs
									bu = _T
								end
							end
							return bu
						end
						function ba.setSpinEnabled(bq, bs)
							bo.SpinEnabled = bq == _T
							if type(bs) == "number" then
								bo.SpinSpeed = _mc(bs, 1, 180)
							end
						end
						function ba.setFreezeEnabled(bq)
							bo.FreezeEnabled = bq == _T
							local bs = a8.getRoot()
							if bs then
								_pc(function()
									bs.Anchored = bo.FreezeEnabled
								end)
							end
						end
						function ba.setRagdollEnabled(bq)
							bo.RagdollEnabled = bq == _T
							local bs = a8.getHumanoid()
							if bs then
								_pc(function()
									bs.PlatformStand = bo.RagdollEnabled
								end)
							end
						end
						function ba.applyAtmosphereAndAmbient()
							if not aP then
								return
							end
							if bo.NoAtmosphere then
								local bq, bs = _pc(aP.FindFirstChildOfClass, aP, "Atmosphere")
								if bq and _tf(bs) == "Instance" then
									_pc(function()
										bs.Density = 0
										bs.Haze = 0
										bs.Glare = 0
									end)
								end
							end
							if bo.CustomAmbient then
								_pc(function()
									aP.Ambient = bo.WorldAmbientColor
									aP.OutdoorAmbient = bo.WorldAmbientColor
								end)
							end
						end
						function ba.stepMovementAndVisuals(dt)
							if bo.CFrameSpeedEnabled then
								local bq = a8.getCharacter(aY)
								local bs = bq and a8.getHumanoid(bq)
								local bt = bq and a8.getRoot(bq)
								if bs and bt and bs.Health > 0 and bs.MoveDirection.Magnitude > 0 then
									local bu = _mc(_tn(dt) or (1 / 60), 0.001, 0.1)
									_pc(function()
										bt.CFrame = bt.CFrame + bs.MoveDirection * bo.CFrameSpeedValue * bu
									end)
								end
							end
							if bo.SpinEnabled then
								local bq = a8.getRoot()
								if bq then
									_pc(function()
										bq.CFrame = bq.CFrame * _ca(0, _mr(bo.SpinSpeed), 0)
									end)
								end
							end
							if bo.FreezeEnabled then
								local bq = a8.getRoot()
								if bq and not bq.Anchored then
									_pc(function()
										bq.Anchored = _T
									end)
								end
							end
							if bo.RagdollEnabled then
								local bq = a8.getHumanoid()
								if bq and not bq.PlatformStand then
									_pc(function()
										bq.PlatformStand = _T
									end)
								end
							end
							ba.applyAtmosphereAndAmbient()
						end
						function ba.cleanupMovementHelpers()
							bo.CFrameSpeedEnabled = _F
							bo.SpinEnabled = _F
							bo.FreezeEnabled = _F
							bo.RagdollEnabled = _F
							bo.NoAtmosphere = _F
							bo.CustomAmbient = _F
							local bq = a8.getRoot()
							if bq then
								_pc(function()
									bq.Anchored = _F
									bq.AssemblyAngularVelocity = _V3.zero
								end)
							end
							local bs = a8.getHumanoid()
							if bs then
								_pc(function()
									bs.PlatformStand = _F
								end)
							end
						end
						local bq = { Gui = nil, Dot = nil, Ring = nil, CrossH = nil, CrossV = nil }
						function bf.ensureCursorOverlay()
							if bq.Gui and bq.Gui.Parent then
								return bq
							end
							local bs = bc.getGuiParent()
							if not bs then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_ZHRH2Cursor"
							sg.ResetOnSpawn = _F
							sg.IgnoreGuiInset = _T
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							sg.Parent = bs
							local bt = _iw("Frame")
							bt.Name = "Dot"
							bt.AnchorPoint = _v2(0.5, 0.5)
							bt.Size = _uo(6, 6)
							bt.BackgroundColor3 = _cn(1, 1, 1)
							bt.BorderSizePixel = 0
							bt.Visible = _F
							bt.Parent = sg
							local bu = _iw("UICorner")
							bu.CornerRadius = UDim.new(1, 0)
							bu.Parent = bt
							local bw = _iw("Frame")
							bw.Name = "Ring"
							bw.AnchorPoint = _v2(0.5, 0.5)
							bw.Size = _uo(14, 14)
							bw.BackgroundTransparency = 1
							bw.Visible = _F
							bw.Parent = sg
							local bx = _iw("UICorner")
							bx.CornerRadius = UDim.new(1, 0)
							bx.Parent = bw
							local by = _iw("UIStroke")
							by.Thickness = 1.5
							by.Color = _cn(1, 1, 1)
							by.Parent = bw
							local bz = _iw("Frame")
							bz.Name = "CrossH"
							bz.AnchorPoint = _v2(0.5, 0.5)
							bz.Size = _uo(16, 2)
							bz.Position = _us(0.5, 0.5)
							bz.BackgroundColor3 = _cn(1, 1, 1)
							bz.BorderSizePixel = 0
							bz.Visible = _F
							bz.Parent = sg
							local bA = _iw("Frame")
							bA.Name = "CrossV"
							bA.AnchorPoint = _v2(0.5, 0.5)
							bA.Size = _uo(2, 16)
							bA.Position = _us(0.5, 0.5)
							bA.BackgroundColor3 = _cn(1, 1, 1)
							bA.BorderSizePixel = 0
							bA.Visible = _F
							bA.Parent = sg
							bq.Gui = sg
							bq.Dot = bt
							bq.Ring = bw
							bq.CrossH = bz
							bq.CrossV = bA
							return bq
						end
						function bf.stepCursorOverlay()
							local bs = aF("CustomCursor", _F)
							local bt = aF("CustomCrosshair", _F)
							if not bs and not bt then
								if bq.Gui then
									if bq.Dot then
										bq.Dot.Visible = _F
									end
									if bq.Ring then
										bq.Ring.Visible = _F
									end
									if bq.CrossH then
										bq.CrossH.Visible = _F
									end
									if bq.CrossV then
										bq.CrossV.Visible = _F
									end
								end
								return
							end
							local st = bf.ensureCursorOverlay()
							if not st then
								return
							end
							if bs and aM and type(aM.GetMouseLocation) == "function" then
								local bu, bw = _pc(aM.GetMouseLocation, aM)
								if bu and _tf(bw) == "Vector2" then
									local bx = _tn(aF("CursorSize", 6)) or 6
									local by = _tn(aF("CursorRingSize", 14)) or 14
									local bz = aF("CursorFilled", _T)
									st.Dot.Visible = _T
									st.Dot.Size = _uo(bx, bx)
									st.Dot.Position = _uo(bw.X, bw.Y)
									st.Dot.BackgroundTransparency = bz and 0 or 1
									st.Ring.Visible = by > 0
									st.Ring.Size = _uo(by, by)
									st.Ring.Position = _uo(bw.X, bw.Y)
								end
							else
								st.Dot.Visible = _F
								st.Ring.Visible = _F
							end
							st.CrossH.Visible = bt
							st.CrossV.Visible = bt
						end
						function bf.destroyCursorOverlay()
							if bq.Gui and bq.Gui.Parent then
								_pc(bq.Gui.Destroy, bq.Gui)
							end
							bq.Gui = nil
							bq.Dot = nil
							bq.Ring = nil
							bq.CrossH = nil
							bq.CrossV = nil
						end
						bh.WhitelistMap = {}
						function bh.setTargetPlayer(bs)
							aB.ESPTargetPlayer = _ts(bs or "--")
						end
						function bh.stepESPFilters()
							local bs = ax.EspObjects
							if type(bs) ~= "table" then
								return
							end
							local bt = aF("ESPTargetOnly", _F)
							local bu = _ts(aF("ESPTargetPlayer", "--"))
							local bw = aF("ESPChams", _T)
							local bx = aF("ChamsColor", aB.PlayerESPColor or _cr(0, 210, 255))
							local by = _tn(aF("ChamsFillT", 0.65)) or 0.65
							for bz, bA in _pr(bs) do
								if _tf(bz) == "Instance" and type(bA) == "table" then
									local bB = bt and bu ~= "" and bu ~= "--" and bz.Name ~= bu
									if bA.Billboard then
										bA.Billboard.Enabled = not bB
									end
									if bA.Highlight then
										bA.Highlight.Enabled = bw and not bB
										bA.Highlight.FillColor = bx
										bA.Highlight.FillTransparency = by
									end
								end
							end
						end
						local bs = "KatalystHub/" .. aH .. "/rejoin_spot.json"
						function be.rejoinSameSpot()
							local bt = a8.getRoot()
							if bt then
								local bu = table.pack(bt.CFrame:GetComponents())
								local bw = {}
								for i = 1, bu.n do
									bw[i] = bu[i]
								end
								bc.writeJsonFile(bs, { place = game.PlaceId, at = os.time(), cf = bw })
							end
							bi("Rejoin", "Rejoining same spot...", 3, "Info")
							if aQ and aY then
								return _pc(aQ.TeleportToPlaceInstance, aQ, game.PlaceId, game.JobId, aY)
							end
							return _F
						end
						function be.restoreRejoinSpotOnLoad()
							local bt = bc.readJsonFile(bs, nil)
							if
								type(bt) ~= "table"
								or _tn(bt.place) ~= game.PlaceId
								or type(bt.cf) ~= "table"
								or #bt.cf < 12
							then
								return _F
							end
							if type(bc.delfile) == "function" then
								_pc(bc.delfile, bs)
							end
							if (os.time() - (_tn(bt.at) or 0)) > 180 then
								return _F
							end
							local n = bt.cf
							local bu = _cf(
								_tn(n[1]) or 0,
								_tn(n[2]) or 0,
								_tn(n[3]) or 0,
								_tn(n[4]) or 1,
								_tn(n[5]) or 0,
								_tn(n[6]) or 0,
								_tn(n[7]) or 0,
								_tn(n[8]) or 1,
								_tn(n[9]) or 0,
								_tn(n[10]) or 0,
								_tn(n[11]) or 0,
								_tn(n[12]) or 1
							)
							_tks(function()
								local bw = bc.now() + 12
								local bx = 0
								while bc.now() < bw and bx < 60 and not S.Unloaded do
									bx += 1
									local by = a8.getRoot()
									if by then
										by.CFrame = bu
										break
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						function be.copyJobId()
							return bc.copyToClipboard(_ts(game.JobId), "Server")
						end
						function be.bindAutoRejoin()
							if not aU or not aQ or not aY then
								return nil
							end
							local bt, bu = _pc(function()
								return aU.ErrorMessageChanged
							end)
							if not bt or not bu or type(bu.Connect) ~= "function" then
								return nil
							end
							return bn(
								"Mod01_AutoRejoin",
								bu:Connect(function()
									if not aF("AutoRejoin", _F) then
										return
									end
									local bw, bx = _pc(aU.GetErrorCode, aU)
									if bw and bx ~= Enum.ConnectionError.OK then
										_tkd(1.5, function()
											if aF("AutoRejoin", _F) and not S.Unloaded then
												_pc(aQ.Teleport, aQ, game.PlaceId, aY)
											end
										end)
									end
								end)
							)
						end
						function be.bindChattedCommands()
							if not aY then
								return nil
							end
							local bt, bu = _pc(function()
								return aY.Chatted
							end)
							if not bt or not bu or type(bu.Connect) ~= "function" then
								return nil
							end
							return bn(
								"Mod01_ChattedCmds",
								bu:Connect(function(bw)
									if type(bw) ~= "string" then
										return
									end
									local bx = bw:match("^%s*%.([%w_%-]+)")
									if not bx then
										return
									end
									local by = _slw(bx)
									if by == "rejoin" then
										be.rejoinSameSpot()
									elseif by == "hop" and type(ax.serverHop) == "function" then
										ax.serverHop(aF("HopTo", "Random"))
									elseif by == "ping" then
										bi("Ping", _sf("%.1f ms", a_.getPingMs()), 3, "Info")
									elseif by == "meter" then
										local r, t = a_.sampleShotMeter()
										local bz, bA = a_.computeTargetRatio(t)
										bi(
											"RH2 Shot Meter",
											_sf(
												"Profile=%s | Ratio=%s | Target=%.3f | Src=%s",
												_ts(bA),
												_ts(r or "idle"),
												bz,
												_ts(a_.State.ActiveMeterSource)
											),
											4,
											"Info"
										)
									end
								end)
							)
						end
					end
					do
						if aZ then
							local bo = aZ:AddGroupbox("RH2 Shot Profiles & Latency", "sliders")
							if bo then
								if bj("ShotProfile") then
									aB.ShotProfile = aB.ShotProfile or "JumpShot"
									bo:AddDropdown("ShotProfile", {
										Text = "Shot Profile",
										Description = "Selects timing curve and latency scaling for the shot type",
										Values = {
											"JumpShot",
											"Fadeaway",
											"Stepback",
											"MovingShot",
											"CatchAndShoot",
											"Layup",
											"Dunk",
											"FreeThrow",
											"Custom",
										},
										Default = "JumpShot",
										Callback = function(bq)
											if type(bq) == "string" then
												aB.ShotProfile = bq
												local bs = a_.getProfileConfig(bq)
												bl("MinGreenRatio", bs.minRatio)
											end
										end,
									})
								end
								if bj("PingCompensation") then
									aB.PingCompensation = aB.PingCompensation ~= _F
									bo:AddToggle("PingCompensation", {
										Text = "Latency Compensation",
										Description = "Adjusts green release target dynamically using live ping",
										Default = _T,
										Callback = function(bq)
											aB.PingCompensation = bq == _T
										end,
									})
								end
								if bj("ShotPingScale") then
									aB.ShotPingScale = aB.ShotPingScale or 0.00045
									bo:AddSlider("ShotPingScale", {
										Text = "Ping Scale (ratio/ms)",
										Description = "How much earlier per ms of ping to release",
										Default = 0.00045,
										Min = 0,
										Max = 0.0015,
										Decimals = 5,
										Callback = function(bq)
											aB.ShotPingScale = _tn(bq) or 0.00045
										end,
									})
								end
								if bj("DefenderCompensation") then
									aB.DefenderCompensation = aB.DefenderCompensation == _T
									bo:AddToggle("DefenderCompensation", {
										Text = "Contest Window Guard",
										Description = "Slightly tightens release when an opponent closes out",
										Default = _F,
										Callback = function(bq)
											aB.DefenderCompensation = bq == _T
										end,
									})
								end
								if bj("ShotTimingBlock") then
									aB.ShotTimingBlock = aB.ShotTimingBlock == _T
									bo:AddToggle("ShotTimingBlock", {
										Text = "Block Premature Release",
										Description = "Intercepts accidental early false Shooting remote releases",
										Default = _F,
										Callback = function(bq)
											aB.ShotTimingBlock = bq == _T
											if bq then
												a9.installNamecallHook()
											end
										end,
									})
								end
								if bj("AutoReleaseRemote") then
									aB.AutoReleaseRemote = aB.AutoReleaseRemote == _T
									bo:AddToggle("AutoReleaseRemote", {
										Text = "Dispatch Shooting Remote",
										Description = "Also fires the RH2 Shooting remote alongside key release",
										Default = _F,
										Callback = function(bq)
											aB.AutoReleaseRemote = bq == _T
										end,
									})
								end
								if bj("GuiMeterFallback") then
									aB.GuiMeterFallback = aB.GuiMeterFallback ~= _F
									bo:AddToggle("GuiMeterFallback", {
										Text = "GUI Meter Fallback",
										Description = "Reads PlayerGui shot meter bars when handler env is absent",
										Default = _T,
										Callback = function(bq)
											aB.GuiMeterFallback = bq == _T
										end,
									})
								end
							end
							local bq = aZ:AddGroupbox("RH2 Meter Calibration & Telemetry", "gauge")
							if bq then
								if bj("AutoCalibrateStep") then
									aB.AutoCalibrateStep = aB.AutoCalibrateStep or 4
									bq:AddSlider("AutoCalibrateStep", {
										Text = "Calibration Step",
										Description = "Milliseconds adjusted per Early/Late feedback sample",
										Default = 4,
										Min = 1,
										Max = 15,
										Decimals = 0,
										Suffix = "ms",
										Callback = function(bs)
											aB.AutoCalibrateStep = _tn(bs) or 4
										end,
									})
								end
								if bj("MinGreenRatio") then
									aB.MinGreenRatio = aB.MinGreenRatio or 0.72
									bq:AddSlider("MinGreenRatio", {
										Text = "Min Release Ratio",
										Description = "Lower clamp bound for computed shot release ratio",
										Default = 0.72,
										Min = 0.55,
										Max = 0.90,
										Decimals = 2,
										Callback = function(bs)
											aB.MinGreenRatio = _tn(bs) or 0.72
										end,
									})
								end
								bq:AddButton({
									Text = "Inspect Shot Meter & Ping",
									Description = "Displays active meter source, target ratio, and live ping",
									Callback = function()
										local bs, bt = a_.sampleShotMeter()
										local bu, bw = a_.computeTargetRatio(bt)
										local bx = a_.getPingMs()
										bi(
											"RH2 Shot Diagnostic",
											_sf(
												"Profile=%s | Ping=%.1fms | Target=%.3f | Live=%s (%s)",
												_ts(bw),
												bx,
												bu,
												_ts(bs or "idle"),
												_ts(a_.State.ActiveMeterSource)
											),
											4,
											"Info"
										)
									end,
								})
								bq:AddButton({
									Text = "Reset Shot Calibration",
									Description = "Resets ShotTimingOffset back to 0ms and clears history",
									Callback = function()
										aB.ShotTimingOffset = 0
										bl("ShotTimingOffset", 0)
										a_.State.TotalShotsTracked = 0
										a_.State.PerfectShotsTracked = 0
										table.clear(a_.State.ShotHistory)
										bi("Calibration", "Shot timing offset and telemetry reset", 2, "Info")
									end,
								})
							end
						end
						if a4 then
							local bo = a4:AddGroupbox("RH2 Avatar & Physics", "user")
							if bo then
								if bj("CFrameSpeed") then
									aB.CFrameSpeed = aB.CFrameSpeed == _T
									bo:AddToggle("CFrameSpeed", {
										Text = "CFrame Speed",
										Description = "Applies smooth positional stride along MoveDirection",
										Default = _F,
										Callback = function(bq)
											aB.CFrameSpeed = bq == _T
											ba.MovementState.CFrameSpeedEnabled = aB.CFrameSpeed
										end,
									})
								end
								if bj("CFrameSpeedVal") then
									aB.CFrameSpeedVal = aB.CFrameSpeedVal or 28
									bo:AddSlider("CFrameSpeedVal", {
										Text = "CFrame Stride Speed",
										Default = 28,
										Min = 10,
										Max = 100,
										Decimals = 0,
										Callback = function(bq)
											local bs = _tn(bq) or 28
											aB.CFrameSpeedVal = bs
											ba.MovementState.CFrameSpeedValue = bs
										end,
									})
								end
								if bj("CharScale") then
									aB.CharScale = aB.CharScale or 1
									bo:AddSlider("CharScale", {
										Text = "Avatar Scale (R15)",
										Default = 1,
										Min = 0.3,
										Max = 5,
										Decimals = 2,
										Callback = function(bq)
											aB.CharScale = _tn(bq) or 1
											ba.setCharacterScale(aB.CharScale)
										end,
									})
								end
								if bj("SpinBot") then
									aB.SpinBot = aB.SpinBot == _T
									bo:AddToggle("SpinBot", {
										Text = "Spin Character",
										Default = _F,
										Callback = function(bq)
											aB.SpinBot = bq == _T
											ba.setSpinEnabled(aB.SpinBot, aB.SpinSpeed)
										end,
									})
								end
								if bj("SpinSpeed") then
									aB.SpinSpeed = aB.SpinSpeed or 40
									bo:AddSlider("SpinSpeed", {
										Text = "Spin Degrees / Tick",
										Default = 40,
										Min = 5,
										Max = 180,
										Decimals = 0,
										Callback = function(bq)
											aB.SpinSpeed = _tn(bq) or 40
											ba.setSpinEnabled(aB.SpinBot, aB.SpinSpeed)
										end,
									})
								end
								if bj("FreezeChar") then
									aB.FreezeChar = aB.FreezeChar == _T
									bo:AddToggle("FreezeChar", {
										Text = "Freeze Character",
										Default = _F,
										Callback = function(bq)
											aB.FreezeChar = bq == _T
											ba.setFreezeEnabled(aB.FreezeChar)
										end,
									})
								end
								if bj("Ragdoll") then
									aB.Ragdoll = aB.Ragdoll == _T
									bo:AddToggle("Ragdoll", {
										Text = "PlatformStand / Ragdoll",
										Default = _F,
										Callback = function(bq)
											aB.Ragdoll = bq == _T
											ba.setRagdollEnabled(aB.Ragdoll)
										end,
									})
								end
							end
						end
						if a5 then
							local bo = a5:AddGroupbox("Atmosphere & Cursor", "sparkles")
							if bo then
								if bj("NoAtmosphere") then
									aB.NoAtmosphere = aB.NoAtmosphere == _T
									bo:AddToggle("NoAtmosphere", {
										Text = "No Atmosphere",
										Description = "Remove atmospheric fog and haze effects",
										Default = _F,
										Callback = function(bq)
											aB.NoAtmosphere = bq == _T
											ba.MovementState.NoAtmosphere = aB.NoAtmosphere
										end,
									})
								end
								if bj("CustomAmbient") then
									aB.CustomAmbient = aB.CustomAmbient == _T
									bo:AddToggle("CustomAmbient", {
										Text = "Custom Ambient",
										Description = "Change the world lighting color",
										Default = _F,
										Callback = function(bq)
											aB.CustomAmbient = bq == _T
											ba.MovementState.CustomAmbient = aB.CustomAmbient
										end,
									})
								end
								if bj("WorldAmbient") then
									aB.WorldAmbient = aB.WorldAmbient or _cr(128, 128, 128)
									bo:AddColorPicker("WorldAmbient", {
										Text = "Ambient Color",
										Default = _cr(128, 128, 128),
										Callback = function(bq)
											if _tf(bq) == "Color3" then
												aB.WorldAmbient = bq
												ba.MovementState.WorldAmbientColor = bq
											end
										end,
									})
								end
								if bj("CustomCursor") then
									aB.CustomCursor = aB.CustomCursor == _T
									bo:AddToggle("CustomCursor", {
										Text = "Dot Cursor",
										Description = "Use a custom dot cursor instead of the default",
										Default = _F,
										Callback = function(bq)
											aB.CustomCursor = bq == _T
										end,
									})
								end
								if bj("CursorFilled") then
									aB.CursorFilled = aB.CursorFilled ~= _F
									bo:AddToggle("CursorFilled", {
										Text = "Cursor Dot Filled",
										Default = _T,
										Callback = function(bq)
											aB.CursorFilled = bq == _T
										end,
									})
								end
								if bj("CursorSize") then
									aB.CursorSize = aB.CursorSize or 6
									bo:AddSlider("CursorSize", {
										Text = "Cursor Size",
										Description = "How big the dot is",
										Default = 6,
										Min = 2,
										Max = 20,
										Decimals = 0,
										Callback = function(bq)
											aB.CursorSize = _tn(bq) or 6
										end,
									})
								end
								if bj("CursorRingSize") then
									aB.CursorRingSize = aB.CursorRingSize or 14
									bo:AddSlider("CursorRingSize", {
										Text = "Cursor Ring Size",
										Description = "How big the ring around the dot is",
										Default = 14,
										Min = 0,
										Max = 30,
										Decimals = 0,
										Callback = function(bq)
											aB.CursorRingSize = _tn(bq) or 14
										end,
									})
								end
								if bj("CustomCrosshair") then
									aB.CustomCrosshair = aB.CustomCrosshair == _T
									bo:AddToggle("CustomCrosshair", {
										Text = "Crosshair",
										Description = "Show a crosshair in the center of your screen",
										Default = _F,
										Callback = function(bq)
											aB.CustomCrosshair = bq == _T
										end,
									})
								end
							end
						end
						if a6 then
							local bo = a6:AddGroupbox("Target & Chams Style", "target")
							if bo then
								if bj("ESPTargetPlayer") then
									aB.ESPTargetPlayer = aB.ESPTargetPlayer or "--"
									local bq = { "--" }
									if aJ and type(aJ.GetPlayers) == "function" then
										local bs, bt = _pc(aJ.GetPlayers, aJ)
										if bs and type(bt) == "table" then
											for _, bu in _ip(bt) do
												if bu ~= aY then
													_tin(bq, bu.Name)
												end
											end
										end
									end
									bo:AddDropdown("ESPTargetPlayer", {
										Text = "ESP Target",
										Description = "Only show ESP on this player when single target is active",
										Values = bq,
										Default = "--",
										Callback = function(bs)
											bh.setTargetPlayer(bs)
										end,
									})
								end
								if bj("ESPTargetOnly") then
									aB.ESPTargetOnly = aB.ESPTargetOnly == _T
									bo:AddToggle("ESPTargetOnly", {
										Text = "ESP Single Player",
										Description = "Only show ESP on the player picked above",
										Default = _F,
										Callback = function(bq)
											aB.ESPTargetOnly = bq == _T
										end,
									})
								end
								if bj("ChamsFillT") then
									aB.ChamsFillT = aB.ChamsFillT or 0.65
									bo:AddSlider("ChamsFillT", {
										Text = "Chams Fill Trans",
										Description = "How see-through chams are",
										Default = 0.65,
										Min = 0,
										Max = 1,
										Decimals = 2,
										Callback = function(bq)
											aB.ChamsFillT = _tn(bq) or 0.65
										end,
									})
								end
								if bj("ChamsColor") then
									aB.ChamsColor = aB.ChamsColor or _cr(0, 210, 255)
									bo:AddColorPicker("ChamsColor", {
										Text = "Chams Color",
										Default = _cr(0, 210, 255),
										Callback = function(bq)
											if _tf(bq) == "Color3" then
												aB.ChamsColor = bq
											end
										end,
									})
								end
							end
						end
						if a7 then
							local bo = a7:AddGroupbox("Hooks, Telemetry & Server Tools", "terminal")
							if bo then
								if bj("AntiKick") then
									aB.AntiKick = aB.AntiKick == _T
									bo:AddToggle("AntiKick", {
										Text = "Anti Kick",
										Description = "Blocks client-side Kick calls via __namecall",
										Default = _F,
										Callback = function(bq)
											aB.AntiKick = bq == _T
											aD.AntiKickActive = aB.AntiKick
											if bq then
												a9.installNamecallHook()
											end
										end,
									})
								end
								if bj("DisableErrorConns") then
									aB.DisableErrorConns = aB.DisableErrorConns == _T
									bo:AddToggle("DisableErrorConns", {
										Text = "Disable Error Telemetry",
										Description = "Disables ScriptContext.Error connections via getconnections",
										Default = _F,
										Callback = function(bq)
											aB.DisableErrorConns = bq == _T
											if bq then
												local bs = a9.disableErrorConnections()
												bi("Hooks", "Disabled " .. _ts(bs) .. " error connection(s)", 3, "Info")
											else
												a9.restoreErrorConnections()
											end
										end,
									})
								end
								if bj("NetSpy") then
									aB.NetSpy = aB.NetSpy == _T
									bo:AddToggle("NetSpy", {
										Text = "NetSpy Ring Buffer",
										Description = "Captures outbound FireServer/InvokeServer calls in memory",
										Default = _F,
										Callback = function(bq)
											aB.NetSpy = bq == _T
											if bq then
												a9.installNamecallHook()
											end
										end,
									})
								end
								if bj("RakNetDesync") then
									aB.RakNetDesync = aB.RakNetDesync == _T
									bo:AddToggle("RakNetDesync", {
										Text = "RakNet Desync",
										Description = "Pauses outbound RakNet packets when supported by executor",
										Default = _F,
										Callback = function(bq)
											aB.RakNetDesync = bq == _T
											a9.setRakNetDesync(aB.RakNetDesync)
										end,
									})
								end
								if bj("AutoRejoin") then
									aB.AutoRejoin = aB.AutoRejoin == _T
									bo:AddToggle("AutoRejoin", {
										Text = "Auto Rejoin on Disconnect",
										Default = _F,
										Callback = function(bq)
											aB.AutoRejoin = bq == _T
										end,
									})
								end
								bo:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Rejoins and restores your current CFrame",
									Callback = function()
										be.rejoinSameSpot()
									end,
								})
								bo:AddButton({
									Text = "Copy Job ID",
									Callback = function()
										be.copyJobId()
									end,
								})
								bo:AddButton({
									Text = "Scan RH2 Remotes & Hoops",
									Description = "Scans remotes, hoops, Gameplay.Handler env & GC tables",
									Callback = function()
										local bq = a8.listAllRemotes()
										local bs = a8.findHoops()
										local bt = a9.getGameplayHandlerEnv(_T)
										local bu = a9.scanRH2GameplayTables()
										bi(
											"RH2 Diagnostics",
											_sf(
												"Remotes=%d | Hoops=%d | HandlerEnv=%s | GCTables=%d",
												#bq,
												#bs,
												_ts(bt ~= nil),
												#bu
											),
											4,
											"Info"
										)
									end,
								})
								bo:AddButton({
									Text = "Memory & Compat Check",
									Description = "Reports executor capability score and memory usage",
									Callback = function()
										local bq = bc.getCompatibilityMatrix()
										local bs = bc.getMemoryUsageMb()
										local bt = bs and _sf("%.1f MB", bs) or "n/a"
										bi(
											"Runtime Status",
											_sf("%s | Compat=%d/%d | Mem=%s", bq.executor, bq.passed, bq.total, bt),
											4,
											"Info"
										)
									end,
								})
							end
						end
					end
					do
						a9.bindLocalCharacterLifecycle(function()
							a_.attachWatchers()
							a9.getGameplayHandlerEnv(_T)
						end)
						if aF("AntiKick", _F) or aF("ShotTimingBlock", _F) or aF("NetSpy", _F) then
							a9.installNamecallHook()
						end
						be.restoreRejoinSpotOnLoad()
						be.bindAutoRejoin()
						be.bindChattedCommands()
						if aX and type(aX.MessageOut) ~= "nil" then
							local bo, bq = _pc(function()
								return aX.MessageOut
							end)
							if bo and bq and type(bq.Connect) == "function" then
								bn(
									"Mod01_LogWatcher",
									bq:Connect(function(bs, bt)
										if bt == Enum.MessageType.MessageError and type(bs) == "string" then
											if bs:find(aH, 1, _T) and not bs:find("zero script stopped", 1, _T) then
												a9.State.LastErrorText = bd.AnonymizePlayerNames(bs)
											end
										end
									end)
								)
							end
						end
						local bo = 0
						_tin(S.StepHooks, {
							name = "Mod01_RH2Step",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								a_.applyInfiniteStamina()
								a_.evaluateShotMeterTick(dt)
								ba.stepMovementAndVisuals(dt)
								bo += (_tn(dt) or 0)
								if bo >= 0.2 then
									bo = 0
									bh.stepESPFilters()
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod01_RH2Render",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								if aF("AutoGreen", _F) then
									a_.evaluateShotMeterTick(dt)
								end
								bf.stepCursorOverlay()
							end,
						})
						_tin(S.UnloadHooks, function()
							a_.detachWatchers()
							ba.cleanupMovementHelpers()
							bf.destroyCursorOverlay()
							a9.uninstallAll()
							for _, bq in _ip(bm) do
								if
									_tf(bq) == "RBXScriptConnection"
									or (type(bq) == "table" and type(bq.Disconnect) == "function")
								then
									_pc(bq.Disconnect, bq)
								end
							end
							table.clear(bm)
							for bq in _pr(aC) do
								if type(bq) == "string" and bq:sub(1, 6) == "Mod01_" then
									aG(bq)
								end
							end
							table.clear(a8.Cache)
							table.clear(a8.Aliases)
						end)
					end
				end
			end)()
			if type(aw) == "function" then
				aw(av)
			end
		end
		do
			local aw = (function()
				return function(ax)
					if type(ax) ~= "table" then
						return
					end
					local ay = ax.Library
					local az = ax.Window
					local aA = ax.Tabs or {}
					local S = ax.S or {}
					local aB = ax.State or S.State or {}
					local aC = ax.Connections or S.Connections or {}
					local aD = ax.SavedOriginals or {}
					local aE = ax.Players or game:GetService("Players")
					local aF = ax.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aG = ax.RunService or game:GetService("RunService")
					local aH = ax.UserInputService or game:GetService("UserInputService")
					local aI = ax.HttpService or game:GetService("HttpService")
					local aJ = ax.VirtualInputManager or game:GetService("VirtualInputManager")
					local aK = ax.LocalPlayer or (aE and aE.LocalPlayer)
					local aL = ax.CLEAN_SLUG or "RH2_The_Journey_BETA"
					local aM = aA.DribbleTab or ax.DribbleTab
					local aN = aA.GuardTab or ax.GuardTab
					local aO = aA.MovementTab or ax.MovementTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local aP = ax.GameplayMoveExt or {}
					ax.GameplayMoveExt = aP
					aP.Version = "2.1.0"
					aP.Slug = aL
					aP.Helpers = aP.Helpers or {}
					aP.Runtime = aP.Runtime or {}
					aP.Dribble = aP.Dribble or {}
					aP.Guard = aP.Guard or {}
					aP.Movement = aP.Movement or {}
					aP.State = aP.State or {}
					aP.Registry = aP.Registry or {}
					local function aQ(aR, aS, aT, aU)
						if ay and type(ay.Notify) == "function" then
							local aV =
								{ Title = _ts(aR or "Katalyst"), Description = _ts(aS or ""), Time = _tn(aT) or 3 }
							if type(aU) == "string" and aU ~= "" then
								aV.Type = aU
							end
							_pc(ay.Notify, ay, aV)
						end
					end
					local aR = ax.safeCall
						or function(aS, fn, ...)
							local ok, aT = _pc(fn, ...)
							if not ok then
								aQ("Module Notice", _ts(aS) .. ": " .. _ts(aT), 3, "Error")
							end
							return ok, aT
						end
					local aS = ax.getFlag
						or function(aT, aU)
							if type(aB) == "table" and aB[aT] ~= nil then
								return aB[aT]
							end
							if type(aP.State) == "table" and aP.State[aT] ~= nil then
								return aP.State[aT]
							end
							local aV = ay and ay.Flags or {}
							if aV[aT] ~= nil then
								return aV[aT]
							end
							local aW = ay and ay.Options and ay.Options[aT]
							if type(aW) == "table" and aW.Value ~= nil then
								return aW.Value
							end
							return aU
						end
					do
						local aT = aP.Helpers
						local aU = {}
						local aV = {}
						local aW = {}
						aW.__index = aW
						local function aX(aY)
							if type(aY) ~= "string" or aY == "" then
								return nil
							end
							local aZ = _rg(_G, aY)
							if aZ ~= nil then
								return aZ
							end
							local a0 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(a0) == "function" then
								local a3, a4 = _pc(a0)
								if a3 and type(a4) == "table" then
									local a5 = _rg(a4, aY)
									if a5 ~= nil then
										return a5
									end
								end
							end
							return nil
						end
						aT.resolveGlobal = aX
						aP.ExecEnvFallback = aP.ExecEnvFallback or {}
						local function aY()
							local aZ = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(aZ) == "function" then
								local a0, a3 = _pc(aZ)
								if a0 and type(a3) == "table" then
									if type(table.isfrozen) ~= "function" or not table.isfrozen(a3) then
										return a3
									end
								end
							end
							if type(table.isfrozen) == "function" and table.isfrozen(_G) then
								return aP.ExecEnvFallback
							end
							return _G
						end
						aT.getExecEnv = aY
						aT.notify = aQ
						local function aZ(a0, a3)
							local a4 = _ts(a0 or a3 or "Remote")
							if aV[a4] then
								return
							end
							aV[a4] = _T
							aQ(
								"Live Endpoint Offline",
								_ts(a3 or a4) .. " is not active in this session; using local fallback.",
								3,
								"Info"
							)
						end
						aT.notifyMissingRemote = aZ
						local function a0(a3, a4, a5)
							if _tf(a3) ~= "Instance" and type(a3) ~= "table" then
								return nil
							end
							local a6 = a3.FindFirstChild
							if type(a6) ~= "function" then
								return nil
							end
							local ok, a7 = _pc(a6, a3, a4, a5 == _T)
							if ok then
								return a7
							end
							return nil
						end
						aT.safeFindFirstChild = a0
						local function a3(a4, a5)
							if _tf(a4) ~= "Instance" and type(a4) ~= "table" then
								return _F
							end
							local fn = a4.IsA
							if type(fn) ~= "function" then
								return _F
							end
							local ok, a6 = _pc(fn, a4, a5)
							return ok and a6 == _T
						end
						aT.safeIsA = a3
						local function a4(a5, a6)
							if _tf(a5) ~= "Instance" and type(a5) ~= "table" then
								return nil
							end
							local a7 = a5.FindFirstChildOfClass
							if type(a7) ~= "function" then
								return nil
							end
							local ok, a8 = _pc(a7, a5, a6)
							if ok then
								return a8
							end
							return nil
						end
						aT.safeFindFirstChildOfClass = a4
						local function a5(a6)
							if _tf(a6) ~= "Instance" and type(a6) ~= "table" then
								return {}
							end
							local a7 = a6.GetChildren
							if type(a7) ~= "function" then
								return {}
							end
							local ok, a8 = _pc(a7, a6)
							if ok and type(a8) == "table" then
								return a8
							end
							return {}
						end
						aT.safeGetChildren = a5
						local function a6(a7)
							if _tf(a7) ~= "Instance" and type(a7) ~= "table" then
								return {}
							end
							local a8 = a7.GetDescendants
							if type(a8) ~= "function" then
								return {}
							end
							local ok, a9 = _pc(a8, a7)
							if ok and type(a9) == "table" then
								return a9
							end
							return {}
						end
						aT.safeGetDescendants = a6
						local function a7(a8, a9)
							if a8 == nil or type(a9) ~= "function" then
								return nil
							end
							local a_ = _tf(a8)
							if a_ ~= "RBXScriptSignal" and type(a8) ~= "table" then
								return nil
							end
							local ba = a8.Connect
							if type(ba) ~= "function" then
								return nil
							end
							local ok, bc = _pc(ba, a8, a9)
							if ok and bc ~= nil then
								return bc
							end
							return nil
						end
						aT.safeConnectSignal = a7
						local function a8()
							if type(ax.getCharacter) == "function" then
								local ok, c = _pc(ax.getCharacter)
								if ok and c ~= nil then
									if _tf(c) == "Instance" and c.Parent ~= nil then
										return c
									elseif type(c) == "table" then
										return c
									end
								end
							end
							if aK ~= nil then
								local a9, a_ = _pc(function()
									return aK.Character
								end)
								if a9 and a_ ~= nil then
									if _tf(a_) == "Instance" then
										if a_.Parent ~= nil then
											return a_
										end
									else
										return a_
									end
								end
							end
							return nil
						end
						aT.getCharacter = a8
						local function a9()
							local a_ = a8()
							if not a_ then
								return nil
							end
							local ba = a0(a_, "HumanoidRootPart", _F)
							if ba then
								return ba
							end
							local bc, bd = _pc(function()
								return a_.PrimaryPart
							end)
							if bc and bd then
								return bd
							end
							return a0(a_, "UpperTorso", _F) or a0(a_, "Torso", _F)
						end
						aT.getRoot = a9
						local function a_()
							local ba = a8()
							if not ba then
								return nil
							end
							return a4(ba, "Humanoid") or a0(ba, "Humanoid", _F)
						end
						aT.getHumanoid = a_
						local function ba()
							if type(ax.getCamera) == "function" then
								local ok, bc = _pc(ax.getCamera)
								if ok and bc then
									return bc
								end
							end
							if workspace then
								local bc, bd = _pc(function()
									return workspace.CurrentCamera
								end)
								if bc then
									return bd
								end
							end
							return nil
						end
						aT.getCamera = ba
						local function bc(bd)
							if not bd then
								return _V3.zero
							end
							local ok, be = _pc(function()
								return bd.AssemblyLinearVelocity
							end)
							if ok and _tf(be) == "Vector3" then
								return be
							end
							local bf, bh = _pc(function()
								return bd.Velocity
							end)
							if bf and _tf(bh) == "Vector3" then
								return bh
							end
							return _V3.zero
						end
						aT.safeReadLinearVelocity = bc
						local function bd(be, bf)
							if not be or _tf(bf) ~= "Vector3" then
								return _F
							end
							local ok = _pc(function()
								be.AssemblyLinearVelocity = bf
							end)
							if ok then
								return _T
							end
							local bh = _pc(function()
								be.Velocity = bf
							end)
							return bh
						end
						aT.safeWriteLinearVelocity = bd
						local function be(bf)
							if not bf then
								return _V3.zero
							end
							local ok, bh = _pc(function()
								return bf.AssemblyAngularVelocity
							end)
							if ok and _tf(bh) == "Vector3" then
								return bh
							end
							return _V3.zero
						end
						aT.safeReadAngularVelocity = be
						local function bf(bh, bi)
							if not bh or _tf(bi) ~= "Vector3" then
								return _F
							end
							local ok = _pc(function()
								bh.AssemblyAngularVelocity = bi
							end)
							return ok
						end
						aT.safeWriteAngularVelocity = bf
						local function bh(bi, bj, bk)
							if type(bi) ~= "table" or type(bi.SetValue) ~= "function" then
								return _F
							end
							if bi.Value == bj then
								return _F
							end
							if aU[bi] then
								return _F
							end
							aU[bi] = _T
							local ok = _pc(bi.SetValue, bi, bj, bk)
							aU[bi] = nil
							return ok
						end
						aT.safeSetValue = bh
						local function bi(bj)
							if type(bj) ~= "string" or bj == "" then
								return _F
							end
							if not ay or type(ay.Options) ~= "table" then
								return _F
							end
							return ay.Options[bj] == nil and (not ay.Toggles or ay.Toggles[bj] == nil)
						end
						aT.isControlMissing = bi
						local function bj(bk, bl)
							if aP.State[bk] == nil and bl ~= nil then
								aP.State[bk] = bl
							end
							if aB[bk] == nil and bl ~= nil then
								aB[bk] = bl
							end
						end
						aT.ensureStateDefault = bj
						local function bk(bl, bm, bn)
							if not bl or type(bl.AddToggle) ~= "function" then
								return nil
							end
							if not bi(bm) then
								return ay.Options[bm] or (ay.Toggles and ay.Toggles[bm])
							end
							bj(bm, bn and bn.Default)
							local ok, bo = _pc(bl.AddToggle, bl, bm, bn)
							if ok and bo then
								aP.Registry[bm] = bo
								return bo
							end
							return nil
						end
						aT.safeAddToggle = bk
						local function bl(bm, bn, bo)
							if not bm or type(bm.AddSlider) ~= "function" then
								return nil
							end
							if not bi(bn) then
								return ay.Options[bn]
							end
							bj(bn, bo and bo.Default)
							local ok, bq = _pc(bm.AddSlider, bm, bn, bo)
							if ok and bq then
								aP.Registry[bn] = bq
								return bq
							end
							return nil
						end
						aT.safeAddSlider = bl
						local function bm(bn, bo, bq)
							if not bn or type(bn.AddDropdown) ~= "function" then
								return nil
							end
							if not bi(bo) then
								return ay.Options[bo]
							end
							bj(bo, bq and bq.Default)
							local ok, bs = _pc(bn.AddDropdown, bn, bo, bq)
							if ok and bs then
								aP.Registry[bo] = bs
								return bs
							end
							return nil
						end
						aT.safeAddDropdown = bm
						local function bn(bo, bq, bs)
							if not bo or type(bo.AddInput) ~= "function" then
								return nil
							end
							if not bi(bq) then
								return ay.Options[bq]
							end
							bj(bq, bs and bs.Default)
							local ok, bt = _pc(bo.AddInput, bo, bq, bs)
							if ok and bt then
								aP.Registry[bq] = bt
								return bt
							end
							return nil
						end
						aT.safeAddInput = bn
						local function bo(bq, bs)
							if not bq or type(bq.AddButton) ~= "function" then
								return nil
							end
							local ok, bt = _pc(bq.AddButton, bq, bs)
							if ok then
								return bt
							end
							return nil
						end
						aT.safeAddButton = bo
						local function bq(bs, a, b)
							if not bs then
								return nil
							end
							if type(bs.AddButtonRow) == "function" then
								local ok, bt = _pc(bs.AddButtonRow, bs, a, b)
								if ok then
									return bt
								end
							end
							if type(bs.AddButton) == "function" then
								if a then
									_pc(bs.AddButton, bs, a)
								end
								if b then
									_pc(bs.AddButton, bs, b)
								end
							end
							return nil
						end
						aT.safeAddButtonRow = bq
						local function bs(bt, bu)
							if not bt or not ay or type(ay.BindKeybind) ~= "function" then
								return nil
							end
							local ok, kb = _pc(ay.BindKeybind, ay, bt, bu)
							if ok then
								return kb
							end
							return nil
						end
						aT.safeBindKeybind = bs
						local function bt(bu, fn)
							if not ay or type(ay.Options) ~= "table" or type(fn) ~= "function" then
								return nil
							end
							local bw = ay.Options[bu] or (ay.Toggles and ay.Toggles[bu])
							if type(bw) == "table" then
								if type(bw.OnChanged) == "function" then
									_pc(bw.OnChanged, bw, fn)
								elseif type(bw.Callbacks) == "table" then
									_tin(bw.Callbacks, fn)
								end
								return bw
							end
							return nil
						end
						aT.hookOptionChanged = bt
						local function bu(bw)
							if type(ax.clearConnection) == "function" then
								_pc(ax.clearConnection, bw)
							end
							local c = aC[bw]
							if c then
								if
									_tf(c) == "RBXScriptConnection"
									or (type(c) == "table" and type(c.Disconnect) == "function")
								then
									_pc(function()
										c:Disconnect()
									end)
								end
								aC[bw] = nil
							end
						end
						aT.dropConn = bu
						local function bw(bx, by)
							bu(bx)
							if by then
								aC[bx] = by
								_tin(S.TempConnections, by)
							end
							return by
						end
						aT.trackConn = bw
						local function bx(by, bz, bA)
							local bB = _tn(bA) or 60
							local dt = _tn(bz) or 0.05
							local bC = 0
							while bC < bB do
								if S.Unloaded or (ay and ay.Unloaded) then
									return _F
								end
								if type(by) == "function" then
									local ok, bD = _pc(by)
									if ok and bD then
										return _T
									end
								end
								bC += 1
								_tkw(dt)
							end
							return _F
						end
						aT.waitBounded = bx
						local function by(bz, bA)
							if _tf(bz) ~= "EnumItem" then
								return _F
							end
							if type(ax.tapKey) == "function" then
								local ok = _pc(ax.tapKey, bz, bA)
								if ok then
									return _T
								end
							end
							if not aJ or type(aJ.SendKeyEvent) ~= "function" then
								return _F
							end
							local bB = _pc(aJ.SendKeyEvent, aJ, _T, bz, _F, game)
							if bA and bA > 0 then
								_tkw(_mn(bA, 0.5))
							end
							local bC = _pc(aJ.SendKeyEvent, aJ, _F, bz, _F, game)
							return bB and bC
						end
						aT.tapKey = by
						local function bz(bA)
							local fn = aX("readfile")
							if type(fn) ~= "function" then
								return nil
							end
							local ok, bB = _pc(fn, bA)
							if ok and type(bB) == "string" then
								return bB
							end
							return nil
						end
						aT.safeReadFile = bz
						local function bA(bB, bC)
							local bD = aX("makefolder")
							if type(bD) == "function" then
								_pc(bD, "KatalystHub")
								_pc(bD, "KatalystHub/" .. aL)
							end
							local fn = aX("writefile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, bB, _ts(bC or ""))
							return ok
						end
						aT.safeWriteFile = bA
						local function bB(bC)
							local fn = aX("isfile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, bD = _pc(fn, bC)
							return ok and bD == _T
						end
						aT.safeIsFile = bB
						local function bC(bD)
							local t = _tf(bD)
							if t == "RBXScriptConnection" then
								_pc(function()
									bD:Disconnect()
								end)
							elseif t == "Instance" then
								_pc(function()
									bD:Destroy()
								end)
							elseif t == "thread" then
								if coroutine.status(bD) ~= "dead" then
									_pc(task.cancel, bD)
								end
							elseif t == "function" then
								_pc(bD)
							elseif t == "table" then
								if type(bD.Destroy) == "function" then
									_pc(bD.Destroy, bD)
								elseif type(bD.Disconnect) == "function" then
									_pc(bD.Disconnect, bD)
								elseif type(bD.Clean) == "function" then
									_pc(bD.Clean, bD)
								end
							end
						end
						function aW.new()
							return _sm({ jobs = {}, named = {} }, aW)
						end
						function aW:Give(bD, bE)
							if bD == nil then
								return nil
							end
							if bE ~= nil then
								self:Drop(bE)
								self.named[bE] = bD
							else
								_tin(self.jobs, bD)
							end
							return bD
						end
						function aW:Drop(bD)
							local bE = self.named[bD]
							if bE ~= nil then
								self.named[bD] = nil
								bC(bE)
							end
						end
						function aW:Clean()
							local bD = self.jobs
							local bE = self.named
							self.jobs = {}
							self.named = {}
							for _, bF in _ip(bD) do
								bC(bF)
							end
							for _, bF in _pr(bE) do
								bC(bF)
							end
						end
						aP.Maid = aP.Maid or aW.new()
					end
					do
						local aT = aP.Helpers
						local aU = aP.Runtime
						aU.GoalsCache = aU.GoalsCache or {}
						aU.BallsCache = aU.BallsCache or {}
						aU.LastGoalScanAt = 0
						aU.LastBallScanAt = 0
						aU.HandlerEnv = nil
						aU.HandlerScript = nil
						aU.OrigSmoothStamina = nil
						aU.StaminaHooked = _F
						aU.ActivatedToolConn = nil
						aU.LastActivatedTool = nil
						aU.LastToolActivatedAt = 0
						aU.HumStateConn = nil
						aU.LastHumStateChar = nil
						aU.CurrentHumState = nil
						aU.LastJumpedAt = 0
						aU.LastLandedAt = 0
						local aV = { "dribble", "cross", "hesi", "spin", "btb", "snatch", "behind", "sizeup", "combo" }
						local aW = { "steal", "reach", "swipe", "lunge", "poke", "rip" }
						local aX = {
							"shoot",
							"shot",
							"jumper",
							"fade",
							"stepback",
							"layup",
							"dunk",
							"hook",
							"floater",
							"release",
						}
						local function aY(aZ)
							if _tf(aZ) == "EnumItem" then
								return aZ
							end
							if type(aZ) ~= "string" then
								return nil
							end
							local a0 = aZ:match("^%s*(.-)%s*$")
							if a0 == "" then
								return nil
							end
							if #a0 == 1 then
								a0 = a0:upper()
							end
							local ok, kc = _pc(function()
								return Enum.KeyCode[a0]
							end)
							if ok and _tf(kc) == "EnumItem" then
								return kc
							end
							return nil
						end
						aU.parseKeyCode = aY
						local function aZ(a0)
							if not a0 then
								return {}
							end
							local a3 = aT.safeFindFirstChildOfClass(a0, "Animator")
							if a3 and type(a3.GetPlayingAnimationTracks) == "function" then
								local ok, a4 = _pc(a3.GetPlayingAnimationTracks, a3)
								if ok and type(a4) == "table" then
									return a4
								end
							end
							if type(a0.GetPlayingAnimationTracks) == "function" then
								local ok, a4 = _pc(a0.GetPlayingAnimationTracks, a0)
								if ok and type(a4) == "table" then
									return a4
								end
							end
							return {}
						end
						aU.getPlayingAnimations = aZ
						local function a0(a3, a4)
							if not a3 or type(a4) ~= "table" then
								return _F, nil
							end
							local a5 = aZ(a3)
							for _, a6 in _ip(a5) do
								local a7, a8 = _pc(function()
									return a6.Name
								end)
								local a9 = (a7 and type(a8) == "string") and a8:lower() or ""
								local a_ = ""
								local ba, bc = _pc(function()
									return a6.Animation
								end)
								if ba and bc then
									local bd, be = _pc(function()
										return bc.Name
									end)
									if bd and type(be) == "string" then
										a_ = be:lower()
									end
								end
								for _, kw in _ip(a4) do
									if (a9 ~= "" and a9:find(kw, 1, _T)) or (a_ ~= "" and a_:find(kw, 1, _T)) then
										return _T, a6
									end
								end
							end
							return _F, nil
						end
						aU.isPlayingAnimMatch = a0
						function aU.isDribblingAnim(a3)
							return a0(a3, aV)
						end
						function aU.isStealingAnim(a3)
							return a0(a3, aW)
						end
						function aU.isShootingAnim(a3)
							return a0(a3, aX)
						end
						function aU.resolveGameplayHandler(a3)
							if not workspace or not aK then
								if a3 then
									aT.notifyMissingRemote("GameplayHandler", "RH2 Gameplay.Handler")
								end
								return nil, nil
							end
							local a4 = aT.safeFindFirstChild(workspace, "Humanoids", _F)
							local a5 = a4 and aT.safeFindFirstChild(a4, aK.Name, _F)
							local a6 = a5 and aT.safeFindFirstChild(a5, "GameplayScripts", _F)
							local a7 = a6 and aT.safeFindFirstChild(a6, "Gameplay.Handler", _F)
							if not a7 then
								local a8 = aT.getCharacter()
								if a8 then
									local a9 = aT.safeFindFirstChild(a8, "GameplayScripts", _F)
									a7 = a9 and aT.safeFindFirstChild(a9, "Gameplay.Handler", _F)
								end
							end
							if not a7 then
								aU.HandlerScript = nil
								aU.HandlerEnv = nil
								if a3 then
									aT.notifyMissingRemote("GameplayHandler", "RH2 Gameplay.Handler")
								end
								return nil, nil
							end
							aU.HandlerScript = a7
							local a8 = aT.resolveGlobal("getsenv")
							if type(a8) == "function" then
								local ok, a9 = _pc(a8, a7)
								if ok and type(a9) == "table" then
									aU.HandlerEnv = a9
									return a9, a7
								end
							end
							aU.HandlerEnv = nil
							return nil, a7
						end
						function aU.hookStaminaHandler(a3)
							local a4 = _sl(1, aU.resolveGameplayHandler(_F))
							if type(a4) ~= "table" then
								if a3 and not aU.StaminaHooked then
									aT.notifyMissingRemote("smoothStaminaMeterTo", "RH2 Stamina Meter Handler")
								end
								return _F
							end
							local fn = _rg(a4, "smoothStaminaMeterTo")
							if a3 then
								if type(fn) == "function" and not aU.StaminaHooked then
									aU.OrigSmoothStamina = fn
									local a5 = aT.resolveGlobal("newcclosure")
									local a6 = function(a7, ...)
										if aS("InfStamina", _F) or aS("StaminaLockFull", _F) then
											local a8 = _tn(aS("InfStaminaValue", 100)) or 100
											local a9 = (type(a7) == "number" and a7 <= 1.05) and (a8 / 100) or a8
											return aU.OrigSmoothStamina(a9, ...)
										end
										return aU.OrigSmoothStamina(a7, ...)
									end
									if type(a5) == "function" then
										local a7, a8 = _pc(a5, a6)
										if a7 and type(a8) == "function" then
											a6 = a8
										end
									end
									local a7 = _pc(rawset, a4, "smoothStaminaMeterTo", a6)
									if a7 then
										aU.StaminaHooked = _T
										return _T
									end
								end
								return aU.StaminaHooked
							else
								if aU.StaminaHooked and type(aU.OrigSmoothStamina) == "function" then
									_pc(rawset, a4, "smoothStaminaMeterTo", aU.OrigSmoothStamina)
								end
								aU.StaminaHooked = _F
								return _T
							end
						end
						local function a3(a4)
							if not aE or not a4 or type(aE.GetPlayerFromCharacter) ~= "function" then
								return nil
							end
							local ok, a5 = _pc(aE.GetPlayerFromCharacter, aE, a4)
							if ok then
								return a5
							end
							return nil
						end
						local function a4(a5)
							if not a5 then
								return nil, nil
							end
							if _tf(a5) == "Instance" or type(a5) == "table" then
								if aT.safeIsA(a5, "BasePart") then
									return a5.Position, a5
								end
								local a6 = aT.safeFindFirstChild(a5, "Rim", _T)
									or aT.safeFindFirstChild(a5, "Hoop", _T)
									or aT.safeFindFirstChild(a5, "Goal", _T)
									or aT.safeFindFirstChild(a5, "Backboard", _T)
								if a6 and aT.safeIsA(a6, "BasePart") then
									return a6.Position, a6
								end
								if aT.safeIsA(a5, "Model") and type(a5.GetPivot) == "function" then
									local a7, a8 = _pc(a5.GetPivot, a5)
									if a7 and _tf(a8) == "CFrame" then
										return a8.Position, a5
									end
								end
								local a7 = aT.safeFindFirstChildOfClass(a5, "BasePart")
								if a7 then
									return a7.Position, a7
								end
							end
							return nil, nil
						end
						function aU.scanGoals(a5)
							local a6 = os.clock()
							if not a5 and (a6 - aU.LastGoalScanAt) < 1.5 and #aU.GoalsCache > 0 then
								return aU.GoalsCache
							end
							aU.LastGoalScanAt = a6
							table.clear(aU.GoalsCache)
							if not workspace then
								return aU.GoalsCache
							end
							local a7 = aT.safeFindFirstChild(workspace, "Goals", _F)
								or aT.safeFindFirstChild(workspace, "Hoops", _F)
								or aT.safeFindFirstChild(workspace, "Baskets", _F)
							if a7 then
								for _, a8 in _ip(aT.safeGetChildren(a7)) do
									local a9, a_ = a4(a8)
									if a9 then
										_tin(aU.GoalsCache, { Instance = a8, Part = a_, Position = a9 })
									end
								end
							end
							if #aU.GoalsCache == 0 then
								for _, a8 in _ip(aT.safeGetDescendants(workspace)) do
									if aT.safeIsA(a8, "BasePart") then
										local a9 = a8.Name:lower()
										if a9 == "rim" or a9 == "hoop" or a9 == "goalrim" then
											_tin(
												aU.GoalsCache,
												{ Instance = a8.Parent or a8, Part = a8, Position = a8.Position }
											)
										end
									end
								end
							end
							return aU.GoalsCache
						end
						function aU.getNearestGoal(a5)
							local a6 = a5
							if not a6 then
								local a7 = aT.getRoot()
								if not a7 then
									return nil, math.huge
								end
								a6 = a7.Position
							end
							local a7 = aU.scanGoals(_F)
							local a8 = nil
							local a9 = math.huge
							for _, g in _ip(a7) do
								if g.Position then
									local d = (g.Position - a6).Magnitude
									if d < a9 then
										a9 = d
										a8 = g
									end
								end
							end
							return a8, a9
						end
						local function a5(a6)
							if not aT.safeIsA(a6, "BasePart") then
								return _F
							end
							local a7 = _ts(a6.Name or ""):lower()
							if a7:find("basketball", 1, _T) or a7 == "ball" or a7 == "gameball" then
								return _T
							end
							if a6.Parent and aT.safeIsA(a6.Parent, "Tool") then
								local a8 = _ts(a6.Parent.Name or ""):lower()
								if a8:find("ball", 1, _T) or a8:find("basket", 1, _T) then
									return _T
								end
							end
							return _F
						end
						function aU.scanBalls(a6)
							local a7 = os.clock()
							if not a6 and (a7 - aU.LastBallScanAt) < 0.35 and #aU.BallsCache > 0 then
								return aU.BallsCache
							end
							aU.LastBallScanAt = a7
							table.clear(aU.BallsCache)
							if not workspace then
								return aU.BallsCache
							end
							local a8 = aT.safeFindFirstChild(workspace, "Balls", _F)
							if a8 then
								for _, a9 in _ip(aT.safeGetChildren(a8)) do
									if aT.safeIsA(a9, "BasePart") then
										_tin(aU.BallsCache, a9)
									elseif aT.safeIsA(a9, "Model") then
										local bp = a9.PrimaryPart or aT.safeFindFirstChildOfClass(a9, "BasePart")
										if bp then
											_tin(aU.BallsCache, bp)
										end
									end
								end
							end
							if #aU.BallsCache == 0 then
								for _, a9 in _ip(aT.safeGetChildren(workspace)) do
									if a5(a9) then
										_tin(aU.BallsCache, a9)
									elseif aT.safeIsA(a9, "Model") and not a3(a9) then
										local a_ = _ts(a9.Name or ""):lower()
										if a_:find("ball", 1, _T) then
											local bp = a9.PrimaryPart or aT.safeFindFirstChildOfClass(a9, "BasePart")
											if bp then
												_tin(aU.BallsCache, bp)
											end
										end
									end
								end
							end
							return aU.BallsCache
						end
						function aU.findNearestBall(a6)
							local a7 = aT.getRoot()
							if not a7 then
								return nil, math.huge, nil
							end
							local a8 = _tn(a6) or math.huge
							local a9, a_, ba = nil, a8, nil
							for _, bc in _ip(aU.scanBalls(_F)) do
								if bc and bc.Parent then
									local d = (bc.Position - a7.Position).Magnitude
									if d < a_ then
										a_ = d
										a9 = bc
										ba = a3(bc.Parent)
									end
								end
							end
							if aE then
								for _, bc in _ip(aE:GetPlayers()) do
									if bc.Character then
										local bd = aT.safeFindFirstChildOfClass(bc.Character, "Tool")
										local be = aT.safeFindFirstChild(bc.Character, "Ball", _T)
											or aT.safeFindFirstChild(bc.Character, "Basketball", _T)
										local bf = nil
										if be and aT.safeIsA(be, "BasePart") then
											bf = be
										elseif bd then
											local bh = aT.safeFindFirstChild(bd, "Handle", _F)
											if
												bh
												and aT.safeIsA(bh, "BasePart")
												and _ts(bd.Name or ""):lower():find("ball", 1, _T)
											then
												bf = bh
											end
										end
										if bf then
											local d = (bf.Position - a7.Position).Magnitude
											if d < a_ then
												a_ = d
												a9 = bf
												ba = bc
											end
										end
									end
								end
							end
							return a9, a_, ba
						end
						function aU.hasBall(a6)
							local a7 = a6 or aK
							if not a7 then
								return _F
							end
							local a8 = nil
							local a9, c = _pc(function()
								return a7.Character
							end)
							if a9 then
								a8 = c
							end
							if not a8 then
								return _F
							end
							local a_, ba = _pc(function()
								return a8:GetAttribute("HasBall") == _T
									or a8:GetAttribute("HoldingBall") == _T
									or a8:GetAttribute("Possession") == _T
							end)
							if a_ and ba then
								return _T
							end
							local bc = aT.safeFindFirstChild(a8, "HasBall", _F) or aT.safeFindFirstChild(a8, "Ball", _F)
							if bc then
								if aT.safeIsA(bc, "BoolValue") and bc.Value == _T then
									return _T
								elseif aT.safeIsA(bc, "ObjectValue") and bc.Value ~= nil then
									return _T
								elseif aT.safeIsA(bc, "BasePart") then
									return _T
								end
							end
							local bd = aT.safeFindFirstChildOfClass(a8, "Tool")
							if bd then
								local be = _ts(bd.Name or ""):lower()
								if
									be:find("ball", 1, _T)
									or be:find("basket", 1, _T)
									or aT.safeFindFirstChild(bd, "Ball", _T) ~= nil
								then
									return _T
								end
							end
							return _F
						end
						function aU.findOpponent(a6, a7, a8)
							local a9 = aT.getRoot()
							if not a9 or not aE then
								return nil, math.huge, nil
							end
							local a_ = _tn(a7) or 65
							local ba = a6 or "Nearest"
							local bc, bd, be = nil, a_, nil
							local bf = _sl(1, aU.getNearestGoal(a9.Position))
							if ba == "Locked Player" and type(a8) == "string" and a8 ~= "" and a8 ~= "-- None --" then
								local bh = aT.safeFindFirstChild(aE, a8, _F)
								if bh and bh ~= aK then
									local bi = nil
									local bj, lc = _pc(function()
										return bh.Character
									end)
									if bj then
										bi = lc
									end
									if bi then
										local bk = aT.safeFindFirstChild(bi, "HumanoidRootPart", _F) or bi.PrimaryPart
										local bl = aT.safeFindFirstChildOfClass(bi, "Humanoid")
										if bk and (not bl or bl.Health > 0) then
											local d = (bk.Position - a9.Position).Magnitude
											if d <= a_ then
												return bh, d, bk
											end
										end
									end
								end
							end
							local bh = math.huge
							for _, bi in _ip(aE:GetPlayers()) do
								if bi ~= aK then
									local bj = nil
									local bk, pc = _pc(function()
										return bi.Character
									end)
									if bk then
										bj = pc
									end
									if bj then
										local bl = aK and aK.Team ~= nil and bi.Team ~= nil and bi.Team == aK.Team
										if not bl then
											local bm = aT.safeFindFirstChild(bj, "HumanoidRootPart", _F)
												or bj.PrimaryPart
											local bn = aT.safeFindFirstChildOfClass(bj, "Humanoid")
											if bm and (not bn or bn.Health > 0) then
												local d = (bm.Position - a9.Position).Magnitude
												if d <= a_ then
													local bo = d
													if ba == "Ball Handler First" then
														if aU.hasBall(bi) then
															bo = d * 0.15
														else
															bo = d + 1000
														end
													elseif ba == "Closest to Hoop" and bf and bf.Position then
														bo = (bm.Position - bf.Position).Magnitude
														if aU.hasBall(bi) then
															bo = bo * 0.5
														end
													end
													if bo < bh then
														bh = bo
														bd = d
														bc = bi
														be = bm
													end
												end
											end
										end
									end
								end
							end
							return bc, bd, be
						end
						function aU.attachCharacterWatchers()
							local a6 = aT.getCharacter()
							local a7 = aT.getHumanoid()
							if a7 and aU.LastHumStateChar ~= a6 then
								aU.LastHumStateChar = a6
								if aU.HumStateConn then
									_pc(function()
										aU.HumStateConn:Disconnect()
									end)
									aU.HumStateConn = nil
								end
								aU.HumStateConn = aT.safeConnectSignal(a7.StateChanged, function(a8, a9)
									aU.CurrentHumState = a9
									if a9 == Enum.HumanoidStateType.Jumping then
										aU.LastJumpedAt = os.clock()
									elseif a9 == Enum.HumanoidStateType.Landed then
										aU.LastLandedAt = os.clock()
									end
								end)
							end
							if a6 then
								local a8 = aT.safeFindFirstChildOfClass(a6, "Tool")
								if a8 and a8 ~= aU.LastActivatedTool then
									aU.LastActivatedTool = a8
									if aU.ActivatedToolConn then
										_pc(function()
											aU.ActivatedToolConn:Disconnect()
										end)
										aU.ActivatedToolConn = nil
									end
									aU.ActivatedToolConn = aT.safeConnectSignal(a8.Activated, function()
										aU.LastToolActivatedAt = os.clock()
									end)
								end
							end
						end
						function aU.getPlayerDropdownValues()
							local a6 = { "-- None --" }
							if aE then
								for _, a7 in _ip(aE:GetPlayers()) do
									if a7 ~= aK then
										_tin(a6, a7.Name)
									end
								end
							end
							return a6
						end
						function aU.cleanup()
							aU.hookStaminaHandler(_F)
							if aU.HumStateConn then
								_pc(function()
									aU.HumStateConn:Disconnect()
								end)
								aU.HumStateConn = nil
							end
							if aU.ActivatedToolConn then
								_pc(function()
									aU.ActivatedToolConn:Disconnect()
								end)
								aU.ActivatedToolConn = nil
							end
							aU.LastHumStateChar = nil
							aU.LastActivatedTool = nil
						end
					end
					do
						local aT = aP.Helpers
						local aU = aP.Runtime
						local aV = aP.Dribble
						local aW = aP.State
						aW.DribGlideMode = aW.DribGlideMode or "MoveDirection"
						aW.DribGlideBoostMul = aW.DribGlideBoostMul or 1.0
						aW.DribGlideGroundOnly = (aW.DribGlideGroundOnly == _T)
						aW.StaminaLockFull = (aW.StaminaLockFull == _T)
						aW.InfStaminaValue = aW.InfStaminaValue or 100
						aW.HookStaminaMeter = (aW.HookStaminaMeter ~= _F)
						aW.AntiStealMode = aW.AntiStealMode or "Pivot & Protect"
						aW.AntiStealRange = aW.AntiStealRange or 8.5
						aW.AntiStealCooldown = aW.AntiStealCooldown or 0.45
						aW.AntiStealKey = aW.AntiStealKey or "C"
						aW.AntiStealOnlyWithBall = (aW.AntiStealOnlyWithBall == _T)
						aW.AutoDribbleCombo = (aW.AutoDribbleCombo == _T)
						aW.DribbleComboPreset = aW.DribbleComboPreset or "Crossover Loop"
						aW.DribbleComboDelayMs = aW.DribbleComboDelayMs or 260
						aW.DribbleCustomKeys = aW.DribbleCustomKeys or "Z, X, C"
						aW.DribbleRequireBall = (aW.DribbleRequireBall ~= _F)
						aW.DribbleAnkleBreakDash = (aW.DribbleAnkleBreakDash == _T)
						aW.DribbleDashSpeed = aW.DribbleDashSpeed or 22
						aV.LastComboAt = 0
						aV.ComboStep = 1
						aV.LastAntiStealAt = 0
						aV.LastStaminaGuiScanAt = 0
						aV.CachedStaminaObjects = {}
						local aX = {
							["Crossover Loop"] = { "Z", "X" },
							["Behind-the-Back"] = { "Z", "C", "Z" },
							["Spin Cycle"] = { "X", "V", "Z" },
							["Hesi -> Stepback"] = { "Z", "Space", "X" },
							["Snatchback"] = { "C", "X", "C" },
						}
						local function aY()
							local aZ = aS("DribbleComboPreset", aW.DribbleComboPreset)
							if aZ ~= "Custom Sequence" and aX[aZ] then
								return aX[aZ]
							end
							local a0 = _ts(aS("DribbleCustomKeys", aW.DribbleCustomKeys) or "Z, X, C")
							local a3 = {}
							for a4 in string.gmatch(a0, "[^,]+") do
								local a5 = a4:match("^%s*(.-)%s*$")
								if a5 and a5 ~= "" then
									_tin(a3, a5)
								end
							end
							if #a3 == 0 then
								return { "Z", "X", "C" }
							end
							return a3
						end
						local function aZ(a0, a3, a4)
							local a5 = aT.getCharacter()
							local a6 = aT.getRoot()
							local a7 = aT.getHumanoid()
							if not a5 or not a6 or not a7 then
								return
							end
							if a4 and a7.FloorMaterial == Enum.Material.Air then
								return
							end
							local a8 = _V3.zero
							if a3 == "Camera Look" then
								local a9 = aT.getCamera()
								if a9 then
									a8 = a9.CFrame.LookVector
								end
							elseif a3 == "Root Look" then
								a8 = a6.CFrame.LookVector
							elseif a3 == "Lateral Strafe" then
								local a9 = a7.MoveDirection
								if a9.Magnitude > 0.05 then
									a8 = a9
								else
									a8 = a6.CFrame.RightVector
								end
							else
								a8 = a7.MoveDirection
								if a8.Magnitude < 0.05 then
									a8 = a6.CFrame.LookVector
								end
							end
							local a9 = _vn(a8.X, 0, a8.Z)
							if a9.Magnitude > 0.01 then
								a9 = a9.Unit
								local a_ = aT.safeReadLinearVelocity(a6)
								aT.safeWriteLinearVelocity(a6, _vn(a9.X * a0, a_.Y, a9.Z * a0))
							end
						end
						function aV.stepGlide()
							if not aS("DribGlide", _F) then
								return
							end
							local a0 = aT.getHumanoid()
							if not a0 then
								return
							end
							local a3 = aU.isDribblingAnim(a0)
							if not a3 then
								return
							end
							local a4 = _tn(aS("DribGlideSpeed", 14)) or 14
							local a5 = _tn(aS("DribGlideBoostMul", 1.0)) or 1.0
							local a6 = _ts(aS("DribGlideMode", "MoveDirection"))
							local a7 = aS("DribGlideGroundOnly", _F)
							aZ(a4 * a5, a6, a7)
						end
						local function a0()
							local a3 = os.clock()
							if (a3 - aV.LastStaminaGuiScanAt) < 1.25 and #aV.CachedStaminaObjects > 0 then
								return aV.CachedStaminaObjects
							end
							aV.LastStaminaGuiScanAt = a3
							table.clear(aV.CachedStaminaObjects)
							local a4 = aT.getCharacter()
							if a4 then
								for _, a5 in _ip(aT.safeGetDescendants(a4)) do
									if
										(aT.safeIsA(a5, "NumberValue") or aT.safeIsA(a5, "IntValue"))
										and _ts(a5.Name or ""):lower():find("stamina", 1, _T)
									then
										_tin(aV.CachedStaminaObjects, a5)
									end
								end
							end
							if aK then
								for _, a5 in _ip(aT.safeGetDescendants(aK)) do
									if
										(aT.safeIsA(a5, "NumberValue") or aT.safeIsA(a5, "IntValue"))
										and _ts(a5.Name or ""):lower():find("stamina", 1, _T)
									then
										_tin(aV.CachedStaminaObjects, a5)
									end
								end
							end
							return aV.CachedStaminaObjects
						end
						function aV.stepStamina()
							local a3 = aS("InfStamina", _F) or aS("StaminaLockFull", _F)
							if not a3 then
								if aU.StaminaHooked then
									aU.hookStaminaHandler(_F)
								end
								return
							end
							local a4 = _tn(aS("InfStaminaValue", 100)) or 100
							local a5 = aT.getCharacter()
							if a5 then
								local a6, a7 = _pc(a5.GetAttribute, a5, "Stamina")
								if a6 and a7 ~= nil and a7 ~= a4 then
									_pc(a5.SetAttribute, a5, "Stamina", a4)
								end
								local a8, a9 = _pc(a5.GetAttribute, a5, "MaxStamina")
								if a8 and type(a9) == "number" and a9 > a4 then
									_pc(a5.SetAttribute, a5, "Stamina", a9)
								end
							end
							if aK then
								local a6, a7 = _pc(aK.GetAttribute, aK, "Stamina")
								if a6 and a7 ~= nil and a7 ~= a4 then
									_pc(aK.SetAttribute, aK, "Stamina", a4)
								end
							end
							for _, a6 in _ip(a0()) do
								if _tf(a6) == "Instance" and a6.Parent then
									_pc(function()
										if a6.Value < a4 then
											a6.Value = a4
										end
									end)
								end
							end
							if aS("HookStaminaMeter", _T) and not aU.StaminaHooked then
								aU.hookStaminaHandler(_T)
							end
						end
						function aV.stepAntiSteal()
							if not aS("AntiSteal", _F) then
								return
							end
							if aS("AntiStealOnlyWithBall", _F) and not aU.hasBall(aK) then
								return
							end
							local a3 = aT.getRoot()
							if not a3 then
								return
							end
							local a4 = _tn(aS("AntiStealRange", 8.5)) or 8.5
							local a5 = _tn(aS("AntiStealCooldown", 0.45)) or 0.45
							local a6 = os.clock()
							if (a6 - aV.LastAntiStealAt) < a5 then
								return
							end
							local a7, a8, a9 = aU.findOpponent("Nearest", a4 + 2)
							if not a7 or not a9 or a8 > a4 then
								return
							end
							local a_ = a9.Parent
							local ba = a_ and aT.safeFindFirstChildOfClass(a_, "Humanoid")
							if not ba or not aU.isStealingAnim(ba) then
								return
							end
							aV.LastAntiStealAt = a6
							aD.LastStealCounterAt = a6
							local bc = _ts(aS("AntiStealMode", "Pivot & Protect"))
							local bd = _vn(a3.Position.X - a9.Position.X, 0, a3.Position.Z - a9.Position.Z)
							if bd.Magnitude > 0.05 then
								local be = bd.Unit
								_pc(function()
									a3.CFrame = _CF.lookAt(a3.Position, a3.Position + be)
								end)
								if bc == "Auto Stepback" then
									local bf = aT.safeReadLinearVelocity(a3)
									aT.safeWriteLinearVelocity(a3, _vn(be.X * 18, bf.Y, be.Z * 18))
								end
							end
							if bc == "Auto Crossover" then
								aT.tapKey(Enum.KeyCode.Z, 0.03)
							else
								local be = _ts(aS("AntiStealKey", "C") or "C")
								local kc = aU.parseKeyCode(be) or Enum.KeyCode.C
								aT.tapKey(kc, 0.03)
							end
						end
						function aV.triggerComboStep()
							local a3 = aY()
							if #a3 == 0 then
								return _F
							end
							if aV.ComboStep > #a3 then
								aV.ComboStep = 1
							end
							local a4 = a3[aV.ComboStep]
							aV.ComboStep = (aV.ComboStep % #a3) + 1
							local kc = aU.parseKeyCode(a4)
							if not kc then
								return _F
							end
							_tks(function()
								aT.tapKey(kc, 0.04)
							end)
							if aS("DribbleAnkleBreakDash", _F) then
								local a5 = _tn(aS("DribbleDashSpeed", 22)) or 22
								aZ(a5, aS("DribGlideMode", "MoveDirection"), _F)
							end
							return _T
						end
						function aV.stepAutoCombo()
							if not aS("AutoDribbleCombo", _F) then
								return
							end
							if aS("DribbleRequireBall", _T) and not aU.hasBall(aK) then
								return
							end
							local a3 = (_tn(aS("DribbleComboDelayMs", 260)) or 260) / 1000
							local a4 = os.clock()
							if (a4 - aV.LastComboAt) < a3 then
								return
							end
							aV.LastComboAt = a4
							aV.triggerComboStep()
						end
						function aV.stepHeartbeat()
							aV.stepGlide()
							aV.stepStamina()
							aV.stepAntiSteal()
							aV.stepAutoCombo()
						end
						for _, a3 in _ip({ "DribGlide", "InfStamina", "AntiSteal" }) do
							aT.dropConn(a3)
							aT.hookOptionChanged(a3, function(a4)
								aT.dropConn(a3)
								aB[a3] = a4
								aW[a3] = a4
								if a3 == "InfStamina" then
									if a4 then
										aU.hookStaminaHandler(aS("HookStaminaMeter", _T))
									else
										aU.hookStaminaHandler(_F)
									end
								end
							end)
						end
						if aM then
							local a3 = aM:AddGroupbox("Dribble Glide Extensions", "wind")
							aT.safeAddDropdown(a3, "DribGlideMode", {
								Text = "Glide Direction",
								Description = "Which vector drives dribble glide velocity",
								Values = { "MoveDirection", "Camera Look", "Root Look", "Lateral Strafe" },
								Default = "MoveDirection",
								Callback = function(a4)
									aW.DribGlideMode = a4 or "MoveDirection"
								end,
							})
							aT.safeAddSlider(a3, "DribGlideBoostMul", {
								Text = "Glide Multiplier",
								Description = "Scales dribble glide velocity",
								Default = 1.0,
								Min = 0.5,
								Max = 2.0,
								Decimals = 2,
								Suffix = "x",
								Callback = function(a4)
									aW.DribGlideBoostMul = _tn(a4) or 1.0
								end,
							})
							aT.safeAddToggle(a3, "DribGlideGroundOnly", {
								Text = "Ground Only Glide",
								Description = "Only apply dribble glide while grounded",
								Default = _F,
								Callback = function(a4)
									aW.DribGlideGroundOnly = (a4 == _T)
								end,
							})
							local a4 = aM:AddGroupbox("Dribble Combos & Protection", "zap")
							local a5 = aT.safeAddToggle(a4, "AutoDribbleCombo", {
								Text = "Auto Dribble Combo",
								Description = "Cycles dribble combo keys automatically",
								Default = _F,
								Callback = function(a6)
									aW.AutoDribbleCombo = (a6 == _T)
									aV.ComboStep = 1
								end,
							})
							aT.safeBindKeybind(a5, { Mode = "Toggle" })
							aT.safeAddDropdown(a4, "DribbleComboPreset", {
								Text = "Combo Preset",
								Values = {
									"Crossover Loop",
									"Behind-the-Back",
									"Spin Cycle",
									"Hesi -> Stepback",
									"Snatchback",
									"Custom Sequence",
								},
								Default = "Crossover Loop",
								Callback = function(a6)
									aW.DribbleComboPreset = a6 or "Crossover Loop"
									aV.ComboStep = 1
								end,
							})
							aT.safeAddSlider(a4, "DribbleComboDelayMs", {
								Text = "Combo Interval",
								Default = 260,
								Min = 80,
								Max = 900,
								Decimals = 0,
								Suffix = " ms",
								Callback = function(a6)
									aW.DribbleComboDelayMs = _tn(a6) or 260
								end,
							})
							aT.safeAddInput(a4, "DribbleCustomKeys", {
								Text = "Custom Combo Keys",
								Placeholder = "Z, X, C",
								Default = "Z, X, C",
								Callback = function(a6)
									aW.DribbleCustomKeys = _ts(a6 or "Z, X, C")
								end,
							})
							aT.safeAddToggle(a4, "DribbleRequireBall", {
								Text = "Require Ball Possession",
								Default = _T,
								Callback = function(a6)
									aW.DribbleRequireBall = (a6 == _T)
								end,
							})
							aT.safeAddToggle(a4, "DribbleAnkleBreakDash", {
								Text = "Combo Burst Dash",
								Description = "Adds lateral burst velocity on each combo step",
								Default = _F,
								Callback = function(a6)
									aW.DribbleAnkleBreakDash = (a6 == _T)
								end,
							})
							aT.safeAddSlider(a4, "DribbleDashSpeed", {
								Text = "Burst Dash Speed",
								Default = 22,
								Min = 12,
								Max = 40,
								Decimals = 0,
								Callback = function(a6)
									aW.DribbleDashSpeed = _tn(a6) or 22
								end,
							})
							aT.safeAddButton(a4, {
								Text = "Trigger Combo Step",
								Description = "Fires the next move in your selected dribble preset",
								Callback = function()
									local ok = aV.triggerComboStep()
									if not ok then
										aQ("Dribble Combo", "No valid KeyCode found in sequence", 2, "Error")
									end
								end,
							})
							local a6 = aM:AddGroupbox("Stamina & Anti-Steal Tuning", "shield")
							aT.safeAddToggle(a6, "HookStaminaMeter", {
								Text = "Hook RH2 Stamina Meter",
								Description = "Intercepts Gameplay.Handler smoothStaminaMeterTo when Infinite Stamina is active",
								Default = _T,
								Callback = function(a7)
									aW.HookStaminaMeter = (a7 == _T)
									if a7 and (aS("InfStamina", _F) or aS("StaminaLockFull", _F)) then
										aU.hookStaminaHandler(_T)
									elseif not a7 then
										aU.hookStaminaHandler(_F)
									end
								end,
							})
							aT.safeAddSlider(a6, "InfStaminaValue", {
								Text = "Stamina Lock Target",
								Default = 100,
								Min = 50,
								Max = 150,
								Decimals = 0,
								Callback = function(a7)
									aW.InfStaminaValue = _tn(a7) or 100
								end,
							})
							aT.safeAddDropdown(a6, "AntiStealMode", {
								Text = "Anti-Steal Response",
								Values = { "Pivot & Protect", "Auto Stepback", "Auto Crossover" },
								Default = "Pivot & Protect",
								Callback = function(a7)
									aW.AntiStealMode = a7 or "Pivot & Protect"
								end,
							})
							aT.safeAddSlider(a6, "AntiStealRange", {
								Text = "Anti-Steal Range",
								Default = 8.5,
								Min = 4.0,
								Max = 16.0,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(a7)
									aW.AntiStealRange = _tn(a7) or 8.5
								end,
							})
							aT.safeAddSlider(a6, "AntiStealCooldown", {
								Text = "Anti-Steal Cooldown",
								Default = 0.45,
								Min = 0.15,
								Max = 1.5,
								Decimals = 2,
								Suffix = "s",
								Callback = function(a7)
									aW.AntiStealCooldown = _tn(a7) or 0.45
								end,
							})
							aT.safeAddInput(a6, "AntiStealKey", {
								Text = "Protect Key",
								Default = "C",
								Placeholder = "C",
								Callback = function(a7)
									aW.AntiStealKey = _ts(a7 or "C")
								end,
							})
							aT.safeAddToggle(a6, "AntiStealOnlyWithBall", {
								Text = "Counter Only With Ball",
								Default = _F,
								Callback = function(a7)
									aW.AntiStealOnlyWithBall = (a7 == _T)
								end,
							})
						end
					end
					do
						local aT = aP.Helpers
						local aU = aP.Runtime
						local aV = aP.Guard
						local aW = aP.State
						aW.GuardTargetMode = aW.GuardTargetMode or "Ball Handler First"
						aW.GuardLockedTarget = aW.GuardLockedTarget or "-- None --"
						aW.GuardMaxRange = aW.GuardMaxRange or 55
						aW.GuardAnchorMode = aW.GuardAnchorMode or "Hoop Line"
						aW.GuardLeadTime = aW.GuardLeadTime or 0.14
						aW.GuardDeadzone = aW.GuardDeadzone or 1.1
						aW.GuardFaceTarget = (aW.GuardFaceTarget ~= _F)
						aW.GuardSprintSpeed = aW.GuardSprintSpeed or 22
						aW.GuardMicroCFrame = (aW.GuardMicroCFrame == _T)
						aW.AutoContestJump = (aW.AutoContestJump == _T)
						aW.ContestRange = aW.ContestRange or 16
						aW.ContestCooldown = aW.ContestCooldown or 0.65
						aW.ContestKey = aW.ContestKey or "Space"
						aW.AutoStealReach = (aW.AutoStealReach == _T)
						aW.StealReachRange = aW.StealReachRange or 10
						aW.StealReachCooldown = aW.StealReachCooldown or 0.7
						aW.StealReachKey = aW.StealReachKey or "E"
						aW.AutoReboundAssist = (aW.AutoReboundAssist == _T)
						aW.ReboundRange = aW.ReboundRange or 30
						aW.ReboundMinHeight = aW.ReboundMinHeight or 6.0
						aW.ReboundJumpCooldown = aW.ReboundJumpCooldown or 0.65
						aW.ShowGuardRing = (aW.ShowGuardRing == _T)
						aW.GuardRingColor = aW.GuardRingColor or _cr(0, 210, 255)
						aV.LastContestAt = 0
						aV.LastStealAt = 0
						aV.LastReboundAt = 0
						aV.LastRingUpdateAt = 0
						aV.CoveragePart = nil
						aV.CoverageAdorn = nil
						aV.ActiveMatchup = nil
						aV.DropdownCtrl = nil
						local function aX()
							if aV.CoverageAdorn then
								_pc(function()
									aV.CoverageAdorn:Destroy()
								end)
								aV.CoverageAdorn = nil
							end
							if aV.CoveragePart then
								_pc(function()
									aV.CoveragePart:Destroy()
								end)
								aV.CoveragePart = nil
							end
						end
						aV.destroyCoverageVisual = aX
						local function aY()
							if
								aV.CoveragePart
								and aV.CoveragePart.Parent
								and aV.CoverageAdorn
								and aV.CoverageAdorn.Parent
							then
								return aV.CoveragePart, aV.CoverageAdorn
							end
							aX()
							if not workspace then
								return nil, nil
							end
							local aZ, a0 = _pc(function()
								local p = _iw("Part")
								p.Name = "_ZHRH2GuardRing"
								p.Anchored = _T
								p.CanCollide = _F
								p.CanTouch = _F
								p.CanQuery = _F
								p.Transparency = 1
								p.Size = _vn(1, 0.2, 1)
								p.Parent = workspace
								return p
							end)
							if not aZ or not a0 then
								return nil, nil
							end
							local a3, a4 = _pc(function()
								local a5 = _iw("CylinderHandleAdornment")
								a5.Name = "_ZHRH2GuardCyl"
								a5.AlwaysOnTop = _F
								a5.ZIndex = 2
								a5.Transparency = 0.72
								a5.Height = 0.08
								a5.Radius = _tn(aS("GuardDist", 5)) or 5
								a5.Color3 = aW.GuardRingColor
								a5.CFrame = _ca(_mr(90), 0, 0)
								a5.Adornee = a0
								a5.Parent = a0
								return a5
							end)
							if not a3 or not a4 then
								_pc(function()
									a0:Destroy()
								end)
								return nil, nil
							end
							aV.CoveragePart = a0
							aV.CoverageAdorn = a4
							return a0, a4
						end
						function aV.refreshMatchupDropdown()
							if not aV.DropdownCtrl then
								return
							end
							local aZ = aU.getPlayerDropdownValues()
							if type(aV.DropdownCtrl.SetValues) == "function" then
								_pc(aV.DropdownCtrl.SetValues, aV.DropdownCtrl, aZ)
							end
						end
						function aV.computeGuardTargetPos(aZ, a0)
							local a3 = _tn(aS("GuardDist", 5)) or 5
							local a4 = _ts(aS("GuardAnchorMode", "Hoop Line"))
							local a5 = _tn(aS("GuardLeadTime", 0.14)) or 0.14
							local a6 = aT.safeReadLinearVelocity(aZ)
							local a7 = _vn(a6.X, 0, a6.Z)
							local a8 = aZ.Position + a7 * a5
							if a4 == "Hoop Line" then
								local a9 = _sl(1, aU.getNearestGoal(a8))
								if a9 and a9.Position then
									local a_ = _vn(a9.Position.X - a8.X, 0, a9.Position.Z - a8.Z)
									if a_.Magnitude > 0.2 then
										return a8 + a_.Unit * a3
									end
								end
							elseif a4 == "Shadow Velocity" then
								if a7.Magnitude > 1.0 then
									return a8 + a7.Unit * a3
								end
							elseif a4 == "Mirror Between" and a0 then
								local a9 = _vn(a0.Position.X - a8.X, 0, a0.Position.Z - a8.Z)
								if a9.Magnitude > 0.2 then
									return a8 + a9.Unit * a3
								end
							end
							return a8 + aZ.CFrame.LookVector * a3
						end
						function aV.stepAutoGuard(dt)
							if not aS("AutoGuard", _F) then
								aV.ActiveMatchup = nil
								return
							end
							local aZ = aT.getRoot()
							local a0 = aT.getHumanoid()
							if not aZ or not a0 or a0.Health <= 0 then
								aV.ActiveMatchup = nil
								return
							end
							local a3 = _ts(aS("GuardTargetMode", "Ball Handler First"))
							local a4 = _tn(aS("GuardMaxRange", 55)) or 55
							local a5 = _ts(aS("GuardLockedTarget", "-- None --"))
							local a6, a7, a8 = aU.findOpponent(a3, a4, a5)
							if not a6 or not a8 then
								aV.ActiveMatchup = nil
								_pc(a0.Move, a0, _V3.zero, _F)
								return
							end
							aV.ActiveMatchup = a6
							local a9 = aV.computeGuardTargetPos(a8, aZ)
							local a_ = _vn(a9.X - aZ.Position.X, 0, a9.Z - aZ.Position.Z)
							local ba = _tn(aS("GuardDeadzone", 1.1)) or 1.1
							local bc = _tn(aS("GuardDist", 5)) or 5
							if a_.Magnitude > ba then
								local bd = a_.Unit
								_pc(a0.Move, a0, bd, _F)
								if aS("GuardSprint", _T) and a7 > (bc + 2.5) then
									local be = _tn(aS("GuardSprintSpeed", 22)) or 22
									if a0.WalkSpeed < be then
										a0.WalkSpeed = be
									end
								end
								if aS("GuardMicroCFrame", _F) then
									local be = _mn(a_.Magnitude, (_tn(dt) or 0.016) * 8)
									_pc(function()
										aZ.CFrame = aZ.CFrame + bd * be
									end)
								end
							else
								_pc(a0.Move, a0, _V3.zero, _F)
							end
							if aS("GuardFaceTarget", _T) then
								local bd = _vn(a8.Position.X - aZ.Position.X, 0, a8.Position.Z - aZ.Position.Z)
								if bd.Magnitude > 0.25 then
									_pc(function()
										aZ.CFrame = _CF.lookAt(aZ.Position, aZ.Position + bd.Unit)
									end)
								end
							end
						end
						function aV.stepAutoContest()
							if not aS("AutoContestJump", _F) then
								return
							end
							local aZ = aT.getRoot()
							local a0 = aT.getHumanoid()
							if not aZ or not a0 or a0.Health <= 0 then
								return
							end
							local a3 = os.clock()
							local a4 = _tn(aS("ContestCooldown", 0.65)) or 0.65
							if (a3 - aV.LastContestAt) < a4 then
								return
							end
							local a5 = _tn(aS("ContestRange", 16)) or 16
							local a6, a7, a8 = aU.findOpponent("Ball Handler First", a5 + 4)
							if not a6 or not a8 or a7 > a5 then
								return
							end
							local a9 = a8.Parent
							local a_ = a9 and aT.safeFindFirstChildOfClass(a9, "Humanoid")
							if not a_ then
								return
							end
							local ba = aU.isShootingAnim(a_)
							local bc = aT.safeReadLinearVelocity(a8)
							local bd = (bc.Y > 8 and aU.hasBall(a6))
							if ba or bd then
								aV.LastContestAt = a3
								local be = _vn(a8.Position.X - aZ.Position.X, 0, a8.Position.Z - aZ.Position.Z)
								if be.Magnitude > 0.2 then
									_pc(function()
										aZ.CFrame = _CF.lookAt(aZ.Position, aZ.Position + be.Unit)
									end)
								end
								_pc(function()
									a0.Jump = _T
								end)
								local bf = _ts(aS("ContestKey", "Space") or "Space")
								local kc = aU.parseKeyCode(bf)
								if kc then
									_tks(function()
										aT.tapKey(kc, 0.04)
									end)
								end
							end
						end
						function aV.stepAutoSteal()
							if not aS("AutoStealReach", _F) then
								return
							end
							if aU.hasBall(aK) then
								return
							end
							local aZ = aT.getRoot()
							if not aZ then
								return
							end
							local a0 = os.clock()
							local a3 = _tn(aS("StealReachCooldown", 0.7)) or 0.7
							if (a0 - aV.LastStealAt) < a3 then
								return
							end
							local a4 = _tn(aS("StealReachRange", 10)) or 10
							local a5, a6, a7 = aU.findOpponent("Ball Handler First", a4 + 2)
							if not a5 or not a7 or a6 > a4 or not aU.hasBall(a5) then
								return
							end
							aV.LastStealAt = a0
							local a8 = _vn(a7.Position.X - aZ.Position.X, 0, a7.Position.Z - aZ.Position.Z)
							if a8.Magnitude > 0.2 then
								_pc(function()
									aZ.CFrame = _CF.lookAt(aZ.Position, aZ.Position + a8.Unit)
								end)
							end
							local a9 = _ts(aS("StealReachKey", "E") or "E")
							local kc = aU.parseKeyCode(a9) or Enum.KeyCode.E
							_tks(function()
								aT.tapKey(kc, 0.03)
							end)
						end
						function aV.stepAutoRebound()
							if not aS("AutoReboundAssist", _F) then
								return
							end
							if aU.hasBall(aK) then
								return
							end
							local aZ = aT.getRoot()
							local a0 = aT.getHumanoid()
							if not aZ or not a0 or a0.Health <= 0 then
								return
							end
							local a3 = _tn(aS("ReboundRange", 30)) or 30
							local a4, a5, a6 = aU.findNearestBall(a3)
							if not a4 or a6 ~= nil or a5 > a3 then
								return
							end
							local a7 = aT.safeReadLinearVelocity(a4)
							local a8 = a4.Position.Y - aZ.Position.Y
							local a9 = _tn(aS("ReboundMinHeight", 6.0)) or 6.0
							local a_ = _vn(a4.Position.X - aZ.Position.X, 0, a4.Position.Z - aZ.Position.Z)
							if a_.Magnitude > 1.5 then
								_pc(a0.Move, a0, a_.Unit, _F)
							end
							local ba = os.clock()
							local bc = _tn(aS("ReboundJumpCooldown", 0.65)) or 0.65
							if
								a_.Magnitude <= 9.5
								and a8 >= a9
								and a8 <= 14.5
								and a7.Y < 4
								and (ba - aV.LastReboundAt) >= bc
							then
								aV.LastReboundAt = ba
								_pc(function()
									a0.Jump = _T
								end)
							end
						end
						function aV.stepRender()
							if not aS("ShowGuardRing", _F) then
								if aV.CoveragePart then
									aX()
								end
								return
							end
							local aZ = aT.getRoot()
							if not aZ then
								if aV.CoveragePart then
									aX()
								end
								return
							end
							local a0, a3 = aY()
							if not a0 or not a3 then
								return
							end
							local a4 = _tn(aS("GuardDist", 5)) or 5
							_pc(function()
								a0.CFrame = _cf(aZ.Position.X, aZ.Position.Y - 2.6, aZ.Position.Z)
								a3.Radius = a4
								a3.Color3 = aW.GuardRingColor
							end)
						end
						function aV.stepHeartbeat(dt)
							aV.stepAutoGuard(dt)
							aV.stepAutoContest()
							aV.stepAutoSteal()
							aV.stepAutoRebound()
						end
						aT.dropConn("AutoGuard")
						aT.hookOptionChanged("AutoGuard", function(aZ)
							aT.dropConn("AutoGuard")
							aB.AutoGuard = aZ
							aW.AutoGuard = aZ
							if not aZ then
								local a0 = aT.getHumanoid()
								if a0 then
									_pc(a0.Move, a0, _V3.zero, _F)
								end
								if type(ax.restoreHumanoidState) == "function" then
									_pc(ax.restoreHumanoidState)
								end
							end
						end)
						if aN then
							local aZ = aN:AddGroupbox("Defensive Positioning & Matchup", "compass")
							aT.safeAddDropdown(aZ, "GuardTargetMode", {
								Text = "Matchup Priority",
								Description = "How Auto Guard picks who to defend",
								Values = { "Ball Handler First", "Nearest", "Closest to Hoop", "Locked Player" },
								Default = "Ball Handler First",
								Callback = function(a0)
									aW.GuardTargetMode = a0 or "Ball Handler First"
								end,
							})
							aV.DropdownCtrl = aT.safeAddDropdown(aZ, "GuardLockedTarget", {
								Text = "Locked Matchup",
								Description = "Used when Matchup Priority is Locked Player",
								Values = aU.getPlayerDropdownValues(),
								Default = "-- None --",
								Callback = function(a0)
									aW.GuardLockedTarget = a0 or "-- None --"
								end,
							})
							aT.safeAddButton(aZ, {
								Text = "Refresh Matchup List",
								Description = "Updates the player list for Locked Matchup",
								Callback = function()
									aV.refreshMatchupDropdown()
									aQ("Guard Matchups", "Player list updated", 2, "Info")
								end,
							})
							aT.safeAddDropdown(aZ, "GuardAnchorMode", {
								Text = "Positioning Line",
								Values = { "Hoop Line", "Shadow Velocity", "Mirror Between", "Look Vector" },
								Default = "Hoop Line",
								Callback = function(a0)
									aW.GuardAnchorMode = a0 or "Hoop Line"
								end,
							})
							aT.safeAddSlider(aZ, "GuardMaxRange", {
								Text = "Max Guard Range",
								Default = 55,
								Min = 15,
								Max = 120,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(a0)
									aW.GuardMaxRange = _tn(a0) or 55
								end,
							})
							aT.safeAddSlider(aZ, "GuardLeadTime", {
								Text = "Velocity Prediction",
								Default = 0.14,
								Min = 0,
								Max = 0.4,
								Decimals = 2,
								Suffix = "s",
								Callback = function(a0)
									aW.GuardLeadTime = _tn(a0) or 0.14
								end,
							})
							aT.safeAddSlider(aZ, "GuardDeadzone", {
								Text = "Stop Deadzone",
								Default = 1.1,
								Min = 0.3,
								Max = 3.0,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(a0)
									aW.GuardDeadzone = _tn(a0) or 1.1
								end,
							})
							aT.safeAddSlider(aZ, "GuardSprintSpeed", {
								Text = "Catch-Up Sprint Speed",
								Default = 22,
								Min = 16,
								Max = 36,
								Decimals = 0,
								Callback = function(a0)
									aW.GuardSprintSpeed = _tn(a0) or 22
								end,
							})
							aT.safeAddToggle(aZ, "GuardFaceTarget", {
								Text = "Face Matchup",
								Default = _T,
								Callback = function(a0)
									aW.GuardFaceTarget = (a0 == _T)
								end,
							})
							aT.safeAddToggle(aZ, "GuardMicroCFrame", {
								Text = "Tight Shadow Strafe",
								Description = "Adds gentle CFrame assistance when cutting off drives",
								Default = _F,
								Callback = function(a0)
									aW.GuardMicroCFrame = (a0 == _T)
								end,
							})
							local a0 = aN:AddGroupbox("Contest, Steal & Rebound", "shield-alert")
							local a3 = aT.safeAddToggle(a0, "AutoContestJump", {
								Text = "Auto Contest / Block",
								Description = "Jumps automatically when a nearby handler starts a shot",
								Default = _F,
								Callback = function(a4)
									aW.AutoContestJump = (a4 == _T)
								end,
							})
							aT.safeBindKeybind(a3, { Mode = "Toggle" })
							aT.safeAddSlider(a0, "ContestRange", {
								Text = "Contest Range",
								Default = 16,
								Min = 6,
								Max = 35,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(a4)
									aW.ContestRange = _tn(a4) or 16
								end,
							})
							aT.safeAddSlider(a0, "ContestCooldown", {
								Text = "Contest Cooldown",
								Default = 0.65,
								Min = 0.25,
								Max = 2.0,
								Decimals = 2,
								Suffix = "s",
								Callback = function(a4)
									aW.ContestCooldown = _tn(a4) or 0.65
								end,
							})
							aT.safeAddInput(a0, "ContestKey", {
								Text = "Contest Key",
								Default = "Space",
								Placeholder = "Space",
								Callback = function(a4)
									aW.ContestKey = _ts(a4 or "Space")
								end,
							})
							local a4 = aT.safeAddToggle(a0, "AutoStealReach", {
								Text = "Auto Steal",
								Description = "Attempts a steal when a ball handler enters reach range",
								Default = _F,
								Callback = function(a5)
									aW.AutoStealReach = (a5 == _T)
								end,
							})
							aT.safeBindKeybind(a4, { Mode = "Toggle" })
							aT.safeAddSlider(a0, "StealReachRange", {
								Text = "Steal Range",
								Default = 10,
								Min = 4,
								Max = 20,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(a5)
									aW.StealReachRange = _tn(a5) or 10
								end,
							})
							aT.safeAddSlider(a0, "StealReachCooldown", {
								Text = "Steal Cooldown",
								Default = 0.7,
								Min = 0.25,
								Max = 2.5,
								Decimals = 2,
								Suffix = "s",
								Callback = function(a5)
									aW.StealReachCooldown = _tn(a5) or 0.7
								end,
							})
							aT.safeAddInput(a0, "StealReachKey", {
								Text = "Steal Key",
								Default = "E",
								Placeholder = "E",
								Callback = function(a5)
									aW.StealReachKey = _ts(a5 or "E")
								end,
							})
							local a5 = aT.safeAddToggle(a0, "AutoReboundAssist", {
								Text = "Auto Rebound",
								Description = "Tracks loose airborne balls and jumps in the rebound window",
								Default = _F,
								Callback = function(a6)
									aW.AutoReboundAssist = (a6 == _T)
								end,
							})
							aT.safeBindKeybind(a5, { Mode = "Toggle" })
							aT.safeAddSlider(a0, "ReboundRange", {
								Text = "Rebound Range",
								Default = 30,
								Min = 10,
								Max = 65,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(a6)
									aW.ReboundRange = _tn(a6) or 30
								end,
							})
							aT.safeAddSlider(a0, "ReboundMinHeight", {
								Text = "Rebound Min Height",
								Default = 6.0,
								Min = 2.0,
								Max = 18.0,
								Decimals = 1,
								Callback = function(a6)
									aW.ReboundMinHeight = _tn(a6) or 6.0
								end,
							})
							local a6 = aN:AddGroupbox("Defensive Visuals & Telemetry", "eye")
							aT.safeAddToggle(a6, "ShowGuardRing", {
								Text = "Show Guard Distance Ring",
								Description = "Displays your current Guard Distance radius on the court",
								Default = _F,
								Callback = function(a7)
									aW.ShowGuardRing = (a7 == _T)
									if not a7 then
										aX()
									end
								end,
							})
							aT.safeAddButton(a6, {
								Text = "Scan Nearest Hoop & Ball",
								Callback = function()
									local a7, a8 = aU.getNearestGoal()
									local a9, a_, ba = aU.findNearestBall(300)
									local bc = a7 and _sf("%.1f st", a8) or "none"
									local bd = a9 and _sf("%.1f st (%s)", a_, ba and ba.Name or "Loose") or "none"
									aQ(
										"Court Defense Telemetry",
										"Nearest Hoop: " .. bc .. " | Ball: " .. bd,
										4,
										"Info"
									)
								end,
							})
						end
					end
					do
						local aT = aP.Helpers
						local aU = aP.Runtime
						local aV = aP.Movement
						local aW = aP.State
						aW.SpeedMode = aW.SpeedMode or "WalkSpeed"
						aW.NoSlowMode = aW.NoSlowMode or "WalkSpeed + CFrame"
						aW.NoSlowSpeed = aW.NoSlowSpeed or 16
						aW.BunnyHop = (aW.BunnyHop == _T)
						aW.AnimSpeedEnabled = (aW.AnimSpeedEnabled == _T)
						aW.ClickTPMode = aW.ClickTPMode or "Instant"
						aW.ClickTPGlideSpeed = aW.ClickTPGlideSpeed or 85
						aW.LockCurrentPosition = (aW.LockCurrentPosition == _T)
						aW.FreezeCharacter = (aW.FreezeCharacter == _T)
						aW.SitCharacter = (aW.SitCharacter == _T)
						aW.RagdollCharacter = (aW.RagdollCharacter == _T)
						aW.SpinCharacter = (aW.SpinCharacter == _T)
						aW.SpinSpeed = aW.SpinSpeed or 25
						aW.InvisibleCharacter = (aW.InvisibleCharacter == _T)
						aW.BigHeadEnabled = (aW.BigHeadEnabled == _T)
						aW.AvatarScale = aW.AvatarScale or 1.0
						aW.AutoRestoreSpot = (aW.AutoRestoreSpot == _T)
						aW.MovementHUD = (aW.MovementHUD == _T)
						aW.ChatCommands = (aW.ChatCommands == _T)
						aV.LockedCFrame = nil
						aV.ActiveGlideConn = nil
						aV.InvisDescConn = nil
						aV.HudGui = nil
						aV.HudLabel = nil
						aV.LastHudAt = 0
						aV.LastSpeedStepAt = 0
						aV.SpotInputName = ""
						aV.SavedSpots = {}
						aV.SpotDropdown = nil
						aV.ChattedConn = nil
						local aX = "KatalystHub/" .. aL
						local aY = aX .. "/rejoin_spot.json"
						local aZ = aX .. "/court_spots.json"
						local function a0(cf)
							if _tf(cf) ~= "CFrame" then
								return nil
							end
							local c = table.pack(cf:GetComponents())
							return { c[1], c[2], c[3], c[4], c[5], c[6], c[7], c[8], c[9], c[10], c[11], c[12] }
						end
						local function a3(a4)
							if type(a4) ~= "table" or #a4 < 3 then
								return nil
							end
							if #a4 >= 12 then
								return _cf(
									_tn(a4[1]) or 0,
									_tn(a4[2]) or 0,
									_tn(a4[3]) or 0,
									_tn(a4[4]) or 1,
									_tn(a4[5]) or 0,
									_tn(a4[6]) or 0,
									_tn(a4[7]) or 0,
									_tn(a4[8]) or 1,
									_tn(a4[9]) or 0,
									_tn(a4[10]) or 0,
									_tn(a4[11]) or 0,
									_tn(a4[12]) or 1
								)
							end
							return _cf(_tn(a4[1]) or 0, _tn(a4[2]) or 0, _tn(a4[3]) or 0)
						end
						local function a4()
							if not aT.safeIsFile(aZ) then
								return
							end
							local a5 = aT.safeReadFile(aZ)
							if not a5 or a5 == "" then
								return
							end
							local ok, a6 = _pc(aI.JSONDecode, aI, a5)
							if ok and type(a6) == "table" then
								aV.SavedSpots = a6
							end
						end
						local function a5()
							local ok, a6 = _pc(aI.JSONEncode, aI, aV.SavedSpots)
							if ok and type(a6) == "string" then
								aT.safeWriteFile(aZ, a6)
							end
						end
						local function a6()
							local a7 = { "-- None --" }
							for k in _pr(aV.SavedSpots) do
								_tin(a7, _ts(k))
							end
							table.sort(a7)
							return a7
						end
						function aV.refreshSpotDropdown()
							if aV.SpotDropdown and type(aV.SpotDropdown.SetValues) == "function" then
								_pc(aV.SpotDropdown.SetValues, aV.SpotDropdown, a6())
							end
						end
						function aV.cancelGlide()
							if aV.ActiveGlideConn then
								_pc(function()
									aV.ActiveGlideConn:Disconnect()
								end)
								aV.ActiveGlideConn = nil
							end
						end
						function aV.glideToCFrame(a7, a8)
							aV.cancelGlide()
							local a9 = aT.getRoot()
							if not a9 or _tf(a7) ~= "CFrame" then
								return _F
							end
							local a_ = _mx(_tn(a8) or 85, 10)
							if not aG or not aG.Heartbeat then
								_pc(function()
									a9.CFrame = a7
								end)
								return _T
							end
							local ba = os.clock()
							aV.ActiveGlideConn = aG.Heartbeat:Connect(function(dt)
								local bc = aT.getRoot()
								if not bc or S.Unloaded or (ay and ay.Unloaded) or (os.clock() - ba) > 12 then
									aV.cancelGlide()
									return
								end
								local bd = a7.Position - bc.Position
								local be = bd.Magnitude
								local bf = a_ * (_tn(dt) or 0.016)
								if be <= _mx(bf, 1.5) then
									_pc(function()
										bc.CFrame = a7
									end)
									aT.safeWriteLinearVelocity(bc, _V3.zero)
									aV.cancelGlide()
									return
								end
								_pc(function()
									bc.CFrame = bc.CFrame + bd.Unit * bf
								end)
								aT.safeWriteLinearVelocity(bc, _V3.zero)
							end)
							return _T
						end
						function aV.setInvisibility(a7)
							aW.InvisibleCharacter = (a7 == _T)
							if aV.InvisDescConn then
								_pc(function()
									aV.InvisDescConn:Disconnect()
								end)
								aV.InvisDescConn = nil
							end
							local a8 = aT.getCharacter()
							if not a8 then
								return
							end
							local function a9(a_, ba)
								if aT.safeIsA(a_, "BasePart") or aT.safeIsA(a_, "Decal") then
									if a_.Name == "HumanoidRootPart" then
										return
									end
									if ba then
										local bc, bd = _pc(a_.GetAttribute, a_, "_ztrans")
										if bc and bd == nil then
											_pc(a_.SetAttribute, a_, "_ztrans", a_.Transparency)
										end
										_pc(function()
											a_.Transparency = 1
										end)
									else
										local bc, bd = _pc(a_.GetAttribute, a_, "_ztrans")
										if bc and bd ~= nil then
											_pc(function()
												a_.Transparency = bd
											end)
											_pc(a_.SetAttribute, a_, "_ztrans", nil)
										end
									end
								end
							end
							for _, a_ in _ip(aT.safeGetDescendants(a8)) do
								a9(a_, aW.InvisibleCharacter)
							end
							if aW.InvisibleCharacter and _tf(a8) == "Instance" then
								aV.InvisDescConn = aT.safeConnectSignal(a8.DescendantAdded, function(a_)
									if aW.InvisibleCharacter then
										a9(a_, _T)
									end
								end)
							end
						end
						function aV.applyAvatarScale(a7)
							local a8 = _mc(_tn(a7) or 1.0, 0.3, 5.0)
							aW.AvatarScale = a8
							local a9 = aT.getCharacter()
							if not a9 then
								aQ("Avatar Scale", "Character unavailable", 2, "Error")
								return _F
							end
							local a_ = _F
							for _, ba in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = aT.safeFindFirstChild(a9, ba, _F)
								if nv and aT.safeIsA(nv, "NumberValue") then
									nv.Value = a8
									a_ = _T
								end
							end
							if not a_ then
								aQ("Avatar Scale", "R6 avatar detected (no scale NumberValues)", 3, "Info")
							end
							return a_
						end
						function aV.setBigHead(a7)
							aW.BigHeadEnabled = (a7 == _T)
							local a8 = aT.getCharacter()
							if not a8 then
								return _F
							end
							local hs = aT.safeFindFirstChild(a8, "HeadScale", _F)
							if hs and aT.safeIsA(hs, "NumberValue") then
								hs.Value = aW.BigHeadEnabled and 3 or (_tn(aW.AvatarScale) or 1)
								return _T
							end
							if aW.BigHeadEnabled then
								aQ("Big Head", "R6 avatar detected (no HeadScale NumberValue)", 3, "Info")
							end
							return _F
						end
						function aV.setFreeze(a7)
							aW.FreezeCharacter = (a7 == _T)
							local a8 = aT.getRoot()
							if a8 then
								_pc(function()
									a8.Anchored = aW.FreezeCharacter
								end)
							end
						end
						function aV.setSit(a7)
							aW.SitCharacter = (a7 == _T)
							local a8 = aT.getHumanoid()
							if a8 then
								_pc(function()
									a8.Sit = aW.SitCharacter
								end)
							end
						end
						function aV.setRagdoll(a7)
							aW.RagdollCharacter = (a7 == _T)
							local a8 = aT.getHumanoid()
							if a8 then
								_pc(function()
									a8.PlatformStand = aW.RagdollCharacter
								end)
							end
						end
						function aV.burstHop(a7, a8)
							local a9 = aT.getRoot()
							if not a9 then
								aQ("Physics Burst", "Character root unavailable", 2, "Error")
								return _F
							end
							local up = _tn(a7) or 320
							local sp = _tn(a8) or 80
							local vx = math.random(-sp, sp)
							local vz = math.random(-sp, sp)
							return aT.safeWriteLinearVelocity(a9, _vn(vx, up, vz))
						end
						function aV.destroyHUD()
							if aV.HudGui then
								_pc(function()
									aV.HudGui:Destroy()
								end)
								aV.HudGui = nil
								aV.HudLabel = nil
							end
						end
						function aV.ensureHUD()
							if aV.HudGui and aV.HudGui.Parent and aV.HudLabel then
								return aV.HudLabel
							end
							aV.destroyHUD()
							local a7 = aT.resolveGlobal("gethui")
							local a8 = nil
							if type(a7) == "function" then
								local ok, a9 = _pc(a7)
								if ok and _tf(a9) == "Instance" then
									a8 = a9
								end
							end
							if not a8 then
								local a9, cg = _pc(game.GetService, game, "CoreGui")
								if a9 then
									a8 = cg
								end
							end
							if not a8 then
								return nil
							end
							local a9, a_, ba = _pc(function()
								local sg = _iw("ScreenGui")
								sg.Name = "_ZHRH2MoveHUD"
								sg.ResetOnSpawn = _F
								sg.DisplayOrder = 50
								sg.Parent = a8
								local fr = _iw("Frame")
								fr.Size = _uo(310, 28)
								fr.Position = _un(0.5, -155, 0, 14)
								fr.BackgroundColor3 = _cr(16, 18, 24)
								fr.BackgroundTransparency = 0.2
								fr.BorderSizePixel = 0
								fr.Parent = sg
								local bc = _iw("UICorner")
								bc.CornerRadius = UDim.new(0, 6)
								bc.Parent = fr
								local bd = _iw("TextLabel")
								bd.Size = _us(1, 1)
								bd.BackgroundTransparency = 1
								bd.Font = Enum.Font.Code
								bd.TextSize = 13
								bd.TextColor3 = _cr(235, 240, 250)
								bd.Text = "SPD: 16 | VEL: 0.0"
								bd.Parent = fr
								return sg, bd
							end)
							if a9 and a_ and ba then
								aV.HudGui = a_
								aV.HudLabel = ba
								return ba
							end
							return nil
						end
						function aV.saveRejoinSpot()
							local a7 = aT.getRoot()
							if not a7 then
								aQ("Rejoin Spot", "Character unavailable", 2, "Error")
								return _F
							end
							local a8 = { placeId = game.PlaceId, savedAt = os.time(), cframe = a0(a7.CFrame) }
							local a9, a_ = _pc(aI.JSONEncode, aI, a8)
							if a9 and type(a_) == "string" and aT.safeWriteFile(aY, a_) then
								aB.SavedSpot = a7.CFrame
								aQ("Rejoin Spot", "Saved spot to disk for next session", 3, "Success")
								return _T
							end
							aQ("Rejoin Spot", "Could not write rejoin spot file", 3, "Error")
							return _F
						end
						function aV.restoreRejoinSpot()
							if not aT.safeIsFile(aY) then
								return _F
							end
							local a7 = aT.safeReadFile(aY)
							if not a7 or a7 == "" then
								return _F
							end
							local a8, a9 = _pc(aI.JSONDecode, aI, a7)
							if not a8 or type(a9) ~= "table" then
								return _F
							end
							local cf = a3(a9.cframe)
							local a_ = aT.getRoot()
							if cf and a_ then
								_pc(function()
									a_.CFrame = cf
								end)
								aB.SavedSpot = cf
								return _T
							end
							return _F
						end
						function aV.stepHeartbeat(dt)
							local a7 = _tn(dt) or 0.016
							local a8 = aT.getCharacter()
							local a9 = aT.getHumanoid()
							local a_ = aT.getRoot()
							if aS("Speedhack", _F) and a9 and a9.Health > 0 then
								if aD.WalkSpeed == nil then
									aD.WalkSpeed = a9.WalkSpeed
								end
								local ba = _tn(aS("SpeedhackSpeed", 32)) or 32
								local bc = _ts(aS("SpeedMode", "WalkSpeed"))
								if bc == "WalkSpeed" or bc == "Hybrid" then
									if a9.WalkSpeed ~= ba then
										a9.WalkSpeed = ba
									end
								end
								if (bc == "CFrame" or bc == "Hybrid") and a_ and a9.MoveDirection.Magnitude > 0.05 then
									local bd = (bc == "Hybrid") and _mx(ba - 16, 0) or ba
									_pc(function()
										a_.CFrame = a_.CFrame + a9.MoveDirection.Unit * bd * a7
									end)
								end
							end
							if aS("NoSlow", _F) and a9 and a9.Health > 0 then
								local ba = _tn(aS("NoSlowSpeed", 16)) or 16
								local bc = _ts(aS("NoSlowMode", "WalkSpeed + CFrame"))
								if a9.WalkSpeed < ba then
									if bc == "WalkSpeed" or bc == "WalkSpeed + CFrame" then
										a9.WalkSpeed = ba
									end
									if
										(bc == "CFrame" or bc == "WalkSpeed + CFrame")
										and a_
										and a9.MoveDirection.Magnitude > 0.05
									then
										_pc(function()
											a_.CFrame = a_.CFrame + a9.MoveDirection.Unit * ba * a7
										end)
									end
								end
							end
							if aS("JumpFix", _F) and a9 then
								if aD.UseJumpPower == nil then
									aD.UseJumpPower = a9.UseJumpPower
									aD.JumpPower = a9.JumpPower
								end
								_pc(a9.SetStateEnabled, a9, Enum.HumanoidStateType.Jumping, _T)
								_pc(a9.SetStateEnabled, a9, Enum.HumanoidStateType.Freefall, _T)
								if a9.JumpPower <= 0 then
									a9.JumpPower = 50
								end
								if a9.JumpHeight <= 0 then
									a9.JumpHeight = 7.2
								end
								a9.UseJumpPower = _T
							end
							if aS("BunnyHop", _F) and a9 and a9.Health > 0 then
								if a9.MoveDirection.Magnitude > 0.1 and a9.FloorMaterial ~= Enum.Material.Air then
									_pc(function()
										a9.Jump = _T
									end)
								end
							end
							if a9 then
								if aS("StopAnimations", _F) then
									for _, ba in _ip(aU.getPlayingAnimations(a9)) do
										_pc(ba.Stop, ba, 0)
									end
								elseif aS("AnimSpeedEnabled", _F) then
									local ba = _tn(aS("AnimSpeedSlider", 1)) or 1
									for _, bc in _ip(aU.getPlayingAnimations(a9)) do
										_pc(bc.AdjustSpeed, bc, ba)
									end
								end
							end
							if a_ then
								if aS("LockCurrentPosition", _F) and aV.LockedCFrame then
									_pc(function()
										a_.CFrame = aV.LockedCFrame
									end)
									aT.safeWriteLinearVelocity(a_, _V3.zero)
								elseif aS("FreezeCharacter", _F) then
									_pc(function()
										a_.Anchored = _T
									end)
								end
								if aS("SpinCharacter", _F) then
									local ba = _tn(aS("SpinSpeed", 25)) or 25
									local bc = aT.safeWriteAngularVelocity(a_, _vn(0, ba, 0))
									if not bc then
										_pc(function()
											a_.CFrame = a_.CFrame * _ca(0, ba * a7 * 0.25, 0)
										end)
									end
								end
							end
							if a9 then
								if aS("SitCharacter", _F) and not a9.Sit then
									_pc(function()
										a9.Sit = _T
									end)
								end
								if aS("RagdollCharacter", _F) and not a9.PlatformStand then
									_pc(function()
										a9.PlatformStand = _T
									end)
								end
							end
							if aS("Noclip", _F) and a8 then
								for _, ba in _ip(aT.safeGetDescendants(a8)) do
									if aT.safeIsA(ba, "BasePart") then
										if aD.CanCollideParts[ba] == nil then
											aD.CanCollideParts[ba] = ba.CanCollide
										end
										if ba.CanCollide then
											ba.CanCollide = _F
										end
									end
								end
							end
							if aS("MovementHUD", _F) then
								local ba = os.clock()
								if (ba - aV.LastHudAt) >= 0.1 then
									aV.LastHudAt = ba
									local bc = aV.ensureHUD()
									if bc then
										local ws = a9 and _mf(a9.WalkSpeed) or 0
										local bd = a_ and aT.safeReadLinearVelocity(a_).Magnitude or 0
										local be = a8 and _sl(2, _pc(a8.GetAttribute, a8, "Stamina")) or nil
										local bf = (type(be) == "number") and _sf(" | STAM: %d", _mf(be)) or ""
										bc.Text = _sf("SPD: %d | VEL: %.1f%s", ws, bd, bf)
									end
								end
							elseif aV.HudGui then
								aV.destroyHUD()
							end
						end
						function aV.stepRender(dt)
							if not aS("Fly", _F) then
								return
							end
							local a7 = _ts(aS("FlyMode", "Camera"))
							if a7 ~= "CFrame" then
								return
							end
							local a8 = aT.getRoot()
							local a9 = aT.getHumanoid()
							local a_ = aT.getCamera()
							if not a8 or not a9 or not a_ then
								return
							end
							local ba = aT.getExecEnv()
							local bc = ba._QD_flyFrame or a8.CFrame
							local bd = _V3.zero
							if aH then
								if aH:IsKeyDown(Enum.KeyCode.W) then
									bd += a_.CFrame.LookVector
								end
								if aH:IsKeyDown(Enum.KeyCode.S) then
									bd -= a_.CFrame.LookVector
								end
								if aH:IsKeyDown(Enum.KeyCode.A) then
									bd -= a_.CFrame.RightVector
								end
								if aH:IsKeyDown(Enum.KeyCode.D) then
									bd += a_.CFrame.RightVector
								end
								if aH:IsKeyDown(Enum.KeyCode.Space) then
									bd += _V3.yAxis
								end
								if aH:IsKeyDown(Enum.KeyCode.LeftControl) then
									bd -= _V3.yAxis
								end
							end
							local be = _tn(aS("FlySpeed", 80)) or 80
							local bf = _tn(dt) or 0.016
							if bd.Magnitude > 0 then
								bc = bc + bd.Unit * be * bf
							end
							bc = _cf(bc.Position) * a_.CFrame.Rotation
							ba._QD_flyFrame = bc
							_pc(function()
								a8.CFrame = bc
							end)
							aT.safeWriteLinearVelocity(a8, _V3.zero)
						end
						function aV.attachChatCommands()
							if aV.ChattedConn then
								_pc(function()
									aV.ChattedConn:Disconnect()
								end)
								aV.ChattedConn = nil
							end
							if not aS("ChatCommands", _F) or not aK then
								return
							end
							aV.ChattedConn = aT.safeConnectSignal(aK.Chatted, function(a7)
								if type(a7) ~= "string" then
									return
								end
								local a8 = a7:lower():match("^%s*(.-)%s*$")
								if a8 == "!fly" and ay and ay.Options and ay.Options.Fly then
									aT.safeSetValue(ay.Options.Fly, not ay.Options.Fly.Value)
								elseif a8 == "!noclip" and ay and ay.Options and ay.Options.Noclip then
									aT.safeSetValue(ay.Options.Noclip, not ay.Options.Noclip.Value)
								elseif a8 == "!guard" and ay and ay.Options and ay.Options.AutoGuard then
									aT.safeSetValue(ay.Options.AutoGuard, not ay.Options.AutoGuard.Value)
								elseif a8 == "!spot" then
									aV.saveRejoinSpot()
								end
							end)
						end
						for _, a7 in _ip({ "Speedhack", "NoSlow", "JumpFix", "StopAnimations", "Noclip" }) do
							aT.dropConn(a7)
							if a7 == "Speedhack" then
								aT.dropConn("speedLoop")
							end
							if a7 == "NoSlow" then
								aT.dropConn("QDNoSlow")
							end
							if a7 == "Noclip" then
								aT.dropConn("noclipLoop")
							end
							aT.hookOptionChanged(a7, function(a8)
								if a7 == "Speedhack" then
									aT.dropConn("speedLoop")
								end
								if a7 == "NoSlow" then
									aT.dropConn("QDNoSlow")
								end
								if a7 == "Noclip" then
									aT.dropConn("noclipLoop")
								end
								aT.dropConn(a7)
								aB[a7] = a8
								aW[a7] = a8
								if not a8 then
									if a7 == "Noclip" and type(ax.cleanupNoclip) == "function" then
										_pc(ax.cleanupNoclip)
									elseif
										(a7 == "Speedhack" or a7 == "JumpFix")
										and type(ax.restoreHumanoidState) == "function"
									then
										_pc(ax.restoreHumanoidState)
									end
								end
							end)
						end
						aT.hookOptionChanged("Fly", function(a7)
							aB.Fly = a7
							aW.Fly = a7
							if not a7 then
								local a8 = aT.getExecEnv()
								a8._QD_flyFrame = nil
								if type(ax.cleanupFly) == "function" then
									_pc(ax.cleanupFly)
								end
							elseif _ts(aS("FlyMode", "Camera")) == "CFrame" then
								if type(ax.cleanupFly) == "function" then
									_pc(ax.cleanupFly)
								end
								local a8 = aT.getRoot()
								if a8 then
									aT.getExecEnv()._QD_flyFrame = a8.CFrame
								end
							end
						end)
						aT.hookOptionChanged("FlyMode", function(a7)
							aW.FlyMode = a7 or "Camera"
							aB.FlyMode = a7 or "Camera"
							if _ts(a7) == "CFrame" and type(ax.cleanupFly) == "function" then
								_pc(ax.cleanupFly)
								local a8 = aT.getRoot()
								if a8 then
									aT.getExecEnv()._QD_flyFrame = a8.CFrame
								end
							else
								aT.getExecEnv()._QD_flyFrame = nil
							end
						end)
						aT.hookOptionChanged("ClickTP", function(a7)
							aB.ClickTP = a7
							aW.ClickTP = a7
							if a7 and _ts(aS("ClickTPMode", "Instant")) == "Smooth Glide" then
								aT.dropConn("ClickTP")
								if aH and aH.InputBegan then
									aT.trackConn(
										"ClickTP",
										aH.InputBegan:Connect(function(a8, a9)
											if a9 or a8.UserInputType ~= Enum.UserInputType.MouseButton2 then
												return
											end
											local a_ = aT.getRoot()
											local ba = aT.getCamera()
											if not a_ or not ba then
												return
											end
											local bc = aH:GetMouseLocation()
											local bd = ba:ViewportPointToRay(bc.X, bc.Y)
											local be = _RP.new()
											be.FilterType = Enum.RaycastFilterType.Exclude
											local bf = aT.getCharacter()
											if bf then
												be.FilterDescendantsInstances = { bf }
											end
											local bh = workspace
												and workspace:Raycast(bd.Origin, bd.Direction * 1500, be)
											if bh then
												aV.glideToCFrame(
													_cf(bh.Position + _vn(0, 3, 0)),
													aS("ClickTPGlideSpeed", 85)
												)
											end
										end)
									)
								end
							end
						end)
						if aO then
							local a7 = aO:AddGroupbox("Speed & No-Slow Extensions", "gauge")
							aT.safeAddDropdown(a7, "SpeedMode", {
								Text = "Speed Method",
								Values = { "WalkSpeed", "CFrame", "Hybrid" },
								Default = "WalkSpeed",
								Callback = function(a8)
									aW.SpeedMode = a8 or "WalkSpeed"
								end,
							})
							aT.safeAddDropdown(a7, "NoSlowMode", {
								Text = "No-Slow Method",
								Values = { "WalkSpeed + CFrame", "WalkSpeed", "CFrame" },
								Default = "WalkSpeed + CFrame",
								Callback = function(a8)
									aW.NoSlowMode = a8 or "WalkSpeed + CFrame"
								end,
							})
							aT.safeAddSlider(a7, "NoSlowSpeed", {
								Text = "No-Slow Floor",
								Default = 16,
								Min = 12,
								Max = 32,
								Decimals = 0,
								Callback = function(a8)
									aW.NoSlowSpeed = _tn(a8) or 16
								end,
							})
							aT.safeAddButton(a7, {
								Text = "Reset Speed to Default",
								Callback = function()
									if ay and ay.Options and ay.Options.Speedhack then
										aT.safeSetValue(ay.Options.Speedhack, _F)
									end
									if type(ax.restoreHumanoidState) == "function" then
										_pc(ax.restoreHumanoidState)
									end
									aQ("Movement", "WalkSpeed restored to default", 2, "Info")
								end,
							})
							local a8 = aO:AddGroupbox("Jump & Animation Extensions", "activity")
							aT.safeAddToggle(a8, "BunnyHop", {
								Text = "Auto Bunny Hop",
								Description = "Jumps automatically whenever moving on the ground",
								Default = _F,
								Callback = function(a9)
									aW.BunnyHop = (a9 == _T)
								end,
							})
							aT.safeAddToggle(a8, "AnimSpeedEnabled", {
								Text = "Lock Anim Speed",
								Description = "Continuously enforces Anim Speed on active tracks",
								Default = _F,
								Callback = function(a9)
									aW.AnimSpeedEnabled = (a9 == _T)
								end,
							})
							local a9 = aO:AddGroupbox("Teleport & Fly Extensions", "compass")
							aT.safeAddDropdown(a9, "ClickTPMode", {
								Text = "Click TP Mode",
								Values = { "Instant", "Smooth Glide" },
								Default = "Instant",
								Callback = function(a_)
									aW.ClickTPMode = a_ or "Instant"
								end,
							})
							aT.safeAddSlider(a9, "ClickTPGlideSpeed", {
								Text = "Glide Speed",
								Default = 85,
								Min = 20,
								Max = 250,
								Decimals = 0,
								Callback = function(a_)
									aW.ClickTPGlideSpeed = _tn(a_) or 85
								end,
							})
							aT.safeAddButton(a9, {
								Text = "Add CFrame Fly Mode Info",
								Description = "Explains FlyMode options (Camera / MoveDirection / CFrame)",
								Callback = function()
									aQ(
										"Fly Modes",
										"Set Fly Mode to Camera or MoveDirection (BodyVelocity) or switch Speed Method to CFrame.",
										4,
										"Info"
									)
								end,
							})
							local a_ = aO:AddGroupbox("Character States & Scale", "user")
							aT.safeAddToggle(a_, "LockCurrentPosition", {
								Text = "Lock Position",
								Description = "Pins your character to the spot where toggled",
								Default = _F,
								Callback = function(ba)
									aW.LockCurrentPosition = (ba == _T)
									if ba then
										local bc = aT.getRoot()
										aV.LockedCFrame = bc and bc.CFrame or nil
									else
										aV.LockedCFrame = nil
									end
								end,
							})
							aT.safeAddToggle(a_, "FreezeCharacter", {
								Text = "Freeze",
								Description = "Anchors your HumanoidRootPart in place",
								Default = _F,
								Callback = function(ba)
									aV.setFreeze(ba == _T)
								end,
							})
							aT.safeAddToggle(a_, "SitCharacter", {
								Text = "Sit",
								Default = _F,
								Callback = function(ba)
									aV.setSit(ba == _T)
								end,
							})
							aT.safeAddToggle(a_, "RagdollCharacter", {
								Text = "PlatformStand",
								Default = _F,
								Callback = function(ba)
									aV.setRagdoll(ba == _T)
								end,
							})
							aT.safeAddToggle(a_, "SpinCharacter", {
								Text = "Spin",
								Default = _F,
								Callback = function(ba)
									aW.SpinCharacter = (ba == _T)
									if not ba then
										local bc = aT.getRoot()
										if bc then
											aT.safeWriteAngularVelocity(bc, _V3.zero)
										end
									end
								end,
							})
							aT.safeAddSlider(a_, "SpinSpeed", {
								Text = "Spin Speed",
								Default = 25,
								Min = 5,
								Max = 100,
								Decimals = 0,
								Callback = function(ba)
									aW.SpinSpeed = _tn(ba) or 25
								end,
							})
							aT.safeAddToggle(a_, "InvisibleCharacter", {
								Text = "Client Invisibility",
								Description = "Hides your character locally with original transparency cached",
								Default = _F,
								Callback = function(ba)
									aV.setInvisibility(ba == _T)
								end,
							})
							aT.safeAddToggle(a_, "BigHeadEnabled", {
								Text = "Big Head",
								Default = _F,
								Callback = function(ba)
									aV.setBigHead(ba == _T)
								end,
							})
							aT.safeAddSlider(a_, "AvatarScale", {
								Text = "Character Scale",
								Default = 1.0,
								Min = 0.3,
								Max = 5.0,
								Decimals = 2,
								Suffix = "x",
								Callback = function(ba)
									aV.applyAvatarScale(ba)
								end,
							})
							aT.safeAddButtonRow(a_, {
								Text = "Physics Hop",
								Callback = function()
									aV.burstHop(320, 80)
								end,
							}, {
								Text = "Reset Character Physics",
								Callback = function()
									aV.setFreeze(_F)
									aV.setSit(_F)
									aV.setRagdoll(_F)
									aW.SpinCharacter = _F
									aW.LockCurrentPosition = _F
									aV.LockedCFrame = nil
									local ba = aT.getRoot()
									if ba then
										aT.safeWriteLinearVelocity(ba, _V3.zero)
										aT.safeWriteAngularVelocity(ba, _V3.zero)
									end
									aQ("Movement", "Physics states cleared", 2, "Info")
								end,
							})
							local ba = aO:AddGroupbox("Court Spots & HUD", "map-pin")
							a4()
							aT.safeAddInput(ba, "CourtSpotNameInput", {
								Text = "Spot Name",
								Placeholder = "Wing 3PT",
								Default = "",
								Callback = function(bc)
									aV.SpotInputName = _ts(bc or "")
								end,
							})
							aV.SpotDropdown = aT.safeAddDropdown(ba, "CourtSpotSelect", {
								Text = "Saved Court Spots",
								Values = a6(),
								Default = "-- None --",
								Callback = function(bc)
									aW.SelectedCourtSpot = bc or "-- None --"
								end,
							})
							aT.safeAddButtonRow(ba, {
								Text = "Save Spot",
								Callback = function()
									local bc = aT.getRoot()
									if not bc then
										aQ("Court Spots", "Character unavailable", 2, "Error")
										return
									end
									local bd = aV.SpotInputName:match("^%s*(.-)%s*$")
									if not bd or bd == "" then
										bd = "Spot_" .. os.date("%H%M%S")
									end
									aV.SavedSpots[bd] = a0(bc.CFrame)
									a5()
									aV.refreshSpotDropdown()
									aQ("Court Spots", "Saved '" .. bd .. "'", 2, "Success")
								end,
							}, {
								Text = "TP to Spot",
								Callback = function()
									local bc = _ts(aW.SelectedCourtSpot or "-- None --")
									local bd = aV.SavedSpots[bc]
									local cf = bd and a3(bd)
									local be = aT.getRoot()
									if cf and be then
										if _ts(aS("ClickTPMode", "Instant")) == "Smooth Glide" then
											aV.glideToCFrame(cf, aS("ClickTPGlideSpeed", 85))
										else
											_pc(function()
												be.CFrame = cf
											end)
										end
									else
										aQ("Court Spots", "Select a saved spot first", 2, "Error")
									end
								end,
							})
							aT.safeAddButtonRow(ba, {
								Text = "Save Rejoin Spot",
								Callback = function()
									aV.saveRejoinSpot()
								end,
							}, {
								Text = "Restore Rejoin Spot",
								Callback = function()
									if aV.restoreRejoinSpot() then
										aQ("Rejoin Spot", "Restored saved disk position", 2, "Success")
									else
										aQ("Rejoin Spot", "No saved rejoin spot found on disk", 2, "Info")
									end
								end,
							})
							aT.safeAddToggle(ba, "MovementHUD", {
								Text = "Movement Telemetry HUD",
								Description = "Shows live WalkSpeed, velocity, and stamina overlay",
								Default = _F,
								Callback = function(bc)
									aW.MovementHUD = (bc == _T)
									if not bc then
										aV.destroyHUD()
									end
								end,
							})
							aT.safeAddToggle(ba, "ChatCommands", {
								Text = "Chat Shortcuts (!fly, !guard, !spot)",
								Default = _F,
								Callback = function(bc)
									aW.ChatCommands = (bc == _T)
									aV.attachChatCommands()
								end,
							})
						end
					end
					do
						local aT = aP.Helpers
						local aU = aP.Runtime
						local aV = aP.Dribble
						local aW = aP.Guard
						local aX = aP.Movement
						local aY = aP.State
						local function aZ(dt)
							if S.Unloaded or (ay and ay.Unloaded) then
								return
							end
							local a0 = _tn(dt) or 0.016
							aR("GameplayMoveExt:Watchers", aU.attachCharacterWatchers)
							aR("GameplayMoveExt:DribbleStep", aV.stepHeartbeat, a0)
							aR("GameplayMoveExt:GuardStep", aW.stepHeartbeat, a0)
							aR("GameplayMoveExt:MovementStep", aX.stepHeartbeat, a0)
						end
						local function a0(dt)
							if S.Unloaded or (ay and ay.Unloaded) then
								return
							end
							local a3 = _tn(dt) or 0.016
							aR("GameplayMoveExt:GuardRender", aW.stepRender, a3)
							aR("GameplayMoveExt:MovementRender", aX.stepRender, a3)
						end
						local function a3()
							for k, v in _pr(aY) do
								if type(v) == "boolean" then
									aY[k] = _F
								end
							end
							_pc(aX.cancelGlide)
							_pc(aX.setInvisibility, _F)
							_pc(aX.setFreeze, _F)
							_pc(aX.setSit, _F)
							_pc(aX.setRagdoll, _F)
							_pc(aX.setBigHead, _F)
							_pc(aX.destroyHUD)
							_pc(aW.destroyCoverageVisual)
							_pc(aU.cleanup)
							local a4 = aT.getRoot()
							if a4 then
								aT.safeWriteLinearVelocity(a4, _V3.zero)
								aT.safeWriteAngularVelocity(a4, _V3.zero)
							end
							local a5 = aT.getExecEnv()
							a5._QD_flyFrame = nil
							if aX.ChattedConn then
								_pc(function()
									aX.ChattedConn:Disconnect()
								end)
								aX.ChattedConn = nil
							end
							if type(ax.restoreHumanoidState) == "function" then
								_pc(ax.restoreHumanoidState)
							end
							if type(ax.cleanupNoclip) == "function" then
								_pc(ax.cleanupNoclip)
							end
							if type(ax.cleanupFly) == "function" then
								_pc(ax.cleanupFly)
							end
							aP.Maid:Clean()
							aT.dropConn("GameplayMoveExtCharAdded")
							aT.dropConn("GameplayMoveExtPlayerAdded")
							aT.dropConn("GameplayMoveExtPlayerRemoving")
							aT.dropConn("ClickTP")
						end
						_tin(S.StepHooks, { name = "GameplayMoveExt:Step", fn = aZ })
						_tin(S.RenderHooks, { name = "GameplayMoveExt:Render", fn = a0 })
						_tin(S.UnloadHooks, a3)
						if aK and aK.CharacterAdded then
							aT.trackConn(
								"GameplayMoveExtCharAdded",
								aK.CharacterAdded:Connect(function()
									local a4 = aT.waitBounded(function()
										return aT.getRoot() ~= nil and aT.getHumanoid() ~= nil
									end, 0.05, 40)
									if not a4 or S.Unloaded or (ay and ay.Unloaded) then
										return
									end
									if aS("InvisibleCharacter", _F) then
										aX.setInvisibility(_T)
									end
									if aS("BigHeadEnabled", _F) then
										aX.setBigHead(_T)
									elseif (_tn(aY.AvatarScale) or 1) ~= 1 then
										aX.applyAvatarScale(aY.AvatarScale)
									end
									if aS("InfStamina", _F) and aS("HookStaminaMeter", _T) then
										aU.hookStaminaHandler(_T)
									end
								end)
							)
						end
						if aE and aE.PlayerAdded then
							aT.trackConn(
								"GameplayMoveExtPlayerAdded",
								aE.PlayerAdded:Connect(function()
									aW.refreshMatchupDropdown()
								end)
							)
						end
						if aE and aE.PlayerRemoving then
							aT.trackConn(
								"GameplayMoveExtPlayerRemoving",
								aE.PlayerRemoving:Connect(function(a4)
									if aW.ActiveMatchup == a4 then
										aW.ActiveMatchup = nil
									end
									aW.refreshMatchupDropdown()
								end)
							)
						end
						task.defer(function()
							if S.Unloaded or (ay and ay.Unloaded) then
								return
							end
							aR("GameplayMoveExt:GoalScan", aU.scanGoals, _T)
							aR("GameplayMoveExt:WatchersInit", aU.attachCharacterWatchers)
							if aS("AutoRestoreSpot", _F) then
								aR("GameplayMoveExt:RestoreSpot", aX.restoreRejoinSpot)
							end
						end)
					end
				end
			end)()
			if type(aw) == "function" then
				aw(av)
			end
		end
		do
			local aw = (function()
				return function(ax)
					if type(ax) ~= "table" then
						return
					end
					local ay = ax.Library
					local az = ax.Window
					local aA = ax.Tabs or {}
					local S = ax.S or {}
					local aB = ax.State or S.State or {}
					local aC = ax.SavedOriginals or {}
					local aD = ax.Connections or S.Connections or {}
					local aE = _ts(ax.CLEAN_SLUG or "RH2_The_Journey_BETA")
					S.State = S.State or aB
					S.Connections = S.Connections or aD
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					ax.S = S
					local aF = ax.VisualsServerExt or {}
					ax.VisualsServerExt = aF
					aF.ModuleConnections = aF.ModuleConnections or {}
					aF._RegisteredButtons = aF._RegisteredButtons or {}
					aF.Diagnostics = aF.Diagnostics or {}
					local aG = aA.CameraTab or ax.CameraTab
					local aH = aA.ESPTab or ax.ESPTab
					local aI = aA.UtilityTab or ax.UtilityTab
					local function aJ(aK)
						if ax[aK] ~= nil then
							return ax[aK]
						end
						if type(ax.Services) == "table" and ax.Services[aK] ~= nil then
							return ax.Services[aK]
						end
						if game and type(game.GetService) == "function" then
							local ok, aL = _pc(game.GetService, game, aK)
							if ok and aL then
								return aL
							end
						end
						return nil
					end
					local aK = aJ("Players")
					local aL = aJ("RunService")
					local aM = aJ("UserInputService")
					local aN = aJ("TweenService")
					local aO = aJ("Lighting")
					local aP = aJ("TeleportService")
					local aQ = aJ("HttpService")
					local aR = aJ("Stats")
					local aS = aJ("GuiService")
					local aT = aJ("ScriptContext")
					local aU = aJ("MarketplaceService")
					local aV = aJ("VirtualUser")
					local aW = aJ("VirtualInputManager")
					local aX = aJ("TextService")
					local aY = aJ("CoreGui")
					local aZ = ax.LocalPlayer or (aK and aK.LocalPlayer)
					local a0 = {}
					local a3 = {}
					local a4 = {}
					local a5 = {}
					local a6 = {}
					local a7 = {}
					local a8 = {}
					local a9 = {}
					local a_ = {}
					aF.Helpers = a0
					aF.EspLib = a3
					aF.CourtESP = a4
					aF.Camera = a5
					aF.World = a6
					aF.CrosshairPerf = a7
					aF.Watchdogs = a8
					aF.Servers = a9
					aF.Webhook = a_
					do
						local ba = {}
						local function bc(bd)
							if type(bd) ~= "string" or bd == "" then
								return nil
							end
							if type(_G) == "table" then
								local be = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
								if type(be) == "function" then
									local ok, bf = _pc(be)
									if ok and type(bf) == "table" then
										local bh = _rg(bf, bd)
										if bh ~= nil then
											return bh
										end
									end
								end
								return _rg(_G, bd)
							end
							return nil
						end
						a0.getExecGlobal = bc
						local function bd(be, bf)
							if type(be) ~= "string" or be == "" or type(_G) ~= "table" then
								return
							end
							local bh = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bh) == "function" then
								local ok, bi = _pc(bh)
								if ok and type(bi) == "table" then
									_rs(bi, be, bf)
									return
								end
							end
							_rs(_G, be, bf)
						end
						a0.setExecGlobal = bd
						local function be(bf, bh, bi, bj)
							if ay and type(ay.Notify) == "function" then
								_pc(function()
									ay:Notify({
										Title = _ts(bf or "Katalyst"),
										Description = _ts(bh or ""),
										Type = bi or "Info",
										Time = _tn(bj) or 3,
									})
								end)
							end
						end
						a0.notify = be
						local function bf(bh, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							if type(ax.safeCall) == "function" then
								return ax.safeCall(bh, fn, ...)
							end
							local ok, bi, bj = _pc(fn, ...)
							if not ok then
								_tin(aF.Diagnostics, { tag = _ts(bh), err = _ts(bi), at = os.clock() })
								if #aF.Diagnostics > 40 then
									_trm(aF.Diagnostics, 1)
								end
							end
							return ok, bi, bj
						end
						a0.safeCall = bf
						local function bh(bi, bj)
							if type(ax.getFlag) == "function" then
								local v = ax.getFlag(bi, nil)
								if v ~= nil then
									return v
								end
							end
							if type(aB) == "table" and aB[bi] ~= nil then
								return aB[bi]
							end
							local bk = ay and ay.Flags
							if type(bk) == "table" and bk[bi] ~= nil then
								return bk[bi]
							end
							local bl = ay and ay.Options and ay.Options[bi]
							if type(bl) == "table" and bl.Value ~= nil then
								return bl.Value
							end
							local bm = ay and ay.Toggles and ay.Toggles[bi]
							if type(bm) == "table" and bm.Value ~= nil then
								return bm.Value
							end
							return bj
						end
						a0.getFlag = bh
						local function bi(bj)
							if not bj or not ay then
								return _F
							end
							local bk = ay.Options
							local bl = ay.Toggles
							return (bk == nil or bk[bj] == nil) and (not bl or bl[bj] == nil)
						end
						a0.isControlMissing = bi
						local function bj(bk)
							if not bk or not ay then
								return nil
							end
							if type(ay.Options) == "table" and ay.Options[bk] ~= nil then
								return ay.Options[bk]
							end
							if type(ay.Toggles) == "table" and ay.Toggles[bk] ~= nil then
								return ay.Toggles[bk]
							end
							return nil
						end
						a0.getControl = bj
						local function bk(bl, bm, bn)
							if not bl or ba[bl] then
								return _F
							end
							local bo = bj(bl)
							if not bo or type(bo.SetValue) ~= "function" then
								return _F
							end
							if bo.Value == bm then
								return _F
							end
							ba[bl] = _T
							local ok = _pc(bo.SetValue, bo, bm, bn)
							ba[bl] = nil
							return ok
						end
						a0.safeSetValue = bk
						local function bl(bm)
							return ba[bm] == _T
						end
						a0.isSettingFlag = bl
						local function bm(bn, bo, bq)
							if not bn then
								return nil
							end
							if type(bn.Groupboxes) == "table" then
								for _, gb in _ip(bn.Groupboxes) do
									if type(gb) == "table" and (gb.Title == bo or gb.Name == bo) then
										return gb
									end
								end
							end
							if type(bn.AddGroupbox) == "function" then
								return bn:AddGroupbox(bo, bq)
							end
							return nil
						end
						a0.getOrCreateGroupbox = bm
						local function bn(bo, bq, bs)
							if not bo or type(bo.AddToggle) ~= "function" then
								return nil
							end
							if not bi(bq) then
								return bj(bq)
							end
							if aB[bq] == nil and bs and bs.Default ~= nil then
								aB[bq] = bs.Default
							end
							return bo:AddToggle(bq, bs)
						end
						a0.addToggleSafe = bn
						local function bo(bq, bs, bt)
							if not bq or type(bq.AddSlider) ~= "function" then
								return nil
							end
							if not bi(bs) then
								return bj(bs)
							end
							if aB[bs] == nil and bt and bt.Default ~= nil then
								aB[bs] = bt.Default
							end
							return bq:AddSlider(bs, bt)
						end
						a0.addSliderSafe = bo
						local function bq(bs, bt, bu)
							if not bs or type(bs.AddDropdown) ~= "function" then
								return nil
							end
							if not bi(bt) then
								return bj(bt)
							end
							if aB[bt] == nil and bu and bu.Default ~= nil then
								aB[bt] = bu.Default
							end
							return bs:AddDropdown(bt, bu)
						end
						a0.addDropdownSafe = bq
						local function bs(bt, bu, bw)
							if not bt or type(bt.AddColorPicker) ~= "function" then
								return nil
							end
							if not bi(bu) then
								return bj(bu)
							end
							if aB[bu] == nil and bw and bw.Default ~= nil then
								aB[bu] = bw.Default
							end
							return bt:AddColorPicker(bu, bw)
						end
						a0.addColorPickerSafe = bs
						local function bt(bu, bw, bx)
							if not bu or type(bu.AddInput) ~= "function" then
								return nil
							end
							if not bi(bw) then
								return bj(bw)
							end
							if aB[bw] == nil and bx and bx.Default ~= nil then
								aB[bw] = bx.Default
							end
							return bu:AddInput(bw, bx)
						end
						a0.addInputSafe = bt
						local function bu(bw, bx)
							if not bw or type(bw.AddButton) ~= "function" or type(bx) ~= "table" then
								return nil
							end
							local by = _ts(bx.Text or "Button")
							local bz = _ts(bw.Name or bw.Title or "Group")
							local bA = bz .. "::" .. by
							if aF._RegisteredButtons[bA] then
								return aF._RegisteredButtons[bA]
							end
							if type(bw.Entries) == "table" then
								for _, bB in _ip(bw.Entries) do
									if type(bB) == "table" and bB.Text == by then
										aF._RegisteredButtons[bA] = bB
										return bB
									end
								end
							end
							if ay and type(ay.Buttons) == "table" then
								for _, bB in _ip(ay.Buttons) do
									if type(bB) == "table" and bB.name == by then
										aF._RegisteredButtons[bA] = bB
										return bB
									end
								end
							end
							local bB = bw:AddButton(bx)
							aF._RegisteredButtons[bA] = bB or _T
							return bB
						end
						a0.addButtonSafe = bu
						local function bw(bx, by, fn)
							if not by or type(fn) ~= "function" then
								return nil
							end
							local bz = aF.ModuleConnections[bx]
							if bz then
								_pc(function()
									bz:Disconnect()
								end)
								aF.ModuleConnections[bx] = nil
							end
							local ok, bA = _pc(function()
								if type(by.Connect) == "function" then
									return by:Connect(fn)
								end
								return nil
							end)
							if ok and bA then
								aF.ModuleConnections[bx] = bA
								return bA
							end
							return nil
						end
						a0.trackConn = bw
						local function bx(by)
							local bz = aF.ModuleConnections[by]
							if bz then
								_pc(function()
									bz:Disconnect()
								end)
								aF.ModuleConnections[by] = nil
							end
						end
						a0.clearTrackedConn = bx
						local function by(bz, fn)
							if type(fn) ~= "function" then
								return
							end
							for _, bA in _ip(S.StepHooks) do
								if type(bA) == "table" and bA.name == bz then
									bA.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = bz, fn = fn })
						end
						a0.registerStepHook = by
						local function bz(bA, fn)
							if type(fn) ~= "function" then
								return
							end
							for _, bB in _ip(S.RenderHooks) do
								if type(bB) == "table" and bB.name == bA then
									bB.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = bA, fn = fn })
						end
						a0.registerRenderHook = bz
						local function bA(fn)
							if type(fn) == "function" then
								_tin(S.UnloadHooks, fn)
							end
						end
						a0.registerUnloadHook = bA
						local function bB()
							return workspace
						end
						a0.getWorkspace = bB
						local function bC()
							local ws = bB()
							if not ws then
								return nil
							end
							local ok, bD = _pc(function()
								return ws.CurrentCamera
							end)
							return ok and bD or nil
						end
						a0.getCamera = bC
						local function bD(bE)
							local bF = bE or aZ
							if not bF then
								return nil
							end
							local ok, ch = _pc(function()
								return bF.Character
							end)
							return ok and ch or nil
						end
						a0.getCharacter = bD
						local function bE(bF, bG, bH)
							if bF == nil then
								return nil
							end
							local ok, bI = _pc(function()
								if type(bF.FindFirstChild) == "function" then
									return bF:FindFirstChild(bG, bH == _T)
								end
								return nil
							end)
							return ok and bI or nil
						end
						a0.safeFindFirstChild = bE
						local function bF(bG, bH)
							if bG == nil then
								return nil
							end
							local ok, bI = _pc(function()
								if type(bG.FindFirstChildOfClass) == "function" then
									return bG:FindFirstChildOfClass(bH)
								end
								return nil
							end)
							return ok and bI or nil
						end
						a0.safeFindFirstChildOfClass = bF
						local function bG(bH, bI)
							if bH == nil then
								return _F
							end
							local ok, bJ = _pc(function()
								if type(bH.IsA) == "function" then
									return bH:IsA(bI)
								end
								return _F
							end)
							return ok and bJ == _T
						end
						a0.safeIsA = bG
						local function bH(bI)
							local c = bI or bD()
							if not c then
								return nil
							end
							return bF(c, "Humanoid")
						end
						a0.getHumanoid = bH
						local function bI(bJ)
							local c = bJ or bD()
							if not c then
								return nil
							end
							local bK = bE(c, "HumanoidRootPart", _F)
							if bK then
								return bK
							end
							local bL, bM = _pc(function()
								return c.PrimaryPart
							end)
							if bL and bM then
								return bM
							end
							return bE(c, "Torso", _F) or bE(c, "UpperTorso", _F)
						end
						a0.getRoot = bI
						local function bJ()
							if type(ax.getGuiParent) == "function" then
								local ok, bK = _pc(ax.getGuiParent)
								if ok and _tf(bK) == "Instance" then
									return bK
								end
							end
							local bK = bc("gethui")
							if type(bK) == "function" then
								local ok, bL = _pc(bK)
								if ok and _tf(bL) == "Instance" then
									return bL
								end
							end
							if aY then
								local bL = _pc(function()
									local bM = _iw("Folder")
									bM.Parent = aY
									bM:Destroy()
								end)
								if bL then
									return aY
								end
							end
							if aZ then
								local bL = bF(aZ, "PlayerGui")
								if bL then
									return bL
								end
							end
							return aY
						end
						a0.getGuiParent = bJ
						local function bK(bL)
							local fn = bc("setclipboard") or bc("toclipboard")
							if type(fn) == "function" then
								return _pc(fn, _ts(bL or ""))
							end
							return _F
						end
						a0.safeSetClipboard = bK
						local function bL(bM)
							local bN = bc("isfolder")
							local bO = bc("makefolder")
							if type(bO) ~= "function" then
								return _F
							end
							local bP = ""
							for bQ in _ts(bM or ""):gmatch("[^/\\]+") do
								bP = (bP == "") and bQ or (bP .. "/" .. bQ)
								local bR = _F
								if type(bN) == "function" then
									local ok, bS = _pc(bN, bP)
									bR = ok and bS == _T
								end
								if not bR then
									_pc(bO, bP)
								end
							end
							return _T
						end
						a0.ensureFolder = bL
						local function bM(bN)
							local bO = bc("isfile")
							local bP = bc("readfile")
							if type(bP) ~= "function" then
								return nil
							end
							if type(bO) == "function" then
								local bQ, bR = _pc(bO, bN)
								if not bQ or not bR then
									return nil
								end
							end
							local ok, bQ = _pc(bP, bN)
							if ok and type(bQ) == "string" then
								return bQ
							end
							return nil
						end
						a0.safeReadFile = bM
						local function bN(bO, bP)
							local bQ = bc("writefile")
							if type(bQ) ~= "function" then
								return _F
							end
							local bR = _ts(bO):match("^(.*)[/\\][^/\\]+$")
							if bR and bR ~= "" then
								bL(bR)
							end
							return _pc(bQ, bO, _ts(bP or ""))
						end
						a0.safeWriteFile = bN
						local function bO(bP)
							local bQ = bc("delfile")
							if type(bQ) ~= "function" then
								return _F
							end
							return _pc(bQ, bP)
						end
						a0.safeDeleteFile = bO
						local function bP()
							local bQ = bc("syn")
							if type(bQ) == "table" and type(bQ.request) == "function" then
								return bQ.request
							end
							local bR = bc("http")
							if type(bR) == "table" and type(bR.request) == "function" then
								return bR.request
							end
							local bS = bc("request") or bc("http_request")
							if type(bS) == "function" then
								return bS
							end
							return nil
						end
						a0.getHttpRequestFn = bP
						local function bQ(bR)
							local bS = bP()
							if type(bS) == "function" then
								return _pc(bS, bR)
							end
							return _F, "no request function"
						end
						a0.safeHttpRequest = bQ
						local function bR(bS)
							if game and type(game.HttpGet) == "function" then
								local ok, bT = _pc(game.HttpGet, game, bS)
								if ok and type(bT) == "string" then
									return _T, bT
								end
							end
							local bT, bU = bQ({ Url = bS, Method = "GET" })
							if bT and type(bU) == "table" and type(bU.Body) == "string" then
								return _T, bU.Body
							end
							return _F, nil
						end
						a0.safeHttpGet = bR
						local function bS(bT)
							local bU = {}
							for bV in _ts(bT or ""):gmatch("[^,]+") do
								local bW = bV:match("^%s*(.-)%s*$"):lower()
								if bW ~= "" then
									bU[bW] = _T
								end
							end
							return bU
						end
						a0.parseWhitelistMap = bS
						local function bT(bU)
							local s = _mx(0, _mf(_tn(bU) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						a0.formatClockShort = bT
						local function bU()
							local bV = {}
							return {
								Connect = function(_, fn)
									local bW = type(fn) == "function"
									if bW then
										_tin(bV, fn)
									end
									return {
										Disconnect = function()
											if not bW then
												return _F
											end
											bW = _F
											for i = #bV, 1, -1 do
												if bV[i] == fn then
													_trm(bV, i)
													break
												end
											end
											return _T
										end,
									}
								end,
								Fire = function(_, ...)
									for _, fn in _ip(bV) do
										_pc(fn, ...)
									end
								end,
							}
						end
						a0.createPseudoSignal = bU
						local function bV(bW, fn)
							if not bW then
								return nil
							end
							local ok, bX = _pc(function()
								if type(bW.Connect) == "function" then
									return bW:Connect(fn)
								end
								return nil
							end)
							if ok and bX then
								return bX
							end
							return nil
						end
						a0.safeConnect = bV
						local function bW(bX)
							local bY = {}
							if bX then
								_tin(bY, "-- None --")
							end
							if aK then
								local ok, bZ = _pc(aK.GetPlayers, aK)
								if ok and type(bZ) == "table" then
									for _, b0 in _ip(bZ) do
										if b0 ~= aZ then
											_tin(bY, b0.Name)
										end
									end
								end
							end
							if #bY == 0 then
								_tin(bY, "-- None --")
							end
							return bY
						end
						a0.getPlayerListValues = bW
					end
					a3.Cache = {}
					a3.Connections = {}
					a3.Threads = {}
					a3.Whitelist = {}
					a3.HidePredicates = {}
					a3.Holder = nil
					a3.EspFont = Font.fromEnum(Enum.Font.GothamBold)
					a3.ViewportSize = _v2(1920, 1080)
					a3.Table = {
						Enabled = _F,
						ShowLocalPlayer = _F,
						Distance = 1500,
						RefreshRate = 60,
						Font = "GothamBold",
						FontSize = 12,
						NearestOnly = _F,
						TargetOnly = _F,
						TargetPlayer = "",
						Boxes = {
							Enabled = _T,
							Type = "2D",
							Rotation = 90,
							Gradients = { Top = _cr(0, 210, 255), Bot = _cr(0, 140, 255) },
							["Box Glow"] = {
								Enabled = _F,
								Top = _cr(0, 210, 255),
								Bot = _cr(0, 140, 255),
								Transparency = { 0.75, 0.75 },
							},
							Filled = { Enabled = _F, Top = _cr(0, 210, 255), Bot = _cr(255, 255, 255), Transparency = {
								0.9,
								0.65,
							} },
						},
						HealthBar = {
							Enabled = _T,
							ShowText = _T,
							Low = _cr(255, 70, 70),
							Mid = _cr(255, 210, 70),
							High = _cr(70, 240, 120),
						},
						StaminaBar = { Enabled = _F, Top = _cr(90, 200, 255), Bot = _cr(45, 110, 210) },
						Names = { Enabled = _T, Color = _cr(0, 210, 255) },
						DistanceText = { Enabled = _T, Color = _cr(220, 230, 240) },
						Weapon = { Enabled = _F, Color = _cr(255, 215, 130) },
						Flags = { Enabled = _F, Color = _cr(185, 220, 255) },
						Tracers = { Enabled = _F, Thickness = 1.4, Origin = "Bottom" },
						Chams = {
							Enabled = _T,
							FillColor = _cr(0, 210, 255),
							OutlineColor = _cr(0, 210, 255),
							FillTransparency = 0.55,
							OutlineTransparency = 0.05,
						},
					}
					do
						local ba = {
							GothamBold = Font.fromEnum(Enum.Font.GothamBold),
							SourceSansBold = Font.fromEnum(Enum.Font.SourceSansBold),
							TahomaBold = Font.fromEnum(Enum.Font.SourceSansBold),
							RobotoMono = Font.fromEnum(Enum.Font.RobotoMono),
							Code = Font.fromEnum(Enum.Font.Code),
							Arcade = Font.fromEnum(Enum.Font.Arcade),
							BuilderSans = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
							Montserrat = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold),
						}
						local bc = {
							JetBrainsMono = "https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/fonts/ttf/JetBrainsMono-Medium.ttf",
							Minecraftia = "https://raw.githubusercontent.com/i77lhm/storage/main/fonts/Minecraftia-Regular.ttf",
							["Courier Prime"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/courierprime/CourierPrime-Regular.ttf",
							["Overpass Mono"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/overpassmono/OverpassMono%5Bwght%5D.ttf",
							Rajdhani = "https://raw.githubusercontent.com/google/fonts/main/ofl/rajdhani/Rajdhani-Medium.ttf",
							Orbitron = "https://raw.githubusercontent.com/google/fonts/main/ofl/orbitron/Orbitron%5Bwght%5D.ttf",
						}
						local bd = {
							{ key = "TLH", ax = 0, ay = 0, sx = 1, sy = 0, px = 0, py = 0 },
							{ key = "TLV", ax = 0, ay = 0, sx = 0, sy = 1, px = 0, py = 0 },
							{ key = "TRH", ax = 1, ay = 0, sx = 1, sy = 0, px = 1, py = 0 },
							{ key = "TRV", ax = 1, ay = 0, sx = 0, sy = 1, px = 1, py = 0 },
							{ key = "BLH", ax = 0, ay = 1, sx = 1, sy = 0, px = 0, py = 1 },
							{ key = "BLV", ax = 0, ay = 1, sx = 0, sy = 1, px = 0, py = 1 },
							{ key = "BRH", ax = 1, ay = 1, sx = 1, sy = 0, px = 1, py = 1 },
							{ key = "BRV", ax = 1, ay = 1, sx = 0, sy = 1, px = 1, py = 1 },
						}
						local function be(bf, bh)
							local bi = _iw(bf)
							if type(bh) == "table" then
								local bj = bh.Parent
								for k, v in _pr(bh) do
									if k ~= "Parent" then
										_pc(function()
											bi[k] = v
										end)
									end
								end
								if bj then
									bi.Parent = bj
								end
							end
							return bi
						end
						function a3:CreateObjects(bf, bh)
							return be(bf, bh)
						end
						function a3.updateViewportCache()
							local bf = a0.getCamera()
							if bf and bf.ViewportSize and bf.ViewportSize.X >= 2 and bf.ViewportSize.Y >= 2 then
								a3.ViewportSize = bf.ViewportSize
							end
						end
						local function bf()
							if a3.Holder and a3.Holder.Parent then
								return a3.Holder
							end
							local bh = a0.getExecGlobal("_KH_EspLib")
							if type(bh) == "table" and bh ~= a3 and type(bh.Unload) == "function" then
								_pc(bh.Unload, bh)
							end
							local bi = _iw("ScreenGui")
							bi.Name = "_KH_EspLib"
							bi.IgnoreGuiInset = _T
							bi.ResetOnSpawn = _F
							bi.DisplayOrder = 5000
							_pc(function()
								bi.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
							end)
							bi.Parent = a0.getGuiParent()
							a3.Holder = bi
							a0.setExecGlobal("_KH_EspLib", a3)
							return bi
						end
						a3.ensureHolder = bf
						function a3:SetFont(bh)
							local bi = ba[bh]
							if not bi and bc[bh] then
								local bj = a0.getExecGlobal("isfile")
								local bk = a0.getExecGlobal("getcustomasset")
								local bl = a0.getExecGlobal("writefile")
								if type(bk) == "function" and type(bl) == "function" then
									local bm = _ts(bh):gsub("[^%w]", "")
									local bn = "KatalystHub/assets/fonts/" .. bm .. ".ttf"
									local bo = "KatalystHub/assets/fonts/" .. bm .. ".font"
									local bq = _F
									if type(bj) == "function" then
										local bs, ex = _pc(bj, bn)
										bq = bs and ex == _T
									end
									if not bq then
										local ok, bs = a0.safeHttpGet(bc[bh])
										if ok and bs and #bs > 1024 then
											a0.safeWriteFile(bn, bs)
											bq = _T
										end
									end
									if bq and aQ then
										local bs, bt = _pc(bk, bn)
										if bs and bt then
											local bu = aQ:JSONEncode({
												name = bh,
												faces = { { name = "Regular", weight = 500, style = "normal", assetId = bt } },
											})
											a0.safeWriteFile(bo, bu)
											local bw, bx = _pc(bk, bo)
											if bw and bx then
												local by, bz =
													_pc(Font.new, bx, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
												if by and bz then
													bi = bz
													ba[bh] = bz
												end
											end
										end
									end
								end
							end
							if not bi then
								bi = Font.fromEnum(Enum.Font.GothamBold)
							end
							a3.EspFont = bi
							if a3.Holder then
								for _, bj in _ip(a3.Holder:GetDescendants()) do
									if a0.safeIsA(bj, "TextLabel") then
										_pc(function()
											bj.FontFace = bi
										end)
									end
								end
							end
						end
						function a3:SetFontSize(sz)
							local bh = _mc(_mf(_tn(sz) or 12), 9, 20)
							a3.Table.FontSize = bh
							if a3.Holder then
								for _, bi in _ip(a3.Holder:GetDescendants()) do
									if a0.safeIsA(bi, "TextLabel") then
										_pc(function()
											if bi.Name == "NameLabel" then
												bi.TextSize = bh
											else
												bi.TextSize = _mx(9, bh - 1)
											end
										end)
									end
								end
							end
						end
						function a3.destroyDrawing3D(bh)
							if type(bh.Lines3D) == "table" then
								for _, ln in _ip(bh.Lines3D) do
									_pc(function()
										ln.Visible = _F
										ln:Remove()
									end)
								end
								bh.Lines3D = nil
							end
						end
						function a3.ensureDrawing3D(bh)
							if type(bh.Lines3D) == "table" and #bh.Lines3D == 12 then
								return bh.Lines3D
							end
							a3.destroyDrawing3D(bh)
							local bi = a0.getExecGlobal("Drawing")
							if type(bi) ~= "table" or type(bi.new) ~= "function" then
								return nil
							end
							local bj = {}
							for i = 1, 12 do
								local ok, ln = _pc(bi.new, "Line")
								if not ok or not ln then
									for _, bk in _ip(bj) do
										_pc(function()
											bk:Remove()
										end)
									end
									return nil
								end
								ln.Thickness = 1.5
								ln.Transparency = 1
								ln.Visible = _F
								bj[i] = ln
							end
							bh.Lines3D = bj
							return bj
						end
						function a3.destroyTracerLine(bh)
							if bh.TracerLine then
								_pc(function()
									bh.TracerLine.Visible = _F
									bh.TracerLine:Remove()
								end)
								bh.TracerLine = nil
							end
						end
						function a3.ensureTracerLine(bh)
							if bh.TracerLine then
								return bh.TracerLine
							end
							local bi = a0.getExecGlobal("Drawing")
							if type(bi) ~= "table" or type(bi.new) ~= "function" then
								return nil
							end
							local ok, ln = _pc(bi.new, "Line")
							if not ok or not ln then
								return nil
							end
							ln.Thickness = _tn(a3.Table.Tracers.Thickness) or 1.4
							ln.Transparency = 0.85
							ln.Visible = _F
							bh.TracerLine = ln
							return ln
						end
						function a3:InitEsp(bh)
							local bi = bf()
							local bj = bh.Objects
							bj.TargetHolder = be(
								"Frame",
								{
									Parent = bi,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							bj.TopHolder = be(
								"Frame",
								{
									Parent = bj.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bj.BottomHolder = be(
								"Frame",
								{
									Parent = bj.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bj.LeftHolder = be(
								"Frame",
								{
									Parent = bj.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bj.RightHolder = be(
								"Frame",
								{
									Parent = bj.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(1, 5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bj.TopTextHolder = be(
								"Frame",
								{
									Parent = bj.TopHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bj.BottomTextHolder = be(
								"Frame",
								{
									Parent = bj.BottomHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							be(
								"UIListLayout",
								{ Parent = bj.BottomHolder, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(
									0,
									2
								) }
							)
							be(
								"UIListLayout",
								{
									Parent = bj.BottomTextHolder,
									SortOrder = Enum.SortOrder.LayoutOrder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
								}
							)
							bj.RightTextHolder = be(
								"Frame",
								{
									Parent = bj.RightHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							be(
								"UIListLayout",
								{ Parent = bj.RightTextHolder, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(
									0,
									1
								) }
							)
							bj.LeftBarHolder = be(
								"Frame",
								{
									Parent = bj.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(0, 0, 1, 0),
									BorderSizePixel = 0,
								}
							)
							be(
								"UIListLayout",
								{
									Parent = bj.LeftBarHolder,
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									SortOrder = Enum.SortOrder.LayoutOrder,
									Padding = UDim.new(0, 2),
								}
							)
							bj.BoxOutlineHolder = be(
								"Frame",
								{
									Parent = bj.TargetHolder,
									BackgroundTransparency = 1,
									Position = _uo(-1, -1),
									Size = _un(1, 2, 1, 2),
									BorderSizePixel = 0,
									ZIndex = 2,
								}
							)
							bj.BoxOutline = be(
								"UIStroke",
								{
									Parent = bj.BoxOutlineHolder,
									Thickness = 2.5,
									Color = _cn(0, 0, 0),
									Transparency = 0.25,
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bj.BoxInlineHolder = be(
								"Frame",
								{
									Parent = bj.TargetHolder,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _us(1, 1),
									BorderSizePixel = 0,
									ZIndex = 3,
								}
							)
							bj.BoxInline = be(
								"UIStroke",
								{
									Parent = bj.BoxInlineHolder,
									Thickness = 1.2,
									Color = _cn(1, 1, 1),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bj.BoxInlineGradient = be("UIGradient", { Parent = bj.BoxInline, Rotation = 90 })
							bj.BoxFill = be(
								"Frame",
								{
									Parent = bj.TargetHolder,
									Visible = _F,
									BackgroundColor3 = _cn(1, 1, 1),
									BackgroundTransparency = 0.5,
									Size = _us(1, 1),
									BorderSizePixel = 0,
									ZIndex = 1,
								}
							)
							bj.BoxFillGradient = be("UIGradient", { Parent = bj.BoxFill, Rotation = 90 })
							bj.BoxGlow = be(
								"ImageLabel",
								{
									Parent = bj.TargetHolder,
									Visible = _F,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0.5, 0.5),
									Position = _us(0.5, 0.5),
									Size = _un(1, 16, 1, 16),
									Image = "rbxassetid://5028857084",
									ScaleType = Enum.ScaleType.Slice,
									SliceCenter = Rect.new(24, 24, 276, 276),
									ZIndex = 0,
								}
							)
							bj.BoxGlowGradient = be("UIGradient", { Parent = bj.BoxGlow, Rotation = 90 })
							bj.CornerHolder = be(
								"Frame",
								{
									Parent = bj.TargetHolder,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _us(1, 1),
									BorderSizePixel = 0,
									ZIndex = 4,
								}
							)
							bj.CornerLines = {}
							for _, bk in _ip(bd) do
								local bl = be(
									"Frame",
									{
										Parent = bj.CornerHolder,
										AnchorPoint = _v2(bk.ax, bk.ay),
										Position = _us(bk.px, bk.py),
										Size = _uo(1, 1),
										BackgroundColor3 = _cn(1, 1, 1),
										BorderSizePixel = 0,
									}
								)
								be(
									"UIStroke",
									{ Parent = bl, Thickness = 1, Color = _cn(0, 0, 0), Transparency = 0.35 }
								)
								bj.CornerLines[bk.key] = { frame = bl, spec = bk }
							end
							bj.StaminaBarOutline = be(
								"Frame",
								{
									Parent = bj.LeftBarHolder,
									LayoutOrder = 1,
									Visible = _F,
									BackgroundColor3 = _cn(0, 0, 0),
									BackgroundTransparency = 0.25,
									Size = _un(0, 4, 1, 0),
									BorderSizePixel = 0,
								}
							)
							bj.StaminaBar = be(
								"Frame",
								{
									Parent = bj.StaminaBarOutline,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, 1, 1, -1),
									Size = _un(1, -2, 1, -2),
									BackgroundColor3 = _cn(1, 1, 1),
									BorderSizePixel = 0,
								}
							)
							bj.StaminaBarGradient = be("UIGradient", { Parent = bj.StaminaBar, Rotation = -90 })
							bj.HealthBarOutline = be(
								"Frame",
								{
									Parent = bj.LeftBarHolder,
									LayoutOrder = 2,
									Visible = _T,
									BackgroundColor3 = _cn(0, 0, 0),
									BackgroundTransparency = 0.25,
									Size = _un(0, 4, 1, 0),
									BorderSizePixel = 0,
								}
							)
							bj.HealthBar = be(
								"Frame",
								{
									Parent = bj.HealthBarOutline,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, 1, 1, -1),
									Size = _un(1, -2, 1, -2),
									BackgroundColor3 = _cn(1, 1, 1),
									BorderSizePixel = 0,
								}
							)
							bj.HealthBarGradient = be("UIGradient", { Parent = bj.HealthBar, Rotation = -90 })
							bj.HealthBarText = be(
								"TextLabel",
								{
									Parent = bj.HealthBarOutline,
									Visible = _F,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0.5),
									Position = _un(0, -3, 0, 0),
									Size = _uo(36, 12),
									FontFace = a3.EspFont,
									TextSize = 10,
									TextXAlignment = Enum.TextXAlignment.Right,
									TextColor3 = _cn(1, 1, 1),
									TextStrokeTransparency = 0.2,
									Text = "100",
								}
							)
							bj.NameLabel = be(
								"TextLabel",
								{
									Name = "NameLabel",
									Parent = bj.TopTextHolder,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 14),
									FontFace = a3.EspFont,
									TextSize = a3.Table.FontSize or 12,
									TextColor3 = _cn(1, 1, 1),
									TextStrokeTransparency = 0.2,
									Text = _ts(bh.DisplayName or ""),
								}
							)
							bj.DistLabel = be(
								"TextLabel",
								{
									Parent = bj.BottomTextHolder,
									LayoutOrder = 1,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 12),
									FontFace = a3.EspFont,
									TextSize = _mx(9, (a3.Table.FontSize or 12) - 1),
									TextColor3 = _cr(220, 230, 240),
									TextStrokeTransparency = 0.25,
									Text = "0m",
								}
							)
							bj.WeaponLabel = be(
								"TextLabel",
								{
									Parent = bj.BottomTextHolder,
									LayoutOrder = 2,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 12),
									FontFace = a3.EspFont,
									TextSize = _mx(9, (a3.Table.FontSize or 12) - 1),
									TextColor3 = _cr(255, 215, 130),
									TextStrokeTransparency = 0.25,
									Text = "",
								}
							)
							bj.FlagsLabel = be(
								"TextLabel",
								{
									Parent = bj.RightTextHolder,
									LayoutOrder = 1,
									Visible = _F,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									FontFace = a3.EspFont,
									TextSize = 10,
									TextXAlignment = Enum.TextXAlignment.Left,
									TextYAlignment = Enum.TextYAlignment.Top,
									TextColor3 = _cr(185, 220, 255),
									TextStrokeTransparency = 0.25,
									Text = "",
								}
							)
						end
					end
					do
						local ba = { { 1, 2 }, { 1, 3 }, { 1, 5 }, { 2, 4 }, { 2, 6 }, { 3, 4 }, { 3, 7 }, { 4, 8 }, {
							5,
							6,
						}, {
							5,
							7,
						}, {
							6,
							8,
						}, {
							7,
							8,
						} }
						local function bc(bd, be)
							local bf = nil
							local bh = 100
							if bd then
								local bi, bj = _pc(function()
									return bd:GetAttribute("Stamina")
								end)
								if bi and type(bj) == "number" then
									bf = bj
								end
								local bk, bl = _pc(function()
									return bd:GetAttribute("MaxStamina")
								end)
								if bk and type(bl) == "number" and bl > 0 then
									bh = bl
								end
							end
							if bf == nil and be then
								local bi, bj = _pc(function()
									return be:GetAttribute("Stamina")
								end)
								if bi and type(bj) == "number" then
									bf = bj
								end
								if bf == nil then
									local bk = a0.safeFindFirstChild(be, "Stamina", _T)
									if bk and (a0.safeIsA(bk, "NumberValue") or a0.safeIsA(bk, "IntValue")) then
										local bl, n = _pc(function()
											return bk.Value
										end)
										if bl and type(n) == "number" then
											bf = n
										end
									end
								end
							end
							return bf, bh
						end
						function a3:RemoveTarget(bd)
							local be = a3.Cache[bd]
							if not be then
								return
							end
							for _, bf in _pr(be.Conns or {}) do
								_pc(function()
									bf:Disconnect()
								end)
							end
							if type(be.Conns) == "table" then
								table.clear(be.Conns)
							end
							if be.Objects then
								if be.Objects.Highlight then
									_pc(function()
										be.Objects.Highlight:Destroy()
									end)
								end
								if be.Objects.TargetHolder then
									_pc(function()
										be.Objects.TargetHolder:Destroy()
									end)
								end
								a3.destroyDrawing3D(be.Objects)
								a3.destroyTracerLine(be.Objects)
								table.clear(be.Objects)
							end
							a3.Cache[bd] = nil
						end
						function a3:AddTarget(bd)
							if not bd then
								return
							end
							if bd == aZ and not a3.Table.ShowLocalPlayer then
								return
							end
							if a3.Cache[bd] then
								return
							end
							local be = {
								Player = bd,
								Objects = {},
								Conns = {},
								Character = nil,
								RootPart = nil,
								Humanoid = nil,
								Children = nil,
								Health = 100,
								MaxHealth = 100,
								Stamina = 100,
								MaxStamina = 100,
								HasStamina = _F,
								CurrentTool = nil,
								Alive = _F,
								DisplayName = bd.DisplayName or bd.Name or "Target",
								Static = bd.Static == _T,
								BoxModel = nil,
								Cfg = nil,
								WalkActive = _F,
								JumpActive = _F,
								FallingActive = _F,
								CustomGradTop = nil,
								CustomGradBot = nil,
							}
							local function bf(bh)
								if be.Conns.HealthChanged then
									_pc(function()
										be.Conns.HealthChanged:Disconnect()
									end)
									be.Conns.HealthChanged = nil
								end
								if be.Conns.MaxHealthChanged then
									_pc(function()
										be.Conns.MaxHealthChanged:Disconnect()
									end)
									be.Conns.MaxHealthChanged = nil
								end
								if not bh then
									be.Health = 0
									be.MaxHealth = 100
									be.Alive = _F
									return
								end
								local bi, hp = _pc(function()
									return bh.Health
								end)
								local bj, bk = _pc(function()
									return bh.MaxHealth
								end)
								be.Health = bi and _tn(hp) or 100
								be.MaxHealth = _mx(1, bj and _tn(bk) or 100)
								be.Alive = be.Health > 0
								_pc(function()
									be.Conns.HealthChanged = bh:GetPropertyChangedSignal("Health"):Connect(function()
										be.Health = bh.Health
										be.Alive = bh.Health > 0
									end)
									be.Conns.MaxHealthChanged = bh:GetPropertyChangedSignal("MaxHealth")
										:Connect(function()
											be.MaxHealth = _mx(1, bh.MaxHealth)
										end)
								end)
							end
							local function bh(bi)
								if be.Conns.StateChanged then
									_pc(function()
										be.Conns.StateChanged:Disconnect()
									end)
									be.Conns.StateChanged = nil
								end
								if not bi then
									be.WalkActive = _F
									be.JumpActive = _F
									be.FallingActive = _F
									return
								end
								local function bj(st)
									be.WalkActive = (
										st == Enum.HumanoidStateType.Running
										or st == Enum.HumanoidStateType.RunningNoPhysics
									)
									be.JumpActive = (st == Enum.HumanoidStateType.Jumping)
									be.FallingActive = (st == Enum.HumanoidStateType.Freefall)
								end
								local bk, bl = _pc(function()
									return bi:GetState()
								end)
								if bk and bl then
									bj(bl)
								end
								local bm, bn = _pc(function()
									return bi.StateChanged
								end)
								if bm and bn then
									be.Conns.StateChanged = a0.safeConnect(bn, function(_, bo)
										bj(bo)
									end)
								end
							end
							local function bi(bj)
								if be.Conns.ToolAdded then
									_pc(function()
										be.Conns.ToolAdded:Disconnect()
									end)
									be.Conns.ToolAdded = nil
								end
								if be.Conns.ToolRemoved then
									_pc(function()
										be.Conns.ToolRemoved:Disconnect()
									end)
									be.Conns.ToolRemoved = nil
								end
								be.CurrentTool = nil
								if not bj then
									return
								end
								local bk, bl = _pc(function()
									return be.Children or bj:GetChildren()
								end)
								if bk and type(bl) == "table" then
									for _, ch in _ip(bl) do
										if a0.safeIsA(ch, "Tool") then
											be.CurrentTool = ch.Name
											break
										end
									end
								end
								_pc(function()
									be.Conns.ToolAdded = bj.ChildAdded:Connect(function(ch)
										if a0.safeIsA(ch, "Tool") then
											be.CurrentTool = ch.Name
										end
									end)
									be.Conns.ToolRemoved = bj.ChildRemoved:Connect(function(ch)
										if a0.safeIsA(ch, "Tool") then
											local bm = a0.safeFindFirstChildOfClass(bj, "Tool")
											be.CurrentTool = bm and bm.Name or nil
										end
									end)
								end)
							end
							local function bj(bk)
								if be.Conns.ChildAdded then
									_pc(function()
										be.Conns.ChildAdded:Disconnect()
									end)
									be.Conns.ChildAdded = nil
								end
								if be.Conns.ChildRemoved then
									_pc(function()
										be.Conns.ChildRemoved:Disconnect()
									end)
									be.Conns.ChildRemoved = nil
								end
								if not bk then
									be.Children = nil
									return
								end
								_pc(function()
									be.Children = bk:GetChildren()
									be.Conns.ChildAdded = bk.ChildAdded:Connect(function()
										_pc(function()
											be.Children = bk:GetChildren()
										end)
									end)
									be.Conns.ChildRemoved = bk.ChildRemoved:Connect(function()
										_pc(function()
											be.Children = bk:GetChildren()
										end)
									end)
								end)
								bi(bk)
							end
							local function bk(bl)
								be.Character = bl
								be.RootPart = nil
								be.Humanoid = nil
								be.Children = nil
								if not bl then
									be.Alive = _F
									return
								end
								_tks(function()
									local bm = a0.safeFindFirstChild(bl, "HumanoidRootPart", _F)
									if not bm and type(bl.WaitForChild) == "function" then
										local bn, bo = _pc(bl.WaitForChild, bl, "HumanoidRootPart", 4)
										if bn then
											bm = bo
										end
									end
									local bn = a0.safeFindFirstChildOfClass(bl, "Humanoid")
									if not bn and type(bl.WaitForChild) == "function" then
										local bo, bq = _pc(bl.WaitForChild, bl, "Humanoid", 4)
										if bo then
											bn = bq
										end
									end
									if be.Character ~= bl then
										return
									end
									if not bm and a0.safeIsA(bl, "Model") then
										local bo, bq = _pc(function()
											return bl.PrimaryPart
										end)
										bm = (bo and bq) or a0.safeFindFirstChildOfClass(bl, "BasePart")
									elseif not bm and a0.safeIsA(bl, "BasePart") then
										bm = bl
									end
									be.RootPart = bm
									be.Humanoid = bn
									bj(bl)
									if bn then
										bf(bn)
										bh(bn)
									elseif be.Static then
										be.Health = 100
										be.MaxHealth = 100
										be.Alive = _T
									end
								end)
							end
							be.BindHealth = bf
							be.BindTool = bi
							be.BindChildren = bj
							be.BindFlags = bh
							be.OnCharacter = bk
							a3:InitEsp(be)
							a3.Cache[bd] = be
							local bl, bm = _pc(function()
								return bd.CharacterAdded
							end)
							if bl and bm then
								be.Conns.CharAdded = a0.safeConnect(bm, bk)
							end
							local bn = a0.getCharacter(bd)
							if bn then
								task.defer(bk, bn)
							end
						end
						function a3:AddCustomTarget(id, bd, be, bf, bh, bi)
							local bj = {
								Name = _ts(be or id),
								DisplayName = _ts(be or id),
								Character = bd,
								CharacterAdded = a0.createPseudoSignal(),
								Static = bh == _T,
								CustomId = id,
							}
							a3:AddTarget(bj)
							local bk = a3.Cache[bj]
							if bk then
								bk.DisplayName = _ts(be or id)
								bk.Cfg = bf
								bk.CustomGradTop = bi
								bk.CustomGradBot = bi
								bk.BoxModel = bd
							end
							return bj, bk
						end
						function a3:CalculateBox(bd)
							local be = a0.getCamera()
							if not be then
								return _F
							end
							local bf = bd.Character
							local bh = bd.RootPart
							if not bh or not bh.Parent then
								if _tf(bf) == "Instance" then
									if a0.safeIsA(bf, "Model") then
										local bi, bj = _pc(function()
											return bf.PrimaryPart
										end)
										bh = a0.safeFindFirstChild(bf, "HumanoidRootPart", _F)
											or (bi and bj)
											or a0.safeFindFirstChildOfClass(bf, "BasePart")
									elseif a0.safeIsA(bf, "BasePart") then
										bh = bf
									end
									bd.RootPart = bh
								end
							end
							if not bh or not bh.Parent then
								return _F
							end
							local bi = bh.Position
							local bj = (be.CFrame.Position - bi).Magnitude
							if bj > (a3.Table.Distance or 1500) then
								return _F
							end
							local bk = _vn(2, 3, 1.5)
							local bl = bh.CFrame
							if _tf(bf) == "Instance" and a0.safeIsA(bf, "Model") then
								local bm, cf, sz = _pc(bf.GetBoundingBox, bf)
								if bm and cf and sz then
									bl = cf
									bk =
										_vn(_mc(sz.X * 0.5, 1.1, 6), _mc(sz.Y * 0.5, 2.0, 7.5), _mc(sz.Z * 0.5, 1.0, 6))
								end
							elseif _tf(bf) == "Instance" and a0.safeIsA(bf, "BasePart") then
								local sz = bf.Size
								bk = _vn(_mx(0.6, sz.X * 0.5), _mx(0.6, sz.Y * 0.5), _mx(0.6, sz.Z * 0.5))
							end
							local bm, bn = math.huge, math.huge
							local bo, bq = -math.huge, -math.huge
							local bs = _F
							local bt = {}
							for ix = -1, 1, 2 do
								for iy = -1, 1, 2 do
									for iz = -1, 1, 2 do
										local bu = bl:PointToWorldSpace(_vn(bk.X * ix, bk.Y * iy, bk.Z * iz))
										local vp, bw = be:WorldToViewportPoint(bu)
										if vp.Z > 0 then
											bs = bs or bw
											if vp.X < bm then
												bm = vp.X
											end
											if vp.Y < bn then
												bn = vp.Y
											end
											if vp.X > bo then
												bo = vp.X
											end
											if vp.Y > bq then
												bq = vp.Y
											end
										end
										_tin(bt, { vp = vp, onScreen = bw })
									end
								end
							end
							if not bs or bm == math.huge then
								return _F
							end
							local w = _mx(4, _mf(bo - bm + 0.5))
							local h = _mx(6, _mf(bq - bn + 0.5))
							local x = _mf(bm + 0.5)
							local y = _mf(bn + 0.5)
							return _T, x, y, w, h, bj, bt
						end
						local function bd(be)
							local bf = be.Objects
							if bf and bf.TargetHolder and bf.TargetHolder.Visible then
								bf.TargetHolder.Visible = _F
							end
							if bf and bf.Highlight then
								bf.Highlight.Enabled = _F
							end
							if bf and bf.Lines3D then
								for _, ln in _ip(bf.Lines3D) do
									ln.Visible = _F
								end
							end
							if bf and bf.TracerLine then
								bf.TracerLine.Visible = _F
							end
						end
						local function be(bf, bh, x, y, w, h, bi, bj)
							local bk = bf.Objects
							local th = bk.TargetHolder
							if not th then
								return
							end
							th.Visible = _T
							if bf.LastX ~= x or bf.LastY ~= y then
								bf.LastX = x
								bf.LastY = y
								th.Position = _uo(x, y)
							end
							if bf.LastW ~= w or bf.LastH ~= h then
								bf.LastW = w
								bf.LastH = h
								th.Size = _uo(w, h)
							end
							local bl = bh.Boxes or a3.Table.Boxes
							local bm = bl.Enabled == _T
							local bn = bl.Type or "2D"
							local bo = bf.CustomGradTop or (bl.Gradients and bl.Gradients.Top) or _cn(1, 1, 1)
							local bq = bf.CustomGradBot or (bl.Gradients and bl.Gradients.Bot) or bo
							if bm and bn == "2D" then
								bk.BoxOutlineHolder.Visible = _T
								bk.BoxInlineHolder.Visible = _T
								bk.CornerHolder.Visible = _F
								a3.destroyDrawing3D(bk)
								if bf.LastGradTop ~= bo or bf.LastGradBot ~= bq then
									bf.LastGradTop = bo
									bf.LastGradBot = bq
									bk.BoxInlineGradient.Color = ColorSequence.new(bo, bq)
								end
								bk.BoxInlineGradient.Rotation = _tn(bl.Rotation) or 90
							elseif bm and bn == "Corner" then
								bk.BoxOutlineHolder.Visible = _F
								bk.BoxInlineHolder.Visible = _F
								bk.CornerHolder.Visible = _T
								a3.destroyDrawing3D(bk)
								local cw = _mx(3, _mf(w * 0.28))
								local ch = _mx(3, _mf(h * 0.28))
								for _, bs in _pr(bk.CornerLines) do
									bs.frame.BackgroundColor3 = bo
									if bs.spec.sx == 1 then
										bs.frame.Size = _uo(cw, 1)
									else
										bs.frame.Size = _uo(1, ch)
									end
								end
							elseif bm and bn == "3D" then
								bk.BoxOutlineHolder.Visible = _F
								bk.BoxInlineHolder.Visible = _F
								bk.CornerHolder.Visible = _F
								local bs = a3.ensureDrawing3D(bk)
								if bs and bj then
									for i, bt in _ip(ba) do
										local c1 = bj[bt[1]]
										local c2 = bj[bt[2]]
										local ln = bs[i]
										if c1 and c2 and c1.vp.Z > 0 and c2.vp.Z > 0 then
											ln.From = _v2(c1.vp.X, c1.vp.Y)
											ln.To = _v2(c2.vp.X, c2.vp.Y)
											ln.Color = bo
											ln.Visible = _T
										else
											ln.Visible = _F
										end
									end
								end
							else
								bk.BoxOutlineHolder.Visible = _F
								bk.BoxInlineHolder.Visible = _F
								bk.CornerHolder.Visible = _F
								a3.destroyDrawing3D(bk)
							end
							local bs = bl.Filled
							if bm and bs and bs.Enabled then
								bk.BoxFill.Visible = _T
								local bt = bs.Top or bo
								local bu = bs.Bot or bq
								local t1 = (bs.Transparency and bs.Transparency[1]) or 0.9
								local t2 = (bs.Transparency and bs.Transparency[2]) or 0.65
								if bf.LastFillTop ~= bt or bf.LastFillBot ~= bu then
									bf.LastFillTop = bt
									bf.LastFillBot = bu
									bk.BoxFillGradient.Color = ColorSequence.new(bt, bu)
								end
								if bf.LastFillT1 ~= t1 or bf.LastFillT2 ~= t2 then
									bf.LastFillT1 = t1
									bf.LastFillT2 = t2
									bk.BoxFillGradient.Transparency = NumberSequence.new(t1, t2)
								end
								bk.BoxFill.BackgroundTransparency = 0
							else
								bk.BoxFill.Visible = _F
							end
							local bt = bl["Box Glow"]
							if bm and bt and bt.Enabled then
								bk.BoxGlow.Visible = _T
								local bu = bt.Top or bo
								local bw = bt.Bot or bq
								local bx = (bt.Transparency and bt.Transparency[1]) or 0.75
								local by = (bt.Transparency and bt.Transparency[2]) or 0.75
								if bf.LastGlowTop ~= bu or bf.LastGlowBot ~= bw then
									bf.LastGlowTop = bu
									bf.LastGlowBot = bw
									bk.BoxGlowGradient.Color = ColorSequence.new(bu, bw)
								end
								if bf.LastGlowT1 ~= bx or bf.LastGlowT2 ~= by then
									bf.LastGlowT1 = bx
									bf.LastGlowT2 = by
									bk.BoxGlowGradient.Transparency = NumberSequence.new(bx, by)
								end
							else
								bk.BoxGlow.Visible = _F
							end
							local bu = bh.HealthBar or a3.Table.HealthBar
							if bu and bu.Enabled and not bf.Static then
								bk.HealthBarOutline.Visible = _T
								local bw = _mc((bf.Health or 0) / _mx(1, bf.MaxHealth or 100), 0, 1)
								if bf.LastRatio ~= bw then
									bf.LastRatio = bw
									bk.HealthBar.Size = _un(1, -2, bw, _mf(-2 * bw))
								end
								local bx = bu.Low or _cr(255, 70, 70)
								local by = bu.Mid or _cr(255, 210, 70)
								local bz = bu.High or _cr(70, 240, 120)
								if bf.LastHealthTop ~= bz or bf.LastHealthMid ~= by or bf.LastHealthBot ~= bx then
									bf.LastHealthTop = bz
									bf.LastHealthMid = by
									bf.LastHealthBot = bx
									bk.HealthBarGradient.Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, bx),
										ColorSequenceKeypoint.new(0.5, by),
										ColorSequenceKeypoint.new(1, bz),
									})
								end
								local bA = _mf(bf.Health or 0)
								if bu.ShowText and bw < 0.99 then
									bk.HealthBarText.Visible = _T
									if bf.LastHealthFloor ~= bA then
										bf.LastHealthFloor = bA
										bk.HealthBarText.Text = _ts(bA)
									end
									bk.HealthBarText.Position = _un(0, -3, 1 - bw, 0)
								else
									bk.HealthBarText.Visible = _F
								end
							else
								bk.HealthBarOutline.Visible = _F
							end
							local bw = bh.StaminaBar or a3.Table.StaminaBar
							if bw and bw.Enabled and not bf.Static then
								local bx, by = bc(_tf(bf.Player) == "Instance" and bf.Player or nil, bf.Character)
								if bx ~= nil then
									bk.StaminaBarOutline.Visible = _T
									local bz = _mc(bx / _mx(1, by), 0, 1)
									if bf.LastStamRatio ~= bz then
										bf.LastStamRatio = bz
										bk.StaminaBar.Size = _un(1, -2, bz, _mf(-2 * bz))
									end
									local bA = bw.Top or _cr(90, 200, 255)
									local bB = bw.Bot or _cr(45, 110, 210)
									if bf.LastStamTop ~= bA or bf.LastStamBot ~= bB then
										bf.LastStamTop = bA
										bf.LastStamBot = bB
										bk.StaminaBarGradient.Color = ColorSequence.new(bB, bA)
									end
								else
									bk.StaminaBarOutline.Visible = _F
								end
							else
								bk.StaminaBarOutline.Visible = _F
							end
							local bx = bh.Names or a3.Table.Names
							if bx and bx.Enabled then
								bk.NameLabel.Visible = _T
								local by = _ts(bf.DisplayName or (bf.Player and bf.Player.Name) or "")
								if bf.LastDisplayName ~= by then
									bf.LastDisplayName = by
									bk.NameLabel.Text = by
								end
								local bz = bf.CustomGradTop or bx.Color or bo
								if bf.LastNameColor ~= bz then
									bf.LastNameColor = bz
									bk.NameLabel.TextColor3 = bz
								end
							else
								bk.NameLabel.Visible = _F
							end
							local by = bh.DistanceText or a3.Table.DistanceText
							if by and by.Enabled then
								bk.DistLabel.Visible = _T
								local bz = _mf(bi)
								if bf.LastDist ~= bz then
									bf.LastDist = bz
									bk.DistLabel.Text = _ts(bz) .. "m"
								end
								local bA = by.Color or _cr(220, 230, 240)
								if bf.LastDistColor ~= bA then
									bf.LastDistColor = bA
									bk.DistLabel.TextColor3 = bA
								end
							else
								bk.DistLabel.Visible = _F
							end
							local bz = bh.Weapon or a3.Table.Weapon
							if bz and bz.Enabled and bf.CurrentTool and bf.CurrentTool ~= "" then
								bk.WeaponLabel.Visible = _T
								if bf.LastWeapon ~= bf.CurrentTool then
									bf.LastWeapon = bf.CurrentTool
									bk.WeaponLabel.Text = "[" .. _ts(bf.CurrentTool) .. "]"
								end
							else
								bk.WeaponLabel.Visible = _F
							end
							local bA = bh.Flags or a3.Table.Flags
							if bA and bA.Enabled and not bf.Static then
								local bB = {}
								if bf.JumpActive then
									_tin(bB, "JUMP")
								elseif bf.FallingActive then
									_tin(bB, "AIR")
								elseif bf.WalkActive then
									_tin(bB, "RUN")
								end
								if #bB > 0 then
									bk.FlagsLabel.Visible = _T
									local bC = _tcc(bB, "\n")
									if bf.LastFlagsText ~= bC then
										bf.LastFlagsText = bC
										bk.FlagsLabel.Text = bC
									end
								else
									bk.FlagsLabel.Visible = _F
								end
							else
								bk.FlagsLabel.Visible = _F
							end
							local bB = bh.Tracers or a3.Table.Tracers
							if bB and bB.Enabled then
								local ln = a3.ensureTracerLine(bk)
								if ln then
									local bC = a3.ViewportSize
									local bD = (bB.Origin == "Center") and (bC.Y * 0.5) or bC.Y
									ln.From = _v2(bC.X * 0.5, bD)
									ln.To = _v2(x + w * 0.5, y + h)
									ln.Color = bo
									ln.Thickness = _tn(bB.Thickness) or 1.4
									ln.Visible = _T
								end
							elseif bk.TracerLine then
								a3.destroyTracerLine(bk)
							end
							local bC = bh.Chams or a3.Table.Chams
							local bD = bf.Character
							if bC and bC.Enabled and _tf(bD) == "Instance" and bD.Parent then
								if not bk.Highlight or bk.Highlight.Parent ~= bD then
									if bk.Highlight then
										_pc(function()
											bk.Highlight:Destroy()
										end)
									end
									local hl = _iw("Highlight")
									hl.Name = "_KH_EspLibCham"
									hl.Adornee = bD
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.Parent = bD
									bk.Highlight = hl
									bf.LastChamsFill = nil
									bf.LastChamsOutline = nil
									bf.LastChamsT = nil
								end
								bk.Highlight.Enabled = _T
								local bE = bf.CustomGradTop or bC.FillColor or bo
								local bF = bf.CustomGradTop or bC.OutlineColor or bo
								local bG = _tn(bC.FillTransparency) or 0.55
								if bf.LastChamsFill ~= bE then
									bf.LastChamsFill = bE
									bk.Highlight.FillColor = bE
								end
								if bf.LastChamsOutline ~= bF then
									bf.LastChamsOutline = bF
									bk.Highlight.OutlineColor = bF
								end
								if bf.LastChamsT ~= bG then
									bf.LastChamsT = bG
									bk.Highlight.FillTransparency = bG
									bk.Highlight.OutlineTransparency = _tn(bC.OutlineTransparency) or 0.05
								end
							elseif bk.Highlight then
								_pc(function()
									bk.Highlight:Destroy()
								end)
								bk.Highlight = nil
							end
						end
						function a3:SyncFromFlags()
							local t = a3.Table
							t.Enabled = a0.getFlag("PlayerESPEnabled", _F) == _T
							t.ShowLocalPlayer = a0.getFlag("ShowLocalESP", _F) == _T
							t.NearestOnly = a0.getFlag("ESPNearestOnly", _F) == _T
							t.TargetOnly = a0.getFlag("ESPTargetOnly", _F) == _T
							t.TargetPlayer = _ts(a0.getFlag("ESPTargetPlayer", "") or "")
							t.Distance = _tn(a0.getFlag("ESPDist", 1500)) or 1500
							local bf = a0.getFlag("PlayerESPColor", _cr(0, 210, 255))
							if _tf(bf) ~= "Color3" then
								bf = _cr(0, 210, 255)
							end
							a0.setExecGlobal("_KH_" .. "PlayerESPColor", bf)
							local bh = a0.getFlag("BoxTopColor", bf)
							local bi = a0.getFlag("BoxBotColor", bf)
							t.Boxes.Enabled = a0.getFlag("ESPBoxes", _T) == _T
							t.Boxes.Type = _ts(a0.getFlag("BoxType", "2D") or "2D")
							t.Boxes.Gradients.Top = _tf(bh) == "Color3" and bh or bf
							t.Boxes.Gradients.Bot = _tf(bi) == "Color3" and bi or bf
							t.Boxes["Box Glow"].Enabled = a0.getFlag("ESPGlow", _F) == _T
							t.Boxes["Box Glow"].Top = t.Boxes.Gradients.Top
							t.Boxes["Box Glow"].Bot = t.Boxes.Gradients.Bot
							t.Boxes["Box Glow"].Transparency =
								{ _tn(a0.getFlag("GlowT1", 0.75)) or 0.75, _tn(a0.getFlag("GlowT2", 0.75)) or 0.75 }
							t.Boxes.Filled.Enabled = a0.getFlag("BoxFill", _F) == _T
							t.Boxes.Filled.Top = t.Boxes.Gradients.Top
							t.Boxes.Filled.Bot = t.Boxes.Gradients.Bot
							t.Names.Enabled = a0.getFlag("ESPShowName", _T) == _T
							t.Names.Color = bf
							t.HealthBar.Enabled = a0.getFlag("ESPShowHP", _T) == _T
							t.DistanceText.Enabled = a0.getFlag("ESPShowDist", _T) == _T
							t.Weapon.Enabled = a0.getFlag("ESPShowWeapon", _F) == _T
							t.StaminaBar.Enabled = a0.getFlag("ESPStaminaBar", _F) == _T
							t.Flags.Enabled = a0.getFlag("ESPShowFlags", _F) == _T
							t.Tracers.Enabled = a0.getFlag("ESPTracers", _F) == _T
							t.Tracers.Thickness = _tn(a0.getFlag("ESPTracerThickness", 1.4)) or 1.4
							local bj = a0.getFlag("ChamsColor", bf)
							t.Chams.Enabled = a0.getFlag("ESPChams", _T) == _T
							t.Chams.FillColor = _tf(bj) == "Color3" and bj or bf
							t.Chams.OutlineColor = bf
							t.Chams.FillTransparency = _tn(a0.getFlag("ChamsFillT", 0.55)) or 0.55
							a3.Whitelist = a0.parseWhitelistMap(a0.getFlag("ESPWhitelist", ""))
						end
						function a3:Update()
							a3:SyncFromFlags()
							a3.updateViewportCache()
							if not a3.Table.Enabled then
								for _, bf in _pr(a3.Cache) do
									bd(bf)
								end
								return
							end
							if aD.ESPRender and type(ax.clearConnection) == "function" then
								ax.clearConnection("ESPRender")
								if type(ax.cleanupESP) == "function" then
									_pc(ax.cleanupESP)
								end
							end
							a3.syncPlayerTargets()
							local bf = a0.getRoot()
							local bh = nil
							local bi = math.huge
							if a3.Table.NearestOnly and bf then
								for bj, bk in _pr(a3.Cache) do
									if _tf(bj) == "Instance" and a0.safeIsA(bj, "Player") and bj ~= aZ then
										local bl = _ts(bj.Name or ""):lower()
										if not a3.Whitelist[bl] and bk.RootPart and bk.RootPart.Parent and bk.Alive then
											local d = (bk.RootPart.Position - bf.Position).Magnitude
											if d < bi then
												bi = d
												bh = bj
											end
										end
									end
								end
							end
							for bj, bk in _pr(a3.Cache) do
								local bl = _tf(bj) == "Instance" and a0.safeIsA(bj, "Player")
								if bl and not bj.Parent then
									a3:RemoveTarget(bj)
								else
									local bm = bk.Cfg or a3.Table
									local bn = _F
									if bm.Enabled == _F then
										bn = _T
									elseif bl then
										local bo = _ts(bj.Name or ""):lower()
										local bq = _ts(bj.DisplayName or ""):lower()
										if bj == aZ and not a3.Table.ShowLocalPlayer then
											bn = _T
										elseif bj ~= aZ and (a3.Whitelist[bo] or a3.Whitelist[bq]) then
											bn = _T
										elseif
											a3.Table.TargetOnly
											and a3.Table.TargetPlayer ~= ""
											and a3.Table.TargetPlayer ~= "-- None --"
											and bj.Name ~= a3.Table.TargetPlayer
										then
											bn = _T
										elseif a3.Table.NearestOnly and bj ~= bh then
											bn = _T
										end
									end
									if not bn then
										for _, bo in _ip(a3.HidePredicates) do
											local bq, bs = _pc(bo, bj)
											if bq and bs == _T then
												bn = _T
												break
											end
										end
									end
									if bn or (not bk.Static and not bk.Alive) then
										bd(bk)
									else
										local bo, x, y, w, h, bq, bs = a3:CalculateBox(bk)
										if not bo then
											bd(bk)
										else
											be(bk, bm, x, y, w, h, bq, bs)
										end
									end
								end
							end
						end
						function a3:Unload()
							for bf in _pr(a3.Cache) do
								a3:RemoveTarget(bf)
							end
							for _, bf in _pr(a3.Connections) do
								_pc(function()
									bf:Disconnect()
								end)
							end
							table.clear(a3.Connections)
							for _, bf in _pr(a3.Threads) do
								_pc(function()
									bf:Disconnect()
								end)
							end
							table.clear(a3.Threads)
							if a3.Holder then
								_pc(function()
									a3.Holder:Destroy()
								end)
								a3.Holder = nil
							end
							table.clear(a3.Cache)
						end
						function a3.syncPlayerTargets()
							if not aK then
								return
							end
							local ok, bf = _pc(aK.GetPlayers, aK)
							if not ok or type(bf) ~= "table" then
								return
							end
							for _, bh in _ip(bf) do
								if bh ~= aZ or a3.Table.ShowLocalPlayer then
									if not a3.Cache[bh] then
										a3:AddTarget(bh)
									end
								elseif a3.Cache[bh] then
									a3:RemoveTarget(bh)
								end
							end
						end
						if aH then
							local bf = a0.getOrCreateGroupbox(aH, "Target ESP", "target")
							a0.addDropdownSafe(bf, "ESPTargetPlayer", {
								Text = "ESP Target",
								Description = "Only show ESP on this player",
								Values = a0.getPlayerListValues(_T),
								Default = "-- None --",
								Multi = _F,
								Callback = function(bh)
									aB.ESPTargetPlayer = type(bh) == "string" and bh or "-- None --"
								end,
							})
							a0.addButtonSafe(bf, {
								Text = "Refresh Players",
								Description = "Refreshes the ESP target player list",
								Callback = function()
									local bh = a0.getPlayerListValues(_T)
									local bi = a0.getControl("ESPTargetPlayer")
									if bi and type(bi.SetValues) == "function" then
										_pc(bi.SetValues, bi, bh)
									end
									a0.notify("ESP", "Player list refreshed (" .. _ts(#bh - 1) .. " others)", "Info", 2)
								end,
							})
							a0.addToggleSafe(bf, "ESPTargetOnly", {
								Text = "ESP Single Player",
								Description = "Only show ESP on the player picked above",
								Default = _F,
								Callback = function(bh)
									aB.ESPTargetOnly = bh
								end,
							})
							local bh = a0.getOrCreateGroupbox(aH, "ESP Style & Chams", "sparkles")
							a0.addToggleSafe(bh, "ESPBoxes", {
								Text = "Boxes",
								Description = "Draw bounding boxes around players",
								Default = _T,
								Callback = function(bi)
									aB.ESPBoxes = bi
								end,
							})
							a0.addDropdownSafe(bh, "BoxType", {
								Text = "Box Type",
								Description = "Choose box rendering style",
								Values = { "2D", "Corner", "3D" },
								Default = "2D",
								Callback = function(bi)
									aB.BoxType = type(bi) == "string" and bi or "2D"
									a3.Table.Boxes.Type = aB.BoxType
								end,
							})
							a0.addColorPickerSafe(bh, "BoxTopColor", {
								Text = "Box Top",
								Default = _cr(0, 210, 255),
								Callback = function(bi)
									if _tf(bi) == "Color3" then
										aB.BoxTopColor = bi
									end
								end,
							})
							a0.addColorPickerSafe(bh, "BoxBotColor", {
								Text = "Box Bottom",
								Default = _cr(0, 140, 255),
								Callback = function(bi)
									if _tf(bi) == "Color3" then
										aB.BoxBotColor = bi
									end
								end,
							})
							a0.addToggleSafe(bh, "BoxFill", {
								Text = "Box Fill",
								Description = "Gradient fill inside player boxes",
								Default = _F,
								Callback = function(bi)
									aB.BoxFill = bi
								end,
							})
							a0.addToggleSafe(bh, "ESPGlow", {
								Text = "Box Glow",
								Description = "Add a soft glow around player boxes",
								Default = _F,
								Callback = function(bi)
									aB.ESPGlow = bi
								end,
							})
							a0.addSliderSafe(bh, "GlowT1", {
								Text = "Glow Top Trans",
								Description = "How see-through the glow top is",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(bi)
									aB.GlowT1 = _tn(bi) or 0.75
								end,
							})
							a0.addSliderSafe(bh, "GlowT2", {
								Text = "Glow Bot Trans",
								Description = "How see-through the glow bottom is",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(bi)
									aB.GlowT2 = _tn(bi) or 0.75
								end,
							})
							a0.addColorPickerSafe(bh, "ChamsColor", {
								Text = "Chams Color",
								Default = _cr(0, 210, 255),
								Callback = function(bi)
									if _tf(bi) == "Color3" then
										aB.ChamsColor = bi
									end
								end,
							})
							a0.addSliderSafe(bh, "ChamsFillT", {
								Text = "Chams Fill Trans",
								Description = "How see-through chams are",
								Default = 0.55,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(bi)
									aB.ChamsFillT = _tn(bi) or 0.55
								end,
							})
							a0.addToggleSafe(bh, "ESPShowWeapon", {
								Text = "Show Equipped Tool",
								Description = "Shows active ball or tool on players",
								Default = _F,
								Callback = function(bi)
									aB.ESPShowWeapon = bi
								end,
							})
							a0.addToggleSafe(bh, "ESPStaminaBar", {
								Text = "Stamina Bar",
								Description = "Shows player stamina bar when available",
								Default = _F,
								Callback = function(bi)
									aB.ESPStaminaBar = bi
								end,
							})
							a0.addToggleSafe(bh, "ESPShowFlags", {
								Text = "Show Movement Flags",
								Description = "Displays RUN / JUMP / AIR state tags",
								Default = _F,
								Callback = function(bi)
									aB.ESPShowFlags = bi
								end,
							})
							a0.addToggleSafe(bh, "ESPTracers", {
								Text = "ESP Tracers",
								Description = "Draws lines from screen bottom to players",
								Default = _F,
								Callback = function(bi)
									aB.ESPTracers = bi
								end,
							})
							a0.addSliderSafe(bh, "ESPTracerThickness", {
								Text = "Tracer Thickness",
								Default = 1.4,
								Min = 0.5,
								Max = 5,
								Decimals = 1,
								Callback = function(bi)
									aB.ESPTracerThickness = _tn(bi) or 1.4
								end,
							})
							a0.addDropdownSafe(bh, "EspFont", {
								Text = "ESP Font",
								Description = "The font ESP text is written in",
								Values = {
									"GothamBold",
									"TahomaBold",
									"RobotoMono",
									"BuilderSans",
									"Montserrat",
									"Code",
									"JetBrainsMono",
									"Courier Prime",
									"Rajdhani",
									"Orbitron",
								},
								Default = "GothamBold",
								Callback = function(bi)
									if type(bi) == "string" then
										aB.EspFont = bi
										a3:SetFont(bi)
									end
								end,
							})
							a0.addSliderSafe(bh, "espFontSize", {
								Text = "ESP Font Size",
								Default = 12,
								Min = 9,
								Max = 20,
								Decimals = 0,
								Callback = function(bi)
									local sz = _tn(bi) or 12
									aB.espFontSize = sz
									a3:SetFontSize(sz)
								end,
							})
							a0.addToggleSafe(bh, "RH2EspHealthBar", {
								Text = "Health Bar",
								Default = _F,
								Callback = function(v)
									aB.ESPHealthBar = v == _T
								end,
							})
							a0.addToggleSafe(bh, "RH2EspShowLocal", {
								Text = "Show Local Player",
								Default = _F,
								Callback = function(v)
									aB.ShowLocalESP = v == _T
								end,
							})
							a0.addSliderSafe(bh, "RH2EspMaxDistance", {
								Text = "Max Distance",
								Default = 2500,
								Min = 100,
								Max = 10000,
								Decimals = 0,
								Callback = function(bi)
									aB.ESPMaxDistance = _tn(bi) or 2500
								end,
							})
							a0.addSliderSafe(bh, "RH2MoveSpeed", {
								Text = "Move Speed",
								Default = 16,
								Min = 16,
								Max = 250,
								Decimals = 0,
								Callback = function(bi)
									aB.MoveSpeed = _tn(bi) or 16
								end,
							})
						end
					end
					a4.BallEntries = {}
					a4.HoopEntries = {}
					a4.RangeRings = {}
					a4.LastScanAt = 0
					do
						local function ba(bc)
							for bd, be in _pr(bc) do
								if type(be) == "table" then
									if be.Billboard then
										_pc(function()
											be.Billboard:Destroy()
										end)
									end
									if be.Highlight then
										_pc(function()
											be.Highlight:Destroy()
										end)
									end
									if be.Tracer then
										_pc(function()
											be.Tracer.Visible = _F
											be.Tracer:Remove()
										end)
									end
								end
								bc[bd] = nil
							end
						end
						local function bc()
							for _, bd in _ip(a4.RangeRings) do
								if type(bd) == "table" and type(bd.Lines) == "table" then
									for _, ln in _ip(bd.Lines) do
										_pc(function()
											ln.Visible = _F
											ln:Remove()
										end)
									end
								end
							end
							table.clear(a4.RangeRings)
						end
						function a4.clearAll()
							ba(a4.BallEntries)
							ba(a4.HoopEntries)
							bc()
						end
						local function bd(be)
							if not a0.safeIsA(be, "BasePart") and not a0.safeIsA(be, "Model") then
								return _F
							end
							local n = _ts(be.Name or ""):lower()
							if
								n:find("basketball", 1, _T)
								or n == "ball"
								or n == "gameball"
								or n:find("courtball", 1, _T)
							then
								return _T
							end
							return _F
						end
						local function be(bf)
							if not a0.safeIsA(bf, "BasePart") and not a0.safeIsA(bf, "Model") then
								return _F
							end
							local n = _ts(bf.Name or ""):lower()
							if
								n == "rim"
								or n == "hoop"
								or n == "basket"
								or n:find("hooprim", 1, _T)
								or n:find("goalrim", 1, _T)
							then
								return _T
							end
							return _F
						end
						local function bf(bh)
							if a0.safeIsA(bh, "BasePart") then
								return bh
							end
							if a0.safeIsA(bh, "Model") then
								local bi, bj = _pc(function()
									return bh.PrimaryPart
								end)
								return (bi and bj) or a0.safeFindFirstChildOfClass(bh, "BasePart")
							end
							return nil
						end
						local function bh()
							local ws = a0.getWorkspace()
							if not ws then
								return
							end
							local bi, bj = _pc(ws.GetDescendants, ws)
							if not bi or type(bj) ~= "table" then
								return
							end
							local bk = a0.getFlag("BallESPEnabled", _F) == _T
							local bl = a0.getFlag("HoopESPEnabled", _F) == _T
							for _, bm in _ip(bj) do
								if bk and bd(bm) and not a4.BallEntries[bm] then
									local bn = bf(bm)
									if bn then
										a4.BallEntries[bm] = { Part = bn, Adornee = bm }
									end
								elseif bl and be(bm) and not a4.HoopEntries[bm] then
									local bn = bf(bm)
									if bn then
										a4.HoopEntries[bm] = { Part = bn, Adornee = bm }
									end
								end
							end
						end
						local function bi(bj, bk, bl, bm)
							local bn = bj.Part
							if not bn or not bn.Parent then
								return
							end
							if not bj.Billboard or not bj.Billboard.Parent then
								local bb = _iw("BillboardGui")
								bb.Name = "_ZHCourtMarker"
								bb.Size = _uo(170, 38)
								bb.StudsOffset = bm or _vn(0, 2.2, 0)
								bb.AlwaysOnTop = _T
								bb.Adornee = bn
								bb.Parent = a0.getGuiParent()
								local bo = _iw("TextLabel")
								bo.Size = _us(1, 1)
								bo.BackgroundTransparency = 1
								bo.Font = Enum.Font.GothamBold
								bo.TextSize = 12
								bo.TextStrokeTransparency = 0.25
								bo.TextColor3 = bl
								bo.Text = bk
								bo.Parent = bb
								bj.Billboard = bb
								bj.Label = bo
							else
								bj.Label.TextColor3 = bl
								bj.Label.Text = bk
							end
							if not bj.Highlight or not bj.Highlight.Parent then
								local hl = _iw("Highlight")
								hl.Name = "_ZHCourtHL"
								hl.Adornee = bj.Adornee
								hl.FillColor = bl
								hl.OutlineColor = bl
								hl.FillTransparency = 0.6
								hl.OutlineTransparency = 0.1
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Parent = bj.Adornee
								bj.Highlight = hl
							else
								bj.Highlight.FillColor = bl
								bj.Highlight.OutlineColor = bl
								bj.Highlight.Enabled = _T
							end
						end
						local function bj(bk)
							local bl = a0.getFlag("HoopRangeRings", _F) == _T
							if not bl then
								if #a4.RangeRings > 0 then
									bc()
								end
								return
							end
							local bm = a0.getExecGlobal("Drawing")
							if type(bm) ~= "table" or type(bm.new) ~= "function" then
								return
							end
							local bn = _tn(a0.getFlag("HoopRangeRadius", 23.75)) or 23.75
							local bo = a0.getFlag("HoopESPColor", _cr(90, 225, 160))
							if _tf(bo) ~= "Color3" then
								bo = _cr(90, 225, 160)
							end
							local bq = 24
							local bs = 0
							for bt, bu in _pr(a4.HoopEntries) do
								if bt.Parent and bu.Part and bu.Part.Parent then
									bs += 1
									if bs > 6 then
										break
									end
									local bw = a4.RangeRings[bs]
									if not bw then
										local bx = {}
										for i = 1, bq do
											local ok, ln = _pc(bm.new, "Line")
											if ok and ln then
												ln.Thickness = 1.4
												ln.Transparency = 0.7
												ln.Visible = _F
												bx[i] = ln
											end
										end
										bw = { Lines = bx }
										a4.RangeRings[bs] = bw
									end
									local bx = bu.Part.Position
									local by = bx.Y - 9.5
									local bz = a0.getRoot()
									if bz then
										by = bz.Position.Y - 2.8
									end
									for i = 1, bq do
										local ln = bw.Lines[i]
										if ln then
											local a1 = ((i - 1) / bq) * math.pi * 2
											local a2 = (i / bq) * math.pi * 2
											local p1 = _vn(bx.X + math.cos(a1) * bn, by, bx.Z + math.sin(a1) * bn)
											local p2 = _vn(bx.X + math.cos(a2) * bn, by, bx.Z + math.sin(a2) * bn)
											local v1, bA = bk:WorldToViewportPoint(p1)
											local v2, bB = bk:WorldToViewportPoint(p2)
											if v1.Z > 0 and v2.Z > 0 and (bA or bB) then
												ln.From = _v2(v1.X, v1.Y)
												ln.To = _v2(v2.X, v2.Y)
												ln.Color = bo
												ln.Visible = _T
											else
												ln.Visible = _F
											end
										end
									end
								end
							end
							for i = bs + 1, #a4.RangeRings do
								local bt = a4.RangeRings[i]
								if bt and bt.Lines then
									for _, ln in _ip(bt.Lines) do
										ln.Visible = _F
									end
								end
							end
						end
						function a4:StepRender()
							local bk = a0.getFlag("BallESPEnabled", _F) == _T
							local bl = a0.getFlag("HoopESPEnabled", _F) == _T
							local bm = a0.getFlag("HoopRangeRings", _F) == _T
							if not bk and not bl and not bm then
								if next(a4.BallEntries) or next(a4.HoopEntries) or #a4.RangeRings > 0 then
									a4.clearAll()
								end
								return
							end
							local bn = os.clock()
							if (bn - a4.LastScanAt) >= 0.75 then
								a4.LastScanAt = bn
								bh()
							end
							local bo = a0.getCamera()
							local bq = a0.getRoot()
							if bk then
								local bs = a0.getFlag("BallESPColor", _cr(255, 165, 45))
								if _tf(bs) ~= "Color3" then
									bs = _cr(255, 165, 45)
								end
								local bt = a0.getFlag("BallTracerEnabled", _F) == _T
								local bu = bt and a0.getExecGlobal("Drawing") or nil
								local bw = bo and bo.ViewportSize or _v2(1920, 1080)
								for bx, by in _pr(a4.BallEntries) do
									if not bx.Parent or not by.Part or not by.Part.Parent then
										ba({ [bx] = by })
										a4.BallEntries[bx] = nil
									else
										local bz = bq and (by.Part.Position - bq.Position).Magnitude or 0
										bi(by, _sf("BALL [%.0fm]", bz), bs, _vn(0, 1.8, 0))
										if bt and bo and type(bu) == "table" and type(bu.new) == "function" then
											if not by.Tracer then
												local bA, ln = _pc(bu.new, "Line")
												if bA and ln then
													ln.Thickness = 1.6
													ln.Transparency = 0.85
													by.Tracer = ln
												end
											end
											if by.Tracer then
												local vp, bA = bo:WorldToViewportPoint(by.Part.Position)
												if vp.Z > 0 and bA then
													by.Tracer.From = _v2(bw.X * 0.5, bw.Y)
													by.Tracer.To = _v2(vp.X, vp.Y)
													by.Tracer.Color = bs
													by.Tracer.Visible = _T
												else
													by.Tracer.Visible = _F
												end
											end
										elseif by.Tracer then
											by.Tracer.Visible = _F
										end
									end
								end
							elseif next(a4.BallEntries) then
								ba(a4.BallEntries)
							end
							if bl or bm then
								local bs = a0.getFlag("HoopESPColor", _cr(90, 225, 160))
								if _tf(bs) ~= "Color3" then
									bs = _cr(90, 225, 160)
								end
								for bt, bu in _pr(a4.HoopEntries) do
									if not bt.Parent or not bu.Part or not bu.Part.Parent then
										ba({ [bt] = bu })
										a4.HoopEntries[bt] = nil
									elseif bl then
										local bw = bq and (bu.Part.Position - bq.Position).Magnitude or 0
										bi(bu, _sf("RIM [%.0fm]", bw), bs, _vn(0, 2.4, 0))
									elseif bu.Billboard then
										_pc(function()
											bu.Billboard:Destroy()
										end)
										bu.Billboard = nil
										if bu.Highlight then
											_pc(function()
												bu.Highlight:Destroy()
											end)
											bu.Highlight = nil
										end
									end
								end
								if bo then
									bj(bo)
								end
							elseif next(a4.HoopEntries) then
								ba(a4.HoopEntries)
								bc()
							end
						end
						if aH then
							local bk = a0.getOrCreateGroupbox(aH, "Court & Ball ESP", "circle-dot")
							a0.addToggleSafe(bk, "BallESPEnabled", {
								Text = "Basketball ESP",
								Description = "Highlights the live basketball through players",
								Default = _F,
								Callback = function(bl)
									aB.BallESPEnabled = bl
									if not bl then
										ba(a4.BallEntries)
									end
								end,
							})
							a0.addToggleSafe(bk, "BallTracerEnabled", {
								Text = "Ball Tracer",
								Description = "Draws a line from screen bottom to the basketball",
								Default = _F,
								Callback = function(bl)
									aB.BallTracerEnabled = bl
								end,
							})
							a0.addColorPickerSafe(bk, "BallESPColor", {
								Text = "Ball ESP Color",
								Default = _cr(255, 165, 45),
								Callback = function(bl)
									if _tf(bl) == "Color3" then
										aB.BallESPColor = bl
									end
								end,
							})
							a0.addToggleSafe(bk, "HoopESPEnabled", {
								Text = "Hoop / Rim ESP",
								Description = "Marks hoops and shows distance to the rim",
								Default = _F,
								Callback = function(bl)
									aB.HoopESPEnabled = bl
									if not bl then
										ba(a4.HoopEntries)
									end
								end,
							})
							a0.addColorPickerSafe(bk, "HoopESPColor", {
								Text = "Hoop ESP Color",
								Default = _cr(90, 225, 160),
								Callback = function(bl)
									if _tf(bl) == "Color3" then
										aB.HoopESPColor = bl
									end
								end,
							})
							a0.addToggleSafe(bk, "HoopRangeRings", {
								Text = "3PT / Range Rings",
								Description = "Draws shooting range rings around detected rims",
								Default = _F,
								Callback = function(bl)
									aB.HoopRangeRings = bl
									if not bl then
										bc()
									end
								end,
							})
							a0.addSliderSafe(bk, "HoopRangeRadius", {
								Text = "Range Ring Radius",
								Default = 24,
								Min = 10,
								Max = 45,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(bl)
									aB.HoopRangeRadius = _tn(bl) or 24
								end,
							})
						end
					end
					a5.Yaw = 0
					a5.Pitch = 0
					a5.InitializedAngles = _F
					a5.SavedMouseBehavior = nil
					a5.SpectatingTarget = nil
					a5.SpectateConn = nil
					a5.CursorGui = nil
					a5.CursorDot = nil
					a5.CursorRing = nil
					a5.CrossGui = nil
					a5.CrossParts = nil
					do
						local function ba(bc)
							if not bc then
								return
							end
							local rx, ry, _ = bc.CFrame:ToEulerAnglesYXZ()
							a5.Pitch = rx
							a5.Yaw = ry
							a5.InitializedAngles = _T
						end
						local function bc()
							if a5.SpectateConn then
								_pc(function()
									a5.SpectateConn:Disconnect()
								end)
								a5.SpectateConn = nil
							end
							a5.SpectatingTarget = nil
							local bd = a0.getCamera()
							if bd then
								local be = a0.getHumanoid()
								if be then
									_pc(function()
										bd.CameraSubject = be
										bd.CameraType = Enum.CameraType.Custom
									end)
								end
							end
						end
						a5.stopSpectate = bc
						local function bd(be)
							local bf = _ts(be or "")
							if bf == "" or bf == "-- None --" or not aK then
								bc()
								return _F
							end
							local bh = a0.safeFindFirstChild(aK, bf, _F)
							if not bh then
								bc()
								a0.notify("Spectate", "Player is no longer in server", "Warning", 2)
								return _F
							end
							if a5.SpectatingTarget == bh then
								bc()
								a0.notify("Spectate", "Stopped spectating", "Info", 2)
								return _F
							end
							bc()
							a5.SpectatingTarget = bh
							local function bi(ch)
								if a5.SpectatingTarget ~= bh or not ch then
									return
								end
								local bj = a0.getCamera()
								local bk = a0.safeFindFirstChildOfClass(ch, "Humanoid")
								if not bk and type(ch.WaitForChild) == "function" then
									local bl, h = _pc(ch.WaitForChild, ch, "Humanoid", 4)
									if bl then
										bk = h
									end
								end
								if bj and bk then
									_pc(function()
										bj.CameraSubject = bk
										bj.CameraType = Enum.CameraType.Custom
									end)
								end
							end
							local bj = a0.getCharacter(bh)
							if bj then
								bi(bj)
							end
							local bk, bl = _pc(function()
								return bh.CharacterAdded
							end)
							if bk and bl then
								a5.SpectateConn = a0.safeConnect(bl, function(bm)
									_tkw(0.15)
									bi(bm)
								end)
							end
							a0.notify("Spectate", "Watching " .. bh.DisplayName, "Info", 2)
							return _T
						end
						a5.spectatePlayer = bd
						local function be()
							if a5.CursorGui then
								_pc(function()
									a5.CursorGui:Destroy()
								end)
								a5.CursorGui = nil
								a5.CursorDot = nil
								a5.CursorRing = nil
							end
							if aM then
								_pc(function()
									aM.MouseIconEnabled = _T
								end)
							end
						end
						local function bf()
							if a5.CursorGui and a5.CursorGui.Parent and a5.CursorDot then
								return
							end
							be()
							local bh = _iw("ScreenGui")
							bh.Name = "_KH_CustomCursor"
							bh.IgnoreGuiInset = _T
							bh.ResetOnSpawn = _F
							bh.DisplayOrder = 99995
							bh.Parent = a0.getGuiParent()
							local bi = _iw("Frame")
							bi.Name = "Dot"
							bi.AnchorPoint = _v2(0.5, 0.5)
							bi.BorderSizePixel = 0
							bi.BackgroundColor3 = _cr(0, 225, 255)
							bi.Parent = bh
							local c1 = _iw("UICorner")
							c1.CornerRadius = UDim.new(1, 0)
							c1.Parent = bi
							local bj = _iw("Frame")
							bj.Name = "Ring"
							bj.AnchorPoint = _v2(0.5, 0.5)
							bj.BackgroundTransparency = 1
							bj.BorderSizePixel = 0
							bj.Parent = bh
							local c2 = _iw("UICorner")
							c2.CornerRadius = UDim.new(1, 0)
							c2.Parent = bj
							local st = _iw("UIStroke")
							st.Thickness = 1.2
							st.Color = _cr(0, 225, 255)
							st.Parent = bj
							a5.CursorGui = bh
							a5.CursorDot = bi
							a5.CursorRing = bj
						end
						local function bh()
							if a5.CrossGui then
								_pc(function()
									a5.CrossGui:Destroy()
								end)
								a5.CrossGui = nil
								a5.CrossParts = nil
							end
						end
						local function bi()
							if a5.CrossGui and a5.CrossGui.Parent and a5.CrossParts then
								return a5.CrossParts
							end
							bh()
							local bj = _iw("ScreenGui")
							bj.Name = "_KH_CustomCrosshair"
							bj.IgnoreGuiInset = _T
							bj.ResetOnSpawn = _F
							bj.DisplayOrder = 99990
							bj.Parent = a0.getGuiParent()
							local bk = _iw("Frame")
							bk.AnchorPoint = _v2(0.5, 0.5)
							bk.Position = _us(0.5, 0.5)
							bk.Size = _uo(48, 48)
							bk.BackgroundTransparency = 1
							bk.Parent = bj
							local function bl(bm)
								local f = _iw("Frame")
								f.Name = bm
								f.BorderSizePixel = 0
								f.BackgroundColor3 = _cn(1, 1, 1)
								f.Parent = bk
								local st = _iw("UIStroke")
								st.Thickness = 1
								st.Color = _cn(0, 0, 0)
								st.Transparency = 0.25
								st.Parent = f
								return f
							end
							local bm = {
								Root = bk,
								Top = bl("Top"),
								Bottom = bl("Bottom"),
								Left = bl("Left"),
								Right = bl("Right"),
								Dot = bl("CenterDot"),
							}
							local bn = _iw("UICorner")
							bn.CornerRadius = UDim.new(1, 0)
							bn.Parent = bm.Dot
							a5.CrossGui = bj
							a5.CrossParts = bm
							return bm
						end
						local function bj(dt)
							local bk = a0.getCamera()
							local bl = a0.getFlag("FreeCam", _F) == _T
							if bl and bk then
								if not a5.InitializedAngles then
									ba(bk)
									if aC.CameraType == nil then
										aC.CameraType = bk.CameraType
										aC.CameraSubject = bk.CameraSubject
									end
									if a5.SavedMouseBehavior == nil and aM then
										_pc(function()
											a5.SavedMouseBehavior = aM.MouseBehavior
										end)
									end
								end
								if aD.FreeCam and type(ax.clearConnection) == "function" then
									ax.clearConnection("FreeCam")
								end
								bk.CameraType = Enum.CameraType.Scriptable
								local bm = _tn(a0.getFlag("FreeCamSens", 0.45)) or 0.45
								local bn = _tn(a0.getFlag("freeCamSpeed", 60)) or 60
								if aM then
									local bo = _F
									_pc(function()
										bo = aM:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
									end)
									if bo then
										_pc(function()
											aM.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
											local bq = aM:GetMouseDelta()
											a5.Yaw -= bq.X * bm * 0.008
											a5.Pitch = _mc(a5.Pitch - bq.Y * bm * 0.008, -1.52, 1.52)
										end)
									elseif a5.SavedMouseBehavior ~= nil then
										_pc(function()
											if aM.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition then
												aM.MouseBehavior = a5.SavedMouseBehavior
											end
										end)
									end
								end
								local bo = _CF.fromEulerAnglesYXZ(a5.Pitch, a5.Yaw, 0)
								local bq = (aC.FreeCamCFrame and aC.FreeCamCFrame.Position) or bk.CFrame.Position
								local bs = _V3.zero
								if aM then
									if aM:IsKeyDown(Enum.KeyCode.W) then
										bs += bo.LookVector
									end
									if aM:IsKeyDown(Enum.KeyCode.S) then
										bs -= bo.LookVector
									end
									if aM:IsKeyDown(Enum.KeyCode.D) then
										bs += bo.RightVector
									end
									if aM:IsKeyDown(Enum.KeyCode.A) then
										bs -= bo.RightVector
									end
									if aM:IsKeyDown(Enum.KeyCode.Space) or aM:IsKeyDown(Enum.KeyCode.E) then
										bs += _vn(0, 1, 0)
									end
									if aM:IsKeyDown(Enum.KeyCode.LeftControl) or aM:IsKeyDown(Enum.KeyCode.Q) then
										bs -= _vn(0, 1, 0)
									end
									if aM:IsKeyDown(Enum.KeyCode.LeftShift) then
										bn = bn * 2
									end
								end
								if bs.Magnitude > 0 then
									bq = bq + bs.Unit * bn * (dt or 0.016)
								end
								local bt = _cf(bq) * bo
								aC.FreeCamCFrame = bt
								bk.CFrame = bt
							elseif a5.InitializedAngles then
								a5.InitializedAngles = _F
								aC.FreeCamCFrame = nil
								if aM and a5.SavedMouseBehavior ~= nil then
									_pc(function()
										aM.MouseBehavior = a5.SavedMouseBehavior
									end)
									a5.SavedMouseBehavior = nil
								end
							end
							if a0.getFlag("FOVChanger", _F) == _T and bk then
								if aC.FOV == nil then
									aC.FOV = bk.FieldOfView
								end
								bk.FieldOfView = _tn(a0.getFlag("fovVal", 70)) or 70
							end
							if a0.getFlag("Force3rdPerson", _F) == _T and aZ then
								if aC.CameraMode == nil then
									_pc(function()
										aC.CameraMode = aZ.CameraMode
										aC.CameraMinZoom = aZ.CameraMinZoomDistance
									end)
								end
								_pc(function()
									aZ.CameraMode = Enum.CameraMode.Classic
									if aZ.CameraMinZoomDistance < 8 then
										aZ.CameraMinZoomDistance = 8
									end
								end)
							end
							if a0.getFlag("CustomCursor", _F) == _T and aM then
								bf()
								local bm, bn = _pc(aM.GetMouseLocation, aM)
								if bm and bn then
									local bo = _mc(_mf(_tn(a0.getFlag("CursorSize", 6)) or 6), 2, 20)
									local bq = _mc(_mf(_tn(a0.getFlag("CursorRingSize", 14)) or 14), 0, 32)
									local bs = a0.getFlag("CursorFilled", _T) == _T
									a5.CursorDot.Position = _uo(bn.X, bn.Y)
									a5.CursorDot.Size = _uo(bo, bo)
									a5.CursorDot.BackgroundTransparency = bs and 0 or 0.75
									if bq > 0 then
										a5.CursorRing.Visible = _T
										a5.CursorRing.Position = _uo(bn.X, bn.Y)
										a5.CursorRing.Size = _uo(bq, bq)
									else
										a5.CursorRing.Visible = _F
									end
									_pc(function()
										aM.MouseIconEnabled = _F
									end)
								end
							elseif a5.CursorGui then
								be()
							end
							if a0.getFlag("CustomCrosshair", _F) == _T then
								local bm = bi()
								local sz = _mc(_mf(_tn(a0.getFlag("CrosshairSize", 8)) or 8), 2, 24)
								local bn = _mc(_mf(_tn(a0.getFlag("CrosshairGap", 4)) or 4), 0, 20)
								local bo = _mc(_mf(_tn(a0.getFlag("CrosshairThickness", 2)) or 2), 1, 6)
								local bq = a0.getFlag("CrosshairColor", _cr(0, 225, 255))
								if _tf(bq) ~= "Color3" then
									bq = _cr(0, 225, 255)
								end
								bm.Top.BackgroundColor3 = bq
								bm.Bottom.BackgroundColor3 = bq
								bm.Left.BackgroundColor3 = bq
								bm.Right.BackgroundColor3 = bq
								bm.Dot.BackgroundColor3 = bq
								bm.Top.AnchorPoint = _v2(0.5, 1)
								bm.Top.Position = _un(0.5, 0, 0.5, -bn)
								bm.Top.Size = _uo(bo, sz)
								bm.Bottom.AnchorPoint = _v2(0.5, 0)
								bm.Bottom.Position = _un(0.5, 0, 0.5, bn)
								bm.Bottom.Size = _uo(bo, sz)
								bm.Left.AnchorPoint = _v2(1, 0.5)
								bm.Left.Position = _un(0.5, -bn, 0.5, 0)
								bm.Left.Size = _uo(sz, bo)
								bm.Right.AnchorPoint = _v2(0, 0.5)
								bm.Right.Position = _un(0.5, bn, 0.5, 0)
								bm.Right.Size = _uo(sz, bo)
								bm.Dot.AnchorPoint = _v2(0.5, 0.5)
								bm.Dot.Position = _us(0.5, 0.5)
								bm.Dot.Size = _uo(_mx(2, bo), _mx(2, bo))
							elseif a5.CrossGui then
								bh()
							end
						end
						a5.step = bj
						function a5.restoreAll()
							a5.InitializedAngles = _F
							aC.FreeCamCFrame = nil
							bc()
							be()
							bh()
							local bk = a0.getCamera()
							if bk then
								if aC.FOV ~= nil then
									_pc(function()
										bk.FieldOfView = aC.FOV
									end)
								end
								if aC.CameraType ~= nil then
									_pc(function()
										bk.CameraType = aC.CameraType
									end)
								end
								if aC.CameraSubject ~= nil then
									_pc(function()
										bk.CameraSubject = aC.CameraSubject
									end)
								end
							end
							if aZ then
								if aC.CameraMode ~= nil then
									_pc(function()
										aZ.CameraMode = aC.CameraMode
									end)
								end
								if aC.CameraMinZoom ~= nil then
									_pc(function()
										aZ.CameraMinZoomDistance = aC.CameraMinZoom
									end)
								end
							end
							if aM and a5.SavedMouseBehavior ~= nil then
								_pc(function()
									aM.MouseBehavior = a5.SavedMouseBehavior
								end)
								a5.SavedMouseBehavior = nil
							end
						end
						if aG then
							local bk = a0.getOrCreateGroupbox(aG, "Camera", "camera")
							a0.addSliderSafe(bk, "FreeCamSens", {
								Text = "Look Sensitivity",
								Description = "Mouse look sensitivity while Free Cam is active (hold RMB)",
								Default = 0.45,
								Min = 0.1,
								Max = 5,
								Decimals = 2,
								Callback = function(bl)
									aB.FreeCamSens = _tn(bl) or 0.45
								end,
							})
							local bl = a0.getOrCreateGroupbox(aG, "Spectate & Reticle", "eye")
							a0.addDropdownSafe(bl, "SpectatePlayers", {
								Text = "Spectate Player",
								Description = "Watch the game from another player's camera",
								Values = a0.getPlayerListValues(_T),
								Default = "-- None --",
								Multi = _F,
								Callback = function(bm)
									aB.SpectatePlayers = type(bm) == "string" and bm or "-- None --"
								end,
							})
							a0.addButtonSafe(bl, {
								Text = "Spectate / Stop",
								Description = "Starts spectating the selected player, or returns to yours",
								Callback = function()
									bd(a0.getFlag("SpectatePlayers", "-- None --"))
								end,
							})
							a0.addButtonSafe(bl, {
								Text = "Refresh Spectate List",
								Description = "Updates the player list for spectating",
								Callback = function()
									local bm = a0.getPlayerListValues(_T)
									local bn = a0.getControl("SpectatePlayers")
									if bn and type(bn.SetValues) == "function" then
										_pc(bn.SetValues, bn, bm)
									end
									a0.notify("Spectate", "Refreshed player list", "Info", 2)
								end,
							})
							a0.addToggleSafe(bl, "CustomCursor", {
								Text = "Dot Cursor",
								Description = "Use a custom dot cursor instead of the default icon",
								Default = _F,
								Callback = function(bm)
									aB.CustomCursor = bm
									if not bm then
										be()
									end
								end,
							})
							a0.addToggleSafe(bl, "CursorFilled", {
								Text = "Cursor Dot Filled",
								Description = "Solid fill inside the dot cursor",
								Default = _T,
								Callback = function(bm)
									aB.CursorFilled = bm
								end,
							})
							a0.addSliderSafe(bl, "CursorSize", {
								Text = "Cursor Size",
								Default = 6,
								Min = 2,
								Max = 20,
								Decimals = 0,
								Callback = function(bm)
									aB.CursorSize = _tn(bm) or 6
								end,
							})
							a0.addSliderSafe(bl, "CursorRingSize", {
								Text = "Cursor Ring Size",
								Default = 14,
								Min = 0,
								Max = 30,
								Decimals = 0,
								Callback = function(bm)
									aB.CursorRingSize = _tn(bm) or 14
								end,
							})
							a0.addToggleSafe(bl, "CustomCrosshair", {
								Text = "Crosshair",
								Description = "Show a centered crosshair on your screen",
								Default = _F,
								Callback = function(bm)
									aB.CustomCrosshair = bm
									if not bm then
										bh()
									end
								end,
							})
							a0.addColorPickerSafe(bl, "CrosshairColor", {
								Text = "Crosshair Color",
								Default = _cr(0, 225, 255),
								Callback = function(bm)
									if _tf(bm) == "Color3" then
										aB.CrosshairColor = bm
									end
								end,
							})
							a0.addSliderSafe(bl, "CrosshairSize", {
								Text = "Crosshair Length",
								Default = 8,
								Min = 2,
								Max = 24,
								Decimals = 0,
								Callback = function(bm)
									aB.CrosshairSize = _tn(bm) or 8
								end,
							})
							a0.addSliderSafe(bl, "CrosshairGap", {
								Text = "Crosshair Gap",
								Default = 4,
								Min = 0,
								Max = 20,
								Decimals = 0,
								Callback = function(bm)
									aB.CrosshairGap = _tn(bm) or 4
								end,
							})
							a0.addSliderSafe(bl, "CrosshairThickness", {
								Text = "Crosshair Thickness",
								Default = 2,
								Min = 1,
								Max = 6,
								Decimals = 0,
								Callback = function(bm)
									aB.CrosshairThickness = _tn(bm) or 2
								end,
							})
						end
					end
					a6.SavedLighting = {}
					a6.SavedAtmosphere = nil
					a6.SavedPostEffects = {}
					a6.DisabledParticles = {}
					a6.WeatherGui = nil
					a6.WeatherDrops = {}
					do
						local function ba()
							if not aO then
								return
							end
							if a6.SavedLighting.Brightness == nil then
								_pc(function()
									a6.SavedLighting.Brightness = aO.Brightness
									a6.SavedLighting.ClockTime = aO.ClockTime
									a6.SavedLighting.GlobalShadows = aO.GlobalShadows
									a6.SavedLighting.FogStart = aO.FogStart
									a6.SavedLighting.FogEnd = aO.FogEnd
									a6.SavedLighting.Ambient = aO.Ambient
									a6.SavedLighting.OutdoorAmbient = aO.OutdoorAmbient
								end)
							end
							local bc = a0.safeFindFirstChildOfClass(aO, "Atmosphere")
							if bc and not a6.SavedAtmosphere then
								_pc(function()
									a6.SavedAtmosphere = {
										Instance = bc,
										Density = bc.Density,
										Offset = bc.Offset,
										Haze = bc.Haze,
										Glare = bc.Glare,
									}
								end)
							end
						end
						local function bc(bd)
							if not aO then
								return
							end
							ba()
							local be = a0.safeFindFirstChildOfClass(aO, "Atmosphere")
							if bd then
								if aO.FogEnd < 100000000 then
									_pc(function()
										aO.FogStart = 1e9
										aO.FogEnd = 1e9
									end)
								end
								if be then
									_pc(function()
										be.Density = 0
										be.Offset = 0
										be.Haze = 0
										be.Glare = 0
									end)
								end
							else
								if not a0.getFlag("NoFog", _F) and a6.SavedLighting.FogStart ~= nil then
									_pc(function()
										aO.FogStart = a6.SavedLighting.FogStart
										aO.FogEnd = a6.SavedLighting.FogEnd
									end)
								end
								local bf = a6.SavedAtmosphere
								if bf and bf.Instance and bf.Instance.Parent then
									_pc(function()
										bf.Instance.Density = bf.Density
										bf.Instance.Offset = bf.Offset
										bf.Instance.Haze = bf.Haze
										bf.Instance.Glare = bf.Glare
									end)
								end
							end
						end
						local function bd(be)
							ba()
							if be then
								if aO then
									_pc(function()
										aO.GlobalShadows = _F
										aO.Brightness = _mx(aO.Brightness, 2)
									end)
									local bf, bh = _pc(aO.GetChildren, aO)
									if bf and type(bh) == "table" then
										for _, bi in _ip(bh) do
											if
												a0.safeIsA(bi, "PostEffect")
												or a0.safeIsA(bi, "BloomEffect")
												or a0.safeIsA(bi, "BlurEffect")
												or a0.safeIsA(bi, "DepthOfFieldEffect")
												or a0.safeIsA(bi, "SunRaysEffect")
											then
												if a6.SavedPostEffects[bi] == nil then
													local bj, bk = _pc(function()
														return bi.Enabled
													end)
													if bj then
														a6.SavedPostEffects[bi] = bk
													end
												end
												_pc(function()
													bi.Enabled = _F
												end)
											end
										end
									end
								end
								local ws = a0.getWorkspace()
								if ws then
									local bf, bh = _pc(ws.GetDescendants, ws)
									if bf and type(bh) == "table" then
										for _, bi in _ip(bh) do
											if
												a0.safeIsA(bi, "ParticleEmitter")
												or a0.safeIsA(bi, "Trail")
												or a0.safeIsA(bi, "Beam")
												or a0.safeIsA(bi, "Smoke")
												or a0.safeIsA(bi, "Fire")
												or a0.safeIsA(bi, "Sparkles")
											then
												if a6.DisabledParticles[bi] == nil then
													local bj, bk = _pc(function()
														return bi.Enabled
													end)
													if bj then
														a6.DisabledParticles[bi] = bk
													end
												end
												_pc(function()
													bi.Enabled = _F
												end)
											end
										end
									end
								end
							else
								if
									aO
									and a6.SavedLighting.GlobalShadows ~= nil
									and not a0.getFlag("FullBright", _F)
								then
									_pc(function()
										aO.GlobalShadows = a6.SavedLighting.GlobalShadows
										aO.Brightness = a6.SavedLighting.Brightness
									end)
								end
								for bf, bh in _pr(a6.SavedPostEffects) do
									if bf and bf.Parent then
										_pc(function()
											bf.Enabled = bh
										end)
									end
								end
								table.clear(a6.SavedPostEffects)
								for bf, bh in _pr(a6.DisabledParticles) do
									if bf and bf.Parent then
										_pc(function()
											bf.Enabled = bh
										end)
									end
								end
								table.clear(a6.DisabledParticles)
							end
						end
						a6.applyFPSBoost = bd
						local function be()
							if a6.WeatherGui then
								_pc(function()
									a6.WeatherGui:Destroy()
								end)
								a6.WeatherGui = nil
							end
							table.clear(a6.WeatherDrops)
						end
						local function bf()
							if a6.WeatherGui and a6.WeatherGui.Parent then
								return
							end
							local bh = _iw("ScreenGui")
							bh.Name = "_KH_WeatherLayer"
							bh.IgnoreGuiInset = _T
							bh.ResetOnSpawn = _F
							bh.DisplayOrder = 100
							bh.Parent = a0.getGuiParent()
							a6.WeatherGui = bh
						end
						local function bh(dt)
							local bi = a0.getFlag("WeatherEnabled", _F) == _T
							if not bi then
								if a6.WeatherGui then
									be()
								end
								return
							end
							bf()
							local bj = _ts(a0.getFlag("WeatherKind", "Snow") or "Snow")
							local bk = _mc(_mf(_tn(a0.getFlag("WeatherAmount", 36)) or 36), 8, 90)
							local bl = _mc(_tn(a0.getFlag("WeatherSize", 4)) or 4, 2, 12)
							local bm = 0
							while #a6.WeatherDrops < bk and bm < 100 do
								bm += 1
								local bn = _iw("Frame")
								bn.BorderSizePixel = 0
								bn.BackgroundColor3 = (bj == "Rain") and _cr(165, 210, 255)
									or (bj == "Embers" and _cr(255, 145, 70) or _cr(240, 246, 255))
								bn.BackgroundTransparency = (bj == "Rain") and 0.35 or 0.25
								bn.Parent = a6.WeatherGui
								local bo = _iw("UICorner")
								bo.CornerRadius = UDim.new(bj == "Rain" and 0 or 1, 0)
								bo.Parent = bn
								_tin(
									a6.WeatherDrops,
									{
										frame = bn,
										x = math.random(),
										y = math.random(),
										spd = 0.22 + math.random() * 0.45,
										drift = (math.random() - 0.5) * 0.08,
									}
								)
							end
							local bn = 0
							while #a6.WeatherDrops > bk and bn < 100 do
								bn += 1
								local bo = _trm(a6.WeatherDrops)
								if bo and bo.frame then
									_pc(function()
										bo.frame:Destroy()
									end)
								end
							end
							local bo = _mn(dt or 0.016, 0.05)
							for _, d in _ip(a6.WeatherDrops) do
								if bj == "Rain" then
									d.y = d.y + d.spd * 2.4 * bo
									d.x = d.x + 0.06 * bo
									d.frame.Size = _uo(_mx(1, _mf(bl * 0.4)), bl * 3)
									d.frame.BackgroundColor3 = _cr(165, 210, 255)
								elseif bj == "Embers" then
									d.y = d.y - d.spd * 0.75 * bo
									d.x = d.x + d.drift * bo
									d.frame.Size = _uo(bl, bl)
									d.frame.BackgroundColor3 = _cr(255, 145, 70)
								else
									d.y = d.y + d.spd * 0.65 * bo
									d.x = d.x + d.drift * bo
									d.frame.Size = _uo(bl, bl)
									d.frame.BackgroundColor3 = _cr(240, 246, 255)
								end
								if d.y > 1.05 then
									d.y = -0.05
									d.x = math.random()
								elseif d.y < -0.05 then
									d.y = 1.05
									d.x = math.random()
								end
								if d.x > 1.02 then
									d.x = -0.02
								elseif d.x < -0.02 then
									d.x = 1.02
								end
								d.frame.Position = _us(d.x, d.y)
							end
						end
						local function bi(dt)
							if aO then
								if a0.getFlag("NoAtmosphere", _F) == _T then
									bc(_T)
								end
								if a0.getFlag("CustomAmbient", _F) == _T then
									ba()
									local bj = a0.getFlag("WorldAmbient", _cr(160, 160, 160))
									if _tf(bj) == "Color3" then
										_pc(function()
											aO.Ambient = bj
											aO.OutdoorAmbient = bj
										end)
									end
								end
								if a0.getFlag("TimeOfDayEnabled", _F) == _T and not a0.getFlag("FullBright", _F) then
									ba()
									local bj = _tn(a0.getFlag("TimeOfDay", 14)) or 14
									_pc(function()
										aO.ClockTime = bj
									end)
								end
							end
							bh(dt)
						end
						a6.step = bi
						function a6.restoreAll()
							be()
							bd(_F)
							bc(_F)
							if aO then
								for bj, bk in _pr(a6.SavedLighting) do
									_pc(function()
										aO[bj] = bk
									end)
								end
							end
						end
						if aG then
							local bj = a0.getOrCreateGroupbox(aG, "Lighting", "sun")
							a0.addToggleSafe(bj, "NoAtmosphere", {
								Text = "No Atmosphere",
								Description = "Removes atmospheric haze, glare and density",
								Default = _F,
								Callback = function(bk)
									aB.NoAtmosphere = bk
									bc(bk)
								end,
							})
							a0.addToggleSafe(bj, "CustomAmbient", {
								Text = "Custom Ambient",
								Description = "Overrides court ambient lighting color",
								Default = _F,
								Callback = function(bk)
									aB.CustomAmbient = bk
									ba()
									if not bk and aO and not a0.getFlag("FullBright", _F) then
										if a6.SavedLighting.Ambient ~= nil then
											_pc(function()
												aO.Ambient = a6.SavedLighting.Ambient
												aO.OutdoorAmbient = a6.SavedLighting.OutdoorAmbient
											end)
										end
									end
								end,
							})
							a0.addColorPickerSafe(bj, "WorldAmbient", {
								Text = "World Ambient Color",
								Default = _cr(160, 160, 160),
								Callback = function(bk)
									if _tf(bk) == "Color3" then
										aB.WorldAmbient = bk
									end
								end,
							})
							a0.addToggleSafe(bj, "TimeOfDayEnabled", {
								Text = "Custom Clock Time",
								Default = _F,
								Callback = function(bk)
									aB.TimeOfDayEnabled = bk
									ba()
									if
										not bk
										and aO
										and a6.SavedLighting.ClockTime ~= nil
										and not a0.getFlag("FullBright", _F)
									then
										_pc(function()
											aO.ClockTime = a6.SavedLighting.ClockTime
										end)
									end
								end,
							})
							a0.addSliderSafe(bj, "TimeOfDay", {
								Text = "Clock Time",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(bk)
									aB.TimeOfDay = _tn(bk) or 14
								end,
							})
							a0.addToggleSafe(bj, "FPSBoost", {
								Text = "FPS Boost",
								Description = "Disables heavy post-effects, shadows and court particles",
								Default = _F,
								Callback = function(bk)
									aB.FPSBoost = bk
									bd(bk)
								end,
							})
							local bk = a0.getOrCreateGroupbox(aG, "Weather Visuals", "cloud")
							a0.addToggleSafe(bk, "WeatherEnabled", {
								Text = "Weather Overlay",
								Description = "Renders lightweight client weather particles",
								Default = _F,
								Callback = function(bl)
									aB.WeatherEnabled = bl
									if not bl then
										be()
									end
								end,
							})
							a0.addDropdownSafe(bk, "WeatherKind", {
								Text = "Weather Kind",
								Values = { "Snow", "Rain", "Embers" },
								Default = "Snow",
								Callback = function(bl)
									if type(bl) == "string" then
										aB.WeatherKind = bl
									end
								end,
							})
							a0.addSliderSafe(bk, "WeatherAmount", {
								Text = "Weather Amount",
								Default = 36,
								Min = 8,
								Max = 90,
								Decimals = 0,
								Callback = function(bl)
									aB.WeatherAmount = _tn(bl) or 36
								end,
							})
							a0.addSliderSafe(bk, "WeatherSize", {
								Text = "Weather Size",
								Default = 4,
								Min = 2,
								Max = 12,
								Decimals = 0,
								Callback = function(bl)
									aB.WeatherSize = _tn(bl) or 4
								end,
							})
						end
					end
					a7.PerfGui = nil
					a7.PerfLabel = nil
					a7.TickerGui = nil
					a7.TickerLabel = nil
					a7.LastPerfAt = 0
					a7.LastTickerAt = 0
					a7.CurrentFPS = 60
					a7.MinFPS = 999
					a7.MaxFPS = 0
					a7.StartedClock = os.clock()
					do
						local function ba()
							if a7.PerfGui then
								_pc(function()
									a7.PerfGui:Destroy()
								end)
								a7.PerfGui = nil
								a7.PerfLabel = nil
							end
						end
						local function bc()
							if a7.PerfGui and a7.PerfGui.Parent and a7.PerfLabel then
								return a7.PerfLabel
							end
							ba()
							local bd = _iw("ScreenGui")
							bd.Name = "_ZeroPerfHud"
							bd.IgnoreGuiInset = _T
							bd.ResetOnSpawn = _F
							bd.DisplayOrder = 99980
							bd.Parent = a0.getGuiParent()
							local be = _iw("Frame")
							be.AnchorPoint = _v2(0.5, 0)
							be.Position = _un(0.5, 0, 0, 12)
							be.AutomaticSize = Enum.AutomaticSize.X
							be.Size = _uo(0, 26)
							be.BackgroundColor3 = _cr(16, 16, 20)
							be.BackgroundTransparency = 0.14
							be.BorderSizePixel = 0
							be.Parent = bd
							local bf = _iw("UIPadding")
							bf.PaddingLeft = UDim.new(0, 10)
							bf.PaddingRight = UDim.new(0, 10)
							bf.Parent = be
							local bh = _iw("UICorner")
							bh.CornerRadius = UDim.new(0, 6)
							bh.Parent = be
							local bi = _iw("UIStroke")
							bi.Thickness = 1
							bi.Color = _cr(48, 52, 64)
							bi.Parent = be
							local bj = _iw("TextLabel")
							bj.AutomaticSize = Enum.AutomaticSize.X
							bj.Size = _us(0, 1)
							bj.BackgroundTransparency = 1
							bj.Font = Enum.Font.GothamMedium
							bj.TextSize = 12
							bj.TextColor3 = _cr(238, 240, 245)
							bj.Text = "RH2: The Journey  |  60 fps"
							bj.Parent = be
							a7.PerfGui = bd
							a7.PerfLabel = bj
							return bj
						end
						local function bd()
							if a7.TickerGui then
								_pc(function()
									a7.TickerGui:Destroy()
								end)
								a7.TickerGui = nil
								a7.TickerLabel = nil
							end
						end
						local function be()
							if a7.TickerGui and a7.TickerGui.Parent and a7.TickerLabel then
								return a7.TickerLabel
							end
							bd()
							local bf = _iw("ScreenGui")
							bf.Name = "_ZeroTicker"
							bf.IgnoreGuiInset = _T
							bf.ResetOnSpawn = _F
							bf.DisplayOrder = 99975
							bf.Parent = a0.getGuiParent()
							local bh = _iw("Frame")
							bh.AnchorPoint = _v2(0.5, 1)
							bh.Position = _un(0.5, 0, 1, -10)
							bh.AutomaticSize = Enum.AutomaticSize.X
							bh.Size = _uo(0, 22)
							bh.BackgroundColor3 = _cr(14, 15, 18)
							bh.BackgroundTransparency = 0.2
							bh.BorderSizePixel = 0
							bh.Parent = bf
							local bi = _iw("UIPadding")
							bi.PaddingLeft = UDim.new(0, 10)
							bi.PaddingRight = UDim.new(0, 10)
							bi.Parent = bh
							local bj = _iw("UICorner")
							bj.CornerRadius = UDim.new(0, 6)
							bj.Parent = bh
							local bk = _iw("TextLabel")
							bk.AutomaticSize = Enum.AutomaticSize.X
							bk.Size = _us(0, 1)
							bk.BackgroundTransparency = 1
							bk.Font = Enum.Font.Gotham
							bk.TextSize = 11
							bk.TextColor3 = _cr(210, 218, 232)
							bk.Text = "Katalyst Active"
							bk.Parent = bh
							a7.TickerGui = bf
							a7.TickerLabel = bk
							return bk
						end
						local function bf()
							if not aR then
								return 0
							end
							local ok, bh = _pc(function()
								local bi = a0.safeFindFirstChild(aR, "Network", _F)
								local bj = bi and a0.safeFindFirstChild(bi, "ServerStatsItem", _F)
								local bk = bj and a0.safeFindFirstChild(bj, "Data Ping", _F)
								if bk and type(bk.GetValue) == "function" then
									return _mf(bk:GetValue())
								end
								return 0
							end)
							return ok and _tn(bh) or 0
						end
						a7.getPingMs = bf
						local function bh()
							if not aR or type(aR.GetTotalMemoryUsageMb) ~= "function" then
								return 0
							end
							local bi, bj = _pc(aR.GetTotalMemoryUsageMb, aR)
							if bi and type(bj) == "number" then
								return _mf(bj)
							end
							return 0
						end
						a7.getMemoryMb = bh
						local function bi()
							local bj = 0
							if ay and type(ay.Options) == "table" then
								for _, bk in _pr(ay.Options) do
									if type(bk) == "table" and bk.Value == _T then
										bj += 1
									end
								end
							end
							if bj == 0 and type(aB) == "table" then
								for _, v in _pr(aB) do
									if v == _T then
										bj += 1
									end
								end
							end
							return bj
						end
						a7.countActiveFeatures = bi
						function a7.step(dt)
							local bj = os.clock()
							if dt and dt > 0 then
								local bk = _mc(_mf((1 / dt) + 0.5), 1, 999)
								a7.CurrentFPS = _mf((a7.CurrentFPS * 0.9) + (bk * 0.1) + 0.5)
								if a7.CurrentFPS < a7.MinFPS then
									a7.MinFPS = a7.CurrentFPS
								end
								if a7.CurrentFPS > a7.MaxFPS then
									a7.MaxFPS = a7.CurrentFPS
								end
							end
							if a0.getFlag("PerfOverlay", _F) == _T then
								local bk = bc()
								if (bj - a7.LastPerfAt) >= 0.4 then
									a7.LastPerfAt = bj
									local bl = bf()
									local bm = bh()
									local bn = a0.formatClockShort(bj - a7.StartedClock)
									local bo = 0
									if aK then
										local bq, bs = _pc(aK.GetPlayers, aK)
										if bq and type(bs) == "table" then
											bo = #bs
										end
									end
									bk.Text = _sf(
										"RH2: The Journey  |  %d fps  |  %d ms  |  %d MB  |  %d plrs  |  %s",
										a7.CurrentFPS,
										bl,
										bm,
										bo,
										bn
									)
								end
							elseif a7.PerfGui then
								ba()
							end
							if a0.getFlag("TickerOverlay", _F) == _T then
								local bk = be()
								if (bj - a7.LastTickerAt) >= 0.6 then
									a7.LastTickerAt = bj
									local bl = bi()
									local bm = a0.formatClockShort(bj - a7.StartedClock)
									bk.Text = _sf(
										"session %s  •  features on: %d  •  %d fps  •  %d ms",
										bm,
										bl,
										a7.CurrentFPS,
										bf()
									)
								end
							elseif a7.TickerGui then
								bd()
							end
						end
						function a7.cleanup()
							ba()
							bd()
						end
						if aG then
							local bj = a0.getOrCreateGroupbox(aG, "Performance & HUD", "activity")
							a0.addToggleSafe(bj, "PerfOverlay", {
								Text = "Performance HUD",
								Description = "Displays FPS, ping, memory, players and uptime",
								Default = _F,
								Callback = function(bk)
									aB.PerfOverlay = bk
									if not bk then
										ba()
									end
								end,
							})
							a0.addToggleSafe(bj, "TickerOverlay", {
								Text = "Session Ticker",
								Description = "Compact bottom bar with active features and session clock",
								Default = _F,
								Callback = function(bk)
									aB.TickerOverlay = bk
									if not bk then
										bd()
									end
								end,
							})
							a0.addButtonSafe(bj, {
								Text = "Reset Performance Stats",
								Description = "Resets min/max FPS counters and session timer",
								Callback = function()
									a7.MinFPS = 999
									a7.MaxFPS = 0
									a7.StartedClock = os.clock()
									a0.notify("Performance", "Session metrics reset", "Info", 2)
								end,
							})
							a0.addButtonSafe(bj, {
								Text = "Session Summary",
								Description = "Shows current FPS, memory, ping and active toggles",
								Callback = function()
									local up = a0.formatClockShort(os.clock() - a7.StartedClock)
									local bk = _sf(
										"%d fps (min %d / max %d), %d ms, %d MB, %d active, up %s",
										a7.CurrentFPS,
										a7.MinFPS == 999 and a7.CurrentFPS or a7.MinFPS,
										a7.MaxFPS,
										bf(),
										bh(),
										bi(),
										up
									)
									a0.notify("Session Summary", bk, "Info", 4)
								end,
							})
						end
					end
					a8.LastAFKPulseAt = 0
					a8.ErrorConnsDisabled = _F
					a8.AntiKickInstalled = _F
					a8.AntiKickEnabled = _F
					a8.NearbyInside = {}
					a8.StaffAlerted = {}
					a8.LastNearbyCheck = 0
					a8.LastStaffCheck = 0
					a8.ChatHistory = {}
					do
						local ba = {
							"admin",
							"mod",
							"moderator",
							"staff",
							"developer",
							"dev",
							"owner",
							"creator",
							"helper",
							"tester",
						}
						local function bc()
							local bd = a0.getExecGlobal("getconnections")
							if type(bd) ~= "function" or not aT then
								return _F
							end
							local be, bf = _pc(function()
								return bd(aT.Error)
							end)
							if not be or type(bf) ~= "table" then
								return _F
							end
							for _, bh in _ip(bf) do
								_pc(function()
									if bh.Disable then
										bh:Disable()
									elseif bh.Disconnect then
										bh:Disconnect()
									end
								end)
							end
							a8.ErrorConnsDisabled = _T
							return _T
						end
						a8.suppressScriptErrors = bc
						local function bd(be)
							a8.AntiKickEnabled = be == _T
							if not be or a8.AntiKickInstalled then
								return a8.AntiKickInstalled
							end
							local bf = a0.getExecGlobal("hookmetamethod")
							local bh = a0.getExecGlobal("getnamecallmethod")
							local bi = a0.getExecGlobal("newcclosure")
							local bj = a0.getExecGlobal("checkcaller")
							if type(bf) ~= "function" or type(bh) ~= "function" then
								a0.notify("Anti Kick", "Executor does not support metamethod hook", "Warning", 3)
								return _F
							end
							local bk = type(bi) == "function" and bi or function(f)
								return f
							end
							local bl, bm = _pc(function()
								local bn
								bn = bf(
									game,
									"__namecall",
									bk(function(self, ...)
										if a8.AntiKickEnabled and self == aZ then
											local m = bh()
											if
												(m == "Kick" or m == "kick") and (type(bj) ~= "function" or not bj())
											then
												return nil
											end
										end
										return bn(self, ...)
									end)
								)
								return bn
							end)
							if bl and bm then
								a8.AntiKickInstalled = _T
								return _T
							end
							return _F
						end
						a8.installAntiKick = bd
						local function be()
							if aV then
								_pc(function()
									aV:CaptureController()
									aV:ClickButton2(_v2(0, 0))
								end)
							end
							if aW then
								_pc(function()
									aW:SendKeyEvent(_T, Enum.KeyCode.Unknown, _F, game)
									task.defer(function()
										_pc(function()
											aW:SendKeyEvent(_F, Enum.KeyCode.Unknown, _F, game)
										end)
									end)
								end)
							end
							a8.LastAFKPulseAt = os.clock()
						end
						a8.pulseAntiAFK = be
						local function bf(bh)
							local s = _ts(bh or a0.getFlag("Coordinates", "") or "")
							local x, y, z = s:match("(%-?%d+%.?%d*)%s*,%s*(%-?%d+%.?%d*)%s*,%s*(%-?%d+%.?%d*)")
							if x and y and z then
								return _tn(x), _tn(y), _tn(z)
							end
							return nil
						end
						local function bh(bi)
							local x, y, z = bf(bi)
							if not x then
								a0.notify("Coordinates", "Enter X, Y, Z coordinates first", "Warning", 3)
								return _F
							end
							local bj = a0.getRoot()
							if not bj then
								a0.notify("Coordinates", "You don't have a character right now", "Warning", 3)
								return _F
							end
							_pc(function()
								bj.CFrame = _cf(x, y, z)
								bj.AssemblyLinearVelocity = _V3.zero
							end)
							a0.notify("Coordinates", _sf("Teleported to %.1f, %.1f, %.1f", x, y, z), "Success", 2)
							return _T
						end
						a8.teleportToCoordinates = bh
						local function bi(bj)
							if not bj or bj == aZ then
								return _F, nil
							end
							local bk, bl = _pc(function()
								return bj:GetAttribute("Role") or bj:GetAttribute("Rank") or bj:GetAttribute("Staff")
							end)
							if bk and bl ~= nil then
								if bl == _T then
									return _T, "Staff Attribute"
								end
								local bm = _ts(bl):lower()
								for _, kw in _ip(ba) do
									if bm:find(kw, 1, _T) then
										return _T, _ts(bl)
									end
								end
							end
							local bm = game and _tn(game.CreatorId) or 0
							if bm > 0 and game.CreatorType == Enum.CreatorType.Group then
								local bn, bo = _pc(bj.GetRankInGroup, bj, bm)
								if bn and type(bo) == "number" and bo >= 200 then
									local bq, bs = _pc(bj.GetRoleInGroup, bj, bm)
									return _T, (bq and _ts(bs)) or ("Rank " .. _ts(bo))
								end
							end
							return _F, nil
						end
						local function bj()
							if not aS then
								return
							end
							local bk, bl = _pc(function()
								return aS.ErrorMessageChanged
							end)
							if not bk or not bl then
								return
							end
							a0.trackConn("BanWatchError", bl, function()
								local bm, bn = _pc(function()
									return aS:GetErrorMessage()
								end)
								local bo, bq = _pc(function()
									return aS:GetErrorCode()
								end)
								if not bm or type(bn) ~= "string" or bn == "" then
									return
								end
								if a0.getFlag("BanWatch", _T) == _T then
									local bs = _sf("[%s] %s", bo and _ts(bq) or "Err", bn:sub(1, 140))
									a0.notify("Disconnect / Error", bs, "Warning", 5)
									if a0.getFlag("WebhookOnDisconnect", _T) == _T then
										a_.emit("Disconnect / Error", bs)
									end
								end
								if a0.getFlag("AutoRejoinOnKick", _F) == _T and aP then
									_tkd(1.2, function()
										if not S.Unloaded then
											_pc(function()
												aP:TeleportToPlaceInstance(game.PlaceId, game.JobId, aZ)
											end)
										end
									end)
								end
							end)
						end
						local function bk()
							if not aZ then
								return
							end
							local bl, bm = _pc(function()
								return aZ.Chatted
							end)
							if not bl or not bm then
								return
							end
							a0.trackConn("LocalChatted", bm, function(bn)
								if type(bn) ~= "string" then
									return
								end
								_tin(a8.ChatHistory, { at = os.time(), text = bn:sub(1, 200) })
								if #a8.ChatHistory > 30 then
									_trm(a8.ChatHistory, 1)
								end
								if a0.getFlag("ChatCommands", _F) ~= _T then
									return
								end
								local bo = bn:match("^%s*(.-)%s*$"):lower()
								if bo == ";rejoin" or bo == "/zh rejoin" then
									a9.rejoinSameSpot()
								elseif bo == ";hop" or bo == "/zh hop" then
									a9.performHop(a0.getFlag("HopTo", "Random"))
								elseif bo == ";spot" or bo == ";coords" or bo == "/zh spot" then
									local bq = a0.getRoot()
									if bq then
										local p = bq.Position
										local bs = _sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
										a0.safeSetClipboard(bs)
										a0.safeSetValue("Coordinates", bs, _T)
										a0.notify("Coordinates", "Copied " .. bs, "Success", 3)
									end
								elseif bo == ";fps" then
									a0.notify(
										"Performance",
										_sf("%d fps | %d ms", a7.CurrentFPS, a7.getPingMs()),
										"Info",
										3
									)
								end
							end)
						end
						function a8.step()
							local bl = os.clock()
							if a0.getFlag("AntiAFK", _F) == _T and (bl - a8.LastAFKPulseAt) >= 240 then
								be()
							end
							if a0.getFlag("NearbyNotifier", _F) == _T and (bl - a8.LastNearbyCheck) >= 0.45 then
								a8.LastNearbyCheck = bl
								local bm = a0.getRoot()
								local bn = _tn(a0.getFlag("NearbyDist", 250)) or 250
								if bm and aK then
									local bo, bq = _pc(aK.GetPlayers, aK)
									if bo and type(bq) == "table" then
										for _, bs in _ip(bq) do
											if bs ~= aZ then
												local ch = a0.getCharacter(bs)
												local bt = ch and a0.safeFindFirstChild(ch, "HumanoidRootPart", _F)
												if bt then
													local d = (bt.Position - bm.Position).Magnitude
													if d <= bn and not a8.NearbyInside[bs] then
														a8.NearbyInside[bs] = _T
														if a0.getFlag("WebhookOnNearby", _T) == _T then
															a_.emit(
																"Nearby Player",
																_sf("%s is %.0f studs away", bs.DisplayName, d)
															)
														end
													elseif d > (bn + 10) and a8.NearbyInside[bs] then
														a8.NearbyInside[bs] = nil
													end
												else
													a8.NearbyInside[bs] = nil
												end
											end
										end
									end
								end
							end
							if a0.getFlag("StaffWatch", _F) == _T and (bl - a8.LastStaffCheck) >= 3.0 then
								a8.LastStaffCheck = bl
								if aK then
									local bm, bn = _pc(aK.GetPlayers, aK)
									if bm and type(bn) == "table" then
										for _, bo in _ip(bn) do
											if bo ~= aZ and not a8.StaffAlerted[bo] then
												local bq, bs = bi(bo)
												if bq then
													a8.StaffAlerted[bo] = _T
													local bt =
														_sf("%s (%s) detected in server", bo.Name, _ts(bs or "Staff"))
													a0.notify("Staff Watchdog", bt, "Warning", 5)
													if a0.getFlag("WebhookOnStaff", _T) == _T then
														a_.emit("Staff Detected", bt)
													end
												end
											end
										end
									end
								end
							end
						end
						function a8.cleanup()
							a8.AntiKickEnabled = _F
							table.clear(a8.NearbyInside)
							table.clear(a8.StaffAlerted)
						end
						bj()
						bk()
						if aI then
							local bl = a0.getOrCreateGroupbox(aI, "Positions & Safety", "map-pin")
							a0.addInputSafe(bl, "Coordinates", {
								Text = "Coordinates",
								Placeholder = "x, y, z",
								Default = "",
								Callback = function(bm)
									aB.Coordinates = _ts(bm or "")
								end,
							})
							a0.addButtonSafe(bl, {
								Text = "Copy Coordinates",
								Description = "Copies your current X, Y, Z position",
								Callback = function()
									local bm = a0.getRoot()
									if not bm then
										a0.notify("Coordinates", "You don't have a character right now", "Warning", 3)
										return
									end
									local p = bm.Position
									local bn = _sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
									a0.safeSetValue("Coordinates", bn, _T)
									a0.safeSetClipboard(bn)
									a0.notify("Coordinates", "Copied " .. bn, "Success", 2)
								end,
							})
							a0.addButtonSafe(bl, {
								Text = "TP to Coordinates",
								Description = "Teleports to the X, Y, Z coordinates above",
								Callback = function()
									bh(a0.getFlag("Coordinates", ""))
								end,
							})
							local bm = a0.getOrCreateGroupbox(aI, "Watchdogs & Protections", "shield")
							a0.addToggleSafe(bm, "AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks client-side LocalPlayer:Kick calls",
								Default = _F,
								Callback = function(bn)
									aB.AntiKick = bn
									bd(bn)
								end,
							})
							a0.addToggleSafe(bm, "SuppressScriptErrors", {
								Text = "Suppress Script Errors",
								Description = "Disables ScriptContext.Error telemetry connections",
								Default = _F,
								Callback = function(bn)
									aB.SuppressScriptErrors = bn
									if bn then
										bc()
									end
								end,
							})
							a0.addToggleSafe(bm, "BanWatch", {
								Text = "Disconnect / Error Watch",
								Description = "Notifies and logs GuiService disconnect messages",
								Default = _T,
								Callback = function(bn)
									aB.BanWatch = bn
								end,
							})
							a0.addToggleSafe(bm, "StaffWatch", {
								Text = "Staff Watchdog",
								Description = "Alerts when a game mod/admin or high-rank group member joins",
								Default = _F,
								Callback = function(bn)
									aB.StaffWatch = bn
									if not bn then
										table.clear(a8.StaffAlerted)
									end
								end,
							})
							a0.addToggleSafe(bm, "AutoRejoinOnKick", {
								Text = "Auto Rejoin on Kick",
								Description = "Automatically rejoins if kicked or disconnected",
								Default = _F,
								Callback = function(bn)
									aB.AutoRejoinOnKick = bn
								end,
							})
							a0.addToggleSafe(bm, "ChatCommands", {
								Text = "Local Chat Commands",
								Description = "Enables ;rejoin, ;hop, ;spot, ;fps via LocalPlayer.Chatted",
								Default = _F,
								Callback = function(bn)
									aB.ChatCommands = bn
								end,
							})
						end
					end
					a9.ServerListMap = {}
					a9.RecentMap = {}
					a9.RecentServers = {}
					a9.LastTimerNotify = 0
					a9.HopDeadline = nil
					a9.RejoinSpotFile = "KatalystHub/rejoin_spot.json"
					a9.RecentServersFile = "KatalystHub/servers.json"
					do
						local function ba(bc, bd)
							local be = _tn(bc.players) or 1
							local bf = _ts(bc.jobId or ""):sub(1, 8)
							return _sf("#%d  %d plrs  [%s]", bd, be, bf)
						end
						local function bc()
							local bd = {}
							table.clear(a9.RecentMap)
							for i, be in _ip(a9.RecentServers) do
								local bf = ba(be, i)
								bd[i] = bf
								a9.RecentMap[bf] = be
							end
							if #bd == 0 then
								bd[1] = "No recent servers"
							end
							local be = a0.getControl("RecentServerPick")
							if be and type(be.SetValues) == "function" then
								_pc(be.SetValues, be, bd)
							end
						end
						local function bd()
							local be = a0.safeReadFile(a9.RecentServersFile)
							local bf = {}
							if be and aQ then
								local ok, bh = _pc(aQ.JSONDecode, aQ, be)
								if ok and type(bh) == "table" then
									bf = bh
								end
							end
							local bh = 1
							if aK then
								local bi, bj = _pc(aK.GetPlayers, aK)
								if bi and type(bj) == "table" then
									bh = #bj
								end
							end
							local bi = { { placeId = game.PlaceId, jobId = game.JobId, at = os.time(), players = bh } }
							for _, bj in _ip(bf) do
								if type(bj) == "table" and bj.jobId and bj.jobId ~= game.JobId then
									_tin(bi, bj)
									if #bi >= 15 then
										break
									end
								end
							end
							a9.RecentServers = bi
							if aQ then
								_pc(function()
									a0.safeWriteFile(a9.RecentServersFile, aQ:JSONEncode(bi))
								end)
							end
							bc()
						end
						local function be()
							local bf = a0.safeReadFile(a9.RejoinSpotFile)
							if not bf or not aQ then
								return
							end
							local ok, bh = _pc(aQ.JSONDecode, aQ, bf)
							if not ok or type(bh) ~= "table" then
								return
							end
							if _tn(bh.place) ~= game.PlaceId or (os.time() - (_tn(bh.at) or 0)) > 180 then
								a0.safeDeleteFile(a9.RejoinSpotFile)
								return
							end
							if type(bh.cf) == "table" and #bh.cf >= 12 then
								a0.safeDeleteFile(a9.RejoinSpotFile)
								_tks(function()
									local bi = 60
									for _ = 1, bi do
										if S.Unloaded then
											break
										end
										local bj = a0.getRoot()
										if bj and bj.Parent then
											local c = bh.cf
											_pc(function()
												bj.CFrame = _cf(
													c[1],
													c[2],
													c[3],
													c[4],
													c[5],
													c[6],
													c[7],
													c[8],
													c[9],
													c[10],
													c[11],
													c[12]
												)
												bj.AssemblyLinearVelocity = _V3.zero
											end)
											a0.notify("Rejoin Same Spot", "Restored saved position", "Success", 3)
											break
										end
										_tkw(0.2)
									end
								end)
							end
						end
						local function bf(bh)
							if not aQ then
								return {}
							end
							local bi = (bh == "Asc") and "Asc" or "Desc"
							local bj = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bi
							)
							local ok, bk = a0.safeHttpGet(bj)
							if not ok or type(bk) ~= "string" then
								return {}
							end
							local bl, bm = _pc(aQ.JSONDecode, aQ, bk)
							if not bl or type(bm) ~= "table" or type(bm.data) ~= "table" then
								return {}
							end
							local bn = {}
							for _, bo in _ip(bm.data) do
								if
									type(bo) == "table"
									and bo.id
									and bo.id ~= game.JobId
									and (bo.playing or 0) < (bo.maxPlayers or 100)
								then
									_tin(bn, bo)
								end
							end
							return bn
						end
						a9.fetchServers = bf
						local function bh(bi, bj)
							if not aP then
								a0.notify("Server", "TeleportService unavailable", "Warning", 3)
								return _F
							end
							local ok = _pc(function()
								aP:TeleportToPlaceInstance(_tn(bi) or game.PlaceId, _ts(bj), aZ)
							end)
							if not ok then
								a0.notify("Server", "Couldn't join that server", "Error", 3)
							end
							return ok
						end
						a9.teleportSafe = bh
						local function bi(bj)
							_tks(function()
								local bk = _ts(bj or a0.getFlag("HopTo", "Random"))
								local bl = (bk == "Smallest" or bk == "Server Age") and "Asc" or "Desc"
								local bm = bf(bl)
								if #bm == 0 then
									a0.notify("Server Hop", "No other server found, rejoining", "Warning", 3)
									bh(game.PlaceId, game.JobId)
									return
								end
								local bn = bm[1]
								if bk == "Lowest Ping" then
									table.sort(bm, function(a, b)
										return (a.ping or 9999) < (b.ping or 9999)
									end)
									bn = bm[1]
								elseif bk == "Smallest" then
									table.sort(bm, function(a, b)
										return (a.playing or 0) < (b.playing or 0)
									end)
									bn = bm[1]
								elseif bk == "Fullest" then
									table.sort(bm, function(a, b)
										return (a.playing or 0) > (b.playing or 0)
									end)
									bn = bm[1]
								elseif bk == "Random" then
									bn = bm[math.random(1, #bm)]
								end
								a0.notify(
									"Server Hop",
									_sf("Hopping to server (%d/%d players)", bn.playing or 0, bn.maxPlayers or 0),
									"Info",
									3
								)
								if a0.getFlag("WebhookOnHop", _T) == _T then
									a_.emit(
										"Server Hop",
										_sf(
											"Hopped (%s) -> %s (%d/%d)",
											bk,
											_ts(bn.id),
											bn.playing or 0,
											bn.maxPlayers or 0
										)
									)
								end
								bh(game.PlaceId, bn.id)
							end)
						end
						a9.performHop = bi
						local function bj()
							_tks(function()
								local bk = bf("Desc")
								local bl = {}
								table.clear(a9.ServerListMap)
								for bm, bn in _ip(bk) do
									local bo = bn.ping and (_ts(bn.ping) .. " ms") or ""
									local bq =
										_sf("#%d  %d/%d players  %s", bm, bn.playing or 0, bn.maxPlayers or 0, bo)
									bl[bm] = bq
									a9.ServerListMap[bq] = bn.id
									if bm >= 40 then
										break
									end
								end
								if #bl == 0 then
									bl[1] = "No other servers"
								end
								local bm = a0.getControl("ServerPick")
								if bm and type(bm.SetValues) == "function" then
									_pc(bm.SetValues, bm, bl)
								end
								a0.notify("Servers", _sf("%d servers found", #bk), "Info", 2)
							end)
						end
						a9.refreshList = bj
						local function bk()
							local bl = a0.getRoot()
							if bl and aQ then
								local bm, bn = _pc(function()
									return aQ:JSONEncode({
										place = game.PlaceId,
										at = os.time(),
										cf = { bl.CFrame:GetComponents() },
									})
								end)
								if bm and bn then
									a0.safeWriteFile(a9.RejoinSpotFile, bn)
								end
							end
							a0.notify("Rejoin", "Rejoining this server at saved spot", "Info", 3)
							bh(game.PlaceId, game.JobId)
						end
						a9.rejoinSameSpot = bk
						local function bl(bm)
							local bn = _ts(bm or a0.getFlag("ServerLink", "") or "")
							local bo = bn:match("gameInstanceId=([%x%-]+)")
								or bn:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
								or bn:match("^%s*([%w%-]+)%s*$")
							local bq = _tn(bn:match("placeId=(%d+)") or bn:match("roblox%.com/games/(%d+)"))
								or game.PlaceId
							if bo and #bo > 8 then
								bh(bq, bo)
							else
								a0.notify("Join By Link", "That isn't a valid server link or JobId", "Error", 3)
							end
						end
						a9.joinByLink = bl
						function a9.step()
							local bm = a0.getFlag("HopTimer", _F) == _T
							if not bm then
								a9.HopDeadline = nil
								return
							end
							local bn = _mx(1, _tn(a0.getFlag("HopTimerMins", 30)) or 30)
							if not a9.HopDeadline then
								a9.HopDeadline = os.clock() + bn * 60
								return
							end
							local bo = a9.HopDeadline - os.clock()
							if bo <= 0 then
								a9.HopDeadline = nil
								a0.notify("Hop Timer", "Time's up, hopping servers", "Info", 3)
								bi(a0.getFlag("HopTo", "Random"))
							elseif bo <= 60 and (os.clock() - a9.LastTimerNotify) >= 15 then
								a9.LastTimerNotify = os.clock()
								local rm = _mf(bo / 60)
								local rs = _mf(bo % 60)
								a0.notify("Hop Timer", _sf("Hopping in %d:%02d", rm, rs), "Info", 2)
							end
						end
						bd()
						be()
						local bm = a0.getControl("HopTo")
						if bm and type(bm.SetValues) == "function" then
							_pc(bm.SetValues, bm, { "Random", "Smallest", "Fullest", "Lowest Ping", "Server Age" })
						end
						if aI then
							local bn = a0.getOrCreateGroupbox(aI, "Server Browser & Spot", "globe")
							a0.addDropdownSafe(bn, "ServerPick", {
								Text = "Server Browser",
								Description = "Lists public RH2 servers with open slots",
								Values = { "No other servers" },
								Default = "No other servers",
								Callback = function(bo)
									aB.ServerPick = type(bo) == "string" and bo or ""
								end,
							})
							a0.addButtonSafe(bn, {
								Text = "Refresh Servers",
								Description = "Fetches live public servers for this place",
								Callback = function()
									bj()
								end,
							})
							a0.addButtonSafe(bn, {
								Text = "Join Selected Server",
								Description = "Joins the server picked in the dropdown",
								Callback = function()
									local bo = _ts(a0.getFlag("ServerPick", "") or "")
									local id = a9.ServerListMap[bo]
									if id then
										bh(game.PlaceId, id)
									else
										a0.notify("Servers", "Pick a server first", "Warning", 2)
									end
								end,
							})
							a0.addDropdownSafe(bn, "RecentServerPick", {
								Text = "Recent Servers",
								Description = "Previously visited RH2 servers",
								Values = { "No recent servers" },
								Default = "No recent servers",
								Callback = function(bo)
									aB.RecentServerPick = type(bo) == "string" and bo or ""
								end,
							})
							bc()
							a0.addButtonSafe(bn, {
								Text = "Join Recent Server",
								Description = "Rejoins the selected server from history",
								Callback = function()
									local bo = _ts(a0.getFlag("RecentServerPick", "") or "")
									local bq = a9.RecentMap[bo]
									if bq and bq.jobId then
										bh(bq.placeId or game.PlaceId, bq.jobId)
									else
										a0.notify("Servers", "No recent server selected", "Warning", 2)
									end
								end,
							})
							a0.addButtonSafe(bn, {
								Text = "Rejoin Same Spot",
								Description = "Rejoins and restores your exact court position",
								Callback = function()
									bk()
								end,
							})
							a0.addButtonSafe(bn, {
								Text = "Copy Server Link",
								Description = "Copies the direct Roblox server launch URL",
								Callback = function()
									local bo = _sf(
										"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
										game.PlaceId,
										_ts(game.JobId)
									)
									if a0.safeSetClipboard(bo) then
										a0.notify("Server", "Server link copied", "Success", 2)
									else
										a0.notify("Server", "Couldn't copy server link", "Error", 2)
									end
								end,
							})
							a0.addButtonSafe(bn, {
								Text = "Copy Job ID",
								Description = "Copies this server's JobId to clipboard",
								Callback = function()
									if a0.safeSetClipboard(_ts(game.JobId)) then
										a0.notify("Server", "Job ID copied", "Success", 2)
									else
										a0.notify("Server", "Couldn't copy it", "Error", 2)
									end
								end,
							})
							a0.addInputSafe(bn, "ServerLink", {
								Text = "Server Link / JobId",
								Placeholder = "roblox.com/games/start?... or JobId",
								Default = "",
								Callback = function(bo)
									aB.ServerLink = _ts(bo or "")
								end,
							})
							a0.addButtonSafe(bn, {
								Text = "Join Link (Parsed)",
								Description = "Joins a pasted Roblox link or JobId across places",
								Callback = function()
									bl(a0.getFlag("ServerLink", ""))
								end,
							})
							a0.addToggleSafe(bn, "HopTimer", {
								Text = "Auto Hop Timer",
								Description = "Automatically hops to a new server after the interval",
								Default = _F,
								Callback = function(bo)
									aB.HopTimer = bo
									a9.HopDeadline = nil
								end,
							})
							a0.addSliderSafe(bn, "HopTimerMins", {
								Text = "Hop Interval",
								Default = 30,
								Min = 2,
								Max = 120,
								Decimals = 0,
								Suffix = " min",
								Callback = function(bo)
									aB.HopTimerMins = _tn(bo) or 30
									a9.HopDeadline = nil
								end,
							})
						end
					end
					a_.LastSentAt = 0
					a_.Queue = {}
					a_.Dispatching = _F
					do
						local function ba(bc)
							local s = _ts(bc or "")
							if #s <= 2 then
								return s
							end
							return s:sub(1, 2) .. string.rep("*", #s - 2)
						end
						local function bc(bd)
							local s = _ts(bd or ""):match("^%s*(.-)%s*$")
							if s == "" then
								return _F
							end
							return s:match("^https://[%w%.%-]*discord[app]*%.com/api/webhooks/%d+/[%w%-%_]+") ~= nil
						end
						local function bd(be)
							local bf = _ts(a0.getFlag("WebhookUrl", "") or ""):match("^%s*(.-)%s*$")
							if not bc(bf) or not aQ then
								return _F
							end
							local bh, bi = _pc(aQ.JSONEncode, aQ, be)
							if not bh or type(bi) ~= "string" then
								return _F
							end
							local ok, bj = a0.safeHttpRequest({
								Url = bf,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bi,
							})
							return ok
								and (
									type(bj) ~= "table"
									or bj.StatusCode == nil
									or (bj.StatusCode >= 200 and bj.StatusCode < 300)
								)
						end
						local function be()
							if a_.Dispatching then
								return
							end
							a_.Dispatching = _T
							_tks(function()
								local bf = 32
								for _ = 1, bf do
									if #a_.Queue == 0 or S.Unloaded then
										break
									end
									local bh = os.clock()
									local bi = 2.0 - (bh - a_.LastSentAt)
									if bi > 0 then
										_tkw(_mn(bi, 2.5))
									end
									local bj = _trm(a_.Queue, 1)
									if bj then
										a_.LastSentAt = os.clock()
										bd(bj)
									end
								end
								a_.Dispatching = _F
							end)
						end
						function a_.emit(bf, bh, bi)
							if not bi and a0.getFlag("WebhookEnabled", _F) ~= _T then
								return _F
							end
							local bj = _ts(a0.getFlag("WebhookUrl", "") or "")
							if not bc(bj) then
								return _F
							end
							local bk = aZ and aZ.Name or "Unknown"
							if a0.getFlag("WebhookMaskUser", _T) == _T then
								bk = ba(bk)
							end
							local bl = {
								username = "Katalyst | RH2: The Journey",
								embeds = {
									{
										title = _ts(bf or "Event"),
										description = _ts(bh or ""),
										color = 54783,
										fields = {
											{ name = "Player", value = bk, inline = _T },
											{ name = "PlaceId", value = _ts(game.PlaceId), inline = _T },
										},
										footer = { text = "Katalyst • " .. os.date("%H:%M:%S") },
									},
								},
							}
							_tin(a_.Queue, bl)
							if #a_.Queue > 12 then
								_trm(a_.Queue, 1)
							end
							be()
							return _T
						end
						if aI then
							local bf = a0.getOrCreateGroupbox(aI, "Webhook & Diagnostics", "bell-ring")
							a0.addToggleSafe(bf, "WebhookEnabled", {
								Text = "Webhook Events",
								Description = "Sends alerts to your configured Discord webhook",
								Default = _F,
								Callback = function(bh)
									aB.WebhookEnabled = bh
								end,
							})
							a0.addInputSafe(bf, "WebhookUrl", {
								Text = "Webhook URL",
								Placeholder = "https://discord.com/api/webhooks/...",
								Default = "",
								Callback = function(bh)
									aB.WebhookUrl = _ts(bh or "")
								end,
							})
							a0.addToggleSafe(bf, "WebhookMaskUser", {
								Text = "Mask Username",
								Description = "Masks your Roblox username in webhook embeds",
								Default = _T,
								Callback = function(bh)
									aB.WebhookMaskUser = bh
								end,
							})
							a0.addToggleSafe(bf, "WebhookOnNearby", {
								Text = "Alert Nearby Players",
								Default = _T,
								Callback = function(bh)
									aB.WebhookOnNearby = bh
								end,
							})
							a0.addToggleSafe(bf, "WebhookOnStaff", {
								Text = "Alert Staff Detection",
								Default = _T,
								Callback = function(bh)
									aB.WebhookOnStaff = bh
								end,
							})
							a0.addToggleSafe(bf, "WebhookOnHop", {
								Text = "Alert Server Hops",
								Default = _T,
								Callback = function(bh)
									aB.WebhookOnHop = bh
								end,
							})
							a0.addToggleSafe(bf, "WebhookOnDisconnect", {
								Text = "Alert Disconnects",
								Default = _T,
								Callback = function(bh)
									aB.WebhookOnDisconnect = bh
								end,
							})
							a0.addButtonSafe(bf, {
								Text = "Test Webhook",
								Description = "Queues a test embed to verify your Discord webhook",
								Callback = function()
									local bh = _ts(a0.getFlag("WebhookUrl", "") or "")
									if not bc(bh) then
										a0.notify("Webhook", "Enter a valid Discord webhook URL first", "Error", 3)
										return
									end
									a_.emit("Test Alert", "RH2: The Journey webhook connected.", _T)
									a0.notify("Webhook", "Test payload queued", "Success", 2)
								end,
							})
						end
					end
					do
						a3.syncPlayerTargets()
						if aK then
							local ba, bc = _pc(function()
								return aK.PlayerAdded
							end)
							if ba and bc then
								a0.trackConn("EspLibPlayerAdded", bc, function(bd)
									a3:AddTarget(bd)
								end)
							end
							local bd, be = _pc(function()
								return aK.PlayerRemoving
							end)
							if bd and be then
								a0.trackConn("EspLibPlayerRemoving", be, function(bf)
									a3:RemoveTarget(bf)
									if a5.SpectatingTarget == bf then
										a5.stopSpectate()
									end
									a8.NearbyInside[bf] = nil
									a8.StaffAlerted[bf] = nil
								end)
							end
						end
						local ba = a0.getCamera()
						if ba then
							_pc(function()
								a0.trackConn("EspLibViewport", ba:GetPropertyChangedSignal("ViewportSize"), function()
									if ba.ViewportSize then
										a3.ViewportSize = ba.ViewportSize
									end
								end)
							end)
						end
						a0.registerRenderHook("Module03_EspLib", function()
							a3:Update()
						end)
						a0.registerRenderHook("Module03_CourtESP", function()
							a4:StepRender()
						end)
						a0.registerRenderHook("Module03_Camera", function(dt)
							a5.step(dt)
						end)
						a0.registerRenderHook("Module03_World", function(dt)
							a6.step(dt)
						end)
						a0.registerRenderHook("Module03_CrosshairPerf", function(dt)
							a7.step(dt)
						end)
						a0.registerStepHook("Module03_WatchdogsAndServers", function()
							a8.step()
							a9.step()
						end)
						local function bc()
							for bd, be in _pr(aF.ModuleConnections) do
								_pc(function()
									be:Disconnect()
								end)
								aF.ModuleConnections[bd] = nil
							end
							a3:Unload()
							a4.clearAll()
							a5.restoreAll()
							a6.restoreAll()
							a7.cleanup()
							a8.cleanup()
						end
						aF.cleanupAll = bc
						a0.registerUnloadHook(bc)
					end
				end
			end)()
			if type(aw) == "function" then
				aw(av)
			end
		end
		do
			local aw = (function()
				return function(ax)
					local ay = ax.Library
					local az = ax.Window
					local S = ax.S
					local aA = ax.safeCall
					local aB = ax.CLEAN_SLUG
					local aC = ax.RunService
						or (ax.Services and ax.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aD = {}
					if aC then
						_tin(
							aD,
							aC.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aE in _ip(S.StepHooks or {}) do
									if type(aE) == "function" then
										aA("StepHook_" .. _ts(i), aE, dt)
									elseif type(aE) == "table" and type(aE.fn) == "function" then
										aA(aE.name or ("StepHook_" .. _ts(i)), aE.fn, dt)
									end
								end
							end)
						)
						_tin(
							aD,
							aC.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aE in _ip(S.RenderHooks or {}) do
									if type(aE) == "function" then
										aA("RenderHook_" .. _ts(i), aE, dt)
									elseif type(aE) == "table" and type(aE.fn) == "function" then
										aA(aE.name or ("RenderHook_" .. _ts(i)), aE.fn, dt)
									end
								end
							end)
						)
					end
					ay:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aD) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aD)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					ay:CreateSettingsTab(az)
					ay:TryAutoload("KatalystHub_" .. aB)
				end
			end)()
			if type(aw) == "function" then
				aw(av)
			end
		end
	end
end
