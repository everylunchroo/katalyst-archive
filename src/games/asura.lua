return function()
	return function(CTX)
		local e = game:GetService("Players")
		local o = game:GetService("ReplicatedStorage")
		local q = game:GetService("RunService")
		local u = game:GetService("UserInputService")
		local w = game:GetService("TweenService")
		local A = game:GetService("TeleportService")
		local B = game:GetService("HttpService")
		local C = game:GetService("VirtualUser")
		local D = game:GetService("VirtualInputManager")
		local E = e.LocalPlayer
		local F = CTX.ZeroUI()
		local G = "Asura"
		local H = { "UpperMuscle", "LowerMuscle", "StrikingSpeed", "Fat" }
		local I = { "Burger", "Chicken", "Protein Shake" }
		local J = { "Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5" }
		local K = {
			"Spawn",
			"GYM",
			"Champion's GYM",
			"GYM Rats",
			"7th Collections",
			"2016 Cuts",
			"Roadworks",
			"Burger",
			"Chicken",
			"Protein Shake",
			"Bank",
		}
		local L =
			{ "Trial", "Moderator", "Head Admin", "HeadAdmin", "Developer", "Developers", "Co-Creator", "Owner", "Admin" }
		local M = {
			AutoPerfectBlock = _F,
			PBTimingMs = 180,
			PBCount = 0,
			NoDashDrain = _F,
			AutoSprint = _F,
			HookInstalled = _F,
			AutoMacro = _F,
			TrainAll = _F,
			CycleWait = 62,
			AutoTreadmill = _F,
			TreadmillStat = "UpperMuscle",
			AutoSquat = _F,
			AutoBench = _F,
			AutoPullup = _F,
			AutoStriking = _F,
			AutoRoadwork = _F,
			RoadworkStat = "LowerMuscle",
			RoadworkPace = 0.45,
			NoBarrierGym = _F,
			AutoEat = _F,
			EatThreshold = 30,
			SelectedFood = "Burger",
			IsEating = _F,
			AutoJob = _F,
			DepositAmount = 0,
			AutoDeposit = _F,
			WithdrawAmount = 500,
			AutoWithdraw = _F,
			LiveStats = _F,
			SelectedPlace = "GYM",
			SelectedSaveSlot = "Slot 1",
			SavedPositions = {},
			TweenSpeed = 120,
			ActiveTween = nil,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 225, 255),
			ShowLocalESP = _F,
			ESPTargetPlayer = "",
			ESPTargetOnly = _F,
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			ESPBoxes = _T,
			ESPChams = _F,
			ChamsColor = _cr(255, 255, 255),
			ChamsFillT = 0.5,
			ESPShowName = _T,
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPShowWeapon = _T,
			ESPShowClan = _T,
			ESPShowTP = _T,
			ESPDist = 7500,
			PlaceESPEnabled = _F,
			PlaceESPDist = 4000,
			StaffAlert = _F,
			AlertedStaff = {},
			ChatSpy = _F,
			AntiAfk = _F,
			AntiAfkTp = _F,
			AntiKick = _F,
			WalkSpeedEnabled = _F,
			WalkSpeed = 32,
			OrigWalkSpeed = nil,
			FlyEnabled = _F,
			FlySpeed = 65,
			InfiniteJump = _F,
			Noclip = _F,
			OrigCollide = {},
			OrigBarrierState = {},
			HopMode = "Random",
			ServerLink = "",
		}
		local N = {}
		local O = {}
		local P = {}
		local Q = {}
		local R = nil
		local T = nil
		local U = 0
		local function V(W, fn, ...)
			local ok, X = _pc(fn, ...)
			if not ok and not O[W] then
				O[W] = _T
				warn("[KatalystHub:" .. G .. "] " .. _ts(W) .. ": " .. _ts(X))
			end
			return ok, X
		end
		local function W(X)
			local Y = N[X]
			if Y then
				if _tf(Y) == "RBXScriptConnection" or (type(Y) == "table" and type(Y.Disconnect) == "function") then
					_pc(function()
						Y:Disconnect()
					end)
				end
				N[X] = nil
			end
		end
		local function X(Y, Z, fn)
			W(Y)
			M[Y] = _T
			_tks(function()
				while M[Y] and not F.Unloaded do
					V("Loop:" .. Y, fn)
					_tkw(Z)
				end
			end)
		end
		local function Y(Z)
			local p = Z or E
			return p and p.Character or nil
		end
		local function Z(aa)
			local ab = Y(aa)
			return ab and ab:FindFirstChild("HumanoidRootPart") or nil
		end
		local function aa(ab)
			local ac = Y(ab)
			return ac and ac:FindFirstChildOfClass("Humanoid") or nil
		end
		local function ab(ac)
			if type(ac) ~= "string" or #ac == 0 then
				return nil
			end
			local ad = o:FindFirstChild("Events")
			if ad then
				local ae = ad:FindFirstChild(ac, _T)
				if ae and (ae:IsA("RemoteEvent") or ae:IsA("RemoteFunction")) then
					return ae
				end
			end
			local ae = o:FindFirstChild(ac, _T)
			if ae and (ae:IsA("RemoteEvent") or ae:IsA("RemoteFunction")) then
				return ae
			end
			return nil
		end
		local function ac(ad, ...)
			local ae = ab(ad)
			if ae and ae:IsA("RemoteEvent") then
				V("Remote:" .. ad, ae.FireServer, ae, ...)
				return _T
			elseif ae and ae:IsA("RemoteFunction") then
				local af = { ... }
				local ok, ag = V("RemoteFn:" .. ad, function()
					return ae:InvokeServer(table.unpack(af))
				end)
				return ok, ag
			end
			return _F
		end
		local function ad(ae)
			if not ae then
				return nil
			end
			if ae:IsA("BasePart") then
				return ae.CFrame
			elseif ae:IsA("Model") then
				local af = ae.PrimaryPart or ae:FindFirstChildWhichIsA("BasePart", _T)
				return af and af.CFrame or nil
			end
			local af = ae:FindFirstChildWhichIsA("BasePart", _T)
			return af and af.CFrame or nil
		end
		local function ae()
			if M.ActiveTween then
				_pc(function()
					M.ActiveTween:Cancel()
				end)
				M.ActiveTween = nil
			end
		end
		local function af(ag, ah)
			local ai = Z(E)
			if not ai or not ag then
				return _F
			end
			ae()
			local aj = (ag.Position - ai.Position).Magnitude
			if aj <= 10 then
				ai.CFrame = ag
				return _T
			end
			local ak = _mx(_tn(ah) or M.TweenSpeed, 20)
			local al = _mc(aj / ak, 0.05, 10)
			local tw = w:Create(ai, _tw(al, Enum.EasingStyle.Linear), { CFrame = ag })
			M.ActiveTween = tw
			tw:Play()
			tw.Completed:Wait()
			M.ActiveTween = nil
			return not F.Unloaded
		end
		local function ag(ah)
			local ai = Z(E)
			if not ai or not ah or not ah:IsA("BasePart") then
				return _F
			end
			if type(firetouchinterest) == "function" then
				_pc(firetouchinterest, ai, ah, 0)
				_tkw(0.05)
				_pc(firetouchinterest, ai, ah, 1)
				return _T
			end
			return _F
		end
		local function ah(ai)
			if not ai then
				return _F
			end
			local aj = ai:IsA("ProximityPrompt") and ai or ai:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if aj and type(fireproximityprompt) == "function" then
				_pc(fireproximityprompt, aj)
				return _T
			end
			local cd = ai:IsA("ClickDetector") and ai or ai:FindFirstChildWhichIsA("ClickDetector", _T)
			if cd and type(fireclickdetector) == "function" then
				_pc(fireclickdetector, cd)
				return _T
			end
			if ai:IsA("BasePart") then
				return ag(ai)
			end
			return _F
		end
		local function ai()
			if R then
				_pc(function()
					R:Destroy()
				end)
				R = nil
			end
			if T then
				_pc(function()
					T:Destroy()
				end)
				T = nil
			end
			local aj = aa(E)
			if aj then
				aj.PlatformStand = _F
			end
		end
		local function aj()
			for ak, al in _pr(M.OrigCollide) do
				if ak and ak.Parent then
					_pc(function()
						ak.CanCollide = al
					end)
				end
			end
			M.OrigCollide = {}
		end
		local function ak(al, am)
			if not E then
				return am
			end
			local an = E:GetAttribute(al)
			if an ~= nil then
				return an
			end
			local ao = Y(E)
			if ao then
				local ap = ao:GetAttribute(al)
				if ap ~= nil then
					return ap
				end
			end
			for _, ap in _ip({ "leaderstats", "Data", "Stats", "Replica", "Values" }) do
				local f = E:FindFirstChild(ap)
				if f then
					local v = f:FindFirstChild(al, _T)
					if v and v:IsA("ValueBase") then
						return v.Value
					end
				end
			end
			return am
		end
		local function al(v, am)
			if v == nil then
				return "--"
			end
			if am and type(v) == "number" then
				return _sf(am, v)
			end
			return _ts(v)
		end
		local function am()
			local an = al(ak("Cash", ak("Money", 0)), "$%.0f")
			local ao = al(ak("Bank", 0), "$%.0f")
			local ap = al(ak("TotalPowerNumber", ak("TotalPower", 0)), "%.2f")
			local aq = al(ak("UpperMuscle", 0), "%.3f KG")
			local ar = al(ak("LowerMuscle", 0), "%.3f KG")
			local as = al(ak("Fat", 0), "%.3f KG")
			local at = al(ak("Protein", 0))
			local au = _tn(ak("Hunger", 100)) or 100
			local av = al(ak("Style", "None"))
			local aw = al(ak("StyleEXP", 0))
			local ax = al(ak("Grips", 0))
			local ay = al(ak("SkillsLearned", 0))
			local az = al(ak("PassivesLearned", 0))
			local aA = al(ak("Playtime", 0), "%.2f")
			local aB = al(ak("RankedPoints", 0))
			local aC = al(ak("RankedWins", 0))
			local aD = al(ak("RankedLosses", 0))
			local aE = al(ak("AsuraCoins", 0))
			local aF = al(ak("Vouchers", 0))
			local aG = al(ak("CurrentTrial", "None"))
			local aH = al(ak("HighestStage", 0))
			return {
				_sf("Cash: %s     Bank: %s", an, ao),
				_sf("Total Power: %s", ap),
				_sf("Upper Muscle: %s     Lower Muscle: %s", aq, ar),
				_sf("Fat: %s     Protein: %s     Hunger: %.0f%%", as, at, au),
				_sf("Style: %s     Style EXP: %s", av, aw),
				_sf("Grips: %s     Skills: %s     Passives: %s", ax, ay, az),
				_sf("Playtime: %s hrs     Ranked Pts: %s", aA, aB),
				_sf("Wins: %s     Losses: %s", aC, aD),
				_sf("Asura Coins: %s     Vouchers: %s", aE, aF),
				_sf("Trial: %s     Highest Stage: %s", aG, aH),
			}
		end
		local function an(ao)
			local ap = Z(E)
			if not ap then
				return nil
			end
			local aq, ar = nil, math.huge
			for _, as in _ip(workspace:GetDescendants()) do
				if as:IsA("Model") or as:IsA("BasePart") then
					local at = as.Name:lower()
					local au = _F
					for _, kw in _ip(ao) do
						if at:find(kw:lower(), 1, _T) then
							au = _T
							break
						end
					end
					if au then
						local cf = ad(as)
						if cf then
							local d = (cf.Position - ap.Position).Magnitude
							if d < ar then
								ar = d
								aq = as
							end
						end
					end
				end
			end
			return aq
		end
		local function ao()
			local ap = workspace:FindFirstChild("Roadworks")
			local aq = ap and (ap:FindFirstChild("GYM") or ap:FindFirstChildWhichIsA("Folder"))
			if not aq then
				return _F
			end
			local ar = {}
			for _, as in _ip(aq:GetChildren()) do
				if as:IsA("BasePart") then
					local at = _tn(as.Name)
					if at then
						ar[at] = as
					end
				end
			end
			ac("InventoryEvent", { "Combat", M.RoadworkStat, "Roadwork", "Squat", "Roadwork Training", "", "", "", "" })
			for i = 1, 10 do
				if not M.AutoRoadwork or F.Unloaded then
					break
				end
				local cp = ar[i]
				if cp then
					af(cp.CFrame + _vn(0, 3, 0), M.TweenSpeed)
					ag(cp)
					_tkw(_mx(M.RoadworkPace, 0.1))
				end
			end
			return _T
		end
		local function ap(aq)
			if M.IsEating then
				return
			end
			local ar = {
				Treadmill = { "Treadmill" },
				Squat = { "Squat", "SquatRack" },
				Bench = { "Bench", "BenchPress" },
				Pullup = { "Pullup", "Pull-up", "PullUp" },
				Striking = { "Punching", "Striking", "HeavyBag", "Sandbag" },
			}
			local as = ar[aq]
			if not as then
				return
			end
			local at = an(as)
			if not at then
				return
			end
			local cf = ad(at)
			if cf then
				af(cf * _cf(0, 2, 2), M.TweenSpeed)
			end
			ah(at)
			if aq == "Treadmill" then
				ac("InventoryEvent", { "Treadmill", M.TreadmillStat })
			elseif aq == "Striking" then
				ac("Combat", "M1")
				if D and type(D.SendMouseButtonEvent) == "function" then
					_pc(function()
						D:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
						_tkw(0.05)
						D:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
					end)
				end
			else
				ac("InventoryEvent", { "Combat", aq, M.TreadmillStat })
			end
		end
		local function aq(ar)
			if ar then
				for _, as in _ip(workspace:GetDescendants()) do
					if as:IsA("BasePart") then
						local at = as.Name:lower()
						local au = as.Parent and as.Parent.Name:lower() or ""
						if at:find("barrier", 1, _T) or (au:find("champion", 1, _T) and at:find("door", 1, _T)) then
							if M.OrigBarrierState[as] == nil then
								M.OrigBarrierState[as] = { CanCollide = as.CanCollide, Transparency = as.Transparency }
							end
							as.CanCollide = _F
							as.Transparency = 0.75
						end
					end
				end
			else
				for as, at in _pr(M.OrigBarrierState) do
					if as and as.Parent then
						_pc(function()
							as.CanCollide = at.CanCollide
							as.Transparency = at.Transparency
						end)
					end
				end
				M.OrigBarrierState = {}
			end
		end
		local function ar()
			if not E then
				return nil
			end
			local as = Y(E)
			local bp = E:FindFirstChild("Backpack")
			for _, at in _ip({ as, bp }) do
				if at then
					for _, au in _ip(at:GetChildren()) do
						if au:IsA("Tool") then
							for _, av in _ip(I) do
								if au.Name:lower():find(av:lower(), 1, _T) then
									return au
								end
							end
						end
					end
				end
			end
			return nil
		end
		local function as()
			for _, at in _ip(I) do
				if F.Unloaded then
					break
				end
				local au = an({ at })
				if au then
					local cf = ad(au)
					if cf then
						af(cf * _cf(0, 2, 2), M.TweenSpeed)
						ah(au)
					end
				end
				ac("Purchase", at)
				ac("BuyItem", at)
				_tkw(0.15)
			end
		end
		local function at()
			if not M.AutoEat or M.IsEating then
				return
			end
			local au = _tn(ak("Hunger", 100))
			if not au or au > M.EatThreshold then
				return
			end
			M.IsEating = _T
			V("AutoEat", function()
				local av = ar()
				if not av then
					local aw = an({ M.SelectedFood })
					if aw then
						local cf = ad(aw)
						if cf then
							af(cf * _cf(0, 2, 2), M.TweenSpeed)
							ah(aw)
						end
					end
					_tkw(0.25)
					av = ar()
				end
				local aw = aa(E)
				if av and aw then
					aw:EquipTool(av)
					_tkw(0.1)
					_pc(function()
						av:Activate()
					end)
					_tkw(0.6)
				end
			end)
			M.IsEating = _F
		end
		local function au()
			local av = _ts(E and E:GetAttribute("JobDescription") or "")
			if #av > 0 and not av:lower():find("crate", 1, _T) and not av:lower():find("deliver", 1, _T) then
				ac("CancelJob")
				_tkw(0.3)
			end
			local aw = an({ "Crate", "Delivery", "JobBoard" })
			if aw then
				local cf = ad(aw)
				if cf then
					af(cf * _cf(0, 2, 2), M.TweenSpeed)
					ah(aw)
				end
			end
		end
		local function av()
			local aw = {}
			for _, p in _ip(e:GetPlayers()) do
				if p ~= E then
					_tin(aw, p.Name)
				end
			end
			table.sort(aw)
			return aw
		end
		local function aw(ax)
			if not ax then
				return _F, ""
			end
			if game.CreatorId and game.CreatorId > 0 and ax.UserId == game.CreatorId then
				return _T, "Creator"
			end
			local ay = ax:GetAttribute("Role") or ax:GetAttribute("Rank") or ax:GetAttribute("Staff")
			if ay then
				local az = _ts(ay)
				for _, kw in _ip(L) do
					if az:lower():find(kw:lower(), 1, _T) then
						return _T, az
					end
				end
			end
			if game.CreatorType == Enum.CreatorType.Group and game.CreatorId and game.CreatorId > 0 then
				local ok, az = _pc(ax.GetRoleInGroup, ax, game.CreatorId)
				if ok and type(az) == "string" then
					for _, kw in _ip(L) do
						if az:lower():find(kw:lower(), 1, _T) then
							return _T, az
						end
					end
				end
			end
			return _F, ""
		end
		local function ax(ay)
			local az = 0
			for _, aA in _ip(e:GetPlayers()) do
				if aA ~= E then
					local aB, aC = aw(aA)
					if aB then
						az += 1
						if not M.AlertedStaff[aA.UserId] then
							M.AlertedStaff[aA.UserId] = _T
							local aD = _sf("[Asura] STAFF DETECTED: %s (@%s) — %s", aA.DisplayName, aA.Name, aC)
							warn(aD)
							F:Notify({ Title = "Staff Alert", Description = aA.DisplayName .. " (" .. aC .. ")", Time = 6 })
						end
					end
				end
			end
			if ay and az == 0 then
				F:Notify({ Title = "Staff Alert", Description = "No staff detected in server", Time = 3 })
			end
		end
		local function ay()
			if M.HookInstalled then
				return
			end
			if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
				return
			end
			M.HookInstalled = _T
			V("InstallHooks", function()
				local az
				az = hookmetamethod(game, "__namecall", function(self, ...)
					local aA = getnamecallmethod()
					if M.AntiKick and aA == "Kick" and self == E then
						return nil
					end
					if M.NoDashDrain and not checkcaller() and (aA == "FireServer" or aA == "InvokeServer") then
						local aB = { ... }
						local aC = _ts(aB[1] or ""):lower()
						if aC:find("dash", 1, _T) or aC:find("stamina", 1, _T) then
							local aD = Y(E)
							local aE = aD and aD:GetAttribute("DashDistance")
							if aA == "InvokeServer" then
								return aE or 45
							end
						end
					end
					return az(self, ...)
				end)
			end)
		end
		local function az(aA)
			local aB = P[aA]
			if aB then
				if aB.Billboard then
					_pc(function()
						aB.Billboard:Destroy()
					end)
				end
				if aB.Highlight then
					_pc(function()
						aB.Highlight:Destroy()
					end)
				end
				P[aA] = nil
			end
		end
		local function aA()
			for aB in _pr(P) do
				az(aB)
			end
		end
		local function aB()
			for aC, aD in _pr(Q) do
				if aD then
					_pc(function()
						aD:Destroy()
					end)
				end
				Q[aC] = nil
			end
		end
		local function aC(aD)
			if #M.ESPWhitelist == 0 then
				return _F
			end
			local aE = aD:lower()
			for aF in M.ESPWhitelist:gmatch("[^,%s]+") do
				if aE:find(aF:lower(), 1, _T) then
					return _T
				end
			end
			return _F
		end
		local function aD()
			if not M.PlayerESPEnabled then
				aA()
				return
			end
			local aE = Z(E)
			local aF, aG = nil, math.huge
			if M.ESPNearestOnly and aE then
				for _, aH in _ip(e:GetPlayers()) do
					if aH ~= E then
						local r = Z(aH)
						if r then
							local d = (r.Position - aE.Position).Magnitude
							if d < aG then
								aG = d
								aF = aH
							end
						end
					end
				end
			end
			for _, aH in _ip(e:GetPlayers()) do
				local aI = _T
				if aH == E and not M.ShowLocalESP then
					aI = _F
				elseif M.ESPTargetOnly and #M.ESPTargetPlayer > 0 and aH.Name ~= M.ESPTargetPlayer then
					aI = _F
				elseif M.ESPNearestOnly and aH ~= aF then
					aI = _F
				elseif aC(aH.Name) then
					aI = _F
				end
				local aJ = Y(aH)
				local aK = Z(aH)
				local aL = aa(aH)
				if not aI or not aJ or not aK then
					az(aH)
				else
					local aM = aE and (aK.Position - aE.Position).Magnitude or 0
					if aM > M.ESPDist then
						az(aH)
					else
						local aN = P[aH]
						if not aN then
							local bb = _iw("BillboardGui")
							bb.Name = "AsuraESP"
							bb.AlwaysOnTop = _T
							bb.Size = _uo(180, 60)
							bb.StudsOffsetWorldSpace = _vn(0, 3.2, 0)
							local aO = _iw("TextLabel")
							aO.Size = _us(1, 1)
							aO.BackgroundTransparency = 1
							aO.TextStrokeTransparency = 0.35
							aO.Font = Enum.Font.Code
							aO.TextSize = 13
							aO.TextColor3 = M.PlayerESPColor
							aO.Parent = bb
							local hl = _iw("Highlight")
							hl.Name = "AsuraChams"
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							aN = { Billboard = bb, Label = aO, Highlight = hl }
							P[aH] = aN
						end
						aN.Billboard.Adornee = aK
						aN.Billboard.Parent = aK
						aN.Label.TextColor3 = M.PlayerESPColor
						local aO = {}
						if M.ESPShowName then
							_tin(aO, aH.DisplayName)
						end
						if M.ESPShowHP and aL then
							_tin(aO, _sf("HP: %d/%d", _mf(aL.Health), _mf(aL.MaxHealth)))
						end
						if M.ESPShowDist then
							_tin(aO, _sf("[%.0fm]", aM))
						end
						if M.ESPShowWeapon then
							local aP = aJ:FindFirstChildOfClass("Tool")
							if aP then
								_tin(aO, aP.Name)
							end
						end
						if M.ESPShowClan then
							local aP = aH:GetAttribute("Clan") or aJ:GetAttribute("Clan")
							if aP then
								_tin(aO, "Clan: " .. _ts(aP))
							end
						end
						if M.ESPShowTP then
							local tp = aH:GetAttribute("TotalPowerNumber") or aH:GetAttribute("TotalPower")
							if tp then
								_tin(aO, "TP: " .. _ts(tp))
							end
						end
						aN.Label.Text = _tcc(aO, "\n")
						aN.Highlight.Enabled = M.ESPChams or M.ESPBoxes
						aN.Highlight.FillColor = M.ChamsColor
						aN.Highlight.OutlineColor = M.PlayerESPColor
						aN.Highlight.FillTransparency = M.ESPChams and M.ChamsFillT or 0.92
						aN.Highlight.Adornee = aJ
						aN.Highlight.Parent = aJ
					end
				end
			end
		end
		local function aE()
			if not M.PlaceESPEnabled then
				aB()
				return
			end
			local aF = Z(E)
			for _, kw in _ip(K) do
				local aG = an({ kw })
				if aG then
					local cf = ad(aG)
					if cf and aF then
						local aH = (cf.Position - aF.Position).Magnitude
						if aH <= M.PlaceESPDist then
							local bb = Q[aG]
							if not bb then
								bb = _iw("BillboardGui")
								bb.Name = "AsuraPlaceESP"
								bb.AlwaysOnTop = _T
								bb.Size = _uo(160, 32)
								local aI = _iw("TextLabel")
								aI.Size = _us(1, 1)
								aI.BackgroundTransparency = 1
								aI.TextStrokeTransparency = 0.35
								aI.Font = Enum.Font.Code
								aI.TextSize = 13
								aI.TextColor3 = _cr(255, 220, 100)
								aI.Parent = bb
								Q[aG] = bb
							end
							local aI = aG:IsA("BasePart") and aG or aG:FindFirstChildWhichIsA("BasePart", _T)
							if aI then
								bb.Adornee = aI
								bb.Parent = aI
								local aJ = bb:FindFirstChildOfClass("TextLabel")
								if aJ then
									aJ.Text = _sf("%s [%.0fm]", kw, aH)
								end
							end
						elseif Q[aG] then
							_pc(function()
								Q[aG]:Destroy()
							end)
							Q[aG] = nil
						end
					end
				end
			end
		end
		local aF = {}
		local aG = F:CreateWindow({
			Title = "KATALYST",
			SubTitle = "ASURA",
			ConfigFolder = "KatalystHub_Asura",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		aG:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Complete Luau reconstruction for Asura",
				"Auto Macro & Station rotation (Treadmill, Squat, Bench, Pull-up, Striking, Roadwork)",
				"Auto Perfect Block, No Dash Stamina Drain, Auto Sprint & Gym Barrier Bypass",
				"Auto Crate Job, Bank Deposit/Withdraw, Auto Eat & Food Stocking",
				"Staff Alert, Chat Spy, Player/Place ESP & Server Tools",
			},
		})
		local aH = aG:AddCategory("Main")
		local aI = aH:AddTab("Training", "dumbbell")
		aF.TrainingTab = aI
		local aJ = aH:AddTab("Combat", "swords")
		aF.CombatTab = aJ
		local aK = aH:AddTab("Jobs & Bank", "briefcase")
		aF.JobsTab = aK
		local aL = aH:AddTab("Stats", "bar-chart-2")
		aF.StatsTab = aL
		local aM = aG:AddCategory("World")
		local aN = aM:AddTab("Teleports", "map-pin")
		aF.TeleportTab = aN
		local aO = aM:AddTab("Visuals", "eye")
		aF.VisualsTab = aO
		local aP = aO:AddSubTab("ESP Config", "sliders")
		aF.ESPCfgSub = aP
		local aQ = aG:AddCategory("Misc")
		local aR = aQ:AddTab("Player", "footprints")
		aF.PlayerTab = aR
		local aS = aQ:AddTab("Safety & Server", "shield")
		aF.SafetyTab = aS
		do
			local aT = aI:AddGroupbox("Stations & Macro", "dumbbell")
			aT:AddToggle("AsuraAutoMacro", {
				Text = "Unlock Auto Macro",
				Description = "Training minigames complete themselves",
				Default = _F,
				Callback = function(aU)
					M.AutoMacro = aU
					if aU then
						F:Notify({ Title = "Auto Macro", Description = "Unlocked — trainings will auto-complete", Time = 3 })
					end
				end,
			})
			aT:AddToggle("AsuraTrainAll", {
				Text = "Auto Train ALL (rotate)",
				Description = "Trains on all four stations, one after another",
				Default = _F,
				Callback = function(aU)
					if aU then
						local aV = { "Treadmill", "Squat", "Bench", "Pullup" }
						local aW = 1
						X("TrainAll", 1.0, function()
							local st = aV[aW]
							ap(st)
							aW = (aW % #aV) + 1
							_tkw(_mx(M.CycleWait - 1, 1))
						end)
					else
						M.TrainAll = _F
						W("TrainAll")
					end
				end,
			})
			aT:AddSlider("AsuraCycle", {
				Text = "Cycle Wait (sec)",
				Description = "Seconds before a station is started again",
				Default = 62,
				Min = 5,
				Max = 180,
				Decimals = 0,
				Callback = function(aU)
					M.CycleWait = _tn(aU) or 62
				end,
			})
			aT:AddDropdown("AsuraTreadStat", {
				Text = "Treadmill Stat",
				Description = "The stat the treadmill trains",
				Values = H,
				Default = "UpperMuscle",
				Callback = function(aU)
					M.TreadmillStat = aU or "UpperMuscle"
				end,
			})
			aT:AddToggle("AsuraTreadmill", {
				Text = "Auto Treadmill",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoTreadmill", 2.0, function()
							ap("Treadmill")
						end)
					else
						M.AutoTreadmill = _F
						W("AutoTreadmill")
					end
				end,
			})
			aT:AddButton({
				Text = "Train Once (Treadmill)",
				Callback = function()
					V("TreadmillOnce", ap, "Treadmill")
					F:Notify({ Title = "Training", Description = "Treadmill fired", Time = 2 })
				end,
			})
			aT:AddToggle("AsuraSquat", {
				Text = "Auto Squat",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoSquat", 2.0, function()
							ap("Squat")
						end)
					else
						M.AutoSquat = _F
						W("AutoSquat")
					end
				end,
			})
			aT:AddToggle("AsuraBench", {
				Text = "Auto Bench Press",
				Description = "Trains on the bench press over and over",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoBench", 2.0, function()
							ap("Bench")
						end)
					else
						M.AutoBench = _F
						W("AutoBench")
					end
				end,
			})
			aT:AddToggle("AsuraPullup", {
				Text = "Auto Pull-up",
				Description = "Trains on the pull-up bar over and over",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoPullup", 2.0, function()
							ap("Pullup")
						end)
					else
						M.AutoPullup = _F
						W("AutoPullup")
					end
				end,
			})
			aT:AddToggle("AsuraStriking", {
				Text = "Auto Striking (punching bag)",
				Description = "Punches the nearest punching bag",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoStriking", 0.35, function()
							ap("Striking")
						end)
					else
						M.AutoStriking = _F
						W("AutoStriking")
					end
				end,
			})
		end
		do
			local aT = aI:AddGroupbox("Roadwork & Gym", "footprints")
			aT:AddDropdown("AsuraRWStat", {
				Text = "Roadwork Stat",
				Values = { "LowerMuscle", "UpperMuscle", "StrikingSpeed" },
				Default = "LowerMuscle",
				Callback = function(aU)
					M.RoadworkStat = aU or "LowerMuscle"
				end,
			})
			aT:AddSlider("AsuraRWPace", {
				Text = "Pace (sec/checkpoint)",
				Description = "Higher is safer, lower is faster",
				Default = 0.45,
				Min = 0.1,
				Max = 2.0,
				Decimals = 2,
				Callback = function(aU)
					M.RoadworkPace = _tn(aU) or 0.45
				end,
			})
			aT:AddToggle("AsuraRoadwork", {
				Text = "Auto Roadwork",
				Description = "Runs the roadwork checkpoints for you",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoRoadwork", 0.8, ao)
					else
						M.AutoRoadwork = _F
						W("AutoRoadwork")
					end
				end,
			})
			aT:AddToggle("AsuraNoBarrierGym", {
				Text = "No Barrier (Champions Gym)",
				Default = _F,
				Callback = function(aU)
					M.NoBarrierGym = aU
					aq(aU)
					if not aU then
						F:Notify({ Title = "Gym", Description = "Champions Gym barriers restored", Time = 2 })
					end
				end,
			})
		end
		do
			local aT = aI:AddGroupbox("Hunger & Food", "utensils")
			aT:AddToggle("AsuraEatOn", {
				Text = "Auto Eat",
				Description = "Eats when you get hungry and buys more food when you run out",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoEat", 2.0, at)
					else
						M.AutoEat = _F
						M.IsEating = _F
						W("AutoEat")
					end
				end,
			})
			aT:AddSlider("AsuraEatThreshold", {
				Text = "Eat When Hunger Below (%)",
				Description = "Eats once your hunger drops under this",
				Default = 30,
				Min = 5,
				Max = 95,
				Decimals = 0,
				Callback = function(aU)
					M.EatThreshold = _tn(aU) or 30
				end,
			})
			aT:AddDropdown("AsuraFoodSelect", {
				Text = "Food Item",
				Values = I,
				Default = "Burger",
				Callback = function(aU)
					M.SelectedFood = aU or "Burger"
				end,
			})
			aT:AddButton({
				Text = "Stock Food (buy max)",
				Description = "Buys every food until you can't carry more",
				Callback = function()
					V("StockFood", as)
				end,
			})
		end
		do
			local aT = aJ:AddGroupbox("Combat & Defense", "swords")
			aT:AddToggle("AsuraAutoPB", {
				Text = "Auto Perfect Block",
				Description = "Perfect blocks enemy M1s, without countering",
				Default = _F,
				Callback = function(aU)
					M.AutoPerfectBlock = aU
					W("AutoPB")
					if aU then
						N.AutoPB = q.Heartbeat:Connect(function()
							if F.Unloaded or not M.AutoPerfectBlock then
								return
							end
							local aV = Z(E)
							if not aV then
								return
							end
							for _, aW in _ip(e:GetPlayers()) do
								if aW ~= E then
									local aX = Z(aW)
									local aY = Y(aW)
									if aX and aY and (aX.Position - aV.Position).Magnitude <= 14 then
										local aZ = aY:GetAttribute("Attacking") or aY:GetAttribute("Action")
										if aZ and (os.clock() - U) > 0.35 then
											U = os.clock()
											_tkd(M.PBTimingMs / 1000, function()
												if M.AutoPerfectBlock and not F.Unloaded then
													ac("Block", _T)
													M.PBCount += 1
													_tkw(0.18)
													ac("Block", _F)
												end
											end)
										end
									end
								end
							end
						end)
					else
						ac("Block", _F)
					end
				end,
			})
			aT:AddSlider("AsuraPBTiming", {
				Text = "PB Timing (ms)",
				Description = "How far into an enemy's M1 the block comes",
				Default = 180,
				Min = 20,
				Max = 450,
				Decimals = 0,
				Callback = function(aU)
					M.PBTimingMs = _tn(aU) or 180
				end,
			})
			aT:AddToggle("AsuraNoDashDrain", {
				Text = "No Dash Stamina Drain",
				Description = "Dashing drains no stamina",
				Default = _F,
				Callback = function(aU)
					M.NoDashDrain = aU
					if aU then
						ay()
					end
				end,
			})
			aT:AddToggle("AsuraAutoSprint", {
				Text = "Auto Sprint (W = run, no stamina)",
				Description = "Hold W to run at full speed without losing stamina",
				Default = _F,
				Callback = function(aU)
					M.AutoSprint = aU
					W("AutoSprint")
					if aU then
						N.AutoSprint = q.Heartbeat:Connect(function()
							if F.Unloaded or not M.AutoSprint then
								return
							end
							local aV = aa(E)
							if aV and u:IsKeyDown(Enum.KeyCode.W) then
								aV.WalkSpeed = _mx(aV.WalkSpeed, 28)
							end
						end)
					end
				end,
			})
		end
		do
			local aT = aK:AddGroupbox("Jobs", "package")
			aT:AddToggle("AsuraAutoJob", {
				Text = "Auto Deliver Crate",
				Description = "Rerolls for a crate delivery job and delivers it",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoJob", 1.2, au)
					else
						M.AutoJob = _F
						W("AutoJob")
					end
				end,
			})
			local aU = aK:AddGroupbox("Bank & Utilities", "landmark")
			aU:AddInput("AsuraDepositAmt", {
				Text = "Deposit Amount (0 = all)",
				Description = "Cash put in each time, 0 for all of it",
				Default = "0",
				Placeholder = "0",
				Callback = function(aV)
					M.DepositAmount = _mx(_tn(aV) or 0, 0)
				end,
			})
			aU:AddButton({
				Text = "Deposit All Now",
				Description = "Puts all your cash in the bank",
				Callback = function()
					local aV = _tn(ak("Cash", 0)) or 0
					local aW = M.DepositAmount > 0 and _mn(M.DepositAmount, aV) or aV
					if aW > 0 then
						ac("Deposit", aW)
						F:Notify({ Title = "Bank", Description = "Deposited $" .. _ts(_mf(aW)), Time = 3 })
					else
						F:Notify({ Title = "Bank", Description = "No cash to deposit", Time = 2 })
					end
				end,
			})
			aU:AddToggle("AsuraAutoDeposit", {
				Text = "Auto Deposit",
				Description = "Keeps putting your cash in the bank",
				Default = _F,
				Callback = function(aV)
					if aV then
						X("AutoDeposit", 5.0, function()
							local aW = _tn(ak("Cash", 0)) or 0
							if aW >= 1 then
								local aX = M.DepositAmount > 0 and _mn(M.DepositAmount, aW) or aW
								if aX >= 1 then
									ac("Deposit", aX)
								end
							end
						end)
					else
						M.AutoDeposit = _F
						W("AutoDeposit")
					end
				end,
			})
			aU:AddInput("AsuraWithdrawAmt", {
				Text = "Withdraw Amount",
				Description = "Cash taken out each time",
				Default = "500",
				Placeholder = "500",
				Callback = function(aV)
					M.WithdrawAmount = _mx(_tn(aV) or 0, 0)
				end,
			})
			aU:AddButton({
				Text = "Withdraw Now",
				Description = "Takes the withdraw amount out of the bank",
				Callback = function()
					if M.WithdrawAmount <= 0 then
						F:Notify({ Title = "Bank", Description = "Set a withdraw amount first", Time = 2 })
						return
					end
					ac("Withdraw", M.WithdrawAmount)
					F:Notify({ Title = "Bank", Description = "Withdrew $" .. _ts(_mf(M.WithdrawAmount)), Time = 3 })
				end,
			})
			aU:AddToggle("AsuraAutoWithdraw", {
				Text = "Auto Withdraw",
				Description = "Keeps taking the withdraw amount out of the bank",
				Default = _F,
				Callback = function(aV)
					if aV then
						X("AutoWithdraw", 5.0, function()
							if M.WithdrawAmount > 0 then
								ac("Withdraw", M.WithdrawAmount)
							end
						end)
					else
						M.AutoWithdraw = _F
						W("AutoWithdraw")
					end
				end,
			})
			aU:AddDivider()
			aU:AddButton({
				Text = "Open Stat Check (free)",
				Description = "Opens the game's Stat Check without paying",
				Callback = function()
					local pg = E and E:FindFirstChild("PlayerGui")
					local sc = pg and pg:FindFirstChild("StatCheck", _T)
					if sc and sc:IsA("GuiObject") then
						sc.Visible = _T
						F:Notify({ Title = "Stat Check", Description = "Opened (free)", Time = 2 })
					else
						ac("StatCheck")
					end
				end,
			})
			aU:AddButton({
				Text = "Redeem Code (from clipboard)",
				Description = "Redeems the code you copied",
				Callback = function()
					local aV = type(getclipboard) == "function" and getclipboard() or ""
					if type(aV) == "string" and #aV > 0 then
						ac("RedeemCode", aV)
						F:Notify({ Title = "Codes", Description = "Redeemed: " .. aV, Time = 3 })
					else
						F:Notify({ Title = "Codes", Description = "Clipboard is empty", Time = 2 })
					end
				end,
			})
		end
		do
			local aT = aL:AddGroupbox("My Stats", "bar-chart-2")
			local aU = {}
			for _, aV in _ip(am()) do
				_tin(aU, aT:AddLabel(aV))
			end
			local function aV()
				local aW = am()
				for i, aX in _ip(aU) do
					if aX and aX.SetText and aW[i] then
						aX:SetText(aW[i])
					end
				end
			end
			aT:AddToggle("AsuraStatLive", {
				Text = "Auto-refresh (live)",
				Default = _F,
				Callback = function(aW)
					if aW then
						X("LiveStats", 1.5, aV)
					else
						M.LiveStats = _F
						W("LiveStats")
					end
				end,
			})
			aT:AddButton({
				Text = "Refresh Stats (console)",
				Description = "Prints your stats to the console (F9)",
				Callback = function()
					aV()
					for _, aW in _ip(am()) do
						print("[Asura Stats] " .. aW)
					end
					F:Notify({ Title = "Stats", Description = "Printed to console (F9)", Time = 2 })
				end,
			})
			aT:AddButton({
				Text = "Copy Stats to Clipboard",
				Description = "Copies your stats as text",
				Callback = function()
					local aW = _tcc(am(), "\n")
					if type(setclipboard) == "function" then
						setclipboard(aW)
						F:Notify({ Title = "Stats", Description = "Copied to clipboard", Time = 2 })
					end
				end,
			})
		end
		do
			local aT = aN:AddGroupbox("Places", "map-pin")
			aT:AddDropdown("AsuraPlacePick", {
				Text = "Places",
				Values = K,
				Default = "GYM",
				Callback = function(aU)
					M.SelectedPlace = aU or "GYM"
				end,
			})
			aT:AddButton({
				Text = "TP",
				Description = "Teleports you there",
				Callback = function()
					local aU = an({ M.SelectedPlace })
					local cf = ad(aU)
					if cf then
						af(cf + _vn(0, 3, 0), M.TweenSpeed)
						F:Notify({ Title = "TP", Description = "TP: " .. M.SelectedPlace, Time = 2 })
					else
						F:Notify({ Title = "TP", Description = "Not found: " .. M.SelectedPlace, Time = 3 })
					end
				end,
			})
			local aU = aN:AddGroupbox("Saved Positions", "bookmark")
			aU:AddDropdown("AsuraSaveSlot", {
				Text = "Save Slot",
				Values = J,
				Default = "Slot 1",
				Callback = function(aV)
					M.SelectedSaveSlot = aV or "Slot 1"
				end,
			})
			aU:AddButton({
				Text = "Save Current Position",
				Description = "Saves where you're standing to the slot",
				Callback = function()
					local aV = Z(E)
					if aV then
						M.SavedPositions[M.SelectedSaveSlot] = aV.CFrame
						F:Notify({ Title = "TP", Description = "Saved " .. M.SelectedSaveSlot, Time = 2 })
					end
				end,
			})
			aU:AddButton({
				Text = "TP to Saved Position",
				Description = "Teleports you to the spot saved in the slot",
				Callback = function()
					local cf = M.SavedPositions[M.SelectedSaveSlot]
					local aV = Z(E)
					if aV and cf then
						aV.CFrame = cf + _vn(0, 3, 0)
						F:Notify({ Title = "TP", Description = M.SelectedSaveSlot, Time = 2 })
					else
						F:Notify({ Title = "TP", Description = M.SelectedSaveSlot .. " empty", Time = 2 })
					end
				end,
			})
		end
		do
			local aT = aO:AddGroupbox("Player ESP", "eye")
			aT:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Description = "See all players through walls",
				Default = _F,
				Callback = function(aU)
					M.PlayerESPEnabled = aU
					if not aU then
						aA()
					end
				end,
			})
			aT:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = M.PlayerESPColor,
				Callback = function(c)
					M.PlayerESPColor = c
				end,
			})
			aT:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Default = _F,
				Callback = function(aU)
					M.ShowLocalESP = aU
				end,
			})
			local aU = aO:AddGroupbox("Target & Place ESP", "target")
			aU:AddDropdown("ESPTargetPlayer", {
				Text = "ESP Target",
				Description = "Only show ESP on this player",
				Values = av(),
				Default = nil,
				Callback = function(aV)
					M.ESPTargetPlayer = _ts(aV or "")
				end,
			})
			aU:AddButton({
				Text = "Refresh Players",
				Callback = function()
					if F.Options.ESPTargetPlayer and F.Options.ESPTargetPlayer.SetValues then
						F.Options.ESPTargetPlayer:SetValues(av())
					end
				end,
			})
			aU:AddToggle("ESPTargetOnly", {
				Text = "ESP Single Player",
				Description = "Only show ESP on the player you picked above",
				Default = _F,
				Callback = function(aV)
					M.ESPTargetOnly = aV
				end,
			})
			aU:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Default = _F,
				Callback = function(aV)
					M.ESPNearestOnly = aV
				end,
			})
			aU:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Default = "",
				Placeholder = "Comma-separated names",
				Callback = function(aV)
					M.ESPWhitelist = _ts(aV or "")
				end,
			})
			aU:AddToggle("AsuraPlaceESP", {
				Text = "Market / Place ESP",
				Description = "Shows locations and markets through walls",
				Default = _F,
				Callback = function(aV)
					M.PlaceESPEnabled = aV
					if not aV then
						aB()
					end
				end,
			})
			aU:AddSlider("AsuraEspDist", {
				Text = "ESP Max Distance",
				Description = "Hides place labels further away than this",
				Default = 4000,
				Min = 200,
				Max = 15000,
				Decimals = 0,
				Callback = function(aV)
					M.PlaceESPDist = _tn(aV) or 4000
				end,
			})
			aU:AddButton({
				Text = "Clear ESP",
				Description = "Removes every place label",
				Callback = function()
					aB()
				end,
			})
		end
		do
			local aT = aP:AddGroupbox("ESP Components", "sliders")
			aT:AddToggle("ESPBoxes", {
				Text = "Boxes",
				Default = _T,
				Callback = function(aU)
					M.ESPBoxes = aU
				end,
			})
			aT:AddToggle("ESPChams", {
				Text = "Chams",
				Default = _F,
				Callback = function(aU)
					M.ESPChams = aU
				end,
			})
			aT:AddColorPicker("ChamsColor", {
				Text = "Chams Color",
				Default = M.ChamsColor,
				Callback = function(c)
					M.ChamsColor = c
				end,
			})
			aT:AddSlider("ChamsFillT", {
				Text = "Chams Transparency",
				Default = 0.5,
				Min = 0,
				Max = 1,
				Decimals = 2,
				Callback = function(aU)
					M.ChamsFillT = _tn(aU) or 0.5
				end,
			})
			aT:AddToggle("ESPShowName", {
				Text = "Name",
				Default = _T,
				Callback = function(aU)
					M.ESPShowName = aU
				end,
			})
			aT:AddToggle("ESPShowDist", {
				Text = "Distance",
				Default = _T,
				Callback = function(aU)
					M.ESPShowDist = aU
				end,
			})
			aT:AddToggle("ESPShowHP", {
				Text = "Health Bar",
				Description = "Show how much health each player has",
				Default = _T,
				Callback = function(aU)
					M.ESPShowHP = aU
				end,
			})
			aT:AddToggle("ESPShowWeapon", {
				Text = "Weapon",
				Default = _T,
				Callback = function(aU)
					M.ESPShowWeapon = aU
				end,
			})
			aT:AddToggle("AsuraEspClan", {
				Text = "Show Clan",
				Description = "Their clan under them",
				Default = _T,
				Callback = function(aU)
					M.ESPShowClan = aU
				end,
			})
			aT:AddToggle("AsuraEspTP", {
				Text = "Show Total Power",
				Description = "Their TP under them",
				Default = _T,
				Callback = function(aU)
					M.ESPShowTP = aU
				end,
			})
			aT:AddSlider("ESPDist", {
				Text = "Max Player Distance",
				Default = 7500,
				Min = 100,
				Max = 15000,
				Decimals = 0,
				Callback = function(aU)
					M.ESPDist = _tn(aU) or 7500
				end,
			})
		end
		do
			local aT = aR:AddGroupbox("Movement", "footprints")
			aT:AddToggle("WalkSpeedEnabled", {
				Text = "Custom WalkSpeed",
				Default = _F,
				Callback = function(aU)
					M.WalkSpeedEnabled = aU
					local aV = aa(E)
					if aU and aV then
						if M.OrigWalkSpeed == nil then
							M.OrigWalkSpeed = aV.WalkSpeed
						end
					elseif not aU and aV and M.OrigWalkSpeed ~= nil then
						aV.WalkSpeed = M.OrigWalkSpeed
						M.OrigWalkSpeed = nil
					end
				end,
			})
			aT:AddSlider("WalkSpeed", {
				Text = "WalkSpeed",
				Default = 32,
				Min = 16,
				Max = 150,
				Decimals = 0,
				Callback = function(aU)
					M.WalkSpeed = _tn(aU) or 32
				end,
			})
			aT:AddToggle("FlyEnabled", {
				Text = "Fly",
				Default = _F,
				Callback = function(aU)
					M.FlyEnabled = aU
					if not aU then
						ai()
					end
				end,
			})
			aT:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 65,
				Min = 20,
				Max = 200,
				Decimals = 0,
				Callback = function(aU)
					M.FlySpeed = _tn(aU) or 65
				end,
			})
			aT:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aU)
					M.InfiniteJump = aU
				end,
			})
			aT:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(aU)
					M.Noclip = aU
					if not aU then
						aj()
					end
				end,
			})
			aT:AddButton({
				Text = "Kill Self",
				Description = "Kills your character so you respawn",
				Callback = function()
					local aU = aa(E)
					if aU then
						aU.Health = 0
					end
				end,
			})
		end
		do
			local aT = aS:AddGroupbox("Safety & Detection", "shield")
			aT:AddToggle("AsuraStaffAlert", {
				Text = "Staff Alert",
				Description = "Tells you when staff are in the server",
				Default = _F,
				Callback = function(aU)
					M.StaffAlert = aU
					W("StaffWatch")
					if aU then
						ax(_F)
						N.StaffWatch = e.PlayerAdded:Connect(function()
							if M.StaffAlert and not F.Unloaded then
								_tkw(0.5)
								ax(_F)
							end
						end)
					else
						M.AlertedStaff = {}
					end
				end,
			})
			aT:AddButton({
				Text = "Re-scan for Staff",
				Description = "Checks everyone in the server again",
				Callback = function()
					ax(_T)
				end,
			})
			aT:AddToggle("AsuraChatSpy", {
				Text = "Chat Spy",
				Description = "Shows everyone's chat in its own window",
				Default = _F,
				Callback = function(aU)
					M.ChatSpy = aU
					W("ChatSpy")
					if aU then
						F:Notify({ Title = "Chat Spy", Description = "Chat Spy enabled - showing all chat.", Time = 3 })
						for _, aV in _ip(e:GetPlayers()) do
							N["Chat_" .. aV.UserId] = aV.Chatted:Connect(function(aW)
								if M.ChatSpy and not F.Unloaded then
									print(_sf("[ChatSpy][%s]: %s", aV.Name, _ts(aW)))
								end
							end)
						end
					else
						for aV in _pr(N) do
							if aV:sub(1, 5) == "Chat_" then
								W(aV)
							end
						end
					end
				end,
			})
			aT:AddToggle("AsuraAntiAFK", {
				Text = "Anti AFK",
				Description = "Stops you being kicked for standing still",
				Default = _F,
				Callback = function(aU)
					M.AntiAfk = aU
					W("AntiAfk")
					if aU and E and E.Idled then
						N.AntiAfk = E.Idled:Connect(function()
							V("AntiAfk", function()
								C:CaptureController()
								C:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aT:AddToggle("AntiAfkTp", {
				Text = "Anti-AFK Teleport",
				Description = "Uses the game's own AFK teleport",
				Default = _F,
				Callback = function(aU)
					M.AntiAfkTp = aU
				end,
			})
			aT:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Default = _F,
				Callback = function(aU)
					M.AntiKick = aU
					if aU then
						ay()
					end
				end,
			})
			local aU = aS:AddGroupbox("Server", "server")
			aU:AddDropdown("HopMode", {
				Text = "Hop To",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(aV)
					M.HopMode = aV or "Random"
				end,
			})
			aU:AddButton({
				Text = "Rejoin Server",
				Description = "Rejoins this server",
				Callback = function()
					V("Rejoin", function()
						A:TeleportToPlaceInstance(game.PlaceId, game.JobId, E)
					end)
				end,
			})
			aU:AddButton({
				Text = "Server Hop (any)",
				Description = "Joins another server",
				Callback = function()
					V("ServerHop", function()
						local aV = M.HopMode == "Smallest" and "Asc" or "Desc"
						local aW = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
							game.PlaceId,
							aV
						)
						local ok, aX = _pc(game.HttpGet, game, aW)
						if ok and type(aX) == "string" then
							local aY = B:JSONDecode(aX)
							for _, aZ in _ip((type(aY) == "table" and aY.data) or {}) do
								if aZ.id ~= game.JobId and (aZ.playing or 0) < (aZ.maxPlayers or 100) then
									A:TeleportToPlaceInstance(game.PlaceId, aZ.id, E)
									return
								end
							end
						end
						F:Notify({ Title = "Server Hop", Description = "No joinable servers found.", Time = 4 })
					end)
				end,
			})
			aU:AddButton({
				Text = "Hop to Empty Server",
				Description = "Joins the emptiest server near you",
				Callback = function()
					V("EmptyHop", function()
						local aV = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100",
							game.PlaceId
						)
						local ok, aW = _pc(game.HttpGet, game, aV)
						if ok and type(aW) == "string" then
							local aX = B:JSONDecode(aW)
							for _, aY in _ip((type(aX) == "table" and aX.data) or {}) do
								if aY.id ~= game.JobId and (aY.playing or 0) <= 2 then
									A:TeleportToPlaceInstance(game.PlaceId, aY.id, E)
									return
								end
							end
						end
						F:Notify({ Title = "Server Hop", Description = "No joinable servers found.", Time = 4 })
					end)
				end,
			})
			aU:AddInput("ServerLink", {
				Text = "Join By Link",
				Default = "",
				Placeholder = "Paste Job ID or server link",
				Callback = function(aV)
					M.ServerLink = _ts(aV or "")
				end,
			})
			aU:AddButton({
				Text = "Join Server",
				Description = "Joins the server you pasted",
				Callback = function()
					local aV = M.ServerLink
					local aW = aV:match("gameInstanceId=([%w%-]+)") or aV:match("([%x%-]+)")
					if aW and #aW > 8 then
						V("JoinByLink", function()
							A:TeleportToPlaceInstance(game.PlaceId, aW, E)
						end)
					else
						F:Notify({ Title = "Join Server", Description = "Paste a valid Job ID or server link", Time = 3 })
					end
				end,
			})
		end
		N.Heartbeat = q.Heartbeat:Connect(function()
			if F.Unloaded then
				return
			end
			local aT = Y(E)
			local aU = Z(E)
			local aV = aa(E)
			if M.WalkSpeedEnabled and aV then
				aV.WalkSpeed = M.WalkSpeed
			end
			if M.Noclip and aT then
				for _, p in _ip(aT:GetDescendants()) do
					if p:IsA("BasePart") then
						if M.OrigCollide[p] == nil then
							M.OrigCollide[p] = p.CanCollide
						end
						p.CanCollide = _F
					end
				end
			end
			if M.FlyEnabled and aU and aV then
				if not R or R.Parent ~= aU then
					ai()
					R = _iw("BodyVelocity")
					R.MaxForce = _vn(1e5, 1e5, 1e5)
					R.Parent = aU
					T = _iw("BodyGyro")
					T.MaxTorque = _vn(1e5, 1e5, 1e5)
					T.P = 9e4
					T.Parent = aU
					aV.PlatformStand = _T
				end
				local aW = workspace.CurrentCamera
				local aX = _V3.zero
				if aW then
					if u:IsKeyDown(Enum.KeyCode.W) then
						aX += aW.CFrame.LookVector
					end
					if u:IsKeyDown(Enum.KeyCode.S) then
						aX -= aW.CFrame.LookVector
					end
					if u:IsKeyDown(Enum.KeyCode.D) then
						aX += aW.CFrame.RightVector
					end
					if u:IsKeyDown(Enum.KeyCode.A) then
						aX -= aW.CFrame.RightVector
					end
					if u:IsKeyDown(Enum.KeyCode.Space) then
						aX += _V3.yAxis
					end
					if u:IsKeyDown(Enum.KeyCode.LeftControl) then
						aX -= _V3.yAxis
					end
					T.CFrame = aW.CFrame
				end
				R.Velocity = aX.Magnitude > 0 and aX.Unit * M.FlySpeed or _V3.zero
			end
			V("UpdateESP", aD)
			V("UpdatePlaceESP", aE)
		end)
		N.InfJump = u.JumpRequest:Connect(function()
			if F.Unloaded or not M.InfiniteJump then
				return
			end
			local aT = aa(E)
			if aT then
				aT:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end)
		F:OnUnload(function()
			for k in _pr(M) do
				if type(M[k]) == "boolean" then
					M[k] = _F
				end
			end
			for aT in _pr(N) do
				W(aT)
			end
			ae()
			aA()
			aB()
			aq(_F)
			aj()
			ai()
			local aT = aa(E)
			if aT and M.OrigWalkSpeed ~= nil then
				aT.WalkSpeed = M.OrigWalkSpeed
				M.OrigWalkSpeed = nil
			end
			ac("Block", _F)
		end)
		local S =
			{ Unloaded = _F, Connections = N, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = M }
		local function aT(aU, aV)
			if type(M) == "table" and M[aU] ~= nil then
				return M[aU]
			end
			local aW = F and F.Flags or {}
			if aW[aU] ~= nil then
				return aW[aU]
			end
			local aX = F and F.Options and F.Options[aU]
			if type(aX) == "table" and aX.Value ~= nil then
				return aX.Value
			end
			return aV
		end
		local aU = {
			CLEAN_SLUG = G,
			Library = F,
			Window = aG,
			Tabs = aF,
			S = S,
			safeCall = V,
			getFlag = aT,
			Players = e,
			ReplicatedStorage = o,
			RunService = q,
			UserInputService = u,
			TweenService = w,
			TeleportService = A,
			HttpService = B,
			VirtualUser = C,
			VirtualInputManager = D,
			LocalPlayer = E,
			TREADMILL_STATS = H,
			FOOD_ITEMS = I,
			SAVE_SLOTS = J,
			PLACE_KEYWORDS = K,
			STAFF_ROLES = L,
			State = M,
			Connections = N,
			WarnedTags = O,
			PlayerESPObjects = P,
			PlaceESPObjects = Q,
			ActiveFlyBV = R,
			ActiveFlyBG = T,
			LastBlockAt = U,
			clearConnection = W,
			startWorkerLoop = X,
			getCharacter = Y,
			getRoot = Z,
			getHumanoid = aa,
			findRemote = ab,
			fireRemote = ac,
			getObjectPos = ad,
			cancelTween = ae,
			travelToCFrame = af,
			touchPart = ag,
			triggerInteractable = ah,
			stopFly = ai,
			restoreNoclip = aj,
			readPlayerStat = ak,
			formatVal = al,
			getStatsSummaryLines = am,
			findNearestWorkspaceObject = an,
			runRoadworkOnce = ao,
			trainStation = ap,
			setGymBarriers = aq,
			findFoodTool = ar,
			stockFoodOnce = as,
			checkAutoEat = at,
			doCrateJobStep = au,
			getPlayerList = av,
			isStaffPlayer = aw,
			scanStaff = ax,
			installHooks = ay,
			clearPlayerESP = az,
			clearAllESP = aA,
			clearPlaceESP = aB,
			isWhitelisted = aC,
			updateESP = aD,
			updatePlaceESP = aE,
			MainCategory = aH,
			TrainingTab = aI,
			CombatTab = aJ,
			JobsTab = aK,
			StatsTab = aL,
			WorldCategory = aM,
			TeleportTab = aN,
			VisualsTab = aO,
			ESPCfgSub = aP,
			MiscCategory = aQ,
			PlayerTab = aR,
			SafetyTab = aS,
		}
		do
			local aV = (function()
				return function(aW)
					assert(type(aW) == "table", "[Asura:01] ctx table required")
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S or {}
					local a0 = aW.State or (S and S.State) or {}
					local a1 = aW.Connections or (S and S.Connections) or {}
					local a2 = aW.WarnedTags or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local a3 = aW.safeCall
						or function(a4, fn, ...)
							local ok, a5 = _pc(fn, ...)
							if not ok and not a2[a4] then
								a2[a4] = _T
								warn("[KatalystHub:Asura] " .. _ts(a4) .. ": " .. _ts(a5))
							end
							return ok, a5
						end
					local a4 = aW.getFlag
						or function(a5, a6)
							if type(a0) == "table" and a0[a5] ~= nil then
								return a0[a5]
							end
							if aX and type(aX.Flags) == "table" and aX.Flags[a5] ~= nil then
								return aX.Flags[a5]
							end
							if aX and type(aX.Options) == "table" and type(aX.Options[a5]) == "table" then
								if aX.Options[a5].Value ~= nil then
									return aX.Options[a5].Value
								end
							end
							if aX and type(aX.Toggles) == "table" and type(aX.Toggles[a5]) == "table" then
								if aX.Toggles[a5].Value ~= nil then
									return aX.Toggles[a5].Value
								end
							end
							return a6
						end
					local a5 = aW.RemotesExt or {}
					local a6 = aW.HooksExt or {}
					aW.RemotesExt = a5
					aW.HooksExt = a6
					local a7 = function(a8)
						local a9 = _rg(_G, a8)
						if a9 ~= nil then
							return a9
						end
						local a_ = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(a_) == "function" then
							local ok, ba = _pc(a_)
							if ok and type(ba) == "table" then
								local gv = _rg(ba, a8)
								if gv ~= nil then
									return gv
								end
							end
						end
						return nil
					end
					local a8 = a7("cloneref")
					local function a9(a_)
						if type(a8) == "function" and _tf(a_) == "Instance" then
							local ok, ba = _pc(a8, a_)
							if ok and ba ~= nil then
								return ba
							end
						end
						return a_
					end
					local function a_(ba)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, bc = _pc(game.GetService, game, ba)
						if ok and bc ~= nil then
							return a9(bc)
						end
						return nil
					end
					local ba = aW.Players or a_("Players")
					local bc = aW.ReplicatedStorage or a_("ReplicatedStorage")
					local bd = aW.RunService or a_("RunService")
					local be = aW.UserInputService or a_("UserInputService")
					local bf = aW.TweenService or a_("TweenService")
					local bh = aW.TeleportService or a_("TeleportService")
					local bi = aW.HttpService or a_("HttpService")
					local bj = aW.VirtualUser or a_("VirtualUser")
					local bk = aW.VirtualInputManager or a_("VirtualInputManager")
					local bl = a_("GuiService")
					local bm = a_("MarketplaceService")
					local bn = a_("LogService")
					local bo = a_("TextService")
					local bq = a_("CoreGui")
					local br = a_("Workspace") or workspace
					local bs = a_("Stats")
					local bt = aW.LocalPlayer or (ba and ba.LocalPlayer) or nil
					local bu = aW.CLEAN_SLUG or "Asura"
					local bv = {}
					local function bw(bx, by)
						if not by then
							return nil
						end
						if type(bx) == "string" and #bx > 0 then
							local bz = a1[bx]
							if bz and bz ~= by then
								_pc(function()
									bz:Disconnect()
								end)
							end
							a1[bx] = by
						end
						_tin(bv, by)
						return by
					end
					local function bx(by)
						local bz = a1[by]
						if bz then
							if
								_tf(bz) == "RBXScriptConnection" or (
									type(bz) == "table" and type(bz.Disconnect) == "function"
								)
							then
								_pc(function()
									bz:Disconnect()
								end)
							end
							a1[by] = nil
						end
					end
					local function by(bz)
						if not aX then
							return _F
						end
						if type(aX.Options) == "table" and aX.Options[bz] ~= nil then
							return _F
						end
						if type(aX.Toggles) == "table" and aX.Toggles[bz] ~= nil then
							return _F
						end
						return _T
					end
					local function bz(bA, bB, bC, bD)
						if aX and type(aX.Notify) == "function" then
							_pc(function()
								aX:Notify({ Title = _ts(bA or "Asura"), Description = _ts(bB or ""), Time = _tn(bC)
									or 3, Type = bD })
							end)
						end
					end
					local function bA()
						local bB = a7("tick")
						if type(bB) == "function" then
							local ok, t = _pc(bB)
							if ok and type(t) == "number" then
								return t
							end
						end
						return os.clock()
					end
					local function bB()
						local bC = a7("getgenv")
						if type(bC) == "function" then
							local ok, bD = _pc(bC)
							if ok and type(bD) == "table" then
								return bD
							end
						end
						return _G
					end
					local bC = {}
					local bD = {}
					local bE = {}
					local bF = {}
					do
						local bG = {
							"writefile",
							"readfile",
							"isfile",
							"makefolder",
							"isfolder",
							"delfile",
							"listfiles",
							"getcustomasset",
							"loadstring",
							"hookmetamethod",
							"hookfunction",
							"replaceclosure",
							"restorefunction",
							"getnamecallmethod",
							"newcclosure",
							"checkcaller",
							"islclosure",
							"iscclosure",
							"getconnections",
							"cloneref",
							"gethui",
							"setclipboard",
							"toclipboard",
							"getclipboard",
							"setfpscap",
							"request",
							"http_request",
							"getrawmetatable",
							"setreadonly",
							"isreadonly",
							"make_writeable",
							"getgc",
							"get" .. "up" .. "values",
							"set" .. "up" .. "value",
							"getconstants",
							"setconstant",
							"getrenv",
							"getgenv",
							"getcallingscript",
							"firetouchinterest",
							"fireproximityprompt",
							"fireclickdetector",
							"decompile",
							"queue_on_teleport",
							"identifyexecutor",
							"getexecutorname",
							"Drawing",
						}
						for _, bH in _ip(bG) do
							bC[bH] = a7(bH)
						end
						if type(bC.request) ~= "function" and type(bC.http_request) == "function" then
							bC.request = bC.http_request
						end
						if type(bC.request) ~= "function" then
							local bH = a7("syn")
							if type(bH) == "table" and type(_rg(bH, "request")) == "function" then
								bC.request = _rg(bH, "request")
							end
						end
						if type(bC.request) ~= "function" then
							local bH = a7("http")
							if type(bH) == "table" and type(_rg(bH, "request")) == "function" then
								bC.request = _rg(bH, "request")
							end
						end
						if type(bC.request) ~= "function" then
							local bH = a7("fluxus")
							if type(bH) == "table" and type(_rg(bH, "request")) == "function" then
								bC.request = _rg(bH, "request")
							end
						end
						if type(bC.setclipboard) ~= "function" and type(bC.toclipboard) == "function" then
							bC.setclipboard = bC.toclipboard
						end
						if type(bC.hookfunction) ~= "function" and type(bC.replaceclosure) == "function" then
							bC.hookfunction = bC.replaceclosure
						end
						if type(bC.queue_on_teleport) ~= "function" then
							local bH = a7("syn")
							if type(bH) == "table" and type(_rg(bH, "queue_on_teleport")) == "function" then
								bC.queue_on_teleport = _rg(bH, "queue_on_teleport")
							end
						end
						function bC.Resolve(bH)
							if bC[bH] ~= nil then
								return bC[bH]
							end
							local bI = a7(bH)
							bC[bH] = bI
							return bI
						end
						function bC.GetExecutorName()
							if type(bC.identifyexecutor) == "function" then
								local ok, bH, bI = _pc(bC.identifyexecutor)
								if ok and type(bH) == "string" and #bH > 0 then
									if type(bI) == "string" and #bI > 0 then
										return bH .. " " .. bI
									end
									return bH
								end
							end
							if type(bC.getexecutorname) == "function" then
								local ok, bH = _pc(bC.getexecutorname)
								if ok and type(bH) == "string" and #bH > 0 then
									return bH
								end
							end
							return "Unknown executor"
						end
						local bH = {
							"writefile",
							"readfile",
							"isfile",
							"makefolder",
							"delfile",
							"listfiles",
							"getcustomasset",
							"loadstring",
							"hookmetamethod",
							"getnamecallmethod",
							"newcclosure",
							"checkcaller",
							"getconnections",
							"cloneref",
							"gethui",
							"setclipboard",
							"setfpscap",
							"request",
						}
						function bC.GetCompatibilityReport()
							local bI = 0
							local bJ = {}
							local bK = {}
							for _, bL in _ip(bH) do
								if type(bC.Resolve(bL)) == "function" then
									bI += 1
									bK[bL] = _T
								else
									bK[bL] = _F
									_tin(bJ, bL)
								end
							end
							local bL = #bH
							local bM = _mf((bI / _mx(bL, 1)) * 100)
							return {
								executor = bC.GetExecutorName(),
								supported = bI,
								total = bL,
								percent = bM,
								available = bK,
								missing = bJ,
							}
						end
						function bC.SafeIsFolder(bI)
							local fn = bC.Resolve("isfolder")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, bJ = _pc(fn, bI)
							return ok and bJ == _T
						end
						function bC.SafeMakeFolder(bI)
							local fn = bC.Resolve("makefolder")
							if type(fn) ~= "function" then
								return _F
							end
							if bC.SafeIsFolder(bI) then
								return _T
							end
							local ok = _pc(fn, bI)
							return ok
						end
						function bC.SafeIsFile(bI)
							local fn = bC.Resolve("isfile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, bJ = _pc(fn, bI)
							return ok and bJ == _T
						end
						function bC.SafeReadFile(bI)
							local fn = bC.Resolve("readfile")
							if type(fn) ~= "function" or not bC.SafeIsFile(bI) then
								return nil
							end
							local ok, bJ = _pc(fn, bI)
							if ok and type(bJ) == "string" then
								return bJ
							end
							return nil
						end
						function bC.SafeWriteFile(bI, bJ)
							local fn = bC.Resolve("writefile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, bI, _ts(bJ))
							return ok
						end
						function bC.SafeDelFile(bI)
							local fn = bC.Resolve("delfile")
							if type(fn) ~= "function" or not bC.SafeIsFile(bI) then
								return _F
							end
							local ok = _pc(fn, bI)
							return ok
						end
						function bC.SafeListFiles(bI)
							local fn = bC.Resolve("listfiles")
							if type(fn) ~= "function" or not bC.SafeIsFolder(bI) then
								return {}
							end
							local ok, bJ = _pc(fn, bI)
							if ok and type(bJ) == "table" then
								return bJ
							end
							return {}
						end
						function bC.SafeHttpRequest(bI)
							local bJ = bC.Resolve("request")
							if type(bJ) ~= "function" then
								return _F, "no executor HTTP request function"
							end
							local ok, bK = _pc(bJ, bI)
							return ok, bK
						end
						function bC.SafeHttpGet(bI)
							if type(bI) ~= "string" or #bI == 0 then
								return _F, nil
							end
							if game and type(game.HttpGet) == "function" then
								local ok, bJ = _pc(game.HttpGet, game, bI)
								if ok and type(bJ) == "string" then
									return _T, bJ
								end
							end
							local ok, bJ = bC.SafeHttpRequest({ Url = bI, Method = "GET" })
							if ok and type(bJ) == "table" and bJ.StatusCode == 200 and type(bJ.Body) == "string" then
								return _T, bJ.Body
							end
							return _F, nil
						end
						function bC.SafeSetClipboard(bI)
							local fn = bC.Resolve("setclipboard")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, _ts(bI))
							return ok
						end
						function bC.SafeGetClipboard()
							local fn = bC.Resolve("getclipboard")
							if type(fn) ~= "function" then
								return ""
							end
							local ok, bI = _pc(fn)
							if ok and type(bI) == "string" then
								return bI
							end
							return ""
						end
						function bC.SafeQueueOnTeleport(bI)
							local fn = bC.Resolve("queue_on_teleport")
							if type(fn) ~= "function" or type(bI) ~= "string" then
								return _F
							end
							local ok = _pc(fn, bI)
							return ok
						end
						function bC.GetSafeGuiParent()
							local bI = bC.Resolve("gethui")
							if type(bI) == "function" then
								local ok, bJ = _pc(bI)
								if ok and _tf(bJ) == "Instance" then
									return bJ
								end
							end
							if bq then
								return bq
							end
							if bt then
								local pg = bt:FindFirstChild("PlayerGui")
								if pg then
									return pg
								end
							end
							return nil
						end
						bD.__index = bD
						function bD.new()
							return _sm({ _tasks = {} }, bD)
						end
						function bD:GiveTask(bI)
							if bI == nil then
								return nil
							end
							_tin(self._tasks, bI)
							return bI
						end
						function bD:Add(bI, bJ)
							if self._tasks[bI] ~= nil then
								local bK = self._tasks[bI]
								self._tasks[bI] = nil
								bD._cleanupItem(bK)
							end
							self._tasks[bI] = bJ
							return bJ
						end
						function bD._cleanupItem(bI)
							local t = _tf(bI)
							if t == "RBXScriptConnection" then
								_pc(function()
									bI:Disconnect()
								end)
							elseif t == "Instance" then
								_pc(function()
									bI:Destroy()
								end)
							elseif type(bI) == "function" then
								_pc(bI)
							elseif type(bI) == "thread" then
								_pc(task.cancel, bI)
							elseif type(bI) == "table" then
								if type(bI.Disconnect) == "function" then
									_pc(function()
										bI:Disconnect()
									end)
								elseif type(bI.Destroy) == "function" then
									_pc(function()
										bI:Destroy()
									end)
								elseif type(bI.Cancel) == "function" then
									_pc(function()
										bI:Cancel()
									end)
								end
							end
						end
						function bD:DoCleaning()
							local bI = self._tasks
							self._tasks = {}
							for _, bJ in _pr(bI) do
								bD._cleanupItem(bJ)
							end
						end
						function bD:Destroy()
							self:DoCleaning()
						end
						local bI = "KatalystHub"
						local bJ = "KatalystHub/" .. bu
						local bK = "KatalystHub/assets"
						local bL = "KatalystHub/assets/fonts"
						local bM = "KatalystHub/images"
						local bN = bJ .. "/configs"
						local bO = bJ .. "/scripts"
						bE.Paths = {
							Base = bI,
							Game = bJ,
							Assets = bK,
							Fonts = bL,
							Images = bM,
							Configs = bN,
							Scripts = bO,
							Layout = "KatalystHub/layout.json",
							AsuraLayout = "KatalystHub/asura_layout.json",
							AsuraCards = "KatalystHub/asura_cards.json",
							Favorites = bJ .. "/favorites.json",
							RejoinSpot = bJ .. "/rejoin_spot.json",
							AnnouncementsSeen = bJ .. "/announcements_seen.json",
							PendingEvents = bJ .. "/pending_events.json",
							Assistant = bJ .. "/assistant.json",
							ShareConfig = bJ .. "/configs/_share.json",
							AutoloadPrefix = bJ .. "/autoload_",
						}
						function bE.EnsureFolders()
							bC.SafeMakeFolder(bI)
							bC.SafeMakeFolder(bJ)
							bC.SafeMakeFolder(bK)
							bC.SafeMakeFolder(bL)
							bC.SafeMakeFolder(bM)
							bC.SafeMakeFolder(bN)
							bC.SafeMakeFolder(bO)
						end
						function bE.ReadJSON(bP, bQ)
							local bR = bC.SafeReadFile(bP)
							if not bR or not bi then
								return bQ
							end
							local ok, bS = _pc(bi.JSONDecode, bi, bR)
							if ok and bS ~= nil then
								return bS
							end
							return bQ
						end
						function bE.WriteJSON(bP, bQ)
							if not bi then
								return _F
							end
							local ok, bR = _pc(bi.JSONEncode, bi, bQ)
							if not ok or type(bR) ~= "string" then
								return _F
							end
							return bC.SafeWriteFile(bP, bR)
						end
						function bE.ListConfigNames()
							local bP = {}
							for _, bQ in _ip(bC.SafeListFiles(bN)) do
								local bR = _ts(bQ):match("([^/\\]+)%.json$")
								if bR and bR ~= "_share" then
									_tin(bP, bR)
								end
							end
							table.sort(bP)
							return bP
						end
						function bE.ScanUserScripts(bP)
							local bQ = _tn(bP) or 64
							local bR = {}
							if not bC.SafeIsFolder(bO) then
								return bR
							end
							for _, bS in _ip(bC.SafeListFiles(bO)) do
								if #bR >= bQ then
									break
								end
								local bT = _ts(bS)
								if bT:sub(-4) == ".lua" or bT:sub(-5) == ".luau" then
									local bU = bC.SafeReadFile(bT)
									if type(bU) == "string" then
										local bV = bT:match("([^/\\]+)%.lua[u]?$") or bT
										local bW, bX = a6.Inspector and a6.Inspector.ParseFeatureHeader(bU)
										_tin(bR, { path = bT, name = bW or bV, about = bX or "", source = bU })
									end
								end
							end
							return bR
						end
						function bF.FetchCustomImage(bP, bQ)
							if type(bP) ~= "string" or #bP == 0 then
								return nil
							end
							if bP:sub(1, 13) == "rbxassetid://" or bP:sub(1, 11) == "rbxthumb://" then
								return bP
							end
							local bR = bC.Resolve("getcustomasset")
							if type(bR) ~= "function" then
								return nil
							end
							bE.EnsureFolders()
							local bS = _ts(bQ or "img"):gsub("[^%w_%-]", "_")
							local bT = bP:match("%.jpe?g") and "jpg" or "png"
							local bU = bM .. "/" .. bS .. "." .. bT
							if not bC.SafeIsFile(bU) then
								local ok, bV = bC.SafeHttpRequest({ Url = bP, Method = "GET" })
								if
									not ok
									or type(bV) ~= "table"
									or bV.StatusCode ~= 200
									or type(bV.Body) ~= "string"
								then
									return nil
								end
								if not bC.SafeWriteFile(bU, bV.Body) then
									return nil
								end
							end
							local bV, bW = _pc(bR, bU)
							if bV and type(bW) == "string" and #bW > 0 then
								return bW
							end
							return nil
						end
						function bF.EnsureCustomFont(bP, bQ)
							local bR = bC.Resolve("getcustomasset")
							if type(bR) ~= "function" or type(bQ) ~= "string" then
								return nil
							end
							bE.EnsureFolders()
							local bS = _ts(bP or "CustomFont"):gsub("[^%w_%-]", "")
							local bT = bL .. "/" .. bS .. ".ttf"
							local bU = bL .. "/" .. bS .. ".font"
							if not bC.SafeIsFile(bT) then
								local ok, bV = bC.SafeHttpRequest({ Url = bQ, Method = "GET" })
								if
									not ok
									or type(bV) ~= "table"
									or bV.StatusCode ~= 200
									or type(bV.Body) ~= "string"
								then
									return nil
								end
								if not bC.SafeWriteFile(bT, bV.Body) then
									return nil
								end
							end
							local bV, bW = _pc(bR, bT)
							if not bV or type(bW) ~= "string" then
								return nil
							end
							if not bC.SafeIsFile(bU) then
								local bX = { name = bS, faces = {
									{ name = "Regular", weight = 400, style = "Normal", assetId = bW },
								} }
								bE.WriteJSON(bU, bX)
							end
							local bX, bY = _pc(bR, bU)
							if bX and type(bY) == "string" then
								local bZ, b0 = _pc(Font.new, bY, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
								if bZ and b0 then
									return b0
								end
							end
							return nil
						end
						bE.EnsureFolders()
					end
					local bG = {}
					local bH = {}
					do
						function bG.Create(bI)
							local bJ = {}
							local bK = {}
							local bL = {}
							local bM = {}
							local bN = {}
							local function bO(bP)
								local bQ = bM[bP]
								if bQ ~= nil then
									if bQ == bJ or bQ == bK then
										return nil
									end
									return bQ
								end
								local bR = bL[bP]
								if not bR then
									if type(bI) == "function" then
										return bI(bP)
									end
									local bS = type(bP) == "string" and ('"' .. bP .. '"') or _ts(bP)
									error("Tried to require " .. bS .. ", but no such module has been registered")
								end
								bM[bP] = bJ
								local bS = bR(bO, bM, bN, bL)
								if bS ~= nil then
									bM[bP] = bS
								else
									bM[bP] = bK
								end
								return bS
							end
							local function bP(bQ, fn)
								if bL[bQ] == nil and type(fn) == "function" then
									bL[bQ] = fn
									return _T
								end
								return _F
							end
							local function bQ(bR)
								return bL[bR] ~= nil or bM[bR] ~= nil
							end
							return { require = bO, register = bP, has = bQ, cache = bM, modules = bL, env = bN }
						end
						function bH.GetInstancePath(bI, bJ)
							local bK = {}
							local bL = bI
							while bL and bL ~= bJ do
								_tin(bK, 1, bL.Name .. ":" .. bL.ClassName)
								bL = bL.Parent
							end
							return _tcc(bK, "/")
						end
						function bH.ResolveByPath(bI)
							if type(bI) ~= "string" or #bI == 0 then
								return nil, _ts(bI or "")
							end
							local bJ = bI:gsub("^game%.", "")
							local bK = game
							for bL in bJ:gmatch("[^%.]+") do
								if not bK then
									break
								end
								if bK == game then
									local ok, bM = _pc(game.GetService, game, bL)
									if ok and bM then
										bK = bM
									else
										bK = game:FindFirstChild(bL)
									end
								else
									bK = bK:FindFirstChild(bL)
								end
							end
							return bK, bI
						end
						function bH.ScanTree(bI, bJ)
							local bK = {}
							local bL = _tn(bJ) or 3
							local function bM(bN, bO)
								if not bN or _tf(bN) ~= "Instance" then
									return
								end
								local bP = bN:GetChildren()
								if #bP > 80 then
									_tin(bK, bH.GetInstancePath(bN, game) .. ": " .. _ts(#bP) .. " things inside")
									return
								end
								for _, bQ in _ip(bP) do
									if bQ:IsA("ModuleScript") then
										_tin(bK, bH.GetInstancePath(bQ, game) .. " (module)")
									elseif (bQ:IsA("Folder") or bQ:IsA("Configuration")) and bO < bL then
										bM(bQ, bO + 1)
									elseif bQ:IsA("RemoteEvent") or bQ:IsA("RemoteFunction") then
										_tin(bK, bH.GetInstancePath(bQ, game) .. " (" .. bQ.ClassName .. ")")
									end
								end
							end
							bM(bI, 0)
							return bK
						end
						function bH.ParseFeatureHeader(bI)
							if type(bI) ~= "string" then
								return nil, nil
							end
							local bJ = bI:match("^%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
								or bI:match("\n%s*%-%-%s*[Ff]eature:%s*([^\n]+)")
							local bK = bI:match("%-%-%s*[Aa]bout:%s*([^\n]+)")
							local bL = bJ and bJ:match("^%s*(.-)%s*$"):sub(1, 32) or nil
							if bL == "" then
								bL = nil
							end
							local bM = bK and bK:match("^%s*(.-)%s*$"):sub(1, 100) or nil
							if bM == "" then
								bM = nil
							end
							return bL, bM
						end
						function bH.DecompileScript(bI)
							local bJ, bK
							if _tf(bI) == "Instance" then
								bJ = bI
								bK = bH.GetInstancePath(bI, game)
							else
								bJ, bK = bH.ResolveByPath(_ts(bI))
							end
							if not bJ or not bJ:IsA("LuaSourceContainer") then
								return _F, "No script at " .. _ts(bK)
							end
							local bL = bC.Resolve("decompile")
							if type(bL) ~= "function" then
								return _F, "Executor does not support decompile"
							end
							local ok, bM = _pc(bL, bJ)
							if not ok or type(bM) ~= "string" or #bM == 0 then
								return _F, "Couldn't read that script"
							end
							local bN = bM:match("^%s*(.-)%s*$")
							if #bN > 2500 then
								return _T, bN:sub(1, 2500) .. _sf("\n(cut here, %d characters in all)", #bN)
							end
							return _T, bN
						end
					end
					local bI = {}
					local bJ = {}
					local bK = {}
					local bL = {}
					do
						local bM = 250
						local function bN(bO)
							return _tf(bO) == "Instance"
								and (
									bO:IsA("RemoteEvent")
									or bO:IsA("RemoteFunction")
									or bO:IsA("UnreliableRemoteEvent")
								)
						end
						local function bO(bP, bQ, bR, bS)
							if #bJ >= bM then
								_trm(bJ, 1)
							end
							local bT = {
								ts = bA(),
								dir = bP,
								name = _tf(bQ) == "Instance" and bQ.Name or _ts(bQ),
								path = _tf(bQ) == "Instance" and bQ:GetFullName() or _ts(bQ),
								method = bR,
								args = bS,
							}
							_tin(bJ, bT)
							for _, cb in _ip(bK) do
								_pc(cb, bT)
							end
						end
						function a5.AddTrafficSpy(fn)
							if type(fn) == "function" then
								_tin(bK, fn)
								return #bK
							end
							return nil
						end
						function a5.GetTrafficLog()
							return bJ
						end
						function a5.ClearTrafficLog()
							table.clear(bJ)
						end
						function a5.RegisterRemote(bP)
							if bN(bP) and type(bP.Name) == "string" and #bP.Name > 0 then
								bI[bP.Name] = bP
							end
						end
						function a5.ScanRemotes()
							local bP = {}
							if not bc then
								return bP
							end
							local bQ = bc:FindFirstChild("Events")
							if bQ then
								for _, bR in _ip(bQ:GetDescendants()) do
									if bN(bR) then
										bI[bR.Name] = bR
										_tin(bP, bR)
									end
								end
							end
							for _, bR in _ip(bc:GetDescendants()) do
								if bN(bR) then
									if not bI[bR.Name] then
										bI[bR.Name] = bR
									end
									_tin(bP, bR)
								end
							end
							return bP
						end
						function a5.FindRemote(bP)
							if type(bP) ~= "string" or #bP == 0 then
								return nil
							end
							local bQ = bI[bP]
							if bQ and _tf(bQ) == "Instance" and bQ.Parent and bQ:IsDescendantOf(game) then
								return bQ
							end
							if bc then
								local bR = bc:FindFirstChild("Events")
								if bR then
									local bS = bR:FindFirstChild(bP, _T)
									if bN(bS) then
										bI[bP] = bS
										return bS
									end
								end
								local bS = bc:FindFirstChild(bP, _T)
								if bN(bS) then
									bI[bP] = bS
									return bS
								end
							end
							if br then
								local bR = br:FindFirstChild(bP, _T)
								if bN(bR) then
									bI[bP] = bR
									return bR
								end
							end
							if bt then
								local bR = bt.Character
								if bR then
									local bS = bR:FindFirstChild(bP, _T)
									if bN(bS) then
										bI[bP] = bS
										return bS
									end
								end
							end
							return nil
						end
						function a5.FindRemotesMatching(bP)
							local bQ = {}
							if type(bP) ~= "string" or #bP == 0 then
								return bQ
							end
							local bR = bP:lower()
							a5.ScanRemotes()
							for bS, bT in _pr(bI) do
								if _tf(bT) == "Instance" and bT:IsDescendantOf(game) then
									if bS:lower():find(bR, 1, _T) then
										_tin(bQ, bT)
									end
								end
							end
							return bQ
						end
						function a5.Dispatch(bP, ...)
							if not bN(bP) then
								return _F, nil
							end
							local bQ = table.pack(...)
							if a0.RemoteSpyEnabled then
								bO("OUT", bP, bP:IsA("RemoteFunction") and "InvokeServer" or "FireServer", bQ)
							end
							if bP:IsA("RemoteEvent") or bP:IsA("UnreliableRemoteEvent") then
								local ok, bR = a3("Remote:" .. bP.Name, bP.FireServer, bP, table.unpack(bQ, 1, bQ.n))
								return ok, bR
							elseif bP:IsA("RemoteFunction") then
								local ok, bR = a3("RemoteFn:" .. bP.Name, function()
									return bP:InvokeServer(table.unpack(bQ, 1, bQ.n))
								end)
								return ok, bR
							end
							return _F, nil
						end
						function a5.Fire(bP, ...)
							local bQ = a5.FindRemote(bP)
							if not bQ then
								return _F, nil
							end
							return a5.Dispatch(bQ, ...)
						end
						function a5.Invoke(bP, ...)
							local bQ = a5.FindRemote(bP)
							if not bQ or not bQ:IsA("RemoteFunction") then
								return _F, nil
							end
							return a5.Dispatch(bQ, ...)
						end
						function a5.FireRateLimited(bP, bQ, ...)
							local bR = bA()
							local bS = bL[bP] or 0
							if (bR - bS) < (_tn(bQ) or 0.1) then
								return _F, "rate_limited"
							end
							bL[bP] = bR
							return a5.Fire(bP, ...)
						end
						function a5.SendBlock(bP)
							local bQ = bP == _T
							local bR = a5.FindRemote("Combat") or a5.FindRemote("Block")
							if bR then
								return a5.Dispatch(bR, "Block", bQ)
							end
							return _F
						end
						function a5.SendM1()
							return a5.Fire("Combat", "M1")
						end
						function a5.SendRoadworkTrain(bP)
							local bQ = _ts(bP or a0.RoadworkStat or "LowerMuscle")
							local bR = a5.FindRemote("InventoryEvent")
							if bR then
								return a5.Dispatch(
									bR,
									{ "Combat", bQ, "Roadwork", "Squat", "Roadwork Training", "", "", "", "" }
								)
							end
							return _F
						end
						function a5.SendTreadmillTrain(bP)
							local bQ = _ts(bP or a0.TreadmillStat or "UpperMuscle")
							return a5.Fire("InventoryEvent", { "Treadmill", bQ })
						end
						function a5.SendStationTrain(bP, bQ)
							local bR = _ts(bQ or a0.TreadmillStat or "UpperMuscle")
							if bP == "Treadmill" then
								return a5.SendTreadmillTrain(bR)
							elseif bP == "Roadwork" then
								return a5.SendRoadworkTrain(bR)
							elseif bP == "Striking" then
								return a5.SendM1()
							end
							return a5.Fire("InventoryEvent", { "Combat", _ts(bP), bR })
						end
						function a5.SendDeposit(bP)
							local bQ = _mf(_tn(bP) or 0)
							if bQ <= 0 then
								return _F
							end
							return a5.Fire("Deposit", bQ)
						end
						function a5.SendWithdraw(bP)
							local bQ = _mf(_tn(bP) or 0)
							if bQ <= 0 then
								return _F
							end
							return a5.Fire("Withdraw", bQ)
						end
						function a5.SendPurchaseFood(bP)
							local bQ = _ts(bP or a0.SelectedFood or "Burger")
							local bR = a5.Fire("Purchase", bQ)
							local bS = a5.Fire("BuyItem", bQ)
							return bR or bS
						end
						function a5.SendCancelJob()
							return a5.Fire("CancelJob")
						end
						function a5.SendStatCheck()
							return a5.Fire("StatCheck")
						end
						function a5.SendRedeemCode(bP)
							if type(bP) ~= "string" or #bP == 0 then
								return _F
							end
							return a5.Fire("RedeemCode", bP)
						end
						function a5.SendCustomPayload(bP, ...)
							return a5.Fire(bP, ...)
						end
						function a5.TouchPart(bP, bQ)
							local bR = bt and bt.Character
							local bS = bR and bR:FindFirstChild("HumanoidRootPart")
							if not bS then
								return _F
							end
							local bT = nil
							if _tf(bP) == "Instance" then
								if bP:IsA("BasePart") then
									bT = bP
								else
									bT = bP:FindFirstChildWhichIsA("BasePart", _T)
								end
							end
							if not bT then
								return _F
							end
							local bU = bC.Resolve("firetouchinterest")
							if type(bU) ~= "function" then
								return _F
							end
							local bV = _pc(bU, bS, bT, 0)
							if bQ and bQ > 0 then
								_tkw(bQ)
							else
								_tkw()
							end
							local bW = _pc(bU, bS, bT, 1)
							return bV and bW
						end
						function a5.FireClickDetector(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							local cd = bP:IsA("ClickDetector") and bP or bP:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local bQ = bC.Resolve("fireclickdetector")
							if type(bQ) ~= "function" then
								return _F
							end
							return (_pc(bQ, cd))
						end
						function a5.FireProximityPrompt(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							local bQ = bP:IsA("ProximityPrompt") and bP
								or bP:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bQ then
								return _F
							end
							local bR = bC.Resolve("fireproximityprompt")
							if type(bR) ~= "function" then
								return _F
							end
							return (_pc(bR, bQ))
						end
						function a5.TriggerInteractable(bP)
							if _tf(bP) ~= "Instance" then
								return _F
							end
							if a5.FireProximityPrompt(bP) then
								return _T
							end
							if a5.FireClickDetector(bP) then
								return _T
							end
							return a5.TouchPart(bP, 0.05)
						end
						function a5.AnchorPreviewModel(bP, bQ)
							if _tf(bP) ~= "Instance" then
								return
							end
							local bR = bQ or { Humanoid = _T, Script = _T, LocalScript = _T, BillboardGui = _T, Highlight = _T }
							if bP:IsA("BasePart") then
								bP.Anchored = _T
								bP.CanCollide = _F
							end
							for _, bS in _ip(bP:GetDescendants()) do
								if bR[bS.ClassName] then
									_pc(function()
										bS:Destroy()
									end)
								elseif bS:IsA("BasePart") then
									bS.Anchored = _T
									bS.CanCollide = _F
								end
							end
						end
						if bc then
							local bP = bc:FindFirstChild("Events")
							if bP then
								bw(
									"RemotesExt_EvAdded",
									bP.DescendantAdded:Connect(function(bQ)
										a5.RegisterRemote(bQ)
									end)
								)
							end
							bw(
								"RemotesExt_RsAdded",
								bc.DescendantAdded:Connect(function(bQ)
									if bN(bQ) then
										a5.RegisterRemote(bQ)
									end
								end)
							)
						end
					end
					local bM = {
						NamecallInstalled = _F,
						OrigNamecall = nil,
						FunctionHooks = {},
						DisabledConnections = {},
						RequireHooked = _F,
						OrigRequire = nil,
						RequireCache = {},
						BypassLogs = {},
						NamecallHandlers = {},
						GymKickOriginalBound = _F,
					}
					do
						local function bN(bO, bP)
							if #bM.BypassLogs >= 200 then
								_trm(bM.BypassLogs, 1)
							end
							_tin(bM.BypassLogs, _sf("[%.2f][%s] %s", bA(), _ts(bO), _ts(bP)))
						end
						function a6.GetBypassLogs()
							return bM.BypassLogs
						end
						function a6.ClearBypassLogs()
							table.clear(bM.BypassLogs)
						end
						function a6.CheckCallerSafe()
							local fn = bC.Resolve("checkcaller")
							if type(fn) == "function" then
								local ok, bO = _pc(fn)
								if ok then
									return bO == _T
								end
							end
							return _F
						end
						function a6.GetNamecallMethodSafe()
							local fn = bC.Resolve("getnamecallmethod")
							if type(fn) == "function" then
								local ok, bO = _pc(fn)
								if ok and type(bO) == "string" then
									return bO
								end
							end
							return ""
						end
						function a6.WrapCClosure(fn)
							local bO = bC.Resolve("newcclosure")
							if type(bO) == "function" then
								local ok, bP = _pc(bO, fn)
								if ok and type(bP) == "function" then
									return bP
								end
							end
							return fn
						end
						function a6.RegisterNamecallHandler(bO, fn)
							if type(bO) == "string" and type(fn) == "function" then
								bM.NamecallHandlers[bO] = fn
							end
						end
						function a6.UnregisterNamecallHandler(bO)
							bM.NamecallHandlers[bO] = nil
						end
						function a6.InstallNamecallHook()
							if bM.NamecallInstalled then
								return _T
							end
							local bO = bC.Resolve("hookmetamethod")
							local bP = bC.Resolve("getnamecallmethod")
							if type(bO) ~= "function" or type(bP) ~= "function" then
								bN("Namecall", "executor missing hookmetamethod/getnamecallmethod")
								return _F
							end
							local bQ = bC.Resolve("checkcaller")
							local bR = nil
							local function bS(self, ...)
								local bT = bP()
								local bU = type(bQ) == "function" and bQ() == _T
								if a0.AntiKick and not bU and self == bt then
									if _ts(bT):lower() == "kick" then
										bN("AntiKick", "Blocked LocalPlayer:Kick()")
										return nil
									end
								end
								if not bU and (bT == "InvokeServer" or bT == "FireServer") then
									local bV = { ... }
									local bW = _ts(bV[1] or ""):lower()
									if a0.RemoteSpyEnabled and _tf(self) == "Instance" then
										if #a5.GetTrafficLog() < 250 then
											_tin(
												a5.GetTrafficLog(),
												{
													ts = bA(),
													dir = "GAME_OUT",
													name = self.Name,
													path = self:GetFullName(),
													method = bT,
													args = bV,
												}
											)
										end
									end
									if a0.NoDashDrain and bT == "InvokeServer" then
										local bX = _tf(self) == "Instance" and self.Name:lower() or ""
										if
											bW:find("dash", 1, _T)
											or bW:find("stamina", 1, _T)
											or bX:find("dash", 1, _T)
											or bX:find("stamina", 1, _T)
										then
											local bY = bt and bt.Character
											if bY then
												local bZ = bY:GetAttribute("DashDistance")
												if bZ ~= nil then
													return bZ
												end
											end
											return 45
										end
									end
									if a0.AntiAfkTp and bT == "FireServer" then
										if bV[2] == "Start" and bV[3] == _T then
											if
												bW:find("afk", 1, _T)
												or bW:find("idle", 1, _T)
												or bW:find("teleport", 1, _T)
											then
												bN("AntiAfkTp", "Suppressed AFK Start remote call")
												return nil
											end
										end
									end
								end
								for _, bV in _pr(bM.NamecallHandlers) do
									local bW, bX, r1, r2, r3 = _pc(bV, self, bT, bU, ...)
									if bW and bX == _T then
										return r1, r2, r3
									end
								end
								return bR(self, ...)
							end
							local ok, bT = _pc(bO, game, "__namecall", a6.WrapCClosure(bS))
							if ok and type(bT) == "function" then
								bR = bT
								bM.OrigNamecall = bT
								bM.NamecallInstalled = _T
								a0.HookInstalled = _T
								local bU = bB()
								bU.AsuraDashNamecallHooked = _T
								bN("Namecall", "Installed unified __namecall hook")
								return _T
							end
							bN("Namecall", "Failed to install __namecall hook")
							return _F
						end
						function a6.UninstallNamecallHook()
							if not bM.NamecallInstalled or not bM.OrigNamecall then
								return _F
							end
							local bO = bC.Resolve("hookmetamethod")
							if type(bO) == "function" then
								_pc(bO, game, "__namecall", bM.OrigNamecall)
							end
							bM.NamecallInstalled = _F
							bM.OrigNamecall = nil
							a0.HookInstalled = _F
							local bP = bB()
							bP.AsuraDashNamecallHooked = nil
							bN("Namecall", "Restored original __namecall")
							return _T
						end
						function a6.HookFunctionSafe(bO, bP, bQ)
							if type(bP) ~= "function" or type(bQ) ~= "function" then
								return _F, nil
							end
							if bM.FunctionHooks[bO] then
								return _T, bM.FunctionHooks[bO].orig
							end
							local hf = bC.Resolve("hookfunction")
							if type(hf) ~= "function" then
								return _F, nil
							end
							local bR = a6.WrapCClosure(bQ)
							local ok, bS = _pc(hf, bP, bR)
							if ok and type(bS) == "function" then
								bM.FunctionHooks[bO] = { target = bP, orig = bS, replacement = bR }
								bN("HookFn", "Hooked " .. _ts(bO))
								return _T, bS
							end
							return _F, nil
						end
						function a6.RestoreFunctionSafe(bO)
							local bP = bM.FunctionHooks[bO]
							if not bP then
								return _F
							end
							local bQ = bC.Resolve("restorefunction")
							local hf = bC.Resolve("hookfunction")
							if type(bQ) == "function" then
								_pc(bQ, bP.target)
							elseif type(hf) == "function" and type(bP.orig) == "function" then
								_pc(hf, bP.target, bP.orig)
							end
							bM.FunctionHooks[bO] = nil
							bN("HookFn", "Restored " .. _ts(bO))
							return _T
						end
						function a6.RestoreAllFunctionHooks()
							local bO = {}
							for k in _pr(bM.FunctionHooks) do
								_tin(bO, k)
							end
							for _, k in _ip(bO) do
								a6.RestoreFunctionSafe(k)
							end
						end
						function a6.ScanGC(bO, bP)
							local bQ = bC.Resolve("getgc")
							if type(bQ) ~= "function" or type(bO) ~= "function" then
								return {}
							end
							local ok, bR = _pc(bQ, _T)
							if not ok or type(bR) ~= "table" then
								return {}
							end
							local bS = _tn(bP) or 32
							local bT = {}
							for i = 1, #bR do
								local bU = bR[i]
								local bV, bW = _pc(bO, bU)
								if bV and bW == _T then
									_tin(bT, bU)
									if #bT >= bS then
										break
									end
								end
								if i % 2500 == 0 then
									_tkw()
								end
							end
							return bT
						end
						function a6.FindReplicaControllerData()
							if bt then
								local ps = bt:FindFirstChild("PlayerScripts")
								if ps then
									local bO = ps:FindFirstChild("ReplicaController", _T)
									if bO and bO:IsA("ModuleScript") then
										local ok, bP = _pc(require, bO)
										if
											ok
											and type(bP) == "table"
											and type(bP.Replica) == "table"
											and type(bP.Replica.Data) == "table"
										then
											return bP.Replica.Data
										end
									end
								end
							end
							local bO = a6.ScanGC(function(bP)
								if type(bP) == "table" then
									local bQ = _rg(bP, "Replica")
									if type(bQ) == "table" and type(_rg(bQ, "Data")) == "table" then
										local bR = _rg(bQ, "Data")
										if
											_rg(bR, "Cash") ~= nil
											or _rg(bR, "UpperMuscle") ~= nil
											or _rg(bR, "Gamepass") ~= nil
										then
											return _T
										end
									end
									local bR = _rg(bP, "Data")
									if type(bR) == "table" and _rg(bP, "ClassToken") ~= nil then
										if
											_rg(bR, "Cash") ~= nil
											or _rg(bR, "UpperMuscle") ~= nil
											or _rg(bR, "Gamepass") ~= nil
										then
											return _T
										end
									end
								end
								return _F
							end, 4)
							for _, bP in _ip(bO) do
								local bQ = _rg(bP, "Replica")
								if type(bQ) == "table" and type(_rg(bQ, "Data")) == "table" then
									return _rg(bQ, "Data")
								end
								local bR = _rg(bP, "Data")
								if type(bR) == "table" then
									return bR
								end
							end
							return nil
						end
						function a6.SetAutoMacroUnlocked(bO)
							local bP = a6.FindReplicaControllerData()
							if not bP or type(bP.Gamepass) ~= "table" then
								return _F
							end
							if bO then
								if type(bP.Gamepass.AutoMacro) ~= "table" then
									bP.Gamepass.AutoMacro = {}
								end
								bP.Gamepass.AutoMacro.Bought = _T
								bP.Gamepass.AutoMacro.Enabled = _T
								bN("AutoMacro", "Unlocked Gamepass.AutoMacro")
								return _T
							else
								if type(bP.Gamepass.AutoMacro) == "table" then
									bP.Gamepass.AutoMacro.Enabled = _F
									bN("AutoMacro", "Disabled Gamepass.AutoMacro")
									return _T
								end
							end
							return _F
						end
						function a6.DisableConnections(bO, bP)
							local bQ = bC.Resolve("getconnections")
							if type(bQ) ~= "function" or bP == nil then
								return 0
							end
							local ok, bR = _pc(bQ, bP)
							if not ok or type(bR) ~= "table" then
								return 0
							end
							bM.DisabledConnections[bO] = bM.DisabledConnections[bO] or {}
							local bS = 0
							for _, bT in _ip(bR) do
								if bT and type(bT.Disable) == "function" then
									local bU = _pc(function()
										bT:Disable()
									end)
									if bU then
										_tin(bM.DisabledConnections[bO], bT)
										bS += 1
									end
								end
							end
							if bS > 0 then
								bN("Connections", _sf("Disabled %d connection(s) for %s", bS, _ts(bO)))
							end
							return bS
						end
						function a6.RestoreConnections(bO)
							local bP = bM.DisabledConnections[bO]
							if not bP then
								return 0
							end
							local bQ = 0
							for _, bR in _ip(bP) do
								if bR and type(bR.Enable) == "function" then
									local bS = _pc(function()
										bR:Enable()
									end)
									if bS then
										bQ += 1
									end
								end
							end
							bM.DisabledConnections[bO] = nil
							return bQ
						end
						function a6.RestoreAllConnections()
							local bO = {}
							for bP in _pr(bM.DisabledConnections) do
								_tin(bO, bP)
							end
							for _, bP in _ip(bO) do
								a6.RestoreConnections(bP)
							end
						end
						function a6.UnbindGymKick()
							if not bd then
								return _F
							end
							local ok = _pc(function()
								bd:UnbindFromRenderStep("AsuraGymKick")
							end)
							if ok then
								bN("GymKick", "Unbound AsuraGymKick render step")
							end
							return ok
						end
						function a6.BindGymKickGuard(bO)
							if not bd or type(bO) ~= "function" then
								return _F
							end
							a6.UnbindGymKick()
							local ok = _pc(function()
								bd:BindToRenderStep("AsuraGymKick", Enum.RenderPriority.Camera.Value - 1, bO)
							end)
							return ok
						end
						function a6.SafeRequire(bO)
							if _tf(bO) ~= "Instance" or not bO:IsA("ModuleScript") then
								return _F, nil
							end
							if bM.RequireCache[bO] ~= nil then
								return _T, bM.RequireCache[bO]
							end
							local ok, bP = _pc(require, bO)
							if ok then
								bM.RequireCache[bO] = bP
								return _T, bP
							end
							return _F, bP
						end
						function a6.FindAndRequireModule(bO)
							local bP = _ts(bO or ""):lower()
							if #bP == 0 then
								return nil, nil
							end
							local bQ = {}
							if bc then
								_tin(bQ, bc)
							end
							if bt then
								local ps = bt:FindFirstChild("PlayerScripts")
								if ps then
									_tin(bQ, ps)
								end
							end
							for _, bR in _ip(bQ) do
								for _, bS in _ip(bR:GetDescendants()) do
									if bS:IsA("ModuleScript") and bS.Name:lower():find(bP, 1, _T) then
										local ok, bT = a6.SafeRequire(bS)
										if ok then
											return bS, bT
										end
									end
								end
							end
							return nil, nil
						end
						function a6.InstallRequireHook(bO)
							if bM.RequireHooked then
								return _T
							end
							local bP = a7("require")
							if type(bP) ~= "function" then
								return _F
							end
							local ok, bQ = a6.HookFunctionSafe("GlobalRequire", bP, function(bR, ...)
								if type(bO) == "function" then
									local bS, bT = bO(bR, ...)
									if bS == _T then
										return bT
									end
								end
								return bM.OrigRequire(bR, ...)
							end)
							if ok and bQ then
								bM.OrigRequire = bQ
								bM.RequireHooked = _T
								return _T
							end
							return _F
						end
						function a6.InstallAllCoreHooks()
							return a6.InstallNamecallHook()
						end
					end
					local bN = {}
					local bO = {}
					local bP = {}
					do
						local bQ = nil
						local bR = 0
						function bN.GetCharacter(bS)
							local bT = bS or bt
							if not bT or _tf(bT) ~= "Instance" then
								return nil
							end
							return bT.Character
						end
						function bN.GetRoot(bS)
							local bT = bN.GetCharacter(bS)
							if not bT then
								return nil
							end
							return bT:FindFirstChild("HumanoidRootPart")
						end
						function bN.GetHumanoid(bS)
							local bT = bN.GetCharacter(bS)
							if not bT then
								return nil
							end
							return bT:FindFirstChildOfClass("Humanoid")
						end
						function bN.GetAnimator(bS)
							local bT = bN.GetHumanoid(bS)
							if not bT then
								return nil
							end
							return bT:FindFirstChildOfClass("Animator")
						end
						function bN.WatchCharacter(bS)
							if not bt or type(bS) ~= "function" then
								return nil
							end
							if bt.Character then
								_tks(a3, "WatchCharInit", bS, bt.Character)
							end
							return bw(
								nil,
								bt.CharacterAdded:Connect(function(bT)
									if S.Unloaded or (aX and aX.Unloaded) then
										return
									end
									a3("WatchCharAdded", bS, bT)
								end)
							)
						end
						function bN.WatchLocalChatted(bS)
							if not bt or type(bS) ~= "function" then
								return nil
							end
							local bT, bU = _pc(function()
								return bt.Chatted
							end)
							if not bT or not bU then
								return nil
							end
							return bw(
								"LocalChatted",
								bU:Connect(function(bV, bW)
									if S.Unloaded or (aX and aX.Unloaded) then
										return
									end
									a3("LocalChatted", bS, bV, bW)
								end)
							)
						end
						function bN.FindCombatTool()
							if not bt then
								return nil
							end
							local bS = bN.GetCharacter(bt)
							local bp = bt:FindFirstChild("Backpack")
							for _, bT in _ip({ bS, bp }) do
								if bT then
									for _, bU in _ip(bT:GetChildren()) do
										if bU:IsA("Tool") then
											if bU:GetAttribute("CombatTool") or bU:GetAttribute("SkillTool") then
												return bU
											end
											if bU.Name == "Combat" then
												return bU
											end
										end
									end
								end
							end
							return nil
						end
						function bN.FindRoadworkTool()
							if not bt then
								return nil
							end
							local bS = bN.GetCharacter(bt)
							local bp = bt:FindFirstChild("Backpack")
							for _, bT in _ip({ bS, bp }) do
								if bT then
									for _, bU in _ip(bT:GetChildren()) do
										if bU:IsA("Tool") and bU.Name:find("Roadwork", 1, _T) then
											return bU
										end
									end
								end
							end
							return nil
						end
						function bN.FindToolByName(bS)
							if not bt or type(bS) ~= "string" then
								return nil
							end
							local bT = bN.GetCharacter(bt)
							local bp = bt:FindFirstChild("Backpack")
							for _, bU in _ip({ bT, bp }) do
								if bU then
									for _, bV in _ip(bU:GetChildren()) do
										if bV:IsA("Tool") and bV.Name == bS then
											return bV
										end
									end
								end
							end
							return nil
						end
						function bN.FindActiveJobAdornee()
							if not br or not bt then
								return nil
							end
							local bS = br:FindFirstChild("Map") or br:FindFirstChild("World") or br
							local bT = bS and bS:FindFirstChild("Jobs", _T)
							if not bT then
								return nil
							end
							local pg = bt:FindFirstChild("PlayerGui")
							if not pg then
								return nil
							end
							for _, bU in _ip(pg:GetDescendants()) do
								if bU:IsA("BillboardGui") and bU.Enabled and bU.Adornee then
									if bU.Adornee:IsDescendantOf(bT) then
										return bU.Adornee
									end
								end
							end
							return nil
						end
						function bN.IsNearbyEnemyAttacking(bS, bT, bU)
							local bV = bN.GetRoot(bt)
							if not bV or not ba then
								return _F, nil
							end
							local bW = _tn(bS) or 12
							local bX = _tn(bU) or 0
							for _, bY in _ip(ba:GetPlayers()) do
								if bY ~= bt then
									local bZ = bN.GetCharacter(bY)
									local b0 = bZ and bZ:FindFirstChild("HumanoidRootPart")
									local b1 = bZ and bZ:FindFirstChildOfClass("Humanoid")
									if b0 and b1 and b1.Health > 0 then
										if (b0.Position - bV.Position).Magnitude <= bW then
											local b2 = b1:FindFirstChildOfClass("Animator")
											if b2 then
												for _, b3 in _ip(b2:GetPlayingAnimationTracks()) do
													local b4 = b3.Animation
													if b4 and b3.TimePosition >= bX then
														if type(bT) ~= "function" or bT(b4.AnimationId, b3, bY) then
															return _T, bY, b3
														end
													end
												end
											end
										end
									end
								end
							end
							return _F, nil
						end
						function bN.IsTrainingMacroActive()
							if a4("AsuraAutoMacro", _F) == _T then
								return _T
							end
							return a0.AutoTreadmill == _T
								or a0.AutoSquat == _T
								or a0.AutoBench == _T
								or a0.AutoPullup == _T
								or a0.TrainAll == _T
								or a0.AutoStriking == _T
						end
						function bO.GetReplicaData(bS)
							local bT = bA()
							if not bS and bQ and (bT - bR) < 5 then
								return bQ
							end
							bR = bT
							bQ = a6.FindReplicaControllerData()
							return bQ
						end
						function bO.Read(bS, bT)
							if not bt then
								return bT
							end
							local bU = bt:GetAttribute(bS)
							if bU ~= nil then
								return bU
							end
							local bV = bN.GetCharacter(bt)
							if bV then
								local bW = bV:GetAttribute(bS)
								if bW ~= nil then
									return bW
								end
							end
							local bW = bO.GetReplicaData(_F)
							if type(bW) == "table" and bW[bS] ~= nil then
								return bW[bS]
							end
							for _, bX in _ip({ "leaderstats", "Data", "Stats", "Replica", "Values" }) do
								local f = bt:FindFirstChild(bX)
								if f then
									local bY = f:FindFirstChild(bS, _T)
									if bY and bY:IsA("ValueBase") then
										return bY.Value
									end
								end
							end
							return bT
						end
						function bO.GetCash()
							local bS = bO.GetReplicaData(_F)
							if type(bS) == "table" and _tn(bS.Cash) then
								return _tn(bS.Cash)
							end
							return _tn(bO.Read("Cash", bO.Read("Money", 0))) or 0
						end
						function bO.GetBank()
							return _tn(bO.Read("Bank", 0)) or 0
						end
						function bO.GetHunger()
							local bS = bO.GetReplicaData(_F)
							if type(bS) == "table" and _tn(bS.Hunger) then
								return _tn(bS.Hunger)
							end
							return _tn(bO.Read("Hunger", 100)) or 100
						end
						function bO.GetSnapshot()
							return {
								Cash = bO.GetCash(),
								Bank = bO.GetBank(),
								TotalPower = _tn(bO.Read("TotalPowerNumber", bO.Read("TotalPower", 0))) or 0,
								UpperMuscle = _tn(bO.Read("UpperMuscle", 0)) or 0,
								LowerMuscle = _tn(bO.Read("LowerMuscle", 0)) or 0,
								Fat = _tn(bO.Read("Fat", 0)) or 0,
								Protein = _tn(bO.Read("Protein", 0)) or 0,
								Hunger = bO.GetHunger(),
								Style = _ts(bO.Read("Style", "None")),
								StyleEXP = _tn(bO.Read("StyleEXP", 0)) or 0,
								Grips = _tn(bO.Read("Grips", 0)) or 0,
								SkillsLearned = _tn(bO.Read("SkillsLearned", 0)) or 0,
								PassivesLearned = _tn(bO.Read("PassivesLearned", 0)) or 0,
								Playtime = _tn(bO.Read("Playtime", 0)) or 0,
								RankedPoints = _tn(bO.Read("RankedPoints", 0)) or 0,
								ELO = _tn(bO.Read("ELO", bO.Read("RankedELO", 0))) or 0,
								RankedWins = _tn(bO.Read("RankedWins", 0)) or 0,
								RankedLosses = _tn(bO.Read("RankedLosses", 0)) or 0,
								Jobs = _tn(bO.Read("Jobs", bO.Read("JobsCompleted", 0))) or 0,
								Trades = _tn(bO.Read("Trades", bO.Read("TradesCompleted", 0))) or 0,
								AsuraCoins = _tn(bO.Read("AsuraCoins", 0)) or 0,
								Vouchers = _tn(bO.Read("Vouchers", 0)) or 0,
								CurrentTrial = _ts(bO.Read("CurrentTrial", "None")),
								HighestStage = _tn(bO.Read("HighestStage", 0)) or 0,
								JobDescription = _ts(bO.Read("JobDescription", "")),
							}
						end
						function bO.FormatSummaryLines()
							local bS = bO.GetSnapshot()
							return {
								_sf("Cash: $%.0f     Bank: $%.0f", bS.Cash, bS.Bank),
								_sf("Total Power: %.2f", bS.TotalPower),
								_sf("Upper Muscle: %.3f KG     Lower Muscle: %.3f KG", bS.UpperMuscle, bS.LowerMuscle),
								_sf("Fat: %.3f KG     Protein: %.0f     Hunger: %.0f%%", bS.Fat, bS.Protein, bS.Hunger),
								_sf("Style: %s     Style EXP: %.0f", bS.Style, bS.StyleEXP),
								_sf(
									"Grips: %.0f     Skills: %.0f     Passives: %.0f",
									bS.Grips,
									bS.SkillsLearned,
									bS.PassivesLearned
								),
								_sf("Playtime: %.2f     Jobs: %.0f     Trades: %.0f", bS.Playtime, bS.Jobs, bS.Trades),
								_sf("Ranked Points: %.0f     ELO: %.0f", bS.RankedPoints, bS.ELO),
								_sf("Wins: %.0f     Losses: %.0f", bS.RankedWins, bS.RankedLosses),
								_sf("Asura Coins: %.0f     Vouchers: %.0f", bS.AsuraCoins, bS.Vouchers),
								_sf("Trial: %s     Highest Stage: %.0f", bS.CurrentTrial, bS.HighestStage),
							}
						end
						function bP.FormatDuration(bS)
							local s = _mf(_tn(bS) or 0)
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						function bP.DeepEqualJSON(a, b)
							if a == b then
								return _T
							end
							if type(a) == "table" and type(b) == "table" and bi then
								local bS, bT = _pc(bi.JSONEncode, bi, a)
								local bU, bV = _pc(bi.JSONEncode, bi, b)
								if bS and bU then
									return bT == bV
								end
							end
							return _F
						end
						function bP.ToSet(bS)
							if type(bS) ~= "table" then
								if bS ~= nil then
									return { [bS] = _T }
								end
								return {}
							end
							local bT = {}
							for k, v in _pr(bS) do
								if type(k) == "number" then
									bT[v] = _T
								elseif v then
									bT[k] = _T
								end
							end
							return bT
						end
						function bP.StripRichTextAndTrim(bS)
							local bT = {}
							for bU in _ts(bS or ""):gmatch("[^>]+") do
								local bV = bU:match("^%s*(.-)%s*$"):lower()
								if bV ~= "" then
									_tin(bT, bV)
								end
							end
							return bT
						end
						function bP.IsPointInsideGui(bS, bT)
							if _tf(bS) ~= "Instance" or not bT then
								return _F
							end
							local bU = bS.AbsolutePosition
							local bV = bS.AbsoluteSize
							return bT.X >= bU.X and bT.X <= (bU.X + bV.X) and bT.Y >= bU.Y and bT.Y <= (bU.Y + bV.Y)
						end
						function bP.MeasureTextWidth(bS, bT, bU)
							if bo then
								local ok, bV = _pc(function()
									local bW = _iw("GetTextBoundsParams")
									bW.Text = _ts(bS or "")
									bW.Font = bT or Font.fromEnum(Enum.Font.GothamMedium)
									bW.Size = _tn(bU) or 14
									bW.Width = 10000
									return bo:GetTextBoundsAsync(bW).X
								end)
								if ok and type(bV) == "number" then
									return bV
								end
							end
							return #_ts(bS or "") * ((_tn(bU) or 14) * 0.55)
						end
						function bP.ResetAsuraToggles()
							if not aX or type(aX.Options) ~= "table" then
								return
							end
							for bS, bT in _pr(aX.Options) do
								if type(bT) == "table" and bT.Type == "Toggle" and bT.Value then
									if _ts(bS):find("^Asura") then
										_pc(bT.SetValue, bT, _F)
									end
								end
							end
						end
					end
					local bQ = {}
					local bR = {}
					do
						local bS = ""
						local bT = {}
						local bU = nil
						local bV = nil
						function bQ.GetGameNameAsync()
							if bV then
								return bV
							end
							if bm then
								local ok, bW = _pc(bm.GetProductInfo, bm, game.PlaceId)
								if ok and type(bW) == "table" and bW.Name then
									bV = _ts(bW.Name)
									return bV
								end
							end
							return bu
						end
						function bQ.FetchPublicServers(bW, bX)
							local bY = (bW == "Asc" or bW == "Desc") and bW or "Desc"
							local bZ
							if bX ~= _F then
								bZ = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
									game.PlaceId,
									bY
								)
							else
								bZ = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100",
									game.PlaceId,
									bY
								)
							end
							local ok, b0 = bC.SafeHttpGet(bZ)
							if not ok or type(b0) ~= "string" or not bi then
								return {}
							end
							local b1, b2 = _pc(bi.JSONDecode, bi, b0)
							if not b1 or type(b2) ~= "table" or type(b2.data) ~= "table" then
								return {}
							end
							bT = {}
							for _, b3 in _ip(b2.data) do
								if type(b3) == "table" and type(b3.id) == "string" then
									_tin(bT, b3)
								end
							end
							return bT
						end
						function bQ.GetServerLabels()
							local bW = {}
							for bX, bY in _ip(bT) do
								local bZ = bY.ping and (_ts(_mf(bY.ping)) .. "ms") or "--ms"
								_tin(bW, _sf("#%d  %d/%d players  %s", bX, bY.playing or 0, bY.maxPlayers or 0, bZ))
							end
							return bW
						end
						function bQ.SelectServerByLabel(bW)
							local bX = _ts(bW or ""):match("^#(%d+)")
							local bY = bX and _tn(bX)
							local bZ = bY and bT[bY]
							if bZ and bZ.id then
								bU = bZ.id
								return bZ
							end
							return nil
						end
						function bQ.JoinSelectedServer()
							if not bU or not bh then
								bz("Server", "Pick a server first", 3, "Error")
								return _F
							end
							local ok = _pc(bh.TeleportToPlaceInstance, bh, game.PlaceId, bU, bt)
							return ok
						end
						function bQ.Hop(bW)
							local bX = _ts(bW or a0.HopMode or "Random")
							local bY = bX == "Smallest" and "Asc" or "Desc"
							local bZ = bQ.FetchPublicServers(bY, _T)
							local b0 = {}
							for _, b1 in _ip(bZ) do
								if b1.id ~= game.JobId and (b1.playing or 0) < (b1.maxPlayers or 100) then
									_tin(b0, b1)
								end
							end
							if #b0 == 0 then
								bz("Server Hop", "No joinable servers found.", 4, "Error")
								return _F
							end
							local b1 = nil
							if bX == "Lowest Ping" then
								table.sort(b0, function(a, b)
									return (a.ping or 9999) < (b.ping or 9999)
								end)
								b1 = b0[1]
							elseif bX == "Smallest" or bX == "Fullest" then
								b1 = b0[1]
							else
								b1 = b0[math.random(1, #b0)]
							end
							if b1 and bh then
								bz("Server Hop", "Hopping servers...", 3, "Info")
								local ok = _pc(bh.TeleportToPlaceInstance, bh, game.PlaceId, b1.id, bt)
								return ok
							end
							return _F
						end
						function bQ.BuildJoinLink()
							return _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
						end
						function bQ.CopyJobId()
							local ok = bC.SafeSetClipboard(_ts(game.JobId))
							bz("Server", ok and "Job ID copied" or "Couldn't copy it", 3, ok and "Success" or "Error")
							return ok
						end
						function bQ.CopyJoinLink()
							local bW = bQ.BuildJoinLink()
							local ok = bC.SafeSetClipboard(bW)
							bz(
								"Server",
								ok and "Copied to your clipboard" or "Couldn't copy link",
								3,
								ok and "Success" or "Error"
							)
							return ok
						end
						function bQ.SaveRejoinSpot()
							local bW = bN.GetRoot(bt)
							if not bW then
								return _F
							end
							local bX = bW.Position
							return bE.WriteJSON(
								bE.Paths.RejoinSpot,
								{ placeId = game.PlaceId, x = bX.X, y = bX.Y, z = bX.Z, savedAt = os.time() }
							)
						end
						function bQ.TryRestoreRejoinSpot()
							local bW = bE.ReadJSON(bE.Paths.RejoinSpot, nil)
							if type(bW) ~= "table" or bW.placeId ~= game.PlaceId then
								return _F
							end
							if bW.savedAt and (os.time() - _tn(bW.savedAt)) > 600 then
								bC.SafeDelFile(bE.Paths.RejoinSpot)
								return _F
							end
							local bX = bN.GetRoot(bt)
							if bX and bW.x and bW.y and bW.z then
								bX.CFrame = _cf(_vn(bW.x, bW.y + 3, bW.z))
								bC.SafeDelFile(bE.Paths.RejoinSpot)
								return _T
							end
							return _F
						end
						function bR.FetchAnnouncements()
							local ok, bW = bC.SafeHttpGet(bS .. "/v1/announcements")
							if not ok or type(bW) ~= "string" or not bi then
								return {}
							end
							local bX, bY = _pc(bi.JSONDecode, bi, bW)
							if bX and type(bY) == "table" then
								return bY
							end
							return {}
						end
						function bR.PostZeroEvent(bW)
							if type(bW) ~= "table" or not bi then
								return _F
							end
							local bX, bY = _pc(bi.JSONEncode, bi, bW)
							if not bX then
								return _F
							end
							local ok, bZ = bC.SafeHttpRequest({
								Url = bS .. "/v1/event",
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bY,
							})
							if ok and type(bZ) == "table" then
								return bZ.StatusCode == 200 or bZ.StatusCode == nil
							end
							return _F
						end
						function bR.SendPresenceBye(bW)
							if not bW or not bi then
								return _F
							end
							local bX, bY = _pc(bi.JSONEncode, bi, { session = bW })
							if not bX then
								return _F
							end
							local ok = bC.SafeHttpRequest({
								Url = bS .. "/v1/presence/bye",
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bY,
							})
							return ok == _T
						end
						function bR.PostLegacyCommand(bW, bX)
							if type(bX) ~= "table" or not bi then
								return _F, nil
							end
							local bY, bZ = _pc(bi.JSONEncode, bi, bX)
							if not bY then
								return _F, nil
							end
							local ok, b0 = bC.SafeHttpRequest({
								Url = bS .. "/v1/legacy" .. _ts(bW or ""),
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bZ,
							})
							if ok and type(b0) == "table" and type(b0.Body) == "string" then
								local b1, b2 = _pc(bi.JSONDecode, bi, b0.Body)
								if b1 then
									return _T, b2
								end
							end
							return _F, nil
						end
						function bR.SendDiscordEmbed(bW, bX, bY, bZ, b0)
							if type(bW) ~= "string" or not bW:match("^https://") or not bi then
								return _F, "invalid webhook url"
							end
							local b1 = {
								allowed_mentions = { parse = {} },
								embeds = {
									{
										title = _ts(bX or "Asura"),
										description = _ts(bY or ""),
										color = _tn(b0) or 5814783,
										fields = type(bZ) == "table" and bZ or nil,
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							local b2, b3 = _pc(bi.JSONEncode, bi, b1)
							if not b2 then
								return _F, "json encode failed"
							end
							local ok, b4 = bC.SafeHttpRequest({
								Url = bW,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = b3,
							})
							if ok and type(b4) == "table" then
								return (b4.StatusCode == 200 or b4.StatusCode == 204), b4.StatusCode
							end
							return _F, b4
						end
						function bR.FetchDiscordProfile(bW)
							if type(bW) ~= "string" or #bW == 0 or not bi then
								return nil
							end
							local ok, bX =
								bC.SafeHttpRequest({ Url = "https://japi.rest/discord/v1/user/" .. bW, Method = "GET" })
							if ok and type(bX) == "table" and bX.StatusCode == 200 and type(bX.Body) == "string" then
								local bY, bZ = _pc(bi.JSONDecode, bi, bX.Body)
								if bY and type(bZ) == "table" then
									return bZ.data or bZ
								end
							end
							return nil
						end
						bR.AssistantPresets = {
							BuiltIn = {
								{
									url = "https://oai.endpoints.kepler.ai.cloud.ovh.net/v1/chat/completions",
									model = "gpt-oss-120b",
									perMinute = 2,
								},
								{
									url = "https://oai.endpoints.kepler.ai.cloud.ovh.net/v1/chat/completions",
									model = "Meta-Llama-3_3-70B-Instruct",
									perMinute = 2,
								},
								{
									url = "https://oai.endpoints.kepler.ai.cloud.ovh.net/v1/chat/completions",
									model = "Mistral-Small-3.2-24B-Instruct-2506",
									perMinute = 2,
								},
								{
									url = "https://oai.endpoints.kepler.ai.cloud.ovh.net/v1/chat/completions",
									model = "gpt-oss-20b",
									perMinute = 2,
								},
								{ url = "https://api.llm7.io/v1/chat/completions", model = "gpt-oss:20b", perMinute = 1 },
								{ url = "https://text.pollinations.ai/openai", model = "openai", perMinute = 1 },
							},
							CustomDefaults = {
								OpenAI = { url = "https://api.openai.com/v1/chat/completions", model = "gpt-4o-mini" },
								OpenRouter = {
									url = "https://openrouter.ai/api/v1/chat/completions",
									model = "openai/gpt-oss-120b",
								},
								Groq = { url = "https://api.groq.com/openai/v1/chat/completions", model = "gpt-oss-120b" },
								Gemini = {
									url = "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions",
									model = "gemini-2.5-flash",
								},
							},
						}
						function bQ.AttachGuiServiceGuards(bW, bX)
							if bl then
								local bY, bZ = _pc(function()
									return bl.MenuOpened
								end)
								if bY and bZ and type(bW) == "function" then
									bw(
										"GuiService_MenuOpened",
										bZ:Connect(function()
											a3("GuiService_MenuOpened", bW)
										end)
									)
								end
							end
							if bt and type(bX) == "function" then
								local bY, bZ = _pc(function()
									return bt.OnTeleport
								end)
								if bY and bZ then
									bw(
										"LocalPlayer_OnTeleport",
										bZ:Connect(function(b0)
											a3("LocalPlayer_OnTeleport", bX, b0)
										end)
									)
								end
							end
						end
					end
					a5.SendCustomPayload = a5.SendCustomPayload
					a5.Stats = bO
					a5.Server = bQ
					a5.Webhook = bR
					a6.Exec = bC
					a6.Maid = bD
					a6.Files = bE
					a6.Assets = bF
					a6.Loader = bG
					a6.Inspector = bH
					a6.Char = bN
					a6.Util = bP
					local bS = bD.new()
					a6.ModuleMaid = bS
					aW.installHooks = function()
						return a6.InstallNamecallHook()
					end
					aW.readPlayerStat = function(bT, bU)
						return bO.Read(bT, bU)
					end
					aW.getStatsSummaryLines = function()
						return bO.FormatSummaryLines()
					end
					do
						local bT = aZ.CombatTab
						local bU = aZ.StatsTab
						local bV = aZ.SafetyTab
						if bT and by("AsuraAnimPBScan") then
							local bW = bT:AddGroupbox("Hooks & Animation Scanner", "cpu")
							bW:AddToggle("AsuraAnimPBScan", {
								Text = "Animation M1 Detector",
								Description = "Detects nearby enemy M1 animation tracks to assist Perfect Block",
								Default = _F,
								Callback = function(bX)
									a0.AnimPBScan = bX == _T
									if bX then
										a6.InstallNamecallHook()
									end
								end,
							})
							if by("AsuraAnimPBRange") then
								bW:AddSlider("AsuraAnimPBRange", {
									Text = "M1 Scan Range (studs)",
									Default = 12,
									Min = 6,
									Max = 25,
									Decimals = 0,
									Callback = function(bX)
										a0.AnimPBRange = _tn(bX) or 12
									end,
								})
							end
						end
						if bU and by("AsuraReplicaInspect") then
							local bW = bU:AddGroupbox("Replica & Framework Data", "database")
							local bX = bW:AddLabel("Replica: Waiting for scan")
							bW:AddButton({
								Text = "Scan Replica & Refresh",
								Description = "Reads live Replica.Data attributes from memory",
								Callback = function()
									local bY = bO.GetReplicaData(_T)
									if type(bY) == "table" then
										local bZ = 0
										for _ in _pr(bY) do
											bZ += 1
										end
										bX:SetText(_sf("Replica: Active (%d keys, Cash $%.0f)", bZ, bO.GetCash()))
										bz(
											"Replica",
											"Refreshed live Replica.Data (" .. _ts(bZ) .. " keys)",
											3,
											"Success"
										)
									else
										bX:SetText("Replica: Using Player Attributes / Folders")
										bz("Replica", "Replica table not found; using attribute fallback", 3, "Info")
									end
								end,
							})
						end
						if bV and by("AsuraGymKickBypass") then
							local bW = bV:AddGroupbox("Framework Hooks & Bypass", "shield-check")
							bW:AddToggle("AsuraGymKickBypass", {
								Text = "Gym Kick Render Bypass",
								Description = "Unbinds AsuraGymKick render step while active",
								Default = _F,
								Callback = function(bX)
									a0.GymKickBypass = bX == _T
									if bX then
										a6.UnbindGymKick()
									end
								end,
							})
							if by("AsuraRemoteSpyEnabled") then
								bW:AddToggle("AsuraRemoteSpyEnabled", {
									Text = "Remote Traffic Logger",
									Description = "Records outbound RemoteEvent/RemoteFunction calls into memory",
									Default = _F,
									Callback = function(bX)
										a0.RemoteSpyEnabled = bX == _T
										if bX then
											a6.InstallNamecallHook()
											bz("Remote Spy", "Logging outbound remotes", 2, "Info")
										end
									end,
								})
							end
							bW:AddButton({
								Text = "Check Executor Compatibility",
								Description = "Probes executor functions required by hooks & assets",
								Callback = function()
									local bX = bC.GetCompatibilityReport()
									bz(
										"Compatibility",
										_sf(
											"%s — %d/%d (%d%%) supported",
											bX.executor,
											bX.supported,
											bX.total,
											bX.percent
										),
										4,
										"Info"
									)
								end,
							})
							bW:AddButton({
								Text = "Copy Job ID",
								Description = "Copies the current server JobId to your clipboard",
								Callback = function()
									bQ.CopyJobId()
								end,
							})
							bW:AddButton({
								Text = "Copy Server Link",
								Description = "Copies a direct join link for this server",
								Callback = function()
									bQ.CopyJoinLink()
								end,
							})
						end
						if bV and by("ServerPick") then
							local bW = bV:AddGroupbox("Server Browser", "list")
							bW:AddDropdown("ServerPick", {
								Text = "Servers",
								Description = "Other servers of this game",
								Values = { "Press Refresh" },
								Default = nil,
								Multi = _F,
								Callback = function(bX)
									bQ.SelectServerByLabel(bX)
								end,
							})
							bW:AddButton({
								Text = "Refresh Servers",
								Description = "Lists the servers with room",
								Callback = function()
									bQ.FetchPublicServers("Asc", _T)
									local bX = bQ.GetServerLabels()
									if #bX == 0 then
										bX = { "No servers found" }
									end
									if
										aX
										and aX.Options
										and aX.Options.ServerPick
										and aX.Options.ServerPick.SetValues
									then
										aX.Options.ServerPick:SetValues(bX)
									end
									bz("Servers", "Loaded " .. _ts(#bX) .. " server(s)", 2, "Info")
								end,
							})
							bW:AddButton({
								Text = "Join Picked Server",
								Description = "Joins the server you selected above",
								Callback = function()
									bQ.JoinSelectedServer()
								end,
							})
						end
					end
					bQ.AttachGuiServiceGuards(function()
						if a0.AutoMacro and not S.Unloaded then
							a6.SetAutoMacroUnlocked(_T)
						end
					end, function(bT)
						if bT == Enum.TeleportState.Started then
							bQ.SaveRejoinSpot()
						end
					end)
					bN.WatchLocalChatted(function(bT)
						if type(bT) ~= "string" then
							return
						end
						local bU = bT:lower()
						if bU == "/rejoinspot" then
							local bV = bQ.SaveRejoinSpot()
							bz(
								"Rejoin Spot",
								bV and "Saved current position" or "No character root",
								2,
								bV and "Success" or "Error"
							)
						end
					end)
					local bT = 0
					local bU = nil
					local bV = 0
					local bW = 0
					_tin(S.StepHooks, {
						name = "AsuraFrameworkMaintenance",
						fn = function()
							if S.Unloaded or (aX and aX.Unloaded) then
								return
							end
							local bX = bA()
							local bY = a0.AutoMacro == _T
							if bY ~= bU or (bY and (bX - bT) >= 4) then
								bU = bY
								bT = bX
								a3("SyncAutoMacro", a6.SetAutoMacroUnlocked, bY)
							end
							if a0.GymKickBypass and (bX - bV) >= 1.5 then
								bV = bX
								a6.UnbindGymKick()
							end
							if a0.AnimPBScan and a0.AutoPerfectBlock and (bX - bW) >= 0.08 then
								bW = bX
								local bZ = bN.IsNearbyEnemyAttacking(a0.AnimPBRange or 12, nil, 0.02)
								if bZ then
									a0.LastAnimAttackSeenAt = bX
								end
							end
						end,
					})
					_tin(S.UnloadHooks, function()
						a0.RemoteSpyEnabled = _F
						a0.GymKickBypass = _F
						a0.AnimPBScan = _F
						_pc(a6.SetAutoMacroUnlocked, _F)
						_pc(a6.UninstallNamecallHook)
						_pc(a6.RestoreAllFunctionHooks)
						_pc(a6.RestoreAllConnections)
						for _, c in _ip(bv) do
							if
								c
								and (
									_tf(c) == "RBXScriptConnection"
									or (type(c) == "table" and type(c.Disconnect) == "function")
								)
							then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(bv)
						bx("RemotesExt_EvAdded")
						bx("RemotesExt_RsAdded")
						bx("GuiService_MenuOpened")
						bx("LocalPlayer_OnTeleport")
						bx("LocalChatted")
						_pc(function()
							bS:Destroy()
						end)
						table.clear(bI)
						table.clear(bJ)
						table.clear(bK)
					end)
					_tks(function()
						a3("InitialRemoteScan", a5.ScanRemotes)
						a3("RestoreRejoinSpot", bQ.TryRestoreRejoinSpot)
					end)
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
		do
			local aV = (function()
				return function(aW)
					local aX = aW.Library
					local aY = aW.Tabs
					local S = aW.S
					local aZ = aW.State
					local a0 = aW.Connections
					local a1 = aW.safeCall
					local a2 = aW.clearConnection
					local a3 = aW.getFlag
					local a4 = aW.Players or game:GetService("Players")
					local a5 = aW.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a6 = aW.RunService or game:GetService("RunService")
					local a7 = aW.UserInputService or game:GetService("UserInputService")
					local a8 = aW.TweenService or game:GetService("TweenService")
					local a9 = aW.VirtualUser or game:GetService("VirtualUser")
					local a_ = aW.VirtualInputManager or game:GetService("VirtualInputManager")
					local ba = aW.HttpService or game:GetService("HttpService")
					local bc = aW.LocalPlayer or a4.LocalPlayer
					local bd = aY and aY.TrainingTab or aW.TrainingTab
					local be = aY and aY.CombatTab or aW.CombatTab
					local bf = aY and aY.JobsTab or aW.JobsTab
					local bh = aW.TREADMILL_STATS or { "UpperMuscle", "LowerMuscle", "StrikingSpeed", "Fat" }
					local bi = aW.FOOD_ITEMS or { "Burger", "Chicken", "Protein Shake" }
					aW.TrainCombatExt = aW.TrainCombatExt or {}
					local bj = aW.TrainCombatExt
					local function bk(bl)
						local g = _rg(_G, bl)
						if g ~= nil then
							return g
						end
						local bm = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(bm) == "function" then
							local ok, bn = _pc(bm)
							if ok and type(bn) == "table" then
								return _rg(bn, bl)
							end
						end
						return nil
					end
					local function bl(bm)
						local bn = aX and aX.Options
						local bo = aX and aX.Toggles
						return (not bn or bn[bm] == nil) and (not bo or bo[bm] == nil)
					end
					local function bm(bn)
						for k, v in _pr(bn) do
							if aZ[k] == nil then
								aZ[k] = v
							end
						end
					end
					bm({
						AutoMinigame = _T,
						MinigameMode = "Smart",
						MinigameJitterMs = 25,
						RhythmLeadMs = 18,
						SkipOccupiedStations = _T,
						AutoPushup = _F,
						AutoWeights = _F,
						AutoWeightsStat = "UpperMuscle",
						StrikeCadenceMs = 340,
						RoadworkEquipTool = _T,
						RoadworkVerifyAttr = _T,
						BarrierRescanInterval = 10,
						DeepTrainingEngine = _T,
						StaminaGuard = _T,
						MinStaminaPct = 18,
						ResumeStaminaPct = 55,
						EatTargetPct = 95,
						AutoBuyFood = _T,
						MaxFoodStockPerItem = 5,
						PBHoldMs = 180,
						PBRange = 14,
						PBCheckFacing = _T,
						PBCheckStun = _T,
						PBAutoCounter = _F,
						PBDodgeOnCD = _F,
						PBCooldownMs = 350,
						SprintSpeed = 45,
						SprintAnimEnabled = _T,
						AutoSpar = _F,
						SparTargetName = "",
						SparRange = 18,
						SparCadenceMs = 420,
						SparFaceTarget = _T,
						JobRerollCrate = _T,
						JobUseBillboard = _T,
						JobMaxDeliveries = 0,
						KeepCashFloor = 0,
						AutoDepositMinBatch = 50,
					})
					bj.ResolveGlobal = bk
					bj.HasControl = bl
					do
						local bn = { data = nil, lastProbeAt = 0, hooked = _F, localConns = {} }
						local function bo(bq)
							local br = bq or bc
							if not br then
								return nil
							end
							local bs = br.Character
							if bs and bs.Parent then
								return bs
							end
							return nil
						end
						local function bq(br)
							local bs = bo(br)
							if not bs then
								return nil
							end
							return bs:FindFirstChild("HumanoidRootPart")
						end
						local function br(bs)
							local bt = bo(bs)
							if not bt then
								return nil
							end
							return bt:FindFirstChildOfClass("Humanoid")
						end
						local function bs(bt)
							local bu = br(bt)
							if not bu then
								return nil
							end
							return bu:FindFirstChildOfClass("Animator")
						end
						local function bt(bu)
							local bv = bo(bu)
							local bw = bq(bu)
							local bx = br(bu)
							if not bv or not bw or not bx then
								return _F
							end
							if bx.Health <= 0 then
								return _F
							end
							if bx:GetState() == Enum.HumanoidStateType.Dead then
								return _F
							end
							return _T
						end
						local function bu()
							local bv = os.clock()
							if bn.data and (bv - bn.lastProbeAt) < 2.0 then
								return bn.data
							end
							bn.lastProbeAt = bv
							if bc then
								local bw = bc:FindFirstChild("Replica")
								if bw then
									if type(bw) == "table" and type(bw.Data) == "table" then
										bn.data = bw.Data
										return bn.data
									end
								end
							end
							local bw = a5:FindFirstChild("Modules") or a5
							local bx = bw:FindFirstChild("ReplicaController", _T)
							if bx and bx:IsA("ModuleScript") then
								local by = bk("require") or require
								if type(by) == "function" then
									local ok, bz = _pc(by, bx)
									if ok and type(bz) == "table" then
										if type(bz.GetReplicaById) == "function" and bc then
											local bA, bB = _pc(bz.GetReplicaById, bz, bc.UserId)
											if bA and type(bB) == "table" and type(bB.Data) == "table" then
												bn.data = bB.Data
												return bn.data
											end
										end
										if type(bz._replicas) == "table" then
											for _, bA in _pr(bz._replicas) do
												if type(bA) == "table" and type(bA.Data) == "table" then
													if
														bA.Data.Cash ~= nil
														or bA.Data.Hunger ~= nil
														or bA.Data.Items ~= nil
													then
														bn.data = bA.Data
														return bn.data
													end
												end
											end
										end
									end
								end
							end
							local by = bk("getgc")
							if type(by) == "function" and not bn.data then
								local ok, gc = _pc(by, _T)
								if ok and type(gc) == "table" then
									for _, bz in _ip(gc) do
										if type(bz) == "table" then
											local bA = _rg(bz, "Data")
											if
												type(bA) == "table"
												and _rg(bA, "Hunger") ~= nil
												and (_rg(bA, "Cash") ~= nil or _rg(bA, "Items") ~= nil)
											then
												bn.data = bA
												return bn.data
											end
										end
									end
								end
							end
							return bn.data
						end
						local function bv()
							if bn.hooked then
								return
							end
							bn.hooked = _T
							local bw = { "Replica", "ReplicaData", "DataUpdate", "SyncData", "PlayerData" }
							for _, bx in _ip(bw) do
								local by = a5:FindFirstChild(bx, _T)
								if by and by:IsA("RemoteEvent") then
									local ok, bz = _pc(function()
										return by.OnClientEvent:Connect(function(bA, bB)
											if
												(bA == "Init" or bA == "Sync" or bA == "Update")
												and type(bB) == "table"
											then
												if type(bn.data) ~= "table" then
													bn.data = bB
												else
													for k, v in _pr(bB) do
														bn.data[k] = v
													end
												end
											end
										end)
									end)
									if ok and bz then
										_tin(bn.localConns, bz)
									end
								end
							end
						end
						local function bw()
							if type(bn.data) == "table" then
								return bn.data
							end
							return bu()
						end
						local function bx(by, bz)
							local bA = bw()
							if type(bA) == "table" and bA[by] ~= nil then
								return bA[by]
							end
							if type(aW.readPlayerStat) == "function" then
								local v = aW.readPlayerStat(by, nil)
								if v ~= nil then
									return v
								end
							end
							if bc then
								local bB = bc:GetAttribute(by)
								if bB ~= nil then
									return bB
								end
							end
							local bB = bo(bc)
							if bB then
								local bC = bB:GetAttribute(by)
								if bC ~= nil then
									return bC
								end
							end
							return bz
						end
						local function by()
							local v = _tn(bx("Cash", bx("Money", 0))) or 0
							return _mx(0, _mf(v))
						end
						local function bz()
							local v = _tn(bx("Bank", 0)) or 0
							return _mx(0, _mf(v))
						end
						local function bA()
							local v = _tn(bx("Hunger", 100))
							if v then
								return _mc(v, 0, 100)
							end
							return 100
						end
						local function bB()
							local bC = _tn(bx("Stamina", nil))
							local bD = _tn(bx("MaxStamina", 100)) or 100
							if bC == nil then
								local bE = bo(bc)
								if bE then
									bC = _tn(bE:GetAttribute("Stamina"))
									local bF = _tn(bE:GetAttribute("MaxStamina"))
									if bF and bF > 0 then
										bD = bF
									end
								end
							end
							if bC == nil then
								return bD, bD, 100
							end
							local bE = bD > 0 and _mc((bC / bD) * 100, 0, 100) or 100
							return bC, bD, bE
						end
						local function bC(bD)
							if type(bD) ~= "string" or #bD == 0 then
								return 0
							end
							local bE = bw()
							if type(bE) == "table" and type(bE.Items) == "table" then
								local bF = bE.Items[bD]
								if type(bF) == "table" then
									local bG = _tn(bF.Amount or bF.Count or bF.Quantity)
									if bG then
										return _mx(0, _mf(bG))
									end
								elseif type(bF) == "number" then
									return _mx(0, _mf(bF))
								end
							end
							local bF = 0
							local bG = bo(bc)
							local bp = bc and bc:FindFirstChild("Backpack")
							local bH = bD:lower()
							for _, bI in _ip({ bG, bp }) do
								if bI then
									for _, bJ in _ip(bI:GetChildren()) do
										if bJ:IsA("Tool") and bJ.Name:lower():find(bH, 1, _T) then
											local bK = _tn(bJ:GetAttribute("Amount") or bJ:GetAttribute("Uses"))
											bF += (bK and bK > 0) and bK or 1
										end
									end
								end
							end
							return bF
						end
						local function bD()
							local bE = bw()
							if type(bE) == "table" then
								local bF = _tn(bE.Stun)
								if bF and bF > 0 then
									return _F, "Stun"
								end
								local bG = _tn(bE.ActionStun)
								if bG and bG > 0 then
									return _F, "ActionStun"
								end
								local bH = _tn(bE.ActionTime or bE.ActionCooldown or bE.HitStun)
								if bH and bH > 0 then
									return _F, "ActionCooldown"
								end
								if type(bE.Blocking) == "table" and bE.Blocking.Block then
									return _F, "Blocking"
								end
								local bI = _tn(bE.Paralyze)
								if bI and bI > 0 then
									return _F, "Paralyze"
								end
							end
							local bF = bo(bc)
							if bF then
								for _, bG in _ip({
									"Stun",
									"Stunned",
									"ActionStun",
									"Ragdoll",
									"Ragdolled",
									"Knocked",
									"Downed",
									"Paralyze",
								}) do
									local bH = bF:GetAttribute(bG)
									if bH == _T or (type(bH) == "number" and bH > 0) then
										return _F, bG
									end
								end
							end
							return _T, "Ready"
						end
						local function bE(bF)
							if not bF or _tf(bF) ~= "Instance" then
								return nil
							end
							return bF:GetAttribute("NPCID") or bF:GetAttribute("npcId") or bF:GetAttribute("NpcName")
						end
						local function bF(bG)
							if type(bG) ~= "string" or #bG == 0 then
								return nil
							end
							local bH = bo(bc)
							local bp = bc and bc:FindFirstChild("Backpack")
							local bI = bG:lower()
							for _, bJ in _ip({ bH, bp }) do
								if bJ then
									local bK = bJ:FindFirstChild(bG)
									if bK and bK:IsA("Tool") then
										return bK
									end
									for _, bL in _ip(bJ:GetChildren()) do
										if bL:IsA("Tool") and bL.Name:lower():find(bI, 1, _T) then
											return bL
										end
									end
								end
							end
							return nil
						end
						local function bG()
							local bH = bo(bc)
							local bp = bc and bc:FindFirstChild("Backpack")
							for _, bI in _ip({ bH, bp }) do
								if bI then
									for _, bJ in _ip(bI:GetChildren()) do
										if bJ:IsA("Tool") and bJ.Name:lower():find("roadwork", 1, _T) then
											return bJ
										end
									end
								end
							end
							return nil
						end
						local function bH()
							local bI = bo(bc)
							local bp = bc and bc:FindFirstChild("Backpack")
							for _, bJ in _ip({ bI, bp }) do
								if bJ then
									for _, bK in _ip(bJ:GetChildren()) do
										if bK:IsA("Tool") then
											if bK:GetAttribute("CombatTool") or bK:GetAttribute("SkillTool") then
												return bK
											end
											local bL = bK.Name:lower()
											if
												bL == "combat"
												or bL == "fist"
												or bL == "fists"
												or bL:find("style", 1, _T)
											then
												return bK
											end
										end
									end
								end
							end
							return nil
						end
						local function bI(bJ)
							if not bJ or not bJ:IsA("Tool") then
								return _F
							end
							local bK = bo(bc)
							local bL = br(bc)
							if not bK or not bL then
								return _F
							end
							if bJ.Parent == bK then
								return _T
							end
							local ok = _pc(function()
								bL:EquipTool(bJ)
							end)
							if ok then
								_tkw(0.05)
							end
							return bJ.Parent == bK
						end
						local function bJ()
							local bK = bo(bc)
							if not bK then
								return _F
							end
							for _, bL in _ip(bK:GetChildren()) do
								local bM = bL.Name:lower()
								if bM:find("crate", 1, _T) or bM:find("box", 1, _T) or bM:find("package", 1, _T) then
									return _T, bL
								end
								if bL:GetAttribute("Crate") or bL:GetAttribute("DeliveryItem") then
									return _T, bL
								end
							end
							return _F, nil
						end
						bv()
						bj.GetCharacter = bo
						bj.GetRoot = bq
						bj.GetHumanoid = br
						bj.GetAnimator = bs
						bj.IsAlive = bt
						bj.GetReplicaData = bw
						bj.ProbeReplicaController = bu
						bj.ReadStat = bx
						bj.GetCash = by
						bj.GetBank = bz
						bj.GetHunger = bA
						bj.GetStamina = bB
						bj.GetInventoryAmount = bC
						bj.CanPerformAction = bD
						bj.GetEntityNpcId = bE
						bj.FindToolByName = bF
						bj.FindRoadworkTool = bG
						bj.FindCombatOrSkillTool = bH
						bj.EquipTool = bI
						bj.HasCarriedCrate = bJ
						_tin(S.UnloadHooks, function()
							for _, bK in _ip(bn.localConns) do
								if bK and bK.Disconnect then
									_pc(function()
										bK:Disconnect()
									end)
								end
							end
							table.clear(bn.localConns)
						end)
					end
					do
						local bn = nil
						local bo = nil
						local function bq()
							if bn then
								_pc(function()
									bn:Disconnect()
								end)
								bn = nil
							end
							if type(aW.cancelTween) == "function" then
								_pc(aW.cancelTween)
							end
						end
						local function br(bs)
							if not bs then
								return nil
							end
							local t = _tf(bs)
							if t == "CFrame" then
								return bs
							elseif t == "Vector3" then
								return _cf(bs)
							elseif t == "Instance" then
								if bs:IsA("Player") then
									local r = bj.GetRoot(bs)
									return r and r.CFrame or nil
								elseif bs:IsA("BasePart") then
									return bs.CFrame
								elseif bs:IsA("Attachment") then
									return bs.WorldCFrame
								elseif bs:IsA("Model") then
									local bt = bs.PrimaryPart or bs:FindFirstChild("Center")
									if bt and bt:IsA("BasePart") then
										return bt.CFrame
									end
									local ok, bu = _pc(bs.GetPivot, bs)
									if ok and _tf(bu) == "CFrame" then
										return bu
									end
									local bp = bs:FindFirstChildWhichIsA("BasePart", _T)
									return bp and bp.CFrame or nil
								else
									local bp = bs:FindFirstChildWhichIsA("BasePart", _T)
									return bp and bp.CFrame or nil
								end
							end
							return nil
						end
						local function bs(bt)
							if _tf(bt) == "Vector3" then
								return bt
							end
							if type(bt) == "string" then
								local x, y, z = bt:match("^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
								if x and y and z then
									return _vn(_tn(x), _tn(y), _tn(z))
								end
							end
							local cf = br(bt)
							return cf and cf.Position or nil
						end
						local function bt(bu, bv, bw, bx, by)
							if not bu or not bv or not bv:IsA("BasePart") then
								return _F
							end
							local bz = bv.CFrame:PointToObjectSpace(bu)
							local sz = bv.Size
							local hx = (sz.X * 0.5) + (bw or 3)
							local hy = (sz.Y * 0.5) + (bx or 6)
							local hz = (sz.Z * 0.5) + (by or 3)
							return _ma(bz.X) <= hx and _ma(bz.Y) <= hy and _ma(bz.Z) <= hz
						end
						local function bu(bv)
							if not bv or _tf(bv) ~= "Instance" then
								return _F
							end
							local bw = bc and bc.UserId or 0
							for _, bx in _ip({ "UserId", "PlayerId", "Owner", "OccupiedBy", "UsingPlayerId", "Occupant" }) do
								local by = bv:GetAttribute(bx)
								local bz = _tn(by)
								if bz and bz ~= 0 and bz ~= bw then
									return _T
								end
								if type(by) == "string" and #by > 0 and bc and by ~= bc.Name then
									return _T
								end
							end
							if bv:GetAttribute("InUse") == _T or bv:GetAttribute("Occupied") == _T then
								local bx = bv:GetAttribute("Owner") or bv:GetAttribute("UserId")
								if bx == nil or (_tn(bx) ~= bw and bx ~= (bc and bc.Name)) then
									return _T
								end
							end
							local bx = bs(bv)
							if bx then
								for _, by in _ip(a4:GetPlayers()) do
									if by ~= bc then
										local bz = bj.GetRoot(by)
										local bA = bj.GetCharacter(by)
										if bz and (bz.Position - bx).Magnitude <= 5.5 then
											local bB = bA and bA:GetAttribute("Training")
											if bB ~= nil and bB ~= _F and bB ~= "" then
												return _T
											end
										end
									end
								end
							end
							return _F
						end
						local function bv()
							return workspace:FindFirstChild("Trainings")
								or workspace:FindFirstChild("Stations")
								or (
									workspace:FindFirstChild("Map")
									and (
										workspace.Map:FindFirstChild("Trainings")
										or workspace.Map:FindFirstChild("Stations")
									)
								)
						end
						local function bw()
							return workspace:FindFirstChild("Regions")
								or (workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Regions"))
						end
						local function bx()
							local by = workspace:FindFirstChild("Map") or workspace:FindFirstChild("World")
							if by then
								local p = by:FindFirstChild("Purchases") or by:FindFirstChild("Shops")
								if p then
									return p
								end
							end
							return workspace:FindFirstChild("Purchases")
						end
						local function by()
							if bo and bo.Parent then
								return bo
							end
							local bz = bw()
							if bz then
								local bA = bz:FindFirstChild("Champion's GYM") or bz:FindFirstChild("Champions GYM")
								if bA then
									bo = bA
									return bA
								end
							end
							local bA = workspace:FindFirstChild("Champion's GYM", _T)
							if bA then
								bo = bA
							end
							return bo
						end
						local function bz()
							local rw = workspace:FindFirstChild("Roadworks")
							if not rw then
								return nil
							end
							return rw:FindFirstChild("GYM") or rw:FindFirstChildWhichIsA("Folder")
						end
						local function bA()
							local bB = workspace:FindFirstChild("Map") or workspace:FindFirstChild("World")
							if bB then
								local j = bB:FindFirstChild("Jobs")
								if j then
									return j
								end
							end
							return workspace:FindFirstChild("Jobs")
						end
						local function bB(bC, bD, bE)
							local bF = bj.GetRoot(bc)
							if not bF then
								return nil, math.huge
							end
							local bG = bv()
							local bH, bI = nil, math.huge
							local bJ, bK = nil, math.huge
							local function bL(bM)
								if not (bM:IsA("Model") or bM:IsA("BasePart")) then
									return
								end
								local bN = bs(bM)
								if not bN then
									return
								end
								local bO = (bN - bF.Position).Magnitude
								if bO < bK then
									bK = bO
									bJ = bM
								end
								if not bu(bM) and bO < bI then
									bI = bO
									bH = bM
								end
							end
							if bG then
								for _, bM in _ip(bC or {}) do
									local bN = bG:FindFirstChild(bM)
									if bN then
										for _, bO in _ip(bN:GetChildren()) do
											bL(bO)
										end
									end
								end
							end
							if not bJ and bD then
								for _, bM in _ip(workspace:GetDescendants()) do
									if bM:IsA("Model") or bM:IsA("BasePart") then
										local bN = bM.Name:lower()
										for _, kw in _ip(bD) do
											if bN:find(kw:lower(), 1, _T) then
												bL(bM)
												break
											end
										end
									end
								end
							end
							if bE and bH then
								return bH, bI
							end
							return bJ, bK
						end
						local function bC(bD)
							if type(bD) ~= "string" or #bD == 0 then
								return nil
							end
							for _, bE in _ip({ bv(), bw() }) do
								if bE then
									local bF = bE:FindFirstChild(bD)
									if bF then
										if bF:IsA("BasePart") then
											return bF
										end
										local bp = bF:FindFirstChildWhichIsA("BasePart", _T)
										if bp then
											return bp
										end
									end
								end
							end
							return nil
						end
						local function bD(bE)
							local bF = bj.GetRoot(bc)
							local bG = bx()
							local bH = _ts(bE or ""):lower()
							local bI, bJ = nil, math.huge
							local bK = bG or workspace
							for _, bL in _ip(bK:GetDescendants()) do
								if bL:IsA("Model") or bL:IsA("BasePart") then
									if bL.Name:lower():find(bH, 1, _T) then
										local bM = bs(bL)
										if bM then
											local d = bF and (bM - bF.Position).Magnitude or 0
											if d < bJ then
												bJ = d
												bI = bL
											end
										end
									end
								end
							end
							return bI, bJ
						end
						local function bE(bF, bG)
							bG = bG or {}
							local bH = bj.GetRoot(bc)
							if not bH then
								return _F
							end
							local bI = bs(bF)
							if not bI then
								return _F
							end
							local bJ = bG.offset or _vn(0, 3, 0)
							local bK = bI + bJ
							local bL = (bK - bH.Position).Magnitude
							if bL <= (bG.snapDistance or 8) then
								bH.CFrame = _cf(bK) * bH.CFrame.Rotation
								bH.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							bq()
							local bM = _mx(_tn(bG.speed) or _tn(aZ.TweenSpeed) or 120, 20)
							local bN = _mc(bL / bM, 0.05, bG.maxDuration or 10)
							local bO = bH.Position
							local bP = os.clock()
							local bQ = _F
							local bR = _F
							bn = a6.Heartbeat:Connect(function()
								if S.Unloaded or aX.Unloaded then
									bQ = _T
									bq()
									return
								end
								if bG.stopCheck and bG.stopCheck() then
									bQ = _T
									bq()
									return
								end
								local bS = bj.GetRoot(bc)
								if not bS or not bS.Parent then
									bQ = _T
									bq()
									return
								end
								local bT = _mn((os.clock() - bP) / bN, 1)
								bS.CFrame = _cf(bO:Lerp(bK, bT)) * bS.CFrame.Rotation
								bS.AssemblyLinearVelocity = _V3.zero
								if bT >= 1 then
									bR = _T
									bQ = _T
									bq()
								end
							end)
							local bS = os.clock() + bN + 1.5
							while not bQ and os.clock() < bS and not S.Unloaded and not aX.Unloaded do
								_tkw(0.03)
							end
							if not bQ then
								bq()
							end
							return bR
						end
						local function bF(bG)
							local bH = bj.GetRoot(bc)
							if not bH or not bG or _tf(bG) ~= "Instance" then
								return _F
							end
							local bI = bG:IsA("BasePart") and bG or bG:FindFirstChildWhichIsA("BasePart", _T)
							if not bI then
								return _F
							end
							local bJ = bk("firetouchinterest")
							if type(bJ) == "function" then
								_pc(bJ, bH, bI, 0)
								_tkw(0.04)
								_pc(bJ, bH, bI, 1)
								return _T
							end
							return _F
						end
						local function bG(bH)
							if not bH or _tf(bH) ~= "Instance" then
								return _F
							end
							local bI = bH:IsA("ProximityPrompt") and bH
								or bH:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bI then
								return _F
							end
							local bJ = bk("fireproximityprompt")
							if type(bJ) == "function" then
								local ok = _pc(bJ, bI)
								return ok
							end
							return _F
						end
						local function bH(bI)
							if not bI or _tf(bI) ~= "Instance" then
								return _F
							end
							local cd = bI:IsA("ClickDetector") and bI or bI:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local bJ = bk("fireclickdetector")
							if type(bJ) == "function" then
								local ok = _pc(bJ, cd)
								return ok
							end
							return _F
						end
						local function bI(bJ)
							if not bJ then
								return _F
							end
							if bG(bJ) then
								return _T
							end
							if bH(bJ) then
								return _T
							end
							return bF(bJ)
						end
						bj.CancelSmoothTravel = bq
						bj.ResolveWorldCFrame = br
						bj.ResolveWorldPosition = bs
						bj.IsPointInPartBounds = bt
						bj.IsStationOccupied = bu
						bj.GetTrainingsFolder = bv
						bj.GetRegionsFolder = bw
						bj.GetPurchasesFolder = bx
						bj.GetChampionsGym = by
						bj.GetRoadworksGymFolder = bz
						bj.GetJobsFolder = bA
						bj.FindNearestStation = bB
						bj.FindRegionOrTrainingTarget = bC
						bj.FindNearestShopPad = bD
						bj.SmoothTravelTo = bE
						bj.TouchTarget = bF
						bj.TriggerPrompt = bG
						bj.TriggerClick = bH
						bj.InteractWithObject = bI
						_tin(S.UnloadHooks, function()
							bq()
							bo = nil
						end)
					end
					do
						local bn = {
							Treadmill = {
								categories = { "Treadmills", "Treadmill" },
								keywords = { "Treadmill" },
								statArg = function()
									return aZ.TreadmillStat or "UpperMuscle"
								end,
							},
							Squat = {
								categories = { "SquatRacks", "Squat" },
								keywords = { "Squat", "SquatRack" },
								statArg = function()
									return "LowerMuscle"
								end,
							},
							Bench = {
								categories = { "Benches", "Bench", "BenchPress" },
								keywords = { "Bench", "BenchPress" },
								statArg = function()
									return "UpperMuscle"
								end,
							},
							Pullup = {
								categories = { "Pullups", "Pull-ups", "Pullup" },
								keywords = { "Pullup", "Pull-up", "PullUp" },
								statArg = function()
									return "UpperMuscle"
								end,
							},
							Pushup = {
								categories = { "Pushups", "Pushup", "Mats" },
								keywords = { "Pushup", "Push-up", "TrainingMat" },
								statArg = function()
									return "UpperMuscle"
								end,
							},
							Weights = {
								categories = { "Weights", "Dumbbells", "Barbells" },
								keywords = { "Dumbbell", "Barbell", "Weight" },
								statArg = function()
									return aZ.AutoWeightsStat or "UpperMuscle"
								end,
							},
							Striking = {
								categories = { "PunchingBags", "Striking", "Bags" },
								keywords = { "PunchingBag", "HeavyBag", "Sandbag", "Punching", "Striking" },
								statArg = function()
									return "StrikingSpeed"
								end,
							},
						}
						local bo = { "Treadmill", "Squat", "Bench", "Pullup" }
						local bq = {
							activeStation = "Idle",
							statusText = "Idle",
							repsCompleted = 0,
							roadworkLaps = 0,
							rotIndex = 1,
							nextCycleAt = 0,
							lastMacroSyncAt = 0,
							lastMinigameActAt = 0,
							lastStrikeAt = 0,
							lastPushupAt = 0,
							lastWeightsAt = 0,
							lastBarrierEnforceAt = 0,
							barrierScanTick = 0,
							roadworkRunning = _F,
							stationStatusLabel = nil,
						}
						local br = {
							E = Enum.KeyCode.E,
							Q = Enum.KeyCode.Q,
							R = Enum.KeyCode.R,
							F = Enum.KeyCode.F,
							W = Enum.KeyCode.W,
							A = Enum.KeyCode.A,
							S = Enum.KeyCode.S,
							D = Enum.KeyCode.D,
							Z = Enum.KeyCode.Z,
							X = Enum.KeyCode.X,
							C = Enum.KeyCode.C,
							V = Enum.KeyCode.V,
							SPACE = Enum.KeyCode.Space,
							[" "] = Enum.KeyCode.Space,
							ONE = Enum.KeyCode.One,
							["1"] = Enum.KeyCode.One,
							["2"] = Enum.KeyCode.Two,
							["3"] = Enum.KeyCode.Three,
							["4"] = Enum.KeyCode.Four,
						}
						local function bs(bt, bu)
							if not bt or not a_ then
								return _F
							end
							if type(a_.SendKeyEvent) ~= "function" then
								return _F
							end
							_tks(function()
								_pc(function()
									a_:SendKeyEvent(_T, bt, _F, game)
									_tkw(_mx((bu or 30) / 1000, 0.02))
									a_:SendKeyEvent(_F, bt, _F, game)
								end)
							end)
							return _T
						end
						local function bt(x, y)
							if not a_ or type(a_.SendMouseButtonEvent) ~= "function" then
								return _F
							end
							_tks(function()
								_pc(function()
									a_:SendMouseButtonEvent(x or 0, y or 0, 0, _T, game, 1)
									_tkw(0.03)
									a_:SendMouseButtonEvent(x or 0, y or 0, 0, _F, game, 1)
								end)
							end)
							return _T
						end
						local function bu(bv)
							local bw = bj.GetReplicaData()
							if type(bw) ~= "table" then
								return _F
							end
							local gp = bw.Gamepass
							if type(gp) ~= "table" then
								return _F
							end
							if bv then
								if type(gp.AutoMacro) ~= "table" then
									gp.AutoMacro = {}
								end
								gp.AutoMacro.Active = _T
								gp.AutoMacro.Enabled = _T
								return _T
							else
								if type(gp.AutoMacro) == "table" then
									gp.AutoMacro.Enabled = _F
								end
								return _T
							end
						end
						local function bv()
							local bw = aX and aX.Options and aX.Options.AsuraAutoMacro
							if bw and bw.Value then
								return _T
							end
							if aZ.AutoMacro then
								return _T
							end
							return aZ.AutoTreadmill
								or aZ.AutoSquat
								or aZ.AutoBench
								or aZ.AutoPullup
								or aZ.TrainAll
								or aZ.AutoStriking
								or aZ.AutoPushup
								or aZ.AutoWeights
						end
						local function bw()
							if not aZ.AutoMinigame and not aZ.AutoMacro then
								return _F
							end
							local pg = bc and bc:FindFirstChild("PlayerGui")
							if not pg then
								return _F
							end
							local bx = os.clock()
							local by = _mx(0.06, (_tn(aZ.MinigameJitterMs) or 25) / 1000)
							if (bx - bq.lastMinigameActAt) < by then
								return _F
							end
							for _, bz in _ip(pg:GetChildren()) do
								if bz:IsA("ScreenGui") and bz.Enabled then
									local bA = bz.Name:lower()
									local bB = bA:find("train", 1, _T)
										or bA:find("minigame", 1, _T)
										or bA:find("macro", 1, _T)
										or bA:find("treadmill", 1, _T)
										or bA:find("workout", 1, _T)
										or bA:find("rhythm", 1, _T)
										or bA:find("bar", 1, _T)
									if bB then
										local bC, bD = nil, nil
										for _, bE in _ip(bz:GetDescendants()) do
											if bE:IsA("GuiObject") and bE.Visible then
												local bF = bE.Name:lower()
												if
													bF:find("cursor", 1, _T)
													or bF:find("indicator", 1, _T)
													or bF:find("marker", 1, _T)
													or bF:find("needle", 1, _T)
													or bF:find("slider", 1, _T)
												then
													bC = bE
												elseif
													bF:find("zone", 1, _T)
													or bF:find("target", 1, _T)
													or bF:find("green", 1, _T)
													or bF:find("sweet", 1, _T)
													or bF:find("hit", 1, _T)
												then
													bD = bE
												elseif
													(bE:IsA("TextLabel") or bE:IsA("TextButton"))
													and #bE.Text >= 1
													and #bE.Text <= 6
												then
													local bG = br[bE.Text:upper():gsub("%s+", "")]
													if bG then
														bq.lastMinigameActAt = bx
														bs(bG, 35)
														bq.repsCompleted += 1
														return _T
													end
												end
											end
										end
										if bC and bD then
											local bE = bC.AbsolutePosition
											local bF = bC.AbsoluteSize
											local bG = bD.AbsolutePosition
											local bH = bD.AbsoluteSize
											local bI = bE.X + bF.X * 0.5
											local bJ = bE.Y + bF.Y * 0.5
											local bK = (_tn(aZ.RhythmLeadMs) or 18) * 0.25
											local bL = bI >= (bG.X - bK) and bI <= (bG.X + bH.X + bK)
											local bM = bJ >= (bG.Y - bK) and bJ <= (bG.Y + bH.Y + bK)
											if bL and bM then
												bq.lastMinigameActAt = bx
												if aZ.MinigameMode == "Click" then
													bt(bI, bJ)
												else
													bs(Enum.KeyCode.Space, 30)
												end
												bq.repsCompleted += 1
												return _T
											end
										end
									end
								end
							end
							return _F
						end
						local function bx(by)
							local bz = bn[by]
							local bA = bz and bz.statArg() or (aZ.TreadmillStat or "UpperMuscle")
							if by == "Treadmill" then
								aW.fireRemote("InventoryEvent", { "Treadmill", bA })
							elseif by == "Striking" then
								aW.fireRemote("Combat", "M1")
							elseif by == "Pushup" or by == "Weights" then
								aW.fireRemote("InventoryEvent", { "Combat", by, bA })
								aW.fireRemote("Train", by, bA)
							else
								aW.fireRemote("InventoryEvent", { "Combat", by, bA })
							end
						end
						local function by(bz)
							if not bj.IsAlive(bc) then
								bq.statusText = "Waiting for character"
								return _F
							end
							if bj.ShouldAutoEat and bj.ShouldAutoEat() then
								bq.statusText = "Paused (eating)"
								return _F
							end
							if bj.IsStaminaLow and bj.IsStaminaLow() then
								bq.statusText = "Paused (recovering stamina)"
								return _F
							end
							local bA, bB = bj.CanPerformAction()
							if not bA then
								bq.statusText = "Paused (" .. _ts(bB) .. ")"
								return _F
							end
							local bC = bn[bz]
							if not bC then
								return _F
							end
							local bD, bE = bj.FindNearestStation(bC.categories, bC.keywords, aZ.SkipOccupiedStations)
							if not bD then
								local bF = bj.FindRegionOrTrainingTarget(bz)
								if bF then
									bD = bF
									bE = 0
								end
							end
							if not bD then
								bq.statusText = bz .. " station not found"
								return _F
							end
							bq.activeStation = bz
							bq.statusText = _sf("Moving to %s (%.0fm)", bz, _tn(bE) or 0)
							local bF = bj.SmoothTravelTo(bD, {
								offset = _vn(0, 2.5, 2),
								stopCheck = function()
									return aZ.IsEating == _T
								end,
							})
							if not bF and bE and bE > 20 then
								return _F
							end
							bj.InteractWithObject(bD)
							bx(bz)
							bq.repsCompleted += 1
							bq.statusText = _sf("Currently Training: %s", bz)
							return _T
						end
						local function bz()
							if not aZ.AutoStriking or aZ.IsEating then
								return
							end
							local bA = os.clock()
							local bB = _mx((_tn(aZ.StrikeCadenceMs) or 340) / 1000, 0.12)
							if (bA - bq.lastStrikeAt) < bB then
								return
							end
							if not bj.IsAlive(bc) then
								return
							end
							if bj.IsStaminaLow and bj.IsStaminaLow() then
								bq.statusText = "Striking paused (low stamina)"
								return
							end
							local bC = bj.CanPerformAction()
							if not bC then
								return
							end
							bq.lastStrikeAt = bA
							local bD = bj.FindCombatOrSkillTool()
							if bD then
								bj.EquipTool(bD)
							end
							local bE = bn.Striking
							local bF, bG = bj.FindNearestStation(bE.categories, bE.keywords, _F)
							if not bF then
								return
							end
							local bH = bj.ResolveWorldPosition(bF)
							local bI = bj.GetRoot(bc)
							if bH and bI then
								if (bH - bI.Position).Magnitude > 6.5 then
									bj.SmoothTravelTo(bH, { offset = _vn(0, 2, 2.5) })
								end
								bI = bj.GetRoot(bc)
								if bI then
									local bJ = _vn(bH.X, bI.Position.Y, bH.Z)
									if (bJ - bI.Position).Magnitude > 0.1 then
										bI.CFrame = _CF.lookAt(bI.Position, bJ)
									end
								end
							end
							aW.fireRemote("Combat", "M1")
							bt(0, 0)
							bq.activeStation = "Striking"
							bq.repsCompleted += 1
							bq.statusText = "Auto-punching nearest bag"
						end
						local function bA()
							if bq.roadworkRunning or aZ.IsEating then
								return _F
							end
							local bB = bj.GetRoadworksGymFolder()
							if not bB then
								bq.statusText = "Roadworks.GYM not found"
								return _F
							end
							local bC = {}
							for _, bD in _ip(bB:GetChildren()) do
								if bD:IsA("BasePart") then
									local bE = _tn(bD.Name)
									if bE then
										bC[bE] = bD
									end
								end
							end
							if not bC[1] then
								return _F
							end
							bq.roadworkRunning = _T
							a1("RoadworkDeep", function()
								if aZ.RoadworkEquipTool then
									local bD = bj.FindRoadworkTool()
									if bD then
										bj.EquipTool(bD)
									end
								end
								aW.fireRemote(
									"InventoryEvent",
									{
										"Combat",
										aZ.RoadworkStat or "LowerMuscle",
										"Roadwork",
										"Squat",
										"Roadwork Training",
										"",
										"",
										"",
										"",
									}
								)
								for i = 1, 10 do
									if not aZ.AutoRoadwork or S.Unloaded or aX.Unloaded or aZ.IsEating then
										break
									end
									local cp = bC[i]
									if cp and cp.Parent then
										bq.activeStation = "Roadwork"
										bq.statusText = _sf("Roadwork checkpoint %d/10", i)
										bj.SmoothTravelTo(cp, {
											offset = _vn(0, 3, 0),
											stopCheck = function()
												return not aZ.AutoRoadwork or aZ.IsEating
											end,
										})
										bj.TouchTarget(cp)
										local bD = _mx(_tn(aZ.RoadworkPace) or 0.45, 0.1)
										_tkw(bD)
										if aZ.RoadworkVerifyAttr and i > 1 then
											local bE = bj.GetCharacter(bc)
											if bE and bE:GetAttribute("Training") ~= "Roadwork" then
												break
											end
										end
									end
								end
								bq.roadworkLaps += 1
							end)
							bq.roadworkRunning = _F
							return _T
						end
						local function bB(bC)
							local bD = bj.GetChampionsGym()
							if bC or not next(aZ.OrigBarrierState) then
								local bE = bD or workspace
								for _, bF in _ip(bE:GetDescendants()) do
									if bF:IsA("BasePart") then
										local bG = bF.Name:lower()
										local bH = bF.Parent and bF.Parent.Name:lower() or ""
										if
											bG:find("barrier", 1, _T)
											or (bH:find("champion", 1, _T) and bG:find("door", 1, _T))
										then
											if aZ.OrigBarrierState[bF] == nil then
												aZ.OrigBarrierState[bF] =
													{ CanCollide = bF.CanCollide, Transparency = bF.Transparency }
											end
											bF.CanCollide = _F
											bF.Transparency = 0.75
										end
									end
								end
							else
								for bE in _pr(aZ.OrigBarrierState) do
									if bE and bE.Parent then
										if bE.CanCollide then
											bE.CanCollide = _F
										end
										if bE.Transparency < 0.7 then
											bE.Transparency = 0.75
										end
									else
										aZ.OrigBarrierState[bE] = nil
									end
								end
							end
						end
						local function bC()
							for bD, bE in _pr(aZ.OrigBarrierState) do
								if bD and bD.Parent then
									_pc(function()
										bD.CanCollide = bE.CanCollide
										bD.Transparency = bE.Transparency
									end)
								end
							end
							aZ.OrigBarrierState = {}
						end
						local function bD()
							local bE = os.clock()
							if (bE - bq.lastMacroSyncAt) >= 2.0 then
								bq.lastMacroSyncAt = bE
								bu(bv())
							end
							bw()
							if aZ.NoBarrierGym then
								if (bE - bq.lastBarrierEnforceAt) >= 0.5 then
									bq.lastBarrierEnforceAt = bE
									local bF = (bq.barrierScanTick % 20) == 0
									bq.barrierScanTick += 1
									bB(bF)
								end
							end
							if aZ.AutoPushup and not aZ.IsEating and (bE - bq.lastPushupAt) >= 1.6 then
								bq.lastPushupAt = bE
								by("Pushup")
							end
							if aZ.AutoWeights and not aZ.IsEating and (bE - bq.lastWeightsAt) >= 1.6 then
								bq.lastWeightsAt = bE
								by("Weights")
							end
							if aZ.AutoStriking then
								bz()
							end
						end
						_tin(S.StepHooks, { name = "TrainingMacroAndStationsStep", fn = bD })
						_tin(S.UnloadHooks, function()
							bu(_F)
							bC()
							bq.roadworkRunning = _F
						end)
						bj.TrainTracker = bq
						bj.SetAutoMacroGamepass = bu
						bj.ScanAndSolveMinigameUI = bw
						bj.ExecuteStationTraining = by
						bj.StepAutoStriking = bz
						bj.RunRoadworkRouteDeep = bA
						bj.EnforceGymBarriersOnce = bB
						bj.RestoreGymBarriers = bC
						bj.RotationOrder = bo
					end
					do
						local bn = {
							{ name = "Burger", shop = "Burger" },
							{ name = "Chicken", shop = "Chicken" },
							{ name = "Protein Shake", shop = "Protein Shake" },
						}
						local bo = {
							staminaPaused = _F,
							lastStockAt = 0,
							lastEatCheckAt = 0,
							totalEaten = 0,
							statusText = "Hunger OK",
						}
						local function bq()
							if not aZ.StaminaGuard then
								bo.staminaPaused = _F
								return _F
							end
							local _, _, br = bj.GetStamina()
							local bs = _tn(aZ.MinStaminaPct) or 18
							local bt = _mx(_tn(aZ.ResumeStaminaPct) or 55, bs + 5)
							if bo.staminaPaused then
								if br >= bt then
									bo.staminaPaused = _F
									return _F
								end
								return _T
							elseif br <= bs then
								bo.staminaPaused = _T
								return _T
							end
							return _F
						end
						local function br()
							if aZ.IsEating then
								return _T
							end
							if not aZ.AutoEat then
								return _F
							end
							local bs = bj.GetHunger()
							local bt = _tn(aZ.EatThreshold) or 30
							return bs <= bt
						end
						local function bs(bt)
							local bu = _tn(bt) or _tn(aZ.MaxFoodStockPerItem) or 5
							local bv = 0
							for _, bw in _ip(bn) do
								if S.Unloaded or aX.Unloaded then
									break
								end
								local bx = bj.GetInventoryAmount(bw.name)
								if bx < bu then
									local by = bj.FindNearestShopPad(bw.shop)
									if by then
										bj.SmoothTravelTo(by, { offset = _vn(0, 2, 2) })
										for _ = 1, _mx(1, bu - bx) do
											if S.Unloaded or aX.Unloaded then
												break
											end
											bj.InteractWithObject(by)
											aW.fireRemote("Purchase", bw.name)
											aW.fireRemote("BuyItem", bw.name)
											bv += 1
											_tkw(0.15)
											if bj.GetInventoryAmount(bw.name) >= bu then
												break
											end
										end
									else
										aW.fireRemote("Purchase", bw.name)
										aW.fireRemote("BuyItem", bw.name)
									end
								end
							end
							bo.lastStockAt = os.clock()
							return bv
						end
						local function bt(bu)
							if aZ.IsEating then
								return _F
							end
							local bv = _mc(_tn(bu) or _tn(aZ.EatTargetPct) or 95, 20, 100)
							if bj.GetHunger() >= bv then
								return _F
							end
							aZ.IsEating = _T
							bo.statusText = "Eating to " .. _ts(bv) .. "%"
							local bw = _F
							a1("DeepEatSequence", function()
								local bx = {}
								local by = aZ.SelectedFood or "Burger"
								_tin(bx, by)
								for _, bz in _ip(bn) do
									if bz.name ~= by then
										_tin(bx, bz.name)
									end
								end
								local function bz()
									for _, bA in _ip(bx) do
										if bj.GetHunger() >= bv or S.Unloaded or aX.Unloaded then
											return
										end
										local bB = bj.GetInventoryAmount(bA)
										local bC = bj.FindToolByName(bA)
										if bB > 0 or bC then
											if not bC then
												aW.fireRemote("InventoryEvent", { "Equip", bA })
												_tkw(0.2)
												bC = bj.FindToolByName(bA)
											end
											if bC and bj.EquipTool(bC) then
												_pc(function()
													bC:Activate()
												end)
												bw = _T
												bo.totalEaten += 1
												_tkw(0.65)
											end
										end
									end
								end
								bz()
								if bj.GetHunger() < bv and aZ.AutoBuyFood then
									bs(aZ.MaxFoodStockPerItem)
									bz()
								end
							end)
							aZ.IsEating = _F
							bo.statusText = _sf("Hunger: %.0f%%", bj.GetHunger())
							return bw
						end
						local function bu()
							local bv = os.clock()
							if (bv - bo.lastEatCheckAt) < 1.5 then
								return
							end
							bo.lastEatCheckAt = bv
							bq()
							if aZ.AutoEat and not aZ.IsEating then
								local bw = bj.GetHunger()
								local bx = _tn(aZ.EatThreshold) or 30
								if bw <= bx then
									_tks(bt, aZ.EatTargetPct or 95)
								else
									bo.statusText = _sf("Hunger: %.0f%%", bw)
								end
							end
						end
						_tin(S.StepHooks, { name = "FoodAndStaminaGuardStep", fn = bu })
						_tin(S.UnloadHooks, function()
							aZ.IsEating = _F
							bo.staminaPaused = _F
						end)
						bj.FoodState = bo
						bj.IsStaminaLow = bq
						bj.ShouldAutoEat = br
						bj.StockFoodDeep = bs
						bj.ExecuteEatSequence = bt
					end
					do
						local bn = "rbxassetid://13368457704"
						local bo = {
							isBlocking = _F,
							lastBlockAt = 0,
							lastCounterAt = 0,
							lastSparAt = 0,
							lastThreatAt = 0,
							threatDetected = 0,
							sprintTrack = nil,
							sprintTrackHum = nil,
							dashHooked = _F,
							oldNamecall = nil,
							charConn = nil,
							statusText = "Combat Idle",
						}
						local bq = {
							"punch",
							"kick",
							"slash",
							"swing",
							"jab",
							"hook",
							"uppercut",
							"combo",
							"m1",
							"m2",
							"heavy",
							"strike",
							"attack",
						}
						local function br(bs)
							local bt = bs == _T
							if bt == bo.isBlocking then
								return
							end
							local bu = bj.GetCharacter(bc)
							local bv = bj.GetRoot(bc)
							if bt and (not bu or not bv) then
								return
							end
							bo.isBlocking = bt
							aW.fireRemote("Block", bt)
						end
						local function bs()
							if bo.dashHooked then
								return _T
							end
							local bt = bk("hookmetamethod")
							local bu = bk("getnamecallmethod")
							local cc = bk("checkcaller")
							local bv = bk("newcclosure")
							if type(bt) ~= "function" or type(bu) ~= "function" then
								return _F
							end
							bo.dashHooked = _T
							aZ.HookInstalled = _T
							local ok = _pc(function()
								local bw = function(self, ...)
									local bx = bu()
									if aZ.AntiKick and bx == "Kick" and self == bc then
										return nil
									end
									if aZ.NoDashDrain and (not cc or not cc()) then
										if bx == "InvokeServer" then
											local by = { ... }
											local bz = _ts(by[1] or ""):lower()
											if bz:find("dash", 1, _T) or bz:find("stamina", 1, _T) then
												local bA = bj.GetCharacter(bc)
												local bB = bA and bA:GetAttribute("DashDistance")
												return bB or 45
											end
										elseif bx == "FireServer" then
											local by = { ... }
											local bz = _ts(by[1] or ""):lower()
											if
												(bz:find("dash", 1, _T) or bz:find("stamina", 1, _T))
												and by[2] == "Start"
												and by[3] == _T
											then
												return nil
											end
										end
									end
									return bo.oldNamecall(self, ...)
								end
								bo.oldNamecall = bt(game, "__namecall", type(bv) == "function" and bv(bw) or bw)
							end)
							if not ok then
								bo.dashHooked = _F
							end
							return bo.dashHooked
						end
						local function bt()
							if not bo.dashHooked then
								return
							end
							local bu = bk("hookmetamethod")
							if type(bu) == "function" and type(bo.oldNamecall) == "function" then
								_pc(bu, game, "__namecall", bo.oldNamecall)
							end
							bo.dashHooked = _F
							bo.oldNamecall = nil
						end
						local function bu()
							local bv = bj.GetHumanoid(bc)
							if not bv then
								return nil
							end
							if bo.sprintTrack and bo.sprintTrackHum == bv then
								return bo.sprintTrack
							end
							local bw = bv:FindFirstChildOfClass("Animator") or bv
							local bx = _iw("Animation")
							bx.AnimationId = bn
							local ok, by = _pc(function()
								return bw:LoadAnimation(bx)
							end)
							bx:Destroy()
							if ok and by then
								by.Priority = Enum.AnimationPriority.Movement
								bo.sprintTrack = by
								bo.sprintTrackHum = bv
								return by
							end
							return nil
						end
						local function bv()
							if bo.sprintTrack then
								_pc(function()
									if bo.sprintTrack.IsPlaying then
										bo.sprintTrack:Stop(0.12)
									end
								end)
							end
						end
						local function bw()
							if not aZ.AutoSprint then
								bv()
								return
							end
							if a0 and a0.AutoSprint then
								a2("AutoSprint")
							end
							local bx = bj.GetHumanoid(bc)
							if not bx or not bj.IsAlive(bc) then
								bv()
								return
							end
							local by = bj.CanPerformAction()
							local bz = a7:IsKeyDown(Enum.KeyCode.W)
							local bA = bz or bx.MoveDirection.Magnitude > 0.1
							if by and bz and bA then
								local bB = _mx(_tn(aZ.SprintSpeed) or 45, 24)
								if bx.WalkSpeed < bB then
									bx.WalkSpeed = bB
								end
								if aZ.SprintAnimEnabled then
									local bC = bu()
									if bC and not bC.IsPlaying then
										_pc(function()
											bC:Play(0.1)
										end)
									end
								end
							else
								bv()
							end
						end
						local function bx(by)
							if not by then
								return _F, nil
							end
							for _, bz in _ip({ "Attacking", "Action", "Swinging", "M1", "HeavyAttack", "Combo" }) do
								local v = by:GetAttribute(bz)
								if
									v == _T
									or (type(v) == "string" and #v > 0 and v ~= "Idle" and v ~= "None")
									or (type(v) == "number" and v > 0)
								then
									return _T, bz
								end
							end
							local bz = by:FindFirstChildOfClass("Humanoid")
							local bA = bz and bz:FindFirstChildOfClass("Animator")
							local bB = bA or bz
							if bB and type(bB.GetPlayingAnimationTracks) == "function" then
								local ok, bC = _pc(bB.GetPlayingAnimationTracks, bB)
								if ok and type(bC) == "table" then
									for _, tr in _ip(bC) do
										local bD = tr.Animation and tr.Animation.Name:lower() or ""
										local bE = _ts(tr.Name):lower()
										for _, kw in _ip(bq) do
											if bD:find(kw, 1, _T) or bE:find(kw, 1, _T) then
												if tr.TimePosition < 0.45 then
													return _T, bD ~= "" and bD or bE
												end
											end
										end
									end
								end
							end
							return _F, nil
						end
						local function by(bz, bA)
							if not aZ.PBCheckFacing or not bz or not bA then
								return _T
							end
							local bB = (bA.Position - bz.Position)
							if bB.Magnitude < 0.05 then
								return _T
							end
							local bC = bz.CFrame.LookVector:Dot(bB.Unit)
							return bC >= 0.25
						end
						local function bz()
							if not aZ.AutoPerfectBlock then
								if bo.isBlocking then
									br(_F)
								end
								return
							end
							if a0 and a0.AutoPB then
								a2("AutoPB")
							end
							if not bj.IsAlive(bc) then
								return
							end
							if aZ.PBCheckStun then
								local bA, bB = bj.CanPerformAction()
								if not bA and bB ~= "Blocking" then
									bo.statusText = "PB Paused (" .. _ts(bB) .. ")"
									return
								end
							end
							local bA = bj.GetRoot(bc)
							if not bA then
								return
							end
							local bB = os.clock()
							local bC = _mx((_tn(aZ.PBCooldownMs) or 350) / 1000, 0.15)
							if (bB - bo.lastBlockAt) < bC then
								return
							end
							local bD = _mx(_tn(aZ.PBRange) or 14, 4)
							for _, bE in _ip(a4:GetPlayers()) do
								if bE ~= bc then
									local bF = bj.GetCharacter(bE)
									local bG = bj.GetRoot(bE)
									if bF and bG and (bG.Position - bA.Position).Magnitude <= bD then
										if by(bG, bA) then
											local bH, bI = bx(bF)
											if bH then
												bo.lastBlockAt = bB
												bo.lastThreatAt = bB
												bo.threatDetected += 1
												bo.statusText = _sf("Parrying %s (%s)", bE.DisplayName, _ts(bI))
												local bJ = _mx((_tn(aZ.PBTimingMs) or 180) / 1000, 0.01)
												local bK = _mx((_tn(aZ.PBHoldMs) or 180) / 1000, 0.08)
												_tkd(bJ, function()
													if
														aZ.AutoPerfectBlock
														and not S.Unloaded
														and not aX.Unloaded
														and bj.IsAlive(bc)
													then
														br(_T)
														aZ.PBCount = (_tn(aZ.PBCount) or 0) + 1
														_tkw(bK)
														br(_F)
														if aZ.PBAutoCounter and not S.Unloaded and not aX.Unloaded then
															_tkw(0.05)
															if bj.CanPerformAction() then
																aW.fireRemote("Combat", "M1")
																bo.lastCounterAt = os.clock()
															end
														end
													end
												end)
												return
											end
										end
									end
								end
							end
							if aZ.PBDodgeOnCD and (bB - bo.lastThreatAt) < 0.25 and not bo.isBlocking then
								if bj.CanPerformAction() then
									aW.fireRemote("Dash", "Back")
								end
							end
							bo.statusText = _sf("Watching (%d PB)", _tn(aZ.PBCount) or 0)
						end
						local function bA()
							local bB = bj.GetRoot(bc)
							if not bB then
								return nil, math.huge
							end
							local bC = _mx(_tn(aZ.SparRange) or 18, 6)
							local bD = _ts(aZ.SparTargetName or ""):lower()
							local bE, bF = nil, bC
							for _, bG in _ip(a4:GetPlayers()) do
								if bG ~= bc and bj.IsAlive(bG) then
									local bH = (#bD == 0)
										or bG.Name:lower():find(bD, 1, _T)
										or bG.DisplayName:lower():find(bD, 1, _T)
									if bH then
										local r = bj.GetRoot(bG)
										if r then
											local d = (r.Position - bB.Position).Magnitude
											if d < bF then
												bF = d
												bE = bj.GetCharacter(bG)
											end
										end
									end
								end
							end
							if not bE then
								local bG = workspace:FindFirstChild("NPCs") or workspace:FindFirstChild("Enemies")
								if bG then
									for _, bH in _ip(bG:GetChildren()) do
										if bH:IsA("Model") and bj.GetEntityNpcId(bH) then
											local bI = bH:FindFirstChildOfClass("Humanoid")
											local r = bH:FindFirstChild("HumanoidRootPart")
											if bI and bI.Health > 0 and r then
												local d = (r.Position - bB.Position).Magnitude
												if d < bF then
													bF = d
													bE = bH
												end
											end
										end
									end
								end
							end
							return bE, bF
						end
						local function bB()
							if not aZ.AutoSpar or aZ.IsEating then
								return
							end
							if not bj.IsAlive(bc) then
								return
							end
							if bj.IsStaminaLow and bj.IsStaminaLow() then
								return
							end
							local bC = bj.CanPerformAction()
							if not bC then
								return
							end
							local bD = os.clock()
							local bE = _mx((_tn(aZ.SparCadenceMs) or 420) / 1000, 0.14)
							if (bD - bo.lastSparAt) < bE then
								return
							end
							local bF, bG = bA()
							if not bF then
								return
							end
							local bH = bF:FindFirstChild("HumanoidRootPart")
							local bI = bj.GetRoot(bc)
							if not bH or not bI then
								return
							end
							bo.lastSparAt = bD
							local bJ = bj.FindCombatOrSkillTool()
							if bJ then
								bj.EquipTool(bJ)
							end
							if bG > 6.0 then
								bj.SmoothTravelTo(bH.Position, { offset = _vn(0, 0, -3.5) })
								bI = bj.GetRoot(bc)
							end
							if bI and aZ.SparFaceTarget then
								local bK = _vn(bH.Position.X, bI.Position.Y, bH.Position.Z)
								if (bK - bI.Position).Magnitude > 0.1 then
									bI.CFrame = _CF.lookAt(bI.Position, bK)
								end
							end
							aW.fireRemote("Combat", "M1")
						end
						if bc then
							bo.charConn = bc.CharacterAdded:Connect(function()
								bo.sprintTrack = nil
								bo.sprintTrackHum = nil
								bo.isBlocking = _F
							end)
						end
						_tin(S.StepHooks, {
							name = "CombatParrySprintSparStep",
							fn = function()
								bw()
								bz()
								bB()
							end,
						})
						_tin(S.UnloadHooks, function()
							br(_F)
							bv()
							bt()
							if bo.charConn and bo.charConn.Disconnect then
								_pc(function()
									bo.charConn:Disconnect()
								end)
								bo.charConn = nil
							end
						end)
						bj.CombatState = bo
						bj.SetBlocking = br
						bj.InstallDashNamecallHook = bs
						bj.RestoreDashNamecallHook = bt
						bj.StepAutoSprint = bw
						bj.StepAutoPerfectBlock = bz
						bj.StepAutoSparring = bB
					end
					do
						local bn = {
							phase = "Idle",
							deliveriesCompleted = 0,
							cashEarned = 0,
							lastCashSnap = nil,
							lastStepAt = 0,
							lastBankAt = 0,
							statusText = "Jobs Idle",
							jobStatusLabel = nil,
						}
						local function bo()
							local bq = bj.GetJobsFolder()
							local pg = bc and bc:FindFirstChild("PlayerGui")
							if bq and pg then
								for _, br in _ip(pg:GetDescendants()) do
									if br:IsA("BillboardGui") and br.Enabled and br.Adornee then
										if br.Adornee:IsDescendantOf(bq) then
											return br.Adornee
										end
									end
								end
							end
							return nil
						end
						local function bq()
							local br = _ts(bj.ReadStat("JobDescription", "") or "")
							local bs = _ts(bj.ReadStat("JobId", "") or "")
							local bt = bj.GetReplicaData()
							if #br == 0 and type(bt) == "table" then
								br = _ts(bt.JobDescription or bt.Job or "")
							end
							if #bs == 0 and type(bt) == "table" then
								bs = _ts(bt.JobId or "")
							end
							return br, bs
						end
						local function br(bs)
							local bt = _ts(bs or ""):lower()
							return bt:find("crate", 1, _T) ~= nil
								or bt:find("deliver", 1, _T) ~= nil
								or bt:find("box", 1, _T) ~= nil
						end
						local function bs()
							if not aZ.AutoJob or aZ.IsEating then
								if not aZ.AutoJob then
									bn.phase = "Idle"
									bn.statusText = "Jobs Idle"
								end
								return
							end
							local bt = _tn(aZ.JobMaxDeliveries) or 0
							if bt > 0 and bn.deliveriesCompleted >= bt then
								bn.phase = "Completed"
								bn.statusText = _sf("Target reached (%d/%d)", bn.deliveriesCompleted, bt)
								return
							end
							local bu = os.clock()
							if (bu - bn.lastStepAt) < 0.85 then
								return
							end
							bn.lastStepAt = bu
							if not bj.IsAlive(bc) then
								return
							end
							local bv = bj.GetCash()
							if bn.lastCashSnap ~= nil and bv > bn.lastCashSnap then
								bn.cashEarned += (bv - bn.lastCashSnap)
							end
							bn.lastCashSnap = bv
							local bw, _ = bq()
							if #bw > 0 and aZ.JobRerollCrate and not br(bw) then
								bn.phase = "Rerolling"
								bn.statusText = "Canceling non-crate job"
								aW.fireRemote("CancelJob")
								return
							end
							local bx, by = bj.HasCarriedCrate()
							if bx then
								local bz = aZ.JobUseBillboard and bo() or nil
								if not bz then
									local bA = bj.GetJobsFolder()
									if bA then
										for _, bB in _ip(bA:GetDescendants()) do
											if
												(bB:IsA("BasePart") or bB:IsA("Model"))
												and bB.Name:lower():find("deliver", 1, _T)
											then
												bz = bB
												break
											end
										end
									end
								end
								if bz then
									bn.phase = "Delivering"
									bn.statusText = "Delivering crate to dropoff"
									local bA = bj.SmoothTravelTo(bz, {
										offset = _vn(0, 2.5, 2),
										stopCheck = function()
											return not aZ.AutoJob or aZ.IsEating
										end,
									})
									if bA then
										bj.InteractWithObject(bz)
										if by and by:IsA("Tool") then
											bj.EquipTool(by)
											_pc(function()
												by:Activate()
											end)
										end
										bn.deliveriesCompleted += 1
										bn.statusText =
											_sf("Delivered #%d (+$%d)", bn.deliveriesCompleted, bn.cashEarned)
									end
									return
								end
							end
							local bz = nil
							local bA = bj.GetJobsFolder()
							if bA then
								for _, bB in _ip(bA:GetDescendants()) do
									if bB:IsA("Model") or bB:IsA("BasePart") then
										local bC = bB.Name:lower()
										if
											bC:find("crate", 1, _T)
											or bC:find("job", 1, _T)
											or bC:find("board", 1, _T)
										then
											bz = bB
											break
										end
									end
								end
							end
							if bz then
								bn.phase = "Acquiring"
								bn.statusText = "Moving to crate/job pickup"
								local bB = bj.SmoothTravelTo(bz, {
									offset = _vn(0, 2.5, 2),
									stopCheck = function()
										return not aZ.AutoJob or aZ.IsEating
									end,
								})
								if bB then
									bj.InteractWithObject(bz)
								end
							end
						end
						local function bt()
							local bu = os.clock()
							if (bu - bn.lastBankAt) < 5.0 then
								return
							end
							bn.lastBankAt = bu
							if aZ.AutoDeposit then
								local bv = bj.GetCash()
								local bw = _mx(_tn(aZ.KeepCashFloor) or 0, 0)
								local bx = _mx(bv - bw, 0)
								local by = _mx(_tn(aZ.AutoDepositMinBatch) or 1, 1)
								local bz = (_tn(aZ.DepositAmount) or 0) > 0 and _mn(_tn(aZ.DepositAmount), bx) or bx
								if bz >= by then
									aW.fireRemote("Deposit", _mf(bz))
								end
							end
							if aZ.AutoWithdraw then
								local bv = bj.GetBank()
								local bw = _mx(_tn(aZ.WithdrawAmount) or 0, 0)
								local bx = bv > 0 and _mn(bw, bv) or bw
								if bx >= 1 then
									aW.fireRemote("Withdraw", _mf(bx))
								end
							end
						end
						local function bu()
							local pg = bc and bc:FindFirstChild("PlayerGui")
							local sc = pg and pg:FindFirstChild("StatCheck", _T)
							if sc and sc:IsA("GuiObject") then
								sc.Visible = _T
								return _T
							end
							return aW.fireRemote("StatCheck")
						end
						local function bv()
							local bw = bk("getclipboard")
							local bx = type(bw) == "function" and bw() or ""
							if type(bx) == "string" and #bx > 0 then
								bx = bx:match("^%s*(.-)%s*$") or bx
								if #bx > 0 then
									aW.fireRemote("RedeemCode", bx)
									return _T, bx
								end
							end
							return _F, ""
						end
						_tin(S.StepHooks, {
							name = "JobsErrandAndBankStep",
							fn = function()
								bs()
								bt()
							end,
						})
						_tin(S.UnloadHooks, function()
							bn.phase = "Idle"
						end)
						bj.JobState = bn
						bj.FindActiveJobDropoff = bo
						bj.ReadCurrentJobInfo = bq
						bj.StepAutoJobDeep = bs
						bj.StepAutoBankDeep = bt
						bj.OpenFreeStatCheck = bu
						bj.RedeemClipboardCode = bv
					end
					do
						local function bn(bo, bq)
							local br = (aX and aX.Options and aX.Options[bo]) or (aX and aX.Toggles and aX.Toggles[bo])
							if br and type(br.OnChanged) == "function" then
								_pc(function()
									br:OnChanged(bq)
								end)
							end
						end
						bn("AsuraAutoMacro", function(bo)
							aZ.AutoMacro = bo == _T
							bj.SetAutoMacroGamepass(aZ.AutoMacro)
						end)
						bn("AsuraNoDashDrain", function(bo)
							aZ.NoDashDrain = bo == _T
							if bo then
								bj.InstallDashNamecallHook()
							end
						end)
						bn("AsuraNoBarrierGym", function(bo)
							aZ.NoBarrierGym = bo == _T
							if bo then
								bj.EnforceGymBarriersOnce(_T)
							else
								bj.RestoreGymBarriers()
							end
						end)
						bn("AsuraAutoPB", function(bo)
							aZ.AutoPerfectBlock = bo == _T
							if not bo then
								bj.SetBlocking(_F)
							end
						end)
						if bd then
							local bo = bd:AddGroupbox("Minigame, Timing & Stamina", "timer")
							if bl("AsuraAutoMinigame") then
								bo:AddToggle("AsuraAutoMinigame", {
									Text = "Auto Solve Minigames",
									Description = "Solves treadmill, rhythm, and bar timing UIs automatically",
									Default = aZ.AutoMinigame,
									Callback = function(v)
										aZ.AutoMinigame = v == _T
									end,
								})
							end
							if bl("AsuraMinigameMode") then
								bo:AddDropdown("AsuraMinigameMode", {
									Text = "Minigame Input Mode",
									Values = { "Smart", "Space", "Click" },
									Default = aZ.MinigameMode,
									Callback = function(v)
										aZ.MinigameMode = v or "Smart"
									end,
								})
							end
							if bl("AsuraMinigameJitterMs") then
								bo:AddSlider("AsuraMinigameJitterMs", {
									Text = "Timing Window (ms)",
									Default = aZ.MinigameJitterMs,
									Min = 10,
									Max = 150,
									Decimals = 0,
									Callback = function(v)
										aZ.MinigameJitterMs = _tn(v) or 25
									end,
								})
							end
							if bl("AsuraRhythmLeadMs") then
								bo:AddSlider("AsuraRhythmLeadMs", {
									Text = "Rhythm Lead Offset (ms)",
									Default = aZ.RhythmLeadMs,
									Min = 0,
									Max = 80,
									Decimals = 0,
									Callback = function(v)
										aZ.RhythmLeadMs = _tn(v) or 18
									end,
								})
							end
							if bl("AsuraSkipOccupied") then
								bo:AddToggle("AsuraSkipOccupied", {
									Text = "Skip Occupied Stations",
									Description = "Prefers unoccupied gym stations before falling back",
									Default = aZ.SkipOccupiedStations,
									Callback = function(v)
										aZ.SkipOccupiedStations = v == _T
									end,
								})
							end
							if bl("AsuraAutoPushup") then
								bo:AddToggle("AsuraAutoPushup", {
									Text = "Auto Push-ups",
									Description = "Trains push-up stations with timing assist",
									Default = aZ.AutoPushup,
									Callback = function(v)
										aZ.AutoPushup = v == _T
									end,
								})
							end
							if bl("AsuraAutoWeights") then
								bo:AddToggle("AsuraAutoWeights", {
									Text = "Auto Weights",
									Description = "Trains dumbbells / barbells on cadence",
									Default = aZ.AutoWeights,
									Callback = function(v)
										aZ.AutoWeights = v == _T
									end,
								})
							end
							if bl("AsuraStrikeCadence") then
								bo:AddSlider("AsuraStrikeCadence", {
									Text = "Striking Cadence (ms)",
									Default = aZ.StrikeCadenceMs,
									Min = 150,
									Max = 900,
									Decimals = 0,
									Callback = function(v)
										aZ.StrikeCadenceMs = _tn(v) or 340
									end,
								})
							end
							if bl("AsuraStaminaGuard") then
								bo:AddToggle("AsuraStaminaGuard", {
									Text = "Stamina Guard",
									Description = "Pauses training/striking when stamina drops low",
									Default = aZ.StaminaGuard,
									Callback = function(v)
										aZ.StaminaGuard = v == _T
									end,
								})
							end
							if bl("AsuraMinStaminaPct") then
								bo:AddSlider("AsuraMinStaminaPct", {
									Text = "Pause Below Stamina (%)",
									Default = aZ.MinStaminaPct,
									Min = 5,
									Max = 50,
									Decimals = 0,
									Callback = function(v)
										aZ.MinStaminaPct = _tn(v) or 18
									end,
								})
							end
							if bl("AsuraResumeStaminaPct") then
								bo:AddSlider("AsuraResumeStaminaPct", {
									Text = "Resume Above Stamina (%)",
									Default = aZ.ResumeStaminaPct,
									Min = 25,
									Max = 95,
									Decimals = 0,
									Callback = function(v)
										aZ.ResumeStaminaPct = _tn(v) or 55
									end,
								})
							end
							if bl("AsuraEatTargetPct") then
								bo:AddSlider("AsuraEatTargetPct", {
									Text = "Eat Until Hunger (%)",
									Default = aZ.EatTargetPct,
									Min = 50,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										aZ.EatTargetPct = _tn(v) or 95
									end,
								})
							end
							if bl("AsuraAutoBuyFood") then
								bo:AddToggle("AsuraAutoBuyFood", {
									Text = "Auto Buy Out-of-Stock Food",
									Default = aZ.AutoBuyFood,
									Callback = function(v)
										aZ.AutoBuyFood = v == _T
									end,
								})
							end
							bj.TrainTracker.stationStatusLabel = bo:AddLabel("Status: Idle")
						end
						if be then
							local bo = be:AddGroupbox("Parry Calibration & Sparring", "shield")
							if bl("AsuraPBHoldMs") then
								bo:AddSlider("AsuraPBHoldMs", {
									Text = "PB Block Hold (ms)",
									Default = aZ.PBHoldMs,
									Min = 80,
									Max = 450,
									Decimals = 0,
									Callback = function(v)
										aZ.PBHoldMs = _tn(v) or 180
									end,
								})
							end
							if bl("AsuraPBRange") then
								bo:AddSlider("AsuraPBRange", {
									Text = "PB Detection Range",
									Default = aZ.PBRange,
									Min = 6,
									Max = 30,
									Decimals = 0,
									Callback = function(v)
										aZ.PBRange = _tn(v) or 14
									end,
								})
							end
							if bl("AsuraPBCheckFacing") then
								bo:AddToggle("AsuraPBCheckFacing", {
									Text = "Require Attacker Facing",
									Default = aZ.PBCheckFacing,
									Callback = function(v)
										aZ.PBCheckFacing = v == _T
									end,
								})
							end
							if bl("AsuraPBAutoCounter") then
								bo:AddToggle("AsuraPBAutoCounter", {
									Text = "Counter M1 After PB",
									Default = aZ.PBAutoCounter,
									Callback = function(v)
										aZ.PBAutoCounter = v == _T
									end,
								})
							end
							if bl("AsuraPBDodgeOnCD") then
								bo:AddToggle("AsuraPBDodgeOnCD", {
									Text = "Back-Dash When PB on CD",
									Default = aZ.PBDodgeOnCD,
									Callback = function(v)
										aZ.PBDodgeOnCD = v == _T
									end,
								})
							end
							if bl("AsuraSprintSpeed") then
								bo:AddSlider("AsuraSprintSpeed", {
									Text = "Auto Sprint Speed",
									Default = aZ.SprintSpeed,
									Min = 24,
									Max = 70,
									Decimals = 0,
									Callback = function(v)
										aZ.SprintSpeed = _tn(v) or 45
									end,
								})
							end
							if bl("AsuraSprintAnim") then
								bo:AddToggle("AsuraSprintAnim", {
									Text = "Play Sprint Animation",
									Default = aZ.SprintAnimEnabled,
									Callback = function(v)
										aZ.SprintAnimEnabled = v == _T
									end,
								})
							end
							if bl("AsuraAutoSpar") then
								bo:AddToggle("AsuraAutoSpar", {
									Text = "Auto Sparring Assist",
									Description = "Engages nearby sparring opponent or NPC on cadence",
									Default = aZ.AutoSpar,
									Callback = function(v)
										aZ.AutoSpar = v == _T
									end,
								})
							end
							if bl("AsuraSparTarget") then
								bo:AddInput("AsuraSparTarget", {
									Text = "Spar Target Filter",
									Default = aZ.SparTargetName,
									Placeholder = "Blank = nearest player/NPC",
									Callback = function(v)
										aZ.SparTargetName = _ts(v or "")
									end,
								})
							end
							if bl("AsuraSparCadence") then
								bo:AddSlider("AsuraSparCadence", {
									Text = "Spar M1 Cadence (ms)",
									Default = aZ.SparCadenceMs,
									Min = 180,
									Max = 900,
									Decimals = 0,
									Callback = function(v)
										aZ.SparCadenceMs = _tn(v) or 420
									end,
								})
							end
							bj.CombatState.statusLabel = bo:AddLabel("Combat: Watching (0 PB)")
						end
						if bf then
							local bo = bf:AddGroupbox("Errand Route & Cash Rules", "truck")
							if bl("AsuraJobRerollCrate") then
								bo:AddToggle("AsuraJobRerollCrate", {
									Text = "Reroll Non-Crate Jobs",
									Default = aZ.JobRerollCrate,
									Callback = function(v)
										aZ.JobRerollCrate = v == _T
									end,
								})
							end
							if bl("AsuraJobUseBillboard") then
								bo:AddToggle("AsuraJobUseBillboard", {
									Text = "Track Dropoff BillboardGui",
									Default = aZ.JobUseBillboard,
									Callback = function(v)
										aZ.JobUseBillboard = v == _T
									end,
								})
							end
							if bl("AsuraJobMaxDeliveries") then
								bo:AddSlider("AsuraJobMaxDeliveries", {
									Text = "Max Deliveries (0 = infinite)",
									Default = aZ.JobMaxDeliveries,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										aZ.JobMaxDeliveries = _tn(v) or 0
									end,
								})
							end
							if bl("AsuraKeepCashFloor") then
								bo:AddInput("AsuraKeepCashFloor", {
									Text = "Keep Cash Floor ($)",
									Default = _ts(aZ.KeepCashFloor),
									Placeholder = "0",
									Callback = function(v)
										aZ.KeepCashFloor = _mx(_tn(v) or 0, 0)
									end,
								})
							end
							bo:AddButton({
								Text = "Reset Job Counters",
								Description = "Clears session deliveries and earned cash tracker",
								Callback = function()
									bj.JobState.deliveriesCompleted = 0
									bj.JobState.cashEarned = 0
									aX:Notify({ Title = "Jobs", Description = "Session job counters reset", Time = 2 })
								end,
							})
							bj.JobState.jobStatusLabel = bo:AddLabel("Jobs: Idle")
						end
						local bo = 0
						_tin(S.StepHooks, {
							name = "TrainCombatJobsLabelSync",
							fn = function()
								local bq = os.clock()
								if (bq - bo) < 0.75 then
									return
								end
								bo = bq
								if
									bj.TrainTracker
									and bj.TrainTracker.stationStatusLabel
									and bj.TrainTracker.stationStatusLabel.SetText
								then
									bj.TrainTracker.stationStatusLabel:SetText(
										_sf(
											"%s | Reps: %d",
											_ts(bj.TrainTracker.statusText),
											_tn(bj.TrainTracker.repsCompleted) or 0
										)
									)
								end
								if
									bj.CombatState
									and bj.CombatState.statusLabel
									and bj.CombatState.statusLabel.SetText
								then
									bj.CombatState.statusLabel:SetText("Combat: " .. _ts(bj.CombatState.statusText))
								end
								if
									bj.JobState
									and bj.JobState.jobStatusLabel
									and bj.JobState.jobStatusLabel.SetText
								then
									bj.JobState.jobStatusLabel:SetText("Jobs: " .. _ts(bj.JobState.statusText))
								end
							end,
						})
					end
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
		do
			local aV = (function()
				return function(aW)
					if type(aW) ~= "table" then
						return
					end
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S
						or {
							Unloaded = _F,
							Connections = {},
							TempConnections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
					S.State = S.State or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					aW.S = S
					local a0 = aW.State or S.State
					local a1 = aW.safeCall
						or function(a2, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a3, a4 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Asura:Mod03] " .. _ts(a2) .. ": " .. _ts(a3))
							end
							return ok, a3, a4
						end
					local function a2(a3)
						if type(a3) ~= "string" then
							return nil
						end
						local g = _G
						local a4 = _rg(g, a3)
						if a4 ~= nil then
							return a4
						end
						local a5 = _rg(g, "getgenv")
						if type(a5) == "function" then
							local ok, a6 = _pc(a5)
							if ok and type(a6) == "table" then
								local a7 = _rg(a6, a3)
								if a7 ~= nil then
									return a7
								end
							end
						end
						return nil
					end
					local function a3(a4)
						if game and type(game.GetService) == "function" then
							local ok, a5 = _pc(game.GetService, game, a4)
							if ok then
								return a5
							end
						end
						return nil
					end
					local a4 = aW.Players or a3("Players")
					local a5 = aW.ReplicatedStorage or a3("ReplicatedStorage")
					local a6 = aW.RunService or a3("RunService")
					local a7 = aW.UserInputService or a3("UserInputService")
					local a8 = aW.TweenService or a3("TweenService")
					local a9 = aW.HttpService or a3("HttpService")
					local a_ = aW.VirtualInputManager or a3("VirtualInputManager")
					local ba = a3("GuiService")
					local bc = aW.LocalPlayer or (a4 and a4.LocalPlayer)
					local bd = aW.PlayerMoveExt or {}
					aW.PlayerMoveExt = bd
					local M3 = S.State.Mod03
					if type(M3) ~= "table" then
						M3 = {}
						S.State.Mod03 = M3
					end
					M3.Unloaded = _F
					M3.Connections = M3.Connections or {}
					M3.BaselineStats = M3.BaselineStats or nil
					M3.SessionStartedAt = M3.SessionStartedAt or os.clock()
					M3.StatLabels = M3.StatLabels or {}
					M3.InspectLabels = M3.InspectLabels or {}
					M3.TrainerIndex = M3.TrainerIndex or {}
					M3.ShopIndex = M3.ShopIndex or {}
					M3.Waypoints = M3.Waypoints or {}
					M3.TravelConn = M3.TravelConn or nil
					M3.TravelActive = _F
					M3.ActiveFlyBV = M3.ActiveFlyBV or nil
					M3.ActiveFlyBG = M3.ActiveFlyBG or nil
					M3.FlyCFrame = M3.FlyCFrame or nil
					M3.CFrameSpeedPos = M3.CFrameSpeedPos or nil
					M3.LastSafeCF = M3.LastSafeCF or nil
					M3.SavedCollide = M3.SavedCollide or {}
					M3.SavedTransparency = M3.SavedTransparency or {}
					M3.SavedBodyScales = M3.SavedBodyScales or {}
					M3.OrigWalkSpeed = M3.OrigWalkSpeed
					M3.OrigJumpPower = M3.OrigJumpPower
					M3.OrigJumpHeight = M3.OrigJumpHeight
					M3.OrigUseJumpPower = M3.OrigUseJumpPower
					M3.OrigGravity = M3.OrigGravity
					M3.OrigFov = M3.OrigFov
					M3.OrigMaxZoom = M3.OrigMaxZoom
					M3.Spectating = _F
					M3.SpinAngle = M3.SpinAngle or 0
					M3.LastStatRefresh = 0
					M3.LastTrainerAlloc = 0
					M3.LastFoodCheck = 0
					M3.LastFollowStep = 0
					M3.PendingRespawnCF = nil
					local be = {}
					local bf = {}
					local bh = {}
					local bi = {}
					local bj = {}
					local bk = {}
					do
						function be.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							if type(tick) == "function" then
								return tick()
							end
							return 0
						end
						function be.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return a3("Workspace")
						end
						function be.getCamera()
							local ws = be.getWorkspace()
							return ws and ws.CurrentCamera or nil
						end
						function be.getChar(bl)
							local bm = bl or bc
							if not bm then
								return nil
							end
							return bm.Character
						end
						function be.getRoot(bl)
							if not bl and type(aW.getRoot) == "function" then
								local ok, r = _pc(aW.getRoot, bc)
								if ok and r then
									return r
								end
							end
							local ch = be.getChar(bl)
							if not ch or type(ch.FindFirstChild) ~= "function" then
								return nil
							end
							return ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart
						end
						function be.getHum(bl)
							if not bl and type(aW.getHumanoid) == "function" then
								local ok, h = _pc(aW.getHumanoid, bc)
								if ok and h then
									return h
								end
							end
							local ch = be.getChar(bl)
							if not ch or type(ch.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function be.getBackpack(bl)
							local bm = bl or bc
							if not bm or type(bm.FindFirstChild) ~= "function" then
								return nil
							end
							return bm:FindFirstChild("Backpack")
						end
						function be.getPlayerGui(bl)
							local bm = bl or bc
							if not bm or type(bm.FindFirstChild) ~= "function" then
								return nil
							end
							return bm:FindFirstChild("PlayerGui")
						end
						function be.isTyping()
							if a7 and type(a7.GetFocusedTextBox) == "function" then
								local ok, tb = _pc(a7.GetFocusedTextBox, a7)
								return ok and tb ~= nil
							end
							return _F
						end
						function be.notify(bl, bm, bn)
							if aX and type(aX.Notify) == "function" then
								_pc(
									aX.Notify,
									aX,
									{ Title = _ts(bl or "Asura"), Description = _ts(bm or ""), Time = _tn(bn) or 3 }
								)
							end
						end
						function be.getFlag(bl, bm)
							if type(aW.getFlag) == "function" then
								local v = aW.getFlag(bl, nil)
								if v ~= nil then
									return v
								end
							end
							if type(a0) == "table" and a0[bl] ~= nil then
								return a0[bl]
							end
							if aX and type(aX.Options) == "table" then
								local bn = aX.Options[bl]
								if type(bn) == "table" and bn.Value ~= nil then
									return bn.Value
								end
							end
							if aX and type(aX.Flags) == "table" and aX.Flags[bl] ~= nil then
								return aX.Flags[bl]
							end
							return bm
						end
						function be.setFlag(bl, bm)
							if type(a0) == "table" then
								a0[bl] = bm
							end
							if aX and type(aX.Options) == "table" then
								local bn = aX.Options[bl]
								if type(bn) == "table" and type(bn.SetValue) == "function" then
									_pc(bn.SetValue, bn, bm)
								end
							end
						end
						function be.isFlagMissing(bl)
							if not aX then
								return _F
							end
							local bm = type(aX.Options) == "table" and aX.Options[bl] ~= nil
							local bn = type(aX.Toggles) == "table" and aX.Toggles[bl] ~= nil
							return (not bm) and not bn
						end
						function be.addMissingToggle(bl, bm, bn)
							if not bl or type(bl.AddToggle) ~= "function" then
								return nil
							end
							if not be.isFlagMissing(bm) then
								return aX and aX.Options and aX.Options[bm] or nil
							end
							local ok, bo = _pc(bl.AddToggle, bl, bm, bn)
							return ok and bo or nil
						end
						function be.addMissingSlider(bl, bm, bn)
							if not bl or type(bl.AddSlider) ~= "function" then
								return nil
							end
							if not be.isFlagMissing(bm) then
								return aX and aX.Options and aX.Options[bm] or nil
							end
							local ok, bo = _pc(bl.AddSlider, bl, bm, bn)
							return ok and bo or nil
						end
						function be.addMissingDropdown(bl, bm, bn)
							if not bl or type(bl.AddDropdown) ~= "function" then
								return nil
							end
							if not be.isFlagMissing(bm) then
								return aX and aX.Options and aX.Options[bm] or nil
							end
							local ok, bo = _pc(bl.AddDropdown, bl, bm, bn)
							return ok and bo or nil
						end
						function be.addMissingInput(bl, bm, bn)
							if not bl or type(bl.AddInput) ~= "function" then
								return nil
							end
							if not be.isFlagMissing(bm) then
								return aX and aX.Options and aX.Options[bm] or nil
							end
							local ok, bo = _pc(bl.AddInput, bl, bm, bn)
							return ok and bo or nil
						end
						function be.trackConn(bl)
							if bl then
								_tin(M3.Connections, bl)
							end
							return bl
						end
						function be.disconnectList(bl)
							if type(bl) ~= "table" then
								return
							end
							for i = #bl, 1, -1 do
								local c = bl[i]
								if c then
									_pc(function()
										c:Disconnect()
									end)
								end
								bl[i] = nil
							end
						end
						function be.connectSignal(bl, fn)
							if not bl or type(fn) ~= "function" then
								return nil
							end
							local ok, bm = _pc(bl.Connect, bl, fn)
							if ok and bm then
								be.trackConn(bm)
								return bm
							end
							return nil
						end
						function be.findRemote(bl)
							if type(aW.findRemote) == "function" then
								local ok, bm = _pc(aW.findRemote, bl)
								if ok and bm then
									return bm
								end
							end
							if type(bl) ~= "string" or #bl == 0 or not a5 then
								return nil
							end
							local bm = a5:FindFirstChild("Events")
							if bm then
								local bn = bm:FindFirstChild(bl, _T)
								if bn and (bn:IsA("RemoteEvent") or bn:IsA("RemoteFunction")) then
									return bn
								end
							end
							local bn = a5:FindFirstChild(bl, _T)
							if bn and (bn:IsA("RemoteEvent") or bn:IsA("RemoteFunction")) then
								return bn
							end
							return nil
						end
						function be.fireRemote(bl, ...)
							local bm = be.findRemote(bl)
							if not bm then
								return _F, "missing_remote"
							end
							if bm:IsA("RemoteEvent") then
								return a1("FireRemote:" .. bl, bm.FireServer, bm, ...)
							elseif bm:IsA("RemoteFunction") then
								local bn = { ... }
								return a1("InvokeRemote:" .. bl, function()
									return bm:InvokeServer(table.unpack(bn))
								end)
							end
							return _F, "unsupported_remote"
						end
						function be.getObjectCFrame(bl)
							if not bl then
								return nil
							end
							if bl:IsA("BasePart") then
								return bl.CFrame
							elseif bl:IsA("Model") then
								local bm = bl.PrimaryPart
									or bl:FindFirstChild("Center")
									or bl:FindFirstChild("HumanoidRootPart")
									or bl:FindFirstChildWhichIsA("BasePart", _T)
								if bm and bm:IsA("BasePart") then
									return bm.CFrame
								end
								local ok, bn = _pc(bl.GetPivot, bl)
								if ok and _tf(bn) == "CFrame" then
									return bn
								end
							elseif bl:IsA("Attachment") then
								return bl.WorldCFrame
							else
								local bm = bl:FindFirstChildWhichIsA("BasePart", _T)
								if bm then
									return bm.CFrame
								end
							end
							return nil
						end
						function be.touchPart(bl)
							local bm = be.getRoot()
							if not bm or not bl or not bl:IsA("BasePart") then
								return _F
							end
							local bn = a2("firetouchinterest")
							if type(bn) == "function" then
								_pc(bn, bm, bl, 0)
								_tkw(0.05)
								_pc(bn, bm, bl, 1)
								return _T
							end
							return _F
						end
						function be.triggerInteractable(bl)
							if not bl then
								return _F
							end
							local bm = bl:IsA("ProximityPrompt") and bl
								or bl:FindFirstChildWhichIsA("ProximityPrompt", _T)
							local bn = a2("fireproximityprompt")
							if bm and type(bn) == "function" then
								local ok = _pc(bn, bm)
								if ok then
									return _T
								end
							end
							local cd = bl:IsA("ClickDetector") and bl or bl:FindFirstChildWhichIsA("ClickDetector", _T)
							local bo = a2("fireclickdetector")
							if cd and type(bo) == "function" then
								local ok = _pc(bo, cd)
								if ok then
									return _T
								end
							end
							if bl:IsA("BasePart") then
								return be.touchPart(bl)
							end
							local bq = bl:FindFirstChildWhichIsA("BasePart", _T)
							if bq then
								return be.touchPart(bq)
							end
							return _F
						end
						function be.getOtherPlayerNames(bl)
							local bm = {}
							if bl then
								_tin(bm, "-- None --")
							end
							if a4 then
								local bn = {}
								for _, bo in _ip(a4:GetPlayers()) do
									if bo ~= bc then
										_tin(bn, bo.Name)
									end
								end
								table.sort(bn)
								for _, n in _ip(bn) do
									_tin(bm, n)
								end
							end
							return bm
						end
						function be.findPlayerByName(bl)
							if not a4 or type(bl) ~= "string" or #bl == 0 or bl == "-- None --" then
								return nil
							end
							local bm = a4:FindFirstChild(bl)
							if bm and bm:IsA("Player") then
								return bm
							end
							local bn = bl:lower()
							for _, bo in _ip(a4:GetPlayers()) do
								if bo ~= bc then
									if bo.Name:lower() == bn or bo.DisplayName:lower() == bn then
										return bo
									end
								end
							end
							for _, bo in _ip(a4:GetPlayers()) do
								if bo ~= bc then
									if bo.Name:lower():find(bn, 1, _T) or bo.DisplayName:lower():find(bn, 1, _T) then
										return bo
									end
								end
							end
							return nil
						end
						function be.copyToClipboard(bl)
							local bm = a2("setclipboard") or a2("toclipboard")
							if type(bm) == "function" then
								local ok = _pc(bm, _ts(bl))
								return ok
							end
							return _F
						end
						function be.ensureDir(bl)
							local bm = a2("makefolder")
							if type(bm) == "function" then
								_pc(bm, bl)
							end
						end
						function be.readJsonFile(bl)
							local bm = a2("isfile")
							local bn = a2("readfile")
							if type(bm) == "function" and type(bn) == "function" and a9 then
								local bo, bq = _pc(bm, bl)
								if bo and bq then
									local br, bs = _pc(bn, bl)
									if br and type(bs) == "string" and #bs > 0 then
										local bt, bu = _pc(a9.JSONDecode, a9, bs)
										if bt and type(bu) == "table" then
											return bu
										end
									end
								end
							end
							return nil
						end
						function be.writeJsonFile(bl, bm)
							local bn = a2("writefile")
							if type(bn) == "function" and a9 then
								be.ensureDir("KatalystHub")
								be.ensureDir("KatalystHub/Asura")
								local bo, bq = _pc(a9.JSONEncode, a9, bm)
								if bo and type(bq) == "string" then
									local br = _pc(bn, bl, bq)
									return br
								end
							end
							return _F
						end
					end
					do
						local bl = {
							"Cash",
							"Money",
							"Bank",
							"TotalPowerNumber",
							"TotalPower",
							"UpperMuscle",
							"LowerMuscle",
							"StrikingSpeed",
							"Fat",
							"Protein",
							"Hunger",
							"Stamina",
							"MaxStamina",
							"Style",
							"StyleEXP",
							"Clan",
							"Trait",
							"Grips",
							"SkillsLearned",
							"PassivesLearned",
							"Playtime",
							"Jobs",
							"Trades",
							"RankedPoints",
							"ELO",
							"RankedWins",
							"RankedLosses",
							"AsuraCoins",
							"Vouchers",
							"CurrentTrial",
							"HighestStage",
						}
						local bm =
							{ "AllocateStat", "UpgradeStat", "StatUpgrade", "SpendStat", "TrainStat", "InventoryEvent" }
						function bf.getReplicaData(bn)
							local bo = bn or bc
							if not bo then
								return nil
							end
							local bq, br = _pc(function()
								return bo.Replica
							end)
							if bq and type(br) == "table" and type(br.Data) == "table" then
								return br.Data
							end
							if _tf(br) == "Instance" then
								local bs = br:FindFirstChild("Data")
								if bs then
									return bs
								end
							end
							return nil
						end
						function bf.readStat(bn, bo, bq)
							local br = bq or bc
							if not br then
								return bo
							end
							local bs = bf.getReplicaData(br)
							if type(bs) == "table" and bs[bn] ~= nil then
								return bs[bn]
							elseif _tf(bs) == "Instance" then
								local rv = bs:FindFirstChild(bn, _T)
								if rv and rv:IsA("ValueBase") then
									return rv.Value
								end
							end
							local bt = br:GetAttribute(bn)
							if bt ~= nil then
								return bt
							end
							local ch = br.Character
							if ch then
								local bu = ch:GetAttribute(bn)
								if bu ~= nil then
									return bu
								end
							end
							for _, bu in _ip({ "leaderstats", "Data", "Stats", "Replica", "Values" }) do
								local bv = br:FindFirstChild(bu)
								if bv then
									local bw = bv:FindFirstChild(bn, _T)
									if bw and bw:IsA("ValueBase") then
										return bw.Value
									end
								end
							end
							if not bq and type(aW.readPlayerStat) == "function" then
								local ok, v = _pc(aW.readPlayerStat, bn, nil)
								if ok and v ~= nil then
									return v
								end
							end
							return bo
						end
						function bf.formatNum(v, bn)
							if v == nil then
								return "--"
							end
							if type(v) == "number" then
								if bn then
									return _sf(bn, v)
								end
								if _ma(v - _mf(v)) < 0.001 then
									return _sf("%d", _mf(v))
								end
								return _sf("%.2f", v)
							end
							return _ts(v)
						end
						function bf.formatDelta(bn, bo)
							if type(bn) ~= "number" then
								return "+0"
							end
							local bq = bn >= 0 and "+" or "-"
							local br = _ma(bn)
							if bo then
								return bq .. _sf(bo, br)
							end
							if _ma(br - _mf(br)) < 0.001 then
								return bq .. _sf("%d", _mf(br))
							end
							return bq .. _sf("%.2f", br)
						end
						function bf.captureSnapshot()
							local bn = {}
							for _, bo in _ip(bl) do
								local v = bf.readStat(bo, nil, bc)
								if v ~= nil then
									bn[bo] = v
								end
							end
							bn.Cash = _tn(bn.Cash or bn.Money) or 0
							bn.Bank = _tn(bn.Bank) or 0
							bn.TotalPowerNumber = _tn(bn.TotalPowerNumber or bn.TotalPower) or 0
							bn.UpperMuscle = _tn(bn.UpperMuscle) or 0
							bn.LowerMuscle = _tn(bn.LowerMuscle) or 0
							bn.Fat = _tn(bn.Fat) or 0
							bn.Protein = _tn(bn.Protein) or 0
							bn.Hunger = _tn(bn.Hunger) or 100
							bn.StyleEXP = _tn(bn.StyleEXP) or 0
							bn.Grips = _tn(bn.Grips) or 0
							bn.RankedPoints = _tn(bn.RankedPoints or bn.ELO) or 0
							bn.Jobs = _tn(bn.Jobs) or 0
							bn.Trades = _tn(bn.Trades) or 0
							return bn
						end
						function bf.resetBaseline()
							M3.BaselineStats = bf.captureSnapshot()
							M3.SessionStartedAt = be.now()
							bf.refreshGainLabels()
							be.notify("Stats", "Session baseline reset", 2)
						end
						function bf.getGainsSummary()
							if not M3.BaselineStats then
								M3.BaselineStats = bf.captureSnapshot()
								M3.SessionStartedAt = be.now()
							end
							local bn = bf.captureSnapshot()
							local bo = M3.BaselineStats
							local bq = _mx(be.now() - (M3.SessionStartedAt or be.now()), 1)
							local br = bq / 3600
							local bs = (bn.Cash or 0) + (bn.Bank or 0)
							local bt = (bo.Cash or 0) + (bo.Bank or 0)
							local bu = bs - bt
							local bv = (bn.TotalPowerNumber or 0) - (bo.TotalPowerNumber or 0)
							local bw = (bn.UpperMuscle or 0) - (bo.UpperMuscle or 0)
							local bx = (bn.LowerMuscle or 0) - (bo.LowerMuscle or 0)
							local by = (bn.Fat or 0) - (bo.Fat or 0)
							local bz = (bn.StyleEXP or 0) - (bo.StyleEXP or 0)
							local bA = (bn.Grips or 0) - (bo.Grips or 0)
							local bB = (bn.RankedPoints or 0) - (bo.RankedPoints or 0)
							local bC = (bn.Jobs or 0) - (bo.Jobs or 0)
							local bD = bv / br
							local bE = bu / br
							local bF = _mf(bq / 60)
							local bG = _mf(bq % 60)
							return {
								lines = {
									_sf(
										"Session: %dm %02ds  |  Net Wealth: $%.0f (%s, $%.0f/hr)",
										bF,
										bG,
										bs,
										bf.formatDelta(bu, "$%.0f"),
										bE
									),
									_sf(
										"Power Gain: %s (%.1f/hr)  |  Style EXP: %s",
										bf.formatDelta(bv, "%.2f"),
										bD,
										bf.formatDelta(bz, "%.0f")
									),
									_sf(
										"Muscle Gain: Upper %s KG  |  Lower %s KG  |  Fat %s KG",
										bf.formatDelta(bw, "%.3f"),
										bf.formatDelta(bx, "%.3f"),
										bf.formatDelta(by, "%.3f")
									),
									_sf(
										"Grips: %s  |  Ranked: %s  |  Jobs: %s  |  Hunger: %.0f%%",
										bf.formatDelta(bA),
										bf.formatDelta(bB),
										bf.formatDelta(bC),
										bn.Hunger or 100
									),
								},
								current = bn,
								deltas = {
									wealth = bu,
									power = bv,
									upper = bw,
									lower = bx,
									fat = by,
									styleExp = bz,
									grips = bA,
									ranked = bB,
									jobs = bC,
								},
							}
						end
						function bf.refreshGainLabels()
							local bn = bf.getGainsSummary()
							for i, bo in _ip(M3.StatLabels) do
								if bo and type(bo.SetText) == "function" and bn.lines[i] then
									_pc(bo.SetText, bo, bn.lines[i])
								end
							end
						end
						function bf.buildDetailedReport()
							local bn = {}
							if type(aW.getStatsSummaryLines) == "function" then
								local ok, bo = _pc(aW.getStatsSummaryLines)
								if ok and type(bo) == "table" then
									for _, l in _ip(bo) do
										_tin(bn, l)
									end
								end
							end
							_tin(bn, "--- Session Gains ---")
							local g = bf.getGainsSummary()
							for _, l in _ip(g.lines) do
								_tin(bn, l)
							end
							return _tcc(bn, "\n")
						end
						function bf.inspectPlayer(bn)
							local bo = be.findPlayerByName(bn)
							if not bo then
								local bq = {
									"Target: None selected",
									"Power: --  |  Style: --  |  Clan: --",
									"Health: --  |  Ranked: --  |  Weapon: --",
								}
								for i, br in _ip(M3.InspectLabels) do
									if br and type(br.SetText) == "function" then
										_pc(br.SetText, br, bq[i] or "")
									end
								end
								return bq
							end
							local ch = bo.Character
							local bq = be.getHum(bo)
							local br = be.getRoot(bo)
							local bs = be.getRoot(bc)
							local bt = "--"
							if br and bs then
								bt = _sf("%.0fm", (br.Position - bs.Position).Magnitude)
							end
							local tp = bf.formatNum(
								bf.readStat("TotalPowerNumber", bf.readStat("TotalPower", nil, bo), bo),
								"%.2f"
							)
							local bu = bf.formatNum(bf.readStat("Style", "Unknown", bo))
							local bv = bf.formatNum(bf.readStat("Clan", "None", bo))
							local rp = bf.formatNum(bf.readStat("RankedPoints", bf.readStat("ELO", "--", bo), bo))
							local bw = bf.formatNum(bf.readStat("RankedWins", "--", bo))
							local bx = bq and _sf("%d/%d", _mf(bq.Health), _mf(bq.MaxHealth)) or "--"
							local by = ch and ch:FindFirstChildOfClass("Tool")
							local bz = by and by.Name or "None"
							local bA = {
								_sf("Target: %s (@%s) [%s]", bo.DisplayName, bo.Name, bt),
								_sf("Power: %s  |  Style: %s  |  Clan: %s", tp, bu, bv),
								_sf("HP: %s  |  Ranked: %s (%sW)  |  Tool: %s", bx, rp, bw, bz),
							}
							for i, bB in _ip(M3.InspectLabels) do
								if bB and type(bB.SetText) == "function" and bA[i] then
									_pc(bB.SetText, bB, bA[i])
								end
							end
							return bA
						end
						function bf.openFreeStatCheck()
							local pg = be.getPlayerGui(bc)
							if pg then
								local sc = pg:FindFirstChild("StatCheck", _T)
								if sc and sc:IsA("GuiObject") then
									sc.Visible = _T
									be.notify("Stat Check", "Opened StatCheck UI (free)", 2)
									return _T
								end
							end
							local ok = be.fireRemote("StatCheck")
							if ok then
								be.notify("Stat Check", "Requested StatCheck", 2)
							end
							return ok
						end
						function bf.allocateStat(bn, bo)
							local bq = _ts(bn or be.getFlag("AsuraAllocStat", "UpperMuscle"))
							local br = _mx(_mf(_tn(bo) or 1), 1)
							for _, bs in _ip(bm) do
								local bt = be.findRemote(bs)
								if bt then
									if bs == "InventoryEvent" then
										be.fireRemote(bs, { "Stat", bq, br })
									else
										be.fireRemote(bs, bq, br)
									end
									return _T, bs
								end
							end
							return _F, "no_allocator_remote"
						end
						function bf.checkTrainingCapsAndBalance()
							local bn = _tn(be.getFlag("AsuraTargetPowerCap", "0")) or 0
							local bo = _tn(be.getFlag("AsuraTargetMuscleCap", "0")) or 0
							local bq = _tn(bf.readStat("TotalPowerNumber", bf.readStat("TotalPower", 0))) or 0
							local br = _tn(bf.readStat("UpperMuscle", 0)) or 0
							local bs = _tn(bf.readStat("LowerMuscle", 0)) or 0
							if bn > 0 and bq >= bn then
								local bt = _F
								for _, bu in _ip({
									"TrainAll",
									"AutoTreadmill",
									"AutoSquat",
									"AutoBench",
									"AutoPullup",
									"AutoStriking",
									"AutoRoadwork",
								}) do
									if a0[bu] then
										a0[bu] = _F
										bt = _T
									end
								end
								if bt then
									be.notify(
										"Stat Goal Reached",
										_sf("Total Power reached %.2f (Cap: %.2f). Training paused.", bq, bn),
										5
									)
								end
							end
							if bo > 0 and br >= bo and bs >= bo then
								local bt = _F
								for _, bu in _ip({
									"TrainAll",
									"AutoTreadmill",
									"AutoSquat",
									"AutoBench",
									"AutoPullup",
									"AutoRoadwork",
								}) do
									if a0[bu] then
										a0[bu] = _F
										bt = _T
									end
								end
								if bt then
									be.notify(
										"Muscle Goal Reached",
										_sf("Upper/Lower Muscle >= %.2f KG. Training paused.", bo),
										5
									)
								end
							end
							if be.getFlag("AsuraAutoBalanceMuscle", _F) then
								local bt = br - bs
								if bt > 1.5 then
									a0.TreadmillStat = "LowerMuscle"
									a0.RoadworkStat = "LowerMuscle"
								elseif bt < -1.5 then
									a0.TreadmillStat = "UpperMuscle"
									a0.RoadworkStat = "UpperMuscle"
								end
							end
						end
						function bf.step(bn)
							if bn - M3.LastStatRefresh >= 1.5 then
								M3.LastStatRefresh = bn
								if be.getFlag("AsuraLiveSessionGains", _F) then
									bf.refreshGainLabels()
								end
								if be.getFlag("AsuraAutoInspectPlayer", _F) then
									local bo = be.getFlag("AsuraInspectTarget", "-- None --")
									if bo ~= "-- None --" and bo ~= "" then
										bf.inspectPlayer(bo)
									end
								end
								bf.checkTrainingCapsAndBalance()
							end
							if be.getFlag("AsuraAutoAllocateStats", _F) and (bn - M3.LastTrainerAlloc) >= 2.0 then
								M3.LastTrainerAlloc = bn
								local bo = be.getFlag("AsuraAllocStat", "UpperMuscle")
								bf.allocateStat(bo, 1)
							end
						end
					end
					do
						local bl = {
							{ name = "Burger", category = "Food", shopHint = "Food", keywords = { "Burger" } },
							{ name = "Chicken", category = "Food", shopHint = "Food", keywords = { "Chicken" } },
							{ name = "Protein Shake", category = "Food", shopHint = "Gym", keywords = {
								"Protein Shake",
								"Protein",
							} },
							{ name = "Water", category = "Food", shopHint = "Shop", keywords = { "Water" } },
							{ name = "Steak", category = "Food", shopHint = "Food", keywords = { "Steak" } },
							{ name = "Protein Bar", category = "Food", shopHint = "Gym", keywords = {
								"Protein Bar",
								"Bar",
							} },
							{
								name = "Gym Membership",
								category = "Gym",
								shopHint = "GYM",
								keywords = { "Membership", "Gym Membership" },
							},
							{ name = "Weight", category = "Gear", shopHint = "Shop", keywords = { "Weight", "Vest" } },
							{ name = "Gloves", category = "Gear", shopHint = "Boxing", keywords = {
								"Gloves",
								"Boxing Gloves",
							} },
						}
						local bm = {
							{ name = "Boxing Trainer", category = "Style Trainers", keywords = {
								"Boxing",
								"Boxer",
								"Coach",
							} },
							{ name = "Karate Trainer", category = "Style Trainers", keywords = { "Karate", "Sensei" } },
							{ name = "Muay Thai Trainer", category = "Style Trainers", keywords = { "Muay", "Thai" } },
							{ name = "Taekwondo Trainer", category = "Style Trainers", keywords = { "Taekwondo", "Kick" } },
							{ name = "Kure / Clan NPC", category = "Clan & Trait", keywords = {
								"Clan",
								"Kure",
								"Trait",
								"Reroll",
							} },
							{
								name = "Skill / Passive Trainer",
								category = "Style Trainers",
								keywords = { "Skill", "Passive", "Master" },
							},
							{ name = "Champion's GYM Entry", category = "Gyms", keywords = {
								"Champion's GYM",
								"Champions",
							} },
							{ name = "GYM Rats Entry", category = "Gyms", keywords = { "GYM Rats", "Rats" } },
							{ name = "Main GYM", category = "Gyms", keywords = { "GYM" } },
							{ name = "Roadworks Trainer", category = "Gyms", keywords = { "Roadworks" } },
							{ name = "7th Collections", category = "Food & Shops", keywords = { "7th Collections" } },
							{ name = "2016 Cuts", category = "Food & Shops", keywords = { "2016 Cuts" } },
							{ name = "Burger Shop", category = "Food & Shops", keywords = { "Burger" } },
							{ name = "Chicken Shop", category = "Food & Shops", keywords = { "Chicken" } },
							{ name = "Protein Shake Vendor", category = "Food & Shops", keywords = { "Protein Shake" } },
							{ name = "Bank Teller", category = "Jobs & Bank", keywords = { "Bank", "ATM" } },
							{
								name = "Job Board / Crate NPC",
								category = "Jobs & Bank",
								keywords = { "JobBoard", "Job", "Crate", "Delivery" },
							},
						}
						function bh.getShopItemNames()
							local bn = {}
							for _, bo in _ip(bl) do
								_tin(bn, bo.name)
							end
							return bn
						end
						function bh.getPurchasesRoot()
							local ws = be.getWorkspace()
							if not ws then
								return nil
							end
							local bn = ws:FindFirstChild("Map")
							if bn then
								local bo = bn:FindFirstChild("Purchases")
								if bo then
									return bo
								end
							end
							return ws:FindFirstChild("Purchases")
						end
						function bh.findShopItem(bn, bo)
							if type(bn) ~= "string" or #bn == 0 then
								return nil
							end
							local ws = be.getWorkspace()
							if not ws then
								return nil
							end
							local bq = bh.getPurchasesRoot()
							if bq then
								if type(bo) == "string" and #bo > 0 then
									local br = bq:FindFirstChild(bo)
									if br then
										local bs = br:FindFirstChild(bn)
										if bs then
											return bs
										end
									end
								end
								local br = bq:FindFirstChild(bn, _T)
								if br then
									return br
								end
							end
							local br = bn:lower()
							local bs = be.getRoot(bc)
							local bt, bu = nil, math.huge
							for _, bv in _ip(ws:GetDescendants()) do
								if bv:IsA("Model") or bv:IsA("BasePart") then
									local bw = bv.Name:lower()
									if bw == br or bw:find(br, 1, _T) then
										local bx = bv:IsA("BasePart")
											or bv:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
											or bv:FindFirstChildWhichIsA("ClickDetector", _T) ~= nil
										if bx then
											local cf = be.getObjectCFrame(bv)
											if cf then
												local d = bs and (cf.Position - bs.Position).Magnitude or 0
												if d < bu then
													bu = d
													bt = bv
												end
											end
										end
									end
								end
							end
							return bt
						end
						function bh.getItemCount(bn)
							if type(bn) ~= "string" or #bn == 0 then
								return 0
							end
							local bo = 0
							local bq = bn:lower()
							local br = bf.getReplicaData(bc)
							if type(br) == "table" and type(br.Items) == "table" then
								local bs = br.Items[bn]
								if type(bs) == "table" and _tn(bs.Amount) then
									bo += _tn(bs.Amount)
								elseif _tn(bs) then
									bo += _tn(bs)
								end
							end
							for _, bs in _ip({ be.getChar(bc), be.getBackpack(bc) }) do
								if bs then
									for _, bt in _ip(bs:GetChildren()) do
										if bt:IsA("Tool") and bt.Name:lower():find(bq, 1, _T) then
											local bu = _tn(bt:GetAttribute("Amount") or bt:GetAttribute("Uses")) or 1
											bo += bu
										end
									end
								end
							end
							return bo
						end
						function bh.buyShopItem(bn, bo)
							local bq = _ts(bn or be.getFlag("AsuraShopItemPick", "Burger"))
							local br = _mc(_mf(_tn(bo) or 1), 1, 25)
							local bs = ""
							for _, bt in _ip(bl) do
								if bt.name == bq then
									bs = bt.shopHint
									break
								end
							end
							local bt = bh.findShopItem(bq, bs)
							if bt then
								local cf = be.getObjectCFrame(bt)
								if cf then
									bi.travelToCFrame(cf * _cf(0, 2, 2.5))
								end
							end
							local bu = 0
							for _ = 1, br do
								if M3.Unloaded then
									break
								end
								if bt then
									be.triggerInteractable(bt)
								end
								be.fireRemote("Purchase", bq)
								be.fireRemote("BuyItem", bq)
								be.fireRemote("ShopEvent", "Buy", bq)
								bu += 1
								_tkw(0.18)
							end
							be.notify("Shop", _sf("Purchased %s x%d", bq, bu), 2)
							return bu > 0
						end
						function bh.stockAllFood()
							local bn = aW.FOOD_ITEMS or { "Burger", "Chicken", "Protein Shake" }
							local bo = 6
							for _, bq in _ip(bn) do
								if M3.Unloaded then
									break
								end
								local br = bh.findShopItem(bq, "")
								if br then
									local cf = be.getObjectCFrame(br)
									if cf then
										bi.travelToCFrame(cf * _cf(0, 2, 2.5))
									end
								end
								local bs = bh.getItemCount(bq)
								for _ = 1, bo do
									if M3.Unloaded then
										break
									end
									if br then
										be.triggerInteractable(br)
									end
									be.fireRemote("Purchase", bq)
									be.fireRemote("BuyItem", bq)
									_tkw(0.16)
									local bt = bh.getItemCount(bq)
									if bt == bs and _ >= 2 then
										break
									end
									bs = bt
								end
							end
							be.notify("Food", "Finished stocking food items", 3)
						end
						function bh.eatFoodOnce(bn)
							local bo = _ts(bn or a0.SelectedFood or "Burger")
							local bq = bo:lower()
							local br = nil
							for _, bs in _ip({ be.getChar(bc), be.getBackpack(bc) }) do
								if bs then
									for _, bt in _ip(bs:GetChildren()) do
										if bt:IsA("Tool") and bt.Name:lower():find(bq, 1, _T) then
											br = bt
											break
										end
									end
								end
								if br then
									break
								end
							end
							if not br then
								bh.buyShopItem(bo, 1)
								_tkw(0.25)
								for _, bs in _ip({ be.getChar(bc), be.getBackpack(bc) }) do
									if bs then
										for _, bt in _ip(bs:GetChildren()) do
											if bt:IsA("Tool") and bt.Name:lower():find(bq, 1, _T) then
												br = bt
												break
											end
										end
									end
									if br then
										break
									end
								end
							end
							local bs = be.getHum(bc)
							if br and bs then
								bs:EquipTool(br)
								_tkw(0.1)
								_pc(function()
									br:Activate()
								end)
								_tkw(0.55)
								return _T
							end
							return _F
						end
						function bh.scanTrainersAndShops(bn)
							local ws = be.getWorkspace()
							local bo = {}
							local bq = {}
							local br = _ts(bn or "All")
							for _, bs in _ip(bm) do
								if br == "All" or bs.category == br then
									local bt = bi.resolveWorldObject(bs.keywords)
									if bt then
										bq[bs.name] = _T
										M3.TrainerIndex[bs.name] = bt
										_tin(bo, bs.name)
									end
								end
							end
							if ws then
								local bs = {}
								for _, bt in _ip({ "NPCs", "Trainers", "Dojos", "Dialogue", "Vendors", "Map" }) do
									local f = ws:FindFirstChild(bt)
									if f then
										_tin(bs, f)
									end
								end
								for _, bt in _ip(bs) do
									for _, bu in _ip(bt:GetDescendants()) do
										if bu:IsA("ProximityPrompt") or bu:IsA("ClickDetector") then
											local bv = bu.Parent
											if bv and bv.Parent and bv.Parent:IsA("Model") then
												bv = bv.Parent
											end
											if bv and not bq[bv.Name] then
												local bw = bv.Name:lower()
												local bx = (br == "All")
												if not bx then
													if
														br == "Style Trainers"
														and (
															bw:find("style")
															or bw:find("trainer")
															or bw:find("coach")
															or bw:find("sensei")
															or bw:find("box")
															or bw:find("karate")
															or bw:find("muay")
														)
													then
														bx = _T
													elseif
														br == "Clan & Trait"
														and (
															bw:find("clan")
															or bw:find("trait")
															or bw:find("reroll")
															or bw:find("kure")
														)
													then
														bx = _T
													elseif
														br == "Gyms"
														and (
															bw:find("gym")
															or bw:find("roadwork")
															or bw:find("treadmill")
														)
													then
														bx = _T
													elseif
														br == "Food & Shops"
														and (
															bw:find("burger")
															or bw:find("chicken")
															or bw:find("protein")
															or bw:find("shop")
															or bw:find("cut")
															or bw:find("collection")
														)
													then
														bx = _T
													elseif
														br == "Jobs & Bank"
														and (
															bw:find("bank")
															or bw:find("atm")
															or bw:find("job")
															or bw:find("crate")
														)
													then
														bx = _T
													end
												end
												if bx then
													bq[bv.Name] = _T
													M3.TrainerIndex[bv.Name] = bv
													_tin(bo, bv.Name)
												end
											end
										end
									end
								end
							end
							if #bo == 0 then
								for _, bs in _ip(bm) do
									if br == "All" or bs.category == br then
										_tin(bo, bs.name)
									end
								end
							end
							table.sort(bo)
							return bo
						end
						function bh.interactTrainer(bn)
							local bo = _ts(bn or be.getFlag("AsuraTrainerPick", ""))
							if #bo == 0 then
								be.notify("Trainers", "Select a trainer or NPC first", 2)
								return _F
							end
							local bq = M3.TrainerIndex[bo]
							if not bq or not bq.Parent then
								for _, br in _ip(bm) do
									if br.name == bo then
										bq = bi.resolveWorldObject(br.keywords)
										break
									end
								end
								if not bq then
									bq = bi.resolveWorldObject({ bo })
								end
							end
							if not bq then
								be.notify("Trainers", "Could not locate: " .. bo, 3)
								return _F
							end
							local cf = be.getObjectCFrame(bq)
							if not cf then
								be.notify("Trainers", "No position found for: " .. bo, 3)
								return _F
							end
							local br = cf * _cf(0, 2, 3)
							local bs = bi.travelToCFrame(br)
							if bs then
								_tkw(0.15)
								be.triggerInteractable(bq)
								be.notify("Trainers", "Interacted with " .. bo, 2)
								return _T
							end
							return _F
						end
						function bh.step(bn)
							if be.getFlag("AsuraAutoBuyLowFood", _F) and (bn - M3.LastFoodCheck) >= 3.0 then
								M3.LastFoodCheck = bn
								local bo = _tn(bf.readStat("Hunger", 100)) or 100
								local bq = _tn(a0.EatThreshold) or 30
								local br = _ts(a0.SelectedFood or "Burger")
								if bo <= bq and not a0.IsEating then
									local bs = bh.getItemCount(br)
									if bs <= 0 then
										a1("AutoBuyFood", bh.buyShopItem, br, 2)
									end
								end
							end
						end
					end
					do
						local bl = "KatalystHub/Asura/waypoints.json"
						local bm = {
							"Spawn",
							"GYM",
							"Champion's GYM",
							"GYM Rats",
							"Roadworks",
							"7th Collections",
							"2016 Cuts",
							"Burger",
							"Chicken",
							"Protein Shake",
							"Bank",
							"Boxing",
							"Dojo",
							"Hospital",
							"Park",
							"Docks",
							"Station",
							"Ranked",
						}
						local bn = { "Locations", "Regions", "Map", "Gyms", "Roadworks", "Purchases", "NPCs", "Shops" }
						function bi.getLocationList()
							return bm
						end
						function bi.isOwnedByOtherPlayer(bo)
							if not bo or not bc then
								return _F
							end
							local bq = bo:GetAttribute("Owner")
								or bo:GetAttribute("UserId")
								or bo:GetAttribute("Player")
							if bq ~= nil then
								local br = _tn(bq)
								if br and br ~= 0 and br ~= bc.UserId then
									return _T
								end
							end
							return _F
						end
						function bi.resolveWorldObject(bo, bq)
							local ws = be.getWorkspace()
							if not ws then
								return nil
							end
							if type(bo) == "string" then
								bo = { bo }
							end
							if type(bo) ~= "table" or #bo == 0 then
								return nil
							end
							local br = be.getRoot(bc)
							for _, bs in _ip(bn) do
								local bt = ws:FindFirstChild(bs)
								if bt then
									for _, kw in _ip(bo) do
										local bu = bt:FindFirstChild(kw)
										if bu and (not bq or not bi.isOwnedByOtherPlayer(bu)) then
											local cf = be.getObjectCFrame(bu)
											if cf then
												return bu
											end
										end
									end
								end
							end
							local bs, bt = nil, math.huge
							for _, bu in _ip(ws:GetDescendants()) do
								if bu:IsA("Model") or bu:IsA("BasePart") then
									local bv = bu.Name:lower()
									local bw = _F
									for _, kw in _ip(bo) do
										if bv == kw:lower() or bv:find(kw:lower(), 1, _T) then
											bw = _T
											break
										end
									end
									if bw and (not bq or not bi.isOwnedByOtherPlayer(bu)) then
										local cf = be.getObjectCFrame(bu)
										if cf then
											local d = br and (cf.Position - br.Position).Magnitude or 0
											if d < bt then
												bt = d
												bs = bu
											end
										end
									end
								end
							end
							return bs
						end
						function bi.cancelTravel()
							M3.TravelActive = _F
							if M3.TravelConn then
								_pc(function()
									M3.TravelConn:Disconnect()
								end)
								M3.TravelConn = nil
							end
							if type(aW.cancelTween) == "function" then
								_pc(aW.cancelTween)
							end
						end
						function bi.travelToCFrame(bo, bq, br)
							local bs = be.getRoot(bc)
							if not bs or not bo then
								return _F
							end
							bi.cancelTravel()
							local bt = _ts(bq or be.getFlag("AsuraTravelMode", "Tween"))
							local bu = _tn(be.getFlag("AsuraSafeTpOffsetY", 3)) or 3
							local bv = bo + _vn(0, bu, 0)
							local bw = (bv.Position - bs.Position).Magnitude
							if bt == "Instant" or bw <= 12 then
								bs.AssemblyLinearVelocity = _V3.zero
								bs.AssemblyAngularVelocity = _V3.zero
								bs.CFrame = bv
								return _T
							end
							local bx = _mx(_tn(br or be.getFlag("AsuraTweenSpeedExt", a0.TweenSpeed or 120)) or 120, 20)
							if bt == "Stepped" then
								M3.TravelActive = _T
								local by = _mx(bx * 0.12, 12)
								local bz = _mx(1, math.ceil(bw / by))
								local bA = bs.Position
								local bB = bv.Position
								for i = 1, bz do
									if M3.Unloaded or not M3.TravelActive then
										return _F
									end
									local r = be.getRoot(bc)
									if not r then
										M3.TravelActive = _F
										return _F
									end
									local bC = i / bz
									local bD = bA:Lerp(bB, bC)
									r.AssemblyLinearVelocity = _V3.zero
									r.CFrame = _cf(bD) * bv.Rotation
									_tkw(0.05)
								end
								M3.TravelActive = _F
								return _T
							end
							if not a6 then
								if type(aW.travelToCFrame) == "function" then
									return aW.travelToCFrame(bv, bx)
								end
								bs.CFrame = bv
								return _T
							end
							local by = _mc(bw / bx, 0.06, 12)
							local bz = be.now()
							local bA = bs.Position
							local bB = bv.Position
							local bC = _F
							M3.TravelActive = _T
							M3.TravelConn = a6.Heartbeat:Connect(function()
								if M3.Unloaded or not M3.TravelActive then
									bC = _T
									bi.cancelTravel()
									return
								end
								local r = be.getRoot(bc)
								if not r or not r.Parent then
									bC = _T
									bi.cancelTravel()
									return
								end
								local bD = _mn((be.now() - bz) / by, 1)
								local bE = bA:Lerp(bB, bD)
								r.AssemblyLinearVelocity = _V3.zero
								r.AssemblyAngularVelocity = _V3.zero
								r.CFrame = _cf(bE) * bv.Rotation
								if bD >= 1 then
									bC = _T
									bi.cancelTravel()
								end
							end)
							while not bC and M3.TravelActive and not M3.Unloaded do
								_tkw(0.03)
							end
							return bC and not M3.Unloaded
						end
						function bi.teleportToPlace(bo, bq)
							local kw = _ts(bo or be.getFlag("AsuraGymPlacePick", a0.SelectedPlace or "GYM"))
							local br = bi.resolveWorldObject({ kw }, _F)
							if not br then
								be.notify("Teleport", "Location not found: " .. kw, 3)
								return _F
							end
							local cf = be.getObjectCFrame(br)
							if not cf then
								be.notify("Teleport", "No coordinates for: " .. kw, 3)
								return _F
							end
							local ok = bi.travelToCFrame(cf, bq)
							if ok then
								be.notify("Teleport", "Arrived at " .. kw, 2)
							end
							return ok
						end
						function bi.teleportToPlayer(bo, bq, br)
							local bs = be.findPlayerByName(bo)
							if not bs then
								be.notify("Teleport", "Player not found", 2)
								return _F
							end
							local bt = be.getRoot(bs)
							if not bt then
								be.notify("Teleport", bs.Name .. " has no character", 2)
								return _F
							end
							local bu = bt.CFrame
							if br then
								bu = bt.CFrame * _cf(0, 0.5, 3.2)
							end
							local ok = bi.travelToCFrame(bu, bq)
							if ok then
								be.notify("Teleport", "Teleported to " .. bs.DisplayName, 2)
							end
							return ok
						end
						function bi.setSpectate(bo)
							local bq = be.getCamera()
							if not bq then
								return _F
							end
							if not bo or bo == "" or bo == "-- None --" then
								M3.Spectating = _F
								local br = be.getHum(bc)
								if br then
									bq.CameraSubject = br
								end
								return _T
							end
							local br = be.findPlayerByName(bo)
							local bs = br and be.getHum(br)
							if bs then
								M3.Spectating = _T
								bq.CameraSubject = bs
								return _T
							end
							return _F
						end
						function bi.loadWaypoints()
							local bo = be.readJsonFile(bl)
							if type(bo) == "table" then
								M3.Waypoints = bo
							end
							local bq = {}
							for br in _pr(M3.Waypoints) do
								_tin(bq, _ts(br))
							end
							table.sort(bq)
							return bq
						end
						function bi.saveWaypoint(bo)
							local bq = _ts(bo or be.getFlag("AsuraWaypointName", "")):match("^%s*(.-)%s*$")
							if #bq == 0 then
								be.notify("Waypoints", "Enter a waypoint name first", 2)
								return _F
							end
							local br = be.getRoot(bc)
							if not br then
								be.notify("Waypoints", "No character found", 2)
								return _F
							end
							local bs = br.Position
							M3.Waypoints[bq] = { bs.X, bs.Y, bs.Z }
							be.writeJsonFile(bl, M3.Waypoints)
							if
								aX
								and type(aX.Options) == "table"
								and aX.Options.AsuraSavedWaypointPick
								and type(aX.Options.AsuraSavedWaypointPick.SetValues) == "function"
							then
								local bt = bi.loadWaypoints()
								_pc(aX.Options.AsuraSavedWaypointPick.SetValues, aX.Options.AsuraSavedWaypointPick, bt)
							end
							be.notify("Waypoints", "Saved waypoint: " .. bq, 2)
							return _T
						end
						function bi.teleportToWaypoint(bo)
							local bq = _ts(bo or be.getFlag("AsuraSavedWaypointPick", ""))
							local br = M3.Waypoints[bq]
							if type(br) ~= "table" or #br < 3 then
								be.notify("Waypoints", "Waypoint not found: " .. bq, 2)
								return _F
							end
							local bs = _cf(_tn(br[1]) or 0, _tn(br[2]) or 5, _tn(br[3]) or 0)
							local ok = bi.travelToCFrame(bs)
							if ok then
								be.notify("Waypoints", "Teleported to " .. bq, 2)
							end
							return ok
						end
						function bi.deleteWaypoint(bo)
							local bq = _ts(bo or be.getFlag("AsuraSavedWaypointPick", ""))
							if M3.Waypoints[bq] == nil then
								be.notify("Waypoints", "No waypoint selected", 2)
								return _F
							end
							M3.Waypoints[bq] = nil
							be.writeJsonFile(bl, M3.Waypoints)
							if
								aX
								and type(aX.Options) == "table"
								and aX.Options.AsuraSavedWaypointPick
								and type(aX.Options.AsuraSavedWaypointPick.SetValues) == "function"
							then
								local br = bi.loadWaypoints()
								_pc(
									aX.Options.AsuraSavedWaypointPick.SetValues,
									aX.Options.AsuraSavedWaypointPick,
									#br > 0 and br or { "-- None --" }
								)
							end
							be.notify("Waypoints", "Deleted waypoint: " .. bq, 2)
							return _T
						end
						function bi.step(bo)
							if be.getFlag("AsuraFollowPlayer", _F) and (bo - M3.LastFollowStep) >= 0.15 then
								M3.LastFollowStep = bo
								local bq = be.getFlag("AsuraPlayerTpTarget", "-- None --")
								local br = be.findPlayerByName(bq)
								local bs = br and be.getRoot(br)
								local bt = be.getRoot(bc)
								if bs and bt then
									local bu = bs.CFrame * _cf(0, 0.5, 3.5)
									if (bu.Position - bt.Position).Magnitude > 4 then
										bt.AssemblyLinearVelocity = _V3.zero
										bt.CFrame = bu
									end
								end
							end
							if M3.Spectating or be.getFlag("AsuraSpectatePlayer", _F) then
								local bq = be.getFlag("AsuraPlayerTpTarget", "-- None --")
								local br = be.findPlayerByName(bq)
								local bs = br and be.getHum(br)
								local bt = be.getCamera()
								if bt and bs and bt.CameraSubject ~= bs then
									bt.CameraSubject = bs
								end
							end
						end
					end
					do
						function bj.setWalkSpeed(bl, bm)
							local bn = be.getHum(bc)
							if bl then
								local bo = _mc(_tn(bm or be.getFlag("WalkSpeed", 32)) or 32, 0, 500)
								if bn then
									if M3.OrigWalkSpeed == nil then
										M3.OrigWalkSpeed = bn.WalkSpeed
									end
									bn.WalkSpeed = bo
								end
							else
								if bn and M3.OrigWalkSpeed ~= nil then
									bn.WalkSpeed = M3.OrigWalkSpeed
									M3.OrigWalkSpeed = nil
								end
							end
						end
						function bj.stepSpeed(dt)
							local bl = be.getHum(bc)
							local bm = be.getRoot(bc)
							if not bl or not bm then
								M3.CFrameSpeedPos = nil
								return
							end
							if be.getFlag("WalkSpeedEnabled", _F) then
								local bn = _mc(_tn(be.getFlag("WalkSpeed", 32)) or 32, 0, 500)
								if M3.OrigWalkSpeed == nil then
									M3.OrigWalkSpeed = bl.WalkSpeed
								end
								if bl.WalkSpeed ~= bn then
									bl.WalkSpeed = bn
								end
							elseif be.getFlag("AsuraAntiSlowdown", _F) then
								if bl.WalkSpeed < 16 then
									bl.WalkSpeed = 16
								end
							end
							if
								be.getFlag("AsuraCFrameSpeedEnabled", _F)
								and not be.getFlag("FlyEnabled", _F)
								and not be.getFlag("AsuraCFrameFlyEnabled", _F)
							then
								local bn = _mc(_tn(be.getFlag("AsuraCFrameSpeedValue", 36)) or 36, 1, 350)
								if bl.MoveDirection.Magnitude > 0.01 and not bm.Anchored then
									local bo = bl.MoveDirection.Unit * bn * _mn(_tn(dt) or 0.016, 0.05)
									bm.CFrame = bm.CFrame + bo
								end
							end
						end
						function bj.stopFly()
							if M3.ActiveFlyBV then
								_pc(function()
									M3.ActiveFlyBV:Destroy()
								end)
								M3.ActiveFlyBV = nil
							end
							if M3.ActiveFlyBG then
								_pc(function()
									M3.ActiveFlyBG:Destroy()
								end)
								M3.ActiveFlyBG = nil
							end
							M3.FlyCFrame = nil
							local bl = be.getRoot(bc)
							if bl and not be.getFlag("AsuraCharFreeze", _F) then
								bl.Anchored = _F
							end
							local bm = be.getHum(bc)
							if bm and not be.getFlag("AsuraCharRagdoll", _F) then
								bm.PlatformStand = _F
							end
						end
						function bj.getFlyInputVector(bl)
							if not bl or not a7 or be.isTyping() then
								return _V3.zero
							end
							local bm = _V3.zero
							if a7:IsKeyDown(Enum.KeyCode.W) then
								bm += bl.CFrame.LookVector
							end
							if a7:IsKeyDown(Enum.KeyCode.S) then
								bm -= bl.CFrame.LookVector
							end
							if a7:IsKeyDown(Enum.KeyCode.D) then
								bm += bl.CFrame.RightVector
							end
							if a7:IsKeyDown(Enum.KeyCode.A) then
								bm -= bl.CFrame.RightVector
							end
							if a7:IsKeyDown(Enum.KeyCode.Space) or a7:IsKeyDown(Enum.KeyCode.E) then
								bm += _V3.yAxis
							end
							if a7:IsKeyDown(Enum.KeyCode.LeftControl) or a7:IsKeyDown(Enum.KeyCode.Q) then
								bm -= _V3.yAxis
							end
							return bm
						end
						function bj.stepFly(dt)
							local bl = be.getFlag("AsuraCFrameFlyEnabled", _F)
							local bm = be.getFlag("FlyEnabled", _F)
							local bn = _ts(be.getFlag("AsuraFlyMode", "CFrame"))
							if not bl and not (bm and bn == "CFrame") then
								if M3.FlyCFrame ~= nil then
									M3.FlyCFrame = nil
									local bo = be.getRoot(bc)
									if bo and not be.getFlag("AsuraCharFreeze", _F) then
										bo.Anchored = _F
									end
								end
								return
							end
							local bo = be.getRoot(bc)
							local bq = be.getHum(bc)
							local br = be.getCamera()
							if not bo or not bq or not br then
								return
							end
							if M3.ActiveFlyBV or M3.ActiveFlyBG then
								if M3.ActiveFlyBV then
									_pc(function()
										M3.ActiveFlyBV:Destroy()
									end)
									M3.ActiveFlyBV = nil
								end
								if M3.ActiveFlyBG then
									_pc(function()
										M3.ActiveFlyBG:Destroy()
									end)
									M3.ActiveFlyBG = nil
								end
							end
							if M3.FlyCFrame == nil then
								M3.FlyCFrame = bo.CFrame
							end
							local bs = _mc(_tn(be.getFlag("FlySpeed", 65)) or 65, 10, 400)
							if a7 and a7:IsKeyDown(Enum.KeyCode.LeftShift) then
								local bt = _mc(_tn(be.getFlag("AsuraFlyBoostMult", 1.75)) or 1.75, 1, 5)
								bs *= bt
							end
							local bt = bj.getFlyInputVector(br)
							local bu = _mn(_tn(dt) or 0.016, 0.05)
							local bv = M3.FlyCFrame.Position
							if bt.Magnitude > 0.001 then
								bv += bt.Unit * bs * bu
							end
							M3.FlyCFrame = _cf(bv) * br.CFrame.Rotation
							bo.Anchored = _T
							bo.AssemblyLinearVelocity = _V3.zero
							bo.AssemblyAngularVelocity = _V3.zero
							bo.CFrame = M3.FlyCFrame
							bq.PlatformStand = _T
						end
						function bj.restoreNoclip()
							for bl, bm in _pr(M3.SavedCollide) do
								if bl and bl.Parent and bl:IsA("BasePart") then
									_pc(function()
										bl.CanCollide = bm
									end)
								end
							end
							table.clear(M3.SavedCollide)
						end
						function bj.stepNoclip()
							local bl = be.getFlag("Noclip", _F) or be.getFlag("AsuraNoclipPhase", _F)
							if not bl then
								if next(M3.SavedCollide) ~= nil then
									bj.restoreNoclip()
								end
								return
							end
							local ch = be.getChar(bc)
							if not ch then
								return
							end
							for _, bm in _ip(ch:GetDescendants()) do
								if bm:IsA("BasePart") then
									if M3.SavedCollide[bm] == nil then
										M3.SavedCollide[bm] = bm.CanCollide
									end
									if bm.CanCollide then
										bm.CanCollide = _F
									end
								end
							end
						end
						function bj.triggerAirJump()
							local bl = be.getHum(bc)
							local bm = be.getRoot(bc)
							if not bl or not bm then
								return
							end
							local bn = _tn(be.getFlag("AsuraAirJumpBoost", 55)) or 55
							if be.getFlag("AsuraAirJumpVelMode", _F) then
								local bo = bm.AssemblyLinearVelocity
								bm.AssemblyLinearVelocity = _vn(bo.X, bn, bo.Z)
							else
								bl:ChangeState(Enum.HumanoidStateType.Jumping)
							end
						end
						function bj.applyJumpAndGravity()
							local bl = be.getHum(bc)
							if bl then
								if be.getFlag("AsuraCustomJumpEnabled", _F) then
									if M3.OrigJumpPower == nil then
										M3.OrigJumpPower = bl.JumpPower
										M3.OrigJumpHeight = bl.JumpHeight
										M3.OrigUseJumpPower = bl.UseJumpPower
									end
									local jp = _mc(_tn(be.getFlag("AsuraCustomJumpPower", 50)) or 50, 0, 350)
									bl.UseJumpPower = _T
									bl.JumpPower = jp
								elseif M3.OrigJumpPower ~= nil then
									bl.UseJumpPower = M3.OrigUseJumpPower ~= _F
									bl.JumpPower = M3.OrigJumpPower
									if M3.OrigJumpHeight ~= nil then
										bl.JumpHeight = M3.OrigJumpHeight
									end
									M3.OrigJumpPower = nil
									M3.OrigJumpHeight = nil
									M3.OrigUseJumpPower = nil
								end
							end
							local ws = be.getWorkspace()
							if ws then
								if be.getFlag("AsuraCustomGravityEnabled", _F) then
									if M3.OrigGravity == nil then
										M3.OrigGravity = ws.Gravity
									end
									ws.Gravity = _mc(_tn(be.getFlag("AsuraCustomGravity", 196.2)) or 196.2, 5, 600)
								elseif M3.OrigGravity ~= nil then
									ws.Gravity = M3.OrigGravity
									M3.OrigGravity = nil
								end
							end
						end
						function bj.stepAntiVoid()
							local bl = be.getRoot(bc)
							local bm = be.getHum(bc)
							if not bl or not bm then
								return
							end
							local bn = _tn(be.getFlag("AsuraVoidFloorY", -120)) or -120
							if bm.FloorMaterial ~= Enum.Material.Air and bl.Position.Y > bn + 10 then
								M3.LastSafeCF = bl.CFrame
							end
							if be.getFlag("AsuraAntiVoid", _F) and bl.Position.Y < bn then
								bl.AssemblyLinearVelocity = _V3.zero
								bl.AssemblyAngularVelocity = _V3.zero
								if M3.LastSafeCF then
									bl.CFrame = M3.LastSafeCF + _vn(0, 4, 0)
								else
									bl.CFrame = _cf(bl.Position.X, _mx(bn + 140, 25), bl.Position.Z)
								end
							end
						end
					end
					do
						function bk.setFreeze(bl)
							local bm = be.getRoot(bc)
							if bm then
								bm.Anchored = bl == _T
								if bl then
									bm.AssemblyLinearVelocity = _V3.zero
									bm.AssemblyAngularVelocity = _V3.zero
								end
							end
						end
						function bk.setSit(bl)
							local bm = be.getHum(bc)
							if bm then
								bm.Sit = bl == _T
							end
						end
						function bk.setRagdoll(bl)
							local bm = be.getHum(bc)
							if bm then
								bm.PlatformStand = bl == _T
							end
						end
						function bk.setInvisible(bl)
							local ch = be.getChar(bc)
							if not ch then
								return _F
							end
							if bl then
								for _, bm in _ip(ch:GetDescendants()) do
									if bm:IsA("BasePart") or bm:IsA("Decal") then
										if M3.SavedTransparency[bm] == nil then
											M3.SavedTransparency[bm] = bm.Transparency
										end
										if bm:GetAttribute("_ZeroOrigTrans") == nil then
											bm:SetAttribute("_ZeroOrigTrans", bm.Transparency)
										end
										bm.Transparency = 1
									end
								end
							else
								for bm, bn in _pr(M3.SavedTransparency) do
									if bm and bm.Parent then
										_pc(function()
											bm.Transparency = bn
										end)
									end
								end
								table.clear(M3.SavedTransparency)
								for _, bm in _ip(ch:GetDescendants()) do
									if bm:IsA("BasePart") or bm:IsA("Decal") then
										local bn = bm:GetAttribute("_ZeroOrigTrans")
										if bn ~= nil then
											bm.Transparency = bn
											bm:SetAttribute("_ZeroOrigTrans", nil)
										end
									end
								end
							end
							return _T
						end
						function bk.setScale(bl, bm)
							local bn = be.getHum(bc)
							if not bn then
								return _F
							end
							local bo = { "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }
							if bl then
								local bq = _mc(_tn(bm or be.getFlag("AsuraCharScale", 1)) or 1, 0.3, 5)
								local br = _F
								for _, k in _ip(bo) do
									local nv = bn:FindFirstChild(k)
									if nv and nv:IsA("NumberValue") then
										if M3.SavedBodyScales[k] == nil then
											M3.SavedBodyScales[k] = nv.Value
										end
										nv.Value = bq
										br = _T
									end
								end
								if not br then
									be.notify("Scale", "R6 avatar detected (no R15 scale values)", 2)
								end
								return br
							else
								for k, bq in _pr(M3.SavedBodyScales) do
									local nv = bn:FindFirstChild(k)
									if nv and nv:IsA("NumberValue") then
										nv.Value = bq
									end
								end
								table.clear(M3.SavedBodyScales)
								return _T
							end
						end
						function bk.setBigHead(bl)
							local bm = be.getHum(bc)
							if bm then
								local hs = bm:FindFirstChild("HeadScale")
								if hs and hs:IsA("NumberValue") then
									hs.Value = bl and 3 or (M3.SavedBodyScales.HeadScale or 1)
									return _T
								end
							end
							local ch = be.getChar(bc)
							local bn = ch and ch:FindFirstChild("Head")
							if bn and bn:IsA("BasePart") then
								if bl then
									if bn:GetAttribute("_ZeroOrigSize") == nil then
										bn:SetAttribute("_ZeroOrigSize", bn.Size)
									end
									bn.Size = _vn(3.2, 1.8, 1.8)
								else
									local bo = bn:GetAttribute("_ZeroOrigSize")
									if _tf(bo) == "Vector3" then
										bn.Size = bo
										bn:SetAttribute("_ZeroOrigSize", nil)
									end
								end
								return _T
							end
							return _F
						end
						function bk.launchSelf(bl)
							local bm = be.getRoot(bc)
							if not bm then
								be.notify("Player", "No character found", 2)
								return _F
							end
							local bn = bl and 1400 or 320
							local xz = bl and 30 or 80
							bm.AssemblyLinearVelocity = _vn(math.random(-xz, xz), bn, math.random(-xz, xz))
							return _T
						end
						function bk.applyCameraTuning()
							local bl = be.getCamera()
							if bl then
								if be.getFlag("AsuraCustomFovEnabled", _F) then
									if M3.OrigFov == nil then
										M3.OrigFov = bl.FieldOfView
									end
									local bm = _mc(_tn(be.getFlag("AsuraCustomFov", 70)) or 70, 30, 120)
									if _ma(bl.FieldOfView - bm) > 0.5 then
										if a8 then
											a8:Create(
												bl,
												_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
												{ FieldOfView = bm }
											):Play()
										else
											bl.FieldOfView = bm
										end
									end
								elseif M3.OrigFov ~= nil then
									bl.FieldOfView = M3.OrigFov
									M3.OrigFov = nil
								end
							end
							if bc then
								if be.getFlag("AsuraInfiniteZoom", _F) then
									if M3.OrigMaxZoom == nil then
										M3.OrigMaxZoom = bc.CameraMaxZoomDistance
									end
									bc.CameraMaxZoomDistance = 10000
								elseif M3.OrigMaxZoom ~= nil then
									bc.CameraMaxZoomDistance = M3.OrigMaxZoom
									M3.OrigMaxZoom = nil
								end
							end
						end
						function bk.resetAtSpot()
							local bl = be.getRoot(bc)
							local bm = be.getHum(bc)
							if bl then
								M3.PendingRespawnCF = bl.CFrame
							end
							if bm then
								bm.Health = 0
								be.notify("Player", "Respawning at saved position...", 3)
								return _T
							end
							return _F
						end
						function bk.step(dt)
							if be.getFlag("AsuraCharFreeze", _F) then
								local bl = be.getRoot(bc)
								if bl and not bl.Anchored then
									bl.Anchored = _T
									bl.AssemblyLinearVelocity = _V3.zero
								end
							end
							if be.getFlag("AsuraCharSit", _F) then
								local bl = be.getHum(bc)
								if bl and not bl.Sit then
									bl.Sit = _T
								end
							end
							if be.getFlag("AsuraCharRagdoll", _F) then
								local bl = be.getHum(bc)
								if bl and not bl.PlatformStand then
									bl.PlatformStand = _T
								end
							end
							if be.getFlag("AsuraCharSpin", _F) then
								local bl = be.getRoot(bc)
								if
									bl
									and not be.getFlag("FlyEnabled", _F)
									and not be.getFlag("AsuraCFrameFlyEnabled", _F)
								then
									local bm = _mc(_tn(be.getFlag("AsuraCharSpinSpeed", 30)) or 30, 1, 180)
									M3.SpinAngle = (M3.SpinAngle + bm * _mn(_tn(dt) or 0.016, 0.05) * 6) % 360
									local bn = bl.Position
									bl.CFrame = _cf(bn) * _ca(0, _mr(M3.SpinAngle), 0)
								end
							end
							if be.getFlag("AsuraCustomFovEnabled", _F) then
								local bl = be.getCamera()
								local bm = _mc(_tn(be.getFlag("AsuraCustomFov", 70)) or 70, 30, 120)
								if bl and _ma(bl.FieldOfView - bm) > 1 then
									bl.FieldOfView = bm
								end
							end
						end
					end
					do
						local bl = aZ.StatsTab or aW.StatsTab
						if bl and type(bl.AddGroupbox) == "function" then
							local bm = bl:AddGroupbox("Session Gains & Rates", "trending-up")
							if type(bm.AddLabel) == "function" then
								local bn = bf.getGainsSummary()
								for i, bo in _ip(bn.lines) do
									M3.StatLabels[i] = bm:AddLabel(bo)
								end
							end
							be.addMissingToggle(bm, "AsuraLiveSessionGains", {
								Text = "Auto-Refresh Session Gains",
								Description = "Updates gain deltas and hourly rates every 1.5s",
								Default = _F,
								Callback = function(v)
									a0.AsuraLiveSessionGains = v
									if v then
										bf.refreshGainLabels()
									end
								end,
							})
							if type(bm.AddButton) == "function" then
								bm:AddButton({
									Text = "Reset Session Baseline",
									Description = "Resets gain delta counters to current stats",
									Callback = function()
										a1("ResetBaseline", bf.resetBaseline)
									end,
								})
								bm:AddButton({
									Text = "Copy Detailed Report",
									Description = "Copies stats and session gain rates to clipboard",
									Callback = function()
										local bn = bf.buildDetailedReport()
										if be.copyToClipboard(bn) then
											be.notify("Stats", "Detailed report copied to clipboard", 2)
										else
											be.notify("Stats", "Clipboard API unavailable", 2)
										end
									end,
								})
								bm:AddButton({
									Text = "Open Stat Check (free)",
									Description = "Opens the game's Stat Check GUI without paying",
									Callback = function()
										a1("FreeStatCheck", bf.openFreeStatCheck)
									end,
								})
							end
							local bn = bl:AddGroupbox("Player Stat Inspector", "search")
							be.addMissingDropdown(bn, "AsuraInspectTarget", {
								Text = "Inspect Player",
								Values = be.getOtherPlayerNames(_T),
								Default = "-- None --",
								Callback = function(v)
									a0.AsuraInspectTarget = _ts(v or "-- None --")
									bf.inspectPlayer(a0.AsuraInspectTarget)
								end,
							})
							if type(bn.AddButton) == "function" then
								bn:AddButton({
									Text = "Refresh Player List",
									Callback = function()
										if
											aX
											and type(aX.Options) == "table"
											and aX.Options.AsuraInspectTarget
											and type(aX.Options.AsuraInspectTarget.SetValues) == "function"
										then
											aX.Options.AsuraInspectTarget:SetValues(be.getOtherPlayerNames(_T))
										end
									end,
								})
								bn:AddButton({
									Text = "Inspect Selected Player",
									Callback = function()
										bf.inspectPlayer(be.getFlag("AsuraInspectTarget", "-- None --"))
									end,
								})
							end
							if type(bn.AddLabel) == "function" then
								M3.InspectLabels[1] = bn:AddLabel("Target: None selected")
								M3.InspectLabels[2] = bn:AddLabel("Power: --  |  Style: --  |  Clan: --")
								M3.InspectLabels[3] = bn:AddLabel("HP: --  |  Ranked: --  |  Tool: --")
							end
							be.addMissingToggle(bn, "AsuraAutoInspectPlayer", {
								Text = "Live-Track Selected Player",
								Default = _F,
								Callback = function(v)
									a0.AsuraAutoInspectPlayer = v
								end,
							})
							local bo = bl:AddGroupbox("Stat Goals & Allocator", "sliders")
							be.addMissingDropdown(bo, "AsuraAllocStat", {
								Text = "Focus / Allocate Stat",
								Values = {
									"UpperMuscle",
									"LowerMuscle",
									"StrikingSpeed",
									"Stamina",
									"Durability",
									"Strength",
								},
								Default = "UpperMuscle",
								Callback = function(v)
									a0.AsuraAllocStat = _ts(v or "UpperMuscle")
								end,
							})
							be.addMissingToggle(bo, "AsuraAutoAllocateStats", {
								Text = "Auto Allocate Stat Points",
								Description = "Automatically spends available stat points on the chosen stat",
								Default = _F,
								Callback = function(v)
									a0.AsuraAutoAllocateStats = v
								end,
							})
							be.addMissingToggle(bo, "AsuraAutoBalanceMuscle", {
								Text = "Auto Balance Upper / Lower Muscle",
								Description = "Switches training stat to whichever muscle group is behind",
								Default = _F,
								Callback = function(v)
									a0.AsuraAutoBalanceMuscle = v
								end,
							})
							be.addMissingInput(bo, "AsuraTargetPowerCap", {
								Text = "Stop Training at Total Power (0=Off)",
								Default = "0",
								Placeholder = "0",
								Callback = function(v)
									a0.AsuraTargetPowerCap = _ts(v or "0")
								end,
							})
							be.addMissingInput(bo, "AsuraTargetMuscleCap", {
								Text = "Stop Training at Muscle KG (0=Off)",
								Default = "0",
								Placeholder = "0",
								Callback = function(v)
									a0.AsuraTargetMuscleCap = _ts(v or "0")
								end,
							})
							local bq = bl:AddGroupbox("Shop, Food & Trainers", "shopping-bag")
							be.addMissingDropdown(bq, "AsuraShopItemPick", {
								Text = "Shop / Food Item",
								Values = bh.getShopItemNames(),
								Default = "Burger",
								Callback = function(v)
									a0.AsuraShopItemPick = _ts(v or "Burger")
								end,
							})
							be.addMissingSlider(bq, "AsuraShopBuyQty", {
								Text = "Purchase Quantity",
								Default = 3,
								Min = 1,
								Max = 20,
								Decimals = 0,
								Callback = function(v)
									a0.AsuraShopBuyQty = _tn(v) or 3
								end,
							})
							if type(bq.AddButton) == "function" then
								bq:AddButton({
									Text = "Buy Selected Item",
									Callback = function()
										_tks(function()
											a1(
												"BuySelected",
												bh.buyShopItem,
												be.getFlag("AsuraShopItemPick", "Burger"),
												be.getFlag("AsuraShopBuyQty", 3)
											)
										end)
									end,
								})
								bq:AddButton({
									Text = "Restock All Food (Max)",
									Callback = function()
										_tks(function()
											a1("StockAllFood", bh.stockAllFood)
										end)
									end,
								})
							end
							be.addMissingToggle(bq, "AsuraAutoBuyLowFood", {
								Text = "Auto Restock Low-Hunger Food",
								Description = "Buys food automatically when hunger drops below threshold and inventory is empty",
								Default = _F,
								Callback = function(v)
									a0.AsuraAutoBuyLowFood = v
								end,
							})
							be.addMissingDropdown(bq, "AsuraTrainerCategory", {
								Text = "Trainer / NPC Category",
								Values = { "All", "Style Trainers", "Clan & Trait", "Gyms", "Food & Shops", "Jobs & Bank" },
								Default = "All",
								Callback = function(v)
									a0.AsuraTrainerCategory = _ts(v or "All")
									if
										aX
										and type(aX.Options) == "table"
										and aX.Options.AsuraTrainerPick
										and type(aX.Options.AsuraTrainerPick.SetValues) == "function"
									then
										aX.Options.AsuraTrainerPick:SetValues(
											bh.scanTrainersAndShops(a0.AsuraTrainerCategory)
										)
									end
								end,
							})
							be.addMissingDropdown(bq, "AsuraTrainerPick", {
								Text = "Trainer / Shop NPC",
								Values = bh.scanTrainersAndShops("All"),
								Default = nil,
								Callback = function(v)
									a0.AsuraTrainerPick = _ts(v or "")
								end,
							})
							if type(bq.AddButton) == "function" then
								bq:AddButton({
									Text = "Refresh Trainers & Shops",
									Callback = function()
										local br = be.getFlag("AsuraTrainerCategory", "All")
										local bs = bh.scanTrainersAndShops(br)
										if
											aX
											and type(aX.Options) == "table"
											and aX.Options.AsuraTrainerPick
											and type(aX.Options.AsuraTrainerPick.SetValues) == "function"
										then
											aX.Options.AsuraTrainerPick:SetValues(bs)
										end
										be.notify("Trainers", _sf("Found %d NPCs/shops", #bs), 2)
									end,
								})
								bq:AddButton({
									Text = "Travel & Talk to Trainer",
									Callback = function()
										_tks(function()
											a1(
												"InteractTrainer",
												bh.interactTrainer,
												be.getFlag("AsuraTrainerPick", "")
											)
										end)
									end,
								})
							end
						end
					end
					do
						local bl = aZ.TeleportTab or aW.TeleportTab
						if bl and type(bl.AddGroupbox) == "function" then
							local bm = bl:AddGroupbox("Travel Engine & Gyms", "navigation")
							be.addMissingDropdown(bm, "AsuraTravelMode", {
								Text = "Travel Method",
								Values = { "Tween", "Stepped", "Instant" },
								Default = "Tween",
								Callback = function(v)
									a0.AsuraTravelMode = _ts(v or "Tween")
								end,
							})
							be.addMissingSlider(bm, "AsuraTweenSpeedExt", {
								Text = "Travel Speed",
								Default = a0.TweenSpeed or 120,
								Min = 25,
								Max = 400,
								Decimals = 0,
								Callback = function(v)
									local bn = _tn(v) or 120
									a0.AsuraTweenSpeedExt = bn
									a0.TweenSpeed = bn
								end,
							})
							be.addMissingSlider(bm, "AsuraSafeTpOffsetY", {
								Text = "Arrival Y Offset",
								Default = 3,
								Min = 0,
								Max = 12,
								Decimals = 1,
								Callback = function(v)
									a0.AsuraSafeTpOffsetY = _tn(v) or 3
								end,
							})
							be.addMissingDropdown(bm, "AsuraGymPlacePick", {
								Text = "Gyms & Landmarks",
								Values = bi.getLocationList(),
								Default = "GYM",
								Callback = function(v)
									a0.AsuraGymPlacePick = _ts(v or "GYM")
								end,
							})
							if type(bm.AddButton) == "function" then
								bm:AddButton({
									Text = "Travel to Selected Location",
									Callback = function()
										_tks(function()
											a1(
												"TravelToPlace",
												bi.teleportToPlace,
												be.getFlag("AsuraGymPlacePick", "GYM")
											)
										end)
									end,
								})
								bm:AddButton({
									Text = "Cancel Active Travel",
									Callback = function()
										bi.cancelTravel()
										be.notify("Teleport", "Cancelled active travel", 2)
									end,
								})
							end
							local bn = bl:AddGroupbox("Player Teleports & Spectate", "users")
							be.addMissingDropdown(bn, "AsuraPlayerTpTarget", {
								Text = "Target Player",
								Values = be.getOtherPlayerNames(_T),
								Default = "-- None --",
								Callback = function(v)
									a0.AsuraPlayerTpTarget = _ts(v or "-- None --")
									if be.getFlag("AsuraSpectatePlayer", _F) then
										bi.setSpectate(a0.AsuraPlayerTpTarget)
									end
								end,
							})
							if type(bn.AddButton) == "function" then
								bn:AddButton({
									Text = "Refresh Players",
									Callback = function()
										if
											aX
											and type(aX.Options) == "table"
											and aX.Options.AsuraPlayerTpTarget
											and type(aX.Options.AsuraPlayerTpTarget.SetValues) == "function"
										then
											aX.Options.AsuraPlayerTpTarget:SetValues(be.getOtherPlayerNames(_T))
										end
									end,
								})
								bn:AddButton({
									Text = "Travel to Player",
									Callback = function()
										_tks(function()
											a1(
												"TravelToPlayer",
												bi.teleportToPlayer,
												be.getFlag("AsuraPlayerTpTarget", "-- None --"),
												nil,
												_F
											)
										end)
									end,
								})
								bn:AddButton({
									Text = "TP Behind Player",
									Callback = function()
										_tks(function()
											a1(
												"TpBehindPlayer",
												bi.teleportToPlayer,
												be.getFlag("AsuraPlayerTpTarget", "-- None --"),
												"Instant",
												_T
											)
										end)
									end,
								})
							end
							be.addMissingToggle(bn, "AsuraFollowPlayer", {
								Text = "Follow / Stick to Player",
								Default = _F,
								Callback = function(v)
									a0.AsuraFollowPlayer = v
								end,
							})
							be.addMissingToggle(bn, "AsuraSpectatePlayer", {
								Text = "Spectate Target",
								Default = _F,
								Callback = function(v)
									a0.AsuraSpectatePlayer = v
									bi.setSpectate(v and be.getFlag("AsuraPlayerTpTarget", "-- None --") or nil)
								end,
							})
							local bo = bl:AddGroupbox("Persistent Disk Waypoints", "bookmark")
							local bq = bi.loadWaypoints()
							be.addMissingInput(bo, "AsuraWaypointName", {
								Text = "Waypoint Name",
								Default = "",
								Placeholder = "e.g. SecretSpot",
								Callback = function(v)
									a0.AsuraWaypointName = _ts(v or "")
								end,
							})
							be.addMissingDropdown(bo, "AsuraSavedWaypointPick", {
								Text = "Saved Waypoints",
								Values = #bq > 0 and bq or { "-- None --" },
								Default = bq[1] or "-- None --",
								Callback = function(v)
									a0.AsuraSavedWaypointPick = _ts(v or "")
								end,
							})
							if type(bo.AddButton) == "function" then
								bo:AddButton({
									Text = "Save Waypoint to Disk",
									Callback = function()
										a1("SaveWaypoint", bi.saveWaypoint, be.getFlag("AsuraWaypointName", ""))
									end,
								})
								bo:AddButton({
									Text = "Teleport to Waypoint",
									Callback = function()
										_tks(function()
											a1(
												"TpWaypoint",
												bi.teleportToWaypoint,
												be.getFlag("AsuraSavedWaypointPick", "")
											)
										end)
									end,
								})
								bo:AddButton({
									Text = "Delete Waypoint",
									Callback = function()
										a1(
											"DeleteWaypoint",
											bi.deleteWaypoint,
											be.getFlag("AsuraSavedWaypointPick", "")
										)
									end,
								})
							end
						end
					end
					do
						local bl = aZ.PlayerTab or aW.PlayerTab
						if bl and type(bl.AddGroupbox) == "function" then
							local bm = bl:AddGroupbox("Speed, Flight & Jump Tuning", "wind")
							be.addMissingToggle(bm, "AsuraCFrameSpeedEnabled", {
								Text = "CFrame Speed",
								Description = "Moves character smoothly along MoveDirection without WalkSpeed tampering",
								Default = _F,
								Callback = function(v)
									a0.AsuraCFrameSpeedEnabled = v
								end,
							})
							be.addMissingSlider(bm, "AsuraCFrameSpeedValue", {
								Text = "CFrame Speed Value",
								Default = 36,
								Min = 10,
								Max = 200,
								Decimals = 0,
								Callback = function(v)
									a0.AsuraCFrameSpeedValue = _tn(v) or 36
								end,
							})
							be.addMissingToggle(bm, "AsuraAntiSlowdown", {
								Text = "Anti Slowdown",
								Description = "Keeps WalkSpeed from dropping below 16 during fatigue or stun",
								Default = _F,
								Callback = function(v)
									a0.AsuraAntiSlowdown = v
								end,
							})
							be.addMissingDropdown(bm, "AsuraFlyMode", {
								Text = "Fly Mode",
								Values = { "CFrame", "BodyVelocity" },
								Default = "CFrame",
								Callback = function(v)
									a0.AsuraFlyMode = _ts(v or "CFrame")
									if
										not be.getFlag("FlyEnabled", _F) and not be.getFlag("AsuraCFrameFlyEnabled", _F)
									then
										bj.stopFly()
									end
								end,
							})
							local bn = be.addMissingToggle(bm, "AsuraCFrameFlyEnabled", {
								Text = "CFrame Fly (Hold Shift Boost)",
								Description = "Anchored camera-relative flight (WASD + Space/E + LCtrl/Q)",
								Default = _F,
								Callback = function(v)
									a0.AsuraCFrameFlyEnabled = v
									if not v then
										bj.stopFly()
									end
								end,
							})
							if bn and aX and type(aX.BindKeybind) == "function" then
								_pc(aX.BindKeybind, aX, bn, { Mode = "Toggle" })
							end
							be.addMissingSlider(bm, "AsuraFlyBoostMult", {
								Text = "Fly Shift Boost Multiplier",
								Default = 1.75,
								Min = 1,
								Max = 4,
								Decimals = 2,
								Callback = function(v)
									a0.AsuraFlyBoostMult = _tn(v) or 1.75
								end,
							})
							be.addMissingToggle(bm, "AsuraNoclipPhase", {
								Text = "Noclip (Phase)",
								Default = _F,
								Callback = function(v)
									a0.AsuraNoclipPhase = v
									if not v then
										bj.restoreNoclip()
									end
								end,
							})
							be.addMissingToggle(bm, "AsuraAirJumpVelMode", {
								Text = "Velocity Infinite Jump",
								Description = "Applies upward velocity impulse on JumpRequest",
								Default = _F,
								Callback = function(v)
									a0.AsuraAirJumpVelMode = v
								end,
							})
							be.addMissingSlider(bm, "AsuraAirJumpBoost", {
								Text = "Air Jump Velocity",
								Default = 55,
								Min = 25,
								Max = 150,
								Decimals = 0,
								Callback = function(v)
									a0.AsuraAirJumpBoost = _tn(v) or 55
								end,
							})
							be.addMissingToggle(bm, "AsuraCustomJumpEnabled", {
								Text = "Custom JumpPower",
								Default = _F,
								Callback = function(v)
									a0.AsuraCustomJumpEnabled = v
									bj.applyJumpAndGravity()
								end,
							})
							be.addMissingSlider(bm, "AsuraCustomJumpPower", {
								Text = "JumpPower",
								Default = 50,
								Min = 10,
								Max = 250,
								Decimals = 0,
								Callback = function(v)
									a0.AsuraCustomJumpPower = _tn(v) or 50
									bj.applyJumpAndGravity()
								end,
							})
							be.addMissingToggle(bm, "AsuraCustomGravityEnabled", {
								Text = "Custom Gravity",
								Default = _F,
								Callback = function(v)
									a0.AsuraCustomGravityEnabled = v
									bj.applyJumpAndGravity()
								end,
							})
							be.addMissingSlider(bm, "AsuraCustomGravity", {
								Text = "Workspace Gravity",
								Default = 196.2,
								Min = 10,
								Max = 400,
								Decimals = 1,
								Callback = function(v)
									a0.AsuraCustomGravity = _tn(v) or 196.2
									bj.applyJumpAndGravity()
								end,
							})
							be.addMissingToggle(bm, "AsuraAntiVoid", {
								Text = "Anti Void",
								Description = "Returns you to last safe ground if you fall under Void Floor Y",
								Default = _F,
								Callback = function(v)
									a0.AsuraAntiVoid = v
								end,
							})
							be.addMissingSlider(bm, "AsuraVoidFloorY", {
								Text = "Void Floor Y",
								Default = -120,
								Min = -500,
								Max = 0,
								Decimals = 0,
								Callback = function(v)
									a0.AsuraVoidFloorY = _tn(v) or -120
								end,
							})
							local bo = bl:AddGroupbox("Character Tuning & Camera", "user")
							be.addMissingToggle(bo, "AsuraCharFreeze", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									a0.AsuraCharFreeze = v
									bk.setFreeze(v)
								end,
							})
							be.addMissingToggle(bo, "AsuraCharSit", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(v)
									a0.AsuraCharSit = v
									bk.setSit(v)
								end,
							})
							be.addMissingToggle(bo, "AsuraCharRagdoll", {
								Text = "Ragdoll (PlatformStand)",
								Default = _F,
								Callback = function(v)
									a0.AsuraCharRagdoll = v
									bk.setRagdoll(v)
								end,
							})
							be.addMissingToggle(bo, "AsuraCharInvisible", {
								Text = "Client Invisible",
								Default = _F,
								Callback = function(v)
									a0.AsuraCharInvisible = v
									bk.setInvisible(v)
								end,
							})
							be.addMissingToggle(bo, "AsuraCharSpin", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									a0.AsuraCharSpin = v
								end,
							})
							be.addMissingSlider(bo, "AsuraCharSpinSpeed", {
								Text = "Spin Speed",
								Default = 30,
								Min = 1,
								Max = 180,
								Decimals = 0,
								Callback = function(v)
									a0.AsuraCharSpinSpeed = _tn(v) or 30
								end,
							})
							be.addMissingToggle(bo, "AsuraCharScaleEnabled", {
								Text = "Custom Character Scale (R15)",
								Default = _F,
								Callback = function(v)
									a0.AsuraCharScaleEnabled = v
									bk.setScale(v, be.getFlag("AsuraCharScale", 1))
								end,
							})
							be.addMissingSlider(bo, "AsuraCharScale", {
								Text = "Character Scale",
								Default = 1,
								Min = 0.4,
								Max = 3.5,
								Decimals = 2,
								Callback = function(v)
									a0.AsuraCharScale = _tn(v) or 1
									if be.getFlag("AsuraCharScaleEnabled", _F) then
										bk.setScale(_T, a0.AsuraCharScale)
									end
								end,
							})
							be.addMissingToggle(bo, "AsuraCharBigHead", {
								Text = "Big Head",
								Default = _F,
								Callback = function(v)
									a0.AsuraCharBigHead = v
									bk.setBigHead(v)
								end,
							})
							be.addMissingToggle(bo, "AsuraCustomFovEnabled", {
								Text = "Custom Field of View",
								Default = _F,
								Callback = function(v)
									a0.AsuraCustomFovEnabled = v
									bk.applyCameraTuning()
								end,
							})
							be.addMissingSlider(bo, "AsuraCustomFov", {
								Text = "Field of View",
								Default = 70,
								Min = 30,
								Max = 120,
								Decimals = 0,
								Callback = function(v)
									a0.AsuraCustomFov = _tn(v) or 70
									bk.applyCameraTuning()
								end,
							})
							be.addMissingToggle(bo, "AsuraInfiniteZoom", {
								Text = "Infinite Camera Zoom",
								Default = _F,
								Callback = function(v)
									a0.AsuraInfiniteZoom = v
									bk.applyCameraTuning()
								end,
							})
							if type(bo.AddButton) == "function" then
								bo:AddButton({
									Text = "Launch Upward",
									Callback = function()
										bk.launchSelf(_F)
									end,
								})
								bo:AddButton({
									Text = "Super Launch",
									Callback = function()
										bk.launchSelf(_T)
									end,
								})
								bo:AddButton({
									Text = "Reset & Respawn at Spot",
									Callback = function()
										bk.resetAtSpot()
									end,
								})
							end
						end
					end
					do
						if a7 then
							be.connectSignal(a7.JumpRequest, function()
								if M3.Unloaded or S.Unloaded then
									return
								end
								if be.getFlag("InfiniteJump", _F) or be.getFlag("AsuraAirJumpVelMode", _F) then
									if be.getFlag("AsuraAirJumpVelMode", _F) then
										bj.triggerAirJump()
									end
								end
							end)
						end
						if a4 then
							local function bl()
								local bm = be.getOtherPlayerNames(_T)
								if aX and type(aX.Options) == "table" then
									for _, bn in _ip({ "AsuraInspectTarget", "AsuraPlayerTpTarget" }) do
										local bo = aX.Options[bn]
										if bo and type(bo.SetValues) == "function" then
											_pc(bo.SetValues, bo, bm)
										end
									end
								end
							end
							be.connectSignal(a4.PlayerAdded, function()
								if M3.Unloaded or S.Unloaded then
									return
								end
								task.defer(bl)
							end)
							be.connectSignal(a4.PlayerRemoving, function()
								if M3.Unloaded or S.Unloaded then
									return
								end
								task.defer(bl)
							end)
						end
						if bc then
							be.connectSignal(bc.CharacterAdded, function()
								if M3.Unloaded or S.Unloaded then
									return
								end
								M3.FlyCFrame = nil
								table.clear(M3.SavedCollide)
								table.clear(M3.SavedTransparency)
								table.clear(M3.SavedBodyScales)
								_tkw(0.25)
								if M3.Unloaded or S.Unloaded then
									return
								end
								if M3.PendingRespawnCF then
									local cf = M3.PendingRespawnCF
									M3.PendingRespawnCF = nil
									local r = be.getRoot(bc)
									if r then
										r.AssemblyLinearVelocity = _V3.zero
										r.CFrame = cf + _vn(0, 3, 0)
									end
								end
								if be.getFlag("AsuraCharInvisible", _F) then
									bk.setInvisible(_T)
								end
								if be.getFlag("AsuraCharScaleEnabled", _F) then
									bk.setScale(_T, be.getFlag("AsuraCharScale", 1))
								end
								if be.getFlag("AsuraCharBigHead", _F) then
									bk.setBigHead(_T)
								end
								bj.applyJumpAndGravity()
							end)
						end
						_tin(S.StepHooks, {
							name = "Mod03_StatsTeleportsPlayer",
							fn = function(dt)
								if M3.Unloaded or S.Unloaded then
									return
								end
								local bl = be.now()
								a1("Mod03.Stats", bf.step, bl)
								a1("Mod03.ShopTrainers", bh.step, bl)
								a1("Mod03.Teleports", bi.step, bl)
								a1("Mod03.Speed", bj.stepSpeed, dt)
								a1("Mod03.Noclip", bj.stepNoclip)
								a1("Mod03.AntiVoid", bj.stepAntiVoid)
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod03_FlyAndCharTuning",
							fn = function(dt)
								if M3.Unloaded or S.Unloaded then
									return
								end
								a1("Mod03.Fly", bj.stepFly, dt)
								a1("Mod03.CharTuning", bk.step, dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							M3.Unloaded = _T
							bi.cancelTravel()
							bi.setSpectate(nil)
							be.disconnectList(M3.Connections)
							bj.stopFly()
							bj.restoreNoclip()
							bj.setWalkSpeed(_F)
							bk.setFreeze(_F)
							bk.setSit(_F)
							bk.setRagdoll(_F)
							bk.setInvisible(_F)
							bk.setScale(_F)
							bk.setBigHead(_F)
							local bl = be.getHum(bc)
							if bl and M3.OrigJumpPower ~= nil then
								bl.UseJumpPower = M3.OrigUseJumpPower ~= _F
								bl.JumpPower = M3.OrigJumpPower
								if M3.OrigJumpHeight ~= nil then
									bl.JumpHeight = M3.OrigJumpHeight
								end
								M3.OrigJumpPower = nil
								M3.OrigJumpHeight = nil
								M3.OrigUseJumpPower = nil
							end
							local ws = be.getWorkspace()
							if ws and M3.OrigGravity ~= nil then
								ws.Gravity = M3.OrigGravity
								M3.OrigGravity = nil
							end
							local bm = be.getCamera()
							if bm and M3.OrigFov ~= nil then
								bm.FieldOfView = M3.OrigFov
								M3.OrigFov = nil
							end
							if bc and M3.OrigMaxZoom ~= nil then
								bc.CameraMaxZoomDistance = M3.OrigMaxZoom
								M3.OrigMaxZoom = nil
							end
						end)
						bd.Util = be
						bd.Stats = bf
						bd.ShopTrainers = bh
						bd.Teleports = bi
						bd.Movement = bj
						bd.CharTuning = bk
						bd.State = M3
					end
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
		do
			local aV = (function()
				return function(aW)
					if type(aW) ~= "table" then
						return
					end
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S or {}
					local a0 = aW.State or {}
					local a1 = aW.Connections or {}
					local a2 = aW.PlayerESPObjects or {}
					local a3 = aW.PlaceESPObjects or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or a0
					S.Connections = S.Connections or a1
					local function a4(a5)
						if type(a5) ~= "string" then
							return nil
						end
						if type(_G) == "table" then
							local a6 = _rg(_G, a5)
							if a6 ~= nil then
								return a6
							end
							local a7 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(a7) == "function" then
								local ok, a8 = _pc(a7)
								if ok and type(a8) == "table" then
									local a9 = _rg(a8, a5)
									if a9 ~= nil then
										return a9
									end
								end
							end
						end
						return nil
					end
					local function a5()
						local a6 = a4("getgenv")
						if type(a6) == "function" then
							local ok, a7 = _pc(a6)
							if ok and type(a7) == "table" then
								return a7
							end
						end
						return _G
					end
					local function a6(a7)
						if game and type(game.GetService) == "function" then
							local ok, a8 = _pc(game.GetService, game, a7)
							if ok and a8 then
								return a8
							end
						end
						return nil
					end
					local a7 = aW.Players or a6("Players")
					local a8 = aW.ReplicatedStorage or a6("ReplicatedStorage")
					local a9 = aW.RunService or a6("RunService")
					local a_ = aW.TweenService or a6("TweenService")
					local ba = aW.UserInputService or a6("UserInputService")
					local bc = aW.TeleportService or a6("TeleportService")
					local bd = aW.HttpService or a6("HttpService")
					local be = a6("Lighting")
					local bf = aW.VirtualUser or a6("VirtualUser")
					local bh = aW.VirtualInputManager or a6("VirtualInputManager")
					local bi = a6("GuiService")
					local bj = a6("Stats")
					local bk = a6("CoreGui")
					local bl = a6("ScriptContext")
					local bm = a6("MarketplaceService")
					local bn = a6("TextChatService")
					local bo = aW.LocalPlayer or (a7 and a7.LocalPlayer)
					local bq = aW.CLEAN_SLUG or "Asura"
					local br = aW.PLACE_KEYWORDS
						or {
							"Spawn",
							"GYM",
							"Champion's GYM",
							"GYM Rats",
							"7th Collections",
							"2016 Cuts",
							"Roadworks",
							"Burger",
							"Chicken",
							"Protein Shake",
							"Bank",
						}
					local bs = aW.STAFF_ROLES
						or {
							"Trial",
							"Moderator",
							"Head Admin",
							"HeadAdmin",
							"Developer",
							"Developers",
							"Co-Creator",
							"Owner",
							"Admin",
						}
					local bt = aW.safeCall
						or function(bu, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bv, bw = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(bq) .. ":M04:" .. _ts(bu) .. "] " .. _ts(bv))
							end
							return ok, bv, bw
						end
					local bu = aW.clearConnection
						or function(bv)
							local bw = a1[bv]
							if
								bw
								and (
									_tf(bw) == "RBXScriptConnection"
									or (type(bw) == "table" and type(bw.Disconnect) == "function")
								)
							then
								_pc(function()
									bw:Disconnect()
								end)
							end
							a1[bv] = nil
						end
					local bv = aW.getFlag
						or function(bw, bx)
							if type(a0) == "table" and a0[bw] ~= nil then
								return a0[bw]
							end
							if aX and aX.Flags and aX.Flags[bw] ~= nil then
								return aX.Flags[bw]
							end
							if
								aX
								and aX.Options
								and type(aX.Options[bw]) == "table"
								and aX.Options[bw].Value ~= nil
							then
								return aX.Options[bw].Value
							end
							if
								aX
								and aX.Toggles
								and type(aX.Toggles[bw]) == "table"
								and aX.Toggles[bw].Value ~= nil
							then
								return aX.Toggles[bw].Value
							end
							return bx
						end
					local function bw(bx)
						if not aX then
							return _F
						end
						local by = aX.Options
						local bz = aX.Toggles
						return (by == nil or by[bx] == nil) and (bz == nil or bz[bx] == nil)
					end
					local function bx(by, bz, bA, bB)
						if aX and type(aX.Notify) == "function" then
							_pc(function()
								aX:Notify({
									Title = _ts(by or "Asura"),
									Description = _ts(bz or ""),
									Time = _tn(bA) or 3,
									Duration = _tn(bA) or 3,
									Type = bB,
								})
							end)
						end
					end
					local function by()
						if workspace ~= nil then
							return workspace
						end
						return a6("Workspace")
					end
					local function bz()
						local ws = by()
						return ws and ws.CurrentCamera or nil
					end
					local function bA(bB)
						local p = bB or bo
						if not p then
							return nil
						end
						return p.Character
					end
					local function bB(bC)
						local bD = nil
						if _tf(bC) == "Instance" then
							if bC:IsA("Player") then
								bD = bC.Character
							else
								bD = bC
							end
						else
							bD = bA(bo)
						end
						if not bD or _tf(bD) ~= "Instance" or type(bD.FindFirstChild) ~= "function" then
							return nil
						end
						return bD:FindFirstChild("HumanoidRootPart")
							or bD:FindFirstChild("Torso")
							or bD:FindFirstChild("UpperTorso")
							or bD.PrimaryPart
					end
					local function bC(bD)
						local bE = nil
						if _tf(bD) == "Instance" then
							if bD:IsA("Player") then
								bE = bD.Character
							else
								bE = bD
							end
						else
							bE = bA(bo)
						end
						if not bE or _tf(bE) ~= "Instance" or type(bE.FindFirstChildOfClass) ~= "function" then
							return nil
						end
						return bE:FindFirstChildOfClass("Humanoid")
					end
					local bD = aW.findRemote
						or function(bE)
							if not a8 or type(bE) ~= "string" or #bE == 0 then
								return nil
							end
							local bF = a8:FindFirstChild("Events")
							if bF then
								local bG = bF:FindFirstChild(bE, _T)
								if bG and (bG:IsA("RemoteEvent") or bG:IsA("RemoteFunction")) then
									return bG
								end
							end
							local bG = a8:FindFirstChild(bE, _T)
							if bG and (bG:IsA("RemoteEvent") or bG:IsA("RemoteFunction")) then
								return bG
							end
							return nil
						end
					local bE = aW.fireRemote
						or function(bF, ...)
							local bG = bD(bF)
							if bG and bG:IsA("RemoteEvent") then
								bt("Remote:" .. bF, bG.FireServer, bG, ...)
								return _T
							elseif bG and bG:IsA("RemoteFunction") then
								local bH = { ... }
								local ok, bI = bt("RemoteFn:" .. bF, function()
									return bG:InvokeServer(table.unpack(bH))
								end)
								return ok, bI
							end
							return _F
						end
					local function bF(bG, fn)
						for _, bH in _ip(S.StepHooks) do
							if type(bH) == "table" and bH.name == bG then
								bH.fn = fn
								return
							end
						end
						_tin(S.StepHooks, { name = bG, fn = fn })
					end
					local function bG(bH, fn)
						for _, bI in _ip(S.RenderHooks) do
							if type(bI) == "table" and bI.name == bH then
								bI.fn = fn
								return
							end
						end
						_tin(S.RenderHooks, { name = bH, fn = fn })
					end
					local function bH(fn)
						if type(fn) == "function" then
							_tin(S.UnloadHooks, fn)
						end
					end
					aW.VisualsExt = aW.VisualsExt or {}
					local bI = aW.VisualsExt
					do
						local bJ = {
							ESPGlow = _T,
							ESPTracers = _F,
							EspFont = "JetBrains Mono",
							BoxType = "2D",
							GlowT1 = 0.75,
							GlowT2 = 0.75,
							BoxTopColor = _cr(0, 225, 255),
							BoxBotColor = _cr(255, 255, 255),
							EspTextSize = 13,
							StreamProofESP = _F,
							GymESP = _F,
							GymESPColor = _cr(115, 235, 160),
							ItemESP = _F,
							ItemESPColor = _cr(255, 200, 75),
							TrainerESP = _F,
							TrainerESPColor = _cr(205, 145, 255),
							FullBright = _F,
							NoFog = _F,
							ForceTime = _F,
							ForceHour = 14,
							FOVChanger = _F,
							FOVValue = 75,
							InfZoom = _F,
							Freecam = _F,
							FreecamSpeed = 80,
							GraphicsOptimizer = _F,
							HidePlayers = _F,
							Disable3DRendering = _F,
							HideScreenAFK = _F,
							FPSCapEnabled = _F,
							FPSCap = 60,
							FreezeChar = _F,
							SitChar = _F,
							SpinChar = _F,
							SpinSpeed = 24,
							InvisibleChar = _F,
							BigHead = _F,
							CharScale = 1.0,
							StaffAutoHop = _F,
							StaffAutoLeave = _F,
							ProximityAlert = _F,
							ProximityDist = 45,
							CombatProximityAlert = _F,
							IdleKeepAlive = _F,
							IdleInterval = 240,
							AutoRejoinDisconnect = _F,
							SuppressErrors = _F,
							ServerBrowserOrder = "Smallest",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 100,
							ServerPick = "",
							RecentServerPick = "",
							HopTimer = _F,
							HopTimerMinutes = 30,
							WebhookURL = "",
							WebhookStaffAlert = _F,
							WebhookProximity = _F,
							WebhookServerHop = _F,
							WebhookDeath = _F,
						}
						for k, v in _pr(bJ) do
							if a0[k] == nil then
								a0[k] = v
							end
						end
					end
					local M4 = {
						Conns = {},
						Labels = {},
						StartTime = os.clock(),
						FPSValue = 60,
						FPSFrameCount = 0,
						FPSLastSample = os.clock(),
						GameTitle = "Asura",
						Slimetime = {
							Holder = nil,
							Cache = {},
							Threads = {},
							Conns = {},
							ShowLocalPlayer = _F,
							EspFontFace = nil,
							EspFontEnum = Enum.Font.Code,
							WhitelistMap = {},
							FilterActive = _F,
							HidePredicates = {},
							DisabledCfg = nil,
						},
						WorldESP = { GymStations = {}, WorldItems = {}, Trainers = {}, Places = {}, Custom = {} },
						WorldEspConns = {},
						LightingSaved = nil,
						AtmosphereSaved = {},
						EffectsSaved = {},
						TerrainSaved = nil,
						SavedFOV = nil,
						SavedMaxZoom = nil,
						Freecam = { Active = _F, CF = nil, Yaw = 0, Pitch = 0, SavedType = nil },
						HiddenParts = {},
						InvisibleSaved = {},
						HideScreenGui = nil,
						HideScreenLabel = nil,
						SpinAngle = 0,
						StaffRoleCache = {},
						AlertedProximity = {},
						ChatSpyConns = {},
						ChatSpyGui = nil,
						ChatSpyList = nil,
						ChatSpyLines = {},
						AntiKickInstalled = _F,
						AutoRejoinInstalled = _F,
						IdleLastPulseAt = os.clock(),
						LastAfkTpAt = 0,
						DeathBoundChar = nil,
						PublicServers = {},
						ServerLabelMap = {},
						SelectedServerLabel = nil,
						RecentServers = {},
						RecentLabelMap = {},
						SelectedRecentLabel = nil,
						HopTimer = { Generation = 0, Active = _F, Deadline = 0 },
						LeaderboardMap = {},
						ChampionsGymPart = nil,
						WebhookCooldowns = {},
						StepAcc = { WorldEsp = 0, Staff = 0, Proximity = 0, Status = 0, Idle = 0, AfkTp = 0, Perf = 0 },
					}
					S.State.Mod04 = M4
					bI.M4 = M4
					bI.ESPObjects = {
						Players = a2,
						Places = a3,
						Slimetime = M4.Slimetime.Cache,
						GymStations = M4.WorldESP.GymStations,
						WorldItems = M4.WorldESP.WorldItems,
						Trainers = M4.WorldESP.Trainers,
						Custom = M4.WorldESP.Custom,
					}
					do
						local bJ = {
							"treadmill",
							"squat",
							"squatrack",
							"bench",
							"benchpress",
							"pullup",
							"pull-up",
							"punching",
							"striking",
							"heavybag",
							"sandbag",
							"roadwork",
							"dumbell",
							"dumbbell",
							"barbell",
						}
						local bK = {
							"crate",
							"delivery",
							"drop",
							"loot",
							"bag",
							"cash",
							"money",
							"coin",
							"asuracoin",
							"voucher",
							"burger",
							"chicken",
							"protein",
							"drink",
							"energy",
							"medkit",
							"bandage",
							"chest",
						}
						local bL = {
							"trainer",
							"master",
							"sensei",
							"coach",
							"style",
							"clerk",
							"banker",
							"shop",
							"vendor",
							"npc",
							"jobboard",
							"quest",
							"trial",
						}
						local bM = {
							["Trial"] = _T,
							["Moderator"] = _T,
							["Head Admin"] = _T,
							["HeadAdmin"] = _T,
							["Developer"] = _T,
							["Developers"] = _T,
							["Co-Creator"] = _T,
							["Owner"] = _T,
							["Admin"] = _T,
							["Staff"] = _T,
							["Mod"] = _T,
						}
						local function bN(bO, bP)
							local bQ = _ts(bO or ""):lower()
							for _, kw in _ip(bP) do
								if bQ:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bO(bP)
							if not a7 or _tf(bP) ~= "Instance" then
								return _F
							end
							for _, bQ in _ip(a7:GetPlayers()) do
								if bQ.Character and (bP == bQ.Character or bP:IsDescendantOf(bQ.Character)) then
									return _T
								end
							end
							return _F
						end
						local function bP(bQ)
							if _tf(bQ) ~= "Instance" or not bQ.Parent then
								return nil
							end
							if bQ:IsA("BasePart") then
								return bQ
							end
							if bQ:IsA("Model") then
								return bQ.PrimaryPart
									or bQ:FindFirstChild("HumanoidRootPart")
									or bQ:FindFirstChild("Head")
									or bQ:FindFirstChildWhichIsA("BasePart", _T)
							end
							return bQ:FindFirstChildWhichIsA("BasePart", _T)
						end
						local function bQ(bR)
							if _tf(bR) == "Vector3" then
								return bR
							elseif _tf(bR) == "CFrame" then
								return bR.Position
							elseif _tf(bR) == "Instance" and bR.Parent then
								if bR:IsA("BasePart") then
									return bR.Position
								elseif bR:IsA("Attachment") then
									return bR.WorldPosition
								elseif bR:IsA("Model") then
									local bS = bP(bR)
									if bS then
										return bS.Position
									end
									local ok, cf = _pc(bR.GetPivot, bR)
									if ok and _tf(cf) == "CFrame" then
										return cf.Position
									end
								else
									local bS = bR:FindFirstChildWhichIsA("BasePart", _T)
									if bS then
										return bS.Position
									end
								end
							end
							return nil
						end
						local function bR(bS)
							if _tf(bS) == "CFrame" then
								return bS
							elseif _tf(bS) == "Vector3" then
								return _cf(bS)
							elseif _tf(bS) == "Instance" and bS.Parent then
								if bS:IsA("BasePart") then
									return bS.CFrame
								elseif bS:IsA("Model") then
									local ok, cf = _pc(bS.GetPivot, bS)
									if ok and _tf(cf) == "CFrame" then
										return cf
									end
									local bT = bP(bS)
									if bT then
										return bT.CFrame
									end
								else
									local bT = bS:FindFirstChildWhichIsA("BasePart", _T)
									if bT then
										return bT.CFrame
									end
								end
							end
							return nil
						end
						local function bS(bT)
							local bU = _tn(bT)
							if not bU then
								return _ts(bT or "0")
							end
							if bU >= 1000000 then
								return _sf("%.2fM", bU / 1000000)
							elseif bU >= 1000 then
								return _sf("%.1fK", bU / 1000)
							end
							return _ts(_mf(bU))
						end
						local function bT(bU)
							local bV = _mx(0, _mf(_tn(bU) or 0))
							if bV >= 3600 then
								return _sf("%dh %02dm", _mf(bV / 3600), _mf((bV % 3600) / 60))
							elseif bV >= 60 then
								return _sf("%dm %02ds", _mf(bV / 60), bV % 60)
							end
							return _sf("%ds", bV)
						end
						local function bU()
							if M4.ChampionsGymPart and M4.ChampionsGymPart.Parent then
								return M4.ChampionsGymPart
							end
							local ws = by()
							if not ws then
								return nil
							end
							local bV = ws:FindFirstChild("Regions")
								or ws:FindFirstChild("Areas")
								or ws:FindFirstChild("Zones")
							if bV then
								local bW = bV:FindFirstChild("Champion's GYM") or bV:FindFirstChild("ChampionsGym")
								if bW then
									local bX = bP(bW)
									M4.ChampionsGymPart = bX
									return bX
								end
							end
							for _, bW in _ip(ws:GetDescendants()) do
								if bW:IsA("BasePart") and bW.Name:lower():find("champion", 1, _T) then
									M4.ChampionsGymPart = bW
									return bW
								end
							end
							return nil
						end
						local function bV(bW)
							if _tf(bW) ~= "Vector3" then
								return _F
							end
							local bX = bU()
							if not bX or not bX:IsA("BasePart") then
								return _F
							end
							local bY = bX.CFrame:PointToObjectSpace(bW)
							local sz = bX.Size
							return _ma(bY.X) <= (sz.X * 0.5 + 3)
								and _ma(bY.Y) <= (sz.Y * 0.5 + 6)
								and _ma(bY.Z) <= (sz.Z * 0.5 + 3)
						end
						local function bW()
							if not bo then
								return
							end
							local bX = bo:FindFirstChild("PlayerGui")
							if not bX then
								return
							end
							local lb = bX:FindFirstChild("Leaderboard")
							local bY = lb and lb:FindFirstChild("ScrollingFrame")
							if not bY then
								return
							end
							table.clear(M4.LeaderboardMap)
							for _, bZ in _ip(bY:GetChildren()) do
								if bZ:IsA("GuiObject") then
									local b0 = bZ:GetAttribute("RealName")
									if type(b0) == "string" and #b0 > 0 then
										local b1 = bZ:GetAttribute("Clan")
										local b2 = bZ:GetAttribute("TotalPower") or bZ:GetAttribute("TotalPowerNumber")
										M4.LeaderboardMap[b0] = { Row = bZ, Clan = b1, TotalPower = b2 }
									end
								end
							end
						end
						local function bX(bY)
							if not bY then
								return nil
							end
							local c = bY:GetAttribute("Clan") or bY:GetAttribute("Gang") or bY:GetAttribute("Faction")
							if c ~= nil and _ts(c) ~= "" and _ts(c) ~= "None" then
								return _ts(c)
							end
							local bZ = bY.Character
							if bZ then
								local cc = bZ:GetAttribute("Clan") or bZ:GetAttribute("Gang")
								if cc ~= nil and _ts(cc) ~= "" and _ts(cc) ~= "None" then
									return _ts(cc)
								end
							end
							local b0 = M4.LeaderboardMap[bY.Name]
							if b0 and b0.Clan and _ts(b0.Clan) ~= "" then
								return _ts(b0.Clan)
							end
							return nil
						end
						local function bY(bZ)
							if not bZ then
								return nil
							end
							local tp = bZ:GetAttribute("TotalPowerNumber")
								or bZ:GetAttribute("TotalPower")
								or bZ:GetAttribute("Power")
							if tp ~= nil then
								return tp
							end
							local b0 = bZ.Character
							if b0 then
								local b1 = b0:GetAttribute("TotalPowerNumber") or b0:GetAttribute("TotalPower")
								if b1 ~= nil then
									return b1
								end
							end
							for _, b1 in _ip({ "leaderstats", "Data", "Stats", "Values" }) do
								local f = bZ:FindFirstChild(b1)
								if f then
									local v = f:FindFirstChild("TotalPowerNumber") or f:FindFirstChild("TotalPower")
									if v and v:IsA("ValueBase") then
										return v.Value
									end
								end
							end
							local b1 = M4.LeaderboardMap[bZ.Name]
							if b1 and b1.TotalPower ~= nil then
								return b1.TotalPower
							end
							return nil
						end
						local function bZ(b0)
							if not b0 or _tf(b0) ~= "Instance" or type(b0.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local b1 = b0:FindFirstChildOfClass("Tool")
							if b1 then
								return b1.Name
							end
							return nil
						end
						local function b0(b1)
							if type(b1) ~= "string" or #b1 == 0 then
								return _F
							end
							if bM[b1] then
								return _T
							end
							local b2 = b1:lower()
							for _, kw in _ip(bs) do
								if b2:find(kw:lower(), 1, _T) then
									return _T
								end
							end
							if
								b2:find("staff", 1, _T)
								or b2:find("admin", 1, _T)
								or b2:find("mod", 1, _T)
								or b2:find("dev", 1, _T)
								or b2:find("owner", 1, _T)
							then
								return _T
							end
							return _F
						end
						local function b1(b2)
							if not b2 or _tf(b2) ~= "Instance" then
								return nil
							end
							local b3 = b2.UserId
							local b4 = M4.StaffRoleCache[b3]
							if b4 ~= nil then
								return b4 ~= _F and b4 or nil
							end
							if game.CreatorId and game.CreatorId > 0 and b3 == game.CreatorId then
								M4.StaffRoleCache[b3] = "Creator"
								return "Creator"
							end
							for _, b5 in _ip({ "Role", "Rank", "Staff", "AdminRole", "StaffRank" }) do
								local b6 = b2:GetAttribute(b5)
								if b6 ~= nil then
									local s = _ts(b6)
									if b6 == _T then
										s = "Staff"
									end
									if b0(s) then
										M4.StaffRoleCache[b3] = s
										return s
									end
								end
							end
							if game.CreatorType == Enum.CreatorType.Group and game.CreatorId and game.CreatorId > 0 then
								local ok, b5 = _pc(b2.GetRoleInGroup, b2, game.CreatorId)
								if ok and type(b5) == "string" and b0(b5) then
									M4.StaffRoleCache[b3] = b5
									return b5
								end
							end
							M4.StaffRoleCache[b3] = _F
							return nil
						end
						local function b2()
							local b3 = {}
							local ws = by()
							if not ws then
								return b3
							end
							local b4 = {}
							for _, b5 in _ip(ws:GetDescendants()) do
								if not b4[b5] and (b5:IsA("Model") or b5:IsA("BasePart")) and not bO(b5) then
									if bN(b5.Name, bJ) then
										local b6 = bP(b5)
										if b6 then
											b4[b5] = _T
											_tin(b3, { instance = b5, part = b6, name = b5.Name })
										end
									end
								end
							end
							return b3
						end
						local function b3()
							local b4 = {}
							local ws = by()
							if not ws then
								return b4
							end
							local b5 = {}
							local b6 = {}
							for _, b7 in _ip({
								"Drops",
								"Items",
								"Loot",
								"Crates",
								"Jobs",
								"Pickups",
								"Money",
								"Interactables",
							}) do
								local f = ws:FindFirstChild(b7)
								if f then
									_tin(b6, f)
								end
							end
							if #b6 == 0 then
								_tin(b6, ws)
							else
								_tin(b6, ws)
							end
							for b7, b8 in _ip(b6) do
								local b9 = (b7 < #b6 or #b6 == 1) and b8:GetDescendants() or b8:GetChildren()
								for _, b_ in _ip(b9) do
									if not b5[b_] and not bO(b_) then
										local ca = nil
										if b_:IsA("Tool") then
											ca = b_
										elseif (b_:IsA("Model") or b_:IsA("BasePart")) and bN(b_.Name, bK) then
											ca = b_
										elseif
											b_:IsA("ProximityPrompt")
											and b_.Parent
											and bN(b_.Parent.Name .. " " .. b_.ObjectText, bK)
										then
											ca = b_.Parent
										end
										if ca and not b5[ca] then
											local ce = bP(ca)
											if ce then
												b5[ca] = _T
												_tin(b4, { instance = ca, part = ce, name = ca.Name })
											end
										end
									end
								end
							end
							return b4
						end
						local function b4()
							local b5 = {}
							local ws = by()
							if not ws then
								return b5
							end
							local b6 = {}
							for _, b7 in _ip({ "NPCs", "Trainers", "Shops", "Vendors", "Dialogues", "Dialogue" }) do
								local b8 = ws:FindFirstChild(b7)
								if b8 then
									for _, b9 in _ip(b8:GetChildren()) do
										if (b9:IsA("Model") or b9:IsA("BasePart")) and not b6[b9] and not bO(b9) then
											local b_ = bP(b9)
											if b_ then
												b6[b9] = _T
												_tin(b5, { instance = b9, part = b_, name = b9.Name })
											end
										end
									end
								end
							end
							for _, b7 in _ip(ws:GetDescendants()) do
								if
									b7:IsA("Humanoid")
									and b7.Parent
									and b7.Parent:IsA("Model")
									and not b6[b7.Parent]
									and not bO(b7.Parent)
								then
									local b8 = bP(b7.Parent)
									if b8 then
										b6[b7.Parent] = _T
										_tin(b5, { instance = b7.Parent, part = b8, name = b7.Parent.Name })
									end
								elseif
									(b7:IsA("Model") or b7:IsA("BasePart"))
									and not b6[b7]
									and not bO(b7)
									and bN(b7.Name, bL)
								then
									local b8 = bP(b7)
									if b8 then
										b6[b7] = _T
										_tin(b5, { instance = b7, part = b8, name = b7.Name })
									end
								end
							end
							return b5
						end
						local function b5()
							local b6 = {}
							local ws = by()
							if not ws then
								return b6
							end
							local b7 = {}
							local b8 = {}
							for _, b9 in _ip({ "Regions", "Places", "Locations", "Map", "Buildings", "Shops", "GYM" }) do
								local f = ws:FindFirstChild(b9)
								if f then
									_tin(b8, f)
								end
							end
							_tin(b8, ws)
							for _, kw in _ip(br) do
								local b9 = kw:lower()
								for _, b_ in _ip(b8) do
									for _, ca in _ip(b_:GetDescendants()) do
										if
											(ca:IsA("Model") or ca:IsA("BasePart"))
											and not bO(ca)
											and ca.Name:lower():find(b9, 1, _T)
										then
											if not b7[ca] then
												local ce = bP(ca)
												if ce then
													b7[ca] = _T
													_tin(b6, { instance = ca, part = ce, keyword = kw, name = ca.Name })
													break
												end
											end
										end
									end
								end
							end
							return b6
						end
						bI.hasAnyKeyword = bN
						bI.isLikelyPlayerDescendant = bO
						bI.resolveWorldPart = bP
						bI.resolveWorldPosition = bQ
						bI.resolveWorldCFrame = bR
						bI.formatCompactNumber = bS
						bI.formatDuration = bT
						bI.resolveChampionsGymPart = bU
						bI.isPositionInChampionsGym = bV
						bI.refreshLeaderboardCache = bW
						bI.getPlayerClan = bX
						bI.getPlayerTotalPower = bY
						bI.getPlayerWeapon = bZ
						bI.resolveStaffRole = b1
						bI.collectGymStations = b2
						bI.collectWorldItems = b3
						bI.collectTrainerNPCs = b4
						bI.collectPlaceLandmarks = b5
					end
					do
						local bJ = a4("Drawing")
						local function bK()
							return type(bJ) == "table" and type(bJ.new) == "function"
						end
						local function bL(bM, bN)
							if not bK() then
								return nil
							end
							local ok, bO = _pc(bJ.new, bM)
							if not ok or not bO then
								return nil
							end
							if type(bN) == "table" then
								for k, v in _pr(bN) do
									_pc(function()
										bO[k] = v
									end)
								end
							end
							return bO
						end
						local function bM(bN)
							if not bN then
								return
							end
							_pc(function()
								bN.Visible = _F
							end)
							_pc(function()
								if type(bN.Remove) == "function" then
									bN:Remove()
								elseif type(bN.Destroy) == "function" then
									bN:Destroy()
								end
							end)
						end
						local bN = {
							["JetBrains Mono"] = Enum.Font.Code,
							["Code"] = Enum.Font.Code,
							["RobotoMono"] = Enum.Font.RobotoMono,
							["Inconsolata"] = Enum.Font.Code,
							["Space Mono"] = Enum.Font.Code,
							["GothamBold"] = Enum.Font.GothamBold,
							["Gotham"] = Enum.Font.Gotham,
							["Arial"] = Enum.Font.Arial,
							["SourceSansBold"] = Enum.Font.SourceSansBold,
							["Ubuntu"] = Enum.Font.Ubuntu,
							["Legacy"] = Enum.Font.Legacy,
							["Michroma"] = Enum.Font.SciFi,
							["Arcade"] = Enum.Font.Arcade,
						}
						local function bO(bP)
							local bQ = _ts(bP or "JetBrains Mono")
							if bN[bQ] then
								return bN[bQ]
							end
							for k, v in _pr(bN) do
								if k:lower() == bQ:lower() then
									return v
								end
							end
							return Enum.Font.Code
						end
						local function bP()
							local bQ = a4("isfile")
							local bR = a4("writefile")
							local bS = a4("makefolder")
							local bT = a4("getcustomasset")
							if type(bQ) == "function" and type(bR) == "function" and type(bT) == "function" and bd then
								local bU = "KatalystHub/assets/JetBrainsMono-Medium.ttf"
								local bV = "KatalystHub/assets/JetBrainsMono.font"
								local bW, bX = _pc(bQ, bU)
								if bW and bX then
									if type(bS) == "function" then
										_pc(bS, "KatalystHub")
										_pc(bS, "KatalystHub/assets")
									end
									local bY, bZ = _pc(bT, bU)
									if bY and type(bZ) == "string" and #bZ > 0 then
										_pc(function()
											local b0 = bd:JSONEncode({
												name = "JetBrains Mono",
												faces = { { name = "Medium", weight = 500, style = "normal", assetId = bZ } },
											})
											bR(bV, b0)
										end)
										local b0, b1 = _pc(bT, bV)
										if
											b0
											and type(b1) == "string"
											and type(Font) == "table"
											and type(Font.new) == "function"
										then
											local b2, b3 =
												_pc(Font.new, b1, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
											if b2 and b3 then
												return b3
											end
										end
									end
								end
							end
							local bU = bO(bv("EspFont", "JetBrains Mono"))
							if type(Font) == "table" and type(Font.fromEnum) == "function" then
								local bV, bW = _pc(Font.fromEnum, bU)
								if bV and bW then
									return bW
								end
							end
							return nil
						end
						local function bQ()
							local bR = a4("gethui")
							if type(bR) == "function" then
								local ok, ui = _pc(bR)
								if ok and _tf(ui) == "Instance" then
									return ui
								end
							end
							if bk then
								return bk
							end
							if bo then
								return bo:FindFirstChild("PlayerGui")
							end
							return nil
						end
						local function bR(bS, bT)
							local bU = _iw(bS)
							if type(bT) == "table" then
								local bV = bT.Parent
								for k, v in _pr(bT) do
									if k ~= "Parent" then
										_pc(function()
											bU[k] = v
										end)
									end
								end
								if bV then
									bU.Parent = bV
								end
							end
							return bU
						end
						local function bS()
							if M4.Slimetime.Holder and M4.Slimetime.Holder.Parent then
								return M4.Slimetime.Holder
							end
							local bT = bQ()
							if not bT then
								return nil
							end
							local bU = bR(
								"ScreenGui",
								{
									Name = "KatalystHub_Asura_SlimeESP",
									ResetOnSpawn = _F,
									IgnoreGuiInset = _T,
									DisplayOrder = 9998,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = bT,
								}
							)
							M4.Slimetime.Holder = bU
							return bU
						end
						local function bT(bU)
							a0.EspFont = _ts(bU or "JetBrains Mono")
							M4.Slimetime.EspFontEnum = bO(a0.EspFont)
							if a0.EspFont == "JetBrains Mono" then
								M4.Slimetime.EspFontFace = bP()
							elseif type(Font) == "table" and type(Font.fromEnum) == "function" then
								local ok, bV = _pc(Font.fromEnum, M4.Slimetime.EspFontEnum)
								M4.Slimetime.EspFontFace = ok and bV or nil
							end
							local bV = M4.Slimetime.Holder
							if bV and bV.Parent then
								for _, bW in _ip(bV:GetDescendants()) do
									if bW:IsA("TextLabel") then
										if M4.Slimetime.EspFontFace then
											_pc(function()
												bW.FontFace = M4.Slimetime.EspFontFace
											end)
										else
											bW.Font = M4.Slimetime.EspFontEnum
										end
									end
								end
							end
						end
						local function bU(bV)
							table.clear(M4.Slimetime.WhitelistMap)
							local bW = _ts(bV or "")
							local bX = _F
							for bY in bW:gmatch("[^,%s]+") do
								local bZ = bY:match("^%s*(.-)%s*$"):lower()
								if bZ ~= "" then
									M4.Slimetime.WhitelistMap[bZ] = _T
									bX = _T
								end
							end
							M4.Slimetime.FilterActive = bX or (#M4.Slimetime.HidePredicates > 0)
						end
						local function bV(bW)
							if _tf(bW) ~= "Color3" then
								return
							end
							a0.PlayerESPColor = bW
							local bX = a5()
							if type(bX) == "table" then
								bX._ZH_PlayerESPColor = bW
							end
							for bY, bZ in _pr(M4.Slimetime.Cache) do
								if _tf(bY) == "Instance" and type(bZ) == "table" then
									bZ.CustomGradTop = bW
									bZ.CustomGradBot = bW
									bZ.LastGradTop = nil
									bZ.LastGradBot = nil
									bZ.LastGlowTop = nil
									bZ.LastGlowBot = nil
									bZ.LastFillTop = nil
									bZ.LastFillBot = nil
								end
							end
						end
						local function bW(bX)
							local bY = bS()
							if not bY then
								return
							end
							local bZ = bX.Objects
							local b0 = M4.Slimetime.EspFontEnum or Enum.Font.Code
							local b1 = _tn(bv("EspTextSize", 13)) or 13
							local b2 = bR(
								"Frame",
								{
									Name = "TargetHolder",
									Parent = bY,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.TargetHolder = b2
							bZ.TopHolder = bR(
								"Frame",
								{
									Parent = b2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.BottomHolder = bR(
								"Frame",
								{
									Parent = b2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.LeftHolder = bR(
								"Frame",
								{
									Parent = b2,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bZ.RightHolder = bR(
								"Frame",
								{
									Parent = b2,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(1, 5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bZ.TopTextHolder = bR(
								"Frame",
								{
									Parent = bZ.TopHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.BottomTextHolder = bR(
								"Frame",
								{
									Parent = bZ.BottomHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.LeftTextHolder = bR(
								"Frame",
								{
									Parent = bZ.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bZ.RightTextHolder = bR(
								"Frame",
								{
									Parent = bZ.RightHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(0, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bR(
								"UIListLayout",
								{
									Parent = bZ.TopTextHolder,
									VerticalAlignment = Enum.VerticalAlignment.Bottom,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bR(
								"UIListLayout",
								{
									Parent = bZ.BottomTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, -1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bR(
								"UIListLayout",
								{
									Parent = bZ.LeftTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									Padding = UDim.new(0, 0),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bR(
								"UIListLayout",
								{
									Parent = bZ.RightTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									Padding = UDim.new(0, 0),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							local b3 = bv("BoxTopColor", a0.PlayerESPColor or _cr(0, 225, 255))
							local b4 = bv("BoxBotColor", _cr(255, 255, 255))
							bZ.BoxGlow = bR(
								"ImageLabel",
								{
									Parent = b2,
									Image = "rbxassetid://110204605000367",
									ScaleType = Enum.ScaleType.Slice,
									SliceCenter = Rect.new(_v2(21, 21), _v2(79, 79)),
									ImageTransparency = 0.65,
									ResampleMode = Enum.ResamplerMode.Pixelated,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(-21, -21),
									Size = _un(1, 42, 1, 42),
									BorderSizePixel = 0,
								}
							)
							bZ.BoxGlowGradient = bR(
								"UIGradient",
								{
									Parent = bZ.BoxGlow,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, b3),
										ColorSequenceKeypoint.new(1, b4),
									}),
									Transparency = NumberSequence.new({
										NumberSequenceKeypoint.new(0, _tn(bv("GlowT1", 0.75)) or 0.75),
										NumberSequenceKeypoint.new(1, _tn(bv("GlowT2", 0.75)) or 0.75),
									}),
								}
							)
							bZ.BoxOutlineHolder = bR(
								"Frame",
								{
									Parent = b2,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _us(1, 1),
									BorderSizePixel = 0,
								}
							)
							bZ.BoxOutline = bR(
								"UIStroke",
								{
									Parent = bZ.BoxOutlineHolder,
									Thickness = 2.2,
									Color = _cn(0, 0, 0),
									Transparency = 0.2,
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bZ.BoxInlineHolder = bR(
								"Frame",
								{
									Parent = b2,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _us(1, 1),
									BorderSizePixel = 0,
								}
							)
							bZ.BoxInline = bR(
								"UIStroke",
								{
									Parent = bZ.BoxInlineHolder,
									Thickness = 1,
									Color = _cr(255, 255, 255),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							bZ.BoxInlineGradient = bR(
								"UIGradient",
								{
									Parent = bZ.BoxInline,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, b3),
										ColorSequenceKeypoint.new(1, b4),
									}),
								}
							)
							bZ.BoxFill = bR(
								"Frame",
								{
									Parent = b2,
									Visible = _F,
									BackgroundTransparency = 0.88,
									Size = _us(1, 1),
									BorderSizePixel = 0,
									BackgroundColor3 = b3,
								}
							)
							local b5 = bR(
								"Frame",
								{ Parent = b2, Visible = _F, BackgroundTransparency = 1, Size = _us(1, 1), BorderSizePixel = 0 }
							)
							bZ.CornerHolder = b5
							bZ.Corners = {}
							local b6 = {
								{ ax = 0, ay = 0, px = 0, py = 0, horiz = _T },
								{ ax = 0, ay = 0, px = 0, py = 0, horiz = _F },
								{ ax = 1, ay = 0, px = 1, py = 0, horiz = _T },
								{ ax = 1, ay = 0, px = 1, py = 0, horiz = _F },
								{ ax = 0, ay = 1, px = 0, py = 1, horiz = _T },
								{ ax = 0, ay = 1, px = 0, py = 1, horiz = _F },
								{ ax = 1, ay = 1, px = 1, py = 1, horiz = _T },
								{ ax = 1, ay = 1, px = 1, py = 1, horiz = _F },
							}
							for _, b7 in _ip(b6) do
								local b8 = bR(
									"Frame",
									{
										Parent = b5,
										AnchorPoint = _v2(b7.ax, b7.ay),
										Position = _us(b7.px, b7.py),
										Size = b7.horiz and _un(0.28, 0, 0, 2) or _un(0, 2, 0.24, 0),
										BackgroundColor3 = b3,
										BorderSizePixel = 0,
									}
								)
								_tin(bZ.Corners, b8)
							end
							bZ.HealthBarBg = bR(
								"Frame",
								{
									Parent = b2,
									Visible = _T,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -4, 0, 0),
									Size = _un(0, 4, 1, 0),
									BackgroundColor3 = _cr(16, 16, 20),
									BorderColor3 = _cn(0, 0, 0),
									BorderSizePixel = 1,
								}
							)
							bZ.HealthBarFill = bR(
								"Frame",
								{
									Parent = bZ.HealthBarBg,
									AnchorPoint = _v2(0, 1),
									Position = _us(0, 1),
									Size = _us(1, 1),
									BackgroundColor3 = _cr(80, 240, 120),
									BorderSizePixel = 0,
								}
							)
							local function b7(b8, b9, b_, ca)
								local ce = bR(
									"TextLabel",
									{
										Parent = b8,
										LayoutOrder = b9,
										AutomaticSize = Enum.AutomaticSize.XY,
										Size = _un(0, 0, 0, 0),
										BackgroundTransparency = 1,
										Text = "",
										TextColor3 = b_ or _cn(1, 1, 1),
										TextStrokeTransparency = 0.25,
										TextStrokeColor3 = _cn(0, 0, 0),
										Font = b0,
										TextSize = ca or b1,
										Visible = _F,
									}
								)
								if M4.Slimetime.EspFontFace then
									_pc(function()
										ce.FontFace = M4.Slimetime.EspFontFace
									end)
								end
								return ce
							end
							bZ.NameLabel = b7(bZ.TopTextHolder, 1, b3, b1)
							bZ.DistLabel = b7(bZ.BottomTextHolder, 1, _cr(220, 232, 245), _mx(10, b1 - 1))
							bZ.WeaponLabel = b7(bZ.BottomTextHolder, 2, _cr(255, 215, 130), _mx(10, b1 - 1))
							bZ.ClanLabel = b7(bZ.BottomTextHolder, 3, _cr(165, 225, 255), _mx(10, b1 - 1))
							bZ.TPLabel = b7(bZ.BottomTextHolder, 4, _cr(255, 175, 115), _mx(10, b1 - 1))
							bZ.Highlight = bR(
								"Highlight",
								{
									Name = "AsuraSlimetimeChams",
									DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
									Enabled = _F,
									FillColor = bv("ChamsColor", _cr(255, 255, 255)),
									OutlineColor = b3,
									FillTransparency = _tn(bv("ChamsFillT", 0.5)) or 0.5,
								}
							)
							if bK() then
								bZ.DrawBox = bL("Square", { Visible = _F, Thickness = 1.4, Filled = _F, Color = b3 })
								bZ.DrawTracer =
									bL("Line", { Visible = _F, Thickness = 1.2, Transparency = 0.85, Color = b3 })
								bZ.DrawHealthBg = bL("Square", { Visible = _F, Filled = _T, Color = _cr(16, 16, 20) })
								bZ.DrawHealthFill =
									bL("Square", { Visible = _F, Filled = _T, Color = _cr(80, 240, 120) })
								bZ.DrawTopText = bL(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = b1, Color = b3, Text = "" }
								)
								bZ.DrawBotText = bL(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = _mx(10, b1 - 1), Color = _cr(
										220,
										232,
										245
									), Text = "" }
								)
							end
						end
						local function bX(bY)
							if not bY or not bY.Objects then
								return
							end
							local bZ = bY.Objects
							if bZ.TargetHolder then
								bZ.TargetHolder.Visible = _F
							end
							if bZ.Highlight then
								bZ.Highlight.Enabled = _F
							end
							for _, b0 in _ip({
								"DrawBox",
								"DrawTracer",
								"DrawHealthBg",
								"DrawHealthFill",
								"DrawTopText",
								"DrawBotText",
							}) do
								if bZ[b0] then
									_pc(function()
										bZ[b0].Visible = _F
									end)
								end
							end
						end
						local function bY(bZ)
							local b0 = M4.Slimetime.Cache[bZ]
							if not b0 then
								return
							end
							if type(b0.Conns) == "table" then
								for _, c in _pr(b0.Conns) do
									if c and type(c.Disconnect) == "function" then
										_pc(c.Disconnect, c)
									end
								end
								table.clear(b0.Conns)
							end
							if type(b0.Objects) == "table" then
								if b0.Objects.Highlight then
									_pc(function()
										b0.Objects.Highlight:Destroy()
									end)
								end
								if b0.Objects.TargetHolder then
									_pc(function()
										b0.Objects.TargetHolder:Destroy()
									end)
								end
								for _, b1 in _ip({
									"DrawBox",
									"DrawTracer",
									"DrawHealthBg",
									"DrawHealthFill",
									"DrawTopText",
									"DrawBotText",
								}) do
									bM(b0.Objects[b1])
								end
								table.clear(b0.Objects)
							end
							M4.Slimetime.Cache[bZ] = nil
						end
						local function bZ(b0, b1)
							if not b0 then
								return
							end
							for _, b2 in _ip({ "HumDied", "ToolAdded", "ToolRemoved", "CharAncestry" }) do
								local c = b0.Conns[b2]
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
								b0.Conns[b2] = nil
							end
							b0.Character = b1
							if not b1 or _tf(b1) ~= "Instance" or not b1.Parent then
								b0.RootPart = nil
								b0.Humanoid = nil
								b0.Alive = _F
								b0.CurrentTool = nil
								return
							end
							b0.RootPart = b1:FindFirstChild("HumanoidRootPart") or b1.PrimaryPart
							b0.Humanoid = b1:FindFirstChildOfClass("Humanoid")
							b0.Alive = b0.Humanoid ~= nil and b0.Humanoid.Health > 0
							b0.CurrentTool = bI.getPlayerWeapon(b1)
							b0.Conns.ToolAdded = b1.ChildAdded:Connect(function(ch)
								if ch:IsA("Tool") then
									b0.CurrentTool = ch.Name
								elseif ch.Name == "HumanoidRootPart" then
									b0.RootPart = ch
								elseif ch:IsA("Humanoid") then
									b0.Humanoid = ch
									b0.Alive = ch.Health > 0
								end
							end)
							b0.Conns.ToolRemoved = b1.ChildRemoved:Connect(function(ch)
								if ch:IsA("Tool") then
									b0.CurrentTool = bI.getPlayerWeapon(b1)
								end
							end)
							if b0.Objects and b0.Objects.Highlight then
								b0.Objects.Highlight.Adornee = b1
								b0.Objects.Highlight.Parent = bQ() or b1
							end
						end
						local function b0(b1)
							if not b1 or _tf(b1) ~= "Instance" or not b1:IsA("Player") then
								return nil
							end
							if b1 == bo and not bv("ShowLocalESP", _F) then
								return nil
							end
							if M4.Slimetime.Cache[b1] then
								return M4.Slimetime.Cache[b1]
							end
							local b2 = {
								Player = b1,
								Objects = {},
								Conns = {},
								Character = nil,
								RootPart = nil,
								Humanoid = nil,
								CurrentTool = nil,
								Alive = _F,
								CustomGradTop = bv("PlayerESPColor", _cr(0, 225, 255)),
								CustomGradBot = bv("BoxBotColor", _cr(255, 255, 255)),
							}
							bW(b2)
							M4.Slimetime.Cache[b1] = b2
							b2.Conns.CharAdded = b1.CharacterAdded:Connect(function(ch)
								task.defer(bZ, b2, ch)
							end)
							b2.Conns.CharRemoving = b1.CharacterRemoving:Connect(function()
								bZ(b2, nil)
								bX(b2)
							end)
							if b1.Character then
								task.defer(bZ, b2, b1.Character)
							end
							return b2
						end
						local function b1()
							local b2 = { "-- None --" }
							if not a7 then
								return b2
							end
							local b3 = {}
							for _, p in _ip(a7:GetPlayers()) do
								if p ~= bo then
									_tin(b3, p.Name)
								end
							end
							table.sort(b3)
							for _, n in _ip(b3) do
								_tin(b2, n)
							end
							return b2
						end
						local function b2(b3, b4)
							if not b3 and not b4 then
								return
							end
							for b5, b6 in _pr(a2) do
								if b6 then
									if b6.Billboard then
										_pc(function()
											b6.Billboard.Enabled = _F
										end)
									end
									if b6.Highlight then
										_pc(function()
											b6.Highlight.Enabled = _F
										end)
									end
								end
							end
							if b3 then
								for _, b5 in _pr(a3) do
									if b5 then
										_pc(function()
											b5.Enabled = _F
										end)
									end
								end
							end
						end
						local function b3()
							local b4 = bv("PlayerESPEnabled", _F)
							if not b4 then
								for b5 in _pr(M4.Slimetime.Cache) do
									bY(b5)
								end
								return
							end
							local b5 = bz()
							if not b5 or not a7 then
								return
							end
							local b6 = bv("ShowLocalESP", _F)
							local b7 = bv("StreamProofESP", _F)
							local b8 = bv("ESPTargetOnly", _F)
							local b9 = _ts(bv("ESPTargetPlayer", ""))
							if b9 == "-- None --" then
								b9 = ""
							end
							local b_ = bv("ESPNearestOnly", _F)
							local ca = _tn(bv("ESPDist", 7500)) or 7500
							local ce = bv("PlayerESPColor", _cr(0, 225, 255))
							local cg = bv("BoxTopColor", ce)
							local ci = bv("BoxBotColor", _cr(255, 255, 255))
							local cj = bv("ChamsColor", _cr(255, 255, 255))
							local ck = _tn(bv("ChamsFillT", 0.5)) or 0.5
							local cl = _tn(bv("GlowT1", 0.75)) or 0.75
							local cm = _tn(bv("GlowT2", 0.75)) or 0.75
							local cn = bv("ESPBoxes", _T)
							local co = bv("ESPGlow", _T)
							local cq = bv("ESPChams", _F)
							local cr = bv("ESPShowName", _T)
							local cs = bv("ESPShowDist", _T)
							local ct = bv("ESPShowHP", _T)
							local cu = bv("ESPShowWeapon", _T)
							local cv = bv("AsuraEspClan", _T)
							local cw = bv("AsuraEspTP", _T)
							local cx = bv("ESPTracers", _F)
							local cy = _ts(bv("BoxType", "2D"))
							local cz = _tn(bv("EspTextSize", 13)) or 13
							local cA = bB(bo)
							local cB = nil
							local cC = math.huge
							if b_ and cA then
								for _, cD in _ip(a7:GetPlayers()) do
									if cD ~= bo then
										local r = bB(cD)
										if r then
											local d = (r.Position - cA.Position).Magnitude
											if d < cC then
												cC = d
												cB = cD
											end
										end
									end
								end
							end
							bU(bv("ESPWhitelist", ""))
							local vp = b5.ViewportSize
							local cD = _v2(vp.X * 0.5, vp.Y)
							local cE = {}
							b2(b7, _T)
							for _, cF in _ip(a7:GetPlayers()) do
								if cF ~= bo or b6 then
									cE[cF] = _T
									local cG = M4.Slimetime.Cache[cF] or b0(cF)
									if cG then
										local cH = _F
										if M4.Slimetime.WhitelistMap[cF.Name:lower()] then
											cH = _T
										elseif b8 and #b9 > 0 and cF.Name ~= b9 then
											cH = _T
										elseif b_ and cF ~= cB then
											cH = _T
										end
										local cI = cF.Character
										if not cH and cI and cG.Character ~= cI then
											bZ(cG, cI)
										end
										local cJ = cI and (cG.RootPart and cG.RootPart.Parent and cG.RootPart or bB(cI))
										local cK = cI and (cG.Humanoid and cG.Humanoid.Parent and cG.Humanoid or bC(cI))
										if cH or not cI or not cJ or not cK or cK.Health <= 0 then
											bX(cG)
										else
											local cL = cA and (cJ.Position - cA.Position).Magnitude
												or (cJ.Position - b5.CFrame.Position).Magnitude
											if cL > ca then
												bX(cG)
											else
												local cM, cN = b5:WorldToViewportPoint(cJ.Position + _vn(0, 3.0, 0))
												local cO, cP = b5:WorldToViewportPoint(cJ.Position - _vn(0, 3.3, 0))
												if (not cN and not cP) or cM.Z <= 0 or cO.Z <= 0 then
													bX(cG)
												else
													local cQ = _mc(_ma(cO.Y - cM.Y), 16, 440)
													local cR = _mc(cQ * 0.62, 12, 290)
													local cS = cM.X - cR * 0.5
													local cT = _mn(cM.Y, cO.Y)
													local cU = cK.MaxHealth > 0 and _mc(cK.Health / cK.MaxHealth, 0, 1)
														or 1
													local cV = _cr(_mf(255 * (1 - cU)), _mf(235 * cU + 20), 75)
													local cW = cG.Objects
													local cX = (not b7) and cW.TargetHolder ~= nil
													if cW.TargetHolder then
														cW.TargetHolder.Visible = cX
														if cX then
															cW.TargetHolder.Position = _uo(cS, cT)
															cW.TargetHolder.Size = _uo(cR, cQ)
															local cY = (cy == "Corner")
															if cW.BoxOutlineHolder then
																cW.BoxOutlineHolder.Visible = cn and not cY
															end
															if cW.BoxInlineHolder then
																cW.BoxInlineHolder.Visible = cn and not cY
															end
															if cW.CornerHolder then
																cW.CornerHolder.Visible = cn and cY
																if cY and cW.Corners then
																	for _, cZ in _ip(cW.Corners) do
																		cZ.BackgroundColor3 = cg
																	end
																end
															end
															if cW.BoxGlow then
																cW.BoxGlow.Visible = cn and co
																if cW.BoxGlowGradient then
																	cW.BoxGlowGradient.Color = ColorSequence.new({
																		ColorSequenceKeypoint.new(0, cg),
																		ColorSequenceKeypoint.new(1, ci),
																	})
																	cW.BoxGlowGradient.Transparency =
																		NumberSequence.new({
																			NumberSequenceKeypoint.new(0, cl),
																			NumberSequenceKeypoint.new(1, cm),
																		})
																end
															end
															if cW.BoxInlineGradient then
																cW.BoxInlineGradient.Color = ColorSequence.new({
																	ColorSequenceKeypoint.new(0, cg),
																	ColorSequenceKeypoint.new(1, ci),
																})
															end
															if cW.BoxFill then
																cW.BoxFill.Visible = cn and not cY
																cW.BoxFill.BackgroundColor3 = cg
															end
															if cW.HealthBarBg and cW.HealthBarFill then
																cW.HealthBarBg.Visible = ct
																cW.HealthBarFill.Size = _us(1, cU)
																cW.HealthBarFill.BackgroundColor3 = cV
															end
															if cW.NameLabel then
																cW.NameLabel.Visible = cr
																cW.NameLabel.Text = cF.DisplayName
																cW.NameLabel.TextColor3 = ce
																cW.NameLabel.TextSize = cz
															end
															if cW.DistLabel then
																cW.DistLabel.Visible = cs
																cW.DistLabel.Text = _sf("[%dm]", _mf(cL))
																cW.DistLabel.TextSize = _mx(10, cz - 1)
															end
															local cZ = cu and (cG.CurrentTool or bI.getPlayerWeapon(cI))
																or nil
															if cW.WeaponLabel then
																cW.WeaponLabel.Visible = cZ ~= nil
																if cZ then
																	cW.WeaponLabel.Text = cZ
																end
															end
															local c0 = cv and bI.getPlayerClan(cF) or nil
															if cW.ClanLabel then
																cW.ClanLabel.Visible = c0 ~= nil
																if c0 then
																	cW.ClanLabel.Text = "Clan: " .. c0
																end
															end
															local tp = cw and bI.getPlayerTotalPower(cF) or nil
															if cW.TPLabel then
																cW.TPLabel.Visible = tp ~= nil
																if tp ~= nil then
																	cW.TPLabel.Text = "TP: "
																		.. bI.formatCompactNumber(tp)
																end
															end
														end
													end
													if cW.Highlight then
														cW.Highlight.Enabled = cq and not b7
														if cW.Highlight.Enabled then
															cW.Highlight.Adornee = cI
															cW.Highlight.FillColor = cj
															cW.Highlight.OutlineColor = ce
															cW.Highlight.FillTransparency = ck
														end
													end
													if cW.DrawBox then
														_pc(function()
															cW.DrawBox.Visible = cn and b7
															if cW.DrawBox.Visible then
																cW.DrawBox.Position = _v2(cS, cT)
																cW.DrawBox.Size = _v2(cR, cQ)
																cW.DrawBox.Color = cg
															end
														end)
													end
													if cW.DrawHealthBg and cW.DrawHealthFill then
														_pc(function()
															local cY = ct and cn and b7
															cW.DrawHealthBg.Visible = cY
															cW.DrawHealthFill.Visible = cY
															if cY then
																cW.DrawHealthBg.Position = _v2(cS - 5, cT)
																cW.DrawHealthBg.Size = _v2(3, cQ)
																local cZ = _mx(1, cQ * cU)
																cW.DrawHealthFill.Position = _v2(cS - 5, cT + (cQ - cZ))
																cW.DrawHealthFill.Size = _v2(3, cZ)
																cW.DrawHealthFill.Color = cV
															end
														end)
													end
													if cW.DrawTopText then
														_pc(function()
															cW.DrawTopText.Visible = b7 and (cr or cs)
															if cW.DrawTopText.Visible then
																local cY = {}
																if cr then
																	_tin(cY, cF.DisplayName)
																end
																if cs then
																	_tin(cY, _sf("[%dm]", _mf(cL)))
																end
																cW.DrawTopText.Text = _tcc(cY, " ")
																cW.DrawTopText.Position = _v2(cM.X, cT - 16)
																cW.DrawTopText.Color = ce
																cW.DrawTopText.Size = cz
															end
														end)
													end
													if cW.DrawBotText then
														_pc(function()
															local cY = {}
															if ct then
																_tin(
																	cY,
																	_sf("HP %d/%d", _mf(cK.Health), _mf(cK.MaxHealth))
																)
															end
															local cZ = cu and (cG.CurrentTool or bI.getPlayerWeapon(cI))
																or nil
															if cZ then
																_tin(cY, cZ)
															end
															local c0 = cv and bI.getPlayerClan(cF) or nil
															if c0 then
																_tin(cY, c0)
															end
															local tp = cw and bI.getPlayerTotalPower(cF) or nil
															if tp ~= nil then
																_tin(cY, "TP:" .. bI.formatCompactNumber(tp))
															end
															cW.DrawBotText.Visible = b7 and (#cY > 0)
															if cW.DrawBotText.Visible then
																cW.DrawBotText.Text = _tcc(cY, " | ")
																cW.DrawBotText.Position = _v2(cM.X, cT + cQ + 3)
																cW.DrawBotText.Size = _mx(10, cz - 1)
															end
														end)
													end
													if cW.DrawTracer then
														_pc(function()
															cW.DrawTracer.Visible = cx
															if cx then
																cW.DrawTracer.From = cD
																cW.DrawTracer.To = _v2(cM.X, cT + cQ)
																cW.DrawTracer.Color = ce
															end
														end)
													end
												end
											end
										end
									end
								end
							end
							for cF in _pr(M4.Slimetime.Cache) do
								if not cF.Parent or not cE[cF] then
									bY(cF)
								end
							end
						end
						local function b4(b5)
							if not b5 then
								return
							end
							if b5.Billboard then
								_pc(function()
									b5.Billboard:Destroy()
								end)
							end
							if b5.Highlight then
								_pc(function()
									b5.Highlight:Destroy()
								end)
							end
							bM(b5.DrawLabel)
						end
						local function b5(b6, b7, b8, b9)
							local b_ = bQ()
							local ca = bv("StreamProofESP", _F)
							local ce = { Target = b6, Part = b7, Text = b8, Color = b9 or _cr(255, 220, 100) }
							if not ca and b_ then
								local bb = _iw("BillboardGui")
								bb.Name = "AsuraWorldESP"
								bb.AlwaysOnTop = _T
								bb.Size = _uo(180, 34)
								bb.StudsOffsetWorldSpace = _vn(0, 2.5, 0)
								bb.MaxDistance = _tn(bv("AsuraEspDist", 4000)) or 4000
								bb.Adornee = b7
								bb.Parent = b_
								local cg = _iw("TextLabel")
								cg.Size = _us(1, 1)
								cg.BackgroundTransparency = 1
								cg.TextStrokeTransparency = 0.3
								cg.Font = bO(bv("EspFont", "JetBrains Mono"))
								cg.TextSize = _tn(bv("EspTextSize", 13)) or 13
								cg.TextColor3 = ce.Color
								cg.Text = b8
								cg.Parent = bb
								local hl = _iw("Highlight")
								hl.Name = "AsuraWorldHL"
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillColor = ce.Color
								hl.OutlineColor = ce.Color
								hl.FillTransparency = 0.8
								hl.Adornee = b6
								hl.Parent = b_
								ce.Billboard = bb
								ce.Label = cg
								ce.Highlight = hl
							end
							if bK() then
								ce.DrawLabel = bL(
									"Text",
									{
										Visible = _F,
										Center = _T,
										Outline = _T,
										Size = _tn(bv("EspTextSize", 13)) or 13,
										Color = ce.Color,
										Text = b8,
									}
								)
							end
							return ce
						end
						local function b6(b7)
							local b8 = M4.WorldESP[b7]
							if type(b8) ~= "table" then
								return
							end
							for k, b9 in _pr(b8) do
								b4(b9)
								b8[k] = nil
							end
						end
						local function b7(b8, b9, b_, ca, ce, cg)
							local ci = bv("StreamProofESP", _F)
							local cj = b8[b9]
							if
								cj
								and (
									cj.Target ~= b_
									or cj.Part ~= ca
									or (ci and cj.Billboard ~= nil)
									or (not ci and cj.Billboard == nil)
								)
							then
								b4(cj)
								cj = nil
								b8[b9] = nil
							end
							if not cj then
								cj = b5(b_, ca, ce, cg)
								b8[b9] = cj
							else
								cj.Color = cg or cj.Color
								cj.Text = ce or cj.Text
								if cj.Label and cj.Label.Parent then
									cj.Label.Text = cj.Text
									cj.Label.TextColor3 = cj.Color
									cj.Label.Font = bO(bv("EspFont", "JetBrains Mono"))
									cj.Label.TextSize = _tn(bv("EspTextSize", 13)) or 13
								end
								if cj.Billboard and cj.Billboard.Parent then
									cj.Billboard.MaxDistance = _tn(bv("AsuraEspDist", 4000)) or 4000
								end
								if cj.Highlight and cj.Highlight.Parent then
									cj.Highlight.FillColor = cj.Color
									cj.Highlight.OutlineColor = cj.Color
								end
								if cj.DrawLabel then
									_pc(function()
										cj.DrawLabel.Text = cj.Text
										cj.DrawLabel.Color = cj.Color
										cj.DrawLabel.Size = _tn(bv("EspTextSize", 13)) or 13
									end)
								end
							end
							return cj
						end
						local function b8()
							if not bK() then
								return
							end
							local b9 = bz()
							local b_ = bv("StreamProofESP", _F)
							for _, ca in _ip({ "GymStations", "WorldItems", "Trainers", "Places", "Custom" }) do
								local ce = M4.WorldESP[ca]
								for _, cg in _pr(ce) do
									if cg.DrawLabel then
										local ci = _F
										if b_ and b9 and cg.Part and cg.Part.Parent then
											local cj, ck = b9:WorldToViewportPoint(cg.Part.Position + _vn(0, 2.5, 0))
											if ck and cj.Z > 0 then
												ci = _T
												_pc(function()
													cg.DrawLabel.Position = _v2(cj.X, cj.Y)
													cg.DrawLabel.Text = cg.Text
													cg.DrawLabel.Color = cg.Color
													cg.DrawLabel.Visible = _T
												end)
											end
										end
										if not ci then
											_pc(function()
												cg.DrawLabel.Visible = _F
											end)
										end
									end
								end
							end
						end
						local function b9()
							local b_ = bB(bo)
							local ca = _tn(bv("AsuraEspDist", 4000)) or 4000
							if bv("GymESP", _F) then
								local ce = {}
								local cg = bv("GymESPColor", _cr(115, 235, 160))
								for _, ci in _ip(bI.collectGymStations()) do
									local cj = b_ and _mf((ci.part.Position - b_.Position).Magnitude) or 0
									if cj <= ca then
										ce[ci.instance] = _T
										local ck = _sf("[GYM] %s (%dm)", ci.name, cj)
										b7(M4.WorldESP.GymStations, ci.instance, ci.instance, ci.part, ck, cg)
									end
								end
								for k, ci in _pr(M4.WorldESP.GymStations) do
									if not ce[k] or not k.Parent then
										b4(ci)
										M4.WorldESP.GymStations[k] = nil
									end
								end
							else
								b6("GymStations")
							end
							if bv("ItemESP", _F) then
								local ce = {}
								local cg = bv("ItemESPColor", _cr(255, 200, 75))
								for _, ci in _ip(bI.collectWorldItems()) do
									local cj = b_ and _mf((ci.part.Position - b_.Position).Magnitude) or 0
									if cj <= ca then
										ce[ci.instance] = _T
										local ck = _sf("[ITEM] %s (%dm)", ci.name, cj)
										b7(M4.WorldESP.WorldItems, ci.instance, ci.instance, ci.part, ck, cg)
									end
								end
								for k, ci in _pr(M4.WorldESP.WorldItems) do
									if not ce[k] or not k.Parent then
										b4(ci)
										M4.WorldESP.WorldItems[k] = nil
									end
								end
							else
								b6("WorldItems")
							end
							if bv("TrainerESP", _F) then
								local ce = {}
								local cg = bv("TrainerESPColor", _cr(205, 145, 255))
								for _, ci in _ip(bI.collectTrainerNPCs()) do
									local cj = b_ and _mf((ci.part.Position - b_.Position).Magnitude) or 0
									if cj <= ca then
										ce[ci.instance] = _T
										local ck = _sf("[NPC] %s (%dm)", ci.name, cj)
										b7(M4.WorldESP.Trainers, ci.instance, ci.instance, ci.part, ck, cg)
									end
								end
								for k, ci in _pr(M4.WorldESP.Trainers) do
									if not ce[k] or not k.Parent then
										b4(ci)
										M4.WorldESP.Trainers[k] = nil
									end
								end
							else
								b6("Trainers")
							end
							if bv("AsuraPlaceESP", _F) and bv("StreamProofESP", _F) then
								local ce = {}
								local cg = _cr(255, 220, 100)
								for _, ci in _ip(bI.collectPlaceLandmarks()) do
									local cj = b_ and _mf((ci.part.Position - b_.Position).Magnitude) or 0
									if cj <= ca then
										ce[ci.instance] = _T
										local ck = _sf("%s [%dm]", ci.keyword, cj)
										b7(M4.WorldESP.Places, ci.instance, ci.instance, ci.part, ck, cg)
									end
								end
								for k, ci in _pr(M4.WorldESP.Places) do
									if not ce[k] or not k.Parent then
										b4(ci)
										M4.WorldESP.Places[k] = nil
									end
								end
							else
								b6("Places")
							end
							for k, ce in _pr(M4.WorldESP.Custom) do
								if not k or _tf(k) ~= "Instance" or not k.Parent then
									b4(ce)
									M4.WorldESP.Custom[k] = nil
								else
									local cg = ce.Part and ce.Part.Parent and ce.Part.Position
										or bI.resolveWorldPosition(k)
									local ci = (b_ and cg) and _mf((cg - b_.Position).Magnitude) or nil
									local cj = ce.CustomTextFn and ce.CustomTextFn(k) or ce.BaseText or k.Name
									local ck = ci and _sf("%s (%dm)", _ts(cj), ci) or _ts(cj)
									ce.Text = ck
									if ce.Label and ce.Label.Parent then
										ce.Label.Text = ck
									end
								end
							end
						end
						local function b_(ca, ce)
							if _tf(ca) ~= "Instance" or not ca.Parent then
								return nil
							end
							ce = type(ce) == "table" and ce or {}
							local cg = bI.resolveWorldPart(ca)
							if not cg then
								return nil
							end
							local ci = _tf(ce.color) == "Color3" and ce.color or _cr(255, 120, 80)
							local cj = type(ce.text) == "string" and ce.text or ca.Name
							local ck = b7(M4.WorldESP.Custom, ca, ca, cg, cj, ci)
							ck.BaseText = cj
							if type(ce.text) == "function" then
								ck.CustomTextFn = ce.text
							end
							return ck
						end
						local function ca(ce)
							local cg = M4.WorldESP.Custom[ce]
							if cg then
								b4(cg)
								M4.WorldESP.Custom[ce] = nil
							end
						end
						local function ce(cg, ci)
							local ws = by()
							local cj = nil
							if _tf(cg) == "Instance" then
								cj = cg
							elseif type(cg) == "string" and ws then
								cj = ws:FindFirstChild(cg, _T)
							end
							if not cj then
								return 0
							end
							local ck = 0
							for _, cl in _ip(cj:GetChildren()) do
								if b_(cl, ci) then
									ck += 1
								end
							end
							local cl = cj.ChildAdded:Connect(function(cm)
								_tkw(0.1)
								if not S.Unloaded and cm and cm.Parent then
									b_(cm, ci)
								end
							end)
							_tin(M4.WorldEspConns, cl)
							return ck
						end
						local function cg()
							for ci in _pr(M4.Slimetime.Cache) do
								bY(ci)
							end
							if M4.Slimetime.Holder then
								_pc(function()
									M4.Slimetime.Holder:Destroy()
								end)
								M4.Slimetime.Holder = nil
							end
							for _, ci in _ip({ "GymStations", "WorldItems", "Trainers", "Places", "Custom" }) do
								b6(ci)
							end
							for _, ci in _ip(M4.WorldEspConns) do
								if ci and type(ci.Disconnect) == "function" then
									_pc(ci.Disconnect, ci)
								end
							end
							table.clear(M4.WorldEspConns)
							if type(aW.clearAllESP) == "function" then
								_pc(aW.clearAllESP)
							end
							if type(aW.clearPlaceESP) == "function" then
								_pc(aW.clearPlaceESP)
							end
						end
						local function ci(cj, ck)
							local cl = bB(bo)
							if not cl or #cj == 0 then
								bx(ck, "Nothing found nearby", 3, "Warning")
								return _F
							end
							local cm, cn = nil, math.huge
							for _, co in _ip(cj) do
								local d = (co.part.Position - cl.Position).Magnitude
								if d < cn then
									cn = d
									cm = co
								end
							end
							if cm and cm.part then
								local co = cm.part.CFrame + _vn(0, 3, 0)
								if type(aW.travelToCFrame) == "function" then
									aW.travelToCFrame(co, a0.TweenSpeed)
								else
									cl.CFrame = co
								end
								bx(ck, _sf("Teleported to %s (%dm)", cm.name, _mf(cn)), 3, "Success")
								return _T
							end
							return _F
						end
						bI.hasDrawing = bK
						bI.createDrawingSafe = bL
						bI.removeDrawingSafe = bM
						bI.resolveEnumFont = bO
						bI.setSlimetimeFont = bT
						bI.setSlimetimePlayerColor = bV
						bI.getPlayerDropdownValues = b1
						bI.clearCategoryESP = b6
						bI.clearAllEspOverlays = cg
						bI.esp = b_
						bI.espAll = ce
						bI.unesp = ca
						bI.teleportNearestGymStation = function()
							return ci(bI.collectGymStations(), "Gym TP")
						end
						bI.teleportNearestWorldItem = function()
							return ci(bI.collectWorldItems(), "Item TP")
						end
						bI._renderSlimetimePlayerESP = b3
						bI._renderWorldDrawingLabels = b8
						bI._stepWorldESP = b9
						bT(a0.EspFont)
					end
					do
						local function bJ()
							if M4.LightingSaved or not be then
								return
							end
							M4.LightingSaved = {
								Brightness = be.Brightness,
								FogStart = be.FogStart,
								FogEnd = be.FogEnd,
								FogColor = be.FogColor,
								GlobalShadows = be.GlobalShadows,
								ClockTime = be.ClockTime,
								Ambient = be.Ambient,
								OutdoorAmbient = be.OutdoorAmbient,
								ExposureCompensation = be.ExposureCompensation,
							}
						end
						local function bK()
							if
								bv("FullBright", _F)
								or bv("NoFog", _F)
								or bv("ForceTime", _F)
								or bv("GraphicsOptimizer", _F)
							then
								return
							end
							if not M4.LightingSaved or not be then
								return
							end
							_pc(function()
								be.Brightness = M4.LightingSaved.Brightness
								be.FogStart = M4.LightingSaved.FogStart
								be.FogEnd = M4.LightingSaved.FogEnd
								be.FogColor = M4.LightingSaved.FogColor
								be.GlobalShadows = M4.LightingSaved.GlobalShadows
								be.ClockTime = M4.LightingSaved.ClockTime
								be.Ambient = M4.LightingSaved.Ambient
								be.OutdoorAmbient = M4.LightingSaved.OutdoorAmbient
								be.ExposureCompensation = M4.LightingSaved.ExposureCompensation
							end)
							M4.LightingSaved = nil
						end
						local function bL(bM)
							a0.FullBright = bM and _T or _F
							if not be then
								return
							end
							if a0.FullBright then
								bJ()
								_pc(function()
									be.Brightness = 2.2
									be.GlobalShadows = _F
									be.Ambient = _cr(205, 205, 205)
									be.OutdoorAmbient = _cr(205, 205, 205)
								end)
							else
								if M4.LightingSaved then
									_pc(function()
										be.Brightness = M4.LightingSaved.Brightness
										if not bv("GraphicsOptimizer", _F) then
											be.GlobalShadows = M4.LightingSaved.GlobalShadows
										end
										be.Ambient = M4.LightingSaved.Ambient
										be.OutdoorAmbient = M4.LightingSaved.OutdoorAmbient
									end)
								end
								bK()
							end
						end
						local function bM(bN)
							a0.NoFog = bN and _T or _F
							if not be then
								return
							end
							if a0.NoFog then
								bJ()
								_pc(function()
									be.FogStart = 1e6
									be.FogEnd = 1e6
								end)
								for _, bO in _ip(be:GetChildren()) do
									if bO:IsA("Atmosphere") then
										if not M4.AtmosphereSaved[bO] then
											M4.AtmosphereSaved[bO] =
												{ Density = bO.Density, Haze = bO.Haze, Glare = bO.Glare }
										end
										_pc(function()
											bO.Density = 0
											bO.Haze = 0
											bO.Glare = 0
										end)
									end
								end
							else
								if M4.LightingSaved then
									_pc(function()
										be.FogStart = M4.LightingSaved.FogStart
										be.FogEnd = M4.LightingSaved.FogEnd
									end)
								end
								for bO, bP in _pr(M4.AtmosphereSaved) do
									if bO and bO.Parent then
										_pc(function()
											bO.Density = bP.Density
											bO.Haze = bP.Haze
											bO.Glare = bP.Glare
										end)
									end
								end
								table.clear(M4.AtmosphereSaved)
								bK()
							end
						end
						local function bN(bO, bP)
							a0.ForceTime = bO and _T or _F
							if bP ~= nil then
								a0.ForceHour = _mc(_tn(bP) or 14, 0, 24)
							end
							if a0.ForceTime and be then
								bJ()
								_pc(function()
									be.ClockTime = a0.ForceHour
								end)
							else
								if be and M4.LightingSaved then
									_pc(function()
										be.ClockTime = M4.LightingSaved.ClockTime
									end)
								end
								bK()
							end
						end
						local function bO(bP)
							a0.GraphicsOptimizer = bP and _T or _F
							local ws = by()
							if a0.GraphicsOptimizer then
								bJ()
								if be then
									_pc(function()
										be.GlobalShadows = _F
									end)
									for _, bQ in _ip(be:GetChildren()) do
										if
											bQ:IsA("BlurEffect")
											or bQ:IsA("BloomEffect")
											or bQ:IsA("SunRaysEffect")
											or bQ:IsA("DepthOfFieldEffect")
											or bQ:IsA("ColorCorrectionEffect")
										then
											if M4.EffectsSaved[bQ] == nil then
												M4.EffectsSaved[bQ] = bQ.Enabled
											end
											_pc(function()
												bQ.Enabled = _F
											end)
										end
									end
								end
								if ws then
									local bQ = ws.Terrain
									if bQ and not M4.TerrainSaved then
										_pc(function()
											M4.TerrainSaved = {
												WaterReflectance = bQ.WaterReflectance,
												WaterWaveSize = bQ.WaterWaveSize,
												WaterWaveSpeed = bQ.WaterWaveSpeed,
											}
											bQ.WaterReflectance = 0
											bQ.WaterWaveSize = 0
											bQ.WaterWaveSpeed = 0
										end)
									end
									for _, bR in _ip(ws:GetDescendants()) do
										if bR:IsA("ParticleEmitter") or bR:IsA("Trail") or bR:IsA("Beam") then
											if M4.EffectsSaved[bR] == nil then
												M4.EffectsSaved[bR] = bR.Enabled
											end
											_pc(function()
												bR.Enabled = _F
											end)
										end
									end
								end
							else
								for bQ, bR in _pr(M4.EffectsSaved) do
									if bQ and bQ.Parent then
										_pc(function()
											bQ.Enabled = bR
										end)
									end
								end
								table.clear(M4.EffectsSaved)
								if ws and ws.Terrain and M4.TerrainSaved then
									local bQ = ws.Terrain
									_pc(function()
										bQ.WaterReflectance = M4.TerrainSaved.WaterReflectance
										bQ.WaterWaveSize = M4.TerrainSaved.WaterWaveSize
										bQ.WaterWaveSpeed = M4.TerrainSaved.WaterWaveSpeed
									end)
									M4.TerrainSaved = nil
								end
								if be and M4.LightingSaved and not bv("FullBright", _F) then
									_pc(function()
										be.GlobalShadows = M4.LightingSaved.GlobalShadows
									end)
								end
								bK()
							end
						end
						local function bP()
							if not be then
								return
							end
							if bv("ForceTime", _F) then
								bJ()
								local h = _mc(_tn(bv("ForceHour", 14)) or 14, 0, 24)
								if _ma(be.ClockTime - h) > 0.05 then
									be.ClockTime = h
								end
							end
							if bv("FullBright", _F) then
								bJ()
								if be.Brightness < 2.0 then
									be.Brightness = 2.2
								end
								if be.GlobalShadows then
									be.GlobalShadows = _F
								end
							end
							if bv("NoFog", _F) then
								bJ()
								if be.FogEnd < 9e5 then
									be.FogEnd = 1e6
								end
							end
						end
						local function bQ(bR, bS)
							a0.FOVChanger = bR and _T or _F
							if bS ~= nil then
								a0.FOVValue = _mc(_tn(bS) or 75, 30, 120)
							end
							local bT = bz()
							if not bT then
								return
							end
							if a0.FOVChanger then
								if M4.SavedFOV == nil then
									M4.SavedFOV = bT.FieldOfView
								end
								bT.FieldOfView = a0.FOVValue
							else
								bT.FieldOfView = M4.SavedFOV or 70
								M4.SavedFOV = nil
							end
						end
						local function bR(bS)
							a0.InfZoom = bS and _T or _F
							if not bo then
								return
							end
							if a0.InfZoom then
								if M4.SavedMaxZoom == nil then
									M4.SavedMaxZoom = bo.CameraMaxZoomDistance
								end
								bo.CameraMaxZoomDistance = 1e5
							elseif M4.SavedMaxZoom ~= nil then
								bo.CameraMaxZoomDistance = M4.SavedMaxZoom
								M4.SavedMaxZoom = nil
							end
						end
						local function bS(bT)
							a0.Freecam = bT and _T or _F
							local bU = bz()
							local bV = bB(bo)
							if a0.Freecam then
								if not bU then
									a0.Freecam = _F
									return
								end
								M4.Freecam.Active = _T
								M4.Freecam.SavedType = bU.CameraType
								M4.Freecam.CF = bU.CFrame
								local rx, ry = bU.CFrame:ToEulerAnglesYXZ()
								M4.Freecam.Pitch = rx
								M4.Freecam.Yaw = ry
								bU.CameraType = Enum.CameraType.Scriptable
								if bV then
									bV.Anchored = _T
								end
							else
								M4.Freecam.Active = _F
								if bU then
									bU.CameraType = M4.Freecam.SavedType or Enum.CameraType.Custom
								end
								M4.Freecam.SavedType = nil
								M4.Freecam.CF = nil
								if bV and not bv("FreezeChar", _F) then
									bV.Anchored = _F
								end
							end
						end
						local function bT(dt)
							M4.FPSFrameCount += 1
							local bU = os.clock()
							if (bU - M4.FPSLastSample) >= 0.5 then
								M4.FPSValue = _mx(1, _mf(M4.FPSFrameCount / (bU - M4.FPSLastSample) + 0.5))
								M4.FPSFrameCount = 0
								M4.FPSLastSample = bU
							end
							local bV = bz()
							if not bV then
								return
							end
							if bv("FOVChanger", _F) then
								if M4.SavedFOV == nil then
									M4.SavedFOV = bV.FieldOfView
								end
								bV.FieldOfView = _mc(_tn(bv("FOVValue", 75)) or 75, 30, 120)
							end
							if bv("Freecam", _F) and M4.Freecam.Active then
								bV.CameraType = Enum.CameraType.Scriptable
								if ba and ba:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									local bW = ba:GetMouseDelta()
									M4.Freecam.Yaw -= bW.X * 0.004
									M4.Freecam.Pitch = _mc(M4.Freecam.Pitch - bW.Y * 0.004, -1.5, 1.5)
								end
								local bW = _CF.fromEulerAnglesYXZ(M4.Freecam.Pitch, M4.Freecam.Yaw, 0)
								local bX = (M4.Freecam.CF and M4.Freecam.CF.Position) or bV.CFrame.Position
								local bY = _V3.zero
								if ba then
									if ba:IsKeyDown(Enum.KeyCode.W) then
										bY += bW.LookVector
									end
									if ba:IsKeyDown(Enum.KeyCode.S) then
										bY -= bW.LookVector
									end
									if ba:IsKeyDown(Enum.KeyCode.D) then
										bY += bW.RightVector
									end
									if ba:IsKeyDown(Enum.KeyCode.A) then
										bY -= bW.RightVector
									end
									if ba:IsKeyDown(Enum.KeyCode.E) or ba:IsKeyDown(Enum.KeyCode.Space) then
										bY += _vn(0, 1, 0)
									end
									if ba:IsKeyDown(Enum.KeyCode.Q) or ba:IsKeyDown(Enum.KeyCode.LeftShift) then
										bY -= _vn(0, 1, 0)
									end
								end
								local bZ = _mc(_tn(bv("FreecamSpeed", 80)) or 80, 10, 400)
								local b0 = _mc(_tn(dt) or 0.016, 0.001, 0.1)
								local b1 = bX + (bY.Magnitude > 0 and (bY.Unit * bZ * b0) or _V3.zero)
								local b2 = _cf(b1) * bW
								M4.Freecam.CF = b2
								bV.CFrame = b2
							end
						end
						local function bU(bV)
							a0.HidePlayers = bV and _T or _F
							if a0.HidePlayers then
								if a7 then
									for _, bW in _ip(a7:GetPlayers()) do
										if bW ~= bo and bW.Character then
											for _, bX in _ip(bW.Character:GetDescendants()) do
												if bX:IsA("BasePart") or bX:IsA("Decal") then
													if M4.HiddenParts[bX] == nil then
														M4.HiddenParts[bX] = bX.LocalTransparencyModifier
													end
													bX.LocalTransparencyModifier = 1
												end
											end
										end
									end
								end
							else
								for bW, bX in _pr(M4.HiddenParts) do
									if bW and bW.Parent then
										_pc(function()
											bW.LocalTransparencyModifier = bX
										end)
									end
								end
								table.clear(M4.HiddenParts)
							end
						end
						local function bV()
							if not bv("HidePlayers", _F) or not a7 then
								return
							end
							for _, bW in _ip(a7:GetPlayers()) do
								if bW ~= bo and bW.Character then
									for _, bX in _ip(bW.Character:GetDescendants()) do
										if
											(bX:IsA("BasePart") or bX:IsA("Decal"))
											and bX.LocalTransparencyModifier < 1
										then
											if M4.HiddenParts[bX] == nil then
												M4.HiddenParts[bX] = bX.LocalTransparencyModifier
											end
											bX.LocalTransparencyModifier = 1
										end
									end
								end
							end
						end
						local function bW(bX)
							a0.Disable3DRendering = bX and _T or _F
							if a9 then
								_pc(function()
									a9:Set3dRenderingEnabled(not a0.Disable3DRendering)
								end)
							end
						end
						local function bX(bY)
							a0.HideScreenAFK = bY and _T or _F
							if not a0.HideScreenAFK then
								if M4.HideScreenGui then
									_pc(function()
										M4.HideScreenGui:Destroy()
									end)
									M4.HideScreenGui = nil
									M4.HideScreenLabel = nil
								end
								return
							end
							if M4.HideScreenGui and M4.HideScreenGui.Parent then
								return
							end
							local bZ = a4("gethui")
							local b0 = (type(bZ) == "function" and _sl(2, _pc(bZ)))
								or bk
								or (bo and bo:FindFirstChild("PlayerGui"))
							if _tf(b0) ~= "Instance" then
								return
							end
							local sg = _iw("ScreenGui")
							sg.Name = "KatalystHub_Asura_HideScreen"
							sg.IgnoreGuiInset = _T
							sg.DisplayOrder = 100
							sg.ResetOnSpawn = _F
							sg.Parent = b0
							local bg = _iw("Frame")
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(10, 12, 16)
							bg.BorderSizePixel = 0
							bg.Parent = sg
							local b1 = _iw("TextLabel")
							b1.Size = _un(1, 0, 0, 36)
							b1.Position = _un(0, 0, 0.44, -20)
							b1.BackgroundTransparency = 1
							b1.Font = Enum.Font.GothamBold
							b1.TextSize = 24
							b1.TextColor3 = _cr(0, 225, 255)
							b1.Text = "KATALYST — ASURA (AFK SCREEN)"
							b1.Parent = bg
							local b2 = _iw("TextLabel")
							b2.Size = _un(1, 0, 0, 28)
							b2.Position = _un(0, 0, 0.44, 20)
							b2.BackgroundTransparency = 1
							b2.Font = Enum.Font.Code
							b2.TextSize = 15
							b2.TextColor3 = _cr(210, 220, 230)
							b2.Text = "Toggle 'Hide Screen (AFK)' off or press menu keybind to return"
							b2.Parent = bg
							M4.HideScreenGui = sg
							M4.HideScreenLabel = b2
						end
						local function bY(bZ, b0)
							a0.FPSCapEnabled = bZ and _T or _F
							if b0 ~= nil then
								a0.FPSCap = _mc(_tn(b0) or 60, 10, 360)
							end
							local b1 = a4("setfpscap")
							if type(b1) == "function" then
								_pc(b1, a0.FPSCapEnabled and a0.FPSCap or 0)
							end
						end
						local function bZ(b0)
							a0.InvisibleChar = b0 and _T or _F
							local b1 = bA(bo)
							if not b1 then
								return
							end
							for _, b2 in _ip(b1:GetDescendants()) do
								if b2:IsA("BasePart") or b2:IsA("Decal") then
									if a0.InvisibleChar then
										if M4.InvisibleSaved[b2] == nil then
											M4.InvisibleSaved[b2] = b2.Transparency
										end
										b2.Transparency = 1
									elseif M4.InvisibleSaved[b2] ~= nil then
										b2.Transparency = M4.InvisibleSaved[b2]
										M4.InvisibleSaved[b2] = nil
									end
								end
							end
						end
						local function b0(b1)
							a0.BigHead = b1 and _T or _F
							local b2 = bC(bo)
							if not b2 then
								return
							end
							local hs = b2:FindFirstChild("HeadScale")
							if hs and hs:IsA("NumberValue") then
								hs.Value = a0.BigHead and 3.5 or (_tn(bv("CharScale", 1.0)) or 1.0)
							end
						end
						local function b1(b2)
							local sc = _mc(_tn(b2) or 1.0, 0.3, 4.0)
							a0.CharScale = sc
							local b3 = bC(bo)
							if not b3 then
								return _F
							end
							local b4 = _F
							for _, b5 in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = b3:FindFirstChild(b5)
								if nv and nv:IsA("NumberValue") then
									if b5 == "HeadScale" and bv("BigHead", _F) then
										nv.Value = _mx(sc, 3.5)
									else
										nv.Value = sc
									end
									b4 = _T
								end
							end
							return b4
						end
						local function b2(dt)
							local b3 = bB(bo)
							local b4 = bC(bo)
							if b3 then
								if bv("FreezeChar", _F) then
									if not b3.Anchored then
										b3.Anchored = _T
									end
								elseif b3.Anchored and not bv("Freecam", _F) then
									b3.Anchored = _F
								end
								if bv("SpinChar", _F) then
									local b5 = _tn(bv("SpinSpeed", 24)) or 24
									M4.SpinAngle = (M4.SpinAngle + b5 * (_tn(dt) or 0.016)) % (math.pi * 2)
									b3.CFrame = _cf(b3.Position) * _ca(0, M4.SpinAngle, 0)
								end
							end
							if b4 then
								if bv("SitChar", _F) and not b4.Sit then
									b4.Sit = _T
								end
							end
						end
						local function b3()
							local b4 = 0
							if bj and type(bj.GetTotalMemoryUsageMb) == "function" then
								local ok, m = _pc(bj.GetTotalMemoryUsageMb, bj)
								if ok and type(m) == "number" then
									b4 = _mf(m)
								end
							end
							local b5 = _sf(
								"%d fps  |  Memory: %d MB  |  Uptime: %s",
								M4.FPSValue,
								b4,
								bI.formatDuration(os.clock() - M4.StartTime)
							)
							if M4.Labels.PerfInfo and M4.Labels.PerfInfo.SetText then
								M4.Labels.PerfInfo:SetText(b5)
							end
							if M4.HideScreenLabel and M4.HideScreenLabel.Parent then
								M4.HideScreenLabel.Text = b5
							end
						end
						bI.applyFullBright = bL
						bI.applyNoFog = bM
						bI.setForceTimeEnabled = bN
						bI.applyGraphicsOptimizer = bO
						bI.setFOVEnabled = bQ
						bI.setInfZoomEnabled = bR
						bI.setFreecamEnabled = bS
						bI.setHidePlayersEnabled = bU
						bI.setDisable3DRendering = bW
						bI.setHideScreenAFK = bX
						bI.applyFPSCap = bY
						bI.applyInvisibleCharacter = bZ
						bI.applyBigHead = b0
						bI.applyCharScale = b1
						bI._stepLightingGuards = bP
						bI._stepCameraRender = bT
						bI._stepHidePlayers = bV
						bI._stepCharacterMods = b2
						bI._stepPerfLabel = b3
					end
					do
						local function bJ()
							local bK = { a4("request"), a4("http_request") }
							local bL = a4("syn")
							if type(bL) == "table" and type(bL.request) == "function" then
								_tin(bK, bL.request)
							end
							local bM = a4("http")
							if type(bM) == "table" and type(bM.request) == "function" then
								_tin(bK, bM.request)
							end
							for _, fn in _ip(bK) do
								if type(fn) == "function" then
									return fn
								end
							end
							return nil
						end
						local function bK(bL)
							local fn = bJ()
							if fn then
								local ok, bM = _pc(fn, bL)
								if ok and type(bM) == "table" then
									return _T, bM
								end
							end
							if bL and bL.Method == "GET" and type(game.HttpGet) == "function" then
								local ok, bM = _pc(game.HttpGet, game, bL.Url)
								if ok and type(bM) == "string" then
									return _T, { StatusCode = 200, Body = bM }
								end
							end
							return _F, nil
						end
						local function bL()
							local bM = _ts(bv("WebhookURL", a0.WebhookURL or "")):gsub("^%s*(.-)%s*$", "%1")
							if #bM == 0 or not bM:match("^https?://") then
								return nil
							end
							return bM
						end
						local function bM(bN, bO, bP, bQ, bR)
							local bS = bL()
							if not bS or not bd then
								return _F
							end
							local bT = os.clock()
							if bN ~= "Test" and (bT - (M4.WebhookCooldowns[bN] or 0)) < 3 then
								return _F
							end
							M4.WebhookCooldowns[bN] = bT
							local bU = {
								username = "Katalyst — Asura",
								embeds = {
									{
										title = _ts(bO or "Katalyst | Asura"),
										description = _ts(bP or ""),
										color = _tn(bQ) or 5814783,
										fields = bR,
										footer = {
											text = _sf(
												"%s | PlaceId: %d | JobId: %s",
												bo and bo.Name or "Player",
												game.PlaceId,
												_ts(game.JobId)
											),
										},
									},
								},
							}
							local bV, bW = _pc(bd.JSONEncode, bd, bU)
							if not bV or type(bW) ~= "string" then
								return _F
							end
							_tks(function()
								bK({ Url = bS, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bW })
							end)
							return _T
						end
						bI.httpRequestSafe = bK
						bI.getValidWebhookURL = bL
						bI.sendEventWebhook = bM
					end
					do
						local function bJ()
							for bK, bL in _pr(M4.ChatSpyConns) do
								if bL and type(bL.Disconnect) == "function" then
									_pc(bL.Disconnect, bL)
								end
								M4.ChatSpyConns[bK] = nil
							end
							if M4.ChatSpyGui then
								_pc(function()
									M4.ChatSpyGui:Destroy()
								end)
								M4.ChatSpyGui = nil
								M4.ChatSpyList = nil
							end
							table.clear(M4.ChatSpyLines)
						end
						local function bK()
							if M4.ChatSpyGui and M4.ChatSpyGui.Parent then
								return M4.ChatSpyGui
							end
							local bL = a4("gethui")
							local bM = (type(bL) == "function" and _sl(2, _pc(bL)))
								or bk
								or (bo and bo:FindFirstChild("PlayerGui"))
							if _tf(bM) ~= "Instance" then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = "KatalystHub_Asura_ChatSpy"
							sg.ResetOnSpawn = _F
							sg.DisplayOrder = 500
							sg.Parent = bM
							local bN = _iw("Frame")
							bN.Size = _uo(380, 210)
							bN.Position = _un(0, 18, 1, -240)
							bN.BackgroundColor3 = _cr(16, 18, 24)
							bN.BackgroundTransparency = 0.15
							bN.BorderSizePixel = 0
							bN.Active = _T
							bN.Draggable = _T
							bN.Parent = sg
							local bO = _iw("UICorner")
							bO.CornerRadius = UDim.new(0, 8)
							bO.Parent = bN
							local bP = _iw("TextLabel")
							bP.Size = _un(1, -12, 0, 24)
							bP.Position = _uo(8, 2)
							bP.BackgroundTransparency = 1
							bP.Font = Enum.Font.GothamBold
							bP.TextSize = 13
							bP.TextXAlignment = Enum.TextXAlignment.Left
							bP.TextColor3 = _cr(0, 225, 255)
							bP.Text = "Asura Chat Spy"
							bP.Parent = bN
							local bQ = _iw("ScrollingFrame")
							bQ.Position = _uo(6, 26)
							bQ.Size = _un(1, -12, 1, -32)
							bQ.BackgroundTransparency = 1
							bQ.BorderSizePixel = 0
							bQ.ScrollBarThickness = 3
							bQ.AutomaticCanvasSize = Enum.AutomaticSize.Y
							bQ.CanvasSize = _un()
							bQ.Parent = bN
							local bR = _iw("UIListLayout")
							bR.Padding = UDim.new(0, 2)
							bR.SortOrder = Enum.SortOrder.LayoutOrder
							bR.Parent = bQ
							M4.ChatSpyGui = sg
							M4.ChatSpyList = bQ
							return sg
						end
						local function bL(bM, bN)
							if not bv("AsuraChatSpy", a0.ChatSpy) then
								return
							end
							local bO = M4.ChatSpyList
							if not bO or not bO.Parent then
								bK()
								bO = M4.ChatSpyList
							end
							if not bO then
								return
							end
							local bP = _iw("TextLabel")
							bP.Size = _un(1, -6, 0, 0)
							bP.AutomaticSize = Enum.AutomaticSize.Y
							bP.BackgroundTransparency = 1
							bP.TextWrapped = _T
							bP.TextXAlignment = Enum.TextXAlignment.Left
							bP.Font = Enum.Font.Code
							bP.TextSize = 12
							bP.TextColor3 = _cr(230, 236, 244)
							bP.Text = _sf("[%s]: %s", _ts(bM), _ts(bN))
							bP.Parent = bO
							_tin(M4.ChatSpyLines, bP)
							while #M4.ChatSpyLines > 50 do
								local bQ = _trm(M4.ChatSpyLines, 1)
								if bQ then
									_pc(function()
										bQ:Destroy()
									end)
								end
							end
						end
						local function bM(bN)
							if not bN or _tf(bN) ~= "Instance" then
								return
							end
							local bO = "Chat_" .. _ts(bN.UserId)
							if M4.ChatSpyConns[bO] then
								return
							end
							if bN.Chatted then
								M4.ChatSpyConns[bO] = bN.Chatted:Connect(function(bP)
									if not S.Unloaded and bv("AsuraChatSpy", a0.ChatSpy) then
										bL(bN.DisplayName or bN.Name, bP)
									end
								end)
							end
						end
						local function bN()
							local bO = bv("AsuraChatSpy", a0.ChatSpy) and _T or _F
							if not bO then
								if M4.ChatSpyGui or next(M4.ChatSpyConns) ~= nil then
									bJ()
								end
								return
							end
							bK()
							if a7 then
								for _, bP in _ip(a7:GetPlayers()) do
									bM(bP)
								end
								if not M4.ChatSpyConns.PlayerAdded then
									M4.ChatSpyConns.PlayerAdded = a7.PlayerAdded:Connect(function(bP)
										if not S.Unloaded and bv("AsuraChatSpy", a0.ChatSpy) then
											bM(bP)
										end
									end)
								end
							end
							if bn and not M4.ChatSpyConns.TextChat and bn.MessageReceived then
								M4.ChatSpyConns.TextChat = bn.MessageReceived:Connect(function(bP)
									if S.Unloaded or not bv("AsuraChatSpy", a0.ChatSpy) then
										return
									end
									if type(bP) == "userdata" or type(bP) == "table" then
										local bQ = bP.TextSource
										local bR = bP.Text
										if bR and #bR > 0 then
											local bS = bQ and bQ.Name or "System"
											bL(bS, bR)
										end
									end
								end)
							end
						end
						local function bO(bP)
							if not a7 then
								return 0
							end
							a0.AlertedStaff = a0.AlertedStaff or {}
							local bQ = 0
							for _, bR in _ip(a7:GetPlayers()) do
								if bR ~= bo then
									local bS = bI.resolveStaffRole(bR)
									if bS then
										bQ += 1
										if not a0.AlertedStaff[bR.UserId] then
											a0.AlertedStaff[bR.UserId] = _T
											local bT = _sf("%s (@%s) — %s", bR.DisplayName, bR.Name, bS)
											warn("[Asura] STAFF DETECTED: " .. bT)
											bx("Staff Alert", bT, 8, "Warning")
											if bv("WebhookStaffAlert", _F) and bI.sendEventWebhook then
												bI.sendEventWebhook(
													"StaffAlert",
													"Asura Staff Detected",
													_sf("**%s** (@%s) joined as **%s**", bR.DisplayName, bR.Name, bS),
													15158332
												)
											end
											if bv("StaffAutoLeave", _F) and bo then
												_pc(function()
													bo:Kick("[Katalyst] Staff detected: " .. bT)
												end)
												return bQ
											elseif bv("StaffAutoHop", _F) and bI.hopServer then
												bI.hopServer(bv("HopMode", a0.HopMode or "Random"))
												return bQ
											end
										end
									end
								end
							end
							if bP and bQ == 0 then
								bx("Staff Alert", "No staff detected in server", 3, "Info")
							end
							return bQ
						end
						local function bP(bQ)
							if not bQ or _tf(bQ) ~= "Instance" then
								return _F
							end
							local bR = bQ:GetAttribute("Attacking")
								or bQ:GetAttribute("Action")
								or bQ:GetAttribute("Swing")
							if bR then
								return _T
							end
							local bS = bQ:FindFirstChildOfClass("Humanoid")
							local bT = bS and bS:FindFirstChildOfClass("Animator")
							if bT then
								for _, bU in _ip(bT:GetPlayingAnimationTracks()) do
									local bV = bU.Animation
									if bV and bU.IsPlaying then
										local bW = _ts(bV.Name .. " " .. bV.AnimationId):lower()
										if
											bW:find("punch", 1, _T)
											or bW:find("kick", 1, _T)
											or bW:find("heavy", 1, _T)
											or bW:find("attack", 1, _T)
											or bW:find("m1", 1, _T)
										then
											return _T
										end
									end
								end
							end
							return _F
						end
						local function bQ()
							local bR = bv("ProximityAlert", _F)
							local bS = bv("CombatProximityAlert", _F)
							if not bR and not bS then
								return
							end
							local bT = bB(bo)
							if not bT or not a7 then
								return
							end
							local bU = _tn(bv("ProximityDist", 45)) or 45
							local bV = os.clock()
							for _, bW in _ip(a7:GetPlayers()) do
								if bW ~= bo then
									local bX = bB(bW)
									local bY = bA(bW)
									local bZ = bC(bW)
									if bX and bY and bZ and bZ.Health > 0 then
										local b0 = (bX.Position - bT.Position).Magnitude
										if b0 <= bU then
											local b1 = bP(bY)
											if bR or (bS and b1) then
												local b2 = M4.AlertedProximity[bW.UserId] or 0
												if (bV - b2) >= 12 then
													M4.AlertedProximity[bW.UserId] = bV
													local b3 = b1 and "ATTACKING NEARBY" or "Player Nearby"
													local b4 = _sf("%s (@%s) — %dm", bW.DisplayName, bW.Name, _mf(b0))
													bx(b3, b4, 4, b1 and "Warning" or "Info")
													if bv("WebhookProximity", _F) and bI.sendEventWebhook then
														bI.sendEventWebhook(
															"Proximity",
															b3,
															b4,
															b1 and 15105570 or 3447003
														)
													end
												end
											end
										elseif M4.AlertedProximity[bW.UserId] and b0 > (bU + 15) then
											M4.AlertedProximity[bW.UserId] = nil
										end
									end
								end
							end
						end
						local function bR()
							if S.Unloaded then
								return
							end
							bt("IdleKeepAlive", function()
								if bf then
									bf:CaptureController()
									bf:ClickButton2(_v2(0, 0))
								end
							end)
							M4.IdleLastPulseAt = os.clock()
						end
						local function bS(bT)
							a0.IdleKeepAlive = bT and _T or _F
							bu("Mod04_IdleKeepAlive")
							if a0.IdleKeepAlive then
								M4.IdleLastPulseAt = os.clock()
								if bo and bo.Idled then
									a1.Mod04_IdleKeepAlive = bo.Idled:Connect(function()
										if S.Unloaded or not bv("IdleKeepAlive", _F) then
											return
										end
										bR()
									end)
								end
							end
						end
						local function bT()
							if bv("IdleKeepAlive", _F) then
								local bU = _mc(_tn(bv("IdleInterval", 240)) or 240, 30, 900)
								if (os.clock() - M4.IdleLastPulseAt) >= bU then
									bR()
								end
							end
							if bv("AntiAfkTp", a0.AntiAfkTp) and (os.clock() - M4.LastAfkTpAt) >= 45 then
								M4.LastAfkTpAt = os.clock()
								bE("AntiAfkTp")
								if bo then
									local bU = bo:FindFirstChild("PlayerGui")
									local bV = bU and (bU:FindFirstChild("AFK", _T) or bU:FindFirstChild("AntiAfk", _T))
									if bV and bV:IsA("GuiObject") and bV.Visible then
										local bW = bV:FindFirstChildWhichIsA("GuiButton", _T)
										local bX = a4("firesignal")
										if bW and type(bX) == "function" then
											_pc(bX, bW.MouseButton1Click)
										end
									end
								end
							end
						end
						local function bU()
							local bV = a4("getconnections")
							if type(bV) ~= "function" or not bl then
								return
							end
							_pc(function()
								for _, bW in _ip(bV(bl.Error)) do
									if bW and type(bW.Disable) == "function" then
										_pc(bW.Disable, bW)
									end
								end
							end)
						end
						local function bV(bW)
							a0.AntiKick = bW and _T or _F
							if not a0.AntiKick then
								return
							end
							if type(aW.installHooks) == "function" then
								_pc(aW.installHooks)
							end
							if not M4.AntiKickInstalled and not a0.HookInstalled then
								local bX = a4("hookmetamethod")
								local bY = a4("getnamecallmethod")
								local bZ = a4("newcclosure")
								if type(bX) == "function" and type(bY) == "function" then
									local b0 = type(bZ) == "function" and bZ or function(f)
										return f
									end
									local ok = _pc(function()
										local b1
										b1 = bX(
											game,
											"__namecall",
											b0(function(self, ...)
												if
													a0.AntiKick
													and not S.Unloaded
													and self == bo
													and _ts(bY()):lower() == "kick"
												then
													bx("Anti Kick", "Blocked a kick", 3, "Warning")
													return nil
												end
												return b1(self, ...)
											end)
										)
									end)
									if ok then
										M4.AntiKickInstalled = _T
										a0.HookInstalled = _T
									end
								end
							end
						end
						local function bW(bX)
							a0.AutoRejoinDisconnect = bX and _T or _F
							if
								a0.AutoRejoinDisconnect
								and not M4.AutoRejoinInstalled
								and bi
								and bi.ErrorMessageChanged
							then
								M4.AutoRejoinInstalled = _T
								a1.Mod04_AutoRejoin = bi.ErrorMessageChanged:Connect(function()
									if S.Unloaded or not bv("AutoRejoinDisconnect", _F) then
										return
									end
									_tkd(2.0, function()
										if not S.Unloaded and bv("AutoRejoinDisconnect", _F) and bc and bo then
											_pc(bc.TeleportToPlaceInstance, bc, game.PlaceId, game.JobId, bo)
										end
									end)
								end)
							end
						end
						local function bX()
							return "KatalystHub_" .. bq .. "/rejoin_spot.json"
						end
						local function bY()
							local bZ = bB(bo)
							if not bZ then
								return _F
							end
							a0.SavedSpot = bZ.CFrame
							local b0 = a4("writefile")
							local b1 = a4("makefolder")
							if type(b0) == "function" and bd then
								_pc(function()
									if type(b1) == "function" then
										_pc(b1, "KatalystHub_" .. bq)
									end
									local b2 =
										{ place = game.PlaceId, at = os.time(), cf = { bZ.CFrame:GetComponents() } }
									b0(bX(), bd:JSONEncode(b2))
								end)
							end
							return _T
						end
						local function bZ()
							local b0 = bX()
							local b1 = a4("isfile")
							local b2 = a4("readfile")
							local b3 = a4("delfile")
							if type(b1) ~= "function" or type(b2) ~= "function" or not bd then
								return _F
							end
							local b4, b5 = _pc(b1, b0)
							if not b4 or not b5 then
								return _F
							end
							local b6, b7 = _pc(b2, b0)
							if not b6 or type(b7) ~= "string" then
								return _F
							end
							local b8, b9 = _pc(bd.JSONDecode, bd, b7)
							if not b8 or type(b9) ~= "table" or type(b9.cf) ~= "table" or #b9.cf < 12 then
								return _F
							end
							if _tn(b9.place) ~= game.PlaceId then
								return _F
							end
							if b9.at and (os.time() - _tn(b9.at)) > 600 then
								if type(b3) == "function" then
									_pc(b3, b0)
								end
								return _F
							end
							local cf = _cf(table.unpack(b9.cf, 1, 12))
							a0.SavedSpot = cf
							if type(b3) == "function" then
								_pc(b3, b0)
							end
							task.defer(function()
								for _ = 1, 20 do
									local r = bB(bo)
									if r then
										r.CFrame = cf
										bx("Rejoin Spot", "Returned to your saved spot", 3, "Success")
										break
									end
									_tkw(0.25)
								end
							end)
							return _T
						end
						local function b0()
							if not bv("WebhookDeath", _F) then
								return
							end
							local b1 = bA(bo)
							local b2 = bC(bo)
							if b1 and b2 and M4.DeathBoundChar ~= b1 then
								M4.DeathBoundChar = b1
								bu("Mod04_DeathWatch")
								a1.Mod04_DeathWatch = b2.Died:Connect(function()
									if not S.Unloaded and bv("WebhookDeath", _F) and bI.sendEventWebhook then
										bI.sendEventWebhook(
											"Death",
											"Asura Character Died",
											"Your character died in server " .. _ts(game.JobId),
											15158332
										)
									end
								end)
							end
						end
						local function b1()
							bu("Mod04_PlrRemoving")
							if a7 then
								a1.Mod04_PlrRemoving = a7.PlayerRemoving:Connect(function(b2)
									M4.StaffRoleCache[b2.UserId] = nil
									M4.AlertedProximity[b2.UserId] = nil
									if a0.AlertedStaff then
										a0.AlertedStaff[b2.UserId] = nil
									end
									local b3 = "Chat_" .. _ts(b2.UserId)
									if M4.ChatSpyConns[b3] then
										_pc(function()
											M4.ChatSpyConns[b3]:Disconnect()
										end)
										M4.ChatSpyConns[b3] = nil
									end
								end)
							end
						end
						bI.scanStaffWatchdog = bO
						bI.syncChatSpyState = bN
						bI.clearChatSpyWindow = bJ
						bI.pulseIdleKeepAlive = bR
						bI.setIdleKeepAliveEnabled = bS
						bI.disableErrorConnections = bU
						bI.installAntiKickExtended = bV
						bI.setAutoRejoinDisconnect = bW
						bI.saveRejoinSpotToDisk = bY
						bI.loadRejoinSpotFromDisk = bZ
						bI._stepProximityWatchdog = bQ
						bI._stepIdleAndAfkTp = bT
						bI._stepDeathWebhookWatcher = b0
						b1()
						bt("RestoreRejoinSpot", bZ)
					end
					do
						local function bJ()
							return "KatalystHub_" .. bq .. "/servers.json"
						end
						local function bK()
							table.clear(M4.RecentServers)
							table.clear(M4.RecentLabelMap)
							local bL = bJ()
							local bM = a4("isfile")
							local bN = a4("readfile")
							if type(bM) == "function" and type(bN) == "function" and bd then
								local bO, bP = _pc(bM, bL)
								if bO and bP then
									local bQ, bR = _pc(bN, bL)
									if bQ and type(bR) == "string" then
										local bS, bT = _pc(bd.JSONDecode, bd, bR)
										if bS and type(bT) == "table" then
											for _, bU in _ip(bT) do
												if type(bU) == "table" and type(bU.id) == "string" and #bU.id > 4 then
													_tin(M4.RecentServers, bU)
												end
											end
										end
									end
								end
							end
							return M4.RecentServers
						end
						local function bL()
							local bM = bJ()
							bK()
							local bN = _ts(game.JobId or "")
							if #bN == 0 then
								return
							end
							local bO = { { id = bN, placeId = game.PlaceId, at = os.time(), players = a7
									and #a7:GetPlayers()
								or 0 } }
							for _, bP in _ip(M4.RecentServers) do
								if bP.id ~= bN and #bO < 12 then
									_tin(bO, bP)
								end
							end
							M4.RecentServers = bO
							local bP = a4("writefile")
							local bQ = a4("makefolder")
							if type(bP) == "function" and bd then
								_pc(function()
									if type(bQ) == "function" then
										_pc(bQ, "KatalystHub_" .. bq)
									end
									bP(bM, bd:JSONEncode(bO))
								end)
							end
						end
						local function bM()
							bK()
							table.clear(M4.RecentLabelMap)
							local bN = {}
							for bO, bP in _ip(M4.RecentServers) do
								local bQ = (bP.id == _ts(game.JobId)) and " (current)" or ""
								local bR = bP.id:sub(1, 8)
								local bS = _sf("#%d  %s...  %d plrs%s", bO, bR, _tn(bP.players) or 0, bQ)
								_tin(bN, bS)
								M4.RecentLabelMap[bS] = bP
							end
							if #bN == 0 then
								_tin(bN, "None yet")
							end
							return bN
						end
						local function bN(bO)
							local bP = (bO == "Fullest" or bO == "Desc") and "Desc" or "Asc"
							local bQ = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bP
							)
							local ok, bR = bI.httpRequestSafe({ Url = bQ, Method = "GET" })
							if not ok or not bR or type(bR.Body) ~= "string" or not bd then
								return {}
							end
							local bS, bT = _pc(bd.JSONDecode, bd, bR.Body)
							if not bS or type(bT) ~= "table" or type(bT.data) ~= "table" then
								return {}
							end
							local bU = {}
							for _, bV in _ip(bT.data) do
								if
									type(bV) == "table"
									and bV.id ~= game.JobId
									and bV.playing
									and bV.maxPlayers
									and bV.playing < bV.maxPlayers
								then
									_tin(bU, bV)
								end
							end
							M4.PublicServers = bU
							return bU
						end
						local function bO(bP)
							local bQ = bN(bP or bv("ServerBrowserOrder", "Smallest"))
							table.clear(M4.ServerLabelMap)
							local bR = {}
							local bS = _tn(bv("ServerMinPlayers", 0)) or 0
							local bT = _tn(bv("ServerMaxPlayers", 100)) or 100
							for bU, bV in _ip(bQ) do
								local p = _tn(bV.playing) or 0
								local m = _tn(bV.maxPlayers) or 100
								if p >= bS and p <= bT then
									local bW = bV.ping and (_ts(bV.ping) .. " ms") or ""
									local bX = _sf("#%d  %d/%d players  %s", bU, p, m, bW)
									_tin(bR, bX)
									M4.ServerLabelMap[bX] = bV.id
								end
							end
							if #bR == 0 then
								_tin(bR, "No other servers")
							end
							return bR
						end
						local function bP(bQ)
							local bR = _ts(bQ or bv("HopMode", a0.HopMode or "Random"))
							local bS = (bR == "Smallest") and "Asc" or "Desc"
							local bT = bN(bS)
							if #bT == 0 then
								bx("Server Hop", "No other server found, rejoining", 3, "Warning")
								if bc and bo then
									_pc(bc.Teleport, bc, game.PlaceId, bo)
								end
								return _F
							end
							local bU = bT[1]
							if bR == "Random" then
								bU = bT[math.random(1, #bT)]
							elseif bR == "Lowest Ping" then
								local bV = math.huge
								for _, bW in _ip(bT) do
									local p = _tn(bW.ping) or math.huge
									if p < bV then
										bV = p
										bU = bW
									end
								end
							end
							if bU and bU.id and bc and bo then
								if bv("WebhookServerHop", _F) and bI.sendEventWebhook then
									bI.sendEventWebhook(
										"ServerHop",
										"Asura Server Hopping",
										_sf(
											"Mode: %s | Target players: %d/%d",
											bR,
											_tn(bU.playing) or 0,
											_tn(bU.maxPlayers) or 0
										),
										3447003
									)
								end
								bx(
									"Server Hop",
									_sf("Hopping to a server with %d players", _tn(bU.playing) or 0),
									3,
									"Success"
								)
								local ok = _pc(bc.TeleportToPlaceInstance, bc, game.PlaceId, bU.id, bo)
								if not ok then
									bx("Server Hop", "Couldn't join that server", 3, "Error")
								end
								return ok
							end
							return _F
						end
						local function bQ(bR)
							local bS = _ts(bR or bv("ServerLink", "")):gsub("^%s*(.-)%s*$", "%1")
							local bT = _tn(bS:match("placeId=(%d+)")) or game.PlaceId
							local bU = bS:match("gameInstanceId=([%x%-]+)")
								or bS:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							if not bU or #bU < 8 then
								bx("Join Server", "That isn't a server link", 3, "Warning")
								return _F
							end
							if bc and bo then
								bx("Join Server", "Joining " .. bU:sub(1, 8) .. "...", 2, "Info")
								local ok = _pc(bc.TeleportToPlaceInstance, bc, bT, bU, bo)
								if not ok then
									bx("Join Server", "Couldn't join that server", 3, "Error")
								end
								return ok
							end
							return _F
						end
						local function bR()
							bI.saveRejoinSpotToDisk()
							bx("Rejoin", "Rejoining this server", 3, "Info")
							if bc and bo then
								local ok = _pc(bc.TeleportToPlaceInstance, bc, game.PlaceId, game.JobId, bo)
								if not ok then
									_pc(bc.Teleport, bc, game.PlaceId, bo)
								end
								return _T
							end
							return _F
						end
						local function bS()
							local bT = a4("setclipboard")
							if type(bT) ~= "function" then
								bx("Server", "Couldn't copy it", 3, "Error")
								return _F
							end
							local ok = _pc(bT, _ts(game.JobId))
							bx("Server", ok and "Job ID copied" or "Couldn't copy it", 3, ok and "Success" or "Error")
							return ok
						end
						local function bT()
							local bU = a4("setclipboard")
							if type(bU) ~= "function" then
								bx("Server", "Couldn't copy it", 3, "Error")
								return _F
							end
							local bV = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							local ok = _pc(bU, bV)
							bx(
								"Server",
								ok and "Server link copied" or "Couldn't copy it",
								3,
								ok and "Success" or "Error"
							)
							return ok
						end
						local function bU(bV, bW)
							a0.HopTimer = bV and _T or _F
							if bW ~= nil then
								a0.HopTimerMinutes = _mc(_tn(bW) or 30, 1, 180)
							end
							M4.HopTimer.Generation += 1
							if a0.HopTimer then
								local bX = M4.HopTimer.Generation
								M4.HopTimer.Active = _T
								M4.HopTimer.Deadline = os.clock() + (a0.HopTimerMinutes * 60)
								_tks(function()
									while
										not S.Unloaded
										and M4.HopTimer.Active
										and M4.HopTimer.Generation == bX
										and a0.HopTimer
									do
										local bY = _mx(0, math.ceil(M4.HopTimer.Deadline - os.clock()))
										if M4.Labels.HopTimer and M4.Labels.HopTimer.SetText then
											local bZ = _mf(bY / 60)
											local b0 = bY % 60
											M4.Labels.HopTimer:SetText(_sf("Hopping in %d:%02d", bZ, b0))
										end
										if bY <= 0 then
											if M4.Labels.HopTimer and M4.Labels.HopTimer.SetText then
												M4.Labels.HopTimer:SetText("Hopping")
											end
											bx("Hop Timer", "Time's up, hopping servers", 3, "Info")
											bP(bv("HopMode", a0.HopMode))
											break
										end
										_tkw(1)
									end
								end)
							else
								M4.HopTimer.Active = _F
								if M4.Labels.HopTimer and M4.Labels.HopTimer.SetText then
									M4.Labels.HopTimer:SetText("Timer is off")
								end
							end
						end
						local function bV()
							if not M4.Labels.ServerInfo or not M4.Labels.ServerInfo.SetText then
								return
							end
							local bW = 0
							if bj then
								_pc(function()
									local bX = bj:FindFirstChild("Network")
									local bY = bX and bX:FindFirstChild("ServerStatsItem")
									local dp = bY and bY:FindFirstChild("Data Ping")
									if dp and type(dp.GetValue) == "function" then
										bW = _mf(dp:GetValue())
									end
								end)
							end
							local bX = a7 and #a7:GetPlayers() or 0
							local bY = a7 and a7.MaxPlayers or 0
							local bZ = bI.formatDuration(os.clock() - M4.StartTime)
							local b0 = _ts(game.JobId or ""):sub(1, 8)
							M4.Labels.ServerInfo:SetText(
								_sf("%s | %d/%d plrs | %d ms | Age: %s | Job: %s", M4.GameTitle, bX, bY, bW, bZ, b0)
							)
						end
						_tks(function()
							if bm then
								local ok, bW = _pc(bm.GetProductInfo, bm, game.PlaceId)
								if ok and type(bW) == "table" and bW.Name then
									M4.GameTitle = _ts(bW.Name)
								end
							end
						end)
						bI.fetchPublicServers = bN
						bI.getPublicServerDropdownValues = bO
						bI.getRecentServerDropdownValues = bM
						bI.hopServer = bP
						bI.joinByLinkOrJobId = bQ
						bI.rejoinSameSpot = bR
						bI.copyJobId = bS
						bI.copyServerLink = bT
						bI.setHopTimerEnabled = bU
						bI._stepServerStatusLabel = bV
						bt("RecordServer", bL)
					end
					do
						local function bJ(bK, bL, bM)
							if not bK or type(bK.AddToggle) ~= "function" or not bw(bL) then
								return nil
							end
							return bK:AddToggle(bL, bM)
						end
						local function bK(bL, bM, bN)
							if not bL or type(bL.AddSlider) ~= "function" or not bw(bM) then
								return nil
							end
							return bL:AddSlider(bM, bN)
						end
						local function bL(bM, bN, bO)
							if not bM or type(bM.AddDropdown) ~= "function" or not bw(bN) then
								return nil
							end
							return bM:AddDropdown(bN, bO)
						end
						local function bM(bN, bO, bP)
							if not bN or type(bN.AddInput) ~= "function" or not bw(bO) then
								return nil
							end
							return bN:AddInput(bO, bP)
						end
						local function bN(bO, bP, bQ)
							if not bO or type(bO.AddColorPicker) ~= "function" or not bw(bP) then
								return nil
							end
							return bO:AddColorPicker(bP, bQ)
						end
						local bO = aZ.VisualsTab
						local bP = aZ.ESPCfgSub
						local bQ = aZ.PlayerTab
						local bR = aZ.SafetyTab
						if bO and type(bO.AddGroupbox) == "function" then
							local bS = bO:AddGroupbox("Gym, Item & NPC ESP", "compass")
							bJ(bS, "GymESP", {
								Text = "Gym Stations ESP",
								Description = "Highlights Treadmills, Squats, Benches, Pull-ups & Bags",
								Default = _F,
								Callback = function(v)
									a0.GymESP = v
									if not v then
										bI.clearCategoryESP("GymStations")
									end
								end,
							})
							bN(bS, "GymESPColor", {
								Text = "Gym ESP Color",
								Default = a0.GymESPColor,
								Callback = function(c)
									a0.GymESPColor = c
								end,
							})
							bJ(bS, "ItemESP", {
								Text = "Item & Drop ESP",
								Description = "Highlights crates, money drops, food & pickups",
								Default = _F,
								Callback = function(v)
									a0.ItemESP = v
									if not v then
										bI.clearCategoryESP("WorldItems")
									end
								end,
							})
							bN(bS, "ItemESPColor", {
								Text = "Item ESP Color",
								Default = a0.ItemESPColor,
								Callback = function(c)
									a0.ItemESPColor = c
								end,
							})
							bJ(bS, "TrainerESP", {
								Text = "Trainer & NPC ESP",
								Description = "Highlights style trainers, shops, clerks & NPCs",
								Default = _F,
								Callback = function(v)
									a0.TrainerESP = v
									if not v then
										bI.clearCategoryESP("Trainers")
									end
								end,
							})
							bN(bS, "TrainerESPColor", {
								Text = "Trainer ESP Color",
								Default = a0.TrainerESPColor,
								Callback = function(c)
									a0.TrainerESPColor = c
								end,
							})
							bS:AddButton({
								Text = "TP Nearest Gym Station",
								Callback = function()
									bI.teleportNearestGymStation()
								end,
							})
							bS:AddButton({
								Text = "TP Nearest Item / Crate",
								Callback = function()
									bI.teleportNearestWorldItem()
								end,
							})
							bS:AddButton({
								Text = "Clear All ESP Overlays",
								Callback = function()
									bI.clearAllEspOverlays()
									bx("ESP", "Cleared all ESP overlays", 2, "Info")
								end,
							})
							local bT = bO:AddGroupbox("Lighting & Camera", "sun")
							bJ(bT, "FullBright", {
								Text = "Fullbright",
								Default = _F,
								Callback = function(v)
									bI.applyFullBright(v)
								end,
							})
							bJ(bT, "NoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function(v)
									bI.applyNoFog(v)
								end,
							})
							bJ(bT, "ForceTime", {
								Text = "Force ClockTime",
								Default = _F,
								Callback = function(v)
									bI.setForceTimeEnabled(v, a0.ForceHour)
								end,
							})
							bK(bT, "ForceHour", {
								Text = "Clock Hour",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									bI.setForceTimeEnabled(a0.ForceTime, v)
								end,
							})
							bJ(bT, "FOVChanger", {
								Text = "FOV Changer",
								Default = _F,
								Callback = function(v)
									bI.setFOVEnabled(v, a0.FOVValue)
								end,
							})
							bK(bT, "FOVValue", {
								Text = "Camera FOV",
								Default = 75,
								Min = 30,
								Max = 120,
								Decimals = 0,
								Callback = function(v)
									bI.setFOVEnabled(a0.FOVChanger, v)
								end,
							})
							bJ(bT, "InfZoom", {
								Text = "Infinite Camera Zoom",
								Default = _F,
								Callback = function(v)
									bI.setInfZoomEnabled(v)
								end,
							})
							bJ(bT, "Freecam", {
								Text = "Freecam (Hold RMB to Look)",
								Default = _F,
								Callback = function(v)
									bI.setFreecamEnabled(v)
								end,
							})
							bK(bT, "FreecamSpeed", {
								Text = "Freecam Speed",
								Default = 80,
								Min = 15,
								Max = 300,
								Decimals = 0,
								Callback = function(v)
									a0.FreecamSpeed = _tn(v) or 80
								end,
							})
							local bU = bO:AddGroupbox("Performance & Render", "cpu")
							M4.Labels.PerfInfo = bU:AddLabel("60 fps  |  Memory: -- MB  |  Uptime: 0s")
							bJ(bU, "GraphicsOptimizer", {
								Text = "Graphics Optimizer (FPS Boost)",
								Description = "Disables shadows, post effects, water waves and particles",
								Default = _F,
								Callback = function(v)
									bI.applyGraphicsOptimizer(v)
								end,
							})
							bJ(bU, "HidePlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									bI.setHidePlayersEnabled(v)
								end,
							})
							bJ(bU, "Disable3DRendering", {
								Text = "Disable 3D Rendering (AFK)",
								Default = _F,
								Callback = function(v)
									bI.setDisable3DRendering(v)
								end,
							})
							bJ(bU, "HideScreenAFK", {
								Text = "Hide Screen (AFK)",
								Description = "Covers your screen with the AFK banner while away",
								Default = _F,
								Callback = function(v)
									bI.setHideScreenAFK(v)
								end,
							})
							bJ(bU, "FPSCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(v)
									bI.applyFPSCap(v, a0.FPSCap)
								end,
							})
							bK(bU, "FPSCap", {
								Text = "FPS Cap",
								Default = 60,
								Min = 15,
								Max = 240,
								Decimals = 0,
								Callback = function(v)
									bI.applyFPSCap(a0.FPSCapEnabled, v)
								end,
							})
						end
						if bP and type(bP.AddGroupbox) == "function" then
							local bS = bP:AddGroupbox("Style & Advanced ESP", "brush")
							bJ(bS, "ESPGlow", {
								Text = "Box Glow",
								Description = "Add a glow around the boxes",
								Default = _T,
								Callback = function(v)
									a0.ESPGlow = v
								end,
							})
							bJ(bS, "ESPTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(v)
									a0.ESPTracers = v
								end,
							})
							bL(bS, "EspFont", {
								Text = "ESP Font",
								Description = "The font ESP text is written in",
								Values = {
									"JetBrains Mono",
									"Code",
									"RobotoMono",
									"GothamBold",
									"Gotham",
									"Ubuntu",
									"Arial",
									"SourceSansBold",
								},
								Default = "JetBrains Mono",
								Callback = function(v)
									bI.setSlimetimeFont(v)
								end,
							})
							bL(bS, "BoxType", {
								Text = "Box Type",
								Description = "Choose box rendering style",
								Values = { "2D", "Corner" },
								Default = "2D",
								Callback = function(v)
									a0.BoxType = _ts(v or "2D")
								end,
							})
							bK(bS, "GlowT1", {
								Text = "Glow Top Trans",
								Description = "How see-through the glow's top is",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									a0.GlowT1 = _tn(v) or 0.75
								end,
							})
							bK(bS, "GlowT2", {
								Text = "Glow Bot Trans",
								Description = "How see-through the glow's bottom is",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									a0.GlowT2 = _tn(v) or 0.75
								end,
							})
							bN(bS, "BoxTopColor", {
								Text = "Box Top",
								Default = a0.BoxTopColor,
								Callback = function(c)
									a0.BoxTopColor = c
								end,
							})
							bN(bS, "BoxBotColor", {
								Text = "Box Bottom",
								Default = a0.BoxBotColor,
								Callback = function(c)
									a0.BoxBotColor = c
								end,
							})
							bK(bS, "EspTextSize", {
								Text = "ESP Text Size",
								Default = 13,
								Min = 10,
								Max = 22,
								Decimals = 0,
								Callback = function(v)
									a0.EspTextSize = _tn(v) or 13
								end,
							})
							bJ(bS, "StreamProofESP", {
								Text = "Stream-Proof ESP (Drawing Only)",
								Description = "Hides Roblox BillboardGui/Highlight overlays and uses Drawing API",
								Default = _F,
								Callback = function(v)
									a0.StreamProofESP = v
								end,
							})
						end
						if bQ and type(bQ.AddGroupbox) == "function" then
							local bS = bQ:AddGroupbox("Character Extras", "user")
							bJ(bS, "FreezeChar", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									a0.FreezeChar = v
								end,
							})
							bJ(bS, "SitChar", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(v)
									a0.SitChar = v
								end,
							})
							bJ(bS, "SpinChar", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									a0.SpinChar = v
								end,
							})
							bK(bS, "SpinSpeed", {
								Text = "Spin Speed",
								Default = 24,
								Min = 2,
								Max = 80,
								Decimals = 0,
								Callback = function(v)
									a0.SpinSpeed = _tn(v) or 24
								end,
							})
							bJ(bS, "InvisibleChar", {
								Text = "Client Invisible",
								Default = _F,
								Callback = function(v)
									bI.applyInvisibleCharacter(v)
								end,
							})
							bJ(bS, "BigHead", {
								Text = "Big Head",
								Default = _F,
								Callback = function(v)
									bI.applyBigHead(v)
								end,
							})
							bK(bS, "CharScale", {
								Text = "Avatar Scale",
								Default = 1.0,
								Min = 0.3,
								Max = 3.0,
								Decimals = 2,
								Callback = function(v)
									bI.applyCharScale(v)
								end,
							})
							bS:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Rejoins this server and puts you back where you stood",
								Callback = function()
									bI.rejoinSameSpot()
								end,
							})
						end
						if bR and type(bR.AddGroupbox) == "function" then
							local bS = bR:AddGroupbox("Watchdogs & Keep-Alive", "alert-triangle")
							bJ(bS, "StaffAutoHop", {
								Text = "Auto-Hop on Staff",
								Description = "Automatically hops servers when staff join",
								Default = _F,
								Callback = function(v)
									a0.StaffAutoHop = v
								end,
							})
							bJ(bS, "StaffAutoLeave", {
								Text = "Auto-Leave on Staff",
								Description = "Disconnects immediately if staff are detected",
								Default = _F,
								Callback = function(v)
									a0.StaffAutoLeave = v
								end,
							})
							bJ(bS, "ProximityAlert", {
								Text = "Player Proximity Alert",
								Description = "Notifies when players come within range",
								Default = _F,
								Callback = function(v)
									a0.ProximityAlert = v
								end,
							})
							bJ(bS, "CombatProximityAlert", {
								Text = "Combat Proximity Alert",
								Description = "Only alerts when a nearby player is attacking",
								Default = _F,
								Callback = function(v)
									a0.CombatProximityAlert = v
								end,
							})
							bK(bS, "ProximityDist", {
								Text = "Proximity Range (studs)",
								Default = 45,
								Min = 10,
								Max = 250,
								Decimals = 0,
								Callback = function(v)
									a0.ProximityDist = _tn(v) or 45
								end,
							})
							bJ(bS, "IdleKeepAlive", {
								Text = "Idle Keep-Alive",
								Description = "Prevents 20-minute AFK disconnects using VirtualUser pulses",
								Default = _F,
								Callback = function(v)
									bI.setIdleKeepAliveEnabled(v)
								end,
							})
							bK(bS, "IdleInterval", {
								Text = "Keep-Alive Interval (s)",
								Default = 240,
								Min = 30,
								Max = 900,
								Decimals = 0,
								Callback = function(v)
									a0.IdleInterval = _tn(v) or 240
								end,
							})
							bJ(bS, "AutoRejoinDisconnect", {
								Text = "Auto Rejoin On Disconnect",
								Default = _F,
								Callback = function(v)
									bI.setAutoRejoinDisconnect(v)
								end,
							})
							bS:AddButton({
								Text = "Suppress Error Log Hooks",
								Callback = function()
									bI.disableErrorConnections()
									bx("Protection", "Disabled ScriptContext.Error log listeners", 3, "Info")
								end,
							})
							local bT = bR:AddGroupbox("Server Browser & Hop Timer", "list")
							M4.Labels.ServerInfo = bT:AddLabel("Asura | Players: -- | Ping: -- ms")
							bL(bT, "ServerBrowserOrder", {
								Text = "Browser Order",
								Values = { "Smallest", "Fullest" },
								Default = "Smallest",
								Callback = function(v)
									a0.ServerBrowserOrder = _ts(v or "Smallest")
								end,
							})
							bK(bT, "ServerMinPlayers", {
								Text = "Min Players",
								Default = 0,
								Min = 0,
								Max = 50,
								Decimals = 0,
								Callback = function(v)
									a0.ServerMinPlayers = _tn(v) or 0
								end,
							})
							bK(bT, "ServerMaxPlayers", {
								Text = "Max Players",
								Default = 100,
								Min = 1,
								Max = 100,
								Decimals = 0,
								Callback = function(v)
									a0.ServerMaxPlayers = _tn(v) or 100
								end,
							})
							bL(bT, "ServerPick", {
								Text = "Servers",
								Description = "Other servers of this game",
								Values = { "Press Refresh" },
								Default = "Press Refresh",
								Callback = function(v)
									M4.SelectedServerLabel = v
								end,
							})
							bT:AddButton({
								Text = "Refresh Servers",
								Description = "Lists the servers with room",
								Callback = function()
									_tks(function()
										local bU = bI.getPublicServerDropdownValues(a0.ServerBrowserOrder)
										if
											aX
											and aX.Options
											and aX.Options.ServerPick
											and aX.Options.ServerPick.SetValues
										then
											aX.Options.ServerPick:SetValues(bU)
										end
										bx("Server Browser", _sf("%d servers found", #M4.PublicServers), 3, "Info")
									end)
								end,
							})
							bT:AddButton({
								Text = "Join Selected Server",
								Description = "Joins the one you picked",
								Callback = function()
									local bU = M4.ServerLabelMap[M4.SelectedServerLabel]
									if not bU then
										bx("Server Browser", "Pick a server first", 2, "Warning")
										return
									end
									if bc and bo then
										local ok = _pc(bc.TeleportToPlaceInstance, bc, game.PlaceId, bU, bo)
										if not ok then
											bx("Server Browser", "That server's gone", 3, "Error")
										end
									end
								end,
							})
							bL(bT, "RecentServersList", {
								Text = "Recent Servers",
								Description = "Servers of this game you were in",
								Values = bI.getRecentServerDropdownValues(),
								Default = "",
								Callback = function(v)
									M4.SelectedRecentLabel = v
								end,
							})
							bT:AddButton({
								Text = "Join Recent Server",
								Description = "Hops back to the one you picked",
								Callback = function()
									local bU = M4.RecentLabelMap[M4.SelectedRecentLabel]
									if not bU or not bU.id then
										bx("Recent Servers", "Pick a server first", 2, "Warning")
										return
									end
									if bc and bo then
										local ok = _pc(
											bc.TeleportToPlaceInstance,
											bc,
											_tn(bU.placeId) or game.PlaceId,
											bU.id,
											bo
										)
										if not ok then
											bx("Recent Servers", "That server's gone", 3, "Error")
										end
									end
								end,
							})
							bT:AddButton({
								Text = "Copy Server Link",
								Description = "A link straight into this server",
								Callback = function()
									bI.copyServerLink()
								end,
							})
							bT:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									bI.copyJobId()
								end,
							})
							bT:AddDivider()
							bJ(bT, "HopTimer", {
								Text = "Server Hop Timer",
								Description = "Hops servers when the time's up",
								Default = _F,
								Callback = function(v)
									bI.setHopTimerEnabled(v, a0.HopTimerMinutes)
								end,
							})
							bK(bT, "HopTimerMinutes", {
								Text = "Hop Timer (min)",
								Description = "How long before it hops",
								Default = 30,
								Min = 1,
								Max = 180,
								Decimals = 0,
								Callback = function(v)
									a0.HopTimerMinutes = _tn(v) or 30
									if a0.HopTimer then
										bI.setHopTimerEnabled(_T, a0.HopTimerMinutes)
									end
								end,
							})
							M4.Labels.HopTimer = bT:AddLabel("Timer is off")
							local bU = bR:AddGroupbox("Discord Webhooks", "bell")
							bM(bU, "WebhookURL", {
								Text = "Webhook URL",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(v)
									a0.WebhookURL = _ts(v or "")
								end,
							})
							bJ(bU, "WebhookStaffAlert", {
								Text = "Webhook on Staff Join",
								Default = _F,
								Callback = function(v)
									a0.WebhookStaffAlert = v
								end,
							})
							bJ(bU, "WebhookProximity", {
								Text = "Webhook on Proximity Alert",
								Default = _F,
								Callback = function(v)
									a0.WebhookProximity = v
								end,
							})
							bJ(bU, "WebhookServerHop", {
								Text = "Webhook on Server Hop",
								Default = _F,
								Callback = function(v)
									a0.WebhookServerHop = v
								end,
							})
							bJ(bU, "WebhookDeath", {
								Text = "Webhook on Death",
								Default = _F,
								Callback = function(v)
									a0.WebhookDeath = v
								end,
							})
							bU:AddButton({
								Text = "Test Webhook",
								Callback = function()
									if not bI.getValidWebhookURL() then
										bx("Webhook", "Set a valid Webhook URL first", 3, "Warning")
										return
									end
									bI.sendEventWebhook(
										"Test",
										"Katalyst — Asura",
										"Webhook test succeeded!",
										5763719
									)
									bx("Webhook", "Test payload queued", 3, "Success")
								end,
							})
						end
						if
							aX
							and aX.Options
							and aX.Options.PlayerESPColor
							and type(aX.Options.PlayerESPColor.OnChanged) == "function"
						then
							_pc(function()
								aX.Options.PlayerESPColor:OnChanged(function(c)
									bI.setSlimetimePlayerColor(c)
								end)
							end)
						end
						bG("Mod04_Render", function(dt)
							bI._renderSlimetimePlayerESP()
							bI._renderWorldDrawingLabels()
							bI._stepCameraRender(dt)
						end)
						bF("Mod04_Step", function(dt)
							local bS = _tn(dt) or 0.016
							bI._stepLightingGuards()
							bI._stepCharacterMods(bS)
							bI._stepDeathWebhookWatcher()
							M4.StepAcc.WorldEsp += bS
							if M4.StepAcc.WorldEsp >= 0.45 then
								M4.StepAcc.WorldEsp = 0
								bI.refreshLeaderboardCache()
								bI._stepWorldESP()
								bI._stepHidePlayers()
								bI.syncChatSpyState()
							end
							M4.StepAcc.Staff += bS
							if M4.StepAcc.Staff >= 5.0 then
								M4.StepAcc.Staff = 0
								if bv("AsuraStaffAlert", a0.StaffAlert) then
									bI.scanStaffWatchdog(_F)
								end
							end
							M4.StepAcc.Proximity += bS
							if M4.StepAcc.Proximity >= 0.5 then
								M4.StepAcc.Proximity = 0
								bI._stepProximityWatchdog()
							end
							M4.StepAcc.Perf += bS
							if M4.StepAcc.Perf >= 1.0 then
								M4.StepAcc.Perf = 0
								bI._stepPerfLabel()
							end
							M4.StepAcc.Status += bS
							if M4.StepAcc.Status >= 2.0 then
								M4.StepAcc.Status = 0
								bI._stepServerStatusLabel()
							end
							M4.StepAcc.Idle += bS
							if M4.StepAcc.Idle >= 5.0 then
								M4.StepAcc.Idle = 0
								bI._stepIdleAndAfkTp()
							end
						end)
						local bS = aZ.ESPCfgSub or aZ.VisualsTab
						if
							bS
							and aX
							and aX.Options
							and aX.Options.AsuraLocalEspGroup == nil
							and (not aX.Toggles or aX.Toggles.AsuraLocalEspGroup == nil)
							and type(bS.AddGroupbox) == "function"
						then
							local bT = bS:AddGroupbox("Local Player ESP", "user")
							if bT and type(bT.AddToggle) == "function" then
								bT:AddToggle("AsuraLocalEspGroup", {
									Text = "Target ESP",
									Default = _F,
									Callback = function(v)
										a0.TargetESP = v == _T
									end,
								})
								bT:AddSlider("AsuraChamsFillTransExt", {
									Text = "Chams Fill Trans",
									Default = 0.5,
									Min = 0,
									Max = 1,
									Rounding = 2,
									Callback = function(v)
										a0.ChamsFillTrans = _tn(v) or 0.5
									end,
								})
							end
						end
						local bT = aZ.SafetyTab
						if
							bT
							and aX
							and aX.Options
							and aX.Options.AsuraWelcomeExt == nil
							and (not aX.Toggles or aX.Toggles.AsuraWelcomeExt == nil)
							and type(bT.AddGroupbox) == "function"
						then
							local bU = bT:AddGroupbox("Welcome", "home")
							if bU and type(bU.AddLabel) == "function" then
								bU:AddLabel("AsuraWelcomeExt", { Text = "Made by Zero" })
								bU:AddInput("AsuraAIServiceExt", { Text = "AI Service", Default = "Pollinations" })
								bU:AddInput("AsuraCustomUrlExt", { Text = "Custom URL", Default = "" })
								bU:AddInput("AsuraApiKeyExt", { Text = "API Key", Default = "" })
								bU:AddToggle("AsuraShowAssistantExt", {
									Text = "Show Assistant",
									Default = _F,
									Callback = function(v)
										a0.ShowAssistant = v == _T
									end,
								})
								bU:AddButton({
									Text = "Open / Close Chat",
									Func = function()
										a0.ChatOpen = not a0.ChatOpen
									end,
								})
								bU:AddButton({
									Text = "Clear Chat",
									Func = function()
										if aX and aX.Notify then
											aX:Notify("Assistant", "Cleared local chat.", 2)
										end
									end,
								})
								bU:AddInput("AsuraSuggestionsExt", { Text = "Suggestions", Default = "" })
								bU:AddInput("AsuraWriteSuggestionExt", { Text = "Write a Suggestion", Default = "" })
								bU:AddButton({
									Text = "Bug Reports",
									Func = function()
										if aX and aX.Notify then
											aX:Notify("Feedback", "Bug report queued locally.", 2.5)
										end
									end,
								})
								bU:AddButton({
									Text = "Copy Discord",
									Func = function()
										local fn = a4("setclipboard")
										if type(fn) == "function" then
											_pc(fn, "github.com/everylunchroo/katalyst-archive")
										end
									end,
								})
								bU:AddButton({
									Text = "Remove Feature",
									Func = function()
										if aX and aX.Notify then
											aX:Notify("Features", "Removed custom feature entry.", 2)
										end
									end,
								})
								bU:AddButton({
									Text = "Remove One",
									Func = function()
										if aX and aX.Notify then
											aX:Notify("Favorites", "Removed selected item.", 2)
										end
									end,
								})
							end
						end
						bH(function()
							bI.setHopTimerEnabled(_F)
							bI.setFreecamEnabled(_F)
							bI.setHidePlayersEnabled(_F)
							bI.setDisable3DRendering(_F)
							bI.setHideScreenAFK(_F)
							bI.applyFPSCap(_F)
							bI.applyGraphicsOptimizer(_F)
							bI.applyNoFog(_F)
							bI.applyFullBright(_F)
							bI.setForceTimeEnabled(_F)
							bI.setFOVEnabled(_F)
							bI.setInfZoomEnabled(_F)
							bI.applyInvisibleCharacter(_F)
							bI.applyBigHead(_F)
							bI.applyCharScale(1.0)
							a0.FreezeChar = _F
							a0.SitChar = _F
							a0.SpinChar = _F
							local bU = bB(bo)
							if bU and bU.Anchored then
								bU.Anchored = _F
							end
							bI.setIdleKeepAliveEnabled(_F)
							bI.setAutoRejoinDisconnect(_F)
							bI.clearChatSpyWindow()
							bI.clearAllEspOverlays()
							bu("Mod04_IdleKeepAlive")
							bu("Mod04_AutoRejoin")
							bu("Mod04_DeathWatch")
							bu("Mod04_PlrRemoving")
						end)
					end
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
		do
			local aV = (function()
				return function(aW)
					local aX = aW.Library
					local aY = aW.Window
					local S = aW.S
					local aZ = aW.safeCall
					local a0 = aW.CLEAN_SLUG
					local a1 = aW.RunService
						or (aW.Services and aW.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local a2 = {}
					if a1 then
						_tin(
							a2,
							a1.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a3 in _ip(S.StepHooks or {}) do
									if type(a3) == "function" then
										aZ("StepHook_" .. _ts(i), a3, dt)
									elseif type(a3) == "table" and type(a3.fn) == "function" then
										aZ(a3.name or ("StepHook_" .. _ts(i)), a3.fn, dt)
									end
								end
							end)
						)
						_tin(
							a2,
							a1.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a3 in _ip(S.RenderHooks or {}) do
									if type(a3) == "function" then
										aZ("RenderHook_" .. _ts(i), a3, dt)
									elseif type(a3) == "table" and type(a3.fn) == "function" then
										aZ(a3.name or ("RenderHook_" .. _ts(i)), a3.fn, dt)
									end
								end
							end)
						)
					end
					aX:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(a2) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(a2)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aX:CreateSettingsTab(aY)
					aX:TryAutoload("KatalystHub_" .. a0)
				end
			end)()
			if type(aV) == "function" then
				aV(aU)
			end
		end
	end
end
