return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local n = game:GetService("TeleportService")
		local o = game:GetService("HttpService")
		local q = game:GetService("VirtualUser")
		local u = game:GetService("CoreGui")
		local A = e.LocalPlayer
		local B = CTX.ZeroUI()
		local C = "Huss_Valley_TEAMS"
		local D = {
			HVAutoRun = _F,
			HVSmooth = _T,
			HVAutoDash = _F,
			HVAvoid = _T,
			HVAvoidStrength = 1.8,
			HVThreatPred = 0.45,
			HVEmergencyZone = _T,
			EmergencyThreatDist = 26,
			HVAutoRevive = _F,
			HVReviveFirst = _T,
			HVAutoGems = _F,
			HVRunnerSpeed = _F,
			HVRunnerSpeedMult = 1.0,
			HVShowGoal = _F,
			HVShowHitboxes = _F,
			HVShowThreats = _F,
			RunnerStatus = "Idle",
			GoalMode = "None",
			AssistMode = "None",
			CurrentGoalPos = nil,
			RouteTargetSide = "A",
			RouteLastSideSwitchAt = 0,
			SmoothMoveDir = _V3.zero,
			LastMovePos = nil,
			LastMoveAt = 0,
			DashLastRequestAt = -math.huge,
			DashCooldown = 1.6,
			GemScanAt = 0,
			GemScanInterval = 0.25,
			GemCollectDistance = 5.5,
			GemMaxDistance = 260,
			GemIgnored = {},
			GemTarget = nil,
			ReviveTarget = nil,
			ReviveStarted = _F,
			ReviveStartAt = 0,
			ReviveMaxDistance = 120,
			CatcherVelocity = {},
			ActiveThreats = {},
			HVChase = _F,
			HVSmartTarget = _T,
			HVAutoTackle = _F,
			HVAutoMelee = _F,
			HVAttackPriority = "Smart",
			HVFollow = _F,
			HVSmoothTurn = _T,
			HVFollowSpeed = 14,
			HVTackleRange = 12,
			HVMeleeRange = 9,
			HVCatcherPred = 0.45,
			HVCatcherSpeed = _F,
			HVCatcherSpeedMult = 1.0,
			CatcherStatus = "Idle",
			CatcherTarget = nil,
			LastTackleAt = -math.huge,
			TackleCooldown = 1.1,
			LastMeleeAt = -math.huge,
			MeleeCooldown = 0.75,
			HVAutoSpin = _F,
			HVSpinDelay = 8.0,
			HVSpinNotify = _T,
			WheelStatus = "waiting",
			WheelCredits = 0,
			WheelSpinCount = 0,
			WheelNextFreeAt = 0,
			WheelSpinning = _F,
			WheelLastSpinAt = -math.huge,
			WheelLastStateAt = -math.huge,
			HVAutoJourney = _F,
			HVJourneyNotify = _T,
			JourneyStatus = "loading",
			JourneyLoaded = _F,
			JourneyTier = 1,
			JourneyClaims = 0,
			JourneyNextClaimAt = -math.huge,
			JourneyLastStateAt = -math.huge,
			HVPreferredMap = "Map 1",
			HVAutoVote = _F,
			HVVoteNotify = _T,
			MapVotePhase = "Waiting",
			MapVoteStatus = "Ready",
			MapVoteOpen = _F,
			MapVoteLastActionAt = -math.huge,
			MapVoteLastStateAt = -math.huge,
			HVDisableAFK = _F,
			HVAntiIdle = _F,
			HVNotifications = _T,
			HVDebug = _F,
			AfkOverrideStatus = "disabled",
			AfkOverrideInLobby = _F,
			AfkOverrideRequestCount = 0,
			AfkOverrideLastRequestAt = -math.huge,
			WalkSpeedToggle = _F,
			WalkSpeed = 32,
			NoclipToggle = _F,
			RagdollToggle = _F,
			OrigCollide = {},
			OrigWalkSpeed = nil,
		}
		local E = {}
		local F = {}
		local G = { Folder = nil, GoalPart = nil, Threats = {}, Hitboxes = {}, DebugGui = nil, DebugLabel = nil }
		local H = {}
		local function I(J, fn, ...)
			local ok, K = _pc(fn, ...)
			if not ok and not F[J] then
				F[J] = _T
				warn("[KatalystHub:" .. C .. "] " .. _ts(J) .. ": " .. _ts(K))
			end
			return ok, K
		end
		local function J(K)
			local L = E[K]
			if L then
				if _tf(L) == "RBXScriptConnection" or (type(L) == "table" and type(L.Disconnect) == "function") then
					_pc(function()
						L:Disconnect()
					end)
				end
				E[K] = nil
			end
		end
		local function K(L, M, N)
			if not D.HVNotifications then
				return
			end
			I("Notify:" .. _ts(L), function()
				B:Notify({ Title = L, Description = M, Time = N or 4 })
			end)
		end
		local function L(M)
			if type(M) ~= "string" or #M == 0 then
				return nil
			end
			local N = j:FindFirstChild(M, _T)
			if N and (N:IsA("RemoteEvent") or N:IsA("RemoteFunction")) then
				return N
			end
			for _, O in _ip(j:GetDescendants()) do
				if O.Name == M and (O:IsA("RemoteEvent") or O:IsA("RemoteFunction")) then
					return O
				end
			end
			return nil
		end
		local function M(N)
			for _, O in _ip(N) do
				local P = L(O)
				if P then
					return P
				end
			end
			return nil
		end
		local function N(O, ...)
			local P = L(O)
			if P and P:IsA("RemoteEvent") and type(P.FireServer) == "function" then
				local ok = I("Remote:" .. O, P.FireServer, P, ...)
				return ok
			end
			return _F
		end
		local function O(P, ...)
			local Q = M(P)
			if Q and Q:IsA("RemoteEvent") and type(Q.FireServer) == "function" then
				local ok = I("Remote:" .. Q.Name, Q.FireServer, Q, ...)
				return ok
			end
			return _F
		end
		local function P(Q, ...)
			local R = M(Q)
			if R and R:IsA("RemoteFunction") and type(R.InvokeServer) == "function" then
				local ok, T = I("Invoke:" .. R.Name, R.InvokeServer, R, ...)
				return ok, T
			end
			return _F, nil
		end
		local function Q(R)
			local p = R or A
			if not p or not p.Parent then
				return nil
			end
			local T = p.Team
			if T and _tf(T) == "Instance" then
				return T.Name
			end
			return nil
		end
		local function R(T)
			local p = T or A
			if not p or not p.Parent then
				return "Lobby"
			end
			local U = p:GetAttribute("GameRole")
			if type(U) == "string" and #U > 0 then
				return U
			end
			local V = Q(p)
			if type(V) == "string" and #V > 0 then
				return V
			end
			return "Lobby"
		end
		local function T()
			if not A or not A.Parent then
				return _F
			end
			if A:GetAttribute("InMatch") == _T then
				return _T
			end
			local U = Q(A)
			if U and (U == "Runner" or U == "Runners" or U == "Catcher" or U == "Catchers") then
				return _T
			end
			return _F
		end
		local function U(V)
			local W = R(V)
			return W == "Runner" or W == "Runners"
		end
		local function V(W)
			local X = R(W)
			return X == "Catcher" or X == "Catchers"
		end
		local function W(X)
			local p = X or A
			if not p or not p.Parent then
				return nil
			end
			local Y = p.Character
			if Y and Y.Parent then
				return Y
			end
			return nil
		end
		local function X(Y)
			local Z = W(Y)
			if not Z then
				return nil
			end
			local aa = Z:FindFirstChild("HumanoidRootPart")
			if aa and aa:IsA("BasePart") then
				return aa
			end
			return Z.PrimaryPart
		end
		local function Y(Z)
			local aa = W(Z)
			if not aa then
				return nil
			end
			return aa:FindFirstChildOfClass("Humanoid")
		end
		local function Z(aa)
			if not aa or _tf(aa) ~= "Instance" or not aa.Parent then
				return nil
			end
			if aa:IsA("BasePart") then
				return aa.Position
			elseif aa:IsA("Model") then
				local ac = aa.PrimaryPart or aa:FindFirstChildWhichIsA("BasePart", _T)
				if ac then
					return ac.Position
				end
			elseif aa:IsA("Attachment") then
				return aa.WorldPosition
			end
			return nil
		end
		local function aa()
			local ac = workspace:FindFirstChild("Field") or workspace:FindFirstChild("Field", _T)
			if ac and ac.Parent then
				return ac
			end
			local ad = workspace:FindFirstChild("Court") or workspace:FindFirstChild("Court", _T)
			if ad and ad.Parent then
				return ad
			end
			return nil
		end
		local function ac()
			local ad = aa()
			local ae = ad or workspace
			local af = ae:FindFirstChild("SafezoneASide", _T)
				or ae:FindFirstChild("SafeZoneASide", _T)
				or workspace:FindFirstChild("SafezoneASide", _T)
			local ag = ae:FindFirstChild("SafeZoneBSide", _T)
				or ae:FindFirstChild("SafezoneBSide", _T)
				or workspace:FindFirstChild("SafeZoneBSide", _T)
			local ah = Z(af)
			local ai = Z(ag)
			if ah and ai then
				return { a = ah, b = ai, aInst = af, bInst = ag }
			end
			local aj = ae:FindFirstChild("SafeZone", _T) or workspace:FindFirstChild("SafeZone", _T)
			local ak = Z(aj)
			if ak then
				return { a = ak, b = ak, aInst = aj, bInst = aj }
			end
			return nil
		end
		local function ad()
			local ae = workspace:FindFirstChild("Ball", _T)
				or workspace:FindFirstChild("GameBall", _T)
				or workspace:FindFirstChild("Basketball", _T)
			local af = Z(ae)
			if ae and af then
				return ae, af
			end
			return nil, nil
		end
		local function ae()
			local af = workspace:FindFirstChild("Hoop", _T) or workspace:FindFirstChild("Goal", _T)
			local ag = Z(af)
			if af and ag then
				return af, ag
			end
			return nil, nil
		end
		local function af(ag)
			if not ag or _tf(ag) ~= "Instance" or not ag.Parent or not ag:IsA("BasePart") then
				return _F
			end
			local ah = ag.Name:lower()
			return ah:sub(1, 4) == "gem_" or ah == "gem" or ah:find("gem", 1, _T) ~= nil
		end
		local function ag(ah, ai)
			if not ah then
				return nil, nil
			end
			local aj = aa()
			local ak = aj or workspace
			local al = nil
			local am = nil
			local an = D.GemMaxDistance
			for _, ao in _ip(ak:GetDescendants()) do
				if af(ao) then
					local ap = D.GemIgnored[ao]
					if not ap or ai >= ap then
						local aq = ao.Position
						local ar = (aq - ah).Magnitude
						if ar < an then
							an = ar
							al = ao
							am = aq
						end
					end
				end
			end
			return al, am
		end
		local function ah(ai)
			if not ai or ai == A or not ai.Parent then
				return _F
			end
			local aj = W(ai)
			if not aj then
				return _F
			end
			local ak = X(ai)
			if not ak then
				return _F
			end
			if aj:GetAttribute("RescueAvailable") ~= _T then
				return _F
			end
			if aj:GetAttribute("Ragdolled") ~= _T then
				return _F
			end
			local al = aj:GetAttribute("RescuePlayerId") or aj:GetAttribute("RescuerUserId")
			if al ~= nil and A and al ~= A.UserId then
				return _F
			end
			return _T
		end
		local function ai(aj)
			if not aj then
				return nil, nil
			end
			local ak = nil
			local al = nil
			local am = D.ReviveMaxDistance
			for _, an in _ip(e:GetPlayers()) do
				if ah(an) then
					local ao = X(an)
					if ao then
						local ap = (ao.Position - aj).Magnitude
						if ap <= am then
							am = ap
							ak = an
							al = ao.Position
						end
					end
				end
			end
			return ak, al
		end
		local function aj(ak, al)
			local am = {}
			if not ak then
				D.ActiveThreats = am
				return am
			end
			for _, an in _ip(e:GetPlayers()) do
				if an ~= A and an.Parent and V(an) then
					local ao = X(an)
					if ao then
						local ap = ao.AssemblyLinearVelocity
						D.CatcherVelocity[an] = { velocity = ap, time = al }
						local aq = ao.Position + ap * D.HVThreatPred
						local ar = ak - ao.Position
						local as = ar.Magnitude
						local at = (ak - aq).Magnitude
						local au = _mx(ap.Magnitude, 1)
						local av = at / au
						local aw = an:GetAttribute("TackleActive") == _T or as <= D.HVTackleRange
						_tin(
							am,
							{
								player = an,
								root = ao,
								position = ao.Position,
								predicted = aq,
								velocity = ap,
								distance = as,
								timeToDanger = av,
								collisionRisk = at < D.EmergencyThreatDist,
								interceptGap = at,
								tackle = aw,
							}
						)
					end
				end
			end
			table.sort(am, function(a, b)
				if a.collisionRisk ~= b.collisionRisk then
					return a.collisionRisk
				end
				if _ma(a.timeToDanger - b.timeToDanger) > 0.05 then
					return a.timeToDanger < b.timeToDanger
				end
				if a.tackle ~= b.tackle then
					return a.tackle
				end
				return a.distance < b.distance
			end)
			D.ActiveThreats = am
			return am
		end
		local function ak(al)
			if not al then
				return nil, nil
			end
			local am = nil
			local an = nil
			local ao = math.huge
			for _, ap in _ip(e:GetPlayers()) do
				if ap ~= A and ap.Parent and U(ap) then
					local aq = W(ap)
					local ar = X(ap)
					local as = Y(ap)
					if aq and ar and as and as.Health > 0 then
						local at = aq:GetAttribute("Ragdolled") == _T
						if not (D.HVSmartTarget and at) then
							local au = ar.Position + ar.AssemblyLinearVelocity * D.HVCatcherPred
							local av = (au - al).Magnitude
							if av < ao then
								ao = av
								am = ap
								an = ar
							end
						end
					end
				end
			end
			return am, an
		end
		local function al()
			if G.Folder and G.Folder.Parent then
				return G.Folder
			end
			local am = _iw("Folder")
			am.Name = "KatalystHub_HV_Visuals"
			am.Parent = workspace
			G.Folder = am
			return am
		end
		local function am()
			if G.GoalPart and G.GoalPart.Parent then
				G.GoalPart:Destroy()
			end
			G.GoalPart = nil
		end
		local function an()
			for k, ao in _pr(G.Threats) do
				if ao and ao.Parent then
					ao:Destroy()
				end
				G.Threats[k] = nil
			end
			for k, ao in _pr(G.Hitboxes) do
				if ao and ao.Parent then
					ao:Destroy()
				end
				G.Hitboxes[k] = nil
			end
		end
		local function ao()
			if G.DebugGui and G.DebugGui.Parent then
				G.DebugGui:Destroy()
			end
			G.DebugGui = nil
			G.DebugLabel = nil
		end
		local function ap()
			am()
			an()
			ao()
			if G.Folder and G.Folder.Parent then
				G.Folder:Destroy()
			end
			G.Folder = nil
		end
		local function aq()
			if D.HVShowGoal and D.CurrentGoalPos then
				local ar = al()
				if not G.GoalPart or not G.GoalPart.Parent then
					local p = _iw("Part")
					p.Name = "GoalMarker"
					p.Anchored = _T
					p.CanCollide = _F
					p.CanQuery = _F
					p.Material = Enum.Material.Neon
					p.Color = _cr(90, 220, 140)
					p.Size = _vn(2.2, 2.2, 2.2)
					p.Shape = Enum.PartType.Ball
					p.Transparency = 0.25
					p.Parent = ar
					G.GoalPart = p
				end
				G.GoalPart.Position = D.CurrentGoalPos + _vn(0, 2.5, 0)
			else
				am()
			end
			local ar = D.HVShowHitboxes or D.HVShowThreats
			if ar then
				local as = al()
				local at = {}
				for _, au in _ip(D.ActiveThreats) do
					local p = au.player
					local av = au.root
					if p and av and av.Parent then
						at[p] = _T
						if D.HVShowHitboxes then
							local aw = G.Hitboxes[p]
							if not aw or not aw.Parent then
								aw = _iw("Part")
								aw.Name = "ThreatHitbox_" .. p.Name
								aw.Anchored = _T
								aw.CanCollide = _F
								aw.CanQuery = _F
								aw.Material = Enum.Material.ForceField
								aw.Color = _cr(255, 70, 70)
								aw.Shape = Enum.PartType.Cylinder
								aw.Transparency = 0.65
								aw.Parent = as
								G.Hitboxes[p] = aw
							end
							local ax = D.HVTackleRange * 2
							aw.Size = _vn(0.6, ax, ax)
							aw.CFrame = _cf(av.Position.X, av.Position.Y - 2.2, av.Position.Z) * _ca(0, 0, _mr(90))
						end
						if D.HVShowThreats then
							local hl = G.Threats[p]
							local aw = W(p)
							if aw and (not hl or not hl.Parent or hl.Adornee ~= aw) then
								if hl and hl.Parent then
									hl:Destroy()
								end
								hl = _iw("Highlight")
								hl.Name = "ThreatHighlight_" .. p.Name
								hl.FillColor = _cr(255, 80, 80)
								hl.OutlineColor = _cr(255, 220, 220)
								hl.FillTransparency = 0.65
								hl.Adornee = aw
								hl.Parent = as
								G.Threats[p] = hl
							end
						end
					end
				end
				for p, au in _pr(G.Hitboxes) do
					if not at[p] or not D.HVShowHitboxes then
						if au and au.Parent then
							au:Destroy()
						end
						G.Hitboxes[p] = nil
					end
				end
				for p, au in _pr(G.Threats) do
					if not at[p] or not D.HVShowThreats then
						if au and au.Parent then
							au:Destroy()
						end
						G.Threats[p] = nil
					end
				end
			else
				an()
			end
			if D.HVDebug then
				if not G.DebugGui or not G.DebugGui.Parent then
					local as = (gethui and gethui()) or u
					local at = _iw("ScreenGui")
					at.Name = "CoH_FullDebug"
					at.ResetOnSpawn = _F
					at.IgnoreGuiInset = _T
					at.DisplayOrder = 50
					at.Parent = as
					local au = _iw("Frame")
					au.Size = _uo(470, 175)
					au.Position = _uo(18, 18)
					au.BackgroundColor3 = _cr(16, 18, 24)
					au.BackgroundTransparency = 0.2
					au.BorderSizePixel = 0
					au.Parent = at
					local av = _iw("UICorner")
					av.CornerRadius = UDim.new(0, 8)
					av.Parent = au
					local aw = _iw("TextLabel")
					aw.Size = _un(1, -16, 1, -12)
					aw.Position = _uo(8, 6)
					aw.BackgroundTransparency = 1
					aw.Font = Enum.Font.Code
					aw.TextSize = 12
					aw.TextXAlignment = Enum.TextXAlignment.Left
					aw.TextYAlignment = Enum.TextYAlignment.Top
					aw.TextColor3 = _cr(235, 240, 250)
					aw.TextWrapped = _T
					aw.Text = "Huss Valley | FULL DEBUG"
					aw.Parent = au
					G.DebugGui = at
					G.DebugLabel = aw
				end
				if G.DebugLabel then
					local as = X(A)
					local at = Y(A)
					local au = W(A)
					local av = as and as.Position or _V3.zero
					local aw = (as and D.CurrentGoalPos) and (D.CurrentGoalPos - av).Magnitude or 0
					local ax = D.ActiveThreats[1] and D.ActiveThreats[1].player.Name or "None"
					local ay = (D.CatcherTarget and D.CatcherTarget.Name) or "None"
					local az, _ = ad()
					local _, aA = ae()
					G.DebugLabel.Text = _sf(
						"Huss Valley | FULL DEBUG\nRole=%s | Team=%s | RunState=%s | InMatch=%s\nHP=%.1f | WalkSpeed=%.1f | Ragdolled=%s | Ball=%s | Hoop=%s\nPos=%.1f, %.1f, %.1f | GoalMode=%s | GoalDist=%.1f\nThreats=%d | Threat0=%s | CatcherTarget=%s\nWheel=%s (Credits %d) | Journey=%s (T%d) | Vote=%s",
						_ts(R(A)),
						_ts(Q(A) or "None"),
						_ts(A and A:GetAttribute("RunState") or "Idle"),
						_ts(T()),
						at and at.Health or 0,
						at and at.WalkSpeed or 0,
						_ts(au and au:GetAttribute("Ragdolled") == _T or _F),
						_ts(az and az.Name or "None"),
						_ts(aA and "Active" or "None"),
						av.X,
						av.Y,
						av.Z,
						_ts(D.GoalMode),
						aw,
						#D.ActiveThreats,
						ax,
						ay,
						_ts(D.WheelStatus),
						D.WheelCredits,
						_ts(D.JourneyStatus),
						D.JourneyTier,
						_ts(D.MapVotePhase)
					)
				end
			else
				ao()
			end
		end
		local function ar(as, at)
			if at.Magnitude < 0.05 then
				return _F
			end
			local au = W(A)
			if not au then
				return _F
			end
			local av = _RP.new()
			av.FilterType = Enum.RaycastFilterType.Exclude
			av.FilterDescendantsInstances = { au }
			av.IgnoreWater = _T
			local aw = as + at.Unit * 5.0 + _vn(0, 2.0, 0)
			local ax = workspace:Raycast(aw, _vn(0, -14, 0), av)
			return ax == nil
		end
		local function as(dt, at)
			if not D.HVAutoRun and not D.HVAutoDash and not D.HVRunnerSpeed then
				D.RunnerStatus = T() and "Standby" or "Lobby"
				D.CurrentGoalPos = nil
				D.GoalMode = "None"
				D.AssistMode = "None"
				return
			end
			local au = X(A)
			local av = Y(A)
			local aw = W(A)
			if not au or not av or not aw or av.Health <= 0 then
				D.RunnerStatus = "No Character"
				D.CurrentGoalPos = nil
				return
			end
			if not T() or not U(A) then
				D.RunnerStatus = "Lobby"
				D.CurrentGoalPos = nil
				return
			end
			if aw:GetAttribute("Ragdolled") == _T then
				D.RunnerStatus = "Ragdolled"
				return
			end
			local ax = au.Position
			local ay = aj(ax, at)
			local az = ay[1]
			if D.HVRunnerSpeed then
				local aA = _tn(A:GetAttribute("MovementSpeed")) or 16
				local aB = _mc(D.HVRunnerSpeedMult, 1.0, 2.0)
				av.WalkSpeed = _mx(aA, 1) * aB
			end
			if D.HVAutoDash and az and az.distance <= 18 then
				if at - D.DashLastRequestAt >= D.DashCooldown then
					D.DashLastRequestAt = at
					O({ "DashEvent", "ArmoryEvent", "MovementEvent" }, "Dash")
				end
			end
			if not D.HVAutoRun then
				D.RunnerStatus = "Active (Manual Move)"
				return
			end
			local aA = ac()
			local aB = nil
			local aC = "None"
			local aD = "None"
			if D.HVEmergencyZone and az and az.distance <= D.EmergencyThreatDist and aA then
				local aE = (aA.a - ax).Magnitude
				local aF = (aA.b - ax).Magnitude
				aB = (aE <= aF) and aA.a or aA.b
				aC = "EmergencySafeZone"
				aD = "Evade"
			else
				local aE, aF = nil, nil
				if D.HVAutoRevive then
					aE, aF = ai(ax)
				end
				local aG, aH = nil, nil
				if D.HVAutoGems then
					aG, aH = ag(ax, at)
				end
				if D.HVReviveFirst and aE and aF then
					aB = aF
					aC = "Revive"
					aD = aE.Name
					if D.ReviveTarget ~= aE then
						D.ReviveTarget = aE
						D.ReviveStarted = _F
					end
					if (aF - ax).Magnitude <= 8 and not D.ReviveStarted then
						D.ReviveStarted = _T
						D.ReviveStartAt = at
						O({ "RescueEvent", "ReviveEvent" }, "Begin", aE.UserId)
					end
				elseif aG and aH then
					aB = aH
					aC = "Gem"
					aD = aG.Name
					D.GemTarget = aG
					if (aH - ax).Magnitude <= D.GemCollectDistance then
						D.GemIgnored[aG] = at + 0.7
						N("GemEvent", aG)
					end
				elseif aE and aF then
					aB = aF
					aC = "Revive"
					aD = aE.Name
				elseif aA then
					local aI = (D.RouteTargetSide == "A") and aA.a or aA.b
					if (aI - ax).Magnitude <= 8 and (at - D.RouteLastSideSwitchAt) > 1.0 then
						D.RouteTargetSide = (D.RouteTargetSide == "A") and "B" or "A"
						D.RouteLastSideSwitchAt = at
						aI = (D.RouteTargetSide == "A") and aA.a or aA.b
					end
					aB = aI
					aC = "SafeZone"
					aD = "Side " .. D.RouteTargetSide
				end
			end
			D.CurrentGoalPos = aB
			D.GoalMode = aC
			D.AssistMode = aD
			if not aB then
				D.RunnerStatus = "Waiting for Field"
				av:Move(_V3.zero, _F)
				return
			end
			local aE = _vn(aB.X - ax.X, 0, aB.Z - ax.Z)
			local aF = (aE.Magnitude > 0.1) and aE.Unit or _V3.zero
			if D.HVAvoid and #ay > 0 then
				local aG = _V3.zero
				for _, aH in _ip(ay) do
					if aH.distance <= 45 then
						local aI = _vn(ax.X - aH.predicted.X, 0, ax.Z - aH.predicted.Z)
						if aI.Magnitude > 0.05 then
							local aJ = (1 - _mc(aH.distance / 45, 0, 1)) * D.HVAvoidStrength
							aG += aI.Unit * aJ
						end
					end
				end
				if aG.Magnitude > 0.01 then
					local aH = aF + aG
					if aH.Magnitude > 0.05 then
						aF = aH.Unit
					end
				end
			end
			if ar(ax, aF) then
				local aG = _vn(-aF.Z, 0, aF.X)
				if ar(ax, aG) then
					aG = -aG
				end
				aF = aG
			end
			if D.HVSmooth and D.SmoothMoveDir.Magnitude > 0.05 then
				local aG = _mc(dt * 10, 0, 1)
				local aH = D.SmoothMoveDir:Lerp(aF, aG)
				if aH.Magnitude > 0.05 then
					aF = aH.Unit
				end
			end
			D.SmoothMoveDir = aF
			av:Move(aF, _F)
			D.RunnerStatus = "Running"
		end
		local function at(dt, au)
			if not D.HVChase and not D.HVAutoTackle and not D.HVAutoMelee and not D.HVCatcherSpeed then
				D.CatcherStatus = T() and "Standby" or "Lobby"
				D.CatcherTarget = nil
				return
			end
			local av = X(A)
			local aw = Y(A)
			if not av or not aw or aw.Health <= 0 then
				D.CatcherStatus = "No Character"
				D.CatcherTarget = nil
				return
			end
			if not T() or not V(A) then
				D.CatcherStatus = "Lobby"
				D.CatcherTarget = nil
				return
			end
			if D.HVCatcherSpeed then
				local ax = _tn(A:GetAttribute("MovementSpeed")) or 16
				local ay = _mc(D.HVCatcherSpeedMult, 1.0, 2.0)
				aw.WalkSpeed = _mx(ax, 1) * ay
			end
			local ax, ay = ak(av.Position)
			D.CatcherTarget = ax
			if not ax or not ay then
				D.CatcherStatus = "Scanning"
				if D.HVChase then
					aw:Move(_V3.zero, _F)
				end
				return
			end
			local az = ay.Position + ay.AssemblyLinearVelocity * D.HVCatcherPred
			local aA = _vn(az.X - av.Position.X, 0, az.Z - av.Position.Z)
			local aB = (ay.Position - av.Position).Magnitude
			if D.HVChase and aA.Magnitude > 0.1 then
				local aC = aA.Unit
				aw:Move(aC, _F)
				if D.HVSmoothTurn then
					local aD = _CF.lookAt(av.Position, _vn(az.X, av.Position.Y, az.Z))
					av.CFrame = av.CFrame:Lerp(aD, _mc(dt * D.HVFollowSpeed, 0, 1))
				end
				if D.HVFollow and workspace.CurrentCamera then
					local aD = workspace.CurrentCamera
					local aE = _CF.lookAt(aD.CFrame.Position, ay.Position)
					aD.CFrame = aD.CFrame:Lerp(aE, _mc(dt * (D.HVFollowSpeed * 0.5), 0, 1))
				end
				D.CatcherStatus = "Chasing"
			else
				D.CatcherStatus = "Tracking"
			end
			local aC = D.HVAutoTackle and aB <= D.HVTackleRange and (au - D.LastTackleAt) >= D.TackleCooldown
			local aD = D.HVAutoMelee and aB <= D.HVMeleeRange and (au - D.LastMeleeAt) >= D.MeleeCooldown
			if D.HVAttackPriority == "Melee First" then
				if aD then
					D.LastMeleeAt = au
					O({ "MeleeEvent", "CombatEvent", "ArmoryEvent" }, "Melee", ax.UserId)
				elseif aC then
					D.LastTackleAt = au
					O({ "TackleEvent", "CombatEvent", "ArmoryEvent" }, "Tackle", ax.UserId)
				end
			elseif D.HVAttackPriority == "Tackle First" then
				if aC then
					D.LastTackleAt = au
					O({ "TackleEvent", "CombatEvent", "ArmoryEvent" }, "Tackle", ax.UserId)
				elseif aD then
					D.LastMeleeAt = au
					O({ "MeleeEvent", "CombatEvent", "ArmoryEvent" }, "Melee", ax.UserId)
				end
			else
				if aD and aB <= D.HVMeleeRange then
					D.LastMeleeAt = au
					O({ "MeleeEvent", "CombatEvent", "ArmoryEvent" }, "Melee", ax.UserId)
				elseif aC then
					D.LastTackleAt = au
					O({ "TackleEvent", "CombatEvent", "ArmoryEvent" }, "Tackle", ax.UserId)
				end
			end
		end
		local function au()
			if H.RunnerStatus then
				H.RunnerStatus:SetText(
					_sf("Runner: %s\nState: %s\nGoal: %s | Assist: %s", R(A), D.RunnerStatus, D.GoalMode, D.AssistMode)
				)
			end
			if H.CatcherStatus then
				H.CatcherStatus:SetText(
					_sf(
						"Catcher: %s\nState: %s\nTarget: %s",
						R(A),
						D.CatcherStatus,
						D.CatcherTarget and D.CatcherTarget.Name or "None"
					)
				)
			end
			if H.WheelStatus then
				local av = _mx(0, _mf((D.WheelNextFreeAt or 0) - os.time()))
				H.WheelStatus:SetText(
					_sf(
						"Wheel: %s\nCredits %d | Spins %d | Free in %ds",
						D.WheelStatus,
						D.WheelCredits,
						D.WheelSpinCount,
						av
					)
				)
			end
			if H.JourneyStatus then
				H.JourneyStatus:SetText(
					_sf(
						"Journey: %s\nTier: %d | Available rewards: %d",
						D.JourneyStatus,
						D.JourneyTier,
						D.JourneyClaims
					)
				)
			end
			if H.MapVoteStatus then
				H.MapVoteStatus:SetText(
					_sf("Map Vote: %s\nSelection: %s\nStatus: %s", D.MapVotePhase, D.HVPreferredMap, D.MapVoteStatus)
				)
			end
			if H.AfkStatus then
				local av = A and A:GetAttribute("AFK") == _T
				H.AfkStatus:SetText(
					_sf(
						"Game AFK: %s\nOverride: %s\nLobby: %s | Requests: %d",
						av and "ON" or "OFF",
						D.AfkOverrideStatus,
						D.AfkOverrideInLobby and "Yes" or "No",
						D.AfkOverrideRequestCount
					)
				)
			end
		end
		local function av()
			D.WheelLastStateAt = os.clock()
			O({ "WheelEvent", "SpinWheelEvent", "WheelRemote" }, "Get")
		end
		local function aw()
			if T() then
				D.WheelStatus = "cannot spin in match"
				return _F
			end
			D.WheelLastSpinAt = os.clock()
			D.WheelSpinCount += 1
			D.WheelStatus = "spin requested"
			local ok = O({ "WheelEvent", "SpinWheelEvent", "WheelRemote" }, "Spin")
			if ok and D.HVSpinNotify then
				K("Wheel", _sf("Spin #%d fired.", D.WheelSpinCount), 3)
			end
			return ok
		end
		local function ax()
			if T() then
				D.JourneyStatus = "waiting for lobby"
				return _F
			end
			D.JourneyStatus = "claiming available rewards"
			local ok = O({ "JourneyEvent", "JourneyRemote", "ProgressionEvent" }, "ClaimAll")
			if ok then
				D.JourneyClaims += 1
				if D.HVJourneyNotify then
					K("Journey", "Claimed available journey rewards.", 3)
				end
			else
				D.JourneyStatus = "waiting for confirmation"
			end
			return ok
		end
		local function ay()
			local az = D.HVPreferredMap or "Map 1"
			local aA = _tn(az:match("%d+")) or 1
			D.MapVoteLastActionAt = os.clock()
			local ok = N("MapVoteEvent", "Vote", aA)
			if not ok then
				ok = N("MapVoteEvent", az)
			end
			if ok then
				D.MapVoteStatus = az .. " vote sent"
				if D.HVVoteNotify then
					K("Map Vote", az .. " vote sent", 3)
				end
			else
				D.MapVoteStatus = "vote request failed"
			end
			return ok
		end
		local function az()
			local aA = L("MapVoteEvent")
			if aA and aA:IsA("RemoteEvent") and aA.OnClientEvent then
				J("MapVoteListener")
				E.MapVoteListener = aA.OnClientEvent:Connect(function(aB, aC)
					I("MapVoteEvent", function()
						if type(aB) == "string" then
							D.MapVotePhase = aB
						end
						if type(aC) == "table" then
							D.MapVoteOpen = aC.open == _T
							if type(aC.phase) == "string" then
								D.MapVotePhase = aC.phase
							end
						end
					end)
				end)
			end
			local aB = L("ArmoryEvent")
			if aB and aB:IsA("RemoteEvent") and aB.OnClientEvent then
				J("ArmoryListener")
				E.ArmoryListener = aB.OnClientEvent:Connect(function(aC, aD)
					I("ArmoryEvent", function()
						if aC == "State" and type(aD) == "table" then
							D.ArmoryState = aD
						end
					end)
				end)
			end
			local aC = M({ "WheelEvent", "SpinWheelEvent", "WheelRemote" })
			if aC and aC:IsA("RemoteEvent") and aC.OnClientEvent then
				J("WheelListener")
				E.WheelListener = aC.OnClientEvent:Connect(function(aD)
					I("WheelEvent", function()
						if type(aD) == "table" then
							D.WheelCredits = _tn(aD.credits) or D.WheelCredits
							D.WheelNextFreeAt = _tn(aD.nextFreeAt) or D.WheelNextFreeAt
							D.WheelSpinning = aD.spinning == _T
							D.WheelStatus = D.WheelSpinning and "spinning" or "ready"
						end
					end)
				end)
			end
		end
		local function aA()
			J("MainRenderLoop")
			E.MainRenderLoop = l.Heartbeat:Connect(function(dt)
				if B.Unloaded then
					return
				end
				local aB = os.clock()
				I("StepRunner", as, dt, aB)
				I("StepCatcher", at, dt, aB)
				I("UpdateVisuals", aq)
				if D.WalkSpeedToggle and not D.HVRunnerSpeed and not D.HVCatcherSpeed then
					local aC = Y(A)
					if aC and aC.WalkSpeed ~= D.WalkSpeed then
						aC.WalkSpeed = D.WalkSpeed
					end
				end
				if D.NoclipToggle then
					local aC = W(A)
					if aC then
						for _, aD in _ip(aC:GetDescendants()) do
							if aD:IsA("BasePart") then
								if D.OrigCollide[aD] == nil then
									D.OrigCollide[aD] = aD.CanCollide
								end
								aD.CanCollide = _F
							end
						end
					end
				end
				if D.RagdollToggle then
					local aC = Y(A)
					if aC and not aC.PlatformStand then
						aC.PlatformStand = _T
					end
				end
			end)
		end
		local function aB()
			J("LobbyWorker")
			E.LobbyWorker = _T
			_tks(function()
				while E.LobbyWorker and not B.Unloaded do
					I("LobbyTick", function()
						local aC = os.clock()
						local aD = T()
						if D.HVDisableAFK then
							if not aD then
								D.AfkOverrideInLobby = _T
								if A and A:GetAttribute("AFK") == _T then
									if aC - D.AfkOverrideLastRequestAt >= 1.5 then
										D.AfkOverrideLastRequestAt = aC
										D.AfkOverrideRequestCount += 1
										N("SetAFK", _F)
										D.AfkOverrideStatus = "clearing AFK"
									end
								else
									D.AfkOverrideStatus = "AFK OFF confirmed"
								end
							else
								D.AfkOverrideInLobby = _F
								D.AfkOverrideStatus = "in match"
							end
						end
						if D.HVAutoSpin and not aD then
							if aC - D.WheelLastSpinAt >= D.HVSpinDelay and not D.WheelSpinning then
								aw()
							end
						end
						if D.HVAutoJourney and not aD then
							if aC - D.JourneyNextClaimAt >= 10.0 then
								D.JourneyNextClaimAt = aC
								ax()
							end
						end
						if D.HVAutoVote and not aD then
							if aC - D.MapVoteLastActionAt >= 8.0 then
								ay()
							end
						end
						au()
					end)
					_tkw(0.75)
				end
			end)
		end
		local aC = {}
		local aD = B:CreateWindow({
			Title = "KATALYST",
			SubTitle = "HUSS VALLEY [TEAMS]",
			ConfigFolder = "KatalystHub_Huss_Valley_TEAMS",
			Width = 720,
			Height = 480,
			Keybind = Enum.KeyCode.RightControl,
		})
		aD:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Nil-guarded Team, Field, SafeZone, Ball, and Character lookups",
				"Runner auto-navigation, catcher avoidance, auto-revive & gem pickup",
				"Catcher auto-chase, smart targeting, auto tackle/melee & prediction",
				"Lobby Wheel, Journey, Map Vote, Anti-AFK, and Full Debug Panel",
			},
		})
		local aE = aD:AddCategory("Main")
		local aF = aE:AddTab("Runner", "zap")
		aC.RunnerTab = aF
		local aG = aE:AddTab("Catcher", "crosshair")
		aC.CatcherTab = aG
		local aH = aE:AddTab("Lobby", "gift")
		aC.LobbyTab = aH
		local aI = aD:AddCategory("Misc")
		local aJ = aI:AddTab("Utility", "settings")
		aC.UtilityTab = aJ
		do
			local aK = aF:AddGroupbox("Runner Automation", "zap")
			H.RunnerStatus = aK:AddLabel("Runner: Lobby\nState: Idle\nGoal: None | Assist: None")
			aK:AddToggle("HVAutoRun", {
				Text = "Auto Run",
				Description = "Travels between safe zones on its own",
				Default = _F,
				Callback = function(aL)
					D.HVAutoRun = aL == _T
					if not D.HVAutoRun then
						D.CurrentGoalPos = nil
						D.GoalMode = "None"
						D.AssistMode = "None"
						D.SmoothMoveDir = _V3.zero
						local aM = Y(A)
						if aM then
							aM:Move(_V3.zero, _F)
						end
					end
				end,
			})
			aK:AddToggle("HVSmooth", {
				Text = "Smooth Direction Changes",
				Description = "Blends turns so movement isn't jerky",
				Default = _T,
				Callback = function(aL)
					D.HVSmooth = aL == _T
				end,
			})
			aK:AddToggle("HVAutoDash", {
				Text = "Auto Dash",
				Description = "Dashes before a catcher reaches you",
				Default = _F,
				Callback = function(aL)
					D.HVAutoDash = aL == _T
				end,
			})
			aK:AddToggle("HVAvoid", {
				Text = "Avoid Catchers",
				Description = "Bends your route away from catchers",
				Default = _T,
				Callback = function(aL)
					D.HVAvoid = aL == _T
				end,
			})
			aK:AddSlider("HVAvoidStrength", {
				Text = "Avoidance Strength",
				Description = "How hard it steers off catcher paths",
				Default = 1.8,
				Min = 0.5,
				Max = 2.5,
				Decimals = 2,
				Callback = function(aL)
					D.HVAvoidStrength = _mc(_tn(aL) or 1.8, 0.5, 2.5)
				end,
			})
			aK:AddSlider("HVThreatPred", {
				Text = "Runner Threat Prediction",
				Description = "How far ahead it predicts catcher paths",
				Default = 0.45,
				Min = 0.1,
				Max = 1.5,
				Decimals = 2,
				Suffix = "s",
				Callback = function(aL)
					D.HVThreatPred = _mc(_tn(aL) or 0.45, 0.1, 1.5)
				end,
			})
			aK:AddToggle("HVEmergencyZone", {
				Text = "Emergency Safe Zone",
				Description = "Retreats to nearest safe zone when a catcher gets close",
				Default = _T,
				Callback = function(aL)
					D.HVEmergencyZone = aL == _T
				end,
			})
			aK:AddSlider("EmergencyThreatDist", {
				Text = "Emergency Threat Distance",
				Description = "When avoidance turns aggressive",
				Default = 26,
				Min = 10,
				Max = 60,
				Decimals = 0,
				Callback = function(aL)
					D.EmergencyThreatDist = _mc(_tn(aL) or 26, 10, 60)
				end,
			})
			aK:AddButton({
				Text = "Reset Runner",
				Description = "Starts over, and frees it if it's stuck",
				Callback = function()
					D.CurrentGoalPos = nil
					D.SmoothMoveDir = _V3.zero
					D.GemTarget = nil
					D.ReviveTarget = nil
					D.ReviveStarted = _F
					D.RouteTargetSide = (D.RouteTargetSide == "A") and "B" or "A"
					table.clear(D.GemIgnored)
					local aL = Y(A)
					if aL then
						aL:Move(_V3.zero, _F)
					end
				end,
			})
		end
		do
			local aK = aF:AddGroupbox("Collection & Safety", "shield")
			aK:AddToggle("HVAutoRevive", {
				Text = "Auto Revive Players",
				Description = "Revives downed runners",
				Default = _F,
				Callback = function(aL)
					D.HVAutoRevive = aL == _T
					if not D.HVAutoRevive then
						if D.ReviveTarget and D.ReviveStarted and D.ReviveTarget.Parent then
							O({ "RescueEvent", "ReviveEvent" }, "Cancel", D.ReviveTarget.UserId)
						end
						D.ReviveTarget = nil
						D.ReviveStarted = _F
						D.ReviveStartAt = 0
					end
				end,
			})
			aK:AddToggle("HVReviveFirst", {
				Text = "Revive Before Gems",
				Description = "Picks up downed players before gems",
				Default = _T,
				Callback = function(aL)
					D.HVReviveFirst = aL == _T
				end,
			})
			aK:AddToggle("HVAutoGems", {
				Text = "Auto Collect Gems",
				Description = "Grabs visible runner gems",
				Default = _F,
				Callback = function(aL)
					D.HVAutoGems = aL == _T
					if not D.HVAutoGems then
						D.GemTarget = nil
					end
				end,
			})
			aK:AddToggle("HVRunnerSpeed", {
				Text = "Runner Speed Override",
				Description = "Multiplies your runner speed",
				Default = _F,
				Callback = function(aL)
					D.HVRunnerSpeed = aL == _T
					if not D.HVRunnerSpeed then
						local aM = Y(A)
						if aM then
							aM.WalkSpeed = _tn(A and A:GetAttribute("MovementSpeed")) or 16
						end
					end
				end,
			})
			aK:AddSlider("HVRunnerSpeedMult", {
				Text = "Runner Speed Multiplier",
				Description = "1x is native, 2x is the cap",
				Default = 1.0,
				Min = 1.0,
				Max = 2.0,
				Decimals = 2,
				Suffix = "x",
				Callback = function(aL)
					D.HVRunnerSpeedMult = _mc(_tn(aL) or 1.0, 1.0, 2.0)
				end,
			})
		end
		do
			local aK = aF:AddGroupbox("Visual Helpers", "eye")
			aK:AddToggle("HVShowGoal", {
				Text = "Show Goal",
				Description = "Marks your current gem, revive or safe zone",
				Default = _F,
				Callback = function(aL)
					D.HVShowGoal = aL == _T
					if not D.HVShowGoal then
						am()
					end
				end,
			})
			aK:AddToggle("HVShowHitboxes", {
				Text = "Show Hitboxes",
				Description = "Shows the danger areas avoidance uses",
				Default = _F,
				Callback = function(aL)
					D.HVShowHitboxes = aL == _T
					if not D.HVShowHitboxes and not D.HVShowThreats then
						an()
					end
				end,
			})
			aK:AddToggle("HVShowThreats", {
				Text = "Show Threats",
				Description = "Highlights nearby catchers",
				Default = _F,
				Callback = function(aL)
					D.HVShowThreats = aL == _T
					if not D.HVShowHitboxes and not D.HVShowThreats then
						an()
					end
				end,
			})
		end
		do
			local aK = aG:AddGroupbox("Catcher Automation", "crosshair")
			H.CatcherStatus = aK:AddLabel("Catcher: Lobby\nState: Idle\nTarget: None")
			aK:AddToggle("HVChase", {
				Text = "Auto Chase",
				Description = "Moves toward the best runner",
				Default = _F,
				Callback = function(aL)
					D.HVChase = aL == _T
					if not D.HVChase then
						D.CatcherTarget = nil
						local aM = Y(A)
						if aM then
							aM:Move(_V3.zero, _F)
						end
					end
				end,
			})
			aK:AddToggle("HVSmartTarget", {
				Text = "Smart Targeting",
				Description = "Ignores already downed runners",
				Default = _T,
				Callback = function(aL)
					D.HVSmartTarget = aL == _T
				end,
			})
			aK:AddToggle("HVAutoTackle", {
				Text = "Auto Tackle",
				Description = "Tackles when a runner is in range",
				Default = _F,
				Callback = function(aL)
					D.HVAutoTackle = aL == _T
					if not D.HVAutoTackle then
						D.LastTackleAt = -math.huge
					end
				end,
			})
			aK:AddToggle("HVAutoMelee", {
				Text = "Auto Melee",
				Description = "Melees when a runner is in range",
				Default = _F,
				Callback = function(aL)
					D.HVAutoMelee = aL == _T
					if not D.HVAutoMelee then
						D.LastMeleeAt = -math.huge
					end
				end,
			})
			aK:AddDropdown("HVAttackPriority", {
				Text = "Attack Priority",
				Description = "Which attack it prefers",
				Values = { "Smart", "Tackle First", "Melee First" },
				Default = "Smart",
				Callback = function(aL)
					if type(aL) == "string" and (aL == "Smart" or aL == "Tackle First" or aL == "Melee First") then
						D.HVAttackPriority = aL
					end
				end,
			})
		end
		do
			local aK = aG:AddGroupbox("Targeting & Combat", "target")
			aK:AddToggle("HVFollow", {
				Text = "Camera Follow Target",
				Description = "Smoothly angles camera toward chased runner",
				Default = _F,
				Callback = function(aL)
					D.HVFollow = aL == _T
				end,
			})
			aK:AddToggle("HVSmoothTurn", {
				Text = "Smooth Turning",
				Description = "Turns toward the runner without snapping",
				Default = _T,
				Callback = function(aL)
					D.HVSmoothTurn = aL == _T
				end,
			})
			aK:AddSlider("HVFollowSpeed", {
				Text = "Turn Speed",
				Description = "How fast it turns to the target",
				Default = 14,
				Min = 5,
				Max = 30,
				Decimals = 0,
				Callback = function(aL)
					D.HVFollowSpeed = _mc(_tn(aL) or 14, 5, 30)
				end,
			})
			aK:AddSlider("HVTackleRange", {
				Text = "Tackle Range",
				Description = "Maximum range for Auto Tackle",
				Default = 12,
				Min = 5,
				Max = 25,
				Decimals = 0,
				Callback = function(aL)
					D.HVTackleRange = _mc(_tn(aL) or 12, 5, 25)
				end,
			})
			aK:AddSlider("HVMeleeRange", {
				Text = "Melee Range",
				Description = "Distance before it melees",
				Default = 9,
				Min = 3,
				Max = 15,
				Decimals = 0,
				Callback = function(aL)
					D.HVMeleeRange = _mc(_tn(aL) or 9, 3, 15)
				end,
			})
			aK:AddSlider("HVCatcherPred", {
				Text = "Target Prediction",
				Description = "How far ahead it predicts the runner",
				Default = 0.45,
				Min = 0.0,
				Max = 1.0,
				Decimals = 2,
				Suffix = "s",
				Callback = function(aL)
					D.HVCatcherPred = _mc(_tn(aL) or 0.45, 0.0, 1.0)
				end,
			})
			aK:AddToggle("HVCatcherSpeed", {
				Text = "Catcher Speed Override",
				Description = "Multiplies your catcher speed",
				Default = _F,
				Callback = function(aL)
					D.HVCatcherSpeed = aL == _T
					if not D.HVCatcherSpeed then
						local aM = Y(A)
						if aM then
							aM.WalkSpeed = _tn(A and A:GetAttribute("MovementSpeed")) or 16
						end
					end
				end,
			})
			aK:AddSlider("HVCatcherSpeedMult", {
				Text = "Catcher Speed Multiplier",
				Description = "1x is native, 2x is the cap",
				Default = 1.0,
				Min = 1.0,
				Max = 2.0,
				Decimals = 2,
				Suffix = "x",
				Callback = function(aL)
					D.HVCatcherSpeedMult = _mc(_tn(aL) or 1.0, 1.0, 2.0)
				end,
			})
		end
		do
			local aK = aH:AddGroupbox("Wheel", "disc")
			H.WheelStatus = aK:AddLabel("Wheel: waiting\nCredits 0 | Spins 0 | Free in 0s")
			aK:AddToggle("HVAutoSpin", {
				Text = "Auto Spin",
				Description = "Sends one spin when the wheel is ready",
				Default = _F,
				Callback = function(aL)
					D.HVAutoSpin = aL == _T
					if not D.HVAutoSpin then
						D.WheelStatus = "disabled"
					else
						av()
					end
				end,
			})
			aK:AddSlider("HVSpinDelay", {
				Text = "Delay Between Spins",
				Description = "Seconds between automatic spin checks",
				Default = 8.0,
				Min = 5.5,
				Max = 30.0,
				Decimals = 1,
				Suffix = "s",
				Callback = function(aL)
					D.HVSpinDelay = _mc(_tn(aL) or 8.0, 5.5, 30.0)
				end,
			})
			aK:AddToggle("HVSpinNotify", {
				Text = "Spin Notifications",
				Description = "Tells you when a spin is sent",
				Default = _T,
				Callback = function(aL)
					D.HVSpinNotify = aL == _T
				end,
			})
			aK:AddButton({
				Text = "Refresh Wheel State",
				Description = "Queries current wheel credits and timers",
				Callback = function()
					av()
					au()
				end,
			})
			aK:AddButton({
				Text = "Spin Wheel Once",
				Description = "Sends a single spin request when in the lobby",
				Callback = function()
					aw()
					au()
				end,
			})
		end
		do
			local aK = aH:AddGroupbox("Journey", "award")
			H.JourneyStatus = aK:AddLabel("Journey: loading\nTier: 1 | Available rewards: 0")
			aK:AddToggle("HVAutoJourney", {
				Text = "Auto Claim Journey",
				Description = "Claims unlocked journey rewards in the lobby",
				Default = _F,
				Callback = function(aL)
					D.HVAutoJourney = aL == _T
					D.JourneyNextClaimAt = -math.huge
					D.JourneyStatus = D.HVAutoJourney and "checking rewards" or "disabled"
				end,
			})
			aK:AddToggle("HVJourneyNotify", {
				Text = "Announce Claims",
				Description = "Tells you after rewards are claimed",
				Default = _T,
				Callback = function(aL)
					D.HVJourneyNotify = aL == _T
				end,
			})
			aK:AddButton({
				Text = "Claim Rewards Now",
				Description = "Claims every unlocked reward once",
				Callback = function()
					ax()
					au()
				end,
			})
		end
		do
			local aK = aH:AddGroupbox("Map Vote", "map-pin")
			H.MapVoteStatus = aK:AddLabel("Map Vote: Waiting\nSelection: Map 1\nStatus: Ready")
			aK:AddDropdown("HVPreferredMap", {
				Text = "Preferred Map",
				Description = "choose Map 1, Map 2, or Map 3",
				Values = { "Map 1", "Map 2", "Map 3" },
				Default = "Map 1",
				Callback = function(aL)
					if type(aL) == "string" and #aL > 0 then
						D.HVPreferredMap = aL
						D.MapVoteStatus = aL .. " selected"
						au()
					end
				end,
			})
			aK:AddToggle("HVAutoVote", {
				Text = "Auto Map Vote",
				Description = "Sends your map vote when voting opens",
				Default = _F,
				Callback = function(aL)
					D.HVAutoVote = aL == _T
					D.MapVoteLastActionAt = -math.huge
					D.MapVoteStatus = D.HVAutoVote and "starting" or "disabled"
				end,
			})
			aK:AddToggle("HVVoteNotify", {
				Text = "Vote Notifications",
				Description = "Tells you after a vote is sent",
				Default = _T,
				Callback = function(aL)
					D.HVVoteNotify = aL == _T
				end,
			})
			aK:AddButton({
				Text = "Vote Selected Map",
				Description = "Sends a vote for the preferred map above",
				Callback = function()
					ay()
					au()
				end,
			})
		end
		do
			local aK = aJ:AddGroupbox("AFK & Debug", "terminal")
			H.AfkStatus = aK:AddLabel("Game AFK: OFF\nOverride: disabled\nLobby: No | Requests: 0")
			aK:AddToggle("HVDisableAFK", {
				Text = "Disable Anti AFK Flag",
				Description = "Turns off the game's AFK state in the lobby",
				Default = _F,
				Callback = function(aL)
					D.HVDisableAFK = aL == _T
					D.AfkOverrideLastRequestAt = -math.huge
					if not D.HVDisableAFK then
						D.AfkOverrideInLobby = _F
						D.AfkOverrideStatus = "disabled"
					else
						D.AfkOverrideStatus = T() and "in match" or "waiting"
					end
				end,
			})
			aK:AddToggle("HVAntiIdle", {
				Text = "Anti Idle Kick",
				Description = "Stops the 20 minute idle kick",
				Default = _F,
				Callback = function(aL)
					D.HVAntiIdle = aL == _T
					J("HVAntiIdle")
					if D.HVAntiIdle and A and A.Idled then
						E.HVAntiIdle = A.Idled:Connect(function()
							I("HVAntiIdle", function()
								q:CaptureController()
								q:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aK:AddToggle("HVNotifications", {
				Text = "Hub Notifications",
				Description = "Shows status and round notifications",
				Default = _T,
				Callback = function(aL)
					D.HVNotifications = aL == _T
				end,
			})
			aK:AddToggle("HVDebug", {
				Text = "Full Debug Panel",
				Description = "Shows the detailed runner, catcher and error panel",
				Default = _F,
				Callback = function(aL)
					D.HVDebug = aL == _T
					if not D.HVDebug then
						ao()
					end
				end,
			})
		end
		do
			local aK = aJ:AddGroupbox("Player & Movement", "sliders")
			aK:AddToggle("WalkSpeedToggle", {
				Text = "Custom WalkSpeed",
				Description = "Applies custom WalkSpeed when role overrides are off",
				Default = _F,
				Callback = function(aL)
					D.WalkSpeedToggle = aL == _T
					local aM = Y(A)
					if D.WalkSpeedToggle then
						if aM then
							D.OrigWalkSpeed = aM.WalkSpeed
							aM.WalkSpeed = D.WalkSpeed
						end
					else
						if aM then
							aM.WalkSpeed = D.OrigWalkSpeed or 16
						end
						D.OrigWalkSpeed = nil
					end
				end,
			})
			aK:AddSlider("WalkSpeedValue", {
				Text = "WalkSpeed",
				Default = 32,
				Min = 16,
				Max = 120,
				Decimals = 0,
				Callback = function(aL)
					D.WalkSpeed = _mc(_tn(aL) or 32, 16, 120)
				end,
			})
			aK:AddToggle("NoclipToggle", {
				Text = "Noclip",
				Description = "Disables local character collision",
				Default = _F,
				Callback = function(aL)
					D.NoclipToggle = aL == _T
					if not D.NoclipToggle then
						for aM, aN in _pr(D.OrigCollide) do
							if aM and aM.Parent and aM:IsA("BasePart") then
								aM.CanCollide = aN
							end
						end
						table.clear(D.OrigCollide)
					end
				end,
			})
			aK:AddToggle("RagdollToggle", {
				Text = "Ragdoll",
				Description = "Toggles PlatformStand on your Humanoid",
				Default = _F,
				Callback = function(aL)
					D.RagdollToggle = aL == _T
					local aM = Y(A)
					if aM then
						aM.PlatformStand = D.RagdollToggle
					end
				end,
			})
		end
		do
			local aK = aJ:AddGroupbox("Server", "globe")
			aK:AddButton({
				Text = "Rejoin Server",
				Description = "Teleports you back into this place",
				Callback = function()
					I("Rejoin", function()
						if not A then
							return
						end
						if #e:GetPlayers() <= 1 then
							n:Teleport(game.PlaceId, A)
						else
							n:TeleportToPlaceInstance(game.PlaceId, game.JobId, A)
						end
					end)
				end,
			})
			aK:AddButton({
				Text = "Server Hop",
				Description = "Switches to an open public server",
				Callback = function()
					I("ServerHop", function()
						if not A then
							return
						end
						local aL = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100",
							game.PlaceId
						)
						local ok, aM = _pc(game.HttpGet, game, aL)
						if ok and type(aM) == "string" then
							local aN = o:JSONDecode(aM)
							for _, aO in _ip((type(aN) == "table" and aN.data) or {}) do
								if aO.id ~= game.JobId and (aO.playing or 0) < (aO.maxPlayers or 100) then
									n:TeleportToPlaceInstance(game.PlaceId, aO.id, A)
									return
								end
							end
						end
						B:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
					end)
				end,
			})
		end
		B:OnUnload(function()
			for k in _pr(D) do
				if type(D[k]) == "boolean" then
					D[k] = _F
				end
			end
			for aK in _pr(E) do
				J(aK)
			end
			local aK = Y(A)
			if aK then
				aK:Move(_V3.zero, _F)
				aK.WalkSpeed = D.OrigWalkSpeed or 16
				aK.PlatformStand = _F
			end
			for aL, aM in _pr(D.OrigCollide) do
				if aL and aL.Parent and aL:IsA("BasePart") then
					aL.CanCollide = aM
				end
			end
			table.clear(D.OrigCollide)
			ap()
		end)
		az()
		aA()
		aB()
		local S =
			{ Unloaded = _F, Connections = E, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = D }
		local function aK(aL, aM)
			if type(D) == "table" and D[aL] ~= nil then
				return D[aL]
			end
			local aN = B and B.Flags or {}
			if aN[aL] ~= nil then
				return aN[aL]
			end
			local aO = B and B.Options and B.Options[aL]
			if type(aO) == "table" and aO.Value ~= nil then
				return aO.Value
			end
			return aM
		end
		local aL = {
			CLEAN_SLUG = C,
			Library = B,
			Window = aD,
			Tabs = aC,
			S = S,
			safeCall = I,
			getFlag = aK,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			TeleportService = n,
			HttpService = o,
			VirtualUser = q,
			CoreGui = u,
			LocalPlayer = A,
			State = D,
			Connections = E,
			WarnedTags = F,
			Visuals = G,
			Labels = H,
			clearConnection = J,
			notify = K,
			findRemote = L,
			findFirstRemote = M,
			fireRemote = N,
			fireFirstRemote = O,
			invokeFirstRemote = P,
			getPlayerTeamName = Q,
			getPlayerRole = R,
			isInMatch = T,
			isRunnerPlayer = U,
			isCatcherPlayer = V,
			getCharacter = W,
			getRoot = X,
			getHumanoid = Y,
			getInstancePosition = Z,
			findActiveField = aa,
			findSafeZones = ac,
			findActiveBall = ad,
			findActiveHoopOrGoal = ae,
			isGemPart = af,
			findBestGem = ag,
			isRescueEligible = ah,
			findReviveTarget = ai,
			collectCatcherThreats = aj,
			findBestRunnerTarget = ak,
			ensureVisualFolder = al,
			clearGoalVisual = am,
			clearThreatVisuals = an,
			destroyDebugGui = ao,
			clearAllVisuals = ap,
			updateVisuals = aq,
			checkEdgeRisk = ar,
			stepRunner = as,
			stepCatcher = at,
			refreshStatusLabels = au,
			requestWheelState = av,
			spinWheelOnce = aw,
			claimJourneyRewardsOnce = ax,
			sendMapVoteOnce = ay,
			attachRemoteListeners = az,
			startMainLoop = aA,
			startLobbyLoop = aB,
			MainCategory = aE,
			RunnerTab = aF,
			CatcherTab = aG,
			LobbyTab = aH,
			MiscCategory = aI,
			UtilityTab = aJ,
		}
		do
			local aM = (function()
				return function(aN)
					local aO = aN.Library
					local aP = aN.Window
					local aQ = aN.Tabs or {}
					local S = aN.S or {}
					local aR = aN.State or {}
					local aS = aN.Connections or {}
					local aT = aN.Visuals or {}
					local aU = aN.Labels or {}
					local aV = aN.CLEAN_SLUG or "Huss_Valley_TEAMS"
					local aW = aN.safeCall
						or function(aX, fn, ...)
							local ok, aY = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(aV) .. "] " .. _ts(aX) .. ": " .. _ts(aY))
							end
							return ok, aY
						end
					local aX = aN.getFlag
						or function(aY, aZ)
							if type(aR) == "table" and aR[aY] ~= nil then
								return aR[aY]
							end
							local a0 = aO and aO.Flags or {}
							if a0[aY] ~= nil then
								return a0[aY]
							end
							local a1 = aO and aO.Options or {}
							local a2 = a1[aY]
							if type(a2) == "table" and a2.Value ~= nil then
								return a2.Value
							end
							return aZ
						end
					local aY = aN.clearConnection
						or function(aZ)
							local a0 = aS[aZ]
							if a0 then
								if
									_tf(a0) == "RBXScriptConnection"
									or (type(a0) == "table" and type(a0.Disconnect) == "function")
								then
									_pc(function()
										a0:Disconnect()
									end)
								end
								aS[aZ] = nil
							end
						end
					local aZ = aN.Players or game:GetService("Players")
					local a0 = aN.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a1 = aN.RunService or game:GetService("RunService")
					local a2 = aN.TeleportService or game:GetService("TeleportService")
					local a3 = aN.HttpService or game:GetService("HttpService")
					local a4 = aN.VirtualUser or game:GetService("VirtualUser")
					local a5 = aN.CoreGui or game:GetService("CoreGui")
					local a6 = aN.LocalPlayer or (aZ and aZ.LocalPlayer)
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Runner = S.Runner or {}
					S.Framework = S.Framework or {}
					local a7 = aN.Exec or {}
					local a8 = aN.RemotesExt or {}
					local a9 = aN.HooksExt or {}
					local a_ = aN.RunnerExt or {}
					local ba = aN.FrameworkExt or {}
					aN.Exec = a7
					aN.RemotesExt = a8
					aN.Remotes = aN.Remotes or a8
					aN.HooksExt = a9
					aN.Hooks = aN.Hooks or a9
					aN.RunnerExt = a_
					aN.Runner = aN.Runner or a_
					aN.FrameworkExt = ba
					local bc = {}
					do
						local function bd()
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, be = _pc(gg)
								if ok and type(be) == "table" then
									return be
								end
							end
							return type(aN.genv) == "table" and aN.genv or nil
						end
						local be = bd()
						local function bf(bh)
							if type(a7) == "table" and _rg(a7, bh) ~= nil then
								return _rg(a7, bh)
							end
							if type(be) == "table" then
								local gv = _rg(be, bh)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bh)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						local function bh(bi)
							if type(debug) == "table" then
								local dv = _rg(debug, bi)
								if dv ~= nil then
									return dv
								end
							end
							return bf(bi)
						end
						local bi = {
							"hookmetamethod",
							"hookfunction",
							"replaceclosure",
							"detourfunction",
							"getgc",
							"filtergc",
							"getconnections",
							"newcclosure",
							"checkcaller",
							"islclosure",
							"iscclosure",
							"getnamecallmethod",
							"getrawmetatable",
							"setreadonly",
							"isreadonly",
							"getnilinstances",
							"fireproximityprompt",
							"firetouchinterest",
							"fireclickdetector",
							"firesignal",
							"replicatesignal",
							"getthreadidentity",
							"getidentity",
							"setthreadidentity",
							"set_thread_identity",
							"setthreadcontext",
							"getcallingscript",
							"getscriptclosure",
							"cloneref",
							"clonereference",
							"gethui",
							"request",
							"http_request",
							"queue_on_teleport",
							"queueonteleport",
							"setclipboard",
							"toclipboard",
							"setfpscap",
							"loadstring",
							"getfenv",
							"setfenv",
							"writefile",
							"readfile",
							"isfile",
							"delfile",
							"makefolder",
							"isfolder",
							"listfiles",
							"getcustomasset",
							"identifyexecutor",
							"getexecutorname",
							"decompile",
						}
						for _, bj in _ip(bi) do
							if _rg(a7, bj) == nil then
								local bk = bf(bj)
								if bk ~= nil then
									a7[bj] = bk
								end
							end
						end
						if _rg(a7, "hookfunction") == nil then
							a7.hookfunction = _rg(a7, "replaceclosure") or _rg(a7, "detourfunction")
						end
						if _rg(a7, "cloneref") == nil then
							a7.cloneref = _rg(a7, "clonereference") or function(bj)
								return bj
							end
						end
						if _rg(a7, "newcclosure") == nil then
							a7.newcclosure = function(fn)
								return fn
							end
						end
						if _rg(a7, "checkcaller") == nil then
							a7.checkcaller = function()
								return _F
							end
						end
						if _rg(a7, "getthreadidentity") == nil then
							a7.getthreadidentity = _rg(a7, "getidentity")
						end
						if _rg(a7, "setthreadidentity") == nil then
							a7.setthreadidentity = _rg(a7, "set_thread_identity") or _rg(a7, "setthreadcontext")
						end
						if _rg(a7, "queue_on_teleport") == nil then
							a7.queue_on_teleport = _rg(a7, "queueonteleport")
						end
						if _rg(a7, "setclipboard") == nil then
							a7.setclipboard = _rg(a7, "toclipboard")
						end
						if _rg(a7, "request") == nil then
							local bj = _rg(_G, "syn") or (type(be) == "table" and _rg(be, "syn"))
							a7.request = (type(bj) == "table" and _rg(bj, "request")) or _rg(a7, "http_request")
						end
						if _rg(a7, "getconstants") == nil then
							a7.getconstants = bh("getconstants")
						end
						local bj = "getup" .. "values"
						if _rg(a7, bj) == nil then
							a7[bj] = bh(bj)
						end
						if _rg(a7, "getinfo") == nil then
							a7.getinfo = bh("getinfo")
						end
						bc.getGenvSafe = bd
						bc.resolveExec = bf
						bc.clonerefSafe = function(bk)
							if _tf(bk) ~= "Instance" then
								return bk
							end
							local fn = _rg(a7, "cloneref")
							if type(fn) == "function" then
								local ok, bl = _pc(fn, bk)
								if ok and _tf(bl) == "Instance" then
									return bl
								end
							end
							return bk
						end
						bc.getServiceSafe = function(bk)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bl = _pc(game.GetService, game, bk)
							if ok and bl ~= nil then
								return bc.clonerefSafe(bl)
							end
							return nil
						end
						bc.nowTime = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						bc.notifyGame = function(bk, bl, bm)
							if aR.HVNotifications == _F then
								return
							end
							task.defer(function()
								_pc(function()
									if aO and type(aO.Notify) == "function" then
										aO:Notify({
											Title = "Huss Valley",
											Description = _ts(bk or ""),
											Duration = _tn(bl) or 3,
											Time = _tn(bl) or 3,
											Type = bm,
										})
									end
								end)
							end)
						end
						bc.notifyZeroHub = function(bk, bl, bm)
							_pc(function()
								if aO and type(aO.Notify) == "function" then
									aO:Notify({
										Title = "Katalyst",
										Description = _ts(bk or ""),
										Duration = _tn(bl) or 3,
										Time = _tn(bl) or 3,
										Type = bm,
									})
								end
							end)
						end
						bc.canAttachFlag = function(bk)
							if not aO or type(aO.Options) ~= "table" or type(bk) ~= "string" or bk == "" then
								return _F
							end
							return aO.Options[bk] == nil and (not aO.Toggles or aO.Toggles[bk] == nil)
						end
						bc.trackTempConn = function(bk)
							if bk ~= nil then
								_tin(S.TempConnections, bk)
							end
							return bk
						end
						bc.ensureFolderSafe = function(bk)
							local bl = _rg(a7, "makefolder")
							local bm = _rg(a7, "isfolder")
							if type(bl) ~= "function" then
								return _F
							end
							if type(bm) == "function" then
								local bn, bo = _pc(bm, bk)
								if bn and bo then
									return _T
								end
							end
							local bn = _pc(bl, bk)
							return bn
						end
						bc.readJsonFileSafe = function(bk)
							local bl = _rg(a7, "readfile")
							local bm = _rg(a7, "isfile")
							if type(bl) ~= "function" then
								return {}
							end
							if type(bm) == "function" then
								local bn, bo = _pc(bm, bk)
								if not bn or not bo then
									return {}
								end
							end
							local bn, bo = _pc(bl, bk)
							if not bn or type(bo) ~= "string" or bo == "" then
								return {}
							end
							if a3 and type(a3.JSONDecode) == "function" then
								local bp, bq = _pc(a3.JSONDecode, a3, bo)
								if bp and type(bq) == "table" then
									return bq
								end
							end
							return {}
						end
						bc.writeJsonFileSafe = function(bk, bl)
							local bm = _rg(a7, "writefile")
							if type(bm) ~= "function" or not a3 then
								return _F
							end
							local bn, bo = _pc(a3.JSONEncode, a3, bl or {})
							if not bn or type(bo) ~= "string" then
								return _F
							end
							local bp = _pc(bm, bk, bo)
							return bp
						end
						bc.httpRequestSafe = function(bk)
							local bl = _rg(a7, "request") or _rg(a7, "http_request")
							if type(bl) ~= "function" then
								return _F, "no_request_api"
							end
							local ok, bm = _pc(bl, bk)
							if not ok then
								return _F, _ts(bm)
							end
							return _T, bm
						end
						bc.copyToClipboardSafe = function(bk)
							local bl = _rg(a7, "setclipboard")
							if type(bl) ~= "function" then
								return _F, "setclipboard not supported"
							end
							local ok, bm = _pc(bl, _ts(bk or ""))
							if not ok then
								return _F, _ts(bm)
							end
							return _T, nil
						end
						bc.getExecutorLabel = function()
							local bk = _rg(a7, "identifyexecutor") or _rg(a7, "getexecutorname")
							if type(bk) ~= "function" then
								return "Unknown"
							end
							local ok, bl, bm = _pc(bk)
							if not ok or bl == nil then
								return "Unknown"
							end
							local bn = _ts(bl)
							if bm ~= nil and _ts(bm) ~= "" then
								bn = bn .. " " .. _ts(bm)
							end
							return bn
						end
						bc.getCharacterSafe = function(bk)
							local p = bk or a6
							if _tf(p) ~= "Instance" or not p.Parent then
								return nil
							end
							local ok, bl = _pc(function()
								return p.Character
							end)
							if ok and _tf(bl) == "Instance" and bl.Parent then
								return bl
							end
							return nil
						end
						bc.getRootSafe = function(bk)
							local bl = bc.getCharacterSafe(bk)
							if _tf(bl) ~= "Instance" then
								return nil
							end
							local bm = bl:FindFirstChild("HumanoidRootPart")
							if bm and bm:IsA("BasePart") then
								return bm
							end
							return bl.PrimaryPart
						end
						bc.getHumanoidSafe = function(bk)
							local bl = bc.getCharacterSafe(bk)
							if _tf(bl) ~= "Instance" then
								return nil
							end
							return bl:FindFirstChildOfClass("Humanoid")
						end
						bc.getCameraSafe = function()
							if workspace and workspace.CurrentCamera then
								return workspace.CurrentCamera
							end
							return nil
						end
						bc.TweenService = bc.getServiceSafe("TweenService")
						bc.TextService = bc.getServiceSafe("TextService")
						bc.LogService = bc.getServiceSafe("LogService")
						bc.ScriptContext = bc.getServiceSafe("ScriptContext")
						bc.UserInputService = bc.getServiceSafe("UserInputService")
						bc.Lighting = bc.getServiceSafe("Lighting")
						bc.GuiService = bc.getServiceSafe("GuiService")
						bc.CaptureService = bc.getServiceSafe("CaptureService")
						bc.StatsService = bc.getServiceSafe("Stats")
						bc.MarketplaceService = bc.getServiceSafe("MarketplaceService")
						S.Hooks.Originals = S.Hooks.Originals or {}
						S.Hooks.Installed = S.Hooks.Installed or {}
						S.Hooks.FunctionOriginals = S.Hooks.FunctionOriginals or {}
						S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
						S.Hooks.GCHandles = S.Hooks.GCHandles or {}
						S.Hooks.TrafficLog = S.Hooks.TrafficLog or {}
						S.Hooks.MaxTrafficLog = S.Hooks.MaxTrafficLog or 240
						S.Hooks.RecentErrors = S.Hooks.RecentErrors or {}
						S.Hooks.KickBlockCount = S.Hooks.KickBlockCount or 0
						S.Hooks.SessionStartedAt = S.Hooks.SessionStartedAt or bc.nowTime()
						S.Remotes.Cache = S.Remotes.Cache or {}
						S.Remotes.Wrapped = S.Remotes.Wrapped or {}
						S.Remotes.Modules = S.Remotes.Modules or {}
						S.Remotes.ModuleLoaded = S.Remotes.ModuleLoaded or {}
						S.Remotes.Listeners = S.Remotes.Listeners or {}
						S.Remotes.EventConns = S.Remotes.EventConns or {}
						S.Framework.Folder = S.Framework.Folder or ("KatalystHub_" .. aV)
						S.Framework.LayoutFile = S.Framework.LayoutFile or (S.Framework.Folder .. "/layout.json")
						S.Framework.CollapseFile = S.Framework.CollapseFile or (S.Framework.Folder .. "/collapse.json")
						S.Framework.RejoinSpotFile = S.Framework.RejoinSpotFile
							or (S.Framework.Folder .. "/rejoin_spot.json")
						S.Framework.LegacyAcks = S.Framework.LegacyAcks or {}
						S.Framework.UserScripts = S.Framework.UserScripts or {}
						S.Framework.ScriptSeq = S.Framework.ScriptSeq or 0
						S.Framework.ActiveGlides = S.Framework.ActiveGlides or {}
						S.Framework.CustomFonts = S.Framework.CustomFonts or {}
						S.Framework.FontRegistry = S.Framework.FontRegistry or {}
						S.Framework.ExecutorLabel = bc.getExecutorLabel()
						bc.ensureFolderSafe("KatalystHub")
						bc.ensureFolderSafe(S.Framework.Folder)
						bc.ensureFolderSafe("KatalystHub/assets")
						bc.ensureFolderSafe("KatalystHub/assets/fonts")
					end
					local bd = {}
					local be = {}
					local bf = nil
					do
						local bh = {}
						bh.__index = bh
						function bd.new()
							return _sm({ _tasks = {}, _named = {} }, bh)
						end
						local function bi(bj)
							local bk = _tf(bj)
							if bk == "RBXScriptConnection" then
								_pc(function()
									bj:Disconnect()
								end)
							elseif bk == "Instance" then
								_pc(function()
									bj:Destroy()
								end)
							elseif type(bj) == "function" then
								_pc(bj)
							elseif type(bj) == "table" then
								if type(bj.Disconnect) == "function" then
									_pc(function()
										bj:Disconnect()
									end)
								elseif type(bj.Destroy) == "function" then
									_pc(function()
										bj:Destroy()
									end)
								elseif type(bj.Clean) == "function" then
									_pc(function()
										bj:Clean()
									end)
								end
							end
						end
						function bh:Give(bj, bk)
							if bj == nil then
								return nil
							end
							if bk ~= nil then
								local bl = self._named[bk]
								if bl ~= nil and bl ~= bj then
									bi(bl)
								end
								self._named[bk] = bj
							else
								_tin(self._tasks, bj)
							end
							return bj
						end
						function bh:Remove(bj)
							local bk = self._named[bj]
							if bk ~= nil then
								self._named[bj] = nil
								bi(bk)
							end
						end
						function bh:Clean()
							for bj, bk in _pr(self._named) do
								self._named[bj] = nil
								bi(bk)
							end
							for bj = #self._tasks, 1, -1 do
								local bk = self._tasks[bj]
								self._tasks[bj] = nil
								bi(bk)
							end
						end
						bf = bd.new()
						aN.Maid = bd
						aN.MainMaid = bf
						local bj = {}
						local bk = 0
						function be.every(id, bl, fn)
							if type(fn) ~= "function" then
								return nil
							end
							local bm = id
							if bm == nil then
								bk += 1
								bm = "job_" .. _ts(bk)
							end
							bj[bm] = {
								kind = "every",
								interval = _mx(_tn(bl) or 0.1, 0.01),
								nextRun = bc.nowTime() + _mx(_tn(bl) or 0.1, 0.01),
								fn = fn,
								active = _T,
							}
							return bm
						end
						function be.after(id, bl, fn)
							if type(fn) ~= "function" then
								return nil
							end
							local bm = id
							if bm == nil then
								bk += 1
								bm = "once_" .. _ts(bk)
							end
							bj[bm] = {
								kind = "after",
								interval = _mx(_tn(bl) or 0, 0),
								nextRun = bc.nowTime() + _mx(_tn(bl) or 0, 0),
								fn = fn,
								active = _T,
							}
							return bm
						end
						function be.cancel(id)
							if id ~= nil then
								bj[id] = nil
							end
						end
						function be.step(dt)
							if S.Unloaded then
								return
							end
							local bl = bc.nowTime()
							local bm = {}
							for bn, bo in _pr(bj) do
								if bo.active and bl >= bo.nextRun then
									_tin(bm, { key = bn, job = bo })
								end
							end
							for _, bn in _ip(bm) do
								local bo = bn.job
								if bo.kind == "after" then
									bj[bn.key] = nil
									aW("Sched:" .. _ts(bn.key), bo.fn, dt)
								else
									bo.nextRun = bl + bo.interval
									aW("Sched:" .. _ts(bn.key), bo.fn, dt)
								end
							end
						end
						function be.shutdown()
							table.clear(bj)
						end
						aN.Sched = be
					end
					do
						local bh = newproxy and newproxy(_F) or {}
						local bi = newproxy and newproxy(_F) or {}
						function ba.RegisterModule(bj, bk)
							if type(bj) ~= "string" or type(bk) ~= "function" then
								return _F
							end
							S.Remotes.Modules[bj] = bk
							S.Remotes.ModuleLoaded[bj] = nil
							return _T
						end
						function ba.RequireVirtualModule(bj, bk)
							if _tf(bj) == "Instance" then
								local bl = bk or _rg(S.Hooks.FunctionOriginals, "require") or require
								if type(bl) == "function" then
									return bl(bj)
								end
								return nil
							end
							local bl = S.Remotes.ModuleLoaded[bj]
							if bl ~= nil then
								if bl == bh or bl == bi then
									return nil
								end
								return bl
							end
							local bm = S.Remotes.Modules[bj]
							if not bm then
								local bn = bk or _rg(S.Hooks.FunctionOriginals, "require")
								if type(bn) == "function" then
									return bn(bj)
								end
								local bo = type(bj) == "string" and ('"' .. bj .. '"') or _ts(bj)
								error("Tried to require " .. bo .. ", but no such module has been registered")
							end
							S.Remotes.ModuleLoaded[bj] = bh
							local ok, bn = _pc(bm, aN, S.Remotes.ModuleLoaded, ba, S.Remotes.Modules)
							if not ok then
								S.Remotes.ModuleLoaded[bj] = nil
								error(bn)
							end
							if bn ~= nil then
								S.Remotes.ModuleLoaded[bj] = bn
							else
								S.Remotes.ModuleLoaded[bj] = bi
							end
							return bn
						end
						function ba.GetRelativePath(bj, bk)
							local bl = {}
							local bm = bj
							while bm and bm ~= bk do
								_tin(bl, 1, bm.Name .. ":" .. bm.ClassName)
								bm = bm.Parent
							end
							return _tcc(bl, "/")
						end
						function ba.MirrorInstanceInRoot(bj, bk, bl)
							if _tf(bj) ~= "Instance" or _tf(bl) ~= "Instance" then
								return nil
							end
							if bj == bk then
								return bl
							end
							local bm = {}
							local bn = bj
							while bn and bn ~= bk do
								_tin(bm, 1, bn)
								bn = bn.Parent
							end
							if bn ~= bk then
								return nil
							end
							local bo = bl
							for _, bp in _ip(bm) do
								local bq = nil
								for _, br in _ip(bo:GetChildren()) do
									if br.Name == bp.Name and br.ClassName == bp.ClassName then
										bq = br
										break
									end
								end
								if not bq then
									return nil
								end
								bo = bq
							end
							return bo
						end
						function ba.ResolvePath(bj)
							if _tf(bj) == "Instance" then
								return bj
							end
							local bk = _ts(bj or "")
							if bk == "" then
								return nil
							end
							local bl = game
							for bm in bk:gmatch("[^%./\\>]+") do
								if bl == game and (bm:lower() == "game" or bm:lower() == "datamodel") then
									bl = game
								elseif bl == game and bm:lower() == "workspace" then
									bl = workspace
								else
									local bn = bl:FindFirstChild(bm)
									if not bn and bl == game then
										local bo, bp = _pc(game.GetService, game, bm)
										if bo then
											bn = bp
										end
									end
									bl = bn
								end
								if not bl then
									return nil
								end
							end
							return bl
						end
						function ba.ResolveInstancePosition(bj)
							if _tf(bj) == "Vector3" then
								return bj
							elseif _tf(bj) == "CFrame" then
								return bj.Position
							end
							local x, y, z = _ts(bj):match("([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)")
							if x and y and z then
								local nx, ny, nz = _tn(x), _tn(y), _tn(z)
								if nx and ny and nz then
									return _vn(nx, ny, nz)
								end
							end
							local bk = ba.ResolvePath(bj)
							if _tf(bk) ~= "Instance" or not bk.Parent then
								return nil
							end
							if bk:IsA("BasePart") then
								return bk.Position
							elseif bk:IsA("Model") then
								local bl, cf = _pc(bk.GetPivot, bk)
								if bl and _tf(cf) == "CFrame" then
									return cf.Position
								end
								local bm = bk.PrimaryPart or bk:FindFirstChildWhichIsA("BasePart", _T)
								if bm then
									return bm.Position
								end
							elseif bk:IsA("Attachment") then
								return bk.WorldPosition
							end
							local bl = bk:FindFirstChildWhichIsA("BasePart", _T)
							if bl then
								return bl.Position
							end
							return nil
						end
						function ba.FirePrompt(bj)
							local bk = _rg(a7, "fireproximityprompt")
							if type(bk) ~= "function" then
								return _F
							end
							local bl = nil
							if _tf(bj) == "Instance" then
								if bj:IsA("ProximityPrompt") then
									bl = bj
								else
									bl = bj:FindFirstChildWhichIsA("ProximityPrompt", _T)
								end
							elseif type(bj) == "string" then
								local bm = ba.ResolvePath(bj)
								if _tf(bm) == "Instance" then
									bl = bm:IsA("ProximityPrompt") and bm
										or bm:FindFirstChildWhichIsA("ProximityPrompt", _T)
								end
							end
							if not bl then
								return _F
							end
							local ok = _pc(bk, bl)
							return ok
						end
						function ba.FireClick(bj)
							local bk = _rg(a7, "fireclickdetector")
							if type(bk) ~= "function" then
								return _F
							end
							local bl = nil
							if _tf(bj) == "Instance" then
								if bj:IsA("ClickDetector") then
									bl = bj
								else
									bl = bj:FindFirstChildWhichIsA("ClickDetector", _T)
								end
							elseif type(bj) == "string" then
								local bm = ba.ResolvePath(bj)
								if _tf(bm) == "Instance" then
									bl = bm:IsA("ClickDetector") and bm
										or bm:FindFirstChildWhichIsA("ClickDetector", _T)
								end
							end
							if not bl then
								return _F
							end
							local ok = _pc(bk, bl)
							return ok
						end
						function ba.FireTouch(bj, bk)
							local bl = _rg(a7, "firetouchinterest")
							if type(bl) ~= "function" then
								return _F
							end
							local bm = bk or bc.getRootSafe(a6)
							if not bm then
								return _F
							end
							local bn = nil
							if _tf(bj) == "Instance" then
								if bj:IsA("BasePart") then
									bn = bj
								else
									bn = bj:FindFirstChildWhichIsA("BasePart", _T)
								end
							elseif type(bj) == "string" then
								local bo = ba.ResolvePath(bj)
								if _tf(bo) == "Instance" then
									bn = bo:IsA("BasePart") and bo or bo:FindFirstChildWhichIsA("BasePart", _T)
								end
							end
							if not bn or not bn.Parent then
								return _F
							end
							_pc(bl, bm, bn, 0)
							_tkw()
							_pc(bl, bm, bn, 1)
							return _T
						end
						function ba.StopAllGlides()
							for bj = #S.Framework.ActiveGlides, 1, -1 do
								local bk = S.Framework.ActiveGlides[bj]
								S.Framework.ActiveGlides[bj] = nil
								if bk and type(bk.Disconnect) == "function" then
									_pc(function()
										bk:Disconnect()
									end)
								end
							end
						end
						function ba.TeleportTo(bj)
							local bk = bc.getRootSafe(a6)
							local bl = ba.ResolveInstancePosition(bj)
							if not bk or not bl then
								return _F
							end
							ba.StopAllGlides()
							local bm = bk.CFrame.Rotation
							bk.CFrame = _cf(bl) * bm
							bk.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function ba.GlideTo(bj, bk)
							local bl = bc.getRootSafe(a6)
							local bm = ba.ResolveInstancePosition(bj)
							if not bl or not bm or not a1 then
								return _F
							end
							ba.StopAllGlides()
							local bn = bl.Position
							local bo = (bm - bn).Magnitude
							local bp = _mx(_tn(bk) or 48, 4)
							local bq = _mx(bo / bp, 0.05)
							local br = bc.nowTime()
							local bs = nil
							bs = a1.Heartbeat:Connect(function()
								if S.Unloaded or not bl.Parent then
									if bs then
										bs:Disconnect()
										bs = nil
									end
									return
								end
								local bt = _mn((bc.nowTime() - br) / bq, 1)
								local bu = bl.CFrame.Rotation
								bl.CFrame = _cf(bn:Lerp(bm, bt)) * bu
								bl.AssemblyLinearVelocity = _V3.zero
								if bt >= 1 then
									if bs then
										bs:Disconnect()
										bs = nil
									end
								end
							end)
							_tin(S.Framework.ActiveGlides, bs)
							bf:Give(bs)
							return _T
						end
					end
					do
						function ba.CreateDeterministicPRNG(bh, bi, bj)
							local m = _mx(_tn(bh) or 997, 2)
							local a = _tn(bi) or 37
							local b = _tn(bj) or 11
							local bk = 17
							local bl = 0
							return function(bm, bn)
								local bo = a * bk + b
								local bp = (bo % m) + bl
								bl += 1
								bk = bp
								b = ((bo % 4859) * m) % 5781
								local lo = _tn(bm) or 1
								local hi = _tn(bn) or 100
								local bq = _mx(hi - lo + 1, 1)
								return lo + (bp % bq)
							end
						end
						function ba.HexToColor3(bh)
							local bi = _ts(bh or ""):gsub("#", "")
							if #bi < 6 then
								return _cr(255, 255, 255)
							end
							local r = _tn(bi:sub(1, 2), 16) or 255
							local g = _tn(bi:sub(3, 4), 16) or 255
							local b = _tn(bi:sub(5, 6), 16) or 255
							return _cr(r, g, b)
						end
						function ba.FormatKeybind(bh, bi)
							local bj = "None"
							if _tf(bh) == "EnumItem" then
								bj = bh.Name
							elseif type(bh) == "string" and bh ~= "" then
								bj = bh
							end
							if bi ~= nil then
								local bk = _tf(bi) == "EnumItem" and bi.Name or _ts(bi)
								return bk .. "+" .. bj
							end
							return bj
						end
						function ba.ReadLayoutFile()
							return bc.readJsonFileSafe(S.Framework.LayoutFile)
						end
						function ba.SaveLayoutFile(bh)
							local bi = {}
							if type(bh) == "table" then
								for k, v in _pr(bh) do
									bi[_ts(k)] = v
								end
							end
							return bc.writeJsonFileSafe(S.Framework.LayoutFile, bi)
						end
						function ba.ReadCollapseFile()
							return bc.readJsonFileSafe(S.Framework.CollapseFile)
						end
						function ba.SaveCollapseFile(bh)
							return bc.writeJsonFileSafe(S.Framework.CollapseFile, bh or {})
						end
						function ba.ShouldHoldAutoload(bh)
							if type(bh) ~= "string" then
								return _F
							end
							if bh:sub(1, 5) == "_Zero" or bh:sub(1, 2) == "__" then
								return _T
							end
							if aO and type(aO.AutoloadEarly) == "function" then
								local ok, bi = _pc(aO.AutoloadEarly, bh)
								return ok and bi == _T
							end
							return _F
						end
						function ba.CopyJobId()
							local bh = _ts(game.JobId or "")
							if bh == "" then
								bc.notifyZeroHub("JobId is empty in this session", 3, "Warning")
								return _F
							end
							local ok, bi = bc.copyToClipboardSafe(bh)
							if ok then
								bc.notifyZeroHub("Copied Job ID to clipboard", 2.5, "Success")
								return _T
							end
							bc.notifyZeroHub(_ts(bi or "Couldn't copy Job ID"), 3, "Error")
							return _F
						end
						function ba.RejoinSameSpot()
							if not a6 then
								return _F
							end
							local bh = bc.getRootSafe(a6)
							if bh then
								bc.writeJsonFileSafe(
									S.Framework.RejoinSpotFile,
									{ place = game.PlaceId, at = os.time(), cf = { bh.CFrame:GetComponents() } }
								)
							end
							bc.notifyGame("Rejoining this server", 3, "Info")
							if a2 then
								if #aZ:GetPlayers() <= 1 then
									_pc(a2.Teleport, a2, game.PlaceId, a6)
								else
									_pc(a2.TeleportToPlaceInstance, a2, game.PlaceId, game.JobId, a6)
								end
							end
							return _T
						end
						function ba.RestoreRejoinSpotIfPresent()
							local bh = bc.readJsonFileSafe(S.Framework.RejoinSpotFile)
							if type(bh) ~= "table" or _tn(bh.place) ~= game.PlaceId then
								return _F
							end
							local bi = os.time() - (_tn(bh.at) or 0)
							if bi < 0 or bi > 120 or type(bh.cf) ~= "table" or #bh.cf < 12 then
								return _F
							end
							local bj = _rg(a7, "delfile")
							if type(bj) == "function" then
								_pc(bj, S.Framework.RejoinSpotFile)
							end
							local cf = _cf(table.unpack(bh.cf, 1, 12))
							_tks(function()
								local bk = bc.nowTime() + 10
								while bc.nowTime() < bk and not S.Unloaded do
									local bl = bc.getRootSafe(a6)
									if bl then
										bl.CFrame = cf
										bc.notifyGame("Restored previous spot", 2.5, "Success")
										return
									end
									_tkw(0.2)
								end
							end)
							return _T
						end
						function ba.DecompileScriptPreview(bh)
							local bi = ba.ResolvePath(bh)
							if _tf(bi) ~= "Instance" or not bi:IsA("LuaSourceContainer") then
								return "No script at " .. _ts(bh)
							end
							local bj = _rg(a7, "decompile")
							if type(bj) ~= "function" then
								return "Executor does not expose decompile()"
							end
							local ok, bk = _pc(bj, bi)
							if not ok or type(bk) ~= "string" or bk == "" then
								return "Couldn't read that script"
							end
							if #bk > 2500 then
								return bk:sub(1, 2500) .. "\n(cut here, " .. _ts(#bk) .. " characters in all)"
							end
							return bk
						end
						function ba.PostZeroEvent(bh, bi)
							if not a3 then
								return _F
							end
							local bj = {
								event = _ts(bh or "heartbeat"),
								placeId = game.PlaceId,
								universeId = game.GameId,
								slug = aV,
								payload = bi or {},
							}
							local bk, bl = _pc(a3.JSONEncode, a3, bj)
							if not bk then
								return _F
							end
							return bc.httpRequestSafe({
								Url = "",
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bl,
							})
						end
						function ba.SendPresenceBye(bh)
							if not a3 or not bh then
								return _F
							end
							local bi, bj = _pc(a3.JSONEncode, a3, { session = bh })
							if not bi then
								return _F
							end
							return bc.httpRequestSafe({
								Url = "",
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bj,
							})
						end
						function ba.StopAllUserScripts()
							for bh = #S.Framework.UserScripts, 1, -1 do
								local bi = S.Framework.UserScripts[bh]
								S.Framework.UserScripts[bh] = nil
								if type(bi) == "table" then
									bi.active = _F
									if type(bi.stop) == "function" then
										_pc(bi.stop)
									end
									if bi.conn and type(bi.conn.Disconnect) == "function" then
										_pc(function()
											bi.conn:Disconnect()
										end)
									end
								end
							end
						end
						function ba.RunLoopHelper(fn, bh)
							if type(fn) ~= "function" then
								return nil
							end
							S.Framework.ScriptSeq += 1
							local bi = { id = S.Framework.ScriptSeq, active = _T, stop = nil }
							bi.stop = function()
								bi.active = _F
							end
							_tin(S.Framework.UserScripts, bi)
							local bj = _mx(_tn(bh) or 0.1, 0.01)
							_tks(function()
								while bi.active and not S.Unloaded and not (aO and aO.Unloaded) do
									aW("Zero.loop#" .. _ts(bi.id), fn)
									_tkw(bj)
								end
							end)
							return bi.stop
						end
						function ba.RunFrameHelper(fn)
							if type(fn) ~= "function" or not a1 then
								return nil
							end
							S.Framework.ScriptSeq += 1
							local bh = { id = S.Framework.ScriptSeq, active = _T, conn = nil, stop = nil }
							bh.conn = a1.Heartbeat:Connect(function(dt)
								if not bh.active or S.Unloaded or (aO and aO.Unloaded) then
									if bh.conn then
										bh.conn:Disconnect()
										bh.conn = nil
									end
									return
								end
								aW("Zero.frame#" .. _ts(bh.id), fn, dt)
							end)
							bh.stop = function()
								bh.active = _F
								if bh.conn then
									_pc(function()
										bh.conn:Disconnect()
									end)
									bh.conn = nil
								end
							end
							_tin(S.Framework.UserScripts, bh)
							bf:Give(bh.conn)
							return bh.stop
						end
						ba.Toolkit = {
							tp = ba.TeleportTo,
							glide = ba.GlideTo,
							prompt = ba.FirePrompt,
							click = ba.FireClick,
							touch = ba.FireTouch,
							loop = ba.RunLoopHelper,
							frame = ba.RunFrameHelper,
							stopAll = ba.StopAllUserScripts,
							resolve = ba.ResolvePath,
							pos = ba.ResolveInstancePosition,
						}
						aN.Toolkit = ba.Toolkit
					end
					do
						local bh = {
							ArmoryEvent = {
								Names = { "ArmoryEvent", "ArmoryRemote", "FdlDwdou" },
								Kind = "RemoteEvent",
								Direction = "Bidirectional",
								Actions = { "State", "Dash", "Melee", "Tackle", "Equip" },
							},
							DashEvent = {
								Names = { "DashEvent", "ArmoryEvent", "MovementEvent" },
								Kind = "RemoteEvent",
								Direction = "ClientToServer",
								Actions = { "Dash" },
							},
							RescueEvent = {
								Names = { "RescueEvent", "ReviveEvent" },
								Kind = "RemoteEvent",
								Direction = "Bidirectional",
								Actions = { "Begin", "Cancel", "Complete" },
							},
							GemEvent = {
								Names = { "GemEvent", "GemRemote" },
								Kind = "RemoteEvent",
								Direction = "ClientToServer",
								Actions = { "Collect" },
							},
							MeleeEvent = {
								Names = { "MeleeEvent", "CombatEvent", "ArmoryEvent" },
								Kind = "RemoteEvent",
								Direction = "ClientToServer",
								Actions = { "Melee" },
							},
							TackleEvent = {
								Names = { "TackleEvent", "CombatEvent", "ArmoryEvent" },
								Kind = "RemoteEvent",
								Direction = "ClientToServer",
								Actions = { "Tackle" },
							},
							WheelEvent = {
								Names = { "WheelEvent", "SpinWheelEvent", "WheelRemote" },
								Kind = "RemoteEvent",
								Direction = "Bidirectional",
								Actions = { "Get", "Spin", "State" },
							},
							JourneyEvent = {
								Names = { "JourneyEvent", "JourneyRemote", "ProgressionEvent" },
								Kind = "RemoteEvent",
								Direction = "Bidirectional",
								Actions = { "State", "Claim", "ClaimAll" },
							},
							MapVoteEvent = {
								Names = { "MapVoteEvent", "MapVoteRemote" },
								Kind = "RemoteEvent",
								Direction = "Bidirectional",
								Actions = { "Vote", "State" },
							},
							SetAFK = {
								Names = { "SetAFK", "AFKEvent", "ToggleAFK" },
								Kind = "RemoteEvent",
								Direction = "ClientToServer",
								Actions = { _T, _F },
							},
						}
						local bi = {
							"Events",
							"Remotes",
							"Network",
							"Signals",
							"Functions",
							"RemoteEvents",
							"RemoteFunctions",
							"Modules",
						}
						local function bj(bk, bl)
							if _tf(bk) ~= "Instance" or not bk.Parent then
								return _F
							end
							if bl then
								return bk:IsA(bl)
							end
							return bk:IsA("RemoteEvent") or bk:IsA("RemoteFunction") or bk:IsA("UnreliableRemoteEvent")
						end
						local function bk(bl, bm, bn)
							if _tf(bl) ~= "Instance" then
								return nil
							end
							if type(bm) == "string" then
								bm = { bm }
							end
							for _, bo in _ip(bm) do
								local bp = bl:FindFirstChild(bo)
								if bp and bj(bp, bn) then
									return bp
								end
								for _, bq in _ip(bi) do
									local br = bl:FindFirstChild(bq)
									if br then
										local bs = br:FindFirstChild(bo)
										if bs and bj(bs, bn) then
											return bs
										end
									end
								end
								local bq = bl:FindFirstChild(bo, _T)
								if bq and bj(bq, bn) then
									return bq
								end
							end
							local bo = {}
							for _, bp in _ip(bm) do
								bo[bp:lower()] = _T
							end
							for _, bp in _ip(bl:GetDescendants()) do
								if bj(bp, bn) and bo[bp.Name:lower()] then
									return bp
								end
							end
							return nil
						end
						function a8.RecordTraffic(bl, bm, bn, bo)
							if not aR.HVRemoteSpy and not S.Hooks.TrafficSpyEnabled then
								return
							end
							local bp = S.Hooks.TrafficLog
							local bq = S.Hooks.MaxTrafficLog or 240
							if #bp >= bq then
								_trm(bp, 1)
							end
							local br = {}
							if type(bo) == "table" then
								for i = 1, _mn(#bo, 6) do
									br[i] = _ts(bo[i])
								end
							end
							_tin(
								bp,
								{
									time = bc.nowTime(),
									direction = _ts(bl or "C2S"),
									name = _ts(bm or "?"),
									kind = _ts(bn or "RemoteEvent"),
									args = br,
								}
							)
						end
						function a8.GetTrafficLog()
							return S.Hooks.TrafficLog
						end
						function a8.ClearTrafficLog()
							table.clear(S.Hooks.TrafficLog)
						end
						function a8.FindRemote(bl, bm)
							if type(bl) ~= "string" or bl == "" then
								return nil
							end
							local bn = bl .. "::" .. _ts(bm or "Any")
							local bo = S.Remotes.Cache[bn]
							if bo and _tf(bo) == "Instance" and bo.Parent then
								return bo
							end
							S.Remotes.Cache[bn] = nil
							local bp = nil
							if a0 then
								bp = bk(a0, { bl }, bm)
							end
							if not bp and workspace then
								bp = bk(workspace, { bl }, bm)
							end
							if bp then
								S.Remotes.Cache[bn] = bp
							end
							return bp
						end
						function a8.FindFirstRemote(bl, bm)
							if type(bl) == "string" then
								return a8.FindRemote(bl, bm)
							end
							if type(bl) ~= "table" then
								return nil
							end
							for _, bn in _ip(bl) do
								local bo = a8.FindRemote(bn, bm)
								if bo then
									return bo
								end
							end
							return nil
						end
						function a8.ResolveAllKnown()
							local bl = {}
							for bm, bn in _pr(bh) do
								bl[bm] = a8.FindFirstRemote(bn.Names, bn.Kind)
							end
							return bl
						end
						function a8.FireRemote(bl, ...)
							local bm = a8.FindRemote(bl, "RemoteEvent")
							if not bm then
								bm = a8.FindRemote(bl, "UnreliableRemoteEvent")
							end
							if not bm or type(bm.FireServer) ~= "function" then
								return _F
							end
							local bn = table.pack(...)
							a8.RecordTraffic("C2S", bm.Name, bm.ClassName, bn)
							local ok = aW("RemotesExt.Fire:" .. bm.Name, bm.FireServer, bm, ...)
							return ok
						end
						function a8.FireFirstRemote(bl, ...)
							local bm = a8.FindFirstRemote(bl, "RemoteEvent")
							if not bm then
								bm = a8.FindFirstRemote(bl, "UnreliableRemoteEvent")
							end
							if not bm or type(bm.FireServer) ~= "function" then
								return _F, nil
							end
							local bn = table.pack(...)
							a8.RecordTraffic("C2S", bm.Name, bm.ClassName, bn)
							local ok = aW("RemotesExt.FireFirst:" .. bm.Name, bm.FireServer, bm, ...)
							return ok, bm
						end
						function a8.InvokeRemote(bl, ...)
							local bm = a8.FindRemote(bl, "RemoteFunction")
							if not bm or type(bm.InvokeServer) ~= "function" then
								return _F, nil
							end
							local bn = table.pack(...)
							a8.RecordTraffic("C2S", bm.Name, "RemoteFunction", bn)
							local ok, bo = aW("RemotesExt.Invoke:" .. bm.Name, bm.InvokeServer, bm, ...)
							return ok, bo
						end
						function a8.InvokeFirstRemote(bl, ...)
							local bm = a8.FindFirstRemote(bl, "RemoteFunction")
							if not bm or type(bm.InvokeServer) ~= "function" then
								return _F, nil
							end
							local bn = table.pack(...)
							a8.RecordTraffic("C2S", bm.Name, "RemoteFunction", bn)
							local ok, bo = aW("RemotesExt.InvokeFirst:" .. bm.Name, bm.InvokeServer, bm, ...)
							return ok, bo
						end
						function a8.RequestDash(bl)
							local ok, bm = a8.FireFirstRemote(bh.DashEvent.Names, "Dash", bl)
							if ok then
								aR.DashLastRequestAt = bc.nowTime()
								aR.dashLastRequestAt = aR.DashLastRequestAt
								aR.dashStatus = "requested"
							end
							return ok, bm
						end
						function a8.RequestDiveOrJump(bl)
							local ok = a8.FireFirstRemote({ "DashEvent", "MovementEvent", "ArmoryEvent" }, "Dive", bl)
							if not ok then
								local bm = bc.getHumanoidSafe(a6)
								if bm and bm.Health > 0 then
									bm.Jump = _T
									return _T
								end
							end
							return ok
						end
						function a8.RequestRescueBegin(bl)
							if _tf(bl) ~= "Instance" or not bl.Parent then
								return _F
							end
							local ok = a8.FireFirstRemote(bh.RescueEvent.Names, "Begin", bl.UserId)
							if ok then
								aR.ReviveTarget = bl
								aR.ReviveStarted = _T
								aR.ReviveStartAt = bc.nowTime()
							end
							return ok
						end
						function a8.RequestRescueCancel(bl)
							local bm = bl or aR.ReviveTarget
							if _tf(bm) ~= "Instance" then
								aR.ReviveTarget = nil
								aR.ReviveStarted = _F
								aR.ReviveStartAt = 0
								return _F
							end
							local ok = a8.FireFirstRemote(bh.RescueEvent.Names, "Cancel", bm.UserId)
							aR.ReviveTarget = nil
							aR.ReviveStarted = _F
							aR.ReviveStartAt = 0
							return ok
						end
						function a8.CollectGem(bl)
							if _tf(bl) ~= "Instance" or not bl.Parent then
								return _F
							end
							local ok = a8.FireFirstRemote(bh.GemEvent.Names, bl)
							if not ok then
								ok = ba.FireTouch(bl)
							end
							return ok
						end
						function a8.SendCombatAction(bl, bm)
							local bn = _tf(bm) == "Instance" and bm.UserId or nil
							if bl == "Melee" then
								return a8.FireFirstRemote(bh.MeleeEvent.Names, "Melee", bn)
							elseif bl == "Tackle" then
								return a8.FireFirstRemote(bh.TackleEvent.Names, "Tackle", bn)
							end
							return _F
						end
						function a8.RequestWheelState()
							aR.WheelLastStateAt = bc.nowTime()
							return a8.FireFirstRemote(bh.WheelEvent.Names, "Get")
						end
						function a8.SpinWheel()
							aR.WheelLastSpinAt = bc.nowTime()
							return a8.FireFirstRemote(bh.WheelEvent.Names, "Spin")
						end
						function a8.RequestJourneyState()
							aR.JourneyLastStateAt = bc.nowTime()
							return a8.FireFirstRemote(bh.JourneyEvent.Names, "State")
						end
						function a8.ClaimJourneyAll()
							return a8.FireFirstRemote(bh.JourneyEvent.Names, "ClaimAll")
						end
						function a8.SendMapVote(bl, bm)
							local bn = _tn(bl)
							if not bn and type(bl) == "string" then
								bn = _tn(bl:match("%d+"))
							end
							bn = bn or 1
							local ok = _F
							if bm ~= nil then
								ok = a8.FireFirstRemote(bh.MapVoteEvent.Names, "Vote", bn, bm)
							end
							if not ok then
								ok = a8.FireFirstRemote(bh.MapVoteEvent.Names, "Vote", bn)
							end
							if not ok and type(bl) == "string" then
								ok = a8.FireFirstRemote(bh.MapVoteEvent.Names, bl)
							end
							return ok
						end
						function a8.SetAFK(bl)
							return a8.FireFirstRemote(bh.SetAFK.Names, bl == _T)
						end
						function a8.BindClientListeners()
							local function bl(bm, bn, bo)
								local bp = a8.FindFirstRemote(bn, "RemoteEvent")
								if not bp or not bp.OnClientEvent then
									return _F
								end
								if S.Remotes.Listeners[bm] == bp and S.Remotes.EventConns[bm] then
									return _T
								end
								if S.Remotes.EventConns[bm] then
									_pc(function()
										S.Remotes.EventConns[bm]:Disconnect()
									end)
									S.Remotes.EventConns[bm] = nil
								end
								local bq = bp.OnClientEvent:Connect(function(...)
									local br = table.pack(...)
									a8.RecordTraffic("S2C", bp.Name, "RemoteEvent", br)
									aW("RemoteListener:" .. bm, bo, ...)
								end)
								S.Remotes.Listeners[bm] = bp
								S.Remotes.EventConns[bm] = bq
								bf:Give(bq, "rem_" .. bm)
								return _T
							end
							bl("RescueExt", bh.RescueEvent.Names, function(bm, bn)
								if bm == "Cancelled" and aR.ReviveTarget and aR.ReviveTarget.UserId == bn then
									aR.ReviveStarted = _F
									aR.ReviveStartAt = 0
								elseif bm == "Completed" and aR.ReviveTarget and aR.ReviveTarget.UserId == bn then
									aR.ReviveStarted = _F
									aR.ReviveTarget = nil
									aR.ReviveStartAt = 0
								end
							end)
							bl("ArmoryExt", bh.ArmoryEvent.Names, function(bm, bn)
								if bm == "State" and type(bn) == "table" then
									aR.ArmoryState = bn
									aR.ArmoryState.abilities = aR.ArmoryState.abilities or {}
									aR.armoryAt = bc.nowTime()
								end
							end)
							bl("JourneyExt", bh.JourneyEvent.Names, function(bm, bn)
								if type(bm) == "table" and bn == nil then
									bn = bm
								end
								if type(bn) == "table" then
									aR.JourneyLoaded = _T
									aR.JourneyLastStateAt = bc.nowTime()
									if _tn(bn.tier) then
										aR.JourneyTier = _tn(bn.tier)
									end
									if type(bn.status) == "string" then
										aR.JourneyStatus = bn.status
									end
								end
							end)
							bl("MapVoteExt", bh.MapVoteEvent.Names, function(bm, bn)
								aR.MapVoteLastStateAt = bc.nowTime()
								if type(bm) == "string" then
									aR.MapVotePhase = bm
								end
								if type(bn) == "table" then
									aR.MapVoteOpen = bn.open == _T
									if type(bn.phase) == "string" then
										aR.MapVotePhase = bn.phase
									end
									if bn.token ~= nil then
										aR.mapVoteToken = bn.token
									end
									if type(bn.options) == "table" then
										aR.mapVoteOptions = bn.options
									end
								end
							end)
							return _T
						end
						a8.Catalog = bh
					end
					do
						local function bh()
							local bi = bc.getGenvSafe()
							if type(bi) ~= "table" then
								return _F
							end
							local bj = "KH_Unload_" .. aV
							local bk = _rg(bi, bj)
							if type(bk) == "function" then
								_pc(bk)
								_rs(bi, bj, nil)
								return _T
							end
							return _F
						end
						local function bi()
							if S.Hooks.Installed.Namecall then
								return _T
							end
							local bj = _rg(a7, "hookmetamethod")
							local bk = _rg(a7, "newcclosure") or function(f)
								return f
							end
							local bl = _rg(a7, "checkcaller") or function()
								return _F
							end
							local bm = _rg(a7, "getnamecallmethod")
							local bn = _rg(a7, "getcallingscript")
							local function bo(bp, self, ...)
								local bq = ""
								if type(bm) == "function" then
									local br, m = _pc(bm)
									if br and m ~= nil then
										bq = _ts(m)
									end
								end
								local br = bq:lower()
								if (aR.HVAntiKick ~= _F) and not bl() and a6 and self == a6 and br == "kick" then
									S.Hooks.KickBlockCount = (S.Hooks.KickBlockCount or 0) + 1
									bc.notifyGame("Blocked a kick", 3, "Warning")
									return nil
								end
								if _tf(self) == "Instance" and (br == "fireserver" or br == "invokeserver") then
									local bs = self.Name
									local bt = table.pack(...)
									if (aR.HVRemoteSpy or S.Hooks.TrafficSpyEnabled) and not bl() then
										local bu = "Unknown"
										if type(bn) == "function" then
											local bw, bx = _pc(bn)
											if bw and _tf(bx) == "Instance" then
												bu = bx.Name
											end
										end
										a8.RecordTraffic("C2S[" .. bu .. "]", bs, self.ClassName, bt)
									end
									if aR.HVDisableAFK and not bl() and bs == "SetAFK" and bt[1] == _T then
										local bu = aN.isInMatch
										local bw = type(bu) == "function" and bu() or _F
										if not bw then
											aR.AfkOverrideStatus = "blocked AFK=true"
											return nil
										end
									end
								end
								return bp(self, ...)
							end
							if type(bj) == "function" then
								local bp = nil
								local bq, br = _pc(function()
									return bj(
										game,
										"__namecall",
										bk(function(self, ...)
											return bo(bp, self, ...)
										end)
									)
								end)
								if bq and type(br) == "function" then
									bp = br
									S.Hooks.Originals.Namecall = br
									S.Hooks.Installed.Namecall = _T
									S.Hooks.NamecallMode = "hookmetamethod"
									return _T
								end
							end
							local bp = _rg(a7, "getrawmetatable")
							local bq = _rg(a7, "setreadonly")
							if type(bp) == "function" and type(bq) == "function" then
								local br, mt = _pc(bp, game)
								if br and type(mt) == "table" and type(mt.__namecall) == "function" then
									local bs = mt.__namecall
									local bt = _pc(function()
										bq(mt, _F)
										mt.__namecall = bk(function(self, ...)
											return bo(bs, self, ...)
										end)
										bq(mt, _T)
									end)
									if bt then
										S.Hooks.Originals.Namecall = bs
										S.Hooks.Originals.GameMeta = mt
										S.Hooks.Installed.Namecall = _T
										S.Hooks.NamecallMode = "getrawmetatable"
										return _T
									end
								end
							end
							return _F
						end
						local function bj()
							if not S.Hooks.Installed.Namecall then
								return _F
							end
							local bk = S.Hooks.Originals.Namecall
							if type(bk) ~= "function" then
								S.Hooks.Installed.Namecall = _F
								return _F
							end
							if S.Hooks.NamecallMode == "hookmetamethod" then
								local bl = _rg(a7, "hookmetamethod")
								if type(bl) == "function" then
									_pc(bl, game, "__namecall", bk)
								end
							elseif S.Hooks.NamecallMode == "getrawmetatable" then
								local mt = S.Hooks.Originals.GameMeta
								local bl = _rg(a7, "setreadonly")
								if type(mt) == "table" and type(bl) == "function" then
									_pc(function()
										bl(mt, _F)
										mt.__namecall = bk
										bl(mt, _T)
									end)
								end
							end
							S.Hooks.Installed.Namecall = _F
							S.Hooks.Originals.Namecall = nil
							S.Hooks.Originals.GameMeta = nil
							return _T
						end
						function a9.InstallFunctionHook(bk, bl, bm)
							if type(bk) ~= "string" or type(bl) ~= "function" or type(bm) ~= "function" then
								return _F
							end
							if S.Hooks.FunctionOriginals[bk] then
								return _T
							end
							local bn = _rg(a7, "hookfunction")
							if type(bn) ~= "function" then
								return _F
							end
							local bo = _rg(a7, "newcclosure") or function(f)
								return f
							end
							local bp = nil
							local bq = bo(function(...)
								return bm(bp, ...)
							end)
							local br, bs = _pc(bn, bl, bq)
							if br and type(bs) == "function" then
								bp = bs
								S.Hooks.FunctionOriginals[bk] = { target = bl, original = bs }
								return _T
							end
							return _F
						end
						function a9.RestoreFunctionHook(bk)
							local bl = S.Hooks.FunctionOriginals[bk]
							if not bl then
								return _F
							end
							local bm = _rg(a7, "hookfunction")
							if
								type(bm) == "function"
								and type(bl.target) == "function"
								and type(bl.original) == "function"
							then
								_pc(bm, bl.target, bl.original)
							end
							S.Hooks.FunctionOriginals[bk] = nil
							return _T
						end
						local function bk()
							if not a6 or S.Hooks.FunctionOriginals.LocalKick then
								return S.Hooks.FunctionOriginals.LocalKick ~= nil
							end
							local bl = a6.Kick
							if type(bl) ~= "function" then
								return _F
							end
							local bm = _rg(a7, "checkcaller") or function()
								return _F
							end
							return a9.InstallFunctionHook("LocalKick", bl, function(bn, self, ...)
								if (aR.HVAntiKick ~= _F) and not bm() and self == a6 then
									S.Hooks.KickBlockCount = (S.Hooks.KickBlockCount or 0) + 1
									bc.notifyGame("Blocked a kick", 3, "Warning")
									return nil
								end
								return bn(self, ...)
							end)
						end
						local function bl()
							if S.Hooks.Installed.Require then
								return _T
							end
							local bm = _rg(_G, "require") or require
							if type(bm) ~= "function" then
								return _F
							end
							local bn = _rg(a7, "hookfunction")
							if type(bn) ~= "function" then
								return _F
							end
							local bo = _rg(a7, "checkcaller") or function()
								return _F
							end
							local ok = a9.InstallFunctionHook("GlobalRequire", bm, function(bp, bq, ...)
								if bo() and type(bq) == "string" and S.Remotes.Modules[bq] then
									return ba.RequireVirtualModule(bq, bp)
								end
								return bp(bq, ...)
							end)
							if ok then
								S.Hooks.Installed.Require = _T
							end
							return ok
						end
						function a9.InspectSignalConnections(bm)
							local bn = _rg(a7, "getconnections")
							if type(bn) ~= "function" or bm == nil then
								return 0, {}
							end
							local ok, bo = _pc(bn, bm)
							if not ok or type(bo) ~= "table" then
								return 0, {}
							end
							return #bo, bo
						end
						function a9.DisableSignalConnections(bm, bn)
							local bo, bp = a9.InspectSignalConnections(bm)
							if bo == 0 then
								return 0
							end
							local bq = S.Hooks.DisabledConnections[bn] or {}
							local br = 0
							for _, bs in _ip(bp) do
								if bs and type(bs.Disable) == "function" then
									local bt = _rg(bs, "Enabled")
									if bt ~= _F then
										local bu = _pc(bs.Disable, bs)
										if bu then
											_tin(bq, bs)
											br += 1
										end
									end
								end
							end
							S.Hooks.DisabledConnections[bn] = bq
							return br
						end
						function a9.RestoreSignalConnections(bm)
							if bm == nil then
								for bn in _pr(S.Hooks.DisabledConnections) do
									a9.RestoreSignalConnections(bn)
								end
								return _T
							end
							local bn = S.Hooks.DisabledConnections[bm]
							if type(bn) ~= "table" then
								return _F
							end
							for _, bo in _ip(bn) do
								if bo and type(bo.Enable) == "function" then
									_pc(bo.Enable, bo)
								end
							end
							S.Hooks.DisabledConnections[bm] = nil
							return _T
						end
						function a9.ScanGCForHussValleySystems()
							local bm = S.Hooks.GCHandles
							local bn = _rg(a7, "getgc")
							local bo = _rg(a7, "filtergc")
							local bp =
								{ MovementProfiles = 0, DashTables = 0, TackleTables = 0, RescueTables = 0, ArmoryTables = 0 }
							local function bq(br)
								if type(br) ~= "table" then
									return
								end
								if
									_rg(br, "Runner") ~= nil
									and _rg(br, "Catcher") ~= nil
									and type(_rg(br, "Runner")) == "table"
								then
									bm.MovementProfiles = br
									bp.MovementProfiles += 1
								end
								if _rg(br, "DashCooldownUntil") ~= nil or _rg(br, "DashCount") ~= nil then
									bm.DashTable = br
									bp.DashTables += 1
								end
								if _rg(br, "TackleReach") ~= nil or _rg(br, "TacklePrediction") ~= nil then
									bm.TackleTable = br
									bp.TackleTables += 1
								end
								if _rg(br, "RescueConfig") ~= nil or _rg(br, "RescueAvailable") ~= nil then
									bm.RescueTable = br
									bp.RescueTables += 1
								end
								if
									_rg(br, "ArmoryEvent") ~= nil
									or (_rg(br, "abilities") ~= nil and _rg(br, "equipped") ~= nil)
								then
									bm.ArmoryTable = br
									bp.ArmoryTables += 1
								end
							end
							if type(bo) == "function" then
								local br, bs = _pc(bo, "table", { Keys = { "Runner", "Catcher" } })
								if br and type(bs) == "table" then
									for _, t in _ip(bs) do
										bq(t)
									end
								end
							end
							if type(bn) == "function" then
								local br, bs = _pc(bn, _T)
								if br and type(bs) == "table" then
									local bt = 0
									for _, bu in _ip(bs) do
										if type(bu) == "table" then
											bq(bu)
										end
										bt += 1
										if bt >= 12000 then
											break
										end
									end
								end
							end
							S.Hooks.LastGCScanAt = bc.nowTime()
							S.Hooks.LastGCScanCounts = bp
							return bp
						end
						function a9.GetMovementProfileSpeed(bm)
							local bn = bm or (aN.getPlayerRole and aN.getPlayerRole(a6)) or "Runner"
							if S.Runner.ProfileCache and S.Runner.ProfileRole == bn then
								return _tn(S.Runner.ProfileCache.MaxSpeed) or 16
							end
							local bo = S.Hooks.GCHandles.MovementProfiles
							if type(bo) == "table" then
								local bp = bo[bn]
								if type(bp) == "table" then
									S.Runner.ProfileCache = bp
									S.Runner.ProfileRole = bn
									return _tn(bp.MaxSpeed) or 16
								end
							end
							local bp = a0
								and (a0:FindFirstChild("MovementProfiles", _T) or a0:FindFirstChild("Modules"))
							if bp and bp:IsA("Folder") then
								bp = bp:FindFirstChild("MovementProfiles", _T)
							end
							if bp and bp:IsA("ModuleScript") then
								local bq, br = _pc(require, bp)
								if bq and type(br) == "table" then
									S.Hooks.GCHandles.MovementProfiles = br
									local bs = br[bn]
									if type(bs) == "table" then
										S.Runner.ProfileCache = bs
										S.Runner.ProfileRole = bn
										return _tn(bs.MaxSpeed) or 16
									end
								end
							end
							local bq = a6 and _tn(a6:GetAttribute("MovementSpeed"))
							return bq or 16
						end
						function a9.InstallChattedHook()
							aY("ExtChatted")
							if not a6 then
								return _F
							end
							local bm, bn = _pc(function()
								return a6.Chatted
							end)
							if not bm or not bn then
								return _F
							end
							local bo = bn:Connect(function(bp)
								aW("HooksExt.Chatted", function()
									if type(bp) ~= "string" or bp:sub(1, 3) ~= "/zh" then
										return
									end
									local bq = bp:sub(5):lower():gsub("^%s+", ""):gsub("%s+$", "")
									if bq == "status" then
										bc.notifyGame(
											_sf(
												"Role=%s | Runner=%s | Goal=%s | KicksBlocked=%d",
												_ts(aN.getPlayerRole and aN.getPlayerRole(a6) or "Lobby"),
												_ts(aR.RunnerStatus),
												_ts(aR.GoalMode),
												_tn(S.Hooks.KickBlockCount) or 0
											),
											4,
											"Info"
										)
									elseif bq == "reset" then
										a_.ResetRunner()
										bc.notifyGame("Runner route & corridor reset", 2.5, "Info")
									elseif bq == "rejoin" then
										ba.RejoinSameSpot()
									elseif bq == "gc" then
										local br = a9.ScanGCForHussValleySystems()
										bc.notifyGame(
											_sf(
												"GC Scan: Profiles=%d Dash=%d Tackle=%d Rescue=%d",
												br.MovementProfiles,
												br.DashTables,
												br.TackleTables,
												br.RescueTables
											),
											3.5,
											"Info"
										)
									end
								end)
							end)
							aS.ExtChatted = bo
							bf:Give(bo, "chatted")
							return _T
						end
						function a9.InstallGuiServiceAndLogGuards()
							aY("ExtGuiMenuOpened")
							aY("ExtGuiErrorMsg")
							aY("ExtLogMessageOut")
							local bm = bc.GuiService
							if bm then
								_pc(function()
									if bm.MenuOpened then
										local bn = bm.MenuOpened:Connect(function()
											S.Framework.PauseAutoMove = _T
										end)
										aS.ExtGuiMenuOpened = bn
										bf:Give(bn, "guiMenuOpened")
									end
									if bm.MenuClosed then
										local bn = bm.MenuClosed:Connect(function()
											S.Framework.PauseAutoMove = _F
										end)
										aS.ExtGuiMenuClosed = bn
										bf:Give(bn, "guiMenuClosed")
									end
									if bm.ErrorMessageChanged then
										local bn = bm.ErrorMessageChanged:Connect(function(bo)
											if type(bo) == "string" and bo ~= "" then
												S.Hooks.LastGuiError = bo
											end
										end)
										aS.ExtGuiErrorMsg = bn
										bf:Give(bn, "guiErrMsg")
									end
								end)
							end
							local bn = bc.LogService
							if bn and bn.MessageOut then
								local bo, bp = _pc(function()
									return bn.MessageOut:Connect(function(bq, br)
										if br == Enum.MessageType.MessageError and type(bq) == "string" then
											if #S.Hooks.RecentErrors >= 20 then
												_trm(S.Hooks.RecentErrors, 1)
											end
											_tin(S.Hooks.RecentErrors, { time = bc.nowTime(), msg = bq:sub(1, 220) })
										end
									end)
								end)
								if bo and bp then
									aS.ExtLogMessageOut = bp
									bf:Give(bp, "logOut")
								end
							end
							return _T
						end
						function a9.InstallNamecallHook()
							return bi()
						end
						function a9.RestoreNamecallHook()
							return bj()
						end
						function a9.InstallAllHooks()
							bh()
							bi()
							bk()
							bl()
							a9.InstallChattedHook()
							a9.InstallGuiServiceAndLogGuards()
							a8.BindClientListeners()
							a9.ScanGCForHussValleySystems()
							return _T
						end
						function a9.RestoreAllHooks()
							bj()
							for bm in _pr(S.Hooks.FunctionOriginals) do
								a9.RestoreFunctionHook(bm)
							end
							S.Hooks.Installed.Require = _F
							a9.RestoreSignalConnections(nil)
							aY("ExtChatted")
							aY("ExtGuiMenuOpened")
							aY("ExtGuiMenuClosed")
							aY("ExtGuiErrorMsg")
							aY("ExtLogMessageOut")
							return _T
						end
						function a9.GetDiagnostics()
							return {
								executor = S.Framework.ExecutorLabel,
								namecallInstalled = S.Hooks.Installed.Namecall == _T,
								namecallMode = S.Hooks.NamecallMode or "none",
								requireInstalled = S.Hooks.Installed.Require == _T,
								kicksBlocked = _tn(S.Hooks.KickBlockCount) or 0,
								trafficCount = #S.Hooks.TrafficLog,
								errorCount = #S.Hooks.RecentErrors,
								gcCounts = S.Hooks.LastGCScanCounts or {},
							}
						end
					end
					do
						local bh = S.Runner
						bh.corridorEnabled = bh.corridorEnabled ~= _F
						bh.corridorActive = bh.corridorActive == _T
						bh.corridorGoal = bh.corridorGoal or _V3.zero
						bh.corridorCenter = bh.corridorCenter or _V3.zero
						bh.corridorAxis = bh.corridorAxis or _V3.zero
						bh.corridorGapWidth = _tn(bh.corridorGapWidth) or 0
						bh.corridorStartedAt = _tn(bh.corridorStartedAt) or -math.huge
						bh.corridorLockTime = _tn(bh.corridorLockTime) or 1.35
						bh.corridorMinWidth = _tn(bh.corridorMinWidth) or 10.5
						bh.corridorCenterRange = _tn(bh.corridorCenterRange) or 36
						bh.corridorApproachDistance = _tn(bh.corridorApproachDistance) or 28
						bh.corridorPassDistance = _tn(bh.corridorPassDistance) or 8
						bh.sideGapEnabled = bh.sideGapEnabled ~= _F
						bh.sideGapAngles = bh.sideGapAngles or { -35, 35, -60, 60, -85, 85 }
						bh.sideGapCommitTime = _tn(bh.sideGapCommitTime) or 0.45
						bh.sideGapForwardBias = _tn(bh.sideGapForwardBias) or 0.55
						bh.sideGapMinClearance = _tn(bh.sideGapMinClearance) or 9.0
						bh.sideGapDirection = bh.sideGapDirection or _V3.zero
						bh.sideGapUntil = _tn(bh.sideGapUntil) or -math.huge
						bh.sideGapReason = bh.sideGapReason or "None"
						bh.edgeGuardEnabled = bh.edgeGuardEnabled ~= _F
						bh.edgeLookAhead = _tn(bh.edgeLookAhead) or 5.2
						bh.edgeSecondLookAhead = _tn(bh.edgeSecondLookAhead) or 9.0
						bh.edgeRayHeight = _tn(bh.edgeRayHeight) or 2.2
						bh.edgeRayDepth = _tn(bh.edgeRayDepth) or 14.0
						bh.edgeRecoveryDirection = bh.edgeRecoveryDirection or _V3.zero
						bh.edgeRecoveryUntil = _tn(bh.edgeRecoveryUntil) or -math.huge
						bh.edgeRecoveryAt = _tn(bh.edgeRecoveryAt) or -math.huge
						bh.edgeRisk = _F
						bh.safezoneDepthRatio = _tn(bh.safezoneDepthRatio) or 0.55
						bh.safezoneEdgeMargin = _tn(bh.safezoneEdgeMargin) or 2.5
						bh.safezoneValidationRatio = _tn(bh.safezoneValidationRatio) or 0.85
						bh.safeCheckAt = _tn(bh.safeCheckAt) or -math.huge
						bh.safeCheckA = _F
						bh.safeCheckB = _F
						bh.safeCheckPosition = nil
						bh.dashClosingSpeed = _tn(bh.dashClosingSpeed) or 8.5
						bh.dashLastCount = _tn(bh.dashLastCount) or 0
						bh.jukeCooldown = _tn(bh.jukeCooldown) or 1.4
						bh.lastJukeAt = _tn(bh.lastJukeAt) or -math.huge
						bh.jukeUntil = _tn(bh.jukeUntil) or -math.huge
						bh.jukeDirection = bh.jukeDirection or _V3.zero
						bh.diveCooldown = _tn(bh.diveCooldown) or 2.0
						bh.lastDiveAt = _tn(bh.lastDiveAt) or -math.huge
						bh.staminaMinThreshold = _tn(bh.staminaMinThreshold) or 22
						bh.stuck = _F
						bh.lastMove = bc.nowTime()
						bh.lastMovePosition = nil
						bh.routeActive = _F
						bh.routeComplete = _F
						bh.routeCompleteAt = -math.huge
						bh.routeCompletePosition = nil
						bh.runnerPlanAt = -math.huge
						bh.runnerPlanDirection = _V3.zero
						bh.runnerPlanGoal = nil
						bh.runnerTick = 0
						if aR.HVCorridorNav == nil then
							aR.HVCorridorNav = _T
						end
						if aR.HVSideGapAvoid == nil then
							aR.HVSideGapAvoid = _T
						end
						if aR.HVEdgeGuard == nil then
							aR.HVEdgeGuard = _T
						end
						if aR.HVAutoJuke == nil then
							aR.HVAutoJuke = _F
						end
						if aR.HVAutoDive == nil then
							aR.HVAutoDive = _F
						end
						if aR.HVStaminaPreserve == nil then
							aR.HVStaminaPreserve = _F
						end
						if aR.HVJukeDistance == nil then
							aR.HVJukeDistance = 14
						end
						if aR.HVAntiKick == nil then
							aR.HVAntiKick = _T
						end
						if aR.HVRemoteSpy == nil then
							aR.HVRemoteSpy = _F
						end
						local function bi(v)
							if _tf(v) ~= "Vector3" then
								return _V3.zero
							end
							return _vn(v.X, 0, v.Z)
						end
						function a_.RotateFlatDir(bj, bk)
							local bl = bi(bj)
							if bl.Magnitude < 0.001 then
								return _V3.zero
							end
							local bm = _mr(_tn(bk) or 0)
							local bn = math.cos(bm)
							local bo = math.sin(bm)
							return _vn(bl.X * bn - bl.Z * bo, 0, bl.X * bo + bl.Z * bn).Unit
						end
						function a_.IsEnemyCatcher(bj)
							if _tf(bj) ~= "Instance" or not bj.Parent then
								return _F
							end
							local p = nil
							if bj:IsA("Player") then
								p = bj
							elseif aZ then
								p = aZ:GetPlayerFromCharacter(bj)
							end
							if not p or p == a6 or not p.Parent then
								return _F
							end
							if type(aN.isCatcherPlayer) == "function" then
								return aN.isCatcherPlayer(p)
							end
							local bk = p:GetAttribute("GameRole") or (p.Team and p.Team.Name)
							return bk == "Catcher" or bk == "Catchers"
						end
						function a_.SampleCatcherVelocity(bj, bk)
							local bl = bc.getRootSafe(bj)
							if not bl then
								return _V3.zero
							end
							local bm = bl.AssemblyLinearVelocity
							aR.CatcherVelocity = aR.CatcherVelocity or {}
							aR.CatcherVelocity[bj] = { velocity = bm, time = bk or bc.nowTime() }
							return bm
						end
						function a_.HasLineOfSight(bj, bk)
							if _tf(bj) ~= "Instance" or _tf(bk) ~= "Instance" then
								return _F
							end
							local bl = ba.ResolveInstancePosition(bj)
							local bm = ba.ResolveInstancePosition(bk)
							if not bl or not bm then
								return _F
							end
							local bn = _RP.new()
							bn.FilterType = Enum.RaycastFilterType.Exclude
							bn.FilterDescendantsInstances = { bj.Parent or bj, bk.Parent or bk }
							bn.RespectCanCollide = _T
							bn.IgnoreWater = _T
							local bo = workspace:Raycast(bl, bm - bl, bn)
							return bo == nil
						end
						function a_.IsGemPart(bj)
							if _tf(bj) ~= "Instance" or not bj.Parent or not bj:IsA("BasePart") then
								return _F
							end
							local bk = bj.Name:lower()
							return bk:sub(1, 4) == "gem_" or bk == "gem" or bk == "vgem" or bk:find("gem", 1, _T) ~= nil
						end
						function a_.MarkGemCollectedIfClose(bj, bk)
							local bl = aR.GemTarget
							if not bl or not bl.Parent then
								return _F
							end
							local bm = _tn(aR.GemCollectDistance) or 5.5
							if (bl.Position - bj).Magnitude <= bm then
								aR.GemIgnored = aR.GemIgnored or {}
								aR.GemIgnored[bl] = bk + 0.7
								aR.GemTarget = nil
								a8.CollectGem(bl)
								return _T
							end
							return _F
						end
						function a_.FindBestGem(bj, bk)
							if not bj then
								return nil, nil
							end
							if
								bk - (_tn(aR.GemScanAt) or 0) < (_tn(aR.GemScanInterval) or 0.25)
								and aR.GemTarget
								and aR.GemTarget.Parent
							then
								return aR.GemTarget, aR.GemTarget.Position
							end
							aR.GemScanAt = bk
							if type(aN.findBestGem) == "function" then
								return aN.findBestGem(bj, bk)
							end
							local bl = workspace:FindFirstChild("Field", _T) or workspace
							local bm, bn = nil, nil
							local bo = _tn(aR.GemMaxDistance) or 260
							for _, bp in _ip(bl:GetDescendants()) do
								if a_.IsGemPart(bp) then
									local bq = aR.GemIgnored and aR.GemIgnored[bp]
									if not bq or bk >= bq then
										local br = (bp.Position - bj).Magnitude
										if br < bo then
											bo = br
											bm = bp
											bn = bp.Position
										end
									end
								end
							end
							return bm, bn
						end
						function a_.IsRescueEligible(bj)
							if _tf(bj) ~= "Instance" or bj == a6 or not bj.Parent then
								return _F
							end
							local bk = bc.getCharacterSafe(bj)
							if not bk then
								return _F
							end
							local bl = bk:FindFirstChild("HumanoidRootPart")
							if not bl then
								return _F
							end
							if bk:GetAttribute("RescueAvailable") ~= _T then
								return _F
							end
							if bk:GetAttribute("Ragdolled") ~= _T then
								return _F
							end
							local bm = bk:GetAttribute("RescuePlayerId") or bk:GetAttribute("RescuerUserId")
							if bm ~= nil and a6 and bm ~= a6.UserId then
								return _F
							end
							return _T
						end
						function a_.FindReviveTarget(bj)
							if not bj then
								return nil, nil
							end
							local bk, bl = nil, nil
							local bm = _tn(aR.ReviveMaxDistance) or 120
							for _, p in _ip(aZ:GetPlayers()) do
								if a_.IsRescueEligible(p) then
									local bn = bc.getRootSafe(p)
									if bn then
										local bo = (bn.Position - bj).Magnitude
										if bo <= bm then
											bm = bo
											bk = p
											bl = bn.Position
										end
									end
								end
							end
							return bk, bl
						end
						local function bj(bk, bl)
							if _tf(bk) ~= "Instance" or not bk.Parent then
								return nil
							end
							if bk:IsA("BasePart") then
								return { name = bl, inst = bk, center = bk.Position, cframe = bk.CFrame, halfSize = bk.Size
									* 0.5 }
							elseif bk:IsA("Model") then
								local bm, cf, bn = _pc(bk.GetBoundingBox, bk)
								if bm and _tf(cf) == "CFrame" and _tf(bn) == "Vector3" then
									return { name = bl, inst = bk, center = cf.Position, cframe = cf, halfSize = bn
										* 0.5 }
								end
								local bo = bk.PrimaryPart or bk:FindFirstChildWhichIsA("BasePart", _T)
								if bo then
									return { name = bl, inst = bo, center = bo.Position, cframe = bo.CFrame, halfSize = bo.Size
										* 0.5 }
								end
							elseif bk:IsA("Attachment") then
								return {
									name = bl,
									inst = bk,
									center = bk.WorldPosition,
									cframe = bk.WorldCFrame,
									halfSize = _vn(8, 6, 8),
								}
							end
							return nil
						end
						function a_.IsInsideZone(bk, bl)
							if not bk or not bl then
								return _F
							end
							local bm
							if bl.cframe then
								bm = bl.cframe:PointToObjectSpace(bk)
							else
								bm = bk - bl.center
							end
							local bn = bl.halfSize or _vn(8, 6, 8)
							local bo = _mx(bh.safezoneEdgeMargin, 0)
							local bp = _mc(bh.safezoneValidationRatio, 0.3, 1.0)
							local bq = _mx((bn.X - bo) * bp, 2)
							local br = _mx((bn.Z - bo) * bp, 2)
							return _ma(bm.X) <= bq and _ma(bm.Z) <= br
						end
						function a_.GetSafeZoneDescriptors()
							local bk = type(aN.findActiveField) == "function" and aN.findActiveField()
								or workspace:FindFirstChild("Field", _T)
							local bl = bk or workspace
							local bm = bl:FindFirstChild("SafezoneASide", _T)
								or bl:FindFirstChild("SafeZoneASide", _T)
								or workspace:FindFirstChild("SafezoneASide", _T)
							local bn = bl:FindFirstChild("SafeZoneBSide", _T)
								or bl:FindFirstChild("SafezoneBSide", _T)
								or workspace:FindFirstChild("SafeZoneBSide", _T)
							local bo = bj(bm, "A")
							local bp = bj(bn, "B")
							if not bo and not bp then
								local fb = bl:FindFirstChild("SafeZone", _T) or workspace:FindFirstChild("SafeZone", _T)
								local bq = bj(fb, "A")
								if bq then
									bo = bq
								end
							end
							return { a = bo, b = bp }
						end
						function a_.GetFieldCenter(bk)
							local z = bk or a_.GetSafeZoneDescriptors()
							if z.a and z.b then
								return (z.a.center + z.b.center) * 0.5
							elseif z.a then
								return z.a.center
							elseif z.b then
								return z.b.center
							end
							return nil
						end
						function a_.PickZoneForEscape(bk, bl, bm)
							local bn = a_.IsInsideZone(bk, bl)
							local bo = a_.IsInsideZone(bk, bm)
							if bn and not bo then
								return bm or bl
							elseif bo and not bn then
								return bl or bm
							end
							if bl and bm then
								if (bk - bl.center).Magnitude <= (bk - bm.center).Magnitude then
									return bl
								end
								return bm
							end
							return bl or bm
						end
						function a_.ValidateSafeZones(bk, bl)
							local bm = a_.GetSafeZoneDescriptors()
							bh.safeCheckAt = bl or bc.nowTime()
							bh.safeCheckPosition = bk
							bh.safeCheckA = bk and bm.a and a_.IsInsideZone(bk, bm.a) or _F
							bh.safeCheckB = bk and bm.b and a_.IsInsideZone(bk, bm.b) or _F
							return bm
						end
						function a_.CollectThreats(bk, bl)
							local bm = {}
							if not bk then
								aR.ActiveThreats = bm
								bh.threats = bm
								return bm
							end
							local bn = _tn(aR.HVThreatPred) or 0.45
							local bo = _tn(aR.EmergencyThreatDist) or 26
							local bp = _tn(aR.HVTackleRange) or 12
							for _, bq in _ip(aZ:GetPlayers()) do
								if a_.IsEnemyCatcher(bq) then
									local br = bc.getRootSafe(bq)
									if br then
										local bs = a_.SampleCatcherVelocity(bq, bl)
										local bt = br.Position + bs * bn
										local bu = bk - br.Position
										local bw = bu.Magnitude
										local bx = (bk - bt).Magnitude
										local by = bw > 0.01 and bu.Unit or _V3.zero
										local bz = bs:Dot(by)
										local bA = _mx(bz, bs.Magnitude, 1)
										local bB = bx / bA
										local bC = bq:GetAttribute("TackleActive") == _T or bw <= bp
										_tin(
											bm,
											{
												player = bq,
												root = br,
												position = br.Position,
												predicted = bt,
												velocity = bs,
												distance = bw,
												closingSpeed = bz,
												timeToDanger = bB,
												collisionRisk = bx < bo,
												interceptGap = bx,
												tackle = bC,
											}
										)
									end
								end
							end
							table.sort(bm, function(a, b)
								if a.collisionRisk ~= b.collisionRisk then
									return a.collisionRisk
								end
								if _ma(a.timeToDanger - b.timeToDanger) > 0.05 then
									return a.timeToDanger < b.timeToDanger
								end
								if a.tackle ~= b.tackle then
									return a.tackle
								end
								if _ma(a.interceptGap - b.interceptGap) > 0.25 then
									return a.interceptGap < b.interceptGap
								end
								return a.distance < b.distance
							end)
							aR.ActiveThreats = bm
							bh.threats = bm
							bh.threatAt = bl
							return bm
						end
						function a_.ProbeGroundRay(bk, bl, bm, bn)
							if not bk or bl.Magnitude < 0.05 then
								return _T
							end
							local bo = _RP.new()
							bo.FilterType = Enum.RaycastFilterType.Exclude
							bo.FilterDescendantsInstances = bm and { bm } or {}
							bo.IgnoreWater = _T
							local bp = bk + bl.Unit * bn + _vn(0, bh.edgeRayHeight, 0)
							local bq = workspace:Raycast(bp, _vn(0, -bh.edgeRayDepth, 0), bo)
							return bq ~= nil
						end
						function a_.CheckEdgeRisk(bk, bl, bm)
							local bn = bi(bl)
							if bn.Magnitude < 0.05 then
								bh.edgeRisk = _F
								return _F
							end
							local bo = bn.Unit
							bh.edgeCheckAt = bc.nowTime()
							bh.edgeCheckPosition = bk
							bh.edgeCheckDirection = bo
							local bp = a_.ProbeGroundRay(bk, bo, bm, bh.edgeLookAhead)
							if not bp then
								bh.edgeRisk = _T
								return _T
							end
							local bq = a_.ProbeGroundRay(bk, bo, bm, bh.edgeSecondLookAhead)
							bh.edgeRisk = not bq
							return bh.edgeRisk
						end
						function a_.SteerAwayFromEdge(bk, bl, bm, bn)
							if not aX("HVEdgeGuard", _T) then
								return bl
							end
							if bn < bh.edgeRecoveryUntil and bh.edgeRecoveryDirection.Magnitude > 0.05 then
								if not a_.CheckEdgeRisk(bk, bh.edgeRecoveryDirection, bm) then
									return bh.edgeRecoveryDirection
								end
							end
							if not a_.CheckEdgeRisk(bk, bl, bm) then
								return bl
							end
							local bo = { -30, 30, -60, 60, -90, 90, -120, 120, 180 }
							for _, bp in _ip(bo) do
								local bq = a_.RotateFlatDir(bl, bp)
								if bq.Magnitude > 0.05 and not a_.CheckEdgeRisk(bk, bq, bm) then
									bh.edgeRecoveryAt = bn
									bh.edgeRecoveryDirection = bq
									bh.edgeRecoveryUntil = bn + 0.35
									return bq
								end
							end
							return bl
						end
						function a_.ResetCorridor()
							bh.corridorActive = _F
							bh.corridorGoal = _V3.zero
							bh.corridorCenter = _V3.zero
							bh.corridorAxis = _V3.zero
							bh.corridorGapWidth = 0
							bh.corridorStartedAt = -math.huge
						end
						function a_.EvaluateCorridor(bk, bl, bm, bn)
							if not aX("HVCorridorNav", _T) or not bk or not bl or #bm < 2 then
								if bh.corridorActive and (bn - bh.corridorStartedAt) > bh.corridorLockTime then
									a_.ResetCorridor()
								end
								return nil
							end
							local bo = bi(bl - bk)
							if bo.Magnitude < bh.corridorPassDistance then
								a_.ResetCorridor()
								return nil
							end
							local t1, t2 = bm[1], bm[2]
							if not t1 or not t2 then
								return nil
							end
							local d1 = (t1.predicted - bk).Magnitude
							local d2 = (t2.predicted - bk).Magnitude
							if d1 > bh.corridorCenterRange or d2 > bh.corridorCenterRange then
								return nil
							end
							local bp = bi(t1.predicted - t2.predicted).Magnitude
							if bp >= bh.corridorMinWidth then
								local bq = (t1.predicted + t2.predicted) * 0.5
								local br = bo.Unit
								local bs = _vn(bq.X, bk.Y, bq.Z) + br * bh.corridorApproachDistance * 0.35
								bh.corridorActive = _T
								bh.corridorCenter = bq
								bh.corridorAxis = br
								bh.corridorGapWidth = bp
								bh.corridorGoal = bs
								bh.corridorStartedAt = bn
								return bi(bs - bk).Unit
							end
							return nil
						end
						function a_.EvaluateSideGap(bk, bl, bm, bn, bo)
							if not aX("HVSideGapAvoid", _T) or bl.Magnitude < 0.05 or #bm == 0 then
								return bl
							end
							local bp = bm[1]
							if not bp or bp.distance > (_tn(aR.EmergencyThreatDist) or 26) then
								return bl
							end
							if bo < bh.sideGapUntil and bh.sideGapDirection.Magnitude > 0.05 then
								if not a_.CheckEdgeRisk(bk, bh.sideGapDirection, bn) then
									return bh.sideGapDirection
								end
							end
							local bq = bl
							local br = -math.huge
							local bs = "Forward"
							for _, bt in _ip(bh.sideGapAngles) do
								local bu = a_.RotateFlatDir(bl, bt)
								if bu.Magnitude > 0.05 and not a_.CheckEdgeRisk(bk, bu, bn) then
									local bw = bk + bu * bh.sideGapMinClearance
									local bx = math.huge
									for _, th in _ip(bm) do
										local td = bi(bw - th.predicted).Magnitude
										if td < bx then
											bx = td
										end
									end
									local by = bu:Dot(bl.Unit)
									local bz = bx + (by * bh.sideGapForwardBias * 10)
									if bx >= bh.sideGapMinClearance and bz > br then
										br = bz
										bq = bu
										bs = _sf("Gap%+d", bt)
									end
								end
							end
							if bq ~= bl then
								bh.sideGapDirection = bq
								bh.sideGapUntil = bo + bh.sideGapCommitTime
								bh.sideGapReason = bs
							else
								bh.sideGapReason = "Clear"
							end
							return bq
						end
						function a_.UpdateStuckDetector(bk, bl)
							if not bl then
								return _F
							end
							if bh.lastMovePosition then
								if (bl - bh.lastMovePosition).Magnitude >= 0.5 then
									bh.lastMovePosition = bl
									bh.lastMove = bk
									bh.stuck = _F
									return _F
								end
								if bk - bh.lastMove > 1.75 then
									bh.stuck = _T
									bh.lastMove = bk
									bh.lastMovePosition = bl
									return _T
								end
								return bh.stuck
							end
							bh.lastMovePosition = bl
							bh.lastMove = bk
							bh.stuck = _F
							return _F
						end
						function a_.StepRunnerSpeedAndStamina(bk, bl, bm)
							if not bk or not bl then
								return
							end
							if bl:GetAttribute("MovementLocked") == _T or bl:GetAttribute("Ragdolled") == _T then
								return
							end
							local bn = _tn(bl:GetAttribute("Stamina")) or _tn(a6 and a6:GetAttribute("Stamina"))
							local bo = aX("HVStaminaPreserve", _F)
							if aR.HVRunnerSpeed then
								local bp = a9.GetMovementProfileSpeed("Runner")
								local bq = _mc(_tn(aR.HVRunnerSpeedMult) or 1.0, 1.0, 2.0)
								if bo and bn and bn < bh.staminaMinThreshold and (not bm or bm.distance > 28) then
									bq = 1.0
								end
								local br = _mx(bp, 1) * bq
								if _ma(bk.WalkSpeed - br) > 0.1 then
									bk.WalkSpeed = br
								end
							end
						end
						function a_.StepAutoDash(bk, bl, bm, bn)
							if not aR.HVAutoDash or not bl then
								return _F
							end
							local bo = _tn(bm:GetAttribute("DashCooldownUntil")) or 0
							if bo > bn then
								return _F
							end
							local bp = bl.closingSpeed or 0
							local bq = (bp >= bh.dashClosingSpeed) and 22 or 16
							if
								bl.distance <= bq
								and (bn - (_tn(aR.DashLastRequestAt) or -math.huge)) >= (_tn(aR.DashCooldown) or 1.6)
							then
								aR.DashLastRequestAt = bn
								local ok = a8.RequestDash("Evade")
								if ok then
									bh.dashLastCount += 1
								end
								return ok
							end
							return _F
						end
						function a_.StepAutoJuke(bk, bl, bm, bn, bo)
							if not aX("HVAutoJuke", _F) or not bm then
								return bl
							end
							if bo < bh.jukeUntil and bh.jukeDirection.Magnitude > 0.05 then
								if not a_.CheckEdgeRisk(bk, bh.jukeDirection, bn) then
									return bh.jukeDirection
								end
							end
							local bp = _tn(aX("HVJukeDistance", aR.HVJukeDistance or 14)) or 14
							if bm.interceptGap <= bp and (bo - bh.lastJukeAt) >= bh.jukeCooldown then
								local bq = bi(bk - bm.predicted)
								local br = a_.RotateFlatDir(bq, 72)
								local bs = a_.RotateFlatDir(bq, -72)
								local bt = br
								if a_.CheckEdgeRisk(bk, br, bn) and not a_.CheckEdgeRisk(bk, bs, bn) then
									bt = bs
								elseif
									bl.Magnitude > 0.05
									and bs:Dot(bl.Unit) > br:Dot(bl.Unit)
									and not a_.CheckEdgeRisk(bk, bs, bn)
								then
									bt = bs
								end
								if bt.Magnitude > 0.05 then
									bh.lastJukeAt = bo
									bh.jukeDirection = bt
									bh.jukeUntil = bo + 0.35
									return bt
								end
							end
							return bl
						end
						function a_.StepAutoDive(bk, bl, bm, bn, bo)
							if not aX("HVAutoDive", _F) or not bm or not bl then
								return _F
							end
							if (bo - bh.lastDiveAt) < bh.diveCooldown then
								return _F
							end
							local bp = bm.tackle and bm.distance <= (_tn(aR.HVTackleRange) or 12) + 2
							if not bp then
								return _F
							end
							local bq = _F
							if bn and bn.a and (bn.a.center - bk).Magnitude <= 14 then
								bq = _T
							elseif bn and bn.b and (bn.b.center - bk).Magnitude <= 14 then
								bq = _T
							end
							if bq or bm.distance <= 8.5 then
								bh.lastDiveAt = bo
								return a8.RequestDiveOrJump(bi(bk - bm.position))
							end
							return _F
						end
						function a_.ResetRunner()
							aR.CurrentGoalPos = nil
							aR.GoalMode = "None"
							aR.AssistMode = "None"
							aR.SmoothMoveDir = _V3.zero
							aR.GemTarget = nil
							if aR.ReviveTarget and aR.ReviveStarted then
								a8.RequestRescueCancel(aR.ReviveTarget)
							end
							aR.ReviveTarget = nil
							aR.ReviveStarted = _F
							aR.ReviveStartAt = 0
							aR.RouteTargetSide = (aR.RouteTargetSide == "A") and "B" or "A"
							if type(aR.GemIgnored) == "table" then
								table.clear(aR.GemIgnored)
							end
							bh.sideGapDirection = _V3.zero
							bh.sideGapUntil = -math.huge
							bh.sideGapReason = "Reset"
							bh.edgeRecoveryDirection = _V3.zero
							bh.edgeRecoveryUntil = -math.huge
							bh.jukeDirection = _V3.zero
							bh.jukeUntil = -math.huge
							bh.stuck = _F
							bh.lastMovePosition = nil
							a_.ResetCorridor()
							local bk = bc.getHumanoidSafe(a6)
							if bk then
								bk:Move(_V3.zero, _F)
							end
						end
						function a_.StepRunner(dt)
							if S.Unloaded or S.Framework.PauseAutoMove then
								return
							end
							local bk = aR.HVAutoRun
								or aR.HVAutoDash
								or aR.HVRunnerSpeed
								or aX("HVAutoJuke", _F)
								or aX("HVAutoDive", _F)
							if not bk then
								bh.routeActive = _F
								return
							end
							local bl = bc.getRootSafe(a6)
							local bm = bc.getHumanoidSafe(a6)
							local bn = bc.getCharacterSafe(a6)
							if not bl or not bm or not bn or bm.Health <= 0 then
								bh.routeActive = _F
								return
							end
							local bo = type(aN.isInMatch) == "function" and aN.isInMatch() or _F
							local bp = type(aN.isRunnerPlayer) == "function" and aN.isRunnerPlayer(a6) or _F
							if not bo or not bp then
								bh.routeActive = _F
								return
							end
							if bn:GetAttribute("Ragdolled") == _T then
								return
							end
							local bq = bc.nowTime()
							local br = bl.Position
							bh.runnerTick += 1
							bh.routeActive = aR.HVAutoRun == _T
							local bs = a_.ValidateSafeZones(br, bq)
							local bt = a_.CollectThreats(br, bq)
							local bu = bt[1]
							a_.StepRunnerSpeedAndStamina(bm, bn, bu)
							a_.StepAutoDash(br, bu, bn, bq)
							a_.MarkGemCollectedIfClose(br, bq)
							if not aR.HVAutoRun then
								return
							end
							local bw = aR.CurrentGoalPos
							if not bw then
								local bx = a_.PickZoneForEscape(br, bs.a, bs.b)
								if bx then
									bw = bx.center
									aR.CurrentGoalPos = bw
									aR.GoalMode = "SafeZone"
								end
							end
							if not bw then
								return
							end
							local bx = bi(bw - br)
							local by = bx.Magnitude > 0.1 and bx.Unit or _V3.zero
							local bz = a_.EvaluateCorridor(br, bw, bt, bq)
							if bz and bz.Magnitude > 0.05 then
								by = bz
								aR.AssistMode = "Corridor"
							end
							if aR.HVAvoid and #bt > 0 then
								local bA = _V3.zero
								local bB = _tn(aR.HVAvoidStrength) or 1.8
								for _, bC in _ip(bt) do
									if bC.distance <= 45 then
										local bD = bi(br - bC.predicted)
										if bD.Magnitude > 0.05 then
											local bE = (1 - _mc(bC.distance / 45, 0, 1)) * bB
											bA += bD.Unit * bE
										end
									end
								end
								if bA.Magnitude > 0.01 then
									local bC = by + bA
									if bC.Magnitude > 0.05 then
										by = bC.Unit
									end
								end
							end
							by = a_.EvaluateSideGap(br, by, bt, bn, bq)
							by = a_.StepAutoJuke(br, by, bu, bn, bq)
							a_.StepAutoDive(br, bm, bu, bs, bq)
							by = a_.SteerAwayFromEdge(br, by, bn, bq)
							if a_.UpdateStuckDetector(bq, br) then
								by = a_.RotateFlatDir(by, 90)
								bm.Jump = _T
							end
							if aR.HVSmooth and aR.SmoothMoveDir and aR.SmoothMoveDir.Magnitude > 0.05 then
								local bA = _mc((_tn(dt) or 0.016) * 10, 0, 1)
								local bB = aR.SmoothMoveDir:Lerp(by, bA)
								if bB.Magnitude > 0.05 then
									by = bB.Unit
								end
							end
							aR.SmoothMoveDir = by
							bh.runnerPlanAt = bq
							bh.runnerPlanDirection = by
							bh.runnerPlanGoal = bw
							bm:Move(by, _F)
						end
						function a_.GetStatus()
							return {
								routeActive = bh.routeActive,
								goalMode = aR.GoalMode,
								assistMode = aR.AssistMode,
								corridorActive = bh.corridorActive,
								sideGapReason = bh.sideGapReason,
								edgeRisk = bh.edgeRisk,
								stuck = bh.stuck,
								threats = #(bh.threats or {}),
							}
						end
					end
					do
						local bh = aQ.RunnerTab
						if bh and type(bh.AddGroupbox) == "function" then
							local bi = bc.canAttachFlag("HVCorridorNav")
								or bc.canAttachFlag("HVSideGapAvoid")
								or bc.canAttachFlag("HVEdgeGuard")
								or bc.canAttachFlag("HVAutoJuke")
								or bc.canAttachFlag("HVAutoDive")
								or bc.canAttachFlag("HVStaminaPreserve")
								or bc.canAttachFlag("HVJukeDistance")
							if bi then
								local bj = bh:AddGroupbox("Advanced Route & Evasion", "compass")
								if bc.canAttachFlag("HVCorridorNav") then
									bj:AddToggle("HVCorridorNav", {
										Text = "Corridor Navigation",
										Description = "Threads open mid-gaps between pursuing catchers",
										Default = _T,
										Callback = function(bk)
											aR.HVCorridorNav = bk == _T
											if not aR.HVCorridorNav then
												a_.ResetCorridor()
											end
										end,
									})
								end
								if bc.canAttachFlag("HVSideGapAvoid") then
									bj:AddToggle("HVSideGapAvoid", {
										Text = "Side-Gap Evasion",
										Description = "Sweeps lateral angles to pick the widest safe clearance",
										Default = _T,
										Callback = function(bk)
											aR.HVSideGapAvoid = bk == _T
											if not aR.HVSideGapAvoid then
												S.Runner.sideGapDirection = _V3.zero
												S.Runner.sideGapUntil = -math.huge
											end
										end,
									})
								end
								if bc.canAttachFlag("HVEdgeGuard") then
									bj:AddToggle("HVEdgeGuard", {
										Text = "Multi-Ray Edge Guard",
										Description = "Checks dual look-ahead rays to prevent running off edges",
										Default = _T,
										Callback = function(bk)
											aR.HVEdgeGuard = bk == _T
											S.Runner.edgeGuardEnabled = aR.HVEdgeGuard
										end,
									})
								end
								if bc.canAttachFlag("HVAutoJuke") then
									bj:AddToggle("HVAutoJuke", {
										Text = "Auto Lateral Juke",
										Description = "Cuts sharply sideways when a catcher closes inside juke range",
										Default = _F,
										Callback = function(bk)
											aR.HVAutoJuke = bk == _T
										end,
									})
								end
								if bc.canAttachFlag("HVJukeDistance") then
									bj:AddSlider("HVJukeDistance", {
										Text = "Juke Trigger Range",
										Description = "Intercept distance that triggers a lateral juke",
										Default = 14,
										Min = 6,
										Max = 28,
										Decimals = 0,
										Callback = function(bk)
											aR.HVJukeDistance = _mc(_tn(bk) or 14, 6, 28)
										end,
									})
								end
								if bc.canAttachFlag("HVAutoDive") then
									bj:AddToggle("HVAutoDive", {
										Text = "Emergency Dive / Jump",
										Description = "Triggers a dive or jump when an active tackle is imminent",
										Default = _F,
										Callback = function(bk)
											aR.HVAutoDive = bk == _T
										end,
									})
								end
								if bc.canAttachFlag("HVStaminaPreserve") then
									bj:AddToggle("HVStaminaPreserve", {
										Text = "Preserve Stamina When Safe",
										Description = "Drops speed multiplier to 1x when stamina is low and no threat is close",
										Default = _F,
										Callback = function(bk)
											aR.HVStaminaPreserve = bk == _T
										end,
									})
								end
								bj:AddButton({
									Text = "Reset Corridor & Side-Gap",
									Description = "Clears active route, corridor lock, and stuck state",
									Callback = function()
										a_.ResetRunner()
										bc.notifyGame("Runner corridor and route state reset", 2.5, "Info")
									end,
								})
							end
						end
						local bi = aQ.UtilityTab
						if bi and type(bi.AddGroupbox) == "function" then
							local bj = bc.canAttachFlag("HVAntiKick") or bc.canAttachFlag("HVRemoteSpy")
							if bj then
								local bk = bi:AddGroupbox("Hooks & Diagnostics", "shield")
								if bc.canAttachFlag("HVAntiKick") then
									bk:AddToggle("HVAntiKick", {
										Text = "Anti Kick",
										Description = "Blocks client-side LocalPlayer:Kick calls via __namecall and function hook",
										Default = _T,
										Callback = function(bl)
											aR.HVAntiKick = bl == _T
											if aR.HVAntiKick then
												a9.InstallNamecallHook()
											end
										end,
									})
								end
								if bc.canAttachFlag("HVRemoteSpy") then
									bk:AddToggle("HVRemoteSpy", {
										Text = "Remote Traffic Spy",
										Description = "Records fired and received Huss Valley remotes for diagnostics",
										Default = _F,
										Callback = function(bl)
											aR.HVRemoteSpy = bl == _T
											S.Hooks.TrafficSpyEnabled = aR.HVRemoteSpy
										end,
									})
								end
								bk:AddButton({
									Text = "Run Hook & GC Scan",
									Description = "Re-scans executor GC tables and reports active hook diagnostics",
									Callback = function()
										local bl = a9.ScanGCForHussValleySystems()
										local bm = a9.GetDiagnostics()
										bc.notifyGame(
											_sf(
												"Exec=%s | Namecall=%s | KicksBlocked=%d | Profiles=%d Dash=%d",
												_ts(bm.executor),
												_ts(bm.namecallInstalled),
												_tn(bm.kicksBlocked) or 0,
												bl.MovementProfiles or 0,
												bl.DashTables or 0
											),
											4,
											"Info"
										)
									end,
								})
								bk:AddButton({
									Text = "Copy Job ID",
									Description = "Copies current server JobId to your clipboard",
									Callback = function()
										ba.CopyJobId()
									end,
								})
								bk:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Saves your current CFrame and rejoins this server instance",
									Callback = function()
										ba.RejoinSameSpot()
									end,
								})
							end
						end
						aW("Mod01.InstallAllHooks", a9.InstallAllHooks)
						aW("Mod01.RestoreRejoinSpot", ba.RestoreRejoinSpotIfPresent)
						be.every("hv.rebindRemotes", 8.0, function()
							a8.BindClientListeners()
						end)
						if a6 and a6.CharacterAdded then
							local bj = a6.CharacterAdded:Connect(function()
								task.defer(function()
									if S.Unloaded then
										return
									end
									a_.ResetCorridor()
									S.Runner.lastMovePosition = nil
									S.Runner.stuck = _F
								end)
							end)
							bf:Give(bj, "mod01_charAdded")
						end
						_tin(S.StepHooks, {
							name = "Mod01_SchedulerAndHooks_Step",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								be.step(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod01_RunnerExt_Step",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								a_.StepRunner(dt)
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod01_RunnerDebugTelemetry_Render",
							fn = function()
								if S.Unloaded or not aR.HVDebug then
									return
								end
								local bj = aT and aT.DebugLabel
								if bj and _tf(bj) == "Instance" and bj.Parent then
									local bk = _ts(bj.Text or "")
									if not bk:find("Corridor=", 1, _T) then
										local bl = a_.GetStatus()
										bj.Text = bk
											.. _sf(
												"\nCorridor=%s | SideGap=%s | EdgeRisk=%s | Stuck=%s | KicksBlocked=%d",
												_ts(bl.corridorActive),
												_ts(bl.sideGapReason),
												_ts(bl.edgeRisk),
												_ts(bl.stuck),
												_tn(S.Hooks.KickBlockCount) or 0
											)
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							ba.StopAllGlides()
							ba.StopAllUserScripts()
							a_.ResetRunner()
							a9.RestoreAllHooks()
							be.shutdown()
							if bf then
								bf:Clean()
							end
						end)
					end
				end
			end)()
			if type(aM) == "function" then
				aM(aL)
			end
		end
		do
			local aM = (function()
				return function(aN)
					if type(aN) ~= "table" then
						return
					end
					local aO = aN.Library
					local aP = type(aN.Tabs) == "table" and aN.Tabs or {}
					local aQ = aP.CatcherTab or aN.CatcherTab
					local aR = aP.LobbyTab or aN.LobbyTab
					local S = type(aN.S) == "table" and aN.S or {}
					local aS = type(aN.State) == "table" and aN.State or (type(S.State) == "table" and S.State or {})
					local aT = type(aN.Labels) == "table" and aN.Labels or {}
					S.StepHooks = type(S.StepHooks) == "table" and S.StepHooks or {}
					S.RenderHooks = type(S.RenderHooks) == "table" and S.RenderHooks or {}
					S.UnloadHooks = type(S.UnloadHooks) == "table" and S.UnloadHooks or {}
					local aU = aN.Players or game:GetService("Players")
					local aV = aN.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aW = aN.RunService or game:GetService("RunService")
					local aX = game:GetService("StarterPlayer")
					local aY = game:GetService("Teams")
					local aZ = aN.CoreGui or game:GetService("CoreGui")
					local a0 = aN.LocalPlayer or (aU and aU.LocalPlayer)
					local a1 = aN.safeCall
						or function(a2, fn, ...)
							local ok, a3 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:CatcherLobbyExt] " .. _ts(a2) .. ": " .. _ts(a3))
							end
							return ok, a3
						end
					local a2 = aN.notify
						or function(a3, a4, a5)
							if aS.HVNotifications == _F then
								return
							end
							if aO and type(aO.Notify) == "function" then
								_pc(aO.Notify, aO, { Title = a3, Description = a4, Time = a5 or 4 })
							end
						end
					local a3 = aN.getFlag
						or function(a4, a5)
							if type(aS) == "table" and aS[a4] ~= nil then
								return aS[a4]
							end
							local a6 = aO and aO.Flags or {}
							if a6[a4] ~= nil then
								return a6[a4]
							end
							local a7 = aO and aO.Options and aO.Options[a4]
							if type(a7) == "table" and a7.Value ~= nil then
								return a7.Value
							end
							return a5
						end
					local a4 = aN.findRemote
						or function(a5)
							if type(a5) ~= "string" or #a5 == 0 or not aV then
								return nil
							end
							local a6 = aV:FindFirstChild(a5, _T)
							if a6 and (a6:IsA("RemoteEvent") or a6:IsA("RemoteFunction")) then
								return a6
							end
							for _, a7 in _ip(aV:GetDescendants()) do
								if a7.Name == a5 and (a7:IsA("RemoteEvent") or a7:IsA("RemoteFunction")) then
									return a7
								end
							end
							return nil
						end
					local a5 = aN.findFirstRemote
						or function(a6)
							if type(a6) ~= "table" then
								return nil
							end
							for _, a7 in _ip(a6) do
								local a8 = a4(a7)
								if a8 then
									return a8
								end
							end
							return nil
						end
					local a6 = aN.fireFirstRemote
						or function(a7, ...)
							local a8 = a5(a7)
							if a8 and a8:IsA("RemoteEvent") and type(a8.FireServer) == "function" then
								return a1("Remote:" .. a8.Name, a8.FireServer, a8, ...)
							end
							return _F
						end
					local a7 = aN.invokeFirstRemote
						or function(a8, ...)
							local a9 = a5(a8)
							if a9 and a9:IsA("RemoteFunction") and type(a9.InvokeServer) == "function" then
								return a1("Invoke:" .. a9.Name, a9.InvokeServer, a9, ...)
							end
							return _F, nil
						end
					local a8 = {}
					aN.CatcherLobbyExt = a8
					local a9 = {
						Connections = {},
						ModifiedParts = {},
						VelocityCache = {},
						RoleSpeedProfiles = {},
						FieldCache = {
							map = nil,
							field = nil,
							invisWall = nil,
							params = nil,
							wallParams = nil,
							safeZones = {},
							lastRefreshAt = -math.huge,
						},
						Catcher = {
							Target = nil,
							TargetRoot = nil,
							PredictedPos = nil,
							InterceptTime = 0,
							InterceptGap = math.huge,
							HasLOS = _T,
							TargetInSafeZone = _F,
							PathDir = _V3.zero,
							LastActionAt = -math.huge,
							LastAbilityAt = -math.huge,
							LastTouchReachAt = -math.huge,
							Armory = { abilities = {}, cooldowns = {}, loaded = _F, lastSyncAt = -math.huge },
							ScoreBreakdown = {},
							StatusText = "Standby",
						},
						Magnet = {
							ActiveBall = nil,
							BallPos = nil,
							BallVel = _V3.zero,
							PredictedCatchPos = nil,
							CatchETA = 0,
							LastMagnetAt = -math.huge,
							LastPromptAt = -math.huge,
							ThrowTarget = nil,
							ThrowLeadPos = nil,
							ThrowLeadETA = 0,
							LastThrowAt = -math.huge,
							StatusText = "Idle",
						},
						Lobby = {
							WheelStateRequestAt = -math.huge,
							WheelSpinRequestAt = -math.huge,
							WheelStatusAt = -math.huge,
							WheelPurchasesAvailable = _F,
							WheelDiscountAvailable = _F,
							WheelMinimumCredits = 1,
							JourneyRequestAt = -math.huge,
							JourneyClaimInFlight = _F,
							JourneyManualPending = _F,
							JourneyAvailableCount = 0,
							JourneyRewards = {},
							MapVoteOptionIds = {},
							MapVoteSelections = {},
							MapVoteLastQueryAt = -math.huge,
							LastTeamRequestAt = -math.huge,
							LastPromptScanAt = -math.huge,
							LobbyEnterAt = os.clock(),
							WasInMatch = _F,
							LastTickAt = 0,
							StatusText = "Ready",
						},
						Visual = {
							Folder = nil,
							InterceptMarker = nil,
							ReachRing = nil,
							TargetHighlight = nil,
							TargetBillboard = nil,
							ThrowMarker = nil,
							BallArcParts = {},
						},
						Metrics = {
							CatcherSteps = 0,
							MagnetPulses = 0,
							TackleFires = 0,
							MeleeFires = 0,
							TouchReachHits = 0,
							WheelSyncs = 0,
							JourneySyncs = 0,
							MapVoteSyncs = 0,
							AfkClears = 0,
							TeamRequests = 0,
						},
						Geo = {},
						Util = {},
						Sub = {},
					}
					local a_ = {
						HVCatcherLOS = _T,
						HVCatcherSafeZoneCheck = _T,
						HVCatcherEdgeGuard = _T,
						HVTackleReach = _F,
						HVTackleReachSize = 14,
						HVBallMagnet = _F,
						HVBallMagnetRange = 18,
						HVCatchPrediction = _T,
						HVAutoThrowLead = _F,
						HVCatcherVisuals = _F,
						HVCatcherAutoAbility = _F,
						HVCatcherActionDelay = 0.14,
						HVWheelMinCredits = 1,
						HVWheelAutoBuy = _F,
						HVJourneyAutoRefresh = _T,
						HVAutoLobbyReady = _F,
						HVPreferredTeam = "Any",
						HVAutoJoinTeam = _F,
						HVAutoAcceptPrompt = _F,
						HVAutoHopOnStall = _F,
					}
					for ba, bc in _pr(a_) do
						if aS[ba] == nil then
							aS[ba] = bc
						end
					end
					do
						local ba = a9.Util
						function ba.resolveGlobal(bc)
							if type(bc) ~= "string" then
								return nil
							end
							local bd = _rg(_G, bc)
							if bd ~= nil then
								return bd
							end
							local be = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(be) == "function" then
								local ok, bf = _pc(be)
								if ok and type(bf) == "table" then
									local bh = _rg(bf, bc)
									if bh ~= nil then
										return bh
									end
								end
							end
							return nil
						end
						function ba.getGuiContainer()
							local bc = ba.resolveGlobal("gethui")
							if type(bc) == "function" then
								local ok, bd = _pc(bc)
								if ok and _tf(bd) == "Instance" then
									return bd
								end
							end
							return aZ
						end
						function ba.hasFlagControl(bc)
							if not aO then
								return _T
							end
							local bd = type(aO.Options) == "table" and aO.Options[bc] ~= nil
							local be = type(aO.Toggles) == "table" and aO.Toggles[bc] ~= nil
							return bd or be
						end
						function ba.safeSetLabel(bc, bd, be)
							if not bc then
								return
							end
							if type(bc) == "table" then
								if type(bc.SetTitle) == "function" and type(bc.SetDesc) == "function" and be ~= nil then
									_pc(bc.SetTitle, bc, _ts(bd))
									_pc(bc.SetDesc, bc, _ts(be))
									return
								end
								local bf = be ~= nil and (_ts(bd) .. "\n" .. _ts(be)) or _ts(bd)
								if type(bc.SetText) == "function" then
									_pc(bc.SetText, bc, bf)
									return
								end
								if type(bc.SetValue) == "function" then
									_pc(bc.SetValue, bc, bf)
									return
								end
							elseif _tf(bc) == "Instance" then
								local bf = be ~= nil and (_ts(bd) .. "\n" .. _ts(be)) or _ts(bd)
								_pc(function()
									bc.Text = bf
								end)
							end
						end
						function ba.trackConnection(bc, bd)
							if bc and a9.Connections[bc] then
								local be = a9.Connections[bc]
								if
									_tf(be) == "RBXScriptConnection"
									or (type(be) == "table" and type(be.Disconnect) == "function")
								then
									_pc(function()
										be:Disconnect()
									end)
								end
								a9.Connections[bc] = nil
							end
							if bd then
								local be = bc or ("conn_" .. _ts(#a9.Connections + 1))
								a9.Connections[be] = bd
							end
							return bd
						end
						function ba.disconnectAll()
							for bc, bd in _pr(a9.Connections) do
								if
									_tf(bd) == "RBXScriptConnection"
									or (type(bd) == "table" and type(bd.Disconnect) == "function")
								then
									_pc(function()
										bd:Disconnect()
									end)
								end
								a9.Connections[bc] = nil
							end
						end
						function ba.getServerTimeNowSafe()
							local ok, t = _pc(function()
								return workspace:GetServerTimeNow()
							end)
							if ok and type(t) == "number" then
								return t
							end
							return os.time()
						end
						function ba.getPingSeconds()
							if not a0 or not a0.Parent then
								return 0
							end
							local ok, bc = _pc(function()
								return a0:GetNetworkPing()
							end)
							if ok and type(bc) == "number" and bc >= 0 and bc < 5 then
								return bc
							end
							return 0
						end
						function ba.safeFireTouch(bc, bd)
							local be = ba.resolveGlobal("firetouchinterest")
							if type(be) ~= "function" then
								return _F
							end
							if _tf(bc) ~= "Instance" or _tf(bd) ~= "Instance" then
								return _F
							end
							if not bc.Parent or not bd.Parent then
								return _F
							end
							if not bc:IsA("BasePart") then
								bc = bc:FindFirstChildWhichIsA("BasePart", _T)
							end
							if not bd:IsA("BasePart") then
								bd = bd:FindFirstChildWhichIsA("BasePart", _T)
							end
							if not bc or not bd then
								return _F
							end
							local bf = _pc(be, bc, bd, 0)
							task.defer(function()
								if bc.Parent and bd.Parent then
									_pc(be, bc, bd, 1)
								end
							end)
							return bf
						end
						function ba.safeFirePrompt(bc)
							local bd = ba.resolveGlobal("fireproximityprompt")
							if type(bd) ~= "function" or _tf(bc) ~= "Instance" or not bc.Parent then
								return _F
							end
							local be = bc:IsA("ProximityPrompt") and bc
								or bc:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not be or not be.Enabled then
								return _F
							end
							return _pc(bd, be)
						end
						function ba.safeFireClick(bc)
							local bd = ba.resolveGlobal("fireclickdetector")
							if type(bd) ~= "function" or _tf(bc) ~= "Instance" or not bc.Parent then
								return _F
							end
							local be = bc:IsA("ClickDetector") and bc or bc:FindFirstChildWhichIsA("ClickDetector", _T)
							if not be then
								return _F
							end
							return _pc(bd, be)
						end
						function ba.getCharacterSafe(bc)
							local p = bc or a0
							if not p or _tf(p) ~= "Instance" or not p.Parent then
								return nil
							end
							local bd = p.Character
							if bd and bd.Parent then
								return bd
							end
							return nil
						end
						function ba.getRootSafe(bc)
							local bd = ba.getCharacterSafe(bc)
							if not bd then
								return nil
							end
							local be = bd:FindFirstChild("HumanoidRootPart")
							if be and be:IsA("BasePart") then
								return be
							end
							local bf = bd.PrimaryPart
							if bf and bf:IsA("BasePart") then
								return bf
							end
							return bd:FindFirstChildWhichIsA("BasePart")
						end
						function ba.getHumanoidSafe(bc)
							local bd = ba.getCharacterSafe(bc)
							if not bd then
								return nil
							end
							return bd:FindFirstChildOfClass("Humanoid")
						end
						function ba.getTeamNameSafe(bc)
							local p = bc or a0
							if not p or _tf(p) ~= "Instance" or not p.Parent then
								return nil
							end
							local bd = p.Team
							if bd and _tf(bd) == "Instance" and bd.Parent then
								return bd.Name
							end
							return nil
						end
						function ba.getPlayerRoleSafe(bc)
							local p = bc or a0
							if not p or _tf(p) ~= "Instance" or not p.Parent then
								return "Lobby"
							end
							local bd = p:GetAttribute("GameRole")
							if type(bd) == "string" and #bd > 0 then
								return bd
							end
							local be = ba.getTeamNameSafe(p)
							if type(be) == "string" and #be > 0 then
								return be
							end
							return "Lobby"
						end
						function ba.isInMatchSafe()
							if not a0 or not a0.Parent then
								return _F
							end
							if a0:GetAttribute("InMatch") == _T then
								return _T
							end
							local bc = ba.getTeamNameSafe(a0)
							if bc == "Runner" or bc == "Runners" or bc == "Catcher" or bc == "Catchers" then
								return _T
							end
							local bd = ba.getPlayerRoleSafe(a0)
							return bd == "Runner" or bd == "Runners" or bd == "Catcher" or bd == "Catchers"
						end
						function ba.isCatcherSafe(bc)
							local bd = ba.getPlayerRoleSafe(bc)
							return bd == "Catcher" or bd == "Catchers"
						end
						function ba.isRunnerSafe(bc)
							local bd = ba.getPlayerRoleSafe(bc)
							return bd == "Runner" or bd == "Runners"
						end
						function ba.isRagdolledSafe(bc)
							local bd = ba.getCharacterSafe(bc)
							if not bd then
								return _F
							end
							if bd:GetAttribute("Ragdolled") == _T then
								return _T
							end
							local be = ba.getHumanoidSafe(bc)
							if be and be.PlatformStand then
								return _T
							end
							return _F
						end
						function ba.getRoleBaseSpeed(bc)
							local bd = bc or ba.getPlayerRoleSafe(a0)
							local be = a9.RoleSpeedProfiles[bd]
							if type(be) == "table" and type(be.MaxSpeed) == "number" then
								return be.MaxSpeed
							end
							if a0 and a0.Parent then
								local bf = _tn(a0:GetAttribute("MovementSpeed"))
								if bf and bf > 0 then
									return bf
								end
							end
							if aV then
								local bf = aV:FindFirstChild("Modules")
								if bf then
									local bh = bf:FindFirstChild("RoleConfigs")
										or bf:FindFirstChild("Roles")
										or bf:FindFirstChild("CharacterProfiles")
									if bh and bh:IsA("ModuleScript") then
										local ok, bi = _pc(require, bh)
										if ok and type(bi) == "table" then
											local bj = bi[bd]
											if type(bj) == "table" and type(bj.MaxSpeed) == "number" then
												a9.RoleSpeedProfiles[bd] = bj
												return bj.MaxSpeed
											end
										end
									end
								end
							end
							if aX and type(aX.CharacterWalkSpeed) == "number" and aX.CharacterWalkSpeed > 0 then
								return aX.CharacterWalkSpeed
							end
							return 16
						end
						function ba.formatDuration(bc)
							local s = _mx(0, _mf(_tn(bc) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							end
							if s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							local bd = _mf((s % 3600) / 60)
							return _sf("%dh %02dm", _mf(s / 3600), bd)
						end
					end
					do
						local ba = a9.Geo
						local bc = a9.Util
						function ba.flattenVec3(bd)
							if _tf(bd) ~= "Vector3" then
								return _V3.zero
							end
							return _vn(bd.X, 0, bd.Z)
						end
						function ba.safeUnit(bd)
							if _tf(bd) ~= "Vector3" then
								return _V3.zero
							end
							local be = bd.Magnitude
							if be < 1e-4 then
								return _V3.zero
							end
							return bd / be
						end
						function ba.getInstancePos(bd)
							if _tf(bd) ~= "Instance" or not bd.Parent then
								return nil
							end
							if bd:IsA("BasePart") then
								return bd.Position
							elseif bd:IsA("Model") then
								local be = bd.PrimaryPart or bd:FindFirstChildWhichIsA("BasePart", _T)
								if be then
									return be.Position
								end
							elseif bd:IsA("Attachment") then
								return bd.WorldPosition
							end
							return nil
						end
						function ba.computeInstanceBounds(bd)
							if _tf(bd) ~= "Instance" or not bd.Parent then
								return nil, nil
							end
							if bd:IsA("BasePart") then
								local cf = bd.CFrame
								local be = bd.Size * 0.5
								local bf = _vn(math.huge, math.huge, math.huge)
								local bh = _vn(-math.huge, -math.huge, -math.huge)
								for sx = -1, 1, 2 do
									for sy = -1, 1, 2 do
										for sz = -1, 1, 2 do
											local bi = cf:PointToWorldSpace(_vn(be.X * sx, be.Y * sy, be.Z * sz))
											bf = _vn(_mn(bf.X, bi.X), _mn(bf.Y, bi.Y), _mn(bf.Z, bi.Z))
											bh = _vn(_mx(bh.X, bi.X), _mx(bh.Y, bi.Y), _mx(bh.Z, bi.Z))
										end
									end
								end
								return bf, bh
							elseif bd:IsA("Model") then
								local ok, cf, be = _pc(bd.GetBoundingBox, bd)
								if ok and _tf(cf) == "CFrame" and _tf(be) == "Vector3" then
									local bf = be * 0.5
									local bh = _vn(math.huge, math.huge, math.huge)
									local bi = _vn(-math.huge, -math.huge, -math.huge)
									for sx = -1, 1, 2 do
										for sy = -1, 1, 2 do
											for sz = -1, 1, 2 do
												local bj = cf:PointToWorldSpace(_vn(bf.X * sx, bf.Y * sy, bf.Z * sz))
												bh = _vn(_mn(bh.X, bj.X), _mn(bh.Y, bj.Y), _mn(bh.Z, bj.Z))
												bi = _vn(_mx(bi.X, bj.X), _mx(bi.Y, bj.Y), _mx(bi.Z, bj.Z))
											end
										end
									end
									return bh, bi
								end
								local bf = _vn(math.huge, math.huge, math.huge)
								local bh = _vn(-math.huge, -math.huge, -math.huge)
								local bi = _F
								for _, bj in _ip(bd:GetDescendants()) do
									if bj:IsA("BasePart") then
										bi = _T
										local bk, bl = ba.computeInstanceBounds(bj)
										if bk and bl then
											bf = _vn(_mn(bf.X, bk.X), _mn(bf.Y, bk.Y), _mn(bf.Z, bk.Z))
											bh = _vn(_mx(bh.X, bl.X), _mx(bh.Y, bl.Y), _mx(bh.Z, bl.Z))
										end
									end
								end
								if bi then
									return bf, bh
								end
							end
							return nil, nil
						end
						function ba.buildZoneRegion(bd)
							local be, bf = ba.computeInstanceBounds(bd)
							if not be or not bf then
								return nil
							end
							return { instance = bd, name = bd.Name, min = be, max = bf, center = (be + bf) * 0.5 }
						end
						function ba.isPointInRegion(bd, be, bf)
							if not be or _tf(bd) ~= "Vector3" then
								return _F
							end
							local bh = bf or 14
							return bd.X >= be.min.X
								and bd.X <= be.max.X
								and bd.Z >= be.min.Z
								and bd.Z <= be.max.Z
								and bd.Y >= (be.min.Y - 8)
								and bd.Y <= (be.max.Y + bh)
						end
						function ba.closestPointOnSegmentDist(bd, be, bf)
							local a = ba.flattenVec3(bd)
							local b = ba.flattenVec3(be)
							local p = ba.flattenVec3(bf)
							local ab = b - a
							local bh = ab:Dot(ab)
							if bh < 1e-4 then
								return (p - a).Magnitude, 0, a
							end
							local t = _mc((p - a):Dot(ab) / bh, 0, 1)
							local bi = a + ab * t
							return (p - bi).Magnitude, t, bi
						end
						function ba.refreshFieldCache(bd)
							local be = os.clock()
							local fc = a9.FieldCache
							if not bd and (be - fc.lastRefreshAt) < 2.0 and fc.field and fc.field.Parent then
								return fc
							end
							fc.lastRefreshAt = be
							local bf = workspace:FindFirstChild("Map")
							local bh = workspace:FindFirstChild("Field")
								or (bf and bf:FindFirstChild("Field"))
								or workspace:FindFirstChild("Field", _T)
								or workspace:FindFirstChild("Court", _T)
							local bi = workspace:FindFirstChild("InvisWall")
								or (bh and bh:FindFirstChild("InvisWall"))
								or workspace:FindFirstChild("InvisWall", _T)
							local bj = {}
							local bk = bc.getCharacterSafe(a0)
							if bk then
								_tin(bj, bk)
							end
							if bi and bi.Parent then
								_tin(bj, bi)
							end
							local bl = _RP.new()
							bl.FilterType = Enum.RaycastFilterType.Exclude
							bl.FilterDescendantsInstances = bj
							bl.IgnoreWater = _T
							fc.map = bf
							fc.field = bh
							fc.invisWall = bi
							fc.params = bl
							fc.wallParams = nil
							local bm = {}
							local bn = bh or workspace
							local bo = {
								"SafezoneASide",
								"SafeZoneASide",
								"SafeZoneBSide",
								"SafezoneBSide",
								"SafeZone",
								"Safezone",
							}
							local bp = {}
							for _, bq in _ip(bo) do
								local br = bn:FindFirstChild(bq, _T) or workspace:FindFirstChild(bq, _T)
								if br and not bp[br] then
									bp[br] = _T
									local bs = ba.buildZoneRegion(br)
									if bs then
										_tin(bm, bs)
									end
								end
							end
							fc.safeZones = bm
							return fc
						end
						function ba.isPointInSafeZone(bd)
							if _tf(bd) ~= "Vector3" then
								return _F
							end
							local fc = ba.refreshFieldCache(_F)
							for _, be in _ip(fc.safeZones) do
								if be.instance and be.instance.Parent then
									if ba.isPointInRegion(bd, be, 16) then
										return _T, be
									end
								end
							end
							return _F, nil
						end
						function ba.hasLineOfSight(bd, be)
							local bf = bc.getRootSafe(a0)
							local bh = be or (bf and bf.Position)
							if not bh then
								return _F
							end
							local bi = nil
							local bj = nil
							if _tf(bd) == "Instance" then
								if bd:IsA("Player") then
									local bk = bc.getRootSafe(bd)
									if bk then
										bi = bk.Position
										bj = bk.Parent
									end
								elseif bd:IsA("BasePart") then
									bi = bd.Position
									bj = bd.Parent
								elseif bd:IsA("Model") then
									bi = ba.getInstancePos(bd)
									bj = bd
								end
							elseif _tf(bd) == "Vector3" then
								bi = bd
							end
							if not bi then
								return _F
							end
							local bk = bi - bh
							if bk.Magnitude < 1.0 then
								return _T
							end
							local fc = ba.refreshFieldCache(_F)
							local bl = _RP.new()
							bl.FilterType = Enum.RaycastFilterType.Exclude
							bl.RespectCanCollide = _T
							bl.IgnoreWater = _T
							local bm = {}
							if bf and bf.Parent then
								_tin(bm, bf.Parent)
							end
							if bj and bj.Parent then
								_tin(bm, bj)
							end
							if fc.invisWall and fc.invisWall.Parent then
								_tin(bm, fc.invisWall)
							end
							bl.FilterDescendantsInstances = bm
							local bn = bh + _vn(0, 1.5, 0)
							local bo = bi + _vn(0, 1.5, 0)
							local bp = bo - bn
							local bq = workspace:Raycast(bn, bp, bl)
							return bq == nil
						end
						function ba.raycastDirectional(bd, be, bf)
							local bh = ba.flattenVec3(be)
							if bh.Magnitude < 0.05 then
								return nil
							end
							local fc = ba.refreshFieldCache(_F)
							if not fc.params then
								return nil
							end
							local bi = _vn(bd.X, bd.Y + 2.5, bd.Z)
							return workspace:Raycast(bi, bh.Unit * bf, fc.params)
						end
						function ba.checkEdgeRisk(bd, be, bf)
							local bh = ba.flattenVec3(be)
							if bh.Magnitude < 0.05 then
								return _F
							end
							local bi = bc.getCharacterSafe(a0)
							if not bi then
								return _F
							end
							local bj = _RP.new()
							bj.FilterType = Enum.RaycastFilterType.Exclude
							bj.FilterDescendantsInstances = { bi }
							bj.IgnoreWater = _T
							local bk = _mc(_tn(bf) or 5.5, 3, 14)
							local bl = bd + bh.Unit * bk + _vn(0, 2.5, 0)
							local bm = workspace:Raycast(bl, _vn(0, -16, 0), bj)
							if bm == nil then
								return _T
							end
							local bn = ba.raycastDirectional(bd, bh, _mx(4, bk))
							if bn and bn.Normal and _ma(bn.Normal.Y) < 0.35 then
								return _T
							end
							return _F
						end
						function ba.findActiveBallInstances()
							local bd = {}
							local be = {}
							local bf = { "Ball", "GameBall", "Basketball", "Football", "FlagBall", "Orb" }
							local fc = ba.refreshFieldCache(_F)
							local bh = { workspace }
							if fc.field and fc.field.Parent then
								_tin(bh, 1, fc.field)
							end
							for _, bi in _ip(bh) do
								for _, bj in _ip(bf) do
									local bk = bi:FindFirstChild(bj, _T)
									if bk and bk.Parent and not be[bk] then
										local bl = bk:IsA("BasePart") and bk
											or bk:FindFirstChildWhichIsA("BasePart", _T)
										if bl and bl.Parent and not be[bl] then
											be[bk] = _T
											be[bl] = _T
											_tin(
												bd,
												{
													instance = bk,
													part = bl,
													position = bl.Position,
													velocity = bl.AssemblyLinearVelocity,
												}
											)
										end
									end
								end
							end
							for _, bi in _ip(workspace:GetChildren()) do
								if not be[bi] and bi:IsA("BasePart") then
									local bj = bi.Name:lower()
									if bj:find("ball", 1, _T) or bj:find("football", 1, _T) then
										be[bi] = _T
										_tin(
											bd,
											{
												instance = bi,
												part = bi,
												position = bi.Position,
												velocity = bi.AssemblyLinearVelocity,
											}
										)
									end
								end
							end
							return bd
						end
						function ba.findGoalOrHoop()
							local fc = ba.refreshFieldCache(_F)
							local bd = fc.field or workspace
							local be = { "Hoop", "Goal", "Endzone", "TouchdownZone", "Basket" }
							for _, bf in _ip(be) do
								local bh = bd:FindFirstChild(bf, _T) or workspace:FindFirstChild(bf, _T)
								local bi = ba.getInstancePos(bh)
								if bh and bi then
									return bh, bi
								end
							end
							return nil, nil
						end
					end
					do
						local ba = a9.Sub
						local bc = a9.Util
						local bd = a9.Geo
						function ba.updateEntityVelocity(be, bf, bh)
							if not be or _tf(bf) ~= "Instance" or not bf.Parent or not bf:IsA("BasePart") then
								return _V3.zero, _V3.zero
							end
							local bi = bf.AssemblyLinearVelocity
							local bj = a9.VelocityCache[be]
							if not bj then
								bj = { velocity = bi, accel = _V3.zero, lastPos = bf.Position, time = bh }
								a9.VelocityCache[be] = bj
								return bi, _V3.zero
							end
							local dt = bh - bj.time
							if dt >= 0.015 and dt < 1.0 then
								local bk = (bf.Position - bj.lastPos) / dt
								local bl = bi:Lerp(bk, 0.35)
								local bm = bj.velocity:Lerp(bl, _mc(dt * 12, 0.15, 0.85))
								local bn = (bm - bj.velocity) / dt
								local bo = bn.Magnitude > 90 and (bn.Unit * 90) or bn
								bj.accel = bj.accel:Lerp(bo, 0.35)
								bj.velocity = bm
								bj.lastPos = bf.Position
								bj.time = bh
							elseif dt >= 1.0 then
								bj.velocity = bi
								bj.accel = _V3.zero
								bj.lastPos = bf.Position
								bj.time = bh
							end
							return bj.velocity, bj.accel
						end
						function ba.pruneVelocityCache(be)
							for bf, bh in _pr(a9.VelocityCache) do
								if type(bh) ~= "table" or (be - (bh.time or 0)) > 6.0 then
									a9.VelocityCache[bf] = nil
								elseif _tf(bf) == "Instance" and not bf.Parent then
									a9.VelocityCache[bf] = nil
								end
							end
						end
						function ba.solveInterceptPoint(be, bf, bh, bi, bj, bk)
							if _tf(be) ~= "Vector3" or _tf(bh) ~= "Vector3" then
								return bh, 0
							end
							local bl = _tf(bi) == "Vector3" and bi or _V3.zero
							local bm = _tf(bj) == "Vector3" and bj or _V3.zero
							local bn = _mx(_tn(bf) or 16, 4)
							local bo = _mc(_tn(bk) or 0.45, 0, 1.5)
							local bp = a3("HVCatchPrediction", _T) and (bc.getPingSeconds() * 0.5) or 0
							local bq = bh - be
							local br = bq.Magnitude
							if br < 0.5 or bo <= 0.001 then
								return bh, 0
							end
							local a = bl:Dot(bl) - bn * bn
							local b = 2 * bq:Dot(bl)
							local c = bq:Dot(bq)
							local bs = nil
							if _ma(a) < 1e-4 then
								if _ma(b) > 1e-4 then
									local bt = -c / b
									if bt > 0 then
										bs = bt
									end
								end
							else
								local bt = b * b - 4 * a * c
								if bt >= 0 then
									local bu = _mq(bt)
									local t1 = (-b - bu) / (2 * a)
									local t2 = (-b + bu) / (2 * a)
									if t1 > 0 and t2 > 0 then
										bs = _mn(t1, t2)
									elseif t1 > 0 then
										bs = t1
									elseif t2 > 0 then
										bs = t2
									end
								end
							end
							if not bs then
								bs = br / bn
							end
							local bt = _mc(bs + bp, 0, bo + bp)
							local bu = bh + bl * bt + bm * (0.5 * bt * bt * 0.35)
							return _vn(bu.X, bh.Y, bu.Z), bt
						end
						function ba.compareCatcherCandidates(a, b)
							if a.inSafeZone ~= b.inSafeZone then
								return not a.inSafeZone
							end
							if a.collisionRisk ~= b.collisionRisk then
								return a.collisionRisk
							end
							if _ma(a.timeToDanger - b.timeToDanger) > 0.05 then
								return a.timeToDanger < b.timeToDanger
							end
							if a.tackle ~= b.tackle then
								return a.tackle
							end
							if _ma(a.interceptGap - b.interceptGap) > 0.25 then
								return a.interceptGap < b.interceptGap
							end
							return a.distance < b.distance
						end
						function ba.collectRunnerCandidates(be, bf)
							local bh = {}
							if not be then
								return bh
							end
							local bi = a3("HVSmartTarget", _T)
							local bj = a3("HVCatcherSafeZoneCheck", _T)
							local bk = a3("HVCatcherLOS", _T)
							local bl = _tn(a3("HVCatcherPred", 0.45)) or 0.45
							local bm = _tn(a3("HVTackleRange", 12)) or 12
							local bn = bc.getHumanoidSafe(a0)
							local bo = (bn and bn.WalkSpeed > 1) and bn.WalkSpeed or bc.getRoleBaseSpeed("Catcher")
							for _, bp in _ip(aU:GetPlayers()) do
								if bp ~= a0 and bp.Parent and bc.isRunnerSafe(bp) then
									local bq = bc.getCharacterSafe(bp)
									local br = bc.getRootSafe(bp)
									local bs = bc.getHumanoidSafe(bp)
									if bq and br and bs and bs.Health > 0 then
										local bt = bc.isRagdolledSafe(bp)
										if not (bi and bt) then
											local bu = bd.isPointInSafeZone(br.Position)
											if not (bj and bu) then
												local bw, bx = ba.updateEntityVelocity(bp, br, bf)
												local by, bz = ba.solveInterceptPoint(be, bo, br.Position, bw, bx, bl)
												local bA = (br.Position - be).Magnitude
												local bB = (by - be).Magnitude
												local bC = (not bk) or bd.hasLineOfSight(bp, be)
												local bD = bA <= bm
												local bE = bB / _mx(bo, 1)
												_tin(
													bh,
													{
														player = bp,
														char = bq,
														root = br,
														humanoid = bs,
														position = br.Position,
														velocity = bw,
														accel = bx,
														predicted = by,
														eta = bz,
														distance = bA,
														interceptGap = bB,
														timeToDanger = bE,
														collisionRisk = bB <= _mx(bm * 1.4, 16),
														tackle = bD,
														inSafeZone = bu,
														hasLOS = bC,
														ragdolled = bt,
														hasBall = bq:FindFirstChildOfClass("Tool") ~= nil
															or bq:GetAttribute("HasBall") == _T,
													}
												)
											end
										end
									end
								end
							end
							table.sort(bh, ba.compareCatcherCandidates)
							a9.Catcher.ScoreBreakdown = bh
							return bh
						end
						function ba.predictBallTrajectory(be, bf, bh)
							if _tf(be) ~= "Instance" or not be.Parent or not be:IsA("BasePart") then
								return nil, 0, {}
							end
							local bi = be.Position
							local bj = be.AssemblyLinearVelocity
							local bk = _mc(_tn(bf) or 1.2, 0.1, 3.0)
							local bl = _mc(_mf(_tn(bh) or 12), 4, 24)
							local bm = bk / bl
							local bn = _vn(0, -(workspace.Gravity or 196.2), 0)
							local bo = _RP.new()
							bo.FilterType = Enum.RaycastFilterType.Exclude
							local bp = { be }
							local bq = bc.getCharacterSafe(a0)
							if bq then
								_tin(bp, bq)
							end
							bo.FilterDescendantsInstances = bp
							bo.IgnoreWater = _T
							local br = { bi }
							local bs = bi
							local bt = bj
							local bu = bi
							local bw = 0
							for bx = 1, bl do
								if be.Anchored then
									break
								end
								local by = bt + bn * bm
								local bz = bs + bt * bm + 0.5 * bn * (bm * bm)
								local bA = bz - bs
								local bB = workspace:Raycast(bs, bA, bo)
								if bB then
									bu = bB.Position
									bw = bx * bm
									_tin(br, bu)
									break
								end
								bs = bz
								bt = by
								bu = bs
								bw = bx * bm
								_tin(br, bs)
							end
							return bu, bw, br
						end
					end
					do
						local ba = a9.Sub
						local bc = a9.Util
						local bd = a9.Geo
						function ba.restoreModifiedParts()
							for be, bf in _pr(a9.ModifiedParts) do
								if
									_tf(be) == "Instance"
									and be.Parent
									and be:IsA("BasePart")
									and type(bf) == "table"
								then
									_pc(function()
										if bf.Size then
											be.Size = bf.Size
										end
										if bf.Transparency ~= nil then
											be.Transparency = bf.Transparency
										end
										if bf.CanCollide ~= nil then
											be.CanCollide = bf.CanCollide
										end
									end)
								end
								a9.ModifiedParts[be] = nil
							end
						end
						function ba.applyTackleReach(be, bf, bh)
							if not be or not be.Parent then
								return
							end
							if not bf then
								ba.restoreModifiedParts()
								return
							end
							local bi = _mc(_tn(bh) or 14, 6, 28)
							local bj = { "TackleHitbox", "Hitbox", "TackleReach", "MeleeHitbox", "GrabHitbox" }
							for _, bk in _ip(bj) do
								local hb = be:FindFirstChild(bk, _T)
								if hb and hb:IsA("BasePart") then
									if not a9.ModifiedParts[hb] then
										a9.ModifiedParts[hb] = {
											Size = hb.Size,
											Transparency = hb.Transparency,
											CanCollide = hb.CanCollide,
										}
									end
									_pc(function()
										hb.Size = _vn(bi, _mx(hb.Size.Y, 6), bi)
										hb.CanCollide = _F
									end)
								end
							end
							for _, bk in _ip(be:GetChildren()) do
								if bk:IsA("Tool") then
									local bl = bk:FindFirstChild("Handle")
									if bl and bl:IsA("BasePart") then
										if not a9.ModifiedParts[bl] then
											a9.ModifiedParts[bl] = {
												Size = bl.Size,
												Transparency = bl.Transparency,
												CanCollide = bl.CanCollide,
											}
										end
										_pc(function()
											bl.Size = _vn(bi * 0.65, bi * 0.65, bi * 0.65)
											bl.CanCollide = _F
										end)
									end
								end
							end
						end
						function ba.triggerTouchReachOnTarget(be, bf, bh, bi)
							if not be or not bh then
								return _F
							end
							if (bi - a9.Catcher.LastTouchReachAt) < 0.12 then
								return _F
							end
							local bj = _tn(a3("HVTackleReachSize", 14)) or 14
							local bk = (bh.Position - be.Position).Magnitude
							if bk > bj then
								return _F
							end
							a9.Catcher.LastTouchReachAt = bi
							local bl = bc.safeFireTouch(be, bh)
							if bl then
								a9.Metrics.TouchReachHits += 1
							end
							local bm = bf and bc.getCharacterSafe(bf)
							if bm then
								local bn = bm:FindFirstChild("UpperTorso") or bm:FindFirstChild("Torso")
								if bn and bn:IsA("BasePart") then
									bc.safeFireTouch(be, bn)
								end
								local bo = bm:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if bo then
									bc.safeFirePrompt(bo)
								end
							end
							return bl
						end
						function ba.tryUseCatcherAbility(be, bf)
							if not a3("HVCatcherAutoAbility", _F) then
								return _F
							end
							if (be - a9.Catcher.LastAbilityAt) < 1.8 then
								return _F
							end
							if bf < 10 or bf > 48 then
								return _F
							end
							a9.Catcher.LastAbilityAt = be
							return a6({ "ArmoryEvent", "AbilityEvent", "DashEvent" }, "Use", "Dash")
						end
						function ba.dispatchCatcherAttack(be, bf, bh)
							if not bf or not bf.player or not bf.root then
								return _F
							end
							local bi = bf.player
							local bj = bf.root
							local bk = bf.distance
							local bl = _mc(_tn(a3("HVCatcherActionDelay", 0.14)) or 0.14, 0.05, 0.5)
							if (bh - a9.Catcher.LastActionAt) < bl then
								return _F
							end
							if a3("HVCatcherSafeZoneCheck", _T) and bf.inSafeZone then
								return _F
							end
							if a3("HVCatcherLOS", _T) and not bf.hasLOS then
								return _F
							end
							local bm = _tn(a3("HVTackleRange", 12)) or 12
							local bn = _tn(a3("HVMeleeRange", 9)) or 9
							local bo = _tn(aS.TackleCooldown) or 1.1
							local bp = _tn(aS.MeleeCooldown) or 0.75
							local bq = a3("HVAutoTackle", _F)
								and bk <= bm
								and (bh - (_tn(aS.LastTackleAt) or -math.huge)) >= bo
							local br = a3("HVAutoMelee", _F)
								and bk <= bn
								and (bh - (_tn(aS.LastMeleeAt) or -math.huge)) >= bp
							if a3("HVTackleReach", _F) then
								local bs = _tn(a3("HVTackleReachSize", 14)) or 14
								if bk <= bs then
									ba.triggerTouchReachOnTarget(be, bi, bj, bh)
									if a3("HVAutoTackle", _F) and (bh - (_tn(aS.LastTackleAt) or -math.huge)) >= bo then
										bq = _T
									end
								end
							end
							local bs = _ts(a3("HVAttackPriority", "Smart"))
							local bt = _F
							if bs == "Melee First" then
								if br then
									aS.LastMeleeAt = bh
									a9.Catcher.LastActionAt = bh
									bt = a6({ "MeleeEvent", "CombatEvent", "ArmoryEvent" }, "Melee", bi.UserId)
									if bt then
										a9.Metrics.MeleeFires += 1
									end
								elseif bq then
									aS.LastTackleAt = bh
									a9.Catcher.LastActionAt = bh
									bt = a6({ "TackleEvent", "CombatEvent", "ArmoryEvent" }, "Tackle", bi.UserId)
									if bt then
										a9.Metrics.TackleFires += 1
									end
								end
							elseif bs == "Tackle First" then
								if bq then
									aS.LastTackleAt = bh
									a9.Catcher.LastActionAt = bh
									bt = a6({ "TackleEvent", "CombatEvent", "ArmoryEvent" }, "Tackle", bi.UserId)
									if bt then
										a9.Metrics.TackleFires += 1
									end
								elseif br then
									aS.LastMeleeAt = bh
									a9.Catcher.LastActionAt = bh
									bt = a6({ "MeleeEvent", "CombatEvent", "ArmoryEvent" }, "Melee", bi.UserId)
									if bt then
										a9.Metrics.MeleeFires += 1
									end
								end
							else
								if br and bk <= bn then
									aS.LastMeleeAt = bh
									a9.Catcher.LastActionAt = bh
									bt = a6({ "MeleeEvent", "CombatEvent", "ArmoryEvent" }, "Melee", bi.UserId)
									if bt then
										a9.Metrics.MeleeFires += 1
									end
								elseif bq then
									aS.LastTackleAt = bh
									a9.Catcher.LastActionAt = bh
									bt = a6({ "TackleEvent", "CombatEvent", "ArmoryEvent" }, "Tackle", bi.UserId)
									if bt then
										a9.Metrics.TackleFires += 1
									end
								end
							end
							return bt
						end
						function ba.stepCatcherExtended(dt, be)
							a9.Metrics.CatcherSteps += 1
							ba.pruneVelocityCache(be)
							local bf = bc.getCharacterSafe(a0)
							local bh = bc.getRootSafe(a0)
							local bi = bc.getHumanoidSafe(a0)
							if not bf or not bh or not bi or bi.Health <= 0 then
								a9.Catcher.Target = nil
								a9.Catcher.TargetRoot = nil
								a9.Catcher.PredictedPos = nil
								a9.Catcher.StatusText = "No Character"
								ba.restoreModifiedParts()
								return
							end
							if not bc.isInMatchSafe() or not bc.isCatcherSafe(a0) then
								a9.Catcher.Target = nil
								a9.Catcher.TargetRoot = nil
								a9.Catcher.PredictedPos = nil
								a9.Catcher.StatusText = bc.isInMatchSafe() and "Runner Role" or "Lobby"
								ba.restoreModifiedParts()
								return
							end
							local bj = a3("HVTackleReach", _F)
							ba.applyTackleReach(bf, bj, a3("HVTackleReachSize", 14))
							if a3("HVCatcherSpeed", _F) then
								local bk = _mx(bc.getRoleBaseSpeed("Catcher"), 1)
								local bl = _mc(_tn(a3("HVCatcherSpeedMult", 1.0)) or 1.0, 1.0, 2.0)
								local bm = bk * bl
								if _ma(bi.WalkSpeed - bm) > 0.1 then
									bi.WalkSpeed = bm
								end
							end
							local bk = ba.collectRunnerCandidates(bh.Position, be)
							local bl = bk[1]
							if not bl then
								a9.Catcher.Target = nil
								a9.Catcher.TargetRoot = nil
								a9.Catcher.PredictedPos = nil
								a9.Catcher.PathDir = _V3.zero
								a9.Catcher.StatusText = "Scanning"
								return
							end
							a9.Catcher.Target = bl.player
							a9.Catcher.TargetRoot = bl.root
							a9.Catcher.PredictedPos = bl.predicted
							a9.Catcher.InterceptTime = bl.eta
							a9.Catcher.InterceptGap = bl.interceptGap
							a9.Catcher.HasLOS = bl.hasLOS
							a9.Catcher.TargetInSafeZone = bl.inSafeZone
							local bm = a3("HVChase", _F)
							local bn = bd.flattenVec3(bl.predicted - bh.Position)
							local bo = bd.safeUnit(bn)
							if bm and bo.Magnitude > 0.05 then
								if a3("HVCatcherEdgeGuard", _T) and bd.checkEdgeRisk(bh.Position, bo, 5.5) then
									local bp = _vn(-bo.Z, 0, bo.X)
									local bq = -bp
									if not bd.checkEdgeRisk(bh.Position, bp, 5.5) then
										bo = bp
									elseif not bd.checkEdgeRisk(bh.Position, bq, 5.5) then
										bo = bq
									else
										bo = _V3.zero
									end
								end
								a9.Catcher.PathDir = bo
								if bo.Magnitude > 0.05 then
									bi:Move(bo, _F)
									if a3("HVSmoothTurn", _T) then
										local bp = _mc(_tn(a3("HVFollowSpeed", 14)) or 14, 5, 30)
										local bq = _vn(bl.predicted.X, bh.Position.Y, bl.predicted.Z)
										if (bq - bh.Position).Magnitude > 0.2 then
											local br = _CF.lookAt(bh.Position, bq)
											bh.CFrame = bh.CFrame:Lerp(br, _mc(dt * bp, 0, 1))
										end
									end
									if a3("HVFollow", _F) and workspace.CurrentCamera then
										local bp = workspace.CurrentCamera
										local bq = _mc(_tn(a3("HVFollowSpeed", 14)) or 14, 5, 30)
										if (bl.predicted - bp.CFrame.Position).Magnitude > 0.5 then
											local br = _CF.lookAt(bp.CFrame.Position, bl.predicted)
											bp.CFrame = bp.CFrame:Lerp(br, _mc(dt * (bq * 0.5), 0, 1))
										end
									end
									a9.Catcher.StatusText = _sf("Intercept %.1fm (%.2fs)", bl.interceptGap, bl.eta)
								else
									a9.Catcher.StatusText = "Edge Guard Hold"
								end
							else
								a9.Catcher.PathDir = _V3.zero
								a9.Catcher.StatusText = "Tracking " .. bl.player.Name
							end
							ba.tryUseCatcherAbility(be, bl.distance)
							ba.dispatchCatcherAttack(bh, bl, be)
						end
					end
					do
						local ba = a9.Sub
						local bc = a9.Util
						local bd = a9.Geo
						function ba.computeThrowLead(be, bf, bh, bi, bj)
							if _tf(be) ~= "Vector3" or _tf(bf) ~= "Vector3" then
								return bf, 0
							end
							local bk = _tf(bh) == "Vector3" and bh or _V3.zero
							local bl = _mx(_tn(bi) or 85, 15)
							local g = _tn(bj) or (workspace.Gravity or 196.2)
							local bm, bn = ba.solveInterceptPoint(be, bl, bf, bk, _V3.zero, 2.0)
							if bn > 0.02 then
								local bo = 0.5 * g * (bn * bn) * 0.18
								bm = bm + _vn(0, bo, 0)
							end
							return bm, bn
						end
						function ba.findBestThrowTarget(be)
							if not be then
								return nil, nil, _V3.zero
							end
							local bf, bh = bd.findGoalOrHoop()
							if bf and bh then
								return bf, bh, _V3.zero
							end
							local bi = bc.isRunnerSafe(a0)
							local bj = nil
							local bk = nil
							local bl = _V3.zero
							local bm = math.huge
							for _, bn in _ip(aU:GetPlayers()) do
								if bn ~= a0 and bn.Parent then
									local bo = (bi and bc.isRunnerSafe(bn)) or (not bi and bc.isCatcherSafe(bn))
									if bo and not bc.isRagdolledSafe(bn) then
										local bp = bc.getRootSafe(bn)
										local bq = bc.getHumanoidSafe(bn)
										if bp and bq and bq.Health > 0 then
											local br = (bp.Position - be).Magnitude
											if br > 6 and br < 180 and br < bm then
												if bd.hasLineOfSight(bn, be) then
													bm = br
													bj = bn
													bk = bp.Position
													bl = bp.AssemblyLinearVelocity
												end
											end
										end
									end
								end
							end
							return bj, bk, bl
						end
						function ba.stepBallMagnetAndThrow(be)
							local bf = a3("HVBallMagnet", _F)
							local bh = a3("HVAutoThrowLead", _F)
							if not bf and not bh then
								a9.Magnet.ActiveBall = nil
								a9.Magnet.PredictedCatchPos = nil
								a9.Magnet.ThrowTarget = nil
								a9.Magnet.ThrowLeadPos = nil
								a9.Magnet.StatusText = "Idle"
								return
							end
							local bi = bc.getCharacterSafe(a0)
							local bj = bc.getRootSafe(a0)
							if not bi or not bj then
								a9.Magnet.StatusText = "No Character"
								return
							end
							if bf then
								local bk = bd.findActiveBallInstances()
								local bl = nil
								local bm = math.huge
								for _, bn in _ip(bk) do
									local d = (bn.position - bj.Position).Magnitude
									if d < bm then
										bm = d
										bl = bn
									end
								end
								if bl and bl.part and bl.part.Parent then
									a9.Magnet.ActiveBall = bl.part
									a9.Magnet.BallPos = bl.position
									a9.Magnet.BallVel = bl.velocity
									local bn, bo = ba.predictBallTrajectory(bl.part, 0.9, 10)
									a9.Magnet.PredictedCatchPos = bn
									a9.Magnet.CatchETA = bo
									local bp = _mc(_tn(a3("HVBallMagnetRange", 18)) or 18, 6, 35)
									if bm <= bp and (be - a9.Magnet.LastMagnetAt) >= 0.08 then
										a9.Magnet.LastMagnetAt = be
										if bc.safeFireTouch(bj, bl.part) then
											a9.Metrics.MagnetPulses += 1
										end
										local bq = bi:FindFirstChild("RightHand") or bi:FindFirstChild("Right Arm")
										if bq and bq:IsA("BasePart") then
											bc.safeFireTouch(bq, bl.part)
										end
										local br = bl.instance:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if br then
											bc.safeFirePrompt(br)
										end
									end
									a9.Magnet.StatusText = _sf("Ball %.1fm (ETA %.2fs)", bm, bo)
								else
									a9.Magnet.ActiveBall = nil
									a9.Magnet.PredictedCatchPos = nil
									a9.Magnet.StatusText = "No Ball"
								end
							end
							if bh then
								local bk, bl, bm = ba.findBestThrowTarget(bj.Position)
								if bk and bl then
									local bn, bo = ba.computeThrowLead(bj.Position, bl, bm, 85)
									a9.Magnet.ThrowTarget = bk
									a9.Magnet.ThrowLeadPos = bn
									a9.Magnet.ThrowLeadETA = bo
									local bp = bi:FindFirstChildOfClass("Tool")
									if bp and (be - a9.Magnet.LastThrowAt) >= 0.5 then
										a9.Magnet.LastThrowAt = be
										a6({ "ThrowEvent", "PassEvent", "ShootEvent" }, bn, bk)
									end
								else
									a9.Magnet.ThrowTarget = nil
									a9.Magnet.ThrowLeadPos = nil
									a9.Magnet.ThrowLeadETA = 0
								end
							end
						end
					end
					do
						local ba = {}
						a9.VisualCtrl = ba
						local function bc()
							local bd = a9.Visual
							if bd.Folder and bd.Folder.Parent then
								return bd.Folder
							end
							local be = _iw("Folder")
							be.Name = "KatalystHub_HV_ExtVisuals"
							be.Parent = workspace
							bd.Folder = be
							return be
						end
						function ba.clearAll()
							local bd = a9.Visual
							if bd.InterceptMarker and bd.InterceptMarker.Parent then
								bd.InterceptMarker:Destroy()
							end
							bd.InterceptMarker = nil
							if bd.ReachRing and bd.ReachRing.Parent then
								bd.ReachRing:Destroy()
							end
							bd.ReachRing = nil
							if bd.TargetHighlight and bd.TargetHighlight.Parent then
								bd.TargetHighlight:Destroy()
							end
							bd.TargetHighlight = nil
							if bd.TargetBillboard and bd.TargetBillboard.Parent then
								bd.TargetBillboard:Destroy()
							end
							bd.TargetBillboard = nil
							if bd.ThrowMarker and bd.ThrowMarker.Parent then
								bd.ThrowMarker:Destroy()
							end
							bd.ThrowMarker = nil
							for be, bf in _ip(bd.BallArcParts) do
								if bf and bf.Parent then
									bf:Destroy()
								end
								bd.BallArcParts[be] = nil
							end
							if bd.Folder and bd.Folder.Parent then
								bd.Folder:Destroy()
							end
							bd.Folder = nil
						end
						function ba.render()
							local bd = a3("HVCatcherVisuals", _F)
							local be = a3("HVAutoThrowLead", _F)
							if not bd and not be then
								ba.clearAll()
								return
							end
							local bf = a9.Util
							local bh = a9.Visual
							local bi = bc()
							local bj = bf.getRootSafe(a0)
							if bd and a9.Catcher.PredictedPos then
								if not bh.InterceptMarker or not bh.InterceptMarker.Parent then
									local bk = _iw("Part")
									bk.Name = "InterceptPoint"
									bk.Anchored = _T
									bk.CanCollide = _F
									bk.CanQuery = _F
									bk.Shape = Enum.PartType.Ball
									bk.Material = Enum.Material.Neon
									bk.Color = _cr(255, 165, 50)
									bk.Size = _vn(1.6, 1.6, 1.6)
									bk.Transparency = 0.25
									bk.Parent = bi
									bh.InterceptMarker = bk
								end
								bh.InterceptMarker.Position = a9.Catcher.PredictedPos + _vn(0, 1.2, 0)
							elseif bh.InterceptMarker then
								bh.InterceptMarker:Destroy()
								bh.InterceptMarker = nil
							end
							if bd and bj and a3("HVTackleReach", _F) then
								if not bh.ReachRing or not bh.ReachRing.Parent then
									local bk = _iw("Part")
									bk.Name = "TackleReachRing"
									bk.Anchored = _T
									bk.CanCollide = _F
									bk.CanQuery = _F
									bk.Shape = Enum.PartType.Cylinder
									bk.Material = Enum.Material.ForceField
									bk.Color = _cr(90, 185, 255)
									bk.Transparency = 0.72
									bk.Parent = bi
									bh.ReachRing = bk
								end
								local bk = (_tn(a3("HVTackleReachSize", 14)) or 14) * 2
								bh.ReachRing.Size = _vn(0.4, bk, bk)
								bh.ReachRing.CFrame = _cf(bj.Position.X, bj.Position.Y - 2.3, bj.Position.Z)
									* _ca(0, 0, _mr(90))
							elseif bh.ReachRing then
								bh.ReachRing:Destroy()
								bh.ReachRing = nil
							end
							local bk = a9.Catcher.Target
							local bl = bk and bf.getCharacterSafe(bk)
							if bd and bl and a9.Catcher.TargetRoot then
								if
									not bh.TargetHighlight
									or not bh.TargetHighlight.Parent
									or bh.TargetHighlight.Adornee ~= bl
								then
									if bh.TargetHighlight then
										bh.TargetHighlight:Destroy()
									end
									local hl = _iw("Highlight")
									hl.Name = "CatcherTargetHighlight"
									hl.FillColor = _cr(255, 95, 65)
									hl.OutlineColor = _cr(255, 235, 200)
									hl.FillTransparency = 0.65
									hl.Adornee = bl
									hl.Parent = bi
									bh.TargetHighlight = hl
								end
								if
									not bh.TargetBillboard
									or not bh.TargetBillboard.Parent
									or bh.TargetBillboard.Adornee ~= a9.Catcher.TargetRoot
								then
									if bh.TargetBillboard then
										bh.TargetBillboard:Destroy()
									end
									local bb = _iw("BillboardGui")
									bb.Name = "CatcherTargetInfo"
									bb.Size = _uo(180, 42)
									bb.StudsOffsetWorldSpace = _vn(0, 4.2, 0)
									bb.AlwaysOnTop = _T
									bb.Adornee = a9.Catcher.TargetRoot
									bb.Parent = bi
									local bm = _iw("TextLabel")
									bm.Name = "Info"
									bm.Size = _us(1, 1)
									bm.BackgroundTransparency = 1
									bm.Font = Enum.Font.Code
									bm.TextSize = 13
									bm.TextStrokeTransparency = 0.4
									bm.TextColor3 = _cr(255, 230, 180)
									bm.Parent = bb
									bh.TargetBillboard = bb
								end
								local bm = bh.TargetBillboard:FindFirstChild("Info")
								if bm and bm:IsA("TextLabel") then
									bm.Text = _sf(
										"%s\nGap %.1fm | LOS:%s",
										bk.Name,
										a9.Catcher.InterceptGap,
										a9.Catcher.HasLOS and "Y" or "N"
									)
								end
							else
								if bh.TargetHighlight then
									bh.TargetHighlight:Destroy()
									bh.TargetHighlight = nil
								end
								if bh.TargetBillboard then
									bh.TargetBillboard:Destroy()
									bh.TargetBillboard = nil
								end
							end
							if be and a9.Magnet.ThrowLeadPos then
								if not bh.ThrowMarker or not bh.ThrowMarker.Parent then
									local tm = _iw("Part")
									tm.Name = "ThrowLeadMarker"
									tm.Anchored = _T
									tm.CanCollide = _F
									tm.CanQuery = _F
									tm.Shape = Enum.PartType.Ball
									tm.Material = Enum.Material.Neon
									tm.Color = _cr(110, 255, 160)
									tm.Size = _vn(1.4, 1.4, 1.4)
									tm.Transparency = 0.25
									tm.Parent = bi
									bh.ThrowMarker = tm
								end
								bh.ThrowMarker.Position = a9.Magnet.ThrowLeadPos
							elseif bh.ThrowMarker then
								bh.ThrowMarker:Destroy()
								bh.ThrowMarker = nil
							end
						end
					end
					do
						local ba = a9.Sub
						local bc = a9.Util
						function ba.getWheelFreeRemaining()
							local bd = _tn(aS.WheelNextFreeAt)
							if not bd or bd <= 0 then
								return 0
							end
							if bd < 1000000000 then
								return _mx(0, bd)
							end
							return _mx(0, bd - os.time())
						end
						function ba.setWheelStatus(bd)
							aS.WheelStatus = _ts(bd or aS.WheelStatus or "waiting")
							a9.Lobby.WheelStatusAt = os.clock()
						end
						function ba.requestWheelState(bd, be)
							local t = bd or os.clock()
							if not be and (t - a9.Lobby.WheelStateRequestAt) < 1.25 then
								return _F
							end
							a9.Lobby.WheelStateRequestAt = t
							aS.WheelLastStateAt = t
							a9.Metrics.WheelSyncs += 1
							return a6({ "WheelEvent", "SpinWheelEvent", "WheelRemote" }, "Get")
						end
						function ba.parseWheelPayload(bd)
							if type(bd) ~= "table" then
								return
							end
							aS.WheelCredits = _tn(bd.credits) or aS.WheelCredits or 0
							aS.WheelNextFreeAt = _tn(bd.nextFreeAt) or 0
							aS.WheelSpinning = bd.spinning == _T
							a9.Lobby.WheelPurchasesAvailable = bd.purchasesAvailable == _T
							a9.Lobby.WheelDiscountAvailable = bd.discountAvailable == _T
							if not aS.WheelSpinning then
								local be = ba.getWheelFreeRemaining()
								if be <= 0 or (aS.WheelCredits >= (_tn(a3("HVWheelMinCredits", 1)) or 1)) then
									ba.setWheelStatus("ready")
								else
									ba.setWheelStatus("waiting (" .. bc.formatDuration(be) .. ")")
								end
							else
								ba.setWheelStatus("spinning")
							end
						end
						function ba.canSpinWheel()
							if bc.isInMatchSafe() then
								return _F, "in match"
							end
							if aS.WheelSpinning then
								return _F, "spinning"
							end
							local bd = ba.getWheelFreeRemaining()
							local be = _mx(1, _mf(_tn(a3("HVWheelMinCredits", 1)) or 1))
							local bf = _tn(aS.WheelCredits) or 0
							if bd <= 0 then
								return _T, "free ready"
							end
							if bf >= be then
								return _T, "credits ready"
							end
							if
								a3("HVWheelAutoBuy", _F)
								and (a9.Lobby.WheelPurchasesAvailable or a9.Lobby.WheelDiscountAvailable)
							then
								return _T, "discount ready"
							end
							return _F, _sf("not enough credits (%d/%d)", bf, be)
						end
						function ba.stepWheelExtended(bd)
							if not a3("HVAutoSpin", _F) then
								return
							end
							if bc.isInMatchSafe() then
								ba.setWheelStatus("in match")
								return
							end
							ba.requestWheelState(bd, _F)
							local be, bf = ba.canSpinWheel()
							if be then
								local bh = _mc(_tn(a3("HVSpinDelay", 8.0)) or 8.0, 5.5, 30.0)
								if (bd - a9.Lobby.WheelSpinRequestAt) >= bh then
									a9.Lobby.WheelSpinRequestAt = bd
									aS.WheelLastSpinAt = bd
									aS.WheelSpinCount = (_tn(aS.WheelSpinCount) or 0) + 1
									ba.setWheelStatus("spinning")
									local ok = a6({ "WheelEvent", "SpinWheelEvent", "WheelRemote" }, "Spin")
									if ok and a3("HVSpinNotify", _T) then
										a2("Wheel", _sf("Spin #%d sent (%s).", aS.WheelSpinCount, bf), 3)
									end
								end
							else
								ba.setWheelStatus(bf)
							end
						end
						function ba.requestJourneyState(bd, be)
							local t = bd or os.clock()
							if not be and (t - a9.Lobby.JourneyRequestAt) < 1.5 then
								return _F
							end
							a9.Lobby.JourneyRequestAt = t
							aS.JourneyLastStateAt = t
							a9.Metrics.JourneySyncs += 1
							return a6({ "JourneyEvent", "JourneyRemote", "ProgressionEvent" }, "State")
						end
						function ba.parseJourneyPayload(bd)
							if type(bd) ~= "table" then
								return
							end
							aS.JourneyLoaded = _T
							a9.Lobby.JourneyClaimInFlight = _F
							if bd.tier ~= nil then
								aS.JourneyTier = _tn(bd.tier) or aS.JourneyTier
							end
							if type(bd.availableRewards) == "table" then
								a9.Lobby.JourneyRewards = bd.availableRewards
								a9.Lobby.JourneyAvailableCount = #bd.availableRewards
							elseif bd.availableCount ~= nil then
								a9.Lobby.JourneyAvailableCount = _mx(0, _tn(bd.availableCount) or 0)
							end
							if type(bd.status) == "string" and #bd.status > 0 then
								aS.JourneyStatus = bd.status
							elseif a9.Lobby.JourneyAvailableCount > 0 then
								aS.JourneyStatus = _sf(
									"claiming %d reward%s",
									a9.Lobby.JourneyAvailableCount,
									a9.Lobby.JourneyAvailableCount == 1 and "" or "s"
								)
							else
								aS.JourneyStatus = "up to date"
							end
						end
						function ba.stepJourneyExtended(bd)
							local be = a3("HVAutoJourney", _F)
							local bf = a3("HVJourneyAutoRefresh", _T)
							if not be and not bf then
								return
							end
							if bc.isInMatchSafe() then
								if be then
									aS.JourneyStatus = "waiting for lobby"
								end
								return
							end
							if bf and (bd - a9.Lobby.JourneyRequestAt) >= 12.0 then
								ba.requestJourneyState(bd, _F)
							end
							if be and not a9.Lobby.JourneyClaimInFlight then
								if (bd - (_tn(aS.JourneyNextClaimAt) or -math.huge)) >= 10.0 then
									aS.JourneyNextClaimAt = bd
									a9.Lobby.JourneyClaimInFlight = _T
									aS.JourneyStatus = "checking rewards"
									local ok = a6({ "JourneyEvent", "JourneyRemote", "ProgressionEvent" }, "ClaimAll")
									if ok then
										aS.JourneyClaims = (_tn(aS.JourneyClaims) or 0) + 1
										if a3("HVJourneyNotify", _T) then
											a2("Journey", "Requested journey reward claim.", 3)
										end
									else
										a9.Lobby.JourneyClaimInFlight = _F
										aS.JourneyStatus = "waiting for confirmation"
									end
								end
							end
						end
						function ba.resolveMapChoice(bd)
							local be = bd
							if type(be) == "table" then
								be = be[1] or be.Title or be.Name or be.Value
							end
							local bf = _ts(be or a3("HVPreferredMap", "Map 1"))
							local bh = { "Map 1", "Map 2", "Map 3" }
							if _tfd(bh, bf) then
								return bf
							end
							local bi = _tn(bf:match("%d+"))
							if bi and bi >= 1 and bi <= 3 then
								return "Map " .. _ts(bi)
							end
							return "Map 1"
						end
						function ba.parseMapVotePayload(bd, be)
							if type(bd) == "string" and #bd > 0 then
								aS.MapVotePhase = bd
							end
							if type(be) ~= "table" then
								return
							end
							if be.open ~= nil then
								aS.MapVoteOpen = be.open == _T
							end
							if type(be.phase) == "string" and #be.phase > 0 then
								aS.MapVotePhase = be.phase
							end
							if type(be.optionIds) == "table" then
								a9.Lobby.MapVoteOptionIds = be.optionIds
							elseif type(be.options) == "table" then
								a9.Lobby.MapVoteOptionIds = be.options
							end
						end
						function ba.stepMapVoteExtended(bd)
							if not a3("HVAutoVote", _F) then
								return
							end
							if bc.isInMatchSafe() then
								return
							end
							if (bd - a9.Lobby.MapVoteLastQueryAt) >= 6.0 then
								a9.Lobby.MapVoteLastQueryAt = bd
								a9.Metrics.MapVoteSyncs += 1
							end
							if (bd - (_tn(aS.MapVoteLastActionAt) or -math.huge)) < 8.0 then
								return
							end
							local be = ba.resolveMapChoice(a3("HVPreferredMap", "Map 1"))
							local bf = _tn(be:match("%d+")) or 1
							local bh = a9.Lobby.MapVoteOptionIds
							local bi = (type(bh) == "table" and bh[bf]) or bf
							aS.MapVoteLastActionAt = bd
							a9.Lobby.MapVoteSelections = { be }
							local bj = a4("MapVoteEvent")
							if bj and bj:IsA("RemoteEvent") then
								local ok = a1("MapVoteExt", bj.FireServer, bj, "Vote", bi)
								if ok then
									aS.MapVoteStatus = be .. " vote sent"
									if a3("HVVoteNotify", _T) then
										a2("Map Vote", be .. " vote sent", 3)
									end
								end
							end
						end
					end
					do
						local ba = a9.Sub
						local bc = a9.Util
						function ba.refreshAfkState(bd)
							if not a0 or not a0.Parent then
								return
							end
							local be = bc.isInMatchSafe()
							local bf = a3("HVDisableAFK", _F) or a3("HVAutoLobbyReady", _F)
							if not bf then
								aS.AfkOverrideInLobby = _F
								aS.AfkOverrideStatus = "disabled"
								return
							end
							if be then
								aS.AfkOverrideInLobby = _F
								aS.AfkOverrideStatus = "in match"
								return
							end
							aS.AfkOverrideInLobby = _T
							if a0:GetAttribute("AFK") == _T then
								if (bd - (_tn(aS.AfkOverrideLastRequestAt) or -math.huge)) >= 1.5 then
									aS.AfkOverrideLastRequestAt = bd
									aS.AfkOverrideRequestCount = (_tn(aS.AfkOverrideRequestCount) or 0) + 1
									a9.Metrics.AfkClears += 1
									a6({ "SetAFK", "AFKEvent", "LobbyEvent" }, _F)
									aS.AfkOverrideStatus = "clearing AFK"
								end
							else
								aS.AfkOverrideStatus = "AFK OFF confirmed"
							end
						end
						function ba.stepTeamAndQueueHelpers(bd)
							local be = bc.isInMatchSafe()
							if be ~= a9.Lobby.WasInMatch then
								a9.Lobby.WasInMatch = be
								if not be then
									a9.Lobby.LobbyEnterAt = bd
								end
							end
							ba.refreshAfkState(bd)
							if be then
								a9.Lobby.StatusText = "In Match (" .. bc.getPlayerRoleSafe(a0) .. ")"
								return
							end
							local bf = _ts(a3("HVPreferredTeam", "Any"))
							if a3("HVAutoJoinTeam", _F) and bf ~= "Any" then
								local bh = bc.getPlayerRoleSafe(a0)
								local bi = bc.getTeamNameSafe(a0) or ""
								local bj = bh == bf or bh == (bf .. "s")
								local bk = bi == bf or bi == (bf .. "s")
								if not bj and not bk then
									if (bd - a9.Lobby.LastTeamRequestAt) >= 4.0 then
										a9.Lobby.LastTeamRequestAt = bd
										a9.Metrics.TeamRequests += 1
										local bl = aY and (aY:FindFirstChild(bf) or aY:FindFirstChild(bf .. "s"))
										a6(
											{ "TeamEvent", "SelectTeam", "JoinTeam", "QueueEvent", "LobbyEvent" },
											bl or bf
										)
										a9.Lobby.StatusText = "Requesting " .. bf
									end
								else
									a9.Lobby.StatusText = "Team Ready: " .. bf
								end
							else
								a9.Lobby.StatusText = "Lobby (" .. bc.getPlayerRoleSafe(a0) .. ")"
							end
							if a3("HVAutoAcceptPrompt", _F) and (bd - a9.Lobby.LastPromptScanAt) >= 1.25 then
								a9.Lobby.LastPromptScanAt = bd
								local bh = bc.getRootSafe(a0)
								if bh then
									local bi = workspace:FindFirstChild("Lobby") or workspace
									for _, bj in _ip(bi:GetDescendants()) do
										if bj:IsA("ProximityPrompt") and bj.Enabled then
											local bk = bj.Parent
											local bl = a9.Geo.getInstancePos(bk)
											if
												bl
												and (bl - bh.Position).Magnitude <= _mx(bj.MaxActivationDistance, 12)
											then
												bc.safeFirePrompt(bj)
												break
											end
										end
									end
								end
							end
							if a3("HVAutoHopOnStall", _F) then
								local bh = bd - a9.Lobby.LobbyEnterAt
								if bh >= 300 and (bd - a9.Lobby.LastTickAt) >= 30 then
									a9.Lobby.LastTickAt = bd
									a2(
										"Lobby Watchdog",
										_sf("In lobby for %s without match start.", bc.formatDuration(bh)),
										4
									)
								end
							end
						end
						function ba.refreshAllLobbyStates(bd)
							local be = os.clock()
							ba.requestWheelState(be, bd == _T)
							ba.requestJourneyState(be, bd == _T)
							a6({ "ArmoryEvent" }, "Get")
							a6({ "MapVoteEvent" }, "Get")
						end
					end
					do
						local ba = a9.Util
						local bc = a9.Sub
						if aQ and type(aQ.AddGroupbox) == "function" then
							local bd = aQ:AddGroupbox("Catcher Intercept & Reach", "radar")
							if bd then
								if not aT.CatcherExtStatus then
									aT.CatcherExtStatus = bd:AddLabel("Intercept: Standby\nLOS: N/A | Armory: Idle")
								end
								if not ba.hasFlagControl("HVCatcherLOS") then
									bd:AddToggle("HVCatcherLOS", {
										Text = "Line of Sight Check",
										Description = "Skips tackle and melee behind solid walls",
										Default = _T,
										Callback = function(be)
											aS.HVCatcherLOS = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVCatcherSafeZoneCheck") then
									bd:AddToggle("HVCatcherSafeZoneCheck", {
										Text = "Skip SafeZone Runners",
										Description = "Ignores runners inside SafeZone AABB bounds",
										Default = _T,
										Callback = function(be)
											aS.HVCatcherSafeZoneCheck = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVCatcherEdgeGuard") then
									bd:AddToggle("HVCatcherEdgeGuard", {
										Text = "Catcher Edge Guard",
										Description = "Prevents chasing off map ledges and walls",
										Default = _T,
										Callback = function(be)
											aS.HVCatcherEdgeGuard = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVCatchPrediction") then
									bd:AddToggle("HVCatchPrediction", {
										Text = "Quadratic Intercept Lead",
										Description = "Uses velocity smoothing and ping compensation",
										Default = _T,
										Callback = function(be)
											aS.HVCatchPrediction = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVTackleReach") then
									bd:AddToggle("HVTackleReach", {
										Text = "Tackle Reach & Touch Assist",
										Description = "Expands tackle hitbox and pulses touch interest in range",
										Default = _F,
										Callback = function(be)
											aS.HVTackleReach = be == _T
											if not aS.HVTackleReach then
												bc.restoreModifiedParts()
											end
										end,
									})
								end
								if not ba.hasFlagControl("HVTackleReachSize") then
									bd:AddSlider("HVTackleReachSize", {
										Text = "Tackle Reach Radius",
										Description = "Maximum studs for Tackle Reach and touch assist",
										Default = 14,
										Min = 6,
										Max = 28,
										Decimals = 0,
										Callback = function(be)
											aS.HVTackleReachSize = _mc(_tn(be) or 14, 6, 28)
										end,
									})
								end
								if not ba.hasFlagControl("HVBallMagnet") then
									bd:AddToggle("HVBallMagnet", {
										Text = "Ball Magnet / Catch Assist",
										Description = "Tracks active ball trajectory and fires touch pickup in range",
										Default = _F,
										Callback = function(be)
											aS.HVBallMagnet = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVBallMagnetRange") then
									bd:AddSlider("HVBallMagnetRange", {
										Text = "Ball Magnet Range",
										Description = "Maximum studs for ball touch assist",
										Default = 18,
										Min = 6,
										Max = 35,
										Decimals = 0,
										Callback = function(be)
											aS.HVBallMagnetRange = _mc(_tn(be) or 18, 6, 35)
										end,
									})
								end
								if not ba.hasFlagControl("HVAutoThrowLead") then
									bd:AddToggle("HVAutoThrowLead", {
										Text = "Auto Throw / Pass Lead",
										Description = "Computes arc-compensated lead targets for passes and goals",
										Default = _F,
										Callback = function(be)
											aS.HVAutoThrowLead = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVCatcherAutoAbility") then
									bd:AddToggle("HVCatcherAutoAbility", {
										Text = "Auto Armory Ability",
										Description = "Uses dash/lunge abilities when closing distance on a runner",
										Default = _F,
										Callback = function(be)
											aS.HVCatcherAutoAbility = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVCatcherActionDelay") then
									bd:AddSlider("HVCatcherActionDelay", {
										Text = "Min Attack Interval",
										Description = "Minimum delay between tackle and melee attempts",
										Default = 0.14,
										Min = 0.05,
										Max = 0.50,
										Decimals = 2,
										Suffix = "s",
										Callback = function(be)
											aS.HVCatcherActionDelay = _mc(_tn(be) or 0.14, 0.05, 0.50)
										end,
									})
								end
								if not ba.hasFlagControl("HVCatcherVisuals") then
									bd:AddToggle("HVCatcherVisuals", {
										Text = "Intercept & Reach ESP",
										Description = "Draws predicted intercept point, reach ring, and target info",
										Default = _F,
										Callback = function(be)
											aS.HVCatcherVisuals = be == _T
											if not aS.HVCatcherVisuals and a9.VisualCtrl then
												a9.VisualCtrl.clearAll()
											end
										end,
									})
								end
								bd:AddButton({
									Text = "Reset Catcher Caches",
									Description = "Clears velocity cache, hitbox edits, and intercept state",
									Callback = function()
										a8.Reset()
										a2("Catcher", "Catcher caches and hitboxes reset.", 2.5)
									end,
								})
							end
						end
						if aR and type(aR.AddGroupbox) == "function" then
							local bd = aR:AddGroupbox("Queue, Team & Sync Helpers", "users")
							if bd then
								if not aT.LobbyExtStatus then
									aT.LobbyExtStatus = bd:AddLabel("Lobby: Ready\nClientReady: Unknown | Role: Lobby")
								end
								if not ba.hasFlagControl("HVWheelMinCredits") then
									bd:AddSlider("HVWheelMinCredits", {
										Text = "Min Wheel Credits",
										Description = "Minimum credits before Auto Spin spends credits",
										Default = 1,
										Min = 1,
										Max = 10,
										Decimals = 0,
										Callback = function(be)
											local bf = _mc(_mf(_tn(be) or 1), 1, 10)
											aS.HVWheelMinCredits = bf
											a9.Lobby.WheelMinimumCredits = bf
										end,
									})
								end
								if not ba.hasFlagControl("HVWheelAutoBuy") then
									bd:AddToggle("HVWheelAutoBuy", {
										Text = "Allow Discount Wheel Spins",
										Description = "Spins when server reports discount or purchase availability",
										Default = _F,
										Callback = function(be)
											aS.HVWheelAutoBuy = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVJourneyAutoRefresh") then
									bd:AddToggle("HVJourneyAutoRefresh", {
										Text = "Auto Sync Journey State",
										Description = "Periodically refreshes tier and claimable reward counts in lobby",
										Default = _T,
										Callback = function(be)
											aS.HVJourneyAutoRefresh = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVAutoLobbyReady") then
									bd:AddToggle("HVAutoLobbyReady", {
										Text = "Keep Lobby Ready (Clear AFK)",
										Description = "Ensures AFK attribute stays off while waiting in lobby",
										Default = _F,
										Callback = function(be)
											aS.HVAutoLobbyReady = be == _T
											bc.refreshAfkState(os.clock())
										end,
									})
								end
								if not ba.hasFlagControl("HVPreferredTeam") then
									bd:AddDropdown("HVPreferredTeam", {
										Text = "Preferred Team",
										Description = "Target role when Auto Select Team is enabled",
										Values = { "Any", "Runner", "Catcher" },
										Default = "Any",
										Callback = function(be)
											if
												type(be) == "string" and (
													be == "Any"
													or be == "Runner"
													or be == "Catcher"
												)
											then
												aS.HVPreferredTeam = be
											end
										end,
									})
								end
								if not ba.hasFlagControl("HVAutoJoinTeam") then
									bd:AddToggle("HVAutoJoinTeam", {
										Text = "Auto Select Team / Queue",
										Description = "Requests your preferred team while in the lobby",
										Default = _F,
										Callback = function(be)
											aS.HVAutoJoinTeam = be == _T
											a9.Lobby.LastTeamRequestAt = -math.huge
										end,
									})
								end
								if not ba.hasFlagControl("HVAutoAcceptPrompt") then
									bd:AddToggle("HVAutoAcceptPrompt", {
										Text = "Auto Lobby Prompts",
										Description = "Triggers nearby lobby queue or interaction prompts",
										Default = _F,
										Callback = function(be)
											aS.HVAutoAcceptPrompt = be == _T
										end,
									})
								end
								if not ba.hasFlagControl("HVAutoHopOnStall") then
									bd:AddToggle("HVAutoHopOnStall", {
										Text = "Lobby Stall Watchdog",
										Description = "Alerts you if waiting in lobby for over 5 minutes",
										Default = _F,
										Callback = function(be)
											aS.HVAutoHopOnStall = be == _T
										end,
									})
								end
								bd:AddButton({
									Text = "Sync All Lobby States",
									Description = "Queries Wheel, Journey, Armory, and Map Vote remotes",
									Callback = function()
										bc.refreshAllLobbyStates(_T)
										a2("Lobby", "Requested state sync for Wheel, Journey, Armory, and Map Vote.", 3)
									end,
								})
							end
						end
						local function bd()
							local be = a5({ "JourneyEvent", "JourneyRemote", "ProgressionEvent" })
							if be and be:IsA("RemoteEvent") and be.OnClientEvent then
								ba.trackConnection(
									"JourneyExtListener",
									be.OnClientEvent:Connect(function(bf, bh)
										a1("JourneyExtEvent", function()
											if type(bf) == "table" then
												bc.parseJourneyPayload(bf)
											elseif type(bh) == "table" then
												bc.parseJourneyPayload(bh)
											end
										end)
									end)
								)
							end
							local bf = a5({ "WheelEvent", "SpinWheelEvent", "WheelRemote" })
							if bf and bf:IsA("RemoteEvent") and bf.OnClientEvent then
								ba.trackConnection(
									"WheelExtListener",
									bf.OnClientEvent:Connect(function(bh, bi)
										a1("WheelExtEvent", function()
											if type(bh) == "table" then
												bc.parseWheelPayload(bh)
											elseif type(bi) == "table" then
												bc.parseWheelPayload(bi)
											elseif bh == "SpinEnded" or bh == "Complete" then
												aS.WheelSpinning = _F
												bc.requestWheelState(os.clock(), _T)
											end
										end)
									end)
								)
							end
							local bh = a4("MapVoteEvent")
							if bh and bh:IsA("RemoteEvent") and bh.OnClientEvent then
								ba.trackConnection(
									"MapVoteExtListener",
									bh.OnClientEvent:Connect(function(bi, bj)
										a1("MapVoteExtEvent", function()
											bc.parseMapVotePayload(bi, bj)
										end)
									end)
								)
							end
							local bi = a4("ArmoryEvent")
							if bi and bi:IsA("RemoteEvent") and bi.OnClientEvent then
								ba.trackConnection(
									"ArmoryExtListener",
									bi.OnClientEvent:Connect(function(bj, bk)
										a1("ArmoryExtEvent", function()
											if bj == "State" and type(bk) == "table" then
												a9.Catcher.Armory.loaded = _T
												a9.Catcher.Armory.abilities = bk.abilities
													or a9.Catcher.Armory.abilities
												a9.Catcher.Armory.cooldowns = bk.cooldowns
													or a9.Catcher.Armory.cooldowns
											end
										end)
									end)
								)
							end
							if a0 and a0.Parent then
								ba.trackConnection(
									"LocalAFKAttr",
									a0:GetAttributeChangedSignal("AFK"):Connect(function()
										a1("LocalAFKAttr", function()
											bc.refreshAfkState(os.clock())
										end)
									end)
								)
								ba.trackConnection(
									"LocalMatchAttr",
									a0:GetAttributeChangedSignal("InMatch"):Connect(function()
										a1("LocalMatchAttr", function()
											a9.FieldCache.lastRefreshAt = -math.huge
											bc.refreshAfkState(os.clock())
										end)
									end)
								)
							end
							if aU then
								ba.trackConnection(
									"ExtPlayerRemoving",
									aU.PlayerRemoving:Connect(function(bj)
										a9.VelocityCache[bj] = nil
										if a9.Catcher.Target == bj then
											a9.Catcher.Target = nil
											a9.Catcher.TargetRoot = nil
											a9.Catcher.PredictedPos = nil
										end
									end)
								)
							end
						end
						local be = 0
						local bf = 0
						local function bh(dt)
							if S.Unloaded or (aO and aO.Unloaded) then
								return
							end
							local bi = os.clock()
							a1("ExtCatcherStep", bc.stepCatcherExtended, dt, bi)
							a1("ExtMagnetStep", bc.stepBallMagnetAndThrow, bi)
							if (bi - bf) >= 0.45 then
								bf = bi
								a1("ExtWheelStep", bc.stepWheelExtended, bi)
								a1("ExtJourneyStep", bc.stepJourneyExtended, bi)
								a1("ExtMapVoteStep", bc.stepMapVoteExtended, bi)
								a1("ExtTeamQueueStep", bc.stepTeamAndQueueHelpers, bi)
							end
							if (bi - be) >= 0.5 then
								be = bi
								if aT.CatcherExtStatus then
									local bj = a9.Catcher.Target and (a9.Catcher.HasLOS and "Clear" or "Blocked")
										or "N/A"
									local bk = a9.Catcher.Armory.loaded and "Ready" or "Idle"
									ba.safeSetLabel(
										aT.CatcherExtStatus,
										"Intercept: " .. _ts(a9.Catcher.StatusText),
										_sf("LOS: %s | Armory: %s | Magnet: %s", bj, bk, _ts(a9.Magnet.StatusText))
									)
								end
								if aT.LobbyExtStatus then
									local bj = a0 and a0:GetAttribute("ClientReady") == _T
									ba.safeSetLabel(
										aT.LobbyExtStatus,
										"Lobby: " .. _ts(a9.Lobby.StatusText),
										_sf(
											"ClientReady: %s | Role: %s | Wheel Free: %s",
											bj and "Yes" or "No",
											ba.getPlayerRoleSafe(a0),
											ba.formatDuration(bc.getWheelFreeRemaining())
										)
									)
								end
							end
						end
						local function bi()
							if S.Unloaded or (aO and aO.Unloaded) then
								return
							end
							if a9.VisualCtrl then
								a1("ExtVisualRender", a9.VisualCtrl.render)
							end
						end
						local function bj()
							ba.disconnectAll()
							bc.restoreModifiedParts()
							if a9.VisualCtrl then
								a9.VisualCtrl.clearAll()
							end
							table.clear(a9.VelocityCache)
						end
						bd()
						_tin(S.StepHooks, { name = "CatcherLobbyExt_Step", fn = bh })
						_tin(S.RenderHooks, { name = "CatcherLobbyExt_Render", fn = bi })
						_tin(S.UnloadHooks, bj)
						a8.Version = "2.0.0"
						a8.Internal = a9
						a8.InvokeRemote = a7
						a8.GetTarget = function()
							return a9.Catcher.Target, a9.Catcher.TargetRoot, a9.Catcher.PredictedPos
						end
						a8.PredictIntercept = function(bk, bl, bm, bn, bo, bp)
							return bc.solveInterceptPoint(bk, bl, bm, bn, bo, bp)
						end
						a8.ComputeThrowLead = function(bk, bl, bm, bn, bo)
							return bc.computeThrowLead(bk, bl, bm, bn, bo)
						end
						a8.StepCatcher = function(dt, bk)
							return bc.stepCatcherExtended(dt or 0.016, bk or os.clock())
						end
						a8.StepMagnet = function(bk)
							return bc.stepBallMagnetAndThrow(bk or os.clock())
						end
						a8.StepLobby = function(bk)
							local t = bk or os.clock()
							bc.stepWheelExtended(t)
							bc.stepJourneyExtended(t)
							bc.stepMapVoteExtended(t)
							bc.stepTeamAndQueueHelpers(t)
						end
						a8.RefreshLobbyStates = function(bk)
							return bc.refreshAllLobbyStates(bk)
						end
						a8.SpinWheel = function()
							return a6({ "WheelEvent", "SpinWheelEvent", "WheelRemote" }, "Spin")
						end
						a8.ClaimJourney = function()
							return a6({ "JourneyEvent", "JourneyRemote", "ProgressionEvent" }, "ClaimAll")
						end
						a8.SendMapVote = function(bk)
							local bl = bc.resolveMapChoice(bk)
							local bm = _tn(bl:match("%d+")) or 1
							return a6({ "MapVoteEvent" }, "Vote", bm)
						end
						a8.ClearVisuals = function()
							if a9.VisualCtrl then
								a9.VisualCtrl.clearAll()
							end
						end
						a8.Reset = function()
							bc.restoreModifiedParts()
							table.clear(a9.VelocityCache)
							a9.Catcher.Target = nil
							a9.Catcher.TargetRoot = nil
							a9.Catcher.PredictedPos = nil
							a9.Catcher.PathDir = _V3.zero
							a9.Catcher.StatusText = "Standby"
							a9.Magnet.ActiveBall = nil
							a9.Magnet.PredictedCatchPos = nil
							a9.Magnet.ThrowTarget = nil
							a9.Magnet.ThrowLeadPos = nil
							a9.Magnet.StatusText = "Idle"
							if a9.VisualCtrl then
								a9.VisualCtrl.clearAll()
							end
						end
					end
				end
			end)()
			if type(aM) == "function" then
				aM(aL)
			end
		end
		do
			local aM = (function()
				return function(aN)
					if type(aN) ~= "table" then
						return
					end
					local aO = aN.Library
					local aP = aN.Window
					local aQ = aN.Tabs or {}
					local S = aN.S or {}
					local aR = aN.State or {}
					local aS = aN.Connections or {}
					local aT = _ts(aN.CLEAN_SLUG or "Huss_Valley_TEAMS")
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.State = S.State or aR
					S.Connections = S.Connections or aS
					local aU = aQ.UtilityTab or aN.UtilityTab
					local function aV(aW)
						if type(aW) ~= "string" then
							return nil
						end
						local aX = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(aX) == "function" then
							local ok, aY = _pc(aX)
							if ok and type(aY) == "table" then
								local aZ = _rg(aY, aW)
								if aZ ~= nil then
									return aZ
								end
							end
						end
						return _rg(_G, aW)
					end
					local function aW(aX, aY)
						if type(aX) ~= "string" then
							return
						end
						local aZ = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(aZ) == "function" then
							local ok, a0 = _pc(aZ)
							if ok and type(a0) == "table" then
								_rs(a0, aX, aY)
								return
							end
						end
						_rs(_G, aX, aY)
					end
					local function aX(aY)
						if aN[aY] ~= nil then
							return aN[aY]
						end
						if type(aN.Services) == "table" and aN.Services[aY] ~= nil then
							return aN.Services[aY]
						end
						if game and type(game.GetService) == "function" then
							local ok, aZ = _pc(game.GetService, game, aY)
							if ok and aZ then
								return aZ
							end
						end
						return nil
					end
					local aY = aX("Players")
					local aZ = aX("RunService")
					local a0 = aX("UserInputService")
					local a1 = aX("TweenService")
					local a2 = aX("Lighting")
					local a3 = aX("TeleportService")
					local a4 = aX("HttpService")
					local a5 = aX("VirtualUser")
					local a6 = aX("VirtualInputManager")
					local a7 = aX("Stats")
					local a8 = aX("GuiService")
					local a9 = aX("CoreGui")
					local a_ = aX("ScriptContext")
					local ba = aX("MarketplaceService")
					local bc = aX("Workspace") or workspace
					local bd = aN.LocalPlayer or (aY and aY.LocalPlayer)
					local be = aN.VisualsExt or {}
					aN.VisualsExt = be
					be.ModuleConnections = be.ModuleConnections or {}
					be.SavedOriginals = be.SavedOriginals or {}
					local bf = {}
					be.Helpers = bf
					local bh = {}
					be.Movement = bh
					local bi = {
						Cache = {},
						Connections = {},
						Threads = {},
						Whitelist = {},
						HidePredicates = {},
						Holder = nil,
						EspFont = Font.fromEnum(Enum.Font.GothamBold),
						ViewportSize = _v2(1920, 1080),
					}
					be.EspLib = bi
					local bj = {
						BallCache = {},
						HoopCache = {},
						SafeZoneCache = {},
						GemCache = {},
						RescueCache = {},
						ArcDrawings = {},
						ThreatLineDrawings = {},
						GoalPathDrawings = {},
						LastScanAt = 0,
						LastGemScanAt = 0,
					}
					be.WorldESP = bj
					local bk = { Yaw = 0, Pitch = 0, InitializedAngles = _F, SavedMouseBehavior = nil }
					be.Camera = bk
					local bl = {
						SavedLighting = {},
						SavedAtmosphere = nil,
						SavedPostEffects = {},
						DisabledParticles = {},
						WeatherGui = nil,
						WeatherDrops = {},
					}
					be.World = bl
					local bm = {
						CrossGui = nil,
						CrossParts = nil,
						PerfGui = nil,
						PerfLabel = nil,
						AfkCurtainGui = nil,
						HiddenPlayers = {},
						LastPerfAt = 0,
						CurrentFPS = 60,
						StartedClock = os.clock(),
					}
					be.Crosshair = bm
					local bn = {
						LastDeathCFrame = nil,
						LastAFKPulseAt = 0,
						ErrorConnsDisabled = _F,
						NearbyInside = {},
						LastNearbyCheck = 0,
						ChatHistory = {},
						RejoinQueued = _F,
						StreamerOrigNames = {},
					}
					be.Safety = bn
					local bo = {
						ServerListMap = {},
						RecentServers = {},
						RecentLabelMap = {},
						SelectedRecentLabel = "",
						LastTimerNotify = 0,
						HopDeadline = nil,
						PlaceName = "Huss Valley [TEAMS]",
						RejoinSpotFile = "KatalystHub/rejoin_spot.json",
						RecentServersFile = "KatalystHub/hv_recent_servers.json",
					}
					be.Servers = bo
					local bp = { LastSentAt = 0, Queue = {}, Dispatching = _F }
					be.Webhook = bp
					do
						local bq = {
							WalkSpeedInputVal = 50,
							FlyToggle = _F,
							FlySpeed = 70,
							FlyMode = "Camera LookVector",
							InfJumpToggle = _F,
							JumpPowerToggle = _F,
							JumpPowerValue = 65,
							GravityToggle = _F,
							GravityValue = 196.2,
							FreezeChar = _F,
							SitChar = _F,
							SpinChar = _F,
							SpinSpeed = 24,
							InvisChar = _F,
							TargetPlayerPick = "",
							PlayerESPEnabled = _F,
							PlayerESPColor = _cr(0, 210, 255),
							RunnerESPColor = _cr(80, 235, 145),
							CatcherESPColor = _cr(255, 85, 85),
							RoleColorESP = _T,
							ShowLocalESP = _F,
							ESPNearestOnly = _F,
							ESPTargetOnly = _F,
							ESPTargetPlayer = "",
							ESPWhitelist = "",
							ESPBoxes = _T,
							BoxType = "2D",
							BoxTopColor = _cr(0, 210, 255),
							BoxBotColor = _cr(0, 140, 255),
							BoxFill = _F,
							ESPGlow = _F,
							GlowT1 = 0.75,
							GlowT2 = 0.75,
							ESPChams = _T,
							ChamsColor = _cr(0, 210, 255),
							ChamsFillT = 0.5,
							ESPTracers = _F,
							TracerThick = 1.4,
							StreamProofESP = _F,
							ESPShowName = _T,
							ESPShowHP = _T,
							ESPShowDist = _T,
							ESPShowWeapon = _F,
							ESPArmorBar = _F,
							ESPShowFlags = _F,
							ESPMaxDistance = 2500,
							EspFont = "GothamBold",
							ESPFontSize = 12,
							ESPThrottle = 0,
							ESPBallEnabled = _F,
							ESPBallColor = _cr(255, 165, 45),
							ESPHoopEnabled = _F,
							ESPHoopColor = _cr(110, 255, 140),
							ESPSafeZones = _F,
							ESPSafeZoneColor = _cr(90, 225, 155),
							ESPGems = _F,
							ESPGemColor = _cr(120, 220, 255),
							ESPRescue = _F,
							ESPRescueColor = _cr(255, 225, 95),
							ESPBallArc = _F,
							ESPThreatArcs = _F,
							ESPGoalPath = _F,
							ESPArcColor = _cr(255, 200, 75),
							ESPArcWidth = 1.8,
							FOVChanger = _F,
							CameraFOV = 85,
							FreeCam = _F,
							FreeCamSpeed = 60,
							FreeCamSens = 0.35,
							InfZoom = _F,
							Force3rdPerson = _F,
							Fullbright = _F,
							BrightVal = 2.5,
							NoFog = _F,
							NoAtmosphere = _F,
							TimeOfDayEnabled = _F,
							TimeOfDay = 14,
							WorldAmbient = _F,
							AmbientColor = _cr(165, 165, 175),
							WeatherEnabled = _F,
							WeatherKind = "Snow",
							WeatherAmount = 36,
							WeatherSize = 4,
							CustomCrosshair = _F,
							FollowCursor = _F,
							CrosshairColor = _cr(0, 225, 255),
							CrosshairSize = 8,
							CrosshairGap = 4,
							CrosshairThickness = 2,
							FPSBoost = _F,
							HidePlayers = _F,
							Disable3DRendering = _F,
							HideScreenAFK = _F,
							FPSCapEnabled = _F,
							FPSCap = 60,
							PerfOverlay = _F,
							IdleKeepAlive = _F,
							IdleInterval = 180,
							SuppressScriptErrors = _F,
							BanWatch = _T,
							AutoRejoinDisconnect = _F,
							AutoRejoinDelay = 4,
							TPOnDeath = _F,
							NearbyAlert = _F,
							NearbyDist = 45,
							ChatCommands = _F,
							StreamerMode = _F,
							HopTo = "Smallest",
							ServerBrowserOrder = "Desc",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 100,
							ServerPick = "",
							RecentServersList = "",
							ServerLink = "",
							HopTimer = _F,
							HopTimerMinutes = 30,
							WebhookEnabled = _F,
							WebhookUrl = "",
							WebhookMaskUser = _T,
							WebhookOnHop = _F,
							WebhookOnDisconnect = _F,
							WebhookOnNearby = _F,
						}
						for k, v in _pr(bq) do
							if aR[k] == nil then
								aR[k] = v
							end
						end
						local function br(bs, fn, ...)
							if type(aN.safeCall) == "function" then
								return aN.safeCall(bs, fn, ...)
							end
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bt = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. aT .. ":M03:" .. _ts(bs) .. "] " .. _ts(bt))
							end
							return ok, bt
						end
						bf.safeCall = br
						local function bs(bt, bu)
							if type(aR) == "table" and aR[bt] ~= nil then
								return aR[bt]
							end
							if aO and type(aO.Flags) == "table" and aO.Flags[bt] ~= nil then
								return aO.Flags[bt]
							end
							if
								aO
								and type(aO.Options) == "table"
								and type(aO.Options[bt]) == "table"
								and aO.Options[bt].Value ~= nil
							then
								return aO.Options[bt].Value
							end
							if
								aO
								and type(aO.Toggles) == "table"
								and type(aO.Toggles[bt]) == "table"
								and aO.Toggles[bt].Value ~= nil
							then
								return aO.Toggles[bt].Value
							end
							return bu
						end
						bf.getFlag = bs
						local function bt(bu)
							if not bu or not aO then
								return _F
							end
							local bw = aO.Options
							local bx = aO.Toggles
							return (bw == nil or bw[bu] == nil) and (bx == nil or bx[bu] == nil)
						end
						bf.isControlMissing = bt
						local function bu(bw)
							if not bw or not aO then
								return nil
							end
							if type(aO.Options) == "table" and aO.Options[bw] ~= nil then
								return aO.Options[bw]
							end
							if type(aO.Toggles) == "table" and aO.Toggles[bw] ~= nil then
								return aO.Toggles[bw]
							end
							return nil
						end
						bf.getControl = bu
						local function bw(bx, by, bz)
							if not bx then
								return nil
							end
							if type(bx.Groupboxes) == "table" then
								for _, gb in _ip(bx.Groupboxes) do
									if type(gb) == "table" and (gb.Name == by or gb.Title == by) then
										return gb
									end
								end
							end
							if type(bx.AddGroupbox) == "function" then
								return bx:AddGroupbox(by, bz)
							end
							return nil
						end
						bf.getOrCreateGroupbox = bw
						local function bx(by, bz, bA)
							if not by or type(by.AddToggle) ~= "function" or not bt(bz) then
								return bu(bz)
							end
							if aR[bz] == nil and bA and bA.Default ~= nil then
								aR[bz] = bA.Default
							end
							return by:AddToggle(bz, bA)
						end
						bf.addToggleSafe = bx
						local function by(bz, bA, bB)
							if not bz or type(bz.AddSlider) ~= "function" or not bt(bA) then
								return bu(bA)
							end
							if aR[bA] == nil and bB and bB.Default ~= nil then
								aR[bA] = bB.Default
							end
							return bz:AddSlider(bA, bB)
						end
						bf.addSliderSafe = by
						local function bz(bA, bB, bC)
							if not bA or type(bA.AddDropdown) ~= "function" or not bt(bB) then
								return bu(bB)
							end
							if aR[bB] == nil and bC and bC.Default ~= nil then
								aR[bB] = bC.Default
							end
							return bA:AddDropdown(bB, bC)
						end
						bf.addDropdownSafe = bz
						local function bA(bB, bC, bD)
							if not bB or type(bB.AddColorPicker) ~= "function" or not bt(bC) then
								return bu(bC)
							end
							if aR[bC] == nil and bD and bD.Default ~= nil then
								aR[bC] = bD.Default
							end
							return bB:AddColorPicker(bC, bD)
						end
						bf.addColorPickerSafe = bA
						local function bB(bC, bD, bE)
							if not bC or type(bC.AddInput) ~= "function" or not bt(bD) then
								return bu(bD)
							end
							if aR[bD] == nil and bE and bE.Default ~= nil then
								aR[bD] = bE.Default
							end
							return bC:AddInput(bD, bE)
						end
						bf.addInputSafe = bB
						local function bC(bD, bE)
							if not bD or type(bD.AddButton) ~= "function" then
								return nil
							end
							return bD:AddButton(bE)
						end
						bf.addButtonSafe = bC
						local function bD(bE, bF, fn)
							if not bF or type(fn) ~= "function" then
								return nil
							end
							local bG = be.ModuleConnections[bE]
							if bG then
								_pc(function()
									bG:Disconnect()
								end)
								be.ModuleConnections[bE] = nil
							end
							local ok, bH = _pc(function()
								return bF:Connect(fn)
							end)
							if ok and bH then
								be.ModuleConnections[bE] = bH
								return bH
							end
							return nil
						end
						bf.trackConn = bD
						local function bE(bF)
							local bG = be.ModuleConnections[bF]
							if bG then
								_pc(function()
									bG:Disconnect()
								end)
								be.ModuleConnections[bF] = nil
							end
						end
						bf.clearTrackedConn = bE
						local function bF(bG, fn)
							if type(fn) ~= "function" then
								return
							end
							for _, bH in _ip(S.StepHooks) do
								if type(bH) == "table" and bH.name == bG then
									bH.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = bG, fn = fn })
						end
						bf.registerStepHook = bF
						local function bG(bH, fn)
							if type(fn) ~= "function" then
								return
							end
							for _, bI in _ip(S.RenderHooks) do
								if type(bI) == "table" and bI.name == bH then
									bI.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = bH, fn = fn })
						end
						bf.registerRenderHook = bG
						local function bH(fn)
							if type(fn) == "function" then
								_tin(S.UnloadHooks, fn)
							end
						end
						bf.registerUnloadHook = bH
						local function bI()
							local ws = bc or workspace
							return ws and ws.CurrentCamera or nil
						end
						bf.getCamera = bI
						local function bJ(bK)
							local bL = bK or bd
							if not bL or not bL.Parent then
								return nil
							end
							local bM = bL.Character
							if bM and bM.Parent then
								return bM
							end
							return nil
						end
						bf.getCharacter = bJ
						local function bK(bL)
							local bM = bJ(bL)
							if not bM then
								return nil
							end
							return bM:FindFirstChildOfClass("Humanoid")
						end
						bf.getHumanoid = bK
						local function bL(bM)
							local bN = bJ(bM)
							if not bN then
								return nil
							end
							local bO = bN:FindFirstChild("HumanoidRootPart")
							if bO and bO:IsA("BasePart") then
								return bO
							end
							return bN.PrimaryPart or bN:FindFirstChild("Torso") or bN:FindFirstChild("UpperTorso")
						end
						bf.getRoot = bL
						local function bM()
							local bN = aV("gethui")
							if type(bN) == "function" then
								local ok, bO = _pc(bN)
								if ok and _tf(bO) == "Instance" then
									return bO
								end
							end
							if a9 then
								local bO = _pc(function()
									local bP = _iw("Folder")
									bP.Parent = a9
									bP:Destroy()
								end)
								if bO then
									return a9
								end
							end
							if bd then
								local pg = bd:FindFirstChildOfClass("PlayerGui")
								if pg then
									return pg
								end
							end
							return a9
						end
						bf.getGuiParent = bM
						local function bN(bO, bP, bQ, bR)
							if bs("HVNotifications", _T) == _F then
								return
							end
							if aO and type(aO.Notify) == "function" then
								_pc(function()
									aO:Notify({
										Title = _ts(bO or "Katalyst"),
										Description = _ts(bP or ""),
										Type = bQ or "Info",
										Time = _tn(bR) or 3,
									})
								end)
							end
						end
						bf.safeNotify = bN
						local function bO(bP)
							local fn = aV("setclipboard") or aV("toclipboard")
							if type(fn) == "function" then
								return _pc(fn, _ts(bP or ""))
							end
							return _F
						end
						bf.safeSetClipboard = bO
						local function bP(bQ)
							local bR = aV("isfolder")
							local bS = aV("makefolder")
							if type(bS) ~= "function" then
								return _F
							end
							local bT = ""
							for bU in _ts(bQ or ""):gmatch("[^/\\]+") do
								bT = (bT == "") and bU or (bT .. "/" .. bU)
								local bV = _F
								if type(bR) == "function" then
									local ok, bW = _pc(bR, bT)
									bV = ok and bW == _T
								end
								if not bV then
									_pc(bS, bT)
								end
							end
							return _T
						end
						bf.ensureFolder = bP
						local function bQ(bR)
							local bS = aV("isfile")
							local bT = aV("readfile")
							if type(bT) ~= "function" then
								return nil
							end
							if type(bS) == "function" then
								local bU, bV = _pc(bS, bR)
								if not bU or not bV then
									return nil
								end
							end
							local ok, bU = _pc(bT, bR)
							if ok and type(bU) == "string" then
								return bU
							end
							return nil
						end
						bf.safeReadFile = bQ
						local function bR(bS, bT)
							local bU = aV("writefile")
							if type(bU) ~= "function" then
								return _F
							end
							local bV = _ts(bS):match("^(.*)[/\\][^/\\]+$")
							if bV and bV ~= "" then
								bP(bV)
							end
							local ok = _pc(bU, bS, _ts(bT or ""))
							return ok
						end
						bf.safeWriteFile = bR
						local function bS(bT)
							local bU = aV("delfile")
							if type(bU) ~= "function" then
								return _F
							end
							return _pc(bU, bT)
						end
						bf.safeDeleteFile = bS
						local function bT()
							local bU = aV("syn")
							if type(bU) == "table" and type(bU.request) == "function" then
								return bU.request
							end
							local bV = aV("http")
							if type(bV) == "table" and type(bV.request) == "function" then
								return bV.request
							end
							local bW = aV("fluxus")
							if type(bW) == "table" and type(bW.request) == "function" then
								return bW.request
							end
							local bX = aV("request") or aV("http_request")
							if type(bX) == "function" then
								return bX
							end
							return nil
						end
						bf.getHttpRequestFn = bT
						local function bU(bV)
							local bW = bT()
							if type(bW) == "function" then
								local ok, bX = _pc(bW, bV)
								return ok, bX
							end
							return _F, "no executor request function"
						end
						bf.safeHttpRequest = bU
						local function bV(bW)
							local ok, bX = _pc(function()
								return game:HttpGet(bW)
							end)
							if ok and type(bX) == "string" then
								return _T, bX
							end
							local bY, bZ = bU({ Url = bW, Method = "GET" })
							if bY and type(bZ) == "table" and type(bZ.Body) == "string" then
								return _T, bZ.Body
							end
							return _F, nil
						end
						bf.safeHttpGet = bV
						local function bW(bX)
							local bY = {}
							for bZ in _ts(bX or ""):gmatch("[^,]+") do
								local b0 = bZ:match("^%s*(.-)%s*$"):lower()
								if b0 ~= "" then
									bY[b0] = _T
								end
							end
							return bY
						end
						bf.parseWhitelistMap = bW
						local function bX(bY)
							local s = _mx(0, _mf(_tn(bY) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						bf.formatClockShort = bX
						local function bY(bZ)
							if type(aN.getPlayerRole) == "function" then
								local ok, b0 = _pc(aN.getPlayerRole, bZ)
								if ok and type(b0) == "string" then
									return b0
								end
							end
							local b0 = bZ or bd
							if not b0 or not b0.Parent then
								return "Lobby"
							end
							local b1 = b0:GetAttribute("GameRole")
							if type(b1) == "string" and #b1 > 0 then
								return b1
							end
							local tm = b0.Team
							if tm and _tf(tm) == "Instance" then
								return tm.Name
							end
							return "Lobby"
						end
						bf.getPlayerRoleSafe = bY
						local function bZ(b0)
							if type(aN.isRunnerPlayer) == "function" then
								local ok, b1 = _pc(aN.isRunnerPlayer, b0)
								if ok then
									return b1 == _T
								end
							end
							local r = bY(b0)
							return r == "Runner" or r == "Runners"
						end
						bf.isRunnerSafe = bZ
						local function b0(b1)
							if type(aN.isCatcherPlayer) == "function" then
								local ok, b2 = _pc(aN.isCatcherPlayer, b1)
								if ok then
									return b2 == _T
								end
							end
							local r = bY(b1)
							return r == "Catcher" or r == "Catchers"
						end
						bf.isCatcherSafe = b0
						local function b1()
							local b2 = {}
							return {
								Connect = function(_, fn)
									if type(fn) ~= "function" then
										return {
											Disconnect = function()
												return _F
											end,
										}
									end
									_tin(b2, fn)
									local b3 = _T
									return {
										Disconnect = function()
											if not b3 then
												return
											end
											b3 = _F
											for i = #b2, 1, -1 do
												if b2[i] == fn then
													_trm(b2, i)
													break
												end
											end
										end,
									}
								end,
								Fire = function(_, ...)
									for _, fn in _ip(b2) do
										_pc(fn, ...)
									end
								end,
							}
						end
						bf.createPseudoSignal = b1
					end
					do
						bh.FlyBV = nil
						bh.FlyBG = nil
						bh.FlyRoot = nil
						bh.SpinAngle = 0
						bh.OrigJumpPower = nil
						bh.OrigUseJumpPower = nil
						bh.OrigGravity = nil
						bh.GlideConn = nil
						bh.InvisAttr = "_KH_OrigTrans"
						local function bq()
							if bh.FlyBV then
								_pc(function()
									bh.FlyBV:Destroy()
								end)
								bh.FlyBV = nil
							end
							if bh.FlyBG then
								_pc(function()
									bh.FlyBG:Destroy()
								end)
								bh.FlyBG = nil
							end
							bh.FlyRoot = nil
							local br = bf.getHumanoid()
							if br and not aK("RagdollToggle", _F) then
								br.PlatformStand = _F
							end
						end
						bh.stopFly = bq
						local function br(bs, bt, bu)
							aR.FlyToggle = bs == _T
							if bt ~= nil then
								aR.FlySpeed = _mc(_tn(bt) or 70, 10, 400)
							end
							if bu ~= nil then
								aR.FlyMode = _ts(bu or "Camera LookVector")
							end
							if not aR.FlyToggle then
								bq()
							end
						end
						bh.setFlyEnabled = br
						local function bs(bt, bu)
							aR.WalkSpeedToggle = bt == _T
							if bu ~= nil then
								aR.WalkSpeed = _mc(_tn(bu) or 32, 0, 500)
							end
							local bw = bf.getHumanoid()
							if not bw then
								return
							end
							if aR.WalkSpeedToggle then
								if aR.OrigWalkSpeed == nil then
									aR.OrigWalkSpeed = bw.WalkSpeed
								end
								bw.WalkSpeed = aR.WalkSpeed
							else
								local bx = _tn(bd and bd:GetAttribute("MovementSpeed")) or aR.OrigWalkSpeed or 16
								bw.WalkSpeed = bx
								aR.OrigWalkSpeed = nil
							end
						end
						bh.applyWalkSpeed = bs
						local function bt()
							if type(aR.OrigCollide) == "table" then
								for bu, bw in _pr(aR.OrigCollide) do
									if bu and bu.Parent and bu:IsA("BasePart") then
										_pc(function()
											bu.CanCollide = bw
										end)
									end
								end
								table.clear(aR.OrigCollide)
							end
						end
						bh.restoreNoclip = bt
						local function bu(bw)
							aR.InvisChar = bw == _T
							local bx = bf.getCharacter()
							if not bx then
								return _F
							end
							for _, by in _ip(bx:GetDescendants()) do
								if by:IsA("BasePart") or by:IsA("Decal") then
									if aR.InvisChar then
										if by:GetAttribute(bh.InvisAttr) == nil then
											by:SetAttribute(bh.InvisAttr, by.Transparency)
										end
										by.Transparency = 1
									else
										local bz = by:GetAttribute(bh.InvisAttr)
										if bz ~= nil then
											by.Transparency = bz
											by:SetAttribute(bh.InvisAttr, nil)
										end
									end
								end
							end
							return _T
						end
						bh.setInvisibility = bu
						local function bw(bx, by)
							aR.JumpPowerToggle = bx == _T
							if by ~= nil then
								aR.JumpPowerValue = _mc(_tn(by) or 65, 10, 300)
							end
							local bz = bf.getHumanoid()
							if not bz then
								return
							end
							if aR.JumpPowerToggle then
								if bh.OrigJumpPower == nil then
									bh.OrigJumpPower = bz.JumpPower
									bh.OrigUseJumpPower = bz.UseJumpPower
								end
								bz.UseJumpPower = _T
								bz.JumpPower = aR.JumpPowerValue
							elseif bh.OrigJumpPower ~= nil then
								bz.JumpPower = bh.OrigJumpPower
								if bh.OrigUseJumpPower ~= nil then
									bz.UseJumpPower = bh.OrigUseJumpPower
								end
								bh.OrigJumpPower = nil
								bh.OrigUseJumpPower = nil
							end
						end
						bh.applyJumpPower = bw
						local function bx(by, bz)
							aR.GravityToggle = by == _T
							if bz ~= nil then
								aR.GravityValue = _mc(_tn(bz) or 196.2, 10, 600)
							end
							local ws = bc or workspace
							if not ws then
								return
							end
							if aR.GravityToggle then
								if bh.OrigGravity == nil then
									bh.OrigGravity = ws.Gravity
								end
								ws.Gravity = aR.GravityValue
							elseif bh.OrigGravity ~= nil then
								ws.Gravity = bh.OrigGravity
								bh.OrigGravity = nil
							end
						end
						bh.applyGravity = bx
						local function by(bz)
							local bA = bf.getRoot()
							if not bA then
								bf.safeNotify("Movement", "No character root found", "Warning", 2)
								return _F
							end
							local p = _tn(bz) or 320
							bA.AssemblyLinearVelocity = _vn(math.random(-80, 80), p, math.random(-80, 80))
							return _T
						end
						bh.flingSelf = by
						local function bz()
							local bA = bf.getRoot()
							if bA then
								bA.AssemblyLinearVelocity = _V3.zero
								bA.AssemblyAngularVelocity = _V3.zero
								return _T
							end
							return _F
						end
						bh.zeroVelocity = bz
						local function bA(bB, bC)
							local bD = bf.getRoot()
							if not bD then
								return _F
							end
							local bE = nil
							if _tf(bB) == "Vector3" then
								bE = bB
							elseif _tf(bB) == "CFrame" then
								bE = bB.Position
							elseif _tf(bB) == "Instance" and bB.Parent then
								if bB:IsA("BasePart") then
									bE = bB.Position
								elseif bB:IsA("Model") then
									local bF = bB.PrimaryPart or bB:FindFirstChildWhichIsA("BasePart", _T)
									if bF then
										bE = bF.Position
									end
								end
							end
							if not bE then
								return _F
							end
							local bF = bC or _vn(0, 3, 0)
							bD.CFrame = _cf(bE + bF) * bD.CFrame.Rotation
							bD.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						bh.teleportTo = bA
						local function bB(bC, bD)
							if bh.GlideConn then
								_pc(function()
									bh.GlideConn:Disconnect()
								end)
								bh.GlideConn = nil
							end
							local bE = bf.getRoot()
							if not bE or _tf(bC) ~= "Vector3" or not aZ then
								return _F
							end
							local bF = bE.Position
							local bG = os.clock()
							local bH = _mx(0.05, _tn(bD) or 0.45)
							bh.GlideConn = aZ.Heartbeat:Connect(function()
								if not bE.Parent then
									if bh.GlideConn then
										bh.GlideConn:Disconnect()
										bh.GlideConn = nil
									end
									return
								end
								local bI = _mn((os.clock() - bG) / bH, 1)
								bE.CFrame = _cf(bF:Lerp(bC, bI)) * bE.CFrame.Rotation
								bE.AssemblyLinearVelocity = _V3.zero
								if bI >= 1 and bh.GlideConn then
									bh.GlideConn:Disconnect()
									bh.GlideConn = nil
								end
							end)
							return _T
						end
						bh.glideTo = bB
						local function bC()
							local bD = {}
							if aY then
								for _, bE in _ip(aY:GetPlayers()) do
									if bE ~= bd then
										_tin(bD, bE.Name)
									end
								end
							end
							table.sort(bD)
							if #bD == 0 then
								bD[1] = "No other players"
							end
							return bD
						end
						bh.getPlayerNames = bC
						local function bD()
							local bE = _ts(aK("TargetPlayerPick", "") or "")
							if bE == "" or bE == "No other players" or not aY then
								return nil
							end
							return aY:FindFirstChild(bE)
						end
						local function bE(dt)
							if not aK("FlyToggle", _F) then
								if bh.FlyBV or bh.FlyBG then
									bq()
								end
								return
							end
							local bF = bf.getRoot()
							local bG = bf.getHumanoid()
							local bH = bf.getCamera()
							if not bF or not bG then
								return
							end
							local bI = _ts(aK("FlyMode", "Camera LookVector"))
							local bJ = _tn(aK("FlySpeed", 70)) or 70
							local bK = _V3.zero
							local bL = bH and bH.CFrame or bF.CFrame
							if a0 then
								if bI == "MoveDirection" then
									bK = bG.MoveDirection
									if a0:IsKeyDown(Enum.KeyCode.Space) then
										bK = bK + _V3.yAxis
									end
									if a0:IsKeyDown(Enum.KeyCode.LeftControl) then
										bK = bK - _V3.yAxis
									end
								else
									if a0:IsKeyDown(Enum.KeyCode.W) then
										bK = bK + bL.LookVector
									end
									if a0:IsKeyDown(Enum.KeyCode.S) then
										bK = bK - bL.LookVector
									end
									if a0:IsKeyDown(Enum.KeyCode.D) then
										bK = bK + bL.RightVector
									end
									if a0:IsKeyDown(Enum.KeyCode.A) then
										bK = bK - bL.RightVector
									end
									if a0:IsKeyDown(Enum.KeyCode.Space) then
										bK = bK + _V3.yAxis
									end
									if a0:IsKeyDown(Enum.KeyCode.LeftControl) then
										bK = bK - _V3.yAxis
									end
								end
							end
							if bI == "CFrame" then
								bq()
								bF.AssemblyLinearVelocity = _V3.zero
								if bK.Magnitude > 0 then
									bF.CFrame = bF.CFrame + bK.Unit * bJ * (_tn(dt) or 0.016)
								end
								return
							end
							if not bh.FlyBV or bh.FlyBV.Parent ~= bF then
								bq()
								local bv = _iw("BodyVelocity")
								bv.Name = "_KH_FlyBV"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Velocity = _V3.zero
								bv.Parent = bF
								bh.FlyBV = bv
								local bg = _iw("BodyGyro")
								bg.Name = "_KH_FlyBG"
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9e4
								bg.Parent = bF
								bh.FlyBG = bg
								bh.FlyRoot = bF
								bG.PlatformStand = _T
							end
							if bH and bh.FlyBG then
								bh.FlyBG.CFrame = bH.CFrame
							end
							if bh.FlyBV then
								bh.FlyBV.Velocity = (bK.Magnitude > 0) and (bK.Unit * bJ) or _V3.zero
							end
						end
						bh._stepFly = bE
						local function bF(dt)
							local bG = bf.getCharacter()
							local bH = bf.getRoot()
							local bI = bf.getHumanoid()
							if not bG or not bH or not bI then
								return
							end
							if
								aK("WalkSpeedToggle", _F)
								and not aK("HVRunnerSpeed", _F)
								and not aK("HVCatcherSpeed", _F)
							then
								local bJ = _tn(aK("WalkSpeed", 32)) or 32
								if bI.WalkSpeed ~= bJ then
									bI.WalkSpeed = bJ
								end
							elseif not aK("HVRunnerSpeed", _F) and not aK("HVCatcherSpeed", _F) then
								local bJ = _tn(bd and bd:GetAttribute("MovementSpeed"))
								if bJ and bJ > 0 and aR.OrigWalkSpeed == nil and bI.WalkSpeed < bJ then
									bI.WalkSpeed = bJ
								end
							end
							if aK("JumpPowerToggle", _F) then
								local jp = _tn(aK("JumpPowerValue", 65)) or 65
								bI.UseJumpPower = _T
								if bI.JumpPower ~= jp then
									bI.JumpPower = jp
								end
							end
							if aK("GravityToggle", _F) then
								local ws = bc or workspace
								local bJ = _tn(aK("GravityValue", 196.2)) or 196.2
								if ws and ws.Gravity ~= bJ then
									ws.Gravity = bJ
								end
							end
							if aK("NoclipToggle", _F) then
								for _, bJ in _ip(bG:GetDescendants()) do
									if bJ:IsA("BasePart") then
										if aR.OrigCollide[bJ] == nil then
											aR.OrigCollide[bJ] = bJ.CanCollide
										end
										if bJ.CanCollide then
											bJ.CanCollide = _F
										end
									end
								end
							end
							if aK("FreezeChar", _F) then
								if not bH.Anchored then
									bH.Anchored = _T
								end
							elseif bH.Anchored and not aK("HVAutoRun", _F) then
								bH.Anchored = _F
							end
							if aK("SitChar", _F) and not bI.Sit then
								bI.Sit = _T
							end
							if aK("SpinChar", _F) then
								local bJ = _tn(aK("SpinSpeed", 24)) or 24
								bh.SpinAngle = (bh.SpinAngle + bJ * (_tn(dt) or 0.016)) % (math.pi * 2)
								bH.CFrame = _cf(bH.Position) * _ca(0, bh.SpinAngle, 0)
							end
						end
						bh._stepPhysics = bF
						if a0 and a0.JumpRequest then
							bf.trackConn("InfJumpConn", a0.JumpRequest, function()
								if aK("InfJumpToggle", _F) then
									local bG = bf.getHumanoid()
									if bG and bG.Health > 0 then
										_pc(function()
											bG:ChangeState(Enum.HumanoidStateType.Jumping)
										end)
									end
								end
							end)
						end
						if bd and bd.CharacterAdded then
							bf.trackConn("MoveCharAdded", bd.CharacterAdded, function()
								_tkw(0.25)
								if aK("InvisChar", _F) then
									bu(_T)
								end
								if aK("WalkSpeedToggle", _F) then
									bs(_T, aR.WalkSpeed)
								end
								if aK("JumpPowerToggle", _F) then
									bw(_T, aR.JumpPowerValue)
								end
							end)
						end
						if aU then
							local bG = bf.getOrCreateGroupbox(aU, "Player & Movement", "sliders")
							bf.addInputSafe(bG, "WalkSpeedInputVal", {
								Text = "WalkSpeed (e.g. 50)",
								Description = "Exact WalkSpeed override (0 - 500)",
								Default = "50",
								Placeholder = "50",
								Callback = function(bH)
									local bI = _mc(_tn(bH) or 32, 0, 500)
									aR.WalkSpeed = bI
									aR.WalkSpeedInputVal = bI
									if aR.WalkSpeedToggle then
										bs(_T, bI)
									end
								end,
							})
							bf.addButtonSafe(bG, {
								Text = "Reset speed",
								Description = "Restores native WalkSpeed",
								Callback = function()
									local bH = bf.getControl("WalkSpeedToggle")
									if bH and type(bH.SetValue) == "function" then
										bH:SetValue(_F)
									else
										bs(_F)
									end
									bf.safeNotify("Movement", "WalkSpeed restored to native", "Info", 2)
								end,
							})
							bf.addToggleSafe(bG, "FlyToggle", {
								Text = "Fly",
								Description = "Enables directional flight (WASD + Space / Ctrl)",
								Default = _F,
								Callback = function(bH)
									br(bH, aR.FlySpeed, aR.FlyMode)
								end,
							})
							bf.addSliderSafe(bG, "FlySpeed", {
								Text = "Fly Speed",
								Default = 70,
								Min = 10,
								Max = 350,
								Decimals = 0,
								Callback = function(bH)
									aR.FlySpeed = _mc(_tn(bH) or 70, 10, 350)
								end,
							})
							bf.addDropdownSafe(bG, "FlyMode", {
								Text = "Fly Mode",
								Values = { "Camera LookVector", "MoveDirection", "CFrame" },
								Default = "Camera LookVector",
								Callback = function(bH)
									aR.FlyMode = _ts(bH or "Camera LookVector")
								end,
							})
							bf.addToggleSafe(bG, "InfJumpToggle", {
								Text = "Infinite Jump",
								Description = "Allows jumping repeatedly mid-air",
								Default = _F,
								Callback = function(bH)
									aR.InfJumpToggle = bH == _T
								end,
							})
							bf.addToggleSafe(bG, "JumpPowerToggle", {
								Text = "Custom JumpPower",
								Default = _F,
								Callback = function(bH)
									bw(bH, aR.JumpPowerValue)
								end,
							})
							bf.addSliderSafe(bG, "JumpPowerValue", {
								Text = "JumpPower",
								Default = 65,
								Min = 20,
								Max = 250,
								Decimals = 0,
								Callback = function(bH)
									aR.JumpPowerValue = _mc(_tn(bH) or 65, 20, 250)
									if aR.JumpPowerToggle then
										bw(_T, aR.JumpPowerValue)
									end
								end,
							})
							bf.addToggleSafe(bG, "GravityToggle", {
								Text = "Custom Gravity",
								Default = _F,
								Callback = function(bH)
									bx(bH, aR.GravityValue)
								end,
							})
							bf.addSliderSafe(bG, "GravityValue", {
								Text = "Workspace Gravity",
								Default = 196.2,
								Min = 20,
								Max = 500,
								Decimals = 1,
								Callback = function(bH)
									aR.GravityValue = _mc(_tn(bH) or 196.2, 20, 500)
									if aR.GravityToggle then
										bx(_T, aR.GravityValue)
									end
								end,
							})
							bf.addToggleSafe(bG, "FreezeChar", {
								Text = "Freeze Character",
								Description = "Anchors your HumanoidRootPart in place",
								Default = _F,
								Callback = function(bH)
									aR.FreezeChar = bH == _T
									local bI = bf.getRoot()
									if bI then
										bI.Anchored = aR.FreezeChar
									end
								end,
							})
							bf.addToggleSafe(bG, "SitChar", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(bH)
									aR.SitChar = bH == _T
									local bI = bf.getHumanoid()
									if bI and not aR.SitChar then
										bI.Sit = _F
									end
								end,
							})
							bf.addToggleSafe(bG, "SpinChar", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(bH)
									aR.SpinChar = bH == _T
								end,
							})
							bf.addSliderSafe(bG, "SpinSpeed", {
								Text = "Spin Speed",
								Default = 24,
								Min = 2,
								Max = 80,
								Decimals = 0,
								Callback = function(bH)
									aR.SpinSpeed = _mc(_tn(bH) or 24, 2, 80)
								end,
							})
							bf.addToggleSafe(bG, "InvisChar", {
								Text = "Client Invisibility",
								Description = "Makes your local character model transparent",
								Default = _F,
								Callback = function(bH)
									bu(bH)
								end,
							})
							bf.addButtonSafe(bG, {
								Text = "Fling Self",
								Description = "Applies a random upward fling impulse",
								Callback = function()
									by(320)
								end,
							})
							bf.addButtonSafe(bG, {
								Text = "Launch Up",
								Description = "Launches character upward (Y +1400)",
								Callback = function()
									local bH = bf.getRoot()
									if bH then
										bH.AssemblyLinearVelocity =
											_vn(math.random(-30, 30), 1400, math.random(-30, 30))
									end
								end,
							})
							bf.addButtonSafe(bG, {
								Text = "Zero Velocity",
								Description = "Cancels momentum and angular spin",
								Callback = function()
									bz()
								end,
							})
							local bH = bf.getOrCreateGroupbox(aU, "Player Teleport", "navigation")
							bf.addDropdownSafe(bH, "TargetPlayerPick", {
								Text = "Target Player",
								Values = bC(),
								Default = nil,
								Callback = function(bI)
									aR.TargetPlayerPick = _ts(bI or "")
								end,
							})
							bf.addButtonSafe(bH, {
								Text = "Refresh Players",
								Callback = function()
									local bI = bf.getControl("TargetPlayerPick")
									local bJ = bC()
									if bI and type(bI.SetValues) == "function" then
										bI:SetValues(bJ)
									end
									bf.safeNotify("Teleport", _sf("%d players listed", #bJ), "Info", 2)
								end,
							})
							bf.addButtonSafe(bH, {
								Text = "Teleport To Player",
								Callback = function()
									local bI = bD()
									local bJ = bI and bf.getRoot(bI)
									if bJ then
										bA(bJ, _vn(0, 3, 0))
									else
										bf.safeNotify(
											"Teleport",
											"Select a valid player with a character",
											"Warning",
											2
										)
									end
								end,
							})
							bf.addButtonSafe(bH, {
								Text = "Teleport Behind Player",
								Description = "Places you 3 studs behind the selected player",
								Callback = function()
									local bI = bf.getRoot()
									local bJ = bD()
									local bK = bJ and bf.getRoot(bJ)
									if bI and bK then
										bI.CFrame = bK.CFrame * _cf(0, 0, 3)
										bI.AssemblyLinearVelocity = _V3.zero
									else
										bf.safeNotify(
											"Teleport",
											"Select a valid player with a character",
											"Warning",
											2
										)
									end
								end,
							})
						end
						function bh.cleanup()
							bq()
							bt()
							bs(_F)
							bw(_F)
							bx(_F)
							bu(_F)
							aR.FreezeChar = _F
							aR.SitChar = _F
							aR.SpinChar = _F
							if bh.GlideConn then
								_pc(function()
									bh.GlideConn:Disconnect()
								end)
								bh.GlideConn = nil
							end
							local bG = bf.getRoot()
							if bG and bG.Anchored then
								bG.Anchored = _F
							end
						end
					end
					bi.Table = {
						Enabled = _F,
						ShowLocalPlayer = _F,
						Distance = 2500,
						RefreshRate = 60,
						Font = "GothamBold",
						FontSize = 12,
						NearestOnly = _F,
						TargetOnly = _F,
						TargetPlayer = "",
						RoleColor = _T,
						StreamProof = _F,
						Boxes = {
							Enabled = _T,
							Type = "2D",
							Rotation = 90,
							Gradients = { Top = _cr(0, 210, 255), Bot = _cr(0, 140, 255) },
							BoxGlow = { Enabled = _F, Top = _cr(0, 210, 255), Bot = _cr(0, 140, 255), Transparency = {
								0.75,
								0.75,
							} },
							Filled = { Enabled = _F, Top = _cr(0, 210, 255), Bot = _cr(0, 140, 255), Transparency = {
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
						ArmorBar = { Enabled = _F, Top = _cr(90, 175, 255), Bot = _cr(45, 110, 210) },
						Names = { Enabled = _T, Color = _cr(0, 210, 255) },
						DistanceText = { Enabled = _T, Color = _cr(220, 230, 240) },
						Weapon = { Enabled = _F, Color = _cr(255, 215, 130) },
						Flags = { Enabled = _F, Color = _cr(185, 220, 255) },
						Chams = {
							Enabled = _T,
							FillColor = _cr(0, 210, 255),
							OutlineColor = _cr(0, 210, 255),
							FillTransparency = 0.5,
							OutlineTransparency = 0,
						},
						Tracers = { Enabled = _F, Thickness = 1.4 },
					}
					do
						local bq = {
							GothamBold = Font.fromEnum(Enum.Font.GothamBold),
							SourceSansBold = Font.fromEnum(Enum.Font.SourceSansBold),
							RobotoMono = Font.fromEnum(Enum.Font.RobotoMono),
							Code = Font.fromEnum(Enum.Font.Code),
							Arcade = Font.fromEnum(Enum.Font.Arcade),
							BuilderSans = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
							TahomaBold = Font.fromEnum(Enum.Font.SourceSansBold),
							Montserrat = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold),
						}
						local br = {
							JetBrainsMono = "https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/fonts/ttf/JetBrainsMono-Medium.ttf",
							Minecraftia = "https://raw.githubusercontent.com/i77lhm/storage/main/fonts/Minecraftia-Regular.ttf",
							["Courier Prime"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/courierprime/CourierPrime-Regular.ttf",
							["Overpass Mono"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/overpassmono/OverpassMono%5Bwght%5D.ttf",
						}
						local bs = {
							{ key = "TLH", ax = 0, ay = 0, sx = 1, sy = 0, px = 0, py = 0 },
							{ key = "TLV", ax = 0, ay = 0, sx = 0, sy = 1, px = 0, py = 0 },
							{ key = "TRH", ax = 1, ay = 0, sx = 1, sy = 0, px = 1, py = 0 },
							{ key = "TRV", ax = 1, ay = 0, sx = 0, sy = 1, px = 1, py = 0 },
							{ key = "BLH", ax = 0, ay = 1, sx = 1, sy = 0, px = 0, py = 1 },
							{ key = "BLV", ax = 0, ay = 1, sx = 0, sy = 1, px = 0, py = 1 },
							{ key = "BRH", ax = 1, ay = 1, sx = 1, sy = 0, px = 1, py = 1 },
							{ key = "BRV", ax = 1, ay = 1, sx = 0, sy = 1, px = 1, py = 1 },
						}
						local bt = { { 1, 2 }, { 1, 3 }, { 1, 5 }, { 2, 4 }, { 2, 6 }, { 3, 4 }, { 3, 7 }, { 4, 8 }, {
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
						local function bu(bw, bx)
							local by = _iw(bw)
							if type(bx) == "table" then
								local bz = bx.Parent
								for k, v in _pr(bx) do
									if k ~= "Parent" then
										_pc(function()
											by[k] = v
										end)
									end
								end
								if bz then
									by.Parent = bz
								end
							end
							return by
						end
						function bi:CreateObjects(bw, bx)
							return bu(bw, bx)
						end
						local function bw()
							local bx = bf.getCamera()
							if bx and bx.ViewportSize and bx.ViewportSize.X >= 2 and bx.ViewportSize.Y >= 2 then
								bi.ViewportSize = bx.ViewportSize
							end
						end
						local function bx()
							if bi.Holder and bi.Holder.Parent then
								return bi.Holder
							end
							local by = aV("_KH_EspLib")
							if type(by) == "table" and by ~= bi and type(by.Unload) == "function" then
								_pc(by.Unload, by)
							end
							local bz = _iw("ScreenGui")
							bz.Name = "_KH_EspLib"
							bz.IgnoreGuiInset = _T
							bz.ResetOnSpawn = _F
							bz.DisplayOrder = 5000
							_pc(function()
								bz.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
							end)
							bz.Parent = bf.getGuiParent()
							bi.Holder = bz
							aW("_KH_EspLib", bi)
							return bz
						end
						function bi:SetFont(by)
							local bz = bq[by]
							if not bz and br[by] then
								local bA = aV("isfile")
								local bB = aV("getcustomasset")
								local bC = aV("writefile")
								if type(bB) == "function" and type(bC) == "function" then
									local bD = _ts(by):gsub("[^%w]", "")
									local bE = "KatalystHub/assets/fonts/" .. bD .. ".ttf"
									local bF = "KatalystHub/assets/fonts/" .. bD .. ".font"
									local bG = type(bA) == "function" and _pc(bA, bE) and bA(bE)
									if not bG then
										local ok, bH = bf.safeHttpGet(br[by])
										if ok and bH and #bH > 1024 then
											bf.safeWriteFile(bE, bH)
											bG = _T
										end
									end
									if bG and a4 then
										local bH, bI = _pc(bB, bE)
										if bH and bI then
											local bJ = a4:JSONEncode({
												name = by,
												faces = { { name = "Regular", weight = 500, style = "normal", assetId = bI } },
											})
											bf.safeWriteFile(bF, bJ)
											local bK, bL = _pc(bB, bF)
											if bK and bL then
												local bM, bN =
													_pc(Font.new, bL, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
												if bM and bN then
													bz = bN
													bq[by] = bN
												end
											end
										end
									end
								end
							end
							if not bz then
								bz = Font.fromEnum(Enum.Font.GothamBold)
							end
							bi.EspFont = bz
							if bi.Holder then
								for _, bA in _ip(bi.Holder:GetDescendants()) do
									if bA:IsA("TextLabel") then
										_pc(function()
											bA.FontFace = bz
										end)
									end
								end
							end
						end
						local function by(bz)
							if type(bz.Lines3D) == "table" then
								for _, ln in _ip(bz.Lines3D) do
									_pc(function()
										ln.Visible = _F
										ln:Remove()
									end)
								end
								bz.Lines3D = nil
							end
						end
						local function bz(bA)
							if bA.DrawBox then
								_pc(function()
									bA.DrawBox.Visible = _F
									bA.DrawBox:Remove()
								end)
								bA.DrawBox = nil
							end
							if bA.DrawOutline then
								_pc(function()
									bA.DrawOutline.Visible = _F
									bA.DrawOutline:Remove()
								end)
								bA.DrawOutline = nil
							end
							if bA.DrawText then
								_pc(function()
									bA.DrawText.Visible = _F
									bA.DrawText:Remove()
								end)
								bA.DrawText = nil
							end
							if bA.DrawTracer then
								_pc(function()
									bA.DrawTracer.Visible = _F
									bA.DrawTracer:Remove()
								end)
								bA.DrawTracer = nil
							end
						end
						local function bA(bB)
							if type(bB.Lines3D) == "table" and #bB.Lines3D == 12 then
								return bB.Lines3D
							end
							by(bB)
							local bC = aV("Drawing")
							if type(bC) ~= "table" or type(bC.new) ~= "function" then
								return nil
							end
							local bD = {}
							for i = 1, 12 do
								local ok, ln = _pc(bC.new, "Line")
								if not ok or not ln then
									for _, bE in _ip(bD) do
										_pc(function()
											bE.Visible = _F
											bE:Remove()
										end)
									end
									return nil
								end
								ln.Thickness = 1.5
								ln.Transparency = 1
								ln.Visible = _F
								bD[i] = ln
							end
							bB.Lines3D = bD
							return bD
						end
						local function bB(bC)
							if bC.DrawTracer then
								return bC.DrawTracer
							end
							local bD = aV("Drawing")
							if type(bD) ~= "table" or type(bD.new) ~= "function" then
								return nil
							end
							local ok, ln = _pc(bD.new, "Line")
							if ok and ln then
								ln.Thickness = 1.4
								ln.Transparency = 0.9
								ln.Visible = _F
								bC.DrawTracer = ln
								return ln
							end
							return nil
						end
						local function bC(bD)
							local bE = aV("Drawing")
							if type(bE) ~= "table" or type(bE.new) ~= "function" then
								return _F
							end
							if not bD.DrawOutline then
								local bF, bG = _pc(bE.new, "Square")
								if bF and bG then
									bG.Thickness = 3
									bG.Filled = _F
									bG.Color = _cn(0, 0, 0)
									bG.Transparency = 0.75
									bG.Visible = _F
									bD.DrawOutline = bG
								end
							end
							if not bD.DrawBox then
								local bF, sq = _pc(bE.new, "Square")
								if bF and sq then
									sq.Thickness = 1.4
									sq.Filled = _F
									sq.Transparency = 1
									sq.Visible = _F
									bD.DrawBox = sq
								end
							end
							if not bD.DrawText then
								local bF, tx = _pc(bE.new, "Text")
								if bF and tx then
									tx.Size = 13
									tx.Center = _T
									tx.Outline = _T
									tx.Visible = _F
									bD.DrawText = tx
								end
							end
							return bD.DrawBox ~= nil
						end
						function bi:InitEsp(bD)
							local bE = bx()
							local bF = bD.Objects
							bF.TargetHolder = bu(
								"Frame",
								{
									Parent = bE,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							bF.TopHolder = bu(
								"Frame",
								{
									Parent = bF.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bF.BottomHolder = bu(
								"Frame",
								{
									Parent = bF.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bF.LeftHolder = bu(
								"Frame",
								{
									Parent = bF.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bF.RightHolder = bu(
								"Frame",
								{
									Parent = bF.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(1, 5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bF.TopTextHolder = bu(
								"Frame",
								{
									Parent = bF.TopHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bF.BottomTextHolder = bu(
								"Frame",
								{
									Parent = bF.BottomHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bu(
								"UIListLayout",
								{ Parent = bF.BottomHolder, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(
									0,
									2
								) }
							)
							bu(
								"UIListLayout",
								{
									Parent = bF.BottomTextHolder,
									SortOrder = Enum.SortOrder.LayoutOrder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
								}
							)
							bF.RightTextHolder = bu(
								"Frame",
								{
									Parent = bF.RightHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							bu(
								"UIListLayout",
								{ Parent = bF.RightTextHolder, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(
									0,
									1
								) }
							)
							bF.LeftBarHolder = bu(
								"Frame",
								{
									Parent = bF.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _un(0, 0, 1, 0),
									BorderSizePixel = 0,
								}
							)
							bu(
								"UIListLayout",
								{
									Parent = bF.LeftBarHolder,
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									SortOrder = Enum.SortOrder.LayoutOrder,
									Padding = UDim.new(0, 2),
								}
							)
							bF.BoxOutlineHolder = bu(
								"Frame",
								{
									Parent = bF.TargetHolder,
									BackgroundTransparency = 1,
									Position = _uo(-1, -1),
									Size = _un(1, 2, 1, 2),
									BorderSizePixel = 0,
									ZIndex = 2,
								}
							)
							bF.BoxOutline = bu(
								"UIStroke",
								{
									Parent = bF.BoxOutlineHolder,
									Thickness = 2.5,
									Color = _cn(0, 0, 0),
									Transparency = 0.25,
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bF.BoxInlineHolder = bu(
								"Frame",
								{
									Parent = bF.TargetHolder,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _us(1, 1),
									BorderSizePixel = 0,
									ZIndex = 3,
								}
							)
							bF.BoxInline = bu(
								"UIStroke",
								{
									Parent = bF.BoxInlineHolder,
									Thickness = 1.2,
									Color = _cn(1, 1, 1),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bF.BoxInlineGradient = bu("UIGradient", { Parent = bF.BoxInline, Rotation = 90 })
							bF.BoxFill = bu(
								"Frame",
								{
									Parent = bF.TargetHolder,
									Visible = _F,
									BackgroundColor3 = _cn(1, 1, 1),
									BackgroundTransparency = 0.5,
									Size = _us(1, 1),
									BorderSizePixel = 0,
									ZIndex = 1,
								}
							)
							bF.BoxFillGradient = bu("UIGradient", { Parent = bF.BoxFill, Rotation = 90 })
							bF.BoxGlow = bu(
								"ImageLabel",
								{
									Parent = bF.TargetHolder,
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
							bF.BoxGlowGradient = bu("UIGradient", { Parent = bF.BoxGlow, Rotation = 90 })
							bF.CornerHolder = bu(
								"Frame",
								{
									Parent = bF.TargetHolder,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _us(1, 1),
									BorderSizePixel = 0,
									ZIndex = 4,
								}
							)
							bF.CornerLines = {}
							for _, bG in _ip(bs) do
								local bH = bu(
									"Frame",
									{
										Parent = bF.CornerHolder,
										AnchorPoint = _v2(bG.ax, bG.ay),
										Position = _us(bG.px, bG.py),
										Size = _uo(1, 1),
										BackgroundColor3 = _cn(1, 1, 1),
										BorderSizePixel = 0,
									}
								)
								bu(
									"UIStroke",
									{ Parent = bH, Thickness = 1, Color = _cn(0, 0, 0), Transparency = 0.35 }
								)
								bF.CornerLines[bG.key] = { frame = bH, spec = bG }
							end
							bF.ArmorBarOutline = bu(
								"Frame",
								{
									Parent = bF.LeftBarHolder,
									LayoutOrder = 1,
									Visible = _F,
									BackgroundColor3 = _cn(0, 0, 0),
									BackgroundTransparency = 0.25,
									Size = _un(0, 4, 1, 0),
									BorderSizePixel = 0,
								}
							)
							bF.ArmorBar = bu(
								"Frame",
								{
									Parent = bF.ArmorBarOutline,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, 1, 1, -1),
									Size = _un(1, -2, 1, -2),
									BackgroundColor3 = _cn(1, 1, 1),
									BorderSizePixel = 0,
								}
							)
							bF.ArmorBarGradient = bu("UIGradient", { Parent = bF.ArmorBar, Rotation = -90 })
							bF.HealthBarOutline = bu(
								"Frame",
								{
									Parent = bF.LeftBarHolder,
									LayoutOrder = 2,
									Visible = _T,
									BackgroundColor3 = _cn(0, 0, 0),
									BackgroundTransparency = 0.25,
									Size = _un(0, 4, 1, 0),
									BorderSizePixel = 0,
								}
							)
							bF.HealthBar = bu(
								"Frame",
								{
									Parent = bF.HealthBarOutline,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, 1, 1, -1),
									Size = _un(1, -2, 1, -2),
									BackgroundColor3 = _cn(1, 1, 1),
									BorderSizePixel = 0,
								}
							)
							bF.HealthBarGradient = bu("UIGradient", { Parent = bF.HealthBar, Rotation = -90 })
							bF.HealthBarText = bu(
								"TextLabel",
								{
									Parent = bF.HealthBarOutline,
									Visible = _F,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0.5),
									Position = _un(0, -3, 0, 0),
									Size = _uo(36, 12),
									FontFace = bi.EspFont,
									TextSize = 10,
									TextXAlignment = Enum.TextXAlignment.Right,
									TextColor3 = _cn(1, 1, 1),
									TextStrokeTransparency = 0.2,
									Text = "100",
								}
							)
							bF.NameLabel = bu(
								"TextLabel",
								{
									Parent = bF.TopTextHolder,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 14),
									FontFace = bi.EspFont,
									TextSize = 12,
									TextColor3 = _cn(1, 1, 1),
									TextStrokeTransparency = 0.2,
									Text = _ts(bD.DisplayName or ""),
								}
							)
							bF.DistLabel = bu(
								"TextLabel",
								{
									Parent = bF.BottomTextHolder,
									LayoutOrder = 1,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 12),
									FontFace = bi.EspFont,
									TextSize = 11,
									TextColor3 = _cr(220, 230, 240),
									TextStrokeTransparency = 0.25,
									Text = "0m",
								}
							)
							bF.WeaponLabel = bu(
								"TextLabel",
								{
									Parent = bF.BottomTextHolder,
									LayoutOrder = 2,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 12),
									FontFace = bi.EspFont,
									TextSize = 11,
									TextColor3 = _cr(255, 215, 130),
									TextStrokeTransparency = 0.25,
									Text = "",
								}
							)
							bF.FlagsLabel = bu(
								"TextLabel",
								{
									Parent = bF.RightTextHolder,
									LayoutOrder = 1,
									Visible = _F,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									FontFace = bi.EspFont,
									TextSize = 10,
									TextXAlignment = Enum.TextXAlignment.Left,
									TextYAlignment = Enum.TextYAlignment.Top,
									TextColor3 = _cr(185, 220, 255),
									TextStrokeTransparency = 0.25,
									Text = "",
								}
							)
						end
						function bi:RemoveTarget(bD)
							local bE = bi.Cache[bD]
							if not bE then
								return
							end
							for _, bF in _pr(bE.Conns or {}) do
								_pc(function()
									bF:Disconnect()
								end)
							end
							if type(bE.Conns) == "table" then
								table.clear(bE.Conns)
							end
							if bE.Objects then
								if bE.Objects.Highlight then
									_pc(function()
										bE.Objects.Highlight:Destroy()
									end)
								end
								if bE.Objects.TargetHolder then
									_pc(function()
										bE.Objects.TargetHolder:Destroy()
									end)
								end
								by(bE.Objects)
								bz(bE.Objects)
								table.clear(bE.Objects)
							end
							bi.Cache[bD] = nil
						end
						local function bD(bE)
							local bF = bE.Objects
							if not bF then
								return
							end
							if bF.TargetHolder and bF.TargetHolder.Visible then
								bF.TargetHolder.Visible = _F
							end
							if bF.Highlight then
								bF.Highlight.Enabled = _F
							end
							if bF.Lines3D then
								for _, ln in _ip(bF.Lines3D) do
									ln.Visible = _F
								end
							end
							if bF.DrawBox then
								bF.DrawBox.Visible = _F
							end
							if bF.DrawOutline then
								bF.DrawOutline.Visible = _F
							end
							if bF.DrawText then
								bF.DrawText.Visible = _F
							end
							if bF.DrawTracer then
								bF.DrawTracer.Visible = _F
							end
						end
						bi._hideEntry = bD
						local function bE(bF, bG)
							local bH = bG.Boxes or bi.Table.Boxes
							local bI = bF.CustomGradTop or (bH.Gradients and bH.Gradients.Top) or _cn(1, 1, 1)
							local bJ = bF.CustomGradBot or (bH.Gradients and bH.Gradients.Bot) or bI
							if bi.Table.RoleColor and _tf(bF.Player) == "Instance" and bF.Player:IsA("Player") then
								if bf.isCatcherSafe(bF.Player) then
									local c = aK("CatcherESPColor", _cr(255, 85, 85))
									if _tf(c) == "Color3" then
										return c, c
									end
								elseif bf.isRunnerSafe(bF.Player) then
									local r = aK("RunnerESPColor", _cr(80, 235, 145))
									if _tf(r) == "Color3" then
										return r, r
									end
								end
							end
							return bI, bJ
						end
						local function bF(bG, bH, x, y, w, h, bI, bJ)
							local bK = bG.Objects
							if bK.TargetHolder then
								bK.TargetHolder.Visible = _F
							end
							if bK.Highlight then
								bK.Highlight.Enabled = _F
							end
							by(bK)
							if not bC(bK) then
								return
							end
							if bK.DrawOutline then
								bK.DrawOutline.Position = _v2(x, y)
								bK.DrawOutline.Size = _v2(w, h)
								bK.DrawOutline.Visible = bH.Boxes.Enabled == _T
							end
							if bK.DrawBox then
								bK.DrawBox.Position = _v2(x, y)
								bK.DrawBox.Size = _v2(w, h)
								bK.DrawBox.Color = bJ
								bK.DrawBox.Visible = bH.Boxes.Enabled == _T
							end
							if bK.DrawText then
								local bL = (_tf(bG.Player) == "Instance" and bG.Player:IsA("Player"))
										and (" [" .. bf.getPlayerRoleSafe(bG.Player) .. "]")
									or ""
								bK.DrawText.Text = _sf("%s%s (%dm)", _ts(bG.DisplayName or ""), bL, _mf(bI))
								bK.DrawText.Position = _v2(x + w * 0.5, y - 16)
								bK.DrawText.Color = bJ
								bK.DrawText.Size = _tn(aK("ESPFontSize", 12)) or 12
								bK.DrawText.Visible = (bH.Names and bH.Names.Enabled) == _T
							end
						end
						local function bG(bH, bI, x, y, w, h, bJ, bK)
							local bL = bH.Objects
							local bM, bN = bE(bH, bI)
							if bi.Table.Tracers.Enabled then
								local tr = bB(bL)
								if tr then
									local vp = bi.ViewportSize
									tr.From = _v2(vp.X * 0.5, vp.Y)
									tr.To = _v2(x + w * 0.5, y + h)
									tr.Color = bM
									tr.Thickness = _tn(bi.Table.Tracers.Thickness) or 1.4
									tr.Visible = _T
								end
							elseif bL.DrawTracer then
								bL.DrawTracer.Visible = _F
							end
							if bi.Table.StreamProof then
								bF(bH, bI, x, y, w, h, bJ, bM)
								return
							end
							if bL.DrawBox then
								bL.DrawBox.Visible = _F
							end
							if bL.DrawOutline then
								bL.DrawOutline.Visible = _F
							end
							if bL.DrawText then
								bL.DrawText.Visible = _F
							end
							local th = bL.TargetHolder
							if not th then
								return
							end
							th.Visible = _T
							if bH.LastX ~= x or bH.LastY ~= y then
								bH.LastX = x
								bH.LastY = y
								th.Position = _uo(x, y)
							end
							if bH.LastW ~= w or bH.LastH ~= h then
								bH.LastW = w
								bH.LastH = h
								th.Size = _uo(w, h)
							end
							local bO = bI.Boxes or bi.Table.Boxes
							local bP = bO.Enabled == _T
							local bQ = bO.Type or "2D"
							if bP and bQ == "2D" then
								bL.BoxOutlineHolder.Visible = _T
								bL.BoxInlineHolder.Visible = _T
								bL.CornerHolder.Visible = _F
								by(bL)
								if bH.LastGradTop ~= bM or bH.LastGradBot ~= bN then
									bH.LastGradTop = bM
									bH.LastGradBot = bN
									bL.BoxInlineGradient.Color = ColorSequence.new(bM, bN)
								end
								bL.BoxInlineGradient.Rotation = _tn(bO.Rotation) or 90
							elseif bP and bQ == "Corner" then
								bL.BoxOutlineHolder.Visible = _F
								bL.BoxInlineHolder.Visible = _F
								bL.CornerHolder.Visible = _T
								by(bL)
								local cw = _mx(3, _mf(w * 0.28))
								local ch = _mx(3, _mf(h * 0.28))
								for _, bR in _pr(bL.CornerLines) do
									bR.frame.BackgroundColor3 = bM
									bR.frame.Size = (bR.spec.sx == 1) and _uo(cw, 1) or _uo(1, ch)
								end
							elseif bP and bQ == "3D" then
								bL.BoxOutlineHolder.Visible = _F
								bL.BoxInlineHolder.Visible = _F
								bL.CornerHolder.Visible = _F
								local bR = bA(bL)
								if bR and bK then
									for i, bS in _ip(bt) do
										local c1 = bK[bS[1]]
										local c2 = bK[bS[2]]
										local ln = bR[i]
										if c1 and c2 and c1.vp.Z > 0 and c2.vp.Z > 0 then
											ln.From = _v2(c1.vp.X, c1.vp.Y)
											ln.To = _v2(c2.vp.X, c2.vp.Y)
											ln.Color = bM
											ln.Visible = _T
										else
											ln.Visible = _F
										end
									end
								end
							else
								bL.BoxOutlineHolder.Visible = _F
								bL.BoxInlineHolder.Visible = _F
								bL.CornerHolder.Visible = _F
								by(bL)
							end
							local bR = bO.Filled
							if bP and bR and bR.Enabled then
								bL.BoxFill.Visible = _T
								local t1 = (bR.Transparency and bR.Transparency[1]) or 0.9
								local t2 = (bR.Transparency and bR.Transparency[2]) or 0.65
								bL.BoxFillGradient.Color = ColorSequence.new(bM, bN)
								bL.BoxFillGradient.Transparency = NumberSequence.new(t1, t2)
								bL.BoxFill.BackgroundTransparency = 0
							else
								bL.BoxFill.Visible = _F
							end
							local bS = bO.BoxGlow
							if bP and bS and bS.Enabled then
								bL.BoxGlow.Visible = _T
								local bT = (bS.Transparency and bS.Transparency[1]) or 0.75
								local bU = (bS.Transparency and bS.Transparency[2]) or 0.75
								bL.BoxGlowGradient.Color = ColorSequence.new(bM, bN)
								bL.BoxGlowGradient.Transparency = NumberSequence.new(bT, bU)
							else
								bL.BoxGlow.Visible = _F
							end
							local bT = bI.HealthBar or bi.Table.HealthBar
							if bT and bT.Enabled and not bH.Static then
								bL.HealthBarOutline.Visible = _T
								local bU = _mc((bH.Health or 0) / _mx(1, bH.MaxHealth or 100), 0, 1)
								bL.HealthBar.Size = _un(1, -2, bU, _mf(-2 * bU))
								bL.HealthBarGradient.Color = ColorSequence.new({
									ColorSequenceKeypoint.new(0, bT.Low),
									ColorSequenceKeypoint.new(0.5, bT.Mid),
									ColorSequenceKeypoint.new(1, bT.High),
								})
								local bV = _mf(bH.Health or 0)
								if bT.ShowText and bU < 0.99 then
									bL.HealthBarText.Visible = _T
									bL.HealthBarText.Text = _ts(bV)
									bL.HealthBarText.Position = _un(0, -3, 1 - bU, 0)
								else
									bL.HealthBarText.Visible = _F
								end
							else
								bL.HealthBarOutline.Visible = _F
							end
							local bU = bI.ArmorBar or bi.Table.ArmorBar
							if bU and bU.Enabled and (bH.MaxArmor or 0) > 0 and (bH.Armor or 0) > 0 then
								bL.ArmorBarOutline.Visible = _T
								local bV = _mc(bH.Armor / _mx(1, bH.MaxArmor), 0, 1)
								bL.ArmorBar.Size = _un(1, -2, bV, _mf(-2 * bV))
								bL.ArmorBarGradient.Color = ColorSequence.new(bU.Bot, bU.Top)
							else
								bL.ArmorBarOutline.Visible = _F
							end
							local bV = _mc(_tn(aK("ESPFontSize", 12)) or 12, 9, 22)
							local bW = bI.Names or bi.Table.Names
							if bW and bW.Enabled then
								bL.NameLabel.Visible = _T
								bL.NameLabel.TextSize = bV
								local bX = (_tf(bH.Player) == "Instance" and bH.Player:IsA("Player"))
										and (" [" .. bf.getPlayerRoleSafe(bH.Player) .. "]")
									or ""
								bL.NameLabel.Text = _ts(bH.DisplayName or "") .. bX
								bL.NameLabel.TextColor3 = bM
							else
								bL.NameLabel.Visible = _F
							end
							local bX = bI.DistanceText or bi.Table.DistanceText
							if bX and bX.Enabled then
								bL.DistLabel.Visible = _T
								bL.DistLabel.TextSize = _mx(9, bV - 1)
								bL.DistLabel.Text = _ts(_mf(bJ)) .. "m"
								bL.DistLabel.TextColor3 = bX.Color or _cr(220, 230, 240)
							else
								bL.DistLabel.Visible = _F
							end
							local bY = bI.Weapon or bi.Table.Weapon
							if bY and bY.Enabled and bH.CurrentTool and bH.CurrentTool ~= "" then
								bL.WeaponLabel.Visible = _T
								bL.WeaponLabel.Text = "[" .. _ts(bH.CurrentTool) .. "]"
								bL.WeaponLabel.TextColor3 = bY.Color or _cr(255, 215, 130)
							else
								bL.WeaponLabel.Visible = _F
							end
							local bZ = bI.Flags or bi.Table.Flags
							if bZ and bZ.Enabled and not bH.Static then
								local b0 = {}
								if bH.JumpActive then
									_tin(b0, "JUMP")
								end
								if bH.FallingActive then
									_tin(b0, "AIR")
								end
								if bH.SwimmingActive then
									_tin(b0, "SWIM")
								end
								if bH.WalkActive and #b0 == 0 then
									_tin(b0, "RUN")
								end
								if _tf(bH.Character) == "Instance" and bH.Character:GetAttribute("Ragdolled") == _T then
									_tin(b0, "DOWN")
								end
								if #b0 > 0 then
									bL.FlagsLabel.Visible = _T
									bL.FlagsLabel.Text = _tcc(b0, "\n")
									bL.FlagsLabel.TextColor3 = bZ.Color or _cr(185, 220, 255)
								else
									bL.FlagsLabel.Visible = _F
								end
							else
								bL.FlagsLabel.Visible = _F
							end
							local b0 = bI.Chams or bi.Table.Chams
							local b1 = bH.Character
							if b0 and b0.Enabled and _tf(b1) == "Instance" and b1.Parent then
								if not bL.Highlight or bL.Highlight.Parent ~= b1 then
									if bL.Highlight then
										_pc(function()
											bL.Highlight:Destroy()
										end)
									end
									local hl = _iw("Highlight")
									hl.Name = "_KH_EspLibCham"
									hl.Adornee = b1
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.Parent = b1
									bL.Highlight = hl
								end
								bL.Highlight.Enabled = _T
								bL.Highlight.FillColor = bM
								bL.Highlight.OutlineColor = bM
								bL.Highlight.FillTransparency = _tn(b0.FillTransparency) or 0.5
								bL.Highlight.OutlineTransparency = _tn(b0.OutlineTransparency) or 0
							elseif bL.Highlight then
								_pc(function()
									bL.Highlight:Destroy()
								end)
								bL.Highlight = nil
							end
						end
						bi._updateEntryVisuals = bG
						bi._updateViewportCache = bw
					end
					do
						function bi:AddTarget(bq)
							if not bq then
								return
							end
							if bq == bd and not bi.Table.ShowLocalPlayer then
								return
							end
							if bi.Cache[bq] then
								return
							end
							local br = {
								Player = bq,
								Objects = {},
								Conns = {},
								Character = nil,
								RootPart = nil,
								Humanoid = nil,
								Children = nil,
								Health = 100,
								MaxHealth = 100,
								Armor = 0,
								MaxArmor = 100,
								CurrentTool = nil,
								Alive = _F,
								DisplayName = bq.DisplayName or bq.Name or "Target",
								Static = bq.Static == _T,
								Cfg = nil,
								WalkActive = _F,
								JumpActive = _F,
								FallingActive = _F,
								SwimmingActive = _F,
								CustomGradTop = nil,
								CustomGradBot = nil,
							}
							local function bs(bt)
								if br.Conns.HealthChanged then
									_pc(function()
										br.Conns.HealthChanged:Disconnect()
									end)
									br.Conns.HealthChanged = nil
								end
								if br.Conns.MaxHealthChanged then
									_pc(function()
										br.Conns.MaxHealthChanged:Disconnect()
									end)
									br.Conns.MaxHealthChanged = nil
								end
								if not bt then
									br.Health = 0
									br.MaxHealth = 100
									br.Alive = _F
									return
								end
								br.Health = bt.Health
								br.MaxHealth = _mx(1, bt.MaxHealth)
								br.Alive = bt.Health > 0
								br.Conns.HealthChanged = bt:GetPropertyChangedSignal("Health"):Connect(function()
									br.Health = bt.Health
									br.Alive = bt.Health > 0
								end)
								br.Conns.MaxHealthChanged = bt:GetPropertyChangedSignal("MaxHealth"):Connect(function()
									br.MaxHealth = _mx(1, bt.MaxHealth)
								end)
							end
							local function bt(bu)
								if br.Conns.StateChanged then
									_pc(function()
										br.Conns.StateChanged:Disconnect()
									end)
									br.Conns.StateChanged = nil
								end
								if not bu then
									br.WalkActive = _F
									br.JumpActive = _F
									br.FallingActive = _F
									br.SwimmingActive = _F
									return
								end
								local function bw(st)
									br.WalkActive = (
										st == Enum.HumanoidStateType.Running
										or st == Enum.HumanoidStateType.RunningNoPhysics
									)
									br.JumpActive = (st == Enum.HumanoidStateType.Jumping)
									br.FallingActive = (st == Enum.HumanoidStateType.Freefall)
									br.SwimmingActive = (st == Enum.HumanoidStateType.Swimming)
								end
								if bu and type(bu.GetState) == "function" then
									_pc(function()
										bw(bu:GetState())
									end)
								end
								if bu and bu.StateChanged then
									br.Conns.StateChanged = bu.StateChanged:Connect(function(_, bx)
										bw(bx)
									end)
								end
							end
							local function bu(bw)
								if br.Conns.ToolAdded then
									_pc(function()
										br.Conns.ToolAdded:Disconnect()
									end)
									br.Conns.ToolAdded = nil
								end
								if br.Conns.ToolRemoved then
									_pc(function()
										br.Conns.ToolRemoved:Disconnect()
									end)
									br.Conns.ToolRemoved = nil
								end
								br.CurrentTool = nil
								if not bw then
									return
								end
								for _, ch in _ip(bw:GetChildren()) do
									if ch:IsA("Tool") then
										br.CurrentTool = ch.Name
										break
									end
								end
								br.Conns.ToolAdded = bw.ChildAdded:Connect(function(ch)
									if ch:IsA("Tool") then
										br.CurrentTool = ch.Name
									end
								end)
								br.Conns.ToolRemoved = bw.ChildRemoved:Connect(function(ch)
									if ch:IsA("Tool") then
										local bx = bw:FindFirstChildOfClass("Tool")
										br.CurrentTool = bx and bx.Name or nil
									end
								end)
							end
							local function bw(bx)
								br.Character = bx
								br.RootPart = nil
								br.Humanoid = nil
								if not bx then
									br.Alive = _F
									return
								end
								_tks(function()
									local by = bx:FindFirstChild("HumanoidRootPart")
										or bx:WaitForChild("HumanoidRootPart", 5)
									local bz = bx:FindFirstChildOfClass("Humanoid") or bx:WaitForChild("Humanoid", 5)
									if br.Character ~= bx then
										return
									end
									if not by and bx:IsA("Model") then
										by = bx.PrimaryPart or bx:FindFirstChildWhichIsA("BasePart")
									elseif not by and bx:IsA("BasePart") then
										by = bx
									end
									br.RootPart = by
									br.Humanoid = bz
									bu(bx)
									if bz then
										bs(bz)
										bt(bz)
									elseif br.Static then
										br.Health = 100
										br.MaxHealth = 100
										br.Alive = _T
									end
								end)
							end
							bi:InitEsp(br)
							bi.Cache[bq] = br
							if bq.CharacterAdded and type(bq.CharacterAdded.Connect) == "function" then
								br.Conns.CharAdded = bq.CharacterAdded:Connect(bw)
							end
							if bq.Character then
								task.defer(bw, bq.Character)
							end
						end
						function bi:CalculateBox(bq)
							local br = bf.getCamera()
							if not br then
								return _F
							end
							local bs = bq.Character
							local bt = bq.RootPart
							if not bt or not bt.Parent then
								if _tf(bs) == "Instance" then
									if bs:IsA("Model") then
										bt = bs:FindFirstChild("HumanoidRootPart")
											or bs.PrimaryPart
											or bs:FindFirstChildWhichIsA("BasePart")
									elseif bs:IsA("BasePart") then
										bt = bs
									end
									bq.RootPart = bt
								end
							end
							if not bt or not bt.Parent then
								return _F
							end
							local bu = bt.Position
							local bw = (br.CFrame.Position - bu).Magnitude
							if bw > (bi.Table.Distance or 2500) then
								return _F
							end
							local bx = _vn(2, 3, 1.5)
							local by = bt.CFrame
							if _tf(bs) == "Instance" and bs:IsA("Model") then
								local bz, cf, sz = _pc(bs.GetBoundingBox, bs)
								if bz and cf and sz then
									by = cf
									bx =
										_vn(_mc(sz.X * 0.5, 1.1, 6), _mc(sz.Y * 0.5, 2.0, 7.5), _mc(sz.Z * 0.5, 1.0, 6))
								end
							elseif _tf(bs) == "Instance" and bs:IsA("BasePart") then
								local sz = bs.Size
								bx = _vn(_mx(0.6, sz.X * 0.5), _mx(0.6, sz.Y * 0.5), _mx(0.6, sz.Z * 0.5))
							end
							local bz, bA = math.huge, math.huge
							local bB, bC = -math.huge, -math.huge
							local bD = _F
							local bE = {}
							for ix = -1, 1, 2 do
								for iy = -1, 1, 2 do
									for iz = -1, 1, 2 do
										local bF = by:PointToWorldSpace(_vn(bx.X * ix, bx.Y * iy, bx.Z * iz))
										local vp, bG = br:WorldToViewportPoint(bF)
										if vp.Z > 0 then
											bD = bD or bG
											if vp.X < bz then
												bz = vp.X
											end
											if vp.Y < bA then
												bA = vp.Y
											end
											if vp.X > bB then
												bB = vp.X
											end
											if vp.Y > bC then
												bC = vp.Y
											end
										end
										_tin(bE, { vp = vp, onScreen = bG })
									end
								end
							end
							if not bD or bz == math.huge then
								return _F
							end
							local w = _mx(4, _mf(bB - bz + 0.5))
							local h = _mx(6, _mf(bC - bA + 0.5))
							local x = _mf(bz + 0.5)
							local y = _mf(bA + 0.5)
							return _T, x, y, w, h, bw, bE
						end
						function bi:SyncFromFlags()
							local t = bi.Table
							t.Enabled = aK("PlayerESPEnabled", _F) == _T
							t.ShowLocalPlayer = aK("ShowLocalESP", _F) == _T
							t.RoleColor = aK("RoleColorESP", _T) == _T
							t.NearestOnly = aK("ESPNearestOnly", _F) == _T
							t.TargetOnly = aK("ESPTargetOnly", _F) == _T
							t.TargetPlayer = _ts(aK("ESPTargetPlayer", "") or "")
							t.Distance = _tn(aK("ESPMaxDistance", 2500)) or 2500
							t.StreamProof = aK("StreamProofESP", _F) == _T
							local bq = aK("PlayerESPColor", _cr(0, 210, 255))
							if _tf(bq) ~= "Color3" then
								bq = _cr(0, 210, 255)
							end
							local br = aK("BoxTopColor", bq)
							local bs = aK("BoxBotColor", bq)
							t.Boxes.Enabled = aK("ESPBoxes", _T) == _T
							t.Boxes.Type = _ts(aK("BoxType", "2D") or "2D")
							t.Boxes.Gradients.Top = _tf(br) == "Color3" and br or bq
							t.Boxes.Gradients.Bot = _tf(bs) == "Color3" and bs or bq
							t.Boxes.BoxGlow.Enabled = aK("ESPGlow", _F) == _T
							t.Boxes.BoxGlow.Transparency =
								{ _tn(aK("GlowT1", 0.75)) or 0.75, _tn(aK("GlowT2", 0.75)) or 0.75 }
							t.Boxes.Filled.Enabled = aK("BoxFill", _F) == _T
							t.Names.Enabled = aK("ESPShowName", _T) == _T
							t.Names.Color = bq
							t.HealthBar.Enabled = aK("ESPShowHP", _T) == _T
							t.DistanceText.Enabled = aK("ESPShowDist", _T) == _T
							t.Weapon.Enabled = aK("ESPShowWeapon", _F) == _T
							t.ArmorBar.Enabled = aK("ESPArmorBar", _F) == _T
							t.Flags.Enabled = aK("ESPShowFlags", _F) == _T
							local bt = aK("ChamsColor", bq)
							t.Chams.Enabled = aK("ESPChams", _T) == _T
							t.Chams.FillColor = _tf(bt) == "Color3" and bt or bq
							t.Chams.OutlineColor = bq
							t.Chams.FillTransparency = _tn(aK("ChamsFillT", 0.5)) or 0.5
							t.Tracers.Enabled = aK("ESPTracers", _F) == _T
							t.Tracers.Thickness = _tn(aK("TracerThick", 1.4)) or 1.4
							bi.Whitelist = bf.parseWhitelistMap(aK("ESPWhitelist", ""))
						end
						local bq = 0
						function bi:Update()
							local br = _tn(aK("ESPThrottle", 0)) or 0
							if br > 0 then
								local bs = os.clock()
								if (bs - bq) < (br / 1000) then
									return
								end
								bq = bs
							end
							bi:SyncFromFlags()
							bi._updateViewportCache()
							if not bi.Table.Enabled then
								for _, bs in _pr(bi.Cache) do
									bi._hideEntry(bs)
								end
								return
							end
							local bs = bf.getRoot()
							local bt = nil
							local bu = math.huge
							if bi.Table.NearestOnly and bs then
								for bw, bx in _pr(bi.Cache) do
									if _tf(bw) == "Instance" and bw:IsA("Player") and bw ~= bd then
										local by = bw.Name:lower()
										if not bi.Whitelist[by] and bx.RootPart and bx.RootPart.Parent and bx.Alive then
											local d = (bx.RootPart.Position - bs.Position).Magnitude
											if d < bu then
												bu = d
												bt = bw
											end
										end
									end
								end
							end
							for bw, bx in _pr(bi.Cache) do
								local by = _tf(bw) == "Instance" and bw:IsA("Player")
								if by and not bw.Parent then
									bi:RemoveTarget(bw)
								else
									local bz = bx.Cfg or bi.Table
									local bA = _F
									if bz.Enabled == _F then
										bA = _T
									elseif by then
										if bw == bd and not bi.Table.ShowLocalPlayer then
											bA = _T
										elseif bw ~= bd and bi.Whitelist[bw.Name:lower()] then
											bA = _T
										elseif
											bi.Table.TargetOnly
											and bi.Table.TargetPlayer ~= ""
											and bw.Name ~= bi.Table.TargetPlayer
										then
											bA = _T
										elseif bi.Table.NearestOnly and bw ~= bt then
											bA = _T
										end
									end
									if bA or (not bx.Static and not bx.Alive) then
										bi._hideEntry(bx)
									else
										local bB, x, y, w, h, bC, bD = bi:CalculateBox(bx)
										if not bB then
											bi._hideEntry(bx)
										else
											bi._updateEntryVisuals(bx, bz, x, y, w, h, bC, bD)
										end
									end
								end
							end
						end
						function bi:Unload()
							for br in _pr(bi.Cache) do
								bi:RemoveTarget(br)
							end
							if bi.Holder then
								_pc(function()
									bi.Holder:Destroy()
								end)
								bi.Holder = nil
							end
							table.clear(bi.Cache)
						end
						function bi.syncPlayerTargets()
							if not aY then
								return
							end
							for _, br in _ip(aY:GetPlayers()) do
								if br ~= bd or bi.Table.ShowLocalPlayer then
									if not bi.Cache[br] then
										bi:AddTarget(br)
									end
								elseif bi.Cache[br] then
									bi:RemoveTarget(br)
								end
							end
						end
						if aU then
							local br = bf.getOrCreateGroupbox(aU, "Player ESP", "eye")
							bf.addToggleSafe(br, "PlayerESPEnabled", {
								Text = "Player ESP",
								Description = "Draws boxes, chams, health and role tags on players",
								Default = _F,
								Callback = function(bs)
									aR.PlayerESPEnabled = bs == _T
									if aR.PlayerESPEnabled then
										bi.syncPlayerTargets()
									end
								end,
							})
							bf.addToggleSafe(br, "RoleColorESP", {
								Text = "Color by Role (Runner / Catcher)",
								Description = "Uses distinct colors for Runners and Catchers",
								Default = _T,
								Callback = function(bs)
									aR.RoleColorESP = bs == _T
								end,
							})
							bf.addColorPickerSafe(br, "RunnerESPColor", {
								Text = "Runner Color",
								Default = _cr(80, 235, 145),
								Callback = function(bs)
									if _tf(bs) == "Color3" then
										aR.RunnerESPColor = bs
									end
								end,
							})
							bf.addColorPickerSafe(br, "CatcherESPColor", {
								Text = "Catcher Color",
								Default = _cr(255, 85, 85),
								Callback = function(bs)
									if _tf(bs) == "Color3" then
										aR.CatcherESPColor = bs
									end
								end,
							})
							bf.addColorPickerSafe(br, "PlayerESPColor", {
								Text = "Default ESP Color",
								Default = _cr(0, 210, 255),
								Callback = function(bs)
									if _tf(bs) == "Color3" then
										aR.PlayerESPColor = bs
									end
								end,
							})
							bf.addToggleSafe(br, "ESPBoxes", {
								Text = "ESP Boxes",
								Default = _T,
								Callback = function(bs)
									aR.ESPBoxes = bs == _T
								end,
							})
							bf.addDropdownSafe(br, "BoxType", {
								Text = "Box Style",
								Values = { "2D", "Corner", "3D" },
								Default = "2D",
								Callback = function(bs)
									aR.BoxType = _ts(bs or "2D")
								end,
							})
							bf.addToggleSafe(br, "BoxFill", {
								Text = "Box Fill",
								Default = _F,
								Callback = function(bs)
									aR.BoxFill = bs == _T
								end,
							})
							bf.addToggleSafe(br, "ESPGlow", {
								Text = "Box Glow",
								Default = _F,
								Callback = function(bs)
									aR.ESPGlow = bs == _T
								end,
							})
							bf.addToggleSafe(br, "ESPChams", {
								Text = "Highlight Chams",
								Default = _T,
								Callback = function(bs)
									aR.ESPChams = bs == _T
								end,
							})
							bf.addSliderSafe(br, "ChamsFillT", {
								Text = "Chams Fill Trans",
								Default = 0.5,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(bs)
									aR.ChamsFillT = _tn(bs) or 0.5
								end,
							})
							bf.addToggleSafe(br, "ESPTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(bs)
									aR.ESPTracers = bs == _T
								end,
							})
							bf.addSliderSafe(br, "TracerThick", {
								Text = "Tracer Thickness",
								Default = 1.4,
								Min = 0.5,
								Max = 4.0,
								Decimals = 1,
								Callback = function(bs)
									aR.TracerThick = _tn(bs) or 1.4
								end,
							})
							bf.addToggleSafe(br, "StreamProofESP", {
								Text = "Stream-Proof ESP (Drawing Only)",
								Default = _F,
								Callback = function(bs)
									aR.StreamProofESP = bs == _T
								end,
							})
							bf.addToggleSafe(br, "ESPShowName", {
								Text = "Show Names & Roles",
								Default = _T,
								Callback = function(bs)
									aR.ESPShowName = bs == _T
								end,
							})
							bf.addToggleSafe(br, "ESPShowHP", {
								Text = "Show Health Bar",
								Default = _T,
								Callback = function(bs)
									aR.ESPShowHP = bs == _T
								end,
							})
							bf.addToggleSafe(br, "ESPShowDist", {
								Text = "Show Distance",
								Default = _T,
								Callback = function(bs)
									aR.ESPShowDist = bs == _T
								end,
							})
							bf.addToggleSafe(br, "ESPShowWeapon", {
								Text = "Show Held Tool",
								Default = _F,
								Callback = function(bs)
									aR.ESPShowWeapon = bs == _T
								end,
							})
							bf.addToggleSafe(br, "ESPShowFlags", {
								Text = "Show State Flags",
								Default = _F,
								Callback = function(bs)
									aR.ESPShowFlags = bs == _T
								end,
							})
							bf.addToggleSafe(br, "ESPNearestOnly", {
								Text = "Nearest Player Only",
								Default = _F,
								Callback = function(bs)
									aR.ESPNearestOnly = bs == _T
								end,
							})
							bf.addToggleSafe(br, "ShowLocalESP", {
								Text = "Show Local Player",
								Default = _F,
								Callback = function(bs)
									aR.ShowLocalESP = bs == _T
									bi.syncPlayerTargets()
								end,
							})
							bf.addInputSafe(br, "ESPWhitelist", {
								Text = "ESP Whitelist",
								Placeholder = "comma-separated usernames",
								Default = "",
								Callback = function(bs)
									aR.ESPWhitelist = _ts(bs or "")
								end,
							})
							bf.addSliderSafe(br, "ESPMaxDistance", {
								Text = "ESP Max Distance",
								Default = 2500,
								Min = 100,
								Max = 7500,
								Decimals = 0,
								Callback = function(bs)
									aR.ESPMaxDistance = _tn(bs) or 2500
								end,
							})
							bf.addDropdownSafe(br, "EspFont", {
								Text = "ESP Font",
								Values = {
									"GothamBold",
									"TahomaBold",
									"RobotoMono",
									"BuilderSans",
									"Montserrat",
									"Code",
									"JetBrainsMono",
									"Courier Prime",
								},
								Default = "GothamBold",
								Callback = function(bs)
									if type(bs) == "string" then
										aR.EspFont = bs
										bi:SetFont(bs)
									end
								end,
							})
							bf.addSliderSafe(br, "ESPFontSize", {
								Text = "ESP Font Size",
								Default = 12,
								Min = 9,
								Max = 20,
								Decimals = 0,
								Callback = function(bs)
									aR.ESPFontSize = _tn(bs) or 12
								end,
							})
							bf.addSliderSafe(br, "ESPThrottle", {
								Text = "ESP Throttle (ms)",
								Default = 0,
								Min = 0,
								Max = 200,
								Decimals = 0,
								Callback = function(bs)
									aR.ESPThrottle = _tn(bs) or 0
								end,
							})
						end
					end
					do
						local bq = { "ball", "gameball", "basketball", "dodgeball" }
						local br = { "hoop", "rim", "goal", "basket" }
						local function bs(bt, bu)
							local bw = _ts(bt or ""):lower()
							for _, kw in _ip(bu) do
								if bw:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bt(bu)
							if _tf(bu) ~= "Instance" or not bu.Parent then
								return nil
							end
							if bu:IsA("BasePart") then
								return bu
							end
							if bu:IsA("Model") then
								return bu:FindFirstChild("HumanoidRootPart")
									or bu:FindFirstChild("Rim", _T)
									or bu.PrimaryPart
									or bu:FindFirstChildWhichIsA("BasePart", _T)
							end
							return nil
						end
						local function bu(bw, bx)
							local by = bw[bx]
							if not by then
								return
							end
							if by.Highlight then
								_pc(function()
									by.Highlight:Destroy()
								end)
							end
							if by.Billboard then
								_pc(function()
									by.Billboard:Destroy()
								end)
							end
							bw[bx] = nil
						end
						local function bw(bx)
							for _, ln in _ip(bx) do
								_pc(function()
									ln.Visible = _F
									ln:Remove()
								end)
							end
							table.clear(bx)
						end
						local function bx(by, bz, bA, bB)
							local bC = aV("Drawing")
							if type(bC) ~= "table" or type(bC.new) ~= "function" then
								return _F
							end
							while #by < bz do
								local ok, ln = _pc(bC.new, "Line")
								if not ok or not ln then
									break
								end
								ln.Thickness = _tn(bA) or 1.8
								ln.Transparency = _tn(bB) or 0.9
								ln.Visible = _F
								_tin(by, ln)
							end
							return #by > 0
						end
						local function by(bz, bA)
							for i = bA, #bz do
								local ln = bz[i]
								if ln then
									ln.Visible = _F
								end
							end
						end
						local function bz(bA, bB, bC, bD)
							if not bB or not bB.Parent or not bA.Inst or not bA.Inst.Parent then
								return
							end
							if not bA.Highlight or bA.Highlight.Parent ~= bA.Inst then
								if bA.Highlight then
									_pc(function()
										bA.Highlight:Destroy()
									end)
								end
								local hl = _iw("Highlight")
								hl.Name = "_KH_HV_WorldHL"
								hl.Adornee = bA.Inst
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillColor = bC
								hl.OutlineColor = bC
								hl.FillTransparency = 0.62
								hl.OutlineTransparency = 0
								hl.Parent = bA.Inst
								bA.Highlight = hl
							end
							bA.Highlight.Enabled = _T
							bA.Highlight.FillColor = bC
							bA.Highlight.OutlineColor = bC
							if not bA.Billboard or bA.Billboard.Parent ~= bB then
								if bA.Billboard then
									_pc(function()
										bA.Billboard:Destroy()
									end)
								end
								local bb = _iw("BillboardGui")
								bb.Name = "_KH_HV_WorldBB"
								bb.Adornee = bB
								bb.Size = _uo(170, 34)
								bb.StudsOffsetWorldSpace = _vn(0, bD or 2.4, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = bB
								local bE = _iw("TextLabel")
								bE.Name = "Label"
								bE.Size = _us(1, 1)
								bE.BackgroundTransparency = 1
								bE.Font = Enum.Font.GothamBold
								bE.TextSize = 12
								bE.TextStrokeTransparency = 0.25
								bE.TextColor3 = bC
								bE.Parent = bb
								bA.Billboard = bb
								bA.Label = bE
							end
						end
						local function bA(bB)
							if _tf(bB) ~= "Instance" or not bB.Parent or not bB:IsA("BasePart") then
								return _F
							end
							if type(aN.isGemPart) == "function" then
								local ok, bC = _pc(aN.isGemPart, bB)
								if ok then
									return bC == _T
								end
							end
							local bC = bB.Name:lower()
							return bC:sub(1, 4) == "gem_" or bC == "gem" or bC:find("gem", 1, _T) ~= nil
						end
						local function bB(bC)
							if _tf(bC) ~= "Instance" or not bC.Parent then
								return _F
							end
							if aY and aY:GetPlayerFromCharacter(bC.Parent) then
								return _F
							end
							if bC:IsA("BasePart") and bs(bC.Name, bq) and bC.Size.Magnitude < 16 then
								return _T
							end
							if bC:IsA("Model") and bs(bC.Name, bq) then
								local bD = bC.PrimaryPart or bC:FindFirstChildWhichIsA("BasePart")
								if bD and bD.Size.Magnitude < 18 then
									return _T
								end
							end
							return _F
						end
						local function bC(bD)
							if _tf(bD) ~= "Instance" or not bD.Parent then
								return _F
							end
							if bD:IsA("BasePart") and bs(bD.Name, br) and bD.Anchored then
								return _T
							end
							if bD:IsA("Model") and bs(bD.Name, br) then
								local bE = bD:FindFirstChild("Rim", _T)
									or bD.PrimaryPart
									or bD:FindFirstChildWhichIsA("BasePart")
								if bE and bE.Anchored then
									return _T
								end
							end
							return _F
						end
						local function bD(bE)
							local bF = os.clock()
							if not bE and (bF - bj.LastScanAt) < 2.2 then
								return
							end
							bj.LastScanAt = bF
							if type(aN.findActiveBall) == "function" then
								local bG = aN.findActiveBall()
								if bG and bG.Parent and not bj.BallCache[bG] then
									bj.BallCache[bG] = { Inst = bG }
								end
							end
							if type(aN.findActiveHoopOrGoal) == "function" then
								local bG = aN.findActiveHoopOrGoal()
								if bG and bG.Parent and not bj.HoopCache[bG] then
									bj.HoopCache[bG] = { Inst = bG }
								end
							end
							if type(aN.findSafeZones) == "function" then
								local bG = aN.findSafeZones()
								if type(bG) == "table" then
									if bG.aInst and bG.aInst.Parent and not bj.SafeZoneCache[bG.aInst] then
										bj.SafeZoneCache[bG.aInst] = { Inst = bG.aInst, Side = "SafeZone A" }
									end
									if bG.bInst and bG.bInst.Parent and not bj.SafeZoneCache[bG.bInst] then
										bj.SafeZoneCache[bG.bInst] = { Inst = bG.bInst, Side = "SafeZone B" }
									end
								end
							end
							local ws = bc or workspace
							if
								ws and (aK("ESPBallEnabled", _F) or aK("ESPHoopEnabled", _F) or aK("ESPSafeZones", _F))
							then
								local bG = (type(aN.findActiveField) == "function" and aN.findActiveField()) or ws
								for _, bH in _ip(bG:GetDescendants()) do
									if bB(bH) and not bj.BallCache[bH] then
										bj.BallCache[bH] = { Inst = bH }
									elseif bC(bH) and not bj.HoopCache[bH] then
										bj.HoopCache[bH] = { Inst = bH }
									end
								end
							end
						end
						bj.scan = bD
						local function bE(bF)
							local bG = os.clock()
							if not bF and (bG - bj.LastGemScanAt) < 1.2 then
								return
							end
							bj.LastGemScanAt = bG
							local ws = bc or workspace
							if not ws then
								return
							end
							local bH = (type(aN.findActiveField) == "function" and aN.findActiveField()) or ws
							for _, bI in _ip(bH:GetDescendants()) do
								if bA(bI) and not bj.GemCache[bI] then
									bj.GemCache[bI] = { Inst = bI }
								end
							end
						end
						local function bF()
							local ws = bc or workspace
							if not ws then
								return
							end
							bf.trackConn("HVWorldDescAdded", ws.DescendantAdded, function(bG)
								if aK("ESPBallEnabled", _F) and bB(bG) and not bj.BallCache[bG] then
									bj.BallCache[bG] = { Inst = bG }
								elseif aK("ESPHoopEnabled", _F) and bC(bG) and not bj.HoopCache[bG] then
									bj.HoopCache[bG] = { Inst = bG }
								elseif aK("ESPGems", _F) and bA(bG) and not bj.GemCache[bG] then
									bj.GemCache[bG] = { Inst = bG }
								end
							end)
							bf.trackConn("HVWorldDescRemoved", ws.DescendantRemoving, function(bG)
								bu(bj.BallCache, bG)
								bu(bj.HoopCache, bG)
								bu(bj.SafeZoneCache, bG)
								bu(bj.GemCache, bG)
							end)
						end
						bj.bindWatchers = bF
						local function bG(bH, bI, bJ, bK, bL, bM)
							local bN = bK
							local bO = nil
							for _, pt in _ip(bI) do
								local vp, _ = bH:WorldToViewportPoint(pt)
								if bO and vp.Z > 0 and bO.Z > 0 then
									bN += 1
									local ln = bJ[bN]
									if ln then
										ln.From = _v2(bO.X, bO.Y)
										ln.To = _v2(vp.X, vp.Y)
										ln.Color = bL
										ln.Thickness = bM
										ln.Visible = _T
									end
								end
								bO = vp
							end
							return bN
						end
						local function bH()
							local bI = aK("ESPBallEnabled", _F) == _T
							local bJ = aK("ESPHoopEnabled", _F) == _T
							local bK = aK("ESPSafeZones", _F) == _T
							local bL = aK("ESPGems", _F) == _T
							local bM = aK("ESPRescue", _F) == _T
							local bN = aK("ESPBallArc", _F) == _T
							local bO = aK("ESPThreatArcs", _F) == _T
							local bP = aK("ESPGoalPath", _F) == _T
							if not (bI or bJ or bK or bL or bM or bN or bO or bP) then
								bj.clearAll()
								return
							end
							local bQ = bf.getRoot()
							local bR = bf.getCamera()
							if bI or bJ or bK or bN then
								bD(_F)
							end
							if bL then
								bE(_F)
							end
							local bS = {}
							if bI or bN then
								local bT = aK("ESPBallColor", _cr(255, 165, 45))
								if _tf(bT) ~= "Color3" then
									bT = _cr(255, 165, 45)
								end
								for bU, bV in _pr(bj.BallCache) do
									if not bU.Parent then
										bu(bj.BallCache, bU)
									else
										local bW = bt(bU)
										if bW then
											_tin(bS, bW)
											if bI then
												bz(bV, bW, bT, 2.2)
												local bX = bQ and _mf((bW.Position - bQ.Position).Magnitude) or 0
												local bY = bU:GetAttribute("Carrier") or bU:GetAttribute("Owner")
												local bZ = bY and (" [" .. _ts(bY) .. "]") or ""
												if bV.Label then
													bV.Label.TextColor3 = bT
													bV.Label.Text = _sf("Ball%s %dm", bZ, bX)
												end
											else
												bu(bj.BallCache, bU)
											end
										end
									end
								end
							else
								for bT in _pr(bj.BallCache) do
									bu(bj.BallCache, bT)
								end
							end
							if bJ then
								local bT = aK("ESPHoopColor", _cr(110, 255, 140))
								if _tf(bT) ~= "Color3" then
									bT = _cr(110, 255, 140)
								end
								for bU, bV in _pr(bj.HoopCache) do
									if not bU.Parent then
										bu(bj.HoopCache, bU)
									else
										local bW = bt(bU)
										if bW then
											bz(bV, bW, bT, 3.0)
											local bX = bQ and _mf((bW.Position - bQ.Position).Magnitude) or 0
											if bV.Label then
												bV.Label.TextColor3 = bT
												bV.Label.Text = _sf("Goal/Hoop %dm", bX)
											end
										end
									end
								end
							else
								for bT in _pr(bj.HoopCache) do
									bu(bj.HoopCache, bT)
								end
							end
							if bK then
								local bT = aK("ESPSafeZoneColor", _cr(90, 225, 155))
								if _tf(bT) ~= "Color3" then
									bT = _cr(90, 225, 155)
								end
								for bU, bV in _pr(bj.SafeZoneCache) do
									if not bU.Parent then
										bu(bj.SafeZoneCache, bU)
									else
										local bW = bt(bU)
										if bW then
											bz(bV, bW, bT, 4.0)
											local bX = bQ and _mf((bW.Position - bQ.Position).Magnitude) or 0
											if bV.Label then
												bV.Label.TextColor3 = bT
												bV.Label.Text = _sf("%s %dm", _ts(bV.Side or bU.Name), bX)
											end
										end
									end
								end
							else
								for bT in _pr(bj.SafeZoneCache) do
									bu(bj.SafeZoneCache, bT)
								end
							end
							if bL then
								local bT = aK("ESPGemColor", _cr(120, 220, 255))
								if _tf(bT) ~= "Color3" then
									bT = _cr(120, 220, 255)
								end
								for bU, bV in _pr(bj.GemCache) do
									if not bU.Parent then
										bu(bj.GemCache, bU)
									else
										local bW = bQ and _mf((bU.Position - bQ.Position).Magnitude) or 0
										if bW <= 320 then
											bz(bV, bU, bT, 1.8)
											if bV.Label then
												bV.Label.TextColor3 = bT
												bV.Label.Text = _sf("Gem %dm", bW)
											end
										else
											bu(bj.GemCache, bU)
										end
									end
								end
							else
								for bT in _pr(bj.GemCache) do
									bu(bj.GemCache, bT)
								end
							end
							if bM and aY then
								local bT = aK("ESPRescueColor", _cr(255, 225, 95))
								if _tf(bT) ~= "Color3" then
									bT = _cr(255, 225, 95)
								end
								local bU = {}
								for _, bV in _ip(aY:GetPlayers()) do
									if bV ~= bd and bV.Parent then
										local bW = bf.getCharacter(bV)
										local bX = bf.getRoot(bV)
										local bY = _F
										if type(aN.isRescueEligible) == "function" then
											local bZ, b0 = _pc(aN.isRescueEligible, bV)
											bY = bZ and b0 == _T
										elseif bW and bX then
											bY = bW:GetAttribute("RescueAvailable") == _T
												and bW:GetAttribute("Ragdolled") == _T
										end
										if bY and bW and bX then
											bU[bV] = _T
											local bZ = bj.RescueCache[bV]
											if not bZ then
												bZ = { Inst = bW }
												bj.RescueCache[bV] = bZ
											end
											bZ.Inst = bW
											bz(bZ, bX, bT, 3.2)
											local b0 = bQ and _mf((bX.Position - bQ.Position).Magnitude) or 0
											if bZ.Label then
												bZ.Label.TextColor3 = bT
												bZ.Label.Text = _sf("REVIVE: %s (%dm)", bV.Name, b0)
											end
										end
									end
								end
								for bV in _pr(bj.RescueCache) do
									if not bU[bV] then
										bu(bj.RescueCache, bV)
									end
								end
							else
								for bT in _pr(bj.RescueCache) do
									bu(bj.RescueCache, bT)
								end
							end
							local bT = aK("ESPArcColor", _cr(255, 200, 75))
							if _tf(bT) ~= "Color3" then
								bT = _cr(255, 200, 75)
							end
							local bU = _tn(aK("ESPArcWidth", 1.8)) or 1.8
							if bN and bR and #bS > 0 then
								local ws = bc or workspace
								local bV = (ws and ws.Gravity) or 196.2
								local bW = 18
								local bX = #bS * bW
								if bx(bj.ArcDrawings, bX, bU, 0.92) then
									local bY = 0
									for _, bZ in _ip(bS) do
										local b0 = bZ.AssemblyLinearVelocity
										if b0.Magnitude > 3 then
											local b1 = {}
											local p0 = bZ.Position
											for s = 0, bW do
												local t = s * 0.065
												local pt = p0 + b0 * t + _vn(0, -0.5 * bV * t * t, 0)
												_tin(b1, pt)
											end
											bY = bG(bR, b1, bj.ArcDrawings, bY, bT, bU)
										end
									end
									by(bj.ArcDrawings, bY + 1)
								end
							else
								by(bj.ArcDrawings, 1)
							end
							if bO and bR and bQ then
								local bV = {}
								if type(aN.collectCatcherThreats) == "function" then
									local bW, bX = _pc(aN.collectCatcherThreats, bQ.Position, os.clock())
									if bW and type(bX) == "table" then
										bV = bX
									end
								elseif type(aR.ActiveThreats) == "table" then
									bV = aR.ActiveThreats
								end
								if #bV > 0 and bx(bj.ThreatLineDrawings, #bV * 2, bU, 0.88) then
									local bW = 0
									for _, th in _ip(bV) do
										if th.position and th.predicted then
											bW = bG(
												bR,
												{ th.position, th.predicted },
												bj.ThreatLineDrawings,
												bW,
												_cr(255, 85, 85),
												bU
											)
										end
									end
									by(bj.ThreatLineDrawings, bW + 1)
								else
									by(bj.ThreatLineDrawings, 1)
								end
							else
								by(bj.ThreatLineDrawings, 1)
							end
							if bP and bR and bQ and _tf(aR.CurrentGoalPos) == "Vector3" then
								if bx(bj.GoalPathDrawings, 4, bU, 0.92) then
									local bV = (bQ.Position + aR.CurrentGoalPos) * 0.5 + _vn(0, 2.5, 0)
									local bW = bG(
										bR,
										{ bQ.Position, bV, aR.CurrentGoalPos },
										bj.GoalPathDrawings,
										0,
										_cr(90, 240, 150),
										bU
									)
									by(bj.GoalPathDrawings, bW + 1)
								end
							else
								by(bj.GoalPathDrawings, 1)
							end
						end
						bj.step = bH
						function bj.clearAll()
							for bI in _pr(bj.BallCache) do
								bu(bj.BallCache, bI)
							end
							for bI in _pr(bj.HoopCache) do
								bu(bj.HoopCache, bI)
							end
							for bI in _pr(bj.SafeZoneCache) do
								bu(bj.SafeZoneCache, bI)
							end
							for bI in _pr(bj.GemCache) do
								bu(bj.GemCache, bI)
							end
							for bI in _pr(bj.RescueCache) do
								bu(bj.RescueCache, bI)
							end
							bw(bj.ArcDrawings)
							bw(bj.ThreatLineDrawings)
							bw(bj.GoalPathDrawings)
						end
						if aU then
							local bI = bf.getOrCreateGroupbox(aU, "Huss Valley ESP & Arcs", "target")
							bf.addToggleSafe(bI, "ESPBallEnabled", {
								Text = "Ball ESP",
								Description = "Highlights active balls and carriers",
								Default = _F,
								Callback = function(bJ)
									aR.ESPBallEnabled = bJ == _T
									if aR.ESPBallEnabled then
										bD(_T)
										bF()
									end
								end,
							})
							bf.addColorPickerSafe(bI, "ESPBallColor", {
								Text = "Ball Color",
								Default = _cr(255, 165, 45),
								Callback = function(bJ)
									if _tf(bJ) == "Color3" then
										aR.ESPBallColor = bJ
									end
								end,
							})
							bf.addToggleSafe(bI, "ESPHoopEnabled", {
								Text = "Goal / Hoop ESP",
								Default = _F,
								Callback = function(bJ)
									aR.ESPHoopEnabled = bJ == _T
									if aR.ESPHoopEnabled then
										bD(_T)
										bF()
									end
								end,
							})
							bf.addColorPickerSafe(bI, "ESPHoopColor", {
								Text = "Goal Color",
								Default = _cr(110, 255, 140),
								Callback = function(bJ)
									if _tf(bJ) == "Color3" then
										aR.ESPHoopColor = bJ
									end
								end,
							})
							bf.addToggleSafe(bI, "ESPSafeZones", {
								Text = "SafeZone A / B ESP",
								Description = "Labels SafezoneASide and SafeZoneBSide distances",
								Default = _F,
								Callback = function(bJ)
									aR.ESPSafeZones = bJ == _T
									if aR.ESPSafeZones then
										bD(_T)
										bF()
									end
								end,
							})
							bf.addColorPickerSafe(bI, "ESPSafeZoneColor", {
								Text = "SafeZone Color",
								Default = _cr(90, 225, 155),
								Callback = function(bJ)
									if _tf(bJ) == "Color3" then
										aR.ESPSafeZoneColor = bJ
									end
								end,
							})
							bf.addToggleSafe(bI, "ESPGems", {
								Text = "Gem ESP",
								Description = "Highlights collectible gems on the field",
								Default = _F,
								Callback = function(bJ)
									aR.ESPGems = bJ == _T
									if aR.ESPGems then
										bE(_T)
										bF()
									end
								end,
							})
							bf.addColorPickerSafe(bI, "ESPGemColor", {
								Text = "Gem Color",
								Default = _cr(120, 220, 255),
								Callback = function(bJ)
									if _tf(bJ) == "Color3" then
										aR.ESPGemColor = bJ
									end
								end,
							})
							bf.addToggleSafe(bI, "ESPRescue", {
								Text = "Downed Runner / Rescue ESP",
								Description = "Marks teammates with RescueAvailable",
								Default = _F,
								Callback = function(bJ)
									aR.ESPRescue = bJ == _T
								end,
							})
							bf.addColorPickerSafe(bI, "ESPRescueColor", {
								Text = "Rescue Color",
								Default = _cr(255, 225, 95),
								Callback = function(bJ)
									if _tf(bJ) == "Color3" then
										aR.ESPRescueColor = bJ
									end
								end,
							})
							bf.addToggleSafe(bI, "ESPBallArc", {
								Text = "Ball Trajectory Arc",
								Description = "Draws predicted parabolic flight path via Drawing",
								Default = _F,
								Callback = function(bJ)
									aR.ESPBallArc = bJ == _T
									if not aR.ESPBallArc then
										by(bj.ArcDrawings, 1)
									end
								end,
							})
							bf.addToggleSafe(bI, "ESPThreatArcs", {
								Text = "Catcher Velocity Vectors",
								Description = "Draws predicted catcher intercept paths",
								Default = _F,
								Callback = function(bJ)
									aR.ESPThreatArcs = bJ == _T
									if not aR.ESPThreatArcs then
										by(bj.ThreatLineDrawings, 1)
									end
								end,
							})
							bf.addToggleSafe(bI, "ESPGoalPath", {
								Text = "Auto-Run Goal Path Line",
								Description = "Draws a path line to your active Runner goal",
								Default = _F,
								Callback = function(bJ)
									aR.ESPGoalPath = bJ == _T
									if not aR.ESPGoalPath then
										by(bj.GoalPathDrawings, 1)
									end
								end,
							})
							bf.addColorPickerSafe(bI, "ESPArcColor", {
								Text = "Arc / Path Color",
								Default = _cr(255, 200, 75),
								Callback = function(bJ)
									if _tf(bJ) == "Color3" then
										aR.ESPArcColor = bJ
									end
								end,
							})
							bf.addSliderSafe(bI, "ESPArcWidth", {
								Text = "Arc Line Width",
								Default = 1.8,
								Min = 1,
								Max = 5,
								Decimals = 1,
								Callback = function(bJ)
									aR.ESPArcWidth = _tn(bJ) or 1.8
								end,
							})
							bf.addButtonSafe(bI, {
								Text = "Clear All ESP",
								Callback = function()
									bj.clearAll()
									for _, bJ in _pr(bi.Cache) do
										bi._hideEntry(bJ)
									end
									bf.safeNotify("ESP", "Cleared all ESP overlays and path arcs", "Info", 2)
								end,
							})
						end
					end
					do
						local bq = be.SavedOriginals
						local function br(bs)
							if not bs then
								return
							end
							local rx, ry, _ = bs.CFrame:ToEulerAnglesYXZ()
							bk.Pitch = rx
							bk.Yaw = ry
							bk.InitializedAngles = _T
						end
						local function bs(dt)
							local bt = bf.getCamera()
							local bu = aK("FreeCam", _F) == _T
							if bu and bt then
								if not bk.InitializedAngles then
									br(bt)
									if bq.CameraType == nil then
										bq.CameraType = bt.CameraType
										bq.CameraSubject = bt.CameraSubject
									end
									if bk.SavedMouseBehavior == nil and a0 then
										bk.SavedMouseBehavior = a0.MouseBehavior
									end
								end
								bt.CameraType = Enum.CameraType.Scriptable
								local bw = _tn(aK("FreeCamSens", 0.35)) or 0.35
								local bx = _tn(aK("FreeCamSpeed", 60)) or 60
								if a0 then
									local by = a0:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
									if by then
										a0.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
										local bz = a0:GetMouseDelta()
										bk.Yaw -= bz.X * bw * 0.008
										bk.Pitch = _mc(bk.Pitch - bz.Y * bw * 0.008, -1.52, 1.52)
									elseif
										bk.SavedMouseBehavior ~= nil
										and a0.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition
									then
										a0.MouseBehavior = bk.SavedMouseBehavior
									end
								end
								local by = _CF.fromEulerAnglesYXZ(bk.Pitch, bk.Yaw, 0)
								local bz = (bq.FreeCamCFrame and bq.FreeCamCFrame.Position) or bt.CFrame.Position
								local bA = _V3.zero
								if a0 then
									if a0:IsKeyDown(Enum.KeyCode.W) then
										bA += by.LookVector
									end
									if a0:IsKeyDown(Enum.KeyCode.S) then
										bA -= by.LookVector
									end
									if a0:IsKeyDown(Enum.KeyCode.D) then
										bA += by.RightVector
									end
									if a0:IsKeyDown(Enum.KeyCode.A) then
										bA -= by.RightVector
									end
									if a0:IsKeyDown(Enum.KeyCode.Space) or a0:IsKeyDown(Enum.KeyCode.E) then
										bA += _vn(0, 1, 0)
									end
									if a0:IsKeyDown(Enum.KeyCode.LeftControl) or a0:IsKeyDown(Enum.KeyCode.Q) then
										bA -= _vn(0, 1, 0)
									end
									if a0:IsKeyDown(Enum.KeyCode.LeftShift) then
										bx = bx * 2
									end
								end
								if bA.Magnitude > 0 then
									bz = bz + bA.Unit * bx * (dt or 0.016)
								end
								local bB = _cf(bz) * by
								bq.FreeCamCFrame = bB
								bt.CFrame = bB
							elseif bk.InitializedAngles then
								bk.restoreAll()
							end
							if aK("FOVChanger", _F) == _T and bt then
								if bq.CameraFOV == nil then
									bq.CameraFOV = bt.FieldOfView
								end
								bt.FieldOfView = _tn(aK("CameraFOV", 85)) or 85
							end
							if aK("InfZoom", _F) == _T and bd then
								if bq.CameraMaxZoom == nil then
									bq.CameraMaxZoom = bd.CameraMaxZoomDistance
								end
								if bd.CameraMaxZoomDistance < 10000 then
									_pc(function()
										bd.CameraMaxZoomDistance = 100000
									end)
								end
							end
							if aK("Force3rdPerson", _F) == _T and bd then
								if bq.CameraMode == nil then
									bq.CameraMode = bd.CameraMode
								end
								if bq.CameraMinZoom == nil then
									bq.CameraMinZoom = bd.CameraMinZoomDistance
								end
								_pc(function()
									bd.CameraMode = Enum.CameraMode.Classic
									if bd.CameraMinZoomDistance < 5 then
										bd.CameraMinZoomDistance = 5
									end
								end)
							end
						end
						bk.step = bs
						function bk.restoreAll()
							bk.InitializedAngles = _F
							bq.FreeCamCFrame = nil
							local bt = bf.getCamera()
							if bt then
								if bq.CameraFOV ~= nil and not aK("FOVChanger", _F) then
									bt.FieldOfView = bq.CameraFOV
									bq.CameraFOV = nil
								end
								if bq.CameraType ~= nil then
									bt.CameraType = bq.CameraType
									bq.CameraType = nil
								end
								if bq.CameraSubject ~= nil then
									bt.CameraSubject = bq.CameraSubject
									bq.CameraSubject = nil
								end
							end
							if bd then
								if bq.CameraMaxZoom ~= nil and not aK("InfZoom", _F) then
									_pc(function()
										bd.CameraMaxZoomDistance = bq.CameraMaxZoom
									end)
									bq.CameraMaxZoom = nil
								end
								if bq.CameraMode ~= nil and not aK("Force3rdPerson", _F) then
									_pc(function()
										bd.CameraMode = bq.CameraMode
									end)
									bq.CameraMode = nil
								end
								if bq.CameraMinZoom ~= nil and not aK("Force3rdPerson", _F) then
									_pc(function()
										bd.CameraMinZoomDistance = bq.CameraMinZoom
									end)
									bq.CameraMinZoom = nil
								end
							end
							if a0 and bk.SavedMouseBehavior ~= nil then
								_pc(function()
									a0.MouseBehavior = bk.SavedMouseBehavior
								end)
								bk.SavedMouseBehavior = nil
							end
						end
						local function bt()
							if not a2 then
								return
							end
							if bl.SavedLighting.Brightness == nil then
								bl.SavedLighting.Brightness = a2.Brightness
								bl.SavedLighting.ClockTime = a2.ClockTime
								bl.SavedLighting.GlobalShadows = a2.GlobalShadows
								bl.SavedLighting.FogStart = a2.FogStart
								bl.SavedLighting.FogEnd = a2.FogEnd
								bl.SavedLighting.Ambient = a2.Ambient
								bl.SavedLighting.OutdoorAmbient = a2.OutdoorAmbient
							end
							local bu = a2:FindFirstChildOfClass("Atmosphere")
							if bu and not bl.SavedAtmosphere then
								bl.SavedAtmosphere = {
									Instance = bu,
									Density = bu.Density,
									Offset = bu.Offset,
									Haze = bu.Haze,
									Glare = bu.Glare,
								}
							end
						end
						local function bu(bw, bx)
							if not a2 then
								return
							end
							bt()
							if bw then
								if a2.FogEnd < 1e8 then
									a2.FogStart = 1e9
									a2.FogEnd = 1e9
								end
							elseif bl.SavedLighting.FogStart ~= nil then
								a2.FogStart = bl.SavedLighting.FogStart
								a2.FogEnd = bl.SavedLighting.FogEnd
							end
							local by = a2:FindFirstChildOfClass("Atmosphere")
							if by then
								if bx or bw then
									by.Density = 0
									by.Offset = 0
									by.Haze = 0
									by.Glare = 0
								elseif bl.SavedAtmosphere and bl.SavedAtmosphere.Instance == by then
									by.Density = bl.SavedAtmosphere.Density
									by.Offset = bl.SavedAtmosphere.Offset
									by.Haze = bl.SavedAtmosphere.Haze
									by.Glare = bl.SavedAtmosphere.Glare
								end
							end
						end
						local function bw()
							if bl.WeatherGui then
								_pc(function()
									bl.WeatherGui:Destroy()
								end)
								bl.WeatherGui = nil
							end
							table.clear(bl.WeatherDrops)
						end
						local function bx()
							if bl.WeatherGui and bl.WeatherGui.Parent then
								return
							end
							local by = _iw("ScreenGui")
							by.Name = "_KH_HV_Weather"
							by.IgnoreGuiInset = _T
							by.ResetOnSpawn = _F
							by.DisplayOrder = 100
							by.Parent = bf.getGuiParent()
							bl.WeatherGui = by
						end
						local function by(dt)
							if aK("WeatherEnabled", _F) ~= _T then
								if bl.WeatherGui then
									bw()
								end
								return
							end
							bx()
							local bz = _ts(aK("WeatherKind", "Snow") or "Snow")
							local bA = _mc(_mf(_tn(aK("WeatherAmount", 36)) or 36), 8, 90)
							local bB = _mc(_tn(aK("WeatherSize", 4)) or 4, 2, 12)
							while #bl.WeatherDrops < bA do
								local bC = _iw("Frame")
								bC.BorderSizePixel = 0
								bC.BackgroundColor3 = (bz == "Rain") and _cr(165, 210, 255)
									or (bz == "Embers" and _cr(255, 145, 70) or _cr(240, 246, 255))
								bC.BackgroundTransparency = (bz == "Rain") and 0.35 or 0.25
								bC.Parent = bl.WeatherGui
								local bD = _iw("UICorner")
								bD.CornerRadius = UDim.new(bz == "Rain" and 0 or 1, 0)
								bD.Parent = bC
								_tin(
									bl.WeatherDrops,
									{
										frame = bC,
										x = math.random(),
										y = math.random(),
										spd = 0.22 + math.random() * 0.45,
										drift = (math.random() - 0.5) * 0.08,
									}
								)
							end
							while #bl.WeatherDrops > bA do
								local bC = _trm(bl.WeatherDrops)
								if bC and bC.frame then
									_pc(function()
										bC.frame:Destroy()
									end)
								end
							end
							local bC = _mn(dt or 0.016, 0.05)
							for _, d in _ip(bl.WeatherDrops) do
								if bz == "Rain" then
									d.y = d.y + d.spd * 2.4 * bC
									d.x = d.x + 0.06 * bC
									d.frame.Size = _uo(_mx(1, _mf(bB * 0.4)), bB * 3)
									d.frame.BackgroundColor3 = _cr(165, 210, 255)
								elseif bz == "Embers" then
									d.y = d.y - d.spd * 0.75 * bC
									d.x = d.x + d.drift * bC
									d.frame.Size = _uo(bB, bB)
									d.frame.BackgroundColor3 = _cr(255, 145, 70)
								else
									d.y = d.y + d.spd * 0.65 * bC
									d.x = d.x + d.drift * bC
									d.frame.Size = _uo(bB, bB)
									d.frame.BackgroundColor3 = _cr(240, 246, 255)
								end
								if d.y > 1.05 then
									d.y = -0.05
									d.x = math.random()
								end
								if d.y < -0.05 then
									d.y = 1.05
									d.x = math.random()
								end
								if d.x > 1.02 then
									d.x = -0.02
								end
								if d.x < -0.02 then
									d.x = 1.02
								end
								d.frame.Position = _us(d.x, d.y)
							end
						end
						local function bz(dt)
							if a2 then
								local bA = aK("NoFog", _F) == _T
								local bB = aK("NoAtmosphere", _F) == _T
								if bA or bB then
									bu(bA, bB)
								end
								if aK("WorldAmbient", _F) == _T then
									bt()
									local bC = aK("AmbientColor", _cr(165, 165, 175))
									if _tf(bC) == "Color3" then
										a2.Ambient = bC
										a2.OutdoorAmbient = bC
									end
								end
								if aK("Fullbright", _F) == _T then
									bt()
									a2.Brightness = _tn(aK("BrightVal", 2.5)) or 2.5
									a2.ClockTime = 14
									a2.GlobalShadows = _F
								elseif aK("TimeOfDayEnabled", _F) == _T then
									bt()
									a2.ClockTime = _tn(aK("TimeOfDay", 14)) or 14
								end
							end
							by(dt)
						end
						bl.step = bz
						function bl.restoreAll()
							bw()
							bu(_F, _F)
							if a2 then
								for bA, bB in _pr(bl.SavedLighting) do
									_pc(function()
										a2[bA] = bB
									end)
								end
							end
						end
						if aU then
							local bA = bf.getOrCreateGroupbox(aU, "Camera & Lighting", "camera")
							bf.addToggleSafe(bA, "FOVChanger", {
								Text = "FOV Changer",
								Default = _F,
								Callback = function(bB)
									aR.FOVChanger = bB == _T
									if not aR.FOVChanger then
										local bC = bf.getCamera()
										if bC and bq.CameraFOV ~= nil then
											bC.FieldOfView = bq.CameraFOV
											bq.CameraFOV = nil
										end
									end
								end,
							})
							bf.addSliderSafe(bA, "CameraFOV", {
								Text = "Field of View",
								Default = 85,
								Min = 40,
								Max = 120,
								Decimals = 0,
								Callback = function(bB)
									aR.CameraFOV = _mc(_tn(bB) or 85, 40, 120)
								end,
							})
							bf.addToggleSafe(bA, "FreeCam", {
								Text = "Free Cam",
								Description = "WASD + Space/Ctrl to move, hold RMB to look",
								Default = _F,
								Callback = function(bB)
									aR.FreeCam = bB == _T
									if not aR.FreeCam then
										bk.restoreAll()
									end
								end,
							})
							bf.addSliderSafe(bA, "FreeCamSpeed", {
								Text = "Free Cam Speed",
								Default = 60,
								Min = 10,
								Max = 250,
								Decimals = 0,
								Callback = function(bB)
									aR.FreeCamSpeed = _tn(bB) or 60
								end,
							})
							bf.addSliderSafe(bA, "FreeCamSens", {
								Text = "Free Cam Sensitivity",
								Default = 0.35,
								Min = 0.05,
								Max = 2.0,
								Decimals = 2,
								Callback = function(bB)
									aR.FreeCamSens = _tn(bB) or 0.35
								end,
							})
							bf.addToggleSafe(bA, "InfZoom", {
								Text = "Infinite Camera Zoom",
								Default = _F,
								Callback = function(bB)
									aR.InfZoom = bB == _T
									if not aR.InfZoom and bd and bq.CameraMaxZoom ~= nil then
										_pc(function()
											bd.CameraMaxZoomDistance = bq.CameraMaxZoom
										end)
										bq.CameraMaxZoom = nil
									end
								end,
							})
							bf.addToggleSafe(bA, "Force3rdPerson", {
								Text = "Force 3rd Person",
								Default = _F,
								Callback = function(bB)
									aR.Force3rdPerson = bB == _T
									if not aR.Force3rdPerson then
										bk.restoreAll()
									end
								end,
							})
							bf.addToggleSafe(bA, "Fullbright", {
								Text = "Fullbright",
								Default = _F,
								Callback = function(bB)
									aR.Fullbright = bB == _T
									bt()
									if not aR.Fullbright and a2 and not aK("FPSBoost", _F) then
										if bl.SavedLighting.Brightness ~= nil then
											a2.Brightness = bl.SavedLighting.Brightness
										end
										if bl.SavedLighting.GlobalShadows ~= nil then
											a2.GlobalShadows = bl.SavedLighting.GlobalShadows
										end
										if bl.SavedLighting.ClockTime ~= nil and not aK("TimeOfDayEnabled", _F) then
											a2.ClockTime = bl.SavedLighting.ClockTime
										end
									end
								end,
							})
							bf.addSliderSafe(bA, "BrightVal", {
								Text = "Fullbright Intensity",
								Default = 2.5,
								Min = 1,
								Max = 6,
								Decimals = 1,
								Callback = function(bB)
									aR.BrightVal = _tn(bB) or 2.5
								end,
							})
							bf.addToggleSafe(bA, "NoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function(bB)
									aR.NoFog = bB == _T
									bu(aR.NoFog, aK("NoAtmosphere", _F))
								end,
							})
							bf.addToggleSafe(bA, "NoAtmosphere", {
								Text = "Clear Atmosphere",
								Default = _F,
								Callback = function(bB)
									aR.NoAtmosphere = bB == _T
									bu(aK("NoFog", _F), aR.NoAtmosphere)
								end,
							})
							bf.addToggleSafe(bA, "TimeOfDayEnabled", {
								Text = "Custom Clock Time",
								Default = _F,
								Callback = function(bB)
									aR.TimeOfDayEnabled = bB == _T
									bt()
									if
										not aR.TimeOfDayEnabled
										and a2
										and bl.SavedLighting.ClockTime ~= nil
										and not aK("Fullbright", _F)
									then
										a2.ClockTime = bl.SavedLighting.ClockTime
									end
								end,
							})
							bf.addSliderSafe(bA, "TimeOfDay", {
								Text = "Clock Time",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(bB)
									aR.TimeOfDay = _tn(bB) or 14
								end,
							})
							bf.addToggleSafe(bA, "WorldAmbient", {
								Text = "Custom Ambient Color",
								Default = _F,
								Callback = function(bB)
									aR.WorldAmbient = bB == _T
									bt()
									if not aR.WorldAmbient and a2 then
										if bl.SavedLighting.Ambient ~= nil then
											a2.Ambient = bl.SavedLighting.Ambient
										end
										if bl.SavedLighting.OutdoorAmbient ~= nil then
											a2.OutdoorAmbient = bl.SavedLighting.OutdoorAmbient
										end
									end
								end,
							})
							bf.addColorPickerSafe(bA, "AmbientColor", {
								Text = "Ambient Color",
								Default = _cr(165, 165, 175),
								Callback = function(bB)
									if _tf(bB) == "Color3" then
										aR.AmbientColor = bB
									end
								end,
							})
							bf.addToggleSafe(bA, "WeatherEnabled", {
								Text = "Weather Overlay",
								Default = _F,
								Callback = function(bB)
									aR.WeatherEnabled = bB == _T
									if not aR.WeatherEnabled then
										bw()
									end
								end,
							})
							bf.addDropdownSafe(bA, "WeatherKind", {
								Text = "Weather Kind",
								Values = { "Snow", "Rain", "Embers" },
								Default = "Snow",
								Callback = function(bB)
									aR.WeatherKind = _ts(bB or "Snow")
								end,
							})
							bf.addSliderSafe(bA, "WeatherAmount", {
								Text = "Weather Amount",
								Default = 36,
								Min = 8,
								Max = 90,
								Decimals = 0,
								Callback = function(bB)
									aR.WeatherAmount = _tn(bB) or 36
								end,
							})
							bf.addSliderSafe(bA, "WeatherSize", {
								Text = "Weather Size",
								Default = 4,
								Min = 2,
								Max = 12,
								Decimals = 0,
								Callback = function(bB)
									aR.WeatherSize = _tn(bB) or 4
								end,
							})
						end
					end
					do
						local function bq()
							if bm.CrossGui then
								_pc(function()
									bm.CrossGui:Destroy()
								end)
								bm.CrossGui = nil
								bm.CrossParts = nil
							end
						end
						local function br()
							if bm.CrossGui and bm.CrossGui.Parent and bm.CrossParts then
								return bm.CrossParts
							end
							bq()
							local bs = _iw("ScreenGui")
							bs.Name = "_KH_HV_Crosshair"
							bs.IgnoreGuiInset = _T
							bs.ResetOnSpawn = _F
							bs.DisplayOrder = 99990
							bs.Parent = bf.getGuiParent()
							local bt = _iw("Frame")
							bt.AnchorPoint = _v2(0.5, 0.5)
							bt.Position = _us(0.5, 0.5)
							bt.Size = _uo(40, 40)
							bt.BackgroundTransparency = 1
							bt.Parent = bs
							local function bu(bw)
								local f = _iw("Frame")
								f.Name = bw
								f.BorderSizePixel = 0
								f.BackgroundColor3 = _cn(1, 1, 1)
								f.Parent = bt
								local st = _iw("UIStroke")
								st.Thickness = 1
								st.Color = _cn(0, 0, 0)
								st.Transparency = 0.25
								st.Parent = f
								return f
							end
							local bw = {
								Root = bt,
								Top = bu("Top"),
								Bottom = bu("Bottom"),
								Left = bu("Left"),
								Right = bu("Right"),
								Dot = bu("CenterDot"),
							}
							local bx = _iw("UICorner")
							bx.CornerRadius = UDim.new(1, 0)
							bx.Parent = bw.Dot
							bm.CrossGui = bs
							bm.CrossParts = bw
							return bw
						end
						local function bs()
							if bm.PerfGui then
								_pc(function()
									bm.PerfGui:Destroy()
								end)
								bm.PerfGui = nil
								bm.PerfLabel = nil
							end
						end
						local function bt()
							if bm.PerfGui and bm.PerfGui.Parent and bm.PerfLabel then
								return bm.PerfLabel
							end
							bs()
							local bu = _iw("ScreenGui")
							bu.Name = "KatalystHubHVPerfHud"
							bu.IgnoreGuiInset = _T
							bu.ResetOnSpawn = _F
							bu.DisplayOrder = 99980
							bu.Parent = bf.getGuiParent()
							local bw = _iw("Frame")
							bw.AnchorPoint = _v2(0.5, 0)
							bw.Position = _un(0.5, 0, 0, 12)
							bw.AutomaticSize = Enum.AutomaticSize.X
							bw.Size = _uo(0, 26)
							bw.BackgroundColor3 = _cr(16, 16, 18)
							bw.BackgroundTransparency = 0.15
							bw.BorderSizePixel = 0
							bw.Parent = bu
							local bx = _iw("UIPadding")
							bx.PaddingLeft = UDim.new(0, 10)
							bx.PaddingRight = UDim.new(0, 10)
							bx.Parent = bw
							local by = _iw("UICorner")
							by.CornerRadius = UDim.new(0, 6)
							by.Parent = bw
							local bz = _iw("UIStroke")
							bz.Thickness = 1
							bz.Color = _cr(48, 48, 56)
							bz.Parent = bw
							local bA = _iw("TextLabel")
							bA.AutomaticSize = Enum.AutomaticSize.X
							bA.Size = _us(0, 1)
							bA.BackgroundTransparency = 1
							bA.Font = Enum.Font.GothamMedium
							bA.TextSize = 12
							bA.TextColor3 = _cr(238, 240, 245)
							bA.Text = "Huss Valley | 60 fps"
							bA.Parent = bw
							bm.PerfGui = bu
							bm.PerfLabel = bA
							return bA
						end
						local function bu()
							if not a7 then
								return 0
							end
							local ok, bw = _pc(function()
								local bx = a7:FindFirstChild("Network")
								local by = bx and bx:FindFirstChild("ServerStatsItem")
								local bz = by and by:FindFirstChild("Data Ping")
								return bz and _mf(bz:GetValue()) or 0
							end)
							return ok and _tn(bw) or 0
						end
						local function bw(bx)
							if bx then
								if a2 then
									if bl.SavedLighting.GlobalShadows == nil then
										bl.SavedLighting.GlobalShadows = a2.GlobalShadows
										bl.SavedLighting.Brightness = a2.Brightness
									end
									a2.GlobalShadows = _F
									a2.Brightness = _mx(a2.Brightness, 2)
									for _, by in _ip(a2:GetChildren()) do
										if
											by:IsA("PostEffect")
											or by:IsA("BloomEffect")
											or by:IsA("BlurEffect")
											or by:IsA("DepthOfFieldEffect")
											or by:IsA("SunRaysEffect")
										then
											if bl.SavedPostEffects[by] == nil then
												bl.SavedPostEffects[by] = by.Enabled
											end
											_pc(function()
												by.Enabled = _F
											end)
										end
									end
								end
								local ws = bc or workspace
								if ws then
									for _, by in _ip(ws:GetDescendants()) do
										if
											by:IsA("ParticleEmitter")
											or by:IsA("Trail")
											or by:IsA("Smoke")
											or by:IsA("Fire")
											or by:IsA("Sparkles")
										then
											if bl.DisabledParticles[by] == nil then
												bl.DisabledParticles[by] = by.Enabled
											end
											_pc(function()
												by.Enabled = _F
											end)
										end
									end
								end
							else
								if a2 and bl.SavedLighting.GlobalShadows ~= nil and not aK("Fullbright", _F) then
									a2.GlobalShadows = bl.SavedLighting.GlobalShadows
									a2.Brightness = bl.SavedLighting.Brightness
								end
								for by, bz in _pr(bl.SavedPostEffects) do
									if by and by.Parent then
										_pc(function()
											by.Enabled = bz
										end)
									end
								end
								table.clear(bl.SavedPostEffects)
								for by, bz in _pr(bl.DisabledParticles) do
									if by and by.Parent then
										_pc(function()
											by.Enabled = bz
										end)
									end
								end
								table.clear(bl.DisabledParticles)
							end
						end
						bm.applyFPSBoost = bw
						local function bx(by)
							aR.HidePlayers = by == _T
							if not aY then
								return
							end
							if aR.HidePlayers then
								for _, bz in _ip(aY:GetPlayers()) do
									if bz ~= bd and bz.Character then
										for _, bA in _ip(bz.Character:GetDescendants()) do
											if bA:IsA("BasePart") or bA:IsA("Decal") then
												if bm.HiddenPlayers[bA] == nil then
													bm.HiddenPlayers[bA] = bA.Transparency
												end
												bA.Transparency = 1
											end
										end
									end
								end
							else
								for bz, bA in _pr(bm.HiddenPlayers) do
									if bz and bz.Parent then
										_pc(function()
											bz.Transparency = bA
										end)
									end
								end
								table.clear(bm.HiddenPlayers)
							end
						end
						bm.setHidePlayers = bx
						local function by(bz)
							aR.Disable3DRendering = bz == _T
							if aZ and type(aZ.Set3dRenderingEnabled) == "function" then
								_pc(aZ.Set3dRenderingEnabled, aZ, not aR.Disable3DRendering)
							end
						end
						bm.setDisable3DRendering = by
						local function bz(bA)
							aR.HideScreenAFK = bA == _T
							if aR.HideScreenAFK then
								if not bm.AfkCurtainGui or not bm.AfkCurtainGui.Parent then
									local bB = _iw("ScreenGui")
									bB.Name = "_KH_HV_AfkCurtain"
									bB.IgnoreGuiInset = _T
									bB.ResetOnSpawn = _F
									bB.DisplayOrder = 500
									bB.Parent = bf.getGuiParent()
									local bg = _iw("Frame")
									bg.Size = _us(1, 1)
									bg.BackgroundColor3 = _cr(10, 12, 16)
									bg.BorderSizePixel = 0
									bg.Parent = bB
									local bC = _iw("TextLabel")
									bC.AnchorPoint = _v2(0.5, 0.5)
									bC.Position = _us(0.5, 0.5)
									bC.Size = _uo(360, 60)
									bC.BackgroundTransparency = 1
									bC.Font = Enum.Font.GothamBold
									bC.TextSize = 18
									bC.TextColor3 = _cr(200, 210, 225)
									bC.Text = "AFK Screen Hidden — Katalyst Active"
									bC.Parent = bg
									bm.AfkCurtainGui = bB
								end
							elseif bm.AfkCurtainGui then
								_pc(function()
									bm.AfkCurtainGui:Destroy()
								end)
								bm.AfkCurtainGui = nil
							end
						end
						bm.setHideScreenAFK = bz
						local function bA(bB, bC)
							aR.FPSCapEnabled = bB == _T
							if bC ~= nil then
								aR.FPSCap = _mc(_tn(bC) or 60, 15, 240)
							end
							local bD = aV("setfpscap")
							if type(bD) == "function" then
								_pc(bD, aR.FPSCapEnabled and aR.FPSCap or 60)
							end
						end
						bm.applyFPSCap = bA
						local function bB(dt)
							local bC = os.clock()
							if dt and dt > 0 then
								bm.CurrentFPS = _mf((bm.CurrentFPS * 0.9) + ((1 / dt) * 0.1) + 0.5)
							end
							if aK("CustomCrosshair", _F) == _T then
								local bD = br()
								local sz = _mc(_mf(_tn(aK("CrosshairSize", 8)) or 8), 2, 30)
								local bE = _mc(_mf(_tn(aK("CrosshairGap", 4)) or 4), 0, 24)
								local bF = _mc(_mf(_tn(aK("CrosshairThickness", 2)) or 2), 1, 8)
								local bG = aK("CrosshairColor", _cr(0, 225, 255))
								if _tf(bG) ~= "Color3" then
									bG = _cr(0, 225, 255)
								end
								if aK("FollowCursor", _F) == _T and a0 then
									local m = a0:GetMouseLocation()
									bD.Root.Position = _uo(m.X, m.Y)
								else
									bD.Root.Position = _us(0.5, 0.5)
								end
								bD.Top.BackgroundColor3 = bG
								bD.Bottom.BackgroundColor3 = bG
								bD.Left.BackgroundColor3 = bG
								bD.Right.BackgroundColor3 = bG
								bD.Dot.BackgroundColor3 = bG
								bD.Top.AnchorPoint = _v2(0.5, 1)
								bD.Top.Position = _un(0.5, 0, 0.5, -bE)
								bD.Top.Size = _uo(bF, sz)
								bD.Bottom.AnchorPoint = _v2(0.5, 0)
								bD.Bottom.Position = _un(0.5, 0, 0.5, bE)
								bD.Bottom.Size = _uo(bF, sz)
								bD.Left.AnchorPoint = _v2(1, 0.5)
								bD.Left.Position = _un(0.5, -bE, 0.5, 0)
								bD.Left.Size = _uo(sz, bF)
								bD.Right.AnchorPoint = _v2(0, 0.5)
								bD.Right.Position = _un(0.5, bE, 0.5, 0)
								bD.Right.Size = _uo(sz, bF)
								bD.Dot.AnchorPoint = _v2(0.5, 0.5)
								bD.Dot.Position = _us(0.5, 0.5)
								bD.Dot.Size = _uo(_mx(2, bF), _mx(2, bF))
							elseif bm.CrossGui then
								bq()
							end
							if aK("PerfOverlay", _F) == _T then
								local bD = bt()
								if (bC - bm.LastPerfAt) >= 0.4 then
									bm.LastPerfAt = bC
									local bE = bu()
									local bF = 0
									if a7 and type(a7.GetTotalMemoryUsageMb) == "function" then
										local bG, m = _pc(a7.GetTotalMemoryUsageMb, a7)
										if bG and type(m) == "number" then
											bF = _mf(m)
										end
									end
									local bG = bf.formatClockShort(bC - bm.StartedClock)
									local bH = aY and #aY:GetPlayers() or 0
									local bI = bf.getPlayerRoleSafe(bd)
									bD.Text = _sf(
										"Huss Valley [%s]  |  %d fps  |  %d ms  |  %d MB  |  %d plrs  |  %s",
										bI,
										bm.CurrentFPS,
										bE,
										bF,
										bH,
										bG
									)
								end
							elseif bm.PerfGui then
								bs()
							end
						end
						bm.step = bB
						function bm.cleanup()
							bq()
							bs()
							bz(_F)
							by(_F)
							bx(_F)
							bw(_F)
						end
						if aU then
							local bC = bf.getOrCreateGroupbox(aU, "Crosshair & Performance", "cpu")
							bf.addToggleSafe(bC, "CustomCrosshair", {
								Text = "Center Crosshair",
								Default = _F,
								Callback = function(bD)
									aR.CustomCrosshair = bD == _T
									if not aR.CustomCrosshair then
										bq()
									end
								end,
							})
							bf.addToggleSafe(bC, "FollowCursor", {
								Text = "Follow Mouse Cursor",
								Default = _F,
								Callback = function(bD)
									aR.FollowCursor = bD == _T
								end,
							})
							bf.addColorPickerSafe(bC, "CrosshairColor", {
								Text = "Crosshair Color",
								Default = _cr(0, 225, 255),
								Callback = function(bD)
									if _tf(bD) == "Color3" then
										aR.CrosshairColor = bD
									end
								end,
							})
							bf.addSliderSafe(bC, "CrosshairSize", {
								Text = "Crosshair Length",
								Default = 8,
								Min = 2,
								Max = 24,
								Decimals = 0,
								Callback = function(bD)
									aR.CrosshairSize = _tn(bD) or 8
								end,
							})
							bf.addSliderSafe(bC, "CrosshairGap", {
								Text = "Crosshair Gap",
								Default = 4,
								Min = 0,
								Max = 20,
								Decimals = 0,
								Callback = function(bD)
									aR.CrosshairGap = _tn(bD) or 4
								end,
							})
							bf.addSliderSafe(bC, "CrosshairThickness", {
								Text = "Crosshair Thickness",
								Default = 2,
								Min = 1,
								Max = 6,
								Decimals = 0,
								Callback = function(bD)
									aR.CrosshairThickness = _tn(bD) or 2
								end,
							})
							bf.addToggleSafe(bC, "FPSBoost", {
								Text = "Boost FPS (Graphics Optimizer)",
								Description = "Disables particles, blur and global shadows",
								Default = _F,
								Callback = function(bD)
									aR.FPSBoost = bD == _T
									bw(aR.FPSBoost)
								end,
							})
							bf.addToggleSafe(bC, "HidePlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(bD)
									bx(bD)
								end,
							})
							bf.addToggleSafe(bC, "Disable3DRendering", {
								Text = "Disable 3D Rendering (AFK)",
								Default = _F,
								Callback = function(bD)
									by(bD)
								end,
							})
							bf.addToggleSafe(bC, "HideScreenAFK", {
								Text = "Hide Screen (AFK)",
								Default = _F,
								Callback = function(bD)
									bz(bD)
								end,
							})
							bf.addToggleSafe(bC, "FPSCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(bD)
									bA(bD, aR.FPSCap)
								end,
							})
							bf.addSliderSafe(bC, "FPSCap", {
								Text = "FPS Limit",
								Default = 60,
								Min = 15,
								Max = 240,
								Decimals = 0,
								Callback = function(bD)
									bA(aR.FPSCapEnabled, bD)
								end,
							})
							bf.addToggleSafe(bC, "PerfOverlay", {
								Text = "Performance HUD",
								Description = "Shows FPS, ping, memory, players and uptime",
								Default = _F,
								Callback = function(bD)
									aR.PerfOverlay = bD == _T
									if not aR.PerfOverlay then
										bs()
									end
								end,
							})
						end
					end
					do
						local function bq()
							local br = aV("getconnections")
							if type(br) ~= "function" or not a_ then
								return 0
							end
							local bs, bt = _pc(br, a_.Error)
							if not bs or type(bt) ~= "table" then
								return 0
							end
							local bu = 0
							for _, bw in _ip(bt) do
								_pc(function()
									if bw.Disable then
										bw:Disable()
										bu += 1
									elseif bw.Disconnect then
										bw:Disconnect()
										bu += 1
									end
								end)
							end
							bn.ErrorConnsDisabled = _T
							return bu
						end
						bn.suppressScriptErrors = bq
						local function br()
							if a5 then
								_pc(function()
									a5:CaptureController()
									a5:ClickButton2(_v2(0, 0))
								end)
							end
							if a6 then
								_pc(function()
									a6:SendKeyEvent(_T, Enum.KeyCode.Unknown, _F, game)
									task.defer(function()
										_pc(function()
											a6:SendKeyEvent(_F, Enum.KeyCode.Unknown, _F, game)
										end)
									end)
								end)
							end
							bn.LastAFKPulseAt = os.clock()
						end
						bn.pulseAntiAFK = br
						local function bs(bt)
							aR.StreamerMode = bt == _T
							if not aY then
								return
							end
							if aR.StreamerMode then
								if bd then
									if bn.StreamerOrigNames[bd] == nil then
										bn.StreamerOrigNames[bd] = bd.DisplayName
									end
									_pc(function()
										bd.DisplayName = "KatalystHubUser"
									end)
								end
							else
								for bu, bw in _pr(bn.StreamerOrigNames) do
									if bu and bu.Parent then
										_pc(function()
											bu.DisplayName = bw
										end)
									end
								end
								table.clear(bn.StreamerOrigNames)
							end
						end
						bn.setStreamerMode = bs
						local function bt(bu)
							bf.clearTrackedConn("HVTPDeathChar")
							bf.clearTrackedConn("HVTPDeathDied")
							bn.LastDeathCFrame = nil
							if not bu or not bd then
								return
							end
							local function bw(bx)
								bf.clearTrackedConn("HVTPDeathDied")
								if not bx then
									return
								end
								local by = bx:FindFirstChildOfClass("Humanoid") or bx:WaitForChild("Humanoid", 5)
								local bz = bx:FindFirstChild("HumanoidRootPart")
									or bx:WaitForChild("HumanoidRootPart", 5)
								if not by or not bz then
									return
								end
								bn.LastDeathCFrame = bz.CFrame
								bf.trackConn("HVTPDeathDied", by.Died, function()
									if not aK("TPOnDeath", _F) then
										return
									end
									local bA = bn.LastDeathCFrame
									if not bA or not bd.CharacterAdded then
										return
									end
									local bB = bd.CharacterAdded:Wait()
									if not aK("TPOnDeath", _F) or not bB then
										return
									end
									local bC = bB:WaitForChild("HumanoidRootPart", 6)
									if bC and bC.Parent then
										_tkw(0.15)
										bC.CFrame = bA
										bC.AssemblyLinearVelocity = _V3.zero
									end
								end)
							end
							if bd.Character then
								_tks(bw, bd.Character)
							end
							bf.trackConn("HVTPDeathChar", bd.CharacterAdded, function(bx)
								_tkw(0.25)
								bw(bx)
							end)
						end
						bn.setupTPOnDeath = bt
						local function bu()
							if not a8 then
								return
							end
							local bw, bx = _pc(function()
								return a8.ErrorMessageChanged
							end)
							if not bw or not bx then
								return
							end
							bf.trackConn("HVBanWatchError", bx, function()
								local by, bz = _pc(function()
									return a8:GetErrorMessage()
								end)
								local bA, bB = _pc(function()
									return a8:GetErrorCode()
								end)
								if not by or type(bz) ~= "string" or bz == "" then
									return
								end
								local bC = _sf("[%s] %s", bA and _ts(bB) or "Err", bz:sub(1, 140))
								if aK("BanWatch", _T) then
									bf.safeNotify("Disconnect / Error", bC, "Warning", 5)
									if aK("WebhookOnDisconnect", _F) and bp.emit then
										bp.emit("Disconnect / Kick", bC)
									end
								end
								if aK("AutoRejoinDisconnect", _F) and not bn.RejoinQueued then
									bn.RejoinQueued = _T
									local bD = _mc(_tn(aK("AutoRejoinDelay", 4)) or 4, 1, 30)
									_tkd(bD, function()
										if not S.Unloaded and aK("AutoRejoinDisconnect", _F) then
											bo.rejoinSameSpot()
										end
									end)
								end
							end)
						end
						local function bw()
							if not bd then
								return
							end
							local bx, by = _pc(function()
								return bd.Chatted
							end)
							if not bx or not by then
								return
							end
							bf.trackConn("HVLocalChatted", by, function(bz)
								if type(bz) ~= "string" then
									return
								end
								_tin(bn.ChatHistory, { at = os.time(), text = bz:sub(1, 200) })
								if #bn.ChatHistory > 30 then
									_trm(bn.ChatHistory, 1)
								end
								if not aK("ChatCommands", _F) then
									return
								end
								local bA = bz:match("^%s*(.-)%s*$"):lower()
								if bA == ";rejoin" or bA == "/zh rejoin" then
									bo.rejoinSameSpot()
								elseif bA == ";hop" or bA == "/zh hop" then
									bo.performHop(aK("HopTo", "Smallest"))
								elseif bA == ";spot" or bA == "/zh spot" then
									local bB = bf.getRoot()
									if bB then
										local p = bB.Position
										local bC = _sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
										bf.safeSetClipboard(bC)
										bf.safeNotify("Coordinates", "Copied " .. bC, "Success", 3)
									end
								elseif bA == ";fly" then
									local bB = bf.getControl("FlyToggle")
									if bB and type(bB.SetValue) == "function" then
										bB:SetValue(not aK("FlyToggle", _F))
									end
								elseif bA == ";noclip" then
									local bB = bf.getControl("NoclipToggle")
									if bB and type(bB.SetValue) == "function" then
										bB:SetValue(not aK("NoclipToggle", _F))
									end
								end
							end)
						end
						local function bx()
							local by = os.clock()
							local bz = _mx(30, _tn(aK("IdleInterval", 180)) or 180)
							if (aK("IdleKeepAlive", _F) or aK("HVAntiIdle", _F)) and (by - bn.LastAFKPulseAt) >= bz then
								br()
							end
							if aK("TPOnDeath", _F) == _T then
								local bA = bf.getHumanoid()
								local bB = bf.getRoot()
								if bA and bA.Health > 0 and bB and bB.Parent then
									bn.LastDeathCFrame = bB.CFrame
								end
							end
							if aK("NearbyAlert", _F) == _T and (by - bn.LastNearbyCheck) >= 0.4 then
								bn.LastNearbyCheck = by
								local bA = bf.getRoot()
								local bB = _tn(aK("NearbyDist", 45)) or 45
								if bA and aY then
									for _, bC in _ip(aY:GetPlayers()) do
										if bC ~= bd then
											local bD = bf.getRoot(bC)
											if bD then
												local d = (bD.Position - bA.Position).Magnitude
												if d <= bB and not bn.NearbyInside[bC] then
													bn.NearbyInside[bC] = _T
													local bE = bf.getPlayerRoleSafe(bC)
													bf.safeNotify(
														"Proximity Alert",
														_sf("%s (%s) is %dm away", bC.Name, bE, _mf(d)),
														"Warning",
														3
													)
													if aK("WebhookOnNearby", _F) and bp.emit then
														bp.emit(
															"Proximity Alert",
															_sf("%s [%s] entered %dm range", bC.Name, bE, _mf(d))
														)
													end
												elseif d > (bB + 10) and bn.NearbyInside[bC] then
													bn.NearbyInside[bC] = nil
												end
											else
												bn.NearbyInside[bC] = nil
											end
										end
									end
								end
							end
						end
						bn.step = bx
						function bn.cleanup()
							bt(_F)
							bs(_F)
							table.clear(bn.NearbyInside)
						end
						bu()
						bw()
						if bd and bd.Idled then
							bf.trackConn("HVExtIdleConn", bd.Idled, function()
								if aK("IdleKeepAlive", _F) or aK("HVAntiIdle", _F) then
									br()
								end
							end)
						end
						if aU then
							local by = bf.getOrCreateGroupbox(aU, "AFK & Debug", "terminal")
							bf.addToggleSafe(by, "IdleKeepAlive", {
								Text = "Idle Keep-Alive Pulse",
								Description = "Sends periodic VirtualUser / VIM keep-alive pulses",
								Default = _F,
								Callback = function(bz)
									aR.IdleKeepAlive = bz == _T
									if aR.IdleKeepAlive then
										br()
									end
								end,
							})
							bf.addSliderSafe(by, "IdleInterval", {
								Text = "Keep-Alive Interval (s)",
								Default = 180,
								Min = 30,
								Max = 600,
								Decimals = 0,
								Callback = function(bz)
									aR.IdleInterval = _mc(_tn(bz) or 180, 30, 600)
								end,
							})
							bf.addToggleSafe(by, "BanWatch", {
								Text = "Disconnect / Kick Watch",
								Description = "Notifies and logs GuiService disconnect errors",
								Default = _T,
								Callback = function(bz)
									aR.BanWatch = bz == _T
								end,
							})
							bf.addToggleSafe(by, "AutoRejoinDisconnect", {
								Text = "Auto Rejoin on Disconnect",
								Description = "Rejoins automatically if disconnected or kicked",
								Default = _F,
								Callback = function(bz)
									aR.AutoRejoinDisconnect = bz == _T
									bn.RejoinQueued = _F
								end,
							})
							bf.addSliderSafe(by, "AutoRejoinDelay", {
								Text = "Auto Rejoin Delay (s)",
								Default = 4,
								Min = 1,
								Max = 20,
								Decimals = 0,
								Callback = function(bz)
									aR.AutoRejoinDelay = _mc(_tn(bz) or 4, 1, 20)
								end,
							})
							bf.addToggleSafe(by, "SuppressScriptErrors", {
								Text = "Suppress Script Errors",
								Description = "Disables ScriptContext.Error connections",
								Default = _F,
								Callback = function(bz)
									aR.SuppressScriptErrors = bz == _T
									if aR.SuppressScriptErrors then
										bq()
									end
								end,
							})
							bf.addToggleSafe(by, "TPOnDeath", {
								Text = "TP Back on Death",
								Default = _F,
								Callback = function(bz)
									aR.TPOnDeath = bz == _T
									bt(aR.TPOnDeath)
								end,
							})
							bf.addToggleSafe(by, "NearbyAlert", {
								Text = "Proximity Alert",
								Description = "Alerts when a player or catcher enters range",
								Default = _F,
								Callback = function(bz)
									aR.NearbyAlert = bz == _T
									if not aR.NearbyAlert then
										table.clear(bn.NearbyInside)
									end
								end,
							})
							bf.addSliderSafe(by, "NearbyDist", {
								Text = "Proximity Range",
								Default = 45,
								Min = 15,
								Max = 150,
								Decimals = 0,
								Callback = function(bz)
									aR.NearbyDist = _tn(bz) or 45
								end,
							})
							bf.addToggleSafe(by, "ChatCommands", {
								Text = "Local Chat Commands",
								Description = "Enables ;rejoin, ;hop, ;spot, ;fly, ;noclip",
								Default = _F,
								Callback = function(bz)
									aR.ChatCommands = bz == _T
								end,
							})
							bf.addToggleSafe(by, "StreamerMode", {
								Text = "Streamer Mode",
								Description = "Masks your local DisplayName",
								Default = _F,
								Callback = function(bz)
									bs(bz)
								end,
							})
						end
					end
					do
						local bq = nil
						local function br()
							local bs = bf.safeReadFile(bo.RecentServersFile)
							local bt = {}
							if bs and a4 then
								local ok, bu = _pc(a4.JSONDecode, a4, bs)
								if ok and type(bu) == "table" then
									bt = bu
								end
							end
							local bu = {
								{
									placeId = game.PlaceId,
									jobId = game.JobId,
									at = os.time(),
									players = aY and #aY:GetPlayers() or 1,
								},
							}
							for _, bw in _ip(bt) do
								if type(bw) == "table" and bw.jobId and bw.jobId ~= game.JobId then
									_tin(bu, bw)
									if #bu >= 12 then
										break
									end
								end
							end
							bo.RecentServers = bu
							if a4 then
								_pc(function()
									bf.safeWriteFile(bo.RecentServersFile, a4:JSONEncode(bu))
								end)
							end
						end
						local function bs()
							local bt = {}
							table.clear(bo.RecentLabelMap)
							for bu, bw in _ip(bo.RecentServers) do
								if bw.jobId and bw.jobId ~= game.JobId then
									local bx = bf.formatClockShort(_mx(0, os.time() - (_tn(bw.at) or os.time())))
									local by = _sf("#%d  %d plrs  (%s ago)", bu, _tn(bw.players) or 0, bx)
									_tin(bt, by)
									bo.RecentLabelMap[by] = bw
								end
							end
							if #bt == 0 then
								bt[1] = "No recent servers"
							end
							return bt
						end
						local function bt()
							local bu = bf.safeReadFile(bo.RejoinSpotFile)
							if not bu or not a4 then
								return
							end
							local ok, bw = _pc(a4.JSONDecode, a4, bu)
							if not ok or type(bw) ~= "table" then
								return
							end
							if _tn(bw.place) ~= game.PlaceId or (os.time() - (_tn(bw.at) or 0)) > 180 then
								bf.safeDeleteFile(bo.RejoinSpotFile)
								return
							end
							if type(bw.cf) == "table" and #bw.cf >= 12 then
								bf.safeDeleteFile(bo.RejoinSpotFile)
								_tks(function()
									local bx = os.clock() + 12
									while os.clock() < bx do
										local by = bf.getRoot()
										if by and by.Parent then
											local c = bw.cf
											by.CFrame = _cf(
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
											by.AssemblyLinearVelocity = _V3.zero
											bf.safeNotify("Rejoin Same Spot", "Restored saved position", "Success", 3)
											break
										end
										_tkw(0.2)
									end
								end)
							end
						end
						local function bu(bw)
							if not a4 then
								return {}
							end
							local bx = (bw == "Asc") and "Asc" or "Desc"
							local by = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bx
							)
							local ok, bz = bf.safeHttpGet(by)
							if not ok or type(bz) ~= "string" then
								return {}
							end
							local bA, bB = _pc(a4.JSONDecode, a4, bz)
							if not bA or type(bB) ~= "table" or type(bB.data) ~= "table" then
								return {}
							end
							local bC = _tn(aK("ServerMinPlayers", 0)) or 0
							local bD = _tn(aK("ServerMaxPlayers", 100)) or 100
							local bE = {}
							for _, bF in _ip(bB.data) do
								if type(bF) == "table" and bF.id and bF.id ~= game.JobId then
									local bG = _tn(bF.playing) or 0
									local bH = _tn(bF.maxPlayers) or 100
									if bG < bH and bG >= bC and bG <= bD then
										_tin(bE, bF)
									end
								end
							end
							return bE
						end
						bo.fetchServers = bu
						local function bw(bx, by)
							if not a3 or not bd then
								return _F
							end
							local bz = _tn(bx) or game.PlaceId
							local bA = _ts(by or "")
							local ok = _pc(function()
								if bA ~= "" then
									a3:TeleportToPlaceInstance(bz, bA, bd)
								else
									a3:Teleport(bz, bd)
								end
							end)
							if not ok then
								bf.safeNotify("Server", "Couldn't join that server", "Error", 3)
							end
							return ok
						end
						bo.teleportSafe = bw
						local function bx(by)
							_tks(function()
								local bz = _ts(by or aK("HopTo", "Smallest"))
								local bA = (bz == "Smallest" or bz == "Server Age") and "Asc" or "Desc"
								local bB = bu(bA)
								if #bB == 0 then
									bf.safeNotify("Server Hop", "No other open server found, rejoining", "Warning", 3)
									bw(game.PlaceId, game.JobId)
									return
								end
								local bC = bB[1]
								if bz == "Lowest Ping" then
									table.sort(bB, function(a, b)
										return (a.ping or 9999) < (b.ping or 9999)
									end)
									bC = bB[1]
								elseif bz == "Smallest" then
									table.sort(bB, function(a, b)
										return (a.playing or 0) < (b.playing or 0)
									end)
									bC = bB[1]
								elseif bz == "Fullest" then
									table.sort(bB, function(a, b)
										return (a.playing or 0) > (b.playing or 0)
									end)
									bC = bB[1]
								elseif bz == "Random" then
									bC = bB[math.random(1, #bB)]
								end
								bf.safeNotify(
									"Server Hop",
									_sf("Hopping to a server with %d players", bC.playing or 0),
									"Info",
									3
								)
								if aK("WebhookOnHop", _F) and bp.emit then
									bp.emit(
										"Server Hop",
										_sf(
											"Hopped (%s) -> %s (%d/%d)",
											bz,
											_ts(bC.id),
											bC.playing or 0,
											bC.maxPlayers or 0
										)
									)
								end
								bw(game.PlaceId, bC.id)
							end)
						end
						bo.performHop = bx
						local function by()
							_tks(function()
								local bz = (aK("ServerBrowserOrder", "Desc") == "Asc") and "Asc" or "Desc"
								local bA = bu(bz)
								local bB = {}
								table.clear(bo.ServerListMap)
								for bC, bD in _ip(bA) do
									local bE = bD.ping and (_ts(bD.ping) .. " ms") or ""
									local bF =
										_sf("#%d  %d/%d players  %s", bC, bD.playing or 0, bD.maxPlayers or 0, bE)
									bB[bC] = bF
									bo.ServerListMap[bF] = bD.id
									if bC >= 40 then
										break
									end
								end
								if #bB == 0 then
									bB[1] = "No other servers"
								end
								local bC = bf.getControl("ServerPick")
								if bC and type(bC.SetValues) == "function" then
									_pc(bC.SetValues, bC, bB)
								end
								bf.safeNotify("Servers", _sf("%d servers found", #bA), "Info", 2)
							end)
						end
						bo.refreshList = by
						local function bz()
							local bA = bf.getRoot()
							if bA and a4 then
								local bB =
									a4:JSONEncode({ place = game.PlaceId, at = os.time(), cf = {
										bA.CFrame:GetComponents(),
									} })
								bf.safeWriteFile(bo.RejoinSpotFile, bB)
							end
							bf.safeNotify("Rejoin", "Rejoining this server", "Info", 3)
							if aY and #aY:GetPlayers() <= 1 then
								bw(game.PlaceId, "")
							else
								bw(game.PlaceId, game.JobId)
							end
						end
						bo.rejoinSameSpot = bz
						local function bA(bB)
							local bC = _ts(bB or aK("ServerLink", "") or "")
							local bD = bC:match("gameInstanceId=([%x%-]+)")
								or bC:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
								or bC:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
							local bE = _tn(bC:match("placeId=(%d+)") or bC:match("roblox%.com/games/(%d+)"))
								or game.PlaceId
							if bD and #bD > 8 then
								bw(bE, bD)
							else
								bf.safeNotify("Server", "That isn't a server link", "Error", 3)
							end
						end
						bo.joinByLink = bA
						local function bB()
							local bC = aK("HopTimer", _F) == _T
							if not bC then
								bo.HopDeadline = nil
								if bq then
									bq:SetText("Hop Timer: Off")
								end
								return
							end
							local bD = _mx(1, _tn(aK("HopTimerMinutes", 30)) or 30)
							if not bo.HopDeadline then
								bo.HopDeadline = os.clock() + bD * 60
								return
							end
							local bE = bo.HopDeadline - os.clock()
							if bE <= 0 then
								bo.HopDeadline = nil
								bf.safeNotify("Hop Timer", "Time's up, hopping servers", "Info", 3)
								bx(aK("HopTo", "Smallest"))
							else
								local rm = _mf(bE / 60)
								local rs = _mf(bE % 60)
								if bq then
									bq:SetText(_sf("Hopping in %d:%02d", rm, rs))
								end
								if bE <= 60 and (os.clock() - bo.LastTimerNotify) >= 15 then
									bo.LastTimerNotify = os.clock()
									bf.safeNotify("Hop Timer", _sf("Hopping in %d:%02d", rm, rs), "Info", 2)
								end
							end
						end
						bo.step = bB
						br()
						bt()
						if aU then
							local bC = bf.getOrCreateGroupbox(aU, "Server", "globe")
							bf.addDropdownSafe(bC, "HopTo", {
								Text = "Hop Mode",
								Values = { "Smallest", "Fullest", "Lowest Ping", "Random", "Server Age" },
								Default = "Smallest",
								Callback = function(bD)
									aR.HopTo = _ts(bD or "Smallest")
								end,
							})
							bf.addButtonSafe(bC, {
								Text = "Smart Server Hop",
								Description = "Hops using the selected Hop Mode",
								Callback = function()
									bx(aR.HopTo)
								end,
							})
							bf.addDropdownSafe(bC, "ServerBrowserOrder", {
								Text = "Browser Sort",
								Values = { "Desc", "Asc" },
								Default = "Desc",
								Callback = function(bD)
									aR.ServerBrowserOrder = _ts(bD or "Desc")
								end,
							})
							bf.addSliderSafe(bC, "ServerMinPlayers", {
								Text = "Min Players",
								Default = 0,
								Min = 0,
								Max = 50,
								Decimals = 0,
								Callback = function(bD)
									aR.ServerMinPlayers = _tn(bD) or 0
								end,
							})
							bf.addSliderSafe(bC, "ServerMaxPlayers", {
								Text = "Max Players",
								Default = 100,
								Min = 1,
								Max = 100,
								Decimals = 0,
								Callback = function(bD)
									aR.ServerMaxPlayers = _tn(bD) or 100
								end,
							})
							bf.addDropdownSafe(bC, "ServerPick", {
								Text = "Server Browser",
								Values = { "Press Refresh" },
								Default = nil,
								Callback = function(bD)
									aR.ServerPick = _ts(bD or "")
								end,
							})
							bf.addButtonSafe(bC, {
								Text = "Refresh Servers",
								Callback = function()
									by()
								end,
							})
							bf.addButtonSafe(bC, {
								Text = "Join Selected Server",
								Callback = function()
									local bD = _ts(aK("ServerPick", "") or "")
									local id = bo.ServerListMap[bD]
									if id then
										bw(game.PlaceId, id)
									else
										bf.safeNotify("Servers", "Pick a server first", "Warning", 2)
									end
								end,
							})
							bf.addDropdownSafe(bC, "RecentServersList", {
								Text = "Recent Servers",
								Description = "Servers of this game you were in",
								Values = bs(),
								Default = nil,
								Callback = function(bD)
									bo.SelectedRecentLabel = _ts(bD or "")
								end,
							})
							bf.addButtonSafe(bC, {
								Text = "Join Recent Server",
								Callback = function()
									local bD = bo.RecentLabelMap[bo.SelectedRecentLabel]
									if bD and bD.jobId then
										bw(bD.placeId, bD.jobId)
									else
										bf.safeNotify("Recent Servers", "Pick a recent server first", "Warning", 2)
									end
								end,
							})
							bf.addInputSafe(bC, "ServerLink", {
								Text = "Server Link / JobId",
								Placeholder = "Paste a Roblox server link or JobId",
								Default = "",
								Callback = function(bD)
									aR.ServerLink = _ts(bD or "")
								end,
							})
							bf.addButtonSafe(bC, {
								Text = "Join Server Link",
								Callback = function()
									bA(aR.ServerLink)
								end,
							})
							bf.addButtonSafe(bC, {
								Text = "Rejoin Same Spot",
								Description = "Rejoins and restores your current position",
								Callback = function()
									bz()
								end,
							})
							bf.addButtonSafe(bC, {
								Text = "Copy Server Link",
								Callback = function()
									local bD = _sf(
										"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
										game.PlaceId,
										_ts(game.JobId)
									)
									if bf.safeSetClipboard(bD) then
										bf.safeNotify("Server", "Server link copied", "Success", 2)
									end
								end,
							})
							bf.addButtonSafe(bC, {
								Text = "Copy Job ID",
								Callback = function()
									if bf.safeSetClipboard(_ts(game.JobId)) then
										bf.safeNotify("Server", "Job ID copied", "Success", 2)
									else
										bf.safeNotify("Server", "Couldn't copy it", "Error", 2)
									end
								end,
							})
							bf.addToggleSafe(bC, "HopTimer", {
								Text = "Server Hop Timer",
								Description = "Hops servers when the time's up",
								Default = _F,
								Callback = function(bD)
									aR.HopTimer = bD == _T
									bo.HopDeadline = aR.HopTimer and (os.clock() + (_tn(aR.HopTimerMinutes) or 30) * 60)
										or nil
								end,
							})
							bf.addSliderSafe(bC, "HopTimerMinutes", {
								Text = "Hop Timer (Minutes)",
								Default = 30,
								Min = 1,
								Max = 180,
								Decimals = 0,
								Callback = function(bD)
									aR.HopTimerMinutes = _mc(_tn(bD) or 30, 1, 180)
									if aR.HopTimer then
										bo.HopDeadline = os.clock() + aR.HopTimerMinutes * 60
									end
								end,
							})
							bq = bC:AddLabel("Hop Timer: Off")
						end
					end
					do
						local function bq(br)
							local s = _ts(br or "")
							if #s <= 2 then
								return s
							end
							return s:sub(1, 2) .. string.rep("*", #s - 2)
						end
						local function br(bs)
							local s = _ts(bs or ""):match("^%s*(.-)%s*$")
							if s == "" then
								return _F
							end
							return s:match("^https://[%w%.%-]*discord[app]*%.com/api/webhooks/%d+/[%w%-%_]+") ~= nil
						end
						local function bs(bt)
							local bu = _ts(aK("WebhookUrl", "") or ""):match("^%s*(.-)%s*$")
							if not br(bu) or not a4 then
								return _F
							end
							local ok, bw = bf.safeHttpRequest({
								Url = bu,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = a4:JSONEncode(bt),
							})
							return ok
								and (
									type(bw) ~= "table"
									or bw.StatusCode == nil
									or (bw.StatusCode >= 200 and bw.StatusCode < 300)
								)
						end
						local function bt()
							if bp.Dispatching then
								return
							end
							bp.Dispatching = _T
							_tks(function()
								while #bp.Queue > 0 and not S.Unloaded do
									local bu = os.clock()
									local bw = 2.0 - (bu - bp.LastSentAt)
									if bw > 0 then
										_tkw(bw)
									end
									local bx = _trm(bp.Queue, 1)
									if bx then
										bp.LastSentAt = os.clock()
										bs(bx)
									end
								end
								bp.Dispatching = _F
							end)
						end
						function bp.emit(bu, bw, bx)
							if not bx and not aK("WebhookEnabled", _F) then
								return _F
							end
							local by = _ts(aK("WebhookUrl", "") or "")
							if not br(by) then
								return _F
							end
							local bz = bd and bd.Name or "Unknown"
							if aK("WebhookMaskUser", _T) then
								bz = bq(bz)
							end
							local bA = {
								username = "Katalyst | Huss Valley [TEAMS]",
								embeds = {
									{
										title = _ts(bu or "Event"),
										description = _ts(bw or ""),
										color = 54783,
										fields = {
											{ name = "Player", value = bz, inline = _T },
											{ name = "Role", value = bf.getPlayerRoleSafe(bd), inline = _T },
											{ name = "PlaceId", value = _ts(game.PlaceId), inline = _T },
										},
										footer = { text = "Katalyst • " .. os.date("%H:%M:%S") },
									},
								},
							}
							_tin(bp.Queue, bA)
							if #bp.Queue > 10 then
								_trm(bp.Queue, 1)
							end
							bt()
							return _T
						end
						if aU then
							local bu = bf.getOrCreateGroupbox(aU, "Discord Webhooks", "bell")
							bf.addToggleSafe(bu, "WebhookEnabled", {
								Text = "Enable Discord Webhooks",
								Default = _F,
								Callback = function(bw)
									aR.WebhookEnabled = bw == _T
								end,
							})
							bf.addInputSafe(bu, "WebhookUrl", {
								Text = "Webhook URL",
								Placeholder = "https://discord.com/api/webhooks/...",
								Default = "",
								Callback = function(bw)
									aR.WebhookUrl = _ts(bw or "")
								end,
							})
							bf.addToggleSafe(bu, "WebhookMaskUser", {
								Text = "Mask Username",
								Default = _T,
								Callback = function(bw)
									aR.WebhookMaskUser = bw == _T
								end,
							})
							bf.addToggleSafe(bu, "WebhookOnHop", {
								Text = "Webhook on Server Hop",
								Default = _F,
								Callback = function(bw)
									aR.WebhookOnHop = bw == _T
								end,
							})
							bf.addToggleSafe(bu, "WebhookOnDisconnect", {
								Text = "Webhook on Disconnect",
								Default = _F,
								Callback = function(bw)
									aR.WebhookOnDisconnect = bw == _T
								end,
							})
							bf.addToggleSafe(bu, "WebhookOnNearby", {
								Text = "Webhook on Proximity Alert",
								Default = _F,
								Callback = function(bw)
									aR.WebhookOnNearby = bw == _T
								end,
							})
							bf.addButtonSafe(bu, {
								Text = "Test Webhook",
								Callback = function()
									local bw = _ts(aK("WebhookUrl", "") or "")
									if not br(bw) then
										bf.safeNotify("Webhook", "Enter a valid Discord webhook URL first", "Error", 3)
										return
									end
									bp.emit("Test Alert", "Huss Valley [TEAMS] webhook connected.", _T)
									bf.safeNotify("Webhook", "Test payload queued", "Success", 2)
								end,
							})
						end
					end
					do
						local function bq(br, fn)
							local bs = bf.getControl(br)
							if bs and type(bs.OnChanged) == "function" then
								_pc(function()
									bs:OnChanged(fn)
								end)
							end
						end
						bq("WalkSpeedToggle", function(v)
							bh.applyWalkSpeed(v, aR.WalkSpeed)
						end)
						bq("WalkSpeedValue", function(v)
							aR.WalkSpeed = _mc(_tn(v) or 32, 0, 500)
							if aR.WalkSpeedToggle then
								bh.applyWalkSpeed(_T, aR.WalkSpeed)
							end
						end)
						bq("NoclipToggle", function(v)
							if not v then
								bh.restoreNoclip()
							end
						end)
						bq("HVAntiIdle", function(v)
							if v then
								bn.pulseAntiAFK()
							end
						end)
						bi.syncPlayerTargets()
						if aY then
							bf.trackConn("HVEspPlayerAdded", aY.PlayerAdded, function(br)
								bi:AddTarget(br)
							end)
							bf.trackConn("HVEspPlayerRemoving", aY.PlayerRemoving, function(br)
								bi:RemoveTarget(br)
							end)
						end
						local br = bf.getCamera()
						if br then
							bf.trackConn("HVEspViewport", br:GetPropertyChangedSignal("ViewportSize"), function()
								if br.ViewportSize then
									bi.ViewportSize = br.ViewportSize
								end
							end)
						end
						bf.registerRenderHook("HV_Module03_Render", function(dt)
							bi:Update()
							bj.step()
							bk.step(dt)
							bl.step(dt)
							bm.step(dt)
							bh._stepFly(dt)
						end)
						bf.registerStepHook("HV_Module03_Step", function(dt)
							bh._stepPhysics(dt)
							bn.step()
							bo.step()
						end)
						local function bs()
							for bt, bu in _pr(be.ModuleConnections) do
								_pc(function()
									bu:Disconnect()
								end)
								be.ModuleConnections[bt] = nil
							end
							bh.cleanup()
							bi:Unload()
							bj.clearAll()
							bk.restoreAll()
							bl.restoreAll()
							bm.cleanup()
							bn.cleanup()
						end
						be.cleanupAll = bs
						bf.registerUnloadHook(bs)
					end
				end
			end)()
			if type(aM) == "function" then
				aM(aL)
			end
		end
		do
			local aM = (function()
				return function(aN)
					local aO = aN.Library
					local aP = aN.Window
					local S = aN.S
					local aQ = aN.safeCall
					local aR = aN.CLEAN_SLUG
					local aS = aN.RunService
						or (aN.Services and aN.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aT = {}
					if aS then
						_tin(
							aT,
							aS.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aU in _ip(S.StepHooks or {}) do
									if type(aU) == "function" then
										aQ("StepHook_" .. _ts(i), aU, dt)
									elseif type(aU) == "table" and type(aU.fn) == "function" then
										aQ(aU.name or ("StepHook_" .. _ts(i)), aU.fn, dt)
									end
								end
							end)
						)
						_tin(
							aT,
							aS.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aU in _ip(S.RenderHooks or {}) do
									if type(aU) == "function" then
										aQ("RenderHook_" .. _ts(i), aU, dt)
									elseif type(aU) == "table" and type(aU.fn) == "function" then
										aQ(aU.name or ("RenderHook_" .. _ts(i)), aU.fn, dt)
									end
								end
							end)
						)
					end
					aO:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aT) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aT)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aO:CreateSettingsTab(aP)
					aO:TryAutoload("KatalystHub_" .. aR)
				end
			end)()
			if type(aM) == "function" then
				aM(aL)
			end
		end
	end
end
