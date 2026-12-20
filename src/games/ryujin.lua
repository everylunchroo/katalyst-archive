return function()
	return function(CTX)
		local e = game:GetService("Players")
		local g = game:GetService("ReplicatedStorage")
		local j = game:GetService("RunService")
		local o = game:GetService("UserInputService")
		local q = game:GetService("TweenService")
		local u = game:GetService("Lighting")
		local A = game:GetService("TeleportService")
		local B = game:GetService("HttpService")
		local C = game:GetService("VirtualUser")
		local D = game:GetService("VirtualInputManager")
		local E = game:GetService("GuiService")
		local F = e.LocalPlayer
		local G = CTX.ZeroUI()
		local H = "Ryujin"
		local I = {
			"BenchPress",
			"Squat",
			"Pullup",
			"Treadmill",
			"One Hand Pushups",
			"Handstand Pushup",
			"Jumping Jacks",
			"Jumping Rope",
			"Weight Twists",
		}
		local J = { "Saitama", "Makima", "Nurse" }
		local K = { "Gym", "Hospital", "Job Board", "Bank", "Shop", "Boxing Club", "Dojo" }
		local L = { "Bus Stop 1", "Bus Stop 2", "Bus Stop 3", "Gym Stop", "Hospital Stop" }
		local M = { "Moderator", "Admin", "Developer", "Owner", "Staff", "Trial" }
		local N = {
			AutoTraining = _F,
			TrainType = "BenchPress",
			AutoPattern = _F,
			CircleReactTime = 0.25,
			UseCustomDelay = _F,
			CustomDelay = 0.2,
			PingAdjust = _T,
			AutoRoadwork = _F,
			RoadworkKind = "Long",
			AutoBag = _F,
			AutoBuyGloves = _F,
			MinStamina = 20,
			AutoSleep = _F,
			SleepAtFatigue = 85,
			AutoEat = _F,
			EatAtHunger = 30,
			EatTarget = 85,
			AutoEquipWeights = _F,
			NoWeightSlowdown = _F,
			AutoJob = _F,
			JobType = "Job Board",
			JobReroll = _F,
			RejoinNoPatients = _F,
			JobTweenSpeed = 120,
			AutoDeposit = _F,
			DepositAbove = 2500,
			AutoWithdraw = _F,
			WithdrawBelow = 500,
			WithdrawAmount = 1000,
			AutoCounter = _F,
			ParryChance = 85,
			AltEvade = _F,
			DashFirst = _F,
			TweenSpeed = 120,
			UndermapTween = _F,
			UndermapDepth = 18,
			SelectedBuilding = "Gym",
			SelectedBusStop = "Bus Stop 1",
			SelectedNPC = "Saitama",
			SavedPosition = nil,
			ActiveTween = nil,
			LiveStats = _F,
			StartTime = os.clock(),
			StartPower = nil,
			WebhookURL = "",
			WebhookDelay = 120,
			AutoWebhook = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 225, 255),
			ShowLocalESP = _F,
			ESPTargetPlayer = "",
			ESPTargetOnly = _F,
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			ESPBoxes = _T,
			ESPChams = _F,
			ESPShowName = _T,
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPShowWeapon = _T,
			ESPShowClan = _T,
			ESPShowStyle = _T,
			ESPShowBounty = _T,
			ESPShowPower = _T,
			ESPShowPotential = _T,
			ESPShowStam = _T,
			ESPDist = 5000,
			FullBright = _F,
			NoFog = _F,
			OrigLighting = nil,
			WalkSpeedEnforce = _F,
			WalkSpeed = 32,
			OrigWalkSpeed = nil,
			FlyEnabled = _F,
			FlySpeed = 65,
			InfiniteJump = _F,
			Noclip = _F,
			OrigCollide = {},
			KickOnStaff = _F,
			KickWhenNearby = _F,
			NearbyRange = 120,
			AntiAfk = _F,
			AutoRejoin = _F,
			AntiKick = _F,
			HookInstalled = _F,
			HopMode = "Random",
		}
		local O = {}
		local P = {}
		local Q = {}
		local R = nil
		local T = nil
		local U = 0
		local function V(W, fn, ...)
			local ok, X = _pc(fn, ...)
			if not ok and not P[W] then
				P[W] = _T
				warn("[KatalystHub:" .. H .. "] " .. _ts(W) .. ": " .. _ts(X))
			end
			return ok, X
		end
		local function W(X)
			local Y = O[X]
			if Y then
				if _tf(Y) == "RBXScriptConnection" or (type(Y) == "table" and type(Y.Disconnect) == "function") then
					_pc(function()
						Y:Disconnect()
					end)
				end
				O[X] = nil
			end
		end
		local function X(Y, Z, fn)
			W(Y)
			N[Y] = _T
			_tks(function()
				while N[Y] and not G.Unloaded do
					V("Loop:" .. Y, fn)
					_tkw(Z)
				end
			end)
		end
		local function Y(Z)
			local p = Z or F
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
			local ad = g:FindFirstChild(ac, _T)
			if ad and (ad:IsA("RemoteEvent") or ad:IsA("RemoteFunction")) then
				return ad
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
			if N.ActiveTween then
				_pc(function()
					N.ActiveTween:Cancel()
				end)
				N.ActiveTween = nil
			end
		end
		local function af(ag, ah)
			local ai = Z(F)
			if not ai or not ag then
				return _F
			end
			ae()
			local aj = (ag.Position - ai.Position).Magnitude
			if aj <= 10 then
				ai.CFrame = ag
				return _T
			end
			local ak = _mx(_tn(ah) or N.TweenSpeed, 20)
			if N.UndermapTween and aj > 25 then
				local al = _cf(ai.Position.X, ai.Position.Y - N.UndermapDepth, ai.Position.Z)
				local am = _cf(ag.Position.X, ag.Position.Y - N.UndermapDepth, ag.Position.Z)
				ai.CFrame = al
				local an = _mc((am.Position - al.Position).Magnitude / ak, 0.05, 10)
				local tw = q:Create(ai, _tw(an, Enum.EasingStyle.Linear), { CFrame = am })
				N.ActiveTween = tw
				tw:Play()
				tw.Completed:Wait()
				N.ActiveTween = nil
				if not G.Unloaded then
					ai.CFrame = ag
				end
				return not G.Unloaded
			end
			local al = _mc(aj / ak, 0.05, 10)
			local tw = q:Create(ai, _tw(al, Enum.EasingStyle.Linear), { CFrame = ag })
			N.ActiveTween = tw
			tw:Play()
			tw.Completed:Wait()
			N.ActiveTween = nil
			return not G.Unloaded
		end
		local function ag(ah)
			if not ah then
				return _F
			end
			local ai = ah:IsA("ProximityPrompt") and ah or ah:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if ai and type(fireproximityprompt) == "function" then
				_pc(fireproximityprompt, ai)
				return _T
			end
			local cd = ah:IsA("ClickDetector") and ah or ah:FindFirstChildWhichIsA("ClickDetector", _T)
			if cd and type(fireclickdetector) == "function" then
				_pc(fireclickdetector, cd)
				return _T
			end
			return _F
		end
		local function ah(ai, aj)
			local ak = Y(F)
			for _, al in _ip(ai) do
				if F then
					local am = F:GetAttribute(al)
					if am ~= nil then
						return am
					end
				end
				if ak then
					local am = ak:GetAttribute(al)
					if am ~= nil then
						return am
					end
				end
				if F then
					for _, am in _ip({ "leaderstats", "Data", "Stats", "Values" }) do
						local an = F:FindFirstChild(am)
						local ao = an and an:FindFirstChild(al, _T)
						if ao and ao:IsA("ValueBase") then
							return ao.Value
						end
					end
				end
			end
			return aj
		end
		local function ai()
			local aj = workspace:FindFirstChild("Interactables")
			if aj then
				return aj:FindFirstChild("Trainings")
			end
			return workspace:FindFirstChild("Trainings")
		end
		local function aj(ak, al)
			local am = Z(F)
			if not am or not ak then
				return nil
			end
			local an, ao = nil, math.huge
			for _, ap in _ip(ak:GetDescendants()) do
				if ap:IsA("Model") or ap:IsA("BasePart") then
					local aq = ap.Name:lower()
					local ar = _F
					for _, kw in _ip(al) do
						if aq:find(kw:lower(), 1, _T) then
							ar = _T
							break
						end
					end
					if ar then
						local cf = ad(ap)
						if cf then
							local d = (cf.Position - am.Position).Magnitude
							if d < ao then
								ao = d
								an = ap
							end
						end
					end
				end
			end
			return an
		end
		local function ak(al, am)
			local an = {}
			local ao = {}
			for _, ap in _ip(al) do
				local f = workspace:FindFirstChild(ap, _T)
				if f then
					for _, c in _ip(f:GetChildren()) do
						if not ao[c.Name] then
							ao[c.Name] = _T
							_tin(an, c.Name)
						end
					end
				end
			end
			for _, d in _ip(am) do
				if not ao[d] then
					ao[d] = _T
					_tin(an, d)
				end
			end
			return an
		end
		local function al()
			local am = {}
			for _, p in _ip(e:GetPlayers()) do
				if p ~= F then
					_tin(am, p.Name)
				end
			end
			table.sort(am)
			return am
		end
		local function am(an)
			if not F then
				return nil
			end
			local ao = Y(F)
			local ap = aa(F)
			local bp = F:FindFirstChild("Backpack")
			if not ao or not ap then
				return nil
			end
			for _, aq in _ip({ ao, bp }) do
				if aq then
					for _, ar in _ip(aq:GetChildren()) do
						if ar:IsA("Tool") then
							local as = ar.Name:lower()
							for _, kw in _ip(an) do
								if as:find(kw:lower(), 1, _T) then
									if ar.Parent ~= ao then
										ap:EquipTool(ar)
									end
									return ar
								end
							end
						end
					end
				end
			end
			return nil
		end
		local function an()
			local ao = _tn(ah({ "Fatigue", "fatigue" }, 0)) or 0
			if N.AutoSleep and ao >= N.SleepAtFatigue then
				local ap = aj(workspace, { "Bed", "Sleep" })
				if ap then
					local cf = ad(ap)
					if cf then
						af(cf * _cf(0, 2, 2))
						ag(ap)
						_tkw(2.5)
						return _T
					end
				end
			end
			local ap = _tn(ah({ "Hunger", "hunger" }, 100)) or 100
			if N.AutoEat and ap <= N.EatAtHunger then
				local aq = am({ "Burger", "Ramen", "Onigiri", "Drink", "Water", "Food", "Meat", "Shake" })
				if aq then
					_pc(function()
						aq:Activate()
					end)
					_tkw(0.5)
					return _T
				end
			end
			return _F
		end
		local function ao()
			if not F then
				return
			end
			local bp = F:FindFirstChild("Backpack")
			local ap = Y(F)
			local aq = aa(F)
			if not bp or not ap or not aq then
				return
			end
			for _, kw in _ip({ "Vest", "LegWeights", "Leg Weights", "BreathingMask", "Breathing Mask" }) do
				local ar, as = nil, -1
				for _, at in _ip({ ap, bp }) do
					for _, au in _ip(at:GetChildren()) do
						if au:IsA("Tool") and au.Name:lower():find(kw:lower(), 1, _T) then
							local w = _tn(au:GetAttribute("Weight") or au.Name:match("%d+")) or 0
							if w > as then
								as = w
								ar = au
							end
						end
					end
				end
				if ar and ar.Parent == bp then
					aq:EquipTool(ar)
					_pc(function()
						ar:Activate()
					end)
					_tkw(0.15)
				end
			end
		end
		local function ap()
			if an() then
				return
			end
			local aq = _tn(ah({ "Stamina", "stamina" }, 100)) or 100
			local ar = _tn(ah({ "MaxStamina" }, 100)) or 100
			local as = ar > 0 and (aq / ar) * 100 or aq
			if as < N.MinStamina then
				return
			end
			local at = am({ N.TrainType })
			if at then
				_pc(function()
					at:Activate()
				end)
				return
			end
			local au = ai() or workspace
			local av = aj(au, { N.TrainType })
			if av then
				local cf = ad(av)
				if cf then
					af(cf * _cf(0, 2, 2))
					ag(av)
				end
			end
		end
		local function aq()
			if an() then
				return
			end
			local ar = aj(workspace, { "Saitama" })
			if ar then
				local cf = ad(ar)
				if cf then
					af(cf * _cf(0, 2, 3))
					ag(ar)
				end
			end
			ac("Roadwork", N.RoadworkKind)
			local cp = aj(workspace, { "Roadwork", "DisplayRoadworkerPoint" })
			if cp then
				local cf = ad(cp)
				if cf then
					af(cf + _vn(0, 3, 0))
				end
			end
		end
		local function ar()
			if an() then
				return
			end
			local as = am({ "Boxing", "Gloves" })
			if not as and N.AutoBuyGloves then
				ac("BuyItem", "Boxing Gloves")
				_tkw(0.25)
				as = am({ "Boxing", "Gloves" })
			end
			local at = aj(workspace, { "PunchingBag", "Punching Bag", "HeavyBag" })
			if at then
				local cf = ad(at)
				if cf then
					af(cf * _cf(0, 0, 3))
				end
			end
			if as then
				_pc(function()
					as:Activate()
				end)
			end
			ac("Combat", "M1")
		end
		local function as()
			if N.JobType == "Makima" then
				local at = _tn(ah({ "EmployeeLevel" }, 0)) or 0
				if at < 10 then
					G:Notify({
						Title = "Auto Job",
						Description = "Makima requires Employee Lv10 (switching to Job Board)",
						Time = 3,
					})
					N.JobType = "Job Board"
				else
					local au = aj(workspace, { "Makima" })
					local av = aj(workspace, { "Patient" })
					if N.RejoinNoPatients and not av then
						A:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
						return
					end
					local aw = av or au
					if aw then
						local cf = ad(aw)
						if cf then
							af(cf * _cf(0, 2, 2), N.JobTweenSpeed)
							ag(aw)
						end
					end
					return
				end
			end
			local at = aj(workspace, { "JobBoard", "Job Board", "JobBoards" })
			if at then
				local cf = ad(at)
				if cf then
					af(cf * _cf(0, 2, 2), N.JobTweenSpeed)
					ag(at)
				end
			end
			if N.JobReroll then
				ac("RerollJob")
			end
		end
		local function at()
			local au = _tn(ah({ "Cash", "cash", "Wallet" }, 0)) or 0
			if N.AutoDeposit and au > N.DepositAbove then
				local av = au - N.DepositAbove
				if av > 0 then
					ac("Bank", "deposit", av)
					ac("Deposit", av)
				end
			end
			if N.AutoWithdraw and au < N.WithdrawBelow and N.WithdrawAmount > 0 then
				local av = aj(workspace, { "ATM" })
				if av then
					local cf = ad(av)
					if cf then
						af(cf * _cf(0, 2, 2))
						ag(av)
					end
				end
				ac("Bank", "withdraw", N.WithdrawAmount)
				ac("Withdraw", N.WithdrawAmount)
			end
		end
		local function au()
			local pg = F and F:FindFirstChild("PlayerGui")
			if not pg then
				return
			end
			for _, av in _ip(pg:GetDescendants()) do
				if av:IsA("GuiButton") and av.Visible then
					local n = av.Name:lower()
					if n:find("circle", 1, _T) or n:find("prompt", 1, _T) or n:find("pattern", 1, _T) then
						local aw = N.UseCustomDelay and N.CustomDelay or N.CircleReactTime
						if N.PingAdjust and F then
							local ax = F:GetNetworkPing()
							aw = _mx(aw - ax, 0.03)
						end
						_tkw(aw)
						if type(firesignal) == "function" then
							_pc(firesignal, av.MouseButton1Click)
						end
						if D and type(D.SendKeyEvent) == "function" and #av.Text == 1 then
							local kc = Enum.KeyCode[av.Text:upper()]
							if kc then
								_pc(function()
									D:SendKeyEvent(_T, kc, _F, game)
									_tkw(0.03)
									D:SendKeyEvent(_F, kc, _F, game)
								end)
							end
						end
					end
				end
			end
		end
		local function av()
			local tp = _tn(ah({ "TotalPower", "total_power" }, 0)) or 0
			if N.StartPower == nil and tp > 0 then
				N.StartPower = tp
			end
			local aw = N.StartPower and _mx(tp - N.StartPower, 0) or 0
			local ax = _mx((os.clock() - N.StartTime) / 3600, 1 / 3600)
			local ay = aw / ax
			local az = _tn(ah({ "Cash", "cash", "Wallet" }, 0)) or 0
			local aA = _tn(ah({ "Bank", "bank" }, 0)) or 0
			local aB = _tn(ah({ "Hunger", "hunger" }, 100)) or 100
			local aC = _tn(ah({ "Fatigue", "fatigue" }, 0)) or 0
			local mm = ah({ "MuscleMemory", "muscle_mem" }, "--")
			local aD = ah({ "XPBoost", "xp_boost" }, "x1")
			return {
				_sf("Total Power: %.1f", tp),
				_sf("Muscle Memory: %s", _ts(mm)),
				_sf("Wallet: %.0f     Bank: %.0f", az, aA),
				_sf("Hunger: %.0f%%     Fatigue: %.0f%%", aB, aC),
				_sf("XP Boost: %s", _ts(aD)),
				_sf("Session Gained: %.1f     Power/Hour: %.1f", aw, ay),
			}
		end
		local function aw(ax)
			if #N.WebhookURL == 0 or not N.WebhookURL:match("^https?://") then
				if ax then
					G:Notify({ Title = "Webhook", Description = "Paste a valid webhook URL first", Time = 3 })
				end
				return
			end
			local ay = (type(http_request) == "function" and http_request) or (type(request) == "function" and request)
			if not ay then
				if ax then
					G:Notify({ Title = "Webhook", Description = "Executor HTTP request API unavailable", Time = 3 })
				end
				return
			end
			local az = B:JSONEncode({
				embeds = { { title = "Katalyst — Ryujin Status", description = _tcc(av(), "\n"), color = 5814783 } },
			})
			V(
				"Webhook",
				ay,
				{ Url = N.WebhookURL, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = az }
			)
			if ax then
				G:Notify({ Title = "Webhook", Description = "Status sent", Time = 2 })
			end
		end
		local function ax(ay)
			if not ay then
				return _F
			end
			if game.CreatorId and game.CreatorId > 0 and ay.UserId == game.CreatorId then
				return _T
			end
			local az = ay:GetAttribute("Role") or ay:GetAttribute("Rank")
			if az then
				local s = _ts(az):lower()
				for _, kw in _ip(M) do
					if s:find(kw:lower(), 1, _T) then
						return _T
					end
				end
			end
			return _F
		end
		local function ay(az)
			local aA = Q[az]
			if aA then
				if aA.Billboard then
					_pc(function()
						aA.Billboard:Destroy()
					end)
				end
				if aA.Highlight then
					_pc(function()
						aA.Highlight:Destroy()
					end)
				end
				Q[az] = nil
			end
		end
		local function az()
			for aA in _pr(Q) do
				ay(aA)
			end
		end
		local function aA()
			if not N.PlayerESPEnabled then
				az()
				return
			end
			local aB = Z(F)
			local aC, aD = nil, math.huge
			if N.ESPNearestOnly and aB then
				for _, p in _ip(e:GetPlayers()) do
					if p ~= F then
						local r = Z(p)
						if r then
							local d = (r.Position - aB.Position).Magnitude
							if d < aD then
								aD = d
								aC = p
							end
						end
					end
				end
			end
			for _, p in _ip(e:GetPlayers()) do
				local aE = _T
				if p == F and not N.ShowLocalESP then
					aE = _F
				elseif N.ESPTargetOnly and #N.ESPTargetPlayer > 0 and p.Name ~= N.ESPTargetPlayer then
					aE = _F
				elseif N.ESPNearestOnly and p ~= aC then
					aE = _F
				elseif #N.ESPWhitelist > 0 and N.ESPWhitelist:lower():find(p.Name:lower(), 1, _T) then
					aE = _F
				end
				local aF = Y(p)
				local aG = Z(p)
				local aH = aa(p)
				local aI = (aB and aG) and (aG.Position - aB.Position).Magnitude or 0
				if not aE or not aF or not aG or aI > N.ESPDist then
					ay(p)
				else
					local aJ = Q[p]
					if not aJ then
						local bb = _iw("BillboardGui")
						bb.Name = "ZeroRyuESP"
						bb.AlwaysOnTop = _T
						bb.Size = _uo(190, 76)
						bb.StudsOffsetWorldSpace = _vn(0, 3.3, 0)
						local aK = _iw("TextLabel")
						aK.Size = _us(1, 1)
						aK.BackgroundTransparency = 1
						aK.TextStrokeTransparency = 0.35
						aK.Font = Enum.Font.Code
						aK.TextSize = 12
						aK.Parent = bb
						local hl = _iw("Highlight")
						hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						aJ = { Billboard = bb, Label = aK, Highlight = hl }
						Q[p] = aJ
					end
					aJ.Billboard.Adornee = aG
					aJ.Billboard.Parent = aG
					aJ.Label.TextColor3 = N.PlayerESPColor
					local aK = {}
					if N.ESPShowName then
						_tin(aK, p.DisplayName)
					end
					if N.ESPShowHP and aH then
						_tin(aK, _sf("%d/%d HP", _mf(aH.Health), _mf(aH.MaxHealth)))
					end
					if N.ESPShowDist then
						_tin(aK, _sf("[%.0fm]", aI))
					end
					if N.ESPShowWeapon then
						local aL = aF:FindFirstChildOfClass("Tool")
						if aL then
							_tin(aK, aL.Name)
						end
					end
					if N.ESPShowClan then
						local aL = p:GetAttribute("Clan") or aF:GetAttribute("Clan")
						if aL then
							_tin(aK, "Clan: " .. _ts(aL))
						end
					end
					if N.ESPShowStyle then
						local aL = p:GetAttribute("Style") or aF:GetAttribute("Style")
						if aL then
							_tin(aK, "Style: " .. _ts(aL))
						end
					end
					if N.ESPShowBounty then
						local aL = p:GetAttribute("Bounty") or p:GetAttribute("gripBounty")
						if aL then
							_tin(aK, "Bounty: " .. _ts(aL))
						end
					end
					if N.ESPShowPower then
						local tp = p:GetAttribute("TotalPower") or p:GetAttribute("total_power")
						if tp then
							_tin(aK, "Power: " .. _ts(tp))
						end
					end
					if N.ESPShowPotential then
						local aL = p:GetAttribute("Potential")
						if aL then
							_tin(aK, "Potential: " .. _ts(aL))
						end
					end
					if N.ESPShowStam then
						local aL = p:GetAttribute("Stamina") or aF:GetAttribute("Stamina")
						if aL then
							_tin(aK, "Stam: " .. _ts(aL))
						end
					end
					aJ.Label.Text = _tcc(aK, "\n")
					aJ.Highlight.Enabled = N.ESPChams or N.ESPBoxes
					aJ.Highlight.OutlineColor = N.PlayerESPColor
					aJ.Highlight.FillColor = N.PlayerESPColor
					aJ.Highlight.FillTransparency = N.ESPChams and 0.55 or 0.92
					aJ.Highlight.Adornee = aF
					aJ.Highlight.Parent = aF
				end
			end
		end
		local function aB()
			if N.FullBright or N.NoFog then
				if not N.OrigLighting then
					N.OrigLighting = {
						Brightness = u.Brightness,
						ClockTime = u.ClockTime,
						GlobalShadows = u.GlobalShadows,
						FogEnd = u.FogEnd,
						FogStart = u.FogStart,
					}
				end
				if N.FullBright then
					u.Brightness = 2
					u.ClockTime = 14
					u.GlobalShadows = _F
				end
				if N.NoFog then
					u.FogStart = 1e6
					u.FogEnd = 1e6
				end
			elseif N.OrigLighting then
				u.Brightness = N.OrigLighting.Brightness
				u.ClockTime = N.OrigLighting.ClockTime
				u.GlobalShadows = N.OrigLighting.GlobalShadows
				u.FogEnd = N.OrigLighting.FogEnd
				u.FogStart = N.OrigLighting.FogStart
				N.OrigLighting = nil
			end
		end
		local function aC()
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
			local aD = aa(F)
			if aD then
				aD.PlatformStand = _F
			end
		end
		local function aD()
			for aE, aF in _pr(N.OrigCollide) do
				if aE and aE.Parent then
					_pc(function()
						aE.CanCollide = aF
					end)
				end
			end
			N.OrigCollide = {}
		end
		local function aE()
			if N.HookInstalled then
				return
			end
			if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
				return
			end
			N.HookInstalled = _T
			V("InstallHooks", function()
				local aF
				aF = hookmetamethod(game, "__namecall", function(self, ...)
					if N.AntiKick and getnamecallmethod() == "Kick" and self == F then
						return nil
					end
					return aF(self, ...)
				end)
			end)
		end
		local aF = {}
		local aG = G:CreateWindow({
			Title = "KATALYST",
			SubTitle = "RYUJIN",
			ConfigFolder = "KatalystHub_Ryujin",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		aG:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Complete Luau reconstruction for Ryujin",
				"Auto Training, Pattern Minigame React, Roadwork (Long/Short), Punching Bag & Auto Gear",
				"Auto Sleep, Auto Eat, No Weight Slowdown & Auto Counter/Parry",
				"Auto Job (Job Board / Makima), Auto Deposit/Withdraw & Undermap Tween Navigation",
				"Player ESP (Clan, Style, Bounty, Power, Potential, Stamina), Webhook & Safety Suite",
			},
		})
		local aH = aG:AddCategory("Main")
		local aI = aH:AddTab("Training", "dumbbell")
		aF.TrainingTab = aI
		local aJ = aH:AddTab("Jobs & Economy", "wallet")
		aF.EconomyTab = aJ
		local aK = aH:AddTab("Combat", "swords")
		aF.CombatTab = aK
		local aL = aG:AddCategory("World")
		local aM = aL:AddTab("Navigation", "map-pin")
		aF.WorldTab = aM
		local aN = aL:AddTab("Stats & Webhook", "bar-chart-2")
		aF.StatsTab = aN
		local aO = aL:AddTab("Visuals", "eye")
		aF.VisualsTab = aO
		local aP = aO:AddSubTab("ESP Config", "sliders")
		aF.ESPCfgSub = aP
		local aQ = aG:AddCategory("Misc")
		local aR = aQ:AddTab("Player & Server", "shield")
		aF.MiscTab = aR
		do
			local aS = aI:AddGroupbox("Auto Training", "dumbbell")
			aS:AddDropdown("ryu_train_type", {
				Text = "Training Type",
				Description = "Gym stations cost money per rep, inventory tools need to be owned",
				Values = I,
				Default = "BenchPress",
				Callback = function(aT)
					N.TrainType = aT or "BenchPress"
				end,
			})
			aS:AddToggle("ryu_autotrain", {
				Text = "Auto Training",
				Description = "Runs to the selected station and does reps for you",
				Default = _F,
				Callback = function(aT)
					if aT then
						X("AutoTraining", 0.65, ap)
					else
						N.AutoTraining = _F
						W("AutoTraining")
						ae()
					end
				end,
			})
			aS:AddSlider("ryu_train_min_stam", {
				Text = "Min Stamina (%)",
				Description = "Stops training when stamina drops below this",
				Default = 20,
				Min = 5,
				Max = 95,
				Decimals = 0,
				Callback = function(v)
					N.MinStamina = _tn(v) or 20
				end,
			})
			aS:AddToggle("ryu_autopattern", {
				Text = "Auto Pattern Training",
				Default = _F,
				Callback = function(aT)
					if aT then
						X("AutoPattern", 0.12, au)
					else
						N.AutoPattern = _F
						W("AutoPattern")
					end
				end,
			})
			aS:AddSlider("ryu_react", {
				Text = "Circle React Time",
				Description = "Delay before pressing circle prompts, lower = faster but riskier",
				Default = 0.25,
				Min = 0.05,
				Max = 1.5,
				Decimals = 2,
				Callback = function(v)
					N.CircleReactTime = _tn(v) or 0.25
				end,
			})
			aS:AddToggle("ryu_use_custom_delay", {
				Text = "Use Custom Delay",
				Default = _F,
				Callback = function(v)
					N.UseCustomDelay = v
				end,
			})
			aS:AddSlider("ryu_custom_delay", {
				Text = "Custom Delay",
				Default = 0.2,
				Min = 0.05,
				Max = 1.5,
				Decimals = 2,
				Callback = function(v)
					N.CustomDelay = _tn(v) or 0.2
				end,
			})
			aS:AddToggle("ryu_ping_adjust", {
				Text = "Ping Adjust",
				Default = _T,
				Callback = function(v)
					N.PingAdjust = v
				end,
			})
		end
		do
			local aS = aI:AddGroupbox("Roadwork, Bag & Gear", "activity")
			aS:AddDropdown("ryu_rw_kind", {
				Text = "Roadwork Route",
				Description = "Long pays more XP, short is faster per lap",
				Values = { "Long", "Short" },
				Default = "Long",
				Callback = function(v)
					N.RoadworkKind = v or "Long"
				end,
			})
			aS:AddToggle("ryu_autoroadwork", {
				Text = "Auto Roadwork",
				Description = "Talks to Saitama and runs the route automatically",
				Default = _F,
				Callback = function(aT)
					if aT then
						X("AutoRoadwork", 0.8, aq)
					else
						N.AutoRoadwork = _F
						W("AutoRoadwork")
						ae()
					end
				end,
			})
			aS:AddToggle("ryu_autobag", {
				Text = "Auto Punching Bag",
				Description = "Equips gloves, finds the nearest bag, and starts swinging",
				Default = _F,
				Callback = function(aT)
					if aT then
						X("AutoBag", 0.35, ar)
					else
						N.AutoBag = _F
						W("AutoBag")
					end
				end,
			})
			aS:AddToggle("ryu_bag_buy", {
				Text = "Auto Buy Gloves",
				Description = "Buys boxing gloves if you don't own any",
				Default = _F,
				Callback = function(v)
					N.AutoBuyGloves = v
				end,
			})
			aS:AddToggle("ryu_autogear", {
				Text = "Auto Equip Weights",
				Description = "Puts on the heaviest vest, leg weights, and breathing mask you own",
				Default = _F,
				Callback = function(aT)
					if aT then
						X("AutoEquipWeights", 2.5, ao)
					else
						N.AutoEquipWeights = _F
						W("AutoEquipWeights")
					end
				end,
			})
			aS:AddToggle("ryu_noweight", {
				Text = "No Weight Slowdown",
				Description = "Removes the speed penalty from wearing training weights",
				Default = _F,
				Callback = function(v)
					N.NoWeightSlowdown = v
				end,
			})
		end
		do
			local aS = aI:AddGroupbox("Sleep & Food", "bed")
			aS:AddToggle("ryu_autofatigue", {
				Text = "Auto Sleep",
				Description = "Exits workout, finds a bed and sleeps when fatigue is high",
				Default = _F,
				Callback = function(v)
					N.AutoSleep = v
				end,
			})
			aS:AddSlider("ryu_sleep_at", {
				Text = "Sleep At Fatigue (%)",
				Description = "Goes to bed when fatigue reaches this value",
				Default = 85,
				Min = 20,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					N.SleepAtFatigue = _tn(v) or 85
				end,
			})
			aS:AddToggle("ryu_autoeat", {
				Text = "Auto Eat",
				Default = _F,
				Callback = function(v)
					N.AutoEat = v
				end,
			})
			aS:AddSlider("ryu_eat_at", {
				Text = "Eat At Hunger (%)",
				Description = "Starts eating when hunger drops below this",
				Default = 30,
				Min = 5,
				Max = 90,
				Decimals = 0,
				Callback = function(v)
					N.EatAtHunger = _tn(v) or 30
				end,
			})
			aS:AddSlider("ryu_eat_target", {
				Text = "Target Hunger (%)",
				Default = 85,
				Min = 30,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					N.EatTarget = _tn(v) or 85
				end,
			})
		end
		do
			local aS = aJ:AddGroupbox("Jobs", "briefcase")
			aS:AddDropdown("ryu_jobtype", {
				Text = "Job Source",
				Description = "Job Board is always available, Makima needs Employee Lv10",
				Values = { "Job Board", "Makima" },
				Default = "Job Board",
				Callback = function(v)
					N.JobType = v or "Job Board"
				end,
			})
			aS:AddToggle("ryu_autojob", {
				Text = "Auto Job",
				Default = _F,
				Callback = function(aT)
					if aT then
						X("AutoJob", 1.2, as)
					else
						N.AutoJob = _F
						W("AutoJob")
						ae()
					end
				end,
			})
			aS:AddToggle("ryu_job_reroll", {
				Text = "Job Reroll",
				Default = _F,
				Callback = function(v)
					N.JobReroll = v
				end,
			})
			aS:AddToggle("ryu_rejoin_no_patients", {
				Text = "Rejoin If No Patients",
				Description = "Server hops when Makima has no patients left",
				Default = _F,
				Callback = function(v)
					N.RejoinNoPatients = v
				end,
			})
			aS:AddSlider("ryu_jobspeed", {
				Text = "Job Tween Speed",
				Description = "How fast you tween to job locations",
				Default = 120,
				Min = 20,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					N.JobTweenSpeed = _tn(v) or 120
				end,
			})
			local aT = aJ:AddGroupbox("Bank & ATMs", "landmark")
			aT:AddToggle("ryu_autodeposit", {
				Text = "Auto Deposit",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoDeposit", 4.0, at)
					else
						N.AutoDeposit = _F
						W("AutoDeposit")
					end
				end,
			})
			aT:AddInput("ryu_deposit_above", {
				Text = "Deposit When Above",
				Description = "Deposits cash when wallet exceeds this amount",
				Default = "2500",
				Placeholder = "2500",
				Callback = function(v)
					N.DepositAbove = _mx(_tn(v) or 0, 0)
				end,
			})
			aT:AddToggle("ryu_autowithdraw", {
				Text = "Auto Withdraw",
				Description = "Withdraws cash at an ATM when wallet drops below threshold",
				Default = _F,
				Callback = function(aU)
					if aU then
						X("AutoWithdraw", 4.0, at)
					else
						N.AutoWithdraw = _F
						W("AutoWithdraw")
					end
				end,
			})
			aT:AddInput("ryu_withdraw_below", {
				Text = "Withdraw When Below",
				Default = "500",
				Placeholder = "500",
				Callback = function(v)
					N.WithdrawBelow = _mx(_tn(v) or 0, 0)
				end,
			})
			aT:AddInput("ryu_withdraw_amount", {
				Text = "Withdraw Amount",
				Description = "How much to withdraw each time",
				Default = "1000",
				Placeholder = "1000",
				Callback = function(v)
					N.WithdrawAmount = _mx(_tn(v) or 0, 0)
				end,
			})
			aT:AddButton({
				Text = "Deposit All Now",
				Callback = function()
					local aU = _tn(ah({ "Cash", "cash", "Wallet" }, 0)) or 0
					if aU > 0 then
						ac("Bank", "deposit", aU)
						ac("Deposit", aU)
					end
				end,
			})
		end
		do
			local aS = aK:AddGroupbox("Defense & Counter", "swords")
			aS:AddToggle("ryu_auto_counter", {
				Text = "Auto Counter / Parry",
				Default = _F,
				Callback = function(aT)
					N.AutoCounter = aT
					W("AutoCounter")
					if aT then
						O.AutoCounter = j.Heartbeat:Connect(function()
							if G.Unloaded or not N.AutoCounter then
								return
							end
							local aU = Z(F)
							if not aU then
								return
							end
							for _, p in _ip(e:GetPlayers()) do
								if p ~= F then
									local tr = Z(p)
									local tc = Y(p)
									if tr and tc and (tr.Position - aU.Position).Magnitude <= 14 then
										if tc:GetAttribute("Attacking") and (os.clock() - U) > 0.45 then
											U = os.clock()
											if math.random(1, 100) <= N.ParryChance then
												ac("Combat", "Parry")
												ac("Block", _T)
												_tkd(0.2, function()
													if not G.Unloaded then
														ac("Block", _F)
													end
												end)
											elseif N.AltEvade then
												ac("Dash", "Back")
											end
										end
									end
								end
							end
						end)
					end
				end,
			})
			aS:AddSlider("ryu_parry_chance", {
				Text = "Parry Chance (%)",
				Default = 85,
				Min = 10,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					N.ParryChance = _tn(v) or 85
				end,
			})
			aS:AddToggle("ryu_alt_evade", {
				Text = "Alt Evade",
				Default = _F,
				Callback = function(v)
					N.AltEvade = v
				end,
			})
			aS:AddToggle("ryu_dash_first", {
				Text = "Dash First",
				Default = _F,
				Callback = function(v)
					N.DashFirst = v
				end,
			})
		end
		do
			local aS = aM:AddGroupbox("Tween & Undermap", "compass")
			aS:AddSlider("ryu_tween_speed", {
				Text = "Tween Speed",
				Description = "How fast your character moves when tweening to locations",
				Default = 120,
				Min = 20,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					N.TweenSpeed = _tn(v) or 120
				end,
			})
			aS:AddToggle("ryu_undermap", {
				Text = "Undermap Tween",
				Description = "Goes underground while tweening so other players can't see you",
				Default = _F,
				Callback = function(v)
					N.UndermapTween = v
				end,
			})
			aS:AddSlider("ryu_undermap_depth", {
				Text = "Undermap Depth",
				Default = 18,
				Min = 5,
				Max = 50,
				Decimals = 0,
				Callback = function(v)
					N.UndermapDepth = _tn(v) or 18
				end,
			})
			local aT = aM:AddGroupbox("Teleports", "map-pin")
			aT:AddDropdown("ryu_tp_building", {
				Text = "Select Building",
				Description = "The building Teleport takes you to",
				Values = ak({ "Buildings", "Zones" }, K),
				Default = "Gym",
				Callback = function(v)
					N.SelectedBuilding = _ts(v or "Gym")
				end,
			})
			aT:AddButton({
				Text = "Tween to Building",
				Description = "Tweens you to that building",
				Callback = function()
					local aU = aj(workspace, { N.SelectedBuilding })
					local cf = ad(aU)
					if cf then
						af(cf + _vn(0, 3, 0))
					else
						G:Notify({ Title = "Teleport", Description = "Building not found: " .. N.SelectedBuilding, Time = 2 })
					end
				end,
			})
			aT:AddDropdown("ryu_tp_bus", {
				Text = "Bus Stops",
				Description = "The bus stop Teleport takes you to",
				Values = ak({ "Bus Stops", "BusStops" }, L),
				Default = "Bus Stop 1",
				Callback = function(v)
					N.SelectedBusStop = _ts(v or "Bus Stop 1")
				end,
			})
			aT:AddButton({
				Text = "Tween to Bus Stop",
				Callback = function()
					local aU = aj(workspace, { N.SelectedBusStop })
					local cf = ad(aU)
					if cf then
						af(cf + _vn(0, 3, 0))
					else
						G:Notify({ Title = "Teleport", Description = "Bus stop not found", Time = 2 })
					end
				end,
			})
			aT:AddDropdown("ryu_tp_npc", {
				Text = "Important NPCs",
				Values = J,
				Default = "Saitama",
				Callback = function(v)
					N.SelectedNPC = _ts(v or "Saitama")
				end,
			})
			aT:AddButton({
				Text = "Tween to NPC",
				Description = "Tweens you to that NPC",
				Callback = function()
					local aU = aj(workspace, { N.SelectedNPC })
					local cf = ad(aU)
					if cf then
						af(cf * _cf(0, 2, 3))
					else
						G:Notify({ Title = "Teleport", Description = "NPC not found: " .. N.SelectedNPC, Time = 2 })
					end
				end,
			})
			aT:AddButton({
				Text = "Save Position",
				Description = "Remembers the spot you're standing on",
				Callback = function()
					local r = Z(F)
					if r then
						N.SavedPosition = r.CFrame
						G:Notify({ Title = "Saved", Description = "Position saved", Time = 2 })
					end
				end,
			})
			aT:AddButton({
				Text = "Tween to Saved",
				Description = "Tweens you back to the saved spot",
				Callback = function()
					if N.SavedPosition then
						af(N.SavedPosition)
					else
						G:Notify({ Title = "TP", Description = "No saved position", Time = 2 })
					end
				end,
			})
		end
		do
			local aS = aN:AddGroupbox("Statistics", "bar-chart-2")
			local aT = {}
			for _, aU in _ip(av()) do
				_tin(aT, aS:AddLabel(aU))
			end
			local function aU()
				local aV = av()
				for i, aW in _ip(aT) do
					if aW and aW.SetText and aV[i] then
						aW:SetText(aV[i])
					end
				end
			end
			aS:AddToggle("ryu_live_stats", {
				Text = "Live Stats Refresh",
				Default = _F,
				Callback = function(aV)
					if aV then
						X("LiveStats", 1.5, aU)
					else
						N.LiveStats = _F
						W("LiveStats")
					end
				end,
			})
			local aV = aN:AddGroupbox("Discord Webhook", "bell")
			aV:AddInput("ryu_webhook", {
				Text = "Discord Webhook",
				Description = "The Discord webhook status updates go to",
				Default = "",
				Placeholder = "Paste webhook URL",
				Callback = function(v)
					N.WebhookURL = _ts(v or "")
				end,
			})
			aV:AddSlider("ryu_wh_delay", {
				Text = "Send Interval",
				Description = "Seconds between webhook status updates",
				Default = 120,
				Min = 15,
				Max = 900,
				Decimals = 0,
				Callback = function(v)
					N.WebhookDelay = _tn(v) or 120
				end,
			})
			aV:AddToggle("ryu_wh_auto", {
				Text = "Auto Send Status",
				Default = _F,
				Callback = function(aW)
					if aW then
						X("AutoWebhook", _mx(N.WebhookDelay, 15), function()
							aw(_F)
						end)
					else
						N.AutoWebhook = _F
						W("AutoWebhook")
					end
				end,
			})
			aV:AddButton({
				Text = "Test Webhook",
				Callback = function()
					aw(_T)
				end,
			})
		end
		do
			local aS = aO:AddGroupbox("Player ESP", "eye")
			aS:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(v)
					N.PlayerESPEnabled = v
				end,
			})
			aS:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = N.PlayerESPColor,
				Callback = function(c)
					N.PlayerESPColor = c
				end,
			})
			aS:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Default = _F,
				Callback = function(v)
					N.ShowLocalESP = v
				end,
			})
			aS:AddDropdown("ESPTargetPlayer", {
				Text = "ESP Target",
				Values = al(),
				Default = nil,
				Callback = function(v)
					N.ESPTargetPlayer = _ts(v or "")
				end,
			})
			aS:AddToggle("ESPTargetOnly", {
				Text = "ESP Single Player",
				Default = _F,
				Callback = function(v)
					N.ESPTargetOnly = v
				end,
			})
			aS:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Default = _F,
				Callback = function(v)
					N.ESPNearestOnly = v
				end,
			})
			aS:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Default = "",
				Placeholder = "Names to skip",
				Callback = function(v)
					N.ESPWhitelist = _ts(v or "")
				end,
			})
			local aT = aO:AddGroupbox("World Visuals", "sun")
			aT:AddToggle("FullBright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(v)
					N.FullBright = v
					aB()
				end,
			})
			aT:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(v)
					N.NoFog = v
					aB()
				end,
			})
			aT:AddButton({
				Text = "Clear VFX",
				Callback = function()
					local aU = workspace:FindFirstChild("VFXFolder")
					if aU then
						for _, c in _ip(aU:GetChildren()) do
							_pc(function()
								c:Destroy()
							end)
						end
					end
				end,
			})
		end
		do
			local aS = aP:AddGroupbox("ESP Details", "sliders")
			aS:AddToggle("ESPBoxes", {
				Text = "Boxes",
				Default = _T,
				Callback = function(v)
					N.ESPBoxes = v
				end,
			})
			aS:AddToggle("ESPChams", {
				Text = "Chams",
				Default = _F,
				Callback = function(v)
					N.ESPChams = v
				end,
			})
			aS:AddToggle("ESPShowName", {
				Text = "Name",
				Default = _T,
				Callback = function(v)
					N.ESPShowName = v
				end,
			})
			aS:AddToggle("ESPShowDist", {
				Text = "Distance",
				Default = _T,
				Callback = function(v)
					N.ESPShowDist = v
				end,
			})
			aS:AddToggle("ESPShowHP", {
				Text = "Health Bar",
				Default = _T,
				Callback = function(v)
					N.ESPShowHP = v
				end,
			})
			aS:AddToggle("ESPShowWeapon", {
				Text = "Weapon",
				Default = _T,
				Callback = function(v)
					N.ESPShowWeapon = v
				end,
			})
			aS:AddToggle("ryu_esp_clan", {
				Text = "Show Clan",
				Description = "Shows their clan",
				Default = _T,
				Callback = function(v)
					N.ESPShowClan = v
				end,
			})
			aS:AddToggle("ryu_esp_style", {
				Text = "Show Fighting Style",
				Description = "Shows the style they fight with",
				Default = _T,
				Callback = function(v)
					N.ESPShowStyle = v
				end,
			})
			aS:AddToggle("ryu_esp_bounty", {
				Text = "Show Bounty",
				Description = "Shows the bounty on them",
				Default = _T,
				Callback = function(v)
					N.ESPShowBounty = v
				end,
			})
			aS:AddToggle("ryu_esp_power", {
				Text = "Show Total Power",
				Description = "Shows their stats added up",
				Default = _T,
				Callback = function(v)
					N.ESPShowPower = v
				end,
			})
			aS:AddToggle("ryu_esp_potential", {
				Text = "Show Potential Grade",
				Description = "Shows the grade their power puts them in",
				Default = _T,
				Callback = function(v)
					N.ESPShowPotential = v
				end,
			})
			aS:AddToggle("ryu_esp_stam", {
				Text = "Show Stamina",
				Default = _T,
				Callback = function(v)
					N.ESPShowStam = v
				end,
			})
			aS:AddSlider("ESPDist", {
				Text = "Max Distance",
				Default = 5000,
				Min = 100,
				Max = 15000,
				Decimals = 0,
				Callback = function(v)
					N.ESPDist = _tn(v) or 5000
				end,
			})
		end
		do
			local aS = aR:AddGroupbox("Movement", "footprints")
			aS:AddToggle("ryu_ws_enforce", {
				Text = "Enforce Walk Speed",
				Description = "Keeps your walk speed at the value below",
				Default = _F,
				Callback = function(aT)
					N.WalkSpeedEnforce = aT
					local aU = aa(F)
					if aT and aU then
						if N.OrigWalkSpeed == nil then
							N.OrigWalkSpeed = aU.WalkSpeed
						end
					elseif not aT and aU and N.OrigWalkSpeed ~= nil then
						aU.WalkSpeed = N.OrigWalkSpeed
						N.OrigWalkSpeed = nil
					end
				end,
			})
			aS:AddSlider("ryu_walkspeed", {
				Text = "Walk Speed",
				Default = 32,
				Min = 16,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					N.WalkSpeed = _tn(v) or 32
				end,
			})
			aS:AddToggle("ryu_fly", {
				Text = "Fly",
				Description = "WASD to move, Space to go up, Ctrl to go down",
				Default = _F,
				Callback = function(aT)
					N.FlyEnabled = aT
					if not aT then
						aC()
					end
				end,
			})
			aS:AddSlider("ryu_fly_speed", {
				Text = "Fly Speed",
				Description = "How fast you fly",
				Default = 65,
				Min = 20,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					N.FlySpeed = _tn(v) or 65
				end,
			})
			aS:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(v)
					N.InfiniteJump = v
				end,
			})
			aS:AddToggle("NoClipEnabled", {
				Text = "Noclip",
				Default = _F,
				Callback = function(v)
					N.Noclip = v
					if not v then
						aD()
					end
				end,
			})
			local aT = aR:AddGroupbox("Safety & Server", "shield")
			aT:AddToggle("ryu_kickstaff", {
				Text = "Kick On Staff",
				Default = _F,
				Callback = function(v)
					N.KickOnStaff = v
				end,
			})
			aT:AddToggle("ryu_kicknearby", {
				Text = "Kick When Nearby",
				Description = "Server hops if another player gets too close to you",
				Default = _F,
				Callback = function(v)
					N.KickWhenNearby = v
				end,
			})
			aT:AddSlider("ryu_kicknearby_range", {
				Text = "Nearby Range",
				Description = "How close someone has to be before server hopping",
				Default = 120,
				Min = 20,
				Max = 500,
				Decimals = 0,
				Callback = function(v)
					N.NearbyRange = _tn(v) or 120
				end,
			})
			aT:AddToggle("ryu_antiafk", {
				Text = "Anti AFK",
				Description = "Stops you getting kicked for standing idle",
				Default = _F,
				Callback = function(aU)
					N.AntiAfk = aU
					W("AntiAfk")
					if aU and F and F.Idled then
						O.AntiAfk = F.Idled:Connect(function()
							V("AntiAfk", function()
								C:CaptureController()
								C:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aT:AddToggle("ryu_autorejoin", {
				Text = "Auto Rejoin",
				Description = "Automatically rejoins the server when kicked or disconnected",
				Default = _F,
				Callback = function(aU)
					N.AutoRejoin = aU
					W("AutoRejoin")
					if aU then
						O.AutoRejoin = E.ErrorMessageChanged:Connect(function()
							if N.AutoRejoin and not G.Unloaded then
								A:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
							end
						end)
					end
				end,
			})
			aT:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Default = _F,
				Callback = function(v)
					N.AntiKick = v
					if v then
						aE()
					end
				end,
			})
			aT:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					V("Rejoin", function()
						A:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
					end)
				end,
			})
			aT:AddButton({
				Text = "Server Hop",
				Callback = function()
					V("ServerHop", function()
						local aU = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100",
							game.PlaceId
						)
						local ok, aV = _pc(game.HttpGet, game, aU)
						if ok and type(aV) == "string" then
							local aW = B:JSONDecode(aV)
							for _, aX in _ip((type(aW) == "table" and aW.data) or {}) do
								if aX.id ~= game.JobId and (aX.playing or 0) < (aX.maxPlayers or 100) then
									A:TeleportToPlaceInstance(game.PlaceId, aX.id, F)
									return
								end
							end
						end
						A:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
					end)
				end,
			})
			aT:AddButton({
				Text = "Copy Server Link",
				Callback = function()
					if type(setclipboard) == "function" then
						setclipboard(
							_sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
						)
						G:Notify({ Title = "Copied", Description = "Server link copied", Time = 2 })
					end
				end,
			})
			aT:AddButton({
				Text = "Kill Self",
				Callback = function()
					local aU = aa(F)
					if aU then
						aU.Health = 0
					end
				end,
			})
		end
		O.Heartbeat = j.Heartbeat:Connect(function()
			if G.Unloaded then
				return
			end
			local aS = Y(F)
			local aT = Z(F)
			local aU = aa(F)
			if aU then
				if N.WalkSpeedEnforce then
					aU.WalkSpeed = N.WalkSpeed
				elseif N.NoWeightSlowdown and aU.WalkSpeed < 16 then
					aU.WalkSpeed = 16
				end
			end
			if N.KickOnStaff then
				for _, p in _ip(e:GetPlayers()) do
					if p ~= F and ax(p) then
						N.KickOnStaff = _F
						A:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
						return
					end
				end
			end
			if N.KickWhenNearby and aT then
				for _, p in _ip(e:GetPlayers()) do
					if p ~= F then
						local r = Z(p)
						if r and (r.Position - aT.Position).Magnitude <= N.NearbyRange then
							N.KickWhenNearby = _F
							A:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
							return
						end
					end
				end
			end
			if N.Noclip and aS then
				for _, p in _ip(aS:GetDescendants()) do
					if p:IsA("BasePart") then
						if N.OrigCollide[p] == nil then
							N.OrigCollide[p] = p.CanCollide
						end
						p.CanCollide = _F
					end
				end
			end
			if N.FlyEnabled and aT and aU then
				if not R or R.Parent ~= aT then
					aC()
					R = _iw("BodyVelocity")
					R.MaxForce = _vn(1e5, 1e5, 1e5)
					R.Parent = aT
					T = _iw("BodyGyro")
					T.MaxTorque = _vn(1e5, 1e5, 1e5)
					T.P = 9e4
					T.Parent = aT
					aU.PlatformStand = _T
				end
				local aV = workspace.CurrentCamera
				local aW = _V3.zero
				if aV then
					if o:IsKeyDown(Enum.KeyCode.W) then
						aW += aV.CFrame.LookVector
					end
					if o:IsKeyDown(Enum.KeyCode.S) then
						aW -= aV.CFrame.LookVector
					end
					if o:IsKeyDown(Enum.KeyCode.D) then
						aW += aV.CFrame.RightVector
					end
					if o:IsKeyDown(Enum.KeyCode.A) then
						aW -= aV.CFrame.RightVector
					end
					if o:IsKeyDown(Enum.KeyCode.Space) then
						aW += _V3.yAxis
					end
					if o:IsKeyDown(Enum.KeyCode.LeftControl) then
						aW -= _V3.yAxis
					end
					T.CFrame = aV.CFrame
				end
				R.Velocity = aW.Magnitude > 0 and aW.Unit * N.FlySpeed or _V3.zero
			end
			V("UpdateESP", aA)
		end)
		O.InfJump = o.JumpRequest:Connect(function()
			if G.Unloaded or not N.InfiniteJump then
				return
			end
			local aS = aa(F)
			if aS then
				aS:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end)
		G:OnUnload(function()
			for k in _pr(N) do
				if type(N[k]) == "boolean" then
					N[k] = _F
				end
			end
			for aS in _pr(O) do
				W(aS)
			end
			ae()
			az()
			aB()
			aD()
			aC()
			local aS = aa(F)
			if aS and N.OrigWalkSpeed ~= nil then
				aS.WalkSpeed = N.OrigWalkSpeed
				N.OrigWalkSpeed = nil
			end
			ac("Block", _F)
		end)
		local S =
			{ Unloaded = _F, Connections = O, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = N }
		local function aS(aT, aU)
			if type(N) == "table" and N[aT] ~= nil then
				return N[aT]
			end
			local aV = G and G.Flags or {}
			if aV[aT] ~= nil then
				return aV[aT]
			end
			local aW = G and G.Options and G.Options[aT]
			if type(aW) == "table" and aW.Value ~= nil then
				return aW.Value
			end
			return aU
		end
		local aT = {
			CLEAN_SLUG = H,
			Library = G,
			Window = aG,
			Tabs = aF,
			S = S,
			safeCall = V,
			getFlag = aS,
			Players = e,
			ReplicatedStorage = g,
			RunService = j,
			UserInputService = o,
			TweenService = q,
			Lighting = u,
			TeleportService = A,
			HttpService = B,
			VirtualUser = C,
			VirtualInputManager = D,
			GuiService = E,
			LocalPlayer = F,
			TRAINING_TYPES = I,
			IMPORTANT_NPCS = J,
			DEFAULT_BUILDINGS = K,
			DEFAULT_BUS_STOPS = L,
			STAFF_KEYWORDS = M,
			State = N,
			Connections = O,
			WarnedTags = P,
			PlayerESPObjects = Q,
			ActiveFlyBV = R,
			ActiveFlyBG = T,
			LastCounterAt = U,
			clearConnection = W,
			startWorkerLoop = X,
			getCharacter = Y,
			getRoot = Z,
			getHumanoid = aa,
			findRemote = ab,
			fireRemote = ac,
			getObjectPos = ad,
			cancelTween = ae,
			tweenToCFrame = af,
			triggerInteractable = ag,
			readStat = ah,
			getTrainingsFolder = ai,
			findNearestInContainer = aj,
			getWorldListNames = ak,
			getPlayerList = al,
			equipToolByKeyword = am,
			doRecoveryChecks = an,
			equipHeaviestGear = ao,
			doTrainingStep = ap,
			doRoadworkStep = aq,
			doPunchingBagStep = ar,
			doJobStep = as,
			doBankStep = at,
			handlePatternUI = au,
			getStatsSummary = av,
			sendWebhookUpdate = aw,
			isStaff = ax,
			clearPlayerESP = ay,
			clearAllESP = az,
			updateESP = aA,
			applyLighting = aB,
			stopFly = aC,
			restoreNoclip = aD,
			installHooks = aE,
			MainCategory = aH,
			TrainingTab = aI,
			EconomyTab = aJ,
			CombatTab = aK,
			WorldCategory = aL,
			WorldTab = aM,
			StatsTab = aN,
			VisualsTab = aO,
			ESPCfgSub = aP,
			MiscCategory = aQ,
			MiscTab = aR,
		}
		do
			local aU = (function()
				return function(aV)
					assert(type(aV) == "table", "[Ryujin:01] ctx table required")
					local aW = aV.Library
					local aX = aV.Window
					local aY = aV.Tabs or {}
					local S = aV.S or {}
					local aZ = aV.State or (S and S.State) or {}
					local a0 = aV.Connections or (S and S.Connections) or {}
					local a1 = aV.WarnedTags or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local a2 = aV.CLEAN_SLUG or "Ryujin"
					local a3 = aV.RemotesExt or {}
					local a4 = aV.HooksExt or {}
					local a5 = aV.CombatStatsExt or {}
					aV.RemotesExt = a3
					aV.HooksExt = a4
					aV.CombatStatsExt = a5
					local function a6(a7)
						local a8 = _rg(_G, a7)
						if a8 ~= nil then
							return a8
						end
						local a9 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(a9) == "function" then
							local ok, a_ = _pc(a9)
							if ok and type(a_) == "table" then
								local gv = _rg(a_, a7)
								if gv ~= nil then
									return gv
								end
							end
						end
						return nil
					end
					local a7 = a6("cloneref")
					local function a8(a9)
						if type(a7) == "function" and _tf(a9) == "Instance" then
							local ok, a_ = _pc(a7, a9)
							if ok and a_ ~= nil then
								return a_
							end
						end
						return a9
					end
					local function a9(a_)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, ba = _pc(game.GetService, game, a_)
						if ok and ba ~= nil then
							return a8(ba)
						end
						return nil
					end
					local a_ = aV.Players or a9("Players")
					local ba = aV.ReplicatedStorage or a9("ReplicatedStorage")
					local bc = aV.RunService or a9("RunService")
					local bd = aV.UserInputService or a9("UserInputService")
					local be = aV.TweenService or a9("TweenService")
					local bf = aV.TeleportService or a9("TeleportService")
					local bh = aV.HttpService or a9("HttpService")
					local bi = aV.VirtualUser or a9("VirtualUser")
					local bj = aV.VirtualInputManager or a9("VirtualInputManager")
					local bk = aV.GuiService or a9("GuiService")
					local bl = a9("MarketplaceService")
					local bm = a9("TextService")
					local bn = a9("CoreGui")
					local bo = a9("Stats")
					local bq = aV.LocalPlayer or (a_ and a_.LocalPlayer) or nil
					local function br(bs, bt, bu, bw)
						if aW and type(aW.Notify) == "function" then
							_pc(function()
								aW:Notify({ Title = _ts(bs or a2), Description = _ts(bt or ""), Time = _tn(bu) or 3, Type = bw })
							end)
						end
					end
					local bs = aV.safeCall
						or function(bt, fn, ...)
							local ok, bu = _pc(fn, ...)
							if not ok and not a1[bt] then
								a1[bt] = _T
								br("Module Guard", _ts(bt) .. ": " .. _ts(bu), 3, "Warning")
							end
							return ok, bu
						end
					local function bt(bu, bw)
						if type(aZ) == "table" and aZ[bu] ~= nil then
							return aZ[bu]
						end
						if aW and type(aW.Flags) == "table" and aW.Flags[bu] ~= nil then
							return aW.Flags[bu]
						end
						if aW and type(aW.Options) == "table" and type(aW.Options[bu]) == "table" then
							if aW.Options[bu].Value ~= nil then
								return aW.Options[bu].Value
							end
						end
						if aW and type(aW.Toggles) == "table" and type(aW.Toggles[bu]) == "table" then
							if aW.Toggles[bu].Value ~= nil then
								return aW.Toggles[bu].Value
							end
						end
						return bw
					end
					local function bu(bw)
						if not aW then
							return _F
						end
						local bx = aW.Options
						local by = aW.Toggles
						if type(bx) == "table" and bx[bw] ~= nil then
							return _F
						end
						if by and type(by) == "table" and by[bw] ~= nil then
							return _F
						end
						return _T
					end
					local bw = {}
					local function bx(by, bz)
						if bw[by] or not aW then
							return _F
						end
						local bA = (type(aW.Options) == "table" and aW.Options[by])
							or (type(aW.Toggles) == "table" and aW.Toggles[by])
							or nil
						if type(bA) ~= "table" or type(bA.SetValue) ~= "function" then
							return _F
						end
						if bA.Value == bz then
							return _F
						end
						bw[by] = _T
						local ok = _pc(bA.SetValue, bA, bz)
						bw[by] = nil
						return ok
					end
					local by = {}
					local function bz(bA, bB)
						if not bB then
							return nil
						end
						if type(bA) == "string" and #bA > 0 then
							local bC = a0[bA]
							if bC and bC ~= bB then
								_pc(function()
									bC:Disconnect()
								end)
							end
							a0[bA] = bB
						end
						_tin(by, bB)
						return bB
					end
					local function bA(bB)
						local bC = a0[bB]
						if bC then
							if
								_tf(bC) == "RBXScriptConnection" or (
									type(bC) == "table" and type(bC.Disconnect) == "function"
								)
							then
								_pc(function()
									bC:Disconnect()
								end)
							end
							a0[bB] = nil
						end
					end
					local function bB()
						local bC = a6("tick")
						if type(bC) == "function" then
							local ok, t = _pc(bC)
							if ok and type(t) == "number" then
								return t
							end
						end
						return os.clock()
					end
					local function bC()
						local bD = a6("getgenv")
						if type(bD) == "function" then
							local ok, bE = _pc(bD)
							if ok and type(bE) == "table" then
								return bE
							end
						end
						return _G
					end
					local function bD(bE, bF, bG)
						if not bE then
							return nil
						end
						local ok, bH = _pc(function()
							if type(bE.FindFirstChild) == "function" then
								return bE:FindFirstChild(bF, bG)
							end
							return nil
						end)
						if ok then
							return bH
						end
						return nil
					end
					local function bE(bF)
						local bG = bF or bq
						if not bG then
							return nil
						end
						local ok, bH = _pc(function()
							return bG.Character
						end)
						if ok then
							return bH
						end
						return nil
					end
					do
						local bF = {}
						local bG = {}
						local bH = {}
						local bI = {}
						local bJ = {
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
							"firesignal",
							"decompile",
							"queue_on_teleport",
							"identifyexecutor",
							"getexecutorname",
							"Drawing",
						}
						for _, bK in _ip(bJ) do
							bF[bK] = a6(bK)
						end
						if type(bF.request) ~= "function" and type(bF.http_request) == "function" then
							bF.request = bF.http_request
						end
						if type(bF.request) ~= "function" then
							local bK = a6("syn")
							if type(bK) == "table" and type(_rg(bK, "request")) == "function" then
								bF.request = _rg(bK, "request")
							end
						end
						if type(bF.request) ~= "function" then
							local bK = a6("http")
							if type(bK) == "table" and type(_rg(bK, "request")) == "function" then
								bF.request = _rg(bK, "request")
							end
						end
						if type(bF.request) ~= "function" then
							local bK = a6("fluxus")
							if type(bK) == "table" and type(_rg(bK, "request")) == "function" then
								bF.request = _rg(bK, "request")
							end
						end
						if type(bF.setclipboard) ~= "function" and type(bF.toclipboard) == "function" then
							bF.setclipboard = bF.toclipboard
						end
						if type(bF.hookfunction) ~= "function" and type(bF.replaceclosure) == "function" then
							bF.hookfunction = bF.replaceclosure
						end
						if type(bF.queue_on_teleport) ~= "function" then
							local bK = a6("syn")
							if type(bK) == "table" and type(_rg(bK, "queue_on_teleport")) == "function" then
								bF.queue_on_teleport = _rg(bK, "queue_on_teleport")
							end
						end
						function bF.Resolve(bK)
							if bF[bK] ~= nil then
								return bF[bK]
							end
							local bL = a6(bK)
							bF[bK] = bL
							return bL
						end
						function bF.GetExecutorName()
							if type(bF.identifyexecutor) == "function" then
								local ok, bK, bL = _pc(bF.identifyexecutor)
								if ok and type(bK) == "string" and #bK > 0 then
									if type(bL) == "string" and #bL > 0 then
										return bK .. " " .. bL
									end
									return bK
								end
							end
							if type(bF.getexecutorname) == "function" then
								local ok, bK = _pc(bF.getexecutorname)
								if ok and type(bK) == "string" and #bK > 0 then
									return bK
								end
							end
							return "Unknown executor"
						end
						local bK = {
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
							"fireproximityprompt",
							"fireclickdetector",
							"firesignal",
							"request",
						}
						function bF.GetCompatibilityReport()
							local bL = 0
							local bM = {}
							local bN = {}
							for _, bO in _ip(bK) do
								if type(bF.Resolve(bO)) == "function" then
									bL += 1
									bN[bO] = _T
								else
									bN[bO] = _F
									_tin(bM, bO)
								end
							end
							local bO = #bK
							local bP = _mf((bL / _mx(bO, 1)) * 100)
							return {
								executor = bF.GetExecutorName(),
								supported = bL,
								total = bO,
								percent = bP,
								available = bN,
								missing = bM,
							}
						end
						function bF.GetMemoryUsageMb()
							if not bo then
								return nil
							end
							local ok, mb = _pc(function()
								if type(bo.GetTotalMemoryUsageMb) == "function" then
									return bo:GetTotalMemoryUsageMb()
								end
								return nil
							end)
							if ok and type(mb) == "number" then
								return mb
							end
							return nil
						end
						function bF.SafeIsFolder(bL)
							local fn = bF.Resolve("isfolder")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, bM = _pc(fn, bL)
							return ok and bM == _T
						end
						function bF.SafeMakeFolder(bL)
							local fn = bF.Resolve("makefolder")
							if type(fn) ~= "function" then
								return _F
							end
							if bF.SafeIsFolder(bL) then
								return _T
							end
							local ok = _pc(fn, bL)
							return ok
						end
						function bF.SafeIsFile(bL)
							local fn = bF.Resolve("isfile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok, bM = _pc(fn, bL)
							return ok and bM == _T
						end
						function bF.SafeReadFile(bL)
							local fn = bF.Resolve("readfile")
							if type(fn) ~= "function" or not bF.SafeIsFile(bL) then
								return nil
							end
							local ok, bM = _pc(fn, bL)
							if ok and type(bM) == "string" then
								return bM
							end
							return nil
						end
						function bF.SafeWriteFile(bL, bM)
							local fn = bF.Resolve("writefile")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, bL, _ts(bM))
							return ok
						end
						function bF.SafeDelFile(bL)
							local fn = bF.Resolve("delfile")
							if type(fn) ~= "function" or not bF.SafeIsFile(bL) then
								return _F
							end
							local ok = _pc(fn, bL)
							return ok
						end
						function bF.SafeListFiles(bL)
							local fn = bF.Resolve("listfiles")
							if type(fn) ~= "function" or not bF.SafeIsFolder(bL) then
								return {}
							end
							local ok, bM = _pc(fn, bL)
							if ok and type(bM) == "table" then
								return bM
							end
							return {}
						end
						function bF.SafeHttpRequest(bL)
							local bM = bF.Resolve("request")
							if type(bM) ~= "function" then
								return _F, "no executor HTTP request function"
							end
							local ok, bN = _pc(bM, bL)
							return ok, bN
						end
						function bF.SafeHttpGet(bL)
							if type(bL) ~= "string" or #bL == 0 then
								return _F, nil
							end
							if game and type(game.HttpGet) == "function" then
								local ok, bM = _pc(game.HttpGet, game, bL)
								if ok and type(bM) == "string" then
									return _T, bM
								end
							end
							local ok, bM = bF.SafeHttpRequest({ Url = bL, Method = "GET" })
							if ok and type(bM) == "table" and bM.StatusCode == 200 and type(bM.Body) == "string" then
								return _T, bM.Body
							end
							return _F, nil
						end
						function bF.SafeSetClipboard(bL)
							local fn = bF.Resolve("setclipboard")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, _ts(bL))
							return ok
						end
						function bF.SafeGetClipboard()
							local fn = bF.Resolve("getclipboard")
							if type(fn) ~= "function" then
								return ""
							end
							local ok, bL = _pc(fn)
							if ok and type(bL) == "string" then
								return bL
							end
							return ""
						end
						function bF.SafeQueueOnTeleport(bL)
							local fn = bF.Resolve("queue_on_teleport")
							if type(fn) ~= "function" or type(bL) ~= "string" then
								return _F
							end
							local ok = _pc(fn, bL)
							return ok
						end
						function bF.GetSafeGuiParent()
							local bL = bF.Resolve("gethui")
							if type(bL) == "function" then
								local ok, bM = _pc(bL)
								if ok and _tf(bM) == "Instance" then
									return bM
								end
							end
							if bn then
								return bn
							end
							local pg = bD(bq, "PlayerGui", _F)
							if pg then
								return pg
							end
							return nil
						end
						bG.__index = bG
						function bG.new()
							return _sm({ _tasks = {} }, bG)
						end
						function bG._cleanupItem(bL)
							local t = _tf(bL)
							if t == "RBXScriptConnection" then
								_pc(function()
									bL:Disconnect()
								end)
							elseif t == "Instance" then
								_pc(function()
									bL:Destroy()
								end)
							elseif type(bL) == "function" then
								_pc(bL)
							elseif type(bL) == "thread" then
								_pc(task.cancel, bL)
							elseif type(bL) == "table" then
								if type(bL.Disconnect) == "function" then
									_pc(function()
										bL:Disconnect()
									end)
								elseif type(bL.Destroy) == "function" then
									_pc(function()
										bL:Destroy()
									end)
								elseif type(bL.Cancel) == "function" then
									_pc(function()
										bL:Cancel()
									end)
								end
							end
						end
						function bG:GiveTask(bL)
							if bL == nil then
								return nil
							end
							_tin(self._tasks, bL)
							return bL
						end
						function bG:Add(bL, bM)
							if self._tasks[bL] ~= nil then
								local bN = self._tasks[bL]
								self._tasks[bL] = nil
								bG._cleanupItem(bN)
							end
							self._tasks[bL] = bM
							return bM
						end
						function bG:DoCleaning()
							local bL = self._tasks
							self._tasks = {}
							for _, bM in _pr(bL) do
								bG._cleanupItem(bM)
							end
						end
						function bG:Destroy()
							self:DoCleaning()
						end
						local bL = "KatalystHub"
						local bM = "KatalystHub/" .. a2
						local bN = "KatalystHub/assets"
						local bO = "KatalystHub/assets/fonts"
						local bP = "KatalystHub/images"
						local bQ = bM .. "/configs"
						local bR = bM .. "/scripts"
						bH.Paths = {
							Base = bL,
							Game = bM,
							Assets = bN,
							Fonts = bO,
							Images = bP,
							Configs = bQ,
							Scripts = bR,
							Layout = "KatalystHub/layout.json",
							Favorites = bM .. "/favorites.json",
							RejoinSpot = bM .. "/rejoin_spot.json",
							AnnouncementsSeen = bM .. "/announcements_seen.json",
							PendingEvents = bM .. "/pending_events.json",
							Assistant = bM .. "/assistant.json",
							AssistantChat = bM .. "/assistant_chat.json",
							ShareConfig = bM .. "/configs/_share.json",
							AutoloadPrefix = bM .. "/autoload_",
						}
						function bH.EnsureFolders()
							bF.SafeMakeFolder(bL)
							bF.SafeMakeFolder(bM)
							bF.SafeMakeFolder(bN)
							bF.SafeMakeFolder(bO)
							bF.SafeMakeFolder(bP)
							bF.SafeMakeFolder(bQ)
							bF.SafeMakeFolder(bR)
						end
						function bH.ReadJSON(bS, bT)
							local bU = bF.SafeReadFile(bS)
							if not bU or not bh then
								return bT
							end
							local ok, bV = _pc(bh.JSONDecode, bh, bU)
							if ok and bV ~= nil then
								return bV
							end
							return bT
						end
						function bH.WriteJSON(bS, bT)
							if not bh then
								return _F
							end
							local ok, bU = _pc(bh.JSONEncode, bh, bT)
							if not ok or type(bU) ~= "string" then
								return _F
							end
							return bF.SafeWriteFile(bS, bU)
						end
						function bH.ListConfigNames()
							local bS = {}
							for _, bT in _ip(bF.SafeListFiles(bQ)) do
								local bU = _ts(bT):match("([^/\\]+)%.json$")
								if bU and bU ~= "_share" then
									_tin(bS, bU)
								end
							end
							table.sort(bS)
							return bS
						end
						function bH.ScanUserScripts(bS)
							local bT = _tn(bS) or 64
							local bU = {}
							if not bF.SafeIsFolder(bR) then
								return bU
							end
							for _, bV in _ip(bF.SafeListFiles(bR)) do
								if #bU >= bT then
									break
								end
								local bW = _ts(bV)
								if bW:sub(-4) == ".lua" or bW:sub(-5) == ".luau" then
									local bX = bF.SafeReadFile(bW)
									if type(bX) == "string" then
										local bY = bW:match("([^/\\]+)%.lua[u]?$") or bW
										local bZ, b0 = nil, nil
										if a4.Inspector and type(a4.Inspector.ParseFeatureHeader) == "function" then
											bZ, b0 = a4.Inspector.ParseFeatureHeader(bX)
										end
										_tin(bU, { path = bW, name = bZ or bY, about = b0 or "", source = bX })
									end
								end
							end
							return bU
						end
						function bI.FetchCustomImage(bS, bT)
							if type(bS) ~= "string" or #bS == 0 then
								return nil
							end
							if bS:sub(1, 13) == "rbxassetid://" or bS:sub(1, 11) == "rbxthumb://" then
								return bS
							end
							local bU = bF.Resolve("getcustomasset")
							if type(bU) ~= "function" then
								return nil
							end
							bH.EnsureFolders()
							local bV = _ts(bT or "img"):gsub("[^%w_%-]", "_")
							local bW = bS:match("%.jpe?g") and "jpg" or "png"
							local bX = bP .. "/" .. bV .. "." .. bW
							if not bF.SafeIsFile(bX) then
								local ok, bY = bF.SafeHttpRequest({ Url = bS, Method = "GET" })
								if
									not ok
									or type(bY) ~= "table"
									or bY.StatusCode ~= 200
									or type(bY.Body) ~= "string"
								then
									return nil
								end
								if not bF.SafeWriteFile(bX, bY.Body) then
									return nil
								end
							end
							local bY, bZ = _pc(bU, bX)
							if bY and type(bZ) == "string" and #bZ > 0 then
								return bZ
							end
							return nil
						end
						function bI.EnsureCustomFont(bS, bT)
							local bU = bF.Resolve("getcustomasset")
							if type(bU) ~= "function" or type(bT) ~= "string" then
								return nil
							end
							bH.EnsureFolders()
							local bV = _ts(bS or "CustomFont"):gsub("[^%w_%-]", "")
							local bW = bO .. "/" .. bV .. ".ttf"
							local bX = bO .. "/" .. bV .. ".font"
							if not bF.SafeIsFile(bW) then
								local ok, bY = bF.SafeHttpRequest({ Url = bT, Method = "GET" })
								if
									not ok
									or type(bY) ~= "table"
									or bY.StatusCode ~= 200
									or type(bY.Body) ~= "string"
								then
									return nil
								end
								if not bF.SafeWriteFile(bW, bY.Body) then
									return nil
								end
							end
							local bY, bZ = _pc(bU, bW)
							if not bY or type(bZ) ~= "string" then
								return nil
							end
							if not bF.SafeIsFile(bX) then
								bH.WriteJSON(
									bX,
									{ name = bV, faces = { { name = "Regular", weight = 400, style = "Normal", assetId = bZ } } }
								)
							end
							local b0, b1 = _pc(bU, bX)
							if b0 and type(b1) == "string" then
								local b2, b3 = _pc(Font.new, b1, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
								if b2 and b3 then
									return b3
								end
							end
							return nil
						end
						bH.EnsureFolders()
						a4.Exec = bF
						a4.Maid = bG
						a4.Files = bH
						a4.Assets = bI
					end
					do
						local bF = {}
						local bG = {}
						local bH = a4.Exec
						function bF.Create(bI)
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
						function bG.GetInstancePath(bI, bJ)
							local bK = {}
							local bL = bI
							local bM = 0
							while bL and bL ~= bJ and bM < 64 do
								bM += 1
								_tin(bK, 1, bL.Name .. ":" .. bL.ClassName)
								bL = bL.Parent
							end
							return _tcc(bK, "/")
						end
						function bG.ResolveByPath(bI)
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
										bK = bD(game, bL, _F)
									end
								else
									bK = bD(bK, bL, _F)
								end
							end
							return bK, bI
						end
						function bG.ParseFeatureHeader(bI)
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
						function bG.ScanTree(bI, bJ)
							local bK = {}
							local bL = _tn(bJ) or 3
							local function bM(bN, bO)
								if not bN or _tf(bN) ~= "Instance" then
									return
								end
								local bP, bQ = _pc(bN.GetChildren, bN)
								if not bP or type(bQ) ~= "table" then
									return
								end
								if #bQ > 80 then
									_tin(bK, bG.GetInstancePath(bN, game) .. ": " .. _ts(#bQ) .. " things inside")
									return
								end
								for _, bR in _ip(bQ) do
									if bR:IsA("ModuleScript") then
										_tin(bK, bG.GetInstancePath(bR, game) .. " (module)")
									elseif (bR:IsA("Folder") or bR:IsA("Configuration")) and bO < bL then
										bM(bR, bO + 1)
									elseif
										bR:IsA("RemoteEvent")
										or bR:IsA("RemoteFunction")
										or bR:IsA("UnreliableRemoteEvent")
									then
										_tin(bK, bG.GetInstancePath(bR, game) .. " (" .. bR.ClassName .. ")")
									end
								end
							end
							bM(bI, 0)
							return bK
						end
						local function bI(bJ)
							local t = _tf(bJ)
							if t == "Instance" then
								return bJ.Name .. " (" .. bJ.ClassName .. ")"
							elseif t == "function" then
								return "a function"
							elseif t == "string" then
								if #bJ > 64 then
									return '"' .. bJ:sub(1, 64) .. '..."'
								end
								return '"' .. bJ .. '"'
							end
							return _ts(bJ)
						end
						function bG.InspectModuleScript(bJ, bK)
							local bL, bM
							if _tf(bJ) == "Instance" then
								bL = bJ
								bM = bG.GetInstancePath(bJ, game)
							else
								bL, bM = bG.ResolveByPath(_ts(bJ))
							end
							if not bL or not bL:IsA("ModuleScript") then
								return _F, "No module at " .. _ts(bM)
							end
							local ok, bN = _pc(require, bL)
							if not ok then
								return _F, "That module wouldn't load: " .. _ts(bN):sub(1, 120)
							end
							if type(bN) ~= "table" then
								return _T, bG.GetInstancePath(bL, game) .. " = " .. bI(bN)
							end
							local bO = {}
							local bP = _tn(bK) or 60
							local function bQ(bR, bS, bT)
								if #bO >= bP or bS > 3 then
									return _F
								end
								for k, v in _pr(bR) do
									if #bO >= bP then
										_tin(bO, "(cut here)")
										return _F
									end
									if type(v) == "table" and bS < 3 then
										_tin(bO, bT .. _ts(k) .. " = {")
										if not bQ(v, bS + 1, bT .. "  ") then
											return _F
										end
										_tin(bO, bT .. "}")
									else
										_tin(bO, bT .. _ts(k) .. " = " .. bI(v))
									end
								end
								return _T
							end
							bQ(bN, 1, "")
							if #bO == 0 then
								return _T, "It holds an empty table"
							end
							return _T, _tcc(bO, "\n")
						end
						function bG.DecompileScript(bJ)
							local bK, bL
							if _tf(bJ) == "Instance" then
								bK = bJ
								bL = bG.GetInstancePath(bJ, game)
							else
								bK, bL = bG.ResolveByPath(_ts(bJ))
							end
							if not bK or not bK:IsA("LuaSourceContainer") then
								return _F, "No script at " .. _ts(bL)
							end
							local bM = bH.Resolve("decompile")
							if type(bM) ~= "function" then
								return _F, "Executor does not support decompile"
							end
							local ok, bN = _pc(bM, bK)
							if not ok or type(bN) ~= "string" or #bN == 0 then
								return _F, "Couldn't read that script"
							end
							local bO = bN:match("^%s*(.-)%s*$")
							if #bO > 2500 then
								return _T, bO:sub(1, 2500) .. _sf("\n(cut here, %d characters in all)", #bO)
							end
							return _T, bO
						end
						a4.Loader = bF
						a4.Inspector = bG
					end
					do
						local bF = a4.Exec
						local bG = {}
						local bH = {}
						local bI = {}
						local bJ = {}
						local bK = {}
						local bL = {}
						local bM = 250
						local bN = nil
						local bO = 0
						local function bP(bQ)
							return _tf(bQ) == "Instance"
								and (
									bQ:IsA("RemoteEvent")
									or bQ:IsA("RemoteFunction")
									or bQ:IsA("UnreliableRemoteEvent")
								)
						end
						local function bQ(bR, bS, bT, bU)
							if #bI >= bM then
								_trm(bI, 1)
							end
							local bV = {
								ts = bB(),
								dir = bR,
								name = _tf(bS) == "Instance" and bS.Name or _ts(bS),
								path = _tf(bS) == "Instance" and bS:GetFullName() or _ts(bS),
								method = bT,
								args = bU,
							}
							_tin(bI, bV)
							for _, cb in _ip(bJ) do
								_pc(cb, bV)
							end
						end
						function a3.AddTrafficSpy(fn)
							if type(fn) == "function" then
								_tin(bJ, fn)
								return #bJ
							end
							return nil
						end
						function a3.GetTrafficLog()
							return bI
						end
						function a3.ClearTrafficLog()
							table.clear(bI)
						end
						function a3.RegisterRemote(bR)
							if bP(bR) and type(bR.Name) == "string" and #bR.Name > 0 then
								bG[bR.Name] = bR
							end
						end
						function a3.GetCacheCounts()
							local bR = 0
							for _ in _pr(bG) do
								bR += 1
							end
							local bS = 0
							for _ in _pr(bH) do
								bS += 1
							end
							return bR, bS
						end
						function a3.ScanRemotes()
							local bR = {}
							if ba then
								for _, bS in _ip({ "Events", "Remotes", "Network", "Warp" }) do
									local bT = bD(ba, bS, _F)
									if bT then
										local bU, bV = _pc(bT.GetDescendants, bT)
										if bU and type(bV) == "table" then
											for _, bW in _ip(bV) do
												if bP(bW) then
													bG[bW.Name] = bW
													_tin(bR, bW)
												end
											end
										end
									end
								end
								local bS, bT = _pc(ba.GetDescendants, ba)
								if bS and type(bT) == "table" then
									for _, bU in _ip(bT) do
										if bP(bU) then
											if not bG[bU.Name] then
												bG[bU.Name] = bU
											end
											_tin(bR, bU)
										end
									end
								end
							end
							if workspace then
								local bS, bT = _pc(workspace.GetDescendants, workspace)
								if bS and type(bT) == "table" then
									for _, bU in _ip(bT) do
										if bP(bU) and not bG[bU.Name] then
											bG[bU.Name] = bU
											_tin(bR, bU)
										end
									end
								end
							end
							return bR
						end
						function a3.FindRemote(bR)
							if type(bR) ~= "string" or #bR == 0 then
								return nil
							end
							local bS = bG[bR]
							if bS and _tf(bS) == "Instance" and bS.Parent and bS:IsDescendantOf(game) then
								return bS
							end
							if ba then
								for _, bT in _ip({ "Events", "Remotes", "Network" }) do
									local bU = bD(ba, bT, _F)
									if bU then
										local bV = bD(bU, bR, _T)
										if bP(bV) then
											bG[bR] = bV
											return bV
										end
									end
								end
								local bT = bD(ba, bR, _T)
								if bP(bT) then
									bG[bR] = bT
									return bT
								end
							end
							if workspace then
								local bT = bD(workspace, bR, _T)
								if bP(bT) then
									bG[bR] = bT
									return bT
								end
							end
							local bT = bE(bq)
							if bT then
								local bU = bD(bT, bR, _T)
								if bP(bU) then
									bG[bR] = bU
									return bU
								end
							end
							return nil
						end
						function a3.FindRemotesMatching(bR)
							local bS = {}
							if type(bR) ~= "string" or #bR == 0 then
								return bS
							end
							local bT = bR:lower()
							a3.ScanRemotes()
							for bU, bV in _pr(bG) do
								if _tf(bV) == "Instance" and bV:IsDescendantOf(game) then
									if bU:lower():find(bT, 1, _T) then
										_tin(bS, bV)
									end
								end
							end
							return bS
						end
						function a3.FindWarpModule(bR)
							local bS = bB()
							if not bR and bN and (bS - bO) < 15 then
								return bN
							end
							bO = bS
							if ba then
								local bT = bD(ba, "Warp", _T)
								if bT and bT:IsA("ModuleScript") then
									local ok, bU = _pc(require, bT)
									if
										ok
										and type(bU) == "table"
										and (type(bU.Client) == "function" or type(bU.Get) == "function")
									then
										bN = bU
										return bU
									end
								end
							end
							local bT = bF.Resolve("getgc")
							if type(bT) == "function" then
								local bU, bV = _pc(bT, _T)
								if bU and type(bV) == "table" then
									local bW = _mn(#bV, 25000)
									for i = 1, bW do
										local bX = bV[i]
										if type(bX) == "table" then
											local bY = _rg(bX, "Client")
											local bZ = _rg(bX, "Get")
											if type(bY) == "function" and type(_rg(bX, "Server")) == "function" then
												bN = bX
												return bX
											elseif type(bZ) == "function" and type(_rg(bX, "Signal")) == "table" then
												bN = bX
												return bX
											end
										end
									end
								end
							end
							return nil
						end
						function a3.GetWarpChannel(bR)
							if type(bR) ~= "string" or #bR == 0 then
								return nil
							end
							local bS = bH[bR]
							if bS and type(bS) == "table" and type(bS.Fire) == "function" then
								return bS
							end
							local bT = a3.FindWarpModule(_F)
							if type(bT) == "table" then
								local bU = bT.Client or bT.Get
								if type(bU) == "function" then
									local ok, bV = _pc(bU, bR)
									if ok and type(bV) == "table" and type(bV.Fire) == "function" then
										bH[bR] = bV
										return bV
									end
								end
							end
							return nil
						end
						function a3.Dispatch(bR, ...)
							if not bP(bR) then
								return _F, nil
							end
							local bS = table.pack(...)
							if bt("ryu_remote_spy", _F) or aZ.RemoteSpyEnabled then
								bQ("OUT", bR, bR:IsA("RemoteFunction") and "InvokeServer" or "FireServer", bS)
							end
							if bR:IsA("RemoteEvent") or bR:IsA("UnreliableRemoteEvent") then
								local ok, bT = bs("Remote:" .. bR.Name, bR.FireServer, bR, table.unpack(bS, 1, bS.n))
								return ok, bT
							elseif bR:IsA("RemoteFunction") then
								local ok, bT = bs("RemoteFn:" .. bR.Name, function()
									return bR:InvokeServer(table.unpack(bS, 1, bS.n))
								end)
								return ok, bT
							end
							return _F, nil
						end
						local function bR(bS)
							if not bL[bS] then
								bL[bS] = _T
								br("Remotes", "Live remote unavailable: " .. _ts(bS), 2.5, "Warning")
							end
						end
						function a3.Fire(bS, ...)
							local bT = a3.FindRemote(bS)
							if not bT then
								local bU = a3.GetWarpChannel(bS)
								if bU then
									local bV = table.pack(...)
									if bt("ryu_remote_spy", _F) or aZ.RemoteSpyEnabled then
										bQ("WARP_OUT", bS, "Fire", bV)
									end
									local ok = bs("Warp:" .. _ts(bS), bU.Fire, bU, table.unpack(bV, 1, bV.n))
									return ok, nil
								end
								bR(bS)
								return _F, nil
							end
							return a3.Dispatch(bT, ...)
						end
						function a3.FireWarp(bS, ...)
							local bT = a3.GetWarpChannel(bS)
							if bT then
								local bU = table.pack(...)
								if bt("ryu_remote_spy", _F) or aZ.RemoteSpyEnabled then
									bQ("WARP_OUT", bS, "Fire", bU)
								end
								local ok = bs("Warp:" .. _ts(bS), bT.Fire, bT, table.unpack(bU, 1, bU.n))
								return ok
							end
							local bU = a3.FindRemote(bS)
							if bU then
								return (a3.Dispatch(bU, ...))
							end
							bR("Warp:" .. _ts(bS))
							return _F
						end
						function a3.Invoke(bS, ...)
							local bT = a3.FindRemote(bS)
							if not bT or not bT:IsA("RemoteFunction") then
								bR(bS)
								return _F, nil
							end
							return a3.Dispatch(bT, ...)
						end
						function a3.FireRateLimited(bS, bT, ...)
							local bU = bB()
							local bV = bK[bS] or 0
							if (bU - bV) < (_tn(bT) or 0.1) then
								return _F, "rate_limited"
							end
							bK[bS] = bU
							return a3.Fire(bS, ...)
						end
						function a3.SendCombatM1()
							local bS = a3.GetWarpChannel("Warp")
							if bS then
								return bs("WarpCombatM1", bS.Fire, bS, "Combat", "M1")
							end
							return a3.FireWarp("Combat", "M1")
						end
						function a3.SendCombatM2()
							local bS = a3.GetWarpChannel("Warp")
							if bS then
								return bs("WarpCombatM2", bS.Fire, bS, "Combat", "M2")
							end
							return a3.FireWarp("Combat", "M2")
						end
						function a3.SendParry()
							local ok = a3.FireWarp("Combat", "Parry")
							return ok
						end
						function a3.SendBlock(bS)
							local bT = bS == _T
							local ok = a3.FireWarp("Block", bT)
							if not ok then
								ok = a3.FireWarp("Combat", "Block", bT)
							end
							return ok
						end
						function a3.SendDash(bS)
							local bT = _ts(bS or "Back")
							return a3.FireWarp("Dash", bT)
						end
						function a3.SendPickedWeight(bS)
							local bT = _tn(bS) or 3
							local bU = a3.GetWarpChannel("Warp") or a3.GetWarpChannel("Training")
							if bU then
								return bs("WarpPickedWeight", bU.Fire, bU, _T, "PickedWeight", bT)
							end
							return a3.Fire("PickedWeight", bT)
						end
						function a3.SendRoadwork(bS)
							return a3.FireWarp("Roadwork", _ts(bS or aZ.RoadworkKind or "Long"))
						end
						function a3.SendBuyItem(bS)
							return a3.FireWarp("BuyItem", _ts(bS or "Boxing Gloves"))
						end
						function a3.SendRerollJob()
							return a3.FireWarp("RerollJob")
						end
						function a3.SendBankDeposit(bS)
							local bT = _mf(_tn(bS) or 0)
							if bT <= 0 then
								return _F
							end
							local bU = a3.Fire("Bank", "deposit", bT)
							if not bU then
								bU = a3.Fire("Deposit", bT)
							end
							return bU
						end
						function a3.SendBankWithdraw(bS)
							local bT = _mf(_tn(bS) or 0)
							if bT <= 0 then
								return _F
							end
							local bU = a3.Fire("Bank", "withdraw", bT)
							if not bU then
								bU = a3.Fire("Withdraw", bT)
							end
							return bU
						end
						function a3.SendDialogueAction(bS, bT)
							local bU = _ts(bS or "Stop")
							local bV = a3.GetWarpChannel("Dialogue") or a3.GetWarpChannel("NPC")
							if bV then
								if bT ~= nil then
									return bs("DialogueAction", bV.Fire, bV, _T, bU, bT)
								end
								return bs("DialogueAction", bV.Fire, bV, _T, bU)
							end
							return _F
						end
						function a3.ClearMissingWarnings()
							table.clear(bL)
						end
						function a3.GetObjectPos(bS)
							if _tf(bS) == "Vector3" then
								return bS
							elseif _tf(bS) == "CFrame" then
								return bS.Position
							elseif _tf(bS) ~= "Instance" then
								return nil
							end
							local bT = bS
							if bT:IsA("Player") then
								bT = bE(bT)
								if not bT then
									return nil
								end
							end
							if bT:IsA("BasePart") then
								return bT.Position
							elseif bT:IsA("Model") then
								local ok, bU = _pc(bT.GetPivot, bT)
								if ok and bU and bU.Position then
									return bU.Position
								end
								local bV = bT.PrimaryPart or bT:FindFirstChildWhichIsA("BasePart", _T)
								return bV and bV.Position or nil
							elseif bT:IsA("Attachment") then
								return bT.WorldPosition
							end
							local bU = bT:FindFirstChildWhichIsA("BasePart", _T)
							return bU and bU.Position or nil
						end
						function a3.ZeroVelocitySafe(bS)
							if _tf(bS) ~= "Instance" or not bS:IsA("BasePart") then
								return _F
							end
							local bT = _pc(function()
								bS.AssemblyLinearVelocity = _V3.zero
							end)
							local bU = _pc(function()
								bS.AssemblyAngularVelocity = _V3.zero
							end)
							return bT or bU
						end
						function a3.TouchPart(bS, bT)
							local bU = bE(bq)
							local bV = bD(bU, "HumanoidRootPart", _F)
							if not bV then
								return _F
							end
							local bW = nil
							if _tf(bS) == "Instance" then
								bW = bS:IsA("BasePart") and bS or bS:FindFirstChildWhichIsA("BasePart", _T)
							end
							if not bW then
								return _F
							end
							local bX = bF.Resolve("firetouchinterest")
							if type(bX) ~= "function" then
								return _F
							end
							local bY = _pc(bX, bV, bW, 0)
							local bZ = _mc(_tn(bT) or 0.03, 0.01, 0.5)
							_tkw(bZ)
							local b0 = _pc(bX, bV, bW, 1)
							return bY and b0
						end
						function a3.FireClickDetector(bS)
							if _tf(bS) ~= "Instance" then
								return _F
							end
							local cd = bS:IsA("ClickDetector") and bS or bS:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local bT = bF.Resolve("fireclickdetector")
							if type(bT) ~= "function" then
								return _F
							end
							return (_pc(bT, cd))
						end
						function a3.FireProximityPrompt(bS)
							if _tf(bS) ~= "Instance" then
								return _F
							end
							local bT = bS:IsA("ProximityPrompt") and bS
								or bS:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bT then
								return _F
							end
							local bU = bF.Resolve("fireproximityprompt")
							if type(bU) ~= "function" then
								return _F
							end
							return (_pc(bU, bT))
						end
						function a3.FireGuiButton(bS)
							if _tf(bS) ~= "Instance" or not bS:IsA("GuiButton") then
								return _F
							end
							local bT = bF.Resolve("firesignal")
							if type(bT) ~= "function" then
								return _F
							end
							local bU = _pc(function()
								if bS.MouseButton1Click then
									bT(bS.MouseButton1Click)
								end
							end)
							local bV = _pc(function()
								if bS.Activated then
									bT(bS.Activated)
								end
							end)
							return bU or bV
						end
						function a3.TriggerInteractable(bS)
							if _tf(bS) ~= "Instance" then
								return _F
							end
							if a3.FireProximityPrompt(bS) then
								return _T
							end
							if a3.FireClickDetector(bS) then
								return _T
							end
							return a3.TouchPart(bS, 0.05)
						end
						if ba then
							local bS, bT = _pc(function()
								return bD(ba, "Events", _F)
							end)
							if bS and bT then
								_pc(function()
									bz(
										"RemotesExt_EvAdded",
										bT.DescendantAdded:Connect(function(bU)
											a3.RegisterRemote(bU)
										end)
									)
								end)
							end
							_pc(function()
								bz(
									"RemotesExt_RsAdded",
									ba.DescendantAdded:Connect(function(bU)
										if bP(bU) then
											a3.RegisterRemote(bU)
										end
									end)
								)
							end)
						end
						aV.findRemote = a3.FindRemote
						aV.fireRemote = function(bS, ...)
							return a3.Fire(bS, ...)
						end
					end
					do
						local bF = a4.Exec
						local bG = {
							NamecallInstalled = _F,
							OrigNamecall = nil,
							FunctionHooks = {},
							DisabledConnections = {},
							BypassLogs = {},
							NamecallHandlers = {},
							SpeedModuleHooked = _F,
							SpeedModuleRef = nil,
							OrigGetRunningSpeed = nil,
							OrigGetDefaultSpeed = nil,
							SpeedBypassHooked = _F,
							OrigSpeedFn = nil,
						}
						local function bH(bI, bJ)
							if #bG.BypassLogs >= 200 then
								_trm(bG.BypassLogs, 1)
							end
							_tin(bG.BypassLogs, _sf("[%.2f][%s] %s", bB(), _ts(bI), _ts(bJ)))
						end
						function a4.GetBypassLogs()
							return bG.BypassLogs
						end
						function a4.ClearBypassLogs()
							table.clear(bG.BypassLogs)
						end
						function a4.GetHookSummary()
							local bI = 0
							for _ in _pr(bG.FunctionHooks) do
								bI += 1
							end
							local bJ = 0
							for _ in _pr(bG.DisabledConnections) do
								bJ += 1
							end
							return {
								namecall = bG.NamecallInstalled,
								speedModule = bG.SpeedModuleHooked,
								functionHooks = bI,
								disabledConnTags = bJ,
								logCount = #bG.BypassLogs,
							}
						end
						function a4.CheckCallerSafe()
							local fn = bF.Resolve("checkcaller")
							if type(fn) == "function" then
								local ok, bI = _pc(fn)
								if ok then
									return bI == _T
								end
							end
							return _F
						end
						function a4.GetNamecallMethodSafe()
							local fn = bF.Resolve("getnamecallmethod")
							if type(fn) == "function" then
								local ok, bI = _pc(fn)
								if ok and type(bI) == "string" then
									return bI
								end
							end
							return ""
						end
						function a4.WrapCClosure(fn)
							local bI = bF.Resolve("newcclosure")
							if type(bI) == "function" then
								local ok, bJ = _pc(bI, fn)
								if ok and type(bJ) == "function" then
									return bJ
								end
							end
							return fn
						end
						function a4.RegisterNamecallHandler(bI, fn)
							if type(bI) == "string" and type(fn) == "function" then
								bG.NamecallHandlers[bI] = fn
							end
						end
						function a4.UnregisterNamecallHandler(bI)
							bG.NamecallHandlers[bI] = nil
						end
						function a4.InstallNamecallHook()
							if bG.NamecallInstalled then
								return _T
							end
							local bI = bF.Resolve("hookmetamethod")
							local bJ = bF.Resolve("getnamecallmethod")
							if type(bI) ~= "function" or type(bJ) ~= "function" then
								bH("Namecall", "executor missing hookmetamethod/getnamecallmethod")
								return _F
							end
							local bK = bF.Resolve("checkcaller")
							local bL = nil
							local function bM(self, ...)
								local bN = bJ()
								local bO = type(bK) == "function" and bK() == _T
								if aZ.AntiKick and not bO and self == bq then
									if _ts(bN):lower() == "kick" then
										bH("AntiKick", "Blocked LocalPlayer:Kick()")
										return nil
									end
								end
								if not bO and (bN == "InvokeServer" or bN == "FireServer") then
									if bt("ryu_remote_spy", _F) or aZ.RemoteSpyEnabled then
										if _tf(self) == "Instance" then
											local bP = a3.GetTrafficLog()
											if #bP < 250 then
												_tin(
													bP,
													{
														ts = bB(),
														dir = "GAME_OUT",
														name = self.Name,
														path = self:GetFullName(),
														method = bN,
														args = { ... },
													}
												)
											end
										end
									end
								end
								for _, bP in _pr(bG.NamecallHandlers) do
									local bQ, bR, r1, r2, r3 = _pc(bP, self, bN, bO, ...)
									if bQ and bR == _T then
										return r1, r2, r3
									end
								end
								return bL(self, ...)
							end
							local ok, bN = _pc(bI, game, "__namecall", a4.WrapCClosure(bM))
							if ok and type(bN) == "function" then
								bL = bN
								bG.OrigNamecall = bN
								bG.NamecallInstalled = _T
								aZ.HookInstalled = _T
								local bO = bC()
								bO.RyujinNamecallHooked = _T
								bH("Namecall", "Installed unified __namecall hook")
								return _T
							end
							bH("Namecall", "Failed to install __namecall hook")
							return _F
						end
						function a4.UninstallNamecallHook()
							if not bG.NamecallInstalled or not bG.OrigNamecall then
								return _F
							end
							local bI = bF.Resolve("hookmetamethod")
							if type(bI) == "function" then
								_pc(bI, game, "__namecall", bG.OrigNamecall)
							end
							bG.NamecallInstalled = _F
							bG.OrigNamecall = nil
							aZ.HookInstalled = _F
							local bJ = bC()
							bJ.RyujinNamecallHooked = nil
							bH("Namecall", "Restored original __namecall")
							return _T
						end
						function a4.HookFunctionSafe(bI, bJ, bK)
							if type(bJ) ~= "function" or type(bK) ~= "function" then
								return _F, nil
							end
							if bG.FunctionHooks[bI] then
								return _T, bG.FunctionHooks[bI].orig
							end
							local hf = bF.Resolve("hookfunction")
							if type(hf) ~= "function" then
								return _F, nil
							end
							local bL = a4.WrapCClosure(bK)
							local ok, bM = _pc(hf, bJ, bL)
							if ok and type(bM) == "function" then
								bG.FunctionHooks[bI] = { target = bJ, orig = bM, replacement = bL }
								bH("HookFn", "Hooked " .. _ts(bI))
								return _T, bM
							end
							return _F, nil
						end
						function a4.RestoreFunctionSafe(bI)
							local bJ = bG.FunctionHooks[bI]
							if not bJ then
								return _F
							end
							local bK = bF.Resolve("restorefunction")
							local hf = bF.Resolve("hookfunction")
							if type(bK) == "function" then
								_pc(bK, bJ.target)
							elseif type(hf) == "function" and type(bJ.orig) == "function" then
								_pc(hf, bJ.target, bJ.orig)
							end
							bG.FunctionHooks[bI] = nil
							bH("HookFn", "Restored " .. _ts(bI))
							return _T
						end
						function a4.RestoreAllFunctionHooks()
							local bI = {}
							for k in _pr(bG.FunctionHooks) do
								_tin(bI, k)
							end
							for _, k in _ip(bI) do
								a4.RestoreFunctionSafe(k)
							end
						end
						function a4.ScanGC(bI, bJ)
							local bK = bF.Resolve("getgc")
							if type(bK) ~= "function" or type(bI) ~= "function" then
								return {}
							end
							local ok, bL = _pc(bK, _T)
							if not ok or type(bL) ~= "table" then
								return {}
							end
							local bM = _mc(_tn(bJ) or 32, 1, 128)
							local bN = {}
							local bO = _mn(#bL, 40000)
							for i = 1, bO do
								local bP = bL[i]
								local bQ, bR = _pc(bI, bP)
								if bQ and bR == _T then
									_tin(bN, bP)
									if #bN >= bM then
										break
									end
								end
								if i % 3000 == 0 then
									_tkw()
								end
							end
							return bN
						end
						local function bI(bJ)
							if not bJ then
								return 1
							end
							local bK = 1
							local bL = nil
							local bM, bN = _pc(function()
								return bJ:GetAttribute("WeightMultiplier") or bJ:GetAttribute("SpeedMultiplier")
							end)
							if bM and type(bN) == "number" and bN > 0 and bN < 1 then
								bK = bN
							end
							return bK
						end
						function a4.FindSpeedModule()
							if bG.SpeedModuleRef and type(bG.SpeedModuleRef) == "table" then
								if
									type(bG.SpeedModuleRef.GetRunningSpeed) == "function"
									and type(bG.SpeedModuleRef.getDefaultSpeed) == "function"
								then
									return bG.SpeedModuleRef
								end
							end
							local bJ = {}
							if ba then
								_tin(bJ, ba)
							end
							local ps = bD(bq, "PlayerScripts", _F)
							if ps then
								_tin(bJ, ps)
							end
							for _, bK in _ip(bJ) do
								local bL, bM = _pc(bK.GetDescendants, bK)
								if bL and type(bM) == "table" then
									for _, bN in _ip(bM) do
										if bN:IsA("ModuleScript") then
											local bO = bN.Name:lower()
											if
												bO:find("move", 1, _T)
												or bO:find("speed", 1, _T)
												or bO:find("char", 1, _T)
											then
												local bP, bQ = _pc(require, bN)
												if
													bP
													and type(bQ) == "table"
													and type(bQ.GetRunningSpeed) == "function"
													and type(bQ.getDefaultSpeed) == "function"
												then
													bG.SpeedModuleRef = bQ
													return bQ
												end
											end
										end
									end
								end
							end
							local bK = a4.ScanGC(function(bL)
								if type(bL) == "table" then
									local bM = _rg(bL, "GetRunningSpeed")
									local bN = _rg(bL, "getDefaultSpeed")
									if type(bM) == "function" and type(bN) == "function" then
										return _T
									end
								end
								return _F
							end, 2)
							if bK[1] then
								bG.SpeedModuleRef = bK[1]
								return bK[1]
							end
							return nil
						end
						function a4.SyncSpeedModuleHook(bJ)
							local bK = a4.FindSpeedModule()
							if not bK then
								return _F
							end
							local bL = bJ == _T
								or aZ.WalkSpeedEnforce == _T
								or aZ.NoWeightSlowdown == _T
								or bt("ryu_speed_hook", _F) == _T
							if bL and not bG.SpeedModuleHooked then
								bG.OrigGetRunningSpeed = bK.GetRunningSpeed
								bG.OrigGetDefaultSpeed = bK.getDefaultSpeed
								local bM = bG.OrigGetRunningSpeed
								local bN = bG.OrigGetDefaultSpeed
								bK.GetRunningSpeed = function(bO, ...)
									local bP = bE(bq)
									if bO == bP then
										if aZ.WalkSpeedEnforce then
											return _tn(aZ.WalkSpeed) or 32
										end
										if aZ.NoWeightSlowdown then
											local bQ, bR = _pc(bM, bO, ...)
											if bQ and type(bR) == "number" then
												local bS = bI(bO)
												if bS > 0 and bS < 1 then
													return bR / bS
												end
												return _mx(bR, 22)
											end
										end
									end
									return bM(bO, ...)
								end
								bK.getDefaultSpeed = function(bO, ...)
									local bP = bE(bq)
									if bO == bP then
										if aZ.WalkSpeedEnforce then
											return _tn(aZ.WalkSpeed) or 32
										end
										if aZ.NoWeightSlowdown then
											local bQ, bR = _pc(bN, bO, ...)
											if bQ and type(bR) == "number" then
												local bS = bI(bO)
												if bS > 0 and bS < 1 then
													return bR / bS
												end
												return _mx(bR, 16)
											end
										end
									end
									return bN(bO, ...)
								end
								bG.SpeedModuleHooked = _T
								bH("SpeedHook", "Patched GetRunningSpeed / getDefaultSpeed")
								return _T
							elseif not bL and bG.SpeedModuleHooked then
								if bG.OrigGetRunningSpeed then
									bK.GetRunningSpeed = bG.OrigGetRunningSpeed
								end
								if bG.OrigGetDefaultSpeed then
									bK.getDefaultSpeed = bG.OrigGetDefaultSpeed
								end
								bG.SpeedModuleHooked = _F
								bG.OrigGetRunningSpeed = nil
								bG.OrigGetDefaultSpeed = nil
								bH("SpeedHook", "Restored original speed functions")
								return _T
							end
							return bG.SpeedModuleHooked
						end
						function a4.DisableConnections(bJ, bK)
							local bL = bF.Resolve("getconnections")
							if type(bL) ~= "function" or bK == nil then
								return 0
							end
							local ok, bM = _pc(bL, bK)
							if not ok or type(bM) ~= "table" then
								return 0
							end
							bG.DisabledConnections[bJ] = bG.DisabledConnections[bJ] or {}
							local bN = 0
							for _, bO in _ip(bM) do
								if bO and type(bO.Disable) == "function" then
									local bP = _pc(function()
										bO:Disable()
									end)
									if bP then
										_tin(bG.DisabledConnections[bJ], bO)
										bN += 1
									end
								end
							end
							if bN > 0 then
								bH("Connections", _sf("Disabled %d connection(s) for %s", bN, _ts(bJ)))
							end
							return bN
						end
						function a4.RestoreConnections(bJ)
							local bK = bG.DisabledConnections[bJ]
							if not bK then
								return 0
							end
							local bL = 0
							for _, bM in _ip(bK) do
								if bM and type(bM.Enable) == "function" then
									local bN = _pc(function()
										bM:Enable()
									end)
									if bN then
										bL += 1
									end
								end
							end
							bG.DisabledConnections[bJ] = nil
							return bL
						end
						function a4.RestoreAllConnections()
							local bJ = {}
							for bK in _pr(bG.DisabledConnections) do
								_tin(bJ, bK)
							end
							for _, bK in _ip(bJ) do
								a4.RestoreConnections(bK)
							end
						end
						function a4.SafeRequire(bJ)
							if _tf(bJ) ~= "Instance" or not bJ:IsA("ModuleScript") then
								return _F, nil
							end
							local ok, bK = _pc(require, bJ)
							return ok, bK
						end
						function a4.CleanupAll()
							_pc(a4.SyncSpeedModuleHook, _F)
							_pc(a4.UninstallNamecallHook)
							_pc(a4.RestoreAllFunctionHooks)
							_pc(a4.RestoreAllConnections)
						end
						aV.installHooks = function()
							return a4.InstallNamecallHook()
						end
					end
					do
						local bF = {}
						local bG = {
							LastCounterAt = aV.LastCounterAt or 0,
							LastOffenseAt = 0,
							LastThreatTarget = nil,
							LastThreatDist = math.huge,
							LastThreatAttacking = _F,
							CountersLanded = 0,
							EvadesTriggered = 0,
							StrikesSent = 0,
							ActiveToolConn = nil,
							ActiveStateConn = nil,
							LastObservedTool = nil,
							LastToolActivatedAt = 0,
							LastHumanoidState = nil,
						}
						function bF.GetCharacter(bH)
							return bE(bH or bq)
						end
						function bF.GetRoot(bH)
							local bI = bF.GetCharacter(bH)
							return bD(bI, "HumanoidRootPart", _F)
						end
						function bF.GetHumanoid(bH)
							local bI = bF.GetCharacter(bH)
							if not bI then
								return nil
							end
							local ok, bJ = _pc(function()
								return bI:FindFirstChildOfClass("Humanoid")
							end)
							if ok then
								return bJ
							end
							return nil
						end
						function bF.GetAnimator(bH)
							local bI = bF.GetHumanoid(bH)
							if not bI then
								return nil
							end
							local ok, bJ = _pc(function()
								return bI:FindFirstChildOfClass("Animator")
							end)
							if ok then
								return bJ
							end
							return nil
						end
						function bF.WatchLocalChatted(bH)
							if not bq or type(bH) ~= "function" then
								return nil
							end
							local bI, bJ = _pc(function()
								return bq.Chatted
							end)
							if not bI or not bJ then
								return nil
							end
							return bz(
								"Ryujin_LocalChatted",
								bJ:Connect(function(bK, bL)
									if S.Unloaded or (aW and aW.Unloaded) then
										return
									end
									bs("LocalChatted", bH, bK, bL)
								end)
							)
						end
						function bF.BindHumanoidStateWatcher(bH)
							bA("Ryujin_HumState")
							if not bH then
								return nil
							end
							local bI, bJ = _pc(function()
								return bH.StateChanged
							end)
							if not bI or not bJ then
								return nil
							end
							return bz(
								"Ryujin_HumState",
								bJ:Connect(function(_, bK)
									if S.Unloaded or (aW and aW.Unloaded) then
										return
									end
									bG.LastHumanoidState = bK
								end)
							)
						end
						function bF.BindToolActivatedWatcher(bH)
							bA("Ryujin_ToolActivated")
							if not bH then
								bG.LastObservedTool = nil
								return nil
							end
							bG.LastObservedTool = bH
							local bI, bJ = _pc(function()
								return bH.Activated
							end)
							if not bI or not bJ then
								return nil
							end
							return bz(
								"Ryujin_ToolActivated",
								bJ:Connect(function()
									if S.Unloaded or (aW and aW.Unloaded) then
										return
									end
									bG.LastToolActivatedAt = bB()
								end)
							)
						end
						function bF.RefreshCharacterWatchers()
							local bH = bF.GetCharacter(bq)
							local bI = bF.GetHumanoid(bq)
							if bI then
								bF.BindHumanoidStateWatcher(bI)
							end
							if bH then
								local bJ, bK = _pc(function()
									return bH:FindFirstChildOfClass("Tool")
								end)
								if bJ and bK then
									bF.BindToolActivatedWatcher(bK)
								end
								bz(
									"Ryujin_CharToolAdd",
									bH.ChildAdded:Connect(function(bL)
										if not S.Unloaded and bL:IsA("Tool") then
											bF.BindToolActivatedWatcher(bL)
										end
									end)
								)
								bz(
									"Ryujin_CharToolRem",
									bH.ChildRemoved:Connect(function(bL)
										if bL == bG.LastObservedTool then
											bA("Ryujin_ToolActivated")
											bG.LastObservedTool = nil
										end
									end)
								)
							end
						end
						function bF.IsBusyTraining()
							return aZ.AutoTraining == _T
								or aZ.AutoRoadwork == _T
								or aZ.AutoBag == _T
								or aZ.AutoJob == _T
								or bt("ryu_autotrain", _F) == _T
								or bt("ryu_autoroadwork", _F) == _T
								or bt("ryu_autobag", _F) == _T
								or bt("ryu_autojob", _F) == _T
						end
						function bF.GetNPCName(bH)
							if _tf(bH) ~= "Instance" then
								return nil
							end
							local ok, bI = _pc(function()
								return bH:GetAttribute("NPCID") or bH:GetAttribute("NpcName") or bH.Name
							end)
							if ok then
								return bI
							end
							return nil
						end
						local bH = {
							"punch",
							"kick",
							"swing",
							"slash",
							"jab",
							"hook",
							"uppercut",
							"heavy",
							"m1",
							"m2",
							"attack",
							"strike",
						}
						local function bI(bJ)
							if not bJ then
								return _F
							end
							local bK, bL = _pc(function()
								local bM = bJ.Animation
								if not bM then
									return _F
								end
								local bN = _ts(bM.Name or ""):lower()
								for _, kw in _ip(bH) do
									if bN:find(kw, 1, _T) then
										return _T
									end
								end
								return bJ.Priority == Enum.AnimationPriority.Action
									or bJ.Priority == Enum.AnimationPriority.Action2
									or bJ.Priority == Enum.AnimationPriority.Action3
							end)
							return bK and bL == _T
						end
						function bG.EvaluateThreat(bJ)
							local bK = bF.GetRoot(bq)
							if not bK or not a_ then
								bG.LastThreatTarget = nil
								bG.LastThreatDist = math.huge
								bG.LastThreatAttacking = _F
								return nil
							end
							local bL = _tn(bJ) or _tn(bt("ryu_combat_range", 14)) or 14
							local bM = bt("ryu_anim_parry_scan", _T) ~= _F
							local bN = nil
							local bO = bL + 0.001
							for _, bP in _ip(a_:GetPlayers()) do
								if bP ~= bq then
									local bQ = bF.GetCharacter(bP)
									local bR = bD(bQ, "HumanoidRootPart", _F)
									local bS = bQ
											and _pc(function()
												return bQ:FindFirstChildOfClass("Humanoid")
											end)
											and bQ:FindFirstChildOfClass("Humanoid")
										or nil
									if bR and bS and bS.Health > 0 then
										local bT = (bR.Position - bK.Position).Magnitude
										if bT <= bO then
											local bU = _F
											local bV = _F
											_pc(function()
												bU = bQ:GetAttribute("Attacking") == _T
													or bQ:GetAttribute("Swing") == _T
													or bQ:GetAttribute("HeavyAttack") == _T
												bV = bQ:GetAttribute("Blocking") == _T
													or bQ:GetAttribute("Parrying") == _T
											end)
											if not bU and bM then
												local bW = bF.GetAnimator(bP)
												if bW then
													local bX, bY = _pc(bW.GetPlayingAnimationTracks, bW)
													if bX and type(bY) == "table" then
														for _, bZ in _ip(bY) do
															if bI(bZ) then
																bU = _T
																break
															end
														end
													end
												end
											end
											if bU or bT < bO then
												bO = bT
												bN = {
													player = bP,
													character = bQ,
													root = bR,
													humanoid = bS,
													distance = bT,
													isAttacking = bU,
													isBlocking = bV,
													name = bP.DisplayName or bP.Name,
												}
											end
										end
									end
								end
							end
							if bN then
								bG.LastThreatTarget = bN.name
								bG.LastThreatDist = bN.distance
								bG.LastThreatAttacking = bN.isAttacking
							else
								bG.LastThreatTarget = nil
								bG.LastThreatDist = math.huge
								bG.LastThreatAttacking = _F
							end
							return bN
						end
						function bG.ExecuteCounterDefense(bJ)
							if not bJ or not bJ.isAttacking then
								return _F
							end
							local bK = bB()
							local bL = _mx(_tn(bt("ryu_counter_cooldown", 0.45)) or 0.45, 0.15)
							if (bK - bG.LastCounterAt) < bL then
								return _F
							end
							bG.LastCounterAt = bK
							aV.LastCounterAt = bK
							local bM = aZ.DashFirst == _T or bt("ryu_dash_first", _F) == _T
							local bN = aZ.AltEvade == _T or bt("ryu_alt_evade", _F) == _T
							local bO = _mc(_tn(aZ.ParryChance or bt("ryu_parry_chance", 85)) or 85, 0, 100)
							if bM then
								a3.SendDash("Back")
								bG.EvadesTriggered += 1
							end
							if math.random(1, 100) <= bO then
								a3.SendParry()
								a3.SendBlock(_T)
								bG.CountersLanded += 1
								_tkd(0.2, function()
									if not S.Unloaded and not (aW and aW.Unloaded) then
										a3.SendBlock(_F)
									end
								end)
								return _T
							elseif bN then
								a3.SendDash("Back")
								bG.EvadesTriggered += 1
								return _T
							end
							return _F
						end
						function bG.ExecuteOffenseStep()
							local bJ = bt("ryu_auto_m1", _F) == _T
							local bK = bt("ryu_auto_m2_guardbreak", _F) == _T
							if not bJ and not bK then
								return _F
							end
							if bF.IsBusyTraining() then
								return _F
							end
							local bL = bB()
							if (bL - bG.LastOffenseAt) < 0.28 then
								return _F
							end
							local bM = _tn(a5.Stats and a5.Stats.ReadStamina()) or 100
							local bN = _tn(a5.Stats and a5.Stats.ReadMaxStamina()) or 100
							local bO = bN > 0 and (bM / bN) * 100 or bM
							local bP = _tn(bt("ryu_combat_min_stam", 15)) or 15
							if bO < bP then
								return _F
							end
							local bQ = _tn(bt("ryu_combat_range", 14)) or 14
							local bR = bG.EvaluateThreat(bQ)
							if not bR or bR.distance > _mn(bQ, 10) then
								return _F
							end
							bG.LastOffenseAt = bL
							if bK and bR.isBlocking then
								a3.SendCombatM2()
								bG.StrikesSent += 1
								return _T
							elseif bJ then
								a3.SendCombatM1()
								bG.StrikesSent += 1
								return _T
							end
							return _F
						end
						function bG.ResetCounters()
							bG.CountersLanded = 0
							bG.EvadesTriggered = 0
							bG.StrikesSent = 0
						end
						function bG.GetSnapshot()
							local bJ = bF.GetCharacter(bq)
							local bK = bF.GetHumanoid(bq)
							local hp = bK and _mf(bK.Health) or 0
							local bL = bK and _mf(bK.MaxHealth) or 0
							local bM = _F
							local bN = _F
							if bJ then
								_pc(function()
									bM = bJ:GetAttribute("Blocking") == _T
									bN = bJ:GetAttribute("Stunned") == _T or bJ:GetAttribute("Ragdoll") == _T
								end)
							end
							return {
								hp = hp,
								maxHp = bL,
								blocking = bM,
								stunned = bN,
								threatTarget = bG.LastThreatTarget,
								threatDist = bG.LastThreatDist,
								threatAttacking = bG.LastThreatAttacking,
								countersLanded = bG.CountersLanded,
								evadesTriggered = bG.EvadesTriggered,
								strikesSent = bG.StrikesSent,
								lastTool = bG.LastObservedTool and bG.LastObservedTool.Name or "None",
							}
						end
						if bq then
							_tks(function()
								bs("InitCharWatchers", bF.RefreshCharacterWatchers)
							end)
							_pc(function()
								bz(
									"Ryujin_CharAddedWatch",
									bq.CharacterAdded:Connect(function()
										if S.Unloaded then
											return
										end
										task.defer(function()
											bs("RebindCharWatchers", bF.RefreshCharacterWatchers)
										end)
									end)
								)
							end)
							bF.WatchLocalChatted(function(bJ)
								if type(bJ) ~= "string" then
									return
								end
								if bJ:lower() == "/ryustats" and a5.Stats then
									local bK = a5.Stats.FormatSummaryLines()
									br("Ryujin Stats", _tcc(bK, " | "), 5, "Info")
								end
							end)
						end
						a5.Char = bF
						a5.Combat = bG
					end
					do
						local bF = a4.Exec
						local bG = {}
						local bH = {}
						local bI = ""
						local bJ = {}
						local bK = 40
						local bL = {
							"Strength",
							"Durability",
							"Agility",
							"Speed",
							"Stamina",
							"StrikingPower",
							"Muscle",
							"UpperMuscle",
							"LowerMuscle",
							"Endurance",
						}
						local bM = { FiveXPBoost = 4.0, DoubleXP = 1.0, XPBoost2x = 1.0, VIP = 0.25 }
						function bG.Read(bN, bO)
							local bP = type(bN) == "table" and bN or { bN }
							local bQ = bE(bq)
							for _, bR in _ip(bP) do
								if bq then
									local bS, bT = _pc(bq.GetAttribute, bq, bR)
									if bS and bT ~= nil then
										return bT
									end
								end
								if bQ then
									local bS, bT = _pc(bQ.GetAttribute, bQ, bR)
									if bS and bT ~= nil then
										return bT
									end
								end
								if bq then
									for _, bS in _ip({ "Statistics", "leaderstats", "Data", "Stats", "Values" }) do
										local bT = bD(bq, bS, _F)
										if bT then
											local bU = bD(bT, bR, _T)
											if bU and bU:IsA("ValueBase") then
												return bU.Value
											end
										end
									end
								end
							end
							return bO
						end
						function bG.ReadTotalPower()
							local bN = _tn(bG.Read({ "TotalPower", "total_power", "TotalPowerNumber" }, nil))
							if bN and bN > 0 then
								return bN
							end
							if bq then
								local bO = bD(bq, "Statistics", _F)
								if bO then
									local bP = 0
									local bQ = _F
									for _, bR in _ip(bL) do
										local bS = bD(bO, bR, _F)
										if bS and bS:IsA("ValueBase") then
											local n = _tn(bS.Value)
											if n then
												bP += n
												bQ = _T
											end
										end
									end
									if bQ then
										return _mf(bP)
									end
								end
							end
							return 0
						end
						function bG.ReadHunger()
							local bN = _tn(bG.Read({ "Hunger", "hunger" }, 100))
							return bN or 100
						end
						function bG.ReadFatigue()
							local bN = _tn(bG.Read({ "Fatigue", "fatigue" }, 0))
							return bN or 0
						end
						function bG.ReadStamina()
							local bN = _tn(bG.Read({ "Stamina", "stamina" }, 100))
							return bN or 100
						end
						function bG.ReadMaxStamina()
							local bN = _tn(bG.Read({ "MaxStamina", "max_stamina" }, 100))
							return bN or 100
						end
						function bG.ComputeXPBoost()
							local bN = bG.Read({ "XPBoost", "xp_boost" }, nil)
							if bN ~= nil then
								if type(bN) == "number" then
									return _sf("x%.2f", bN)
								end
								return _ts(bN)
							end
							local bO = 0
							if bq then
								for bP, bQ in _pr(bM) do
									local bR, bS = _pc(bq.GetAttribute, bq, bP)
									if bR and bS ~= nil and bS ~= _F then
										bO += bQ
									end
								end
							end
							local bP = 1 + bO
							local bQ = bE(bq)
							if bQ then
								local bR, bS = _pc(bQ.GetAttribute, bQ, "StyleXPBoost")
								if bR and bS then
									bP *= 1.1
								end
							end
							local bR = os.date("!*t", os.time()).wday
							if bR == 1 or bR == 7 then
								bP *= 1.25
							end
							if workspace then
								local bS, bT = _pc(workspace.GetAttribute, workspace, "ChristmasXPBoost")
								if bS and bT then
									bP *= 1.5
								end
								local bU, bV = _pc(workspace.GetAttribute, workspace, "RamadanXPBoost")
								if bU and bV then
									bP *= 1.15
								end
							end
							return _sf("x%.2f", bP)
						end
						function bG.FormatUptime(bN)
							local bO = _tn(aZ.StartTime) or os.clock()
							local bP = _mx(_mf(os.clock() - bO), 0)
							local bQ = _mf(bP / 3600)
							local bR = _mf((bP % 3600) / 60)
							local bS = bP % 60
							if bN then
								if bQ > 0 then
									return _sf("%dh %02dm", bQ, bR)
								end
								return _sf("%dm %02ds", bR, bS)
							end
							if bQ > 0 then
								return _sf("%dh %dm up", bQ, bR)
							elseif bR > 0 then
								return _sf("%dm %ds up", bR, bS)
							end
							return _sf("%ds up", bS)
						end
						function bG.GetPotentialGrade(bN)
							local tp = _tn(bN) or 0
							if tp >= 10000 then
								return "S+"
							elseif tp >= 5000 then
								return "S"
							elseif tp >= 2500 then
								return "A"
							elseif tp >= 1000 then
								return "B"
							elseif tp >= 400 then
								return "C"
							elseif tp >= 150 then
								return "D"
							end
							return "E"
						end
						function bG.GetPingMs()
							if not bq then
								return 0
							end
							local ok, bN = _pc(function()
								if type(bq.GetNetworkPing) == "function" then
									return bq:GetNetworkPing()
								end
								return 0
							end)
							if ok and type(bN) == "number" then
								return _mx(_mf(bN * 1000 + 0.5), 0)
							end
							return 0
						end
						function bG.GetSnapshot()
							local tp = bG.ReadTotalPower()
							if aZ.StartPower == nil and tp > 0 then
								aZ.StartPower = tp
							end
							local bN = _tn(aZ.StartTime) or os.clock()
							local bO = _mx(os.clock() - bN, 1)
							local bP = aZ.StartPower and _mx(tp - aZ.StartPower, 0) or 0
							local bQ = bP / _mx(bO / 3600, 1 / 3600)
							local bR = _tn(bG.Read({ "Cash", "cash", "Wallet" }, 0)) or 0
							local bS = _tn(bG.Read({ "Bank", "bank", "Balance" }, 0)) or 0
							local bT = bG.ReadHunger()
							local bU = bG.ReadFatigue()
							local bV = bG.ReadStamina()
							local bW = bG.ReadMaxStamina()
							local mm = bG.Read({ "MuscleMemory", "muscle_mem" }, "--")
							local bX = bG.ComputeXPBoost()
							local bY = _ts(bG.Read({ "Style", "FightingStyle" }, "None"))
							local bZ = _ts(bG.Read({ "Clan" }, "None"))
							local b0 = _tn(bG.Read({ "Bounty", "gripBounty" }, 0)) or 0
							local b1 = bG.Read({ "Potential" }, nil) or bG.GetPotentialGrade(tp)
							local b2 = _tn(bG.Read({ "EmployeeLevel", "JobLevel" }, 0)) or 0
							return {
								TotalPower = tp,
								SessionGained = bP,
								PowerPerHour = bQ,
								ElapsedSeconds = bO,
								UptimeText = bG.FormatUptime(_T),
								MuscleMemory = mm,
								Wallet = bR,
								Bank = bS,
								Hunger = bT,
								Fatigue = bU,
								Stamina = bV,
								MaxStamina = bW,
								XPBoost = bX,
								Style = bY,
								Clan = bZ,
								Bounty = b0,
								Potential = _ts(b1),
								EmployeeLevel = b2,
								MemoryMb = bF.GetMemoryUsageMb(),
								PingMs = bG.GetPingMs(),
							}
						end
						function bG.RecordSample()
							local bN = bG.GetSnapshot()
							if #bJ >= bK then
								_trm(bJ, 1)
							end
							_tin(bJ, { ts = bB(), power = bN.TotalPower, wallet = bN.Wallet, bank = bN.Bank })
							return bN
						end
						function bG.GetRollingRatePerHour()
							if #bJ < 2 then
								local bN = bG.GetSnapshot()
								return bN.PowerPerHour
							end
							local bN = bJ[1]
							local bO = bJ[#bJ]
							local bP = _mx((bO.ts - bN.ts) / 3600, 1 / 3600)
							return _mx((bO.power - bN.power) / bP, 0)
						end
						function bG.ResetBaseline()
							aZ.StartTime = os.clock()
							aZ.StartPower = bG.ReadTotalPower()
							table.clear(bJ)
							bG.RecordSample()
						end
						function bG.FormatSummaryLines()
							local bN = bG.GetSnapshot()
							local bO = bG.GetRollingRatePerHour()
							return {
								_sf("Total Power: %.1f (Grade %s)", bN.TotalPower, bN.Potential),
								_sf("Muscle Memory: %s     XP Boost: %s", _ts(bN.MuscleMemory), _ts(bN.XPBoost)),
								_sf("Wallet: %.0f     Bank: %.0f", bN.Wallet, bN.Bank),
								_sf("Hunger: %.0f%%     Fatigue: %.0f%%", bN.Hunger, bN.Fatigue),
								_sf("Stamina: %.0f/%.0f     Style: %s", bN.Stamina, bN.MaxStamina, bN.Style),
								_sf(
									"Session Gained: %.1f     Power/Hour: %.1f (Rolling: %.1f)",
									bN.SessionGained,
									bN.PowerPerHour,
									bO
								),
							}
						end
						function bH.SendDiscordEmbed(bN, bO, bP, bQ, bR)
							if type(bN) ~= "string" or not bN:match("^https?://") then
								return _F, "Paste a valid webhook URL first"
							end
							if not bh then
								return _F, "HttpService unavailable"
							end
							local bS = {
								allowed_mentions = { parse = {} },
								embeds = {
									{
										title = _ts(bO or "Katalyst — Ryujin Status"),
										description = _ts(bP or ""),
										color = _tn(bR) or 5814783,
										fields = type(bQ) == "table" and bQ or nil,
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							local bT, bU = _pc(bh.JSONEncode, bh, bS)
							if not bT or type(bU) ~= "string" then
								return _F, "Failed to encode webhook payload"
							end
							local bV, bW = bF.SafeHttpRequest({
								Url = bN,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bU,
							})
							if not bV then
								return _F, "Executor HTTP request API unavailable"
							end
							if
								type(bW) == "table"
								and bW.StatusCode ~= nil
								and bW.StatusCode ~= 200
								and bW.StatusCode ~= 204
							then
								return _F, "HTTP " .. _ts(bW.StatusCode)
							end
							return _T, "Status sent"
						end
						function bH.SendStatus(bN, bO)
							local bP = _ts(aZ.WebhookURL or bt("ryu_webhook", "") or "")
							local bQ = bG.FormatSummaryLines()
							local ok, bR = bH.SendDiscordEmbed(bP, bO or "Katalyst — Ryujin Status", _tcc(bQ, "\n"))
							if bN then
								br("Webhook", bR, 3, ok and "Success" or "Error")
							end
							return ok, bR
						end
						function bH.FetchAnnouncements()
							local ok, bN = bF.SafeHttpGet(bI .. "/v1/announcements")
							if not ok or type(bN) ~= "string" or not bh then
								return {}
							end
							local bO, bP = _pc(bh.JSONDecode, bh, bN)
							if bO and type(bP) == "table" then
								return bP
							end
							return {}
						end
						function bH.PostZeroEvent(bN)
							if type(bN) ~= "table" or not bh then
								return _F
							end
							local bO, bP = _pc(bh.JSONEncode, bh, bN)
							if not bO then
								return _F
							end
							local ok, bQ = bF.SafeHttpRequest({
								Url = bI .. "/v1/event",
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bP,
							})
							if ok and type(bQ) == "table" then
								return bQ.StatusCode == 200 or bQ.StatusCode == nil
							end
							return _F
						end
						aV.readStat = bG.Read
						aV.getStatsSummary = bG.FormatSummaryLines
						aV.sendWebhookUpdate = function(bN)
							return bH.SendStatus(bN)
						end
						a5.Stats = bG
						a5.Webhook = bH
					end
					do
						local bF = aY.CombatTab
						local bG = aY.StatsTab
						local bH = a5.Char
						local bI = a5.Combat
						local bJ = a5.Stats
						local bK = a4.Exec
						local bL = {
							combatThreat = nil,
							combatCounters = nil,
							statsStamStyle = nil,
							statsClanBounty = nil,
							statsPerf = nil,
							hookSummary = nil,
						}
						if bF and bu("ryu_combat_range") then
							local bM = bF:AddGroupbox("Combat Automation & Targeting", "crosshair")
							bM:AddSlider("ryu_combat_range", {
								Text = "Detection & Counter Range",
								Description = "Studs around you scanned for incoming attacks",
								Default = 14,
								Min = 6,
								Max = 30,
								Decimals = 0,
								Callback = function(bN)
									aZ.CombatRange = _tn(bN) or 14
								end,
							})
							if bu("ryu_counter_cooldown") then
								bM:AddSlider("ryu_counter_cooldown", {
									Text = "Counter Cooldown (s)",
									Description = "Minimum delay between automatic parry/evade reactions",
									Default = 0.45,
									Min = 0.15,
									Max = 1.5,
									Decimals = 2,
									Callback = function(bN)
										aZ.CounterCooldown = _tn(bN) or 0.45
									end,
								})
							end
							if bu("ryu_anim_parry_scan") then
								bM:AddToggle("ryu_anim_parry_scan", {
									Text = "Animation Track Parry Scan",
									Description = "Also detects incoming punches/swings from animator tracks",
									Default = _T,
									Callback = function(bN)
										aZ.AnimParryScan = bN == _T
									end,
								})
							end
							if bu("ryu_auto_m1") then
								local bN = bM:AddToggle("ryu_auto_m1", {
									Text = "Auto M1 Combo",
									Description = "Fires M1 strikes through Warp when an opponent is in melee range",
									Default = _F,
									Callback = function(bO)
										aZ.AutoM1 = bO == _T
									end,
								})
								if aW and type(aW.BindKeybind) == "function" and bN and bN.Box then
									_pc(function()
										aW:BindKeybind(bN, {
											Default = nil,
											Mode = "Toggle",
											Callback = function()
												aZ.AutoM1 = bt("ryu_auto_m1", _F) == _T
											end,
										})
									end)
								end
							end
							if bu("ryu_auto_m2_guardbreak") then
								bM:AddToggle("ryu_auto_m2_guardbreak", {
									Text = "Auto M2 Guard Break",
									Description = "Uses M2 heavy strike automatically when nearby target is blocking",
									Default = _F,
									Callback = function(bN)
										aZ.AutoM2GuardBreak = bN == _T
									end,
								})
							end
							if bu("ryu_combat_min_stam") then
								bM:AddSlider("ryu_combat_min_stam", {
									Text = "Min Combat Stamina (%)",
									Description = "Pauses auto M1/M2 offense when stamina falls below threshold",
									Default = 15,
									Min = 5,
									Max = 80,
									Decimals = 0,
									Callback = function(bN)
										aZ.MinCombatStamina = _tn(bN) or 15
									end,
								})
							end
						end
						if bF and bu("ryu_combat_telemetry_init") then
							local bM = bF:AddGroupbox("Combat Telemetry", "activity")
							bL.combatThreat = bM:AddLabel("Threat: None in range")
							bL.combatCounters = bM:AddLabel("Parries: 0  |  Evades: 0  |  Strikes: 0")
							bM:AddButton({
								Text = "Send Test M1 Strike",
								Description = "Tests Warp Combat M1 remote dispatch",
								Callback = function()
									local ok = a3.SendCombatM1()
									br(
										"Combat",
										ok and "M1 dispatched via Warp" or "Warp Combat channel unavailable",
										2,
										ok and "Success" or "Warning"
									)
								end,
							})
							bM:AddButton({
								Text = "Send Test M2 Guard Break",
								Description = "Tests Warp Combat M2 remote dispatch",
								Callback = function()
									local ok = a3.SendCombatM2()
									br(
										"Combat",
										ok and "M2 dispatched via Warp" or "Warp Combat channel unavailable",
										2,
										ok and "Success" or "Warning"
									)
								end,
							})
							bM:AddButton({
								Text = "Reset Combat Telemetry",
								Description = "Clears session parry, evade, and strike counters",
								Callback = function()
									bI.ResetCounters()
									if bL.combatCounters and bL.combatCounters.SetText then
										bL.combatCounters:SetText("Parries: 0  |  Evades: 0  |  Strikes: 0")
									end
									br("Combat", "Combat telemetry reset", 2, "Info")
								end,
							})
						end
						if bG and bu("ryu_stats_track_rate") then
							local bM = bG:AddGroupbox("Character Breakdown & Telemetry", "user")
							bL.statsStamStyle = bM:AddLabel("Stamina: --/--  |  Style: --")
							bL.statsClanBounty = bM:AddLabel("Clan: --  |  Bounty: 0  |  Emp Lv: 0")
							bL.statsPerf = bM:AddLabel("Uptime: 0s  |  Ping: -- ms  |  Mem: -- MB")
							bM:AddToggle("ryu_stats_track_rate", {
								Text = "Track Rolling Power/Hr",
								Description = "Records periodic power samples for accurate rolling hourly gains",
								Default = _T,
								Callback = function(bN)
									aZ.TrackRollingRate = bN == _T
								end,
							})
							if bu("ryu_stats_show_perf") then
								bM:AddToggle("ryu_stats_show_perf", {
									Text = "Show Memory & Ping Telemetry",
									Description = "Displays client memory footprint and network ping in StatsTab",
									Default = _T,
									Callback = function(bN)
										aZ.ShowPerfTelemetry = bN == _T
									end,
								})
							end
							bM:AddButton({
								Text = "Refresh Breakdown Now",
								Description = "Reads live attributes, Statistics folder, and XP boost multipliers",
								Callback = function()
									local bN = bJ.RecordSample()
									if bL.statsStamStyle and bL.statsStamStyle.SetText then
										bL.statsStamStyle:SetText(
											_sf("Stamina: %.0f/%.0f  |  Style: %s", bN.Stamina, bN.MaxStamina, bN.Style)
										)
									end
									if bL.statsClanBounty and bL.statsClanBounty.SetText then
										bL.statsClanBounty:SetText(
											_sf(
												"Clan: %s  |  Bounty: %.0f  |  Emp Lv: %.0f",
												bN.Clan,
												bN.Bounty,
												bN.EmployeeLevel
											)
										)
									end
									if bL.statsPerf and bL.statsPerf.SetText then
										local bO = bN.MemoryMb and _sf("%.1f MB", bN.MemoryMb) or "-- MB"
										bL.statsPerf:SetText(
											_sf("Uptime: %s  |  Ping: %d ms  |  Mem: %s", bN.UptimeText, bN.PingMs, bO)
										)
									end
									br(
										"Stats",
										_sf("Power %.1f (Grade %s) | %s", bN.TotalPower, bN.Potential, bN.XPBoost),
										3,
										"Info"
									)
								end,
							})
							bM:AddButton({
								Text = "Reset Session Baseline",
								Description = "Resets session timer and starting power baseline to current values",
								Callback = function()
									bJ.ResetBaseline()
									br("Stats", "Session baseline reset", 2, "Success")
								end,
							})
							bM:AddButton({
								Text = "Copy Stats Summary",
								Description = "Copies your formatted Ryujin stat summary to the clipboard",
								Callback = function()
									local ok = bK.SafeSetClipboard(_tcc(bJ.FormatSummaryLines(), "\n"))
									br(
										"Stats",
										ok and "Stats summary copied" or "Clipboard unavailable",
										2,
										ok and "Success" or "Error"
									)
								end,
							})
						end
						if bG and bu("ryu_remote_spy") then
							local bM = bG:AddGroupbox("Hooks & Remote Diagnostics", "terminal")
							bL.hookSummary = bM:AddLabel("Remotes: 0  |  Warp: 0  |  Hooks: Idle")
							bM:AddToggle("ryu_remote_spy", {
								Text = "Remote Traffic Logger",
								Description = "Logs outbound RemoteEvent, RemoteFunction, and Warp calls in memory",
								Default = _F,
								Callback = function(bN)
									aZ.RemoteSpyEnabled = bN == _T
									if bN then
										a4.InstallNamecallHook()
										br("Remote Spy", "Recording outbound remote traffic", 2, "Info")
									end
								end,
							})
							if bu("ryu_speed_hook") then
								bM:AddToggle("ryu_speed_hook", {
									Text = "Speed Module Hook Guard",
									Description = "Hooks GetRunningSpeed/getDefaultSpeed for WalkSpeed & weight bypass",
									Default = _F,
									Callback = function(bN)
										aZ.SpeedHookEnabled = bN == _T
										local ok = a4.SyncSpeedModuleHook(bN == _T)
										if bN and not ok then
											bx("ryu_speed_hook", _F)
											br(
												"Speed Hook",
												"Movement module not present in current place",
												3,
												"Warning"
											)
										end
									end,
								})
							end
							bM:AddButton({
								Text = "Rescan Remotes & Warp",
								Description = "Re-indexes ReplicatedStorage remotes and the Warp network bridge",
								Callback = function()
									local bN = a3.ScanRemotes()
									local bO = a3.FindWarpModule(_T)
									local rc, wc = a3.GetCacheCounts()
									if bL.hookSummary and bL.hookSummary.SetText then
										local hk = a4.GetHookSummary()
										bL.hookSummary:SetText(
											_sf(
												"Remotes: %d  |  Warp: %d (%s)  |  Namecall: %s",
												rc,
												wc,
												bO and "OK" or "N/A",
												hk.namecall and "ON" or "OFF"
											)
										)
									end
									br(
										"Remotes",
										_sf("Indexed %d remote(s), Warp %s", #bN, bO and "connected" or "not found"),
										3,
										"Info"
									)
								end,
							})
							bM:AddButton({
								Text = "Check Executor Compatibility",
								Description = "Checks executor functions used by hooks, interactables, and persistence",
								Callback = function()
									local bN = bK.GetCompatibilityReport()
									br(
										"Compatibility",
										_sf("%s: %d/%d (%d%%)", bN.executor, bN.supported, bN.total, bN.percent),
										4,
										"Info"
									)
								end,
							})
							bM:AddButton({
								Text = "Clear Remote Traffic Log",
								Description = "Clears recorded outbound remote entries from memory",
								Callback = function()
									a3.ClearTrafficLog()
									br("Remote Spy", "Traffic log cleared", 2, "Info")
								end,
							})
						end
						local bM = 0
						local bN = 0
						local bO = 0
						local bP = 0
						_tin(S.StepHooks, {
							name = "Ryujin_CombatEngine",
							fn = function()
								if S.Unloaded or (aW and aW.Unloaded) then
									return
								end
								local bQ = bB()
								local bR = aZ.AutoCounter == _T or bt("ryu_auto_counter", _F) == _T
								local bS = bt("ryu_auto_m1", _F) == _T
								local bT = bt("ryu_auto_m2_guardbreak", _F) == _T
								if bR or bS or bT then
									local bU = bI.EvaluateThreat(bt("ryu_combat_range", 14))
									if bR and bU and bU.isAttacking then
										bI.ExecuteCounterDefense(bU)
									end
									if bS or bT then
										bI.ExecuteOffenseStep()
									end
								end
								if (bQ - bM) >= 0.35 then
									bM = bQ
									local bU = bI.GetSnapshot()
									if bL.combatThreat and bL.combatThreat.SetText then
										if bU.threatTarget then
											local bV = bU.threatAttacking and "ATTACKING" or "Near"
											bL.combatThreat:SetText(
												_sf("Threat: %s (%.1fm, %s)", bU.threatTarget, bU.threatDist, bV)
											)
										else
											bL.combatThreat:SetText("Threat: None in range")
										end
									end
									if bL.combatCounters and bL.combatCounters.SetText then
										bL.combatCounters:SetText(
											_sf(
												"Parries: %d  |  Evades: %d  |  Strikes: %d",
												bU.countersLanded,
												bU.evadesTriggered,
												bU.strikesSent
											)
										)
									end
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "Ryujin_StatsAndHooksMaint",
							fn = function()
								if S.Unloaded or (aW and aW.Unloaded) then
									return
								end
								local bQ = bB()
								if bt("ryu_stats_track_rate", _T) and (bQ - bN) >= 5 then
									bN = bQ
									bJ.RecordSample()
								end
								if (bQ - bO) >= 1.5 then
									bO = bQ
									local bR = bJ.GetSnapshot()
									if bL.statsStamStyle and bL.statsStamStyle.SetText then
										bL.statsStamStyle:SetText(
											_sf("Stamina: %.0f/%.0f  |  Style: %s", bR.Stamina, bR.MaxStamina, bR.Style)
										)
									end
									if bL.statsClanBounty and bL.statsClanBounty.SetText then
										bL.statsClanBounty:SetText(
											_sf(
												"Clan: %s  |  Bounty: %.0f  |  Emp Lv: %.0f",
												bR.Clan,
												bR.Bounty,
												bR.EmployeeLevel
											)
										)
									end
									if bL.statsPerf and bL.statsPerf.SetText then
										if bt("ryu_stats_show_perf", _T) then
											local bS = bR.MemoryMb and _sf("%.1f MB", bR.MemoryMb) or "-- MB"
											bL.statsPerf:SetText(
												_sf(
													"Uptime: %s  |  Ping: %d ms  |  Mem: %s",
													bR.UptimeText,
													bR.PingMs,
													bS
												)
											)
										else
											bL.statsPerf:SetText("Telemetry display paused")
										end
									end
									if bL.hookSummary and bL.hookSummary.SetText then
										local rc, wc = a3.GetCacheCounts()
										local hk = a4.GetHookSummary()
										bL.hookSummary:SetText(
											_sf(
												"Remotes: %d  |  Warp: %d  |  Namecall: %s  |  Speed: %s",
												rc,
												wc,
												hk.namecall and "ON" or "OFF",
												hk.speedModule and "ON" or "OFF"
											)
										)
									end
								end
								if (bQ - bP) >= 2.0 then
									bP = bQ
									local bR = aZ.WalkSpeedEnforce == _T
										or aZ.NoWeightSlowdown == _T
										or bt("ryu_speed_hook", _F) == _T
									if bR or a4.GetHookSummary().speedModule then
										a4.SyncSpeedModuleHook(bR)
									end
								end
							end,
						})
						local bQ = 0
						_tin(S.RenderHooks, {
							name = "Ryujin_CombatRenderSync",
							fn = function()
								if S.Unloaded or (aW and aW.Unloaded) then
									return
								end
								local bR = bB()
								if (bR - bQ) < 0.1 then
									return
								end
								bQ = bR
								if aZ.FlyEnabled then
									local bS = bH.GetRoot(bq)
									if bS then
										a3.ZeroVelocitySafe(bS)
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							aZ.RemoteSpyEnabled = _F
							aZ.SpeedHookEnabled = _F
							aZ.AutoM1 = _F
							aZ.AutoM2GuardBreak = _F
							aZ.AnimParryScan = _F
							_pc(a3.SendBlock, _F)
							_pc(a4.CleanupAll)
							for _, bR in _ip(by) do
								if
									bR
									and (
										_tf(bR) == "RBXScriptConnection"
										or (type(bR) == "table" and type(bR.Disconnect) == "function")
									)
								then
									_pc(function()
										bR:Disconnect()
									end)
								end
							end
							table.clear(by)
							bA("RemotesExt_EvAdded")
							bA("RemotesExt_RsAdded")
							bA("Ryujin_LocalChatted")
							bA("Ryujin_HumState")
							bA("Ryujin_ToolActivated")
							bA("Ryujin_CharToolAdd")
							bA("Ryujin_CharToolRem")
							bA("Ryujin_CharAddedWatch")
							a3.ClearTrafficLog()
							a3.ClearMissingWarnings()
							a4.ClearBypassLogs()
						end)
						_tks(function()
							bs("RyujinInitRemotes", function()
								local bR = workspace:FindFirstChild("yluK")
								a3.ScanRemotes(bR)
							end)
							bs("RyujinInitWarp", function()
								a3.FindWarpModule(_F)
							end)
							bs("RyujinInitStats", bJ.RecordSample)
						end)
					end
				end
			end)()
			if type(aU) == "function" then
				aU(aT)
			end
		end
		do
			local aU = (function()
				return function(aV)
					local aW = aV.Library
					local aX = aV.Tabs
					local S = aV.S
					local aY = aV.State
					local aZ = aV.Connections
					local a0 = aV.safeCall
					local a1 = aV.clearConnection
					local a2 = aV.getFlag
					local function a3(a4)
						if aV[a4] ~= nil then
							return aV[a4]
						end
						if game and type(game.GetService) == "function" then
							local ok, a5 = _pc(game.GetService, game, a4)
							if ok then
								return a5
							end
						end
						return nil
					end
					local a4 = a3("Players")
					local a5 = a3("ReplicatedStorage")
					local a6 = a3("RunService")
					local a7 = a3("UserInputService")
					local a8 = a3("TweenService")
					local a9 = a3("TeleportService")
					local a_ = a3("HttpService")
					local ba = a3("VirtualInputManager")
					local bc = a3("CollectionService")
					local bd = aV.LocalPlayer or (a4 and a4.LocalPlayer)
					local be = (aX and aX.TrainingTab) or aV.TrainingTab
					local bf = (aX and aX.EconomyTab) or aV.EconomyTab
					local bh = (aX and aX.WorldTab) or aV.WorldTab
					local bi = aV.TRAINING_TYPES
						or {
							"BenchPress",
							"Squat",
							"Pullup",
							"Treadmill",
							"One Hand Pushups",
							"Handstand Pushup",
							"Jumping Jacks",
							"Jumping Rope",
							"Weight Twists",
						}
					local bj = aV.IMPORTANT_NPCS or { "Saitama", "Makima", "Nurse" }
					local bk = aV.DEFAULT_BUILDINGS
						or { "Gym", "Hospital", "Job Board", "Bank", "Shop", "Boxing Club", "Dojo" }
					local bl = aV.DEFAULT_BUS_STOPS
						or { "Bus Stop 1", "Bus Stop 2", "Bus Stop 3", "Gym Stop", "Hospital Stop" }
					aV.TrainEconomyWorldExt = aV.TrainEconomyWorldExt or {}
					local bm = aV.TrainEconomyWorldExt
					bm._Reentrancy = bm._Reentrancy or {}
					bm._SlotPositions = bm._SlotPositions or {}
					do
						local bn =
							{ mul = 1103515245, seed = _mf(os.clock() * 1000) % 2147483647, inc = 12345, step = 1 }
						local function bo(bq, br, bs, bt)
							if not aW or type(aW.Notify) ~= "function" then
								return
							end
							_pc(function()
								aW:Notify({
									Title = _ts(bq or "Ryujin"),
									Description = _ts(br or ""),
									Time = _tn(bs) or 3,
									Type = bt or "Info",
								})
							end)
						end
						local function bq(br)
							local bs = _rg(_G, br)
							if bs ~= nil then
								return bs
							end
							local bt = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bt) == "function" then
								local ok, bu = _pc(bt)
								if ok and type(bu) == "table" then
									local bw = _rg(bu, br)
									if bw ~= nil then
										return bw
									end
								end
							end
							return nil
						end
						local function br(bs)
							if type(bs) ~= "string" or #bs == 0 then
								return _F
							end
							local bt = aW and aW.Options
							local bu = aW and aW.Toggles
							return (not bt or bt[bs] == nil) and (not bu or bu[bs] == nil)
						end
						local function bs(bt)
							for k, v in _pr(bt) do
								if aY[k] == nil then
									aY[k] = v
								end
							end
						end
						local function bt(bu, bw)
							if bm._Reentrancy[bu] then
								return _F
							end
							local bx = (aW and aW.Options and aW.Options[bu]) or (aW and aW.Toggles and aW.Toggles[bu])
							if type(bx) ~= "table" then
								return _F
							end
							if bx.Value == bw then
								return _F
							end
							if type(bx.SetValue) ~= "function" then
								return _F
							end
							bm._Reentrancy[bu] = _T
							local ok = _pc(bx.SetValue, bx, bw)
							bm._Reentrancy[bu] = nil
							return ok
						end
						local function bu(bw, bx)
							local by = (aW and aW.Options and aW.Options[bw]) or (aW and aW.Toggles and aW.Toggles[bw])
							if type(by) == "table" and type(by.OnChanged) == "function" then
								_pc(function()
									by:OnChanged(function(bz)
										if bm._Reentrancy[bw] then
											return
										end
										bx(bz)
									end)
								end)
								return _T
							end
							return _F
						end
						local function bw(bx, by, bz)
							if _tf(bx) ~= "Instance" and type(bx) ~= "table" then
								return nil
							end
							if type(by) ~= "string" or #by == 0 then
								return nil
							end
							local ok, bA = _pc(function()
								if type(bx.FindFirstChild) == "function" or _tf(bx) == "Instance" then
									return bx:FindFirstChild(by, bz == _T)
								end
								return nil
							end)
							if ok then
								return bA
							end
							return nil
						end
						local function bx(by, bz)
							if _tf(by) ~= "Instance" and type(by) ~= "table" then
								return nil
							end
							local ok, bA = _pc(function()
								if type(by.FindFirstChildOfClass) == "function" or _tf(by) == "Instance" then
									return by:FindFirstChildOfClass(bz)
								end
								return nil
							end)
							if ok then
								return bA
							end
							return nil
						end
						local function by(bz, bA, bB)
							if _tf(bz) ~= "Instance" and type(bz) ~= "table" then
								return nil
							end
							local ok, bC = _pc(function()
								if type(bz.FindFirstChildWhichIsA) == "function" or _tf(bz) == "Instance" then
									return bz:FindFirstChildWhichIsA(bA, bB == _T)
								end
								return nil
							end)
							if ok then
								return bC
							end
							return nil
						end
						local function bz(bA)
							if _tf(bA) ~= "Instance" and type(bA) ~= "table" then
								return {}
							end
							local ok, bB = _pc(function()
								return bA:GetChildren()
							end)
							if ok and type(bB) == "table" then
								return bB
							end
							return {}
						end
						local function bA(bB)
							if _tf(bB) ~= "Instance" and type(bB) ~= "table" then
								return {}
							end
							local ok, bC = _pc(function()
								return bB:GetDescendants()
							end)
							if ok and type(bC) == "table" then
								return bC
							end
							return {}
						end
						local function bB(bC)
							local bD = bC or bd
							if not bD then
								return nil
							end
							local ok, bE = _pc(function()
								return bD.Character
							end)
							if not ok or not bE then
								return nil
							end
							local bF, bG = _pc(function()
								return bE.Parent
							end)
							if bF and bG ~= nil then
								return bE
							end
							return nil
						end
						local function bC(bD)
							local bE = bB(bD)
							if not bE then
								return nil
							end
							return bw(bE, "HumanoidRootPart", _F) or bw(bE, "Torso", _F) or bw(bE, "UpperTorso", _F)
						end
						local function bD(bE)
							local bF = bB(bE)
							if not bF then
								return nil
							end
							return bx(bF, "Humanoid")
						end
						local function bE(bF)
							local bG = bD(bF)
							if not bG then
								return nil
							end
							return bx(bG, "Animator")
						end
						local function bF(bG)
							local bH = bB(bG)
							local bI = bC(bG)
							local bJ = bD(bG)
							if not bH or not bI or not bJ then
								return _F
							end
							local bK, hp = _pc(function()
								return bJ.Health
							end)
							if not bK or type(hp) ~= "number" or hp <= 0 then
								return _F
							end
							local bL, st = _pc(function()
								return bJ:GetState()
							end)
							if bL and st == Enum.HumanoidStateType.Dead then
								return _F
							end
							return _T
						end
						local function bG()
							if not bd then
								return nil
							end
							return bw(bd, "PlayerGui", _F) or bx(bd, "PlayerGui")
						end
						local function bH()
							if not bd then
								return nil
							end
							return bw(bd, "Backpack", _F) or bx(bd, "Backpack")
						end
						local function bI(bJ)
							if _tf(bJ) ~= "Instance" then
								return ""
							end
							local bK = {}
							local bL = bJ
							local bM = 0
							while bL and bL ~= game and bM < 32 do
								bM += 1
								_tin(bK, 1, bL.Name)
								bL = bL.Parent
							end
							return _tcc(bK, ".")
						end
						local function bJ(bK)
							if _tf(bK) == "Instance" then
								return bK
							end
							if type(bK) ~= "string" or #bK == 0 then
								return nil
							end
							local bL = game
							for bM in bK:gmatch("[^%.]+") do
								if not bL then
									return nil
								end
								bL = bw(bL, bM, _F)
							end
							return bL
						end
						local function bK(bL)
							if _tf(bL) == "Vector3" then
								return bL
							end
							if _tf(bL) == "CFrame" then
								return bL.Position
							end
							if type(bL) == "string" then
								local x, y, z = bL:match("^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
								if x and y and z then
									local nx, ny, nz = _tn(x), _tn(y), _tn(z)
									if nx and ny and nz then
										return _vn(nx, ny, nz)
									end
								end
								bL = bJ(bL)
							end
							if _tf(bL) == "Instance" then
								if bL:IsA("Player") then
									local bM = bC(bL)
									return bM and bM.Position or nil
								end
								if bL:IsA("BasePart") then
									return bL.Position
								end
								if bL:IsA("Attachment") then
									return bL.WorldPosition
								end
								if bL:IsA("Model") then
									local bM, bN = _pc(bL.GetPivot, bL)
									if bM and _tf(bN) == "CFrame" then
										return bN.Position
									end
									if bL.PrimaryPart then
										return bL.PrimaryPart.Position
									end
								end
								local bM = by(bL, "BasePart", _T)
								if bM then
									return bM.Position
								end
							end
							return nil
						end
						local function bL(bM)
							if _tf(bM) == "CFrame" then
								return bM
							end
							if _tf(bM) == "Vector3" then
								return _cf(bM)
							end
							if _tf(bM) == "Instance" then
								if bM:IsA("Player") then
									local bN = bC(bM)
									return bN and bN.CFrame or nil
								end
								if bM:IsA("BasePart") then
									return bM.CFrame
								end
								if bM:IsA("Attachment") then
									return bM.WorldCFrame
								end
								if bM:IsA("Model") then
									local bN, bO = _pc(bM.GetPivot, bM)
									if bN and _tf(bO) == "CFrame" then
										return bO
									end
									if bM.PrimaryPart then
										return bM.PrimaryPart.CFrame
									end
								end
								local bN = by(bM, "BasePart", _T)
								if bN then
									return bN.CFrame
								end
							end
							local bN = bK(bM)
							if bN then
								return _cf(bN)
							end
							return nil
						end
						local function bM(bN, bO)
							if _tf(bN) ~= "Vector3" then
								return nil
							end
							if not workspace or type(workspace.Raycast) ~= "function" then
								return bN
							end
							local bP, bQ = _pc(_RP.new)
							if not bP or not bQ then
								return bN
							end
							bQ.FilterType = Enum.RaycastFilterType.Exclude
							local bR = {}
							local bS = bB(bd)
							if bS then
								_tin(bR, bS)
							end
							if _tf(bO) == "Instance" then
								_tin(bR, bO)
							end
							bQ.FilterDescendantsInstances = bR
							local bT = bN + _vn(0, 4, 0)
							for _ = 1, 10 do
								local bU, bV = _pc(workspace.Raycast, workspace, bT, _vn(0, -900, 0), bQ)
								if not bU or not bV then
									break
								end
								local bW = bV.Instance
								if bW and bW:IsA("BasePart") and bW.CanCollide then
									return bV.Position
								end
								if bW then
									_tin(bR, bW)
									bQ.FilterDescendantsInstances = bR
									bT = bV.Position - _vn(0, 0.5, 0)
								else
									break
								end
							end
							return nil
						end
						local function bN(bO, bP, bQ)
							local bR = _mc(_tn(bO) or 3, 0.05, 30)
							local bS = _mc(_tn(bQ) or 0.1, 0.02, 1.0)
							local bT = os.clock() + bR
							while os.clock() < bT do
								if S.Unloaded or (aW and aW.Unloaded) then
									return _F
								end
								if type(bP) == "function" then
									local ok, bU = _pc(bP)
									if ok and bU then
										return _T
									end
								end
								_tkw(bS)
							end
							return _F
						end
						local function bO(bP)
							local s = _mx(_mf(_tn(bP) or 0), 0)
							if s < 60 then
								return _ts(s) .. "s"
							end
							if s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						local function bP(bQ)
							local bR = {}
							if type(bQ) ~= "string" or #bQ == 0 then
								return bR
							end
							for bS in bQ:gmatch("[^,;]+") do
								local bT = bS:match("^%s*(.-)%s*$")
								if bT and #bT > 0 then
									bR[bT:lower()] = _T
								end
							end
							return bR
						end
						local function bQ(bR, bS)
							local lo = _tn(bR) or 0
							local hi = _tn(bS) or lo
							if hi <= lo then
								return lo
							end
							local bT = (bn.mul * bn.seed + bn.inc) % 2147483647
							bn.seed = (bT + bn.step) % 2147483647
							bn.step = (bn.step % 997) + 1
							local bU = bn.seed / 2147483647
							return lo + (hi - lo) * bU
						end
						local function bR(bS, bT, bU)
							local bV = _mx(_tn(bS) or 0.25, 0.03)
							if bU and bd and type(bd.GetNetworkPing) == "function" then
								local bW, bX = _pc(bd.GetNetworkPing, bd)
								if bW and type(bX) == "number" and bX > 0 and bX < 2 then
									bV = _mx(bV - bX, 0.03)
								end
							end
							local bW = _mx(_tn(bT) or 0, 0)
							if bW > 0 then
								local bX = bQ(-bW * 0.5, bW) / 1000
								bV = _mc(bV + bX, 0.03, 2.5)
							end
							return bV
						end
						bs({
							SkipOccupiedStations = _T,
							AutoStartPattern = _F,
							PatternJitterMs = 25,
							ResumeStamina = 55,
							BagCadenceMs = 320,
							BagUseM2 = _F,
							PickedWeightTier = 3,
							AutoBuyFood = _F,
							SleepResumeFatigue = 15,
							JobPreferredFilter = "",
							JobMaxBoardY = 500,
							BankKeepFloor = 0,
							BankRequireATM = _T,
							BankInterval = 4,
							NavGroundSnap = _T,
							NavZeroVelocity = _T,
							AutoRestoreRejoinSpot = _T,
							SavedSpotSlot = "Slot 1",
						})
						bm.Notify = bo
						bm.ResolveGlobal = bq
						bm.HasControl = br
						bm.EnsureDefaults = bs
						bm.SafeSetValue = bt
						bm.BindOption = bu
						bm.Core = {
							SafeFindFirstChild = bw,
							SafeFindFirstChildOfClass = bx,
							SafeFindFirstChildWhichIsA = by,
							SafeGetChildren = bz,
							SafeGetDescendants = bA,
							GetCharacter = bB,
							GetRoot = bC,
							GetHumanoid = bD,
							GetAnimator = bE,
							IsAlive = bF,
							GetPlayerGui = bG,
							GetBackpack = bH,
							GetInstancePath = bI,
							ResolveInstanceByPath = bJ,
							ResolvePosition = bK,
							ResolveCFrame = bL,
							RaycastGround = bM,
							BoundedWait = bN,
							FormatDuration = bO,
							ParseCsvSet = bP,
							NextJitterRange = bQ,
							ComputeHumanizedDelay = bR,
						}
					end
					do
						local bn = bm.Core
						local bo = {
							conns = {},
							lastState = nil,
							lastChattedAt = 0,
							lastChattedMsg = "",
							ranksCache = nil,
							questCache = nil,
							ranksLoadedAt = 0,
						}
						local function bq(br, bs)
							local bt = type(br) == "table" and br or { br }
							local bu = bn.GetCharacter(bd)
							for _, bw in _ip(bt) do
								if bd then
									local bx, by = _pc(bd.GetAttribute, bd, bw)
									if bx and by ~= nil then
										return by
									end
								end
								if bu then
									local bx, by = _pc(bu.GetAttribute, bu, bw)
									if bx and by ~= nil then
										return by
									end
								end
								if bd then
									for _, bx in _ip({ "leaderstats", "Data", "Stats", "Values", "PlayerData" }) do
										local by = bn.SafeFindFirstChild(bd, bx, _F)
										if by then
											local bz = bn.SafeFindFirstChild(by, bw, _T)
											if bz and bz:IsA("ValueBase") then
												return bz.Value
											end
										end
									end
								end
								if bu then
									for _, bx in _ip({ "Stats", "Values", "Data" }) do
										local by = bn.SafeFindFirstChild(bu, bx, _F)
										if by then
											local bz = bn.SafeFindFirstChild(by, bw, _T)
											if bz and bz:IsA("ValueBase") then
												return bz.Value
											end
										end
									end
								end
							end
							return bs
						end
						local function br(bs, bt)
							local bu = bq(bs, bt)
							local bw = _tn(bu)
							if bw ~= nil then
								return bw
							end
							if type(bu) == "string" then
								local bx = bu:gsub("[^%d%.%-]", "")
								local by = _tn(bx)
								if by ~= nil then
									return by
								end
							end
							return bt
						end
						local function bs()
							return br({ "Stamina", "stamina" }, 100)
						end
						local function bt()
							return _mx(br({ "MaxStamina", "max_stamina" }, 100), 1)
						end
						local function bu()
							local bw = bs()
							local bx = bt()
							return _mc((bw / bx) * 100, 0, 100)
						end
						local function bw()
							return _mc(br({ "Hunger", "hunger" }, 100), 0, 100)
						end
						local function bx()
							return _mc(br({ "Fatigue", "fatigue" }, 0), 0, 100)
						end
						local function by()
							return _mx(br({ "Cash", "cash", "Wallet", "Yen", "Money" }, 0), 0)
						end
						local function bz()
							return _mx(br({ "Bank", "bank", "Balance", "BankBalance" }, 0), 0)
						end
						local function bA()
							return _mx(br({ "EmployeeLevel", "EmployeeLv", "JobLevel" }, 0), 0)
						end
						local function bB()
							return _mx(br({ "TotalPower", "total_power", "Power" }, 0), 0)
						end
						local function bC()
							return bq({ "MuscleMemory", "muscle_mem" }, "--")
						end
						local function bD()
							return bq({ "XPBoost", "xp_boost", "FiveXPBoost", "RamadanXPBoost" }, "x1")
						end
						local function bE()
							return bq({ "Style", "FightingStyle" }, "None")
						end
						local function bF()
							return bq({ "Clan" }, "None")
						end
						local function bG()
							return br({ "Bounty", "gripBounty" }, 0)
						end
						local function bH()
							return bq({ "Potential" }, "--")
						end
						local function bI()
							if bo.ranksCache and (os.clock() - bo.ranksLoadedAt) < 30 then
								return bo.ranksCache
							end
							bo.ranksLoadedAt = os.clock()
							local bJ = bm.ResolveGlobal("require") or require
							if type(bJ) ~= "function" then
								return nil
							end
							local bK = bn.SafeFindFirstChild(a5, "Modules", _F)
							local shared = bK and bn.SafeFindFirstChild(bK, "Shared", _F)
							local bL = shared and bn.SafeFindFirstChild(shared, "Utility", _F)
							local bM = bL and bn.SafeFindFirstChild(bL, "Data", _F)
							local bN = bM and bn.SafeFindFirstChild(bM, "Cache", _F)
							if bN and bN:IsA("ModuleScript") then
								local ok, bO = _pc(bJ, bN)
								if ok and type(bO) == "table" and type(bO.RANKS) == "table" then
									local bP = {}
									for _, bQ in _ip(bO.RANKS) do
										if type(bQ) == "table" then
											_tin(bP, { bQ[1], bQ[2] })
										end
									end
									bo.ranksCache = bP
									return bP
								end
							end
							return nil
						end
						local function bJ()
							if bo.questCache then
								return bo.questCache
							end
							local bK = bm.ResolveGlobal("require") or require
							if type(bK) ~= "function" then
								return nil
							end
							local bL = bn.SafeFindFirstChild(a5, "Modules", _F)
							local qc = bL and bn.SafeFindFirstChild(bL, "QuestContents", _F)
							if qc and qc:IsA("ModuleScript") then
								local ok, bM = _pc(bK, qc)
								if ok and type(bM) == "table" then
									bo.questCache = bM
									return bM
								end
							end
							return nil
						end
						local function bK()
							for _, bL in _ip(bo.conns) do
								if bL and type(bL.Disconnect) == "function" then
									_pc(bL.Disconnect, bL)
								end
							end
							table.clear(bo.conns)
						end
						local function bL(bM)
							if not bM then
								return
							end
							local bN = bn.SafeFindFirstChildOfClass(bM, "Humanoid")
							if bN then
								local ok, bO = _pc(function()
									local bP = bN.StateChanged
									if bP and type(bP.Connect) == "function" then
										return bP:Connect(function(_, bQ)
											bo.lastState = bQ
										end)
									end
									return nil
								end)
								if ok and bO then
									_tin(bo.conns, bO)
								end
							end
						end
						local function bM()
							bK()
							if bd then
								local bN, bO = _pc(function()
									local bP = bd.Chatted
									if bP and type(bP.Connect) == "function" then
										return bP:Connect(function(bQ)
											bo.lastChattedAt = os.clock()
											bo.lastChattedMsg = _ts(bQ or "")
										end)
									end
									return nil
								end)
								if bN and bO then
									_tin(bo.conns, bO)
								end
								local bP, bQ = _pc(function()
									local bR = bd.CharacterAdded
									if bR and type(bR.Connect) == "function" then
										return bR:Connect(function(bS)
											bL(bS)
										end)
									end
									return nil
								end)
								if bP and bQ then
									_tin(bo.conns, bQ)
								end
							end
							local bN = bn.GetCharacter(bd)
							if bN then
								bL(bN)
							end
						end
						bM()
						_tin(S.UnloadHooks, bK)
						bm.Stats = {
							ReadStat = bq,
							ReadNumberStat = br,
							GetStamina = bs,
							GetMaxStamina = bt,
							GetStaminaPct = bu,
							GetHunger = bw,
							GetFatigue = bx,
							GetCash = by,
							GetBankBalance = bz,
							GetEmployeeLevel = bA,
							GetTotalPower = bB,
							GetMuscleMemory = bC,
							GetXPBoost = bD,
							GetStyle = bE,
							GetClan = bF,
							GetBounty = bG,
							GetPotential = bH,
							ReadRanksCache = bI,
							ReadQuestContents = bJ,
							GetLastHumanoidState = function()
								return bo.lastState
							end,
							GetLastChat = function()
								return bo.lastChattedMsg, bo.lastChattedAt
							end,
						}
					end
					do
						local bn = bm.Core
						local bo = { byName = {}, warpObj = nil, warpProbedAt = 0, listeners = {} }
						local function bq(br)
							if type(br) ~= "string" or #br == 0 then
								return nil
							end
							local bs = bo.byName[br]
							if bs and bs.Parent then
								return bs
							end
							local bt = bn.SafeFindFirstChild(a5, br, _T)
							if bt and (bt:IsA("RemoteEvent") or bt:IsA("RemoteFunction")) then
								bo.byName[br] = bt
								return bt
							end
							return nil
						end
						local function br()
							if
								bo.warpObj
								and (_tf(bo.warpObj) == "Instance" and bo.warpObj.Parent or type(bo.warpObj) == "table")
							then
								return bo.warpObj
							end
							if (os.clock() - bo.warpProbedAt) < 3 then
								return nil
							end
							bo.warpProbedAt = os.clock()
							local bs = bn.SafeFindFirstChild(a5, "Warp", _T)
							if bs and (bs:IsA("RemoteEvent") or bs:IsA("RemoteFunction")) then
								bo.warpObj = bs
								return bs
							end
							local bt = bm.ResolveGlobal("require") or require
							local bu = bn.SafeFindFirstChild(a5, "Modules", _F)
							local bw = (bu and bn.SafeFindFirstChild(bu, "Warp", _T))
								or bn.SafeFindFirstChild(a5, "Warp", _T)
							if bw and bw:IsA("ModuleScript") and type(bt) == "function" then
								local ok, bx = _pc(bt, bw)
								if ok and type(bx) == "table" then
									if type(bx.Get) == "function" then
										local by, w = _pc(bx.Get, bx, "Warp")
										if by and w then
											bo.warpObj = w
											return w
										end
									elseif type(bx.Fire) == "function" then
										bo.warpObj = bx
										return bx
									end
								end
							end
							return nil
						end
						local function bs(...)
							local bt = table.pack(...)
							local bu = br()
							if bu then
								if type(bu) == "table" and type(bu.Fire) == "function" then
									local ok = _pc(bu.Fire, bu, table.unpack(bt, 1, bt.n))
									return ok
								elseif _tf(bu) == "Instance" and bu:IsA("RemoteEvent") then
									local ok = _pc(bu.FireServer, bu, table.unpack(bt, 1, bt.n))
									return ok
								end
							end
							return _F
						end
						local function bt(bu, bw, ...)
							local bx = table.pack(...)
							local by = bq(bu)
							if by then
								if by:IsA("RemoteEvent") then
									local ok = _pc(by.FireServer, by, table.unpack(bx, 1, bx.n))
									return ok, nil
								elseif by:IsA("RemoteFunction") then
									local ok, bz = _pc(by.InvokeServer, by, table.unpack(bx, 1, bx.n))
									return ok, bz
								end
							end
							if bw then
								bm.Notify(
									"Remote Unavailable",
									"Live remote '" .. _ts(bu) .. "' was not found in ReplicatedStorage.",
									2.5,
									"Warning"
								)
							end
							return _F, nil
						end
						local function bu(bw, bx)
							if type(bw) ~= "string" or type(bx) ~= "function" then
								return nil
							end
							local by = bq(bw)
							if by and by:IsA("RemoteEvent") and by.OnClientEvent then
								local ok, bz = _pc(function()
									return by.OnClientEvent:Connect(bx)
								end)
								if ok and bz then
									_tin(bo.listeners, bz)
									return bz
								end
							end
							local bz = br()
							if bz and type(bz) == "table" and type(bz.Connect) == "function" then
								local ok, bA = _pc(bz.Connect, bz, bw, bx)
								if ok and bA then
									_tin(bo.listeners, bA)
									return bA
								end
							end
							return nil
						end
						local function bw(bx)
							if _tf(bx) ~= "Instance" then
								return _F
							end
							local by = bx:IsA("ProximityPrompt") and bx
								or bn.SafeFindFirstChildWhichIsA(bx, "ProximityPrompt", _T)
							if by then
								local bz = bm.ResolveGlobal("fireproximityprompt")
								if type(bz) == "function" then
									local ok = _pc(bz, by)
									if ok then
										return _T
									end
								end
								local bA, bB = _pc(function()
									return by.HoldDuration
								end)
								if bA and type(bB) == "number" and bB > 0 then
									_pc(function()
										by:InputHoldBegin()
										_tkw(_mc(bB + 0.05, 0.05, 2.5))
										by:InputHoldEnd()
									end)
									return _T
								end
							end
							local cd = bx:IsA("ClickDetector") and bx
								or bn.SafeFindFirstChildWhichIsA(bx, "ClickDetector", _T)
							if cd then
								local bz = bm.ResolveGlobal("fireclickdetector")
								if type(bz) == "function" then
									local ok = _pc(bz, cd)
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						local function bx(by)
							local bz = bn.GetRoot(bd)
							if not bz or _tf(by) ~= "Instance" then
								return _F
							end
							local bA = by:IsA("BasePart") and by or bn.SafeFindFirstChildWhichIsA(by, "BasePart", _T)
							if not bA then
								return _F
							end
							local bB = bm.ResolveGlobal("firetouchinterest")
							if type(bB) == "function" then
								_pc(bB, bz, bA, 0)
								_tkw(0.05)
								_pc(bB, bz, bA, 1)
								return _T
							end
							return _F
						end
						local function by(bz)
							local bA = type(bz) == "table" and bz or { _ts(bz) }
							local bB = bn.GetCharacter(bd)
							local bp = bn.GetBackpack()
							for _, bC in _ip({ { bB, _T }, { bp, _F } }) do
								local bD = bC[1]
								local bE = bC[2]
								if bD then
									for _, bF in _ip(bn.SafeGetChildren(bD)) do
										if bF:IsA("Tool") then
											local bG = bF.Name:lower()
											for _, kw in _ip(bA) do
												if #kw > 0 and bG:find(kw:lower(), 1, _T) then
													return bF, bE
												end
											end
										end
									end
								end
							end
							return nil, _F
						end
						local function bz(bA)
							local bB = {}
							local bC = type(bA) == "table" and bA or { _ts(bA) }
							local bD = bn.GetCharacter(bd)
							local bp = bn.GetBackpack()
							for _, bE in _ip({ { bD, _T }, { bp, _F } }) do
								local bF = bE[1]
								local bG = bE[2]
								if bF then
									for _, bH in _ip(bn.SafeGetChildren(bF)) do
										if bH:IsA("Tool") then
											local bI = bH.Name:lower()
											for _, kw in _ip(bC) do
												if #kw > 0 and bI:find(kw:lower(), 1, _T) then
													_tin(bB, { tool = bH, equipped = bG })
													break
												end
											end
										end
									end
								end
							end
							return bB
						end
						local function bA(bB)
							if _tf(bB) ~= "Instance" or not bB:IsA("Tool") then
								return _F
							end
							local bC = bn.GetCharacter(bd)
							local bD = bn.GetHumanoid(bd)
							if not bC or not bD then
								return _F
							end
							if bB.Parent == bC then
								return _T
							end
							local ok = _pc(bD.EquipTool, bD, bB)
							if not ok then
								return _F
							end
							_tkw(0.05)
							return bB.Parent == bC
						end
						local function bB(bC)
							if _tf(bC) ~= "Instance" or not bC:IsA("Tool") then
								return _F
							end
							if not bA(bC) then
								return _F
							end
							local bD = _pc(function()
								bC:Activate()
							end)
							local bE = bm.ResolveGlobal("firesignal")
							if type(bE) == "function" then
								local bF, bG = _pc(function()
									return bC.Activated
								end)
								if bF and bG then
									_pc(bE, bG)
								end
							end
							return bD
						end
						local function bC(bD)
							local bE = by(bD)
							if not bE then
								return nil
							end
							bB(bE)
							return bE
						end
						local function bD()
							return bn.SafeFindFirstChild(workspace, "Interactables", _F)
						end
						local function bE()
							local bF = bD()
							if bF then
								local t = bn.SafeFindFirstChild(bF, "Trainings", _F)
								if t then
									return t
								end
							end
							return bn.SafeFindFirstChild(workspace, "Trainings", _F)
						end
						local function bF()
							local bG = bn.SafeFindFirstChild(workspace, "Ignore", _F)
							if bG then
								local bH = bn.SafeFindFirstChild(bG, "Zones", _F)
								if bH then
									return bH
								end
							end
							return bn.SafeFindFirstChild(workspace, "Zones", _T)
						end
						local function bG()
							local bH = bn.SafeFindFirstChild(workspace, "Game", _F)
							if bH then
								local jb = bn.SafeFindFirstChild(bH, "JobBoards", _F)
								if jb then
									return jb
								end
							end
							return bn.SafeFindFirstChild(workspace, "JobBoards", _T)
						end
						local function bH(bI)
							if _tf(bI) ~= "Vector3" then
								return _F
							end
							for _, bJ in _ip(a4:GetPlayers()) do
								if bJ ~= bd then
									local r = bn.GetRoot(bJ)
									if r and (r.Position - bI).Magnitude <= 6.5 then
										return _T
									end
								end
							end
							return _F
						end
						local function bI(bJ, bK, bL)
							local bM = bn.GetRoot(bd)
							if not bM or not bJ then
								return nil
							end
							local bN = type(bL) == "table" and bL or {}
							local bO = _tn(bN.maxAltitudeY)
							local bP = bN.skipOccupied == _T
							local bQ = bN.requirePrompt == _T
							local bR = bN.requireClickDetector == _T
							local bS = type(bK) == "table" and bK or {}
							local bT = {}
							if type(bN.tagName) == "string" and #bN.tagName > 0 and bc then
								local bU, bV = _pc(bc.GetTagged, bc, bN.tagName)
								if bU and type(bV) == "table" then
									for _, bW in _ip(bV) do
										if bW:IsDescendantOf(workspace) then
											_tin(bT, bW)
										end
									end
								end
							else
								bT = bN.childrenOnly and bn.SafeGetChildren(bJ) or bn.SafeGetDescendants(bJ)
							end
							local bU, bV = nil, math.huge
							local bW, bX = nil, math.huge
							for _, bY in _ip(bT) do
								if bY:IsA("Model") or bY:IsA("BasePart") then
									local bZ = #bS == 0
									if not bZ then
										local b0 = bY.Name:lower()
										for _, kw in _ip(bS) do
											if #kw > 0 and b0:find(kw:lower(), 1, _T) then
												bZ = _T
												break
											end
										end
									end
									if bZ then
										local b0 = _T
										if bQ then
											b0 = bn.SafeFindFirstChildWhichIsA(bY, "ProximityPrompt", _T) ~= nil
										elseif bR then
											b0 = bn.SafeFindFirstChildWhichIsA(bY, "ClickDetector", _T) ~= nil
										end
										if b0 then
											local b1 = bn.ResolvePosition(bY)
											if b1 and (not bO or b1.Y <= bO) then
												local b2 = (b1 - bM.Position).Magnitude
												if b2 < bX then
													bX = b2
													bW = bY
												end
												if not bP or not bH(b1) then
													if b2 < bV then
														bV = b2
														bU = bY
													end
												end
											end
										end
									end
								end
							end
							if bU then
								return bU, bV
							end
							return bW, bX
						end
						_tin(S.UnloadHooks, function()
							for _, bJ in _ip(bo.listeners) do
								if bJ and type(bJ.Disconnect) == "function" then
									_pc(bJ.Disconnect, bJ)
								end
							end
							table.clear(bo.listeners)
						end)
						bm.Remotes = {
							FindRemoteSilent = bq,
							FindWarpRemote = br,
							FireWarp = bs,
							FireRemoteSafe = bt,
							ListenRemoteEvent = bu,
						}
						bm.Interact = {
							TriggerInteractable = bw,
							TouchInteractable = bx,
							FindToolByKeywords = by,
							FindAllToolsByKeywords = bz,
							EquipToolSafe = bA,
							ActivateToolSafe = bB,
							EquipAndActivateKeyword = bC,
							GetInteractablesFolder = bD,
							GetTrainingsFolder = bE,
							GetZonesFolder = bF,
							GetJobBoardsFolder = bG,
							IsStationOccupied = bH,
							FindNearestInteractable = bI,
						}
					end
					do
						local bn = bm.Core
						local bo = bm.Interact
						local bq = {
							activeTween = nil,
							gliding = _F,
							goalName = "Idle",
							goalPos = nil,
							lastArrivalAt = 0,
							statusText = "Idle",
							noclipParts = {},
							buildings = {},
							busStops = {},
							npcs = {},
							rejoinRestored = _F,
							rejoinSpotFile = "KatalystHub/Ryujin_rejoin_spot.json",
						}
						local function br(bs)
							if not bs or not bs:IsA("BasePart") then
								return
							end
							_pc(function()
								bs.AssemblyLinearVelocity = _V3.zero
								bs.AssemblyAngularVelocity = _V3.zero
							end)
						end
						local function bs(bt)
							local bu = bn.GetCharacter(bd)
							if bt and bu then
								for _, bw in _ip(bn.SafeGetDescendants(bu)) do
									if bw:IsA("BasePart") then
										if bq.noclipParts[bw] == nil then
											bq.noclipParts[bw] = bw.CanCollide
										end
										if bw.CanCollide then
											bw.CanCollide = _F
										end
									end
								end
							elseif not bt then
								for bw, bx in _pr(bq.noclipParts) do
									if bw and bw.Parent then
										_pc(function()
											bw.CanCollide = bx
										end)
									end
								end
								table.clear(bq.noclipParts)
							end
						end
						local function bt()
							if bq.activeTween then
								_pc(function()
									bq.activeTween:Cancel()
								end)
								bq.activeTween = nil
							end
							if aY.ActiveTween then
								_pc(function()
									aY.ActiveTween:Cancel()
								end)
								aY.ActiveTween = nil
							end
							bq.gliding = _F
							bq.goalName = "Idle"
							bq.goalPos = nil
							bq.statusText = "Idle"
							bs(_F)
						end
						local function bu(bw, bx, by, bz, bA)
							local bB = (bx.Position - bw.Position).Magnitude
							if bB <= 3.5 then
								_pc(function()
									bw.CFrame = bx
								end)
								return _T
							end
							local bC = _mx(_tn(by) or aY.TweenSpeed or 120, 20)
							local bD = _mc(bB / bC, 0.05, _mc(_tn(bz) or 12, 0.5, 25))
							local tw = a8:Create(bw, _tw(bD, Enum.EasingStyle.Linear), { CFrame = bx })
							bq.activeTween = tw
							aY.ActiveTween = tw
							local bE = _F
							local bF = nil
							if tw.Completed then
								bF = tw.Completed:Connect(function()
									bE = _T
								end)
							end
							tw:Play()
							local bG = os.clock() + bD + 0.5
							while not bE and os.clock() < bG do
								if S.Unloaded or (aW and aW.Unloaded) then
									break
								end
								if type(bA) == "function" then
									local bH, bI = _pc(bA)
									if bH and bI then
										break
									end
								end
								if not bw or not bw.Parent then
									break
								end
								bs(_T)
								br(bw)
								_tkw(0.05)
							end
							if bF then
								_pc(bF.Disconnect, bF)
							end
							if not bE then
								_pc(function()
									tw:Cancel()
								end)
							end
							if bq.activeTween == tw then
								bq.activeTween = nil
							end
							if aY.ActiveTween == tw then
								aY.ActiveTween = nil
							end
							return bE
						end
						local function bw(bx, by)
							local bz = bn.GetRoot(bd)
							if not bz then
								return _F
							end
							local bA = bn.ResolveCFrame(bx)
							if not bA then
								return _F
							end
							local bB = type(by) == "table" and by or {}
							local bC = _tf(bB.offset) == "Vector3" and bB.offset or _V3.zero
							local bD = bA.Position + bC
							if bB.groundSnap or (bB.groundSnap == nil and aY.NavGroundSnap) then
								local bE = bn.RaycastGround(bD, _tf(bx) == "Instance" and bx or nil)
								if bE then
									bD = _vn(bD.X, bE.Y + 3.2, bD.Z)
								end
							end
							local bE = (bA - bA.Position) + bD
							local bF = _tn(bB.speedOverride) or _tn(aY.TweenSpeed) or 120
							local bG = bB.undermap
							if bG == nil then
								bG = aY.UndermapTween == _T
							end
							local bH = _mc(_tn(aY.UndermapDepth) or 18, 5, 60)
							bt()
							bq.gliding = _T
							bq.goalName = _ts(bB.label or "Target")
							bq.goalPos = bE.Position
							bq.statusText =
								_sf("Gliding to %s (%.0fm)", bq.goalName, (bE.Position - bz.Position).Magnitude)
							local bI = (bE.Position - bz.Position).Magnitude
							local bJ = _F
							if bI <= 8 then
								_pc(function()
									bz.CFrame = bE
								end)
								bJ = _T
							elseif bG and bI > 25 then
								local bK = _cf(bz.Position.X, bz.Position.Y - bH, bz.Position.Z)
								local bL = _cf(bE.Position.X, bE.Position.Y - bH, bE.Position.Z)
								_pc(function()
									bz.CFrame = bK
								end)
								bJ = bu(bz, bL, bF, bB.timeoutSec or 15, bB.stopCheck)
								if bJ and bz and bz.Parent and not S.Unloaded then
									_pc(function()
										bz.CFrame = bE
									end)
								end
							else
								bJ = bu(bz, bE, bF, bB.timeoutSec or 15, bB.stopCheck)
							end
							if aY.NavZeroVelocity and bz and bz.Parent then
								br(bz)
							end
							bs(_F)
							bq.gliding = _F
							bq.lastArrivalAt = os.clock()
							bq.statusText = bJ and ("Arrived: " .. bq.goalName) or ("Interrupted: " .. bq.goalName)
							return bJ
						end
						local function bx(by, bz)
							local bA = {}
							local bB = {}
							for _, bC in _ip(by) do
								if _tf(bC) == "Instance" then
									for _, bD in _ip(bn.SafeGetDescendants(bC)) do
										if bD:IsA("BasePart") or bD:IsA("Model") then
											if not bB[bD.Name] and bD.Name ~= "HumanoidRootPart" then
												bB[bD.Name] = _T
												_tin(bA, bD.Name)
											end
										end
									end
								end
							end
							table.sort(bA)
							for _, d in _ip(bz) do
								if not bB[d] then
									bB[d] = _T
									_tin(bA, d)
								end
							end
							return bA
						end
						local function by()
							local bz = bn.SafeFindFirstChild(workspace, "Ignore", _F)
							local bA = bz and bn.SafeFindFirstChild(bz, "Zones", _F)
							local bB = bn.SafeFindFirstChild(workspace, "Buildings", _T)
							bq.buildings = bx({ bA, bB }, bk)
							local bC = (bz and bn.SafeFindFirstChild(bz, "Bus Stops", _F))
								or bn.SafeFindFirstChild(workspace, "Bus Stops", _T)
								or bn.SafeFindFirstChild(workspace, "BusStops", _T)
							bq.busStops = bx({ bC }, bl)
							local bD = {}
							local bE = {}
							for _, bF in _ip(bj) do
								bE[bF] = _T
								_tin(bD, bF)
							end
							local bF = bn.SafeFindFirstChild(workspace, "NPCs", _T)
							if bF then
								for _, bG in _ip(bn.SafeGetChildren(bF)) do
									if not bE[bG.Name] then
										bE[bG.Name] = _T
										_tin(bD, bG.Name)
									end
								end
							end
							bq.npcs = bD
							local bG = aW and aW.Options
							if bG then
								if bG.ryu_tp_building and type(bG.ryu_tp_building.SetValues) == "function" then
									_pc(bG.ryu_tp_building.SetValues, bG.ryu_tp_building, bq.buildings)
								end
								if bG.ryu_tp_bus and type(bG.ryu_tp_bus.SetValues) == "function" then
									_pc(bG.ryu_tp_bus.SetValues, bG.ryu_tp_bus, bq.busStops)
								end
								if bG.ryu_tp_npc and type(bG.ryu_tp_npc.SetValues) == "function" then
									_pc(bG.ryu_tp_npc.SetValues, bG.ryu_tp_npc, bq.npcs)
								end
							end
							return bq.buildings, bq.busStops, bq.npcs
						end
						local function bz(bA)
							if type(bA) ~= "string" or #bA == 0 then
								return nil
							end
							local bB = bo.GetZonesFolder()
							if bB then
								local bC = bn.SafeFindFirstChild(bB, bA, _T)
								if bC and (bC:IsA("BasePart") or bC:IsA("Model")) then
									return bC
								end
							end
							local bC = bo.FindNearestInteractable(workspace, { bA }, { maxAltitudeY = 1200 })
							return bC
						end
						local function bA(bB)
							if type(bB) ~= "string" or #bB == 0 then
								return nil
							end
							local bC = bn.SafeFindFirstChild(workspace, "Ignore", _F)
							local bD = (bC and bn.SafeFindFirstChild(bC, "Bus Stops", _F))
								or bn.SafeFindFirstChild(workspace, "Bus Stops", _T)
								or bn.SafeFindFirstChild(workspace, "BusStops", _T)
							if bD then
								local bE = bn.SafeFindFirstChild(bD, bB, _T)
								if bE then
									return bE
								end
							end
							return bo.FindNearestInteractable(workspace, { bB }, { maxAltitudeY = 1200 })
						end
						local function bB(bC)
							local bD = _ts(bC or aY.SelectedBuilding or "Gym")
							local bE = bz(bD)
							if not bE then
								bm.Notify("Teleport", "Building not found: " .. bD, 2.5, "Warning")
								return _F
							end
							return bw(bE, { offset = _vn(0, 5, 0), label = bD, groundSnap = _T })
						end
						local function bC(bD)
							local bE = _ts(bD or aY.SelectedBusStop or "Bus Stop 1")
							local bF = bA(bE)
							if not bF then
								bm.Notify("Teleport", "Bus stop not found: " .. bE, 2.5, "Warning")
								return _F
							end
							return bw(bF, { offset = _vn(0, 3, 0), label = bE, groundSnap = _T })
						end
						local function bD(bE)
							local bF = _ts(bE or aY.SelectedNPC or "Saitama")
							local bG = bo.FindNearestInteractable(workspace, { bF }, { maxAltitudeY = 1200 })
							if not bG then
								bm.Notify("Teleport", "NPC not found: " .. bF, 2.5, "Warning")
								return _F
							end
							return bw(bG, { offset = _vn(0, 2, 3), label = bF, groundSnap = _F })
						end
						local function bE(bF)
							local bG = bn.GetRoot(bd)
							if not bG then
								bm.Notify("Teleport", "Character root not ready", 2, "Warning")
								return _F
							end
							local bH = _ts(bF or aY.SavedSpotSlot or "Slot 1")
							bm._SlotPositions[bH] = bG.CFrame
							aY.SavedPosition = bG.CFrame
							bm.Notify("Saved Spot", "Saved position to " .. bH, 2, "Success")
							return _T
						end
						local function bF(bG)
							local bH = _ts(bG or aY.SavedSpotSlot or "Slot 1")
							local cf = bm._SlotPositions[bH] or aY.SavedPosition
							if _tf(cf) ~= "CFrame" then
								bm.Notify("Teleport", "No saved position in " .. bH, 2.5, "Warning")
								return _F
							end
							return bw(cf, { label = bH, groundSnap = _F })
						end
						local function bG()
							local bH = bn.GetRoot(bd)
							if not bH then
								return _F
							end
							local bI = bm.ResolveGlobal("writefile")
							local bJ = bm.ResolveGlobal("makefolder")
							if type(bI) ~= "function" then
								return _F
							end
							if type(bJ) == "function" then
								_pc(bJ, "KatalystHub")
							end
							local bK = { place = game.PlaceId, at = os.time(), cf = { bH.CFrame:GetComponents() } }
							local bL, bM = _pc(a_.JSONEncode, a_, bK)
							if bL and type(bM) == "string" then
								local bN = _pc(bI, bq.rejoinSpotFile, bM)
								return bN
							end
							return _F
						end
						local function bH()
							if bq.rejoinRestored or not aY.AutoRestoreRejoinSpot then
								return _F
							end
							bq.rejoinRestored = _T
							local bI = bm.ResolveGlobal("isfile")
							local bJ = bm.ResolveGlobal("readfile")
							local bK = bm.ResolveGlobal("delfile")
							if type(bI) ~= "function" or type(bJ) ~= "function" then
								return _F
							end
							local bL, bM = _pc(bI, bq.rejoinSpotFile)
							if not bL or not bM then
								return _F
							end
							local bN, bO = _pc(bJ, bq.rejoinSpotFile)
							if type(bK) == "function" then
								_pc(bK, bq.rejoinSpotFile)
							end
							if not bN or type(bO) ~= "string" then
								return _F
							end
							local bP, bQ = _pc(a_.JSONDecode, a_, bO)
							if not bP or type(bQ) ~= "table" then
								return _F
							end
							if _tn(bQ.place) ~= game.PlaceId then
								return _F
							end
							local bR = os.time() - (_tn(bQ.at) or 0)
							if bR < 0 or bR > 240 then
								return _F
							end
							if type(bQ.cf) == "table" and #bQ.cf >= 12 then
								local cf = _cf(table.unpack(bQ.cf, 1, 12))
								_tks(function()
									bn.BoundedWait(12, function()
										return bn.GetRoot(bd) ~= nil
									end, 0.25)
									bw(cf, { label = "Rejoin Spot", groundSnap = _F })
								end)
								return _T
							end
							return _F
						end
						local function bI()
							bG()
							bm.Notify("Rejoin", "Saving position and rejoining server...", 3, "Info")
							if bd then
								_pc(function()
									a9:TeleportToPlaceInstance(game.PlaceId, game.JobId, bd)
								end)
							end
						end
						_tin(S.RenderHooks, {
							name = "WorldNavStabilizer",
							fn = function()
								if bq.gliding and aY.NavZeroVelocity then
									local bJ = bn.GetRoot(bd)
									if bJ then
										br(bJ)
									end
								end
							end,
						})
						_tin(S.UnloadHooks, bt)
						bm.World = {
							State = bq,
							ClampRootVelocity = br,
							CancelNavigation = bt,
							GlideToTarget = bw,
							RefreshWorldLists = by,
							FindBuildingTarget = bz,
							FindBusStopTarget = bA,
							TeleportToBuilding = bB,
							TeleportToBusStop = bC,
							TeleportToNPC = bD,
							SaveSlotPosition = bE,
							TeleportToSlotPosition = bF,
							SaveRejoinSpot = bG,
							TryRestoreRejoinSpot = bH,
							RejoinSameSpot = bI,
							IsNavigating = function()
								return bq.gliding or bq.activeTween ~= nil or aY.ActiveTween ~= nil
							end,
						}
					end
					do
						local bn = bm.Core
						local bo = bm.Stats
						local bq = bm.Remotes
						local br = bm.Interact
						local bs = bm.World
						local bt = {
							"Burger",
							"Ramen",
							"Onigiri",
							"Drink",
							"Water",
							"Food",
							"Meat",
							"Shake",
							"Bento",
							"Protein",
							"Pizza",
							"Sandwich",
						}
						local bu = {
							isSleeping = _F,
							isEating = _F,
							isRestingStamina = _F,
							lastSleepAt = 0,
							lastEatAt = 0,
							lastBuyAt = 0,
							statusText = "Ready",
						}
						local function bw()
							return bu.isSleeping or bu.isEating or bu.isRestingStamina
						end
						local function bx()
							local by = br.GetInteractablesFolder()
							if by then
								local bz = br.FindNearestInteractable(
									by,
									{ "Bed", "Sleep", "Mattress" },
									{ maxAltitudeY = 1200, skipOccupied = aY.SkipOccupiedStations }
								)
								if bz then
									return bz
								end
							end
							local bz = bn.SafeFindFirstChild(workspace, "Map", _F)
							if bz then
								local bA = br.FindNearestInteractable(
									bz,
									{ "Bed", "Sleep", "Mattress" },
									{ maxAltitudeY = 1200, skipOccupied = aY.SkipOccupiedStations }
								)
								if bA then
									return bA
								end
							end
							return br.FindNearestInteractable(
								workspace,
								{ "Bed", "Sleep" },
								{ maxAltitudeY = 1200, skipOccupied = aY.SkipOccupiedStations }
							)
						end
						local function by()
							if bu.isSleeping then
								return _T
							end
							local bz = os.clock()
							if (bz - bu.lastSleepAt) < 8.0 then
								return _F
							end
							local bA = bo.GetFatigue()
							local bB = _mc(_tn(aY.SleepAtFatigue) or 85, 10, 100)
							if bA < bB then
								return _F
							end
							local bC = bx()
							if not bC then
								bu.statusText = "No bed found"
								return _F
							end
							bu.isSleeping = _T
							bu.lastSleepAt = bz
							bu.statusText = _sf("Sleeping (Fatigue %.0f%%)", bA)
							bq.FireWarp(_T, "Stop")
							_tkw(0.15)
							local bD = bs.GlideToTarget(bC, {
								offset = _vn(0, 2, 2),
								label = "Bed",
								stopCheck = function()
									return not aY.AutoSleep or S.Unloaded
								end,
							})
							if bD then
								br.TriggerInteractable(bC)
								local bE = _mc(_tn(aY.SleepResumeFatigue) or 15, 0, bB - 5)
								bn.BoundedWait(10, function()
									if not aY.AutoSleep then
										return _T
									end
									return bo.GetFatigue() <= bE
								end, 0.4)
							end
							bu.isSleeping = _F
							bu.statusText = "Ready"
							return bD
						end
						local function bz()
							if not aY.AutoBuyFood then
								return _F
							end
							local bA = os.clock()
							if (bA - bu.lastBuyAt) < 6.0 then
								return _F
							end
							bu.lastBuyAt = bA
							for _, bB in _ip({ "Burger", "Ramen", "Onigiri", "Water" }) do
								local ok = bq.FireRemoteSafe("BuyItem", _F, bB)
								if ok then
									_tkw(0.25)
									if br.FindToolByKeywords(bt) then
										return _T
									end
								end
							end
							local bB = br.FindNearestInteractable(
								workspace,
								{ "Vending", "Shop", "Food", "Ramen" },
								{ maxAltitudeY = 1200, requirePrompt = _T }
							)
							if bB then
								local bC = bs.GlideToTarget(bB, {
									offset = _vn(0, 2, 2),
									label = bB.Name,
									stopCheck = function()
										return not aY.AutoEat or S.Unloaded
									end,
								})
								if bC then
									br.TriggerInteractable(bB)
									_tkw(0.35)
									return br.FindToolByKeywords(bt) ~= nil
								end
							end
							return _F
						end
						local function bA()
							if bu.isEating then
								return _T
							end
							local bB = os.clock()
							if (bB - bu.lastEatAt) < 2.0 then
								return _F
							end
							local bC = bo.GetHunger()
							local bD = _mc(_tn(aY.EatAtHunger) or 30, 5, 95)
							local bE = _mc(_tn(aY.EatTarget) or 85, bD, 100)
							if bC > bD then
								return _F
							end
							local bF = br.FindToolByKeywords(bt)
							if not bF then
								if not bz() then
									bu.statusText = "Out of food"
									return _F
								end
								bF = br.FindToolByKeywords(bt)
							end
							if not bF then
								return _F
							end
							bu.isEating = _T
							bu.lastEatAt = bB
							bu.statusText = _sf("Eating (%.0f%% -> %.0f%%)", bC, bE)
							for _ = 1, 12 do
								if not aY.AutoEat or S.Unloaded or (aW and aW.Unloaded) then
									break
								end
								if bo.GetHunger() >= bE then
									break
								end
								local bG = br.FindToolByKeywords(bt)
								if not bG then
									if not bz() then
										break
									end
									bG = br.FindToolByKeywords(bt)
									if not bG then
										break
									end
								end
								br.ActivateToolSafe(bG)
								_tkw(0.45)
							end
							bu.isEating = _F
							bu.statusText = "Ready"
							return _T
						end
						local function bB()
							local bC = bo.GetStaminaPct()
							local bD = _mc(_tn(aY.MinStamina) or 20, 1, 95)
							local bE = _mc(_tn(aY.ResumeStamina) or 55, bD + 5, 100)
							if bu.isRestingStamina then
								if bC >= bE then
									bu.isRestingStamina = _F
									bu.statusText = "Ready"
									return _F
								end
								bu.statusText = _sf("Resting Stamina (%.0f%% / %.0f%%)", bC, bE)
								return _T
							elseif bC < bD then
								bu.isRestingStamina = _T
								bu.statusText = _sf("Resting Stamina (%.0f%% / %.0f%%)", bC, bE)
								return _T
							end
							return _F
						end
						local function bC()
							if not bn.IsAlive(bd) then
								bu.isSleeping = _F
								bu.isEating = _F
								bu.isRestingStamina = _F
								return _F
							end
							if aY.AutoSleep and by() then
								return _T
							end
							if aY.AutoEat and bA() then
								return _T
							end
							if (aY.AutoTraining or aY.AutoRoadwork or aY.AutoBag) and bB() then
								return _T
							end
							return _F
						end
						_tin(S.UnloadHooks, function()
							bu.isSleeping = _F
							bu.isEating = _F
							bu.isRestingStamina = _F
							bu.statusText = "Idle"
						end)
						bm.Recovery = {
							State = bu,
							IsRecovering = bw,
							FindNearestBed = bx,
							RunSleepRecovery = by,
							RunEatRecovery = bA,
							EvaluateStaminaGuard = bB,
							StepRecovery = bC,
						}
					end
					do
						local bn = bm.Core
						local bo = bm.Remotes
						local bq = bm.Interact
						local br = bm.World
						local bs = {
							active = _F,
							solvedCount = 0,
							lastReactAt = 0,
							lastStartAt = 0,
							lastPromptObj = nil,
							statusText = "Idle",
						}
						local bt = {
							lastEquipAt = 0,
							lastWeightTierAt = 0,
							equippedSummary = "None",
							origWalkSpeed = nil,
							statusText = "Idle",
						}
						local bu = {
							{ name = "Vest", keywords = { "Vest", "Weighted Vest", "Armor" } },
							{ name = "LegWeights", keywords = { "LegWeights", "Leg Weights", "Ankle" } },
							{ name = "BreathingMask", keywords = { "BreathingMask", "Breathing Mask", "Mask" } },
						}
						local function bw(bx)
							if _tf(bx) ~= "Instance" then
								return _F
							end
							if not (bx:IsA("GuiButton") or bx:IsA("ImageButton") or bx:IsA("TextButton")) then
								return _F
							end
							local by, bz = _pc(function()
								return bx.Visible
							end)
							if not by or not bz then
								return _F
							end
							local bA = bx.Name:lower()
							if
								bA:find("circle", 1, _T)
								or bA:find("prompt", 1, _T)
								or bA:find("pattern", 1, _T)
								or bA:find("node", 1, _T)
							then
								return _T
							end
							local bB = bx.Parent
							if bB and _tf(bB) == "Instance" then
								local bC = bB.Name:lower()
								if
									bC:find("pattern", 1, _T)
									or bC:find("minigame", 1, _T)
									or bC:find("circle", 1, _T)
								then
									return _T
								end
							end
							return _F
						end
						local function bx()
							local pg = bn.GetPlayerGui()
							if not pg then
								return nil
							end
							for _, by in _ip({ "Pattern Training", "PatternTraining", "PatternUI", "Pattern" }) do
								local bz = bn.SafeFindFirstChild(pg, by, _T)
								if bz then
									return bz
								end
							end
							return nil
						end
						local function by(bz)
							local bA, bB = _pc(function()
								return bz.Text
							end)
							if bA and type(bB) == "string" then
								local bC = bB:match("^%s*(.-)%s*$")
								if bC and #bC == 1 then
									local bD = bC:upper()
									local bE, kc = _pc(function()
										return Enum.KeyCode[bD]
									end)
									if bE and kc then
										return kc
									end
								elseif bC and bC:lower() == "space" then
									return Enum.KeyCode.Space
								end
							end
							local bC, bD = _pc(bz.GetAttribute, bz, "Key")
							if bC and type(bD) == "string" and #bD >= 1 then
								local bE, kc = _pc(function()
									return Enum.KeyCode[bD:upper()]
								end)
								if bE and kc then
									return kc
								end
							end
							return nil
						end
						local function bz(bA)
							if not bA or not bA.Parent then
								return _F
							end
							local bB = aY.UseCustomDelay and aY.CustomDelay or aY.CircleReactTime
							local bC = bn.ComputeHumanizedDelay(bB, aY.PatternJitterMs, aY.PingAdjust)
							if (os.clock() - bs.lastReactAt) < bC then
								return _F
							end
							bs.lastReactAt = os.clock()
							bs.lastPromptObj = bA
							local bD = _F
							local bE = bm.ResolveGlobal("firesignal")
							if type(bE) == "function" then
								local bF = _pc(function()
									if bA.MouseButton1Click then
										bE(bA.MouseButton1Click)
										bD = _T
									end
								end)
								if not bF or not bD then
									_pc(function()
										if bA.Activated then
											bE(bA.Activated)
											bD = _T
										end
									end)
								end
							end
							local kc = by(bA)
							if kc and ba and type(ba.SendKeyEvent) == "function" then
								_pc(function()
									ba:SendKeyEvent(_T, kc, _F, game)
									_tkw(0.03)
									ba:SendKeyEvent(_F, kc, _F, game)
									bD = _T
								end)
							end
							if bD then
								bs.solvedCount += 1
								bs.statusText = _sf("Solved %d prompts", bs.solvedCount)
							end
							return bD
						end
						local function bA()
							if not aY.AutoStartPattern then
								return _F
							end
							local bB = os.clock()
							if (bB - bs.lastStartAt) < 4.0 then
								return _F
							end
							bs.lastStartAt = bB
							local bC = bq.FindToolByKeywords({ "Pattern Training", "Pattern" })
							if bC then
								bq.ActivateToolSafe(bC)
								return _T
							end
							local bD = bq.GetTrainingsFolder() or workspace
							local bE = bq.FindNearestInteractable(
								bD,
								{ "Pattern Training", "Pattern" },
								{ maxAltitudeY = 1200, skipOccupied = aY.SkipOccupiedStations }
							)
							if bE then
								local bF = br.GlideToTarget(bE, {
									offset = _vn(0, 2, 2),
									label = "Pattern Training",
									stopCheck = function()
										return not aY.AutoPattern or S.Unloaded
									end,
								})
								if bF then
									bq.TriggerInteractable(bE)
									_tkw(0.5)
									return _T
								end
							end
							return _F
						end
						local function bB()
							if not aY.AutoPattern then
								bs.active = _F
								bs.statusText = "Idle"
								return _F
							end
							local pg = bn.GetPlayerGui()
							if not pg then
								return _F
							end
							local bC = bx()
							local bD = bC or pg
							local bE = _F
							for _, bF in _ip(bn.SafeGetDescendants(bD)) do
								if not aY.AutoPattern or S.Unloaded then
									break
								end
								if bw(bF) then
									bs.active = _T
									if bz(bF) then
										bE = _T
									end
								end
							end
							if not bE and not bC then
								bs.active = _F
								bA()
							end
							return bE
						end
						local function bC(bD)
							if _tf(bD) ~= "Instance" then
								return 0
							end
							local bE, bF = _pc(bD.GetAttribute, bD, "Weight")
							if bE and _tn(bF) then
								return _tn(bF)
							end
							local bG = bD.Name:match("(%d+)")
							return _tn(bG) or 0
						end
						local function bD()
							local bE = os.clock()
							if (bE - bt.lastEquipAt) < 1.5 then
								return _F
							end
							bt.lastEquipAt = bE
							local bF = bn.GetCharacter(bd)
							local bp = bn.GetBackpack()
							local bG = bn.GetHumanoid(bd)
							if not bF or not bp or not bG then
								return _F
							end
							local bH = {}
							for _, bI in _ip(bu) do
								local bJ, bK = nil, -1
								for _, bL in _ip({ bF, bp }) do
									for _, bM in _ip(bn.SafeGetChildren(bL)) do
										if bM:IsA("Tool") then
											local bN = bM.Name:lower()
											for _, kw in _ip(bI.keywords) do
												if bN:find(kw:lower(), 1, _T) then
													local w = bC(bM)
													if w > bK then
														bK = w
														bJ = bM
													end
													break
												end
											end
										end
									end
								end
								if bJ then
									_tin(bH, bJ.Name)
									if bJ.Parent == bp then
										bq.ActivateToolSafe(bJ)
										_tkw(0.12)
									end
								end
							end
							bt.equippedSummary = #bH > 0 and _tcc(bH, ", ") or "None owned"
							bt.statusText = "Gear: " .. bt.equippedSummary
							return #bH > 0
						end
						local function bE(bF)
							local bG = _mc(_mf(_tn(bF) or aY.PickedWeightTier or 3), 1, 5)
							bt.lastWeightTierAt = os.clock()
							return bo.FireWarp(_T, "PickedWeight", bG)
						end
						local function bF()
							local bG = bn.GetHumanoid(bd)
							if not bG then
								return
							end
							if aY.NoWeightSlowdown then
								if bt.origWalkSpeed == nil then
									local bH, ws = _pc(function()
										return bG.WalkSpeed
									end)
									if bH and type(ws) == "number" then
										bt.origWalkSpeed = ws
									end
								end
								if not aY.WalkSpeedEnforce then
									local bH, ws = _pc(function()
										return bG.WalkSpeed
									end)
									if bH and type(ws) == "number" and ws < 16 then
										_pc(function()
											bG.WalkSpeed = 16
										end)
									end
								end
							elseif bt.origWalkSpeed ~= nil and not aY.WalkSpeedEnforce then
								local bH = bt.origWalkSpeed
								bt.origWalkSpeed = nil
								_pc(function()
									bG.WalkSpeed = bH
								end)
							end
						end
						_tin(S.UnloadHooks, function()
							bs.active = _F
							bs.statusText = "Idle"
							if bt.origWalkSpeed ~= nil and not aY.WalkSpeedEnforce then
								local bG = bn.GetHumanoid(bd)
								if bG then
									_pc(function()
										bG.WalkSpeed = bt.origWalkSpeed
									end)
								end
								bt.origWalkSpeed = nil
							end
						end)
						bm.Pattern = {
							State = bs,
							FindPatternGui = bx,
							StepPatternMinigame = bB,
							StartPatternTrainingIfNeeded = bA,
						}
						bm.Gear = {
							State = bt,
							ParseItemWeight = bC,
							EquipHeaviestGear = bD,
							PickWeightTier = bE,
							StepNoWeightSlowdown = bF,
						}
					end
					do
						local bn = bm.Core
						local bo = bm.Stats
						local bq = bm.Remotes
						local br = bm.Interact
						local bs = bm.World
						local bt = bm.Recovery
						local bu = bm.Pattern
						local bw = bm.Gear
						local bx = {
							phase = "Idle",
							statusText = "Idle",
							repsCompleted = 0,
							lastActionAt = 0,
							lastProgressAt = os.clock(),
							lastObservedPower = 0,
							backoffTier = 0,
							stalledTicks = 0,
						}
						local by = {
							active = _F,
							cp = nil,
							lapsCompleted = 0,
							lastActionAt = 0,
							lastDialogueAt = 0,
							statusText = "Idle",
							listenerBound = _F,
						}
						local bz =
							{ activeBag = nil, swingsCount = 0, lastSwingAt = 0, lastBuyAt = 0, statusText = "Idle" }
						local function bA()
							if by.listenerBound then
								return
							end
							by.listenerBound = _T
							bq.ListenRemoteEvent("DisplayRoadworkerPoint", function(bB, bC)
								local bD = bC ~= nil and bC or bB
								if bD == "End" then
									if by.active then
										by.lapsCompleted += 1
									end
									by.active = _F
									by.cp = nil
									by.statusText = "Lap complete (" .. _ts(by.lapsCompleted) .. ")"
								elseif _tf(bD) == "Instance" or _tf(bD) == "Vector3" or _tf(bD) == "CFrame" then
									by.active = _T
									by.cp = bD
									by.statusText = "Running checkpoint"
								end
							end)
							bq.ListenRemoteEvent("Warp", function(bB, bC)
								if bB == "DisplayRoadworkerPoint" then
									if bC == "End" then
										if by.active then
											by.lapsCompleted += 1
										end
										by.active = _F
										by.cp = nil
										by.statusText = "Lap complete (" .. _ts(by.lapsCompleted) .. ")"
									elseif _tf(bC) == "Instance" or _tf(bC) == "Vector3" or _tf(bC) == "CFrame" then
										by.active = _T
										by.cp = bC
										by.statusText = "Running checkpoint"
									end
								end
							end)
						end
						bA()
						local function bB()
							local bC = bo.GetTotalPower()
							if bC > bx.lastObservedPower then
								if bx.lastObservedPower > 0 then
									bx.repsCompleted += 1
								end
								bx.lastObservedPower = bC
								bx.lastProgressAt = os.clock()
								bx.stalledTicks = 0
								if bx.backoffTier > 0 then
									bx.backoffTier = _mx(bx.backoffTier - 1, 0)
								end
							else
								bx.stalledTicks += 1
								if bx.stalledTicks >= 40 then
									bx.stalledTicks = 0
									bx.backoffTier = _mn(bx.backoffTier + 1, 5)
								end
							end
						end
						local function bC()
							if not aY.AutoTraining then
								bx.phase = "Idle"
								bx.statusText = "Idle"
								return _F
							end
							if not bn.IsAlive(bd) then
								bx.phase = "Dead"
								bx.statusText = "Waiting for respawn"
								return _F
							end
							if bt.StepRecovery() then
								bx.phase = "Recovering"
								bx.statusText = bt.State.statusText
								return _F
							end
							if bs.IsNavigating() then
								return _F
							end
							local bD = os.clock()
							local bE = 0.45 + (bx.backoffTier * 0.15)
							if (bD - bx.lastActionAt) < bE then
								return _F
							end
							bx.lastActionAt = bD
							bB()
							local bF = _ts(aY.TrainType or "BenchPress")
							local bG = br.FindToolByKeywords({ bF })
							if bG then
								bx.phase = "ToolRep"
								bx.statusText = "Training (" .. bF .. ")"
								br.ActivateToolSafe(bG)
								return _T
							end
							local bH = br.GetTrainingsFolder() or workspace
							local bI = br.FindNearestInteractable(
								bH,
								{ bF },
								{ maxAltitudeY = 1200, skipOccupied = aY.SkipOccupiedStations }
							)
							if bI then
								local bJ = bn.ResolvePosition(bI)
								local bK = bn.GetRoot(bd)
								if bJ and bK then
									local bL = (bJ - bK.Position).Magnitude
									if bL > 8 then
										bx.phase = "Traveling"
										bx.statusText = "Moving to " .. bF
										local bM = bs.GlideToTarget(bI, {
											offset = _vn(0, 2, 2),
											label = bF,
											stopCheck = function()
												return not aY.AutoTraining or bt.IsRecovering() or S.Unloaded
											end,
										})
										if not bM then
											return _F
										end
									end
									bx.phase = "StationRep"
									bx.statusText = "Using " .. bF
									br.TriggerInteractable(bI)
									if bF == "BenchPress" or bF == "Squat" then
										bw.PickWeightTier(aY.PickedWeightTier)
									end
									return _T
								end
							end
							bx.phase = "Searching"
							bx.statusText = "Station not found: " .. bF
							return _F
						end
						local function bD()
							if not aY.AutoRoadwork then
								by.statusText = "Idle"
								return _F
							end
							if not bn.IsAlive(bd) then
								by.statusText = "Waiting for respawn"
								return _F
							end
							if bt.StepRecovery() then
								by.statusText = bt.State.statusText
								return _F
							end
							if bs.IsNavigating() then
								return _F
							end
							local bE = os.clock()
							if (bE - by.lastActionAt) < 0.55 then
								return _F
							end
							by.lastActionAt = bE
							local cp = by.cp
							if cp and _tf(cp) == "Instance" and not cp:IsDescendantOf(workspace) then
								cp = nil
								by.cp = nil
								by.active = _F
							end
							if not cp then
								cp = br.FindNearestInteractable(
									workspace,
									{ "DisplayRoadworkerPoint", "Roadwork" },
									{ maxAltitudeY = 1200 }
								)
							end
							if by.active and cp then
								by.statusText = "Gliding to checkpoint"
								local bF = bs.GlideToTarget(cp, {
									offset = _vn(0, 3, 0),
									label = "Roadwork CP",
									stopCheck = function()
										return not aY.AutoRoadwork or bt.IsRecovering() or S.Unloaded
									end,
								})
								if bF then
									br.TouchInteractable(cp)
								end
								return bF
							end
							if (bE - by.lastDialogueAt) >= 3.0 then
								by.lastDialogueAt = bE
								local bF = br.FindNearestInteractable(workspace, { "Saitama" }, { maxAltitudeY = 1200 })
								if bF then
									by.statusText = "Starting route with Saitama"
									local bG = bs.GlideToTarget(bF, {
										offset = _vn(0, 2, 3),
										label = "Saitama",
										stopCheck = function()
											return not aY.AutoRoadwork or bt.IsRecovering() or S.Unloaded
										end,
									})
									if bG then
										br.TriggerInteractable(bF)
										bq.FireWarp(
											_T,
											"Resume",
											{ Answer = "Hey, can you show me some training routes?" }
										)
										bq.FireRemoteSafe("Roadwork", _F, _ts(aY.RoadworkKind or "Long"))
									end
								else
									bq.FireRemoteSafe("Roadwork", _F, _ts(aY.RoadworkKind or "Long"))
								end
							end
							return _T
						end
						local function bE()
							if not aY.AutoBag then
								bz.statusText = "Idle"
								return _F
							end
							if not bn.IsAlive(bd) then
								bz.statusText = "Waiting for respawn"
								return _F
							end
							if bt.StepRecovery() then
								bz.statusText = bt.State.statusText
								return _F
							end
							if bs.IsNavigating() then
								return _F
							end
							local bF = os.clock()
							local bG = _mc((_tn(aY.BagCadenceMs) or 320) / 1000, 0.12, 1.5)
							if (bF - bz.lastSwingAt) < bG then
								return _F
							end
							bz.lastSwingAt = bF
							local bH = br.FindToolByKeywords({ "Boxing", "Gloves" })
							if not bH and aY.AutoBuyGloves and (bF - bz.lastBuyAt) > 5.0 then
								bz.lastBuyAt = bF
								bz.statusText = "Buying Boxing Gloves"
								bq.FireRemoteSafe("BuyItem", _F, "Boxing Gloves")
								_tkw(0.25)
								bH = br.FindToolByKeywords({ "Boxing", "Gloves" })
							end
							local bI = bz.activeBag
							if not bI or not bI.Parent then
								bI = br.FindNearestInteractable(
									workspace,
									{ "PunchingBag", "Punching Bag", "HeavyBag" },
									{ maxAltitudeY = 1200, skipOccupied = aY.SkipOccupiedStations }
								)
								bz.activeBag = bI
							end
							if bI then
								local bJ = bn.ResolvePosition(bI)
								local bK = bn.GetRoot(bd)
								if bJ and bK and (bJ - bK.Position).Magnitude > 6.5 then
									bz.statusText = "Moving to Punching Bag"
									bs.GlideToTarget(bI, {
										offset = _vn(0, 0, 3),
										label = "Punching Bag",
										stopCheck = function()
											return not aY.AutoBag or bt.IsRecovering() or S.Unloaded
										end,
									})
								end
							end
							if bH then
								br.ActivateToolSafe(bH)
							end
							local bJ = aY.BagUseM2 and "M2" or "M1"
							if not bq.FireWarp("Combat", bJ) then
								bq.FireRemoteSafe("Combat", _F, bJ)
							end
							bz.swingsCount += 1
							bz.statusText = _sf("Swinging %s (%d)", bJ, bz.swingsCount)
							return _T
						end
						_tin(S.StepHooks, {
							name = "TrainingPatternGearStep",
							fn = function()
								bw.StepNoWeightSlowdown()
								if aY.AutoEquipWeights then
									bw.EquipHeaviestGear()
								end
								if aY.AutoPattern then
									bu.StepPatternMinigame()
								end
								if aY.AutoRoadwork and by.active and by.cp and not aY.ActiveTween then
									bD()
								elseif aY.AutoTraining or aY.AutoRoadwork or aY.AutoBag then
									if not aY.ActiveTween then
										bt.StepRecovery()
									end
								elseif aY.AutoSleep or aY.AutoEat then
									bt.StepRecovery()
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							bx.phase = "Idle"
							bx.statusText = "Idle"
							by.active = _F
							by.cp = nil
							by.statusText = "Idle"
							bz.activeBag = nil
							bz.statusText = "Idle"
							bq.FireWarp(_T, "Stop")
						end)
						bm.Training = {
							TrainState = bx,
							RoadworkState = by,
							BagState = bz,
							StepAutoTrainingDeep = bC,
							StepAutoRoadworkDeep = bD,
							StepAutoPunchingBagDeep = bE,
							BindRoadworkListener = bA,
						}
					end
					do
						local bn = bm.Core
						local bo = bm.Stats
						local bq = bm.Remotes
						local br = bm.Interact
						local bs = bm.World
						local bt = bm.Recovery
						local bu = {
							phase = "Idle",
							statusText = "Idle",
							jobsCompleted = 0,
							rerollsDone = 0,
							lastActionAt = 0,
							lastRerollAt = 0,
							lastRejoinCheckAt = 0,
							lastJobEventAt = 0,
							currentJobTitle = "",
							activeObjective = nil,
							makimaWarned = _F,
							listenerBound = _F,
						}
						local bw = { lastBankAt = 0, totalDeposited = 0, totalWithdrawn = 0, statusText = "Idle" }
						local function bx()
							if bu.listenerBound then
								return
							end
							bu.listenerBound = _T
							bq.ListenRemoteEvent("Jobs", function(by, bz)
								bu.lastJobEventAt = os.clock()
								if type(by) == "string" and #by > 0 then
									bu.currentJobTitle = by
									if by:lower():find("complete", 1, _T) or by:lower():find("finish", 1, _T) then
										bu.jobsCompleted += 1
									end
								elseif type(by) == "table" then
									if type(by.Job) == "string" then
										bu.currentJobTitle = by.Job
									elseif type(by.Title) == "string" then
										bu.currentJobTitle = by.Title
									end
									if by.Target then
										bu.activeObjective = by.Target
									elseif bz and _tf(bz) == "Instance" then
										bu.activeObjective = bz
									end
								end
							end)
						end
						bx()
						local function by()
							local bz = _tn(aY.JobMaxBoardY) or 500
							local bA = br.GetJobBoardsFolder()
							if bA then
								local bB = br.FindNearestInteractable(bA, {}, { childrenOnly = _T, maxAltitudeY = bz })
								if bB then
									return bB
								end
							end
							return br.FindNearestInteractable(
								workspace,
								{ "JobBoard", "Job Board", "JobBoards" },
								{ maxAltitudeY = bz }
							)
						end
						local function bz()
							if
								bu.activeObjective
								and _tf(bu.activeObjective) == "Instance"
								and bu.activeObjective:IsDescendantOf(workspace)
							then
								return bu.activeObjective
							end
							local pg = bn.GetPlayerGui()
							if pg then
								for _, bb in _ip(bn.SafeGetDescendants(pg)) do
									if bb:IsA("BillboardGui") and bb.Enabled and bb.Adornee then
										local bA = bb.Name:lower()
										if
											bA:find("job", 1, _T)
											or bA:find("deliver", 1, _T)
											or bA:find("target", 1, _T)
											or bA:find("marker", 1, _T)
										then
											return bb.Adornee
										end
									end
								end
							end
							local bA = bn.SafeFindFirstChild(workspace, "Jobs", _T)
								or bn.SafeFindFirstChild(workspace, "JobObjectives", _T)
								or bn.SafeFindFirstChild(workspace, "Deliveries", _T)
							if bA then
								local bB = br.FindNearestInteractable(
									bA,
									{ "Deliver", "Drop", "Trash", "Poster", "Crate", "Box", "Package", "Objective" },
									{ maxAltitudeY = _tn(aY.JobMaxBoardY) or 500 }
								)
								if bB then
									return bB
								end
							end
							return nil
						end
						local function bA(bB)
							local bC = bn.ParseCsvSet(aY.JobPreferredFilter)
							if next(bC) == nil then
								return _T
							end
							local bD = _ts(bB or ""):lower()
							if #bD == 0 then
								return _T
							end
							for kw in _pr(bC) do
								if bD:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bB()
							local bC = _tn(aY.JobMaxBoardY) or 500
							local bD = bn.SafeFindFirstChild(workspace, "NPCs", _T)
							if bD then
								local bE = br.FindNearestInteractable(bD, { "Patient" }, { maxAltitudeY = bC })
								if bE then
									return bE
								end
							end
							return br.FindNearestInteractable(workspace, { "Patient" }, { maxAltitudeY = bC })
						end
						local function bC()
							if not aY.AutoJob then
								bu.phase = "Idle"
								bu.statusText = "Idle"
								return _F
							end
							if not bn.IsAlive(bd) then
								bu.phase = "Dead"
								bu.statusText = "Waiting for respawn"
								return _F
							end
							if bt.IsRecovering() or bs.IsNavigating() then
								return _F
							end
							local bD = os.clock()
							if (bD - bu.lastActionAt) < 0.9 then
								return _F
							end
							bu.lastActionAt = bD
							local bE = _mc(_tn(aY.JobTweenSpeed) or 120, 20, 250)
							if aY.JobType == "Makima" then
								local bF = bo.GetEmployeeLevel()
								if bF < 10 then
									if not bu.makimaWarned then
										bu.makimaWarned = _T
										bm.Notify(
											"Auto Job",
											"Makima requires Employee Lv10; switching to Job Board",
											3,
											"Warning"
										)
									end
									aY.JobType = "Job Board"
									bm.SafeSetValue("ryu_jobtype", "Job Board")
								else
									local bG = bB()
									if not bG then
										if aY.RejoinNoPatients and (bD - bu.lastRejoinCheckAt) > 6.0 then
											bu.lastRejoinCheckAt = bD
											bu.phase = "Rejoining"
											bu.statusText = "No patients; rejoining"
											bs.RejoinSameSpot()
											return _F
										end
										local bH = br.FindNearestInteractable(
											workspace,
											{ "Makima" },
											{ maxAltitudeY = 1200 }
										)
										if bH then
											bu.phase = "MakimaCheck"
											bu.statusText = "Checking Makima"
											local bI = bs.GlideToTarget(bH, {
												offset = _vn(0, 2, 2),
												speedOverride = bE,
												label = "Makima",
												stopCheck = function()
													return not aY.AutoJob or S.Unloaded
												end,
											})
											if bI then
												br.TriggerInteractable(bH)
											end
											return bI
										end
										bu.phase = "Searching"
										bu.statusText = "Waiting for patients"
										return _F
									end
									bu.phase = "PatientCare"
									bu.statusText = "Treating " .. bG.Name
									local bH = bs.GlideToTarget(bG, {
										offset = _vn(0, 2, 2),
										speedOverride = bE,
										label = bG.Name,
										stopCheck = function()
											return not aY.AutoJob or S.Unloaded
										end,
									})
									if bH then
										if br.TriggerInteractable(bG) then
											bu.jobsCompleted += 1
										end
									end
									return bH
								end
							end
							local bF = bz()
							if bF then
								bu.phase = "Objective"
								bu.statusText = "Completing " .. bF.Name
								local bG = bs.GlideToTarget(bF, {
									offset = _vn(0, 2, 2),
									speedOverride = bE,
									label = bF.Name,
									stopCheck = function()
										return not aY.AutoJob or S.Unloaded
									end,
								})
								if bG then
									if br.TriggerInteractable(bF) or br.TouchInteractable(bF) then
										bu.jobsCompleted += 1
									end
									bu.activeObjective = nil
								end
								return bG
							end
							local bG = by()
							if bG then
								bu.phase = "JobBoard"
								bu.statusText = "Acquiring job at board"
								local bH = bs.GlideToTarget(bG, {
									offset = _vn(0, 2, 2),
									speedOverride = bE,
									label = "Job Board",
									stopCheck = function()
										return not aY.AutoJob or S.Unloaded
									end,
								})
								if bH then
									br.TriggerInteractable(bG)
									if
										aY.JobReroll
										and not bA(bu.currentJobTitle)
										and (bD - bu.lastRerollAt) >= 2.0
									then
										bu.lastRerollAt = bD
										if bq.FireRemoteSafe("RerollJob", _F) then
											bu.rerollsDone += 1
										end
									end
								end
								return bH
							end
							bu.phase = "Idle"
							bu.statusText = "No Job Board found"
							return _F
						end
						local function bD()
							local bE = br.GetInteractablesFolder()
							if bE then
								local bF = br.FindNearestInteractable(bE, { "ATM", "Bank" }, { maxAltitudeY = 1200 })
								if bF then
									return bF
								end
							end
							local bF = bn.SafeFindFirstChild(workspace, "Map", _F)
							if bF then
								local bG = br.FindNearestInteractable(bF, { "ATM", "Bank" }, { maxAltitudeY = 1200 })
								if bG then
									return bG
								end
							end
							return br.FindNearestInteractable(workspace, { "ATM" }, { maxAltitudeY = 1200 })
						end
						local function bE(bF, bG)
							local bH = _mf(_tn(bF) or 0)
							if bH <= 0 then
								if bG then
									bm.Notify("Bank", "Wallet has no cash to deposit", 2, "Info")
								end
								return _F
							end
							local bI = bq.FireRemoteSafe("Bank", _F, "deposit", bH)
							local bJ = bq.FireRemoteSafe("Deposit", bG and not bI, bH)
							if bI or bJ then
								bw.totalDeposited += bH
								bw.statusText = _sf("Deposited $%d", bH)
								return _T
							end
							return _F
						end
						local function bF(bG, bH)
							local bI = _mf(_tn(bG) or 0)
							if bI <= 0 then
								return _F
							end
							local bJ = bo.GetBankBalance()
							local bK = bJ > 0 and _mn(bI, _mf(bJ)) or bI
							if bK <= 0 then
								if bH then
									bm.Notify("Bank", "Bank balance is empty", 2, "Warning")
								end
								return _F
							end
							if aY.BankRequireATM then
								local bL = bD()
								if bL then
									local bM = bs.GlideToTarget(bL, {
										offset = _vn(0, 2, 2),
										label = "ATM",
										stopCheck = function()
											return (not aY.AutoWithdraw and not bH) or S.Unloaded
										end,
									})
									if bM then
										br.TriggerInteractable(bL)
									end
								end
							end
							local bL = bq.FireRemoteSafe("Bank", _F, "withdraw", bK)
							local bM = bq.FireRemoteSafe("Withdraw", bH and not bL, bK)
							if bL or bM then
								bw.totalWithdrawn += bK
								bw.statusText = _sf("Withdrew $%d", bK)
								return _T
							end
							return _F
						end
						local function bG()
							if not aY.AutoDeposit and not aY.AutoWithdraw then
								bw.statusText = "Idle"
								return _F
							end
							local bH = os.clock()
							local bI = _mc(_tn(aY.BankInterval) or 4, 1, 60)
							if (bH - bw.lastBankAt) < bI then
								return _F
							end
							bw.lastBankAt = bH
							local bJ = bo.GetCash()
							local bK = _mx(_tn(aY.BankKeepFloor) or 0, 0)
							if aY.AutoDeposit then
								local bL = _mx(_tn(aY.DepositAbove) or 2500, bK)
								if bJ > bL then
									local bM = _mf(bJ - bL)
									if bM > 0 then
										return bE(bM, _F)
									end
								end
							end
							if aY.AutoWithdraw then
								local bL = _mx(_tn(aY.WithdrawBelow) or 500, 0)
								local bM = _mx(_tn(aY.WithdrawAmount) or 1000, 0)
								if bJ < bL and bM > 0 then
									return bF(bM, _F)
								end
							end
							return _F
						end
						_tin(S.StepHooks, {
							name = "EconomyJobBankStep",
							fn = function()
								if aY.AutoJob and not aY.ActiveTween and not bt.IsRecovering() then
									local bH = bz()
									if bH then
										bC()
									end
								end
								if (aY.AutoDeposit or aY.AutoWithdraw) and not aY.ActiveTween then
									bG()
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							bu.phase = "Idle"
							bu.statusText = "Idle"
							bu.activeObjective = nil
							bw.statusText = "Idle"
						end)
						bm.Economy = {
							JobState = bu,
							BankState = bw,
							FindNearestJobBoard = by,
							FindActiveJobObjective = bz,
							IsPreferredJob = bA,
							FindNearestPatient = bB,
							FindNearestATM = bD,
							DepositAmount = bE,
							WithdrawAmount = bF,
							StepAutoJobDeep = bC,
							StepAutoBankDeep = bG,
						}
					end
					do
						local bn = bm.Stats
						local bo = bm.World
						local bq = bm.Recovery
						local br = bm.Pattern
						local bs = bm.Gear
						local bt = bm.Training
						local bu = bm.Economy
						bm.BindOption("ryu_train_type", function(v)
							aY.TrainType = _ts(v or "BenchPress")
						end)
						bm.BindOption("ryu_autotrain", function(v)
							aY.AutoTraining = v == _T
							if not v then
								bt.TrainState.phase = "Idle"
								bt.TrainState.statusText = "Idle"
							end
						end)
						bm.BindOption("ryu_autoroadwork", function(v)
							aY.AutoRoadwork = v == _T
							if not v then
								bt.RoadworkState.active = _F
								bt.RoadworkState.cp = nil
								bt.RoadworkState.statusText = "Idle"
							end
						end)
						bm.BindOption("ryu_autobag", function(v)
							aY.AutoBag = v == _T
							if not v then
								bt.BagState.activeBag = nil
								bt.BagState.statusText = "Idle"
							end
						end)
						bm.BindOption("ryu_autopattern", function(v)
							aY.AutoPattern = v == _T
							if not v then
								br.State.active = _F
								br.State.statusText = "Idle"
							end
						end)
						bm.BindOption("ryu_autogear", function(v)
							aY.AutoEquipWeights = v == _T
							if v then
								bs.EquipHeaviestGear()
							end
						end)
						bm.BindOption("ryu_noweight", function(v)
							aY.NoWeightSlowdown = v == _T
							bs.StepNoWeightSlowdown()
						end)
						bm.BindOption("ryu_autojob", function(v)
							aY.AutoJob = v == _T
							if not v then
								bu.JobState.phase = "Idle"
								bu.JobState.statusText = "Idle"
							end
						end)
						bm.BindOption("ryu_jobtype", function(v)
							aY.JobType = _ts(v or "Job Board")
							bu.JobState.makimaWarned = _F
						end)
						bm.BindOption("ryu_tween_speed", function(v)
							aY.TweenSpeed = _tn(v) or 120
						end)
						bm.BindOption("ryu_undermap", function(v)
							aY.UndermapTween = v == _T
						end)
						bm.BindOption("ryu_undermap_depth", function(v)
							aY.UndermapDepth = _tn(v) or 18
						end)
						local bw = nil
						local bx = nil
						local by = nil
						if be then
							local bz = be:AddGroupbox("Advanced Training & Timing", "timer")
							if bm.HasControl("ryu_skip_occupied") then
								bz:AddToggle("ryu_skip_occupied", {
									Text = "Skip Occupied Stations",
									Description = "Prefers unoccupied gym stations and beds before falling back",
									Default = aY.SkipOccupiedStations,
									Callback = function(v)
										aY.SkipOccupiedStations = v == _T
									end,
								})
							end
							if bm.HasControl("ryu_pattern_autostart") then
								bz:AddToggle("ryu_pattern_autostart", {
									Text = "Auto Start Pattern Training",
									Description = "Finds and starts Pattern Training when Auto Pattern is active",
									Default = aY.AutoStartPattern,
									Callback = function(v)
										aY.AutoStartPattern = v == _T
									end,
								})
							end
							if bm.HasControl("ryu_humanize_jitter_ms") then
								bz:AddSlider("ryu_humanize_jitter_ms", {
									Text = "Pattern Jitter (ms)",
									Description = "Random timing variance added to circle prompt reactions",
									Default = aY.PatternJitterMs,
									Min = 0,
									Max = 150,
									Decimals = 0,
									Callback = function(v)
										aY.PatternJitterMs = _tn(v) or 25
									end,
								})
							end
							if bm.HasControl("ryu_resume_stam") then
								bz:AddSlider("ryu_resume_stam", {
									Text = "Resume Stamina (%)",
									Description = "Stamina percentage required before resuming after a pause",
									Default = aY.ResumeStamina,
									Min = 25,
									Max = 95,
									Decimals = 0,
									Callback = function(v)
										aY.ResumeStamina = _tn(v) or 55
									end,
								})
							end
							if bm.HasControl("ryu_bag_cadence_ms") then
								bz:AddSlider("ryu_bag_cadence_ms", {
									Text = "Bag Swing Cadence (ms)",
									Default = aY.BagCadenceMs,
									Min = 150,
									Max = 900,
									Decimals = 0,
									Callback = function(v)
										aY.BagCadenceMs = _tn(v) or 320
									end,
								})
							end
							if bm.HasControl("ryu_bag_use_m2") then
								bz:AddToggle("ryu_bag_use_m2", {
									Text = "Use M2 Heavy On Bag",
									Default = aY.BagUseM2,
									Callback = function(v)
										aY.BagUseM2 = v == _T
									end,
								})
							end
							if bm.HasControl("ryu_weight_tier") then
								bz:AddSlider("ryu_weight_tier", {
									Text = "Picked Weight Tier",
									Description = "Weight tier sent to bench/squat stations",
									Default = aY.PickedWeightTier,
									Min = 1,
									Max = 5,
									Decimals = 0,
									Callback = function(v)
										aY.PickedWeightTier = _mf(_tn(v) or 3)
									end,
								})
							end
							if bm.HasControl("ryu_autobuy_food") then
								bz:AddToggle("ryu_autobuy_food", {
									Text = "Auto Buy Food",
									Description = "Buys food from shops or vending machines when Auto Eat runs out",
									Default = aY.AutoBuyFood,
									Callback = function(v)
										aY.AutoBuyFood = v == _T
									end,
								})
							end
							if bm.HasControl("ryu_sleep_resume") then
								bz:AddSlider("ryu_sleep_resume", {
									Text = "Wake At Fatigue (%)",
									Default = aY.SleepResumeFatigue,
									Min = 0,
									Max = 60,
									Decimals = 0,
									Callback = function(v)
										aY.SleepResumeFatigue = _tn(v) or 15
									end,
								})
							end
							bz:AddButton({
								Text = "Equip Heaviest Gear Now",
								Description = "Immediately equips your heaviest vest, leg weights, and mask",
								Callback = function()
									bs.State.lastEquipAt = 0
									local ok = bs.EquipHeaviestGear()
									bm.Notify(
										"Gear",
										ok and ("Equipped: " .. bs.State.equippedSummary) or "No training gear found",
										2.5,
										ok and "Success" or "Warning"
									)
								end,
							})
							bz:AddButton({
								Text = "Sleep Recovery Now",
								Description = "Exits current workout, moves to nearest bed, and rests",
								Callback = function()
									bq.State.lastSleepAt = 0
									local bA = bq.FindNearestBed()
									if not bA then
										bm.Notify("Recovery", "No bed found nearby", 2.5, "Warning")
										return
									end
									bo.GlideToTarget(bA, { offset = _vn(0, 2, 2), label = "Bed" })
									bm.Interact.TriggerInteractable(bA)
								end,
							})
							bw = bz:AddLabel("Training: Idle | Stam: -- | Fatigue: --")
						end
						if bf then
							local bz = bf:AddGroupbox("Smart Jobs & Banking", "coins")
							if bm.HasControl("ryu_job_filter") then
								bz:AddInput("ryu_job_filter", {
									Text = "Preferred Job Filter",
									Description = "Comma-separated job names to keep when Job Reroll is enabled",
									Default = aY.JobPreferredFilter,
									Placeholder = "Delivery, Poster, Trash",
									Callback = function(v)
										aY.JobPreferredFilter = _ts(v or "")
									end,
								})
							end
							if bm.HasControl("ryu_job_max_board_y") then
								bz:AddSlider("ryu_job_max_board_y", {
									Text = "Max Board Altitude (Y)",
									Description = "Skips skybox/hidden job boards above this Y coordinate",
									Default = aY.JobMaxBoardY,
									Min = 100,
									Max = 1500,
									Decimals = 0,
									Callback = function(v)
										aY.JobMaxBoardY = _tn(v) or 500
									end,
								})
							end
							if bm.HasControl("ryu_bank_keep_floor") then
								bz:AddInput("ryu_bank_keep_floor", {
									Text = "Keep Wallet Floor",
									Description = "Minimum cash kept in wallet during Auto Deposit",
									Default = _ts(aY.BankKeepFloor),
									Placeholder = "0",
									Callback = function(v)
										aY.BankKeepFloor = _mx(_tn(v) or 0, 0)
									end,
								})
							end
							if bm.HasControl("ryu_bank_require_atm") then
								bz:AddToggle("ryu_bank_require_atm", {
									Text = "Travel To ATM For Withdraw",
									Default = aY.BankRequireATM,
									Callback = function(v)
										aY.BankRequireATM = v == _T
									end,
								})
							end
							if bm.HasControl("ryu_bank_interval") then
								bz:AddSlider("ryu_bank_interval", {
									Text = "Bank Check Interval (s)",
									Default = aY.BankInterval,
									Min = 1,
									Max = 30,
									Decimals = 0,
									Callback = function(v)
										aY.BankInterval = _tn(v) or 4
									end,
								})
							end
							bz:AddButton({
								Text = "Withdraw Configured Amount",
								Description = "Moves to nearest ATM if needed and withdraws Withdraw Amount",
								Callback = function()
									local ok = bu.WithdrawAmount(aY.WithdrawAmount, _T)
									if ok then
										bm.Notify("Bank", bu.BankState.statusText, 2, "Success")
									end
								end,
							})
							bz:AddButton({
								Text = "Reset Economy Counters",
								Description = "Resets session jobs completed, rerolls, and bank totals",
								Callback = function()
									bu.JobState.jobsCompleted = 0
									bu.JobState.rerollsDone = 0
									bu.BankState.totalDeposited = 0
									bu.BankState.totalWithdrawn = 0
									bm.Notify("Economy", "Session economy counters reset", 2, "Info")
								end,
							})
							bx = bz:AddLabel("Economy: Idle | Cash: -- | Bank: --")
						end
						if bh then
							local bz = bh:AddGroupbox("Smart Navigation & Spots", "navigation")
							if bm.HasControl("ryu_nav_ground_snap") then
								bz:AddToggle("ryu_nav_ground_snap", {
									Text = "Snap Arrival To Ground",
									Description = "Raycasts down at destination so you land cleanly on solid ground",
									Default = aY.NavGroundSnap,
									Callback = function(v)
										aY.NavGroundSnap = v == _T
									end,
								})
							end
							if bm.HasControl("ryu_nav_zero_vel") then
								bz:AddToggle("ryu_nav_zero_vel", {
									Text = "Zero Velocity On Glide",
									Description = "Clears linear and angular velocity during and after tweens",
									Default = aY.NavZeroVelocity,
									Callback = function(v)
										aY.NavZeroVelocity = v == _T
									end,
								})
							end
							if bm.HasControl("ryu_rejoin_restore_spot") then
								bz:AddToggle("ryu_rejoin_restore_spot", {
									Text = "Auto Restore Rejoin Spot",
									Description = "Returns to your saved spot after using Rejoin Same Spot",
									Default = aY.AutoRestoreRejoinSpot,
									Callback = function(v)
										aY.AutoRestoreRejoinSpot = v == _T
									end,
								})
							end
							if bm.HasControl("ryu_spot_slot") then
								bz:AddDropdown("ryu_spot_slot", {
									Text = "Saved Spot Slot",
									Values = { "Slot 1", "Slot 2", "Slot 3" },
									Default = aY.SavedSpotSlot,
									Callback = function(v)
										aY.SavedSpotSlot = _ts(v or "Slot 1")
									end,
								})
							end
							bz:AddButton({
								Text = "Save To Selected Slot",
								Description = "Stores current position into the chosen slot",
								Callback = function()
									bo.SaveSlotPosition(aY.SavedSpotSlot)
								end,
							})
							bz:AddButton({
								Text = "Tween To Selected Slot",
								Description = "Glides to the position stored in the chosen slot",
								Callback = function()
									bo.TeleportToSlotPosition(aY.SavedSpotSlot)
								end,
							})
							bz:AddButton({
								Text = "Refresh World Lists",
								Description = "Rescans workspace Zones, Bus Stops, and NPCs",
								Callback = function()
									local b, bA, bB = bo.RefreshWorldLists()
									bm.Notify(
										"World",
										_sf("Found %d zones, %d stops, %d NPCs", #b, #bA, #bB),
										2.5,
										"Success"
									)
								end,
							})
							bz:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Saves your exact CFrame and rejoins the current server",
								Callback = function()
									bo.RejoinSameSpot()
								end,
							})
							bz:AddButton({
								Text = "Cancel Active Tween",
								Description = "Stops any running glide and restores character collision",
								Callback = function()
									bo.CancelNavigation()
									bm.Notify("Navigation", "Active tween cancelled", 2, "Info")
								end,
							})
							by = bz:AddLabel("Nav: Idle")
						end
						task.defer(function()
							if not S.Unloaded then
								_pc(bo.RefreshWorldLists)
								_pc(bo.TryRestoreRejoinSpot)
							end
						end)
						local bz = 0
						_tin(S.StepHooks, {
							name = "TrainEconomyWorldStatusSync",
							fn = function()
								local bA = os.clock()
								if (bA - bz) < 0.75 then
									return
								end
								bz = bA
								if bw and type(bw.SetText) == "function" then
									local bB = _mf(bn.GetStamina())
									local bC = _mf(bn.GetMaxStamina())
									local bD = _mf(bn.GetFatigue())
									local bE = bq.IsRecovering() and bq.State.statusText
										or (aY.AutoTraining and bt.TrainState.statusText)
										or (aY.AutoRoadwork and bt.RoadworkState.statusText)
										or (aY.AutoBag and bt.BagState.statusText)
										or (aY.AutoPattern and br.State.statusText)
										or "Idle"
									_pc(
										bw.SetText,
										bw,
										_sf("Training: %s | Stam: %d/%d | Fatigue: %d%%", _ts(bE), bB, bC, bD)
									)
								end
								if bx and type(bx.SetText) == "function" then
									local bB = _mf(bn.GetCash())
									local bC = _mf(bn.GetBankBalance())
									local bD = aY.AutoJob and bu.JobState.statusText or bu.BankState.statusText
									_pc(bx.SetText, bx, _sf("Economy: %s | Cash: $%d | Bank: $%d", _ts(bD), bB, bC))
								end
								if by and type(by.SetText) == "function" then
									_pc(by.SetText, by, "Nav: " .. _ts(bo.State.statusText))
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							bo.CancelNavigation()
						end)
					end
				end
			end)()
			if type(aU) == "function" then
				aU(aT)
			end
		end
		do
			local aU = (function()
				return function(aV)
					if type(aV) ~= "table" then
						return
					end
					local aW = aV.Library
					local aX = aV.Window
					local aY = aV.Tabs or {}
					local S = aV.S or {}
					local aZ = aV.State or {}
					local a0 = aV.Connections or {}
					local a1 = aV.PlayerESPObjects or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aZ
					S.Connections = S.Connections or a0
					aV.S = S
					local function a2(a3)
						if type(a3) ~= "string" then
							return nil
						end
						if type(_G) == "table" then
							local a4 = _rg(_G, a3)
							if a4 ~= nil then
								return a4
							end
							local a5 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(a5) == "function" then
								local ok, a6 = _pc(a5)
								if ok and type(a6) == "table" then
									local a7 = _rg(a6, a3)
									if a7 ~= nil then
										return a7
									end
								end
							end
						end
						return nil
					end
					local function a3()
						local a4 = a2("getgenv")
						if type(a4) == "function" then
							local ok, a5 = _pc(a4)
							if ok and type(a5) == "table" then
								return a5
							end
						end
						return _G
					end
					local function a4(a5)
						if game and type(game.GetService) == "function" then
							local ok, a6 = _pc(game.GetService, game, a5)
							if ok and a6 then
								return a6
							end
						end
						return nil
					end
					local a5 = aV.Players or a4("Players")
					local a6 = aV.ReplicatedStorage or a4("ReplicatedStorage")
					local a7 = aV.RunService or a4("RunService")
					local a8 = aV.UserInputService or a4("UserInputService")
					local a9 = aV.TweenService or a4("TweenService")
					local a_ = aV.Lighting or a4("Lighting")
					local ba = aV.TeleportService or a4("TeleportService")
					local bc = aV.HttpService or a4("HttpService")
					local bd = aV.VirtualUser or a4("VirtualUser")
					local be = aV.VirtualInputManager or a4("VirtualInputManager")
					local bf = aV.GuiService or a4("GuiService")
					local bh = a4("Stats")
					local bi = a4("CoreGui")
					local bj = a4("ScriptContext")
					local bk = a4("MarketplaceService")
					local bl = a4("TextChatService")
					local bm = aV.LocalPlayer or (a5 and a5.LocalPlayer)
					local bn = aV.CLEAN_SLUG or "Ryujin"
					aV.VisualsServerExt = aV.VisualsServerExt or {}
					local bo = aV.VisualsServerExt
					local function bq(br, bs, bt, bu)
						if aW and type(aW.Notify) == "function" then
							_pc(function()
								aW:Notify({
									Title = _ts(br or "Katalyst"),
									Description = _ts(bs or ""),
									Time = _tn(bt) or 3,
									Type = bu or "Info",
								})
							end)
						end
					end
					local br = aV.safeCall
						or function(bs, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bt, bu = _pc(fn, ...)
							if not ok then
								bq("Module Error", _ts(bs) .. ": " .. _ts(bt), 3, "Error")
							end
							return ok, bt, bu
						end
					local bs = aV.clearConnection
						or function(bt)
							local bu = a0[bt]
							if bu then
								if
									_tf(bu) == "RBXScriptConnection"
									or (type(bu) == "table" and type(bu.Disconnect) == "function")
								then
									_pc(function()
										bu:Disconnect()
									end)
								end
								a0[bt] = nil
							end
						end
					local function bt(bu, bw)
						if type(aV.getFlag) == "function" then
							local v = aV.getFlag(bu, nil)
							if v ~= nil then
								return v
							end
						end
						if type(aZ) == "table" and aZ[bu] ~= nil then
							return aZ[bu]
						end
						local bx = aW and aW.Flags or {}
						if bx[bu] ~= nil then
							return bx[bu]
						end
						local by = aW and aW.Options or {}
						local bz = by[bu]
						if type(bz) == "table" and bz.Value ~= nil then
							return bz.Value
						end
						local bA = aW and aW.Toggles or {}
						local bB = bA[bu]
						if type(bB) == "table" and bB.Value ~= nil then
							return bB.Value
						end
						return bw
					end
					local function bu(bw)
						if not aW or type(aW.Options) ~= "table" then
							return _F
						end
						return aW.Options[bw] == nil and (not aW.Toggles or aW.Toggles[bw] == nil)
					end
					local bw = {}
					local function bx(by, bz)
						if not aW or bw[by] then
							return _F
						end
						local bA = (aW.Options and aW.Options[by]) or (aW.Toggles and aW.Toggles[by])
						if type(bA) ~= "table" or type(bA.SetValue) ~= "function" then
							return _F
						end
						if bA.Value == bz then
							return _F
						end
						bw[by] = _T
						local ok = _pc(bA.SetValue, bA, bz)
						bw[by] = nil
						return ok
					end
					local function by(bz, bA, bB)
						if bz and type(bz.AddToggle) == "function" and bu(bA) then
							return bz:AddToggle(bA, bB)
						end
						return nil
					end
					local function bz(bA, bB, bC)
						if bA and type(bA.AddSlider) == "function" and bu(bB) then
							return bA:AddSlider(bB, bC)
						end
						return nil
					end
					local function bA(bB, bC, bD)
						if bB and type(bB.AddDropdown) == "function" and bu(bC) then
							return bB:AddDropdown(bC, bD)
						end
						return nil
					end
					local function bB(bC, bD, bE)
						if bC and type(bC.AddInput) == "function" and bu(bD) then
							return bC:AddInput(bD, bE)
						end
						return nil
					end
					local function bC(bD, bE, bF)
						if bD and type(bD.AddColorPicker) == "function" and bu(bE) then
							return bD:AddColorPicker(bE, bF)
						end
						return nil
					end
					local function bD(bE, bF)
						if bE == nil then
							return _F
						end
						if type(bE.IsA) == "function" or _tf(bE) == "Instance" then
							local ok, bG = _pc(bE.IsA, bE, bF)
							if ok then
								return bG == _T
							end
						end
						return _F
					end
					local function bE(bF, bG, bH)
						if bF == nil then
							return nil
						end
						if type(bF.FindFirstChild) == "function" or _tf(bF) == "Instance" then
							local ok, bI = _pc(bF.FindFirstChild, bF, bG, bH)
							if ok then
								return bI
							end
						end
						return nil
					end
					local function bF(bG, bH)
						if bG == nil then
							return nil
						end
						if type(bG.FindFirstChildOfClass) == "function" or _tf(bG) == "Instance" then
							local ok, bI = _pc(bG.FindFirstChildOfClass, bG, bH)
							if ok then
								return bI
							end
						end
						return nil
					end
					local function bG(bH, bI, bJ)
						if bH == nil then
							return nil
						end
						if type(bH.FindFirstChildWhichIsA) == "function" or _tf(bH) == "Instance" then
							local ok, bK = _pc(bH.FindFirstChildWhichIsA, bH, bI, bJ)
							if ok then
								return bK
							end
						end
						return nil
					end
					local function bH(bI)
						if bI == nil then
							return {}
						end
						if type(bI.GetChildren) == "function" or _tf(bI) == "Instance" then
							local ok, bJ = _pc(bI.GetChildren, bI)
							if ok and type(bJ) == "table" then
								return bJ
							end
						end
						return {}
					end
					local function bI(bJ)
						if bJ == nil then
							return {}
						end
						if type(bJ.GetDescendants) == "function" or _tf(bJ) == "Instance" then
							local ok, bK = _pc(bJ.GetDescendants, bJ)
							if ok and type(bK) == "table" then
								return bK
							end
						end
						return {}
					end
					local function bJ(bK, bL)
						if bK == nil then
							return nil
						end
						if type(bK.GetAttribute) == "function" or _tf(bK) == "Instance" then
							local ok, bM = _pc(bK.GetAttribute, bK, bL)
							if ok then
								return bM
							end
						end
						return nil
					end
					local function bK(bL, bM, bN)
						if bL == nil then
							return _F
						end
						if type(bL.SetAttribute) == "function" or _tf(bL) == "Instance" then
							local ok = _pc(bL.SetAttribute, bL, bM, bN)
							return ok
						end
						return _F
					end
					local function bL(bM)
						local bN = bM or bm
						if bN == nil then
							return nil
						end
						if bD(bN, "Model") then
							return bN
						end
						local ok, ch = _pc(function()
							return bN.Character
						end)
						if ok then
							return ch
						end
						return nil
					end
					local function bM(bN)
						local ch = bL(bN)
						if not ch then
							return nil
						end
						local bO = bE(ch, "HumanoidRootPart", _F)
						if bO then
							return bO
						end
						if bD(ch, "Model") then
							local ok, bP = _pc(function()
								return ch.PrimaryPart
							end)
							if ok and bP then
								return bP
							end
						end
						return nil
					end
					local function bN(bO)
						local ch = bL(bO)
						if not ch then
							return nil
						end
						return bF(ch, "Humanoid")
					end
					local function bO()
						if not workspace then
							return nil
						end
						local ok, bP = _pc(function()
							return workspace.CurrentCamera
						end)
						if ok then
							return bP
						end
						return nil
					end
					local function bP()
						local bQ = a2("http_request") or a2("request")
						if type(bQ) == "function" then
							return bQ
						end
						local bR = a2("syn")
						if type(bR) == "table" and type(bR.request) == "function" then
							return bR.request
						end
						local bS = a2("http")
						if type(bS) == "table" and type(bS.request) == "function" then
							return bS.request
						end
						local bT = a2("fluxus")
						if type(bT) == "table" and type(bT.request) == "function" then
							return bT.request
						end
						return nil
					end
					local function bQ(bR, fn)
						if type(fn) == "function" then
							_tin(S.StepHooks, { name = bR, fn = fn })
						end
					end
					local function bR(bS, fn)
						if type(fn) == "function" then
							_tin(S.RenderHooks, { name = bS, fn = fn })
						end
					end
					local function bS(fn)
						if type(fn) == "function" then
							_tin(S.UnloadHooks, fn)
						end
					end
					local M3 = {
						Conns = {},
						Labels = {},
						StartTime = os.clock(),
						FPSValue = 60,
						FPSFrameCount = 0,
						FPSLastSample = os.clock(),
						GameTitle = "Ryujin",
						PlaceIds = {
							18852831741,
							90396046237359,
							94198423505227,
							104368713763076,
							117305039183091,
							140576252219916,
						},
						UniverseId = 6385532960,
						Overlay = {
							Holder = nil,
							ScreenGui = nil,
							Cache = {},
							DrawingCache = {},
							EspFontEnum = Enum.Font.Code,
							EspFontFace = nil,
							WhitelistMap = {},
							WhitelistRaw = nil,
						},
						WorldESP = { ImportantNPCs = {}, Trainings = {}, Buildings = {}, BusStops = {}, Patients = {} },
						LightingSaved = nil,
						EffectsSaved = {},
						TerrainSaved = nil,
						SavedFOV = nil,
						SavedMaxZoom = nil,
						Freecam = { Active = _F, CF = nil, Yaw = 0, Pitch = 0, SavedType = nil },
						SpectatingTarget = nil,
						HiddenParts = {},
						HideScreenGui = nil,
						HideScreenLabel = nil,
						SpinAngle = 0,
						NoAnimConn = nil,
						NoAnimChar = nil,
						StaffRoleCache = {},
						AlertedStaff = {},
						AlertedProximity = {},
						ChatSpyConns = {},
						ChatSpyGui = nil,
						ChatSpyList = nil,
						ChatSpyLines = {},
						AntiKickInstalled = _F,
						AutoRejoinConn = nil,
						IdleLastPulseAt = os.clock(),
						LastAfkTpAt = 0,
						DeathBoundChar = nil,
						DeathBoundConn = nil,
						PublicServers = {},
						ServerLabelMap = {},
						SelectedServerLabel = nil,
						RecentServers = {},
						RecentLabelMap = {},
						SelectedRecentLabel = nil,
						HopTimer = { Generation = 0, Active = _F, Deadline = 0 },
						WebhookBucket = { used = {}, perMinute = 10, readyAt = 0 },
						WebhookCooldowns = {},
						LastAutoWebhookAt = 0,
						StepAcc = { WorldEsp = 0, Staff = 0, Proximity = 0, Perf = 0, Status = 0, Idle = 0, Webhook = 0 },
					}
					S.State.Mod03 = M3
					bo.M3 = M3
					bo.PlayerESPObjects = a1
					bo.safeCall = br
					bo.notify = bq
					bo.getFlag = bt
					bo.safeSetControlValue = bx
					bo.resolveExecGlobal = a2
					bo.getExecEnvTable = a3
					bo.getHttpRequestFn = bP
					bo.safeIsA = bD
					bo.safeFindFirstChild = bE
					bo.safeFindFirstChildOfClass = bF
					bo.safeFindFirstChildWhichIsA = bG
					bo.safeGetChildren = bH
					bo.safeGetDescendants = bI
					bo.safeGetAttribute = bJ
					bo.safeSetAttribute = bK
					bo.safeGetCharacter = bL
					bo.safeGetRoot = bM
					bo.safeGetHumanoid = bN
					bo.getCameraSafe = bO
					do
						local bT = {
							ESPMode = "Hybrid",
							BoxType = "2D",
							ESPGlow = _T,
							ESPTracers = _F,
							ESPTracerOrigin = "Bottom",
							ESPBoxThickness = 1,
							ESPOutlineEnabled = _T,
							ESPMaxHealthBar = _T,
							ESPShowStats = _T,
							StreamProofESP = _F,
							ChamsColor = _cr(255, 255, 255),
							ChamsFillT = 0.55,
							BoxBotColor = _cr(255, 255, 255),
							EspFont = "JetBrains Mono",
							EspTextSize = 13,
							ImportantNpcESP = _F,
							ImportantNpcESPColor = _cr(255, 195, 75),
							TrainingStationESP = _F,
							TrainingStationESPColor = _cr(115, 235, 160),
							BuildingESP = _F,
							BuildingESPColor = _cr(120, 185, 255),
							BusStopESP = _F,
							BusStopESPColor = _cr(210, 145, 255),
							PatientESP = _F,
							PatientESPColor = _cr(255, 115, 130),
							WorldEspDist = 4500,
							CustomAmbient = _F,
							AmbientColor = _cr(185, 185, 195),
							ForceTime = _F,
							ForceHour = 14,
							FOVChanger = _F,
							FOVValue = 75,
							InfZoom = _F,
							SpectateTarget = "-- None --",
							SpectateEnabled = _F,
							Freecam = _F,
							FreecamSpeed = 75,
							GraphicsOptimizer = _F,
							HidePlayers = _F,
							Disable3DRendering = _F,
							HideScreenAFK = _F,
							FPSCapEnabled = _F,
							FPSCap = 60,
							NoAnimations = _F,
							FreezeChar = _F,
							SitChar = _F,
							RagdollChar = _F,
							SpinChar = _F,
							SpinSpeed = 24,
							InvisibleChar = _F,
							BigHead = _F,
							CharScale = 1.0,
							SimRadiusUnlock = _F,
							StaffAlert = _F,
							StaffAutoHop = _F,
							StaffAutoLeave = _F,
							ProximityAlert = _F,
							CombatProximityAlert = _F,
							ProximityDist = 45,
							KenChatSpy = _F,
							IdleKeepAlive = _F,
							IdleInterval = 240,
							AntiAfkTp = _F,
							AutoRejoinDisconnect = _F,
							ServerBrowserOrder = "Smallest",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 100,
							ServerPick = "",
							RecentServersList = "",
							ServerLink = "",
							HopTimer = _F,
							HopTimerMinutes = 30,
							WebhookStaffAlert = _F,
							WebhookProximity = _F,
							WebhookServerHop = _F,
							WebhookDeath = _F,
							WebhookRedactNames = _F,
						}
						for k, v in _pr(bT) do
							if aZ[k] == nil then
								aZ[k] = v
							end
						end
						bo.ESP_FONT_OPTIONS = {
							"JetBrains Mono",
							"Roboto Mono",
							"Courier Prime",
							"Overpass Mono",
							"Poppins",
							"Orbitron",
							"Press Start 2P",
							"Bangers",
							"Black Ops One",
							"Russo One",
							"Highway Gothic",
							"LegacyArial",
							"Zekton",
							"Quantico",
							"Merriweather",
						}
						bo.STAFF_KEYWORDS = {
							"trial",
							"moderator",
							"mod",
							"admin",
							"head admin",
							"headadmin",
							"developer",
							"dev",
							"co-creator",
							"creator",
							"owner",
							"staff",
						}
						if type(aV.STAFF_KEYWORDS) == "table" then
							for _, kw in _ip(aV.STAFF_KEYWORDS) do
								local bU = _ts(kw):lower()
								local bV = _F
								for _, bW in _ip(bo.STAFF_KEYWORDS) do
									if bW == bU then
										bV = _T
										break
									end
								end
								if not bV then
									_tin(bo.STAFF_KEYWORDS, bU)
								end
							end
						end
					end
					do
						local bT = aV.IMPORTANT_NPCS or { "Saitama", "Makima", "Nurse" }
						local bU = aV.DEFAULT_BUILDINGS
							or { "Gym", "Hospital", "Job Board", "Bank", "Shop", "Boxing Club", "Dojo" }
						local bV = aV.DEFAULT_BUS_STOPS
							or { "Bus Stop 1", "Bus Stop 2", "Bus Stop 3", "Gym Stop", "Hospital Stop" }
						local bW = aV.TRAINING_TYPES
							or {
								"BenchPress",
								"Squat",
								"Pullup",
								"Treadmill",
								"One Hand Pushups",
								"Handstand Pushup",
								"Jumping Jacks",
								"Jumping Rope",
								"Weight Twists",
							}
						local function bX(bY)
							local s = _mx(0, _mf(_tn(bY) or 0))
							if s >= 3600 then
								return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
							elseif s >= 60 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%ds", s)
						end
						local function bY(bZ)
							local b0 = _ts(bZ or "")
							if not a5 then
								return b0
							end
							for _, b1 in _ip(a5:GetPlayers()) do
								local b2 = {}
								_pc(function()
									_tin(b2, b1.Name)
									_tin(b2, b1.DisplayName)
								end)
								for _, nm in _ip(b2) do
									if type(nm) == "string" and #nm >= 2 then
										local b3 = nm:gsub("(%W)", "%%%1")
										local b4 = (b1 == bm) and "me" or "a player"
										b0 = b0:gsub(b3, b4)
									end
								end
							end
							return b0
						end
						local function bZ()
							local b0 = { "-- None --" }
							local b1 = {}
							if a5 then
								for _, b2 in _ip(a5:GetPlayers()) do
									if b2 ~= bm and b2.Name then
										_tin(b1, b2.Name)
									end
								end
							end
							table.sort(b1)
							for _, n in _ip(b1) do
								_tin(b0, n)
							end
							return b0
						end
						local function b0(b1)
							local b2 = {}
							local b3 = _ts(b1 or "")
							if #b3 == 0 then
								return b2
							end
							for b4 in b3:gmatch("[^,%s\n\r;]+") do
								local b5 = b4:lower()
								if #b5 > 0 then
									b2[b5] = _T
								end
							end
							return b2
						end
						local function b1(b2, b3, b4)
							for _, b5 in _ip(b4) do
								if b2 then
									local v = bo.safeGetAttribute(b2, b5)
									if v ~= nil then
										return v
									end
								end
								if b3 then
									local cv = bo.safeGetAttribute(b3, b5)
									if cv ~= nil then
										return cv
									end
								end
								if b2 then
									for _, b6 in _ip({ "leaderstats", "Data", "Stats", "Values" }) do
										local b7 = bo.safeFindFirstChild(b2, b6, _F)
										if b7 then
											local b8 = bo.safeFindFirstChild(b7, b5, _T)
											if b8 and bo.safeIsA(b8, "ValueBase") then
												local ok, v = _pc(function()
													return b8.Value
												end)
												if ok and v ~= nil then
													return v
												end
											end
										end
									end
								end
							end
							return nil
						end
						local function b2(b3)
							local ch = bo.safeGetCharacter(b3)
							local b4 = bo.safeGetHumanoid(b3)
							local hp, b5 = 0, 100
							if b4 then
								_pc(function()
									hp = _tn(b4.Health) or 0
									b5 = _tn(b4.MaxHealth) or 100
								end)
							end
							local b6 = ch and bo.safeFindFirstChildOfClass(ch, "Tool")
							local b7 = nil
							if b6 then
								_pc(function()
									b7 = b6.Name
								end)
							end
							return {
								HP = hp,
								MaxHP = b5,
								Weapon = b7,
								Clan = b1(b3, ch, { "Clan", "clan" }),
								Style = b1(b3, ch, { "Style", "FightingStyle", "style" }),
								Bounty = b1(b3, ch, { "Bounty", "gripBounty", "bounty" }),
								TotalPower = b1(b3, ch, { "TotalPower", "total_power", "Power" }),
								Potential = b1(b3, ch, { "Potential", "potential", "PotentialGrade" }),
								Stamina = b1(b3, ch, { "Stamina", "stamina" }),
								Attacking = b1(b3, ch, { "Attacking", "InCombat" }),
							}
						end
						local function b3(b4)
							if not b4 then
								return _F, nil
							end
							local b5 = nil
							_pc(function()
								b5 = b4.UserId
							end)
							if b5 and M3.StaffRoleCache[b5] ~= nil then
								local b6 = M3.StaffRoleCache[b5]
								return b6.isStaff, b6.reason
							end
							local b6 = _F
							local b7 = nil
							if game.CreatorId and game.CreatorId > 0 and b5 == game.CreatorId then
								b6 = _T
								b7 = "CreatorId"
							end
							if not b6 then
								for _, b8 in _ip({ "Role", "Rank", "Staff", "Admin", "GroupRole" }) do
									local b9 = bo.safeGetAttribute(b4, b8)
									if b9 == _T then
										b6 = _T
										b7 = b8
										break
									elseif b9 ~= nil then
										local b_ = _ts(b9):lower()
										for _, kw in _ip(bo.STAFF_KEYWORDS) do
											if b_:find(kw, 1, _T) then
												b6 = _T
												b7 = _ts(b9)
												break
											end
										end
										if b6 then
											break
										end
									end
								end
							end
							if
								not b6
								and game.CreatorType == Enum.CreatorType.Group
								and game.CreatorId
								and game.CreatorId > 0
							then
								local b8, b9 = _pc(function()
									return b4:GetRoleInGroup(game.CreatorId)
								end)
								if b8 and type(b9) == "string" and #b9 > 0 then
									local b_ = b9:lower()
									for _, kw in _ip(bo.STAFF_KEYWORDS) do
										if b_:find(kw, 1, _T) then
											b6 = _T
											b7 = "GroupRole:" .. b9
											break
										end
									end
								end
							end
							if b5 then
								M3.StaffRoleCache[b5] = { isStaff = b6, reason = b7 }
							end
							return b6, b7
						end
						local function b4(b5)
							if b5 == nil then
								return nil
							end
							if bo.safeIsA(b5, "BasePart") then
								local ok, b6 = _pc(function()
									return b5.Position
								end)
								return ok and b6 or nil
							elseif bo.safeIsA(b5, "Model") then
								local b6, b7 = _pc(function()
									return b5:GetPivot()
								end)
								if b6 and b7 then
									return b7.Position
								end
								local b8 = bo.safeFindFirstChildWhichIsA(b5, "BasePart", _T)
								if b8 then
									local ok, b9 = _pc(function()
										return b8.Position
									end)
									return ok and b9 or nil
								end
							elseif bo.safeIsA(b5, "Attachment") then
								local ok, b6 = _pc(function()
									return b5.WorldPosition
								end)
								return ok and b6 or nil
							else
								local b6 = bo.safeFindFirstChildWhichIsA(b5, "BasePart", _T)
								if b6 then
									local ok, b7 = _pc(function()
										return b6.Position
									end)
									return ok and b7 or nil
								end
							end
							return nil
						end
						local function b5(b6)
							if b6 == nil then
								return nil
							end
							if bo.safeIsA(b6, "BasePart") then
								return b6
							elseif bo.safeIsA(b6, "Model") then
								local b7 = bo.safeFindFirstChild(b6, "HumanoidRootPart", _F)
								if b7 then
									return b7
								end
								local ok, b8 = _pc(function()
									return b6.PrimaryPart
								end)
								if ok and b8 then
									return b8
								end
								return bo.safeFindFirstChildWhichIsA(b6, "BasePart", _T)
							end
							return bo.safeFindFirstChildWhichIsA(b6, "BasePart", _T)
						end
						local function b6(b7, b8, b9, b_)
							if not b7 then
								return
							end
							for _, ca in _ip(bo.safeGetDescendants(b7)) do
								if bo.safeIsA(ca, "Model") or bo.safeIsA(ca, "BasePart") then
									if not b_[ca] then
										local cc, ce = _pc(function()
											return ca.Name
										end)
										if cc and type(ce) == "string" then
											local cg = ce:lower()
											for _, kw in _ip(b8) do
												if cg:find(kw:lower(), 1, _T) then
													b_[ca] = _T
													_tin(b9, { Instance = ca, Name = ce })
													break
												end
											end
										end
									end
								end
							end
						end
						local function b7()
							local b8 = {}
							local b9 = {}
							if not workspace then
								return b8
							end
							local b_ = bo.safeFindFirstChild(workspace, "Ignore", _F)
							local ca = b_ and bo.safeFindFirstChild(b_, "NPCs", _F)
							local cc = ca and bo.safeFindFirstChild(ca, "Important NPCs", _F)
							if cc then
								for _, ce in _ip(bo.safeGetChildren(cc)) do
									if bo.safeIsA(ce, "Model") or bo.safeIsA(ce, "BasePart") then
										b9[ce] = _T
										_tin(b8, { Instance = ce, Name = ce.Name })
									end
								end
							end
							b6(ca or workspace, bT, b8, b9)
							return b8
						end
						local function b8()
							local b9 = {}
							local b_ = {}
							if not workspace then
								return b9
							end
							local ca = bo.safeFindFirstChild(workspace, "Interactables", _F)
							local cc = (ca and bo.safeFindFirstChild(ca, "Trainings", _F))
								or bo.safeFindFirstChild(workspace, "Trainings", _F)
							if cc then
								for _, ce in _ip(bo.safeGetChildren(cc)) do
									if bo.safeIsA(ce, "Model") or bo.safeIsA(ce, "BasePart") then
										b_[ce] = _T
										_tin(b9, { Instance = ce, Name = ce.Name })
									end
								end
							end
							local ce = { "PunchingBag", "Punching Bag", "HeavyBag" }
							for _, t in _ip(bW) do
								_tin(ce, t)
							end
							b6(cc or workspace, ce, b9, b_)
							return b9
						end
						local function b9()
							local b_ = {}
							local ca = {}
							if not workspace then
								return b_
							end
							local cc = bo.safeFindFirstChild(workspace, "Map", _F)
							for _, ce in _ip({ "Buildings", "Zones" }) do
								local cg = (cc and bo.safeFindFirstChild(cc, ce, _F))
									or bo.safeFindFirstChild(workspace, ce, _T)
								if cg then
									for _, ci in _ip(bo.safeGetChildren(cg)) do
										if bo.safeIsA(ci, "Model") or bo.safeIsA(ci, "BasePart") then
											if not ca[ci] then
												ca[ci] = _T
												_tin(b_, { Instance = ci, Name = ci.Name })
											end
										end
									end
								end
							end
							if #b_ == 0 then
								b6(cc or workspace, bU, b_, ca)
							end
							return b_
						end
						local function b_()
							local ca = {}
							local cc = {}
							if not workspace then
								return ca
							end
							local ce = bo.safeFindFirstChild(workspace, "Map", _F)
							for _, cg in _ip({ "Bus Stops", "BusStops" }) do
								local ci = (ce and bo.safeFindFirstChild(ce, cg, _F))
									or bo.safeFindFirstChild(workspace, cg, _T)
								if ci then
									for _, cj in _ip(bo.safeGetChildren(ci)) do
										if bo.safeIsA(cj, "Model") or bo.safeIsA(cj, "BasePart") then
											if not cc[cj] then
												cc[cj] = _T
												_tin(ca, { Instance = cj, Name = cj.Name })
											end
										end
									end
								end
							end
							if #ca == 0 then
								b6(ce or workspace, bV, ca, cc)
							end
							return ca
						end
						local function ca()
							local cc = {}
							local ce = {}
							if not workspace then
								return cc
							end
							b6(workspace, { "Patient", "Bed", "ATM", "JobBoard", "Job Board" }, cc, ce)
							return cc
						end
						bo.formatDuration = bX
						bo.redactPlayerNames = bY
						bo.getPlayerDropdownValues = bZ
						bo.parseWhitelist = b0
						bo.getPlayerSummaryStats = b2
						bo.isStaffPlayer = b3
						bo.getObjectPosition = b4
						bo.getObjectAdornee = b5
						bo.collectImportantNPCs = b7
						bo.collectTrainingStations = b8
						bo.collectBuildings = b9
						bo.collectBusStops = b_
						bo.collectPatientsAndMedical = ca
					end
					do
						local bT = a2("Drawing")
						local bU = type(bT) == "table" and type(bT.new) == "function"
						local bV = {
							["JetBrains Mono"] = Enum.Font.Code,
							["Roboto Mono"] = Enum.Font.RobotoMono,
							["Courier Prime"] = Enum.Font.Code,
							["Overpass Mono"] = Enum.Font.Code,
							["Poppins"] = Enum.Font.GothamMedium,
							["Orbitron"] = Enum.Font.SciFi,
							["Press Start 2P"] = Enum.Font.Arcade,
							["Bangers"] = Enum.Font.Bangers,
							["Black Ops One"] = Enum.Font.Oswald,
							["Russo One"] = Enum.Font.GothamBold,
							["Highway Gothic"] = Enum.Font.Highway,
							["LegacyArial"] = Enum.Font.Legacy,
							["Zekton"] = Enum.Font.SciFi,
							["Quantico"] = Enum.Font.Code,
							["Merriweather"] = Enum.Font.Merriweather,
						}
						local function bW()
							local bX = a2("gethui")
							if type(bX) == "function" then
								local ok, bY = _pc(bX)
								if ok and bY then
									return bY
								end
							end
							if bi then
								return bi
							end
							if bm then
								return bo.safeFindFirstChild(bm, "PlayerGui", _F)
							end
							return nil
						end
						local function bX()
							if M3.Overlay.ScreenGui and M3.Overlay.ScreenGui.Parent then
								return M3.Overlay.ScreenGui
							end
							local bY = bW()
							if not bY then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = "ZeroRyuOverlayESP"
							sg.ResetOnSpawn = _F
							sg.IgnoreGuiInset = _T
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							sg.DisplayOrder = 9998
							_pc(function()
								sg.Parent = bY
							end)
							M3.Overlay.ScreenGui = sg
							return sg
						end
						local function bY(bZ)
							if bZ ~= nil then
								_pc(function()
									if type(bZ.Remove) == "function" then
										bZ:Remove()
									elseif type(bZ.Destroy) == "function" then
										bZ:Destroy()
									end
								end)
							end
						end
						local function bZ(b0)
							local b1 = M3.Overlay.Cache[b0]
							if b1 then
								bY(b1.Root)
								bY(b1.Highlight)
								bY(b1.Tracer)
								M3.Overlay.Cache[b0] = nil
							end
							local b2 = M3.Overlay.DrawingCache[b0]
							if b2 then
								for _, d in _pr(b2) do
									if type(d) == "table" then
										for _, b3 in _pr(d) do
											bY(b3)
										end
									else
										bY(d)
									end
								end
								M3.Overlay.DrawingCache[b0] = nil
							end
						end
						local function b0()
							for b1 in _pr(M3.Overlay.Cache) do
								bZ(b1)
							end
							for b1 in _pr(M3.Overlay.DrawingCache) do
								bZ(b1)
							end
							if M3.Overlay.ScreenGui then
								bY(M3.Overlay.ScreenGui)
								M3.Overlay.ScreenGui = nil
							end
						end
						local function b1(sg)
							local b2 = _iw("Frame")
							b2.Name = "ESPEntry"
							b2.BackgroundTransparency = 1
							b2.Visible = _F
							b2.Parent = sg
							local b3 = _iw("Frame")
							b3.Name = "Box"
							b3.BackgroundTransparency = 1
							b3.BorderSizePixel = 0
							b3.Size = _us(1, 1)
							b3.Parent = b2
							local b4 = _iw("UIStroke")
							b4.Thickness = 1.5
							b4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							b4.Parent = b3
							local b5 = _iw("UIGradient")
							b5.Rotation = 90
							b5.Parent = b4
							local b6 = {}
							for i = 1, 8 do
								local b7 = _iw("Frame")
								b7.Name = "Corner" .. _ts(i)
								b7.BorderSizePixel = 0
								b7.Visible = _F
								b7.Parent = b2
								b6[i] = b7
							end
							local b7 = _iw("Frame")
							b7.Name = "HPBg"
							b7.BackgroundColor3 = _cr(15, 15, 18)
							b7.BorderSizePixel = 0
							b7.Size = _un(0, 4, 1, 0)
							b7.Position = _un(0, -7, 0, 0)
							b7.Parent = b2
							local b8 = _iw("Frame")
							b8.Name = "HPFill"
							b8.BorderSizePixel = 0
							b8.AnchorPoint = _v2(0, 1)
							b8.Position = _us(0, 1)
							b8.Size = _us(1, 1)
							b8.Parent = b7
							local b9 = _iw("TextLabel")
							b9.Name = "Info"
							b9.BackgroundTransparency = 1
							b9.TextStrokeTransparency = 0.25
							b9.TextYAlignment = Enum.TextYAlignment.Top
							b9.TextXAlignment = Enum.TextXAlignment.Center
							b9.Size = _un(0, 220, 0, 110)
							b9.Position = _un(0.5, -110, 1, 4)
							b9.Font = Enum.Font.Code
							b9.TextSize = 13
							b9.Parent = b2
							local b_ = _iw("TextLabel")
							b_.Name = "Title"
							b_.BackgroundTransparency = 1
							b_.TextStrokeTransparency = 0.25
							b_.TextYAlignment = Enum.TextYAlignment.Bottom
							b_.TextXAlignment = Enum.TextXAlignment.Center
							b_.Size = _un(0, 220, 0, 20)
							b_.Position = _un(0.5, -110, 0, -22)
							b_.Font = Enum.Font.Code
							b_.TextSize = 13
							b_.Parent = b2
							local ca = _iw("Frame")
							ca.Name = "Tracer"
							ca.BorderSizePixel = 0
							ca.AnchorPoint = _v2(0.5, 0.5)
							ca.Visible = _F
							ca.Parent = sg
							local hl = _iw("Highlight")
							hl.Name = "ZeroRyuCham"
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Enabled = _F
							return {
								Root = b2,
								Box = b3,
								Stroke = b4,
								Gradient = b5,
								Corners = b6,
								HPBg = b7,
								HPFill = b8,
								Info = b9,
								NameLbl = b_,
								Tracer = ca,
								Highlight = hl,
							}
						end
						local function b2(b3)
							local ok, d = _pc(bT.new, b3)
							if ok and d then
								_pc(function()
									d.Visible = _F
								end)
								return d
							end
							return nil
						end
						local function b3()
							local b4 = {}
							for i = 1, 12 do
								b4[i] = b2("Line")
							end
							return {
								Box = b2("Square"),
								BoxOutline = b2("Square"),
								HPBarBg = b2("Square"),
								HPBarFill = b2("Square"),
								Tracer = b2("Line"),
								NameText = b2("Text"),
								InfoText = b2("Text"),
								Lines3D = b4,
							}
						end
						local function b4(de)
							if not de then
								return
							end
							for k, b5 in _pr(de) do
								if k == "Lines3D" and type(b5) == "table" then
									for _, l in _ip(b5) do
										_pc(function()
											l.Visible = _F
										end)
									end
								elseif b5 ~= nil then
									_pc(function()
										b5.Visible = _F
									end)
								end
							end
						end
						local function b5(b6, b7, b8)
							local b9, cf = _pc(function()
								return b8.CFrame
							end)
							if not b9 or not cf then
								return nil
							end
							local b_ = cf.Position + _vn(0, 3.1, 0)
							local ca = cf.Position - _vn(0, 3.4, 0)
							local cc, tv, ce = _pc(b6.WorldToViewportPoint, b6, b_)
							local cg, bv, ci = _pc(b6.WorldToViewportPoint, b6, ca)
							if not cc or not cg or (not ce and not ci) or tv.Z <= 0 or bv.Z <= 0 then
								return nil
							end
							local cj = _mx(_ma(bv.Y - tv.Y), 14)
							local ck = _mx(cj * 0.62, 10)
							local cx = (tv.X + bv.X) * 0.5
							local cl = _mn(tv.Y, bv.Y)
							local cm = cx - ck * 0.5
							return { X = cm, Y = cl, W = ck, H = cj, CX = cx, CY = cl + cj * 0.5, Depth = tv.Z, CF = cf }
						end
						local function b6(b7, b8, b9, b_)
							if b7 == bm and not bt("ShowLocalESP", _F) then
								return _F
							end
							local ca = bt("ESPTargetOnly", _F)
							local cc = _ts(bt("ESPTargetPlayer", "") or "")
							if ca and #cc > 0 and cc ~= "-- None --" and b7.Name ~= cc then
								return _F
							end
							if bt("ESPNearestOnly", _F) and b7 ~= b9 then
								return _F
							end
							local ce = _ts(b7.Name or ""):lower()
							local cg = _ts(b7.DisplayName or ""):lower()
							if b_[ce] or b_[cg] then
								return _F
							end
							local ci = bo.safeGetRoot(b7)
							if not ci then
								return _F
							end
							if b8 then
								local cj, ck = _pc(function()
									return (ci.Position - b8.Position).Magnitude
								end)
								local cl = _tn(bt("ESPDist", 5000)) or 5000
								if cj and ck > cl then
									return _F
								end
							end
							return _T
						end
						local function b7(b8, b9)
							local b_ = {}
							local ca = bo.getPlayerSummaryStats(b8)
							if bt("ESPShowHP", _T) then
								_tin(b_, _sf("%d/%d HP", _mf(ca.HP), _mf(ca.MaxHP)))
							end
							if bt("ESPShowDist", _T) then
								_tin(b_, _sf("[%.0fm]", b9))
							end
							if bt("ESPShowWeapon", _T) and ca.Weapon then
								_tin(b_, _ts(ca.Weapon))
							end
							if bt("ESPShowStats", _T) then
								if bt("ryu_esp_clan", aZ.ESPShowClan) and ca.Clan ~= nil then
									_tin(b_, "Clan: " .. _ts(ca.Clan))
								end
								if bt("ryu_esp_style", aZ.ESPShowStyle) and ca.Style ~= nil then
									_tin(b_, "Style: " .. _ts(ca.Style))
								end
								if bt("ryu_esp_bounty", aZ.ESPShowBounty) and ca.Bounty ~= nil then
									_tin(b_, "Bounty: " .. _ts(ca.Bounty))
								end
								if bt("ryu_esp_power", aZ.ESPShowPower) and ca.TotalPower ~= nil then
									_tin(b_, "Power: " .. _ts(ca.TotalPower))
								end
								if bt("ryu_esp_potential", aZ.ESPShowPotential) and ca.Potential ~= nil then
									_tin(b_, "Potential: " .. _ts(ca.Potential))
								end
								if bt("ryu_esp_stam", aZ.ESPShowStam) and ca.Stamina ~= nil then
									_tin(b_, "Stam: " .. _ts(ca.Stamina))
								end
							end
							return b_, ca
						end
						local function b8(b9, w, h, b_, ca)
							local cc = _mx(_mf(_mn(w, h) * 0.25), 4)
							local ce = _mc(_tn(bt("ESPBoxThickness", 1)) or 1, 1, 4)
							local cg = {
								{ _uo(0, 0), _uo(cc, ce) },
								{ _uo(0, 0), _uo(ce, cc) },
								{ _uo(w - cc, 0), _uo(cc, ce) },
								{ _uo(w - ce, 0), _uo(ce, cc) },
								{ _uo(0, h - ce), _uo(cc, ce) },
								{ _uo(0, h - cc), _uo(ce, cc) },
								{ _uo(w - cc, h - ce), _uo(cc, ce) },
								{ _uo(w - ce, h - cc), _uo(ce, cc) },
							}
							for i, ci in _ip(b9) do
								ci.Visible = ca
								if ca then
									ci.Position = cg[i][1]
									ci.Size = cg[i][2]
									ci.BackgroundColor3 = b_
								end
							end
						end
						local function b9(b_, ca, cf, cc, ce)
							local cg = _vn(2.0, 3.1, 1.5)
							local ci = {
								cf * _vn(-cg.X, cg.Y, -cg.Z),
								cf * _vn(cg.X, cg.Y, -cg.Z),
								cf * _vn(cg.X, cg.Y, cg.Z),
								cf * _vn(-cg.X, cg.Y, cg.Z),
								cf * _vn(-cg.X, -cg.Y, -cg.Z),
								cf * _vn(cg.X, -cg.Y, -cg.Z),
								cf * _vn(cg.X, -cg.Y, cg.Z),
								cf * _vn(-cg.X, -cg.Y, cg.Z),
							}
							local cj = {}
							for i, wp in _ip(ci) do
								local ok, v, on = _pc(ca.WorldToViewportPoint, ca, wp)
								if not ok or not v or v.Z <= 0 then
									for _, l in _ip(b_) do
										_pc(function()
											l.Visible = _F
										end)
									end
									return
								end
								cj[i] = _v2(v.X, v.Y)
								if not on and i == 1 then
									cj[i] = _v2(v.X, v.Y)
								end
							end
							local ck =
								{ { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 1 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 5 }, { 1, 5 }, {
									2,
									6,
								}, {
									3,
									7,
								}, {
									4,
									8,
								} }
							for cl, cm in _ip(ck) do
								local l = b_[cl]
								if l then
									_pc(function()
										l.From = cj[cm[1]]
										l.To = cj[cm[2]]
										l.Color = cc
										l.Thickness = ce
										l.Visible = _T
									end)
								end
							end
						end
						local function b_()
							local ca = bt("PlayerESPEnabled", _F)
							if not ca then
								for cc in _pr(M3.Overlay.Cache) do
									bZ(cc)
								end
								for cc in _pr(M3.Overlay.DrawingCache) do
									bZ(cc)
								end
								return
							end
							local cc = bO()
							if not cc or not a5 then
								return
							end
							local ce = _ts(bt("ESPMode", "Hybrid") or "Hybrid")
							local cg = bU and (ce == "Drawing" or ce == "Hybrid")
							local ci = (not bU) or (ce == "Billboard" or ce == "Hybrid")
							local sg = ci and bX() or nil
							local cj = _ts(bt("ESPWhitelist", "") or "")
							if M3.Overlay.WhitelistRaw ~= cj then
								M3.Overlay.WhitelistRaw = cj
								M3.Overlay.WhitelistMap = bo.parseWhitelist(cj)
							end
							local ck = M3.Overlay.WhitelistMap
							local cl = bo.safeGetRoot(bm)
							local cm, cn = nil, math.huge
							if bt("ESPNearestOnly", _F) and cl then
								for _, p in _ip(a5:GetPlayers()) do
									if p ~= bm then
										local r = bo.safeGetRoot(p)
										if r then
											local co, d = _pc(function()
												return (r.Position - cl.Position).Magnitude
											end)
											if co and d < cn then
												cn = d
												cm = p
											end
										end
									end
								end
							end
							local co = bt("PlayerESPColor", _cr(0, 225, 255))
							if _tf(co) ~= "Color3" then
								co = _cr(0, 225, 255)
							end
							local cq = bt("BoxBotColor", _cr(255, 255, 255))
							if _tf(cq) ~= "Color3" then
								cq = _cr(255, 255, 255)
							end
							local cr = bt("ChamsColor", _cr(255, 255, 255))
							if _tf(cr) ~= "Color3" then
								cr = co
							end
							local cs = _tn(bt("ChamsFillT", 0.55)) or 0.55
							local ct = _ts(bt("BoxType", "2D") or "2D")
							local cu = bt("ESPBoxes", _T)
							local cw = bt("ESPChams", _F)
							local cy = bt("ESPGlow", _T)
							local cz = bt("ESPShowName", _T)
							local cA = bt("ESPTracers", _F)
							local cB = _ts(bt("ESPTracerOrigin", "Bottom") or "Bottom")
							local cC = _mc(_tn(bt("ESPBoxThickness", 1)) or 1, 1, 4)
							local cD = _mc(_tn(bt("EspTextSize", 13)) or 13, 10, 22)
							local cE = bV[_ts(bt("EspFont", "JetBrains Mono"))] or Enum.Font.Code
							local cF = cc.ViewportSize
							local cG = {}
							for _, p in _ip(a5:GetPlayers()) do
								cG[p] = _T
								local ch = bo.safeGetCharacter(p)
								local cH = bo.safeGetRoot(p)
								local cI = ch and cH and b6(p, cl, cm, ck)
								local cJ = cI and b5(cc, ch, cH) or nil
								if not cI or not cJ then
									if M3.Overlay.Cache[p] then
										M3.Overlay.Cache[p].Root.Visible = _F
										M3.Overlay.Cache[p].Tracer.Visible = _F
										M3.Overlay.Cache[p].Highlight.Enabled = _F
									end
									if M3.Overlay.DrawingCache[p] then
										b4(M3.Overlay.DrawingCache[p])
									end
								else
									local cK = 0
									if cl and cH then
										local cL, d = _pc(function()
											return (cH.Position - cl.Position).Magnitude
										end)
										if cL then
											cK = d
										end
									end
									local cL, cM = b7(p, cK)
									local cN = _tcc(cL, "\n")
									local cO = cM.MaxHP > 0 and _mc(cM.HP / cM.MaxHP, 0, 1) or 0
									local cP = _cr(_mf(255 * (1 - cO)), _mf(255 * cO), 70)
									local cQ = _v2(cF.X * 0.5, cF.Y)
									if cB == "Center" then
										cQ = _v2(cF.X * 0.5, cF.Y * 0.5)
									elseif cB == "Mouse" and a8 then
										local cR, cS = _pc(a8.GetMouseLocation, a8)
										if cR and cS then
											cQ = cS
										end
									end
									if ci and sg then
										local cR = M3.Overlay.Cache[p]
										if not cR then
											cR = b1(sg)
											M3.Overlay.Cache[p] = cR
										end
										cR.Root.Visible = _T
										cR.Root.Position = _uo(cJ.X, cJ.Y)
										cR.Root.Size = _uo(cJ.W, cJ.H)
										local cS = cu and ct == "Corner"
										cR.Box.Visible = cu and not cS and not cg
										cR.Stroke.Thickness = cC
										cR.Gradient.Color = ColorSequence.new(co, cq)
										b8(cR.Corners, cJ.W, cJ.H, co, cS)
										local cT = bt("ESPMaxHealthBar", _T) and bt("ESPShowHP", _T)
										cR.HPBg.Visible = cT
										if cT then
											cR.HPFill.Size = _us(1, cO)
											cR.HPFill.BackgroundColor3 = cP
										end
										cR.NameLbl.Visible = cz and not cg
										cR.NameLbl.Text = _ts(p.DisplayName or p.Name or "Player")
										cR.NameLbl.TextColor3 = co
										cR.NameLbl.Font = cE
										cR.NameLbl.TextSize = cD
										cR.Info.Visible = #cN > 0 and not cg
										cR.Info.Text = cN
										cR.Info.TextColor3 = _cr(235, 240, 245)
										cR.Info.Font = cE
										cR.Info.TextSize = _mx(cD - 1, 10)
										if cA and not cg then
											local cU = _v2(cJ.CX, cJ.Y + cJ.H)
											local cV = cU - cQ
											local cW = (cQ + cU) * 0.5
											cR.Tracer.Visible = _T
											cR.Tracer.BackgroundColor3 = co
											cR.Tracer.Position = _uo(cW.X, cW.Y)
											cR.Tracer.Size = _uo(cV.Magnitude, cC)
											cR.Tracer.Rotation = math.deg(math.atan2(cV.Y, cV.X))
										else
											cR.Tracer.Visible = _F
										end
										cR.Highlight.Enabled = cw or cy
										cR.Highlight.FillColor = cr
										cR.Highlight.OutlineColor = co
										cR.Highlight.FillTransparency = cw and cs or 0.94
										cR.Highlight.OutlineTransparency = cy and 0.1 or 1
										cR.Highlight.Adornee = ch
										cR.Highlight.Parent = ch
									end
									if cg then
										local de = M3.Overlay.DrawingCache[p]
										if not de then
											de = b3()
											M3.Overlay.DrawingCache[p] = de
										end
										if ct == "3D" and cu then
											_pc(function()
												if de.Box then
													de.Box.Visible = _F
												end
												if de.BoxOutline then
													de.BoxOutline.Visible = _F
												end
											end)
											b9(de.Lines3D, cc, cJ.CF, co, cC)
										else
											for _, l in _ip(de.Lines3D) do
												_pc(function()
													l.Visible = _F
												end)
											end
											if cu and ct == "2D" then
												_pc(function()
													if de.BoxOutline then
														de.BoxOutline.Position = _v2(cJ.X - 1, cJ.Y - 1)
														de.BoxOutline.Size = _v2(cJ.W + 2, cJ.H + 2)
														de.BoxOutline.Thickness = cC + 1
														de.BoxOutline.Color = _cn(0, 0, 0)
														de.BoxOutline.Filled = _F
														de.BoxOutline.Visible = bt("ESPOutlineEnabled", _T)
													end
													if de.Box then
														de.Box.Position = _v2(cJ.X, cJ.Y)
														de.Box.Size = _v2(cJ.W, cJ.H)
														de.Box.Thickness = cC
														de.Box.Color = co
														de.Box.Filled = _F
														de.Box.Visible = _T
													end
												end)
											else
												_pc(function()
													if de.Box then
														de.Box.Visible = _F
													end
													if de.BoxOutline then
														de.BoxOutline.Visible = _F
													end
												end)
											end
										end
										_pc(function()
											if de.Tracer then
												if cA then
													de.Tracer.From = cQ
													de.Tracer.To = _v2(cJ.CX, cJ.Y + cJ.H)
													de.Tracer.Color = co
													de.Tracer.Thickness = cC
													de.Tracer.Visible = _T
												else
													de.Tracer.Visible = _F
												end
											end
											if de.NameText then
												de.NameText.Text = _ts(p.DisplayName or p.Name or "Player")
												de.NameText.Position = _v2(cJ.CX, cJ.Y - cD - 4)
												de.NameText.Color = co
												de.NameText.Size = cD
												de.NameText.Center = _T
												de.NameText.Outline = bt("ESPOutlineEnabled", _T)
												de.NameText.Visible = cz
											end
											if de.InfoText then
												de.InfoText.Text = cN
												de.InfoText.Position = _v2(cJ.CX, cJ.Y + cJ.H + 3)
												de.InfoText.Color = _cr(235, 240, 245)
												de.InfoText.Size = _mx(cD - 1, 10)
												de.InfoText.Center = _T
												de.InfoText.Outline = bt("ESPOutlineEnabled", _T)
												de.InfoText.Visible = #cN > 0
											end
										end)
									elseif M3.Overlay.DrawingCache[p] then
										b4(M3.Overlay.DrawingCache[p])
									end
								end
							end
							for cH in _pr(M3.Overlay.Cache) do
								if not cG[cH] then
									bZ(cH)
								end
							end
							for cH in _pr(M3.Overlay.DrawingCache) do
								if not cG[cH] then
									bZ(cH)
								end
							end
						end
						bo.clearPlayerOverlay = bZ
						bo.clearAllOverlayESP = b0
						bo.renderPlayerOverlayESP = b_
					end
					do
						local function bT(bU, bV)
							local bW = bU[bV]
							if bW then
								_pc(function()
									if bW.Billboard then
										bW.Billboard:Destroy()
									end
								end)
								_pc(function()
									if bW.Highlight then
										bW.Highlight:Destroy()
									end
								end)
								bU[bV] = nil
							end
						end
						local function bU(bV)
							local bW = M3.WorldESP[bV]
							if type(bW) ~= "table" then
								return
							end
							for k in _pr(bW) do
								bT(bW, k)
							end
						end
						local function bV()
							for bW in _pr(M3.WorldESP) do
								bU(bW)
							end
						end
						local function bW(bX, bY, bZ, b0, b1, b2)
							local b3 = M3.WorldESP[bX]
							if type(b3) ~= "table" then
								return
							end
							if not bt(bY, _F) then
								bU(bX)
								return
							end
							local b4 = bt(bZ, b0)
							if _tf(b4) ~= "Color3" then
								b4 = b0
							end
							local b5 = _tn(bt("WorldEspDist", 4500)) or 4500
							local b6 = bo.safeGetRoot(bm)
							local b7 = nil
							if b6 then
								_pc(function()
									b7 = b6.Position
								end)
							end
							local b8 = {}
							local b9 = b1()
							for _, b_ in _ip(b9) do
								local ca = b_.Instance
								local cc = bo.getObjectAdornee(ca)
								local ce = bo.getObjectPosition(ca)
								if ca and cc and ce then
									local cg = b7 and (ce - b7).Magnitude or 0
									if cg <= b5 then
										b8[ca] = _T
										local ci = b3[ca]
										if not ci then
											local bb = _iw("BillboardGui")
											bb.Name = "ZeroRyuWorldESP"
											bb.AlwaysOnTop = _T
											bb.Size = _uo(180, 42)
											bb.StudsOffsetWorldSpace = _vn(0, 3.0, 0)
											local cj = _iw("TextLabel")
											cj.Size = _us(1, 1)
											cj.BackgroundTransparency = 1
											cj.TextStrokeTransparency = 0.3
											cj.Font = Enum.Font.Code
											cj.TextSize = 12
											cj.Parent = bb
											local hl = _iw("Highlight")
											hl.Name = "ZeroRyuWorldHL"
											hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
											hl.FillTransparency = 0.78
											hl.OutlineTransparency = 0.15
											ci = { Billboard = bb, Label = cj, Highlight = hl }
											b3[ca] = ci
										end
										ci.Billboard.Adornee = cc
										ci.Billboard.Parent = cc
										ci.Label.TextColor3 = b4
										ci.Label.Text = _sf("%s%s\n[%.0fm]", b2, _ts(b_.Name or "Target"), cg)
										ci.Highlight.Enabled = _T
										ci.Highlight.FillColor = b4
										ci.Highlight.OutlineColor = b4
										ci.Highlight.Adornee = ca
										ci.Highlight.Parent = ca
									end
								end
							end
							for b_ in _pr(b3) do
								if not b8[b_] then
									bT(b3, b_)
								end
							end
						end
						local function bX()
							bW(
								"ImportantNPCs",
								"ImportantNpcESP",
								"ImportantNpcESPColor",
								_cr(255, 195, 75),
								bo.collectImportantNPCs,
								"[NPC] "
							)
							bW(
								"Trainings",
								"TrainingStationESP",
								"TrainingStationESPColor",
								_cr(115, 235, 160),
								bo.collectTrainingStations,
								"[Train] "
							)
							bW(
								"Buildings",
								"BuildingESP",
								"BuildingESPColor",
								_cr(120, 185, 255),
								bo.collectBuildings,
								""
							)
							bW(
								"BusStops",
								"BusStopESP",
								"BusStopESPColor",
								_cr(210, 145, 255),
								bo.collectBusStops,
								"[Bus] "
							)
							bW(
								"Patients",
								"PatientESP",
								"PatientESPColor",
								_cr(255, 115, 130),
								bo.collectPatientsAndMedical,
								"[Job] "
							)
						end
						bo.clearWorldESPBucket = bU
						bo.clearAllWorldESP = bV
						bo.stepWorldESP = bX
					end
					do
						local function bT()
							if M3.LightingSaved or not a_ then
								return
							end
							local bU = {}
							_pc(function()
								bU.Brightness = a_.Brightness
								bU.ClockTime = a_.ClockTime
								bU.GlobalShadows = a_.GlobalShadows
								bU.FogStart = a_.FogStart
								bU.FogEnd = a_.FogEnd
								bU.Ambient = a_.Ambient
								bU.OutdoorAmbient = a_.OutdoorAmbient
							end)
							M3.LightingSaved = bU
						end
						local function bU()
							if not a_ then
								return
							end
							local bV = bt("FullBright", _F)
							local bW = bt("NoFog", _F)
							local bX = bt("CustomAmbient", _F)
							local bY = bt("ForceTime", _F)
							if bV or bW or bX or bY then
								bT()
								if bV then
									_pc(function()
										a_.Brightness = 2
										a_.GlobalShadows = _F
									end)
								end
								if bW then
									_pc(function()
										a_.FogStart = 1e6
										a_.FogEnd = 1e6
									end)
									for _, bZ in _ip(bo.safeGetChildren(a_)) do
										if bo.safeIsA(bZ, "Atmosphere") then
											if M3.EffectsSaved[bZ] == nil then
												local ok, b0 = _pc(function()
													return bZ.Density
												end)
												if ok then
													M3.EffectsSaved[bZ] = b0
												end
											end
											_pc(function()
												bZ.Density = 0
											end)
										end
									end
								end
								if bX then
									local bZ = bt("AmbientColor", _cr(185, 185, 195))
									if _tf(bZ) == "Color3" then
										_pc(function()
											a_.Ambient = bZ
											a_.OutdoorAmbient = bZ
										end)
									end
								end
								if bY then
									local hr = _mc(_tn(bt("ForceHour", 14)) or 14, 0, 24)
									_pc(function()
										a_.ClockTime = hr
									end)
								end
							elseif M3.LightingSaved then
								local s = M3.LightingSaved
								_pc(function()
									if s.Brightness ~= nil then
										a_.Brightness = s.Brightness
									end
									if s.ClockTime ~= nil then
										a_.ClockTime = s.ClockTime
									end
									if s.GlobalShadows ~= nil then
										a_.GlobalShadows = s.GlobalShadows
									end
									if s.FogStart ~= nil then
										a_.FogStart = s.FogStart
									end
									if s.FogEnd ~= nil then
										a_.FogEnd = s.FogEnd
									end
									if s.Ambient ~= nil then
										a_.Ambient = s.Ambient
									end
									if s.OutdoorAmbient ~= nil then
										a_.OutdoorAmbient = s.OutdoorAmbient
									end
								end)
								for bZ, b0 in _pr(M3.EffectsSaved) do
									if bZ and bZ.Parent then
										_pc(function()
											bZ.Density = b0
										end)
									end
								end
								M3.EffectsSaved = {}
								M3.LightingSaved = nil
							end
						end
						local function bV()
							local bW = 0
							if workspace then
								local bX = bo.safeFindFirstChild(workspace, "VFXFolder", _F)
								if bX then
									for _, c in _ip(bo.safeGetChildren(bX)) do
										local ok = _pc(function()
											c:Destroy()
										end)
										if ok then
											bW += 1
										end
									end
								end
								for _, bY in _ip(bo.safeGetDescendants(workspace)) do
									if bo.safeIsA(bY, "ParticleEmitter") or bo.safeIsA(bY, "Trail") then
										_pc(function()
											bY.Enabled = _F
										end)
										bW += 1
									end
								end
							end
							bq("Visuals", _sf("Cleaned %d VFX / particle effects", bW), 2, "Success")
						end
						local function bW(bX, bY)
							aZ.FOVChanger = bX == _T
							if bY ~= nil then
								aZ.FOVValue = _mc(_tn(bY) or 75, 30, 120)
							end
							local bZ = bO()
							if not bZ then
								return
							end
							if aZ.FOVChanger then
								if M3.SavedFOV == nil then
									_pc(function()
										M3.SavedFOV = bZ.FieldOfView
									end)
								end
								_pc(function()
									bZ.FieldOfView = aZ.FOVValue
								end)
							elseif M3.SavedFOV ~= nil then
								_pc(function()
									bZ.FieldOfView = M3.SavedFOV
								end)
								M3.SavedFOV = nil
							end
						end
						local function bX(bY)
							aZ.InfZoom = bY == _T
							if not bm then
								return
							end
							if aZ.InfZoom then
								if M3.SavedMaxZoom == nil then
									_pc(function()
										M3.SavedMaxZoom = bm.CameraMaxZoomDistance
									end)
								end
								_pc(function()
									bm.CameraMaxZoomDistance = 10000
								end)
							elseif M3.SavedMaxZoom ~= nil then
								_pc(function()
									bm.CameraMaxZoomDistance = M3.SavedMaxZoom
								end)
								M3.SavedMaxZoom = nil
							end
						end
						local function bY(bZ, b0)
							aZ.SpectateEnabled = bZ == _T
							if b0 ~= nil then
								aZ.SpectateTarget = _ts(b0)
							end
							local b1 = bO()
							if not b1 then
								return
							end
							if not aZ.SpectateEnabled then
								M3.SpectatingTarget = nil
								local b2 = bo.safeGetHumanoid(bm)
								if b2 then
									_pc(function()
										b1.CameraSubject = b2
									end)
								end
								return
							end
							local b2 = _ts(bt("SpectateTarget", aZ.SpectateTarget) or "")
							if #b2 == 0 or b2 == "-- None --" or not a5 then
								M3.SpectatingTarget = nil
								return
							end
							local b3 = bo.safeFindFirstChild(a5, b2, _F)
							local b4 = b3 and bo.safeGetHumanoid(b3)
							if b4 then
								M3.SpectatingTarget = b3
								_pc(function()
									b1.CameraSubject = b4
								end)
							end
						end
						local function bZ(b0)
							aZ.Freecam = b0 == _T
							local b1 = bO()
							if aZ.Freecam then
								if M3.Freecam.Active then
									return
								end
								M3.Freecam.Active = _T
								if b1 then
									_pc(function()
										M3.Freecam.SavedType = b1.CameraType
										M3.Freecam.CF = b1.CFrame
										local rx, ry = b1.CFrame:ToEulerAnglesYXZ()
										M3.Freecam.Pitch = rx
										M3.Freecam.Yaw = ry
										b1.CameraType = Enum.CameraType.Scriptable
									end)
								end
								local b2 = bo.safeGetRoot(bm)
								if b2 then
									_pc(function()
										b2.Anchored = _T
									end)
								end
							else
								if not M3.Freecam.Active then
									return
								end
								M3.Freecam.Active = _F
								if b1 then
									_pc(function()
										b1.CameraType = M3.Freecam.SavedType or Enum.CameraType.Custom
									end)
								end
								M3.Freecam.SavedType = nil
								M3.Freecam.CF = nil
								if not bt("FreezeChar", _F) then
									local b2 = bo.safeGetRoot(bm)
									if b2 then
										_pc(function()
											b2.Anchored = _F
										end)
									end
								end
							end
						end
						local function b0(dt)
							local b1 = _mn(_tn(dt) or 0.016, 0.1)
							local b2 = bO()
							if not b2 then
								return
							end
							if bt("FOVChanger", _F) then
								local b3 = _mc(_tn(bt("FOVValue", 75)) or 75, 30, 120)
								_pc(function()
									if _ma(b2.FieldOfView - b3) > 0.1 then
										b2.FieldOfView = b3
									end
								end)
							end
							if M3.Freecam.Active and M3.Freecam.CF and a8 then
								local b3 = _V2.zero
								_pc(function()
									if a8:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
										b3 = a8:GetMouseDelta()
									end
								end)
								M3.Freecam.Yaw -= b3.X * 0.004
								M3.Freecam.Pitch = _mc(M3.Freecam.Pitch - b3.Y * 0.004, -1.5, 1.5)
								local b4 = _CF.fromEulerAnglesYXZ(M3.Freecam.Pitch, M3.Freecam.Yaw, 0)
								local b5 = _V3.zero
								_pc(function()
									if a8:IsKeyDown(Enum.KeyCode.W) then
										b5 += b4.LookVector
									end
									if a8:IsKeyDown(Enum.KeyCode.S) then
										b5 -= b4.LookVector
									end
									if a8:IsKeyDown(Enum.KeyCode.D) then
										b5 += b4.RightVector
									end
									if a8:IsKeyDown(Enum.KeyCode.A) then
										b5 -= b4.RightVector
									end
									if a8:IsKeyDown(Enum.KeyCode.E) or a8:IsKeyDown(Enum.KeyCode.Space) then
										b5 += _V3.yAxis
									end
									if a8:IsKeyDown(Enum.KeyCode.Q) or a8:IsKeyDown(Enum.KeyCode.LeftControl) then
										b5 -= _V3.yAxis
									end
								end)
								local b6 = _mc(_tn(bt("FreecamSpeed", 75)) or 75, 10, 400)
								_pc(function()
									if a8:IsKeyDown(Enum.KeyCode.LeftShift) then
										b6 *= 2.5
									end
								end)
								local b7 = M3.Freecam.CF.Position
								if b5.Magnitude > 0 then
									b7 += b5.Unit * b6 * b1
								end
								M3.Freecam.CF = _cf(b7) * b4
								_pc(function()
									b2.CameraType = Enum.CameraType.Scriptable
									b2.CFrame = M3.Freecam.CF
								end)
							elseif bt("SpectateEnabled", _F) then
								bY(_T, bt("SpectateTarget", aZ.SpectateTarget))
							end
						end
						local function b1(b2)
							aZ.GraphicsOptimizer = b2 == _T
							if a_ then
								if aZ.GraphicsOptimizer then
									bT()
									_pc(function()
										a_.GlobalShadows = _F
									end)
									for _, fx in _ip(bo.safeGetChildren(a_)) do
										if bo.safeIsA(fx, "PostEffect") then
											if M3.EffectsSaved[fx] == nil then
												local ok, b3 = _pc(function()
													return fx.Enabled
												end)
												if ok then
													M3.EffectsSaved[fx] = b3
												end
											end
											_pc(function()
												fx.Enabled = _F
											end)
										end
									end
								else
									for fx, b3 in _pr(M3.EffectsSaved) do
										if fx and fx.Parent and type(b3) == "boolean" then
											_pc(function()
												fx.Enabled = b3
											end)
										end
									end
									if
										not bt("FullBright", _F)
										and not bt("NoFog", _F)
										and not bt("CustomAmbient", _F)
										and not bt("ForceTime", _F)
									then
										bU()
									end
								end
							end
							if workspace then
								local b3 = bo.safeFindFirstChildOfClass(workspace, "Terrain")
								if b3 then
									if aZ.GraphicsOptimizer then
										if not M3.TerrainSaved then
											_pc(function()
												M3.TerrainSaved = {
													WaterWaveSize = b3.WaterWaveSize,
													WaterWaveSpeed = b3.WaterWaveSpeed,
													WaterReflectance = b3.WaterReflectance,
													WaterTransparency = b3.WaterTransparency,
												}
											end)
										end
										_pc(function()
											b3.WaterWaveSize = 0
											b3.WaterWaveSpeed = 0
											b3.WaterReflectance = 0
											b3.WaterTransparency = 0
										end)
									elseif M3.TerrainSaved then
										local ts = M3.TerrainSaved
										_pc(function()
											b3.WaterWaveSize = ts.WaterWaveSize
											b3.WaterWaveSpeed = ts.WaterWaveSpeed
											b3.WaterReflectance = ts.WaterReflectance
											b3.WaterTransparency = ts.WaterTransparency
										end)
										M3.TerrainSaved = nil
									end
								end
								for _, b4 in _ip(bo.safeGetDescendants(workspace)) do
									if
										bo.safeIsA(b4, "ParticleEmitter")
										or bo.safeIsA(b4, "Beam")
										or bo.safeIsA(b4, "Trail")
									then
										if aZ.GraphicsOptimizer then
											_pc(function()
												b4.Enabled = _F
											end)
										end
									elseif bo.safeIsA(b4, "BasePart") and aZ.GraphicsOptimizer then
										_pc(function()
											b4.CastShadow = _F
										end)
									end
								end
							end
						end
						local function b2()
							for b3, b4 in _pr(M3.HiddenParts) do
								if b3 and b3.Parent then
									_pc(function()
										b3.Transparency = b4
									end)
								end
							end
							M3.HiddenParts = {}
						end
						local function b3()
							if not bt("HidePlayers", _F) then
								if next(M3.HiddenParts) ~= nil then
									b2()
								end
								return
							end
							if not a5 then
								return
							end
							for _, b4 in _ip(a5:GetPlayers()) do
								if b4 ~= bm then
									local ch = bo.safeGetCharacter(b4)
									if ch then
										for _, b5 in _ip(bo.safeGetDescendants(ch)) do
											if bo.safeIsA(b5, "BasePart") or bo.safeIsA(b5, "Decal") then
												if M3.HiddenParts[b5] == nil then
													local ok, tr = _pc(function()
														return b5.Transparency
													end)
													if ok then
														M3.HiddenParts[b5] = tr
													end
												end
												_pc(function()
													b5.Transparency = 1
												end)
											end
										end
									end
								end
							end
						end
						local function b4(b5)
							aZ.HidePlayers = b5 == _T
							if not aZ.HidePlayers then
								b2()
							else
								b3()
							end
						end
						local function b5(b6)
							aZ.Disable3DRendering = b6 == _T
							if a7 and type(a7.Set3dRenderingEnabled) == "function" then
								_pc(a7.Set3dRenderingEnabled, a7, not aZ.Disable3DRendering)
							end
						end
						local function b6(b7)
							aZ.HideScreenAFK = b7 == _T
							if aZ.HideScreenAFK then
								if not M3.HideScreenGui or not M3.HideScreenGui.Parent then
									local b8 = nil
									local b9 = a2("gethui")
									if type(b9) == "function" then
										local ok, b_ = _pc(b9)
										if ok and b_ then
											b8 = b_
										end
									end
									b8 = b8 or bi or (bm and bo.safeFindFirstChild(bm, "PlayerGui", _F))
									if not b8 then
										return
									end
									local sg = _iw("ScreenGui")
									sg.Name = "ZeroRyuHideScreenAFK"
									sg.ResetOnSpawn = _F
									sg.IgnoreGuiInset = _T
									sg.DisplayOrder = 10000
									_pc(function()
										sg.Parent = b8
									end)
									local bg = _iw("Frame")
									bg.Size = _us(1, 1)
									bg.BackgroundColor3 = _cr(10, 12, 16)
									bg.BorderSizePixel = 0
									bg.Parent = sg
									local b_ = _iw("TextLabel")
									b_.Size = _un(1, -40, 0, 42)
									b_.Position = _un(0, 20, 0.42, 0)
									b_.BackgroundTransparency = 1
									b_.Font = Enum.Font.GothamBold
									b_.TextSize = 28
									b_.TextColor3 = _cr(235, 242, 255)
									b_.Text = "KATALYST — RYUJIN (AFK MODE)"
									b_.Parent = bg
									local ca = _iw("TextLabel")
									ca.Size = _un(1, -40, 0, 56)
									ca.Position = _un(0, 20, 0.42, 48)
									ca.BackgroundTransparency = 1
									ca.Font = Enum.Font.Code
									ca.TextSize = 15
									ca.TextColor3 = _cr(165, 180, 205)
									ca.Text = "Hide Screen covers your screen with the banner while you're away."
									ca.Parent = bg
									M3.HideScreenGui = sg
									M3.HideScreenLabel = ca
								end
								M3.HideScreenGui.Enabled = _T
							elseif M3.HideScreenGui then
								_pc(function()
									M3.HideScreenGui:Destroy()
								end)
								M3.HideScreenGui = nil
								M3.HideScreenLabel = nil
							end
						end
						local function b7(b8, b9)
							aZ.FPSCapEnabled = b8 == _T
							if b9 ~= nil then
								aZ.FPSCap = _mc(_tn(b9) or 60, 15, 240)
							end
							local b_ = a2("setfpscap")
							if type(b_) == "function" then
								if aZ.FPSCapEnabled then
									_pc(b_, aZ.FPSCap)
								else
									_pc(b_, 0)
								end
							end
						end
						local function b8()
							if bh and type(bh.GetTotalMemoryUsageMb) == "function" then
								local ok, mb = _pc(bh.GetTotalMemoryUsageMb, bh)
								if ok and type(mb) == "number" then
									return _sf("%.0f MB", mb)
								end
							end
							return "-- MB"
						end
						local function b9()
							local b_ = b8()
							local ca = bo.formatDuration(os.clock() - M3.StartTime)
							local cc = _sf("%d fps  |  Memory: %s  |  Uptime: %s", _mf(M3.FPSValue + 0.5), b_, ca)
							if M3.Labels.PerfInfo and type(M3.Labels.PerfInfo.SetText) == "function" then
								_pc(M3.Labels.PerfInfo.SetText, M3.Labels.PerfInfo, cc)
							end
							if M3.HideScreenLabel and M3.HideScreenGui and M3.HideScreenGui.Parent then
								_pc(function()
									M3.HideScreenLabel.Text = cc
								end)
							end
						end
						bo.applyLightingExtended = bU
						bo.clearVFXAndDecals = bV
						bo.setFOVEnabled = bW
						bo.setInfZoomEnabled = bX
						bo.setSpectateTarget = bY
						bo.setFreecamEnabled = bZ
						bo.stepCameraRender = b0
						bo.applyGraphicsOptimizer = b1
						bo.stepHidePlayers = b3
						bo.setHidePlayersEnabled = b4
						bo.setDisable3DRendering = b5
						bo.setHideScreenAFK = b6
						bo.applyFPSCap = b7
						bo.getMemoryUsageText = b8
						bo.stepPerfLabel = b9
					end
					do
						local bT = "ZeroRyuOrigTrans"
						local function bU(bV)
							aZ.InvisibleChar = bV == _T
							local ch = bo.safeGetCharacter(bm)
							if not ch then
								return
							end
							for _, bW in _ip(bo.safeGetDescendants(ch)) do
								if bo.safeIsA(bW, "BasePart") or bo.safeIsA(bW, "Decal") then
									if aZ.InvisibleChar then
										local bX = bo.safeGetAttribute(bW, bT)
										if bX == nil then
											local ok, bY = _pc(function()
												return bW.Transparency
											end)
											if ok then
												bo.safeSetAttribute(bW, bT, bY)
											end
										end
										_pc(function()
											bW.Transparency = 1
										end)
									else
										local bX = bo.safeGetAttribute(bW, bT)
										if bX ~= nil then
											_pc(function()
												bW.Transparency = bX
											end)
											bo.safeSetAttribute(bW, bT, nil)
										end
									end
								end
							end
						end
						local function bV(bW)
							aZ.BigHead = bW == _T
							local bX = bo.safeGetHumanoid(bm)
							if not bX then
								return
							end
							local bY = bo.safeFindFirstChild(bX, "HeadScale", _F)
							if bY and bo.safeIsA(bY, "NumberValue") then
								_pc(function()
									bY.Value = aZ.BigHead and 3 or (_tn(aZ.CharScale) or 1)
								end)
							elseif aZ.BigHead then
								bq("Character", "No head scale (R6 avatar)", 2, "Warning")
							end
						end
						local function bW(bX)
							local s = _mc(_tn(bX) or 1, 0.3, 5)
							aZ.CharScale = s
							local bY = bo.safeGetHumanoid(bm)
							if not bY then
								return
							end
							local bZ = _F
							for _, b0 in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = bo.safeFindFirstChild(bY, b0, _F)
								if nv and bo.safeIsA(nv, "NumberValue") then
									_pc(function()
										nv.Value = (b0 == "HeadScale" and aZ.BigHead) and 3 or s
									end)
									bZ = _T
								end
							end
							if not bZ and _ma(s - 1) > 0.01 then
								bq("Character", "No scale values found (R6 avatar)", 2, "Warning")
							end
						end
						local function bX(bY)
							aZ.NoAnimations = bY == _T
							if M3.NoAnimConn then
								_pc(function()
									M3.NoAnimConn:Disconnect()
								end)
								M3.NoAnimConn = nil
							end
							local ch = bo.safeGetCharacter(bm)
							if not ch then
								return
							end
							local bZ = bo.safeFindFirstChild(ch, "Animate", _F)
							if bZ and bo.safeIsA(bZ, "LocalScript") then
								_pc(function()
									bZ.Disabled = aZ.NoAnimations
								end)
							end
							local b0 = bo.safeGetHumanoid(bm)
							if b0 and aZ.NoAnimations then
								local b1 = bo.safeFindFirstChildOfClass(b0, "Animator")
								local b2 = b1 or b0
								local b3, b4 = _pc(function()
									return b2:GetPlayingAnimationTracks()
								end)
								if b3 and type(b4) == "table" then
									for _, tr in _ip(b4) do
										_pc(function()
											tr:Stop(0)
										end)
									end
								end
							end
						end
						local function bY(bZ)
							aZ.SimRadiusUnlock = bZ == _T
							if not bm then
								return
							end
							local b0 = a2("setsimulationradius")
							if type(b0) == "function" then
								_pc(b0, aZ.SimRadiusUnlock and 1000 or 100)
							end
							local b1 = a2("sethiddenproperty")
							if type(b1) == "function" then
								_pc(b1, bm, "SimulationRadius", aZ.SimRadiusUnlock and 1000 or 100)
							end
						end
						local function bZ()
							local b0 = bo.safeGetRoot(bm)
							if not b0 then
								bq("Character", "No character root found", 2, "Warning")
								return
							end
							_pc(function()
								b0.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							end)
						end
						local function b0()
							local b1 = bo.safeGetRoot(bm)
							if not b1 then
								bq("Character", "No character root found", 2, "Warning")
								return
							end
							_pc(function()
								b1.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
							end)
						end
						local function b1(dt)
							local b2 = _mn(_tn(dt) or 0.016, 0.1)
							local b3 = bo.safeGetRoot(bm)
							local b4 = bo.safeGetHumanoid(bm)
							if b3 then
								if bt("FreezeChar", _F) then
									_pc(function()
										b3.Anchored = _T
										b3.AssemblyLinearVelocity = _V3.zero
									end)
								elseif not M3.Freecam.Active then
									_pc(function()
										if b3.Anchored then
											b3.Anchored = _F
										end
									end)
								end
								if bt("SpinChar", _F) then
									local b5 = _mc(_tn(bt("SpinSpeed", 24)) or 24, 2, 100)
									M3.SpinAngle = (M3.SpinAngle + b5 * b2 * 6) % 360
									_pc(function()
										b3.AssemblyAngularVelocity = _vn(0, b5, 0)
									end)
									_pc(function()
										local b6 = b3.Position
										b3.CFrame = _cf(b6) * _ca(0, _mr(M3.SpinAngle), 0)
									end)
								end
							end
							if b4 then
								if bt("SitChar", _F) then
									_pc(function()
										b4.Sit = _T
									end)
								end
								if bt("RagdollChar", _F) then
									_pc(function()
										b4.PlatformStand = _T
									end)
								end
							end
							if bt("NoAnimations", _F) then
								local ch = bo.safeGetCharacter(bm)
								if ch ~= M3.NoAnimChar then
									M3.NoAnimChar = ch
									bX(_T)
								end
							end
							if bt("SimRadiusUnlock", _F) then
								local b5 = a2("sethiddenproperty")
								if type(b5) == "function" and bm then
									_pc(b5, bm, "SimulationRadius", 1000)
								end
							end
						end
						bo.applyInvisibleChar = bU
						bo.applyBigHead = bV
						bo.applyCharScale = bW
						bo.applyNoAnimEnabled = bX
						bo.applySimRadiusUnlock = bY
						bo.triggerSmallFling = bZ
						bo.triggerHighFling = b0
						bo.stepCharacterMods = b1
					end
					do
						local function bT()
							for bU, bV in _pr(M3.ChatSpyConns) do
								if bV then
									_pc(function()
										bV:Disconnect()
									end)
								end
								M3.ChatSpyConns[bU] = nil
							end
							if M3.ChatSpyGui then
								_pc(function()
									M3.ChatSpyGui:Destroy()
								end)
								M3.ChatSpyGui = nil
								M3.ChatSpyList = nil
							end
							M3.ChatSpyLines = {}
						end
						local function bU(bV, bW)
							local bX = _sf("[%s] %s", _ts(bV or "?"), _ts(bW or ""))
							_tin(M3.ChatSpyLines, bX)
							if #M3.ChatSpyLines > 40 then
								_trm(M3.ChatSpyLines, 1)
							end
							if M3.ChatSpyList and M3.ChatSpyList.Parent then
								_pc(function()
									M3.ChatSpyList.Text = _tcc(M3.ChatSpyLines, "\n")
								end)
							end
						end
						local function bV(bW)
							if not bW then
								return
							end
							local bX = "Chatted_" .. _ts(bW.Name or _ts(bW))
							if M3.ChatSpyConns[bX] then
								return
							end
							local bY, bZ = _pc(function()
								return bW.Chatted
							end)
							if bY and bZ and type(bZ.Connect) == "function" then
								local b0, b1 = _pc(bZ.Connect, bZ, function(b2)
									if bt("KenChatSpy", _F) then
										bU(bW.DisplayName or bW.Name, b2)
									end
								end)
								if b0 and b1 then
									M3.ChatSpyConns[bX] = b1
								end
							end
						end
						local function bW()
							local bX = bt("KenChatSpy", _F)
							if not bX then
								if M3.ChatSpyGui or next(M3.ChatSpyConns) ~= nil then
									bT()
								end
								return
							end
							if not M3.ChatSpyGui or not M3.ChatSpyGui.Parent then
								local bY = nil
								local bZ = a2("gethui")
								if type(bZ) == "function" then
									local ok, b0 = _pc(bZ)
									if ok and b0 then
										bY = b0
									end
								end
								bY = bY or bi or (bm and bo.safeFindFirstChild(bm, "PlayerGui", _F))
								if bY then
									local sg = _iw("ScreenGui")
									sg.Name = "ZeroRyuChatSpy"
									sg.ResetOnSpawn = _F
									sg.DisplayOrder = 9995
									_pc(function()
										sg.Parent = bY
									end)
									local b0 = _iw("Frame")
									b0.Size = _uo(360, 210)
									b0.Position = _un(0, 18, 1, -240)
									b0.BackgroundColor3 = _cr(14, 16, 22)
									b0.BackgroundTransparency = 0.12
									b0.BorderSizePixel = 0
									b0.Parent = sg
									local b1 = _iw("UICorner")
									b1.CornerRadius = UDim.new(0, 8)
									b1.Parent = b0
									local b2 = _iw("TextLabel")
									b2.Size = _un(1, -16, 0, 24)
									b2.Position = _uo(8, 4)
									b2.BackgroundTransparency = 1
									b2.Font = Enum.Font.GothamBold
									b2.TextSize = 13
									b2.TextXAlignment = Enum.TextXAlignment.Left
									b2.TextColor3 = _cr(220, 232, 255)
									b2.Text = "Ryujin Chat Spy"
									b2.Parent = b0
									local b3 = _iw("TextLabel")
									b3.Size = _un(1, -16, 1, -34)
									b3.Position = _uo(8, 28)
									b3.BackgroundTransparency = 1
									b3.Font = Enum.Font.Code
									b3.TextSize = 12
									b3.TextWrapped = _T
									b3.TextYAlignment = Enum.TextYAlignment.Top
									b3.TextXAlignment = Enum.TextXAlignment.Left
									b3.TextColor3 = _cr(205, 215, 228)
									b3.Text = _tcc(M3.ChatSpyLines, "\n")
									b3.Parent = b0
									M3.ChatSpyGui = sg
									M3.ChatSpyList = b3
								end
							end
							if a5 then
								for _, bY in _ip(a5:GetPlayers()) do
									bV(bY)
								end
								if not M3.ChatSpyConns.PlayerAdded then
									local bY, bZ = _pc(function()
										return a5.PlayerAdded
									end)
									if bY and bZ and type(bZ.Connect) == "function" then
										local b0, b1 = _pc(bZ.Connect, bZ, function(b2)
											bV(b2)
										end)
										if b0 and b1 then
											M3.ChatSpyConns.PlayerAdded = b1
										end
									end
								end
							end
							if bl and not M3.ChatSpyConns.TextChat then
								local bY, bZ = _pc(function()
									return bl.MessageReceived
								end)
								if bY and bZ and type(bZ.Connect) == "function" then
									local b0, b1 = _pc(bZ.Connect, bZ, function(b2)
										if not bt("KenChatSpy", _F) or not b2 then
											return
										end
										local b3 = "System"
										local b4 = ""
										_pc(function()
											if b2.TextSource then
												b3 = b2.TextSource.Name or b3
											end
											b4 = b2.Text or ""
										end)
										if #b4 > 0 then
											bU(b3, b4)
										end
									end)
									if b0 and b1 then
										M3.ChatSpyConns.TextChat = b1
									end
								end
							end
						end
						local function bX(bY)
							if not a5 then
								return 0
							end
							local bZ = {}
							for _, b0 in _ip(a5:GetPlayers()) do
								if b0 ~= bm then
									local b1, b2 = bo.isStaffPlayer(b0)
									if b1 then
										_tin(bZ, { Player = b0, Reason = b2 or "Staff" })
									end
								end
							end
							if #bZ > 0 then
								for _, b0 in _ip(bZ) do
									local nm = _ts(b0.Player.Name or "Staff")
									if bY or not M3.AlertedStaff[nm] then
										M3.AlertedStaff[nm] = os.clock()
										bq("Staff Alert", _sf("%s detected (%s)", nm, _ts(b0.Reason)), 5, "Warning")
										if bt("WebhookStaffAlert", _F) and type(bo.sendEventWebhook) == "function" then
											bo.sendEventWebhook(
												"StaffJoin",
												"Staff Member Detected",
												_sf("Player: **%s** (%s)", nm, _ts(b0.Reason)),
												15158332
											)
										end
									end
								end
								if bt("StaffAutoHop", _F) and type(bo.hopServer) == "function" then
									bx("StaffAutoHop", _F)
									aZ.StaffAutoHop = _F
									bo.hopServer(bt("HopMode", "Random"))
								elseif bt("StaffAutoLeave", _F) and bm then
									bx("StaffAutoLeave", _F)
									aZ.StaffAutoLeave = _F
									_pc(function()
										bm:Kick("Katalyst: Staff detected in server")
									end)
								end
							elseif bY then
								bq("Staff Scan", "No staff detected in this server", 3, "Success")
							end
							return #bZ
						end
						local function bY()
							local bZ = bt("ProximityAlert", _F)
							local b0 = bt("CombatProximityAlert", _F)
							if not bZ and not b0 then
								return
							end
							if not a5 then
								return
							end
							local b1 = bo.safeGetRoot(bm)
							if not b1 then
								return
							end
							local b2 = _mc(_tn(bt("ProximityDist", 45)) or 45, 5, 500)
							local b3 = os.clock()
							for _, b4 in _ip(a5:GetPlayers()) do
								if b4 ~= bm then
									local tr = bo.safeGetRoot(b4)
									local tc = bo.safeGetCharacter(b4)
									if tr and tc then
										local b5, b6 = _pc(function()
											return (tr.Position - b1.Position).Magnitude
										end)
										if b5 and b6 <= b2 then
											local b7 = bo.safeGetAttribute(tc, "Attacking") == _T
											if (not b0) or b7 then
												local b8 = M3.AlertedProximity[b4] or 0
												if (b3 - b8) >= 8 then
													M3.AlertedProximity[b4] = b3
													local b9 = b7 and "Combat Proximity" or "Proximity Alert"
													bq(b9, _sf("%s is %.0fm away", _ts(b4.Name), b6), 3, "Warning")
													if
														bt("WebhookProximity", _F)
														and type(bo.sendEventWebhook) == "function"
													then
														bo.sendEventWebhook(
															"Proximity",
															b9,
															_sf("**%s** entered %.0fm range", _ts(b4.Name), b6),
															15105570
														)
													end
												end
											end
										end
									end
								end
							end
						end
						local function bZ(b0)
							aZ.IdleKeepAlive = b0 == _T
							bs("Mod03_IdleKeepAlive")
							if not aZ.IdleKeepAlive then
								return
							end
							M3.IdleLastPulseAt = os.clock()
							if bm then
								local b1, b2 = _pc(function()
									return bm.Idled
								end)
								if b1 and b2 and type(b2.Connect) == "function" then
									local b3, b4 = _pc(b2.Connect, b2, function()
										if bd then
											_pc(function()
												bd:CaptureController()
												bd:ClickButton2(_v2(0, 0))
											end)
										end
									end)
									if b3 and b4 then
										a0.Mod03_IdleKeepAlive = b4
									end
								end
							end
						end
						local function b0()
							if not bt("IdleKeepAlive", _F) then
								return
							end
							local b1 = os.clock()
							local b2 = _mc(_tn(bt("IdleInterval", 240)) or 240, 30, 900)
							if (b1 - M3.IdleLastPulseAt) >= b2 then
								M3.IdleLastPulseAt = b1
								if bd then
									_pc(function()
										bd:CaptureController()
										bd:ClickButton2(_v2(0, 0))
									end)
								end
								if bt("AntiAfkTp", _F) and (b1 - M3.LastAfkTpAt) >= b2 then
									M3.LastAfkTpAt = b1
									local b3 = bo.safeGetRoot(bm)
									if b3 then
										_pc(function()
											local b4 = b3.CFrame
											b3.CFrame = b4 * _cf(0, 0.25, 0)
											_tkd(0.15, function()
												if not S.Unloaded and b3 and b3.Parent then
													_pc(function()
														b3.CFrame = b4
													end)
												end
											end)
										end)
									end
								end
							end
						end
						local function b1(b2)
							aZ.AntiKick = b2 == _T
							if not aZ.AntiKick or M3.AntiKickInstalled then
								return
							end
							local b3 = a2("hookmetamethod")
							local b4 = a2("getnamecallmethod")
							if type(b3) ~= "function" or type(b4) ~= "function" then
								bq("Anti-Kick", "Executor hookmetamethod API unavailable", 3, "Warning")
								return
							end
							M3.AntiKickInstalled = _T
							br("AntiKickHook", function()
								local b5
								b5 = b3(game, "__namecall", function(self, ...)
									if aZ.AntiKick and self == bm then
										local m = _ts(b4() or ""):lower()
										if m == "kick" then
											return nil
										end
									end
									return b5(self, ...)
								end)
							end)
						end
						local function b2(b3)
							aZ.AutoRejoinDisconnect = b3 == _T
							bs("Mod03_AutoRejoin")
							if M3.AutoRejoinConn then
								_pc(function()
									M3.AutoRejoinConn:Disconnect()
								end)
								M3.AutoRejoinConn = nil
							end
							if not aZ.AutoRejoinDisconnect or not bf then
								return
							end
							local b4, b5 = _pc(function()
								return bf.ErrorMessageChanged
							end)
							if b4 and b5 and type(b5.Connect) == "function" then
								local b6, b7 = _pc(b5.Connect, b5, function()
									if aZ.AutoRejoinDisconnect and not S.Unloaded and ba and bm then
										_pc(ba.TeleportToPlaceInstance, ba, game.PlaceId, game.JobId, bm)
									end
								end)
								if b6 and b7 then
									M3.AutoRejoinConn = b7
									a0.Mod03_AutoRejoin = b7
								end
							end
						end
						local function b3()
							local b4 = a2("getconnections")
							if type(b4) ~= "function" or not bj then
								bq("Protection", "getconnections API unavailable", 3, "Warning")
								return 0
							end
							local b5 = 0
							local b6, b7 = _pc(function()
								return bj.Error
							end)
							if b6 and b7 then
								local b8, b9 = _pc(b4, b7)
								if b8 and type(b9) == "table" then
									for _, b_ in _ip(b9) do
										local ca = _pc(function()
											if type(b_.Disable) == "function" then
												b_:Disable()
											elseif type(b_.Disconnect) == "function" then
												b_:Disconnect()
											end
										end)
										if ca then
											b5 += 1
										end
									end
								end
							end
							bq("Protection", _sf("Disabled %d ScriptContext error listener(s)", b5), 3, "Success")
							return b5
						end
						bo.clearChatSpyWindow = bT
						bo.syncChatSpyState = bW
						bo.scanStaffWatchdog = bX
						bo.stepProximityWatchdog = bY
						bo.setIdleKeepAliveEnabled = bZ
						bo.stepIdleAndAfkTp = b0
						bo.installAntiKickExtended = b1
						bo.setAutoRejoinDisconnect = b2
						bo.disableErrorConnections = b3
					end
					do
						local bT = "KatalystHub/ryujin_recent_servers.json"
						local bU = "KatalystHub/ryujin_rejoin_spot.json"
						local function bV(bW)
							local mk = a2("makefolder")
							local bX = a2("isfolder")
							if type(mk) == "function" then
								local bY = _F
								if type(bX) == "function" then
									local ok, bZ = _pc(bX, bW)
									bY = ok and bZ == _T
								end
								if not bY then
									_pc(mk, bW)
								end
							end
						end
						local function bW(bX)
							local rf = a2("readfile")
							local bY = a2("isfile")
							if type(rf) ~= "function" or not bc then
								return nil
							end
							if type(bY) == "function" then
								local bZ, b0 = _pc(bY, bX)
								if not bZ or not b0 then
									return nil
								end
							end
							local bZ, b0 = _pc(rf, bX)
							if not bZ or type(b0) ~= "string" or #b0 == 0 then
								return nil
							end
							local b1, b2 = _pc(bc.JSONDecode, bc, b0)
							if b1 and type(b2) == "table" then
								return b2
							end
							return nil
						end
						local function bX(bY, bZ)
							local wf = a2("writefile")
							if type(wf) ~= "function" or not bc then
								return _F
							end
							bV("KatalystHub")
							local b0, b1 = _pc(bc.JSONEncode, bc, bZ)
							if not b0 or type(b1) ~= "string" then
								return _F
							end
							local b2 = _pc(wf, bY, b1)
							return b2
						end
						local function bY()
							local bZ = _ts(game.JobId or "")
							local b0 = _tn(game.PlaceId) or 0
							if #bZ == 0 or b0 <= 0 then
								return
							end
							local b1 = bW(bT)
							if type(b1) ~= "table" then
								b1 = {}
							end
							local b2 = {}
							_tin(b2, { id = bZ, placeId = b0, seenAt = os.time() })
							for _, b3 in _ip(b1) do
								if type(b3) == "table" and _ts(b3.id) ~= bZ and #b2 < 15 then
									_tin(b2, b3)
								end
							end
							M3.RecentServers = b2
							bX(bT, b2)
						end
						local function bZ()
							if #M3.RecentServers == 0 then
								local b0 = bW(bT)
								if type(b0) == "table" then
									M3.RecentServers = b0
								end
							end
							M3.RecentLabelMap = {}
							local b0 = {}
							for i, b1 in _ip(M3.RecentServers) do
								if type(b1) == "table" and b1.id then
									local b2 = _ts(b1.id):sub(1, 8)
									local b3 = os.time() - (_tn(b1.seenAt) or os.time())
									local b4 = _sf("#%d  %s  (%s ago)", i, b2, bo.formatDuration(b3))
									M3.RecentLabelMap[b4] = b1
									_tin(b0, b4)
								end
							end
							if #b0 == 0 then
								return { "No recent servers" }
							end
							return b0
						end
						local function b0(b1)
							if not bc then
								return nil
							end
							local b2 = nil
							local b3, b4 = _pc(function()
								return game:HttpGet(b1)
							end)
							if b3 and type(b4) == "string" and #b4 > 0 then
								b2 = b4
							else
								local b5 = bP()
								if type(b5) == "function" then
									local b6, b7 = _pc(b5, { Url = b1, Method = "GET" })
									if b6 and type(b7) == "table" and type(b7.Body) == "string" then
										b2 = b7.Body
									end
								end
							end
							if type(b2) ~= "string" or #b2 == 0 then
								return nil
							end
							local b5, b6 = _pc(bc.JSONDecode, bc, b2)
							if b5 and type(b6) == "table" then
								return b6
							end
							return nil
						end
						local function b1(b2)
							local b3 = (_ts(b2 or "Smallest") == "Fullest") and "Desc" or "Asc"
							local b4 = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								_tn(game.PlaceId) or 18852831741,
								b3
							)
							local b5 = b0(b4)
							local b6 = (b5 and type(b5.data) == "table") and b5.data or {}
							local b7 = _mx(_tn(bt("ServerMinPlayers", 0)) or 0, 0)
							local b8 = _mx(_tn(bt("ServerMaxPlayers", 100)) or 100, b7)
							local b9 = {}
							for _, b_ in _ip(b6) do
								if type(b_) == "table" and b_.id and b_.id ~= game.JobId then
									local ca = _tn(b_.playing) or 0
									local cc = _tn(b_.maxPlayers) or 100
									if ca < cc and ca >= b7 and ca <= b8 then
										_tin(
											b9,
											{ id = _ts(b_.id), playing = ca, maxPlayers = cc, ping = _tn(b_.ping) or 0 }
										)
									end
								end
							end
							if _ts(b2) == "Lowest Ping" then
								table.sort(b9, function(a, b)
									return a.ping < b.ping
								end)
							end
							M3.PublicServers = b9
							return b9
						end
						local function b2(b3)
							local b4 = b1(b3)
							M3.ServerLabelMap = {}
							local b5 = {}
							for i, b6 in _ip(b4) do
								local b7 = _sf(
									"#%d  %d/%d players  %dms  (%s)",
									i,
									b6.playing,
									b6.maxPlayers,
									b6.ping,
									b6.id:sub(1, 8)
								)
								M3.ServerLabelMap[b7] = b6.id
								_tin(b5, b7)
							end
							if #b5 == 0 then
								return { "No servers found" }
							end
							return b5
						end
						local function b3(b4)
							local b5 = _ts(b4 or bt("HopMode", "Random") or "Random")
							local b6 = (b5 == "Fullest") and "Fullest"
								or (b5 == "Lowest Ping" and "Lowest Ping" or "Smallest")
							local b7 = b1(b6)
							if #b7 == 0 then
								bq("Server Hop", "No other server found, rejoining", 3, "Warning")
								if ba and bm then
									_pc(ba.TeleportToPlaceInstance, ba, game.PlaceId, game.JobId, bm)
								end
								return _F
							end
							local b8 = b7[1]
							if b5 == "Random" then
								b8 = b7[math.random(1, #b7)]
							elseif b5 == "Smallest" then
								table.sort(b7, function(a, b)
									return a.playing < b.playing
								end)
								b8 = b7[1]
							elseif b5 == "Fullest" then
								table.sort(b7, function(a, b)
									return a.playing > b.playing
								end)
								b8 = b7[1]
							elseif b5 == "Lowest Ping" then
								table.sort(b7, function(a, b)
									return a.ping < b.ping
								end)
								b8 = b7[1]
							end
							if bt("WebhookServerHop", _F) and type(bo.sendEventWebhook) == "function" then
								bo.sendEventWebhook(
									"ServerHop",
									"Server Hop",
									_sf(
										"Hopping (%s) to `%s` (%d/%d players, %dms)",
										b5,
										b8.id,
										b8.playing,
										b8.maxPlayers,
										b8.ping
									),
									3447003
								)
							end
							if ba and bm then
								local ok = _pc(ba.TeleportToPlaceInstance, ba, game.PlaceId, b8.id, bm)
								if not ok then
									bq("Server Hop", "Couldn't join that server", 3, "Error")
								end
								return ok
							end
							return _F
						end
						local function b4(b5)
							local s = _ts(b5 or ""):match("^%s*(.-)%s*$") or ""
							if #s == 0 then
								return nil, nil
							end
							local b6 = s:match("placeId=(%d+)") or s:match("/games/(%d+)")
							local b7 = s:match("gameInstanceId=([%w%-]+)") or s:match("jobId=([%w%-]+)")
							if b7 and #b7 >= 8 then
								return _tn(b6) or _tn(game.PlaceId), b7
							end
							if s:match("^[%da-fA-F%-]+$") and #s >= 16 then
								return _tn(game.PlaceId), s
							end
							return nil, nil
						end
						local function b5(b6)
							local b7, b8 = b4(b6)
							if not b8 then
								bq("Server Join", "That isn't a valid server link or Job ID", 3, "Warning")
								return _F
							end
							if ba and bm then
								bq("Server Join", "Joining " .. _ts(b8):sub(1, 8) .. "...", 2, "Info")
								local ok = _pc(ba.TeleportToPlaceInstance, ba, b7 or game.PlaceId, b8, bm)
								if not ok then
									bq("Server Join", "Couldn't join that server", 3, "Error")
								end
								return ok
							end
							return _F
						end
						local function b6()
							local b7 = a2("setclipboard")
							local b8 = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								_tn(game.PlaceId) or 0,
								_ts(game.JobId or "")
							)
							if type(b7) == "function" then
								local ok = _pc(b7, b8)
								if ok then
									bq("Copied", "Server link copied", 2, "Success")
									return _T
								end
							end
							bq("Clipboard", "Couldn't copy server link", 2, "Warning")
							return _F
						end
						local function b7()
							local b8 = a2("setclipboard")
							local b9 = _ts(game.JobId or "")
							if type(b8) == "function" and #b9 > 0 then
								local ok = _pc(b8, b9)
								if ok then
									bq("Copied", "Job ID copied", 2, "Success")
									return _T
								end
							end
							bq("Clipboard", "Couldn't copy Job ID", 2, "Warning")
							return _F
						end
						local function b8()
							local b9 = bo.safeGetRoot(bm)
							if b9 then
								local b_, ca = _pc(function()
									return b9.Position
								end)
								if b_ and ca then
									bX(
										bU,
										{
											placeId = _tn(game.PlaceId) or 0,
											jobId = _ts(game.JobId or ""),
											x = ca.X,
											y = ca.Y,
											z = ca.Z,
											savedAt = os.time(),
										}
									)
									local cc = a2("queue_on_teleport") or a2("queueonteleport")
									if type(cc) == "function" then
										local ce = _sf(
											"task.spawn(function() local p=game:GetService('Players').LocalPlayer; local t=0; while (not p.Character or not p.Character:FindFirstChild('HumanoidRootPart')) and t<150 do t+=1; task.wait(0.1) end; if p.Character and p.Character:FindFirstChild('HumanoidRootPart') then p.Character.HumanoidRootPart.CFrame=CFrame.new(%.3f,%.3f,%.3f) end end)",
											ca.X,
											ca.Y + 1.5,
											ca.Z
										)
										_pc(cc, ce)
									end
								end
							end
							bq("Rejoin", "Rejoining this server", 2, "Info")
							if ba and bm then
								_pc(ba.TeleportToPlaceInstance, ba, game.PlaceId, game.JobId, bm)
							end
						end
						local function b9()
							local b_ = bW(bU)
							if type(b_) ~= "table" then
								return
							end
							if _tn(b_.placeId) == _tn(game.PlaceId) and (os.time() - (_tn(b_.savedAt) or 0)) <= 120 then
								local x, y, z = _tn(b_.x), _tn(b_.y), _tn(b_.z)
								if x and y and z then
									_tks(function()
										local ca = 0
										local cc = bo.safeGetRoot(bm)
										while not cc and not S.Unloaded and ca < 100 do
											ca += 1
											_tkw(0.1)
											cc = bo.safeGetRoot(bm)
										end
										if cc and not S.Unloaded then
											_pc(function()
												cc.CFrame = _cf(x, y + 1.5, z)
											end)
										end
									end)
								end
							end
							local ca = a2("delfile")
							if type(ca) == "function" then
								_pc(ca, bU)
							end
						end
						local function b_(ca, cc)
							aZ.HopTimer = ca == _T
							if cc ~= nil then
								aZ.HopTimerMinutes = _mc(_tn(cc) or 30, 1, 180)
							end
							M3.HopTimer.Generation += 1
							local ce = M3.HopTimer.Generation
							if not aZ.HopTimer then
								M3.HopTimer.Active = _F
								M3.HopTimer.Deadline = 0
								if M3.Labels.HopTimer and type(M3.Labels.HopTimer.SetText) == "function" then
									_pc(M3.Labels.HopTimer.SetText, M3.Labels.HopTimer, "Timer is off")
								end
								return
							end
							M3.HopTimer.Active = _T
							M3.HopTimer.Deadline = os.clock() + (aZ.HopTimerMinutes * 60)
							_tks(function()
								local cg = aZ.HopTimerMinutes * 60 + 10
								local ci = 0
								while
									aZ.HopTimer
									and M3.HopTimer.Active
									and M3.HopTimer.Generation == ce
									and not S.Unloaded
									and ci < cg
								do
									ci += 1
									local cj = _mx(0, math.ceil(M3.HopTimer.Deadline - os.clock()))
									local mm = _mf(cj / 60)
									local ss = cj % 60
									if M3.Labels.HopTimer and type(M3.Labels.HopTimer.SetText) == "function" then
										_pc(
											M3.Labels.HopTimer.SetText,
											M3.Labels.HopTimer,
											_sf("Hopping in %d:%02d", mm, ss)
										)
									end
									if cj <= 0 then
										M3.HopTimer.Active = _F
										b3(bt("HopMode", "Random"))
										break
									end
									_tkw(1)
								end
							end)
						end
						local function ca()
							local cc = a5 and #a5:GetPlayers() or 0
							local ce = a5 and _tn(a5.MaxPlayers) or 0
							local cg = 0
							if bm and type(bm.GetNetworkPing) == "function" then
								local ci, cj = _pc(bm.GetNetworkPing, bm)
								if ci and type(cj) == "number" then
									cg = _mf(cj * 1000 + 0.5)
								end
							end
							local ci = _sf("%s | Players: %d/%d | Ping: %d ms", M3.GameTitle, cc, ce, cg)
							if M3.Labels.ServerInfo and type(M3.Labels.ServerInfo.SetText) == "function" then
								_pc(M3.Labels.ServerInfo.SetText, M3.Labels.ServerInfo, ci)
							end
						end
						local function cc()
							if not bk then
								return
							end
							_tks(function()
								local ok, ce = _pc(bk.GetProductInfo, bk, game.PlaceId)
								if ok and type(ce) == "table" and type(ce.Name) == "string" and #ce.Name > 0 then
									M3.GameTitle = ce.Name
								end
							end)
						end
						bY()
						b9()
						cc()
						bo.getRecentServerDropdownValues = bZ
						bo.getPublicServerDropdownValues = b2
						bo.fetchPublicServers = b1
						bo.hopServer = b3
						bo.joinByLinkOrJobId = b5
						bo.copyServerLink = b6
						bo.copyJobId = b7
						bo.rejoinSameSpot = b8
						bo.setHopTimerEnabled = b_
						bo.stepServerStatusLabel = ca
					end
					do
						local function bT()
							local bU = _ts(bt("ryu_webhook", aZ.WebhookURL) or ""):match("^%s*(.-)%s*$") or ""
							if #bU == 0 then
								return nil
							end
							if bU:match("^https?://") then
								return bU
							end
							return nil
						end
						local function bU(bV)
							local bW = os.clock()
							local bX = M3.WebhookBucket
							local bY = {}
							for _, ts in _ip(bX.used) do
								if (bW - ts) < 60 then
									_tin(bY, ts)
								end
							end
							bX.used = bY
							if #bX.used >= bX.perMinute then
								return _F
							end
							local bZ = M3.WebhookCooldowns[bV] or 0
							if bV ~= "Test" and (bW - bZ) < 5 then
								return _F
							end
							M3.WebhookCooldowns[bV] = bW
							_tin(bX.used, bW)
							return _T
						end
						local function bV(bW, bX, bY, bZ)
							local b0 = bT()
							if not b0 then
								return _F
							end
							local b1 = bP()
							if type(b1) ~= "function" or not bc then
								return _F
							end
							if not bU(bW) then
								return _F
							end
							local b2 = _ts(bY or "")
							if bt("WebhookRedactNames", _F) then
								b2 = bo.redactPlayerNames(b2)
							end
							local b3 = {}
							if type(aV.getStatsSummary) == "function" then
								local b4, b5 = _pc(aV.getStatsSummary)
								if b4 and type(b5) == "table" then
									b3 = b5
								end
							end
							local b4 = _sf(
								"FPS: %d | Mem: %s | Uptime: %s",
								_mf(M3.FPSValue + 0.5),
								bo.getMemoryUsageText(),
								bo.formatDuration(os.clock() - M3.StartTime)
							)
							local b5 = {
								title = _ts(bX or "Katalyst — Ryujin"),
								description = b2 .. (#b3 > 0 and ("\n\n" .. _tcc(b3, "\n")) or ""),
								color = _tn(bZ) or 5814783,
								footer = { text = b4 },
							}
							local b6, b7 = _pc(bc.JSONEncode, bc, { embeds = { b5 } })
							if not b6 or type(b7) ~= "string" then
								return _F
							end
							_tks(function()
								_pc(
									b1,
									{ Url = b0, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = b7 }
								)
							end)
							return _T
						end
						local function bW()
							if not bt("WebhookDeath", _F) then
								return
							end
							local ch = bo.safeGetCharacter(bm)
							local bX = bo.safeGetHumanoid(bm)
							if ch and bX and M3.DeathBoundChar ~= ch then
								M3.DeathBoundChar = ch
								if M3.DeathBoundConn then
									_pc(function()
										M3.DeathBoundConn:Disconnect()
									end)
									M3.DeathBoundConn = nil
								end
								local bY, bZ = _pc(function()
									return bX.Died
								end)
								if bY and bZ and type(bZ.Connect) == "function" then
									local b0, b1 = _pc(bZ.Connect, bZ, function()
										if bt("WebhookDeath", _F) then
											bV(
												"Death",
												"Character Died",
												"Local player character died in Ryujin.",
												15158332
											)
										end
									end)
									if b0 and b1 then
										M3.DeathBoundConn = b1
									end
								end
							end
						end
						bo.getValidWebhookURL = bT
						bo.sendEventWebhook = bV
						bo.stepDeathWebhookWatcher = bW
					end
					do
						local bT = aY.VisualsTab or aV.VisualsTab
						local bU = aY.ESPCfgSub or aV.ESPCfgSub
						local bV = aY.MiscTab or aV.MiscTab
						if bT and type(bT.AddGroupbox) == "function" then
							local bW = bT:AddGroupbox("Overlay & Style ESP", "layers")
							bA(bW, "ESPMode", {
								Text = "Overlay Renderer",
								Description = "Hybrid uses Drawing primitives + Highlight chams with ScreenGui fallback",
								Values = { "Hybrid", "Drawing", "Billboard" },
								Default = "Hybrid",
								Callback = function(v)
									aZ.ESPMode = _ts(v or "Hybrid")
								end,
							})
							bA(bW, "BoxType", {
								Text = "Box Style",
								Values = { "2D", "Corner", "3D" },
								Default = "2D",
								Callback = function(v)
									aZ.BoxType = _ts(v or "2D")
								end,
							})
							by(bW, "ESPGlow", {
								Text = "ESP Outline Glow",
								Default = _T,
								Callback = function(v)
									aZ.ESPGlow = v == _T
								end,
							})
							by(bW, "ESPTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(v)
									aZ.ESPTracers = v == _T
								end,
							})
							by(bW, "StreamProofESP", {
								Text = "Stream-Safe Overlay",
								Default = _F,
								Callback = function(v)
									aZ.StreamProofESP = v == _T
								end,
							})
							bC(bW, "ChamsColor", {
								Text = "Chams Fill Color",
								Default = aZ.ChamsColor,
								Callback = function(c)
									if _tf(c) == "Color3" then
										aZ.ChamsColor = c
									end
								end,
							})
							bz(bW, "ChamsFillT", {
								Text = "Chams Transparency",
								Default = 0.55,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									aZ.ChamsFillT = _mc(_tn(v) or 0.55, 0, 1)
								end,
							})
							bC(bW, "BoxBotColor", {
								Text = "Box Bottom Gradient",
								Default = aZ.BoxBotColor,
								Callback = function(c)
									if _tf(c) == "Color3" then
										aZ.BoxBotColor = c
									end
								end,
							})
							bA(bW, "EspFont", {
								Text = "ESP Font",
								Values = bo.ESP_FONT_OPTIONS,
								Default = "JetBrains Mono",
								Callback = function(v)
									aZ.EspFont = _ts(v or "JetBrains Mono")
								end,
							})
							bz(bW, "EspTextSize", {
								Text = "ESP Text Size",
								Default = 13,
								Min = 10,
								Max = 22,
								Decimals = 0,
								Callback = function(v)
									aZ.EspTextSize = _mc(_tn(v) or 13, 10, 22)
								end,
							})
							if type(bW.AddButton) == "function" then
								bW:AddButton({
									Text = "Refresh ESP Player Lists",
									Callback = function()
										local bX = bo.getPlayerDropdownValues()
										if aW and aW.Options then
											if
												aW.Options.ESPTargetPlayer
												and type(aW.Options.ESPTargetPlayer.SetValues) == "function"
											then
												_pc(
													aW.Options.ESPTargetPlayer.SetValues,
													aW.Options.ESPTargetPlayer,
													bX
												)
											end
											if
												aW.Options.SpectateTarget
												and type(aW.Options.SpectateTarget.SetValues) == "function"
											then
												_pc(aW.Options.SpectateTarget.SetValues, aW.Options.SpectateTarget, bX)
											end
										end
										bq(
											"Visuals",
											_sf("Updated player lists (%d players)", _mx(#bX - 1, 0)),
											2,
											"Info"
										)
									end,
								})
							end
							local bX = bT:AddGroupbox("World & NPC ESP", "map")
							by(bX, "ImportantNpcESP", {
								Text = "Important NPCs ESP",
								Description = "Highlights Saitama, Makima, Nurse & key NPCs",
								Default = _F,
								Callback = function(v)
									aZ.ImportantNpcESP = v == _T
									if not aZ.ImportantNpcESP then
										bo.clearWorldESPBucket("ImportantNPCs")
									end
								end,
							})
							bC(bX, "ImportantNpcESPColor", {
								Text = "Important NPCs Color",
								Default = aZ.ImportantNpcESPColor,
								Callback = function(c)
									if _tf(c) == "Color3" then
										aZ.ImportantNpcESPColor = c
									end
								end,
							})
							by(bX, "TrainingStationESP", {
								Text = "Training Stations ESP",
								Default = _F,
								Callback = function(v)
									aZ.TrainingStationESP = v == _T
									if not aZ.TrainingStationESP then
										bo.clearWorldESPBucket("Trainings")
									end
								end,
							})
							bC(bX, "TrainingStationESPColor", {
								Text = "Training Stations Color",
								Default = aZ.TrainingStationESPColor,
								Callback = function(c)
									if _tf(c) == "Color3" then
										aZ.TrainingStationESPColor = c
									end
								end,
							})
							by(bX, "BuildingESP", {
								Text = "Buildings & Zones ESP",
								Default = _F,
								Callback = function(v)
									aZ.BuildingESP = v == _T
									if not aZ.BuildingESP then
										bo.clearWorldESPBucket("Buildings")
									end
								end,
							})
							bC(bX, "BuildingESPColor", {
								Text = "Buildings Color",
								Default = aZ.BuildingESPColor,
								Callback = function(c)
									if _tf(c) == "Color3" then
										aZ.BuildingESPColor = c
									end
								end,
							})
							by(bX, "BusStopESP", {
								Text = "Bus Stops ESP",
								Default = _F,
								Callback = function(v)
									aZ.BusStopESP = v == _T
									if not aZ.BusStopESP then
										bo.clearWorldESPBucket("BusStops")
									end
								end,
							})
							bC(bX, "BusStopESPColor", {
								Text = "Bus Stops Color",
								Default = aZ.BusStopESPColor,
								Callback = function(c)
									if _tf(c) == "Color3" then
										aZ.BusStopESPColor = c
									end
								end,
							})
							by(bX, "PatientESP", {
								Text = "Patients / ATMs / Beds ESP",
								Default = _F,
								Callback = function(v)
									aZ.PatientESP = v == _T
									if not aZ.PatientESP then
										bo.clearWorldESPBucket("Patients")
									end
								end,
							})
							bC(bX, "PatientESPColor", {
								Text = "Job / Medical Color",
								Default = aZ.PatientESPColor,
								Callback = function(c)
									if _tf(c) == "Color3" then
										aZ.PatientESPColor = c
									end
								end,
							})
							bz(bX, "WorldEspDist", {
								Text = "World ESP Max Distance",
								Default = 4500,
								Min = 200,
								Max = 15000,
								Decimals = 0,
								Callback = function(v)
									aZ.WorldEspDist = _tn(v) or 4500
								end,
							})
							if type(bX.AddButton) == "function" then
								bX:AddButton({
									Text = "Clear All ESP Caches",
									Callback = function()
										bo.clearAllOverlayESP()
										bo.clearAllWorldESP()
										bq("Visuals", "Cleared all ESP overlays and world buckets", 2, "Info")
									end,
								})
							end
							local bY = bT:AddGroupbox("Atmosphere & Camera", "camera")
							by(bY, "CustomAmbient", {
								Text = "Custom Ambient",
								Default = _F,
								Callback = function(v)
									aZ.CustomAmbient = v == _T
									bo.applyLightingExtended()
								end,
							})
							bC(bY, "AmbientColor", {
								Text = "Ambient Color",
								Default = aZ.AmbientColor,
								Callback = function(c)
									if _tf(c) == "Color3" then
										aZ.AmbientColor = c
										if bt("CustomAmbient", _F) then
											bo.applyLightingExtended()
										end
									end
								end,
							})
							by(bY, "ForceTime", {
								Text = "Lock Time of Day",
								Default = _F,
								Callback = function(v)
									aZ.ForceTime = v == _T
									bo.applyLightingExtended()
								end,
							})
							bz(bY, "ForceHour", {
								Text = "Hour of Day",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									aZ.ForceHour = _tn(v) or 14
									if bt("ForceTime", _F) then
										bo.applyLightingExtended()
									end
								end,
							})
							by(bY, "FOVChanger", {
								Text = "Custom FOV",
								Default = _F,
								Callback = function(v)
									bo.setFOVEnabled(v, aZ.FOVValue)
								end,
							})
							bz(bY, "FOVValue", {
								Text = "Field of View",
								Default = 75,
								Min = 30,
								Max = 120,
								Decimals = 0,
								Callback = function(v)
									bo.setFOVEnabled(bt("FOVChanger", _F), v)
								end,
							})
							by(bY, "InfZoom", {
								Text = "Infinite Camera Zoom",
								Default = _F,
								Callback = function(v)
									bo.setInfZoomEnabled(v)
								end,
							})
							bA(bY, "SpectateTarget", {
								Text = "Spectate Player",
								Values = bo.getPlayerDropdownValues(),
								Default = "-- None --",
								Callback = function(v)
									aZ.SpectateTarget = _ts(v or "-- None --")
									if bt("SpectateEnabled", _F) then
										bo.setSpectateTarget(_T, aZ.SpectateTarget)
									end
								end,
							})
							by(bY, "SpectateEnabled", {
								Text = "Enable Spectate",
								Default = _F,
								Callback = function(v)
									bo.setSpectateTarget(v, aZ.SpectateTarget)
								end,
							})
							by(bY, "Freecam", {
								Text = "Freecam",
								Description = "Hold Right-Click to look, WASD + Q/E to fly, Shift to boost",
								Default = _F,
								Callback = function(v)
									bo.setFreecamEnabled(v)
								end,
							})
							bz(bY, "FreecamSpeed", {
								Text = "Freecam Speed",
								Default = 75,
								Min = 10,
								Max = 300,
								Decimals = 0,
								Callback = function(v)
									aZ.FreecamSpeed = _tn(v) or 75
								end,
							})
							if type(bY.AddButton) == "function" then
								bY:AddButton({
									Text = "Clear Particles & VFX",
									Callback = function()
										bo.clearVFXAndDecals()
									end,
								})
							end
							local bZ = bT:AddGroupbox("Performance & Screen", "cpu")
							if type(bZ.AddLabel) == "function" then
								M3.Labels.PerfInfo = bZ:AddLabel("60 fps  |  Memory: -- MB  |  Uptime: 0s")
							end
							by(bZ, "GraphicsOptimizer", {
								Text = "Graphics Optimizer (FPS Boost)",
								Description = "Disables shadows, post-effects, water waves & particles",
								Default = _F,
								Callback = function(v)
									bo.applyGraphicsOptimizer(v)
								end,
							})
							by(bZ, "HidePlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									bo.setHidePlayersEnabled(v)
								end,
							})
							by(bZ, "Disable3DRendering", {
								Text = "Disable 3D Rendering (AFK)",
								Description = "Stops drawing the 3D scene to lower GPU usage",
								Default = _F,
								Callback = function(v)
									bo.setDisable3DRendering(v)
								end,
							})
							by(bZ, "HideScreenAFK", {
								Text = "Hide Screen (AFK)",
								Description = "Covers your screen with the AFK banner while away",
								Default = _F,
								Callback = function(v)
									bo.setHideScreenAFK(v)
								end,
							})
							by(bZ, "FPSCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(v)
									bo.applyFPSCap(v, aZ.FPSCap)
								end,
							})
							bz(bZ, "FPSCap", {
								Text = "FPS Cap",
								Default = 60,
								Min = 15,
								Max = 240,
								Decimals = 0,
								Callback = function(v)
									bo.applyFPSCap(bt("FPSCapEnabled", _F), v)
								end,
							})
						end
						if bU and type(bU.AddGroupbox) == "function" then
							local bW = bU:AddGroupbox("Overlay Details", "sliders")
							by(bW, "ESPShowStats", {
								Text = "Show Ryujin Stats Block",
								Description = "Shows Clan, Style, Bounty, Power, Potential & Stamina",
								Default = _T,
								Callback = function(v)
									aZ.ESPShowStats = v == _T
								end,
							})
							bA(bW, "ESPTracerOrigin", {
								Text = "Tracer Origin",
								Values = { "Bottom", "Center", "Mouse" },
								Default = "Bottom",
								Callback = function(v)
									aZ.ESPTracerOrigin = _ts(v or "Bottom")
								end,
							})
							bz(bW, "ESPBoxThickness", {
								Text = "Box / Tracer Thickness",
								Default = 1,
								Min = 1,
								Max = 4,
								Decimals = 0,
								Callback = function(v)
									aZ.ESPBoxThickness = _mc(_tn(v) or 1, 1, 4)
								end,
							})
							by(bW, "ESPOutlineEnabled", {
								Text = "Dark Outline",
								Default = _T,
								Callback = function(v)
									aZ.ESPOutlineEnabled = v == _T
								end,
							})
							by(bW, "ESPMaxHealthBar", {
								Text = "Vertical Health Bar",
								Default = _T,
								Callback = function(v)
									aZ.ESPMaxHealthBar = v == _T
								end,
							})
							if type(bW.AddButton) == "function" then
								bW:AddButton({
									Text = "Reset Overlay Defaults",
									Callback = function()
										bx("ESPMode", "Hybrid")
										bx("BoxType", "2D")
										bx("ESPTracerOrigin", "Bottom")
										bx("ESPBoxThickness", 1)
										bx("EspTextSize", 13)
										bx("ESPGlow", _T)
										bx("ESPOutlineEnabled", _T)
										bx("ESPMaxHealthBar", _T)
										bq("ESP Config", "Reset overlay settings to defaults", 2, "Success")
									end,
								})
							end
						end
						if bV and type(bV.AddGroupbox) == "function" then
							local bW = bV:AddGroupbox("Character Extras", "user")
							by(bW, "NoAnimations", {
								Text = "Disable Animations",
								Default = _F,
								Callback = function(v)
									bo.applyNoAnimEnabled(v)
								end,
							})
							by(bW, "FreezeChar", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									aZ.FreezeChar = v == _T
								end,
							})
							by(bW, "SitChar", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(v)
									aZ.SitChar = v == _T
								end,
							})
							by(bW, "RagdollChar", {
								Text = "Ragdoll / PlatformStand",
								Default = _F,
								Callback = function(v)
									aZ.RagdollChar = v == _T
									local bX = bo.safeGetHumanoid(bm)
									if bX and not aZ.RagdollChar then
										_pc(function()
											bX.PlatformStand = _F
										end)
									end
								end,
							})
							by(bW, "SpinChar", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									aZ.SpinChar = v == _T
								end,
							})
							bz(bW, "SpinSpeed", {
								Text = "Spin Speed",
								Default = 24,
								Min = 2,
								Max = 80,
								Decimals = 0,
								Callback = function(v)
									aZ.SpinSpeed = _tn(v) or 24
								end,
							})
							by(bW, "InvisibleChar", {
								Text = "Client Invisible",
								Default = _F,
								Callback = function(v)
									bo.applyInvisibleChar(v)
								end,
							})
							by(bW, "BigHead", {
								Text = "Big Head (R15)",
								Default = _F,
								Callback = function(v)
									bo.applyBigHead(v)
								end,
							})
							bz(bW, "CharScale", {
								Text = "Avatar Scale (R15)",
								Default = 1.0,
								Min = 0.3,
								Max = 3.0,
								Decimals = 2,
								Callback = function(v)
									bo.applyCharScale(v)
								end,
							})
							by(bW, "SimRadiusUnlock", {
								Text = "Max Simulation Radius",
								Default = _F,
								Callback = function(v)
									bo.applySimRadiusUnlock(v)
								end,
							})
							if type(bW.AddButton) == "function" then
								bW:AddButton({
									Text = "Small Fling",
									Callback = function()
										bo.triggerSmallFling()
									end,
								})
								bW:AddButton({
									Text = "High Fling",
									Callback = function()
										bo.triggerHighFling()
									end,
								})
								bW:AddButton({
									Text = "Reset Character Scale",
									Callback = function()
										bx("BigHead", _F)
										bx("CharScale", 1.0)
										bo.applyBigHead(_F)
										bo.applyCharScale(1.0)
									end,
								})
							end
							local bX = bV:AddGroupbox("Watchdogs & Protection", "shield-alert")
							by(bX, "StaffAlert", {
								Text = "Staff Join Alert",
								Description = "Scans players for admins, moderators & group staff",
								Default = _F,
								Callback = function(v)
									aZ.StaffAlert = v == _T
									if aZ.StaffAlert then
										bo.scanStaffWatchdog(_T)
									end
								end,
							})
							by(bX, "StaffAutoHop", {
								Text = "Auto-Hop on Staff",
								Default = _F,
								Callback = function(v)
									aZ.StaffAutoHop = v == _T
								end,
							})
							by(bX, "StaffAutoLeave", {
								Text = "Auto-Leave on Staff",
								Default = _F,
								Callback = function(v)
									aZ.StaffAutoLeave = v == _T
								end,
							})
							if type(bX.AddButton) == "function" then
								bX:AddButton({
									Text = "Scan Staff Now",
									Callback = function()
										bo.scanStaffWatchdog(_T)
									end,
								})
							end
							by(bX, "ProximityAlert", {
								Text = "Player Proximity Alert",
								Default = _F,
								Callback = function(v)
									aZ.ProximityAlert = v == _T
								end,
							})
							by(bX, "CombatProximityAlert", {
								Text = "Combat Proximity Alert",
								Description = "Only alerts when a nearby player is attacking",
								Default = _F,
								Callback = function(v)
									aZ.CombatProximityAlert = v == _T
								end,
							})
							bz(bX, "ProximityDist", {
								Text = "Proximity Alert Range",
								Default = 45,
								Min = 10,
								Max = 250,
								Decimals = 0,
								Callback = function(v)
									aZ.ProximityDist = _tn(v) or 45
								end,
							})
							by(bX, "KenChatSpy", {
								Text = "Chat Spy Window",
								Description = "Captures player chat into a floating overlay",
								Default = _F,
								Callback = function(v)
									aZ.KenChatSpy = v == _T
									bo.syncChatSpyState()
								end,
							})
							by(bX, "IdleKeepAlive", {
								Text = "Idle Keep-Alive",
								Description = "Prevents 20-minute AFK disconnects",
								Default = _F,
								Callback = function(v)
									bo.setIdleKeepAliveEnabled(v)
								end,
							})
							bz(bX, "IdleInterval", {
								Text = "Keep-Alive Interval (s)",
								Default = 240,
								Min = 30,
								Max = 900,
								Decimals = 0,
								Callback = function(v)
									aZ.IdleInterval = _tn(v) or 240
								end,
							})
							by(bX, "AntiAfkTp", {
								Text = "Micro-Nudge on Keep-Alive",
								Default = _F,
								Callback = function(v)
									aZ.AntiAfkTp = v == _T
								end,
							})
							by(bX, "AutoRejoinDisconnect", {
								Text = "Auto Rejoin On Error",
								Default = _F,
								Callback = function(v)
									bo.setAutoRejoinDisconnect(v)
								end,
							})
							if type(bX.AddButton) == "function" then
								bX:AddButton({
									Text = "Suppress Error Log Hooks",
									Callback = function()
										bo.disableErrorConnections()
									end,
								})
							end
							local bY = bV:AddGroupbox("Server Browser & Hop Timer", "globe")
							if type(bY.AddLabel) == "function" then
								M3.Labels.ServerInfo = bY:AddLabel("Ryujin | Players: -- | Ping: -- ms")
							end
							bA(bY, "HopMode", {
								Text = "Hop To",
								Description = "Which server a hop picks",
								Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
								Default = aZ.HopMode or "Random",
								Callback = function(v)
									aZ.HopMode = _ts(v or "Random")
								end,
							})
							bA(bY, "ServerBrowserOrder", {
								Text = "Browser Order",
								Values = { "Smallest", "Fullest", "Lowest Ping" },
								Default = "Smallest",
								Callback = function(v)
									aZ.ServerBrowserOrder = _ts(v or "Smallest")
								end,
							})
							bz(bY, "ServerMinPlayers", {
								Text = "Min Players",
								Default = 0,
								Min = 0,
								Max = 50,
								Decimals = 0,
								Callback = function(v)
									aZ.ServerMinPlayers = _tn(v) or 0
								end,
							})
							bz(bY, "ServerMaxPlayers", {
								Text = "Max Players",
								Default = 100,
								Min = 1,
								Max = 100,
								Decimals = 0,
								Callback = function(v)
									aZ.ServerMaxPlayers = _tn(v) or 100
								end,
							})
							bA(bY, "ServerPick", {
								Text = "Servers",
								Description = "Lists the servers with room",
								Values = { "Press Refresh" },
								Default = "Press Refresh",
								Callback = function(v)
									M3.SelectedServerLabel = v
								end,
							})
							if type(bY.AddButton) == "function" then
								bY:AddButton({
									Text = "Refresh Servers",
									Callback = function()
										_tks(function()
											local bZ =
												bo.getPublicServerDropdownValues(bt("ServerBrowserOrder", "Smallest"))
											if
												aW
												and aW.Options
												and aW.Options.ServerPick
												and type(aW.Options.ServerPick.SetValues) == "function"
											then
												_pc(aW.Options.ServerPick.SetValues, aW.Options.ServerPick, bZ)
											end
											bq(
												"Server Browser",
												_sf("%d server(s) found", #M3.PublicServers),
												3,
												"Info"
											)
										end)
									end,
								})
								bY:AddButton({
									Text = "Join Selected Server",
									Callback = function()
										local bZ = M3.ServerLabelMap[M3.SelectedServerLabel]
										if not bZ then
											bq("Server Browser", "Pick a server first", 2, "Warning")
											return
										end
										if ba and bm then
											local ok = _pc(ba.TeleportToPlaceInstance, ba, game.PlaceId, bZ, bm)
											if not ok then
												bq("Server Browser", "Couldn't join that server", 3, "Error")
											end
										end
									end,
								})
								bY:AddButton({
									Text = "Smart Server Hop",
									Callback = function()
										_tks(function()
											bo.hopServer(bt("HopMode", "Random"))
										end)
									end,
								})
							end
							bA(bY, "RecentServersList", {
								Text = "Recent Servers",
								Values = bo.getRecentServerDropdownValues(),
								Default = "",
								Callback = function(v)
									M3.SelectedRecentLabel = v
								end,
							})
							if type(bY.AddButton) == "function" then
								bY:AddButton({
									Text = "Join Recent Server",
									Callback = function()
										local bZ = M3.RecentLabelMap[M3.SelectedRecentLabel]
										if not bZ or not bZ.id then
											bq("Recent Servers", "Pick a recent server first", 2, "Warning")
											return
										end
										if ba and bm then
											local ok = _pc(
												ba.TeleportToPlaceInstance,
												ba,
												_tn(bZ.placeId) or game.PlaceId,
												bZ.id,
												bm
											)
											if not ok then
												bq("Recent Servers", "Couldn't join that server", 3, "Error")
											end
										end
									end,
								})
							end
							bB(bY, "ServerLink", {
								Text = "Server Link / Job ID",
								Default = "",
								Placeholder = "Paste a server link or ID",
								Callback = function(v)
									aZ.ServerLink = _ts(v or "")
								end,
							})
							if type(bY.AddButton) == "function" then
								bY:AddButton({
									Text = "Join Link / Job ID",
									Callback = function()
										bo.joinByLinkOrJobId(bt("ServerLink", aZ.ServerLink))
									end,
								})
								bY:AddButton({
									Text = "Copy Job ID",
									Callback = function()
										bo.copyJobId()
									end,
								})
								bY:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Rejoins and puts you back where you stood",
									Callback = function()
										bo.rejoinSameSpot()
									end,
								})
							end
							by(bY, "HopTimer", {
								Text = "Server Hop Timer",
								Default = _F,
								Callback = function(v)
									bo.setHopTimerEnabled(v, aZ.HopTimerMinutes)
								end,
							})
							bz(bY, "HopTimerMinutes", {
								Text = "Hop Timer (min)",
								Default = 30,
								Min = 1,
								Max = 180,
								Decimals = 0,
								Callback = function(v)
									aZ.HopTimerMinutes = _tn(v) or 30
									if bt("HopTimer", _F) then
										bo.setHopTimerEnabled(_T, aZ.HopTimerMinutes)
									end
								end,
							})
							if type(bY.AddLabel) == "function" then
								M3.Labels.HopTimer = bY:AddLabel("Timer is off")
							end
							local bZ = bV:AddGroupbox("Webhook Events", "bell")
							by(bZ, "WebhookStaffAlert", {
								Text = "Webhook on Staff Join",
								Default = _F,
								Callback = function(v)
									aZ.WebhookStaffAlert = v == _T
								end,
							})
							by(bZ, "WebhookProximity", {
								Text = "Webhook on Proximity Alert",
								Default = _F,
								Callback = function(v)
									aZ.WebhookProximity = v == _T
								end,
							})
							by(bZ, "WebhookServerHop", {
								Text = "Webhook on Server Hop",
								Default = _F,
								Callback = function(v)
									aZ.WebhookServerHop = v == _T
								end,
							})
							by(bZ, "WebhookDeath", {
								Text = "Webhook on Death",
								Default = _F,
								Callback = function(v)
									aZ.WebhookDeath = v == _T
								end,
							})
							by(bZ, "WebhookRedactNames", {
								Text = "Redact Player Names in Webhooks",
								Default = _F,
								Callback = function(v)
									aZ.WebhookRedactNames = v == _T
								end,
							})
							if type(bZ.AddButton) == "function" then
								bZ:AddButton({
									Text = "Test Event Webhook",
									Callback = function()
										if not bo.getValidWebhookURL() then
											bq(
												"Webhook",
												"Paste a valid Webhook URL in Stats & Webhook first",
												3,
												"Warning"
											)
											return
										end
										local ok = bo.sendEventWebhook(
											"Test",
											"Katalyst — Ryujin",
											"Event webhook test succeeded!",
											5763719
										)
										if ok then
											bq("Webhook", "Test event payload sent", 3, "Success")
										else
											bq(
												"Webhook",
												"Executor HTTP request API unavailable or rate-limited",
												3,
												"Warning"
											)
										end
									end,
								})
							end
						end
						if aW and aW.Options then
							local bW = aW.Options.FullBright
							if type(bW) == "table" and type(bW.OnChanged) == "function" then
								_pc(bW.OnChanged, bW, function()
									bo.applyLightingExtended()
								end)
							end
							local bX = aW.Options.NoFog
							if type(bX) == "table" and type(bX.OnChanged) == "function" then
								_pc(bX.OnChanged, bX, function()
									bo.applyLightingExtended()
								end)
							end
							local bY = aW.Options.AntiKick
							if type(bY) == "table" and type(bY.OnChanged) == "function" then
								_pc(bY.OnChanged, bY, function(v)
									bo.installAntiKickExtended(v)
								end)
							end
						end
						bR("Mod03_Render", function(dt)
							M3.FPSFrameCount += 1
							local bW = os.clock()
							local bX = bW - M3.FPSLastSample
							if bX >= 0.5 then
								M3.FPSValue = M3.FPSFrameCount / bX
								M3.FPSFrameCount = 0
								M3.FPSLastSample = bW
							end
							bo.renderPlayerOverlayESP()
							bo.stepCameraRender(dt)
						end)
						bQ("Mod03_Step", function(dt)
							local bW = _tn(dt) or 0.016
							bo.stepCharacterMods(bW)
							bo.stepDeathWebhookWatcher()
							M3.StepAcc.WorldEsp += bW
							if M3.StepAcc.WorldEsp >= 0.45 then
								M3.StepAcc.WorldEsp = 0
								bo.stepWorldESP()
								bo.stepHidePlayers()
								bo.syncChatSpyState()
							end
							M3.StepAcc.Staff += bW
							if M3.StepAcc.Staff >= 5.0 then
								M3.StepAcc.Staff = 0
								if bt("StaffAlert", _F) then
									bo.scanStaffWatchdog(_F)
								end
							end
							M3.StepAcc.Proximity += bW
							if M3.StepAcc.Proximity >= 0.5 then
								M3.StepAcc.Proximity = 0
								bo.stepProximityWatchdog()
							end
							M3.StepAcc.Perf += bW
							if M3.StepAcc.Perf >= 1.0 then
								M3.StepAcc.Perf = 0
								bo.stepPerfLabel()
							end
							M3.StepAcc.Status += bW
							if M3.StepAcc.Status >= 2.0 then
								M3.StepAcc.Status = 0
								bo.stepServerStatusLabel()
							end
							M3.StepAcc.Idle += bW
							if M3.StepAcc.Idle >= 5.0 then
								M3.StepAcc.Idle = 0
								bo.stepIdleAndAfkTp()
							end
						end)
						bS(function()
							bo.setHopTimerEnabled(_F)
							bo.setSpectateTarget(_F)
							bo.setFreecamEnabled(_F)
							bo.setHidePlayersEnabled(_F)
							bo.setDisable3DRendering(_F)
							bo.setHideScreenAFK(_F)
							bo.applyFPSCap(_F)
							bo.applyGraphicsOptimizer(_F)
							bo.setFOVEnabled(_F)
							bo.setInfZoomEnabled(_F)
							bo.applyNoAnimEnabled(_F)
							bo.applyInvisibleChar(_F)
							bo.applyBigHead(_F)
							bo.applyCharScale(1.0)
							bo.applySimRadiusUnlock(_F)
							aZ.FreezeChar = _F
							aZ.SitChar = _F
							aZ.RagdollChar = _F
							aZ.SpinChar = _F
							aZ.AntiKick = _F
							aZ.CustomAmbient = _F
							aZ.ForceTime = _F
							aZ.FullBright = _F
							aZ.NoFog = _F
							bo.applyLightingExtended()
							local bW = bo.safeGetRoot(bm)
							if bW then
								_pc(function()
									bW.Anchored = _F
								end)
							end
							local bX = bo.safeGetHumanoid(bm)
							if bX then
								_pc(function()
									bX.PlatformStand = _F
								end)
							end
							bo.setIdleKeepAliveEnabled(_F)
							bo.setAutoRejoinDisconnect(_F)
							bo.clearChatSpyWindow()
							bo.clearAllOverlayESP()
							bo.clearAllWorldESP()
							if M3.DeathBoundConn then
								_pc(function()
									M3.DeathBoundConn:Disconnect()
								end)
								M3.DeathBoundConn = nil
							end
							bs("Mod03_IdleKeepAlive")
							bs("Mod03_AutoRejoin")
						end)
					end
				end
			end)()
			if type(aU) == "function" then
				aU(aT)
			end
		end
		do
			local aU = (function()
				return function(aV)
					local aW = aV.Library
					local aX = aV.Window
					local S = aV.S
					local aY = aV.safeCall
					local aZ = aV.CLEAN_SLUG
					local a0 = aV.RunService
						or (aV.Services and aV.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local a1 = {}
					if a0 then
						_tin(
							a1,
							a0.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a2 in _ip(S.StepHooks or {}) do
									if type(a2) == "function" then
										aY("StepHook_" .. _ts(i), a2, dt)
									elseif type(a2) == "table" and type(a2.fn) == "function" then
										aY(a2.name or ("StepHook_" .. _ts(i)), a2.fn, dt)
									end
								end
							end)
						)
						_tin(
							a1,
							a0.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a2 in _ip(S.RenderHooks or {}) do
									if type(a2) == "function" then
										aY("RenderHook_" .. _ts(i), a2, dt)
									elseif type(a2) == "table" and type(a2.fn) == "function" then
										aY(a2.name or ("RenderHook_" .. _ts(i)), a2.fn, dt)
									end
								end
							end)
						)
					end
					aW:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(a1) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(a1)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aW:CreateSettingsTab(aX)
					aW:TryAutoload("KatalystHub_" .. aZ)
				end
			end)()
			if type(aU) == "function" then
				aU(aT)
			end
		end
	end
end
