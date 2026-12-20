return function()
	return function(CTX)
		local g = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local m = game:GetService("UserInputService")
		local o = game:GetService("Lighting")
		local u = game:GetService("TweenService")
		local A = game:GetService("TeleportService")
		local E = game:GetService("HttpService")
		local G = game:GetService("VirtualUser")
		local H = game:GetService("VirtualInputManager")
		local I = game:GetService("GuiService")
		local J = g.LocalPlayer
		local K = CTX.ZeroUI()
		local M = "Beyond_Nen"
		local N = { "Frost Fang", "Master of the Swamp", "Foxbear Hunter", "Phantom Raider", "Node Master" }
		local O = { "StrengthStat", "DurabilityStat", "NenStat", "StaminaStat", "WeaponStat", "DamageStat" }
		local P = { "Spawn", "Raids", "Nen Wizard Spot", "Fisherman Hal", "Mine Gate", "Quest Board", "Black Merchant" }
		local T = {
			AutoParry = _F,
			ParryRange = 18,
			ParryLead = 45,
			ParryPauseForM1 = _T,
			ParryDodge = _T,
			ParryFeint = _F,
			ParryPunish = _F,
			ParryAvoidBreak = _T,
			ParryCheckFacing = _T,
			ParryCheckReach = _T,
			ParryRollDir = "Away",
			AutoGrip = _F,
			AutoWinArmWrestle = _F,
			KeepPvpProtection = _F,
			LastParryAt = 0,
			MobNames = "",
			OnlySelectedMobs = _F,
			SkipOthersMobs = _T,
			MobsHeight = 8,
			MobsDistance = 4,
			TravelSpeed = 120,
			MobFarm = _F,
			FreezeMobs = _F,
			BossInfoPick = "Frost Fang",
			BossFarm = _F,
			BossSniper = _F,
			LootBossChests = _T,
			WorldEvents = _F,
			GladiatorBattles = _F,
			MeditateTo = 1000,
			AutoMeditate = _F,
			AutoNenTiers = _F,
			AutoUnlockSkills = _F,
			StatPick = "NenStat",
			AutoStats = _F,
			AutoTalents = _F,
			AutoAscend = _F,
			AutoMilestones = _F,
			AutoHunterStars = _F,
			AutoBoostTokens = _F,
			QuestPick = "",
			AutoQuest = _F,
			AutoSideQuests = _F,
			AutoMissions = _F,
			AutoBoardChests = _F,
			AutoHunterExam = _F,
			RaidTarget = 25,
			RaidRecover = 5,
			RaidKeep = "Continue",
			AutoRaid = _F,
			AutoEnterTower = _F,
			AutoPickCards = _F,
			AutoSkip = _F,
			RaidShopWant = "",
			RaidShopAuto = _F,
			FishAt = "Fisherman Hal",
			AutoFish = _F,
			MineOres = "All",
			AutoMine = _F,
			AutoBuyPickAxe = _F,
			AutoSellOres = _F,
			SellAt = 20,
			MineHop = _F,
			ChestTiers = "All",
			AutoChests = _F,
			AutoOpenChests = _F,
			AutoSellItems = _F,
			GambleBet = 1000,
			AutoGamble = _F,
			AutoLearnScrolls = _F,
			MenuSlot = 1,
			MenuAutoSlot = _F,
			MenuAutoPlay = _F,
			MenuSpin = _F,
			InvitePick = "",
			AutoInvite = _F,
			AutoCreateParty = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			ShowLocalESP = _F,
			MobESP = _F,
			MobESPColor = _cr(255, 110, 70),
			MobESPNearest = _F,
			ChestESP = _F,
			ObjectESP = _F,
			ESPWhitelist = "",
			ESPDist = 5000,
			ESPShowName = _T,
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPChams = _F,
			Fullbright = _F,
			NoFog = _F,
			WalkSpeedToggle = _F,
			WalkSpeed = 50,
			InfiniteJump = _F,
			InfiniteJumpHeight = 50,
			QDFly = _F,
			FlySpeed = 65,
			Noclip = _F,
			AnimSpeed = _F,
			AnimSpeedValue = 1.0,
			AreaTp = "Spawn",
			RetreatHP = 25,
			AutoRetreat = _F,
			RetreatPosition = nil,
			TeleportBackOnDeath = _F,
			DeathCFrame = nil,
			AntiAFK = _F,
			AntiFling = _F,
			AutoRespawn = _F,
			ReviveWithJenni = _F,
			AutoRejoin = _F,
			FlingTargetName = "",
			FlingTarget = _F,
			OrigWalkSpeed = nil,
			OrigLighting = nil,
			LastSafeCFrame = nil,
		}
		local V = {}
		local W = {}
		local X = {}
		local Y = {}
		local Z = {}
		local aa = {}
		local function ab(ad, fn, ...)
			local ok, ae = _pc(fn, ...)
			if not ok and not W[ad] then
				W[ad] = _T
				warn("[KatalystHub:" .. M .. "] " .. _ts(ad) .. ": " .. _ts(ae))
			end
			return ok, ae
		end
		local function ad(ae)
			local af = V[ae]
			if af then
				if _tf(af) == "RBXScriptConnection" or (type(af) == "table" and type(af.Disconnect) == "function") then
					_pc(function()
						af:Disconnect()
					end)
				end
				V[ae] = nil
			end
		end
		local function ae()
			return J or g.LocalPlayer
		end
		local function af()
			local lp = ae()
			return lp and lp.Character or nil
		end
		local function ag()
			local ah = af()
			return ah and ah:FindFirstChild("HumanoidRootPart") or nil
		end
		local function ah()
			local ai = af()
			return ai and ai:FindFirstChildOfClass("Humanoid") or nil
		end
		local function ai()
			local lp = ae()
			return lp and lp:FindFirstChildOfClass("Backpack") or nil
		end
		local function aj()
			local lp = ae()
			return lp and lp:FindFirstChildOfClass("PlayerGui") or nil
		end
		local function ak(al, am)
			local lp = ae()
			if not lp then
				return nil
			end
			local an = lp:GetAttribute(al)
			if an ~= nil then
				return an
			end
			local ao = af()
			if ao then
				local ap = ao:GetAttribute(al)
				if ap ~= nil then
					return ap
				end
			end
			for _, ap in _ip(am or { "Nen", "Stats", "Data", "leaderstats" }) do
				local aq = lp:FindFirstChild(ap) or (ao and ao:FindFirstChild(ap))
				if aq then
					local ar = aq:GetAttribute(al)
					if ar ~= nil then
						return ar
					end
					local as = aq:FindFirstChild(al)
					if as and as:IsA("ValueBase") then
						return as.Value
					end
				end
			end
			return nil
		end
		local function al()
			local lp = ae()
			if not lp then
				return "LocalPlayer not ready"
			end
			local am = ak("NenAffinity") or "Unknown"
			local an = ak("NenAbility") or "None"
			local ao = _tn(ak("NenStat") or ak("Nen")) or 0
			local ap = _tn(ak("MaxNen")) or 100
			local aq = ap > 0 and _mf((ao / ap) * 100) or 0
			return _sf("Affinity: %s | Ability: %s | Nen Points: %.1f / %d (%d%%)", _ts(am), _ts(an), ao, ap, aq)
		end
		local function am(an)
			if type(an) ~= "string" or #an == 0 then
				return nil
			end
			local ao = j:FindFirstChild("Packages")
			local ap = ao and ao:FindFirstChild("_Index")
			if ap then
				for _, aq in _ip(ap:GetChildren()) do
					local ar = aq:FindFirstChild("knit")
					local as = ar and ar:FindFirstChild("Services")
					local at = as and as:FindFirstChild(an)
					if at then
						return at
					end
				end
			end
			local aq = j:FindFirstChild("Services")
			if aq then
				local ar = aq:FindFirstChild(an)
				if ar then
					return ar
				end
			end
			return j:FindFirstChild(an, _T)
		end
		local function an(ao, ap, aq)
			if type(aq) ~= "string" or #aq == 0 then
				return nil
			end
			local ar = am(ao)
			if not ar then
				return nil
			end
			local as = ar:FindFirstChild(ap)
			if not as then
				return nil
			end
			local at = as:FindFirstChild(aq)
			if at and (at:IsA("RemoteEvent") or at:IsA("RemoteFunction")) then
				return at
			end
			return nil
		end
		local function ao(ap, aq, ...)
			local ar = an(ap, "RE", aq)
			if ar and ar:IsA("RemoteEvent") then
				ab("KnitRE:" .. ap .. "." .. aq, ar.FireServer, ar, ...)
				return _T
			end
			return _F
		end
		local function ap(aq, ar, ...)
			local as = an(aq, "RF", ar)
			if as and as:IsA("RemoteFunction") then
				local at = { ... }
				local ok, au = ab("KnitRF:" .. aq .. "." .. ar, function()
					return as:InvokeServer(table.unpack(at))
				end)
				return ok, au
			end
			return _F, nil
		end
		local function aq(ar)
			if type(ar) ~= "string" or #ar == 0 then
				return nil
			end
			for _, as in _ip({ "Remotes", "SecondaryRemotes", "Events" }) do
				local at = j:FindFirstChild(as)
				if at then
					local au = at:FindFirstChild(ar, _T)
					if au and (au:IsA("RemoteEvent") or au:IsA("RemoteFunction")) then
						return au
					end
				end
			end
			local as = j:FindFirstChild(ar, _T)
			if as and (as:IsA("RemoteEvent") or as:IsA("RemoteFunction")) then
				return as
			end
			return nil
		end
		local function ar(as, ...)
			local at = aq(as)
			if at and at:IsA("RemoteEvent") then
				ab("Remote:" .. as, at.FireServer, at, ...)
				return _T
			elseif at and at:IsA("RemoteFunction") then
				local au = { ... }
				local ok, av = ab("RemoteFn:" .. as, function()
					return at:InvokeServer(table.unpack(au))
				end)
				return ok, av
			end
			return _F
		end
		local function as(at, au, fn)
			ad(at)
			T[at] = _T
			_tks(function()
				while T[at] and not K.Unloaded do
					ab("Loop:" .. at, fn)
					_tkw(au)
				end
			end)
		end
		local function at(au, av)
			if not H or not au then
				return
			end
			ab("KeyTap:" .. _ts(au), function()
				H:SendKeyEvent(_T, au, _F, game)
				if av and av > 0 then
					_tkw(av)
				end
				H:SendKeyEvent(_F, au, _F, game)
			end)
		end
		local function au()
			if not H then
				return
			end
			ab("MouseClick", function()
				H:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
				H:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
			end)
		end
		local function av(aw)
			if not aw then
				return _F
			end
			local ax = aw:IsA("ProximityPrompt") and aw or aw:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if ax and type(fireproximityprompt) == "function" then
				ab("Prompt:" .. aw.Name, fireproximityprompt, ax)
				return _T
			end
			local cd = aw:IsA("ClickDetector") and aw or aw:FindFirstChildWhichIsA("ClickDetector", _T)
			if cd and type(fireclickdetector) == "function" then
				ab("ClickDetector:" .. aw.Name, fireclickdetector, cd)
				return _T
			end
			return _F
		end
		local function aw(ax)
			if not ax then
				return 0, 0
			end
			local ay = _tn(ax:GetAttribute("Health"))
			local az = _tn(ax:GetAttribute("BaseMaxHealth"))
			local aA = ax:FindFirstChildOfClass("Humanoid")
			local hp = ay or (aA and aA.Health) or 0
			local aB = az or (aA and aA.MaxHealth) or 100
			return hp, aB
		end
		local function ax(ay)
			if not ay or not ay.Parent then
				return _F
			end
			if ay:GetAttribute("non_hit_npc") == _T then
				return _F
			end
			if ay:HasTag("Knocked") or ay:HasTag("Crumpled") or ay:HasTag("Ragdolled") then
				return _F
			end
			local hp = aw(ay)
			return hp > 0
		end
		local function ay(az)
			return g:GetPlayerFromCharacter(az) ~= nil
		end
		local function az(aA)
			local aB = {}
			local aC = {}
			local aD = workspace:FindFirstChild("Humanoids")
			local aE = aD and { aD } or { workspace }
			for _, aF in _ip(aE) do
				for _, aG in _ip(aF:GetChildren()) do
					if aG:IsA("Model") and not aC[aG] and not ay(aG) then
						local aH = aG:FindFirstChild("HumanoidRootPart")
						local aI = aG:FindFirstChildOfClass("Humanoid")
						if aH and aI and aG:GetAttribute("non_hit_npc") ~= _T then
							local aJ = aG:GetAttribute("Boss") == _T
							if (not aA) or aJ then
								aC[aG] = _T
								_tin(aB, aG)
							end
						end
					end
				end
			end
			return aB
		end
		local function aA(aB)
			if not aB then
				return ""
			end
			local aC = aB:GetAttribute("NpcName")
			if type(aC) == "string" and #aC > 0 then
				return aC
			end
			return aB.Name
		end
		local function aB()
			local aC = {}
			local aD = {}
			for _, aE in _ip(az(_F)) do
				local aF = aA(aE)
				if #aF > 0 and not aC[aF] then
					aC[aF] = _T
					_tin(aD, aF)
				end
			end
			table.sort(aD)
			if #aD == 0 then
				_tin(aD, "None")
			end
			return aD
		end
		local function aC(aD)
			local aE = ag()
			if not aE then
				return nil
			end
			local aF = nil
			local aG = math.huge
			for _, aH in _ip(az(aD)) do
				if ax(aH) then
					local aI = aA(aH)
					local aJ = (not T.OnlySelectedMobs) or (#T.MobNames == 0) or (aI == T.MobNames)
					local aK = aH:GetAttribute("LastAttacker")
					local lp = ae()
					local aL = T.SkipOthersMobs and aK ~= nil and lp ~= nil and aK ~= lp.Name and aK ~= lp.UserId
					if aJ and not aL then
						local r = aH:FindFirstChild("HumanoidRootPart")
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
			return aF, aG
		end
		local function aD(aE)
			local aF = ag()
			if not aF or not aE then
				return
			end
			local aG = (aE.Position - aF.Position).Magnitude
			if aG <= 6 then
				aF.CFrame = aE
				return
			end
			local aH = _mc(aG / _mx(25, T.TravelSpeed), 0.05, 4.0)
			local tw = u:Create(aF, _tw(aH, Enum.EasingStyle.Linear), { CFrame = aE })
			tw:Play()
			tw.Completed:Wait()
		end
		local function aE(aF)
			local aG = workspace:FindFirstChild("World")
			if aF == "Raids" then
				local aH = aG and aG:FindFirstChild("BetterDialogNpcs")
				local aI = aH and aH:FindFirstChild("Raids")
				if aI then
					return aI:GetPivot() * _cf(0, 0, -4)
				end
			elseif aF == "Nen Wizard Spot" then
				local aH = aG and aG:FindFirstChild("Nen")
				local aI = aH and aH:FindFirstChild("current_wizard")
				if aI then
					return aI:GetPivot() * _cf(0, 0, -4)
				end
			elseif aF == "Black Merchant" then
				local aH = workspace:GetAttribute("BlackMerchantPosition")
				if _tf(aH) == "Vector3" then
					return _cf(aH + _vn(0, 4, 0))
				elseif _tf(aH) == "CFrame" then
					return aH + _vn(0, 4, 0)
				end
			end
			for _, aH in _ip(workspace:GetDescendants()) do
				if (aH:IsA("Model") or aH:IsA("BasePart")) and _sfi(_slw(aH.Name), _slw(aF), 1, _T) then
					return aH:GetPivot() * _cf(0, 4, 0)
				end
			end
			return nil
		end
		local function aF(aG)
			local aH = X[aG]
			if type(aH) == "table" then
				for _, aI in _pr(aH) do
					if _tf(aI) == "Instance" then
						_pc(function()
							aI:Destroy()
						end)
					end
				end
			end
			X[aG] = {}
		end
		local function aG(aH, aI, aJ, aK)
			if not aI or not aI.Parent then
				return
			end
			local aL = aI:IsA("BasePart") and aI
				or aI:FindFirstChild("HumanoidRootPart")
				or aI.PrimaryPart
				or aI:FindFirstChildWhichIsA("BasePart")
			if not aL then
				return
			end
			X[aH] = X[aH] or {}
			if T.ESPChams then
				local aM = "_KH_BN_HL_" .. aH
				local hl = aI:FindFirstChild(aM)
				if not hl then
					hl = _iw("Highlight")
					hl.Name = aM
					hl.Adornee = aI
					hl.FillColor = aK
					hl.OutlineColor = aK
					hl.FillTransparency = 0.65
					hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					hl.Parent = aI
					_tin(X[aH], hl)
				else
					hl.FillColor = aK
					hl.OutlineColor = aK
				end
			else
				local aM = aI:FindFirstChild("_KH_BN_HL_" .. aH)
				if aM then
					aM:Destroy()
				end
			end
			local aM = "_KH_BN_BB_" .. aH
			local bb = aL:FindFirstChild(aM)
			if not bb then
				bb = _iw("BillboardGui")
				bb.Name = aM
				bb.Adornee = aL
				bb.AlwaysOnTop = _T
				bb.Size = _uo(180, 38)
				bb.StudsOffset = _vn(0, 3, 0)
				local aN = _iw("TextLabel")
				aN.Name = "Info"
				aN.BackgroundTransparency = 1
				aN.Size = _us(1, 1)
				aN.Font = Enum.Font.RobotoMono
				aN.TextSize = 13
				aN.TextStrokeTransparency = 0.25
				aN.Parent = bb
				bb.Parent = aL
				_tin(X[aH], bb)
			end
			local aN = bb:FindFirstChild("Info")
			if aN and aN:IsA("TextLabel") then
				aN.TextColor3 = aK
				aN.Text = aJ
			end
		end
		local function aH()
			local aI = ag()
			if T.PlayerESPEnabled then
				local lp = ae()
				for _, aJ in _ip(g:GetPlayers()) do
					if (aJ ~= lp or T.ShowLocalESP) and aJ.Character then
						local r = aJ.Character:FindFirstChild("HumanoidRootPart")
						if r then
							local d = aI and (r.Position - aI.Position).Magnitude or 0
							if d <= T.ESPDist then
								local hp, aK = aw(aJ.Character)
								local aL = {}
								if T.ESPShowName then
									_tin(aL, aJ.DisplayName)
								end
								if T.ESPShowHP then
									_tin(aL, _sf("[%d/%d]", _mf(hp), _mf(_mx(1, aK))))
								end
								if T.ESPShowDist then
									_tin(aL, _sf("%.0fm", d))
								end
								aG("Players", aJ.Character, _tcc(aL, " "), T.PlayerESPColor)
							end
						end
					end
				end
			end
			if T.MobESP then
				local aJ = T.MobESPNearest and aC(_F) or nil
				for _, aK in _ip(az(_F)) do
					if (not T.MobESPNearest) or aK == aJ then
						local r = aK:FindFirstChild("HumanoidRootPart")
						if r then
							local d = aI and (r.Position - aI.Position).Magnitude or 0
							if d <= T.ESPDist then
								local hp, aL = aw(aK)
								local aM = { aA(aK) }
								if T.ESPShowHP then
									_tin(aM, _sf("[%d/%d]", _mf(hp), _mf(_mx(1, aL))))
								end
								if T.ESPShowDist then
									_tin(aM, _sf("%.0fm", d))
								end
								aG("Mobs", aK, _tcc(aM, " "), T.MobESPColor)
							end
						end
					end
				end
			end
			if T.ChestESP then
				local aJ = workspace:FindFirstChild("World")
				local aK = aJ and aJ:FindFirstChild("Chests")
				if aK then
					for _, aL in _ip(aK:GetChildren()) do
						local aM = aL:GetPivot().Position
						local d = aI and (aM - aI.Position).Magnitude or 0
						if d <= T.ESPDist then
							local aN = aL:GetAttribute("ChestType") or aL.Name
							aG("Chests", aL, _sf("%s (%.0fm)", _ts(aN), d), _cr(255, 215, 70))
						end
					end
				end
			end
			if T.ObjectESP then
				local aJ = workspace:FindFirstChild("World")
				local aK = aJ and aJ:FindFirstChild("Nen")
				local aL = aK and aK:FindFirstChild("current_wizard")
				if aL then
					local d = aI and (aL:GetPivot().Position - aI.Position).Magnitude or 0
					aG("Objects", aL, _sf("Nen Master (%.0fm)", d), _cr(190, 90, 255))
				end
			end
		end
		local function aI()
			for aJ, aK in _pr(Y) do
				if _tf(aJ) == "Instance" and aJ.Parent and aJ:IsA("BasePart") then
					_pc(function()
						aJ.CanCollide = aK
					end)
				end
			end
			table.clear(Y)
		end
		local function aJ()
			for aK, aL in _pr(Z) do
				if _tf(aK) == "Instance" and aK.Parent and aK:IsA("BasePart") then
					_pc(function()
						aK.Anchored = aL
					end)
				end
			end
			table.clear(Z)
		end
		local function aK()
			for aL, aM in _pr(aa) do
				if _tf(aL) == "Instance" and aL.Parent and aL:IsA("BasePart") then
					_pc(function()
						aL.CanCollide = aM
					end)
				end
			end
			table.clear(aa)
		end
		local function aL()
			T.QDFly = _F
			ad("FlyLoop")
			local aM = ag()
			if aM then
				local bv = aM:FindFirstChild("_KH_FlyBV")
				if bv then
					bv:Destroy()
				end
				local bg = aM:FindFirstChild("_KH_FlyBG")
				if bg then
					bg:Destroy()
				end
			end
			local aN = ah()
			if aN then
				aN.PlatformStand = _F
			end
		end
		local function aM()
			if T.OrigLighting then
				o.Brightness = T.OrigLighting.Brightness
				o.FogEnd = T.OrigLighting.FogEnd
				o.FogStart = T.OrigLighting.FogStart
				o.GlobalShadows = T.OrigLighting.GlobalShadows
				T.OrigLighting = nil
			end
		end
		local function aN()
			for k, v in _pr(T) do
				if type(v) == "boolean" then
					T[k] = _F
				end
			end
			for aO in _pr(V) do
				ad(aO)
			end
			aL()
			aI()
			aJ()
			aK()
			aM()
			aF("Players")
			aF("Mobs")
			aF("Chests")
			aF("Objects")
			local aO = ah()
			if aO then
				aO.WalkSpeed = T.OrigWalkSpeed or 16
				aO.PlatformStand = _F
			end
		end
		local function aO(aP)
			local aQ = {}
			local lp = ae()
			for _, aR in _ip(g:GetPlayers()) do
				if aP or aR ~= lp then
					_tin(aQ, aR.Name)
				end
			end
			table.sort(aQ)
			if #aQ == 0 then
				_tin(aQ, "None")
			end
			return aQ
		end
		local aP = {}
		local aQ = K:CreateWindow({
			Title = "KATALYST",
			SubTitle = "BEYOND NEN",
			ConfigFolder = "KatalystHub_Beyond_Nen",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		aQ:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Nil-safe LocalPlayer / Character / HumanoidRootPart / Nen / Remote resolution",
				"Auto Parry, Mob & Boss Farm, World Events, Nen Meditation & Stat Points",
				"Quests, Hunter Missions, Raid Tower, Fishing, Mining, Chests & ESP",
			},
		})
		local aR = aQ:AddCategory("Combat & Parry")
		local aS = aR:AddTab("Auto Parry", "shield")
		aP.ParryTab = aS
		local aT = aR:AddTab("Mob & Boss Farm", "skull")
		aP.FarmTab = aT
		local aU = aQ:AddCategory("Nen & Progression")
		local aV = aU:AddTab("Nen & Stats", "sparkles")
		aP.NenTab = aV
		local aW = aU:AddTab("Quests & Raids", "compass")
		aP.QuestTab = aW
		local aX = aQ:AddCategory("Activities & Shop")
		local aY = aX:AddTab("Fishing, Mining & Chests", "pickaxe")
		aP.LifeTab = aY
		local aZ = aQ:AddCategory("World & Misc")
		local a0 = aZ:AddTab("ESP & Visuals", "eye")
		aP.EspTab = a0
		local a1 = aZ:AddTab("Movement & Teleport", "wind")
		aP.MoveTab = a1
		local a2 = aZ:AddTab("Safety & Server", "server")
		aP.ServerTab = a2
		do
			local a3 = aS:AddGroupbox("Auto Parry", "shield")
			local a4 = a3:AddToggle("AutoParry", {
				Text = "Auto Parry",
				Description = "Parries incoming mob and player attacks within range",
				Default = _F,
				Callback = function(a5)
					T.AutoParry = a5
					ad("AutoParryLoop")
					if a5 then
						V.AutoParryLoop = l.Heartbeat:Connect(function()
							local a6 = ag()
							local a7 = af()
							local a8 = ah()
							if not a6 or not a7 or not a8 or a8.Health <= 0 then
								return
							end
							if os.clock() - T.LastParryAt < 0.22 then
								return
							end
							local a9 = workspace:FindFirstChild("Humanoids") or workspace
							for _, a_ in _ip(a9:GetChildren()) do
								if a_ ~= a7 and a_:IsA("Model") then
									local r = a_:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - a6.Position).Magnitude <= T.ParryRange then
										local ba = a_:HasTag("Attacking")
											or a_:HasTag("UsingSkill")
											or a_:HasTag("CanParry")
										local bc = a_:GetAttribute("NpcActiveSkill")
											or a_:GetAttribute("BossTelegraph")
											or a_:GetAttribute("S_ParryWindow")
										if ba or bc ~= nil then
											local bd = _T
											if T.ParryCheckFacing then
												local be = (a6.Position - r.Position)
												if be.Magnitude > 0.01 then
													bd = r.CFrame.LookVector:Dot(be.Unit) > -0.2
												end
											end
											if bd then
												T.LastParryAt = os.clock()
												_tkd((T.ParryLead or 0) / 1000, function()
													if not T.AutoParry or K.Unloaded then
														return
													end
													at(Enum.KeyCode.F, 0.08)
													if T.ParryDodge then
														at(Enum.KeyCode.Q, 0.04)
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
			K:BindKeybind(a4, { Default = Enum.KeyCode.P, Mode = "Toggle" })
			a3:AddSlider("ParryRange", {
				Text = "Parry Range",
				Default = 18,
				Min = 5,
				Max = 60,
				Decimals = 0,
				Callback = function(a5)
					T.ParryRange = _tn(a5) or 18
				end,
			})
			a3:AddSlider("ParryLead", {
				Text = "Parry Lead (ms)",
				Description = "Moves every press earlier or later",
				Default = 45,
				Min = 0,
				Max = 300,
				Decimals = 0,
				Suffix = "ms",
				Callback = function(a5)
					T.ParryLead = _tn(a5) or 45
				end,
			})
			a3:AddToggle("ParryPauseForM1", {
				Text = "Pause Parrying For M1",
				Default = _T,
				Callback = function(a5)
					T.ParryPauseForM1 = a5
				end,
			})
			a3:AddToggle("ParryDodge", {
				Text = "Dodge If Parry On CD",
				Default = _T,
				Callback = function(a5)
					T.ParryDodge = a5
				end,
			})
			a3:AddToggle("ParryFeint", {
				Text = "Auto Feint",
				Default = _F,
				Callback = function(a5)
					T.ParryFeint = a5
				end,
			})
			a3:AddToggle("ParryPunish", {
				Text = "Auto Punish",
				Description = "Attacks block-broken or posture-broken enemies",
				Default = _F,
				Callback = function(a5)
					T.ParryPunish = a5
					if a5 then
						as("ParryPunish", 0.15, function()
							local a6 = ag()
							local a7 = af()
							if not a6 or not a7 then
								return
							end
							for _, a8 in _ip(az(_F)) do
								if a8 ~= a7 and (a8:HasTag("BlockBroken") or a8:HasTag("PostureBroken")) then
									local r = a8:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - a6.Position).Magnitude <= T.ParryRange then
										au()
										break
									end
								end
							end
						end)
					else
						ad("ParryPunish")
					end
				end,
			})
			a3:AddToggle("ParryAvoidBreak", {
				Text = "Avoid Guard Break",
				Default = _T,
				Callback = function(a5)
					T.ParryAvoidBreak = a5
				end,
			})
			a3:AddToggle("ParryCheckFacing", {
				Text = "Check Facing",
				Default = _T,
				Callback = function(a5)
					T.ParryCheckFacing = a5
				end,
			})
			a3:AddDropdown("ParryRollDir", {
				Text = "Roll Direction",
				Values = { "Away", "Toward", "Left", "Right" },
				Default = "Away",
				Callback = function(a5)
					T.ParryRollDir = _ts(a5 or "Away")
				end,
			})
		end
		do
			local a3 = aS:AddGroupbox("Combat Helpers", "swords")
			a3:AddToggle("AutoGrip", {
				Text = "Auto Grip",
				Description = "Grips knocked enemies nearby",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoGrip", 0.3, function()
							local a5 = ag()
							local a6 = af()
							if not a5 or not a6 then
								return
							end
							local a7 = workspace:FindFirstChild("Humanoids") or workspace
							for _, a8 in _ip(a7:GetChildren()) do
								if a8 ~= a6 and a8:IsA("Model") and (a8:HasTag("Knocked") or a8:HasTag("Crumpled")) then
									local r = a8:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - a5.Position).Magnitude <= 14 then
										at(Enum.KeyCode.B, 0.05)
										break
									end
								end
							end
						end)
					else
						T.AutoGrip = _F
						ad("AutoGrip")
					end
				end,
			})
			a3:AddToggle("AutoWinArmWrestle", {
				Text = "Auto Win Arm Wrestling",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoWinArmWrestle", 0.08, function()
							ar("RequestArmWrestle", _T)
						end)
					else
						T.AutoWinArmWrestle = _F
						ad("AutoWinArmWrestle")
					end
				end,
			})
			a3:AddToggle("KeepPvpProtection", {
				Text = "Keep PvP Protection",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("KeepPvpProtection", 2.0, function()
							ao("PvpProtectionService", "Enable")
						end)
					else
						T.KeepPvpProtection = _F
						ad("KeepPvpProtection")
					end
				end,
			})
		end
		do
			local a3 = aT:AddGroupbox("Mob Farm", "swords")
			a3:AddDropdown("MobNames", {
				Text = "Target Mob",
				Values = aB(),
				Default = "None",
				Callback = function(a4)
					local s = _ts(a4 or "")
					T.MobNames = (s == "None") and "" or s
				end,
			})
			a3:AddButton({
				Text = "Refresh Mobs",
				Callback = function()
					if K.Options.MobNames and K.Options.MobNames.SetValues then
						K.Options.MobNames:SetValues(aB())
					end
				end,
			})
			a3:AddToggle("OnlySelectedMobs", {
				Text = "Only These Mobs",
				Default = _F,
				Callback = function(a4)
					T.OnlySelectedMobs = a4
				end,
			})
			a3:AddToggle("SkipOthersMobs", {
				Text = "Skip Others' Mobs",
				Default = _T,
				Callback = function(a4)
					T.SkipOthersMobs = a4
				end,
			})
			a3:AddSlider("MobsHeight", {
				Text = "Height Offset",
				Default = 8,
				Min = -15,
				Max = 25,
				Decimals = 0,
				Callback = function(a4)
					T.MobsHeight = _tn(a4) or 8
				end,
			})
			a3:AddSlider("MobsDistance", {
				Text = "Distance Offset",
				Default = 4,
				Min = 0,
				Max = 20,
				Decimals = 0,
				Callback = function(a4)
					T.MobsDistance = _tn(a4) or 4
				end,
			})
			a3:AddSlider("TravelSpeed", {
				Text = "Travel Speed",
				Default = 120,
				Min = 25,
				Max = 300,
				Decimals = 0,
				Callback = function(a4)
					T.TravelSpeed = _tn(a4) or 120
				end,
			})
			a3:AddToggle("MobFarm", {
				Text = "Mob Farm",
				Description = "Farms nearby mobs above their swing range",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("MobFarm", 0.12, function()
							local a5 = ag()
							local a6 = ah()
							if not a5 or not a6 or a6.Health <= 0 then
								return
							end
							local a7 = aC(_F)
							if not a7 then
								return
							end
							local a8 = a7:FindFirstChild("HumanoidRootPart")
							if not a8 then
								return
							end
							local a9 = a8.Position + _vn(0, T.MobsHeight, 0) - a8.CFrame.LookVector * T.MobsDistance
							local a_ = _CF.lookAt(a9, a8.Position)
							aD(a_)
							local ba = af()
							local bc = ba and ba:FindFirstChildOfClass("Tool")
							if bc then
								_pc(function()
									bc:Activate()
								end)
							else
								au()
							end
						end)
					else
						T.MobFarm = _F
						ad("MobFarm")
					end
				end,
			})
			a3:AddToggle("FreezeMobs", {
				Text = "Freeze Mobs",
				Description = "Anchors nearby mob HumanoidRootParts locally",
				Default = _F,
				Callback = function(a4)
					T.FreezeMobs = a4
					if a4 then
						as("FreezeMobs", 0.25, function()
							for _, a5 in _ip(az(_F)) do
								local r = a5:FindFirstChild("HumanoidRootPart")
								if r and r:IsA("BasePart") then
									if Z[r] == nil then
										Z[r] = r.Anchored
									end
									r.Anchored = _T
									r.AssemblyLinearVelocity = _V3.zero
								end
							end
						end)
					else
						ad("FreezeMobs")
						aJ()
					end
				end,
			})
		end
		do
			local a3 = aT:AddGroupbox("Bosses & World Events", "crown")
			a3:AddDropdown("BossInfoPick", {
				Text = "Boss Select",
				Values = N,
				Default = "Frost Fang",
				Callback = function(a4)
					T.BossInfoPick = _ts(a4 or "Frost Fang")
				end,
			})
			a3:AddButton({
				Text = "Teleport To Boss",
				Callback = function()
					for _, a4 in _ip(az(_T)) do
						local a5 = aA(a4)
						if _sfi(_slw(a5), _slw(T.BossInfoPick), 1, _T) then
							local r = a4:FindFirstChild("HumanoidRootPart")
							if r then
								aD(r.CFrame * _cf(0, 6, 6))
								return
							end
						end
					end
					K:Notify({ Title = "Boss Teleport", Description = T.BossInfoPick .. " is not spawned right now", Time = 3 })
				end,
			})
			a3:AddToggle("BossFarm", {
				Text = "Boss Farm",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("BossFarm", 0.12, function()
							local a5 = ag()
							local a6 = ah()
							if not a5 or not a6 or a6.Health <= 0 then
								return
							end
							local a7 = aC(_T)
							if not a7 then
								return
							end
							local a8 = a7:FindFirstChild("HumanoidRootPart")
							if not a8 then
								return
							end
							local a9 = _CF.lookAt(
								a8.Position + _vn(0, T.MobsHeight, 0) - a8.CFrame.LookVector * T.MobsDistance,
								a8.Position
							)
							aD(a9)
							au()
						end)
					else
						T.BossFarm = _F
						ad("BossFarm")
					end
				end,
			})
			a3:AddToggle("LootBossChests", {
				Text = "Loot Boss Chests",
				Default = _T,
				Callback = function(a4)
					T.LootBossChests = a4
				end,
			})
			a3:AddToggle("BossSniper", {
				Text = "Boss Sniper",
				Description = "Snipes active world bosses and loots dropped chests",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("BossSniper", 0.4, function()
							local a5 = aC(_T)
							if a5 then
								local a6 = a5:FindFirstChild("HumanoidRootPart")
								if a6 then
									aD(a6.CFrame * _cf(0, T.MobsHeight, T.MobsDistance))
									au()
								end
							elseif T.LootBossChests then
								local a6 = workspace:FindFirstChild("World")
								local a7 = a6 and a6:FindFirstChild("Chests")
								if a7 then
									for _, a8 in _ip(a7:GetChildren()) do
										if not a8:GetAttribute("OpenedChest") then
											aD(a8:GetPivot() * _cf(0, 3, 0))
											av(a8)
											ao("ChestService", "OpenChest", a8)
											break
										end
									end
								end
							end
						end)
					else
						T.BossSniper = _F
						ad("BossSniper")
					end
				end,
			})
			a3:AddToggle("WorldEvents", {
				Text = "Auto World Events",
				Description = "Hunts Frost Fang, Node Master, and Hunter Exam events",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("WorldEvents", 1.0, function()
							if workspace:GetAttribute("FrostFangAlive") then
								local a5 = workspace:GetAttribute("FrostFangSpawnPosition")
								if _tf(a5) == "Vector3" then
									aD(_cf(a5 + _vn(0, 6, 0)))
								end
								ar("EventFrostFang")
							end
							local a5 = workspace:FindFirstChild("World")
							local a6 = a5 and a5:FindFirstChild("Nen")
							if a6 and a6:FindFirstChild("current_wizard") then
								ar("EventNodeMaster")
							end
						end)
					else
						T.WorldEvents = _F
						ad("WorldEvents")
					end
				end,
			})
			a3:AddButton({
				Text = "Teleport To Nen Master",
				Description = "Takes you to the Nen Master if spawned",
				Callback = function()
					local a4 = workspace:FindFirstChild("World")
					local a5 = a4 and a4:FindFirstChild("Nen")
					local a6 = a5 and a5:FindFirstChild("current_wizard")
					if a6 then
						aD(a6:GetPivot() * _cf(0, 2, -4))
						av(a6)
					else
						K:Notify({ Title = "Nen Master", Description = "The Nen Master isn't up right now", Time = 3 })
					end
				end,
			})
			a3:AddToggle("GladiatorBattles", {
				Text = "Gladiator Battles",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("GladiatorBattles", 2.0, function()
							ao("GladiatorService", "Join")
							ar("EventGladiator")
						end)
					else
						T.GladiatorBattles = _F
						ad("GladiatorBattles")
					end
				end,
			})
		end
		do
			local a3 = aV:AddGroupbox("Nen Meditation", "sparkles")
			local a4 = a3:AddLabel(al())
			a3:AddButton({
				Text = "Refresh Nen Status",
				Callback = function()
					a4:SetText(al())
				end,
			})
			a3:AddSlider("MeditateTo", {
				Text = "Meditate To",
				Description = "Stops at this many Nen points",
				Default = 1000,
				Min = 50,
				Max = 10000,
				Decimals = 0,
				Callback = function(a5)
					T.MeditateTo = _tn(a5) or 1000
				end,
			})
			a3:AddToggle("AutoMeditate", {
				Text = "Auto Meditate",
				Description = "Meditates and hits every meditation prompt",
				Default = _F,
				Callback = function(a5)
					if a5 then
						as("AutoMeditate", 0.35, function()
							a4:SetText(al())
							local a6 = _tn(ak("NenStat") or ak("Nen")) or 0
							if a6 >= T.MeditateTo then
								return
							end
							local a7 = ag()
							if not a7 then
								return
							end
							ao("MeditationService", "PlaceCarpet")
							ar("StartMeditation")
							local a8 = workspace:FindFirstChild("MeditationParts")
							if a8 then
								for _, a9 in _ip(a8:GetChildren()) do
									if a9:IsA("BasePart") or a9:IsA("Model") then
										av(a9)
										ar("meditationSphreClick", a9)
									end
								end
							end
							local a9 = aj()
							if a9 then
								for _, a_ in _ip(a9:GetDescendants()) do
									if a_:IsA("GuiButton") and a_.Visible and _sfi(_slw(a_.Name), "meditat", 1, _T) then
										ar("meditationSphreClick", a_.Name)
									end
								end
							end
						end)
					else
						T.AutoMeditate = _F
						ad("AutoMeditate")
					end
				end,
			})
			a3:AddToggle("AutoNenTiers", {
				Text = "Auto Nen Tiers",
				Description = "Ranks up your Nen techniques",
				Default = _F,
				Callback = function(a5)
					if a5 then
						as("AutoNenTiers", 1.5, function()
							ao("NenMasteryService", "UpgradeTier")
							ao("NenService", "UpgradeTier")
						end)
					else
						T.AutoNenTiers = _F
						ad("AutoNenTiers")
					end
				end,
			})
			a3:AddToggle("AutoUnlockSkills", {
				Text = "Auto Unlock Skills",
				Default = _F,
				Callback = function(a5)
					if a5 then
						as("AutoUnlockSkills", 2.0, function()
							ao("SkillsService", "UnlockAll")
						end)
					else
						T.AutoUnlockSkills = _F
						ad("AutoUnlockSkills")
					end
				end,
			})
			a3:AddButton({
				Text = "Clear Negative Nen",
				Callback = function()
					ao("NenService", "ClearNegative")
					ar("ClearNegativeNen")
				end,
			})
		end
		do
			local a3 = aV:AddGroupbox("Stats, Talents & Ascension", "trending-up")
			a3:AddDropdown("StatPick", {
				Text = "Stat To Upgrade",
				Values = O,
				Default = "NenStat",
				Callback = function(a4)
					T.StatPick = _ts(a4 or "NenStat")
				end,
			})
			a3:AddToggle("AutoStats", {
				Text = "Auto Stat Points",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoStats", 0.35, function()
							local lp = ae()
							if not lp then
								return
							end
							local a5 = aq("RequestIncrementStat")
							if a5 and a5:IsA("RemoteEvent") then
								ab("IncrementStat", a5.FireServer, a5, T.StatPick, 1)
							elseif a5 and a5:IsA("RemoteFunction") then
								ab("IncrementStatFn", a5.InvokeServer, a5, T.StatPick, 1)
							else
								ao("StatsService", "IncrementStat", T.StatPick, 1)
							end
						end)
					else
						T.AutoStats = _F
						ad("AutoStats")
					end
				end,
			})
			a3:AddToggle("AutoTalents", {
				Text = "Auto Talents",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoTalents", 1.5, function()
							ao("TalentService", "Roll")
						end)
					else
						T.AutoTalents = _F
						ad("AutoTalents")
					end
				end,
			})
			a3:AddToggle("AutoAscend", {
				Text = "Auto Ascend",
				Description = "Ascends as soon as you can",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoAscend", 3.0, function()
							ap("AscensionService", "Ascend")
							ao("AscensionService", "Ascend")
						end)
					else
						T.AutoAscend = _F
						ad("AutoAscend")
					end
				end,
			})
			a3:AddToggle("AutoMilestones", {
				Text = "Auto Milestones",
				Description = "Claims finished milestones",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoMilestones", 3.0, function()
							ao("MilestonesService", "Claim")
							ap("MilestonesService", "ClaimAll")
						end)
					else
						T.AutoMilestones = _F
						ad("AutoMilestones")
					end
				end,
			})
			a3:AddToggle("AutoHunterStars", {
				Text = "Auto Hunter Stars",
				Description = "Claims your Hunter Stars",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoHunterStars", 3.0, function()
							ao("HunterStarService", "Claim")
						end)
					else
						T.AutoHunterStars = _F
						ad("AutoHunterStars")
					end
				end,
			})
			a3:AddButton({
				Text = "Claim Social Rewards",
				Description = "Claims the group and invite rewards",
				Callback = function()
					ap("SocialRewardsService", "ClaimGroup")
					ap("SocialRewardsService", "ClaimInvite")
					K:Notify({ Title = "Social Rewards", Description = "Requested group and invite rewards", Time = 3 })
				end,
			})
			a3:AddToggle("AutoBoostTokens", {
				Text = "Auto Use Boost Tokens",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoBoostTokens", 5.0, function()
							ao("AccountBoostService", "UseBoost")
						end)
					else
						T.AutoBoostTokens = _F
						ad("AutoBoostTokens")
					end
				end,
			})
		end
		do
			local a3 = aW:AddGroupbox("Quests & Missions", "clipboard-list")
			a3:AddInput("QuestPick", {
				Text = "Quest / Board Filter",
				Placeholder = "Leave empty for all",
				Default = "",
				Callback = function(a4)
					T.QuestPick = _ts(a4 or "")
				end,
			})
			a3:AddToggle("AutoQuest", {
				Text = "Auto Quest",
				Description = "Takes and finishes board quests",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoQuest", 2.0, function()
							local ok, a5 = ap("StorylineBoardService", "GetBoard")
							if ok and type(a5) == "table" and a5.Id then
								ap("StorylineBoardService", "Claim", a5.Id)
							end
							if #T.QuestPick > 0 then
								ap("StorylineBoardService", "GetByBoardName", T.QuestPick)
							end
							ao("QuestsService", "AcceptQuest")
							ao("QuestsService", "CompleteQuest")
						end)
					else
						T.AutoQuest = _F
						ad("AutoQuest")
					end
				end,
			})
			a3:AddToggle("AutoSideQuests", {
				Text = "Auto Side Quests",
				Description = "Does the side quests around the map",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoSideQuests", 2.5, function()
							ao("ExplorativeQuestService", "Claim")
							local a5 = workspace:FindFirstChild("GuideTargetAnchors")
							if a5 then
								for _, a in _ip(a5:GetChildren()) do
									av(a)
								end
							end
						end)
					else
						T.AutoSideQuests = _F
						ad("AutoSideQuests")
					end
				end,
			})
			a3:AddToggle("AutoMissions", {
				Text = "Auto Missions (PvE)",
				Description = "Queues PvE Hunter missions and plays them",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoMissions", 3.0, function()
							ao("MissionQueueService", "Queue", "PvE")
							ap("MissionQueueService", "Join")
						end)
					else
						T.AutoMissions = _F
						ad("AutoMissions")
					end
				end,
			})
			a3:AddToggle("AutoBoardChests", {
				Text = "Auto Board Chests",
				Description = "Claims board rewards automatically",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoBoardChests", 3.0, function()
							ao("StorylineBoardService", "Claim")
						end)
					else
						T.AutoBoardChests = _F
						ad("AutoBoardChests")
					end
				end,
			})
			a3:AddToggle("AutoHunterExam", {
				Text = "Auto Hunter Exam",
				Description = "Joins the Hunter Exam when it opens",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoHunterExam", 3.0, function()
							ao("HunterExamCallService", "Join")
							ar("EventHunterExam")
						end)
					else
						T.AutoHunterExam = _F
						ad("AutoHunterExam")
					end
				end,
			})
		end
		do
			local a3 = aW:AddGroupbox("Raid Tower", "castle")
			a3:AddSlider("RaidTarget", {
				Text = "Raid Stop At Floor",
				Default = 25,
				Min = 1,
				Max = 100,
				Decimals = 0,
				Callback = function(a4)
					T.RaidTarget = _tn(a4) or 25
				end,
			})
			a3:AddSlider("RaidRecover", {
				Text = "Raid Recover Floor",
				Default = 5,
				Min = 1,
				Max = 100,
				Decimals = 0,
				Callback = function(a4)
					T.RaidRecover = _tn(a4) or 5
				end,
			})
			a3:AddDropdown("RaidKeep", {
				Text = "On Defeat Action",
				Values = { "Continue", "Restart", "Leave" },
				Default = "Continue",
				Callback = function(a4)
					T.RaidKeep = _ts(a4 or "Continue")
				end,
			})
			a3:AddToggle("AutoRaid", {
				Text = "Auto Raid",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoRaid", 0.25, function()
							local a5 = ag()
							if not a5 then
								return
							end
							for _, a6 in _ip(az(_F)) do
								if a6:GetAttribute("RaidEnemy") == _T and ax(a6) then
									local r = a6:FindFirstChild("HumanoidRootPart")
									if r then
										aD(
											_CF.lookAt(
												r.Position
													+ _vn(0, T.MobsHeight, 0)
													- r.CFrame.LookVector * T.MobsDistance,
												r.Position
											)
										)
										au()
										return
									end
								end
							end
							if T.AutoSkip then
								ao("RaidEntryService", "RaidSkip")
							end
						end)
					else
						T.AutoRaid = _F
						ad("AutoRaid")
					end
				end,
			})
			a3:AddToggle("AutoEnterTower", {
				Text = "Auto Enter Tower",
				Description = "Walks to the Raids NPC and goes in",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoEnterTower", 3.0, function()
							local a5 = workspace:FindFirstChild("World")
							local a6 = a5 and a5:FindFirstChild("BetterDialogNpcs")
							local a7 = a6 and a6:FindFirstChild("Raids")
							if a7 then
								aD(a7:GetPivot() * _cf(0, 0, -4))
								av(a7)
							end
							ao("RaidEntryService", "RaidEnter")
						end)
					else
						T.AutoEnterTower = _F
						ad("AutoEnterTower")
					end
				end,
			})
			a3:AddToggle("AutoPickCards", {
				Text = "Auto Pick Cards",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoPickCards", 0.5, function()
							local a5 = aj()
							if not a5 then
								return
							end
							for _, a6 in _ip(a5:GetDescendants()) do
								if a6:IsA("GuiButton") and a6.Visible and _sfi(a6.Name, "RaidCard", 1, _T) then
									ao("RaidEntryService", "PickCard", a6.Name)
									break
								end
							end
						end)
					else
						T.AutoPickCards = _F
						ad("AutoPickCards")
					end
				end,
			})
			a3:AddToggle("AutoSkip", {
				Text = "Auto Skip Floors",
				Default = _F,
				Callback = function(a4)
					T.AutoSkip = a4
				end,
			})
			a3:AddButton({
				Text = "Go To Raids NPC",
				Callback = function()
					local cf = aE("Raids")
					if cf then
						aD(cf)
					else
						K:Notify({ Title = "Raids", Description = "The Raids NPC isn't loaded", Time = 3 })
					end
				end,
			})
			a3:AddInput("RaidShopWant", {
				Text = "Raid Shop Item",
				Placeholder = "Item name to buy...",
				Default = "",
				Callback = function(a4)
					T.RaidShopWant = _ts(a4 or "")
				end,
			})
			a3:AddToggle("RaidShopAuto", {
				Text = "Auto Buy Raid Shop",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("RaidShopAuto", 3.0, function()
							if #T.RaidShopWant > 0 then
								ap("RaidShopService", "RaidShopOne", T.RaidShopWant)
							end
						end)
					else
						T.RaidShopAuto = _F
						ad("RaidShopAuto")
					end
				end,
			})
		end
		do
			local a3 = aY:AddGroupbox("Fishing", "anchor")
			a3:AddDropdown("FishAt", {
				Text = "Fish At",
				Values = { "Fisherman Hal", "Swamp", "Coast", "Default" },
				Default = "Fisherman Hal",
				Callback = function(a4)
					T.FishAt = _ts(a4 or "Fisherman Hal")
				end,
			})
			a3:AddToggle("AutoFish", {
				Text = "Auto Fish",
				Description = "Fishes for you, no quest needed",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoFish", 0.5, function()
							local a5 = af()
							if not a5 then
								return
							end
							ao("FishingService", "Cast", T.FishAt)
							ao("FishingService", "FishingReel")
							ar("FishingReel")
						end)
					else
						T.AutoFish = _F
						ad("AutoFish")
					end
				end,
			})
			a3:AddButton({
				Text = "Go To Fisherman Hal",
				Callback = function()
					local cf = aE("Fisherman Hal")
					if cf then
						aD(cf)
					else
						K:Notify({ Title = "Fishing", Description = "Fisherman Hal not found in workspace", Time = 3 })
					end
				end,
			})
		end
		do
			local a3 = aY:AddGroupbox("Mining", "pickaxe")
			a3:AddDropdown("MineOres", {
				Text = "Ores To Mine",
				Values = { "All", "Iron", "Gold", "Crystal", "Mythril" },
				Default = "All",
				Callback = function(a4)
					T.MineOres = _ts(a4 or "All")
				end,
			})
			a3:AddToggle("AutoMine", {
				Text = "Auto Mine",
				Description = "Mines the ores you pick",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoMine", 0.35, function()
							local a5 = ag()
							if not a5 then
								return
							end
							local a6 = workspace:FindFirstChild("MinesArea") or workspace
							for _, a7 in _ip(a6:GetDescendants()) do
								if (a7:IsA("Model") or a7:IsA("BasePart")) and _sfi(_slw(a7.Name), "ore", 1, _T) then
									if T.MineOres == "All" or _sfi(_slw(a7.Name), _slw(T.MineOres), 1, _T) then
										aD(a7:GetPivot() * _cf(0, 3, 0))
										av(a7)
										au()
										return
									end
								end
							end
						end)
					else
						T.AutoMine = _F
						ad("AutoMine")
					end
				end,
			})
			a3:AddToggle("AutoBuyPickAxe", {
				Text = "Auto Buy PickAxe",
				Description = "Buys a PickAxe if you don't have one",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoBuyPickAxe", 4.0, function()
							local a5 = af()
							local bp = ai()
							local a6 = (a5 and a5:FindFirstChild("PickAxe")) or (bp and bp:FindFirstChild("PickAxe"))
							if not a6 then
								ap("MerchantService", "BuyPickaxe")
								ao("MerchantService", "BuyPickaxe")
							end
						end)
					else
						T.AutoBuyPickAxe = _F
						ad("AutoBuyPickAxe")
					end
				end,
			})
			a3:AddSlider("SellAt", {
				Text = "Sell At Ores",
				Default = 20,
				Min = 1,
				Max = 100,
				Decimals = 0,
				Callback = function(a4)
					T.SellAt = _tn(a4) or 20
				end,
			})
			a3:AddToggle("AutoSellOres", {
				Text = "Auto Sell Ores",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoSellOres", 3.0, function()
							ao("MerchantService", "SellOres")
							ar("SellOres")
						end)
					else
						T.AutoSellOres = _F
						ad("AutoSellOres")
					end
				end,
			})
			a3:AddButton({
				Text = "Teleport To Mine Gate",
				Callback = function()
					local cf = aE("Mine Gate")
					if cf then
						aD(cf)
					else
						K:Notify({ Title = "Mining", Description = "Mine Gate not found", Time = 3 })
					end
				end,
			})
		end
		do
			local a3 = aY:AddGroupbox("Chests, Shop & Menu", "package")
			a3:AddDropdown("ChestTiers", {
				Text = "Chest Tiers",
				Values = { "All", "Common", "Rare", "Epic", "Extraordinary", "Legendary", "Mythical" },
				Default = "All",
				Callback = function(a4)
					T.ChestTiers = _ts(a4 or "All")
				end,
			})
			a3:AddToggle("AutoChests", {
				Text = "Auto Loot Chests",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoChests", 0.5, function()
							local a5 = workspace:FindFirstChild("World")
							local a6 = a5 and a5:FindFirstChild("Chests")
							if not a6 then
								return
							end
							for _, a7 in _ip(a6:GetChildren()) do
								if not a7:GetAttribute("OpenedChest") then
									local a8 = _ts(a7:GetAttribute("ChestType") or a7.Name)
									if T.ChestTiers == "All" or _sfi(_slw(a8), _slw(T.ChestTiers), 1, _T) then
										aD(a7:GetPivot() * _cf(0, 3, 0))
										av(a7)
										ao("ChestService", "OpenChest", a7)
										break
									end
								end
							end
						end)
					else
						T.AutoChests = _F
						ad("AutoChests")
					end
				end,
			})
			a3:AddToggle("AutoOpenChests", {
				Text = "Auto Open Chests",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoOpenChests", 1.5, function()
							ao("ChestService", "OpenChest")
						end)
					else
						T.AutoOpenChests = _F
						ad("AutoOpenChests")
					end
				end,
			})
			a3:AddButton({
				Text = "Open Chests Now",
				Callback = function()
					ao("ChestService", "OpenChest")
				end,
			})
			a3:AddToggle("AutoSellItems", {
				Text = "Auto Sell Items (Keep Equipped)",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoSellItems", 4.0, function()
							ao("MerchantService", "SellItems", { KeepEquipped = _T })
						end)
					else
						T.AutoSellItems = _F
						ad("AutoSellItems")
					end
				end,
			})
			a3:AddSlider("GambleBet", {
				Text = "Gamble Bet (Jenni)",
				Default = 1000,
				Min = 100,
				Max = 50000,
				Decimals = 0,
				Callback = function(a4)
					T.GambleBet = _tn(a4) or 1000
				end,
			})
			a3:AddToggle("AutoGamble", {
				Text = "Auto Gamble",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoGamble", 2.0, function()
							ar("Gamble", T.GambleBet)
						end)
					else
						T.AutoGamble = _F
						ad("AutoGamble")
					end
				end,
			})
			a3:AddToggle("AutoLearnScrolls", {
				Text = "Auto Learn Scrolls",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoLearnScrolls", 2.0, function()
							local bp = ai()
							local a5 = af()
							local a6 = ah()
							if not bp or not a5 or not a6 then
								return
							end
							for _, a7 in _ip(bp:GetChildren()) do
								if a7:IsA("Tool") and _sfi(_slw(a7.Name), "scroll", 1, _T) then
									a6:EquipTool(a7)
									_tkw(0.1)
									a7:Activate()
									break
								end
							end
						end)
					else
						T.AutoLearnScrolls = _F
						ad("AutoLearnScrolls")
					end
				end,
			})
			a3:AddDivider()
			a3:AddSlider("MenuSlot", {
				Text = "Save Slot",
				Default = 1,
				Min = 1,
				Max = 5,
				Decimals = 0,
				Callback = function(a4)
					T.MenuSlot = _tn(a4) or 1
				end,
			})
			a3:AddToggle("MenuAutoSlot", {
				Text = "Auto Select Slot",
				Default = _F,
				Callback = function(a4)
					T.MenuAutoSlot = a4
					if a4 then
						ap("SlotService", "SelectSlot", T.MenuSlot)
					end
				end,
			})
			a3:AddToggle("MenuSpin", {
				Text = "Auto Spin (Main Menu)",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("MenuSpin", 1.2, function()
							ap("SlotService", "Spin")
						end)
					else
						T.MenuSpin = _F
						ad("MenuSpin")
					end
				end,
			})
			a3:AddDropdown("InvitePick", {
				Text = "Party Invite Player",
				Values = aO(_F),
				Default = "None",
				Callback = function(a4)
					local s = _ts(a4 or "")
					T.InvitePick = (s == "None") and "" or s
				end,
			})
			a3:AddButton({
				Text = "Refresh Party Players",
				Callback = function()
					if K.Options.InvitePick and K.Options.InvitePick.SetValues then
						K.Options.InvitePick:SetValues(aO(_F))
					end
				end,
			})
			a3:AddToggle("AutoInvite", {
				Text = "Auto Invite Player",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoInvite", 2.0, function()
							if #T.InvitePick > 0 then
								local a5 = g:FindFirstChild(T.InvitePick)
								if a5 then
									ao("PartyService", "Invite", a5)
								end
							end
						end)
					else
						T.AutoInvite = _F
						ad("AutoInvite")
					end
				end,
			})
		end
		do
			local a3 = a0:AddGroupbox("ESP & Lighting", "eye")
			a3:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(a4)
					T.PlayerESPEnabled = a4
					if a4 then
						as("ESPRefresh", 0.3, aH)
					else
						aF("Players")
						if not T.MobESP and not T.ChestESP and not T.ObjectESP then
							ad("ESPRefresh")
						end
					end
				end,
			})
			a3:AddColorPicker("PlayerESPColor", {
				Text = "Player ESP Color",
				Default = _cr(0, 210, 255),
				Callback = function(a4)
					T.PlayerESPColor = a4
				end,
			})
			a3:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Default = _F,
				Callback = function(a4)
					T.ShowLocalESP = a4
				end,
			})
			a3:AddToggle("MobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(a4)
					T.MobESP = a4
					if a4 then
						as("ESPRefresh", 0.3, aH)
					else
						aF("Mobs")
						if not T.PlayerESPEnabled and not T.ChestESP and not T.ObjectESP then
							ad("ESPRefresh")
						end
					end
				end,
			})
			a3:AddColorPicker("MobESPColor", {
				Text = "Mob ESP Color",
				Default = _cr(255, 110, 70),
				Callback = function(a4)
					T.MobESPColor = a4
				end,
			})
			a3:AddToggle("MobESPNearest", {
				Text = "Mob ESP Nearest Only",
				Default = _F,
				Callback = function(a4)
					T.MobESPNearest = a4
				end,
			})
			a3:AddToggle("ChestESP", {
				Text = "Chest Spawn ESP",
				Description = "Shows where chests spawn",
				Default = _F,
				Callback = function(a4)
					T.ChestESP = a4
					if a4 then
						as("ESPRefresh", 0.3, aH)
					else
						aF("Chests")
						if not T.PlayerESPEnabled and not T.MobESP and not T.ObjectESP then
							ad("ESPRefresh")
						end
					end
				end,
			})
			a3:AddToggle("ObjectESP", {
				Text = "Boss & Master ESP",
				Default = _F,
				Callback = function(a4)
					T.ObjectESP = a4
					if a4 then
						as("ESPRefresh", 0.3, aH)
					else
						aF("Objects")
						if not T.PlayerESPEnabled and not T.MobESP and not T.ChestESP then
							ad("ESPRefresh")
						end
					end
				end,
			})
			a3:AddSlider("ESPDist", {
				Text = "ESP Max Distance",
				Default = 5000,
				Min = 100,
				Max = 15000,
				Decimals = 0,
				Callback = function(a4)
					T.ESPDist = _tn(a4) or 5000
				end,
			})
			a3:AddToggle("ESPChams", {
				Text = "ESP Chams",
				Default = _F,
				Callback = function(a4)
					T.ESPChams = a4
				end,
			})
			a3:AddToggle("Fullbright", {
				Text = "Fullbright",
				Default = _F,
				Callback = function(a4)
					T.Fullbright = a4
					ad("Fullbright")
					if a4 then
						if not T.OrigLighting then
							T.OrigLighting = {
								Brightness = o.Brightness,
								FogEnd = o.FogEnd,
								FogStart = o.FogStart,
								GlobalShadows = o.GlobalShadows,
							}
						end
						V.Fullbright = l.RenderStepped:Connect(function()
							o.Brightness = 2
							o.GlobalShadows = _F
							o.FogEnd = 100000
						end)
					else
						aM()
					end
				end,
			})
			a3:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(a4)
					T.NoFog = a4
					ad("NoFog")
					if a4 then
						if not T.OrigLighting then
							T.OrigLighting = {
								Brightness = o.Brightness,
								FogEnd = o.FogEnd,
								FogStart = o.FogStart,
								GlobalShadows = o.GlobalShadows,
							}
						end
						V.NoFog = l.RenderStepped:Connect(function()
							o.FogStart = 100000
							o.FogEnd = 100000
						end)
					else
						aM()
					end
				end,
			})
		end
		do
			local a3 = a1:AddGroupbox("Movement", "wind")
			local a4 = a3:AddToggle("WalkSpeedToggle", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(a5)
					T.WalkSpeedToggle = a5
					ad("WalkSpeedLoop")
					local a6 = ah()
					if a5 then
						if a6 and T.OrigWalkSpeed == nil then
							T.OrigWalkSpeed = a6.WalkSpeed
						end
						V.WalkSpeedLoop = l.Heartbeat:Connect(function()
							local h = ah()
							if h then
								h.WalkSpeed = T.WalkSpeed
							end
						end)
					elseif a6 then
						a6.WalkSpeed = T.OrigWalkSpeed or 16
					end
				end,
			})
			K:BindKeybind(a4, { Default = Enum.KeyCode.Z, Mode = "Toggle" })
			a3:AddSlider("WalkSpeed", {
				Text = "WalkSpeed",
				Default = 50,
				Min = 16,
				Max = 200,
				Decimals = 0,
				Callback = function(a5)
					T.WalkSpeed = _tn(a5) or 50
				end,
			})
			a3:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(a5)
					T.InfiniteJump = a5
					ad("InfiniteJump")
					if a5 then
						V.InfiniteJump = m.JumpRequest:Connect(function()
							local a6 = ag()
							if a6 then
								local a7 = a6.AssemblyLinearVelocity
								a6.AssemblyLinearVelocity = _vn(a7.X, T.InfiniteJumpHeight, a7.Z)
							end
						end)
					end
				end,
			})
			a3:AddSlider("InfiniteJumpHeight", {
				Text = "Jump Height",
				Default = 50,
				Min = 20,
				Max = 150,
				Decimals = 0,
				Callback = function(a5)
					T.InfiniteJumpHeight = _tn(a5) or 50
				end,
			})
			local a5 = a3:AddToggle("QDFly", {
				Text = "Fly",
				Description = "Fly around the map in any direction",
				Default = _F,
				Callback = function(a6)
					if not a6 then
						aL()
						return
					end
					T.QDFly = _T
					ad("FlyLoop")
					V.FlyLoop = l.RenderStepped:Connect(function()
						local a7 = ag()
						local a8 = ah()
						local a9 = workspace.CurrentCamera
						if not a7 or not a8 or not a9 then
							return
						end
						a8.PlatformStand = _T
						local bv = a7:FindFirstChild("_KH_FlyBV")
						if not bv then
							bv = _iw("BodyVelocity")
							bv.Name = "_KH_FlyBV"
							bv.MaxForce = _vn(9e9, 9e9, 9e9)
							bv.Parent = a7
						end
						local bg = a7:FindFirstChild("_KH_FlyBG")
						if not bg then
							bg = _iw("BodyGyro")
							bg.Name = "_KH_FlyBG"
							bg.MaxTorque = _vn(9e9, 9e9, 9e9)
							bg.P = 9e4
							bg.Parent = a7
						end
						local a_ = _V3.zero
						if m:IsKeyDown(Enum.KeyCode.W) then
							a_ = a_ + a9.CFrame.LookVector
						end
						if m:IsKeyDown(Enum.KeyCode.S) then
							a_ = a_ - a9.CFrame.LookVector
						end
						if m:IsKeyDown(Enum.KeyCode.A) then
							a_ = a_ - a9.CFrame.RightVector
						end
						if m:IsKeyDown(Enum.KeyCode.D) then
							a_ = a_ + a9.CFrame.RightVector
						end
						if m:IsKeyDown(Enum.KeyCode.Space) then
							a_ = a_ + _vn(0, 1, 0)
						end
						if m:IsKeyDown(Enum.KeyCode.LeftShift) then
							a_ = a_ - _vn(0, 1, 0)
						end
						bv.Velocity = a_.Magnitude > 0 and (a_.Unit * T.FlySpeed) or _V3.zero
						bg.CFrame = a9.CFrame
					end)
				end,
			})
			K:BindKeybind(a5, { Default = Enum.KeyCode.F, Mode = "Toggle" })
			a3:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 65,
				Min = 15,
				Max = 250,
				Decimals = 0,
				Callback = function(a6)
					T.FlySpeed = _tn(a6) or 65
				end,
			})
			a3:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(a6)
					T.Noclip = a6
					ad("NoclipLoop")
					if a6 then
						V.NoclipLoop = l.Stepped:Connect(function()
							local a7 = af()
							if not a7 then
								return
							end
							for _, a8 in _ip(a7:GetDescendants()) do
								if a8:IsA("BasePart") then
									if Y[a8] == nil then
										Y[a8] = a8.CanCollide
									end
									a8.CanCollide = _F
								end
							end
						end)
					else
						aI()
					end
				end,
			})
			a3:AddToggle("AnimSpeed", {
				Text = "Anim Speed",
				Default = _F,
				Callback = function(a6)
					T.AnimSpeed = a6
					ad("AnimSpeed")
					if a6 then
						V.AnimSpeed = l.Heartbeat:Connect(function()
							local a7 = ah()
							local a8 = a7 and a7:FindFirstChildOfClass("Animator")
							if a8 then
								for _, a9 in _ip(a8:GetPlayingAnimationTracks()) do
									a9:AdjustSpeed(T.AnimSpeedValue)
								end
							end
						end)
					else
						local a7 = ah()
						local a8 = a7 and a7:FindFirstChildOfClass("Animator")
						if a8 then
							for _, a9 in _ip(a8:GetPlayingAnimationTracks()) do
								a9:AdjustSpeed(1)
							end
						end
					end
				end,
			})
			a3:AddSlider("AnimSpeedSlider", {
				Text = "Animation Speed",
				Default = 1.0,
				Min = 0.1,
				Max = 5.0,
				Decimals = 2,
				Suffix = "x",
				Callback = function(a6)
					T.AnimSpeedValue = _tn(a6) or 1.0
				end,
			})
		end
		do
			local a3 = a1:AddGroupbox("Teleports & Retreat", "map-pin")
			a3:AddDropdown("AreaTp", {
				Text = "Area Teleport",
				Values = P,
				Default = "Spawn",
				Callback = function(a4)
					T.AreaTp = _ts(a4 or "Spawn")
				end,
			})
			a3:AddButton({
				Text = "Teleport To Area",
				Callback = function()
					local cf = aE(T.AreaTp)
					if cf then
						aD(cf)
					else
						K:Notify({ Title = "Area Teleport", Description = "Area anchor not found for " .. T.AreaTp, Time = 3 })
					end
				end,
			})
			a3:AddSlider("RetreatHP", {
				Text = "Retreat At HP %",
				Default = 25,
				Min = 5,
				Max = 90,
				Decimals = 0,
				Suffix = "%",
				Callback = function(a4)
					T.RetreatHP = _tn(a4) or 25
				end,
			})
			a3:AddToggle("AutoRetreat", {
				Text = "Auto Retreat",
				Description = "Teleport to your retreat point when health gets low",
				Default = _F,
				Callback = function(a4)
					T.AutoRetreat = a4
					ad("AutoRetreat")
					if a4 then
						V.AutoRetreat = l.Heartbeat:Connect(function()
							if not T.RetreatPosition then
								return
							end
							local a5 = ah()
							local a6 = ag()
							if a5 and a6 and a5.MaxHealth > 0 and a5.Health > 0 then
								if (a5.Health / a5.MaxHealth) * 100 <= T.RetreatHP then
									a6.CFrame = T.RetreatPosition
								end
							end
						end)
					end
				end,
			})
			a3:AddButton({
				Text = "Set Retreat Position",
				Callback = function()
					local a4 = ag()
					if a4 then
						T.RetreatPosition = a4.CFrame
						K:Notify({
							Title = "Retreat",
							Description = _sf(
								"Retreat set: %.0f, %.0f, %.0f",
								a4.Position.X,
								a4.Position.Y,
								a4.Position.Z
							),
							Time = 3,
						})
					else
						K:Notify({ Title = "Retreat", Description = "Character root not ready", Time = 3 })
					end
				end,
			})
			a3:AddButton({
				Text = "Clear Retreat Position",
				Callback = function()
					T.RetreatPosition = nil
					K:Notify({ Title = "Retreat", Description = "Retreat position cleared", Time = 3 })
				end,
			})
			a3:AddToggle("TeleportBackOnDeath", {
				Text = "Teleport Back On Death",
				Default = _F,
				Callback = function(a4)
					T.TeleportBackOnDeath = a4
					ad("DeathTpChar")
					ad("DeathTpDied")
					local lp = ae()
					if a4 and lp then
						local function a5(a6)
							ad("DeathTpDied")
							local a7 = a6 and a6:WaitForChild("Humanoid", 5)
							if a7 then
								V.DeathTpDied = a7.Died:Connect(function()
									local r = a6:FindFirstChild("HumanoidRootPart")
									if r then
										T.DeathCFrame = r.CFrame
									end
								end)
							end
							if T.DeathCFrame then
								local r = a6 and a6:WaitForChild("HumanoidRootPart", 5)
								if r then
									_tkw(0.3)
									r.CFrame = T.DeathCFrame
									T.DeathCFrame = nil
								end
							end
						end
						if lp.Character then
							_tks(a5, lp.Character)
						end
						V.DeathTpChar = lp.CharacterAdded:Connect(a5)
					else
						T.DeathCFrame = nil
					end
				end,
			})
		end
		do
			local a3 = a2:AddGroupbox("Safety & Server", "server")
			a3:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(a4)
					T.AntiAFK = a4
					ad("AntiAFK")
					local lp = ae()
					if a4 and lp and lp.Idled then
						V.AntiAFK = lp.Idled:Connect(function()
							ab("AntiAFK", function()
								G:CaptureController()
								G:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			a3:AddToggle("AntiFling", {
				Text = "Anti Fling",
				Description = "Disables collisions against other players' characters",
				Default = _F,
				Callback = function(a4)
					T.AntiFling = a4
					ad("AntiFling")
					if a4 then
						V.AntiFling = l.Stepped:Connect(function()
							local lp = ae()
							for _, a5 in _ip(g:GetPlayers()) do
								if a5 ~= lp and a5.Character then
									for _, a6 in _ip(a5.Character:GetDescendants()) do
										if a6:IsA("BasePart") then
											if aa[a6] == nil then
												aa[a6] = a6.CanCollide
											end
											a6.CanCollide = _F
										end
									end
								end
							end
						end)
					else
						aK()
					end
				end,
			})
			a3:AddToggle("AutoRespawn", {
				Text = "Auto Respawn",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("AutoRespawn", 1.5, function()
							local a5 = ah()
							if a5 and a5.Health <= 0 then
								ao("DeathService", "Respawn")
							end
						end)
					else
						T.AutoRespawn = _F
						ad("AutoRespawn")
					end
				end,
			})
			a3:AddToggle("ReviveWithJenni", {
				Text = "Revive With Jenni",
				Description = "Pays the game's Jenni revive when offered, never Robux",
				Default = _F,
				Callback = function(a4)
					if a4 then
						as("ReviveWithJenni", 1.5, function()
							local a5 = aj()
							if not a5 then
								return
							end
							for _, a6 in _ip(a5:GetDescendants()) do
								if a6:IsA("GuiButton") and a6.Visible and _sfi(_slw(a6.Name), "jenni", 1, _T) then
									ao("DeathService", "ReviveJenni")
									break
								end
							end
						end)
					else
						T.ReviveWithJenni = _F
						ad("ReviveWithJenni")
					end
				end,
			})
			a3:AddToggle("AutoRejoin", {
				Text = "Auto Rejoin",
				Description = "Automatically rejoin if you get kicked or disconnected",
				Default = _F,
				Callback = function(a4)
					T.AutoRejoin = a4
					ad("AutoRejoin")
					if a4 then
						V.AutoRejoin = I.ErrorMessageChanged:Connect(function()
							if T.AutoRejoin then
								_tkw(1)
								A:Teleport(game.PlaceId, ae())
							end
						end)
					end
				end,
			})
			a3:AddDropdown("FlingTargetName", {
				Text = "Fling Target Player",
				Values = aO(_F),
				Default = "None",
				Callback = function(a4)
					local s = _ts(a4 or "")
					T.FlingTargetName = (s == "None") and "" or s
				end,
			})
			a3:AddToggle("FlingTarget", {
				Text = "Fling Player",
				Description = "Teleport to a player and launch them into the sky",
				Default = _F,
				Callback = function(a4)
					T.FlingTarget = a4
					ad("FlingLoop")
					local a5 = ag()
					if a4 then
						local a6 = a5 and a5.CFrame
						T.LastSafeCFrame = a6 or T.LastSafeCFrame
						V.FlingLoop = l.Heartbeat:Connect(function()
							local a7 = #T.FlingTargetName > 0 and g:FindFirstChild(T.FlingTargetName)
							local a8 = a7 and a7.Character and a7.Character:FindFirstChild("HumanoidRootPart")
							local a9 = ag()
							if a8 and a9 then
								a9.CFrame = a8.CFrame
								a9.AssemblyAngularVelocity = _vn(9000, 9000, 9000)
							end
						end)
					elseif a5 then
						a5.AssemblyAngularVelocity = _V3.zero
						a5.AssemblyLinearVelocity = _V3.zero
						if T.LastSafeCFrame then
							a5.CFrame = T.LastSafeCFrame
						end
					end
				end,
			})
			a3:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					ab("Rejoin", function()
						A:TeleportToPlaceInstance(game.PlaceId, game.JobId, ae())
					end)
				end,
			})
			a3:AddButton({
				Text = "Server Hop",
				Callback = function()
					ab("ServerHop", function()
						local a4 = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100",
							game.PlaceId
						)
						local ok, a5 = _pc(game.HttpGet, game, a4)
						if ok and type(a5) == "string" then
							local a6, a7 = _pc(E.JSONDecode, E, a5)
							for _, a8 in _ip((a6 and type(a7) == "table" and a7.data) or {}) do
								if
									type(a8) == "table"
									and a8.id ~= game.JobId
									and (a8.playing or 0) < (a8.maxPlayers or 100)
								then
									A:TeleportToPlaceInstance(game.PlaceId, a8.id, ae())
									return
								end
							end
						end
						K:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
					end)
				end,
			})
		end
		K:OnUnload(function()
			aN()
		end)
		local S =
			{ Unloaded = _F, Connections = V, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = T }
		local function a3(a4, a5)
			if type(T) == "table" and T[a4] ~= nil then
				return T[a4]
			end
			local a6 = K and K.Flags or {}
			if a6[a4] ~= nil then
				return a6[a4]
			end
			local a7 = K and K.Options and K.Options[a4]
			if type(a7) == "table" and a7.Value ~= nil then
				return a7.Value
			end
			return a5
		end
		local a4 = {
			CLEAN_SLUG = M,
			Library = K,
			Window = aQ,
			Tabs = aP,
			S = S,
			safeCall = ab,
			getFlag = a3,
			Players = g,
			ReplicatedStorage = j,
			RunService = l,
			UserInputService = m,
			Lighting = o,
			TweenService = u,
			TeleportService = A,
			HttpService = E,
			VirtualUser = G,
			VirtualInputManager = H,
			GuiService = I,
			LocalPlayer = J,
			BOSS_NAMES = N,
			STAT_NAMES = O,
			AREA_KEYWORDS = P,
			State = T,
			Connections = V,
			WarnedTags = W,
			ESPObjects = X,
			NoclipCache = Y,
			FrozenMobCache = Z,
			AntiFlingCache = aa,
			clearConnection = ad,
			getLocalPlayer = ae,
			getCharacter = af,
			getRoot = ag,
			getHumanoid = ah,
			getBackpack = ai,
			getPlayerGui = aj,
			getNenValue = ak,
			getNenSummaryText = al,
			findKnitService = am,
			findServiceRemote = an,
			fireServiceEvent = ao,
			invokeServiceFunc = ap,
			findNamedRemote = aq,
			fireNamedRemote = ar,
			startWorkerLoop = as,
			sendKeyTap = at,
			sendMouseClick = au,
			triggerInteractable = av,
			getModelHealth = aw,
			isMobAlive = ax,
			isPlayerCharacter = ay,
			listWorkspaceMobs = az,
			getMobLabel = aA,
			listUniqueMobNames = aB,
			findNearestMob = aC,
			moveRootSmooth = aD,
			getAreaTargetCFrame = aE,
			clearESPGroup = aF,
			applyTargetESP = aG,
			refreshESPTick = aH,
			restoreNoclip = aI,
			restoreFrozenMobs = aJ,
			restoreAntiFling = aK,
			disableFly = aL,
			restoreLighting = aM,
			restoreAllState = aN,
			listPlayerNames = aO,
			CombatCategory = aR,
			ParryTab = aS,
			FarmTab = aT,
			NenCategory = aU,
			NenTab = aV,
			QuestTab = aW,
			LifeCategory = aX,
			LifeTab = aY,
			MiscCategory = aZ,
			EspTab = a0,
			MoveTab = a1,
			ServerTab = a2,
		}
		do
			local a5 = (function()
				return function(a6)
					assert(type(a6) == "table", "[Beyond_Nen:01] ctx table required")
					local S = a6.S or {}
					local a7 = a6.Library
					local a8 = a6.Window
					local a9 = a6.Tabs or {}
					local a_ = a6.State or S.State or {}
					local ba = a6.Connections or S.Connections or {}
					local bc = a6.WarnedTags or {}
					local bd = a6.CLEAN_SLUG or "Beyond_Nen"
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.State = a_
					S.Connections = ba
					local be = a6.RemotesExt or {}
					local bf = a6.HooksExt or {}
					local bh = a6.ParryNenExt or {}
					a6.RemotesExt = be
					a6.HooksExt = bf
					a6.ParryNenExt = bh
					local bi = {}
					local bj = {}
					local bk = {}
					local bl = {}
					local function bo(bq)
						local br = _rg(_G, bq)
						if br ~= nil then
							return br
						end
						local bs = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(bs) == "function" then
							local ok, bt = _pc(bs)
							if ok and type(bt) == "table" then
								local bu = _rg(bt, bq)
								if bu ~= nil then
									return bu
								end
							end
						end
						return nil
					end
					local function bq(br)
						local cr = bo("cloneref")
						if type(cr) == "function" and _tf(br) == "Instance" then
							local ok, bs = _pc(cr, br)
							if ok and bs ~= nil then
								return bs
							end
						end
						return br
					end
					local function br(bs)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, bt = _pc(game.GetService, game, bs)
						if ok and bt ~= nil then
							return bq(bt)
						end
						return nil
					end
					local bs = a6.Players or br("Players")
					local bt = a6.ReplicatedStorage or br("ReplicatedStorage")
					local bu = a6.RunService or br("RunService")
					local bw = a6.UserInputService or br("UserInputService")
					local bx = a6.TweenService or br("TweenService")
					local by = a6.HttpService or br("HttpService")
					local bz = a6.VirtualInputManager or br("VirtualInputManager")
					local bA = a6.GuiService or br("GuiService")
					local bB = br("TextChatService")
					local bC = br("Stats")
					local bD = br("CoreGui")
					local bE = br("ScriptContext")
					local bF = a6.LocalPlayer or (bs and bs.LocalPlayer) or nil
					local function bG()
						local bH = bo("tick")
						if type(bH) == "function" then
							local ok, t = _pc(bH)
							if ok and type(t) == "number" then
								return t
							end
						end
						return os.clock()
					end
					local function bH(bI, bJ, bK, bL)
						local bM = _ts(bI or bd) .. "|" .. _ts(bJ or "")
						local bN = bG()
						local bO = bk[bM]
						if bO and (bN - bO) < 2.5 then
							return
						end
						bk[bM] = bN
						if a7 and type(a7.Notify) == "function" then
							_pc(function()
								a7:Notify({ Title = _ts(bI or bd), Description = _ts(bJ or ""), Time = _tn(bK) or 3, Type = bL })
							end)
						end
					end
					local function bI(bJ, fn, ...)
						if type(fn) ~= "function" then
							return _F, "not a function"
						end
						local ok, a, b, c = _pc(fn, ...)
						if not ok then
							if #bl >= 80 then
								_trm(bl, 1)
							end
							_tin(bl, { tag = _ts(bJ), err = _ts(a), at = bG() })
							if not bc[bJ] then
								bc[bJ] = _T
							end
						end
						return ok, a, b, c
					end
					local function bJ(bK, bL)
						if type(a_) == "table" and a_[bK] ~= nil then
							return a_[bK]
						end
						if a7 and type(a7.Flags) == "table" and a7.Flags[bK] ~= nil then
							return a7.Flags[bK]
						end
						if a7 and type(a7.Options) == "table" and type(a7.Options[bK]) == "table" then
							if a7.Options[bK].Value ~= nil then
								return a7.Options[bK].Value
							end
						end
						if a7 and type(a7.Toggles) == "table" and type(a7.Toggles[bK]) == "table" then
							if a7.Toggles[bK].Value ~= nil then
								return a7.Toggles[bK].Value
							end
						end
						return bL
					end
					local function bK(bL)
						if not a7 or type(bL) ~= "string" or bL == "" then
							return _F
						end
						if type(a7.Options) == "table" and a7.Options[bL] ~= nil then
							return _F
						end
						if type(a7.Toggles) == "table" and a7.Toggles[bL] ~= nil then
							return _F
						end
						return _T
					end
					local function bL(bM, bN, bO)
						if type(bM) ~= "string" or bM == "" or bj[bM] then
							return _F
						end
						local bP = nil
						if a7 and type(a7.Options) == "table" then
							bP = a7.Options[bM]
						end
						if not bP and a7 and type(a7.Toggles) == "table" then
							bP = a7.Toggles[bM]
						end
						if type(bP) ~= "table" or type(bP.SetValue) ~= "function" then
							a_[bM] = bN
							return _F
						end
						if bP.Value == bN then
							a_[bM] = bN
							return _T
						end
						bj[bM] = _T
						local ok = _pc(bP.SetValue, bP, bN, bO)
						bj[bM] = nil
						if ok then
							a_[bM] = bN
						end
						return ok
					end
					local function bM(bN, bO)
						if not bO then
							return nil
						end
						if type(bN) == "string" and bN ~= "" then
							local bP = ba[bN]
							if bP and bP ~= bO then
								_pc(function()
									if _tf(bP) == "RBXScriptConnection" or type(bP.Disconnect) == "function" then
										bP:Disconnect()
									end
								end)
							end
							ba[bN] = bO
						end
						_tin(bi, bO)
						_tin(S.TempConnections, bO)
						return bO
					end
					local function bN(bO)
						local bP = ba[bO]
						if bP then
							_pc(function()
								if _tf(bP) == "RBXScriptConnection" or type(bP.Disconnect) == "function" then
									bP:Disconnect()
								end
							end)
							ba[bO] = nil
						end
					end
					local function bO(bP, bQ, bR)
						if not bP or type(bP.FindFirstChild) ~= "function" then
							return nil
						end
						local ok, bS = _pc(bP.FindFirstChild, bP, bQ, bR)
						if ok then
							return bS
						end
						return nil
					end
					local function bP(bQ, bR)
						if not bQ or type(bQ.FindFirstChildOfClass) ~= "function" then
							return nil
						end
						local ok, bS = _pc(bQ.FindFirstChildOfClass, bQ, bR)
						if ok then
							return bS
						end
						return nil
					end
					local function bQ(bR, bS, bT)
						if not bR or type(bR.FindFirstChildWhichIsA) ~= "function" then
							return nil
						end
						local ok, bU = _pc(bR.FindFirstChildWhichIsA, bR, bS, bT)
						if ok then
							return bU
						end
						return nil
					end
					local function bR(bS, bT)
						if not bS or type(bS.GetAttribute) ~= "function" then
							return nil
						end
						local ok, bU = _pc(bS.GetAttribute, bS, bT)
						if ok then
							return bU
						end
						return nil
					end
					local function bS(bT, bU)
						if not bT or type(bT.HasTag) ~= "function" then
							return _F
						end
						local ok, bV = _pc(bT.HasTag, bT, bU)
						return ok and bV == _T
					end
					local bT = {
						resolveGlobal = bo,
						clonerefSafe = bq,
						getServiceSafe = br,
						nowClock = bG,
						notify = bH,
						safeCall = bI,
						getFlag = bJ,
						canRegisterFlag = bK,
						setControlValueSafe = bL,
						trackConn = bM,
						clearConn = bN,
						safeFindChild = bO,
						safeFindClass = bP,
						safeGetAttribute = bR,
						safeHasTag = bS,
						errorLog = bl,
					}
					bh.Core = bT
					bh.Exec = {}
					bh.Maid = {}
					bh.Sched = {}
					bh.Files = {}
					bh.Util = {}
					bh.Diagnostics = {}
					bh.Parry = {}
					bh.HitboxBuilder = {}
					bh.Nen = {}
					bh.Movement = {}
					bh.UI = {}
					do
						local bU = bh.Exec
						local bV = bh.Maid
						local bW = bh.Sched
						local bX = bh.Files
						local bY = bh.Util
						local bZ = bh.Diagnostics
						local b0 = {
							"hookmetamethod",
							"hookfunction",
							"replaceclosure",
							"restorefunction",
							"getnamecallmethod",
							"newcclosure",
							"clonefunction",
							"checkcaller",
							"islclosure",
							"iscclosure",
							"getrawmetatable",
							"setrawmetatable",
							"setreadonly",
							"isreadonly",
							"make_writeable",
							"getgc",
							"filtergc",
							"getconnections",
							"firesignal",
							"getloadedmodules",
							"getcallingscript",
							"cloneref",
							"gethui",
							"isfile",
							"readfile",
							"writefile",
							"delfile",
							"isfolder",
							"makefolder",
							"listfiles",
							"getcustomasset",
							"setclipboard",
							"toclipboard",
							"setfpscap",
							"request",
							"http_request",
							"fireproximityprompt",
							"fireclickdetector",
							"firetouchinterest",
							"isnetworkowner",
							"queue_on_teleport",
							"queueonteleport",
							"identifyexecutor",
							"getexecutorname",
							"Drawing",
							"syn",
						}
						bU.Caps = {}
						for _, b1 in _ip(b0) do
							bU.Caps[b1] = bo(b1)
						end
						function bU.get(b1)
							local b2 = bU.Caps[b1]
							if b2 ~= nil then
								return b2
							end
							local b3 = bo(b1)
							if b3 ~= nil then
								bU.Caps[b1] = b3
							end
							return b3
						end
						function bU.has(b1)
							local v = bU.get(b1)
							return type(v) == "function" or type(v) == "table"
						end
						function bU.getExecutorName()
							local fn = bU.get("identifyexecutor") or bU.get("getexecutorname")
							if type(fn) == "function" then
								local ok, b1, b2 = _pc(fn)
								if ok and b1 then
									return _ts(b1), _ts(b2 or "")
								end
							end
							return "Unknown", ""
						end
						function bU.getUiParent()
							local b1 = bU.get("gethui")
							if type(b1) == "function" then
								local ok, b2 = _pc(b1)
								if ok and b2 ~= nil then
									return b2
								end
							end
							if bD then
								return bD
							end
							if bF then
								return bP(bF, "PlayerGui") or bO(bF, "PlayerGui", _F)
							end
							return nil
						end
						function bU.setClipboard(b1)
							local fn = bU.get("setclipboard") or bU.get("toclipboard")
							if type(fn) == "function" then
								local ok = _pc(fn, _ts(b1 or ""))
								return ok
							end
							return _F
						end
						function bU.getRequestFn()
							local b1 = bU.get("syn")
							if type(b1) == "table" and type(_rg(b1, "request")) == "function" then
								return _rg(b1, "request")
							end
							local b2 = bU.get("http_request") or bU.get("request")
							if type(b2) == "function" then
								return b2
							end
							return nil
						end
						function bU.safeFirePrompt(b1)
							local fn = bU.get("fireproximityprompt")
							if type(fn) == "function" and b1 then
								return _pc(fn, b1)
							end
							return _F
						end
						function bU.safeFireClick(cd)
							local fn = bU.get("fireclickdetector")
							if type(fn) == "function" and cd then
								return _pc(fn, cd)
							end
							return _F
						end
						function bU.safeIsNetworkOwner(b1)
							if not b1 then
								return _F
							end
							local fn = bU.get("isnetworkowner")
							if type(fn) == "function" then
								local ok, b2 = _pc(fn, b1)
								if ok then
									return b2 == _T
								end
							end
							return _F
						end
						local b1 = {}
						b1.__index = b1
						function b1.new()
							return _sm({ _tasks = {} }, b1)
						end
						function b1:Add(b2)
							if b2 == nil then
								return nil
							end
							_tin(self._tasks, b2)
							return b2
						end
						b1.GiveTask = b1.Add
						function b1:Connect(b2, b3)
							if not b2 or type(b2.Connect) ~= "function" or type(b3) ~= "function" then
								return nil
							end
							local ok, b4 = _pc(b2.Connect, b2, b3)
							if ok and b4 then
								self:Add(b4)
								return b4
							end
							return nil
						end
						function b1:DoCleaning()
							local b2 = self._tasks
							for b3 = #b2, 1, -1 do
								local b4 = b2[b3]
								b2[b3] = nil
								local t = type(b4)
								if t == "function" then
									_pc(b4)
								elseif _tf(b4) == "RBXScriptConnection" then
									_pc(function()
										b4:Disconnect()
									end)
								elseif _tf(b4) == "Instance" then
									_pc(function()
										b4:Destroy()
									end)
								elseif t == "table" then
									if type(b4.Disconnect) == "function" then
										_pc(b4.Disconnect, b4)
									elseif type(b4.Destroy) == "function" then
										_pc(b4.Destroy, b4)
									elseif type(b4.DoCleaning) == "function" then
										_pc(b4.DoCleaning, b4)
									end
								end
							end
						end
						b1.Destroy = b1.DoCleaning
						bV.Class = b1
						bV.new = b1.new
						bV.Root = b1.new()
						local b2 = {}
						local b3 = 0
						function bW.delay(b4, fn, b5)
							if type(fn) ~= "function" then
								return nil
							end
							b3 += 1
							local id = b3
							b2[id] = {
								id = id,
								dueAt = bG() + _mx(0, _tn(b4) or 0),
								interval = nil,
								fn = fn,
								tag = b5 or ("Timer_" .. _ts(id)),
								cancelled = _F,
							}
							return id
						end
						function bW.every(b4, fn, b5)
							if type(fn) ~= "function" then
								return nil
							end
							local b6 = _mx(0.03, _tn(b4) or 0.1)
							b3 += 1
							local id = b3
							b2[id] =
								{ id = id, dueAt = bG() + b6, interval = b6, fn = fn, tag = b5
									or ("Interval_" .. _ts(id)), cancelled = _F }
							return id
						end
						function bW.cancel(id)
							if id and b2[id] then
								b2[id].cancelled = _T
								b2[id] = nil
							end
						end
						function bW.clear()
							for id in _pr(b2) do
								b2[id] = nil
							end
						end
						function bW.step(b4)
							if S.Unloaded then
								return
							end
							local b5 = bG()
							local b6 = {}
							for id, b7 in _pr(b2) do
								if b7.cancelled then
									b2[id] = nil
								elseif b5 >= b7.dueAt then
									_tin(b6, b7)
								end
							end
							for _, b7 in _ip(b6) do
								if not b7.cancelled and not S.Unloaded then
									if b7.interval then
										b7.dueAt = b5 + b7.interval
									else
										b2[b7.id] = nil
									end
									bI(b7.tag, b7.fn)
								end
							end
						end
						local b4 = "KatalystHub"
						local b5 = "KatalystHub/BeyondNen"
						local b6 = "KatalystHub/BeyondNen/ParryBuilder"
						local b7 = "KatalystHub/BeyondNen/ParryBuilder/hitboxes"
						local b8 = "KatalystHub/BeyondNen/ParryBuilder/timings"
						bX.Paths = {
							BaseDir = b4,
							GameDir = b5,
							BuilderDir = b6,
							HitboxDir = b7,
							TimingsDir = b8,
							ParryConfig = b5 .. "/parry.json",
							ParryMoves = b5 .. "/parry_moves.json",
							AutoMissions = b5 .. "/auto_missions.json",
							MineHop = b5 .. "/mine_hop.json",
							ApConfig = b6 .. "/ap_config.json",
							SilentFlag = b6 .. "/silent.dat",
							AnimLog = b6 .. "/anim_log.json",
						}
						function bX.ensureFolders()
							local b9 = bU.get("isfolder")
							local b_ = bU.get("makefolder")
							if type(b_) ~= "function" then
								return _F
							end
							for _, ca in _ip({ b4, b5, b6, b7, b8 }) do
								local cb = _F
								if type(b9) == "function" then
									local ok, cc = _pc(b9, ca)
									cb = ok and cc == _T
								end
								if not cb then
									_pc(b_, ca)
								end
							end
							return _T
						end
						function bX.readText(b9)
							local b_ = bU.get("isfile")
							local ca = bU.get("readfile")
							if type(ca) ~= "function" then
								return nil
							end
							if type(b_) == "function" then
								local cb, cc = _pc(b_, b9)
								if not cb or not cc then
									return nil
								end
							end
							local ok, cb = _pc(ca, b9)
							if ok and type(cb) == "string" then
								return cb
							end
							return nil
						end
						function bX.writeText(b9, b_)
							local ca = bU.get("writefile")
							if type(ca) ~= "function" then
								return _F
							end
							bX.ensureFolders()
							local ok = _pc(ca, b9, _ts(b_ or ""))
							return ok
						end
						function bX.readJson(b9)
							local b_ = bX.readText(b9)
							if not b_ or b_ == "" or not by then
								return nil
							end
							local ok, ca = _pc(by.JSONDecode, by, b_)
							if ok and type(ca) == "table" then
								return ca
							end
							return nil
						end
						function bX.writeJson(b9, b_)
							if type(b_) ~= "table" or not by then
								return _F
							end
							local ca, cb = _pc(by.JSONEncode, by, b_)
							if not ca or type(cb) ~= "string" then
								return _F
							end
							return bX.writeText(b9, cb)
						end
						function bX.isSilentEnabled()
							local b9 = bX.readText(bX.Paths.SilentFlag)
							return b9 == "1" or b9 == "true"
						end
						function bY.trim(s)
							return _ts(s or ""):match("^%s*(.-)%s*$")
						end
						function bY.splitCsv(b9)
							local b_ = {}
							local ca = {}
							for cb in _ts(b9 or ""):gmatch("[^,]+") do
								local cc = bY.trim(cb):lower()
								if cc ~= "" and not ca[cc] then
									ca[cc] = _T
									_tin(b_, cc)
								end
							end
							return b_
						end
						function bY.formatDuration(b9)
							local b_ = _mx(0, _mf(_tn(b9) or 0))
							if b_ >= 3600 then
								return _sf("%dh %02dm", _mf(b_ / 3600), _mf((b_ % 3600) / 60))
							end
							if b_ >= 60 then
								return _sf("%dm %02ds", _mf(b_ / 60), b_ % 60)
							end
							return _ts(b_) .. "s"
						end
						function bY.getPlayer()
							if type(a6.getLocalPlayer) == "function" then
								local ok, lp = _pc(a6.getLocalPlayer)
								if ok and lp then
									return lp
								end
							end
							return bF or (bs and bs.LocalPlayer) or nil
						end
						function bY.getChar(b9)
							local b_ = b9 or bY.getPlayer()
							if not b_ then
								return nil
							end
							if b_ == bY.getPlayer() and type(a6.getCharacter) == "function" then
								local ca, cb = _pc(a6.getCharacter)
								if ca and cb ~= nil then
									return cb
								end
							end
							local ok, ch = _pc(function()
								return b_.Character
							end)
							if ok then
								return ch
							end
							return nil
						end
						function bY.getRoot(b9)
							local b_ = b9 or bY.getChar()
							if not b_ then
								return nil
							end
							if _tf(b_) == "Instance" and b_:IsA("BasePart") then
								return b_
							end
							local ca = bO(b_, "HumanoidRootPart", _F)
							if ca then
								return ca
							end
							local cb, cc = _pc(function()
								return b_.PrimaryPart
							end)
							if cb and cc then
								return cc
							end
							return bO(b_, "Torso", _F) or bO(b_, "UpperTorso", _F)
						end
						function bY.getHumanoid(b9)
							local b_ = b9 or bY.getChar()
							if not b_ then
								return nil
							end
							return bP(b_, "Humanoid")
						end
						function bY.getAnimator(b9)
							local b_ = b9 or bY.getChar()
							if not b_ then
								return nil
							end
							local ca = bY.getHumanoid(b_)
							if ca then
								local cb = bP(ca, "Animator")
								if cb then
									return cb
								end
							end
							local ac = bP(b_, "AnimationController")
							if ac then
								return bP(ac, "Animator")
							end
							return nil
						end
						function bY.getBackpack(b9)
							local b_ = b9 or bY.getPlayer()
							if not b_ then
								return nil
							end
							return bP(b_, "Backpack") or bO(b_, "Backpack", _F)
						end
						function bY.getPlayerGui(b9)
							local b_ = b9 or bY.getPlayer()
							if not b_ then
								return nil
							end
							return bP(b_, "PlayerGui") or bO(b_, "PlayerGui", _F)
						end
						function bY.getCamera()
							if workspace then
								local ok, b9 = _pc(function()
									return workspace.CurrentCamera
								end)
								if ok and b9 then
									return b9
								end
							end
							return nil
						end
						function bY.getHealth(b9)
							if not b9 then
								return 0, 100
							end
							local b_ = _tn(bR(b9, "Health"))
							local ca = _tn(bR(b9, "BaseMaxHealth"))
							local cb = bY.getHumanoid(b9)
							local hp = b_
							if not hp and cb then
								local cc, v = _pc(function()
									return cb.Health
								end)
								if cc then
									hp = _tn(v)
								end
							end
							local cc = ca
							if not cc and cb then
								local ce, v = _pc(function()
									return cb.MaxHealth
								end)
								if ce then
									cc = _tn(v)
								end
							end
							return hp or 0, _mx(1, cc or 100)
						end
						function bY.isAlive(b9)
							if not b9 then
								return _F
							end
							local b_, ca = _pc(function()
								return b9.Parent
							end)
							if not b_ or not ca then
								return _F
							end
							if bR(b9, "non_hit_npc") == _T then
								return _F
							end
							if bS(b9, "Knocked") or bS(b9, "Crumpled") or bS(b9, "Ragdolled") then
								return _F
							end
							local hp = bY.getHealth(b9)
							return hp > 0
						end
						function bY.isPlayerChar(b9)
							if not b9 or not bs or type(bs.GetPlayerFromCharacter) ~= "function" then
								return _F
							end
							local ok, b_ = _pc(bs.GetPlayerFromCharacter, bs, b9)
							return ok and b_ ~= nil
						end
						function bY.getEntityLabel(b9)
							if not b9 then
								return ""
							end
							local b_ = bR(b9, "NpcName")
							if type(b_) == "string" and #b_ > 0 then
								return b_
							end
							local ca = bR(b9, "DisplayName")
							if type(ca) == "string" and #ca > 0 then
								return ca
							end
							local cb, nm = _pc(function()
								return b9.Name
							end)
							return cb and _ts(nm) or ""
						end
						function bY.getInstancePos(b9)
							if _tf(b9) == "Vector3" then
								return b9
							elseif _tf(b9) == "CFrame" then
								return b9.Position
							elseif _tf(b9) == "Instance" then
								if b9:IsA("Player") then
									local ch = bY.getChar(b9)
									local r = ch and bY.getRoot(ch)
									return r and r.Position or nil
								elseif b9:IsA("BasePart") then
									return b9.Position
								elseif b9:IsA("Model") then
									local r = bY.getRoot(b9)
									if r then
										return r.Position
									end
									local b_, ca = _pc(b9.GetPivot, b9)
									if b_ and _tf(ca) == "CFrame" then
										return ca.Position
									end
								end
							end
							return nil
						end
						function bY.getPartVelocity(b9)
							if not b9 or _tf(b9) ~= "Instance" or not b9:IsA("BasePart") then
								return _V3.zero
							end
							local ok, b_ = _pc(function()
								return b9.AssemblyLinearVelocity
							end)
							if ok and _tf(b_) == "Vector3" then
								return b_
							end
							return _V3.zero
						end
						function bY.getEquippedWeapon(b9)
							local ch = b9 or bY.getChar()
							if not ch then
								return nil
							end
							return bP(ch, "Tool")
						end
						function bY.getM1Cooldown(b9)
							local b_ = bY.getEquippedWeapon(b9)
							local ca = 0.42
							if b_ then
								local cb = _tn(bR(b_, "M1Cooldown"))
								if cb and cb > 0 then
									ca = cb
								else
									local cc = bO(b_, "Data", _F) or bO(b_, "Config", _F)
									local ce = cc and bO(cc, "M1Cooldown", _F)
									if ce and ce:IsA("ValueBase") then
										ca = _tn(ce.Value) or ca
									end
								end
							end
							return _mx(ca + 0.03, 0.2)
						end
						local b9 = {
							"idle",
							"walk",
							"walking",
							"running",
							"sprint",
							"jump",
							"climb",
							"swim",
							"equip",
							"emote",
							"taunt",
							"pose",
						}
						function bY.isNonHostileAnim(b_)
							local ca = _ts(b_ or ""):lower():gsub("[%d%s_]", "")
							if ca == "" then
								return _T
							end
							for _, cb in _ip(b9) do
								if #ca >= #cb and ca:sub(-#cb) == cb then
									return _T
								end
							end
							if ca == "run" or ca == "block" or ca == "blocking" or ca:sub(1, 5) == "parry" then
								return _T
							end
							return _F
						end
						function bY.resolveInstancePath(b_)
							if _tf(b_) == "Instance" then
								return b_
							end
							if type(b_) ~= "string" or b_ == "" then
								return nil
							end
							local ca = game
							for cb in b_:gmatch("[^%.]+") do
								if not ca then
									return nil
								end
								ca = bO(ca, cb, _F)
							end
							return ca
						end
						function bY.findNearestGuiButton(b_, ca)
							if not b_ or type(b_.GetDescendants) ~= "function" then
								return nil
							end
							local cb = _ts(ca or ""):lower()
							local ok, cc = _pc(b_.GetDescendants, b_)
							if not ok or type(cc) ~= "table" then
								return nil
							end
							for _, ce in _ip(cc) do
								if ce:IsA("GuiButton") then
									local cg = _F
									local ci, v = _pc(function()
										return ce.Visible
									end)
									cg = ci and v == _T
									if cg and ce.Name:lower():find(cb, 1, _T) then
										return ce
									end
								end
							end
							return nil
						end
						function bY.sendKeyTap(b_, ca)
							if not bz or not b_ then
								return _F
							end
							if type(bz.SendKeyEvent) ~= "function" then
								return _F
							end
							_pc(bz.SendKeyEvent, bz, _T, b_, _F, game)
							local cb = _tn(ca) or 0
							if cb > 0 then
								bW.delay(cb, function()
									if bz and type(bz.SendKeyEvent) == "function" then
										_pc(bz.SendKeyEvent, bz, _F, b_, _F, game)
									end
								end, "KeyRelease_" .. _ts(b_))
							else
								_pc(bz.SendKeyEvent, bz, _F, b_, _F, game)
							end
							return _T
						end
						function bY.sendMouseClick(b_)
							if not bz or type(bz.SendMouseButtonEvent) ~= "function" then
								return _F
							end
							local ca = _tn(b_) or 0
							_pc(bz.SendMouseButtonEvent, bz, 0, 0, ca, _T, game, 1)
							_pc(bz.SendMouseButtonEvent, bz, 0, 0, ca, _F, game, 1)
							return _T
						end
						local b_ = {}
						local ca = 60
						function bZ.recordFrame()
							local cb = bG()
							_tin(b_, cb)
							local cc = cb - 1.0
							while #b_ > 0 and b_[1] < cc do
								_trm(b_, 1)
							end
							if #b_ > 1 then
								ca = #b_
							end
						end
						function bZ.getFps()
							return ca
						end
						function bZ.getMemoryMb()
							if bC and type(bC.GetTotalMemoryUsageMb) == "function" then
								local ok, cb = _pc(bC.GetTotalMemoryUsageMb, bC)
								if ok and type(cb) == "number" then
									return cb
								end
							end
							return 0
						end
						function bZ.getPingMs()
							if bC then
								local ok, cb = _pc(function()
									local cc = bC.Network
									local ce = cc and cc.ServerStatsItem
									local dp = ce and ce["Data Ping"]
									return dp and dp:GetValue() or 0
								end)
								if ok and type(cb) == "number" then
									return _mf(cb + 0.5)
								end
							end
							return 0
						end
						function bZ.formatSummary()
							local cb, cc = bU.getExecutorName()
							return _sf(
								"Exec: %s %s | Mem: %.1f MB | Ping: %d ms | FPS: %d | Errors: %d",
								cb,
								cc,
								bZ.getMemoryMb(),
								bZ.getPingMs(),
								bZ.getFps(),
								#bl
							)
						end
					end
					do
						local bU = bh.Util
						local bV = bh.Sched
						local bW = {}
						local bX = {}
						local bY = {}
						local bZ = 150
						local b0 = {
							LastBossTelegraphAt = 0,
							LastCombatEventAt = 0,
							LastQueueState = "Idle",
							LastWizardPos = nil,
							LastWizardAt = 0,
							MissingNotified = {},
							ListenersWired = _F,
						}
						be.State = b0
						local function b1(b2)
							if not b0.MissingNotified[b2] then
								b0.MissingNotified[b2] = _T
								bH(
									"Remotes",
									"Remote unavailable in workspace/ReplicatedStorage: " .. _ts(b2),
									3,
									"Info"
								)
							end
						end
						function be.RecordRemoteCall(b2, b3, b4, b5)
							local b6 = {}
							if type(b5) == "table" then
								for b7 = 1, _mn(#b5, 5) do
									local v = b5[b7]
									if _tf(v) == "Instance" then
										_tin(b6, v.Name .. "<" .. v.ClassName .. ">")
									elseif _tf(v) == "Vector3" then
										_tin(b6, _sf("V3(%.1f,%.1f,%.1f)", v.X, v.Y, v.Z))
									elseif _tf(v) == "CFrame" then
										_tin(b6, _sf("CF(%.1f,%.1f,%.1f)", v.Position.X, v.Position.Y, v.Position.Z))
									else
										_tin(b6, _ts(v))
									end
								end
							end
							if #bY >= bZ then
								_trm(bY, 1)
							end
							_tin(
								bY,
								{
									at = bG(),
									kind = _ts(b2 or "RE"),
									name = _ts(b3 or "?"),
									method = _ts(b4 or "FireServer"),
									args = _tcc(b6, ", "),
								}
							)
						end
						function be.GetRemoteLog()
							return bY
						end
						function be.ClearRemoteLog()
							table.clear(bY)
						end
						function be.InvalidateCache()
							table.clear(bW)
							table.clear(bX)
						end
						function be.FindKnitService(b2)
							if type(b2) ~= "string" or #b2 == 0 then
								return nil
							end
							local b3 = bW[b2]
							if b3 and b3.Parent then
								return b3
							end
							if type(a6.findKnitService) == "function" then
								local ok, b4 = _pc(a6.findKnitService, b2)
								if ok and b4 then
									bW[b2] = b4
									return b4
								end
							end
							if not bt then
								return nil
							end
							local b4 = bO(bt, "Packages", _F)
							local b5 = b4 and bO(b4, "_Index", _F)
							if b5 and type(b5.GetChildren) == "function" then
								for _, b6 in _ip(b5:GetChildren()) do
									local b7 = bO(b6, "knit", _F)
									local b8 = b7 and bO(b7, "Services", _F)
									local b9 = b8 and bO(b8, b2, _F)
									if b9 then
										bW[b2] = b9
										return b9
									end
								end
							end
							local b6 = bO(bt, "Services", _F)
							local b7 = b6 and bO(b6, b2, _F)
							if b7 then
								bW[b2] = b7
								return b7
							end
							local b8 = bO(bt, b2, _T)
							if b8 then
								bW[b2] = b8
							end
							return b8
						end
						function be.FindServiceRemote(b2, b3, b4)
							if type(b2) ~= "string" or type(b4) ~= "string" or #b4 == 0 then
								return nil
							end
							local b5 = b2 .. "|" .. _ts(b3) .. "|" .. b4
							local b6 = bX[b5]
							if b6 and b6.Parent then
								return b6
							end
							if type(a6.findServiceRemote) == "function" then
								local ok, b7 = _pc(a6.findServiceRemote, b2, b3, b4)
								if ok and b7 then
									bX[b5] = b7
									return b7
								end
							end
							local b7 = be.FindKnitService(b2)
							if not b7 then
								return nil
							end
							local b8 = bO(b7, b3, _F)
							local b9 = b8 and bO(b8, b4, _F)
							if b9 and (b9:IsA("RemoteEvent") or b9:IsA("RemoteFunction")) then
								bX[b5] = b9
								return b9
							end
							return nil
						end
						function be.FindNamedRemote(b2)
							if type(b2) ~= "string" or #b2 == 0 then
								return nil
							end
							local b3 = "NAMED|" .. b2
							local b4 = bX[b3]
							if b4 and b4.Parent then
								return b4
							end
							if type(a6.findNamedRemote) == "function" then
								local ok, b5 = _pc(a6.findNamedRemote, b2)
								if ok and b5 then
									bX[b3] = b5
									return b5
								end
							end
							if not bt then
								return nil
							end
							for _, b5 in _ip({ "Remotes", "SecondaryRemotes", "Events" }) do
								local b6 = bO(bt, b5, _F)
								if b6 then
									local b7 = bO(b6, b2, _T)
									if b7 and (b7:IsA("RemoteEvent") or b7:IsA("RemoteFunction")) then
										bX[b3] = b7
										return b7
									end
								end
							end
							local b5 = bO(bt, b2, _T)
							if b5 and (b5:IsA("RemoteEvent") or b5:IsA("RemoteFunction")) then
								bX[b3] = b5
								return b5
							end
							return nil
						end
						function be.FireServiceEvent(b2, b3, ...)
							local b4 = be.FindServiceRemote(b2, "RE", b3)
							if b4 and b4:IsA("RemoteEvent") then
								local b5 = { ... }
								local ok = bI("KnitRE:" .. b2 .. "." .. b3, function()
									b4:FireServer(table.unpack(b5))
								end)
								if bf.State and bf.State.RemoteSpyEnabled then
									be.RecordRemoteCall("KnitRE", b2 .. "." .. b3, "FireServer", b5)
								end
								return ok
							end
							b1(b2 .. ".RE." .. b3)
							return _F
						end
						function be.InvokeServiceFunc(b2, b3, ...)
							local b4 = be.FindServiceRemote(b2, "RF", b3)
							if b4 and b4:IsA("RemoteFunction") then
								local b5 = { ... }
								local ok, b6 = bI("KnitRF:" .. b2 .. "." .. b3, function()
									return b4:InvokeServer(table.unpack(b5))
								end)
								if bf.State and bf.State.RemoteSpyEnabled then
									be.RecordRemoteCall("KnitRF", b2 .. "." .. b3, "InvokeServer", b5)
								end
								return ok, b6
							end
							b1(b2 .. ".RF." .. b3)
							return _F, nil
						end
						function be.FireNamedRemote(b2, ...)
							local b3 = be.FindNamedRemote(b2)
							if not b3 then
								b1(b2)
								return _F, nil
							end
							local b4 = { ... }
							if b3:IsA("RemoteEvent") then
								local ok = bI("RE:" .. b2, function()
									b3:FireServer(table.unpack(b4))
								end)
								if bf.State and bf.State.RemoteSpyEnabled then
									be.RecordRemoteCall("RE", b2, "FireServer", b4)
								end
								return ok, nil
							elseif b3:IsA("RemoteFunction") then
								local ok, b5 = bI("RF:" .. b2, function()
									return b3:InvokeServer(table.unpack(b4))
								end)
								if bf.State and bf.State.RemoteSpyEnabled then
									be.RecordRemoteCall("RF", b2, "InvokeServer", b4)
								end
								return ok, b5
							end
							return _F, nil
						end
						function be.SendAction(b2, b3)
							local b4 = bt and bO(bt, "SecondaryRemotes", _F)
							local b5 = b4 and bO(b4, "Action", _F)
							if not b5 then
								b5 = be.FindNamedRemote("Action")
							end
							if b5 and b5:IsA("RemoteEvent") then
								local ok = bI("Action:" .. _ts(b2), function()
									b5:FireServer(b2, b3)
								end)
								return ok
							end
							b1("SecondaryRemotes.Action")
							return _F
						end
						function be.SendArmWrestle(b2)
							return be.FireNamedRemote("RequestArmWrestle", b2 == _T)
						end
						function be.EnablePvpProtection()
							return be.FireServiceEvent("PvpProtectionService", "Enable")
						end
						function be.PlaceMeditationCarpet()
							return be.FireServiceEvent("MeditationService", "PlaceCarpet")
						end
						function be.StartMeditation()
							return be.FireNamedRemote("StartMeditation")
						end
						function be.ClickMeditationSphere(b2)
							return be.FireNamedRemote("meditationSphreClick", b2)
						end
						function be.UpgradeNenTier()
							local b2 = be.FireServiceEvent("NenMasteryService", "UpgradeTier")
							local b3 = be.FireServiceEvent("NenService", "UpgradeTier")
							return b2 or b3
						end
						function be.ClearNegativeNen()
							local b2 = be.FireServiceEvent("NenService", "ClearNegative")
							local b3 = be.FireNamedRemote("ClearNegativeNen")
							return b2 or b3
						end
						function be.UnlockSkills()
							return be.FireServiceEvent("SkillsService", "UnlockAll")
						end
						function be.TrackNenMaster()
							local b2 = be.FireServiceEvent("NenService", "track_master")
							if b2 then
								return _T, nil
							end
							return be.InvokeServiceFunc("NenService", "track_master")
						end
						function be.TalkToWizard(b2)
							return be.FireServiceEvent("NenService", "record_wizard_talk", b2)
						end
						function be.OpenAuraNode(b2)
							return be.FireServiceEvent("NenService", "open_aura_node", b2)
						end
						function be.IncrementStat(b2, b3)
							local b4 = _mx(1, _mf(_tn(b3) or 1))
							local b5 = be.FindNamedRemote("RequestIncrementStat")
							if b5 then
								return be.FireNamedRemote("RequestIncrementStat", b2, b4)
							end
							return be.FireServiceEvent("StatsService", "IncrementStat", b2, b4)
						end
						function be.RollTalent()
							return be.FireServiceEvent("TalentService", "Roll")
						end
						function be.Ascend()
							local ok = be.InvokeServiceFunc("AscensionService", "Ascend")
							if ok then
								return _T
							end
							return be.FireServiceEvent("AscensionService", "Ascend")
						end
						function be.ClaimMilestones()
							local b2 = be.FireServiceEvent("MilestonesService", "Claim")
							local b3 = be.InvokeServiceFunc("MilestonesService", "ClaimAll")
							return b2 or b3
						end
						function be.ClaimHunterStars()
							return be.FireServiceEvent("HunterStarService", "Claim")
						end
						function be.ClaimSocialRewards()
							local b2 = be.InvokeServiceFunc("SocialRewardsService", "ClaimGroup")
							local b3 = be.InvokeServiceFunc("SocialRewardsService", "ClaimInvite")
							return b2 or b3
						end
						function be.UseBoostToken()
							return be.FireServiceEvent("AccountBoostService", "UseBoost")
						end
						function be.SendChatMessage(b2, b3)
							local b4 = _ts(b2 or "")
							if b4 == "" then
								return _F
							end
							if bB then
								local b5 = bO(bB, "TextChannels", _F)
								local b6 = b5 and bO(b5, b3 or "RBXGeneral", _F)
								if b6 and type(b6.SendAsync) == "function" then
									local ok = _pc(b6.SendAsync, b6, b4)
									if ok then
										return _T
									end
								end
							end
							local b5 = bt and bO(bt, "DefaultChatSystemChatEvents", _F)
							local b6 = b5 and bO(b5, "SayMessageRequest", _F)
							if b6 and b6:IsA("RemoteEvent") then
								return bI("SayMessageRequest", b6.FireServer, b6, b4, "All")
							end
							b1("TextChatService/SayMessageRequest")
							return _F
						end
						local b2 = _sm({}, { __mode = "k" })
						local b3 = _sm({}, { __mode = "k" })
						local b4 = {}
						function be.IsModelUnparryable(b5)
							if not b5 then
								return _F
							end
							local b6 = b2[b5]
							if b6 and bG() < b6 then
								return _T
							end
							return bS(b5, "Unparryable") or bR(b5, "Unparryable") == _T
						end
						function be.GetBlockBreakCount(b5)
							return (b5 and b3[b5]) or 0
						end
						function be.PopDueTelegraphs()
							local b5 = bG()
							local b6 = {}
							for i = #b4, 1, -1 do
								local b7 = b4[i]
								if not b7.model or not b7.model.Parent or b5 > (b7.fireAt + 0.6) then
									_trm(b4, i)
								elseif b5 >= b7.fireAt then
									_tin(b6, b7)
									_trm(b4, i)
								end
							end
							return b6
						end
						local function b5(b6, b7, b8, b9)
							b0.LastCombatEventAt = bG()
							if b7 == "BossTelegraph" and _tf(b6) == "Instance" and type(b8) == "table" then
								b0.LastBossTelegraphAt = bG()
								local b_ = bG()
								local ca = 16
								local cb = 0
								for _, cc in _ip(b8) do
									cb += 1
									if cb > ca then
										break
									end
									if type(cc) == "table" and _tn(cc.HitAt) then
										local ce = _tn(cc.HitAt)
										local cg = _ts(cc.Anchor or "")
										local ci = b_ + _mx(0, ce) + (cg == "Target" and 0.06 or 0)
										_tin(
											b4,
											{
												model = b6,
												fireAt = ci,
												anchor = cg,
												originCF = _tf(b9) == "CFrame" and b9 or nil,
												unblockable = cc.Unblockable == _T or cc.Unparryable == _T,
											}
										)
									end
								end
								return
							end
							if _tf(b7) == "Instance" and type(b8) == "string" then
								if b8 == "Blocked" or b8 == "GuardBroken" then
									b3[b7] = (b3[b7] or 0) + 1
								elseif b8 == "ParryClash" then
									if bh.Parry and type(bh.Parry.OnParryClash) == "function" then
										_pc(bh.Parry.OnParryClash, b7, b6)
									end
								elseif b8 == "Unparryable" then
									local b_ = _tn(b9) or 3
									b2[b7] = bG() + _mc(b_, 0.2, 15)
								end
								return
							end
							if _tf(b6) == "Instance" and type(b7) == "string" and b7 == "Unparryable" then
								local b_ = _tn(b9) or _tn(b8) or 3
								b2[b6] = bG() + _mc(b_, 0.2, 15)
							end
						end
						local function b6(b7, b8, b9)
							if not b7 or not b7:IsA("RemoteEvent") then
								return
							end
							local b_, ca = _pc(function()
								return b7.OnClientEvent
							end)
							if b_ and ca and type(ca.Connect) == "function" then
								bM(
									b8,
									ca:Connect(function(...)
										if not S.Unloaded then
											bI(b8, b9, ...)
										end
									end)
								)
							end
						end
						function be.SetupClientListeners()
							if b0.ListenersWired then
								return
							end
							b0.ListenersWired = _T
							for _, b7 in _ip({ "Action", "CombatEvent", "BossTelegraph", "ParryEvent", "EffectEvent" }) do
								local b8 = be.FindNamedRemote(b7)
								if b8 then
									b6(b8, "BN_Client_" .. b7, b5)
								end
							end
							local b7 = be.FindServiceRemote("MissionQueueService", "RE", "QueueState")
							if b7 then
								b6(b7, "BN_QueueState", function(b8)
									b0.LastQueueState = _ts(b8 or "Idle")
								end)
							end
							local b8 = be.FindServiceRemote("NenService", "RE", "track_master")
							if b8 then
								b6(b8, "BN_TrackMaster", function(b9)
									if _tf(b9) == "Vector3" or _tf(b9) == "CFrame" then
										b0.LastWizardPos = bU.getInstancePos(b9)
										b0.LastWizardAt = bG()
									end
								end)
							end
							if bt then
								local b9, b_ = _pc(function()
									return bt.DescendantAdded
								end)
								if b9 and b_ and type(b_.Connect) == "function" then
									bM(
										"BN_RSDescAdded",
										b_:Connect(function(ca)
											if S.Unloaded or not ca then
												return
											end
											if ca:IsA("RemoteEvent") or ca:IsA("RemoteFunction") then
												be.InvalidateCache()
											end
										end)
									)
								end
							end
						end
						function be.ClearRuntimeState()
							table.clear(b4)
							table.clear(bY)
							be.InvalidateCache()
						end
					end
					do
						local bU = bh.Exec
						local bV = bh.Util
						local bW = {
							NamecallInstalled = _F,
							OrigNamecall = nil,
							AntiKickEnabled = _F,
							KicksBlocked = 0,
							RemoteSpyEnabled = _F,
							LastLocalM1At = 0,
							LastScanAt = -math.huge,
							FunctionHooks = {},
							DisabledConns = {},
							PatchedGCTables = {},
							ModuleCache = {},
							GCCache = {},
							Controllers = { MovementController = nil },
						}
						bf.State = bW
						function bf.SafeRequire(bX, bY)
							if not bX or _tf(bX) ~= "Instance" or not bX:IsA("ModuleScript") then
								return _F, nil
							end
							if bW.ModuleCache[bX] ~= nil then
								return _T, bW.ModuleCache[bX]
							end
							local bZ = bU.get("require") or (type(require) == "function" and require or nil)
							if type(bZ) ~= "function" then
								return _F, nil
							end
							local b0 = _F
							local b1 = _F
							local b2 = nil
							_tks(function()
								local ok, b3 = _pc(bZ, bX)
								b1 = ok
								b2 = b3
								b0 = _T
							end)
							local b3 = bG() + _mc(_tn(bY) or 2.0, 0.1, 5.0)
							local b4 = 120
							local b5 = 0
							while not b0 and bG() < b3 and b5 < b4 do
								b5 += 1
								_tkw(0.02)
							end
							if b0 and b1 then
								bW.ModuleCache[bX] = b2
								return _T, b2
							end
							return _F, nil
						end
						function bf.FindControllerModule(bX)
							if type(bX) ~= "string" or bX == "" then
								return nil
							end
							local bY = bW.Controllers[bX]
							if type(bY) == "table" then
								return bY
							end
							local lp = bV.getPlayer()
							local ps = lp and bP(lp, "PlayerScripts")
							if ps then
								local bZ = bO(ps, bX, _T)
								if bZ and bZ:IsA("ModuleScript") then
									local ok, b0 = bf.SafeRequire(bZ, 1.5)
									if ok and type(b0) == "table" then
										bW.Controllers[bX] = b0
										return b0
									end
								end
							end
							if bt then
								local bZ = bO(bt, bX, _T)
								if bZ and bZ:IsA("ModuleScript") then
									local ok, b0 = bf.SafeRequire(bZ, 1.5)
									if ok and type(b0) == "table" then
										bW.Controllers[bX] = b0
										return b0
									end
								end
							end
							local bZ = bU.get("getloadedmodules")
							if type(bZ) == "function" then
								local b0, b1 = _pc(bZ)
								if b0 and type(b1) == "table" then
									local b2 = 600
									for b3, b4 in _ip(b1) do
										if b3 > b2 then
											break
										end
										if _tf(b4) == "Instance" and b4:IsA("ModuleScript") and b4.Name == bX then
											local ok, b5 = bf.SafeRequire(b4, 1.5)
											if ok and type(b5) == "table" then
												bW.Controllers[bX] = b5
												return b5
											end
										end
									end
								end
							end
							return nil
						end
						function bf.FindGCTable(bX, bY, bZ)
							if type(bX) ~= "string" or type(bY) ~= "function" then
								return nil
							end
							local b0 = bW.GCCache[bX]
							if not b0 then
								b0 = { at = -99, t = nil }
								bW.GCCache[bX] = b0
							end
							if b0.t and not bZ then
								return b0.t
							end
							if not bZ and (bG() - b0.at) < 10 then
								return b0.t
							end
							b0.at = bG()
							local b1 = bU.get("getgc")
							if type(b1) ~= "function" then
								return b0.t
							end
							local b2, b3 = _pc(b1, _T)
							if not b2 or type(b3) ~= "table" then
								return b0.t
							end
							local b4 = 25000
							for b5, b6 in _ip(b3) do
								if b5 > b4 then
									break
								end
								if type(b6) == "table" then
									local b7, b8 = _pc(bY, b6)
									if b7 and b8 then
										b0.t = b6
										break
									end
								end
							end
							return b0.t
						end
						function bf.ScanRuntimeTables(bX)
							local bY = bG()
							if not bX and (bY - bW.LastScanAt) < 4.0 then
								return {
									movementFound = bW.Controllers.MovementController ~= nil,
									combatTables = #bW.PatchedGCTables,
								}
							end
							bW.LastScanAt = bY
							local bZ = bf.FindControllerModule("MovementController")
							local b0 = bf.FindGCTable("CombatState", function(b1)
								return _rg(b1, "DashOnCooldown") ~= nil or _rg(b1, "ParryCooldown") ~= nil
							end, bX)
							if b0 and type(b0) == "table" and not bW.PatchedGCTables[b0] then
								bW.PatchedGCTables[b0] = {
									DashOnCooldown = _rg(b0, "DashOnCooldown"),
									ParryCooldown = _rg(b0, "ParryCooldown"),
								}
							end
							return { movementFound = bZ ~= nil, combatTables = b0 and 1 or 0 }
						end
						function bf.RestoreGCTables()
							for bX, bY in _pr(bW.PatchedGCTables) do
								if type(bX) == "table" and type(bY) == "table" then
									for k, v in _pr(bY) do
										_pc(rawset, bX, k, v)
									end
								end
							end
							table.clear(bW.PatchedGCTables)
						end
						function bf.DisableSignalConnections(bX, bY)
							local bZ = bU.get("getconnections")
							if type(bZ) ~= "function" or not bX then
								return 0
							end
							local ok, b0 = _pc(bZ, bX)
							if not ok or type(b0) ~= "table" then
								return 0
							end
							local b1 = 0
							for _, b2 in _ip(b0) do
								if b2 and not bW.DisabledConns[b2] then
									local b3 = _F
									if type(b2.Disable) == "function" then
										local b4 = _pc(b2.Disable, b2)
										if b4 then
											b3 = _T
										end
									elseif type(b2.Disconnect) == "function" then
										local b4 = _pc(b2.Disconnect, b2)
										if b4 then
											b3 = _T
										end
									end
									if b3 then
										bW.DisabledConns[b2] = _ts(bY or "Signal")
										b1 += 1
									end
								end
							end
							return b1
						end
						function bf.DisableErrorConnections()
							local bX = 0
							if bE then
								local bY, bZ = _pc(function()
									return bE.Error
								end)
								if bY and bZ then
									bX += bf.DisableSignalConnections(bZ, "ScriptContext.Error")
								end
							end
							return bX
						end
						function bf.DisablePartTouchedConnections(bX)
							if not bX or _tf(bX) ~= "Instance" or not bX:IsA("BasePart") then
								return 0
							end
							local bY, bZ = _pc(function()
								return bX.Touched
							end)
							if not bY or not bZ then
								return 0
							end
							local b0 = bf.DisableSignalConnections(bZ, "Part.Touched:" .. bX.Name)
							local b1, b2 = _pc(bX.GetChildren, bX)
							if b1 and type(b2) == "table" then
								for _, b3 in _ip(b2) do
									if b3:IsA("TouchTransmitter") then
										_pc(function()
											b3.Parent = nil
										end)
									end
								end
							end
							return b0
						end
						function bf.RestoreAllConnections()
							for bX in _pr(bW.DisabledConns) do
								if bX and type(bX.Enable) == "function" then
									_pc(bX.Enable, bX)
								end
							end
							table.clear(bW.DisabledConns)
						end
						function bf.HookFunction(bX, bY, bZ)
							if type(bX) ~= "string" or type(bY) ~= "function" or type(bZ) ~= "function" then
								return _F, nil
							end
							if bW.FunctionHooks[bX] then
								return _T, bW.FunctionHooks[bX].orig
							end
							local b0 = bU.get("hookfunction") or bU.get("replaceclosure")
							local b1 = bU.get("newcclosure")
							if type(b0) ~= "function" then
								return _F, nil
							end
							local b2 = type(b1) == "function" and b1(bZ) or bZ
							local ok, b3 = _pc(b0, bY, b2)
							if ok and type(b3) == "function" then
								bW.FunctionHooks[bX] = { target = bY, orig = b3 }
								return _T, b3
							end
							return _F, nil
						end
						function bf.RestoreFunctionHook(bX)
							local bY = bW.FunctionHooks[bX]
							if not bY then
								return _F
							end
							local bZ = bU.get("restorefunction")
							local b0 = bU.get("hookfunction") or bU.get("replaceclosure")
							if type(bZ) == "function" then
								_pc(bZ, bY.target)
							elseif type(b0) == "function" and type(bY.orig) == "function" then
								_pc(b0, bY.target, bY.orig)
							end
							bW.FunctionHooks[bX] = nil
							return _T
						end
						function bf.RestoreAllFunctionHooks()
							local bX = {}
							for bY in _pr(bW.FunctionHooks) do
								_tin(bX, bY)
							end
							for _, bY in _ip(bX) do
								bf.RestoreFunctionHook(bY)
							end
						end
						function bf.InstallNamecallHook()
							if bW.NamecallInstalled then
								return _T
							end
							local bX = bU.get("hookmetamethod")
							local bY = bU.get("getnamecallmethod")
							local bZ = bU.get("checkcaller")
							local b0 = bU.get("newcclosure")
							local b1 = bU.get("getrawmetatable")
							local b2 = bU.get("setreadonly")
							if type(bY) ~= "function" then
								return _F
							end
							local b3 = nil
							local function b4(b5, ...)
								local b6 = type(bZ) == "function" and bZ() == _T
								if not b6 and not S.Unloaded then
									local b7 = _ts(bY() or "")
									local b8 = b7:lower()
									if (bW.AntiKickEnabled or bJ("AntiKick", _F)) and b5 == bF and b8 == "kick" then
										bW.KicksBlocked += 1
										bH(
											"Anti Kick",
											"Blocked client kick (#" .. _ts(bW.KicksBlocked) .. ")",
											3,
											"Warning"
										)
										return nil
									end
									if (b8 == "fireserver" or b8 == "invokeserver") and _tf(b5) == "Instance" then
										local b9 = b5.Name
										if bW.RemoteSpyEnabled or bJ("BNRemoteSpy", _F) then
											local b_ = { ... }
											be.RecordRemoteCall(b5:IsA("RemoteFunction") and "RF" or "RE", b9, b7, b_)
										end
										if b9 == "Action" or b9 == "Combat" or b9:find("M1", 1, _T) then
											local b_ = _sl(1, ...)
											if b_ == "M1" or b_ == "Swing" or b_ == "LightAttack" then
												bW.LastLocalM1At = bG()
											end
										end
									end
								end
								if type(b3) == "function" then
									return b3(b5, ...)
								end
								return nil
							end
							local b5 = type(b0) == "function" and b0(b4) or b4
							if type(bX) == "function" then
								local ok, b6 = _pc(bX, game, "__namecall", b5)
								if ok and type(b6) == "function" then
									b3 = b6
									bW.OrigNamecall = b6
									bW.NamecallInstalled = _T
									return _T
								end
							end
							if type(b1) == "function" and type(b2) == "function" then
								local b6, mt = _pc(b1, game)
								if b6 and type(mt) == "table" and type(mt.__namecall) == "function" then
									local b7 = _pc(b2, mt, _F)
									if b7 then
										b3 = mt.__namecall
										bW.OrigNamecall = b3
										mt.__namecall = b5
										_pc(b2, mt, _T)
										bW.NamecallInstalled = _T
										return _T
									end
								end
							end
							return _F
						end
						function bf.UninstallNamecallHook()
							if not bW.NamecallInstalled then
								return _F
							end
							local bX = bU.get("hookmetamethod")
							local bY = bU.get("getrawmetatable")
							local bZ = bU.get("setreadonly")
							if type(bW.OrigNamecall) == "function" then
								if type(bX) == "function" then
									_pc(bX, game, "__namecall", bW.OrigNamecall)
								elseif type(bY) == "function" and type(bZ) == "function" then
									local b0, mt = _pc(bY, game)
									if b0 and type(mt) == "table" then
										_pc(bZ, mt, _F)
										mt.__namecall = bW.OrigNamecall
										_pc(bZ, mt, _T)
									end
								end
							end
							bW.NamecallInstalled = _F
							bW.OrigNamecall = nil
							return _T
						end
					end
					do
						local bU = bh.Exec
						local bV = bh.Util
						local bW = bh.Sched
						local bX = bh.Files
						local bY = bh.Parry
						local bZ = bh.HitboxBuilder
						local b0 = {
							MoveProfiles = {},
							LearnedMoves = {},
							AnimLog = {},
							TestParts = {},
							LastStatusText = "Idle",
							ParryAttempts = 0,
							DodgeAttempts = 0,
							PunishAttempts = 0,
							ClashCount = 0,
							DashCounter = 0,
							DodgeAt = 0,
							WindowFocused = _T,
							ScheduledReactionId = nil,
							LastAnimLogAt = {},
						}
						bY.State = b0
						local b1 = {
							Slash = { lead = 0.04, reach = 14, breaks = _F, s = 1 },
							HeavySlash = { lead = 0.08, reach = 16, breaks = _T, s = 1 },
							Lunge = { lead = 0.06, reach = 18, breaks = _F, s = 1 },
							FrostFangSwipe = { lead = 0.05, reach = 22, breaks = _T, s = 1 },
							SwampSlam = { lead = 0.07, reach = 24, breaks = _T, s = 1 },
							RaiderCombo = { lead = 0.04, reach = 16, breaks = _F, s = 1 },
							FoxbearPounce = { lead = 0.05, reach = 20, breaks = _F, s = 1 },
						}
						function bY.GetMoveProfile(b2)
							local b3 = _ts(b2 or "Unknown")
							local b4 = b0.MoveProfiles[b3]
							if b4 then
								return b4
							end
							b4 =
								{ hits = {}, reach = 0, breaks = _F, through = _F, tries = 0, parries = 0, feints = 0, seen = 0, v = 0 }
							b0.MoveProfiles[b3] = b4
							return b4
						end
						function bY.LoadMovesFromDisk()
							local b2 = bX.readJson(bX.Paths.ParryMoves)
							if type(b2) ~= "table" then
								b2 = {}
							end
							local b3 = _F
							for k, b4 in _pr(b1) do
								local b5 = b2[k]
								if type(b5) ~= "table" or (_tn(b5.s) or 0) < (_tn(b4.s) or 1) then
									b2[k] = { lead = b4.lead, reach = b4.reach, breaks = b4.breaks, s = b4.s }
									b3 = _T
								end
							end
							b0.LearnedMoves = b2
							if b3 then
								bX.writeJson(bX.Paths.ParryMoves, b2)
							end
							return b2
						end
						function bY.SaveMovesToDisk()
							bX.writeJson(
								bX.Paths.ParryConfig,
								{
									range = bJ("ParryRange", 18),
									leadMs = bJ("ParryLead", 45),
									dodge = bJ("ParryDodge", _T),
									rollDir = bJ("ParryRollDir", "Away"),
									checkFacing = bJ("ParryCheckFacing", _T),
									checkReach = bJ("ParryCheckReach", _T),
								}
							)
							return bX.writeJson(bX.Paths.ParryMoves, b0.LearnedMoves)
						end
						function bY.ClearProfiles()
							table.clear(b0.MoveProfiles)
							b0.ParryAttempts = 0
							b0.DodgeAttempts = 0
							b0.PunishAttempts = 0
							b0.ClashCount = 0
							b0.LastStatusText = "Cleared"
						end
						function bY.OnParryClash(b2, b3)
							b0.ClashCount += 1
							if b2 then
								local b4 = bY.GetMoveProfile(bV.getEntityLabel(b2))
								b4.parries += 1
							end
						end
						function bY.ShouldPause(b2)
							if S.Unloaded or (a7 and a7.Unloaded) then
								return _T, "unloaded"
							end
							if bJ("ParryPauseAltTab", _T) and not b0.WindowFocused then
								return _T, "alt-tabbed"
							end
							if bJ("ParryPauseChat", _T) and bw and type(bw.GetFocusedTextBox) == "function" then
								local b3, b4 = _pc(bw.GetFocusedTextBox, bw)
								if b3 and b4 ~= nil then
									return _T, "chatting"
								end
							end
							if bJ("ParryPauseUnequipped", _T) and not bV.getEquippedWeapon(b2) then
								return _T, "no weapon"
							end
							if bJ("ParryPauseForM1", _T) then
								local cd = bV.getM1Cooldown(b2)
								if (bG() - bf.State.LastLocalM1At) < cd then
									return _T, "m1 cooldown"
								end
							end
							return _F, "ready"
						end
						function bY.ComputeRollDirection(b2, b3)
							local b4 = _ts(bJ("ParryRollDir", "Away"))
							if not b2 or not b3 then
								return _vn(0, 0, -1)
							end
							local b5 = b2.Position - b3.Position
							local b6 = _vn(b5.X, 0, b5.Z)
							if b6.Magnitude < 0.05 then
								b6 = -b2.CFrame.LookVector
							end
							local b7 = b6.Unit
							if b4 == "Toward" then
								return -b7
							elseif b4 == "Left" then
								return _vn(-b7.Z, 0, b7.X)
							elseif b4 == "Right" then
								return _vn(b7.Z, 0, -b7.X)
							end
							return b7
						end
						function bY.ExecuteDodge(b2, b3)
							local b4 = bV.getRoot(b2)
							local b5 = bV.getHumanoid(b2)
							if not b4 or not b5 then
								return _F
							end
							local b6 = bG()
							if (b6 - b0.DodgeAt) < 0.45 then
								return _F
							end
							b0.DodgeAt = b6
							b0.DodgeAttempts += 1
							local b7 = bY.ComputeRollDirection(b4, b3)
							local b8 = bf.FindControllerModule("MovementController")
							if b8 and type(b8.Dash) == "function" then
								local b9 = b8.DashOnCooldown == _T or bR(b2, "DashCooldown") == _T or bS(b2, "Dashing")
								if not b9 then
									b0.DashCounter += 1
									_pc(b5.Move, b5, b7, _F)
									_pc(b8.Dash, b8, { Id = 900000 + b0.DashCounter, InputClock = b6 })
									return _T
								end
							end
							bV.sendKeyTap(Enum.KeyCode.Q, 0.04)
							return _T
						end
						function bY.ExecuteParry(b2, b3, b4, b5)
							local b6 = bV.getChar()
							if not b6 then
								return _F
							end
							local b7 = bG()
							local b8 = _tn(a_.LastParryAt) or 0
							local b9 = (b7 - b8) < 0.22
							if b5 or (b9 and bJ("ParryDodge", _T)) then
								local b_ = bY.ExecuteDodge(b6, b3)
								if b_ then
									b0.LastStatusText = "Dodged (" .. _ts(b4) .. ")"
								end
								return b_
							end
							if b9 then
								return _F
							end
							a_.LastParryAt = b7
							b0.ParryAttempts += 1
							b0.LastStatusText = "Parry (" .. _ts(b4) .. ")"
							if b2 then
								local b_ = bY.GetMoveProfile(_ts(b4))
								b_.tries += 1
								b_.seen += 1
							end
							local b_ = _mc((_tn(bJ("ParryLead", 45)) or 45) / 1000, 0, 0.35)
							if b0.ScheduledReactionId then
								bW.cancel(b0.ScheduledReactionId)
								b0.ScheduledReactionId = nil
							end
							local function ca()
								b0.ScheduledReactionId = nil
								if not bJ("AutoParry", _F) or S.Unloaded then
									return
								end
								bV.sendKeyTap(Enum.KeyCode.F, 0.08)
								if bJ("ParryUseRemote", _F) then
									be.SendAction("Parry", _T)
								end
							end
							if b_ <= 0.008 then
								ca()
							else
								b0.ScheduledReactionId = bW.delay(b_, ca, "ParryLeadPress")
							end
							return _T
						end
						function bY.DetectThreatOnModel(b2, b3, b4, b5)
							if not b2 or b2 == b4 or not bV.isAlive(b2) then
								return nil
							end
							local b6 = bV.getRoot(b2)
							if not b6 then
								return nil
							end
							local b7 = (b6.Position - b3.Position).Magnitude
							if b7 > b5 then
								return nil
							end
							if bJ("ParryCheckFacing", _T) then
								local b8 = b3.Position - b6.Position
								if b8.Magnitude > 0.05 then
									local b9 = b6.CFrame.LookVector:Dot(b8.Unit)
									if b9 < -0.2 then
										return nil
									end
								end
							end
							local b8 = be.IsModelUnparryable(b2) or bS(b2, "Unblockable") or bR(b2, "Unblockable") == _T
							local b9 = bR(b2, "NpcActiveSkill")
								or bR(b2, "BossTelegraph")
								or bR(b2, "S_" .. "ParryWindow")
							if bS(b2, "Attacking") or bS(b2, "UsingSkill") or bS(b2, "CanParry") or b9 ~= nil then
								local b_ = _ts(b9 or bV.getEntityLabel(b2))
								return { model = b2, root = b6, dist = b7, reason = b_, unparryable = b8 }
							end
							local b_ = bV.getAnimator(b2)
							if b_ and type(b_.GetPlayingAnimationTracks) == "function" then
								local ca, cb = _pc(b_.GetPlayingAnimationTracks, b_)
								if ca and type(cb) == "table" then
									for _, cc in _ip(cb) do
										local ce = cc and cc.Animation
										local cg = ce and _ts(ce.Name or "") or ""
										local ci = ce and _ts(ce.AnimationId or "") or ""
										if cg ~= "" and not bV.isNonHostileAnim(cg) then
											if bJ("ParryLogAnims", _F) then
												local cj = bG()
												local ck = b0.LastAnimLogAt[cg] or 0
												if (cj - ck) > 2.0 then
													b0.LastAnimLogAt[cg] = cj
													_tin(
														b0.AnimLog,
														{
															at = cj,
															entity = bV.getEntityLabel(b2),
															name = cg,
															id = ci,
															dist = _mf(b7 * 10 + 0.5) / 10,
														}
													)
													if #b0.AnimLog > 120 then
														_trm(b0.AnimLog, 1)
													end
												end
											end
											local cj = b0.LearnedMoves[cg]
											local ck = (cj and _tn(cj.reach)) or b5
											if not bJ("ParryCheckReach", _T) or b7 <= ck then
												if bJ("ParryAutoLearn", _T) and not b0.LearnedMoves[cg] then
													b0.LearnedMoves[cg] = {
														lead = 0.04,
														reach = _mx(12, math.ceil(b7 + 3)),
														breaks = b8,
														s = 1,
													}
												end
												return {
													model = b2,
													root = b6,
													dist = b7,
													reason = cg,
													unparryable = b8 or (cj and cj.breaks == _T),
												}
											end
										end
									end
								end
							end
							return nil
						end
						function bY.Step(b2)
							if not bJ("AutoParry", _F) and not bJ("ParryPunish", _F) and not bJ("ParryFeint", _F) then
								return
							end
							local b3 = bV.getChar()
							local b4 = bV.getRoot(b3)
							local b5 = bV.getHumanoid(b3)
							if not b3 or not b4 or not b5 then
								return
							end
							local b6, hp = _pc(function()
								return b5.Health
							end)
							if not b6 or (_tn(hp) or 0) <= 0 then
								return
							end
							local b7 = be.PopDueTelegraphs()
							if bJ("AutoParry", _F) and #b7 > 0 then
								for _, b8 in _ip(b7) do
									local b9 = bV.getRoot(b8.model)
									local b_ = _tn(bJ("ParryRange", 18)) or 18
									if b9 and (b9.Position - b4.Position).Magnitude <= (b_ + 8) then
										local ca = b8.unblockable and bJ("ParryAvoidBreak", _T)
										bY.ExecuteParry(b8.model, b9, "BossTelegraph", ca)
										return
									end
								end
							end
							local b8, b9 = bY.ShouldPause(b3)
							if b8 then
								b0.LastStatusText = "Paused (" .. b9 .. ")"
								return
							end
							local b_ = _tn(bJ("ParryRange", 18)) or 18
							local ca = (workspace and bO(workspace, "Humanoids", _F)) or workspace
							if not ca or type(ca.GetChildren) ~= "function" then
								return
							end
							local cb = nil
							local cc = nil
							local ce = nil
							for _, cg in _ip(ca:GetChildren()) do
								if cg ~= b3 and cg:IsA("Model") then
									if bJ("AutoParry", _F) then
										local ci = bY.DetectThreatOnModel(cg, b4, b3, b_)
										if ci and (not cb or ci.dist < cb.dist) then
											cb = ci
										end
									end
									if bJ("ParryPunish", _F) and (bS(cg, "BlockBroken") or bS(cg, "PostureBroken")) then
										local r = bV.getRoot(cg)
										if r and (r.Position - b4.Position).Magnitude <= b_ then
											cc = cg
										end
									end
									if bJ("ParryFeint", _F) and (bS(cg, "Blocking") or bS(cg, "Parrying")) then
										local r = bV.getRoot(cg)
										if r and (r.Position - b4.Position).Magnitude <= 14 then
											ce = cg
										end
									end
								end
							end
							if cb then
								local cg = cb.unparryable and bJ("ParryAvoidBreak", _T)
								bY.ExecuteParry(cb.model, cb.root, cb.reason, cg)
								return
							end
							if ce and (bG() - bf.State.LastLocalM1At) < 0.28 then
								bV.sendMouseClick(1)
								b0.LastStatusText = "Feint"
								return
							end
							if cc and (bG() - (a_._LastPunishAt or 0)) >= 0.2 then
								a_._LastPunishAt = bG()
								b0.PunishAttempts += 1
								bV.sendMouseClick(0)
								b0.LastStatusText = "Punish"
							end
						end
						function bZ.CreateTestHitbox(b2, b3, b4)
							local b5 = bV.getRoot()
							if not b5 or not workspace then
								return nil
							end
							local b6 = _tf(b2) == "Vector3" and b2 or _vn(6, 6, 6)
							local b7 = _tf(b3) == "Vector3" and b3 or _vn(0, 0, -3.5)
							local b8 = _mc(_tn(b4) or 3, 0.25, 15)
							local b9 = _iw("Part")
							b9.Name = "ZeroParryView"
							b9.Anchored = _T
							b9.CanCollide = _F
							b9.CanTouch = _F
							b9.CanQuery = _F
							b9.Size = b6
							b9.CFrame = b5.CFrame * _cf(b7)
							b9.Color = _cr(255, 70, 70)
							b9.Material = Enum.Material.ForceField
							b9.Transparency = 0.45
							b9.Parent = workspace
							local b_ = { part = b9, expiresAt = bG() + b8 }
							_tin(b0.TestParts, b_)
							return b9
						end
						function bZ.CleanupExpired(b2)
							local t = b2 or bG()
							for b3 = #b0.TestParts, 1, -1 do
								local b4 = b0.TestParts[b3]
								if not b4.part or not b4.part.Parent or t >= b4.expiresAt then
									if b4.part and b4.part.Parent then
										_pc(function()
											b4.part:Destroy()
										end)
									end
									_trm(b0.TestParts, b3)
								end
							end
						end
						function bZ.ClearAll()
							for _, b2 in _ip(b0.TestParts) do
								if b2.part and b2.part.Parent then
									_pc(function()
										b2.part:Destroy()
									end)
								end
							end
							table.clear(b0.TestParts)
						end
						function bZ.ExportToClipboard()
							if not by then
								return _F, 0
							end
							local b2 = 0
							for _ in _pr(b0.LearnedMoves) do
								b2 += 1
							end
							if b2 == 0 then
								bH("Hitbox Builder", "No hitboxes or moves to export", 3, "Info")
								return _F, 0
							end
							local b3, b4 = _pc(by.JSONEncode, by, b0.LearnedMoves)
							if not b3 then
								return _F, 0
							end
							local b5 = bU.setClipboard(b4)
							bH(
								"Hitbox Builder",
								b5 and ("Copied " .. _ts(b2) .. " move profiles to clipboard")
									or ("Encoded " .. _ts(b2) .. " move profiles"),
								3,
								"Success"
							)
							return b5, b2
						end
						if bw then
							local b2, b3 = _pc(function()
								return bw.WindowFocused
							end)
							if b2 and b3 and type(b3.Connect) == "function" then
								bM(
									"BN_WindowFocused",
									b3:Connect(function()
										b0.WindowFocused = _T
									end)
								)
							end
							local b4, b5 = _pc(function()
								return bw.WindowFocusReleased
							end)
							if b4 and b5 and type(b5.Connect) == "function" then
								bM(
									"BN_WindowBlur",
									b5:Connect(function()
										b0.WindowFocused = _F
									end)
								)
							end
						end
						bY.LoadMovesFromDisk()
					end
					do
						local bU = bh.Exec
						local bV = bh.Util
						local bW = bh.Sched
						local bX = bh.Nen
						local bY = bh.Movement
						local bZ = {
							LastMeditateAt = 0,
							LastTierAt = 0,
							LastStatAt = 0,
							LastWizardScanAt = 0,
							LastLoadingCheckAt = 0,
							WizardTalked = _F,
							Snapshot = {
								Affinity = "Unknown",
								Ability = "None",
								Nen = 0,
								MaxNen = 100,
								Mastery = 0,
								StatPoints = 0,
								WizardFound = _F,
							},
							ActiveQuestCache = {},
						}
						bX.State = bZ
						function bX.GetValue(b0, b1)
							local lp = bV.getPlayer()
							if not lp then
								return nil
							end
							local b2 = bR(lp, b0)
							if b2 ~= nil then
								return b2
							end
							local b3 = bV.getChar(lp)
							if b3 then
								local b4 = bR(b3, b0)
								if b4 ~= nil then
									return b4
								end
							end
							for _, b4 in _ip(b1 or { "Nen", "Stats", "Data", "leaderstats" }) do
								local b5 = bO(lp, b4, _F) or (b3 and bO(b3, b4, _F))
								if b5 then
									local b6 = bR(b5, b0)
									if b6 ~= nil then
										return b6
									end
									local b7 = bO(b5, b0, _F)
									if b7 and b7:IsA("ValueBase") then
										local b8, v = _pc(function()
											return b7.Value
										end)
										if b8 and v ~= nil then
											return v
										end
									end
								end
							end
							return nil
						end
						function bX.ReadSnapshot()
							local b0 = bZ.Snapshot
							b0.Affinity = _ts(bX.GetValue("NenAffinity") or "Unknown")
							b0.Ability = _ts(bX.GetValue("NenAbility") or "None")
							b0.Nen = _tn(bX.GetValue("NenStat") or bX.GetValue("Nen")) or 0
							b0.MaxNen = _mx(1, _tn(bX.GetValue("MaxNen")) or 100)
							b0.Mastery = _tn(bX.GetValue("NenMastery") or bX.GetValue("Mastery")) or 0
							b0.StatPoints = _tn(
								bX.GetValue("StatPoints") or bX.GetValue("Points") or bX.GetValue("AvailablePoints")
							) or 0
							b0.WizardFound = bX.FindWizard() ~= nil
							return b0
						end
						function bX.FormatSummary()
							local b0 = bX.ReadSnapshot()
							local b1 = _mf((b0.Nen / b0.MaxNen) * 100)
							return _sf(
								"Affinity: %s | Ability: %s | Nen: %.0f/%d (%d%%) | Pts: %d | Wizard: %s",
								b0.Affinity,
								b0.Ability,
								b0.Nen,
								b0.MaxNen,
								b1,
								b0.StatPoints,
								b0.WizardFound and "Up" or "Down"
							)
						end
						function bX.GetActiveQuestProgress(b0)
							local lp = bV.getPlayer()
							if not lp or type(b0) ~= "string" or b0 == "" then
								return nil
							end
							local b1 = bO(lp, "ActiveQuests", _F)
							local b2 = b1 and bO(b1, b0, _F)
							if not b2 then
								return nil
							end
							return { stage = _tn(bR(b2, "stage")) or 1, progress = _tn(bR(b2, "progress")) or 0 }
						end
						function bX.IsQuestCompleted(b0)
							local lp = bV.getPlayer()
							if not lp or type(b0) ~= "string" or b0 == "" then
								return _F
							end
							local b1 = bO(lp, "CompletedQuests", _F)
							if not b1 then
								return _F
							end
							return bR(b1, b0) ~= nil
						end
						function bX.FindWizard()
							if not workspace then
								return nil
							end
							local b0 = bO(workspace, "World", _F)
							local b1 = b0 and bO(b0, "Nen", _F)
							return b1 and bO(b1, "current_wizard", _F) or nil
						end
						function bX.TrackMasterAndNotify()
							be.State.LastWizardPos = nil
							be.TrackNenMaster()
							local b0 = bX.FindWizard()
							if b0 then
								local b1 = bV.getInstancePos(b0)
								if b1 then
									be.State.LastWizardPos = b1
									bH(
										"Nen Master",
										_sf("Nen Master located at (%.0f, %.0f, %.0f)", b1.X, b1.Y, b1.Z),
										4,
										"Success"
									)
									return b1
								end
							end
							local b1 = bG()
							local b2 = 0
							local b3 = 24
							local b4 = nil
							b4 = bW.every(0.25, function()
								b2 += 1
								local b5 = be.State.LastWizardPos
								if b5 then
									bW.cancel(b4)
									bH(
										"Nen Master",
										_sf("Nen Master tracked at (%.0f, %.0f, %.0f)", b5.X, b5.Y, b5.Z),
										4,
										"Success"
									)
									return
								end
								if b2 >= b3 or (bG() - b1) >= 6.0 then
									bW.cancel(b4)
									bH("Nen Master", "The Nen Master isn't up right now", 3, "Info")
								end
							end, "NenMasterTrackWait")
							return nil
						end
						function bX.TeleportAndTalkWizard(b0)
							local b1 = bX.FindWizard()
							if not b1 then
								bH("Nen Master", "The Nen Master isn't up right now", 3, "Info")
								return _F
							end
							local b2 = bV.getRoot()
							local b3, b4 = _pc(b1.GetPivot, b1)
							if not b2 or not b3 or _tf(b4) ~= "CFrame" then
								return _F
							end
							local b5 = b4 * _cf(0, 2, -4)
							if type(a6.moveRootSmooth) == "function" then
								_pc(a6.moveRootSmooth, b5)
							else
								_pc(function()
									b2.CFrame = b5
								end)
							end
							local b6 = b1:IsA("ProximityPrompt") and b1 or bQ(b1, "ProximityPrompt", _T)
							if b6 then
								bU.safeFirePrompt(b6)
							end
							be.TalkToWizard(b1)
							bZ.WizardTalked = _T
							if b0 then
								bW.delay(0.35, function()
									be.OpenAuraNode(b1)
								end, "NenOpenAuraNode")
							end
							bH(
								"Node Master",
								b0 and "Talked & requested Aura Node" or "Talked to the Node Master",
								3,
								"Success"
							)
							return _T
						end
						function bX.HasNearbyThreat(b0)
							local b1 = bV.getRoot()
							local b2 = bV.getChar()
							if not b1 or not b2 then
								return _F
							end
							local b3 = _tn(b0) or 45
							if bs and type(bs.GetPlayers) == "function" then
								local lp = bV.getPlayer()
								for _, b4 in _ip(bs:GetPlayers()) do
									if b4 ~= lp then
										local b5 = bV.getChar(b4)
										local b6 = b5 and bV.getRoot(b5)
										if b6 and (b6.Position - b1.Position).Magnitude <= b3 then
											return _T
										end
									end
								end
							end
							return _F
						end
						function bX.Step(b0)
							local t = b0 or bG()
							local b1 = bV.getChar()
							local b2 = bV.getRoot(b1)
							if not b1 or not b2 then
								return
							end
							if bJ("AutoMeditate", _F) and (t - bZ.LastMeditateAt) >= 0.45 then
								bZ.LastMeditateAt = t
								local b3 = bJ("NenSafeMeditate", _T) and bX.HasNearbyThreat(45)
								if not b3 then
									local b4 = bX.ReadSnapshot()
									local b5 = _tn(bJ("MeditateTo", 1000)) or 1000
									if b4.Nen < b5 and workspace then
										local b6 = bO(workspace, "MeditationParts", _F)
										if b6 and type(b6.GetChildren) == "function" then
											for _, b7 in _ip(b6:GetChildren()) do
												if b7:IsA("BasePart") or b7:IsA("Model") then
													local b8 = bQ(b7, "ProximityPrompt", _T)
													if b8 then
														bU.safeFirePrompt(b8)
													end
													be.ClickMeditationSphere(b7)
												end
											end
										end
										local b7 = bV.getPlayerGui()
										local b8 = b7 and bV.findNearestGuiButton(b7, "meditat")
										if b8 then
											be.ClickMeditationSphere(b8.Name)
										end
									end
								end
							end
							if bJ("AutoStats", _F) and (t - bZ.LastStatAt) >= 0.65 then
								bZ.LastStatAt = t
								local b3 = _mc(_mf(_tn(bJ("StatBatchAmount", 1)) or 1), 1, 25)
								if b3 > 1 then
									local b4 = bX.ReadSnapshot()
									if b4.StatPoints >= b3 or b4.StatPoints == 0 then
										local b5 = _ts(bJ("StatPick", "NenStat"))
										be.IncrementStat(b5, b3)
									end
								end
							end
							if
								(bJ("AutoWizardTalk", _F) or bJ("AutoOpenAuraNode", _F))
								and (t - bZ.LastWizardScanAt) >= 4.0
							then
								bZ.LastWizardScanAt = t
								local b3 = bX.FindWizard()
								if b3 and not bZ.WizardTalked then
									bX.TeleportAndTalkWizard(bJ("AutoOpenAuraNode", _F))
								elseif not b3 then
									bZ.WizardTalked = _F
								end
							end
						end
						local b0 = "BN_NoSlow"
						function bY.StepNoSlow()
							if not bJ("BNNoSlow", _F) then
								return
							end
							local b1 = bV.getHumanoid()
							if not b1 then
								return
							end
							local b2, ws = _pc(function()
								return b1.WalkSpeed
							end)
							local b3 = bJ("WalkSpeedToggle", _F) and (_tn(bJ("WalkSpeed", 50)) or 50) or 16
							if b2 and type(ws) == "number" and ws < b3 then
								_pc(function()
									b1.WalkSpeed = b3
								end)
							end
							local b4, jp = _pc(function()
								return b1.JumpPower
							end)
							if b4 and type(jp) == "number" and jp < 50 then
								_pc(function()
									b1.JumpPower = 50
								end)
							end
						end
						function bY.StepAntiVoid()
							if not bJ("AntiVoidFloor", _F) or not workspace then
								return
							end
							local b1, b2 = _pc(function()
								return workspace.FallenPartsDestroyHeight
							end)
							if b1 and type(b2) == "number" and b2 > -100000000 then
								_pc(function()
									workspace.FallenPartsDestroyHeight = -1e9
								end)
							end
						end
						function bY.StepLoadingContinue(b1)
							if not bJ("AutoContinueLoading", _F) then
								return
							end
							local t = b1 or bG()
							if (t - bZ.LastLoadingCheckAt) < 1.25 then
								return
							end
							bZ.LastLoadingCheckAt = t
							local lp = bV.getPlayer()
							if not lp or bR(lp, "LoadingScreenContinued") then
								return
							end
							local b2 = bV.getPlayerGui(lp)
							local b3 = b2 and bO(b2, "LoadingScreen", _F)
							local b4 = b3 and bO(b3, "Frame", _F)
							if b4 and type(b4.GetDescendants) == "function" then
								local b5, b6 = _pc(b4.GetDescendants, b4)
								for _, b7 in _ip((b5 and type(b6) == "table" and b6) or {}) do
									if b7:IsA("TextLabel") or b7:IsA("TextButton") then
										local b8, b9 = _pc(function()
											return b7.Text
										end)
										if
											b8
											and type(b9) == "string"
											and b9:lower():find("click anywhere to continue", 1, _T)
										then
											bV.sendKeyTap(Enum.KeyCode.Return, 0.05)
											break
										end
									end
								end
							end
						end
						function bY.ClampVelocitySafe(b1)
							if not b1 or _tf(b1) ~= "Instance" or not b1:IsA("BasePart") then
								return
							end
							_pc(function()
								b1.AssemblyLinearVelocity = _V3.zero
								b1.AssemblyAngularVelocity = _V3.zero
							end)
						end
						bY.NoSlowTag = b0
					end
					do
						local bU = bh.Exec
						local bV = bh.Util
						local bW = bh.Parry
						local bX = bh.HitboxBuilder
						local bY = bh.Nen
						local bZ = bh.Movement
						local b0 = bh.Diagnostics
						local UI = bh.UI
						local b1 = a9.ParryTab or a6.ParryTab
						local b2 = a9.NenTab or a6.NenTab
						local b3 = a9.ServerTab or a6.ServerTab
						local b4 = {
							ParryCheckReach = _T,
							ParryPauseChat = _T,
							ParryPauseAltTab = _T,
							ParryPauseUnequipped = _T,
							ParryUseRemote = _F,
							ParryLogAnims = _F,
							ParryAutoLearn = _T,
							ParryTestHitboxSize = 6,
							BNHookNamecall = _F,
							BNRemoteSpy = _F,
							BNNoSlow = _F,
							AutoWizardTalk = _F,
							AutoOpenAuraNode = _F,
							NenSafeMeditate = _T,
							StatBatchAmount = 1,
							AntiKick = _F,
							AutoContinueLoading = _F,
							AntiVoidFloor = _F,
						}
						for b5, b6 in _pr(b4) do
							if a_[b5] == nil then
								a_[b5] = b6
							end
						end
						local b5 = {}
						local function b6(b7, b8, b9)
							if not b7 or type(b7.AddToggle) ~= "function" or not bK(b8) then
								return nil
							end
							return b7:AddToggle(b8, b9)
						end
						local function b7(b8, b9, b_)
							if not b8 or type(b8.AddSlider) ~= "function" or not bK(b9) then
								return nil
							end
							return b8:AddSlider(b9, b_)
						end
						if b1 and type(b1.AddGroupbox) == "function" then
							local b8 = b1:AddGroupbox("Parry Engine & Builder", "shield-alert")
							b5.Parry = b8:AddLabel("Parry: Idle | Parries: 0 | Clashes: 0")
							b6(b8, "ParryCheckReach", {
								Text = "Check Attack Reach",
								Description = "Only parries attacks whose learned reach reaches you",
								Default = a_.ParryCheckReach,
								Callback = function(b9)
									a_.ParryCheckReach = b9 == _T
								end,
							})
							b6(b8, "ParryPauseChat", {
								Text = "Pause While Chatting",
								Default = a_.ParryPauseChat,
								Callback = function(b9)
									a_.ParryPauseChat = b9 == _T
								end,
							})
							b6(b8, "ParryPauseAltTab", {
								Text = "Pause While Alt-Tabbed",
								Default = a_.ParryPauseAltTab,
								Callback = function(b9)
									a_.ParryPauseAltTab = b9 == _T
								end,
							})
							b6(b8, "ParryPauseUnequipped", {
								Text = "Pause Without Weapon",
								Default = a_.ParryPauseUnequipped,
								Callback = function(b9)
									a_.ParryPauseUnequipped = b9 == _T
								end,
							})
							b6(b8, "ParryUseRemote", {
								Text = "Send Remote Parry",
								Description = "Also fires the Action remote when parrying",
								Default = a_.ParryUseRemote,
								Callback = function(b9)
									a_.ParryUseRemote = b9 == _T
								end,
							})
							b6(b8, "ParryAutoLearn", {
								Text = "Auto-Learn Attack Moves",
								Default = a_.ParryAutoLearn,
								Callback = function(b9)
									a_.ParryAutoLearn = b9 == _T
								end,
							})
							b6(b8, "ParryLogAnims", {
								Text = "Log Nearby Animations",
								Default = a_.ParryLogAnims,
								Callback = function(b9)
									a_.ParryLogAnims = b9 == _T
								end,
							})
							b7(b8, "ParryTestHitboxSize", {
								Text = "Test Hitbox Size",
								Default = a_.ParryTestHitboxSize,
								Min = 2,
								Max = 24,
								Decimals = 0,
								Suffix = " st",
								Callback = function(b9)
									a_.ParryTestHitboxSize = _tn(b9) or 6
								end,
							})
							b8:AddButton({
								Text = "Spawn Test Hitbox (3s)",
								Callback = function()
									local s = _tn(bJ("ParryTestHitboxSize", 6)) or 6
									local b9 = bX.CreateTestHitbox(_vn(s, s, s), _vn(0, 0, -3.5), 3)
									bH(
										"Hitbox Builder",
										b9 and "Spawned 3s test hitbox" or "Character root not ready",
										2,
										b9 and "Success" or "Info"
									)
								end,
							})
							b8:AddButton({
								Text = "Save Learned Moves",
								Callback = function()
									local ok = bW.SaveMovesToDisk()
									bH(
										"Parry Engine",
										ok and "Saved parry_moves.json" or "VFS writefile unavailable",
										3,
										ok and "Success" or "Info"
									)
								end,
							})
							b8:AddButton({
								Text = "Export Hitboxes",
								Callback = function()
									bX.ExportToClipboard()
								end,
							})
							b8:AddButton({
								Text = "Clear Parry Profile",
								Callback = function()
									bW.ClearProfiles()
									bH("Parry Engine", "Cleared session parry telemetry", 2, "Info")
								end,
							})
							local b9 = b1:AddGroupbox("Combat Hooks & Diagnostics", "cpu")
							b5.Hooks = b9:AddLabel("Hooks: Standby | Mem: -- MB")
							b6(b9, "BNHookNamecall", {
								Text = "Install Namecall Hook",
								Description = "Tracks M1 timing, remote spy, and client kick protection",
								Default = a_.BNHookNamecall,
								Callback = function(b_)
									a_.BNHookNamecall = b_ == _T
									if b_ then
										local ok = bf.InstallNamecallHook()
										bH(
											"Hooks",
											ok and "Namecall hook active" or "Executor lacks hookmetamethod",
											3,
											ok and "Success" or "Info"
										)
									elseif not bJ("AntiKick", _F) and not bJ("BNRemoteSpy", _F) then
										bf.UninstallNamecallHook()
									end
								end,
							})
							b6(b9, "BNRemoteSpy", {
								Text = "Record Remote Log",
								Default = a_.BNRemoteSpy,
								Callback = function(b_)
									a_.BNRemoteSpy = b_ == _T
									bf.State.RemoteSpyEnabled = b_ == _T
									if b_ then
										bf.InstallNamecallHook()
									end
								end,
							})
							b6(b9, "BNNoSlow", {
								Text = "Anti Slowdown",
								Description = "Keeps WalkSpeed and JumpPower from dropping below baseline",
								Default = a_.BNNoSlow,
								Callback = function(b_)
									a_.BNNoSlow = b_ == _T
									if not b_ then
										local ca = bV.getHumanoid()
										if ca and not bJ("WalkSpeedToggle", _F) then
											_pc(function()
												ca.WalkSpeed = a_.OrigWalkSpeed or 16
											end)
										end
									end
								end,
							})
							b9:AddButton({
								Text = "Scan GC & Controllers",
								Callback = function()
									local b_ = bf.ScanRuntimeTables(_T)
									bH(
										"Runtime Scan",
										_sf(
											"MovementController=%s | CombatTables=%d",
											b_.movementFound and "Found" or "Missing",
											b_.combatTables
										),
										3,
										"Info"
									)
								end,
							})
							b9:AddButton({
								Text = "Disable Error Signals",
								Callback = function()
									local n = bf.DisableErrorConnections()
									bH(
										"Connections",
										"Disabled " .. _ts(n) .. " ScriptContext.Error connection(s)",
										3,
										"Info"
									)
								end,
							})
							b9:AddButton({
								Text = "Copy Remote Log",
								Callback = function()
									local b_ = be.GetRemoteLog()
									local ca = {}
									for _, e in _ip(b_) do
										_tin(ca, _sf("[%.2f] %s %s.%s(%s)", e.at, e.kind, e.name, e.method, e.args))
									end
									local ok = bU.setClipboard(_tcc(ca, "\n"))
									bH(
										"Remote Log",
										ok and ("Copied " .. _ts(#ca) .. " entries") or ("Logged entries: " .. _ts(#ca)),
										3,
										"Info"
									)
								end,
							})
						end
						if b2 and type(b2.AddGroupbox) == "function" then
							local b8 = b2:AddGroupbox("Nen Mastery & Wizard", "sparkles")
							b5.Nen = b8:AddLabel(bY.FormatSummary())
							b6(b8, "NenSafeMeditate", {
								Text = "Pause Meditate Near Players",
								Default = a_.NenSafeMeditate,
								Callback = function(b9)
									a_.NenSafeMeditate = b9 == _T
								end,
							})
							b6(b8, "AutoWizardTalk", {
								Text = "Auto Talk Node Master",
								Description = "Teleports and talks to the Nen/Node Master when spawned",
								Default = a_.AutoWizardTalk,
								Callback = function(b9)
									a_.AutoWizardTalk = b9 == _T
								end,
							})
							b6(b8, "AutoOpenAuraNode", {
								Text = "Auto Open Aura Node",
								Default = a_.AutoOpenAuraNode,
								Callback = function(b9)
									a_.AutoOpenAuraNode = b9 == _T
								end,
							})
							b7(b8, "StatBatchAmount", {
								Text = "Stat Batch Size",
								Default = a_.StatBatchAmount,
								Min = 1,
								Max = 25,
								Decimals = 0,
								Callback = function(b9)
									a_.StatBatchAmount = _mx(1, _mf(_tn(b9) or 1))
								end,
							})
							b8:AddButton({
								Text = "Track Nen Master",
								Callback = function()
									bY.TrackMasterAndNotify()
								end,
							})
							b8:AddButton({
								Text = "Teleport & Talk Wizard",
								Callback = function()
									bY.TeleportAndTalkWizard(_F)
								end,
							})
							b8:AddButton({
								Text = "Open Aura Node",
								Callback = function()
									bY.TeleportAndTalkWizard(_T)
								end,
							})
							b8:AddButton({
								Text = "Refresh Nen Snapshot",
								Callback = function()
									if b5.Nen and type(b5.Nen.SetText) == "function" then
										_pc(b5.Nen.SetText, b5.Nen, bY.FormatSummary())
									end
									bH("Nen Snapshot", bY.FormatSummary(), 3, "Info")
								end,
							})
						end
						if b3 and type(b3.AddGroupbox) == "function" then
							local b8 = b3:AddGroupbox("Client Protection", "shield")
							b6(b8, "AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks client-side LocalPlayer:Kick calls via __namecall",
								Default = a_.AntiKick,
								Callback = function(b9)
									a_.AntiKick = b9 == _T
									bf.State.AntiKickEnabled = b9 == _T
									if b9 then
										local ok = bf.InstallNamecallHook()
										if not ok then
											bH("Anti Kick", "Executor hookmetamethod unavailable", 3, "Info")
										end
									elseif not bJ("BNHookNamecall", _F) and not bJ("BNRemoteSpy", _F) then
										bf.UninstallNamecallHook()
									end
								end,
							})
							b6(b8, "AutoContinueLoading", {
								Text = "Auto Continue Loading Screen",
								Default = a_.AutoContinueLoading,
								Callback = function(b9)
									a_.AutoContinueLoading = b9 == _T
								end,
							})
							b6(b8, "AntiVoidFloor", {
								Text = "Anti Void Height",
								Description = "Lowers FallenPartsDestroyHeight to prevent void despawns",
								Default = a_.AntiVoidFloor,
								Callback = function(b9)
									a_.AntiVoidFloor = b9 == _T
									if b9 then
										bZ.StepAntiVoid()
									end
								end,
							})
						end
						function UI.UpdateStatusLabels()
							if b5.Parry and type(b5.Parry.SetText) == "function" then
								_pc(
									b5.Parry.SetText,
									b5.Parry,
									_sf(
										"Parry: %s | Parries: %d | Dodges: %d | Clashes: %d",
										bW.State.LastStatusText,
										bW.State.ParryAttempts,
										bW.State.DodgeAttempts,
										bW.State.ClashCount
									)
								)
							end
							if b5.Hooks and type(b5.Hooks.SetText) == "function" then
								_pc(
									b5.Hooks.SetText,
									b5.Hooks,
									_sf(
										"Namecall: %s | Kicks: %d | Mem: %.1f MB | %d FPS",
										bf.State.NamecallInstalled and "On" or "Off",
										bf.State.KicksBlocked,
										b0.getMemoryMb(),
										b0.getFps()
									)
								)
							end
							if b5.Nen and type(b5.Nen.SetText) == "function" then
								_pc(b5.Nen.SetText, b5.Nen, bY.FormatSummary())
							end
						end
						local function b8(b9)
							if S.Unloaded or not b9 then
								return
							end
							local b_ = bV.getHumanoid(b9)
							if b_ then
								local ca, cb = _pc(function()
									return b_.StateChanged
								end)
								if ca and cb and type(cb.Connect) == "function" then
									bM(
										"BN_HumStateChanged",
										cb:Connect(function(_, cc)
											if S.Unloaded then
												return
											end
											if cc == Enum.HumanoidStateType.Landed and bJ("BNNoSlow", _F) then
												bZ.StepNoSlow()
											end
										end)
									)
								end
							end
							local ca, cb = _pc(function()
								return b9.ChildAdded
							end)
							if ca and cb and type(cb.Connect) == "function" then
								bM(
									"BN_CharToolAdded",
									cb:Connect(function(cc)
										if S.Unloaded or not cc or not cc:IsA("Tool") then
											return
										end
										local ce, cg = _pc(function()
											return cc.Activated
										end)
										if ce and cg and type(cg.Connect) == "function" then
											bM(
												"BN_ToolActivated",
												cg:Connect(function()
													if not S.Unloaded then
														bf.State.LastLocalM1At = bG()
													end
												end)
											)
										end
									end)
								)
							end
							local cc = bV.getEquippedWeapon(b9)
							if cc then
								local ce, cg = _pc(function()
									return cc.Activated
								end)
								if ce and cg and type(cg.Connect) == "function" then
									bM(
										"BN_ToolActivated",
										cg:Connect(function()
											if not S.Unloaded then
												bf.State.LastLocalM1At = bG()
											end
										end)
									)
								end
							end
						end
						local lp = bV.getPlayer()
						if lp then
							local b9, b_ = _pc(function()
								return lp.Chatted
							end)
							if b9 and b_ and type(b_.Connect) == "function" then
								bM(
									"BN_LocalChatted",
									b_:Connect(function(ca)
										if S.Unloaded or type(ca) ~= "string" then
											return
										end
										local cb = bV.trim(ca):lower()
										if cb == "/parrystats" then
											bH(
												"Parry Stats",
												_sf(
													"Parries=%d Dodges=%d Punishes=%d Clashes=%d",
													bW.State.ParryAttempts,
													bW.State.DodgeAttempts,
													bW.State.PunishAttempts,
													bW.State.ClashCount
												),
												4,
												"Info"
											)
										elseif cb == "/nenstatus" then
											bH("Nen Status", bY.FormatSummary(), 4, "Info")
										elseif cb == "/trackwizard" then
											bY.TrackMasterAndNotify()
										elseif cb == "/diag" then
											bH("Diagnostics", b0.formatSummary(), 4, "Info")
										end
									end)
								)
							end
							local ca = bV.getChar(lp)
							if ca then
								b8(ca)
							end
							local cb, cc = _pc(function()
								return lp.CharacterAdded
							end)
							if cb and cc and type(cc.Connect) == "function" then
								bM(
									"BN_CharacterAdded",
									cc:Connect(function(ce)
										if S.Unloaded or not ce then
											return
										end
										_tkw(0.25)
										if not S.Unloaded and ce.Parent then
											b8(ce)
										end
									end)
								)
							end
						end
						if bA then
							local b9, b_ = _pc(function()
								return bA.MenuOpened
							end)
							if b9 and b_ and type(b_.Connect) == "function" then
								bM(
									"BN_MenuOpened",
									b_:Connect(function()
										if bW.State.ScheduledReactionId then
											bh.Sched.cancel(bW.State.ScheduledReactionId)
											bW.State.ScheduledReactionId = nil
										end
									end)
								)
							end
						end
						if bh.Files.readText(bh.Files.Paths.AutoMissions) then
							bL("AutoMissions", _T, _F)
						end
					end
					do
						local bU = bh.Sched
						local bV = bh.Maid
						local bW = bh.Parry
						local bX = bh.HitboxBuilder
						local bY = bh.Nen
						local bZ = bh.Movement
						local b0 = bh.Diagnostics
						local UI = bh.UI
						be.SetupClientListeners()
						local b1 = 0
						_tin(S.StepHooks, {
							name = "BeyondNen_CoreStep",
							fn = function(dt)
								if S.Unloaded or (a7 and a7.Unloaded) then
									return
								end
								local b2 = bG()
								bU.step(dt)
								bW.Step(dt)
								bY.Step(b2)
								bZ.StepAntiVoid()
								bZ.StepLoadingContinue(b2)
								bX.CleanupExpired(b2)
								if (b2 - b1) >= 0.4 then
									b1 = b2
									UI.UpdateStatusLabels()
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "BeyondNen_RenderStep",
							fn = function(b2)
								if S.Unloaded or (a7 and a7.Unloaded) then
									return
								end
								b0.recordFrame()
								bZ.StepNoSlow()
							end,
						})
						function bh.Unload()
							a_.AutoParry = _F
							a_.ParryPunish = _F
							a_.ParryFeint = _F
							a_.BNNoSlow = _F
							a_.AntiKick = _F
							a_.BNHookNamecall = _F
							a_.BNRemoteSpy = _F
							if bW.State.ScheduledReactionId then
								bU.cancel(bW.State.ScheduledReactionId)
								bW.State.ScheduledReactionId = nil
							end
							bU.clear()
							bX.ClearAll()
							_pc(bf.UninstallNamecallHook)
							_pc(bf.RestoreAllFunctionHooks)
							_pc(bf.RestoreAllConnections)
							_pc(bf.RestoreGCTables)
							_pc(be.ClearRuntimeState)
							_pc(function()
								bV.Root:DoCleaning()
							end)
							for _, b2 in _ip(bi) do
								_pc(function()
									if
										b2 and (_tf(b2) == "RBXScriptConnection" or type(b2.Disconnect) == "function")
									then
										b2:Disconnect()
									end
								end)
							end
							table.clear(bi)
							bN("BN_WindowFocused")
							bN("BN_WindowBlur")
							bN("BN_RSDescAdded")
							bN("BN_HumStateChanged")
							bN("BN_CharToolAdded")
							bN("BN_ToolActivated")
							bN("BN_LocalChatted")
							bN("BN_CharacterAdded")
							bN("BN_MenuOpened")
						end
						_tin(S.UnloadHooks, bh.Unload)
						if bJ("AntiKick", _F) or bJ("BNHookNamecall", _F) then
							bf.InstallNamecallHook()
						end
					end
				end
			end)()
			if type(a5) == "function" then
				a5(a4)
			end
		end
		do
			local a5 = (function()
				return function(a6)
					if type(a6) ~= "table" then
						return
					end
					local a7 = a6.Library
					local a8 = a6.Window
					local a9 = a6.Tabs or {}
					local S = a6.S or {}
					local a_ = a6.State or {}
					local ba = a6.Connections or {}
					local bc = a6.Players or game:GetService("Players")
					local bd = a6.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local be = a6.RunService or game:GetService("RunService")
					local bf = a6.TweenService or game:GetService("TweenService")
					local bh = a6.UserInputService or game:GetService("UserInputService")
					local bi = a6.TeleportService or game:GetService("TeleportService")
					local bj = a6.HttpService or game:GetService("HttpService")
					local bk = a6.VirtualUser or game:GetService("VirtualUser")
					local bl = a6.VirtualInputManager or game:GetService("VirtualInputManager")
					local bo = a6.LocalPlayer or (bc and bc.LocalPlayer)
					local bq = a6.FarmTab or a9.FarmTab
					local br = a6.QuestTab or a9.QuestTab
					local bs = a6.LifeTab or a9.LifeTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					a6.FarmQuestsLifeExt = a6.FarmQuestsLifeExt or {}
					local bt = a6.FarmQuestsLifeExt
					bt.Version = "2.1.0"
					bt.Data = bt.Data or {}
					bt.Utils = bt.Utils or {}
					bt.Combat = bt.Combat or {}
					bt.Farm = bt.Farm or {}
					bt.Bosses = bt.Bosses or {}
					bt.Quests = bt.Quests or {}
					bt.Raid = bt.Raid or {}
					bt.Life = bt.Life or {}
					bt.UI = bt.UI or {}
					bt.Runtime = bt.Runtime
						or {
							Owner = nil,
							OwnerSince = 0,
							SettingFlags = {},
							TempConns = {},
							MissingRemotesNotified = {},
							FrozenMobs = {},
							Anchor = { active = _F, cframe = nil, offset = _V3.zero, mode = "Idle" },
							MobFSM = {
								phase = "IDLE",
								status = "Idle",
								target = nil,
								lockUntil = 0,
								kills = 0,
								spotIndex = 1,
								lastStepAt = 0,
								lastSpotSaveAt = 0,
								lastAttackAt = 0,
								lastSkillAt = 0,
								instaKillCooldowns = {},
								mobSpots = {},
							},
							BossFSM = {
								phase = "IDLE",
								status = "Idle",
								target = nil,
								lastStepAt = 0,
								lastSnipeAt = 0,
								lastEventAt = 0,
								lastGladiatorAt = 0,
								gladiatorAnsweredId = nil,
								wizardTalked = _F,
								kills = 0,
								chestsLooted = 0,
								lootedChests = {},
								watchedBosses = {},
								bossLands = {},
								snipeTargets = {},
							},
							QuestFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastSideAt = 0,
								lastBoardAt = 0,
								lastMissionAt = 0,
								lastExamAt = 0,
								missionQueued = _F,
								missionInPlace = _F,
								missionStatus = "Idle",
								completedCount = 0,
								cachedBoards = {},
								knownQuestMeta = {},
								queueBound = _F,
							},
							RaidFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastEnterAt = 0,
								lastCardAt = 0,
								lastShopAt = 0,
								currentFloor = 0,
								startTokens = 0,
								leaving = _F,
								cardsPicked = 0,
								shopOffer = nil,
								raidRunBound = _F,
								lastSummary = "No climb recorded",
							},
							LifeFSM = {
								fishPhase = "IDLE",
								fishStatus = "Idle",
								fishCaught = 0,
								fishChests = 0,
								lastCatch = "None",
								lastFishAt = 0,
								minePhase = "IDLE",
								mineStatus = "Idle",
								oresMined = 0,
								recentOreIds = {},
								hopBlacklist = {},
								lastMineAt = 0,
								lastPickaxeAt = 0,
								lastSellOresAt = 0,
								chestStatus = "Idle",
								chestsOpened = 0,
								lastChestAt = 0,
								lastOpenChestAt = 0,
								lastSellItemsAt = 0,
								lastGambleAt = 0,
								lastScrollAt = 0,
								learnedRecipes = {},
								lastMenuAt = 0,
								lastPartyAt = 0,
								chestsBound = _F,
							},
							Overlay = { lastRenderAt = 0, activeSummary = "Idle" },
						}
					do
						local bu = {
							MobNames = "",
							OnlySelectedMobs = _F,
							SkipOthersMobs = _T,
							MobsHeight = 8,
							MobsDistance = 4,
							TravelSpeed = 120,
							MobFarm = _F,
							FreezeMobs = _F,
							MobOrder = "Nearest",
							FarmPosition = "Above",
							FarmSkills = _T,
							FarmSkillKeys = "Z, X, C, V",
							FarmSkillCooldown = 0.45,
							FarmWeaponPick = "Best Weapon",
							AutoEquipWeapon = _T,
							FarmForItems = _F,
							ItemDropPicks = "",
							FarmInstaKill = _F,
							FarmInstaKillPct = 25,
							FarmPatrolSpots = _T,
							ClearMobsFirst = _T,
							FarmAutoHeal = _F,
							FarmHealAtPct = 30,
							BossInfoPick = "Frost Fang",
							BossFarm = _F,
							BossSniper = _F,
							LootBossChests = _T,
							WorldEvents = _F,
							GladiatorBattles = _F,
							BossOrder = "Nearest",
							SnipeAllBosses = _T,
							SnipeBossList = "Frost Fang, Master of the Swamp, Foxbear Hunter, Phantom Raider, Node Master",
							QuestPick = "",
							AutoQuest = _F,
							AutoSideQuests = _F,
							AutoMissions = _F,
							AutoBoardChests = _F,
							AutoHunterExam = _F,
							QuestOnlySelected = _F,
							QuestRepeat = _F,
							QuestAutoClaim = _T,
							QuestLevelGate = _T,
							RaidTarget = 25,
							RaidRecover = 5,
							RaidKeep = "Continue",
							AutoRaid = _F,
							AutoEnterTower = _F,
							AutoPickCards = _F,
							AutoSkip = _F,
							RaidShopWant = "",
							RaidShopAuto = _F,
							RaidCardPriority = "Balanced",
							RaidEnterOnly = _F,
							RaidShopPick = "None",
							FishAt = "Fisherman Hal",
							AutoFish = _F,
							FishAutoQuest = _T,
							MineOres = "All",
							AutoMine = _F,
							AutoBuyPickAxe = _F,
							AutoSellOres = _F,
							SellAt = 20,
							MineHop = _F,
							MinePickaxe = "Best Owned",
							ChestTiers = "All",
							AutoChests = _F,
							AutoOpenChests = _F,
							AutoSellItems = _F,
							ChestOnlyMine = _F,
							GambleBet = 1000,
							AutoGamble = _F,
							AutoLearnScrolls = _F,
							MenuSlot = 1,
							MenuAutoSlot = _F,
							MenuAutoPlay = _F,
							MenuSpin = _F,
							InvitePick = "",
							AutoInvite = _F,
							AutoCreateParty = _F,
							PartyInviteAll = _F,
						}
						for bw, bx in _pr(bu) do
							if a_[bw] == nil then
								if type(bx) == "table" then
									local by = {}
									for k, v in _pr(bx) do
										by[k] = v
									end
									a_[bw] = by
								else
									a_[bw] = bx
								end
							end
						end
					end
					do
						local U = bt.Utils
						local bu = bt.Runtime
						function U.resolveExecGlobal(bw)
							local bx = _rg(_G, bw)
							if bx ~= nil then
								return bx
							end
							local by = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(by) == "function" then
								local ok, bz = _pc(by)
								if ok and type(bz) == "table" and bz[bw] ~= nil then
									return bz[bw]
								end
							end
							return nil
						end
						function U.notify(bw, bx, by)
							if a7 and type(a7.Notify) == "function" then
								_pc(
									a7.Notify,
									a7,
									{ Title = _ts(bw or "Beyond Nen"), Description = _ts(bx or ""), Time = _tn(by) or 3 }
								)
							end
						end
						function U.getFlag(bw, bx)
							if type(a6.getFlag) == "function" then
								local ok, v = _pc(a6.getFlag, bw, nil)
								if ok and v ~= nil then
									return v
								end
							end
							if type(a_) == "table" and a_[bw] ~= nil then
								return a_[bw]
							end
							local by = a7 and a7.Flags
							if type(by) == "table" and by[bw] ~= nil then
								return by[bw]
							end
							local bz = a7 and a7.Options
							local bA = type(bz) == "table" and bz[bw] or nil
							if type(bA) == "table" and bA.Value ~= nil then
								return bA.Value
							end
							return bx
						end
						function U.hasControl(bw)
							local bx = a6.Library or a7
							if not bx then
								return _F
							end
							return (bx.Options == nil or bx.Options[bw] == nil)
								and (not bx.Toggles or bx.Toggles[bw] == nil)
						end
						local function bw(a, b)
							if a == b then
								return _T
							end
							if type(a) == "table" and type(b) == "table" then
								for k, v in _pr(a) do
									if b[k] ~= v then
										return _F
									end
								end
								for k, v in _pr(b) do
									if a[k] ~= v then
										return _F
									end
								end
								return _T
							end
							return _F
						end
						function U.safeSetValue(bx, by)
							if bu.SettingFlags[bx] then
								return _F
							end
							local bz = a7 and a7.Options and a7.Options[bx]
							if type(bz) ~= "table" or type(bz.SetValue) ~= "function" then
								bz = a7 and a7.Toggles and a7.Toggles[bx]
							end
							if type(bz) ~= "table" or type(bz.SetValue) ~= "function" then
								a_[bx] = by
								return _F
							end
							if bw(bz.Value, by) then
								a_[bx] = by
								return _T
							end
							bu.SettingFlags[bx] = _T
							local ok = _pc(bz.SetValue, bz, by)
							bu.SettingFlags[bx] = nil
							if ok then
								a_[bx] = by
							end
							return ok
						end
						function U.setOptionValues(bx, by)
							local bz = a7 and a7.Options
							local bA = type(bz) == "table" and bz[bx] or nil
							if type(bA) == "table" and type(bA.SetValues) == "function" then
								_pc(bA.SetValues, bA, by)
								return _T
							end
							return _F
						end
						function U.setLabelText(bx, by)
							if type(bx) == "table" and type(bx.SetText) == "function" then
								_pc(bx.SetText, bx, _ts(by or ""))
							end
						end
						function U.setStatus(bx)
							bu.Overlay.activeSummary = _ts(bx or "Idle")
							if type(a6.setStatus) == "function" then
								_pc(a6.setStatus, bu.Overlay.activeSummary)
							end
							if a7 and type(a7.SetStatus) == "function" then
								_pc(a7.SetStatus, a7, bu.Overlay.activeSummary)
							end
						end
						function U.formatCommas(n)
							local bx = _mf(_tn(n) or 0)
							local by = _ts(_ma(bx))
							local bz = by:reverse():gsub("(%d%d%d)", "%1,"):reverse()
							if bz:sub(1, 1) == "," then
								bz = bz:sub(2)
							end
							if bx < 0 then
								return "-" .. bz
							end
							return bz
						end
						function U.formatDuration(bx)
							local s = _mx(0, _mf(_tn(bx) or 0))
							if s < 60 then
								return _sf("%ds", s)
							end
							local by = _mf(s / 60)
							local bz = s % 60
							if by < 60 then
								return _sf("%dm %02ds", by, bz)
							end
							local bA = _mf(by / 60)
							return _sf("%dh %02dm", bA, by % 60)
						end
						function U.trim(bx)
							return _ts(bx or ""):match("^%s*(.-)%s*$") or ""
						end
						function U.splitCsv(bx)
							local by = {}
							for bz in string.gmatch(_ts(bx or ""), "[^,;]+") do
								local bA = U.trim(bz)
								if #bA > 0 then
									_tin(by, bA)
								end
							end
							return by
						end
						function U.waitUntil(bx, by, bz, bA)
							local bB = _mx(0.05, _tn(by) or 5)
							local bC = _mx(0.02, _tn(bz) or 0.1)
							local bD = _mx(1, math.ceil(bB / bC) + 8)
							local t0 = os.clock()
							local bE = 0
							while (os.clock() - t0) < bB and bE < bD do
								bE += 1
								if S.Unloaded or (a7 and a7.Unloaded) then
									return nil
								end
								if type(bA) == "function" then
									local bF, bG = _pc(bA)
									if bF and bG then
										return nil
									end
								end
								local bF, bG = _pc(bx)
								if bF and bG then
									return bG
								end
								_tkw(bC)
							end
							return nil
						end
						function U.fsExists(bx)
							local by = U.resolveExecGlobal("isfile")
							if type(by) ~= "function" then
								return _F
							end
							local ok, bz = _pc(by, bx)
							return ok and bz == _T
						end
						function U.fsEnsureFolder(bx)
							local by = U.resolveExecGlobal("isfolder")
							local bz = U.resolveExecGlobal("makefolder")
							if type(bz) ~= "function" then
								return _F
							end
							local bA = _F
							if type(by) == "function" then
								local ok, bB = _pc(by, bx)
								bA = ok and bB == _T
							end
							if not bA then
								_pc(bz, bx)
							end
							return _T
						end
						function U.fsRead(bx)
							local by = U.resolveExecGlobal("readfile")
							if type(by) ~= "function" or not U.fsExists(bx) then
								return nil
							end
							local ok, bz = _pc(by, bx)
							if ok and type(bz) == "string" then
								return bz
							end
							return nil
						end
						function U.fsWrite(bx, by)
							local bz = U.resolveExecGlobal("writefile")
							if type(bz) ~= "function" then
								return _F
							end
							U.fsEnsureFolder("KatalystHub")
							U.fsEnsureFolder("KatalystHub/BeyondNen")
							local ok = _pc(bz, bx, _ts(by))
							return ok
						end
						function U.fsDelete(bx)
							local by = U.resolveExecGlobal("delfile")
							if type(by) ~= "function" or not U.fsExists(bx) then
								return _F
							end
							local ok = _pc(by, bx)
							return ok
						end
						function U.safeJsonDecode(bx)
							if type(bx) ~= "string" or #bx == 0 then
								return nil
							end
							if not bj or type(bj.JSONDecode) ~= "function" then
								return nil
							end
							local ok, by = _pc(bj.JSONDecode, bj, bx)
							if ok and type(by) == "table" then
								return by
							end
							return nil
						end
						function U.safeJsonEncode(bx)
							if type(bx) ~= "table" or not bj or type(bj.JSONEncode) ~= "function" then
								return nil
							end
							local ok, by = _pc(bj.JSONEncode, bj, bx)
							if ok and type(by) == "string" then
								return by
							end
							return nil
						end
						function U.readJsonFile(bx)
							local by = U.fsRead(bx)
							if not by then
								return nil
							end
							return U.safeJsonDecode(by)
						end
						function U.writeJsonFile(bx, by)
							local bz = U.safeJsonEncode(by)
							if not bz then
								return _F
							end
							return U.fsWrite(bx, bz)
						end
						function U.safeFindFirstChild(bx, by, bz)
							if not bx or type(bx.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, bA = _pc(bx.FindFirstChild, bx, by, bz == _T)
							if ok then
								return bA
							end
							return nil
						end
						function U.safeFindFirstChildOfClass(bx, by)
							if not bx or type(bx.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local ok, bz = _pc(bx.FindFirstChildOfClass, bx, by)
							if ok then
								return bz
							end
							return nil
						end
						function U.safeFindFirstChildWhichIsA(bx, by, bz)
							if not bx or type(bx.FindFirstChildWhichIsA) ~= "function" then
								return nil
							end
							local ok, bA = _pc(bx.FindFirstChildWhichIsA, bx, by, bz == _T)
							if ok then
								return bA
							end
							return nil
						end
						function U.safeGetAttribute(bx, by, bz)
							if not bx or type(bx.GetAttribute) ~= "function" then
								return bz
							end
							local ok, bA = _pc(bx.GetAttribute, bx, by)
							if ok and bA ~= nil then
								return bA
							end
							return bz
						end
						function U.safeSetAttribute(bx, by, bz)
							if not bx or type(bx.SetAttribute) ~= "function" then
								return _F
							end
							local ok = _pc(bx.SetAttribute, bx, by, bz)
							return ok
						end
						function U.safeHasTag(bx, by)
							if not bx or type(bx.HasTag) ~= "function" then
								return _F
							end
							local ok, bz = _pc(bx.HasTag, bx, by)
							return ok and bz == _T
						end
						function U.getLocalPlayer()
							if type(a6.getLocalPlayer) == "function" then
								local ok, lp = _pc(a6.getLocalPlayer)
								if ok and lp then
									return lp
								end
							end
							return bo or (bc and bc.LocalPlayer) or nil
						end
						function U.getCharacter()
							local lp = U.getLocalPlayer()
							if not lp then
								return nil
							end
							local ok, ch = _pc(function()
								return lp.Character
							end)
							if ok and ch then
								return ch
							end
							return nil
						end
						function U.getRoot(bx)
							local by = bx or U.getCharacter()
							if not by then
								return nil
							end
							local bz = U.safeFindFirstChild(by, "HumanoidRootPart", _F)
							if bz then
								return bz
							end
							local ok, bA = _pc(function()
								return by.PrimaryPart
							end)
							if ok and bA then
								return bA
							end
							return nil
						end
						function U.getHumanoid(bx)
							local by = bx or U.getCharacter()
							if not by then
								return nil
							end
							return U.safeFindFirstChildOfClass(by, "Humanoid")
						end
						function U.getBackpack()
							local lp = U.getLocalPlayer()
							if not lp then
								return nil
							end
							return U.safeFindFirstChildOfClass(lp, "Backpack")
								or U.safeFindFirstChild(lp, "Backpack", _F)
						end
						function U.getPlayerGui()
							local lp = U.getLocalPlayer()
							if not lp then
								return nil
							end
							return U.safeFindFirstChildOfClass(lp, "PlayerGui")
								or U.safeFindFirstChild(lp, "PlayerGui", _F)
						end
						function U.getSelectedSlot()
							local lp = U.getLocalPlayer()
							local bx = _tn(U.getFlag("MenuSlot", nil))
							local by = lp and _tn(U.safeGetAttribute(lp, "SelectedSlot", nil)) or nil
							return by or bx or 1
						end
						function U.getCharacterData()
							local lp = U.getLocalPlayer()
							if not lp then
								return nil
							end
							local bx = U.safeFindFirstChild(lp, "Data", _F)
							local by = bx and U.safeFindFirstChild(bx, "SavesSlot", _F)
							local bz = by and U.safeFindFirstChild(by, _ts(U.getSelectedSlot()), _F)
							if bz then
								local bA = U.safeFindFirstChild(bz, "CharacterData", _F)
								if bA then
									return bA
								end
							end
							return U.safeFindFirstChild(lp, "CharacterData", _F)
						end
						function U.inMainMenu()
							local bx = U.getPlayerGui()
							if bx then
								local by = U.safeFindFirstChild(bx, "MainMenu", _F)
								if by and by.Enabled ~= _F then
									return _T
								end
								local bz = U.safeFindFirstChild(bx, "LoadingScreen", _T)
								if bz and bz.Enabled ~= _F then
									return _T
								end
							end
							return U.getCharacter() == nil
						end
						function U.isAlive()
							local bx = U.getCharacter()
							if not bx or not bx.Parent then
								return _F
							end
							local by = U.getRoot(bx)
							local bz = U.getHumanoid(bx)
							if not by or not bz then
								return _F
							end
							return (_tn(bz.Health) or 0) > 0
						end
						function U.getHealthPct()
							local bx = U.getHumanoid()
							if not bx then
								return 100
							end
							local by = _mx(1, _tn(bx.MaxHealth) or 100)
							local hp = _tn(bx.Health) or 0
							return _mc((hp / by) * 100, 0, 100)
						end
						function U.safeZeroVelocity(bx)
							if not bx then
								return
							end
							if bx.AssemblyLinearVelocity ~= nil then
								_pc(function()
									bx.AssemblyLinearVelocity = _V3.zero
								end)
							end
							if bx.AssemblyAngularVelocity ~= nil then
								_pc(function()
									bx.AssemblyAngularVelocity = _V3.zero
								end)
							end
						end
					end
					do
						local U = bt.Utils
						local bu = bt.Runtime
						function U.getPositionOf(bw)
							if not bw then
								return nil
							end
							if _tf(bw) == "Vector3" then
								return bw
							elseif _tf(bw) == "CFrame" then
								return bw.Position
							elseif _tf(bw) == "Instance" then
								if bw:IsA("BasePart") then
									return bw.Position
								elseif bw:IsA("Model") then
									local bx = U.safeFindFirstChild(bw, "HumanoidRootPart", _F) or bw.PrimaryPart
									if bx and bx:IsA("BasePart") then
										return bx.Position
									end
									local ok, by = _pc(bw.GetPivot, bw)
									if ok and by then
										return by.Position
									end
								elseif bw.Parent then
									return U.getPositionOf(bw.Parent)
								end
							end
							return nil
						end
						function U.getCFrameOf(bw)
							if not bw then
								return nil
							end
							if _tf(bw) == "CFrame" then
								return bw
							elseif _tf(bw) == "Vector3" then
								return _cf(bw)
							elseif _tf(bw) == "Instance" then
								if bw:IsA("BasePart") then
									return bw.CFrame
								elseif bw:IsA("Model") then
									local bx = U.safeFindFirstChild(bw, "HumanoidRootPart", _F) or bw.PrimaryPart
									if bx and bx:IsA("BasePart") then
										return bx.CFrame
									end
									local ok, by = _pc(bw.GetPivot, bw)
									if ok and by then
										return by
									end
								elseif bw.Parent then
									return U.getCFrameOf(bw.Parent)
								end
							end
							return nil
						end
						function U.requestStreamAround(bw, bx)
							if not bw then
								return _T
							end
							if type(workspace.RequestStreamAroundAsync) ~= "function" then
								return _T
							end
							local by = _F
							_tks(function()
								_pc(workspace.RequestStreamAroundAsync, workspace, bw, 3)
								by = _T
							end)
							local ok = U.waitUntil(function()
								return by
							end, bx or 1.2, 0.05)
							return ok == _T
						end
						function U.setAnchor(cf, bw)
							bu.Anchor.cframe = cf
							bu.Anchor.mode = bw or "Active"
							bu.Anchor.active = (cf ~= nil)
							local bx = U.getRoot()
							if bx and cf then
								bx.CFrame = cf
								U.safeZeroVelocity(bx)
							end
						end
						function U.clearAnchor()
							bu.Anchor.active = _F
							bu.Anchor.cframe = nil
							bu.Anchor.mode = "Idle"
						end
						function U.moveRootSmooth(bw)
							local cf = U.getCFrameOf(bw)
							local bx = U.getRoot()
							if not bx or not cf then
								return _F
							end
							if type(a6.moveRootSmooth) == "function" then
								local ok = _pc(a6.moveRootSmooth, cf)
								if ok then
									U.safeZeroVelocity(bx)
									return _T
								end
							end
							local by = (cf.Position - bx.Position).Magnitude
							if by <= 8 then
								bx.CFrame = cf
								U.safeZeroVelocity(bx)
								return _T
							end
							if by > 450 then
								U.requestStreamAround(cf.Position, 0.8)
							end
							local bz = _mx(25, _tn(U.getFlag("TravelSpeed", 120)) or 120)
							if bf and type(bf.Create) == "function" then
								local bA = _mc(by / bz, 0.05, 3.5)
								local tw = bf:Create(bx, _tw(bA, Enum.EasingStyle.Linear), { CFrame = cf })
								tw:Play()
								if tw.Completed and type(tw.Completed.Wait) == "function" then
									tw.Completed:Wait()
								end
								U.safeZeroVelocity(bx)
								return _T
							end
							bx.CFrame = cf
							U.safeZeroVelocity(bx)
							return _T
						end
						function U.findKnitService(bw)
							if type(a6.findKnitService) == "function" then
								local ok, bx = _pc(a6.findKnitService, bw)
								if ok and bx then
									return bx
								end
							end
							if type(bw) ~= "string" or #bw == 0 or not bd then
								return nil
							end
							local bx = U.safeFindFirstChild(bd, "Packages", _F)
							local by = bx and U.safeFindFirstChild(bx, "_Index", _F)
							if by then
								for _, bz in _ip(by:GetChildren()) do
									local bA = U.safeFindFirstChild(bz, "knit", _F)
									local bB = bA and U.safeFindFirstChild(bA, "Services", _F)
									local bC = bB and U.safeFindFirstChild(bB, bw, _F)
									if bC then
										return bC
									end
								end
							end
							local bz = U.safeFindFirstChild(bd, "Services", _F)
							local bA = bz and U.safeFindFirstChild(bz, bw, _F)
							if bA then
								return bA
							end
							return U.safeFindFirstChild(bd, bw, _T)
						end
						function U.findServiceRemote(bw, bx, by)
							if type(a6.findServiceRemote) == "function" then
								local ok, bz = _pc(a6.findServiceRemote, bw, bx, by)
								if ok and bz then
									return bz
								end
							end
							local bz = U.findKnitService(bw)
							if not bz then
								return nil
							end
							local bA = U.safeFindFirstChild(bz, bx, _F)
							local bB = bA and U.safeFindFirstChild(bA, by, _F)
							if bB and (bB:IsA("RemoteEvent") or bB:IsA("RemoteFunction")) then
								return bB
							end
							return nil
						end
						local function bw(bx, by)
							if not bu.MissingRemotesNotified[bx] then
								bu.MissingRemotesNotified[bx] = _T
								U.notify("Remote Notice", _sf("%s is unavailable in this server", _ts(by)), 3)
							end
						end
						function U.fireServiceEvent(bx, by, bz, ...)
							local bA = U.findServiceRemote(bx, "RE", by)
							if bA and bA:IsA("RemoteEvent") then
								local ok = _pc(bA.FireServer, bA, ...)
								return ok
							end
							if bz then
								bw(bx .. ".RE." .. by, bx .. ":" .. by)
							end
							return _F
						end
						function U.invokeServiceFunc(bx, by, bz, ...)
							local bA = U.findServiceRemote(bx, "RF", by)
							if bA and bA:IsA("RemoteFunction") then
								local bB = table.pack(...)
								local ok, bC = _pc(function()
									return bA:InvokeServer(table.unpack(bB, 1, bB.n))
								end)
								return ok, bC
							end
							if bz then
								bw(bx .. ".RF." .. by, bx .. ":" .. by)
							end
							return _F, nil
						end
						function U.findNamedRemote(bx)
							if type(a6.findNamedRemote) == "function" then
								local ok, by = _pc(a6.findNamedRemote, bx)
								if ok and by then
									return by
								end
							end
							if type(bx) ~= "string" or #bx == 0 or not bd then
								return nil
							end
							for _, by in _ip({ "Remotes", "SecondaryRemotes", "Events" }) do
								local bz = U.safeFindFirstChild(bd, by, _F)
								if bz then
									local bA = U.safeFindFirstChild(bz, bx, _T)
									if bA and (bA:IsA("RemoteEvent") or bA:IsA("RemoteFunction")) then
										return bA
									end
								end
							end
							local by = U.safeFindFirstChild(bd, bx, _T)
							if by and (by:IsA("RemoteEvent") or by:IsA("RemoteFunction")) then
								return by
							end
							return nil
						end
						function U.fireNamedRemote(bx, by, ...)
							local bz = U.findNamedRemote(bx)
							if bz and bz:IsA("RemoteEvent") then
								local ok = _pc(bz.FireServer, bz, ...)
								return ok, nil
							elseif bz and bz:IsA("RemoteFunction") then
								local bA = table.pack(...)
								local ok, bB = _pc(function()
									return bz:InvokeServer(table.unpack(bA, 1, bA.n))
								end)
								return ok, bB
							end
							if by then
								bw("Named:" .. bx, bx)
							end
							return _F, nil
						end
						function U.triggerPrompt(bx, by)
							if not bx or _tf(bx) ~= "Instance" or not bx:IsA("ProximityPrompt") then
								return _F
							end
							if not bx.Enabled then
								return _F
							end
							local bz = U.resolveExecGlobal("fireproximityprompt")
							if type(bz) == "function" then
								local bA = _tn(by) or 1.2
								local bB = os.clock()
								local bC = 0
								while bx.Parent and bx.Enabled and (os.clock() - bB) < bA and bC < 15 do
									bC += 1
									_pc(bz, bx)
									_tkw(0.08)
									if not bx.Parent or not bx.Enabled then
										return _T
									end
								end
								return _T
							end
							if type(bx.InputHoldBegin) == "function" and type(bx.InputHoldEnd) == "function" then
								_pc(bx.InputHoldBegin, bx)
								_tkw(_mc(_tn(bx.HoldDuration) or 0.25, 0.05, 2.0))
								_pc(bx.InputHoldEnd, bx)
								return _T
							end
							return _F
						end
						function U.triggerInteractable(bx)
							if not bx then
								return _F
							end
							local by = (_tf(bx) == "Instance" and bx:IsA("ProximityPrompt")) and bx
								or U.safeFindFirstChildWhichIsA(bx, "ProximityPrompt", _T)
							if by and by.Enabled then
								if U.triggerPrompt(by, 1.0) then
									return _T
								end
							end
							local cd = (_tf(bx) == "Instance" and bx:IsA("ClickDetector")) and bx
								or U.safeFindFirstChildWhichIsA(bx, "ClickDetector", _T)
							if cd then
								local bz = U.resolveExecGlobal("fireclickdetector")
								if type(bz) == "function" then
									local ok = _pc(bz, cd)
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						function U.sendKeyTap(bx, by)
							if not bl or not bx or type(bl.SendKeyEvent) ~= "function" then
								return
							end
							_pc(function()
								bl:SendKeyEvent(_T, bx, _F, game)
								if by and by > 0 then
									_tkw(_mn(by, 1.5))
								end
								bl:SendKeyEvent(_F, bx, _F, game)
							end)
						end
						function U.sendMouseClick()
							if not bl or type(bl.SendMouseButtonEvent) ~= "function" then
								return
							end
							_pc(function()
								bl:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
								bl:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
							end)
						end
						function U.claimOwnership(bx)
							local by = bu.Owner
							if by == nil or by == bx then
								bu.Owner = bx
								bu.OwnerSince = os.clock()
								return _T
							end
							return _F
						end
						function U.releaseOwnership(bx)
							if bx == nil or bu.Owner == bx then
								bu.Owner = nil
								bu.OwnerSince = 0
							end
						end
						function U.trackTempConn(bx)
							if bx then
								_tin(bu.TempConns, bx)
							end
							return bx
						end
						function U.serverHop(bx, by)
							local bz = (bx == "Fullest") and "Desc" or "Asc"
							local bA = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bz
							)
							local ok, bB = _pc(game.HttpGet, game, bA)
							if not ok or type(bB) ~= "string" then
								U.notify("Server Hop", "Could not query Roblox server list", 3)
								return _F
							end
							local bC = U.safeJsonDecode(bB)
							local bD = bC and type(bC.data) == "table" and bC.data or {}
							local lp = U.getLocalPlayer()
							local bE = {}
							for _, bF in _ip(bD) do
								if type(bF) == "table" and bF.id and bF.id ~= game.JobId then
									local bG = _tn(bF.playing) or 0
									local bH = _tn(bF.maxPlayers) or 100
									if bG < bH and (not by or not by[bF.id]) then
										_tin(bE, bF)
									end
								end
							end
							if #bE == 0 then
								U.notify("Server Hop", "No other servers available right now", 3)
								return _F
							end
							if bx == "Smallest" then
								table.sort(bE, function(a, b)
									return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
								end)
							elseif bx == "Fullest" then
								table.sort(bE, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
							elseif bx == "Lowest Ping" then
								table.sort(bE, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
							end
							local bF = (bx == "Random") and bE[math.random(1, #bE)] or bE[1]
							if bF and bi and lp then
								_pc(bi.TeleportToPlaceInstance, bi, game.PlaceId, bF.id, lp)
								return _T
							end
							return _F
						end
					end
					do
						local D = bt.Data
						D.BOSS_NAMES = a6.BOSS_NAMES
							or { "Frost Fang", "Master of the Swamp", "Foxbear Hunter", "Phantom Raider", "Node Master" }
						D.AREA_KEYWORDS = a6.AREA_KEYWORDS
							or {
								"Spawn",
								"Raids",
								"Nen Wizard Spot",
								"Fisherman Hal",
								"Mine Gate",
								"Quest Board",
								"Black Merchant",
							}
						D.MINES_BOARD_COORDS = _vn(-2216, -658, -7206)
						D.FISHING_SPOTS = { "Fisherman Hal", "Swamp", "Coast", "Default" }
						D.ORE_TYPES = { "All", "Iron", "Gold", "Crystal", "Mythril", "Stone", "Copper", "Titanium" }
						D.PICKAXE_TIERS = { "Best Owned", "Super PickAxe", "PickAxe" }
						D.CHEST_TIERS = { "All", "Common", "Rare", "Epic", "Extraordinary", "Legendary", "Mythical" }
						D.MOB_ORDER_MODES = { "Nearest", "Lowest Health", "Highest Health", "Bosses First" }
						D.FARM_STANCES = { "Above", "Behind", "Below" }
						D.QUEST_BLACKLIST_NPC = { ["Fisherman Hal"] = _T, ["Raids"] = _T, ["Black Merchant"] = _T }
						D.ITEM_DROP_SOURCES = {
							["Frost Fang Fang"] = { "Frost Fang" },
							["Swamp Essence"] = { "Master of the Swamp" },
							["Foxbear Pelt"] = { "Foxbear Hunter" },
							["Phantom Cloth"] = { "Phantom Raider" },
							["Nen Crystal"] = { "Node Master", "Phantom Raider" },
							["Hunter License Fragment"] = { "Foxbear Hunter", "Phantom Raider" },
							["Iron Ore"] = { "Rock Golem", "Mine Bandit" },
							["Recipe Scroll"] = { "Frost Fang", "Master of the Swamp", "Foxbear Hunter", "Phantom Raider" },
						}
						D.RAID_CARD_WEIGHTS = {
							Balanced = {
								legendary = 45,
								mythic = 55,
								epic = 30,
								rare = 18,
								damage = 28,
								attack = 26,
								nen = 24,
								crit = 22,
								health = 20,
								heal = 20,
								defense = 18,
								speed = 15,
								stamina = 14,
								cooldown = 20,
								lifesteal = 26,
							},
							["Offense First"] = {
								legendary = 50,
								mythic = 60,
								epic = 32,
								rare = 18,
								damage = 45,
								attack = 42,
								nen = 36,
								crit = 38,
								cooldown = 32,
								lifesteal = 24,
								speed = 20,
								health = 10,
								defense = 8,
							},
							["Survival First"] = {
								legendary = 45,
								mythic = 55,
								epic = 30,
								rare = 18,
								health = 44,
								heal = 42,
								defense = 40,
								lifesteal = 38,
								stamina = 26,
								cooldown = 22,
								damage = 18,
								nen = 16,
							},
						}
						D.SKILL_KEY_MAP = {
							Z = Enum.KeyCode.Z,
							X = Enum.KeyCode.X,
							C = Enum.KeyCode.C,
							V = Enum.KeyCode.V,
							E = Enum.KeyCode.E,
							R = Enum.KeyCode.R,
							F = Enum.KeyCode.F,
							G = Enum.KeyCode.G,
							Q = Enum.KeyCode.Q,
							T = Enum.KeyCode.T,
							["1"] = Enum.KeyCode.One,
							["2"] = Enum.KeyCode.Two,
							["3"] = Enum.KeyCode.Three,
							["4"] = Enum.KeyCode.Four,
						}
						D.SAVE_FILES = {
							MobSpots = "KatalystHub/BeyondNen/mob_spots.json",
							BossLands = "KatalystHub/BeyondNen/boss_lands.json",
							Snipe = "KatalystHub/BeyondNen/snipe.json",
							AutoMissions = "KatalystHub/BeyondNen/auto_missions.json",
							MineHop = "KatalystHub/BeyondNen/mine_hop.json",
						}
					end
					do
						local U = bt.Utils
						local D = bt.Data
						local C = bt.Combat
						local bu = bt.Runtime
						function C.getModelHealth(bw)
							if not bw then
								return 0, 100
							end
							local bx = _tn(U.safeGetAttribute(bw, "Health", nil))
							local by = _tn(U.safeGetAttribute(bw, "BaseMaxHealth", nil))
							local bz = U.safeFindFirstChildOfClass(bw, "Humanoid")
							local hp = bx or (bz and _tn(bz.Health)) or 0
							local bA = by or (bz and _tn(bz.MaxHealth)) or 100
							return hp, _mx(1, bA)
						end
						function C.isMobKnockedOrDown(bw)
							if not bw then
								return _F
							end
							return U.safeHasTag(bw, "Knocked")
								or U.safeHasTag(bw, "Crumpled")
								or U.safeHasTag(bw, "Ragdolled")
						end
						function C.isMobAlive(bw)
							if not bw or not bw.Parent then
								return _F
							end
							if U.safeGetAttribute(bw, "non_hit_npc", _F) == _T then
								return _F
							end
							if C.isMobKnockedOrDown(bw) then
								return _F
							end
							local hp = C.getModelHealth(bw)
							return hp > 0
						end
						function C.isPlayerCharacter(bw)
							if not bc or not bw then
								return _F
							end
							local ok, bx = _pc(bc.GetPlayerFromCharacter, bc, bw)
							return ok and bx ~= nil
						end
						function C.findToolInHotbarOrHand(bw)
							local bx = U.getCharacter()
							local bp = U.getBackpack()
							if not bw or #bw == 0 then
								return nil
							end
							if bx then
								local by = U.safeFindFirstChild(bx, bw, _F)
								if by and by:IsA("Tool") then
									return by
								end
							end
							if bp then
								local by = U.safeFindFirstChild(bp, bw, _F)
								if by and by:IsA("Tool") then
									return by
								end
							end
							return nil
						end
						function C.findItemInInventory(bw)
							local bx = U.getCharacterData()
							local by = bx and U.safeFindFirstChild(bx, "Inventory", _F)
							if not by then
								return nil
							end
							local q = _slw(_ts(bw or ""))
							for _, bz in _ip(by:GetChildren()) do
								local bA = _ts(U.safeGetAttribute(bz, "item_name", "") or bz.Name)
								if _slw(bA) == q or _slw(bz.Name) == q then
									return bz
								end
							end
							return nil
						end
						function C.ensureToolInHotbar(bw)
							local bx = C.findToolInHotbarOrHand(bw)
							if bx then
								return bx
							end
							local by = C.findItemInInventory(bw)
							if not by then
								return nil
							end
							local bz = U.safeGetAttribute(by, "uuid", nil)
							if not bz then
								return nil
							end
							U.fireServiceEvent("InventoryService", "put_in_hotbar_backpack", _F, bz)
							for _ = 1, 8 do
								_tkw(0.15)
								if S.Unloaded or (a7 and a7.Unloaded) then
									return nil
								end
								local bA = C.findToolInHotbarOrHand(bw)
								if bA then
									return bA
								end
							end
							return nil
						end
						local function bw(bx)
							if not bx or not bx:IsA("Tool") then
								return -1
							end
							local by = _slw(bx.Name)
							if
								_sfi(by, "pickaxe", 1, _T)
								or _sfi(by, "rod", 1, _T)
								or _sfi(by, "scroll", 1, _T)
								or _sfi(by, "recipe", 1, _T)
							then
								return -1
							end
							local bz = _tn(U.safeGetAttribute(bx, "Damage", nil))
								or _tn(U.safeGetAttribute(bx, "Power", nil))
								or 10
							local bA = _ts(U.safeGetAttribute(bx, "Type", "") or "")
							if bA == "Weapon" then
								bz += 100
							end
							return bz
						end
						function C.findBestWeapon()
							local bx = U.getCharacter()
							local bp = U.getBackpack()
							local by = nil
							local bz = -1
							for _, bA in _ip({ bx, bp }) do
								if bA then
									for _, bB in _ip(bA:GetChildren()) do
										if bB:IsA("Tool") then
											local sc = bw(bB)
											if sc > bz then
												bz = sc
												by = bB
											end
										end
									end
								end
							end
							return by
						end
						function C.equipFarmWeapon(bx)
							if U.getFlag("AutoMine", _F) or U.getFlag("AutoFish", _F) then
								return _F
							end
							local by = U.getCharacter()
							local bz = U.getHumanoid(by)
							if not by or not bz then
								return _F
							end
							local bA = bx or U.getFlag("FarmWeaponPick", "Best Weapon")
							local bB = nil
							if bA == nil or bA == "" or bA == "Best Weapon" then
								bB = C.findBestWeapon()
							else
								bB = C.ensureToolInHotbar(bA) or C.findBestWeapon()
							end
							if bB and bB.Parent ~= by then
								_pc(bz.EquipTool, bz, bB)
								return _T
							end
							return bB ~= nil
						end
						function C.parseSkillKeys(bx)
							local by = {}
							for bz in string.gmatch(_ts(bx or "Z, X, C, V"), "[%a%d]+") do
								local kc = D.SKILL_KEY_MAP[string.upper(bz)]
								if kc then
									_tin(by, kc)
								end
							end
							if #by == 0 then
								by = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }
							end
							return by
						end
						function C.triggerSkillRotation()
							if not U.getFlag("FarmSkills", _T) then
								return
							end
							local bx = os.clock()
							local cd = _mx(0.15, _tn(U.getFlag("FarmSkillCooldown", 0.45)) or 0.45)
							if bx - bu.MobFSM.lastSkillAt < cd then
								return
							end
							bu.MobFSM.lastSkillAt = bx
							local by = C.parseSkillKeys(U.getFlag("FarmSkillKeys", "Z, X, C, V"))
							local bz = (_mf(bx * 2) % #by) + 1
							U.sendKeyTap(by[bz], 0.03)
						end
						function C.getFarmTacticalCFrame(bx)
							if not bx then
								return nil
							end
							local by = U.getFlag("FarmPosition", "Above")
							local bz = _tn(U.getFlag("MobsHeight", 8)) or 8
							local bA = _tn(U.getFlag("MobsDistance", 4)) or 4
							local bB = bx.Position
							local bC = bx.CFrame.LookVector
							local bD
							if by == "Below" then
								bD = bB - _vn(0, _mx(4, _ma(bz)), 0) - bC * bA
							elseif by == "Behind" then
								bD = bB - bC * _mx(3, bA) + _vn(0, _mn(2, bz), 0)
							else
								bD = bB + _vn(0, bz, 0) - bC * bA
							end
							return _CF.lookAt(bD, bB)
						end
						function C.tryInstaKill(bx)
							if not U.getFlag("FarmInstaKill", _F) or not bx or not bx.Parent then
								return _F
							end
							local by = _tn(U.safeGetAttribute(bx, "ZeroInstaKill", nil))
							local bz = os.clock()
							if by and (bz - by) < 1.5 then
								return _F
							end
							local bA = bu.MobFSM.instaKillCooldowns[bx]
							if bA and (bz - bA) < 3.0 then
								return _F
							end
							local hp, bB = C.getModelHealth(bx)
							local bC = (hp / _mx(1, bB)) * 100
							local bD = _tn(U.getFlag("FarmInstaKillPct", 25)) or 25
							if hp <= 0 or bC > bD then
								return _F
							end
							bu.MobFSM.instaKillCooldowns[bx] = bz
							U.safeSetAttribute(bx, "ZeroInstaKill", bz)
							local bE = U.safeFindFirstChildOfClass(bx, "Humanoid")
							local bF = U.safeFindFirstChild(bx, "HumanoidRootPart", _F)
							if bF and bF:IsA("BasePart") then
								local bG = U.resolveExecGlobal("isnetworkowner")
								if type(bG) == "function" then
									local bH, bI = _pc(bG, bF)
									if bH and bI and bE then
										_pc(function()
											bE.Health = 0
										end)
										return _T
									end
								end
							end
							return _F
						end
						function C.performAttack(bx)
							if U.getFlag("AutoEquipWeapon", _T) then
								C.equipFarmWeapon(U.getFlag("FarmWeaponPick", "Best Weapon"))
							end
							local by = os.clock()
							if by - bu.MobFSM.lastAttackAt >= 0.08 then
								bu.MobFSM.lastAttackAt = by
								local bz = U.getCharacter()
								local bA = bz and U.safeFindFirstChildOfClass(bz, "Tool")
								if bA and type(bA.Activate) == "function" then
									_pc(bA.Activate, bA)
								else
									U.sendMouseClick()
								end
							end
							C.triggerSkillRotation()
							if bx then
								C.tryInstaKill(bx)
								if C.isMobKnockedOrDown(bx) then
									U.triggerInteractable(bx)
								end
							end
						end
						function C.attachInventoryWatcher()
							local bx = U.getCharacterData()
							local by = bx and U.safeFindFirstChild(bx, "Inventory", _F)
							if not by or by:GetAttribute("_KH_InvWatched") then
								return
							end
							U.safeSetAttribute(by, "_KH_InvWatched", _T)
							local bz = by.ChildAdded:Connect(function(bA)
								if S.Unloaded or (a7 and a7.Unloaded) then
									return
								end
								_tkd(0.15, function()
									if not bA or not bA.Parent then
										return
									end
									local bB = _ts(U.safeGetAttribute(bA, "item_name", "") or bA.Name)
									local bC = _ts(U.safeGetAttribute(bA, "Rarity", "") or "")
									if U.getFlag("FarmForItems", _F) then
										local bD = U.splitCsv(U.getFlag("ItemDropPicks", ""))
										for _, bE in _ip(bD) do
											if _sfi(_slw(bB), _slw(bE), 1, _T) then
												local bF = (#bC > 0) and (" (" .. bC .. ")") or ""
												U.notify("Item Obtained", bB .. bF, 4)
												break
											end
										end
									end
								end)
							end)
							U.trackTempConn(bz)
						end
					end
					do
						local U = bt.Utils
						local D = bt.Data
						local C = bt.Combat
						local F = bt.Farm
						local bu = bt.Runtime
						function F.getMobLabel(bw)
							if not bw then
								return ""
							end
							local bx = U.safeGetAttribute(bw, "NpcName", nil)
							if type(bx) == "string" and #bx > 0 then
								return bx
							end
							return bw.Name
						end
						function F.listMobs(bw, bx)
							local by = {}
							local bz = {}
							local bA = U.safeFindFirstChild(workspace, "Humanoids", _F)
							local bB = bA and { bA, workspace } or { workspace }
							for _, bC in _ip(bB) do
								for _, bD in _ip(bC:GetChildren()) do
									if bD:IsA("Model") and not bz[bD] and not C.isPlayerCharacter(bD) then
										local bE = U.safeFindFirstChild(bD, "HumanoidRootPart", _F)
										local bF = U.safeFindFirstChildOfClass(bD, "Humanoid")
										if bE and bF and U.safeGetAttribute(bD, "non_hit_npc", _F) ~= _T then
											local bG = U.safeGetAttribute(bD, "Boss", _F) == _T
											local bH = U.safeGetAttribute(bD, "RaidEnemy", _F) == _T
											if (bw or not bG) and (bx or not bH) then
												bz[bD] = _T
												_tin(by, bD)
											end
										end
									end
								end
							end
							return by
						end
						function F.listUniqueMobNames()
							local bw = {}
							local bx = {}
							for _, by in _ip(F.listMobs(_F, _F)) do
								local bz = F.getMobLabel(by)
								if #bz > 0 and not bw[bz] then
									bw[bz] = _T
									_tin(bx, bz)
								end
							end
							table.sort(bx)
							if #bx == 0 then
								_tin(bx, "None")
							end
							return bx
						end
						function F.refreshMobDropdown()
							local bw = F.listUniqueMobNames()
							U.setOptionValues("MobNames", bw)
							return bw
						end
						function F.loadMobSpots()
							local bw = U.readJsonFile(D.SAVE_FILES.MobSpots)
							if type(bw) ~= "table" then
								return
							end
							local bx = {}
							for by, bz in _pr(bw) do
								if type(by) == "string" and type(bz) == "table" then
									local bA = {}
									for _, bB in _ip(bz) do
										if type(bB) == "table" and bB.x and bB.y and bB.z then
											_tin(bA, _vn(_tn(bB.x) or 0, _tn(bB.y) or 0, _tn(bB.z) or 0))
										end
									end
									if #bA > 0 then
										bx[by] = bA
									end
								end
							end
							bu.MobFSM.mobSpots = bx
						end
						function F.saveMobSpots()
							local bw = {}
							for bx, by in _pr(bu.MobFSM.mobSpots) do
								local bz = {}
								for _, v in _ip(by) do
									_tin(bz, { x = _mf(v.X * 10) / 10, y = _mf(v.Y * 10) / 10, z = _mf(v.Z * 10) / 10 })
								end
								bw[bx] = bz
							end
							U.writeJsonFile(D.SAVE_FILES.MobSpots, bw)
						end
						function F.recordMobSpot(bw, bx)
							if type(bw) ~= "string" or #bw == 0 or _tf(bx) ~= "Vector3" then
								return
							end
							local by = bu.MobFSM.mobSpots[bw] or {}
							bu.MobFSM.mobSpots[bw] = by
							for _, bz in _ip(by) do
								if (bz - bx).Magnitude < 80 then
									return
								end
							end
							if #by >= 8 then
								return
							end
							_tin(by, bx)
							if os.clock() - bu.MobFSM.lastSpotSaveAt > 10 then
								bu.MobFSM.lastSpotSaveAt = os.clock()
								F.saveMobSpots()
							end
						end
						local function bw()
							local bx = {}
							if not U.getFlag("FarmForItems", _F) then
								return bx
							end
							local by = U.splitCsv(U.getFlag("ItemDropPicks", ""))
							for _, bz in _ip(by) do
								for bA, bB in _pr(D.ITEM_DROP_SOURCES) do
									if _sfi(_slw(bA), _slw(bz), 1, _T) then
										for _, bC in _ip(bB) do
											bx[_slw(bC)] = _T
										end
									end
								end
							end
							return bx
						end
						local function bx(by, bz)
							if not C.isMobAlive(by) then
								return _F
							end
							local bA = F.getMobLabel(by)
							local lp = U.getLocalPlayer()
							local bB = U.getFlag("SkipOthersMobs", _T)
							if bB and lp then
								local bC = U.safeGetAttribute(by, "LastAttacker", nil)
								if bC ~= nil and bC ~= lp.Name and bC ~= lp.UserId then
									return _F
								end
							end
							local bC = bw()
							if next(bC) ~= nil then
								return bC[_slw(bA)] == _T
							end
							if U.getFlag("OnlySelectedMobs", _F) then
								local bD = _ts(U.getFlag("MobNames", "") or "")
								if #bD > 0 and bD ~= "None" and bA ~= bD then
									return _F
								end
							end
							if not bz and U.safeGetAttribute(by, "Boss", _F) == _T then
								return _F
							end
							return _T
						end
						function F.selectMobTarget()
							local by = bu.MobFSM
							local bz = U.getRoot()
							if not bz then
								return nil
							end
							local bA = U.getFlag("MobOrder", "Nearest")
							local bB = (bA == "Bosses First")
							if by.target and by.target.Parent and bx(by.target, bB) and os.clock() < by.lockUntil then
								return by.target
							end
							local bC = nil
							local bD = nil
							for _, bE in _ip(F.listMobs(bB, _F)) do
								local bF = U.safeFindFirstChild(bE, "HumanoidRootPart", _F)
								if bF and bx(bE, bB) then
									F.recordMobSpot(F.getMobLabel(bE), bF.Position)
									local bG = (bF.Position - bz.Position).Magnitude
									local hp = C.getModelHealth(bE)
									local bH = U.safeGetAttribute(bE, "Boss", _F) == _T
									local bI
									if bA == "Bosses First" then
										bI = (bH and 0 or 1000000) + bG
									elseif bA == "Lowest Health" then
										bI = hp + bG * 0.01
									elseif bA == "Highest Health" then
										bI = -hp + bG * 0.01
									else
										bI = bG
									end
									if bD == nil or bI < bD then
										bD = bI
										bC = bE
									end
								end
							end
							if bC and by.target ~= bC then
								if by.target and not C.isMobAlive(by.target) then
									by.kills += 1
								end
								by.target = bC
								by.lockUntil = os.clock() + 4.0
							elseif not bC and by.target and not C.isMobAlive(by.target) then
								by.kills += 1
								by.target = nil
							end
							return bC
						end
						function F.stepMobFarm(by)
							local bz = by or U.getFlag("MobFarm", _F)
							local bA = bu.MobFSM
							if not bz then
								if bA.phase ~= "IDLE" then
									bA.phase = "IDLE"
									bA.status = "Idle"
									bA.target = nil
									U.releaseOwnership("MobFarm")
								end
								return _F
							end
							local bB = os.clock()
							if not by and (bB - bA.lastStepAt < 0.1) then
								return _T
							end
							bA.lastStepAt = bB
							if not U.isAlive() then
								bA.phase = "RESPAWNING"
								bA.status = "Waiting for character"
								U.clearAnchor()
								return _F
							end
							if
								U.getFlag("FarmAutoHeal", _F)
								and U.getHealthPct() <= (_tn(U.getFlag("FarmHealAtPct", 30)) or 30)
							then
								bA.phase = "HEALING"
								bA.status = "Healing up"
								U.setStatus("Healing up")
								local bC = U.getRoot()
								if bC then
									U.setAnchor(bC.CFrame * _cf(0, 60, 0), "Heal")
								end
								return _T
							end
							if not U.claimOwnership("MobFarm") then
								return _F
							end
							local bC = F.selectMobTarget()
							if bC then
								local bD = U.safeFindFirstChild(bC, "HumanoidRootPart", _F)
								if bD then
									local bE = C.getFarmTacticalCFrame(bD)
									bA.phase = "FIGHTING"
									bA.status = "Fighting " .. F.getMobLabel(bC)
									U.setStatus(bA.status)
									U.setAnchor(bE, "MobFarm")
									U.moveRootSmooth(bE)
									C.performAttack(bC)
									return _T
								end
							end
							U.clearAnchor()
							if U.getFlag("FarmPatrolSpots", _T) then
								local bD = _ts(U.getFlag("MobNames", "") or "")
								local bE = (#bD > 0 and bD ~= "None") and bA.mobSpots[bD] or nil
								if bE and #bE > 0 then
									bA.spotIndex = ((bA.spotIndex - 1) % #bE) + 1
									local bF = bE[bA.spotIndex]
									bA.spotIndex = (bA.spotIndex % #bE) + 1
									bA.phase = "PATROLLING"
									bA.status = "Checking spawn spot for " .. bD
									U.moveRootSmooth(_cf(bF + _vn(0, 8, 0)))
									return _T
								end
							end
							bA.phase = "SEARCHING"
							bA.status = "Searching for mobs"
							return _F
						end
						function F.restoreFrozenMobs()
							for by, bz in _pr(bu.FrozenMobs) do
								if _tf(by) == "Instance" and by.Parent and by:IsA("BasePart") then
									_pc(function()
										by.Anchored = bz
									end)
								end
							end
							table.clear(bu.FrozenMobs)
						end
						function F.stepFreezeMobs()
							if not U.getFlag("FreezeMobs", _F) then
								if next(bu.FrozenMobs) ~= nil then
									F.restoreFrozenMobs()
								end
								return
							end
							for _, by in _ip(F.listMobs(_F, _T)) do
								local bz = U.safeFindFirstChild(by, "HumanoidRootPart", _F)
								if bz and bz:IsA("BasePart") then
									if bu.FrozenMobs[bz] == nil then
										bu.FrozenMobs[bz] = bz.Anchored
									end
									_pc(function()
										bz.Anchored = _T
									end)
									U.safeZeroVelocity(bz)
								end
							end
						end
						if bq and type(bq.AddGroupbox) == "function" then
							local by = bq:AddGroupbox("Mob Combat & Drops", "sliders")
							local bz = by:AddLabel("Mob Kills: 0 | State: Idle")
							bt.UI.MobStatsLabel = bz
							if U.hasControl("MobOrder") then
								by:AddDropdown("MobOrder", {
									Text = "Mob Target Order",
									Values = D.MOB_ORDER_MODES,
									Default = a_.MobOrder,
									Callback = function(bA)
										a_.MobOrder = _ts(bA or "Nearest")
									end,
								})
							end
							if U.hasControl("FarmPosition") then
								by:AddDropdown("FarmPosition", {
									Text = "Farm Position",
									Values = D.FARM_STANCES,
									Default = a_.FarmPosition,
									Callback = function(bA)
										a_.FarmPosition = _ts(bA or "Above")
									end,
								})
							end
							if U.hasControl("FarmSkills") then
								by:AddToggle("FarmSkills", {
									Text = "Auto Use Skills",
									Description = "Presses your skills while fighting",
									Default = a_.FarmSkills,
									Callback = function(bA)
										a_.FarmSkills = bA and _T or _F
									end,
								})
							end
							if U.hasControl("FarmSkillKeys") then
								by:AddInput("FarmSkillKeys", {
									Text = "Skill Keys",
									Placeholder = "Z, X, C, V",
									Default = a_.FarmSkillKeys,
									Callback = function(bA)
										a_.FarmSkillKeys = _ts(bA or "Z, X, C, V")
									end,
								})
							end
							if U.hasControl("FarmWeaponPick") then
								by:AddDropdown("FarmWeaponPick", {
									Text = "Weapon Choice",
									Values = { "Best Weapon", "Fists", "Katana", "Sword" },
									Default = a_.FarmWeaponPick,
									Callback = function(bA)
										a_.FarmWeaponPick = _ts(bA or "Best Weapon")
									end,
								})
							end
							if U.hasControl("AutoEquipWeapon") then
								by:AddToggle("AutoEquipWeapon", {
									Text = "Auto Equip Weapon",
									Default = a_.AutoEquipWeapon,
									Callback = function(bA)
										a_.AutoEquipWeapon = bA and _T or _F
									end,
								})
							end
							if U.hasControl("FarmForItems") then
								by:AddToggle("FarmForItems", {
									Text = "Farm For Items",
									Description = "Targets mobs that drop your selected items",
									Default = a_.FarmForItems,
									Callback = function(bA)
										a_.FarmForItems = bA and _T or _F
									end,
								})
							end
							if U.hasControl("ItemDropPicks") then
								by:AddInput("ItemDropPicks", {
									Text = "Wanted Item Drops",
									Placeholder = "Frost Fang Fang, Nen Crystal",
									Default = a_.ItemDropPicks,
									Callback = function(bA)
										a_.ItemDropPicks = _ts(bA or "")
									end,
								})
							end
							if U.hasControl("FarmInstaKill") then
								by:AddToggle("FarmInstaKill", {
									Text = "Insta-Kill Low HP",
									Description = "Finishes network-owned mobs below threshold",
									Default = a_.FarmInstaKill,
									Callback = function(bA)
										a_.FarmInstaKill = bA and _T or _F
									end,
								})
							end
							if U.hasControl("FarmInstaKillPct") then
								by:AddSlider("FarmInstaKillPct", {
									Text = "Insta-Kill Threshold (%)",
									Default = a_.FarmInstaKillPct,
									Min = 5,
									Max = 60,
									Decimals = 0,
									Callback = function(bA)
										a_.FarmInstaKillPct = _tn(bA) or 25
									end,
								})
							end
							if U.hasControl("FarmPatrolSpots") then
								by:AddToggle("FarmPatrolSpots", {
									Text = "Patrol Cached Mob Spots",
									Default = a_.FarmPatrolSpots,
									Callback = function(bA)
										a_.FarmPatrolSpots = bA and _T or _F
									end,
								})
							end
							if U.hasControl("FarmAutoHeal") then
								by:AddToggle("FarmAutoHeal", {
									Text = "Auto Retreat & Heal",
									Default = a_.FarmAutoHeal,
									Callback = function(bA)
										a_.FarmAutoHeal = bA and _T or _F
									end,
								})
							end
							if U.hasControl("FarmHealAtPct") then
								by:AddSlider("FarmHealAtPct", {
									Text = "Heal Below HP (%)",
									Default = a_.FarmHealAtPct,
									Min = 10,
									Max = 75,
									Decimals = 0,
									Callback = function(bA)
										a_.FarmHealAtPct = _tn(bA) or 30
									end,
								})
							end
							by:AddButton({
								Text = "Save Mob Spots Now",
								Callback = function()
									F.saveMobSpots()
									local bA = 0
									for _, bB in _pr(bu.MobFSM.mobSpots) do
										bA += #bB
									end
									U.notify("Mob Spots", _sf("Saved %d discovered mob spots", bA), 3)
								end,
							})
						end
					end
					do
						local U = bt.Utils
						local D = bt.Data
						local C = bt.Combat
						local F = bt.Farm
						local B = bt.Bosses
						local bu = bt.Runtime
						function B.loadSnipeConfig()
							local bw = U.readJsonFile(D.SAVE_FILES.Snipe)
							if type(bw) == "table" then
								if type(bw.targets) == "table" then
									bu.BossFSM.snipeTargets = bw.targets
								elseif type(bw.list) == "string" then
									a_.SnipeBossList = bw.list
								end
							end
						end
						function B.saveSnipeConfig()
							local bw = U.splitCsv(U.getFlag("SnipeBossList", ""))
							local bx = {}
							for _, by in _ip(bw) do
								bx[_slw(by)] = _T
							end
							bu.BossFSM.snipeTargets = bx
							U.writeJsonFile(
								D.SAVE_FILES.Snipe,
								{ list = U.getFlag("SnipeBossList", ""), targets = bx, updatedAt = os.time() }
							)
						end
						function B.loadBossLands()
							local bw = U.readJsonFile(D.SAVE_FILES.BossLands)
							if type(bw) == "table" then
								bu.BossFSM.bossLands = bw
							end
						end
						function B.saveBossLands()
							U.writeJsonFile(D.SAVE_FILES.BossLands, bu.BossFSM.bossLands)
						end
						function B.watchBossModel(bw)
							if not bw or bu.BossFSM.watchedBosses[bw] then
								return
							end
							bu.BossFSM.watchedBosses[bw] = _T
							local bx = F.getMobLabel(bw)
							local by = bw:GetAttributeChangedSignal("Health"):Connect(function()
								local hp = C.getModelHealth(bw)
								if hp <= 0 and bu.BossFSM.watchedBosses[bw] then
									bu.BossFSM.watchedBosses[bw] = _F
									bu.BossFSM.kills += 1
									bu.BossFSM.bossLands[bx] = (bu.BossFSM.bossLands[bx] or 0) + 1
									B.saveBossLands()
								end
							end)
							local bz = bw.AncestryChanged:Connect(function(_, bA)
								if bA == nil then
									bu.BossFSM.watchedBosses[bw] = nil
								end
							end)
							U.trackTempConn(by)
							U.trackTempConn(bz)
						end
						function B.findActiveBosses(bw, bx)
							local by = {}
							local q = _slw(_ts(bw or ""))
							local bz = U.getFlag("SnipeAllBosses", _T)
							local bA = U.splitCsv(U.getFlag("SnipeBossList", ""))
							for _, bB in _ip(F.listMobs(_T, _F)) do
								if U.safeGetAttribute(bB, "Boss", _F) == _T and C.isMobAlive(bB) then
									B.watchBossModel(bB)
									local bC = F.getMobLabel(bB)
									local bD = _T
									if #q > 0 and q ~= "all" and not _sfi(_slw(bC), q, 1, _T) then
										bD = _F
									elseif bx and not bz and #bA > 0 then
										bD = _F
										for _, bE in _ip(bA) do
											if _sfi(_slw(bC), _slw(bE), 1, _T) then
												bD = _T
												break
											end
										end
									end
									if bD then
										_tin(by, bB)
									end
								end
							end
							return by
						end
						function B.selectNearestBoss(bw, bx)
							local by = U.getRoot()
							if not by then
								return nil
							end
							local bz = B.findActiveBosses(bw, bx)
							local bA = nil
							local bB = nil
							local bC = U.getFlag("BossOrder", "Nearest")
							for _, bD in _ip(bz) do
								local r = U.safeFindFirstChild(bD, "HumanoidRootPart", _F)
								if r then
									local d = (r.Position - by.Position).Magnitude
									local hp = C.getModelHealth(bD)
									local sc = (bC == "Lowest Health") and hp or d
									if bB == nil or sc < bB then
										bB = sc
										bA = bD
									end
								end
							end
							return bA
						end
						function B.getChestOwnerName(bw)
							if not bw then
								return nil
							end
							local lp = U.getLocalPlayer()
							local bx = U.safeGetAttribute(bw, "Owner", nil)
							if lp and bx ~= nil and bx == lp.UserId then
								return lp.Name
							end
							local by = U.safeGetAttribute(bw, "OwnerName", nil)
							if type(by) == "string" and #by > 0 then
								return by
							end
							local bz = _ts(U.safeGetAttribute(bw, "ChestLabel", "") or "")
							return bz:match("^(.+)'s Chest$")
						end
						function B.isChestEligible(bw)
							if not bw or not bw.Parent then
								return _F
							end
							if U.safeGetAttribute(bw, "OpenedChest", _F) == _T then
								return _F
							end
							if bu.BossFSM.lootedChests[bw] then
								return _F
							end
							local lp = U.getLocalPlayer()
							local bx = U.safeGetAttribute(bw, "Owner", nil)
							if bx ~= nil and lp and bx ~= lp.UserId then
								return _F
							end
							local by = B.getChestOwnerName(bw)
							if by and lp and by ~= lp.Name then
								return _F
							end
							return _T
						end
						function B.lootNearbyBossChests()
							if not U.getFlag("LootBossChests", _T) then
								return _F
							end
							local bw = U.safeFindFirstChild(workspace, "World", _F)
							local bx = bw and U.safeFindFirstChild(bw, "Chests", _F)
							if not bx then
								return _F
							end
							for _, by in _ip(bx:GetChildren()) do
								if B.isChestEligible(by) then
									bu.BossFSM.lootedChests[by] = _T
									bu.BossFSM.status = "Looting your boss chest"
									U.setStatus("Looting your boss chest")
									local cf = U.getCFrameOf(by)
									if cf then
										U.moveRootSmooth(cf * _cf(0, 3, -5))
									end
									U.triggerInteractable(by)
									U.fireServiceEvent("ChestService", "TakeAll", _F, by)
									U.fireServiceEvent("ChestService", "OpenChest", _F, by)
									bu.BossFSM.chestsLooted += 1
									return _T
								end
							end
							return _F
						end
						function B.stepBossFarm(bw)
							local bx = bw or U.getFlag("BossFarm", _F)
							local by = bu.BossFSM
							if not bx then
								if by.phase == "BOSS_FARM" then
									by.phase = "IDLE"
									by.status = "Idle"
									U.releaseOwnership("BossFarm")
								end
								return _F
							end
							local bz = os.clock()
							if not bw and (bz - by.lastStepAt < 0.1) then
								return _T
							end
							by.lastStepAt = bz
							if not U.isAlive() then
								U.clearAnchor()
								return _F
							end
							if not U.claimOwnership("BossFarm") then
								return _F
							end
							local bA = B.selectNearestBoss("", _F)
							if bA then
								local bB = U.safeFindFirstChild(bA, "HumanoidRootPart", _F)
								if bB then
									local cf = C.getFarmTacticalCFrame(bB)
									by.phase = "BOSS_FARM"
									by.target = bA
									by.status = "Boss: " .. F.getMobLabel(bA)
									U.setStatus(by.status)
									U.setAnchor(cf, "BossFarm")
									U.moveRootSmooth(cf)
									C.performAttack(bA)
									return _T
								end
							end
							if B.lootNearbyBossChests() then
								return _T
							end
							U.clearAnchor()
							by.target = nil
							by.status = "Waiting for boss"
							return _F
						end
						function B.stepBossSniper(bw)
							local bx = bw or U.getFlag("BossSniper", _F)
							local by = bu.BossFSM
							if not bx then
								if by.phase == "BOSS_SNIPE" then
									by.phase = "IDLE"
									U.releaseOwnership("BossSniper")
								end
								return _F
							end
							local bz = os.clock()
							if not bw and (bz - by.lastSnipeAt < 0.25) then
								return _T
							end
							by.lastSnipeAt = bz
							if not U.isAlive() then
								U.clearAnchor()
								return _F
							end
							if not U.claimOwnership("BossSniper") then
								return _F
							end
							local bA = B.selectNearestBoss("", _T)
							if bA then
								local bB = U.safeFindFirstChild(bA, "HumanoidRootPart", _F)
								if bB then
									local cf = C.getFarmTacticalCFrame(bB)
									by.phase = "BOSS_SNIPE"
									by.target = bA
									by.status = "Sniping " .. F.getMobLabel(bA)
									U.setStatus(by.status)
									U.setAnchor(cf, "BossSniper")
									U.moveRootSmooth(cf)
									C.performAttack(bA)
									return _T
								end
							end
							if B.lootNearbyBossChests() then
								return _T
							end
							U.clearAnchor()
							return _F
						end
						function B.talkToNodeMaster(bw)
							if not bw then
								return _F
							end
							local cf = U.getCFrameOf(bw)
							if cf then
								U.moveRootSmooth(cf * _cf(0, 0, -4))
							end
							U.triggerInteractable(bw)
							U.fireServiceEvent("NenService", "record_wizard_talk", _F, bw)
							U.fireServiceEvent("NenService", "open_aura_node", _F, bw)
							if not bu.BossFSM.wizardTalked then
								bu.BossFSM.wizardTalked = _T
								U.notify("Node Master", "Talked to the Node Master", 4)
							end
							return _T
						end
						function B.stepWorldEvents(bw)
							local bx = bw or U.getFlag("WorldEvents", _F)
							local by = bu.BossFSM
							if not bx then
								return _F
							end
							local bz = os.clock()
							if not bw and (bz - by.lastEventAt < 0.8) then
								return _T
							end
							by.lastEventAt = bz
							if not U.isAlive() then
								return _F
							end
							if U.safeGetAttribute(workspace, "FrostFangAlive", _F) == _T then
								local bA = U.safeGetAttribute(workspace, "FrostFangSpawnPosition", nil)
								if _tf(bA) == "Vector3" then
									by.status = "World Event: Frost Fang"
									U.moveRootSmooth(_cf(bA + _vn(0, 8, 0)))
								end
								U.fireNamedRemote("EventFrostFang", _F)
								local ff = B.selectNearestBoss("Frost Fang", _F)
								if ff then
									local r = U.safeFindFirstChild(ff, "HumanoidRootPart", _F)
									if r then
										local cf = C.getFarmTacticalCFrame(r)
										U.setAnchor(cf, "WorldEvent")
										U.moveRootSmooth(cf)
										C.performAttack(ff)
									end
								end
								return _T
							end
							local bA = U.safeFindFirstChild(workspace, "World", _F)
							local bB = bA and U.safeFindFirstChild(bA, "Nen", _F)
							local bC = bB and U.safeFindFirstChild(bB, "current_wizard", _F)
							if bC then
								by.status = "World Event: Node Master"
								B.talkToNodeMaster(bC)
								U.fireNamedRemote("EventNodeMaster", _F)
								return _T
							else
								by.wizardTalked = _F
							end
							local bD = U.safeGetAttribute(workspace, "BlackMerchantPosition", nil)
							if _tf(bD) == "Vector3" and U.getFlag("AutoVisitBlackMerchant", _F) then
								U.moveRootSmooth(_cf(bD + _vn(0, 4, 0)))
								return _T
							end
							return _F
						end
						function B.stepGladiator()
							if not U.getFlag("GladiatorBattles", _F) then
								return
							end
							local bw = os.clock()
							if bw - bu.BossFSM.lastGladiatorAt < 1.5 then
								return
							end
							bu.BossFSM.lastGladiatorAt = bw
							local ok, bx = U.invokeServiceFunc("GladiatorService", "GetCall", _F)
							if ok and type(bx) == "table" and bx.EventId ~= nil then
								if bu.BossFSM.gladiatorAnsweredId ~= bx.EventId then
									bu.BossFSM.gladiatorAnsweredId = bx.EventId
									U.fireServiceEvent("GladiatorService", "rESPOND", _F, bx.EventId, _T)
								end
							end
							U.fireServiceEvent("GladiatorService", "Join", _F)
							U.fireNamedRemote("EventGladiator", _F)
						end
						if bq and type(bq.AddGroupbox) == "function" then
							local bw = bq:AddGroupbox("Boss Sniper & Events", "target")
							local bx = bw:AddLabel("Boss Kills: 0 | Chests: 0")
							bt.UI.BossStatsLabel = bx
							if U.hasControl("BossOrder") then
								bw:AddDropdown("BossOrder", {
									Text = "Boss Target Priority",
									Values = { "Nearest", "Lowest Health" },
									Default = a_.BossOrder,
									Callback = function(by)
										a_.BossOrder = _ts(by or "Nearest")
									end,
								})
							end
							if U.hasControl("SnipeAllBosses") then
								bw:AddToggle("SnipeAllBosses", {
									Text = "Snipe All Bosses",
									Default = a_.SnipeAllBosses,
									Callback = function(by)
										a_.SnipeAllBosses = by and _T or _F
									end,
								})
							end
							if U.hasControl("SnipeBossList") then
								bw:AddInput("SnipeBossList", {
									Text = "Snipe Boss Filter",
									Placeholder = "Frost Fang, Phantom Raider",
									Default = a_.SnipeBossList,
									Callback = function(by)
										a_.SnipeBossList = _ts(by or "")
										B.saveSnipeConfig()
									end,
								})
							end
							bw:AddButton({
								Text = "Loot Nearby Boss Chests",
								Callback = function()
									local ok = B.lootNearbyBossChests()
									U.notify(
										"Boss Chests",
										ok and "Looted available boss chest" or "No eligible boss chests nearby",
										3
									)
								end,
							})
							bw:AddButton({
								Text = "Teleport To Black Merchant",
								Callback = function()
									local by = U.safeGetAttribute(workspace, "BlackMerchantPosition", nil)
									if _tf(by) == "Vector3" then
										U.moveRootSmooth(_cf(by + _vn(0, 4, 0)))
									elseif _tf(by) == "CFrame" then
										U.moveRootSmooth(by * _cf(0, 4, 0))
									else
										U.notify("Black Merchant", "Black Merchant is not spawned right now", 3)
									end
								end,
							})
						end
					end
					do
						local U = bt.Utils
						local D = bt.Data
						local C = bt.Combat
						local F = bt.Farm
						local Q = bt.Quests
						local bu = bt.Runtime
						function Q.getActiveQuestsMap()
							local bw = {}
							local bx = U.getCharacterData()
							local by = bx and U.safeFindFirstChild(bx, "ActiveQuests", _F)
							if not by then
								return bw
							end
							for _, bz in _ip(by:GetChildren()) do
								bw[bz.Name] = {
									inst = bz,
									stage = _tn(U.safeGetAttribute(bz, "stage", 1)) or 1,
									progress = _tn(U.safeGetAttribute(bz, "Progress", nil)) or _tn(
										U.safeGetAttribute(bz, "urgacYvtiatcuu", nil)
									) or 0,
								}
							end
							return bw
						end
						function Q.getCompletedQuestsMap()
							local bw = {}
							local bx = U.getCharacterData()
							local by = bx and U.safeFindFirstChild(bx, "CompletedQuests", _F)
							if not by then
								return bw
							end
							for _, bz in _ip(by:GetChildren()) do
								bw[bz.Name] = _T
							end
							return bw
						end
						function Q.loadQuestMetadata()
							if next(bu.QuestFSM.knownQuestMeta) ~= nil then
								return bu.QuestFSM.knownQuestMeta
							end
							local bw = bd and U.safeFindFirstChild(bd, "Modules", _F)
							local qc = bw and U.safeFindFirstChild(bw, "QuestContents", _F)
							if qc and qc:IsA("ModuleScript") then
								local ok, bx = _pc(require, qc)
								if ok and type(bx) == "table" then
									bu.QuestFSM.knownQuestMeta = bx
								end
							end
							return bu.QuestFSM.knownQuestMeta
						end
						function Q.getHunterExamSchedule()
							local bw = bd and U.safeFindFirstChild(bd, "Shared", _F)
							local bx = bw and U.safeFindFirstChild(bw, "Data", _F)
							local by = bx and U.safeFindFirstChild(bx, "HunterExamSchedule", _F)
							if by and by:IsA("ModuleScript") then
								local ok, bz = _pc(require, by)
								if ok and type(bz) == "table" then
									return bz
								end
							end
							return nil
						end
						function Q.scanQuestBoards()
							local bw = {}
							local bx = U.safeFindFirstChild(workspace, "World", _F)
							local by = {
								U.safeFindFirstChild(workspace, "Quest Boards", _F),
								bx and U.safeFindFirstChild(bx, "Quest Boards", _F),
								bx and U.safeFindFirstChild(bx, "QuestBoards", _F),
							}
							local bz = {}
							for _, bA in _ip(by) do
								if bA then
									for _, bB in _ip(bA:GetChildren()) do
										if not bz[bB] then
											bz[bB] = _T
											local bC = _tn(U.safeGetAttribute(bB, "LevelRequirement", nil)) or 1
											local bD = _tn(U.safeGetAttribute(bB, "LevelMax", nil)) or 9999
											_tin(bw, { inst = bB, name = bB.Name, levelReq = bC, levelMax = bD })
										end
									end
								end
							end
							bu.QuestFSM.cachedBoards = bw
							return bw
						end
						function Q.getPlayerLevel()
							local lp = U.getLocalPlayer()
							local bw = U.getCharacterData()
							local bx = (bw and _tn(U.safeGetAttribute(bw, "Level", nil)))
								or (lp and _tn(U.safeGetAttribute(lp, "Level", nil)))
							if bx then
								return bx
							end
							local ls = lp and U.safeFindFirstChild(lp, "leaderstats", _F)
							local by = ls
								and (U.safeFindFirstChild(ls, "Level", _F) or U.safeFindFirstChild(ls, "Lvl", _F))
							if by and by:IsA("ValueBase") then
								return _tn(by.Value) or 1
							end
							return 1
						end
						function Q.findBestBoard()
							local bw = Q.scanQuestBoards()
							local bx = _slw(U.trim(U.getFlag("QuestPick", "")))
							local by = U.getFlag("QuestLevelGate", _T)
							local bz = Q.getPlayerLevel()
							local bA = nil
							local bB = -1
							for _, b in _ip(bw) do
								local bC = (#bx == 0) or _sfi(_slw(b.name), bx, 1, _T) ~= nil
								local bD = (not by) or (bz >= b.levelReq and bz <= b.levelMax)
								if bC and bD and b.levelReq >= bB then
									bB = b.levelReq
									bA = b
								end
							end
							return bA
						end
						function Q.finishActiveQuests()
							local bw = Q.loadQuestMetadata()
							local bx = Q.getActiveQuestsMap()
							local by = U.getFlag("QuestAutoClaim", _T)
							local bz = _F
							for bA, bB in _pr(bx) do
								local bC = bw[bA]
								if by then
									U.fireServiceEvent("QuestsService", "finish_last_stage", _F, bA)
									local bD = type(bC) == "table" and bC.STAGES
									if type(bD) ~= "table" or bB.stage >= #bD then
										U.fireServiceEvent("QuestsService", "collect", _F, bA)
									end
									bz = _T
								end
							end
							return bz
						end
						function Q.stepAutoQuest(bw)
							local bx = bw or U.getFlag("AutoQuest", _F)
							local by = bu.QuestFSM
							if not bx then
								if by.phase == "QUEST" then
									by.phase = "IDLE"
									by.status = "Idle"
									U.releaseOwnership("AutoQuest")
								end
								return _F
							end
							local bz = os.clock()
							if not bw and (bz - by.lastStepAt < 1.2) then
								return _T
							end
							by.lastStepAt = bz
							if not U.isAlive() then
								return _F
							end
							if not U.claimOwnership("AutoQuest") then
								return _F
							end
							by.phase = "QUEST"
							local bA = U.trim(U.getFlag("QuestPick", ""))
							if #bA > 0 then
								local bB, bC = U.invokeServiceFunc("StorylineBoardService", "GetByBoardName", _F, bA)
								if bB and type(bC) == "table" and bC.id then
									U.fireServiceEvent("StorylineBoardService", "claim", _F, bC.id)
								end
							end
							local bB, bC = U.invokeServiceFunc("StorylineBoardService", "GetBoard", _F)
							if bB and type(bC) == "table" then
								local bD = bC.Id or bC.id
								if bD then
									U.invokeServiceFunc("StorylineBoardService", "Claim", _F, bD)
									U.fireServiceEvent("StorylineBoardService", "claim", _F, bD)
								end
							end
							local bD = Q.findBestBoard()
							if bD and bD.inst then
								local bE = U.getCFrameOf(bD.inst)
								if bE then
									local bF = U.getRoot()
									if bF and (bE.Position - bF.Position).Magnitude > 14 then
										by.status = "Visiting Quest Board: " .. bD.name
										U.moveRootSmooth(bE * _cf(0, 2, -4))
									end
								end
								U.triggerInteractable(bD.inst)
							end
							U.fireServiceEvent("QuestsService", "AcceptQuest", _F)
							U.fireServiceEvent("QuestsService", "CompleteQuest", _F)
							if Q.finishActiveQuests() then
								by.completedCount += 1
							end
							by.status = "Running Board Quests"
							return _T
						end
						function Q.getExplorativePrompts(bw)
							local bx = {}
							if not bw then
								return bx
							end
							local by = U.safeFindFirstChild(bw, "NpcAnchor", _F)
							for _, bz in _ip(bw:GetDescendants()) do
								if bz:IsA("ProximityPrompt") and bz.Enabled then
									if not by or not bz:IsDescendantOf(by) then
										_tin(bx, bz)
									end
								end
							end
							return bx
						end
						function Q.handlePourPrompt(bw, bx)
							if not bx or not bx.Enabled then
								return _F
							end
							local by = Q.getActiveQuestsMap()[bw]
							local bz = by and by.progress or nil
							if type(bx.InputHoldBegin) == "function" then
								_pc(bx.InputHoldBegin, bx)
							end
							U.fireServiceEvent("ExplorativeQuestService", "SetPourHeld", _F, _T)
							local bA = os.clock()
							local bB = 0
							while
								U.getFlag("AutoSideQuests", _F)
								and bx.Parent
								and bx.Enabled
								and (os.clock() - bA) < 12
								and bB < 60
							do
								bB += 1
								if S.Unloaded or (a7 and a7.Unloaded) then
									break
								end
								_tkw(0.2)
								local bC = Q.getActiveQuestsMap()[bw]
								if bC and bz ~= nil and bC.progress ~= bz then
									break
								end
							end
							if type(bx.InputHoldEnd) == "function" then
								_pc(bx.InputHoldEnd, bx)
							end
							U.fireServiceEvent("ExplorativeQuestService", "SetPourHeld", _F, _F)
							return _T
						end
						function Q.stepSideQuests(bw)
							local bx = bw or U.getFlag("AutoSideQuests", _F)
							local by = bu.QuestFSM
							if not bx then
								return _F
							end
							local bz = os.clock()
							if not bw and (bz - by.lastSideAt < 1.8) then
								return _T
							end
							by.lastSideAt = bz
							if not U.isAlive() then
								return _F
							end
							if not U.claimOwnership("AutoSideQuests") then
								return _F
							end
							U.fireServiceEvent("ExplorativeQuestService", "Claim", _F)
							local bA = U.safeFindFirstChild(workspace, "GuideTargetAnchors", _F)
							if bA then
								for _, bB in _ip(bA:GetChildren()) do
									local cf = U.getCFrameOf(bB)
									if cf then
										U.moveRootSmooth(cf * _cf(0, 2, -3))
									end
									local bC = Q.getExplorativePrompts(bB)
									if #bC > 0 then
										for _, pr in _ip(bC) do
											if _sfi(_slw(pr.ActionText or pr.ObjectText or pr.Name), "pour", 1, _T) then
												Q.handlePourPrompt(bB.Name, pr)
											else
												U.triggerPrompt(pr, 1.2)
											end
										end
									else
										U.triggerInteractable(bB)
									end
									by.status = "Side Quest: " .. bB.Name
									U.releaseOwnership("AutoSideQuests")
									return _T
								end
							end
							U.releaseOwnership("AutoSideQuests")
							return _F
						end
						function Q.stepBoardChests()
							if not U.getFlag("AutoBoardChests", _F) then
								return
							end
							local bw = os.clock()
							if bw - bu.QuestFSM.lastBoardAt < 2.5 then
								return
							end
							bu.QuestFSM.lastBoardAt = bw
							U.fireServiceEvent("StorylineBoardService", "Claim", _F)
							for _, b in _ip(Q.scanQuestBoards()) do
								local bx = U.safeGetAttribute(b.inst, "Id", nil)
									or U.safeGetAttribute(b.inst, "id", nil)
								if bx then
									U.fireServiceEvent("StorylineBoardService", "claim", _F, bx)
								end
							end
						end
						function Q.bindMissionQueueListener()
							if bu.QuestFSM.queueBound then
								return
							end
							local bw = U.findKnitService("MissionQueueService")
							local bx = bw and U.safeFindFirstChild(bw, "RE", _F)
							local by = bx and U.safeFindFirstChild(bx, "QueueState", _F)
							if by and by:IsA("RemoteEvent") then
								bu.QuestFSM.queueBound = _T
								local bz = by.OnClientEvent:Connect(function(bA)
									bu.QuestFSM.missionStatus = _ts(bA or "")
									if bA == "Matched" or bA == "Teleporting" then
										bu.QuestFSM.missionQueued = _T
									elseif bA == "Left" then
										bu.QuestFSM.missionQueued = _F
									end
								end)
								U.trackTempConn(bz)
							end
						end
						function Q.isMissionNpcAlive(bw)
							if not bw or not bw.Parent then
								return _F
							end
							if U.safeGetAttribute(bw, "MissionNpc", _F) ~= _T then
								return _F
							end
							if C.getModelHealth(bw) <= 0 then
								return _F
							end
							if C.isMobKnockedOrDown(bw) then
								local pr = U.safeFindFirstChildWhichIsA(bw, "ProximityPrompt", _T)
								if pr and pr.Enabled then
									return _F
								end
							end
							return _T
						end
						function Q.findMissionNpc()
							local bw = U.getRoot()
							if not bw then
								return nil
							end
							local bx = nil
							local by = math.huge
							for _, bz in _ip(F.listMobs(_T, _T)) do
								if Q.isMissionNpcAlive(bz) then
									local r = U.safeFindFirstChild(bz, "HumanoidRootPart", _F)
									if r then
										local d = (r.Position - bw.Position).Magnitude
										if d < by then
											by = d
											bx = bz
										end
									end
								end
							end
							return bx
						end
						function Q.syncMissionPersistFile(bw)
							if bw then
								U.fsWrite(D.SAVE_FILES.AutoMissions, "active")
							elseif U.fsExists(D.SAVE_FILES.AutoMissions) then
								U.fsDelete(D.SAVE_FILES.AutoMissions)
							end
						end
						function Q.stepAutoMissions(bw)
							local bx = bw or U.getFlag("AutoMissions", _F)
							local by = bu.QuestFSM
							if not bx then
								if by.missionQueued and not by.missionInPlace then
									U.fireServiceEvent("MissionQueueService", "Leave", _F)
									by.missionQueued = _F
								end
								return _F
							end
							Q.bindMissionQueueListener()
							local bz = os.clock()
							if not bw and (bz - by.lastMissionAt < 0.25) then
								return _T
							end
							by.lastMissionAt = bz
							if not U.isAlive() then
								return _F
							end
							local bA = Q.findMissionNpc()
							if bA then
								by.missionInPlace = _T
								if not U.claimOwnership("AutoMissions") then
									return _F
								end
								local bB = U.safeFindFirstChild(bA, "HumanoidRootPart", _F)
								if bB then
									local cf = C.getFarmTacticalCFrame(bB)
									by.status = "Mission: " .. F.getMobLabel(bA)
									U.setAnchor(cf, "Mission")
									U.moveRootSmooth(cf)
									C.performAttack(bA)
									return _T
								end
							end
							by.missionInPlace = _F
							U.releaseOwnership("AutoMissions")
							if bz - by.lastBoardAt >= 2.5 then
								U.fireServiceEvent("MissionQueueService", "Queue", _F, "PvE")
								U.invokeServiceFunc("MissionQueueService", "Join", _F)
								by.missionQueued = _T
								by.status = "Queued for PvE Mission"
							end
							return _F
						end
						function Q.stepHunterExam()
							if not U.getFlag("AutoHunterExam", _F) then
								return
							end
							local bw = os.clock()
							if bw - bu.QuestFSM.lastExamAt < 3.0 then
								return
							end
							bu.QuestFSM.lastExamAt = bw
							Q.getHunterExamSchedule()
							U.fireServiceEvent("HunterExamCallService", "Join", _F)
							U.fireNamedRemote("EventHunterExam", _F)
						end
						if br and type(br.AddGroupbox) == "function" then
							local bw = br:AddGroupbox("Quest Controls & Telemetry", "compass")
							local bx = bw:AddLabel("Quest Status: Idle")
							bt.UI.QuestStatusLabel = bx
							if U.hasControl("QuestOnlySelected") then
								bw:AddToggle("QuestOnlySelected", {
									Text = "Only Selected Quests",
									Default = a_.QuestOnlySelected,
									Callback = function(by)
										a_.QuestOnlySelected = by and _T or _F
									end,
								})
							end
							if U.hasControl("QuestRepeat") then
								bw:AddToggle("QuestRepeat", {
									Text = "Repeat Completed Quests",
									Default = a_.QuestRepeat,
									Callback = function(by)
										a_.QuestRepeat = by and _T or _F
									end,
								})
							end
							if U.hasControl("QuestAutoClaim") then
								bw:AddToggle("QuestAutoClaim", {
									Text = "Auto Finish & Collect",
									Default = a_.QuestAutoClaim,
									Callback = function(by)
										a_.QuestAutoClaim = by and _T or _F
									end,
								})
							end
							if U.hasControl("QuestLevelGate") then
								bw:AddToggle("QuestLevelGate", {
									Text = "Respect Board Level Req",
									Default = a_.QuestLevelGate,
									Callback = function(by)
										a_.QuestLevelGate = by and _T or _F
									end,
								})
							end
							bw:AddButton({
								Text = "Refresh Quest Boards",
								Callback = function()
									local by = Q.scanQuestBoards()
									U.notify("Quest Boards", _sf("Found %d quest boards in workspace", #by), 3)
								end,
							})
							bw:AddButton({
								Text = "Finish Active Quests Now",
								Callback = function()
									local ok = Q.finishActiveQuests()
									U.notify(
										"Quests",
										ok and "Requested finish/collect for active quests" or "No active quests found",
										3
									)
								end,
							})
						end
					end
					do
						local U = bt.Utils
						local D = bt.Data
						local C = bt.Combat
						local R = bt.Raid
						local bu = bt.Runtime
						function R.getRaidRunObj()
							return U.safeFindFirstChild(workspace, "RaidRun", _F)
								or (bd and U.safeFindFirstChild(bd, "RaidRun", _F))
						end
						function R.inRaidTower()
							local bw = R.getRaidRunObj()
							if bw then
								return _T
							end
							for _, bx in _ip(workspace:GetChildren()) do
								if bx:IsA("Model") and U.safeGetAttribute(bx, "RaidEnemy", _F) == _T then
									return _T
								end
							end
							return _F
						end
						function R.listRaidEnemies()
							local bw = {}
							for _, bx in _ip(workspace:GetChildren()) do
								if bx:IsA("Model") and U.safeGetAttribute(bx, "RaidEnemy", _F) == _T then
									if C.isMobAlive(bx) and U.safeFindFirstChild(bx, "HumanoidRootPart", _F) then
										_tin(bw, bx)
									end
								end
							end
							return bw
						end
						function R.scoreRaidCard(bw)
							local bx = D.RAID_CARD_WEIGHTS[U.getFlag("RaidCardPriority", "Balanced")]
								or D.RAID_CARD_WEIGHTS.Balanced
							local by = 0
							local bz = {}
							if type(bw) == "table" then
								for _, k in _ip({
									"Name",
									"name",
									"Title",
									"Description",
									"Desc",
									"Rarity",
									"Stat",
									"Type",
									"Id",
									"C",
								}) do
									if bw[k] ~= nil then
										_tin(bz, _ts(bw[k]))
									end
								end
							else
								_tin(bz, _ts(bw))
							end
							local bA = _slw(_tcc(bz, " "))
							for kw, w in _pr(bx) do
								if _sfi(bA, kw, 1, _T) then
									by += w
								end
							end
							return by
						end
						function R.extractCardsList(bw)
							if type(bw) ~= "table" then
								return {}
							end
							if type(bw.Cards) == "table" then
								return bw.Cards
							end
							if type(bw.cards) == "table" then
								return bw.cards
							end
							return bw
						end
						function R.pickBestRaidCard(bw)
							local bx = R.extractCardsList(bw)
							if #bx == 0 then
								return _F
							end
							local by = 1
							local bz = -math.huge
							local bA = bx[1]
							for i, bB in _ip(bx) do
								local sc = R.scoreRaidCard(bB)
								if sc > bz then
									bz = sc
									by = i
									bA = bB
								end
							end
							local bB = (type(bA) == "table" and (bA.Id or bA.Name or bA.C)) or bA or by
							U.fireServiceEvent("RaidEntryService", "PickCard", _F, bB)
							bu.RaidFSM.cardsPicked += 1
							return _T
						end
						function R.formatRaidSummary(bw)
							if type(bw) ~= "table" then
								return "Climb ended"
							end
							local bx = _ts(bw.Floor or bu.RaidFSM.currentFloor or "?")
							local by = (bw.Reason == "Time") and "(time ran out)" or "failed"
							if bu.RaidFSM.leaving then
								by = "finished"
							end
							local bz = U.formatCommas(bw.Floors or bw.Floor or 0)
							local bA = U.formatCommas(bw.Tokens or 0)
							local bB = U.formatCommas(bw.Jenni or 0)
							local bC = U.formatCommas(bw.Exp or bw.EXP or 0)
							local bD = _tn(bw.Chests) or 0
							local bE = (bD > 0) and ("  Chests: " .. U.formatCommas(bD)) or ""
							return _sf(
								"Floor %s %s\nFloors climbed: %s  Raid Tokens: %s  Jenni: %s  EXP: %s%s",
								bx,
								by,
								bz,
								bA,
								bB,
								bC,
								bE
							)
						end
						function R.bindRaidRunEvents()
							if bu.RaidFSM.raidRunBound then
								return
							end
							local bw = R.getRaidRunObj()
							if not bw then
								return
							end
							local ev = U.safeFindFirstChild(bw, "Event", _F)
							if ev and ev:IsA("RemoteEvent") then
								bu.RaidFSM.raidRunBound = _T
								local lp = U.getLocalPlayer()
								bu.RaidFSM.startTokens = lp and _tn(U.safeGetAttribute(lp, "RaidTokens", 0)) or 0
								local c1 = ev.OnClientEvent:Connect(function(bx, by)
									if bx == "Cards" and type(by) == "table" then
										if U.getFlag("AutoPickCards", _F) then
											_tkd(0.6, function()
												if U.getFlag("AutoPickCards", _F) then
													R.pickBestRaidCard(by)
												end
											end)
										end
									elseif bx == "Failed" or bx == "Ended" then
										bu.RaidFSM.lastSummary = R.formatRaidSummary(by)
										local bz = U.getFlag("RaidKeep", "Continue")
										if bz == "Leave" then
											U.fireServiceEvent("RaidEntryService", "RaidLeave", _F)
										elseif bz == "Restart" then
											U.fireServiceEvent("RaidEntryService", "RaidRestart", _F)
										end
									end
								end)
								local c2 = bw:GetAttributeChangedSignal("Phase"):Connect(function()
									local bx = U.safeGetAttribute(bw, "Phase", "")
									local fl = _tn(U.safeGetAttribute(bw, "Floor", nil))
									if fl then
										bu.RaidFSM.currentFloor = fl
									end
									bu.RaidFSM.status = "Raid Phase: " .. _ts(bx)
								end)
								U.trackTempConn(c1)
								U.trackTempConn(c2)
							end
						end
						function R.stepAutoRaid(bw)
							local bx = bw or U.getFlag("AutoRaid", _F)
							local by = bu.RaidFSM
							if not bx then
								if by.phase == "RAIDING" then
									by.phase = "IDLE"
									U.releaseOwnership("AutoRaid")
								end
								return _F
							end
							R.bindRaidRunEvents()
							local bz = os.clock()
							if not bw and (bz - by.lastStepAt < 0.12) then
								return _T
							end
							by.lastStepAt = bz
							if not U.isAlive() then
								return _F
							end
							local bA = _tn(U.getFlag("RaidTarget", 25)) or 25
							if by.currentFloor > 0 and by.currentFloor >= bA then
								by.leaving = _T
								by.status = "Reached target floor " .. _ts(bA)
								U.fireServiceEvent("RaidEntryService", "RaidLeave", _F)
								U.clearAnchor()
								U.releaseOwnership("AutoRaid")
								return _F
							end
							if not U.claimOwnership("AutoRaid") then
								return _F
							end
							local bB = R.listRaidEnemies()
							local bC = U.getRoot()
							if #bB > 0 and bC then
								local bD = nil
								local bE = math.huge
								for _, e in _ip(bB) do
									local er = U.safeFindFirstChild(e, "HumanoidRootPart", _F)
									if er then
										local d = (er.Position - bC.Position).Magnitude
										if d < bE then
											bE = d
											bD = e
										end
									end
								end
								if bD then
									local er = U.safeFindFirstChild(bD, "HumanoidRootPart", _F)
									local cf = C.getFarmTacticalCFrame(er)
									by.phase = "RAIDING"
									by.status = _sf("Floor %d | Fighting Raid Enemy", by.currentFloor)
									U.setStatus(by.status)
									U.setAnchor(cf, "Raid")
									U.moveRootSmooth(cf)
									C.performAttack(bD)
									return _T
								end
							end
							U.clearAnchor()
							if U.getFlag("AutoSkip", _F) and R.inRaidTower() then
								U.fireServiceEvent("RaidEntryService", "RaidSkip", _F)
								by.status = "Skipping Raid Floor"
							end
							return _F
						end
						function R.stepAutoEnterTower()
							if not U.getFlag("AutoEnterTower", _F) then
								return
							end
							local bw = os.clock()
							if bw - bu.RaidFSM.lastEnterAt < 3.0 then
								return
							end
							bu.RaidFSM.lastEnterAt = bw
							if R.inRaidTower() then
								if U.getFlag("RaidEnterOnly", _F) then
									U.safeSetValue("AutoEnterTower", _F)
								end
								return
							end
							local bx = U.safeFindFirstChild(workspace, "World", _F)
							local by = bx and U.safeFindFirstChild(bx, "BetterDialogNpcs", _F)
							local bz = by and U.safeFindFirstChild(by, "Raids", _F)
							if bz then
								local bA = U.getCFrameOf(bz)
								if bA then
									U.moveRootSmooth(bA * _cf(0, 0, -4))
								end
								U.triggerInteractable(bz)
							end
							U.fireServiceEvent("RaidEntryService", "RaidEnter", _F)
						end
						function R.stepAutoPickCards()
							if not U.getFlag("AutoPickCards", _F) then
								return
							end
							local bw = os.clock()
							if bw - bu.RaidFSM.lastCardAt < 0.5 then
								return
							end
							bu.RaidFSM.lastCardAt = bw
							local bx = U.getPlayerGui()
							if not bx then
								return
							end
							local by = {}
							for _, bz in _ip(bx:GetDescendants()) do
								if bz:IsA("GuiButton") and bz.Visible and _sfi(bz.Name, "RaidCard", 1, _T) then
									_tin(by, { Name = bz.Name, Text = bz.Text })
								end
							end
							if #by > 0 then
								R.pickBestRaidCard(by)
							end
						end
						function R.refreshRaidShopOffer()
							local ok, bw = U.invokeServiceFunc("RaidShopService", "GetOffer", _F)
							if ok and type(bw) == "table" and type(bw.Items) == "table" then
								bu.RaidFSM.shopOffer = bw
								local bx = {}
								for _, by in _ip(bw.Items) do
									_tin(bx, _ts(by.Name or by.Id))
								end
								if #bx == 0 then
									_tin(bx, "None")
								end
								U.setOptionValues("RaidShopPick", bx)
								return bw
							end
							return nil
						end
						function R.buyRaidShopItem(bw)
							if type(bw) ~= "table" or bw.Id == nil then
								return _F
							end
							local ok, bx = U.invokeServiceFunc("RaidShopService", "Buy", _F, bw.Id)
							if ok and type(bx) == "table" and (bx.ok == _T or bx.Ok == _T) then
								U.notify(
									"Raid Shop",
									_sf("Bought %s for %s tokens", _ts(bw.Name), U.formatCommas(bw.Price or 0)),
									4
								)
								return _T
							end
							return _F
						end
						function R.stepRaidShopAuto()
							if not U.getFlag("RaidShopAuto", _F) then
								return
							end
							local bw = os.clock()
							if bw - bu.RaidFSM.lastShopAt < 3.0 then
								return
							end
							bu.RaidFSM.lastShopAt = bw
							local bx = U.trim(U.getFlag("RaidShopWant", ""))
							if #bx == 0 then
								local by = _ts(U.getFlag("RaidShopPick", "None") or "")
								if by ~= "None" then
									bx = by
								end
							end
							if #bx == 0 then
								return
							end
							local by = bu.RaidFSM.shopOffer or R.refreshRaidShopOffer()
							if by and type(by.Items) == "table" then
								local q = _slw(bx)
								for _, bz in _ip(by.Items) do
									if _sfi(_slw(_ts(bz.Name or "")), q, 1, _T) then
										R.buyRaidShopItem(bz)
										return
									end
								end
							end
							U.invokeServiceFunc("RaidShopService", "RaidShopOne", _F, bx)
						end
						if br and type(br.AddGroupbox) == "function" then
							local bw = br:AddGroupbox("Raid Cards & Shop", "sparkles")
							local bx = bw:AddLabel("Raid: Idle | Cards: 0")
							bt.UI.RaidStatusLabel = bx
							if U.hasControl("RaidCardPriority") then
								bw:AddDropdown("RaidCardPriority", {
									Text = "Card Priority Profile",
									Values = { "Balanced", "Offense First", "Survival First" },
									Default = a_.RaidCardPriority,
									Callback = function(by)
										a_.RaidCardPriority = _ts(by or "Balanced")
									end,
								})
							end
							if U.hasControl("RaidEnterOnly") then
								bw:AddToggle("RaidEnterOnly", {
									Text = "Stop Auto Enter After Entry",
									Default = a_.RaidEnterOnly,
									Callback = function(by)
										a_.RaidEnterOnly = by and _T or _F
									end,
								})
							end
							if U.hasControl("RaidShopPick") then
								bw:AddDropdown("RaidShopPick", {
									Text = "Raid Shop Offer",
									Values = { "None" },
									Default = a_.RaidShopPick,
									Callback = function(by)
										a_.RaidShopPick = _ts(by or "None")
									end,
								})
							end
							bw:AddButton({
								Text = "Refresh Raid Shop",
								Callback = function()
									local by = R.refreshRaidShopOffer()
									local bz = (by and type(by.Items) == "table") and #by.Items or 0
									U.notify("Raid Shop", _sf("Loaded %d items in current offer", bz), 3)
								end,
							})
							bw:AddButton({
								Text = "Teleport To Raids NPC",
								Callback = function()
									if R.inRaidTower() then
										U.notify("Raids", "You're in the tower already", 3)
										return
									end
									local by = U.safeFindFirstChild(workspace, "World", _F)
									local bz = by and U.safeFindFirstChild(by, "BetterDialogNpcs", _F)
									local bA = bz and U.safeFindFirstChild(bz, "Raids", _F)
									if bA then
										local cf = U.getCFrameOf(bA)
										if cf then
											U.moveRootSmooth(cf * _cf(0, 0, -6) * _ca(0, math.pi, 0))
										end
									else
										U.notify("Raids", "The Raids NPC isn't loaded", 3)
									end
								end,
							})
						end
					end
					do
						local U = bt.Utils
						local D = bt.Data
						local C = bt.Combat
						local B = bt.Bosses
						local L = bt.Life
						local bu = bt.Runtime
						function L.ensureFishingLesson()
							if not U.getFlag("FishAutoQuest", _T) then
								return
							end
							local bw = U.getCharacterData()
							local bx = bw and U.safeFindFirstChild(bw, "CompletedQuests", _F)
							if bx and U.safeFindFirstChild(bx, "FishingLesson", _F) then
								return
							end
							U.fireServiceEvent("QuestsService", "get_quest", _F, "FishingLesson", "yes")
						end
						function L.bindFishingRemote()
							local bw = U.findKnitService("FishingService")
							local re = bw and U.safeFindFirstChild(bw, "RE", _F)
							if not re or re:GetAttribute("_KH_FishBound") then
								return
							end
							U.safeSetAttribute(re, "_KH_FishBound", _T)
							for _, ev in _ip(re:GetChildren()) do
								if ev:IsA("RemoteEvent") then
									local c = ev.OnClientEvent:Connect(function(bx)
										if type(bx) == "table" then
											local by = _ts(bx.Outcome or "")
											if bx.Fish then
												bu.LifeFSM.fishCaught += 1
												bu.LifeFSM.lastCatch = _ts(bx.Fish)
											elseif by == "Chest" then
												bu.LifeFSM.fishChests += 1
												bu.LifeFSM.lastCatch = "Chest"
											elseif #by > 0 and by ~= "Cancelled" then
												bu.LifeFSM.lastCatch = by
											end
										end
									end)
									U.trackTempConn(c)
								end
							end
						end
						function L.stepAutoFish(bw)
							local bx = bw or U.getFlag("AutoFish", _F)
							local by = bu.LifeFSM
							if not bx then
								if by.fishPhase ~= "IDLE" then
									by.fishPhase = "IDLE"
									by.fishStatus = "Idle"
									U.releaseOwnership("AutoFish")
								end
								return _F
							end
							L.bindFishingRemote()
							local bz = os.clock()
							if not bw and (bz - by.lastFishAt < 0.45) then
								return _T
							end
							by.lastFishAt = bz
							if not U.isAlive() then
								return _F
							end
							if not U.claimOwnership("AutoFish") then
								return _F
							end
							L.ensureFishingLesson()
							local bA = _ts(U.getFlag("FishAt", "Fisherman Hal") or "Fisherman Hal")
							if type(a6.getAreaTargetCFrame) == "function" then
								local ok, cf = _pc(a6.getAreaTargetCFrame, bA)
								local bB = U.getRoot()
								if ok and cf and bB and (cf.Position - bB.Position).Magnitude > 25 then
									by.fishStatus = "Moving to " .. bA
									U.moveRootSmooth(cf)
								end
							end
							U.fireServiceEvent("FishingService", "Cast", _F, bA)
							U.fireServiceEvent("FishingService", "FishingReel", _F)
							U.fireNamedRemote("FishingReel", _F)
							by.fishPhase = "FISHING"
							by.fishStatus = "Fishing at " .. bA
							U.setStatus(by.fishStatus)
							return _T
						end
						function L.resolvePickaxe()
							local bw = _ts(U.getFlag("MinePickaxe", "Best Owned") or "Best Owned")
							local bx = nil
							if bw == "Best Owned" then
								bx = C.ensureToolInHotbar("Super PickAxe") or C.ensureToolInHotbar("PickAxe")
							else
								bx = C.ensureToolInHotbar(bw) or C.ensureToolInHotbar("PickAxe")
							end
							if bx then
								return bx
							end
							if U.getFlag("AutoBuyPickAxe", _F) then
								local by = os.clock()
								if by - bu.LifeFSM.lastPickaxeAt >= 3.0 then
									bu.LifeFSM.lastPickaxeAt = by
									U.invokeServiceFunc("MerchantService", "BuyPickaxe", _F, "PickAxe", 1)
									U.fireServiceEvent("MerchantService", "BuyPickaxe", _F, "PickAxe", 1)
									U.notify("Mining", "Requested PickAxe purchase", 3)
								end
							end
							return nil
						end
						function L.loadMineHopState()
							local bw = U.readJsonFile(D.SAVE_FILES.MineHop)
							if type(bw) == "table" and type(bw.left) == "table" then
								for _, bx in _ip(bw.left) do
									bu.LifeFSM.hopBlacklist[_ts(bx)] = _T
								end
							end
						end
						function L.saveMineHopState()
							local bw = {}
							for bx in _pr(bu.LifeFSM.hopBlacklist) do
								_tin(bw, bx)
							end
							_tin(bw, game.JobId)
							U.writeJsonFile(D.SAVE_FILES.MineHop, { left = bw })
						end
						function L.findNearestOre()
							local bw = U.getRoot()
							if not bw then
								return nil
							end
							local bx = _slw(_ts(U.getFlag("MineOres", "All") or "All"))
							local by = U.safeFindFirstChild(workspace, "MinesArea", _F) or workspace
							local bz = nil
							local bA = math.huge
							for _, bB in _ip(by:GetDescendants()) do
								if bB:IsA("Model") or bB:IsA("BasePart") then
									local bC = _slw(bB.Name)
									if _sfi(bC, "ore", 1, _T) then
										if bx == "all" or _sfi(bC, bx, 1, _T) then
											local bD = U.getPositionOf(bB)
											if bD then
												local d = (bD - bw.Position).Magnitude
												if d < bA then
													bA = d
													bz = bB
												end
											end
										end
									end
								end
							end
							return bz
						end
						function L.countOwnedOres()
							local bw = 0
							local bx = U.getCharacterData()
							local by = bx and U.safeFindFirstChild(bx, "Inventory", _F)
							if by then
								for _, bz in _ip(by:GetChildren()) do
									local nm = _slw(_ts(U.safeGetAttribute(bz, "item_name", "") or bz.Name))
									if _sfi(nm, "ore", 1, _T) then
										bw += _mx(1, _tn(U.safeGetAttribute(bz, "quantity", 1)) or 1)
									end
								end
							end
							return bw
						end
						function L.sellOresNow()
							U.fireServiceEvent("MerchantService", "SellOres", _F)
							U.fireNamedRemote("SellOres", _F)
						end
						function L.stepAutoMine(bw)
							local bx = bw or U.getFlag("AutoMine", _F)
							local by = bu.LifeFSM
							if not bx then
								if by.minePhase ~= "IDLE" then
									by.minePhase = "IDLE"
									by.mineStatus = "Idle"
									U.releaseOwnership("AutoMine")
								end
								return _F
							end
							local bz = os.clock()
							if not bw and (bz - by.lastMineAt < 0.3) then
								return _T
							end
							by.lastMineAt = bz
							if not U.isAlive() then
								return _F
							end
							if not U.claimOwnership("AutoMine") then
								return _F
							end
							local bA = L.resolvePickaxe()
							local bB = U.getCharacter()
							local bC = U.getHumanoid(bB)
							if bA and bB and bC and bA.Parent ~= bB then
								_pc(bC.EquipTool, bC, bA)
							end
							local bD = L.findNearestOre()
							if bD then
								local bE = U.getCFrameOf(bD)
								if bE then
									U.moveRootSmooth(bE * _cf(0, 3, 0))
								end
								U.triggerInteractable(bD)
								if bA and type(bA.Activate) == "function" then
									_pc(bA.Activate, bA)
								else
									U.sendMouseClick()
								end
								by.minePhase = "MINING"
								by.mineStatus = "Mining " .. bD.Name
								by.oresMined += 1
								_tin(by.recentOreIds, { id = bD.Name, at = bz })
								if #by.recentOreIds > 8 then
									_trm(by.recentOreIds, 1)
								end
								U.setStatus(by.mineStatus)
								return _T
							end
							by.mineStatus = "No matching ores found"
							if U.getFlag("MineHop", _F) then
								L.saveMineHopState()
								U.serverHop("Smallest", by.hopBlacklist)
							end
							return _F
						end
						function L.stepMiningMaintenance()
							if U.getFlag("AutoBuyPickAxe", _F) then
								local bw = os.clock()
								if bw - bu.LifeFSM.lastPickaxeAt >= 4.0 then
									bu.LifeFSM.lastPickaxeAt = bw
									if
										not C.findToolInHotbarOrHand("PickAxe")
										and not C.findToolInHotbarOrHand("Super PickAxe")
									then
										U.invokeServiceFunc("MerchantService", "BuyPickaxe", _F, "PickAxe", 1)
										U.fireServiceEvent("MerchantService", "BuyPickaxe", _F, "PickAxe", 1)
									end
								end
							end
							if U.getFlag("AutoSellOres", _F) then
								local bw = os.clock()
								if bw - bu.LifeFSM.lastSellOresAt >= 3.0 then
									bu.LifeFSM.lastSellOresAt = bw
									local bx = _tn(U.getFlag("SellAt", 20)) or 20
									local by = L.countOwnedOres()
									if by == 0 or by >= bx then
										L.sellOresNow()
									end
								end
							end
						end
						function L.watchWorldChests()
							if bu.LifeFSM.chestsBound then
								return
							end
							local bw = U.safeFindFirstChild(workspace, "World", _F)
							local bx = bw and U.safeFindFirstChild(bw, "Chests", _F)
							if bx then
								bu.LifeFSM.chestsBound = _T
								local c = bx.ChildAdded:Connect(function(ch)
									if U.getFlag("AutoChests", _F) and B.isChestEligible(ch) then
										bu.LifeFSM.chestStatus = "New chest spawned: " .. ch.Name
									end
								end)
								U.trackTempConn(c)
							end
						end
						function L.stepAutoChests(bw)
							local bx = bw or U.getFlag("AutoChests", _F)
							if not bx then
								return _F
							end
							L.watchWorldChests()
							local by = os.clock()
							if not bw and (by - bu.LifeFSM.lastChestAt < 0.5) then
								return _T
							end
							bu.LifeFSM.lastChestAt = by
							if not U.isAlive() then
								return _F
							end
							local bz = U.safeFindFirstChild(workspace, "World", _F)
							local bA = bz and U.safeFindFirstChild(bz, "Chests", _F)
							if not bA then
								return _F
							end
							local bB = _slw(_ts(U.getFlag("ChestTiers", "All") or "All"))
							local bC = U.getFlag("ChestOnlyMine", _F)
							for _, bD in _ip(bA:GetChildren()) do
								if U.safeGetAttribute(bD, "OpenedChest", _F) ~= _T then
									local bE = (not bC) or B.isChestEligible(bD)
									local bF = _slw(_ts(U.safeGetAttribute(bD, "ChestType", bD.Name) or bD.Name))
									local bG = (bB == "all") or _sfi(bF, bB, 1, _T) ~= nil
									if bE and bG then
										if not U.claimOwnership("AutoChests") then
											return _F
										end
										local cf = U.getCFrameOf(bD)
										if cf then
											U.moveRootSmooth(cf * _cf(0, 3, 0))
										end
										U.triggerInteractable(bD)
										U.fireServiceEvent("ChestService", "TakeAll", _F, bD)
										U.fireServiceEvent("ChestService", "OpenChest", _F, bD)
										bu.LifeFSM.chestsOpened += 1
										bu.LifeFSM.chestStatus = "Looted " .. bD.Name
										U.releaseOwnership("AutoChests")
										return _T
									end
								end
							end
							U.releaseOwnership("AutoChests")
							return _F
						end
						function L.learnAllScrolls(bw)
							local bx = 0
							local by = U.getCharacterData()
							local bz = by and U.safeFindFirstChild(by, "Inventory", _F)
							if bz then
								for _, bA in _ip(bz:GetChildren()) do
									local bB = U.safeGetAttribute(bA, "uuid", nil)
									local bC = _ts(U.safeGetAttribute(bA, "item_name", "") or bA.Name)
									local bD = bC:match("^(.+) Recipe$")
									if bB and bD and not bu.LifeFSM.learnedRecipes[bD] then
										local ok, bE =
											U.invokeServiceFunc("CraftingService", "claim_recipe_item", _F, bB)
										if ok and bE == _T then
											bu.LifeFSM.learnedRecipes[bD] = _T
											bx += 1
										end
										_tkw(0.15)
									end
								end
							end
							local bp = U.getBackpack()
							local bA = U.getCharacter()
							local bB = U.getHumanoid(bA)
							if bp and bA and bB then
								for _, bC in _ip(bp:GetChildren()) do
									if bC:IsA("Tool") and _sfi(_slw(bC.Name), "scroll", 1, _T) then
										_pc(bB.EquipTool, bB, bC)
										_tkw(0.08)
										if type(bC.Activate) == "function" then
											_pc(bC.Activate, bC)
										end
										bx += 1
										break
									end
								end
							end
							if bx > 0 then
								U.notify("Scrolls", _sf("Learned %d recipe%s", bx, bx == 1 and "" or "s"), 4)
							elseif bw then
								U.notify("Scrolls", "No new recipe scrolls to learn", 3)
							end
							return bx
						end
						function L.stepLifeBackground()
							local bw = os.clock()
							if U.getFlag("AutoOpenChests", _F) and (bw - bu.LifeFSM.lastOpenChestAt >= 1.5) then
								bu.LifeFSM.lastOpenChestAt = bw
								U.fireServiceEvent("ChestService", "OpenChest", _F)
							end
							if U.getFlag("AutoSellItems", _F) and (bw - bu.LifeFSM.lastSellItemsAt >= 4.0) then
								bu.LifeFSM.lastSellItemsAt = bw
								U.fireServiceEvent("MerchantService", "SellItems", _F, { KeepEquipped = _T })
							end
							if U.getFlag("AutoGamble", _F) and (bw - bu.LifeFSM.lastGambleAt >= 2.0) then
								bu.LifeFSM.lastGambleAt = bw
								U.fireNamedRemote("Gamble", _F, _tn(U.getFlag("GambleBet", 1000)) or 1000)
							end
							if U.getFlag("AutoLearnScrolls", _F) and (bw - bu.LifeFSM.lastScrollAt >= 2.5) then
								bu.LifeFSM.lastScrollAt = bw
								L.learnAllScrolls(_F)
							end
						end
						function L.stepMenuAndParty()
							local bw = os.clock()
							if bw - bu.LifeFSM.lastMenuAt >= 1.5 then
								bu.LifeFSM.lastMenuAt = bw
								if U.inMainMenu() then
									if U.getFlag("MenuAutoSlot", _F) then
										local bx = _tn(U.getFlag("MenuSlot", 1)) or 1
										U.invokeServiceFunc("SlotService", "Select", _F, bx)
										U.invokeServiceFunc("SlotService", "SelectSlot", _F, bx)
									end
									if U.getFlag("MenuSpin", _F) then
										U.invokeServiceFunc("SlotService", "Spin", _F)
									end
									if U.getFlag("MenuAutoPlay", _F) then
										U.invokeServiceFunc("SlotService", "Play", _F)
										U.fireServiceEvent("SlotService", "Play", _F)
									end
								end
							end
							if bw - bu.LifeFSM.lastPartyAt >= 5.0 then
								bu.LifeFSM.lastPartyAt = bw
								local lp = U.getLocalPlayer()
								if not lp then
									return
								end
								local bx = U.safeGetAttribute(lp, "party_id", nil)
								if U.getFlag("AutoCreateParty", _F) and not bx then
									U.fireServiceEvent("PartyService", "create", _F)
									bx = U.safeGetAttribute(lp, "party_id", nil)
								end
								if U.getFlag("AutoInvite", _F) and bc then
									local by = U.getFlag("PartyInviteAll", _F)
									local bz = _ts(U.getFlag("InvitePick", "") or "")
									for _, bA in _ip(bc:GetPlayers()) do
										if bA ~= lp then
											local bB = U.safeGetAttribute(bA, "party_id", nil)
											if bx == nil or bB ~= bx then
												if by or (bA.Name == bz and #bz > 0 and bz ~= "None") then
													if bx then
														U.fireServiceEvent(
															"PromptService",
															"prompt",
															_F,
															bA,
															"hyjla",
															bx
														)
													end
													U.fireServiceEvent("PartyService", "Invite", _F, bA)
												end
											end
										end
									end
								end
							end
						end
						if bs and type(bs.AddGroupbox) == "function" then
							local bw = bs:AddGroupbox("Life Extensions & Telemetry", "sparkles")
							local bx = bw:AddLabel("Fish: 0 | Chests: 0 | Last: None")
							local by = bw:AddLabel("Mines: Idle | Ores Mined: 0")
							bt.UI.FishStatsLabel = bx
							bt.UI.MineStatsLabel = by
							if U.hasControl("FishAutoQuest") then
								bw:AddToggle("FishAutoQuest", {
									Text = "Auto Fishing Lesson",
									Default = a_.FishAutoQuest,
									Callback = function(bz)
										a_.FishAutoQuest = bz and _T or _F
									end,
								})
							end
							if U.hasControl("MinePickaxe") then
								bw:AddDropdown("MinePickaxe", {
									Text = "Pickaxe Mode",
									Values = D.PICKAXE_TIERS,
									Default = a_.MinePickaxe,
									Callback = function(bz)
										a_.MinePickaxe = _ts(bz or "Best Owned")
									end,
								})
							end
							if U.hasControl("MineHop") then
								bw:AddToggle("MineHop", {
									Text = "Server Hop When Mines Empty",
									Default = a_.MineHop,
									Callback = function(bz)
										a_.MineHop = bz and _T or _F
									end,
								})
							end
							bw:AddButton({
								Text = "Sell Ores Now",
								Callback = function()
									L.sellOresNow()
									U.notify("Mining", "Requested ore sale", 3)
								end,
							})
							bw:AddButton({
								Text = "Go To Mines Quest Board",
								Callback = function()
									U.moveRootSmooth(_cf(D.MINES_BOARD_COORDS + _vn(0, 3, 0)))
								end,
							})
							if U.hasControl("ChestOnlyMine") then
								bw:AddToggle("ChestOnlyMine", {
									Text = "Only Loot My Chests",
									Default = a_.ChestOnlyMine,
									Callback = function(bz)
										a_.ChestOnlyMine = bz and _T or _F
									end,
								})
							end
							bw:AddButton({
								Text = "Learn Scrolls Now",
								Callback = function()
									L.learnAllScrolls(_T)
								end,
							})
							if U.hasControl("MenuAutoPlay") then
								bw:AddToggle("MenuAutoPlay", {
									Text = "Auto Play (Main Menu)",
									Description = "Only works in the main menu",
									Default = a_.MenuAutoPlay,
									Callback = function(bz)
										a_.MenuAutoPlay = bz and _T or _F
									end,
								})
							end
							if U.hasControl("AutoCreateParty") then
								bw:AddToggle("AutoCreateParty", {
									Text = "Auto Create Party",
									Default = a_.AutoCreateParty,
									Callback = function(bz)
										a_.AutoCreateParty = bz and _T or _F
									end,
								})
							end
							if U.hasControl("PartyInviteAll") then
								bw:AddToggle("PartyInviteAll", {
									Text = "Invite Everyone In Server",
									Description = "Invites everyone in the server",
									Default = a_.PartyInviteAll,
									Callback = function(bz)
										a_.PartyInviteAll = bz and _T or _F
									end,
								})
							end
						end
					end
					do
						local U = bt.Utils
						local F = bt.Farm
						local B = bt.Bosses
						local Q = bt.Quests
						local R = bt.Raid
						local L = bt.Life
						local bu = bt.Runtime
						local bw = {
							"MobFarm",
							"FreezeMobs",
							"BossFarm",
							"BossSniper",
							"WorldEvents",
							"AutoQuest",
							"AutoSideQuests",
							"AutoMissions",
							"AutoRaid",
							"AutoEnterTower",
							"AutoFish",
							"AutoMine",
							"AutoChests",
						}
						for _, bx in _ip(bw) do
							local by = a7 and a7.Options and a7.Options[bx]
							if type(by) == "table" and type(by.OnChanged) == "function" then
								by:OnChanged(function(bz)
									a_[bx] = bz and _T or _F
									if bx == "AutoMissions" then
										Q.syncMissionPersistFile(a_[bx])
									end
									if not bz then
										U.clearAnchor()
										U.releaseOwnership(bx)
										if bx == "FreezeMobs" then
											F.restoreFrozenMobs()
										end
									end
								end)
							end
						end
						local function bx(by)
							if S.Unloaded or (a7 and a7.Unloaded) then
								return
							end
							local bz = _F
							if U.getFlag("AutoMine", _F) then
								bz = L.stepAutoMine(_F)
							end
							if not bz and U.getFlag("AutoFish", _F) then
								bz = L.stepAutoFish(_F)
							end
							if not bz and U.getFlag("AutoRaid", _F) then
								bz = R.stepAutoRaid(_F)
							end
							if not bz and U.getFlag("AutoMissions", _F) then
								bz = Q.stepAutoMissions(_F)
							end
							if not bz and U.getFlag("BossSniper", _F) then
								bz = B.stepBossSniper(_F)
							end
							if not bz and U.getFlag("BossFarm", _F) then
								bz = B.stepBossFarm(_F)
							end
							if not bz and U.getFlag("WorldEvents", _F) then
								bz = B.stepWorldEvents(_F)
							end
							if not bz and U.getFlag("AutoChests", _F) then
								bz = L.stepAutoChests(_F)
							end
							if not bz and U.getFlag("AutoQuest", _F) then
								bz = Q.stepAutoQuest(_F)
							end
							if not bz and U.getFlag("AutoSideQuests", _F) then
								bz = Q.stepSideQuests(_F)
							end
							if not bz and U.getFlag("MobFarm", _F) then
								F.stepMobFarm(_F)
							end
							F.stepFreezeMobs()
							B.stepGladiator()
							Q.stepBoardChests()
							Q.stepHunterExam()
							R.stepAutoEnterTower()
							R.stepAutoPickCards()
							R.stepRaidShopAuto()
							L.stepMiningMaintenance()
							L.stepLifeBackground()
							L.stepMenuAndParty()
						end
						local function by(bz)
							if S.Unloaded or (a7 and a7.Unloaded) then
								return
							end
							if bu.Anchor.active and bu.Anchor.cframe then
								local bA = U.getRoot()
								if bA then
									bA.CFrame = bu.Anchor.cframe
									U.safeZeroVelocity(bA)
								end
							end
							local bA = os.clock()
							if bA - bu.Overlay.lastRenderAt >= 0.35 then
								bu.Overlay.lastRenderAt = bA
								U.setLabelText(
									bt.UI.MobStatsLabel,
									_sf("Mob Kills: %d | State: %s", bu.MobFSM.kills, bu.MobFSM.status)
								)
								U.setLabelText(
									bt.UI.BossStatsLabel,
									_sf("Boss Kills: %d | Chests: %d", bu.BossFSM.kills, bu.BossFSM.chestsLooted)
								)
								U.setLabelText(bt.UI.QuestStatusLabel, "Quest Status: " .. _ts(bu.QuestFSM.status))
								U.setLabelText(
									bt.UI.RaidStatusLabel,
									_sf("Raid Floor: %d | Cards: %d", bu.RaidFSM.currentFloor, bu.RaidFSM.cardsPicked)
								)
								U.setLabelText(
									bt.UI.FishStatsLabel,
									_sf(
										"Fish: %d | Chests: %d | Last: %s",
										bu.LifeFSM.fishCaught,
										bu.LifeFSM.fishChests,
										_ts(bu.LifeFSM.lastCatch)
									)
								)
								U.setLabelText(
									bt.UI.MineStatsLabel,
									_sf("Mines: %s | Ores Mined: %d", bu.LifeFSM.mineStatus, bu.LifeFSM.oresMined)
								)
							end
						end
						local function bz()
							U.clearAnchor()
							U.releaseOwnership(nil)
							F.restoreFrozenMobs()
							for _, bA in _ip(bu.TempConns) do
								if bA and type(bA.Disconnect) == "function" then
									_pc(bA.Disconnect, bA)
								end
							end
							table.clear(bu.TempConns)
							bu.MobFSM.phase = "IDLE"
							bu.MobFSM.target = nil
							bu.BossFSM.phase = "IDLE"
							bu.BossFSM.target = nil
							bu.QuestFSM.phase = "IDLE"
							bu.RaidFSM.phase = "IDLE"
							bu.LifeFSM.fishPhase = "IDLE"
							bu.LifeFSM.minePhase = "IDLE"
						end
						_tin(S.StepHooks, { name = "BeyondNen_FarmQuestsLife_Step", fn = bx })
						_tin(S.RenderHooks, { name = "BeyondNen_FarmQuestsLife_Render", fn = by })
						_tin(S.UnloadHooks, bz)
						task.defer(function()
							if S.Unloaded or (a7 and a7.Unloaded) then
								return
							end
							_pc(F.loadMobSpots)
							_pc(B.loadSnipeConfig)
							_pc(B.loadBossLands)
							_pc(L.loadMineHopState)
							_pc(F.refreshMobDropdown)
							if bt.Combat and bt.Combat.attachInventoryWatcher then
								_pc(bt.Combat.attachInventoryWatcher)
							end
							_pc(Q.bindMissionQueueListener)
							_pc(R.bindRaidRunEvents)
							_pc(L.watchWorldChests)
							if U.fsExists(bt.Data.SAVE_FILES.AutoMissions) then
								U.safeSetValue("AutoMissions", _T)
							end
						end)
					end
				end
			end)()
			if type(a5) == "function" then
				a5(a4)
			end
		end
		do
			local a5 = (function()
				return function(a6)
					if type(a6) ~= "table" then
						return
					end
					local a7 = a6.Library
					local a8 = a6.Window
					local a9 = a6.Tabs or {}
					local S = a6.S or {}
					local a_ = a6.State or S.State or {}
					local ba = a6.Connections or S.Connections or {}
					S.State = S.State or a_
					S.Connections = S.Connections or ba
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local bc = a6.CLEAN_SLUG or "Beyond_Nen"
					local bd = a6.MoveTab or a9.MoveTab
					local be = a6.ServerTab or a9.ServerTab
					local bf = a6.EspTab or a9.EspTab
					local bh = a6.MoveWorldExt or {}
					a6.MoveWorldExt = bh
					local MW = {
						Unloaded = _F,
						Conns = {},
						TempConns = {},
						SettingGuard = {},
						ErrorLog = {},
						NotifiedTags = {},
						StepTimers = { Spawns = 0, Prompts = 0, Proximity = 0, KickTimer = 0, Waypoints = 0 },
						Saved = {
							WalkSpeed = a_.OrigWalkSpeed,
							JumpPower = nil,
							JumpHeight = nil,
							UseJumpPower = nil,
							MaxZoom = nil,
							MinZoom = nil,
							FOV = nil,
							CamType = nil,
							CamSubject = nil,
							FallenHeight = nil,
							QualityLevel = nil,
							Lighting = nil,
						},
						NoclipSaved = {},
						InvisSaved = {},
						InvisChar = nil,
						InvisConn = nil,
						VfxSaved = {},
						VfxConn = nil,
						LowGfxSaved = {},
						LowGfxConn = nil,
						TintSaved = {},
						TintConn = nil,
						AirWalkPart = nil,
						AirWalkY = nil,
						SwimVelocity = nil,
						SpinAngle = 0,
						OrbitAngle = 0,
						OrbitSavedCF = nil,
						Freecam = { Active = _F, CF = nil, Yaw = 0, Pitch = 0, OrigType = nil, OrigSubject = nil },
						Spectate = { Active = _F, TargetName = "", OrigSubject = nil },
						ActiveAnimTrack = nil,
						ActiveAnimId = "",
						Waypoints = {},
						PathPoints = {},
						PathRunning = _F,
						PathToken = 0,
						PathVisualFolder = nil,
						SpawnAlertCache = {},
						ProximityCooldowns = {},
						KickDeadline = 0,
						KickActive = _F,
						CachedDashTable = nil,
						CachedDashAt = -99,
						AntiKickInstalled = _F,
						OrigNamecall = nil,
						ChatConns = {},
						ChatLog = {},
						ServerMap = {},
						ServerLabels = {},
						ClickTpConn = nil,
						JumpReqConn = nil,
						CharAddedConn = nil,
						LastSafeGroundCF = nil,
						LastVoidRescueAt = 0,
					}
					S.State.Mod03 = MW
					bh.Runtime = MW
					local bi = {}
					local bj = {}
					local bk = {}
					local bl = {}
					local bo = {}
					local bq = {}
					local br = {}
					bh.Core = bi
					bh.WorldData = bj
					bh.MoveSys = bk
					bh.TpSys = bl
					bh.CameraSys = bo
					bh.WorldSys = bq
					bh.ServerSys = br
					do
						local bs = nil
						do
							local bt = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bt) == "function" then
								local ok, bu = _pc(bt)
								if ok and type(bu) == "table" then
									bs = bu
								end
							end
						end
						function bi.resolveExec(bt)
							if type(bt) ~= "string" or #bt == 0 then
								return nil
							end
							if type(bs) == "table" then
								local v = _rg(bs, bt)
								if v ~= nil then
									return v
								end
							end
							if type(_G) == "table" then
								return _rg(_G, bt)
							end
							return nil
						end
						function bi.cloneref(bt)
							if _tf(bt) ~= "Instance" then
								return bt
							end
							local cr = bi.resolveExec("cloneref")
							if type(cr) == "function" then
								local ok, bu = _pc(cr, bt)
								if ok and _tf(bu) == "Instance" then
									return bu
								end
							end
							return bt
						end
						function bi.getService(bt)
							if game and type(game.GetService) == "function" then
								local ok, bu = _pc(game.GetService, game, bt)
								if ok and bu then
									return bi.cloneref(bu)
								end
							end
							return nil
						end
						local bt = a6.Players or bi.getService("Players")
						local bu = a6.ReplicatedStorage or bi.getService("ReplicatedStorage")
						local bw = a6.RunService or bi.getService("RunService")
						local bx = a6.UserInputService or bi.getService("UserInputService")
						local by = a6.Lighting or bi.getService("Lighting")
						local bz = a6.TweenService or bi.getService("TweenService")
						local bA = a6.TeleportService or bi.getService("TeleportService")
						local bB = a6.HttpService or bi.getService("HttpService")
						local bC = a6.VirtualUser or bi.getService("VirtualUser")
						local bD = a6.VirtualInputManager or bi.getService("VirtualInputManager")
						local bE = a6.GuiService or bi.getService("GuiService")
						local bF = bi.getService("CollectionService")
						local bG = bi.getService("TextChatService")
						bi.Players = bt
						bi.ReplicatedStorage = bu
						bi.RunService = bw
						bi.UserInputService = bx
						bi.Lighting = by
						bi.TweenService = bz
						bi.TeleportService = bA
						bi.HttpService = bB
						bi.VirtualUser = bC
						bi.VirtualInputManager = bD
						bi.GuiService = bE
						bi.CollectionService = bF
						bi.TextChatService = bG
						function bi.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return bi.getService("Workspace")
						end
						function bi.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							local bH = bi.resolveExec("tick")
							if type(bH) == "function" then
								return bH()
							end
							return 0
						end
						function bi.notify(bH, bI, bJ)
							if a7 and type(a7.Notify) == "function" then
								_pc(
									a7.Notify,
									a7,
									{ Title = _ts(bH or "Katalyst"), Description = _ts(bI or ""), Time = _tn(bJ) or 3 }
								)
							end
						end
						function bi.notifyOnce(bH, bI, bJ, bK)
							local bL = _ts(bH or "")
							if MW.NotifiedTags[bL] then
								return
							end
							MW.NotifiedTags[bL] = _T
							bi.notify(bI, bJ, bK)
						end
						function bi.logError(bH, bI)
							local bJ = _sf("[%s] %s", _ts(bH), _ts(bI))
							_tin(MW.ErrorLog, bJ)
							while #MW.ErrorLog > 40 do
								_trm(MW.ErrorLog, 1)
							end
						end
						function bi.safeCall(bH, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid function"
							end
							local ok, r1, r2, r3 = _pc(fn, ...)
							if not ok then
								bi.logError(bH, r1)
							end
							return ok, r1, r2, r3
						end
						function bi.getLocalPlayer()
							if a6.LocalPlayer then
								return a6.LocalPlayer
							end
							if bt and bt.LocalPlayer then
								return bt.LocalPlayer
							end
							return nil
						end
						function bi.getCharacter(bH)
							local bI = bH or bi.getLocalPlayer()
							if not bI then
								return nil
							end
							local ok, ch = _pc(function()
								return bI.Character
							end)
							if ok and ch then
								return ch
							end
							return nil
						end
						function bi.safeFindFirstChild(bH, bI, bJ)
							if not bH or type(bI) ~= "string" or #bI == 0 then
								return nil
							end
							if type(bH.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, bK = _pc(bH.FindFirstChild, bH, bI, bJ == _T)
							if ok then
								return bK
							end
							return nil
						end
						function bi.safeFindFirstChildOfClass(bH, bI)
							if not bH or type(bI) ~= "string" then
								return nil
							end
							if type(bH.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local ok, bJ = _pc(bH.FindFirstChildOfClass, bH, bI)
							if ok then
								return bJ
							end
							return nil
						end
						function bi.safeFindFirstChildWhichIsA(bH, bI, bJ)
							if not bH or type(bI) ~= "string" then
								return nil
							end
							if type(bH.FindFirstChildWhichIsA) ~= "function" then
								return bi.safeFindFirstChildOfClass(bH, bI)
							end
							local ok, bK = _pc(bH.FindFirstChildWhichIsA, bH, bI, bJ == _T)
							if ok then
								return bK
							end
							return nil
						end
						function bi.safeFindPath(bH, ...)
							local bI = bH
							local bJ = table.pack(...)
							for i = 1, bJ.n do
								if not bI then
									return nil
								end
								bI = bi.safeFindFirstChild(bI, _ts(bJ[i]), _F)
							end
							return bI
						end
						function bi.safeWaitPath(bH, bI, ...)
							local bJ = bH
							local bK = table.pack(...)
							local t = _tn(bI) or 2
							for i = 1, bK.n do
								if not bJ or MW.Unloaded then
									return nil
								end
								local bL = _ts(bK[i])
								local bM = bi.safeFindFirstChild(bJ, bL, _F)
								if not bM and type(bJ.WaitForChild) == "function" then
									local ok, bN = _pc(bJ.WaitForChild, bJ, bL, t)
									bM = ok and bN or nil
								end
								bJ = bM
							end
							return bJ
						end
						function bi.getRoot(bH)
							local c = bH or bi.getCharacter()
							if not c then
								return nil
							end
							local bI = bi.safeFindFirstChild(c, "HumanoidRootPart", _F)
							if bI then
								return bI
							end
							local ok, pp = _pc(function()
								return c.PrimaryPart
							end)
							if ok and pp then
								return pp
							end
							return bi.safeFindFirstChildWhichIsA(c, "BasePart", _F)
						end
						function bi.getHumanoid(bH)
							local c = bH or bi.getCharacter()
							if not c then
								return nil
							end
							return bi.safeFindFirstChildOfClass(c, "Humanoid")
						end
						function bi.getBackpack()
							local lp = bi.getLocalPlayer()
							if not lp then
								return nil
							end
							return bi.safeFindFirstChildOfClass(lp, "Backpack")
						end
						function bi.getPlayerGui()
							local lp = bi.getLocalPlayer()
							if not lp then
								return nil
							end
							return bi.safeFindFirstChildOfClass(lp, "PlayerGui")
						end
						function bi.isAlive(bH)
							local c = bH or bi.getCharacter()
							if not c then
								return _F
							end
							local bI = bi.getHumanoid(c)
							local bJ = bi.getRoot(c)
							if not bI or not bJ then
								return _F
							end
							local bK, hp = _pc(function()
								return bI.Health
							end)
							return bK and type(hp) == "number" and hp > 0
						end
						function bi.getCamera()
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							local ok, bH = _pc(function()
								return ws.CurrentCamera
							end)
							if ok and bH then
								return bH
							end
							return nil
						end
						function bi.getAttribute(bH, bI)
							if not bH or type(bH.GetAttribute) ~= "function" then
								return nil
							end
							local ok, bJ = _pc(bH.GetAttribute, bH, bI)
							if ok then
								return bJ
							end
							return nil
						end
						function bi.setAttribute(bH, bI, bJ)
							if not bH or type(bH.SetAttribute) ~= "function" then
								return _F
							end
							local ok = _pc(bH.SetAttribute, bH, bI, bJ)
							return ok == _T
						end
						function bi.hasTag(bH, bI)
							if not bH then
								return _F
							end
							if type(bH.HasTag) == "function" then
								local ok, bJ = _pc(bH.HasTag, bH, bI)
								if ok then
									return bJ == _T
								end
							end
							if bF and type(bF.HasTag) == "function" then
								local ok, bJ = _pc(bF.HasTag, bF, bH, bI)
								if ok then
									return bJ == _T
								end
							end
							return _F
						end
						function bi.hasControl(bH)
							if not a7 then
								return _T
							end
							if a7.Options and a7.Options[bH] ~= nil then
								return _T
							end
							if a7.Toggles and a7.Toggles[bH] ~= nil then
								return _T
							end
							return _F
						end
						function bi.getFlag(bH, bI)
							if a_[bH] ~= nil then
								return a_[bH]
							end
							if a7 and a7.Flags and a7.Flags[bH] ~= nil then
								return a7.Flags[bH]
							end
							if
								a7
								and a7.Options
								and type(a7.Options[bH]) == "table"
								and a7.Options[bH].Value ~= nil
							then
								return a7.Options[bH].Value
							end
							if
								a7
								and a7.Toggles
								and type(a7.Toggles[bH]) == "table"
								and a7.Toggles[bH].Value ~= nil
							then
								return a7.Toggles[bH].Value
							end
							return bI
						end
						function bi.setControlValue(bH, bI)
							if type(bH) ~= "string" or #bH == 0 then
								return _F
							end
							if MW.SettingGuard[bH] then
								return _F
							end
							a_[bH] = bI
							local bJ = nil
							if a7 and a7.Options and a7.Options[bH] ~= nil then
								bJ = a7.Options[bH]
							elseif a7 and a7.Toggles and a7.Toggles[bH] ~= nil then
								bJ = a7.Toggles[bH]
							end
							if type(bJ) == "table" and type(bJ.SetValue) == "function" then
								if bJ.Value == bI then
									return _T
								end
								MW.SettingGuard[bH] = _T
								local ok = _pc(bJ.SetValue, bJ, bI)
								MW.SettingGuard[bH] = nil
								return ok == _T
							end
							return _F
						end
						function bi.makeMutualExclusive(bH, bI)
							if type(bH) ~= "table" then
								return
							end
							for _, f in _ip(bH) do
								if f ~= bI then
									bi.setControlValue(f, _F)
								end
							end
						end
						function bi.trackConn(bH, bI, bJ)
							if type(bH) ~= "table" then
								return bJ
							end
							if bI ~= nil and bH[bI] then
								local bK = bH[bI]
								if type(bK) == "table" and type(bK.Disconnect) == "function" then
									_pc(bK.Disconnect, bK)
								elseif _tf(bK) == "RBXScriptConnection" then
									_pc(function()
										bK:Disconnect()
									end)
								end
							end
							if bI ~= nil then
								bH[bI] = bJ
							else
								_tin(bH, bJ)
							end
							return bJ
						end
						function bi.disconnectBucket(bH)
							if type(bH) ~= "table" then
								return
							end
							for k, c in _pr(bH) do
								if c then
									if type(c) == "table" and type(c.Disconnect) == "function" then
										_pc(c.Disconnect, c)
									elseif _tf(c) == "RBXScriptConnection" then
										_pc(function()
											c:Disconnect()
										end)
									end
								end
								bH[k] = nil
							end
						end
						function bi.safeConnect(bH, fn)
							if not bH or type(fn) ~= "function" then
								return nil
							end
							if type(bH.Connect) ~= "function" then
								return nil
							end
							local ok, bI = _pc(bH.Connect, bH, fn)
							if ok then
								return bI
							end
							return nil
						end
						function bi.resolvePosition(bH)
							if bH == nil then
								return nil
							end
							local t = _tf(bH)
							if t == "Vector3" then
								return bH
							end
							if t == "CFrame" then
								return bH.Position
							end
							if t == "string" then
								local sx, sy, sz =
									bH:match("^%s*([%-]?%d+%.?%d*)%s*,%s*([%-]?%d+%.?%d*)%s*,%s*([%-]?%d+%.?%d*)%s*$")
								if sx and sy and sz then
									local nx, ny, nz = _tn(sx), _tn(sy), _tn(sz)
									if nx and ny and nz then
										return _vn(nx, ny, nz)
									end
								end
								return nil
							end
							if t == "Instance" then
								if bH:IsA("Player") then
									local bI = bi.getRoot(bi.getCharacter(bH))
									return bI and bI.Position or nil
								end
								if bH:IsA("BasePart") then
									return bH.Position
								end
								if bH:IsA("Attachment") then
									local ok, wp = _pc(function()
										return bH.WorldPosition
									end)
									if ok and _tf(wp) == "Vector3" then
										return wp
									end
								end
								if bH:IsA("Model") then
									local bI = bi.safeFindFirstChild(bH, "HumanoidRootPart", _F)
									if bI and bI:IsA("BasePart") then
										return bI.Position
									end
									local ok, bJ = _pc(bH.GetPivot, bH)
									if ok and _tf(bJ) == "CFrame" then
										return bJ.Position
									end
								end
								local bI = bi.safeFindFirstChildWhichIsA(bH, "BasePart", _T)
								if bI then
									return bI.Position
								end
							end
							if type(bH) == "table" then
								if bH.Position and _tf(bH.Position) == "Vector3" then
									return bH.Position
								end
								local x = _tn(bH.x or bH.X or bH[1])
								local y = _tn(bH.y or bH.Y or bH[2])
								local z = _tn(bH.z or bH.Z or bH[3])
								if x and y and z then
									return _vn(x, y, z)
								end
							end
							return nil
						end
						function bi.roundVector3(bH)
							if _tf(bH) ~= "Vector3" then
								return nil
							end
							return { x = _mf(bH.X * 10 + 0.5) / 10, y = _mf(bH.Y * 10 + 0.5) / 10, z = _mf(
								bH.Z * 10 + 0.5
							) / 10 }
						end
						function bi.formatDuration(bH)
							local bI = _mx(0, _mf(_tn(bH) or 0))
							if bI < 60 then
								return _ts(bI) .. "s"
							end
							if bI < 3600 then
								return _sf("%dm %02ds", _mf(bI / 60), bI % 60)
							end
							return _sf("%dh %02dm", _mf(bI / 3600), _mf((bI % 3600) / 60))
						end
						function bi.trim(bH)
							return (_ts(bH or ""):gsub("^%s*(.-)%s*$", "%1"))
						end
						function bi.splitSet(bH)
							local bI = {}
							if type(bH) == "string" then
								for bJ in bH:gmatch("[^,;]+") do
									local t = bi.trim(bJ)
									if #t > 0 then
										bI[t] = _T
									end
								end
							elseif type(bH) == "table" then
								for k, v in _pr(bH) do
									if type(k) == "number" and type(v) == "string" and #v > 0 then
										bI[v] = _T
									elseif type(k) == "string" and v then
										bI[k] = _T
									end
								end
							end
							return bI
						end
						function bi.buildInstance(bH, bI, bJ)
							local bK = _iw(bH)
							local bL = nil
							if type(bI) == "table" then
								for k, v in _pr(bI) do
									if k == "Parent" then
										bL = v
									else
										_pc(function()
											bK[k] = v
										end)
									end
								end
							end
							if type(bJ) == "table" then
								for _, ch in _ip(bJ) do
									if _tf(ch) == "Instance" then
										_pc(function()
											ch.Parent = bK
										end)
									end
								end
							end
							if bL ~= nil then
								_pc(function()
									bK.Parent = bL
								end)
							end
							return bK
						end
						function bi.ensureBeyondNenFolders()
							local bH = bi.resolveExec("isfolder")
							local bI = bi.resolveExec("makefolder")
							if type(bI) ~= "function" then
								return _F
							end
							local bJ = {
								"KatalystHub",
								"KatalystHub/BeyondNen",
								"KatalystHub/BeyondNen/waypoints",
								"KatalystHub/BeyondNen/paths",
							}
							for _, d in _ip(bJ) do
								local bK = _F
								if type(bH) == "function" then
									local ok, bL = _pc(bH, d)
									bK = ok and bL == _T
								end
								if not bK then
									_pc(bI, d)
								end
							end
							return _T
						end
						function bi.readJson(bH)
							local bI = bi.resolveExec("isfile")
							local bJ = bi.resolveExec("readfile")
							if type(bI) ~= "function" or type(bJ) ~= "function" then
								return nil
							end
							local bK, bL = _pc(bI, bH)
							if not bK or not bL then
								return nil
							end
							local bM, bN = _pc(bJ, bH)
							if not bM or type(bN) ~= "string" or #bN == 0 then
								return nil
							end
							if not bB then
								return nil
							end
							local bO, bP = _pc(bB.JSONDecode, bB, bN)
							if bO and type(bP) == "table" then
								return bP
							end
							return nil
						end
						function bi.writeJson(bH, bI)
							local bJ = bi.resolveExec("writefile")
							if type(bJ) ~= "function" or not bB then
								return _F
							end
							bi.ensureBeyondNenFolders()
							local bK, bL = _pc(bB.JSONEncode, bB, bI)
							if not bK or type(bL) ~= "string" then
								return _F
							end
							local bM = _pc(bJ, bH, bL)
							return bM == _T
						end
						function bi.deleteFile(bH)
							local bI = bi.resolveExec("isfile")
							local bJ = bi.resolveExec("delfile")
							if type(bJ) ~= "function" then
								return _F
							end
							if type(bI) == "function" then
								local bK, bL = _pc(bI, bH)
								if not bK or not bL then
									return _F
								end
							end
							local bK = _pc(bJ, bH)
							return bK == _T
						end
						function bi.copyToClipboard(bH)
							local bI = bi.resolveExec("setclipboard") or bi.resolveExec("toclipboard")
							if type(bI) == "function" then
								local ok = _pc(bI, _ts(bH or ""))
								return ok == _T
							end
							return _F
						end
						function bi.findKnitService(bH)
							if type(a6.findKnitService) == "function" then
								return a6.findKnitService(bH)
							end
							if not bu or type(bH) ~= "string" or #bH == 0 then
								return nil
							end
							local bI = bi.safeFindFirstChild(bu, "Packages", _F)
							local bJ = bI and bi.safeFindFirstChild(bI, "_Index", _F) or nil
							if bJ then
								for _, bK in _ip(bJ:GetChildren()) do
									local bL = bi.safeFindFirstChild(bK, "knit", _F)
									local bM = bL and bi.safeFindFirstChild(bL, "Services", _F) or nil
									local bN = bM and bi.safeFindFirstChild(bM, bH, _F) or nil
									if bN then
										return bN
									end
								end
							end
							local bK = bi.safeFindFirstChild(bu, "Services", _F)
							if bK then
								local bL = bi.safeFindFirstChild(bK, bH, _F)
								if bL then
									return bL
								end
							end
							return bi.safeFindFirstChild(bu, bH, _T)
						end
						function bi.findServiceRemote(bH, bI, bJ)
							if type(a6.findServiceRemote) == "function" then
								return a6.findServiceRemote(bH, bI, bJ)
							end
							local bK = bi.findKnitService(bH)
							local bL = bK and bi.safeFindFirstChild(bK, bI, _F) or nil
							local bM = bL and bi.safeFindFirstChild(bL, bJ, _F) or nil
							if bM and (bM:IsA("RemoteEvent") or bM:IsA("RemoteFunction")) then
								return bM
							end
							return nil
						end
						function bi.fireServiceEvent(bH, bI, ...)
							local bJ = bi.findServiceRemote(bH, "RE", bI)
							if bJ and bJ:IsA("RemoteEvent") then
								return bi.safeCall("RE:" .. _ts(bH) .. "." .. _ts(bI), bJ.FireServer, bJ, ...)
							end
							bi.notifyOnce(
								"missing_re_" .. _ts(bH) .. "_" .. _ts(bI),
								"Remote Unavailable",
								"Service event not found in this place: " .. _ts(bH) .. "." .. _ts(bI),
								2.5
							)
							return _F
						end
						function bi.invokeServiceFunc(bH, bI, ...)
							local bJ = bi.findServiceRemote(bH, "RF", bI)
							if bJ and bJ:IsA("RemoteFunction") then
								local bK = table.pack(...)
								return bi.safeCall("RF:" .. _ts(bH) .. "." .. _ts(bI), function()
									return bJ:InvokeServer(table.unpack(bK, 1, bK.n))
								end)
							end
							bi.notifyOnce(
								"missing_rf_" .. _ts(bH) .. "_" .. _ts(bI),
								"Remote Unavailable",
								"Service function not found in this place: " .. _ts(bH) .. "." .. _ts(bI),
								2.5
							)
							return _F, nil
						end
						function bi.triggerPrompt(bH)
							if not bH or _tf(bH) ~= "Instance" then
								return _F
							end
							local bI = bH:IsA("ProximityPrompt") and bH
								or bi.safeFindFirstChildWhichIsA(bH, "ProximityPrompt", _T)
							if not bI then
								return _F
							end
							local bJ = bi.resolveExec("fireproximityprompt")
							if type(bJ) == "function" then
								local ok = _pc(bJ, bI)
								if ok then
									return _T
								end
							end
							if type(bI.InputHoldBegin) == "function" and type(bI.InputHoldEnd) == "function" then
								_pc(bI.InputHoldBegin, bI)
								_tkw(_mn(_tn(bI.HoldDuration) or 0.05, 0.5))
								_pc(bI.InputHoldEnd, bI)
								return _T
							end
							return _F
						end
					end
					do
						bj.WAYPOINTS_FILE = "KatalystHub/BeyondNen/waypoints/saved_waypoints.json"
						bj.PATH_DIR = "KatalystHub/BeyondNen/paths"
						bj.REJOIN_SPOT_FILE = "KatalystHub/BeyondNen/rejoin_spot.json"
						bj.StaticFallbackPositions =
							{ ["Mines Quest Board"] = _vn(-2216, -658, -7206), ["Spawn"] = _vn(0, 12, 0) }
						bj.AreaKeywords = {
							"Spawn",
							"Raids",
							"Nen Wizard Spot",
							"Fisherman Hal",
							"Mine Gate",
							"Quest Board",
							"Mines Quest Board",
							"Black Merchant",
							"Frost Fang",
						}
						bj.BossNames = a6.BOSS_NAMES
							or { "Frost Fang", "Master of the Swamp", "Foxbear Hunter", "Phantom Raider", "Node Master" }
						bj.TravelModes = { "Smooth Tween", "Instant", "Stepped" }
						function bl.listBetterDialogNpcs()
							local bs = {}
							local ws = bi.getWorkspace()
							if not ws then
								return bs
							end
							local bt = bi.safeFindFirstChild(ws, "World", _F)
							local bu = bt and bi.safeFindFirstChild(bt, "BetterDialogNpcs", _F) or nil
							if not bu then
								return bs
							end
							for _, bw in _ip(bu:GetChildren()) do
								if bw:IsA("Model") then
									_tin(bs, bw.Name)
								end
							end
							table.sort(bs)
							return bs
						end
						function bl.listUniqueMobNames()
							local bs = {}
							local bt = {}
							local ws = bi.getWorkspace()
							if not ws then
								return bt
							end
							local bu = bi.safeFindFirstChild(ws, "Humanoids", _F)
							local bw = bu and { bu, ws } or { ws }
							for _, bx in _ip(bw) do
								for _, by in _ip(bx:GetChildren()) do
									if by:IsA("Model") then
										local bz = bi.getAttribute(by, "NpcName")
										if type(bz) == "string" and #bz > 0 and not bs[bz] then
											if bi.getAttribute(by, "Boss") ~= _T then
												bs[bz] = _T
												_tin(bt, bz)
											end
										end
									end
								end
							end
							table.sort(bt)
							return bt
						end
						function bl.listPlayerNames(bs, bt)
							local bu = {}
							local bw = bi.Players
							local lp = bi.getLocalPlayer()
							if bw and type(bw.GetPlayers) == "function" then
								for _, bx in _ip(bw:GetPlayers()) do
									if bs or bx ~= lp then
										_tin(bu, bx.Name)
									end
								end
							end
							table.sort(bu)
							if type(bt) == "string" and #bt > 0 then
								_tin(bu, 1, bt)
							elseif #bu == 0 then
								_tin(bu, "None")
							end
							return bu
						end
						function bl.findPlayerByName(bs)
							local bt = bi.trim(bs)
							if #bt == 0 or bt == "None" or bt == "--" or bt == "Everyone" then
								return nil
							end
							local bu = bi.Players
							if not bu then
								return nil
							end
							local bw = bi.safeFindFirstChild(bu, bt, _F)
							if bw and bw:IsA("Player") then
								return bw
							end
							local bx = _slw(bt)
							for _, by in _ip(bu:GetPlayers()) do
								if _slw(by.Name) == bx or _slw(_ts(by.DisplayName or "")) == bx then
									return by
								end
							end
							for _, by in _ip(bu:GetPlayers()) do
								if
									_sfi(_slw(by.Name), bx, 1, _T) or _sfi(_slw(_ts(by.DisplayName or "")), bx, 1, _T)
								then
									return by
								end
							end
							return nil
						end
						function bl.getBlackMerchantPosition()
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							local bs = bi.getAttribute(ws, "BlackMerchantPosition")
							if _tf(bs) == "Vector3" then
								return bs
							elseif _tf(bs) == "CFrame" then
								return bs.Position
							end
							local bt = bi.safeFindFirstChild(ws, "World", _F)
							local bm = bt
									and (bi.safeFindFirstChild(bt, "BlackMerchant", _T) or bi.safeFindFirstChild(
										bt,
										"Black Merchant",
										_T
									))
								or nil
							return bi.resolvePosition(bm)
						end
						function bl.getFrostFangPosition()
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							local bs = bi.getAttribute(ws, "FrostFangSpawnPosition")
							if _tf(bs) == "Vector3" then
								return bs
							elseif _tf(bs) == "CFrame" then
								return bs.Position
							end
							if type(a6.listWorkspaceMobs) == "function" then
								for _, bt in _ip(a6.listWorkspaceMobs(_T)) do
									local bu = type(a6.getMobLabel) == "function" and a6.getMobLabel(bt) or bt.Name
									if _sfi(_slw(_ts(bu)), "frost fang", 1, _T) then
										return bi.resolvePosition(bt)
									end
								end
							end
							return nil
						end
						function bl.getNenWizardCFrame()
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							local bs = bi.safeFindFirstChild(ws, "World", _F)
							local bt = bs and bi.safeFindFirstChild(bs, "Nen", _F) or nil
							local bu = bt and bi.safeFindFirstChild(bt, "current_wizard", _F) or nil
							if bu then
								local p = bi.resolvePosition(bu)
								if p then
									return _cf(p + _vn(0, 2, -4))
								end
							end
							return nil
						end
						function bl.getMinesQuestBoardCFrame()
							local ws = bi.getWorkspace()
							if ws then
								local qb = bi.safeFindFirstChild(ws, "Quest Boards", _T)
									or bi.safeFindFirstChild(ws, "Mines Quest Board", _T)
								if qb then
									local bs = bi.safeFindFirstChild(qb, "Mines", _T) or qb
									local p = bi.resolvePosition(bs)
									if p then
										return _cf(p + _vn(0, 3, -3))
									end
								end
							end
							local bs = bj.StaticFallbackPositions["Mines Quest Board"]
							return _cf(bs + _vn(0, 4, 0))
						end
						function bl.findChestSpawns()
							local bs = {}
							local ws = bi.getWorkspace()
							if not ws then
								return bs
							end
							local bt = bi.safeFindFirstChild(ws, "World", _F)
							local bu = bt and bi.safeFindFirstChild(bt, "Chests", _F) or nil
							if bu then
								for _, ch in _ip(bu:GetChildren()) do
									local bw = bi.resolvePosition(ch)
									if bw then
										_tin(
											bs,
											{
												inst = ch,
												label = _ts(bi.getAttribute(ch, "ChestType") or ch.Name),
												pos = bw,
												opened = bi.getAttribute(ch, "OpenedChest") == _T,
											}
										)
									end
								end
							end
							local bw = bi.safeFindFirstChild(ws, "ChestSpawns", _F)
								or (bt and bi.safeFindFirstChild(bt, "ChestSpawns", _F))
							if bw then
								for _, sp in _ip(bw:GetChildren()) do
									if sp:IsA("BasePart") then
										_tin(bs, { inst = sp, label = "Chest Spawn", pos = sp.Position, static = _T })
									end
								end
							end
							return bs
						end
						function bl.findAreaCFrame(bs)
							local bt = bi.trim(bs)
							if #bt == 0 then
								return nil
							end
							local ws = bi.getWorkspace()
							if not ws then
								return nil
							end
							if bt == "Nen Wizard Spot" or bt == "Nen Master" then
								local bu = bl.getNenWizardCFrame()
								if bu then
									return bu
								end
							elseif bt == "Black Merchant" then
								local bu = bl.getBlackMerchantPosition()
								if bu then
									return _cf(bu + _vn(0, 4, 0))
								end
							elseif bt == "Frost Fang" then
								local bu = bl.getFrostFangPosition()
								if bu then
									return _cf(bu + _vn(0, 6, 6))
								end
							elseif bt == "Mines Quest Board" then
								return bl.getMinesQuestBoardCFrame()
							end
							local bu = bi.safeFindFirstChild(ws, "World", _F)
							local bw = bu and bi.safeFindFirstChild(bu, "BetterDialogNpcs", _F) or nil
							if bw then
								local bx = bi.safeFindFirstChild(bw, bt, _F)
								if bx then
									local p = bi.resolvePosition(bx)
									if p then
										return _cf(p + _vn(0, 2, -4))
									end
								end
								local by = _slw(bt)
								for _, bz in _ip(bw:GetChildren()) do
									if _sfi(_slw(bz.Name), by, 1, _T) then
										local p = bi.resolvePosition(bz)
										if p then
											return _cf(p + _vn(0, 2, -4))
										end
									end
								end
							end
							if type(a6.getAreaTargetCFrame) == "function" then
								local ok, cf = _pc(a6.getAreaTargetCFrame, bt)
								if ok and _tf(cf) == "CFrame" then
									return cf
								end
							end
							local bx = _slw(bt)
							for _, by in _ip(ws:GetDescendants()) do
								if (by:IsA("Model") or by:IsA("BasePart")) and _sfi(_slw(by.Name), bx, 1, _T) then
									local p = bi.resolvePosition(by)
									if p then
										return _cf(p + _vn(0, 4, 0))
									end
								end
							end
							local fb = bj.StaticFallbackPositions[bt]
							if fb then
								return _cf(fb)
							end
							return nil
						end
						function bl.findAreaPrompts(bs)
							local bt = {}
							if not bs or _tf(bs) ~= "Instance" then
								return bt
							end
							local bu = bi.safeFindFirstChild(bs, "NpcAnchor", _F)
							for _, bw in _ip(bs:GetDescendants()) do
								if bw:IsA("ProximityPrompt") then
									local bx, by = _pc(function()
										return bw.Enabled
									end)
									if bx and by then
										local bz = _F
										if bu and type(bw.IsDescendantOf) == "function" then
											local bA, bB = _pc(bw.IsDescendantOf, bw, bu)
											bz = bA and bB == _T
										end
										if not bz then
											_tin(bt, bw)
										end
									end
								end
							end
							return bt
						end
						function bl.findNearestPrompt(bs)
							local bt = bi.getRoot()
							local ws = bi.getWorkspace()
							if not bt or not ws then
								return nil, math.huge
							end
							local bu = _tn(bs) or 45
							local bw = nil
							local bx = math.huge
							for _, by in _ip(ws:GetDescendants()) do
								if by:IsA("ProximityPrompt") then
									local bz, en = _pc(function()
										return by.Enabled
									end)
									if bz and en then
										local bA = bi.resolvePosition(by.Parent)
										if bA then
											local d = (bA - bt.Position).Magnitude
											if d <= bu and d < bx then
												bx = d
												bw = by
											end
										end
									end
								end
							end
							return bw, bx
						end
						function bl.requestStreamAround(bs)
							local lp = bi.getLocalPlayer()
							if lp and _tf(bs) == "Vector3" and type(lp.RequestStreamAroundAsync) == "function" then
								_pc(lp.RequestStreamAroundAsync, lp, bs)
							end
						end
						function bl.teleportTo(bs, bt, bu)
							local bw = bi.getCharacter()
							local bx = bi.getRoot(bw)
							if not bw or not bx then
								bi.notify("Teleport", "Character not ready", 2.5)
								return _F
							end
							local by = nil
							if _tf(bs) == "CFrame" then
								by = bs
							else
								local bz = bi.resolvePosition(bs)
								if bz then
									by = _cf(bz)
								end
							end
							if not by then
								bi.notify("Teleport", "Destination could not be resolved", 2.5)
								return _F
							end
							bl.requestStreamAround(by.Position)
							local bz = bt or _ts(bi.getFlag("MoveTravelMode", "Smooth Tween"))
							local bA = _mx(25, _tn(bu) or _tn(bi.getFlag("TravelSpeed", 120)) or 120)
							local bB = (by.Position - bx.Position).Magnitude
							_pc(function()
								bx.AssemblyLinearVelocity = _V3.zero
							end)
							_pc(function()
								if bx.AssemblyAngularVelocity ~= nil then
									bx.AssemblyAngularVelocity = _V3.zero
								end
							end)
							if bz == "Instant" or bB <= 6 then
								local bC = _pc(bw.PivotTo, bw, by)
								if not bC then
									_pc(function()
										bx.CFrame = by
									end)
								end
								return _T
							end
							if bz == "Stepped" then
								local bC = _mx(8, bA * 0.05)
								local bD = _mn(200, math.ceil(bB / bC) + 5)
								local bE = bx.Position
								for _ = 1, bD do
									if MW.Unloaded then
										return _F
									end
									local bF = bi.getRoot()
									if not bF then
										return _F
									end
									local bG = by.Position - bF.Position
									local bH = bG.Magnitude
									if bH <= bC then
										_pc(function()
											bF.CFrame = by
										end)
										return _T
									end
									bE = bF.Position + bG.Unit * bC
									_pc(function()
										bF.CFrame = _cf(bE)
										bF.AssemblyLinearVelocity = _V3.zero
									end)
									_tkw(0.03)
								end
								_pc(function()
									bx.CFrame = by
								end)
								return _T
							end
							local bC = bi.TweenService
							if not bC then
								_pc(function()
									bx.CFrame = by
								end)
								return _T
							end
							local bD = _mc(bB / bA, 0.05, 4.0)
							local bE = _F
							local tw = bC:Create(bx, _tw(bD, Enum.EasingStyle.Linear), { CFrame = by })
							local bF = bi.safeConnect(tw.Completed, function()
								bE = _T
							end)
							tw:Play()
							local bG = math.ceil(bD / 0.016) + 10
							local bH = 0
							while not bE and not MW.Unloaded and bH < bG do
								bH += 1
								_tkw(0.016)
							end
							if bF and type(bF.Disconnect) == "function" then
								_pc(bF.Disconnect, bF)
							end
							if not bE then
								_pc(function()
									tw:Cancel()
								end)
							end
							return _T
						end
						function bl.findNearestLivingTarget(bs, bt)
							local bu = bi.getRoot()
							if not bu then
								return nil, math.huge
							end
							if type(a6.listWorkspaceMobs) ~= "function" then
								return nil, math.huge
							end
							local bw = a6.listWorkspaceMobs(_F)
							local bx = nil
							local by = math.huge
							for _, bz in _ip(bw) do
								local bA = type(a6.isMobAlive) == "function" and a6.isMobAlive(bz) or bi.isAlive(bz)
								if bA and (type(bt) ~= "function" or bt(bz)) then
									local bB = bi.getAttribute(bz, "Boss") == _T
									if bs == "Bosses First" and bB then
										local bC = bi.resolvePosition(bz)
										local d = bC and (bC - bu.Position).Magnitude or 0
										return bz, d
									end
									local bC = bi.resolvePosition(bz)
									if bC then
										local d = (bC - bu.Position).Magnitude
										if d < by then
											by = d
											bx = bz
										end
									end
								end
							end
							return bx, by
						end
					end
					do
						function bk.findDashTable()
							local bs = bi.now()
							if MW.CachedDashTable and (bs - MW.CachedDashAt) < 10 then
								return MW.CachedDashTable
							end
							MW.CachedDashAt = bs
							local bt = bi.resolveExec("getgc")
							if type(bt) ~= "function" then
								return nil
							end
							local ok, bu = _pc(bt, _T)
							if not ok or type(bu) ~= "table" then
								return nil
							end
							for _, bw in _ip(bu) do
								if type(bw) == "table" then
									if _rg(bw, "DashOnCooldown") ~= nil and _rg(bw, "DashCooldown") ~= nil then
										MW.CachedDashTable = bw
										return bw
									end
								end
							end
							return nil
						end
						function bk.stepNoDashCooldown()
							if not bi.getFlag("NoDashCooldown", _F) then
								return
							end
							local bs = bi.getCharacter()
							if bs then
								if bi.getAttribute(bs, "DashCooldown") == _T then
									bi.setAttribute(bs, "DashCooldown", _F)
								end
							end
							local bt = bk.findDashTable()
							if type(bt) == "table" then
								_pc(function()
									bt.DashOnCooldown = _F
								end)
							end
						end
						function bk.stepNoSlow()
							local bs = bi.getFlag("QDNoSlow", _F)
							if not bs then
								return
							end
							local bt = bi.getHumanoid()
							if not bt then
								return
							end
							if MW.Saved.WalkSpeed == nil then
								MW.Saved.WalkSpeed = bt.WalkSpeed
							end
							local bu = bi.getFlag("WalkSpeedToggle", _F) and (_tn(bi.getFlag("WalkSpeed", 50)) or 50)
								or (_tn(bi.getFlag("NoSlowMinSpeed", 16)) or 16)
							if bt.WalkSpeed < bu then
								bt.WalkSpeed = bu
							end
						end
						function bk.stepJumpEnhancements()
							local bs = bi.getHumanoid()
							if not bs then
								return
							end
							local bt = bi.getFlag("JumpPowerToggle", _F)
							if bt then
								if MW.Saved.JumpPower == nil then
									MW.Saved.JumpPower = bs.JumpPower
									MW.Saved.JumpHeight = bs.JumpHeight
									local bu, bw = _pc(function()
										return bs.UseJumpPower
									end)
									if bu then
										MW.Saved.UseJumpPower = bw
									end
								end
								local bu = _tn(bi.getFlag("JumpPowerValue", 75)) or 75
								_pc(function()
									bs.UseJumpPower = _T
								end)
								bs.JumpPower = bu
							elseif MW.Saved.JumpPower ~= nil then
								bs.JumpPower = MW.Saved.JumpPower
								if MW.Saved.JumpHeight ~= nil then
									bs.JumpHeight = MW.Saved.JumpHeight
								end
								if MW.Saved.UseJumpPower ~= nil then
									_pc(function()
										bs.UseJumpPower = MW.Saved.UseJumpPower
									end)
								end
								MW.Saved.JumpPower = nil
								MW.Saved.JumpHeight = nil
								MW.Saved.UseJumpPower = nil
							end
							if bi.getFlag("BunnyHop", _F) then
								local bu = bi.getRoot()
								if bu and bs.MoveDirection.Magnitude > 0.1 then
									local bw = bs.FloorMaterial ~= Enum.Material.Air
									if bw then
										bs.Jump = _T
									else
										local bx = _tn(bi.getFlag("BHopBoost", 32)) or 32
										local by = bu.AssemblyLinearVelocity
										local bz = _vn(bs.MoveDirection.X, 0, bs.MoveDirection.Z)
										if bz.Magnitude > 0.05 then
											local bA = bz.Unit * bx
											bu.AssemblyLinearVelocity = _vn(bA.X, by.Y, bA.Z)
										end
									end
								end
							end
						end
						function bk.stepAirWalk()
							local bs = bi.getFlag("AirWalk", _F)
							local bt = bi.getRoot()
							local ws = bi.getWorkspace()
							if not bs or not bt or not ws then
								if MW.AirWalkPart then
									_pc(function()
										MW.AirWalkPart:Destroy()
									end)
									MW.AirWalkPart = nil
									MW.AirWalkY = nil
								end
								return
							end
							if not MW.AirWalkPart or not MW.AirWalkPart.Parent then
								MW.AirWalkPart = bi.buildInstance(
									"Part",
									{
										Name = "_KH_BN_AirWalk",
										Anchored = _T,
										CanCollide = _T,
										Transparency = 1,
										Size = _vn(10, 1, 10),
										Parent = ws,
									}
								)
								MW.AirWalkY = bt.Position.Y - 3.5
							end
							local bu = bi.UserInputService
							if bu then
								if bu:IsKeyDown(Enum.KeyCode.Space) then
									MW.AirWalkY = (MW.AirWalkY or (bt.Position.Y - 3.5)) + 0.55
								elseif bu:IsKeyDown(Enum.KeyCode.LeftControl) then
									MW.AirWalkY = (MW.AirWalkY or (bt.Position.Y - 3.5)) - 0.55
								end
							end
							local y = MW.AirWalkY or (bt.Position.Y - 3.5)
							MW.AirWalkPart.CFrame = _cf(bt.Position.X, y, bt.Position.Z)
						end
						function bk.stepSwimSpeed()
							if not bi.getFlag("SwimSpeedToggle", _F) then
								return
							end
							local bs = bi.getCharacter()
							local bt = bi.getHumanoid(bs)
							local bu = bi.getRoot(bs)
							if not bs or not bt or not bu then
								return
							end
							local bw = _F
							local bx, st = _pc(bt.GetState, bt)
							if bx and st == Enum.HumanoidStateType.Swimming then
								bw = _T
							elseif bi.getAttribute(bs, "SwimmingActive") == _T then
								bw = _T
							end
							if bw and bt.MoveDirection.Magnitude > 0.05 then
								local by = _tn(bi.getFlag("SwimSpeedValue", 60)) or 60
								local bz = bi.getCamera()
								local bA = bt.MoveDirection
								if bz then
									local bB = bz.CFrame.LookVector.Y
									bA = _vn(bA.X, bB, bA.Z)
									if bA.Magnitude > 0.01 then
										bA = bA.Unit
									end
								end
								bu.AssemblyLinearVelocity = bA * by
							end
						end
						function bk.stepOrbitPlayer(dt)
							if not bi.getFlag("OrbitPlayer", _F) then
								if MW.OrbitSavedCF then
									local r = bi.getRoot()
									if r then
										_pc(function()
											r.CFrame = MW.OrbitSavedCF
										end)
									end
									MW.OrbitSavedCF = nil
								end
								return
							end
							local bs = bi.getRoot()
							if not bs then
								return
							end
							if not MW.OrbitSavedCF then
								MW.OrbitSavedCF = bs.CFrame
							end
							local bt = _ts(bi.getFlag("OrbitTarget", ""))
							local bu = bl.findPlayerByName(bt)
							local bw = bu and bi.getRoot(bi.getCharacter(bu)) or nil
							if not bw then
								return
							end
							local bx = _mx(2, _tn(bi.getFlag("OrbitRadius", 10)) or 10)
							local by = _tn(bi.getFlag("OrbitSpeed", 3)) or 3
							local bz = _tn(bi.getFlag("OrbitHeight", 2)) or 2
							MW.OrbitAngle = (MW.OrbitAngle + dt * by) % (math.pi * 2)
							local bA = _vn(math.cos(MW.OrbitAngle) * bx, bz, math.sin(MW.OrbitAngle) * bx)
							local bB = bw.Position + bA
							local bC = _CF.lookAt(bB, bw.Position)
							_pc(function()
								bs.CFrame = bs.CFrame:Lerp(bC, _mn(dt * 18, 1))
								bs.AssemblyLinearVelocity = _V3.zero
							end)
						end
						function bk.stepSpinBot(dt)
							if not bi.getFlag("SpinBot", _F) then
								return
							end
							local bs = bi.getRoot()
							if not bs then
								return
							end
							local bt = _tn(bi.getFlag("SpinSpeed", 720)) or 720
							MW.SpinAngle = (MW.SpinAngle + _mr(bt) * dt) % (math.pi * 2)
							_pc(function()
								local bu = bs.Position
								bs.CFrame = _cf(bu) * _ca(0, MW.SpinAngle, 0)
							end)
						end
						function bk.applyNoFallDamage(bs)
							local bt = bi.getHumanoid()
							if not bt then
								return
							end
							local bu = { Enum.HumanoidStateType.FallingDown, Enum.HumanoidStateType.Ragdoll }
							for _, st in _ip(bu) do
								if type(bt.SetStateEnabled) == "function" then
									_pc(bt.SetStateEnabled, bt, st, not bs)
								end
							end
						end
						function bk.stepNoFall()
							if not bi.getFlag("NoFallDamage", _F) then
								return
							end
							local bs = bi.getRoot()
							local bt = bi.getHumanoid()
							if not bs or not bt then
								return
							end
							local bu = bs.AssemblyLinearVelocity
							if bu.Y < -65 then
								bs.AssemblyLinearVelocity = _vn(bu.X, -35, bu.Z)
							end
						end
						function bk.setVoidGuard(bs)
							local ws = bi.getWorkspace()
							if not ws then
								return
							end
							if bs then
								if MW.Saved.FallenHeight == nil then
									local bt, fh = _pc(function()
										return ws.FallenPartsDestroyHeight
									end)
									if bt and type(fh) == "number" then
										MW.Saved.FallenHeight = fh
									end
								end
								_pc(function()
									ws.FallenPartsDestroyHeight = -1e9
								end)
								local bt = bi.getRoot()
								if bt then
									MW.LastSafeGroundCF = bt.CFrame
								end
							elseif MW.Saved.FallenHeight ~= nil then
								local bt = MW.Saved.FallenHeight
								_pc(function()
									ws.FallenPartsDestroyHeight = bt
								end)
								MW.Saved.FallenHeight = nil
							end
						end
						function bk.stepVoidGuard()
							if not bi.getFlag("VoidGuard", _F) then
								return
							end
							local bs = bi.getRoot()
							local bt = bi.getHumanoid()
							if not bs or not bt then
								return
							end
							local bu = _tn(bi.getFlag("VoidFloorY", -150)) or -150
							local bw = bt.FloorMaterial ~= Enum.Material.Air
							if bw and bs.Position.Y > bu + 25 then
								MW.LastSafeGroundCF = bs.CFrame
							elseif bs.Position.Y < bu then
								local bx = bi.now()
								if bx - MW.LastVoidRescueAt > 0.75 then
									MW.LastVoidRescueAt = bx
									local by = MW.LastSafeGroundCF or a_.LastSafeCFrame or _cf(0, 20, 0)
									_pc(function()
										bs.AssemblyLinearVelocity = _V3.zero
										bs.CFrame = by + _vn(0, 6, 0)
									end)
									bi.notify("Anti-Void", "Rescued from void boundary", 2)
								end
							end
						end
						function bk.flingSelfImpulse()
							local bs = bi.getRoot()
							if not bs then
								bi.notify("Fling Impulse", "Character not ready", 2.5)
								return _F
							end
							_pc(function()
								bs.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							end)
							return _T
						end
						function bk.applyInvisPart(bs)
							if not bs or _tf(bs) ~= "Instance" then
								return
							end
							if bs.Name == "HumanoidRootPart" then
								return
							end
							if MW.InvisSaved[bs] ~= nil then
								return
							end
							if bs:IsA("BasePart") or bs:IsA("Decal") or bs:IsA("Texture") then
								local bt, tr = _pc(function()
									return bs.Transparency
								end)
								if bt and type(tr) == "number" then
									MW.InvisSaved[bs] = tr
									_pc(function()
										bs.Transparency = 1
									end)
								end
							end
						end
						function bk.setLocalInvisible(bs)
							if MW.InvisConn then
								_pc(function()
									MW.InvisConn:Disconnect()
								end)
								MW.InvisConn = nil
							end
							if not bs then
								for bt, bu in _pr(MW.InvisSaved) do
									if _tf(bt) == "Instance" and bt.Parent then
										_pc(function()
											bt.Transparency = bu
										end)
									end
								end
								table.clear(MW.InvisSaved)
								MW.InvisChar = nil
								return
							end
							local bt = bi.getCharacter()
							if not bt then
								return
							end
							MW.InvisChar = bt
							for _, bu in _ip(bt:GetDescendants()) do
								bk.applyInvisPart(bu)
							end
							MW.InvisConn = bi.safeConnect(bt.DescendantAdded, function(bu)
								if bi.getFlag("LocalInvisible", _F) and not MW.Unloaded then
									bk.applyInvisPart(bu)
								end
							end)
						end
						function bk.stopCustomAnimation()
							if MW.ActiveAnimTrack then
								_pc(function()
									MW.ActiveAnimTrack:Stop()
								end)
								MW.ActiveAnimTrack = nil
							end
							MW.ActiveAnimId = ""
						end
						function bk.playCustomAnimation(bs)
							local bt = _ts(bs or ""):match("%d+")
							if not bt then
								bi.notify("Animation", "Enter a numeric animation ID first", 2.5)
								return _F
							end
							local bu = bi.getCharacter()
							local bw = bi.getHumanoid(bu)
							local bx = bw and bi.safeFindFirstChildOfClass(bw, "Animator") or nil
							if not bw or not bx then
								bi.notify("Animation", "Character Animator not ready", 2.5)
								return _F
							end
							bk.stopCustomAnimation()
							local by = _iw("Animation")
							by.AnimationId = "rbxassetid://" .. bt
							local bz, bA = _pc(bx.LoadAnimation, bx, by)
							if bz and bA then
								_pc(function()
									bA.Priority = Enum.AnimationPriority.Action
								end)
								_pc(bA.Play, bA)
								MW.ActiveAnimTrack = bA
								MW.ActiveAnimId = bt
								bi.notify("Animation", "Playing animation: " .. bt, 2)
								return _T
							end
							bi.notify("Animation", "Failed to load animation: " .. bt, 2.5)
							return _F
						end
						function bk.onCharacterRespawn(bs)
							if not bs or MW.Unloaded then
								return
							end
							if bi.getFlag("NoFallDamage", _F) then
								bk.applyNoFallDamage(_T)
							end
							if bi.getFlag("LocalInvisible", _F) then
								task.defer(bk.setLocalInvisible, _T)
							end
						end
					end
					do
						function bo.restoreFreecam()
							if not MW.Freecam.Active then
								return
							end
							MW.Freecam.Active = _F
							local bs = bi.getCamera()
							local bt = bi.getHumanoid()
							if bs then
								if MW.Freecam.OrigType ~= nil then
									_pc(function()
										bs.CameraType = MW.Freecam.OrigType
									end)
								else
									_pc(function()
										bs.CameraType = Enum.CameraType.Custom
									end)
								end
								if MW.Freecam.OrigSubject ~= nil then
									_pc(function()
										bs.CameraSubject = MW.Freecam.OrigSubject
									end)
								elseif bt then
									_pc(function()
										bs.CameraSubject = bt
									end)
								end
							end
							local bu = bi.getRoot()
							if bu and MW.Saved.FreecamRootAnchored ~= nil then
								_pc(function()
									bu.Anchored = MW.Saved.FreecamRootAnchored
								end)
								MW.Saved.FreecamRootAnchored = nil
							end
							MW.Freecam.OrigType = nil
							MW.Freecam.OrigSubject = nil
							MW.Freecam.CF = nil
						end
						function bo.setFreecam(bs)
							if not bs then
								bo.restoreFreecam()
								return
							end
							local bt = bi.getCamera()
							if not bt then
								return
							end
							if not MW.Freecam.Active then
								MW.Freecam.OrigType = bt.CameraType
								local bu, bw = _pc(function()
									return bt.CameraSubject
								end)
								MW.Freecam.OrigSubject = bu and bw or nil
								MW.Freecam.CF = bt.CFrame
								local bx, rx, ry = _pc(function()
									return bt.CFrame:ToEulerAnglesYXZ()
								end)
								MW.Freecam.Pitch = bx and _tn(rx) or 0
								MW.Freecam.Yaw = bx and _tn(ry) or 0
								local by = bi.getRoot()
								if by then
									MW.Saved.FreecamRootAnchored = by.Anchored
									if bi.getFlag("FreecamAnchorChar", _T) then
										_pc(function()
											by.Anchored = _T
										end)
									end
								end
								MW.Freecam.Active = _T
								_pc(function()
									bt.CameraType = Enum.CameraType.Scriptable
								end)
							end
						end
						function bo.stepFreecam(dt)
							if not bi.getFlag("FreeCam", _F) then
								if MW.Freecam.Active then
									bo.restoreFreecam()
								end
								return
							end
							local bs = bi.getCamera()
							if not bs then
								return
							end
							if not MW.Freecam.Active then
								bo.setFreecam(_T)
							end
							local bt = bi.UserInputService
							if not bt then
								return
							end
							local bu = _F
							if type(bt.GetFocusedTextBox) == "function" then
								local bw, tb = _pc(bt.GetFocusedTextBox, bt)
								bu = bw and tb ~= nil
							end
							if type(bt.IsMouseButtonPressed) == "function" and type(bt.GetMouseDelta) == "function" then
								local bw, bx = _pc(bt.IsMouseButtonPressed, bt, Enum.UserInputType.MouseButton2)
								if bw and bx then
									local by, bz = _pc(bt.GetMouseDelta, bt)
									if by and bz then
										local bA = _tn(bi.getFlag("FreeCamSens", 0.004)) or 0.004
										MW.Freecam.Yaw = MW.Freecam.Yaw - bz.X * bA
										MW.Freecam.Pitch = _mc(MW.Freecam.Pitch - bz.Y * bA, -1.45, 1.45)
									end
								end
							end
							local bw = MW.Freecam.CF or bs.CFrame
							local bx = _CF.fromEulerAnglesYXZ(MW.Freecam.Pitch, MW.Freecam.Yaw, 0)
							local by = _V3.zero
							if not bu then
								if bt:IsKeyDown(Enum.KeyCode.W) then
									by = by + bx.LookVector
								end
								if bt:IsKeyDown(Enum.KeyCode.S) then
									by = by - bx.LookVector
								end
								if bt:IsKeyDown(Enum.KeyCode.A) then
									by = by - bx.RightVector
								end
								if bt:IsKeyDown(Enum.KeyCode.D) then
									by = by + bx.RightVector
								end
								if bt:IsKeyDown(Enum.KeyCode.E) or bt:IsKeyDown(Enum.KeyCode.Space) then
									by = by + _vn(0, 1, 0)
								end
								if bt:IsKeyDown(Enum.KeyCode.Q) or bt:IsKeyDown(Enum.KeyCode.LeftShift) then
									by = by - _vn(0, 1, 0)
								end
							end
							local bz = _tn(bi.getFlag("FreeCamSpeed", 70)) or 70
							if bt:IsKeyDown(Enum.KeyCode.LeftControl) then
								bz = bz * 2.2
							end
							local bA = bw.Position
							if by.Magnitude > 0.01 then
								bA = bA + by.Unit * bz * _mc(dt, 0.001, 0.1)
							end
							MW.Freecam.CF = _cf(bA) * bx
							_pc(function()
								bs.CameraType = Enum.CameraType.Scriptable
								bs.CFrame = MW.Freecam.CF
							end)
						end
						function bo.stepFOV()
							local bs = bi.getCamera()
							if not bs then
								return
							end
							local bt = bi.getFlag("CustomFOV", _F)
							if bt then
								if MW.Saved.FOV == nil then
									local bu, bw = _pc(function()
										return bs.FieldOfView
									end)
									if bu and type(bw) == "number" then
										MW.Saved.FOV = bw
									end
								end
								local bu = _mc(_tn(bi.getFlag("FOVAngle", 90)) or 90, 30, 120)
								_pc(function()
									bs.FieldOfView = bu
								end)
							elseif MW.Saved.FOV ~= nil then
								local bu = MW.Saved.FOV
								_pc(function()
									bs.FieldOfView = bu
								end)
								MW.Saved.FOV = nil
							end
						end
						function bo.setInfiniteZoom(bs)
							local lp = bi.getLocalPlayer()
							if not lp then
								return
							end
							if bs then
								if MW.Saved.MaxZoom == nil then
									local bt, bu = _pc(function()
										return lp.CameraMaxZoomDistance
									end)
									if bt and type(bu) == "number" then
										MW.Saved.MaxZoom = bu
									end
								end
								if MW.Saved.MinZoom == nil then
									local bt, bu = _pc(function()
										return lp.CameraMinZoomDistance
									end)
									if bt and type(bu) == "number" then
										MW.Saved.MinZoom = bu
									end
								end
								_pc(function()
									lp.CameraMaxZoomDistance = 100000
									lp.CameraMinZoomDistance = 0.5
								end)
							else
								if MW.Saved.MaxZoom ~= nil then
									local z = MW.Saved.MaxZoom
									_pc(function()
										lp.CameraMaxZoomDistance = z
									end)
									MW.Saved.MaxZoom = nil
								end
								if MW.Saved.MinZoom ~= nil then
									local mz = MW.Saved.MinZoom
									_pc(function()
										lp.CameraMinZoomDistance = mz
									end)
									MW.Saved.MinZoom = nil
								end
							end
						end
						function bo.stopSpectate()
							if not MW.Spectate.Active then
								return
							end
							MW.Spectate.Active = _F
							MW.Spectate.TargetName = ""
							local bs = bi.getCamera()
							local bt = bi.getHumanoid()
							if bs then
								if MW.Spectate.OrigSubject ~= nil then
									_pc(function()
										bs.CameraSubject = MW.Spectate.OrigSubject
									end)
								elseif bt then
									_pc(function()
										bs.CameraSubject = bt
									end)
								end
							end
							MW.Spectate.OrigSubject = nil
						end
						function bo.stepSpectate()
							if not bi.getFlag("SpectatePlayer", _F) then
								if MW.Spectate.Active then
									bo.stopSpectate()
								end
								return
							end
							local bs = bi.getCamera()
							if not bs then
								return
							end
							local bt = _ts(bi.getFlag("SpectateTargetName", ""))
							local bu = bl.findPlayerByName(bt)
							local bw = bu and bi.getCharacter(bu) or nil
							local bx = bw and (bi.getHumanoid(bw) or bi.getRoot(bw)) or nil
							if not bx then
								if MW.Spectate.Active then
									bo.stopSpectate()
									bi.setControlValue("SpectatePlayer", _F)
									bi.notify("Spectate", "Target player left or has no character", 2.5)
								end
								return
							end
							if not MW.Spectate.Active then
								local by, bz = _pc(function()
									return bs.CameraSubject
								end)
								MW.Spectate.OrigSubject = by and bz or nil
								MW.Spectate.Active = _T
							end
							MW.Spectate.TargetName = bu.Name
							_pc(function()
								if bs.CameraSubject ~= bx then
									bs.CameraSubject = bx
								end
							end)
						end
					end
					do
						function bq.loadWaypointsFromDisk()
							local bs = bi.readJson(bj.WAYPOINTS_FILE)
							if type(bs) ~= "table" then
								return
							end
							local bt = {}
							for bu, bw in _pr(bs) do
								if type(bu) == "string" and type(bw) == "table" then
									local x = _tn(bw.x or bw.X)
									local y = _tn(bw.y or bw.Y)
									local z = _tn(bw.z or bw.Z)
									if x and y and z then
										bt[bu] =
											{ name = bu, x = x, y = y, z = z, placeId = _tn(bw.placeId)
												or (game and game.PlaceId)
												or 0 }
									end
								end
							end
							MW.Waypoints = bt
						end
						function bq.saveWaypointsToDisk()
							bi.writeJson(bj.WAYPOINTS_FILE, MW.Waypoints)
						end
						function bq.listWaypointNames()
							local bs = {}
							for k in _pr(MW.Waypoints) do
								_tin(bs, k)
							end
							table.sort(bs)
							if #bs == 0 then
								_tin(bs, "None")
							end
							return bs
						end
						function bq.refreshWaypointDropdown()
							local bs = bq.listWaypointNames()
							if a7 and a7.Options and a7.Options.SavedWaypointPick then
								local dd = a7.Options.SavedWaypointPick
								if type(dd.SetValues) == "function" then
									_pc(dd.SetValues, dd, bs)
								end
							end
						end
						function bq.saveCurrentWaypoint(bs)
							local bt = bi.getRoot()
							if not bt then
								bi.notify("Waypoints", "Character root not ready", 2.5)
								return _F
							end
							local bu = bi.trim(bs)
							if #bu == 0 then
								local bw = 1
								while MW.Waypoints["Waypoint " .. _ts(bw)] ~= nil do
									bw += 1
								end
								bu = "Waypoint " .. _ts(bw)
							end
							local bw = bi.roundVector3(bt.Position)
								or { x = bt.Position.X, y = bt.Position.Y, z = bt.Position.Z }
							MW.Waypoints[bu] =
								{ name = bu, x = bw.x, y = bw.y, z = bw.z, placeId = (game and game.PlaceId) or 0 }
							bq.saveWaypointsToDisk()
							bq.refreshWaypointDropdown()
							bi.setControlValue("SavedWaypointPick", bu)
							bi.notify("Waypoints", _sf("Saved '%s' (%.1f, %.1f, %.1f)", bu, bw.x, bw.y, bw.z), 3)
							return _T
						end
						function bq.teleportToWaypoint(bs)
							local bt = bi.trim(bs)
							local bu = MW.Waypoints[bt]
							if not bu then
								bi.notify("Waypoints", "Select a saved waypoint first", 2.5)
								return _F
							end
							local bw = _vn(bu.x, bu.y, bu.z)
							return bl.teleportTo(_cf(bw))
						end
						function bq.deleteWaypoint(bs)
							local bt = bi.trim(bs)
							if not MW.Waypoints[bt] then
								bi.notify("Waypoints", "Waypoint not found: " .. bt, 2.5)
								return _F
							end
							MW.Waypoints[bt] = nil
							bq.saveWaypointsToDisk()
							bq.refreshWaypointDropdown()
							bi.notify("Waypoints", "Deleted waypoint: " .. bt, 2.5)
							return _T
						end
						function bq.clearPathVisuals()
							if MW.PathVisualFolder then
								_pc(function()
									MW.PathVisualFolder:Destroy()
								end)
								MW.PathVisualFolder = nil
							end
						end
						function bq.renderPathVisuals()
							bq.clearPathVisuals()
							if #MW.PathPoints == 0 or not bi.getFlag("ShowPathVisuals", _T) then
								return
							end
							local ws = bi.getWorkspace()
							if not ws then
								return
							end
							local bs = bi.buildInstance("Folder", { Name = "_KH_BN_Markers", Parent = ws })
							MW.PathVisualFolder = bs
							for i, pt in _ip(MW.PathPoints) do
								local bt = bi.buildInstance(
									"Part",
									{
										Name = "Node_" .. _ts(i),
										Anchored = _T,
										CanCollide = _F,
										Material = Enum.Material.Neon,
										Color = _cr(80, 210, 255),
										Size = _vn(1.2, 1.2, 1.2),
										Position = pt.pos,
										Transparency = 0.25,
										Parent = bs,
									}
								)
								if i > 1 then
									local bu = MW.PathPoints[i - 1].pos
									local bw = pt.pos - bu
									local bx = bw.Magnitude
									if bx > 0.2 then
										bi.buildInstance(
											"Part",
											{
												Name = "Seg_" .. _ts(i),
												Anchored = _T,
												CanCollide = _F,
												Material = Enum.Material.Neon,
												Color = _cr(0, 170, 255),
												Size = _vn(0.25, 0.25, bx),
												CFrame = _CF.lookAt(bu:Lerp(pt.pos, 0.5), pt.pos),
												Transparency = 0.45,
												Parent = bs,
											}
										)
									end
								end
								local _ = bt
							end
						end
						function bq.recordPathPoint()
							local bs = bi.getRoot()
							if not bs then
								bi.notify("Path Runner", "Character root not ready", 2.5)
								return nil
							end
							local bt = _tn(bi.getFlag("PathPointWait", 0.1)) or 0.1
							_tin(MW.PathPoints, { pos = bs.Position, cf = bs.CFrame, waitSec = bt })
							bq.renderPathVisuals()
							return #MW.PathPoints
						end
						function bq.undoPathPoint()
							if #MW.PathPoints == 0 then
								return _F
							end
							_trm(MW.PathPoints)
							bq.renderPathVisuals()
							return _T
						end
						function bq.clearPath()
							bq.stopPath()
							table.clear(MW.PathPoints)
							bq.clearPathVisuals()
						end
						function bq.stopPath()
							MW.PathRunning = _F
							MW.PathToken += 1
						end
						function bq.runPath(bs)
							if #MW.PathPoints == 0 then
								bi.notify("Path Runner", "Record at least one point first", 2.5)
								return _F
							end
							bq.stopPath()
							MW.PathRunning = _T
							local bt = MW.PathToken
							local bu = bs and 500 or 1
							_tks(function()
								for _ = 1, bu do
									if not MW.PathRunning or MW.PathToken ~= bt or MW.Unloaded then
										break
									end
									for _, pt in _ip(MW.PathPoints) do
										if not MW.PathRunning or MW.PathToken ~= bt or MW.Unloaded then
											break
										end
										local bw = _tn(bi.getFlag("TravelSpeed", 120)) or 120
										bl.teleportTo(pt.cf or _cf(pt.pos), nil, bw)
										local bx = _mc(_tn(pt.waitSec) or 0.05, 0, 5)
										if bx > 0 then
											_tkw(bx)
										end
									end
									if not bs then
										break
									end
									_tkw(0.05)
								end
								if MW.PathToken == bt then
									MW.PathRunning = _F
								end
							end)
							return _T
						end
						function bq.savePathToDisk(bs)
							if #MW.PathPoints == 0 then
								bi.notify("Path Runner", "No path points to save", 2.5)
								return _F
							end
							local bt = bi.trim(bs):gsub("[^%w_%-%s]", "")
							if #bt == 0 then
								bt = "path_" .. os.date("%H%M%S")
							end
							local bu = {}
							for _, pt in _ip(MW.PathPoints) do
								local r = bi.roundVector3(pt.pos) or { x = pt.pos.X, y = pt.pos.Y, z = pt.pos.Z }
								_tin(bu, { x = r.x, y = r.y, z = r.z, waitSec = pt.waitSec or 0.1 })
							end
							local bw = bj.PATH_DIR .. "/" .. bt .. ".json"
							if bi.writeJson(bw, bu) then
								bi.notify("Path Runner", "Saved path: " .. bt, 2.5)
								return _T
							end
							bi.notify("Path Runner", "Saved path in memory (disk write unavailable)", 2.5)
							return _F
						end
						function bq.loadPathFromDisk(bs)
							local bt = bi.trim(bs):gsub("[^%w_%-%s]", "")
							if #bt == 0 then
								bi.notify("Path Runner", "Enter a path name to load", 2.5)
								return _F
							end
							local bu = bj.PATH_DIR .. "/" .. bt .. ".json"
							local bw = bi.readJson(bu)
							if type(bw) ~= "table" or #bw == 0 then
								bi.notify("Path Runner", "Path not found: " .. bt, 2.5)
								return _F
							end
							bq.stopPath()
							table.clear(MW.PathPoints)
							for _, bx in _ip(bw) do
								if type(bx) == "table" then
									local x, y, z = _tn(bx.x), _tn(bx.y), _tn(bx.z)
									if x and y and z then
										local p = _vn(x, y, z)
										_tin(MW.PathPoints, { pos = p, cf = _cf(p), waitSec = _tn(bx.waitSec) or 0.1 })
									end
								end
							end
							bq.renderPathVisuals()
							bi.notify("Path Runner", _sf("Loaded '%s' (%d points)", bt, #MW.PathPoints), 2.5)
							return _T
						end
						function bq.setClickTeleport(bs)
							if MW.ClickTpConn then
								_pc(function()
									MW.ClickTpConn:Disconnect()
								end)
								MW.ClickTpConn = nil
							end
							if not bs then
								return
							end
							local bt = bi.UserInputService
							if not bt or type(bt.InputBegan) ~= "table" and _tf(bt.InputBegan) ~= "RBXScriptSignal" then
								return
							end
							MW.ClickTpConn = bi.safeConnect(bt.InputBegan, function(bu, bw)
								if bw or MW.Unloaded or not bi.getFlag("ClickTeleport", _F) then
									return
								end
								if not bu or bu.UserInputType ~= Enum.UserInputType.MouseButton1 then
									return
								end
								if bi.getFlag("ClickTpRequireCtrl", _T) then
									local bx = bt:IsKeyDown(Enum.KeyCode.LeftControl)
										or bt:IsKeyDown(Enum.KeyCode.RightControl)
									if not bx then
										return
									end
								end
								local bx = bi.getCamera()
								local ws = bi.getWorkspace()
								local by = bi.getCharacter()
								if not bx or not ws or not bt.GetMouseLocation then
									return
								end
								local bz, bA = _pc(bt.GetMouseLocation, bt)
								if not bz or not bA then
									return
								end
								local bB, bC = _pc(bx.ViewportPointToRay, bx, bA.X, bA.Y)
								if not bB or not bC then
									return
								end
								local bD = _RP.new()
								bD.FilterType = Enum.RaycastFilterType.Exclude
								bD.FilterDescendantsInstances = by and { by } or {}
								local bE, bF = _pc(ws.Raycast, ws, bC.Origin, bC.Direction * 1500, bD)
								if bE and bF and bF.Position then
									bl.teleportTo(_cf(bF.Position + _vn(0, 3.5, 0)), "Instant")
								end
							end)
						end
						function bq.checkWorldSpawns()
							if not bi.getFlag("WorldSpawnAlerts", _F) then
								return
							end
							local ws = bi.getWorkspace()
							if not ws then
								return
							end
							local bs = {
								{
									key = "MasterSpawned",
									active = (bi.getAttribute(ws, "MasterSpawned") == _T)
										or (bl.getNenWizardCFrame() ~= nil),
									title = "World Spawn",
									msg = "Nen Master spawned at the wizard spot",
								},
								{
									key = "FrostFangAlive",
									active = bi.getAttribute(ws, "FrostFangAlive") == _T,
									title = "World Boss",
									msg = "Frost Fang raid boss is active",
								},
								{
									key = "BlackMerchant",
									active = _tf(bi.getAttribute(ws, "BlackMerchantPosition")) == "Vector3",
									title = "Black Merchant",
									msg = "Black Merchant is currently spawned",
								},
							}
							for _, bt in _ip(bs) do
								if bt.active and not MW.SpawnAlertCache[bt.key] then
									MW.SpawnAlertCache[bt.key] = _T
									bi.notify(bt.title, bt.msg, 5)
								elseif not bt.active then
									MW.SpawnAlertCache[bt.key] = nil
								end
							end
						end
						function bq.applyVfxFilterToInstance(bs)
							if not bs or _tf(bs) ~= "Instance" then
								return
							end
							if
								bs:IsA("ParticleEmitter")
								or bs:IsA("Beam")
								or bs:IsA("Trail")
								or bs:IsA("Fire")
								or bs:IsA("Smoke")
							then
								if MW.VfxSaved[bs] == nil then
									local bt, en = _pc(function()
										return bs.Enabled
									end)
									if bt then
										MW.VfxSaved[bs] = en
									end
								end
								_pc(function()
									bs.Enabled = _F
								end)
							elseif _smt(bs.Name, "FX$") then
								if MW.VfxSaved[bs] == nil then
									MW.VfxSaved[bs] = bs.Parent
								end
								_pc(function()
									if bs:IsA("BasePart") then
										bs.Transparency = 1
									end
								end)
							end
						end
						function bq.setRemoveVFX(bs)
							if MW.VfxConn then
								_pc(function()
									MW.VfxConn:Disconnect()
								end)
								MW.VfxConn = nil
							end
							local ws = bi.getWorkspace()
							if not bs then
								for bt, bu in _pr(MW.VfxSaved) do
									if _tf(bt) == "Instance" and bt.Parent then
										if type(bu) == "boolean" then
											_pc(function()
												bt.Enabled = bu
											end)
										elseif bt:IsA("BasePart") then
											_pc(function()
												bt.Transparency = 0
											end)
										end
									end
								end
								table.clear(MW.VfxSaved)
								return
							end
							if not ws then
								return
							end
							for _, bt in _ip(ws:GetDescendants()) do
								bq.applyVfxFilterToInstance(bt)
							end
							MW.VfxConn = bi.safeConnect(ws.DescendantAdded, function(bt)
								if bi.getFlag("RemoveCombatVFX", _F) and not MW.Unloaded then
									bq.applyVfxFilterToInstance(bt)
								end
							end)
						end
						function bq.applyLowGraphicsToInstance(bs)
							if not bs or _tf(bs) ~= "Instance" then
								return
							end
							if bs:IsA("BasePart") then
								if MW.LowGfxSaved[bs] == nil then
									local bt, bu = _pc(function()
										return bs.Material
									end)
									local bw, cs = _pc(function()
										return bs.CastShadow
									end)
									MW.LowGfxSaved[bs] = { Material = bt and bu or nil, CastShadow = bw and cs or nil }
								end
								_pc(function()
									bs.Material = Enum.Material.SmoothPlastic
									bs.CastShadow = _F
								end)
							elseif bs:IsA("Decal") or bs:IsA("Texture") then
								if MW.LowGfxSaved[bs] == nil then
									local bt, tr = _pc(function()
										return bs.Transparency
									end)
									MW.LowGfxSaved[bs] = { Transparency = bt and tr or 0 }
								end
								_pc(function()
									bs.Transparency = 1
								end)
							end
						end
						function bq.setLowGraphics(bs)
							if MW.LowGfxConn then
								_pc(function()
									MW.LowGfxConn:Disconnect()
								end)
								MW.LowGfxConn = nil
							end
							local ws = bi.getWorkspace()
							local bt = bi.resolveExec("settings")
							if not bs then
								if MW.Saved.QualityLevel ~= nil and type(bt) == "function" then
									_pc(function()
										bt().Rendering.QualityLevel = MW.Saved.QualityLevel
									end)
									MW.Saved.QualityLevel = nil
								end
								for bu, bw in _pr(MW.LowGfxSaved) do
									if _tf(bu) == "Instance" and bu.Parent and type(bw) == "table" then
										_pc(function()
											if bw.Material ~= nil then
												bu.Material = bw.Material
											end
											if bw.CastShadow ~= nil then
												bu.CastShadow = bw.CastShadow
											end
											if bw.Transparency ~= nil then
												bu.Transparency = bw.Transparency
											end
										end)
									end
								end
								table.clear(MW.LowGfxSaved)
								return
							end
							if type(bt) == "function" then
								_pc(function()
									local r = bt().Rendering
									if MW.Saved.QualityLevel == nil then
										MW.Saved.QualityLevel = r.QualityLevel
									end
									r.QualityLevel = Enum.QualityLevel.Level01
								end)
							end
							if ws then
								for _, bu in _ip(ws:GetDescendants()) do
									bq.applyLowGraphicsToInstance(bu)
								end
								MW.LowGfxConn = bi.safeConnect(ws.DescendantAdded, function(bu)
									if bi.getFlag("LowGraphics", _F) and not MW.Unloaded then
										bq.applyLowGraphicsToInstance(bu)
									end
								end)
							end
						end
						function bq.isInsideCharacter(bs)
							local bt = bs and bs.Parent or nil
							local ws = bi.getWorkspace()
							local bu = 0
							while bt and bt ~= ws and bu < 16 do
								bu += 1
								if bi.safeFindFirstChildOfClass(bt, "Humanoid") then
									return _T
								end
								bt = bt.Parent
							end
							return _F
						end
						function bq.applyWorldTintToInstance(bs, bt)
							if not bs or _tf(bs) ~= "Instance" or not bs:IsA("BasePart") then
								return
							end
							if bq.isInsideCharacter(bs) then
								return
							end
							if MW.TintSaved[bs] == nil then
								local bu, bw = _pc(function()
									return bs.Color
								end)
								if bu and bw then
									MW.TintSaved[bs] = bw
								end
							end
							_pc(function()
								bs.Color = bt
							end)
						end
						function bq.setWorldTint(bs)
							if MW.TintConn then
								_pc(function()
									MW.TintConn:Disconnect()
								end)
								MW.TintConn = nil
							end
							local ws = bi.getWorkspace()
							if not bs then
								for bt, bu in _pr(MW.TintSaved) do
									if _tf(bt) == "Instance" and bt.Parent then
										_pc(function()
											bt.Color = bu
										end)
									end
								end
								table.clear(MW.TintSaved)
								return
							end
							if not ws then
								return
							end
							local bt = bi.getFlag("WorldTintColor", _cr(95, 135, 220))
							if _tf(bt) ~= "Color3" then
								bt = _cr(95, 135, 220)
							end
							for _, bu in _ip(ws:GetDescendants()) do
								bq.applyWorldTintToInstance(bu, bt)
							end
							MW.TintConn = bi.safeConnect(ws.DescendantAdded, function(bu)
								if bi.getFlag("WorldTint", _F) and not MW.Unloaded then
									local c = bi.getFlag("WorldTintColor", _cr(95, 135, 220))
									if _tf(c) == "Color3" then
										bq.applyWorldTintToInstance(bu, c)
									end
								end
							end)
						end
						function bq.applyFpsCap(bs)
							local bt = bi.resolveExec("setfpscap")
							if type(bt) ~= "function" then
								return _F
							end
							if bs then
								local bu = _mc(_tn(bi.getFlag("FPSCapValue", 120)) or 120, 15, 999)
								_pc(bt, bu)
							else
								_pc(bt, 999)
							end
							return _T
						end
					end
					do
						function br.formatPrivateCode(bs)
							local s = _ts(bs or ""):gsub("%s+", ""):upper()
							return s
						end
						function br.joinPrivateServer(bs)
							local bt = br.formatPrivateCode(bs)
							if #bt ~= 7 or not bt:match("^[A-Z0-9]+$") then
								bi.notify("Private Server", "Private server codes are 7 letters and numbers", 3.5)
								return _F
							end
							local ok, bu = bi.invokeServiceFunc("ServersService", "join_private_server", bt)
							if ok and bu then
								bi.notify("Private Server", "Joining your private server", 4)
								return _T
							end
							bi.notify("Private Server", "Couldn't find that server", 3)
							return _F
						end
						function br.fetchPublicServers(bs)
							local bt = {}
							local bu = bi.HttpService
							if not game or not bu then
								return bt
							end
							local bw = (bs == "Asc") and "Asc" or "Desc"
							local bx = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								_tn(game.PlaceId) or 0,
								bw
							)
							local ok, by = _pc(game.HttpGet, game, bx)
							if not ok or type(by) ~= "string" then
								return bt
							end
							local bz, bA = _pc(bu.JSONDecode, bu, by)
							if not bz or type(bA) ~= "table" or type(bA.data) ~= "table" then
								return bt
							end
							for _, bB in _ip(bA.data) do
								if type(bB) == "table" and bB.id and bB.id ~= game.JobId then
									local bC = _tn(bB.playing) or 0
									local bD = _tn(bB.maxPlayers) or 100
									if bC < bD then
										_tin(bt, bB)
									end
								end
							end
							return bt
						end
						function br.refreshServerList()
							local bs = br.fetchPublicServers("Desc")
							table.clear(MW.ServerMap)
							table.clear(MW.ServerLabels)
							for bt, bu in _ip(bs) do
								local bw = bu.ping and (_ts(bu.ping) .. " ms") or ""
								local bx =
									_sf("#%d  %d/%d players  %s", bt, _tn(bu.playing) or 0, _tn(bu.maxPlayers) or 0, bw)
								MW.ServerLabels[bt] = bx
								MW.ServerMap[bx] = bu.id
							end
							if #MW.ServerLabels == 0 then
								MW.ServerLabels[1] = "No other servers"
							end
							if
								a7
								and a7.Options
								and a7.Options.ServerPick
								and type(a7.Options.ServerPick.SetValues) == "function"
							then
								_pc(a7.Options.ServerPick.SetValues, a7.Options.ServerPick, MW.ServerLabels)
							end
							return #bs
						end
						function br.hopToPickedServer(bs)
							local bt = MW.ServerMap[_ts(bs or "")]
							if not bt then
								bi.notify("Server Browser", "Pick a server first", 2.5)
								return _F
							end
							local bu = bi.TeleportService
							local lp = bi.getLocalPlayer()
							if bu and lp then
								bi.safeCall("JoinPickedServer", bu.TeleportToPlaceInstance, bu, game.PlaceId, bt, lp)
								return _T
							end
							return _F
						end
						function br.smartServerHop(bs)
							local bt = _ts(bs or bi.getFlag("HopTo", "Random"))
							local bu = (bt == "Smallest") and "Asc" or "Desc"
							local bw = br.fetchPublicServers(bu)
							if #bw == 0 then
								bi.notify("Server Hop", "No open public servers found", 3)
								return _F
							end
							local bx = nil
							if bt == "Smallest" then
								table.sort(bw, function(a, b)
									return (_tn(a.playing) or 999) < (_tn(b.playing) or 999)
								end)
								bx = bw[1]
							elseif bt == "Fullest" then
								table.sort(bw, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
								bx = bw[1]
							elseif bt == "Lowest Ping" then
								table.sort(bw, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
								bx = bw[1]
							else
								bx = bw[math.random(1, #bw)]
							end
							if not bx or not bx.id then
								bi.notify("Server Hop", "No suitable server found", 3)
								return _F
							end
							local by = bi.TeleportService
							local lp = bi.getLocalPlayer()
							if by and lp then
								bi.notify(
									"Server Hop",
									_sf(
										"Hopping (%s): %d/%d players",
										bt,
										_tn(bx.playing) or 0,
										_tn(bx.maxPlayers) or 0
									),
									3
								)
								bi.safeCall("SmartHop", by.TeleportToPlaceInstance, by, game.PlaceId, bx.id, lp)
								return _T
							end
							return _F
						end
						function br.rejoinSameSpot()
							local bs = bi.getRoot()
							if bs then
								local bt = bi.roundVector3(bs.Position)
									or { x = bs.Position.X, y = bs.Position.Y, z = bs.Position.Z }
								bi.writeJson(
									bj.REJOIN_SPOT_FILE,
									{
										placeId = game and game.PlaceId or 0,
										jobId = game and game.JobId or "",
										x = bt.x,
										y = bt.y,
										z = bt.z,
										savedAt = os.time(),
									}
								)
							end
							local bt = bi.TeleportService
							local lp = bi.getLocalPlayer()
							if bt and lp then
								bi.notify("Rejoin", "Rejoining same server and spot...", 3)
								bi.safeCall(
									"RejoinSameSpot",
									bt.TeleportToPlaceInstance,
									bt,
									game.PlaceId,
									game.JobId,
									lp
								)
								return _T
							end
							return _F
						end
						function br.restoreSavedRejoinSpot()
							local bs = bi.readJson(bj.REJOIN_SPOT_FILE)
							if type(bs) ~= "table" then
								return _F
							end
							bi.deleteFile(bj.REJOIN_SPOT_FILE)
							if _tn(bs.placeId) ~= _tn(game and game.PlaceId or 0) then
								return _F
							end
							local x, y, z = _tn(bs.x), _tn(bs.y), _tn(bs.z)
							if x and y and z then
								_tks(function()
									local bt = 0
									while not bi.getRoot() and not MW.Unloaded and bt < 40 do
										bt += 1
										_tkw(0.15)
									end
									if bi.getRoot() and not MW.Unloaded then
										bl.teleportTo(_cf(x, y + 2, z), "Instant")
										bi.notify("Rejoin", "Returned to previous spot", 3)
									end
								end)
								return _T
							end
							return _F
						end
						function br.setKickTimer(bs)
							MW.KickActive = bs == _T
							if not bs then
								MW.KickDeadline = 0
								return
							end
							local bt = _mx(1, _tn(bi.getFlag("KickTimerMins", 30)) or 30)
							MW.KickDeadline = bi.now() + bt * 60
							bi.notify("Kick Timer", "Will leave server in " .. _ts(bt) .. " minutes", 3)
						end
						function br.stepKickTimer()
							if not MW.KickActive or MW.KickDeadline <= 0 then
								return
							end
							if bi.now() >= MW.KickDeadline then
								MW.KickActive = _F
								MW.KickDeadline = 0
								bi.setControlValue("KickTimerEnabled", _F)
								local lp = bi.getLocalPlayer()
								if lp and type(lp.Kick) == "function" then
									_pc(lp.Kick, lp, "Katalyst Kick Timer elapsed")
								end
							end
						end
						function br.stepProximityAlert()
							if not bi.getFlag("ProximityAlert", _F) then
								return
							end
							local bs = bi.getRoot()
							local lp = bi.getLocalPlayer()
							local bt = bi.Players
							if not bs or not bt then
								return
							end
							local bu = _mx(10, _tn(bi.getFlag("ProximityAlertDist", 85)) or 85)
							local bw = bi.now()
							for _, bx in _ip(bt:GetPlayers()) do
								if bx ~= lp then
									local by = bi.getRoot(bi.getCharacter(bx))
									if by then
										local d = (by.Position - bs.Position).Magnitude
										if d <= bu then
											local bz = MW.ProximityCooldowns[bx.Name] or 0
											if bw - bz > 15 then
												MW.ProximityCooldowns[bx.Name] = bw
												bi.notify("Proximity Alert", _sf("%s is nearby [%.0fm]", bx.Name, d), 4)
											end
										end
									end
								end
							end
						end
						function br.attachChatListener(bs)
							if not bs or MW.ChatConns[bs] then
								return
							end
							if bs.Chatted and type(bs.Chatted.Connect) == "function" then
								local ok, bt = _pc(bs.Chatted.Connect, bs.Chatted, function(bu)
									if not MW.Unloaded and bi.getFlag("LogPlayerChat", _F) then
										_tin(MW.ChatLog, _sf("[%s]: %s", _ts(bs.Name), _ts(bu)))
										while #MW.ChatLog > 40 do
											_trm(MW.ChatLog, 1)
										end
									end
								end)
								if ok and bt then
									MW.ChatConns[bs] = bt
								end
							end
						end
						function br.setChatLogging(bs)
							bi.disconnectBucket(MW.ChatConns)
							if not bs then
								return
							end
							local bt = bi.Players
							if not bt then
								return
							end
							for _, bu in _ip(bt:GetPlayers()) do
								br.attachChatListener(bu)
							end
							bi.trackConn(
								MW.Conns,
								"ChatPlayerAdded",
								bi.safeConnect(bt.PlayerAdded, function(bu)
									if bi.getFlag("LogPlayerChat", _F) and not MW.Unloaded then
										br.attachChatListener(bu)
									end
								end)
							)
						end
						function br.setAntiKick(bs)
							a_.AntiKick = bs == _T
							if not bs or MW.AntiKickInstalled then
								return
							end
							local bt = bi.resolveExec("hookmetamethod")
							local bu = bi.resolveExec("newcclosure")
							local bw = bi.resolveExec("getnamecallmethod")
							local bx = bi.resolveExec("checkcaller")
							if type(bt) ~= "function" or type(bu) ~= "function" or type(bw) ~= "function" then
								return
							end
							local lp = bi.getLocalPlayer()
							MW.AntiKickInstalled = _T
							_pc(function()
								local by
								by = bt(
									game,
									"__namecall",
									bu(function(self, ...)
										if a_.AntiKick and lp and self == lp then
											local bz = type(bx) == "function" and bx() or _F
											if not bz and _slw(_ts(bw() or "")) == "kick" then
												return nil
											end
										end
										return by(self, ...)
									end)
								)
								MW.OrigNamecall = by
							end)
						end
					end
					do
						local function bs(bt, bu, bw)
							if not bt or type(bt.AddToggle) ~= "function" or bi.hasControl(bu) then
								return nil
							end
							return bt:AddToggle(bu, bw)
						end
						local function bt(bu, bw, bx)
							if not bu or type(bu.AddSlider) ~= "function" or bi.hasControl(bw) then
								return nil
							end
							return bu:AddSlider(bw, bx)
						end
						local function bu(bw, bx, by)
							if not bw or type(bw.AddDropdown) ~= "function" or bi.hasControl(bx) then
								return nil
							end
							return bw:AddDropdown(bx, by)
						end
						local function bw(bx, by, bz)
							if not bx or type(bx.AddInput) ~= "function" or bi.hasControl(by) then
								return nil
							end
							return bx:AddInput(by, bz)
						end
						local function bx(by, bz, bA)
							if not by or type(by.AddColorPicker) ~= "function" or bi.hasControl(bz) then
								return nil
							end
							return by:AddColorPicker(bz, bA)
						end
						if bd and type(bd.AddGroupbox) == "function" then
							local by = bd:AddGroupbox("Movement Bypasses & Extras", "zap")
							bs(by, "QDNoSlow", {
								Text = "No Slowdown",
								Description = "Prevents skills and blocking from dropping walkspeed",
								Default = _F,
								Callback = function(bz)
									a_.QDNoSlow = bz
									if not bz and not bi.getFlag("WalkSpeedToggle", _F) then
										local bA = bi.getHumanoid()
										if bA and MW.Saved.WalkSpeed ~= nil then
											bA.WalkSpeed = MW.Saved.WalkSpeed
										end
									end
								end,
							})
							bt(by, "NoSlowMinSpeed", {
								Text = "No Slow Min Speed",
								Default = 16,
								Min = 12,
								Max = 60,
								Decimals = 0,
								Callback = function(bz)
									a_.NoSlowMinSpeed = _tn(bz) or 16
								end,
							})
							bs(by, "NoDashCooldown", {
								Text = "No Dash Cooldown",
								Description = "Clears DashCooldown state and MovementController cooldown",
								Default = _F,
								Callback = function(bz)
									a_.NoDashCooldown = bz
									if bz then
										bk.stepNoDashCooldown()
									end
								end,
							})
							bs(by, "JumpPowerToggle", {
								Text = "Custom Jump Power",
								Default = _F,
								Callback = function(bz)
									a_.JumpPowerToggle = bz
									bk.stepJumpEnhancements()
								end,
							})
							bt(by, "JumpPowerValue", {
								Text = "Jump Power",
								Default = 75,
								Min = 30,
								Max = 250,
								Decimals = 0,
								Callback = function(bz)
									a_.JumpPowerValue = _tn(bz) or 75
								end,
							})
							bs(by, "BunnyHop", {
								Text = "Bunny Hop",
								Description = "Auto jumps while moving and boosts air speed",
								Default = _F,
								Callback = function(bz)
									a_.BunnyHop = bz
								end,
							})
							bt(by, "BHopBoost", {
								Text = "Bunny Hop Speed",
								Default = 32,
								Min = 16,
								Max = 140,
								Decimals = 0,
								Callback = function(bz)
									a_.BHopBoost = _tn(bz) or 32
								end,
							})
							bs(by, "AirWalk", {
								Text = "Air Walk",
								Description = "Spawns an invisible platform under your feet (Space/Ctrl adjusts height)",
								Default = _F,
								Callback = function(bz)
									a_.AirWalk = bz
									bk.stepAirWalk()
								end,
							})
							bs(by, "SwimSpeedToggle", {
								Text = "Swim Speed Boost",
								Default = _F,
								Callback = function(bz)
									a_.SwimSpeedToggle = bz
								end,
							})
							bt(by, "SwimSpeedValue", {
								Text = "Swim Speed",
								Default = 60,
								Min = 20,
								Max = 180,
								Decimals = 0,
								Callback = function(bz)
									a_.SwimSpeedValue = _tn(bz) or 60
								end,
							})
							bs(by, "NoFallDamage", {
								Text = "No Fall Damage",
								Description = "Disables FallingDown/Ragdoll states and clamps fall velocity",
								Default = _F,
								Callback = function(bz)
									a_.NoFallDamage = bz
									bk.applyNoFallDamage(bz)
								end,
							})
							bs(by, "VoidGuard", {
								Text = "Anti-Void Rescue",
								Description = "Prevents void destruction and teleports back to last safe ground",
								Default = _F,
								Callback = function(bz)
									a_.VoidGuard = bz
									bk.setVoidGuard(bz)
								end,
							})
							bt(by, "VoidFloorY", {
								Text = "Void Rescue Y",
								Default = -150,
								Min = -500,
								Max = 0,
								Decimals = 0,
								Callback = function(bz)
									a_.VoidFloorY = _tn(bz) or -150
								end,
							})
							bs(by, "SpinBot", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(bz)
									a_.SpinBot = bz
								end,
							})
							bt(by, "SpinSpeed", {
								Text = "Spin Speed (deg/s)",
								Default = 720,
								Min = 60,
								Max = 2160,
								Decimals = 0,
								Callback = function(bz)
									a_.SpinSpeed = _tn(bz) or 720
								end,
							})
							bs(by, "LocalInvisible", {
								Text = "Invisible (Client)",
								Description = "Make yourself invisible on your screen",
								Default = _F,
								Callback = function(bz)
									a_.LocalInvisible = bz
									bk.setLocalInvisible(bz)
								end,
							})
							local bz = bd:AddGroupbox("Orbit & Animations", "orbit")
							local bA = bl.listPlayerNames(_F, "None")
							bu(bz, "OrbitTarget", {
								Text = "Orbit Target",
								Values = bA,
								Default = bA[1] or "None",
								Callback = function(bB)
									a_.OrbitTarget = _ts(bB or "")
								end,
							})
							bz:AddButton({
								Text = "Refresh Orbit Targets",
								Callback = function()
									local bB = bl.listPlayerNames(_F, "None")
									if
										a7
										and a7.Options
										and a7.Options.OrbitTarget
										and type(a7.Options.OrbitTarget.SetValues) == "function"
									then
										_pc(a7.Options.OrbitTarget.SetValues, a7.Options.OrbitTarget, bB)
									end
									if
										a7
										and a7.Options
										and a7.Options.SpectateTargetName
										and type(a7.Options.SpectateTargetName.SetValues) == "function"
									then
										_pc(a7.Options.SpectateTargetName.SetValues, a7.Options.SpectateTargetName, bB)
									end
								end,
							})
							bs(bz, "AttachTarget", {
								Text = "Attach Target",
								Default = _F,
								Callback = function(v)
									a_.AttachTarget = v == _T
									local _c = workspace:FindFirstChild("Campires")
									local _d = workspace:FindFirstChild("DobtsTwfpit")
								end,
							})
							bs(bz, "OrbitPlayer", {
								Text = "Orbit Player",
								Description = "Circles around them smoothly",
								Default = _F,
								Callback = function(bB)
									a_.OrbitPlayer = bB
									if not bB and MW.OrbitSavedCF then
										local r = bi.getRoot()
										if r then
											_pc(function()
												r.CFrame = MW.OrbitSavedCF
											end)
										end
										MW.OrbitSavedCF = nil
									end
								end,
							})
							bt(bz, "OrbitRadius", {
								Text = "Orbit Radius",
								Default = 10,
								Min = 2,
								Max = 45,
								Decimals = 0,
								Callback = function(bB)
									a_.OrbitRadius = _tn(bB) or 10
								end,
							})
							bt(bz, "OrbitSpeed", {
								Text = "Orbit Speed",
								Default = 3,
								Min = 1,
								Max = 15,
								Decimals = 1,
								Callback = function(bB)
									a_.OrbitSpeed = _tn(bB) or 3
								end,
							})
							bt(bz, "OrbitHeight", {
								Text = "Orbit Y Offset",
								Default = 2,
								Min = -15,
								Max = 25,
								Decimals = 0,
								Callback = function(bB)
									a_.OrbitHeight = _tn(bB) or 2
								end,
							})
							bz:AddButton({
								Text = "Fling Impulse (Self)",
								Callback = function()
									bk.flingSelfImpulse()
								end,
							})
							bz:AddDivider()
							bw(bz, "PlayAnimId", {
								Text = "Animation ID",
								Default = "",
								Placeholder = "Numeric rbxassetid...",
								Callback = function(bB)
									a_.PlayAnimId = _ts(bB or "")
								end,
							})
							bz:AddButton({
								Text = "Play Animation",
								Callback = function()
									bk.playCustomAnimation(bi.getFlag("PlayAnimId", ""))
								end,
							})
							bz:AddButton({
								Text = "Stop Animation",
								Callback = function()
									bk.stopCustomAnimation()
									bi.notify("Animation", "Stopped custom animation", 2)
								end,
							})
							local bB = bd:AddGroupbox("Camera & Freecam", "camera")
							local bC = bs(bB, "FreeCam", {
								Text = "Freecam",
								Description = "Detach camera (WASD + E/Q + Right-Click look)",
								Default = _F,
								Callback = function(bD)
									a_.FreeCam = bD
									bo.setFreecam(bD)
								end,
							})
							if bC and a7 and type(a7.BindKeybind) == "function" then
								_pc(a7.BindKeybind, a7, bC, { Default = Enum.KeyCode.G, Mode = "Toggle" })
							end
							bt(bB, "FreeCamSpeed", {
								Text = "Freecam Speed",
								Default = 70,
								Min = 10,
								Max = 300,
								Decimals = 0,
								Callback = function(bD)
									a_.FreeCamSpeed = _tn(bD) or 70
								end,
							})
							bs(bB, "FreecamAnchorChar", {
								Text = "Anchor Character In Freecam",
								Default = _T,
								Callback = function(bD)
									a_.FreecamAnchorChar = bD
								end,
							})
							bs(bB, "CustomFOV", {
								Text = "Custom FOV",
								Description = "Change how wide your view is",
								Default = _F,
								Callback = function(bD)
									a_.CustomFOV = bD
									bo.stepFOV()
								end,
							})
							bt(bB, "FOVAngle", {
								Text = "FOV Angle",
								Default = 90,
								Min = 40,
								Max = 120,
								Decimals = 0,
								Callback = function(bD)
									a_.FOVAngle = _tn(bD) or 90
								end,
							})
							bs(bB, "InfiniteZoom", {
								Text = "Infinite Zoom",
								Default = _F,
								Callback = function(bD)
									a_.InfiniteZoom = bD
									bo.setInfiniteZoom(bD)
								end,
							})
							bu(bB, "SpectateTargetName", {
								Text = "Spectate Player",
								Values = bA,
								Default = bA[1] or "None",
								Callback = function(bD)
									a_.SpectateTargetName = _ts(bD or "")
								end,
							})
							bs(bB, "SpectatePlayer", {
								Text = "Spectate / Stop",
								Default = _F,
								Callback = function(bD)
									a_.SpectatePlayer = bD
									if not bD then
										bo.stopSpectate()
									end
								end,
							})
							local bD = bd:AddGroupbox("World NPCs & Spawn Teleports", "compass")
							bu(bD, "MoveTravelMode", {
								Text = "Teleport Mode",
								Values = bj.TravelModes,
								Default = "Smooth Tween",
								Callback = function(bE)
									a_.MoveTravelMode = _ts(bE or "Smooth Tween")
								end,
							})
							local bE = bl.listBetterDialogNpcs()
							if #bE == 0 then
								bE = { "Raids", "Black Merchant" }
							end
							bu(bD, "DialogNpcPick", {
								Text = "Dialog NPC",
								Values = bE,
								Default = bE[1] or "Raids",
								Callback = function(bF)
									a_.DialogNpcPick = _ts(bF or "")
								end,
							})
							bD:AddButton({
								Text = "Refresh Dialog NPCs",
								Callback = function()
									local bF = bl.listBetterDialogNpcs()
									if #bF == 0 then
										bF = { "None" }
									end
									if
										a7
										and a7.Options
										and a7.Options.DialogNpcPick
										and type(a7.Options.DialogNpcPick.SetValues) == "function"
									then
										_pc(a7.Options.DialogNpcPick.SetValues, a7.Options.DialogNpcPick, bF)
									end
								end,
							})
							bD:AddButton({
								Text = "Teleport To Dialog NPC",
								Callback = function()
									local bF = _ts(bi.getFlag("DialogNpcPick", ""))
									local cf = bl.findAreaCFrame(bF)
									if cf then
										bl.teleportTo(cf)
									else
										bi.notify("NPC Teleport", "Dialog NPC not found: " .. bF, 3)
									end
								end,
							})
							bD:AddButton({
								Text = "TP Mines Quest Board",
								Callback = function()
									bl.teleportTo(bl.getMinesQuestBoardCFrame())
								end,
							})
							bD:AddButton({
								Text = "TP Black Merchant",
								Callback = function()
									local bF = bl.getBlackMerchantPosition()
									if bF then
										bl.teleportTo(_cf(bF + _vn(0, 4, 0)))
									else
										bi.notify("Black Merchant", "Black Merchant position not active", 3)
									end
								end,
							})
							bD:AddButton({
								Text = "TP Frost Fang Spawn",
								Callback = function()
									local bF = bl.getFrostFangPosition()
									if bF then
										bl.teleportTo(_cf(bF + _vn(0, 6, 6)))
									else
										bi.notify("Frost Fang", "Frost Fang spawn not active right now", 3)
									end
								end,
							})
							bD:AddButton({
								Text = "Interact Nearest Prompt",
								Callback = function()
									local bF, bG = bl.findNearestPrompt(45)
									if bF then
										bi.triggerPrompt(bF)
										bi.notify("Interact", _sf("Triggered %s (%.0fm)", bF.Name, bG), 2)
									else
										bi.notify("Interact", "No enabled ProximityPrompt within 45m", 2.5)
									end
								end,
							})
							bs(bD, "ClickTeleport", {
								Text = "Click Teleport",
								Description = "Teleports to mouse raycast hit (Ctrl+Click by default)",
								Default = _F,
								Callback = function(bF)
									a_.ClickTeleport = bF
									bq.setClickTeleport(bF)
								end,
							})
							bs(bD, "ClickTpRequireCtrl", {
								Text = "Click TP Requires Ctrl",
								Default = _T,
								Callback = function(bF)
									a_.ClickTpRequireCtrl = bF
								end,
							})
							bs(bD, "WorldSpawnAlerts", {
								Text = "World Spawn Alerts",
								Description = "Notifies when Nen Master, Frost Fang, or Black Merchant spawns",
								Default = _F,
								Callback = function(bF)
									a_.WorldSpawnAlerts = bF
								end,
							})
							local bF = bd:AddGroupbox("Waypoints & Path Runner", "map")
							bw(bF, "WaypointNameInput", {
								Text = "Waypoint / Path Name",
								Default = "",
								Placeholder = "spot_1...",
								Callback = function(bG)
									a_.WaypointNameInput = _ts(bG or "")
								end,
							})
							local bG = bq.listWaypointNames()
							bu(bF, "SavedWaypointPick", {
								Text = "Saved Waypoints",
								Values = bG,
								Default = bG[1] or "None",
								Callback = function(bH)
									a_.SavedWaypointPick = _ts(bH or "")
								end,
							})
							bF:AddButton({
								Text = "Save Current Waypoint",
								Callback = function()
									bq.saveCurrentWaypoint(bi.getFlag("WaypointNameInput", ""))
								end,
							})
							bF:AddButton({
								Text = "Teleport To Waypoint",
								Callback = function()
									bq.teleportToWaypoint(bi.getFlag("SavedWaypointPick", ""))
								end,
							})
							bF:AddButton({
								Text = "Delete Waypoint",
								Callback = function()
									bq.deleteWaypoint(bi.getFlag("SavedWaypointPick", ""))
								end,
							})
							bF:AddButton({
								Text = "Copy Coordinates",
								Callback = function()
									local bH = bi.getRoot()
									if not bH then
										bi.notify("Coordinates", "Character root not ready", 2.5)
										return
									end
									local bI = _sf("%.1f, %.1f, %.1f", bH.Position.X, bH.Position.Y, bH.Position.Z)
									if bi.copyToClipboard(bI) then
										bi.notify("Coordinates", "Copied: " .. bI, 2.5)
									else
										bi.notify("Coordinates", bI, 4)
									end
								end,
							})
							bF:AddDivider()
							bs(bF, "ShowPathVisuals", {
								Text = "Show Path Markers",
								Default = _T,
								Callback = function(bH)
									a_.ShowPathVisuals = bH
									bq.renderPathVisuals()
								end,
							})
							bs(bF, "PathLoopEnabled", {
								Text = "Loop Recorded Path",
								Default = _F,
								Callback = function(bH)
									a_.PathLoopEnabled = bH
								end,
							})
							bt(bF, "PathPointWait", {
								Text = "Point Dwell (s)",
								Default = 0.1,
								Min = 0,
								Max = 3,
								Decimals = 2,
								Callback = function(bH)
									a_.PathPointWait = _tn(bH) or 0.1
								end,
							})
							bF:AddButton({
								Text = "Record Path Point",
								Callback = function()
									local bH = bq.recordPathPoint()
									if bH then
										bi.notify("Path Runner", "Recorded point #" .. _ts(bH), 2)
									end
								end,
							})
							bF:AddButton({
								Text = "Undo Last Point",
								Callback = function()
									if bq.undoPathPoint() then
										bi.notify("Path Runner", _ts(#MW.PathPoints) .. " points remaining", 2)
									end
								end,
							})
							bF:AddButton({
								Text = "Run Path",
								Callback = function()
									bq.runPath(bi.getFlag("PathLoopEnabled", _F))
								end,
							})
							bF:AddButton({
								Text = "Stop Path",
								Callback = function()
									bq.stopPath()
									bi.notify("Path Runner", "Path stopped", 2)
								end,
							})
							bF:AddButton({
								Text = "Save Path JSON",
								Callback = function()
									bq.savePathToDisk(bi.getFlag("WaypointNameInput", ""))
								end,
							})
							bF:AddButton({
								Text = "Load Path JSON",
								Callback = function()
									bq.loadPathFromDisk(bi.getFlag("WaypointNameInput", ""))
								end,
							})
							bF:AddButton({
								Text = "Clear Path",
								Callback = function()
									bq.clearPath()
									bi.notify("Path Runner", "Cleared all path points", 2)
								end,
							})
							local bH = bd:AddGroupbox("World Visuals & FPS", "sun")
							bs(bH, "LowGraphics", {
								Text = "Low Graphics (FPS Boost)",
								Description = "Lowers render quality and simplifies part materials",
								Default = _F,
								Callback = function(bI)
									a_.LowGraphics = bI
									bq.setLowGraphics(bI)
								end,
							})
							bs(bH, "RemoveCombatVFX", {
								Text = "Remove World & Combat VFX",
								Description = "Disables particles, beams, trails, and *FX effects",
								Default = _F,
								Callback = function(bI)
									a_.RemoveCombatVFX = bI
									bq.setRemoveVFX(bI)
								end,
							})
							local bI = bs(bH, "WorldTint", {
								Text = "World Color Tint",
								Description = "Tint the entire map with a custom color",
								Default = _F,
								Callback = function(bJ)
									a_.WorldTint = bJ
									bq.setWorldTint(bJ)
								end,
							})
							if bI then
								bx(bH, "WorldTintColor", {
									Text = "Map Tint Color",
									Default = _cr(95, 135, 220),
									Callback = function(bJ)
										a_.WorldTintColor = bJ
										if bi.getFlag("WorldTint", _F) then
											bq.setWorldTint(_T)
										end
									end,
								})
							end
							bs(bH, "FPSCapToggle", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(bJ)
									a_.FPSCapToggle = bJ
									bq.applyFpsCap(bJ)
								end,
							})
							bt(bH, "FPSCapValue", {
								Text = "FPS Cap",
								Default = 120,
								Min = 15,
								Max = 360,
								Decimals = 0,
								Callback = function(bJ)
									a_.FPSCapValue = _tn(bJ) or 120
									if bi.getFlag("FPSCapToggle", _F) then
										bq.applyFpsCap(_T)
									end
								end,
							})
						end
						if be and type(be.AddGroupbox) == "function" then
							local by = be:AddGroupbox("Server Browser, Private & Alerts", "globe")
							bw(by, "MenuPrivateCode", {
								Text = "Private Server Code",
								Default = "",
								Placeholder = "7-char code...",
								Callback = function(bz)
									a_.MenuPrivateCode = _ts(bz or "")
								end,
							})
							by:AddButton({
								Text = "Join Private Server",
								Callback = function()
									br.joinPrivateServer(bi.getFlag("MenuPrivateCode", ""))
								end,
							})
							bu(by, "HopTo", {
								Text = "Hop To",
								Description = "Which server a hop picks",
								Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
								Default = "Random",
								Callback = function(bz)
									a_.HopTo = _ts(bz or "Random")
								end,
							})
							by:AddButton({
								Text = "Smart Server Hop",
								Callback = function()
									br.smartServerHop(bi.getFlag("HopTo", "Random"))
								end,
							})
							bu(by, "ServerPick", {
								Text = "Recent Servers",
								Values = { "Press Refresh Servers" },
								Default = "Press Refresh Servers",
								Callback = function(bz)
									a_.ServerPick = _ts(bz or "")
								end,
							})
							by:AddButton({
								Text = "Refresh Server List",
								Callback = function()
									local bz = br.refreshServerList()
									bi.notify("Server Browser", "Found " .. _ts(bz) .. " open servers", 2.5)
								end,
							})
							by:AddButton({
								Text = "Join Selected Server",
								Callback = function()
									br.hopToPickedServer(bi.getFlag("ServerPick", ""))
								end,
							})
							by:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Rejoins and puts you back here",
								Callback = function()
									br.rejoinSameSpot()
								end,
							})
							by:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									local bz = _ts(game and game.JobId or "")
									if #bz == 0 then
										bi.notify("Server", "Job ID unavailable", 2)
										return
									end
									if bi.copyToClipboard(bz) then
										bi.notify("Server", "Job ID copied", 2.5)
									else
										bi.notify("Server", bz, 4)
									end
								end,
							})
							by:AddDivider()
							bs(by, "KickTimerEnabled", {
								Text = "Kick Timer",
								Default = _F,
								Callback = function(bz)
									a_.KickTimerEnabled = bz
									br.setKickTimer(bz)
								end,
							})
							bt(by, "KickTimerMins", {
								Text = "Kick Timer (Minutes)",
								Default = 30,
								Min = 1,
								Max = 240,
								Decimals = 0,
								Callback = function(bz)
									a_.KickTimerMins = _tn(bz) or 30
								end,
							})
							bs(by, "ProximityAlert", {
								Text = "Proximity Alert",
								Description = "Warns when someone's this close",
								Default = _F,
								Callback = function(bz)
									a_.ProximityAlert = bz
								end,
							})
							bt(by, "ProximityAlertDist", {
								Text = "Proximity Distance",
								Default = 85,
								Min = 15,
								Max = 400,
								Decimals = 0,
								Callback = function(bz)
									a_.ProximityAlertDist = _tn(bz) or 85
								end,
							})
							bs(by, "AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks kicks the game does on your side",
								Default = _F,
								Callback = function(bz)
									br.setAntiKick(bz)
								end,
							})
							bs(by, "LogPlayerChat", {
								Text = "Player Chat Log",
								Default = _F,
								Callback = function(bz)
									a_.LogPlayerChat = bz
									br.setChatLogging(bz)
								end,
							})
						end
					end
					do
						bq.loadWaypointsFromDisk()
						bq.refreshWaypointDropdown()
						br.restoreSavedRejoinSpot()
						local lp = bi.getLocalPlayer()
						if lp then
							MW.CharAddedConn = bi.safeConnect(lp.CharacterAdded, function(bs)
								bk.onCharacterRespawn(bs)
							end)
							local bs = bi.getCharacter(lp)
							if bs then
								bk.onCharacterRespawn(bs)
							end
						end
						_tin(S.StepHooks, {
							name = "MoveWorld_Step",
							fn = function(dt)
								if MW.Unloaded then
									return
								end
								local bs = _tn(dt) or 0.016
								bi.safeCall("StepNoDash", bk.stepNoDashCooldown)
								bi.safeCall("StepNoSlow", bk.stepNoSlow)
								bi.safeCall("StepJump", bk.stepJumpEnhancements)
								bi.safeCall("StepAirWalk", bk.stepAirWalk)
								bi.safeCall("StepSwim", bk.stepSwimSpeed)
								bi.safeCall("StepOrbit", bk.stepOrbitPlayer, bs)
								bi.safeCall("StepNoFall", bk.stepNoFall)
								bi.safeCall("StepVoidGuard", bk.stepVoidGuard)
								bi.safeCall("StepKickTimer", br.stepKickTimer)
								MW.StepTimers.Spawns += bs
								if MW.StepTimers.Spawns >= 1.0 then
									MW.StepTimers.Spawns = 0
									bi.safeCall("StepSpawns", bq.checkWorldSpawns)
								end
								MW.StepTimers.Proximity += bs
								if MW.StepTimers.Proximity >= 0.75 then
									MW.StepTimers.Proximity = 0
									bi.safeCall("StepProximity", br.stepProximityAlert)
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "MoveWorld_Render",
							fn = function(dt)
								if MW.Unloaded then
									return
								end
								local bs = _tn(dt) or 0.016
								bi.safeCall("RenderFreecam", bo.stepFreecam, bs)
								bi.safeCall("RenderFOV", bo.stepFOV)
								bi.safeCall("RenderSpectate", bo.stepSpectate)
								bi.safeCall("RenderSpin", bk.stepSpinBot, bs)
							end,
						})
						_tin(S.UnloadHooks, function()
							MW.Unloaded = _T
							bq.stopPath()
							bq.clearPathVisuals()
							bo.restoreFreecam()
							bo.stopSpectate()
							bo.setInfiniteZoom(_F)
							bk.stopCustomAnimation()
							bk.setLocalInvisible(_F)
							bk.applyNoFallDamage(_F)
							bk.setVoidGuard(_F)
							bq.setClickTeleport(_F)
							bq.setRemoveVFX(_F)
							bq.setLowGraphics(_F)
							bq.setWorldTint(_F)
							bq.applyFpsCap(_F)
							br.setChatLogging(_F)
							a_.AntiKick = _F
							if MW.Saved.FOV ~= nil then
								local bs = bi.getCamera()
								if bs then
									_pc(function()
										bs.FieldOfView = MW.Saved.FOV
									end)
								end
								MW.Saved.FOV = nil
							end
							local bs = bi.getHumanoid()
							if bs then
								if MW.Saved.WalkSpeed ~= nil then
									_pc(function()
										bs.WalkSpeed = MW.Saved.WalkSpeed
									end)
								end
								if MW.Saved.JumpPower ~= nil then
									_pc(function()
										bs.JumpPower = MW.Saved.JumpPower
									end)
								end
								if MW.Saved.JumpHeight ~= nil then
									_pc(function()
										bs.JumpHeight = MW.Saved.JumpHeight
									end)
								end
								if MW.Saved.UseJumpPower ~= nil then
									_pc(function()
										bs.UseJumpPower = MW.Saved.UseJumpPower
									end)
								end
							end
							if MW.AirWalkPart then
								_pc(function()
									MW.AirWalkPart:Destroy()
								end)
								MW.AirWalkPart = nil
							end
							if MW.CharAddedConn then
								_pc(function()
									MW.CharAddedConn:Disconnect()
								end)
								MW.CharAddedConn = nil
							end
							if MW.JumpReqConn then
								_pc(function()
									MW.JumpReqConn:Disconnect()
								end)
								MW.JumpReqConn = nil
							end
							bi.disconnectBucket(MW.Conns)
							bi.disconnectBucket(MW.TempConns)
							bi.disconnectBucket(MW.ChatConns)
						end)
					end
				end
			end)()
			if type(a5) == "function" then
				a5(a4)
			end
		end
		do
			local a5 = (function()
				return function(a6)
					if type(a6) ~= "table" then
						return
					end
					local a7 = a6.Library
					local a8 = a6.Window
					local a9 = a6.Tabs or {}
					local a_ = a6.EspTab or a9.EspTab
					local ba = a6.ServerTab or a9.ServerTab
					local S = a6.S or {}
					local bc = a6.State or {}
					local bd = a6.Connections or {}
					local be = a6.ESPObjects or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or bc
					S.Connections = S.Connections or bd
					a6.S = S
					a6.State = bc
					a6.Connections = bd
					a6.ESPObjects = be
					local bf = a6.CLEAN_SLUG or "Beyond_Nen"
					local bh = a6.BOSS_NAMES
						or { "Frost Fang", "Master of the Swamp", "Foxbear Hunter", "Phantom Raider", "Node Master" }
					local bi = a6.VisualsServerExt or {}
					a6.VisualsServerExt = bi
					local M4 = {
						Conns = {},
						Labels = {},
						Errors = {},
						SyncingFlags = {},
						StartClock = os.clock(),
						DrawingSupported = nil,
						EspGui = nil,
						EspWorldFolder = nil,
						PlayerEntries = {},
						MobEntries = {},
						WorldEntries = {},
						WhitelistSet = {},
						WorldFilterSet = {},
						FriendCache = {},
						SavedLighting = nil,
						SavedAtmospheres = {},
						SavedPostEffects = {},
						SavedPotatoParts = {},
						SavedTerrain = nil,
						SavedEffects = {},
						SavedCamera = {},
						HiddenPlayers = {},
						LocalInvisSaved = {},
						GrayCharSaved = {},
						StreamerOriginalNames = {},
						StaffAlerted = {},
						EventAlerted = {},
						NearAlerted = {},
						ChattedConns = {},
						Freecam = {
							active = _F,
							yaw = 0,
							pitch = 0,
							cf = nil,
							savedType = nil,
							savedSubject = nil,
							rmbDown = _F,
							lastMouse = nil,
						},
						Spectate = { active = _F, targetName = "", savedSubject = nil, lastCheck = 0 },
						Fps = { fps = 60, frames = 0, lastSample = os.clock(), focused = _T, hudGui = nil, hudLabel = nil },
						AfkOverlay = { gui = nil, frame = nil, title = nil, stats = nil },
						HopTimer = { active = _F, startedAt = 0, minutes = 30 },
						IdleState = { lastPulse = os.clock() },
						TeleportWatch = { active = _F, startedAt = 0 },
						ReconnectState = { hooked = _F, triggered = _F, antiKickHooked = _F, kicksBlocked = 0 },
						ServerBrowser = {
							entries = {},
							labelMap = {},
							selectedLabel = "",
							recent = {},
							recentMap = {},
							selectedRecentLabel = "",
							visited = {},
							isFetching = _F,
							isHopping = _F,
							hopCount = 0,
							recentFile = "KatalystHub/BeyondNen/recent_servers.json",
							visitedFile = "KatalystHub/BeyondNen/visited_servers.json",
							rejoinSpotFile = "KatalystHub/BeyondNen/rejoin_spot.json",
						},
						Watchdog = {
							errorCount = 0,
							lastError = "",
							lastMemWarn = 0,
							lastNearScan = 0,
							lastStaffScan = 0,
							lastEventScan = 0,
							chatCount = 0,
							joinLeaveCount = 0,
							logs = {},
						},
						Webhook = {
							configFile = "KatalystHub/BeyondNen/webhook.json",
							queue = {},
							used = {},
							readyAt = 0,
							perMinute = 10,
							lastSentAt = 0,
							sentCount = 0,
							cooldowns = {},
							dispatching = _F,
							lastSummaryAt = os.clock(),
						},
						SpinAngle = 0,
						LastWorldScanAt = 0,
						LastMobScanAt = 0,
						LastPerfUpdateAt = 0,
						LastStatusUpdateAt = 0,
						LastStreamerScanAt = 0,
					}
					local bj = {}
					local bk = {}
					local bl = {}
					local bo = {}
					local bq = {}
					local br = {}
					local bs = {}
					do
						local bt = {
							ESPShowName = _T,
							ESPShowDist = _T,
							ESPShowHP = _T,
							ESPShowNen = _F,
							ESPWhitelist = "",
							PlayerESPBoxes = _F,
							PlayerESPTracers = _F,
							PlayerESPGlow = _F,
							PlayerESPStreamProof = _F,
							ESPTextSize = 13,
							ESPFont = "RobotoMono",
							ESPTeamColor = _F,
							ESPFriendColor = _cr(95, 240, 145),
							ESPShowFriends = _T,
							MobESPBoxes = _F,
							MobESPGlow = _T,
							MobESPFilled = _F,
							MobESPHealth = _T,
							MobESPName = _T,
							MobESPDrops = _T,
							HudESPScale = _T,
							HudESPSize = 1.0,
							BossESP = _F,
							BossESPColor = _cr(255, 80, 115),
							QuestBoardESP = _F,
							QuestBoardESPColor = _cr(115, 225, 145),
							MerchantESP = _F,
							MerchantESPColor = _cr(245, 195, 75),
							MeditationMatESP = _F,
							MeditationMatESPColor = _cr(140, 200, 255),
							WorldEspDistance = 5000,
							WorldEspFilter = "",
							EventAlertEnabled = _F,
							ForceDay = _F,
							ForceNight = _F,
							CustomTime = _F,
							CustomClockHour = 14,
							AmbientTint = _F,
							AmbientTintColor = _cr(255, 240, 225),
							RemoveAtmosphere = _F,
							RemovePostEffects = _F,
							FOVChanger = _F,
							FOVValue = 75,
							InfZoom = _F,
							FreeCam = _F,
							FreeCamSpeed = 80,
							SpectatePlayer = "None",
							SpectateEnabled = _F,
							PerfHUD = _F,
							BlackScreenAFK = _F,
							Disable3DRender = _F,
							PotatoGraphics = _F,
							StripEffects = _F,
							HideOtherPlayers = _F,
							LocalInvisible = _F,
							GrayCharacter = _F,
							StreamerMode = _F,
							HideAllNames = _F,
							SpinChar = _F,
							SpinSpeed = 30,
							FpsCapEnabled = _F,
							FpsCap = 60,
							BgFpsCapEnabled = _F,
							BgFpsCap = 15,
							HopTo = "Random",
							HopMinPlayers = 0,
							HopMaxPlayers = 30,
							ServerPick = "Press Refresh",
							RecentServerPick = "No recent servers",
							JoinJobId = "",
							HopTimer = _F,
							HopTimerMinutes = 30,
							AutoReconnect = _F,
							ShutdownHop = _F,
							AntiKick = _F,
							IdleKeepAlive = _F,
							IdleInterval = 240,
							TeleportWatchdog = _T,
							RejoinRestoreSpot = _T,
							StaffAlert = _F,
							StaffAutoHop = _F,
							StaffAutoLeave = _F,
							StaffRankMin = 1,
							NotifyNearPlayers = _F,
							NearPlayerDist = 200,
							ErrorWatchdog = _T,
							MemWatchdog = _F,
							MemWarnMb = 2200,
							ChatLogger = _F,
							JoinLeaveLogger = _F,
							WebhookEnabled = _F,
							WebhookUrl = "",
							WebhookHideName = _F,
							WebhookPing = _F,
							WebhookOnStaff = _T,
							WebhookOnBoss = _T,
							WebhookOnEvent = _T,
							WebhookOnDrop = _F,
							WebhookOnHop = _F,
							WebhookOnDeath = _F,
							WebhookSummary = _F,
						}
						for k, v in _pr(bt) do
							if bc[k] == nil then
								bc[k] = v
							end
						end
					end
					do
						local bt = nil
						function bj.getExecEnv()
							if type(bt) == "table" then
								return bt
							end
							local bu = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bu) == "function" then
								local ok, bw = _pc(bu)
								if ok and type(bw) == "table" then
									bt = bw
									return bw
								end
							end
							bt = _G
							return _G
						end
						function bj.resolveExecGlobal(bu)
							if type(bu) ~= "string" or #bu == 0 then
								return nil
							end
							local bw = _rg(_G, bu)
							if bw ~= nil then
								return bw
							end
							local bx = bj.getExecEnv()
							if type(bx) == "table" and bx ~= _G then
								local ev = _rg(bx, bu)
								if ev ~= nil then
									return ev
								end
							end
							return nil
						end
						function bj.resolveRequest()
							local bu = bj.resolveExecGlobal("request") or bj.resolveExecGlobal("http_request")
							if type(bu) == "function" then
								return bu
							end
							local bw = bj.resolveExecGlobal("syn")
							if type(bw) == "table" and type(_rg(bw, "request")) == "function" then
								return _rg(bw, "request")
							end
							local bx = bj.resolveExecGlobal("http")
							if type(bx) == "table" and type(_rg(bx, "request")) == "function" then
								return _rg(bx, "request")
							end
							return nil
						end
						function bj.getServiceSafe(bu)
							if a6[bu] ~= nil then
								return a6[bu]
							end
							if a6.Services and a6.Services[bu] ~= nil then
								return a6.Services[bu]
							end
							if game and type(game.GetService) == "function" then
								local ok, bw = _pc(game.GetService, game, bu)
								if ok and bw ~= nil then
									return bw
								end
							end
							return nil
						end
						function bj.notify(bu, bw, bx, by)
							if a7 and type(a7.Notify) == "function" then
								_pc(function()
									a7:Notify({
										Title = _ts(bu or "Beyond Nen"),
										Description = _ts(bw or ""),
										Time = _tn(bx) or 3,
										Duration = _tn(bx) or 3,
										Type = by or "Info",
									})
								end)
							end
						end
						function bj.safeCall(bu, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bw, bx = _pc(fn, ...)
							if not ok then
								M4.Errors[_ts(bu)] = _ts(bw)
							end
							return ok, bw, bx
						end
						function bj.isFlagMissing(bu)
							if not a7 or type(bu) ~= "string" then
								return _F
							end
							local bw = a7.Options
							local bx = a7.Toggles
							return (bw == nil or bw[bu] == nil) and (bx == nil or bx[bu] == nil)
						end
						function bj.getControlObject(bu)
							if not a7 or type(bu) ~= "string" then
								return nil
							end
							if a7.Options and a7.Options[bu] ~= nil then
								return a7.Options[bu]
							end
							if a7.Toggles and a7.Toggles[bu] ~= nil then
								return a7.Toggles[bu]
							end
							return nil
						end
						function bj.getFlag(bu, bw)
							if type(bc) == "table" and bc[bu] ~= nil then
								return bc[bu]
							end
							if a7 and a7.Flags and a7.Flags[bu] ~= nil then
								return a7.Flags[bu]
							end
							local bx = bj.getControlObject(bu)
							if type(bx) == "table" and bx.Value ~= nil then
								return bx.Value
							end
							return bw
						end
						function bj.setControlValueGuarded(bu, bw)
							if type(bu) ~= "string" then
								return
							end
							if M4.SyncingFlags[bu] then
								return
							end
							bc[bu] = bw
							local bx = bj.getControlObject(bu)
							if type(bx) == "table" and type(bx.SetValue) == "function" then
								if bx.Value ~= bw then
									M4.SyncingFlags[bu] = _T
									_pc(bx.SetValue, bx, bw)
									M4.SyncingFlags[bu] = nil
								end
							end
						end
						function bj.addToggleIfMissing(bu, bw, bx)
							if not bu or type(bu.AddToggle) ~= "function" or not bj.isFlagMissing(bw) then
								return nil
							end
							local by = {}
							for k, v in _pr(bx or {}) do
								by[k] = v
							end
							local bz = by.Callback
							by.Callback = function(v)
								if M4.SyncingFlags[bw] then
									return
								end
								M4.SyncingFlags[bw] = _T
								local bA = v == _T
								bc[bw] = bA
								if type(bz) == "function" then
									bj.safeCall("Toggle:" .. bw, bz, bA)
								end
								M4.SyncingFlags[bw] = nil
							end
							return bu:AddToggle(bw, by)
						end
						function bj.addSliderIfMissing(bu, bw, bx)
							if not bu or type(bu.AddSlider) ~= "function" or not bj.isFlagMissing(bw) then
								return nil
							end
							local by = {}
							for k, v in _pr(bx or {}) do
								by[k] = v
							end
							local bz = by.Callback
							by.Callback = function(v)
								if M4.SyncingFlags[bw] then
									return
								end
								M4.SyncingFlags[bw] = _T
								local bA = _tn(v)
								if bA ~= nil then
									bc[bw] = bA
								end
								if type(bz) == "function" then
									bj.safeCall("Slider:" .. bw, bz, bA or v)
								end
								M4.SyncingFlags[bw] = nil
							end
							return bu:AddSlider(bw, by)
						end
						function bj.addDropdownIfMissing(bu, bw, bx)
							if not bu or type(bu.AddDropdown) ~= "function" or not bj.isFlagMissing(bw) then
								return nil
							end
							local by = {}
							for k, v in _pr(bx or {}) do
								by[k] = v
							end
							local bz = by.Callback
							by.Callback = function(v)
								if M4.SyncingFlags[bw] then
									return
								end
								M4.SyncingFlags[bw] = _T
								bc[bw] = v
								if type(bz) == "function" then
									bj.safeCall("Dropdown:" .. bw, bz, v)
								end
								M4.SyncingFlags[bw] = nil
							end
							return bu:AddDropdown(bw, by)
						end
						function bj.addInputIfMissing(bu, bw, bx)
							if not bu or type(bu.AddInput) ~= "function" or not bj.isFlagMissing(bw) then
								return nil
							end
							local by = {}
							for k, v in _pr(bx or {}) do
								by[k] = v
							end
							local bz = by.Callback
							by.Callback = function(v)
								if M4.SyncingFlags[bw] then
									return
								end
								M4.SyncingFlags[bw] = _T
								bc[bw] = _ts(v or "")
								if type(bz) == "function" then
									bj.safeCall("Input:" .. bw, bz, bc[bw])
								end
								M4.SyncingFlags[bw] = nil
							end
							return bu:AddInput(bw, by)
						end
						function bj.addColorPickerIfMissing(bu, bw, bx)
							if not bu or type(bu.AddColorPicker) ~= "function" or not bj.isFlagMissing(bw) then
								return nil
							end
							local by = {}
							for k, v in _pr(bx or {}) do
								by[k] = v
							end
							local bz = by.Callback
							by.Callback = function(v)
								if M4.SyncingFlags[bw] then
									return
								end
								M4.SyncingFlags[bw] = _T
								bc[bw] = v
								if type(bz) == "function" then
									bj.safeCall("Color:" .. bw, bz, v)
								end
								M4.SyncingFlags[bw] = nil
							end
							return bu:AddColorPicker(bw, by)
						end
						function bj.trackConn(bu, bw)
							local bx = nil
							local by = bw
							if by == nil then
								by = bu
							else
								bx = _ts(bu)
							end
							if not by then
								return nil
							end
							if bx and M4.Conns[bx] then
								bj.disconnectKey(bx)
							end
							if bx then
								M4.Conns[bx] = by
							else
								_tin(M4.Conns, by)
							end
							return by
						end
						function bj.safeConnect(bu, bw, bx)
							local by = nil
							local bz = bw
							local fn = bx
							if type(bw) == "function" then
								bz = bu
								fn = bw
							else
								by = bu
							end
							if bz == nil or type(fn) ~= "function" then
								return nil
							end
							local bA, bB = _pc(function()
								return bz.Connect
							end)
							if not bA or type(bB) ~= "function" then
								return nil
							end
							local ok, bC = _pc(bB, bz, fn)
							if ok and bC ~= nil then
								if by ~= nil then
									return bj.trackConn(by, bC)
								end
								return bj.trackConn(bC)
							end
							return nil
						end
						function bj.disconnectKey(bu)
							local bw = M4.Conns[bu]
							if bw then
								if
									_tf(bw) == "RBXScriptConnection"
									or (type(bw) == "table" and type(bw.Disconnect) == "function")
								then
									_pc(function()
										bw:Disconnect()
									end)
								end
								M4.Conns[bu] = nil
							end
						end
						function bj.disconnectAll()
							for k, bu in _pr(M4.Conns) do
								if
									bu
									and (
										_tf(bu) == "RBXScriptConnection"
										or (type(bu) == "table" and type(bu.Disconnect) == "function")
									)
								then
									_pc(function()
										bu:Disconnect()
									end)
								end
								M4.Conns[k] = nil
							end
						end
						function bj.registerStepHook(bu, fn)
							for _, bw in _ip(S.StepHooks) do
								if type(bw) == "table" and bw.name == bu then
									bw.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = bu, fn = fn })
						end
						function bj.registerRenderHook(bu, fn)
							for _, bw in _ip(S.RenderHooks) do
								if type(bw) == "table" and bw.name == bu then
									bw.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = bu, fn = fn })
						end
						function bj.registerUnloadHook(fn)
							if type(fn) == "function" then
								_tin(S.UnloadHooks, fn)
							end
						end
						function bj.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							local bu = bj.resolveExecGlobal("tick")
							if type(bu) == "function" then
								return bu()
							end
							return 0
						end
						function bj.unixTime()
							if type(os) == "table" and type(os.time) == "function" then
								return os.time()
							end
							return 0
						end
						function bj.trim(s)
							if type(s) ~= "string" then
								return ""
							end
							return s:match("^%s*(.-)%s*$") or ""
						end
						function bj.parseTokenSet(bu)
							local bw = {}
							if type(bu) ~= "string" or #bu == 0 then
								return bw
							end
							for bx in string.gmatch(bu, "[^,;]+") do
								local by = bj.trim(bx):lower()
								if #by > 0 then
									bw[by] = _T
								end
							end
							return bw
						end
						function bj.formatDuration(bu)
							local s = _mx(0, _mf(_tn(bu) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							end
							if s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm %02ds", _mf(s / 3600), _mf((s % 3600) / 60), s % 60)
						end
						function bj.formatPercent(bu)
							if type(bu) ~= "number" then
								return "?"
							end
							if bu % 1 ~= 0 then
								return _sf("%.1f%%", bu)
							end
							return _ts(_mf(bu)) .. "%"
						end
						function bj.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return bj.getServiceSafe("Workspace")
						end
						function bj.getCamera()
							local ws = bj.getWorkspace()
							if not ws then
								return nil
							end
							local ok, bu = _pc(function()
								return ws.CurrentCamera
							end)
							if ok and bu then
								return bu
							end
							return nil
						end
						function bj.safeReadProp(bu, bw)
							if bu == nil or type(bw) ~= "string" then
								return nil
							end
							local ok, bx = _pc(function()
								return bu[bw]
							end)
							if ok then
								return bx
							end
							return nil
						end
						function bj.safeWriteProp(bu, bw, bx)
							if bu == nil or type(bw) ~= "string" then
								return _F
							end
							local ok = _pc(function()
								bu[bw] = bx
							end)
							return ok
						end
						function bj.safeFindFirstChild(bu, bw, bx)
							if _tf(bu) ~= "Instance" or type(bw) ~= "string" then
								return nil
							end
							local by, fn = _pc(function()
								return bu.FindFirstChild
							end)
							if not by or type(fn) ~= "function" then
								return nil
							end
							local ok, bz = _pc(fn, bu, bw, bx == _T)
							if ok then
								return bz
							end
							return nil
						end
						function bj.safeFindFirstChildOfClass(bu, bw)
							if _tf(bu) ~= "Instance" or type(bw) ~= "string" then
								return nil
							end
							local bx, fn = _pc(function()
								return bu.FindFirstChildOfClass
							end)
							if not bx or type(fn) ~= "function" then
								return nil
							end
							local ok, by = _pc(fn, bu, bw)
							if ok then
								return by
							end
							return nil
						end
						function bj.safeFindFirstChildWhichIsA(bu, bw, bx)
							if _tf(bu) ~= "Instance" or type(bw) ~= "string" then
								return nil
							end
							local by, fn = _pc(function()
								return bu.FindFirstChildWhichIsA
							end)
							if not by or type(fn) ~= "function" then
								return nil
							end
							local ok, bz = _pc(fn, bu, bw, bx == _T)
							if ok then
								return bz
							end
							return nil
						end
						function bj.safeGetAttribute(bu, bw)
							if _tf(bu) ~= "Instance" or type(bw) ~= "string" then
								return nil
							end
							local bx, fn = _pc(function()
								return bu.GetAttribute
							end)
							if not bx or type(fn) ~= "function" then
								return nil
							end
							local ok, by = _pc(fn, bu, bw)
							if ok then
								return by
							end
							return nil
						end
						function bj.safeSetAttribute(bu, bw, bx)
							if _tf(bu) ~= "Instance" or type(bw) ~= "string" then
								return _F
							end
							local by, fn = _pc(function()
								return bu.SetAttribute
							end)
							if not by or type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, bu, bw, bx)
							return ok
						end
						function bj.safeHasTag(bu, bw)
							if _tf(bu) ~= "Instance" or type(bw) ~= "string" then
								return _F
							end
							local bx, fn = _pc(function()
								return bu.HasTag
							end)
							if bx and type(fn) == "function" then
								local ok, by = _pc(fn, bu, bw)
								if ok then
									return by == _T
								end
							end
							return _F
						end
						function bj.getLocalPlayer()
							local bu = bj.getServiceSafe("Players")
							return a6.LocalPlayer or (bu and bj.safeReadProp(bu, "LocalPlayer")) or nil
						end
						function bj.getCharacter(bu)
							local bw = bu or bj.getLocalPlayer()
							if not bw then
								return nil
							end
							local ch = bj.safeReadProp(bw, "Character")
							if _tf(ch) == "Instance" then
								return ch
							end
							return nil
						end
						function bj.getRoot(bu)
							local ch = nil
							if _tf(bu) == "Instance" then
								if bu:IsA("Player") then
									ch = bj.getCharacter(bu)
								else
									ch = bu
								end
							else
								ch = bj.getCharacter(nil)
							end
							if not ch then
								return nil
							end
							local bw = bj.safeFindFirstChild(ch, "HumanoidRootPart", _F)
							if bw and bw:IsA("BasePart") then
								return bw
							end
							local bx = bj.safeReadProp(ch, "PrimaryPart")
							if _tf(bx) == "Instance" then
								return bx
							end
							return bj.safeFindFirstChild(ch, "Torso", _F)
								or bj.safeFindFirstChild(ch, "UpperTorso", _F)
								or bj.safeFindFirstChildWhichIsA(ch, "BasePart", _T)
						end
						function bj.getHumanoid(bu)
							local ch = nil
							if _tf(bu) == "Instance" then
								if bu:IsA("Player") then
									ch = bj.getCharacter(bu)
								else
									ch = bu
								end
							else
								ch = bj.getCharacter(nil)
							end
							if not ch then
								return nil
							end
							return bj.safeFindFirstChildOfClass(ch, "Humanoid")
						end
						function bj.resolvePart(bu)
							if _tf(bu) ~= "Instance" then
								return nil
							end
							if bu:IsA("BasePart") then
								return bu
							end
							if bu:IsA("Model") then
								local bw = bj.safeFindFirstChild(bu, "HumanoidRootPart", _F)
								if bw and bw:IsA("BasePart") then
									return bw
								end
								local bx = bj.safeReadProp(bu, "PrimaryPart")
								if _tf(bx) == "Instance" then
									return bx
								end
							end
							return bj.safeFindFirstChildWhichIsA(bu, "BasePart", _T)
						end
						function bj.getInstancePosition(bu)
							if _tf(bu) ~= "Instance" then
								return nil
							end
							local bw = bj.resolvePart(bu)
							if bw then
								local bx = bj.safeReadProp(bw, "Position")
								if _tf(bx) == "Vector3" then
									return bx
								end
							end
							if type(bu.GetPivot) == "function" then
								local ok, cf = _pc(bu.GetPivot, bu)
								if ok and cf and cf.Position then
									return cf.Position
								end
							end
							return nil
						end
						function bj.getModelHealth(bu)
							if _tf(bu) ~= "Instance" then
								return 0, 100
							end
							local bw = _tn(bj.safeGetAttribute(bu, "Health"))
							local bx = _tn(bj.safeGetAttribute(bu, "BaseMaxHealth"))
							local by = bj.safeFindFirstChildOfClass(bu, "Humanoid")
							local hp = bw or (by and _tn(bj.safeReadProp(by, "Health"))) or 0
							local bz = bx or (by and _tn(bj.safeReadProp(by, "MaxHealth"))) or 100
							if bz <= 0 then
								bz = 100
							end
							return hp, bz
						end
						function bj.getPlayerGui(bu)
							local bw = bu or bj.getLocalPlayer()
							if not bw then
								return nil
							end
							return bj.safeFindFirstChildOfClass(bw, "PlayerGui")
								or bj.safeFindFirstChild(bw, "PlayerGui", _F)
						end
						function bj.getGuiParent()
							local bu = bj.resolveExecGlobal("gethui")
							if type(bu) == "function" then
								local ok, ui = _pc(bu)
								if ok and _tf(ui) == "Instance" then
									return ui
								end
							end
							local bw = bj.getServiceSafe("CoreGui")
							if bw then
								return bw
							end
							return bj.getPlayerGui(nil)
						end
						function bj.jsonEncode(bu)
							local bw = bj.getServiceSafe("HttpService")
							if bw and type(bw.JSONEncode) == "function" then
								local ok, bx = _pc(bw.JSONEncode, bw, bu)
								if ok and type(bx) == "string" then
									return bx
								end
							end
							return "{}"
						end
						function bj.jsonDecode(bu)
							if type(bu) ~= "string" or #bu == 0 then
								return nil
							end
							local bw = bj.getServiceSafe("HttpService")
							if bw and type(bw.JSONDecode) == "function" then
								local ok, bx = _pc(bw.JSONDecode, bw, bu)
								if ok then
									return bx
								end
							end
							return nil
						end
						function bj.vfsEnsureFolder(bu)
							local bw = bj.resolveExecGlobal("isfolder")
							local bx = bj.resolveExecGlobal("makefolder")
							if type(bx) ~= "function" then
								return _F
							end
							if type(bw) == "function" then
								local by, bz = _pc(bw, bu)
								if by and bz then
									return _T
								end
							end
							local by = _pc(bx, bu)
							return by
						end
						function bj.vfsRead(bu)
							local bw = bj.resolveExecGlobal("isfile")
							local rf = bj.resolveExecGlobal("readfile")
							if type(rf) ~= "function" then
								return nil
							end
							if type(bw) == "function" then
								local bx, by = _pc(bw, bu)
								if not bx or not by then
									return nil
								end
							end
							local ok, bx = _pc(rf, bu)
							if ok and type(bx) == "string" then
								return bx
							end
							return nil
						end
						function bj.vfsWrite(bu, bw)
							local wf = bj.resolveExecGlobal("writefile")
							if type(wf) ~= "function" then
								return _F
							end
							bj.vfsEnsureFolder("KatalystHub")
							bj.vfsEnsureFolder("KatalystHub/BeyondNen")
							local ok = _pc(wf, bu, _ts(bw))
							return ok
						end
						function bj.copyToClipboard(bu, bw)
							local bx = bj.resolveExecGlobal("setclipboard") or bj.resolveExecGlobal("toclipboard")
							if type(bx) == "function" then
								local ok = _pc(bx, _ts(bu))
								if ok then
									bj.notify(
										"Clipboard",
										"Copied " .. _ts(bw or "value") .. " to clipboard",
										3,
										"Success"
									)
									return _T
								end
							end
							bj.notify("Clipboard", _ts(bw or "Value") .. ": " .. _ts(bu), 5, "Info")
							return _F
						end
						function bj.getLocalMemoryMb()
							local bu = bj.getServiceSafe("Stats")
							if bu and type(bu.GetTotalMemoryUsageMb) == "function" then
								local ok, mb = _pc(bu.GetTotalMemoryUsageMb, bu)
								if ok and type(mb) == "number" then
									return _mf(mb + 0.5)
								end
							end
							return 0
						end
						function bj.resolveDrawingNew()
							if M4.DrawingSupported == _F then
								return nil
							end
							local bu = bj.resolveExecGlobal("Drawing")
							if type(bu) == "table" and type(bu.new) == "function" then
								M4.DrawingSupported = _T
								return bu.new
							end
							M4.DrawingSupported = _F
							return nil
						end
						function bj.newDrawing(bu, bw)
							local bx = bj.resolveDrawingNew()
							if not bx then
								return nil
							end
							local ok, by = _pc(bx, bu)
							if not ok or not by then
								return nil
							end
							if type(bw) == "table" then
								for k, v in _pr(bw) do
									_pc(function()
										by[k] = v
									end)
								end
							end
							return by
						end
						function bj.removeDrawing(bu)
							if not bu then
								return
							end
							_pc(function()
								bu.Visible = _F
							end)
							if type(bu.Remove) == "function" then
								_pc(bu.Remove, bu)
							elseif type(bu.Destroy) == "function" then
								_pc(bu.Destroy, bu)
							end
						end
					end
					do
						local bt = {
							RobotoMono = Enum.Font.RobotoMono,
							Code = Enum.Font.Code,
							SourceSansBold = Enum.Font.SourceSansBold,
							GothamMedium = Enum.Font.GothamMedium,
							Arcade = Enum.Font.Arcade,
						}
						function bk.getFontEnum()
							local bu = _ts(bj.getFlag("ESPFont", "RobotoMono"))
							return bt[bu] or Enum.Font.RobotoMono
						end
						function bk.getDrawingFontIndex()
							local bu = _ts(bj.getFlag("ESPFont", "RobotoMono"))
							if bu == "Code" or bu == "RobotoMono" then
								return 2
							elseif bu == "SourceSansBold" then
								return 1
							end
							return 3
						end
						function bk.refreshWhitelist()
							M4.WhitelistSet = bj.parseTokenSet(bj.getFlag("ESPWhitelist", ""))
						end
						function bk.isWhitelistedPlayer(bu)
							if not bu then
								return _F
							end
							local n = _slw(_ts(bj.safeReadProp(bu, "Name") or ""))
							local dn = _slw(_ts(bj.safeReadProp(bu, "DisplayName") or ""))
							return M4.WhitelistSet[n] == _T or M4.WhitelistSet[dn] == _T
						end
						function bk.isFriend(bu)
							local lp = bj.getLocalPlayer()
							if not bu or not lp or bu == lp then
								return _F
							end
							local bw = bj.safeReadProp(bu, "UserId")
							if type(bw) ~= "number" then
								return _F
							end
							if M4.FriendCache[bw] ~= nil then
								return M4.FriendCache[bw]
							end
							local bx = _F
							if type(lp.IsFriendsWith) == "function" then
								local ok, by = _pc(lp.IsFriendsWith, lp, bw)
								if ok and by == _T then
									bx = _T
								end
							end
							M4.FriendCache[bw] = bx
							return bx
						end
						function bk.resolvePlayerColor(bu)
							if bj.getFlag("ESPShowFriends", _T) and bk.isFriend(bu) then
								local fc = bj.getFlag("ESPFriendColor", nil)
								if _tf(fc) == "Color3" then
									return fc
								end
								return _cr(95, 240, 145)
							end
							if bj.getFlag("ESPTeamColor", _F) and bu then
								local tc = bj.safeReadProp(bu, "TeamColor")
								if tc and _tf(tc.Color) == "Color3" then
									return tc.Color
								end
							end
							local c = bj.getFlag("PlayerESPColor", nil)
							if _tf(c) == "Color3" then
								return c
							end
							return _cr(0, 210, 255)
						end
						function bk.ensureContainers()
							local bu = bj.getGuiParent()
							if not bu then
								return nil, nil
							end
							if not M4.EspGui or not M4.EspGui.Parent then
								local bw = bj.safeFindFirstChild(bu, "KatalystHub_BN_ESP_Container", _F)
								if bw then
									_pc(bw.Destroy, bw)
								end
								local sg = _iw("ScreenGui")
								sg.Name = "KatalystHub_BN_ESP_Container"
								sg.IgnoreGuiInset = _T
								sg.ResetOnSpawn = _F
								sg.DisplayOrder = 9990
								sg.Parent = bu
								M4.EspGui = sg
							end
							if not M4.EspWorldFolder or not M4.EspWorldFolder.Parent then
								local wf = bj.safeFindFirstChild(M4.EspGui, "ZeroESP", _F)
								if not wf then
									wf = _iw("Folder")
									wf.Name = "ZeroESP"
									wf.Parent = M4.EspGui
								end
								M4.EspWorldFolder = wf
							end
							return M4.EspGui, M4.EspWorldFolder
						end
						function bk.syncEspLibShim()
							local bu = bj.getExecEnv()
							if type(bu) ~= "table" then
								return
							end
							local bw = bj.getFlag("PlayerESPColor", _cr(0, 210, 255))
							_rs(bu, "_KH_" .. "PlayerESPColor", bw)
							local bx = _rg(bu, "_KH_EspLib")
							if type(bx) ~= "table" then
								bx = { Table = M4.PlayerEntries, Cache = M4.PlayerEntries }
								_rs(bu, "_KH_EspLib", bx)
							end
							for by, bz in _pr(M4.PlayerEntries) do
								if _tf(by) == "Instance" and type(bz) == "table" then
									bz.CustomGradTop = bw
									bz.CustomGradBot = bw
									bz.LastGradTop = nil
									bz.LastGradBot = nil
									bz.LastGlowTop = nil
									bz.LastGlowBot = nil
									bz.LastFillTop = nil
									bz.LastFillBot = nil
								end
							end
						end
						function bk.createDrawingEntry(bu, bw)
							return {
								key = bu,
								rectGlow = bj.newDrawing(
									"Square",
									{ Visible = _F, Thickness = 5, Filled = _F, Transparency = 0.35, Color = bw }
								),
								rectOutline = bj.newDrawing(
									"Square",
									{ Visible = _F, Thickness = 3, Filled = _F, Color = _cn(0, 0, 0) }
								),
								rectMain = bj.newDrawing(
									"Square",
									{ Visible = _F, Thickness = 1.5, Filled = _F, Color = bw }
								),
								rectFill = bj.newDrawing(
									"Square",
									{ Visible = _F, Thickness = 1, Filled = _T, Transparency = 0.16, Color = bw }
								),
								tracerLine = bj.newDrawing("Line", { Visible = _F, Thickness = 1.2, Color = bw }),
								hpBack = bj.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Color = _cr(16, 16, 16) }
								),
								hpFill = bj.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Color = _cr(80, 235, 115) }
								),
								nenBack = bj.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Color = _cr(16, 16, 16) }
								),
								nenFill = bj.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Color = _cr(150, 105, 255) }
								),
								titleText = bj.newDrawing(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 13, Color = _cr(255, 255, 255) }
								),
								infoText = bj.newDrawing(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 12, Color = _cr(215, 230, 245) }
								),
								highlight = nil,
								billboard = nil,
								farBillboard = nil,
								bbLabel = nil,
								farLabel = nil,
							}
						end
						function bk.hideEntry(bu)
							if not bu then
								return
							end
							local bw = {
								"rectGlow",
								"rectOutline",
								"rectMain",
								"rectFill",
								"tracerLine",
								"hpBack",
								"hpFill",
								"nenBack",
								"nenFill",
								"titleText",
								"infoText",
							}
							for _, dk in _ip(bw) do
								local d = bu[dk]
								if d then
									_pc(function()
										d.Visible = _F
									end)
								end
							end
							if bu.highlight then
								_pc(function()
									bu.highlight.Enabled = _F
								end)
							end
							if bu.billboard then
								_pc(function()
									bu.billboard.Enabled = _F
								end)
							end
							if bu.farBillboard then
								_pc(function()
									bu.farBillboard.Enabled = _F
								end)
							end
						end
						function bk.destroyEntry(bu)
							if not bu then
								return
							end
							local bw = {
								"rectGlow",
								"rectOutline",
								"rectMain",
								"rectFill",
								"tracerLine",
								"hpBack",
								"hpFill",
								"nenBack",
								"nenFill",
								"titleText",
								"infoText",
							}
							for _, dk in _ip(bw) do
								if bu[dk] then
									bj.removeDrawing(bu[dk])
									bu[dk] = nil
								end
							end
							if bu.highlight then
								_pc(bu.highlight.Destroy, bu.highlight)
								bu.highlight = nil
							end
							if bu.billboard then
								_pc(bu.billboard.Destroy, bu.billboard)
								bu.billboard = nil
							end
							if bu.farBillboard then
								_pc(bu.farBillboard.Destroy, bu.farBillboard)
								bu.farBillboard = nil
							end
						end
						function bk.destroyPlayerEntry(bu)
							local bw = M4.PlayerEntries[bu]
							if bw then
								bk.destroyEntry(bw)
								M4.PlayerEntries[bu] = nil
							end
						end
						function bk.destroyMobEntry(bu)
							local bw = M4.MobEntries[bu]
							if bw then
								bk.destroyEntry(bw)
								M4.MobEntries[bu] = nil
							end
						end
						function bk.ensureChams(bu, bw, bx, by)
							local _, bz = bk.ensureContainers()
							if not bz then
								return
							end
							if not bu.highlight or not bu.highlight.Parent then
								local hl = _iw("Highlight")
								hl.Name = _ts(by or "KH_BN_CHAM_") .. _ts(bu.key)
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillTransparency = 0.72
								hl.OutlineTransparency = 0.1
								hl.Parent = bz
								bu.highlight = hl
							end
							bu.highlight.Adornee = bw
							bu.highlight.FillColor = bx
							bu.highlight.OutlineColor = bx
							bu.highlight.Enabled = _T
						end
						function bk.ensureFarMarker(bu, bw, bx, by, bz)
							local _, bA = bk.ensureContainers()
							if not bA then
								return
							end
							if bz < 450 then
								if bu.farBillboard then
									bu.farBillboard.Enabled = _F
								end
								return
							end
							if not bu.farBillboard or not bu.farBillboard.Parent then
								local fb = _iw("BillboardGui")
								fb.Name = "ZeroESPFar"
								fb.Size = _uo(180, 26)
								fb.StudsOffset = _vn(0, 4.5, 0)
								fb.AlwaysOnTop = _T
								fb.Parent = bA
								local bB = _iw("TextLabel")
								bB.Name = "FarInfo"
								bB.Size = _us(1, 1)
								bB.BackgroundTransparency = 1
								bB.TextStrokeTransparency = 0.25
								bB.Font = bk.getFontEnum()
								bB.TextSize = _mx(10, (_tn(bj.getFlag("ESPTextSize", 13)) or 13) - 1)
								bB.Parent = fb
								bu.farBillboard = fb
								bu.farLabel = bB
							end
							bu.farBillboard.Adornee = bw
							bu.farBillboard.Enabled = _T
							if bu.farLabel then
								bu.farLabel.Text = bx
								bu.farLabel.TextColor3 = by
							end
						end
						function bk.computeScreenRect(bu, bw, bx)
							local by = bj.safeReadProp(bw, "Position")
							if _tf(by) ~= "Vector3" then
								return nil
							end
							local bz = by + _vn(0, 3.1, 0)
							local bA = by - _vn(0, 3.2, 0)
							if bx and bx:IsA("Model") then
								local bB = bj.safeFindFirstChild(bx, "Head", _F)
								if bB and bB:IsA("BasePart") then
									local hp = bj.safeReadProp(bB, "Position")
									if _tf(hp) == "Vector3" then
										bz = hp + _vn(0, 1.3, 0)
									end
								end
							end
							local bB, tv, bC = _pc(bu.WorldToViewportPoint, bu, bz)
							local bD, bv, bE = _pc(bu.WorldToViewportPoint, bu, bA)
							if not bB or not bD or not tv or not bv then
								return nil
							end
							if (not bC and not bE) or tv.Z <= 0 or bv.Z <= 0 then
								return nil
							end
							local bF = 1
							if bj.getFlag("HudESPScale", _T) then
								bF = _mc(_tn(bj.getFlag("HudESPSize", 1.0)) or 1.0, 0.5, 2.5)
							end
							local h = _mc(_ma(bv.Y - tv.Y) * bF, 14, 460)
							local w = _mc(h * 0.62, 10, 300)
							local cx = (tv.X + bv.X) * 0.5
							local bG = _mn(tv.Y, bv.Y)
							return { x = cx - w * 0.5, y = bG, w = w, h = h, cx = cx, botY = bG + h }
						end
						function bk.readPlayerNen(bu, bw)
							local bx = _tn(bj.safeGetAttribute(bw, "NenStat") or bj.safeGetAttribute(bw, "Nen"))
							local by = _tn(bj.safeGetAttribute(bw, "MaxNen"))
							if bx == nil and bu then
								bx = _tn(bj.safeGetAttribute(bu, "NenStat") or bj.safeGetAttribute(bu, "Nen"))
							end
							if by == nil and bu then
								by = _tn(bj.safeGetAttribute(bu, "MaxNen"))
							end
							return bx, by
						end
						function bk.renderPlayer(bu, bw, bx)
							local by = M4.PlayerEntries[bu]
							if not by then
								by = bk.createDrawingEntry(
									_ts(bj.safeReadProp(bu, "UserId") or bj.safeReadProp(bu, "Name")),
									_cr(0, 210, 255)
								)
								M4.PlayerEntries[bu] = by
							end
							if bk.isWhitelistedPlayer(bu) then
								bk.hideEntry(by)
								return
							end
							local bz = bj.getCharacter(bu)
							if not bz then
								bk.hideEntry(by)
								return
							end
							local bA = bj.getRoot(bz)
							if not bA then
								bk.hideEntry(by)
								return
							end
							local bB = bj.safeReadProp(bA, "Position")
							local bC = bx and bj.safeReadProp(bx, "Position")
							local bD = (_tf(bB) == "Vector3" and _tf(bC) == "Vector3") and (bB - bC).Magnitude or 0
							local bE = _tn(bj.getFlag("ESPDist", 5000)) or 5000
							if bD > bE then
								bk.hideEntry(by)
								return
							end
							local bF = bk.resolvePlayerColor(bu)
							local bG = bj.getFlag("PlayerESPStreamProof", _F)
							local bH = bj.getFlag("ESPChams", _F) and not bG
							if bH then
								bk.ensureChams(by, bz, bF, "KH_BN_ChamPlr_")
							elseif by.highlight then
								by.highlight.Enabled = _F
							end
							local bI = bk.computeScreenRect(bw, bA, bz)
							if not bI then
								bk.hideEntry(by)
								return
							end
							local bJ = bj.getFlag("PlayerESPBoxes", _F)
							if bJ and by.rectMain and by.rectOutline then
								by.rectOutline.Position = _v2(bI.x - 1, bI.y - 1)
								by.rectOutline.Size = _v2(bI.w + 2, bI.h + 2)
								by.rectOutline.Visible = _T
								by.rectMain.Position = _v2(bI.x, bI.y)
								by.rectMain.Size = _v2(bI.w, bI.h)
								by.rectMain.Color = bF
								by.rectMain.Visible = _T
								if by.rectGlow then
									if bj.getFlag("PlayerESPGlow", _F) then
										by.rectGlow.Position = _v2(bI.x - 2, bI.y - 2)
										by.rectGlow.Size = _v2(bI.w + 4, bI.h + 4)
										by.rectGlow.Color = bF
										by.rectGlow.Visible = _T
									else
										by.rectGlow.Visible = _F
									end
								end
							else
								if by.rectOutline then
									by.rectOutline.Visible = _F
								end
								if by.rectMain then
									by.rectMain.Visible = _F
								end
								if by.rectGlow then
									by.rectGlow.Visible = _F
								end
							end
							local bK = bj.getFlag("PlayerESPTracers", _F)
							if bK and by.tracerLine then
								local vp = bj.safeReadProp(bw, "ViewportSize")
								local vw = (vp and vp.X) or 1920
								local vh = (vp and vp.Y) or 1080
								by.tracerLine.From = _v2(vw * 0.5, vh)
								by.tracerLine.To = _v2(bI.cx, bI.botY)
								by.tracerLine.Color = bF
								by.tracerLine.Visible = _T
							elseif by.tracerLine then
								by.tracerLine.Visible = _F
							end
							local hp, bL = bj.getModelHealth(bz)
							local bM = _mc(hp / _mx(1, bL), 0, 1)
							if bj.getFlag("ESPShowHP", _T) and by.hpBack and by.hpFill then
								local bN = _mx(4, bI.h)
								local bO = bN * bM
								by.hpBack.Position = _v2(bI.x - 6, bI.y)
								by.hpBack.Size = _v2(4, bN)
								by.hpBack.Visible = _T
								by.hpFill.Position = _v2(bI.x - 5, bI.y + (bN - bO))
								by.hpFill.Size = _v2(2, _mx(1, bO))
								by.hpFill.Color = _cr(_mf(255 * (1 - bM)), _mf(235 * bM), 80)
								by.hpFill.Visible = _T
							else
								if by.hpBack then
									by.hpBack.Visible = _F
								end
								if by.hpFill then
									by.hpFill.Visible = _F
								end
							end
							local bN, bO = bk.readPlayerNen(bu, bz)
							if bj.getFlag("ESPShowNen", _F) and bN ~= nil and by.nenBack and by.nenFill then
								local bP = _mc(bN / _mx(1, bO or 100), 0, 1)
								local bQ = _mx(4, bI.h)
								local bR = bQ * bP
								by.nenBack.Position = _v2(bI.x + bI.w + 2, bI.y)
								by.nenBack.Size = _v2(4, bQ)
								by.nenBack.Visible = _T
								by.nenFill.Position = _v2(bI.x + bI.w + 3, bI.y + (bQ - bR))
								by.nenFill.Size = _v2(2, _mx(1, bR))
								by.nenFill.Visible = _T
							else
								if by.nenBack then
									by.nenBack.Visible = _F
								end
								if by.nenFill then
									by.nenFill.Visible = _F
								end
							end
							local bP = _tn(bj.getFlag("ESPTextSize", 13)) or 13
							local bQ = bk.getDrawingFontIndex()
							if bj.getFlag("ESPShowName", _T) and by.titleText then
								by.titleText.Text =
									_ts(bj.safeReadProp(bu, "DisplayName") or bj.safeReadProp(bu, "Name") or "Player")
								by.titleText.Position = _v2(bI.cx, bI.y - (bP + 4))
								by.titleText.Size = bP
								by.titleText.Font = bQ
								by.titleText.Color = bF
								by.titleText.Visible = _T
							elseif by.titleText then
								by.titleText.Visible = _F
							end
							if by.infoText then
								local bR = {}
								if bj.getFlag("ESPShowHP", _T) then
									_tin(bR, _sf("HP %d/%d", _mf(hp), _mf(bL)))
								end
								if bj.getFlag("ESPShowDist", _T) then
									_tin(bR, _sf("%.0fm", bD))
								end
								if #bR > 0 then
									by.infoText.Text = _tcc(bR, " | ")
									by.infoText.Position = _v2(bI.cx, bI.botY + 2)
									by.infoText.Size = _mx(11, bP - 1)
									by.infoText.Font = bQ
									by.infoText.Visible = _T
								else
									by.infoText.Visible = _F
								end
							end
							if not bG then
								local bR = _sf("%s (%.0fm)", _ts(bj.safeReadProp(bu, "DisplayName") or "Player"), bD)
								bk.ensureFarMarker(by, bA, bR, bF, bD)
							elseif by.farBillboard then
								by.farBillboard.Enabled = _F
							end
						end
						function bk.renderMob(bu, bw, bx)
							local by = M4.MobEntries[bu]
							if not by then
								by = bk.createDrawingEntry(_ts(bj.safeReadProp(bu, "Name") or "Mob"), _cr(255, 110, 70))
								M4.MobEntries[bu] = by
							end
							local bz = bj.resolvePart(bu)
							if not bz then
								bk.hideEntry(by)
								return
							end
							local bA = bj.safeReadProp(bz, "Position")
							local bB = bx and bj.safeReadProp(bx, "Position")
							local bC = (_tf(bA) == "Vector3" and _tf(bB) == "Vector3") and (bA - bB).Magnitude or 0
							local bD = _tn(bj.getFlag("ESPDist", 5000)) or 5000
							if bC > bD then
								bk.hideEntry(by)
								return
							end
							local bE = bj.getFlag("MobESPColor", _cr(255, 110, 70))
							if _tf(bE) ~= "Color3" then
								bE = _cr(255, 110, 70)
							end
							if bj.getFlag("ESPChams", _F) then
								bk.ensureChams(by, bu, bE, "KH_BN_MOB_")
							elseif by.highlight then
								by.highlight.Enabled = _F
							end
							local bF = bk.computeScreenRect(bw, bz, bu)
							if not bF then
								bk.hideEntry(by)
								return
							end
							local bG = bj.getFlag("MobESPBoxes", _F)
							if bG and by.rectMain and by.rectOutline then
								by.rectOutline.Position = _v2(bF.x - 1, bF.y - 1)
								by.rectOutline.Size = _v2(bF.w + 2, bF.h + 2)
								by.rectOutline.Visible = _T
								by.rectMain.Position = _v2(bF.x, bF.y)
								by.rectMain.Size = _v2(bF.w, bF.h)
								by.rectMain.Color = bE
								by.rectMain.Visible = _T
								if by.rectGlow then
									if bj.getFlag("MobESPGlow", _T) then
										by.rectGlow.Position = _v2(bF.x - 2, bF.y - 2)
										by.rectGlow.Size = _v2(bF.w + 4, bF.h + 4)
										by.rectGlow.Color = bE
										by.rectGlow.Visible = _T
									else
										by.rectGlow.Visible = _F
									end
								end
								if by.rectFill then
									if bj.getFlag("MobESPFilled", _F) then
										by.rectFill.Position = _v2(bF.x, bF.y)
										by.rectFill.Size = _v2(bF.w, bF.h)
										by.rectFill.Color = bE
										by.rectFill.Visible = _T
									else
										by.rectFill.Visible = _F
									end
								end
							else
								if by.rectOutline then
									by.rectOutline.Visible = _F
								end
								if by.rectMain then
									by.rectMain.Visible = _F
								end
								if by.rectGlow then
									by.rectGlow.Visible = _F
								end
								if by.rectFill then
									by.rectFill.Visible = _F
								end
							end
							local hp, bH = bj.getModelHealth(bu)
							local bI = _mc(hp / _mx(1, bH), 0, 1)
							if bj.getFlag("MobESPHealth", _T) and by.hpBack and by.hpFill then
								local bJ = _mx(4, bF.h)
								local bK = bJ * bI
								by.hpBack.Position = _v2(bF.x - 6, bF.y)
								by.hpBack.Size = _v2(4, bJ)
								by.hpBack.Visible = _T
								by.hpFill.Position = _v2(bF.x - 5, bF.y + (bJ - bK))
								by.hpFill.Size = _v2(2, _mx(1, bK))
								by.hpFill.Color = _cr(_mf(255 * (1 - bI)), _mf(235 * bI), 80)
								by.hpFill.Visible = _T
							else
								if by.hpBack then
									by.hpBack.Visible = _F
								end
								if by.hpFill then
									by.hpFill.Visible = _F
								end
							end
							local bJ = _tn(bj.getFlag("ESPTextSize", 13)) or 13
							local bK = bk.getDrawingFontIndex()
							local bL = bj.safeGetAttribute(bu, "NpcName") or bj.safeReadProp(bu, "Name") or "Mob"
							if bj.getFlag("MobESPName", _T) and by.titleText then
								by.titleText.Text = _ts(bL)
								by.titleText.Position = _v2(bF.cx, bF.y - (bJ + 4))
								by.titleText.Size = bJ
								by.titleText.Font = bK
								by.titleText.Color = bE
								by.titleText.Visible = _T
							elseif by.titleText then
								by.titleText.Visible = _F
							end
							if by.infoText then
								local bM = {}
								if bj.getFlag("MobESPHealth", _T) then
									_tin(bM, _sf("%d/%d", _mf(hp), _mf(bH)))
								end
								if bj.getFlag("ESPShowDist", _T) then
									_tin(bM, _sf("%.0fm", bC))
								end
								local bN = bj.getFlag("MobESPDrops", _T) and bj.safeGetAttribute(bu, "DropName")
								if bN then
									_tin(bM, _ts(bN))
								end
								if #bM > 0 then
									by.infoText.Text = _tcc(bM, " | ")
									by.infoText.Position = _v2(bF.cx, bF.botY + 2)
									by.infoText.Size = _mx(11, bJ - 1)
									by.infoText.Font = bK
									by.infoText.Visible = _T
								else
									by.infoText.Visible = _F
								end
							end
						end
						function bk.step(bu, bw)
							if not bu then
								return
							end
							bk.refreshWhitelist()
							local bx = bj.getServiceSafe("Players")
							local lp = bj.getLocalPlayer()
							local by = bj.getFlag("PlayerESPEnabled", _F)
								and (
									bj.getFlag("PlayerESPBoxes", _F)
									or bj.getFlag("PlayerESPTracers", _F)
									or bj.getFlag("PlayerESPStreamProof", _F)
									or bj.getFlag("ESPShowNen", _F)
									or bj.getFlag("PlayerESPGlow", _F)
								)
							if by and bx then
								local bz = bj.getFlag("ShowLocalESP", _F)
								local bA = {}
								for _, bB in _ip(bx:GetPlayers()) do
									if bz or bB ~= lp then
										bA[bB] = _T
										bk.renderPlayer(bB, bu, bw)
									end
								end
								for bB in _pr(M4.PlayerEntries) do
									if not bA[bB] then
										bk.destroyPlayerEntry(bB)
									end
								end
							else
								for _, bz in _pr(M4.PlayerEntries) do
									bk.hideEntry(bz)
								end
							end
							local bz = bj.getFlag("MobESP", _F)
								and (
									bj.getFlag("MobESPBoxes", _F)
									or bj.getFlag("MobESPDrops", _T)
									or bj.getFlag("MobESPFilled", _F)
								)
							if bz and type(a6.listWorkspaceMobs) == "function" then
								local bA = bj.getFlag("MobESPNearest", _F)
								local bB = bA and type(a6.findNearestMob) == "function" and a6.findNearestMob(_F) or nil
								local bC = {}
								for _, bD in _ip(a6.listWorkspaceMobs(_F)) do
									if (not bA) or bD == bB then
										bC[bD] = _T
										bk.renderMob(bD, bu, bw)
									end
								end
								for bD in _pr(M4.MobEntries) do
									if not bC[bD] or not bD.Parent then
										bk.destroyMobEntry(bD)
									end
								end
							else
								for _, bA in _pr(M4.MobEntries) do
									bk.hideEntry(bA)
								end
							end
						end
						function bk.clearAll()
							for bu in _pr(M4.PlayerEntries) do
								bk.destroyPlayerEntry(bu)
							end
							for bu in _pr(M4.MobEntries) do
								bk.destroyMobEntry(bu)
							end
							if M4.EspGui then
								_pc(M4.EspGui.Destroy, M4.EspGui)
								M4.EspGui = nil
								M4.EspWorldFolder = nil
							end
						end
					end
					do
						function bl.refreshFilter()
							M4.WorldFilterSet = bj.parseTokenSet(bj.getFlag("WorldEspFilter", ""))
						end
						function bl.matchesFilter(bt)
							if not next(M4.WorldFilterSet) then
								return _T
							end
							local bu = _slw(_ts(bt or ""))
							for bw in _pr(M4.WorldFilterSet) do
								if _sfi(bu, bw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bl.getChestOwnerName(bt)
							if _tf(bt) ~= "Instance" then
								return nil
							end
							local lp = bj.getLocalPlayer()
							local bu = lp and bj.safeReadProp(lp, "UserId")
							local bw = bj.safeGetAttribute(bt, "Owner")
							if bu ~= nil and bw == bu then
								return _ts(bj.safeReadProp(lp, "Name") or "You")
							end
							local bx = bj.safeGetAttribute(bt, "OwnerName")
							if bx ~= nil and _ts(bx) ~= "" then
								return _ts(bx)
							end
							local by = _ts(bj.safeGetAttribute(bt, "ChestLabel") or "")
							local bz = by:match("^(.+)'s Chest$")
							if bz and #bz > 0 then
								return bz
							end
							return nil
						end
						function bl.setMarker(bt, bu, bw, bx, by)
							if not bl.matchesFilter(bx) then
								bl.removeMarker(bt)
								return
							end
							local _, bz = bk.ensureContainers()
							if not bz then
								return
							end
							local bA = M4.WorldEntries[bt]
							if not bA then
								local bB = nil
								local bC = bu
								if _tf(bC) ~= "Instance" and _tf(bw) == "Vector3" then
									local p = _iw("Part")
									p.Name = "KH_BN_Marker_" .. _ts(bt)
									p.Anchored = _T
									p.CanCollide = _F
									p.Transparency = 1
									p.Size = _vn(1, 1, 1)
									p.CFrame = _cf(bw)
									p.Parent = bz
									bB = p
									bC = p
								end
								if _tf(bC) ~= "Instance" then
									return
								end
								local bb = _iw("BillboardGui")
								bb.Name = "ZeroESP"
								bb.Size = _uo(220, 40)
								bb.StudsOffset = _vn(0, 3.2, 0)
								bb.AlwaysOnTop = _T
								bb.Adornee = bC
								bb.Parent = bz
								local bD = _iw("TextLabel")
								bD.Name = "WorldInfo"
								bD.Size = _us(1, 1)
								bD.BackgroundTransparency = 1
								bD.TextStrokeTransparency = 0.25
								bD.Font = bk.getFontEnum()
								bD.TextSize = _tn(bj.getFlag("ESPTextSize", 13)) or 13
								bD.TextColor3 = by
								bD.Text = bx
								bD.Parent = bb
								bA = {
									key = bt,
									adornee = bC,
									anchorPart = bB,
									billboard = bb,
									label = bD,
									baseTitle = bx,
									color = by,
									worldPos = bw,
									highlight = nil,
								}
								M4.WorldEntries[bt] = bA
							else
								bA.baseTitle = bx
								bA.color = by
								bA.worldPos = bw or bA.worldPos
								if _tf(bu) == "Instance" then
									bA.adornee = bu
									if bA.billboard then
										bA.billboard.Adornee = bu
									end
								elseif bA.anchorPart and _tf(bw) == "Vector3" then
									bA.anchorPart.CFrame = _cf(bw)
								end
							end
							if
								bj.getFlag("ESPChams", _F)
								and _tf(bu) == "Instance"
								and (bu:IsA("Model") or bu:IsA("BasePart"))
							then
								if not bA.highlight or not bA.highlight.Parent then
									local hl = _iw("Highlight")
									hl.Name = "KH_BN_WCHAM_" .. _ts(bt)
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.FillTransparency = 0.72
									hl.OutlineTransparency = 0.1
									hl.Parent = bz
									bA.highlight = hl
								end
								bA.highlight.Adornee = bu
								bA.highlight.FillColor = by
								bA.highlight.OutlineColor = by
								bA.highlight.Enabled = _T
							elseif bA.highlight then
								bA.highlight.Enabled = _F
							end
						end
						function bl.removeMarker(bt)
							local bu = M4.WorldEntries[bt]
							if not bu then
								return
							end
							if bu.highlight then
								_pc(bu.highlight.Destroy, bu.highlight)
							end
							if bu.billboard then
								_pc(bu.billboard.Destroy, bu.billboard)
							end
							if bu.anchorPart then
								_pc(bu.anchorPart.Destroy, bu.anchorPart)
							end
							M4.WorldEntries[bt] = nil
						end
						function bl.scanAll()
							bl.refreshFilter()
							local ws = bj.getWorkspace()
							if not ws then
								return
							end
							local bt = {}
							local bu = bj.safeFindFirstChild(ws, "World", _F)
							if bj.getFlag("BossESP", _F) then
								local bw = bj.getFlag("BossESPColor", _cr(255, 80, 115))
								if _tf(bw) ~= "Color3" then
									bw = _cr(255, 80, 115)
								end
								local bx = { ws }
								local by = bj.safeFindFirstChild(ws, "Humanoids", _F)
								if by then
									_tin(bx, by)
								end
								for _, bz in _ip(bx) do
									for _, bA in _ip(bz:GetChildren()) do
										if _tf(bA) == "Instance" and bA:IsA("Model") then
											local bB = bj.safeGetAttribute(bA, "Boss") == _T
											local bC = bj.safeGetAttribute(bA, "NpcName")
											if not bB and type(bC) == "string" then
												for _, bn in _ip(bh) do
													if bC == bn then
														bB = _T
														break
													end
												end
											end
											if bB and bj.safeGetAttribute(bA, "non_hit_npc") ~= _T then
												local hp, bD = bj.getModelHealth(bA)
												if hp > 0 then
													local bE =
														_sf("[BOSS] %s [%d/%d]", _ts(bC or bA.Name), _mf(hp), _mf(bD))
													local k = "boss_" .. _ts(bA)
													bt[k] = _T
													bl.setMarker(k, bA, bj.getInstancePosition(bA), bE, bw)
												end
											end
										end
									end
								end
								local bz = bj.safeGetAttribute(ws, "FrostFangSpawnPosition")
								if _tf(bz) == "Vector3" then
									bt["event_frost_fang_spawn"] = _T
									bl.setMarker("event_frost_fang_spawn", nil, bz, "[RAID] Frost Fang Spawn", bw)
								elseif _tf(bz) == "CFrame" then
									bt["event_frost_fang_spawn"] = _T
									bl.setMarker(
										"event_frost_fang_spawn",
										nil,
										bz.Position,
										"[RAID] Frost Fang Spawn",
										bw
									)
								end
							end
							if bj.getFlag("QuestBoardESP", _F) and bu then
								local bw = bj.getFlag("QuestBoardESPColor", _cr(115, 225, 145))
								if _tf(bw) ~= "Color3" then
									bw = _cr(115, 225, 145)
								end
								local bx = bj.safeFindFirstChild(bu, "Quest Boards", _F)
								if bx then
									for _, by in _ip(bx:GetChildren()) do
										local bz = bj.safeGetAttribute(by, "LevelRequirement")
										local bA = bj.safeGetAttribute(by, "LevelMax")
										local bB = bz and _sf("%s [Lv.%s-%s]", _ts(by.Name), _ts(bz), _ts(bA or bz))
											or _ts(by.Name)
										local k = "qboard_" .. _ts(by)
										bt[k] = _T
										bl.setMarker(k, by, bj.getInstancePosition(by), bB, bw)
									end
								end
							end
							if bj.getFlag("MerchantESP", _F) then
								local bw = bj.getFlag("MerchantESPColor", _cr(245, 195, 75))
								if _tf(bw) ~= "Color3" then
									bw = _cr(245, 195, 75)
								end
								local bx = bj.safeGetAttribute(ws, "BlackMerchantPosition")
								if _tf(bx) == "Vector3" then
									bt["black_merchant"] = _T
									bl.setMarker("black_merchant", nil, bx, "Black Merchant", bw)
								elseif _tf(bx) == "CFrame" then
									bt["black_merchant"] = _T
									bl.setMarker("black_merchant", nil, bx.Position, "Black Merchant", bw)
								end
								local by = bu and bj.safeFindFirstChild(bu, "Nen", _F)
								local bz = by and bj.safeFindFirstChild(by, "current_wizard", _F)
								if bz then
									bt["nen_wizard"] = _T
									bl.setMarker(
										"nen_wizard",
										bz,
										bj.getInstancePosition(bz),
										"Nen Master",
										_cr(190, 95, 255)
									)
								end
							end
							if bj.getFlag("ChestESP", _F) and bu then
								local bw = bj.safeFindFirstChild(bu, "Chests", _F)
								if bw then
									for _, bx in _ip(bw:GetChildren()) do
										if not bj.safeGetAttribute(bx, "OpenedChest") then
											local by = bj.safeGetAttribute(bx, "ChestType") or bx.Name
											local bz = bl.getChestOwnerName(bx)
											local bA = bz and _sf("%s (%s)", _ts(by), bz) or _ts(by)
											local k = "chest_" .. _ts(bx)
											bt[k] = _T
											bl.setMarker(k, bx, bj.getInstancePosition(bx), bA, _cr(255, 215, 70))
										end
									end
								end
							end
							if bj.getFlag("MeditationMatESP", _F) and bu then
								local bw = bj.getFlag("MeditationMatESPColor", _cr(140, 200, 255))
								if _tf(bw) ~= "Color3" then
									bw = _cr(140, 200, 255)
								end
								local bx = bj.safeFindFirstChild(bu, "MeditationMats", _F)
									or bj.safeFindFirstChild(bu, "Meditation", _F)
								if bx then
									for _, by in _ip(bx:GetChildren()) do
										local k = "mat_" .. _ts(by)
										bt[k] = _T
										bl.setMarker(k, by, bj.getInstancePosition(by), "Meditation Mat", bw)
									end
								end
							end
							for k in _pr(M4.WorldEntries) do
								if not bt[k] then
									bl.removeMarker(k)
								end
							end
						end
						function bl.stepRender(bt)
							local bu = bt and bj.safeReadProp(bt, "Position")
							local bw = _tn(bj.getFlag("WorldEspDistance", 5000)) or 5000
							local bx = bj.getFlag("ESPShowDist", _T)
							local by = _tn(bj.getFlag("ESPTextSize", 13)) or 13
							local bz = bj.getFlag("HudESPScale", _T)
									and _mc(_tn(bj.getFlag("HudESPSize", 1.0)) or 1.0, 0.5, 2.5)
								or 1.0
							for bA, bB in _pr(M4.WorldEntries) do
								local bC = bB.adornee and bj.getInstancePosition(bB.adornee) or bB.worldPos
								if not bC then
									bl.removeMarker(bA)
								else
									local bD = _tf(bu) == "Vector3" and (bC - bu).Magnitude or 0
									local bE = bD <= bw
									if bB.billboard then
										bB.billboard.Enabled = bE
									end
									if bB.highlight then
										bB.highlight.Enabled = bE and bj.getFlag("ESPChams", _F)
									end
									if bE and bB.label then
										bB.label.Text = bx and _sf("%s [%.0fm]", bB.baseTitle, bD) or bB.baseTitle
										bB.label.TextColor3 = bB.color
										bB.label.TextSize = _mx(10, _mf(by * bz))
										bB.label.Font = bk.getFontEnum()
									end
								end
							end
						end
						function bl.clearAll()
							local bt = {}
							for k in _pr(M4.WorldEntries) do
								_tin(bt, k)
							end
							for _, k in _ip(bt) do
								bl.removeMarker(k)
							end
						end
					end
					do
						function bo.captureLightingOriginals()
							if M4.SavedLighting then
								return
							end
							local bt = bj.getServiceSafe("Lighting")
							if not bt then
								return
							end
							M4.SavedLighting = {
								Brightness = bj.safeReadProp(bt, "Brightness") or 2,
								ClockTime = bj.safeReadProp(bt, "ClockTime") or 12,
								FogEnd = bj.safeReadProp(bt, "FogEnd") or 10000,
								FogStart = bj.safeReadProp(bt, "FogStart") or 0,
								GlobalShadows = bj.safeReadProp(bt, "GlobalShadows") ~= _F,
								Ambient = bj.safeReadProp(bt, "Ambient"),
								OutdoorAmbient = bj.safeReadProp(bt, "OutdoorAmbient"),
								ColorShift_Top = bj.safeReadProp(bt, "ColorShift_Top"),
							}
						end
						function bo.applyLightingSettings()
							local bt = bj.getServiceSafe("Lighting")
							if not bt then
								return
							end
							local bu = bj.getFlag("ForceDay", _F)
							local bw = bj.getFlag("ForceNight", _F)
							local bx = bj.getFlag("CustomTime", _F)
							local by = bj.getFlag("AmbientTint", _F)
							local bz = bj.getFlag("Fullbright", _F)
							local bA = bj.getFlag("NoFog", _F)
							if not (bu or bw or bx or by or bz or bA) then
								return
							end
							bo.captureLightingOriginals()
							if bu then
								bj.safeWriteProp(bt, "ClockTime", 14)
							elseif bw then
								bj.safeWriteProp(bt, "ClockTime", 2)
							elseif bx then
								bj.safeWriteProp(bt, "ClockTime", _tn(bj.getFlag("CustomClockHour", 14)) or 14)
							end
							if bz then
								bj.safeWriteProp(bt, "Brightness", 2)
								bj.safeWriteProp(bt, "GlobalShadows", _F)
								bj.safeWriteProp(bt, "FogEnd", 100000000)
							end
							if bA then
								local bB = _tn(bj.safeReadProp(bt, "FogEnd")) or 0
								if bB < 100000000 then
									bj.safeWriteProp(bt, "FogStart", 100000000)
									bj.safeWriteProp(bt, "FogEnd", 100000000)
								end
							end
							if by then
								local bB = bj.getFlag("AmbientTintColor", _cr(255, 240, 225))
								if _tf(bB) == "Color3" then
									bj.safeWriteProp(bt, "Ambient", bB)
									bj.safeWriteProp(bt, "OutdoorAmbient", bB)
								end
							end
						end
						function bo.restoreLightingIfIdle()
							if
								bj.getFlag("ForceDay", _F)
								or bj.getFlag("ForceNight", _F)
								or bj.getFlag("CustomTime", _F)
								or bj.getFlag("AmbientTint", _F)
								or bj.getFlag("Fullbright", _F)
								or bj.getFlag("NoFog", _F)
							then
								return
							end
							local bt = bj.getServiceSafe("Lighting")
							if bt and M4.SavedLighting then
								for bu, bw in _pr(M4.SavedLighting) do
									if bw ~= nil then
										bj.safeWriteProp(bt, bu, bw)
									end
								end
								M4.SavedLighting = nil
							end
						end
						function bo.applyRemoveAtmosphere(bt)
							local bu = bj.getServiceSafe("Lighting")
							if not bu then
								return
							end
							if bt then
								for _, bw in _ip(bu:GetDescendants()) do
									if _tf(bw) == "Instance" and bw:IsA("Atmosphere") then
										if M4.SavedAtmospheres[bw] == nil then
											M4.SavedAtmospheres[bw] = {
												Density = bj.safeReadProp(bw, "Density") or 0.3,
												Haze = bj.safeReadProp(bw, "Haze") or 0,
											}
										end
										bj.safeWriteProp(bw, "Density", 0)
										bj.safeWriteProp(bw, "Haze", 0)
									end
								end
							else
								for bw, bx in _pr(M4.SavedAtmospheres) do
									if _tf(bw) == "Instance" and bw.Parent then
										bj.safeWriteProp(bw, "Density", bx.Density)
										bj.safeWriteProp(bw, "Haze", bx.Haze)
									end
									M4.SavedAtmospheres[bw] = nil
								end
							end
						end
						function bo.applyRemovePostEffects(bt)
							local bu = bj.getServiceSafe("Lighting")
							if not bu then
								return
							end
							local bw = {
								"BloomEffect",
								"BlurEffect",
								"ColorCorrectionEffect",
								"SunRaysEffect",
								"DepthOfFieldEffect",
							}
							if bt then
								for _, bx in _ip(bu:GetDescendants()) do
									if _tf(bx) == "Instance" then
										for _, by in _ip(bw) do
											if bx:IsA(by) then
												if M4.SavedPostEffects[bx] == nil then
													M4.SavedPostEffects[bx] = bj.safeReadProp(bx, "Enabled") ~= _F
												end
												bj.safeWriteProp(bx, "Enabled", _F)
												break
											end
										end
									end
								end
							else
								for bx, by in _pr(M4.SavedPostEffects) do
									if _tf(bx) == "Instance" and bx.Parent then
										bj.safeWriteProp(bx, "Enabled", by)
									end
									M4.SavedPostEffects[bx] = nil
								end
							end
						end
						function bo.applyFOV(bt)
							local bu = bj.getCamera()
							if not bu then
								return
							end
							if bt then
								if M4.SavedCamera.FieldOfView == nil then
									M4.SavedCamera.FieldOfView = bj.safeReadProp(bu, "FieldOfView") or 70
								end
								local bw = _mc(_tn(bj.getFlag("FOVValue", 75)) or 75, 40, 120)
								bj.safeWriteProp(bu, "FieldOfView", bw)
							elseif M4.SavedCamera.FieldOfView ~= nil then
								bj.safeWriteProp(bu, "FieldOfView", M4.SavedCamera.FieldOfView)
								M4.SavedCamera.FieldOfView = nil
							end
						end
						function bo.applyInfZoom(bt)
							local lp = bj.getLocalPlayer()
							if not lp then
								return
							end
							if bt then
								if M4.SavedCamera.CameraMaxZoomDistance == nil then
									M4.SavedCamera.CameraMaxZoomDistance = bj.safeReadProp(lp, "CameraMaxZoomDistance")
										or 400
								end
								bj.safeWriteProp(lp, "CameraMaxZoomDistance", 100000)
							elseif M4.SavedCamera.CameraMaxZoomDistance ~= nil then
								bj.safeWriteProp(lp, "CameraMaxZoomDistance", M4.SavedCamera.CameraMaxZoomDistance)
								M4.SavedCamera.CameraMaxZoomDistance = nil
							end
						end
						function bo.setFreecamEnabled(bt)
							local bu = bj.getCamera()
							local bw = bj.getRoot(nil)
							if bt then
								if M4.Freecam.active then
									return
								end
								M4.Freecam.active = _T
								if bu then
									M4.Freecam.savedType = bj.safeReadProp(bu, "CameraType")
									M4.Freecam.savedSubject = bj.safeReadProp(bu, "CameraSubject")
									local bx = bj.safeReadProp(bu, "CFrame") or _cf(0, 15, 0)
									M4.Freecam.cf = bx
									local rx, ry = 0, 0
									if type(bx.ToEulerAnglesYXZ) == "function" then
										local ok, p, y = _pc(bx.ToEulerAnglesYXZ, bx)
										if ok then
											rx = _tn(p) or 0
											ry = _tn(y) or 0
										end
									end
									M4.Freecam.pitch = _mc(rx, -1.3, 1.3)
									M4.Freecam.yaw = ry
									bj.safeWriteProp(bu, "CameraType", Enum.CameraType.Scriptable)
								end
								if bw then
									bj.safeWriteProp(bw, "Anchored", _T)
								end
							else
								if not M4.Freecam.active then
									return
								end
								M4.Freecam.active = _F
								M4.Freecam.rmbDown = _F
								if bu then
									if M4.Freecam.savedType ~= nil then
										bj.safeWriteProp(bu, "CameraType", M4.Freecam.savedType)
									else
										bj.safeWriteProp(bu, "CameraType", Enum.CameraType.Custom)
									end
									if M4.Freecam.savedSubject ~= nil then
										bj.safeWriteProp(bu, "CameraSubject", M4.Freecam.savedSubject)
									end
								end
								if bw then
									bj.safeWriteProp(bw, "Anchored", _F)
								end
								M4.Freecam.cf = nil
							end
						end
						function bo.stepFreecam(dt)
							if not M4.Freecam.active then
								return
							end
							local bt = bj.getCamera()
							local bu = bj.getServiceSafe("UserInputService")
							if not bt or not bu then
								return
							end
							local bw = _mc(_tn(dt) or 0.016, 0.001, 0.1)
							local bx = _tn(bj.getFlag("FreeCamSpeed", 80)) or 80
							local by = type(bu.IsKeyDown) == "function"
								and (bu:IsKeyDown(Enum.KeyCode.LeftShift) or bu:IsKeyDown(Enum.KeyCode.RightShift))
							if by then
								bx = bx * 2.2
							end
							local bz = type(bu.IsMouseButtonPressed) == "function"
								and bu:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
							if bz and type(bu.GetMouseDelta) == "function" then
								local bA, bB = _pc(bu.GetMouseDelta, bu)
								if bA and bB then
									M4.Freecam.yaw = M4.Freecam.yaw - (_tn(bB.X) or 0) * 0.0045
									M4.Freecam.pitch = _mc(M4.Freecam.pitch - (_tn(bB.Y) or 0) * 0.0045, -1.3, 1.3)
								end
							end
							local bA = _CF.fromEulerAnglesYXZ(M4.Freecam.pitch, M4.Freecam.yaw, 0)
							local bB = (M4.Freecam.cf and M4.Freecam.cf.Position) or _vn(0, 15, 0)
							local bC = _V3.zero
							if type(bu.IsKeyDown) == "function" then
								if bu:IsKeyDown(Enum.KeyCode.W) then
									bC = bC + bA.LookVector
								end
								if bu:IsKeyDown(Enum.KeyCode.S) then
									bC = bC - bA.LookVector
								end
								if bu:IsKeyDown(Enum.KeyCode.D) then
									bC = bC + bA.RightVector
								end
								if bu:IsKeyDown(Enum.KeyCode.A) then
									bC = bC - bA.RightVector
								end
								if bu:IsKeyDown(Enum.KeyCode.E) or bu:IsKeyDown(Enum.KeyCode.Space) then
									bC = bC + _vn(0, 1, 0)
								end
								if bu:IsKeyDown(Enum.KeyCode.Q) or bu:IsKeyDown(Enum.KeyCode.LeftControl) then
									bC = bC - _vn(0, 1, 0)
								end
							end
							if bC.Magnitude > 0 then
								bB = bB + bC.Unit * (bx * bw)
							end
							local bD = _cf(bB) * bA
							M4.Freecam.cf = bD
							bj.safeWriteProp(bt, "CFrame", bD)
						end
						function bo.getPlayerDropdownValues()
							local bt = bj.getServiceSafe("Players")
							local lp = bj.getLocalPlayer()
							local bu = {}
							if bt then
								for _, bw in _ip(bt:GetPlayers()) do
									if bw ~= lp then
										_tin(bu, _ts(bj.safeReadProp(bw, "Name") or "Player"))
									end
								end
							end
							table.sort(bu)
							if #bu == 0 then
								_tin(bu, "None")
							end
							return bu
						end
						function bo.applySpectate(bt, bu)
							local bw = bj.getCamera()
							local bx = bj.getServiceSafe("Players")
							if bt and type(bu) == "string" and #bu > 0 and bu ~= "None" and bx then
								local by = bj.safeFindFirstChild(bx, bu, _F)
								local bz = by and bj.getHumanoid(by)
								if bw and bz then
									if not M4.Spectate.active then
										M4.Spectate.savedSubject = bj.safeReadProp(bw, "CameraSubject")
									end
									M4.Spectate.active = _T
									M4.Spectate.targetName = bu
									bj.safeWriteProp(bw, "CameraSubject", bz)
									return _T
								end
								bj.notify("Spectate", "Target character is not spawned yet", 2.5, "Warning")
								return _F
							else
								if M4.Spectate.active and bw then
									local by = bj.getHumanoid(nil)
									bj.safeWriteProp(bw, "CameraSubject", by or M4.Spectate.savedSubject)
								end
								M4.Spectate.active = _F
								M4.Spectate.targetName = ""
								M4.Spectate.savedSubject = nil
								return _F
							end
						end
						function bo.stepFpsAndHud()
							local bt = bj.now()
							M4.Fps.frames = M4.Fps.frames + 1
							local bu = bt - M4.Fps.lastSample
							if bu >= 0.5 then
								M4.Fps.fps = _mx(1, _mf(M4.Fps.frames / bu + 0.5))
								M4.Fps.frames = 0
								M4.Fps.lastSample = bt
							end
							if bj.getFlag("PerfHUD", _F) then
								local bw = bj.getGuiParent()
								if bw and (not M4.Fps.hudGui or not M4.Fps.hudGui.Parent) then
									local sg = _iw("ScreenGui")
									sg.Name = "KatalystHub_BN_FpsHud"
									sg.IgnoreGuiInset = _T
									sg.ResetOnSpawn = _F
									sg.DisplayOrder = 9992
									sg.Parent = bw
									local bx = _iw("TextLabel")
									bx.Name = "HudText"
									bx.Position = _uo(14, 14)
									bx.Size = _uo(270, 26)
									bx.BackgroundColor3 = _cr(16, 16, 20)
									bx.BackgroundTransparency = 0.25
									bx.TextColor3 = _cr(235, 242, 250)
									bx.Font = Enum.Font.RobotoMono
									bx.TextSize = 13
									bx.Text = "FPS: 60 | Mem: 0 MB"
									bx.Parent = sg
									M4.Fps.hudGui = sg
									M4.Fps.hudLabel = bx
								end
								if M4.Fps.hudLabel then
									local bx = bj.getLocalMemoryMb()
									M4.Fps.hudLabel.Text = _sf(
										"FPS: %d | Mem: %d MB | %s",
										M4.Fps.fps,
										bx,
										bj.formatDuration(bt - M4.StartClock)
									)
								end
							elseif M4.Fps.hudGui then
								_pc(M4.Fps.hudGui.Destroy, M4.Fps.hudGui)
								M4.Fps.hudGui = nil
								M4.Fps.hudLabel = nil
							end
						end
						function bo.updatePerfReadouts()
							local bt = bj.now()
							local bu = bj.getLocalMemoryMb()
							local bw = bj.formatDuration(bt - M4.StartClock)
							if M4.Labels.PerfReadout and type(M4.Labels.PerfReadout.SetText) == "function" then
								_pc(
									M4.Labels.PerfReadout.SetText,
									M4.Labels.PerfReadout,
									_sf("FPS: %d | Mem: %d MB | Uptime: %s", M4.Fps.fps, bu, bw)
								)
							end
							if M4.AfkOverlay.stats then
								M4.AfkOverlay.stats.Text =
									_sf("FPS: %d  |  Memory: %d MB  |  Uptime: %s", M4.Fps.fps, bu, bw)
							end
						end
						function bo.applyBlackScreenAfk(bt)
							if bt then
								local bu = bj.getGuiParent()
								if bu and (not M4.AfkOverlay.gui or not M4.AfkOverlay.gui.Parent) then
									local sg = _iw("ScreenGui")
									sg.Name = "KatalystHub_BN_BlackAFK"
									sg.IgnoreGuiInset = _T
									sg.ResetOnSpawn = _F
									sg.DisplayOrder = 9994
									sg.Parent = bu
									local bg = _iw("Frame")
									bg.Size = _us(1, 1)
									bg.BackgroundColor3 = _cr(6, 6, 8)
									bg.BorderSizePixel = 0
									bg.Parent = sg
									local bw = _iw("TextLabel")
									bw.AnchorPoint = _v2(0.5, 0.5)
									bw.Position = _us(0.5, 0.46)
									bw.Size = _uo(420, 32)
									bw.BackgroundTransparency = 1
									bw.Font = Enum.Font.RobotoMono
									bw.TextSize = 20
									bw.TextColor3 = _cr(235, 235, 240)
									bw.Text = "KATALYST — AFK SAVER ACTIVE"
									bw.Parent = bg
									local bx = _iw("TextLabel")
									bx.AnchorPoint = _v2(0.5, 0.5)
									bx.Position = _us(0.5, 0.52)
									bx.Size = _uo(460, 24)
									bx.BackgroundTransparency = 1
									bx.Font = Enum.Font.RobotoMono
									bx.TextSize = 14
									bx.TextColor3 = _cr(165, 175, 190)
									bx.Text = "FPS: 60 | Memory: 0 MB | Uptime: 0s"
									bx.Parent = bg
									M4.AfkOverlay.gui = sg
									M4.AfkOverlay.frame = bg
									M4.AfkOverlay.title = bw
									M4.AfkOverlay.stats = bx
								end
								bo.updatePerfReadouts()
							elseif M4.AfkOverlay.gui then
								_pc(M4.AfkOverlay.gui.Destroy, M4.AfkOverlay.gui)
								M4.AfkOverlay.gui = nil
								M4.AfkOverlay.frame = nil
								M4.AfkOverlay.title = nil
								M4.AfkOverlay.stats = nil
							end
						end
						function bo.applyDisable3DRendering(bt)
							local bu = bj.getServiceSafe("RunService")
							if bu and type(bu.Set3dRenderingEnabled) == "function" then
								_pc(bu.Set3dRenderingEnabled, bu, not bt)
							end
						end
						function bo.applyPotatoGraphics(bt)
							local ws = bj.getWorkspace()
							if not ws then
								return
							end
							if bt then
								local bu = bj.safeFindFirstChildOfClass(ws, "Terrain")
								if bu and not M4.SavedTerrain then
									M4.SavedTerrain = {
										WaterWaveSize = bj.safeReadProp(bu, "WaterWaveSize") or 0.15,
										WaterReflectance = bj.safeReadProp(bu, "WaterReflectance") or 1,
									}
									bj.safeWriteProp(bu, "WaterWaveSize", 0)
									bj.safeWriteProp(bu, "WaterReflectance", 0)
								end
								local bw = 0
								for _, bx in _ip(ws:GetDescendants()) do
									bw = bw + 1
									if bw > 4500 then
										break
									end
									if _tf(bx) == "Instance" and bx:IsA("BasePart") then
										if M4.SavedPotatoParts[bx] == nil then
											M4.SavedPotatoParts[bx] = {
												Material = bj.safeReadProp(bx, "Material"),
												CastShadow = bj.safeReadProp(bx, "CastShadow"),
												Reflectance = bj.safeReadProp(bx, "Reflectance"),
											}
										end
										bj.safeWriteProp(bx, "Material", Enum.Material.SmoothPlastic)
										bj.safeWriteProp(bx, "CastShadow", _F)
										bj.safeWriteProp(bx, "Reflectance", 0)
									end
								end
							else
								local bu = bj.safeFindFirstChildOfClass(ws, "Terrain")
								if bu and M4.SavedTerrain then
									bj.safeWriteProp(bu, "WaterWaveSize", M4.SavedTerrain.WaterWaveSize)
									bj.safeWriteProp(bu, "WaterReflectance", M4.SavedTerrain.WaterReflectance)
									M4.SavedTerrain = nil
								end
								for bw, bx in _pr(M4.SavedPotatoParts) do
									if _tf(bw) == "Instance" and bw.Parent then
										if bx.Material ~= nil then
											bj.safeWriteProp(bw, "Material", bx.Material)
										end
										if bx.CastShadow ~= nil then
											bj.safeWriteProp(bw, "CastShadow", bx.CastShadow)
										end
										if bx.Reflectance ~= nil then
											bj.safeWriteProp(bw, "Reflectance", bx.Reflectance)
										end
									end
									M4.SavedPotatoParts[bw] = nil
								end
							end
						end
						function bo.applyStripEffects(bt)
							local ws = bj.getWorkspace()
							if not ws then
								return 0
							end
							local bu = { "ParticleEmitter", "Trail", "Beam", "Sparkles", "Fire", "Smoke" }
							local bw = 0
							if bt then
								local bx = 0
								for _, by in _ip(ws:GetDescendants()) do
									bx = bx + 1
									if bx > 4500 then
										break
									end
									if _tf(by) == "Instance" then
										for _, bz in _ip(bu) do
											if by:IsA(bz) then
												if M4.SavedEffects[by] == nil then
													M4.SavedEffects[by] = bj.safeReadProp(by, "Enabled") ~= _F
												end
												bj.safeWriteProp(by, "Enabled", _F)
												bw = bw + 1
												break
											end
										end
									end
								end
							else
								for bx, by in _pr(M4.SavedEffects) do
									if _tf(bx) == "Instance" and bx.Parent then
										bj.safeWriteProp(bx, "Enabled", by)
										bw = bw + 1
									end
									M4.SavedEffects[bx] = nil
								end
							end
							return bw
						end
						function bo.stepHidePlayers()
							local bt = bj.getFlag("HideOtherPlayers", _F)
							local bu = bj.getServiceSafe("Players")
							local lp = bj.getLocalPlayer()
							if bt and bu then
								for _, bw in _ip(bu:GetPlayers()) do
									if bw ~= lp then
										local ch = bj.getCharacter(bw)
										if ch then
											for _, d in _ip(ch:GetDescendants()) do
												if _tf(d) == "Instance" and (d:IsA("BasePart") or d:IsA("Decal")) then
													if M4.HiddenPlayers[d] == nil then
														M4.HiddenPlayers[d] = bj.safeReadProp(
															d,
															"LocalTransparencyModifier"
														) or 0
													end
													bj.safeWriteProp(d, "LocalTransparencyModifier", 1)
												end
											end
										end
									end
								end
							else
								for bw, bx in _pr(M4.HiddenPlayers) do
									if _tf(bw) == "Instance" and bw.Parent then
										bj.safeWriteProp(bw, "LocalTransparencyModifier", bx)
									end
									M4.HiddenPlayers[bw] = nil
								end
							end
						end
						function bo.stepLocalAppearance()
							local bt = bj.getCharacter(nil)
							local bu = bj.getFlag("LocalInvisible", _F)
							local bw = bj.getFlag("GrayCharacter", _F)
							if bu and bt then
								for _, d in _ip(bt:GetDescendants()) do
									if _tf(d) == "Instance" and (d:IsA("BasePart") or d:IsA("Decal")) then
										if M4.LocalInvisSaved[d] == nil then
											M4.LocalInvisSaved[d] = _tn(bj.safeReadProp(d, "Transparency")) or 0
										end
										bj.safeWriteProp(d, "Transparency", 1)
									end
								end
							else
								for bx, by in _pr(M4.LocalInvisSaved) do
									if _tf(bx) == "Instance" and bx.Parent then
										bj.safeWriteProp(bx, "Transparency", by)
									end
									M4.LocalInvisSaved[bx] = nil
								end
							end
							if bw and bt then
								for _, d in _ip(bt:GetDescendants()) do
									if _tf(d) == "Instance" and d:IsA("BasePart") then
										if M4.GrayCharSaved[d] == nil then
											M4.GrayCharSaved[d] = bj.safeReadProp(d, "Color")
										end
										bj.safeWriteProp(d, "Color", _cr(145, 145, 150))
									end
								end
							else
								for bx, by in _pr(M4.GrayCharSaved) do
									if _tf(bx) == "Instance" and bx.Parent and by ~= nil then
										bj.safeWriteProp(bx, "Color", by)
									end
									M4.GrayCharSaved[bx] = nil
								end
							end
						end
						function bo.stepStreamerMode()
							local bt = bj.getFlag("HideAllNames", _F) or bj.getFlag("StreamerMode", _F)
							local bu = bj.getServiceSafe("Players")
							local lp = bj.getLocalPlayer()
							if not bu then
								return
							end
							if bt then
								for _, bw in _ip(bu:GetPlayers()) do
									local bx = bj.getFlag("HideAllNames", _F)
									if bx or bw == lp then
										local by = bj.getHumanoid(bw)
										if by then
											if M4.StreamerOriginalNames[by] == nil then
												M4.StreamerOriginalNames[by] = bj.safeReadProp(by, "DisplayName")
											end
											bj.safeWriteProp(by, "DisplayName", "KatalystHub Player")
										end
									end
								end
							else
								for bw, bx in _pr(M4.StreamerOriginalNames) do
									if _tf(bw) == "Instance" and bw.Parent and bx ~= nil then
										bj.safeWriteProp(bw, "DisplayName", bx)
									end
									M4.StreamerOriginalNames[bw] = nil
								end
							end
						end
						function bo.applyFpsCap()
							local bt = bj.resolveExecGlobal("setfpscap")
							if type(bt) ~= "function" then
								return
							end
							if (not M4.Fps.focused) and bj.getFlag("BgFpsCapEnabled", _F) then
								_pc(bt, _mc(_tn(bj.getFlag("BgFpsCap", 15)) or 15, 5, 60))
							elseif bj.getFlag("FpsCapEnabled", _F) then
								_pc(bt, _mc(_tn(bj.getFlag("FpsCap", 60)) or 60, 15, 240))
							else
								_pc(bt, 999)
							end
						end
					end
					do
						function bq.httpGetJson(bt)
							local bu = bj.resolveRequest()
							if type(bu) == "function" then
								local ok, bw = _pc(bu, { Url = bt, Method = "GET" })
								if ok and type(bw) == "table" and type(bw.Body) == "string" then
									local bx = bj.jsonDecode(bw.Body)
									if type(bx) == "table" then
										return bx
									end
								end
							end
							if game and type(game.HttpGet) == "function" then
								local ok, bw = _pc(game.HttpGet, game, bt)
								if ok and type(bw) == "string" then
									local bx = bj.jsonDecode(bw)
									if type(bx) == "table" then
										return bx
									end
								end
							end
							return nil
						end
						function bq.loadCaches()
							local bt = bj.vfsRead(M4.ServerBrowser.recentFile)
							if bt then
								local bu = bj.jsonDecode(bt)
								if type(bu) == "table" then
									M4.ServerBrowser.recent = bu
								end
							end
							local bu = bj.vfsRead(M4.ServerBrowser.visitedFile)
							if bu then
								local bw = bj.jsonDecode(bu)
								if type(bw) == "table" then
									M4.ServerBrowser.visited = bw
								end
							end
						end
						function bq.saveCaches()
							bj.vfsWrite(M4.ServerBrowser.recentFile, bj.jsonEncode(M4.ServerBrowser.recent))
							bj.vfsWrite(M4.ServerBrowser.visitedFile, bj.jsonEncode(M4.ServerBrowser.visited))
						end
						function bq.recordCurrentServer()
							local bt = _ts(game and game.JobId or "")
							local bu = _tn(game and game.PlaceId) or 0
							if #bt == 0 or bu == 0 then
								return
							end
							M4.ServerBrowser.visited[bt] = bj.unixTime()
							local bw = {}
							for _, bx in _ip(M4.ServerBrowser.recent) do
								if type(bx) == "table" and bx.id ~= bt then
									_tin(bw, bx)
								end
							end
							local bx = bj.getServiceSafe("Players")
							local by = bx and #bx:GetPlayers() or 1
							local bz = (bx and _tn(bj.safeReadProp(bx, "MaxPlayers"))) or 30
							_tin(
								bw,
								1,
								{ id = bt, placeId = bu, playing = by, maxPlayers = bz, seenAt = bj.unixTime() }
							)
							while #bw > 15 do
								_trm(bw)
							end
							M4.ServerBrowser.recent = bw
							bq.saveCaches()
						end
						function bq.getRecentDropdownValues()
							local bt = {}
							M4.ServerBrowser.recentMap = {}
							for bu, bw in _ip(M4.ServerBrowser.recent) do
								if type(bw) == "table" and type(bw.id) == "string" and #bw.id > 0 then
									local bx = bw.id:sub(1, 8)
									local by = _sf(
										"#%d  %d/%d players  %s",
										bu,
										_tn(bw.playing) or 0,
										_tn(bw.maxPlayers) or 30,
										bx
									)
									M4.ServerBrowser.recentMap[by] = bw
									_tin(bt, by)
								end
							end
							if #bt == 0 then
								_tin(bt, "No recent servers")
							end
							return bt
						end
						function bq.fetchPublicServers(bt)
							if M4.ServerBrowser.isFetching then
								return M4.ServerBrowser.entries
							end
							M4.ServerBrowser.isFetching = _T
							local bu = _tn(game and game.PlaceId) or 0
							local bw = _ts(game and game.JobId or "")
							local bx = _tn(bj.getFlag("HopMinPlayers", 0)) or 0
							local by = _tn(bj.getFlag("HopMaxPlayers", 30)) or 30
							local bz = (bt == "Smallest") and "Asc" or "Desc"
							local bA = {}
							local bB = ""
							local bC = 3
							for bD = 1, bC do
								local bE = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100%s",
									bu,
									bz,
									(#bB > 0) and ("&cursor=" .. bB) or ""
								)
								local bF = bq.httpGetJson(bE)
								if type(bF) ~= "table" or type(bF.data) ~= "table" then
									break
								end
								for _, bG in _ip(bF.data) do
									if type(bG) == "table" and type(bG.id) == "string" and bG.id ~= bw then
										local bH = _tn(bG.playing) or 0
										local bI = _tn(bG.maxPlayers) or 30
										if bH < bI and bH >= bx and bH <= by then
											_tin(
												bA,
												{
													id = bG.id,
													playing = bH,
													maxPlayers = bI,
													ping = _tn(bG.ping) or 999,
													fps = _tn(bG.fps) or 60,
												}
											)
										end
									end
								end
								if type(bF.nextPageCursor) == "string" and #bF.nextPageCursor > 0 and bD < bC then
									bB = bF.nextPageCursor
								else
									break
								end
							end
							if bt == "Smallest" then
								table.sort(bA, function(a, b)
									if a.playing ~= b.playing then
										return a.playing < b.playing
									end
									return a.ping < b.ping
								end)
							elseif bt == "Fullest" then
								table.sort(bA, function(a, b)
									if a.playing ~= b.playing then
										return a.playing > b.playing
									end
									return a.ping < b.ping
								end)
							elseif bt == "Lowest Ping" then
								table.sort(bA, function(a, b)
									return a.ping < b.ping
								end)
							end
							M4.ServerBrowser.entries = bA
							M4.ServerBrowser.isFetching = _F
							return bA
						end
						function bq.getPublicDropdownValues(bt)
							local bu = bq.fetchPublicServers(bt or bj.getFlag("HopTo", "Random"))
							local bw = {}
							M4.ServerBrowser.labelMap = {}
							for bx, by in _ip(bu) do
								local bz = _sf(
									"#%d  %d/%d players  %dms  %s",
									bx,
									by.playing,
									by.maxPlayers,
									_mf(by.ping),
									by.id:sub(1, 8)
								)
								M4.ServerBrowser.labelMap[bz] = by.id
								_tin(bw, bz)
							end
							if #bw == 0 then
								_tin(bw, "No other servers")
							end
							return bw
						end
						function bq.parseJobOrLink(bt)
							local s = bj.trim(_ts(bt or ""))
							if #s == 0 then
								return nil, nil
							end
							local bu = _tn(s:match("placeId=(%d+)"))
							local bw = s:match("gameInstanceId=([%x%-]+)")
							if bw and #bw > 0 then
								return bu or _tn(game and game.PlaceId), bw
							end
							if s:match("^[%x%-]+$") and #s >= 8 then
								return _tn(game and game.PlaceId), s
							end
							return nil, nil
						end
						function bq.joinByJobOrLink(bt)
							local bu, bw = bq.parseJobOrLink(bt)
							if not bw then
								bj.notify("Server Join", "Invalid Job ID or server link", 3, "Warning")
								return _F
							end
							local bx = bj.getServiceSafe("TeleportService")
							local lp = bj.getLocalPlayer()
							if not bx or not lp then
								bj.notify("Server Join", "TeleportService unavailable", 3, "Warning")
								return _F
							end
							M4.TeleportWatch.active = _T
							M4.TeleportWatch.startedAt = bj.now()
							local ok = _pc(bx.TeleportToPlaceInstance, bx, bu or game.PlaceId, bw, lp)
							if not ok then
								M4.TeleportWatch.active = _F
								bj.notify("Server Join", "That server's gone or unreachable", 3, "Warning")
							end
							return ok
						end
						function bq.hopSmart(bt)
							if M4.ServerBrowser.isHopping then
								return _F
							end
							M4.ServerBrowser.isHopping = _T
							local bu = _ts(bj.getFlag("HopTo", "Random"))
							local bw = bq.fetchPublicServers(bu)
							local bx = nil
							if #bw > 0 then
								if bu == "Random" then
									local by = {}
									for _, bz in _ip(bw) do
										if not M4.ServerBrowser.visited[bz.id] then
											_tin(by, bz)
										end
									end
									local bz = (#by > 0) and by or bw
									bx = bz[math.random(1, #bz)]
								else
									bx = bw[1]
								end
							end
							if not bx then
								M4.ServerBrowser.isHopping = _F
								bj.notify("Server Hop", "No other servers available", 3, "Info")
								return _F
							end
							M4.ServerBrowser.hopCount = M4.ServerBrowser.hopCount + 1
							M4.ServerBrowser.visited[bx.id] = bj.unixTime()
							bq.saveCaches()
							if bj.getFlag("WebhookOnHop", _F) then
								bs.sendEvent(
									"Server Hop",
									_sf(
										"Hopping (%s) -> %s (%d/%d players)",
										_ts(bt or bu),
										bx.id:sub(1, 8),
										bx.playing,
										bx.maxPlayers
									),
									3447003,
									"hop"
								)
							end
							local by = bj.getServiceSafe("TeleportService")
							local lp = bj.getLocalPlayer()
							if by and lp then
								M4.TeleportWatch.active = _T
								M4.TeleportWatch.startedAt = bj.now()
								local ok = _pc(by.TeleportToPlaceInstance, by, game.PlaceId, bx.id, lp)
								if ok then
									M4.ServerBrowser.isHopping = _F
									return _T
								end
							end
							M4.TeleportWatch.active = _F
							M4.ServerBrowser.isHopping = _F
							bj.notify("Server Hop", "Failed to teleport to selected server", 3, "Warning")
							return _F
						end
						function bq.saveSpotForRejoin()
							local bt = bj.getRoot(nil)
							if not bt then
								return _F
							end
							local bu = bj.safeReadProp(bt, "Position")
							if _tf(bu) ~= "Vector3" then
								return _F
							end
							return bj.vfsWrite(
								M4.ServerBrowser.rejoinSpotFile,
								bj.jsonEncode({
									placeId = _tn(game and game.PlaceId) or 0,
									x = bu.X,
									y = bu.Y,
									z = bu.Z,
									savedAt = bj.unixTime(),
								})
							)
						end
						function bq.restoreSavedSpotIfPresent()
							if not bj.getFlag("RejoinRestoreSpot", _T) then
								return
							end
							local bt = bj.vfsRead(M4.ServerBrowser.rejoinSpotFile)
							if not bt then
								return
							end
							local bu = bj.jsonDecode(bt)
							if type(bu) ~= "table" or _tn(bu.placeId) ~= _tn(game and game.PlaceId) then
								return
							end
							local bw = _tn(bu.savedAt) or 0
							if bw > 0 and (bj.unixTime() - bw) > 300 then
								return
							end
							local bx = bj.getRoot(nil)
							if bx and type(bu.x) == "number" and type(bu.y) == "number" and type(bu.z) == "number" then
								bj.safeWriteProp(bx, "CFrame", _cf(bu.x, bu.y, bu.z))
								bj.vfsWrite(M4.ServerBrowser.rejoinSpotFile, "{}")
								bj.notify("Rejoin", "Restored saved spot", 3, "Success")
							end
						end
						function bq.rejoinSameSpot()
							bq.saveSpotForRejoin()
							local bt = bj.getServiceSafe("TeleportService")
							local lp = bj.getLocalPlayer()
							if bt and lp then
								M4.TeleportWatch.active = _T
								M4.TeleportWatch.startedAt = bj.now()
								local ok = _pc(bt.TeleportToPlaceInstance, bt, game.PlaceId, game.JobId, lp)
								if not ok then
									M4.TeleportWatch.active = _F
									bj.notify("Rejoin", "Could not rejoin current instance", 3, "Warning")
								end
								return ok
							end
							bj.notify("Rejoin", "TeleportService unavailable", 3, "Warning")
							return _F
						end
						function bq.setHopTimerEnabled(bt, bu)
							M4.HopTimer.active = bt == _T
							M4.HopTimer.minutes = _mc(_tn(bu) or 30, 1, 180)
							M4.HopTimer.startedAt = bj.now()
							if M4.Labels.HopTimer and type(M4.Labels.HopTimer.SetText) == "function" then
								if M4.HopTimer.active then
									_pc(
										M4.Labels.HopTimer.SetText,
										M4.Labels.HopTimer,
										_sf("Hop Timer: %dm 00s remaining", M4.HopTimer.minutes)
									)
								else
									_pc(M4.Labels.HopTimer.SetText, M4.Labels.HopTimer, "Hop Timer: Off")
								end
							end
						end
						function bq.stepHopTimer()
							if not M4.HopTimer.active then
								return
							end
							local bt = M4.HopTimer.minutes * 60
							local bu = _mx(0, bt - (bj.now() - M4.HopTimer.startedAt))
							if M4.Labels.HopTimer and type(M4.Labels.HopTimer.SetText) == "function" then
								_pc(
									M4.Labels.HopTimer.SetText,
									M4.Labels.HopTimer,
									"Hop Timer: " .. bj.formatDuration(bu) .. " remaining"
								)
							end
							if bu <= 0 then
								M4.HopTimer.startedAt = bj.now()
								_tks(function()
									bq.hopSmart("Scheduled timer")
								end)
							end
						end
						function bq.bindRecoverySignals()
							if M4.ReconnectState.hooked then
								return
							end
							M4.ReconnectState.hooked = _T
							local bt = bj.getServiceSafe("GuiService")
							if bt then
								bj.safeConnect("ExtErrorReconnect", bt.ErrorMessageChanged, function()
									if S.Unloaded or M4.ReconnectState.triggered then
										return
									end
									if bj.getFlag("ShutdownHop", _F) then
										M4.ReconnectState.triggered = _T
										_tks(function()
											bq.hopSmart("Shutdown / Disconnect")
										end)
									elseif bj.getFlag("AutoReconnect", _F) then
										M4.ReconnectState.triggered = _T
										local bu = bj.getServiceSafe("TeleportService")
										local lp = bj.getLocalPlayer()
										if bu and lp then
											_pc(bu.Teleport, bu, game.PlaceId, lp)
										end
									end
								end)
							end
						end
						function bq.enableAntiKick(bt)
							if not bt or M4.ReconnectState.antiKickHooked then
								return
							end
							local bu = bj.resolveExecGlobal("hookmetamethod")
							local bw = bj.resolveExecGlobal("newcclosure")
							local bx = bj.resolveExecGlobal("getnamecallmethod")
							local by = bj.resolveExecGlobal("checkcaller")
							if type(bu) ~= "function" then
								return
							end
							M4.ReconnectState.antiKickHooked = _T
							local lp = bj.getLocalPlayer()
							local bz = nil
							local bA = function(self, ...)
								if not S.Unloaded and bj.getFlag("AntiKick", _F) and self == lp then
									local bB = type(by) == "function" and by()
									local bC = type(bx) == "function" and _ts(bx()) or ""
									if (not bB) and _slw(bC) == "kick" then
										M4.ReconnectState.kicksBlocked = M4.ReconnectState.kicksBlocked + 1
										return nil
									end
								end
								if type(bz) == "function" then
									return bz(self, ...)
								end
								return nil
							end
							local ok, bB = _pc(bu, game, "__namecall", type(bw) == "function" and bw(bA) or bA)
							if ok and type(bB) == "function" then
								bz = bB
							end
						end
						function bq.updateServerStatusLabel()
							local bt = bj.getServiceSafe("Players")
							local ws = bj.getWorkspace()
							local bu = bt and #bt:GetPlayers() or 1
							local bw = (bt and _tn(bj.safeReadProp(bt, "MaxPlayers"))) or 30
							local bx = ws and _tn(bj.safeReadProp(ws, "DistributedGameTime")) or 0
							local by = _sf("%dh %dm %ds", _mf(bx / 3600), _mf((bx % 3600) / 60), _mf(bx % 60))
							if M4.Labels.ServerStatus and type(M4.Labels.ServerStatus.SetText) == "function" then
								_pc(
									M4.Labels.ServerStatus.SetText,
									M4.Labels.ServerStatus,
									_sf(
										"Players: %d/%d | Server Age: %s | Hops: %d",
										bu,
										bw,
										by,
										M4.ServerBrowser.hopCount
									)
								)
							end
						end
					end
					do
						function br.pushLog(bt, bu)
							local bw = _sf("[%s] %s: %s", bj.formatDuration(bj.now() - M4.StartClock), _ts(bt), _ts(bu))
							_tin(M4.Watchdog.logs, 1, bw)
							while #M4.Watchdog.logs > 50 do
								_trm(M4.Watchdog.logs)
							end
						end
						function br.updateStatusLabel()
							if M4.Labels.WatchdogStatus and type(M4.Labels.WatchdogStatus.SetText) == "function" then
								local bt = _sf(
									"Errors: %d | Kicks Blocked: %d | Chat: %d | Joins/Leaves: %d",
									M4.Watchdog.errorCount,
									M4.ReconnectState.kicksBlocked,
									M4.Watchdog.chatCount,
									M4.Watchdog.joinLeaveCount
								)
								_pc(M4.Labels.WatchdogStatus.SetText, M4.Labels.WatchdogStatus, bt)
							end
						end
						function br.scanPlayerForStaff(bt)
							local lp = bj.getLocalPlayer()
							if not bt or bt == lp then
								return
							end
							local bu = bj.safeReadProp(bt, "UserId") or bj.safeReadProp(bt, "Name")
							if M4.StaffAlerted[bu] then
								return
							end
							local bw = _tn(game and game.CreatorId) or 0
							if bw <= 0 or type(bt.GetRankInGroup) ~= "function" then
								return
							end
							local ok, bx = _pc(bt.GetRankInGroup, bt, bw)
							local by = ok and _tn(bx) or 0
							local bz = _tn(bj.getFlag("StaffRankMin", 1)) or 1
							if by >= bz then
								M4.StaffAlerted[bu] = _T
								local bA = _ts(bj.safeReadProp(bt, "DisplayName") or "Staff")
								local bB = _ts(bj.safeReadProp(bt, "Name") or "Unknown")
								local bC = _sf("STAFF DETECTED: %s (@%s) Rank %d", bA, bB, by)
								br.pushLog("Staff", bC)
								bj.notify("Staff Alert", bC, 8, "Warning")
								if bj.getFlag("WebhookOnStaff", _T) then
									bs.sendEvent("Staff Detected", bC, 15158332, "staff")
								end
								if bj.getFlag("StaffAutoHop", _F) then
									_tks(function()
										bq.hopSmart("Staff joined: " .. bB)
									end)
								elseif bj.getFlag("StaffAutoLeave", _F) then
									local bD = bj.getServiceSafe("TeleportService")
									if bD and lp then
										_pc(bD.Teleport, bD, game.PlaceId, lp)
									end
								end
							end
						end
						function br.scanAllStaff()
							if
								not (
									bj.getFlag("StaffAlert", _F)
									or bj.getFlag("StaffAutoHop", _F)
									or bj.getFlag("StaffAutoLeave", _F)
								)
							then
								return
							end
							local bt = bj.getServiceSafe("Players")
							if not bt then
								return
							end
							for _, bu in _ip(bt:GetPlayers()) do
								br.scanPlayerForStaff(bu)
							end
						end
						function br.stepNearbyPlayers()
							if not bj.getFlag("NotifyNearPlayers", _F) then
								return
							end
							local bt = bj.getRoot(nil)
							local bu = bt and bj.safeReadProp(bt, "Position")
							if _tf(bu) ~= "Vector3" then
								return
							end
							local bw = bj.getServiceSafe("Players")
							local lp = bj.getLocalPlayer()
							if not bw then
								return
							end
							local bx = _tn(bj.getFlag("NearPlayerDist", 200)) or 200
							local by = bj.now()
							for _, bz in _ip(bw:GetPlayers()) do
								if bz ~= lp then
									local r = bj.getRoot(bz)
									local rp = r and bj.safeReadProp(r, "Position")
									if _tf(rp) == "Vector3" then
										local d = (rp - bu).Magnitude
										if d <= bx then
											local bA = M4.NearAlerted[bz] or 0
											if by - bA >= 20 then
												M4.NearAlerted[bz] = by
												local bB = _ts(
													bj.safeReadProp(bz, "DisplayName")
														or bj.safeReadProp(bz, "Name")
														or "Player"
												)
												bj.notify(
													"Nearby Player",
													_sf("%s is nearby [%.0fm]", bB, d),
													4,
													"Warning"
												)
												br.pushLog("Nearby", _sf("%s (%.0fm)", bB, d))
											end
										end
									end
								end
							end
						end
						function br.scanWorldEvents()
							if
								not (
									bj.getFlag("EventAlertEnabled", _F)
									or bj.getFlag("WebhookOnEvent", _T)
									or bj.getFlag("WebhookOnBoss", _T)
								)
							then
								return
							end
							local ws = bj.getWorkspace()
							if not ws then
								return
							end
							local bt = bj.safeFindFirstChild(ws, "World", _F)
							local bu = bt and bj.safeFindFirstChild(bt, "Nen", _F)
							local bw = bu and bj.safeFindFirstChild(bu, "current_wizard", _F)
							if bw and not M4.EventAlerted["wizard_" .. _ts(bw)] then
								M4.EventAlerted["wizard_" .. _ts(bw)] = _T
								local bx = "Nen Master spawned at the wizard spot"
								br.pushLog("Event", bx)
								if bj.getFlag("EventAlertEnabled", _F) then
									bj.notify("World Event", bx, 6, "Info")
								end
								if bj.getFlag("WebhookOnEvent", _T) then
									bs.sendEvent("World Event", bx, 10181046, "event")
								end
							end
							local bx = bj.safeGetAttribute(ws, "FrostFangSpawnPosition")
							if bx ~= nil and not M4.EventAlerted["FrostFangSpawn"] then
								M4.EventAlerted["FrostFangSpawn"] = _T
								local by = "Frost Fang Raid active"
								br.pushLog("Boss", by)
								if bj.getFlag("EventAlertEnabled", _F) then
									bj.notify("World Boss", by, 6, "Info")
								end
								if bj.getFlag("WebhookOnBoss", _T) then
									bs.sendEvent("World Boss", by, 15105570, "boss")
								end
							end
						end
						function br.stepAntiFlingGuard()
							local bt = bj.getRoot(nil)
							if not bt then
								return
							end
							if bj.getFlag("AntiFling", _F) then
								local bu = bj.safeReadProp(bt, "AssemblyAngularVelocity")
								if _tf(bu) == "Vector3" and bu.Magnitude > 50 then
									bj.safeWriteProp(bt, "AssemblyAngularVelocity", _V3.zero)
								end
							end
						end
						function br.stepSpinCharacter(dt)
							if not bj.getFlag("SpinChar", _F) then
								return
							end
							local bt = bj.getRoot(nil)
							if not bt then
								return
							end
							local cf = bj.safeReadProp(bt, "CFrame")
							if _tf(cf) ~= "CFrame" then
								return
							end
							local bu = _mc(_tn(dt) or 0.016, 0.001, 0.1)
							local bw = _tn(bj.getFlag("SpinSpeed", 30)) or 30
							M4.SpinAngle = (M4.SpinAngle + bw * bu * 0.25) % (math.pi * 2)
							bj.safeWriteProp(bt, "CFrame", _cf(cf.Position) * _ca(0, M4.SpinAngle, 0))
						end
						function br.stepIdleKeepAlive()
							if not bj.getFlag("IdleKeepAlive", _F) then
								return
							end
							local bt = _mx(30, _tn(bj.getFlag("IdleInterval", 240)) or 240)
							local bu = bj.now()
							if bu - M4.IdleState.lastPulse >= bt then
								M4.IdleState.lastPulse = bu
								local bw = bj.getServiceSafe("VirtualUser")
								if bw then
									_pc(function()
										bw:CaptureController()
										bw:ClickButton2(_v2(0, 0))
									end)
								end
							end
						end
						function br.stepTeleportWatchdog()
							if not bj.getFlag("TeleportWatchdog", _T) or not M4.TeleportWatch.active then
								return
							end
							if bj.now() - M4.TeleportWatch.startedAt >= 18 then
								M4.TeleportWatch.active = _F
								M4.ServerBrowser.isHopping = _F
								br.pushLog("Teleport", "Teleport attempt timed out (18s)")
								bj.notify("Teleport Watchdog", "Teleport timed out — reset state", 3, "Warning")
							end
						end
						function br.stepMemoryWatchdog()
							if not bj.getFlag("MemWatchdog", _F) then
								return
							end
							local bt = bj.now()
							if bt - M4.Watchdog.lastMemWarn < 45 then
								return
							end
							local mb = bj.getLocalMemoryMb()
							local bu = _tn(bj.getFlag("MemWarnMb", 2200)) or 2200
							if mb >= bu and mb > 0 then
								M4.Watchdog.lastMemWarn = bt
								local bw = _sf("High memory usage: %d MB (limit %d MB)", mb, bu)
								br.pushLog("Memory", bw)
								bj.notify("Memory Watchdog", bw, 5, "Warning")
							end
						end
						function br.bindPlayerChat(bt)
							if not bt then
								return
							end
							local bu = bj.safeReadProp(bt, "Chatted")
							if bu == nil then
								return
							end
							if M4.ChattedConns[bt] then
								return
							end
							local bw = bj.safeConnect(bu, function(bx)
								if S.Unloaded or not bj.getFlag("ChatLogger", _F) then
									return
								end
								M4.Watchdog.chatCount = M4.Watchdog.chatCount + 1
								local by = _ts(bj.safeReadProp(bt, "Name") or "Player")
								br.pushLog("Chat", by .. ": " .. _ts(bx or ""))
							end)
							if bw then
								M4.ChattedConns[bt] = bw
							end
						end
						function br.bindRuntimeLoggers()
							local bt = bj.getServiceSafe("LogService")
							if bt and bt.MessageOut then
								bj.safeConnect("LogMessageOut", bt.MessageOut, function(bu, bw)
									if S.Unloaded or not bj.getFlag("ErrorWatchdog", _T) then
										return
									end
									if bw == Enum.MessageType.MessageError then
										M4.Watchdog.errorCount = M4.Watchdog.errorCount + 1
										M4.Watchdog.lastError = _ts(bu or "Error"):sub(1, 120)
										br.pushLog("Error", M4.Watchdog.lastError)
									end
								end)
							end
							local bu = bj.getServiceSafe("Players")
							if bu then
								for _, bw in _ip(bu:GetPlayers()) do
									br.bindPlayerChat(bw)
								end
							end
						end
						function bs.loadConfig()
							local bt = bj.vfsRead(M4.Webhook.configFile)
							if not bt then
								return
							end
							local bu = bj.jsonDecode(bt)
							if type(bu) ~= "table" then
								return
							end
							if type(bu.url) == "string" and #bu.url > 0 then
								bj.setControlValueGuarded("WebhookUrl", bu.url)
							end
							if type(bu.enabled) == "boolean" then
								bj.setControlValueGuarded("WebhookEnabled", bu.enabled)
							end
							if type(bu.ping) == "boolean" then
								bj.setControlValueGuarded("WebhookPing", bu.ping)
							end
							if type(bu.hideName) == "boolean" then
								bj.setControlValueGuarded("WebhookHideName", bu.hideName)
							end
						end
						function bs.saveConfig()
							bj.vfsWrite(
								M4.Webhook.configFile,
								bj.jsonEncode({
									url = _ts(bj.getFlag("WebhookUrl", "")),
									enabled = bj.getFlag("WebhookEnabled", _F),
									ping = bj.getFlag("WebhookPing", _F),
									hideName = bj.getFlag("WebhookHideName", _F),
								})
							)
						end
						function bs.canSendNow(bt)
							if bt < M4.Webhook.readyAt then
								return _F
							end
							local bu = M4.Webhook.used
							for i = #bu, 1, -1 do
								if bt - bu[i] >= 62 then
									_trm(bu, i)
								end
							end
							return #bu < M4.Webhook.perMinute
						end
						function bs.postPayload(bt)
							local bu = bj.trim(_ts(bj.getFlag("WebhookUrl", "")))
							if not bu:match("^https?://") then
								return _F, "Invalid webhook URL"
							end
							local bw = bj.resolveRequest()
							if type(bw) ~= "function" then
								return _F, "HTTP request API unavailable"
							end
							local bx = bj.jsonEncode(bt)
							local ok, by = _pc(
								bw,
								{ Url = bu, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bx }
							)
							if not ok then
								return _F, "Request error"
							end
							local bz = type(by) == "table" and _tn(by.StatusCode) or 200
							if bz == 429 then
								M4.Webhook.readyAt = bj.now() + 15
								return _F, "Rate limited"
							end
							if bz >= 200 and bz < 300 then
								M4.Webhook.sentCount = M4.Webhook.sentCount + 1
								M4.Webhook.lastSentAt = bj.now()
								_tin(M4.Webhook.used, bj.now())
								return _T, "Sent"
							end
							return _F, "HTTP " .. _ts(bz)
						end
						function bs.sendEvent(bt, bu, bw, bx)
							if bx ~= "test" and not bj.getFlag("WebhookEnabled", _F) then
								return _F, "Webhooks disabled"
							end
							local by = bj.now()
							local bz = _ts(bx or bt)
							if bx ~= "test" and (by - (M4.Webhook.cooldowns[bz] or 0) < 8) then
								return _F, "Cooldown active"
							end
							local bA = bj.trim(_ts(bj.getFlag("WebhookUrl", "")))
							if not bA:match("^https?://") then
								return _F, "Set a valid webhook URL first"
							end
							M4.Webhook.cooldowns[bz] = by
							local lp = bj.getLocalPlayer()
							local bB = bj.getFlag("WebhookHideName", _F) and "Hidden"
								or _ts((lp and bj.safeReadProp(lp, "Name")) or "Player")
							local bC = {
								content = bj.getFlag("WebhookPing", _F) and "@everyone" or nil,
								embeds = {
									{
										title = _ts(bt or "Beyond Nen Alert"),
										description = _ts(bu or ""),
										color = _tn(bw) or 3447003,
										fields = {
											{ name = "Player", value = bB, inline = _T },
											{ name = "PlaceId", value = _ts(game and game.PlaceId or 0), inline = _T },
										},
										footer = { text = "Katalyst — Beyond Nen" },
									},
								},
							}
							_tin(M4.Webhook.queue, bC)
							if #M4.Webhook.queue > 20 then
								_trm(M4.Webhook.queue, 1)
							end
							if bx == "test" then
								return bs.postPayload(_trm(M4.Webhook.queue, #M4.Webhook.queue))
							end
							return _T, "Queued"
						end
						function bs.stepQueue()
							if #M4.Webhook.queue == 0 or M4.Webhook.dispatching then
								return
							end
							local bt = bj.now()
							if (bt - M4.Webhook.lastSentAt) < 4 or not bs.canSendNow(bt) then
								return
							end
							M4.Webhook.dispatching = _T
							local bu = _trm(M4.Webhook.queue, 1)
							_tks(function()
								if bu then
									bs.postPayload(bu)
								end
								M4.Webhook.dispatching = _F
							end)
						end
					end
					do
						local bt = bj.getServiceSafe("Players")
						local bu = bj.getServiceSafe("UserInputService")
						local lp = bj.getLocalPlayer()
						if a_ and type(a_.AddGroupbox) == "function" then
							local bw = a_:AddGroupbox("ESP Styling & Overlays", "sliders")
							bj.addInputIfMissing(bw, "ESPWhitelist", {
								Text = "ESP Whitelist",
								Default = "",
								Placeholder = "name1, name2",
								Description = "Comma separated usernames to leave off",
								Callback = function(v)
									bc.ESPWhitelist = _ts(v or "")
									bk.refreshWhitelist()
								end,
							})
							bj.addToggleIfMissing(bw, "ESPShowName", {
								Text = "Show Player Name",
								Default = _T,
								Callback = function(v)
									bc.ESPShowName = v
								end,
							})
							bj.addToggleIfMissing(bw, "ESPShowDist", {
								Text = "Show Distance",
								Default = _T,
								Callback = function(v)
									bc.ESPShowDist = v
								end,
							})
							bj.addToggleIfMissing(bw, "ESPShowHP", {
								Text = "Show Health",
								Default = _T,
								Callback = function(v)
									bc.ESPShowHP = v
								end,
							})
							bj.addToggleIfMissing(bw, "ESPShowNen", {
								Text = "Show Nen Bar",
								Default = _F,
								Callback = function(v)
									bc.ESPShowNen = v
								end,
							})
							bj.addToggleIfMissing(bw, "ESPShowFriends", {
								Text = "Highlight Friends",
								Default = _T,
								Callback = function(v)
									bc.ESPShowFriends = v
								end,
							})
							bj.addToggleIfMissing(bw, "PlayerESPBoxes", {
								Text = "Player 2D Boxes",
								Default = _F,
								Callback = function(v)
									bc.PlayerESPBoxes = v
								end,
							})
							bj.addToggleIfMissing(bw, "PlayerESPGlow", {
								Text = "Player Box Glow",
								Default = _F,
								Callback = function(v)
									bc.PlayerESPGlow = v
								end,
							})
							bj.addToggleIfMissing(bw, "PlayerESPTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(v)
									bc.PlayerESPTracers = v
								end,
							})
							bj.addToggleIfMissing(bw, "PlayerESPStreamProof", {
								Text = "Stream-Proof ESP (Drawing)",
								Default = _F,
								Callback = function(v)
									bc.PlayerESPStreamProof = v
								end,
							})
							bj.addToggleIfMissing(bw, "ESPTeamColor", {
								Text = "Use Team Color",
								Default = _F,
								Callback = function(v)
									bc.ESPTeamColor = v
								end,
							})
							bj.addColorPickerIfMissing(bw, "ESPFriendColor", {
								Text = "Friend ESP Color",
								Default = _cr(95, 240, 145),
								Callback = function(c)
									bc.ESPFriendColor = c
								end,
							})
							bj.addSliderIfMissing(bw, "ESPTextSize", {
								Text = "ESP Text Size",
								Min = 10,
								Max = 22,
								Default = 13,
								Decimals = 0,
								Callback = function(v)
									bc.ESPTextSize = _tn(v) or 13
								end,
							})
							bj.addDropdownIfMissing(bw, "ESPFont", {
								Text = "ESP Font",
								Values = { "RobotoMono", "Code", "SourceSansBold", "GothamMedium", "Arcade" },
								Default = "RobotoMono",
								Callback = function(v)
									bc.ESPFont = v or "RobotoMono"
								end,
							})
							bj.addToggleIfMissing(bw, "HudESPScale", {
								Text = "Scale HUD ESP With Distance",
								Default = _T,
								Callback = function(v)
									bc.HudESPScale = v
								end,
							})
							bj.addSliderIfMissing(bw, "HudESPSize", {
								Text = "HUD ESP Scale",
								Min = 0.5,
								Max = 2.5,
								Default = 1.0,
								Decimals = 2,
								Callback = function(v)
									bc.HudESPSize = _tn(v) or 1.0
								end,
							})
							bw:AddDivider()
							bj.addToggleIfMissing(bw, "MobESPBoxes", {
								Text = "Mob 2D Boxes",
								Default = _F,
								Callback = function(v)
									bc.MobESPBoxes = v
								end,
							})
							bj.addToggleIfMissing(bw, "MobESPGlow", {
								Text = "Mob Box Glow",
								Description = "Add a glow around the boxes",
								Default = _T,
								Callback = function(v)
									bc.MobESPGlow = v
								end,
							})
							bj.addToggleIfMissing(bw, "MobESPFilled", {
								Text = "Mob Filled Boxes",
								Default = _F,
								Callback = function(v)
									bc.MobESPFilled = v
								end,
							})
							bj.addToggleIfMissing(bw, "MobESPHealth", {
								Text = "Mob Health Bar",
								Default = _T,
								Callback = function(v)
									bc.MobESPHealth = v
								end,
							})
							bj.addToggleIfMissing(bw, "MobESPName", {
								Text = "Mob Name Label",
								Default = _T,
								Callback = function(v)
									bc.MobESPName = v
								end,
							})
							bj.addToggleIfMissing(bw, "MobESPDrops", {
								Text = "Show Mob Drops",
								Default = _T,
								Callback = function(v)
									bc.MobESPDrops = v
								end,
							})
							local bx = a_:AddGroupbox("Beyond Nen World ESP", "map-pin")
							bj.addToggleIfMissing(bx, "BossESP", {
								Text = "World Boss & Raid ESP",
								Default = _F,
								Callback = function(v)
									bc.BossESP = v
									bl.scanAll()
								end,
							})
							bj.addColorPickerIfMissing(bx, "BossESPColor", {
								Text = "Boss ESP Color",
								Default = _cr(255, 80, 115),
								Callback = function(c)
									bc.BossESPColor = c
									bl.scanAll()
								end,
							})
							bj.addToggleIfMissing(bx, "QuestBoardESP", {
								Text = "Quest Board ESP",
								Default = _F,
								Callback = function(v)
									bc.QuestBoardESP = v
									bl.scanAll()
								end,
							})
							bj.addColorPickerIfMissing(bx, "QuestBoardESPColor", {
								Text = "Quest Board Color",
								Default = _cr(115, 225, 145),
								Callback = function(c)
									bc.QuestBoardESPColor = c
									bl.scanAll()
								end,
							})
							bj.addToggleIfMissing(bx, "MerchantESP", {
								Text = "Black Merchant & Nen Master ESP",
								Default = _F,
								Callback = function(v)
									bc.MerchantESP = v
									bl.scanAll()
								end,
							})
							bj.addColorPickerIfMissing(bx, "MerchantESPColor", {
								Text = "Merchant ESP Color",
								Default = _cr(245, 195, 75),
								Callback = function(c)
									bc.MerchantESPColor = c
									bl.scanAll()
								end,
							})
							bj.addToggleIfMissing(bx, "MeditationMatESP", {
								Text = "Meditation Mat ESP",
								Default = _F,
								Callback = function(v)
									bc.MeditationMatESP = v
									bl.scanAll()
								end,
							})
							bj.addColorPickerIfMissing(bx, "MeditationMatESPColor", {
								Text = "Meditation Mat Color",
								Default = _cr(140, 200, 255),
								Callback = function(c)
									bc.MeditationMatESPColor = c
									bl.scanAll()
								end,
							})
							bj.addSliderIfMissing(bx, "WorldEspDistance", {
								Text = "World ESP Distance",
								Min = 200,
								Max = 15000,
								Default = 5000,
								Decimals = 0,
								Suffix = " m",
								Callback = function(v)
									bc.WorldEspDistance = _tn(v) or 5000
								end,
							})
							bj.addInputIfMissing(bx, "WorldEspFilter", {
								Text = "World ESP Filter",
								Default = "",
								Placeholder = "boss, chest, wizard",
								Description = "Leave empty for all",
								Callback = function(v)
									bc.WorldEspFilter = _ts(v or "")
									bl.scanAll()
								end,
							})
							bj.addToggleIfMissing(bx, "EventAlertEnabled", {
								Text = "World Event Spawn Alerts",
								Default = _F,
								Callback = function(v)
									bc.EventAlertEnabled = v
								end,
							})
							local by = a_:AddGroupbox("Lighting & Camera", "camera")
							bj.addToggleIfMissing(by, "ForceDay", {
								Text = "Force Day",
								Default = _F,
								Callback = function(v)
									if v then
										bj.setControlValueGuarded("ForceNight", _F)
										bj.setControlValueGuarded("CustomTime", _F)
										bo.applyLightingSettings()
									else
										bo.restoreLightingIfIdle()
									end
								end,
							})
							bj.addToggleIfMissing(by, "ForceNight", {
								Text = "Force Night",
								Default = _F,
								Callback = function(v)
									if v then
										bj.setControlValueGuarded("ForceDay", _F)
										bj.setControlValueGuarded("CustomTime", _F)
										bo.applyLightingSettings()
									else
										bo.restoreLightingIfIdle()
									end
								end,
							})
							bj.addToggleIfMissing(by, "CustomTime", {
								Text = "Custom Clock Time",
								Default = _F,
								Callback = function(v)
									if v then
										bj.setControlValueGuarded("ForceDay", _F)
										bj.setControlValueGuarded("ForceNight", _F)
										bo.applyLightingSettings()
									else
										bo.restoreLightingIfIdle()
									end
								end,
							})
							bj.addSliderIfMissing(by, "CustomClockHour", {
								Text = "Clock Hour",
								Min = 0,
								Max = 24,
								Default = 14,
								Decimals = 1,
								Callback = function(v)
									bc.CustomClockHour = _tn(v) or 14
									bo.applyLightingSettings()
								end,
							})
							bj.addToggleIfMissing(by, "AmbientTint", {
								Text = "Ambient Map Tint",
								Description = "Tint the entire map with a custom color",
								Default = _F,
								Callback = function(v)
									if v then
										bo.applyLightingSettings()
									else
										bo.restoreLightingIfIdle()
									end
								end,
							})
							bj.addColorPickerIfMissing(by, "AmbientTintColor", {
								Text = "Ambient Tint Color",
								Default = _cr(255, 240, 225),
								Callback = function(c)
									bc.AmbientTintColor = c
									if bj.getFlag("AmbientTint", _F) then
										bo.applyLightingSettings()
									end
								end,
							})
							bj.addToggleIfMissing(by, "RemoveAtmosphere", {
								Text = "Remove Atmosphere",
								Default = _F,
								Callback = function(v)
									bo.applyRemoveAtmosphere(v)
								end,
							})
							bj.addToggleIfMissing(by, "RemovePostEffects", {
								Text = "Remove Bloom / Blur / CC",
								Default = _F,
								Callback = function(v)
									bo.applyRemovePostEffects(v)
								end,
							})
							bj.addToggleIfMissing(by, "FOVChanger", {
								Text = "Custom FOV",
								Description = "Change how wide your view is",
								Default = _F,
								Callback = function(v)
									bo.applyFOV(v)
								end,
							})
							bj.addSliderIfMissing(by, "FOVValue", {
								Text = "Camera FOV",
								Min = 50,
								Max = 120,
								Default = 75,
								Decimals = 0,
								Callback = function(v)
									bc.FOVValue = _tn(v) or 75
									if bj.getFlag("FOVChanger", _F) then
										bo.applyFOV(_T)
									end
								end,
							})
							bj.addToggleIfMissing(by, "InfZoom", {
								Text = "Infinite Zoom",
								Default = _F,
								Callback = function(v)
									bo.applyInfZoom(v)
								end,
							})
							bj.addToggleIfMissing(by, "FreeCam", {
								Text = "Freecam (WASD + RMB)",
								Default = _F,
								Callback = function(v)
									bo.setFreecamEnabled(v)
								end,
							})
							bj.addSliderIfMissing(by, "FreeCamSpeed", {
								Text = "Freecam Speed",
								Min = 15,
								Max = 260,
								Default = 80,
								Decimals = 0,
								Callback = function(v)
									bc.FreeCamSpeed = _tn(v) or 80
								end,
							})
							bj.addDropdownIfMissing(by, "SpectatePlayer", {
								Text = "Spectate Player",
								Values = bo.getPlayerDropdownValues(),
								Default = "None",
								Callback = function(v)
									bc.SpectatePlayer = _ts(v or "None")
									if bj.getFlag("SpectateEnabled", _F) then
										bo.applySpectate(_T, bc.SpectatePlayer)
									end
								end,
							})
							bj.addToggleIfMissing(by, "SpectateEnabled", {
								Text = "Spectate / Stop",
								Default = _F,
								Callback = function(v)
									bo.applySpectate(v, bc.SpectatePlayer)
								end,
							})
							by:AddButton({
								Text = "Refresh Spectate List",
								Callback = function()
									local bz = bj.getControlObject("SpectatePlayer")
									local bA = bo.getPlayerDropdownValues()
									if bz and type(bz.SetValues) == "function" then
										_pc(bz.SetValues, bz, bA)
									end
									bj.notify("Spectate", _sf("%d player(s) available", #bA), 2.5, "Info")
								end,
							})
							local bz = a_:AddGroupbox("Performance & Appearance", "gauge")
							M4.Labels.PerfReadout = bz:AddLabel("FPS: 60 | Mem: 0 MB | Uptime: 0s")
							bj.addToggleIfMissing(bz, "PerfHUD", {
								Text = "Corner FPS / Mem HUD",
								Default = _F,
								Callback = function(v)
									bc.PerfHUD = v
									bo.updatePerfReadouts()
								end,
							})
							bj.addToggleIfMissing(bz, "BlackScreenAFK", {
								Text = "Black Screen AFK Overlay",
								Default = _F,
								Callback = function(v)
									bo.applyBlackScreenAfk(v)
								end,
							})
							bj.addToggleIfMissing(bz, "Disable3DRender", {
								Text = "Disable 3D Rendering",
								Default = _F,
								Callback = function(v)
									bo.applyDisable3DRendering(v)
								end,
							})
							bj.addToggleIfMissing(bz, "PotatoGraphics", {
								Text = "Potato Graphics (FPS Boost)",
								Default = _F,
								Callback = function(v)
									bo.applyPotatoGraphics(v)
								end,
							})
							bj.addToggleIfMissing(bz, "StripEffects", {
								Text = "Strip Particles & Effects",
								Default = _F,
								Callback = function(v)
									local bA = bo.applyStripEffects(v)
									if v then
										bj.notify("Optimizer", "Disabled " .. _ts(bA) .. " effects", 2.5, "Info")
									end
								end,
							})
							bj.addToggleIfMissing(bz, "HideOtherPlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									bc.HideOtherPlayers = v
									bo.stepHidePlayers()
								end,
							})
							bj.addToggleIfMissing(bz, "LocalInvisible", {
								Text = "Invisible (Client)",
								Description = "Make yourself invisible on your screen",
								Default = _F,
								Callback = function(v)
									bc.LocalInvisible = v
									bo.stepLocalAppearance()
								end,
							})
							bj.addToggleIfMissing(bz, "GrayCharacter", {
								Text = "Gray Character",
								Default = _F,
								Callback = function(v)
									bc.GrayCharacter = v
									bo.stepLocalAppearance()
								end,
							})
							bj.addToggleIfMissing(bz, "HideAllNames", {
								Text = "Hide All Names",
								Default = _F,
								Callback = function(v)
									bc.HideAllNames = v
									bo.stepStreamerMode()
								end,
							})
							bj.addToggleIfMissing(bz, "StreamerMode", {
								Text = "Streamer Mode (Mask Self)",
								Default = _F,
								Callback = function(v)
									bc.StreamerMode = v
									bo.stepStreamerMode()
								end,
							})
							bj.addToggleIfMissing(bz, "SpinChar", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									bc.SpinChar = v
								end,
							})
							bj.addSliderIfMissing(bz, "SpinSpeed", {
								Text = "Spin Speed",
								Min = 5,
								Max = 120,
								Default = 30,
								Decimals = 0,
								Callback = function(v)
									bc.SpinSpeed = _tn(v) or 30
								end,
							})
							bj.addToggleIfMissing(bz, "FpsCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(v)
									bc.FpsCapEnabled = v
									bo.applyFpsCap()
								end,
							})
							bj.addSliderIfMissing(bz, "FpsCap", {
								Text = "FPS Cap",
								Min = 15,
								Max = 240,
								Default = 60,
								Decimals = 0,
								Callback = function(v)
									bc.FpsCap = _tn(v) or 60
									bo.applyFpsCap()
								end,
							})
							bj.addToggleIfMissing(bz, "BgFpsCapEnabled", {
								Text = "Unfocused FPS Cap",
								Default = _F,
								Callback = function(v)
									bc.BgFpsCapEnabled = v
									bo.applyFpsCap()
								end,
							})
							bj.addSliderIfMissing(bz, "BgFpsCap", {
								Text = "Background FPS Cap",
								Min = 5,
								Max = 60,
								Default = 15,
								Decimals = 0,
								Callback = function(v)
									bc.BgFpsCap = _tn(v) or 15
									bo.applyFpsCap()
								end,
							})
						end
						if ba and type(ba.AddGroupbox) == "function" then
							local bw = ba:AddGroupbox("Server Browser & Smart Hop", "globe")
							M4.Labels.ServerStatus = bw:AddLabel("Players: 1/30 | Server Age: 0h 0m 0s | Hops: 0")
							bj.addDropdownIfMissing(bw, "HopTo", {
								Text = "Hop To",
								Description = "Which server a hop picks",
								Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
								Default = "Random",
								Callback = function(v)
									bc.HopTo = v or "Random"
								end,
							})
							bj.addSliderIfMissing(bw, "HopMinPlayers", {
								Text = "Min Players",
								Min = 0,
								Max = 29,
								Default = 0,
								Decimals = 0,
								Callback = function(v)
									bc.HopMinPlayers = _tn(v) or 0
								end,
							})
							bj.addSliderIfMissing(bw, "HopMaxPlayers", {
								Text = "Max Players",
								Min = 1,
								Max = 30,
								Default = 30,
								Decimals = 0,
								Callback = function(v)
									bc.HopMaxPlayers = _tn(v) or 30
								end,
							})
							bj.addDropdownIfMissing(bw, "ServerPick", {
								Text = "Public Servers",
								Values = { "Press Refresh" },
								Default = "Press Refresh",
								Callback = function(v)
									M4.ServerBrowser.selectedLabel = _ts(v or "")
								end,
							})
							bw:AddButton({
								Text = "Refresh Public Servers",
								Callback = function()
									_tks(function()
										local bx = bq.getPublicDropdownValues(bc.HopTo)
										local by = bj.getControlObject("ServerPick")
										if by and type(by.SetValues) == "function" then
											_pc(by.SetValues, by, bx)
										end
										bj.notify(
											"Server Browser",
											_sf("%d matching server(s) found", #M4.ServerBrowser.entries),
											3,
											"Info"
										)
									end)
								end,
							})
							bw:AddButton({
								Text = "Join Selected Server",
								Callback = function()
									local bx = M4.ServerBrowser.labelMap[M4.ServerBrowser.selectedLabel]
									if not bx then
										bj.notify("Server Browser", "Pick a server first", 2.5, "Warning")
										return
									end
									bq.joinByJobOrLink(bx)
								end,
							})
							bw:AddButton({
								Text = "Smart Server Hop",
								Callback = function()
									_tks(function()
										bq.hopSmart("Manual smart hop")
									end)
								end,
							})
							bj.addDropdownIfMissing(bw, "RecentServerPick", {
								Text = "Recent Servers",
								Values = bq.getRecentDropdownValues(),
								Default = "No recent servers",
								Callback = function(v)
									M4.ServerBrowser.selectedRecentLabel = _ts(v or "")
								end,
							})
							bw:AddButton({
								Text = "Join Recent Server",
								Callback = function()
									local bx = M4.ServerBrowser.recentMap[M4.ServerBrowser.selectedRecentLabel]
									if not bx or not bx.id then
										bj.notify("Recent Servers", "Pick a recent server first", 2.5, "Warning")
										return
									end
									bq.joinByJobOrLink(
										_sf("placeId=%s&gameInstanceId=%s", _ts(bx.placeId or game.PlaceId), _ts(bx.id))
									)
								end,
							})
							bj.addInputIfMissing(bw, "JoinJobId", {
								Text = "Job ID / Server Link",
								Default = "",
								Placeholder = "Paste Job ID or roblox.com/games/start link",
								Callback = function(v)
									bc.JoinJobId = _ts(v or "")
								end,
							})
							bw:AddButton({
								Text = "Join Job ID / Link",
								Callback = function()
									bq.joinByJobOrLink(bj.getFlag("JoinJobId", ""))
								end,
							})
							bw:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Rejoins and puts you back here",
								Callback = function()
									bq.rejoinSameSpot()
								end,
							})
							bw:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									bj.copyToClipboard(_ts(game and game.JobId or ""), "Job ID")
								end,
							})
							bw:AddButton({
								Text = "Copy Server Link",
								Description = "A link straight into this server",
								Callback = function()
									local bx = _sf(
										"https://www.roblox.com/games/start?placeId=%s&gameInstanceId=%s",
										_ts(game and game.PlaceId or 0),
										_ts(game and game.JobId or "")
									)
									bj.copyToClipboard(bx, "Server Link")
								end,
							})
							bw:AddButton({
								Text = "Copy Coordinates",
								Callback = function()
									local bx = bj.getRoot(nil)
									if not bx then
										bj.notify("Coordinates", "No character root available", 2.5, "Warning")
										return
									end
									local p = bj.safeReadProp(bx, "Position")
									if _tf(p) == "Vector3" then
										bj.copyToClipboard(_sf("%.1f, %.1f, %.1f", p.X, p.Y, p.Z), "Coordinates")
									end
								end,
							})
							local bx = ba:AddGroupbox("Recovery, Anti-Kick & Hop Timer", "clock")
							bj.addToggleIfMissing(bx, "HopTimer", {
								Text = "Auto Server Hop Timer",
								Default = _F,
								Callback = function(v)
									bq.setHopTimerEnabled(v, bc.HopTimerMinutes)
								end,
							})
							bj.addSliderIfMissing(bx, "HopTimerMinutes", {
								Text = "Hop Interval (Min)",
								Min = 1,
								Max = 180,
								Default = 30,
								Decimals = 0,
								Callback = function(v)
									bc.HopTimerMinutes = _tn(v) or 30
									if M4.HopTimer.active then
										bq.setHopTimerEnabled(_T, bc.HopTimerMinutes)
									end
								end,
							})
							M4.Labels.HopTimer = bx:AddLabel("Hop Timer: Off")
							bj.addToggleIfMissing(bx, "AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks kicks the game does on your side",
								Default = _F,
								Callback = function(v)
									bc.AntiKick = v
									if v then
										bq.enableAntiKick(_T)
									end
								end,
							})
							bj.addToggleIfMissing(bx, "AutoReconnect", {
								Text = "Auto Reconnect on Error",
								Default = _F,
								Callback = function(v)
									bc.AutoReconnect = v
								end,
							})
							bj.addToggleIfMissing(bx, "ShutdownHop", {
								Text = "Hop on Server Shutdown",
								Default = _F,
								Callback = function(v)
									bc.ShutdownHop = v
								end,
							})
							bj.addToggleIfMissing(bx, "RejoinRestoreSpot", {
								Text = "Restore Spot After Rejoin",
								Default = _T,
								Callback = function(v)
									bc.RejoinRestoreSpot = v
								end,
							})
							bj.addToggleIfMissing(bx, "TeleportWatchdog", {
								Text = "Teleport Timeout Watchdog",
								Default = _T,
								Callback = function(v)
									bc.TeleportWatchdog = v
								end,
							})
							bj.addToggleIfMissing(bx, "IdleKeepAlive", {
								Text = "Idle Pulse Keep-Alive",
								Default = _F,
								Callback = function(v)
									bc.IdleKeepAlive = v
								end,
							})
							bj.addSliderIfMissing(bx, "IdleInterval", {
								Text = "Idle Pulse Interval (s)",
								Min = 30,
								Max = 600,
								Default = 240,
								Decimals = 0,
								Callback = function(v)
									bc.IdleInterval = _tn(v) or 240
								end,
							})
							local by = ba:AddGroupbox("Watchdogs & Staff Guard", "shield-alert")
							M4.Labels.WatchdogStatus =
								by:AddLabel("Errors: 0 | Kicks Blocked: 0 | Chat: 0 | Joins/Leaves: 0")
							bj.addToggleIfMissing(by, "StaffAlert", {
								Text = "Staff Join Alert",
								Default = _F,
								Callback = function(v)
									bc.StaffAlert = v
									if v then
										br.scanAllStaff()
									end
								end,
							})
							bj.addToggleIfMissing(by, "StaffAutoHop", {
								Text = "Auto Hop on Staff Join",
								Default = _F,
								Callback = function(v)
									bc.StaffAutoHop = v
								end,
							})
							bj.addToggleIfMissing(by, "StaffAutoLeave", {
								Text = "Auto Leave on Staff Join",
								Default = _F,
								Callback = function(v)
									bc.StaffAutoLeave = v
								end,
							})
							bj.addSliderIfMissing(by, "StaffRankMin", {
								Text = "Min Group Rank for Staff",
								Min = 1,
								Max = 255,
								Default = 1,
								Decimals = 0,
								Callback = function(v)
									bc.StaffRankMin = _tn(v) or 1
								end,
							})
							bj.addToggleIfMissing(by, "NotifyNearPlayers", {
								Text = "Nearby Player Alert",
								Description = "Warns when someone's this close",
								Default = _F,
								Callback = function(v)
									bc.NotifyNearPlayers = v
								end,
							})
							bj.addSliderIfMissing(by, "NearPlayerDist", {
								Text = "Nearby Alert Distance",
								Min = 30,
								Max = 1000,
								Default = 200,
								Decimals = 0,
								Suffix = " m",
								Callback = function(v)
									bc.NearPlayerDist = _tn(v) or 200
								end,
							})
							bj.addToggleIfMissing(by, "ErrorWatchdog", {
								Text = "Runtime Error Watchdog",
								Default = _T,
								Callback = function(v)
									bc.ErrorWatchdog = v
								end,
							})
							bj.addToggleIfMissing(by, "MemWatchdog", {
								Text = "Memory Limit Watchdog",
								Default = _F,
								Callback = function(v)
									bc.MemWatchdog = v
								end,
							})
							bj.addSliderIfMissing(by, "MemWarnMb", {
								Text = "Memory Warning (MB)",
								Min = 500,
								Max = 8000,
								Default = 2200,
								Decimals = 0,
								Callback = function(v)
									bc.MemWarnMb = _tn(v) or 2200
								end,
							})
							bj.addToggleIfMissing(by, "ChatLogger", {
								Text = "Chat Logger",
								Default = _F,
								Callback = function(v)
									bc.ChatLogger = v
								end,
							})
							bj.addToggleIfMissing(by, "JoinLeaveLogger", {
								Text = "Join / Leave Logger",
								Default = _F,
								Callback = function(v)
									bc.JoinLeaveLogger = v
								end,
							})
							by:AddButton({
								Text = "Show Recent Activity Logs",
								Callback = function()
									if #M4.Watchdog.logs == 0 then
										bj.notify("Watchdogs", "No activity logged yet", 3, "Info")
									else
										local bz = {}
										for i = 1, _mn(4, #M4.Watchdog.logs) do
											_tin(bz, M4.Watchdog.logs[i])
										end
										bj.notify("Recent Logs", _tcc(bz, " | "), 5, "Info")
									end
								end,
							})
							local bz = ba:AddGroupbox("Webhooks", "bell")
							bj.addToggleIfMissing(bz, "WebhookEnabled", {
								Text = "Enable Discord Webhooks",
								Default = _F,
								Callback = function(v)
									bc.WebhookEnabled = v
									bs.saveConfig()
								end,
							})
							bj.addInputIfMissing(bz, "WebhookUrl", {
								Text = "Webhook URL",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(v)
									bc.WebhookUrl = _ts(v or "")
									bs.saveConfig()
								end,
							})
							bj.addToggleIfMissing(bz, "WebhookHideName", {
								Text = "Hide Player Name",
								Default = _F,
								Callback = function(v)
									bc.WebhookHideName = v
									bs.saveConfig()
								end,
							})
							bj.addToggleIfMissing(bz, "WebhookPing", {
								Text = "Ping @everyone",
								Description = "What pings your webhook",
								Default = _F,
								Callback = function(v)
									bc.WebhookPing = v
									bs.saveConfig()
								end,
							})
							bj.addToggleIfMissing(bz, "WebhookOnStaff", {
								Text = "Alert on Staff Join",
								Default = _T,
								Callback = function(v)
									bc.WebhookOnStaff = v
								end,
							})
							bj.addToggleIfMissing(bz, "WebhookOnBoss", {
								Text = "Alert on Boss / Raid",
								Default = _T,
								Callback = function(v)
									bc.WebhookOnBoss = v
								end,
							})
							bj.addToggleIfMissing(bz, "WebhookOnEvent", {
								Text = "Alert on World Event",
								Default = _T,
								Callback = function(v)
									bc.WebhookOnEvent = v
								end,
							})
							bj.addToggleIfMissing(bz, "WebhookOnHop", {
								Text = "Alert on Server Hop",
								Default = _F,
								Callback = function(v)
									bc.WebhookOnHop = v
								end,
							})
							bj.addToggleIfMissing(bz, "WebhookOnDeath", {
								Text = "Alert on Death",
								Default = _F,
								Callback = function(v)
									bc.WebhookOnDeath = v
								end,
							})
							bz:AddButton({
								Text = "Send Test",
								Description = "Sends a test message",
								Callback = function()
									bs.saveConfig()
									local ok, bA =
										bs.sendEvent("Webhook Test", "Beyond Nen monitor active.", 5763719, "test")
									bj.notify(
										"Webhook",
										ok and "Test message sent!" or ("Webhook skipped: " .. _ts(bA)),
										3.5,
										ok and "Success" or "Warning"
									)
								end,
							})
						end
						bj.safeCall("Mod04.LoadWebhook", bs.loadConfig)
						bj.safeCall("Mod04.LoadServerCaches", bq.loadCaches)
						bj.safeCall("Mod04.RecordServer", bq.recordCurrentServer)
						bj.safeCall("Mod04.RestoreSpot", bq.restoreSavedSpotIfPresent)
						bj.safeCall("Mod04.BindRecovery", bq.bindRecoverySignals)
						bj.safeCall("Mod04.BindLoggers", br.bindRuntimeLoggers)
						bj.safeCall("Mod04.InitServerStatus", bq.updateServerStatusLabel)
						bj.safeCall("Mod04.InitEspShim", bk.syncEspLibShim)
						if bt then
							bj.safeConnect("ExtPlayerAdded", bt.PlayerAdded, function(bw)
								if S.Unloaded then
									return
								end
								if bj.getFlag("JoinLeaveLogger", _F) then
									M4.Watchdog.joinLeaveCount = M4.Watchdog.joinLeaveCount + 1
									br.pushLog("Join", _ts(bj.safeReadProp(bw, "Name") or "Player"))
								end
								br.bindPlayerChat(bw)
								br.scanPlayerForStaff(bw)
								bq.updateServerStatusLabel()
							end)
							bj.safeConnect("ExtPlayerRemoving", bt.PlayerRemoving, function(bw)
								bk.destroyPlayerEntry(bw)
								if bw then
									local bx = bj.safeReadProp(bw, "UserId") or bj.safeReadProp(bw, "Name")
									M4.StaffAlerted[bx] = nil
									M4.NearAlerted[bw] = nil
									if M4.ChattedConns[bw] then
										_pc(function()
											M4.ChattedConns[bw]:Disconnect()
										end)
										M4.ChattedConns[bw] = nil
									end
									if bj.getFlag("JoinLeaveLogger", _F) then
										M4.Watchdog.joinLeaveCount = M4.Watchdog.joinLeaveCount + 1
										br.pushLog("Leave", _ts(bj.safeReadProp(bw, "Name") or "Player"))
									end
									if M4.Spectate.active and bj.safeReadProp(bw, "Name") == M4.Spectate.targetName then
										bo.applySpectate(_F, nil)
									end
								end
								bq.updateServerStatusLabel()
							end)
						end
						if lp then
							bj.safeConnect("ExtCharAdded", lp.CharacterAdded, function(bw)
								if S.Unloaded then
									return
								end
								local bx = bj.safeFindFirstChildOfClass(bw, "Humanoid")
								if bx then
									bj.safeConnect("ExtLocalDied", bx.Died, function()
										if not S.Unloaded and bj.getFlag("WebhookOnDeath", _F) then
											bs.sendEvent(
												"Character Died",
												"Local player died in Beyond Nen",
												15158332,
												"death"
											)
										end
									end)
								end
								task.defer(function()
									bj.safeCall("Mod04.RestoreSpotSpawn", bq.restoreSavedSpotIfPresent)
									bj.safeCall("Mod04.AppearanceSpawn", bo.stepLocalAppearance)
								end)
							end)
						end
						if bu then
							bj.safeConnect("ExtWinFocus", bu.WindowFocused, function()
								M4.Fps.focused = _T
								bo.applyFpsCap()
							end)
							bj.safeConnect("ExtWinUnfocus", bu.WindowFocusReleased, function()
								M4.Fps.focused = _F
								bo.applyFpsCap()
							end)
							bj.safeConnect("ExtWheelFreecam", bu.InputChanged, function(bw)
								if S.Unloaded or not M4.Freecam.active then
									return
								end
								if bw and bw.UserInputType == Enum.UserInputType.MouseWheel then
									local bx = _tn(bj.getFlag("FreeCamSpeed", 80)) or 80
									local by =
										_mc(_mf(bx + (_tn(bw.Position and bw.Position.Z) or 0) * 10 + 0.5), 15, 260)
									bj.setControlValueGuarded("FreeCamSpeed", by)
								end
							end)
						end
						bj.registerRenderHook("Mod04_BeyondNen_Render", function(dt)
							if S.Unloaded then
								return
							end
							local bw = bj.getCamera()
							local bx = bj.getRoot(nil)
							bo.stepFpsAndHud()
							bo.stepFreecam(dt)
							bk.step(bw, bx)
							bl.stepRender(bx)
						end)
						bj.registerStepHook("Mod04_BeyondNen_Step", function(dt)
							if S.Unloaded then
								return
							end
							local bw = bj.now()
							bo.applyLightingSettings()
							br.stepAntiFlingGuard()
							br.stepSpinCharacter(dt)
							br.stepIdleKeepAlive()
							br.stepTeleportWatchdog()
							bs.stepQueue()
							if bw - M4.LastWorldScanAt >= 0.5 then
								M4.LastWorldScanAt = bw
								bl.scanAll()
								bo.stepHidePlayers()
								bo.stepLocalAppearance()
							end
							if bw - M4.Watchdog.lastNearScan >= 1.5 then
								M4.Watchdog.lastNearScan = bw
								br.stepNearbyPlayers()
								br.scanWorldEvents()
							end
							if bw - M4.Watchdog.lastStaffScan >= 5.0 then
								M4.Watchdog.lastStaffScan = bw
								br.scanAllStaff()
							end
							if bw - M4.LastStreamerScanAt >= 1.2 then
								M4.LastStreamerScanAt = bw
								bo.stepStreamerMode()
							end
							if bw - M4.LastPerfUpdateAt >= 1.0 then
								M4.LastPerfUpdateAt = bw
								bo.updatePerfReadouts()
								bq.stepHopTimer()
								br.stepMemoryWatchdog()
							end
							if bw - M4.LastStatusUpdateAt >= 2.5 then
								M4.LastStatusUpdateAt = bw
								bq.updateServerStatusLabel()
								br.updateStatusLabel()
							end
						end)
						bj.registerUnloadHook(function()
							M4.HopTimer.active = _F
							M4.TeleportWatch.active = _F
							bj.disconnectAll()
							for bw, bx in _pr(M4.ChattedConns) do
								if bx then
									_pc(function()
										bx:Disconnect()
									end)
								end
								M4.ChattedConns[bw] = nil
							end
							bk.clearAll()
							bl.clearAll()
							bo.setFreecamEnabled(_F)
							bo.applySpectate(_F, nil)
							bo.applyBlackScreenAfk(_F)
							bo.applyDisable3DRendering(_F)
							bo.applyPotatoGraphics(_F)
							bo.applyStripEffects(_F)
							bo.applyRemoveAtmosphere(_F)
							bo.applyRemovePostEffects(_F)
							bo.applyFOV(_F)
							bo.applyInfZoom(_F)
							bj.setControlValueGuarded("ForceDay", _F)
							bj.setControlValueGuarded("ForceNight", _F)
							bj.setControlValueGuarded("CustomTime", _F)
							bj.setControlValueGuarded("AmbientTint", _F)
							bo.restoreLightingIfIdle()
							bj.setControlValueGuarded("HideOtherPlayers", _F)
							bo.stepHidePlayers()
							bj.setControlValueGuarded("LocalInvisible", _F)
							bj.setControlValueGuarded("GrayCharacter", _F)
							bo.stepLocalAppearance()
							bj.setControlValueGuarded("HideAllNames", _F)
							bj.setControlValueGuarded("StreamerMode", _F)
							bo.stepStreamerMode()
							if M4.Fps.hudGui then
								_pc(M4.Fps.hudGui.Destroy, M4.Fps.hudGui)
								M4.Fps.hudGui = nil
								M4.Fps.hudLabel = nil
							end
							local bw = bj.resolveExecGlobal("setfpscap")
							if type(bw) == "function" then
								_pc(bw, 999)
							end
							local bx = bj.getRoot(nil)
							if bx and bj.safeReadProp(bx, "Anchored") then
								bj.safeWriteProp(bx, "Anchored", _F)
							end
						end)
						bi.Util = bj
						bi.EspOverlay = bk
						bi.WorldEsp = bl
						bi.VisualsPerf = bo
						bi.ServerBrowser = bq
						bi.Watchdogs = br
						bi.Webhooks = bs
						bi.State = M4
					end
				end
			end)()
			if type(a5) == "function" then
				a5(a4)
			end
		end
		do
			local a5 = (function()
				return function(a6)
					local a7 = a6.Library
					local a8 = a6.Window
					local S = a6.S
					local a9 = a6.safeCall
					local a_ = a6.CLEAN_SLUG
					local ba = a6.RunService
						or (a6.Services and a6.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local bc = {}
					if ba then
						_tin(
							bc,
							ba.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, bd in _ip(S.StepHooks or {}) do
									if type(bd) == "function" then
										a9("StepHook_" .. _ts(i), bd, dt)
									elseif type(bd) == "table" and type(bd.fn) == "function" then
										a9(bd.name or ("StepHook_" .. _ts(i)), bd.fn, dt)
									end
								end
							end)
						)
						_tin(
							bc,
							ba.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, bd in _ip(S.RenderHooks or {}) do
									if type(bd) == "function" then
										a9("RenderHook_" .. _ts(i), bd, dt)
									elseif type(bd) == "table" and type(bd.fn) == "function" then
										a9(bd.name or ("RenderHook_" .. _ts(i)), bd.fn, dt)
									end
								end
							end)
						)
					end
					a7:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(bc) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(bc)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					a7:CreateSettingsTab(a8)
					a7:TryAutoload("KatalystHub_" .. a_)
				end
			end)()
			if type(a5) == "function" then
				a5(a4)
			end
		end
	end
end
