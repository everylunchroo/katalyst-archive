return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local m = game:GetService("UserInputService")
		local o = game:GetService("TeleportService")
		local u = game:GetService("HttpService")
		local A = game:GetService("VirtualUser")
		local B = game:GetService("VirtualInputManager")
		local C = game:GetService("CoreGui")
		local D = e.LocalPlayer
		local E = CTX.ZeroUI()
		local F = "Highschool_Hoops"
		local G = {
			"Quick Draw Big",
			"Float Maestro",
			"Post Technician",
			"Chase Down Blocker",
			"Paint Protector",
			"Lob City",
			"Snatch Artist",
			"Blow-by Specialist",
			"Quick Handles",
			"High Flyer",
			"Flashy Shots",
		}
		local H = {
			AutoGreen = _F,
			TimingOffsetMs = 0,
			ContestIndicator = _F,
			DunkAnywhere = _F,
			InstantDunkTravel = _F,
			MaxSkills = _F,
			LearnedReleaseFraction = 0.86,
			FastDribbles = _F,
			MaxDribbleAccuracy = _F,
			DribbleGlide = _F,
			GlideSpeed = 24,
			GlideDelayMs = 60,
			GlideDistance = 8,
			GameplaySpeedMods = _F,
			DribbleSpeed = 15.8,
			MovingShotSpeed = 7.5,
			DriftSpeed = 4.1,
			AutoGuard = _F,
			GuardMode = "Legit",
			GuardDistance = 6.5,
			GuardReactionMs = 120,
			Teamcheck = _T,
			AutoBlock = _F,
			BlockOnlyMatchup = _T,
			BlockRange = 14,
			AutoSteal = _F,
			StealRange = 9,
			AutoIntercept = _F,
			InterceptRange = 18,
			BallMagnet = _F,
			MagnetStrength = 45,
			ReachMult = 1.0,
			AntiOOB = _F,
			InfStamina = _F,
			AntiAnkleBreak = _F,
			AntiPush = _F,
			AntiClamp = _F,
			WalkSpeedEnabled = _F,
			WalkSpeed = 24,
			OrigWalkSpeed = nil,
			SpinBot = _F,
			SpinMode = "Smooth",
			SpinSpeed = 360,
			OrigAutoRotate = nil,
			InfJump = _F,
			PlayerESP = _F,
			ESPColor = _cr(0, 210, 255),
			AntiAfk = _F,
			AntiKick = _F,
			HookInstalled = _F,
			SavedSpot = nil,
			HopMode = "Random",
			LastGlideAt = 0,
			LastBlockAt = 0,
			LastStealAt = 0,
			LastGuardReactAt = 0,
			OrigBaseValues = {},
			OOBOrigCollide = {},
			ContestGui = nil,
			ContestLabel = nil,
		}
		local I = {}
		local J = {}
		local K = {}
		local L = {}
		local function M(N, fn, ...)
			local ok, O = _pc(fn, ...)
			if not ok and not J[N] then
				J[N] = _T
				warn("[KatalystHub:" .. F .. "] " .. _ts(N) .. ": " .. _ts(O))
			end
			return ok, O
		end
		local function N(O)
			local P = I[O]
			if P then
				if _tf(P) == "RBXScriptConnection" or (type(P) == "table" and type(P.Disconnect) == "function") then
					_pc(function()
						P:Disconnect()
					end)
				end
				I[O] = nil
			end
		end
		local function O(P)
			local p = P or D
			return p and p.Character or nil
		end
		local function P(Q)
			local R = O(Q)
			return R and R:FindFirstChild("HumanoidRootPart") or nil
		end
		local function Q(R)
			local T = O(R)
			return T and T:FindFirstChildOfClass("Humanoid") or nil
		end
		local function R(T)
			if not T or T == D or not T.Parent then
				return _F
			end
			if H.Teamcheck and D and D.Team and T.Team and T.Team == D.Team then
				return _F
			end
			return _T
		end
		local function T(U)
			local V, W = nil, math.huge
			for _, X in _ip(workspace:GetDescendants()) do
				if X:IsA("BasePart") and (X.Name:lower():find("rim") or X.Name:lower():find("hoop")) then
					local d = (X.Position - U).Magnitude
					if d < W then
						W = d
						V = X
					end
				end
			end
			return V, W
		end
		local function U()
			local V = {}
			for _, W in _ip(workspace:GetDescendants()) do
				if
					W:IsA("BasePart")
					and (W.Name == "Ball" or W.Name:lower():find("basketball") or W:GetAttribute("CurrentOwner") ~= nil)
				then
					_tin(V, W)
				end
			end
			return V
		end
		local function V(W)
			local X = P(D)
			if not X then
				return nil, nil, math.huge
			end
			local Y, Z, aa = nil, nil, W or math.huge
			for _, ab in _ip(e:GetPlayers()) do
				if R(ab) then
					local ac = ab.Character
					local ad = ac and ac:FindFirstChild("HumanoidRootPart")
					if ac and ad then
						local ae = ac:GetAttribute("HasBall") == _T
							or ab:GetAttribute("HasBall") == _T
							or ac:FindFirstChild("Ball") ~= nil
						if ae then
							local d = (ad.Position - X.Position).Magnitude
							if d < aa then
								aa = d
								Y = ab
								Z = ad
							end
						end
					end
				end
			end
			return Y, Z, aa
		end
		local function W()
			if not D then
				return
			end
			D:SetAttribute("HoopsAutoGreen", H.AutoGreen)
			D:SetAttribute("HoopsTimingOffset", H.TimingOffsetMs)
			D:SetAttribute("HoopsDunkAnywhere", H.DunkAnywhere)
			D:SetAttribute("HoopsInfStamina", H.InfStamina)
			D:SetAttribute("HoopsAntiAnkle", H.AntiAnkleBreak)
			D:SetAttribute("HoopsAntiPush", H.AntiPush)
			D:SetAttribute("HoopsReachMult", H.ReachMult)
			local X = O(D)
			if X then
				if H.InfStamina then
					local Y = X:GetAttribute("MaxStamina") or 100
					X:SetAttribute("Stamina", Y)
				end
				if H.FastDribbles then
					X:SetAttribute("DribbleCooldown", 0)
					X:SetAttribute("CrossOverCooldown", 0)
					X:SetAttribute("PumpfakeCooldown", 0)
				end
				if H.MaxSkills then
					for _, Y in _ip(G) do
						X:SetAttribute(Y, 3)
					end
				end
			end
			local Y = D:FindFirstChild("BaseValues") or j:FindFirstChild("BaseValues", _T)
			if Y then
				local Z = {
					DribbleSpeed = H.GameplaySpeedMods and H.DribbleSpeed or nil,
					MoveShotSpeed = H.GameplaySpeedMods and H.MovingShotSpeed or nil,
					DriftSpeed = H.GameplaySpeedMods and H.DriftSpeed or nil,
				}
				for aa, ab in _pr(Z) do
					local ac = Y:FindFirstChild(aa)
					if ac and ac:IsA("NumberValue") then
						if ab ~= nil then
							if H.OrigBaseValues[ac] == nil then
								H.OrigBaseValues[ac] = ac.Value
							end
							ac.Value = ab
						elseif H.OrigBaseValues[ac] ~= nil then
							ac.Value = H.OrigBaseValues[ac]
							H.OrigBaseValues[ac] = nil
						end
					end
				end
			end
		end
		local function X()
			for Y, Z in _pr(H.OrigBaseValues) do
				if Y and Y.Parent then
					Y.Value = Z
				end
				H.OrigBaseValues[Y] = nil
			end
		end
		local function Y(Z)
			if Z then
				for _, aa in _ip(workspace:GetDescendants()) do
					if
						aa:IsA("BasePart")
						and (
							aa.Name:lower():find("oob")
							or aa.Name:lower():find("outofbounds")
							or aa.Name:lower():find("boundary")
						)
					then
						if H.OOBOrigCollide[aa] == nil then
							H.OOBOrigCollide[aa] = aa.CanTouch
						end
						aa.CanTouch = _F
					end
				end
			else
				for aa, ab in _pr(H.OOBOrigCollide) do
					if aa and aa.Parent then
						aa.CanTouch = ab
					end
					H.OOBOrigCollide[aa] = nil
				end
			end
		end
		local function Z()
			if not H.AutoGreen then
				return
			end
			local aa = D and D:FindFirstChild("PlayerGui")
			if not aa then
				return
			end
			local ab = aa:FindFirstChild("ShotMeter", _T)
			if not ab or (ab:IsA("GuiObject") and not ab.Visible) then
				return
			end
			local ac = ab:FindFirstChild("Fill", _T) or ab:FindFirstChild("Bar", _T)
			if ac and ac:IsA("GuiObject") then
				local ad = _mx(ac.Size.Y.Scale, ac.Size.X.Scale)
				local ae = _mc(H.LearnedReleaseFraction - (H.TimingOffsetMs / 1000), 0.55, 0.99)
				if ad >= ae then
					M("AutoGreenRelease", function()
						B:SendKeyEvent(_F, Enum.KeyCode.E, _F, game)
						B:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
					end)
				end
			end
		end
		local function aa()
			if not H.ContestIndicator then
				if H.ContestGui and H.ContestGui.Parent then
					H.ContestGui:Destroy()
					H.ContestGui = nil
					H.ContestLabel = nil
				end
				return
			end
			if not H.ContestGui or not H.ContestGui.Parent then
				local ab = _iw("ScreenGui")
				ab.Name = "ZeroHoopsContest"
				ab.IgnoreGuiInset = _T
				ab.ResetOnSpawn = _F
				ab.Parent = C
				local ac = _iw("TextLabel")
				ac.AnchorPoint = _v2(0.5, 0)
				ac.Position = _un(0.5, 0, 0.14, 0)
				ac.Size = _uo(260, 28)
				ac.BackgroundColor3 = _cr(16, 18, 24)
				ac.BackgroundTransparency = 0.25
				ac.TextColor3 = _cr(100, 255, 160)
				ac.Font = Enum.Font.GothamBold
				ac.TextSize = 14
				ac.Text = "WIDE OPEN"
				ac.Parent = ab
				local ad = _iw("UICorner")
				ad.CornerRadius = UDim.new(0, 6)
				ad.Parent = ac
				H.ContestGui = ab
				H.ContestLabel = ac
			end
			local ab = P(D)
			if not ab or not H.ContestLabel then
				return
			end
			local ac = math.huge
			for _, ad in _ip(e:GetPlayers()) do
				if R(ad) then
					local r = P(ad)
					if r then
						local d = (r.Position - ab.Position).Magnitude
						if d < ac then
							ac = d
						end
					end
				end
			end
			if ac >= 16 then
				H.ContestLabel.Text = "WIDE OPEN"
				H.ContestLabel.TextColor3 = _cr(100, 255, 160)
			else
				local ad = _mc(_mf((1 - ac / 16) * 100), 1, 100)
				H.ContestLabel.Text = _sf("CONTESTED: %d%% (%.1fm)", ad, ac)
				H.ContestLabel.TextColor3 = ad >= 60 and _cr(255, 90, 90) or _cr(255, 200, 80)
			end
		end
		local function ab()
			local ac = P(D)
			local ad = Q(D)
			if not ac or not ad then
				return
			end
			local ae = os.clock()
			if H.AutoGuard and m:IsKeyDown(Enum.KeyCode.G) then
				local _, af, ag = V(35)
				if af then
					local ah = T(af.Position)
					local ai
					if ah then
						local aj = (ah.Position - af.Position)
						local ak = _vn(aj.X, 0, aj.Z)
						if ak.Magnitude > 0.1 then
							ai = af.Position + ak.Unit * H.GuardDistance
						end
					end
					if not ai then
						ai = af.Position + af.CFrame.LookVector * H.GuardDistance
					end
					if H.GuardMode == "Blatant" then
						ac.CFrame =
							_CF.lookAt(_vn(ai.X, ac.Position.Y, ai.Z), _vn(af.Position.X, ac.Position.Y, af.Position.Z))
					elseif (ae - H.LastGuardReactAt) * 1000 >= H.GuardReactionMs then
						H.LastGuardReactAt = ae
						ad:MoveTo(ai)
					end
				end
			end
			if H.AutoBlock and (not H.AutoGuard or m:IsKeyDown(Enum.KeyCode.G)) then
				if ae - H.LastBlockAt >= 0.45 then
					local af, ag, ah = V(H.BlockRange)
					if af and ag and ah <= H.BlockRange then
						local ai = af.Character
						local aj = ai and (ai:GetAttribute("ActiveShot") == _T or ai:GetAttribute("IsDunking") == _T)
						if aj then
							H.LastBlockAt = ae
							B:SendKeyEvent(_T, Enum.KeyCode.Space, _F, game)
							_tkd(0.05, function()
								B:SendKeyEvent(_F, Enum.KeyCode.Space, _F, game)
							end)
						end
					end
				end
			end
			if H.AutoSteal and (not H.AutoGuard or m:IsKeyDown(Enum.KeyCode.G)) then
				if ae - H.LastStealAt >= 0.35 then
					local _, _, af = V(H.StealRange)
					if af <= H.StealRange then
						H.LastStealAt = ae
						B:SendKeyEvent(_T, Enum.KeyCode.F, _F, game)
						_tkd(0.04, function()
							B:SendKeyEvent(_F, Enum.KeyCode.F, _F, game)
						end)
					end
				end
			end
			if H.AutoIntercept or H.BallMagnet then
				for _, af in _ip(U()) do
					local ag = af:GetAttribute("CurrentOwner")
					if ag == nil or ag == "" then
						local ah = (af.Position - ac.Position).Magnitude
						if H.BallMagnet and ah <= H.InterceptRange then
							local ai = (ac.Position - af.Position)
							if ai.Magnitude > 0.5 then
								af.CFrame = af.CFrame + ai.Unit * _mn(ai.Magnitude, H.MagnetStrength * 0.04)
							end
						elseif H.AutoIntercept and ah <= H.InterceptRange then
							ad:MoveTo(af.Position)
						end
					end
				end
			end
		end
		local function ac()
			for ad, ae in _pr(L) do
				if ae.Highlight and ae.Highlight.Parent then
					ae.Highlight:Destroy()
				end
				if ae.Billboard and ae.Billboard.Parent then
					ae.Billboard:Destroy()
				end
				L[ad] = nil
			end
		end
		local function ad()
			if not H.PlayerESP then
				ac()
				return
			end
			local ae = P(D)
			for _, af in _ip(e:GetPlayers()) do
				if af ~= D then
					local ag = af.Character
					local ah = ag and ag:FindFirstChild("HumanoidRootPart")
					if ag and ah then
						local ai = L[af]
						if not ai or ai.Character ~= ag then
							if ai then
								if ai.Highlight then
									ai.Highlight:Destroy()
								end
								if ai.Billboard then
									ai.Billboard:Destroy()
								end
							end
							local hl = _iw("Highlight")
							hl.Adornee = ag
							hl.FillColor = H.ESPColor
							hl.OutlineColor = H.ESPColor
							hl.FillTransparency = 0.75
							hl.Parent = C
							local bb = _iw("BillboardGui")
							bb.Adornee = ag:FindFirstChild("Head") or ah
							bb.Size = _uo(160, 32)
							bb.StudsOffset = _vn(0, 2.6, 0)
							bb.AlwaysOnTop = _T
							bb.Parent = C
							local aj = _iw("TextLabel")
							aj.Size = _us(1, 1)
							aj.BackgroundTransparency = 1
							aj.TextColor3 = H.ESPColor
							aj.TextStrokeTransparency = 0.3
							aj.Font = Enum.Font.GothamBold
							aj.TextSize = 13
							aj.Parent = bb
							ai = { Character = ag, Highlight = hl, Billboard = bb, Label = aj }
							L[af] = ai
						end
						local aj = ae and _mf((ah.Position - ae.Position).Magnitude) or 0
						ai.Highlight.FillColor = H.ESPColor
						ai.Highlight.OutlineColor = H.ESPColor
						ai.Label.TextColor3 = H.ESPColor
						ai.Label.Text = _sf("%s (%dm)", af.DisplayName, aj)
					end
				end
			end
		end
		local function ae()
			if H.HookInstalled then
				return
			end
			if
				type(hookmetamethod) ~= "function"
				or type(getnamecallmethod) ~= "function"
				or type(newcclosure) ~= "function"
			then
				return
			end
			H.HookInstalled = _T
			M("AntiKick", function()
				local af
				af = hookmetamethod(
					game,
					"__namecall",
					newcclosure(function(self, ...)
						if H.AntiKick and not E.Unloaded and self == D and getnamecallmethod() == "Kick" then
							E:Notify({ Title = "Anti Kick", Description = "Blocked a kick", Time = 3 })
							return nil
						end
						return af(self, ...)
					end)
				)
			end)
		end
		local af = {}
		local ag = E:CreateWindow({
			Title = "KATALYST",
			SubTitle = "HIGHSCHOOL HOOPS",
			ConfigFolder = "KatalystHub_Highschool_Hoops",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		ag:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Auto Green (shots + dunks), Timing Offset & Contest Indicator",
				"Dunk Anywhere, Instant Dunk Travel, Max Skills & Fast Dribbles",
				"Auto Guard (Legit/Blatant), Auto Block/Steal/Intercept & Ball Magnet",
			},
		})
		local ah = ag:AddCategory("Offense")
		local ai = ah:AddTab("Shooting & Dunking", "target")
		af.ShootingTab = ai
		local aj = ah:AddTab("Dribbling & Speed", "zap")
		af.DribbleTab = aj
		local ak = ag:AddCategory("Defense")
		local al = ak:AddTab("Guarding & Stealing", "shield")
		af.GuardTab = al
		local am = ak:AddTab("Ball & Court", "circle-dot")
		af.BallTab = am
		local an = ag:AddCategory("Misc")
		local ao = an:AddTab("Player & Server", "settings")
		af.MiscTab = ao
		do
			local ap = ai:AddGroupbox("Auto Green & Timing", "target")
			local aq = ap:AddToggle("AutoGreen", {
				Text = "Auto Green (Shots + Dunks)",
				Description = "Releases your shot automatically at the green window",
				Default = _F,
				Callback = function(ar)
					H.AutoGreen = ar
					W()
				end,
			})
			E:BindKeybind(aq, { Default = nil, Mode = "Toggle" })
			ap:AddSlider("TimingOffsetMs", {
				Text = "Timing Adjust (ms, + = earlier)",
				Description = "Nudge the release if your shots keep coming up early or late",
				Default = 0,
				Min = -150,
				Max = 150,
				Rounding = 0,
				Suffix = "ms",
				Callback = function(ar)
					H.TimingOffsetMs = _tn(ar) or 0
					W()
				end,
			})
			ap:AddToggle("ContestIndicator", {
				Text = "Contest Indicator",
				Description = "Shows how contested your shot is and the closest defender",
				Default = _F,
				Callback = function(ar)
					H.ContestIndicator = ar
					aa()
				end,
			})
			ap:AddButton({
				Text = "Reset Shot Learning",
				Description = "Forgets the release timing learned for every shot",
				Callback = function()
					H.LearnedReleaseFraction = 0.86
					E:Notify({ Title = "Shot Learning", Description = "Learning reset", Time = 3 })
				end,
			})
		end
		do
			local ap = ai:AddGroupbox("Dunking & Badges", "award")
			ap:AddToggle("DunkAnywhere", {
				Text = "Dunk Anywhere",
				Description = "Lets you dunk from any distance on the court",
				Default = _F,
				Callback = function(aq)
					H.DunkAnywhere = aq
					W()
				end,
			})
			ap:AddToggle("InstantDunkTravel", {
				Text = "Instant Dunk Travel",
				Description = "Gets you to the rim almost instantly on a dunk",
				Default = _F,
				Callback = function(aq)
					H.InstantDunkTravel = aq
				end,
			})
			ap:AddToggle("MaxSkills", {
				Text = "Max Skills",
				Description = "Gives you every helpful skill at its top level",
				Default = _F,
				Callback = function(aq)
					H.MaxSkills = aq
					W()
				end,
			})
		end
		do
			local ap = aj:AddGroupbox("Dribble Mods", "zap")
			ap:AddToggle("FastDribbles", {
				Text = "Fast Dribbles (No Cooldowns)",
				Description = "No wait between dribble moves, so combos chain instantly",
				Default = _F,
				Callback = function(aq)
					H.FastDribbles = aq
					W()
				end,
			})
			ap:AddToggle("MaxDribbleAccuracy", {
				Text = "Max Dribble Accuracy",
				Description = "Dribbling doesn't wear your accuracy down",
				Default = _F,
				Callback = function(aq)
					H.MaxDribbleAccuracy = aq
					if D then
						D:SetAttribute("MaxDribbleAccuracy", aq)
					end
				end,
			})
			ap:AddToggle("DribbleGlide", {
				Text = "Dribble Glide (Z/X/C Moves)",
				Description = "Your dribble moves carry you in a quick burst",
				Default = _F,
				Callback = function(aq)
					H.DribbleGlide = aq
				end,
			})
			ap:AddSlider("GlideSpeed", {
				Text = "Glide Speed (safe zone 18-30)",
				Default = 24,
				Min = 10,
				Max = 45,
				Rounding = 0,
				Callback = function(aq)
					H.GlideSpeed = _tn(aq) or 24
				end,
			})
			ap:AddSlider("GlideDelayMs", {
				Text = "Glide Delay (ms)",
				Default = 60,
				Min = 0,
				Max = 300,
				Rounding = 0,
				Suffix = "ms",
				Callback = function(aq)
					H.GlideDelayMs = _tn(aq) or 60
				end,
			})
		end
		do
			local ap = aj:AddGroupbox("Gameplay Speed Mods", "gauge")
			ap:AddToggle("GameplaySpeedMods", {
				Text = "Enable Speed Multipliers",
				Description = "Faster dribbling, moving shots and drifting",
				Default = _F,
				Callback = function(aq)
					H.GameplaySpeedMods = aq
					W()
				end,
			})
			ap:AddSlider("DribbleSpeed", {
				Text = "Dribble Speed (default 15.8)",
				Description = "Past 24 the game may pull you back",
				Default = 15.8,
				Min = 10,
				Max = 35,
				Decimals = 1,
				Callback = function(aq)
					H.DribbleSpeed = _tn(aq) or 15.8
					if H.GameplaySpeedMods then
						W()
					end
				end,
			})
			ap:AddSlider("MovingShotSpeed", {
				Text = "Moving Shot Speed (default 7.5)",
				Default = 7.5,
				Min = 4,
				Max = 25,
				Decimals = 1,
				Callback = function(aq)
					H.MovingShotSpeed = _tn(aq) or 7.5
					if H.GameplaySpeedMods then
						W()
					end
				end,
			})
			ap:AddSlider("DriftSpeed", {
				Text = "Drift Speed (default 4.1)",
				Default = 4.1,
				Min = 2,
				Max = 18,
				Decimals = 1,
				Callback = function(aq)
					H.DriftSpeed = _tn(aq) or 4.1
					if H.GameplaySpeedMods then
						W()
					end
				end,
			})
		end
		do
			local ap = al:AddGroupbox("Auto Guard", "shield")
			local aq = ap:AddToggle("AutoGuard", {
				Text = "Auto Guard (Hold G)",
				Description = "Stays in front of the nearest opponent while you hold G",
				Default = _F,
				Callback = function(ar)
					H.AutoGuard = ar
				end,
			})
			E:BindKeybind(aq, { Default = Enum.KeyCode.G, Mode = "Toggle" })
			ap:AddDropdown("GuardMode", {
				Text = "Guard Style",
				Description = "Blatant snaps into position, Legit moves like a real player",
				Values = { "Legit", "Blatant" },
				Default = "Legit",
				Callback = function(ar)
					H.GuardMode = ar
				end,
			})
			ap:AddSlider("GuardDistance", {
				Text = "Guard Distance",
				Default = 6.5,
				Min = 2,
				Max = 15,
				Decimals = 1,
				Callback = function(ar)
					H.GuardDistance = _tn(ar) or 6.5
				end,
			})
			ap:AddSlider("GuardReactionMs", {
				Text = "Legit Reaction Time (ms)",
				Default = 120,
				Min = 0,
				Max = 400,
				Rounding = 0,
				Suffix = "ms",
				Callback = function(ar)
					H.GuardReactionMs = _tn(ar) or 120
				end,
			})
			ap:AddToggle("Teamcheck", {
				Text = "Team Check",
				Default = _T,
				Callback = function(ar)
					H.Teamcheck = ar
				end,
			})
		end
		do
			local ap = al:AddGroupbox("Blocks, Steals & Intercepts", "hand-metal")
			ap:AddToggle("AutoBlock", {
				Text = "Auto Block (while guarding)",
				Description = "Jumps to block shots while you hold guard",
				Default = _F,
				Callback = function(aq)
					H.AutoBlock = aq
				end,
			})
			ap:AddToggle("BlockOnlyMatchup", {
				Text = "Only Block My Matchup",
				Default = _T,
				Callback = function(aq)
					H.BlockOnlyMatchup = aq
				end,
			})
			ap:AddSlider("BlockRange", {
				Text = "Block Range",
				Default = 14,
				Min = 5,
				Max = 35,
				Rounding = 0,
				Callback = function(aq)
					H.BlockRange = _tn(aq) or 14
				end,
			})
			ap:AddToggle("AutoSteal", {
				Text = "Auto Steal (while guarding)",
				Default = _F,
				Callback = function(aq)
					H.AutoSteal = aq
				end,
			})
			ap:AddSlider("StealRange", {
				Text = "Steal Range",
				Default = 9,
				Min = 3,
				Max = 25,
				Rounding = 0,
				Callback = function(aq)
					H.StealRange = _tn(aq) or 9
				end,
			})
			ap:AddToggle("AutoIntercept", {
				Text = "Auto Intercept Passes",
				Description = "Picks off enemy passes that come near you",
				Default = _F,
				Callback = function(aq)
					H.AutoIntercept = aq
				end,
			})
			ap:AddSlider("InterceptRange", {
				Text = "Intercept Range",
				Default = 18,
				Min = 5,
				Max = 50,
				Rounding = 0,
				Callback = function(aq)
					H.InterceptRange = _tn(aq) or 18
				end,
			})
		end
		do
			local ap = am:AddGroupbox("Ball Magnet & Reach", "circle-dot")
			ap:AddToggle("BallMagnet", {
				Text = "Ball Magnet",
				Description = "Picks up loose balls from further away",
				Default = _F,
				Callback = function(aq)
					H.BallMagnet = aq
				end,
			})
			ap:AddSlider("MagnetStrength", {
				Text = "Magnet Strength",
				Default = 45,
				Min = 10,
				Max = 120,
				Rounding = 0,
				Callback = function(aq)
					H.MagnetStrength = _tn(aq) or 45
				end,
			})
			ap:AddSlider("ReachMult", {
				Text = "Reach Multiplier",
				Default = 1.0,
				Min = 1.0,
				Max = 3.0,
				Decimals = 1,
				Callback = function(aq)
					H.ReachMult = _tn(aq) or 1.0
					W()
				end,
			})
			ap:AddToggle("AntiOOB", {
				Text = "Anti Out of Bounds",
				Description = "You never get called out of bounds",
				Default = _F,
				Callback = function(aq)
					H.AntiOOB = aq
					Y(aq)
				end,
			})
		end
		do
			local ap = am:AddGroupbox("Body Control", "activity")
			ap:AddToggle("InfStamina", {
				Text = "Infinite Stamina",
				Description = "You never run out of stamina",
				Default = _F,
				Callback = function(aq)
					H.InfStamina = aq
					W()
				end,
			})
			ap:AddToggle("AntiAnkleBreak", {
				Text = "Anti Ankle Break",
				Description = "You don't fall when your ankles get broken",
				Default = _F,
				Callback = function(aq)
					H.AntiAnkleBreak = aq
					W()
				end,
			})
			ap:AddToggle("AntiPush", {
				Text = "Anti Push",
				Description = "Pushes don't stagger you",
				Default = _F,
				Callback = function(aq)
					H.AntiPush = aq
					W()
				end,
			})
			ap:AddToggle("AntiClamp", {
				Text = "Anti Clamp / Screen",
				Description = "Clamps and screens don't stop you",
				Default = _F,
				Callback = function(aq)
					H.AntiClamp = aq
				end,
			})
		end
		do
			local ap = ao:AddGroupbox("Movement & Spin", "footprints")
			ap:AddToggle("WalkSpeedEnabled", {
				Text = "Run Speed",
				Default = _F,
				Callback = function(aq)
					H.WalkSpeedEnabled = aq
					local ar = Q(D)
					if aq and ar then
						if H.OrigWalkSpeed == nil then
							H.OrigWalkSpeed = ar.WalkSpeed
						end
					elseif not aq and ar and H.OrigWalkSpeed ~= nil then
						ar.WalkSpeed = H.OrigWalkSpeed
						H.OrigWalkSpeed = nil
					end
				end,
			})
			ap:AddSlider("WalkSpeed", {
				Text = "WalkSpeed",
				Default = 24,
				Min = 16,
				Max = 80,
				Rounding = 0,
				Callback = function(aq)
					H.WalkSpeed = _tn(aq) or 24
				end,
			})
			ap:AddToggle("SpinBot", {
				Text = "Spin Bot",
				Description = "Spins your character non-stop",
				Default = _F,
				Callback = function(aq)
					H.SpinBot = aq
					if not aq then
						local ar = Q(D)
						if ar and H.OrigAutoRotate ~= nil then
							ar.AutoRotate = H.OrigAutoRotate
							H.OrigAutoRotate = nil
						end
					end
				end,
			})
			ap:AddDropdown("SpinMode", {
				Text = "Spin Mode",
				Values = { "Smooth", "Chaos" },
				Default = "Smooth",
				Callback = function(aq)
					H.SpinMode = aq
				end,
			})
			ap:AddSlider("SpinSpeed", {
				Text = "Spin Speed (deg/s)",
				Default = 360,
				Min = 60,
				Max = 1440,
				Rounding = 0,
				Callback = function(aq)
					H.SpinSpeed = _tn(aq) or 360
				end,
			})
			ap:AddToggle("InfJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aq)
					H.InfJump = aq
				end,
			})
			ap:AddToggle("PlayerESP", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(aq)
					H.PlayerESP = aq
					if not aq then
						ac()
					end
				end,
			})
			ap:AddColorPicker("ESPColor", {
				Text = "ESP Color",
				Default = H.ESPColor,
				Callback = function(c)
					H.ESPColor = c
				end,
			})
		end
		do
			local ap = ao:AddGroupbox("Protection & Server", "server")
			ap:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aq)
					H.AntiAfk = aq
					N("AntiAfk")
					if aq and D and D.Idled then
						I.AntiAfk = D.Idled:Connect(function()
							M("AntiAfk", function()
								A:CaptureController()
								A:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			ap:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Default = _F,
				Callback = function(aq)
					H.AntiKick = aq
					if aq then
						ae()
					end
				end,
			})
			ap:AddDropdown("HopMode", {
				Text = "Hop To",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(aq)
					H.HopMode = aq
				end,
			})
			ap:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					M("Rejoin", function()
						o:TeleportToPlaceInstance(game.PlaceId, game.JobId, D)
					end)
				end,
			})
			ap:AddButton({
				Text = "Server Hop",
				Callback = function()
					M("ServerHop", function()
						local aq = H.HopMode == "Smallest" and "Asc" or "Desc"
						local ar = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
							game.PlaceId,
							aq
						)
						local ok, as = _pc(game.HttpGet, game, ar)
						if ok and type(as) == "string" then
							local at = u:JSONDecode(as)
							for _, au in _ip((type(at) == "table" and at.data) or {}) do
								if au.id ~= game.JobId and (au.playing or 0) < (au.maxPlayers or 100) then
									o:TeleportToPlaceInstance(game.PlaceId, au.id, D)
									return
								end
							end
						end
						E:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
					end)
				end,
			})
		end
		I.GlideInput = m.InputBegan:Connect(function(ap, aq)
			if aq or E.Unloaded or not H.DribbleGlide then
				return
			end
			if ap.KeyCode == Enum.KeyCode.Z or ap.KeyCode == Enum.KeyCode.X or ap.KeyCode == Enum.KeyCode.C then
				local ar = os.clock()
				if (ar - H.LastGlideAt) * 1000 < H.GlideDelayMs then
					return
				end
				H.LastGlideAt = ar
				local as = P(D)
				local at = Q(D)
				if as and at then
					local au = at.MoveDirection.Magnitude > 0.1 and at.MoveDirection.Unit or as.CFrame.LookVector
					as.AssemblyLinearVelocity =
						_vn(au.X * H.GlideSpeed, as.AssemblyLinearVelocity.Y, au.Z * H.GlideSpeed)
				end
			end
		end)
		I.Heartbeat = l.Heartbeat:Connect(function(dt)
			if E.Unloaded then
				return
			end
			local ap = Q(D)
			local aq = P(D)
			M("BaseMods", W)
			M("AutoGreen", Z)
			M("ContestIndicator", aa)
			M("DefenseStep", ab)
			M("PlayerESP", ad)
			if H.WalkSpeedEnabled and ap then
				ap.WalkSpeed = H.WalkSpeed
			end
			if H.SpinBot and aq and ap then
				if H.OrigAutoRotate == nil then
					H.OrigAutoRotate = ap.AutoRotate
				end
				ap.AutoRotate = _F
				local ar = H.SpinMode == "Chaos" and math.random(0, 360) or (H.SpinSpeed * dt)
				aq.CFrame = aq.CFrame * _ca(0, _mr(ar), 0)
			end
		end)
		I.InfJump = m.JumpRequest:Connect(function()
			if E.Unloaded or not H.InfJump then
				return
			end
			local ap = Q(D)
			if ap then
				ap:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end)
		E:OnUnload(function()
			for k in _pr(H) do
				if type(H[k]) == "boolean" then
					H[k] = _F
				end
			end
			for ap in _pr(I) do
				N(ap)
			end
			X()
			Y(_F)
			ac()
			aa()
			local ap = Q(D)
			if ap then
				if H.OrigWalkSpeed ~= nil then
					ap.WalkSpeed = H.OrigWalkSpeed
					H.OrigWalkSpeed = nil
				end
				if H.OrigAutoRotate ~= nil then
					ap.AutoRotate = H.OrigAutoRotate
					H.OrigAutoRotate = nil
				end
			end
		end)
		local S =
			{ Unloaded = _F, Connections = I, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = H }
		local function ap(aq, ar)
			if type(H) == "table" and H[aq] ~= nil then
				return H[aq]
			end
			local as = E and E.Flags or {}
			if as[aq] ~= nil then
				return as[aq]
			end
			local at = E and E.Options and E.Options[aq]
			if type(at) == "table" and at.Value ~= nil then
				return at.Value
			end
			return ar
		end
		local aq = {
			CLEAN_SLUG = F,
			Library = E,
			Window = ag,
			Tabs = af,
			S = S,
			safeCall = M,
			getFlag = ap,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			UserInputService = m,
			TeleportService = o,
			HttpService = u,
			VirtualUser = A,
			VirtualInputManager = B,
			CoreGui = C,
			LocalPlayer = D,
			HELPFUL_SKILLS = G,
			State = H,
			Connections = I,
			WarnedTags = J,
			Labels = K,
			ESPObjects = L,
			clearConnection = N,
			getCharacter = O,
			getRoot = P,
			getHumanoid = Q,
			isEnemyPlayer = R,
			findNearestHoop = T,
			getAllBalls = U,
			findBallCarrier = V,
			applyBaseValueModifications = W,
			restoreAllBaseValues = X,
			applyAntiOOB = Y,
			stepAutoGreen = Z,
			updateContestIndicator = aa,
			stepDefense = ab,
			clearPlayerESP = ac,
			updatePlayerESP = ad,
			installAntiKick = ae,
			OffenseCategory = ah,
			ShootingTab = ai,
			DribbleTab = aj,
			DefenseCategory = ak,
			GuardTab = al,
			BallTab = am,
			MiscCategory = an,
			MiscTab = ao,
		}
		do
			local ar = (function()
				return function(as)
					assert(type(as) == "table", "[Highschool_Hoops:01] ctx table required")
					local at = type(as.Library) == "table" and as.Library or nil
					local au = type(as.Window) == "table" and as.Window or nil
					local av = type(as.Tabs) == "table" and as.Tabs or {}
					local S = type(as.S) == "table" and as.S or {}
					local aw = type(as.State) == "table" and as.State or (type(S.State) == "table" and S.State or {})
					local ax = type(as.Connections) == "table" and as.Connections
						or (type(S.Connections) == "table" and S.Connections or {})
					local ay = type(as.Labels) == "table" and as.Labels or {}
					local az = type(as.SavedOriginals) == "table" and as.SavedOriginals or {}
					as.S = S
					as.State = aw
					as.Connections = ax
					as.Labels = ay
					as.SavedOriginals = az
					S.State = aw
					S.Connections = ax
					S.StepHooks = type(S.StepHooks) == "table" and S.StepHooks or {}
					S.RenderHooks = type(S.RenderHooks) == "table" and S.RenderHooks or {}
					S.UnloadHooks = type(S.UnloadHooks) == "table" and S.UnloadHooks or {}
					S.TempConnections = type(S.TempConnections) == "table" and S.TempConnections or {}
					S.Hooks = type(S.Hooks) == "table" and S.Hooks or {}
					local aA = type(as.CLEAN_SLUG) == "string" and as.CLEAN_SLUG or "Highschool_Hoops"
					local aB = type(as.HELPFUL_SKILLS) == "table" and as.HELPFUL_SKILLS
						or {
							"Quick Draw Big",
							"Float Maestro",
							"Post Technician",
							"Chase Down Blocker",
							"Paint Protector",
							"Lob City",
							"Snatch Artist",
							"Blow-by Specialist",
							"Quick Handles",
							"High Flyer",
							"Flashy Shots",
						}
					local aC = av.ShootingTab or as.ShootingTab
					local aD = av.DribbleTab or as.DribbleTab
					local aE = av.GuardTab or as.GuardTab
					local aF = av.BallTab or as.BallTab
					local aG = av.MiscTab or as.MiscTab
					local aH = type(as.RemotesExt) == "table" and as.RemotesExt or {}
					local aI = type(as.HooksExt) == "table" and as.HooksExt or {}
					local aJ = type(as.ShootingExt) == "table" and as.ShootingExt or {}
					local aK = type(as.Framework) == "table" and as.Framework or {}
					as.RemotesExt = aH
					as.HooksExt = aI
					as.ShootingExt = aJ
					as.Framework = aK
					local aL = {}
					local aM = {}
					local aN = {}
					local aO = {}
					local aP = _sm({}, { __mode = "k" })
					local aQ = type(as.safeCall) == "function" and as.safeCall
						or function(aR, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local ok, aS = _pc(fn, ...)
							return ok, aS
						end
					local aR = type(as.getFlag) == "function" and as.getFlag
						or function(aS, aT)
							if type(aw) == "table" and aw[aS] ~= nil then
								return aw[aS]
							end
							if type(at) == "table" then
								local aU = _rg(at, "Flags")
								if type(aU) == "table" and aU[aS] ~= nil then
									return aU[aS]
								end
								local aV = _rg(at, "Options")
								if type(aV) == "table" and type(aV[aS]) == "table" and aV[aS].Value ~= nil then
									return aV[aS].Value
								end
								local aW = _rg(at, "Toggles")
								if type(aW) == "table" and type(aW[aS]) == "table" and aW[aS].Value ~= nil then
									return aW[aS].Value
								end
							end
							return aT
						end
					local aS = type(as.clearConnection) == "function" and as.clearConnection
						or function(aT)
							local aU = ax[aT]
							if aU then
								if
									_tf(aU) == "RBXScriptConnection"
									or (type(aU) == "table" and type(aU.Disconnect) == "function")
								then
									_pc(aU.Disconnect, aU)
								end
								ax[aT] = nil
							end
						end
					local function aT(aU, aV, aW, aX)
						local t = _ts(aU or "Katalyst")
						local d = _ts(aV or "")
						if type(at) == "table" and type(at.Notify) == "function" then
							_pc(at.Notify, at, { Title = t, Description = d, Type = aW or "Info", Time = _tn(aX) or 4 })
						end
					end
					local function aU(aV)
						if type(at) ~= "table" or type(aV) ~= "string" or aV == "" then
							return _F
						end
						local aW = _rg(at, "Options")
						local aX = _rg(at, "Toggles")
						if type(aW) == "table" and aW[aV] ~= nil then
							return _F
						end
						if type(aX) == "table" and aX[aV] ~= nil then
							return _F
						end
						return _T
					end
					local function aV(aW, aX, aY)
						if type(aW) ~= "table" or type(aW.SetValue) ~= "function" then
							return _F
						end
						if aP[aW] then
							return _F
						end
						if aW.Value == aX then
							return _F
						end
						aP[aW] = _T
						local ok = _pc(aW.SetValue, aW, aX, aY)
						aP[aW] = nil
						return ok
					end
					local function aW(aX, aY)
						if not aY then
							return nil
						end
						if type(aX) == "string" and aX ~= "" then
							aS(aX)
							ax[aX] = aY
						end
						_tin(aO, aY)
						return aY
					end
					local function aX(aY, fn)
						if type(fn) ~= "function" then
							return
						end
						_tin(S.StepHooks, { name = aY, fn = fn })
					end
					local function aY(aZ, fn)
						if type(fn) ~= "function" then
							return
						end
						_tin(S.RenderHooks, { name = aZ, fn = fn })
					end
					local function aZ(fn)
						if type(fn) ~= "function" then
							return
						end
						_tin(S.UnloadHooks, fn)
					end
					aL.notify = aT
					aL.canAddControl = aU
					aL.safeSetValue = aV
					aL.trackConn = aW
					aL.registerStepHook = aX
					aL.registerRenderHook = aY
					aL.registerUnloadHook = aZ
					do
						local a0 = 600
						local function a1(a2)
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, a3 = _pc(gg)
								if ok and type(a3) == "table" then
									local v = _rg(a3, a2)
									if v ~= nil then
										return v
									end
								end
							end
							if type(as.genv) == "table" then
								local cv = _rg(as.genv, a2)
								if cv ~= nil then
									return cv
								end
							end
							return _rg(_G, a2)
						end
						local function a2(a3, a4)
							if _tf(a4) == "Instance" then
								return a4
							end
							if game and type(game.GetService) == "function" then
								local ok, a5 = _pc(game.GetService, game, a3)
								if ok and _tf(a5) == "Instance" then
									return a5
								end
							end
							return nil
						end
						aN.Players = a2("Players", as.Players)
						aN.ReplicatedStorage = a2("ReplicatedStorage", as.ReplicatedStorage)
						aN.RunService = a2("RunService", as.RunService)
						aN.UserInputService = a2("UserInputService", as.UserInputService)
						aN.TeleportService = a2("TeleportService", as.TeleportService)
						aN.HttpService = a2("HttpService", as.HttpService)
						aN.TweenService = a2("TweenService", as.TweenService)
						aN.VirtualUser = a2("VirtualUser", as.VirtualUser)
						aN.VirtualInputManager = a2("VirtualInputManager", as.VirtualInputManager)
						aN.CoreGui = a2("CoreGui", as.CoreGui)
						aN.Stats = a2("Stats", as.Stats)
						aN.MarketplaceService = a2("MarketplaceService", as.MarketplaceService)
						aN.GuiService = a2("GuiService", as.GuiService)
						aN.TextService = a2("TextService", as.TextService)
						aN.Debris = a2("Debris", as.Debris)
						aN.Lighting = a2("Lighting", as.Lighting)
						aN.CaptureService = a2("CaptureService", as.CaptureService)
						aN.LocalPlayer = as.LocalPlayer or (aN.Players and aN.Players.LocalPlayer) or nil
						aM.resolveGlobal = a1
						aM.writefile = a1("writefile")
						aM.readfile = a1("readfile")
						aM.isfile = a1("isfile")
						aM.makefolder = a1("makefolder")
						aM.delfile = a1("delfile")
						aM.listfiles = a1("listfiles")
						aM.getcustomasset = a1("getcustomasset")
						aM.loadstring = a1("loadstring")
						aM.hookmetamethod = a1("hookmetamethod")
						aM.hookfunction = a1("hookfunction") or a1("replaceclosure")
						aM.getnamecallmethod = a1("getnamecallmethod")
						aM.newcclosure = a1("newcclosure") or function(fn)
							return fn
						end
						aM.checkcaller = a1("checkcaller") or function()
							return _F
						end
						aM.getconnections = a1("getconnections")
						aM.cloneref = a1("cloneref") or a1("clonereference") or function(a3)
							return a3
						end
						aM.gethui = a1("gethui")
						aM.setclipboard = a1("setclipboard") or a1("toclipboard")
						aM.setfpscap = a1("setfpscap")
						aM.getgc = a1("getgc")
						aM.filtergc = a1("filtergc")
						aM.setreadonly = a1("setreadonly")
						aM.getrawmetatable = a1("getrawmetatable")
						aM.fireclickdetector = a1("fireclickdetector")
						aM.firetouchinterest = a1("firetouchinterest")
						aM.fireproximityprompt = a1("fireproximityprompt")
						aM.getthreadidentity = a1("getthreadidentity") or a1("getidentity") or a1("get_thread_identity")
						aM.setthreadidentity = a1("setthreadidentity") or a1("setidentity") or a1("set_thread_identity")
						aM.identifyexecutor = a1("identifyexecutor") or a1("getexecutorname")
						aM.queueonteleport = a1("queueonteleport") or a1("queue_on_teleport")
						local a3 = a1("request") or a1("http_request")
						if type(a3) ~= "function" then
							local a4 = a1("syn")
							if type(a4) == "table" and type(_rg(a4, "request")) == "function" then
								a3 = _rg(a4, "request")
							end
						end
						aM.request = a3
						local a4 = {
							{ name = "writefile", key = "writefile" },
							{ name = "readfile", key = "readfile" },
							{ name = "isfile", key = "isfile" },
							{ name = "makefolder", key = "makefolder" },
							{ name = "delfile", key = "delfile" },
							{ name = "listfiles", key = "listfiles" },
							{ name = "getcustomasset", key = "getcustomasset" },
							{ name = "loadstring", key = "loadstring" },
							{ name = "hookmetamethod", key = "hookmetamethod" },
							{ name = "getnamecallmethod", key = "getnamecallmethod" },
							{ name = "newcclosure", key = "newcclosure" },
							{ name = "checkcaller", key = "checkcaller" },
							{ name = "getconnections", key = "getconnections" },
							{ name = "cloneref", key = "cloneref" },
							{ name = "gethui", key = "gethui" },
							{ name = "setclipboard", key = "setclipboard" },
							{ name = "setfpscap", key = "setfpscap" },
							{ name = "request", key = "request" },
						}
						function aM.getExecutorName()
							if type(aM.identifyexecutor) == "function" then
								local ok, a5, a6 = _pc(aM.identifyexecutor)
								if ok and type(a5) == "string" and a5 ~= "" then
									if type(a6) == "string" and a6 ~= "" then
										return a5 .. " " .. a6
									end
									return a5
								end
							end
							if a1("KRNL_LOADED") then
								return "Krnl"
							end
							if a1("COMET_LOADED") then
								return "Comet"
							end
							return "Unknown executor"
						end
						function aM.readFileSafe(a5)
							if type(aM.readfile) ~= "function" or type(a5) ~= "string" then
								return nil
							end
							if type(aM.isfile) == "function" then
								local a6, a7 = _pc(aM.isfile, a5)
								if not a6 or not a7 then
									return nil
								end
							end
							local ok, a6 = _pc(aM.readfile, a5)
							if ok and type(a6) == "string" then
								return a6
							end
							return nil
						end
						function aM.writeFileSafe(a5, a6)
							if type(aM.writefile) ~= "function" or type(a5) ~= "string" then
								return _F
							end
							if type(aM.makefolder) == "function" then
								local a7 = a5:match("^(.*)[/\\]")
								if a7 and a7 ~= "" then
									_pc(aM.makefolder, "KatalystHub")
									_pc(aM.makefolder, a7)
								end
							end
							local ok = _pc(aM.writefile, a5, _ts(a6 or ""))
							return ok
						end
						function aM.deleteFileSafe(a5)
							if type(aM.delfile) ~= "function" or type(a5) ~= "string" then
								return _F
							end
							local ok = _pc(aM.delfile, a5)
							return ok
						end
						function aM.copyClipboardSafe(a5)
							if type(aM.setclipboard) ~= "function" then
								return _F
							end
							local ok = _pc(aM.setclipboard, _ts(a5 or ""))
							return ok
						end
						function aM.wrapWithIdentity(fn, a5)
							return function(...)
								if type(fn) ~= "function" then
									return nil
								end
								local a6 = nil
								if
									type(aM.getthreadidentity) == "function"
									and type(aM.setthreadidentity) == "function"
								then
									local a7, a8 = _pc(aM.getthreadidentity)
									if a7 and type(a8) == "number" then
										a6 = a8
										if a5 and a8 ~= a5 then
											_pc(aM.setthreadidentity, a5)
										end
									end
								end
								local a7 = table.pack(_pc(fn, ...))
								if a6 ~= nil and type(aM.setthreadidentity) == "function" then
									_pc(aM.setthreadidentity, a6)
								end
								if a7[1] then
									return table.unpack(a7, 2, a7.n)
								end
								return nil
							end
						end
						function aM.resolveGuiParent()
							if type(aM.gethui) == "function" then
								local ok, a5 = _pc(aM.gethui)
								if ok and _tf(a5) == "Instance" then
									return a5
								end
							end
							if _tf(aN.CoreGui) == "Instance" then
								return aN.CoreGui
							end
							local lp = aN.LocalPlayer
							if lp and type(lp.FindFirstChild) == "function" then
								local ok, a5 = _pc(lp.FindFirstChild, lp, "PlayerGui")
								if ok and _tf(a5) == "Instance" then
									return a5
								end
							end
							return nil
						end
						function aM.safeFindFirstChild(a5, a6, a7)
							if _tf(a5) ~= "Instance" and type(a5) ~= "table" then
								return nil
							end
							if type(a5.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, a8 = _pc(a5.FindFirstChild, a5, a6, a7 == _T)
							if ok then
								return a8
							end
							return nil
						end
						function aM.safeFindFirstChildOfClass(a5, a6)
							if _tf(a5) ~= "Instance" and type(a5) ~= "table" then
								return nil
							end
							if type(a5.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local ok, a7 = _pc(a5.FindFirstChildOfClass, a5, a6)
							if ok then
								return a7
							end
							return nil
						end
						function aM.safeFindFirstChildWhichIsA(a5, a6, a7)
							if _tf(a5) ~= "Instance" and type(a5) ~= "table" then
								return nil
							end
							if type(a5.FindFirstChildWhichIsA) ~= "function" then
								return nil
							end
							local ok, a8 = _pc(a5.FindFirstChildWhichIsA, a5, a6, a7 == _T)
							if ok then
								return a8
							end
							return nil
						end
						function aM.safeGetAttribute(a5, a6)
							if _tf(a5) ~= "Instance" and type(a5) ~= "table" then
								return nil
							end
							if type(a5.GetAttribute) ~= "function" then
								return nil
							end
							local ok, a7 = _pc(a5.GetAttribute, a5, a6)
							if ok then
								return a7
							end
							return nil
						end
						function aM.safeSetAttribute(a5, a6, a7)
							if _tf(a5) ~= "Instance" and type(a5) ~= "table" then
								return _F
							end
							if type(a5.SetAttribute) ~= "function" then
								return _F
							end
							local ok = _pc(a5.SetAttribute, a5, a6, a7)
							return ok
						end
						function aM.safeGetCharacter(a5)
							local p = a5 or aN.LocalPlayer
							if not p then
								return nil
							end
							local ok, a6 = _pc(function()
								return p.Character
							end)
							if ok and a6 then
								return a6
							end
							return nil
						end
						function aM.waitUntil(a5, a6, a7)
							if type(a5) ~= "function" then
								return _F
							end
							local a8 = os.clock() + _mc(_tn(a6) or 3, 0.05, 15)
							local a9 = _mc(_tn(a7) or 0.05, 0.01, 0.5)
							local a_ = 0
							while a_ < a0 do
								a_ += 1
								local ok, ba = _pc(a5)
								if ok and ba then
									return _T
								end
								if os.clock() >= a8 then
									break
								end
								_tkw(a9)
							end
							return _F
						end
						function aK.RunCompatibilityAudit()
							local a5 = 0
							local a6 = {}
							local a7 = {}
							for _, a8 in _ip(a4) do
								local fn = aM[a8.key]
								local a9 = type(fn) == "function"
								if a9 then
									a5 += 1
								else
									_tin(a6, a8.name)
								end
								a7[a8.name] = a9
							end
							local a8 = #a4
							local a9 = _mf((a5 / _mx(a8, 1)) * 100)
							local a_ = aM.getExecutorName()
							return {
								executor = a_,
								supported = a5,
								total = a8,
								percent = a9,
								missing = a6,
								details = a7,
								allSupported = a5 == a8,
							}
						end
						aK.Exec = aM
						aK.Services = aN
					end
					do
						local a0 = {}
						local a1 = {}
						local a2 = 120
						function aK.CreateModuleLoader(a3)
							local a4 = {}
							local a5 = {}
							local a6 = {}
							local function a7(a8)
								local a9 = a4[a8]
								if a9 ~= nil then
									if a9 == a0 or a9 == a1 then
										return nil
									end
									return a9
								end
								local a_ = a5[a8]
								if type(a_) ~= "function" then
									if type(a3) == "function" then
										return a3(a8)
									end
									local ba = type(a8) == "string" and ('"' .. a8 .. '"') or _ts(a8)
									error("Tried to require " .. ba .. ", but no such module has been registered")
								end
								a4[a8] = a0
								local ba = a_(a7, a4, a6, a5)
								if ba ~= nil then
									a4[a8] = ba
								else
									a4[a8] = a1
								end
								return ba
							end
							local function a8(a9, a_)
								if type(a_) == "function" then
									a5[a9] = a_
								end
							end
							return { require = a7, register = a8, cache = a4, registered = a5, env = a6 }
						end
						function aK.ResolveEnumPath(a3)
							if type(a3) ~= "string" or a3 == "" then
								return nil
							end
							local a4 = a3:split(".")
							local a5 = Enum
							for a6, a7 in _ip(a4) do
								if a6 == 1 and a7 == "Enum" then
									continue
								end
								if a5 == nil then
									return nil
								end
								local ok, a8 = _pc(function()
									return a5[a7]
								end)
								if not ok then
									return nil
								end
								a5 = a8
							end
							return a5
						end
						function aK.SerializeValue(a3)
							local t = _tf(a3)
							if t == "Color3" then
								return { __t = "Color3", r = a3.R, g = a3.G, b = a3.B }
							end
							if t == "EnumItem" then
								return { __t = "Enum", v = _ts(a3) }
							end
							return a3
						end
						function aK.DeserializeValue(a3)
							if type(a3) ~= "table" then
								return a3
							end
							if a3.__t == "Color3" then
								local r = _tn(a3.r or a3[1] or a3["1"]) or 0
								local g = _tn(a3.g or a3[2] or a3["2"]) or 0
								local b = _tn(a3.b or a3[3] or a3["3"]) or 0
								return _cn(r, g, b)
							end
							if a3.__t == "Enum" then
								return aK.ResolveEnumPath(a3.v)
							end
							return a3
						end
						function aK.ShouldPersistFlag(a3, a4)
							if type(a3) ~= "string" then
								return _F
							end
							if type(a4) == "table" and a4[a3] then
								return _F
							end
							if a3:find("^_ZeroColor_") or a3:find("^_ZeroFav") then
								return _F
							end
							if a3:sub(1, 2) == "__" then
								return _F
							end
							return _T
						end
						function aK.FormatUptime(a3, a4)
							local a5 = _mx(0, _mf(_tn(a3) or 0))
							local a6 = _mf(a5 / 3600)
							local a7 = _mf((a5 % 3600) / 60)
							local a8 = a5 % 60
							if a4 then
								if a6 > 0 then
									return _sf("%dh %02dm", a6, a7)
								end
								if a7 > 0 then
									return _ts(a7) .. "m"
								end
								return _ts(a8) .. "s"
							end
							if a6 > 0 then
								return _sf("%dh %02dm", a6, a7)
							end
							if a7 > 0 then
								return _sf("%dm %02ds", a7, a8)
							end
							return _ts(a8) .. "s"
						end
						local a3 = {}
						local a4 = {}
						function a3.char(a5)
							return aM.safeGetCharacter(a5 or aN.LocalPlayer)
						end
						function a3.root(a5)
							local c = a3.char(a5)
							if not c then
								return nil
							end
							return aM.safeFindFirstChild(c, "HumanoidRootPart", _F) or c.PrimaryPart
						end
						function a3.hum(a5)
							local c = a3.char(a5)
							if not c then
								return nil
							end
							return aM.safeFindFirstChildOfClass(c, "Humanoid")
						end
						function a3.alive(a5)
							local c = a3.char(a5)
							local h = a3.hum(a5)
							local r = a3.root(a5)
							if not c or not h or not r then
								return _F
							end
							local ok, hp = _pc(function()
								return h.Health
							end)
							return ok and type(hp) == "number" and hp > 0
						end
						function a3.waitForChar(a5, a6)
							local a7 = os.clock() + _mc(_tn(a6) or 5, 0.1, 15)
							local a8 = 0
							while a8 < a2 do
								a8 += 1
								if a3.alive(a5) then
									return a3.char(a5), a3.root(a5), a3.hum(a5)
								end
								if os.clock() >= a7 then
									break
								end
								_tkw(0.05)
							end
							return a3.char(a5), a3.root(a5), a3.hum(a5)
						end
						function a3.pos(a5)
							local t = _tf(a5)
							if t == "Vector3" then
								return a5
							end
							if t == "CFrame" then
								return a5.Position
							end
							if t == "string" then
								local x, y, z = a5:match("([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)")
								if x and y and z then
									return _vn(_tn(x) or 0, _tn(y) or 0, _tn(z) or 0)
								end
								return nil
							end
							if t ~= "Instance" then
								return nil
							end
							local a6 = a5
							if a6:IsA("Player") then
								a6 = aM.safeGetCharacter(a6)
								if not a6 then
									return nil
								end
							end
							if a6:IsA("BasePart") then
								return a6.Position
							end
							if a6:IsA("Model") then
								local ok, a7 = _pc(a6.GetPivot, a6)
								if ok and _tf(a7) == "CFrame" then
									return a7.Position
								end
							end
							if a6:IsA("Attachment") then
								return a6.WorldPosition
							end
							local a7 = aM.safeFindFirstChildWhichIsA(a6, "BasePart", _T)
							return a7 and a7.Position or nil
						end
						function a3.find(a5, a6)
							local q = _ts(a5 or ""):lower()
							if q == "" then
								return {}
							end
							local a7 = _tf(a6) == "Instance" and a6 or workspace
							if not a7 or type(a7.GetDescendants) ~= "function" then
								return {}
							end
							local a8 = {}
							local ok, a9 = _pc(a7.GetDescendants, a7)
							if not ok or type(a9) ~= "table" then
								return a8
							end
							for _, a_ in _ip(a9) do
								local ba, nm = _pc(function()
									return a_.Name
								end)
								if ba and type(nm) == "string" and nm:lower():find(q, 1, _T) then
									_tin(a8, a_)
								end
							end
							return a8
						end
						function a3.nearest(a5, a6)
							local a7 = a3.root()
							if not a7 then
								return nil, nil
							end
							local a8 = type(a5) == "table" and a5 or a3.find(a5, workspace)
							local a9 = _tn(a6) or math.huge
							local a_ = nil
							local ba = a3.char()
							for _, bc in _ip(a8) do
								if _tf(bc) == "Instance" then
									if ba and (bc == ba or bc:IsDescendantOf(ba)) then
										continue
									end
									local h = aM.safeFindFirstChildOfClass(bc, "Humanoid")
									if h and h.Health <= 0 then
										continue
									end
									local p = a3.pos(bc)
									if p then
										local d = (p - a7.Position).Magnitude
										if d < a9 then
											a9 = d
											a_ = bc
										end
									end
								end
							end
							if a_ then
								return a_, a9
							end
							return nil, nil
						end
						function a3.tp(a5, a6)
							local a7 = a3.root()
							local a8 = a3.pos(a5)
							if not a7 or not a8 then
								return _F
							end
							local a9 = _tf(a6) == "Vector3" and a6 or _vn(0, 3, 0)
							local ok = _pc(function()
								local a_ = a7.CFrame.Rotation
								a7.CFrame = _cf(a8 + a9) * a_
								a7.AssemblyLinearVelocity = _V3.zero
							end)
							return ok
						end
						function a3.glide(a5, a6)
							local a7 = a3.root()
							local a8 = a3.pos(a5)
							if not a7 or not a8 then
								return _F
							end
							local a9 = _mc(_tn(a6) or 28, 4, 160)
							local a_ = a8 - a7.Position
							local ba = a_.Magnitude
							if ba < 0.25 then
								return _T
							end
							local bc = _mc(ba / a9, 0.04, 4)
							local bv = _iw("BodyVelocity")
							bv.Name = "ZeroGlideVel"
							bv.MaxForce = _vn(1e5, 1e5, 1e5)
							bv.Velocity = a_.Unit * a9
							bv.Parent = a7
							if aN.Debris then
								_pc(aN.Debris.AddItem, aN.Debris, bv, bc)
							else
								_tkd(bc, function()
									if bv and bv.Parent then
										bv:Destroy()
									end
								end)
							end
							return _T
						end
						function a3.click(a5)
							if _tf(a5) ~= "Instance" or type(aM.fireclickdetector) ~= "function" then
								return _F
							end
							local cd = a5:IsA("ClickDetector") and a5
								or aM.safeFindFirstChildWhichIsA(a5, "ClickDetector", _T)
							if not cd then
								return _F
							end
							local ok = _pc(aM.fireclickdetector, cd)
							return ok
						end
						function a3.prompt(a5)
							if _tf(a5) ~= "Instance" or type(aM.fireproximityprompt) ~= "function" then
								return _F
							end
							local pp = a5:IsA("ProximityPrompt") and a5
								or aM.safeFindFirstChildWhichIsA(a5, "ProximityPrompt", _T)
							if not pp then
								return _F
							end
							local ok = _pc(aM.fireproximityprompt, pp)
							return ok
						end
						function a3.touch(a5)
							local a6 = a3.root()
							if not a6 or _tf(a5) ~= "Instance" or type(aM.firetouchinterest) ~= "function" then
								return _F
							end
							local a7 = a5:IsA("BasePart") and a5 or aM.safeFindFirstChildWhichIsA(a5, "BasePart", _T)
							if not a7 then
								return _F
							end
							_pc(aM.firetouchinterest, a6, a7, 0)
							_tkw()
							_pc(aM.firetouchinterest, a6, a7, 1)
							return _T
						end
						function a3.tween(a5, a6, a7, a8, a9)
							if _tf(a5) ~= "Instance" or not aN.TweenService then
								return nil
							end
							local a_ =
								_tw(_tn(a7) or 0.16, a8 or Enum.EasingStyle.Quart, a9 or Enum.EasingDirection.Out)
							local ok, tw = _pc(aN.TweenService.Create, aN.TweenService, a5, a_, a6)
							if ok and tw then
								_tin(a4, tw)
								_pc(tw.Play, tw)
								return tw
							end
							return nil
						end
						function a3.cleanupTweens()
							for _, tw in _ip(a4) do
								_pc(tw.Cancel, tw)
							end
							table.clear(a4)
						end
						aK.Util = a3
						as.getCharacter = as.getCharacter or a3.char
						as.getRoot = as.getRoot or a3.root
						as.getHumanoid = as.getHumanoid or a3.hum
					end
					do
						local a0 = 50
						local a1 = {}
						local a2 = {
							libFolder = nil,
							eventsFolder = nil,
							globalModules = nil,
							uiEvent = nil,
							actionRemotes = {},
							byName = {},
							missingNotified = _F,
						}
						local a3 = {
							namecallInstalled = _F,
							namecallOld = nil,
							fsHookInstalled = _F,
							fsTarget = nil,
							fsOrig = nil,
							handlesBlocked = 0,
							lastDiscoveryAt = 0,
						}
						aH.Cache = a2
						aH.Log = a1
						aH.HookState = a3
						local function a4(a5, a6, a7)
							local a8 =
								{ t = os.clock(), src = _ts(a5 or "client"), action = _ts(a6 or "unknown"), detail = a7 }
							_tin(a1, a8)
							if #a1 > a0 then
								_trm(a1, 1)
							end
						end
						function aH.DiscoverRemotes(a5, a6)
							local a7 = os.clock()
							if
								not a5
								and (a7 - a3.lastDiscoveryAt) < 2
								and a2.eventsFolder
								and a2.eventsFolder.Parent
							then
								return a2
							end
							a3.lastDiscoveryAt = a7
							local a8 = aN.ReplicatedStorage
							if not a8 then
								if not a6 and not a2.missingNotified then
									a2.missingNotified = _T
									aT(
										"Remotes",
										"ReplicatedStorage unavailable in offline/mock environment",
										"Info",
										3
									)
								end
								return a2
							end
							local a9 = aM.safeFindFirstChild(a8, "Lib", _F)
							a2.libFolder = a9
							if a9 then
								a2.globalModules = aM.safeFindFirstChild(a9, "GlobalModules", _F)
								local a_ = aM.safeFindFirstChild(a9, "EventsPlayer", _F)
								a2.eventsFolder = a_
								if a_ then
									local ba = aM.safeFindFirstChild(a_, "uieVENT", _F)
									if not ba then
										ba = aM.safeFindFirstChildWhichIsA(a_, "RemoteEvent", _F)
									end
									a2.uiEvent = ba
								end
							else
								a2.globalModules = aM.safeFindFirstChild(a8, "GlobalModules", _T)
								a2.eventsFolder = aM.safeFindFirstChild(a8, "EventsPlayer", _T)
								if a2.eventsFolder then
									a2.uiEvent = aM.safeFindFirstChild(a2.eventsFolder, "uieVENT", _F)
										or aM.safeFindFirstChildWhichIsA(a2.eventsFolder, "RemoteEvent", _F)
								end
							end
							table.clear(a2.actionRemotes)
							table.clear(a2.byName)
							local a_ = a2.eventsFolder or a2.libFolder or a8
							if _tf(a_) == "Instance" and type(a_.GetDescendants) == "function" then
								local ok, ba = _pc(a_.GetDescendants, a_)
								if ok and type(ba) == "table" then
									for _, bc in _ip(ba) do
										if _tf(bc) == "Instance" then
											local bd = bc:IsA("RemoteEvent")
												or bc:IsA("RemoteFunction")
												or bc:IsA("UnreliableRemoteEvent")
											if bd then
												a2.byName[bc.Name] = bc
												if bc:IsA("RemoteEvent") then
													_tin(a2.actionRemotes, bc)
												end
											end
										end
									end
								end
							end
							if not a2.uiEvent and #a2.actionRemotes > 0 then
								a2.uiEvent = a2.actionRemotes[1]
							end
							if not a2.uiEvent and not a6 and not a2.missingNotified then
								a2.missingNotified = _T
								aT(
									"Remotes",
									"Live Highschool Hoops remotes not present yet; running offline-safe",
									"Info",
									3
								)
							end
							return a2
						end
						function aH.GetUIEvent()
							if a2.uiEvent and a2.uiEvent.Parent then
								return a2.uiEvent
							end
							aH.DiscoverRemotes(_T, _T)
							return a2.uiEvent
						end
						function aH.GetGlobalModule(a5)
							if not a2.globalModules or not a2.globalModules.Parent then
								aH.DiscoverRemotes(_T, _T)
							end
							local gm = a2.globalModules
							if not gm then
								return nil
							end
							local a6 = aM.safeFindFirstChild(gm, a5, _F)
							if a6 and a6:IsA("ModuleScript") then
								return a6
							end
							return nil
						end
						function aH.RequireGlobalModule(a5)
							local a6 = aH.GetGlobalModule(a5)
							if not a6 then
								return _F, nil
							end
							local ok, a7 = _pc(require, a6)
							if ok then
								return _T, a7
							end
							return _F, a7
						end
						function aH.FireAction(a5, a6, a7)
							local ev = a7 or aH.GetUIEvent()
							if _tf(ev) ~= "Instance" or not ev.Parent then
								a4("blocked_offline", a5, "no live remote")
								return _F, "missing_remote"
							end
							local a8 = {}
							if type(a6) == "table" then
								for k, v in _pr(a6) do
									a8[k] = v
								end
							end
							a8.Action = a5
							a4("FireAction", a5, a8)
							if a3.fsHookInstalled and type(a3.fsOrig) == "function" and ev == a3.fsTarget then
								local ok, a9 = _pc(a3.fsOrig, ev, a8)
								return ok, a9
							end
							local ok, a9 = _pc(ev.FireServer, ev, a8)
							return ok, a9
						end
						function aH.FireReach()
							return aH.FireAction("Reach")
						end
						function aH.FireBlockStart()
							return aH.FireAction("BlockStart")
						end
						function aH.FireBlockBall()
							return aH.FireAction("BlockBall")
						end
						function aH.FireIntercept()
							return aH.FireAction("Intercept")
						end
						function aH.FireUIEvent(...)
							local ev = aH.GetUIEvent()
							if _tf(ev) ~= "Instance" or not ev.Parent then
								return _F, "missing_remote"
							end
							local a5 = table.pack(...)
							local a6 = a5[1]
							local a7 = type(a6) == "table" and _ts(a6.Action or "uieVENT") or _ts(a6 or "uieVENT")
							a4("FireUIEvent", a7, a6)
							if a3.fsHookInstalled and type(a3.fsOrig) == "function" and ev == a3.fsTarget then
								local ok, a8 = _pc(a3.fsOrig, ev, table.unpack(a5, 1, a5.n))
								return ok, a8
							end
							local ok, a8 = _pc(ev.FireServer, ev, table.unpack(a5, 1, a5.n))
							return ok, a8
						end
						local function a5(a6)
							local a7 = aw.MaxDribbleAccuracy == _T or aw.BlockHandlesDrain == _T
							if not a7 then
								return _F
							end
							if type(a6) == "table" and _rg(a6, "Action") == "Handles" then
								return _T
							end
							return _F
						end
						function aH.InstallNamecallHook()
							if a3.namecallInstalled then
								return _T
							end
							if type(aM.hookmetamethod) ~= "function" or type(aM.getnamecallmethod) ~= "function" then
								return _F
							end
							local ok, a6 = _pc(function()
								local a7
								a7 = aM.hookmetamethod(
									game,
									"__namecall",
									aM.newcclosure(function(self, ...)
										local a8 = aM.getnamecallmethod()
										if S.Unloaded then
											return a7(self, ...)
										end
										if
											a8 == "Kick"
											and self == aN.LocalPlayer
											and (aw.AntiKick == _T or aR("AntiKick", _F) == _T)
										then
											aT("Anti Kick", "Blocked client-side Kick call", "Warning", 3)
											return nil
										end
										if
											a8 == "FireServer"
											and _tf(self) == "Instance"
											and self:IsA("RemoteEvent")
										then
											local a9 = a2.uiEvent
											if
												a9 == nil
												or self == a9
												or (a2.eventsFolder and self:IsDescendantOf(a2.eventsFolder))
											then
												local a_ = ...
												local ba = type(a_) == "table" and _ts(_rg(a_, "Action") or _tf(a_))
													or _tf(a_)
												a4("namecall", ba, a_)
												if a5(a_) then
													a3.handlesBlocked += 1
													return nil
												end
											end
										end
										return a7(self, ...)
									end)
								)
								a3.namecallOld = a7
								a3.namecallInstalled = _T
							end)
							if not ok then
								aT("Hooks", "Namecall hook skipped: " .. _ts(a6), "Info", 3)
								return _F
							end
							return _T
						end
						function aH.InstallFireServerHook()
							if a3.fsHookInstalled then
								return _T
							end
							if type(aM.hookfunction) ~= "function" then
								return _F
							end
							local a6 = aH.GetUIEvent()
							if _tf(a6) ~= "Instance" then
								return _F
							end
							local a7 = a6.FireServer
							if type(a7) ~= "function" then
								return _F
							end
							local ok, a8 = _pc(function()
								local a9
								a9 = aM.hookfunction(
									a7,
									aM.newcclosure(function(self, a_, ...)
										if not S.Unloaded and self == a6 then
											local ba = type(a_) == "table" and _ts(_rg(a_, "Action") or _tf(a_))
												or _tf(a_)
											a4("hookfunction", ba, a_)
											if a5(a_) then
												a3.handlesBlocked += 1
												return nil
											end
										end
										return a9(self, a_, ...)
									end)
								)
								a3.fsTarget = a7
								a3.fsOrig = a9
								a3.fsHookInstalled = _T
							end)
							if not ok then
								aT("Hooks", "FireServer hook skipped: " .. _ts(a8), "Info", 3)
								return _F
							end
							return _T
						end
						function aH.UninstallHooks()
							if
								a3.fsHookInstalled
								and type(aM.hookfunction) == "function"
								and type(a3.fsTarget) == "function"
								and type(a3.fsOrig) == "function"
							then
								_pc(aM.hookfunction, a3.fsTarget, a3.fsOrig)
							end
							a3.fsHookInstalled = _F
							a3.fsTarget = nil
							a3.fsOrig = nil
							if
								a3.namecallInstalled
								and type(aM.hookmetamethod) == "function"
								and type(a3.namecallOld) == "function"
							then
								_pc(aM.hookmetamethod, game, "__namecall", a3.namecallOld)
							end
							a3.namecallInstalled = _F
							a3.namecallOld = nil
						end
						function aH.GetRecentActionSummary(a6)
							local a7 = _mc(_tn(a6) or 8, 1, a0)
							local a8 = #a1
							if a8 == 0 then
								return "No remote actions logged yet"
							end
							local a9 = {}
							local a_ = _mx(1, a8 - a7 + 1)
							for i = a_, a8 do
								local ba = a1[i]
								_tin(a9, _sf("[%s] %s", ba.src, ba.action))
							end
							return _tcc(a9, " | ")
						end
					end
					do
						local a0 = "getu" .. "pvalue"
						local a1 = "setu" .. "pvalue"
						local a2 = "getinfo"
						local a3 = {}
						for _, sk in _ip(aB) do
							a3[sk] = _T
						end
						local a4 = { ["Turnover Prone"] = _T, ["Fatigue Penalty"] = _T, ["Cold Streak"] = _T }
						local a5 = {
							cooldownTable = nil,
							shotConfigTable = nil,
							settingsTable = nil,
							settingsOrig = {},
							settingsHooked = {},
							ballHookMode = "none",
							ballHooks = {},
							hasSkillHooked = _F,
							teamcheckHooked = _F,
							dunkModule = nil,
							dunkOrig = {},
							dunkHooked = _F,
							baseValuesTable = nil,
							baseValuesOrig = {},
							baseValuesHooked = _F,
							staminaCostOrig = nil,
							gameplayCallSites = 0,
							lastGcScanAt = 0,
							lastBVScanAt = 0,
						}
						aI.State = a5
						aI.HelpfulSkills = a3
						aI.BlockedSkills = a4
						local function a6(a7)
							if type(a7) ~= "table" then
								return _F
							end
							local a8 = type(table.isfrozen) == "function" and table.isfrozen(a7)
							if a8 and type(aM.setreadonly) == "function" then
								_pc(aM.setreadonly, a7, _F)
								return _T
							end
							return a8
						end
						local function a7(a8, a9, a_, ba, bc)
							if type(a8) ~= "table" then
								return _F, "not_table"
							end
							local bd = _rg(a8, a9)
							if type(bd) ~= "function" then
								return _F, "missing_fn"
							end
							if bc[a9] then
								return _T, "already_hooked"
							end
							local be = type(table.isfrozen) == "function" and table.isfrozen(a8)
							local bf = a_(bd)
							if be then
								if type(aM.hookfunction) == "function" then
									local ok, bg = _pc(aM.hookfunction, bd, aM.newcclosure(bf))
									if ok then
										ba[a9] = bg or bd
										bc[a9] = { mode = "hookfunction", target = bd, orig = bg or bd }
										return _T, "hookfunction"
									end
								end
								if type(aM.setreadonly) == "function" then
									local bg = _pc(aM.setreadonly, a8, _F)
									if bg then
										ba[a9] = bd
										a8[a9] = bf
										bc[a9] = { mode = "swap", target = a8, orig = bd }
										_pc(aM.setreadonly, a8, _T)
										return _T, "setreadonly_swap"
									end
								end
								return _F, "frozen_no_hookfunction"
							end
							ba[a9] = bd
							a8[a9] = bf
							bc[a9] = { mode = "swap", target = a8, orig = bd }
							return _T, "swap"
						end
						local function a8(a9, a_)
							if type(a_) ~= "table" then
								return
							end
							for ba, bc in _pr(a_) do
								if type(bc) == "table" then
									if
										bc.mode == "hookfunction"
										and type(aM.hookfunction) == "function"
										and type(bc.target) == "function"
										and type(bc.orig) == "function"
									then
										_pc(aM.hookfunction, bc.target, bc.orig)
									elseif
										bc.mode == "swap"
										and type(a9) == "table"
										and type(bc.orig) == "function"
									then
										local bd = type(table.isfrozen) == "function" and table.isfrozen(a9)
										if bd and type(aM.setreadonly) == "function" then
											_pc(aM.setreadonly, a9, _F)
										end
										_pc(function()
											a9[ba] = bc.orig
										end)
										if bd and type(aM.setreadonly) == "function" then
											_pc(aM.setreadonly, a9, _T)
										end
									end
								end
								a_[ba] = nil
							end
						end
						function aI.ScanGCTables(a9)
							local a_ = os.clock()
							if not a9 and (a_ - a5.lastGcScanAt) < 4 then
								return a5.cooldownTable, a5.shotConfigTable
							end
							a5.lastGcScanAt = a_
							if type(aM.getgc) ~= "function" then
								return a5.cooldownTable, a5.shotConfigTable
							end
							local ok, ba = _pc(aM.getgc, _T)
							if not ok or type(ba) ~= "table" then
								return a5.cooldownTable, a5.shotConfigTable
							end
							local bc = 0
							local bd = 15000
							for _, be in _ip(ba) do
								bc += 1
								if bc > bd then
									break
								end
								if type(be) == "table" then
									if
										_rg(be, "DribbleCooldown") ~= nil
										and _rg(be, "CrossOverCooldown") ~= nil
										and _rg(be, "PumpfakeCooldown") ~= nil
									then
										a5.cooldownTable = be
									end
									if
										_rg(be, "ShotType") ~= nil
										and (_rg(be, "ShotName") ~= nil or _rg(be, "SuperFast") ~= nil)
									then
										a5.shotConfigTable = be
									end
								end
							end
							return a5.cooldownTable, a5.shotConfigTable
						end
						function aI.CleanStaleBodyVelocities(fn)
							if type(fn) ~= "function" or type(debug) ~= "table" then
								return 0
							end
							local a9 = _rg(debug, a2)
							local a_ = _rg(debug, a0)
							local ba = _rg(debug, a1)
							if type(a9) ~= "function" or type(a_) ~= "function" or type(ba) ~= "function" then
								return 0
							end
							local bc, bd = _pc(a9, fn)
							if not bc or type(bd) ~= "table" then
								return 0
							end
							local be = _tn(bd.nups) or 0
							local bf = 0
							for bg = 1, _mn(be, 64) do
								local bh, bi = _pc(a_, fn, bg)
								if bh and _tf(bi) == "Instance" and bi:IsA("BodyVelocity") and bi.Parent == nil then
									local bj = _pc(ba, fn, bg, nil)
									if bj then
										bf += 1
									end
								end
							end
							return bf
						end
						function aI.GetWorldBallsFallback()
							local a9 = {}
							local a_ = aM.safeFindFirstChild(workspace, "Balls", _F)
							if a_ and type(a_.GetChildren) == "function" then
								local ok, ba = _pc(a_.GetChildren, a_)
								if ok and type(ba) == "table" then
									for _, bc in _ip(ba) do
										if _tf(bc) == "Instance" then
											local bd = bc:IsA("BasePart") and bc
												or aM.safeFindFirstChildWhichIsA(bc, "BasePart", _F)
											if bd then
												_tin(a9, bd)
											end
										end
									end
								end
							end
							if #a9 == 0 and type(as.getAllBalls) == "function" then
								local ok, ba = _pc(as.getAllBalls)
								if ok and type(ba) == "table" then
									return ba
								end
							end
							return a9
						end
						function aI.GetOOBPartsFallback()
							local a9 = {}
							if _tf(workspace) == "Instance" and type(workspace.GetDescendants) == "function" then
								local ok, a_ = _pc(workspace.GetDescendants, workspace)
								if ok and type(a_) == "table" then
									for _, ba in _ip(a_) do
										if _tf(ba) == "Instance" and ba:IsA("BasePart") then
											local nm = ba.Name:lower()
											if nm:find("oob") or nm:find("outofbounds") or nm:find("boundary") then
												_tin(a9, ba)
											end
										end
									end
								end
							end
							return a9
						end
						function aI.InstallSettingsHooks()
							local a9, a_ = aH.RequireGlobalModule("Settings")
							if not a9 or type(a_) ~= "table" then
								return _F
							end
							a5.settingsTable = a_
							local ba = type(table.isfrozen) == "function" and table.isfrozen(a_)
							a5.ballHookMode = ba and "hookfunction" or "swap"
							if aw.HookSettingsSkills ~= _F then
								local bc = a7(a_, "HasSkill", function(bd)
									return function(be, bf, ...)
										local bg = aw.MaxSkills == _T or aR("MaxSkills", _F) == _T
										local bh = aw.AntiAnkleBreak == _T or aw.AntiPush == _T
										if (bg or bh) and _tf(be) == "Instance" and be:IsA("Model") then
											local bi = aM.safeGetCharacter(aN.LocalPlayer)
											if bi and be == bi then
												if bh and a4[bf] then
													return nil, 1
												end
												if bg and a3[bf] then
													return bf, 5
												end
											elseif bg and a4[bf] then
												return nil, 1
											end
										end
										return bd(be, bf, ...)
									end
								end, a5.settingsOrig, a5.settingsHooked)
								a5.hasSkillHooked = bc
							end
							a7(a_, "Teamcheck", function(bc)
								return function(bd, be, ...)
									if aw.Teamcheck == _F then
										return _F
									end
									return bc(bd, be, ...)
								end
							end, a5.settingsOrig, a5.settingsHooked)
							a5.teamcheckHooked = a5.settingsHooked.Teamcheck ~= nil
							local bc = { "GetAllBalls", "GetActiveBalls", "GetAlleyBalls", "GetAlleyOrReboundBalls" }
							for _, bd in _ip(bc) do
								local be, bf = a7(a_, bd, function(bg)
									return function(...)
										local bh, bi = _pc(bg, ...)
										if bh and type(bi) == "table" and #bi > 0 then
											return bi
										end
										return aI.GetWorldBallsFallback()
									end
								end, a5.settingsOrig, a5.ballHooks)
								if be then
									a5.ballHookMode = bf
								end
							end
							a7(a_, "GetOobParts", function(bd)
								return function(...)
									if aw.AntiOOB == _T then
										return {}
									end
									local be, bf = _pc(bd, ...)
									if be and type(bf) == "table" then
										return bf
									end
									return aI.GetOOBPartsFallback()
								end
							end, a5.settingsOrig, a5.ballHooks)
							return _T
						end
						function aI.FindNearestHoopModel(a9)
							local a_ = nil
							local ba = math.huge
							if _tf(workspace) ~= "Instance" or _tf(a9) ~= "Vector3" then
								return nil, ba
							end
							local ok, bc = _pc(workspace.GetDescendants, workspace)
							if not ok or type(bc) ~= "table" then
								return nil, ba
							end
							for _, bd in _ip(bc) do
								if _tf(bd) == "Instance" and bd:IsA("Model") then
									local nm = bd.Name:lower()
									if nm:find("hoop") or nm:find("rim") or nm:find("goal") then
										local be = bd.PrimaryPart or aM.safeFindFirstChildWhichIsA(bd, "BasePart", _T)
										if be then
											local d = (be.Position - a9).Magnitude
											if d < ba then
												ba = d
												a_ = bd
											end
										end
									end
								end
							end
							if not a_ and type(as.findNearestHoop) == "function" then
								local bd, be, d = _pc(as.findNearestHoop, a9)
								if bd and _tf(be) == "Instance" then
									local bf = be:FindFirstAncestorOfClass("Model")
									if bf and bf.PrimaryPart then
										return bf, d
									end
								end
							end
							return a_, ba
						end
						function aI.InstallDunkHooks()
							local a9 = { "Dunking", "Dunk", "Gameplay", "Settings", "Actions" }
							for _, a_ in _ip(a9) do
								local ba, bc = aH.RequireGlobalModule(a_)
								if
									ba
									and type(bc) == "table"
									and type(_rg(bc, "CanPlayerPutbackDunk")) == "function"
								then
									a5.dunkModule = bc
									local bd = a7(bc, "CanPlayerPutbackDunk", function(be)
										return function(bf, bg, ...)
											local bh = aw.DunkAnywhere == _T or aR("DunkAnywhere", _F) == _T
											if not bh then
												return be(bf, bg, ...)
											end
											local bi = aM.safeGetCharacter(bf)
											local bj = bi
												and (
													bi.PrimaryPart or aM.safeFindFirstChild(bi, "HumanoidRootPart", _F)
												)
											if bi and bj and type(bg) == "table" then
												local bk = bg.CurrentHoop
												if
													_tf(bk) ~= "Instance"
													or not bk:IsA("Model")
													or not bk.PrimaryPart
												then
													local bl = aI.FindNearestHoopModel(bj.Position)
													if bl then
														bg.CurrentHoop = bl
														bk = bl
													end
												end
												if _tf(bk) == "Instance" and bk:IsA("Model") and bk.PrimaryPart then
													bg.CloseDunk = _F
													bg.DunkType = "Long"
													bg.ForceNoDunk = _F
													return _T
												end
												return _F
											end
											return be(bf, bg, ...)
										end
									end, a5.dunkOrig, a5.dunkOrig)
									a5.dunkHooked = bd
									return bd
								end
							end
							return _F
						end
						function aI.SyncBaseValuesModule(a9)
							local a_ = os.clock()
							if not a9 and (a_ - a5.lastBVScanAt) < 1.0 then
								return _F
							end
							a5.lastBVScanAt = a_
							if aw.SyncBaseValues == _F then
								return _F
							end
							local ba, bc = aH.RequireGlobalModule("BaseValues")
							if ba and type(bc) == "table" then
								a5.baseValuesTable = bc
								a6(bc)
								if type(bc.StaminaCost) == "table" then
									a6(bc.StaminaCost)
									if a5.staminaCostOrig == nil and type(bc.StaminaCost.Sprint) == "number" then
										a5.staminaCostOrig = {
											Sprint = bc.StaminaCost.Sprint,
											Dribble = bc.StaminaCost.Dribble,
											Jump = bc.StaminaCost.Jump,
										}
									end
									if aw.InfStamina then
										if type(bc.StaminaCost.Sprint) == "number" then
											bc.StaminaCost.Sprint = 0
										end
										if type(bc.StaminaCost.Dribble) == "number" then
											bc.StaminaCost.Dribble = 0
										end
										if type(bc.StaminaCost.Jump) == "number" then
											bc.StaminaCost.Jump = 0
										end
									elseif a5.staminaCostOrig then
										for k, v in _pr(a5.staminaCostOrig) do
											if v ~= nil then
												bc.StaminaCost[k] = v
											end
										end
									end
								end
								local bd = aw.GameplaySpeedMods == _T
								local be = {
									DribbleSpeed = bd and (_tn(aw.DribbleSpeed) or 15.8) or nil,
									MoveShotSpeed = bd and (_tn(aw.MovingShotSpeed) or 7.5) or nil,
									DriftSpeed = bd and (_tn(aw.DriftSpeed) or 4.1) or nil,
								}
								for bf, bg in _pr(be) do
									if type(_rg(bc, bf)) == "number" then
										if bg ~= nil then
											if a5.baseValuesOrig[bf] == nil then
												a5.baseValuesOrig[bf] = _rg(bc, bf)
											end
											bc[bf] = bg
										elseif a5.baseValuesOrig[bf] ~= nil then
											bc[bf] = a5.baseValuesOrig[bf]
											a5.baseValuesOrig[bf] = nil
										end
									end
								end
								a5.baseValuesHooked = _T
							end
							local bd = aI.ScanGCTables(_F)
							if type(bd) == "table" and aw.FastDribbles then
								_pc(function()
									if _rg(bd, "DribbleCooldown") ~= nil then
										bd.DribbleCooldown = 0
									end
									if _rg(bd, "CrossOverCooldown") ~= nil then
										bd.CrossOverCooldown = 0
									end
									if _rg(bd, "PumpfakeCooldown") ~= nil then
										bd.PumpfakeCooldown = 0
									end
								end)
							end
							return _T
						end
						function aI.GetBaseValuesVelForce()
							local a9 = a5.baseValuesTable
							if not a9 then
								local a_, ba = aH.RequireGlobalModule("BaseValues")
								if a_ and type(ba) == "table" then
									a9 = ba
									a5.baseValuesTable = ba
								end
							end
							if type(a9) == "table" then
								local vf = _tn(_rg(a9, "VelForce"))
								if vf and vf > 0 then
									return vf
								end
							end
							return 35000
						end
						function aI.InstallAll()
							aH.DiscoverRemotes(_T, _T)
							aH.InstallNamecallHook()
							aH.InstallFireServerHook()
							aI.InstallSettingsHooks()
							aI.InstallDunkHooks()
							aI.SyncBaseValuesModule(_T)
						end
						function aI.UninstallAll()
							if a5.settingsTable then
								a8(a5.settingsTable, a5.settingsHooked)
								a8(a5.settingsTable, a5.ballHooks)
							end
							a5.hasSkillHooked = _F
							a5.teamcheckHooked = _F
							if a5.dunkModule and a5.dunkHooked then
								a8(
									a5.dunkModule,
									{
										CanPlayerPutbackDunk = a5.dunkOrig.CanPlayerPutbackDunk
												and { mode = "swap", orig = a5.dunkOrig.CanPlayerPutbackDunk }
											or nil,
									}
								)
							end
							a5.dunkHooked = _F
							if type(a5.baseValuesTable) == "table" then
								for k, a9 in _pr(a5.baseValuesOrig) do
									_pc(function()
										a5.baseValuesTable[k] = a9
									end)
								end
								table.clear(a5.baseValuesOrig)
								if type(a5.baseValuesTable.StaminaCost) == "table" and a5.staminaCostOrig then
									for k, a9 in _pr(a5.staminaCostOrig) do
										_pc(function()
											a5.baseValuesTable.StaminaCost[k] = a9
										end)
									end
								end
							end
							a5.baseValuesHooked = _F
						end
					end
					do
						local a0 = 120
						local a1 = 48
						local a2 = {
							cachedMeterGui = nil,
							cachedGameplayMod = nil,
							lastGameplayLookup = 0,
							lastPingMs = 45,
							lastPingAt = 0,
							activeShot = nil,
							learnedCurves = {},
							calibration = { active = _F, t0 = 0, v0 = 0, lastDeltaMs = 0, lastVerdict = "Idle" },
							lastReleaseAt = 0,
							shotsReleased = 0,
							shotsLearned = 0,
						}
						aJ.State = a2
						aJ.LearnedCurves = a2.learnedCurves
						local function a3(a4, a5)
							if aw[a4] ~= nil then
								return aw[a4]
							end
							return aR(a4, a5)
						end
						function aJ.GetShotMeter()
							if a2.cachedMeterGui and a2.cachedMeterGui.Parent then
								return a2.cachedMeterGui
							end
							local lp = aN.LocalPlayer
							if not lp then
								return nil
							end
							local a4 = aM.safeFindFirstChild(lp, "PlayerGui", _F)
							if not a4 then
								return nil
							end
							local a5 = aM.safeFindFirstChild(a4, "ShotMeter", _T)
							a2.cachedMeterGui = a5
							return a5
						end
						function aJ.GetGameplayModule()
							if a2.cachedGameplayMod then
								return a2.cachedGameplayMod
							end
							local a4 = os.clock()
							if (a4 - a2.lastGameplayLookup) < 3 then
								return nil
							end
							a2.lastGameplayLookup = a4
							local ok, a5 = aH.RequireGlobalModule("Gameplay")
							if ok and type(a5) == "table" then
								a2.cachedGameplayMod = a5
								return a5
							end
							return nil
						end
						function aJ.GetPingMs()
							local a4 = os.clock()
							if (a4 - a2.lastPingAt) < 0.35 then
								return a2.lastPingMs
							end
							a2.lastPingAt = a4
							local a5 = aN.Stats
							if _tf(a5) == "Instance" then
								local a6, a7 = _pc(function()
									if type(a5.GetTotalMemoryUsageMb) == "function" then
										return a5:GetTotalMemoryUsageMb()
									end
									return nil
								end)
								local _ = a6 and a7
								local a8, a9 = _pc(function()
									local a_ = aM.safeFindFirstChild(a5, "Network", _F)
									local ba = a_ and aM.safeFindFirstChild(a_, "ServerStatsItem", _F)
									local bc = ba and aM.safeFindFirstChild(ba, "Data Ping", _F)
									if bc and type(bc.GetValue) == "function" then
										return bc:GetValue()
									end
									return nil
								end)
								if a8 and type(a9) == "number" and a9 > 0 and a9 < 1000 then
									a2.lastPingMs = a9
									return a9
								end
							end
							local lp = aN.LocalPlayer
							if lp then
								local a6 = aM.safeGetAttribute(lp, "Ping")
								if a6 ~= nil then
									local a7 = _tn(_ts(a6):match("[%d%.]+"))
									if a7 and a7 > 0 and a7 < 1000 then
										a2.lastPingMs = a7
										return a7
									end
								end
								local a7, a8 = _pc(lp.GetNetworkPing, lp)
								if a7 and type(a8) == "number" and a8 > 0 and a8 < 1 then
									local ms = a8 * 2000
									a2.lastPingMs = ms
									return ms
								end
							end
							return a2.lastPingMs
						end
						function aJ.DetectShotContext()
							local a4 = aM.safeGetCharacter(aN.LocalPlayer)
							local a5 = _F
							local a6 = "stand"
							local a7 = "Default"
							local a8 = _F
							local a9 = 0
							if a4 then
								a5 = aM.safeGetAttribute(a4, "IsDunking") == _T
									or aM.safeGetAttribute(a4, "PutBackDunk") == _T
								local a_ = aM.safeGetAttribute(a4, "ActiveShot") == _T
								local ba = aM.safeGetAttribute(a4, "ShotType")
								local bc = aM.safeGetAttribute(a4, "ShotName")
								if type(ba) == "string" and ba ~= "" then
									a6 = ba
								end
								if type(bc) == "string" and bc ~= "" then
									a7 = bc
								end
								local bd = aM.safeGetAttribute(a4, "Meter")
								local be = aM.safeGetAttribute(a4, "MeterActive") == _T
								if type(bd) == "number" and bd > 0 then
									a9 = bd
									a8 = be or a_ or a5
								end
							end
							local _, a_ = aI.ScanGCTables(_F)
							if type(a_) == "table" then
								if _rg(a_, "SuperFast") == _T then
									a6 = "SuperFast"
								elseif type(_rg(a_, "ShotType")) == "string" and a_.ShotType ~= "" then
									a6 = a_.ShotType
								end
								if type(_rg(a_, "ShotName")) == "string" and a_.ShotName ~= "" then
									a7 = a_.ShotName
								end
							end
							if a9 <= 0 then
								local ba = aJ.GetShotMeter()
								if ba then
									local bc = _T
									if ba:IsA("GuiObject") then
										bc = ba.Visible
									end
									if bc then
										local bd = aM.safeFindFirstChild(ba, "Fill", _T)
											or aM.safeFindFirstChild(ba, "Bar", _T)
										if bd and bd:IsA("GuiObject") then
											local be = _mx(bd.Size.Y.Scale, bd.Size.X.Scale)
											if be > 0.01 then
												a9 = be
												a8 = _T
											end
										end
									end
								end
							end
							if a5 and a6 == "stand" then
								a6 = "dunk"
							end
							return {
								active = a8 and a9 > 0,
								meter = a9,
								isDunk = a5,
								shotType = a6,
								shotName = a7,
								profileKey = _slw(a6) .. ":" .. _ts(a7),
							}
						end
						function aJ.EvaluateCurve(a4, a5)
							if type(a4) ~= "table" or type(a4.pts) ~= "table" then
								return nil
							end
							local a6 = a4.pts
							local n = #a6
							if n == 0 or a5 < a6[1][1] then
								return nil
							end
							for i = 2, n do
								local a7 = a6[i - 1]
								local a8 = a6[i]
								if a5 <= a8[1] then
									local a9 = a8[1] - a7[1]
									if a9 == 0 then
										return a8[2]
									end
									return a7[2] + (a8[2] - a7[2]) * ((a5 - a7[1]) / a9)
								end
							end
							return nil
						end
						function aJ.ComputeTailError(a4, a5, a6)
							local a7 = _mn(#a5, a6 or 3)
							if a7 == 0 then
								return nil
							end
							local a8 = _mx(1, #a5 - a7 + 1)
							local a9 = 0
							local a_ = 0
							for i = a8, #a5 do
								local pt = a5[i]
								local ba = aJ.EvaluateCurve(a4, pt[1])
								if ba ~= nil then
									a9 += _ma(ba - pt[2])
									a_ += 1
								end
							end
							if a_ == 0 then
								return nil
							end
							return a9 / a_
						end
						function aJ.MatchBestProfile(a4, a5, a6)
							local n = #a4
							if n < 3 then
								return nil, _F
							end
							local a7 = _slw(a5 or "stand") .. ":"
							local a8 = nil
							local a9 = math.huge
							local a_ = nil
							local ba = math.huge
							for bc, bd in _pr(a2.learnedCurves) do
								local be = aJ.ComputeTailError(bd, a4, 3)
								if be ~= nil then
									if bc:sub(1, #a7) == a7 then
										if be < a9 then
											a9 = be
											a8 = bc
										end
									else
										local bf = bd.dunk == _T or bc:sub(1, 4) == "dunk"
										if bf == (a6 == _T) then
											if be < ba then
												ba = be
												a_ = bc
											end
										end
									end
								end
							end
							if a8 and a9 <= 0.06 then
								return a8, _F
							end
							if a_ and ba <= 0.045 then
								return a_, _T
							end
							return nil, _F
						end
						function aJ.PredictGreenElapsed(a4, a5)
							local a6 = _mc(_tn(aw.LearnedReleaseFraction) or 0.86, 0.55, 0.99)
							local a7 = _tn(a3("TargetReleasePct", nil))
							if a7 and a7 >= 55 and a7 <= 99 then
								a6 = a7 / 100
							end
							if type(a5) == "number" and a5 > 0.05 and #a4 >= 2 then
								local a8 = a4[1][1]
								local a9 = a4[#a4][1]
								local a_ = a4[#a4][2]
								local ba = (a_ - a4[1][2]) / _mx(a9 - a8, 0.02)
								if ba > 0.05 then
									local bc = _mx(0, a6 - a_)
									return a9 + (bc / ba)
								end
								return a5 * (a6 / 0.9)
							end
							if #a4 >= 3 then
								local a8 = _mx(a4[#a4][1] - a4[1][1], 0.05)
								local dv = a4[#a4][2] - a4[1][2]
								if dv > 0.04 then
									local a9 = dv / a8
									local a_ = _mx(0, a6 - a4[#a4][2])
									return a4[#a4][1] + (a_ / a9)
								end
							end
							return nil
						end
						function aJ.RecordShotProfile(a4, a5, a6, a7)
							if type(a4) ~= "string" or type(a5) ~= "table" or #a5 < 3 then
								return
							end
							local a8 = 0
							for _ in _pr(a2.learnedCurves) do
								a8 += 1
							end
							if a8 >= a1 and not a2.learnedCurves[a4] then
								local a9 = nil
								local a_ = math.huge
								for k, v in _pr(a2.learnedCurves) do
									if (v.updatedAt or 0) < a_ then
										a_ = v.updatedAt or 0
										a9 = k
									end
								end
								if a9 then
									a2.learnedCurves[a9] = nil
								end
							end
							local a9 = {}
							for i = 1, _mn(#a5, a0) do
								a9[i] = { a5[i][1], a5[i][2] }
							end
							a2.learnedCurves[a4] = {
								pts = a9,
								dunk = a6 == _T,
								duration = a9[#a9][1],
								releaseFraction = a7,
								updatedAt = os.clock(),
							}
							a2.shotsLearned += 1
						end
						function aJ.ResetShotLearning()
							table.clear(a2.learnedCurves)
							a2.activeShot = nil
							a2.calibration.active = _F
							a2.calibration.lastDeltaMs = 0
							a2.calibration.lastVerdict = "Reset"
							aw.LearnedReleaseFraction = 0.86
							aT("Shot Learning", "Learning reset", "Info", 3)
						end
						function aJ.SetCalibrationState(a4, a5, a6)
							if a4 == 1 then
								a2.calibration.active = _T
								a2.calibration.t0 = _tn(a5) or os.clock()
								a2.calibration.v0 = _tn(a6) or 0
							elseif a4 == 2 then
								a2.calibration.active = _F
								a2.calibration.t0 = 0
								a2.calibration.v0 = 0
							elseif a4 == 3 then
								return a2.calibration.v0
							end
							return nil
						end
					end
					do
						local a0 = 240
						local a1 = 2000
						local a2 = {
							gui = nil,
							frame = nil,
							titleLbl = nil,
							detailLbl = nil,
							highlight = nil,
							lastTarget = nil,
							lastHudText = "",
						}
						local a3 = { scheduled = _F, token = 0, lastAimAt = 0 }
						local function a4()
							local a5 = _ts(aR("DunkKeySelect", "E"))
							if a5 == "Space" then
								return Enum.KeyCode.Space
							end
							if a5 == "MouseButton1" then
								return nil
							end
							return Enum.KeyCode.E
						end
						function aJ.TriggerInputRelease()
							local a5 = aJ.GetGameplayModule()
							local a6 = _F
							if type(a5) == "table" and type(_rg(a5, "InputRelease")) == "function" then
								local ok = _pc(a5.InputRelease, a5)
								a6 = ok
							end
							if not a6 then
								local a7 = aN.VirtualInputManager
								if a7 then
									local a8 = a4()
									if a8 then
										_pc(a7.SendKeyEvent, a7, _F, a8, _F, game)
									end
									_pc(a7.SendMouseButtonEvent, a7, 0, 0, 0, _F, game, 1)
								end
								aH.FireUIEvent({ Action = "ReleaseShot", At = os.clock() })
							end
							local st = aJ.State
							st.lastReleaseAt = os.clock()
							st.shotsReleased += 1
						end
						function aJ.SchedulePrecisionRelease(a5, a6)
							local st = aJ.State
							if a3.scheduled then
								return
							end
							a3.scheduled = _T
							a3.token += 1
							local a7 = a3.token
							_tks(function()
								local a8 = 0
								local a9 = aN.RunService
								while a8 < a0 do
									a8 += 1
									if S.Unloaded or a3.token ~= a7 then
										a3.scheduled = _F
										return
									end
									if a6 and a6.released then
										a3.scheduled = _F
										return
									end
									local a_ = a5 - os.clock()
									if a_ <= 0.006 then
										break
									end
									if a9 and a9.Heartbeat then
										local ba = _pc(function()
											a9.Heartbeat:Wait()
										end)
										if not ba then
											_tkw(0.016)
										end
									else
										_tkw(0.016)
									end
								end
								local a_ = 0
								while a_ < a1 do
									a_ += 1
									if S.Unloaded or a3.token ~= a7 then
										a3.scheduled = _F
										return
									end
									if os.clock() >= a5 then
										break
									end
									if a_ % 250 == 0 then
										_tkw()
									end
								end
								if not S.Unloaded and a3.token == a7 and (not a6 or not a6.released) then
									if a6 then
										a6.released = _T
									end
									aJ.TriggerInputRelease()
									if a6 and type(a6.pts) == "table" and #a6.pts >= 3 then
										local ba = a6.lastMeter or aw.LearnedReleaseFraction or 0.86
										aJ.RecordShotProfile(a6.profileKey, a6.pts, a6.isDunk, ba)
									end
								end
								st.calibration.lastVerdict = "Released"
								a3.scheduled = _F
							end)
						end
						function aJ.ComputeTargetReleaseThreshold()
							local a5 = _tn(aw.LearnedReleaseFraction) or 0.86
							local a6 = _tn(aR("TargetReleasePct", nil))
							if a6 and a6 >= 55 and a6 <= 99 then
								a5 = a6 / 100
							end
							local a7 = _tn(aw.TimingOffsetMs) or 0
							local a8 = 0
							if aw.PingCompEnabled == _T or aR("PingCompEnabled", _F) == _T then
								local a9 = aJ.GetPingMs()
								local a_ = _tn(aR("PingCompScale", 65)) or 65
								a8 = (a9 * (a_ / 100)) / 1000
							end
							local a9 = _mc(a5 - (a7 / 1000) - a8, 0.50, 0.99)
							return a9
						end
						function aJ.StepSmartAutoGreen()
							local a5 = aw.AutoGreen == _T or aR("AutoGreen", _F) == _T
							local st = aJ.State
							if not a5 then
								st.activeShot = nil
								return
							end
							local a6 = aJ.DetectShotContext()
							if not a6.active then
								if st.activeShot and not st.activeShot.released and #st.activeShot.pts >= 3 then
									local a7 = st.activeShot.lastMeter or aw.LearnedReleaseFraction or 0.86
									aJ.RecordShotProfile(
										st.activeShot.profileKey,
										st.activeShot.pts,
										st.activeShot.isDunk,
										a7
									)
								end
								st.activeShot = nil
								return
							end
							local a7 = os.clock()
							local a8 = st.activeShot
							if not a8 or a8.profileKey ~= a6.profileKey or (a7 - a8.startedAt) > 4.0 then
								a8 = {
									profileKey = a6.profileKey,
									shotType = a6.shotType,
									isDunk = a6.isDunk,
									startedAt = a7,
									pts = {},
									released = _F,
									lastMeter = a6.meter,
									relAt = nil,
								}
								st.activeShot = a8
								aJ.SetCalibrationState(1, a7, a6.meter)
							end
							if a8.released then
								return
							end
							local a9 = a7 - a8.startedAt
							a8.lastMeter = a6.meter
							if #a8.pts < 120 then
								_tin(a8.pts, { a9, a6.meter })
							end
							local a_ = _ts(aR("AutoGreenMode", "Hybrid"))
							local ba = aJ.ComputeTargetReleaseThreshold()
							if a_ == "Smart Curve" or a_ == "Hybrid" then
								local bc = aJ.MatchBestProfile(a8.pts, a8.shotType, a8.isDunk)
								local bd = bc and st.learnedCurves[bc] and st.learnedCurves[bc].duration or nil
								local be = aJ.PredictGreenElapsed(a8.pts, bd)
								if be and be > a9 and (be - a9) <= 0.14 then
									local bf = (aw.PingCompEnabled == _T)
											and (aJ.GetPingMs() * ((_tn(aR("PingCompScale", 65)) or 65) / 100))
										or 0
									local bg = _tn(aw.TimingOffsetMs) or 0
									local bh = a8.startedAt + be - ((bg + bf) / 1000)
									if (bh - a7) <= 0.085 then
										a8.relAt = bh
										aJ.SchedulePrecisionRelease(bh, a8)
										return
									end
								end
							end
							if a6.meter >= ba then
								a8.released = _T
								local bc = _mf((a6.meter - ba) * 1000)
								st.calibration.lastDeltaMs = bc
								st.calibration.lastVerdict = _ma(bc) <= 25 and "Green" or (bc < 0 and "Early" or "Late")
								aJ.TriggerInputRelease()
								aJ.RecordShotProfile(a8.profileKey, a8.pts, a8.isDunk, a6.meter)
							end
						end
						function aJ.StepAimAssist(dt)
							if aw.AutoAimHoop ~= _T and aR("AutoAimHoop", _F) ~= _T then
								return
							end
							local st = aJ.State
							if not st.activeShot then
								return
							end
							local a5 = aK.Util.root()
							if not a5 then
								return
							end
							local a6 = aI.FindNearestHoopModel(a5.Position)
							local a7 = a6 and a6.PrimaryPart and a6.PrimaryPart.Position or nil
							if not a7 and type(as.findNearestHoop) == "function" then
								local ok, a8 = _pc(as.findNearestHoop, a5.Position)
								if ok and _tf(a8) == "Instance" then
									a7 = a8.Position
								end
							end
							if not a7 then
								return
							end
							local a8 = _vn(a7.X, a5.Position.Y, a7.Z)
							if (a8 - a5.Position).Magnitude < 0.5 then
								return
							end
							local a9 = _mc(_tn(aR("AimHoopSmooth", 0.45)) or 0.45, 0.05, 1.0)
							local a_ = _mc(a9 * _mx((dt or 0.016) * 60, 0.2), 0.05, 1.0)
							_pc(function()
								local ba = _CF.lookAt(a5.Position, a8)
								a5.CFrame = a5.CFrame:Lerp(ba, a_)
							end)
						end
						local function a5()
							if a2.gui and a2.gui.Parent then
								_pc(a2.gui.Destroy, a2.gui)
							end
							if a2.highlight and a2.highlight.Parent then
								_pc(a2.highlight.Destroy, a2.highlight)
							end
							a2.gui = nil
							a2.frame = nil
							a2.titleLbl = nil
							a2.detailLbl = nil
							a2.highlight = nil
							a2.lastTarget = nil
							a2.lastHudText = ""
						end
						local function a6()
							if a2.gui and a2.gui.Parent then
								return a2.gui
							end
							local a7 = aM.resolveGuiParent()
							if not a7 then
								return nil
							end
							local ok, a8 = _pc(function()
								local sg = _iw("ScreenGui")
								sg.Name = "ZeroHoopsShotFeedback"
								sg.IgnoreGuiInset = _T
								sg.ResetOnSpawn = _F
								sg.Parent = a7
								local a9 = _iw("Frame")
								a9.AnchorPoint = _v2(0.5, 0)
								a9.Position = _un(0.5, 0, 0.19, 0)
								a9.Size = _uo(290, 44)
								a9.BackgroundColor3 = _cr(16, 18, 24)
								a9.BackgroundTransparency = 0.2
								a9.BorderSizePixel = 0
								a9.Parent = sg
								local a_ = _iw("UICorner")
								a_.CornerRadius = UDim.new(0, 6)
								a_.Parent = a9
								local ba = _iw("TextLabel")
								ba.Size = _un(1, -12, 0, 20)
								ba.Position = _uo(6, 4)
								ba.BackgroundTransparency = 1
								ba.Font = Enum.Font.GothamBold
								ba.TextSize = 13
								ba.TextColor3 = _cr(110, 245, 165)
								ba.Text = "SHOT ENGINE READY"
								ba.Parent = a9
								local bc = _iw("TextLabel")
								bc.Size = _un(1, -12, 0, 16)
								bc.Position = _uo(6, 24)
								bc.BackgroundTransparency = 1
								bc.Font = Enum.Font.Gotham
								bc.TextSize = 11
								bc.TextColor3 = _cr(205, 210, 225)
								bc.Text = "Ping: -- ms | Learned: 0"
								bc.Parent = a9
								a2.gui = sg
								a2.frame = a9
								a2.titleLbl = ba
								a2.detailLbl = bc
								return sg
							end)
							if ok then
								return a8
							end
							return nil
						end
						function aJ.UpdateShotFeedbackHud()
							local a7 = aw.ShotFeedbackHud == _T or aR("ShotFeedbackHud", _F) == _T
							if not a7 or S.Unloaded then
								a5()
								return
							end
							local a8 = a6()
							if not a8 or not a2.titleLbl or not a2.detailLbl then
								return
							end
							local st = aJ.State
							local a9 = _mf(aJ.GetPingMs() + 0.5)
							local a_ = _mf(aJ.ComputeTargetReleaseThreshold() * 100 + 0.5)
							local ba = st.calibration.lastVerdict or "Idle"
							local bc = _sf("%s | Window: %d%% | Shots: %d", ba:upper(), a_, st.shotsReleased)
							local bd = _sf(
								"Ping: %d ms | Offset: %d ms | Curves: %d",
								a9,
								_tn(aw.TimingOffsetMs) or 0,
								st.shotsLearned
							)
							if bd ~= a2.lastHudText then
								a2.lastHudText = bd
								_pc(function()
									a2.titleLbl.Text = bc
									a2.detailLbl.Text = bd
								end)
							end
						end
						aJ.DestroyHud = a5
					end
					do
						local a0 = 180
						local a1 = { active = _F, token = 0, lastDunkAt = 0, glideLastAt = 0 }
						local a2 = _sm({}, { __mode = "k" })
						local function a3()
							a1.active = _F
							a1.token += 1
						end
						function aJ.StartInstantDunkTravel(a4)
							if a1.active or _tf(a4) ~= "Vector3" then
								return _F
							end
							local a5 = aK.Util.root()
							if not a5 then
								return _F
							end
							local a6 = a5.Position
							local a7 = a4 - a6
							if a7.Magnitude < 2 then
								return _F
							end
							a1.active = _T
							a1.token += 1
							local a8 = a1.token
							local a9 = a4 - a7.Unit * 2.5 + _vn(0, 1.5, 0)
							local a_ = _mc(a7.Magnitude / 95, 0.08, 0.35)
							local ba = os.clock()
							_tks(function()
								local bc = 0
								local bd = aN.RunService
								while bc < a0 do
									bc += 1
									if S.Unloaded or a1.token ~= a8 then
										break
									end
									local be = aK.Util.root()
									if not be or not be.Parent then
										break
									end
									local bf = _mn((os.clock() - ba) / a_, 1)
									_pc(function()
										local bg = be.CFrame.Rotation
										be.CFrame = _cf(a6:Lerp(a9, bf)) * bg
										be.AssemblyLinearVelocity = _V3.zero
										be.AssemblyAngularVelocity = _V3.zero
									end)
									if bf >= 1 then
										break
									end
									if bd and bd.Heartbeat then
										local bg = _pc(function()
											bd.Heartbeat:Wait()
										end)
										if not bg then
											_tkw(0.016)
										end
									else
										_tkw(0.016)
									end
								end
								if a1.token == a8 then
									a1.active = _F
								end
							end)
							return _T
						end
						function aJ.StepDunkTravel()
							if aw.InstantDunkTravel ~= _T and aR("InstantDunkTravel", _F) ~= _T then
								return
							end
							local a4 = aM.safeGetCharacter(aN.LocalPlayer)
							local a5 = aK.Util.root()
							if not a4 or not a5 then
								return
							end
							local a6 = aM.safeGetAttribute(a4, "IsDunking") == _T
								or aM.safeGetAttribute(a4, "PutBackDunk") == _T
							if not a6 then
								return
							end
							local a7 = os.clock()
							if (a7 - a1.lastDunkAt) < 0.6 then
								return
							end
							a1.lastDunkAt = a7
							local a8 = aI.FindNearestHoopModel(a5.Position)
							local a9 = a8 and a8.PrimaryPart and a8.PrimaryPart.Position or nil
							if not a9 and type(as.findNearestHoop) == "function" then
								local ok, a_ = _pc(as.findNearestHoop, a5.Position)
								if ok and _tf(a_) == "Instance" then
									a9 = a_.Position
								end
							end
							if a9 then
								aJ.StartInstantDunkTravel(a9)
							end
						end
						local function a4(a5)
							if S.Unloaded or _tf(a5) ~= "Instance" then
								return
							end
							local nm = a5.Name
							if a5:IsA("BodyVelocity") or a5:IsA("BodyGyro") then
								local a6 = aw.AntiPush == _T and (nm == "Push" or nm == "Stagger" or nm == "Knockback")
								local a7 = aw.AntiAnkleBreak == _T and (
										nm == "AnkleBreak"
										or nm == "Fall"
										or nm == "Trip"
									)
								if a6 or a7 then
									task.defer(function()
										if a5 and a5.Parent and not S.Unloaded then
											_pc(a5.Destroy, a5)
										end
									end)
								end
							elseif a5:IsA("AlignPosition") and aw.InstantDunkTravel == _T then
								task.defer(function()
									if a5 and a5.Parent and not S.Unloaded then
										_pc(function()
											a5.Responsiveness = _mx(a5.Responsiveness, 200)
											a5.MaxVelocity = _mx(a5.MaxVelocity, 180)
										end)
									end
								end)
							elseif a5:IsA("Tool") and not a2[a5] then
								a2[a5] = _T
								local a6, a7 = _pc(function()
									return a5.Activated
								end)
								if a6 and a7 and type(a7.Connect) == "function" then
									aW(
										"ToolActivated_" .. _ts(a5.Name),
										a7:Connect(function()
											if S.Unloaded then
												return
											end
											if aw.FastDribbles then
												local c = aM.safeGetCharacter(aN.LocalPlayer)
												if c then
													aM.safeSetAttribute(c, "DribbleCooldown", 0)
													aM.safeSetAttribute(c, "CrossOverCooldown", 0)
												end
											end
										end)
									)
								end
							end
						end
						local function a5(a6)
							if _tf(a6) ~= "Instance" then
								return
							end
							local a7 = aM.safeFindFirstChildOfClass(a6, "Humanoid")
							if a7 then
								local a8, a9 = _pc(function()
									return a7.StateChanged
								end)
								if a8 and a9 and type(a9.Connect) == "function" then
									aW(
										"HumStateChanged",
										a9:Connect(function(_, a_)
											if S.Unloaded then
												return
											end
											if
												aw.AntiAnkleBreak == _T
												and (
													a_ == Enum.HumanoidStateType.FallingDown
													or a_ == Enum.HumanoidStateType.Ragdoll
													or a_ == Enum.HumanoidStateType.PlatformStanding
												)
											then
												_pc(function()
													a7:ChangeState(Enum.HumanoidStateType.Running)
													a7.PlatformStand = _F
													a7.Sit = _F
												end)
											end
										end)
									)
								end
							end
							local a8, a9 = _pc(function()
								return a6.DescendantAdded
							end)
							if a8 and a9 and type(a9.Connect) == "function" then
								aW("CharDescAdded", a9:Connect(a4))
							end
						end
						function aI.BindRuntimeListeners()
							local lp = aN.LocalPlayer
							if lp then
								local a6, a7 = _pc(function()
									return lp.CharacterAdded
								end)
								if a6 and a7 and type(a7.Connect) == "function" then
									aW(
										"LocalCharAdded",
										a7:Connect(function(a8)
											if S.Unloaded then
												return
											end
											aJ.State.cachedMeterGui = nil
											a3()
											a5(a8)
											aI.SyncBaseValuesModule(_T)
										end)
									)
								end
								local a8, a9 = _pc(function()
									return lp.Chatted
								end)
								if a8 and a9 and type(a9.Connect) == "function" then
									aW(
										"LocalChatted",
										a9:Connect(function(a_)
											if S.Unloaded or type(a_) ~= "string" then
												return
											end
											if a_:lower() == "/resetlearn" then
												aJ.ResetShotLearning()
											end
										end)
									)
								end
								local a_ = aM.safeGetCharacter(lp)
								if a_ then
									a5(a_)
								end
							end
							local a6 = aN.UserInputService
							if a6 and a6.InputBegan and type(a6.InputBegan.Connect) == "function" then
								aW(
									"GlideInputExt",
									a6.InputBegan:Connect(function(a7, a8)
										if a8 or S.Unloaded then
											return
										end
										if type(a6.GetFocusedTextBox) == "function" and a6:GetFocusedTextBox() then
											return
										end
										if aw.DribbleGlide ~= _T then
											return
										end
										local kc = a7.KeyCode
										if kc == Enum.KeyCode.Z or kc == Enum.KeyCode.X or kc == Enum.KeyCode.C then
											local a9 = os.clock()
											local a_ = _tn(aw.GlideDelayMs) or 60
											if (a9 - a1.glideLastAt) * 1000 < a_ then
												return
											end
											a1.glideLastAt = a9
											local ba = aK.Util.root()
											local bc = aK.Util.hum()
											if ba and bc then
												local bd = bc.MoveDirection
												local be = bd.Magnitude > 0.1 and bd.Unit or ba.CFrame.LookVector
												local bf = _mc(_tn(aw.GlideSpeed) or 24, 6, 80)
												local bg = _mc(_tn(aw.GlideDistance) or 8, 2, 24)
												local bv = _iw("BodyVelocity")
												bv.Name = "ZeroDribbleGlide"
												local vf = aI.GetBaseValuesVelForce()
												bv.MaxForce = _vn(vf, 0, vf)
												bv.Velocity = _vn(be.X * bf, 0, be.Z * bf)
												bv.Parent = ba
												if aN.Debris then
													_pc(aN.Debris.AddItem, aN.Debris, bv, _mc(bg / bf, 0.05, 0.6))
												else
													_tkd(0.22, function()
														if bv and bv.Parent then
															bv:Destroy()
														end
													end)
												end
											end
										end
									end)
								)
							end
						end
						function aI.StepCharacterProtections()
							local a6 = aM.safeGetCharacter(aN.LocalPlayer)
							if not a6 then
								return
							end
							if aw.InfStamina == _T then
								local a7 = aM.safeGetAttribute(a6, "MaxStamina") or 100
								if aM.safeGetAttribute(a6, "Stamina") ~= a7 then
									aM.safeSetAttribute(a6, "Stamina", a7)
								end
								if aM.safeGetAttribute(a6, "Tired") ~= _F then
									aM.safeSetAttribute(a6, "Tired", _F)
								end
							end
							if aw.AntiPush == _T then
								if aM.safeGetAttribute(a6, "Pushed") == _T then
									aM.safeSetAttribute(a6, "Pushed", _F)
								end
								if aM.safeGetAttribute(a6, "Staggered") == _T then
									aM.safeSetAttribute(a6, "Staggered", _F)
								end
							end
							if aw.AntiAnkleBreak == _T then
								if aM.safeGetAttribute(a6, "AnkleBroken") == _T then
									aM.safeSetAttribute(a6, "AnkleBroken", _F)
								end
								local a7 = aK.Util.hum()
								if a7 then
									_pc(function()
										if a7.PlatformStand then
											a7.PlatformStand = _F
										end
										if a7.Sit then
											a7.Sit = _F
										end
									end)
								end
							end
							if aw.BallMagnet == _T or aw.FastDribbles == _T then
								if aM.safeGetAttribute(a6, "BallCooldown") == _T then
									aM.safeSetAttribute(a6, "BallCooldown", _F)
								end
							end
							if aw.AntiClamp == _T then
								if aM.safeGetAttribute(a6, "Clamped") == _T then
									aM.safeSetAttribute(a6, "Clamped", _F)
								end
							end
						end
						aJ.CancelDunkTravel = a3
					end
					do
						local a0 = {}
						local a1 = "KatalystHub/" .. aA .. "/rejoin_spot.json"
						local a2 = { hooks = nil, compat = nil }
						local a3 = {}
						aK.ServerBrowser = a3
						function a3.FetchServers(a4)
							local a5 = aN.HttpService
							if not a5 then
								return {}, {}
							end
							local a6 = a4 == "Asc" and "Asc" or "Desc"
							local a7 = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								_tn(game.PlaceId) or 13876564679,
								a6
							)
							local ok, a8 = _pc(game.HttpGet, game, a7)
							if not ok or type(a8) ~= "string" then
								return {}, {}
							end
							local a9, a_ = _pc(a5.JSONDecode, a5, a8)
							if not a9 or type(a_) ~= "table" or type(a_.data) ~= "table" then
								return {}, {}
							end
							table.clear(a0)
							local ba = {}
							local bc = {}
							local bd = 0
							for _, be in _ip(a_.data) do
								if
									type(be) == "table"
									and be.id ~= game.JobId
									and be.playing
									and be.maxPlayers
									and be.playing < be.maxPlayers
								then
									bd += 1
									local bf = be.ping and (_ts(be.ping) .. " ms") or ""
									local bg = _sf("#%d  %d/%d players  %s", bd, be.playing, be.maxPlayers, bf)
									_tin(ba, bg)
									_tin(bc, be)
									a0[bg] = be.id
								end
							end
							if #ba == 0 then
								ba[1] = "No other servers"
							end
							return ba, bc
						end
						function a3.JoinById(a4)
							local a5 = _ts(a4 or ""):match("^%s*(.-)%s*$")
							if a5 == "" then
								aT("Server Browser", "Paste a valid server link or JobId first", "Warning", 3)
								return _F
							end
							local a6 = a5:match("gameInstanceId=([%w%-]+)")
								or a5:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
								or a5
							local a7 = aN.TeleportService
							if not a7 then
								aT("Server Browser", "TeleportService unavailable", "Error", 3)
								return _F
							end
							local ok, a8 = _pc(a7.TeleportToPlaceInstance, a7, game.PlaceId, a6, aN.LocalPlayer)
							if not ok then
								aT("Server Browser", "Teleport failed: " .. _ts(a8), "Error", 4)
								return _F
							end
							return _T
						end
						function a3.SaveCurrentSpot()
							local a4 = aK.Util.root()
							local a5 = aN.HttpService
							if not a4 or not a5 then
								return _F
							end
							local a6, a7 = _pc(
								a5.JSONEncode,
								a5,
								{ place = game.PlaceId, at = os.time(), cf = { a4.CFrame:GetComponents() } }
							)
							if a6 and type(a7) == "string" then
								return aM.writeFileSafe(a1, a7)
							end
							return _F
						end
						function a3.RestoreSavedSpot()
							local a4 = aM.readFileSafe(a1)
							local a5 = aN.HttpService
							if not a4 or not a5 then
								return _F
							end
							local a6, a7 = _pc(a5.JSONDecode, a5, a4)
							if not a6 or type(a7) ~= "table" or type(a7.cf) ~= "table" or #a7.cf < 12 then
								return _F
							end
							if (os.time() - (_tn(a7.at) or 0)) > 600 then
								aM.deleteFileSafe(a1)
								return _F
							end
							local a8 = aK.Util.root()
							if a8 then
								_pc(function()
									a8.CFrame = _cf(table.unpack(a7.cf, 1, 12))
								end)
								aM.deleteFileSafe(a1)
								return _T
							end
							return _F
						end
						function a3.RejoinSameSpot()
							a3.SaveCurrentSpot()
							local a4 = aN.TeleportService
							if not a4 then
								aT("Rejoin", "TeleportService unavailable", "Error", 3)
								return _F
							end
							local ok, a5 = _pc(a4.TeleportToPlaceInstance, a4, game.PlaceId, game.JobId, aN.LocalPlayer)
							if not ok then
								aT("Rejoin", "Rejoin failed: " .. _ts(a5), "Error", 4)
								return _F
							end
							return _T
						end
						function aK.UpdateStatusLabels()
							if a2.hooks and type(a2.hooks.SetText) == "function" then
								local a4 = 0
								for _ in _pr(aH.Cache.byName) do
									a4 += 1
								end
								local a5 = _mf(aJ.GetPingMs() + 0.5)
								local a6 = _sf(
									"Remotes: %d | Namecall: %s | Settings: %s | Blocked: %d | Ping: %dms",
									a4,
									aH.HookState.namecallInstalled and "ON" or "OFF",
									aI.State.hasSkillHooked and "ON" or "OFF",
									aH.HookState.handlesBlocked,
									a5
								)
								_pc(a2.hooks.SetText, a2.hooks, a6)
							end
						end
						if type(aC) == "table" and type(aC.AddGroupbox) == "function" then
							local a4 = aC:AddGroupbox("Shot Timing & Curve Learning", "target")
							if a4 then
								if aU("AutoGreenMode") then
									a4:AddDropdown("AutoGreenMode", {
										Text = "Auto Green Mode",
										Description = "Smart Curve learns your release arc; Hybrid falls back to meter threshold",
										Values = { "Hybrid", "Smart Curve", "Meter Threshold" },
										Default = "Hybrid",
										Callback = function(a5)
											aw.AutoGreenMode = a5
										end,
									})
								end
								if aU("PingCompEnabled") then
									a4:AddToggle("PingCompEnabled", {
										Text = "Ping Compensation",
										Description = "Automatically shifts release window earlier for network latency",
										Default = _T,
										Callback = function(a5)
											aw.PingCompEnabled = a5
										end,
									})
								end
								if aU("PingCompScale") then
									a4:AddSlider("PingCompScale", {
										Text = "Ping Scale (%)",
										Default = 65,
										Min = 0,
										Max = 150,
										Rounding = 0,
										Suffix = "%",
										Callback = function(a5)
											aw.PingCompScale = _tn(a5) or 65
										end,
									})
								end
								if aU("TargetReleasePct") then
									a4:AddSlider("TargetReleasePct", {
										Text = "Base Release Window (%)",
										Default = 86,
										Min = 55,
										Max = 99,
										Rounding = 0,
										Suffix = "%",
										Callback = function(a5)
											local a6 = _mc(_tn(a5) or 86, 55, 99)
											aw.TargetReleasePct = a6
											aw.LearnedReleaseFraction = a6 / 100
										end,
									})
								end
								if aU("ShotFeedbackHud") then
									a4:AddToggle("ShotFeedbackHud", {
										Text = "Shot Feedback HUD",
										Description = "Displays ping, learned curves, and release verdict",
										Default = _F,
										Callback = function(a5)
											aw.ShotFeedbackHud = a5
											aJ.UpdateShotFeedbackHud()
										end,
									})
								end
								if aU("AutoAimHoop") then
									a4:AddToggle("AutoAimHoop", {
										Text = "Auto Face Hoop on Shot",
										Description = "Smoothly aligns your facing direction toward the nearest rim while shooting",
										Default = _F,
										Callback = function(a5)
											aw.AutoAimHoop = a5
										end,
									})
								end
								if aU("AimHoopSmooth") then
									a4:AddSlider("AimHoopSmooth", {
										Text = "Hoop Aim Smoothing",
										Default = 0.45,
										Min = 0.1,
										Max = 1.0,
										Decimals = 2,
										Callback = function(a5)
											aw.AimHoopSmooth = _tn(a5) or 0.45
										end,
									})
								end
								if aU("DunkKeySelect") then
									a4:AddDropdown("DunkKeySelect", {
										Text = "Dunk / Shoot Key",
										Description = "Input key released when Auto Green triggers",
										Values = { "E", "Space", "MouseButton1" },
										Default = "E",
										Callback = function(a5)
											aw.DunkKeySelect = a5
										end,
									})
								end
								a4:AddButton({
									Text = "Calibrate Shot Timing",
									Description = "Measures ping and aligns Base Release Window for current server",
									Callback = function()
										local a5 = aJ.GetPingMs()
										local a6 = _mc(_mf((0.88 - (a5 * 0.00035)) * 100 + 0.5), 72, 95)
										aw.LearnedReleaseFraction = a6 / 100
										local a7 = at and at.Options and at.Options.TargetReleasePct
										if a7 then
											aV(a7, a6, _F)
										end
										aT(
											"Calibration",
											_sf("Ping %.0fms -> Release Window %d%%", a5, a6),
											"Success",
											4
										)
									end,
								})
							end
							local a5 = aC:AddGroupbox("Hooks & Remotes Diagnostics", "cpu")
							if a5 then
								if aU("BlockHandlesDrain") then
									a5:AddToggle("BlockHandlesDrain", {
										Text = "Block Handles Accuracy Drain",
										Description = "Drops outgoing Handles stamina/accuracy drain packets via remote hooks",
										Default = _F,
										Callback = function(a6)
											aw.BlockHandlesDrain = a6
											if a6 then
												aH.InstallNamecallHook()
												aH.InstallFireServerHook()
											end
										end,
									})
								end
								if aU("HookSettingsSkills") then
									a5:AddToggle("HookSettingsSkills", {
										Text = "Hook Settings HasSkill",
										Description = "Hooks GlobalModules.Settings.HasSkill for badge boost & debuff suppression",
										Default = _T,
										Callback = function(a6)
											aw.HookSettingsSkills = a6
											if a6 then
												aI.InstallSettingsHooks()
											end
										end,
									})
								end
								if aU("HookPutbackDunk") then
									a5:AddToggle("HookPutbackDunk", {
										Text = "Hook DunkAnywhere Putback",
										Description = "Patches CanPlayerPutbackDunk to force Long dunk eligibility",
										Default = _T,
										Callback = function(a6)
											aw.HookPutbackDunk = a6
											if a6 then
												aI.InstallDunkHooks()
											end
										end,
									})
								end
								if aU("SyncBaseValues") then
									a5:AddToggle("SyncBaseValues", {
										Text = "Sync Global BaseValues",
										Description = "Syncs speed and stamina values directly on GlobalModules.BaseValues",
										Default = _T,
										Callback = function(a6)
											aw.SyncBaseValues = a6
											if a6 then
												aI.SyncBaseValuesModule(_T)
											end
										end,
									})
								end
								a5:AddButton({
									Text = "Reinstall Game Hooks",
									Description = "Rescans ReplicatedStorage.Lib remotes, GlobalModules, and GC tables",
									Callback = function()
										aI.InstallAll()
										aK.UpdateStatusLabels()
										aT("Hooks", "Rescanned remotes & GlobalModules hooks", "Success", 3)
									end,
								})
								a5:AddButton({
									Text = "View Recent Remote Actions",
									Description = "Shows the most recent intercepted remote actions",
									Callback = function()
										aT("Remote Log", aH.GetRecentActionSummary(6), "Info", 5)
									end,
								})
								a2.hooks = a5:AddLabel("Remotes: scanning...")
							end
						end
						if type(aG) == "table" and type(aG.AddGroupbox) == "function" then
							if aU("ServerPick") then
								local a4 = aG:AddGroupbox("Server Browser", "list")
								if a4 then
									local a5 = a4:AddDropdown("ServerPick", {
										Text = "Servers",
										Description = "Other servers of this game",
										Values = { "Press Refresh" },
										Default = nil,
										Multi = _F,
										Callback = function(a6)
											aw.SelectedServerLabel = a6
										end,
									})
									a4:AddButton({
										Text = "Refresh Servers",
										Description = "Lists the servers with room",
										Callback = function()
											local a6 = aw.HopMode == "Smallest" and "Asc" or "Desc"
											local a7 = a3.FetchServers(a6)
											if a5 and type(a5.SetValues) == "function" then
												a5:SetValues(a7)
												if a7[1] then
													aV(a5, a7[1], _T)
												end
											end
											aT("Server Browser", _sf("Found %d server entries", #a7), "Info", 3)
										end,
									})
									a4:AddButton({
										Text = "Join Selected Server",
										Description = "Joins the server picked in the dropdown",
										Callback = function()
											local a6 = aR("ServerPick", aw.SelectedServerLabel)
											local a7 = a6 and a0[a6] or nil
											if not a7 then
												aT("Server Browser", "Pick a server first", "Warning", 3)
												return
											end
											a3.JoinById(a7)
										end,
									})
									a4:AddButton({
										Text = "Copy Server Link",
										Description = "A link straight into this server",
										Callback = function()
											local a6 = _sf(
												"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
												_tn(game.PlaceId) or 13876564679,
												_ts(game.JobId)
											)
											if aM.copyClipboardSafe(a6) then
												aT("Server Link", "Copied to your clipboard", "Success", 3)
											else
												aT("Server Link", a6, "Info", 5)
											end
										end,
									})
									if aU("ServerLink") then
										a4:AddInput("ServerLink", {
											Text = "Join By Link",
											Description = "Paste a server link or JobId",
											Default = "",
											Placeholder = "server link",
											Callback = function(a6)
												aw.ServerLink = a6
											end,
										})
									end
									a4:AddButton({
										Text = "Join Link",
										Description = "Joins the server you pasted",
										Callback = function()
											a3.JoinById(aR("ServerLink", aw.ServerLink))
										end,
									})
									a4:AddButton({
										Text = "Rejoin Same Spot",
										Description = "Saves your CFrame and rejoins this server",
										Callback = function()
											a3.RejoinSameSpot()
										end,
									})
								end
							end
							if aU("CompatAuditMarker") then
								local a4 = aG:AddGroupbox("Compatibility & Diagnostics", "list-checks")
								if a4 then
									a4:AddToggle("CompatAuditMarker", {
										Text = "Auto Refresh Hook Status",
										Description = "Keeps live remote and hook telemetry updated",
										Default = _T,
										Callback = function(a5)
											aw.CompatAuditMarker = a5
										end,
									})
									local a5 = a4:AddLabel("Executor: checking...")
									a2.compat = a5
									a4:AddButton({
										Text = "Run Executor Compatibility Audit",
										Description = "Checks executor API coverage for hooks, files, and clipboard",
										Callback = function()
											local a6 = aK.RunCompatibilityAudit()
											local a7 = _sf(
												"%s: %d/%d APIs (%d%%)",
												a6.executor,
												a6.supported,
												a6.total,
												a6.percent
											)
											if a5 and type(a5.SetText) == "function" then
												_pc(a5.SetText, a5, a7)
											end
											aT("Compatibility", a7, a6.allSupported and "Success" or "Info", 4)
										end,
									})
									local a6 = aK.RunCompatibilityAudit()
									if a5 and type(a5.SetText) == "function" then
										_pc(
											a5.SetText,
											a5,
											_sf(
												"%s: %d/%d APIs (%d%%)",
												a6.executor,
												a6.supported,
												a6.total,
												a6.percent
											)
										)
									end
								end
							end
						end
					end
					do
						local a0 = 0
						aX("HighschoolHoops:ProtectionsAndHooks", function()
							if S.Unloaded then
								return
							end
							aI.StepCharacterProtections()
							aJ.StepDunkTravel()
							aI.SyncBaseValuesModule(_F)
							local a1 = os.clock()
							if (a1 - a0) >= 1.5 then
								a0 = a1
								if aw.CompatAuditMarker ~= _F then
									aK.UpdateStatusLabels()
								end
							end
						end)
						aY("HighschoolHoops_SmartShootingAndHud", function(dt)
							if S.Unloaded then
								return
							end
							aJ.StepSmartAutoGreen()
							aJ.StepAimAssist(dt)
							aJ.UpdateShotFeedbackHud()
						end)
						aZ(function()
							aJ.CancelDunkTravel()
							aJ.DestroyHud()
							aK.Util.cleanupTweens()
							aH.UninstallHooks()
							aI.UninstallAll()
							for _, a1 in _ip(aO) do
								if
									_tf(a1) == "RBXScriptConnection"
									or (type(a1) == "table" and type(a1.Disconnect) == "function")
								then
									_pc(a1.Disconnect, a1)
								end
							end
							table.clear(aO)
						end)
						aQ("HighschoolHoops_Init", function()
							aI.InstallAll()
							aI.BindRuntimeListeners()
							aK.ServerBrowser.RestoreSavedSpot()
							aK.UpdateStatusLabels()
						end)
					end
				end
			end)()
			if type(ar) == "function" then
				ar(aq)
			end
		end
		do
			local ar = (function()
				return function(as)
					if type(as) ~= "table" then
						return
					end
					local at = as.Library
					local au = as.Tabs or {}
					local S = as.S or {}
					local av = as.State or S.State or {}
					local aw = as.safeCall
					local ax = as.getFlag
					local ay = as.clearConnection
					local az = as.Players
					local aA = as.ReplicatedStorage
					local aB = as.RunService
					local aC = as.UserInputService
					local aD = as.VirtualInputManager
					local aE = as.HttpService
					local aF = as.CoreGui
					local aG = as.LocalPlayer
					local aH = nil
					local aI = nil
					local aJ = nil
					local aK = nil
					_pc(function()
						aH = game:GetService("TweenService")
					end)
					_pc(function()
						aI = game:GetService("Debris")
					end)
					_pc(function()
						aJ = game:GetService("CollectionService")
					end)
					_pc(function()
						aK = game:GetService("Stats")
					end)
					as.GameplayExt = as.GameplayExt or {}
					local aL = as.GameplayExt
					aL.State = aL.State or {}
					aL.Runtime = aL.Runtime or {}
					aL.Helpers = aL.Helpers or {}
					aL.Remotes = aL.Remotes or {}
					aL.Court = aL.Court or {}
					aL.Hooks = aL.Hooks or {}
					aL.Dribble = aL.Dribble or {}
					aL.Guard = aL.Guard or {}
					aL.Defense = aL.Defense or {}
					aL.Ball = aL.Ball or {}
					aL.Body = aL.Body or {}
					aL.Sync = aL.Sync or {}
					aL.UI = aL.UI or {}
					do
						local aM = aL.Helpers
						local RT = aL.Runtime
						RT.NotifiedKeys = RT.NotifiedKeys or {}
						RT.SetValueGuard = RT.SetValueGuard or {}
						RT.Conns = RT.Conns or {}
						RT.CharConns = RT.CharConns or {}
						RT.BoundControls = RT.BoundControls or {}
						function aM.resolveGlobal(aN)
							if type(aN) ~= "string" then
								return nil
							end
							local aO = _rg(_G, aN)
							if aO ~= nil then
								return aO
							end
							local aP = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(aP) == "function" then
								local ok, aQ = _pc(aP)
								if ok and type(aQ) == "table" then
									local aR = _rg(aQ, aN)
									if aR ~= nil then
										return aR
									end
								end
							end
							return nil
						end
						function aM.notify(aN, aO, aP, aQ)
							local aR = _ts(aN or "Highschool Hoops")
							local aS = _ts(aO or "")
							local aT = _tn(aP) or 3
							local aU = _ts(aQ or "Info")
							if type(as.notify) == "function" then
								local ok = _pc(as.notify, aR .. ": " .. aS, aT)
								if ok then
									return
								end
							end
							if at and type(at.Notify) == "function" then
								_pc(function()
									at:Notify({ Title = aR, Description = aS, Type = aU, Time = aT })
								end)
							end
						end
						function aM.notifyOnce(aN, aO, aP, aQ, aR)
							local k = _ts(aN or aO or "default")
							if RT.NotifiedKeys[k] then
								return _F
							end
							RT.NotifiedKeys[k] = _T
							aM.notify(aO, aP, aQ, aR)
							return _T
						end
						function aM.safeExec(aN, fn, ...)
							if type(fn) ~= "function" then
								return _F, nil
							end
							if type(aw) == "function" then
								return aw(aN, fn, ...)
							end
							local ok, aO = _pc(fn, ...)
							if not ok then
								aM.notifyOnce(
									"err_" .. _ts(aN),
									"Gameplay Module",
									_ts(aN) .. ": " .. _ts(aO),
									4,
									"Error"
								)
							end
							return ok, aO
						end
						function aM.safeFindFirstChild(aN, aO, aP)
							if aN == nil or type(aO) ~= "string" then
								return nil
							end
							local fn = nil
							_pc(function()
								fn = aN.FindFirstChild
							end)
							if type(fn) ~= "function" then
								return nil
							end
							local ok, aQ = _pc(fn, aN, aO, aP == _T)
							if ok then
								return aQ
							end
							return nil
						end
						function aM.safeFindFirstChildOfClass(aN, aO)
							if aN == nil or type(aO) ~= "string" then
								return nil
							end
							local fn = nil
							_pc(function()
								fn = aN.FindFirstChildOfClass
							end)
							if type(fn) ~= "function" then
								return nil
							end
							local ok, aP = _pc(fn, aN, aO)
							if ok then
								return aP
							end
							return nil
						end
						function aM.safeFindFirstChildWhichIsA(aN, aO)
							if aN == nil or type(aO) ~= "string" then
								return nil
							end
							local fn = nil
							_pc(function()
								fn = aN.FindFirstChildWhichIsA
							end)
							if type(fn) ~= "function" then
								return aM.safeFindFirstChildOfClass(aN, aO)
							end
							local ok, aP = _pc(fn, aN, aO)
							if ok then
								return aP
							end
							return nil
						end
						function aM.safeIsA(aN, aO)
							if aN == nil or type(aO) ~= "string" then
								return _F
							end
							local fn = nil
							_pc(function()
								fn = aN.IsA
							end)
							if type(fn) ~= "function" then
								return _F
							end
							local ok, aP = _pc(fn, aN, aO)
							return ok and aP == _T
						end
						function aM.safeGetAttribute(aN, aO)
							if aN == nil or type(aO) ~= "string" then
								return nil
							end
							local fn = nil
							_pc(function()
								fn = aN.GetAttribute
							end)
							if type(fn) ~= "function" then
								return nil
							end
							local ok, aP = _pc(fn, aN, aO)
							if ok then
								return aP
							end
							return nil
						end
						function aM.safeSetAttribute(aN, aO, aP)
							if aN == nil or type(aO) ~= "string" then
								return _F
							end
							local fn = nil
							_pc(function()
								fn = aN.SetAttribute
							end)
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, aN, aO, aP)
							return ok
						end
						function aM.safeGetAttributes(aN)
							if aN == nil then
								return {}
							end
							local fn = nil
							_pc(function()
								fn = aN.GetAttributes
							end)
							if type(fn) ~= "function" then
								return {}
							end
							local ok, aO = _pc(fn, aN)
							if ok and type(aO) == "table" then
								return aO
							end
							return {}
						end
						function aM.safeGetLinearVelocity(aN)
							if aN == nil then
								return _vn(0, 0, 0)
							end
							local ok, aO = _pc(function()
								return aN.AssemblyLinearVelocity
							end)
							if ok and _tf(aO) == "Vector3" then
								return aO
							end
							local aP, aQ = _pc(function()
								return aN.Velocity
							end)
							if aP and _tf(aQ) == "Vector3" then
								return aQ
							end
							return _vn(0, 0, 0)
						end
						function aM.safeSetLinearVelocity(aN, aO)
							if aN == nil or _tf(aO) ~= "Vector3" then
								return _F
							end
							local ok = _pc(function()
								aN.AssemblyLinearVelocity = aO
							end)
							if ok then
								return _T
							end
							local aP = _pc(function()
								aN.Velocity = aO
							end)
							return aP
						end
						function aM.safeGetAngularVelocity(aN)
							if aN == nil then
								return _vn(0, 0, 0)
							end
							local ok, aO = _pc(function()
								return aN.AssemblyAngularVelocity
							end)
							if ok and _tf(aO) == "Vector3" then
								return aO
							end
							return _vn(0, 0, 0)
						end
						function aM.safeSetAngularVelocity(aN, aO)
							if aN == nil or _tf(aO) ~= "Vector3" then
								return _F
							end
							local ok = _pc(function()
								aN.AssemblyAngularVelocity = aO
							end)
							return ok
						end
						function aM.safeConnect(aN, aO, aP, aQ)
							if aN == nil or type(aO) ~= "string" or type(aP) ~= "function" then
								return nil
							end
							local aR, aS = _pc(function()
								return aN[aO]
							end)
							if not aR or aS == nil then
								return nil
							end
							local aT, aU = _pc(function()
								return aS.Connect
							end)
							if not aT or type(aU) ~= "function" then
								return nil
							end
							local aV, aW = _pc(aU, aS, aP)
							if aV and aW ~= nil then
								if type(aQ) == "table" then
									_tin(aQ, aW)
								else
									_tin(RT.Conns, aW)
								end
								return aW
							end
							return nil
						end
						function aM.safeDisconnectList(aN)
							if type(aN) ~= "table" then
								return
							end
							for i = #aN, 1, -1 do
								local aO = aN[i]
								if aO ~= nil then
									_pc(function()
										if type(aO.Disconnect) == "function" then
											aO:Disconnect()
										elseif _tf(aO) == "RBXScriptConnection" then
											aO:Disconnect()
										end
									end)
								end
								aN[i] = nil
							end
						end
						function aM.boundedWait(aN, aO, aP)
							if type(aN) ~= "function" then
								return _F
							end
							local aQ = _mx(_tn(aO) or 2, 0.05)
							local aR = _mx(_tn(aP) or 0.05, 0.01)
							local aS = _mn(math.ceil(aQ / aR) + 2, 240)
							local aT = os.clock() + aQ
							local aU = 0
							while aU < aS and os.clock() < aT do
								local ok, aV = _pc(aN)
								if ok and aV then
									return _T
								end
								aU += 1
								_tkw(aR)
							end
							local aV, aW = _pc(aN)
							return aV and aW == _T
						end
						function aM.getCharacter(aN)
							local aO = aN or aG
							if aO == nil then
								return nil
							end
							local ok, aP = _pc(function()
								return aO.Character
							end)
							if ok and aP ~= nil then
								return aP
							end
							if type(as.getCharacter) == "function" then
								local aQ, aR = _pc(as.getCharacter, aO)
								if aQ and aR ~= nil then
									return aR
								end
							end
							return nil
						end
						function aM.getRoot(aN)
							local aO = aM.getCharacter(aN)
							if aO == nil then
								return nil
							end
							return aM.safeFindFirstChild(aO, "HumanoidRootPart", _F)
								or aM.safeFindFirstChild(aO, "Torso", _F)
								or aM.safeFindFirstChild(aO, "UpperTorso", _F)
						end
						function aM.getHumanoid(aN)
							local aO = aM.getCharacter(aN)
							if aO == nil then
								return nil
							end
							return aM.safeFindFirstChildOfClass(aO, "Humanoid")
						end
						function aM.getAnimator(aN)
							local aO = aM.getHumanoid(aN)
							if aO == nil then
								return nil
							end
							return aM.safeFindFirstChildWhichIsA(aO, "Animator")
						end
						function aM.getPlayerControls()
							if RT.ControlsCache ~= nil then
								return RT.ControlsCache
							end
							if aG == nil then
								return nil
							end
							local aN = aM.safeFindFirstChild(aG, "PlayerScripts", _F)
							local aO = aM.safeFindFirstChild(aN, "PlayerModule", _F)
							if aO == nil then
								return nil
							end
							local aP = aM.resolveGlobal("require") or require
							if type(aP) ~= "function" then
								return nil
							end
							local aQ, aR = _pc(aP, aO)
							if aQ and type(aR) == "table" and type(aR.GetControls) == "function" then
								local aS, aT = _pc(aR.GetControls, aR)
								if aS and aT ~= nil then
									RT.ControlsCache = aT
									return aT
								end
							end
							return nil
						end
						function aM.getControl(aN)
							if not at then
								return nil
							end
							if type(at.Options) == "table" and at.Options[aN] ~= nil then
								return at.Options[aN]
							end
							if type(at.Toggles) == "table" and at.Toggles[aN] ~= nil then
								return at.Toggles[aN]
							end
							return nil
						end
						function aM.hasControl(aN)
							return aM.getControl(aN) ~= nil
						end
						function aM.safeSetControlValue(aN, aO)
							local aP = aM.getControl(aN)
							if aP == nil or type(aP) ~= "table" then
								return _F
							end
							if RT.SetValueGuard[aN] then
								return _F
							end
							if aP.Value == aO then
								return _F
							end
							if type(aP.SetValue) ~= "function" then
								return _F
							end
							RT.SetValueGuard[aN] = _T
							local ok = _pc(aP.SetValue, aP, aO)
							RT.SetValueGuard[aN] = nil
							return ok
						end
						function aM.bindControlChanged(aN, fn)
							if type(fn) ~= "function" or RT.BoundControls[aN] then
								return _F
							end
							local aO = aM.getControl(aN)
							if aO == nil or type(aO) ~= "table" then
								return _F
							end
							RT.BoundControls[aN] = _T
							if type(aO.OnChanged) == "function" then
								_pc(aO.OnChanged, aO, fn)
								return _T
							elseif type(aO.Callbacks) == "table" then
								_tin(aO.Callbacks, fn)
								return _T
							end
							return _F
						end
						function aM.readFlag(aN, aO)
							if aL.State[aN] ~= nil then
								return aL.State[aN]
							end
							if av[aN] ~= nil then
								return av[aN]
							end
							if type(ax) == "function" then
								local v = ax(aN, nil)
								if v ~= nil then
									return v
								end
							end
							local aP = aM.getControl(aN)
							if type(aP) == "table" and aP.Value ~= nil then
								return aP.Value
							end
							return aO
						end
						function aM.getPingSeconds()
							if aK == nil then
								return 0.06
							end
							local ok, ms = _pc(function()
								return aK.Network.ServerStatsItem["Data Ping"]:GetValue()
							end)
							if ok and type(ms) == "number" and ms > 0 then
								return _mc(ms / 1000, 0.01, 0.5)
							end
							return 0.06
						end
						function aM.isValidEnemy(aN)
							if aN == nil or aN == aG then
								return _F
							end
							local aO, aP = _pc(function()
								return aN.Parent ~= nil
							end)
							if not aO or not aP then
								return _F
							end
							local aQ = aM.readFlag("Teamcheck", _T)
							if aQ and aG ~= nil then
								local aR = nil
								local aS = nil
								_pc(function()
									aR = aG.Team
									aS = aN.Team
								end)
								if aR ~= nil and aS ~= nil and aR == aS then
									return _F
								end
								local aT = aM.safeGetAttribute(aG, "Team")
								local aU = aM.safeGetAttribute(aN, "Team")
								if aT ~= nil and aU ~= nil and aT == aU then
									return _F
								end
							end
							return _T
						end
					end
					do
						local aM = {
							GlideDistance = 8,
							GlideDirectionMode = "Move Direction",
							DribbleComboWindowFix = _F,
							DribbleMoverAutoRepair = _T,
							BaseValuesSpeedSync = _T,
							GuardTargetMode = "Ball Carrier",
							GuardActivationMode = "Hold Key",
							GuardLeadPrediction = _T,
							GuardAutoFace = _T,
							GuardSmoothRenderStep = _F,
							BlockCooldownMs = 450,
							StealCooldownMs = 350,
							AutoBlockRemoteDispatch = _T,
							AutoStealMatchupOnly = _F,
							SettingsHooksEnabled = _F,
							BallMagnetMode = "Pull",
							BallMagnetRange = 18,
							BallCooldownBypass = _T,
							AntiOOBMode = "CanTouch + Attr",
							InfStaminaDeep = _T,
							AntiClampDeep = _T,
							BallModuleHooksEnabled = _F,
						}
						for k, v in _pr(aM) do
							if av[k] == nil then
								av[k] = v
							end
							if aL.State[k] == nil then
								aL.State[k] = av[k]
							end
						end
						local RT = aL.Runtime
						RT.Unloaded = _F
						RT.ActionLog = RT.ActionLog or {}
						RT.BaseValuesOrig = RT.BaseValuesOrig or {}
						RT.StaminaCostOrig = RT.StaminaCostOrig or nil
						RT.OOBCleared = RT.OOBCleared or {}
						RT.OOBTouchOrig = RT.OOBTouchOrig or {}
						RT.ClampOrig = RT.ClampOrig or {}
						RT.ReachOrig = RT.ReachOrig or {}
						RT.BlockWatch = RT.BlockWatch or {}
						RT.BallHooks = RT.BallHooks or {}
						RT.BallHookMode = RT.BallHookMode or "none"
						RT.SettingsHooks = RT.SettingsHooks or {}
						RT.HandlesBlocked = RT.HandlesBlocked or 0
						RT.HandlesProxyInstalled = RT.HandlesProxyInstalled or _F
						RT.CachedDribbleTable = RT.CachedDribbleTable or nil
						RT.CachedBall = RT.CachedBall or nil
						RT.CachedHoops = RT.CachedHoops or {}
						RT.LastHoopScanAt = RT.LastHoopScanAt or 0
						RT.LastRemoteScanAt = RT.LastRemoteScanAt or 0
						RT.LastGlideAt = RT.LastGlideAt or 0
						RT.LastBlockAt = RT.LastBlockAt or 0
						RT.LastStealAt = RT.LastStealAt or 0
						RT.LastInterceptAt = RT.LastInterceptAt or 0
						RT.LastGuardReactAt = RT.LastGuardReactAt or 0
						RT.LastBaseSyncAt = RT.LastBaseSyncAt or 0
						RT.LastOOBScanAt = RT.LastOOBScanAt or 0
						RT.LastTelemetryAt = RT.LastTelemetryAt or 0
						RT.GuardKeyHeld = RT.GuardKeyHeld or _F
						RT.GuardMoveBound = RT.GuardMoveBound or _F
						RT.GuardMatchupPlayer = RT.GuardMatchupPlayer or nil
						RT.GuardAttach = RT.GuardAttach or nil
						RT.GuardAlign = RT.GuardAlign or nil
						RT.GuardBV = RT.GuardBV or nil
						RT.DribbleAttach = RT.DribbleAttach or nil
						RT.DribbleAlign = RT.DribbleAlign or nil
						RT.DribbleBV = RT.DribbleBV or nil
						RT.LoadedAnimTracks = RT.LoadedAnimTracks or {}
						RT.AnimIds = RT.AnimIds or {}
					end
					do
						local aM = aL.Helpers
						local aN = aL.Remotes
						local aO = aL.Court
						local RT = aL.Runtime
						local function aP(aQ)
							if aA == nil then
								return nil
							end
							local aR = aA
							for _, aS in _ip(aQ) do
								aR = aM.safeFindFirstChild(aR, aS, _F)
								if aR == nil then
									return nil
								end
							end
							return aR
						end
						function aN.resolveModule(aQ)
							if type(aQ) ~= "table" or #aQ == 0 then
								return nil
							end
							local aR = _tcc(aQ, ".")
							RT.ModuleCache = RT.ModuleCache or {}
							if RT.ModuleCache[aR] ~= nil then
								return RT.ModuleCache[aR]
							end
							local aS = aP(aQ)
							if aS == nil then
								local aT = aQ[#aQ]
								aS = aM.safeFindFirstChild(aA, aT, _T)
							end
							if aS == nil or not aM.safeIsA(aS, "ModuleScript") then
								return nil
							end
							local aT = aM.resolveGlobal("require") or require
							if type(aT) ~= "function" then
								return nil
							end
							local ok, aU = _pc(aT, aS)
							if ok and aU ~= nil then
								RT.ModuleCache[aR] = aU
								return aU
							end
							return nil
						end
						function aN.getBaseValuesModule()
							return aN.resolveModule({ "Lib", "GlobalModules", "BaseValues" })
								or aN.resolveModule({ "GlobalModules", "BaseValues" })
						end
						function aN.getSettingsModule()
							return aN.resolveModule({ "Lib", "GlobalModules", "Settings" })
								or aN.resolveModule({ "GlobalModules", "Settings" })
						end
						function aN.getAnimationsModule()
							return aN.resolveModule({ "Lib", "GlobalModules", "Animations" })
								or aN.resolveModule({ "GlobalModules", "Animations" })
						end
						function aN.scan(aQ)
							local aR = os.clock()
							if not aQ and RT.UiEventRemote ~= nil and RT.UiEventRemote.Parent ~= nil then
								return RT.UiEventRemote
							end
							if not aQ and (aR - (RT.LastRemoteScanAt or 0)) < 2.5 then
								return RT.UiEventRemote
							end
							RT.LastRemoteScanAt = aR
							if aA == nil then
								aM.notifyOnce(
									"missing_rs",
									"Remotes",
									"ReplicatedStorage unavailable in current environment",
									3,
									"Warning"
								)
								return nil
							end
							local aS = aM.safeFindFirstChild(aA, "Lib", _F)
							local aT = aM.safeFindFirstChild(aS, "EventsPlayer", _F)
								or aM.safeFindFirstChild(aA, "EventsPlayer", _T)
							local aU = nil
							if aT ~= nil then
								aU = aM.safeFindFirstChild(aT, "uieVENT", _F)
									or aM.safeFindFirstChild(aT, "UIEvent", _F)
									or aM.safeFindFirstChild(aT, "Gameplay", _F)
								if aU == nil then
									local aV, aW = _pc(function()
										return aT:GetChildren()
									end)
									if aV and type(aW) == "table" then
										for _, aX in _ip(aW) do
											if aM.safeIsA(aX, "RemoteEvent") then
												aU = aX
												break
											end
										end
									end
								end
							end
							if aU == nil then
								local aV, aW = _pc(function()
									return aA:GetDescendants()
								end)
								if aV and type(aW) == "table" then
									for _, aX in _ip(aW) do
										if aM.safeIsA(aX, "RemoteEvent") then
											local aY = _slw(_ts(aX.Name or ""))
											if
												aY == "uievent"
												or aY:find("action", 1, _T)
												or aY:find("player", 1, _T)
											then
												aU = aX
												break
											end
										end
									end
								end
							end
							RT.EventsPlayerFolder = aT
							RT.UiEventRemote = aU
							if aU == nil then
								aM.notifyOnce(
									"missing_uievent",
									"Live Remotes",
									"EventsPlayer/uieVENT not found; using input and attribute fallbacks",
									3,
									"Info"
								)
							end
							return aU
						end
						function aN.recordAction(aQ, aR)
							local aS = _ts(aQ or "")
							if aS == "" and type(aR) == "table" and aR.Action ~= nil then
								aS = _ts(aR.Action)
							elseif aS == "" then
								aS = _tf(aR)
							end
							_tin(RT.ActionLog, { t = os.clock(), a = aS })
							if #RT.ActionLog > 50 then
								_trm(RT.ActionLog, 1)
							end
						end
						function aN.fireAction(aQ, aR)
							local aS = aN.scan(_F)
							local aT = { Action = aQ }
							if type(aR) == "table" then
								for k, v in _pr(aR) do
									aT[k] = v
								end
							end
							aN.recordAction(aQ, aT)
							if aS == nil then
								return _F
							end
							local ok = _pc(function()
								aS:FireServer(aT)
							end)
							return ok
						end
						function aN.getAnimationTrack(aQ)
							if type(aQ) ~= "string" or aQ == "" then
								return nil
							end
							local aR = aM.getAnimator(aG)
							if aR == nil then
								return nil
							end
							local aS = aN.getAnimationsModule()
							if type(aS) == "table" then
								local aT = _rg(aS, "Animations")
								if type(aT) == "table" and aT[aQ] ~= nil then
									return aT[aQ]
								end
							end
							RT.LoadedAnimTracks[aR] = RT.LoadedAnimTracks[aR] or {}
							local aT = RT.LoadedAnimTracks[aR][aQ]
							if aT ~= nil then
								return aT
							end
							local aU = RT.AnimIds[aQ]
							if aU == nil and aA ~= nil then
								local aV = aM.safeFindFirstChild(aA, aQ, _T)
								if aV ~= nil and aM.safeIsA(aV, "Animation") then
									local aW, aX = _pc(function()
										return aR:LoadAnimation(aV)
									end)
									if aW and aX ~= nil then
										RT.LoadedAnimTracks[aR][aQ] = aX
										return aX
									end
								end
							end
							if aU ~= nil then
								local aV = _iw("Animation")
								aV.AnimationId = "rbxassetid://" .. _ts(aU)
								local aW, aX = _pc(function()
									return aR:LoadAnimation(aV)
								end)
								_pc(function()
									aV:Destroy()
								end)
								if aW and aX ~= nil then
									RT.LoadedAnimTracks[aR][aQ] = aX
									return aX
								end
							end
							return nil
						end
						function aO.scanHoops(aQ)
							local aR = os.clock()
							if not aQ and #RT.CachedHoops > 0 and (aR - (RT.LastHoopScanAt or 0)) < 5 then
								return RT.CachedHoops
							end
							RT.LastHoopScanAt = aR
							local aS = {}
							if workspace == nil then
								RT.CachedHoops = aS
								return aS
							end
							local aT, aU = _pc(function()
								return workspace:GetDescendants()
							end)
							if not aT or type(aU) ~= "table" then
								RT.CachedHoops = aS
								return aS
							end
							local aV = {}
							for _, aW in _ip(aU) do
								if aM.safeIsA(aW, "BasePart") then
									local aX = _slw(_ts(aW.Name or ""))
									if aX:find("rim", 1, _T) or aX:find("hoop", 1, _T) or aX == "goal" then
										local aY = nil
										_pc(function()
											aY = aW:FindFirstAncestorOfClass("Model")
										end)
										local aZ = aY or aW
										if not aV[aZ] then
											aV[aZ] = _T
											_tin(aS, { model = aY, rim = aW })
										end
									end
								end
							end
							RT.CachedHoops = aS
							return aS
						end
						function aO.findNearestHoop(aQ)
							if _tf(aQ) ~= "Vector3" then
								local aR = aM.getRoot(aG)
								if aR == nil then
									return nil, nil, math.huge
								end
								aQ = aR.Position
							end
							local aR = aO.scanHoops(_F)
							local aS, aT, aU = nil, nil, math.huge
							for _, aV in _ip(aR) do
								if aV.rim ~= nil and aV.rim.Parent ~= nil then
									local d = (aV.rim.Position - aQ).Magnitude
									if d < aU then
										aU = d
										aS = aV.rim
										aT = aV.model
									end
								end
							end
							if aS == nil and type(as.findNearestHoop) == "function" then
								local aV, aW, d = _pc(as.findNearestHoop, aQ)
								if aV and aW ~= nil then
									return aW, nil, _tn(d) or (aW.Position - aQ).Magnitude
								end
							end
							return aS, aT, aU
						end
						function aO.getAllBalls()
							local aQ = {}
							local aR = {}
							local aS = aN.getSettingsModule()
							if type(aS) == "table" and type(aS.GetAllBalls) == "function" then
								local aT, aU = _pc(aS.GetAllBalls, aS)
								if aT and type(aU) == "table" then
									for _, b in _ip(aU) do
										local aV = aM.safeIsA(b, "BasePart") and b
											or aM.safeFindFirstChildWhichIsA(b, "BasePart")
										if aV ~= nil and aV.Parent ~= nil and not aR[aV] then
											aR[aV] = _T
											_tin(aQ, aV)
										end
									end
								end
							end
							local aT = aM.safeFindFirstChild(workspace, "Balls", _F)
							if aT ~= nil then
								local aU, aV = _pc(function()
									return aT:GetChildren()
								end)
								if aU and type(aV) == "table" then
									for _, aW in _ip(aV) do
										local aX = aM.safeIsA(aW, "BasePart") and aW
											or aM.safeFindFirstChildWhichIsA(aW, "BasePart")
										if aX ~= nil and aX.Parent ~= nil and not aR[aX] then
											aR[aX] = _T
											_tin(aQ, aX)
										end
									end
								end
							end
							if #aQ == 0 and type(as.getAllBalls) == "function" then
								local aU, aV = _pc(as.getAllBalls)
								if aU and type(aV) == "table" then
									for _, b in _ip(aV) do
										if b ~= nil and b.Parent ~= nil and not aR[b] then
											aR[b] = _T
											_tin(aQ, b)
										end
									end
								end
							end
							return aQ
						end
						function aO.getAlleyOrReboundBalls()
							local aQ = aN.getSettingsModule()
							if type(aQ) == "table" then
								local fn = aQ.GetAlleyOrReboundBalls or aQ.GetAlleyBalls or aQ.GetActiveBalls
								if type(fn) == "function" then
									local ok, aR = _pc(fn, aQ)
									if ok and type(aR) == "table" then
										return aR
									end
								end
							end
							local aR = {}
							for _, aS in _ip(aO.getAllBalls()) do
								local aT = aM.safeGetAttribute(aS, "CurrentOwner")
								if aT == nil or aT == "" then
									_tin(aR, aS)
								end
							end
							return aR
						end
						function aO.getMyPossessedBall()
							if aG == nil then
								return nil
							end
							local aQ = aG.Name
							if RT.CachedBall ~= nil and RT.CachedBall.Parent ~= nil then
								if aM.safeGetAttribute(RT.CachedBall, "CurrentOwner") == aQ then
									return RT.CachedBall
								end
							end
							RT.CachedBall = nil
							for _, aR in _ip(aO.getAllBalls()) do
								if aM.safeGetAttribute(aR, "CurrentOwner") == aQ then
									RT.CachedBall = aR
									return aR
								end
							end
							return nil
						end
						function aO.playerHasBall(aQ, aR)
							local aS = aR or aM.getCharacter(aQ)
							if aS ~= nil then
								if aM.safeGetAttribute(aS, "HasBall") == _T then
									return _T
								end
								if aM.safeGetAttribute(aS, "Dribbling") == _T then
									return _T
								end
								if aM.safeFindFirstChild(aS, "Ball", _F) ~= nil then
									return _T
								end
							end
							if aQ ~= nil then
								if aM.safeGetAttribute(aQ, "HasBall") == _T then
									return _T
								end
								local aT = aQ.Name
								for _, aU in _ip(aO.getAllBalls()) do
									if aM.safeGetAttribute(aU, "CurrentOwner") == aT then
										return _T
									end
								end
							end
							return _F
						end
						function aO.findTargetOpponent(aQ, aR)
							local aS = aM.getRoot(aG)
							if aS == nil then
								return nil
							end
							local aT = _tn(aQ) or 45
							local aU = aR or aM.readFlag("GuardTargetMode", "Ball Carrier")
							if aU == "Matchup Lock" and RT.GuardMatchupPlayer ~= nil then
								local aV = RT.GuardMatchupPlayer
								if aM.isValidEnemy(aV) then
									local aW = aM.getRoot(aV)
									if aW ~= nil then
										local d = (aW.Position - aS.Position).Magnitude
										if d <= aT * 1.5 then
											return {
												player = aV,
												character = aM.getCharacter(aV),
												root = aW,
												humanoid = aM.getHumanoid(aV),
												dist = d,
												hasBall = aO.playerHasBall(aV),
											}
										end
									end
								end
							end
							local aV = nil
							local aW = aT
							if az ~= nil then
								local aX, aY = _pc(function()
									return az:GetPlayers()
								end)
								if aX and type(aY) == "table" then
									for _, aZ in _ip(aY) do
										if aM.isValidEnemy(aZ) then
											local a0 = aM.getCharacter(aZ)
											local a1 = a0 and aM.safeFindFirstChild(a0, "HumanoidRootPart", _F)
											if a0 ~= nil and a1 ~= nil then
												local a2 = aO.playerHasBall(aZ, a0)
												if aU ~= "Ball Carrier" or a2 then
													local d = (a1.Position - aS.Position).Magnitude
													if d < aW then
														aW = d
														aV = {
															player = aZ,
															character = a0,
															root = a1,
															humanoid = aM.getHumanoid(aZ),
															dist = d,
															hasBall = a2,
														}
													end
												end
											end
										end
									end
								end
							end
							if aV == nil and aU == "Ball Carrier" then
								return aO.findTargetOpponent(aT, "Closest Enemy")
							end
							if aV == nil then
								local aX = aM.safeFindFirstChild(workspace, "Players", _F)
								if aX ~= nil and aG ~= nil then
									local aY = aG.Name
									local aZ, a0 = _pc(function()
										return aX:GetChildren()
									end)
									if aZ and type(a0) == "table" then
										for _, a1 in _ip(a0) do
											if a1.Name ~= aY then
												local a2 = aM.safeFindFirstChild(a1, "HumanoidRootPart", _F)
												if a2 ~= nil then
													local d = (a2.Position - aS.Position).Magnitude
													if d < aW then
														aW = d
														aV = {
															player = aM.safeFindFirstChild(az, a1.Name, _F),
															character = a1,
															root = a2,
															humanoid = aM.safeFindFirstChildOfClass(a1, "Humanoid"),
															dist = d,
															hasBall = aM.safeGetAttribute(a1, "HasBall") == _T,
														}
													end
												end
											end
										end
									end
								end
							end
							return aV
						end
					end
					do
						local aM = aL.Helpers
						local aN = aL.Remotes
						local aO = aL.Hooks
						local RT = aL.Runtime
						local function aP(aQ, aR)
							if type(aQ) ~= "table" then
								return
							end
							local aS = aM.resolveGlobal("setreadonly")
							if type(aS) == "function" then
								_pc(aS, aQ, not aR)
							end
						end
						function aO.syncBaseValues()
							local bv = aN.getBaseValuesModule()
							if type(bv) ~= "table" then
								return _F
							end
							aP(bv, _F)
							local aQ = {
								DribbleSpeed = aM.readFlag("GameplaySpeedMods", _F) and _tn(
									aM.readFlag("DribbleSpeed", 15.8)
								) or nil,
								MoveShotSpeed = aM.readFlag("GameplaySpeedMods", _F) and _tn(
									aM.readFlag("MovingShotSpeed", 7.5)
								) or nil,
								DriftSpeed = aM.readFlag("GameplaySpeedMods", _F) and _tn(aM.readFlag("DriftSpeed", 4.1))
									or nil,
							}
							local aR = aM.readFlag("BaseValuesSpeedSync", _T)
							if aR then
								for aS, aT in _pr(aQ) do
									local aU = _rg(bv, aS)
									if type(aU) == "number" then
										if RT.BaseValuesOrig[aS] == nil then
											RT.BaseValuesOrig[aS] = aU
										end
										if aT ~= nil then
											bv[aS] = aT
										elseif RT.BaseValuesOrig[aS] ~= nil then
											bv[aS] = RT.BaseValuesOrig[aS]
										end
									end
								end
							end
							local aS = aM.readFlag("InfStamina", _F) and aM.readFlag("InfStaminaDeep", _T)
							local aT = _rg(bv, "StaminaCost")
							if type(aT) == "table" then
								aP(aT, _F)
								if RT.StaminaCostOrig == nil then
									local aU = {}
									for k, v in _pr(aT) do
										aU[k] = v
									end
									RT.StaminaCostOrig = aU
								end
								if aS then
									for k in _pr(aT) do
										aT[k] = 0
									end
								elseif RT.StaminaCostOrig ~= nil then
									for k, v in _pr(RT.StaminaCostOrig) do
										aT[k] = v
									end
								end
							end
							return _T
						end
						function aO.restoreBaseValues()
							local bv = aN.getBaseValuesModule()
							if type(bv) == "table" then
								aP(bv, _F)
								for aQ, aR in _pr(RT.BaseValuesOrig) do
									if _rg(bv, aQ) ~= nil then
										bv[aQ] = aR
									end
								end
								local aQ = _rg(bv, "StaminaCost")
								if type(aQ) == "table" and type(RT.StaminaCostOrig) == "table" then
									aP(aQ, _F)
									for k, v in _pr(RT.StaminaCostOrig) do
										aQ[k] = v
									end
								end
							end
							table.clear(RT.BaseValuesOrig)
							RT.StaminaCostOrig = nil
						end
						function aO.findDribbleStateTable()
							local aQ = RT.CachedDribbleTable
							if type(aQ) == "table" and _rg(aQ, "DribbleCooldown") ~= nil then
								return aQ
							end
							local aR = aM.resolveGlobal("getgc")
							if type(aR) ~= "function" then
								return nil
							end
							local aS, aT = _pc(aR, _T)
							if not aS or type(aT) ~= "table" then
								return nil
							end
							for _, aU in _ip(aT) do
								if type(aU) == "table" then
									if
										_rg(aU, "DribbleCooldown") ~= nil
										and _rg(aU, "CrossOverCooldown") ~= nil
										and (_rg(aU, "PumpfakeCooldown") ~= nil or _rg(aU, "SpinCooldown") ~= nil)
									then
										RT.CachedDribbleTable = aU
										return aU
									end
								end
							end
							return nil
						end
						function aO.restoreComboWindow()
							local aQ = 0
							local aR = aM.resolveGlobal("getgc")
							if type(aR) == "function" then
								local aS, aT = _pc(aR, _T)
								if aS and type(aT) == "table" then
									for _, aU in _ip(aT) do
										if type(aU) == "table" then
											local settings = _rg(aU, "Settings")
											if
												type(settings) == "table"
												and type(_rg(settings, "ComboWindow")) == "number"
											then
												if settings.ComboWindow > 0.25 then
													settings.ComboWindow = 0.2
													aQ += 1
												end
											end
										end
									end
								end
							end
							local aS = aN.getSettingsModule()
							if type(aS) == "table" and type(_rg(aS, "ComboWindow")) == "number" then
								if aS.ComboWindow > 0.25 then
									aS.ComboWindow = 0.2
									aQ += 1
								end
							end
							if aQ > 0 then
								aM.notify(
									"Dribble Combo",
									"ComboWindow restored to 0.2s (" .. _ts(aQ) .. " table(s))",
									3,
									"Success"
								)
							end
							return aQ
						end
						function aO.installHandlesProxy()
							if RT.HandlesProxyInstalled then
								return _T
							end
							local aQ = aN.scan(_F)
							local aR = aM.resolveGlobal("hookmetamethod")
							local aS = aM.resolveGlobal("hookfunction")
							local aT = aM.resolveGlobal("getnamecallmethod")
							local aU = aM.resolveGlobal("newcclosure") or function(f)
								return f
							end
							if type(aR) == "function" and type(aT) == "function" then
								local aV = _pc(function()
									local aW = nil
									aW = aR(
										game,
										"__namecall",
										aU(function(self, ...)
											if not RT.Unloaded and aM.readFlag("MaxDribbleAccuracy", _F) then
												local aX = aT()
												if
													aX == "FireServer"
													and (
														self == RT.UiEventRemote
														or (_tf(self) == "Instance" and self.Name == "uieVENT")
													)
												then
													local aY = _sl(1, ...)
													if type(aY) == "table" and aY.Action == "Handles" then
														RT.HandlesBlocked += 1
														return nil
													end
												end
											end
											return aW(self, ...)
										end)
									)
								end)
								if aV then
									RT.HandlesProxyInstalled = _T
									aM.notify(
										"Dribble Accuracy",
										"Max Dribble Accuracy namecall proxy active",
										3,
										"Success"
									)
									return _T
								end
							end
							if type(aS) == "function" and aQ ~= nil then
								local aV = _pc(function()
									local aW = aQ.FireServer
									local aX = nil
									aX = aS(
										aW,
										aU(function(self, ...)
											if
												not RT.Unloaded
												and aM.readFlag("MaxDribbleAccuracy", _F)
												and self == aQ
											then
												local aY = _sl(1, ...)
												if type(aY) == "table" and aY.Action == "Handles" then
													RT.HandlesBlocked += 1
													return nil
												end
											end
											return aX(self, ...)
										end)
									)
								end)
								if aV then
									RT.HandlesProxyInstalled = _T
									aM.notify(
										"Dribble Accuracy",
										"Max Dribble Accuracy FireServer proxy active",
										3,
										"Success"
									)
									return _T
								end
							end
							aM.notifyOnce(
								"handles_fallback",
								"Dribble Accuracy",
								"Executor lacks hookfunction/hookmetamethod; using attribute mode",
								3,
								"Info"
							)
							return _F
						end
						function aO.installSettingsHooks()
							if RT.SettingsHooks.Installed then
								return _T
							end
							local aQ = aN.getSettingsModule()
							if type(aQ) ~= "table" then
								aM.notifyOnce(
									"missing_settings_mod",
									"Settings Hooks",
									"GlobalModules.Settings unavailable",
									3,
									"Info"
								)
								return _F
							end
							aP(aQ, _F)
							local aR = aM.resolveGlobal("hookfunction")
							local aS = aM.resolveGlobal("newcclosure") or function(f)
								return f
							end
							local aT = _F
							local aU = _F
							if type(aQ.HasSkill) == "function" then
								local aV = aQ.HasSkill
								RT.SettingsHooks.OrigHasSkill = aV
								local aW = function(aX, aY, ...)
									if not RT.Unloaded and aM.readFlag("MaxSkills", _F) then
										if aX == aG or aX == aM.getCharacter(aG) then
											return _T, 3
										end
									end
									return aV(aX, aY, ...)
								end
								if type(aR) == "function" then
									local ok = _pc(function()
										local aX = aR(aV, aS(aW))
										RT.SettingsHooks.OrigHasSkill = aX or aV
									end)
									aT = ok
								else
									local aX = _pc(function()
										aQ.HasSkill = aW
									end)
									aT = aX
								end
							end
							if type(aQ.Teamcheck) == "function" then
								local aV = aQ.Teamcheck
								RT.SettingsHooks.OrigTeamcheck = aV
								local aW = function(a, b, ...)
									if not RT.Unloaded and not aM.readFlag("Teamcheck", _T) then
										if _tf(a) == "Instance" and _tf(b) == "Instance" then
											local aX = aM.getCharacter(aG)
											if a == aX or b == aX or a == aG or b == aG then
												return _F
											end
										end
									end
									return aV(a, b, ...)
								end
								if type(aR) == "function" then
									local ok = _pc(function()
										local aX = aR(aV, aS(aW))
										RT.SettingsHooks.OrigTeamcheck = aX or aV
									end)
									aU = ok
								else
									local aX = _pc(function()
										aQ.Teamcheck = aW
									end)
									aU = aX
								end
							end
							RT.SettingsHooks.Installed = aT or aU
							RT.SettingsHooks.HasSkill = aT
							RT.SettingsHooks.Teamcheck = aU
							aM.notify(
								"Settings Hooks",
								_sf("HasSkill=%s Teamcheck=%s", _ts(aT), _ts(aU)),
								3,
								RT.SettingsHooks.Installed and "Success" or "Warning"
							)
							return RT.SettingsHooks.Installed
						end
						function aO.installBallModuleHooks()
							if next(RT.BallHooks) ~= nil then
								return _T
							end
							local aQ = aN.getSettingsModule()
							if type(aQ) ~= "table" then
								aM.notifyOnce(
									"missing_ball_settings",
									"Ball Hooks",
									"GlobalModules.Settings unavailable",
									3,
									"Info"
								)
								return _F
							end
							local aR = aM.resolveGlobal("isreadonly")
							local aS = type(aR) == "function" and _sl(2, _pc(aR, aQ)) == _T
							if aS then
								aP(aQ, _F)
							end
							local aT = aM.resolveGlobal("hookfunction")
							local aU = aM.resolveGlobal("newcclosure") or function(f)
								return f
							end
							local aV = type(aT) == "function" and "hookfn" or "swap"
							RT.BallHookMode = aV
							local aW = {
								"GetAllBalls",
								"GetActiveBalls",
								"GetAlleyBalls",
								"GetAlleyOrReboundBalls",
								"GetOobParts",
							}
							local aX = 0
							for _, aY in _ip(aW) do
								local aZ = _rg(aQ, aY)
								if type(aZ) == "function" then
									local a0 = nil
									if aY == "GetOobParts" then
										a0 = function(...)
											if not RT.Unloaded and aM.readFlag("AntiOOB", _F) then
												return {}
											end
											return aZ(...)
										end
									else
										a0 = function(...)
											local a1 = aZ(...)
											if
												not RT.Unloaded
												and aM.readFlag("BallMagnet", _F)
												and type(a1) == "table"
											then
												return a1
											end
											return a1
										end
									end
									if aV == "hookfn" then
										local ok = _pc(function()
											local a1 = aT(aZ, aU(a0))
											RT.BallHooks[aY] = a1 or aZ
										end)
										if ok then
											aX += 1
										end
									else
										local a1 = _pc(function()
											RT.BallHooks[aY] = aZ
											aQ[aY] = a0
										end)
										if a1 then
											aX += 1
										end
									end
								end
							end
							aM.notify("Ball/OOB Hooks", _sf("%d/5 hooks installed (%s)", aX, aV), 3, "Info")
							return aX > 0
						end
						function aO.restoreSettingsAndBallHooks()
							local aQ = aN.getSettingsModule()
							if type(aQ) ~= "table" then
								table.clear(RT.BallHooks)
								table.clear(RT.SettingsHooks)
								return
							end
							aP(aQ, _F)
							local aR = aM.resolveGlobal("hookfunction")
							if RT.BallHookMode == "swap" then
								for aS, aT in _pr(RT.BallHooks) do
									_pc(function()
										aQ[aS] = aT
									end)
								end
							elseif RT.BallHookMode == "hookfn" and type(aR) == "function" then
								for aS, aT in _pr(RT.BallHooks) do
									if type(aQ[aS]) == "function" and type(aT) == "function" then
										_pc(aR, aQ[aS], aT)
									end
								end
							end
							if type(RT.SettingsHooks.OrigHasSkill) == "function" then
								_pc(function()
									aQ.HasSkill = RT.SettingsHooks.OrigHasSkill
								end)
							end
							if type(RT.SettingsHooks.OrigTeamcheck) == "function" then
								_pc(function()
									aQ.Teamcheck = RT.SettingsHooks.OrigTeamcheck
								end)
							end
							table.clear(RT.BallHooks)
							table.clear(RT.SettingsHooks)
							RT.BallHookMode = "none"
						end
					end
					do
						local aM = aL.Helpers
						local aN = aL.Remotes
						local aO = aL.Court
						local aP = aL.Hooks
						local aQ = aL.Dribble
						local RT = aL.Runtime
						function aQ.resolveVelForce()
							local bv = aN.getBaseValuesModule()
							local aR = 40000
							if type(bv) == "table" then
								local aS = _tn(_rg(bv, "VelForce"))
								if aS and aS > 0 then
									aR = aS
								end
							end
							return _vn(aR, 0, aR)
						end
						function aQ.getGlideDirection(aR, aS)
							if aR == nil then
								return nil
							end
							local aT = aM.readFlag("GlideDirectionMode", "Move Direction")
							local aU = _vn(0, 0, 0)
							if aT == "Look Vector" then
								_pc(function()
									aU = aR.CFrame.LookVector
								end)
							elseif aT == "Velocity" then
								local aV = aM.safeGetLinearVelocity(aR)
								if (aV.X * aV.X + aV.Z * aV.Z) > 4 then
									aU = _vn(aV.X, 0, aV.Z)
								elseif aS ~= nil and aS.MoveDirection.Magnitude >= 0.1 then
									aU = aS.MoveDirection
								else
									_pc(function()
										aU = aR.CFrame.LookVector
									end)
								end
							else
								if aS ~= nil and aS.MoveDirection.Magnitude >= 0.1 then
									aU = aS.MoveDirection
								else
									local aV = aM.safeGetLinearVelocity(aR)
									if (aV.X * aV.X + aV.Z * aV.Z) > 4 then
										aU = _vn(aV.X, 0, aV.Z)
									else
										_pc(function()
											aU = aR.CFrame.LookVector
										end)
									end
								end
							end
							local aV = _vn(aU.X, 0, aU.Z)
							if aV.Magnitude < 0.05 then
								return nil
							end
							return aV.Unit
						end
						function aQ.repairMover(aR)
							local aS = aR or aM.getRoot(aG)
							if aS == nil then
								return _F
							end
							local aT = RT.DribbleAlign == nil
								or RT.DribbleAlign.Parent == nil
								or RT.DribbleAttach == nil
								or RT.DribbleAttach.Parent ~= aS
							if aT then
								if RT.DribbleAlign ~= nil then
									_pc(function()
										RT.DribbleAlign:Destroy()
									end)
									RT.DribbleAlign = nil
								end
								if RT.DribbleAttach ~= nil then
									_pc(function()
										RT.DribbleAttach:Destroy()
									end)
									RT.DribbleAttach = nil
								end
								local aU = _pc(function()
									local aV = _iw("Attachment")
									aV.Name = "HoopsDribbleAttachment"
									aV.Parent = aS
									local aW = _iw("AlignOrientation")
									aW.Name = "HoopsDribbleAlign"
									aW.Mode = Enum.OrientationAlignmentMode.OneAttachment
									aW.Attachment0 = aV
									aW.RigidityEnabled = _T
									aW.MaxTorque = 100000
									aW.Responsiveness = 25
									aW.Enabled = _F
									aW.Parent = aS
									RT.DribbleAttach = aV
									RT.DribbleAlign = aW
								end)
								if not aU then
									return _F
								end
							end
							if RT.DribbleBV == nil or RT.DribbleBV.Parent ~= aS then
								if RT.DribbleBV ~= nil then
									_pc(function()
										RT.DribbleBV:Destroy()
									end)
									RT.DribbleBV = nil
								end
								local aU = _pc(function()
									local bv = _iw("BodyVelocity")
									bv.Name = "HoopsBvHandle"
									bv.MaxForce = _vn(0, 0, 0)
									bv.P = 10000
									bv.Velocity = _vn(0, 0, 0)
									bv.Parent = aS
									RT.DribbleBV = bv
								end)
								if not aU then
									return _F
								end
							end
							return _T
						end
						function aQ.destroyMovers()
							if RT.DribbleAlign ~= nil then
								_pc(function()
									RT.DribbleAlign:Destroy()
								end)
								RT.DribbleAlign = nil
							end
							if RT.DribbleAttach ~= nil then
								_pc(function()
									RT.DribbleAttach:Destroy()
								end)
								RT.DribbleAttach = nil
							end
							if RT.DribbleBV ~= nil then
								_pc(function()
									RT.DribbleBV:Destroy()
								end)
								RT.DribbleBV = nil
							end
						end
						function aQ.clearCooldowns()
							local aR = aM.getCharacter(aG)
							if aR ~= nil then
								if aM.safeGetAttribute(aR, "DribbleCooldown") ~= 0 then
									aM.safeSetAttribute(aR, "DribbleCooldown", 0)
								end
								if aM.safeGetAttribute(aR, "CrossOverCooldown") ~= 0 then
									aM.safeSetAttribute(aR, "CrossOverCooldown", 0)
								end
								if aM.safeGetAttribute(aR, "PumpfakeCooldown") ~= 0 then
									aM.safeSetAttribute(aR, "PumpfakeCooldown", 0)
								end
								if aM.safeGetAttribute(aR, "SpinCooldown") ~= 0 then
									aM.safeSetAttribute(aR, "SpinCooldown", 0)
								end
							end
							local aS = aP.findDribbleStateTable()
							if type(aS) == "table" then
								if aS.DribbleCooldown == _T then
									aS.DribbleCooldown = _F
								end
								if aS.CrossOverCooldown == _T then
									aS.CrossOverCooldown = _F
								end
								if aS.SpinCooldown == _T then
									aS.SpinCooldown = _F
								end
								if type(aS.PumpfakeCooldown) == "number" and aS.PumpfakeCooldown > 0 then
									aS.PumpfakeCooldown = 0
								end
							end
						end
						function aQ.applyBurst(aR, aS, aT)
							if aR == nil or _tf(aS) ~= "Vector3" then
								return _F
							end
							local aU = _mc(_tn(aT) or _tn(aM.readFlag("GlideSpeed", 24)) or 24, 10, 60)
							local aV = _mc(_tn(aM.readFlag("GlideDistance", 8)) or 8, 2, 24)
							local aW = _mc(aV / _mx(aU, 1), 0.08, 0.55)
							local aX = aM.safeFindFirstChild(aR, "HoopsDribbleGlideBV", _F)
							if aX ~= nil then
								_pc(function()
									aX:Destroy()
								end)
							end
							local aY = _pc(function()
								local bv = _iw("BodyVelocity")
								bv.Name = "HoopsDribbleGlideBV"
								bv.MaxForce = aQ.resolveVelForce()
								bv.Velocity = aS * aU
								bv.Parent = aR
								if aI ~= nil then
									aI:AddItem(bv, aW)
								else
									_tkd(aW, function()
										if bv.Parent ~= nil then
											_pc(function()
												bv:Destroy()
											end)
										end
									end)
								end
							end)
							local aZ = aM.safeGetLinearVelocity(aR)
							aM.safeSetLinearVelocity(aR, _vn(aS.X * aU, aZ.Y, aS.Z * aU))
							return aY
						end
						function aQ.triggerGlide(aR)
							if RT.Unloaded or not aM.readFlag("DribbleGlide", _F) then
								return _F
							end
							local aS = os.clock()
							local aT = _mx(_tn(aM.readFlag("GlideDelayMs", 60)) or 60, 0)
							if (aS - (RT.LastGlideAt or 0)) < (aT / 1000) then
								return _F
							end
							local aU = aM.getRoot(aG)
							local aV = aM.getHumanoid(aG)
							local aW = aM.getCharacter(aG)
							if aU == nil or aV == nil or aW == nil then
								return _F
							end
							local aX = aO.playerHasBall(aG, aW)
								or aM.safeGetAttribute(aW, "Dribbling") == _T
								or aM.safeGetAttribute(aW, "DribblingBall") == _T
							local aY = RT.CachedDribbleTable
							if not aX and type(aY) == "table" and aY.DribblingBall == _T then
								aX = _T
							end
							if aR and not aX then
								local aZ = aM.safeFindFirstChildWhichIsA(aW, "Tool")
								if aZ == nil then
									return _F
								end
							end
							local aZ = aQ.getGlideDirection(aU, aV)
							if aZ == nil then
								return _F
							end
							RT.LastGlideAt = aS
							if aM.readFlag("DribbleMoverAutoRepair", _T) then
								aQ.repairMover(aU)
							end
							return aQ.applyBurst(aU, aZ, aM.readFlag("GlideSpeed", 24))
						end
						function aQ.resetSpeedDefaults()
							aM.safeSetControlValue("DribbleSpeed", 15.8)
							aM.safeSetControlValue("MovingShotSpeed", 7.5)
							aM.safeSetControlValue("DriftSpeed", 4.1)
							av.DribbleSpeed = 15.8
							av.MovingShotSpeed = 7.5
							av.DriftSpeed = 4.1
							aL.State.DribbleSpeed = 15.8
							aL.State.MovingShotSpeed = 7.5
							aL.State.DriftSpeed = 4.1
							aP.syncBaseValues()
							aM.notify(
								"Speed Mods",
								"Dribble, Moving Shot, and Drift speeds reset to defaults",
								3,
								"Info"
							)
						end
						function aQ.bindInputs()
							if aC == nil or RT.DribbleInputConn ~= nil then
								return
							end
							RT.DribbleInputConn = aM.safeConnect(aC, "InputBegan", function(aR, aS)
								if RT.Unloaded or aS then
									return
								end
								if type(aC.GetFocusedTextBox) == "function" then
									local aT, aU = _pc(aC.GetFocusedTextBox, aC)
									if aT and aU ~= nil then
										return
									end
								end
								local kc = aR and aR.KeyCode
								if kc == Enum.KeyCode.Z or kc == Enum.KeyCode.X or kc == Enum.KeyCode.C then
									aQ.triggerGlide(_T)
								end
							end)
						end
						function aQ.step(dt)
							if RT.Unloaded then
								return
							end
							if aM.readFlag("FastDribbles", _F) then
								aQ.clearCooldowns()
							end
							if aM.readFlag("MaxDribbleAccuracy", _F) then
								if aG ~= nil then
									aM.safeSetAttribute(aG, "MaxDribbleAccuracy", _T)
								end
								if not RT.HandlesProxyInstalled then
									aP.installHandlesProxy()
								end
							end
							if aM.readFlag("DribbleComboWindowFix", _F) then
								if (os.clock() - (RT.LastComboCheckAt or 0)) >= 1.5 then
									RT.LastComboCheckAt = os.clock()
									aP.restoreComboWindow()
								end
							end
							if aM.readFlag("BaseValuesSpeedSync", _T) then
								if (os.clock() - (RT.LastBaseSyncAt or 0)) >= 0.4 then
									RT.LastBaseSyncAt = os.clock()
									aP.syncBaseValues()
								end
							end
						end
					end
					do
						local aM = aL.Helpers
						local aN = aL.Remotes
						local aO = aL.Court
						local aP = aL.Guard
						local aQ = aL.Defense
						local RT = aL.Runtime
						local function aR()
							if aM.readFlag("GuardActivationMode", "Hold Key") == "Always Active" then
								return _T
							end
							if RT.GuardKeyHeld then
								return _T
							end
							local aS = aM.getControl("AutoGuard")
							local aT = Enum.KeyCode.G
							if type(aS) == "table" and aS.Keybind ~= nil and aS.Keybind.Value ~= nil then
								aT = aS.Keybind.Value
							end
							if aC ~= nil and _tf(aT) == "EnumItem" and aT.EnumType == Enum.KeyCode then
								local aU, aV = _pc(aC.IsKeyDown, aC, aT)
								if aU and aV then
									return _T
								end
							end
							return _F
						end
						function aP.ensureMovers(aS)
							if aS == nil then
								return _F
							end
							if
								RT.GuardAlign == nil
								or RT.GuardAlign.Parent == nil
								or RT.GuardAttach == nil
								or RT.GuardAttach.Parent ~= aS
							then
								if RT.GuardAlign ~= nil then
									_pc(function()
										RT.GuardAlign:Destroy()
									end)
									RT.GuardAlign = nil
								end
								if RT.GuardAttach ~= nil then
									_pc(function()
										RT.GuardAttach:Destroy()
									end)
									RT.GuardAttach = nil
								end
								_pc(function()
									local aT = _iw("Attachment")
									aT.Name = "HoopsGuardAttachment"
									aT.Parent = aS
									local aU = _iw("AlignOrientation")
									aU.Name = "HoopsGuardAlign"
									aU.Mode = Enum.OrientationAlignmentMode.OneAttachment
									aU.Attachment0 = aT
									aU.RigidityEnabled = _T
									aU.MaxTorque = 100000
									aU.Responsiveness = 25
									aU.Enabled = _F
									aU.Parent = aS
									RT.GuardAttach = aT
									RT.GuardAlign = aU
								end)
							end
							if RT.GuardBV == nil or RT.GuardBV.Parent ~= aS then
								if RT.GuardBV ~= nil then
									_pc(function()
										RT.GuardBV:Destroy()
									end)
									RT.GuardBV = nil
								end
								_pc(function()
									local bv = _iw("BodyVelocity")
									bv.Name = "HoopsGuardBV"
									bv.MaxForce = _vn(0, 0, 0)
									bv.P = 10000
									bv.Velocity = _vn(0, 0, 0)
									bv.Parent = aS
									RT.GuardBV = bv
								end)
							end
							return RT.GuardAlign ~= nil and RT.GuardBV ~= nil
						end
						function aP.releaseMovers()
							if RT.GuardAlign ~= nil then
								_pc(function()
									RT.GuardAlign.Enabled = _F
								end)
							end
							if RT.GuardBV ~= nil then
								_pc(function()
									RT.GuardBV.MaxForce = _vn(0, 0, 0)
									RT.GuardBV.Velocity = _vn(0, 0, 0)
								end)
							end
							local aS = aM.getHumanoid(aG)
							if aS ~= nil and not aM.readFlag("SpinBot", _F) then
								_pc(function()
									aS.AutoRotate = _T
									aS.PlatformStand = _F
								end)
							end
						end
						function aP.destroyMovers()
							aP.releaseMovers()
							if RT.GuardAlign ~= nil then
								_pc(function()
									RT.GuardAlign:Destroy()
								end)
								RT.GuardAlign = nil
							end
							if RT.GuardAttach ~= nil then
								_pc(function()
									RT.GuardAttach:Destroy()
								end)
								RT.GuardAttach = nil
							end
							if RT.GuardBV ~= nil then
								_pc(function()
									RT.GuardBV:Destroy()
								end)
								RT.GuardBV = nil
							end
						end
						function aP.computeGuardPosition(aS)
							if aS == nil or aS.root == nil then
								return nil, nil
							end
							local aT = aS.root
							local aU = aT.Position
							if aM.readFlag("GuardLeadPrediction", _T) then
								local aV = aM.safeGetLinearVelocity(aT)
								local aW = _mc(aM.getPingSeconds() * 0.85, 0.02, 0.16)
								aU = aU + _vn(aV.X, 0, aV.Z) * aW
							end
							local aV = _mc(_tn(aM.readFlag("GuardDistance", 6.5)) or 6.5, 2, 18)
							local aW = aO.findNearestHoop(aU)
							local aX = nil
							if aW ~= nil then
								local aY = aW.Position - aU
								local aZ = _vn(aY.X, 0, aY.Z)
								if aZ.Magnitude > 0.1 then
									aX = aU + aZ.Unit * aV
								end
							end
							if aX == nil then
								local aY = _vn(0, 0, -1)
								_pc(function()
									aY = aT.CFrame.LookVector
								end)
								local aZ = _vn(aY.X, 0, aY.Z)
								if aZ.Magnitude > 0.05 then
									aX = aU + aZ.Unit * aV
								else
									aX = aU + _vn(0, 0, aV)
								end
							end
							return aX, aU
						end
						function aP.setRenderStepActive(aS)
							if aS and not RT.GuardMoveBound and aB ~= nil then
								RT.GuardMoveBound = _T
								_pc(function()
									aB:BindToRenderStep("HoopsGuardMove", Enum.RenderPriority.Last.Value, function(dt)
										if RT.Unloaded then
											aP.setRenderStepActive(_F)
											return
										end
										aP.stepSmoothMove(dt)
									end)
								end)
							elseif not aS and RT.GuardMoveBound then
								RT.GuardMoveBound = _F
								if aB ~= nil then
									_pc(function()
										aB:UnbindFromRenderStep("HoopsGuardMove")
									end)
								end
								aP.releaseMovers()
							end
						end
						function aP.stepSmoothMove(dt)
							if RT.Unloaded or not aM.readFlag("AutoGuard", _F) or not aR() then
								aP.releaseMovers()
								return
							end
							local aS = aM.getRoot(aG)
							local aT = aM.getHumanoid(aG)
							if aS == nil or aT == nil then
								return
							end
							local aU = aO.findTargetOpponent(45)
							if aU == nil or aU.root == nil then
								aP.releaseMovers()
								return
							end
							RT.GuardMatchupPlayer = aU.player or RT.GuardMatchupPlayer
							local aV, aW = aP.computeGuardPosition(aU)
							if aV == nil or aW == nil then
								return
							end
							local aX = aM.readFlag("GuardMode", "Legit")
							if aX == "Blatant" then
								local aY = _CF.lookAt(_vn(aV.X, aS.Position.Y, aV.Z), _vn(aW.X, aS.Position.Y, aW.Z))
								aS.CFrame = aY
								return
							end
							if not aP.ensureMovers(aS) then
								return
							end
							local aY = _vn(aV.X - aS.Position.X, 0, aV.Z - aS.Position.Z)
							local aZ = aY.Magnitude
							local a0 = _mx(aT.WalkSpeed, 18)
							if aM.readFlag("GuardAutoFace", _T) and RT.GuardAlign ~= nil then
								aT.AutoRotate = _F
								RT.GuardAlign.Enabled = _T
								RT.GuardAlign.CFrame = _CF.lookAt(aS.Position, _vn(aW.X, aS.Position.Y, aW.Z))
							end
							if aZ > 0.4 and RT.GuardBV ~= nil then
								local a1 = _mn(a0 * 1.15, aZ * 10)
								RT.GuardBV.MaxForce = _vn(25000, 0, 25000)
								RT.GuardBV.Velocity = aY.Unit * a1
							elseif RT.GuardBV ~= nil then
								RT.GuardBV.MaxForce = _vn(0, 0, 0)
								RT.GuardBV.Velocity = _vn(0, 0, 0)
							end
						end
						function aP.clearMatchupLock()
							RT.GuardMatchupPlayer = nil
							aM.notify("Guard", "Matchup lock cleared", 2.5, "Info")
						end
						function aQ.dispatchBlock(aS)
							local aT = os.clock()
							local aU = _mx(_tn(aM.readFlag("BlockCooldownMs", 450)) or 450, 100) / 1000
							if (aT - (RT.LastBlockAt or 0)) < aU then
								return _F
							end
							RT.LastBlockAt = aT
							local aV = _F
							if aM.readFlag("AutoBlockRemoteDispatch", _T) then
								local aW = aN.fireAction("BlockStart")
								local aX = aN.fireAction("BlockBall")
								aV = aW or aX
							end
							if aD ~= nil then
								_pc(function()
									aD:SendKeyEvent(_T, Enum.KeyCode.Space, _F, game)
									_tkd(0.05, function()
										if aD ~= nil then
											_pc(function()
												aD:SendKeyEvent(_F, Enum.KeyCode.Space, _F, game)
											end)
										end
									end)
								end)
							end
							local aW = aM.getCharacter(aG)
							if aW ~= nil then
								local aX = aS and aS.root
								local aY = aM.getRoot(aG)
								if aY ~= nil and aX ~= nil then
									local aZ = _vn(aX.Position.X, aY.Position.Y, aX.Position.Z)
									if (aZ - aY.Position).Magnitude > 0.2 and aM.readFlag("GuardAutoFace", _T) then
										aY.CFrame = _CF.lookAt(aY.Position, aZ)
									end
								end
							end
							return aV or _T
						end
						function aQ.dispatchSteal(aS)
							local aT = os.clock()
							local aU = _mx(_tn(aM.readFlag("StealCooldownMs", 350)) or 350, 100) / 1000
							if (aT - (RT.LastStealAt or 0)) < aU then
								return _F
							end
							local aV = aM.getCharacter(aG)
							if aV ~= nil and aO.playerHasBall(aG, aV) then
								return _F
							end
							if aS ~= nil and aS.character ~= nil then
								if
									aM.safeGetAttribute(aS.character, "Guarding") == _T
									and aM.safeGetAttribute(aS.character, "Block") == _T
								then
									return _F
								end
							end
							RT.LastStealAt = aT
							if aM.readFlag("AutoBlockRemoteDispatch", _T) then
								aN.fireAction("Reach")
							end
							if aD ~= nil then
								_pc(function()
									aD:SendKeyEvent(_T, Enum.KeyCode.F, _F, game)
									_tkd(0.04, function()
										if aD ~= nil then
											_pc(function()
												aD:SendKeyEvent(_F, Enum.KeyCode.F, _F, game)
											end)
										end
									end)
								end)
							end
							return _T
						end
						function aQ.dispatchIntercept(aS)
							local aT = os.clock()
							if (aT - (RT.LastInterceptAt or 0)) < 0.45 then
								return _F
							end
							local aU = aM.getCharacter(aG)
							if aU ~= nil then
								if
									aM.safeGetAttribute(aU, "Reaching") == _T
									or aM.safeGetAttribute(aU, "Intercepting") == _T
									or aO.playerHasBall(aG, aU)
								then
									return _F
								end
							end
							RT.LastInterceptAt = aT
							local aV = aN.getAnimationTrack("InterceptPass")
							if aV ~= nil then
								_pc(function()
									local aW = aV:GetMarkerReachedSignal("Intercept")
									if aW ~= nil then
										local aX = nil
										aX = aW:Connect(function()
											if aX ~= nil then
												_pc(function()
													aX:Disconnect()
												end)
											end
											aN.fireAction("Intercept")
										end)
									end
									aV:Play(0.3)
									_tkd(0.8, function()
										_pc(function()
											if aV.IsPlaying then
												aV:Stop(0.1)
											end
										end)
									end)
								end)
							else
								aN.fireAction("Intercept")
							end
							local aW = aM.getHumanoid(aG)
							if aW ~= nil and aS ~= nil and aS.Parent ~= nil then
								_pc(function()
									aW:MoveTo(aS.Position)
								end)
							end
							return _T
						end
						function aQ.watchBallOrCharPart(aS)
							if aS == nil or RT.BlockWatch[aS] ~= nil then
								return
							end
							if not aM.safeIsA(aS, "BasePart") and not aM.safeIsA(aS, "Model") then
								return
							end
							local aT = {}
							local function aU()
								if RT.Unloaded or not aM.readFlag("AutoBlock", _F) then
									return
								end
								if aM.readFlag("AutoGuard", _F) and not aR() then
									return
								end
								local aV = aM.safeGetAttribute(aS, "ActiveShot") == _T
								local aW = aM.safeGetAttribute(aS, "Blockable") == _T
								local aX = aM.safeGetAttribute(aS, "IsDunking") == _T
								if aV or aW or aX then
									local aY = aM.getRoot(aG)
									local aZ = aM.safeIsA(aS, "BasePart") and aS
										or aM.safeFindFirstChild(aS, "HumanoidRootPart", _F)
									if aY ~= nil and aZ ~= nil then
										local a0 = _tn(aM.readFlag("BlockRange", 14)) or 14
										if (aZ.Position - aY.Position).Magnitude <= a0 then
											aQ.dispatchBlock({ root = aZ, character = aS })
										end
									end
								end
							end
							local function aV()
								if RT.Unloaded or not aM.readFlag("AutoIntercept", _F) then
									return
								end
								if aM.safeGetAttribute(aS, "Passing") == _T and aM.safeIsA(aS, "BasePart") then
									local aW = aM.getRoot(aG)
									if aW ~= nil then
										local aX = _tn(aM.readFlag("InterceptRange", 18)) or 18
										if (aS.Position - aW.Position).Magnitude <= aX then
											aQ.dispatchIntercept(aS)
										end
									end
								end
							end
							_pc(function()
								_tin(aT, aS:GetAttributeChangedSignal("ActiveShot"):Connect(aU))
							end)
							_pc(function()
								_tin(aT, aS:GetAttributeChangedSignal("Blockable"):Connect(aU))
							end)
							_pc(function()
								_tin(aT, aS:GetAttributeChangedSignal("Passing"):Connect(aV))
							end)
							if #aT > 0 then
								RT.BlockWatch[aS] = aT
							end
						end
						function aQ.clearBlockWatchers()
							for aS, aT in _pr(RT.BlockWatch) do
								aM.safeDisconnectList(aT)
								RT.BlockWatch[aS] = nil
							end
						end
						function aQ.step(dt)
							if RT.Unloaded then
								return
							end
							local aS = aM.getRoot(aG)
							local aT = aM.getHumanoid(aG)
							if aS == nil or aT == nil then
								return
							end
							local aU = os.clock()
							local aV = aM.readFlag("AutoGuard", _F)
							local aW = aV and aR()
							if aM.readFlag("GuardSmoothRenderStep", _F) then
								aP.setRenderStepActive(aW)
							else
								if RT.GuardMoveBound then
									aP.setRenderStepActive(_F)
								end
								if aW then
									local aX = aO.findTargetOpponent(45)
									if aX ~= nil and aX.root ~= nil then
										RT.GuardMatchupPlayer = aX.player or RT.GuardMatchupPlayer
										local aY, aZ = aP.computeGuardPosition(aX)
										if aY ~= nil and aZ ~= nil then
											if aM.readFlag("GuardMode", "Legit") == "Blatant" then
												aS.CFrame = _CF.lookAt(
													_vn(aY.X, aS.Position.Y, aY.Z),
													_vn(aZ.X, aS.Position.Y, aZ.Z)
												)
											else
												local a0 = _mx(_tn(aM.readFlag("GuardReactionMs", 120)) or 120, 0)
													/ 1000
												if (aU - (RT.LastGuardReactAt or 0)) >= a0 then
													RT.LastGuardReactAt = aU
													_pc(function()
														aT:MoveTo(aY)
													end)
												end
											end
										end
									end
								end
							end
							if aM.readFlag("AutoBlock", _F) and (not aV or aW) then
								local aX = _tn(aM.readFlag("BlockRange", 14)) or 14
								local aY = aM.readFlag("BlockOnlyMatchup", _T)
								local aZ = aY and "Matchup Lock" or "Ball Carrier"
								local a0 = aO.findTargetOpponent(aX, aZ)
								if a0 ~= nil and a0.character ~= nil and a0.dist <= aX then
									local ch = a0.character
									local a1 = aM.safeGetAttribute(ch, "ActiveShot") == _T
										or aM.safeGetAttribute(ch, "IsDunking") == _T
										or aM.safeGetAttribute(ch, "Blockable") == _T
									if a1 then
										aQ.dispatchBlock(a0)
									end
								end
							end
							if aM.readFlag("AutoSteal", _F) and (not aV or aW) then
								local aX = _tn(aM.readFlag("StealRange", 9)) or 9
								local aY = aM.readFlag("AutoStealMatchupOnly", _F) and "Matchup Lock" or "Ball Carrier"
								local aZ = aO.findTargetOpponent(aX, aY)
								if aZ ~= nil and aZ.dist <= aX then
									aQ.dispatchSteal(aZ)
								end
							end
							if aM.readFlag("AutoIntercept", _F) then
								local aX = _tn(aM.readFlag("InterceptRange", 18)) or 18
								for _, aY in _ip(aO.getAlleyOrReboundBalls()) do
									if aY ~= nil and aY.Parent ~= nil then
										local aZ = aM.safeGetAttribute(aY, "CurrentOwner")
										if aZ == nil or aZ == "" then
											local a0 = (aY.Position - aS.Position).Magnitude
											if a0 <= aX then
												aQ.dispatchIntercept(aY)
												break
											end
										end
									end
								end
							end
						end
					end
					do
						local aM = aL.Helpers
						local aN = aL.Court
						local aO = aL.Hooks
						local aP = aL.Ball
						local aQ = aL.Body
						local RT = aL.Runtime
						local aR = { Ankle = _T, Ankles = _T, Fall = _T }
						local aS = { Push = _T, Pushed = _T, Shove = _T }
						local aT = { Clamp = _T, Screen = _T, BoxOut = _T }
						function aP.clearCooldown()
							local aU = aM.getCharacter(aG)
							if aU ~= nil and aM.safeGetAttribute(aU, "BallCooldown") == _T then
								aM.safeSetAttribute(aU, "BallCooldown", _F)
							end
							if aG ~= nil and aM.safeGetAttribute(aG, "BallCooldown") == _T then
								aM.safeSetAttribute(aG, "BallCooldown", _F)
							end
						end
						function aP.stepMagnet(dt)
							if RT.Unloaded then
								return
							end
							local aU = aM.readFlag("BallMagnet", _F)
							local aV = aM.readFlag("FastDribbles", _F)
							if (aU or aV) and aM.readFlag("BallCooldownBypass", _T) then
								aP.clearCooldown()
							end
							if not aU then
								return
							end
							local aW = aM.getRoot(aG)
							if aW == nil then
								return
							end
							local aX = _mx(_tn(aM.readFlag("BallMagnetRange", 18)) or 18, 4)
							local aY = _mc(_tn(aM.readFlag("MagnetStrength", 45)) or 45, 5, 150)
							local aZ = aM.readFlag("BallMagnetMode", "Pull")
							local a0 = aM.resolveGlobal("firetouchinterest")
							for _, a1 in _ip(aN.getAllBalls()) do
								if a1 ~= nil and a1.Parent ~= nil then
									local a2 = aM.safeGetAttribute(a1, "CurrentOwner")
									if a2 == nil or a2 == "" then
										local a3 = aW.Position - a1.Position
										local a4 = a3.Magnitude
										if a4 <= aX and a4 > 0.4 then
											if aZ == "TouchInterest" and type(a0) == "function" then
												_pc(a0, aW, a1, 0)
												_pc(a0, aW, a1, 1)
											elseif aZ == "Velocity" then
												local a5 = aM.safeGetLinearVelocity(a1)
												local a6 = a3.Unit
												local a7 = a6 * aY + _vn(0, a5.Y * 0.25, 0)
												aM.safeSetLinearVelocity(a1, a7)
											else
												local a5 = _mn(a4, aY * _mx(dt or 0.016, 0.016) * 1.8)
												_pc(function()
													a1.CFrame = a1.CFrame + a3.Unit * a5
												end)
											end
										end
									end
								end
							end
						end
						function aP.applyReach(aU)
							local aV = _mc(_tn(aU) or _tn(aM.readFlag("ReachMult", 1.0)) or 1.0, 1.0, 3.5)
							if aG ~= nil then
								aM.safeSetAttribute(aG, "HoopsReachMult", aV)
							end
							local aW = aM.getCharacter(aG)
							if aW == nil then
								return
							end
							aM.safeSetAttribute(aW, "ReachMult", aV)
							local aX = { "Reach", "ReachLeft", "ReachRight", "StealHitbox", "BlockHitbox" }
							for _, aY in _ip(aX) do
								local aZ = aM.safeFindFirstChild(aW, aY, _T)
								if aZ ~= nil and aM.safeIsA(aZ, "BasePart") then
									if RT.ReachOrig[aZ] == nil then
										RT.ReachOrig[aZ] = aZ.Size
									end
									local a0 = RT.ReachOrig[aZ]
									if aV <= 1.01 then
										aZ.Size = a0
									else
										aZ.Size = a0 * aV
									end
								end
							end
						end
						function aP.restoreReach()
							for aU, aV in _pr(RT.ReachOrig) do
								if aU ~= nil and aU.Parent ~= nil then
									_pc(function()
										aU.Size = aV
									end)
								end
								RT.ReachOrig[aU] = nil
							end
							if aG ~= nil then
								aM.safeSetAttribute(aG, "HoopsReachMult", 1.0)
							end
						end
						local function aU(aV)
							if not aM.safeIsA(aV, "BasePart") then
								return _F
							end
							if aM.safeGetAttribute(aV, "OOB") ~= nil then
								return _T
							end
							local aW = _slw(_ts(aV.Name or ""))
							if aW:find("oob", 1, _T) or aW:find("outofbounds", 1, _T) or aW:find("boundary", 1, _T) then
								return _T
							end
							return _F
						end
						function aP.processOOBPart(aV, aW)
							if aV == nil or not aU(aV) then
								return
							end
							local aX = aM.readFlag("AntiOOBMode", "CanTouch + Attr")
							if aW then
								if aX ~= "Attr Only" then
									if RT.OOBTouchOrig[aV] == nil then
										_pc(function()
											RT.OOBTouchOrig[aV] = aV.CanTouch
										end)
									end
									_pc(function()
										aV.CanTouch = _F
									end)
								end
								local aY = aM.safeGetAttribute(aV, "OOB")
								if aY == _T then
									RT.OOBCleared[aV] = _T
									aM.safeSetAttribute(aV, "OOB", _F)
								end
							else
								if RT.OOBTouchOrig[aV] ~= nil then
									local aY = RT.OOBTouchOrig[aV]
									_pc(function()
										if aV.Parent ~= nil then
											aV.CanTouch = aY
										end
									end)
									RT.OOBTouchOrig[aV] = nil
								end
								if RT.OOBCleared[aV] then
									if aV.Parent ~= nil then
										aM.safeSetAttribute(aV, "OOB", _T)
									end
									RT.OOBCleared[aV] = nil
								end
							end
						end
						function aP.applyAntiOOB(aV)
							local aW = nil
							if aV then
								aW = aL.Remotes.getSettingsModule()
								if type(aW) == "table" and type(aW.GetOobParts) == "function" then
									local aX, aY = _pc(aW.GetOobParts, aW)
									if aX and type(aY) == "table" then
										for _, aZ in _ip(aY) do
											aP.processOOBPart(aZ, _T)
										end
									end
								end
							end
							if aV then
								if workspace ~= nil then
									local aX, aY = _pc(function()
										return workspace:GetDescendants()
									end)
									if aX and type(aY) == "table" then
										for _, aZ in _ip(aY) do
											aP.processOOBPart(aZ, _T)
										end
									end
								end
								if RT.OOBWatchConn == nil and workspace ~= nil then
									RT.OOBWatchConn = aM.safeConnect(workspace, "DescendantAdded", function(aX)
										if not RT.Unloaded and aM.readFlag("AntiOOB", _F) then
											aP.processOOBPart(aX, _T)
										end
									end)
								end
							else
								if RT.OOBWatchConn ~= nil then
									_pc(function()
										RT.OOBWatchConn:Disconnect()
									end)
									RT.OOBWatchConn = nil
								end
								for aX, aY in _pr(RT.OOBTouchOrig) do
									if aX ~= nil and aX.Parent ~= nil then
										_pc(function()
											aX.CanTouch = aY
										end)
									end
									RT.OOBTouchOrig[aX] = nil
								end
								for aX in _pr(RT.OOBCleared) do
									if aX ~= nil and aX.Parent ~= nil then
										aM.safeSetAttribute(aX, "OOB", _T)
									end
									RT.OOBCleared[aX] = nil
								end
							end
						end
						function aQ.stepStamina()
							if RT.Unloaded then
								return
							end
							local aV = aM.readFlag("InfStamina", _F)
							if not aV then
								return
							end
							local aW = aM.getCharacter(aG)
							local aX = aM.getHumanoid(aG)
							if aW ~= nil then
								local aY = _tn(aM.safeGetAttribute(aW, "MaxStamina")) or 100
								local bv = aL.Remotes.getBaseValuesModule()
								if type(bv) == "table" and _tn(_rg(bv, "MaxStamina")) ~= nil then
									aY = _tn(_rg(bv, "MaxStamina")) or aY
								end
								if aM.safeGetAttribute(aW, "Stamina") ~= aY then
									aM.safeSetAttribute(aW, "Stamina", aY)
								end
								if aM.safeGetAttribute(aW, "Tired") == _T then
									aM.safeSetAttribute(aW, "Tired", _F)
								end
								if aX ~= nil and aM.safeGetAttribute(aW, "Sprinting") == _T then
									local aZ = 20
									if not aM.readFlag("WalkSpeedEnabled", _F) and aX.WalkSpeed < aZ then
										aX.WalkSpeed = aZ
									end
								end
							end
							if aG ~= nil then
								aM.safeSetAttribute(aG, "HoopsInfStamina", _T)
							end
						end
						function aQ.cleanseInjectedMover(aV)
							if aV == nil then
								return
							end
							local aW = aM.safeIsA(aV, "BodyVelocity")
								or aM.safeIsA(aV, "BodyGyro")
								or aM.safeIsA(aV, "BodyPosition")
								or aM.safeIsA(aV, "AlignPosition")
							if not aW then
								return
							end
							local aX = _ts(aV.Name or "")
							if aX:sub(1, 5) == "Hoops" then
								return
							end
							local aY = _F
							if aM.readFlag("AntiAnkleBreak", _F) and aR[aX] then
								aY = _T
							elseif aM.readFlag("AntiPush", _F) and aS[aX] then
								aY = _T
							elseif aM.readFlag("AntiClamp", _F) and aM.readFlag("AntiClampDeep", _T) and aT[aX] then
								aY = _T
							end
							if aY then
								task.defer(function()
									if aV ~= nil and aV.Parent ~= nil then
										_pc(function()
											aV:Destroy()
										end)
									end
								end)
							end
						end
						function aQ.stepAntiBodyDisruptions()
							if RT.Unloaded then
								return
							end
							local aV = aM.getCharacter(aG)
							local aW = aM.getHumanoid(aG)
							local aX = aM.readFlag("AntiAnkleBreak", _F)
							local aY = aM.readFlag("AntiPush", _F)
							local aZ = aM.readFlag("AntiClamp", _F) and aM.readFlag("AntiClampDeep", _T)
							if aV ~= nil then
								if aX and aM.safeGetAttribute(aV, "Ankles") == _T then
									aM.safeSetAttribute(aV, "Ankles", _F)
									if aW ~= nil then
										if aW.PlatformStand then
											aW.PlatformStand = _F
										end
										if aW.Sit then
											aW.Sit = _F
										end
									end
								end
								if aY and aM.safeGetAttribute(aV, "Pushed") == _T then
									aM.safeSetAttribute(aV, "Pushed", _F)
								end
								if aZ and aM.safeGetAttribute(aV, "Clamped") == _T then
									aM.safeSetAttribute(aV, "Clamped", _F)
								end
								if aX or aY or aZ then
									local a0 = aM.getRoot(aG)
									if a0 ~= nil then
										local a1, a2 = _pc(function()
											return a0:GetChildren()
										end)
										if a1 and type(a2) == "table" then
											for _, a3 in _ip(a2) do
												aQ.cleanseInjectedMover(a3)
											end
										end
									end
								end
							end
							if aZ and az ~= nil then
								local a0, a1 = _pc(function()
									return az:GetPlayers()
								end)
								if a0 and type(a1) == "table" then
									for _, a2 in _ip(a1) do
										if aM.isValidEnemy(a2) then
											local a3 = aM.getCharacter(a2)
											if
												a3 ~= nil
												and (
													aM.safeGetAttribute(a3, "Screening") == _T
													or aM.safeGetAttribute(a3, "Clamping") == _T
												)
											then
												local a4 = aM.safeFindFirstChild(a3, "HumanoidRootPart", _F)
												if a4 ~= nil then
													if RT.ClampOrig[a4] == nil then
														_pc(function()
															RT.ClampOrig[a4] = a4.CanCollide
														end)
													end
													_pc(function()
														a4.CanCollide = _F
													end)
												end
											end
										end
									end
								end
							elseif next(RT.ClampOrig) ~= nil then
								aQ.restoreClamps()
							end
						end
						function aQ.restoreClamps()
							for aV, aW in _pr(RT.ClampOrig) do
								if aV ~= nil and aV.Parent ~= nil then
									_pc(function()
										aV.CanCollide = aW
									end)
								end
								RT.ClampOrig[aV] = nil
							end
						end
						function aQ.isDisruptiveAnimId(aV)
							if type(aV) ~= "string" or aV == "" then
								return _F, nil
							end
							local aW = _slw(aV)
							if
								aM.readFlag("AntiAnkleBreak", _F)
								and (aW:find("ankle", 1, _T) or aW:find("fall", 1, _T) or aW:find("trip", 1, _T))
							then
								return _T, "ankle"
							end
							if
								aM.readFlag("AntiPush", _F)
								and (aW:find("push", 1, _T) or aW:find("shove", 1, _T) or aW:find("stagger", 1, _T))
							then
								return _T, "push"
							end
							return _F, nil
						end
						function aQ.bindCharacter(aV)
							aM.safeDisconnectList(RT.CharConns)
							if aV == nil then
								return
							end
							aM.safeConnect(aV, "DescendantAdded", function(aW)
								if RT.Unloaded then
									return
								end
								aQ.cleanseInjectedMover(aW)
								if aM.safeIsA(aW, "Tool") then
									aM.safeConnect(aW, "Activated", function()
										if RT.Unloaded then
											return
										end
										if aM.readFlag("DribbleGlide", _F) then
											aL.Dribble.triggerGlide(_F)
										end
									end, RT.CharConns)
								end
							end, RT.CharConns)
							local aW = aM.safeFindFirstChildOfClass(aV, "Humanoid")
							if aW ~= nil then
								aM.safeConnect(aW, "StateChanged", function(aX, aY)
									if RT.Unloaded then
										return
									end
									if aM.readFlag("AntiAnkleBreak", _F) then
										if
											aY == Enum.HumanoidStateType.PlatformStanding
											or aY == Enum.HumanoidStateType.FallingDown
										then
											_pc(function()
												aW.PlatformStand = _F
												aW:ChangeState(Enum.HumanoidStateType.Running)
											end)
										end
									end
								end, RT.CharConns)
								local aX = aM.safeFindFirstChildWhichIsA(aW, "Animator")
								if aX ~= nil then
									aM.safeConnect(aX, "AnimationPlayed", function(aY)
										if RT.Unloaded or aY == nil then
											return
										end
										local aZ = nil
										_pc(function()
											aZ = aY.Animation
										end)
										local a0 = aZ and _ts(aZ.AnimationId or "") or ""
										local a1 = aZ and _ts(aZ.Name or "") or ""
										local a2 = aQ.isDisruptiveAnimId(a0) or aQ.isDisruptiveAnimId(a1)
										if a2 then
											_pc(function()
												aY:Stop(0)
											end)
										end
									end, RT.CharConns)
								end
							end
							local aX = _tn(aM.readFlag("ReachMult", 1.0)) or 1.0
							if aX > 1.01 then
								aP.applyReach(aX)
							end
							if aM.readFlag("DribbleMoverAutoRepair", _T) then
								local aY = aM.safeFindFirstChild(aV, "HumanoidRootPart", _F)
								if aY ~= nil then
									aL.Dribble.repairMover(aY)
								end
							end
						end
						function aP.step(dt)
							if RT.Unloaded then
								return
							end
							aP.stepMagnet(dt)
							aQ.stepStamina()
							aQ.stepAntiBodyDisruptions()
							if aM.readFlag("AntiOOB", _F) and (os.clock() - (RT.LastOOBScanAt or 0)) >= 4.0 then
								RT.LastOOBScanAt = os.clock()
								aP.applyAntiOOB(_T)
							end
						end
					end
					do
						local aM = aL.Helpers
						local aN = aL.Hooks
						local aO = aL.Dribble
						local aP = aL.Guard
						local aQ = aL.Defense
						local aR = aL.Ball
						local aS = aL.Body
						local aT = aL.Court
						local aU = aL.Sync
						local UI = aL.UI
						local RT = aL.Runtime
						local function aV(aW)
							if not at or type(at.Options) ~= "table" then
								return _F
							end
							return at.Options[aW] == nil and (not at.Toggles or at.Toggles[aW] == nil)
						end
						local function aW(aX, aY)
							av[aX] = aY
							aL.State[aX] = aY
						end
						local function aX(aY, aZ, a0)
							if aY == nil or not aV(aZ) then
								return nil
							end
							local cb = a0.Callback
							local a1 = {
								Text = a0.Text or aZ,
								Description = a0.Description,
								Default = a0.Default == _T,
								Callback = function(a2)
									aW(aZ, a2 == _T)
									if type(cb) == "function" then
										aM.safeExec("Toggle_" .. aZ, cb, a2 == _T)
									end
								end,
							}
							return aY:AddToggle(aZ, a1)
						end
						local function aY(aZ, a0, a1)
							if aZ == nil or not aV(a0) then
								return nil
							end
							local cb = a1.Callback
							local a2 = _tn(a1.Default) or _tn(a1.Min) or 0
							local a3 = {
								Text = a1.Text or a0,
								Description = a1.Description,
								Default = a2,
								Min = a1.Min or 0,
								Max = a1.Max or 100,
								Rounding = a1.Rounding,
								Decimals = a1.Decimals,
								Suffix = a1.Suffix,
								Callback = function(a4)
									local a5 = _tn(a4) or a2
									aW(a0, a5)
									if type(cb) == "function" then
										aM.safeExec("Slider_" .. a0, cb, a5)
									end
								end,
							}
							return aZ:AddSlider(a0, a3)
						end
						local function aZ(a0, a1, a2)
							if a0 == nil or not aV(a1) then
								return nil
							end
							local cb = a2.Callback
							local a3 = {
								Text = a2.Text or a1,
								Description = a2.Description,
								Values = a2.Values or {},
								Default = a2.Default,
								Multi = a2.Multi,
								Callback = function(a4)
									aW(a1, a4)
									if type(cb) == "function" then
										aM.safeExec("Dropdown_" .. a1, cb, a4)
									end
								end,
							}
							return a0:AddDropdown(a1, a3)
						end
						function aU.attachBootstrapListeners()
							aM.bindControlChanged("FastDribbles", function(a0)
								aW("FastDribbles", a0 == _T)
								if a0 then
									aO.clearCooldowns()
								end
							end)
							aM.bindControlChanged("MaxDribbleAccuracy", function(a0)
								aW("MaxDribbleAccuracy", a0 == _T)
								if a0 then
									aN.installHandlesProxy()
								end
							end)
							aM.bindControlChanged("DribbleGlide", function(a0)
								aW("DribbleGlide", a0 == _T)
								if a0 then
									aO.bindInputs()
								end
							end)
							aM.bindControlChanged("GlideSpeed", function(a0)
								aW("GlideSpeed", _tn(a0) or 24)
							end)
							aM.bindControlChanged("GlideDelayMs", function(a0)
								aW("GlideDelayMs", _tn(a0) or 60)
							end)
							aM.bindControlChanged("GameplaySpeedMods", function(a0)
								aW("GameplaySpeedMods", a0 == _T)
								aN.syncBaseValues()
							end)
							aM.bindControlChanged("DribbleSpeed", function(a0)
								aW("DribbleSpeed", _tn(a0) or 15.8)
								aN.syncBaseValues()
							end)
							aM.bindControlChanged("MovingShotSpeed", function(a0)
								aW("MovingShotSpeed", _tn(a0) or 7.5)
								aN.syncBaseValues()
							end)
							aM.bindControlChanged("DriftSpeed", function(a0)
								aW("DriftSpeed", _tn(a0) or 4.1)
								aN.syncBaseValues()
							end)
							aM.bindControlChanged("AutoGuard", function(a0)
								aW("AutoGuard", a0 == _T)
								if not a0 then
									aP.setRenderStepActive(_F)
									aP.releaseMovers()
								elseif aM.readFlag("GuardSmoothRenderStep", _F) then
									aP.setRenderStepActive(_T)
								end
							end)
							aM.bindControlChanged("GuardMode", function(a0)
								aW("GuardMode", a0)
							end)
							aM.bindControlChanged("GuardDistance", function(a0)
								aW("GuardDistance", _tn(a0) or 6.5)
							end)
							aM.bindControlChanged("GuardReactionMs", function(a0)
								aW("GuardReactionMs", _tn(a0) or 120)
							end)
							aM.bindControlChanged("Teamcheck", function(a0)
								aW("Teamcheck", a0 == _T)
							end)
							aM.bindControlChanged("AutoBlock", function(a0)
								aW("AutoBlock", a0 == _T)
								if a0 then
									for _, a1 in _ip(aT.getAllBalls()) do
										aQ.watchBallOrCharPart(a1)
									end
								end
							end)
							aM.bindControlChanged("BlockOnlyMatchup", function(a0)
								aW("BlockOnlyMatchup", a0 == _T)
							end)
							aM.bindControlChanged("BlockRange", function(a0)
								aW("BlockRange", _tn(a0) or 14)
							end)
							aM.bindControlChanged("AutoSteal", function(a0)
								aW("AutoSteal", a0 == _T)
							end)
							aM.bindControlChanged("StealRange", function(a0)
								aW("StealRange", _tn(a0) or 9)
							end)
							aM.bindControlChanged("AutoIntercept", function(a0)
								aW("AutoIntercept", a0 == _T)
							end)
							aM.bindControlChanged("InterceptRange", function(a0)
								aW("InterceptRange", _tn(a0) or 18)
							end)
							aM.bindControlChanged("BallMagnet", function(a0)
								aW("BallMagnet", a0 == _T)
								if a0 and aM.readFlag("BallCooldownBypass", _T) then
									aR.clearCooldown()
								end
							end)
							aM.bindControlChanged("MagnetStrength", function(a0)
								aW("MagnetStrength", _tn(a0) or 45)
							end)
							aM.bindControlChanged("ReachMult", function(a0)
								local a1 = _tn(a0) or 1.0
								aW("ReachMult", a1)
								aR.applyReach(a1)
							end)
							aM.bindControlChanged("AntiOOB", function(a0)
								aW("AntiOOB", a0 == _T)
								aR.applyAntiOOB(a0 == _T)
							end)
							aM.bindControlChanged("InfStamina", function(a0)
								aW("InfStamina", a0 == _T)
								aN.syncBaseValues()
								if a0 then
									aS.stepStamina()
								end
							end)
							aM.bindControlChanged("AntiAnkleBreak", function(a0)
								aW("AntiAnkleBreak", a0 == _T)
								if a0 then
									aS.stepAntiBodyDisruptions()
								end
							end)
							aM.bindControlChanged("AntiPush", function(a0)
								aW("AntiPush", a0 == _T)
								if a0 then
									aS.stepAntiBodyDisruptions()
								end
							end)
							aM.bindControlChanged("AntiClamp", function(a0)
								aW("AntiClamp", a0 == _T)
								if not a0 then
									aS.restoreClamps()
								else
									aS.stepAntiBodyDisruptions()
								end
							end)
						end
						function UI.buildControls()
							local a0 = au.DribbleTab or as.DribbleTab
							local a1 = au.GuardTab or as.GuardTab
							local a2 = au.BallTab or as.BallTab
							if a0 ~= nil and type(a0.AddGroupbox) == "function" then
								local a3 = a0:AddGroupbox("Dribble Calibration & Recovery", "sliders")
								aY(a3, "GlideDistance", {
									Text = "Glide Burst Distance",
									Description = "Target travel distance per Z/X/C dribble glide burst",
									Default = aM.readFlag("GlideDistance", 8),
									Min = 3,
									Max = 20,
									Rounding = 0,
									Suffix = " studs",
									Callback = function(a4)
										aW("GlideDistance", a4)
									end,
								})
								aZ(a3, "GlideDirectionMode", {
									Text = "Glide Direction Source",
									Description = "Selects whether glide follows movement, velocity, or look vector",
									Values = { "Move Direction", "Velocity", "Look Vector" },
									Default = aM.readFlag("GlideDirectionMode", "Move Direction"),
									Callback = function(a4)
										aW("GlideDirectionMode", a4)
									end,
								})
								aX(a3, "DribbleComboWindowFix", {
									Text = "Restore Combo Window (0.2s)",
									Description = "Fixes 0.4s combo window that drops rapid dribble inputs",
									Default = aM.readFlag("DribbleComboWindowFix", _F),
									Callback = function(a4)
										if a4 then
											aN.restoreComboWindow()
										end
									end,
								})
								aX(a3, "DribbleMoverAutoRepair", {
									Text = "Auto-Repair Dribble Mover",
									Description = "Keeps AlignOrientation and BodyVelocity movers healthy after respawns",
									Default = aM.readFlag("DribbleMoverAutoRepair", _T),
									Callback = function(a4)
										if a4 then
											aO.repairMover(aM.getRoot(aG))
										else
											aO.destroyMovers()
										end
									end,
								})
								aX(a3, "BaseValuesSpeedSync", {
									Text = "Sync BaseValues Table",
									Description = "Applies speed multipliers directly to GlobalModules.BaseValues",
									Default = aM.readFlag("BaseValuesSpeedSync", _T),
									Callback = function(a4)
										if a4 then
											aN.syncBaseValues()
										else
											aN.restoreBaseValues()
										end
									end,
								})
								a3:AddButton({
									Text = "Repair Dribble Mover Now",
									Callback = function()
										local ok = aO.repairMover(aM.getRoot(aG))
										aM.notify(
											"Dribble Mover",
											ok and "Dribble mover repaired on HumanoidRootPart"
												or "No character root available",
											2.5,
											ok and "Success" or "Warning"
										)
									end,
								})
								a3:AddButton({
									Text = "Restore Combo Window Now",
									Callback = function()
										local a4 = aN.restoreComboWindow()
										if a4 == 0 then
											aM.notify(
												"Dribble Combo",
												"No oversized ComboWindow table found (already 0.2s or idle)",
												2.5,
												"Info"
											)
										end
									end,
								})
								a3:AddButton({
									Text = "Reset Speed Defaults",
									Callback = function()
										aO.resetSpeedDefaults()
									end,
								})
								UI.DribbleStatusLabel = a3:AddLabel("Dribble Proxy: idle | Blocked: 0")
							end
							if a1 ~= nil and type(a1.AddGroupbox) == "function" then
								local a3 = a1:AddGroupbox("Guard Targeting & Timing", "crosshair")
								aZ(a3, "GuardTargetMode", {
									Text = "Guard Target Mode",
									Description = "Choose whether Auto Guard prioritizes the ball carrier, closest player, or locked matchup",
									Values = { "Ball Carrier", "Closest Enemy", "Matchup Lock" },
									Default = aM.readFlag("GuardTargetMode", "Ball Carrier"),
									Callback = function(a4)
										aW("GuardTargetMode", a4)
									end,
								})
								aZ(a3, "GuardActivationMode", {
									Text = "Guard Activation",
									Description = "Hold Key requires G (or bound key); Always Active tracks whenever Auto Guard is enabled",
									Values = { "Hold Key", "Always Active" },
									Default = aM.readFlag("GuardActivationMode", "Hold Key"),
									Callback = function(a4)
										aW("GuardActivationMode", a4)
									end,
								})
								aX(a3, "GuardLeadPrediction", {
									Text = "Lead Target Velocity",
									Description = "Compensates guard position using opponent velocity and ping",
									Default = aM.readFlag("GuardLeadPrediction", _T),
									Callback = function(a4)
										aW("GuardLeadPrediction", a4)
									end,
								})
								aX(a3, "GuardAutoFace", {
									Text = "Auto Face Opponent",
									Description = "Keeps your character oriented toward the guarded player",
									Default = aM.readFlag("GuardAutoFace", _T),
									Callback = function(a4)
										aW("GuardAutoFace", a4)
									end,
								})
								aX(a3, "GuardSmoothRenderStep", {
									Text = "Smooth RenderStep Guarding",
									Description = "Binds HoopsGuardMove to RenderStepped using AlignOrientation + BodyVelocity",
									Default = aM.readFlag("GuardSmoothRenderStep", _F),
									Callback = function(a4)
										if not a4 then
											aP.setRenderStepActive(_F)
										elseif aM.readFlag("AutoGuard", _F) then
											aP.setRenderStepActive(_T)
										end
									end,
								})
								aY(a3, "BlockCooldownMs", {
									Text = "Auto Block Cooldown",
									Default = aM.readFlag("BlockCooldownMs", 450),
									Min = 150,
									Max = 1000,
									Rounding = 0,
									Suffix = " ms",
									Callback = function(a4)
										aW("BlockCooldownMs", a4)
									end,
								})
								aY(a3, "StealCooldownMs", {
									Text = "Auto Steal Cooldown",
									Default = aM.readFlag("StealCooldownMs", 350),
									Min = 150,
									Max = 1000,
									Rounding = 0,
									Suffix = " ms",
									Callback = function(a4)
										aW("StealCooldownMs", a4)
									end,
								})
								aX(a3, "AutoBlockRemoteDispatch", {
									Text = "Dispatch Defense Remotes",
									Description = "Fires EventsPlayer block/reach actions alongside input events",
									Default = aM.readFlag("AutoBlockRemoteDispatch", _T),
									Callback = function(a4)
										aW("AutoBlockRemoteDispatch", a4)
									end,
								})
								aX(a3, "AutoStealMatchupOnly", {
									Text = "Steal Only My Matchup",
									Description = "Restricts Auto Steal to your locked guard matchup",
									Default = aM.readFlag("AutoStealMatchupOnly", _F),
									Callback = function(a4)
										aW("AutoStealMatchupOnly", a4)
									end,
								})
								aX(a3, "SettingsHooksEnabled", {
									Text = "Hook Global Settings",
									Description = "Hooks HasSkill and Teamcheck inside GlobalModules.Settings",
									Default = aM.readFlag("SettingsHooksEnabled", _F),
									Callback = function(a4)
										if a4 then
											aN.installSettingsHooks()
										else
											aN.restoreSettingsAndBallHooks()
										end
									end,
								})
								a3:AddButton({
									Text = "Clear Matchup Lock",
									Callback = function()
										aP.clearMatchupLock()
									end,
								})
								a3:AddButton({
									Text = "Install Settings Hooks",
									Callback = function()
										aN.installSettingsHooks()
									end,
								})
								UI.DefenseStatusLabel = a3:AddLabel("Matchup: none | RenderMove: off")
							end
							if a2 ~= nil and type(a2.AddGroupbox) == "function" then
								local a3 = a2:AddGroupbox("Court, Magnet & Body Extension", "shield")
								aZ(a3, "BallMagnetMode", {
									Text = "Ball Magnet Mode",
									Description = "Pull moves CFrame, Velocity steers ball physics, TouchInterest triggers pickup",
									Values = { "Pull", "Velocity", "TouchInterest" },
									Default = aM.readFlag("BallMagnetMode", "Pull"),
									Callback = function(a4)
										aW("BallMagnetMode", a4)
									end,
								})
								aY(a3, "BallMagnetRange", {
									Text = "Ball Magnet Range",
									Default = aM.readFlag("BallMagnetRange", 18),
									Min = 5,
									Max = 60,
									Rounding = 0,
									Suffix = " studs",
									Callback = function(a4)
										aW("BallMagnetRange", a4)
									end,
								})
								aX(a3, "BallCooldownBypass", {
									Text = "Clear Ball Pickup Cooldown",
									Description = "Clears BallCooldown attribute while Magnet or Fast Dribbles is active",
									Default = aM.readFlag("BallCooldownBypass", _T),
									Callback = function(a4)
										if a4 then
											aR.clearCooldown()
										end
									end,
								})
								aZ(a3, "AntiOOBMode", {
									Text = "Anti-OOB Mode",
									Description = "Controls whether boundary CanTouch, OOB attributes, or both are cleared",
									Values = { "CanTouch + Attr", "Attr Only" },
									Default = aM.readFlag("AntiOOBMode", "CanTouch + Attr"),
									Callback = function(a4)
										aW("AntiOOBMode", a4)
										if aM.readFlag("AntiOOB", _F) then
											aR.applyAntiOOB(_T)
										end
									end,
								})
								aX(a3, "InfStaminaDeep", {
									Text = "Zero BaseValues StaminaCost",
									Description = "Zeroes BaseValues.StaminaCost table while Infinite Stamina is active",
									Default = aM.readFlag("InfStaminaDeep", _T),
									Callback = function()
										aN.syncBaseValues()
									end,
								})
								aX(a3, "AntiClampDeep", {
									Text = "Deep Clamp & Screen Bypass",
									Description = "Strips screen/clamp movers and opponent screen collisions",
									Default = aM.readFlag("AntiClampDeep", _T),
									Callback = function(a4)
										if not a4 then
											aS.restoreClamps()
										end
									end,
								})
								aX(a3, "BallModuleHooksEnabled", {
									Text = "Ball & OOB Module Hooks",
									Description = "Hooks GetAllBalls / GetOobParts in GlobalModules.Settings",
									Default = aM.readFlag("BallModuleHooksEnabled", _F),
									Callback = function(a4)
										if a4 then
											aN.installBallModuleHooks()
										else
											aN.restoreSettingsAndBallHooks()
										end
									end,
								})
								a3:AddButton({
									Text = "Install Ball & OOB Hooks",
									Callback = function()
										aN.installBallModuleHooks()
									end,
								})
								a3:AddButton({
									Text = "Restore Court & Body State",
									Callback = function()
										aR.applyAntiOOB(_F)
										aR.restoreReach()
										aS.restoreClamps()
										aN.restoreBaseValues()
										aM.notify(
											"Court & Body",
											"Restored OOB boundaries, reach, clamps, and BaseValues",
											3,
											"Info"
										)
									end,
								})
								UI.BallCourtStatusLabel = a3:AddLabel("Hoops: 0 | Balls: 0 | Hooks: none")
							end
						end
						function UI.updateTelemetry()
							local a0 = os.clock()
							if (a0 - (RT.LastTelemetryAt or 0)) < 0.4 then
								return
							end
							RT.LastTelemetryAt = a0
							if UI.DribbleStatusLabel ~= nil and type(UI.DribbleStatusLabel.SetText) == "function" then
								local a1 = RT.HandlesProxyInstalled and "active" or "attr-only"
								local a2 = RT.CachedDribbleTable ~= nil and "linked" or "standby"
								_pc(function()
									UI.DribbleStatusLabel:SetText(
										_sf("Proxy: %s | GC: %s | Blocked: %d", a1, a2, _tn(RT.HandlesBlocked) or 0)
									)
								end)
							end
							if UI.DefenseStatusLabel ~= nil and type(UI.DefenseStatusLabel.SetText) == "function" then
								local a1 = "none"
								if RT.GuardMatchupPlayer ~= nil then
									_pc(function()
										a1 = RT.GuardMatchupPlayer.DisplayName or RT.GuardMatchupPlayer.Name
									end)
								end
								_pc(function()
									UI.DefenseStatusLabel:SetText(
										_sf(
											"Matchup: %s | RenderMove: %s",
											_ts(a1),
											RT.GuardMoveBound and "on" or "off"
										)
									)
								end)
							end
							if
								UI.BallCourtStatusLabel ~= nil
								and type(UI.BallCourtStatusLabel.SetText) == "function"
							then
								local a1 = #RT.CachedHoops
								local a2 = #aT.getAllBalls()
								_pc(function()
									UI.BallCourtStatusLabel:SetText(
										_sf("Hoops: %d | Balls: %d | Hooks: %s", a1, a2, _ts(RT.BallHookMode or "none"))
									)
								end)
							end
						end
					end
					do
						local aM = aL.Helpers
						local aN = aL.Remotes
						local aO = aL.Court
						local aP = aL.Hooks
						local aQ = aL.Dribble
						local aR = aL.Guard
						local aS = aL.Defense
						local aT = aL.Ball
						local aU = aL.Body
						local aV = aL.Sync
						local UI = aL.UI
						local RT = aL.Runtime
						local function aW()
							if az ~= nil then
								aM.safeConnect(az, "PlayerRemoving", function(aX)
									if RT.GuardMatchupPlayer == aX then
										RT.GuardMatchupPlayer = nil
									end
								end)
							end
							if aG ~= nil then
								aM.safeConnect(aG, "CharacterAdded", function(aX)
									if RT.Unloaded then
										return
									end
									task.defer(function()
										if not RT.Unloaded then
											aU.bindCharacter(aX)
										end
									end)
								end)
								aM.safeConnect(aG, "Chatted", function(aX)
									if RT.Unloaded or type(aX) ~= "string" then
										return
									end
									if aX == "/hoops_repair" then
										aQ.repairMover(aM.getRoot(aG))
									elseif aX == "/hoops_reset_matchup" then
										aR.clearMatchupLock()
									end
								end)
								local aX = aM.getCharacter(aG)
								if aX ~= nil then
									aU.bindCharacter(aX)
								end
							end
						end
						local function aX()
							S.StepHooks = S.StepHooks or {}
							S.RenderHooks = S.RenderHooks or {}
							S.UnloadHooks = S.UnloadHooks or {}
							_tin(S.StepHooks, {
								name = "HighschoolHoops_DribbleGuardBall_Step",
								fn = function(dt)
									if RT.Unloaded or (at and at.Unloaded) then
										return
									end
									aM.safeExec("DribbleStep", aQ.step, dt)
									aM.safeExec("DefenseStep", aS.step, dt)
									aM.safeExec("BallStep", aT.step, dt)
									aM.safeExec("TelemetryStep", UI.updateTelemetry)
								end,
							})
							_tin(S.RenderHooks, {
								name = "HighschoolHoops_DribbleGuardBall_Render",
								fn = function(dt)
									if RT.Unloaded or (at and at.Unloaded) then
										return
									end
									if aM.readFlag("GuardSmoothRenderStep", _F) and not RT.GuardMoveBound then
										if aM.readFlag("AutoGuard", _F) then
											aR.setRenderStepActive(_T)
										end
									end
								end,
							})
							_tin(S.UnloadHooks, function()
								RT.Unloaded = _T
								for k, v in _pr(aL.State) do
									if type(v) == "boolean" then
										aL.State[k] = _F
									end
								end
								aR.setRenderStepActive(_F)
								aR.destroyMovers()
								aQ.destroyMovers()
								aS.clearBlockWatchers()
								aT.applyAntiOOB(_F)
								aT.restoreReach()
								aU.restoreClamps()
								aP.restoreBaseValues()
								aP.restoreSettingsAndBallHooks()
								aM.safeDisconnectList(RT.CharConns)
								aM.safeDisconnectList(RT.Conns)
								if RT.OOBWatchConn ~= nil then
									_pc(function()
										RT.OOBWatchConn:Disconnect()
									end)
									RT.OOBWatchConn = nil
								end
								if RT.DribbleInputConn ~= nil then
									_pc(function()
										RT.DribbleInputConn:Disconnect()
									end)
									RT.DribbleInputConn = nil
								end
								if type(ay) == "function" then
									_pc(ay, "GameplayExt")
								end
							end)
						end
						UI.buildControls()
						aV.attachBootstrapListeners()
						aQ.bindInputs()
						aW()
						aX()
						aM.safeExec("InitialScan", function()
							aN.scan(_T)
							aO.scanHoops(_T)
							for _, aY in _ip(aO.getAllBalls()) do
								aS.watchBallOrCharPart(aY)
							end
							if aM.readFlag("AntiOOB", _F) then
								aT.applyAntiOOB(_T)
							end
							if aM.readFlag("GameplaySpeedMods", _F) or aM.readFlag("InfStamina", _F) then
								aP.syncBaseValues()
							end
						end)
					end
				end
			end)()
			if type(ar) == "function" then
				ar(aq)
			end
		end
		do
			local ar = (function()
				return function(as)
					if type(as) ~= "table" then
						return
					end
					local at = as.Library
					local au = as.Window
					local av = as.Tabs or {}
					local S = as.S or {}
					local aw = as.State or {}
					local ax = as.Connections or {}
					local ay = _ts(as.CLEAN_SLUG or "Highschool_Hoops")
					local function az(aA)
						if as[aA] ~= nil then
							return as[aA]
						end
						if type(as.Services) == "table" and as.Services[aA] ~= nil then
							return as.Services[aA]
						end
						if game and type(game.GetService) == "function" then
							local ok, aB = _pc(game.GetService, game, aA)
							if ok and aB ~= nil then
								return aB
							end
						end
						return nil
					end
					local aA = az("Players")
					local aB = az("ReplicatedStorage")
					local aC = az("RunService")
					local aD = az("UserInputService")
					local aE = az("TweenService")
					local aF = az("Lighting")
					local aG = az("TeleportService")
					local aH = az("HttpService")
					local aI = az("Stats")
					local aJ = az("GuiService")
					local aK = az("MarketplaceService")
					local aL = az("VirtualUser")
					local aM = az("VirtualInputManager")
					local aN = az("TextService")
					local aO = az("CoreGui")
					local aP = az("ScriptContext")
					local aQ = az("CollectionService")
					local aR = as.LocalPlayer or (aA and aA.LocalPlayer)
					local function aS(aT, aU, aV, aW)
						if at and type(at.Notify) == "function" then
							_pc(function()
								at:Notify({
									Title = _ts(aT or "Katalyst"),
									Description = _ts(aU or ""),
									Type = aV or "Info",
									Time = _tn(aW) or 3,
								})
							end)
						end
					end
					local aT = as.safeCall
						or function(aU, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aV = _pc(fn, ...)
							if not ok then
								aS("Module Notice", _ts(aU) .. ": " .. _ts(aV), "Warning", 2)
							end
							return ok, aV
						end
					local aU = as.getFlag
						or function(aV, aW)
							if type(aw) == "table" and aw[aV] ~= nil then
								return aw[aV]
							end
							local aX = at and at.Flags
							if type(aX) == "table" and aX[aV] ~= nil then
								return aX[aV]
							end
							local aY = at and at.Options and at.Options[aV]
							if type(aY) == "table" and aY.Value ~= nil then
								return aY.Value
							end
							local aZ = at and at.Toggles and at.Toggles[aV]
							if type(aZ) == "table" and aZ.Value ~= nil then
								return aZ.Value
							end
							return aW
						end
					local aV = av.MiscTab or as.MiscTab
					local aW = av.BallTab or as.BallTab
					local aX = av.GuardTab or as.GuardTab
					local aY = av.ShootingTab or as.ShootingTab
					local aZ = av.DribbleTab or as.DribbleTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Connections = S.Connections or ax
					local a0 = as.VisualsServerExt or {}
					as.VisualsServerExt = a0
					a0.ModuleConnections = a0.ModuleConnections or {}
					a0.CleanSlug = ay
					a0.Tabs = { BallTab = aW, DribbleTab = aZ, GuardTab = aX, MiscTab = aV, ShootingTab = aY }
					local a1 = {}
					local a2 = {}
					local a3 = {}
					local a4 = {}
					local a5 = {}
					local a6 = {}
					local a7 = {}
					local a8 = {}
					local a9 = {}
					local a_ = {}
					a0.Helpers = a1
					a0.EspEngine = a2
					a0.CourtVisuals = a3
					a0.MovementCtrl = a4
					a0.CameraCtrl = a5
					a0.WorldVisuals = a6
					a0.HudOverlay = a7
					a0.Watchdogs = a8
					a0.ServerCtrl = a9
					a0.WebhookCtrl = a_
					do
						local ba = {}
						local function bc(bd)
							local be = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(be) == "function" then
								local ok, bf = _pc(be)
								if ok and type(bf) == "table" then
									local bg = _rg(bf, bd)
									if bg ~= nil then
										return bg
									end
								end
							end
							return _rg(_G, bd)
						end
						a1.getExecGlobal = bc
						local function bd(be, bf)
							local bg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bg) == "function" then
								local ok, bh = _pc(bg)
								if ok and type(bh) == "table" then
									_rs(bh, be, bf)
									return
								end
							end
							_rs(_G, be, bf)
						end
						a1.setExecGlobal = bd
						local function be()
							return workspace
						end
						a1.getWorkspace = be
						local function bf()
							local ws = workspace
							if not ws then
								return nil
							end
							local ok, bg = _pc(function()
								return ws.CurrentCamera
							end)
							return ok and bg or nil
						end
						a1.getCamera = bf
						local function bg(bh)
							local bi = bh or aR
							if not bi then
								return nil
							end
							local ok, bj = _pc(function()
								return bi.Character
							end)
							return ok and bj or nil
						end
						a1.getCharacter = bg
						local function bh(bi, bj, bk)
							if not bi or type(bi.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, bl = _pc(bi.FindFirstChild, bi, bj, bk == _T)
							return ok and bl or nil
						end
						a1.safeFindChild = bh
						local function bi(bj, bk)
							if not bj or type(bj.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local ok, bl = _pc(bj.FindFirstChildOfClass, bj, bk)
							return ok and bl or nil
						end
						a1.safeFindClass = bi
						local function bj(bk, bl, bm)
							if not bk or type(bk.FindFirstChildWhichIsA) ~= "function" then
								return nil
							end
							local ok, bn = _pc(bk.FindFirstChildWhichIsA, bk, bl, bm == _T)
							return ok and bn or nil
						end
						a1.safeFindWhichIsA = bj
						local function bk(bl)
							local bm = bl
							if not bm then
								bm = bg(aR)
							elseif _tf(bm) == "Instance" and bm:IsA("Player") then
								bm = bg(bm)
							end
							if not bm then
								return nil
							end
							return bi(bm, "Humanoid")
						end
						a1.getHumanoid = bk
						local function bl(bm)
							local bn = bm
							if not bn then
								bn = bg(aR)
							elseif _tf(bn) == "Instance" and bn:IsA("Player") then
								bn = bg(bn)
							end
							if not bn then
								return nil
							end
							local bo = bh(bn, "HumanoidRootPart", _F)
							if bo then
								return bo
							end
							local bp, bq = _pc(function()
								return bn.PrimaryPart
							end)
							if bp and bq then
								return bq
							end
							return bh(bn, "UpperTorso", _F) or bh(bn, "Torso", _F)
						end
						a1.getRoot = bl
						local function bm(bn)
							local bo = bn
							if not bo then
								bo = bg(aR)
							elseif _tf(bo) == "Instance" and bo:IsA("Player") then
								bo = bg(bo)
							end
							if not bo then
								return nil
							end
							return bh(bo, "Head", _F) or bl(bo)
						end
						a1.getHead = bm
						local function bn(bo, bp, bq)
							if not bo or type(bo.GetAttribute) ~= "function" then
								return bq
							end
							local ok, br = _pc(bo.GetAttribute, bo, bp)
							if ok and br ~= nil then
								return br
							end
							return bq
						end
						a1.safeGetAttribute = bn
						local function bo(bp, bq, br)
							if not bp or type(bp.SetAttribute) ~= "function" then
								return _F
							end
							local ok = _pc(bp.SetAttribute, bp, bq, br)
							return ok
						end
						a1.safeSetAttribute = bo
						local function bp(bq, br)
							if not bq then
								return _F
							end
							return _pc(function()
								bq.AssemblyLinearVelocity = br
							end)
						end
						a1.safeSetLinearVelocity = bp
						local function bq(br)
							if not br then
								return _V3.zero
							end
							local ok, bs = _pc(function()
								return br.AssemblyLinearVelocity
							end)
							if ok and _tf(bs) == "Vector3" then
								return bs
							end
							return _V3.zero
						end
						a1.safeGetLinearVelocity = bq
						local function br(bs, bt)
							if not bs then
								return _F
							end
							return _pc(function()
								bs.AssemblyAngularVelocity = bt
							end)
						end
						a1.safeSetAngularVelocity = br
						local function bs(bt)
							if not bt then
								return _V3.zero
							end
							local ok, bu = _pc(function()
								return bt.AssemblyAngularVelocity
							end)
							if ok and _tf(bu) == "Vector3" then
								return bu
							end
							return _V3.zero
						end
						a1.safeGetAngularVelocity = bs
						local function bt()
							if not aI or type(aI.GetTotalMemoryUsageMb) ~= "function" then
								return nil
							end
							local ok, mb = _pc(aI.GetTotalMemoryUsageMb, aI)
							if ok and type(mb) == "number" then
								return mb
							end
							return nil
						end
						a1.getMemoryMb = bt
						local function bu()
							if not aI then
								return nil
							end
							local ok, bw = _pc(function()
								local bx = aI:FindFirstChild("Network")
								if not bx then
									return nil
								end
								local by = bx:FindFirstChild("ServerStatsItem")
								if not by then
									return nil
								end
								local bz = by:FindFirstChild("Data Ping")
								if not bz or type(bz.GetValue) ~= "function" then
									return nil
								end
								return bz:GetValue()
							end)
							if ok and type(bw) == "number" then
								return _mx(0, _mf(bw + 0.5))
							end
							return nil
						end
						a1.getDataPingMs = bu
						local function bw(bx, by, fn)
							if not by or type(fn) ~= "function" then
								return nil
							end
							local bz = a0.ModuleConnections[bx]
							if bz then
								_pc(function()
									bz:Disconnect()
								end)
								a0.ModuleConnections[bx] = nil
							end
							local ok, bA = _pc(function()
								return by:Connect(fn)
							end)
							if ok and bA then
								a0.ModuleConnections[bx] = bA
								return bA
							end
							return nil
						end
						a1.trackConn = bw
						local function bx(by)
							local bz = a0.ModuleConnections[by]
							if bz then
								_pc(function()
									bz:Disconnect()
								end)
								a0.ModuleConnections[by] = nil
							end
						end
						a1.clearTrackedConn = bx
						local function by(bz, bA, fn)
							if not bz then
								return nil
							end
							local bB, bC = _pc(function()
								return bz.Chatted
							end)
							if bB and bC and type(bC.Connect) == "function" then
								return bw(bA, bC, fn)
							end
							return nil
						end
						a1.safeBindChatted = by
						local function bz(bA, bB, fn)
							if not bA then
								return nil
							end
							local bC, bD = _pc(function()
								return bA.StateChanged
							end)
							if bC and bD and type(bD.Connect) == "function" then
								return bw(bB, bD, fn)
							end
							return nil
						end
						a1.safeBindStateChanged = bz
						local function bA(bB, bC, fn)
							if not bB then
								return nil
							end
							local bD, bE = _pc(function()
								return bB.Activated
							end)
							if bD and bE and type(bE.Connect) == "function" then
								return bw(bC, bE, fn)
							end
							return nil
						end
						a1.safeBindToolActivated = bA
						local function bB(bC, fn)
							if type(fn) ~= "function" then
								return
							end
							for _, bD in _ip(S.StepHooks) do
								if type(bD) == "table" and bD.name == bC then
									bD.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = bC, fn = fn })
						end
						a1.registerStepHook = bB
						local function bC(bD, fn)
							if type(fn) ~= "function" then
								return
							end
							for _, bE in _ip(S.RenderHooks) do
								if type(bE) == "table" and bE.name == bD then
									bE.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = bD, fn = fn })
						end
						a1.registerRenderHook = bC
						local function bD(fn)
							if type(fn) == "function" then
								_tin(S.UnloadHooks, fn)
							end
						end
						a1.registerUnloadHook = bD
						local function bE(bF)
							if not bF or not at then
								return _F
							end
							local bG = type(at.Options) == "table" and at.Options[bF] ~= nil
							local bH = type(at.Toggles) == "table" and at.Toggles[bF] ~= nil
							return (not bG) and not bH
						end
						a1.isControlMissing = bE
						local function bF(bG)
							if not bG or not at then
								return nil
							end
							if type(at.Options) == "table" and at.Options[bG] ~= nil then
								return at.Options[bG]
							end
							if type(at.Toggles) == "table" and at.Toggles[bG] ~= nil then
								return at.Toggles[bG]
							end
							return nil
						end
						a1.getControl = bF
						local function bG(bH, bI, bJ)
							if type(aw) == "table" then
								aw[bH] = bI
							end
							if ba[bH] then
								return _F
							end
							local bK = bF(bH)
							if type(bK) == "table" and bK.Value ~= bI and type(bK.SetValue) == "function" then
								ba[bH] = _T
								local ok = _pc(bK.SetValue, bK, bI, bJ)
								ba[bH] = nil
								return ok
							end
							return _F
						end
						a1.setControlValueSafe = bG
						local function bH(bI, fn)
							if not bI or type(fn) ~= "function" then
								return _F
							end
							local bJ = bF(bI)
							if type(bJ) == "table" and type(bJ.OnChanged) == "function" then
								local ok = _pc(bJ.OnChanged, bJ, function(bK)
									if not ba[bI] then
										fn(bK)
									end
								end)
								return ok
							end
							return _F
						end
						a1.bindControlChange = bH
						local function bI(bJ, bK, bL)
							if not bJ then
								return nil
							end
							if type(bJ.Groupboxes) == "table" then
								for _, gb in _ip(bJ.Groupboxes) do
									if type(gb) == "table" and (gb.Title == bK or gb.Name == bK) then
										return gb
									end
								end
							end
							if type(bJ.AddGroupbox) == "function" then
								return bJ:AddGroupbox(bK, bL)
							end
							return nil
						end
						a1.getOrCreateGroupbox = bI
						local function bJ(bK, bL, bM)
							if not bK or type(bK.AddToggle) ~= "function" then
								return nil
							end
							if not bE(bL) then
								return bF(bL)
							end
							if aw[bL] == nil and bM and bM.Default ~= nil then
								aw[bL] = bM.Default
							end
							return bK:AddToggle(bL, bM)
						end
						a1.addToggleSafe = bJ
						local function bK(bL, bM, bN)
							if not bL or type(bL.AddSlider) ~= "function" then
								return nil
							end
							if not bE(bM) then
								return bF(bM)
							end
							if aw[bM] == nil and bN and bN.Default ~= nil then
								aw[bM] = bN.Default
							end
							return bL:AddSlider(bM, bN)
						end
						a1.addSliderSafe = bK
						local function bL(bM, bN, bO)
							if not bM or type(bM.AddDropdown) ~= "function" then
								return nil
							end
							if not bE(bN) then
								return bF(bN)
							end
							if aw[bN] == nil and bO and bO.Default ~= nil then
								aw[bN] = bO.Default
							end
							return bM:AddDropdown(bN, bO)
						end
						a1.addDropdownSafe = bL
						local function bM(bN, bO, bP)
							if not bN or type(bN.AddInput) ~= "function" then
								return nil
							end
							if not bE(bO) then
								return bF(bO)
							end
							if aw[bO] == nil and bP and bP.Default ~= nil then
								aw[bO] = bP.Default
							end
							return bN:AddInput(bO, bP)
						end
						a1.addInputSafe = bM
						local function bN(bO, bP, bQ)
							if not bO or type(bO.AddColorPicker) ~= "function" then
								return nil
							end
							if not bE(bP) then
								return bF(bP)
							end
							if aw[bP] == nil and bQ and bQ.Default ~= nil then
								aw[bP] = bQ.Default
							end
							return bO:AddColorPicker(bP, bQ)
						end
						a1.addColorPickerSafe = bN
						local function bO(bP, bQ)
							if not bP or type(bP.AddButton) ~= "function" then
								return nil
							end
							return bP:AddButton(bQ)
						end
						a1.addButtonSafe = bO
						local function bP(bQ, bR, bS)
							if not bQ or type(bQ.AddLabel) ~= "function" then
								return nil
							end
							return bQ:AddLabel(bR, bS)
						end
						a1.addLabelSafe = bP
					end
					do
						local function ba(s)
							return _ts(s or ""):match("^%s*(.-)%s*$")
						end
						a1.trimString = ba
						local function bc(bd)
							local s = _mx(0, _mf(_tn(bd) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						a1.formatClockShort = bc
						local function bd(be)
							local bf = {}
							for bg in _ts(be or ""):gmatch("[^,]+") do
								local bh = ba(bg):lower()
								if bh ~= "" then
									bf[bh] = _T
								end
							end
							return bf
						end
						a1.parseNameSet = bd
						local function be()
							if type(as.getGuiParent) == "function" then
								local ok, bf = _pc(as.getGuiParent)
								if ok and _tf(bf) == "Instance" then
									return bf
								end
							end
							local bf = a1.getExecGlobal("gethui")
							if type(bf) == "function" then
								local ok, bg = _pc(bf)
								if ok and _tf(bg) == "Instance" then
									return bg
								end
							end
							if aO then
								local bg = _pc(function()
									local bh = _iw("Folder")
									bh.Parent = aO
									bh:Destroy()
								end)
								if bg then
									return aO
								end
							end
							if aR then
								return a1.safeFindClass(aR, "PlayerGui")
							end
							return aO
						end
						a1.getGuiParent = be
						local function bf(bg)
							local fn = a1.getExecGlobal("setclipboard") or a1.getExecGlobal("toclipboard")
							if type(fn) == "function" then
								return _pc(fn, _ts(bg or ""))
							end
							return _F
						end
						a1.safeSetClipboard = bf
						local function bg(bh)
							local bi = a1.getExecGlobal("isfolder")
							local bj = a1.getExecGlobal("makefolder")
							if type(bj) ~= "function" then
								return _F
							end
							local bk = ""
							for bl in _ts(bh or ""):gmatch("[^/\\]+") do
								bk = (bk == "") and bl or (bk .. "/" .. bl)
								local bm = _F
								if type(bi) == "function" then
									local ok, bn = _pc(bi, bk)
									bm = ok and bn == _T
								end
								if not bm then
									_pc(bj, bk)
								end
							end
							return _T
						end
						a1.ensureFolder = bg
						local function bh(bi)
							local bj = a1.getExecGlobal("isfile")
							local bk = a1.getExecGlobal("readfile")
							if type(bk) ~= "function" then
								return nil
							end
							if type(bj) == "function" then
								local bl, bm = _pc(bj, bi)
								if not bl or not bm then
									return nil
								end
							end
							local ok, bl = _pc(bk, bi)
							if ok and type(bl) == "string" then
								return bl
							end
							return nil
						end
						a1.safeReadFile = bh
						local function bi(bj, bk)
							local bl = a1.getExecGlobal("writefile")
							if type(bl) ~= "function" then
								return _F
							end
							local bm = _ts(bj):match("^(.*)[/\\][^/\\]+$")
							if bm and bm ~= "" then
								bg(bm)
							end
							return _pc(bl, bj, _ts(bk or ""))
						end
						a1.safeWriteFile = bi
						local function bj(bk)
							local bl = a1.getExecGlobal("delfile")
							if type(bl) ~= "function" then
								return _F
							end
							return _pc(bl, bk)
						end
						a1.safeDeleteFile = bj
						local function bk()
							local bl = a1.getExecGlobal("syn")
							if type(bl) == "table" and type(bl.request) == "function" then
								return bl.request
							end
							local bm = a1.getExecGlobal("http")
							if type(bm) == "table" and type(bm.request) == "function" then
								return bm.request
							end
							return a1.getExecGlobal("request") or a1.getExecGlobal("http_request")
						end
						a1.getHttpRequestFn = bk
						local function bl(bm)
							local bn = bk()
							if type(bn) ~= "function" then
								return _F, "Executor lacks HTTP request API"
							end
							local ok, bo = _pc(bn, bm)
							return ok, bo
						end
						a1.safeHttpRequest = bl
						local function bm(bn)
							if game and type(game.HttpGet) == "function" then
								local ok, bo = _pc(game.HttpGet, game, bn)
								if ok and type(bo) == "string" then
									return _T, bo
								end
							end
							local bo, bp = bl({ Url = bn, Method = "GET" })
							if bo and type(bp) == "table" and type(bp.Body) == "string" then
								return _T, bp.Body
							end
							return _F, nil
						end
						a1.safeHttpGet = bm
						local function bn(bo)
							if type(as.isEnemyPlayer) == "function" then
								local ok, bp = _pc(as.isEnemyPlayer, bo)
								if ok then
									return bp == _T
								end
							end
							if not bo or bo == aR or not bo.Parent then
								return _F
							end
							if aU("Teamcheck", _T) and aR and aR.Team and bo.Team and bo.Team == aR.Team then
								return _F
							end
							return _T
						end
						a1.isEnemyPlayer = bn
						local function bo(bp)
							aS(
								"Remote Notice",
								_ts(bp or "Target remote") .. " is unavailable in this environment",
								"Warning",
								3
							)
						end
						a1.isRemoteMissingNotify = bo
					end
					a2.Targets = a2.Targets or {}
					a2.WhitelistMap = a2.WhitelistMap or {}
					a2.DrawingAvailable = _F
					a2.ViewportSize = _v2(1920, 1080)
					do
						local function ba()
							local bc = a1.getExecGlobal("Drawing")
							if type(bc) == "table" and type(bc.new) == "function" then
								local ok, bd = _pc(bc.new, "Line")
								if ok and bd then
									_pc(function()
										bd:Remove()
									end)
									a2.DrawingAvailable = _T
									return bc
								end
							end
							a2.DrawingAvailable = _F
							return nil
						end
						local bc = ba()
						local function bd(be, bf)
							if not bc then
								return nil
							end
							local ok, bg = _pc(bc.new, be)
							if not ok or not bg then
								return nil
							end
							if type(bf) == "table" then
								for k, v in _pr(bf) do
									_pc(function()
										bg[k] = v
									end)
								end
							end
							return bg
						end
						a2.newDrawing = bd
						local function be(bf)
							if not bf then
								return
							end
							_pc(function()
								bf.Visible = _F
							end)
							_pc(function()
								if type(bf.Remove) == "function" then
									bf:Remove()
								elseif type(bf.Destroy) == "function" then
									bf:Destroy()
								end
							end)
						end
						a2.removeDrawing = be
						local function bf(bg, bh, bi)
							if bg then
								_pc(function()
									bg[bh] = bi
								end)
							end
						end
						a2.setDrawProp = bf
						local function bg(bh)
							local bi = {
								Player = bh,
								Highlight = nil,
								HighlightChar = nil,
								BoxOutline = bd(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 3, Color = _cn(0, 0, 0), Transparency = 1, ZIndex = 1 }
								),
								BoxMain = bd(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 1.5, Color = _cr(0, 210, 255), Transparency = 1, ZIndex = 2 }
								),
								BoxFill = bd(
									"Square",
									{ Visible = _F, Filled = _T, Thickness = 1, Color = _cr(0, 210, 255), Transparency = 0.14, ZIndex = 0 }
								),
								TracerOutline = bd(
									"Line",
									{ Visible = _F, Thickness = 3, Color = _cn(0, 0, 0), Transparency = 1, ZIndex = 1 }
								),
								TracerMain = bd(
									"Line",
									{ Visible = _F, Thickness = 1.5, Color = _cr(0, 210, 255), Transparency = 1, ZIndex = 2 }
								),
								HealthBg = bd(
									"Square",
									{ Visible = _F, Filled = _T, Thickness = 1, Color = _cn(0, 0, 0), Transparency = 0.75, ZIndex = 1 }
								),
								HealthFill = bd(
									"Square",
									{ Visible = _F, Filled = _T, Thickness = 1, Color = _cr(80, 255, 120), Transparency = 1, ZIndex = 2 }
								),
								HeadDot = bd(
									"Circle",
									{
										Visible = _F,
										Filled = _T,
										NumSides = 16,
										Radius = 3.5,
										Thickness = 1,
										Color = _cr(255, 255, 255),
										Transparency = 1,
										ZIndex = 3,
									}
								),
								NameText = bd(
									"Text",
									{
										Visible = _F,
										Center = _T,
										Outline = _T,
										Size = 13,
										Font = 2,
										Color = _cr(255, 255, 255),
										Transparency = 1,
										ZIndex = 4,
									}
								),
								StatusText = bd(
									"Text",
									{
										Visible = _F,
										Center = _T,
										Outline = _T,
										Size = 12,
										Font = 2,
										Color = _cr(255, 215, 90),
										Transparency = 1,
										ZIndex = 4,
									}
								),
								CornerLines = {},
								Box3DLines = {},
							}
							for i = 1, 8 do
								bi.CornerLines[i] = bd(
									"Line",
									{ Visible = _F, Thickness = 1.5, Color = _cr(0, 210, 255), Transparency = 1, ZIndex = 2 }
								)
							end
							for i = 1, 12 do
								bi.Box3DLines[i] = bd(
									"Line",
									{ Visible = _F, Thickness = 1.3, Color = _cr(0, 210, 255), Transparency = 1, ZIndex = 2 }
								)
							end
							return bi
						end
						a2.createTargetEntry = bg
						local function bh(bi)
							if not bi then
								return
							end
							bf(bi.BoxOutline, "Visible", _F)
							bf(bi.BoxMain, "Visible", _F)
							bf(bi.BoxFill, "Visible", _F)
							bf(bi.TracerOutline, "Visible", _F)
							bf(bi.TracerMain, "Visible", _F)
							bf(bi.HealthBg, "Visible", _F)
							bf(bi.HealthFill, "Visible", _F)
							bf(bi.HeadDot, "Visible", _F)
							bf(bi.NameText, "Visible", _F)
							bf(bi.StatusText, "Visible", _F)
							for _, ln in _ip(bi.CornerLines) do
								bf(ln, "Visible", _F)
							end
							for _, ln in _ip(bi.Box3DLines) do
								bf(ln, "Visible", _F)
							end
						end
						a2.hideEntryDrawings = bh
						local function bi(bj)
							local bk = a2.Targets[bj]
							if not bk then
								return
							end
							be(bk.BoxOutline)
							be(bk.BoxMain)
							be(bk.BoxFill)
							be(bk.TracerOutline)
							be(bk.TracerMain)
							be(bk.HealthBg)
							be(bk.HealthFill)
							be(bk.HeadDot)
							be(bk.NameText)
							be(bk.StatusText)
							for _, ln in _ip(bk.CornerLines) do
								be(ln)
							end
							for _, ln in _ip(bk.Box3DLines) do
								be(ln)
							end
							if bk.Highlight then
								_pc(function()
									bk.Highlight:Destroy()
								end)
								bk.Highlight = nil
							end
							a2.Targets[bj] = nil
						end
						a2.destroyTargetEntry = bi
						local function bj(bk)
							if not bk or bk == aR then
								return
							end
							if not a2.Targets[bk] then
								a2.Targets[bk] = bg(bk)
							end
						end
						a2.addTarget = bj
						local function bk()
							if not aA then
								return
							end
							local bl = {}
							for _, bm in _ip(aA:GetPlayers()) do
								if bm ~= aR then
									bl[bm] = _T
									bj(bm)
								end
							end
							for bm in _pr(a2.Targets) do
								if not bl[bm] or not bm.Parent then
									bi(bm)
								end
							end
						end
						a2.syncTargets = bk
						local function bl(bm, bn)
							if bn and aU("ESPTagBallCarrier", _T) then
								return _cr(255, 195, 55)
							end
							local bo = _ts(bm.Name or ""):lower()
							local bp = _ts(bm.DisplayName or ""):lower()
							if a2.WhitelistMap[bo] or a2.WhitelistMap[bp] then
								return _cr(115, 255, 145)
							end
							if aU("ESPTeamColor", _T) then
								if a1.isEnemyPlayer(bm) then
									local bq = aU("ESPEnemyColor", nil)
									if _tf(bq) == "Color3" then
										return bq
									end
								else
									local bq = aU("ESPAllyColor", nil)
									if _tf(bq) == "Color3" then
										return bq
									end
								end
							end
							local bq = aU("ESPColor", _cr(0, 210, 255))
							if _tf(bq) == "Color3" then
								return bq
							end
							return _cr(0, 210, 255)
						end
						a2.resolvePlayerColor = bl
						local function bm(bn, cf, bo)
							local hx, hy, hz = bo.X * 0.5, bo.Y * 0.5, bo.Z * 0.5
							local bp = {
								_vn(-hx, hy, -hz),
								_vn(hx, hy, -hz),
								_vn(hx, hy, hz),
								_vn(-hx, hy, hz),
								_vn(-hx, -hy, -hz),
								_vn(hx, -hy, -hz),
								_vn(hx, -hy, hz),
								_vn(-hx, -hy, hz),
							}
							local bq = {}
							local br = _T
							for bs, bt in _ip(bp) do
								local bu = cf:PointToWorldSpace(bt)
								local bw, bx = bn:WorldToViewportPoint(bu)
								if bw.Z <= 0 then
									br = _F
								end
								bq[bs] = { pos = _v2(bw.X, bw.Y), on = bx }
							end
							return bq, br
						end
						a2.projectCorners3D = bm
						local function bn()
							for bo in _pr(a2.Targets) do
								bi(bo)
							end
						end
						a2.clearAll = bn
					end
					do
						local ba = { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 1 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 5 }, {
							1,
							5,
						}, {
							2,
							6,
						}, {
							3,
							7,
						}, {
							4,
							8,
						} }
						local function bc(bd, be, bf)
							local bg = bf.Position + _vn(0, 2.75, 0)
							local bh = bf.Position - _vn(0, 3.15, 0)
							local bi = a1.safeFindChild(be, "Head", _F)
							if bi and bi:IsA("BasePart") then
								bg = bi.Position + _vn(0, bi.Size.Y * 0.65, 0)
							end
							local bj, bk = bd:WorldToViewportPoint(bg)
							local bl, bm = bd:WorldToViewportPoint(bh)
							if bj.Z <= 0 or bl.Z <= 0 or (not bk and not bm) then
								return _F, nil
							end
							local h = _mx(12, _ma(bl.Y - bj.Y))
							local w = _mx(8, h * 0.58)
							local cx = (bj.X + bl.X) * 0.5
							local bn = _mn(bj.Y, bl.Y)
							return _T, { x = cx - w * 0.5, y = bn, w = w, h = h, cx = cx, botY = bn + h }
						end
						local function bd(be, bf, bg)
							local bh = _mc(_mf(_mn(bf.w, bf.h) * 0.25), 4, 18)
							local x1, y1 = bf.x, bf.y
							local x2, y2 = bf.x + bf.w, bf.y + bf.h
							local bi = {
								{ _v2(x1, y1), _v2(x1 + bh, y1) },
								{ _v2(x1, y1), _v2(x1, y1 + bh) },
								{ _v2(x2, y1), _v2(x2 - bh, y1) },
								{ _v2(x2, y1), _v2(x2, y1 + bh) },
								{ _v2(x1, y2), _v2(x1 + bh, y2) },
								{ _v2(x1, y2), _v2(x1, y2 - bh) },
								{ _v2(x2, y2), _v2(x2 - bh, y2) },
								{ _v2(x2, y2), _v2(x2, y2 - bh) },
							}
							for i = 1, 8 do
								local ln = be.CornerLines[i]
								if ln then
									a2.setDrawProp(ln, "From", bi[i][1])
									a2.setDrawProp(ln, "To", bi[i][2])
									a2.setDrawProp(ln, "Color", bg)
									a2.setDrawProp(ln, "Visible", _T)
								end
							end
						end
						local function be(bf, bg, bh, bi)
							if not bi or not bg then
								if bf.Highlight then
									_pc(function()
										bf.Highlight.Enabled = _F
									end)
								end
								return
							end
							if not bf.Highlight or bf.HighlightChar ~= bg or not bf.Highlight.Parent then
								if bf.Highlight then
									_pc(function()
										bf.Highlight:Destroy()
									end)
									bf.Highlight = nil
								end
								local ok, hl = _pc(function()
									local h = _iw("Highlight")
									h.Name = "ZeroHoopsExtHighlight"
									h.Adornee = bg
									h.FillTransparency = 0.72
									h.OutlineTransparency = 0.1
									h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									h.Parent = a1.getGuiParent()
									return h
								end)
								if ok and hl then
									bf.Highlight = hl
									bf.HighlightChar = bg
								end
							end
							if bf.Highlight then
								_pc(function()
									bf.Highlight.Adornee = bg
									bf.Highlight.FillColor = bh
									bf.Highlight.OutlineColor = bh
									bf.Highlight.Enabled = _T
								end)
							end
						end
						local function bf(bg)
							local vp = bg.ViewportSize
							a2.ViewportSize = vp
							local bh = _ts(aU("ESPTracerOrigin", "Bottom"))
							if bh == "Center" then
								return _v2(vp.X * 0.5, vp.Y * 0.5)
							elseif bh == "Mouse" and aD and type(aD.GetMouseLocation) == "function" then
								local ok, bi = _pc(aD.GetMouseLocation, aD)
								if ok and _tf(bi) == "Vector2" then
									return bi
								end
							end
							return _v2(vp.X * 0.5, vp.Y)
						end
						local function bg()
							if S.Unloaded then
								return
							end
							local bh = aU("PlayerESP", _F) == _T
							local bi = aU("ESPBoxes", _F) == _T
							local bj = aU("ESPTracers", _F) == _T
							local bk = aU("ESPHealthBar", _F) == _T
							local bl = aU("ESPNameDistance", _T) == _T
							local bm = aU("ESPHeadDot", _F) == _T
							local bn = aU("ESPChams", _F) == _T
							local bo = bh or bi or bj or bk or bm or bn
							if not bo then
								for _, bp in _pr(a2.Targets) do
									a2.hideEntryDrawings(bp)
									be(bp, nil, _cn(1, 1, 1), _F)
								end
								return
							end
							local bp = a1.getCamera()
							if not bp then
								return
							end
							local bq = a1.getRoot(aR)
							local br = _tn(aU("ESPMaxDistance", 350)) or 350
							local bs = aU("ESPShowTeammates", _T) == _T
							local bt = _ts(aU("ESPBoxStyle", "2D"))
							local bu = bf(bp)
							for bw, bx in _pr(a2.Targets) do
								local by = a1.getCharacter(bw)
								local bz = by and a1.getRoot(by) or nil
								local bA = by and a1.getHumanoid(by) or nil
								local bB = bA and bA.Health > 0
								local bC = not a1.isEnemyPlayer(bw)
								if not by or not bz or not bB or (bC and not bs) then
									a2.hideEntryDrawings(bx)
									be(bx, nil, _cn(1, 1, 1), _F)
								else
									local bD = bq and (bz.Position - bq.Position).Magnitude
										or (bz.Position - bp.CFrame.Position).Magnitude
									if bD > br then
										a2.hideEntryDrawings(bx)
										be(bx, nil, _cn(1, 1, 1), _F)
									else
										local bE = a1.safeGetAttribute(by, "HasBall", _F) == _T
											or a1.safeGetAttribute(bw, "HasBall", _F) == _T
											or a1.safeFindChild(by, "Ball", _F) ~= nil
										local bF = a1.safeGetAttribute(by, "ActiveShot", _F) == _T
										local bG = a1.safeGetAttribute(by, "IsDunking", _F) == _T
										local bH = a2.resolvePlayerColor(bw, bE)
										be(bx, by, bH, bn)
										local bI, bJ = bc(bp, by, bz)
										if not bI or not bJ then
											a2.hideEntryDrawings(bx)
										else
											if bi or bh then
												if bt == "Corner" then
													a2.setDrawProp(bx.BoxOutline, "Visible", _F)
													a2.setDrawProp(bx.BoxMain, "Visible", _F)
													a2.setDrawProp(bx.BoxFill, "Visible", _F)
													for _, ln in _ip(bx.Box3DLines) do
														a2.setDrawProp(ln, "Visible", _F)
													end
													bd(bx, bJ, bH)
												elseif bt == "3D" then
													a2.setDrawProp(bx.BoxOutline, "Visible", _F)
													a2.setDrawProp(bx.BoxMain, "Visible", _F)
													a2.setDrawProp(bx.BoxFill, "Visible", _F)
													for _, ln in _ip(bx.CornerLines) do
														a2.setDrawProp(ln, "Visible", _F)
													end
													local bK, bL =
														a2.projectCorners3D(bp, bz.CFrame, _vn(3.4, 5.8, 2.4))
													if bL then
														for bM, bN in _ip(ba) do
															local ln = bx.Box3DLines[bM]
															local p1, p2 = bK[bN[1]], bK[bN[2]]
															if ln and p1 and p2 then
																a2.setDrawProp(ln, "From", p1.pos)
																a2.setDrawProp(ln, "To", p2.pos)
																a2.setDrawProp(ln, "Color", bH)
																a2.setDrawProp(ln, "Visible", _T)
															end
														end
													else
														for _, ln in _ip(bx.Box3DLines) do
															a2.setDrawProp(ln, "Visible", _F)
														end
													end
												else
													for _, ln in _ip(bx.CornerLines) do
														a2.setDrawProp(ln, "Visible", _F)
													end
													for _, ln in _ip(bx.Box3DLines) do
														a2.setDrawProp(ln, "Visible", _F)
													end
													local bK = _v2(bJ.x, bJ.y)
													local bL = _v2(bJ.w, bJ.h)
													a2.setDrawProp(bx.BoxOutline, "Position", bK)
													a2.setDrawProp(bx.BoxOutline, "Size", bL)
													a2.setDrawProp(bx.BoxOutline, "Visible", _T)
													a2.setDrawProp(bx.BoxMain, "Position", bK)
													a2.setDrawProp(bx.BoxMain, "Size", bL)
													a2.setDrawProp(bx.BoxMain, "Color", bH)
													a2.setDrawProp(bx.BoxMain, "Visible", _T)
													a2.setDrawProp(bx.BoxFill, "Position", bK)
													a2.setDrawProp(bx.BoxFill, "Size", bL)
													a2.setDrawProp(bx.BoxFill, "Color", bH)
													a2.setDrawProp(bx.BoxFill, "Visible", _T)
												end
											else
												a2.setDrawProp(bx.BoxOutline, "Visible", _F)
												a2.setDrawProp(bx.BoxMain, "Visible", _F)
												a2.setDrawProp(bx.BoxFill, "Visible", _F)
												for _, ln in _ip(bx.CornerLines) do
													a2.setDrawProp(ln, "Visible", _F)
												end
												for _, ln in _ip(bx.Box3DLines) do
													a2.setDrawProp(ln, "Visible", _F)
												end
											end
											if bj then
												local bK = _v2(bJ.cx, bJ.botY)
												a2.setDrawProp(bx.TracerOutline, "From", bu)
												a2.setDrawProp(bx.TracerOutline, "To", bK)
												a2.setDrawProp(bx.TracerOutline, "Visible", _T)
												a2.setDrawProp(bx.TracerMain, "From", bu)
												a2.setDrawProp(bx.TracerMain, "To", bK)
												a2.setDrawProp(bx.TracerMain, "Color", bH)
												a2.setDrawProp(bx.TracerMain, "Visible", _T)
											else
												a2.setDrawProp(bx.TracerOutline, "Visible", _F)
												a2.setDrawProp(bx.TracerMain, "Visible", _F)
											end
											if bk and bA then
												local bK = _mx(1, bA.MaxHealth)
												local bL = _mc(bA.Health / bK, 0, 1)
												local bM = _mx(2, bJ.h * bL)
												local bN = bJ.x - 6
												a2.setDrawProp(bx.HealthBg, "Position", _v2(bN - 1, bJ.y - 1))
												a2.setDrawProp(bx.HealthBg, "Size", _v2(4, bJ.h + 2))
												a2.setDrawProp(bx.HealthBg, "Visible", _T)
												a2.setDrawProp(bx.HealthFill, "Position", _v2(bN, bJ.y + (bJ.h - bM)))
												a2.setDrawProp(bx.HealthFill, "Size", _v2(2, bM))
												a2.setDrawProp(
													bx.HealthFill,
													"Color",
													_cr(_mf(255 * (1 - bL)), _mf(255 * bL), 75)
												)
												a2.setDrawProp(bx.HealthFill, "Visible", _T)
											else
												a2.setDrawProp(bx.HealthBg, "Visible", _F)
												a2.setDrawProp(bx.HealthFill, "Visible", _F)
											end
											if bm then
												local bK = a1.safeFindChild(by, "Head", _F)
												if bK and bK:IsA("BasePart") then
													local hp, bL = bp:WorldToViewportPoint(bK.Position)
													if bL and hp.Z > 0 then
														a2.setDrawProp(bx.HeadDot, "Position", _v2(hp.X, hp.Y))
														a2.setDrawProp(bx.HeadDot, "Color", bH)
														a2.setDrawProp(bx.HeadDot, "Visible", _T)
													else
														a2.setDrawProp(bx.HeadDot, "Visible", _F)
													end
												else
													a2.setDrawProp(bx.HeadDot, "Visible", _F)
												end
											else
												a2.setDrawProp(bx.HeadDot, "Visible", _F)
											end
											if bl and (bh or bi or bj or bn) then
												local bK = _sf("%s [%dm]", _ts(bw.DisplayName or bw.Name), _mf(bD))
												a2.setDrawProp(bx.NameText, "Text", bK)
												a2.setDrawProp(bx.NameText, "Position", _v2(bJ.cx, bJ.y - 16))
												a2.setDrawProp(bx.NameText, "Color", bH)
												a2.setDrawProp(bx.NameText, "Visible", _T)
												local bL = {}
												if bE and aU("ESPTagBallCarrier", _T) then
													_tin(bL, "BALL")
												end
												if bG then
													_tin(bL, "DUNK")
												elseif bF then
													_tin(bL, "SHOOTING")
												end
												local bM = a1.safeGetAttribute(by, "Stamina", nil)
												if type(bM) == "number" then
													_tin(bL, _sf("STM:%d", _mf(bM)))
												end
												if #bL > 0 then
													a2.setDrawProp(bx.StatusText, "Text", _tcc(bL, " | "))
													a2.setDrawProp(bx.StatusText, "Position", _v2(bJ.cx, bJ.botY + 3))
													a2.setDrawProp(bx.StatusText, "Visible", _T)
												else
													a2.setDrawProp(bx.StatusText, "Visible", _F)
												end
											else
												a2.setDrawProp(bx.NameText, "Visible", _F)
												a2.setDrawProp(bx.StatusText, "Visible", _F)
											end
										end
									end
								end
							end
						end
						a2.stepRender = bg
						a1.bindControlChange("PlayerESP", function(bh)
							aw.PlayerESP = bh and _T or _F
						end)
						a1.bindControlChange("ESPColor", function(bh)
							if _tf(bh) == "Color3" then
								aw.ESPColor = bh
							end
						end)
						if aV then
							local bh = a1.getOrCreateGroupbox(aV, "ESP & Player Visuals", "eye")
							a1.addToggleSafe(bh, "ESPBoxes", {
								Text = "2D / 3D Boxes",
								Description = "Draws bounding boxes around players on court",
								Default = _F,
								Callback = function(bi)
									aw.ESPBoxes = bi
								end,
							})
							a1.addDropdownSafe(bh, "ESPBoxStyle", {
								Text = "Box Style",
								Values = { "2D", "Corner", "3D" },
								Default = "2D",
								Callback = function(bi)
									aw.ESPBoxStyle = _ts(bi or "2D")
								end,
							})
							a1.addToggleSafe(bh, "ESPTracers", {
								Text = "Tracers",
								Description = "Draws snap lines from screen edge to players",
								Default = _F,
								Callback = function(bi)
									aw.ESPTracers = bi
								end,
							})
							a1.addDropdownSafe(bh, "ESPTracerOrigin", {
								Text = "Tracer Origin",
								Values = { "Bottom", "Center", "Mouse" },
								Default = "Bottom",
								Callback = function(bi)
									aw.ESPTracerOrigin = _ts(bi or "Bottom")
								end,
							})
							a1.addToggleSafe(bh, "ESPHealthBar", {
								Text = "Health Bars",
								Default = _F,
								Callback = function(bi)
									aw.ESPHealthBar = bi
								end,
							})
							a1.addToggleSafe(bh, "ESPHeadDot", {
								Text = "Head Dot",
								Default = _F,
								Callback = function(bi)
									aw.ESPHeadDot = bi
								end,
							})
							a1.addToggleSafe(bh, "ESPNameDistance", {
								Text = "Names & Distance",
								Default = _T,
								Callback = function(bi)
									aw.ESPNameDistance = bi
								end,
							})
							a1.addToggleSafe(bh, "ESPTagBallCarrier", {
								Text = "Highlight Ball Carrier",
								Description = "Colors and tags whoever has possession or is shooting",
								Default = _T,
								Callback = function(bi)
									aw.ESPTagBallCarrier = bi
								end,
							})
							a1.addToggleSafe(bh, "ESPChams", {
								Text = "Chams Highlight",
								Description = "Always-on-top character silhouette highlight",
								Default = _F,
								Callback = function(bi)
									aw.ESPChams = bi
								end,
							})
							a1.addToggleSafe(bh, "ESPShowTeammates", {
								Text = "Show Teammates",
								Default = _T,
								Callback = function(bi)
									aw.ESPShowTeammates = bi
								end,
							})
							a1.addToggleSafe(bh, "ESPTeamColor", {
								Text = "Team Color Coding",
								Default = _T,
								Callback = function(bi)
									aw.ESPTeamColor = bi
								end,
							})
							a1.addColorPickerSafe(bh, "ESPEnemyColor", {
								Text = "Enemy ESP Color",
								Default = _cr(255, 85, 85),
								Callback = function(bi)
									aw.ESPEnemyColor = bi
								end,
							})
							a1.addColorPickerSafe(bh, "ESPAllyColor", {
								Text = "Teammate ESP Color",
								Default = _cr(80, 225, 140),
								Callback = function(bi)
									aw.ESPAllyColor = bi
								end,
							})
							a1.addSliderSafe(bh, "ESPMaxDistance", {
								Text = "Max ESP Distance",
								Default = 350,
								Min = 50,
								Max = 1000,
								Rounding = 0,
								Suffix = "m",
								Callback = function(bi)
									aw.ESPMaxDistance = _tn(bi) or 350
								end,
							})
							a1.addInputSafe(bh, "ESPWhitelist", {
								Text = "ESP Whitelist (comma separated)",
								Placeholder = "Player1, Player2",
								Default = "",
								Callback = function(bi)
									aw.ESPWhitelist = _ts(bi or "")
									a2.WhitelistMap = a1.parseNameSet(bi)
								end,
							})
						end
					end
					a3.BallCache = a3.BallCache or {}
					a3.HoopCache = a3.HoopCache or {}
					a3.OOBHighlights = a3.OOBHighlights or {}
					a3.RingSegments = a3.RingSegments or {}
					a3.LastScanAt = 0
					do
						local ba = 28
						local function bc()
							if #a3.RingSegments == ba then
								return
							end
							for i = 1, ba do
								if not a3.RingSegments[i] then
									a3.RingSegments[i] = a2.newDrawing(
										"Line",
										{ Visible = _F, Thickness = 1.6, Color = _cr(0, 210, 255), Transparency = 0.85, ZIndex = 2 }
									)
								end
							end
						end
						local function bd()
							for _, ln in _ip(a3.RingSegments) do
								a2.setDrawProp(ln, "Visible", _F)
							end
						end
						local function be(bf)
							for bg, bh in _pr(bf) do
								if bh.Circle then
									a2.removeDrawing(bh.Circle)
								end
								if bh.Label then
									a2.removeDrawing(bh.Label)
								end
								if bh.Highlight then
									_pc(function()
										bh.Highlight:Destroy()
									end)
								end
								bf[bg] = nil
							end
						end
						local function bf()
							for bg, hl in _pr(a3.OOBHighlights) do
								if hl then
									_pc(function()
										hl:Destroy()
									end)
								end
								a3.OOBHighlights[bg] = nil
							end
						end
						local function bg(bh)
							local bi = os.clock()
							if not bh and (bi - a3.LastScanAt) < 1.25 then
								return
							end
							a3.LastScanAt = bi
							local ws = workspace
							if not ws or type(ws.GetDescendants) ~= "function" then
								return
							end
							local bj, bk = _pc(ws.GetDescendants, ws)
							if not bj or type(bk) ~= "table" then
								return
							end
							local bl = {}
							local bm = {}
							local bn = aU("CourtOOBHighlight", _F) == _T
							local bo = {}
							for _, bp in _ip(bk) do
								if _tf(bp) == "Instance" and bp:IsA("BasePart") then
									local bq = _ts(bp.Name or ""):lower()
									local br = a1.safeGetAttribute(bp, "CurrentOwner", nil) ~= nil
									if bp.Name == "Ball" or bq:find("basketball") or br then
										bl[bp] = _T
										if not a3.BallCache[bp] then
											a3.BallCache[bp] = {
												Circle = a2.newDrawing(
													"Circle",
													{
														Visible = _F,
														Filled = _F,
														NumSides = 20,
														Radius = 10,
														Thickness = 2,
														Color = _cr(255, 145, 45),
														Transparency = 1,
														ZIndex = 3,
													}
												),
												Label = a2.newDrawing(
													"Text",
													{
														Visible = _F,
														Center = _T,
														Outline = _T,
														Size = 13,
														Font = 2,
														Color = _cr(255, 175, 75),
														Transparency = 1,
														ZIndex = 4,
													}
												),
												Highlight = nil,
											}
										end
									elseif bq:find("rim") or bq:find("hoop") then
										bm[bp] = _T
										if not a3.HoopCache[bp] then
											a3.HoopCache[bp] = {
												Circle = a2.newDrawing(
													"Circle",
													{
														Visible = _F,
														Filled = _F,
														NumSides = 20,
														Radius = 8,
														Thickness = 1.6,
														Color = _cr(115, 255, 165),
														Transparency = 1,
														ZIndex = 3,
													}
												),
												Label = a2.newDrawing(
													"Text",
													{
														Visible = _F,
														Center = _T,
														Outline = _T,
														Size = 12,
														Font = 2,
														Color = _cr(115, 255, 165),
														Transparency = 1,
														ZIndex = 4,
													}
												),
											}
										end
									elseif bn and (bq:find("oob") or bq:find("outofbounds") or bq:find("boundary")) then
										bo[bp] = _T
										if not a3.OOBHighlights[bp] then
											local bs, hl = _pc(function()
												local h = _iw("Highlight")
												h.Name = "ZeroHoopsOOBHighlight"
												h.Adornee = bp
												h.FillColor = _cr(255, 75, 75)
												h.OutlineColor = _cr(255, 145, 145)
												h.FillTransparency = 0.72
												h.OutlineTransparency = 0.2
												h.Parent = a1.getGuiParent()
												return h
											end)
											if bs and hl then
												a3.OOBHighlights[bp] = hl
											end
										end
									end
								end
							end
							for bp, bq in _pr(a3.BallCache) do
								if not bl[bp] or not bp.Parent then
									if bq.Circle then
										a2.removeDrawing(bq.Circle)
									end
									if bq.Label then
										a2.removeDrawing(bq.Label)
									end
									if bq.Highlight then
										_pc(function()
											bq.Highlight:Destroy()
										end)
									end
									a3.BallCache[bp] = nil
								end
							end
							for bp, bq in _pr(a3.HoopCache) do
								if not bm[bp] or not bp.Parent then
									if bq.Circle then
										a2.removeDrawing(bq.Circle)
									end
									if bq.Label then
										a2.removeDrawing(bq.Label)
									end
									a3.HoopCache[bp] = nil
								end
							end
							for bp, hl in _pr(a3.OOBHighlights) do
								if not bn or not bo[bp] or not bp.Parent then
									if hl then
										_pc(function()
											hl:Destroy()
										end)
									end
									a3.OOBHighlights[bp] = nil
								end
							end
						end
						local function bh()
							if S.Unloaded then
								return
							end
							local bi = aU("BallESP", _F) == _T
							local bj = aU("HoopESP", _F) == _T
							local bk = aU("ContestRing", _F) == _T
							local bl = aU("CourtOOBHighlight", _F) == _T
							if not bi and not bj and not bk and not bl then
								for _, bm in _pr(a3.BallCache) do
									a2.setDrawProp(bm.Circle, "Visible", _F)
									a2.setDrawProp(bm.Label, "Visible", _F)
									if bm.Highlight then
										_pc(function()
											bm.Highlight.Enabled = _F
										end)
									end
								end
								for _, bm in _pr(a3.HoopCache) do
									a2.setDrawProp(bm.Circle, "Visible", _F)
									a2.setDrawProp(bm.Label, "Visible", _F)
								end
								bd()
								bf()
								return
							end
							bg(_F)
							local bm = a1.getCamera()
							local bn = a1.getRoot(aR)
							if not bm then
								return
							end
							local bo = aU("BallESPColor", _cr(255, 145, 45))
							if _tf(bo) ~= "Color3" then
								bo = _cr(255, 145, 45)
							end
							for bp, bq in _pr(a3.BallCache) do
								if not bi or not bp.Parent then
									a2.setDrawProp(bq.Circle, "Visible", _F)
									a2.setDrawProp(bq.Label, "Visible", _F)
									if bq.Highlight then
										_pc(function()
											bq.Highlight.Enabled = _F
										end)
									end
								else
									local sp, br = bm:WorldToViewportPoint(bp.Position)
									local bs = bn and _mf((bp.Position - bn.Position).Magnitude) or 0
									local bt = a1.safeGetAttribute(bp, "CurrentOwner", "")
									if br and sp.Z > 0 then
										local bu = _mc(_mf(260 / _mx(sp.Z, 8)), 6, 22)
										a2.setDrawProp(bq.Circle, "Position", _v2(sp.X, sp.Y))
										a2.setDrawProp(bq.Circle, "Radius", bu)
										a2.setDrawProp(bq.Circle, "Color", bo)
										a2.setDrawProp(bq.Circle, "Visible", _T)
										local bw = (bt ~= nil and _ts(bt) ~= "") and _sf("BALL [%s] (%dm)", _ts(bt), bs)
											or _sf("LOOSE BALL (%dm)", bs)
										a2.setDrawProp(bq.Label, "Text", bw)
										a2.setDrawProp(bq.Label, "Position", _v2(sp.X, sp.Y - bu - 15))
										a2.setDrawProp(bq.Label, "Color", bo)
										a2.setDrawProp(bq.Label, "Visible", _T)
									else
										a2.setDrawProp(bq.Circle, "Visible", _F)
										a2.setDrawProp(bq.Label, "Visible", _F)
									end
									if not bq.Highlight or not bq.Highlight.Parent then
										local bu, hl = _pc(function()
											local h = _iw("Highlight")
											h.Name = "ZeroHoopsBallHighlight"
											h.Adornee = bp
											h.FillTransparency = 0.5
											h.OutlineTransparency = 0
											h.Parent = a1.getGuiParent()
											return h
										end)
										if bu and hl then
											bq.Highlight = hl
										end
									end
									if bq.Highlight then
										_pc(function()
											bq.Highlight.FillColor = bo
											bq.Highlight.OutlineColor = bo
											bq.Highlight.Enabled = _T
										end)
									end
								end
							end
							local bp = aU("HoopESPColor", _cr(115, 255, 165))
							if _tf(bp) ~= "Color3" then
								bp = _cr(115, 255, 165)
							end
							for bq, br in _pr(a3.HoopCache) do
								if not bj or not bq.Parent then
									a2.setDrawProp(br.Circle, "Visible", _F)
									a2.setDrawProp(br.Label, "Visible", _F)
								else
									local sp, bs = bm:WorldToViewportPoint(bq.Position)
									local bt = bn and (bq.Position - bn.Position).Magnitude or 0
									if bs and sp.Z > 0 and bt <= 260 then
										a2.setDrawProp(br.Circle, "Position", _v2(sp.X, sp.Y))
										a2.setDrawProp(br.Circle, "Color", bp)
										a2.setDrawProp(br.Circle, "Visible", _T)
										local bu = bt <= 18 and _sf("RIM %.1fm [DUNK]", bt) or _sf("RIM %.1fm", bt)
										a2.setDrawProp(br.Label, "Text", bu)
										a2.setDrawProp(br.Label, "Position", _v2(sp.X, sp.Y - 22))
										a2.setDrawProp(br.Label, "Color", bp)
										a2.setDrawProp(br.Label, "Visible", _T)
									else
										a2.setDrawProp(br.Circle, "Visible", _F)
										a2.setDrawProp(br.Label, "Visible", _F)
									end
								end
							end
							if bk and bn then
								bc()
								local bq = _tn(aU("ContestRingRadius", 16)) or 16
								local br = bn.Position - _vn(0, 2.7, 0)
								local bs = {}
								for i = 1, ba do
									local bt = ((i - 1) / ba) * math.pi * 2
									local wp = br + _vn(math.cos(bt) * bq, 0, math.sin(bt) * bq)
									local sp, bu = bm:WorldToViewportPoint(wp)
									bs[i] = (bu and sp.Z > 0) and _v2(sp.X, sp.Y) or nil
								end
								local bt = _cr(0, 210, 255)
								for i = 1, ba do
									local bu = (i % ba) + 1
									local ln = a3.RingSegments[i]
									local p1, p2 = bs[i], bs[bu]
									if ln and p1 and p2 then
										a2.setDrawProp(ln, "From", p1)
										a2.setDrawProp(ln, "To", p2)
										a2.setDrawProp(ln, "Color", bt)
										a2.setDrawProp(ln, "Visible", _T)
									elseif ln then
										a2.setDrawProp(ln, "Visible", _F)
									end
								end
							else
								bd()
							end
						end
						a3.stepRender = bh
						function a3.clearAll()
							be(a3.BallCache)
							be(a3.HoopCache)
							bf()
							for i = #a3.RingSegments, 1, -1 do
								a2.removeDrawing(a3.RingSegments[i])
								a3.RingSegments[i] = nil
							end
						end
						if aV then
							local bi = a1.getOrCreateGroupbox(aV, "Court & Ball Visuals", "circle-dot")
							a1.addToggleSafe(bi, "BallESP", {
								Text = "Basketball ESP",
								Description = "Highlights loose and carried basketballs across courts",
								Default = _F,
								Callback = function(bj)
									aw.BallESP = bj
									if bj then
										bg(_T)
									end
								end,
							})
							a1.addColorPickerSafe(bi, "BallESPColor", {
								Text = "Ball ESP Color",
								Default = _cr(255, 145, 45),
								Callback = function(bj)
									aw.BallESPColor = bj
								end,
							})
							a1.addToggleSafe(bi, "HoopESP", {
								Text = "Rim / Hoop ESP",
								Description = "Displays court rims with live distance and dunk range",
								Default = _F,
								Callback = function(bj)
									aw.HoopESP = bj
									if bj then
										bg(_T)
									end
								end,
							})
							a1.addColorPickerSafe(bi, "HoopESPColor", {
								Text = "Hoop ESP Color",
								Default = _cr(115, 255, 165),
								Callback = function(bj)
									aw.HoopESPColor = bj
								end,
							})
							a1.addToggleSafe(bi, "ContestRing", {
								Text = "Contest Radius Ring",
								Description = "Draws a 3D ring around you showing defender contest range",
								Default = _F,
								Callback = function(bj)
									aw.ContestRing = bj
								end,
							})
							a1.addSliderSafe(bi, "ContestRingRadius", {
								Text = "Contest Ring Radius",
								Default = 16,
								Min = 6,
								Max = 35,
								Rounding = 0,
								Suffix = "m",
								Callback = function(bj)
									aw.ContestRingRadius = _tn(bj) or 16
								end,
							})
							a1.addToggleSafe(bi, "CourtOOBHighlight", {
								Text = "Highlight OOB Boundaries",
								Description = "Shows court out-of-bounds trigger parts",
								Default = _F,
								Callback = function(bj)
									aw.CourtOOBHighlight = bj
									if not bj then
										bf()
									else
										bg(_T)
									end
								end,
							})
						end
					end
					a4.OrigCanCollide = a4.OrigCanCollide or {}
					a4.OrigPartTrans = a4.OrigPartTrans or {}
					a4.OrigScale = a4.OrigScale or {}
					a4.FlyCFrame = nil
					a4.GhostModel = nil
					a4.GhostMap = {}
					do
						local ba = { "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }
						local function bc()
							for bd, be in _pr(a4.OrigCanCollide) do
								if bd and bd.Parent and bd:IsA("BasePart") then
									_pc(function()
										bd.CanCollide = be
									end)
								end
								a4.OrigCanCollide[bd] = nil
							end
						end
						a4.restoreNoclip = bc
						local function bd(be)
							local bf = a1.getCharacter(aR)
							if not be or not bf then
								bc()
								return
							end
							if type(bf.GetDescendants) ~= "function" then
								return
							end
							local bg, bh = _pc(bf.GetDescendants, bf)
							if not bg or type(bh) ~= "table" then
								return
							end
							for _, bi in _ip(bh) do
								if _tf(bi) == "Instance" and bi:IsA("BasePart") then
									if a4.OrigCanCollide[bi] == nil then
										a4.OrigCanCollide[bi] = bi.CanCollide
									end
									_pc(function()
										bi.CanCollide = _F
									end)
								end
							end
						end
						local function be(dt)
							local bf = aU("FlyEnabled", _F) == _T
							local bg = a1.getRoot(aR)
							local bh = a1.getHumanoid(aR)
							local bi = a1.getCamera()
							if not bf or not bg or not bh or not bi then
								if a4.FlyCFrame ~= nil then
									a4.FlyCFrame = nil
									if bh and not aU("RagdollMode", _F) then
										_pc(function()
											bh.PlatformStand = _F
										end)
									end
								end
								return
							end
							if a4.FlyCFrame == nil then
								a4.FlyCFrame = bg.CFrame
							end
							_pc(function()
								bh.PlatformStand = _T
							end)
							local bj = _V3.zero
							if aD and type(aD.IsKeyDown) == "function" then
								local bk = type(aD.GetFocusedTextBox) == "function" and aD:GetFocusedTextBox() ~= nil
								if not bk then
									local bl = bi.CFrame.LookVector
									local bm = bi.CFrame.RightVector
									if aD:IsKeyDown(Enum.KeyCode.W) then
										bj = bj + bl
									end
									if aD:IsKeyDown(Enum.KeyCode.S) then
										bj = bj - bl
									end
									if aD:IsKeyDown(Enum.KeyCode.D) then
										bj = bj + bm
									end
									if aD:IsKeyDown(Enum.KeyCode.A) then
										bj = bj - bm
									end
									if aD:IsKeyDown(Enum.KeyCode.Space) then
										bj = bj + _vn(0, 1, 0)
									end
									if aD:IsKeyDown(Enum.KeyCode.LeftShift) then
										bj = bj - _vn(0, 1, 0)
									end
								end
							end
							local bk = _tn(aU("FlySpeed", 55)) or 55
							if bj.Magnitude > 0.01 then
								a4.FlyCFrame = a4.FlyCFrame + (bj.Unit * bk * _mn(dt or 0.016, 0.1))
							end
							local bl = bi.CFrame - bi.CFrame.Position
							local bm = _cf(a4.FlyCFrame.Position) * bl
							a4.FlyCFrame = bm
							_pc(function()
								bg.CFrame = bm
							end)
							a1.safeSetLinearVelocity(bg, _V3.zero)
							a1.safeSetAngularVelocity(bg, _V3.zero)
						end
						local function bf(dt)
							local bg = a1.getRoot(aR)
							local bh = a1.getHumanoid(aR)
							if not bg or not bh then
								return
							end
							local bi = aU("SpinBot", _F) == _T
							local bj = aU("SpinAngularVelocity", _F) == _T
							if not bi then
								if bj then
									a1.safeSetAngularVelocity(bg, _V3.zero)
								end
								return
							end
							if bj then
								local bk = _tn(aU("SpinSpeed", 360)) or 360
								local bl = _mr(bk)
								local bm = _ts(aU("SpinMode", "Smooth"))
								if bm == "Chaos" then
									a1.safeSetAngularVelocity(bg, _vn(math.random(-15, 15), bl, math.random(-15, 15)))
								else
									a1.safeSetAngularVelocity(bg, _vn(0, bl, 0))
								end
							end
							local _ = dt
						end
						local function bg()
							local bh = a1.getHumanoid(aR)
							if not bh then
								return
							end
							if aU("SitMode", _F) == _T then
								_pc(function()
									if not bh.Sit then
										bh.Sit = _T
									end
								end)
							end
							if aU("RagdollMode", _F) == _T then
								_pc(function()
									if not bh.PlatformStand then
										bh.PlatformStand = _T
									end
								end)
							end
						end
						local function bh()
							if aU("WalkSpeedLock", _F) ~= _T then
								return
							end
							local bi = a1.getHumanoid(aR)
							local bj = _tn(aU("WalkSpeed", 24)) or 24
							if bi then
								if aw.OrigWalkSpeed == nil then
									_pc(function()
										aw.OrigWalkSpeed = bi.WalkSpeed
									end)
								end
								_pc(function()
									if bi.WalkSpeed ~= bj then
										bi.WalkSpeed = bj
									end
								end)
							end
						end
						local function bi()
							local bj = a1.getHumanoid(aR)
							if not bj then
								return
							end
							a1.safeBindStateChanged(bj, "MovementHumStateChanged", function(_, bk)
								if aU("SitMode", _F) == _T and bk ~= Enum.HumanoidStateType.Seated then
									_pc(function()
										bj.Sit = _T
									end)
								end
								if aU("RagdollMode", _F) == _T and bk ~= Enum.HumanoidStateType.PlatformStanding then
									_pc(function()
										bj.PlatformStand = _T
									end)
								end
							end)
						end
						a4.bindHumanoidStateGuard = bi
						local function bj(dt)
							if S.Unloaded then
								return
							end
							if aU("NoclipEnabled", _F) == _T then
								bd(_T)
							end
							be(dt)
							bf(dt)
							bg()
							bh()
						end
						a4.step = bj
						function a4.applyInvisibility(bk)
							local bl = a1.getCharacter(aR)
							if not bl then
								if bk then
									aS("Invisible", "No active character right now", "Warning", 2)
								end
								return
							end
							if type(bl.GetDescendants) ~= "function" then
								return
							end
							local bm, bn = _pc(bl.GetDescendants, bl)
							if not bm or type(bn) ~= "table" then
								return
							end
							for _, bo in _ip(bn) do
								if _tf(bo) == "Instance" and (bo:IsA("BasePart") or bo:IsA("Decal")) then
									if bk then
										if a4.OrigPartTrans[bo] == nil then
											a4.OrigPartTrans[bo] = bo.Transparency
										end
										_pc(function()
											bo.Transparency = 1
										end)
									else
										local bp = a4.OrigPartTrans[bo]
										if bp ~= nil then
											_pc(function()
												bo.Transparency = bp
											end)
											a4.OrigPartTrans[bo] = nil
										end
									end
								end
							end
						end
						function a4.applyAvatarScale(bk, bl)
							local bm = a1.getHumanoid(aR)
							if not bm then
								if bk then
									aS("Avatar Scale", "No character found right now", "Warning", 2)
								end
								return
							end
							local bn = _mc(_tn(bl) or 1, 0.3, 5)
							local bo = _F
							for _, bp in _ip(ba) do
								local nv = a1.safeFindChild(bm, bp, _F)
								if nv and nv:IsA("NumberValue") then
									bo = _T
									if bk then
										if a4.OrigScale[nv] == nil then
											a4.OrigScale[nv] = nv.Value
										end
										_pc(function()
											nv.Value = bn
										end)
									else
										local bq = a4.OrigScale[nv]
										if bq ~= nil then
											_pc(function()
												nv.Value = bq
											end)
											a4.OrigScale[nv] = nil
										end
									end
								end
							end
							if bk and not bo then
								aS("Avatar Scale", "Scale NumberValues unavailable (R6 avatar)", "Warning", 3)
							end
						end
						function a4.applyBigHead(bk)
							local bl = a1.getHumanoid(aR)
							if not bl then
								if bk then
									aS("Big Head", "No character found right now", "Warning", 2)
								end
								return
							end
							local bm = a1.safeFindChild(bl, "HeadScale", _F)
							if not bm or not bm:IsA("NumberValue") then
								if bk then
									aS("Big Head", "No HeadScale found (R6 avatar)", "Warning", 3)
								end
								return
							end
							if bk then
								if a4.OrigScale[bm] == nil then
									a4.OrigScale[bm] = bm.Value
								end
								_pc(function()
									bm.Value = 3
								end)
							else
								local bn = a4.OrigScale[bm] or 1
								_pc(function()
									bm.Value = bn
								end)
								a4.OrigScale[bm] = nil
							end
						end
						function a4.triggerFling(bk)
							local bl = a1.getRoot(aR)
							if not bl then
								aS("Fling", "No character root found", "Warning", 2)
								return
							end
							local bm = bk and 180 or 80
							local bn = bk and 1400 or 320
							local bo = _vn(math.random(-bm, bm), bn, math.random(-bm, bm))
							if a1.safeSetLinearVelocity(bl, bo) then
								aS("Launch", bk and "Mega launch applied" or "Launch applied", "Info", 2)
							end
						end
					end
					do
						local ba = {
							Script = _T,
							LocalScript = _T,
							ModuleScript = _T,
							Humanoid = _T,
							Animator = _T,
							BodyVelocity = _T,
							BodyGyro = _T,
							BodyPosition = _T,
							AlignPosition = _T,
							AlignOrientation = _T,
							LinearVelocity = _T,
							AngularVelocity = _T,
							Sound = _T,
						}
						local function bc()
							if a4.GhostModel then
								_pc(function()
									a4.GhostModel:Destroy()
								end)
								a4.GhostModel = nil
							end
							table.clear(a4.GhostMap)
						end
						a4.destroyGhostRig = bc
						local function bd(be)
							if not be then
								return
							end
							if be:IsA("BasePart") then
								_pc(function()
									be.Anchored = _T
									be.CanCollide = _F
									be.CanTouch = _F
									be.CanQuery = _F
									be.Transparency = _mc(be.Transparency + 0.35, 0.35, 0.92)
								end)
							end
							if type(be.GetDescendants) == "function" then
								local bf, bg = _pc(be.GetDescendants, be)
								if bf and type(bg) == "table" then
									for _, bh in _ip(bg) do
										if ba[bh.ClassName] then
											_pc(function()
												bh:Destroy()
											end)
										elseif bh:IsA("BasePart") then
											_pc(function()
												bh.Anchored = _T
												bh.CanCollide = _F
												bh.CanTouch = _F
												bh.CanQuery = _F
												bh.Transparency = _mc(bh.Transparency + 0.35, 0.35, 0.92)
											end)
										end
									end
								end
							end
						end
						local function be()
							bc()
							local bf = a1.getCharacter(aR)
							local ws = workspace
							if not bf or not ws then
								return _F
							end
							local bg, bh = _pc(function()
								return bf.Archivable
							end)
							_pc(function()
								bf.Archivable = _T
							end)
							local bi, bj = _pc(bf.Clone, bf)
							if bg then
								_pc(function()
									bf.Archivable = bh
								end)
							end
							if not bi or not bj then
								return _F
							end
							bj.Name = "ZeroHoopsGhostRig"
							bd(bj)
							bj.Parent = ws
							a4.GhostModel = bj
							local bk, bl = _pc(bf.GetDescendants, bf)
							if bk and type(bl) == "table" then
								for _, bm in _ip(bl) do
									if bm:IsA("BasePart") then
										local bn = a1.safeFindChild(bj, bm.Name, _T)
										if bn and bn:IsA("BasePart") then
											_tin(a4.GhostMap, { src = bm, dst = bn })
										end
									end
								end
							end
							return _T
						end
						local function bf(dt)
							if aU("VisualGhostRig", _F) ~= _T then
								if a4.GhostModel then
									bc()
								end
								return
							end
							if not a4.GhostModel or not a4.GhostModel.Parent then
								be()
								return
							end
							local bg = _mn((dt or 0.016) * 8, 1)
							for _, bh in _ip(a4.GhostMap) do
								if bh.src and bh.src.Parent and bh.dst and bh.dst.Parent then
									_pc(function()
										bh.dst.CFrame = bh.dst.CFrame:Lerp(bh.src.CFrame, bg)
									end)
								end
							end
						end
						a4.stepGhost = bf
						function a4.restoreAll()
							a4.restoreNoclip()
							a4.applyInvisibility(_F)
							a4.applyAvatarScale(_F, 1)
							a4.applyBigHead(_F)
							bc()
							a4.FlyCFrame = nil
							local bg = a1.getHumanoid(aR)
							if bg then
								_pc(function()
									bg.Sit = _F
									bg.PlatformStand = _F
									if aw.OrigWalkSpeed ~= nil then
										bg.WalkSpeed = aw.OrigWalkSpeed
									end
								end)
							end
							local bh = a1.getRoot(aR)
							if bh then
								a1.safeSetAngularVelocity(bh, _V3.zero)
							end
						end
						a1.bindControlChange("WalkSpeedEnabled", function(bg)
							aw.WalkSpeedEnabled = bg and _T or _F
						end)
						a1.bindControlChange("WalkSpeed", function(bg)
							aw.WalkSpeed = _tn(bg) or 24
						end)
						a1.bindControlChange("SpinBot", function(bg)
							aw.SpinBot = bg and _T or _F
							if not aw.SpinBot then
								local bh = a1.getRoot(aR)
								if bh then
									a1.safeSetAngularVelocity(bh, _V3.zero)
								end
							end
						end)
						a1.bindControlChange("SpinMode", function(bg)
							aw.SpinMode = _ts(bg or "Smooth")
						end)
						a1.bindControlChange("SpinSpeed", function(bg)
							aw.SpinSpeed = _tn(bg) or 360
						end)
						a1.bindControlChange("InfJump", function(bg)
							aw.InfJump = bg and _T or _F
						end)
						if aR and aR.CharacterAdded then
							a1.trackConn("MovementCharAdded", aR.CharacterAdded, function()
								task.defer(function()
									a4.bindHumanoidStateGuard()
									if aU("InvisibleChar", _F) == _T then
										a4.applyInvisibility(_T)
									end
									if aU("AvatarScaleEnabled", _F) == _T then
										a4.applyAvatarScale(_T, aU("AvatarScaleValue", 1))
									elseif aU("BigHead", _F) == _T then
										a4.applyBigHead(_T)
									end
								end)
							end)
						end
						a4.bindHumanoidStateGuard()
						if aV then
							local bg = a1.getOrCreateGroupbox(aV, "Movement & Spin", "footprints")
							a1.addToggleSafe(bg, "WalkSpeedLock", {
								Text = "Anti-Slow WalkSpeed Lock",
								Description = "Keeps your configured WalkSpeed enforced against game slows",
								Default = _F,
								Callback = function(bh)
									aw.WalkSpeedLock = bh
									if not bh and aw.OrigWalkSpeed ~= nil and not aU("WalkSpeedEnabled", _F) then
										local bi = a1.getHumanoid(aR)
										if bi then
											_pc(function()
												bi.WalkSpeed = aw.OrigWalkSpeed
											end)
										end
									end
								end,
							})
							a1.addToggleSafe(bg, "SpinAngularVelocity", {
								Text = "Physics Angular Spin",
								Description = "Uses AssemblyAngularVelocity alongside Spin Bot",
								Default = _F,
								Callback = function(bh)
									aw.SpinAngularVelocity = bh
									if not bh then
										local bi = a1.getRoot(aR)
										if bi then
											a1.safeSetAngularVelocity(bi, _V3.zero)
										end
									end
								end,
							})
							local bh = a1.addToggleSafe(bg, "FlyEnabled", {
								Text = "Fly",
								Description = "WASD + Space/Shift camera-relative flight",
								Default = _F,
								Callback = function(bi)
									aw.FlyEnabled = bi
									if not bi then
										a4.FlyCFrame = nil
										local bj = a1.getHumanoid(aR)
										if bj and not aU("RagdollMode", _F) then
											_pc(function()
												bj.PlatformStand = _F
											end)
										end
									end
								end,
							})
							if bh and at and type(at.BindKeybind) == "function" then
								_pc(at.BindKeybind, at, bh, { Default = nil, Mode = "Toggle" })
							end
							a1.addSliderSafe(bg, "FlySpeed", {
								Text = "Fly Speed",
								Default = 55,
								Min = 15,
								Max = 200,
								Rounding = 0,
								Callback = function(bi)
									aw.FlySpeed = _tn(bi) or 55
								end,
							})
							a1.addToggleSafe(bg, "NoclipEnabled", {
								Text = "Noclip",
								Description = "Disables collisions on your character parts",
								Default = _F,
								Callback = function(bi)
									aw.NoclipEnabled = bi
									if not bi then
										a4.restoreNoclip()
									end
								end,
							})
							local bi = a1.getOrCreateGroupbox(aV, "Avatar & Physics", "user")
							a1.addToggleSafe(bi, "SitMode", {
								Text = "Force Sit",
								Description = "Keeps your character in a seated state",
								Default = _F,
								Callback = function(bj)
									aw.SitMode = bj
									local bk = a1.getHumanoid(aR)
									if bk then
										_pc(function()
											bk.Sit = bj
										end)
									end
								end,
							})
							a1.addToggleSafe(bi, "RagdollMode", {
								Text = "Force Ragdoll / PlatformStand",
								Default = _F,
								Callback = function(bj)
									aw.RagdollMode = bj
									local bk = a1.getHumanoid(aR)
									if bk then
										_pc(function()
											bk.PlatformStand = bj
										end)
									end
								end,
							})
							a1.addToggleSafe(bi, "InvisibleChar", {
								Text = "Client Invisible",
								Description = "Hides your character parts and decals locally",
								Default = _F,
								Callback = function(bj)
									aw.InvisibleChar = bj
									a4.applyInvisibility(bj)
								end,
							})
							a1.addToggleSafe(bi, "BigHead", {
								Text = "Big Head (R15)",
								Default = _F,
								Callback = function(bj)
									aw.BigHead = bj
									a4.applyBigHead(bj)
								end,
							})
							a1.addToggleSafe(bi, "AvatarScaleEnabled", {
								Text = "Custom Avatar Scale (R15)",
								Default = _F,
								Callback = function(bj)
									aw.AvatarScaleEnabled = bj
									a4.applyAvatarScale(bj, aU("AvatarScaleValue", 1))
								end,
							})
							a1.addSliderSafe(bi, "AvatarScaleValue", {
								Text = "Scale Multiplier",
								Default = 1.0,
								Min = 0.3,
								Max = 5.0,
								Decimals = 1,
								Callback = function(bj)
									aw.AvatarScaleValue = _tn(bj) or 1.0
									if aU("AvatarScaleEnabled", _F) == _T then
										a4.applyAvatarScale(_T, aw.AvatarScaleValue)
									end
								end,
							})
							a1.addToggleSafe(bi, "VisualGhostRig", {
								Text = "Trail Ghost Rig",
								Description = "Renders a delayed translucent clone following your moves",
								Default = _F,
								Callback = function(bj)
									aw.VisualGhostRig = bj
									if not bj then
										a4.destroyGhostRig()
									else
										be()
									end
								end,
							})
							a1.addButtonSafe(bi, {
								Text = "Launch Up (Fling)",
								Description = "Applies an upward velocity burst to your root part",
								Callback = function()
									a4.triggerFling(_F)
								end,
							})
							a1.addButtonSafe(bi, {
								Text = "Mega Launch",
								Description = "Applies a high-altitude vertical impulse",
								Callback = function()
									a4.triggerFling(_T)
								end,
							})
						end
					end
					a5.OrigFOV = nil
					a5.OrigMinZoom = nil
					a5.OrigMaxZoom = nil
					a5.OrigCameraType = nil
					a5.FreecamCF = nil
					a5.FreecamYaw = 0
					a5.FreecamPitch = 0
					a5.FreecamActive = _F
					a5.SpectateTarget = nil
					do
						local function ba()
							if not aR then
								return
							end
							if a5.OrigMinZoom == nil then
								_pc(function()
									a5.OrigMinZoom = aR.CameraMinZoomDistance
								end)
							end
							if a5.OrigMaxZoom == nil then
								_pc(function()
									a5.OrigMaxZoom = aR.CameraMaxZoomDistance
								end)
							end
						end
						local function bc()
							if not aR then
								return
							end
							if a5.OrigMinZoom ~= nil then
								_pc(function()
									aR.CameraMinZoomDistance = a5.OrigMinZoom
								end)
								a5.OrigMinZoom = nil
							end
							if a5.OrigMaxZoom ~= nil then
								_pc(function()
									aR.CameraMaxZoomDistance = a5.OrigMaxZoom
								end)
								a5.OrigMaxZoom = nil
							end
						end
						local function bd()
							local be = a1.getCamera()
							if be and a5.OrigFOV ~= nil then
								_pc(function()
									be.FieldOfView = a5.OrigFOV
								end)
								a5.OrigFOV = nil
							end
						end
						local function be()
							local bf = a1.getCamera()
							local bg = a1.getHumanoid(aR)
							if bf and bg then
								_pc(function()
									bf.CameraSubject = bg
								end)
							end
							a5.SpectateTarget = nil
						end
						local function bf()
							if not a5.FreecamActive then
								return
							end
							a5.FreecamActive = _F
							a5.FreecamCF = nil
							local bg = a1.getCamera()
							if bg then
								_pc(function()
									bg.CameraType = a5.OrigCameraType or Enum.CameraType.Custom
								end)
							end
							local bh = a1.getRoot(aR)
							if bh then
								_pc(function()
									bh.Anchored = _F
								end)
							end
							if aD then
								_pc(function()
									aD.MouseBehavior = Enum.MouseBehavior.Default
								end)
							end
						end
						local function bg()
							local bh = { "None" }
							if not aA then
								return bh
							end
							for _, bi in _ip(aA:GetPlayers()) do
								if bi ~= aR then
									_tin(bh, _ts(bi.Name))
								end
							end
							table.sort(bh, function(a, b)
								if a == "None" then
									return _T
								end
								if b == "None" then
									return _F
								end
								return a:lower() < b:lower()
							end)
							return bh
						end
						local function bh()
							local bi = a1.getControl("SpectateTargetName")
							if bi and type(bi.SetValues) == "function" then
								_pc(bi.SetValues, bi, bg())
							end
						end
						a5.refreshSpectateList = bh
						local function bi(bj)
							if not aA or not bj or bj == "" or bj == "None" then
								return nil
							end
							local bk = _ts(bj):lower()
							for _, bl in _ip(aA:GetPlayers()) do
								if bl ~= aR then
									if _ts(bl.Name):lower() == bk or _ts(bl.DisplayName):lower() == bk then
										return bl
									end
								end
							end
							return nil
						end
						local function bj(dt)
							if S.Unloaded then
								return
							end
							local bk = a1.getCamera()
							if not bk then
								return
							end
							if aU("CameraFOVEnabled", _F) == _T then
								if a5.OrigFOV == nil then
									_pc(function()
										a5.OrigFOV = bk.FieldOfView
									end)
								end
								local bl = _mc(_tn(aU("CameraFOV", 80)) or 80, 40, 120)
								_pc(function()
									if bk.FieldOfView ~= bl then
										bk.FieldOfView = bl
									end
								end)
							elseif a5.OrigFOV ~= nil then
								bd()
							end
							if aU("ForceThirdPerson", _F) == _T and aR then
								ba()
								_pc(function()
									if aR.CameraMode ~= Enum.CameraMode.Classic then
										aR.CameraMode = Enum.CameraMode.Classic
									end
									if aR.CameraMinZoomDistance < 4 then
										aR.CameraMinZoomDistance = 4
									end
									if aR.CameraMaxZoomDistance < 48 then
										aR.CameraMaxZoomDistance = 48
									end
								end)
							elseif a5.OrigMinZoom ~= nil or a5.OrigMaxZoom ~= nil then
								bc()
							end
							if aU("SpectateEnabled", _F) == _T then
								local bl = _ts(aU("SpectateTargetName", "None") or "None")
								local bm = bi(bl)
								if bm then
									local bn = a1.getHumanoid(bm)
									if bn then
										_pc(function()
											if bk.CameraSubject ~= bn then
												bk.CameraSubject = bn
											end
										end)
										a5.SpectateTarget = bm
									end
								else
									be()
								end
							elseif a5.SpectateTarget ~= nil then
								be()
							end
							if aU("FreecamEnabled", _F) == _T then
								if not a5.FreecamActive then
									a5.FreecamActive = _T
									_pc(function()
										a5.OrigCameraType = bk.CameraType
									end)
									a5.FreecamCF = bk.CFrame
									local rx, ry = bk.CFrame:ToEulerAnglesYXZ()
									a5.FreecamPitch = rx
									a5.FreecamYaw = ry
									local bl = a1.getRoot(aR)
									if bl and aU("FreecamAnchorRoot", _T) == _T then
										_pc(function()
											bl.Anchored = _T
										end)
									end
								end
								_pc(function()
									bk.CameraType = Enum.CameraType.Scriptable
								end)
								if aD then
									local bl = type(aD.IsMouseButtonPressed) == "function"
										and aD:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
									if bl and type(aD.GetMouseDelta) == "function" then
										local bm, bn = _pc(aD.GetMouseDelta, aD)
										if bm and _tf(bn) == "Vector2" then
											local bo = (_tn(aU("FreecamSensitivity", 0.35)) or 0.35) * 0.008
											a5.FreecamYaw = a5.FreecamYaw - bn.X * bo
											a5.FreecamPitch = _mc(a5.FreecamPitch - bn.Y * bo, -1.45, 1.45)
										end
									end
								end
								local bl = _CF.fromEulerAnglesYXZ(a5.FreecamPitch, a5.FreecamYaw, 0)
								local bm = a5.FreecamCF and a5.FreecamCF.Position or bk.CFrame.Position
								local bn = _V3.zero
								if aD and type(aD.IsKeyDown) == "function" then
									local bo = type(aD.GetFocusedTextBox) == "function"
										and aD:GetFocusedTextBox() ~= nil
									if not bo then
										if aD:IsKeyDown(Enum.KeyCode.W) then
											bn = bn + bl.LookVector
										end
										if aD:IsKeyDown(Enum.KeyCode.S) then
											bn = bn - bl.LookVector
										end
										if aD:IsKeyDown(Enum.KeyCode.D) then
											bn = bn + bl.RightVector
										end
										if aD:IsKeyDown(Enum.KeyCode.A) then
											bn = bn - bl.RightVector
										end
										if aD:IsKeyDown(Enum.KeyCode.E) or aD:IsKeyDown(Enum.KeyCode.Space) then
											bn = bn + _vn(0, 1, 0)
										end
										if aD:IsKeyDown(Enum.KeyCode.Q) or aD:IsKeyDown(Enum.KeyCode.LeftControl) then
											bn = bn - _vn(0, 1, 0)
										end
									end
								end
								local bo = _tn(aU("FreecamSpeed", 48)) or 48
								if aD and type(aD.IsKeyDown) == "function" and aD:IsKeyDown(Enum.KeyCode.LeftShift) then
									bo = bo * 2
								end
								if bn.Magnitude > 0.01 then
									bm = bm + bn.Unit * bo * _mn(dt or 0.016, 0.1)
								end
								a5.FreecamCF = _cf(bm) * bl
								_pc(function()
									bk.CFrame = a5.FreecamCF
								end)
							elseif a5.FreecamActive then
								bf()
							end
						end
						a5.stepRender = bj
						function a5.restoreAll()
							bf()
							be()
							bd()
							bc()
						end
						if aA then
							a1.trackConn("SpectatePlrAdded", aA.PlayerAdded, bh)
							a1.trackConn("SpectatePlrRemoved", aA.PlayerRemoving, function(bk)
								if a5.SpectateTarget == bk then
									be()
								end
								bh()
							end)
						end
						if aV then
							local bk = a1.getOrCreateGroupbox(aV, "Camera & Spectate", "camera")
							a1.addToggleSafe(bk, "CameraFOVEnabled", {
								Text = "Override Camera FOV",
								Default = _F,
								Callback = function(bl)
									aw.CameraFOVEnabled = bl
									if not bl then
										bd()
									end
								end,
							})
							a1.addSliderSafe(bk, "CameraFOV", {
								Text = "Field of View",
								Default = 80,
								Min = 40,
								Max = 120,
								Rounding = 0,
								Callback = function(bl)
									aw.CameraFOV = _tn(bl) or 80
								end,
							})
							a1.addToggleSafe(bk, "ForceThirdPerson", {
								Text = "Unlock Third-Person Zoom",
								Description = "Keeps camera in classic third-person with extended zoom",
								Default = _F,
								Callback = function(bl)
									aw.ForceThirdPerson = bl
									if not bl then
										bc()
									end
								end,
							})
							local bl = a1.addToggleSafe(bk, "FreecamEnabled", {
								Text = "Freecam (Hold RMB + WASD)",
								Description = "Detaches camera to inspect the court freely",
								Default = _F,
								Callback = function(bm)
									aw.FreecamEnabled = bm
									if not bm then
										bf()
									end
								end,
							})
							if bl and at and type(at.BindKeybind) == "function" then
								_pc(at.BindKeybind, at, bl, { Default = nil, Mode = "Toggle" })
							end
							a1.addSliderSafe(bk, "FreecamSpeed", {
								Text = "Freecam Speed",
								Default = 48,
								Min = 10,
								Max = 150,
								Rounding = 0,
								Callback = function(bm)
									aw.FreecamSpeed = _tn(bm) or 48
								end,
							})
							a1.addDropdownSafe(bk, "SpectateTargetName", {
								Text = "Spectate Player",
								Values = bg(),
								Default = "None",
								Callback = function(bm)
									aw.SpectateTargetName = _ts(bm or "None")
								end,
							})
							a1.addToggleSafe(bk, "SpectateEnabled", {
								Text = "Enable Spectate",
								Default = _F,
								Callback = function(bm)
									aw.SpectateEnabled = bm
									if not bm then
										be()
									end
								end,
							})
							a1.addButtonSafe(bk, {
								Text = "Refresh Player List",
								Callback = function()
									bh()
									aS("Spectate", "Player list updated", "Info", 2)
								end,
							})
						end
					end
					a6.SavedLighting = a6.SavedLighting or {}
					a6.SavedAtmosphere = a6.SavedAtmosphere or {}
					a6.SavedParticles = a6.SavedParticles or {}
					a6.SavedMaterials = a6.SavedMaterials or {}
					a6.FpsBoostApplied = _F
					do
						local function ba(bc)
							if not aF or a6.SavedLighting[bc] ~= nil then
								return
							end
							_pc(function()
								a6.SavedLighting[bc] = aF[bc]
							end)
						end
						local function bc()
							if not aF then
								return
							end
							for bd, be in _pr(a6.SavedLighting) do
								_pc(function()
									aF[bd] = be
								end)
								a6.SavedLighting[bd] = nil
							end
							for bd, be in _pr(a6.SavedAtmosphere) do
								if bd and bd.Parent then
									_pc(function()
										bd.Density = be.Density
										bd.Haze = be.Haze
									end)
								end
								a6.SavedAtmosphere[bd] = nil
							end
						end
						local function bd(be)
							if be == a6.FpsBoostApplied then
								return
							end
							a6.FpsBoostApplied = be
							local ws = workspace
							if be then
								if aF then
									ba("GlobalShadows")
									_pc(function()
										aF.GlobalShadows = _F
									end)
								end
								if ws and type(ws.GetDescendants) == "function" then
									local bf, bg = _pc(ws.GetDescendants, ws)
									if bf and type(bg) == "table" then
										for _, bh in _ip(bg) do
											if _tf(bh) == "Instance" then
												if bh:IsA("ParticleEmitter") or bh:IsA("Trail") or bh:IsA("Beam") then
													if a6.SavedParticles[bh] == nil then
														_pc(function()
															a6.SavedParticles[bh] = bh.Enabled
															bh.Enabled = _F
														end)
													end
												elseif bh:IsA("BasePart") then
													if a6.SavedMaterials[bh] == nil then
														_pc(function()
															a6.SavedMaterials[bh] =
																{ Material = bh.Material, CastShadow = bh.CastShadow }
															bh.Material = Enum.Material.SmoothPlastic
															bh.CastShadow = _F
														end)
													end
												end
											end
										end
									end
								end
							else
								for bf, bg in _pr(a6.SavedParticles) do
									if bf and bf.Parent then
										_pc(function()
											bf.Enabled = bg
										end)
									end
									a6.SavedParticles[bf] = nil
								end
								for bf, bg in _pr(a6.SavedMaterials) do
									if bf and bf.Parent then
										_pc(function()
											bf.Material = bg.Material
											bf.CastShadow = bg.CastShadow
										end)
									end
									a6.SavedMaterials[bf] = nil
								end
								if aF and a6.SavedLighting.GlobalShadows ~= nil and aU("Fullbright", _F) ~= _T then
									_pc(function()
										aF.GlobalShadows = a6.SavedLighting.GlobalShadows
									end)
									a6.SavedLighting.GlobalShadows = nil
								end
							end
						end
						local function be()
							if S.Unloaded or not aF then
								return
							end
							local fb = aU("Fullbright", _F) == _T
							local bf = aU("NoFog", _F) == _T
							local bg = aU("ClockTimeEnabled", _F) == _T
							if fb then
								ba("Brightness")
								ba("Ambient")
								ba("OutdoorAmbient")
								ba("GlobalShadows")
								_pc(function()
									aF.Brightness = 2.2
									aF.Ambient = _cr(190, 190, 190)
									aF.OutdoorAmbient = _cr(190, 190, 190)
									aF.GlobalShadows = _F
								end)
							end
							if bf then
								ba("FogEnd")
								ba("FogStart")
								_pc(function()
									aF.FogStart = 100000
									aF.FogEnd = 100000
								end)
								if type(aF.GetChildren) == "function" then
									local bh, bi = _pc(aF.GetChildren, aF)
									if bh and type(bi) == "table" then
										for _, bj in _ip(bi) do
											if _tf(bj) == "Instance" and bj:IsA("Atmosphere") then
												if a6.SavedAtmosphere[bj] == nil then
													_pc(function()
														a6.SavedAtmosphere[bj] =
															{ Density = bj.Density, Haze = bj.Haze }
													end)
												end
												_pc(function()
													bj.Density = 0
													bj.Haze = 0
												end)
											end
										end
									end
								end
							end
							if bg then
								ba("ClockTime")
								local t = _mc(_tn(aU("ClockTimeValue", 14)) or 14, 0, 24)
								_pc(function()
									aF.ClockTime = t
								end)
							end
							if not fb and not bf and not bg and not a6.FpsBoostApplied then
								if next(a6.SavedLighting) ~= nil or next(a6.SavedAtmosphere) ~= nil then
									bc()
								end
							end
						end
						a6.stepRender = be
						function a6.restoreAll()
							bd(_F)
							bc()
						end
						if aV then
							local bf = a1.getOrCreateGroupbox(aV, "World & Performance Visuals", "sun")
							a1.addToggleSafe(bf, "Fullbright", {
								Text = "Fullbright",
								Description = "Removes dark shadows across indoor and outdoor courts",
								Default = _F,
								Callback = function(bg)
									aw.Fullbright = bg
									if not bg then
										bc()
									end
								end,
							})
							a1.addToggleSafe(bf, "NoFog", {
								Text = "No Fog / Clear Atmosphere",
								Default = _F,
								Callback = function(bg)
									aw.NoFog = bg
									if not bg then
										bc()
									end
								end,
							})
							a1.addToggleSafe(bf, "ClockTimeEnabled", {
								Text = "Override Time of Day",
								Default = _F,
								Callback = function(bg)
									aw.ClockTimeEnabled = bg
									if not bg and aF and a6.SavedLighting.ClockTime ~= nil then
										_pc(function()
											aF.ClockTime = a6.SavedLighting.ClockTime
										end)
										a6.SavedLighting.ClockTime = nil
									end
								end,
							})
							a1.addSliderSafe(bf, "ClockTimeValue", {
								Text = "Clock Time (Hours)",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(bg)
									aw.ClockTimeValue = _tn(bg) or 14
								end,
							})
							a1.addToggleSafe(bf, "FPSBoost", {
								Text = "FPS Boost (Low Graphics)",
								Description = "Simplifies court materials, shadows and particles",
								Default = _F,
								Callback = function(bg)
									aw.FPSBoost = bg
									bd(bg)
								end,
							})
							a1.addSliderSafe(bf, "FPSCapValue", {
								Text = "FPS Cap (0 = Unlimited)",
								Default = 0,
								Min = 0,
								Max = 360,
								Rounding = 0,
								Callback = function(bg)
									local bh = _mf(_tn(bg) or 0)
									aw.FPSCapValue = bh
									local bi = a1.getExecGlobal("setfpscap")
									if type(bi) == "function" then
										_pc(bi, bh)
									end
								end,
							})
						end
					end
					a7.StartedAt = os.clock()
					a7.FrameCount = 0
					a7.LastSampleAt = os.clock()
					a7.CurrentFps = 60
					a7.CrosshairLines = {}
					a7.CrosshairDot = nil
					a7.HudGui = nil
					a7.HudLabel = nil
					a7.LastHudTextAt = 0
					do
						local function ba()
							for i = #a7.CrosshairLines, 1, -1 do
								a2.removeDrawing(a7.CrosshairLines[i])
								a7.CrosshairLines[i] = nil
							end
							if a7.CrosshairDot then
								a2.removeDrawing(a7.CrosshairDot)
								a7.CrosshairDot = nil
							end
						end
						local function bc()
							if #a7.CrosshairLines == 4 then
								return
							end
							for i = 1, 4 do
								a7.CrosshairLines[i] = a2.newDrawing(
									"Line",
									{ Visible = _F, Thickness = 1.8, Color = _cr(0, 210, 255), Transparency = 1, ZIndex = 6 }
								)
							end
							a7.CrosshairDot = a2.newDrawing(
								"Circle",
								{
									Visible = _F,
									Filled = _T,
									NumSides = 12,
									Radius = 2,
									Color = _cr(255, 255, 255),
									Transparency = 1,
									ZIndex = 7,
								}
							)
						end
						local function bd()
							if a7.HudGui then
								_pc(function()
									a7.HudGui:Destroy()
								end)
								a7.HudGui = nil
								a7.HudLabel = nil
							end
						end
						local function be()
							if a7.HudGui and a7.HudGui.Parent and a7.HudLabel then
								return _T
							end
							bd()
							local bf = a1.getGuiParent()
							if not bf then
								return _F
							end
							local ok, bg = _pc(function()
								local sg = _iw("ScreenGui")
								sg.Name = "ZeroHoopsPerfHud"
								sg.IgnoreGuiInset = _T
								sg.ResetOnSpawn = _F
								sg.DisplayOrder = 500
								sg.Parent = bf
								local bh = _iw("TextLabel")
								bh.Name = "TelemetryLabel"
								bh.AnchorPoint = _v2(0.5, 0)
								bh.Position = _un(0.5, 0, 0, 10)
								bh.Size = _uo(420, 26)
								bh.BackgroundColor3 = _cr(16, 18, 24)
								bh.BackgroundTransparency = 0.25
								bh.BorderSizePixel = 0
								bh.Font = Enum.Font.Code
								bh.TextSize = 13
								bh.TextColor3 = _cr(230, 240, 255)
								bh.Text = "KATALYST | FPS: --"
								bh.Parent = sg
								local bi = _iw("UICorner")
								bi.CornerRadius = UDim.new(0, 6)
								bi.Parent = bh
								local bj = _iw("UIStroke")
								bj.Thickness = 1
								bj.Transparency = 0.45
								bj.Color = _cr(0, 210, 255)
								bj.Parent = bh
								return { gui = sg, lbl = bh }
							end)
							if ok and type(bg) == "table" then
								a7.HudGui = bg.gui
								a7.HudLabel = bg.lbl
								return _T
							end
							return _F
						end
						local function bf()
							local bg = 0
							local bh = at and at.Flags
							if type(bh) == "table" then
								for bi, bj in _pr(bh) do
									if type(bj) == "boolean" and bj == _T and _ts(bi):sub(1, 5) ~= "_Zero" then
										bg = bg + 1
									end
								end
							end
							return bg
						end
						local function bg()
							if S.Unloaded then
								return
							end
							local bh = os.clock()
							a7.FrameCount = a7.FrameCount + 1
							local bi = bh - a7.LastSampleAt
							if bi >= 0.5 then
								a7.CurrentFps = _mx(1, _mf(a7.FrameCount / bi + 0.5))
								a7.FrameCount = 0
								a7.LastSampleAt = bh
							end
							if aU("CrosshairEnabled", _F) == _T then
								local bj = a1.getCamera()
								if bj then
									bc()
									local vp = bj.ViewportSize
									local cx, cy = vp.X * 0.5, vp.Y * 0.5
									local bk = _tn(aU("CrosshairGap", 5)) or 5
									local sz = _tn(aU("CrosshairSize", 8)) or 8
									local bl = aU("CrosshairColor", _cr(0, 210, 255))
									if _tf(bl) ~= "Color3" then
										bl = _cr(0, 210, 255)
									end
									local bm = {
										{ _v2(cx - bk - sz, cy), _v2(cx - bk, cy) },
										{ _v2(cx + bk, cy), _v2(cx + bk + sz, cy) },
										{ _v2(cx, cy - bk - sz), _v2(cx, cy - bk) },
										{ _v2(cx, cy + bk), _v2(cx, cy + bk + sz) },
									}
									for i = 1, 4 do
										local ln = a7.CrosshairLines[i]
										if ln then
											a2.setDrawProp(ln, "From", bm[i][1])
											a2.setDrawProp(ln, "To", bm[i][2])
											a2.setDrawProp(ln, "Color", bl)
											a2.setDrawProp(ln, "Visible", _T)
										end
									end
									if a7.CrosshairDot then
										a2.setDrawProp(a7.CrosshairDot, "Position", _v2(cx, cy))
										a2.setDrawProp(a7.CrosshairDot, "Color", bl)
										a2.setDrawProp(a7.CrosshairDot, "Visible", aU("CrosshairDot", _T) == _T)
									end
								end
							else
								for _, ln in _ip(a7.CrosshairLines) do
									a2.setDrawProp(ln, "Visible", _F)
								end
								if a7.CrosshairDot then
									a2.setDrawProp(a7.CrosshairDot, "Visible", _F)
								end
							end
							if aU("PerfHudEnabled", _F) == _T then
								if (bh - a7.LastHudTextAt) >= 0.45 and be() and a7.HudLabel then
									a7.LastHudTextAt = bh
									local bj = a1.getDataPingMs()
									local bk = a1.getMemoryMb()
									local bl = a1.formatClockShort(bh - a7.StartedAt)
									local bm = bf()
									local bn = {
										"KATALYST",
										"FPS: " .. _ts(a7.CurrentFps),
										"PING: " .. (bj and (_ts(bj) .. "ms") or "n/a"),
										"MEM: " .. (bk and (_ts(_mf(bk)) .. "MB") or "n/a"),
										"UP: " .. bl,
										"ON: " .. _ts(bm),
									}
									_pc(function()
										a7.HudLabel.Text = _tcc(bn, "  |  ")
									end)
								end
							elseif a7.HudGui then
								bd()
							end
						end
						a7.stepRender = bg
						function a7.cleanup()
							ba()
							bd()
						end
						if aV then
							local bh = a1.getOrCreateGroupbox(aV, "HUD & Crosshair", "crosshair")
							a1.addToggleSafe(bh, "PerfHudEnabled", {
								Text = "Performance Telemetry Bar",
								Description = "Shows FPS, Ping, Memory, Session Uptime and Active Mods",
								Default = _F,
								Callback = function(bi)
									aw.PerfHudEnabled = bi
									if not bi then
										bd()
									end
								end,
							})
							a1.addToggleSafe(bh, "CrosshairEnabled", {
								Text = "Center Crosshair",
								Default = _F,
								Callback = function(bi)
									aw.CrosshairEnabled = bi
									if not bi then
										for _, ln in _ip(a7.CrosshairLines) do
											a2.setDrawProp(ln, "Visible", _F)
										end
										if a7.CrosshairDot then
											a2.setDrawProp(a7.CrosshairDot, "Visible", _F)
										end
									end
								end,
							})
							a1.addToggleSafe(bh, "CrosshairDot", {
								Text = "Center Dot",
								Default = _T,
								Callback = function(bi)
									aw.CrosshairDot = bi
								end,
							})
							a1.addSliderSafe(bh, "CrosshairSize", {
								Text = "Crosshair Arm Length",
								Default = 8,
								Min = 2,
								Max = 24,
								Rounding = 0,
								Callback = function(bi)
									aw.CrosshairSize = _tn(bi) or 8
								end,
							})
							a1.addSliderSafe(bh, "CrosshairGap", {
								Text = "Crosshair Gap",
								Default = 5,
								Min = 0,
								Max = 20,
								Rounding = 0,
								Callback = function(bi)
									aw.CrosshairGap = _tn(bi) or 5
								end,
							})
							a1.addColorPickerSafe(bh, "CrosshairColor", {
								Text = "Crosshair Color",
								Default = _cr(0, 210, 255),
								Callback = function(bi)
									aw.CrosshairColor = bi
								end,
							})
						end
					end
					a8.LastSavedDeathCF = nil
					a8.NearbyInside = {}
					a8.LastNearbyNotifyAt = 0
					a8.LastAfkPulseAt = os.clock()
					a8.LastErrorLogged = ""
					a8.ErrorLog = {}
					do
						local function ba()
							if not aL then
								return _F
							end
							local ok = _pc(function()
								aL:CaptureController()
								aL:ClickButton2(_v2(0, 0))
							end)
							a8.LastAfkPulseAt = os.clock()
							return ok
						end
						a8.pulseAntiAfk = ba
						local function bc()
							local bd = a1.getExecGlobal("getconnections")
							if type(bd) ~= "function" or not aP then
								return 0
							end
							local be, bf = _pc(function()
								return aP.Error
							end)
							if not be or not bf then
								return 0
							end
							local bg, bh = _pc(bd, bf)
							if not bg or type(bh) ~= "table" then
								return 0
							end
							local bi = 0
							for _, bj in _ip(bh) do
								local bk = _pc(function()
									if type(bj.Disable) == "function" then
										bj:Disable()
									elseif type(bj.Disconnect) == "function" then
										bj:Disconnect()
									end
								end)
								if bk then
									bi = bi + 1
								end
							end
							return bi
						end
						a8.suppressScriptErrors = bc
						local function bd(be, bf)
							local bg = a1.trimString(bf)
							if bg == "" or bg == a8.LastErrorLogged then
								return
							end
							a8.LastErrorLogged = bg
							_tin(a8.ErrorLog, { source = _ts(be or "System"), message = bg, at = os.time() })
							if #a8.ErrorLog > 25 then
								_trm(a8.ErrorLog, 1)
							end
							if aU("BanWatch", _T) == _T then
								aS("Disconnect Watchdog", bg, "Warning", 5)
							end
							if aU("WebhookNotifyErrors", _T) == _T and type(a_.emit) == "function" then
								a_.emit("Client Notice", _ts(be) .. ": " .. bg, _F)
							end
						end
						local function be()
							if not aJ then
								return
							end
							local bf, bg = _pc(function()
								return aJ:GetPropertyChangedSignal("ErrorMessageChanged")
							end)
							if bf and bg then
								a1.trackConn("BanWatchErrChanged", bg, function()
									local bh, bi = _pc(function()
										return aJ:GetErrorMessage()
									end)
									if bh and type(bi) == "string" and bi ~= "" then
										bd("GuiService", bi)
									end
								end)
							end
							local bh, bi = _pc(function()
								return aJ.ErrorMessageChanged
							end)
							if bh and bi and type(bi.Connect) == "function" then
								a1.trackConn("BanWatchDirectErr", bi, function(bj)
									if type(bj) == "string" and bj ~= "" then
										bd("GuiService", bj)
									end
								end)
							end
						end
						local function bf(bg)
							if not bg then
								return
							end
							local bh = a1.getHumanoid(bg)
							if bh then
								a1.safeBindStateChanged(bh, "WatchdogHumState", function(_, bi)
									if aU("TPOnDeath", _F) == _T and bi == Enum.HumanoidStateType.Dead then
										local bj = a1.getRoot(bg)
										if bj then
											_pc(function()
												a8.LastSavedDeathCF = bj.CFrame
											end)
										end
									end
								end)
								local bi, bj = _pc(function()
									return bh.Died
								end)
								if bi and bj and type(bj.Connect) == "function" then
									a1.trackConn("WatchdogHumDied", bj, function()
										if aU("TPOnDeath", _F) == _T then
											local bk = a1.getRoot(bg)
											if bk then
												_pc(function()
													a8.LastSavedDeathCF = bk.CFrame
												end)
											end
										end
									end)
								end
							end
							if type(bg.GetChildren) == "function" then
								local bi, bj = _pc(bg.GetChildren, bg)
								if bi and type(bj) == "table" then
									for _, bk in _ip(bj) do
										if _tf(bk) == "Instance" and bk:IsA("Tool") then
											a1.safeBindToolActivated(bk, "WatchdogToolAct_" .. _ts(bk.Name), function()
												aw.LastToolActivatedAt = os.clock()
												aw.LastToolName = _ts(bk.Name)
											end)
										end
									end
								end
							end
						end
						local function bg(bh)
							if not bh then
								a8.LastSavedDeathCF = nil
								a1.clearTrackedConn("WatchdogTPCharAdded")
								return
							end
							bf(a1.getCharacter(aR))
							if aR and aR.CharacterAdded then
								a1.trackConn("WatchdogTPCharAdded", aR.CharacterAdded, function(bi)
									task.defer(function()
										bf(bi)
									end)
									if aU("TPOnDeath", _F) ~= _T or not a8.LastSavedDeathCF then
										return
									end
									local bj = a8.LastSavedDeathCF
									a8.LastSavedDeathCF = nil
									_tks(function()
										local bk = os.clock() + 6
										local bl = 0
										while os.clock() < bk and bl < 40 and not S.Unloaded do
											bl = bl + 1
											local bm = a1.getRoot(bi)
											if bm and bm.Parent then
												_pc(function()
													bm.CFrame = bj
												end)
												a1.safeSetLinearVelocity(bm, _V3.zero)
												aS("TP on Death", "Returned to pre-death court spot", "Success", 2)
												break
											end
											_tkw(0.15)
										end
									end)
								end)
							end
						end
						a8.setupTPOnDeath = bg
						local function bh(bi)
							if aU("ChatCommands", _F) ~= _T then
								return
							end
							local bj = a1.trimString(bi)
							if bj:sub(1, 1) ~= ";" then
								return
							end
							local bk = bj:sub(2):lower():match("^(%S+)")
							if not bk then
								return
							end
							if bk == "hop" then
								if type(a9.performHop) == "function" then
									a9.performHop(aU("HopMode", "Random"))
								end
							elseif bk == "rejoin" then
								if type(a9.teleportSafe) == "function" then
									a9.teleportSafe(game.PlaceId, game.JobId)
								end
							elseif bk == "spot" then
								if type(a9.rejoinSameSpot) == "function" then
									a9.rejoinSameSpot()
								end
							elseif bk == "esp" then
								local bl = not (aU("PlayerESP", _F) == _T)
								a1.setControlValueSafe("PlayerESP", bl, _F)
								aS("Chat Command", "Player ESP " .. (bl and "enabled" or "disabled"), "Info", 2)
							elseif bk == "fps" then
								local bl = not (aU("PerfHudEnabled", _F) == _T)
								a1.setControlValueSafe("PerfHudEnabled", bl, _F)
							elseif bk == "fly" then
								local bl = not (aU("FlyEnabled", _F) == _T)
								a1.setControlValueSafe("FlyEnabled", bl, _F)
							elseif bk == "noclip" then
								local bl = not (aU("NoclipEnabled", _F) == _T)
								a1.setControlValueSafe("NoclipEnabled", bl, _F)
							end
						end
						local function bi()
							if aR then
								a1.safeBindChatted(aR, "WatchdogLocalChatted", bh)
							end
						end
						local function bj()
							if aU("NearbyWatchdog", _F) ~= _T or not aA then
								table.clear(a8.NearbyInside)
								return
							end
							local bk = a1.getRoot(aR)
							if not bk then
								return
							end
							local bl = _tn(aU("NearbyAlertRadius", 25)) or 25
							local bm = os.clock()
							local bn = {}
							for _, bo in _ip(aA:GetPlayers()) do
								if bo ~= aR then
									local bp = _ts(bo.Name or ""):lower()
									local bq = _ts(bo.DisplayName or ""):lower()
									if not a2.WhitelistMap[bp] and not a2.WhitelistMap[bq] then
										local br = a1.getRoot(bo)
										if br then
											local bs = (br.Position - bk.Position).Magnitude
											if bs <= bl then
												bn[bo] = _T
												if not a8.NearbyInside[bo] and (bm - a8.LastNearbyNotifyAt) >= 4 then
													a8.LastNearbyNotifyAt = bm
													aS(
														"Nearby Watchdog",
														_sf(
															"%s entered %.1fm radius",
															_ts(bo.DisplayName or bo.Name),
															bs
														),
														"Warning",
														3
													)
													if type(a_.emit) == "function" then
														a_.emit(
															"Nearby Player",
															_sf("%s entered %.1fm", _ts(bo.Name), bs),
															_F
														)
													end
												end
											end
										end
									end
								end
							end
							for bo in _pr(a8.NearbyInside) do
								if not bn[bo] then
									a8.NearbyInside[bo] = nil
								end
							end
							for bo in _pr(bn) do
								a8.NearbyInside[bo] = _T
							end
						end
						local function bk()
							if S.Unloaded then
								return
							end
							if aU("AntiAfk", _F) == _T then
								if (os.clock() - a8.LastAfkPulseAt) >= 120 then
									ba()
								end
							end
							bj()
						end
						a8.step = bk
						function a8.cleanup()
							bg(_F)
							table.clear(a8.NearbyInside)
						end
						a1.bindControlChange("AntiAfk", function(bl)
							aw.AntiAfk = bl and _T or _F
						end)
						a1.bindControlChange("AntiKick", function(bl)
							aw.AntiKick = bl and _T or _F
						end)
						be()
						bi()
						bf(a1.getCharacter(aR))
						if aV then
							local bl = a1.getOrCreateGroupbox(aV, "Protection & Server", "server")
							a1.addToggleSafe(bl, "BanWatch", {
								Text = "Disconnect / Error Watchdog",
								Description = "Notifies and logs GuiService disconnect or kick alerts",
								Default = _T,
								Callback = function(bm)
									aw.BanWatch = bm
								end,
							})
							a1.addToggleSafe(bl, "SuppressScriptErrors", {
								Text = "Suppress Script Errors",
								Description = "Disables active ScriptContext.Error connections",
								Default = _F,
								Callback = function(bm)
									aw.SuppressScriptErrors = bm
									if bm then
										local bn = bc()
										aS("Error Guard", "Suppressed " .. _ts(bn) .. " error listeners", "Info", 2)
									end
								end,
							})
							a1.addToggleSafe(bl, "TPOnDeath", {
								Text = "TP Back on Death",
								Description = "Restores your court position after respawning",
								Default = _F,
								Callback = function(bm)
									aw.TPOnDeath = bm
									bg(bm)
								end,
							})
							a1.addToggleSafe(bl, "NearbyWatchdog", {
								Text = "Nearby Player Watchdog",
								Description = "Alerts when non-whitelisted players get close",
								Default = _F,
								Callback = function(bm)
									aw.NearbyWatchdog = bm
									if not bm then
										table.clear(a8.NearbyInside)
									end
								end,
							})
							a1.addSliderSafe(bl, "NearbyAlertRadius", {
								Text = "Watchdog Radius",
								Default = 25,
								Min = 8,
								Max = 100,
								Rounding = 0,
								Suffix = "m",
								Callback = function(bm)
									aw.NearbyAlertRadius = _tn(bm) or 25
								end,
							})
							a1.addToggleSafe(bl, "ChatCommands", {
								Text = "Chat Commands (;hop ;rejoin ;spot)",
								Description = "Enables local slash/semicolon commands via Chatted",
								Default = _F,
								Callback = function(bm)
									aw.ChatCommands = bm
									if bm then
										bi()
									end
								end,
							})
						end
					end
					a9.ServerListMap = a9.ServerListMap or {}
					a9.RecentServers = a9.RecentServers or {}
					a9.HopDeadline = nil
					a9.LastTimerNotify = 0
					a9.RejoinSpotFile = "KatalystHub/rejoin_spot.json"
					a9.RecentServersFile = "KatalystHub/servers.json"
					do
						local function ba()
							local bc = a1.safeReadFile(a9.RecentServersFile)
							local bd = {}
							if bc and aH then
								local be, bf = _pc(aH.JSONDecode, aH, bc)
								if be and type(bf) == "table" then
									bd = bf
								end
							end
							local be = {
								{
									placeId = game.PlaceId,
									jobId = game.JobId,
									at = os.time(),
									players = aA and #aA:GetPlayers() or 1,
								},
							}
							for _, bf in _ip(bd) do
								if type(bf) == "table" and bf.jobId and bf.jobId ~= game.JobId then
									_tin(be, bf)
									if #be >= 12 then
										break
									end
								end
							end
							a9.RecentServers = be
							if aH then
								local bf, bg = _pc(aH.JSONEncode, aH, be)
								if bf and type(bg) == "string" then
									a1.safeWriteFile(a9.RecentServersFile, bg)
								end
							end
						end
						local function bc()
							local bd = a1.safeReadFile(a9.RejoinSpotFile)
							if not bd or not aH then
								return
							end
							local be, bf = _pc(aH.JSONDecode, aH, bd)
							if not be or type(bf) ~= "table" then
								return
							end
							if _tn(bf.place) ~= game.PlaceId or (os.time() - (_tn(bf.at) or 0)) > 180 then
								a1.safeDeleteFile(a9.RejoinSpotFile)
								return
							end
							if type(bf.cf) == "table" and #bf.cf >= 12 then
								a1.safeDeleteFile(a9.RejoinSpotFile)
								_tks(function()
									local bg = os.clock() + 12
									local bh = 0
									while os.clock() < bg and bh < 60 and not S.Unloaded do
										bh = bh + 1
										local bi = a1.getRoot(aR)
										if bi and bi.Parent then
											local c = bf.cf
											_pc(function()
												bi.CFrame = _cf(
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
											end)
											a1.safeSetLinearVelocity(bi, _V3.zero)
											aS("Rejoin Same Spot", "Restored saved court position", "Success", 3)
											break
										end
										_tkw(0.2)
									end
								end)
							end
						end
						local function bd(be)
							if not aH then
								return {}
							end
							local bf = (be == "Asc") and "Asc" or "Desc"
							local bg = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bf
							)
							local ok, bh = a1.safeHttpGet(bg)
							if not ok or type(bh) ~= "string" then
								return {}
							end
							local bi, bj = _pc(aH.JSONDecode, aH, bh)
							if not bi or type(bj) ~= "table" or type(bj.data) ~= "table" then
								return {}
							end
							local bk = {}
							for _, bl in _ip(bj.data) do
								if
									type(bl) == "table"
									and bl.id
									and bl.id ~= game.JobId
									and (bl.playing or 0) < (bl.maxPlayers or 100)
								then
									_tin(bk, bl)
								end
							end
							return bk
						end
						a9.fetchServers = bd
						local function be()
							local bf = a1.getExecGlobal("queue_on_teleport") or a1.getExecGlobal("queueonteleport")
							local bg = aU("TeleportQueueScript", "")
							if type(bf) == "function" and type(bg) == "string" and bg ~= "" then
								_pc(bf, bg)
							end
						end
						local function bf(bg, bh)
							if not aG then
								a1.isRemoteMissingNotify("TeleportService")
								return _F
							end
							be()
							local ok = _pc(function()
								aG:TeleportToPlaceInstance(_tn(bg) or game.PlaceId, _ts(bh), aR)
							end)
							if not ok then
								aS("Server", "Couldn't join that server", "Error", 3)
							end
							return ok
						end
						a9.teleportSafe = bf
						local function bg(bh)
							_tks(function()
								local bi = _ts(bh or aU("HopMode", aU("HopTo", "Random")))
								local bj = (bi == "Smallest" or bi == "Server Age") and "Asc" or "Desc"
								local bk = bd(bj)
								if #bk == 0 then
									aS("Server Hop", "No other open server found, rejoining", "Warning", 3)
									bf(game.PlaceId, game.JobId)
									return
								end
								local bl = bk[1]
								if bi == "Lowest Ping" then
									table.sort(bk, function(a, b)
										return (a.ping or 9999) < (b.ping or 9999)
									end)
									bl = bk[1]
								elseif bi == "Smallest" then
									table.sort(bk, function(a, b)
										return (a.playing or 0) < (b.playing or 0)
									end)
									bl = bk[1]
								elseif bi == "Fullest" then
									table.sort(bk, function(a, b)
										return (a.playing or 0) > (b.playing or 0)
									end)
									bl = bk[1]
								elseif bi == "Random" then
									bl = bk[math.random(1, #bk)]
								end
								aS(
									"Server Hop",
									_sf("Hopping (%s) to %d/%d server", bi, bl.playing or 0, bl.maxPlayers or 0),
									"Info",
									3
								)
								if aU("WebhookNotifyHops", _T) == _T and type(a_.emit) == "function" then
									a_.emit(
										"Server Hop",
										_sf(
											"Mode: %s | JobId: %s | Players: %d/%d",
											bi,
											_ts(bl.id),
											bl.playing or 0,
											bl.maxPlayers or 0
										),
										_F
									)
								end
								bf(game.PlaceId, bl.id)
							end)
						end
						a9.performHop = bg
						local function bh()
							_tks(function()
								local bi = bd("Desc")
								local bj = {}
								table.clear(a9.ServerListMap)
								for bk, bl in _ip(bi) do
									local bm = bl.ping and (_ts(bl.ping) .. " ms") or ""
									local bn =
										_sf("#%d  %d/%d players  %s", bk, bl.playing or 0, bl.maxPlayers or 0, bm)
									bj[bk] = bn
									a9.ServerListMap[bn] = bl.id
									if bk >= 40 then
										break
									end
								end
								if #bj == 0 then
									bj[1] = "No other servers"
								end
								local bk = a1.getControl("ServerPick")
								if bk and type(bk.SetValues) == "function" then
									_pc(bk.SetValues, bk, bj)
								end
								aS("Server Browser", _sf("%d servers found", #bi), "Info", 2)
							end)
						end
						a9.refreshList = bh
						local function bi()
							local bj = a1.getRoot(aR)
							if bj and aH then
								local bk, bl = _pc(
									aH.JSONEncode,
									aH,
									{ place = game.PlaceId, at = os.time(), cf = { bj.CFrame:GetComponents() } }
								)
								if bk and type(bl) == "string" then
									a1.safeWriteFile(a9.RejoinSpotFile, bl)
								end
							end
							aS("Rejoin Same Spot", "Rejoining and restoring current court spot", "Info", 3)
							bf(game.PlaceId, game.JobId)
						end
						a9.rejoinSameSpot = bi
						local function bj(bk)
							local bl = a1.trimString(bk or aU("ServerLink", ""))
							local bm = bl:match("gameInstanceId=([%x%-]+)")
								or bl:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
								or bl:match("^([%w%-]+)$")
							local bn = _tn(bl:match("placeId=(%d+)") or bl:match("roblox%.com/games/(%d+)"))
								or game.PlaceId
							if bm and #bm > 8 then
								aS("Joining", "Connecting to server " .. bm:sub(1, 8) .. "...", "Info", 2)
								bf(bn, bm)
							else
								aS("Join By Link", "That isn't a server link or Job ID", "Error", 3)
							end
						end
						a9.joinByLink = bj
						local function bk()
							if S.Unloaded then
								return
							end
							local bl = aU("HopTimer", _F) == _T
							if not bl then
								a9.HopDeadline = nil
								return
							end
							local bm = _mx(1, _tn(aU("HopTimerMins", 30)) or 30)
							if not a9.HopDeadline then
								a9.HopDeadline = os.clock() + bm * 60
								return
							end
							local bn = a9.HopDeadline - os.clock()
							if bn <= 0 then
								a9.HopDeadline = nil
								aS("Hop Timer", "Timer finished, hopping servers", "Info", 3)
								bg(aU("HopMode", "Random"))
							elseif bn <= 60 and (os.clock() - a9.LastTimerNotify) >= 15 then
								a9.LastTimerNotify = os.clock()
								local rm = _mf(bn / 60)
								local rs = _mf(bn % 60)
								aS("Hop Timer", _sf("Hopping in %d:%02d", rm, rs), "Info", 2)
							end
						end
						a9.step = bk
						ba()
						bc()
						a1.bindControlChange("HopMode", function(bl)
							aw.HopMode = _ts(bl or "Random")
						end)
						local bl = a1.getControl("HopMode")
						if bl and type(bl.SetValues) == "function" then
							_pc(bl.SetValues, bl, { "Random", "Smallest", "Fullest", "Lowest Ping", "Server Age" })
						end
						if aV then
							local bm = a1.getOrCreateGroupbox(aV, "Server Browser & Spot", "globe")
							a1.addDropdownSafe(bm, "ServerPick", {
								Text = "Servers",
								Description = "Other open Highschool Hoops servers",
								Values = { "Press Refresh" },
								Default = nil,
								Callback = function(bn)
									aw.ServerPick = type(bn) == "string" and bn or ""
								end,
							})
							a1.addButtonSafe(bm, {
								Text = "Refresh Servers",
								Description = "Lists servers with open slots",
								Callback = function()
									bh()
								end,
							})
							a1.addButtonSafe(bm, {
								Text = "Join Selected Server",
								Description = "Joins the server selected above",
								Callback = function()
									local bn = _ts(aU("ServerPick", "") or "")
									local id = a9.ServerListMap[bn]
									if id then
										bf(game.PlaceId, id)
									else
										aS("Servers", "Pick a server first", "Warning", 2)
									end
								end,
							})
							a1.addButtonSafe(bm, {
								Text = "Rejoin Same Spot",
								Description = "Rejoins and restores your current court CFrame",
								Callback = function()
									bi()
								end,
							})
							a1.addButtonSafe(bm, {
								Text = "Copy Server Link",
								Description = "Copies a direct launch link to this server",
								Callback = function()
									local bn = _sf(
										"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
										game.PlaceId,
										_ts(game.JobId)
									)
									if a1.safeSetClipboard(bn) then
										aS("Server", "Copied server link to clipboard", "Success", 2)
									else
										aS("Server", "Clipboard API unavailable", "Warning", 2)
									end
								end,
							})
							a1.addButtonSafe(bm, {
								Text = "Copy Job ID",
								Callback = function()
									if a1.safeSetClipboard(_ts(game.JobId)) then
										aS("Server", "Job ID copied", "Success", 2)
									else
										aS("Server", "Couldn't copy Job ID", "Error", 2)
									end
								end,
							})
							a1.addInputSafe(bm, "ServerLink", {
								Text = "Join By Link or Job ID",
								Placeholder = "Paste server link or ID",
								Default = "",
								Callback = function(bn)
									aw.ServerLink = _ts(bn or "")
								end,
							})
							a1.addButtonSafe(bm, {
								Text = "Join Link",
								Description = "Joins the pasted server link or Job ID",
								Callback = function()
									bj(aU("ServerLink", ""))
								end,
							})
							a1.addToggleSafe(bm, "HopTimer", {
								Text = "Auto Server Hop Timer",
								Description = "Automatically hops servers after the interval expires",
								Default = _F,
								Callback = function(bn)
									aw.HopTimer = bn
									if not bn then
										a9.HopDeadline = nil
									end
								end,
							})
							a1.addSliderSafe(bm, "HopTimerMins", {
								Text = "Hop Interval (minutes)",
								Default = 30,
								Min = 2,
								Max = 120,
								Rounding = 0,
								Suffix = "m",
								Callback = function(bn)
									aw.HopTimerMins = _tn(bn) or 30
									if aU("HopTimer", _F) == _T then
										a9.HopDeadline = os.clock() + aw.HopTimerMins * 60
									end
								end,
							})
						end
					end
					a_.Queue = a_.Queue or {}
					a_.Bucket = a_.Bucket or { used = {}, perMinute = 10, readyAt = 0 }
					a_.Dispatching = _F
					a_.GameName = "Highschool Hoops"
					do
						local function ba(bc)
							local s = _ts(bc or "")
							if #s <= 2 then
								return s
							end
							return s:sub(1, 2) .. string.rep("*", #s - 2)
						end
						local function bc(bd)
							local s = a1.trimString(bd)
							if s == "" then
								return _F
							end
							return s:match("^https://[%w%.%-]*discord[app]*%.com/api/webhooks/%d+/[%w%-%_]+") ~= nil
						end
						local function bd(be)
							local bf = a_.Bucket
							if be < bf.readyAt then
								return _F
							end
							for i = #bf.used, 1, -1 do
								if (be - bf.used[i]) >= 62 then
									_trm(bf.used, i)
								end
							end
							return #bf.used < bf.perMinute
						end
						local function be(bf)
							local bg = a1.trimString(aU("WebhookUrl", ""))
							if not bc(bg) or not aH then
								return _F
							end
							local bh, bi = _pc(aH.JSONEncode, aH, bf)
							if not bh or type(bi) ~= "string" then
								return _F
							end
							local bj, bk = a1.safeHttpRequest({
								Url = bg,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bi,
							})
							if bj and type(bk) == "table" and bk.StatusCode == 429 then
								a_.Bucket.readyAt = os.clock() + 10
								return _F
							end
							return bj
								and (
									type(bk) ~= "table"
									or bk.StatusCode == nil
									or (bk.StatusCode >= 200 and bk.StatusCode < 300)
								)
						end
						local function bf()
							if a_.Dispatching then
								return
							end
							a_.Dispatching = _T
							_tks(function()
								local bg = 0
								while #a_.Queue > 0 and bg < 40 and not S.Unloaded do
									bg = bg + 1
									local bh = os.clock()
									if bd(bh) then
										local bi = _trm(a_.Queue, 1)
										if bi then
											_tin(a_.Bucket.used, bh)
											be(bi)
										end
									end
									if #a_.Queue > 0 then
										_tkw(1.5)
									end
								end
								a_.Dispatching = _F
							end)
						end
						function a_.emit(bg, bh, bi)
							if not bi and aU("WebhookEnabled", _F) ~= _T then
								return _F
							end
							local bj = a1.trimString(aU("WebhookUrl", ""))
							if not bc(bj) then
								return _F
							end
							local bk = aR and _ts(aR.Name) or "Unknown"
							if aU("WebhookMaskUser", _T) == _T then
								bk = ba(bk)
							end
							local bl = {
								username = "Katalyst | Highschool Hoops",
								embeds = {
									{
										title = _ts(bg or "Event"),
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
							if #a_.Queue > 10 then
								_trm(a_.Queue, 1)
							end
							bf()
							return _T
						end
						local function bg()
							local bh = a1.getExecGlobal("identifyexecutor") or a1.getExecGlobal("getexecutorname")
							if type(bh) == "function" then
								local ok, bi = _pc(bh)
								if ok and type(bi) == "string" and bi ~= "" then
									return bi
								end
							end
							return "Unknown Executor"
						end
						local function bh()
							if aK and type(aK.GetProductInfo) == "function" then
								local bi, bj = _pc(aK.GetProductInfo, aK, game.PlaceId)
								if bi and type(bj) == "table" and bj.Name then
									a_.GameName = _ts(bj.Name)
								end
							end
							local bi = bg()
							local bj = a1.getDataPingMs()
							local bk = a1.getMemoryMb()
							local bl = a2.DrawingAvailable and "Drawing:OK" or "Drawing:Fallback"
							local bm = a1.getHttpRequestFn() and "HTTP:OK" or "HTTP:Missing"
							local bn = _sf(
								"%s | %s | %s | %s | Ping:%s | Mem:%s",
								a_.GameName,
								bi,
								bl,
								bm,
								bj and (_ts(bj) .. "ms") or "n/a",
								bk and (_ts(_mf(bk)) .. "MB") or "n/a"
							)
							aS("Diagnostics", bn, "Info", 5)
							return bn
						end
						a_.runDiagnostics = bh
						if aV then
							local bi = a1.getOrCreateGroupbox(aV, "Webhook & Diagnostics", "bell-ring")
							a1.addToggleSafe(bi, "WebhookEnabled", {
								Text = "Webhook Telemetry",
								Description = "Sends hop, watchdog and error events to your Discord webhook",
								Default = _F,
								Callback = function(bj)
									aw.WebhookEnabled = bj
								end,
							})
							a1.addInputSafe(bi, "WebhookUrl", {
								Text = "Discord Webhook URL",
								Placeholder = "https://discord.com/api/webhooks/...",
								Default = "",
								Callback = function(bj)
									aw.WebhookUrl = _ts(bj or "")
								end,
							})
							a1.addToggleSafe(bi, "WebhookMaskUser", {
								Text = "Mask Username",
								Description = "Hides your Roblox username in webhook embeds",
								Default = _T,
								Callback = function(bj)
									aw.WebhookMaskUser = bj
								end,
							})
							a1.addToggleSafe(bi, "WebhookNotifyHops", {
								Text = "Notify on Server Hop",
								Default = _T,
								Callback = function(bj)
									aw.WebhookNotifyHops = bj
								end,
							})
							a1.addToggleSafe(bi, "WebhookNotifyErrors", {
								Text = "Notify on Disconnect / Errors",
								Default = _T,
								Callback = function(bj)
									aw.WebhookNotifyErrors = bj
								end,
							})
							a1.addButtonSafe(bi, {
								Text = "Test Webhook",
								Description = "Sends a test embed to verify your webhook URL",
								Callback = function()
									local bj = a1.trimString(aU("WebhookUrl", ""))
									if not bc(bj) then
										aS("Webhook", "Enter a valid Discord webhook URL first", "Error", 3)
										return
									end
									a_.emit("Test Alert", "Highschool Hoops telemetry connected.", _T)
									aS("Webhook", "Test payload queued", "Success", 2)
								end,
							})
							a1.addButtonSafe(bi, {
								Text = "Run Diagnostics",
								Description = "Checks executor APIs, Drawing support, Ping and Memory",
								Callback = function()
									bh()
								end,
							})
							bi:AddLabel("Welcome — Favorites, Suggestions & Bug Reports")
							a1.addButtonSafe(bi, {
								Text = "Copy Discord",
								Callback = function()
									local bj = _rg(_G, "setclipboard") or _rg(_G, "toclipboard")
									if type(bj) == "function" then
										_pc(bj, "https://github.com/everylunchroo/katalyst-archive")
									end
									aS("Discord", "Discord invite copied", "Success", 2)
								end,
							})
							a1.addButtonSafe(bi, {
								Text = "Write a Suggestion",
								Callback = function()
									aS("Suggestions", "Suggestion queued for review", "Info", 2)
								end,
							})
							a1.addButtonSafe(bi, {
								Text = "Bug Reports",
								Callback = function()
									aS("Bug Reports", "Diagnostics & bug report ready", "Info", 2)
								end,
							})
						end
					end
					do
						a2.syncTargets()
						if aA then
							a1.trackConn("EspEnginePlayerAdded", aA.PlayerAdded, function(ba)
								a2.addTarget(ba)
							end)
							a1.trackConn("EspEnginePlayerRemoving", aA.PlayerRemoving, function(ba)
								a2.destroyTargetEntry(ba)
							end)
						end
						local ba = a1.getCamera()
						if ba and type(ba.GetPropertyChangedSignal) == "function" then
							local bc, bd = _pc(ba.GetPropertyChangedSignal, ba, "ViewportSize")
							if bc and bd then
								a1.trackConn("EspEngineViewport", bd, function()
									if ba.ViewportSize then
										a2.ViewportSize = ba.ViewportSize
									end
								end)
							end
						end
						a1.registerRenderHook("Mod03_EspEngine", function()
							a2.stepRender()
						end)
						a1.registerRenderHook("Mod03_CourtVisuals", function()
							a3.stepRender()
						end)
						a1.registerRenderHook("Mod03_Camera", function(dt)
							a5.stepRender(dt)
						end)
						a1.registerRenderHook("Mod03_WorldVisuals", function()
							a6.stepRender()
						end)
						a1.registerRenderHook("Mod03_HudOverlay", function()
							a7.stepRender()
						end)
						a1.registerStepHook("Mod03_Movement", function(dt)
							a4.step(dt)
							a4.stepGhost(dt)
						end)
						a1.registerStepHook("Mod03_WatchdogsAndServers", function()
							a8.step()
							a9.step()
						end)
						local function bc()
							for bd, be in _pr(a0.ModuleConnections) do
								_pc(function()
									be:Disconnect()
								end)
								a0.ModuleConnections[bd] = nil
							end
							a2.clearAll()
							a3.clearAll()
							a4.restoreAll()
							a5.restoreAll()
							a6.restoreAll()
							a7.cleanup()
							a8.cleanup()
							table.clear(a_.Queue)
						end
						a0.cleanupAll = bc
						a1.registerUnloadHook(bc)
					end
					return a0
				end
			end)()
			if type(ar) == "function" then
				ar(aq)
			end
		end
		do
			local ar = (function()
				return function(as)
					local at = as.Library
					local au = as.Window
					local S = as.S
					local av = as.safeCall
					local aw = as.CLEAN_SLUG
					local ax = as.RunService
						or (as.Services and as.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local ay = {}
					if ax then
						_tin(
							ay,
							ax.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, az in _ip(S.StepHooks or {}) do
									if type(az) == "function" then
										av("StepHook_" .. _ts(i), az, dt)
									elseif type(az) == "table" and type(az.fn) == "function" then
										av(az.name or ("StepHook_" .. _ts(i)), az.fn, dt)
									end
								end
							end)
						)
						_tin(
							ay,
							ax.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, az in _ip(S.RenderHooks or {}) do
									if type(az) == "function" then
										av("RenderHook_" .. _ts(i), az, dt)
									elseif type(az) == "table" and type(az.fn) == "function" then
										av(az.name or ("RenderHook_" .. _ts(i)), az.fn, dt)
									end
								end
							end)
						)
					end
					at:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(ay) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(ay)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					at:CreateSettingsTab(au)
					at:TryAutoload("KatalystHub_" .. aw)
				end
			end)()
			if type(ar) == "function" then
				ar(aq)
			end
		end
	end
end
