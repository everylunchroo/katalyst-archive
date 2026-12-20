return function()
	return function(CTX)
		local e = game:GetService("Players")
		local o = game:GetService("ReplicatedStorage")
		local q = game:GetService("RunService")
		local z = game:GetService("UserInputService")
		local A = game:GetService("Lighting")
		local B = game:GetService("TeleportService")
		local C = game:GetService("HttpService")
		local D = game:GetService("VirtualUser")
		local E = game:GetService("VirtualInputManager")
		local F = e.LocalPlayer
		local H = CTX.ZeroUI()
		local I = "Practical_Basketball"
		local J = {
			"Vertical",
			"Rocket",
			"Bat",
			"Funnel",
			"Hoop",
			"Roblox",
			"Funnel2",
			"Pill",
			"Arrow",
			"Tube",
			"Diamond",
			"None",
		}
		local K = {
			Neon = { fill = _cr(0, 200, 255), green = _cr(57, 255, 20), back = _cr(10, 15, 20) },
			Ice = { fill = _cr(190, 240, 255), green = _cr(255, 255, 255), back = _cr(16, 25, 40) },
			Gold = { fill = _cr(255, 215, 0), green = _cr(80, 255, 140), back = _cr(25, 18, 5) },
			Blood = { fill = _cr(220, 0, 0), green = _cr(255, 255, 255), back = _cr(15, 0, 0) },
			Ghost = { fill = _cr(255, 255, 255), green = _cr(120, 255, 170), back = _cr(40, 40, 45) },
		}
		local N = { "Hesitation", "Crossover", "Between The Legs", "Behind The Back", "Spin", "Half Spin" }
		local O = {
			PerfectTiming = _F,
			GreenChance = 100,
			AutoCalibrate = _F,
			MeterTimings = {},
			CustomMeter = _F,
			MeterHideGame = _F,
			MeterStyle = "Neon",
			MeterShape = "Bar",
			MeterScale = 1,
			MeterWhere = "Beside You",
			AutoShoot = _F,
			ShootRange = 25,
			ShowRange = _F,
			AntiContest = _F,
			ContestMax = 10,
			ShowContestPercent = _F,
			ContestPercentSize = 100,
			ContestPercentHeight = 4.2,
			ShowContest = _F,
			AutoSelfLob = _F,
			LobRange = 15,
			SmartJelly = _F,
			JellyRange = 12,
			ShotGlide = _F,
			ShotGlideSpeed = 14,
			DunkHeight = _F,
			DunkHeightStuds = 40,
			JumperHeight = _F,
			JumperHeightStuds = 40,
			DribbleGlide = _F,
			GlideSpeed = 14,
			GatherGlide = _F,
			GatherGlideSpeed = 14,
			AutoAnkle = _F,
			AnkleRange = 15,
			DribbleSpeedOn = _F,
			DribbleSpeedMult = 1.5,
			DribbleSpeedChain = _T,
			SpaceHesi = _F,
			SpaceHesiWhen = "Too Far To Finish",
			SpaceHesiRange = 14,
			SpaceHesiMove = "Hesitation",
			M_SpinGather = _F,
			M_EuroStep = _F,
			M_HopStepBack = _F,
			M_SideStepRight = _F,
			M_SideStepLeft = _F,
			M_HaloDribble = _F,
			HaloFinish = "None",
			MacroRecord = _F,
			MacroPlay = _F,
			MacroLoop = _F,
			MacroShots = _T,
			MacroBallOnly = _T,
			MacroSpeed = 1,
			MacroName = "",
			MacroPick = nil,
			RecordedMacro = {},
			SavedMacros = {},
			PassLink = _F,
			PassLinkPlayer = nil,
			PassLinkType = "Chest",
			PassLinkCall = _F,
			AutoGuard = _F,
			GuardMan = _T,
			GuardBallOnly = _T,
			GuardTeamCheck = _T,
			GuardDist = 5,
			GuardSprint = _T,
			GuardAutoG = _F,
			GuardLegit = _F,
			ShowGuardCoverage = _F,
			AutoBlock = _F,
			BlockRange = 12,
			BlockDelay = 0.08,
			BlockChaseDown = _F,
			BlockTeamCheck = _T,
			AutoRebound = _F,
			ReboundRange = 18,
			AutoSteal = _F,
			StealRange = 7,
			AutoIntercept = _F,
			InterceptRange = 4,
			InterceptEarly = _F,
			LaneSteal = _F,
			LaneStealRange = 10,
			AutoPlay = _F,
			AutoTakeover = _F,
			AP_DriveDunk = 50,
			AP_MidChance = 35,
			AP_ReboundDelay = 0.15,
			AutoSpot = _F,
			AutoRecReady = _F,
			AutoLeaveRec = _F,
			AutoLeaveRecDelay = 5,
			AutoJumpBall = _F,
			JumpBallMode = "Referee Toss",
			JumpBallTiming = 0,
			AutoWatchAd = _F,
			BadgeFarm = _F,
			BadgeFarmMode = "1v1",
			BadgeFarmAnyRegion = _T,
			BadgeFarmLeaveDelay = 5,
			RecWebhook = "",
			RecWebhookSend = _F,
			BadgeFarmWebhookSend = _F,
			SpeedEnabled = _F,
			SpeedMult = 10,
			LegitSpeed = _F,
			InstantTurn = _F,
			NoStun = _F,
			LagSwitch = _F,
			AntiPush = _F,
			NoPlayerCollision = _F,
			PracticeDefender = _F,
			PracticeLevel = "Pro",
			PracticeDist = 4,
			PracticeBlock = _T,
			PracticeBody = _T,
			PracticeReach = _T,
			UnlockAll = _F,
			MascotPick = "Tung Tung Sahur",
			MascotLink = "",
			WearMascot = _F,
			HeadLogo = "None",
			CustomLogo = "",
			RemoveEffects = _F,
			Fullbright = _F,
			FOVEnabled = _F,
			FOVVal = 70,
			Spectating = _F,
			SpectatePlayer = nil,
			HopTo = "Random",
			AntiAfk = _F,
		}
		for _, P in _ip(J) do
			O.MeterTimings[P] = 0
		end
		local P = {}
		local Q = {}
		local R = {
			WalkSpeed = nil,
			FOV = nil,
			CameraSubject = nil,
			Lighting = nil,
			DisabledEffects = {},
			NoCollideParts = {},
			RangePart = nil,
			ContestGui = nil,
			MeterGui = nil,
			PracticeModel = nil,
			LogoGui = nil,
			LastShootAt = 0,
			LastBlockAt = 0,
			LastStealAt = 0,
			LastAnkleAt = 0,
			LastSpotAt = 0,
			LastMacroPlay = 0,
		}
		local function T(U, fn, ...)
			local ok, V = _pc(fn, ...)
			if not ok and not Q[U] then
				Q[U] = _T
				warn("[KatalystHub:" .. I .. "] " .. _ts(U) .. ": " .. _ts(V))
			end
			return ok, V
		end
		local function U(V)
			local W = P[V]
			if W then
				if _tf(W) == "RBXScriptConnection" or (type(W) == "table" and type(W.Disconnect) == "function") then
					_pc(function()
						W:Disconnect()
					end)
				end
				P[V] = nil
			end
		end
		local function V()
			return F and F.Character or nil
		end
		local function W()
			local X = V()
			return X and (X:FindFirstChild("HumanoidRootPart") or X.PrimaryPart) or nil
		end
		local function X()
			local Y = V()
			return Y and Y:FindFirstChildOfClass("Humanoid") or nil
		end
		local function Y()
			return workspace and workspace.CurrentCamera or nil
		end
		local function Z(aa, ab, fn)
			U(aa)
			O[aa] = _T
			_tks(function()
				while O[aa] and not H.Unloaded do
					T("Loop:" .. aa, fn)
					_tkw(ab)
				end
			end)
		end
		local function aa(ab)
			local ac = o:FindFirstChild("Aero")
			local ad = ac and ac:FindFirstChild("AeroRemoteServices")
			return ad and ad:FindFirstChild(ab) or nil
		end
		local function ab(ac, ad, ...)
			local ae = aa(ac)
			local af = ae and ae:FindFirstChild(ad)
			if af and af:IsA("RemoteFunction") then
				return T("AeroInvoke:" .. ac .. "." .. ad, af.InvokeServer, af, ...)
			elseif af and af:IsA("RemoteEvent") then
				return T("AeroFire:" .. ac .. "." .. ad, af.FireServer, af, ...)
			end
			return _F, nil
		end
		local function ac(ad, ae)
			if not E then
				return
			end
			T("Key:" .. _ts(ad), function()
				E:SendKeyEvent(_T, ad, _F, game)
				if ae and ae > 0 then
					_tkw(ae)
				end
				E:SendKeyEvent(_F, ad, _F, game)
			end)
		end
		local function ad(ae)
			ae = ae or V()
			if not ae then
				return _F
			end
			if ae:GetAttribute("HasBall") == _T or ae:GetAttribute("Ball") == _T then
				return _T
			end
			return ae:FindFirstChild("BallHandle") ~= nil or ae:FindFirstChild("Basketball") ~= nil
		end
		local function ae()
			local af = W()
			if not af then
				return nil, math.huge
			end
			local ag, ah = nil, math.huge
			for _, ai in _ip(workspace:GetDescendants()) do
				if
					(ai:IsA("BasePart") or ai:IsA("Model")) and (
						ai.Name == "Hoop"
						or ai.Name == "Rim"
						or ai.Name == "Goal"
					)
				then
					local aj = ai:IsA("Model") and ai:GetPivot().Position or ai.Position
					local d = (aj - af.Position).Magnitude
					if d < ah then
						ah = d
						ag = aj
					end
				end
			end
			return ag, ah
		end
		local function af()
			local ag = W()
			if not ag then
				return nil, math.huge
			end
			local ah, ai = nil, math.huge
			for _, aj in _ip(workspace:GetDescendants()) do
				if aj:IsA("BasePart") and (aj.Name == "Basketball" or aj.Name == "Ball") then
					local d = (aj.Position - ag.Position).Magnitude
					if d < ai then
						ai = d
						ah = aj
					end
				end
			end
			return ah, ai
		end
		local function ag()
			local ah = {}
			for _, ai in _ip(e:GetPlayers()) do
				if ai ~= F then
					_tin(ah, ai.Name)
				end
			end
			table.sort(ah)
			return ah
		end
		local function ah()
			local ai = W()
			if not ai then
				return 0, nil
			end
			local aj = math.huge
			local ak = nil
			for _, al in _ip(e:GetPlayers()) do
				if al ~= F and al.Character then
					local am = F and F.Team ~= nil and al.Team == F.Team
					if not am then
						local r = al.Character:FindFirstChild("HumanoidRootPart")
						if r then
							local d = (r.Position - ai.Position).Magnitude
							if d < aj then
								aj = d
								ak = al
							end
						end
					end
				end
			end
			if not ak then
				return 0, nil
			end
			local al = _mc(_mf((1 - _mc((aj - 2) / 14, 0, 1)) * 100), 0, 100)
			return al, ak
		end
		local function ai(aj, ak)
			local al = aj and aj:FindFirstChildOfClass("Animator")
			local am = al and al:GetPlayingAnimationTracks() or (aj and aj:GetPlayingAnimationTracks())
			if type(am) ~= "table" then
				return _F
			end
			for _, an in _ip(am) do
				local ao = (an.Name or ""):lower()
				for _, kw in _ip(ak) do
					if ao:find(kw, 1, _T) then
						return _T
					end
				end
			end
			return _F
		end
		local function aj(ak)
			local al = W()
			local am = X()
			if not al or not am then
				return
			end
			local an = am.MoveDirection
			if an.Magnitude < 0.05 then
				an = al.CFrame.LookVector
			end
			local ao = _vn(an.X, 0, an.Z)
			if ao.Magnitude > 0.01 then
				ao = ao.Unit
				local v = al.AssemblyLinearVelocity
				al.AssemblyLinearVelocity = _vn(ao.X * ak, v.Y, ao.Z * ak)
			end
		end
		local function ak(al)
			_tks(function()
				for _, kc in _ip(al) do
					ac(kc, 0.05)
					_tkw(0.09)
				end
			end)
		end
		local function al(am, an, ao)
			if type(am) ~= "string" or not am:find("^https://discord%.com/api/webhooks/") then
				H:Notify({ Title = "Webhook", Description = "Paste your Discord webhook link first", Time = 3 })
				return
			end
			local ap = request or http_request or (syn and syn.request)
			if type(ap) ~= "function" then
				H:Notify({ Title = "Webhook", Description = "Your executor can't send webhooks", Time = 3 })
				return
			end
			T("Webhook", function()
				ap({
					Url = am,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = C:JSONEncode({ embeds = { { title = an, description = ao, color = 0xCF7DE3 } } }),
				})
			end)
		end
		local function am()
			if R.RangePart and R.RangePart.Parent then
				R.RangePart:Destroy()
			end
			R.RangePart = nil
			if R.ContestGui and R.ContestGui.Parent then
				R.ContestGui:Destroy()
			end
			R.ContestGui = nil
			if R.MeterGui and R.MeterGui.Parent then
				R.MeterGui:Destroy()
			end
			R.MeterGui = nil
			if R.LogoGui and R.LogoGui.Parent then
				R.LogoGui:Destroy()
			end
			R.LogoGui = nil
			if R.PracticeModel and R.PracticeModel.Parent then
				R.PracticeModel:Destroy()
			end
			R.PracticeModel = nil
		end
		local function an()
			local ao = X()
			if ao and R.WalkSpeed ~= nil then
				ao.WalkSpeed = R.WalkSpeed
				R.WalkSpeed = nil
			end
			for ap, aq in _pr(R.NoCollideParts) do
				if _tf(ap) == "Instance" and ap.Parent and ap:IsA("BasePart") then
					ap.CanCollide = aq
				end
			end
			table.clear(R.NoCollideParts)
			if R.Lighting then
				A.Brightness = R.Lighting.Brightness
				A.ClockTime = R.Lighting.ClockTime
				A.GlobalShadows = R.Lighting.GlobalShadows
				A.Ambient = R.Lighting.Ambient
				R.Lighting = nil
			end
			for ap, aq in _pr(R.DisabledEffects) do
				if _tf(ap) == "Instance" and ap.Parent then
					_pc(function()
						ap.Enabled = aq
					end)
				end
			end
			table.clear(R.DisabledEffects)
			local ap = Y()
			if ap then
				if R.FOV ~= nil then
					ap.FieldOfView = R.FOV
					R.FOV = nil
				end
				if R.CameraSubject then
					ap.CameraSubject = R.CameraSubject
					R.CameraSubject = nil
				elseif ao then
					ap.CameraSubject = ao
				end
			end
			_pc(function()
				if settings and settings():FindFirstChild("Network") then
					settings().Network.IncomingReplicationLag = 0
				end
			end)
		end
		local function ao(ap)
			T("ServerHop", function()
				local aq = (ap == "Smallest") and "Asc" or "Desc"
				local ar = _sf(
					"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
					game.PlaceId,
					aq
				)
				local ok, as = _pc(game.HttpGet, game, ar)
				if ok and type(as) == "string" then
					local au = C:JSONDecode(as)
					local av = (type(au) == "table" and au.data) or {}
					local aw = nil
					for _, ax in _ip(av) do
						if ax.id ~= game.JobId and (ax.playing or 0) < (ax.maxPlayers or 100) then
							if ap == "Smallest" or ap == "Fullest" then
								aw = ax
								break
							elseif ap == "Lowest Ping" then
								if not aw or (ax.ping or 9999) < (aw.ping or 9999) then
									aw = ax
								end
							else
								aw = ax
								break
							end
						end
					end
					if aw then
						B:TeleportToPlaceInstance(game.PlaceId, aw.id, F)
						return
					end
				end
				H:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
			end)
		end
		local ap = {}
		local aq = H:CreateWindow({
			Title = "KATALYST",
			SubTitle = "PRACTICAL BASKETBALL",
			ConfigFolder = "KatalystHub_Practical_Basketball",
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		aq:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Offense: Perfect Timing, Auto Calibrate, Custom Meter & Auto Shoot",
				"Dribble & Combos: Glide, Space Hesi, Move Recorder & Pass Link",
				"Defense & Auto Play: Auto Guard, Block, Rebound, Steal, Intercept & Auto Play",
				"Rec & Blacktop: Auto Ready, Tip-Off Timer, Blacktop Badge Farm & Webhooks",
			},
		})
		local ar = aq:AddCategory("Offense")
		local as = ar:AddTab("Perfect Timing", "target")
		ap.PerfectTimingTab = as
		local au = ar:AddTab("Auto Shoot", "crosshair")
		ap.AutoShootTab = au
		local av = ar:AddTab("Dribble", "footprints")
		ap.DribbleTab = av
		local aw = ar:AddTab("Combos", "keyboard")
		ap.CombosTab = aw
		local ax = ar:AddTab("Pass Link", "link")
		ap.PassLinkTab = ax
		local ay = aq:AddCategory("Defense & Auto")
		local az = ay:AddTab("Guard & Block", "shield")
		ap.BlockTab = az
		local aA = ay:AddTab("Auto Play", "play")
		ap.AutoPlayTab = aA
		local aB = ay:AddTab("Spots", "map-pin")
		ap.SpotsTab = aB
		local aC = ay:AddTab("Rec", "gamepad-2")
		ap.RecTab = aC
		local aD = ay:AddTab("Badge Farm", "trophy")
		ap.BadgeFarmTab = aD
		local aE = aq:AddCategory("Player & Visuals")
		local aF = aE:AddTab("Movement", "move")
		ap.MovementTab = aF
		local aG = aE:AddTab("Practice", "user")
		ap.PracticeTab = aG
		local aH = aE:AddTab("Identity", "user")
		ap.IdentityTab = aH
		local aI = aE:AddTab("Camera", "camera")
		ap.CameraTab = aI
		do
			local aJ = as:AddGroupbox("Perfect Timing", "target")
			aJ:AddLabel("Tune meter timing for your ping and build")
			aJ:AddToggle("PerfectTiming", {
				Text = "Perfect Timing",
				Description = "Greens every shot, hold and it lets go for you",
				Default = _F,
				Callback = function(aK)
					O.PerfectTiming = aK
					U("PerfectTiming")
					if aK then
						P.PerfectTiming = q.Heartbeat:Connect(function()
							local aL = F and F:FindFirstChildOfClass("PlayerGui")
							if not aL then
								return
							end
							for _, aM in _ip(aL:GetDescendants()) do
								if
									aM:IsA("GuiObject")
									and aM.Visible
									and (aM.Name == "Meter_Fill" or aM.Name == "MeterFill" or aM.Name:find("ShotMeter"))
								then
									local aN = aM:GetAttribute("MeterType") or "Vertical"
									local aO = O.MeterTimings[aN] or 0
									local aP = _mc(0.93 + (aO / 1000), 0.75, 0.99)
									local aQ = _mx(aM.Size.X.Scale, aM.Size.Y.Scale)
									if aQ >= aP then
										local aR = math.random(1, 100)
										if aR <= O.GreenChance then
											ab("MeterService", "UpdateGreenWindow", 1)
										end
										if E then
											E:SendKeyEvent(_F, Enum.KeyCode.E, _F, game)
											E:SendKeyEvent(_F, Enum.KeyCode.Space, _F, game)
										end
									end
								end
							end
						end)
					end
				end,
			})
			aJ:AddSlider("GreenChance", {
				Text = "Green Chance",
				Description = "How often it greens, the rest come out a little off",
				Default = 100,
				Min = 0,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(aK)
					O.GreenChance = _tn(aK) or 100
				end,
			})
			local aK = aJ:AddLabel("Last shot: --")
			O._LastShotLabel = aK
			as:AddGroupbox("Auto Calibrate", "sliders"):AddToggle("AutoCalibrate", {
				Text = "Auto Calibrate",
				Description = "Times your shots and moves each meter's timing by how far off the top it landed",
				Default = _F,
				Callback = function(aL)
					O.AutoCalibrate = aL
				end,
			})
			local aL = as:AddGroupbox("Meter Timing", "timer")
			aL:AddLabel("Late on a meter? Lower it. Early? Raise it")
			aL:AddButton({
				Text = "Reset Timing",
				Description = "Puts every meter back to 0",
				Callback = function()
					for _, aM in _ip(J) do
						O.MeterTimings[aM] = 0
						local aN = H.Options["Timing" .. aM]
						if aN and aN.SetValue then
							aN:SetValue(0, _T)
						end
					end
				end,
			})
			for _, aM in _ip(J) do
				aL:AddSlider("Timing" .. aM, {
					Text = aM,
					Description = "Late: lower it. Early: raise it",
					Default = 0,
					Min = -120,
					Max = 120,
					Decimals = 1,
					Suffix = "ms",
					Callback = function(aN)
						O.MeterTimings[aM] = _tn(aN) or 0
					end,
				})
			end
		end
		do
			local aJ = as:AddGroupbox("Custom Meter", "sliders")
			aJ:AddToggle("CustomMeter", {
				Text = "Custom Meter",
				Description = "Your own shot meter overlay",
				Default = _F,
				Callback = function(aK)
					O.CustomMeter = aK
					if not aK and R.MeterGui then
						R.MeterGui:Destroy()
						R.MeterGui = nil
					end
				end,
			})
			aJ:AddToggle("MeterHideGame", {
				Text = "Hide Game Meter",
				Description = "Hides the game's meter while yours is on",
				Default = _F,
				Callback = function(aK)
					O.MeterHideGame = aK
				end,
			})
			aJ:AddDropdown("MeterStyle", {
				Text = "Meter Style",
				Values = { "Neon", "Ice", "Gold", "Blood", "Ghost" },
				Default = "Neon",
				Callback = function(aK)
					O.MeterStyle = aK or "Neon"
					local aL = K[O.MeterStyle]
					if aL and R.MeterGui then
						local aM = R.MeterGui:FindFirstChild("MeterFill", _T)
						if aM and aM:IsA("Frame") then
							aM.BackgroundColor3 = aL.fill
						end
					end
				end,
			})
			aJ:AddDropdown("MeterShape", {
				Text = "Meter Shape",
				Values = { "Bar", "Vertical", "Ring" },
				Default = "Bar",
				Callback = function(aK)
					O.MeterShape = aK or "Bar"
				end,
			})
			aJ:AddSlider("MeterScale", {
				Text = "Meter Size",
				Description = "Bigger or smaller meter",
				Default = 1,
				Min = 0.5,
				Max = 2,
				Decimals = 2,
				Suffix = "x",
				Callback = function(aK)
					O.MeterScale = _tn(aK) or 1
				end,
			})
			aJ:AddDropdown("MeterWhere", {
				Text = "Meter Position",
				Description = "Where your meter sits",
				Values = { "Beside You", "Below", "Top" },
				Default = "Beside You",
				Callback = function(aK)
					O.MeterWhere = aK or "Beside You"
				end,
			})
		end
		do
			local aJ = au:AddGroupbox("Auto Shoot", "crosshair")
			local aK = aJ:AddToggle("AutoShoot", {
				Text = "Auto Shoot",
				Description = "Shoots once when in range, perfect timing releases",
				Default = _F,
				Callback = function(aL)
					O.AutoShoot = aL
					U("AutoShoot")
					if aL then
						P.AutoShoot = q.Heartbeat:Connect(function()
							local aM = W()
							if not aM or not ad() then
								return
							end
							local aN, aO = ae()
							if aN and aO <= O.ShootRange and (os.clock() - R.LastShootAt) > 1.2 then
								if O.AntiContest then
									local aP = ah()
									if aP > O.ContestMax then
										return
									end
								end
								R.LastShootAt = os.clock()
								ab("InputService", "Shoot")
								ac(Enum.KeyCode.E, 0.25)
							end
						end)
					end
				end,
			})
			H:BindKeybind(aK, { Mode = "Toggle" })
			aJ:AddSlider("ShootRange", {
				Text = "Range",
				Description = "Max distance from hoop to shoot",
				Default = 25,
				Min = 5,
				Max = 50,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(aL)
					O.ShootRange = _tn(aL) or 25
				end,
			})
			aJ:AddToggle("ShowRange", {
				Text = "Show Range",
				Description = "Shows range circle at nearest hoop",
				Default = _F,
				Callback = function(aL)
					O.ShowRange = aL
					U("ShowRange")
					if aL then
						P.ShowRange = q.RenderStepped:Connect(function()
							local aM = ae()
							if not aM then
								return
							end
							if not R.RangePart or not R.RangePart.Parent then
								local p = _iw("Part")
								p.Name = "_ZHRangeRing"
								p.Shape = Enum.PartType.Cylinder
								p.Anchored = _T
								p.CanCollide = _F
								p.CanQuery = _F
								p.Material = Enum.Material.ForceField
								p.Transparency = 0.65
								p.Color = _cr(207, 125, 227)
								p.Parent = workspace
								R.RangePart = p
							end
							local r = O.ShootRange * 2
							R.RangePart.Size = _vn(0.2, r, r)
							R.RangePart.CFrame = _cf(aM.X, 0.2, aM.Z) * _ca(0, 0, _mr(90))
						end)
					elseif R.RangePart then
						R.RangePart:Destroy()
						R.RangePart = nil
					end
				end,
			})
		end
		do
			local aJ = au:AddGroupbox("Anti Contest", "shield-alert")
			aJ:AddToggle("AntiContest", {
				Text = "Anti Contest",
				Description = "Won't shoot if an opponent is too close",
				Default = _F,
				Callback = function(aK)
					O.AntiContest = aK
				end,
			})
			aJ:AddSlider("ContestMax", {
				Text = "Max Contest",
				Description = "Won't shoot past this contest %",
				Default = 10,
				Min = 0,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(aK)
					O.ContestMax = _tn(aK) or 10
				end,
			})
			aJ:AddToggle("ShowContestPercent", {
				Text = "Show Contest %",
				Description = "Your contest % over your head when guarded",
				Default = _F,
				Callback = function(aK)
					O.ShowContestPercent = aK
					U("ShowContestPercent")
					if aK then
						P.ShowContestPercent = q.RenderStepped:Connect(function()
							local aL = V()
							local aM = aL and aL:FindFirstChild("Head")
							if not aM then
								return
							end
							if not R.ContestGui or R.ContestGui.Parent ~= aM then
								if R.ContestGui then
									R.ContestGui:Destroy()
								end
								local bb = _iw("BillboardGui")
								bb.Name = "_ZHContest"
								bb.Size = _uo(120, 32)
								bb.AlwaysOnTop = _T
								bb.Parent = aM
								local aN = _iw("TextLabel")
								aN.Name = "Label"
								aN.Size = _us(1, 1)
								aN.BackgroundTransparency = 1
								aN.Font = Enum.Font.GothamBold
								aN.TextStrokeTransparency = 0.2
								aN.Parent = bb
								R.ContestGui = bb
							end
							R.ContestGui.StudsOffset = _vn(0, O.ContestPercentHeight, 0)
							local aN = ah()
							local aO = R.ContestGui:FindFirstChild("Label")
							if aO and aO:IsA("TextLabel") then
								aO.TextSize = _mc(_mf(16 * (O.ContestPercentSize / 100)), 10, 36)
								aO.Text = _sf("%d%% Contested", aN)
								aO.TextColor3 = aN <= O.ContestMax and _cr(85, 255, 127) or _cr(255, 80, 80)
							end
						end)
					elseif R.ContestGui then
						R.ContestGui:Destroy()
						R.ContestGui = nil
					end
				end,
			})
			aJ:AddSlider("ContestPercentSize", {
				Text = "Contest Size",
				Description = "How big the contest % text is",
				Default = 100,
				Min = 20,
				Max = 150,
				Decimals = 0,
				Suffix = "%",
				Callback = function(aK)
					O.ContestPercentSize = _tn(aK) or 100
				end,
			})
			aJ:AddSlider("ContestPercentHeight", {
				Text = "Contest Height",
				Description = "How high over your head it sits",
				Default = 4.2,
				Min = 2,
				Max = 8,
				Decimals = 1,
				Suffix = " studs",
				Callback = function(aK)
					O.ContestPercentHeight = _tn(aK) or 4.2
				end,
			})
			aJ:AddToggle("ShowContest", {
				Text = "Show Contest Zone",
				Description = "Red when you're guarded, green when you're open",
				Default = _F,
				Callback = function(aK)
					O.ShowContest = aK
				end,
			})
		end
		do
			local aJ = au:AddGroupbox("Auto Self Lob", "rocket")
			aJ:AddSlider("LobRange", {
				Text = "Lob Range",
				Description = "How close to the hoop to self lob",
				Default = 15,
				Min = 4,
				Max = 30,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(aK)
					O.LobRange = _tn(aK) or 15
				end,
			})
			aJ:AddToggle("AutoSelfLob", {
				Text = "Auto Self Lob",
				Description = "Self alley-oop when close to hoop with ball",
				Default = _F,
				Callback = function(aK)
					O.AutoSelfLob = aK
					U("AutoSelfLob")
					if aK then
						P.AutoSelfLob = q.Heartbeat:Connect(function()
							if not ad() or (os.clock() - R.LastShootAt) < 1.2 then
								return
							end
							local _, aL = ae()
							if aL <= O.LobRange then
								R.LastShootAt = os.clock()
								ab("InputService", "SelfLob")
							end
						end)
					end
				end,
			})
		end
		do
			local aJ = au:AddGroupbox("Smart Jelly", "sparkles")
			aJ:AddSlider("JellyRange", {
				Text = "Jelly Range",
				Description = "How close to the hoop to jelly",
				Default = 12,
				Min = 3,
				Max = 25,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(aK)
					O.JellyRange = _tn(aK) or 12
				end,
			})
			aJ:AddToggle("SmartJelly", {
				Text = "Smart Jelly",
				Description = "Double space jelly finish, perfect timing releases",
				Default = _F,
				Callback = function(aK)
					O.SmartJelly = aK
					U("SmartJelly")
					if aK then
						P.SmartJelly = q.Heartbeat:Connect(function()
							if not ad() or (os.clock() - R.LastShootAt) < 1.2 then
								return
							end
							local _, aL = ae()
							if aL <= O.JellyRange then
								R.LastShootAt = os.clock()
								ac(Enum.KeyCode.Space, 0.04)
								_tkw(0.08)
								ac(Enum.KeyCode.Space, 0.04)
							end
						end)
					end
				end,
			})
		end
		do
			local aJ = au:AddGroupbox("Shot Glide", "wind")
			aJ:AddToggle("ShotGlide", {
				Text = "Shot Glide",
				Description = "Step backs and fadeaways go further",
				Default = _F,
				Callback = function(aK)
					O.ShotGlide = aK
					U("ShotGlide")
					if aK then
						P.ShotGlide = q.Heartbeat:Connect(function()
							local aL = X()
							if aL and ai(aL, { "fade", "stepback", "shoot", "jumper" }) then
								aj(O.ShotGlideSpeed)
							end
						end)
					end
				end,
			})
			aJ:AddSlider("ShotGlideSpeed", {
				Text = "Shot Glide Speed",
				Description = "How far shots slide you",
				Default = 14,
				Min = 10,
				Max = 14,
				Decimals = 1,
				Callback = function(aK)
					O.ShotGlideSpeed = _tn(aK) or 14
				end,
			})
		end
		do
			local aJ = au:AddGroupbox("Shot Height", "arrow-up")
			aJ:AddToggle("DunkHeight", {
				Text = "Dunk Height",
				Description = "Your dunks go way up",
				Default = _F,
				Callback = function(aK)
					O.DunkHeight = aK
					U("DunkHeight")
					if aK then
						P.DunkHeight = q.Heartbeat:Connect(function()
							local aL = X()
							local aM = W()
							if aL and aM and ai(aL, { "dunk" }) then
								local v = aM.AssemblyLinearVelocity
								if v.Y > 2 then
									aM.AssemblyLinearVelocity = _vn(v.X, _mx(v.Y, O.DunkHeightStuds), v.Z)
								end
							end
						end)
					end
				end,
			})
			aJ:AddSlider("DunkHeightStuds", {
				Text = "Height",
				Description = "How high your dunks go",
				Default = 40,
				Min = 5,
				Max = 1000,
				Decimals = 1,
				Callback = function(aK)
					O.DunkHeightStuds = _tn(aK) or 40
				end,
			})
			aJ:AddToggle("JumperHeight", {
				Text = "Jump Shot Height",
				Description = "Your jumpers go way up",
				Default = _F,
				Callback = function(aK)
					O.JumperHeight = aK
					U("JumperHeight")
					if aK then
						P.JumperHeight = q.Heartbeat:Connect(function()
							local aL = X()
							local aM = W()
							if aL and aM and ai(aL, { "shoot", "jumper", "fade" }) then
								local v = aM.AssemblyLinearVelocity
								if v.Y > 2 then
									aM.AssemblyLinearVelocity = _vn(v.X, _mx(v.Y, O.JumperHeightStuds), v.Z)
								end
							end
						end)
					end
				end,
			})
			aJ:AddSlider("JumperHeightStuds", {
				Text = "Shot Height",
				Description = "How high your jumpers go",
				Default = 40,
				Min = 5,
				Max = 1000,
				Decimals = 1,
				Callback = function(aK)
					O.JumperHeightStuds = _tn(aK) or 40
				end,
			})
		end
		do
			local aJ = av:AddGroupbox("Dribble Glide", "wind")
			aJ:AddToggle("DribbleGlide", {
				Text = "Dribble Glide",
				Description = "Dribble moves carry you further",
				Default = _F,
				Callback = function(aK)
					O.DribbleGlide = aK
					U("DribbleGlide")
					if aK then
						P.DribbleGlide = q.Heartbeat:Connect(function()
							local aL = X()
							if aL and ai(aL, { "dribble", "cross", "hesi", "spin", "btb" }) then
								aj(O.GlideSpeed)
							end
						end)
					end
				end,
			})
			aJ:AddSlider("GlideSpeed", {
				Text = "Glide Speed",
				Description = "How far dribble moves slide you",
				Default = 14,
				Min = 10,
				Max = 20,
				Decimals = 1,
				Callback = function(aK)
					O.GlideSpeed = _tn(aK) or 14
				end,
			})
		end
		do
			local aJ = av:AddGroupbox("Gather Glide", "footprints")
			aJ:AddToggle("GatherGlide", {
				Text = "Gather Glide",
				Description = "Euro steps, hop backs and side hops go further",
				Default = _F,
				Callback = function(aK)
					O.GatherGlide = aK
					U("GatherGlide")
					if aK then
						P.GatherGlide = q.Heartbeat:Connect(function()
							local aL = X()
							if aL and ai(aL, { "euro", "hop", "gather", "spin" }) then
								aj(O.GatherGlideSpeed)
							end
						end)
					end
				end,
			})
			aJ:AddSlider("GatherGlideSpeed", {
				Text = "Gather Glide Speed",
				Description = "How far gathers slide you",
				Default = 14,
				Min = 10,
				Max = 14,
				Decimals = 1,
				Callback = function(aK)
					O.GatherGlideSpeed = _tn(aK) or 14
				end,
			})
		end
		do
			local aJ = av:AddGroupbox("Auto Ankle Breaker", "zap")
			aJ:AddToggle("AutoAnkle", {
				Text = "Auto Ankle Breaker",
				Description = "Auto ankle breaks nearby players",
				Default = _F,
				Callback = function(aK)
					O.AutoAnkle = aK
					U("AutoAnkle")
					if aK then
						P.AutoAnkle = q.Heartbeat:Connect(function()
							if not ad() or (os.clock() - R.LastAnkleAt) < 0.7 then
								return
							end
							local _, aL = ah()
							local aM = W()
							local aN = aL and aL.Character and aL.Character:FindFirstChild("HumanoidRootPart")
							if aM and aN and (aN.Position - aM.Position).Magnitude <= O.AnkleRange then
								R.LastAnkleAt = os.clock()
								ak({ Enum.KeyCode.Z, Enum.KeyCode.C })
							end
						end)
					end
				end,
			})
			aJ:AddSlider("AnkleRange", {
				Text = "Range",
				Description = "Max distance to trigger",
				Default = 15,
				Min = 5,
				Max = 30,
				Decimals = 1,
				Suffix = " studs",
				Callback = function(aK)
					O.AnkleRange = _tn(aK) or 15
				end,
			})
		end
		do
			local aJ = av:AddGroupbox("Dribble Speed", "gauge")
			aJ:AddToggle("DribbleSpeedOn", {
				Text = "Dribble Speed",
				Description = "Your moves come out sooner and chain with no gap",
				Default = _F,
				Callback = function(aK)
					O.DribbleSpeedOn = aK
					U("DribbleSpeedOn")
					if aK then
						P.DribbleSpeedOn = q.Heartbeat:Connect(function()
							local aL = X()
							local aM = aL and aL:FindFirstChildOfClass("Animator")
							if aM then
								for _, tr in _ip(aM:GetPlayingAnimationTracks()) do
									local n = (tr.Name or ""):lower()
									if n:find("dribble") or n:find("cross") or n:find("hesi") or n:find("spin") then
										_pc(tr.AdjustSpeed, tr, O.DribbleSpeedMult)
									end
								end
							end
						end)
					end
				end,
			})
			aJ:AddSlider("DribbleSpeedMult", {
				Text = "Speed",
				Description = "How much sooner your move keys go out",
				Default = 1.5,
				Min = 1,
				Max = 3,
				Decimals = 2,
				Suffix = "x",
				Callback = function(aK)
					O.DribbleSpeedMult = _tn(aK) or 1.5
				end,
			})
			aJ:AddToggle("DribbleSpeedChain", {
				Text = "Chain Moves",
				Description = "A move pressed during a move cuts in as early as the game takes it",
				Default = _T,
				Callback = function(aK)
					O.DribbleSpeedChain = aK
				end,
			})
		end
		do
			local aJ = av:AddGroupbox("Space Hesi", "space")
			aJ:AddToggle("SpaceHesi", {
				Text = "Space Hesi",
				Description = "A missed dunk on Space is a move, not a jumper",
				Default = _F,
				Callback = function(aK)
					O.SpaceHesi = aK
					U("SpaceHesi")
					if aK then
						P.SpaceHesi = z.InputBegan:Connect(function(aL, aM)
							if aM or aL.KeyCode ~= Enum.KeyCode.Space or not ad() then
								return
							end
							local _, aN = ae()
							local aO = z:IsKeyDown(Enum.KeyCode.LeftShift)
							local aP = (O.SpaceHesiWhen == "Too Far To Finish" and aN > O.SpaceHesiRange)
								or (O.SpaceHesiWhen == "Not Sprinting" and not aO)
								or (O.SpaceHesiWhen == "Either" and (aN > O.SpaceHesiRange or not aO))
							if aP then
								ac(Enum.KeyCode.X, 0.03)
							end
						end)
					end
				end,
			})
			aJ:AddDropdown("SpaceHesiWhen", {
				Text = "When",
				Description = "What counts as a missed dunk",
				Values = { "Too Far To Finish", "Not Sprinting", "Either" },
				Default = "Too Far To Finish",
				Callback = function(aK)
					O.SpaceHesiWhen = aK or "Too Far To Finish"
				end,
			})
			aJ:AddSlider("SpaceHesiRange", {
				Text = "Finish Range",
				Description = "Further than this from the rim, Space does the move",
				Default = 14,
				Min = 6,
				Max = 30,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(aK)
					O.SpaceHesiRange = _tn(aK) or 14
				end,
			})
			aJ:AddDropdown("SpaceHesiMove", {
				Text = "Move",
				Description = "What Space does instead",
				Values = N,
				Default = "Hesitation",
				Callback = function(aK)
					O.SpaceHesiMove = aK or "Hesitation"
				end,
			})
		end
		do
			local aJ = aw:AddGroupbox("Signature Moves", "keyboard")
			local aK = {
				{ id = "M_SpinGather", name = "Spin Gather", desc = "Spin gather", keys = {
					Enum.KeyCode.Z,
					Enum.KeyCode.X,
				} },
				{ id = "M_EuroStep", name = "Euro Step", desc = "Euro step", keys = { Enum.KeyCode.C, Enum.KeyCode.X } },
				{ id = "M_HopStepBack", name = "Hop Step-Back", desc = "Hop step-back", keys = {
					Enum.KeyCode.V,
					Enum.KeyCode.C,
				} },
				{
					id = "M_SideStepRight",
					name = "Side Step Right",
					desc = "Side step right",
					keys = { Enum.KeyCode.E, Enum.KeyCode.D },
				},
				{ id = "M_SideStepLeft", name = "Side Step Left", desc = "Side step left", keys = {
					Enum.KeyCode.E,
					Enum.KeyCode.A,
				} },
				{
					id = "M_HaloDribble",
					name = "Halo Dribble",
					desc = "Does the cool TikTok dribble",
					keys = { Enum.KeyCode.Z, Enum.KeyCode.C, Enum.KeyCode.X },
				},
			}
			for _, aL in _ip(aK) do
				local aM = aJ:AddToggle(aL.id, {
					Text = aL.name,
					Description = aL.desc,
					Default = _F,
					Callback = function(aN)
						O[aL.id] = aN
						if aN then
							ak(aL.keys)
						end
					end,
				})
				H:BindKeybind(aM, { Mode = "Hold" })
			end
			aJ:AddDropdown("HaloFinish", {
				Text = "Halo Finish",
				Description = "What it does as the halo ends",
				Values = { "None", "Shot", "Fade" },
				Default = "None",
				Callback = function(aL)
					O.HaloFinish = aL or "None"
				end,
			})
		end
		do
			local aJ = aw:AddGroupbox("Move Recorder", "circle-dot")
			local aK = aJ:AddLabel("Macro: nothing recorded")
			local aL = aJ:AddToggle("MacroRecord", {
				Text = "Record Moves",
				Description = "On, then play: your moves are recorded until you turn it off",
				Default = _F,
				Callback = function(aM)
					O.MacroRecord = aM
					U("MacroRecord")
					if aM then
						O.RecordedMacro = {}
						local aN = os.clock()
						aK:SetText("Recording... do your moves")
						P.MacroRecord = z.InputBegan:Connect(function(aO, aP)
							if aP or aO.KeyCode == Enum.KeyCode.Unknown then
								return
							end
							if
								not O.MacroShots and (aO.KeyCode == Enum.KeyCode.E or aO.KeyCode == Enum.KeyCode.Space)
							then
								return
							end
							_tin(O.RecordedMacro, { dt = os.clock() - aN, key = aO.KeyCode })
							aK:SetText(_sf("Recording... %d inputs", #O.RecordedMacro))
						end)
					else
						aK:SetText(_sf("Macro: %d inputs recorded", #O.RecordedMacro))
					end
				end,
			})
			H:BindKeybind(aL, { Mode = "Toggle" })
			local function aM()
				if #O.RecordedMacro == 0 then
					H:Notify({ Title = "Macro", Description = "Record a macro first", Time = 3 })
					return
				end
				_tks(function()
					local aN = 0
					for _, aO in _ip(O.RecordedMacro) do
						if (not O.MacroPlay and not O.MacroLoop) or H.Unloaded then
							break
						end
						local aP = _mx(0, (aO.dt - aN) / _mx(O.MacroSpeed, 0.2))
						aN = aO.dt
						if aP > 0 then
							_tkw(aP)
						end
						if not O.MacroBallOnly or ad() then
							ac(aO.key, 0.04)
						end
					end
				end)
			end
			local aN = aJ:AddToggle("MacroPlay", {
				Text = "Play Macro",
				Description = "Plays what you recorded, set a key on the cog",
				Default = _F,
				Callback = function(aO)
					O.MacroPlay = aO
					if aO then
						aM()
					end
				end,
			})
			H:BindKeybind(aN, { Mode = "Hold" })
			local aO = aJ:AddToggle("MacroLoop", {
				Text = "Loop Macro",
				Description = "Plays it over and over until you turn this off",
				Default = _F,
				Callback = function(aP)
					O.MacroLoop = aP
					if aP then
						Z("MacroLoop", 0.25, function()
							if #O.RecordedMacro == 0 then
								return
							end
							local aQ = 0
							for _, aR in _ip(O.RecordedMacro) do
								if not O.MacroLoop or H.Unloaded then
									break
								end
								local aS = _mx(0, (aR.dt - aQ) / _mx(O.MacroSpeed, 0.2))
								aQ = aR.dt
								if aS > 0 then
									_tkw(aS)
								end
								if not O.MacroBallOnly or ad() then
									ac(aR.key, 0.04)
								end
							end
						end)
					else
						U("MacroLoop")
					end
				end,
			})
			H:BindKeybind(aO, { Mode = "Toggle" })
			aJ:AddButton({
				Text = "Stop Macro",
				Description = "Stops a macro that's playing",
				Callback = function()
					O.MacroPlay = _F
					O.MacroLoop = _F
					U("MacroLoop")
				end,
			})
			aJ:AddToggle("MacroShots", {
				Text = "Record Shots & Jumps",
				Description = "Your shots, finishes and jumps go in the macro too",
				Default = _T,
				Callback = function(aP)
					O.MacroShots = aP
				end,
			})
			aJ:AddToggle("MacroBallOnly", {
				Text = "Moves Only With The Ball",
				Description = "Skips the dribble moves when you haven't got the ball",
				Default = _T,
				Callback = function(aP)
					O.MacroBallOnly = aP
				end,
			})
			aJ:AddSlider("MacroSpeed", {
				Text = "Playback Speed",
				Description = "1x is how you did it",
				Default = 1,
				Min = 0.5,
				Max = 2.5,
				Decimals = 2,
				Suffix = "x",
				Callback = function(aP)
					O.MacroSpeed = _tn(aP) or 1
				end,
			})
		end
		do
			local aJ = aw:AddGroupbox("Saved Macros", "save")
			aJ:AddInput("MacroName", {
				Text = "Name",
				Description = "What to save the macro as",
				Default = "",
				Placeholder = "my combo",
				Callback = function(aK)
					O.MacroName = _ts(aK or "")
				end,
			})
			local aK = aJ:AddDropdown("MacroPick", {
				Text = "Saved Macro",
				Description = "Your saved macros",
				Values = {},
				Callback = function(aL)
					O.MacroPick = aL
				end,
			})
			local function aL()
				local aM = {}
				for k in _pr(O.SavedMacros) do
					_tin(aM, k)
				end
				table.sort(aM)
				aK:SetValues(aM)
			end
			aJ:AddButton({
				Text = "Save Macro",
				Description = "Saves what you recorded under the name",
				Callback = function()
					local aM = O.MacroName ~= "" and O.MacroName or ("Macro_" .. _ts(_mf(os.clock())))
					O.SavedMacros[aM] = table.clone(O.RecordedMacro)
					aL()
					H:Notify({ Title = "Saved Macros", Description = "Saved " .. aM, Time = 2 })
				end,
			})
			aJ:AddButton({
				Text = "Load Macro",
				Description = "Loads the one you picked, ready to play",
				Callback = function()
					if O.MacroPick and O.SavedMacros[O.MacroPick] then
						O.RecordedMacro = table.clone(O.SavedMacros[O.MacroPick])
						H:Notify({ Title = "Saved Macros", Description = "Loaded " .. O.MacroPick, Time = 2 })
					end
				end,
			})
			aJ:AddButton({
				Text = "Delete Macro",
				Description = "Deletes the one you picked",
				Callback = function()
					if O.MacroPick and O.SavedMacros[O.MacroPick] then
						O.SavedMacros[O.MacroPick] = nil
						O.MacroPick = nil
						aL()
					end
				end,
			})
		end
		do
			local aJ = ax:AddGroupbox("Pass Link", "link")
			aJ:AddToggle("PassLink", {
				Text = "Pass Link",
				Description = "Passes to your linked teammate when they call for it",
				Default = _F,
				Callback = function(aK)
					O.PassLink = aK
					U("PassLink")
					if aK then
						P.PassLink = q.Heartbeat:Connect(function()
							if not ad() or not O.PassLinkPlayer then
								return
							end
							local aL = e:FindFirstChild(O.PassLinkPlayer)
							if aL and aL.Character and aL.Character:GetAttribute("CallingPass") == _T then
								ab("InputService", "Pass", aL, O.PassLinkType)
							end
						end)
					end
				end,
			})
			local aK = aJ:AddDropdown("PassLinkPlayer", {
				Text = "Linked Player",
				Description = "Your teammate with the script (they pick you too)",
				Values = ag(),
				Callback = function(aL)
					O.PassLinkPlayer = aL
				end,
			})
			P.PassPlayerAdded = e.PlayerAdded:Connect(function()
				aK:SetValues(ag())
			end)
			P.PassPlayerRemoving = e.PlayerRemoving:Connect(function()
				aK:SetValues(ag())
			end)
			aJ:AddDropdown("PassLinkType", {
				Text = "Pass Type",
				Description = "How the ball gets to them",
				Values = { "Chest", "Lob" },
				Default = "Chest",
				Callback = function(aL)
					O.PassLinkType = aL or "Chest"
				end,
			})
			local aL = aJ:AddToggle("PassLinkCall", {
				Text = "Call For Pass",
				Description = "Asks your linked teammate for the ball",
				Default = _F,
				Callback = function(aM)
					O.PassLinkCall = aM
					local aN = V()
					if aN then
						aN:SetAttribute("CallingPass", aM)
					end
				end,
			})
			H:BindKeybind(aL, { Mode = "Hold" })
		end
		do
			local aJ = az:AddGroupbox("Auto Guard", "shield")
			aJ:AddToggle("AutoGuard", {
				Text = "Auto Guard",
				Description = "Stays on the player you pick or the ball handler",
				Default = _F,
				Callback = function(aK)
					O.AutoGuard = aK
					U("AutoGuard")
					if aK then
						P.AutoGuard = q.Heartbeat:Connect(function()
							local aL = W()
							local aM = X()
							if not aL or not aM or ad() then
								return
							end
							local aN, aO = nil, math.huge
							for _, aP in _ip(e:GetPlayers()) do
								if aP ~= F and aP.Character then
									local aQ = O.GuardTeamCheck and F and F.Team ~= nil and aP.Team == F.Team
									if not aQ and (not O.GuardBallOnly or ad(aP.Character)) then
										local r = aP.Character:FindFirstChild("HumanoidRootPart")
										if r then
											local d = (r.Position - aL.Position).Magnitude
											if d < aO then
												aO = d
												aN = r
											end
										end
									end
								end
							end
							if aN then
								local aP = ae()
								local aQ = aN.Position + aN.CFrame.LookVector * O.GuardDist
								if aP then
									local aR = _vn(aP.X - aN.Position.X, 0, aP.Z - aN.Position.Z)
									if aR.Magnitude > 0.1 then
										aQ = aN.Position + aR.Unit * O.GuardDist
									end
								end
								local aR = _vn(aQ.X - aL.Position.X, 0, aQ.Z - aL.Position.Z)
								if aR.Magnitude > 1.0 then
									aM:Move(aR.Unit, _F)
								else
									aM:Move(_V3.zero, _F)
								end
							end
						end)
					else
						local aL = X()
						if aL then
							aL:Move(_V3.zero, _F)
						end
					end
				end,
			})
			aJ:AddToggle("GuardBallOnly", {
				Text = "Guard Ball Only",
				Description = "Only guard the player with the ball",
				Default = _T,
				Callback = function(v)
					O.GuardBallOnly = v
				end,
			})
			aJ:AddToggle("GuardTeamCheck", {
				Text = "Team Check",
				Description = "Don't guard teammates",
				Default = _T,
				Callback = function(v)
					O.GuardTeamCheck = v
				end,
			})
			aJ:AddSlider("GuardDist", {
				Text = "Guard Distance",
				Default = 5,
				Min = 2,
				Max = 12,
				Decimals = 1,
				Suffix = " studs",
				Callback = function(v)
					O.GuardDist = _tn(v) or 5
				end,
			})
			aJ:AddToggle("GuardAutoG", {
				Text = "Auto Hold G",
				Description = "Guards in stance automatically",
				Default = _F,
				Callback = function(v)
					O.GuardAutoG = v
					if E then
						E:SendKeyEvent(v, Enum.KeyCode.G, _F, game)
					end
				end,
			})
			aJ:AddToggle("GuardLegit", {
				Text = "Humanize Guard",
				Description = "Guards like a person: eased in and slightly delayed",
				Default = _F,
				Callback = function(v)
					O.GuardLegit = v
				end,
			})
		end
		do
			local aJ = az:AddGroupbox("Block, Rebound & Steal", "hand")
			aJ:AddToggle("AutoBlock", {
				Text = "Auto Block",
				Description = "Auto blocks nearby shots, ignores pump fakes",
				Default = _F,
				Callback = function(aK)
					O.AutoBlock = aK
					U("AutoBlock")
					if aK then
						P.AutoBlock = q.Heartbeat:Connect(function()
							local aL = W()
							if not aL or (os.clock() - R.LastBlockAt) < 0.8 then
								return
							end
							for _, aM in _ip(e:GetPlayers()) do
								if aM ~= F and aM.Character then
									local aN = O.BlockTeamCheck and F and F.Team ~= nil and aM.Team == F.Team
									if not aN then
										local r = aM.Character:FindFirstChild("HumanoidRootPart")
										local h = aM.Character:FindFirstChildOfClass("Humanoid")
										if r and h and (r.Position - aL.Position).Magnitude <= O.BlockRange then
											if ai(h, { "shoot", "jumper", "dunk", "layup", "fade" }) then
												R.LastBlockAt = os.clock()
												_tkd(O.BlockDelay, function()
													if O.AutoBlock then
														ac(Enum.KeyCode.Space, 0.05)
													end
												end)
												break
											end
										end
									end
								end
							end
						end)
					end
				end,
			})
			aJ:AddSlider("BlockRange", {
				Text = "Block Range",
				Description = "Max distance to auto block",
				Default = 12,
				Min = 4,
				Max = 25,
				Decimals = 1,
				Suffix = " studs",
				Callback = function(v)
					O.BlockRange = _tn(v) or 12
				end,
			})
			aJ:AddSlider("BlockDelay", {
				Text = "Block Delay",
				Default = 0.08,
				Min = 0,
				Max = 0.5,
				Decimals = 2,
				Suffix = "s",
				Callback = function(v)
					O.BlockDelay = _tn(v) or 0.08
				end,
			})
			aJ:AddToggle("BlockTeamCheck", {
				Text = "Team Check",
				Description = "Don't block teammates",
				Default = _T,
				Callback = function(v)
					O.BlockTeamCheck = v
				end,
			})
			aJ:AddToggle("AutoRebound", {
				Text = "Auto Rebound",
				Default = _F,
				Callback = function(aK)
					O.AutoRebound = aK
					U("AutoRebound")
					if aK then
						P.AutoRebound = q.Heartbeat:Connect(function()
							local aL = W()
							local aM, aN = af()
							if aL and aM and aN <= O.ReboundRange and aM.Position.Y > aL.Position.Y + 3 then
								ac(Enum.KeyCode.Space, 0.05)
							end
						end)
					end
				end,
			})
			aJ:AddSlider("ReboundRange", {
				Text = "Rebound Range",
				Description = "How far it goes for a rebound",
				Default = 18,
				Min = 5,
				Max = 35,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(v)
					O.ReboundRange = _tn(v) or 18
				end,
			})
			aJ:AddToggle("AutoSteal", {
				Text = "Auto Steal",
				Description = "Goes for the steal when you're close",
				Default = _F,
				Callback = function(aK)
					O.AutoSteal = aK
					U("AutoSteal")
					if aK then
						P.AutoSteal = q.Heartbeat:Connect(function()
							local aL = W()
							if not aL or ad() or (os.clock() - R.LastStealAt) < 0.7 then
								return
							end
							local _, aM = ah()
							local r = aM and aM.Character and aM.Character:FindFirstChild("HumanoidRootPart")
							if r and ad(aM.Character) and (r.Position - aL.Position).Magnitude <= O.StealRange then
								R.LastStealAt = os.clock()
								ac(Enum.KeyCode.F, 0.04)
							end
						end)
					end
				end,
			})
			aJ:AddSlider("StealRange", {
				Text = "Steal Range",
				Default = 7,
				Min = 3,
				Max = 12,
				Decimals = 1,
				Suffix = " studs",
				Callback = function(v)
					O.StealRange = _tn(v) or 7
				end,
			})
		end
		do
			local aJ = az:AddGroupbox("Auto Intercept", "hand")
			aJ:AddToggle("AutoIntercept", {
				Text = "Auto Intercept",
				Description = "Reaches for passes thrown near you or over you",
				Default = _F,
				Callback = function(aK)
					O.AutoIntercept = aK
					U("AutoIntercept")
					if aK then
						P.AutoIntercept = q.Heartbeat:Connect(function()
							local aL = W()
							local aM, aN = af()
							if aL and aM and aN <= O.InterceptRange and aM.AssemblyLinearVelocity.Magnitude > 18 then
								ac(Enum.KeyCode.F, 0.04)
							end
						end)
					end
				end,
			})
			aJ:AddSlider("InterceptRange", {
				Text = "Reach Range",
				Description = "How close a pass has to come to you",
				Default = 4,
				Min = 2,
				Max = 10,
				Decimals = 1,
				Suffix = " studs",
				Callback = function(v)
					O.InterceptRange = _tn(v) or 4
				end,
			})
			aJ:AddToggle("InterceptEarly", {
				Text = "Reach Early",
				Description = "Also reaches as he winds up, when he's within 10 studs",
				Default = _F,
				Callback = function(v)
					O.InterceptEarly = v
				end,
			})
			aJ:AddToggle("LaneSteal", {
				Text = "Lane Steals",
				Description = "Sprints onto a pass's line to pick it off",
				Default = _F,
				Callback = function(v)
					O.LaneSteal = v
				end,
			})
			aJ:AddSlider("LaneStealRange", {
				Text = "Lane Range",
				Description = "How far it leaves its spot to jump a lane",
				Default = 10,
				Min = 4,
				Max = 25,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(v)
					O.LaneStealRange = _tn(v) or 10
				end,
			})
		end
		do
			local aJ = aA:AddGroupbox("Auto Play", "play")
			local aK = aJ:AddToggle("AutoPlay", {
				Text = "Auto Play",
				Description = "Plays for you: scores with the ball, guards without it",
				Default = _F,
				Callback = function(aL)
					O.AutoPlay = aL
					U("AutoPlay")
					if aL then
						P.AutoPlay = q.Heartbeat:Connect(function()
							local aM = W()
							local aN = X()
							if not aM or not aN then
								return
							end
							if ad() then
								local aO, aP = ae()
								if aO then
									if aP > O.ShootRange then
										local aQ = _vn(aO.X - aM.Position.X, 0, aO.Z - aM.Position.Z)
										if aQ.Magnitude > 0.1 then
											aN:Move(aQ.Unit, _F)
										end
									elseif (os.clock() - R.LastShootAt) > 1.5 then
										R.LastShootAt = os.clock()
										ab("InputService", "Shoot")
									end
								end
							else
								local aO, aP = af()
								if aO and aP < 30 then
									local aQ = _vn(aO.Position.X - aM.Position.X, 0, aO.Position.Z - aM.Position.Z)
									if aQ.Magnitude > 1 then
										aN:Move(aQ.Unit, _F)
									end
								end
							end
						end)
					else
						local aM = X()
						if aM then
							aM:Move(_V3.zero, _F)
						end
					end
				end,
			})
			H:BindKeybind(aK, { Mode = "Toggle" })
			aJ:AddToggle("AutoTakeover", {
				Text = "Auto Takeover",
				Description = "Activates takeover automatically when ready",
				Default = _F,
				Callback = function(v)
					O.AutoTakeover = v
				end,
			})
			aJ:AddSlider("AP_DriveDunk", {
				Text = "Dunk Frequency",
				Default = 50,
				Min = 0,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					O.AP_DriveDunk = _tn(v) or 50
				end,
			})
			aJ:AddSlider("AP_MidChance", {
				Text = "Midrange Frequency",
				Default = 35,
				Min = 0,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					O.AP_MidChance = _tn(v) or 35
				end,
			})
			aJ:AddSlider("AP_ReboundDelay", {
				Text = "Rebound Delay",
				Default = 0.15,
				Min = 0,
				Max = 1,
				Decimals = 2,
				Suffix = "s",
				Callback = function(v)
					O.AP_ReboundDelay = _tn(v) or 0.15
				end,
			})
		end
		do
			local aJ = aB:AddGroupbox("Auto Spot", "map-pin")
			aJ:AddToggle("AutoSpot", {
				Text = "Auto Steal Spot",
				Description = "Automatically moves onto open court spots",
				Default = _F,
				Callback = function(aK)
					O.AutoSpot = aK
					if aK then
						Z("AutoSpot", 0.5, function()
							local aL = W()
							local aM = X()
							if not aL or not aM then
								return
							end
							for _, aN in _ip(workspace:GetDescendants()) do
								if
									aN:IsA("BasePart") and (aN.Name:find("Spot") or aN:GetAttribute("SpotType") ~= nil)
								then
									local d = (aN.Position - aL.Position).Magnitude
									if d < 120 and d > 2 then
										aM:MoveTo(aN.Position)
										break
									end
								end
							end
						end)
					else
						U("AutoSpot")
					end
				end,
			})
		end
		do
			local aJ = aC:AddGroupbox("Auto Rec", "gamepad-2")
			aJ:AddToggle("AutoRecReady", {
				Text = "Auto Ready",
				Description = "Joins the Rec queue and readies up",
				Default = _F,
				Callback = function(aK)
					O.AutoRecReady = aK
					if aK then
						Z("AutoRecReady", 2.0, function()
							ab("QueueService", "Ready", _T)
						end)
					else
						U("AutoRecReady")
					end
				end,
			})
			aJ:AddToggle("AutoLeaveRec", {
				Text = "Auto Leave Rec",
				Description = "Teleports you out when the game ends",
				Default = _F,
				Callback = function(aK)
					O.AutoLeaveRec = aK
					U("AutoLeaveRec")
					if aK then
						P.AutoLeaveRec = workspace:GetAttributeChangedSignal("GameOver"):Connect(function()
							if workspace:GetAttribute("GameOver") == _T then
								_tkd(O.AutoLeaveRecDelay, function()
									if O.AutoLeaveRec then
										ab("InterfaceService", "JoinPlace", "Lobby")
									end
								end)
							end
						end)
					end
				end,
			})
			aJ:AddSlider("AutoLeaveRecDelay", {
				Text = "Leave After",
				Description = "Seconds after the game ends",
				Default = 5,
				Min = 0,
				Max = 30,
				Decimals = 0,
				Suffix = "s",
				Callback = function(v)
					O.AutoLeaveRecDelay = _tn(v) or 5
				end,
			})
			aJ:AddToggle("AutoJumpBall", {
				Text = "Auto Jump Ball",
				Description = "Jumps the tip-off for you, timed to the toss and your ping",
				Default = _F,
				Callback = function(aK)
					O.AutoJumpBall = aK
					U("AutoJumpBall")
					if aK then
						P.AutoJumpBall = q.Heartbeat:Connect(function()
							local aL, aM = af()
							if aL and aM < 25 and aL.AssemblyLinearVelocity.Y > 8 then
								ac(Enum.KeyCode.Space, 0.05)
							end
						end)
					end
				end,
			})
			aJ:AddDropdown("JumpBallMode", {
				Text = "Jump Ball Mode",
				Values = { "Referee Toss", "Ball Rising", "Right Away" },
				Default = "Referee Toss",
				Callback = function(v)
					O.JumpBallMode = v or "Referee Toss"
				end,
			})
			aJ:AddSlider("JumpBallTiming", {
				Text = "Tip-Off Offset",
				Description = "Losing the tip jumping late? Lower it. Early? Raise it",
				Default = 0,
				Min = -400,
				Max = 400,
				Decimals = 0,
				Suffix = "ms",
				Callback = function(v)
					O.JumpBallTiming = _tn(v) or 0
				end,
			})
			aJ:AddToggle("AutoWatchAd", {
				Text = "Auto Watch Ad",
				Description = "Presses Watch Ad For 2x Badge Boost whenever it's up",
				Default = _F,
				Callback = function(v)
					O.AutoWatchAd = v
				end,
			})
		end
		do
			local aJ = aD:AddGroupbox("Blacktop", "trophy")
			local aK = aJ:AddLabel("Status: off")
			aJ:AddToggle("BadgeFarm", {
				Text = "Badge Farm",
				Description = "Queues Blacktop games on a loop for badge XP (turn Auto Play on)",
				Default = _F,
				Callback = function(aL)
					O.BadgeFarm = aL
					if aL then
						aK:SetText("Status: queuing " .. O.BadgeFarmMode)
						Z("BadgeFarm", 4.0, function()
							ab("QueueService", "SetAnyRegion", O.BadgeFarmAnyRegion)
							ab("QueueService", "SelectMode", O.BadgeFarmMode)
							ab("InterfaceService", "JoinPlace", "BlacktopMatchmaking")
							ab("GamemodeService", "JoinMatchmaking", O.BadgeFarmMode)
						end)
					else
						U("BadgeFarm")
						aK:SetText("Status: off")
					end
				end,
			})
			aJ:AddDropdown("BadgeFarmMode", {
				Text = "Mode",
				Values = { "1v1", "2v2", "3v3", "4v4", "5v5" },
				Default = "1v1",
				Callback = function(v)
					O.BadgeFarmMode = v or "1v1"
				end,
			})
			aJ:AddToggle("BadgeFarmAnyRegion", {
				Text = "Any Region",
				Description = "Finds games in any region, so they fill faster",
				Default = _T,
				Callback = function(v)
					O.BadgeFarmAnyRegion = v
				end,
			})
			aJ:AddSlider("BadgeFarmLeaveDelay", {
				Text = "Leave After",
				Description = "Seconds after the game ends",
				Default = 5,
				Min = 0,
				Max = 15,
				Decimals = 0,
				Suffix = "s",
				Callback = function(v)
					O.BadgeFarmLeaveDelay = _tn(v) or 5
				end,
			})
		end
		do
			local aJ = aD:AddGroupbox("Webhook", "send")
			aJ:AddInput("RecWebhook", {
				Text = "Webhook URL",
				Description = "Your Discord webhook",
				Default = "",
				Placeholder = "https://discord.com/api/webhooks/...",
				Callback = function(v)
					O.RecWebhook = _ts(v or "")
				end,
			})
			aJ:AddToggle("RecWebhookSend", {
				Text = "Send Rec Results",
				Description = "Posts each Rec game's result",
				Default = _F,
				Callback = function(v)
					O.RecWebhookSend = v
				end,
			})
			aJ:AddToggle("BadgeFarmWebhookSend", {
				Text = "Send Match Results",
				Description = "Badge XP, coins, rep and your line after each match",
				Default = _F,
				Callback = function(v)
					O.BadgeFarmWebhookSend = v
				end,
			})
			aJ:AddButton({
				Text = "Test Webhook",
				Description = "Sends a test message",
				Callback = function()
					al(O.RecWebhook, "Katalyst • Practical Basketball", "Your Katalyst webhooks work.")
				end,
			})
		end
		do
			local aJ = aF:AddGroupbox("Movement", "move")
			aJ:AddToggle("SpeedEnabled", {
				Text = "Speed Boost",
				Description = "Move faster",
				Default = _F,
				Callback = function(aK)
					O.SpeedEnabled = aK
					U("SpeedEnabled")
					local aL = X()
					if aK then
						if aL and R.WalkSpeed == nil then
							R.WalkSpeed = aL.WalkSpeed
						end
						P.SpeedEnabled = q.Heartbeat:Connect(function()
							local h = X()
							if h then
								h.WalkSpeed = 16 + O.SpeedMult
							end
						end)
					elseif aL and R.WalkSpeed ~= nil then
						aL.WalkSpeed = R.WalkSpeed
						R.WalkSpeed = nil
					end
				end,
			})
			aJ:AddSlider("SpeedMult", {
				Text = "Speed",
				Description = "How fast",
				Default = 10,
				Min = 10,
				Max = 13,
				Decimals = 0,
				Callback = function(v)
					O.SpeedMult = _tn(v) or 10
				end,
			})
			aJ:AddToggle("LegitSpeed", {
				Text = "Legit Speed",
				Description = "Moves like a maxed build: speed 14, acceleration 99, lateral 99",
				Default = _F,
				Callback = function(aK)
					O.LegitSpeed = aK
					local aL = V()
					if aL then
						aL:SetAttribute("Speed", aK and 14 or 10)
					end
				end,
			})
			aJ:AddToggle("InstantTurn", {
				Text = "Instant Turn",
				Description = "Faces the way you're moving at once, no turning circle",
				Default = _F,
				Callback = function(aK)
					O.InstantTurn = aK
					U("InstantTurn")
					if aK then
						P.InstantTurn = q.RenderStepped:Connect(function()
							local aL = W()
							local aM = X()
							if aL and aM and aM.MoveDirection.Magnitude > 0.05 then
								local aN = _vn(aM.MoveDirection.X, 0, aM.MoveDirection.Z)
								if aN.Magnitude > 0.01 then
									aL.CFrame = _CF.lookAt(aL.Position, aL.Position + aN.Unit)
								end
							end
						end)
					end
				end,
			})
			aJ:AddToggle("NoStun", {
				Text = "No Stun",
				Description = "Always able to move and turn",
				Default = _F,
				Callback = function(aK)
					O.NoStun = aK
					U("NoStun")
					if aK then
						P.NoStun = q.Heartbeat:Connect(function()
							local aL = V()
							if aL then
								aL:SetAttribute("Stunned", _F)
							end
						end)
					end
				end,
			})
			local aK = aJ:AddToggle("LagSwitch", {
				Text = "Lag Switch",
				Description = "Others see you frozen while you move",
				Default = _F,
				Callback = function(aL)
					O.LagSwitch = aL
					_pc(function()
						if settings and settings():FindFirstChild("Network") then
							settings().Network.IncomingReplicationLag = aL and 10 or 0
						end
					end)
				end,
			})
			H:BindKeybind(aK, { Mode = "Hold" })
		end
		do
			local aJ = aF:AddGroupbox("Anti Push & Collision", "shield-off")
			aJ:AddToggle("AntiPush", {
				Text = "Anti Push",
				Description = "Keeps moving through a push and keeps your burst",
				Default = _F,
				Callback = function(v)
					O.AntiPush = v
				end,
			})
			aJ:AddToggle("NoPlayerCollision", {
				Text = "Walk Through Players",
				Description = "Your side stops pushing you out of other players",
				Default = _F,
				Callback = function(aK)
					O.NoPlayerCollision = aK
					U("NoPlayerCollision")
					if aK then
						P.NoPlayerCollision = q.Stepped:Connect(function()
							for _, aL in _ip(e:GetPlayers()) do
								if aL ~= F and aL.Character then
									for _, aM in _ip(aL.Character:GetDescendants()) do
										if aM:IsA("BasePart") then
											if R.NoCollideParts[aM] == nil then
												R.NoCollideParts[aM] = aM.CanCollide
											end
											aM.CanCollide = _F
										end
									end
								end
							end
						end)
					else
						for aL, aM in _pr(R.NoCollideParts) do
							if _tf(aL) == "Instance" and aL.Parent and aL:IsA("BasePart") then
								aL.CanCollide = aM
							end
						end
						table.clear(R.NoCollideParts)
					end
				end,
			})
		end
		do
			local aJ = aG:AddGroupbox("Practice Defender", "user")
			aJ:AddToggle("PracticeDefender", {
				Text = "Practice Defender",
				Description = "A copy of you that guards you, only you see it",
				Default = _F,
				Callback = function(aK)
					O.PracticeDefender = aK
					U("PracticeDefender")
					if aK then
						local aL = V()
						if aL then
							aL.Archivable = _T
							local aM = aL:Clone()
							aL.Archivable = _F
							if aM then
								aM.Name = "_ZHPracticeBot"
								for _, d in _ip(aM:GetDescendants()) do
									if d:IsA("LocalScript") or d:IsA("Script") then
										d:Destroy()
									elseif d:IsA("BasePart") then
										d.CanCollide = O.PracticeBody
									end
								end
								aM.Parent = workspace
								R.PracticeModel = aM
								P.PracticeDefender = q.Heartbeat:Connect(function()
									local aN = W()
									local aO = aM:FindFirstChildOfClass("Humanoid")
									local aP = aM:FindFirstChild("HumanoidRootPart")
									if aN and aO and aP then
										local aQ = aN.Position + aN.CFrame.LookVector * O.PracticeDist
										aO:MoveTo(aQ)
									end
								end)
							end
						end
					elseif R.PracticeModel then
						R.PracticeModel:Destroy()
						R.PracticeModel = nil
					end
				end,
			})
			aJ:AddDropdown("PracticeLevel", {
				Text = "Level",
				Description = "How hard he is to get past",
				Values = { "Rookie", "Pro", "All Star", "Hall of Fame" },
				Default = "Pro",
				Callback = function(v)
					O.PracticeLevel = v or "Pro"
				end,
			})
			aJ:AddSlider("PracticeDist", {
				Text = "Distance",
				Description = "How close he guards you",
				Default = 4,
				Min = 3,
				Max = 8,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(v)
					O.PracticeDist = _tn(v) or 4
				end,
			})
			local aK = aG:AddGroupbox("What He Does", "shield")
			aK:AddToggle("PracticeBlock", {
				Text = "Jumps At Shots",
				Description = "Goes up at you when you shoot",
				Default = _T,
				Callback = function(v)
					O.PracticeBlock = v
				end,
			})
			aK:AddToggle("PracticeBody", {
				Text = "Body Up",
				Description = "You can't run through him",
				Default = _T,
				Callback = function(v)
					O.PracticeBody = v
				end,
			})
			aK:AddToggle("PracticeReach", {
				Text = "Reaches",
				Description = "Lunges for the ball, go by him when he does",
				Default = _T,
				Callback = function(v)
					O.PracticeReach = v
				end,
			})
		end
		do
			local aJ = aH:AddGroupbox("Unlocks & Mascots", "user")
			aJ:AddToggle("UnlockAll", {
				Text = "Unlock All",
				Description = "Unlocks cosmetics and celebration effects client-side",
				Default = _F,
				Callback = function(v)
					O.UnlockAll = v
				end,
			})
			aJ:AddDropdown("MascotPick", {
				Text = "Mascot",
				Description = "Who you turn into",
				Values = {
					"Tung Tung Sahur",
					"SpongeBob",
					"Patrick",
					"Iron Man",
					"Spider-Man",
					"Ronaldo",
					"Sun Man",
					"Skeleton",
					"Anime Girl",
					"Panda",
					"Snowman",
					"Custom",
				},
				Default = "Tung Tung Sahur",
				Callback = function(v)
					O.MascotPick = v or "Tung Tung Sahur"
				end,
			})
			aJ:AddInput("MascotLink", {
				Text = "Custom Mascot",
				Description = "A bundle link, for Custom",
				Default = "",
				Placeholder = "roblox.com/bundles/...",
				Callback = function(v)
					O.MascotLink = _ts(v or "")
				end,
			})
			aJ:AddToggle("WearMascot", {
				Text = "Wear Mascot",
				Description = "Turns you into your mascot",
				Default = _F,
				Callback = function(v)
					O.WearMascot = v
				end,
			})
		end
		do
			local aJ = aH:AddGroupbox("Logos", "image")
			aJ:AddDropdown("HeadLogo", {
				Text = "Logo",
				Description = "A logo above your head, only you see it",
				Values = { "None", "Owner", "Moderator", "YouTube", "Twitch", "Tiktok", "Music", "Custom" },
				Default = "None",
				Callback = function(aK)
					O.HeadLogo = aK or "None"
					if R.LogoGui then
						R.LogoGui:Destroy()
						R.LogoGui = nil
					end
					if O.HeadLogo ~= "None" then
						local aL = V()
						local aM = aL and aL:FindFirstChild("Head")
						if aM then
							local bb = _iw("BillboardGui")
							bb.Name = "_ZHLogo"
							bb.Size = _uo(90, 26)
							bb.StudsOffset = _vn(0, 2.5, 0)
							bb.AlwaysOnTop = _T
							bb.Parent = aM
							local aN = _iw("TextLabel")
							aN.Size = _us(1, 1)
							aN.BackgroundTransparency = 1
							aN.Font = Enum.Font.GothamBold
							aN.TextSize = 14
							aN.TextColor3 = _cr(207, 125, 227)
							aN.Text = O.HeadLogo == "Custom" and O.CustomLogo or ("[" .. O.HeadLogo .. "]")
							aN.Parent = bb
							R.LogoGui = bb
						end
					end
				end,
			})
			aJ:AddInput("CustomLogo", {
				Text = "Custom Logo",
				Description = "Your own text or decal ID, pick Custom above",
				Default = "",
				Placeholder = "e.g. 126000954239892",
				Callback = function(v)
					O.CustomLogo = _ts(v or "")
				end,
			})
		end
		do
			local aJ = aI:AddGroupbox("Lighting & Camera", "camera")
			aJ:AddToggle("RemoveEffects", {
				Text = "Remove Post Effects",
				Description = "Cleaner visuals",
				Default = _F,
				Callback = function(aK)
					O.RemoveEffects = aK
					if aK then
						for _, aL in _ip(A:GetChildren()) do
							if aL:IsA("PostEffect") then
								R.DisabledEffects[aL] = aL.Enabled
								aL.Enabled = _F
							end
						end
					else
						for aL, aM in _pr(R.DisabledEffects) do
							if _tf(aL) == "Instance" and aL.Parent then
								aL.Enabled = aM
							end
						end
						table.clear(R.DisabledEffects)
					end
				end,
			})
			aJ:AddToggle("Fullbright", {
				Text = "Fullbright",
				Description = "See everything",
				Default = _F,
				Callback = function(aK)
					O.Fullbright = aK
					U("Fullbright")
					if aK then
						if not R.Lighting then
							R.Lighting = {
								Brightness = A.Brightness,
								ClockTime = A.ClockTime,
								GlobalShadows = A.GlobalShadows,
								Ambient = A.Ambient,
							}
						end
						P.Fullbright = q.RenderStepped:Connect(function()
							A.Brightness = 2
							A.ClockTime = 14
							A.GlobalShadows = _F
							A.Ambient = _cr(200, 200, 200)
						end)
					elseif R.Lighting then
						A.Brightness = R.Lighting.Brightness
						A.ClockTime = R.Lighting.ClockTime
						A.GlobalShadows = R.Lighting.GlobalShadows
						A.Ambient = R.Lighting.Ambient
						R.Lighting = nil
					end
				end,
			})
			aJ:AddToggle("FOVEnabled", {
				Text = "Custom FOV",
				Description = "Set your own FOV",
				Default = _F,
				Callback = function(aK)
					O.FOVEnabled = aK
					U("FOVEnabled")
					local aL = Y()
					if aK then
						if aL and R.FOV == nil then
							R.FOV = aL.FieldOfView
						end
						P.FOVEnabled = q.RenderStepped:Connect(function()
							local c = Y()
							if c then
								c.FieldOfView = O.FOVVal
							end
						end)
					elseif aL and R.FOV ~= nil then
						aL.FieldOfView = R.FOV
						R.FOV = nil
					end
				end,
			})
			aJ:AddSlider("FOVVal", {
				Text = "Field of View",
				Default = 70,
				Min = 30,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					O.FOVVal = _tn(v) or 70
				end,
			})
			aJ:AddToggle("Spectating", {
				Text = "Spectate",
				Description = "Watch another player",
				Default = _F,
				Callback = function(aK)
					O.Spectating = aK
					local aL = Y()
					if not aL then
						return
					end
					if aK and O.SpectatePlayer then
						local aM = e:FindFirstChild(O.SpectatePlayer)
						local th = aM and aM.Character and aM.Character:FindFirstChildOfClass("Humanoid")
						if th then
							if R.CameraSubject == nil then
								R.CameraSubject = aL.CameraSubject
							end
							aL.CameraSubject = th
						end
					else
						local aM = X()
						aL.CameraSubject = aM or R.CameraSubject
						R.CameraSubject = nil
					end
				end,
			})
			local aK = aJ:AddDropdown("SpectatePlayer", {
				Text = "Spectate Player",
				Description = "Pick a player",
				Values = ag(),
				Callback = function(v)
					O.SpectatePlayer = v
					if O.Spectating and v then
						local aL = e:FindFirstChild(v)
						local th = aL and aL.Character and aL.Character:FindFirstChildOfClass("Humanoid")
						local aM = Y()
						if th and aM then
							aM.CameraSubject = th
						end
					end
				end,
			})
			P.SpecPlayerAdded = e.PlayerAdded:Connect(function()
				aK:SetValues(ag())
			end)
			P.SpecPlayerRemoving = e.PlayerRemoving:Connect(function()
				aK:SetValues(ag())
			end)
		end
		do
			local aJ = aI:AddGroupbox("Server & Anti-AFK", "server")
			aJ:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aK)
					O.AntiAfk = aK
					U("AntiAfk")
					if aK and F and F.Idled then
						P.AntiAfk = F.Idled:Connect(function()
							T("AntiAfk", function()
								D:CaptureController()
								D:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aJ:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Which server a hop picks",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(v)
					O.HopTo = v or "Random"
				end,
			})
			aJ:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					T("Rejoin", function()
						B:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
					end)
				end,
			})
			aJ:AddButton({
				Text = "Server Hop",
				Callback = function()
					ao(O.HopTo)
				end,
			})
		end
		H:OnUnload(function()
			for k in _pr(O) do
				if type(O[k]) == "boolean" then
					O[k] = _F
				end
			end
			for aJ in _pr(P) do
				U(aJ)
			end
			am()
			an()
		end)
		local S =
			{ Unloaded = _F, Connections = P, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = O }
		local function aJ(aK, aL)
			if type(O) == "table" and O[aK] ~= nil then
				return O[aK]
			end
			local aM = H and H.Flags or {}
			if aM[aK] ~= nil then
				return aM[aK]
			end
			local aN = H and H.Options and H.Options[aK]
			if type(aN) == "table" and aN.Value ~= nil then
				return aN.Value
			end
			return aL
		end
		local aK = {
			CLEAN_SLUG = I,
			Library = H,
			Window = aq,
			Tabs = ap,
			S = S,
			safeCall = T,
			getFlag = aJ,
			Players = e,
			ReplicatedStorage = o,
			RunService = q,
			UserInputService = z,
			Lighting = A,
			TeleportService = B,
			HttpService = C,
			VirtualUser = D,
			VirtualInputManager = E,
			LocalPlayer = F,
			METER_NAMES = J,
			METER_STYLES = K,
			MOVE_NAMES = N,
			State = O,
			Connections = P,
			WarnedTags = Q,
			SavedOriginals = R,
			clearConnection = U,
			getCharacter = V,
			getRoot = W,
			getHumanoid = X,
			getCamera = Y,
			startWorkerLoop = Z,
			getAeroService = aa,
			invokeAero = ab,
			tapKey = ac,
			hasBall = ad,
			findNearestHoop = ae,
			findLooseBall = af,
			getOtherPlayersList = ag,
			computeNearestDefenderContest = ah,
			isPlayingAnimMatch = ai,
			applyGlide = aj,
			playComboKeySequence = ak,
			sendWebhookPayload = al,
			cleanupVisualHelpers = am,
			restorePlayerAndWorld = an,
			serverHop = ao,
			OffenseCategory = ar,
			PerfectTimingTab = as,
			AutoShootTab = au,
			DribbleTab = av,
			CombosTab = aw,
			PassLinkTab = ax,
			DefenseCategory = ay,
			BlockTab = az,
			AutoPlayTab = aA,
			SpotsTab = aB,
			RecTab = aC,
			BadgeFarmTab = aD,
			PlayerCategory = aE,
			MovementTab = aF,
			PracticeTab = aG,
			IdentityTab = aH,
			CameraTab = aI,
		}
		do
			local aL = (function()
				return function(aM)
					local aN = aM.Library
					local aO = aM.Window
					local aP = aM.Tabs or {}
					local S = aM.S
					local aQ = aM.State
					local aR = aM.Connections
					local aS = aM.SavedOriginals
					local aT = aM.safeCall
					local aU = aM.clearConnection
					local aV = aM.getFlag
					local aW = aM.METER_NAMES
						or {
							"Vertical",
							"Rocket",
							"Bat",
							"Funnel",
							"Hoop",
							"Roblox",
							"Funnel2",
							"Pill",
							"Arrow",
							"Tube",
							"Diamond",
							"None",
						}
					local aX = aM.METER_STYLES or {}
					local aY = aM.MOVE_NAMES or {}
					local aZ = aM.Players
					local a0 = aM.ReplicatedStorage
					local a1 = aM.RunService
					local a2 = aM.UserInputService
					local a3 = aM.Lighting
					local a4 = aM.TeleportService
					local a5 = aM.HttpService
					local a6 = aM.VirtualUser
					local a7 = aM.VirtualInputManager
					local a8 = aM.LocalPlayer
					local a9 = aM.getCharacter
					local a_ = aM.getRoot
					local ba = aM.getHumanoid
					local bc = aM.getCamera
					local bd = aM.getAeroService
					local bf = aM.invokeAero
					local bg = aM.tapKey
					local bh = aM.hasBall
					local bi = aM.findNearestHoop
					local bj = aM.findLooseBall
					local bk = aM.computeNearestDefenderContest
					local bl = aM.HooksExt or {}
					local bm = aM.RemotesExt or {}
					local bn = aM.Court or {}
					local bo = aM.Sched or {}
					local bp = aM.Maid or {}
					local bq = aM.Stick or {}
					local br = aM.Places or {}
					local bs = aM.Webhook or {}
					local bt = aM.Contest or {}
					local bu = aM.Ping or {}
					aM.HooksExt = bl
					aM.RemotesExt = bm
					aM.Hooks = aM.Hooks or bl
					aM.Remotes = aM.Remotes or bm
					aM.Court = bn
					aM.Sched = bo
					aM.Maid = bp
					aM.Stick = bq
					aM.Places = br
					aM.Webhook = bs
					aM.Contest = bt
					aM.Ping = bu
					local bv = {}
					local bw = {}
					local bx = {}
					local by = {}
					local bz = nil
					do
						local function bA()
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, bB = _pc(gg)
								if ok and type(bB) == "table" then
									return bB
								end
							end
							return aM.genv
						end
						local bB = bA()
						local function bC(bD)
							if type(aM.Exec) == "table" and _rg(aM.Exec, bD) ~= nil then
								return _rg(aM.Exec, bD)
							end
							if type(bB) == "table" then
								local gv = _rg(bB, bD)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bD)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						bv.hookmetamethod = bC("hookmetamethod")
						bv.hookfunction = bC("hookfunction")
						bv.getgc = bC("getgc")
						bv.filtergc = bC("filtergc")
						bv.getconnections = bC("getconnections")
						bv.newcclosure = bC("newcclosure") or function(fn)
							return fn
						end
						bv.checkcaller = bC("checkcaller") or function()
							return _F
						end
						bv.islclosure = bC("islclosure") or function()
							return _T
						end
						bv.getnamecallmethod = bC("getnamecallmethod")
						bv.getrenv = bC("getrenv")
						bv.getsenv = bC("getsenv")
						bv.getrawmetatable = bC("getrawmetatable")
						bv.setreadonly = bC("setreadonly")
						bv.cloneref = bC("cloneref") or bC("clonereference") or function(bD)
							return bD
						end
						bv.getnilinstances = bC("getnilinstances")
						bv.fireproximityprompt = bC("fireproximityprompt")
						bv.firetouchinterest = bC("firetouchinterest")
						bv.firesignal = bC("firesignal")
						bv.replicatesignal = bC("replicatesignal")
						bv.getthreadidentity = bC("getthreadidentity") or bC("getidentity")
						bv.setthreadidentity = bC("setthreadidentity")
							or bC("set_thread_identity")
							or bC("setthreadcontext")
						bv.getcallingscript = bC("getcallingscript")
						bv.request = bC("request") or bC("http_request")
						if not bv.request then
							local bD = bC("syn")
							if type(bD) == "table" and type(_rg(bD, "request")) == "function" then
								bv.request = _rg(bD, "request")
							end
						end
						bv.queue_on_teleport = bC("queue_on_teleport") or bC("queueonteleport")
						bv.isfile = bC("isfile")
						bv.readfile = bC("readfile")
						bv.writefile = bC("writefile")
						bv.delfile = bC("delfile")
						bv.makefolder = bC("makefolder")
						bv.listfiles = bC("listfiles")
						bv.getcustomasset = bC("getcustomasset")
						bv.gethui = bC("gethui")
						bv.setclipboard = bC("setclipboard")
						bv.setfpscap = bC("setfpscap")
						bv.identifyexecutor = bC("identifyexecutor") or bC("getexecutorname")
						bv.getconstants = (debug and type(debug.getconstants) == "function" and debug.getconstants)
							or bC("getconstants")
						bv.getinfo = (debug and type(debug.getinfo) == "function" and debug.getinfo) or bC("getinfo")
						local function bD(bE)
							if _tf(bE) ~= "Instance" then
								return bE
							end
							local ok, bF = _pc(bv.cloneref, bE)
							if ok and _tf(bF) == "Instance" then
								return bF
							end
							return bE
						end
						local function bE(bF)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bG = _pc(game.GetService, game, bF)
							if ok and bG ~= nil then
								return bD(bG)
							end
							return nil
						end
						by.Players = aZ or bE("Players")
						by.ReplicatedStorage = a0 or bE("ReplicatedStorage")
						by.RunService = a1 or bE("RunService")
						by.UserInputService = a2 or bE("UserInputService")
						by.Lighting = a3 or bE("Lighting")
						by.TeleportService = a4 or bE("TeleportService")
						by.HttpService = a5 or bE("HttpService")
						by.VirtualUser = a6 or bE("VirtualUser")
						by.VirtualInputManager = a7 or bE("VirtualInputManager")
						by.Workspace = workspace or bE("Workspace")
						by.Stats = bE("Stats")
						by.TweenService = bE("TweenService")
						by.PathfindingService = bE("PathfindingService")
						by.MarketplaceService = bE("MarketplaceService")
						by.GuiService = bE("GuiService")
						by.StarterGui = bE("StarterGui")
						by.CoreGui = bE("CoreGui")
						if not a8 and by.Players then
							a8 = by.Players.LocalPlayer
						end
						by.LocalPlayer = a8
						S.Hooks = S.Hooks or {}
						bw = S.Hooks
						bw.Originals = bw.Originals or {}
						bw.Installed = bw.Installed or {}
						bw.Handlers = bw.Handlers or {}
						bw.WrappedInputs = bw.WrappedInputs or {}
						bw.DisabledConnections = bw.DisabledConnections or {}
						bw.GCOriginals = bw.GCOriginals or {}
						bw.PingSamples = bw.PingSamples or {}
						bw.ShotHistory = bw.ShotHistory or {}
						bw.RemoteTraffic = bw.RemoteTraffic or {}
						bw.BypassLogs = bw.BypassLogs or {}
						bw.KickBlockCount = bw.KickBlockCount or 0
						bw.MeterState = bw.MeterState
							or {
								live = _F,
								preview = _F,
								kind = "Vertical",
								top = 1,
								val = 0,
								rate = 0,
								lastVal = 0,
								lastAt = 0,
								moveAt = nil,
								moveVal = nil,
								size = nil,
								grade = nil,
								gradeAt = -10,
								endedAt = -10,
								meterOffset = 0,
								samples = {},
								savedMeters = {},
								char = nil,
								releasedForShot = _F,
								pressedAt = 0,
								shotGen = 0,
							}
						bw.MovementState = bw.MovementState
							or {
								base = nil,
								origUpdateSpeed = nil,
								origUpdateVelocity = nil,
								origCollisionUpdate = nil,
								collisionTable = nil,
								lastWalkSpeed = nil,
								walkPatched = _F,
								antiPush = _F,
								noCollide = _F,
								staminaFloor = 100,
							}
						bw.EffectsState = bw.EffectsState
							or {
								controller = nil,
								originalRunEffect = nil,
								inventoryService = nil,
								originalEquipItem = nil,
								savedAppearance = {},
							}
						S.Remotes = S.Remotes or {}
						bx = S.Remotes
						bx.Services = bx.Services or {}
						bx.Cache = bx.Cache or {}
						bx.EventConns = bx.EventConns or {}
						bx.SprintSources = bx.SprintSources or {}
						bx.Sending = bx.Sending or _F
						bx.Sprinting = bx.Sprinting or _F
						bx.HoldingG = bx.HoldingG or _F
						bx.PressedAt = bx.PressedAt or 0
						bx.LastActions = bx.LastActions or {}
						bl.Exec = bv
						bl.Services = by
						bl.State = bw
						bm.State = bx
						function bl.now()
							return os.clock()
						end
						function bl.notify(bF, bG, bH, bI)
							if aN and type(aN.Notify) == "function" then
								_pc(
									aN.Notify,
									aN,
									{ Title = _ts(bF or "Katalyst"), Description = _ts(bG or ""), Time = _tn(bH) or 3, Type = bI }
								)
							end
						end
						function bl.logBypass(bF)
							_tin(bw.BypassLogs, _sf("[%.2f] %s", os.clock(), _ts(bF)))
							if #bw.BypassLogs > 200 then
								_trm(bw.BypassLogs, 1)
							end
						end
						function bl.getGenv()
							return bB
						end
						function bl.getHui()
							if type(bv.gethui) == "function" then
								local ok, bF = _pc(bv.gethui)
								if ok and _tf(bF) == "Instance" then
									return bF
								end
							end
							return by.CoreGui
						end
						function bl.checkCallerSafe()
							if type(bv.checkcaller) == "function" then
								local ok, bF = _pc(bv.checkcaller)
								if ok then
									return bF == _T
								end
							end
							return _F
						end
						function bl.getNamecallSafe()
							if type(bv.getnamecallmethod) == "function" then
								local ok, m = _pc(bv.getnamecallmethod)
								if ok and type(m) == "string" then
									return m
								end
							end
							return ""
						end
						function bl.getCallingScriptName()
							if type(bv.getcallingscript) == "function" then
								local ok, bF = _pc(bv.getcallingscript)
								if ok and _tf(bF) == "Instance" then
									return bF.Name
								end
							end
							return nil
						end
						function bl.createModuleLoader(bF)
							local bG = {}
							local bH = {}
							local bI = {}
							local bJ = {}
							local function bK(id)
								local bL = bG[id]
								if bL ~= nil then
									if bL == bH or bL == bI then
										return nil
									end
									return bL
								end
								if not bJ[id] then
									if type(bF) == "function" then
										return bF(id)
									end
									local bM = type(id) == "string" and ('"' .. id .. '"') or _ts(id)
									error("Tried to require " .. bM .. ", but no such module has been registered")
								end
								bG[id] = bH
								local bM = bJ[id](bK, bG, nil, bJ)
								bG[id] = bM ~= nil and bM or bI
								return bM
							end
							return bK, bG, bJ
						end
						function bl.getInstancePath(bF)
							if _tf(bF) ~= "Instance" then
								return _ts(bF)
							end
							local bG = {}
							local bH = bF
							while bH and bH ~= game do
								_tin(bG, 1, bH.Name)
								bH = bH.Parent
							end
							return _tcc(bG, ".")
						end
						function bl.resolvePath(bF)
							if _tf(bF) == "Instance" then
								return bF
							end
							local bG = game
							for bH in _ts(bF):gmatch("[^%.]+") do
								if not bG then
									return nil
								end
								bG = bG:FindFirstChild(bH)
							end
							return bG
						end
					end
					do
						bp.__index = bp
						local function bA(bB)
							local bC = _tf(bB)
							if bC == "RBXScriptConnection" then
								_pc(function()
									bB:Disconnect()
								end)
							elseif bC == "Instance" then
								_pc(function()
									bB:Destroy()
								end)
							elseif bC == "thread" then
								if coroutine.status(bB) ~= "dead" then
									_pc(task.cancel, bB)
								end
							elseif bC == "function" then
								local ok, bD = _pc(bB)
								if not ok then
									warn("[Katalyst] cleanup failed: " .. _ts(bD))
								end
							elseif bC == "table" then
								if type(bB.Destroy) == "function" then
									_pc(bB.Destroy, bB)
								elseif type(bB.Disconnect) == "function" then
									_pc(bB.Disconnect, bB)
								elseif type(bB.Clean) == "function" then
									_pc(bB.Clean, bB)
								end
							end
						end
						function bp.new()
							return _sm({ jobs = {} }, bp)
						end
						function bp:Drop(bB)
							if bB == nil then
								return
							end
							local bC = self.jobs[bB]
							if bC ~= nil then
								self.jobs[bB] = nil
								bA(bC)
							end
						end
						function bp:Give(bB, bC)
							if bB == nil then
								return nil
							end
							if bC ~= nil then
								self:Drop(bC)
								self.jobs[bC] = bB
								return bB
							end
							_tin(self.jobs, bB)
							return bB
						end
						function bp:Has(bB)
							return self.jobs[bB] ~= nil
						end
						function bp:Clean()
							local bB = self.jobs
							self.jobs = {}
							for _, bC in _pr(bB) do
								bA(bC)
							end
						end
						bp.Destroy = bp.Clean
						bz = bp.new()
						aM.mainMaid = bz
						bl.Maid = bp
					end
					do
						bo.jobs = bo.jobs or {}
						bo.conn = nil
						function bo.step(dt)
							local bA = os.clock()
							for bB, bC in _pr(bo.jobs) do
								if bC and bC.due <= bA and not bC.busy then
									bC.due = bA + (bC.every or 0)
									bC.busy = _T
									local ok, bD = _pc(bC.fn, dt)
									bC.busy = _F
									if not ok and not bC.warned then
										bC.warned = _T
										warn("[KatalystHub:Sched] " .. _ts(bB) .. ": " .. _ts(bD))
									end
								end
							end
						end
						function bo.every(bA, bB, fn, bC)
							if type(bA) ~= "string" or type(fn) ~= "function" then
								return
							end
							bo.jobs[bA] =
								{ every = _tn(bB) or 0, due = os.clock() + (_tn(bC) or 0), fn = fn, busy = _F, warned = _F }
						end
						function bo.stop(bA)
							if bA ~= nil then
								bo.jobs[bA] = nil
							end
						end
						function bo.has(bA)
							return bo.jobs[bA] ~= nil
						end
						function bo.shutdown()
							table.clear(bo.jobs)
							if bo.conn then
								_pc(function()
									bo.conn:Disconnect()
								end)
								bo.conn = nil
							end
						end
						bl.Sched = bo
					end
					do
						br.GAME_ID = 7529591378
						br.KINDS = { "Match", "Rec Lobby", "Blacktop Lobby", "Park", "Plaza", "Gym", "Menu" }
						br.PLACES = {
							[104645279125178] = "Match",
							[138505112166361] = "Match",
							[113883239895081] = "Match",
							[85576197307056] = "Match",
							[79672855812610] = "Rec Lobby",
							[78438427735992] = "Blacktop Lobby",
							[115491614485922] = "Park",
							[115776365257536] = "Plaza",
							[137939444694121] = "Gym",
							[119587547774646] = "Gym",
							[133311125103681] = "Gym",
							[80681221431821] = "Menu",
							[137269396533485] = "Menu",
							[106120159518740] = "Menu",
						}
						br.LOADER_FILE = "KatalystHub/PracticalBasketball/loader_places.json"
						function br.isPractical()
							return game and game.GameId == br.GAME_ID
						end
						function br.kind(bA)
							local bB = _tn(bA) or (game and game.PlaceId) or 0
							return br.PLACES[bB] or "Match"
						end
						function br.isMatchPlace()
							return br.kind() == "Match"
						end
						function br.saveLoaderPlaces(bA)
							if type(bv.writefile) ~= "function" or not by.HttpService then
								return _F
							end
							local bB = {}
							if type(bA) == "table" then
								for k, v in _pr(bA) do
									if v then
										bB[k] = _T
									end
								end
							end
							if type(bv.makefolder) == "function" then
								_pc(bv.makefolder, "KatalystHub")
								_pc(bv.makefolder, "KatalystHub/PracticalBasketball")
							end
							local ok = _pc(bv.writefile, br.LOADER_FILE, by.HttpService:JSONEncode(bB))
							return ok
						end
					end
					do
						bs.BANNER = "https://i.imgur.com/EhVxfDC.png"
						bs.COLORS = { good = 5763719, info = 9133302, warn = 16705372, bad = 15548997 }
						bs.request = bv.request
						bs.Folder = "KatalystHub/assets"
						local bA = {}
						local bB = _F
						local bC = nil
						function bs.commas(n)
							local bD = _mf(_tn(n) or 0)
							local s = _ts(bD):reverse():gsub("(%d%d%d)", "%1,"):reverse()
							return (s:gsub("^,", ""))
						end
						local function bD()
							if bC ~= nil then
								return bC or nil
							end
							bC = _F
							if a8 and a8.UserId then
								bC = _sf("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", _tn(a8.UserId) or 0)
							end
							return bC or nil
						end
						function bs.player()
							local bE = a8 and (a8.DisplayName or a8.Name) or "Player"
							local bF = a8 and a8.Name or "Unknown"
							return { name = "Player", value = _sf("%s (@%s)", _ts(bE), _ts(bF)), inline = _T }
						end
						local function bE()
							if bB or not bs.request then
								return
							end
							bB = _T
							_tks(function()
								while #bA > 0 and not S.Unloaded do
									local bF = _trm(bA, 1)
									if bF and type(bF.url) == "string" and bF.url ~= "" then
										local ok, bG = _pc(
											bs.request,
											{
												Url = bF.url,
												Method = "POST",
												Headers = { ["Content-Type"] = "application/json" },
												Body = bF.body,
											}
										)
										if ok and type(bG) == "table" and bG.StatusCode == 429 then
											_tin(bA, 1, bF)
											_tkw(2.5)
										else
											_tkw(0.35)
										end
									end
								end
								bB = _F
							end)
						end
						function bs.send(bF, bG, bH, bI, bJ, bK)
							if type(bF) ~= "string" or bF == "" or not bs.request or not by.HttpService then
								return _F
							end
							local bL = {}
							local bM = type(bH) == "table" and bH or {}
							for bN, bO in _ip(bM) do
								if bN > 15 then
									bL[#bL + 1] = "...and " .. _ts(#bM - 15) .. " more"
									break
								end
								bL[#bL + 1] = "> " .. _ts(bO)
							end
							local bN = {
								author = { name = "Katalyst" },
								title = _ts(bG or "Practical Basketball"),
								description = #bL > 0 and _tcc(bL, "\n") or nil,
								color = bs.COLORS[bI] or bs.COLORS.info,
								fields = bJ,
								footer = { text = "Katalyst • " .. _ts(bK or "Practical Basketball") },
								timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
								image = { url = bs.BANNER },
							}
							local bO = bD()
							if bO and bO:find("^https?://") then
								bN.thumbnail = { url = bO }
							end
							local bP, bQ = _pc(
								by.HttpService.JSONEncode,
								by.HttpService,
								{ username = "Katalyst", embeds = { bN } }
							)
							if not bP then
								return _F
							end
							_tin(bA, { url = bF, body = bQ })
							bE()
							return _T
						end
						function bs.downloadAsset(bF, bG)
							if
								not bs.request
								or type(bv.writefile) ~= "function"
								or type(bv.getcustomasset) ~= "function"
							then
								return nil
							end
							local ok, bH = _pc(bs.request, { Url = bF, Method = "GET" })
							if not ok or type(bH) ~= "table" or bH.StatusCode ~= 200 or not bH.Body then
								return nil
							end
							if type(bv.makefolder) == "function" then
								_pc(bv.makefolder, "KatalystHub")
								_pc(bv.makefolder, bs.Folder)
							end
							local bI = bs.Folder .. "/" .. _ts(bG) .. ".png"
							local bJ = _pc(bv.writefile, bI, bH.Body)
							if not bJ then
								return nil
							end
							local bK, bL = _pc(bv.getcustomasset, bI)
							if bK and bL then
								return bL
							end
							return nil
						end
						function bs.fetchRobloxBundle(bF)
							if not bs.request or not by.HttpService then
								return nil
							end
							for bG = 1, 3 do
								local ok, bH = _pc(
									bs.request,
									{ Url = "https://catalog.roblox.com/v1/bundles/" .. _ts(bF) .. "/details", Method = "GET" }
								)
								if not ok or type(bH) ~= "table" then
									return nil
								end
								if bH.StatusCode == 200 and bH.Body then
									local bI, bJ = _pc(by.HttpService.JSONDecode, by.HttpService, bH.Body)
									if bI and type(bJ) == "table" then
										return bJ
									end
									return nil
								elseif bH.StatusCode == 429 then
									_tkw(3 * bG)
								else
									return nil
								end
							end
							return nil
						end
					end
					do
						bq.drivers = bq.drivers or {}
						bq.installed = _F
						bq.hookRecord = nil
						local bA = {}
						for bB = 1, 8 do
							local bC, bD = _pc(function()
								return Enum.UserInputType["Gamepad" .. _ts(bB)]
							end)
							if bC and bD then
								bA[bD] = _T
							end
						end
						local function bB(v)
							return _vn(v.X, 0, v.Z)
						end
						function bq.yours(bC)
							if _tf(bC) ~= "Vector3" then
								return _F
							end
							local bD = by.UserInputService
							local bE = 0.1
							if bD then
								local bF, bG = _pc(bD.GetLastInputType, bD)
								if bF and bA[bG] then
									bE = 0.45
								end
							end
							return bC.Magnitude > bE
						end
						function bq.fromWorld(bC)
							if _tf(bC) ~= "Vector3" then
								return _V3.zero
							end
							local bD = bc and bc() or (by.Workspace and by.Workspace.CurrentCamera)
							if not bD then
								return _vn(bC.X, 0, -bC.Z)
							end
							local cf = bD.CFrame
							local bE = bB(cf.LookVector)
							if bE.Magnitude < 0.05 then
								bE = bB(cf.UpVector)
							end
							if bE.Magnitude < 0.001 then
								return _vn(bC.X, 0, -bC.Z)
							end
							local bF = bE.Unit
							local bG = _vn(-bF.Z, 0, bF.X)
							return _vn(bC:Dot(bG), 0, -bC:Dot(bF))
						end
						function bq.eval(bC)
							for _, bD in _ip(bq.drivers) do
								local ok, bE = _pc(bD.fn, bC)
								if ok and _tf(bE) == "Vector3" then
									return bE
								end
							end
							return bC
						end
						local function bC()
							local ps = a8 and a8:FindFirstChild("PlayerScripts")
							local bD = ps and ps:FindFirstChild("Aero")
							local bE = bD
							for _, bF in _ip({ "Modules", "Components", "Character", "Movement" }) do
								if bE then
									bE = bE:FindFirstChild(bF)
								end
							end
							if bE and bE:IsA("ModuleScript") then
								local bF, bG = _pc(require, bE)
								if bF and type(bG) == "table" then
									return bG
								end
							end
							if type(bv.getgc) == "function" then
								local bF, bG = _pc(bv.getgc, _T)
								if bF and type(bG) == "table" then
									for _, bH in _ip(bG) do
										if type(bH) == "table" then
											local bI = _rg(bH, "GetMoveVector") or _rg(bH, "getMoveVector")
											if
												type(bI) == "function"
												and (_rg(bH, "lastMoveDirection") ~= nil or _rg(bH, "Types") ~= nil)
											then
												return bH
											end
										end
									end
								end
							end
							return nil
						end
						function bq.install()
							if bq.installed then
								return _T
							end
							local bD = bC()
							if type(bD) == "table" then
								local bE = type(_rg(bD, "GetMoveVector")) == "function" and "GetMoveVector"
									or (type(_rg(bD, "getMoveVector")) == "function" and "getMoveVector")
									or nil
								if bE then
									local bF = _rg(bD, bE)
									bq.hookRecord = { target = bD, key = bE, original = bF }
									bD[bE] = function(bG, ...)
										local bH = bF(bG, ...)
										return bq.eval(bH)
									end
									bq.installed = _T
									return _T
								end
							end
							bq.installed = _T
							return _T
						end
						function bq.remove(bD)
							for i = #bq.drivers, 1, -1 do
								if bq.drivers[i].name == bD then
									_trm(bq.drivers, i)
								end
							end
						end
						function bq.add(bD, bE, fn)
							if type(bD) ~= "string" or type(fn) ~= "function" then
								return
							end
							bq.remove(bD)
							_tin(bq.drivers, { name = bD, priority = _tn(bE) or 0, fn = fn })
							table.sort(bq.drivers, function(a, b)
								return a.priority > b.priority
							end)
						end
						function bq.restore()
							if bq.hookRecord then
								local bD = bq.hookRecord
								if type(bD.target) == "table" and bD.key and bD.original then
									_pc(function()
										bD.target[bD.key] = bD.original
									end)
								end
							end
							bq.hookRecord = nil
							bq.installed = _F
							table.clear(bq.drivers)
						end
					end
					do
						local bA = nil
						local bB = {
							Vertical = 1.4897,
							Rocket = 0.9298,
							Bat = 0.9998,
							Funnel = 1.0001,
							Hoop = 1.0001,
							Roblox = 0.9302,
							Funnel2 = 0.9999,
							Pill = 0.9993,
							Arrow = 0.9701,
							Tube = 0.9298,
							Diamond = 0.9299,
							None = 0.9602,
						}
						local bC = {
							"Very Early",
							"Early",
							"Slightly Early",
							"Good",
							"Perfect",
							"Slightly Late",
							"Late",
							"Very Late",
						}
						local bD = { 16, 10, 5, 0, -5, -10, -16 }
						bu.METER_PEAKS = bB
						bu.SHOT_GRADES = bC
						bu.NON_PERFECT_OFFSETS = bD
						function bu.getStatsDataPingMs()
							if not bA or not bA.Parent then
								local bE = by.Stats
								local bF = bE and bE:FindFirstChild("Network")
								local bG = bF and bF:FindFirstChild("ServerStatsItem")
								bA = bG and bG:FindFirstChild("Data Ping") or nil
							end
							if bA then
								local ok, bE = _pc(bA.GetValue, bA)
								if ok and type(bE) == "number" and bE >= 0 then
									return bE
								end
							end
							return nil
						end
						function bu.getNetworkPingMs()
							if a8 and type(a8.GetNetworkPing) == "function" then
								local ok, bE = _pc(a8.GetNetworkPing, a8)
								if ok and type(bE) == "number" then
									return _mf(bE * 1000)
								end
							end
							local bE = bu.getStatsDataPingMs()
							return bE and _mf(bE) or 0
						end
						function bu.getRoundTripPingMs()
							if a8 and type(a8.GetNetworkPing) == "function" then
								local ok, bE = _pc(a8.GetNetworkPing, a8)
								if ok and type(bE) == "number" then
									return _mf(bE * 2000)
								end
							end
							local bE = bu.getStatsDataPingMs()
							return bE and _mf(bE) or 0
						end
						function bu.sampleSeconds()
							local ms = bu.getStatsDataPingMs()
							if type(ms) == "number" and ms > 0 then
								return ms / 1000
							end
							if a8 and type(a8.GetNetworkPing) == "function" then
								local ok, bE = _pc(a8.GetNetworkPing, a8)
								if ok and type(bE) == "number" then
									return bE + 0.02
								end
							end
							return 0.06
						end
						function bu.recordSample()
							local bE = bw.PingSamples
							bE[#bE + 1] = bu.sampleSeconds()
							if #bE > 8 then
								_trm(bE, 1)
							end
						end
						function bu.getMedianSeconds()
							local bE = bw.PingSamples
							if #bE == 0 then
								return bu.sampleSeconds()
							end
							local bF = table.clone(bE)
							table.sort(bF)
							return bF[math.ceil(#bF / 2)]
						end
						function bu.getReleaseCompensationSeconds()
							local bE = _tn(aV("PingCushionMs", 41)) or 41
							return _mc(bu.getMedianSeconds() - (bE / 1000), -0.02, 0.5)
						end
						function bu.getJumpBallCompensationSeconds()
							return bu.sampleSeconds()
						end
						function bu.estimateMeterRate(bE, bF)
							local bG = _tn(bF)
							if not bG then
								return 1
							end
							if bE == "Vertical" then
								return (bG - 0.259) / 0.083
							end
							if bG > 2 then
								return (100 - bG) / 4.9
							end
							return bG / 0.3015
						end
						function bu.linearRegressRate(bE)
							local n = type(bE) == "table" and #bE or 0
							if n < 2 then
								return nil
							end
							local bF, bG, bH, bI = 0, 0, 0, 0
							for _, pt in _ip(bE) do
								local x = pt[1]
								local y = pt[2]
								bF += x
								bG += y
								bH += x * x
								bI += x * y
							end
							local bJ = n * bH - bF * bF
							if bJ <= 0 then
								return nil
							end
							return (n * bI - bF * bG) / bJ
						end
						function bu.predictReleaseTime(bE, bF, bG, bH, bI, bJ)
							local bK = _mf((bI - bG) / bH)
							local bL = bG + bK * bH
							local bM = (bI - bL) / bH
							local bN = bF + bL / bE
							local bO = type(bJ) == "function" and bJ() or math.random()
							if bO >= 0.7 then
								return bN, bL, bM, bN
							end
							local bP = (bM < 0.5) and 0 or 1
							return bN + (bP - 0.5) * (1 / 60), bL, bM, bN
						end
						bl.getStatsDataPingMs = bu.getStatsDataPingMs
						bl.getNetworkPingMs = bu.getNetworkPingMs
						bl.getRoundTripPingMs = bu.getRoundTripPingMs
						bl.samplePingSeconds = bu.sampleSeconds
						bl.getMedianPingSeconds = bu.getMedianSeconds
						bl.getReleaseCompensationSeconds = bu.getReleaseCompensationSeconds
						bl.estimateMeterRate = bu.estimateMeterRate
						bl.linearRegressRate = bu.linearRegressRate
						bl.predictReleaseTime = bu.predictReleaseTime
					end
					do
						local bA = {}
						local bB = {}
						local bC = 0
						local bD = { at = 0, list = {} }
						local bE = { at = 0, court = nil, ref = nil, team = nil }
						local bF = nil
						local bG = nil
						local bH = nil
						local bI = nil
						local function bJ(v)
							return _vn(v.X, 0, v.Z)
						end
						function bn.getFolder()
							local ws = by.Workspace
							if not ws then
								return nil
							end
							return ws:FindFirstChild("Characters")
						end
						function bn.me()
							local bK = bn.getFolder()
							if bK and a8 then
								local bL = bK:FindFirstChild(a8.Name)
								if bL then
									return bL
								end
							end
							return a9 and a9() or (a8 and a8.Character or nil)
						end
						function bn.alive()
							local ch = bn.me()
							if not ch then
								return _F
							end
							local bK = ch:FindFirstChildOfClass("Humanoid")
							return bK ~= nil and bK.Health > 0
						end
						function bn.root(bK)
							if not bK then
								bK = bn.me()
							end
							if _tf(bK) ~= "Instance" then
								return nil
							end
							return bK:FindFirstChild("HumanoidRootPart") or (bK:IsA("Model") and bK.PrimaryPart) or nil
						end
						function bn.humanoid(bK)
							if not bK then
								bK = bn.me()
							end
							if _tf(bK) ~= "Instance" then
								return nil
							end
							return bK:FindFirstChildOfClass("Humanoid")
						end
						function bn.pos(bK)
							if _tf(bK) == "Vector3" then
								return bK
							elseif _tf(bK) == "CFrame" then
								return bK.Position
							elseif _tf(bK) ~= "Instance" then
								return nil
							end
							if bK:IsA("Player") then
								bK = bK.Character
								if not bK then
									return nil
								end
							end
							if bK:IsA("BasePart") then
								return bK.Position
							elseif bK:IsA("Model") then
								local ok, cf = _pc(bK.GetPivot, bK)
								if ok and cf then
									return cf.Position
								end
							elseif bK:IsA("Attachment") then
								return bK.WorldPosition
							end
							local bL = bK:FindFirstChildWhichIsA("BasePart", _T)
							return bL and bL.Position or nil
						end
						function bn.action(bK)
							if _tf(bK) ~= "Instance" then
								return ""
							end
							return bK:GetAttribute("Action") or ""
						end
						function bn.hand(bK)
							bK = bK or bn.me()
							if _tf(bK) == "Instance" then
								return bK:GetAttribute("Hand") or "R"
							end
							return "R"
						end
						function bn.stamina(bK)
							bK = bK or bn.me()
							if _tf(bK) == "Instance" then
								local st = _tn(bK:GetAttribute("Stamina"))
								if st then
									return st
								end
							end
							return 100
						end
						function bn.hasBall(bK)
							if _tf(bK) ~= "Instance" then
								return _F
							end
							local bL = bK:FindFirstChild("Attributes")
							if bL and bL:FindFirstChild("Basketball") ~= nil then
								return _T
							end
							if bK:GetAttribute("HasBall") == _T or bK:GetAttribute("Ball") == _T then
								return _T
							end
							return bK:FindFirstChild("BallHandle") ~= nil or bK:FindFirstChild("Basketball") ~= nil
						end
						function bn.isAI(bK)
							if _tf(bK) ~= "Instance" then
								return _F
							end
							if bK.Name == "InvisCharacter" then
								return _F
							end
							if by.Players and by.Players:FindFirstChild(bK.Name) == nil then
								return _T
							end
							return bK:GetAttribute("IsAI") == _T
						end
						function bn.guarding(bK)
							if _tf(bK) ~= "Instance" then
								return _F
							end
							if bK:GetAttribute("HoldingG") == _T then
								return _T
							end
							return bn.isAI(bK)
						end
						function bn.sameTeam(bK, bL)
							if _tf(bK) ~= "Instance" or _tf(bL) ~= "Instance" then
								return _F
							end
							local tA = bK:GetAttribute("TeamIndex") or bK:GetAttribute("Team")
							local tB = bL:GetAttribute("TeamIndex") or bL:GetAttribute("Team")
							if not tA or not tB or tA == 0 or tA == "0" then
								return _F
							end
							return tA == tB
						end
						function bn.characters()
							local bK = bn.getFolder()
							if bK then
								return bK:GetChildren()
							end
							local bL = {}
							if by.Players then
								for _, bM in _ip(by.Players:GetPlayers()) do
									if bM.Character then
										bL[#bL + 1] = bM.Character
									end
								end
							end
							return bL
						end
						function bn.hoops()
							if #bA == 0 and by.Workspace then
								local bK = by.Workspace:FindFirstChild("Hoops")
								if bK then
									for _, bL in _ip(bK:GetChildren()) do
										if bL:IsA("Model") then
											local bM = bL:FindFirstChild("Goal", _T)
											if bM and bM:IsA("BasePart") then
												bA[#bA + 1] = bM.Position
											else
												local ok, cf = _pc(bL.GetBoundingBox, bL)
												if ok and cf then
													bA[#bA + 1] = cf.Position
												end
											end
										elseif bL:IsA("BasePart") then
											bA[#bA + 1] = bL.Position
										end
									end
								end
							end
							return bA
						end
						function bn.hoopByName(bK)
							if not bK or not by.Workspace then
								return nil
							end
							local bL = by.Workspace:FindFirstChild("Hoops")
							local bM = bL and bL:FindFirstChild(bK)
							if not bM then
								return nil
							end
							local bN = bM:FindFirstChild("Goal", _T)
							if bN and bN:IsA("BasePart") then
								return bN.Position
							end
							return nil
						end
						function bn.nearestHoop(bK, bL)
							if _tf(bK) ~= "Vector3" then
								local r = bn.root(bn.me())
								if not r then
									return nil, 999
								end
								bK = r.Position
							end
							local bM = nil
							local bN = 999
							for _, bO in _ip(bn.hoops()) do
								local d = bL and _vn(bK.X - bO.X, 0, bK.Z - bO.Z).Magnitude or (bK - bO).Magnitude
								if d < bN then
									bN = d
									bM = bO
								end
							end
							if not bM and bi then
								local bO, bP = bi()
								if bO then
									return bO, bP
								end
							end
							return bM, bN
						end
						function bn.hoopDist(bK)
							local r = bn.root(bK or bn.me())
							if not r then
								return 999
							end
							local _, bL = bn.nearestHoop(r.Position, _T)
							return bL
						end
						function bn.inBox(bK, bL, bM)
							if type(bK) ~= "table" or _tf(bL) ~= "Vector3" then
								return _F
							end
							local p = _tn(bM) or 0
							return bL.X >= bK.minX - p
								and bL.X <= bK.maxX + p
								and bL.Z >= bK.minZ - p
								and bL.Z <= bK.maxZ + p
						end
						local function bK(bL)
							local bM, bN = math.huge, -math.huge
							local bO, bP = math.huge, -math.huge
							local bQ = _F
							local bR = {}
							local bS = {}
							for _, bT in _ip(bL:GetDescendants()) do
								if bT:IsA("BasePart") then
									local p = bT.Position
									local s = bT.Size
									bM = _mn(bM, p.X - s.X * 0.5)
									bN = _mx(bN, p.X + s.X * 0.5)
									bO = _mn(bO, p.Z - s.Z * 0.5)
									bP = _mx(bP, p.Z + s.Z * 0.5)
									bQ = _T
								elseif bT.Name == "Attributes" and bT:FindFirstChild("Players") then
									bR[#bR + 1] = bT.Parent
								end
							end
							if #bR == 0 then
								bR[1] = bL
							end
							local bT = bQ and { minX = bM, maxX = bN, minZ = bO, maxZ = bP, center = _vn(
								(bM + bN) * 0.5,
								0,
								(bO + bP) * 0.5
							) } or nil
							if bT then
								for _, bU in _ip(bn.hoops()) do
									if bn.inBox(bT, bU, 8) then
										local bV = #bS + 1
										local bW = (bM + bN) * 0.5
										local bX = (bO + bP) * 0.5
										local bY = bN - bM
										local bZ = bP - bO
										local b0
										if bY >= bZ then
											if bU.X >= bW then
												b0 = { minX = bW - 2, maxX = bN, minZ = bO, maxZ = bP }
											else
												b0 = { minX = bM, maxX = bW + 2, minZ = bO, maxZ = bP }
											end
										else
											if bU.Z >= bX then
												b0 = { minX = bM, maxX = bN, minZ = bX - 2, maxZ = bP }
											else
												b0 = { minX = bM, maxX = bN, minZ = bO, maxZ = bX + 2 }
											end
										end
										bS[bV] = { rim = bU, box = b0 }
									end
								end
							end
							return { instance = bL, name = bL.Name, box = bT, refs = bR, halves = bS }
						end
						function bn.courts()
							if #bB == 0 and (os.clock() - bC) > 1 then
								bC = os.clock()
								local ws = by.Workspace
								local bL = ws and ws:FindFirstChild("Map")
								local bM = bL and bL:FindFirstChild("Courts")
								if bM then
									for _, bN in _ip(bM:GetChildren()) do
										local ok, bO = _pc(bK, bN)
										if ok and type(bO) == "table" and bO.box then
											bB[#bB + 1] = bO
										end
									end
								end
							end
							return bB
						end
						local function bL()
							local bM = a8 and a8.Name or ""
							for _, bN in _ip(bn.courts()) do
								for _, bO in _ip(bN.refs or {}) do
									local bP = bO:FindFirstChild("Attributes")
									local bQ = bP and bP:FindFirstChild("Players")
									if bQ then
										for bR = 1, 2 do
											local bS = bQ:FindFirstChild("Team" .. _ts(bR))
											if bS and bS:FindFirstChild(bM) then
												return bN, bO, bR
											end
										end
									end
								end
							end
							local bN = bn.root(bn.me())
							if bN then
								for _, bO in _ip(bn.courts()) do
									if bn.inBox(bO.box, bN.Position, 6) then
										return bO, bO.refs[1], nil
									end
								end
							end
							return nil, nil, nil
						end
						function bn.myCourt()
							local bM = os.clock()
							if (bM - bE.at) > 0.004 then
								local c, bN, bO = bL()
								bE.at = bM
								bE.court = c
								bE.ref = bN
								bE.team = bO
							end
							return bE.court, bE.ref, bE.team
						end
						function bn.half(bM)
							if _tf(bM) ~= "Vector3" then
								local r = bn.root(bn.me())
								if not r then
									return nil
								end
								bM = r.Position
							end
							local bN = bn.myCourt()
							local bO, bP = nil, nil
							for _, h in _pr((bN and bN.halves) or {}) do
								if h.box and h.rim then
									local d = _vn(h.rim.X - bM.X, 0, h.rim.Z - bM.Z).Magnitude
									if not bP or d < bP then
										bP = d
										bO = h
									end
								end
							end
							return bO
						end
						function bn.halfBox(bM)
							local h = bn.half(bM)
							return h and h.box or nil
						end
						function bn.courtCharacters()
							local bM = os.clock()
							if (bM - bD.at) > 0.004 then
								bD.at = bM
								local bN = bn.myCourt()
								local bO = bn.characters()
								if bN and bN.box then
									local bP = {}
									for _, ch in _ip(bO) do
										local r = bn.root(ch)
										if r and bn.inBox(bN.box, r.Position, 8) then
											bP[#bP + 1] = ch
										end
									end
									bD.list = bP
								else
									bD.list = bO
								end
							end
							return bD.list
						end
						function bn.onMyCourt(bM)
							return _tfd(bn.courtCharacters(), bM) ~= nil
						end
						function bn.warmup()
							local _, bM = bn.myCourt()
							if bM then
								if bM:GetAttribute("StartedGame") ~= _T then
									return _T
								end
							elseif br.isPractical() and br.kind() == "Match" then
								return _T
							end
							for _, ch in _ip(bn.courtCharacters()) do
								if ch:GetAttribute("Action") == "TipOff" then
									return _T
								end
							end
							return _F
						end
						function bn.inVoid(bM)
							local r = bn.root(bM or bn.me())
							if not r then
								return _F
							end
							local bN = bn.courts()
							if #bN == 0 then
								return r.Position.Y < -200
							end
							for _, bO in _ip(bN) do
								for _, h in _pr(bO.halves or {}) do
									if h.rim and r.Position.Y > (h.rim.Y - 30) then
										return _F
									end
								end
							end
							return _T
						end
						function bn.courtBalls()
							local ws = by.Workspace
							local bM = ws and ws:FindFirstChild("Basketballs")
							local bN = bM and bM:GetChildren() or {}
							if #bn.courts() == 0 then
								return bN
							end
							local bO, bP = bn.myCourt()
							if not bO then
								return {}
							end
							if bP then
								local bQ = bP:FindFirstChild("Attributes")
								local bR = bQ and bQ:FindFirstChild("Basketball")
								if bR and bR:IsA("ObjectValue") and bR.Value then
									return { bR.Value }
								end
							end
							local bQ = {}
							for _, b in _ip(bN) do
								if b:IsA("BasePart") and bn.inBox(bO.box, b.Position, 6) then
									bQ[#bQ + 1] = b
								end
							end
							return bQ
						end
						function bn.findLooseBall()
							local bM = bn.courtBalls()
							local r = bn.root(bn.me())
							if r and #bM > 0 then
								local bN, bO = nil, math.huge
								for _, b in _ip(bM) do
									if b:IsA("BasePart") then
										local d = (b.Position - r.Position).Magnitude
										if d < bO then
											bO = d
											bN = b
										end
									end
								end
								if bN then
									return bN, bO
								end
							end
							if bj then
								return bj()
							end
							return nil, math.huge
						end
						function bn.courtGame()
							local bM, bN, bO = bn.myCourt()
							if not bM then
								return nil
							end
							local bP = bM.halves or {}
							local bQ = bP[1] and bP[1].rim or nil
							local bR = bP[2] and bP[2].rim or bQ
							local bS = #bP >= 2
							local bT = bQ
							if bS and bO == 2 then
								bT = bR
							end
							return {
								court = bM,
								ref = bN,
								team = bO,
								full = bS,
								box = bM.box,
								front = bP[bO or 1] and bP[bO or 1].box or bM.box,
								ballRim = bT,
								top = 33.5,
								corner = 34,
							}
						end
						function bn.ballRim(bM)
							local g = bn.courtGame()
							if g and g.ballRim then
								return g.ballRim
							end
							local h = bn.half(bM)
							if h and h.rim then
								return h.rim
							end
							return (bn.nearestHoop(bM, _T))
						end
						function bn.findMeterBillboards(bM)
							bM = bM or bn.me()
							local bN = {}
							if _tf(bM) ~= "Instance" then
								return bN
							end
							for _, bO in _ip({ bM:FindFirstChild("HumanoidRootPart"), bM:FindFirstChild("Head") }) do
								if bO then
									for _, bP in _ip(bO:GetChildren()) do
										if
											bP:IsA("BillboardGui")
											and bP.Name:match("^Meter_")
											and bP:FindFirstChild("Meter_Fill")
										then
											bN[#bN + 1] = bP
										end
									end
								end
							end
							return bN
						end
						function bn.proxy()
							if bH and bH.Parent then
								return bG, bH, bI
							end
							if type(bv.getgc) == "function" then
								local ok, bM = _pc(bv.getgc, _T)
								if ok and type(bM) == "table" then
									for i = 1, #bM do
										local bN = bM[i]
										if type(bN) == "table" then
											local bO = _rg(bN, "ProxyCharacter")
											if _tf(bO) == "Instance" and bO:IsA("BasePart") then
												bG = bN
												bH = bO
												bI = bO:FindFirstChild("MovementVelocity")
												return bG, bH, bI
											end
										end
									end
								end
							end
							return nil, nil, nil
						end
						function bn.state()
							local bM = bn.proxy()
							if type(bM) == "table" then
								return bM
							end
							local ps = a8 and a8:FindFirstChild("PlayerScripts")
							local bN = ps and ps:FindFirstChild("Aero")
							if bN then
								local bO = bN:FindFirstChild("Modules")
								local bP = bO and bO:FindFirstChild("Components")
								local bQ = bP and bP:FindFirstChild("Character")
								if bQ then
									local bR = {}
									local bS = bQ:FindFirstChild("Movement")
									local bT = bQ:FindFirstChild("Collision")
									if bS and bS:IsA("ModuleScript") then
										local bU, bV = _pc(require, bS)
										if bU and type(bV) == "table" then
											bR.Movement = bV
										end
									end
									if bT and bT:IsA("ModuleScript") then
										local bU, bV = _pc(require, bT)
										if bU and type(bV) == "table" then
											bR.Collision = bV
										end
									end
									if next(bR) ~= nil then
										return bR
									end
								end
							end
							return nil
						end
						function bn.moveDirection()
							local st = bn.state()
							local bM = type(st) == "table" and _rg(st, "Movement") or nil
							local bN = type(bM) == "table" and _rg(bM, "lastMoveDirection") or nil
							if _tf(bN) == "Vector3" then
								return bN
							end
							local bO = bn.humanoid(bn.me())
							if bO then
								return bO.MoveDirection
							end
							return _V3.zero
						end
						function bn.ballSpeed()
							local ch = bn.me()
							local bM = ch and ch:GetAttribute("ServerVelocity")
							if _tf(bM) ~= "Vector3" then
								local _, bN = bn.proxy()
								bM = bN and bN.AssemblyLinearVelocity or nil
							end
							if _tf(bM) == "Vector3" then
								return bJ(bM).Magnitude
							end
							return 0
						end
						function bn.profile()
							if bF and _rg(bF, "Slots") then
								return bF
							end
							if type(bv.getgc) == "function" then
								local ok, bM = _pc(bv.getgc, _T)
								if ok and type(bM) == "table" then
									for _, bN in _ip(bM) do
										if type(bN) == "table" then
											local pd = _rg(bN, "ProfileData")
											if
												type(pd) == "table"
												and _rg(pd, "Coins") ~= nil
												and type(_rg(pd, "Slots")) == "table"
											then
												bF = pd
												return pd
											end
										end
									end
								end
							end
							return nil
						end
						function bn.inventoryProfile()
							if type(bv.getgc) == "function" then
								local ok, bM = _pc(bv.getgc, _T)
								if ok and type(bM) == "table" then
									for _, bN in _ip(bM) do
										if type(bN) == "table" then
											local pd = _rg(bN, "ProfileData")
											if type(pd) == "table" and type(_rg(pd, "Inventory")) == "table" then
												return pd
											end
										end
									end
								end
							end
							return nil
						end
						function bn.slot()
							local bM = bn.profile()
							if not bM or type(bM.Slots) ~= "table" then
								return nil
							end
							return bM.Slots[bM.Slot] or bM.Slots[_ts(bM.Slot)]
						end
						function bn.getInventoryService()
							if type(bv.getgc) ~= "function" then
								return nil
							end
							local ok, bM = _pc(bv.getgc, _T)
							if not ok or type(bM) ~= "table" then
								return nil
							end
							for _, bN in _ip(bM) do
								if type(bN) == "table" and _rg(bN, "EquipItem") and _rg(bN, "GetShoe") then
									return bN
								end
							end
							return nil
						end
						function bn.getAppearanceController()
							local bM = bn.me()
							if not bM or type(bv.getgc) ~= "function" then
								return nil
							end
							local ok, bN = _pc(bv.getgc, _T)
							if not ok or type(bN) ~= "table" then
								return nil
							end
							for _, bO in _ip(bN) do
								if
									type(bO) == "table"
									and _rg(bO, "model") == bM
									and type(_rg(bO, "appearanceData")) == "table"
								then
									return bO
								end
							end
							return nil
						end
						function bn.getGreenEffectsController()
							if type(bv.getgc) ~= "function" then
								return nil
							end
							local ok, bM = _pc(bv.getgc, _T)
							if not ok or type(bM) ~= "table" then
								return nil
							end
							for _, bN in _ip(bM) do
								if
									type(bN) == "table"
									and type(_rg(bN, "RunEffect")) == "function"
									and type(_rg(bN, "BindRender")) == "function"
								then
									return bN
								end
							end
							return nil
						end
						function bn.getGreenEffectsConfig()
							local rs = by.ReplicatedStorage
							local bM = rs and rs:FindFirstChild("Aero")
							local bN = bM and bM:FindFirstChild("Shared")
							local bO = bN and bN:FindFirstChild("Config")
							local bP = bO and bO:FindFirstChild("GreenEffects")
							if bP and bP:IsA("ModuleScript") then
								local ok, bQ = _pc(require, bP)
								if ok and type(bQ) == "table" and type(bQ.Effects) == "table" then
									return bQ.Effects
								end
							end
							return nil
						end
						local bM = { 2.5, 4.5, 6.5, 8.5, 10.5, 13.0 }
						local bN = {}
						for bO, bP in _ip({ 100, 70, 70, 35, 15, 5, 0 }) do
							bN[bO] = { mean = bP, n = 0 }
						end
						local bO = { ai = { mean = 5, n = 0 }, human = { mean = 5, n = 0 } }
						local function bP(bQ)
							for bR, bS in _ip(bM) do
								if bQ < bS then
									return bR
								end
							end
							return #bM + 1
						end
						function bt.closest(bQ, bR, bS)
							local bT = bn.root(bQ)
							if not bT or _tf(bR) ~= "Vector3" then
								return nil, nil
							end
							local bU = bJ(bT.Position)
							local bV = bJ(bR) - bU
							if bV.Magnitude < 0.5 then
								return nil, nil
							end
							local bW = bV.Unit
							local bX, bY = nil, nil
							for _, bZ in _ip(bS or {}) do
								if bn.guarding(bZ) then
									local b0 = bn.root(bZ)
									if b0 then
										local b1 = bJ(b0.Position) - bU
										local d = b1.Magnitude
										if d > 0.1 and (d <= 6 or b1.Unit:Dot(bW) >= 0.3) then
											if not bX or d < bX then
												bX = d
												bY = bZ
											end
										end
									end
								end
							end
							return bX, bY
						end
						function bt.percent(bQ)
							if type(bQ) ~= "number" then
								return 0
							end
							local bR = bN[bP(bQ)]
							local bS = _mf((bR and bR.mean or 0) + 0.5)
							return _mc(bS, 0, 100)
						end
						function bt.learn(bQ, bR)
							if type(bQ) ~= "number" or type(bR) ~= "number" or bQ > 12 then
								return
							end
							local bS = bN[bP(bQ)]
							if bS then
								bS.mean = bS.mean + (bR - bS.mean) / (_mn(bS.n, 20) + 3)
								bS.n = bS.n + 1
							end
						end
						function bt.closeOut(bQ)
							return bO[bQ and "ai" or "human"].mean
						end
						function bt.learnClose(bQ, bR, bS)
							if not bR or not bS or bR < 4.5 or bR > 16 then
								return
							end
							local bT = bO[bQ and "ai" or "human"]
							local bU = _mx(0, bR - bS)
							local bV = (bU > bT.mean) and 3 or 12
							bT.mean = _mc(bT.mean + (bU - bT.mean) / bV, 1, 10)
							bT.n = bT.n + 1
						end
						function bt.live()
							local me = bn.me()
							local bQ = me and bn.root(me)
							if not bQ then
								return 0
							end
							local bR = bn.nearestHoop(bQ.Position, _T)
							if not bR then
								return 0
							end
							local bS = {}
							for _, ch in _ip(bn.characters()) do
								if
									ch ~= me
									and bn.guarding(ch)
									and ch.Name ~= "InvisCharacter"
									and not bn.sameTeam(ch, me)
								then
									bS[#bS + 1] = ch
								end
							end
							local bT = bt.closest(me, bR, bS)
							if bT then
								return bt.percent(bT)
							end
							if bk then
								return (bk())
							end
							return 0
						end
						function bt.loadStats()
							if type(bv.readfile) ~= "function" or not by.HttpService then
								return
							end
							local bQ, bR = _pc(bv.readfile, "KatalystHub/PracticalBasketball/contest_v3.json")
							if bQ and type(bR) == "string" then
								local bS, bT = _pc(by.HttpService.JSONDecode, by.HttpService, bR)
								if bS and type(bT) == "table" then
									for bU, bV in _ip(bT) do
										if bN[bU] and type(bV) == "table" and _tn(bV.mean) then
											bN[bU] = { mean = _tn(bV.mean), n = _tn(bV.n) or 0 }
										end
									end
								end
							end
							local bS, bT = _pc(bv.readfile, "KatalystHub/PracticalBasketball/closeout_v1.json")
							if bS and type(bT) == "string" then
								local bU, bV = _pc(by.HttpService.JSONDecode, by.HttpService, bT)
								if bU and type(bV) == "table" then
									for k, bW in _pr(bO) do
										local bX = bV[k]
										if type(bX) == "table" and _tn(bX.mean) then
											bW.mean = _tn(bX.mean)
											bW.n = _tn(bX.n) or 0
										end
									end
								end
							end
						end
						function bt.saveStats()
							if type(bv.writefile) ~= "function" or not by.HttpService then
								return
							end
							if type(bv.makefolder) == "function" then
								_pc(bv.makefolder, "KatalystHub")
								_pc(bv.makefolder, "KatalystHub/PracticalBasketball")
							end
							_pc(function()
								bv.writefile(
									"KatalystHub/PracticalBasketball/contest_v3.json",
									by.HttpService:JSONEncode(bN)
								)
							end)
							local bQ = {}
							for k, bR in _pr(bO) do
								bQ[k] = { mean = _mf(bR.mean * 10 + 0.5) / 10, n = bR.n }
							end
							_pc(function()
								bv.writefile(
									"KatalystHub/PracticalBasketball/closeout_v1.json",
									by.HttpService:JSONEncode(bQ)
								)
							end)
						end
						bm.Court = bn
						bl.Court = bn
					end
					do
						local bA = {
							["Hesitation"] = { R = "Z", L = "C" },
							["Crossover"] = { R = "Z", L = "C" },
							["Between The Legs"] = { R = "X", L = "V" },
							["Behind The Back"] = { R = "X", L = "V" },
							["Spin"] = { R = "XC", L = "VC" },
							["Half Spin"] = { R = "XC", L = "VC" },
						}
						local function bB(bC, bD)
							if not bC then
								return nil
							end
							if br.isPractical() then
								local bE = bC:FindFirstChild(bD)
								if bE then
									return bE
								end
								local ok, bF = _pc(bC.WaitForChild, bC, bD, 3)
								if ok then
									return bF
								end
								return nil
							end
							return bC:FindFirstChild(bD)
						end
						function bm.resolveAeroRoot()
							local rs = by.ReplicatedStorage
							if not rs then
								return nil
							end
							local bC = bB(rs, "Aero")
							local bD = bC and bB(bC, "AeroRemoteServices") or nil
							bx.AeroRoot = bD
							return bD
						end
						function bm.resolveServices()
							local bC = bm.resolveAeroRoot()
							if not bC then
								return bx.Services
							end
							local bD = {
								Input = "InputService",
								Meter = "MeterService",
								Interface = "InterfaceService",
								Player = "PlayerService",
								Spot = "SpotService",
								Queue = "QueueService",
								Gamemode = "GamemodeService",
								Teleport = "TeleportService",
								Inventory = "InventoryService",
							}
							for bE, bF in _pr(bD) do
								local bG = bC:FindFirstChild(bF)
								if bG then
									bx.Services[bE] = bG
									bm[bE] = bG
								end
							end
							return bx.Services
						end
						function bm.get(bC, bD)
							local bE = bC
							if type(bE) == "string" then
								bE = bx.Services[bE] or (bd and bd(bE))
								if not bE then
									local bF = bx.AeroRoot or bm.resolveAeroRoot()
									bE = bF and bF:FindFirstChild(bC) or nil
								end
							end
							if _tf(bE) ~= "Instance" then
								return nil
							end
							local bF = bE.Name .. "." .. _ts(bD)
							local bG = bx.Cache[bF]
							if bG and bG.Parent == bE then
								return bG
							end
							local bH = bE:FindFirstChild(bD)
							if bH then
								bx.Cache[bF] = bH
							end
							return bH
						end
						function bm.on(bC, bD, bE)
							if type(bE) ~= "function" then
								return nil
							end
							local bF = bm.get(bC, bD)
							if not bF or not bF:IsA("RemoteEvent") then
								return nil
							end
							local bG = bF.OnClientEvent:Connect(bE)
							_tin(bx.EventConns, bG)
							bz:Give(bG)
							return bG
						end
						function bm.send(bC, bD, ...)
							local bE = bC
							local bF = bD
							if type(bC) == "string" and bx.Services[bC] == nil and not bC:find("Service$") then
								local bG = bx.Services.Input or bm.get("InputService", bC)
								if bG and _tf(bx.Services.Input) == "Instance" then
									bF = bC
									bE = bx.Services.Input
								end
							end
							local bG = bm.get(bE, bF)
							if not bG then
								return _F, "missing remote: " .. _ts(bF)
							end
							if bG:IsA("RemoteEvent") then
								bx.Sending = _T
								local ok, bH = _pc(bG.FireServer, bG, ...)
								bx.Sending = _F
								if not ok then
									warn("[KatalystHub:Remote] " .. _ts(bF) .. ": " .. _ts(bH))
									return _F, bH
								end
								bx.LastActions[_ts(bF)] = os.clock()
								return _T, nil
							elseif bG:IsA("RemoteFunction") then
								bx.Sending = _T
								local ok, bH = _pc(bG.InvokeServer, bG, ...)
								bx.Sending = _F
								if not ok then
									warn("[KatalystHub:Remote] " .. _ts(bF) .. ": " .. _ts(bH))
									return _F, bH
								end
								bx.LastActions[_ts(bF)] = os.clock()
								return _T, bH
							end
							return _F, "unsupported remote type"
						end
						function bm.invoke(bC, bD, ...)
							local bE = bm.get(bC, bD)
							if not bE or not bE:IsA("RemoteFunction") then
								return _F, nil
							end
							bx.Sending = _T
							local ok, bF = _pc(bE.InvokeServer, bE, ...)
							bx.Sending = _F
							if ok then
								return _T, bF
							end
							return _F, nil
						end
						function bm.shoot(bC)
							bx.PressedAt = os.clock()
							bw.MeterState.pressedAt = bx.PressedAt
							bw.MeterState.releasedForShot = _F
							local bD = bx.Services.Input or bm.resolveServices().Input
							if bD then
								if bC then
									return bm.send(bD, "Shoot", { Shoot = _T, Input = "E", UseSpace = _T })
								end
								return bm.send(bD, "Shoot", { Shoot = _T, Input = "E" })
							end
							return bf("InputService", "Shoot", { Shoot = _T, Input = "E" })
						end
						function bm.release()
							bw.MeterState.releasedForShot = _T
							local bC = bx.Services.Input or bm.resolveServices().Input
							if bC then
								return bm.send(bC, "Shoot", { Shoot = _F })
							end
							return bf("InputService", "Shoot", { Shoot = _F })
						end
						function bm.spaceDown()
							bx.PressedAt = os.clock()
							bw.MeterState.pressedAt = bx.PressedAt
							bw.MeterState.releasedForShot = _F
							local bC = bx.Services.Input or bm.resolveServices().Input
							if bC then
								bm.send(bC, "Shoot", { Shoot = _T, Input = "E", UseSpace = _T })
								bm.send(bC, "Jump")
								return _T
							end
							return _F
						end
						function bm.selfLob()
							local bC = bx.Services.Input or bm.resolveServices().Input
							if not bC or not a8 then
								return _F
							end
							bm.send(bC, "Lob", _T)
							bm.send(bC, "Pass", { Player = a8.Name, PassType = 4 })
							return _T
						end
						function bm.dribble(bC, bD)
							local me = bn.me()
							local bE = bD ~= _F and me ~= nil and me:GetAttribute("Sprinting") == _T
							local bF = bx.Services.Input or bm.resolveServices().Input
							if bF then
								return bm.send(bF, "Dribble", bC, bE, bn.moveDirection())
							end
							return bf("InputService", "Dribble", bC, bE, bn.moveDirection())
						end
						function bm.move(bC)
							local bD = bA[bC]
							if bD then
								local bE = bn.hand() == "L" and "L" or "R"
								return bm.dribble(bD[bE])
							end
							return bm.dribble(bC)
						end
						function bm.jump(bC)
							local bD = bx.Services.Input or bm.resolveServices().Input
							if bD then
								return bm.send(bD, "Jump", bC)
							end
							return bf("InputService", "Jump", bC)
						end
						function bm.sprint(bC)
							local bD = bx.Services.Input or bm.resolveServices().Input
							if bD then
								return bm.send(bD, "Sprint", bC == _T)
							end
							return bf("InputService", "Sprint", bC == _T)
						end
						function bm.wantSprint(bC, bD)
							local bE = _ts(bC or "default")
							bx.SprintSources[bE] = bD and _T or nil
							local bF = next(bx.SprintSources) ~= nil
							if bF ~= bx.Sprinting then
								bx.Sprinting = bF
								bm.sprint(bF)
							end
						end
						function bm.holdG(bC)
							local bD = bC == _T
							if bD ~= bx.HoldingG then
								bx.HoldingG = bD
								local bE = bx.Services.Input or bm.resolveServices().Input
								if bE then
									return bm.send(bE, "HoldG", { HoldingG = bD })
								end
								return bf("InputService", "HoldG", { HoldingG = bD })
							end
							return _T
						end
						function bm.pass(bC, bD)
							local bE = bx.Services.Input or bm.resolveServices().Input
							if bE then
								return bm.send(bE, "Pass", { Player = bC, PassType = bD })
							end
							return bf("InputService", "Pass", { Player = bC, PassType = bD })
						end
						function bm.steal()
							local bC = bx.Services.Input or bm.resolveServices().Input
							if bC then
								return bm.send(bC, "Steal")
							end
							return bf("InputService", "Steal")
						end
						function bm.screen(bC)
							local bD = bx.Services.Input or bm.resolveServices().Input
							if bD then
								return bm.send(bD, "Screen", bC == _T)
							end
							return bf("InputService", "Screen", bC == _T)
						end
						function bm.gather(bC, bD)
							local bE = bx.Services.Input or bm.resolveServices().Input
							if bE then
								return bm.send(bE, "Gather", bC, bD)
							end
							return bf("InputService", "Gather", bC, bD)
						end
						function bm.setMeter(bC)
							local bD = bx.Services.Player or bm.resolveServices().Player
							if bD then
								return bm.send(bD, "UpdateSetting", { "Meter" }, "Type", bC)
							end
							return bf("PlayerService", "UpdateSetting", { "Meter" }, "Type", bC)
						end
						function bm.enterBlacktop()
							local ok, bC = bm.invoke("Interface", "JoinPlace", "BlacktopMatchmaking")
							if ok then
								return bC == _T
							end
							return _F
						end
						function bm.joinPlace(bC)
							local ok, bD = bm.invoke("Teleport", "JoinPlace", bC)
							if ok then
								return bD == _T
							end
							local bE, bF = bm.invoke("Interface", "JoinPlace", bC)
							return bE and bF == _T
						end
						function bm.queueReady(bC)
							local ok, bD = bm.invoke("Queue", "Ready", bC == _T)
							return ok and bD == _T
						end
						function bm.joinQueue(bC)
							local ok, bD = bm.invoke("Gamemode", "JoinMatchmaking", bC)
							return ok and bD == _T
						end
						function bm.queueMode(bC)
							local ok, bD = bm.invoke("Queue", "SelectMode", bC)
							return ok and bD == _T
						end
						function bm.queueAnyRegion(bC)
							local ok, bD = bm.invoke("Queue", "SetAnyRegion", bC == _T)
							return ok and bD == _T
						end
						function bm.leaveRec()
							local ok, bC = bm.invoke("Interface", "LeaveRec")
							return ok and bC == _T
						end
						function bm.joinSpot(bC)
							if type(bC) ~= "table" then
								return _F
							end
							local bD = bx.Services.Spot or bm.resolveServices().Spot
							if bD then
								return bm.send(
									bD,
									"JoinSpot",
									{ Court = bC.court, SpotType = bC.side, SpotIndex = bC.index }
								)
							end
							return _F
						end
						function bm.firePromptSafe(bC)
							if _tf(bC) ~= "Instance" or type(bv.fireproximityprompt) ~= "function" then
								return _F
							end
							local bD = bC:IsA("ProximityPrompt") and bC
								or bC:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bD then
								return _F
							end
							return (_pc(bv.fireproximityprompt, bD))
						end
						function bm.fireTouchSafe(bC)
							local bD = bn.root(bn.me())
							if _tf(bC) ~= "Instance" or not bD or type(bv.firetouchinterest) ~= "function" then
								return _F
							end
							local bE = bC:IsA("BasePart") and bC or bC:FindFirstChildWhichIsA("BasePart", _T)
							if not bE then
								return _F
							end
							_pc(bv.firetouchinterest, bD, bE, 0)
							_tkw()
							_pc(bv.firetouchinterest, bD, bE, 1)
							return _T
						end
					end
					do
						local bA = _F
						local bB = nil
						local bC = -10
						local function bD(bE, bF, bG)
							if not aV("RemoteTrafficSpy", _F) then
								return
							end
							if bE == "UpdateMouse" or bE == "CharacterState" then
								return
							end
							_tin(bw.RemoteTraffic, { t = os.clock(), remote = _ts(bE), method = _ts(bF), argc = bG })
							if #bw.RemoteTraffic > 150 then
								_trm(bw.RemoteTraffic, 1)
							end
						end
						function bl.installNamecallHook()
							if bA then
								return _T
							end
							if type(bv.hookmetamethod) ~= "function" then
								bw.Installed.Namecall = _F
								return _F
							end
							local bE = nil
							local ok, bF = _pc(function()
								return bv.hookmetamethod(
									game,
									"__namecall",
									bv.newcclosure(function(self, ...)
										local bG = bl.getNamecallSafe()
										local bH = bl.checkCallerSafe()
										if not bH and self == a8 and bG:lower() == "kick" then
											if aV("AntiKick", _T) then
												bw.KickBlockCount = (bw.KickBlockCount or 0) + 1
												bl.logBypass("Blocked LocalPlayer:Kick() #" .. _ts(bw.KickBlockCount))
												if not aV("SilentBypass", _F) then
													_tks(bl.notify, "Anti Kick", "Blocked a kick", 3, "Info")
												end
												return nil
											end
										end
										if not bH and (bG == "FireServer" or bG == "InvokeServer") then
											if _tf(self) == "Instance" then
												bD(self.Name, bG, _sl("#", ...))
												local bI = bw.Handlers[self]
												if bI and #bI > 0 and bn.alive() then
													for _, fn in _ip(bI) do
														local bJ, bK = _pc(fn, self, bG, ...)
														if bJ and bK == _T then
															return nil
														end
													end
												end
											end
										end
										if bE then
											return bE(self, ...)
										end
										return nil
									end)
								)
							end)
							if ok and type(bF) == "function" then
								bE = bF
								bw.Originals.Namecall = bF
								bw.Installed.Namecall = _T
								bw.Installed.Kick = _T
								bA = _T
								return _T
							end
							return _F
						end
						function bl.restoreNamecallHook()
							if not bA or not bw.Originals.Namecall then
								return
							end
							if type(bv.getrawmetatable) == "function" and type(bv.setreadonly) == "function" then
								local ok, mt = _pc(bv.getrawmetatable, game)
								if ok and type(mt) == "table" then
									_pc(function()
										bv.setreadonly(mt, _F)
										mt.__namecall = bw.Originals.Namecall
										bv.setreadonly(mt, _T)
									end)
								end
							elseif type(bv.hookmetamethod) == "function" then
								_pc(bv.hookmetamethod, game, "__namecall", bw.Originals.Namecall)
							end
							bA = _F
							bw.Installed.Namecall = _F
						end
						function bl.on(bE, bF)
							if _tf(bE) ~= "Instance" or type(bF) ~= "function" then
								return nil
							end
							local bG = bw.Handlers[bE]
							if not bG then
								bG = {}
								bw.Handlers[bE] = bG
							end
							for _, bH in _ip(bG) do
								if bH == bF then
									return bF
								end
							end
							bG[#bG + 1] = bF
							bl.installNamecallHook()
							return bF
						end
						function bl.off(bE, bF)
							if not bE then
								return
							end
							local bG = bw.Handlers[bE]
							if not bG then
								return
							end
							local bH = _tfd(bG, bF)
							if bH then
								_trm(bG, bH)
								if #bG == 0 then
									bw.Handlers[bE] = nil
								end
							end
						end
						local function bE()
							if type(bv.getgc) ~= "function" then
								return nil
							end
							local ok, bF = _pc(bv.getgc, _T)
							if not ok or type(bF) ~= "table" then
								return nil
							end
							for _, bG in _ip(bF) do
								if type(bG) == "table" then
									local bH = _rg(bG, "Shoot")
									local bI = _rg(bG, "Jump")
									if
										type(bH) == "table"
										and type(bI) == "table"
										and type(_rg(bH, "Fire")) == "function"
									then
										return bG
									end
								end
							end
							return nil
						end
						function bl.getInputTable()
							if bB and type(_rg(bB, "Shoot")) == "table" then
								return bB
							end
							local bF = os.clock()
							if (bF - bC) > 1 then
								bC = bF
								bB = bE()
							end
							return bB
						end
						function bl.wrap(bF, bG)
							if type(bF) ~= "string" or type(bG) ~= "function" then
								return _F
							end
							local bH = bl.getInputTable()
							local bI = bH and _rg(bH, bF) or nil
							if type(bI) ~= "table" or type(_rg(bI, "Fire")) ~= "function" then
								return _F
							end
							local bJ = bw.WrappedInputs[bI]
							if bJ then
								for _, fn in _ip(bJ.handlers) do
									if fn == bG then
										return _T
									end
								end
								bJ.handlers[#bJ.handlers + 1] = bG
								return _T
							end
							local bK = _rg(bI, "Fire")
							bJ = { action = bF, entry = bI, original = bK, handlers = { bG } }
							bw.WrappedInputs[bI] = bJ
							bI.Fire = function(bL, ...)
								local bM = table.pack(...)
								for _, h in _ip(bJ.handlers) do
									local bN, bO = _pc(h, bK, bL, table.unpack(bM, 1, bM.n))
									if bN and bO == _T then
										return nil
									end
								end
								return bK(bL, table.unpack(bM, 1, bM.n))
							end
							bw.Installed.InputWrap = _T
							return _T
						end
						function bl.restoreWrappedInputs()
							for bF, bG in _pr(bw.WrappedInputs) do
								if type(bF) == "table" and bG and type(bG.original) == "function" then
									_pc(function()
										if _rg(bF, "Fire") ~= bG.original then
											bF.Fire = bG.original
										end
									end)
								end
							end
							table.clear(bw.WrappedInputs)
							bw.Installed.InputWrap = _F
						end
					end
					do
						local bA = bw.MeterState
						local bB = _F
						local bC = nil
						local function bD(bE)
							return bE ~= nil and bE == bn.me()
						end
						local function bE(bF, bG, bH)
							local bI
							if type(bH) == "number" then
								bI = _sf("Last shot: %s (%s, %+.1fms)", _ts(bF), _ts(bG), bH)
							else
								bI = _sf("Last shot: %s (%s)", _ts(bF), _ts(bG))
							end
							aQ._LastShotText = bI
							if aQ._LastShotLabel and type(aQ._LastShotLabel.SetText) == "function" then
								_pc(aQ._LastShotLabel.SetText, aQ._LastShotLabel, bI)
							end
						end
						local function bF(bG, bH)
							if not aQ.AutoCalibrate or type(bG) ~= "string" then
								return
							end
							local bI = 0
							if bG == "Very Early" then
								bI = 14
							elseif bG == "Early" then
								bI = 8
							elseif bG == "Slightly Early" then
								bI = 3.5
							elseif bG == "Slightly Late" then
								bI = -3.5
							elseif bG == "Late" then
								bI = -8
							elseif bG == "Very Late" then
								bI = -14
							end
							if bI == 0 then
								return
							end
							local bJ = _tn(aQ.MeterTimings[bH]) or 0
							local bK = _mc(_mf((bJ + bI) * 10 + 0.5) / 10, -120, 120)
							aQ.MeterTimings[bH] = bK
							local bL = aN and aN.Options and aN.Options["Timing" .. _ts(bH)]
							if bL and type(bL.SetValue) == "function" then
								_pc(bL.SetValue, bL, bK, _T)
							end
						end
						function bl.bindMeterOffsetWatcher(bG)
							if bC == bG then
								return
							end
							bC = bG
							bz:Drop("meterOffset")
							if _tf(bG) ~= "Instance" then
								return
							end
							local bH = _tn(bG:GetAttribute("meterOffset"))
							if bH then
								bA.meterOffset = bH
							end
							local bI, bJ = _pc(bG.GetAttributeChangedSignal, bG, "meterOffset")
							if bI and bJ then
								bz:Give(
									bJ:Connect(function()
										bA.meterOffset = _tn(bG:GetAttribute("meterOffset")) or 0
									end),
									"meterOffset"
								)
							end
						end
						function bl.hideGameMetersFor(bG)
							for _, bH in _ip(bn.findMeterBillboards(bG)) do
								if not bA.savedMeters[bH] then
									local bI = bH:FindFirstChild("Meter_Fill")
									local bJ = bI and bI:FindFirstChild("FillGradient")
									local bK = bH:FindFirstChild("Meter_Green")
									local bL = bH:FindFirstChild("Meter_Base")
									bA.savedMeters[bH] = {
										size = bH.Size,
										fill = bI and bI.ImageColor3 or nil,
										gradient = bJ and bJ.Color or nil,
										green = bK and bK.ImageColor3 or nil,
										back = bL and bL.ImageColor3 or nil,
									}
								end
								bH.Size = _un()
							end
						end
						function bl.restoreGameMeters()
							for bG, bH in _pr(bA.savedMeters) do
								if _tf(bG) == "Instance" and bG.Parent then
									_pc(function()
										bG.Size = bH.size
										local bI = bG:FindFirstChild("Meter_Fill")
										if bI and bH.fill then
											bI.ImageColor3 = bH.fill
											local bJ = bI:FindFirstChild("FillGradient")
											if bJ and bH.gradient then
												bJ.Color = bH.gradient
											end
										end
										local bJ = bG:FindFirstChild("Meter_Green")
										if bJ and bH.green then
											bJ.ImageColor3 = bH.green
										end
										local bK = bG:FindFirstChild("Meter_Base")
										if bK and bH.back then
											bK.ImageColor3 = bH.back
										end
									end)
								end
							end
							table.clear(bA.savedMeters)
						end
						local function bG(bH)
							local bI = bu.METER_PEAKS[bH] or 1
							local bJ = _tn(aQ.MeterTimings[bH]) or 0
							local bK = math.random(1, 100)
							if bK > (_tn(aQ.GreenChance) or 100) then
								local bL = bu.NON_PERFECT_OFFSETS
								bJ += bL[math.random(1, #bL)]
							end
							local bL = aV("PingCompensation", _T) and bu.getReleaseCompensationSeconds() or 0
							local bM = (bA.rate and bA.rate > 0.05) and bA.rate or 1.25
							local bN = _mc(bI - (bL * bM) + (bJ / 1000), 0.55, bI)
							return bN, bJ
						end
						local function bH(bI)
							if bA.releasedForShot then
								return
							end
							bA.releasedForShot = _T
							if aQ.PerfectTiming or aV("HookShotMeter", _T) then
								bm.release()
								if a7 then
									_pc(a7.SendKeyEvent, a7, _F, Enum.KeyCode.E, _F, game)
									_pc(a7.SendKeyEvent, a7, _F, Enum.KeyCode.Space, _F, game)
								end
								bE("Released", bI, aQ.MeterTimings[bI])
							end
						end
						function bl.installShotMeterHooks()
							if bB then
								return _T
							end
							bm.resolveServices()
							local bI = bm.on("Meter", "RegisterPacket", function(bJ, bK, bL)
								if not bD(bJ) then
									return
								end
								bl.bindMeterOffsetWatcher(bJ)
								local bM = type(bK) == "string" and bK or "Vertical"
								local bN = os.clock()
								bA.live = _T
								bA.preview = _F
								bA.kind = bM
								bA.top = bu.METER_PEAKS[bM] or 1
								bA.val = 0
								bA.rate = 0
								bA.lastVal = 0
								bA.lastAt = bN
								bA.moveAt = bN
								bA.moveVal = 0
								bA.size = bL
								bA.grade = nil
								bA.releasedForShot = _F
								bA.shotGen = (bA.shotGen or 0) + 1
								table.clear(bA.samples)
							end)
							local bJ = bm.on("Meter", "UpdateGreenWindow", function(bK, bL)
								if not bD(bK) then
									return
								end
								local bM = _tn(bL)
								local bN = os.clock()
								if bM then
									bA.val = bM
									local dt = bN - (bA.lastAt or bN)
									if dt > 0.001 and bM > (bA.lastVal or 0) then
										bA.samples[#bA.samples + 1] = { bN - (bA.moveAt or bN), bM }
										if #bA.samples > 12 then
											_trm(bA.samples, 1)
										end
										local bO = bu.linearRegressRate(bA.samples)
										bA.rate = bO or ((bM - bA.lastVal) / dt)
									end
									bA.lastVal = bM
									bA.lastAt = bN
									if
										(aQ.PerfectTiming or aV("HookShotMeter", _T))
										and bA.live
										and not bA.releasedForShot
									then
										local bO = bG(bA.kind)
										if bM >= bO then
											bH(bA.kind)
										end
									end
								else
									bA.size = bL
								end
							end)
							local bK = bm.on("Meter", "UnregisterPacket", function(bL)
								if not bD(bL) then
									return
								end
								if bA.live and not bA.preview then
									bA.live = _F
									bA.endedAt = os.clock()
								end
							end)
							local bL = bm.on("Interface", "ShowFeedback", function(bM, bN, bO)
								if not bD(bM) then
									return
								end
								local bP = _tn(bO)
								if bP then
									bA.grade = bP
									bA.gradeAt = os.clock()
									local bQ = bu.SHOT_GRADES[bP] or _ts(bO)
									bE(bQ, bA.kind, aQ.MeterTimings[bA.kind])
									bF(bQ, bA.kind)
								elseif type(bO) == "string" then
									bA.grade = bO
									bA.gradeAt = os.clock()
									bE(bO, bA.kind, aQ.MeterTimings[bA.kind])
									bF(bO, bA.kind)
								end
								if bA.live and not bA.preview then
									bA.live = _F
									bA.endedAt = os.clock()
								end
							end)
							bl.wrap("Shoot", function(bM, bN, bO, ...)
								if bx.Sending then
									return _F
								end
								if type(bO) == "table" then
									if bO.Shoot == _T then
										bA.pressedAt = os.clock()
										bA.releasedForShot = _F
									elseif bO.Shoot == _F and bO.Input == nil then
										if aQ.PerfectTiming and not bA.releasedForShot then
											local bP = os.clock() - (bA.pressedAt or 0)
											if bP < (0.8 + bu.sampleSeconds()) then
												return _T
											end
										end
										if bA.releasedForShot then
											bA.releasedForShot = _F
											return _T
										end
									end
								end
								return _F
							end)
							local bM = bn.getFolder()
							if bM then
								bz:Give(
									bM.ChildAdded:Connect(function(bN)
										if a8 and bN.Name == a8.Name then
											task.defer(bl.bindMeterOffsetWatcher, bN)
										end
									end),
									"charFolderAdded"
								)
							end
							bl.bindMeterOffsetWatcher(bn.me())
							if bI or bJ or bK or bL then
								bw.Installed.ShotMeter = _T
							else
								bw.Installed.ShotMeter = _T
							end
							bB = _T
							return _T
						end
						function bl.stepShotMeter()
							local me = bn.me()
							if not me then
								return
							end
							if aQ.CustomMeter and aQ.MeterHideGame then
								bl.hideGameMetersFor(me)
							elseif next(bA.savedMeters) ~= nil then
								bl.restoreGameMeters()
							end
							if (aQ.PerfectTiming or aV("HookShotMeter", _F)) and bA.live and not bA.releasedForShot then
								local bI = bG(bA.kind)
								local bJ = bA.val or 0
								if bA.rate and bA.rate > 0.05 and bA.lastAt then
									bJ = bJ + (os.clock() - bA.lastAt) * bA.rate
								end
								if bJ >= bI then
									bH(bA.kind)
								end
							end
						end
					end
					do
						local bA = bw.MovementState
						local function bB()
							local st = bn.state()
							local bC = type(st) == "table" and _rg(st, "Movement") or nil
							local bD = type(bC) == "table" and _rg(bC, "Types") or nil
							local bE = type(bD) == "table" and _rg(bD, "Base") or nil
							return bE, st
						end
						function bl.restoreMovementHooks()
							if bA.base then
								_pc(function()
									if _rg(bA.base, "UpdateSpeed") == bA.patchedUpdateSpeed then
										bA.base.UpdateSpeed = nil
									end
									if _rg(bA.base, "UpdateVelocity") == bA.patchedUpdateVelocity then
										bA.base.UpdateVelocity = nil
									end
								end)
							end
							bA.base = nil
							bA.patchedUpdateSpeed = nil
							bA.patchedUpdateVelocity = nil
							if bA.collisionTable and bA.origCollisionUpdate then
								_pc(function()
									bA.collisionTable.Update = bA.origCollisionUpdate
								end)
							end
							bA.collisionTable = nil
							bA.origCollisionUpdate = nil
							bw.Installed.Movement = _F
						end
						function bl.installMovementHooks()
							local bC, _ = bB()
							if not bC then
								return _F
							end
							if bA.base == bC and _rg(bC, "UpdateSpeed") == bA.patchedUpdateSpeed then
								return _T
							end
							bl.restoreMovementHooks()
							local mt = getmetatable(bC)
							local bD = type(mt) == "table" and type(mt.__index) == "table" and mt.__index or bC
							local bE = _rg(bD, "UpdateSpeed")
							local bF = _rg(bD, "UpdateVelocity")
							if type(bE) ~= "function" or type(bF) ~= "function" then
								return _F
							end
							local function bG(bH, ...)
								local bI = bE(bH, ...)
								if aQ.LegitSpeed then
									local bJ = type(bH) == "table" and _rg(bH, "data") or nil
									local bK = type(bJ) == "table" and _rg(bJ, "Attributes") or nil
									if type(bK) == "table" then
										if type(bK.WalkSpeed) == "number" and bK.WalkSpeed < 14 then
											bA.lastWalkSpeed = bK.WalkSpeed
											bK.WalkSpeed = 14
										end
										if type(bK.Acceleration) == "number" and bK.Acceleration < 99 then
											bK.Acceleration = 99
										end
										if type(bK.LateralSpeed) == "number" and bK.LateralSpeed < 99 then
											bK.LateralSpeed = 99
										end
									end
								end
								return bI
							end
							local function bH(bI, bJ, ...)
								local bK = type(bI) == "table" and _rg(bI, "Movement") or nil
								local st = type(bK) == "table" and _rg(bK, "State") or nil
								local bL = type(st) == "table" and _rg(st, "data") or nil
								local bM = type(bL) == "table" and _rg(bL, "Attributes") or nil
								if type(bM) == "table" then
									if aQ.AntiPush and bM.Action == "Pushing" then
										return bF(bI, bJ, { CanMove = _T })
									end
									if
										aV("AnkleStealGuard", _F) and (
											bM.Action == "Ankles" or bM.Action == "BumpingFail"
										)
									then
										return bF(bI, bJ, { CanMove = _T })
									end
								end
								return bF(bI, bJ, ...)
							end
							bC.UpdateSpeed = bG
							bC.UpdateVelocity = bH
							bA.base = bC
							bA.origUpdateSpeed = bE
							bA.origUpdateVelocity = bF
							bA.patchedUpdateSpeed = bG
							bA.patchedUpdateVelocity = bH
							bw.Installed.Movement = _T
							return _T
						end
						function bl.patchCollisionHook(bC)
							local st = bn.state()
							local bD = type(st) == "table" and _rg(st, "Collision") or nil
							if type(bD) ~= "table" then
								return _F
							end
							if bC then
								local bE = _rg(bD, "Update")
								if type(bE) == "function" and bA.collisionTable ~= bD then
									bA.collisionTable = bD
									bA.origCollisionUpdate = bE
									bD.Update = function(...)
										if aQ.NoPlayerCollision then
											return nil
										end
										return bE(...)
									end
									return _T
								end
							elseif bA.collisionTable and bA.origCollisionUpdate then
								_pc(function()
									bA.collisionTable.Update = bA.origCollisionUpdate
								end)
								bA.collisionTable = nil
								bA.origCollisionUpdate = nil
							end
							return _F
						end
						local bC =
							{ Ankles = _T, Stealing = _T, Pushing = _T, BumpingFail = _T, Screened = _T, BlowbyPush = _T }
						function bl.stepCharacterHooks()
							local me = bn.me()
							if not me then
								return
							end
							if aQ.LegitSpeed or aQ.AntiPush or aV("AnkleStealGuard", _F) then
								bl.installMovementHooks()
							end
							if aQ.NoPlayerCollision then
								local st = bn.state()
								local bD = type(st) == "table" and _rg(st, "Collision") or nil
								if bD and bD ~= bA.collisionTable then
									bl.patchCollisionHook(_T)
								end
							end
							if aV("StaminaHook", _F) then
								local bD = _tn(me:GetAttribute("Stamina"))
								if bD and bD < 99 then
									_pc(me.SetAttribute, me, "Stamina", 100)
								end
							end
							if aV("AnkleStealGuard", _F) or aQ.NoStun then
								local bD = me:GetAttribute("Action")
								if bD and bC[bD] then
									_pc(me.SetAttribute, me, "Action", "")
								end
								if me:GetAttribute("Stunned") == _T then
									_pc(me.SetAttribute, me, "Stunned", _F)
								end
								if me:GetAttribute("AnkleBroken") == _T then
									_pc(me.SetAttribute, me, "AnkleBroken", _F)
								end
							end
						end
					end
					do
						local bA = bw.EffectsState
						function bl.installGreenEffectHook(bB)
							if bA.controller and bA.originalRunEffect then
								return _T
							end
							local bC = bn.getGreenEffectsController()
							if not bC then
								return _F
							end
							local bD = _rg(bC, "RunEffect")
							if type(bD) ~= "function" then
								return _F
							end
							bA.controller = bC
							bA.originalRunEffect = bD
							bC.RunEffect = function(bE, ...)
								if type(bB) == "function" then
									local ok, bF = _pc(bB, bD, bE, ...)
									if ok and bF == _T then
										return nil
									end
								end
								return bD(bE, ...)
							end
							bw.Installed.GreenEffects = _T
							return _T
						end
						function bl.restoreGreenEffectHook()
							if bA.controller and bA.originalRunEffect then
								_pc(function()
									if _rg(bA.controller, "RunEffect") ~= bA.originalRunEffect then
										bA.controller.RunEffect = bA.originalRunEffect
									end
								end)
							end
							bA.controller = nil
							bA.originalRunEffect = nil
							bw.Installed.GreenEffects = _F
						end
						function bl.installEquipItemHook(bB)
							if bA.inventoryService and bA.originalEquipItem then
								return _T
							end
							local bC = bn.getInventoryService()
							if not bC then
								return _F
							end
							local bD = _rg(bC, "EquipItem")
							if type(bD) ~= "function" then
								return _F
							end
							bA.inventoryService = bC
							bA.originalEquipItem = bD
							bC.EquipItem = function(bE, bF, bG, bH, ...)
								if aQ.UnlockAll and type(bB) == "function" then
									local ok, bI = _pc(bB, bD, bE, bF, bG, bH, ...)
									if ok and bI == _T then
										return _T
									end
								end
								return bD(bE, bF, bG, bH, ...)
							end
							bw.Installed.EquipItem = _T
							return _T
						end
						function bl.restoreEquipItemHook()
							if bA.inventoryService and bA.originalEquipItem then
								_pc(function()
									bA.inventoryService.EquipItem = bA.originalEquipItem
								end)
							end
							bA.inventoryService = nil
							bA.originalEquipItem = nil
							if next(bA.savedAppearance) ~= nil then
								local bB = bn.getAppearanceController()
								if bB and type(bB.appearanceData) == "table" then
									local bC = {}
									for k, v in _pr(bA.savedAppearance) do
										local bD = v or nil
										bC[k] = bD
										bB.appearanceData[k] = bD
									end
									if type(bB.ReloadChangedAppearance) == "function" then
										_pc(bB.ReloadChangedAppearance, bB, bC)
									end
								end
								table.clear(bA.savedAppearance)
							end
							bw.Installed.EquipItem = _F
						end
						function bl.applyUnlockAppearance(bB)
							local bC = bn.getAppearanceController()
							if not bC or type(bC.appearanceData) ~= "table" or type(bB) ~= "table" then
								return _F
							end
							for k, v in _pr(bB) do
								if bA.savedAppearance[k] == nil then
									bA.savedAppearance[k] = bC.appearanceData[k] or _F
								end
								bC.appearanceData[k] = v
							end
							if type(bC.ReloadChangedAppearance) == "function" then
								_pc(bC.ReloadChangedAppearance, bC, bB)
							end
							return _T
						end
						function bl.setHideName(bB)
							aQ.HideName = bB == _T
							local bC = a9 and a9() or (a8 and a8.Character)
							local bD = bC and bC:FindFirstChildOfClass("Humanoid")
							if bD then
								if aQ.HideName then
									if aS.DisplayDistanceType == nil then
										aS.DisplayDistanceType = bD.DisplayDistanceType
									end
									bD.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
								elseif aS.DisplayDistanceType ~= nil then
									bD.DisplayDistanceType = aS.DisplayDistanceType
									aS.DisplayDistanceType = nil
								end
							end
						end
						function bl.setLowGfx(bB)
							aQ.LowGfx = bB == _T
							local bC = by.Lighting
							if aQ.LowGfx then
								if aS.LowGfxShadows == nil and bC then
									aS.LowGfxShadows = bC.GlobalShadows
								end
								if bC then
									bC.GlobalShadows = _F
								end
								_pc(function()
									local bD = settings and settings():FindFirstChild("Rendering")
									if bD then
										if aS.LowGfxQuality == nil then
											aS.LowGfxQuality = bD.QualityLevel
										end
										bD.QualityLevel = Enum.QualityLevel.Level01
									end
								end)
							else
								if bC and aS.LowGfxShadows ~= nil then
									bC.GlobalShadows = aS.LowGfxShadows
									aS.LowGfxShadows = nil
								end
								_pc(function()
									local bD = settings and settings():FindFirstChild("Rendering")
									if bD and aS.LowGfxQuality ~= nil then
										bD.QualityLevel = aS.LowGfxQuality
										aS.LowGfxQuality = nil
									end
								end)
							end
						end
					end
					do
						function bl.installAllCoreHooks()
							bm.resolveServices()
							bl.installNamecallHook()
							bl.installShotMeterHooks()
							bt.loadStats()
							return _T
						end
						function bl.restoreAll()
							bl.restoreWrappedInputs()
							bl.restoreMovementHooks()
							bl.restoreGreenEffectHook()
							bl.restoreEquipItemHook()
							bl.restoreGameMeters()
							bl.restoreNamecallHook()
							bl.setHideName(_F)
							bl.setLowGfx(_F)
							bq.restore()
							bo.shutdown()
							if bz then
								bz:Clean()
							end
							for _, c in _ip(bx.EventConns) do
								if c and c.Disconnect then
									_pc(function()
										c:Disconnect()
									end)
								end
							end
							table.clear(bx.EventConns)
						end
						function bl.stepFrame(dt)
							if S.Unloaded then
								return
							end
							bo.step(dt)
							bl.stepShotMeter()
							bl.stepCharacterHooks()
							if aQ.HideName then
								local bA = a9 and a9() or (a8 and a8.Character)
								local bB = bA and bA:FindFirstChildOfClass("Humanoid")
								if bB and bB.DisplayDistanceType ~= Enum.HumanoidDisplayDistanceType.None then
									bB.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
								end
							end
						end
						bo.every("pt.ping", 0.25, function()
							bu.recordSample()
						end)
					end
					do
						local function bA(bB)
							if not aN or type(aN.Options) ~= "table" then
								return _F
							end
							if aN.Options[bB] ~= nil then
								return _F
							end
							if type(aN.Toggles) == "table" and aN.Toggles[bB] ~= nil then
								return _F
							end
							return _T
						end
						if aP.PerfectTimingTab and type(aP.PerfectTimingTab.AddGroupbox) == "function" then
							local bB = bA("HookShotMeter") or bA("PingCompensation") or bA("PingCushionMs")
							if bB then
								local bC = aP.PerfectTimingTab:AddGroupbox("Meter Hook & Ping", "wifi")
								local bD = bC:AddLabel("Ping: -- ms")
								if bA("HookShotMeter") then
									bC:AddToggle("HookShotMeter", {
										Text = "Shot Meter Intercept",
										Description = "Hooks MeterService & Shoot input for frame-accurate release",
										Default = _T,
										Callback = function(v)
											aQ.HookShotMeter = v == _T
											if aQ.HookShotMeter then
												bl.installShotMeterHooks()
											end
										end,
									})
								end
								if bA("PingCompensation") then
									bC:AddToggle("PingCompensation", {
										Text = "Ping Compensation",
										Description = "Subtracts median RTT latency before releasing shot",
										Default = _T,
										Callback = function(v)
											aQ.PingCompensation = v == _T
										end,
									})
								end
								if bA("PingCushionMs") then
									bC:AddSlider("PingCushionMs", {
										Text = "Ping Cushion",
										Description = "Baseline frame cushion subtracted from live ping",
										Default = 41,
										Min = 0,
										Max = 120,
										Decimals = 0,
										Suffix = "ms",
										Callback = function(v)
											aQ.PingCushionMs = _tn(v) or 41
										end,
									})
								end
								bC:AddButton({
									Text = "Refresh Meter Hooks",
									Description = "Re-binds MeterService packets and Shoot wrapper",
									Func = function()
										bm.resolveServices()
										bl.installShotMeterHooks()
										bl.notify("Meter Hook", "MeterService & Shoot hooks active", 2, "Info")
									end,
								})
								bo.every("ui.pingLabel", 0.5, function()
									if bD and type(bD.SetText) == "function" then
										local ms = bu.getNetworkPingMs()
										local bE = _mf(bu.getReleaseCompensationSeconds() * 1000)
										_pc(bD.SetText, bD, _sf("Ping: %dms (comp %+dms)", ms, bE))
									end
								end)
							end
						end
						if aP.MovementTab and type(aP.MovementTab.AddGroupbox) == "function" then
							local bB = bA("AntiKick")
								or bA("StaminaHook")
								or bA("AnkleStealGuard")
								or bA("RemoteTrafficSpy")
							if bB then
								local bC = aP.MovementTab:AddGroupbox("Hooks & Protections", "shield-check")
								if bA("AntiKick") then
									bC:AddToggle("AntiKick", {
										Text = "Anti Kick",
										Description = "Blocks client-side LocalPlayer:Kick() calls via __namecall",
										Default = _T,
										Callback = function(v)
											aQ.AntiKick = v == _T
											if aQ.AntiKick then
												bl.installNamecallHook()
											end
										end,
									})
								end
								if bA("StaminaHook") then
									bC:AddToggle("StaminaHook", {
										Text = "Infinite Stamina Hook",
										Description = "Keeps character Stamina attribute topped up",
										Default = _F,
										Callback = function(v)
											aQ.StaminaHook = v == _T
										end,
									})
								end
								if bA("AnkleStealGuard") then
									bC:AddToggle("AnkleStealGuard", {
										Text = "Ankle & Steal Guard",
										Description = "Clears ankle-break, bump and steal-stun action locks",
										Default = _F,
										Callback = function(v)
											aQ.AnkleStealGuard = v == _T
											if aQ.AnkleStealGuard then
												bl.installMovementHooks()
											end
										end,
									})
								end
								if bA("RemoteTrafficSpy") then
									bC:AddToggle("RemoteTrafficSpy", {
										Text = "Remote Traffic Spy",
										Description = "Records Aero remote calls for diagnostics",
										Default = _F,
										Callback = function(v)
											aQ.RemoteTrafficSpy = v == _T
										end,
									})
								end
								bC:AddButton({
									Text = "Hook & Ping Diagnostics",
									Description = "Reports active hooks, ping, court and traffic counts",
									Func = function()
										local bD = bn.myCourt()
										local bE = _sf(
											"Namecall=%s | Meter=%s | Move=%s | Ping=%dms | KicksBlocked=%d | Court=%s",
											_ts(bw.Installed.Namecall == _T),
											_ts(bw.Installed.ShotMeter == _T),
											_ts(bw.Installed.Movement == _T),
											bu.getNetworkPingMs(),
											_tn(bw.KickBlockCount) or 0,
											bD and _ts(bD.name) or "None"
										)
										bl.notify("Diagnostics", bE, 5, "Info")
									end,
								})
								bC:AddButton({
									Text = "Restore Hooks",
									Description = "Restores hooked metamethods, inputs and movement tables",
									Func = function()
										bl.restoreWrappedInputs()
										bl.restoreMovementHooks()
										bl.restoreGreenEffectHook()
										bl.restoreEquipItemHook()
										bl.notify("Hooks", "Restored input, movement & effect hooks", 3, "Info")
									end,
								})
							end
						end
						if aP.IdentityTab and type(aP.IdentityTab.AddGroupbox) == "function" then
							if bA("HideName") then
								local bB = aP.IdentityTab:AddGroupbox("Privacy & Effects", "eye-off")
								bB:AddToggle("HideName", {
									Text = "Hide Overhead Name",
									Description = "Hides your character overhead name locally",
									Default = _F,
									Callback = function(v)
										bl.setHideName(v == _T)
									end,
								})
							end
						end
						if aP.CameraTab and type(aP.CameraTab.AddGroupbox) == "function" then
							if bA("LowGfx") then
								local bB = aP.CameraTab:AddGroupbox("Performance", "gauge")
								bB:AddToggle("LowGfx", {
									Text = "Low Graphics",
									Description = "Disables global shadows and lowers rendering quality",
									Default = _F,
									Callback = function(v)
										bl.setLowGfx(v == _T)
									end,
								})
							end
						end
					end
					do
						aT("Mod01.InstallCoreHooks", bl.installAllCoreHooks)
						if a8 and a8.Character then
							aT("Mod01.BindCharMeter", bl.bindMeterOffsetWatcher, a8.Character)
						end
						if a8 and a8.CharacterAdded then
							bz:Give(
								a8.CharacterAdded:Connect(function(bA)
									task.defer(function()
										if S.Unloaded then
											return
										end
										bl.bindMeterOffsetWatcher(bA)
										if aQ.HideName then
											bl.setHideName(_T)
										end
									end)
								end),
								"localCharAdded"
							)
						end
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, { name = "Mod01_RemotesHooksFramework_Step", fn = bl.stepFrame })
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								bt.saveStats()
								bl.restoreAll()
							end)
						end
					end
				end
			end)()
			if type(aL) == "function" then
				aL(aK)
			end
		end
		do
			local aL = (function()
				return function(aM)
					assert(type(aM) == "table", "Module 02 requires bootstrap ctx table")
					local aN = aM.Library
					local aO = aM.Tabs or {}
					local S = aM.S or {}
					local aP = aM.State or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local aQ = aM.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local aR = aM.getFlag
						or function(aS, aT)
							local aU = aN and aN.Options and aN.Options[aS]
							if aU and aU.Value ~= nil then
								return aU.Value
							end
							local aV = aN and aN.Toggles and aN.Toggles[aS]
							if aV and aV.Value ~= nil then
								return aV.Value
							end
							return aT
						end
					local aS = aM.Players or game:GetService("Players")
					local aT = aM.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aU = aM.RunService or game:GetService("RunService")
					local aV = aM.UserInputService or game:GetService("UserInputService")
					local aW = aM.VirtualInputManager or game:GetService("VirtualInputManager")
					local aX = aM.HttpService or game:GetService("HttpService")
					local aY = game:GetService("Stats")
					local aZ = game:GetService("TweenService")
					local a0 = game:GetService("CoreGui")
					local a1 = game:GetService("Workspace")
					local a2 = aM.LocalPlayer or aS.LocalPlayer
					local a3 = aM.PerfectTimingTab or aO.PerfectTimingTab
					local a4 = aM.AutoShootTab or aO.AutoShootTab
					local a5 = {}
					aM.ShotExt = a5
					local a6 = {}
					local a7 = {}
					local a8 = {}
					local a9 = _F
					local function a_(ba, bc)
						if ba and a6[ba] then
							_pc(function()
								a6[ba]:Disconnect()
							end)
							a6[ba] = nil
						end
						if bc then
							if ba then
								a6[ba] = bc
							else
								_tin(a6, bc)
							end
						end
						return bc
					end
					local function ba(bc)
						if bc and a6[bc] then
							_pc(function()
								a6[bc]:Disconnect()
							end)
							a6[bc] = nil
						end
					end
					local function bc(bd)
						if not aN then
							return _F
						end
						if aN.Options and aN.Options[bd] ~= nil then
							return _T
						end
						if aN.Toggles and aN.Toggles[bd] ~= nil then
							return _T
						end
						return _F
					end
					local function bd(bf)
						if not aN then
							return nil
						end
						if aN.Options and aN.Options[bf] ~= nil then
							return aN.Options[bf]
						end
						if aN.Toggles and aN.Toggles[bf] ~= nil then
							return aN.Toggles[bf]
						end
						return nil
					end
					local function bf(bg, fn)
						local bh = bd(bg)
						if not bh then
							return _F
						end
						if type(bh.OnChanged) == "function" then
							_pc(function()
								bh:OnChanged(fn)
							end)
							return _T
						elseif type(bh.Callbacks) == "table" then
							_tin(bh.Callbacks, fn)
							return _T
						end
						return _F
					end
					local function bg(bh, bi, bj)
						if not aN or type(aN.Notify) ~= "function" then
							return
						end
						_pc(function()
							aN:Notify({
								Title = _ts(bh or "Practical Basketball"),
								Description = _ts(bi or ""),
								Duration = bj or 3,
							})
						end)
					end
					local function bh(bi)
						return aN
							and aN.Options ~= nil
							and aN.Options[bi] == nil
							and (not aN.Toggles or aN.Toggles[bi] == nil)
					end
					local function bi(bj, bk, bl)
						if not bj or not bh(bk) then
							return bd(bk)
						end
						local ok, bm = _pc(function()
							return bj:AddToggle(bk, bl)
						end)
						if ok then
							a8[bk] = bm
							return bm
						end
						return nil
					end
					local function bj(bk, bl, bm)
						if not bk or not bh(bl) then
							return bd(bl)
						end
						local ok, bn = _pc(function()
							return bk:AddSlider(bl, bm)
						end)
						if ok then
							a8[bl] = bn
							return bn
						end
						return nil
					end
					local function bk(bl, bm, bn)
						if not bl or not bh(bm) then
							return bd(bm)
						end
						local ok, bo = _pc(function()
							return bl:AddDropdown(bm, bn)
						end)
						if ok then
							a8[bm] = bo
							return bo
						end
						return nil
					end
					local function bl(bm, bn, bo)
						if not bm or not bh(bn) then
							return bd(bn)
						end
						if type(bm.AddInput) ~= "function" then
							return nil
						end
						local ok, bp = _pc(function()
							return bm:AddInput(bn, bo)
						end)
						if ok then
							a8[bn] = bp
							return bp
						end
						return nil
					end
					local function bm(bn, bo, bp)
						if not bn or not bh(bo) then
							return bd(bo)
						end
						if type(bn.AddColorPicker) ~= "function" then
							return nil
						end
						local ok, bq = _pc(function()
							return bn:AddColorPicker(bo, bp)
						end)
						if ok then
							a8[bo] = bq
							return bq
						end
						return nil
					end
					local function bn(bo, bp)
						if not bo or type(bo.AddButton) ~= "function" then
							return nil
						end
						local ok, bq = _pc(function()
							return bo:AddButton(bp)
						end)
						return ok and bq or nil
					end
					local function bo(bp, bq, br)
						if not bp or type(bp.AddLabel) ~= "function" then
							return nil
						end
						local ok, bs = _pc(function()
							return bp:AddLabel(bq, br)
						end)
						return ok and bs or nil
					end
					local bp = aM.METER_NAMES
						or {
							"Vertical",
							"Rocket",
							"Bat",
							"Funnel",
							"Hoop",
							"Roblox",
							"Funnel2",
							"Pill",
							"Arrow",
							"Tube",
							"Diamond",
							"None",
						}
					local bq = {
						Vertical = 1.4897,
						Rocket = 0.9298,
						Bat = 0.9998,
						Funnel = 1.0001,
						Hoop = 1.0001,
						Roblox = 0.9302,
						Funnel2 = 0.9999,
						Pill = 0.9993,
						Arrow = 0.9701,
						Tube = 0.9298,
						Diamond = 0.9299,
						None = 0.9602,
					}
					local br = { Roblox = _T, Tube = _T, Diamond = _T }
					local bs = { "Neon", "Ice", "Gold", "Blood", "Ghost", "Rainbow", "Custom" }
					local bt = {
						Neon = {
							fill = _cr(0, 200, 255),
							fill2 = _cr(255, 0, 255),
							green = _cr(57, 255, 20),
							back = _cr(10, 15, 20),
							text = _cr(255, 255, 255),
						},
						Ice = {
							fill = _cr(190, 240, 255),
							fill2 = _cr(80, 160, 255),
							green = _cr(255, 255, 255),
							back = _cr(16, 25, 40),
							text = _cr(230, 245, 255),
						},
						Gold = {
							fill = _cr(255, 215, 0),
							fill2 = _cr(255, 130, 0),
							green = _cr(80, 255, 140),
							back = _cr(25, 18, 5),
							text = _cr(255, 240, 185),
						},
						Blood = {
							fill = _cr(220, 0, 0),
							fill2 = _cr(90, 0, 0),
							green = _cr(255, 255, 255),
							back = _cr(15, 0, 0),
							text = _cr(255, 210, 210),
						},
						Ghost = {
							fill = _cr(255, 255, 255),
							fill2 = _cr(170, 170, 190),
							green = _cr(120, 255, 170),
							back = _cr(40, 40, 45),
							text = _cr(245, 245, 250),
						},
						Custom = {
							fill = _cr(255, 255, 255),
							fill2 = _cr(255, 255, 255),
							green = _cr(85, 255, 127),
							back = _cr(13, 13, 13),
							text = _cr(255, 255, 255),
						},
					}
					local bu = { "Bar", "Vertical", "Ring", "Game Meter" }
					local bv = { "Beside You", "Above Head", "Below", "Center", "Top" }
					local bw = { "Roboto", "GothamBold", "Code", "FredokaOne", "SourceSansBold", "Ubuntu" }
					local bx = {
						"Very Early",
						"Early",
						"Slightly Early",
						"Good",
						"Perfect",
						"Slightly Late",
						"Late",
						"Very Late",
					}
					local by = { 16, 10, 5, 0, 0, -5, -10, -16 }
					local bz = { 0, 3, 6, 9, 12, 16, 22 }
					local bA = { 100, 70, 70, 35, 15, 5, 0 }
					local bB =
						{ _cr(85, 255, 127), _cr(187, 255, 0), _cr(255, 251, 0), _cr(255, 153, 0), _cr(255, 0, 0) }
					local bC = 33.5
					local bD = { "Jumper", "Fade", "Layup", "Dunk", "Floater", "Hook", "PostFade", "Stepback" }
					local bE = {
						Jumper = {
							label = "Jump Shot",
							baseOffsetMs = 0,
							idealFrac = 0.996,
							minHold = 0.28,
							maxHold = 1.35,
							pingGain = 1.00,
							windowHalfMs = 28,
							arcBias = 0.0,
							animHints = { "JumpShot", "Jumper", "CatchAndShoot", "StandingShot", "SetShot", "Shoot" },
							flag = "WinJumper",
						},
						Fade = {
							label = "Fadeaway",
							baseOffsetMs = -4,
							idealFrac = 0.994,
							minHold = 0.34,
							maxHold = 1.48,
							pingGain = 1.03,
							windowHalfMs = 26,
							arcBias = -0.008,
							animHints = { "Fade", "Fadeaway", "PullUp", "Turnaround", "MovingShot" },
							flag = "WinFade",
						},
						Layup = {
							label = "Layup",
							baseOffsetMs = -6,
							idealFrac = 0.992,
							minHold = 0.24,
							maxHold = 1.25,
							pingGain = 0.98,
							windowHalfMs = 34,
							arcBias = 0.012,
							animHints = { "Layup", "Scoop", "Reverse", "Jelly", "ContactLayup", "Euro" },
							flag = "WinLayup",
						},
						Dunk = {
							label = "Dunk Meter",
							baseOffsetMs = -8,
							idealFrac = 0.988,
							minHold = 0.22,
							maxHold = 1.30,
							pingGain = 1.05,
							windowHalfMs = 30,
							arcBias = 0.0,
							animHints = { "Dunk", "ContactDunk", "Alley", "Putback", "Poster" },
							flag = "WinDunk",
						},
						Floater = {
							label = "Floater",
							baseOffsetMs = -5,
							idealFrac = 0.993,
							minHold = 0.25,
							maxHold = 1.25,
							pingGain = 1.00,
							windowHalfMs = 30,
							arcBias = 0.006,
							animHints = { "Floater", "Runner", "Teardrop" },
							flag = "WinFloater",
						},
						Hook = {
							label = "Post Hook",
							baseOffsetMs = 3,
							idealFrac = 0.997,
							minHold = 0.30,
							maxHold = 1.45,
							pingGain = 1.00,
							windowHalfMs = 28,
							arcBias = 0.0,
							animHints = { "Hook", "Skyhook", "PostHook" },
							flag = "WinHook",
						},
						PostFade = {
							label = "Post Fade",
							baseOffsetMs = 4,
							idealFrac = 0.996,
							minHold = 0.34,
							maxHold = 1.50,
							pingGain = 1.02,
							windowHalfMs = 25,
							arcBias = -0.006,
							animHints = { "PostFade", "ShimmyFade", "DropstepFade", "PostShot" },
							flag = "WinPostFade",
						},
						Stepback = {
							label = "Stepback",
							baseOffsetMs = -3,
							idealFrac = 0.995,
							minHold = 0.32,
							maxHold = 1.45,
							pingGain = 1.02,
							windowHalfMs = 26,
							arcBias = -0.005,
							animHints = { "Stepback", "StepBack", "HopJumper", "Snatchback", "SideStep" },
							flag = "WinStepback",
						},
					}
					a5.Constants = {
						METER_NAMES = bp,
						METER_TOPS = bq,
						REVERSE_METERS = br,
						METER_STYLES = bt,
						METER_SHAPES = bu,
						METER_POSITIONS = bv,
						METER_FONTS = bw,
						FEEDBACK_GRADES = bx,
						FEEDBACK_FRAME_OFFSETS = by,
						CONTEST_BUCKETS = bz,
						CONTEST_COLORS = bB,
						THREE_ARC_RADIUS = bC,
						SHOT_TYPE_NAMES = bD,
						SHOT_TYPE_PROFILES = bE,
					}
					do
						local bF = {}
						a5.Court = bF
						local bG = {
							courts = {},
							courtsScanAt = -10,
							hoops = {},
							hoopsScanAt = -10,
							myCourtAt = -10,
							myCourt = nil,
							myRef = nil,
							myTeam = nil,
							charsAt = -10,
							charsList = {},
						}
						local bH = { services = {}, remotes = {}, wrapped = {} }
						local function bI(v)
							return _vn(v.X, 0, v.Z)
						end
						local function bJ()
							if type(aM.getCharacter) == "function" then
								local ok, ch = _pc(aM.getCharacter)
								if ok and ch and ch.Parent then
									return ch
								end
							end
							if a2 and a2.Character and a2.Character.Parent then
								return a2.Character
							end
							return nil
						end
						local function bK(ch)
							ch = ch or bJ()
							if not ch then
								return nil
							end
							local bL = ch:FindFirstChild("HumanoidRootPart")
							if bL and bL:IsA("BasePart") then
								return bL
							end
							local bM = ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso")
							if bM and bM:IsA("BasePart") then
								return bM
							end
							return nil
						end
						local function bL(ch)
							ch = ch or bJ()
							if not ch then
								return nil
							end
							return ch:FindFirstChild("Head") or ch:FindFirstChild("HumanoidRootPart")
						end
						local function bM(ch)
							ch = ch or bJ()
							if not ch then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						local function bN(ch)
							ch = ch or bJ()
							if not ch then
								return ""
							end
							local ok, bO = _pc(function()
								return ch:GetAttribute("Action")
							end)
							if ok and bO ~= nil then
								return _ts(bO)
							end
							return ""
						end
						local function bO(ch)
							ch = ch or bJ()
							if not ch then
								return _T
							end
							local bP = bK(ch)
							if not bP then
								return _T
							end
							if bP.Position.Y < -25 then
								return _T
							end
							local ok, bQ = _pc(function()
								return ch:GetAttribute("InVoid") or ch:GetAttribute("Void")
							end)
							if ok and bQ == _T then
								return _T
							end
							return _F
						end
						local function bP(ch)
							ch = ch or bJ()
							if not ch then
								return _F
							end
							if ch == bJ() and type(aM.hasBall) == "function" then
								local ok, bQ = _pc(aM.hasBall)
								if ok and bQ ~= nil then
									return bQ
								end
							end
							local bQ, bR = _pc(function()
								return ch:GetAttribute("HasBall")
									or ch:GetAttribute("Ball")
									or ch:GetAttribute("Possession")
							end)
							if bQ and bR == _T then
								return _T
							end
							if ch:FindFirstChild("Basketball") or ch:FindFirstChild("Ball") then
								return _T
							end
							local bS = a1:FindFirstChild("Basketballs")
							if bS then
								for _, bT in _ip(bS:GetChildren()) do
									if bT:IsA("BasePart") then
										local bU = bT:GetAttribute("Owner")
											or bT:GetAttribute("Carrier")
											or bT:GetAttribute("Holder")
										if bU ~= nil and _ts(bU) == ch.Name then
											return _T
										end
										for _, bV in _ip(bT:GetChildren()) do
											if bV:IsA("ObjectValue") and bV.Value == ch then
												return _T
											end
										end
									end
								end
							end
							return _F
						end
						local function bQ(ch)
							if not ch then
								return _F
							end
							local ok, bR = _pc(function()
								return ch:GetAttribute("IsAI") or ch:GetAttribute("AI") or ch:GetAttribute("Bot")
							end)
							if ok and bR == _T then
								return _T
							end
							local bS = aS:GetPlayerFromCharacter(ch)
							if bS then
								return _F
							end
							if ch.Name:match("^AI") or ch.Name:match("Bot") then
								return _T
							end
							return _F
						end
						local function bR(ch)
							if not ch then
								return nil
							end
							local ok, t = _pc(function()
								return ch:GetAttribute("Team")
									or ch:GetAttribute("Side")
									or ch:GetAttribute("CourtTeam")
							end)
							if ok and t ~= nil and t ~= 0 and t ~= "0" and t ~= "" then
								return t
							end
							local bS = aS:GetPlayerFromCharacter(ch)
							if bS and bS.Team then
								return bS.Team
							end
							return nil
						end
						local function bS(bT, bU)
							if not bT or not bU then
								return _F
							end
							if bT == bU then
								return _T
							end
							local tA = bR(bT)
							local tB = bR(bU)
							if tA ~= nil and tB ~= nil then
								return tA == tB
							end
							return _F
						end
						local function bT(ch)
							if not ch or not ch.Parent then
								return _F
							end
							if ch.Name == "InvisCharacter" then
								return _F
							end
							local bU = bM(ch)
							if bU and bU.Health <= 0 then
								return _F
							end
							local ok, bV = _pc(function()
								return ch:GetAttribute("InVoid") or ch:GetAttribute("Ragdoll")
							end)
							if ok and bV == _T then
								return _F
							end
							return _T
						end
						local function bU(bV, bW, bX, bY)
							if not bV or not bW or not bX then
								return _F
							end
							local p = bY or 0
							local bZ = bV:PointToObjectSpace(bX)
							return _ma(bZ.X) <= (bW.X * 0.5 + p) and _ma(bZ.Z) <= (bW.Z * 0.5 + p)
						end
						local function bV(bW)
							if not bW then
								return nil
							end
							local bX = _vn(math.huge, math.huge, math.huge)
							local bY = _vn(-math.huge, -math.huge, -math.huge)
							local bZ = _F
							local b0 = {}
							local b1 = {}
							for _, b2 in _ip(bW:GetDescendants()) do
								if b2:IsA("BasePart") then
									bZ = _T
									local p = b2.Position
									local hs = b2.Size * 0.5
									bX = _vn(_mn(bX.X, p.X - hs.X), _mn(bX.Y, p.Y - hs.Y), _mn(bX.Z, p.Z - hs.Z))
									bY = _vn(_mx(bY.X, p.X + hs.X), _mx(bY.Y, p.Y + hs.Y), _mx(bY.Z, p.Z + hs.Z))
									local b3 = b2.Name:lower()
									if b3 == "goal" or b3:find("rim", 1, _T) or b3:find("hoop", 1, _T) then
										_tin(b1, { rim = b2.Position, part = b2, box = nil })
									end
								elseif b2.Name == "Attributes" or b2.Name:find("Court", 1, _T) then
									_tin(b0, b2.Parent or b2)
								end
							end
							if not bZ then
								local cf, sz = bW:GetBoundingBox()
								return {
									model = bW,
									box = { cf = cf, size = sz },
									refs = #b0 > 0 and b0 or { bW },
									halves = b1,
									top = bC,
									corner = bC,
								}
							end
							local b2 = (bX + bY) * 0.5
							local b3 = bY - bX
							local b4 = _cf(b2)
							local b5 = bW:GetAttribute("ThreeTop") or bW:GetAttribute("ArcTop") or bC
							local b6 = bW:GetAttribute("ThreeCorner") or bW:GetAttribute("ArcCorner") or bC
							return {
								model = bW,
								box = { cf = b4, size = b3 },
								refs = #b0 > 0 and b0 or { bW },
								halves = b1,
								top = _tn(b5) or bC,
								corner = _tn(b6) or bC,
							}
						end
						local function bW()
							local bX = os.clock()
							if #bG.hoops > 0 and (bX - bG.hoopsScanAt) < 5 then
								return bG.hoops
							end
							bG.hoopsScanAt = bX
							local bY = {}
							local bZ = a1:FindFirstChild("Hoops")
							if bZ then
								for _, b0 in _ip(bZ:GetChildren()) do
									if b0:IsA("Model") or b0:IsA("BasePart") then
										local b1 = b0:FindFirstChild("Goal", _T)
											or b0:FindFirstChild("Rim", _T)
											or b0:FindFirstChild("Hoop", _T)
										if b1 and b1:IsA("BasePart") then
											_tin(bY, b1.Position)
										elseif b0:IsA("Model") then
											local ok, cf = _pc(function()
												return b0:GetBoundingBox()
											end)
											if ok and cf then
												_tin(bY, cf.Position)
											end
										elseif b0:IsA("BasePart") then
											_tin(bY, b0.Position)
										end
									end
								end
							end
							if #bY == 0 then
								for _, b0 in _ip(a1:GetDescendants()) do
									if b0:IsA("BasePart") and (b0.Name == "Goal" or b0.Name == "Rim") then
										_tin(bY, b0.Position)
									end
								end
							end
							bG.hoops = bY
							return bY
						end
						local function bX()
							local bY = os.clock()
							if #bG.courts > 0 and (bY - bG.courtsScanAt) < 5 then
								return bG.courts
							end
							bG.courtsScanAt = bY
							local bZ = {}
							local b0 = a1:FindFirstChild("Map")
							local b1 = (b0 and b0:FindFirstChild("Courts")) or a1:FindFirstChild("Courts")
							if b1 then
								for _, b2 in _ip(b1:GetChildren()) do
									local ok, b3 = _pc(bV, b2)
									if ok and b3 and b3.box then
										_tin(bZ, b3)
									end
								end
							end
							bG.courts = bZ
							return bZ
						end
						local function bY(bZ, b0)
							if not bZ then
								local b1 = bK()
								if not b1 then
									return nil, 999
								end
								bZ = b1.Position
							end
							local b1 = bW()
							local b2 = 999
							local b3 = nil
							for _, b4 in _ip(b1) do
								local d
								if b0 then
									d = _vn(bZ.X - b4.X, 0, bZ.Z - b4.Z).Magnitude
								else
									d = (bZ - b4).Magnitude
								end
								if d < b2 then
									b2 = d
									b3 = b4
								end
							end
							if not b3 and type(aM.findNearestHoop) == "function" then
								local ok, b4, b5 = _pc(aM.findNearestHoop, bZ)
								if ok and _tf(b4) == "Vector3" then
									return b4, _tn(b5) or (bZ - b4).Magnitude
								elseif ok and _tf(b4) == "Instance" and b4:IsA("BasePart") then
									return b4.Position, (bZ - b4.Position).Magnitude
								end
							end
							return b3, b2
						end
						local function bZ()
							local b0 = os.clock()
							if (b0 - bG.myCourtAt) < 0.025 and bG.myCourt then
								return bG.myCourt, bG.myRef, bG.myTeam
							end
							bG.myCourtAt = b0
							local b1 = a2 and a2.Name or ""
							local b2 = bX()
							for _, ct in _ip(b2) do
								for _, b3 in _ip(ct.refs) do
									local b4 = b3:FindFirstChild("Attributes")
									local b5 = b4 and b4:FindFirstChild("Players")
									if b5 then
										for b6 = 1, 10 do
											local b7 = b5:FindFirstChild("Player" .. b6) or b5:FindFirstChild(_ts(b6))
											if b7 and b7:FindFirstChild(b1) then
												bG.myCourt = ct
												bG.myRef = b3
												bG.myTeam = b6
												return ct, b3, b6
											end
										end
									end
								end
							end
							local b3 = bK()
							if b3 then
								for _, ct in _ip(b2) do
									if ct.box and bU(ct.box.cf, ct.box.size, b3.Position, 6) then
										bG.myCourt = ct
										bG.myRef = ct.refs[1]
										bG.myTeam = nil
										return ct, bG.myRef, nil
									end
								end
							end
							bG.myCourt = nil
							bG.myRef = nil
							bG.myTeam = nil
							return nil, nil, nil
						end
						local function b0()
							local b1 = os.clock()
							if (b1 - bG.charsAt) < 0.015 then
								return bG.charsList
							end
							bG.charsAt = b1
							local b2 = {}
							local b3 = a1:FindFirstChild("Characters")
							if b3 then
								for _, b4 in _ip(b3:GetChildren()) do
									if
										b4:IsA("Model")
										and b4.Name ~= "InvisCharacter"
										and b4:FindFirstChild("HumanoidRootPart")
									then
										_tin(b2, b4)
									end
								end
							elseif type(aM.getOtherPlayersList) == "function" then
								local ok, b4 = _pc(aM.getOtherPlayersList)
								if ok and type(b4) == "table" then
									for _, b5 in _ip(b4) do
										if _tf(b5) == "Instance" and b5:IsA("Model") then
											_tin(b2, b5)
										elseif type(b5) == "table" and b5.character then
											_tin(b2, b5.character)
										end
									end
								end
								local me = bJ()
								if me then
									_tin(b2, me)
								end
							end
							bG.charsList = b2
							return b2
						end
						local function b1(b2)
							local b3 = bK()
							local b4 = b2 or (b3 and b3.Position)
							if not b4 then
								return nil, nil, nil, nil
							end
							local b5 = bY(b4, _T)
							if not b5 then
								return nil, nil, nil, nil
							end
							local ct = bZ()
							local b6 = bI(b4 - b5)
							if ct and ct.box and ct.box.cf then
								local b7 = ct.box.cf.Position
								local b8 = bI(b7 - b5)
								if b8.Magnitude > 1 then
									b6 = b8.Unit
								end
							elseif b6.Magnitude > 0.05 then
								b6 = b6.Unit
							else
								b6 = _vn(0, 0, 1)
							end
							local b7 = _vn(-b6.Z, 0, b6.X)
							if b7.Magnitude > 0.001 then
								b7 = b7.Unit
							else
								b7 = _vn(1, 0, 0)
							end
							return b5, b6, b7, ct
						end
						local function b2(b3, b4, b5, b6, b7, b8)
							if not b3 or not b4 then
								return _F
							end
							local p = b7 or 0
							local b9 = bI(b3 - b4)
							local ct = b8 or bZ()
							if ct and ct.top and ct.corner and b6 then
								local b_ = ct.top + p
								if b9.Magnitude > b_ then
									return _T
								end
								local ca = _ma(b9:Dot(b6))
								return ca > (ct.corner + p)
							end
							return b9.Magnitude > (bC + p)
						end
						local function b3(b4, b5, b6)
							local b7, b8, b9, ct = b1(b4)
							if not b7 then
								return _F
							end
							if b5 and b5.Magnitude > 0.1 then
								return b2(b4 + b5 * (b6 or 0), b7, b8, b9, -0.75, ct)
							end
							return b2(b4, b7, b8, b9, -1.5, ct)
						end
						local function b4(ch)
							ch = ch or bJ()
							if not ch then
								return _F
							end
							local b5 = bN(ch)
							if b5 == "Dunking" or b5 == "ContactLayup" then
								return _T
							end
							local b6 = bK(ch)
							if not b6 then
								return _F
							end
							local _, b7 = bY(b6.Position, _T)
							if b7 <= 12 then
								return _T
							end
							local b8, b9 = _pc(function()
								return ch:GetAttribute("InPost")
							end)
							if b8 and b9 == _T and b7 <= 18 then
								return _T
							end
							return _F
						end
						local function b5(b6, b7)
							if not b6 or not b7 then
								return {
									planarDist = 999,
									dist3D = 999,
									isThree = _F,
									zone = "Unknown",
									arcMargin = -999,
									toHoopUnit = _vn(0, 0, -1),
								}
							end
							local b8 = bI(b7 - b6)
							local b9 = b8.Magnitude
							local b_ = (b7 - b6).Magnitude
							local _, ca, cb, ct = b1(b6)
							local cc = b2(b6, b7, ca, cb, 0, ct)
							local ce = cb and _ma(bI(b6 - b7):Dot(cb)) or 0
							local cg = ca and bI(b6 - b7):Dot(ca) or b9
							local ci = "Midrange"
							if b9 <= 8 then
								ci = "Rim"
							elseif b9 <= 16 then
								ci = "Paint"
							elseif cc then
								if b9 >= bC + 8 then
									ci = "Deep3"
								elseif ce > cg and ce >= (ct and ct.corner or bC) * 0.85 then
									ci = "Corner3"
								elseif cg >= b9 * 0.72 then
									ci = "Top3"
								else
									ci = "Wing3"
								end
							end
							local cj = ct and ct.top or bC
							return {
								planarDist = b9,
								dist3D = b_,
								isThree = cc,
								zone = ci,
								arcMargin = b9 - cj,
								toHoopUnit = b9 > 0.05 and b8.Unit or _vn(0, 0, -1),
							}
						end
						local function b6()
							return aT:FindFirstChild("Aero")
						end
						local function b7(b8, b9)
							local b_ = _ts(b8) .. ":" .. _ts(b9)
							local ca = bH.remotes[b_]
							if ca and ca.Parent then
								return ca
							end
							if type(aM.getAeroService) == "function" then
								local ok, cb = _pc(aM.getAeroService, b8)
								if ok and cb then
									local cc = cb:FindFirstChild(b9, _T)
									if cc then
										bH.remotes[b_] = cc
										return cc
									end
								end
							end
							local cb = b6()
							if cb then
								local cc = cb:FindFirstChild("AeroRemoteServices") or cb
								local ce = cc:FindFirstChild(b8, _T)
								if ce then
									bH.services[b8] = ce
									local cg = ce:FindFirstChild(b9, _T)
									if cg then
										bH.remotes[b_] = cg
										return cg
									end
								end
							end
							return nil
						end
						local function b8(b9, b_, ca)
							local cb = b7(b9, b_)
							if not cb then
								return nil
							end
							if cb:IsA("RemoteEvent") then
								return cb.OnClientEvent:Connect(ca)
							elseif cb:IsA("BindableEvent") then
								return cb.Event:Connect(ca)
							elseif type(cb.Connect) == "function" then
								local ok, c = _pc(function()
									return cb:Connect(ca)
								end)
								if ok then
									return c
								end
							end
							return nil
						end
						local function b9(b_)
							local ca = b7("Input", "Shoot") or b7("Actions", "Shoot")
							if ca then
								a9 = _T
								local ok, cb = _pc(function()
									if ca:IsA("RemoteEvent") then
										ca:FireServer(b_)
									elseif ca:IsA("RemoteFunction") then
										ca:InvokeServer(b_)
									elseif type(ca.Fire) == "function" then
										ca:Fire(b_)
									end
								end)
								a9 = _F
								if ok then
									return _T
								end
								aQ("fireAeroShoot", function()
									error(cb)
								end)
							end
							if type(aM.invokeAero) == "function" then
								a9 = _T
								local ok = _pc(aM.invokeAero, "Input", "Shoot", b_)
								a9 = _F
								if ok then
									return _T
								end
							end
							return _F
						end
						local function b_(ca)
							if aW then
								_pc(function()
									aW:SendKeyEvent(ca and _T or _F, Enum.KeyCode.Space, _F, game)
								end)
							end
						end
						local function ca(cb)
							b_(_T)
							_tkd(cb or 0.04, function()
								b_(_F)
							end)
						end
						bF.flatVec = bI
						bF.getChar = bJ
						bF.getCharRoot = bK
						bF.getCharHead = bL
						bF.getCharHumanoid = bM
						bF.getCharAction = bN
						bF.isCharInVoid = bO
						bF.charHasBall = bP
						bF.isCharAI = bQ
						bF.isSameTeam = bS
						bF.isGuardingAction = bT
						bF.getHoops = bW
						bF.getCourts = bX
						bF.getNearestHoopPos = bY
						bF.getMyCourt = bZ
						bF.getCharactersList = b0
						bF.getCourtAttackFrame = b1
						bF.isBeyondArc = b2
						bF.isNoThree = b3
						bF.isInsideFinisherZone = b4
						bF.computeShotGeometry = b5
						bF.getAeroFolder = b6
						bF.getAeroRemote = b7
						bF.connectAeroEvent = b8
						bF.fireAeroShoot = b9
						bF.sendSpaceKey = b_
						bF.tapSpaceKey = ca
					end
					do
						local bF = a5.Court
						local bG = bF.flatVec
						local bH = bF.getChar
						local bI = bF.getCharRoot
						local bJ = bF.getCharHead
						local bK = bF.getCharAction
						local bL = bF.isCharInVoid
						local bM = bF.charHasBall
						local bN = bF.isCharAI
						local bO = bF.isSameTeam
						local bP = bF.isGuardingAction
						local bQ = bF.getNearestHoopPos
						local bR = bF.getCharactersList
						local bS = bF.computeShotGeometry
						local bT = {}
						a5.Contest = bT
						local bU = {
							antiContest = aR("AntiContest", _F),
							contestMax = aR("ContestMax", 10),
							showPercent = aR("ShowContestPercent", _F),
							percentScale = (aR("ContestPercentSize", 100) or 100) / 100,
							percentHeight = aR("ContestPercentHeight", 4.2),
							showZone = aR("ShowContest", _F),
							showRange = aR("ShowRange", _F),
							shootRange = aR("ShootRange", 25),
							activeShots = {},
							buckets = {},
							closeout = { ai = { mean = 1.6, n = 0 }, human = { mean = 1.2, n = 0 } },
							billboard = nil,
							billLabel = nil,
							billShadow = nil,
							rangeRing = nil,
							contestRing = nil,
							dirtySaveAt = 0,
						}
						for i, bV in _ip(bA) do
							bU.buckets[i] = { dist = bz[i] or (i * 3), mean = bV, n = 0 }
						end
						local function bV()
							if type(isfolder) == "function" and type(makefolder) == "function" then
								_pc(function()
									if not isfolder("KatalystHub") then
										makefolder("KatalystHub")
									end
									if not isfolder("KatalystHub/PracticalBasketball") then
										makefolder("KatalystHub/PracticalBasketball")
									end
								end)
							end
						end
						local function bW()
							if type(readfile) ~= "function" or type(isfile) ~= "function" then
								return
							end
							_pc(function()
								if isfile("KatalystHub/PracticalBasketball/contest_v3.json") then
									local bX =
										aX:JSONDecode(readfile("KatalystHub/PracticalBasketball/contest_v3.json"))
									if type(bX) == "table" then
										for i, bY in _ip(bX) do
											if bU.buckets[i] and type(bY) == "table" and _tn(bY.mean) then
												bU.buckets[i].mean = _mc(_tn(bY.mean), 0, 100)
												bU.buckets[i].n = _mx(0, _tn(bY.n) or 0)
											end
										end
									end
								end
							end)
							_pc(function()
								if isfile("KatalystHub/PracticalBasketball/closeout_v1.json") then
									local bX =
										aX:JSONDecode(readfile("KatalystHub/PracticalBasketball/closeout_v1.json"))
									if type(bX) == "table" then
										for bY, bZ in _pr(bU.closeout) do
											local b0 = bX[bY]
											if type(b0) == "table" and _tn(b0.mean) then
												bZ.mean = _mc(_tn(b0.mean), 0, 12)
												bZ.n = _mx(0, _tn(b0.n) or 0)
											end
										end
									end
								end
							end)
						end
						local function bX()
							if type(writefile) ~= "function" then
								return
							end
							bV()
							_pc(function()
								local bY = {}
								for i, b in _ip(bU.buckets) do
									bY[i] = { mean = _mf(b.mean * 10 + 0.5) / 10, n = b.n }
								end
								writefile("KatalystHub/PracticalBasketball/contest_v3.json", aX:JSONEncode(bY))
							end)
							_pc(function()
								local bY = {}
								for bZ, b0 in _pr(bU.closeout) do
									bY[bZ] = { mean = _mf(b0.mean * 10 + 0.5) / 10, n = b0.n }
								end
								writefile("KatalystHub/PracticalBasketball/closeout_v1.json", aX:JSONEncode(bY))
							end)
						end
						local function bY(bZ)
							for i, b0 in _ip(bz) do
								if bZ < b0 then
									return i
								end
							end
							return #bz + 1
						end
						local function bZ(b0)
							if not b0 or b0 >= bz[#bz] then
								return 0
							end
							if b0 <= bz[1] then
								return _mc(_mf(bU.buckets[1].mean + 0.5), 0, 100)
							end
							local b1 = bY(b0)
							local b2 = _mn(b1, #bz)
							local b3 = _mx(1, b2 - 1)
							local d0 = bz[b3]
							local d1 = bz[b2]
							local m0 = bU.buckets[b3].mean
							local m1 = bU.buckets[b2].mean
							local t = (d1 > d0) and _mc((b0 - d0) / (d1 - d0), 0, 1) or 0
							local b4 = m0 + (m1 - m0) * t
							return _mc(_mf(b4 + 0.5), 0, 100)
						end
						local function b0(b1, b2)
							local b3 = _tn(b2)
							if not b3 or not b1 then
								return
							end
							b3 = _mc(b3, 0, 100)
							local b4 = 1
							local b5 = math.huge
							for i, b6 in _ip(bz) do
								local b7 = _ma(b1 - b6)
								if b7 < b5 then
									b5 = b7
									b4 = i
								end
							end
							local b = bU.buckets[b4]
							if b then
								b.n = b.n + 1
								local b6 = _mx(0.08, 1 / (b.n + 4))
								b.mean = b.mean + (b3 - b.mean) * b6
								bU.dirtySaveAt = os.clock()
							end
						end
						local function b1(b2, b3, b4)
							if not b3 or not b4 then
								return
							end
							local b5 = _mx(0, b3 - b4)
							local b6 = b2 and "ai" or "human"
							local b7 = bU.closeout[b6]
							if b7 then
								b7.n = b7.n + 1
								local b8 = _mx(0.1, 1 / (b7.n + 3))
								b7.mean = b7.mean + (b5 - b7.mean) * b8
								bU.dirtySaveAt = os.clock()
							end
						end
						local function b2(b3)
							local b4 = b3 and "ai" or "human"
							return bU.closeout[b4] and bU.closeout[b4].mean or 1.2
						end
						local function b3(b4)
							local p = _mc(_tn(b4) or 0, 0, 100)
							if p <= 10 then
								return bB[1]
							elseif p <= 28 then
								return bB[2]
							elseif p <= 52 then
								return bB[3]
							elseif p <= 76 then
								return bB[4]
							else
								return bB[5]
							end
						end
						local function b4(b5)
							local b6 = {}
							local b7 = bR()
							for _, ch in _ip(b7) do
								if ch ~= b5 and bP(ch) and not bO(ch, b5) then
									_tin(b6, ch)
								end
							end
							return b6
						end
						local function b5(b6, b7, b8)
							if not b6 or not b7 then
								return nil, nil
							end
							local b9 = bI(b6)
							if not b9 then
								return nil, nil
							end
							local b_ = bG(b9.Position)
							local ca = bG(b7) - b_
							if ca.Magnitude < 0.5 then
								return nil, nil
							end
							local cb = ca.Unit
							b8 = b8 or b4(b6)
							local cc = nil
							local ce = nil
							for _, cg in _ip(b8) do
								if bP(cg) then
									local ci = bI(cg)
									if ci then
										local cj = bG(ci.Position) - b_
										local ck = cj.Magnitude
										local cl = (ck > 0.1 and ck <= 6)
										if not cl and ck > 0.1 and ck <= 28 then
											if cj.Unit:Dot(cb) >= 0.3 then
												cl = _T
											end
										end
										if cl then
											if not cc or ck < cc then
												cc = ck
												ce = cg
											end
										end
									end
								end
							end
							return cc, ce
						end
						local function b6(ch)
							ch = ch or bH()
							if not ch then
								return nil, nil
							end
							local b7 = bI(ch)
							if not b7 then
								return nil, nil
							end
							local b8 = bQ(b7.Position, _T)
							if not b8 then
								return nil, nil
							end
							local b9 = b4(ch)
							return b5(ch, b8, b9)
						end
						local function b7(ch)
							local d, b8 = b6(ch)
							if not d then
								return 0, nil, nil
							end
							return bZ(d), d, b8
						end
						local function b8(ch)
							local d, b9 = b6(ch)
							if not d then
								return 0, nil, nil
							end
							local b_ = b2(b9 and bN(b9) or _F)
							local ca = _mx(0.5, d - b_ * 0.45)
							return bZ(ca), d, b9
						end
						local function b9(ch)
							if not bU.antiContest then
								return _F
							end
							local b_ = b7(ch)
							if b_ == nil then
								return _F
							end
							return b_ >= (bU.contestMax or 10)
						end
						local function b_(ch, ca, cb)
							ch = ch or bH()
							if not ch then
								return { isOpen = _F, reason = "no_character" }
							end
							local cc = bI(ch)
							if not cc then
								return { isOpen = _F, reason = "no_root" }
							end
							if bL(ch) then
								return { isOpen = _F, reason = "in_void" }
							end
							local ce = bK(ch)
							if ce ~= "" and ce ~= "TripleThreat" then
								return { isOpen = _F, reason = "busy:" .. ce }
							end
							local cg, ci = _pc(function()
								return ch:GetAttribute("Debounce")
							end)
							if cg and ci == _T then
								return { isOpen = _F, reason = "debounce" }
							end
							if not bM(ch) then
								return { isOpen = _F, reason = "no_ball" }
							end
							local cj, ck = bQ(cc.Position, _T)
							if not cj then
								return { isOpen = _F, reason = "no_hoop" }
							end
							local cl = ca or bU.shootRange or 25
							if ck > cl then
								return { isOpen = _F, reason = "out_of_range", hoopDist = ck }
							end
							local cm = bS(cc.Position, cj)
							local cn, co, cp = b7(ch)
							local cq = _sl(1, b8(ch)) or cn
							local cr = cb or bU.contestMax or 10
							if bU.antiContest and (cn >= cr or cq >= cr + 12) then
								return {
									isOpen = _F,
									reason = "contested",
									contestPct = cn,
									closeoutPct = cq,
									defenderDist = co,
									defender = cp,
									hoopDist = ck,
									geometry = cm,
								}
							end
							return {
								isOpen = _T,
								reason = "open_look",
								contestPct = cn,
								closeoutPct = cq,
								defenderDist = co,
								defender = cp,
								hoopPos = cj,
								hoopDist = ck,
								geometry = cm,
							}
						end
						local function ca()
							if bU.billboard then
								_pc(function()
									bU.billboard:Destroy()
								end)
							end
							bU.billboard = nil
							bU.billLabel = nil
							bU.billShadow = nil
						end
						local function cb(ch)
							local cc = bJ(ch)
							if not cc then
								return nil
							end
							if bU.billboard and bU.billboard.Parent == cc then
								return bU.billboard
							end
							ca()
							local bb = _iw("BillboardGui")
							bb.Name = "_ZHContest"
							bb.Adornee = cc
							bb.AlwaysOnTop = _T
							local sc = bU.percentScale or 1
							bb.Size = _un(7 * sc, 0, 2.4 * sc, 0)
							bb.StudsOffset = _vn(0, bU.percentHeight or 4.2, 0)
							bb.ResetOnSpawn = _F
							bb.Enabled = _F
							local ce = _iw("TextLabel")
							ce.Name = "Shadow"
							ce.BackgroundTransparency = 1
							ce.Size = _us(1, 1)
							ce.Position = _un(0, 2, 0, 2)
							ce.Font = Enum.Font.GothamBold
							ce.TextScaled = _T
							ce.TextColor3 = _cr(0, 0, 0)
							ce.TextTransparency = 0.35
							ce.Text = ""
							ce.ZIndex = 1
							ce.Parent = bb
							local cg = _iw("TextLabel")
							cg.Name = "PctLabel"
							cg.BackgroundTransparency = 1
							cg.Size = _us(1, 1)
							cg.Font = Enum.Font.GothamBold
							cg.TextScaled = _T
							cg.TextColor3 = bB[1]
							cg.Text = ""
							cg.ZIndex = 2
							cg.Parent = bb
							local ci = _iw("UIStroke")
							ci.Color = _cr(0, 0, 0)
							ci.Thickness = 1.6
							ci.Transparency = 0.25
							ci.Parent = cg
							bb.Parent = cc
							bU.billboard = bb
							bU.billShadow = ce
							bU.billLabel = cg
							return bb
						end
						local function cc()
							local me = bH()
							if not bU.showPercent or not me or not bM(me) then
								if bU.billboard then
									bU.billboard.Enabled = _F
								end
								return
							end
							local d = b6(me)
							if not d or d > 12 then
								if bU.billboard then
									bU.billboard.Enabled = _F
								end
								return
							end
							local bb = cb(me)
							if not bb or not bU.billLabel then
								return
							end
							local ce = bZ(d)
							local cg = _ts(ce) .. "% Contested"
							bU.billLabel.Text = cg
							bU.billLabel.TextColor3 = b3(ce)
							if bU.billShadow then
								bU.billShadow.Text = cg
							end
							bb.Enabled = _T
						end
						local ce = 40
						local function cg(ci, cj)
							local ck = {}
							local cl = _iw("Folder")
							cl.Name = ci
							for i = 1, ce do
								local p = _iw("Part")
								p.Name = ci .. _ts(i)
								p.Anchored = _T
								p.CanCollide = _F
								p.CanQuery = _F
								p.CanTouch = _F
								p.CastShadow = _F
								p.Material = Enum.Material.Neon
								p.Color = cj
								p.Transparency = 0.15
								p.Size = _vn(0.25, 0.08, 1)
								p.Parent = cl
								ck[i] = p
							end
							cl.Parent = a1
							return { folder = cl, parts = ck }
						end
						local function ci(cj)
							local ck = bU[cj]
							if ck and ck.folder then
								_pc(function()
									ck.folder:Destroy()
								end)
							end
							bU[cj] = nil
						end
						local function cj(ck, cl, cm, cn, co)
							if not ck or not ck.parts or not cl then
								return
							end
							local r = _mx(1, cm)
							local cp = (math.pi * 2) / ce
							local cq = 2 * r * math.sin(cp * 0.5) + 0.05
							local cr = co or 0.25
							local y = cl.Y
							for i = 1, ce do
								local p = ck.parts[i]
								if p and p.Parent then
									local a = (i - 0.5) * cp
									local px = cl.X + math.cos(a) * r
									local pz = cl.Z + math.sin(a) * r
									local cs = -a
									p.Color = cn
									p.Size = _vn(cr, 0.08, cq)
									p.CFrame = _cf(px, y, pz) * _ca(0, cs, 0)
								end
							end
						end
						local function ck()
							local me = bH()
							local cl = me and bI(me)
							if bU.showRange and cl then
								local cm = bQ(cl.Position, _T)
								if cm then
									if not bU.rangeRing or not bU.rangeRing.folder.Parent then
										bU.rangeRing = cg("KH_Range", _cr(0, 215, 255))
									end
									local cn = cl.Position.Y - 2.85
									local co = _vn(cm.X, cn, cm.Z)
									local cp = bG(cl.Position - cm).Magnitude <= (bU.shootRange or 25)
									local cq = cp and _cr(85, 255, 127) or _cr(0, 215, 255)
									cj(bU.rangeRing, co, bU.shootRange or 25, cq, 0.28)
								else
									ci("rangeRing")
								end
							else
								ci("rangeRing")
							end
							if bU.showZone and cl then
								if not bU.contestRing or not bU.contestRing.folder.Parent then
									bU.contestRing = cg("KH_Contest", _cr(85, 255, 127))
								end
								local cm = cl.Position.Y - 2.9
								local cn = _vn(cl.Position.X, cm, cl.Position.Z)
								local co = b7(me)
								local cp = co >= (bU.contestMax or 10)
								local cq = cp and _cr(255, 55, 55) or _cr(85, 255, 127)
								cj(bU.contestRing, cn, 6.2, cq, 0.22)
							else
								ci("contestRing")
							end
						end
						local function cl(ch)
							if not ch or ch.Name == "InvisCharacter" then
								return
							end
							local cm = ch:GetAttributeChangedSignal("Action")
							local c = cm:Connect(function()
								if ch:GetAttribute("Action") == "Shooting" then
									if not bU.activeShots[ch] then
										local d, cn = b6(ch)
										bU.activeShots[ch] = { at = os.clock(), closest = d, start = d, who = cn }
									end
								end
							end)
							a_("contestWatch_" .. ch:GetFullName(), c)
						end
						local function cm()
							local cn = os.clock()
							for ch, co in _pr(bU.activeShots) do
								if not ch.Parent or (cn - co.at) > 3 then
									bU.activeShots[ch] = nil
								else
									local d = b6(ch)
									if d and (not co.closest or d < co.closest) then
										co.closest = d
									end
								end
							end
							if bU.dirtySaveAt > 0 and (cn - bU.dirtySaveAt) > 4 then
								bU.dirtySaveAt = 0
								bX()
							end
						end
						bT.State = bU
						bT.loadLearned = bW
						bT.saveLearned = bX
						bT.predictFromDist = bZ
						bT.learn = b0
						bT.learnCloseout = b1
						bT.getColor = b3
						bT.measure = b6
						bT.getPercent = b7
						bT.getPredictedCloseoutPercent = b8
						bT.isContested = b9
						bT.evaluateOpenLook = b_
						bT.updateBillboard = cc
						bT.updateRings = ck
						bT.stepActiveShots = cm
						bT.attachWatcher = cl
						bT.cleanupVisuals = function()
							ca()
							ci("rangeRing")
							ci("contestRing")
						end
						bW()
					end
					do
						local bF = a5.Court
						local bG = a5.Contest
						local bH = bG.State
						local bI = bF.getChar
						local bJ = bF.getCharRoot
						local bK = bF.getCharHumanoid
						local bL = bF.getCharAction
						local bM = bF.isCharAI
						local bN = bF.getNearestHoopPos
						local bO = bF.getAeroRemote
						local bP = bF.connectAeroEvent
						local bQ = bF.fireAeroShoot
						local bR = bF.sendSpaceKey
						local bS = bG.learn
						local bT = bG.learnCloseout
						local bU = {}
						a5.Timing = bU
						local bV = {
							on = aR("PerfectTiming", _F),
							calibrate = aR("AutoCalibrate", _F),
							greenChance = aR("GreenChance", 100),
							pingCompEnabled = aR("PingCompensation", _T),
							pingCompScale = aR("PingCompScale", 1.0),
							failSafeEnabled = aR("AutoReleaseFailSafe", _T),
							active = _F,
							pingSamples = {},
							lastPingSampleAt = 0,
							currentPingSec = 0.06,
							meterOffsets = {},
							shotTypeWindows = {},
							packet = {
								live = _F,
								kind = "Vertical",
								top = bq.Vertical,
								val = 0,
								rate = 0,
								lastVal = 0,
								lastAt = 0,
								startedAt = 0,
								greenMin = nil,
								greenMax = nil,
								greenCenter = nil,
								size = nil,
								grade = nil,
								gradeAt = -10,
								endedAt = -10,
								shotType = "Jumper",
								samples = {},
								firedRelease = _F,
								scheduledReleaseAt = nil,
								suppressGameRelease = _F,
							},
							shootTracker = { downAt = nil, downKind = nil, downShotType = "Jumper", holding = _F, suppressing = _F },
							calib = { shotTimeAvg = 0.85, shots = {}, lastSummary = "--" },
							lastStatusLabel = nil,
							watchedChar = nil,
						}
						for _, bW in _ip(bp) do
							bV.meterOffsets[bW] = (aR("Timing" .. bW, 0) or 0) / 1000
						end
						for _, bW in _ip(bD) do
							local bX = bE[bW]
							local bY = aR(bX.flag, bX.baseOffsetMs)
							bV.shotTypeWindows[bW] = (bY or bX.baseOffsetMs) / 1000
						end
						local function bW()
							local ok, bX = _pc(function()
								local bY = aY and aY:FindFirstChild("Network")
								local bZ = bY and bY:FindFirstChild("ServerStatsItem")
								local b0 = bZ and bZ:FindFirstChild("Data Ping")
								if b0 and type(b0.GetValue) == "function" then
									return _tn(b0:GetValue())
								end
								return nil
							end)
							if ok and bX and bX > 0 and bX < 2000 then
								return bX / 1000
							end
							if a2 and type(a2.GetNetworkPing) == "function" then
								local bY, np = _pc(function()
									return a2:GetNetworkPing()
								end)
								if bY and _tn(np) then
									return _mx(0.01, _tn(np) + 0.02)
								end
							end
							return 0.06
						end
						local function bX()
							local bY = bW()
							_tin(bV.pingSamples, bY)
							if #bV.pingSamples > 8 then
								_trm(bV.pingSamples, 1)
							end
							local bZ = table.clone(bV.pingSamples)
							table.sort(bZ)
							if #bZ > 0 then
								bV.currentPingSec = bZ[math.ceil(#bZ / 2)]
							else
								bV.currentPingSec = bY
							end
							return bV.currentPingSec
						end
						local function bY()
							if #bV.pingSamples == 0 then
								return bX()
							end
							return bV.currentPingSec
						end
						local function bZ()
							if not bV.pingCompEnabled then
								return 0
							end
							local b0 = _tn(bV.pingCompScale) or 1.0
							local b1 = _mc(bY() - 0.041, -0.02, 0.5)
							return b1 * b0
						end
						local function b0(b1, b2)
							local b3 = _tn(b2)
							if not b3 then
								return 1
							end
							if b1 == "Vertical" then
								return (b3 - 0.259) / 0.083
							end
							if b3 > 2 then
								return (100 - b3) / 4.9
							end
							return b3 / 0.3015
						end
						local function b1(b2)
							local n = #b2
							if n < 2 then
								return nil
							end
							local b3, b4, b5, b6 = 0, 0, 0, 0
							for _, pt in _ip(b2) do
								local x = pt[1]
								local y = pt[2]
								b3 = b3 + x
								b4 = b4 + y
								b5 = b5 + x * x
								b6 = b6 + x * y
							end
							local b7 = n * b5 - b3 * b3
							if b7 <= 1e-7 then
								return nil
							end
							return (n * b6 - b3 * b4) / b7
						end
						local function b2(ch, b3, b4, b5)
							ch = ch or bI()
							local b6 = b3 or bL(ch)
							local b7 = b6:lower()
							local function b8(b9)
								if type(aM.isPlayingAnimMatch) == "function" then
									local ok, b_ = _pc(aM.isPlayingAnimMatch, b9)
									if ok and b_ then
										return _T
									end
								end
								local b_ = bK(ch)
								if b_ then
									local ca = b_:FindFirstChildOfClass("Animator") or b_
									for _, cb in _ip(ca:GetPlayingAnimationTracks()) do
										local cc = cb.Name:lower()
										for _, ce in _ip(b9) do
											if cc:find(ce:lower(), 1, _T) then
												return _T
											end
										end
									end
								end
								return _F
							end
							if b4 == "Rocket" or b7:find("dunk", 1, _T) or b8(bE.Dunk.animHints) then
								return "Dunk"
							end
							if
								b7:find("postfade", 1, _T)
								or (
									ch
									and ch:GetAttribute("InPost") == _T
									and (b7:find("fade", 1, _T) or b8(bE.PostFade.animHints))
								)
							then
								return "PostFade"
							end
							if b7:find("hook", 1, _T) or b8(bE.Hook.animHints) then
								return "Hook"
							end
							if b7:find("float", 1, _T) or b8(bE.Floater.animHints) then
								return "Floater"
							end
							if b7:find("step", 1, _T) or b8(bE.Stepback.animHints) then
								return "Stepback"
							end
							if b7:find("fade", 1, _T) or b8(bE.Fade.animHints) then
								return "Fade"
							end
							if b7:find("layup", 1, _T) or b7:find("jelly", 1, _T) or b8(bE.Layup.animHints) then
								return "Layup"
							end
							if b5 and b5 <= 10.5 then
								local b9 = bJ(ch)
								if b9 and b9.AssemblyLinearVelocity.Magnitude > 14 then
									return "Layup"
								end
							end
							return "Jumper"
						end
						local function b3(b4, b5, b6, b7, b8, b9, b_)
							if not b4 or _ma(b4) < 0.05 then
								return nil
							end
							local ca = b8 or (1 / 60)
							local cb = b9 + _mf((b7 - b9) / ca) * ca
							local cc = (b7 - cb) / ca
							local ce = b5 + cb / b4
							local cg = b_ or math.random()
							if cg >= 0.7 then
								return ce, cb, cc, ce
							end
							local ci = (cc < 0.5) and 0 or 1
							local cj = ce + (ci - 0.5) * 0.016666666666666666
							return cj, cb, cc, ce
						end
						local function b4(b5, b6, b7)
							local b8 = (b7 and b7.top) or bq[b5] or 1.0
							local b9 = bE[b6] or bE.Jumper
							local b_ = b8 * b9.idealFrac
							if b7 and b7.greenCenter and b7.greenCenter > 0.2 and b7.greenCenter <= 1.6 then
								b_ = b7.greenCenter
							end
							if br[b5] then
								b_ = _mc(b_, 0.1, b8)
							end
							return b_
						end
						local function b5(b6, b7)
							local b8 = bV.meterOffsets[b6] or 0
							local b9 = bV.shotTypeWindows[b7] or 0
							local b_ = _mc(_tn(bV.greenChance) or 100, 0, 100)
							local ca = 0
							if b_ < 100 then
								local cb = math.random() * 100
								if cb > b_ then
									local cc = bE[b7] or bE.Jumper
									local ce = (cc.windowHalfMs / 1000) * 1.45
									local cg = (math.random() < 0.5) and -1 or 1
									ca = cg * (ce * (0.45 + math.random() * 0.55))
								end
							end
							return b8 + b9 + ca
						end
						local function b6(b7)
							local b8 = bV.packet
							if b8.firedRelease then
								return
							end
							b8.firedRelease = _T
							bV.shootTracker.suppressing = _F
							bV.shootTracker.holding = _F
							bQ({ Shoot = _F })
							bR(_F)
							if bV.shootTracker.downAt then
								local b9 = os.clock() - bV.shootTracker.downAt
								if b9 > 0.2 and b9 < 1.8 then
									bV.calib.shotTimeAvg = bV.calib.shotTimeAvg + (b9 - bV.calib.shotTimeAvg) * 0.25
								end
							end
							a5.AutoShoot.notifyReleased(b7 or "perfect_timing")
						end
						local function b7()
							local b8 = bV.active
							bV.active = (bV.on == _T) or (bV.calibrate == _T)
							if bV.active ~= b8 and not bV.active then
								bV.packet.live = _F
								bV.shootTracker.suppressing = _F
							end
						end
						local function b8(b9, b_)
							local ca = _mc(_tn(b_) or 0, -120, 120)
							bV.meterOffsets[b9] = ca / 1000
							local cb = bd("Timing" .. b9)
							if cb and type(cb.SetValue) == "function" and _ma((cb.Value or 0) - ca) > 0.05 then
								_pc(function()
									cb:SetValue(ca)
								end)
							end
						end
						local function b9(b_)
							bV.calib.lastSummary = b_
							if bV.lastStatusLabel and type(bV.lastStatusLabel.SetText) == "function" then
								_pc(function()
									bV.lastStatusLabel:SetText("Last shot: " .. b_)
								end)
							elseif bV.lastStatusLabel and bV.lastStatusLabel.Text ~= nil then
								_pc(function()
									bV.lastStatusLabel.Text = "Last shot: " .. b_
								end)
							end
						end
						local function b_(ca, cb, cc)
							local me = bI()
							if not ca or ca ~= me then
								return
							end
							local ce = _ts(cb or "Vertical")
							local cg = bJ(me)
							local _, ci = bN(cg and cg.Position, _T)
							local st = b2(me, nil, ce, ci)
							local cj = os.clock()
							local ck = bV.packet
							ck.live = _T
							ck.kind = ce
							ck.top = bq[ce] or 1.0
							ck.val = 0
							ck.rate = 0
							ck.lastVal = 0
							ck.lastAt = cj
							ck.startedAt = cj
							ck.greenMin = nil
							ck.greenMax = nil
							ck.greenCenter = nil
							ck.size = _tn(cc)
							ck.grade = nil
							ck.shotType = st
							ck.samples = {}
							ck.firedRelease = _F
							ck.scheduledReleaseAt = nil
							_tin(ck.samples, { 0, 0 })
							local cl = a5.Meter and a5.Meter.State
							if cl then
								cl.snap.preview = _F
								cl.snap.live = _T
								cl.snap.kind = ce
								cl.snap.top = ck.top
								cl.snap.val = 0
								cl.snap.rate = 0
								cl.snap.lastVal = 0
								cl.snap.lastAt = cj
								cl.snap.size = _tn(cc)
								cl.snap.grade = nil
								cl.snap.shotType = st
							end
						end
						local function ca(cb, cc, ce, cg)
							local me = bI()
							if not cb or cb ~= me then
								return
							end
							local ci = bV.packet
							if _tn(cc) then
								ci.size = _tn(cc)
							end
							if _tn(cg) then
								ci.greenCenter = _tn(cg)
							end
							if _tn(ce) then
								local cj = os.clock()
								local v = _tn(ce)
								local dt = _mx(0.001, cj - ci.lastAt)
								local ck = (v - ci.lastVal) / dt
								ci.rate = (ci.rate == 0) and ck or (ci.rate * 0.5 + ck * 0.5)
								ci.lastVal = ci.val
								ci.val = v
								ci.lastAt = cj
								_tin(ci.samples, { cj - ci.startedAt, v })
								if #ci.samples > 18 then
									_trm(ci.samples, 1)
								end
							end
							local cj = a5.Meter and a5.Meter.State
							if cj then
								cj.snap.size = ci.size
								cj.snap.val = ci.val
								cj.snap.rate = ci.rate
								cj.snap.lastVal = ci.lastVal
								cj.snap.lastAt = ci.lastAt
							end
						end
						local function cb(cc)
							local me = bI()
							if not cc or cc ~= me then
								return
							end
							local ce = os.clock()
							local cg = bV.packet
							cg.live = _F
							cg.endedAt = ce
							local ci = a5.Meter and a5.Meter.State
							if ci and ci.snap.live and not ci.snap.preview then
								ci.snap.live = _F
								ci.snap.endedAt = ce
							end
						end
						local function cc(ce, cg, ci)
							if bH.activeShots[ce] and _tn(ci) then
								local cj = bH.activeShots[ce]
								bH.activeShots[ce] = nil
								bS(cj.closest or 99, _tn(ci))
								if cj.who then
									bT(bM(cj.who), cj.start, cj.closest)
								end
							end
							local me = bI()
							if not ce or ce ~= me then
								return
							end
							local cj = os.clock()
							local ck = bV.packet
							ck.grade = cg
							ck.gradeAt = cj
							if ck.live then
								ck.live = _F
								ck.endedAt = cj
							end
							local cl = a5.Meter and a5.Meter.State
							if cl then
								cl.snap.grade = cg
								cl.snap.gradeAt = cj
								if cl.snap.live and not cl.snap.preview then
									cl.snap.live = _F
									cl.snap.endedAt = cj
								end
							end
							local cm = _tn(cg)
							local cn
							local co = 0
							if cm then
								local cp = _mc(_mf(cm + 0.5), 1, #bx)
								cn = bx[cp] or _ts(cg)
								co = by[cp] or 0
							else
								cn = _ts(cg or "Good")
								for i, cp in _ip(bx) do
									if cp:lower() == cn:lower() then
										co = by[i] or 0
										break
									end
								end
							end
							local cp = ck.kind or "Vertical"
							local st = ck.shotType or "Jumper"
							local cq = _mf((bV.meterOffsets[cp] or 0) * 1000 * 10 + 0.5) / 10
							b9(_sf("%s [%s | %s] (%+.1fms)", cn, cp, st, cq))
							if bV.calibrate and co ~= 0 then
								local cr = co * 1.15
								local cs = _mc(cq + cr, -120, 120)
								b8(cp, cs)
								_tin(bV.calib.shots, { at = cj, kind = cp, shotType = st, grade = cn, deltaMs = cr })
								if #bV.calib.shots > 32 then
									_trm(bV.calib.shots, 1)
								end
							end
						end
						local function ce(ch)
							if not ch or ch ~= bI() then
								return
							end
							local ok, cg = _pc(function()
								return ch:GetAttribute("meterOffset")
							end)
							if not ok or cg == nil then
								return
							end
							local ci = bV.packet
							local cj = os.clock()
							local ck = b0(ci.kind, cg)
							if not ci.live and bV.shootTracker.holding then
								b_(ch, ci.kind, ci.size)
							end
							if ci.live then
								local dt = _mx(0.001, cj - ci.lastAt)
								local cl = (ck - ci.val) / dt
								ci.lastVal = ci.val
								ci.val = ck
								ci.rate = (ci.rate == 0) and cl or (ci.rate * 0.45 + cl * 0.55)
								ci.lastAt = cj
								_tin(ci.samples, { cj - ci.startedAt, ck })
								if #ci.samples > 18 then
									_trm(ci.samples, 1)
								end
							end
						end
						local function cg(ch)
							if bV.watchedChar == ch then
								return
							end
							ba("meterOffsetAttr")
							bV.watchedChar = ch
							if not ch then
								return
							end
							local ok, ci = _pc(function()
								return ch:GetAttributeChangedSignal("meterOffset")
							end)
							if ok and ci then
								a_(
									"meterOffsetAttr",
									ci:Connect(function()
										ce(ch)
									end)
								)
							end
						end
						local function ci(dt)
							local cj = os.clock()
							if (cj - bV.lastPingSampleAt) >= 0.25 then
								bV.lastPingSampleAt = cj
								bX()
							end
							local me = bI()
							if me ~= bV.watchedChar then
								cg(me)
							end
							if not bV.active or not me then
								return
							end
							local ck = bV.packet
							if ck.live and bV.on and not ck.firedRelease then
								local cl = cj - ck.startedAt
								if cl > 2.0 then
									ck.live = _F
									return
								end
								local cm = b4(ck.kind, ck.shotType, ck)
								local cn = b5(ck.kind, ck.shotType)
								local co = bZ()
								local cp = b1(ck.samples) or ck.rate
								local cq = bE[ck.shotType] or bE.Jumper
								if cp and cp > 0.15 then
									local cr = (cm - ck.val) / cp + cl
									local cs = cr - co + cn
									cs = _mx(cq.minHold, cs)
									local cu, _, _, _ = b3(cp, ck.startedAt, cj, cm, dt, ck.val, math.random())
									if cu then
										local cv = (cu - ck.startedAt) - co + cn
										cs = _mx(cq.minHold, (cs + cv) * 0.5)
									end
									if cl >= cs then
										b6("slope_predicted")
										return
									end
								end
								local cr = (cp and cp > 0) and (cp * (co - cn)) or 0
								if br[ck.kind] then
									if ck.val >= (cm - cr) and cl >= cq.minHold then
										b6("reverse_threshold")
										return
									end
								else
									if ck.val >= (cm - cr) and cl >= cq.minHold then
										b6("threshold")
										return
									end
								end
								if bV.failSafeEnabled then
									local cs = _mn(cq.maxHold, 0.92 + bZ() + cn)
									if cl >= cs then
										b6("failsafe")
										return
									end
								end
							elseif not ck.live and bV.on and bV.shootTracker.holding and bV.shootTracker.downAt then
								local cl = cj - bV.shootTracker.downAt
								local st = bV.shootTracker.downShotType or "Jumper"
								local cm = bE[st] or bE.Jumper
								local cn = b5("None", st)
								local co = _mc(bV.calib.shotTimeAvg - bZ() + cn, cm.minHold, cm.maxHold)
								if cl >= co then
									bV.shootTracker.downAt = nil
									b6("fallback_duration")
								end
							end
						end
						local function cj()
							local ck = bO("Input", "Shoot") or bO("Actions", "Shoot")
							if
								not ck
								or type(hookmetamethod) ~= "function"
								or type(getnamecallmethod) ~= "function"
							then
								return
							end
							if a7.shootNamecall then
								return
							end
							local ok = _pc(function()
								local cl
								cl = hookmetamethod(game, "__namecall", function(self, ...)
									local cm = getnamecallmethod()
									if self == ck and (cm == "FireServer" or cm == "InvokeServer") and not a9 then
										local cn = ...
										if type(cn) == "table" then
											if cn.Shoot == _T then
												local me = bI()
												local co = bJ(me)
												local _, cp = bN(co and co.Position, _T)
												bV.shootTracker.downAt = os.clock()
												bV.shootTracker.holding = _T
												bV.shootTracker.downShotType = b2(me, nil, bV.packet.kind, cp)
												if bV.on then
													bV.shootTracker.suppressing = _T
												end
											elseif cn.Shoot == _F and cn.Input == nil then
												if bV.on and bV.shootTracker.suppressing then
													bV.shootTracker.suppressing = _F
													return nil
												end
												bV.shootTracker.holding = _F
												bV.shootTracker.downAt = nil
											end
										end
									end
									return cl(self, ...)
								end)
								a7.shootNamecall = cl
							end)
							if not ok then
								a7.shootNamecall = nil
							end
						end
						local function ck()
							ba("aeroReg")
							ba("aeroUpd")
							ba("aeroUnreg")
							ba("aeroFeedback")
							local c1 = bP("Meter", "RegisterPacket", b_)
							if c1 then
								a_("aeroReg", c1)
							end
							local c2 = bP("Meter", "UpdateGreenWindow", ca)
							if c2 then
								a_("aeroUpd", c2)
							end
							local c3 = bP("Meter", "UnregisterPacket", cb)
							if c3 then
								a_("aeroUnreg", c3)
							end
							local c4 = bP("Interface", "ShowFeedback", cc)
							if c4 then
								a_("aeroFeedback", c4)
							end
						end
						local function cl()
							for _, cm in _ip(bp) do
								b8(cm, 0)
							end
							for _, cm in _ip(bD) do
								local cn = bE[cm]
								bV.shotTypeWindows[cm] = cn.baseOffsetMs / 1000
								local co = bd(cn.flag)
								if co and type(co.SetValue) == "function" then
									_pc(function()
										co:SetValue(cn.baseOffsetMs)
									end)
								end
							end
							b9("-- (reset)")
							bg("Perfect Timing", "Reset all meter and shot-type windows", 2.5)
						end
						bU.State = bV
						bU.samplePing = bX
						bU.getMedianPing = bY
						bU.getPingLead = bZ
						bU.normalizeMeterValue = b0
						bU.estimateFillSlope = b1
						bU.classifyShot = b2
						bU.predictRelease = b3
						bU.refreshActive = b7
						bU.setMeterOffset = b8
						bU.resetAll = cl
						bU.step = ci
						bU.onRegisterPacket = b_
						bU.onUpdateGreenWindow = ca
						bU.onUnregisterPacket = cb
						bU.onShowFeedback = cc
						bU.watchCharacter = cg
						bU.attachAero = ck
						bU.installShootHook = cj
					end
					do
						local bF = a5.Court.getChar
						local bG = a5.Court.getCharRoot
						local bH = {}
						a5.Meter = bH
						local bI = {
							on = aR("CustomMeter", _F),
							shape = aR("MeterShape", "Bar"),
							style = aR("MeterStyle", "Neon"),
							scale = aR("MeterScale", 1),
							where = aR("MeterWhere", "Beside You"),
							dx = aR("MeterDx", 0),
							dy = aR("MeterDy", 0),
							hideGame = aR("MeterHideGame", _T),
							text = aR("MeterText", _T),
							char = nil,
							saved = {},
							rev = 0,
							appliedRev = -1,
							image = aR("MeterImage", ""),
							label = aR("MeterLabel", ""),
							greenText = aR("GreenText", ""),
							perfectText = aR("PerfectText", ""),
							font = aR("MeterFont", "Roboto"),
							face = nil,
							textSize = aR("MeterTextSize", 14),
							textOwn = aR("MeterTextOwn", _F),
							length = aR("MeterLength", 130),
							thick = aR("MeterThick", 18),
							round = aR("MeterRound", 8),
							outline = aR("MeterOutline", _T),
							custom = {
								fill = aR("MeterFill", _cr(255, 255, 255)),
								fill2 = aR("MeterFill2", _cr(255, 255, 255)),
								green = aR("MeterGreen", _cr(85, 255, 127)),
								back = aR("MeterBack", _cr(13, 13, 13)),
								text = aR("MeterTextColor", _cr(255, 255, 255)),
							},
							snap = {
								live = _F,
								preview = _F,
								kind = "Vertical",
								top = 1,
								val = 0,
								rate = 0,
								lastVal = 0,
								lastAt = 0,
								size = nil,
								grade = nil,
								gradeAt = -10,
								endedAt = -10,
								shotType = "Jumper",
							},
							gui = nil,
							refs = {},
						}
						local function bJ()
							if bI.style == "Rainbow" then
								local h = (os.clock() * 0.25) % 1
								local c1 = _C3.fromHSV(h, 0.85, 1)
								local c2 = _C3.fromHSV((h + 0.16) % 1, 0.85, 1)
								return c1, c2, _cr(255, 255, 255), _cr(10, 10, 10), _cr(255, 255, 255)
							end
							local bK = bt[bI.style] or bI.custom
							return bK.fill or bI.custom.fill,
								bK.fill2 or bK.fill or bI.custom.fill2,
								bK.green or bI.custom.green,
								bK.back or bI.custom.back,
								bK.text or bI.custom.text
						end
						local function bK()
							if bI.face then
								return bI.face
							end
							local ok, f = _pc(function()
								return Font.fromEnum(Enum.Font[bI.font] or Enum.Font.GothamBold)
							end)
							if ok and f then
								return f
							end
							return Font.fromEnum(Enum.Font.GothamBold)
						end
						local function bL(bM)
							bI.font = bM or "Roboto"
							if aN and type(aN.FontFace) == "function" then
								_tks(function()
									local ok, bN = _pc(aN.FontFace, aN, bI.font, Enum.FontWeight.Bold)
									if bI.font ~= bM then
										return
									end
									if ok and bN then
										bI.face = bN
										bI.rev = bI.rev + 1
									else
										bI.face = nil
										bg("Custom Meter", "Couldn't load font " .. _ts(bM), 3)
									end
								end)
							else
								bI.face = nil
								bI.rev = bI.rev + 1
							end
						end
						local function bM(ch)
							local bN = {}
							if not ch then
								return bN
							end
							local bO = { ch:FindFirstChild("HumanoidRootPart"), ch:FindFirstChild("Head") }
							for _, bP in _ip(bO) do
								if bP then
									for _, bQ in _ip(bP:GetChildren()) do
										if bQ:IsA("BillboardGui") and bQ:FindFirstChild("Meter_Fill") then
											_tin(bN, bQ)
										end
									end
								end
							end
							return bN
						end
						local function bN(ch)
							for _, bO in _ip(bM(ch)) do
								if not bI.saved[bO] then
									local bP = bO:FindFirstChild("Meter_Fill")
									local bQ = bP and bP:FindFirstChild("FillGradient")
									local bR = bO:FindFirstChild("Meter_Green")
									local bS = bO:FindFirstChild("Meter_Base")
									bI.saved[bO] = {
										size = bO.Size,
										fill = bP and bP.ImageColor3 or nil,
										gradient = bQ and bQ.Color or nil,
										green = bR and bR.ImageColor3 or nil,
										back = bS and bS.ImageColor3 or nil,
									}
								end
								bO.Size = _un()
							end
						end
						local function bO(bP)
							if not bP or not bP.Parent then
								return
							end
							local bQ = bP:FindFirstChild("Meter_Fill")
							local bR = bQ and bQ:FindFirstChild("FillGradient")
							local bS = bP:FindFirstChild("Meter_Green")
							local bT = bP:FindFirstChild("Meter_Base")
							if not bI.saved[bP] and bQ then
								bI.saved[bP] = {
									size = bP.Size,
									fill = bQ.ImageColor3,
									gradient = bR and bR.Color or nil,
									green = bS and bS.ImageColor3 or nil,
									back = bT and bT.ImageColor3 or nil,
								}
							end
							local bU = bI.saved[bP]
							if bU and bU.size then
								bP.Size = _un(
									bU.size.X.Scale * (bI.scale or 1),
									bU.size.X.Offset * (bI.scale or 1),
									bU.size.Y.Scale * (bI.scale or 1),
									bU.size.Y.Offset * (bI.scale or 1)
								)
							end
							local bV, bW, bX, bY = bJ()
							if bQ then
								bQ.ImageColor3 = bV
								if bR and bR:IsA("UIGradient") then
									bR.Color = ColorSequence.new(bV, bW)
								end
							end
							if bS then
								bS.ImageColor3 = bX
							end
							if bT then
								bT.ImageColor3 = bY
							end
						end
						local function bP()
							for bQ, bR in _pr(bI.saved) do
								if bQ and bQ.Parent then
									_pc(function()
										if bR.size then
											bQ.Size = bR.size
										end
										local bS = bQ:FindFirstChild("Meter_Fill")
										if bS then
											if bR.fill then
												bS.ImageColor3 = bR.fill
											end
											local bT = bS:FindFirstChild("FillGradient")
											if bT and bR.gradient then
												bT.Color = bR.gradient
											end
										end
										local bT = bQ:FindFirstChild("Meter_Green")
										if bT and bR.green then
											bT.ImageColor3 = bR.green
										end
										local bU = bQ:FindFirstChild("Meter_Base")
										if bU and bR.back then
											bU.ImageColor3 = bR.back
										end
									end)
								end
							end
							table.clear(bI.saved)
						end
						local function bQ()
							local me = bF()
							if not bI.on then
								bP()
								return
							end
							if not me then
								return
							end
							if bI.char ~= me then
								table.clear(bI.saved)
								bI.char = me
							end
							if bI.shape == "Game Meter" then
								for _, bR in _ip(bM(me)) do
									_pc(bO, bR)
								end
								return
							end
							if bI.hideGame then
								_pc(bN, me)
							else
								local bR = bI.char
								bP()
								bI.char = bR
							end
						end
						local function bR()
							if bI.gui then
								_pc(function()
									bI.gui:Destroy()
								end)
							end
							bI.gui = nil
							table.clear(bI.refs)
						end
						local function bS()
							if type(gethui) == "function" then
								local ok, h = _pc(gethui)
								if ok and h then
									return h
								end
							end
							if a0 then
								return a0
							end
							local bT = a2 and a2:FindFirstChildOfClass("PlayerGui")
							return bT
						end
						local function bT()
							bR()
							local bU = bS()
							if not bU then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = "KH_CustomMeter"
							sg.ResetOnSpawn = _F
							sg.IgnoreGuiInset = _T
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							sg.Enabled = _F
							local bV = _iw("Frame")
							bV.Name = "Container"
							bV.AnchorPoint = _v2(0.5, 0.5)
							bV.BackgroundTransparency = 1
							bV.Size = _uo(180, 72)
							bV.Parent = sg
							local bW = _iw("Frame")
							bW.Name = "Track"
							bW.AnchorPoint = _v2(0.5, 0.5)
							bW.Position = _us(0.5, 0.5)
							bW.ClipsDescendants = _T
							bW.BorderSizePixel = 0
							bW.Parent = bV
							local bX = _iw("UICorner")
							bX.Parent = bW
							local bY = _iw("UIStroke")
							bY.Thickness = 2
							bY.Color = _cr(0, 0, 0)
							bY.Transparency = 0.25
							bY.Parent = bW
							local bZ = _iw("Frame")
							bZ.Name = "GreenZone"
							bZ.BorderSizePixel = 0
							bZ.BackgroundTransparency = 0.35
							bZ.ZIndex = 2
							bZ.Parent = bW
							local b0 = _iw("Frame")
							b0.Name = "Fill"
							b0.BorderSizePixel = 0
							b0.ZIndex = 3
							b0.Parent = bW
							local b1 = _iw("UICorner")
							b1.Parent = b0
							local b2 = _iw("UIGradient")
							b2.Parent = b0
							local b3 = _iw("Frame")
							b3.Name = "RingHolder"
							b3.AnchorPoint = _v2(0.5, 0.5)
							b3.Position = _us(0.5, 0.5)
							b3.BackgroundTransparency = 1
							b3.Visible = _F
							b3.Parent = bV
							local b4 = _iw("Frame")
							b4.Name = "RingBack"
							b4.Size = _us(1, 1)
							b4.BackgroundTransparency = 0.2
							b4.Parent = b3
							local b5 = _iw("UICorner")
							b5.CornerRadius = UDim.new(1, 0)
							b5.Parent = b4
							local b6 = _iw("UIStroke")
							b6.Thickness = 8
							b6.Color = _cr(18, 22, 30)
							b6.Parent = b4
							local b7 = _iw("Frame")
							b7.Name = "LeftHalf"
							b7.Size = _us(0.5, 1)
							b7.Position = _us(0, 0)
							b7.BackgroundTransparency = 1
							b7.ClipsDescendants = _T
							b7.Parent = b3
							local b8 = _iw("Frame")
							b8.Name = "Arc"
							b8.Size = _us(2, 1)
							b8.Position = _us(0, 0)
							b8.BackgroundTransparency = 1
							b8.Parent = b7
							local b9 = _iw("UICorner")
							b9.CornerRadius = UDim.new(1, 0)
							b9.Parent = b8
							local b_ = _iw("UIStroke")
							b_.Thickness = 7
							b_.Parent = b8
							local ca = _iw("UIGradient")
							ca.Transparency = NumberSequence.new({
								NumberSequenceKeypoint.new(0, 0),
								NumberSequenceKeypoint.new(0.499, 0),
								NumberSequenceKeypoint.new(0.501, 1),
								NumberSequenceKeypoint.new(1, 1),
							})
							ca.Rotation = 180
							ca.Parent = b_
							local cb = _iw("Frame")
							cb.Name = "RightHalf"
							cb.Size = _us(0.5, 1)
							cb.Position = _us(0.5, 0)
							cb.BackgroundTransparency = 1
							cb.ClipsDescendants = _T
							cb.Parent = b3
							local cc = _iw("Frame")
							cc.Name = "Arc"
							cc.Size = _us(2, 1)
							cc.Position = _us(-1, 0)
							cc.BackgroundTransparency = 1
							cc.Parent = cb
							local ce = _iw("UICorner")
							ce.CornerRadius = UDim.new(1, 0)
							ce.Parent = cc
							local cg = _iw("UIStroke")
							cg.Thickness = 7
							cg.Parent = cc
							local ci = _iw("UIGradient")
							ci.Transparency = NumberSequence.new({
								NumberSequenceKeypoint.new(0, 0),
								NumberSequenceKeypoint.new(0.499, 0),
								NumberSequenceKeypoint.new(0.501, 1),
								NumberSequenceKeypoint.new(1, 1),
							})
							ci.Rotation = 0
							ci.Parent = cg
							local cj = _iw("Frame")
							cj.Name = "InnerHole"
							cj.AnchorPoint = _v2(0.5, 0.5)
							cj.Position = _us(0.5, 0.5)
							cj.Size = _us(0.7, 0.7)
							cj.ZIndex = 4
							cj.Parent = b3
							local ck = _iw("UICorner")
							ck.CornerRadius = UDim.new(1, 0)
							ck.Parent = cj
							local cl = _iw("ImageLabel")
							cl.Name = "Badge"
							cl.BackgroundTransparency = 1
							cl.AnchorPoint = _v2(0.5, 0.5)
							cl.Position = _un(0.5, 0, 0.5, 0)
							cl.Size = _uo(22, 22)
							cl.ScaleType = Enum.ScaleType.Fit
							cl.Visible = _F
							cl.ZIndex = 6
							cl.Parent = bV
							local cm = _iw("TextLabel")
							cm.Name = "StatusText"
							cm.BackgroundTransparency = 1
							cm.AnchorPoint = _v2(0.5, 1)
							cm.Position = _un(0.5, 0, 0, -4)
							cm.Size = _un(1.5, 0, 0, 22)
							cm.Text = ""
							cm.ZIndex = 7
							cm.Parent = bV
							local cn = _iw("UIStroke")
							cn.Color = _cr(0, 0, 0)
							cn.Thickness = 1.5
							cn.Parent = cm
							sg.Parent = bU
							bI.gui = sg
							bI.refs = {
								root = bV,
								track = bW,
								trackCorner = bX,
								trackStroke = bY,
								greenBand = bZ,
								fillBar = b0,
								fillCorner = b1,
								fillGrad = b2,
								ringHolder = b3,
								ringBack = b4,
								ringBackStroke = b6,
								ringInner = cj,
								leftArcStroke = b_,
								leftArcGrad = ca,
								rightArcStroke = cg,
								rightArcGrad = ci,
								badgeImg = cl,
								labelText = cm,
							}
							return sg
						end
						local function bU()
							if not bI.gui or not bI.gui.Parent then
								bT()
							end
							local r = bI.refs
							if not r or not r.track then
								return
							end
							local sc = _mc(_tn(bI.scale) or 1, 0.4, 3)
							local bV = _mx(40, (_tn(bI.length) or 130) * sc)
							local bW = _mx(8, (_tn(bI.thick) or 18) * sc)
							local bX = _mx(0, (_tn(bI.round) or 8) * sc)
							local bY, bZ, b0, b1, b2 = bJ()
							r.trackStroke.Enabled = bI.outline ~= _F
							r.track.BackgroundColor3 = b1
							r.trackCorner.CornerRadius = UDim.new(0, bX)
							r.fillCorner.CornerRadius = UDim.new(0, _mx(0, bX - 1))
							r.fillGrad.Color = ColorSequence.new(bY, bZ)
							r.greenBand.BackgroundColor3 = b0
							if bI.shape == "Vertical" then
								r.track.Visible = _T
								r.ringHolder.Visible = _F
								r.track.Size = _uo(bW, bV)
								r.root.Size = _uo(_mx(90, bW + 40), bV + 34)
								r.fillGrad.Rotation = 90
								r.greenBand.AnchorPoint = _v2(0, 0)
								r.greenBand.Size = _un(1, 0, 0.14, 0)
								r.greenBand.Position = _un(0, 0, 0.02, 0)
								r.fillBar.AnchorPoint = _v2(0, 1)
								r.fillBar.Position = _us(0, 1)
							elseif bI.shape == "Ring" then
								r.track.Visible = _F
								r.ringHolder.Visible = _T
								local b3 = _mx(54, _mf(bV * 0.62))
								r.ringHolder.Size = _uo(b3, b3)
								r.root.Size = _uo(b3 + 48, b3 + 42)
								r.ringBack.BackgroundColor3 = b1
								r.ringInner.BackgroundColor3 = b1
								local b4 = _mx(4, _mf(bW * 0.45))
								r.ringBackStroke.Thickness = b4
								r.leftArcStroke.Thickness = b4
								r.rightArcStroke.Thickness = b4
								r.leftArcStroke.Color = bY
								r.rightArcStroke.Color = bZ
							else
								r.track.Visible = _T
								r.ringHolder.Visible = _F
								r.track.Size = _uo(bV, bW)
								r.root.Size = _uo(bV + 36, bW + 38)
								r.fillGrad.Rotation = 0
								r.greenBand.AnchorPoint = _v2(0, 0)
								r.greenBand.Size = _un(0.14, 0, 1, 0)
								r.greenBand.Position = _un(0.84, 0, 0, 0)
								r.fillBar.AnchorPoint = _v2(0, 0)
								r.fillBar.Position = _us(0, 0)
							end
							r.labelText.FontFace = bK()
							r.labelText.TextSize = _mx(9, _mf((_tn(bI.textSize) or 14) * _mq(sc)))
							r.labelText.TextColor3 = bI.textOwn and (bI.custom.text or b2) or b2
							r.labelText.Visible = bI.text ~= _F
							local b3 = _ts(bI.image or "")
							if b3 ~= "" then
								if _tn(b3) then
									b3 = "rbxassetid://" .. b3
								end
								r.badgeImg.Image = b3
								r.badgeImg.Visible = _T
							else
								r.badgeImg.Visible = _F
							end
							bI.appliedRev = bI.rev
						end
						local function bV()
							local bW = a1.CurrentCamera
							local vp = bW and bW.ViewportSize or _v2(1920, 1080)
							local dx = _tn(bI.dx) or 0
							local dy = _tn(bI.dy) or 0
							local bX = bI.where or "Beside You"
							if bX == "Top" then
								return _uo(vp.X * 0.5 + dx, vp.Y * 0.16 + dy)
							elseif bX == "Center" then
								return _uo(vp.X * 0.5 + dx, vp.Y * 0.5 + dy)
							end
							local me = bF()
							local bY = me and bG(me)
							if bW and bY then
								local bZ = bY.Position
								if bX == "Above Head" then
									bZ = bZ + _vn(0, 4.8, 0)
								elseif bX == "Below" then
									bZ = bZ + _vn(0, -3.2, 0)
								else
									local b0 = bW.CFrame.RightVector
									bZ = bZ + b0 * 2.8 + _vn(0, 1.4, 0)
								end
								local b0, b1 = bW:WorldToViewportPoint(bZ)
								if b1 or b0.Z > 0 then
									return _uo(b0.X + dx, b0.Y + dy)
								end
							end
							if bX == "Below" then
								return _uo(vp.X * 0.5 + dx, vp.Y * 0.68 + dy)
							end
							return _uo(vp.X * 0.5 + 88 + dx, vp.Y * 0.5 + dy)
						end
						local function bW()
							if not bI.on then
								bg("Custom Meter", "Turn Custom Meter on first", 3)
								return
							end
							if bI.shape == "Game Meter" then
								bg("Custom Meter", "Game Meter shows on a real shot", 3)
								return
							end
							if bI.snap.live and bI.snap.preview then
								return
							end
							local bX = os.clock()
							bI.snap.preview = _T
							bI.snap.live = _T
							bI.snap.kind = "Funnel"
							bI.snap.top = 1
							bI.snap.val = 0
							bI.snap.rate = 1.25
							bI.snap.lastVal = 0
							bI.snap.lastAt = bX
							bI.snap.size = nil
							bI.snap.grade = nil
							bI.snap.shotType = "Jumper"
						end
						local function bX(dt)
							bQ()
							if not bI.on or bI.shape == "Game Meter" then
								if bI.gui then
									bI.gui.Enabled = _F
								end
								return
							end
							if not bI.gui or not bI.gui.Parent or bI.appliedRev ~= bI.rev or bI.style == "Rainbow" then
								bU()
							end
							local bY = bI.snap
							local bZ = os.clock()
							if bY.preview and bY.live then
								bY.val = bY.val + (bY.rate or 1.25) * dt
								if bY.val >= 1.05 then
									bY.val = 1.0
									bY.live = _F
									bY.preview = _F
									bY.grade = "Perfect"
									bY.gradeAt = bZ
									bY.endedAt = bZ
								end
							end
							local b0 = (bZ - (bY.gradeAt or -10)) <= 0.9
							local b1 = (bZ - (bY.endedAt or -10)) <= 0.45
							local b2 = bY.live or b0 or b1
							if not bI.gui then
								return
							end
							bI.gui.Enabled = b2
							if not b2 then
								return
							end
							local r = bI.refs
							r.root.Position = bV()
							local b3 = _mx(0.01, bY.top or 1)
							local b4 = _mc((bY.val or 0) / b3, 0, 1)
							local b5 = b4 >= 0.84 and b4 <= 1.0
							local b6, b7, b8 = bJ()
							if b5 and bY.live then
								r.fillGrad.Color = ColorSequence.new(b8, b6)
							else
								r.fillGrad.Color = ColorSequence.new(b6, b7)
							end
							if bI.shape == "Vertical" then
								r.fillBar.Size = _us(1, b4)
							elseif bI.shape == "Ring" then
								local b9 = _mc(b4 * 360, 0, 360)
								if b9 <= 180 then
									r.rightArcGrad.Rotation = b9
									r.leftArcGrad.Rotation = 180
								else
									r.rightArcGrad.Rotation = 180
									r.leftArcGrad.Rotation = b9
								end
								local b_ = b5 and b8 or b6
								r.leftArcStroke.Color = b_
								r.rightArcStroke.Color = b_
							else
								r.fillBar.Size = _us(b4, 1)
							end
							if bI.text ~= _F then
								local b9 = _ts(bI.label or "")
								if bY.grade and b0 then
									local g = _ts(bY.grade)
									if g == "Perfect" and bI.perfectText ~= "" then
										b9 = bI.perfectText
									elseif (g == "Good" or g == "Perfect") and bI.greenText ~= "" then
										b9 = bI.greenText
									else
										b9 = g
									end
								elseif b5 and bI.greenText ~= "" then
									b9 = bI.greenText
								elseif b9 == "" then
									b9 = _sf("%s %.0f%%", bY.shotType or "Shot", b4 * 100)
								end
								r.labelText.Text = b9
							end
						end
						bH.State = bI
						bH.syncNative = bQ
						bH.restoreNative = bP
						bH.applyLayout = bU
						bH.reloadFont = bL
						bH.preview = bW
						bH.render = bX
						bH.destroy = function()
							bR()
							bP()
						end
					end
					do
						local bF = a5.Court
						local bG = a5.Contest
						local bH = bG.State
						local bI = a5.Timing
						local bJ = bI.State
						local bK = bF.flatVec
						local bL = bF.getChar
						local bM = bF.getCharRoot
						local bN = bF.getCharHead
						local bO = bF.getCharHumanoid
						local bP = bF.getCharAction
						local bQ = bF.charHasBall
						local bR = bF.getNearestHoopPos
						local bS = bF.getAeroFolder
						local bT = bF.getAeroRemote
						local bU = bF.fireAeroShoot
						local bV = bF.sendSpaceKey
						local bW = bG.isContested
						local bX = bG.evaluateOpenLook
						local bY = bI.refreshActive
						local bZ = {}
						a5.AutoShoot = bZ
						local b0 = {
							on = aR("AutoShoot", _F),
							range = aR("ShootRange", 25),
							fired = _F,
							lastShotAt = 0,
							lastCooldown = 0.25,
						}
						local b1 = {
							lob = { on = aR("AutoSelfLob", _F), range = aR("LobRange", 16), fired = _F, lastAt = 0 },
							jelly = { on = aR("SmartJelly", _F), range = aR("JellyRange", 12), fired = _F, lastAt = 0 },
						}
						local b2 =
							{ on = aR("ShotGlide", _F), speed = (aR("ShotGlideSpeed", 14) or 14) / 10, lastAction = "" }
						local b3 = {
							dunk = { on = aR("DunkHeight", _F), studs = aR("DunkHeightStuds", 40), baseY = nil, peak = 0, wrote = _F },
							jumper = {
								on = aR("JumperHeight", _F),
								studs = aR("JumperHeightStuds", 40),
								baseY = nil,
								peak = 0,
								wrote = _F,
							},
						}
						local b4 = {
							on = aR("GreenEffects", _F),
							pick = aR("GreenFxPick", "Default"),
							controller = nil,
							originalRunEffect = nil,
							made = {},
							custom = {
								c1 = aR("GreenFxColor1", _cr(170, 0, 255)),
								c2 = aR("GreenFxColor2", _cr(0, 255, 255)),
								image = aR("GreenFxImage", ""),
								sound = aR("GreenFxSound", ""),
								size = aR("GreenFxSize", 1),
							},
						}
						local function b5()
							if not bJ.on then
								bJ.on = _T
								bY()
								local b6 = bd("PerfectTiming")
								if b6 and type(b6.SetValue) == "function" then
									_pc(function()
										b6:SetValue(_T)
									end)
								end
							end
						end
						local function b6()
							local b7 = bU({ Shoot = _T, Input = "E", UseSpace = _T })
							if not b7 then
								bV(_T)
								bJ.shootTracker.downAt = os.clock()
								bJ.shootTracker.holding = _T
							end
							b0.lastShotAt = os.clock()
						end
						local function b7()
							local b8 = bT("Input", "SelfLob") or bT("Actions", "SelfLob")
							local b9 = _F
							if b8 then
								b9 = _pc(function()
									if b8:IsA("RemoteEvent") then
										b8:FireServer()
									elseif b8:IsA("RemoteFunction") then
										b8:InvokeServer()
									end
								end)
							end
							if not b9 and aW then
								_pc(function()
									aW:SendKeyEvent(_T, Enum.KeyCode.G, _F, game)
									_tkd(0.06, function()
										aW:SendKeyEvent(_F, Enum.KeyCode.G, _F, game)
									end)
								end)
							end
							_tkd(0.4, function()
								bV(_T)
								_tkd(0.18, function()
									bV(_F)
								end)
							end)
						end
						local function b8()
							bV(_T)
							_tkd(0.06, function()
								bV(_F)
								_tkd(0.07, function()
									bV(_T)
									bJ.shootTracker.downAt = os.clock()
									bJ.shootTracker.holding = _T
									bJ.shootTracker.downShotType = "Layup"
								end)
							end)
						end
						local function b9()
							return aR("AutoPlay", _F) == _T
						end
						local function b_()
							local me = bL()
							if not me then
								b0.fired = _F
								b1.lob.fired = _F
								b1.jelly.fired = _F
								return
							end
							if not bQ(me) then
								b0.fired = _F
								b1.lob.fired = _F
								b1.jelly.fired = _F
								return
							end
							local ca = os.clock()
							if b1.jelly.on and not b1.jelly.fired and (ca - b1.jelly.lastAt) > 0.75 then
								local cb = bX(me, b1.jelly.range, 999)
								local cc = bM(me)
								local ce = cc
									and cb.hoopPos
									and cc.AssemblyLinearVelocity.Magnitude > 9
									and bK(cc.AssemblyLinearVelocity).Unit:Dot(bK(cb.hoopPos - cc.Position).Unit)
										> 0.35
								if cb.isOpen and ce and not bW(me) then
									b1.jelly.fired = _T
									b1.jelly.lastAt = ca
									b5()
									b8()
									return
								end
							end
							if b1.lob.on and not b1.lob.fired and (ca - b1.lob.lastAt) > 0.9 then
								local cb = bX(me, b1.lob.range, 999)
								local cc = bM(me)
								local ce = cc and cb.hoopPos and cc.AssemblyLinearVelocity.Magnitude > 8
								if cb.isOpen and ce and not bW(me) then
									b1.lob.fired = _T
									b1.lob.lastAt = ca
									b7()
									return
								end
							end
							if b0.on and not b0.fired and not b9() then
								if (ca - b0.lastShotAt) >= b0.lastCooldown then
									local cb = bX(me, b0.range, bH.contestMax)
									if cb.isOpen then
										b0.fired = _T
										b5()
										b6()
									end
								end
							end
						end
						local function ca(dt)
							if not b2.on then
								return
							end
							local me = bL()
							local cb = me and bM(me)
							if not me or not cb then
								return
							end
							local cc = bP(me)
							local ce = cc:lower()
							local cg = ce:find("step", 1, _T)
								or ce:find("fade", 1, _T)
								or ce:find("pull", 1, _T)
								or cc == "Shooting"
							if not cg then
								b2.lastAction = ""
								return
							end
							local ci = bO(me)
							local cj = ci and bK(ci.MoveDirection) or _V3.zero
							if cj.Magnitude < 0.05 then
								local ck = bR(cb.Position, _T)
								if ck and (ce:find("fade", 1, _T) or ce:find("step", 1, _T)) then
									local cl = bK(cb.Position - ck)
									if cl.Magnitude > 0.2 then
										cj = cl.Unit
									end
								else
									cj = bK(-cb.CFrame.LookVector)
								end
							end
							if cj.Magnitude < 0.05 then
								return
							end
							cj = cj.Unit
							local ck = cj * (14 * (b2.speed or 1.4))
							if type(aM.applyGlide) == "function" then
								_pc(aM.applyGlide, cj, 14 * (b2.speed or 1.4), dt)
							else
								local cl = cb.AssemblyLinearVelocity
								cb.AssemblyLinearVelocity = _vn(ck.X, cl.Y, ck.Z)
							end
							b2.lastAction = cc
						end
						local function cb(cc)
							cc.baseY = nil
							cc.peak = 0
							cc.wrote = _F
						end
						local function cc(ce, cg, ci)
							if not ce.on then
								cb(ce)
								return
							end
							local me = bL()
							local cj = me and bM(me)
							local ck = me and bO(me)
							if not me or not cj then
								cb(ce)
								return
							end
							local cl = cg(me, bP(me))
							local cm = ck and (ck.FloorMaterial ~= Enum.Material.Air)
							if not cl then
								if cm then
									cb(ce)
								end
								return
							end
							if not ce.baseY then
								ce.baseY = cj.Position.Y
								ce.peak = 0
								ce.wrote = _F
							end
							local cn = cj.Position.Y - ce.baseY
							if cn > ce.peak then
								ce.peak = cn
							end
							local co = _mx(5, _tn(ci) or 40) * 0.45
							if cn > 1.5 and cn < co and cj.AssemblyLinearVelocity.Y > -2 then
								local cp = cj.AssemblyLinearVelocity
								local cq = _mc((co - cn) * 5.2, 18, 120)
								cj.AssemblyLinearVelocity = _vn(cp.X, cq, cp.Z)
								ce.wrote = _T
							end
						end
						local function ce()
							cc(b3.dunk, function(_, cg)
								local l = cg:lower()
								return l:find("dunk", 1, _T) ~= nil or l:find("lob", 1, _T) ~= nil
							end, b3.dunk.studs)
							cc(b3.jumper, function(_, cg)
								return cg == "Shooting"
									or cg:lower():find("fade", 1, _T) ~= nil
									or cg:lower():find("jump", 1, _T) ~= nil
							end, b3.jumper.studs)
						end
						local function cg()
							local ci = bS()
							local shared = ci and ci:FindFirstChild("Shared")
							if not shared then
								return nil
							end
							local cj = shared:FindFirstChild("GreenEffects", _T)
							if not cj then
								return nil
							end
							local ok, ck = _pc(require, cj)
							if ok and type(ck) == "table" and type(ck.Effects) == "table" then
								return ck.Effects
							end
							return nil
						end
						local function ci()
							local cj = { "My Effect" }
							local ck = cg()
							if ck then
								for k in _pr(ck) do
									if k ~= "My Effect" then
										_tin(cj, _ts(k))
									end
								end
							end
							local cl = aT:FindFirstChild("Assets")
							local cm = cl and cl:FindFirstChild("Models")
							local cn = cm and cm:FindFirstChild("GreenEffects")
							if cn then
								for _, co in _ip(cn:GetChildren()) do
									if not _tfd(cj, co.Name) then
										_tin(cj, co.Name)
									end
								end
							end
							table.sort(cj)
							return cj
						end
						local function cj(ck, cl)
							if _tf(ck) ~= "NumberSequence" then
								return ck
							end
							local cm = {}
							for _, kp in _ip(ck.Keypoints) do
								_tin(cm, NumberSequenceKeypoint.new(kp.Time, kp.Value * cl, kp.Envelope * cl))
							end
							return NumberSequence.new(cm)
						end
						local function ck()
							for _, cl in _ip(b4.made) do
								if cl and cl.Parent then
									_pc(function()
										cl:Destroy()
									end)
								end
							end
							table.clear(b4.made)
							local cl = cg()
							if cl then
								cl["My Effect"] = nil
							end
						end
						local function cl()
							if type(getgc) ~= "function" then
								return nil
							end
							for _, cm in _ip(getgc(_T)) do
								if
									type(cm) == "table"
									and type(_rg(cm, "RunEffect")) == "function"
									and type(_rg(cm, "BindRender")) == "function"
								then
									return cm
								end
							end
							return nil
						end
						local function cm()
							if b4.controller and b4.originalRunEffect then
								_pc(function()
									if _rg(b4.controller, "RunEffect") ~= b4.originalRunEffect then
										b4.controller.RunEffect = b4.originalRunEffect
									end
								end)
							end
							b4.controller = nil
							b4.originalRunEffect = nil
						end
						local function cn()
							local me = bL()
							local co = me and bN(me)
							if not co then
								return
							end
							ck()
							local cp = _iw("Attachment")
							cp.Name = "KH_GreenFxPreview"
							cp.Position = _vn(0, 1.5, 0)
							cp.Parent = co
							local cq = _iw("ParticleEmitter")
							cq.Color = ColorSequence.new(b4.custom.c1, b4.custom.c2)
							cq.Size = cj(
								NumberSequence.new({
									NumberSequenceKeypoint.new(0, 1.2),
									NumberSequenceKeypoint.new(1, 0),
								}),
								b4.custom.size or 1
							)
							cq.Lifetime = _NR.new(0.45, 0.8)
							cq.Speed = _NR.new(6, 12)
							cq.SpreadAngle = _v2(180, 180)
							local cr = _ts(b4.custom.image or "")
							if cr ~= "" then
								if _tn(cr) then
									cr = "rbxassetid://" .. cr
								end
								cq.Texture = cr
							end
							cq.Enabled = _F
							cq.Parent = cp
							cq:Emit(24)
							local cs = _ts(b4.custom.sound or "")
							if cs ~= "" then
								if _tn(cs) then
									cs = "rbxassetid://" .. cs
								end
								local cu = _iw("Sound")
								cu.SoundId = cs
								cu.Volume = 0.65
								cu.Parent = co
								_pc(function()
									cu:Play()
								end)
								_tin(b4.made, cu)
							end
							_tin(b4.made, cp)
							_tkd(1.2, function()
								if cp.Parent then
									_pc(function()
										cp:Destroy()
									end)
								end
							end)
						end
						local function co()
							if b4.controller then
								return _T
							end
							local cp = cl()
							if not cp then
								return _F
							end
							b4.controller = cp
							b4.originalRunEffect = cp.RunEffect
							cp.RunEffect = function(self, cq, ...)
								if b4.on and cq and _ts(cq):lower():find("green", 1, _T) then
									if b4.pick == "My Effect" then
										_pc(cn)
										return
									elseif b4.pick and b4.pick ~= "Default" then
										return b4.originalRunEffect(self, b4.pick, ...)
									end
								end
								return b4.originalRunEffect(self, cq, ...)
							end
							return _T
						end
						bZ.State = b0
						bZ.FinishState = b1
						bZ.GlideState = b2
						bZ.HeightState = b3
						bZ.notifyReleased = function(_)
							b0.lastShotAt = os.clock()
						end
						bZ.step = b_
						bZ.stepGlide = ca
						bZ.stepHeights = ce
						bZ.resetHeight = cb
						a5.GreenFx = {
							State = b4,
							getAvailable = ci,
							preview = cn,
							install = co,
							restore = function()
								cm()
								ck()
							end,
						}
					end
					do
						local bF = a5.Contest.State
						local bG = a5.Timing
						local bH = bG.State
						local bI = a5.Meter
						local bJ = bI.State
						local bK = a5.AutoShoot
						local bL = bK.State
						local bM = bK.FinishState
						local bN = bK.GlideState
						local bO = bK.HeightState
						local bP = a5.GreenFx
						local bQ = bP.State
						local bR = bG.refreshActive
						local bS = bG.resetAll
						local bT = bI.reloadFont
						local bU = bI.restoreNative
						local bV = bI.syncNative
						local bW = bI.applyLayout
						local bX = bI.preview
						local bY = bK.resetHeight
						local bZ = bP.getAvailable
						local b0 = bP.preview
						local b1 = bP.install
						for _, b2 in _ip({
							"PerfectTiming",
							"AutoShoot",
							"ShowRange",
							"ShowContestPercent",
							"AutoSelfLob",
							"SmartJelly",
							"ShotGlide",
							"DunkHeight",
							"JumperHeight",
							"CustomMeter",
							"ShowContest",
						}) do
							U(b2)
						end
						bf("PerfectTiming", function(b2)
							bH.on = b2 == _T
							bR()
						end)
						bf("GreenChance", function(b2)
							bH.greenChance = _tn(b2) or 100
						end)
						bf("AutoCalibrate", function(b2)
							bH.calibrate = b2 == _T
							bR()
						end)
						for _, b2 in _ip(bp) do
							bf("Timing" .. b2, function(b3)
								bH.meterOffsets[b2] = (_tn(b3) or 0) / 1000
							end)
						end
						bf("CustomMeter", function(b2)
							bJ.on = b2 == _T
							if bJ.on then
								bW()
							else
								bU()
								if bJ.gui then
									bJ.gui.Enabled = _F
								end
							end
						end)
						bf("MeterHideGame", function(b2)
							bJ.hideGame = b2 ~= _F
							bV()
						end)
						bf("MeterStyle", function(b2)
							bJ.style = _ts(b2 or "Neon")
							bJ.rev = bJ.rev + 1
						end)
						bf("MeterShape", function(b2)
							bJ.shape = _ts(b2 or "Bar")
							bJ.rev = bJ.rev + 1
						end)
						bf("MeterScale", function(b2)
							bJ.scale = _tn(b2) or 1
							bJ.rev = bJ.rev + 1
						end)
						bf("MeterWhere", function(b2)
							bJ.where = _ts(b2 or "Beside You")
						end)
						bf("AutoShoot", function(b2)
							bL.on = b2 == _T
							bL.fired = _F
						end)
						bf("ShootRange", function(b2)
							bL.range = _tn(b2) or 25
							bF.shootRange = bL.range
						end)
						bf("ShowRange", function(b2)
							bF.showRange = b2 == _T
						end)
						bf("AntiContest", function(b2)
							bF.antiContest = b2 == _T
						end)
						bf("ContestMax", function(b2)
							bF.contestMax = _tn(b2) or 10
						end)
						bf("ShowContestPercent", function(b2)
							bF.showPercent = b2 == _T
							if not bF.showPercent and bF.billboard then
								bF.billboard.Enabled = _F
							end
						end)
						bf("ContestPercentSize", function(b2)
							bF.percentScale = (_tn(b2) or 100) / 100
							if bF.billboard then
								local sc = bF.percentScale
								bF.billboard.Size = _un(7 * sc, 0, 2.4 * sc, 0)
							end
						end)
						bf("ContestPercentHeight", function(b2)
							bF.percentHeight = _tn(b2) or 4.2
							if bF.billboard then
								bF.billboard.StudsOffset = _vn(0, bF.percentHeight, 0)
							end
						end)
						bf("ShowContest", function(b2)
							bF.showZone = b2 == _T
						end)
						bf("LobRange", function(b2)
							bM.lob.range = _tn(b2) or 16
						end)
						bf("AutoSelfLob", function(b2)
							bM.lob.on = b2 == _T
							bM.lob.fired = _F
						end)
						bf("JellyRange", function(b2)
							bM.jelly.range = _tn(b2) or 12
						end)
						bf("SmartJelly", function(b2)
							bM.jelly.on = b2 == _T
							bM.jelly.fired = _F
						end)
						bf("ShotGlide", function(b2)
							bN.on = b2 == _T
						end)
						bf("ShotGlideSpeed", function(b2)
							bN.speed = (_tn(b2) or 14) / 10
						end)
						bf("DunkHeight", function(b2)
							bO.dunk.on = b2 == _T
							if not bO.dunk.on then
								bY(bO.dunk)
							end
						end)
						bf("DunkHeightStuds", function(b2)
							bO.dunk.studs = _tn(b2) or 40
						end)
						bf("JumperHeight", function(b2)
							bO.jumper.on = b2 == _T
							if not bO.jumper.on then
								bY(bO.jumper)
							end
						end)
						bf("JumperHeightStuds", function(b2)
							bO.jumper.studs = _tn(b2) or 40
						end)
						if a3 and type(a3.AddGroupbox) == "function" then
							local b2 = a3:AddGroupbox("Timing Calibration & Ping", "sliders")
							bH.lastStatusLabel = bo(b2, "Last shot: " .. bH.calib.lastSummary)
							bi(b2, "PingCompensation", {
								Text = "Ping Compensation",
								Description = "Leads shot release by live rolling median ping",
								Default = _T,
								Callback = function(v)
									bH.pingCompEnabled = v == _T
								end,
							})
							bj(b2, "PingCompScale", {
								Text = "Ping Lead Scale",
								Description = "Multiplier applied to network ping compensation",
								Default = 1.0,
								Min = 0.5,
								Max = 1.6,
								Decimals = 2,
								Suffix = "x",
								Callback = function(v)
									bH.pingCompScale = _tn(v) or 1.0
								end,
							})
							bi(b2, "AutoReleaseFailSafe", {
								Text = "Release Fail-Safe",
								Description = "Guarantees release before late-frame overflow",
								Default = _T,
								Callback = function(v)
									bH.failSafeEnabled = v == _T
								end,
							})
							bn(b2, {
								Text = "Reset Timing",
								Description = "Puts every meter and shot-type offset back to default",
								Func = function()
									bS()
								end,
							})
							local b3 = a3:AddGroupbox("Shot-Type Release Windows", "crosshair")
							for _, b4 in _ip(bD) do
								local b5 = bE[b4]
								bj(b3, b5.flag, {
									Text = b5.label .. " Trim",
									Description = "Per-shot release offset in milliseconds",
									Default = b5.baseOffsetMs,
									Min = -80,
									Max = 80,
									Decimals = 1,
									Suffix = "ms",
									Callback = function(v)
										bH.shotTypeWindows[b4] = (_tn(v) or 0) / 1000
									end,
								})
							end
							local b4 = a3:AddGroupbox("Custom Meter Appearance", "palette")
							bj(b4, "MeterLength", {
								Text = "Meter Length",
								Default = 130,
								Min = 60,
								Max = 260,
								Decimals = 0,
								Suffix = "px",
								Callback = function(v)
									bJ.length = _tn(v) or 130
									bJ.rev = bJ.rev + 1
								end,
							})
							bj(b4, "MeterThick", {
								Text = "Meter Thickness",
								Default = 18,
								Min = 8,
								Max = 44,
								Decimals = 0,
								Suffix = "px",
								Callback = function(v)
									bJ.thick = _tn(v) or 18
									bJ.rev = bJ.rev + 1
								end,
							})
							bj(b4, "MeterRound", {
								Text = "Corner Radius",
								Default = 8,
								Min = 0,
								Max = 24,
								Decimals = 0,
								Suffix = "px",
								Callback = function(v)
									bJ.round = _tn(v) or 8
									bJ.rev = bJ.rev + 1
								end,
							})
							bi(b4, "MeterOutline", {
								Text = "Outline",
								Default = _T,
								Callback = function(v)
									bJ.outline = v ~= _F
									bJ.rev = bJ.rev + 1
								end,
							})
							bj(b4, "MeterDx", {
								Text = "Offset X",
								Default = 0,
								Min = -350,
								Max = 350,
								Decimals = 0,
								Suffix = "px",
								Callback = function(v)
									bJ.dx = _tn(v) or 0
								end,
							})
							bj(b4, "MeterDy", {
								Text = "Offset Y",
								Default = 0,
								Min = -350,
								Max = 350,
								Decimals = 0,
								Suffix = "px",
								Callback = function(v)
									bJ.dy = _tn(v) or 0
								end,
							})
							bi(b4, "MeterText", {
								Text = "Show Feedback Text",
								Default = _T,
								Callback = function(v)
									bJ.text = v ~= _F
									bJ.rev = bJ.rev + 1
								end,
							})
							bj(b4, "MeterTextSize", {
								Text = "Text Size",
								Default = 14,
								Min = 9,
								Max = 28,
								Decimals = 0,
								Callback = function(v)
									bJ.textSize = _tn(v) or 14
									bJ.rev = bJ.rev + 1
								end,
							})
							bi(b4, "MeterTextOwn", {
								Text = "Use Custom Text Color",
								Default = _F,
								Callback = function(v)
									bJ.textOwn = v == _T
									bJ.rev = bJ.rev + 1
								end,
							})
							bk(b4, "MeterFont", {
								Text = "Font",
								Values = bw,
								Default = "Roboto",
								Callback = function(v)
									bT(_ts(v or "Roboto"))
								end,
							})
							bl(b4, "MeterLabel", {
								Text = "Idle Label",
								Default = "",
								Placeholder = "Optional meter title",
								Callback = function(v)
									bJ.label = _ts(v or "")
								end,
							})
							bl(b4, "GreenText", {
								Text = "Green Zone Text",
								Default = "",
								Placeholder = "e.g. GREEN",
								Callback = function(v)
									bJ.greenText = _ts(v or "")
								end,
							})
							bl(b4, "PerfectText", {
								Text = "Perfect Release Text",
								Default = "",
								Placeholder = "e.g. PERFECT",
								Callback = function(v)
									bJ.perfectText = _ts(v or "")
								end,
							})
							bl(b4, "MeterImage", {
								Text = "Badge Image ID",
								Default = "",
								Placeholder = "Asset ID",
								Callback = function(v)
									bJ.image = _ts(v or "")
									bJ.rev = bJ.rev + 1
								end,
							})
							bm(b4, "MeterFill", {
								Text = "Custom Fill 1",
								Default = bJ.custom.fill,
								Callback = function(c)
									bJ.custom.fill = c
									bJ.rev = bJ.rev + 1
								end,
							})
							bm(b4, "MeterFill2", {
								Text = "Custom Fill 2",
								Default = bJ.custom.fill2,
								Callback = function(c)
									bJ.custom.fill2 = c
									bJ.rev = bJ.rev + 1
								end,
							})
							bm(b4, "MeterGreen", {
								Text = "Custom Green Zone",
								Default = bJ.custom.green,
								Callback = function(c)
									bJ.custom.green = c
									bJ.rev = bJ.rev + 1
								end,
							})
							bm(b4, "MeterBack", {
								Text = "Custom Background",
								Default = bJ.custom.back,
								Callback = function(c)
									bJ.custom.back = c
									bJ.rev = bJ.rev + 1
								end,
							})
							bm(b4, "MeterTextColor", {
								Text = "Custom Text Color",
								Default = bJ.custom.text,
								Callback = function(c)
									bJ.custom.text = c
									bJ.rev = bJ.rev + 1
								end,
							})
							bn(b4, {
								Text = "Preview Meter",
								Description = "Plays a sample funnel fill on your Custom Meter",
								Func = function()
									bX()
								end,
							})
							local b5 = a3:AddGroupbox("Custom Green Effects", "sparkles")
							bi(b5, "GreenEffects", {
								Text = "Custom Green Effects",
								Description = "Swap or customize your green release celebration",
								Default = _F,
								Callback = function(v)
									bQ.on = v == _T
									if bQ.on then
										b1()
									end
								end,
							})
							bk(b5, "GreenFxPick", {
								Text = "Effect Preset",
								Values = bZ(),
								Default = "My Effect",
								Callback = function(v)
									bQ.pick = _ts(v or "My Effect")
								end,
							})
							bj(b5, "GreenFxSize", {
								Text = "Effect Scale",
								Default = 1.0,
								Min = 0.4,
								Max = 2.5,
								Decimals = 2,
								Suffix = "x",
								Callback = function(v)
									bQ.custom.size = _tn(v) or 1.0
								end,
							})
							bm(b5, "GreenFxColor1", {
								Text = "Primary Color",
								Default = bQ.custom.c1,
								Callback = function(c)
									bQ.custom.c1 = c
								end,
							})
							bm(b5, "GreenFxColor2", {
								Text = "Secondary Color",
								Default = bQ.custom.c2,
								Callback = function(c)
									bQ.custom.c2 = c
								end,
							})
							bl(b5, "GreenFxImage", {
								Text = "Custom Particle ID",
								Default = "",
								Placeholder = "Asset ID",
								Callback = function(v)
									bQ.custom.image = _ts(v or "")
								end,
							})
							bl(b5, "GreenFxSound", {
								Text = "Custom Sound ID",
								Default = "",
								Placeholder = "Audio ID",
								Callback = function(v)
									bQ.custom.sound = _ts(v or "")
								end,
							})
							bn(b5, {
								Text = "Preview Green Effect",
								Description = "Spawns your custom green burst above your player",
								Func = function()
									b0()
								end,
							})
						end
						if a4 and type(a4.AddGroupbox) == "function" then
							local b2 = a4:AddGroupbox("Hoop-Arc & Open-Look Diagnostics", "compass")
							local b3 = bo(b2, "Zone: -- | Contest: 0%")
							a5._arcReadoutLabel = b3
						end
					end
					do
						local bF = a5.Court
						local bG = a5.Contest
						local bH = a5.Timing
						local bI = bH.State
						local bJ = a5.Meter
						local bK = bJ.State
						local bL = a5.AutoShoot
						local bM = bL.State
						local bN = bL.FinishState
						local bO = bL.GlideState
						local bP = bL.HeightState
						local bQ = a5.GreenFx.State
						local bR = bF.getChar
						local bS = bF.getCharRoot
						local bT = bF.getNearestHoopPos
						local bU = bF.computeShotGeometry
						local bV = bG.saveLearned
						local bW = bG.getPercent
						local bX = bG.updateBillboard
						local bY = bG.updateRings
						local bZ = bG.attachWatcher
						local b0 = bG.stepActiveShots
						local b1 = bH.samplePing
						local b2 = bH.getMedianPing
						local b3 = bH.refreshActive
						local b4 = bH.watchCharacter
						local b5 = bH.step
						local b6 = bH.installShootHook
						local b7 = bH.attachAero
						local b8 = bJ.render
						local b9 = bL.step
						local b_ = bL.stepGlide
						local ca = bL.resetHeight
						local cb = bL.stepHeights
						b3()
						b1()
						b7()
						b6()
						local cc = a1:FindFirstChild("Characters")
						if cc then
							for _, ch in _ip(cc:GetChildren()) do
								bZ(ch)
							end
							a_(
								"charsAddedContest",
								cc.ChildAdded:Connect(function(ch)
									_tkd(0.15, function()
										bZ(ch)
									end)
								end)
							)
						end
						if a2 then
							a_(
								"localCharAdded",
								a2.CharacterAdded:Connect(function(ch)
									_tkw(0.45)
									b4(ch)
									bM.fired = _F
									bN.lob.fired = _F
									bN.jelly.fired = _F
									ca(bP.dunk)
									ca(bP.jumper)
								end)
							)
						end
						local ce = 0
						_tin(S.StepHooks, {
							name = "KH_Module02_Step",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								aQ("Module02.Timing", b5, dt)
								aQ("Module02.ContestShots", b0)
								aQ("Module02.AutoShoot", b9)
								aQ("Module02.ShotGlide", b_, dt)
								aQ("Module02.ShotHeights", cb)
								ce = ce + (dt or 0.016)
								if ce >= 0.25 then
									ce = 0
									if a5._arcReadoutLabel then
										local me = bR()
										local cg = me and bS(me)
										if cg then
											local ci = bT(cg.Position, _T)
											local cj = ci and bU(cg.Position, ci)
											local ck = bW(me)
											local cl = _sf(
												"Zone: %s (%.1fst) | Contest: %d%% | Ping: %dms",
												cj and cj.zone or "--",
												cj and cj.planarDist or 0,
												ck or 0,
												_mf(b2() * 1000 + 0.5)
											)
											if type(a5._arcReadoutLabel.SetText) == "function" then
												_pc(function()
													a5._arcReadoutLabel:SetText(cl)
												end)
											elseif a5._arcReadoutLabel.Text ~= nil then
												_pc(function()
													a5._arcReadoutLabel.Text = cl
												end)
											end
										end
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "KH_Module02_Render",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								aQ("Module02.CustomMeter", b8, dt)
								aQ("Module02.ContestBillboard", bX)
								aQ("Module02.FieldRings", bY)
							end,
						})
						_tin(S.UnloadHooks, function()
							bI.on = _F
							bI.calibrate = _F
							bI.active = _F
							bM.on = _F
							bN.lob.on = _F
							bN.jelly.on = _F
							bO.on = _F
							bP.dunk.on = _F
							bP.jumper.on = _F
							bK.on = _F
							bQ.on = _F
							for cg, ci in _pr(a6) do
								_pc(function()
									ci:Disconnect()
								end)
								a6[cg] = nil
							end
							_pc(bV)
							_pc(bJ.destroy)
							_pc(bG.cleanupVisuals)
							_pc(a5.GreenFx.restore)
						end)
					end
					return a5
				end
			end)()
			if type(aL) == "function" then
				aL(aK)
			end
		end
		do
			local aL = (function()
				return function(aM)
					if type(aM) ~= "table" then
						return
					end
					local aN = aM.Library
					local S = aM.S
					local aO = aM.State or (S and S.State) or {}
					local aP = aM.Tabs or {}
					local aQ = aM.Connections or (S and S.Connections) or {}
					local aR = aM.SavedOriginals or {}
					local aS = aM.Players or game:GetService("Players")
					local aT = aM.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aU = aM.RunService or game:GetService("RunService")
					local aV = aM.UserInputService or game:GetService("UserInputService")
					local aW = aM.HttpService or game:GetService("HttpService")
					local aX = aM.VirtualInputManager
					local aY = workspace
					local aZ = aM.LocalPlayer or (aS and aS.LocalPlayer)
					local a0 = aM.MOVE_NAMES
						or { "Hesitation", "Crossover", "Between The Legs", "Behind The Back", "Spin", "Half Spin" }
					local a1 = aM.safeCall
						or function(a2, fn, ...)
							local ok, a3 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Practical_Basketball] " .. _ts(a2) .. ": " .. _ts(a3))
							end
							return ok, a3
						end
					local a2 = aM.getFlag
						or function(a3, a4)
							if type(aO) == "table" and aO[a3] ~= nil then
								return aO[a3]
							end
							local a5 = aN and aN.Flags or {}
							if a5[a3] ~= nil then
								return a5[a3]
							end
							local a6 = aN and aN.Options and aN.Options[a3]
							if type(a6) == "table" and a6.Value ~= nil then
								return a6.Value
							end
							return a4
						end
					local a3 = aM.clearConnection
						or function(a4)
							local a5 = aQ[a4]
							if a5 then
								if
									_tf(a5) == "RBXScriptConnection"
									or (type(a5) == "table" and type(a5.Disconnect) == "function")
								then
									_pc(function()
										a5:Disconnect()
									end)
								end
								aQ[a4] = nil
							end
						end
					aM.PlayExt = aM.PlayExt or {}
					local a4 = aM.PlayExt
					local function a5(a6)
						if not aN or not aN.Options then
							return _F
						end
						return aN.Options[a6] == nil and (not aN.Toggles or aN.Toggles[a6] == nil)
					end
					local function a6(a7, fn)
						if not aN or not aN.Options then
							return nil
						end
						local a8 = aN.Options[a7]
						if type(a8) == "table" then
							if type(a8.OnChanged) == "function" then
								a8:OnChanged(fn)
							elseif type(a8.Callbacks) == "table" then
								_tin(a8.Callbacks, fn)
							end
							return a8
						end
						return nil
					end
					local a7 = {}
					a7.__index = a7
					do
						local function a8(a9)
							local t = _tf(a9)
							if t == "RBXScriptConnection" then
								_pc(function()
									a9:Disconnect()
								end)
							elseif t == "Instance" then
								_pc(function()
									a9:Destroy()
								end)
							elseif t == "thread" then
								if coroutine.status(a9) ~= "dead" then
									_pc(task.cancel, a9)
								end
							elseif t == "function" then
								_pc(a9)
							elseif t == "table" then
								if type(a9.Destroy) == "function" then
									_pc(a9.Destroy, a9)
								elseif type(a9.Disconnect) == "function" then
									_pc(a9.Disconnect, a9)
								elseif type(a9.Clean) == "function" then
									_pc(a9.Clean, a9)
								end
							end
						end
						function a7.new()
							return _sm({ jobs = {}, named = {} }, a7)
						end
						function a7:Give(a9, a_)
							if a9 == nil then
								return nil
							end
							if a_ ~= nil then
								self:Drop(a_)
								self.named[a_] = a9
							else
								_tin(self.jobs, a9)
							end
							return a9
						end
						function a7:Drop(a9)
							local a_ = self.named[a9]
							if a_ ~= nil then
								self.named[a9] = nil
								a8(a_)
							end
						end
						function a7:Has(a9)
							return self.named[a9] ~= nil
						end
						function a7:Clean()
							local a9 = self.jobs
							local a_ = self.named
							self.jobs = {}
							self.named = {}
							for _, ba in _ip(a9) do
								a8(ba)
							end
							for _, ba in _pr(a_) do
								a8(ba)
							end
						end
						a7.Destroy = a7.Clean
					end
					local a8 = a7.new()
					a4.Maid = a8
					do
						local function a9()
							if type(makefolder) ~= "function" then
								return _F
							end
							_pc(makefolder, "KatalystHub")
							_pc(makefolder, "KatalystHub/PracticalBasketball")
							return _T
						end
						function a4.readJsonFile(a_)
							if type(isfile) == "function" and type(readfile) == "function" then
								local ba, bc = _pc(isfile, a_)
								if ba and bc then
									local bd, bf = _pc(readfile, a_)
									if bd and type(bf) == "string" and bf ~= "" then
										local bg, bh = _pc(aW.JSONDecode, aW, bf)
										if bg and type(bh) == "table" then
											return bh
										end
									end
								end
							end
							return nil
						end
						function a4.writeJsonFile(a_, ba)
							if type(writefile) ~= "function" then
								return _F
							end
							a9()
							local bc, bd = _pc(aW.JSONEncode, aW, ba)
							if bc and type(bd) == "string" then
								local bf = _pc(writefile, a_, bd)
								return bf
							end
							return _F
						end
					end
					a4.Remotes = a4.Remotes or {}
					do
						local a9 = a4.Remotes
						a9.Input = nil
						a9.Meter = nil
						a9.Interface = nil
						a9.Player = nil
						a9.Spot = nil
						a9.Queue = nil
						a9.Gamemode = nil
						a9.gcInput = nil
						a9.gcLookedAt = -10
						a9.wrapped = {}
						a9.sending = _F
						a9.sentKey = nil
						a9.pressedAt = 0
						local function a_(ba, bc)
							if not ba then
								return nil
							end
							return ba:FindFirstChild(bc)
						end
						function a9.refreshServices()
							local ba = aT and aT:FindFirstChild("Aero")
							local bc = ba and ba:FindFirstChild("AeroRemoteServices")
							if not bc then
								return a9
							end
							a9.Input = a_(bc, "InputService")
							a9.Meter = a_(bc, "MeterService")
							a9.Interface = a_(bc, "InterfaceService")
							a9.Player = a_(bc, "PlayerService")
							a9.Spot = a_(bc, "SpotService")
							a9.Queue = a_(bc, "QueueService")
							a9.Gamemode = a_(bc, "GamemodeService")
							return a9
						end
						function a9.get(ba, bc)
							if not ba then
								a9.refreshServices()
								ba = a9.Input
							end
							if _tf(ba) == "Instance" then
								return ba:FindFirstChild(bc)
							end
							return nil
						end
						function a9.send(ba, ...)
							a9.refreshServices()
							local bc = a9.Input
							local bd = bc and bc:FindFirstChild(ba)
							if not bd then
								return _F
							end
							a9.sending = _T
							local ok, bf
							if bd:IsA("RemoteEvent") then
								ok, bf = _pc(bd.FireServer, bd, ...)
							elseif bd:IsA("RemoteFunction") then
								ok, bf = _pc(bd.InvokeServer, bd, ...)
							else
								ok = _F
							end
							a9.sending = _F
							if not ok and bf then
								a1("Remotes.send:" .. _ts(ba), error, bf)
							end
							return ok
						end
						function a9.sendService(ba, bc, ...)
							a9.refreshServices()
							local bd = a9[ba]
							local bf = bd and bd:FindFirstChild(bc)
							if not bf then
								return _F, nil
							end
							if bf:IsA("RemoteEvent") then
								local ok = _pc(bf.FireServer, bf, ...)
								return ok, nil
							elseif bf:IsA("RemoteFunction") then
								local ok, bg = _pc(bf.InvokeServer, bf, ...)
								return ok, bg
							end
							return _F, nil
						end
						function a9.getGCInput()
							if a9.gcInput and type(a9.gcInput) == "table" then
								if type(_rg(a9.gcInput, "Shoot")) == "table" then
									return a9.gcInput
								end
							end
							local ba = os.clock()
							if ba - a9.gcLookedAt < 1.0 then
								return a9.gcInput
							end
							a9.gcLookedAt = ba
							if type(getgc) ~= "function" then
								return nil
							end
							local ok, bc = _pc(getgc, _T)
							if not ok or type(bc) ~= "table" then
								return nil
							end
							for _, bd in _ip(bc) do
								if type(bd) == "table" then
									local bf = _rg(bd, "Shoot")
									local bg = _rg(bd, "Jump")
									if
										type(bf) == "table"
										and type(bg) == "table"
										and type(_rg(bf, "Fire")) == "function"
									then
										a9.gcInput = bd
										return bd
									end
								end
							end
							return nil
						end
						function a9.wrap(ba, bc)
							local bd = a9.getGCInput()
							if not bd then
								return _F
							end
							local bf = _rg(bd, ba)
							if type(bf) ~= "table" then
								return _F
							end
							local bg = _rg(bf, "Fire")
							if type(bg) ~= "function" then
								return _F
							end
							local bh = a9.wrapped[bf]
							if not bh then
								bh = { actionObj = bf, original = bg, handlers = {} }
								a9.wrapped[bf] = bh
								_rs(bf, "Fire", function(bi, ...)
									local bj = table.pack(...)
									local bk = _F
									for _, fn in _ip(bh.handlers) do
										local ok, bl = _pc(fn, bi, table.unpack(bj, 1, bj.n))
										if ok and bl == _F then
											bk = _T
										end
									end
									if bk then
										return nil
									end
									return bh.original(bi, table.unpack(bj, 1, bj.n))
								end)
							end
							for _, bi in _ip(bh.handlers) do
								if bi == bc then
									return _T
								end
							end
							_tin(bh.handlers, bc)
							return _T
						end
						function a9.unwrapAll()
							for ba, bc in _pr(a9.wrapped) do
								if type(ba) == "table" and type(bc.original) == "function" then
									_pc(rawset, ba, "Fire", bc.original)
								end
								table.clear(bc.handlers)
							end
							table.clear(a9.wrapped)
						end
						function a9.getControlTables()
							if type(getgc) ~= "function" then
								return nil
							end
							local ok, ba = _pc(getgc, _T)
							if not ok or type(ba) ~= "table" then
								return nil
							end
							for _, bc in _ip(ba) do
								if type(bc) == "table" then
									local kb = _rg(bc, "Keyboard")
									local bd = _rg(bc, "Controller")
									if
										type(kb) == "table"
										and type(bd) == "table"
										and _rg(kb, "DribbleDelay") ~= nil
									then
										return bc
									end
								end
							end
							return nil
						end
						function a9.findMovementProxy()
							if a9.proxyPart and _tf(a9.proxyPart) == "Instance" and a9.proxyPart.Parent then
								return a9.proxyPart, a9.proxyVel, a9.proxyState
							end
							if type(getgc) ~= "function" then
								return nil, nil, nil
							end
							local ok, ba = _pc(getgc, _T)
							if not ok or type(ba) ~= "table" then
								return nil, nil, nil
							end
							for i = 1, #ba do
								local bc = ba[i]
								if type(bc) == "table" then
									local bd = _rg(bc, "ProxyCharacter")
									if _tf(bd) == "Instance" and bd:IsA("BasePart") then
										a9.proxyPart = bd
										a9.proxyVel = bd:FindFirstChild("MovementVelocity")
										a9.proxyState = bc
										return bd, a9.proxyVel, bc
									end
								end
							end
							return nil, nil, nil
						end
						function a9.tapKey(ba, bc)
							if not aX then
								return
							end
							_pc(function()
								aX:SendKeyEvent(_T, ba, _F, game)
								if bc and bc > 0 then
									_tkw(bc)
								end
								aX:SendKeyEvent(_F, ba, _F, game)
							end)
						end
						function a9.holdKey(ba, bc)
							if not aX then
								return
							end
							_pc(function()
								aX:SendKeyEvent(bc == _T, ba, _F, game)
							end)
						end
						function a9.dribble(ba, bc, bd)
							local bf = a4.Court
							local me = bf and bf.me()
							local bg = _F
							if bc ~= _F and me then
								bg = me:GetAttribute("Sprinting") == _T
							end
							local bh = bd or (bf and bf.moveDirection()) or _V3.zero
							a9.sentKey = ba
							local bi = a9.send("Dribble", ba, bg, bh)
							if not bi and ba then
								local kc = Enum.KeyCode[ba]
								if kc then
									a9.tapKey(kc, 0.03)
								end
							end
							return bi
						end
						function a9.shoot(ba)
							a9.pressedAt = os.clock()
							if type(ba) == "table" then
								return a9.send("Shoot", ba)
							end
							return a9.send("Shoot", { Shoot = _T, Input = "E" })
						end
						function a9.releaseShoot()
							return a9.send("Shoot", { Shoot = _F })
						end
						function a9.jump(ba)
							if ba == _F then
								a9.holdKey(Enum.KeyCode.Space, _F)
								return a9.send("Jump", _F)
							end
							local bc = a9.send("Jump", _T)
							if not bc then
								a9.tapKey(Enum.KeyCode.Space, 0.05)
							end
							return bc
						end
						function a9.pass(ba, bc)
							return a9.send("Pass", { Player = ba, PassType = bc or 1 })
						end
						function a9.steal()
							local ba = a9.send("Steal")
							if not ba then
								a9.tapKey(Enum.KeyCode.F, 0.04)
							end
							return ba
						end
						function a9.holdG(ba)
							local ok = a9.send("HoldG", { HoldingG = ba == _T })
							a9.holdKey(Enum.KeyCode.G, ba == _T)
							return ok
						end
						function a9.sprint(ba)
							return a9.send("Sprint", ba == _T)
						end
						a8:Give(function()
							a9.unwrapAll()
						end)
					end
					a4.Court = a4.Court or {}
					a4.Contest = a4.Contest or {}
					do
						local a9 = a4.Court
						local a_ = a4.Contest
						local ba = {
							Ankles = _T,
							Stealing = _T,
							Blocking = _T,
							Pushing = _T,
							BumpingFail = _T,
							Screened = _T,
							Diving = _T,
							BlowbyPush = _T,
						}
						local bc = { [""] = _T, Dribbling = _T, Moving = _T, TripleThreat = _T }
						local bd = {}
						local bf = -10
						local bg = {}
						local bh = -10
						local function bi(v)
							if _tf(v) ~= "Vector3" then
								return _V3.zero
							end
							return _vn(v.X, 0, v.Z)
						end
						a9.flat = bi
						function a9.charactersFolder()
							return aY and aY:FindFirstChild("Characters") or nil
						end
						function a9.me()
							if not aZ then
								return nil
							end
							local bj = aZ.Character
							if bj and bj.Parent then
								return bj
							end
							local bk = a9.charactersFolder()
							if bk then
								return bk:FindFirstChild(aZ.Name)
							end
							return nil
						end
						function a9.characters()
							local bj = a9.charactersFolder()
							if bj then
								return bj:GetChildren()
							end
							local bk = {}
							if aS then
								for _, bl in _ip(aS:GetPlayers()) do
									if bl.Character then
										_tin(bk, bl.Character)
									end
								end
							end
							return bk
						end
						function a9.root(bj)
							if _tf(bj) ~= "Instance" then
								return nil
							end
							return bj:FindFirstChild("HumanoidRootPart") or (bj:IsA("Model") and bj.PrimaryPart) or nil
						end
						function a9.humanoid(bj)
							if _tf(bj) ~= "Instance" then
								return nil
							end
							return bj:FindFirstChildOfClass("Humanoid")
						end
						function a9.proxy()
							local bj, bk, bl = a4.Remotes.findMovementProxy()
							return bj, bk, bl
						end
						function a9.action(bj)
							if _tf(bj) ~= "Instance" then
								return ""
							end
							local bk = bj:GetAttribute("Action")
							if type(bk) == "string" then
								return bk
							end
							return ""
						end
						function a9.isDeadAction(bj)
							return ba[bj] == _T
						end
						function a9.canStartDribble(bj)
							return bc[bj or ""] == _T
						end
						function a9.hasBall(bj)
							bj = bj or a9.me()
							if _tf(bj) ~= "Instance" then
								return _F
							end
							if bj:GetAttribute("HasBall") == _T or bj:GetAttribute("Ball") == _T then
								return _T
							end
							local bk = bj:FindFirstChild("Attributes")
							if bk and bk:FindFirstChild("Basketball") ~= nil then
								return _T
							end
							return bj:FindFirstChild("BallHandle") ~= nil or bj:FindFirstChild("Basketball") ~= nil
						end
						function a9.hand(bj)
							bj = bj or a9.me()
							if _tf(bj) == "Instance" then
								local h = bj:GetAttribute("Hand")
								if h == "L" or h == "R" then
									return h
								end
							end
							return "R"
						end
						function a9.stamina(bj)
							bj = bj or a9.me()
							if _tf(bj) == "Instance" then
								local st = _tn(bj:GetAttribute("Stamina"))
								if st then
									return st
								end
							end
							return 100
						end
						function a9.isSprinting(bj)
							bj = bj or a9.me()
							if _tf(bj) ~= "Instance" then
								return _F
							end
							return bj:GetAttribute("Sprinting") == _T
						end
						function a9.isAI(bj)
							if _tf(bj) ~= "Instance" then
								return _F
							end
							if bj.Name == "InvisCharacter" then
								return _F
							end
							if
								bj:GetAttribute("NPCID") ~= nil
								or bj:GetAttribute("npcId") ~= nil
								or bj:GetAttribute("NpcName") ~= nil
							then
								return _T
							end
							return aS and aS:FindFirstChild(bj.Name) == nil
						end
						function a9.guarding(bj)
							if _tf(bj) ~= "Instance" then
								return _F
							end
							if bj:GetAttribute("HoldingG") == _T then
								return _T
							end
							return a9.isAI(bj)
						end
						function a9.sameTeam(a, b)
							if _tf(a) ~= "Instance" or _tf(b) ~= "Instance" then
								return _F
							end
							local tA = a:GetAttribute("TeamIndex") or a:GetAttribute("Team")
							local tB = b:GetAttribute("TeamIndex") or b:GetAttribute("Team")
							if tA and tB and tA ~= 0 and tA ~= "0" then
								return tA == tB
							end
							if aS then
								local pA = aS:FindFirstChild(a.Name)
								local pB = aS:FindFirstChild(b.Name)
								if pA and pB and pA.Team ~= nil and pB.Team ~= nil then
									return pA.Team == pB.Team
								end
							end
							return _F
						end
						function a9.hoops()
							local bj = os.clock()
							if #bd > 0 and (bj - bf) < 5 then
								return bd
							end
							bf = bj
							local bk = {}
							local bl = aY and aY:FindFirstChild("Hoops")
							if bl then
								for _, bm in _ip(bl:GetChildren()) do
									if bm:IsA("Model") then
										local bn = bm:FindFirstChild("Goal", _T)
										if bn and bn:IsA("BasePart") then
											_tin(bk, bn.Position)
										else
											local cf = bm:GetBoundingBox()
											_tin(bk, cf.Position)
										end
									elseif bm:IsA("BasePart") then
										_tin(bk, bm.Position)
									end
								end
							end
							if #bk == 0 and aY then
								for _, bm in _ip(aY:GetDescendants()) do
									if
										(bm:IsA("BasePart") or bm:IsA("Model"))
										and (bm.Name == "Hoop" or bm.Name == "Rim" or bm.Name == "Goal")
									then
										local bn = bm:IsA("Model") and bm:GetPivot().Position or bm.Position
										_tin(bk, bn)
									end
								end
							end
							bd = bk
							return bd
						end
						function a9.nearestHoop(bj, bk)
							if _tf(bj) ~= "Vector3" then
								local r = a9.root(a9.me())
								if not r then
									return nil, 999
								end
								bj = r.Position
							end
							local bl = nil
							local bm = 999
							for _, bn in _ip(a9.hoops()) do
								local d
								if bk then
									d = _vn(bj.X - bn.X, 0, bj.Z - bn.Z).Magnitude
								else
									d = (bj - bn).Magnitude
								end
								if d < bm then
									bm = d
									bl = bn
								end
							end
							return bl, bm
						end
						function a9.hoopDist(bj)
							local _, d = a9.nearestHoop(bj, _T)
							return d
						end
						function a9.inBox(bj, bk, bl)
							if type(bj) ~= "table" or _tf(bk) ~= "Vector3" then
								return _F
							end
							bl = bl or 0
							return bk.X >= (bj.minX - bl)
								and bk.X <= (bj.maxX + bl)
								and bk.Z >= (bj.minZ - bl)
								and bk.Z <= (bj.maxZ + bl)
						end
						local function bj(bk)
							if _tf(bk) ~= "Instance" then
								return { box = nil }
							end
							local bl, bm = math.huge, math.huge
							local bn, bo = -math.huge, -math.huge
							local bp = _F
							local bq = {}
							local br = {}
							for _, bs in _ip(bk:GetDescendants()) do
								if bs:IsA("BasePart") then
									bp = _T
									local p = bs.Position
									local s = bs.Size * 0.5
									bl = _mn(bl, p.X - s.X)
									bn = _mx(bn, p.X + s.X)
									bm = _mn(bm, p.Z - s.Z)
									bo = _mx(bo, p.Z + s.Z)
									if bs.Name == "Rim" or bs.Name == "Goal" or bs.Name == "Hoop" then
										_tin(br, { rim = bs.Position })
									end
								elseif bs.Name == "Attributes" and bs.Parent then
									_tin(bq, bs.Parent)
								end
							end
							if #bq == 0 then
								_tin(bq, bk)
							end
							if not bp then
								return { box = nil }
							end
							return { model = bk, refs = bq, halves = br, box = { minX = bl, maxX = bn, minZ = bm, maxZ = bo } }
						end
						function a9.courts()
							local bk = os.clock()
							if #bg > 0 and (bk - bh) < 4 then
								return bg
							end
							if (bk - bh) < 1 then
								return bg
							end
							bh = bk
							local bl = aY and aY:FindFirstChild("Map")
							local bm = bl and bl:FindFirstChild("Courts")
							local bn = {}
							if bm then
								for _, bo in _ip(bm:GetChildren()) do
									local ok, bp = _pc(bj, bo)
									if ok and type(bp) == "table" and bp.box then
										_tin(bn, bp)
									end
								end
							end
							bg = bn
							return bg
						end
						function a9.myCourt()
							local me = a9.me()
							local bk = a9.courts()
							if me then
								for _, c in _ip(bk) do
									for _, bl in _ip(c.refs) do
										local bm = bl:FindFirstChild("Attributes")
										local bn = bm and bm:FindFirstChild("Players")
										if bn then
											for bo = 1, 10 do
												local bp = bn:FindFirstChild("Player" .. bo)
													or bn:FindFirstChild("Slot" .. bo)
												if bp and bp:FindFirstChild(me.Name) then
													return c, bl, bo
												end
											end
										end
									end
								end
							end
							local bl = a9.root(me)
							if bl then
								for _, c in _ip(bk) do
									if a9.inBox(c.box, bl.Position, 6) then
										return c, c.refs[1], nil
									end
								end
							end
							return nil, nil, nil
						end
						function a9.warmup()
							local _, bk = a9.myCourt()
							if bk and bk:GetAttribute("StartedGame") ~= _T then
								return _T
							end
							for _, ch in _ip(a9.courtCharacters()) do
								if ch:GetAttribute("Action") == "TipOff" then
									return _T
								end
							end
							return _F
						end
						function a9.inVoid(bk)
							local r = a9.root(bk or a9.me())
							if not r then
								return _F
							end
							local bl = a9.courts()
							if #bl == 0 then
								return r.Position.Y < -200
							end
							for _, c in _ip(bl) do
								for _, bm in _pr(c.halves or {}) do
									if bm.rim and (bm.rim.Y - 16) < r.Position.Y then
										return _F
									end
								end
							end
							return r.Position.Y < -25
						end
						function a9.courtCharacters()
							local bk = a9.myCourt()
							local bl = a9.characters()
							if not bk or not bk.box then
								return bl
							end
							local bm = {}
							for _, ch in _ip(bl) do
								local r = a9.root(ch)
								if r and a9.inBox(bk.box, r.Position, 8) then
									_tin(bm, ch)
								end
							end
							if #bm == 0 then
								return bl
							end
							return bm
						end
						function a9.courtBalls()
							local bk = aY and aY:FindFirstChild("Basketballs")
							local bl = bk and bk:GetChildren() or {}
							if #bl == 0 and aY then
								for _, bm in _ip(aY:GetDescendants()) do
									if bm:IsA("BasePart") and (bm.Name == "Basketball" or bm.Name == "Ball") then
										_tin(bl, bm)
									end
								end
							end
							local bm, bn = a9.myCourt()
							if not bm then
								return bl
							end
							if bn then
								local bo = bn:FindFirstChild("Attributes")
								local bp = bo and bo:FindFirstChild("Basketball")
								if bp and bp:IsA("ObjectValue") and bp.Value then
									return { bp.Value }
								end
							end
							local bo = {}
							for _, b in _ip(bl) do
								if b:IsA("BasePart") and a9.inBox(bm.box, b.Position, 6) then
									_tin(bo, b)
								end
							end
							return #bo > 0 and bo or bl
						end
						function a9.ballOf(bk)
							if _tf(bk) ~= "Instance" then
								return nil
							end
							local bl = bk:FindFirstChild("Attributes")
							local bm = bl and bl:FindFirstChild("Basketball")
							if bm and bm:IsA("ObjectValue") and bm.Value then
								return bm.Value
							end
							local bn = bk:FindFirstChild("Basketball") or bk:FindFirstChild("BallHandle")
							if bn and bn:IsA("BasePart") then
								return bn
							end
							return nil
						end
						function a9.serverVelocity(bk)
							bk = bk or a9.me()
							if _tf(bk) == "Instance" then
								local sv = bk:GetAttribute("ServerVelocity")
								if _tf(sv) == "Vector3" then
									return sv
								end
							end
							local bl = a9.proxy()
							if bl then
								return bl.AssemblyLinearVelocity
							end
							local r = a9.root(bk)
							return r and r.AssemblyLinearVelocity or _V3.zero
						end
						function a9.ballSpeed(bk)
							local v = a9.serverVelocity(bk)
							return _vn(v.X, 0, v.Z).Magnitude
						end
						function a9.moveDirection()
							local _, _, bk = a9.proxy()
							if type(bk) == "table" then
								local bl = _rg(bk, "Movement")
								if type(bl) == "table" then
									local bm = _rg(bl, "lastMoveDirection")
									if _tf(bm) == "Vector3" then
										return bm
									end
								end
							end
							local bl = a9.humanoid(a9.me())
							if bl and bl.MoveDirection.Magnitude > 0.01 then
								return bl.MoveDirection
							end
							return _V3.zero
						end
						function a9.build()
							local me = a9.me()
							local bk = {}
							if _tf(me) == "Instance" then
								for _, bl in _ip({
									"PassAccuracy",
									"BallHandle",
									"SpeedWithBall",
									"Steal",
									"PerimeterD",
									"InteriorD",
									"Block",
									"Speed",
									"Acceleration",
									"LateralSpeed",
									"Vertical",
								}) do
									local bm = _tn(me:GetAttribute(bl))
									if bm then
										bk[bl] = bm
									end
								end
							end
							return bk
						end
						function a9.lineClear(bk, bl, bm, bn)
							local bo = bl - bk
							local bp = bo.Magnitude
							if bp < 0.5 then
								return _T
							end
							local bq = bo / bp
							local br = bn or 4
							for _, f in _ip(bm or {}) do
								local bs = _tf(f) == "table" and f.pos
									or (_tf(f) == "Instance" and (a9.root(f) and a9.root(f).Position))
								if bs then
									local bt = bs - bk
									local bu = bt:Dot(bq)
									if bu > 0 and bu < bp then
										if (bt - bq * bu).Magnitude < br then
											return _F
										end
									end
								end
							end
							return _T
						end
						local bk = { 0, 2, 4, 6, 8, 11, 14 }
						local bl = {}
						local bm = { 100, 70, 70, 35, 15, 5, 0 }
						for i, bn in _ip(bm) do
							bl[i] = { mean = bn, n = 0 }
						end
						local bn = { ai = { mean = 3.2, n = 0 }, human = { mean = 2.6, n = 0 } }
						local function bo()
							local bp = a4.readJsonFile("KatalystHub/PracticalBasketball/contest_v3.json")
							if type(bp) == "table" then
								for bq, br in _ip(bp) do
									if bl[bq] and type(br) == "table" and _tn(br.mean) then
										bl[bq].mean = _tn(br.mean)
										bl[bq].n = _tn(br.n) or 0
									end
								end
							end
							local bq = a4.readJsonFile("KatalystHub/PracticalBasketball/closeout_v1.json")
							if type(bq) == "table" then
								for br, bs in _pr(bn) do
									local bt = bq[br]
									if type(bt) == "table" and _tn(bt.mean) then
										bs.mean = _tn(bt.mean)
										bs.n = _tn(bt.n) or 0
									end
								end
							end
						end
						_pc(bo)
						local function bp()
							local bq = {}
							for br, bs in _ip(bl) do
								bq[br] = { mean = _mf(bs.mean * 10 + 0.5) / 10, n = bs.n }
							end
							a4.writeJsonFile("KatalystHub/PracticalBasketball/contest_v3.json", bq)
						end
						local function bq()
							local br = {}
							for bs, bt in _pr(bn) do
								br[bs] = { mean = _mf(bt.mean * 100 + 0.5) / 100, n = bt.n }
							end
							a4.writeJsonFile("KatalystHub/PracticalBasketball/closeout_v1.json", br)
						end
						function a_.closest(br, bs, bt)
							local bu = a9.root(br)
							if not bu or _tf(bs) ~= "Vector3" then
								return nil, nil
							end
							local bv = bi(bu.Position)
							local bw = bi(bs) - bv
							if bw.Magnitude < 0.5 then
								return nil, nil
							end
							local bx = bw.Unit
							local by = nil
							local bz = nil
							for _, bA in _ip(bt or {}) do
								if a9.guarding(bA) then
									local bB = a9.root(bA)
									if bB then
										local bC = bi(bB.Position) - bv
										local d = bC.Magnitude
										if d > 0.1 and d <= 14 then
											local bD = (d <= 6) or (bC.Unit:Dot(bx) >= 0.3)
											if bD then
												if not by or d < by then
													by = d
													bz = bA
												end
											end
										end
									end
								end
							end
							return by, bz
						end
						function a_.percent(br)
							if type(br) ~= "number" then
								return 0
							end
							local bs = nil
							local bt = nil
							for i, d in _ip(bk) do
								local bu = bl[i] and bl[i].mean or 0
								if br <= d then
									if bs then
										return _mc(_mf(bt + (bu - bt) * (br - bs) / (d - bs) + 0.5), 0, 100)
									end
									return _mc(_mf(bu + 0.5), 0, 100)
								end
								bs = d
								bt = bu
							end
							return 0
						end
						function a_.reach(br)
							return (br and bn.ai.mean or bn.human.mean)
						end
						function a_.learnClose(br, bs, bt)
							if type(bs) ~= "number" or type(bt) ~= "number" then
								return
							end
							if bs < 4.5 or bs > 16 then
								return
							end
							local bu = br and bn.ai or bn.human
							local bv = _mx(0, bs - bt)
							local bw = (bv > bu.mean) and 3 or 12
							bu.mean = _mc(bu.mean + (bv - bu.mean) / bw, 1, 10)
							bu.n = bu.n + 1
							_pc(bq)
						end
						function a_.learn(br, bs)
							if type(br) ~= "number" or type(bs) ~= "number" or br > 12 then
								return
							end
							local bt = 1
							local bu = math.huge
							for i, d in _ip(bk) do
								local df = _ma(br - d)
								if df < bu then
									bu = df
									bt = i
								end
							end
							local bv = bl[bt]
							if bv then
								bv.mean = bv.mean + (bs - bv.mean) * (1 / (_mn(bv.n, 20) + 3))
								bv.n = bv.n + 1
								_pc(bp)
							end
						end
						function a_.current(br)
							br = br or a9.me()
							local r = a9.root(br)
							if not r then
								return 0, nil
							end
							local bs = a9.nearestHoop(r.Position, _T)
							if not bs then
								return 0, nil
							end
							local bt = {}
							for _, bu in _ip(a9.characters()) do
								if
									bu ~= br
									and bu.Name ~= "InvisCharacter"
									and a9.guarding(bu)
									and not a9.sameTeam(bu, br)
								then
									_tin(bt, bu)
								end
							end
							local bu, bv = a_.closest(br, bs, bt)
							return a_.percent(bu), bv, bu
						end
						local br =
							{ _cr(85, 255, 127), _cr(187, 255, 0), _cr(255, 251, 0), _cr(255, 153, 0), _cr(255, 0, 0) }
						function a_.color(bs)
							local t = _mc((_tn(bs) or 0) / 100, 0, 1)
							local bt = t * (#br - 1) + 1
							local i0 = _mc(_mf(bt), 1, #br - 1)
							local bu = bt - i0
							return br[i0]:Lerp(br[i0 + 1], bu)
						end
					end
					a4.Stick = a4.Stick or {}
					do
						local a9 = a4.Stick
						local a_ = a4.Court
						local ba = a4.Remotes
						local bc = {}
						local bd = {}
						local bf = _F
						local bg = _F
						local bh = {}
						for i = 1, 8 do
							local gt = Enum.UserInputType["Gamepad" .. i]
							if gt then
								bh[gt] = _T
							end
						end
						function a9.install()
							bg = _T
							return _T
						end
						function a9.add(bi, bj, fn)
							for _, d in _ip(bc) do
								if d.name == bi then
									d.priority = bj or 10
									d.fn = fn
									table.sort(bc, function(a, b)
										return a.priority > b.priority
									end)
									return
								end
							end
							_tin(bc, { name = bi, priority = bj or 10, fn = fn })
							table.sort(bc, function(a, b)
								return a.priority > b.priority
							end)
						end
						function a9.remove(bi)
							for i = #bc, 1, -1 do
								if bc[i].name == bi then
									_trm(bc, i)
								end
							end
							if #bc == 0 then
								local bj = a_.humanoid(a_.me())
								if bj then
									_pc(bj.Move, bj, _V3.zero, _F)
								end
							end
						end
						function a9.wantSprint(bi, bj)
							if bj then
								bd[bi] = _T
							else
								bd[bi] = nil
							end
							local bk = next(bd) ~= nil
							if bk ~= bf then
								bf = bk
								ba.sprint(bk)
								ba.holdKey(Enum.KeyCode.LeftShift, bk)
							end
						end
						function a9.yours(bi)
							if _tf(bi) ~= "Vector3" then
								return _F
							end
							local bj = aV and aV:GetLastInputType()
							local bk = (bj and bh[bj]) and 0.45 or 0.1
							return bi.Magnitude > bk
						end
						function a9.fromWorld(bi)
							if _tf(bi) ~= "Vector3" then
								return _V3.zero
							end
							local bj = a_.flat(bi)
							if bj.Magnitude < 0.01 then
								return _V3.zero
							end
							return bj.Unit
						end
						function a9.step()
							if not bg or #bc == 0 then
								return
							end
							local bi = a_.humanoid(a_.me())
							if not bi then
								return
							end
							local bj = a_.moveDirection()
							local bk = nil
							for _, d in _ip(bc) do
								if type(d.fn) == "function" then
									local ok, bl = _pc(d.fn, bj)
									if ok and _tf(bl) == "Vector3" then
										bk = bl
										break
									end
								end
							end
							if bk then
								if bk.Magnitude < 0.05 then
									_pc(bi.Move, bi, _V3.zero, _F)
								else
									_pc(bi.Move, bi, bk, _F)
								end
							end
						end
						function a9.restore()
							table.clear(bc)
							table.clear(bd)
							if bf then
								bf = _F
								ba.sprint(_F)
								ba.holdKey(Enum.KeyCode.LeftShift, _F)
							end
							local bi = a_.humanoid(a_.me())
							if bi then
								_pc(bi.Move, bi, _V3.zero, _F)
							end
						end
						a8:Give(function()
							a9.restore()
						end)
					end
					do
						local a9 = a4.Remotes
						local a_ = a4.Court
						local ba = a4.Contest
						local bc = a4.Stick
						local bd = a4.Maid
						local bf = {
							seqRunning = _F,
							chainCount = 0,
							chainResetAt = 0,
							lastDribbleTime = 0,
							lastPackageTime = 0,
							lastAnkleTime = 0,
							lastGlideTime = 0,
							eatUntil = 0,
							pendingSpaceHesi = _F,
							savedDribbleDelay = nil,
							spaceHookInstalled = _F,
							ankleBookPath = "ankle_book_v1.json",
						}
						a4.Dribble = bf
						local bg = {
							["Hesitation"] = {
								name = "Hesitation",
								R = "C",
								L = "Z",
								side = "hand",
								sprint = _F,
								duration = 0.28,
								window = 0.14,
								ankleBias = 1.0,
							},
							["Crossover"] = {
								name = "Crossover",
								R = "Z",
								L = "C",
								side = "other",
								sprint = _F,
								duration = 0.24,
								window = 0.12,
								ankleBias = 1.25,
							},
							["Between The Legs"] = {
								name = "Between The Legs",
								R = "Z",
								L = "C",
								side = "other",
								sprint = _T,
								duration = 0.28,
								window = 0.14,
								ankleBias = 1.2,
							},
							["Behind The Back"] = {
								name = "Behind The Back",
								R = "X",
								L = "X",
								side = "other",
								sprint = _F,
								duration = 0.26,
								window = 0.14,
								ankleBias = 1.35,
							},
							["Spin"] = {
								name = "Spin",
								R = "V",
								L = "V",
								side = "hand",
								sprint = _F,
								duration = 0.34,
								window = 0.18,
								ankleBias = 1.15,
							},
							["Half Spin"] = {
								name = "Half Spin",
								R = "V",
								L = "V",
								side = "left",
								sprint = _F,
								duration = 0.32,
								window = 0.17,
								ankleBias = 1.1,
							},
						}
						bf.MOVE_DB = bg
						local bh = {
							["Spin Gather"] = {
								name = "Spin Gather",
								key = "V",
								double = _T,
								sprint = _F,
								step = "ahead",
								duration = 0.42,
							},
							["Euro Step"] = { name = "Euro Step", key = "V", double = _T, sprint = _T, step = "ahead", duration = 0.44 },
							["Hop Step"] = { name = "Hop Step", key = "X", double = _F, sprint = _F, step = "ahead", duration = 0.38 },
							["Hop Step-Back"] = {
								name = "Hop Step-Back",
								key = "X",
								double = _F,
								sprint = _F,
								step = "back",
								duration = 0.40,
							},
							["Side Step Right"] = {
								name = "Side Step Right",
								key = "C",
								double = _F,
								sprint = _F,
								step = "right",
								duration = 0.36,
							},
							["Side Step Left"] = {
								name = "Side Step Left",
								key = "Z",
								double = _F,
								sprint = _F,
								step = "left",
								duration = 0.36,
							},
						}
						bf.GATHER_DB = bh
						local function bi(bj, bk)
							local bl = _vn(0, 0, -1)
							if bj and bk then
								local bm = a_.flat(bk - bj.Position)
								if bm.Magnitude > 0.25 then
									bl = bm.Unit
								elseif bj.CFrame then
									local bn = a_.flat(bj.CFrame.LookVector)
									if bn.Magnitude > 0.1 then
										bl = bn.Unit
									end
								end
							elseif bj and bj.CFrame then
								local bm = a_.flat(bj.CFrame.LookVector)
								if bm.Magnitude > 0.1 then
									bl = bm.Unit
								end
							end
							local bm = _vn(-bl.Z, 0, bl.X)
							if bm.Magnitude > 0.01 then
								bm = bm.Unit
							else
								bm = _vn(1, 0, 0)
							end
							return bl, bm
						end
						function bf.resolveKey(bj, bk)
							local bl = bg[bj]
							if not bl then
								return nil, nil
							end
							local me = a_.me()
							local bm = bk or a_.hand(me) or "R"
							local bn = (bm == "L") and bl.L or bl.R
							return bn, bl, bm
						end
						function bf.resolveMoveDirection(bj, bk, bl, bm)
							local bn, bo = bi(bk, bl)
							local bp = bn
							if bj == "hand" then
								bp = (bm == "L") and -bo or bo
							elseif bj == "other" then
								bp = (bm == "L") and bo or -bo
							elseif bj == "left" then
								bp = -bo
							elseif bj == "right" then
								bp = bo
							elseif bj == "back" then
								bp = -bn
							elseif bj == "ahead" then
								bp = bn
							elseif bj == "none" then
								bp = _V3.zero
							end
							if bp.Magnitude > 0.01 then
								return bp.Unit
							end
							return _V3.zero
						end
						function bf.fireMove(bj, bk)
							bk = bk or {}
							local bl, bm, bn = bf.resolveKey(bj, bk.hand)
							if not bm or not bl then
								return _F, 0
							end
							local me = a_.me()
							local bo = a_.root(me)
							local bp = a_.nearestHoop(bo and bo.Position or nil, _F)
							local bq = bk.sprint
							if bq == nil then
								bq = bm.sprint
							end
							local br = bk.dir
							if not br and bo then
								br = bf.resolveMoveDirection(bk.side or bm.side, bo, bp, bn)
							end
							bf.lastDribbleTime = os.clock()
							if br and br.Magnitude > 0.05 then
								bc.yours(br)
							end
							a9.dribble(bl, bq, br)
							return _T, bm.duration or 0.28
						end
						function bf.fireGather(bj, bk)
							bk = bk or {}
							local bl = bh[bj]
							if not bl then
								return _F, 0
							end
							local me = a_.me()
							local bm = a_.root(me)
							local bn = a_.nearestHoop(bm and bm.Position or nil, _F)
							local bo = a_.hand(me) or "R"
							local bp = bf.resolveMoveDirection(bl.step or "ahead", bm, bn, bo)
							local function bq(br)
								local kc = Enum.KeyCode[br]
								if kc then
									a9.tapKey(kc, 0.045)
								end
							end
							if bp.Magnitude > 0.05 then
								bc.yours(bp)
							end
							if bl.sprint then
								a9.sprint(_T)
							end
							bq(bl.key)
							if bl.double then
								_tkd(0.065, function()
									bq(bl.key)
									if bl.sprint then
										_tkd(0.18, function()
											a9.sprint(_F)
										end)
									end
								end)
							elseif bl.sprint then
								_tkd(0.18, function()
									a9.sprint(_F)
								end)
							end
							bf.lastDribbleTime = os.clock()
							return _T, bl.duration or 0.38
						end
						local bj = { "Keyboard", "Controller", "Mobile" }
						local function bk()
							if bf.savedDribbleDelay then
								return bf.savedDribbleDelay
							end
							local bl = a9.getControlTables()
							if type(bl) ~= "table" then
								return nil
							end
							local bm = {}
							local bn = _F
							for _, bo in _ip(bj) do
								local bp = bl[bo]
								if type(bp) == "table" and type(bp.DribbleDelay) == "number" then
									bm[bo] = bp.DribbleDelay
									bn = _T
								end
							end
							if bn then
								bf.savedDribbleDelay = bm
							end
							return bf.savedDribbleDelay
						end
						local function bl()
							if not a2("DribbleSpeedOn", _F) then
								return 1
							end
							local bm = _tn(a2("DribbleSpeedMult", 1.3)) or 1.3
							bm = _mc(bm, 1.0, 2.5)
							if a2("DribbleSpeedChain", _F) then
								local bn = os.clock()
								if bn <= bf.chainResetAt and bf.chainCount > 0 then
									local bo = _mn(bf.chainCount * 0.08, 0.45)
									bm = _mc(bm + bo, 1.0, 2.8)
								end
							end
							return bm
						end
						function bf.applyDribbleDelay(bm)
							local bn = bk()
							if not bn then
								return
							end
							local bo = a9.getControlTables()
							if type(bo) ~= "table" then
								return
							end
							local bp = bm and 1 or bl()
							for _, bq in _ip(bj) do
								local br = bo[bq]
								local bs = bn[bq]
								if type(br) == "table" and type(bs) == "number" then
									if bm or bp <= 1.001 then
										br.DribbleDelay = bs
									else
										br.DribbleDelay = _mx(0.03, bs / bp)
									end
								end
							end
						end
						function bf.trackLastDribblePackage()
							local me = a_.me()
							if not me then
								return
							end
							local bm, bn = _pc(function()
								return me:GetAttribute("LastDribblePackage")
							end)
							if bm and bn ~= nil then
								local bo = os.clock()
								if bf.lastPkgValue ~= bn then
									bf.lastPkgValue = bn
									bf.lastPackageTime = bo
									if bo <= bf.chainResetAt then
										bf.chainCount = _mn(bf.chainCount + 1, 8)
									else
										bf.chainCount = 1
									end
									bf.chainResetAt = bo + 1.15
								end
							end
							if os.clock() > bf.chainResetAt then
								bf.chainCount = 0
							end
						end
						local bm =
							{ Dribble = _T, Dribbling = _T, Cross = _T, Hesi = _T, Spin = _T, BehindBack = _T, BetweenLegs = _T }
						local bn =
							{ Gather = _T, Gathering = _T, SpinGather = _T, Euro = _T, HopStep = _T, LayupGather = _T }
						local function bo(bp, bq, br)
							if type(bp) ~= "string" or bp == "" then
								return _F
							end
							if bq[bp] then
								return _T
							end
							local bs = _slw(bp)
							for _, kw in _ip(br) do
								if _sfi(bs, kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bf.stepGlide()
							local bp = a2("DribbleGlide", _F)
							local bq = a2("GatherGlide", _F)
							if not bp and not bq then
								return
							end
							local me = a_.me()
							if not me or not a_.hasBall(me) then
								return
							end
							local br = a_.root(me)
							local bs = a_.humanoid(me)
							if not br or not bs then
								return
							end
							local bt = a_.action(me) or ""
							local bu = bo(bt, bn, { "gather", "euro", "hop", "stepback" })
							local bv = not bu and bo(
									bt,
									bm,
									{ "dribble", "cross", "hesi", "spin", "behind", "between" }
								)
							local bw = nil
							if bq and bu then
								bw = _tn(a2("GatherGlideSpeed", 30)) or 30
							elseif bp and bv then
								bw = _tn(a2("GlideSpeed", 28)) or 28
							end
							if not bw or bw <= 0 then
								return
							end
							local bx = a_.flat(bs.MoveDirection)
							if bx.Magnitude < 0.08 then
								bx = a_.flat(a_.moveDirection())
							end
							if bx.Magnitude < 0.08 then
								return
							end
							bx = bx.Unit
							local by = br.AssemblyLinearVelocity
							local bz = _mc(bw, 16, 48)
							local bA = bx.X * bz
							local bB = bx.Z * bz
							local bC = bu and 0.42 or 0.32
							local bD = by.X + (bA - by.X) * bC
							local bE = by.Z + (bB - by.Z) * bC
							br.AssemblyLinearVelocity = _vn(bD, by.Y, bE)
							bf.lastGlideTime = os.clock()
						end
						local bp = { "XC", "Z", "C", "VC" }
						local bq = { counts = {}, success = {}, lastUpdated = 0 }
						local br = a4.readJsonFile(bf.ankleBookPath) or bq
						if type(br.counts) ~= "table" then
							br.counts = {}
						end
						if type(br.success) ~= "table" then
							br.success = {}
						end
						local function bs()
							br.lastUpdated = os.time()
							a4.writeJsonFile(bf.ankleBookPath, br)
						end
						local function bt(bu)
							if bu and bu ~= "Adaptive" then
								for _, bv in _ip(bp) do
									if bv == bu then
										return bv
									end
								end
							end
							local bv = bp[1]
							local bw = -1
							for _, bx in _ip(bp) do
								local by = _tn(br.counts[bx]) or 0
								local bz = _tn(br.success[bx]) or 0
								local bA = (bz + 1) / (by + 2)
								if bA > bw then
									bw = bA
									bv = bx
								end
							end
							return bv
						end
						local function bu(bv, bw, bx)
							local by = a_.hand(a_.me()) or "R"
							local bz = _V3.zero
							if bw and bx then
								local bA = a_.flat(bx.Position - bw.Position)
								if bA.Magnitude > 0.1 then
									bz = bA.Unit
								end
							end
							if bv == "XC" then
								bf.fireMove("Behind The Back", { hand = by, dir = bz })
								_tkd(0.14, function()
									bf.fireMove("Crossover", { hand = by })
								end)
							elseif bv == "VC" then
								bf.fireMove("Spin", { hand = by })
								_tkd(0.18, function()
									bf.fireMove("Crossover", { hand = by })
								end)
							elseif bv == "Z" then
								bf.fireMove("Hesitation", { hand = "L", dir = bz })
							else
								bf.fireMove("Crossover", { hand = "R", dir = bz })
							end
						end
						local function bv(bw, bx, by, bz)
							local bA = a_.courtCharacters()
							local bB = a_.nearestHoop(bx.Position, _F)
							local bC = bB and a_.flat(bB - bx.Position) or a_.flat(bx.CFrame.LookVector)
							if bC.Magnitude > 0.05 then
								bC = bC.Unit
							else
								bC = _vn(0, 0, -1)
							end
							local bD, bE, bF = nil, nil, math.huge
							for _, bG in _ip(bA) do
								if bG ~= bw and not a_.sameTeam(bw, bG) then
									local bH = a_.root(bG)
									if bH then
										local bI = a_.flat(bH.Position - bx.Position)
										local bJ = bI.Magnitude
										if bJ <= by and bJ < bF then
											local bK = _T
											if bz and bJ > 0.5 then
												local bL = bI.Unit:Dot(bC)
												if bL < -0.15 then
													bK = _F
												end
											end
											if bK then
												bD = bG
												bE = bH
												bF = bJ
											end
										end
									end
								end
							end
							return bD, bE, bF
						end
						function bf.stepAutoAnkle()
							if not a2("AutoAnkle", _F) then
								return
							end
							if bf.seqRunning then
								return
							end
							local me = a_.me()
							if not me or not a_.hasBall(me) then
								return
							end
							local bw = a_.action(me)
							if not a_.canStartDribble(bw) then
								return
							end
							if a2("AnkleRequireSprint", _F) and not a_.isSprinting(me) then
								return
							end
							local bx = os.clock()
							local cd = _tn(a2("AnkleCooldown", 0.55)) or 0.55
							if (bx - bf.lastAnkleTime) < cd then
								return
							end
							local by = a_.root(me)
							if not by then
								return
							end
							local bz = _tn(a2("AnkleRange", 8)) or 8
							local bA = a2("AnkleCheckCone", _T)
							local bB, bC = bv(me, by, bz, bA)
							if not bB or not bC then
								return
							end
							local bD = bB:GetAttribute("Ankles")
							if bD == _T then
								return
							end
							bf.lastAnkleTime = bx
							local bE = a2("AnkleMode", "Adaptive")
							local bF = bt(bE)
							br.counts[bF] = (_tn(br.counts[bF]) or 0) + 1
							bu(bF, bC, by)
							_tkd(0.45, function()
								if not bB or not bB.Parent then
									return
								end
								local bG = bB:GetAttribute("Ankles") == _T
								local bH = _ts(a_.action(bB) or "")
								if bG or _sfi(_slw(bH), "ankle", 1, _T) then
									br.success[bF] = (_tn(br.success[bF]) or 0) + 1
								end
								bs()
							end)
						end
						local bw = { "Hesitation", "Behind The Back", "Step Back", "Crossover" }
						local function bx()
							local by = a2("SpaceHesiMove", "Random")
							if by == "Hesitation" or by == "Behind The Back" or by == "Crossover" then
								return by
							elseif by == "Step Back" then
								return "Hop Step-Back"
							end
							return bw[math.random(1, #bw)]
						end
						local function by()
							if not a2("SpaceHesi", _F) then
								return _F
							end
							local me = a_.me()
							if not me or not a_.hasBall(me) then
								return _F
							end
							local bz = a_.root(me)
							if not bz then
								return _F
							end
							local bA = a2("SpaceHesiWhen", "Always")
							local bB = _tn(a2("SpaceHesiRange", 10)) or 10
							local bC = a_.nearestHoop(bz.Position, _F)
							local bD, bE = ba.closest(me, bC, a_.courtCharacters())
							if not bD then
								return _F
							end
							if bA == "Always" then
								return bE <= bB
							elseif bA == "Tight" or bA == "Contested" then
								local bF = ba.percent(bE)
								return bE <= bB and bF >= 35
							elseif bA == "Open" then
								return bE <= bB and ba.percent(bE) < 35
							end
							return bE <= bB
						end
						function bf.installSpaceHesiHook()
							if bf.spaceHookInstalled then
								return
							end
							local bz = a9.wrap("Shoot", function(bA, ...)
								if by() and not bf.pendingSpaceHesi then
									bf.pendingSpaceHesi = _T
									local bB = _tn(a2("SpaceHesiEatTime", 0.15)) or 0.15
									bf.eatUntil = os.clock() + _mc(bB, 0.05, 0.4)
									local bC = bx()
									if bh[bC] then
										bf.fireGather(bC)
									else
										bf.fireMove(bC, { side = "back" })
									end
									_tkd(_mc(bB, 0.05, 0.4), function()
										bf.pendingSpaceHesi = _F
									end)
									return nil
								end
								if os.clock() < bf.eatUntil then
									return nil
								end
								return bA(...)
							end)
							if bz then
								bf.spaceHookInstalled = _T
							end
						end
						function bf.step()
							bf.trackLastDribblePackage()
							bf.applyDribbleDelay(_F)
							bf.stepGlide()
							bf.stepAutoAnkle()
							if a2("SpaceHesi", _F) and not bf.spaceHookInstalled then
								bf.installSpaceHesiHook()
							end
						end
						local bz = aP.DribbleTab
						if bz then
							local bA = nil
							local function bB()
								if not bA and type(bz.AddGroupbox) == "function" then
									bA = bz:AddGroupbox("Dribble Pro Extensions", "zap")
								end
								return bA
							end
							if a5("AnkleMode") then
								local g = bB()
								if g then
									g:AddDropdown("AnkleMode", {
										Text = "Ankle Sequence Mode",
										Description = "Adaptive uses ankle_book_v1.json win rates; others force a fixed sequence",
										Values = { "Adaptive", "XC", "VC", "Z", "C" },
										Default = "Adaptive",
										Callback = function(bC)
											aO.AnkleMode = bC
										end,
									})
								end
							end
							if a5("AnkleCooldown") then
								local g = bB()
								if g then
									g:AddSlider("AnkleCooldown", {
										Text = "Ankle Trigger Cooldown",
										Default = 0.55,
										Min = 0.2,
										Max = 1.8,
										Decimals = 2,
										Suffix = "s",
										Callback = function(bC)
											aO.AnkleCooldown = bC
										end,
									})
								end
							end
							if a5("AnkleRequireSprint") then
								local g = bB()
								if g then
									g:AddToggle("AnkleRequireSprint", {
										Text = "Ankle Require Sprint",
										Default = _F,
										Callback = function(bC)
											aO.AnkleRequireSprint = bC
										end,
									})
								end
							end
							if a5("AnkleCheckCone") then
								local g = bB()
								if g then
									g:AddToggle("AnkleCheckCone", {
										Text = "Ankle Defender Cone Check",
										Default = _T,
										Callback = function(bC)
											aO.AnkleCheckCone = bC
										end,
									})
								end
							end
							if a5("SpaceHesiEatTime") then
								local g = bB()
								if g then
									g:AddSlider("SpaceHesiEatTime", {
										Text = "Space Hesi Eat Window",
										Description = "Blocks raw Shoot calls right after Space Hesi triggers",
										Default = 0.15,
										Min = 0.05,
										Max = 0.35,
										Decimals = 2,
										Suffix = "s",
										Callback = function(bC)
											aO.SpaceHesiEatTime = bC
										end,
									})
								end
							end
						end
						for _, bA in _ip({
							"DribbleGlide",
							"GatherGlide",
							"AutoAnkle",
							"DribbleSpeedOn",
							"DribbleSpeedMult",
							"DribbleSpeedChain",
							"SpaceHesi",
						}) do
							a3(bA)
							a6(bA, function(bB)
								a3(bA)
								aO[bA] = bB
								if bA == "DribbleSpeedOn" or bA == "DribbleSpeedMult" or bA == "DribbleSpeedChain" then
									bf.applyDribbleDelay(_F)
								elseif bA == "SpaceHesi" and bB then
									bf.installSpaceHesiHook()
								end
							end)
						end
						bd:Give(function()
							bf.applyDribbleDelay(_T)
							a9.unwrapAll()
						end)
					end
					do
						local a9 = a4.Remotes
						local a_ = a4.Court
						local ba = a4.Stick
						local bc = a4.Dribble
						local bd = a4.Maid
						local bf = {
							haloRunning = _F,
							comboRunning = _F,
							recording = _F,
							playing = _F,
							recordStartTime = 0,
							recordEvents = {},
							recordLastPos = nil,
							recordLastMoveTime = 0,
							macrosFile = "macros.json",
							savedMacros = {},
							lastAutoChainTime = 0,
						}
						a4.Combos = bf
						local bg = { running = _F, lastRunAt = 0 }
						a4.Halo = bg
						do
							local bh = a4.readJsonFile(bf.macrosFile)
							if type(bh) == "table" then
								bf.savedMacros = bh
							end
						end
						local function bh()
							a4.writeJsonFile(bf.macrosFile, bf.savedMacros)
						end
						local function bi()
							local bj = {}
							for bk, _ in _pr(bf.savedMacros) do
								if type(bk) == "string" and bk ~= "" then
									_tin(bj, bk)
								end
							end
							table.sort(bj)
							if #bj == 0 then
								_tin(bj, "(none)")
							end
							return bj
						end
						function bg.run()
							if bg.running or bc.seqRunning then
								return _F
							end
							local me = a_.me()
							if not me or not a_.hasBall(me) then
								return _F
							end
							local bj = a_.root(me)
							if not bj then
								return _F
							end
							bg.running = _T
							bc.seqRunning = _T
							bg.lastRunAt = os.clock()
							_tks(function()
								local ok, bk = _pc(function()
									local bl = a_.nearestHoop(bj.Position, _F)
									local bm = a_.hand(me) or "R"
									local bn = bl and a_.flat(bl - bj.Position) or a_.flat(bj.CFrame.LookVector)
									if bn.Magnitude > 0.05 then
										bn = bn.Unit
									else
										bn = _vn(0, 0, -1)
									end
									local bo = _vn(-bn.Z, 0, bn.X).Unit
									local bp = (bm == "L") and -1 or 1
									bc.fireMove("Crossover", { hand = bm, dir = -bo * bp })
									_tkw(0.22)
									if not bg.running or not a_.hasBall(a_.me()) then
										return
									end
									bc.fireMove("Between The Legs", { sprint = _T, dir = (bn + bo * bp * 0.5).Unit })
									_tkw(0.25)
									if not bg.running or not a_.hasBall(a_.me()) then
										return
									end
									bc.fireMove("Behind The Back", { dir = (-bn * 0.4 - bo * bp * 0.9).Unit })
									_tkw(0.24)
									if not bg.running or not a_.hasBall(a_.me()) then
										return
									end
									bc.fireMove("Hesitation", { dir = bn })
									_tkw(0.18)
									if a2("HaloFinish", _F) and a_.hasBall(a_.me()) then
										ba.yours(bn)
										a9.shoot({ duration = 0.42 })
									end
								end)
								if not ok then
									warn("[KatalystHub:Halo] " .. _ts(bk))
								end
								bg.running = _F
								bc.seqRunning = _F
							end)
							return _T
						end
						function bg.stop()
							bg.running = _F
						end
						local bj = {
							"None",
							"Hesitation",
							"Crossover",
							"Between The Legs",
							"Behind The Back",
							"Spin",
							"Half Spin",
							"Spin Gather",
							"Euro Step",
							"Hop Step",
							"Hop Step-Back",
							"Side Step Right",
							"Side Step Left",
							"Halo Dribble",
						}
						local function bk(bl)
							if not bl or bl == "None" then
								return 0
							end
							if bl == "Halo Dribble" then
								bg.run()
								return 0.95
							elseif bc.GATHER_DB[bl] then
								local ok, bm = bc.fireGather(bl)
								return ok and bm or 0.35
							elseif bc.MOVE_DB[bl] then
								local ok, bm = bc.fireMove(bl)
								return ok and bm or 0.28
							end
							return 0
						end
						local function bl()
							local bm = _ts(a2("ComboOrder", ""))
							local bn = {}
							if bm ~= "" then
								for bo in string.gmatch(bm, "[^,;|]+") do
									local bp = _sgs(bo, "^%s*(.-)%s*$", "%1")
									if bp ~= "" then
										local bq = nil
										local br = _slw(bp)
										for _, bs in _ip(bj) do
											if bs ~= "None" and _slw(bs) == br then
												bq = bs
												break
											end
										end
										if not bq then
											if br == "hesi" then
												bq = "Hesitation"
											elseif br == "cross" or br == "crossover" then
												bq = "Crossover"
											elseif br == "btl" or br == "between" then
												bq = "Between The Legs"
											elseif br == "btb" or br == "behind" then
												bq = "Behind The Back"
											elseif br == "halo" then
												bq = "Halo Dribble"
											end
										end
										if bq then
											_tin(bn, bq)
										end
									end
								end
							end
							if #bn == 0 then
								for i = 1, 3 do
									local bo = a2("ComboSlot" .. _ts(i), "None")
									if type(bo) == "string" and bo ~= "None" and bo ~= "" then
										_tin(bn, bo)
									end
								end
							end
							return bn
						end
						function bf.playSequence()
							if bf.comboRunning or bc.seqRunning then
								return _F
							end
							local me = a_.me()
							if not me or not a_.hasBall(me) then
								return _F
							end
							local bm = bl()
							if #bm == 0 then
								return _F
							end
							bf.comboRunning = _T
							bc.seqRunning = _T
							_tks(function()
								local bn = _tn(a2("ComboDelay", 0.08)) or 0.08
								bn = _mc(bn, 0.02, 0.6)
								for bo, bp in _ip(bm) do
									if not bf.comboRunning or not a_.hasBall(a_.me()) then
										break
									end
									local bq = bk(bp)
									if bo < #bm then
										_tkw(_mx(0.14, (bq or 0.24) * 0.72) + bn)
									else
										_tkw(0.12)
									end
								end
								bf.comboRunning = _F
								bc.seqRunning = _F
							end)
							return _T
						end
						local bm = {
							[Enum.KeyCode.Z] = "Z",
							[Enum.KeyCode.X] = "X",
							[Enum.KeyCode.C] = "C",
							[Enum.KeyCode.V] = "V",
							[Enum.KeyCode.E] = "E",
							[Enum.KeyCode.Q] = "Q",
							[Enum.KeyCode.LeftShift] = "LeftShift",
							[Enum.KeyCode.Space] = "Space",
						}
						function bf.startRecording()
							if bf.recording then
								return
							end
							bf.stopPlayback()
							bf.recording = _T
							bf.recordStartTime = os.clock()
							bf.recordEvents = {}
							bf.recordLastMoveTime = 0
							local me = a_.me()
							local bn = a_.root(me)
							bf.recordLastPos = bn and bn.Position or nil
							local bo = aV.InputBegan:Connect(function(bp, bq)
								if not bf.recording or bq then
									return
								end
								if a2("MacroBallOnly", _T) and not a_.hasBall(a_.me()) then
									return
								end
								local t = os.clock() - bf.recordStartTime
								if bp.UserInputType == Enum.UserInputType.Keyboard then
									local br = bm[bp.KeyCode]
									if br then
										local bs = a_.root(a_.me())
										local bt = a_.nearestHoop(bs and bs.Position or nil, _F)
										local bu = a_.moveDirection()
										local bv = nil
										if bs and bt and bu.Magnitude > 0.05 then
											local bw = a_.flat(bt - bs.Position)
											if bw.Magnitude > 0.1 then
												bw = bw.Unit
												local bx = _vn(-bw.Z, 0, bw.X).Unit
												local by = a_.flat(bu).Unit
												local bz = by:Dot(bw)
												local bA = by:Dot(bx)
												local bB = a_.hand(a_.me()) or "R"
												local bC = (bB == "L") and -1 or 1
												local bD = bA * bC
												if _ma(bz) >= _ma(bD) then
													bv = (bz >= 0) and "ahead" or "back"
												else
													bv = (bD >= 0) and "hand" or "other"
												end
											end
										end
										_tin(
											bf.recordEvents,
											{
												t = _mf(t * 1000) / 1000,
												kind = "key_down",
												key = br,
												sprint = aV:IsKeyDown(Enum.KeyCode.LeftShift),
												step = bv,
											}
										)
									end
								elseif bp.UserInputType == Enum.UserInputType.MouseButton1 and a2("MacroShots", _F) then
									_tin(bf.recordEvents, { t = _mf(t * 1000) / 1000, kind = "shoot_down" })
								end
							end)
							local bp = aV.InputEnded:Connect(function(bq, br)
								if not bf.recording then
									return
								end
								local t = os.clock() - bf.recordStartTime
								if bq.UserInputType == Enum.UserInputType.Keyboard then
									local bs = bm[bq.KeyCode]
									if bs == "LeftShift" or bs == "E" then
										_tin(bf.recordEvents, { t = _mf(t * 1000) / 1000, kind = "key_up", key = bs })
									end
								elseif bq.UserInputType == Enum.UserInputType.MouseButton1 and a2("MacroShots", _F) then
									_tin(bf.recordEvents, { t = _mf(t * 1000) / 1000, kind = "shoot_up" })
								end
							end)
							bd:Give(bo, "MacroRecBegan")
							bd:Give(bp, "MacroRecEnded")
						end
						function bf.stopRecording(bn)
							if not bf.recording then
								return
							end
							bf.recording = _F
							bd:Drop("MacroRecBegan")
							bd:Drop("MacroRecEnded")
							if bn ~= _F and #bf.recordEvents > 0 then
								local bo = _ts(a2("MacroName", "") or "")
								if bo == "" then
									bo = "macro_" .. os.date("%H%M%S")
								end
								bf.savedMacros[bo] = { name = bo, createdAt = os.time(), events = bf.recordEvents }
								bh()
								aO.MacroPick = bo
								local bp = aN and aN.Options and aN.Options.MacroPick
								if bp and type(bp.SetValues) == "function" then
									_pc(bp.SetValues, bp, bi())
								end
								if bp and type(bp.SetValue) == "function" then
									_pc(bp.SetValue, bp, bo)
								end
							end
						end
						local function bn()
							local bo = a2("MacroPick", "")
							if type(bo) == "string" and bo ~= "" and bo ~= "(none)" and bf.savedMacros[bo] then
								return bf.savedMacros[bo]
							end
							local bp = a2("MacroName", "")
							if type(bp) == "string" and bp ~= "" and bf.savedMacros[bp] then
								return bf.savedMacros[bp]
							end
							if #bf.recordEvents > 0 then
								return { name = "unsaved", events = bf.recordEvents }
							end
							return nil
						end
						function bf.stopPlayback()
							bf.playing = _F
							a9.sprint(_F)
							a9.holdKey(Enum.KeyCode.LeftShift, _F)
						end
						function bf.startPlayback()
							if bf.playing then
								return
							end
							local bo = bn()
							if not bo or type(bo.events) ~= "table" or #bo.events == 0 then
								return
							end
							if bf.recording then
								bf.stopRecording(_T)
							end
							bf.playing = _T
							_tks(function()
								while bf.playing do
									local bp = _tn(a2("MacroSpeed", 1.0)) or 1.0
									bp = _mc(bp, 0.4, 2.5)
									local bq = a2("MacroBallOnly", _T)
									if bq and not a_.hasBall(a_.me()) then
										_tkw(0.08)
									else
										local br = 0
										local bs = nil
										for _, ev in _ip(bo.events) do
											if not bf.playing then
												break
											end
											if bq and not a_.hasBall(a_.me()) then
												break
											end
											local dt = ((_tn(ev.t) or br) - br) / bp
											br = _tn(ev.t) or br
											if dt > 0.005 then
												_tkw(dt)
											end
											if not bf.playing then
												break
											end
											local me = a_.me()
											local bt = a_.root(me)
											local bu = a_.nearestHoop(bt and bt.Position or nil, _F)
											local bv = a_.hand(me) or "R"
											if ev.kind == "key_down" then
												if ev.key == "LeftShift" then
													a9.sprint(_T)
													a9.holdKey(Enum.KeyCode.LeftShift, _T)
												elseif ev.key == "Space" then
													a9.jump(_T)
													_tkd(0.06, function()
														a9.jump(_F)
													end)
												elseif ev.key == "E" then
													a9.holdKey(Enum.KeyCode.E, _T)
												else
													local bw = nil
													if ev.step and bt then
														bw = bc.resolveMoveDirection(ev.step, bt, bu, bv)
														if bw and bw.Magnitude > 0.05 then
															ba.yours(bw)
														end
													end
													a9.dribble(ev.key, ev.sprint == _T, bw)
												end
											elseif ev.kind == "key_up" then
												if ev.key == "LeftShift" then
													a9.sprint(_F)
													a9.holdKey(Enum.KeyCode.LeftShift, _F)
												elseif ev.key == "E" then
													a9.holdKey(Enum.KeyCode.E, _F)
												end
											elseif ev.kind == "shoot_down" then
												bs = os.clock()
											elseif ev.kind == "shoot_up" then
												local bw = bs and (os.clock() - bs) or 0.4
												bs = nil
												a9.shoot({ duration = _mc(bw, 0.2, 0.9) })
											end
										end
										if not a2("MacroLoop", _F) then
											break
										end
										_tkw(0.25)
									end
								end
								bf.playing = _F
								a9.sprint(_F)
								a9.holdKey(Enum.KeyCode.LeftShift, _F)
								local bp = aN and aN.Options and aN.Options.MacroPlay
								if
									bp
									and not a2("MacroLoop", _F)
									and bp.Value == _T
									and type(bp.SetValue) == "function"
								then
									_pc(bp.SetValue, bp, _F)
								end
							end)
						end
						function bf.step()
							if a2("ComboAutoChain", _F) and not bf.comboRunning and not bc.seqRunning then
								local me = a_.me()
								if me and a_.hasBall(me) and a_.canStartDribble(a_.action(me)) then
									local bo = os.clock()
									if (bo - bf.lastAutoChainTime) >= 1.25 then
										bf.lastAutoChainTime = bo
										bf.playSequence()
									end
								end
							end
							if bf.recording and a2("MacroBallOnly", _T) then
								if #bf.recordEvents == 0 and not a_.hasBall(a_.me()) then
									bf.recordStartTime = os.clock()
								end
							end
						end
						local bo = aP.CombosTab
						if bo then
							local bp = nil
							local bq = nil
							local br = nil
							local function bs()
								if not bp and type(bo.AddGroupbox) == "function" then
									bp = bo:AddGroupbox("Signature Moves & Gathers", "sparkles")
								end
								return bp
							end
							local function bt()
								if not bq and type(bo.AddGroupbox) == "function" then
									bq = bo:AddGroupbox("Combo Sequencer", "layers")
								end
								return bq
							end
							local function bu()
								if not br and type(bo.AddGroupbox) == "function" then
									br = bo:AddGroupbox("Macro Library Actions", "save")
								end
								return br
							end
							local bv = {
								{ flag = "M_Hesitation", text = "Hesitation", move = "Hesitation" },
								{ flag = "M_Crossover", text = "Crossover", move = "Crossover" },
								{ flag = "M_BetweenTheLegs", text = "Between The Legs", move = "Between The Legs" },
								{ flag = "M_BehindTheBack", text = "Behind The Back", move = "Behind The Back" },
								{ flag = "M_Spin", text = "Spin", move = "Spin" },
								{ flag = "M_HalfSpin", text = "Half Spin", move = "Half Spin" },
							}
							for _, bw in _ip(bv) do
								if a5(bw.flag) then
									local g = bs()
									if g then
										local t = g:AddToggle(bw.flag, {
											Text = bw.text,
											Description = "Fires " .. bw.text .. " in current ball-hand direction",
											Default = _F,
											Callback = function(bx)
												if bx then
													bc.fireMove(bw.move)
													local by = aN and aN.Options and aN.Options[bw.flag]
													if by and type(by.SetValue) == "function" then
														_tkd(0.06, function()
															_pc(by.SetValue, by, _F)
														end)
													end
												end
											end,
										})
										if aN and type(aN.BindKeybind) == "function" and t then
											_pc(aN.BindKeybind, aN, t, { Mode = "Toggle" })
										end
									end
								end
							end
							if a5("M_HopStep") then
								local g = bs()
								if g then
									local t = g:AddToggle("M_HopStep", {
										Text = "Hop Step",
										Description = "Fires forward Hop Step gather",
										Default = _F,
										Callback = function(bw)
											if bw then
												bc.fireGather("Hop Step")
												local bx = aN and aN.Options and aN.Options.M_HopStep
												if bx and type(bx.SetValue) == "function" then
													_tkd(0.06, function()
														_pc(bx.SetValue, bx, _F)
													end)
												end
											end
										end,
									})
									if aN and type(aN.BindKeybind) == "function" and t then
										_pc(aN.BindKeybind, aN, t, { Mode = "Toggle" })
									end
								end
							end
							if a5("ComboSlot1") then
								local g = bt()
								if g then
									g:AddDropdown("ComboSlot1", {
										Text = "Combo Slot 1",
										Values = bj,
										Default = "Crossover",
										Callback = function(bw)
											aO.ComboSlot1 = bw
										end,
									})
								end
							end
							if a5("ComboSlot2") then
								local g = bt()
								if g then
									g:AddDropdown("ComboSlot2", {
										Text = "Combo Slot 2",
										Values = bj,
										Default = "Between The Legs",
										Callback = function(bw)
											aO.ComboSlot2 = bw
										end,
									})
								end
							end
							if a5("ComboSlot3") then
								local g = bt()
								if g then
									g:AddDropdown("ComboSlot3", {
										Text = "Combo Slot 3",
										Values = bj,
										Default = "Behind The Back",
										Callback = function(bw)
											aO.ComboSlot3 = bw
										end,
									})
								end
							end
							if a5("ComboOrder") then
								local g = bt()
								if g then
									g:AddInput("ComboOrder", {
										Text = "Custom Order (CSV)",
										Description = "Optional comma-separated move list overriding Slots 1-3 (e.g. Crossover, BTL, BTB)",
										Default = "",
										Placeholder = "Crossover, BTL, BTB",
										Callback = function(bw)
											aO.ComboOrder = bw
										end,
									})
								end
							end
							if a5("ComboDelay") then
								local g = bt()
								if g then
									g:AddSlider("ComboDelay", {
										Text = "Inter-Move Gap",
										Default = 0.08,
										Min = 0.02,
										Max = 0.5,
										Decimals = 2,
										Suffix = "s",
										Callback = function(bw)
											aO.ComboDelay = bw
										end,
									})
								end
							end
							if a5("ComboAutoChain") then
								local g = bt()
								if g then
									g:AddToggle("ComboAutoChain", {
										Text = "Auto Chain Combo",
										Description = "Automatically runs your combo sequence when idle with the ball",
										Default = _F,
										Callback = function(bw)
											aO.ComboAutoChain = bw
										end,
									})
								end
							end
							if a5("ComboPlaySeq") then
								local g = bt()
								if g then
									local t = g:AddToggle("ComboPlaySeq", {
										Text = "Trigger Combo Sequence",
										Description = "Bind a key to execute your Combo Slots / CSV Order",
										Default = _F,
										Callback = function(bw)
											if bw then
												bf.playSequence()
												local bx = aN and aN.Options and aN.Options.ComboPlaySeq
												if bx and type(bx.SetValue) == "function" then
													_tkd(0.08, function()
														_pc(bx.SetValue, bx, _F)
													end)
												end
											end
										end,
									})
									if aN and type(aN.BindKeybind) == "function" and t then
										_pc(aN.BindKeybind, aN, t, { Mode = "Toggle" })
									end
								end
							end
							do
								local mg = bu()
								if mg and type(mg.AddButton) == "function" then
									mg:AddButton({
										Text = "Refresh Saved Macros",
										Description = "Reloads macros.json and refreshes MacroPick choices",
										Callback = function()
											local bw = a4.readJsonFile(bf.macrosFile)
											if type(bw) == "table" then
												bf.savedMacros = bw
											end
											local bx = aN and aN.Options and aN.Options.MacroPick
											if bx and type(bx.SetValues) == "function" then
												_pc(bx.SetValues, bx, bi())
											end
										end,
									})
									mg:AddButton({
										Text = "Delete Selected Macro",
										Description = "Removes currently picked macro from macros.json",
										Callback = function()
											local bw = a2("MacroPick", "")
											if type(bw) == "string" and bf.savedMacros[bw] then
												bf.savedMacros[bw] = nil
												bh()
												local bx = aN and aN.Options and aN.Options.MacroPick
												if bx and type(bx.SetValues) == "function" then
													_pc(bx.SetValues, bx, bi())
												end
											end
										end,
									})
								end
							end
						end
						local bp = {
							M_SpinGather = "Spin Gather",
							M_EuroStep = "Euro Step",
							M_HopStepBack = "Hop Step-Back",
							M_SideStepRight = "Side Step Right",
							M_SideStepLeft = "Side Step Left",
						}
						for bq, br in _pr(bp) do
							a3(bq)
							a6(bq, function(bs)
								a3(bq)
								if bs then
									bc.fireGather(br)
									local bt = aN and aN.Options and aN.Options[bq]
									if bt and type(bt.SetValue) == "function" then
										_tkd(0.06, function()
											_pc(bt.SetValue, bt, _F)
										end)
									end
								end
							end)
						end
						a3("M_HaloDribble")
						a6("M_HaloDribble", function(bq)
							a3("M_HaloDribble")
							if bq then
								bg.run()
							else
								bg.stop()
							end
						end)
						a3("MacroRecord")
						a6("MacroRecord", function(bq)
							a3("MacroRecord")
							aO.MacroRecord = bq
							if bq then
								bf.startRecording()
							else
								bf.stopRecording(_T)
							end
						end)
						a3("MacroPlay")
						a6("MacroPlay", function(bq)
							a3("MacroPlay")
							aO.MacroPlay = bq
							if bq then
								bf.startPlayback()
							else
								bf.stopPlayback()
							end
						end)
						a6("MacroLoop", function(bq)
							aO.MacroLoop = bq
						end)
						do
							local bq = aN and aN.Options and aN.Options.MacroPick
							if bq and type(bq.SetValues) == "function" then
								local br = bi()
								if br[1] ~= "(none)" then
									_pc(bq.SetValues, bq, br)
								end
							end
						end
						bd:Give(function()
							bg.stop()
							bf.comboRunning = _F
							bf.stopRecording(_F)
							bf.stopPlayback()
						end)
					end
					do
						local a9 = a4.Remotes
						local a_ = a4.Court
						local ba = a4.Contest
						local bc = a4.Maid
						local bd =
							{ lastPassAt = 0, lastCallAt = 0, lastAutoOpenAt = 0, teammateSlots = {}, badges = {} }
						a4.PassLink = bd
						local function bf(bg, bh, bi, bj)
							if bg == "Lob" or bg == "Lob Pass" or bg == 4 then
								return 4
							end
							if a2("PassLinkSmartLob", _T) and bh and bi then
								local bk = a_.lineClear(bh, bi, bj, 3.2)
								if not bk then
									return 4
								end
							end
							return 1
						end
						local function bg(bh)
							if type(bh) ~= "string" or bh == "" or bh == "None" then
								return nil, nil
							end
							local bi = _slw(bh)
							for _, ch in _ip(a_.courtCharacters()) do
								if ch.Name == bh or _slw(ch.Name) == bi then
									return ch, ch.Name
								end
								local bj = aS:GetPlayerFromCharacter(ch)
								if
									bj
									and (
										bj.Name == bh
										or bj.DisplayName == bh
										or _slw(bj.Name) == bi
										or _slw(bj.DisplayName) == bi
									)
								then
									return ch, bj.Name
								end
							end
							return nil, nil
						end
						local function bh(bi, bj)
							if not bi then
								return _F
							end
							local me = a_.me()
							if not me or not a_.hasBall(me) then
								return _F
							end
							local bk = a_.root(me)
							local bl = a_.root(bi)
							if not bk or not bl then
								return _F
							end
							local bm = os.clock()
							if (bm - bd.lastPassAt) < 0.25 then
								return _F
							end
							local bn = {}
							for _, ch in _ip(a_.courtCharacters()) do
								if ch ~= me and not a_.sameTeam(me, ch) then
									_tin(bn, ch)
								end
							end
							local bo = bf(bj or a2("PassLinkType", "Chest"), bk.Position, bl.Position, bn)
							local bp = aS:GetPlayerFromCharacter(bi)
							local bq = (bp and bp.Name) or bi.Name
							local ok = a9.pass(bq, bo)
							if ok then
								bd.lastPassAt = bm
							end
							return ok
						end
						local function bi()
							local me = a_.me()
							if not me then
								return {}
							end
							local bj = a_.root(me)
							if not bj then
								return {}
							end
							local bk = a_.courtCharacters()
							local bl = {}
							local bm = {}
							for _, ch in _ip(bk) do
								if ch ~= me then
									if a_.sameTeam(me, ch) then
										_tin(bm, ch)
									else
										_tin(bl, ch)
									end
								end
							end
							local bn = a_.nearestHoop(bj.Position, _F)
							local bo = {}
							for _, bp in _ip(bm) do
								local bq = a_.root(bp)
								if bq then
									local _, br = ba.closest(bp, bn, bl)
									local bs = _mc((br / 14) * 100, 0, 100)
									local bt = bn and a_.flat(bq.Position - bn).Magnitude or 30
									local bu = _mc(40 - bt, 0, 40)
									local bv = a_.lineClear(bj.Position, bq.Position, bl, 3.0) and 25 or 0
									local bw = (bp:GetAttribute("CallingForBall") == _T) and 50 or 0
									local bx = bs + bu + bv + bw
									_tin(
										bo,
										{ char = bp, openPct = bs, defDist = br, rimDist = bt, score = bx, calling = bw
											> 0 }
									)
								end
							end
							table.sort(bo, function(a, b)
								return a.score > b.score
							end)
							return bo
						end
						function bd.getBestOpenTeammate(bj)
							local bk = bi()
							local bl = bk[1]
							if not bl then
								return nil
							end
							if bj and bl.openPct < bj then
								return nil
							end
							return bl.char, bl
						end
						function bd.passToSlot(bj)
							local bk = bd.teammateSlots[bj]
							if bk and bk.Parent then
								return bh(bk, nil)
							end
							return _F
						end
						local function bj()
							for ch, bk in _pr(bd.badges) do
								if bk and bk.Parent then
									_pc(function()
										bk:Destroy()
									end)
								end
								bd.badges[ch] = nil
							end
						end
						local function bk()
							local bl = a2("PassLinkIconEnabled", _F)
							local me = a_.me()
							if not bl or not me then
								bj()
								table.clear(bd.teammateSlots)
								return
							end
							local bm = {}
							for _, ch in _ip(a_.courtCharacters()) do
								if ch ~= me and a_.sameTeam(me, ch) and not a_.inVoid(ch) then
									_tin(bm, ch)
								end
							end
							table.sort(bm, function(a, b)
								return a.Name < b.Name
							end)
							table.clear(bd.teammateSlots)
							local bn = {}
							for bo = 1, _mn(#bm, 4) do
								local bp = bm[bo]
								bd.teammateSlots[bo] = bp
								bn[bp] = bo
							end
							for ch, bo in _pr(bd.badges) do
								if not bn[ch] or not ch.Parent then
									if bo and bo.Parent then
										_pc(function()
											bo:Destroy()
										end)
									end
									bd.badges[ch] = nil
								end
							end
							for bo, bp in _pr(bn) do
								local bq = bo:FindFirstChild("Head") or a_.root(bo)
								if bq then
									local bb = bd.badges[bo]
									if not bb or not bb.Parent then
										bb = _iw("BillboardGui")
										bb.Name = "KatalystHubPassIconBadge"
										bb.Size = _uo(36, 36)
										bb.StudsOffset = _vn(0, 3.2, 0)
										bb.AlwaysOnTop = _T
										bb.MaxDistance = 120
										local br = _iw("TextLabel")
										br.Name = "Num"
										br.Size = _us(1, 1)
										br.BackgroundColor3 = _cr(18, 22, 32)
										br.BackgroundTransparency = 0.2
										br.TextColor3 = _cr(240, 210, 90)
										br.Font = Enum.Font.GothamBold
										br.TextScaled = _T
										br.Text = "[" .. _ts(bp) .. "]"
										br.Parent = bb
										local bs = _iw("UICorner")
										bs.CornerRadius = UDim.new(0.35, 0)
										bs.Parent = br
										bb.Adornee = bq
										bb.Parent = bq
										bd.badges[bo] = bb
									else
										local br = bb:FindFirstChild("Num")
										if br and br:IsA("TextLabel") then
											br.Text = "[" .. _ts(bp) .. "]"
										end
										if bb.Adornee ~= bq then
											bb.Adornee = bq
										end
									end
								end
							end
						end
						function bd.step()
							bk()
							local me = a_.me()
							if not me then
								return
							end
							local bl = a2("PassLink", _F)
							local bm = a2("PassLinkAutoOpen", _F)
							if not bl and not bm then
								return
							end
							if not a_.hasBall(me) then
								return
							end
							local bn = os.clock()
							if bl then
								local bo = a2("PassLinkPlayer", "")
								local bp = bg(bo)
								if bp and not a_.inVoid(bp) then
									local bq = a2("PassLinkCall", _T)
									local br = bp:GetAttribute("CallingForBall") == _T
									if (not bq) or br then
										if bh(bp, nil) then
											return
										end
									end
								end
							end
							if bm and (bn - bd.lastAutoOpenAt) >= 0.45 then
								local bo = _tn(a2("PassLinkOpenMin", 65)) or 65
								local bp = a_.root(me)
								local bq = bp and a_.nearestHoop(bp.Position, _F) or nil
								local _, br = ba.closest(me, bq, a_.courtCharacters())
								if br <= 7.5 then
									local bs = bd.getBestOpenTeammate(bo)
									if bs then
										bd.lastAutoOpenAt = bn
										bh(bs, nil)
									end
								end
							end
						end
						local bl = aP.PassLinkTab
						if bl then
							local bm = nil
							local function bn()
								if not bm and type(bl.AddGroupbox) == "function" then
									bm = bl:AddGroupbox("Smart Passing & Icon Pass", "send")
								end
								return bm
							end
							if a5("PassLinkSmartLob") then
								local g = bn()
								if g then
									g:AddToggle("PassLinkSmartLob", {
										Text = "Smart Lob Over Defenders",
										Description = "Automatically upgrades Chest pass to Lob when a defender blocks the passing lane",
										Default = _T,
										Callback = function(bo)
											aO.PassLinkSmartLob = bo
										end,
									})
								end
							end
							if a5("PassLinkAutoOpen") then
								local g = bn()
								if g then
									g:AddToggle("PassLinkAutoOpen", {
										Text = "Auto Pass To Open Mate",
										Description = "Automatically passes to widest open teammate when clamped",
										Default = _F,
										Callback = function(bo)
											aO.PassLinkAutoOpen = bo
										end,
									})
								end
							end
							if a5("PassLinkOpenMin") then
								local g = bn()
								if g then
									g:AddSlider("PassLinkOpenMin", {
										Text = "Open Teammate Min Score",
										Default = 65,
										Min = 25,
										Max = 95,
										Decimals = 0,
										Suffix = "%",
										Callback = function(bo)
											aO.PassLinkOpenMin = bo
										end,
									})
								end
							end
							if a5("PassLinkIconEnabled") then
								local g = bn()
								if g then
									g:AddToggle("PassLinkIconEnabled", {
										Text = "Icon Passing Badges [1-4]",
										Description = "Draws [1]-[4] badges over teammates for instant keybind icon passes",
										Default = _F,
										Callback = function(bo)
											aO.PassLinkIconEnabled = bo
											if not bo then
												bj()
											end
										end,
									})
								end
							end
							for bo = 1, 4 do
								local bp = "IconPass" .. _ts(bo)
								if a5(bp) then
									local g = bn()
									if g then
										local t = g:AddToggle(bp, {
											Text = "Icon Pass Slot [" .. _ts(bo) .. "]",
											Description = "Instant pass to teammate badge [" .. _ts(bo) .. "]",
											Default = _F,
											Callback = function(bq)
												if bq then
													bd.passToSlot(bo)
													local br = aN and aN.Options and aN.Options[bp]
													if br and type(br.SetValue) == "function" then
														_tkd(0.06, function()
															_pc(br.SetValue, br, _F)
														end)
													end
												end
											end,
										})
										if aN and type(aN.BindKeybind) == "function" and t then
											_pc(aN.BindKeybind, aN, t, { Mode = "Toggle" })
										end
									end
								end
							end
						end
						a3("PassLink")
						a6("PassLink", function(bm)
							a3("PassLink")
							aO.PassLink = bm
						end)
						bc:Give(function()
							bj()
						end)
					end
					do
						local a9 = a4.Remotes
						local a_ = a4.Court
						local ba = a4.Contest
						local bc = a4.Stick
						local bd = a4.Maid
						local bf = {
							guardTarget = nil,
							manTarget = nil,
							guardHistory = {},
							stanceWaitUntil = 0,
							lastBallPos = nil,
							lastGuardSwitchAt = 0,
							mistakeUntil = 0,
							mistakeOffset = _V3.zero,
							nextMistakeCheck = 0,
							crossedCooldownUntil = 0,
							holdGroundUntil = 0,
							closeOutActive = _F,
							closeOutStartDist = nil,
							closeOutIsAI = _F,
							lastHoldGPulse = 0,
							lastBlockAt = 0,
							pendingBlockThread = nil,
							chaseDownActive = _F,
							lastReboundAt = 0,
							pendingRebound = _F,
							lastStealAt = 0,
							lastInterceptAt = 0,
							lastLaneStealAt = 0,
							guardRing = nil,
							reachRing = nil,
						}
						a4.Defense = bf
						local bg = {
							Shoot = _T,
							Shooting = _T,
							JumpShot = _T,
							PullUp = _T,
							Fadeaway = _T,
							StepbackShot = _T,
							Layup = _T,
							Dunk = _T,
							Floater = _T,
							Hook = _T,
						}
						local bh = {
							Dribble = _T,
							Dribbling = _T,
							Cross = _T,
							Hesi = _T,
							Spin = _T,
							BehindBack = _T,
							BetweenLegs = _T,
							Gather = _T,
							Protect = _F,
						}
						local function bi(bj)
							if type(bj) ~= "string" or bj == "" then
								return _F
							end
							if bg[bj] then
								return _T
							end
							local bk = _slw(bj)
							return _sfi(bk, "shoot", 1, _T) ~= nil
								or _sfi(bk, "shot", 1, _T) ~= nil
								or _sfi(bk, "layup", 1, _T) ~= nil
								or _sfi(bk, "dunk", 1, _T) ~= nil
								or _sfi(bk, "floater", 1, _T) ~= nil
								or _sfi(bk, "fade", 1, _T) ~= nil
						end
						local function bj(bk)
							if type(bk) ~= "string" or bk == "" then
								return _F
							end
							if bh[bk] == _F then
								return _F
							end
							if bh[bk] == _T then
								return _T
							end
							local bl = _slw(bk)
							return _sfi(bl, "drib", 1, _T) ~= nil
								or _sfi(bl, "cross", 1, _T) ~= nil
								or _sfi(bl, "spin", 1, _T) ~= nil
								or _sfi(bl, "behind", 1, _T) ~= nil
						end
						local function bk(bl)
							local bm = os.clock()
							local bn = bf.guardHistory
							_tin(bn, { t = bm, pos = bl.Position, vel = a_.serverVelocity(bl.Parent) })
							while #bn > 0 and (bm - bn[1].t) > 0.85 do
								_trm(bn, 1)
							end
						end
						local function bl(bm)
							local bn = bf.guardHistory
							if #bn == 0 then
								return nil, _V3.zero
							end
							if bm <= 0.005 then
								local bo = bn[#bn]
								return bo.pos, bo.vel
							end
							local bo = os.clock() - _mc(bm, 0, 0.7)
							local bp = bn[1]
							for i = #bn, 1, -1 do
								if bn[i].t <= bo then
									bp = bn[i]
									break
								end
							end
							return bp.pos, bp.vel
						end
						local function bm()
							local me = a_.me()
							local bn = a_.root(me)
							if not me or not bn then
								return nil
							end
							if a_.hasBall(me) then
								return nil
							end
							local bo = a2("GuardTeamCheck", _T)
							local bp = a2("GuardBallOnly", _F)
							local bq = a2("GuardMan", _F)
							local br = {}
							for _, ch in _ip(a_.courtCharacters()) do
								if ch ~= me and not a_.inVoid(ch) then
									if (not bo) or (not a_.sameTeam(me, ch)) then
										local bs = a_.root(ch)
										if bs then
											_tin(
												br,
												{
													char = ch,
													root = bs,
													hasBall = a_.hasBall(ch),
													dist = a_.flat(bs.Position - bn.Position).Magnitude,
												}
											)
										end
									end
								end
							end
							if #br == 0 then
								bf.manTarget = nil
								return nil
							end
							for _, c in _ip(br) do
								if c.hasBall then
									if bp then
										return c.char
									end
									if not bq then
										return c.char
									end
								end
							end
							if bp then
								return nil
							end
							if bq and bf.manTarget and bf.manTarget.Parent and not a_.inVoid(bf.manTarget) then
								if (not bo) or (not a_.sameTeam(me, bf.manTarget)) then
									return bf.manTarget
								end
							end
							table.sort(br, function(a, b)
								if a.hasBall ~= b.hasBall then
									return a.hasBall
								end
								return a.dist < b.dist
							end)
							local bs = br[1].char
							if bq then
								bf.manTarget = bs
							end
							return bs
						end
						local function bn()
							if not a2("AutoGuard", _F) then
								bf.guardTarget = nil
								table.clear(bf.guardHistory)
								bc.wantSprint("AutoGuard", _F)
								return nil
							end
							local me = a_.me()
							local bo = a_.root(me)
							if not me or not bo or a_.hasBall(me) or a_.inVoid(me) then
								bc.wantSprint("AutoGuard", _F)
								return nil
							end
							local bp = bm()
							if not bp then
								bf.guardTarget = nil
								table.clear(bf.guardHistory)
								bc.wantSprint("AutoGuard", _F)
								return nil
							end
							if bf.guardTarget ~= bp then
								bf.guardTarget = bp
								table.clear(bf.guardHistory)
								bf.lastGuardSwitchAt = os.clock()
								local bq = _tn(a2("GuardStanceDelay", 0.08)) or 0.08
								bf.stanceWaitUntil = os.clock() + _mc(bq, 0, 0.4)
							end
							local bq = a_.root(bp)
							if not bq then
								bc.wantSprint("AutoGuard", _F)
								return nil
							end
							bk(bq)
							local br = a2("GuardLegit", _F)
							local bs = _tn(a2("GuardReaction", br and 0.14 or 0.0)) or 0
							local bt, bu = bl(bs)
							if not bt then
								bt = bq.Position
								bu = a_.serverVelocity(bp)
							end
							local bv = os.clock()
							if bv < bf.stanceWaitUntil then
								bc.wantSprint("AutoGuard", _F)
								return _V3.zero
							end
							if a2("GuardCrossed", _T) then
								local bw = me:GetAttribute("Ankles") == _T
								if bw then
									bf.crossedCooldownUntil = bv + 0.55
								end
								if bv < bf.crossedCooldownUntil then
									bc.wantSprint("AutoGuard", _F)
									return _V3.zero
								end
							end
							if a2("GuardMistakes", _F) or br then
								if bv >= bf.nextMistakeCheck then
									bf.nextMistakeCheck = bv + 0.9
									if math.random() < (br and 0.18 or 0.10) then
										bf.mistakeUntil = bv + 0.22
										bf.mistakeOffset = _vn(math.random(-2, 2), 0, math.random(-2, 2))
									end
								end
							else
								bf.mistakeUntil = 0
							end
							local bw = a_.nearestHoop(bq.Position, _F) or a_.nearestHoop(bo.Position, _F)
							if not bw then
								bc.wantSprint("AutoGuard", _F)
								return nil
							end
							local bx = a_.flat(bw - bt)
							local by = bx.Magnitude
							local bz = (by > 0.2) and bx.Unit or _vn(0, 0, -1)
							local bA = _tn(a2("GuardDist", 4.5)) or 4.5
							local bB = _tn(a2("GuardSag", 0)) or 0
							local bC = _tn(a2("GuardCreep", 0)) or 0
							local bD = _tn(a2("GuardLead", 0.18)) or 0.18
							local bE = _tn(a2("GuardStrength", 1.0)) or 1.0
							local bF = a2("GuardCloseOut", _T)
							local bG = _tn(a2("GuardCloseDist", 6.5)) or 6.5
							local bH = a_.hasBall(bp)
							local bI = a_.action(bp)
							local bJ = bi(bI)
							local bK = bA
							if not bH then
								bK = bK + bB * 1.4
							else
								bK = _mx(2.2, bK + bB - bC)
							end
							local bL = a_.flat(bq.Position - bo.Position).Magnitude
							if bF and bH and (bJ or (by <= 28 and bL >= bG)) then
								if not bf.closeOutActive then
									bf.closeOutActive = _T
									bf.closeOutStartDist = bL
									bf.closeOutIsAI = a_.isAI(bp)
								end
								local bM = ba.reach(bf.closeOutIsAI)
								bK = _mx(1.8, _mn(bK, bM * 0.55))
							else
								if bf.closeOutActive then
									ba.learnClose(bf.closeOutIsAI, bf.closeOutStartDist or bL, bL)
									bf.closeOutActive = _F
								end
							end
							local bM = a_.flat(bu)
							local bN = _V3.zero
							if bM.Magnitude > (a2("GuardIgnoreSlow", _F) and 4.5 or 1.0) then
								bN = bM * _mc(bD, 0, 0.55)
							end
							local bO = bt + bN + bz * bK
							if bv < bf.mistakeUntil then
								bO = bO + bf.mistakeOffset
							end
							local bP = a_.flat(bO - bo.Position)
							local bQ = bP.Magnitude
							local bR = a2("GuardHoldGround", _T) and 0.85 or 0.35
							if bQ <= bR then
								bc.wantSprint("AutoGuard", _F)
								return _V3.zero
							end
							if a2("GuardAutoG", _T) then
								if bL <= (bK + 3.5) and bH then
									if (bv - bf.lastHoldGPulse) >= 0.35 then
										bf.lastHoldGPulse = bv
										a9.holdG(_T)
									end
								elseif (bv - bf.lastHoldGPulse) >= 0.45 and bf.lastHoldGPulse > 0 then
									a9.holdG(_F)
									bf.lastHoldGPulse = 0
								end
							end
							local bS = _tn(a2("GuardCatchUp", 7.0)) or 7.0
							local bT = a2("GuardSprint", _T) and (bQ >= bS or bf.closeOutActive)
							bc.wantSprint("AutoGuard", bT)
							local bU = _mc(_tn(a2("GuardSmooth", 1.0)) or 1.0, 0.25, 1.0) * _mc(bE, 0.4, 1.5)
							local bV = bP.Unit * _mc(bU, 0.2, 1.0)
							return bV
						end
						bc.add("AutoGuard", 50, bn)
						local function bo()
							if bf.guardRing and bf.guardRing.Parent then
								_pc(function()
									bf.guardRing:Destroy()
								end)
							end
							bf.guardRing = nil
							if bf.reachRing and bf.reachRing.Parent then
								_pc(function()
									bf.reachRing:Destroy()
								end)
							end
							bf.reachRing = nil
						end
						local function bp(bq, br, bs)
							local bt = bf[bq]
							if bt and bt.Parent then
								bt.Color = bs
								return bt
							end
							bt = _iw("Part")
							bt.Name = br
							bt.Shape = Enum.PartType.Cylinder
							bt.Anchored = _T
							bt.CanCollide = _F
							bt.CanQuery = _F
							bt.CanTouch = _F
							bt.Material = Enum.Material.Neon
							bt.Transparency = 0.68
							bt.Color = bs
							bt.Parent = aY
							bf[bq] = bt
							return bt
						end
						function bf.stepVisuals()
							local bq = a2("ShowGuardCoverage", _F)
							local br = a2("ShowContestReach", _F)
							local me = a_.me()
							local bs = a_.root(me)
							if not me or not bs or (not bq and not br) then
								bo()
								return
							end
							if bq then
								local bt = _tn(a2("GuardCoverageScale", 1.0)) or 1.0
								local bu = (_tn(a2("GuardDist", 4.5)) or 4.5) * _mc(bt, 0.5, 2.5)
								local bv = ba.current(me) or 0
								local bw = ba.color(bv)
								local bx = bp("guardRing", "KH_GuardCoverageRing", bw)
								local by = bu * 2
								bx.Size = _vn(0.08, by, by)
								bx.CFrame = _cf(bs.Position.X, bs.Position.Y - 2.75, bs.Position.Z) * _ca(0, 0, _mr(90))
							elseif bf.guardRing then
								_pc(function()
									bf.guardRing:Destroy()
								end)
								bf.guardRing = nil
							end
							if br then
								local bt = bf.guardTarget and a_.isAI(bf.guardTarget) or _F
								local bu = ba.reach(bt)
								local bv = bp("reachRing", "KH_ContestReachRing", _cr(90, 200, 255))
								local bw = bu * 2
								bv.Size = _vn(0.06, bw, bw)
								bv.CFrame = _cf(bs.Position.X, bs.Position.Y - 2.8, bs.Position.Z) * _ca(0, 0, _mr(90))
							elseif bf.reachRing then
								_pc(function()
									bf.reachRing:Destroy()
								end)
								bf.reachRing = nil
							end
						end
						local function bq(br)
							local me = a_.me()
							local bs = a_.root(me)
							if not me or not bs then
								return nil, nil, math.huge
							end
							if a2("BlockSkipWarmup", _T) and a_.warmup() then
								return nil, nil, math.huge
							end
							local bt = a2("BlockTeamCheck", _T)
							local bu, bv, bw = nil, nil, math.huge
							for _, ch in _ip(a_.courtCharacters()) do
								if ch ~= me and not a_.inVoid(ch) then
									if (not bt) or (not a_.sameTeam(me, ch)) then
										local bx = a_.root(ch)
										if bx and a_.hasBall(ch) and bi(a_.action(ch)) then
											local d = a_.flat(bx.Position - bs.Position).Magnitude
											if d <= br and d < bw then
												bu = ch
												bv = bx
												bw = d
											end
										end
									end
								end
							end
							return bu, bv, bw
						end
						local function br()
							if not a2("AutoBlock", _F) then
								bf.chaseDownActive = _F
								bc.remove("KH_ChaseDown")
								return
							end
							local me = a_.me()
							local bs = a_.root(me)
							if not me or not bs or a_.hasBall(me) then
								bf.chaseDownActive = _F
								bc.remove("KH_ChaseDown")
								return
							end
							local bt = _tn(a2("BlockRange", 12)) or 12
							local bu = a2("BlockChaseDown", _T)
							local bv = bu and (_tn(a2("BlockChaseRange", 22)) or 22) or bt
							local bw = _mx(bt, bv)
							local bx, by, bz = bq(bw)
							if not bx or not by then
								bf.chaseDownActive = _F
								bc.remove("KH_ChaseDown")
								return
							end
							local bA = os.clock()
							local cd = _tn(a2("BlockCooldown", 0.75)) or 0.75
							if bu and bz > bt and bz <= bv then
								bf.chaseDownActive = _T
								local bB = a_.flat(by.Position - bs.Position)
								bc.add("KH_ChaseDown", 85, function()
									if not bf.chaseDownActive then
										bc.wantSprint("KH_ChaseDown", _F)
										return nil
									end
									bc.wantSprint("KH_ChaseDown", _T)
									return bB.Magnitude > 0.1 and bB.Unit or nil
								end)
								return
							end
							bf.chaseDownActive = _F
							bc.remove("KH_ChaseDown")
							if bz <= bt and (bA - bf.lastBlockAt) >= cd then
								bf.lastBlockAt = bA
								local bB = _mc(_tn(a2("BlockDelay", 0.08)) or 0.08, 0, 0.45)
								local function bC()
									if not a2("AutoBlock", _F) then
										return
									end
									local bD = a_.root(a_.me())
									if bD and by and by.Parent then
										local bE = a_.flat(by.Position - bD.Position)
										if bE.Magnitude > 0.5 then
											bc.yours(bE.Unit)
										end
									end
									a9.jump(_T)
									_tkd(0.12, function()
										a9.jump(_F)
									end)
								end
								if bB <= 0.01 then
									bC()
								else
									_tkd(bB, bC)
								end
							end
						end
						local function bs(bt)
							local me = a_.me()
							local bu = a_.root(me)
							if not me or not bu then
								return nil, nil, math.huge
							end
							local bv, bw, bx = nil, nil, math.huge
							for _, by in _ip(a_.courtBalls()) do
								local bz = nil
								if by:IsA("BasePart") then
									bz = by.Position
								elseif by:IsA("Model") then
									local pp = by.PrimaryPart or by:FindFirstChildWhichIsA("BasePart")
									if pp then
										bz = pp.Position
									end
								end
								if bz then
									local bA = by:GetAttribute("Owner")
									local bB = (type(bA) == "string" and bA ~= "")
									if not bB then
										local d = a_.flat(bz - bu.Position).Magnitude
										if d <= bt and d < bx then
											bv = by
											bw = bz
											bx = d
										end
									end
								end
							end
							return bv, bw, bx
						end
						local function bt()
							if not a2("AutoRebound", _F) then
								bc.remove("KH_Rebound")
								return
							end
							local me = a_.me()
							local bu = a_.root(me)
							if not me or not bu or a_.hasBall(me) then
								bc.remove("KH_Rebound")
								return
							end
							local bv = _tn(a2("ReboundRange", 18)) or 18
							local bw, bx, by = bs(bv)
							if not bw or not bx then
								bc.remove("KH_Rebound")
								return
							end
							local bz = a2("ReboundChase", _T)
							if bz and by > 4.2 then
								local bA = a_.flat(bx - bu.Position)
								bc.add("KH_Rebound", 72, function()
									if not a2("AutoRebound", _F) or not bw.Parent then
										bc.wantSprint("KH_Rebound", _F)
										return nil
									end
									bc.wantSprint("KH_Rebound", by > 7.5)
									return bA.Magnitude > 0.1 and bA.Unit or nil
								end)
							else
								bc.remove("KH_Rebound")
							end
							local bA = a2("ReboundBoxOut", _F)
							if bA and by <= 12 then
								a9.holdG(_T)
							end
							local bB = bx.Y - bu.Position.Y
							local bC = os.clock()
							if
								by <= 11.5
								and bB >= 1.5
								and bB <= 15.0
								and (bC - bf.lastReboundAt) >= 0.75
								and not bf.pendingRebound
							then
								bf.pendingRebound = _T
								local bD = _mc(_tn(a2("ReboundDelay", 0.05)) or 0.05, 0, 0.4)
								_tkd(bD, function()
									bf.pendingRebound = _F
									if not a2("AutoRebound", _F) or a_.hasBall(a_.me()) then
										return
									end
									bf.lastReboundAt = os.clock()
									a9.jump(_T)
									_tkd(0.11, function()
										a9.jump(_F)
									end)
								end)
							end
						end
						local function bu()
							if not a2("AutoSteal", _F) then
								return
							end
							local me = a_.me()
							local bv = a_.root(me)
							if not me or not bv or a_.hasBall(me) then
								return
							end
							local bw = os.clock()
							local cd = _tn(a2("StealCooldown", 0.85)) or 0.85
							if (bw - bf.lastStealAt) < cd then
								return
							end
							local bx = _tn(a2("StealRange", 6.5)) or 6.5
							local by = a2("StealExposed", _T)
							for _, ch in _ip(a_.courtCharacters()) do
								if ch ~= me and not a_.sameTeam(me, ch) and a_.hasBall(ch) and not a_.inVoid(ch) then
									local bz = a_.root(ch)
									if bz then
										local d = a_.flat(bz.Position - bv.Position).Magnitude
										if d <= bx then
											local bA = a_.action(ch)
											local bB = (not by) or bj(bA) or (ch:GetAttribute("Ankles") == _T)
											if bB then
												bf.lastStealAt = bw
												local bC = a_.flat(bz.Position - bv.Position)
												if bC.Magnitude > 0.2 then
													bc.yours(bC.Unit)
												end
												a9.steal()
												break
											end
										end
									end
								end
							end
						end
						local function bv(bw)
							if not bw then
								return _V3.zero, nil
							end
							local bx = bw:IsA("BasePart") and bw or bw:FindFirstChildWhichIsA("BasePart")
							if not bx then
								return _V3.zero, nil
							end
							return bx.AssemblyLinearVelocity, bx.Position
						end
						local function bw()
							local bx = a2("AutoIntercept", _F)
							local by = a2("LaneSteal", _F)
							if not bx and not by then
								bc.remove("KH_LaneSteal")
								return
							end
							local me = a_.me()
							local bz = a_.root(me)
							if not me or not bz or a_.hasBall(me) then
								bc.remove("KH_LaneSteal")
								return
							end
							local bA = os.clock()
							local bB = _tn(a2("InterceptRange", 18)) or 18
							local bC = _tn(a2("LaneStealRange", 14)) or 14
							local bD = a2("InterceptEarly", _T)
							local bE = a2("InterceptAir", _F)
							if bx then
								for _, bF in _ip(a_.courtBalls()) do
									local bG, bH = bv(bF)
									local bI = bF:GetAttribute("Owner")
									local bJ = (bI == nil or bI == "") and bH ~= nil
									if bJ and (not bE or bG.Magnitude >= 14) then
										local bK = bG.Magnitude
										if bK >= 12 then
											local bL = bD and 0.24 or 0.14
											local bM = bH + bG * bL
											local bN = a_.flat(bH - bz.Position).Magnitude
											local bO = a_.flat(bM - bz.Position).Magnitude
											local bP = _mn(bN, bO)
											if bP <= bB then
												local bQ = a_.flat(bM - bz.Position)
												if bQ.Magnitude > 0.2 then
													bc.add("KH_LaneSteal", 90, function()
														bc.wantSprint("KH_LaneSteal", _T)
														return bQ.Unit
													end)
												end
												if bP <= 8.5 and (bA - bf.lastInterceptAt) >= 0.45 then
													bf.lastInterceptAt = bA
													a9.steal()
												end
												return
											end
										end
									end
								end
							end
							if by then
								local bF = nil
								local bG = nil
								local bH = {}
								for _, ch in _ip(a_.courtCharacters()) do
									if ch ~= me and not a_.sameTeam(me, ch) and not a_.inVoid(ch) then
										local r = a_.root(ch)
										if r then
											if a_.hasBall(ch) then
												bF = ch
												bG = r
											else
												_tin(bH, { char = ch, root = r })
											end
										end
									end
								end
								if bF and bG and #bH > 0 then
									local bI, bJ = nil, math.huge
									for _, bK in _ip(bH) do
										local bL = a_.flat(bK.root.Position - bG.Position)
										local bM = bL.Magnitude
										if bM > 6 then
											local bN = bG.Position + bL * 0.58
											local d = a_.flat(bN - bz.Position).Magnitude
											if d <= bC and d < bJ then
												bJ = d
												bI = bN
											end
										end
									end
									if bI then
										local bK = a_.flat(bI - bz.Position)
										if bK.Magnitude > 1.0 then
											bc.add("KH_LaneSteal", 65, function()
												bc.wantSprint("KH_LaneSteal", bK.Magnitude > 4.5)
												return bK.Unit
											end)
										else
											bc.remove("KH_LaneSteal")
										end
										if
											a2("InterceptPre", _F)
											and (bG:GetAttribute("Passing") == _T or bF:GetAttribute("Pass") == _T)
										then
											if (bA - bf.lastLaneStealAt) >= 0.55 then
												bf.lastLaneStealAt = bA
												a9.steal()
											end
										end
										return
									end
								end
							end
							bc.remove("KH_LaneSteal")
						end
						function bf.step()
							br()
							bt()
							bu()
							bw()
						end
						local bx = aP.BlockTab
						if bx then
							local by = nil
							local bz = nil
							local bA = nil
							local function bB()
								if not by and type(bx.AddGroupbox) == "function" then
									by = bx:AddGroupbox("Auto Guard Pro Tuning", "shield")
								end
								return by
							end
							local function bC()
								if not bz and type(bx.AddGroupbox) == "function" then
									bz = bx:AddGroupbox("Block / Rebound / Steal Tuning", "crosshair")
								end
								return bz
							end
							local function bD()
								if not bA and type(bx.AddGroupbox) == "function" then
									bA = bx:AddGroupbox("Guard & Contest Visuals", "eye")
								end
								return bA
							end
							local bE = {
								{ flag = "GuardMan", text = "Lock Man Assignment", def = _F },
								{ flag = "GuardSprint", text = "Sprint Catch-Up", def = _T },
								{ flag = "GuardCloseOut", text = "Adaptive Close-Out", def = _T },
								{ flag = "GuardHoldGround", text = "Hold Ground Deadzone", def = _T },
								{ flag = "GuardIgnoreSlow", text = "Ignore Slow Jitter", def = _F },
								{ flag = "GuardMistakes", text = "Human Mistake Jitter", def = _F },
								{ flag = "GuardCrossed", text = "Pause When Ankled", def = _T },
							}
							for _, bF in _ip(bE) do
								if a5(bF.flag) then
									local g = bB()
									if g then
										g:AddToggle(bF.flag, {
											Text = bF.text,
											Default = bF.def,
											Callback = function(bG)
												aO[bF.flag] = bG
											end,
										})
									end
								end
							end
							local bF = {
								{ flag = "GuardSag", text = "Off-Ball Sag Distance", def = 0, min = -2, max = 8, dec = 1, suf = "st" },
								{ flag = "GuardCreep", text = "On-Ball Creep Closer", def = 0, min = 0, max = 3, dec = 1, suf = "st" },
								{ flag = "GuardLead", text = "Velocity Lead Factor", def = 0.18, min = 0, max = 0.5, dec = 2, suf = "s" },
								{ flag = "GuardStrength", text = "Follow Strength", def = 1.0, min = 0.4, max = 1.5, dec = 2, suf = "x" },
								{ flag = "GuardCatchUp", text = "Sprint Threshold", def = 7.0, min = 3, max = 16, dec = 1, suf = "st" },
								{
									flag = "GuardCloseDist",
									text = "Close-Out Trigger Range",
									def = 6.5,
									min = 3,
									max = 14,
									dec = 1,
									suf = "st",
								},
								{
									flag = "GuardStanceDelay",
									text = "Target Switch Delay",
									def = 0.08,
									min = 0,
									max = 0.35,
									dec = 2,
									suf = "s",
								},
								{ flag = "GuardReaction", text = "Reaction Ring Buffer", def = 0.0, min = 0, max = 0.7, dec = 2, suf = "s" },
								{ flag = "GuardSmooth", text = "Stick Smoothing", def = 1.0, min = 0.25, max = 1.0, dec = 2, suf = "" },
							}
							for _, s in _ip(bF) do
								if a5(s.flag) then
									local g = bB()
									if g then
										g:AddSlider(s.flag, {
											Text = s.text,
											Default = s.def,
											Min = s.min,
											Max = s.max,
											Decimals = s.dec,
											Suffix = s.suf,
											Callback = function(bG)
												aO[s.flag] = bG
											end,
										})
									end
								end
							end
							local bG = {
								{ flag = "BlockChaseDown", text = "Chase-Down Block Sprint", def = _T },
								{ flag = "BlockSkipWarmup", text = "Skip Block In Warmup", def = _T },
								{ flag = "ReboundChase", text = "Chase Loose Rebounds", def = _T },
								{ flag = "ReboundBoxOut", text = "Hold G Box-Out", def = _F },
								{ flag = "StealExposed", text = "Steal Only Exposed Dribble", def = _T },
								{ flag = "InterceptPre", text = "Pre-Fire Lane Steal", def = _F },
								{ flag = "InterceptAir", text = "Intercept High-Speed Only", def = _F },
							}
							for _, bH in _ip(bG) do
								if a5(bH.flag) then
									local g = bC()
									if g then
										g:AddToggle(bH.flag, {
											Text = bH.text,
											Default = bH.def,
											Callback = function(bI)
												aO[bH.flag] = bI
											end,
										})
									end
								end
							end
							local bH = {
								{
									flag = "BlockChaseRange",
									text = "Chase-Down Max Range",
									def = 22,
									min = 10,
									max = 35,
									dec = 0,
									suf = "st",
								},
								{ flag = "BlockCooldown", text = "Block Cooldown", def = 0.75, min = 0.3, max = 2.0, dec = 2, suf = "s" },
								{ flag = "ReboundDelay", text = "Rebound Jump Delay", def = 0.05, min = 0, max = 0.35, dec = 2, suf = "s" },
								{ flag = "StealCooldown", text = "Steal Cooldown", def = 0.85, min = 0.35, max = 2.5, dec = 2, suf = "s" },
							}
							for _, s in _ip(bH) do
								if a5(s.flag) then
									local g = bC()
									if g then
										g:AddSlider(s.flag, {
											Text = s.text,
											Default = s.def,
											Min = s.min,
											Max = s.max,
											Decimals = s.dec,
											Suffix = s.suf,
											Callback = function(bI)
												aO[s.flag] = bI
											end,
										})
									end
								end
							end
							if a5("ShowGuardCoverage") then
								local vg = bD()
								if vg then
									vg:AddToggle("ShowGuardCoverage", {
										Text = "Show Guard Coverage Ring",
										Default = _F,
										Callback = function(bI)
											aO.ShowGuardCoverage = bI
											if not bI and not a2("ShowContestReach", _F) then
												bo()
											end
										end,
									})
								end
							end
							if a5("GuardCoverageScale") then
								local vg = bD()
								if vg then
									vg:AddSlider("GuardCoverageScale", {
										Text = "Coverage Ring Scale",
										Default = 1.0,
										Min = 0.5,
										Max = 2.5,
										Decimals = 2,
										Suffix = "x",
										Callback = function(bI)
											aO.GuardCoverageScale = bI
										end,
									})
								end
							end
							if a5("ShowContestReach") then
								local vg = bD()
								if vg then
									vg:AddToggle("ShowContestReach", {
										Text = "Show Contest Reach Ring",
										Default = _F,
										Callback = function(bI)
											aO.ShowContestReach = bI
											if not bI and not a2("ShowGuardCoverage", _F) then
												bo()
											end
										end,
									})
								end
							end
						end
						for _, by in _ip({
							"AutoGuard",
							"AutoBlock",
							"AutoRebound",
							"AutoSteal",
							"AutoIntercept",
							"LaneSteal",
						}) do
							a3(by)
							a6(by, function(bz)
								a3(by)
								aO[by] = bz
								if by == "AutoGuard" and not bz then
									bc.wantSprint("AutoGuard", _F)
									if bf.lastHoldGPulse > 0 then
										a9.holdG(_F)
										bf.lastHoldGPulse = 0
									end
								elseif by == "AutoBlock" and not bz then
									bf.chaseDownActive = _F
									bc.remove("KH_ChaseDown")
								elseif by == "AutoRebound" and not bz then
									bc.remove("KH_Rebound")
								elseif
									(by == "AutoIntercept" or by == "LaneSteal")
									and not a2("AutoIntercept", _F)
									and not a2("LaneSteal", _F)
								then
									bc.remove("KH_LaneSteal")
								end
							end)
						end
						bd:Give(function()
							bc.remove("AutoGuard")
							bc.remove("KH_ChaseDown")
							bc.remove("KH_Rebound")
							bc.remove("KH_LaneSteal")
							bo()
						end)
					end
					do
						local a9 = a4.Maid
						local a_ = a4.Stick
						local ba = a4.Dribble
						local bc = a4.Combos
						local bd = a4.PassLink
						local bf = a4.Defense
						if S and type(S.StepHooks) == "table" then
							_tin(S.StepHooks, function(bg)
								a1("PlayExt.Dribble.step", ba.step)
								a1("PlayExt.Combos.step", bc.step)
								a1("PlayExt.PassLink.step", bd.step)
								a1("PlayExt.Defense.step", bf.step)
								a1("PlayExt.Stick.step", a_.step)
							end)
						end
						if S and type(S.RenderHooks) == "table" then
							_tin(S.RenderHooks, function(bg)
								a1("PlayExt.Defense.stepVisuals", bf.stepVisuals)
							end)
						end
						if S and type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								a1("PlayExt.Maid.Clean", function()
									a9:Clean()
								end)
							end)
						end
					end
				end
			end)()
			if type(aL) == "function" then
				aL(aK)
			end
		end
		do
			local aL = (function()
				return function(aM)
					local aN = aM.Library
					local aO = aM.Window
					local aP = aM.Tabs or {}
					local S = aM.S or {}
					local aQ = aM.State or {}
					local aR = aM.Connections or {}
					local aS = aM.SavedOriginals or {}
					local aT = aM.safeCall
					local aU = aM.getFlag
					local aV = aM.clearConnection
					local aW = aM.invokeAero
					local aX = aM.getAeroService
					local aY = aM.tapKey
					local aZ = aM.hasBall
					local a0 = aM.findNearestHoop
					local a1 = aM.findLooseBall
					local a2 = aM.getOtherPlayersList
					local a3 = aM.computeNearestDefenderContest
					local a4 = aM.isPlayingAnimMatch
					local a5 = aM.applyGlide
					local a6 = aM.sendWebhookPayload
					local a7 = aM.serverHop
					local a8 = aM.getCharacter
					local a9 = aM.getRoot
					local a_ = aM.getHumanoid
					local ba = aM.getCamera
					local bc = aM.Players or game:GetService("Players")
					local bd = aM.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bf = aM.RunService or game:GetService("RunService")
					local bg = aM.UserInputService or game:GetService("UserInputService")
					local bh = aM.TeleportService or game:GetService("TeleportService")
					local bi = aM.HttpService or game:GetService("HttpService")
					local bj = aM.VirtualInputManager or game:GetService("VirtualInputManager")
					local bk = aM.VirtualUser or game:GetService("VirtualUser")
					local bl = aM.LocalPlayer or bc.LocalPlayer
					local bm = workspace
					local bn = nil
					_pc(function()
						bn = game:GetService("PathfindingService")
					end)
					local bo = aP.AutoPlayTab or aM.AutoPlayTab
					local bp = aP.SpotsTab or aM.SpotsTab
					local bq = aP.RecTab or aM.RecTab
					local br = aP.BadgeFarmTab or aM.BadgeFarmTab
					local bs = aP.PracticeTab or aM.PracticeTab
					local bt = aP.CombosTab or aM.CombosTab
					local bu = aP.MovementTab or aM.MovementTab
					aM.BotExt = aM.BotExt or {}
					local bv = aM.BotExt
					local bw = {}
					local bx = {}
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local function by(bz)
						if bz then
							_tin(bw, bz)
						end
						return bz
					end
					local function bz(fn)
						if type(fn) == "function" then
							_tin(bx, fn)
						end
					end
					local function bA(bB)
						if not aN then
							return _F
						end
						if aN.Options and aN.Options[bB] ~= nil then
							return _F
						end
						if aN.Toggles and aN.Toggles[bB] ~= nil then
							return _F
						end
						return _T
					end
					local function bB(bC, fn)
						if not aN or not aN.Options then
							return
						end
						local bD = aN.Options[bC]
						if type(bD) == "table" and type(bD.Callbacks) == "table" then
							_tin(bD.Callbacks, fn)
						end
					end
					local function bC(bD, bE, bF)
						if aQ[bD] ~= nil then
							aQ[bD] = bE
						end
						if aN and aN.Options then
							local bG = aN.Options[bD]
							if type(bG) == "table" and type(bG.SetValue) == "function" then
								_pc(bG.SetValue, bG, bE, bF)
							end
						end
					end
					local function bD(bE, bF, bG)
						if aN and type(aN.Notify) == "function" then
							_pc(
								aN.Notify,
								aN,
								{ Title = _ts(bE or "Katalyst"), Description = _ts(bF or ""), Time = bG or 3 }
							)
						end
					end
					local function bE(bF)
						if type(readfile) ~= "function" then
							return nil
						end
						local ok, bG = _pc(readfile, bF)
						if ok and type(bG) == "string" then
							return bG
						end
						return nil
					end
					local function bF(bG, bH)
						if type(writefile) ~= "function" then
							return _F
						end
						if type(makefolder) == "function" then
							_pc(makefolder, "KatalystHub")
							_pc(makefolder, "KatalystHub/PracticalBasketball")
						end
						local ok = _pc(writefile, bG, bH)
						return ok
					end
					local function bG(bH)
						if type(bH) ~= "string" or bH == "" then
							return nil
						end
						local ok, bI = _pc(bi.JSONDecode, bi, bH)
						if ok then
							return bI
						end
						return nil
					end
					local function bH(bI)
						local ok, bJ = _pc(bi.JSONEncode, bi, bI)
						if ok then
							return bJ
						end
						return nil
					end
					local function bI(v)
						if _tf(v) ~= "Vector3" then
							return _V3.zero
						end
						return _vn(v.X, 0, v.Z)
					end
					local function bJ(v)
						local f = bI(v)
						if f.Magnitude > 0.001 then
							return f.Unit
						end
						return _V3.zero
					end
					local function bK(a, b)
						if _tf(a) ~= "Vector3" or _tf(b) ~= "Vector3" then
							return math.huge
						end
						return _vn(a.X - b.X, 0, a.Z - b.Z).Magnitude
					end
					local bL = {
						GAME_ID = 7529591378,
						KINDS = { "Match", "Rec Lobby", "Blacktop Lobby", "Park", "Plaza", "Gym", "Menu" },
						PLACES = {
							[104645279125178] = "Match",
							[138505112166361] = "Match",
							[113883239895081] = "Match",
							[85576197307056] = "Match",
							[79672855812610] = "Rec Lobby",
							[78438427735992] = "Blacktop Lobby",
							[115491614485922] = "Park",
							[115776365257536] = "Plaza",
							[137939444694121] = "Gym",
							[119587547774646] = "Gym",
							[133311125103681] = "Gym",
							[80681221431821] = "Menu",
							[137269396533485] = "Menu",
							[106120159518740] = "Menu",
						},
					}
					function bL.isPractical()
						return game.GameId == bL.GAME_ID
					end
					function bL.kind(bM)
						local k = bL.PLACES[bM or game.PlaceId]
						return k or "Match"
					end
					function bL.getGamemode()
						if not bm then
							return nil
						end
						return bm:GetAttribute("Gamemode")
					end
					function bL.isGameOver()
						local bM = bL.getGamemode()
						if bM ~= "Rec" and bM ~= "Blacktop" then
							return _F
						end
						return bm:GetAttribute("GameOver") == _T
					end
					bv.Places = bL
					local bM = {
						THREE = 23.75,
						_hoopsCache = {},
						_courtsCache = {},
						_courtsCacheAt = -10,
						_myCourtCache = { at = -10, court = nil, avu = nil, team = nil },
						_charsCache = { at = -10, list = {} },
						_profileCache = nil,
						_movementTable = nil,
						_inputTable = nil,
						_inputLookedAt = -10,
						_lastShot = nil,
						_shotsSeen = _sm({}, { __mode = "k" }),
					}
					do
						local function bN()
							if not bm then
								return nil
							end
							return bm:FindFirstChild("Characters") or bm:FindFirstChild("Players") or bm
						end
						function bM.me()
							local bO = a8()
							if bO and bO.Parent then
								return bO
							end
							local bP = bN()
							if bP and bl then
								return bP:FindFirstChild(bl.Name)
							end
							return nil
						end
						function bM.root(bO)
							bO = bO or bM.me()
							if not bO then
								return nil
							end
							return bO:FindFirstChild("HumanoidRootPart") or bO.PrimaryPart
						end
						function bM.hum(bO)
							bO = bO or bM.me()
							if not bO then
								return nil
							end
							return bO:FindFirstChildOfClass("Humanoid")
						end
						function bM.action(bO)
							bO = bO or bM.me()
							if not bO then
								return ""
							end
							local bP = bO:GetAttribute("Action")
							return type(bP) == "string" and bP or ""
						end
						function bM.hand(bO)
							bO = bO or bM.me()
							if not bO then
								return "R"
							end
							local h = bO:GetAttribute("Hand")
							if h == "L" or h == "R" then
								return h
							end
							return "R"
						end
						function bM.stamina(bO)
							bO = bO or bM.me()
							if not bO then
								return 100
							end
							return _tn(bO:GetAttribute("Stamina")) or 100
						end
						function bM.hasBall(bO)
							bO = bO or bM.me()
							if not bO then
								return _F
							end
							if aZ(bO) then
								return _T
							end
							local bP = bO:FindFirstChild("Attributes")
							if bP and bP:FindFirstChild("Basketball") ~= nil then
								local b = bP.Basketball
								if b:IsA("ObjectValue") then
									return b.Value ~= nil
								end
								return _T
							end
							return _F
						end
						function bM.isAI(bO)
							if not bO or bO.Name == "InvisCharacter" then
								return _F
							end
							if bO:GetAttribute("IsAI") == _T or bO:GetAttribute("AI") == _T then
								return _T
							end
							return bc:FindFirstChild(bO.Name) == nil
						end
						function bM.guarding(bO)
							if not bO then
								return _F
							end
							if bO:GetAttribute("HoldingG") == _T then
								return _T
							end
							return bM.isAI(bO)
						end
						function bM.sameTeam(a, b)
							if not a or not b then
								return _F
							end
							local ta = a:GetAttribute("TeamIndex") or a:GetAttribute("Team")
							local tb = b:GetAttribute("TeamIndex") or b:GetAttribute("Team")
							if ta and tb and ta ~= 0 and ta ~= "0" then
								return ta == tb
							end
							local pa = bc:GetPlayerFromCharacter(a)
							local pb = bc:GetPlayerFromCharacter(b)
							if pa and pb and pa.Team ~= nil then
								return pa.Team == pb.Team
							end
							return _F
						end
						function bM.warmup()
							if not bm then
								return _F
							end
							if bm:GetAttribute("Warmup") == _T or bm:GetAttribute("InWarmup") == _T then
								return _T
							end
							local _, bO = bM.myCourt()
							if bO and bO:GetAttribute("StartedGame") == _F and bO:GetAttribute("Warmup") == _T then
								return _T
							end
							return _F
						end
						function bM.profile()
							if bM._profileCache and _rg(bM._profileCache, "Slots") then
								return bM._profileCache
							end
							if type(getgc) ~= "function" then
								return nil
							end
							local ok, bO = _pc(getgc, _T)
							if not ok or type(bO) ~= "table" then
								return nil
							end
							for _, bP in _ip(bO) do
								if type(bP) == "table" then
									local pd = _rg(bP, "ProfileData")
									if
										type(pd) == "table"
										and _rg(pd, "Coins") ~= nil
										and type(_rg(pd, "Slots")) == "table"
									then
										bM._profileCache = pd
										return pd
									end
								end
							end
							return nil
						end
						function bM.slot()
							local pd = bM.profile()
							if not pd or not pd.Slots then
								return nil
							end
							return pd.Slots[pd.Slot] or pd.Slots[_ts(pd.Slot)]
						end
						function bM.build()
							local sl = bM.slot()
							if type(sl) == "table" then
								return sl.Build or sl.Attributes or sl
							end
							return nil
						end
						function bM.moveDirection()
							if
								bM._movementTable and type(_rg(bM._movementTable, "lastMoveDirection")) == "userdata"
							then
								return _rg(bM._movementTable, "lastMoveDirection")
							end
							local bO = bM.hum()
							if bO then
								return bO.MoveDirection
							end
							return _V3.zero
						end
						function bM.proxy()
							if bM._movementTable then
								local pc = _rg(bM._movementTable, "ProxyCharacter")
								if _tf(pc) == "Instance" and pc.Parent then
									return pc, bM._movementTable
								end
							end
							if type(getgc) == "function" then
								local ok, bO = _pc(getgc, _T)
								if ok and type(bO) == "table" then
									for _, bP in _ip(bO) do
										if type(bP) == "table" then
											local pc = _rg(bP, "ProxyCharacter")
											if _tf(pc) == "Instance" and pc:IsA("BasePart") then
												bM._movementTable = bP
												return pc, bP
											end
										end
									end
								end
							end
							return bM.root(), nil
						end
						function bM.ballSpeed()
							local bO = bM.me()
							local sv = bO and bO:GetAttribute("ServerVelocity")
							if _tf(sv) ~= "Vector3" then
								local p = bM.proxy()
								sv = p and p.AssemblyLinearVelocity
							end
							if _tf(sv) == "Vector3" then
								return bI(sv).Magnitude
							end
							return 0
						end
						function bM.hoops()
							if #bM._hoopsCache > 0 then
								local bO = _T
								for _, bP in _ip(bM._hoopsCache) do
									if _tf(bP) ~= "Vector3" then
										bO = _F
										break
									end
								end
								if bO then
									return bM._hoopsCache
								end
								table.clear(bM._hoopsCache)
							end
							local bO = bm and bm:FindFirstChild("Hoops")
							if bO then
								for _, bP in _ip(bO:GetChildren()) do
									if bP:IsA("Model") then
										local bQ = bP:FindFirstChild("Goal", _T)
										local bR = bQ and bQ:IsA("BasePart") and bQ.Position
											or bP:GetBoundingBox().Position
										_tin(bM._hoopsCache, bR)
									elseif bP:IsA("BasePart") then
										_tin(bM._hoopsCache, bP.Position)
									end
								end
							end
							if #bM._hoopsCache == 0 then
								local bP = a0()
								if bP then
									_tin(bM._hoopsCache, bP)
								end
							end
							return bM._hoopsCache
						end
						function bM.rims()
							return bM.hoops()
						end
						function bM.nearestHoop(bO, bP)
							if not bO then
								local r = bM.root()
								bO = r and r.Position
							end
							if not bO then
								return nil, math.huge
							end
							local bQ, bR = nil, math.huge
							for _, bS in _ip(bM.hoops()) do
								local d = bP and bK(bO, bS) or (bO - bS).Magnitude
								if d < bR then
									bR = d
									bQ = bS
								end
							end
							if not bQ then
								return a0()
							end
							return bQ, bR
						end
						function bM.hoopDist(bO)
							local _, d = bM.nearestHoop(bO, _T)
							return d
						end
						function bM.inBox(bO, bP, bQ)
							if not bO or not bP then
								return _F
							end
							bQ = bQ or 0
							return bP.X >= (bO.minX - bQ)
								and bP.X <= (bO.maxX + bQ)
								and bP.Z >= (bO.minZ - bQ)
								and bP.Z <= (bO.maxZ + bQ)
						end
						local function bO(bP)
							if not bP then
								return nil
							end
							local bQ = {}
							local bR = {}
							for _, d in _ip(bP:GetDescendants()) do
								if d:IsA("BasePart") then
									local bS = d.Name:lower()
									if bS:find("floor") or bS:find("court") or bS:find("bound") or bS:find("wood") then
										_tin(bQ, d)
									end
								elseif d:FindFirstChild("Attributes") then
									_tin(bR, d)
								end
							end
							if #bQ == 0 and bP:IsA("Model") then
								local cf, sz = bP:GetBoundingBox()
								local bS, bT = cf.X - sz.X * 0.5, cf.X + sz.X * 0.5
								local bU, bV = cf.Z - sz.Z * 0.5, cf.Z + sz.Z * 0.5
								local bW = { minX = bS, maxX = bT, minZ = bU, maxZ = bV }
								return {
									model = bP,
									box = bW,
									halves = {},
									refs = bR,
									full = (sz.X > 65 or sz.Z > 65),
									top = 23.75,
									corner = 22,
								}
							end
							if #bQ == 0 then
								return nil
							end
							local bS, bT = math.huge, -math.huge
							local bU, bV = math.huge, -math.huge
							for _, p in _ip(bQ) do
								local bW = p.Size * 0.5
								bS = _mn(bS, p.Position.X - bW.X)
								bT = _mx(bT, p.Position.X + bW.X)
								bU = _mn(bU, p.Position.Z - bW.Z)
								bV = _mx(bV, p.Position.Z + bW.Z)
							end
							local bW = { minX = bS, maxX = bT, minZ = bU, maxZ = bV }
							local bX = bT - bS
							local bY = bV - bU
							local bZ = {}
							for _, b0 in _ip(bM.hoops()) do
								if bM.inBox(bW, b0, 10) then
									local b1 = (bS + bT) * 0.5
									local b2 = (bU + bV) * 0.5
									local b3
									if bX >= bY then
										b3 = _vn(b0.X < b1 and 1 or -1, 0, 0)
									else
										b3 = _vn(0, 0, b0.Z < b2 and 1 or -1)
									end
									local b4 = { minX = b0.X - 6.5, maxX = b0.X + 6.5, minZ = b0.Z - 6.5, maxZ = b0.Z
										+ 6.5 }
									_tin(bZ, { rim = b0, out = b3, box = bW, paint = b4 })
								end
							end
							return { model = bP, box = bW, halves = bZ, refs = bR, full = (bX > 65 or bY > 65), top = 23.75, corner = 22.0 }
						end
						function bM.courts()
							local bP = os.clock()
							if #bM._courtsCache == 0 and (bP - bM._courtsCacheAt) > 1.0 then
								bM._courtsCacheAt = bP
								local bQ = bm and bm:FindFirstChild("Map")
								local bR = bQ and bQ:FindFirstChild("Courts")
								if bR then
									for _, bS in _ip(bR:GetChildren()) do
										local ok, bT = _pc(bO, bS)
										if ok and bT and bT.box then
											_tin(bM._courtsCache, bT)
										end
									end
								end
							end
							return bM._courtsCache
						end
						function bM.myCourt()
							local bP = os.clock()
							if (bP - bM._myCourtCache.at) <= 0.05 then
								return bM._myCourtCache.court, bM._myCourtCache.avu, bM._myCourtCache.team
							end
							bM._myCourtCache.at = bP
							local bQ = bl and bl.Name or ""
							for _, bR in _ip(bM.courts()) do
								for _, bS in _ip(bR.refs or {}) do
									local bT = bS:FindFirstChild("Attributes")
									local bU = bT and bT:FindFirstChild("Players")
									if bU then
										for bV = 1, 2 do
											local bW = bU:FindFirstChild("Team" .. _ts(bV))
											if bW and bW:FindFirstChild(bQ) then
												bM._myCourtCache.court = bR
												bM._myCourtCache.avu = bS
												bM._myCourtCache.team = bV
												return bR, bS, bV
											end
										end
									end
								end
							end
							local bR = bM.root()
							if bR then
								for _, bS in _ip(bM.courts()) do
									if bM.inBox(bS.box, bR.Position, 6) then
										bM._myCourtCache.court = bS
										bM._myCourtCache.avu = nil
										bM._myCourtCache.team = nil
										return bS, nil, nil
									end
								end
							end
							bM._myCourtCache.court = nil
							bM._myCourtCache.avu = nil
							bM._myCourtCache.team = nil
							return nil, nil, nil
						end
						function bM.half(bP)
							local bQ = bM.myCourt()
							if bQ and bQ.halves then
								for _, h in _ip(bQ.halves) do
									if h.rim and bP and (h.rim - bP).Magnitude < 4 then
										return h
									end
								end
								return bQ.halves[1]
							end
							return nil
						end
						function bM.halfBox(bP)
							local bQ = bM.myCourt()
							if bQ then
								return bQ.box
							end
							return nil
						end
						function bM.inVoid(bP)
							local r = bM.root(bP)
							if not r then
								return _F
							end
							local bQ = bM.courts()
							if #bQ == 0 then
								return r.Position.Y < -200
							end
							for _, c in _ip(bQ) do
								for _, h in _pr(c.halves or {}) do
									if h.rim and r.Position.Y > (h.rim.Y - 30) then
										return _F
									end
								end
							end
							return r.Position.Y < -100
						end
						function bM.characters()
							local bP = os.clock()
							if (bP - bM._charsCache.at) <= 0.04 then
								return bM._charsCache.list
							end
							bM._charsCache.at = bP
							local bQ = {}
							local bR = {}
							local bS = bN()
							if bS then
								for _, bT in _ip(bS:GetChildren()) do
									if
										bT:IsA("Model")
										and bT.Name ~= "InvisCharacter"
										and bT.Name ~= "_ZHPracticeBot"
										and bT:FindFirstChild("HumanoidRootPart")
									then
										bR[bT] = _T
										_tin(bQ, bT)
									end
								end
							end
							for _, bT in _ip(bc:GetPlayers()) do
								if
									bT.Character
									and not bR[bT.Character]
									and bT.Character:FindFirstChild("HumanoidRootPart")
								then
									bR[bT.Character] = _T
									_tin(bQ, bT.Character)
								end
							end
							bM._charsCache.list = bQ
							return bQ
						end
						function bM.courtCharacters()
							local bP = bM.myCourt()
							local bQ = bM.characters()
							if not bP then
								return bQ
							end
							local bR = {}
							for _, ch in _ip(bQ) do
								local r = bM.root(ch)
								if r and bM.inBox(bP.box, r.Position, 8) then
									_tin(bR, ch)
								end
							end
							return #bR > 0 and bR or bQ
						end
						function bM.courtBalls()
							local bP = bm and bm:FindFirstChild("Basketballs")
							local bQ = bP and bP:GetChildren() or {}
							if #bQ == 0 then
								local b = a1()
								if b then
									_tin(bQ, b)
								end
							end
							local bR, bS = bM.myCourt()
							if not bR then
								return bQ
							end
							if bS and bS:FindFirstChild("Attributes") then
								local bT = bS.Attributes:FindFirstChild("Basketball")
								if bT and bT:IsA("ObjectValue") and bT.Value then
									return { bT.Value }
								end
							end
							local bT = {}
							for _, bU in _ip(bQ) do
								if bU:IsA("BasePart") and bM.inBox(bR.box, bU.Position, 6) then
									_tin(bT, bU)
								end
							end
							return bT
						end
						function bM.courtGame()
							local bP = bM.myCourt()
							if not bP then
								return nil
							end
							local bQ = bM.root()
							local bR = bQ and bM.nearestHoop(bQ.Position, _T)
							local bS = bR and bM.half(bR)
							return {
								full = bP.full,
								box = bP.box,
								front = bS and bS.box or bP.box,
								top = bP.top,
								corner = bP.corner,
								ballRim = bR,
							}
						end
						function bM.lastShot()
							return bM._lastShot
						end
					end
					bv.Court = bM
					local bN = { sending = _F, pressedAt = 0, holdingG = _F, sprinting = {} }
					do
						local function bO()
							local bP = os.clock()
							if bM._inputTable and type(_rg(bM._inputTable, "Shoot")) == "table" then
								return bM._inputTable
							end
							if (bP - bM._inputLookedAt) < 1.5 or type(getgc) ~= "function" then
								return nil
							end
							bM._inputLookedAt = bP
							local ok, bQ = _pc(getgc, _T)
							if ok and type(bQ) == "table" then
								for _, bR in _ip(bQ) do
									if type(bR) == "table" then
										local sh = _rg(bR, "Shoot")
										local jp = _rg(bR, "Jump")
										if
											type(sh) == "table"
											and type(jp) == "table"
											and type(_rg(sh, "Fire")) == "function"
										then
											bM._inputTable = bR
											return bR
										end
									end
								end
							end
							return nil
						end
						function bN.send(bP, ...)
							bN.sending = _T
							local bQ = bO()
							local bR = _F
							if bQ then
								local bS = _rg(bQ, bP)
								if type(bS) == "table" and type(_rg(bS, "Fire")) == "function" then
									local ok = _pc(bS.Fire, bS, ...)
									if ok then
										bR = _T
									end
								end
							end
							if not bR then
								aW("InputService", bP, ...)
							end
							bN.sending = _F
						end
						function bN.shoot(bP)
							bN.pressedAt = os.clock()
							bN.send("Shoot", bP or { Shoot = _T, Input = "E" })
						end
						function bN.releaseShot()
							bN.send("Shoot", { Shoot = _F })
							if bj then
								_pc(function()
									bj:SendKeyEvent(_F, Enum.KeyCode.E, _F, game)
								end)
							end
						end
						function bN.dribble(bP, bQ, bR)
							local bS = bM.me()
							local bT = bQ ~= _F and bS ~= nil and bS:GetAttribute("Sprinting") == _T
							bN.send("Dribble", bP, bT, bR or bM.moveDirection())
						end
						function bN.pass(bP, bQ)
							bN.send("Pass", { Player = bP, PassType = bQ or "Chest" })
						end
						function bN.holdG(on)
							on = on == _T
							if on ~= bN.holdingG then
								bN.holdingG = on
								bN.send("HoldG", { HoldingG = on })
								if bj then
									_pc(function()
										bj:SendKeyEvent(on, Enum.KeyCode.G, _F, game)
									end)
								end
							end
						end
						function bN.jump(bP)
							bN.send("Jump")
							aY(Enum.KeyCode.Space, bP or 0.05)
						end
						function bN.wantSprint(bP, bQ)
							local bR = next(bN.sprinting) ~= nil
							if bQ then
								bN.sprinting[bP] = _T
							else
								bN.sprinting[bP] = nil
							end
							local bS = next(bN.sprinting) ~= nil
							if bS ~= bR then
								bN.send("Sprint", bS)
								if bj then
									_pc(function()
										bj:SendKeyEvent(bS, Enum.KeyCode.LeftShift, _F, game)
									end)
								end
							end
						end
						function bN.clearAllSprint()
							table.clear(bN.sprinting)
							bN.send("Sprint", _F)
							if bj then
								_pc(function()
									bj:SendKeyEvent(_F, Enum.KeyCode.LeftShift, _F, game)
								end)
							end
						end
						function bN.firePrompt(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							local bQ = bP:IsA("ProximityPrompt") and bP
								or bP:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bQ then
								return _F
							end
							if type(fireproximityprompt) == "function" then
								local ok = _pc(fireproximityprompt, bQ)
								if ok then
									return _T
								end
							end
							return _F
						end
					end
					bv.Input = bN
					local bO = { drivers = {}, installed = _T, _lastActive = _F }
					do
						function bO.remove(bP)
							for i = #bO.drivers, 1, -1 do
								if bO.drivers[i].name == bP then
									_trm(bO.drivers, i)
								end
							end
						end
						function bO.add(bP, bQ, fn)
							bO.remove(bP)
							_tin(bO.drivers, { name = bP, priority = bQ or 10, fn = fn })
							table.sort(bO.drivers, function(a, b)
								return a.priority > b.priority
							end)
						end
						function bO.yours(bP)
							if _tf(bP) ~= "Vector3" then
								return _F
							end
							local bQ = bP.Magnitude
							local bR = bg and bg:GetLastInputType()
							local bS = (bR == Enum.UserInputType.Gamepad1) and 0.45 or 0.1
							return bQ > bS
						end
						function bO.fromWorld(bP)
							if _tf(bP) ~= "Vector3" or bP.Magnitude < 0.01 then
								return _V3.zero
							end
							local bQ = bJ(bP)
							return bQ
						end
						function bO.step()
							local bP = bM.hum()
							if not bP then
								return
							end
							local bQ = _V3.zero
							if bg then
								if bg:IsKeyDown(Enum.KeyCode.W) then
									bQ += _vn(0, 0, -1)
								end
								if bg:IsKeyDown(Enum.KeyCode.S) then
									bQ += _vn(0, 0, 1)
								end
								if bg:IsKeyDown(Enum.KeyCode.A) then
									bQ += _vn(-1, 0, 0)
								end
								if bg:IsKeyDown(Enum.KeyCode.D) then
									bQ += _vn(1, 0, 0)
								end
							end
							local bR = ba()
							local bS = bQ
							if bR and bQ.Magnitude > 0.01 then
								local bT = bI(bR.CFrame.LookVector)
								if bT.Magnitude < 0.05 then
									bT = bI(bR.CFrame.UpVector)
								end
								bT = bT.Unit
								local bU = _vn(-bT.Z, 0, bT.X)
								bS = (bU * bQ.X - bT * bQ.Z)
							end
							local bT = nil
							for _, bU in _ip(bO.drivers) do
								local ok, bV = _pc(bU.fn, bS)
								if ok and _tf(bV) == "Vector3" then
									bT = bV
									break
								end
							end
							if bT then
								bO._lastActive = _T
								bP:Move(bT, _F)
							elseif bO._lastActive then
								bO._lastActive = _F
								bP:Move(_V3.zero, _F)
							end
						end
					end
					bv.Stick = bO
					local bP = {
						book = {},
						closeout = { ai = { mean = 5.5, n = 0 }, human = { mean = 4.2, n = 0 } },
						_thresholds = { ai = { three = 34, mid = 38, rim = 44 }, human = { three = 38, mid = 42, rim = 48 } },
					}
					do
						function bP.bookOn(bQ)
							local bR = _tf(bQ) == "Instance" and bQ.Name or _ts(bQ or "Unknown")
							local bS = bP.book[bR]
							if not bS then
								bS = { moves = {}, plans = {}, shots = {}, reaches = 0, jumps = 0, was = "" }
								bP.book[bR] = bS
							end
							return bS
						end
						function bP.moveEntry(bQ, bR)
							local m = bQ.moves[bR]
							if not m then
								m = { tried = 0, broke = 0, beat = 0 }
								bQ.moves[bR] = m
							end
							return m
						end
						function bP.recordMoveTry(bQ, bR, bS, at)
							if bQ == _F or not bS then
								return
							end
							local bT = bP.bookOn(bS.char)
							local m = bP.moveEntry(bT, bR)
							m.tried += 1
							bT.pending = { name = bR, at = at }
						end
						function bP.planWeight(bQ, bR, bS)
							if bQ == _F or not bS then
								return 1
							end
							local bT = bP.book[bS.char.Name]
							local bU = bT and bT.plans[bR]
							if not bU then
								return 1
							end
							return _mc(1 + 0.3 * (bU.good - bU.bad), 0.35, 1.8)
						end
						function bP.shotThreshold(bQ, bR, bS)
							local bT = bR and bM.isAI(bR.char)
							local bU = bT and (bP._thresholds.ai[bS] or 40) or (bP._thresholds.human[bS] or 40)
							if bQ == _F or not bR then
								return bU
							end
							local bV = bP.book[bR.char.Name]
							local sh = bV and bV.shots and bV.shots[bS]
							if sh and sh.n > 0 then
								return (sh.sum + bU) / (sh.n + 1)
							end
							return bU
						end
						function bP.bookShot(bQ, bR, bS)
							local bT = bP.book[bR]
							if not bT then
								return
							end
							bT.shots = bT.shots or {}
							local sh = bT.shots[bQ] or { n = 0, sum = 0 }
							bT.shots[bQ] = sh
							sh.sum += bS
							sh.n += 1
							if sh.n > 5 then
								sh.sum *= 0.8
								sh.n *= 0.8
							end
						end
					end
					bv.Scout = bP
					local bQ = {
						on = _F,
						cfg = {
							drive = _T,
							shoot = _F,
							threes = _F,
							ankles = _T,
							post = _T,
							postChance = 40,
							combo = _F,
							antiSteal = _T,
							openDist = 8,
							dunk = _T,
							mid = _F,
							postFade = _T,
							postFadeChance = 50,
							postHop = _T,
							threeChance = 0,
							spotRange = 6,
							pass = _T,
							manD = _F,
							passChance = 35,
							screenChance = 20,
							moveChance = 100,
							skipWarmup = _T,
							adapt = _T,
							shotClockShot = _T,
							passTo = {},
							passMode = "Prefer Picked",
							edge = 1.5,
							moves = {
								{ name = "Hesitation", key = Enum.KeyCode.Z, code = "Hesitation", side = "hand" },
								{ name = "Crossover", key = Enum.KeyCode.X, code = "Crossover", side = "other" },
								{ name = "Between The Legs", key = Enum.KeyCode.C, code = "BetweenTheLegs", side = "other" },
								{ name = "Behind The Back", key = Enum.KeyCode.V, code = "BehindTheBack", side = "other" },
								{ name = "Spin", key = Enum.KeyCode.B, code = "Spin", side = "hand" },
								{ name = "Half Spin", key = Enum.KeyCode.N, code = "HalfSpin", side = "left" },
								{ name = "Step Back", key = Enum.KeyCode.Space, code = "StepBack", side = "back" },
								{ name = "Snatch Back", key = Enum.KeyCode.Q, code = "SnatchBack", side = "back" },
							},
							spots = { CornerL = _T, CornerR = _T, WingL = _T, WingR = _T, TopKey = _T, DunkerL = _T, DunkerR = _T },
						},
						move = nil,
						idle = nil,
						idleOk = _F,
						busyUntil = 0,
						acting = nil,
						screening = nil,
						pendingShot = nil,
						tripDribbles = 0,
						hadBallSince = 0,
						crossed = _F,
						inbounding = _F,
						rolls = {},
						mates = {},
						lastLog = "idle",
						nextTakeoverAt = 0,
						nextMoveAt = 0,
						nextPassAt = 0,
						nextPostAt = 0,
						warmupCache = { at = -10, paused = _F },
						_smoothMove = nil,
						_smoothAt = 0,
						_statusLbl = nil,
					}
					do
						if bo then
							local bR = bo:AddGroupbox("Offense & Shots", "crosshair")
							if bA("AP_ThreeChance") then
								bR:AddSlider("AP_ThreeChance", {
									Text = "Three-Point Frequency",
									Description = "How many trips look for a three (0% is off)",
									Default = 0,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										local n = _tn(v) or 0
										bQ.cfg.threeChance = n
										bQ.cfg.threes = n > 0
										bQ.cfg.shoot = n > 0 or bQ.cfg.mid
									end,
								})
							end
							if bA("AP_PostChance") then
								bR:AddSlider("AP_PostChance", {
									Text = "Post Up Frequency",
									Description = "How many trips it backs a defender down (0% is off)",
									Default = 40,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										local n = _tn(v) or 40
										bQ.cfg.postChance = n
										bQ.cfg.post = n > 0
									end,
								})
							end
							if bA("AP_PostFadeChance") then
								bR:AddSlider("AP_PostFadeChance", {
									Text = "Post Fade Frequency",
									Description = "How often a post up ends in a fade (0% is off)",
									Default = 50,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										local n = _tn(v) or 50
										bQ.cfg.postFadeChance = n
										bQ.cfg.postFade = n > 0
									end,
								})
							end
							if bA("AP_PostHop") then
								bR:AddToggle("AP_PostHop", {
									Text = "Post Hop Steps",
									Description = "Hop steps to the rim out of the post",
									Default = _T,
									Callback = function(v)
										bQ.cfg.postHop = v == _T
									end,
								})
							end
							if bA("AP_MoveChance") then
								bR:AddSlider("AP_MoveChance", {
									Text = "Dribble Move Rate",
									Description = "How many dribble moves a trip gets: 6 at 100%, 3 at 50%, 1 at 16% or less (0% is off)",
									Default = 100,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										bQ.cfg.moveChance = _tn(v) or 100
										bQ.cfg.ankles = bQ.cfg.moveChance > 0
									end,
								})
							end
							if bA("AP_Moves") then
								bR:AddToggle("AP_Moves", {
									Text = "Use Saved Combos",
									Description = "Dribbles with your set combos (Dribbling > Combos) when one's built",
									Default = _F,
									Callback = function(v)
										bQ.cfg.combo = v == _T
									end,
								})
							end
							if bA("AP_ShotClockShot") then
								bR:AddToggle("AP_ShotClockShot", {
									Text = "Shot Clock Desperation",
									Description = "Forces an open/fade shot when the shot clock is running out",
									Default = _T,
									Callback = function(v)
										bQ.cfg.shotClockShot = v == _T
									end,
								})
							end
							if bA("AP_OpenDist") then
								bR:AddSlider("AP_OpenDist", {
									Text = "Open Space Distance",
									Description = "Min defender distance to treat a jumper as open",
									Default = 8,
									Min = 4,
									Max = 16,
									Decimals = 1,
									Suffix = " studs",
									Callback = function(v)
										bQ.cfg.openDist = _tn(v) or 8
									end,
								})
							end
							local bS = bo:AddGroupbox("Passing, Screens & IQ", "users")
							if bA("AP_PassChance") then
								bS:AddSlider("AP_PassChance", {
									Text = "Pass Frequency",
									Description = "How often it passes to a teammate (0% is off)",
									Default = 35,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										local n = _tn(v) or 35
										bQ.cfg.passChance = n
										bQ.cfg.pass = n > 0
									end,
								})
							end
							if bA("AP_ScreenChance") then
								bS:AddSlider("AP_ScreenChance", {
									Text = "Screen Frequency",
									Description = "How often it sets a screen for the ball (0% is off)",
									Default = 20,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										bQ.cfg.screenChance = _tn(v) or 20
									end,
								})
							end
							if bA("AP_PassMode") then
								bS:AddDropdown("AP_PassMode", {
									Text = "Pass Mode",
									Description = "How the bot picks a teammate to pass to",
									Values = { "Prefer Picked", "Openest", "Closest" },
									Default = "Prefer Picked",
									Callback = function(v)
										bQ.cfg.passMode = v or "Prefer Picked"
									end,
								})
							end
							local function bT()
								local bU = {}
								local me = bM.me()
								for _, ch in _ip(bM.courtCharacters()) do
									if ch ~= me and ch.Name ~= "InvisCharacter" and me and bM.sameTeam(me, ch) then
										_tin(bU, ch.Name)
									end
								end
								for k, bV in _pr(bQ.cfg.passTo) do
									if bV and not _tfd(bU, k) then
										_tin(bU, k)
									end
								end
								table.sort(bU)
								return bU
							end
							if bA("AP_PassTo") then
								local bU = bS:AddDropdown("AP_PassTo", {
									Text = "Preferred Targets",
									Description = "Teammates to look for first when passing",
									Values = bT(),
									Multi = _T,
									Callback = function(bV)
										bQ.cfg.passTo = type(bV) == "table" and bV or {}
									end,
								})
								by(bc.PlayerAdded:Connect(function()
									if bU and bU.SetValues then
										_pc(bU.SetValues, bU, bT())
									end
								end))
								by(bc.PlayerRemoving:Connect(function()
									if bU and bU.SetValues then
										_pc(bU.SetValues, bU, bT())
									end
								end))
							end
							if bA("AP_ManD") then
								bS:AddToggle("AP_ManD", {
									Text = "Auto Defense",
									Description = "Guards whoever has the ball and contests/blocks shots",
									Default = _F,
									Callback = function(v)
										bQ.cfg.manD = v == _T
										if v and bQ.on then
											bC("AutoGuard", _T)
											bC("AutoBlock", _T)
										end
									end,
								})
							end
							if bA("AP_AntiSteal") then
								bS:AddToggle("AP_AntiSteal", {
									Text = "Anti-Steal Protect",
									Description = "Protects or moves the ball when reachers crowd you",
									Default = _T,
									Callback = function(v)
										bQ.cfg.antiSteal = v == _T
									end,
								})
							end
							if bA("AP_SkipWarmup") then
								bS:AddToggle("AP_SkipWarmup", {
									Text = "Skip Warmup",
									Description = "Pauses bot actions during pre-game warmup",
									Default = _T,
									Callback = function(v)
										bQ.cfg.skipWarmup = v == _T
									end,
								})
							end
							if bA("AP_Adapt") then
								bS:AddToggle("AP_Adapt", {
									Text = "Adaptive Scouting",
									Description = "Learns defender closeouts and move reactions each trip",
									Default = _T,
									Callback = function(v)
										bQ.cfg.adapt = v == _T
									end,
								})
							end
							bQ._statusLbl = bS:AddLabel("Bot: idle")
						end
						local bR = {
							["Hesitation"] = 3.5,
							["Crossover"] = 4.5,
							["Between The Legs"] = 4.5,
							["Behind The Back"] = 5.0,
							["Spin"] = 5.5,
							["Half Spin"] = 4.5,
							["Step Back"] = 6.0,
							["Snatch Back"] = 5.0,
						}
						function bQ:log(bS)
							self.lastLog = _ts(bS or "")
							if self._statusLbl and self._statusLbl.SetText then
								_pc(self._statusLbl.SetText, self._statusLbl, "Bot: " .. self.lastLog)
							end
						end
						function bQ:isWarmupPaused()
							if not self.cfg.skipWarmup then
								return _F
							end
							local bS = os.clock()
							if (bS - self.warmupCache.at) > 0.25 then
								self.warmupCache.at = bS
								self.warmupCache.paused = bM.warmup() == _T
							end
							return self.warmupCache.paused
						end
						function bQ:clampInCourt(bS)
							local g = bM.courtGame()
							local bT = nil
							if g then
								if g.full and self.crossed and g.front then
									bT = g.front
								elseif g.box then
									bT = g.box
								else
									bT = bM.halfBox(bS)
								end
							else
								bT = bM.halfBox(bS)
							end
							if not bT then
								return bS
							end
							local bU = self.cfg.edge or 1.5
							return _vn(
								_mc(bS.X, bT.minX + bU, bT.maxX - bU),
								bS.Y,
								_mc(bS.Z, bT.minZ + bU, bT.maxZ - bU)
							)
						end
						function bQ:room(bS, bT)
							local bU = bM.halfBox(bS)
							if not bU or _tf(bT) ~= "Vector3" or bT.Magnitude < 0.05 then
								return 12
							end
							local u = bJ(bT)
							local bV = 20
							if u.X > 0.05 then
								bV = _mn(bV, (bU.maxX - bS.X) / u.X)
							end
							if u.X < -0.05 then
								bV = _mn(bV, (bS.X - bU.minX) / -u.X)
							end
							if u.Z > 0.05 then
								bV = _mn(bV, (bU.maxZ - bS.Z) / u.Z)
							end
							if u.Z < -0.05 then
								bV = _mn(bV, (bS.Z - bU.minZ) / -u.Z)
							end
							return _mx(0, bV)
						end
						function bQ:sideOf(bS)
							if bS.name == "Half Spin" then
								return "left"
							end
							local bT = (self.hand or "R") ~= "L"
							if bS.side == "hand" then
								return bT and "right" or "left"
							elseif bS.side == "other" then
								return bT and "left" or "right"
							end
							return bS.side
						end
						function bQ:fits(bS, bT, bU, bV)
							local bW = (bR[bS.name] or 3) + 6 * (_mx(self.reach or 1, 1) - 1) + 0.5
							local bX = self:sideOf(bS)
							if bX == "right" or bX == "left" then
								local v = (bX == "right") and bU or -bU
								return self:room(bT, v) >= bW
							elseif bX == "back" then
								return self:room(bT, -bV) >= bW
							end
							return _mn(self:room(bT, bU), self:room(bT, -bU)) >= bW
						end
						function bQ:beyondArc(bS, bT, bU, bV, bW)
							local g = bM.courtGame()
							bW = bW or 0
							if g then
								local bX = bI(bS - bT)
								if bX.Magnitude > (g.top + bW) then
									return _T
								end
								if _ma(bX:Dot(bV)) > (g.corner + bW) then
									return _T
								end
								return _F
							end
							return bK(bS, bT) > (bM.THREE + bW)
						end
						function bQ:stepBackBlocked(bS, bT, dt)
							if (self.cfg.threeChance or 0) <= 0 then
								return _F
							end
							local bU, bV = self:zone(bS)
							if not bU then
								return _F
							end
							if bT then
								return self:beyondArc(bS + bT * (dt or 0), bU, nil, bV, -0.75)
							end
							return self:beyondArc(bS, bU, nil, bV, -1.5)
						end
						function bQ:dribbleCap()
							local mc = self.cfg.moveChance or 100
							if not self.cfg.ankles or mc <= 0 then
								return 0
							end
							return _mx(1, math.ceil((mc / 100) * 6))
						end
						function bQ:canDribble(bS, bT)
							local bU = self.tripDribbles or 0
							local bV = self:dribbleCap()
							if bT and bU == 0 then
								return bV > 0
							end
							return (bU + (bS or 1)) <= bV
						end
						function bQ:addDribble(bS)
							self.tripDribbles = (self.tripDribbles or 0) + (bS or 1)
						end
						function bQ:roll(bS, bT, bU, bV)
							local r = self.rolls[bS]
							if not r or r.untilT <= bT then
								r = { untilT = bT + (bV or 2.0), yes = math.random(100) <= (bU or 100) }
								self.rolls[bS] = r
							end
							return r.yes
						end
						function bQ:laneClear(bS, bT, bU)
							local bV = bI(bT - bS)
							local bW = bV.Magnitude
							if bW < 0.5 then
								return _T
							end
							local bX = bV / bW
							for _, bY in _ip(bU) do
								local bZ = bI(bY.pos - bS)
								local b0 = bZ:Dot(bX)
								if b0 > 0 and b0 < bW then
									if (bZ - bX * b0).Magnitude < 4.0 then
										return _F
									end
								end
							end
							return _T
						end
						function bQ:crowded(bS, bT, bU, bV)
							for _, bW in _ip(bU) do
								local bX = bI(bW.pos - bS)
								local d = bX.Magnitude
								if d < 4.0 then
									return _T
								end
								if d < (bV or 10) and d > 0.1 and bX.Unit:Dot(bT) > 0.2 then
									return _T
								end
							end
							return _F
						end
						function bQ:passReach()
							local b = bM.build()
							if b then
								return 22 + (b.PassAccuracy or 50) * 0.45
							end
							return 45
						end
						function bQ:bestPassTarget(bS, bT)
							local bU, bV = nil, nil
							local bW = self:passReach()
							for _, bX in _ip(self.mates or {}) do
								local bY = bK(bX.pos, bS)
								if bY < _mx(70, bW) then
									local bZ = 40
									for _, b0 in _ip(bT) do
										bZ = _mn(bZ, bK(b0.pos, bX.pos))
									end
									local b0 = self.cfg.passMode or "Prefer Picked"
									local b1 = 0
									if
										b0 == "Prefer Picked"
										and type(self.cfg.passTo) == "table"
										and bX.char
										and self.cfg.passTo[bX.char.Name]
									then
										b1 = 25
									elseif b0 == "Closest" then
										b1 = -bY * 0.6
									end
									local b2 = bZ - bY * 0.15 + b1
									if not bU or b2 > bU then
										bU = b2
										bV = bX
									end
								end
							end
							return bV
						end
						function bQ:spots()
							return self.cfg.spots
						end
						function bQ:spotPos(bS, bT, bU, bV)
							local bW = bV or _vn(-bU.Z, 0, bU.X)
							if bS == "CornerL" then
								return self:clampInCourt(bT + bU * 4 - bW * 23)
							elseif bS == "CornerR" then
								return self:clampInCourt(bT + bU * 4 + bW * 23)
							elseif bS == "WingL" then
								return self:clampInCourt(bT + bU * 19 - bW * 17)
							elseif bS == "WingR" then
								return self:clampInCourt(bT + bU * 19 + bW * 17)
							elseif bS == "TopKey" then
								return self:clampInCourt(bT + bU * 25.5)
							elseif bS == "DunkerL" then
								return self:clampInCourt(bT + bU * 5 - bW * 8)
							elseif bS == "DunkerR" then
								return self:clampInCourt(bT + bU * 5 + bW * 8)
							end
							return self:clampInCourt(bT + bU * 22)
						end
						function bQ:bestSpot(bS, bT, bU, bV, bW)
							local bX, bY = nil, nil
							for bZ, b0 in _pr(self.cfg.spots) do
								if b0 then
									local b1 = self:spotPos(bZ, bT, bU, bV)
									local b2 = 35
									for _, b3 in _ip(bW) do
										b2 = _mn(b2, bK(b3.pos, b1))
									end
									for _, b3 in _ip(self.mates or {}) do
										b2 = _mn(b2, bK(b3.pos, b1) * 0.8)
									end
									local b3 = b2 - bK(b1, bS) * 0.15
									if not bX or b3 > bX then
										bX = b3
										bY = bZ
									end
								end
							end
							return bY
						end
						function bQ:zone(bS)
							local bT = bM.rims()
							local bU, bV = nil, math.huge
							for _, bW in _ip(bT) do
								local d = bK(bW, bS)
								if d < bV then
									bV = d
									bU = bW
								end
							end
							if not bU then
								return nil, nil, math.huge
							end
							local bW = bM.half(bU)
							local bX = bW and bW.out or nil
							if not bX then
								local bY = bI(bS - bU)
								bX = bY.Magnitude > 0.5 and bY.Unit or _vn(1, 0, 0)
							end
							return bU, bX, bV
						end
						function bQ:inPaint(bS)
							local bT = self:zone(bS)
							if not bT then
								return _F
							end
							local bU = bM.half(bT)
							if bU and bU.paint then
								local p = bU.paint
								return bS.X > (p.minX - 1.5)
									and bS.X < (p.maxX + 1.5)
									and bS.Z > (p.minZ - 1.5)
									and bS.Z < (p.maxZ + 1.5)
							end
							return bK(bT, bS) < 10
						end
						function bQ:act(bS, fn, bT)
							local bU = os.clock()
							self.busyUntil = bU + (bT or 0.4)
							self.acting = (bT or 0) >= 0.6 and { at = bU, seen = _F } or nil
							self.move = nil
							self:log(bS)
							_tks(function()
								aT("AutoPlayAct:" .. bS, fn)
							end)
						end
						function bQ:stopActing()
							self.move = nil
							bN.holdG(_F)
							bN.wantSprint("autoplay", _F)
							if self.screening and self.screening.on then
								bN.send("Screen", _F)
							end
							self.screening = nil
						end
						function bQ:checkTakeover(bS, me)
							if not aU("AutoTakeover", _F) then
								return
							end
							if (bS - self.nextTakeoverAt) < 1.2 then
								return
							end
							local bT = me:GetAttribute("TakeoverReady") == _T
								or (_tn(me:GetAttribute("TakeoverProgress")) or 0) >= 100
								or (_tn(me:GetAttribute("Takeover")) or 0) >= 100
							if bT and me:GetAttribute("InTakeover") ~= _T then
								self.nextTakeoverAt = bS
								bN.send("Takeover", _T)
								aY(Enum.KeyCode.T, 0.05)
								self:log("activating takeover")
							end
						end
						function bQ:executeShoot(bS, bT, bU, bV)
							local bW = os.clock()
							self.pendingShot =
								{ kind = bT or "mid", on = bU and bU.char and bU.char.Name or "open", at = bW }
							self:act(bS, function()
								local bX = bM.root()
								local bY = self:zone(bX and bX.Position or _V3.zero)
								if bX and bY then
									local bZ = bJ(bY - bX.Position)
									if bZ.Magnitude > 0.05 then
										bX.CFrame = _CF.lookAt(bX.Position, bX.Position + (bV and -bZ or bZ))
									end
								end
								bN.shoot({ Shoot = _T, Input = "E", UseSpace = _F, Sprint = _F })
								_tkw(0.45)
								if not aU("PerfectTiming", _F) then
									bN.releaseShot()
								end
							end, 0.75)
						end
						function bQ:executeDribbleMove(bS, bT, bU)
							self:addDribble(1)
							self.nextMoveAt = bU + 0.42
							bP.recordMoveTry(self.cfg.adapt, bS.name, bT, bU)
							self:act("move: " .. bS.name, function()
								bN.wantSprint("autoplay", _T)
								bN.dribble(bS.code, _T, self.move)
								if bS.key then
									aY(bS.key, 0.04)
								end
							end, 0.36)
						end
						function bQ:step(dt)
							if not aU("AutoPlay", _F) then
								if self.on then
									self.on = _F
									self:stopActing()
								end
								return
							end
							self.on = _T
							aV("AutoPlay")
							local bS = os.clock()
							if self:isWarmupPaused() then
								self:stopActing()
								self:log("warmup paused")
								return
							end
							local me = bM.me()
							local bT = me and bM.root(me)
							if not me or not bT or bM.inVoid(me) then
								self:stopActing()
								return
							end
							self:checkTakeover(bS, me)
							if self.pendingShot then
								local ls = bM.lastShot()
								if ls and self.pendingShot.at <= ls.at then
									bP.bookShot(self.pendingShot.kind, self.pendingShot.on, ls.contest or 0)
									self:log(
										self.pendingShot.kind
											.. " came back "
											.. _mf((ls.contest or 0) + 0.5)
											.. "% covered"
									)
									self.pendingShot = nil
								elseif (bS - self.pendingShot.at) > 5 then
									self.pendingShot = nil
								end
							end
							if bS < self.busyUntil then
								return
							end
							local bU = {}
							local bV = {}
							for _, ch in _ip(bM.courtCharacters()) do
								if ch ~= me then
									local r = bM.root(ch)
									if r then
										local bW = { char = ch, root = r, pos = r.Position }
										if bM.sameTeam(me, ch) then
											_tin(bV, bW)
										else
											_tin(bU, bW)
										end
									end
								end
							end
							self.mates = bV
							local bW = bT.Position
							local bX, bY, bZ = self:zone(bW)
							if not bX then
								return
							end
							local b0 = bJ(bX - bW)
							local b1 = _vn(-bY.Z, 0, bY.X)
							self.hand = bM.hand(me)
							local b2, b3 = nil, math.huge
							for _, d in _ip(bU) do
								local b4 = bK(d.pos, bW)
								if b4 < b3 then
									b3 = b4
									b2 = d
								end
							end
							local b4 = _tn(bm:GetAttribute("ShotClock")) or 24
							local b5 = self:beyondArc(bW, bX, nil, bY, 0)
							local b6 = a3() or 0
							if bM.hasBall(me) then
								if self.hadBallSince == 0 then
									self.hadBallSince = bS
									self.tripDribbles = 0
								end
								if self.screening and self.screening.on then
									bN.send("Screen", _F)
									self.screening = nil
								end
								bN.holdG(_F)
								if self.cfg.shotClockShot and b4 > 0 and b4 <= 3.0 then
									if bZ <= 10 then
										self:executeShoot("finish (shot clock)", "rim", b2, _F)
									elseif b6 > 35 then
										self:executeShoot("shot clock fadeaway", "mid", b2, _T)
									else
										self:executeShoot("shot clock jumper", b5 and "three" or "mid", b2, _F)
									end
									return
								end
								if self.cfg.antiSteal and b2 and b3 < 4.5 and (bS - self.nextPassAt) > 1.0 then
									if
										self.cfg.pass
										and #bV > 0
										and self:roll("antiStealPass", bS, self.cfg.passChance, 1.8)
									then
										local b7 = self:bestPassTarget(bW, bU)
										if b7 and b7.char then
											self.nextPassAt = bS
											self:act("pass to " .. b7.char.Name, function()
												bN.pass(b7.char.Name, "Chest")
											end, 0.45)
											return
										end
									end
								end
								local b7 = (aU("AP_ThreeChance", self.cfg.threeChance) or 0) > 0
								local b8 = (aU("AP_MidChance", 35) or 0) > 0
								if
									b5
									and b7
									and b3 >= (self.cfg.openDist or 8)
									and b6 <= bP.shotThreshold(self.cfg.adapt, b2, "three")
								then
									if self:roll("takeThree", bS, aU("AP_ThreeChance", 0), 1.5) then
										self:executeShoot("open three", "three", b2, _F)
										return
									end
								elseif
									not b5
									and bZ > 12
									and bZ <= 22
									and b8
									and b3 >= (self.cfg.openDist or 8)
									and b6 <= bP.shotThreshold(self.cfg.adapt, b2, "mid")
								then
									if self:roll("takeMid", bS, aU("AP_MidChance", 35), 1.5) then
										self:executeShoot("open midrange", "mid", b2, _F)
										return
									end
								end
								if bZ <= 11.5 then
									if self:crowded(bW, b0, bU, 6.5) and b6 > 52 then
										if
											self.cfg.post
											and (bS - self.nextPostAt) > 1.2
											and self:roll("postClose", bS, self.cfg.postChance, 2.0)
										then
											self.nextPostAt = bS
											self:log("walled off in close: post up")
											bN.holdG(_T)
											self.move = -bY
											_tkd(0.45, function()
												if not self.on or not bM.hasBall() then
													bN.holdG(_F)
													return
												end
												if
													self.cfg.postFade
													and self:roll("postFade", os.clock(), self.cfg.postFadeChance, 2.0)
												then
													bN.holdG(_F)
													self:executeShoot("post fadeaway", "mid", b2, _T)
												else
													bN.holdG(_F)
													self:executeShoot("post finish", "rim", b2, _F)
												end
											end)
											self.busyUntil = bS + 0.55
											return
										end
										self:log("smothered at the rim: taking it back out")
										self.move = bY
										bN.wantSprint("autoplay", _T)
										return
									end
									local b9 = aU("AP_DriveDunk", 50)
									if self.cfg.dunk and self:roll("dunkRoll", bS, b9, 1.0) then
										bN.wantSprint("autoplay", _T)
										self:executeShoot("driving dunk", "rim", b2, _F)
									else
										bN.wantSprint("autoplay", _F)
										self:executeShoot("driving layup", "rim", b2, _F)
									end
									return
								end
								local b9 = self:laneClear(bW, bX - b0 * 6, bU)
								if b9 then
									self:log("driving lane open")
									bN.wantSprint("autoplay", _T)
									self.move = b0
									return
								end
								if self:canDribble(1, _T) and bS >= self.nextMoveAt then
									if
										self.cfg.combo
										and aQ.RecordedMacro
										and #aQ.RecordedMacro > 0
										and bv.Macro
										and bv.Macro.playOnce
									then
										self:addDribble(2)
										self.nextMoveAt = bS + 1.0
										self:act("combo move", function()
											bv.Macro.playOnce()
										end, 0.8)
										return
									end
									local b_ = {}
									for _, mv in _ip(self.cfg.moves) do
										if
											mv.name ~= "Step Back"
											and mv.name ~= "Snatch Back"
											and self:fits(mv, bW, b1, b0)
										then
											_tin(b_, mv)
										end
									end
									if #b_ > 0 then
										local ca = b_[math.random(#b_)]
										self.move = b0
										self:executeDribbleMove(ca, b2, bS)
										return
									end
								end
								if
									self.cfg.pass
									and #bV > 0
									and (bS - self.nextPassAt) > 1.8
									and self:roll("passCheck", bS, self.cfg.passChance, 2.0)
								then
									local b_ = self:bestPassTarget(bW, bU)
									if b_ and b_.char then
										self.nextPassAt = bS
										self:act("pass to " .. b_.char.Name, function()
											bN.pass(b_.char.Name, "Chest")
										end, 0.45)
										return
									end
								end
								local b_ = (_mf(bS) % 2 == 0) and 1 or -1
								self.move = bJ(b0 + b1 * (0.65 * b_))
								bN.wantSprint("autoplay", _T)
								self:log("probing defense")
								return
							end
							self.hadBallSince = 0
							self.tripDribbles = 0
							local b7 = _F
							local b8 = nil
							for _, m in _ip(bV) do
								if bM.hasBall(m.char) then
									b7 = _T
									b8 = m
									break
								end
							end
							if b7 and b8 then
								bN.holdG(_F)
								local b9 = (self.cfg.screenChance or 0) > 0
									and self:roll("screenRoll", bS, self.cfg.screenChance, 3.0)
								if b9 and bK(b8.pos, bW) < 28 then
									local b_ = bJ(bX - b8.pos)
									local ca = self:clampInCourt(b8.pos + b_ * 4.5)
									local cb = bK(ca, bW)
									if cb > 2.2 then
										self.move = bJ(ca - bW)
										bN.wantSprint("autoplay", _T)
										self:log("setting screen for " .. b8.char.Name)
									else
										self.move = _V3.zero
										bN.wantSprint("autoplay", _F)
										if not self.screening or not self.screening.on then
											self.screening = { on = _T, at = bS }
											bN.send("Screen", _T)
										end
										self:log("screening for " .. b8.char.Name)
									end
									return
								elseif self.screening and self.screening.on then
									bN.send("Screen", _F)
									self.screening = nil
								end
								local b_ = self:bestSpot(bW, bX, bY, b1, bU)
								if b_ then
									local ca = self:spotPos(b_, bX, bY, b1)
									local cb = bK(ca, bW)
									if cb > (self.cfg.spotRange or 6) * 0.45 then
										self.move = bJ(ca - bW)
										bN.wantSprint("autoplay", cb > 8)
										self:log("making room: to " .. b_)
									else
										self.move = _V3.zero
										bN.wantSprint("autoplay", _F)
										self:log("spaced at " .. b_)
									end
								end
								return
							end
							local b9, b_ = a1()
							if b9 and b_ < 38 then
								bN.holdG(_F)
								local ca = aU("AP_ReboundDelay", 0.15)
								if b9.Position.Y > (bW.Y + 4.5) and b_ <= 18 then
									if (bS - (self._lastRebAt or 0)) > (0.55 + ca) then
										self._lastRebAt = bS
										_tkd(ca, function()
											if self.on and not bM.hasBall() then
												bN.jump(0.05)
											end
										end)
										self:log("rebound jump")
									end
								end
								if b_ > 2.0 then
									self.move = bJ(b9.Position - bW)
									bN.wantSprint("autoplay", _T)
									self:log("chasing loose ball")
									return
								end
							end
							local ca = nil
							local cb = math.huge
							for _, d in _ip(bU) do
								if bM.hasBall(d.char) then
									ca = d
									break
								end
								local dd = bK(d.pos, bW)
								if dd < cb then
									cb = dd
									ca = d
								end
							end
							if ca then
								local cc = ca.pos + bJ(bX - ca.pos) * aU("GuardDist", 5)
								local ce = bI(cc - bW)
								if ce.Magnitude > 1.4 then
									self.move = ce.Unit
									bN.wantSprint("autoplay", ce.Magnitude > 6.5)
									bN.holdG(ce.Magnitude < 6.0)
								else
									self.move = _V3.zero
									bN.wantSprint("autoplay", _F)
									bN.holdG(_T)
								end
								self:log("guarding " .. ca.char.Name)
							else
								self.move = nil
								bN.wantSprint("autoplay", _F)
								bN.holdG(_F)
							end
						end
						bO.add("autoplay", 25, function(bS)
							if not bQ.on or not bQ.move then
								bQ._smoothMove = nil
								return nil
							end
							if bO.yours(bS) then
								bQ._smoothMove = nil
								return nil
							end
							local bT = bO.fromWorld(bQ.move)
							local bU = os.clock()
							if bQ._smoothMove then
								local bV = _mc(1 - math.exp(-(bU - bQ._smoothAt) / 0.08), 0, 1)
								bT = bQ._smoothMove:Lerp(bT, bV)
							end
							bQ._smoothMove = bT
							bQ._smoothAt = bU
							return bT
						end)
						bB("AutoPlay", function(bS)
							if not bS then
								bQ.on = _F
								bQ:stopActing()
								bQ:log("idle")
							elseif bQ.cfg.manD then
								bC("AutoGuard", _T)
								bC("AutoBlock", _T)
							end
						end)
					end
					bv.AutoPlay = bQ
					local bR = {
						on = _F,
						sizes = { ["1v1"] = _T, ["2v2"] = _T, ["3v3"] = _T },
						spot = nil,
						arrived = _F,
						nextPick = 0,
						nextJoin = 0,
						tries = 0,
						skip = {},
						spotMove = nil,
						waitSince = 0,
						hopEnabled = _F,
						hopMinutes = 4,
						rejoinLast = _T,
						snapDist = 3,
						_statusLbl = nil,
						path = {
							points = nil,
							index = 1,
							goal = nil,
							busy = _F,
							lastPos = nil,
							lastCheck = 0,
							computedAt = 0,
							heading = nil,
							backUntil = 0,
						},
					}
					do
						local bS = "KatalystHub/PracticalBasketball/rejoin_spot.json"
						if bp then
							local bT = bp:AddGroupbox("Spot Filters & Hopper", "sliders")
							if bA("SpotSize1v1") then
								bT:AddToggle("SpotSize1v1", {
									Text = "1v1 Courts",
									Description = "Allow 1v1 court spots",
									Default = _T,
									Callback = function(v)
										bR.sizes["1v1"] = v == _T
									end,
								})
							end
							if bA("SpotSize2v2") then
								bT:AddToggle("SpotSize2v2", {
									Text = "2v2 Courts",
									Description = "Allow 2v2 court spots",
									Default = _T,
									Callback = function(v)
										bR.sizes["2v2"] = v == _T
									end,
								})
							end
							if bA("SpotSize3v3") then
								bT:AddToggle("SpotSize3v3", {
									Text = "3v3 Courts",
									Description = "Allow 3v3 court spots",
									Default = _T,
									Callback = function(v)
										bR.sizes["3v3"] = v == _T
									end,
								})
							end
							if bA("SpotSnapDist") then
								bT:AddSlider("SpotSnapDist", {
									Text = "Snap Distance",
									Description = "How far off the spot before it goes full speed (lower is snappier)",
									Default = 3,
									Min = 1,
									Max = 10,
									Decimals = 1,
									Suffix = " studs",
									Callback = function(v)
										bR.snapDist = _tn(v) or 3
									end,
								})
							end
							if bA("SpotHop") then
								bT:AddToggle("SpotHop", {
									Text = "Auto Lobby Hop",
									Description = "Hops servers when nobody plays you",
									Default = _F,
									Callback = function(v)
										bR.hopEnabled = v == _T
										bR.waitSince = os.clock()
									end,
								})
							end
							if bA("SpotHopMinutes") then
								bT:AddSlider("SpotHopMinutes", {
									Text = "Hop After",
									Description = "How long before it hops",
									Default = 4,
									Min = 1,
									Max = 15,
									Decimals = 0,
									Suffix = "m",
									Callback = function(v)
										bR.hopMinutes = _tn(v) or 4
									end,
								})
							end
							if bA("SpotRejoinLast") then
								bT:AddToggle("SpotRejoinLast", {
									Text = "Remember Spot on Hop",
									Description = "Hops back to the court size you picked",
									Default = _T,
									Callback = function(v)
										bR.rejoinLast = v == _T
									end,
								})
							end
							bT:AddButton({
								Text = "Hop Server Now",
								Description = "Saves your spot preference and hops servers",
								Callback = function()
									bR:saveRejoinSpot()
									a7(aQ.HopTo or "Random")
								end,
							})
							bR._statusLbl = bT:AddLabel("Spots: idle")
						end
						function bR:setStatus(bT)
							if self._statusLbl and self._statusLbl.SetText then
								_pc(self._statusLbl.SetText, self._statusLbl, "Spots: " .. _ts(bT))
							end
						end
						function bR:saveRejoinSpot()
							if not self.rejoinLast then
								return
							end
							local bT =
								bH({ at = os.time(), placeId = game.PlaceId, sizes = self.sizes, autoSpot = aU(
									"AutoSpot",
									_F
								) })
							if bT then
								bF(bS, bT)
							end
						end
						function bR:loadRejoinSpot()
							local bT = bE(bS)
							local bU = bG(bT)
							if type(bU) == "table" and (os.time() - (_tn(bU.at) or 0)) < 180 then
								if type(bU.sizes) == "table" then
									for k, v in _pr(bU.sizes) do
										self.sizes[k] = v == _T
									end
								end
							end
						end
						function bR.onSpotOrCourt(bT)
							if not bT then
								return _F
							end
							return bT:GetAttribute("InGame") == _T
								or bT:GetAttribute("OnCourt") == _T
								or bT:GetAttribute("OnSpot") == _T
						end
						local function bT(bU)
							local bV = bU
							for _ = 1, 4 do
								if not bV then
									break
								end
								local bW = bV:GetAttribute("CourtType")
									or bV:GetAttribute("Mode")
									or bV:GetAttribute("Size")
								if type(bW) == "string" then
									if bW:find("1") then
										return "1v1"
									end
									if bW:find("2") then
										return "2v2"
									end
									if bW:find("3") then
										return "3v3"
									end
								end
								local n = bV.Name:lower()
								if n:find("1v1") then
									return "1v1"
								end
								if n:find("2v2") then
									return "2v2"
								end
								if n:find("3v3") then
									return "3v3"
								end
								bV = bV.Parent
							end
							return "2v2"
						end
						function bR.all()
							local bU = {}
							if not bm then
								return bU
							end
							for _, bV in _ip(bm:GetDescendants()) do
								if bV:IsA("BasePart") then
									local n = bV.Name:lower()
									if
										n:find("spot")
										or n:find("gotnext")
										or bV:GetAttribute("SpotType") ~= nil
										or bV:GetAttribute("NmriTsyxe") ~= nil
									then
										local bW = bV.Position
										local bX = bT(bV)
										local bY = bV:GetAttribute("SpotType")
											or (bV.Parent and bV.Parent.Name)
											or "Home"
										local bZ = bV:GetAttribute("NmriTsyxe") or bV:GetAttribute("Index") or 1
										local b0 = bV:GetAttribute("Court")
											or (bV.Parent and bV.Parent.Parent and bV.Parent.Parent.Name)
											or "Court1"
										_tin(bU, { part = bV, pos = bW, size = bX, side = bY, index = bZ, court = b0 })
									end
								end
							end
							return bU
						end
						function bR.occupiedMap(me, bU)
							local bV = {}
							local bW = bR.all()
							for _, ch in _ip(bU) do
								if ch ~= me and ch:GetAttribute("OnSpot") == _T then
									local r = ch:FindFirstChild("HumanoidRootPart")
									if r then
										local bX, bY = nil, nil
										for _, sp in _ip(bW) do
											local bZ = r.Position - sp.pos
											local d = bI(bZ).Magnitude
											if d < 7.5 and _ma(bZ.Y) < 8 then
												if not bX or d < bX then
													bX = d
													bY = sp
												end
											end
										end
										if bY then
											bV[bY] = ch
										end
									end
								end
							end
							return bV, bW
						end
						function bR:pickSpot(bU, bV, bW, bX)
							local bY, bZ = nil, math.huge
							local b0, b1 = nil, math.huge
							for _, sp in _ip(bW) do
								if self.sizes[sp.size] then
									local b2 = self.skip[sp]
									if not b2 or b2 < bX then
										local d = (sp.pos - bU).Magnitude
										if not bV[sp] then
											if d < bZ then
												bZ = d
												bY = sp
											end
										end
										if d < b1 then
											b1 = d
											b0 = sp
										end
									end
								end
							end
							return bY or b0
						end
						function bR.joinSpot(sp)
							if not sp then
								return
							end
							if sp.part then
								bN.firePrompt(sp.part)
								if type(firetouchinterest) == "function" then
									local bU = bM.root()
									if bU then
										_pc(firetouchinterest, bU, sp.part, 0)
										_pc(firetouchinterest, bU, sp.part, 1)
									end
								end
							end
							aW(
								"QueueService",
								"JoinSpot",
								{ Court = sp.court, SpotType = sp.side, NmriTsyxe = sp.index }
							)
						end
						function bR:stepPath(bU, bV, bW)
							local p = self.path
							local bX = bI(bV - bU)
							local bY = bX.Magnitude
							if bY < 1.8 then
								p.points = nil
								return _V3.zero, _F, _F
							end
							if bW < p.backUntil then
								return -bX.Unit, _T, _T
							end
							if (bW - p.lastCheck) > 0.65 then
								if p.lastPos and (bU - p.lastPos).Magnitude < 0.75 and bY > 3.5 then
									p.backUntil = bW + 0.35
									p.computedAt = 0
								end
								p.lastPos = bU
								p.lastCheck = bW
							end
							if
								bn and (
									not p.points
									or (bW - p.computedAt) > 1.5
									or (p.goal and (p.goal - bV).Magnitude > 4)
								)
							then
								p.computedAt = bW
								p.goal = bV
								local bZ = bn:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = _T })
								local ok = _pc(bZ.ComputeAsync, bZ, bU, bV)
								if ok and bZ.Status == Enum.PathStatus.Success then
									p.points = bZ:GetWaypoints()
									p.index = 2
								else
									p.points = nil
								end
							end
							if p.points and p.points[p.index] then
								local wp = p.points[p.index]
								local bZ = bI(wp.Position - bU)
								if bZ.Magnitude < 2.5 and p.index < #p.points then
									p.index += 1
									wp = p.points[p.index]
									bZ = bI(wp.Position - bU)
								end
								if bZ.Magnitude > 0.1 then
									return bZ.Unit, bY > (self.snapDist or 3), wp.Action == Enum.PathWaypointAction.Jump
								end
							end
							return bX.Unit, bY > (self.snapDist or 3), _F
						end
						function bR:step()
							local bU = aU("AutoSpot", _F)
							if not bU then
								if self.on then
									self.on = _F
									self.spot = nil
									self.spotMove = nil
									bN.wantSprint("spot", _F)
									self:setStatus("idle")
								end
								return
							end
							self.on = _T
							aV("AutoSpot")
							local me = bM.me()
							local bV = me and bM.root(me)
							if not me or not bV then
								return
							end
							local bW = os.clock()
							if me:GetAttribute("InGame") == _T or me:GetAttribute("OnCourt") == _T then
								self.spotMove = nil
								self.waitSince = bW
								bN.wantSprint("spot", _F)
								self:setStatus("in game")
								return
							end
							if me:GetAttribute("OnSpot") == _T then
								self.spotMove = nil
								bN.wantSprint("spot", _F)
								if self.waitSince == 0 then
									self.waitSince = bW
								end
								local bX = bW - self.waitSince
								if self.hopEnabled and bX >= (self.hopMinutes * 60) then
									self:setStatus("hopping server...")
									self:saveRejoinSpot()
									a7(aQ.HopTo or "Random")
									self.waitSince = bW + 30
									return
								end
								if self.hopEnabled then
									local bY = _mx(0, _mf(self.hopMinutes * 60 - bX))
									self:setStatus(_sf("on spot (hop %d:%02d)", _mf(bY / 60), bY % 60))
								else
									self:setStatus("waiting on spot")
								end
								return
							end
							self.waitSince = bW
							if
								not self.spot
								or not self.spot.part
								or not self.spot.part.Parent
								or bW >= self.nextPick
							then
								self.nextPick = bW + 3.0
								local bX, bY = bR.occupiedMap(me, bM.characters())
								self.spot = self:pickSpot(bV.Position, bX, bY, bW)
								self.arrived = _F
							end
							if not self.spot then
								self.spotMove = nil
								bN.wantSprint("spot", _F)
								self:setStatus("no matching spots")
								return
							end
							local d = bK(bV.Position, self.spot.pos)
							if d <= 2.4 then
								self.spotMove = _V3.zero
								bN.wantSprint("spot", _F)
								if bW >= self.nextJoin then
									self.nextJoin = bW + 1.0
									self.tries += 1
									bR.joinSpot(self.spot)
									self:setStatus("joining " .. _ts(self.spot.size))
									if self.tries >= 4 then
										self.skip[self.spot] = bW + 12
										self.spot = nil
										self.tries = 0
									end
								end
							else
								self.tries = 0
								local bX, bY, bZ = self:stepPath(bV.Position, self.spot.pos, bW)
								self.spotMove = bX
								bN.wantSprint("spot", bY)
								if bZ then
									bN.jump(0.05)
								end
								self:setStatus(_sf("moving to %s (%.0fm)", _ts(self.spot.size), d))
							end
						end
						bO.add("spot", 30, function(bU)
							if not bR.on or not bR.spotMove then
								return nil
							end
							if bO.yours(bU) then
								return nil
							end
							return bO.fromWorld(bR.spotMove)
						end)
						bR:loadRejoinSpot()
					end
					bv.Spots = bR
					local bS = {
						MACROS_FILE = "KatalystHub/PracticalBasketball/macros.json",
						recording = _F,
						playing = _F,
						loop = _F,
						shots = _T,
						ballOnly = _T,
						speed = 1,
						events = {},
						saved = {},
						started = 0,
						gHeld = _F,
						_wrapped = _F,
						_statusLbl = nil,
					}
					do
						local function bT(bU)
							if #bU == 0 then
								return 0
							end
							return _tn(bU[#bU].t) or 0
						end
						function bS.updateLabel(bU)
							if bS._statusLbl and bS._statusLbl.SetText then
								if bU then
									_pc(bS._statusLbl.SetText, bS._statusLbl, bU)
								elseif #bS.events > 0 then
									_pc(
										bS._statusLbl.SetText,
										bS._statusLbl,
										_sf("Macro: %d inputs, %.1fs", #bS.events, bT(bS.events))
									)
								else
									_pc(bS._statusLbl.SetText, bS._statusLbl, "Macro: nothing recorded")
								end
							end
						end
						function bS.loadSaved()
							local bU = bG(bE(bS.MACROS_FILE))
							if type(bU) == "table" then
								bS.saved = bU
								aQ.SavedMacros = bU
							end
						end
						function bS.persistSaved()
							local bU = bH(bS.saved)
							if bU then
								bF(bS.MACROS_FILE, bU)
							end
						end
						function bS.listNames()
							local bU = {}
							for k in _pr(bS.saved) do
								_tin(bU, k)
							end
							table.sort(bU)
							if #bU == 0 then
								bU[1] = "No saved macros"
							end
							return bU
						end
						function bS.recordEvent(bU, bV)
							if not bS.recording then
								return
							end
							_tin(bS.events, { t = os.clock() - bS.started, k = bU, a = bV })
							bS.updateLabel(_sf("Recording... %d inputs", #bS.events))
						end
						function bS.dispatchEvent(ev)
							if type(ev) ~= "table" then
								return
							end
							local k = ev.k
							local a = type(ev.a) == "table" and ev.a or {}
							if k == "d" then
								bN.dribble(a[1], a[2], a[3])
							elseif k == "p" then
								bN.wantSprint("macro", a[1] == _T)
							elseif k == "g" then
								local on = a[1] == _T
								bS.gHeld = on
								bN.holdG(on)
							elseif k == "s" then
								if a[1] == _T then
									bN.shoot({ Shoot = _T, Input = a[2], UseSpace = a[3] == _T, Sprint = a[4] == _T })
								else
									bN.releaseShot()
								end
							elseif k == "j" then
								bN.jump(0.04)
							elseif k == "key" and a[1] then
								local kc = Enum.KeyCode[_ts(a[1])]
								if kc then
									aY(kc, 0.04)
								end
							end
						end
						function bS.stopPlayback()
							bS.playing = _F
							bN.wantSprint("macro", _F)
							if bS.gHeld then
								bS.gHeld = _F
								bN.holdG(_F)
							end
						end
						function bS.playOnce()
							if #bS.events == 0 then
								bD("Move Recorder", "Record a macro first", 3)
								return
							end
							bS.playing = _T
							local bU = table.clone(bS.events)
							local t0 = os.clock()
							local bV = _mx(_tn(aQ.MacroSpeed) or bS.speed or 1, 0.25)
							for _, ev in _ip(bU) do
								local bW = (_tn(ev.t) or 0) / bV
								while (os.clock() - t0) < bW do
									if not bS.playing or S.Unloaded then
										bS.stopPlayback()
										return
									end
									_tkw()
								end
								if not bS.playing or S.Unloaded then
									bS.stopPlayback()
									return
								end
								local me = bM.me()
								if not aU("MacroBallOnly", bS.ballOnly) or ev.k ~= "d" or (me and bM.hasBall(me)) then
									bS.dispatchEvent(ev)
								end
							end
							bS.stopPlayback()
						end
						function bS.startRecording()
							bS.events = {}
							bS.started = os.clock()
							bS.recording = _T
							bS.updateLabel("Recording... do your moves")
						end
						function bS.stopRecording()
							if not bS.recording then
								return
							end
							bS.recording = _F
							if #bS.events > 0 then
								local bU = _tn(bS.events[1].t) or 0
								for _, ev in _ip(bS.events) do
									ev.t = _mx(0, (_tn(ev.t) or 0) - bU)
								end
							end
							bS.updateLabel()
						end
						bS.loadSaved()
						by(bg.InputBegan:Connect(function(bU, bV)
							if bV or not bS.recording or bU.KeyCode == Enum.KeyCode.Unknown then
								return
							end
							local bW = aU("MacroShots", _T)
							if not bW and (bU.KeyCode == Enum.KeyCode.E or bU.KeyCode == Enum.KeyCode.Space) then
								return
							end
							if bU.KeyCode == Enum.KeyCode.LeftShift then
								bS.recordEvent("p", { _T })
							elseif bU.KeyCode == Enum.KeyCode.G then
								bS.recordEvent("g", { _T })
							elseif bU.KeyCode == Enum.KeyCode.Space then
								bS.recordEvent("j", { _T })
							elseif bU.KeyCode == Enum.KeyCode.E then
								bS.recordEvent("s", { _T, "E", _F, bg:IsKeyDown(Enum.KeyCode.LeftShift) })
							else
								bS.recordEvent("key", { bU.KeyCode.Name })
							end
						end))
						by(bg.InputEnded:Connect(function(bU, bV)
							if bV or not bS.recording or bU.KeyCode == Enum.KeyCode.Unknown then
								return
							end
							if bU.KeyCode == Enum.KeyCode.LeftShift then
								bS.recordEvent("p", { _F })
							elseif bU.KeyCode == Enum.KeyCode.G then
								bS.recordEvent("g", { _F })
							elseif bU.KeyCode == Enum.KeyCode.E and aU("MacroShots", _T) then
								bS.recordEvent("s", { _F })
							end
						end))
						bB("MacroRecord", function(bU)
							if bU then
								bS.startRecording()
							else
								bS.stopRecording()
							end
						end)
						bB("MacroPlay", function(bU)
							if bU then
								_tks(bS.playOnce)
							else
								bS.stopPlayback()
							end
						end)
						bB("MacroLoop", function(bU)
							bS.loop = bU == _T
							if bU then
								_tks(function()
									while bS.loop and aU("MacroLoop", _F) and not S.Unloaded do
										bS.playOnce()
										_tkw(0.25)
									end
								end)
							else
								bS.stopPlayback()
							end
						end)
					end
					bv.Macro = bS
					local bT = {
						ROUTES_FILE = "KatalystHub/PracticalBasketball/routes.json",
						recording = _F,
						playing = _F,
						loop = _F,
						includeShots = _T,
						speed = 1.0,
						frames = {},
						saved = {},
						saveName = "",
						picked = nil,
						startAt = 0,
						sampleAccum = 0,
						originHoop = nil,
						playMove = nil,
						_statusLbl = nil,
						_pickDrop = nil,
					}
					do
						function bT.loadSaved()
							local bU = bG(bE(bT.ROUTES_FILE))
							if type(bU) == "table" then
								bT.saved = bU
							end
						end
						function bT.persistSaved()
							local bU = bH(bT.saved)
							if bU then
								bF(bT.ROUTES_FILE, bU)
							end
						end
						function bT.listNames()
							local bU = {}
							for k in _pr(bT.saved) do
								_tin(bU, k)
							end
							table.sort(bU)
							if #bU == 0 then
								bU[1] = "No saved routes"
							end
							return bU
						end
						function bT.refreshDropdown()
							if bT._pickDrop and bT._pickDrop.SetValues then
								_pc(bT._pickDrop.SetValues, bT._pickDrop, bT.listNames())
							end
						end
						function bT.setStatus(bU)
							if bT._statusLbl and bT._statusLbl.SetText then
								_pc(bT._statusLbl.SetText, bT._statusLbl, "Route: " .. _ts(bU))
							end
						end
						local function bU(v)
							return { _mf(v.X * 1000) / 1000, _mf(v.Y * 1000) / 1000, _mf(v.Z * 1000) / 1000 }
						end
						local function bV(t)
							if type(t) ~= "table" then
								return _V3.zero
							end
							return _vn(_tn(t[1]) or 0, _tn(t[2]) or 0, _tn(t[3]) or 0)
						end
						function bT.startRecording()
							local bW = bM.root()
							local bX = bW and bM.nearestHoop(bW.Position, _T)
							bT.originHoop = bX or _V3.zero
							bT.frames = {}
							bT.startAt = os.clock()
							bT.sampleAccum = 0
							bT.recording = _T
							bT.setStatus("recording route...")
						end
						function bT.stopRecording()
							bT.recording = _F
							local bW = #bT.frames > 0 and (bT.frames[#bT.frames].t or 0) or 0
							bT.setStatus(_sf("%d frames (%.1fs)", #bT.frames, bW))
						end
						function bT.captureAction(bW, bX)
							if not bT.recording then
								return
							end
							local bY = bM.root()
							if not bY then
								return
							end
							local bZ = bT.originHoop or _V3.zero
							_tin(
								bT.frames,
								{
									t = os.clock() - bT.startAt,
									rel = bU(bY.Position - bZ),
									look = bU(bJ(bY.CFrame.LookVector)),
									act = bW,
									extra = bX,
								}
							)
						end
						function bT.stopPlayback()
							bT.playing = _F
							bT.playMove = nil
							bN.wantSprint("route", _F)
						end
						function bT.playRouteOnce()
							if #bT.frames == 0 then
								bD("Route Recorder", "Record or load a route first", 3)
								return
							end
							local bW = bM.root()
							local bX = bW and bM.nearestHoop(bW.Position, _T) or _V3.zero
							local bY = table.clone(bT.frames)
							bT.playing = _T
							local bZ = _mx(_tn(bT.speed) or 1, 0.25)
							local t0 = os.clock()
							local b0 = 1
							while b0 <= #bY and bT.playing and not S.Unloaded do
								local fr = bY[b0]
								local b1 = (os.clock() - t0) * bZ
								if b1 >= (_tn(fr.t) or 0) then
									local b2 = bX + bV(fr.rel)
									local b3 = bM.root()
									if b3 then
										local b4 = bI(b2 - b3.Position)
										if b4.Magnitude > 0.35 then
											bT.playMove = b4.Unit
										else
											bT.playMove = _V3.zero
										end
									end
									if fr.sprint ~= nil then
										bN.wantSprint("route", fr.sprint == _T)
									end
									if fr.act == "jump" then
										bN.jump(0.05)
									elseif fr.act == "shoot_down" and bT.includeShots then
										bN.shoot({ Shoot = _T, Input = "E" })
									elseif fr.act == "shoot_up" and bT.includeShots and not aU("PerfectTiming", _F) then
										bN.releaseShot()
									elseif fr.act == "dribble" and fr.extra then
										bN.dribble(fr.extra, _T)
									end
									b0 += 1
								else
									_tkw()
								end
							end
							bT.stopPlayback()
							bT.setStatus("playback done")
						end
						function bT.step(dt)
							if not bT.recording then
								return
							end
							bT.sampleAccum += (dt or 0.016)
							if bT.sampleAccum < 0.033 then
								return
							end
							bT.sampleAccum = 0
							local bW = bM.root()
							local me = bM.me()
							if not bW or not me then
								return
							end
							local bX = bT.originHoop or _V3.zero
							_tin(
								bT.frames,
								{
									t = os.clock() - bT.startAt,
									rel = bU(bW.Position - bX),
									look = bU(bJ(bW.CFrame.LookVector)),
									sprint = me:GetAttribute("Sprinting") == _T,
								}
							)
							if (#bT.frames % 15) == 0 then
								bT.setStatus(_sf("recording %d frames", #bT.frames))
							end
						end
						bO.add("route", 35, function(bW)
							if not bT.playing or not bT.playMove then
								return nil
							end
							if bO.yours(bW) then
								return nil
							end
							return bO.fromWorld(bT.playMove)
						end)
						by(bg.InputBegan:Connect(function(bW, bX)
							if bX or not bT.recording or bW.KeyCode == Enum.KeyCode.Unknown then
								return
							end
							if bW.KeyCode == Enum.KeyCode.Space then
								bT.captureAction("jump")
							elseif bW.KeyCode == Enum.KeyCode.E and bT.includeShots then
								bT.captureAction("shoot_down")
							elseif bW.KeyCode == Enum.KeyCode.Z then
								bT.captureAction("dribble", "Hesitation")
							elseif bW.KeyCode == Enum.KeyCode.X then
								bT.captureAction("dribble", "Crossover")
							elseif bW.KeyCode == Enum.KeyCode.C then
								bT.captureAction("dribble", "BetweenTheLegs")
							elseif bW.KeyCode == Enum.KeyCode.V then
								bT.captureAction("dribble", "BehindTheBack")
							end
						end))
						by(bg.InputEnded:Connect(function(bW, bX)
							if bX or not bT.recording then
								return
							end
							if bW.KeyCode == Enum.KeyCode.E and bT.includeShots then
								bT.captureAction("shoot_up")
							end
						end))
						bT.loadSaved()
						if bq then
							local bW = bq:AddGroupbox("Route & Shot Recorder", "route")
							if bA("RouteRecord") then
								local bX = bW:AddToggle("RouteRecord", {
									Text = "Record Route & Shots",
									Description = "Records court-relative movement routes, jumps, dribbles and shots",
									Default = _F,
									Callback = function(bY)
										if bY then
											bT.startRecording()
										else
											bT.stopRecording()
										end
									end,
								})
								aN:BindKeybind(bX, { Mode = "Toggle" })
							end
							if bA("RoutePlay") then
								local bX = bW:AddToggle("RoutePlay", {
									Text = "Play Route",
									Description = "Replays the recorded route aligned to the nearest hoop",
									Default = _F,
									Callback = function(bY)
										if bY then
											_tks(bT.playRouteOnce)
										else
											bT.stopPlayback()
										end
									end,
								})
								aN:BindKeybind(bX, { Mode = "Toggle" })
							end
							if bA("RouteLoop") then
								bW:AddToggle("RouteLoop", {
									Text = "Loop Route",
									Description = "Repeats the recorded route until turned off",
									Default = _F,
									Callback = function(bX)
										bT.loop = bX == _T
										if bX then
											_tks(function()
												while bT.loop and not S.Unloaded do
													bT.playRouteOnce()
													_tkw(0.3)
												end
											end)
										else
											bT.stopPlayback()
										end
									end,
								})
							end
							if bA("RouteShots") then
								bW:AddToggle("RouteShots", {
									Text = "Include Shots",
									Description = "Records and replays shot timing along the route",
									Default = _T,
									Callback = function(v)
										bT.includeShots = v == _T
									end,
								})
							end
							if bA("RouteSpeed") then
								bW:AddSlider("RouteSpeed", {
									Text = "Route Playback Speed",
									Description = "Speed multiplier for route replay",
									Default = 1,
									Min = 0.5,
									Max = 2.5,
									Decimals = 2,
									Suffix = "x",
									Callback = function(v)
										bT.speed = _tn(v) or 1
									end,
								})
							end
							if bA("RouteSaveName") then
								bW:AddInput("RouteSaveName", {
									Text = "Route Name",
									Description = "Name to save the recorded route under",
									Default = "",
									Placeholder = "corner_fade_route",
									Callback = function(v)
										bT.saveName = _ts(v or "")
									end,
								})
							end
							if bA("RoutePick") then
								bT._pickDrop = bW:AddDropdown("RoutePick", {
									Text = "Saved Route",
									Description = "Select a saved route",
									Values = bT.listNames(),
									Callback = function(v)
										bT.picked = v
									end,
								})
							end
							bW:AddButton({
								Text = "Save Route",
								Description = "Saves the current recorded route",
								Callback = function()
									local bX = (bT.saveName:gsub("^%s+", ""):gsub("%s+$", ""))
									if bX == "" then
										bD("Route Recorder", "Type a route name first", 3)
										return
									end
									if #bT.frames == 0 then
										bD("Route Recorder", "Record a route first", 3)
										return
									end
									bT.saved[bX] = table.clone(bT.frames)
									bT.persistSaved()
									bT.refreshDropdown()
									bD("Route Recorder", "Saved " .. bX, 2)
								end,
							})
							bW:AddButton({
								Text = "Load Route",
								Description = "Loads the selected route for playback",
								Callback = function()
									local bX = bT.picked
									if not bX or type(bT.saved[bX]) ~= "table" then
										bD("Route Recorder", "Pick a saved route", 3)
										return
									end
									bT.frames = table.clone(bT.saved[bX])
									bT.setStatus("loaded " .. bX)
									bD("Route Recorder", "Loaded " .. bX, 2)
								end,
							})
							bW:AddButton({
								Text = "Delete Route",
								Description = "Deletes the selected saved route",
								Callback = function()
									local bX = bT.picked
									if bX and bT.saved[bX] then
										bT.saved[bX] = nil
										bT.picked = nil
										bT.persistSaved()
										bT.refreshDropdown()
									end
								end,
							})
							bT._statusLbl = bW:AddLabel("Route: nothing recorded")
						end
					end
					bv.Recorder = bT
					local bU = {
						ready = _F,
						leave = _F,
						leaveDelay = 5,
						reportPending = _F,
						myTeam = 1,
						lastScore = nil,
						lastGameOver = _F,
						nextReadyAt = 0,
						nextStatusAt = 0,
						nextAdAt = 0,
						adLastWatch = 0,
						jumpBall = {
							on = _F,
							was = _F,
							rest = nil,
							jumped = _F,
							mode = "Referee Toss",
							offset = 0,
							rise = 0.55,
							tossAt = nil,
							risingAt = nil,
							peakY = nil,
							peakAt = nil,
						},
						_statusLbl = nil,
						_sessionLbl = nil,
					}
					do
						local bV = { "Points", "Rebounds", "Assists", "Steals", "Blocks", "Wins", "Losses" }
						local function bW()
							local bX = bl and bl.UserId or 0
							return "KatalystHub/PracticalBasketball/rec_session_" .. _ts(bX) .. ".json"
						end
						function bU.loadSession()
							local bX = os.time()
							local bY = bG(bE(bW()))
							if type(bY) ~= "table" or (bX - (_tn(bY.last) or _tn(bY.t0) or 0)) > 7200 then
								bY = { t0 = bX, games = 0, wins = 0, losses = 0, points = 0, ads = 0 }
							end
							for _, k in _ip({ "games", "wins", "losses", "points", "ads" }) do
								bY[k] = _tn(bY[k]) or 0
							end
							return bY
						end
						function bU.saveSession(bX)
							bX.last = os.time()
							local bY = bH(bX)
							if bY then
								bF(bW(), bY)
							end
						end
						function bU.pushSessionStats(bX)
							if aN and type(aN.SetStat) == "function" and bX.games > 0 then
								_pc(aN.SetStat, aN, "Rec Games", bX.games)
								_pc(aN.SetStat, aN, "Rec Wins", bX.wins)
								_pc(aN.SetStat, aN, "Rec Losses", bX.losses)
								_pc(aN.SetStat, aN, "Rec Points", bX.points)
							end
							if aN and type(aN.SetStat) == "function" and bX.ads > 0 then
								_pc(aN.SetStat, aN, "Rec Ads", bX.ads)
							end
							if bU._sessionLbl and bU._sessionLbl.SetText then
								local bY = _mx(0, _mf((os.time() - (bX.t0 or os.time())) / 60))
								local bZ = bY >= 60 and _sf("%dh %02dm", _mf(bY / 60), bY % 60) or (bY .. "m")
								local b0 = bX.games ~= 1 and "s" or ""
								_pc(
									bU._sessionLbl.SetText,
									bU._sessionLbl,
									_sf("Session: %d game%s  %d-%d  %s", bX.games, b0, bX.wins, bX.losses, bZ)
								)
							end
						end
						function bU.readBoxStats()
							local bX = {}
							if not bl then
								return bX
							end
							for _, k in _ip(bV) do
								bX[k] = _tn(bl:GetAttribute(k)) or 0
							end
							return bX
						end
						function bU.readScores()
							local _, bX, bY = bM.myCourt()
							if bY then
								bU.myTeam = bY
							else
								local me = bM.me()
								if me then
									bU.myTeam = _tn(me:GetAttribute("TeamIndex")) or bU.myTeam
								end
							end
							if not bX then
								return nil, nil
							end
							local bZ = bX:FindFirstChild("Attributes")
							if not bZ then
								return nil, nil
							end
							local b0 = bU.myTeam or 1
							local b1 = (b0 == 2) and 1 or 2
							local b2 = _tn(bZ:GetAttribute("Team" .. _ts(b0) .. "Score"))
							local b3 = _tn(bZ:GetAttribute("Team" .. _ts(b1) .. "Score"))
							return b2, b3
						end
						function bU.leaveRec()
							local ok = aW("InterfaceService", "JoinPlace", "RecLobby")
							if not ok then
								aW("InterfaceService", "JoinPlace", "Lobby")
							end
						end
						function bU.watchAdOnce()
							local bX = bl and bl:FindFirstChildOfClass("PlayerGui")
							if not bX then
								return _F
							end
							local bY = bX:FindFirstChild("AdRewards")
							if not bY then
								return _F
							end
							local bZ = bY:FindFirstChild("WatchAd", _T)
								or bY:FindFirstChildWhichIsA("TextButton", _T)
								or bY:FindFirstChildWhichIsA("ImageButton", _T)
							if bZ and (bZ:IsA("TextButton") or bZ:IsA("ImageButton")) and bZ.Visible then
								if type(firesignal) == "function" then
									local ok = _pc(firesignal, bZ.Activated)
									if ok then
										return _T
									end
								end
								aW("InterfaceService", "WatchAd")
								return _T
							end
							return _F
						end
						local function bX()
							local _, bY = bM.myCourt()
							if bY and bY:GetAttribute("StartedGame") ~= _T then
								return _T
							end
							if bL.isPractical() and bL.kind() == "Match" then
								for _, ch in _ip(bM.courtCharacters()) do
									if ch:GetAttribute("Action") == "TipOff" then
										return _T
									end
								end
							end
							return _F
						end
						function bU.stepJumpBall(bY)
							if not aU("AutoJumpBall", _F) then
								bU.jumpBall.was = _F
								bU.jumpBall.jumped = _F
								return
							end
							aV("AutoJumpBall")
							local jb = bU.jumpBall
							jb.mode = aU("JumpBallMode", "Referee Toss")
							jb.offset = _tn(aU("JumpBallTiming", 0)) or 0
							local bZ = bX()
							if not bZ then
								jb.was = _F
								jb.jumped = _F
								jb.rest = nil
								jb.tossAt = nil
								jb.risingAt = nil
								jb.peakY = nil
								return
							end
							if not jb.was then
								jb.was = _T
								jb.jumped = _F
								jb.tossAt = bY
								jb.risingAt = nil
								jb.peakY = nil
							end
							if jb.jumped then
								return
							end
							local b0, b1 = a1()
							if not b0 or b1 > 30 then
								return
							end
							local b2 = 0.04
							_pc(function()
								b2 = bl:GetNetworkPing() + 0.02
							end)
							local b3 = jb.offset / 1000
							if jb.mode == "Right Away" then
								jb.jumped = _T
								bN.jump(0.05)
							elseif jb.mode == "Referee Toss" then
								if not jb.rest then
									jb.rest = b0.Position.Y
								end
								if (b0.Position.Y - jb.rest) > 0.6 or b0.AssemblyLinearVelocity.Y > 4 then
									if not jb.risingAt then
										jb.risingAt = bY
									end
									if (bY - jb.risingAt) >= _mx(0, jb.rise + b3 - b2) then
										jb.jumped = _T
										bN.jump(0.05)
									end
								end
							else
								if b0.AssemblyLinearVelocity.Y > 7 then
									_tkd(_mx(0, 0.08 + b3 - b2 * 0.5), function()
										if aU("AutoJumpBall", _F) and not jb.jumped then
											jb.jumped = _T
											bN.jump(0.05)
										end
									end)
									jb.jumped = _T
								end
							end
						end
						function bU.step()
							local bY = os.clock()
							bU.stepJumpBall(bY)
							if aU("AutoWatchAd", _F) and (bY - bU.adLastWatch) >= 60 and (bY - bU.nextAdAt) >= 4 then
								bU.nextAdAt = bY
								if bU.watchAdOnce() then
									bU.adLastWatch = bY
									bD("Badge Boost", "Watching an ad for 2x badge boost", 3)
									local bZ = bU.loadSession()
									bZ.ads += 1
									bU.saveSession(bZ)
									bU.pushSessionStats(bZ)
								end
							end
							if aU("AutoRecReady", _F) and (bY - bU.nextReadyAt) >= 2.5 then
								bU.nextReadyAt = bY
								local bZ = bL.kind()
								local b0 = bL.getGamemode()
								if bZ == "Rec Lobby" or bZ == "Plaza" or b0 == "Plaza" or b0 == "RecQueue" then
									aW("QueueService", "Ready", _T)
								end
							end
							local bZ = bL.isGameOver()
							local gm = bL.getGamemode()
							if bZ and not bU.lastGameOver and gm == "Rec" then
								bU.lastGameOver = _T
								bU.reportPending = _T
								local b0, b1 = bU.readScores()
								local b2 = bU.readBoxStats()
								local b3 = bU.loadSession()
								b3.games += 1
								local b4 = (b0 and b1 and b0 > b1) or _F
								if b4 then
									b3.wins += 1
								else
									b3.losses += 1
								end
								b3.points += (b2.Points or 0)
								bU.saveSession(b3)
								bU.pushSessionStats(b3)
								if aU("RecWebhookSend", _F) then
									local b5 = aU("RecWebhook", "")
									local b6 = (b0 and b1) and _sf("%d - %d", b0, b1) or "N/A"
									local b7 = _sf(
										"Result: %s (%s)\nPTS: %d | REB: %d | AST: %d | STL: %d | BLK: %d\nSession: %d-%d (%d games)",
										b4 and "WIN" or "LOSS",
										b6,
										b2.Points or 0,
										b2.Rebounds or 0,
										b2.Assists or 0,
										b2.Steals or 0,
										b2.Blocks or 0,
										b3.wins,
										b3.losses,
										b3.games
									)
									a6(b5, "Katalyst • Auto Rec Result", b7)
								end
								bU.reportPending = _F
								if aU("AutoLeaveRec", _F) then
									local b5 = _tn(aU("AutoLeaveRecDelay", 5)) or 5
									_tks(function()
										_tkw(_mx(0, b5))
										if aU("AutoLeaveRec", _F) and bL.isGameOver() then
											bU.leaveRec()
										end
									end)
								end
							elseif not bZ then
								bU.lastGameOver = _F
							end
							if (bY - bU.nextStatusAt) >= 1.5 then
								bU.nextStatusAt = bY
								local b0 = "idle"
								if bZ then
									b0 = aU("AutoLeaveRec", _F) and "Rec game over, leaving" or "Rec game over"
								elseif gm == "Rec" or gm == "Blacktop" then
									local s1, s2 = bU.readScores()
									if s1 and s2 then
										b0 = _sf("In %s game (%d-%d)", _ts(gm), s1, s2)
									else
										b0 = _sf("In %s game", _ts(gm))
									end
								elseif gm == "RecQueue" then
									b0 = "In the Rec queue"
								elseif gm == "Plaza" or bL.kind() == "Plaza" then
									b0 = aU("AutoRecReady", _F) and "Joining the Rec queue" or "In the Plaza"
								elseif gm then
									b0 = _ts(gm)
								end
								if bU._statusLbl and bU._statusLbl.SetText then
									_pc(bU._statusLbl.SetText, bU._statusLbl, "Status: " .. b0)
								end
								if aN and type(aN.SetStatus) == "function" then
									_pc(aN.SetStatus, aN, b0)
								end
							end
						end
						if bq then
							local bY = bq:AddGroupbox("Rec Session", "activity")
							bU._statusLbl = bY:AddLabel("Status: idle")
							bU._sessionLbl = bY:AddLabel("Session: 0 games  0-0  0m")
							bU.pushSessionStats(bU.loadSession())
						end
					end
					bv.Rec = bU
					local bV = {
						on = _F,
						autoPlayMatch = _T,
						webhookUrl = "",
						lastQueueAt = 0,
						lastOver = _F,
						startSnap = nil,
						progressionMod = nil,
						lastScore = nil,
						lastOutcome = nil,
						_statusLbl = nil,
						_statsLbl = nil,
					}
					do
						local function bW()
							local bX = bl and bl.UserId or 0
							return "KatalystHub/PracticalBasketball/badge_session_" .. _ts(bX) .. ".json"
						end
						local function bX()
							if bV.progressionMod then
								return bV.progressionMod
							end
							local bY = bd:FindFirstChild("Aero")
							local shared = bY and bY:FindFirstChild("Shared")
							local bZ = shared and shared:FindFirstChild("Config")
							local b0 = bZ and bZ:FindFirstChild("Progression")
							if b0 and b0:IsA("ModuleScript") then
								local ok, b1 = _pc(require, b0)
								if ok and type(b1) == "table" then
									bV.progressionMod = b1
									return b1
								end
							end
							return nil
						end
						local function bY(bZ)
							local b0 = bX()
							if b0 and type(b0.GetNextSeasonLevelEXP) == "function" then
								local ok, v = _pc(b0.GetNextSeasonLevelEXP, bZ)
								if ok and _tn(v) then
									return _tn(v)
								end
							end
							return 1000
						end
						function bV.loadSession()
							local bZ = os.time()
							local b0 = bG(bE(bW()))
							if type(b0) ~= "table" or (bZ - (_tn(b0.last) or _tn(b0.t0) or 0)) > 7200 then
								b0 = { t0 = bZ }
							end
							for _, k in _ip({ "games", "wins", "losses", "badgeXP", "coins", "rep", "seasonXP" }) do
								b0[k] = _tn(b0[k]) or 0
							end
							b0.t0 = _tn(b0.t0) or bZ
							return b0
						end
						function bV.saveSession(bZ)
							bZ.last = os.time()
							local b0 = bH(bZ)
							if b0 then
								bF(bW(), b0)
							end
						end
						function bV.snapshotProfile()
							local pd = bM.profile()
							local sl = bM.slot()
							local bZ = pd and (_tn(pd.Coins) or 0) or (bl and _tn(bl:GetAttribute("Coins")) or 0)
							local b0 = pd and (_tn(pd.Rep) or 0) or (bl and _tn(bl:GetAttribute("Rep")) or 0)
							local b1 = pd and (_tn(pd.SeasonLevel) or _tn(pd.SeasonTier) or 1) or 1
							local b2 = pd and (_tn(pd.SeasonEXP) or _tn(pd.SeasonXP) or 0) or 0
							local b3 = sl and (_tn(sl.BadgeEXP) or _tn(sl.BadgeXP) or 0) or 0
							local b4 = sl and (_tn(sl.BadgePoints) or 0) or 0
							local b5 = nil
							local b6 = bX()
							if b6 and type(b6.GetBuildPerBadge) == "function" and sl then
								local ok, b7 = _pc(b6.GetBuildPerBadge, sl)
								if ok and _tn(b7) then
									b5 = _tn(b7)
								end
							end
							return {
								coins = bZ,
								rep = b0,
								seasonTier = b1,
								seasonXP = b2,
								badgeXP = b3,
								badgePoints = b4,
								perBadge = b5,
								stats = (sl and type(sl.Stats) == "table") and sl.Stats or {},
							}
						end
						function bV.computeBadgeGain(s0, s1)
							local bZ = s1.badgePoints - s0.badgePoints
							local b0 = s1.perBadge or s0.perBadge
							if bZ > 0 and b0 then
								return bZ * b0 + s1.badgeXP - s0.badgeXP
							end
							return s1.badgeXP - s0.badgeXP
						end
						function bV.computeSeasonXPGain(s0, s1)
							if s1.seasonTier <= s0.seasonTier then
								return s1.seasonXP - s0.seasonXP
							end
							local bZ = bY(s0.seasonTier) - s0.seasonXP
							for b0 = s0.seasonTier + 1, s1.seasonTier - 1 do
								bZ += bY(b0)
							end
							return bZ + s1.seasonXP
						end
						function bV.snapshotChanged(s0, s1)
							return s1.coins ~= s0.coins
								or s1.rep ~= s0.rep
								or s1.badgeXP ~= s0.badgeXP
								or s1.badgePoints ~= s0.badgePoints
								or s1.seasonXP ~= s0.seasonXP
								or s1.seasonTier ~= s0.seasonTier
						end
						function bV.readWinLossFromGui()
							local bZ = bl and bl:FindFirstChildOfClass("PlayerGui")
							if not bZ then
								return nil
							end
							local b0 = bZ:FindFirstChild("MatchResult") or bZ:FindFirstChild("GameOver")
							if b0 then
								local b1 = b0:FindFirstChildWhichIsA("TextLabel", _T)
								local b2 = b1 and b1.Text or ""
								if b2:find("WON") then
									return _T
								elseif b2:find("LOST") then
									return _F
								end
							end
							return nil
						end
						function bV.updateLabels(bZ, b0)
							if bV._statusLbl and bV._statusLbl.SetText and b0 then
								_pc(bV._statusLbl.SetText, bV._statusLbl, "Farm: " .. b0)
							end
							if bV._statsLbl and bV._statsLbl.SetText then
								_pc(
									bV._statsLbl.SetText,
									bV._statsLbl,
									_sf(
										"Session: %dG (%dW-%dL) | BadgeXP: +%d | VC: +%d | Rep: +%d",
										bZ.games,
										bZ.wins,
										bZ.losses,
										bZ.badgeXP,
										bZ.coins,
										bZ.rep
									)
								)
							end
							if aN and type(aN.SetStat) == "function" and bZ.games > 0 then
								_pc(aN.SetStat, aN, "Blacktop Games", bZ.games)
								_pc(aN.SetStat, aN, "Blacktop Wins", bZ.wins)
								_pc(aN.SetStat, aN, "Badge XP", bZ.badgeXP)
								_pc(aN.SetStat, aN, "Coins Earned", bZ.coins)
							end
						end
						function bV.getWebhookUrl()
							local u = bV.webhookUrl
							if type(u) == "string" and u ~= "" then
								return u
							end
							return aU("RecWebhook", "")
						end
						function bV.step()
							local bZ = aU("BadgeFarm", _F)
							local b0 = os.clock()
							local gm = bL.getGamemode()
							local b1 = bL.kind()
							local b2 = bL.isGameOver()
							if gm == "Blacktop" and not b2 then
								if not bV.startSnap then
									bV.startSnap = bV.snapshotProfile()
								end
								local s1, s2 = bU.readScores()
								if s1 and s2 then
									bV.lastScore = { mine = s1, theirs = s2 }
								end
								if bZ and bV.autoPlayMatch and not aU("AutoPlay", _F) then
									bC("AutoPlay", _T)
								end
							end
							if b2 and gm == "Blacktop" and not bV.lastOver then
								bV.lastOver = _T
								local b3 = bV.snapshotProfile()
								local b4 = bV.startSnap or b3
								local b5 = _mx(0, bV.computeBadgeGain(b4, b3))
								local b6 = _mx(0, b3.coins - b4.coins)
								local b7 = _mx(0, b3.rep - b4.rep)
								local b8 = _mx(0, bV.computeSeasonXPGain(b4, b3))
								local b9 = bV.readWinLossFromGui()
								if b9 == nil and bV.lastScore then
									b9 = bV.lastScore.mine > bV.lastScore.theirs
								end
								b9 = b9 == _T
								local b_ = bV.loadSession()
								b_.games += 1
								if b9 then
									b_.wins += 1
								else
									b_.losses += 1
								end
								b_.badgeXP += b5
								b_.coins += b6
								b_.rep += b7
								b_.seasonXP += b8
								bV.saveSession(b_)
								bV.updateLabels(b_, b9 and "Blacktop Win" or "Blacktop Loss")
								if aU("BadgeFarmWebhookSend", _F) then
									local ca = bV.getWebhookUrl()
									local cb = bV.lastScore and _sf("%d-%d", bV.lastScore.mine, bV.lastScore.theirs)
										or "N/A"
									local cc = _sf(
										"Outcome: %s (%s)\nBadge XP: +%d | VC/Coins: +%d | Rep: +%d | Season XP: +%d\nSession: %dW-%dL (%d games)",
										b9 and "WIN" or "LOSS",
										cb,
										b5,
										b6,
										b7,
										b8,
										b_.wins,
										b_.losses,
										b_.games
									)
									a6(ca, "Katalyst • Blacktop Badge Farm", cc)
								end
								bV.startSnap = nil
								if bZ then
									local ca = _tn(aU("BadgeFarmLeaveDelay", 5)) or 5
									_tks(function()
										_tkw(_mx(0, ca))
										if aU("BadgeFarm", _F) and bL.isGameOver() then
											aW("InterfaceService", "JoinPlace", "BlacktopLobby")
										end
									end)
								end
							elseif not b2 then
								bV.lastOver = _F
							end
							if not bZ then
								if bV.on then
									bV.on = _F
									bV.updateLabels(bV.loadSession(), "off")
								end
								return
							end
							bV.on = _T
							aV("BadgeFarm")
							if
								gm ~= "Blacktop" and (
									b1 == "Blacktop Lobby"
									or b1 == "Plaza"
									or b1 == "Park"
									or b1 == "Menu"
									or b2
								)
							then
								if (b0 - bV.lastQueueAt) >= 5.0 then
									bV.lastQueueAt = b0
									local b3 = aU("BadgeFarmMode", "1v1")
									local b4 = aU("BadgeFarmAnyRegion", _T)
									aW("QueueService", "SetAnyRegion", b4)
									aW("QueueService", "SelectMode", b3)
									aW("InterfaceService", "JoinPlace", "BlacktopMatchmaking")
									aW("GamemodeService", "JoinMatchmaking", b3)
									bV.updateLabels(bV.loadSession(), "queuing " .. _ts(b3))
								end
							elseif gm == "Blacktop" and not b2 then
								bV.updateLabels(bV.loadSession(), "playing " .. _ts(aU("BadgeFarmMode", "1v1")))
							end
						end
						if br then
							local bZ = br:AddGroupbox("Farm Tuning & Stats", "bar-chart-2")
							if bA("BadgeFarmPlay") then
								bZ:AddToggle("BadgeFarmPlay", {
									Text = "Auto Enable Bot In Match",
									Description = "Turns Auto Play on automatically once a Blacktop match starts",
									Default = _T,
									Callback = function(v)
										bV.autoPlayMatch = v == _T
									end,
								})
							end
							if bA("BadgeFarmWebhook") then
								bZ:AddInput("BadgeFarmWebhook", {
									Text = "Blacktop Webhook URL",
									Description = "Optional separate Discord webhook for Blacktop results",
									Default = "",
									Placeholder = "https://discord.com/api/webhooks/...",
									Callback = function(v)
										bV.webhookUrl = _ts(v or "")
									end,
								})
							end
							bV._statusLbl = bZ:AddLabel("Farm: off")
							bV._statsLbl = bZ:AddLabel("Session: 0G (0W-0L) | BadgeXP: +0 | VC: +0 | Rep: +0")
							bZ:AddButton({
								Text = "Reset Session Stats",
								Description = "Clears saved Blacktop session totals",
								Callback = function()
									local b0 = {
										t0 = os.time(),
										games = 0,
										wins = 0,
										losses = 0,
										badgeXP = 0,
										coins = 0,
										rep = 0,
										seasonXP = 0,
									}
									bV.saveSession(b0)
									bV.updateLabels(b0, bV.on and "active" or "off")
								end,
							})
							bV.updateLabels(bV.loadSession(), "off")
						end
					end
					bv.BadgeFarm = bV
					local bW = {
						on = _F,
						mode = "Auto Nearest",
						autoMinigame = _T,
						moveDir = nil,
						nextActionAt = 0,
						nextMinigameAt = 0,
						completedCount = 0,
						_statusLbl = nil,
					}
					do
						local bX = {
							["Treadmill"] = { "treadmill", "sprint", "run" },
							["Bench Press"] = { "bench", "press" },
							["Squat Rack"] = { "squat", "leg" },
							["Box Jump"] = { "box", "jump", "plyo" },
							["Dumbbell Curl"] = { "dumbbell", "curl", "arm" },
						}
						local function bY(bZ)
							if not bm then
								return nil, math.huge
							end
							local b0 = bX[bW.mode]
							local b1, b2, b3 = nil, nil, math.huge
							for _, b4 in _ip(bm:GetDescendants()) do
								if b4:IsA("ProximityPrompt") and b4.Enabled then
									local b5 = b4.Parent
									local b6 = b5
										and (
											b5:IsA("BasePart") and b5.Position
											or (b5:IsA("Model") and b5:GetPivot().Position)
										)
									if b6 then
										local b7 = (
											(b4.ActionText or "")
											.. " "
											.. (b4.ObjectText or "")
											.. " "
											.. (b5 and b5.Name or "")
										):lower()
										local b8 = b7:find("workout")
											or b7:find("drill")
											or b7:find("treadmill")
											or b7:find("bench")
											or b7:find("squat")
											or b7:find("dumbbell")
											or b7:find("box")
											or b7:find("gym")
										if b8 then
											local b9 = not b0
											if b0 then
												for _, kw in _ip(b0) do
													if b7:find(kw, 1, _T) then
														b9 = _T
														break
													end
												end
											end
											if b9 then
												local d = (b6 - bZ).Magnitude
												if d < b3 then
													b3 = d
													b2 = b6
													b1 = b4
												end
											end
										end
									end
								end
							end
							return b1, b2, b3
						end
						local function bZ(b0)
							local b1 = bl and bl:FindFirstChildOfClass("PlayerGui")
							if not b1 then
								return _F
							end
							for _, b2 in _ip(b1:GetChildren()) do
								if b2:IsA("ScreenGui") and b2.Enabled then
									local b3 = b2.Name:lower()
									if
										b3:find("gym")
										or b3:find("workout")
										or b3:find("drill")
										or b3:find("minigame")
										or b3:find("meter")
									then
										local b4 = b2:FindFirstChild("Fill", _T)
											or b2:FindFirstChild("Indicator", _T)
											or b2:FindFirstChild("Cursor", _T)
										local b5 = b2:FindFirstChild("Green", _T)
											or b2:FindFirstChild("Target", _T)
											or b2:FindFirstChild("Zone", _T)
										if b4 and b4:IsA("GuiObject") and b4.Visible and b5 and b5:IsA("GuiObject") then
											local b6 = b4.AbsolutePosition.X + b4.AbsoluteSize.X * 0.5
											local b7 = b5.AbsolutePosition.X
											local b8 = b7 + b5.AbsoluteSize.X
											if b6 >= b7 and b6 <= b8 and (b0 - bW.nextMinigameAt) >= 0.18 then
												bW.nextMinigameAt = b0
												aY(Enum.KeyCode.Space, 0.03)
												aY(Enum.KeyCode.E, 0.03)
												return _T
											end
										elseif (b0 - bW.nextMinigameAt) >= 0.14 then
											bW.nextMinigameAt = b0
											aY(Enum.KeyCode.Space, 0.03)
											return _T
										end
									end
								end
							end
							return _F
						end
						function bW.step()
							if not aU("GymDrillFarm", _F) then
								if bW.on then
									bW.on = _F
									bW.moveDir = nil
									bN.wantSprint("gym", _F)
									if bW._statusLbl and bW._statusLbl.SetText then
										_pc(bW._statusLbl.SetText, bW._statusLbl, "Gym: off")
									end
								end
								return
							end
							bW.on = _T
							local me = bM.me()
							local b0 = me and bM.root(me)
							if not me or not b0 then
								return
							end
							local b1 = os.clock()
							if bW.autoMinigame and bZ(b1) then
								if bW._statusLbl and bW._statusLbl.SetText then
									_pc(bW._statusLbl.SetText, bW._statusLbl, "Gym: completing drill minigame")
								end
								return
							end
							local b2, b3, b4 = bY(b0.Position)
							if not b2 or not b3 then
								bW.moveDir = nil
								bN.wantSprint("gym", _F)
								if bW._statusLbl and bW._statusLbl.SetText then
									local k = bL.kind()
									_pc(
										bW._statusLbl.SetText,
										bW._statusLbl,
										k == "Gym" and "Gym: scanning drills..." or "Gym: enter Gym facility"
									)
								end
								return
							end
							if b4 > 6.5 then
								bW.moveDir = bJ(b3 - b0.Position)
								bN.wantSprint("gym", b4 > 12)
								if bW._statusLbl and bW._statusLbl.SetText then
									_pc(
										bW._statusLbl.SetText,
										bW._statusLbl,
										_sf("Gym: walking to %s (%.0fm)", _ts(bW.mode), b4)
									)
								end
							else
								bW.moveDir = _V3.zero
								bN.wantSprint("gym", _F)
								if (b1 - bW.nextActionAt) >= 1.2 then
									bW.nextActionAt = b1
									if bN.firePrompt(b2) then
										bW.completedCount += 1
									end
									aW("GymService", "StartDrill", bW.mode)
									if bW._statusLbl and bW._statusLbl.SetText then
										_pc(
											bW._statusLbl.SetText,
											bW._statusLbl,
											"Gym: running drill (" .. _ts(bW.completedCount) .. ")"
										)
									end
								end
							end
						end
						bO.add("gym", 26, function(b0)
							if not bW.on or not bW.moveDir then
								return nil
							end
							if bO.yours(b0) then
								return nil
							end
							return bO.fromWorld(bW.moveDir)
						end)
						if bs then
							local b0 = bs:AddGroupbox("Gym Drill Farm", "dumbbell")
							if bA("GymDrillFarm") then
								b0:AddToggle("GymDrillFarm", {
									Text = "Auto Gym Drill Farm",
									Description = "Navigates to gym machines, starts workouts and hits drill prompts",
									Default = _F,
									Callback = function(v)
										bW.on = v == _T
									end,
								})
							end
							if bA("GymDrillMode") then
								b0:AddDropdown("GymDrillMode", {
									Text = "Drill Station",
									Description = "Which gym drill to prioritize",
									Values = {
										"Auto Nearest",
										"Treadmill",
										"Bench Press",
										"Squat Rack",
										"Box Jump",
										"Dumbbell Curl",
									},
									Default = "Auto Nearest",
									Callback = function(v)
										bW.mode = v or "Auto Nearest"
									end,
								})
							end
							if bA("GymAutoMinigame") then
								b0:AddToggle("GymAutoMinigame", {
									Text = "Auto Drill Minigame",
									Description = "Automatically times workout bars and mash prompts",
									Default = _T,
									Callback = function(v)
										bW.autoMinigame = v == _T
									end,
								})
							end
							bW._statusLbl = b0:AddLabel("Gym: off")
						end
					end
					bv.GymFarm = bW
					local bX = {
						on = _F,
						model = nil,
						lastJumpAt = 0,
						lastReachAt = 0,
						reactUntil = 0,
						LEVEL_TUNING = {
							["Rookie"] = { reaction = 0.28, speed = 16, blockChance = 45, reachCd = 4.5 },
							["Pro"] = { reaction = 0.16, speed = 20, blockChance = 70, reachCd = 3.2 },
							["All Star"] = { reaction = 0.08, speed = 23, blockChance = 88, reachCd = 2.4 },
							["Hall of Fame"] = { reaction = 0.02, speed = 26, blockChance = 98, reachCd = 1.7 },
						},
					}
					do
						function bX.destroyBot()
							if bX.model and bX.model.Parent then
								bX.model:Destroy()
							end
							bX.model = nil
							if aS.PracticeModel and aS.PracticeModel.Parent then
								aS.PracticeModel:Destroy()
							end
							aS.PracticeModel = nil
						end
						function bX.spawnBot()
							bX.destroyBot()
							local bY = a8()
							if not bY then
								return nil
							end
							bY.Archivable = _T
							local bZ = bY:Clone()
							bY.Archivable = _F
							if not bZ then
								return nil
							end
							bZ.Name = "_ZHPracticeBot"
							local b0 = aU("PracticeBody", _T)
							for _, d in _ip(bZ:GetDescendants()) do
								if d:IsA("LocalScript") or d:IsA("Script") then
									d:Destroy()
								elseif d:IsA("BasePart") then
									d.CanCollide = b0
								end
							end
							bZ.Parent = bm
							bX.model = bZ
							aS.PracticeModel = bZ
							return bZ
						end
						function bX.step()
							if not aU("PracticeDefender", _F) then
								if bX.on then
									bX.on = _F
									bX.destroyBot()
								end
								return
							end
							bX.on = _T
							aV("PracticeDefender")
							if not bX.model or not bX.model.Parent then
								if not bX.spawnBot() then
									return
								end
							end
							local bY = bM.me()
							local bZ = bY and bM.root(bY)
							local b0 = bY and bM.hum(bY)
							local b1 = bX.model
							local b2 = b1 and b1:FindFirstChild("HumanoidRootPart")
							local b3 = b1 and b1:FindFirstChildOfClass("Humanoid")
							if not bZ or not b2 or not b3 then
								return
							end
							local b4 = aU("PracticeLevel", "Pro")
							local b5 = bX.LEVEL_TUNING[b4] or bX.LEVEL_TUNING["Pro"]
							local b6 = _tn(aU("PracticeDist", 4)) or 4
							local b7 = aU("PracticeBody", _T)
							b3.WalkSpeed = b5.speed
							for _, p in _ip(b1:GetDescendants()) do
								if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
									p.CanCollide = b7
								end
							end
							local b8 = os.clock()
							local b9 = bM.nearestHoop(bZ.Position, _T)
							local b_ = b9 and bJ(b9 - bZ.Position) or bJ(bZ.CFrame.LookVector)
							if b_.Magnitude < 0.05 then
								b_ = _vn(0, 0, -1)
							end
							local ca = bZ.Position + b_ * b6
							if
								aU("PracticeReach", _T)
								and (b8 - bX.lastReachAt) >= b5.reachCd
								and bK(b2.Position, bZ.Position) <= (b6 + 2.5)
							then
								if bM.hasBall(bY) then
									bX.lastReachAt = b8
									bX.reactUntil = b8 + 0.55
									local cb = bJ(bZ.Position - b2.Position)
									if cb.Magnitude > 0.05 then
										b2.AssemblyLinearVelocity =
											_vn(cb.X * 22, b2.AssemblyLinearVelocity.Y, cb.Z * 22)
									end
								end
							end
							if b8 >= bX.reactUntil then
								local cb = bI(ca - b2.Position)
								if cb.Magnitude > 0.75 then
									b3:Move(cb.Unit, _F)
								else
									b3:Move(_V3.zero, _F)
								end
								b2.CFrame = _CF.lookAt(b2.Position, _vn(bZ.Position.X, b2.Position.Y, bZ.Position.Z))
							else
								b3:Move(_V3.zero, _F)
							end
							if aU("PracticeBlock", _T) and b0 and (b8 - bX.lastJumpAt) >= 1.1 then
								local cb = bM.action(bY)
								local cc = cb == "Shooting"
									or cb == "Dunking"
									or cb == "ContactLayup"
									or a4(b0, { "shoot", "jumper", "dunk", "layup", "fade" })
								if cc and bK(b2.Position, bZ.Position) <= 10 and math.random(100) <= b5.blockChance then
									bX.lastJumpAt = b8
									_tkd(b5.reaction, function()
										if bX.on and b3 and b3.Parent then
											b3.Jump = _T
										end
									end)
								end
							end
						end
						bB("PracticeDefender", function(bY)
							if not bY then
								bX.on = _F
								bX.destroyBot()
							end
						end)
					end
					bv.Practice = bX
					local bY = { on = _F, range = 18, mode = "Both", inGameOnly = _T, moveDir = nil, lastTouchAt = 0 }
					do
						if bu then
							local bZ = bu:AddGroupbox("Ball Magnet & Auto-Pickup", "magnet")
							if bA("BallMagnet") then
								bZ:AddToggle("BallMagnet", {
									Text = "Ball Magnet / Auto-Pickup",
									Description = "Walks toward and grabs loose basketballs in range",
									Default = _F,
									Callback = function(v)
										bY.on = v == _T
										if not bY.on then
											bY.moveDir = nil
											bN.wantSprint("pickup", _F)
										end
									end,
								})
							end
							if bA("BallMagnetRange") then
								bZ:AddSlider("BallMagnetRange", {
									Text = "Magnet Range",
									Description = "Max distance to magnetize loose balls",
									Default = 18,
									Min = 4,
									Max = 45,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										bY.range = _tn(v) or 18
									end,
								})
							end
							if bA("BallMagnetMode") then
								bZ:AddDropdown("BallMagnetMode", {
									Text = "Pickup Mode",
									Description = "Walk steering, touch interest snap, or both",
									Values = { "Both", "Walk To Ball", "Touch Pickup" },
									Default = "Both",
									Callback = function(v)
										bY.mode = v or "Both"
									end,
								})
							end
							if bA("BallMagnetInGameOnly") then
								bZ:AddToggle("BallMagnetInGameOnly", {
									Text = "Current Court Only",
									Description = "Ignores loose balls belonging to other courts",
									Default = _T,
									Callback = function(v)
										bY.inGameOnly = v == _T
									end,
								})
							end
						end
						local function bZ(b0)
							if not b0 or not b0:IsA("BasePart") or not b0.Parent then
								return _F
							end
							if b0:GetAttribute("Owner") ~= nil and _ts(b0:GetAttribute("Owner")) ~= "" then
								return _F
							end
							if b0:GetAttribute("Held") == _T or b0:GetAttribute("InHand") == _T then
								return _F
							end
							local b1 = b0.Parent.Name:lower()
							if b1 ~= "basketballs" and b1 ~= "workspace" and bc:FindFirstChild(b0.Parent.Name) then
								return _F
							end
							return _T
						end
						function bY.findBestBall(b0)
							local b1 = bY.inGameOnly and bM.courtBalls() or {}
							if #b1 == 0 then
								local b = a1()
								if b then
									_tin(b1, b)
								end
							end
							local b2, b3 = nil, math.huge
							for _, b4 in _ip(b1) do
								if bZ(b4) then
									local d = (b4.Position - b0).Magnitude
									if d <= bY.range and d < b3 then
										b3 = d
										b2 = b4
									end
								end
							end
							return b2, b3
						end
						function bY.step()
							if not aU("BallMagnet", _F) then
								if bY.on then
									bY.on = _F
									bY.moveDir = nil
									bN.wantSprint("pickup", _F)
								end
								return
							end
							bY.on = _T
							if bL.isGameOver() then
								bY.moveDir = nil
								bN.wantSprint("pickup", _F)
								return
							end
							local me = bM.me()
							local b0 = me and bM.root(me)
							if not me or not b0 or bM.hasBall(me) then
								bY.moveDir = nil
								bN.wantSprint("pickup", _F)
								return
							end
							local b1, b2 = bY.findBestBall(b0.Position)
							if not b1 then
								bY.moveDir = nil
								bN.wantSprint("pickup", _F)
								return
							end
							local b3 = bY.mode
							if b3 == "Walk To Ball" or b3 == "Both" then
								if b2 > 1.5 then
									bY.moveDir = bJ(b1.Position - b0.Position)
									bN.wantSprint("pickup", b2 > 6)
								else
									bY.moveDir = _V3.zero
									bN.wantSprint("pickup", _F)
								end
							else
								bY.moveDir = nil
							end
							if (b3 == "Touch Pickup" or b3 == "Both") and b2 <= _mn(bY.range, 14) then
								local b4 = os.clock()
								if (b4 - bY.lastTouchAt) >= 0.12 then
									bY.lastTouchAt = b4
									if type(firetouchinterest) == "function" then
										_pc(firetouchinterest, b0, b1, 0)
										_pc(firetouchinterest, b0, b1, 1)
									end
									bN.firePrompt(b1)
								end
							end
						end
						bO.add("pickup", 20, function(b0)
							if not bY.on or not bY.moveDir then
								return nil
							end
							if bO.yours(b0) then
								return nil
							end
							return bO.fromWorld(bY.moveDir)
						end)
					end
					bv.BallMagnet = bY
					_tin(S.StepHooks, {
						name = "PB_AutoPlay",
						fn = function(dt)
							bQ:step(dt)
						end,
					})
					_tin(S.StepHooks, {
						name = "PB_AutoSpot",
						fn = function()
							bR:step()
						end,
					})
					_tin(S.StepHooks, {
						name = "PB_RouteRecorder",
						fn = function(dt)
							bT.step(dt)
						end,
					})
					_tin(S.StepHooks, {
						name = "PB_RecAndTipOff",
						fn = function()
							bU.step()
						end,
					})
					_tin(S.StepHooks, {
						name = "PB_BadgeAndGymFarm",
						fn = function()
							bV.step()
							bW.step()
						end,
					})
					_tin(S.StepHooks, {
						name = "PB_PracticeDefender",
						fn = function()
							bX.step()
						end,
					})
					_tin(S.StepHooks, {
						name = "PB_BallMagnet",
						fn = function()
							bY.step()
						end,
					})
					_tin(S.StepHooks, {
						name = "PB_StickAndInput",
						fn = function()
							bO.step()
						end,
					})
					_tin(S.UnloadHooks, function()
						bQ.on = _F
						bQ:stopActing()
						bR.on = _F
						bR.spotMove = nil
						bS.stopRecording()
						bS.stopPlayback()
						bT.recording = _F
						bT.loop = _F
						bT.stopPlayback()
						bV.on = _F
						bW.on = _F
						bW.moveDir = nil
						bX.on = _F
						bX.destroyBot()
						bY.on = _F
						bY.moveDir = nil
						bN.holdG(_F)
						bN.clearAllSprint()
						bO.remove("autoplay")
						bO.remove("spot")
						bO.remove("route")
						bO.remove("gym")
						bO.remove("pickup")
						local bZ = bM.hum()
						if bZ then
							_pc(bZ.Move, bZ, _V3.zero, _F)
						end
						for _, c in _ip(bw) do
							if c and c.Disconnect then
								_pc(c.Disconnect, c)
							end
						end
						table.clear(bw)
						for _, fn in _ip(bx) do
							_pc(fn)
						end
						table.clear(bx)
					end)
				end
			end)()
			if type(aL) == "function" then
				aL(aK)
			end
		end
		do
			local aL = (function()
				return function(aM)
					if type(aM) ~= "table" then
						return
					end
					local aN = aM.Library
					local aO = aM.Tabs or {}
					local S = aM.S or {}
					local aP = aM.State or {}
					local aQ = aM.SavedOriginals or {}
					local aR = aM.Connections or {}
					local aS = aM.Players or game:GetService("Players")
					local aT = aM.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aU = aM.RunService or game:GetService("RunService")
					local aV = aM.UserInputService or game:GetService("UserInputService")
					local aW = aM.Lighting or game:GetService("Lighting")
					local aX = aM.TeleportService or game:GetService("TeleportService")
					local aY = aM.HttpService or game:GetService("HttpService")
					local aZ = aM.VirtualUser or game:GetService("VirtualUser")
					local a0 = aM.VirtualInputManager or game:GetService("VirtualInputManager")
					local a1 = game:GetService("MarketplaceService")
					local a2 = aM.LocalPlayer or (aS and aS.LocalPlayer)
					local a3 = aM.safeCall
						or function(a4, fn, ...)
							local ok, a5 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Visuals] " .. _ts(a4) .. ": " .. _ts(a5))
							end
							return ok, a5
						end
					local a4 = aM.getFlag
						or function(a5, a6)
							if type(aP) == "table" and aP[a5] ~= nil then
								return aP[a5]
							end
							local a7 = aN and aN.Flags
							if type(a7) == "table" and a7[a5] ~= nil then
								return a7[a5]
							end
							local a8 = aN and aN.Options and aN.Options[a5]
							if type(a8) == "table" and a8.Value ~= nil then
								return a8.Value
							end
							local a9 = aN and aN.Toggles and aN.Toggles[a5]
							if type(a9) == "table" and a9.Value ~= nil then
								return a9.Value
							end
							return a6
						end
					local a5 = aM.getCharacter or function()
						return a2 and a2.Character or nil
					end
					local a6 = aM.getRoot
						or function()
							local a7 = a5()
							if not a7 then
								return nil
							end
							return a7:FindFirstChild("HumanoidRootPart") or a7.PrimaryPart
						end
					local a7 = aM.getHumanoid
						or function()
							local a8 = a5()
							return a8 and a8:FindFirstChildOfClass("Humanoid") or nil
						end
					local a8 = aM.getCamera or function()
						return workspace and workspace.CurrentCamera or nil
					end
					local a9 = aM.findNearestHoop
					local a_ = aM.findLooseBall
					local ba = aM.hasBall
					local bc = aM.getOtherPlayersList
					local bd = aO.MovementTab or aM.MovementTab
					local bf = aO.IdentityTab or aM.IdentityTab
					local bg = aO.CameraTab or aM.CameraTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local bh = aM.VisualsExt or {}
					aM.VisualsExt = bh
					local bi = {}
					bh.Helpers = bi
					do
						local function bj(bk)
							if not bk then
								return _F
							end
							if not aN then
								return _F
							end
							local bl = aN.Options and aN.Options[bk] ~= nil
							local bm = aN.Toggles and aN.Toggles[bk] ~= nil
							return (not bl) and not bm
						end
						bi.isControlMissing = bj
						local function bk(bl, bm, bn)
							if not bl or type(bl.AddToggle) ~= "function" then
								return nil
							end
							if not bj(bm) then
								return aN.Options[bm] or (aN.Toggles and aN.Toggles[bm])
							end
							if aP[bm] == nil and bn.Default ~= nil then
								aP[bm] = bn.Default
							end
							return bl:AddToggle(bm, bn)
						end
						bi.addToggleSafe = bk
						local function bl(bm, bn, bo)
							if not bm or type(bm.AddSlider) ~= "function" then
								return nil
							end
							if not bj(bn) then
								return aN.Options[bn]
							end
							if aP[bn] == nil and bo.Default ~= nil then
								aP[bn] = bo.Default
							end
							return bm:AddSlider(bn, bo)
						end
						bi.addSliderSafe = bl
						local function bm(bn, bo, bp)
							if not bn or type(bn.AddDropdown) ~= "function" then
								return nil
							end
							if not bj(bo) then
								return aN.Options[bo]
							end
							if aP[bo] == nil and bp.Default ~= nil then
								aP[bo] = bp.Default
							end
							return bn:AddDropdown(bo, bp)
						end
						bi.addDropdownSafe = bm
						local function bn(bo, bp, bq)
							if not bo or type(bo.AddInput) ~= "function" then
								return nil
							end
							if not bj(bp) then
								return aN.Options[bp]
							end
							if aP[bp] == nil and bq.Default ~= nil then
								aP[bp] = bq.Default
							end
							return bo:AddInput(bp, bq)
						end
						bi.addInputSafe = bn
						local function bo(bp, bq, br)
							if not bp or type(bp.AddColorPicker) ~= "function" then
								return nil
							end
							if not bj(bq) then
								return aN.Options[bq]
							end
							if aP[bq] == nil and br.Default ~= nil then
								aP[bq] = br.Default
							end
							return bp:AddColorPicker(bq, br)
						end
						bi.addColorPickerSafe = bo
						local function bp(bq, fn)
							if not aN or type(fn) ~= "function" then
								return
							end
							local br = (aN.Options and aN.Options[bq]) or (aN.Toggles and aN.Toggles[bq])
							if type(br) == "table" and type(br.OnChanged) == "function" then
								_pc(function()
									br:OnChanged(function(bs)
										fn(bs)
									end)
								end)
							end
						end
						bi.bindControlChange = bp
						local function bq(br, bs, bt)
							if aN and type(aN.Notify) == "function" then
								_pc(
									aN.Notify,
									aN,
									{ Title = _ts(br or "Katalyst"), Description = _ts(bs or ""), Time = _tn(bt) or 3 }
								)
							end
						end
						bi.notify = bq
						local function br(bs)
							if bs then
								_tin(S.TempConnections, bs)
							end
							return bs
						end
						bi.trackTempConn = br
						local function bs(bt)
							if bt then
								_pc(function()
									if
										_tf(bt) == "RBXScriptConnection"
										or (type(bt) == "table" and type(bt.Disconnect) == "function")
									then
										bt:Disconnect()
									end
								end)
							end
						end
						bi.disconnectConn = bs
						local function bt(bu, fn)
							_tin(S.StepHooks, { name = bu, fn = fn })
						end
						bi.registerStepHook = bt
						local function bu(bv, fn)
							_tin(S.RenderHooks, { name = bv, fn = fn })
						end
						bi.registerRenderHook = bu
						local function bv(fn)
							_tin(S.UnloadHooks, fn)
						end
						bi.registerUnloadHook = bv
						local function bw()
							if type(request) == "function" then
								return request
							end
							if type(http_request) == "function" then
								return http_request
							end
							if type(syn) == "table" and type(syn.request) == "function" then
								return syn.request
							end
							if type(http) == "table" and type(http.request) == "function" then
								return http.request
							end
							return nil
						end
						bi.getRequestFn = bw
						local function bx()
							if type(Drawing) ~= "table" and _tf(Drawing) ~= "table" then
								return _F
							end
							return type(Drawing.new) == "function"
						end
						bi.isDrawingSupported = bx
						local function by(bz, bA)
							if not bx() then
								return nil
							end
							local ok, bB = _pc(Drawing.new, bz)
							if not ok or not bB then
								return nil
							end
							if type(bA) == "table" then
								for k, v in _pr(bA) do
									_pc(function()
										bB[k] = v
									end)
								end
							end
							return bB
						end
						bi.newDrawing = by
						local function bz(bA)
							if bA then
								_pc(function()
									bA.Visible = _F
									if type(bA.Remove) == "function" then
										bA:Remove()
									elseif type(bA.Destroy) == "function" then
										bA:Destroy()
									end
								end)
							end
						end
						bi.removeDrawing = bz
						local function bA()
							if type(gethui) == "function" then
								local ok, ui = _pc(gethui)
								if ok and _tf(ui) == "Instance" then
									return ui
								end
							end
							local bB, bC = _pc(function()
								return game:GetService("CoreGui")
							end)
							if bB and _tf(bC) == "Instance" then
								return bC
							end
							if a2 then
								return a2:FindFirstChildOfClass("PlayerGui")
							end
							return nil
						end
						bi.getGuiRoot = bA
						local function bB(s)
							if type(s) ~= "string" then
								return ""
							end
							return (s:gsub("^%s*(.-)%s*$", "%1"))
						end
						bi.trimString = bB
						local function bC(bD)
							if type(setclipboard) == "function" then
								return _pc(setclipboard, _ts(bD or ""))
							end
							if type(toclipboard) == "function" then
								return _pc(toclipboard, _ts(bD or ""))
							end
							return _F
						end
						bi.setClip = bC
						local function bD(bE)
							if _tf(bE) ~= "Instance" then
								return nil
							end
							return bE:FindFirstChild("HumanoidRootPart") or bE.PrimaryPart
						end
						bi.getCharRoot = bD
						local function bE(bF)
							if _tf(bF) ~= "Instance" then
								return nil
							end
							return bF:FindFirstChild("Head")
						end
						bi.getCharHead = bE
						local function bF(bG)
							if _tf(bG) ~= "Instance" then
								return nil
							end
							return bG:FindFirstChildOfClass("Humanoid")
						end
						bi.getCharHum = bF
						local function bG(bH)
							if not bH or bH == a2 then
								return _F
							end
							if a2 and a2.Team ~= nil and bH.Team == a2.Team then
								return _T
							end
							local bI = a5()
							local bJ = bH.Character
							if bI and bJ then
								local bK = bI:GetAttribute("TeamIndex")
								local bL = bJ:GetAttribute("TeamIndex")
								if bK ~= nil and bL ~= nil and bK == bL then
									return _T
								end
							end
							return _F
						end
						bi.isTeammate = bG
						local function bH(bI)
							if not bI then
								return _F
							end
							if type(ba) == "function" then
								return ba(bI)
							end
							if bI:GetAttribute("HasBall") == _T or bI:GetAttribute("Ball") == _T then
								return _T
							end
							return bI:FindFirstChild("BallHandle") ~= nil or bI:FindFirstChild("Basketball") ~= nil
						end
						bi.getPlayerHasBall = bH
						local function bI(bJ)
							if type(getgc) ~= "function" then
								return nil
							end
							local ok, bK = _pc(getgc, _T)
							if not ok or type(bK) ~= "table" then
								return nil
							end
							for _, bL in _ip(bK) do
								if type(bL) == "table" then
									local bM = _T
									for _, bN in _ip(bJ) do
										local bO = _rg(bL, bN.key)
										if bN.kind == "any" then
											if bO == nil then
												bM = _F
												break
											end
										elseif type(bO) ~= bN.kind then
											bM = _F
											break
										end
									end
									if bM then
										return bL
									end
								end
							end
							return nil
						end
						bi.scanGCByKeys = bI
						local function bJ()
							if type(getgc) ~= "function" then
								return nil
							end
							local ok, bK = _pc(getgc, _T)
							if not ok or type(bK) ~= "table" then
								return nil
							end
							for _, bL in _ip(bK) do
								if type(bL) == "table" then
									local mv = _rg(bL, "Movement")
									local bM = _rg(bL, "Collision")
									if type(mv) == "table" or type(bM) == "table" then
										return bL
									end
								end
							end
							return nil
						end
						bi.findClientState = bJ
						local function bK()
							return bI({ { key = "GetAcceleration", kind = "function" } })
						end
						bi.findMovementController = bK
						local function bL()
							return bI({ { key = "GetLateral", kind = "function" } })
						end
						bi.findGuardController = bL
						local function bM()
							if type(getgc) ~= "function" then
								return nil, nil, nil
							end
							local ok, bN = _pc(getgc, _T)
							if not ok or type(bN) ~= "table" then
								return nil, nil, nil
							end
							for _, bO in _ip(bN) do
								if type(bO) == "table" then
									local bP = _rg(bO, "ProxyCharacter")
									if _tf(bP) == "Instance" and bP:IsA("BasePart") then
										return bP, bP:FindFirstChild("MovementVelocity"), bO
									end
								end
							end
							return nil, nil, nil
						end
						bi.findProxyPart = bM
						local function bN()
							local bO = {}
							if not workspace then
								return bO
							end
							for _, bP in _ip(workspace:GetDescendants()) do
								if
									(bP:IsA("BasePart") or bP:IsA("Model"))
									and (bP.Name == "Hoop" or bP.Name == "Rim" or bP.Name == "Goal")
								then
									local bQ = bP:IsA("Model") and bP:GetPivot().Position or bP.Position
									_tin(bO, { instance = bP, position = bQ })
								end
							end
							return bO
						end
						bi.findHoopsList = bN
						local function bO()
							local bP = {}
							if not workspace then
								return bP
							end
							for _, bQ in _ip(workspace:GetDescendants()) do
								if
									bQ:IsA("BasePart") and (
										bQ.Name == "Basketball"
										or bQ.Name == "Ball"
										or bQ.Name == "GameBall"
									)
								then
									_tin(bP, bQ)
								end
							end
							return bP
						end
						bi.findAllBalls = bO
						local function bP()
							local bQ = {}
							if not workspace then
								return bQ
							end
							for _, bR in _ip(workspace:GetDescendants()) do
								if
									bR:IsA("BasePart")
									and (
										bR.Name:find("Spot")
										or bR:GetAttribute("SpotType") ~= nil
										or bR:GetAttribute("OnSpot") ~= nil
									)
								then
									_tin(bQ, bR)
								end
							end
							return bQ
						end
						bi.findSpotsList = bP
					end
					local bj = {
						LegitHook = {
							base = nil,
							origUpdateSpeed = nil,
							origUpdateVelocity = nil,
							wrapSpeed = nil,
							wrapVelocity = nil,
							mvCtrl = nil,
							guardCtrl = nil,
							origAcc = nil,
							origLat = nil,
							wrapAcc = nil,
							wrapLat = nil,
						},
						CollisionHook = { tbl = nil, origUpdate = nil, wrapUpdate = nil },
						OrigJumpPower = nil,
						OrigUseJumpPower = nil,
						NoClipParts = {},
						OrigNetLag = nil,
						LastLegitScan = 0,
						LastMoveScan = 0,
						LagTimerAt = 0,
						LastJumpAt = 0,
					}
					bh.Movement = bj
					do
						local function bk()
							local st = bi.findClientState()
							if type(st) ~= "table" then
								return nil
							end
							local mv = _rg(st, "Movement")
							if type(mv) ~= "table" then
								return nil
							end
							local bl = _rg(mv, "Types")
							if type(bl) ~= "table" then
								return nil
							end
							local bm = _rg(bl, "Base")
							if type(bm) == "table" then
								return bm
							end
							return nil
						end
						local function bl()
							local lh = bj.LegitHook
							if type(lh.base) == "table" then
								_pc(function()
									if lh.wrapSpeed and _rg(lh.base, "UpdateSpeed") == lh.wrapSpeed then
										_rs(lh.base, "UpdateSpeed", lh.origUpdateSpeed)
									end
									if lh.wrapVelocity and _rg(lh.base, "UpdateVelocity") == lh.wrapVelocity then
										_rs(lh.base, "UpdateVelocity", lh.origUpdateVelocity)
									end
								end)
							end
							if type(lh.mvCtrl) == "table" and lh.wrapAcc then
								_pc(function()
									if _rg(lh.mvCtrl, "GetAcceleration") == lh.wrapAcc then
										_rs(lh.mvCtrl, "GetAcceleration", lh.origAcc)
									end
								end)
							end
							if type(lh.guardCtrl) == "table" and lh.wrapLat then
								_pc(function()
									if _rg(lh.guardCtrl, "GetLateral") == lh.wrapLat then
										_rs(lh.guardCtrl, "GetLateral", lh.origLat)
									end
								end)
							end
							lh.base = nil
							lh.origUpdateSpeed = nil
							lh.origUpdateVelocity = nil
							lh.wrapSpeed = nil
							lh.wrapVelocity = nil
							lh.mvCtrl = nil
							lh.guardCtrl = nil
							lh.origAcc = nil
							lh.origLat = nil
							lh.wrapAcc = nil
							lh.wrapLat = nil
						end
						bj.restoreLegitSpeedHooks = bl
						local function bm()
							local lh = bj.LegitHook
							local bn = bk()
							if bn and lh.base ~= bn then
								bl()
								local mt = getmetatable(bn)
								local bo = bn
								if type(mt) == "table" and type(mt.__index) == "table" then
									if _rg(bn, "UpdateSpeed") == nil and _rg(mt.__index, "UpdateSpeed") ~= nil then
										bo = mt.__index
									end
								end
								local bp = _rg(bo, "UpdateSpeed")
								local bq = _rg(bo, "UpdateVelocity")
								if type(bp) == "function" then
									lh.base = bo
									lh.origUpdateSpeed = bp
									lh.wrapSpeed = function(br, ...)
										if a4("LegitSpeed", _F) and type(br) == "table" then
											if type(br.Speed) == "number" and br.Speed < 14 then
												br.Speed = 14
											end
											if type(br.WalkSpeed) == "number" and br.WalkSpeed < 14 then
												br.WalkSpeed = 14
											end
										end
										return bp(br, ...)
									end
									_rs(bo, "UpdateSpeed", lh.wrapSpeed)
								end
								if type(bq) == "function" then
									lh.origUpdateVelocity = bq
									lh.wrapVelocity = function(br, ...)
										if a4("LegitSpeed", _F) and type(br) == "table" then
											if type(br.Acceleration) == "number" then
												br.Acceleration = _mx(br.Acceleration, 99)
											end
										end
										return bq(br, ...)
									end
									_rs(bo, "UpdateVelocity", lh.wrapVelocity)
								end
							end
							if not lh.mvCtrl then
								local bo = bi.findMovementController()
								if bo then
									local bp = _rg(bo, "GetAcceleration")
									if type(bp) == "function" then
										lh.mvCtrl = bo
										lh.origAcc = bp
										lh.wrapAcc = function(...)
											if a4("LegitSpeed", _F) then
												return 99
											end
											return bp(...)
										end
										_rs(bo, "GetAcceleration", lh.wrapAcc)
									end
								end
							end
							if not lh.guardCtrl then
								local bo = bi.findGuardController()
								if bo then
									local bp = _rg(bo, "GetLateral")
									if type(bp) == "function" then
										lh.guardCtrl = bo
										lh.origLat = bp
										lh.wrapLat = function(...)
											if a4("LegitSpeed", _F) then
												return 99
											end
											return bp(...)
										end
										_rs(bo, "GetLateral", lh.wrapLat)
									end
								end
							end
						end
						bj.installLegitSpeedHooks = bm
						local function bn()
							local ch = bj.CollisionHook
							if type(ch.tbl) == "table" and ch.wrapUpdate then
								_pc(function()
									if _rg(ch.tbl, "Update") == ch.wrapUpdate then
										_rs(ch.tbl, "Update", ch.origUpdate)
									end
								end)
							end
							ch.tbl = nil
							ch.origUpdate = nil
							ch.wrapUpdate = nil
						end
						bj.restoreCollisionHook = bn
						local function bo()
							local st = bi.findClientState()
							if type(st) ~= "table" then
								return
							end
							local bp = _rg(st, "Collision")
							if type(bp) ~= "table" then
								return
							end
							local ch = bj.CollisionHook
							if ch.tbl == bp and _rg(bp, "Update") == ch.wrapUpdate then
								return
							end
							bn()
							local bq = _rg(bp, "Update")
							if type(bq) == "function" then
								ch.tbl = bp
								ch.origUpdate = bq
								ch.wrapUpdate = function(...)
									if a4("NoPlayerCollision", _F) or a4("AntiPush", _F) then
										return
									end
									return bq(...)
								end
								_rs(bp, "Update", ch.wrapUpdate)
							end
						end
						bj.installCollisionHook = bo
						local function bp()
							for bq, br in _pr(bj.NoClipParts) do
								if _tf(bq) == "Instance" and bq.Parent and bq:IsA("BasePart") then
									_pc(function()
										bq.CanCollide = br
									end)
								end
							end
							table.clear(bj.NoClipParts)
						end
						bj.restoreNoClipParts = bp
						local function bq()
							local br = a7()
							if br and bj.OrigJumpPower ~= nil then
								_pc(function()
									br.JumpPower = bj.OrigJumpPower
									if bj.OrigUseJumpPower ~= nil then
										br.UseJumpPower = bj.OrigUseJumpPower
									end
								end)
								bj.OrigJumpPower = nil
								bj.OrigUseJumpPower = nil
							end
						end
						bj.restoreJumpPower = bq
						local function br(bs)
							local bt = _F
							_pc(function()
								if settings and settings():FindFirstChild("Network") then
									local bu = settings().Network
									if bs then
										if bj.OrigNetLag == nil then
											bj.OrigNetLag = bu.IncomingReplicationLag
										end
										bu.IncomingReplicationLag = 10
										bj.LagTimerAt = os.clock()
										bt = _T
									else
										bu.IncomingReplicationLag = bj.OrigNetLag or 0
										bj.OrigNetLag = nil
										bj.LagTimerAt = 0
										bt = _T
									end
								end
							end)
							if not bt and bs then
								bi.notify(
									"Lag Switch",
									"Your executor does not expose Network.IncomingReplicationLag",
									3
								)
							end
						end
						bj.setLagSwitchState = br
						if bd then
							local bs = bd:AddGroupbox("Movement Tuning", "gauge")
							if bs then
								bi.addDropdownSafe(bs, "SpeedMode", {
									Text = "Speed Mode",
									Description = "How speed boost moves you",
									Values = { "WalkSpeed", "Velocity", "CFrame" },
									Default = "WalkSpeed",
									Callback = function(v)
										aP.SpeedMode = v or "WalkSpeed"
									end,
								})
								bi.addToggleSafe(bs, "InfiniteStamina", {
									Text = "Infinite Stamina",
									Description = "Keeps your stamina bar full while sprinting and dribbling",
									Default = _F,
									Callback = function(v)
										aP.InfiniteStamina = v == _T
									end,
								})
								bi.addToggleSafe(bs, "AutoSprint", {
									Text = "Auto Sprint",
									Description = "Holds sprint stamina state automatically while moving",
									Default = _F,
									Callback = function(v)
										aP.AutoSprint = v == _T
									end,
								})
								bi.addToggleSafe(bs, "NoCold", {
									Text = "No Cold Streak",
									Description = "Clears cold/slump attributes on your character",
									Default = _F,
									Callback = function(v)
										aP.NoCold = v == _T
									end,
								})
								bi.addToggleSafe(bs, "JumpBoost", {
									Text = "Jump Height Boost",
									Description = "Increases your vertical jump height",
									Default = _F,
									Callback = function(v)
										aP.JumpBoost = v == _T
										if not aP.JumpBoost then
											bq()
										end
									end,
								})
								bi.addSliderSafe(bs, "JumpPowerVal", {
									Text = "Jump Power",
									Description = "Vertical launch power when Jump Boost is active",
									Default = 55,
									Min = 50,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										aP.JumpPowerVal = _tn(v) or 55
									end,
								})
								bi.addToggleSafe(bs, "NoClip", {
									Text = "Noclip",
									Description = "Walk through court barriers and props",
									Default = _F,
									Callback = function(v)
										aP.NoClip = v == _T
										if not aP.NoClip then
											bp()
										end
									end,
								})
								bi.addToggleSafe(bs, "NoJumpCooldown", {
									Text = "No Jump Cooldown",
									Description = "Clears jump debounce attributes immediately",
									Default = _F,
									Callback = function(v)
										aP.NoJumpCooldown = v == _T
									end,
								})
								bi.addSliderSafe(bs, "LagSwitchMaxSeconds", {
									Text = "Lag Switch Auto-Release",
									Description = "Auto-releases lag switch after this many seconds (0 = manual)",
									Default = 5,
									Min = 0,
									Max = 15,
									Decimals = 1,
									Suffix = "s",
									Callback = function(v)
										aP.LagSwitchMaxSeconds = _tn(v) or 5
									end,
								})
							end
						end
						local function bs(dt)
							local bt = a5()
							local bu = a7()
							local bv = a6()
							local bw = os.clock()
							if a4("LegitSpeed", _F) then
								if bt then
									if bt:GetAttribute("Speed") ~= 14 then
										bt:SetAttribute("Speed", 14)
									end
									if bt:GetAttribute("Acceleration") ~= 99 then
										bt:SetAttribute("Acceleration", 99)
									end
									if bt:GetAttribute("LateralSpeed") ~= 99 then
										bt:SetAttribute("LateralSpeed", 99)
									end
								end
								if bu and bu.WalkSpeed < 14 then
									if aQ.WalkSpeed == nil then
										aQ.WalkSpeed = bu.WalkSpeed
									end
									bu.WalkSpeed = 14
								end
								if bw - bj.LastLegitScan > 0.5 then
									bj.LastLegitScan = bw
									bm()
								end
							elseif bj.LegitHook.base ~= nil then
								bl()
								if bt and bt:GetAttribute("Speed") == 14 then
									bt:SetAttribute("Speed", 10)
								end
							end
							if a4("SpeedEnabled", _F) and bu and bv then
								local bx = a4("SpeedMode", "WalkSpeed")
								local by = _tn(a4("SpeedMult", 10)) or 10
								local bz = 16 + by
								if bx == "WalkSpeed" then
									if bu.WalkSpeed < bz then
										bu.WalkSpeed = bz
									end
								elseif bx == "Velocity" then
									local bA = bu.MoveDirection
									if bA.Magnitude > 0.05 then
										local bB = _vn(bA.X, 0, bA.Z)
										if bB.Magnitude > 0.01 then
											local v = bv.AssemblyLinearVelocity
											bv.AssemblyLinearVelocity = _vn(bB.Unit.X * bz, v.Y, bB.Unit.Z * bz)
										end
									end
								elseif bx == "CFrame" then
									local bA = bu.MoveDirection
									if bA.Magnitude > 0.05 then
										local bB = _mx(bz - 16, 0) * (dt or 0.016)
										if bB > 0 and bB < 2.5 then
											bv.CFrame = bv.CFrame + (_vn(bA.X, 0, bA.Z).Unit * bB)
										end
									end
								end
							end
							if a4("InfiniteStamina", _F) and bt then
								local bx = _tn(bt:GetAttribute("Stamina"))
								if bx == nil or bx < 100 then
									bt:SetAttribute("Stamina", 100)
								end
								if bt:GetAttribute("Energy") ~= nil then
									bt:SetAttribute("Energy", 100)
								end
							end
							if a4("AutoSprint", _F) and bt and bu and bu.MoveDirection.Magnitude > 0.05 then
								bt:SetAttribute("Sprinting", _T)
							end
							if a4("NoCold", _F) and bt then
								if bt:GetAttribute("Cold") == _T then
									bt:SetAttribute("Cold", _F)
								end
								if bt:GetAttribute("Slump") == _T then
									bt:SetAttribute("Slump", _F)
								end
							end
							if a4("NoStun", _F) then
								if bt then
									if bt:GetAttribute("Stunned") == _T then
										bt:SetAttribute("Stunned", _F)
									end
									if bt:GetAttribute("AnkleBroken") == _T then
										bt:SetAttribute("AnkleBroken", _F)
									end
									if bt:GetAttribute("Fallen") == _T then
										bt:SetAttribute("Fallen", _F)
									end
									if bt:GetAttribute("Ragdoll") == _T then
										bt:SetAttribute("Ragdoll", _F)
									end
								end
								if bu then
									if bu.PlatformStand then
										bu.PlatformStand = _F
									end
									if bu.Sit then
										bu.Sit = _F
									end
								end
							end
							if a4("NoJumpCooldown", _F) and bt then
								if bt:GetAttribute("JumpCooldown") == _T then
									bt:SetAttribute("JumpCooldown", _F)
								end
								if bt:GetAttribute("Debounce") == _T then
									bt:SetAttribute("Debounce", _F)
								end
							end
							if a4("JumpBoost", _F) and bu then
								if bj.OrigJumpPower == nil then
									bj.OrigJumpPower = bu.JumpPower
									bj.OrigUseJumpPower = bu.UseJumpPower
								end
								bu.UseJumpPower = _T
								bu.JumpPower = _tn(a4("JumpPowerVal", 55)) or 55
							end
							if a4("NoClip", _F) and bt then
								for _, bx in _ip(bt:GetDescendants()) do
									if bx:IsA("BasePart") then
										if bj.NoClipParts[bx] == nil then
											bj.NoClipParts[bx] = bx.CanCollide
										end
										bx.CanCollide = _F
									end
								end
							end
							if a4("AntiPush", _F) and bv and bu then
								if bu.MoveDirection.Magnitude > 0.1 then
									local bx = _vn(bu.MoveDirection.X, 0, bu.MoveDirection.Z).Unit
									local by = bv.AssemblyLinearVelocity
									local bz = _vn(by.X, 0, by.Z)
									local bA = bz:Dot(bx)
									local bB = 14
									if bA < bB then
										local bC = bx * bB
										bv.AssemblyLinearVelocity = _vn(bC.X, by.Y, bC.Z)
									end
								end
								if bt and bt:GetAttribute("Pushed") == _T then
									bt:SetAttribute("Pushed", _F)
								end
							end
							if a4("NoPlayerCollision", _F) or a4("AntiPush", _F) then
								if bw - bj.LastMoveScan > 1.0 then
									bj.LastMoveScan = bw
									bo()
								end
							elseif bj.CollisionHook.tbl ~= nil then
								bn()
							end
							if a4("LagSwitch", _F) then
								local bx = _tn(a4("LagSwitchMaxSeconds", 5)) or 5
								if bj.LagTimerAt == 0 then
									bj.LagTimerAt = bw
								elseif bx > 0 and (bw - bj.LagTimerAt) >= bx then
									local by = aN
										and (
											(aN.Options and aN.Options.LagSwitch) or (
												aN.Toggles and aN.Toggles.LagSwitch
											)
										)
									if by and type(by.SetValue) == "function" then
										_pc(by.SetValue, by, _F)
									else
										aP.LagSwitch = _F
										br(_F)
									end
									bj.LagTimerAt = 0
								end
							elseif bj.LagTimerAt ~= 0 then
								bj.LagTimerAt = 0
							end
						end
						bi.registerStepHook("Visuals_MovementStep", bs)
						bi.registerUnloadHook(function()
							bl()
							bn()
							bp()
							bq()
							if bj.OrigNetLag ~= nil then
								br(_F)
							end
						end)
					end
					local bk = {
						UnlockAll = { active = _F, hookedSvc = nil, origEquip = nil, savedAppearance = {}, origOwned = {} },
						Mascots = {
							PRESETS = {
								{ "Tung Tung Sahur", 164815366314625 },
								{ "Brr Brr Patapim", 168172198202002 },
								{ "SpongeBob", 202718690054997 },
								{ "Patrick", 226771926641501 },
								{ "Iron Man", 16913587091 },
								{ "Spider-Man", 24062303475423 },
								{ "Batman", 163469843310033 },
								{ "Ronaldo", 153743446819771 },
								{ "Sun Man", 191207971903334 },
								{ "Skeleton", 15021396217542 },
								{ "Anime Girl", 159462235373875 },
								{ "Homer Simpson", 17492184991 },
								{ "Shrek", 64422913342594 },
								{ "Hulk", 16913644211 },
								{ "Sonic", 232759080760841 },
								{ "Stitch", 137589028642257 },
								{ "Kermit", 258748739911726 },
								{ "Donald Duck", 146747203080828 },
								{ "Goofy", 24681294246364 },
								{ "Pingu", 1266995 },
								{ "Elmo", 183824605809961 },
								{ "Grinch", 1178499 },
								{ "Among Us", 75463815306430 },
								{ "Siren Head", 210550612356755 },
								{ "Tinky Winky", 145841283576447 },
								{ "Barry The Bee", 240156014745697 },
								{ "Zombie", 113534979625002 },
								{ "Meme Dog", 249202153366787 },
								{ "Mini Me", 75783439819431 },
								{ "Capybara", 295597 },
								{ "Polar Bear", 345925 },
								{ "Calico Cat", 345705 },
								{ "Puppy", 351386 },
								{ "Panda", 6441 },
								{ "Roast Chicken", 1113499 },
								{ "Chill Guy", 1340396 },
								{ "Peter Griffin", 36623002115889 },
								{ "Minion", 248092337678024 },
								{ "Mickey Mouse", 103517651117135 },
								{ "Garfield", 281021804190926 },
								{ "Bluey", 211307076938051 },
								{ "Metal Sonic", 146367031579284 },
								{ "Gojo", 188817525487515 },
								{ "Gorilla", 110949949140403 },
								{ "Velociraptor", 188772407256186 },
								{ "Rainbow Stickman", 10497854167194 },
								{ "Astronaut Cat", 568795 },
								{ "Banana", 31088705065362 },
								{ "Ghost", 207607392314195 },
								{ "Cow", 1655109 },
								{ "Snowman", 162478888826040 },
								{ "Teletubby", 38513884007120 },
							},
							pbMap = {},
							bundleMap = {},
							foundMap = {},
							dropdownList = {},
							bodies = {},
							hiddenParts = {},
							welds = {},
							appliedChar = nil,
							appliedKey = nil,
							busy = _F,
							cacheFile = "KatalystHub/PracticalBasketball/mascots.json",
						},
						GreenFX = { controller = nil, origRunEffect = nil, wrapRunEffect = nil, made = {}, lastColorSig = "" },
						Logos = {
							PRESETS = {
								Owner = { badge = "OWNER", color = _cr(255, 215, 0) },
								Moderator = { badge = "MOD", color = _cr(80, 200, 255) },
								YouTube = { badge = "YT", color = _cr(255, 55, 55) },
								Twitch = { badge = "TTV", color = _cr(169, 112, 255) },
								Tiktok = { badge = "TT", color = _cr(255, 75, 135) },
								Music = { badge = "♪", color = _cr(120, 255, 175) },
							},
							lastLogoKey = nil,
							lastNameHide = _F,
							origDisplayDistance = nil,
						},
						Spoofer = { savedTexts = {}, savedAttrs = {}, lastSig = "", lastScanAt = 0 },
						Emotes = {
							track = nil,
							map = {
								["Wave"] = "rbxassetid://507770239",
								["Point"] = "rbxassetid://507770453",
								["Cheer"] = "rbxassetid://507770677",
								["Laugh"] = "rbxassetid://507770818",
								["Dance 1"] = "rbxassetid://507771019",
								["Dance 2"] = "rbxassetid://507776043",
								["Dance 3"] = "rbxassetid://507777268",
								["Salute"] = "rbxassetid://3360689775",
								["Stadium"] = "rbxassetid://3360686498",
								["Shrug"] = "rbxassetid://3360692915",
								["Tilt"] = "rbxassetid://3360695816",
							},
						},
					}
					bh.Identity = bk
					do
						local UA = bk.UnlockAll
						local function bl()
							return bi.scanGCByKeys({ { key = "ProfileData", kind = "table" } })
						end
						local function bm()
							local bn = bl()
							if bn and type(_rg(bn, "ProfileData")) == "table" then
								local pd = _rg(bn, "ProfileData")
								if type(_rg(pd, "Inventory")) == "table" then
									return pd
								end
							end
							return nil
						end
						local function bn()
							return bi.scanGCByKeys({
								{ key = "EquipItem", kind = "function" },
								{ key = "GetShoe", kind = "function" },
							})
						end
						local function bo()
							local bp = a5()
							if not bp or type(getgc) ~= "function" then
								return nil
							end
							local ok, bq = _pc(getgc, _T)
							if not ok or type(bq) ~= "table" then
								return nil
							end
							for _, br in _ip(bq) do
								if
									type(br) == "table"
									and _rg(br, "model") == bp
									and type(_rg(br, "appearanceData")) == "table"
								then
									return br
								end
							end
							return nil
						end
						local function bp(bq)
							local br = bo()
							if not br or type(br.appearanceData) ~= "table" then
								return _F
							end
							for k, v in _pr(bq) do
								if UA.savedAppearance[k] == nil then
									local bs = br.appearanceData[k]
									UA.savedAppearance[k] = (bs == nil) and _F or bs
								end
								br.appearanceData[k] = v
							end
							if type(br.ReloadChangedAppearance) == "function" then
								_pc(br.ReloadChangedAppearance, br, bq)
							end
							return _T
						end
						bk.applyAppearancePatch = bp
						local function bq(br, bs, bt, bu)
							if br == "Shoes" then
								return { Shoes = { RightShoe = { bs, bu }, LeftShoe = { bs, bu } } }
							elseif br == "Shirt" or br == "Pants" or br == "Jersey" then
								local bv = (bt == bs) and "" or bs
								return { [br] = bv }
							elseif type(bt) == "table" and bt[1] and type(bt[1]) == "table" and bt[1][1] == bs then
								return { [br] = {} }
							else
								return { [br] = { { bs, bu } } }
							end
						end
						local function br()
							if UA.active then
								return
							end
							UA.active = _T
							local pd = bm()
							if pd and type(pd.Inventory) == "table" then
								for bs, bt in _pr(pd.Inventory) do
									if type(bt) == "table" then
										for bu, bv in _pr(bt) do
											if type(bv) == "table" and bv.Owned == _F then
												_tin(UA.origOwned, { tbl = bv, key = "Owned", val = _F })
												bv.Owned = _T
											elseif bv == _F then
												_tin(UA.origOwned, { tbl = bt, key = bu, val = _F })
												bt[bu] = _T
											end
										end
									end
								end
							end
							local bs = bn()
							if bs and type(_rg(bs, "EquipItem")) == "function" and UA.hookedSvc ~= bs then
								local bt = _rg(bs, "EquipItem")
								UA.hookedSvc = bs
								UA.origEquip = bt
								_rs(bs, "EquipItem", function(bu, bv, bw, bx, ...)
									if a4("UnlockAll", _F) then
										local by = bo()
										local bz = by and by.appearanceData and by.appearanceData[bv]
										local bA = bq(bv, bw, bz, bx)
										if bp(bA) then
											return _T
										end
									end
									return bt(bu, bv, bw, bx, ...)
								end)
							end
							local bt = a2 and a2:FindFirstChildOfClass("PlayerGui")
							if bt then
								for _, bu in _ip(bt:GetDescendants()) do
									if bu:IsA("GuiObject") and bu:GetAttribute("Locked") == _T then
										bu:SetAttribute("KH_WasLocked", _T)
										bu:SetAttribute("Locked", _F)
									end
								end
							end
						end
						local function bs()
							if not UA.active then
								return
							end
							UA.active = _F
							if UA.hookedSvc and UA.origEquip then
								_pc(function()
									_rs(UA.hookedSvc, "EquipItem", UA.origEquip)
								end)
							end
							UA.hookedSvc = nil
							UA.origEquip = nil
							for _, bt in _ip(UA.origOwned) do
								_pc(function()
									bt.tbl[bt.key] = bt.val
								end)
							end
							table.clear(UA.origOwned)
							if next(UA.savedAppearance) ~= nil then
								local bt = bo()
								if bt and type(bt.appearanceData) == "table" then
									local bu = {}
									for k, bv in _pr(UA.savedAppearance) do
										local bw = (bv == _F) and nil or bv
										bu[k] = bw
										bt.appearanceData[k] = bw
									end
									if type(bt.ReloadChangedAppearance) == "function" then
										_pc(bt.ReloadChangedAppearance, bt, bu)
									end
								end
							end
							table.clear(UA.savedAppearance)
							local bt = a2 and a2:FindFirstChildOfClass("PlayerGui")
							if bt then
								for _, bu in _ip(bt:GetDescendants()) do
									if bu:IsA("GuiObject") and bu:GetAttribute("KH_WasLocked") == _T then
										bu:SetAttribute("KH_WasLocked", nil)
										bu:SetAttribute("Locked", _T)
									end
								end
							end
						end
						bk.enableUnlockAll = br
						bk.disableUnlockAll = bs
					end
					do
						local M = bk.Mascots
						local function bl(bm, bn, bo)
							local bp = _ts(bm)
							if M.foundMap[bp] then
								return _F
							end
							M.foundMap[bp] = _ts(bn)
							M.bundleMap[bp] = _ts(bn)
							if bo then
								local bq = _tfd(M.dropdownList, "Custom")
								if bq then
									_tin(M.dropdownList, bq, bp)
								else
									_tin(M.dropdownList, bp)
								end
							end
							return _T
						end
						local function bm()
							table.clear(M.pbMap)
							table.clear(M.bundleMap)
							table.clear(M.foundMap)
							table.clear(M.dropdownList)
							local bn = aT and aT:FindFirstChild("Accessories")
							local bo = bn and bn:FindFirstChild("Mascots")
							if bo then
								local bp = {}
								for _, bq in _ip(bo:GetChildren()) do
									_tin(bp, bq.Name)
								end
								table.sort(bp)
								for _, nm in _ip(bp) do
									local bq = "PB: " .. nm
									M.pbMap[bq] = nm
									_tin(M.dropdownList, bq)
								end
							end
							for _, bp in _ip(M.PRESETS) do
								local nm = bp[1]
								local bq = _ts(bp[2])
								M.bundleMap[nm] = bq
								_tin(M.dropdownList, nm)
							end
							if type(isfile) == "function" and type(readfile) == "function" then
								local bp, bq = _pc(isfile, M.cacheFile)
								if bp and bq then
									local br, bs = _pc(readfile, M.cacheFile)
									if br and type(bs) == "string" then
										local bt, bu = _pc(aY.JSONDecode, aY, bs)
										if bt and type(bu) == "table" then
											for _, bv in _ip(bu) do
												if type(bv) == "table" and bv[1] and bv[2] then
													bl(_ts(bv[1]), bv[2], _T)
												end
											end
										end
									end
								end
							end
							_tin(M.dropdownList, "Custom")
						end
						bm()
						local function bn()
							if type(writefile) ~= "function" then
								return
							end
							if type(makefolder) == "function" then
								_pc(makefolder, "KatalystHub")
								_pc(makefolder, "KatalystHub/PracticalBasketball")
							end
							local bo = {}
							for k, v in _pr(M.foundMap) do
								_tin(bo, { k, v })
							end
							_pc(function()
								writefile(M.cacheFile, aY:JSONEncode(bo))
							end)
						end
						local function bo()
							local bp = _ts(a4("MascotPick", M.PRESETS[1][1]))
							if M.pbMap[bp] then
								return "PB", M.pbMap[bp]
							end
							if M.foundMap[bp] then
								return "Bundle", M.foundMap[bp]
							end
							if bp ~= "Custom" and M.bundleMap[bp] then
								return "Bundle", M.bundleMap[bp]
							end
							local bq = _ts(a4("MascotLink", ""))
							local br = bq:match("bundles/(%d+)") or bq:match("(%d+)")
							if br then
								return "Bundle", br
							end
							return nil, nil
						end
						local function bp()
							for _, bq in _ip(M.welds) do
								bi.disconnectConn(bq)
							end
							table.clear(M.welds)
							for _, bq in _ip(M.bodies) do
								if _tf(bq) == "Instance" and bq.Parent then
									_pc(bq.Destroy, bq)
								end
							end
							table.clear(M.bodies)
							for bq, br in _pr(M.hiddenParts) do
								if _tf(bq) == "Instance" and bq.Parent and (bq:IsA("BasePart") or bq:IsA("Decal")) then
									_pc(function()
										bq.Transparency = br
									end)
								end
							end
							table.clear(M.hiddenParts)
							M.appliedChar = nil
							M.appliedKey = nil
						end
						bk.clearMascotVisuals = bp
						local function bq(br, bs)
							if not br then
								return nil
							end
							local bt = br:FindFirstChild(bs)
							if bt and bt:IsA("BasePart") then
								return bt
							end
							local bu = {
								Torso = "UpperTorso",
								["Left Arm"] = "LeftUpperArm",
								["Right Arm"] = "RightUpperArm",
								["Left Leg"] = "LeftUpperLeg",
								["Right Leg"] = "RightUpperLeg",
							}
							local bv = bu[bs]
							if bv then
								return br:FindFirstChild(bv)
							end
							return br:FindFirstChild("HumanoidRootPart")
						end
						local function br(bs, bt)
							if not bs or not bt then
								return
							end
							local bu = bt:Clone()
							bu.Name = "_ZHMascotVisual"
							local bv =
								{ Script = _T, LocalScript = _T, ModuleScript = _T, Humanoid = _T, Animator = _T, Sound = _T }
							for _, d in _ip(bu:GetDescendants()) do
								if bv[d.ClassName] then
									d:Destroy()
								elseif d:IsA("BasePart") then
									d.Anchored = _F
									d.CanCollide = _F
									d.CanQuery = _F
									d.CanTouch = _F
									d.Massless = _T
								end
							end
							for _, d in _ip(bs:GetDescendants()) do
								if
									(d:IsA("BasePart") or d:IsA("Decal"))
									and d.Name ~= "HumanoidRootPart"
									and not d:IsDescendantOf(bu)
								then
									if M.hiddenParts[d] == nil then
										M.hiddenParts[d] = d.Transparency
									end
									d.Transparency = 1
								end
							end
							local bw = bi.getCharRoot(bs)
							local bx = bu:FindFirstChild("HumanoidRootPart")
								or bu.PrimaryPart
								or bu:FindFirstChildWhichIsA("BasePart")
							if bx and bw then
								if bu:IsA("Model") then
									bu:PivotTo(bw.CFrame)
								end
							end
							bu.Parent = bs
							_tin(M.bodies, bu)
							local by = {}
							for _, bz in _ip(bu:GetDescendants()) do
								if bz:IsA("BasePart") then
									local bA = bq(bs, bz.Name) or bw
									if bA then
										local bB = _iw("WeldConstraint")
										bB.Part0 = bA
										bB.Part1 = bz
										bB.Parent = bz
										bz.CFrame = bA.CFrame
										_tin(by, { bone = bA, part = bz })
									end
								end
							end
							if #by > 0 then
								local bz = aU.RenderStepped:Connect(function()
									if not bs.Parent or not bu.Parent or not a4("WearMascot", _F) then
										return
									end
									for _, bA in _ip(by) do
										if bA.bone.Parent and bA.part.Parent then
											bA.part.CFrame = bA.bone.CFrame
										end
									end
								end)
								_tin(M.welds, bz)
							end
						end
						local function bs(bt)
							local bu = _tn(bt)
							if not bu then
								return nil
							end
							local bv = nil
							local bw, bx = _pc(function()
								return a1:GetProductInfo(bu, Enum.InfoType.Asset)
							end)
							local by = bi.getRequestFn()
							if by then
								local bz = _sf("https://catalog.roblox.com/v1/bundles/%d/details", bu)
								local bA, bB = _pc(by, { Url = bz, Method = "GET" })
								if
									bA
									and type(bB) == "table"
									and bB.StatusCode == 200
									and type(bB.Body) == "string"
								then
									local bC, bD = _pc(aY.JSONDecode, aY, bB.Body)
									if bC and type(bD) == "table" and type(bD.items) == "table" then
										for _, bE in _ip(bD.items) do
											if bE.type == "UserOutfit" and bE.id then
												local bF, bG =
													_pc(aS.GetHumanoidDescriptionFromOutfitId, aS, _tn(bE.id))
												if bF and bG then
													bv = bG
													break
												end
											end
										end
									end
								end
							end
							if not bv and bw and type(bx) == "table" then
								local bz, bA = _pc(aS.GetHumanoidDescriptionFromOutfitId, aS, bu)
								if bz and bA then
									bv = bA
								end
							end
							if not bv then
								return nil
							end
							local bz, bA = _pc(aS.CreateHumanoidModelFromDescription, aS, bv, Enum.HumanoidRigType.R15)
							if bz and bA then
								return bA
							end
							return nil
						end
						local function bt()
							if M.busy then
								return
							end
							local bu = a5()
							if not bu then
								return
							end
							local bv, bw = bo()
							if not bv or not bw then
								return
							end
							local bx = bv .. ":" .. _ts(bw)
							if M.appliedChar == bu and M.appliedKey == bx and #M.bodies > 0 then
								return
							end
							M.busy = _T
							bp()
							local by, bz = _pc(function()
								if bv == "PB" then
									local bA = aT and aT:FindFirstChild("Accessories")
									local bB = bA and bA:FindFirstChild("Mascots")
									local bC = bB and bB:FindFirstChild(bw)
									if bC then
										br(bu, bC)
										M.appliedChar = bu
										M.appliedKey = bx
									end
								elseif bv == "Bundle" then
									local bA = bs(bw)
									if bA then
										br(bu, bA)
										bA:Destroy()
										M.appliedChar = bu
										M.appliedKey = bx
									else
										bi.notify("Mascots", "Could not load bundle ID " .. _ts(bw), 3)
									end
								end
							end)
							if not by then
								warn("[KatalystHub:Mascots] " .. _ts(bz))
							end
							M.busy = _F
						end
						bk.applyMascotToLocalPlayer = bt
						local function bu(bv)
							local bw = bi.trimString(_ts(bv or ""))
							local bx = bw:match("bundles/(%d+)") or bw:match("^(%d+)$")
							if not bx then
								bi.notify("Mascots", "That isn't a bundle link or ID (use roblox.com/bundles/...)", 3)
								return
							end
							local by = bi.getRequestFn()
							if not by then
								bi.notify("Mascots", "Your executor cannot fetch Roblox catalog bundles", 3)
								return
							end
							_tks(function()
								local bz = "Bundle " .. bx
								local bA = "https://catalog.roblox.com/v1/bundles/" .. bx .. "/details"
								local bB, bC = _pc(by, { Url = bA, Method = "GET" })
								if
									bB
									and type(bC) == "table"
									and bC.StatusCode == 200
									and type(bC.Body) == "string"
								then
									local bD, bE = _pc(aY.JSONDecode, aY, bC.Body)
									if bD and type(bE) == "table" and type(bE.name) == "string" and bE.name ~= "" then
										bz = bE.name
									end
								end
								if bl(bz, bx, _T) then
									bn()
									local bD = aN and aN.Options and aN.Options.MascotPick
									if bD and type(bD.SetValues) == "function" then
										_pc(bD.SetValues, bD, M.dropdownList)
									end
									if bD and type(bD.SetValue) == "function" then
										_pc(bD.SetValue, bD, bz)
									end
									aP.MascotPick = bz
									bi.notify("Mascots", "Added: " .. bz, 3)
								else
									bi.notify("Mascots", bz .. " is already in your Mascot list", 2)
								end
							end)
						end
						bk.addMascotFromInput = bu
						local function bv(bw, bx)
							local by = a5()
							if not by then
								bi.notify("Scale", "No character found", 2)
								return
							end
							local bz = _mc(_tn(bw) or 1, 0.3, 5)
							if bx then
								local hs = by:FindFirstChild("HeadScale")
								if hs and hs:IsA("NumberValue") then
									hs.Value = bz
								else
									local bA = bi.getCharHead(by)
									if bA then
										bA.Size = _vn(2 * bz, bz, bz)
									end
								end
								return
							end
							local bA = { "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }
							local bB = _F
							for _, k in _ip(bA) do
								local nv = by:FindFirstChild(k)
								if nv and nv:IsA("NumberValue") then
									nv.Value = bz
									bB = _T
								end
							end
							if not bB then
								bi.notify("Scale", "R15 scale NumberValues not found on character", 2)
							end
						end
						bk.applyCharacterScale = bv
						if aN and aN.Options and aN.Options.MascotPick then
							local bw = aN.Options.MascotPick
							if type(bw.SetValues) == "function" then
								_pc(bw.SetValues, bw, M.dropdownList)
							end
						end
						if bf then
							local bw = bf:AddGroupbox("Mascot & Scale Tools", "sparkles")
							if bw then
								bi.addInputSafe(bw, "MascotSearch", {
									Text = "Add Mascot Bundle",
									Description = "Paste any bundle link or ID from Roblox, then press Add",
									Default = "",
									Placeholder = "roblox.com/bundles/...",
									Callback = function(v)
										aP.MascotSearch = _ts(v or "")
									end,
								})
								if bi.isControlMissing("MascotScale") then
									bw:AddButton({
										Text = "Add Bundle To Mascots",
										Description = "Fetches bundle info and saves it to your Mascot list",
										Callback = function()
											bu(a4("MascotSearch", ""))
										end,
									})
								end
								bi.addSliderSafe(bw, "MascotScale", {
									Text = "Character Scale",
									Description = "Resizes your R15 character locally",
									Default = 1,
									Min = 0.4,
									Max = 3,
									Decimals = 2,
									Suffix = "x",
									Callback = function(v)
										aP.MascotScale = _tn(v) or 1
										bv(aP.MascotScale, _F)
									end,
								})
								bi.addToggleSafe(bw, "BigHead", {
									Text = "Big Head",
									Description = "Scales your character's HeadScale to 3x",
									Default = _F,
									Callback = function(v)
										aP.BigHead = v == _T
										bv(aP.BigHead and 3 or 1, _T)
									end,
								})
							end
						end
					end
					do
						local G = bk.GreenFX
						local function bl()
							local bm = aT and aT:FindFirstChild("Aero")
							local shared = bm and bm:FindFirstChild("Shared")
							if shared then
								for _, bn in _ip(shared:GetChildren()) do
									local ge = bn:FindFirstChild("GreenEffects")
									if ge and ge:IsA("ModuleScript") then
										local bo, bp = _pc(require, ge)
										if bo and type(bp) == "table" and type(bp.Effects) == "table" then
											return bp.Effects
										end
									end
								end
							end
							return nil
						end
						local function bm()
							local bn = aT and aT:FindFirstChild("Assets")
							local bo = bn and bn:FindFirstChild("Models")
							return bo and bo:FindFirstChild("GreenEffects") or nil
						end
						local function bn()
							local bo = { "My Effect" }
							local bp = bl()
							if bp then
								for k in _pr(bp) do
									if k ~= "My Effect" then
										_tin(bo, _ts(k))
									end
								end
							end
							local bq = bm()
							if bq then
								for _, br in _ip(bq:GetChildren()) do
									if not _tfd(bo, br.Name) then
										_tin(bo, br.Name)
									end
								end
							end
							table.sort(bo)
							return bo
						end
						local function bo(ns, bp)
							local bq = {}
							for _, kp in _ip(ns.Keypoints) do
								_tin(bq, NumberSequenceKeypoint.new(kp.Time, kp.Value * bp, kp.Envelope * bp))
							end
							return NumberSequence.new(bq)
						end
						local function bp()
							for _, bq in _ip(G.made) do
								if _tf(bq) == "Instance" and bq.Parent then
									_pc(bq.Destroy, bq)
								end
							end
							table.clear(G.made)
							local bq = bl()
							if bq then
								bq["My Effect"] = nil
							end
						end
						local function bq()
							bp()
							if not a4("CustomGreenFX", _F) or a4("GreenFXPick", "My Effect") ~= "My Effect" then
								return
							end
							local br = bm()
							if not br then
								return
							end
							local bs = a4("GreenFXBase", "")
							local bt = (bs ~= "" and br:FindFirstChild(bs)) or br:GetChildren()[1]
							if not bt then
								return
							end
							local bu = bt:Clone()
							bu.Name = "My Effect"
							local c1 = a4("GreenFXColor1", _cr(170, 0, 255))
							local c2 = a4("GreenFXColor2", _cr(0, 255, 255))
							local sz = _tn(a4("GreenFXSize", 1)) or 1
							local bv = bi.trimString(_ts(a4("GreenFXImage", "")))
							local bw = bi.trimString(_ts(a4("GreenFXSound", "")))
							local bx = ColorSequence.new({
								ColorSequenceKeypoint.new(0, c1),
								ColorSequenceKeypoint.new(1, c2),
							})
							for _, by in _ip(bu:GetDescendants()) do
								if by:IsA("ParticleEmitter") then
									by.Color = bx
									if sz ~= 1 then
										_pc(function()
											by.Size = bo(by.Size, sz)
										end)
									end
									if bv ~= "" then
										local bz = bv:find("rbxassetid://") and bv
											or ("rbxassetid://" .. (bv:match("(%d+)") or bv))
										by.Texture = bz
									end
								elseif by:IsA("Beam") or by:IsA("Trail") then
									by.Color = bx
								elseif by:IsA("PointLight") or by:IsA("SpotLight") then
									by.Color = c1
								elseif by:IsA("Sound") and bw ~= "" then
									local bz = bw:find("rbxassetid://") and bw
										or ("rbxassetid://" .. (bw:match("(%d+)") or bw))
									by.SoundId = bz
								end
							end
							bu.Parent = br
							_tin(G.made, bu)
							local by = bl()
							if by then
								by["My Effect"] = { Name = "My Effect", Model = bu }
							end
						end
						local function br()
							return bi.scanGCByKeys({
								{ key = "RunEffect", kind = "function" },
								{ key = "BindRender", kind = "function" },
							})
						end
						local function bs()
							if G.controller and G.origRunEffect then
								_pc(function()
									if _rg(G.controller, "RunEffect") == G.wrapRunEffect then
										_rs(G.controller, "RunEffect", G.origRunEffect)
									end
								end)
							end
							G.controller = nil
							G.origRunEffect = nil
							G.wrapRunEffect = nil
						end
						local function bt()
							if G.controller then
								return _T
							end
							local bu = br()
							if not bu then
								return _F
							end
							local bv = _rg(bu, "RunEffect")
							if type(bv) ~= "function" then
								return _F
							end
							G.controller = bu
							G.origRunEffect = bv
							G.wrapRunEffect = function(bw, bx, by, ...)
								if a4("CustomGreenFX", _F) and bx == a2 then
									local bz = _ts(a4("GreenFXPick", "My Effect"))
									if bz == "My Effect" then
										bq()
									end
									return bv(bw, bx, bz, ...)
								end
								return bv(bw, bx, by, ...)
							end
							_rs(bu, "RunEffect", G.wrapRunEffect)
							return _T
						end
						if bf then
							local bu = bf:AddGroupbox("Custom Green Effect", "sparkles")
							if bu then
								local bv = bn()
								bi.addToggleSafe(bu, "CustomGreenFX", {
									Text = "Custom Green Effect",
									Description = "Overrides your green release effect locally",
									Default = _F,
									Callback = function(v)
										aP.CustomGreenFX = v == _T
										if aP.CustomGreenFX then
											bt()
											bq()
										else
											bs()
											bp()
										end
									end,
								})
								bi.addDropdownSafe(bu, "GreenFXPick", {
									Text = "Green Effect",
									Description = "Pick My Effect or any game green effect",
									Values = bv,
									Default = "My Effect",
									Callback = function(v)
										aP.GreenFXPick = v or "My Effect"
										if a4("CustomGreenFX", _F) then
											bq()
										end
									end,
								})
								bi.addDropdownSafe(bu, "GreenFXBase", {
									Text = "Base Template",
									Description = "Base particle model used for My Effect",
									Values = bv,
									Default = bv[1] or "My Effect",
									Callback = function(v)
										aP.GreenFXBase = v or ""
										if a4("CustomGreenFX", _F) then
											bq()
										end
									end,
								})
								local bw = bu:AddLabel("Effect Colors")
								if bw then
									bi.addColorPickerSafe(bw, "GreenFXColor1", {
										Default = _cr(170, 0, 255),
										Title = "Primary Green Color",
										Callback = function(c)
											aP.GreenFXColor1 = c
											if a4("CustomGreenFX", _F) then
												bq()
											end
										end,
									})
									bi.addColorPickerSafe(bw, "GreenFXColor2", {
										Default = _cr(0, 255, 255),
										Title = "Secondary Green Color",
										Callback = function(c)
											aP.GreenFXColor2 = c
											if a4("CustomGreenFX", _F) then
												bq()
											end
										end,
									})
								end
								bi.addSliderSafe(bu, "GreenFXSize", {
									Text = "Particle Size",
									Description = "Scale multiplier for My Effect particles",
									Default = 1,
									Min = 0.3,
									Max = 3,
									Decimals = 2,
									Suffix = "x",
									Callback = function(v)
										aP.GreenFXSize = _tn(v) or 1
										if a4("CustomGreenFX", _F) then
											bq()
										end
									end,
								})
								bi.addInputSafe(bu, "GreenFXImage", {
									Text = "Custom Particle Image",
									Description = "Optional decal/asset ID for particles",
									Default = "",
									Placeholder = "rbxassetid://...",
									Callback = function(v)
										aP.GreenFXImage = _ts(v or "")
										if a4("CustomGreenFX", _F) then
											bq()
										end
									end,
								})
								bi.addInputSafe(bu, "GreenFXSound", {
									Text = "Custom Sound ID",
									Description = "Optional sound asset ID on green",
									Default = "",
									Placeholder = "rbxassetid://...",
									Callback = function(v)
										aP.GreenFXSound = _ts(v or "")
										if a4("CustomGreenFX", _F) then
											bq()
										end
									end,
								})
							end
						end
						bk.clearCustomGreenEffect = bp
						bk.unhookGreenEffectController = bs
						bk.hookGreenEffectController = bt
					end
					do
						local L = bk.Logos
						local function bl()
							local bm = a5()
							if not bm then
								return
							end
							local bn = bm:FindFirstChild("KH_HeadLogo")
							if bn then
								bn:Destroy()
							end
							local bo = bi.getCharHead(bm)
							if bo then
								local bp = bo:FindFirstChild("_ZHLogo")
								if bp then
									bp:Destroy()
								end
								local bq = bo:FindFirstChild("HeadLogo")
								if bq and bq:GetAttribute("KH_Hidden") then
									bq:SetAttribute("KH_Hidden", nil)
									_pc(function()
										bq.Enabled = _T
									end)
								end
							end
							local bp = bm:FindFirstChild("HeadLogo")
							if bp and bp:GetAttribute("KH_Hidden") then
								bp:SetAttribute("KH_Hidden", nil)
								_pc(function()
									bp.Enabled = _T
								end)
							end
						end
						local function bm()
							local bn = _ts(a4("HeadLogo", "None"))
							local bo = bi.trimString(_ts(a4("CustomLogo", "")))
							local bp = bn .. "|" .. bo
							local bq = a5()
							local br = bi.getCharHead(bq)
							if not bq or not br then
								return
							end
							if bn == "None" then
								if L.lastLogoKey ~= nil then
									bl()
									L.lastLogoKey = nil
								end
								return
							end
							local bs = br:FindFirstChild("_ZHLogo") or bq:FindFirstChild("KH_HeadLogo")
							if bs and L.lastLogoKey == bp then
								return
							end
							bl()
							local bt = br:FindFirstChild("HeadLogo") or bq:FindFirstChild("HeadLogo")
							if bt and (bt:IsA("BillboardGui") or bt:IsA("SurfaceGui")) then
								if bt.Enabled then
									bt:SetAttribute("KH_Hidden", _T)
									bt.Enabled = _F
								end
							end
							local bb = _iw("BillboardGui")
							bb.Name = "KH_HeadLogo"
							bb.Size = _uo(110, 32)
							bb.StudsOffset = _vn(0, 2.75, 0)
							bb.AlwaysOnTop = _T
							bb.Adornee = br
							bb.Parent = bq
							local bu = L.PRESETS[bn]
							local bv = bo:match("(%d+)")
							if bn == "Custom" and bv and _tn(bv) then
								local bw = _iw("ImageLabel")
								bw.Name = "LogoImage"
								bw.Size = _uo(28, 28)
								bw.Position = _us(0.5, 0.5)
								bw.AnchorPoint = _v2(0.5, 0.5)
								bw.BackgroundTransparency = 1
								bw.Image = "rbxthumb://type=Asset&id=" .. bv .. "&w=150&h=150"
								bw.Parent = bb
							else
								local bw = _iw("TextLabel")
								bw.Name = "LogoLabel"
								bw.Size = _us(1, 1)
								bw.BackgroundTransparency = 1
								bw.Font = Enum.Font.GothamBold
								bw.TextSize = 15
								bw.TextStrokeTransparency = 0.15
								bw.TextColor3 = bu and bu.color or _cr(207, 125, 227)
								if bn == "Custom" then
									bw.Text = (bo ~= "" and bo) or "[Custom]"
								else
									bw.Text = "[" .. (bu and bu.badge or bn) .. "]"
								end
								bw.Parent = bb
							end
							aQ.LogoGui = bb
							L.lastLogoKey = bp
						end
						bk.applyHeadLogo = bm
						bk.removeHeadLogo = bl
						local function bn(bo)
							local bp = a7()
							if not bp then
								return
							end
							if bo then
								if L.origDisplayDistance == nil then
									L.origDisplayDistance = bp.DisplayDistanceType
								end
								bp.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
							elseif L.origDisplayDistance ~= nil then
								bp.DisplayDistanceType = L.origDisplayDistance
								L.origDisplayDistance = nil
							else
								bp.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
							end
						end
						bk.applyHideMyName = bn
						local function bo()
							local tr = bk.Emotes.track
							bk.Emotes.track = nil
							if tr then
								_pc(function()
									tr:Stop(0.15)
								end)
							end
						end
						local function bp(bq)
							local br = a7()
							local bs = br and br:FindFirstChildOfClass("Animator")
							if not bs then
								bi.notify("Emotes", "No Animator found on character", 2)
								return _F
							end
							local bt = bk.Emotes.map[bq]
							if not bt then
								return _F
							end
							bo()
							local bu = _iw("Animation")
							bu.AnimationId = bt
							local bv, bw = _pc(bs.LoadAnimation, bs, bu)
							bu:Destroy()
							if bv and bw then
								bk.Emotes.track = bw
								bw.Priority = Enum.AnimationPriority.Action
								bw.Looped = _F
								bw:Play(0.15)
								return _T
							end
							return _F
						end
						bk.playEmote = bp
						bk.stopEmote = bo
						if bf then
							local bq = bf:AddGroupbox("Name Hide & Emotes", "smile")
							if bq then
								bi.addToggleSafe(bq, "HideMyName", {
									Text = "Hide My Overhead Name",
									Description = "Hides your overhead DisplayName locally",
									Default = _F,
									Callback = function(v)
										aP.HideMyName = v == _T
										bn(aP.HideMyName)
									end,
								})
								local br = {}
								for k in _pr(bk.Emotes.map) do
									_tin(br, k)
								end
								table.sort(br)
								bi.addDropdownSafe(bq, "EmotePick", {
									Text = "Emote",
									Description = "Client-side character emote animation",
									Values = br,
									Default = br[1] or "Wave",
									Callback = function(v)
										aP.EmotePick = v or br[1]
									end,
								})
								if bi.isControlMissing("EmoteLoop") then
									bq:AddButton({
										Text = "Play Emote",
										Description = "Plays the selected emote on your character",
										Callback = function()
											bp(a4("EmotePick", "Wave"))
										end,
									})
									bq:AddButton({
										Text = "Stop Emote",
										Description = "Stops any playing emote track",
										Callback = function()
											bo()
										end,
									})
								end
								bi.addToggleSafe(bq, "EmoteLoop", {
									Text = "Stop Emote On Move",
									Description = "Automatically stops the emote when you move",
									Default = _T,
									Callback = function(v)
										aP.EmoteLoop = v == _T
									end,
								})
							end
						end
					end
					do
						local Sp = bk.Spoofer
						local function bl()
							for bm, bn in _pr(Sp.savedTexts) do
								if _tf(bm) == "Instance" and bm.Parent then
									_pc(function()
										if bm.Text == bn.now then
											bm.Text = bn.real
										end
									end)
								end
							end
							table.clear(Sp.savedTexts)
							for bm, bn in _pr(Sp.savedAttrs) do
								if _tf(bn.inst) == "Instance" and bn.inst.Parent then
									_pc(function()
										local bo = (bn.real == _F) and nil or bn.real
										bn.inst:SetAttribute(bn.attr, bo)
									end)
								end
							end
							table.clear(Sp.savedAttrs)
							Sp.lastSig = ""
						end
						bk.restoreAllSpoofed = bl
						local function bm(bn, bo)
							if
								not bn or (
									not bn:IsA("TextLabel")
									and not bn:IsA("TextButton")
									and not bn:IsA("TextBox")
								)
							then
								return
							end
							local bp = bn.Text
							if type(bp) ~= "string" then
								return
							end
							if Sp.savedTexts[bn] == nil then
								Sp.savedTexts[bn] = { real = bp, now = bo }
							else
								Sp.savedTexts[bn].now = bo
							end
							if bp ~= bo then
								bn.Text = bo
							end
						end
						local function bn(bo, bp, bq)
							if _tf(bo) ~= "Instance" then
								return
							end
							local br = _ts(bo) .. "::" .. bp
							if Sp.savedAttrs[br] == nil then
								local bs = bo:GetAttribute(bp)
								Sp.savedAttrs[br] = { inst = bo, attr = bp, real = (bs == nil) and _F or bs }
							end
							if bo:GetAttribute(bp) ~= bq then
								bo:SetAttribute(bp, bq)
							end
						end
						local function bo(s)
							return (s:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"))
						end
						local function bp()
							if not a4("SpoofIdentity", _F) then
								if next(Sp.savedTexts) ~= nil or next(Sp.savedAttrs) ~= nil then
									bl()
								end
								return
							end
							local bq = bi.trimString(_ts(a4("SpoofName", "")))
							local br = bi.trimString(_ts(a4("SpoofBuild", "")))
							local bs = bi.trimString(_ts(a4("SpoofOverall", "")))
							local bt = bi.trimString(_ts(a4("SpoofStreak", "")))
							local bu = bi.trimString(_ts(a4("SpoofRank", "")))
							local bv = bi.trimString(_ts(a4("SpoofBadge", "")))
							local bw = a4("SpoofHideOthers", _F)
							local bx = _tcc({ bq, br, bs, bt, bu, bv, _ts(bw) }, "|")
							local by = os.clock()
							if bx == Sp.lastSig and (by - Sp.lastScanAt) < 0.75 then
								return
							end
							Sp.lastSig = bx
							Sp.lastScanAt = by
							local bz = a5()
							if bz then
								if br ~= "" then
									bn(bz, "Build", br)
									bn(bz, "BuildName", br)
								end
								if bs ~= "" and _tn(bs) then
									bn(bz, "Overall", _tn(bs))
								end
								if bt ~= "" and _tn(bt) then
									bn(bz, "Streak", _tn(bt))
									bn(bz, "WinStreak", _tn(bt))
								end
								if bu ~= "" then
									bn(bz, "Rank", bu)
								end
								if bv ~= "" then
									bn(bz, "ParkBadge", bv)
									bn(bz, "RepBadge", bv)
								end
							end
							local bA = a2 and a2.Name or ""
							local bB = a2 and a2.DisplayName or ""
							local bC = (#bA >= 3) and bo(bA) or nil
							local bD = (#bB >= 3) and bo(bB) or nil
							local bE = {}
							if bw then
								for _, bF in _ip(aS:GetPlayers()) do
									if bF ~= a2 then
										if #bF.Name >= 3 then
											_tin(bE, bo(bF.Name))
										end
										if bF.DisplayName ~= bF.Name and #bF.DisplayName >= 3 then
											_tin(bE, bo(bF.DisplayName))
										end
									end
								end
							end
							local bF = {}
							local bG = a2 and a2:FindFirstChildOfClass("PlayerGui")
							if bG then
								_tin(bF, bG)
							end
							if bz then
								_tin(bF, bz)
							end
							for _, bH in _ip(bF) do
								for _, bI in _ip(bH:GetDescendants()) do
									if bI:IsA("TextLabel") or bI:IsA("TextButton") then
										local bJ = (Sp.savedTexts[bI] and Sp.savedTexts[bI].real) or bI.Text
										if type(bJ) == "string" and bJ ~= "" then
											local bK = bI.Name:lower()
											local bL = bJ
											if bq ~= "" then
												if bD then
													bL = bL:gsub(bD, bq)
												end
												if bC then
													bL = bL:gsub("@" .. bC, "@" .. bq)
													bL = bL:gsub(bC, bq)
												end
											end
											if bw and #bE > 0 then
												for _, bM in _ip(bE) do
													bL = bL:gsub(bM, "Player")
												end
											end
											if br ~= "" and (bK:find("build") or bK:find("archetype")) then
												bL = br
											elseif
												bs ~= "" and (bK:find("overall") or bK == "ovr" or bK:find("ovr"))
											then
												bL = bJ:find("%d+") and bJ:gsub("%d+", bs, 1) or bs
											elseif bt ~= "" and bK:find("streak") then
												bL = bJ:find("%d+") and bJ:gsub("%d+", bt, 1) or bt
											elseif bu ~= "" and (bK:find("rank") or bK:find("rep")) then
												bL = bu
											elseif bv ~= "" and bK:find("badge") and not bK:find("progress") then
												bL = bv
											end
											if bL ~= bI.Text then
												bm(bI, bL)
											end
										end
									end
								end
							end
						end
						bk.applyIdentitySpoofer = bp
						if bf then
							local bq = bf:AddGroupbox("Identity & Profile Spoofer", "shield")
							if bq then
								bi.addToggleSafe(bq, "SpoofIdentity", {
									Text = "Enable Client Spoofer",
									Description = "Spoofs your name, build, overall, streak, rank & badge locally",
									Default = _F,
									Callback = function(v)
										aP.SpoofIdentity = v == _T
										if aP.SpoofIdentity then
											bp()
										else
											bl()
										end
									end,
								})
								bi.addInputSafe(bq, "SpoofName", {
									Text = "Spoof Name",
									Description = "Replaces your username and display name in UI & billboards",
									Default = "",
									Placeholder = "ZeroPlayer",
									Callback = function(v)
										aP.SpoofName = _ts(v or "")
										Sp.lastSig = ""
									end,
								})
								bi.addInputSafe(bq, "SpoofBuild", {
									Text = "Spoof Build",
									Description = "Replaces your archetype/build label locally",
									Default = "",
									Placeholder = "2-Way 3-Level Scorer",
									Callback = function(v)
										aP.SpoofBuild = _ts(v or "")
										Sp.lastSig = ""
									end,
								})
								bi.addInputSafe(bq, "SpoofOverall", {
									Text = "Spoof Overall",
									Description = "Replaces your OVR number locally",
									Default = "",
									Placeholder = "99",
									Callback = function(v)
										aP.SpoofOverall = _ts(v or "")
										Sp.lastSig = ""
									end,
								})
								bi.addInputSafe(bq, "SpoofStreak", {
									Text = "Spoof Streak",
									Description = "Replaces your win streak counter locally",
									Default = "",
									Placeholder = "50",
									Callback = function(v)
										aP.SpoofStreak = _ts(v or "")
										Sp.lastSig = ""
									end,
								})
								bi.addInputSafe(bq, "SpoofRank", {
									Text = "Spoof Rank",
									Description = "Replaces your rank/rep tier label locally",
									Default = "",
									Placeholder = "Legend",
									Callback = function(v)
										aP.SpoofRank = _ts(v or "")
										Sp.lastSig = ""
									end,
								})
								bi.addInputSafe(bq, "SpoofBadge", {
									Text = "Spoof Park Badge",
									Description = "Replaces your displayed park badge tier locally",
									Default = "",
									Placeholder = "Hall of Fame",
									Callback = function(v)
										aP.SpoofBadge = _ts(v or "")
										Sp.lastSig = ""
									end,
								})
								bi.addToggleSafe(bq, "SpoofHideOthers", {
									Text = "Anonymize Other Players",
									Description = "Replaces other players' names in UI with Player",
									Default = _F,
									Callback = function(v)
										aP.SpoofHideOthers = v == _T
										Sp.lastSig = ""
									end,
								})
								if not bh._spoofResetAdded then
									bh._spoofResetAdded = _T
									bq:AddButton({
										Text = "Restore Original Labels",
										Description = "Reverts every spoofed UI label and attribute",
										Callback = function()
											bl()
											bi.notify("Spoofer", "Restored original labels", 2)
										end,
									})
								end
							end
						end
						local bq = _F
						local br = _F
						local bs = ""
						local bt = ""
						local bu = ""
						local bv = ""
						bi.registerStepHook("Visuals_IdentityStep", function()
							local bw = a4("UnlockAll", _F)
							if bw ~= bq then
								bq = bw
								if bw then
									bk.enableUnlockAll()
								else
									bk.disableUnlockAll()
								end
							end
							local bx = a4("WearMascot", _F)
							local by = _ts(a4("MascotPick", ""))
							local bz = _ts(a4("MascotLink", ""))
							if bx then
								if (not br) or by ~= bs or bz ~= bt or bk.Mascots.appliedChar ~= a5() then
									_tks(bk.applyMascotToLocalPlayer)
								end
							elseif br then
								bk.clearMascotVisuals()
							end
							br = bx
							bs = by
							bt = bz
							local bA = _ts(a4("HeadLogo", "None"))
							local bB = _ts(a4("CustomLogo", ""))
							if
								bA ~= bu
								or bB ~= bv
								or (bA ~= "None" and a5() and not a5():FindFirstChild("KH_HeadLogo"))
							then
								bu = bA
								bv = bB
								bk.applyHeadLogo()
							end
							local bC = a4("HideMyName", _F)
							if bC ~= bk.Logos.lastNameHide then
								bk.Logos.lastNameHide = bC
								bk.applyHideMyName(bC)
							elseif bC then
								local bD = a7()
								if bD and bD.DisplayDistanceType ~= Enum.HumanoidDisplayDistanceType.None then
									bD.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
								end
							end
							if bk.Emotes.track and a4("EmoteLoop", _T) then
								local bD = a7()
								if bD and bD.MoveDirection.Magnitude > 0.1 then
									bk.stopEmote()
								end
							end
							if a4("CustomGreenFX", _F) and not bk.GreenFX.controller then
								bk.hookGreenEffectController()
							end
							if a4("SpoofIdentity", _F) or next(bk.Spoofer.savedTexts) ~= nil then
								bk.applyIdentitySpoofer()
							end
						end)
						bi.registerUnloadHook(function()
							bk.disableUnlockAll()
							bk.clearMascotVisuals()
							bk.unhookGreenEffectController()
							bk.clearCustomGreenEffect()
							bk.removeHeadLogo()
							bk.applyHideMyName(_F)
							bk.stopEmote()
							bk.restoreAllSpoofed()
						end)
					end
					local bl = {
						OrigMaxZoom = nil,
						OrigMinZoom = nil,
						OrigAmbient = nil,
						OrigOutdoorAmbient = nil,
						OrigFogEnd = nil,
						OrigTime = nil,
						OrigBrightness = nil,
						OrigShadows = nil,
						LastCustomTime = nil,
						ESPEntries = {},
						HoopESP = {},
						BallESP = nil,
						HighlightMap = {},
						CourtHelpers = { ContestPart = nil, SpotParts = {}, HoopLineParts = {} },
						LastSpectateTarget = nil,
					}
					bh.Camera = bl
					do
						local function bm()
							local bn = a8()
							if bn and aQ.FOV ~= nil then
								_pc(function()
									bn.FieldOfView = aQ.FOV
								end)
								aQ.FOV = nil
							end
							if bn and aQ.CameraSubject ~= nil then
								_pc(function()
									bn.CameraSubject = aQ.CameraSubject
								end)
								aQ.CameraSubject = nil
							end
							if a2 then
								if bl.OrigMaxZoom ~= nil then
									_pc(function()
										a2.CameraMaxZoomDistance = bl.OrigMaxZoom
									end)
									bl.OrigMaxZoom = nil
								end
								if bl.OrigMinZoom ~= nil then
									_pc(function()
										a2.CameraMinZoomDistance = bl.OrigMinZoom
									end)
									bl.OrigMinZoom = nil
								end
							end
						end
						local function bn()
							if bl.OrigBrightness ~= nil and aW then
								_pc(function()
									aW.Brightness = bl.OrigBrightness
									aW.ClockTime = bl.OrigTime
									aW.GlobalShadows = bl.OrigShadows
									aW.Ambient = bl.OrigAmbient
									aW.OutdoorAmbient = bl.OrigOutdoorAmbient
									aW.FogEnd = bl.OrigFogEnd
								end)
								bl.OrigBrightness = nil
								bl.OrigTime = nil
								bl.OrigShadows = nil
								bl.OrigAmbient = nil
								bl.OrigOutdoorAmbient = nil
								bl.OrigFogEnd = nil
							end
						end
						local function bo(bp)
							local bq = bl.ESPEntries[bp]
							if bq then
								bi.removeDrawing(bq.box)
								bi.removeDrawing(bq.outline)
								bi.removeDrawing(bq.name)
								bi.removeDrawing(bq.info)
								bi.removeDrawing(bq.tracer)
								bl.ESPEntries[bp] = nil
							end
							local hl = bl.HighlightMap[bp]
							if hl and _tf(hl) == "Instance" and hl.Parent then
								_pc(hl.Destroy, hl)
							end
							bl.HighlightMap[bp] = nil
						end
						local function bp()
							for bq in _pr(bl.ESPEntries) do
								bo(bq)
							end
							for bq, hl in _pr(bl.HighlightMap) do
								if _tf(hl) == "Instance" and hl.Parent then
									_pc(hl.Destroy, hl)
								end
								bl.HighlightMap[bq] = nil
							end
							for _, bq in _ip(bl.HoopESP) do
								bi.removeDrawing(bq.dot)
								bi.removeDrawing(bq.text)
								bi.removeDrawing(bq.ring)
							end
							table.clear(bl.HoopESP)
							if bl.BallESP then
								bi.removeDrawing(bl.BallESP.circle)
								bi.removeDrawing(bl.BallESP.text)
								bl.BallESP = nil
							end
						end
						bl.clearAllESP = bp
						local function bq()
							local ch = bl.CourtHelpers
							if ch.ContestPart and ch.ContestPart.Parent then
								ch.ContestPart:Destroy()
							end
							ch.ContestPart = nil
							for _, p in _ip(ch.SpotParts) do
								if _tf(p) == "Instance" and p.Parent then
									p:Destroy()
								end
							end
							table.clear(ch.SpotParts)
							for _, p in _ip(ch.HoopLineParts) do
								if _tf(p) == "Instance" and p.Parent then
									p:Destroy()
								end
							end
							table.clear(ch.HoopLineParts)
						end
						bl.clearCourtHelpers = bq
						if bg then
							local br = bg:AddGroupbox("Camera & Stretch", "aperture")
							if br then
								bi.addToggleSafe(br, "CamStretch", {
									Text = "Stretched Resolution",
									Description = "Applies vertical stretch matrix to the camera",
									Default = _F,
									Callback = function(v)
										aP.CamStretch = v == _T
									end,
								})
								bi.addSliderSafe(br, "StretchY", {
									Text = "Stretch Factor",
									Description = "Lower values give wider stretched players",
									Default = 0.78,
									Min = 0.45,
									Max = 1.0,
									Decimals = 2,
									Suffix = "x",
									Callback = function(v)
										aP.StretchY = _tn(v) or 0.78
									end,
								})
								bi.addToggleSafe(br, "BallCam", {
									Text = "Ball Cam",
									Description = "Smoothly tracks the active basketball or ball handler",
									Default = _F,
									Callback = function(v)
										aP.BallCam = v == _T
									end,
								})
								bi.addSliderSafe(br, "BallCamLerp", {
									Text = "Ball Cam Smoothness",
									Description = "How smoothly the camera rotates toward the ball",
									Default = 0.14,
									Min = 0.03,
									Max = 0.5,
									Decimals = 2,
									Callback = function(v)
										aP.BallCamLerp = _tn(v) or 0.14
									end,
								})
								bi.addToggleSafe(br, "UnlockCameraZoom", {
									Text = "Unlock Camera Zoom",
									Description = "Allows zooming out up to custom max zoom distance",
									Default = _F,
									Callback = function(v)
										aP.UnlockCameraZoom = v == _T
										if not aP.UnlockCameraZoom and a2 and bl.OrigMaxZoom ~= nil then
											a2.CameraMaxZoomDistance = bl.OrigMaxZoom
											bl.OrigMaxZoom = nil
										end
									end,
								})
								bi.addSliderSafe(br, "CameraMaxZoom", {
									Text = "Max Zoom Distance",
									Default = 60,
									Min = 15,
									Max = 200,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										aP.CameraMaxZoom = _tn(v) or 60
									end,
								})
							end
							local bs = bg:AddGroupbox("World & Lighting", "sun")
							if bs then
								bi.addToggleSafe(bs, "NoFog", {
									Text = "No Fog",
									Description = "Pushes atmospheric fog distance far out",
									Default = _F,
									Callback = function(v)
										aP.NoFog = v == _T
									end,
								})
								bi.addToggleSafe(bs, "CustomClockTime", {
									Text = "Override Time of Day",
									Description = "Locks Lighting ClockTime to your chosen hour",
									Default = _F,
									Callback = function(v)
										aP.CustomClockTime = v == _T
									end,
								})
								bi.addSliderSafe(bs, "ClockTimeVal", {
									Text = "Time of Day",
									Default = 14,
									Min = 0,
									Max = 24,
									Decimals = 1,
									Suffix = "h",
									Callback = function(v)
										aP.ClockTimeVal = _tn(v) or 14
									end,
								})
							end
							local bt = bg:AddGroupbox("Player, Hoop & Ball ESP", "eye")
							if bt then
								local bu = bi.addToggleSafe(bt, "PlayerESP", {
									Text = "Player ESP",
									Description = "Shows boxes, names, ball carrier tag & distance",
									Default = _F,
									Callback = function(v)
										aP.PlayerESP = v == _T
										if not aP.PlayerESP and not a4("HoopESP", _F) and not a4("BallESP", _F) then
											bp()
										end
									end,
								})
								if bu then
									bi.addColorPickerSafe(bu, "ESPColor", {
										Default = _cr(207, 125, 227),
										Title = "Player ESP Color",
										Callback = function(c)
											aP.ESPColor = c
										end,
									})
								end
								bi.addToggleSafe(bt, "ESPBoxes", {
									Text = "2D Boxes",
									Default = _T,
									Callback = function(v)
										aP.ESPBoxes = v == _T
									end,
								})
								bi.addToggleSafe(bt, "ESPNames", {
									Text = "Names & Stats",
									Default = _T,
									Callback = function(v)
										aP.ESPNames = v == _T
									end,
								})
								bi.addToggleSafe(bt, "ESPDistance", {
									Text = "Distance",
									Default = _T,
									Callback = function(v)
										aP.ESPDistance = v == _T
									end,
								})
								bi.addToggleSafe(bt, "ESPTracers", {
									Text = "Tracers",
									Default = _F,
									Callback = function(v)
										aP.ESPTracers = v == _T
									end,
								})
								bi.addToggleSafe(bt, "ESPHighlight", {
									Text = "Chams Highlight",
									Description = "3D character highlight visible through walls",
									Default = _F,
									Callback = function(v)
										aP.ESPHighlight = v == _T
										if not aP.ESPHighlight then
											for bv, hl in _pr(bl.HighlightMap) do
												if _tf(hl) == "Instance" and hl.Parent then
													hl:Destroy()
												end
												bl.HighlightMap[bv] = nil
											end
										end
									end,
								})
								bi.addToggleSafe(bt, "ESPBallCarrier", {
									Text = "Highlight Ball Carrier",
									Description = "Colors the player holding the ball in gold",
									Default = _T,
									Callback = function(v)
										aP.ESPBallCarrier = v == _T
									end,
								})
								bi.addToggleSafe(bt, "ESPTeamCheck", {
									Text = "Hide Teammates",
									Default = _F,
									Callback = function(v)
										aP.ESPTeamCheck = v == _T
									end,
								})
								bi.addSliderSafe(bt, "ESPTextSize", {
									Text = "ESP Text Size",
									Default = 13,
									Min = 10,
									Max = 22,
									Decimals = 0,
									Callback = function(v)
										aP.ESPTextSize = _tn(v) or 13
									end,
								})
								bi.addToggleSafe(bt, "HoopESP", {
									Text = "Hoop ESP",
									Description = "Marks hoops, distance, and in-range indicator",
									Default = _F,
									Callback = function(v)
										aP.HoopESP = v == _T
										if not aP.HoopESP then
											for _, bv in _ip(bl.HoopESP) do
												bi.removeDrawing(bv.dot)
												bi.removeDrawing(bv.text)
												bi.removeDrawing(bv.ring)
											end
											table.clear(bl.HoopESP)
										end
									end,
								})
								bi.addToggleSafe(bt, "BallESP", {
									Text = "Ball ESP",
									Description = "Tracks loose and airborne basketballs",
									Default = _F,
									Callback = function(v)
										aP.BallESP = v == _T
										if not aP.BallESP and bl.BallESP then
											bi.removeDrawing(bl.BallESP.circle)
											bi.removeDrawing(bl.BallESP.text)
											bl.BallESP = nil
										end
									end,
								})
							end
							local bu = bg:AddGroupbox("Court Visuals", "compass")
							if bu then
								bi.addToggleSafe(bu, "ShowContestZone3D", {
									Text = "3D Contest Zone",
									Description = "Draws contest ring around you (green = open, red = guarded)",
									Default = _F,
									Callback = function(v)
										aP.ShowContestZone3D = v == _T
										if not aP.ShowContestZone3D and bl.CourtHelpers.ContestPart then
											bl.CourtHelpers.ContestPart:Destroy()
											bl.CourtHelpers.ContestPart = nil
										end
									end,
								})
								bi.addToggleSafe(bu, "ShowOpenSpotsESP", {
									Text = "Court Spot Markers",
									Description = "Highlights open court queue spots",
									Default = _F,
									Callback = function(v)
										aP.ShowOpenSpotsESP = v == _T
										if not aP.ShowOpenSpotsESP then
											for _, p in _ip(bl.CourtHelpers.SpotParts) do
												if _tf(p) == "Instance" and p.Parent then
													p:Destroy()
												end
											end
											table.clear(bl.CourtHelpers.SpotParts)
										end
									end,
								})
								bi.addToggleSafe(bu, "ShowHoopGuideline", {
									Text = "Hoop Alignment Line",
									Description = "Draws a 2D guideline from you toward the nearest hoop",
									Default = _F,
									Callback = function(v)
										aP.ShowHoopGuideline = v == _T
									end,
								})
							end
						end
						local br = nil
						local function bs(bt)
							if bl.ESPEntries[bt] then
								return bl.ESPEntries[bt]
							end
							local bu = {
								outline = bi.newDrawing(
									"Square",
									{ Thickness = 3, Filled = _F, Color = _cn(0, 0, 0), Transparency = 0.7, Visible = _F }
								),
								box = bi.newDrawing(
									"Square",
									{ Thickness = 1.5, Filled = _F, Color = _cr(207, 125, 227), Transparency = 1, Visible = _F }
								),
								name = bi.newDrawing(
									"Text",
									{ Size = 13, Center = _T, Outline = _T, Color = _cn(1, 1, 1), Visible = _F }
								),
								info = bi.newDrawing(
									"Text",
									{ Size = 12, Center = _T, Outline = _T, Color = _cr(200, 210, 230), Visible = _F }
								),
								tracer = bi.newDrawing(
									"Line",
									{ Thickness = 1.3, Color = _cr(207, 125, 227), Transparency = 0.85, Visible = _F }
								),
							}
							bl.ESPEntries[bt] = bu
							return bu
						end
						local function bt(bu)
							if not bu then
								return
							end
							if bu.outline then
								bu.outline.Visible = _F
							end
							if bu.box then
								bu.box.Visible = _F
							end
							if bu.name then
								bu.name.Visible = _F
							end
							if bu.info then
								bu.info.Visible = _F
							end
							if bu.tracer then
								bu.tracer.Visible = _F
							end
						end
						local function bu(bv, bw, bx, by)
							local hl = bl.HighlightMap[bv]
							if not bx or not bw then
								if hl and _tf(hl) == "Instance" and hl.Parent then
									hl:Destroy()
								end
								bl.HighlightMap[bv] = nil
								return
							end
							if not hl or hl.Parent ~= bw then
								if hl and hl.Parent then
									hl:Destroy()
								end
								hl = _iw("Highlight")
								hl.Name = "_ZHPlayerHL"
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillTransparency = 0.72
								hl.OutlineTransparency = 0.1
								hl.Parent = bw
								bl.HighlightMap[bv] = hl
							end
							hl.FillColor = by
							hl.OutlineColor = by
						end
						local function bv()
							local bw = a8()
							local bx = a6()
							local by = a5()
							if bw then
								if a4("FOVEnabled", _F) then
									if aQ.FOV == nil then
										aQ.FOV = bw.FieldOfView
									end
									bw.FieldOfView = _tn(a4("FOVVal", 70)) or 70
								end
								if a4("CamStretch", _F) then
									local sy = _mc(_tn(a4("StretchY", 0.78)) or 0.78, 0.4, 1.0)
									if sy < 0.999 then
										bw.CFrame = bw.CFrame * _cf(0, 0, 0, 1, 0, 0, 0, sy, 0, 0, 0, 1)
									end
								end
								if a4("BallCam", _F) then
									local bz = nil
									for _, bA in _ip(aS:GetPlayers()) do
										if bA.Character and bi.getPlayerHasBall(bA.Character) then
											local r = bi.getCharRoot(bA.Character)
											if r then
												bz = r.Position
												break
											end
										end
									end
									if not bz and type(a_) == "function" then
										local b = a_()
										if b then
											bz = b.Position
										end
									end
									if bz and (bz - bw.CFrame.Position).Magnitude > 1.5 then
										local bA = _CF.lookAt(bw.CFrame.Position, bz)
										local bB = _mc(_tn(a4("BallCamLerp", 0.14)) or 0.14, 0.02, 0.8)
										bw.CFrame = bw.CFrame:Lerp(bA, bB)
									end
								end
								if a4("Spectating", _F) then
									local bz = a4("SpectatePlayer", nil)
									local bA = bz and aS:FindFirstChild(_ts(bz))
									local bB = bA and bi.getCharHum(bA.Character)
									if bB then
										if aQ.CameraSubject == nil then
											aQ.CameraSubject = bw.CameraSubject
										end
										if bw.CameraSubject ~= bB then
											bw.CameraSubject = bB
										end
									end
								end
							end
							if a2 and a4("UnlockCameraZoom", _F) then
								if bl.OrigMaxZoom == nil then
									bl.OrigMaxZoom = a2.CameraMaxZoomDistance
								end
								a2.CameraMaxZoomDistance = _tn(a4("CameraMaxZoom", 60)) or 60
							end
							if aW then
								local bz = a4("Fullbright", _F)
								local bA = a4("NoFog", _F)
								local bB = a4("CustomClockTime", _F)
								if bz or bA or bB then
									if bl.OrigBrightness == nil then
										bl.OrigBrightness = aW.Brightness
										bl.OrigTime = aW.ClockTime
										bl.OrigShadows = aW.GlobalShadows
										bl.OrigAmbient = aW.Ambient
										bl.OrigOutdoorAmbient = aW.OutdoorAmbient
										bl.OrigFogEnd = aW.FogEnd
									end
									if bz then
										aW.Brightness = 2
										aW.GlobalShadows = _F
										aW.Ambient = _cr(205, 205, 205)
										aW.OutdoorAmbient = _cr(205, 205, 205)
									end
									if bA then
										aW.FogEnd = 100000
									end
									if bB then
										aW.ClockTime = _tn(a4("ClockTimeVal", 14)) or 14
									end
								elseif bl.OrigBrightness ~= nil then
									bn()
								end
							end
							local bz = a4("PlayerESP", _F)
							local bA = a4("ESPHighlight", _F)
							local bB = bi.isDrawingSupported()
							local bC = _tn(a4("ESPTextSize", 13)) or 13
							local bD = a4("ESPColor", _cr(207, 125, 227))
							if _tf(bD) ~= "Color3" then
								bD = _cr(207, 125, 227)
							end
							local bE = _cr(255, 210, 60)
							if bw and (bz or bA) then
								local vp = bw.ViewportSize
								for _, bF in _ip(aS:GetPlayers()) do
									if bF ~= a2 then
										local bG = bF.Character
										local bH = bi.getCharRoot(bG)
										local bI = bi.getCharHead(bG)
										local bJ = a4("ESPTeamCheck", _F) and bi.isTeammate(bF)
										local bK = bG and bi.getPlayerHasBall(bG) and a4("ESPBallCarrier", _T)
										local bL = bK and bE or bD
										bu(bF, bG, bA and not bJ, bL)
										if bz and bB then
											local bM = bs(bF)
											if bH and bI and not bJ then
												local bN, bO = bw:WorldToViewportPoint(bI.Position + _vn(0, 0.7, 0))
												local bP, bQ = bw:WorldToViewportPoint(bH.Position - _vn(0, 3.0, 0))
												local _, bR = bw:WorldToViewportPoint(bH.Position)
												if bR and (bO or bQ) and bN.Z > 0 and bP.Z > 0 then
													local h = _mx(_ma(bP.Y - bN.Y), 18)
													local w = h * 0.6
													local x = bN.X - (w * 0.5)
													local y = bN.Y
													local bS = a4("ESPBoxes", _T)
													if bM.outline and bM.box then
														bM.outline.Position = _v2(x, y)
														bM.outline.Size = _v2(w, h)
														bM.outline.Visible = bS
														bM.box.Position = _v2(x, y)
														bM.box.Size = _v2(w, h)
														bM.box.Color = bL
														bM.box.Visible = bS
													end
													if bM.name then
														local bT = a4("ESPNames", _T)
														if bT then
															local bU = bG:GetAttribute("Overall")
															local bV = bF.DisplayName
															if bU ~= nil then
																bV = bV .. " [" .. _ts(bU) .. "]"
															end
															if bK then
																bV = "[BALL] " .. bV
															end
															bM.name.Text = bV
															bM.name.Size = bC
															bM.name.Color = bL
															bM.name.Position = _v2(bN.X, y - bC - 2)
															bM.name.Visible = _T
														else
															bM.name.Visible = _F
														end
													end
													if bM.info then
														local bT = a4("ESPDistance", _T)
														if bT and bx then
															local bU = _mf((bH.Position - bx.Position).Magnitude + 0.5)
															bM.info.Text = _ts(bU) .. " studs"
															bM.info.Size = _mx(bC - 1, 10)
															bM.info.Position = _v2(bN.X, y + h + 2)
															bM.info.Visible = _T
														else
															bM.info.Visible = _F
														end
													end
													if bM.tracer then
														local bT = a4("ESPTracers", _F)
														if bT then
															bM.tracer.From = _v2(vp.X * 0.5, vp.Y)
															bM.tracer.To = _v2(bN.X, y + h)
															bM.tracer.Color = bL
															bM.tracer.Visible = _T
														else
															bM.tracer.Visible = _F
														end
													end
												else
													bt(bM)
												end
											else
												bt(bM)
											end
										elseif bl.ESPEntries[bF] then
											bt(bl.ESPEntries[bF])
										end
									end
								end
							else
								for bF, bG in _pr(bl.ESPEntries) do
									bt(bG)
								end
							end
							if bw and bB and a4("HoopESP", _F) then
								local bF = bi.findHoopsList()
								local bG = _tn(a4("ShootRange", 25)) or 25
								for i, bH in _ip(bF) do
									local bI = bl.HoopESP[i]
									if not bI then
										bI = {
											dot = bi.newDrawing(
												"Circle",
												{ Radius = 5, Filled = _T, Thickness = 1, Visible = _F }
											),
											ring = bi.newDrawing(
												"Circle",
												{ Radius = 12, Filled = _F, Thickness = 1.5, Visible = _F }
											),
											text = bi.newDrawing(
												"Text",
												{ Size = bC, Center = _T, Outline = _T, Visible = _F }
											),
										}
										bl.HoopESP[i] = bI
									end
									local sp, bJ = bw:WorldToViewportPoint(bH.position)
									if bJ and sp.Z > 0 then
										local bK = bx and _mf((bH.position - bx.Position).Magnitude + 0.5) or 0
										local bL = bK <= bG
										local bM = bL and _cr(85, 255, 130) or _cr(255, 160, 75)
										if bI.dot then
											bI.dot.Position = _v2(sp.X, sp.Y)
											bI.dot.Color = bM
											bI.dot.Visible = _T
										end
										if bI.ring then
											bI.ring.Position = _v2(sp.X, sp.Y)
											bI.ring.Color = bM
											bI.ring.Visible = _T
										end
										if bI.text then
											bI.text.Position = _v2(sp.X, sp.Y - 22)
											bI.text.Color = bM
											bI.text.Text = _sf("Hoop (%d studs)", bK)
											bI.text.Visible = _T
										end
									else
										if bI.dot then
											bI.dot.Visible = _F
										end
										if bI.ring then
											bI.ring.Visible = _F
										end
										if bI.text then
											bI.text.Visible = _F
										end
									end
								end
								for j = #bF + 1, #bl.HoopESP do
									local bH = bl.HoopESP[j]
									if bH.dot then
										bH.dot.Visible = _F
									end
									if bH.ring then
										bH.ring.Visible = _F
									end
									if bH.text then
										bH.text.Visible = _F
									end
								end
							end
							if bw and bB and a4("BallESP", _F) and type(a_) == "function" then
								local bF, bG = a_()
								if not bl.BallESP then
									bl.BallESP = {
										circle = bi.newDrawing(
											"Circle",
											{ Radius = 7, Filled = _F, Thickness = 2, Color = _cr(255, 140, 40), Visible = _F }
										),
										text = bi.newDrawing(
											"Text",
											{ Size = bC, Center = _T, Outline = _T, Color = _cr(255, 200, 100), Visible = _F }
										),
									}
								end
								local be = bl.BallESP
								if bF and be then
									local sp, bH = bw:WorldToViewportPoint(bF.Position)
									if bH and sp.Z > 0 then
										if be.circle then
											be.circle.Position = _v2(sp.X, sp.Y)
											be.circle.Visible = _T
										end
										if be.text then
											local bI = bx and (bF.Position.Y - bx.Position.Y) or 0
											be.text.Position = _v2(sp.X, sp.Y - 18)
											be.text.Text = _sf("Ball %d studs (Y%+0.1f)", _mf((bG or 0) + 0.5), bI)
											be.text.Visible = _T
										end
									else
										if be.circle then
											be.circle.Visible = _F
										end
										if be.text then
											be.text.Visible = _F
										end
									end
								elseif be then
									if be.circle then
										be.circle.Visible = _F
									end
									if be.text then
										be.text.Visible = _F
									end
								end
							end
							if bw and bB and a4("ShowHoopGuideline", _F) and bx and type(a9) == "function" then
								if not br then
									br = bi.newDrawing(
										"Line",
										{ Thickness = 1.8, Color = _cr(110, 235, 255), Transparency = 0.75, Visible = _F }
									)
								end
								local bF, bG = a9()
								if bF and br then
									local p1, v1 = bw:WorldToViewportPoint(bx.Position)
									local p2, v2 = bw:WorldToViewportPoint(bF)
									if v1 and v2 and p1.Z > 0 and p2.Z > 0 then
										local bH = _tn(a4("ShootRange", 25)) or 25
										br.From = _v2(p1.X, p1.Y)
										br.To = _v2(p2.X, p2.Y)
										br.Color = (bG <= bH) and _cr(85, 255, 130) or _cr(110, 235, 255)
										br.Visible = _T
									else
										br.Visible = _F
									end
								elseif br then
									br.Visible = _F
								end
							elseif br then
								br.Visible = _F
							end
							if (a4("ShowContestZone3D", _F) or a4("ShowContest", _F)) and bx then
								local ch = bl.CourtHelpers
								if not ch.ContestPart or not ch.ContestPart.Parent then
									local p = _iw("Part")
									p.Name = "_ZHContestRing"
									p.Shape = Enum.PartType.Cylinder
									p.Anchored = _T
									p.CanCollide = _F
									p.CanQuery = _F
									p.CanTouch = _F
									p.Material = Enum.Material.ForceField
									p.Transparency = 0.65
									p.Parent = workspace
									ch.ContestPart = p
								end
								local bF = 0
								if type(aM.computeNearestDefenderContest) == "function" then
									bF = aM.computeNearestDefenderContest()
								end
								local bG = _tn(a4("ContestMax", 10)) or 10
								ch.ContestPart.Color = (bF <= bG) and _cr(85, 255, 127) or _cr(255, 75, 75)
								ch.ContestPart.Size = _vn(0.15, 14, 14)
								ch.ContestPart.CFrame = _cf(bx.Position.X, 0.15, bx.Position.Z) * _ca(0, 0, _mr(90))
							elseif bl.CourtHelpers.ContestPart then
								bl.CourtHelpers.ContestPart:Destroy()
								bl.CourtHelpers.ContestPart = nil
							end
							if a4("ShowOpenSpotsESP", _F) and by then
								local bF = bi.findSpotsList()
								local ch = bl.CourtHelpers
								for i, sp in _ip(bF) do
									local hl = ch.SpotParts[i]
									if not hl or hl.Parent ~= sp then
										if hl and hl.Parent then
											hl:Destroy()
										end
										hl = _iw("Highlight")
										hl.Name = "_ZHSpotHL"
										hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
										hl.FillTransparency = 0.7
										hl.OutlineTransparency = 0.15
										hl.Parent = sp
										ch.SpotParts[i] = hl
									end
									local bG = sp:GetAttribute("Occupied") == _T or sp:GetAttribute("Player") ~= nil
									local c = bG and _cr(255, 90, 90) or _cr(90, 255, 140)
									hl.FillColor = c
									hl.OutlineColor = c
								end
							end
						end
						bi.trackTempConn(aS.PlayerRemoving:Connect(function(bw)
							bo(bw)
							if a4("Spectating", _F) and _ts(a4("SpectatePlayer", "")) == bw.Name then
								local bx = a8()
								local by = a7()
								if bx and by then
									bx.CameraSubject = by
								end
							end
						end))
						bi.registerRenderHook("Visuals_CameraAndESP", bv)
						bi.registerUnloadHook(function()
							bp()
							if br then
								bi.removeDrawing(br)
								br = nil
							end
							bq()
							bm()
							bn()
						end)
					end
					local bm = {
						map = {},
						recent = {},
						hopTimerStart = 0,
						hopTimerRunning = _F,
						lastAfkPulse = 0,
						lowRenderApplied = _F,
						orig3dRender = _T,
					}
					bh.Servers = bm
					do
						local function bn(bo)
							local bp = {}
							local bq = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bo or "Desc"
							)
							local br = nil
							local bs = bi.getRequestFn()
							if bs then
								local bt, bu = _pc(bs, { Url = bq, Method = "GET" })
								if bt and type(bu) == "table" and bu.StatusCode == 200 then
									br = bu.Body
								end
							end
							if type(br) ~= "string" then
								local bt, bu = _pc(game.HttpGet, game, bq)
								if bt and type(bu) == "string" then
									br = bu
								end
							end
							if type(br) ~= "string" then
								return bp
							end
							local bt, bu = _pc(aY.JSONDecode, aY, br)
							if bt and type(bu) == "table" and type(bu.data) == "table" then
								for _, bv in _ip(bu.data) do
									if
										type(bv) == "table"
										and bv.id
										and bv.id ~= game.JobId
										and (bv.playing or 0) < (bv.maxPlayers or 100)
									then
										_tin(bp, bv)
									end
								end
							end
							return bp
						end
						bm.fetchServersList = bn
						local function bo(bp, bq)
							local br, bs = _pc(function()
								aX:TeleportToPlaceInstance(_tn(bp) or game.PlaceId, _ts(bq), a2)
							end)
							if not br then
								bi.notify("Server", "Couldn't join that server: " .. _ts(bs), 3)
							end
						end
						bm.joinInstance = bo
						local function bp()
							local bq = aN and aN.Options and aN.Options.ServerPick
							if not bq then
								return
							end
							local br = bn("Desc")
							table.clear(bm.map)
							local bs = {}
							for bt, bu in _ip(br) do
								local bv = bu.ping and (_ts(bu.ping) .. " ms") or ""
								local bw = _sf("#%d  %d/%d players  %s", bt, bu.playing or 0, bu.maxPlayers or 0, bv)
								bm.map[bw] = bu.id
								_tin(bs, bw)
							end
							if #bs == 0 then
								bs[1] = "No other servers"
							end
							if type(bq.SetValues) == "function" then
								_pc(bq.SetValues, bq, bs)
							end
							bi.notify("Servers", "Loaded " .. _ts(#br) .. " open servers", 2)
						end
						bm.refreshServerDropdown = bp
						local function bq(br)
							if type(aM.serverHop) == "function" then
								aM.serverHop(br)
								return
							end
							local bs = (br == "Smallest") and "Asc" or "Desc"
							local bt = bn(bs)
							local bu = nil
							for _, bv in _ip(bt) do
								if br == "Smallest" or br == "Fullest" then
									bu = bv
									break
								elseif br == "Lowest Ping" then
									if not bu or (bv.ping or 9999) < (bu.ping or 9999) then
										bu = bv
									end
								else
									bu = bt[math.random(1, #bt)]
									break
								end
							end
							if bu and bu.id then
								bo(game.PlaceId, bu.id)
							else
								bi.notify("Server Hop", "No other open server found", 3)
							end
						end
						bm.hopByMode = bq
						local function br()
							local bs = bi.trimString(_ts(a4("ServerLinkInput", "")))
							local bt = bs:match("gameInstanceId=([%x%-]+)")
								or bs:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
							if not bt then
								bi.notify("Server Link", "Paste a valid Roblox server link or Job ID first", 3)
								return
							end
							local bu = _tn(bs:match("placeId=(%d+)")) or game.PlaceId
							bo(bu, bt)
						end
						bm.joinFromLinkInput = br
						local function bs()
							a3("Visuals_AntiAfkPulse", function()
								if aZ then
									aZ:CaptureController()
									aZ:ClickButton2(_v2(0, 0))
								end
							end)
						end
						if bg then
							local bt = bg:AddGroupbox("Keep-Alive & Server Browser", "radio")
							if bt then
								bi.addSliderSafe(bt, "AntiAfkInterval", {
									Text = "Keep-Alive Interval",
									Description = "How often idle keep-alive pulses",
									Default = 120,
									Min = 30,
									Max = 600,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										aP.AntiAfkInterval = _tn(v) or 120
									end,
								})
								bi.addToggleSafe(bt, "BgLowRender", {
									Text = "Disable 3D Render Unfocused",
									Description = "Saves GPU while tabbed out",
									Default = _F,
									Callback = function(v)
										aP.BgLowRender = v == _T
										if not aP.BgLowRender and bm.lowRenderApplied then
											bm.lowRenderApplied = _F
											_pc(aU.Set3dRenderingEnabled, aU, _T)
										end
									end,
								})
								bi.addDropdownSafe(bt, "ServerPick", {
									Text = "Server Browser",
									Description = "Press Refresh Servers to populate open public servers",
									Values = { "Press Refresh Servers" },
									Default = "Press Refresh Servers",
									Callback = function(v)
										aP.ServerPick = v
									end,
								})
								if bi.isControlMissing("ServerLinkInput") then
									bt:AddButton({
										Text = "Refresh Servers",
										Description = "Fetches public server list on demand",
										Callback = function()
											_tks(bp)
										end,
									})
									bt:AddButton({
										Text = "Join Selected Server",
										Description = "Teleports to the server picked above",
										Callback = function()
											local bu = _ts(a4("ServerPick", ""))
											local bv = bm.map[bu]
											if bv then
												bo(game.PlaceId, bv)
											else
												bi.notify("Server Browser", "Refresh and pick a server first", 2)
											end
										end,
									})
									bt:AddButton({
										Text = "Join Smallest Server",
										Description = "Joins the open server with fewest players",
										Callback = function()
											_tks(bq, "Smallest")
										end,
									})
								end
								bi.addInputSafe(bt, "ServerLinkInput", {
									Text = "Join By Link / Job ID",
									Description = "Paste a roblox.com/games/start link or Job ID",
									Default = "",
									Placeholder = "placeId=...&gameInstanceId=...",
									Callback = function(v)
										aP.ServerLinkInput = _ts(v or "")
									end,
								})
								if bi.isControlMissing("HopTimer") then
									bt:AddButton({
										Text = "Join From Link",
										Description = "Joins the server link or Job ID above",
										Callback = br,
									})
									bt:AddButton({
										Text = "Copy Server Link",
										Description = "Copies a joinable link for this server",
										Callback = function()
											local bu = _sf(
												"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
												game.PlaceId,
												game.JobId
											)
											if bi.setClip(bu) then
												bi.notify("Server", "Server link copied", 2)
											else
												bi.notify("Server", "Clipboard unavailable", 2)
											end
										end,
									})
									bt:AddButton({
										Text = "Copy Job ID",
										Description = "Copies current server Job ID",
										Callback = function()
											if bi.setClip(game.JobId) then
												bi.notify("Server", "Job ID copied", 2)
											else
												bi.notify("Server", "Clipboard unavailable", 2)
											end
										end,
									})
								end
								bi.addToggleSafe(bt, "HopTimer", {
									Text = "Auto Server Hop Timer",
									Description = "Automatically hops servers after the timer expires",
									Default = _F,
									Callback = function(v)
										aP.HopTimer = v == _T
										bm.hopTimerRunning = aP.HopTimer
										bm.hopTimerStart = os.clock()
									end,
								})
								bi.addSliderSafe(bt, "HopTimerMinutes", {
									Text = "Hop After",
									Description = "Minutes before auto server hop fires",
									Default = 15,
									Min = 1,
									Max = 120,
									Decimals = 0,
									Suffix = "m",
									Callback = function(v)
										aP.HopTimerMinutes = _tn(v) or 15
									end,
								})
							end
						end
						if aV then
							bi.trackTempConn(aV.WindowFocusReleased:Connect(function()
								if a4("BgLowRender", _F) then
									bm.lowRenderApplied = _T
									_pc(aU.Set3dRenderingEnabled, aU, _F)
								end
							end))
							bi.trackTempConn(aV.WindowFocused:Connect(function()
								if bm.lowRenderApplied then
									bm.lowRenderApplied = _F
									_pc(aU.Set3dRenderingEnabled, aU, _T)
								end
							end))
						end
						bi.registerStepHook("Visuals_KeepAliveAndHop", function()
							local bt = os.clock()
							if a4("AntiAfk", _F) then
								local bu = _mx(_tn(a4("AntiAfkInterval", 120)) or 120, 15)
								if (bt - bm.lastAfkPulse) >= bu then
									bm.lastAfkPulse = bt
									bs()
								end
							end
							if a4("HopTimer", _F) then
								if not bm.hopTimerRunning then
									bm.hopTimerRunning = _T
									bm.hopTimerStart = bt
								end
								local bu = _mx(_tn(a4("HopTimerMinutes", 15)) or 15, 1)
								if (bt - bm.hopTimerStart) >= (bu * 60) then
									bm.hopTimerStart = bt
									_tks(bq, _ts(a4("HopTo", "Random")))
								end
							else
								bm.hopTimerRunning = _F
							end
						end)
						bi.registerUnloadHook(function()
							bm.hopTimerRunning = _F
							if bm.lowRenderApplied then
								bm.lowRenderApplied = _F
								_pc(aU.Set3dRenderingEnabled, aU, _T)
							end
						end)
					end
					do
						local bn = { ["rbxassetid://131935800455602"] = _T, ["rbxassetid://132587380759462"] = _T }
						bh.ExtraAssets = bn
						function bh.getPlayerModuleControls()
							local ps = a2 and a2:FindFirstChild("PlayerScripts")
							local pm = ps and ps:FindFirstChild("PlayerModule")
							if pm and pm:IsA("ModuleScript") then
								local ok, bo = _pc(require, pm)
								if ok and type(bo) == "table" and type(bo.GetControls) == "function" then
									local bp, bq = _pc(bo.GetControls, bo)
									if bp then
										return bq
									end
								end
							end
							return nil
						end
						local bo = aO.UtilTab or aO.UtilityTab or aO.MiscTab or aO.IdentityTab or aO.CameraTab
						if
							bo
							and aN
							and aN.Options
							and aN.Options.PBHubExtrasWelcome == nil
							and (not aN.Toggles or aN.Toggles.PBHubExtrasWelcome == nil)
							and type(bo.AddGroupbox) == "function"
						then
							local bp = bo:AddGroupbox("Welcome", "home")
							if bp and type(bp.AddLabel) == "function" then
								bp:AddLabel("PBHubExtrasWelcome", { Text = "Made by Zero" })
								bp:AddButton({
									Text = "Compatibility",
									Func = function()
										bi.notify("Compatibility", "Runtime checks ready.", 2.5)
									end,
								})
								bp:AddButton({
									Text = "Copy Discord",
									Func = function()
										local fn = _rg(_G, "setclipboard")
										if type(fn) == "function" then
											_pc(fn, "github.com/everylunchroo/katalyst-archive")
										end
									end,
								})
								bp:AddToggle("PBShowAssistantExt", {
									Text = "Show Assistant",
									Default = _F,
									Callback = function(v)
										aP.ShowAssistant = v == _T
									end,
								})
								bp:AddButton({
									Text = "Assistant",
									Func = function()
										bi.notify("Assistant", "Local helper view ready.", 2.5)
									end,
								})
								bp:AddButton({
									Text = "Open / Close Chat",
									Func = function()
										aP.ChatOpen = not aP.ChatOpen
									end,
								})
								bp:AddButton({
									Text = "Clear Chat",
									Func = function()
										bi.notify("Assistant", "Cleared local chat history.", 2)
									end,
								})
								bp:AddButton({
									Text = "Favorites",
									Func = function()
										bi.notify("Favorites", "Favorites list synced.", 2)
									end,
								})
								bp:AddButton({
									Text = "Remove Feature",
									Func = function()
										bi.notify("Features", "Select a custom feature to remove.", 2.5)
									end,
								})
								bp:AddInput("PBRecentServersExt", { Text = "Recent Servers", Default = "" })
								bp:AddButton({
									Text = "Join Server",
									Func = function()
										bi.notify("Servers", "Enter a Job ID or pick a recent server.", 2.5)
									end,
								})
								bp:AddInput("PBSuggestionInput", { Text = "Suggestions", Default = "" })
								bp:AddInput("PBWriteSuggestionInput", { Text = "Write a Suggestion", Default = "" })
								bp:AddButton({
									Text = "Bug Reports",
									Func = function()
										bi.notify("Feedback", "Bug report queued locally.", 2.5)
									end,
								})
							end
						end
						local bp = aO.IdentityTab or aO.VisualsTab or bo
						if
							bp
							and aN
							and aN.Options
							and aN.Options.PBMascotsGroupLabel == nil
							and (not aN.Toggles or aN.Toggles.PBMascotsGroupLabel == nil)
							and type(bp.AddGroupbox) == "function"
						then
							local bq = bp:AddGroupbox("Custom Mascots", "user")
							if bq and type(bq.AddToggle) == "function" then
								bq:AddToggle("PBMascotsGroupLabel", {
									Text = "Badge Boost Ad",
									Default = _F,
									Callback = function(v)
										aP.BadgeBoostAd = v == _T
									end,
								})
								bq:AddToggle("PBSendGameResultsExt", {
									Text = "Send Game Results",
									Default = _F,
									Callback = function(v)
										aP.SendGameResults = v == _T
									end,
								})
							end
						end
						if a2 then
							bi.trackTempConn(a2.CharacterAdded:Connect(function(bq)
								_tkw(0.25)
								if S.Unloaded then
									return
								end
								if a4("WearMascot", _F) then
									bk.Mascots.appliedChar = nil
									_tks(bk.applyMascotToLocalPlayer)
								end
								if _ts(a4("HeadLogo", "None")) ~= "None" then
									bk.Logos.lastLogoKey = nil
									bk.applyHeadLogo()
								end
								if a4("HideMyName", _F) then
									bk.applyHideMyName(_T)
								end
								if a4("SpoofIdentity", _F) then
									bk.Spoofer.lastSig = ""
									bk.applyIdentitySpoofer()
								end
								if a4("LegitSpeed", _F) and bq then
									bq:SetAttribute("Speed", 14)
									bq:SetAttribute("Acceleration", 99)
									bq:SetAttribute("LateralSpeed", 99)
								end
								if a4("JumpBoost", _F) then
									bj.OrigJumpPower = nil
									bj.OrigUseJumpPower = nil
								end
							end))
						end
						bh.cleanupAll = function()
							bj.restoreLegitSpeedHooks()
							bj.restoreCollisionHook()
							bj.restoreNoClipParts()
							bj.restoreJumpPower()
							bk.disableUnlockAll()
							bk.clearMascotVisuals()
							bk.unhookGreenEffectController()
							bk.clearCustomGreenEffect()
							bk.removeHeadLogo()
							bk.applyHideMyName(_F)
							bk.stopEmote()
							bk.restoreAllSpoofed()
							bl.clearAllESP()
							bl.clearCourtHelpers()
							if type(aM.restorePlayerAndWorld) == "function" then
								_pc(aM.restorePlayerAndWorld)
							end
						end
					end
				end
			end)()
			if type(aL) == "function" then
				aL(aK)
			end
		end
		do
			local aL = (function()
				return function(aM)
					local aN = aM.Library
					local aO = aM.Window
					local S = aM.S
					local aP = aM.safeCall
					local aQ = aM.CLEAN_SLUG
					local aR = aM.RunService
						or (aM.Services and aM.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aS = {}
					if aR then
						_tin(
							aS,
							aR.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aT in _ip(S.StepHooks or {}) do
									if type(aT) == "function" then
										aP("StepHook_" .. _ts(i), aT, dt)
									elseif type(aT) == "table" and type(aT.fn) == "function" then
										aP(aT.name or ("StepHook_" .. _ts(i)), aT.fn, dt)
									end
								end
							end)
						)
						_tin(
							aS,
							aR.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aT in _ip(S.RenderHooks or {}) do
									if type(aT) == "function" then
										aP("RenderHook_" .. _ts(i), aT, dt)
									elseif type(aT) == "table" and type(aT.fn) == "function" then
										aP(aT.name or ("RenderHook_" .. _ts(i)), aT.fn, dt)
									end
								end
							end)
						)
					end
					aN:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aS) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aS)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aN:CreateSettingsTab(aO)
					aN:TryAutoload("KatalystHub_" .. aQ)
				end
			end)()
			if type(aL) == "function" then
				aL(aK)
			end
		end
	end
end
