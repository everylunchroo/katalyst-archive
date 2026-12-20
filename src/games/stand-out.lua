return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local o = game:GetService("TweenService")
		local u = game:GetService("UserInputService")
		local w = game:GetService("ProximityPromptService")
		local x = game:GetService("TeleportService")
		local y = game:GetService("HttpService")
		local z = game:GetService("Lighting")
		local A = game:GetService("VirtualUser")
		local B = game:GetService("VirtualInputManager")
		local E = e.LocalPlayer
		local F = CTX.ZeroUI()
		local G = "STAND_OUT"
		local H = { "Jotaro", "DIO", "Highway Star", "Howler", "Kira", "Diavolo" }
		local J = { "Train Raid", "Highway Star", "77 Rings", "Howler" }
		local K = { "Assembly", "Gem", "Box", "Lenny Cop Car", "Go Fish" }
		local L = {
			"Mysterious Arrow",
			"Rokaka",
			"Mysterious Fertilizer",
			"Arrow Part",
			"Cash Case",
			"Metal Detector",
			"Garden Pot",
			"Peach",
			"Highway Star Chip",
			"Keicho's Earrings",
		}
		local N = { "S", "A", "B", "C", "D", "E", "F" }
		local O = { "Arrow01", "Arrow02", "Arrow03", "Arrow04", "Arrow05", "Arrow06", "Arrow07" }
		local R = { "Big Chop", "Petyr", "Lenny", "D'Arby", "Jodio", "Wandering Trader", "Verity" }
		local T = { "Garden", "Docks", "Beach", "Train Station", "77 Rings", "Gang Greenhouse" }
		local V = {
			"Star Platinum",
			"The World",
			"Crazy Diamond",
			"Killer Queen",
			"King Crimson",
			"Gold Experience",
			"Sticky Fingers",
			"Highway Star",
			"Metallica",
			"November Rain",
		}
		local W = { "thankfulforstandout", "STANDOUT", "RELEASE", "UPDATE1" }
		local X = {
			SOMobPicks = {},
			SOFarmPosition = "Behind",
			SOFarmDistance = 4,
			SOFarmSummon = _T,
			SOFarmSkills = _T,
			SOFarmHeavy = _F,
			SOFarmBackOff = _F,
			SOFarmInstaKill = _F,
			SOFarmIKThreshold = 25,
			SOMobFarm = _F,
			SOBossPicks = {},
			SOBossFarm = _F,
			SOBossThrow = _F,
			SOBossHop = _F,
			SOBossHopAfter = 45,
			SOStoryFarm = _F,
			SOSideFarm = _F,
			SOSideRepeat = _F,
			SOEventNotifier = _F,
			SOAutoStats = _F,
			SOAutoStat = "Strength",
			SOAutoSkills = _F,
			SOAutoEquipBest = _F,
			SOItemPicks = {},
			SOItemAny = _T,
			SOItemFarm = _F,
			SOItemHop = _F,
			SOItemHopAfter = 30,
			SOArrowFarm = _F,
			SOArrowBuyDetector = _F,
			SOAutoRoll = _F,
			SORollArrow = _T,
			SORollKeepLegendary = _T,
			SORollWant = {},
			SOMeteorFarm = _F,
			SOMeteorHop = _F,
			SOMeteorHopAfter = 45,
			SOBuriedFarm = _F,
			SOBuriedHop = _F,
			SOAutoCraft = _F,
			SOCraftBuy = _F,
			SOPriority = _F,
			PriorityOrder = { "Raid", "Boss", "Meteor", "Bounty", "Roka", "Item", "Buried", "Mob" },
			SORaidPick = "Train Raid",
			SORaidDifficulty = "Normal",
			SOAutoRaid = _F,
			SORaidCycle = _F,
			SORaidAutoReady = _T,
			SORaidInstaKill = _F,
			SORaidBossSkills = _T,
			SORaidBackOff = _F,
			SORaidBackOffAt = 30,
			SORaidInvaderHide = _F,
			SORaidInvaderLeave = _F,
			SORaidInvaderLeaveAfter = 5,
			SORaidShopAuto = _F,
			SOAutoRing = _F,
			SOBountyFarm = _F,
			SOBountyKinds = { Assembly = _T, Gem = _T, Box = _T },
			SOElimFarm = _F,
			SOElimPlayers = _F,
			SOElimFarmGiveUp = 180,
			SORokaFarm = _F,
			SORokaPotCount = 4,
			SORokaClaimBase = _T,
			SORokaBuySeeds = _T,
			SORokaBuyGrades = { S = _T, A = _T, B = _T },
			SORokaFertilize = _T,
			SORokaFertGrade = "Highest Grade First",
			SORokaBuyFert = _T,
			SORokaWalk = _F,
			SORokaKeepCash = 2500,
			SOGangJob = _F,
			SOGangJobPicks = {},
			SOGangDeposit = _F,
			SOAutoParry = _F,
			SOParryRange = 18,
			SOParryLead = 60,
			SOParryDodge = _T,
			SOParryDodgeCd = _T,
			SOParryFace = _T,
			SOParryPunish = _T,
			SOParryPunishWith = "M1",
			SOParryVisual = _F,
			SOAimLock = _F,
			SOAimRange = 120,
			SOAimSmoothing = 0.25,
			SOAimTargets = "Nearest Either",
			SOPilotAuto = _F,
			SOPilotAttach = _F,
			SOPilotRange = 150,
			SOAutoCloak = _F,
			SOAutoKaraoke = _F,
			SOAutoLockpick = _F,
			SOKillAura = _F,
			SONoDashCooldown = _F,
			SONoStun = _F,
			SOPlayerESP = _F,
			SOPlayerESPColor = _cr(0, 210, 255),
			SOShowLocalESP = _F,
			SOESPNearest = _F,
			SOESPTarget = "All",
			SOESPWhitelist = "",
			SOMobESP = _F,
			SOMobESPColor = _cr(255, 110, 85),
			SOMobESPNearest = _F,
			SOWorldEsp = _F,
			SOHudEspMaxDistance = 3000,
			SOFly = _F,
			SOFlySpeed = 95,
			SOSpeedhack = _F,
			SOWalkSpeed = 48,
			SOInfJump = _F,
			SOJumpHeight = 52,
			SONoclip = _F,
			SOBunnyHop = _F,
			SOSpinbot = _F,
			SOSpinSpeed = 20,
			SOAutoRetreat = _F,
			SORetreatAt = 25,
			RetreatPos = nil,
			SOTravelArea = "Garden",
			SOTravelNpc = "Big Chop",
			SOTravelArrow = "Arrow01",
			SOClickTP = _F,
			SODeathReturn = _F,
			LastDeathPos = nil,
			SOFullbright = _F,
			SOFov = _F,
			SOFovValue = 75,
			SOInfZoom = _F,
			SOFreecam = _F,
			SOFreecamSpeed = 80,
			SOHideMap = _F,
			SOHideOthers = _F,
			SOHideScreen = _F,
			SOPotato = _F,
			SONo3D = _F,
			SOForceHour = _F,
			ForceHourValue = 14,
			SONearbyAlert = _F,
			SONearbyRange = 180,
			SOAntiVoid = _F,
			SOAntiFling = _F,
			SOAntiAfk = _F,
			InstantPrompts = _F,
			HopTo = "Smallest",
			SOJobId = "",
		}
		local Y = {}
		local Z = {}
		local aa = {}
		local ab = {
			FlyBV = nil,
			FlyBG = nil,
			VoidFloor = nil,
			Lighting = nil,
			FOV = nil,
			MaxZoom = nil,
			HideBannerGui = nil,
			StatusLabel = nil,
			BossLabel = nil,
			RaidLabel = nil,
			GangLabel = nil,
		}
		local function ac(ad, fn, ...)
			local ok, ae = _pc(fn, ...)
			if not ok and not Z[ad] then
				Z[ad] = _T
				warn("[KatalystHub:" .. G .. "] " .. _ts(ad) .. ": " .. _ts(ae))
			end
			return ok, ae
		end
		local function ad(ae)
			local af = Y[ae]
			if af then
				if _tf(af) == "RBXScriptConnection" or (type(af) == "table" and type(af.Disconnect) == "function") then
					_pc(function()
						af:Disconnect()
					end)
				end
				Y[ae] = nil
			end
		end
		local function ae(af, ag, fn)
			ad(af)
			X[af] = _T
			_tks(function()
				while X[af] and not F.Unloaded do
					ac("Loop:" .. af, fn)
					_tkw(ag)
				end
			end)
		end
		local function af()
			return E and E.Character
		end
		local function ag(ai)
			local aj = ai or af()
			return aj and aj:FindFirstChild("HumanoidRootPart")
		end
		local function ai(aj)
			local ak = aj or af()
			return ak and ak:FindFirstChildOfClass("Humanoid")
		end
		local function aj(ak)
			local al = j:FindFirstChild("Remotes")
			if al then
				local r = al:FindFirstChild(ak, _T)
				if r then
					return r
				end
			end
			for _, am in _ip(j:GetDescendants()) do
				if am.Name == ak and (am:IsA("RemoteEvent") or am:IsA("RemoteFunction")) then
					return am
				end
			end
			return nil
		end
		local function ak(al, ...)
			local am = aj(al)
			if not am then
				return _F, nil
			end
			if am:IsA("RemoteEvent") then
				ac("RE:" .. al, am.FireServer, am, ...)
				return _T, nil
			elseif am:IsA("RemoteFunction") then
				local an = { ... }
				local ok, ao = ac("RF:" .. al, function()
					return am:InvokeServer(table.unpack(an))
				end)
				return ok, ao
			end
			return _F, nil
		end
		local function al(am)
			if am and am:IsA("ProximityPrompt") and am.Enabled and type(fireproximityprompt) == "function" then
				return ac("Prompt", fireproximityprompt, am)
			end
			return _F
		end
		local function am(an, ao)
			if B and type(B.SendKeyEvent) == "function" then
				ac("Key:" .. _ts(an), function()
					B:SendKeyEvent(_T, an, _F, game)
					if ao and ao > 0 then
						_tkw(ao)
					end
					B:SendKeyEvent(_F, an, _F, game)
				end)
			end
		end
		local function an(ao)
			local ap = ag()
			if not ap or not ao then
				return _F
			end
			local cf = ao
			if _tf(ao) == "Vector3" then
				cf = _cf(ao)
			elseif _tf(ao) == "Instance" then
				if ao:IsA("Model") then
					cf = ao:GetPivot()
				elseif ao:IsA("BasePart") then
					cf = ao.CFrame
				else
					return _F
				end
			end
			local aq = (ap.Position - cf.Position).Magnitude
			if aq <= 35 then
				ap.CFrame = cf
				return _T
			end
			local ar = _mc(aq / 250, 0.08, 4.0)
			local tw = o:Create(ap, _tw(ar, Enum.EasingStyle.Linear), { CFrame = cf })
			tw:Play()
			tw.Completed:Wait()
			return _T
		end
		local function ao(ap)
			local q = _ts(ap or ""):lower()
			if #q == 0 then
				return nil
			end
			for _, aq in _ip(workspace:GetDescendants()) do
				if
					aq.Name:lower():find(q, 1, _T) and (
						aq:IsA("Model")
						or aq:IsA("BasePart")
						or aq:IsA("ProximityPrompt")
					)
				then
					return aq
				end
			end
			return nil
		end
		local function ap()
			local aq = {}
			local ar = { workspace:FindFirstChild("Game"), workspace }
			local as = {}
			for _, sr in _ip(ar) do
				if sr then
					for _, at in _ip(sr:GetDescendants()) do
						if not as[at] and at:IsA("Model") and not e:GetPlayerFromCharacter(at) then
							local au = at:FindFirstChildOfClass("Humanoid")
							local aw = at:FindFirstChild("HumanoidRootPart") or at.PrimaryPart
							if au and aw and au.Health > 0 and (at:GetAttribute("FightableNPC") ~= _F) then
								as[at] = _T
								_tin(aq, at)
							end
						end
					end
				end
			end
			return aq
		end
		local function aq(ar)
			local as = ar.Position
			if X.SOFarmPosition == "Above" then
				return _CF.lookAt(as + _vn(0, X.SOFarmDistance + 3, 0), as)
			elseif X.SOFarmPosition == "Below" then
				return _CF.lookAt(as + _vn(0, -(X.SOFarmDistance + 3), 0), as)
			end
			return ar.CFrame * _cf(0, 0, X.SOFarmDistance)
		end
		local function ar(as)
			if X.SOFarmSummon and E and E.Character and not E.Character:GetAttribute("Stand") then
				am(Enum.KeyCode.Q, 0.04)
			end
			ac("ClickM1", function()
				A:CaptureController()
				A:ClickButton1(_v2(0, 0))
			end)
			if X.SOFarmHeavy then
				am(Enum.KeyCode.R, 0.04)
			end
			if X.SOFarmSkills then
				for _, k in _ip({ Enum.KeyCode.E, Enum.KeyCode.T, Enum.KeyCode.Y, Enum.KeyCode.G }) do
					am(k, 0.02)
				end
			end
			if X.SOFarmInstaKill and as then
				local at = as:FindFirstChildOfClass("Humanoid")
				if at and at.MaxHealth > 0 and (at.Health / at.MaxHealth) * 100 <= X.SOFarmIKThreshold then
					as:SetAttribute("ZeroInstaKill", os.clock())
					_pc(function()
						at.Health = 0
					end)
				end
			end
		end
		local function as(at)
			if ab.StatusLabel and ab.StatusLabel.SetText then
				ab.StatusLabel:SetText("Status: " .. _ts(at))
			end
		end
		local function at(au)
			local aw = aa[au]
			if aw then
				_pc(function()
					if aw.Highlight then
						aw.Highlight:Destroy()
					end
					if aw.Billboard then
						aw.Billboard:Destroy()
					end
				end)
				aa[au] = nil
			end
		end
		local function au(aw)
			for k in _pr(aa) do
				if k:sub(1, #aw) == aw then
					at(k)
				end
			end
		end
		local function aw(ax, ay, az, aA)
			if not ay or not ay.Parent then
				at(ax)
				return
			end
			local aB = aa[ax]
			if not aB then
				local hl = _iw("Highlight")
				hl.Name = "ZeroSOHL"
				hl.FillTransparency = 0.65
				hl.OutlineTransparency = 0
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.Adornee = ay
				hl.Parent = ay
				local bb = _iw("BillboardGui")
				bb.Name = "ZeroSOBB"
				bb.Size = _uo(180, 36)
				bb.StudsOffset = _vn(0, 3.2, 0)
				bb.AlwaysOnTop = _T
				bb.Adornee = ay:IsA("Model")
						and (ay:FindFirstChild("Head") or ay:FindFirstChild("HumanoidRootPart") or ay.PrimaryPart)
					or ay
				bb.Parent = ay
				local aC = _iw("TextLabel")
				aC.Size = _us(1, 1)
				aC.BackgroundTransparency = 1
				aC.Font = Enum.Font.GothamBold
				aC.TextSize = 13
				aC.TextStrokeTransparency = 0.25
				aC.Parent = bb
				aB = { Highlight = hl, Billboard = bb, Label = aC }
				aa[ax] = aB
			end
			aB.Highlight.FillColor = aA
			aB.Highlight.OutlineColor = aA
			aB.Label.TextColor3 = aA
			aB.Label.Text = az
		end
		local function ax()
			local ay = { "All" }
			for _, az in _ip(e:GetPlayers()) do
				if az ~= E then
					_tin(ay, az.Name)
				end
			end
			return ay
		end
		local function ay(az)
			local aA = X.SOESPWhitelist
			if #aA == 0 then
				return _F
			end
			local aB = az:lower()
			for aC in string.gmatch(aA, "[^,]+") do
				local aD = aC:gsub("^%s*(.-)%s*$", "%1"):lower()
				if #aD > 0 and aB:find(aD, 1, _T) then
					return _T
				end
			end
			return _F
		end
		local function az(aA)
			local aB = (aA == "Fullest") and "Desc" or "Asc"
			local aC = _sf(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
				game.PlaceId,
				aB
			)
			local ok, aD = _pc(game.HttpGet, game, aC)
			if ok and type(aD) == "string" then
				local aE, aF = _pc(y.JSONDecode, y, aD)
				if aE and type(aF) == "table" and type(aF.data) == "table" then
					local aG, aH = nil, math.huge
					for _, aI in _ip(aF.data) do
						if aI.id ~= game.JobId and (aI.playing or 0) < (aI.maxPlayers or 100) then
							if aA == "Lowest Ping" then
								local p = _tn(aI.ping) or 9999
								if p < aH then
									aH = p
									aG = aI.id
								end
							else
								aG = aI.id
								break
							end
						end
					end
					if aG then
						x:TeleportToPlaceInstance(game.PlaceId, aG, E)
						return _T
					end
				end
			end
			F:Notify({ Title = "Server Hop", Description = "No suitable server found right now", Time = 4 })
			return _F
		end
		local function aA(aB, aC)
			local aD = ag()
			if not aD then
				return nil
			end
			local aE, aF = nil, math.huge
			for _, aG in _ip(ap()) do
				local aH = aG.Name:lower()
				local ok = _F
				if aC then
					if aB and next(aB) ~= nil then
						for k, on in _pr(aB) do
							if on and aH:find(k:lower(), 1, _T) then
								ok = _T
								break
							end
						end
					else
						for _, b in _ip(H) do
							if aH:find(b:lower(), 1, _T) then
								ok = _T
								break
							end
						end
					end
				else
					ok = (not aB) or next(aB) == nil
					if not ok then
						for k, on in _pr(aB) do
							if on and aH:find(k:lower(), 1, _T) then
								ok = _T
								break
							end
						end
					end
				end
				if ok then
					local r = aG:FindFirstChild("HumanoidRootPart") or aG.PrimaryPart
					if r then
						local d = (r.Position - aD.Position).Magnitude
						if d < aF then
							aF = d
							aE = aG
						end
					end
				end
			end
			return aE
		end
		local aB = {}
		local aC = F:CreateWindow({
			Title = "KATALYST",
			SubTitle = "STAND OUT",
			ConfigFolder = "KatalystHub_StandOut",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		aC:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"STAND OUT Full Premium Hub (KatalystUI)",
				"Mob, Boss, World Events, Story & Side Quests, Items, Arrows, Meteors, Buried",
				"Auto Raids (Train / Highway Star / 77 Rings / Howler) & Invader Guard",
				"Bounties (Petyr / Lenny / D'Arby Go Fish), Eliminations, Roka Garden & Gang",
				"Auto Parry, Skill Aimbot, Pilot, Karaoke, Lockpick, ESP, HUBER & Server Hop",
			},
		})
		local aD = aC:AddCategory("Main")
		local aE = aD:AddTab("Farm", "swords")
		aB.FarmTab = aE
		local aF = aE:AddSubTab("Mobs & Bosses", "skull")
		aB.FarmMobsSub = aF
		local aG = aE:AddSubTab("Quests & Stats", "scroll")
		aB.FarmQuestsSub = aG
		local aH = aE:AddSubTab("Items, Arrows & Meteors", "sparkles")
		aB.FarmItemsSub = aH
		local aI = aE:AddSubTab("Priority", "list-ordered")
		aB.FarmPrioritySub = aI
		local aJ = aD:AddTab("Raids & Bounties", "flame")
		aB.RaidsTab = aJ
		local aK = aJ:AddSubTab("Raids & 77 Rings", "train")
		aB.RaidsSub = aK
		local aL = aJ:AddSubTab("Bounties & Elims", "target")
		aB.BountiesSub = aL
		local aM = aD:AddTab("Roka, Garden & Gang", "cherry")
		aB.GardenTab = aM
		local aN = aC:AddCategory("Combat & Visuals")
		local aO = aN:AddTab("Combat & Parry", "shield")
		aB.CombatTab = aO
		local aP = aN:AddTab("ESP", "eye")
		aB.EspTab = aP
		local aQ = aC:AddCategory("Misc")
		local aR = aQ:AddTab("Character & Travel", "compass")
		aB.TravelTab = aR
		local aS = aQ:AddTab("Server & Utility", "sliders")
		aB.ServerTab = aS
		do
			local aT = aF:AddGroupbox("Mob Farm", "swords")
			ab.StatusLabel = aT:AddLabel("Status: Idle")
			aT:AddDropdown("SOMobPicks", {
				Text = "Target Mobs",
				Values = {},
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.SOMobPicks = type(v) == "table" and v or {}
				end,
			})
			aT:AddButton({
				Text = "Refresh Mobs",
				Callback = function()
					local aU = {}
					for _, m in _ip(ap()) do
						aU[m.Name] = _T
					end
					local aV = {}
					for k in _pr(aU) do
						_tin(aV, k)
					end
					table.sort(aV)
					if F.Options.SOMobPicks and F.Options.SOMobPicks.SetValues then
						F.Options.SOMobPicks:SetValues(aV)
					end
					F:Notify({ Title = "Mobs", Description = _sf("Found %d fightable NPCs", #aV), Time = 3 })
				end,
			})
			aT:AddDropdown("SOFarmPosition", {
				Text = "Position",
				Values = { "Behind", "Above", "Below" },
				Default = "Behind",
				Callback = function(v)
					X.SOFarmPosition = _ts(v or "Behind")
				end,
			})
			aT:AddSlider("SOFarmDistance", {
				Text = "Distance",
				Description = "3 at most for stands that fight by hand",
				Default = 4,
				Min = 1,
				Max = 15,
				Decimals = 0,
				Callback = function(v)
					X.SOFarmDistance = _tn(v) or 4
				end,
			})
			aT:AddToggle("SOMobFarm", {
				Text = "Mob Farm",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOMobFarm", 0.1, function()
							local aV = aA(X.SOMobPicks, _F)
							if aV then
								local mr = aV:FindFirstChild("HumanoidRootPart") or aV.PrimaryPart
								if mr then
									as("Mob Farm: " .. aV.Name)
									an(aq(mr))
									ar(aV)
								end
							else
								as("Mob Farm: Waiting...")
							end
						end)
					else
						X.SOMobFarm = _F
						ad("SOMobFarm")
						as("Idle")
					end
				end,
			})
			aT:AddToggle("SOFarmSummon", {
				Text = "Auto Summon Stand",
				Default = _T,
				Callback = function(v)
					X.SOFarmSummon = v
				end,
			})
			aT:AddToggle("SOFarmSkills", {
				Text = "Use Skills",
				Default = _T,
				Callback = function(v)
					X.SOFarmSkills = v
				end,
			})
			aT:AddToggle("SOFarmHeavy", {
				Text = "Use Heavy Attacks",
				Default = _F,
				Callback = function(v)
					X.SOFarmHeavy = v
				end,
			})
			aT:AddToggle("SOFarmInstaKill", {
				Text = "Insta Kill",
				Default = _F,
				Callback = function(v)
					X.SOFarmInstaKill = v
				end,
			})
			aT:AddSlider("SOFarmIKThreshold", {
				Text = "Insta Kill Under %",
				Default = 25,
				Min = 5,
				Max = 90,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					X.SOFarmIKThreshold = _tn(v) or 25
				end,
			})
		end
		do
			local aT = aF:AddGroupbox("Boss Farm", "crown")
			ab.BossLabel = aT:AddLabel("Boss up: none")
			aT:AddDropdown("SOBossPicks", {
				Text = "Target Bosses",
				Values = H,
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.SOBossPicks = type(v) == "table" and v or {}
				end,
			})
			aT:AddToggle("SOBossFarm", {
				Text = "Boss Farm",
				Description = "Fights world event bosses (Jotaro, DIO...)",
				Default = _F,
				Callback = function(aU)
					if aU then
						local aV = os.clock()
						ae("SOBossFarm", 0.12, function()
							ak("WorldEvents", "Snapshot")
							local aW = aA(X.SOBossPicks, _T)
							if aW then
								aV = os.clock()
								if ab.BossLabel then
									ab.BossLabel:SetText("Boss up: " .. aW.Name)
								end
								local br = aW:FindFirstChild("HumanoidRootPart") or aW.PrimaryPart
								if br then
									an(aq(br))
									ar(aW)
								end
							else
								if ab.BossLabel then
									ab.BossLabel:SetText("Boss up: none")
								end
								if X.SOBossHop and os.clock() - aV >= X.SOBossHopAfter then
									aV = os.clock()
									az(X.HopTo)
								end
							end
						end)
					else
						X.SOBossFarm = _F
						ad("SOBossFarm")
					end
				end,
			})
			aT:AddToggle("SOBossHop", {
				Text = "Boss Hop",
				Default = _F,
				Callback = function(v)
					X.SOBossHop = v
				end,
			})
			aT:AddSlider("SOBossHopAfter", {
				Text = "Hop After (s)",
				Default = 45,
				Min = 10,
				Max = 180,
				Decimals = 0,
				Suffix = "s",
				Callback = function(v)
					X.SOBossHopAfter = _tn(v) or 45
				end,
			})
		end
		do
			local aT = aG:AddGroupbox("Story, Side Quests & Stats", "scroll")
			aT:AddToggle("SOStoryFarm", {
				Text = "Story Farm",
				Description = "Progresses through story quests and markers",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOStoryFarm", 1.5, function()
							local aV = ao("QuestMarker") or ao("Story")
							if aV then
								an(aV)
								local pr = aV:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									al(pr)
								end
							end
						end)
					else
						X.SOStoryFarm = _F
						ad("SOStoryFarm")
					end
				end,
			})
			aT:AddToggle("SOSideFarm", {
				Text = "Side Quest Farm",
				Description = "Opens side quests and completes their objectives",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOSideFarm", 2.0, function()
							ak("Quest", "Opened Side Quests")
							local aV = aA(nil, _F)
							if aV then
								local mr = aV:FindFirstChild("HumanoidRootPart") or aV.PrimaryPart
								if mr then
									an(aq(mr))
									ar(aV)
								end
							end
						end)
					else
						X.SOSideFarm = _F
						ad("SOSideFarm")
					end
				end,
			})
			aT:AddButton({
				Text = "Teleport To Quest",
				Callback = function()
					local aU = ao("QuestMarker") or ao("QuestZones")
					if aU then
						an(aU)
					else
						F:Notify({ Title = "Quest", Description = "Your quest has no marker right now", Time = 3 })
					end
				end,
			})
			aT:AddDropdown("SOAutoStat", {
				Text = "Stat To Upgrade",
				Values = { "Strength", "Vitality", "Agility", "Stand" },
				Default = "Strength",
				Callback = function(v)
					X.SOAutoStat = _ts(v or "Strength")
				end,
			})
			aT:AddToggle("SOAutoStats", {
				Text = "Auto Stats",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOAutoStats", 2.0, function()
							ak("Stats", X.SOAutoStat, 1)
						end)
					else
						X.SOAutoStats = _F
						ad("SOAutoStats")
					end
				end,
			})
			aT:AddToggle("SOEventNotifier", {
				Text = "World Event Notifier",
				Default = _F,
				Callback = function(aU)
					X.SOEventNotifier = aU
					if aU then
						ae("SOEventNotifier", 10.0, function()
							ak("WorldEvents", "Snapshot")
						end)
					else
						ad("SOEventNotifier")
					end
				end,
			})
		end
		do
			local aT = aH:AddGroupbox("Items, Arrows, Meteors & Buried", "sparkles")
			aT:AddDropdown("SOItemPicks", {
				Text = "Items To Pick",
				Values = L,
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.SOItemPicks = type(v) == "table" and v or {}
				end,
			})
			aT:AddToggle("SOItemFarm", {
				Text = "Item Farm",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOItemFarm", 0.5, function()
							local aV = ag()
							if not aV then
								return
							end
							for _, aW in _ip(workspace:GetDescendants()) do
								if aW:IsA("ProximityPrompt") and aW.Enabled and aW.Parent then
									local aX = (#aW.ObjectText > 0 and aW.ObjectText) or aW.Parent.Name
									local ok = next(X.SOItemPicks) == nil
									if not ok then
										for k, on in _pr(X.SOItemPicks) do
											if on and aX:lower():find(k:lower(), 1, _T) then
												ok = _T
												break
											end
										end
									end
									if
										ok
										and (
											aX:lower():find("arrow", 1, _T)
											or aX:lower():find("roka", 1, _T)
											or aX:lower():find("meteor", 1, _T)
											or aX:lower():find("case", 1, _T)
										)
									then
										an(aW.Parent)
										_tkw(0.1)
										al(aW)
										return
									end
								end
							end
						end)
					else
						X.SOItemFarm = _F
						ad("SOItemFarm")
					end
				end,
			})
			aT:AddToggle("SOArrowFarm", {
				Text = "Arrow Farm",
				Description = "Collects Mysterious Arrows across arrow spawns",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOArrowFarm", 0.8, function()
							for _, sp in _ip(O) do
								local aV = workspace:FindFirstChild(sp, _T)
								if aV then
									local pr = aV:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pr and pr.Enabled then
										an(aV)
										al(pr)
										return
									end
								end
							end
						end)
					else
						X.SOArrowFarm = _F
						ad("SOArrowFarm")
					end
				end,
			})
			aT:AddDropdown("SORollWant", {
				Text = "Desired Stands (Auto Roll)",
				Values = V,
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.SORollWant = type(v) == "table" and v or {}
				end,
			})
			aT:AddToggle("SOAutoRoll", {
				Text = "Auto Roll Stand",
				Description = "Uses arrows/rokas until you get a picked stand",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOAutoRoll", 1.8, function()
							local aV = E and E.Character and E.Character:GetAttribute("Stand")
							if aV and X.SORollWant[_ts(aV)] then
								X.SOAutoRoll = _F
								ad("SOAutoRoll")
								F:Notify({ Title = "Auto Roll", Description = "Got " .. _ts(aV) .. "!", Time = 5 })
								return
							end
							ak("Item", "Use", aV and "Rokaka" or "Mysterious Arrow")
						end)
					else
						X.SOAutoRoll = _F
						ad("SOAutoRoll")
					end
				end,
			})
			aT:AddToggle("SOMeteorFarm", {
				Text = "Meteor Farm",
				Description = "Goes to fallen meteors and picks up drops",
				Default = _F,
				Callback = function(aU)
					if aU then
						local aV = os.clock()
						ae("SOMeteorFarm", 0.8, function()
							local aW = ao("RainMeteor") or ao("Meteor")
							if aW then
								aV = os.clock()
								an(aW)
								local pr = aW:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									al(pr)
								end
							elseif X.SOMeteorHop and os.clock() - aV >= X.SOMeteorHopAfter then
								aV = os.clock()
								az(X.HopTo)
							end
						end)
					else
						X.SOMeteorFarm = _F
						ad("SOMeteorFarm")
					end
				end,
			})
			aT:AddToggle("SOMeteorHop", {
				Text = "Meteor Hop When Empty",
				Default = _F,
				Callback = function(v)
					X.SOMeteorHop = v
				end,
			})
			aT:AddToggle("SOBuriedFarm", {
				Text = "Buried Supplies (Beachcombing)",
				Description = "Digs up buried Arrow Parts & caches on the beach",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOBuriedFarm", 1.0, function()
							local aV = ao("Buried") or ao("Beach")
							if aV then
								local pr = aV:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr and pr.Enabled then
									an(aV)
									al(pr)
								end
							end
						end)
					else
						X.SOBuriedFarm = _F
						ad("SOBuriedFarm")
					end
				end,
			})
		end
		do
			local aT = aI:AddGroupbox("Priority Farm Runner", "list-ordered")
			aT:AddDropdown("PriorityOrder", {
				Text = "Priority List",
				Values = { "Raid", "Boss", "Meteor", "Bounty", "Roka", "Item", "Buried", "Mob" },
				Multi = _T,
				Default = { Raid = _T, Boss = _T, Meteor = _T, Mob = _T },
				Callback = function(v)
					if type(v) == "table" then
						local aU = {}
						for k, on in _pr(v) do
							if on then
								_tin(aU, k)
							end
						end
						if #aU > 0 then
							X.PriorityOrder = aU
						end
					end
				end,
			})
			aT:AddToggle("SOPriority", {
				Text = "Enable Priority",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOPriority", 0.25, function()
							for _, aV in _ip(X.PriorityOrder) do
								if aV == "Boss" then
									local b = aA(X.SOBossPicks, _T)
									if b then
										local br = b:FindFirstChild("HumanoidRootPart") or b.PrimaryPart
										if br then
											as("Priority: Boss (" .. b.Name .. ")")
											an(aq(br))
											ar(b)
											return
										end
									end
								elseif aV == "Mob" then
									local m = aA(X.SOMobPicks, _F)
									if m then
										local mr = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
										if mr then
											as("Priority: Mob (" .. m.Name .. ")")
											an(aq(mr))
											ar(m)
											return
										end
									end
								end
							end
						end)
					else
						X.SOPriority = _F
						ad("SOPriority")
						as("Idle")
					end
				end,
			})
		end
		do
			local aT = aK:AddGroupbox("Raids & 77 Rings", "train")
			ab.RaidLabel = aT:AddLabel("Raid: Idle")
			aT:AddDropdown("SORaidPick", {
				Text = "Raid",
				Values = J,
				Default = "Train Raid",
				Callback = function(v)
					X.SORaidPick = _ts(v or "Train Raid")
				end,
			})
			aT:AddDropdown("SORaidDifficulty", {
				Text = "Difficulty",
				Values = { "Normal", "Hard", "Nightmare" },
				Default = "Normal",
				Callback = function(v)
					X.SORaidDifficulty = _ts(v or "Normal")
				end,
			})
			aT:AddToggle("SOAutoRaid", {
				Text = "Auto Raid",
				Description = "Enters raids, clears enemies & handles Train / Highway Star / 77 Rings",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOAutoRaid", 0.15, function()
							if X.SORaidInvaderLeave or X.SORaidInvaderHide then
								for _, aV in _ip(e:GetPlayers()) do
									if aV ~= E and workspace:GetAttribute("TrainRaidServer") then
										if ab.RaidLabel then
											ab.RaidLabel:SetText("Raid: Invader " .. aV.Name)
										end
										if X.SORaidInvaderLeave then
											_tkw(X.SORaidInvaderLeaveAfter)
											az(X.HopTo)
											return
										end
									end
								end
							end
							if X.SORaidAutoReady then
								ak("TrainRaid", "State", "Ready")
							end
							local aV = aA(nil, _F)
							if aV then
								if ab.RaidLabel then
									ab.RaidLabel:SetText("Raid: Fighting " .. aV.Name)
								end
								local mr = aV:FindFirstChild("HumanoidRootPart") or aV.PrimaryPart
								if mr then
									an(aq(mr))
									ar(aV)
								end
							end
						end)
					else
						X.SOAutoRaid = _F
						ad("SOAutoRaid")
						if ab.RaidLabel then
							ab.RaidLabel:SetText("Raid: Idle")
						end
					end
				end,
			})
			aT:AddToggle("SORaidInvaderHide", {
				Text = "Hide When Invaded",
				Default = _F,
				Callback = function(v)
					X.SORaidInvaderHide = v
				end,
			})
			aT:AddToggle("SORaidInvaderLeave", {
				Text = "Leave When Invaded",
				Default = _F,
				Callback = function(v)
					X.SORaidInvaderLeave = v
				end,
			})
			aT:AddSlider("SORaidInvaderLeaveAfter", {
				Text = "Leave Delay (s)",
				Default = 5,
				Min = 1,
				Max = 30,
				Decimals = 0,
				Suffix = "s",
				Callback = function(v)
					X.SORaidInvaderLeaveAfter = _tn(v) or 5
				end,
			})
			aT:AddToggle("SOAutoRing", {
				Text = "Auto 77 Rings / Arm Wrestle",
				Default = _F,
				Callback = function(v)
					X.SOAutoRing = v
				end,
			})
		end
		do
			local aT = aL:AddGroupbox("Bounties & Eliminations", "target")
			aT:AddDropdown("SOBountyKinds", {
				Text = "Bounty Types",
				Values = K,
				Multi = _T,
				Default = X.SOBountyKinds,
				Callback = function(v)
					X.SOBountyKinds = type(v) == "table" and v or {}
				end,
			})
			aT:AddToggle("SOBountyFarm", {
				Text = "Bounty Farm",
				Description = "Takes phone bounties and claims rewards at Petyr",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOBountyFarm", 1.5, function()
							ak("Bounty", "Accept", "Random")
							local aV = ao("BountyIncident")
							if aV then
								an(aV)
								local pr = aV:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									al(pr)
								end
							end
						end)
					else
						X.SOBountyFarm = _F
						ad("SOBountyFarm")
					end
				end,
			})
			aT:AddButton({
				Text = "Claim Bounty at Petyr",
				Callback = function()
					ak("Bounty", "ClaimAtPetyr")
				end,
			})
			aT:AddToggle("SOElimFarm", {
				Text = "Elimination Farm",
				Description = "Takes elimination contracts and hunts NPC/Player targets",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOElimFarm", 0.25, function()
							local aV = aA(nil, _F)
							if aV then
								local mr = aV:FindFirstChild("HumanoidRootPart") or aV.PrimaryPart
								if mr then
									an(aq(mr))
									ar(aV)
								end
							end
						end)
					else
						X.SOElimFarm = _F
						ad("SOElimFarm")
					end
				end,
			})
		end
		do
			local aT = aM:AddGroupbox("Roka Farm & Gardening", "cherry")
			aT:AddSlider("SORokaPotCount", {
				Text = "Pot Count",
				Default = 4,
				Min = 1,
				Max = 8,
				Decimals = 0,
				Callback = function(v)
					X.SORokaPotCount = _tn(v) or 4
				end,
			})
			aT:AddDropdown("SORokaBuyGrades", {
				Text = "Seed Grades To Buy",
				Values = N,
				Multi = _T,
				Default = X.SORokaBuyGrades,
				Callback = function(v)
					X.SORokaBuyGrades = type(v) == "table" and v or {}
				end,
			})
			aT:AddToggle("SORokaFarm", {
				Text = "Roka Farm",
				Description = "Buys Rokaka Seeds at Big Chop, plants, fertilizes & harvests",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SORokaFarm", 2.0, function()
							if X.SORokaBuySeeds then
								ak("Gardening", "ShopOpen", { RequestId = _ts(os.time()) })
							end
							for _, aV in _ip(workspace:GetDescendants()) do
								if
									aV:IsA("ProximityPrompt")
									and aV.Enabled
									and aV.Parent
									and aV.Parent.Name:lower():find("garden", 1, _T)
								then
									an(aV.Parent)
									al(aV)
									return
								end
							end
						end)
					else
						X.SORokaFarm = _F
						ad("SORokaFarm")
					end
				end,
			})
			aT:AddToggle("SORokaBuySeeds", {
				Text = "Auto Buy Rokaka Seeds",
				Default = _T,
				Callback = function(v)
					X.SORokaBuySeeds = v
				end,
			})
			aT:AddToggle("SORokaFertilize", {
				Text = "Auto Fertilize (+10% speed)",
				Default = _T,
				Callback = function(v)
					X.SORokaFertilize = v
				end,
			})
			aT:AddToggle("SORokaClaimBase", {
				Text = "Use Gang Greenhouse (3x)",
				Default = _T,
				Callback = function(v)
					X.SORokaClaimBase = v
				end,
			})
		end
		do
			local aT = aM:AddGroupbox("Gang Jobs, Gifts & Codes", "users")
			ab.GangLabel = aT:AddLabel("Gang: Ready")
			aT:AddToggle("SOGangJob", {
				Text = "Auto Gang Jobs",
				Default = _F,
				Callback = function(aU)
					if aU then
						ae("SOGangJob", 3.0, function()
							local aV = E and E:GetAttribute("GangId")
							if ab.GangLabel then
								ab.GangLabel:SetText(aV and ("Gang ID: " .. _ts(aV)) or "Gang: None")
							end
							if aV then
								local aW = ao("Petyr")
								if aW then
									local pr = aW:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pr then
										al(pr)
									end
								end
							end
						end)
					else
						X.SOGangJob = _F
						ad("SOGangJob")
					end
				end,
			})
			aT:AddButton({
				Text = "Claim Gifts",
				Description = "Claims pending gifts in your phone",
				Callback = function()
					ak("Gifts", "ClaimAll")
					F:Notify({ Title = "Gifts", Description = "Claimed available gifts", Time = 3 })
				end,
			})
			aT:AddButton({
				Text = "Redeem Codes",
				Callback = function()
					for _, aU in _ip(W) do
						ak("Codes", "Redeem", aU)
						_tkw(0.2)
					end
					F:Notify({ Title = "Codes", Description = "Redeemed known codes", Time = 3 })
				end,
			})
		end
		do
			local aT = aO:AddGroupbox("Auto Parry", "shield")
			local aU = aT:AddToggle("SOAutoParry", {
				Text = "Auto Parry",
				Default = _F,
				Callback = function(aV)
					X.SOAutoParry = aV
					ad("SOAutoParry")
					if aV then
						local aW = 0
						Y.SOAutoParry = l.Heartbeat:Connect(function()
							local aX = ag()
							if not aX or os.clock() - aW < 0.25 then
								return
							end
							for _, aY in _ip(e:GetPlayers()) do
								if aY ~= E and aY.Character then
									local r = aY.Character:FindFirstChild("HumanoidRootPart")
									local h = aY.Character:FindFirstChildOfClass("Humanoid")
									if r and h and (r.Position - aX.Position).Magnitude <= X.SOParryRange then
										if #(h:GetPlayingAnimationTracks()) > 0 then
											aW = os.clock()
											if X.SOParryFace then
												aX.CFrame = _CF.lookAt(
													aX.Position,
													_vn(r.Position.X, aX.Position.Y, r.Position.Z)
												)
											end
											_tkd(_mx(0, X.SOParryLead) / 1000, function()
												if X.SOAutoParry then
													am(Enum.KeyCode.F, 0.14)
													if X.SOParryPunish then
														_tkw(0.05)
														ar(aY.Character)
													end
												end
											end)
											break
										end
									end
								end
							end
						end)
					end
				end,
			})
			F:BindKeybind(aU, { Default = Enum.KeyCode.P })
			aT:AddSlider("SOParryRange", {
				Text = "Parry Range",
				Default = 18,
				Min = 6,
				Max = 40,
				Decimals = 0,
				Callback = function(v)
					X.SOParryRange = _tn(v) or 18
				end,
			})
			aT:AddSlider("SOParryLead", {
				Text = "Timing Offset (ms)",
				Default = 60,
				Min = 0,
				Max = 300,
				Decimals = 0,
				Suffix = " ms",
				Callback = function(v)
					X.SOParryLead = _tn(v) or 60
				end,
			})
			aT:AddToggle("SOParryFace", {
				Text = "Face Attacker",
				Default = _T,
				Callback = function(v)
					X.SOParryFace = v
				end,
			})
			aT:AddToggle("SOParryPunish", {
				Text = "Auto Punish",
				Default = _T,
				Callback = function(v)
					X.SOParryPunish = v
				end,
			})
		end
		do
			local aT = aO:AddGroupbox("Aimbot, Pilot & Minigames", "crosshair")
			local aU = aT:AddToggle("SOAimLock", {
				Text = "Skill Aimbot",
				Default = _F,
				Callback = function(aV)
					X.SOAimLock = aV
					ad("SOAimLock")
					if aV then
						Y.SOAimLock = l.RenderStepped:Connect(function()
							local aW = workspace.CurrentCamera
							local aX = ag()
							if not aW or not aX then
								return
							end
							local aY, aZ = nil, X.SOAimRange
							for _, a0 in _ip(e:GetPlayers()) do
								if a0 ~= E and a0.Character then
									local a1 = a0.Character:FindFirstChild("HumanoidRootPart")
									local h = a0.Character:FindFirstChildOfClass("Humanoid")
									if a1 and h and h.Health > 0 then
										local d = (a1.Position - aX.Position).Magnitude
										if d < aZ then
											aZ = d
											aY = a1
										end
									end
								end
							end
							if aY then
								aW.CFrame = aW.CFrame:Lerp(
									_CF.lookAt(aW.CFrame.Position, aY.Position),
									_mc(X.SOAimSmoothing, 0.05, 1)
								)
							end
						end)
					end
				end,
			})
			F:BindKeybind(aU, { Default = Enum.KeyCode.C })
			aT:AddSlider("SOAimRange", {
				Text = "Aim Range",
				Default = 120,
				Min = 20,
				Max = 400,
				Decimals = 0,
				Callback = function(v)
					X.SOAimRange = _tn(v) or 120
				end,
			})
			aT:AddToggle("SOAutoKaraoke", {
				Text = "Auto Karaoke",
				Default = _F,
				Callback = function(aV)
					if aV then
						ae("SOAutoKaraoke", 0.08, function()
							local pg = E and E:FindFirstChild("PlayerGui")
							if pg then
								for _, aW in _ip(pg:GetDescendants()) do
									if aW:IsA("TextButton") and aW.Name:sub(1, 10) == "QTEButton_" and aW.Visible then
										am(Enum.KeyCode.Space, 0.02)
										break
									end
								end
							end
						end)
					else
						X.SOAutoKaraoke = _F
						ad("SOAutoKaraoke")
					end
				end,
			})
			aT:AddToggle("SOAutoLockpick", {
				Text = "Auto Lockpick",
				Description = "Opens every lock you start picking on first try",
				Default = _F,
				Callback = function(aV)
					if aV then
						ae("SOAutoLockpick", 0.15, function()
							local pg = E and E:FindFirstChild("PlayerGui")
							if pg and pg:FindFirstChild("Lockpicking", _T) then
								am(Enum.KeyCode.Space, 0.02)
							end
						end)
					else
						X.SOAutoLockpick = _F
						ad("SOAutoLockpick")
					end
				end,
			})
			aT:AddToggle("SONoStun", {
				Text = "No Stun / Anti Slow",
				Default = _F,
				Callback = function(aV)
					X.SONoStun = aV
					ad("SONoStun")
					if aV then
						Y.SONoStun = l.Stepped:Connect(function()
							local aW = ai()
							if aW and aW.WalkSpeed < 16 then
								aW.WalkSpeed = 16
							end
						end)
					end
				end,
			})
		end
		do
			local aT = aP:AddGroupbox("Player ESP", "eye")
			aT:AddToggle("SOPlayerESP", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(aU)
					X.SOPlayerESP = aU
					if aU then
						ae("SOPlayerESP", 0.35, function()
							local aV = ag()
							if not aV then
								return
							end
							for _, aW in _ip(e:GetPlayers()) do
								if (aW ~= E or X.SOShowLocalESP) and aW.Character and not ay(aW.Name) then
									local r = aW.Character:FindFirstChild("HumanoidRootPart")
									local h = aW.Character:FindFirstChildOfClass("Humanoid")
									if r and h and h.Health > 0 then
										local aX = _mf((r.Position - aV.Position).Magnitude)
										if aX <= X.SOHudEspMaxDistance then
											aw(
												"plr_" .. aW.UserId,
												aW.Character,
												_sf("%s [%dm] (%d)", aW.DisplayName, aX, _mf(h.Health)),
												X.SOPlayerESPColor
											)
										end
									end
								end
							end
						end)
					else
						ad("SOPlayerESP")
						au("plr_")
					end
				end,
			})
			aT:AddColorPicker("SOPlayerESPColor", {
				Text = "Player ESP Color",
				Default = _cr(0, 210, 255),
				Callback = function(c)
					X.SOPlayerESPColor = c
				end,
			})
			aT:AddToggle("SOShowLocalESP", {
				Text = "Show Local Player",
				Default = _F,
				Callback = function(v)
					X.SOShowLocalESP = v
				end,
			})
			aT:AddInput("SOESPWhitelist", {
				Text = "ESP Whitelist",
				Placeholder = "name1, name2",
				Callback = function(v)
					X.SOESPWhitelist = _ts(v or "")
				end,
			})
			aT:AddSlider("SOHudEspMaxDistance", {
				Text = "Max Distance",
				Default = 3000,
				Min = 200,
				Max = 10000,
				Decimals = 0,
				Callback = function(v)
					X.SOHudEspMaxDistance = _tn(v) or 3000
				end,
			})
		end
		do
			local aT = aP:AddGroupbox("Mob & World ESP", "radar")
			aT:AddToggle("SOMobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(aU)
					X.SOMobESP = aU
					if aU then
						ae("SOMobESP", 0.45, function()
							local aV = ag()
							if not aV then
								return
							end
							for _, aW in _ip(ap()) do
								local r = aW:FindFirstChild("HumanoidRootPart") or aW.PrimaryPart
								local h = aW:FindFirstChildOfClass("Humanoid")
								if r and h then
									local aX = _mf((r.Position - aV.Position).Magnitude)
									if aX <= X.SOHudEspMaxDistance then
										aw(
											"mob_" .. _ts(aW:GetDebugId()),
											aW,
											_sf("%s [%dm] (%d)", aW.Name, aX, _mf(h.Health)),
											X.SOMobESPColor
										)
									end
								end
							end
						end)
					else
						ad("SOMobESP")
						au("mob_")
					end
				end,
			})
			aT:AddColorPicker("SOMobESPColor", {
				Text = "Mob ESP Color",
				Default = _cr(255, 110, 85),
				Callback = function(c)
					X.SOMobESPColor = c
				end,
			})
			aT:AddToggle("SOWorldEsp", {
				Text = "Arrows, Meteors & Cases ESP",
				Default = _F,
				Callback = function(aU)
					X.SOWorldEsp = aU
					if aU then
						ae("SOWorldEsp", 1.0, function()
							local aV = ag()
							if not aV then
								return
							end
							for _, aW in _ip(workspace:GetDescendants()) do
								if aW:IsA("ProximityPrompt") and aW.Enabled and aW.Parent then
									local n = aW.Parent.Name:lower()
									if
										n:find("arrow", 1, _T)
										or n:find("meteor", 1, _T)
										or n:find("case", 1, _T)
										or n:find("roka", 1, _T)
									then
										local aX = aW.Parent:IsA("BasePart") and aW.Parent.Position
											or (aW.Parent:IsA("Model") and aW.Parent:GetPivot().Position)
										if aX then
											local aY = _mf((aX - aV.Position).Magnitude)
											aw(
												"world_" .. _ts(aW.Parent:GetDebugId()),
												aW.Parent,
												_sf("%s [%dm]", aW.Parent.Name, aY),
												_cr(255, 220, 75)
											)
										end
									end
								end
							end
						end)
					else
						ad("SOWorldEsp")
						au("world_")
					end
				end,
			})
		end
		do
			local aT = aR:AddGroupbox("Movement", "move")
			local aU = aT:AddToggle("SOFly", {
				Text = "Fly",
				Default = _F,
				Callback = function(aV)
					X.SOFly = aV
					ad("SOFly")
					if ab.FlyBV then
						ab.FlyBV:Destroy()
						ab.FlyBV = nil
					end
					if ab.FlyBG then
						ab.FlyBG:Destroy()
						ab.FlyBG = nil
					end
					local aW = ai()
					if aW then
						aW.PlatformStand = _F
					end
					if aV then
						Y.SOFly = l.RenderStepped:Connect(function()
							local aX = ag()
							local h = ai()
							local aY = workspace.CurrentCamera
							if not aX or not h or not aY then
								return
							end
							if not ab.FlyBV or not ab.FlyBV.Parent then
								local bv = _iw("BodyVelocity")
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Parent = aX
								ab.FlyBV = bv
							end
							if not ab.FlyBG or not ab.FlyBG.Parent then
								local bg = _iw("BodyGyro")
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.Parent = aX
								ab.FlyBG = bg
							end
							h.PlatformStand = _T
							local aZ = _V3.zero
							if u:IsKeyDown(Enum.KeyCode.W) then
								aZ += aY.CFrame.LookVector
							end
							if u:IsKeyDown(Enum.KeyCode.S) then
								aZ -= aY.CFrame.LookVector
							end
							if u:IsKeyDown(Enum.KeyCode.D) then
								aZ += aY.CFrame.RightVector
							end
							if u:IsKeyDown(Enum.KeyCode.A) then
								aZ -= aY.CFrame.RightVector
							end
							if u:IsKeyDown(Enum.KeyCode.Space) then
								aZ += _vn(0, 1, 0)
							end
							if u:IsKeyDown(Enum.KeyCode.LeftShift) then
								aZ -= _vn(0, 1, 0)
							end
							ab.FlyBV.Velocity = aZ.Magnitude > 0 and aZ.Unit * X.SOFlySpeed or _V3.zero
							ab.FlyBG.CFrame = aY.CFrame
						end)
					end
				end,
			})
			F:BindKeybind(aU, { Default = Enum.KeyCode.Y })
			aT:AddSlider("SOFlySpeed", {
				Text = "Fly Speed",
				Default = 95,
				Min = 20,
				Max = 350,
				Decimals = 0,
				Callback = function(v)
					X.SOFlySpeed = _tn(v) or 95
				end,
			})
			local aV = aT:AddToggle("SOSpeedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(aW)
					X.SOSpeedhack = aW
					ad("SOSpeedhack")
					local aX = ai()
					if aW then
						Y.SOSpeedhack = l.Heartbeat:Connect(function()
							local h = ai()
							if h then
								h.WalkSpeed = X.SOWalkSpeed
							end
						end)
					elseif aX then
						aX.WalkSpeed = 16
					end
				end,
			})
			F:BindKeybind(aV, { Default = Enum.KeyCode.N })
			aT:AddSlider("SOWalkSpeed", {
				Text = "WalkSpeed",
				Default = 48,
				Min = 16,
				Max = 220,
				Decimals = 0,
				Callback = function(v)
					X.SOWalkSpeed = _tn(v) or 48
				end,
			})
			aT:AddToggle("SOInfJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aW)
					X.SOInfJump = aW
					ad("SOInfJump")
					if aW then
						Y.SOInfJump = u.JumpRequest:Connect(function()
							local aX = ag()
							if aX then
								aX.AssemblyLinearVelocity =
									_vn(aX.AssemblyLinearVelocity.X, X.SOJumpHeight, aX.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			local aW = aT:AddToggle("SONoclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(aX)
					X.SONoclip = aX
					ad("SONoclip")
					if aX then
						Y.SONoclip = l.Stepped:Connect(function()
							local aY = af()
							if aY then
								for _, p in _ip(aY:GetDescendants()) do
									if p:IsA("BasePart") then
										p.CanCollide = _F
									end
								end
							end
						end)
					else
						local aY = af()
						if aY then
							for _, p in _ip(aY:GetDescendants()) do
								if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
									p.CanCollide = _T
								end
							end
						end
					end
				end,
			})
			F:BindKeybind(aW, { Default = Enum.KeyCode.T })
		end
		do
			local aT = aR:AddGroupbox("Travel, NPCs & HUBER", "compass")
			aT:AddDropdown("SOTravelArea", {
				Text = "Area",
				Values = T,
				Default = "Garden",
				Callback = function(v)
					X.SOTravelArea = _ts(v or "Garden")
				end,
			})
			aT:AddButton({
				Text = "Go To Area",
				Callback = function()
					local aU = ao(X.SOTravelArea)
					if aU then
						an(aU)
					else
						F:Notify({ Title = "Travel", Description = "Area not found", Time = 3 })
					end
				end,
			})
			aT:AddDropdown("SOTravelNpc", {
				Text = "NPC",
				Values = R,
				Default = "Big Chop",
				Callback = function(v)
					X.SOTravelNpc = _ts(v or "Big Chop")
				end,
			})
			aT:AddButton({
				Text = "Go To NPC",
				Callback = function()
					local aU = ao(X.SOTravelNpc)
					if aU then
						an(aU)
					else
						F:Notify({ Title = "Travel", Description = "NPC not found nearby", Time = 3 })
					end
				end,
			})
			aT:AddDropdown("SOTravelArrow", {
				Text = "Arrow Spot",
				Values = O,
				Default = "Arrow01",
				Callback = function(v)
					X.SOTravelArrow = _ts(v or "Arrow01")
				end,
			})
			aT:AddButton({
				Text = "Go To Arrow Spot",
				Callback = function()
					local aU = workspace:FindFirstChild(X.SOTravelArrow, _T)
					if aU then
						an(aU)
					else
						F:Notify({ Title = "Arrow Spot", Description = "Spot not loaded", Time = 3 })
					end
				end,
			})
			aT:AddButton({
				Text = "Call HUBER (50 Yen)",
				Callback = function()
					ak("Call_Huber")
				end,
			})
			aT:AddToggle("SODeathReturn", {
				Text = "TP Back On Death",
				Default = _F,
				Callback = function(aU)
					X.SODeathReturn = aU
					ad("SODeathTrack")
					if aU and E then
						local function aV(aW)
							local aX = aW and aW:FindFirstChildOfClass("Humanoid")
							if aX then
								aX.Died:Connect(function()
									local r = ag(aW)
									if r then
										X.LastDeathPos = r.CFrame
									end
								end)
							end
						end
						if E.Character then
							aV(E.Character)
						end
						Y.SODeathTrack = E.CharacterAdded:Connect(function(aW)
							local r = aW:WaitForChild("HumanoidRootPart", 5)
							if X.SODeathReturn and r and X.LastDeathPos then
								_tkw(0.4)
								r.CFrame = X.LastDeathPos
							end
							aV(aW)
						end)
					end
				end,
			})
		end
		do
			local aT = aS:AddGroupbox("Visuals & Performance", "sun")
			aT:AddToggle("SOFullbright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(aU)
					X.SOFullbright = aU
					if aU then
						ab.Lighting = { Brightness = z.Brightness, FogEnd = z.FogEnd, GlobalShadows = z.GlobalShadows }
						z.Brightness = 2
						z.FogEnd = 1e6
						z.GlobalShadows = _F
					elseif ab.Lighting then
						z.Brightness = ab.Lighting.Brightness
						z.FogEnd = ab.Lighting.FogEnd
						z.GlobalShadows = ab.Lighting.GlobalShadows
						ab.Lighting = nil
					end
				end,
			})
			aT:AddToggle("SOFov", {
				Text = "Custom FOV",
				Default = _F,
				Callback = function(aU)
					X.SOFov = aU
					ad("SOFov")
					local aV = workspace.CurrentCamera
					if aU then
						if aV then
							ab.FOV = aV.FieldOfView
						end
						Y.SOFov = l.RenderStepped:Connect(function()
							local c = workspace.CurrentCamera
							if c then
								c.FieldOfView = X.SOFovValue
							end
						end)
					elseif aV and ab.FOV then
						aV.FieldOfView = ab.FOV
						ab.FOV = nil
					end
				end,
			})
			aT:AddSlider("SOFovValue", {
				Text = "FOV Value",
				Default = 75,
				Min = 50,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					X.SOFovValue = _tn(v) or 75
				end,
			})
			aT:AddToggle("SOInfZoom", {
				Text = "Infinite Zoom",
				Default = _F,
				Callback = function(aU)
					X.SOInfZoom = aU
					if E then
						if aU then
							ab.MaxZoom = E.CameraMaxZoomDistance
							E.CameraMaxZoomDistance = 1e5
						elseif ab.MaxZoom then
							E.CameraMaxZoomDistance = ab.MaxZoom
							ab.MaxZoom = nil
						end
					end
				end,
			})
			aT:AddToggle("SOPotato", {
				Text = "Potato Mode (FPS Boost)",
				Default = _F,
				Callback = function(aU)
					X.SOPotato = aU
					if aU then
						z.GlobalShadows = _F
						for _, aV in _ip(workspace:GetDescendants()) do
							if aV:IsA("ParticleEmitter") or aV:IsA("Trail") or aV:IsA("Beam") then
								aV.Enabled = _F
							end
						end
					else
						z.GlobalShadows = _T
					end
				end,
			})
			aT:AddToggle("SONo3D", {
				Text = "Disable 3D Rendering",
				Default = _F,
				Callback = function(aU)
					X.SONo3D = aU
					_pc(function()
						l:Set3dRenderingEnabled(not aU)
					end)
				end,
			})
		end
		do
			local aT = aS:AddGroupbox("Safety & Server", "shield-check")
			aT:AddToggle("SONearbyAlert", {
				Text = "Nearby Player Alert",
				Default = _F,
				Callback = function(aU)
					if aU then
						local aV = 0
						ae("SONearbyAlert", 1.0, function()
							local aW = ag()
							if not aW then
								return
							end
							for _, aX in _ip(e:GetPlayers()) do
								if aX ~= E and aX.Character then
									local r = aX.Character:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - aW.Position).Magnitude <= X.SONearbyRange then
										if os.clock() - aV > 8 then
											aV = os.clock()
											F:Notify({ Title = "Nearby Alert", Description = aX.Name .. " is nearby", Time = 3 })
										end
										break
									end
								end
							end
						end)
					else
						X.SONearbyAlert = _F
						ad("SONearbyAlert")
					end
				end,
			})
			aT:AddSlider("SONearbyRange", {
				Text = "Nearby Range",
				Default = 180,
				Min = 40,
				Max = 600,
				Decimals = 0,
				Callback = function(v)
					X.SONearbyRange = _tn(v) or 180
				end,
			})
			aT:AddToggle("SOAntiVoid", {
				Text = "Anti Void",
				Default = _F,
				Callback = function(aU)
					X.SOAntiVoid = aU
					if aU then
						if not ab.VoidFloor then
							local p = _iw("Part")
							p.Name = "ZeroSO_VoidFloor"
							p.Anchored = _T
							p.CanCollide = _T
							p.Transparency = 1
							p.Size = _vn(4096, 4, 4096)
							p.Position = _vn(0, -140, 0)
							p.Parent = workspace
							ab.VoidFloor = p
						end
					elseif ab.VoidFloor then
						ab.VoidFloor:Destroy()
						ab.VoidFloor = nil
					end
				end,
			})
			aT:AddToggle("SOAntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aU)
					X.SOAntiAfk = aU
					ad("SOAntiAfk")
					if aU and E and E.Idled then
						Y.SOAntiAfk = E.Idled:Connect(function()
							ac("AntiAfk", function()
								A:CaptureController()
								A:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aT:AddToggle("InstantPrompts", {
				Text = "Instant ProximityPrompts",
				Default = _F,
				Callback = function(aU)
					X.InstantPrompts = aU
					ad("InstantPrompts")
					if aU then
						Y.InstantPrompts = w.PromptButtonHoldBegan:Connect(function(aV)
							al(aV)
						end)
					end
				end,
			})
			aT:AddDropdown("HopTo", {
				Text = "Hop To",
				Values = { "Smallest", "Fullest", "Lowest Ping" },
				Default = "Smallest",
				Callback = function(v)
					X.HopTo = _ts(v or "Smallest")
				end,
			})
			aT:AddInput("SOJobId", {
				Text = "Job ID",
				Placeholder = "Paste a Job ID",
				Callback = function(v)
					X.SOJobId = _ts(v or "")
				end,
			})
			aT:AddButton({
				Text = "Join Job ID",
				Callback = function()
					if #X.SOJobId > 8 then
						x:TeleportToPlaceInstance(game.PlaceId, X.SOJobId, E)
					else
						F:Notify({ Title = "Join Job ID", Description = "Enter a valid Job ID first", Time = 3 })
					end
				end,
			})
			aT:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					ac("Rejoin", function()
						x:TeleportToPlaceInstance(game.PlaceId, game.JobId, E)
					end)
				end,
			})
			aT:AddButton({
				Text = "Server Hop",
				Callback = function()
					az(X.HopTo)
				end,
			})
		end
		F:OnUnload(function()
			for k in _pr(X) do
				if type(X[k]) == "boolean" then
					X[k] = _F
				end
			end
			for aT in _pr(Y) do
				ad(aT)
			end
			for aT in _pr(aa) do
				at(aT)
			end
			if ab.FlyBV then
				ab.FlyBV:Destroy()
				ab.FlyBV = nil
			end
			if ab.FlyBG then
				ab.FlyBG:Destroy()
				ab.FlyBG = nil
			end
			if ab.VoidFloor then
				ab.VoidFloor:Destroy()
				ab.VoidFloor = nil
			end
			local h = ai()
			if h then
				h.PlatformStand = _F
				h.WalkSpeed = 16
			end
			local aT = workspace.CurrentCamera
			if aT and ab.FOV then
				aT.FieldOfView = ab.FOV
				ab.FOV = nil
			end
			if E and ab.MaxZoom then
				E.CameraMaxZoomDistance = ab.MaxZoom
				ab.MaxZoom = nil
			end
			if ab.Lighting then
				z.Brightness = ab.Lighting.Brightness
				z.FogEnd = ab.Lighting.FogEnd
				z.GlobalShadows = ab.Lighting.GlobalShadows
				ab.Lighting = nil
			end
			_pc(function()
				l:Set3dRenderingEnabled(_T)
			end)
		end)
		local S =
			{ Unloaded = _F, Connections = Y, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = X }
		local function aT(aU, aV)
			if type(X) == "table" and X[aU] ~= nil then
				return X[aU]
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
			Window = aC,
			Tabs = aB,
			S = S,
			safeCall = ac,
			getFlag = aT,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			TweenService = o,
			UserInputService = u,
			ProximityPromptService = w,
			TeleportService = x,
			HttpService = y,
			Lighting = z,
			VirtualUser = A,
			VirtualInputManager = B,
			LocalPlayer = E,
			KNOWN_BOSSES = H,
			RAID_LIST = J,
			BOUNTY_KINDS = K,
			ITEM_LIST = L,
			SEED_GRADES = N,
			ARROW_SPOTS = O,
			NPC_NAMES = R,
			AREA_NAMES = T,
			STAND_LIST = V,
			PROMO_CODES = W,
			State = X,
			Connections = Y,
			WarnedTags = Z,
			EspObjects = aa,
			SavedOriginals = ab,
			clearConnection = ad,
			startWorkerLoop = ae,
			getCharacter = af,
			getRoot = ag,
			getHumanoid = ai,
			findRemote = aj,
			fireRemote = ak,
			firePrompt = al,
			pressKey = am,
			teleportTo = an,
			findInWorkspace = ao,
			collectFightableMobs = ap,
			getOffsetCFrame = aq,
			performCombatCycle = ar,
			setStatus = as,
			clearEspEntry = at,
			clearEspPrefix = au,
			upsertEsp = aw,
			getPlayerNames = ax,
			isWhitelisted = ay,
			serverHop = az,
			findNearestMob = aA,
			MainCategory = aD,
			FarmTab = aE,
			FarmMobsSub = aF,
			FarmQuestsSub = aG,
			FarmItemsSub = aH,
			FarmPrioritySub = aI,
			RaidsTab = aJ,
			RaidsSub = aK,
			BountiesSub = aL,
			GardenTab = aM,
			CombatCategory = aN,
			CombatTab = aO,
			EspTab = aP,
			MiscCategory = aQ,
			TravelTab = aR,
			ServerTab = aS,
		}
		do
			local aV = (function()
				return function(aW)
					assert(type(aW) == "table", "[STAND_OUT:01] ctx table required")
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S or {}
					local a0 = aW.State or (S and S.State) or {}
					local a1 = aW.Connections or (S and S.Connections) or {}
					local a2 = aW.WarnedTags or {}
					local a3 = aW.SavedOriginals or {}
					local a4 = aW.EspObjects or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Framework = S.Framework or {}
					local a5 = aW.CLEAN_SLUG or "STAND_OUT"
					local function a6(a7, a8, a9, a_)
						if aX and type(aX.Notify) == "function" then
							_pc(function()
								aX:Notify({
									Title = _ts(a7 or "STAND OUT"),
									Description = _ts(a8 or ""),
									Time = _tn(a9) or 3,
									Type = a_,
								})
							end)
						end
					end
					local a7 = aW.safeCall
						or function(a8, fn, ...)
							local ok, a9 = _pc(fn, ...)
							if not ok and not a2[a8] then
								a2[a8] = _T
								a6("Runtime Notice", _ts(a8) .. ": " .. _ts(a9), 3, "Warning")
							end
							return ok, a9
						end
					local a8 = aW.getFlag
						or function(a9, a_)
							if type(a0) == "table" and a0[a9] ~= nil then
								return a0[a9]
							end
							if aX and type(aX.Flags) == "table" and aX.Flags[a9] ~= nil then
								return aX.Flags[a9]
							end
							if aX and type(aX.Options) == "table" and type(aX.Options[a9]) == "table" then
								if aX.Options[a9].Value ~= nil then
									return aX.Options[a9].Value
								end
							end
							if aX and type(aX.Toggles) == "table" and type(aX.Toggles[a9]) == "table" then
								if aX.Toggles[a9].Value ~= nil then
									return aX.Toggles[a9].Value
								end
							end
							return a_
						end
					local a9 = aW.clearConnection
						or function(a_)
							local ba = a1[a_]
							if ba then
								if
									_tf(ba) == "RBXScriptConnection"
									or (type(ba) == "table" and type(ba.Disconnect) == "function")
								then
									_pc(function()
										ba:Disconnect()
									end)
								end
								a1[a_] = nil
							end
						end
					local function a_(ba)
						local bc = _rg(_G, ba)
						if bc ~= nil then
							return bc
						end
						local bd = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(bd) == "function" then
							local be, bf = _pc(bd)
							if be and type(bf) == "table" then
								local bh = _rg(bf, ba)
								if bh ~= nil then
									return bh
								end
							end
						end
						return nil
					end
					local function ba(bc)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, bd = _pc(game.GetService, game, bc)
						if ok and bd ~= nil then
							local be = a_("cloneref")
							if type(be) == "function" and _tf(bd) == "Instance" then
								local bf, bh = _pc(be, bd)
								if bf and bh ~= nil then
									return bh
								end
							end
							return bd
						end
						return nil
					end
					local bc = aW.Players or ba("Players")
					local bd = aW.ReplicatedStorage or ba("ReplicatedStorage")
					local be = aW.RunService or ba("RunService")
					local bf = aW.TweenService or ba("TweenService")
					local bh = aW.UserInputService or ba("UserInputService")
					local bi = aW.ProximityPromptService or ba("ProximityPromptService")
					local bj = aW.TeleportService or ba("TeleportService")
					local bk = aW.HttpService or ba("HttpService")
					local bl = aW.Lighting or ba("Lighting")
					local bm = aW.VirtualUser or ba("VirtualUser")
					local bn = aW.VirtualInputManager or ba("VirtualInputManager")
					local bo = ba("GuiService")
					local bq = ba("MarketplaceService")
					local bs = ba("TextService")
					local bt = ba("CoreGui")
					local bu = ba("Stats")
					local bw = ba("TextChatService")
					local bx = aW.LocalPlayer or (bc and bc.LocalPlayer) or nil
					local by = aW.RemotesExt or {}
					local bz = aW.HooksExt or {}
					local bA = aW.FrameworkExt or aW.Framework or {}
					aW.RemotesExt = by
					aW.HooksExt = bz
					aW.FrameworkExt = bA
					aW.Framework = bA
					aW.Hooks = bz
					by.Cache = by.Cache or {}
					by.Listeners = by.Listeners or {}
					by.ModuleCache = by.ModuleCache or {}
					bz.State = bz.State or S.Hooks
					bA.Exec = bA.Exec or {}
					bA.Maid = bA.Maid or {}
					bA.Files = bA.Files or {}
					bA.Assets = bA.Assets or {}
					bA.Registry = bA.Registry or {}
					bA.Scheduler = bA.Scheduler or {}
					bA.Util = bA.Util or {}
					bA.UI = bA.UI or {}
					bA.Server = bA.Server or {}
					bA.Movement = bA.Movement or {}
					bA.ESP = bA.ESP or {}
					local bB = {}
					local function bC(bD, bE)
						if not bE then
							return nil
						end
						if type(bD) == "string" and #bD > 0 then
							a9(bD)
							a1[bD] = bE
						end
						_tin(bB, bE)
						return bE
					end
					local function bD(bE)
						if not aX or type(bE) ~= "string" or #bE == 0 then
							return _F
						end
						local bF = aX.Options
						local bG = aX.Toggles
						if bF and bF[bE] ~= nil then
							return _F
						end
						if bG and bG[bE] ~= nil then
							return _F
						end
						return _T
					end
					local bE = {}
					local function bF(bG, bH)
						if not aX or type(bG) ~= "string" or bE[bG] then
							return _F
						end
						local bI = (aX.Options and aX.Options[bG]) or (aX.Toggles and aX.Toggles[bG])
						if type(bI) ~= "table" or type(bI.SetValue) ~= "function" then
							return _F
						end
						if bI.Value ~= bH then
							bE[bG] = _T
							local ok = _pc(bI.SetValue, bI, bH)
							bE[bG] = nil
							return ok
						end
						return _T
					end
					bA.notify = a6
					bA.canAddFlag = bD
					bA.safeSetValue = bF
					bA.trackConn = bC
					do
						local bG = bA.Exec
						local bH = bA.Maid
						local bI = bA.Files
						local bJ = bA.Assets
						local bK = {
							"hookmetamethod",
							"hookfunction",
							"replaceclosure",
							"restorefunction",
							"getnamecallmethod",
							"setnamecallmethod",
							"newcclosure",
							"checkcaller",
							"islclosure",
							"iscclosure",
							"getconnections",
							"firesignal",
							"replicatesignal",
							"firetouchinterest",
							"fireproximityprompt",
							"fireclickdetector",
							"getgc",
							"filtergc",
							"getrawmetatable",
							"setrawmetatable",
							"setreadonly",
							"isreadonly",
							"gethiddenproperty",
							"sethiddenproperty",
							"getthreadidentity",
							"setthreadidentity",
							"getidentity",
							"setidentity",
							"getcallingscript",
							"cloneref",
							"gethui",
							"getgenv",
							"getrenv",
							"getsenv",
							"isfile",
							"readfile",
							"writefile",
							"appendfile",
							"delfile",
							"listfiles",
							"isfolder",
							"makefolder",
							"getcustomasset",
							"getsynasset",
							"loadstring",
							"queue_on_teleport",
							"queueonteleport",
							"setclipboard",
							"toclipboard",
							"getclipboard",
							"setfpscap",
							"mousemoverel",
							"request",
							"http_request",
							"identifyexecutor",
							"getexecutorname",
							"Drawing",
							"decompile",
						}
						for _, bL in _ip(bK) do
							bG[bL] = a_(bL)
						end
						local bL = a_("syn")
						local bM = a_("http")
						local bN = a_("fluxus")
						if type(bG.hookfunction) ~= "function" and type(bG.replaceclosure) == "function" then
							bG.hookfunction = bG.replaceclosure
						end
						if type(bG.setclipboard) ~= "function" and type(bG.toclipboard) == "function" then
							bG.setclipboard = bG.toclipboard
						end
						if type(bG.getcustomasset) ~= "function" and type(bG.getsynasset) == "function" then
							bG.getcustomasset = bG.getsynasset
						end
						if type(bG.getthreadidentity) ~= "function" and type(bG.getidentity) == "function" then
							bG.getthreadidentity = bG.getidentity
						end
						if type(bG.setthreadidentity) ~= "function" then
							bG.setthreadidentity = bG.setidentity or a_("set_thread_identity") or a_("setthreadcontext")
						end
						if type(bG.queue_on_teleport) ~= "function" then
							bG.queue_on_teleport = bG.queueonteleport
								or (type(bL) == "table" and _rg(bL, "queue_on_teleport"))
						end
						if type(bG.request) ~= "function" then
							bG.request = bG.http_request
								or (type(bL) == "table" and _rg(bL, "request"))
								or (type(bM) == "table" and _rg(bM, "request"))
								or (type(bN) == "table" and _rg(bN, "request"))
						end
						bG.getinfo = (type(debug) == "table" and type(debug.getinfo) == "function" and debug.getinfo)
							or a_("getinfo")
						bG.getconstants = (
							type(debug) == "table"
							and type(debug.getconstants) == "function"
							and debug.getconstants
						) or a_("getconstants")
						bG.getupvalues = (
							type(debug) == "table"
							and type(debug.getupvalues) == "function"
							and debug.getupvalues
						) or a_("getupvalues")
						function bG.resolve(bO)
							if bG[bO] ~= nil then
								return bG[bO]
							end
							local bP = a_(bO)
							bG[bO] = bP
							return bP
						end
						function bG.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							local bO = a_("tick")
							if type(bO) == "function" then
								local ok, t = _pc(bO)
								if ok and type(t) == "number" then
									return t
								end
							end
							return 0
						end
						function bG.getGenvTable()
							local fn = bG.getgenv
							if type(fn) == "function" then
								local ok, bO = _pc(fn)
								if ok and type(bO) == "table" then
									return bO
								end
							end
							return _G
						end
						function bG.clonerefSafe(bO)
							if _tf(bO) ~= "Instance" then
								return bO
							end
							if type(bG.cloneref) == "function" then
								local ok, bP = _pc(bG.cloneref, bO)
								if ok and _tf(bP) == "Instance" then
									return bP
								end
							end
							return bO
						end
						function bG.getGuiParent()
							if type(bG.gethui) == "function" then
								local ok, bO = _pc(bG.gethui)
								if ok and _tf(bO) == "Instance" then
									return bO
								end
							end
							if bt then
								return bt
							end
							if bx then
								local bO, pg = _pc(function()
									return bx:FindFirstChildOfClass("PlayerGui")
								end)
								if bO and pg then
									return pg
								end
							end
							return nil
						end
						function bG.getExecutorName()
							if type(bG.identifyexecutor) == "function" then
								local ok, bO, bP = _pc(bG.identifyexecutor)
								if ok and type(bO) == "string" and #bO > 0 then
									if type(bP) == "string" and #bP > 0 then
										return bO .. " " .. bP
									end
									return bO
								end
							end
							if type(bG.getexecutorname) == "function" then
								local ok, bO = _pc(bG.getexecutorname)
								if ok and type(bO) == "string" and #bO > 0 then
									return bO
								end
							end
							return "Unknown Executor"
						end
						function bG.withThreadIdentity(bO, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local bP = nil
							if type(bG.getthreadidentity) == "function" then
								local bQ, bR = _pc(bG.getthreadidentity)
								if bQ then
									bP = bR
								end
							end
							if type(bG.setthreadidentity) == "function" and type(bO) == "number" then
								_pc(bG.setthreadidentity, bO)
							end
							local bQ = table.pack(_pc(fn, ...))
							if type(bG.setthreadidentity) == "function" and bP ~= nil then
								_pc(bG.setthreadidentity, bP)
							end
							return table.unpack(bQ, 1, bQ.n)
						end
						function bG.asGame(fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return bG.withThreadIdentity(2, fn, ...)
						end
						function bG.pressKey(bO, bP)
							if not bn or type(bn.SendKeyEvent) ~= "function" then
								return _F
							end
							local ok = _pc(function()
								bn:SendKeyEvent(_T, bO, _F, game)
								local bQ = _tn(bP)
								if bQ and bQ > 0 then
									_tkw(bQ)
								end
								bn:SendKeyEvent(_F, bO, _F, game)
							end)
							return ok
						end
						function bG.clickButton1(bO)
							if bm then
								local ok = _pc(function()
									bm:CaptureController()
									if
										bO
										and bO > 0
										and type(bm.Button1Down) == "function"
										and type(bm.Button1Up) == "function"
									then
										bm:Button1Down(_v2(0, 0))
										_tkw(bO)
										bm:Button1Up(_v2(0, 0))
									elseif type(bm.ClickButton1) == "function" then
										bm:ClickButton1(_v2(0, 0))
									end
								end)
								if ok then
									return _T
								end
							end
							if bn and type(bn.SendMouseButtonEvent) == "function" then
								local ok = _pc(function()
									bn:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
									if bO and bO > 0 then
										_tkw(bO)
									end
									bn:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
								end)
								return ok
							end
							return _F
						end
						function bG.copyToClipboard(bO, bP)
							if type(bG.setclipboard) ~= "function" then
								a6(bP or "Clipboard", "Executor missing setclipboard", 3, "Error")
								return _F
							end
							local ok = _pc(bG.setclipboard, _ts(bO or ""))
							if ok then
								a6(bP or "Clipboard", "Copied to clipboard", 2, "Success")
							else
								a6(bP or "Clipboard", "Couldn't copy text", 2, "Error")
							end
							return ok
						end
						function bG.getMemoryUsageMb()
							if bu and type(bu.GetTotalMemoryUsageMb) == "function" then
								local ok, mb = _pc(bu.GetTotalMemoryUsageMb, bu)
								if ok and type(mb) == "number" then
									return _mf(mb * 10 + 0.5) / 10
								end
							end
							return nil
						end
						function bG.httpGetRaw(bO)
							if type(bO) ~= "string" or #bO == 0 then
								return _F, nil
							end
							if type(bG.request) == "function" then
								local bP, bQ = _pc(bG.request, { Url = bO, Method = "GET" })
								if
									bP
									and type(bQ) == "table"
									and _tn(bQ.StatusCode) == 200
									and type(bQ.Body) == "string"
								then
									return _T, bQ.Body
								end
							end
							if game and type(game.HttpGet) == "function" then
								local bP, bQ = _pc(game.HttpGet, game, bO)
								if bP and type(bQ) == "string" then
									return _T, bQ
								end
							end
							return _F, nil
						end
						function bG.httpGetJson(bO)
							local ok, bP = bG.httpGetRaw(bO)
							if not ok or type(bP) ~= "string" or not bk then
								return _F, nil
							end
							local bQ, bR = _pc(bk.JSONDecode, bk, bP)
							if bQ and type(bR) == "table" then
								return _T, bR
							end
							return _F, nil
						end
						function bG.httpPostJson(bO, bP, bQ)
							if type(bO) ~= "string" or type(bG.request) ~= "function" or not bk then
								return _F, nil
							end
							local bR, bS = _pc(bk.JSONEncode, bk, bP)
							if not bR or type(bS) ~= "string" then
								return _F, nil
							end
							local bT = { ["Content-Type"] = "application/json" }
							if type(bQ) == "table" then
								for k, v in _pr(bQ) do
									bT[k] = v
								end
							end
							local bU, bV = _pc(bG.request, { Url = bO, Method = "POST", Headers = bT, Body = bS })
							if bU and type(bV) == "table" then
								local bW = _tn(bV.StatusCode) or 0
								if bW >= 200 and bW < 300 then
									if type(bV.Body) == "string" and #bV.Body > 0 then
										local bX, bY = _pc(bk.JSONDecode, bk, bV.Body)
										if bX then
											return _T, bY
										end
									end
									return _T, bV.Body
								end
							end
							return _F, bV
						end
						function bG.getCompatibilityReport()
							local bO = {
								{ name = "writefile", fn = bG.writefile },
								{ name = "readfile", fn = bG.readfile },
								{ name = "isfile", fn = bG.isfile },
								{ name = "makefolder", fn = bG.makefolder },
								{ name = "isfolder", fn = bG.isfolder },
								{ name = "delfile", fn = bG.delfile },
								{ name = "listfiles", fn = bG.listfiles },
								{ name = "getcustomasset", fn = bG.getcustomasset },
								{ name = "loadstring", fn = bG.loadstring },
								{ name = "hookmetamethod", fn = bG.hookmetamethod },
								{ name = "hookfunction", fn = bG.hookfunction },
								{ name = "getnamecallmethod", fn = bG.getnamecallmethod },
								{ name = "newcclosure", fn = bG.newcclosure },
								{ name = "checkcaller", fn = bG.checkcaller },
								{ name = "getconnections", fn = bG.getconnections },
								{ name = "getgc", fn = bG.getgc },
								{ name = "filtergc", fn = bG.filtergc },
								{ name = "cloneref", fn = bG.cloneref },
								{ name = "gethui", fn = bG.gethui },
								{ name = "setclipboard", fn = bG.setclipboard },
								{ name = "fireproximityprompt", fn = bG.fireproximityprompt },
								{ name = "firetouchinterest", fn = bG.firetouchinterest },
								{ name = "fireclickdetector", fn = bG.fireclickdetector },
								{ name = "request", fn = bG.request },
							}
							local bP = 0
							local bQ = {}
							local bR = {}
							for _, bS in _ip(bO) do
								local ok = type(bS.fn) == "function"
								bR[bS.name] = ok
								if ok then
									bP += 1
								else
									_tin(bQ, bS.name)
								end
							end
							local bS = #bO
							local bT = _mf((bP / _mx(1, bS)) * 100 + 0.5)
							return {
								executor = bG.getExecutorName(),
								supported = bP,
								total = bS,
								percent = bT,
								missing = bQ,
								details = bR,
								summary = _sf("%s — %d/%d (%d%%) supported", bG.getExecutorName(), bP, bS, bT),
							}
						end
						local bO = {}
						bO.__index = bO
						local function bP(bQ)
							if bQ == nil then
								return
							end
							local bR = _tf(bQ)
							if bR == "function" then
								_pc(bQ)
							elseif bR == "thread" then
								_pc(task.cancel, bQ)
							elseif bR == "RBXScriptConnection" then
								_pc(bQ.Disconnect, bQ)
							elseif type(bQ) == "table" then
								if type(bQ.Destroy) == "function" then
									_pc(bQ.Destroy, bQ)
								elseif type(bQ.destroy) == "function" then
									_pc(bQ.destroy, bQ)
								elseif type(bQ.Disconnect) == "function" then
									_pc(bQ.Disconnect, bQ)
								elseif type(bQ.disconnect) == "function" then
									_pc(bQ.disconnect, bQ)
								elseif type(bQ.Clean) == "function" then
									_pc(bQ.Clean, bQ)
								end
							elseif bR == "Instance" then
								_pc(bQ.Destroy, bQ)
							end
						end
						function bH.new()
							return _sm({ _tasks = {}, _keyed = {} }, bO)
						end
						function bO:Give(bQ, bR)
							if bQ == nil then
								return nil
							end
							if bR ~= nil then
								self:Drop(bR)
								self._keyed[bR] = bQ
							else
								_tin(self._tasks, bQ)
							end
							return bQ
						end
						function bO:GiveTask(bQ)
							return self:Give(bQ, nil)
						end
						function bO:Drop(bQ)
							if bQ == nil then
								return
							end
							local bR = self._keyed[bQ]
							if bR ~= nil then
								self._keyed[bQ] = nil
								bP(bR)
							end
						end
						function bO:_RemoveTask(bQ)
							for i = #self._tasks, 1, -1 do
								if self._tasks[i] == bQ then
									_trm(self._tasks, i)
								end
							end
							for k, v in _pr(self._keyed) do
								if v == bQ then
									self._keyed[k] = nil
								end
							end
						end
						function bO:GivePromise(bQ)
							if bQ and type(bQ.finally) == "function" then
								local bR = bQ:finally(function(...)
									self:_RemoveTask(bQ)
									return ...
								end)
								self:Give(bQ)
								return bR
							end
							return bQ
						end
						function bO:DoCleaning()
							for i = #self._tasks, 1, -1 do
								local bQ = self._tasks[i]
								self._tasks[i] = nil
								bP(bQ)
							end
							local bQ = {}
							for k in _pr(self._keyed) do
								_tin(bQ, k)
							end
							for _, k in _ip(bQ) do
								local bR = self._keyed[k]
								self._keyed[k] = nil
								bP(bR)
							end
						end
						bO.Clean = bO.DoCleaning
						bO.Destroy = bO.DoCleaning
						local bQ = "KatalystHub"
						local bR = bQ .. "/StandOut"
						local bS = bR .. "/ParryBuilder"
						local bT = bR .. "/configs"
						local bU = bR .. "/assets"
						bI.Paths = {
							Root = bQ,
							Game = bR,
							Parry = bS,
							Configs = bT,
							Assets = bU,
							SilentFlag = bS .. "/silent.dat",
							HopResume = bR .. "/hop_resume_at.txt",
							RejoinSpot = bR .. "/rejoin_spot.json",
							Layout = bR .. "/layout.json",
							Stats = bR .. "/session_stats.json",
						}
						function bI.ensureFolders()
							if type(bG.makefolder) ~= "function" then
								return _F
							end
							local bV = bG.isfolder
							for _, bW in _ip({ bQ, bR, bS, bT, bU }) do
								local bX = _F
								if type(bV) == "function" then
									local bY, bZ = _pc(bV, bW)
									bX = bY and bZ == _T
								end
								if not bX then
									_pc(bG.makefolder, bW)
								end
							end
							return _T
						end
						function bI.readText(bV)
							if type(bG.readfile) ~= "function" or type(bV) ~= "string" then
								return nil
							end
							if type(bG.isfile) == "function" then
								local bW, bX = _pc(bG.isfile, bV)
								if not bW or not bX then
									return nil
								end
							end
							local bW, bX = _pc(bG.readfile, bV)
							if bW and type(bX) == "string" then
								return bX
							end
							return nil
						end
						function bI.writeText(bV, bW)
							if type(bG.writefile) ~= "function" or type(bV) ~= "string" then
								return _F
							end
							bI.ensureFolders()
							local ok = _pc(bG.writefile, bV, _ts(bW or ""))
							return ok
						end
						function bI.readJson(bV, bW)
							local bX = bI.readText(bV)
							if not bX or #bX == 0 or not bk then
								return bW
							end
							local bY, bZ = _pc(bk.JSONDecode, bk, bX)
							if bY and type(bZ) == "table" then
								return bZ
							end
							return bW
						end
						function bI.writeJson(bV, bW)
							if not bk or type(bW) ~= "table" then
								return _F
							end
							local bX, bY = _pc(bk.JSONEncode, bk, bW)
							if not bX or type(bY) ~= "string" then
								return _F
							end
							return bI.writeText(bV, bY)
						end
						function bI.listConfigs()
							local bV = {}
							if type(bG.listfiles) ~= "function" then
								return bV
							end
							bI.ensureFolders()
							local bW, bX = _pc(bG.listfiles, bT)
							if not bW or type(bX) ~= "table" then
								return bV
							end
							for _, bY in _ip(bX) do
								local bZ = _ts(bY):match("([^/\\]+)%.json$")
								if bZ and bZ ~= "_share" then
									_tin(bV, bZ)
								end
							end
							table.sort(bV)
							return bV
						end
						function bI.readLayout()
							return bI.readJson(bI.Paths.Layout, {})
						end
						function bI.saveLayout(bV)
							return bI.writeJson(bI.Paths.Layout, type(bV) == "table" and bV or {})
						end
						function bJ.loadImage(bV, bW)
							if type(bV) ~= "string" or #bV == 0 then
								return nil
							end
							if bV:sub(1, 13) == "rbxassetid://" or bV:sub(1, 11) == "rbxthumb://" then
								return bV
							end
							if type(bG.getcustomasset) ~= "function" then
								return nil
							end
							bI.ensureFolders()
							local bX = _ts(bW or "img"):gsub("[^%w_%-]", "_")
							local bY = bV:match("%.jpe?g") and "jpg" or "png"
							local bZ = bU .. "/" .. bX .. "." .. bY
							local b0 = _F
							if type(bG.isfile) == "function" then
								local b1, ex = _pc(bG.isfile, bZ)
								b0 = b1 and ex == _T
							end
							if not b0 then
								local ok, b1 = bG.httpGetRaw(bV)
								if not ok or type(b1) ~= "string" or #b1 == 0 then
									return nil
								end
								if not bI.writeText(bZ, b1) then
									return nil
								end
							end
							local b1, b2 = _pc(bG.getcustomasset, bZ)
							if b1 and type(b2) == "string" and #b2 > 0 then
								return b2
							end
							return nil
						end
					end
					do
						local bG = bA.Registry
						local bH = bA.Scheduler
						local bI = bA.Util
						local UI = bA.UI
						local bJ = bA.Exec
						local bK = bA.Files
						local bL = newproxy and newproxy(_F) or { __sentinel = "loading" }
						local bM = newproxy and newproxy(_F) or { __sentinel = "nil" }
						bG.Cache = bG.Cache or {}
						bG.Loaders = bG.Loaders or {}
						bG.Fallback = bG.Fallback or nil
						bG.SharedEnv = bG.SharedEnv or {}
						function bG.register(bN, bO)
							if type(bN) ~= "string" or type(bO) ~= "function" then
								return _F
							end
							bG.Loaders[bN] = bO
							return _T
						end
						function bG.has(bN)
							return bG.Loaders[bN] ~= nil or bG.Cache[bN] ~= nil
						end
						function bG.require(bN)
							local bO = bG.Cache[bN]
							if bO ~= nil then
								if bO == bL or bO == bM then
									return nil
								end
								return bO
							end
							local bP = bG.Loaders[bN]
							if not bP then
								if type(bG.Fallback) == "function" then
									return bG.Fallback(bN)
								end
								local bQ = type(bN) == "string" and ('"' .. bN .. '"') or _ts(bN)
								error("Tried to require " .. bQ .. ", but no such module has been registered")
							end
							bG.Cache[bN] = bL
							local bQ = bP(bG.require, bG.Cache, bG.SharedEnv, bG.Loaders)
							bG.Cache[bN] = (bQ ~= nil) and bQ or bM
							return bQ
						end
						function bG.requireGameModule(bN)
							local bO = bd
							if type(bN) == "string" then
								if bN:sub(1, 13) == "PlayerScripts" and bx then
									bO = bx:FindFirstChild("PlayerScripts")
									bN = bN:gsub("^PlayerScripts%.?", "")
								elseif bN:sub(1, 17) == "ReplicatedStorage" then
									bN = bN:gsub("^ReplicatedStorage%.?", "")
								end
								for bP in string.gmatch(bN, "[^%.]+") do
									bO = bO and bO:FindFirstChild(bP)
								end
							elseif type(bN) == "table" then
								for _, bP in _ip(bN) do
									bO = bO and bO:FindFirstChild(bP)
								end
							elseif _tf(bN) == "Instance" then
								bO = bN
							end
							if bO and _tf(bO) == "Instance" and bO:IsA("ModuleScript") then
								local ok, bP = _pc(require, bO)
								if ok then
									return bP
								end
							end
							return nil
						end
						bG.register("core.services", function()
							return {
								Players = bc,
								ReplicatedStorage = bd,
								RunService = be,
								TweenService = bf,
								UserInputService = bh,
								ProximityPromptService = bi,
								TeleportService = bj,
								HttpService = bk,
								Lighting = bl,
								VirtualUser = bm,
								VirtualInputManager = bn,
								GuiService = bo,
								MarketplaceService = bq,
								Stats = bu,
								LocalPlayer = bx,
							}
						end)
						bG.register("game.places", function()
							return {
								find = function(bN, bO)
									if _tf(bN) ~= "Instance" or type(bO) ~= "string" then
										return nil
									end
									return bN:FindFirstChild(bO) or bN:FindFirstChild(bO, _T)
								end,
								gameFolder = function()
									return workspace and workspace:FindFirstChild("Game") or nil
								end,
							}
						end)
						bG.register("core.remotes", function()
							return by
						end)
						bG.register("core.heap", function()
							return {
								findTables = function(bN)
									return bz.findGCTablesByKeys(bN)
								end,
								find = function(bN)
									return bz.findGCFunctionsByConstants(bN)
								end,
							}
						end)
						bG.register("core.util", function()
							return bI
						end)
						bH.Jobs = bH.Jobs or {}
						bH.NextDue = bH.NextDue or 0
						function bH.every(bN, bO, fn, bP)
							if type(bN) ~= "string" or type(fn) ~= "function" then
								return _F
							end
							local bQ = bJ.now()
							bH.Jobs[bN] = {
								every = _mx(0.016, _tn(bO) or 0.1),
								due = bQ + (_tn(bP) or 0),
								fn = fn,
								busy = _F,
								notifiedErr = _F,
							}
							bH.NextDue = 0
							return _T
						end
						function bH.stop(bN)
							if type(bN) == "string" then
								bH.Jobs[bN] = nil
							end
						end
						function bH.has(bN)
							return bH.Jobs[bN] ~= nil
						end
						function bH.step(dt)
							local bN = bJ.now()
							if bN < (bH.NextDue or 0) then
								return
							end
							local bO = math.huge
							for bP, bQ in _pr(bH.Jobs) do
								if bQ.due <= bN and not bQ.busy then
									bQ.due = bN + bQ.every
									bQ.busy = _T
									local ok, bR = _pc(bQ.fn, dt)
									bQ.busy = _F
									if not ok and not bQ.notifiedErr then
										bQ.notifiedErr = _T
										a6("Scheduler", "Job " .. _ts(bP) .. ": " .. _ts(bR), 3, "Warning")
									end
								end
								if bQ.due < bO then
									bO = bQ.due
								end
							end
							bH.NextDue = bO
						end
						function bH.shutdown()
							table.clear(bH.Jobs)
							bH.NextDue = 0
						end
						local bN = { mod = 7919, mul = 137, seed = 42, inc = 19, step = 1 }
						function bI.nextRandom(bO, bP)
							local lo = _mf(_tn(bO) or 1)
							local hi = _mf(_tn(bP) or lo)
							if hi < lo then
								lo, hi = hi, lo
							end
							local bQ = bN.mul * bN.seed + bN.inc
							local bR = (bQ % bN.mod) + bN.step
							bN.step += 1
							bN.seed = bR
							bN.inc = ((bQ % 4859) * bN.mod) % 5781
							local bS = _mx(1, hi - lo + 1)
							return lo + (bR % bS)
						end
						function bI.formatDuration(bO)
							local s = _mx(0, _mf(_tn(bO) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						function bI.stripRichText(bO)
							if type(bO) ~= "string" then
								return ""
							end
							local bP = bO:gsub("<[^>]->", "")
							return bP:match("^%s*(.-)%s*$") or ""
						end
						function bI.toSet(bO)
							if type(bO) ~= "table" then
								if bO ~= nil then
									return { [bO] = _T }
								end
								return {}
							end
							local bP = {}
							for k, v in _pr(bO) do
								if type(k) == "number" then
									if v ~= nil then
										bP[v] = _T
									end
								elseif v then
									bP[k] = _T
								end
							end
							return bP
						end
						function bI.waitUntil(bO, bP, bQ, bR)
							if type(bO) ~= "function" then
								return _F
							end
							local bS = _mx(0.05, _tn(bP) or 5)
							local bT = _mx(0.016, _tn(bQ) or 0.05)
							local bU = bJ.now() + bS
							local bV = _mx(2, _mn(600, math.ceil(bS / bT) + 2))
							local bW = 0
							while bW < bV and bJ.now() < bU do
								bW += 1
								if S.Unloaded or (aX and aX.Unloaded) then
									return _F
								end
								if type(bR) == "function" then
									local bX, bY = _pc(bR)
									if bX and bY == _F then
										return _F
									end
								end
								local bX, bY = _pc(bO)
								if bX and bY then
									return _T
								end
								_tkw(bT)
							end
							return _F
						end
						function bI.isInsideArenaBox(bO, bP, bQ)
							if type(bO) ~= "table" or _tf(bP) ~= "Instance" or not bP:IsA("BasePart") then
								return _F
							end
							local bR = bP.Position
							local bS = bP.AssemblyLinearVelocity or _V3.zero
							local bT = _vn(bS.X, 0, bS.Z)
							local t = _mx(_tn(bQ) or 0, 0)
							local bU = bR + bT * t
							local bV = _tn(bO.half) or 0
							local bW = bO.center or _V3.zero
							return _ma(bU.X - bW.X) <= bV and _ma(bU.Z - bW.Z) <= bV
						end
						UI.Theme = UI.Theme
							or {
								Accent = _cr(0, 210, 255),
								Element = _cr(28, 30, 38),
								Hover = _cr(38, 42, 54),
								Panel = _cr(20, 22, 28),
								TextBright = _cr(245, 247, 255),
								SubText = _cr(165, 170, 185),
							}
						UI.Registry = UI.Registry or {}
						local bO = { Enabled = _F }
						function bO.LoadFromFile()
							local bP = bK.readText(bK.Paths.SilentFlag)
							if bP == "1" then
								bO.Enabled = _T
							elseif bP == "0" then
								bO.Enabled = _F
							end
							return bO.Enabled
						end
						function bO.SaveToFile()
							return bK.writeText(bK.Paths.SilentFlag, bO.Enabled and "1" or "0")
						end
						function bO.IsEnabled()
							return bO.Enabled == _T
						end
						function bO.Enable()
							bO.Enabled = _T
							bO.SaveToFile()
						end
						function bO.Disable()
							bO.Enabled = _F
							bO.SaveToFile()
						end
						function bO.Toggle()
							if bO.Enabled then
								bO.Disable()
							else
								bO.Enable()
							end
							return bO.Enabled
						end
						function bO.Notify(bP, bQ, bR)
							if bO.Enabled then
								return
							end
							a6(bP, bQ, bR or 3, "Info")
						end
						UI.Silent = bO
						function UI.createInstance(bP, bQ, bR)
							local bS = _iw(bP)
							local bT = nil
							if type(bQ) == "table" then
								for k, v in _pr(bQ) do
									if k == "Parent" then
										bT = v
									elseif k ~= "Theme" then
										_pc(function()
											bS[k] = v
										end)
									end
								end
								if type(bQ.Theme) == "table" then
									UI.Registry[bS] = bQ.Theme
									for bU, bV in _pr(bQ.Theme) do
										if UI.Theme[bV] ~= nil then
											_pc(function()
												bS[bU] = UI.Theme[bV]
											end)
										end
									end
								end
							end
							if type(bR) == "table" then
								for _, bU in _ip(bR) do
									if _tf(bU) == "Instance" then
										bU.Parent = bS
									end
								end
							end
							if bT then
								bS.Parent = bT
							end
							return bS
						end
						function UI.addListLayout(bP, bQ, bR, bS, bT)
							return UI.createInstance(
								"UIListLayout",
								{
									Padding = UDim.new(0, _tn(bQ) or 0),
									FillDirection = bR or Enum.FillDirection.Vertical,
									SortOrder = Enum.SortOrder.LayoutOrder,
									HorizontalAlignment = bS or Enum.HorizontalAlignment.Left,
									VerticalAlignment = bT or Enum.VerticalAlignment.Top,
									Parent = bP,
								}
							)
						end
						function UI.filterWindowTabs(bP, bQ)
							if type(bP) ~= "table" or type(bP.Tabs) ~= "table" then
								return
							end
							local q = _slw(_ts(bQ or "")):match("^%s*(.-)%s*$") or ""
							local bR = nil
							for _, bS in _ip(bP.Tabs) do
								local bT = 0
								for _, gb in _ip(bS.Groupboxes or {}) do
									local bU = 0
									for _, bV in _ip(gb.Entries or {}) do
										local bW = (q == "")
										if not bW and bV.Text ~= nil then
											bW = _sfi(_slw(_ts(bV.Text)), q, 1, _T) ~= nil
										end
										if bV.Holder then
											bV.Holder.Visible = bW
										end
										if bW then
											bU += 1
										end
									end
									if gb.Card then
										gb.Card.Visible = (q == "") or (bU > 0)
									end
									if q ~= "" then
										bT += bU
									end
								end
								if bS.Badge and bS.BadgeText then
									bS.Badge.Visible = bT > 0
									bS.BadgeText.Text = _ts(bT)
								end
								if not bR and bT > 0 then
									bR = bS
								end
							end
							if bR and bP.ActiveTab and bP.ActiveTab.Badge and not bP.ActiveTab.Badge.Visible then
								if type(bR.Select) == "function" then
									_pc(bR.Select, bR)
								end
							end
						end
						function UI.setStatusText(bP)
							if a3.StatusLabel and type(a3.StatusLabel.SetText) == "function" then
								_pc(a3.StatusLabel.SetText, a3.StatusLabel, "Status: " .. _ts(bP or "Idle"))
							end
							if aX and type(aX.SetStatus) == "function" then
								_pc(aX.SetStatus, aX, _ts(bP or "Idle"))
							end
						end
					end
					do
						local bG = bA.Exec
						local bH = bA.Registry
						local bI = bA.Util
						local bJ = by.Cache
						local bK = by.ModuleCache
						local bL = 0
						function by.getRemotesFolder()
							local bM = bJ._RemotesFolder
							if bM and bM.Parent then
								return bM
							end
							if not bd then
								return nil
							end
							local bN = bd:FindFirstChild("Remotes")
							if bN then
								bJ._RemotesFolder = bN
								return bN
							end
							return nil
						end
						function by.findRemote(bM, bN)
							if type(bM) ~= "string" or #bM == 0 then
								return nil
							end
							local bO = _ts(bN or "Any") .. ":" .. bM
							local bP = bJ[bO]
							if bP and bP.Parent then
								return bP
							end
							if not bd then
								return nil
							end
							local bQ = by.getRemotesFolder()
							if bQ then
								local bR = bQ:FindFirstChild(bM) or bQ:FindFirstChild(bM, _T)
								if bR then
									local bS = (
										not bN
										and (
											bR:IsA("RemoteEvent")
											or bR:IsA("RemoteFunction")
											or bR:IsA("UnreliableRemoteEvent")
										)
									) or (bN and bR:IsA(bN))
									if bS then
										bJ[bO] = bR
										return bR
									end
								end
							end
							local bR = _slw(bM)
							for _, bS in _ip(bd:GetDescendants()) do
								local bT = (
									not bN
									and (
										bS:IsA("RemoteEvent")
										or bS:IsA("RemoteFunction")
										or bS:IsA("UnreliableRemoteEvent")
									)
								) or (bN and bS:IsA(bN))
								if bT and _slw(bS.Name) == bR then
									bJ[bO] = bS
									return bS
								end
							end
							return nil
						end
						by.get = by.findRemote
						function by.scanAllRemotes()
							local bM = {}
							if not bd then
								return bM
							end
							local bN = {}
							local bO = by.getRemotesFolder()
							local bP = bO and { bO, bd } or { bd }
							for _, bQ in _ip(bP) do
								for _, bR in _ip(bQ:GetDescendants()) do
									if
										not bN[bR]
										and (
											bR:IsA("RemoteEvent")
											or bR:IsA("RemoteFunction")
											or bR:IsA("UnreliableRemoteEvent")
										)
									then
										bN[bR] = _T
										bJ["Any:" .. bR.Name] = bR
										_tin(
											bM,
											{ name = bR.Name, className = bR.ClassName, path = bR:GetFullName(), instance = bR }
										)
									end
								end
							end
							return bM
						end
						function by.fire(bM, ...)
							local bN = _tf(bM) == "Instance" and bM or by.findRemote(bM)
							if not bN then
								return _F, "remote_not_found"
							end
							if bN:IsA("RemoteEvent") or bN:IsA("UnreliableRemoteEvent") then
								return a7("RE:" .. bN.Name, bN.FireServer, bN, ...)
							end
							return _F, "not_remote_event"
						end
						function by.invoke(bM, ...)
							local bN = _tf(bM) == "Instance" and bM or by.findRemote(bM)
							if not bN then
								return _F, nil
							end
							if bN:IsA("RemoteFunction") then
								local bO = table.pack(...)
								return a7("RF:" .. bN.Name, function()
									return bN:InvokeServer(table.unpack(bO, 1, bO.n))
								end)
							end
							return _F, nil
						end
						function by.on(bM, bN)
							if type(bN) ~= "function" then
								return nil
							end
							local bO = _tf(bM) == "Instance" and bM or by.findRemote(bM)
							if not bO or not bO.OnClientEvent then
								return nil
							end
							local bP = bO.OnClientEvent:Connect(function(...)
								if S.Unloaded or (aX and aX.Unloaded) then
									return
								end
								a7("OnClient:" .. bO.Name, bN, ...)
							end)
							_tin(by.Listeners, bP)
							_tin(bB, bP)
							return bP
						end
						function by.spendPoints(bM, bN)
							return by.invoke("Level", "Stats", bM, _tn(bN) or 1)
						end
						function by.talked(bM)
							return by.fire("Quest", "Talked", bM)
						end
						function by.trackQuest(bM)
							return by.fire("Quest", "Track Quest", bM)
						end
						function by.howlerRecordChoice(bM, bN)
							return by.fire("Quest", "Howler Record Choice", bM, bN)
						end
						function by.dash(bM)
							return by.fire("Combat", "Dash", bM or _vn(0, 0, -1), 0.375, _T, "NormalDash")
						end
						function by.acceptBounty(bM)
							return by.fire("Bounty", "Accept", bM or "Random")
						end
						function by.claimBounty(bM)
							return by.fire("Bounty", "ClaimAtPetyr", bM)
						end
						function by.useItem(bM, bN)
							return by.fire("Item", "Use", bM, bN)
						end
						function by.cancelItemUse(bM)
							return by.fire("Item", "CancelUse", bM)
						end
						function by.confirmItemUse(bM, bN, bO)
							return by.fire("Item", "ConfirmUse", bM, bN, bO)
						end
						function by.gardening(bM, bN)
							return by.fire("Gardening", bM, bN)
						end
						function by.craft(bM, bN)
							return by.fire("Craft", bM, bN)
						end
						function by.lockpicking(bM, ...)
							return by.fire("Lockpicking", bM, ...)
						end
						function by.trainRaidState(bM)
							return by.fire("TrainRaid", "State", bM)
						end
						function by.gangSnapshot(bM)
							return by.fire("Gangs", { Action = "Snapshot", Version = bM or 0 })
						end
						function by.exitVehicle(bM)
							return by.fire("Vehicles", "Exit", bM)
						end
						function by.syncTabletop(bM)
							return by.fire("Tabletop", "Sync", { Token = bM })
						end
						function by.callHuber()
							return by.fire("Call_Huber")
						end
						function by.requestTravel(bM, bN)
							local bO = by.findRemote(bN or "Huber") or by.findRemote("Travel")
							if not bO or not bO.OnClientEvent then
								return _F, "travel_remote_unavailable"
							end
							bL += 1
							local bP = bL
							local bQ = nil
							local bR = nil
							local bS = nil
							local bT = bO.OnClientEvent:Connect(function(bU, bV, bW, bX, bY)
								if bU ~= "Travel" then
									return
								end
								if bY ~= bP then
									if bQ == nil or bV ~= bQ then
										return
									end
								end
								if bW == "Prepare" then
									bQ = bV
									_pc(bO.FireServer, bO, "Ready", bV)
								else
									bR = bW
									bS = bX
								end
							end)
							_pc(bO.FireServer, bO, "Travel", bM, bP)
							local bU = bG.now() + 20
							local bV = 100
							local bW = 0
							while bW < bV and bG.now() < bU do
								bW += 1
								if S.Unloaded or bR == "Teleporting" or bR == "Failed" then
									break
								end
								_tkw(0.2)
							end
							_pc(bT.Disconnect, bT)
							return bR == "Teleporting", bS
						end
						function by.fireHeyYaTutorial(bM)
							if not bx then
								return _F
							end
							local pg = bx:FindFirstChild("PlayerGui")
							local ui = pg and pg:FindFirstChild("HeyYaUI")
							local bN = ui and ui:FindFirstChild("TutorialHandler")
							local bO = bN and bN:FindFirstChild("TutorialSignal")
							if bO and type(bO.Fire) == "function" then
								return _pc(bO.Fire, bO, bM)
							end
							return _F
						end
						function by.getGameModule(bM)
							if bK[bM] ~= nil then
								return bK[bM]
							end
							local bN = bH.requireGameModule("ReplicatedStorage.Modules." .. _ts(bM))
							if bN ~= nil then
								bK[bM] = bN
							end
							return bN
						end
						function by.getLockpickingDifficulties(bM)
							local bN = by.getGameModule("Lockpicking")
							if type(bN) == "table" and type(bN.Difficulties) == "table" then
								local bO = bN.Difficulties[bM or ""]
								if type(bO) == "table" then
									return _tn(bO.Window) or 13, _tn(bO.Partial) or 62
								end
							end
							return 13, 62
						end
						function by.getHowlerPresentationConfig()
							local bM = by.findRemote("HowlerCash")
							if not bM or not bk then
								return nil
							end
							local bN = bM:GetAttribute("PresentationConfig")
							if type(bN) == "string" and #bN > 0 then
								local ok, bO = _pc(bk.JSONDecode, bk, bN)
								if ok and type(bO) == "table" then
									return bO
								end
							end
							return nil
						end
						function by.getBountyPendingRewardId()
							local bM = by.getGameModule("Bounty")
							if type(bM) == "table" and type(bM.GetPendingRewardId) == "function" and bx then
								local ok, bN = _pc(bM.GetPendingRewardId, bx)
								if ok then
									return bN
								end
							end
							return nil
						end
						function by.getFishMinigameConfig()
							local bM = by.getGameModule("StandStorage")
							if type(bM) == "table" and type(bM.Fish) == "table" then
								return bM.Fish
							end
							return {
								Symbols = { "Jelly", "Fish", "Beyond", "Humu", "Shark", "Frog", "Seal", "Bass" },
								Timing = {
									Ask = 0.9,
									Book = 1.3,
									Deal = 2.2,
									Draw = 1.1,
									End = 1.2,
									Give = 1.0,
									GoFish = 0.8,
									Turn = 0.45,
									Warn = 0.4,
								},
							}
						end
						function by.getCharacter(bM)
							local p = bM or bx
							if not p or _tf(p) ~= "Instance" then
								return nil
							end
							return p.Character
						end
						function by.getRoot(bM)
							local bN = bM
							if bN and _tf(bN) == "Instance" and bN:IsA("Player") then
								bN = bN.Character
							end
							if not bN then
								bN = by.getCharacter()
							end
							if not bN or _tf(bN) ~= "Instance" then
								return nil
							end
							return bN:FindFirstChild("HumanoidRootPart") or bN:FindFirstChildWhichIsA("BasePart")
						end
						function by.getHumanoid(bM)
							local bN = bM
							if bN and _tf(bN) == "Instance" and bN:IsA("Player") then
								bN = bN.Character
							end
							if not bN then
								bN = by.getCharacter()
							end
							if not bN or _tf(bN) ~= "Instance" then
								return nil
							end
							return bN:FindFirstChildOfClass("Humanoid")
						end
						function by.getAnimator(bM)
							local bN = by.getHumanoid(bM)
							return bN and bN:FindFirstChildOfClass("Animator") or nil
						end
						function by.isAlive(bM)
							local bN = by.getHumanoid(bM)
							return bN ~= nil and bN.Health > 0
						end
						function by.isStunned(bM)
							local bN = bM or by.getCharacter()
							if not bN or _tf(bN) ~= "Instance" then
								return _F
							end
							return bN:GetAttribute("Stunned") == _T
						end
						function by.getStandName(bM)
							local bN = bM or by.getCharacter()
							if not bN or _tf(bN) ~= "Instance" then
								return nil
							end
							local bO = bN:GetAttribute("Stand")
								or bN:GetAttribute("StandName")
								or bN:GetAttribute("StandAltName")
							if bO ~= nil and bO ~= "" then
								return _ts(bO)
							end
							return nil
						end
						function by.getBlockHP(bM)
							if _tf(bM) ~= "Instance" then
								return nil, nil
							end
							local bN = bM:GetAttribute("BlockMaxHP")
							if type(bN) ~= "number" or bN <= 0 or bN == math.huge then
								return nil, nil
							end
							local bO = bM:GetAttribute("BlockHPAtUpdate")
							if type(bO) ~= "number" then
								bO = bN
							end
							local bP = bM:GetAttribute("BlockRegenStarts")
							if type(bP) == "number" and workspace then
								local bQ = _mx(0, workspace:GetServerTimeNow() - bP)
								bO += bQ * 1.25
							end
							return _mn(bN, bO), bN
						end
						function by.isFightableNPC(bM)
							if _tf(bM) ~= "Instance" or not bM:IsA("Model") then
								return _F
							end
							if bc and bc:GetPlayerFromCharacter(bM) then
								return _F
							end
							if not bM:GetAttribute("FightableNPC") and not bM:GetAttribute("Config") then
								return _F
							end
							return bM:FindFirstChildOfClass("Humanoid") ~= nil
								and bM:FindFirstChild("HumanoidRootPart") ~= nil
						end
						function by.isBossNPC(bM)
							if _tf(bM) ~= "Instance" then
								return _F
							end
							if bM:GetAttribute("BossNPC") == _T then
								return _T
							end
							local bN = bM:FindFirstChildOfClass("Humanoid")
							return bN ~= nil and bN.MaxHealth >= 300
						end
						function by.getGameFolder()
							return workspace and workspace:FindFirstChild("Game") or nil
						end
						function by.getMapFolder()
							local g = by.getGameFolder()
							return g and g:FindFirstChild("Map") or nil
						end
						function by.getVehiclesFolder()
							local g = by.getGameFolder()
							return g and g:FindFirstChild("Vehicles") or nil
						end
						function by.getGangPlotsFolder()
							local g = by.getGameFolder()
							return g and g:FindFirstChild("GangPlots") or nil
						end
						function by.getProcessingStationsFolder()
							local g = by.getGameFolder()
							return g and g:FindFirstChild("ProcessingStations") or nil
						end
						function by.getItemSpawnNodes(bM)
							local bN = {}
							local g = by.getGameFolder()
							local bO = g and g:FindFirstChild("ItemSpawnNodes")
							local bP = bO and (bM and bO:FindFirstChild(bM) or bO)
							if bP then
								for _, bQ in _ip(bP:GetDescendants()) do
									if bQ:IsA("BasePart") then
										_tin(bN, bQ)
									end
								end
							end
							return bN
						end
						function by.getServerUptime()
							if not workspace then
								return 0
							end
							local bM = workspace:FindFirstChild("ServerInfo")
							local bN = bM and _tn(bM:GetAttribute("StartedAt"))
							if bN then
								return _mx(0, workspace:GetServerTimeNow() - bN)
							end
							return _mf(workspace.DistributedGameTime or 0)
						end
						function by.getServerType()
							local bM = workspace and workspace:FindFirstChild("ServerInfo")
							local bN = bM and bM:GetAttribute("ServerType")
							if bN ~= nil then
								return _ts(bN)
							end
							if workspace and workspace:GetAttribute("TrainRaidServer") ~= nil then
								return "TrainRaid"
							end
							return "Public"
						end
						function by.getVehicleSeat(bM)
							if _tf(bM) ~= "Instance" then
								return nil
							end
							local bN = bM:FindFirstChild("DriverSeat")
							if bN and bN:IsA("VehicleSeat") then
								return bN
							end
							return bM:FindFirstChildWhichIsA("VehicleSeat", _T)
						end
						function by.firePromptSafe(bM)
							if _tf(bM) ~= "Instance" then
								return _F
							end
							local bN = bM:IsA("ProximityPrompt") and bM
								or bM:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bN or not bN.Enabled then
								return _F
							end
							if type(bG.fireproximityprompt) == "function" then
								local ok = _pc(bG.fireproximityprompt, bN)
								if ok then
									return _T
								end
							end
							local bO = bN.HoldDuration
							local bP = _pc(function()
								bN.HoldDuration = 0
								bN:InputHoldBegin()
								_tkw(0.05)
								bN:InputHoldEnd()
								bN.HoldDuration = bO
							end)
							return bP
						end
						function by.fireTouchInterestSafe(bM)
							local bN = by.getRoot()
							if not bN or _tf(bM) ~= "Instance" or type(bG.firetouchinterest) ~= "function" then
								return _F
							end
							local bO = bM:IsA("BasePart") and bM or bM:FindFirstChildWhichIsA("BasePart", _T)
							if not bO then
								return _F
							end
							local bP = _pc(bG.firetouchinterest, bN, bO, 0)
							_tkw()
							local bQ = _pc(bG.firetouchinterest, bN, bO, 1)
							return bP and bQ
						end
						function by.fireClickDetectorSafe(bM)
							if _tf(bM) ~= "Instance" or type(bG.fireclickdetector) ~= "function" then
								return _F
							end
							local cd = bM:IsA("ClickDetector") and bM or bM:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							return _pc(bG.fireclickdetector, cd)
						end
						function by.activateGuiButton(bM)
							if _tf(bM) ~= "Instance" then
								return _F
							end
							local bN = _F
							if type(bG.getconnections) == "function" then
								for _, bO in _ip({ "Activated", "MouseButton1Click", "MouseButton1Down" }) do
									local bP, bQ = _pc(function()
										return bM[bO]
									end)
									if bP and bQ then
										local bR, bS = _pc(bG.getconnections, bQ)
										if bR and type(bS) == "table" then
											for _, bT in _ip(bS) do
												if bT and type(bT.Function) == "function" then
													_tks(bG.asGame, bT.Function)
													bN = _T
												end
											end
										end
									end
								end
							end
							if not bN and bM:IsA("GuiButton") then
								local bO = _ts(bM.Text or "")
								local bP = _tn(bO:match("^(%d)%."))
								local bQ = {
									Enum.KeyCode.One,
									Enum.KeyCode.Two,
									Enum.KeyCode.Three,
									Enum.KeyCode.Four,
									Enum.KeyCode.Five,
									Enum.KeyCode.Six,
									Enum.KeyCode.Seven,
									Enum.KeyCode.Eight,
									Enum.KeyCode.Nine,
								}
								if bP and bQ[bP] then
									bG.pressKey(bQ[bP], 0.02)
									bN = _T
								end
							end
							return bN
						end
					end
					do
						local bG = bA.Exec
						local bH = bz.State
						bH.Originals = bH.Originals or {}
						bH.Installed = bH.Installed or {}
						bH.FunctionHooks = bH.FunctionHooks or {}
						bH.SendHooks = bH.SendHooks or {}
						bH.BlockedRemotes = bH.BlockedRemotes or {}
						bH.TrafficLog = bH.TrafficLog or {}
						bH.DisabledTouchMap = bH.DisabledTouchMap or {}
						bH.DisabledConnections = bH.DisabledConnections or {}
						bH.AttributeConns = bH.AttributeConns or {}
						bH.ParryTimestamps = bH.ParryTimestamps or {}
						bH.BlockSignals = bH.BlockSignals or {}
						bH.KickBlockedCount = bH.KickBlockedCount or 0
						bH.NamecallActive = bH.NamecallActive == _T
						bH.GardeningState = bH.GardeningState
							or { tokens = {}, fertilized = 0, seedsBack = 0, active = nil, shop = nil, shopResult = nil }
						bH.CraftingState = bH.CraftingState or { active = nil, station = nil, rejected = nil }
						bH.IncidentState = bH.IncidentState or { incidents = {}, dialogues = {}, drawings = {} }
						function bz.addSendHook(id, fn)
							if type(id) ~= "string" or type(fn) ~= "function" then
								return _F
							end
							bH.SendHooks[id] = fn
							return _T
						end
						function bz.removeSendHook(id)
							if type(id) == "string" then
								bH.SendHooks[id] = nil
							end
						end
						function bz.setRemoteBlocked(bI, bJ)
							if type(bI) == "string" then
								bH.BlockedRemotes[_slw(bI)] = bJ and _T or nil
							end
						end
						function bz.getTrafficLog()
							return bH.TrafficLog
						end
						function bz.clearTrafficLog()
							table.clear(bH.TrafficLog)
						end
						function bz.installNamecallHook()
							if bH.Installed.Namecall then
								bH.NamecallActive = _T
								return _T
							end
							if type(bG.hookmetamethod) ~= "function" or type(bG.getnamecallmethod) ~= "function" then
								return _F, "Executor missing hookmetamethod/getnamecallmethod"
							end
							bH.NamecallActive = _T
							local bI = nil
							local bJ = type(bG.newcclosure) == "function" and bG.newcclosure
								or function(f)
									return f
								end
							local bK = type(bG.checkcaller) == "function" and bG.checkcaller
								or function()
									return _F
								end
							local bL = bJ(function(self, ...)
								if bH.NamecallActive and _tf(self) == "Instance" then
									local bM, bN = _pc(bG.getnamecallmethod)
									local bO = bM and _ts(bN or "") or ""
									local bP = _slw(bO)
									if a8("SOAntiKick", _F) and self == bx and not bK() then
										if bP == "kick" then
											bH.KickBlockedCount += 1
											task.defer(function()
												a6(
													"Anti Kick",
													"Blocked client kick #" .. _ts(bH.KickBlockedCount),
													3,
													"Info"
												)
											end)
											return nil
										end
									end
									if (bP == "fireserver" or bP == "invokeserver") and not bK() then
										local bQ = self.Name
										if bH.BlockedRemotes[_slw(bQ)] then
											return nil
										end
										if a8("SORemoteSpy", _F) then
											_tin(
												bH.TrafficLog,
												{ ts = bG.now(), remote = bQ, method = bO, args = table.pack(...) }
											)
											if #bH.TrafficLog > 150 then
												_trm(bH.TrafficLog, 1)
											end
										end
										for _, bR in _pr(bH.SendHooks) do
											if type(bR) == "function" then
												local bS, bT = _pc(bR, self, bO, ...)
												if bS and bT == _F then
													return nil
												end
											end
										end
									end
								end
								if bI then
									return bI(self, ...)
								end
								return nil
							end)
							local bM, bN = _pc(bG.hookmetamethod, game, "__namecall", bL)
							if not bM or type(bN) ~= "function" then
								bH.NamecallActive = _F
								return _F, _ts(bN)
							end
							bI = bN
							bH.Originals.Namecall = bN
							bH.Installed.Namecall = _T
							return _T
						end
						function bz.uninstallNamecallHook()
							bH.NamecallActive = _F
							if
								bH.Installed.Namecall
								and type(bH.Originals.Namecall) == "function"
								and type(bG.hookmetamethod) == "function"
							then
								_pc(bG.hookmetamethod, game, "__namecall", bH.Originals.Namecall)
							end
							bH.Installed.Namecall = _F
							bH.Originals.Namecall = nil
						end
						function bz.hookFunctionSafe(id, bI, bJ)
							if type(id) ~= "string" or type(bI) ~= "function" or type(bJ) ~= "function" then
								return _F, nil
							end
							if bH.FunctionHooks[id] then
								return _T, bH.FunctionHooks[id].original
							end
							if type(bG.hookfunction) ~= "function" then
								return _F, nil
							end
							local bK = type(bG.newcclosure) == "function" and bG.newcclosure
								or function(f)
									return f
								end
							local ok, bL = _pc(bG.hookfunction, bI, bK(bJ))
							if ok and type(bL) == "function" then
								bH.FunctionHooks[id] = { target = bI, original = bL }
								return _T, bL
							end
							return _F, nil
						end
						function bz.restoreFunctionHook(id)
							local bI = bH.FunctionHooks[id]
							if not bI then
								return _F
							end
							bH.FunctionHooks[id] = nil
							if type(bG.restorefunction) == "function" then
								_pc(bG.restorefunction, bI.target)
								return _T
							elseif type(bG.hookfunction) == "function" and type(bI.original) == "function" then
								_pc(bG.hookfunction, bI.target, bI.original)
								return _T
							end
							return _F
						end
						function bz.restoreAllFunctionHooks()
							local bI = {}
							for id in _pr(bH.FunctionHooks) do
								_tin(bI, id)
							end
							for _, id in _ip(bI) do
								bz.restoreFunctionHook(id)
							end
						end
						function bz.hookStreamingAimPacket(bI, bJ)
							if
								type(bI) ~= "table"
								or type(bI.getStreamingAimPacket) ~= "function"
								or type(bJ) ~= "function"
							then
								return _F
							end
							if not bH.Originals.StreamingAimPacket then
								bH.Originals.StreamingAimPacket = bI.getStreamingAimPacket
								bH.Originals.StreamingAimController = bI
							end
							bI.getStreamingAimPacket = function(...)
								return bJ(bH.Originals.StreamingAimPacket, ...)
							end
							return _T
						end
						function bz.unhookStreamingAimPacket()
							if bH.Originals.StreamingAimController and bH.Originals.StreamingAimPacket then
								bH.Originals.StreamingAimController.getStreamingAimPacket =
									bH.Originals.StreamingAimPacket
							end
							bH.Originals.StreamingAimPacket = nil
							bH.Originals.StreamingAimController = nil
						end
						function bz.hookGlobalRequire(bI)
							if bH.Installed.RequireHook then
								return _T
							end
							local bJ = a_("require")
							if type(bJ) ~= "function" or type(bI) ~= "function" then
								return _F
							end
							local ok, bK = bz.hookFunctionSafe("GlobalRequire", bJ, function(bL, ...)
								local bM, bN = bI(bL, ...)
								if bM == _T then
									return bN
								end
								local bO = bH.FunctionHooks.GlobalRequire and bH.FunctionHooks.GlobalRequire.original
									or bJ
								return bO(bL, ...)
							end)
							if ok and bK then
								bH.Installed.RequireHook = _T
								return _T
							end
							return _F
						end
						function bz.unhookGlobalRequire()
							bH.Installed.RequireHook = _F
							return bz.restoreFunctionHook("GlobalRequire")
						end
						function bz.findGCTablesByKeys(bI)
							local bJ = {}
							if type(bI) ~= "table" or #bI == 0 then
								return bJ
							end
							if type(bG.filtergc) == "function" then
								local bK, bL = _pc(bG.filtergc, "table", { Keys = bI }, _F)
								if bK and type(bL) == "table" then
									return bL
								end
							end
							if type(bG.getgc) == "function" then
								local bK, bL = _pc(bG.getgc, _T)
								if bK and type(bL) == "table" then
									for _, bM in _ip(bL) do
										if type(bM) == "table" then
											local bN = _T
											for _, k in _ip(bI) do
												if _rg(bM, k) == nil then
													bN = _F
													break
												end
											end
											if bN then
												_tin(bJ, bM)
											end
										end
									end
								end
							end
							return bJ
						end
						function bz.findGCFunctionsByConstants(bI)
							if type(bI) ~= "table" or #bI == 0 then
								return {}
							end
							if type(bG.filtergc) == "function" then
								local bJ, bK = _pc(bG.filtergc, "function", { Constants = bI, IgnoreExecutor = _T }, _F)
								if bJ and type(bK) == "table" then
									return bK
								end
							end
							local bJ = {}
							if type(bG.getgc) ~= "function" or type(bG.getconstants) ~= "function" then
								return bJ
							end
							local bK = type(bG.islclosure) == "function" and bG.islclosure
								or function()
									return _T
								end
							local bL = a_("isexecutorclosure")
							local bM, bN = _pc(bG.getgc, _F)
							if not bM or type(bN) ~= "table" then
								return bJ
							end
							for _, fn in _ip(bN) do
								if type(fn) == "function" and bK(fn) then
									local bO = type(bL) == "function" and bL(fn)
									if not bO then
										local bP, bQ = _pc(bG.getconstants, fn)
										if bP and type(bQ) == "table" then
											local bR = {}
											for _, cv in _pr(bQ) do
												bR[cv] = _T
											end
											local bS = _T
											for _, bT in _ip(bI) do
												if not bR[bT] then
													bS = _F
													break
												end
											end
											if bS then
												_tin(bJ, fn)
											end
										end
									end
								end
							end
							return bJ
						end
						function bz.findStandControllerById(bI)
							for _, bJ in _ip(bz.findGCTablesByKeys({ "Config", "HeldInputs" })) do
								local bK = _rg(bJ, "Config")
								if type(bK) == "table" and _rg(bK, "Id") == bI then
									return bJ
								end
							end
							return nil
						end
						function bz.findBountyHandler()
							if bH.CachedBountyHandler then
								return bH.CachedBountyHandler
							end
							for _, fn in _ip(bz.findGCFunctionsByConstants({ "Accept", "GetPendingRewardId" })) do
								if type(bG.getinfo) == "function" then
									local bI, bJ = _pc(bG.getinfo, fn)
									if bI and type(bJ) == "table" and _ts(bJ.source):find("BountyHandler", 1, _T) then
										bH.CachedBountyHandler = fn
										return fn
									end
								end
							end
							return nil
						end
						function bz.findDialogueClickHandler(bI)
							if _tf(bI) ~= "Instance" or type(bG.getconnections) ~= "function" then
								return nil
							end
							local cd = bI:FindFirstChildOfClass("ClickDetector")
							if not cd then
								return nil
							end
							local bJ, bK = _pc(bG.getconnections, cd.MouseClick)
							if not bJ or type(bK) ~= "table" then
								return nil
							end
							for _, bL in _ip(bK) do
								if bL and type(bL.Function) == "function" and type(bG.getinfo) == "function" then
									local bM, bN = _pc(bG.getinfo, bL.Function)
									if bM and type(bN) == "table" and _ts(bN.source):find("DialogueHandler", 1, _T) then
										return bL.Function
									end
								end
							end
							return nil
						end
						function bz.disablePartTouch(bI)
							if _tf(bI) ~= "Instance" or bH.DisabledTouchMap[bI] then
								return 0
							end
							local bJ = {}
							if type(bG.getconnections) == "function" and bI:IsA("BasePart") then
								local bK, bL = _pc(bG.getconnections, bI.Touched)
								if bK and type(bL) == "table" then
									for _, bM in _ip(bL) do
										if bM and type(bM.Disable) == "function" then
											local bN = _pc(bM.Disable, bM)
											if bN then
												_tin(bJ, bM)
											end
										end
									end
								end
							end
							for _, bK in _ip(bI:GetChildren()) do
								if bK:IsA("TouchTransmitter") then
									_pc(bK.Destroy, bK)
								end
							end
							bH.DisabledTouchMap[bI] = bJ
							return #bJ
						end
						function bz.restoreAllDisabledTouches()
							for _, bI in _pr(bH.DisabledTouchMap) do
								if type(bI) == "table" then
									for _, bJ in _ip(bI) do
										if bJ and type(bJ.Enable) == "function" then
											_pc(bJ.Enable, bJ)
										end
									end
								end
							end
							table.clear(bH.DisabledTouchMap)
						end
						function bz.disableIdleConnections()
							if not bx or not bx.Idled or type(bG.getconnections) ~= "function" then
								return 0
							end
							local bI = 0
							local bJ, bK = _pc(bG.getconnections, bx.Idled)
							if bJ and type(bK) == "table" then
								for _, bL in _ip(bK) do
									if bL and type(bL.Disable) == "function" then
										local bM = _pc(bL.Disable, bL)
										if bM then
											_tin(bH.DisabledConnections, bL)
											bI += 1
										end
									end
								end
							end
							return bI
						end
						function bz.restoreDisabledConnections()
							for _, bI in _ip(bH.DisabledConnections) do
								if bI and type(bI.Enable) == "function" then
									_pc(bI.Enable, bI)
								end
							end
							table.clear(bH.DisabledConnections)
						end
						function bz.watchEntityParryAttributes(bI, bJ)
							if _tf(bI) ~= "Instance" or bH.AttributeConns[bI] then
								return nil
							end
							local bK = {}
							local function bL(bM, fn)
								local bN, bO = _pc(bI.GetAttributeChangedSignal, bI, bM)
								if bN and bO then
									local c = bO:Connect(fn)
									_tin(bK, c)
									_tin(bB, c)
								end
							end
							bL("ProjectileBlockActive", function()
								if bI:GetAttribute("ProjectileBlockActive") == _T then
									bH.ParryTimestamps[bI] = bG.now()
									if type(bJ) == "function" then
										a7("ParryProjBlock", bJ, bI, "ProjectileBlockActive")
									end
								end
							end)
							bL("ParryFreezeUntil", function()
								local bM = _tn(bI:GetAttribute("ParryFreezeUntil")) or 0
								if bM > bG.now() and type(bJ) == "function" then
									a7("ParryFreeze", bJ, bI, "ParryFreezeUntil")
								end
							end)
							bL("BlockHPAtUpdate", function()
								local bM = bI:GetAttribute("BlockMaxHP")
								local bN = bI:GetAttribute("BlockHPAtUpdate")
								if type(bM) == "number" and type(bN) == "number" then
									if _ma(bN - bM * 0.5) <= 0.05 and type(bJ) == "function" then
										_tkd(0.05, function()
											if not S.Unloaded and bI.Parent then
												a7("ParryHalfBlock", bJ, bI, "BlockHalfHP")
											end
										end)
									end
								end
							end)
							bH.AttributeConns[bI] = bK
							return bK
						end
						function bz.clearEntityWatchers()
							for _, bI in _pr(bH.AttributeConns) do
								if type(bI) == "table" then
									for _, bJ in _ip(bI) do
										_pc(bJ.Disconnect, bJ)
									end
								end
							end
							table.clear(bH.AttributeConns)
						end
						function bz.attachRemoteStateListeners()
							if bH.Installed.RemoteListeners then
								return
							end
							bH.Installed.RemoteListeners = _T
							by.on("Gardening", function(bI, bJ)
								local gs = bH.GardeningState
								if bI == "SeedRecovered" then
									gs.seedsBack = (gs.seedsBack or 0) + 1
									return
								elseif bI == "FertilizerUsed" then
									gs.fertilized = (gs.fertilized or 0) + 1
									return
								end
								if type(bJ) ~= "table" then
									return
								end
								if bI == "GrowingStart" then
									if bJ.Token ~= nil then
										gs.tokens[bJ.Token] = _T
									end
									gs.active = {
										token = bJ.Token,
										kind = bJ.Kind,
										phase = bJ.Phase,
										version = bJ.Version or 0,
										seed = bJ.Seed,
										count = bJ.Count,
									}
								elseif bI == "GrowingUpdate" and gs.active and bJ.Token == gs.active.token then
									gs.active.phase = bJ.Phase or gs.active.phase
									gs.active.version = bJ.Version or gs.active.version
									gs.active.message = bJ.Message
								elseif bI == "GrowingClosed" and gs.active and bJ.Token == gs.active.token then
									gs.active.closed = _T
									gs.active.message = bJ.Message or gs.active.message
								elseif bI == "ShopOpened" then
									gs.shop = bJ
								elseif bI == "ShopResult" or bI == "ShopError" then
									gs.shopResult =
										{ ok = (bI == "ShopResult") and (bJ.Success ~= _F), message = bJ.Message }
								end
							end)
							by.on("Craft", function(bI, bJ)
								if type(bJ) ~= "table" then
									return
								end
								local cs = bH.CraftingState
								if bI == "OpenStation" then
									cs.station = bJ
								elseif bI == "CloseStation" then
									if cs.station and bJ.Token == cs.station.Token then
										cs.station = nil
									end
								elseif bI == "Started" then
									cs.active = { token = bJ.Token, payload = bJ.Payload or bJ }
								elseif bI == "State" and cs.active and bJ.Token == cs.active.token then
									cs.active.payload = bJ.Payload or bJ
								elseif bI == "Success" and cs.active and bJ.Token == cs.active.token then
									cs.active.payload = bJ.Payload or bJ
									cs.active.success = _T
								elseif bI == "Closed" and cs.active and bJ.Token == cs.active.token then
									cs.active.closed = _T
								elseif bI == "Rejected" then
									cs.rejected = _ts(bJ.Message or "Rejected")
								end
							end)
						end
						function bz.bindCharacterLifecycle()
							a9("Mod01_CharAdded")
							a9("Mod01_HumStateChanged")
							a9("Mod01_ToolActivated")
							local function bI(bJ)
								if not bJ or _tf(bJ) ~= "Instance" then
									return
								end
								local bK = bJ:FindFirstChildOfClass("Humanoid")
								if bK then
									local bL, bM = _pc(function()
										return bK.StateChanged
									end)
									if bL and bM and type(bM.Connect) == "function" then
										bC(
											"Mod01_HumStateChanged",
											bM:Connect(function(_, bN)
												if S.Unloaded then
													return
												end
												if
													a8("SONoStun", _F)
													and (
														bN == Enum.HumanoidStateType.FallingDown
														or bN == Enum.HumanoidStateType.Ragdoll
													)
												then
													_pc(bK.ChangeState, bK, Enum.HumanoidStateType.GettingUp)
												end
											end)
										)
									end
								end
								local bL = bJ:FindFirstChildWhichIsA("Tool")
								if bL then
									local bM, bN = _pc(function()
										return bL.Activated
									end)
									if bM and bN and type(bN.Connect) == "function" then
										bC(
											"Mod01_ToolActivated",
											bN:Connect(function()
												bH.LastToolActivatedAt = bG.now()
											end)
										)
									end
								end
							end
							if bx then
								if bx.Character then
									bI(bx.Character)
								end
								local bJ, bK = _pc(function()
									return bx.CharacterAdded
								end)
								if bJ and bK and type(bK.Connect) == "function" then
									bC("Mod01_CharAdded", bK:Connect(bI))
								end
							end
						end
						function bz.installChatHooks(bI)
							a9("Mod01_LocalChatted")
							a9("Mod01_TextChatMsg")
							if bx then
								local bJ, bK = _pc(function()
									return bx.Chatted
								end)
								if bJ and bK and type(bK.Connect) == "function" then
									bC(
										"Mod01_LocalChatted",
										bK:Connect(function(bL)
											if S.Unloaded or type(bL) ~= "string" then
												return
											end
											if type(bI) == "function" then
												a7("LocalChatCmd", bI, bL)
											end
										end)
									)
								end
							end
							if bw then
								local bJ, bK = _pc(function()
									if bw.ChatVersion == Enum.ChatVersion.TextChatService then
										return bw.MessageReceived
									end
									return nil
								end)
								if bJ and bK and type(bK.Connect) == "function" then
									bC(
										"Mod01_TextChatMsg",
										bK:Connect(function(bL)
											if S.Unloaded or type(bL) ~= "table" then
												return
											end
											if not bL.TextSource and type(bL.Text) == "string" then
												bH.LastSystemAnnouncement = bL.Text
											end
										end)
									)
								end
							end
						end
						function bz.uninstallAll()
							bz.uninstallNamecallHook()
							bz.unhookStreamingAimPacket()
							bz.restoreAllFunctionHooks()
							bz.restoreAllDisabledTouches()
							bz.restoreDisabledConnections()
							bz.clearEntityWatchers()
							table.clear(bH.SendHooks)
							table.clear(bH.BlockedRemotes)
						end
					end
					do
						local bG = bA.Exec
						local bH = bA.Files
						local bI = bA.Server
						local bJ = bA.Movement
						local bK = bA.ESP
						bI.Servers = bI.Servers or {}
						bI.Labels = bI.Labels or {}
						bI.SelectedJobId = bI.SelectedJobId or nil
						function bI.fetchPublicServers(bL)
							local bM = _ts(bL or a8("HopTo", "Smallest"))
							local bN = (bM == "Fullest") and "Desc" or "Asc"
							local bO = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bN
							)
							local ok, bP = bG.httpGetJson(bO)
							if not ok or type(bP) ~= "table" or type(bP.data) ~= "table" then
								return {}, {}
							end
							local bQ = _tn(a8("SOMinPlayers", 1)) or 1
							local bR = {}
							for _, bS in _ip(bP.data) do
								if type(bS) == "table" and type(bS.id) == "string" and bS.id ~= game.JobId then
									local bT = _tn(bS.playing) or 0
									local bU = _tn(bS.maxPlayers) or 100
									if bT < bU and bT >= bQ then
										_tin(
											bR,
											{
												id = bS.id,
												playing = bT,
												maxPlayers = bU,
												ping = _tn(bS.ping) or 999,
												fps = _tn(bS.fps) or 60,
											}
										)
									end
								end
							end
							if bM == "Lowest Ping" then
								table.sort(bR, function(a, b)
									return a.ping < b.ping
								end)
							elseif bM == "Fullest" then
								table.sort(bR, function(a, b)
									return a.playing > b.playing
								end)
							elseif bM == "Smallest" then
								table.sort(bR, function(a, b)
									return a.playing < b.playing
								end)
							end
							bI.Servers = bR
							local bS = {}
							for bT, bU in _ip(bR) do
								_tin(
									bS,
									_sf(
										"#%d | %d/%d | %dms | %s",
										bT,
										bU.playing,
										bU.maxPlayers,
										bU.ping,
										_ssb(bU.id, 1, 8)
									)
								)
							end
							bI.Labels = bS
							return bR, bS
						end
						function bI.pickByLabel(bL)
							local bM = _ts(bL or ""):match("^#(%d+)")
							local bN = bM and _tn(bM)
							local bO = bN and bI.Servers[bN]
							if bO and bO.id then
								bI.SelectedJobId = bO.id
								return bO.id
							end
							return nil
						end
						function bI.joinJobId(bL)
							local bM = bL or bI.SelectedJobId
							if type(bM) ~= "string" or #bM < 8 then
								a6("Servers", "Pick or paste a valid Job ID first", 3, "Info")
								return _F
							end
							if not bj or not bx then
								return _F
							end
							return a7("JoinJobId", bj.TeleportToPlaceInstance, bj, game.PlaceId, bM, bx)
						end
						function bI.rejoin()
							if not bj or not bx then
								return _F
							end
							return a7("Rejoin", bj.TeleportToPlaceInstance, bj, game.PlaceId, game.JobId, bx)
						end
						function bI.hop(bL)
							local bM = bI.fetchPublicServers(bL)
							if #bM == 0 then
								a6("Server Hop", "No other suitable server found", 3, "Info")
								return _F
							end
							local bN = _ts(bL or a8("HopTo", "Smallest"))
							local bO = (bN == "Random") and bM[math.random(1, #bM)] or bM[1]
							if bO and bO.id then
								bH.writeText(bH.Paths.HopResume, _ts(os.time()))
								return bI.joinJobId(bO.id)
							end
							return _F
						end
						function bI.copyJobId()
							return bG.copyToClipboard(_ts(game.JobId), "Job ID")
						end
						function bI.copyServerLink()
							local bL = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							return bG.copyToClipboard(bL, "Server Link")
						end
						function bI.saveRejoinSpot()
							local bL = by.getRoot()
							if not bL then
								return _F
							end
							return bH.writeJson(
								bH.Paths.RejoinSpot,
								{
									placeId = game.PlaceId,
									x = bL.Position.X,
									y = bL.Position.Y,
									z = bL.Position.Z,
									savedAt = os.time(),
								}
							)
						end
						function bI.installAutoRejoin()
							a9("Mod01_GuiErrorRejoin")
							if not bo then
								return nil
							end
							local bL, bM = _pc(function()
								return bo.ErrorMessageChanged
							end)
							if bL and bM and type(bM.Connect) == "function" then
								return bC(
									"Mod01_GuiErrorRejoin",
									bM:Connect(function(bN)
										if not a8("SOAutoRejoin", _F) then
											return
										end
										if type(bN) == "string" and #bN > 0 then
											bI.saveRejoinSpot()
											_tkd(1.25, function()
												if a8("SOAutoRejoin", _F) and not S.Unloaded then
													bI.rejoin()
												end
											end)
										end
									end)
								)
							end
							return nil
						end
						function bJ.tweenTo(bL, bM)
							local bN = by.getRoot()
							if not bN or not bL then
								return _F
							end
							local cf = bL
							if _tf(bL) == "Vector3" then
								cf = _cf(bL)
							elseif _tf(bL) == "Instance" then
								if bL:IsA("Model") then
									cf = bL:GetPivot()
								elseif bL:IsA("BasePart") then
									cf = bL.CFrame
								else
									return _F
								end
							end
							if _tf(cf) ~= "CFrame" then
								return _F
							end
							local bO = (bN.Position - cf.Position).Magnitude
							if bO <= 32 or not bf then
								bN.CFrame = cf
								bN.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							local bP = _mx(25, _tn(bM) or 250)
							local bQ = _mc(bO / bP, 0.08, 4.0)
							local bR = _F
							local tw = bf:Create(bN, _tw(bQ, Enum.EasingStyle.Linear), { CFrame = cf })
							local bS = tw.Completed:Once(function()
								bR = _T
							end)
							tw:Play()
							local bT = bG.now() + bQ + 0.5
							local bU = _mx(4, math.ceil((bQ + 0.5) / 0.05) + 4)
							local bV = 0
							while not bR and bV < bU and bG.now() < bT do
								bV += 1
								if S.Unloaded then
									break
								end
								_tkw(0.05)
							end
							if bS and bS.Disconnect then
								_pc(bS.Disconnect, bS)
							end
							if not bR then
								_pc(tw.Cancel, tw)
								if bN and bN.Parent then
									bN.CFrame = cf
								end
							end
							if bN and bN.Parent then
								bN.AssemblyLinearVelocity = _V3.zero
							end
							return _T
						end
						function bJ.clampAngularVelocity(bL, bM)
							if _tf(bL) ~= "Instance" or not bL:IsA("BasePart") then
								return _F
							end
							local bN = bL.AssemblyAngularVelocity
							if bN ~= nil and bN.Magnitude > (_tn(bM) or 80) then
								bL.AssemblyAngularVelocity = _V3.zero
								return _T
							end
							return _F
						end
						function bJ.setCharacterScale(bL)
							local bM = by.getCharacter()
							if not bM then
								return _F, "no character"
							end
							local s = _mc(_tn(bL) or 1, 0.4, 3.0)
							local bN = _F
							for _, bO in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local bP = bM:FindFirstChild(bO)
								if bP and bP:IsA("NumberValue") then
									bP.Value = s
									bN = _T
								end
							end
							if not bN then
								return _F, "R15 scale values not found"
							end
							return _T
						end
						function bJ.setBigHead(bL)
							local bM = by.getCharacter()
							if not bM then
								return _F, "no character"
							end
							local bN = bM:FindFirstChild("HeadScale")
							if bN and bN:IsA("NumberValue") then
								bN.Value = (bL == _T) and 3 or 1
								return _T
							end
							return _F, "HeadScale not found"
						end
						function bJ.pinPartToCFrame(bL, bM)
							a9("Mod01_PinPart")
							if _tf(bL) ~= "Instance" or not bL:IsA("BasePart") or _tf(bM) ~= "CFrame" or not be then
								return nil
							end
							return bC(
								"Mod01_PinPart",
								be.Heartbeat:Connect(function()
									if S.Unloaded or not bL.Parent then
										a9("Mod01_PinPart")
										return
									end
									bL.AssemblyLinearVelocity = _V3.zero
									bL.AssemblyAngularVelocity = _V3.zero
									bL.CFrame = bM
								end)
							)
						end
						function bK.getExternalLib()
							local bL = bG.getGenvTable()
							if type(bL) == "table" then
								return _rg(bL, "_KH_EspLib")
							end
							return _rg(_G, "_KH_EspLib")
						end
						function bK.updatePlayerColor(bL)
							if _tf(bL) ~= "Color3" then
								return _F
							end
							a0.SOPlayerESPColor = bL
							local bM = bG.getGenvTable()
							if type(bM) == "table" then
								bM._ZH_PlayerESPColor = bL
							end
							local bN = bK.getExternalLib()
							if type(bN) == "table" and type(bN.Cache) == "table" then
								for bO, bP in _pr(bN.Cache) do
									if _tf(bO) == "Instance" and type(bP) == "table" then
										bP.CustomGradTop = bL
										bP.CustomGradBot = bL
									end
								end
							end
							return _T
						end
						function bK.teardown()
							for bL, bM in _pr(a4) do
								_pc(function()
									if bM.Highlight then
										bM.Highlight:Destroy()
									end
									if bM.Billboard then
										bM.Billboard:Destroy()
									end
								end)
								a4[bL] = nil
							end
							local bL = bK.getExternalLib()
							if
								type(bL) == "table"
								and type(bL.Cache) == "table"
								and type(bL.RemoveTarget) == "function"
							then
								for bM in _pr(bL.Cache) do
									_pc(bL.RemoveTarget, bL, bM)
								end
							end
						end
					end
					do
						local bG = bA.Exec
						local bH = bA.Server
						local bI = bA.Movement
						local UI = bA.UI
						local bJ = aZ.ServerTab or aW.ServerTab
						local bK = aZ.CombatTab or aW.CombatTab
						local bL = aZ.TravelTab or aW.TravelTab
						local bM = aZ.RaidsSub or aW.RaidsSub
						local bN = aZ.GardenTab or aW.GardenTab
						local bO = aZ.EspTab or aW.EspTab
						if bJ and type(bJ.AddGroupbox) == "function" then
							local bP = bD("SOAntiKick")
								or bD("SORemoteSpy")
								or bD("SOAutoRejoin")
								or bD("SOMinPlayers")
								or bD("SOServerPick")
							if bP then
								local bQ = bJ:AddGroupbox("Hooks, Spy & Server Browser", "shield-check")
								if bD("SOAntiKick") then
									bQ:AddToggle("SOAntiKick", {
										Text = "Anti Kick",
										Description = "Blocks client-side LocalPlayer:Kick() calls",
										Default = a0.SOAntiKick == _T,
										Callback = function(bR)
											a0.SOAntiKick = bR == _T
											if bR then
												local bS, bT = bz.installNamecallHook()
												if not bS then
													a6(
														"Anti Kick",
														"Executor unsupported: " .. _ts(bT or "missing hookmetamethod"),
														3,
														"Info"
													)
												end
											end
										end,
									})
								end
								if bD("SORemoteSpy") then
									bQ:AddToggle("SORemoteSpy", {
										Text = "Remote Traffic Spy",
										Description = "Logs outbound FireServer/InvokeServer calls in memory",
										Default = a0.SORemoteSpy == _T,
										Callback = function(bR)
											a0.SORemoteSpy = bR == _T
											if bR then
												local bS = bz.installNamecallHook()
												a6(
													"Remote Spy",
													bS and "Recording outbound remotes"
														or "Hook bridge active (executor fallback)",
													2,
													"Info"
												)
											end
										end,
									})
								end
								if bD("SOAutoRejoin") then
									bQ:AddToggle("SOAutoRejoin", {
										Text = "Auto Rejoin on Disconnect",
										Description = "Saves your spot and rejoins on error prompt",
										Default = a0.SOAutoRejoin == _T,
										Callback = function(bR)
											a0.SOAutoRejoin = bR == _T
											if bR then
												bH.installAutoRejoin()
											else
												a9("Mod01_GuiErrorRejoin")
											end
										end,
									})
								end
								if bD("SOMinPlayers") then
									bQ:AddSlider("SOMinPlayers", {
										Text = "Server Hop Min Players",
										Default = a0.SOMinPlayers or 1,
										Min = 1,
										Max = 40,
										Decimals = 0,
										Callback = function(v)
											a0.SOMinPlayers = _tn(v) or 1
										end,
									})
								end
								if bD("SOServerPick") then
									bQ:AddDropdown("SOServerPick", {
										Text = "Public Servers",
										Values = { "Press Refresh" },
										Default = nil,
										Multi = _F,
										Callback = function(v)
											bH.pickByLabel(v)
										end,
									})
								end
								bQ:AddButton({
									Text = "Refresh Public Servers",
									Callback = function()
										local _, bR = bH.fetchPublicServers(a8("HopTo", "Smallest"))
										local bS = (#bR > 0) and bR or { "No servers found" }
										if
											aX
											and aX.Options
											and aX.Options.SOServerPick
											and type(aX.Options.SOServerPick.SetValues) == "function"
										then
											aX.Options.SOServerPick:SetValues(bS)
										end
										a6("Servers", "Loaded " .. _ts(#bR) .. " server(s)", 2, "Info")
									end,
								})
								bQ:AddButton({
									Text = "Join Selected Server",
									Callback = function()
										bH.joinJobId()
									end,
								})
								bQ:AddButton({
									Text = "Copy Job ID",
									Callback = function()
										bH.copyJobId()
									end,
								})
								bQ:AddButton({
									Text = "Copy Server Link",
									Callback = function()
										bH.copyServerLink()
									end,
								})
								bQ:AddButton({
									Text = "Executor & Memory Check",
									Callback = function()
										local bR = bG.getCompatibilityReport()
										local bS = bG.getMemoryUsageMb()
										local bT = bS and (" | Mem: " .. _ts(bS) .. " MB") or ""
										a6("Diagnostics", bR.summary .. bT, 4, "Info")
									end,
								})
							end
						end
						if bK and type(bK.AddGroupbox) == "function" then
							local bP = bD("SOParryDodge")
								or bD("SOParryVisual")
								or bD("SONoDashCooldown")
								or bD("SOPilotAuto")
								or bD("SOPilotRange")
								or bD("SOParrySilent")
							if bP then
								local bQ = bK:AddGroupbox("Parry Telemetry & Stand Extras", "cpu")
								if bD("SOParryDodge") then
									bQ:AddToggle("SOParryDodge", {
										Text = "Parry Dodge Fallback",
										Description = "Dashes out when parry is on cooldown",
										Default = a0.SOParryDodge == _T,
										Callback = function(v)
											a0.SOParryDodge = v == _T
										end,
									})
								end
								if bD("SOParryVisual") then
									bQ:AddToggle("SOParryVisual", {
										Text = "Parry Hitbox Visual",
										Default = a0.SOParryVisual == _T,
										Callback = function(v)
											a0.SOParryVisual = v == _T
										end,
									})
								end
								if bD("SOParrySilent") then
									bQ:AddToggle("SOParrySilent", {
										Text = "Silent Parry Notifications",
										Default = UI.Silent.IsEnabled(),
										Callback = function(v)
											if v then
												UI.Silent.Enable()
											else
												UI.Silent.Disable()
											end
										end,
									})
								end
								if bD("SONoDashCooldown") then
									bQ:AddToggle("SONoDashCooldown", {
										Text = "No Dash Cooldown",
										Default = a0.SONoDashCooldown == _T,
										Callback = function(v)
											a0.SONoDashCooldown = v == _T
										end,
									})
								end
								if bD("SOPilotAuto") then
									bQ:AddToggle("SOPilotAuto", {
										Text = "Auto Stand Pilot",
										Default = a0.SOPilotAuto == _T,
										Callback = function(v)
											a0.SOPilotAuto = v == _T
										end,
									})
								end
								if bD("SOPilotRange") then
									bQ:AddSlider("SOPilotRange", {
										Text = "Pilot Range",
										Default = a0.SOPilotRange or 150,
										Min = 30,
										Max = 400,
										Decimals = 0,
										Callback = function(v)
											a0.SOPilotRange = _tn(v) or 150
										end,
									})
								end
							end
						end
						if bL and type(bL.AddGroupbox) == "function" then
							local bP = bD("SOAntiFling") or bD("SOCharScale") or bD("SOBigHead") or bD("SOClickTP")
							if bP then
								local bQ = bL:AddGroupbox("Physics & Avatar Extras", "move")
								if bD("SOAntiFling") then
									bQ:AddToggle("SOAntiFling", {
										Text = "Anti Fling",
										Description = "Clamps extreme angular velocity spikes on your root",
										Default = a0.SOAntiFling == _T,
										Callback = function(v)
											a0.SOAntiFling = v == _T
										end,
									})
								end
								if bD("SOClickTP") then
									bQ:AddToggle("SOClickTP", {
										Text = "Ctrl + Click Teleport",
										Default = a0.SOClickTP == _T,
										Callback = function(v)
											a0.SOClickTP = v == _T
										end,
									})
								end
								if bD("SOBigHead") then
									bQ:AddToggle("SOBigHead", {
										Text = "Big Head (R15)",
										Default = a0.SOBigHead == _T,
										Callback = function(v)
											a0.SOBigHead = v == _T
											local ok, bR = bI.setBigHead(a0.SOBigHead)
											if not ok and bR then
												a6("Avatar", bR, 2, "Info")
											end
										end,
									})
								end
								if bD("SOCharScale") then
									bQ:AddSlider("SOCharScale", {
										Text = "Character Scale (R15)",
										Default = a0.SOCharScale or 1,
										Min = 0.5,
										Max = 2.5,
										Decimals = 1,
										Callback = function(v)
											a0.SOCharScale = _tn(v) or 1
											bI.setCharacterScale(a0.SOCharScale)
										end,
									})
								end
							end
						end
						if bM and type(bM.AddGroupbox) == "function" then
							local bP = bD("SORaidAutoReady")
								or bD("SORaidInstaKill")
								or bD("SORaidBossSkills")
								or bD("SORaidBackOff")
								or bD("SORaidBackOffAt")
							if bP then
								local bQ = bM:AddGroupbox("Raid Combat & Safety", "shield")
								if bD("SORaidAutoReady") then
									bQ:AddToggle("SORaidAutoReady", {
										Text = "Auto Ready in Raid",
										Default = a0.SORaidAutoReady ~= _F,
										Callback = function(v)
											a0.SORaidAutoReady = v == _T
										end,
									})
								end
								if bD("SORaidInstaKill") then
									bQ:AddToggle("SORaidInstaKill", {
										Text = "Raid Insta Kill",
										Default = a0.SORaidInstaKill == _T,
										Callback = function(v)
											a0.SORaidInstaKill = v == _T
										end,
									})
								end
								if bD("SORaidBossSkills") then
									bQ:AddToggle("SORaidBossSkills", {
										Text = "Use Skills on Raid Boss",
										Default = a0.SORaidBossSkills ~= _F,
										Callback = function(v)
											a0.SORaidBossSkills = v == _T
										end,
									})
								end
								if bD("SORaidBackOff") then
									bQ:AddToggle("SORaidBackOff", {
										Text = "Raid Low-HP Back Off",
										Default = a0.SORaidBackOff == _T,
										Callback = function(v)
											a0.SORaidBackOff = v == _T
										end,
									})
								end
								if bD("SORaidBackOffAt") then
									bQ:AddSlider("SORaidBackOffAt", {
										Text = "Back Off HP %",
										Default = a0.SORaidBackOffAt or 30,
										Min = 10,
										Max = 75,
										Decimals = 0,
										Suffix = "%",
										Callback = function(v)
											a0.SORaidBackOffAt = _tn(v) or 30
										end,
									})
								end
							end
						end
						if bN and type(bN.AddGroupbox) == "function" then
							local bP = bD("SORokaBuyFert")
								or bD("SORokaWalk")
								or bD("SORokaKeepCash")
								or bD("SOGangDeposit")
							if bP then
								local bQ = bN:AddGroupbox("Garden & Gang Economy", "sliders")
								if bD("SORokaBuyFert") then
									bQ:AddToggle("SORokaBuyFert", {
										Text = "Auto Buy Fertilizer",
										Default = a0.SORokaBuyFert ~= _F,
										Callback = function(v)
											a0.SORokaBuyFert = v == _T
										end,
									})
								end
								if bD("SORokaWalk") then
									bQ:AddToggle("SORokaWalk", {
										Text = "Walk Between Pots",
										Default = a0.SORokaWalk == _T,
										Callback = function(v)
											a0.SORokaWalk = v == _T
										end,
									})
								end
								if bD("SORokaKeepCash") then
									bQ:AddSlider("SORokaKeepCash", {
										Text = "Keep Minimum Cash",
										Default = a0.SORokaKeepCash or 2500,
										Min = 0,
										Max = 50000,
										Decimals = 0,
										Callback = function(v)
											a0.SORokaKeepCash = _tn(v) or 2500
										end,
									})
								end
								if bD("SOGangDeposit") then
									bQ:AddToggle("SOGangDeposit", {
										Text = "Auto Deposit Gang Earnings",
										Default = a0.SOGangDeposit == _T,
										Callback = function(v)
											a0.SOGangDeposit = v == _T
										end,
									})
								end
							end
						end
						if bO and type(bO.AddGroupbox) == "function" then
							local bP = bD("SOESPNearest") or bD("SOMobESPNearest")
							if bP then
								local bQ = bO:AddGroupbox("ESP Filtering", "filter")
								if bD("SOESPNearest") then
									bQ:AddToggle("SOESPNearest", {
										Text = "Only Nearest Player",
										Default = a0.SOESPNearest == _T,
										Callback = function(v)
											a0.SOESPNearest = v == _T
										end,
									})
								end
								if bD("SOMobESPNearest") then
									bQ:AddToggle("SOMobESPNearest", {
										Text = "Only Nearest Mob",
										Default = a0.SOMobESPNearest == _T,
										Callback = function(v)
											a0.SOMobESPNearest = v == _T
										end,
									})
								end
							end
						end
					end
					do
						local bG = bA.Exec
						local bH = bA.Scheduler
						local bI = bA.Server
						local bJ = bA.Movement
						local bK = bA.ESP
						local UI = bA.UI
						UI.Silent.LoadFromFile()
						bz.bindCharacterLifecycle()
						bz.attachRemoteStateListeners()
						bz.installChatHooks(function(bL)
							if bL:sub(1, 1) ~= "!" then
								return
							end
							local bM = bL:match("^!(%S+)")
							if not bM then
								return
							end
							bM = _slw(bM)
							if bM == "rejoin" or bM == "rj" then
								bI.rejoin()
							elseif bM == "hop" then
								bI.hop(a8("HopTo", "Smallest"))
							elseif bM == "spot" then
								local bN = bI.saveRejoinSpot()
								a6(
									"Spot",
									bN and "Saved current position" or "No character root",
									2,
									bN and "Success" or "Error"
								)
							elseif bM == "uptime" then
								a6(
									"Server",
									"Uptime: "
										.. bA.Util.formatDuration(by.getServerUptime())
										.. " ("
										.. by.getServerType()
										.. ")",
									3,
									"Info"
								)
							end
						end)
						if bh and bh.InputBegan then
							bC(
								"Mod01_ClickTP",
								bh.InputBegan:Connect(function(bL, bM)
									if S.Unloaded or bM or not a8("SOClickTP", _F) then
										return
									end
									if bL and bL.UserInputType == Enum.UserInputType.MouseButton1 then
										local bN = bh:IsKeyDown(Enum.KeyCode.LeftControl)
											or bh:IsKeyDown(Enum.KeyCode.RightControl)
										if bN and bx then
											local bO, bP = _pc(bx.GetMouse, bx)
											if bO and bP and bP.Hit then
												local bQ = by.getRoot()
												if bQ then
													bQ.CFrame = _cf(bP.Hit.Position + _vn(0, 3, 0))
												end
											end
										end
									end
								end)
							)
						end
						if a8("SOAutoRejoin", _F) then
							bI.installAutoRejoin()
						end
						if a8("SOAntiKick", _F) then
							bz.installNamecallHook()
						end
						local bL = 0
						_tin(S.StepHooks, {
							name = "Mod01_StandOutStep",
							fn = function(dt)
								if S.Unloaded or (aX and aX.Unloaded) then
									return
								end
								bH.step(dt)
								if a8("SOAntiFling", _F) then
									local bM = by.getRoot()
									if bM then
										bJ.clampAngularVelocity(bM, 75)
									end
								end
								if a8("SONoDashCooldown", _F) then
									local bM = by.getCharacter()
									if bM and bM:GetAttribute("DashCooldown") ~= nil then
										_pc(bM.SetAttribute, bM, "DashCooldown", 0)
									end
								end
								if a8("SORaidBackOff", _F) and a8("SOAutoRaid", _F) then
									local bM = by.getHumanoid()
									local bN = by.getRoot()
									if bM and bN and bM.MaxHealth > 0 and bM.Health > 0 then
										local bO = (bM.Health / bM.MaxHealth) * 100
										local bP = _tn(a8("SORaidBackOffAt", 30)) or 30
										local bQ = bG.now()
										if bO <= bP and (bQ - bL) >= 2 then
											bL = bQ
											bN.CFrame = bN.CFrame + _vn(0, 45, 0)
											bN.AssemblyLinearVelocity = _V3.zero
										end
									end
								end
							end,
						})
						local bM = 0
						_tin(S.RenderHooks, {
							name = "Mod01_StandOutRender",
							fn = function()
								if S.Unloaded or (aX and aX.Unloaded) then
									return
								end
								local bN = bG.now()
								if (bN - bM) < 0.25 then
									return
								end
								bM = bN
								local bO = bz.State
								if a8("SOParryVisual", _F) and bO and type(bO.ParryTimestamps) == "table" then
									for bP, ts in _pr(bO.ParryTimestamps) do
										if (bN - ts) > 3 or not (_tf(bP) == "Instance" and bP.Parent) then
											bO.ParryTimestamps[bP] = nil
										end
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							a0.SOAntiKick = _F
							a0.SORemoteSpy = _F
							a0.SOAutoRejoin = _F
							a0.SOAntiFling = _F
							a0.SOClickTP = _F
							bH.shutdown()
							bz.uninstallAll()
							bK.teardown()
							for _, bN in _ip(bB) do
								if
									bN
									and (
										_tf(bN) == "RBXScriptConnection"
										or (type(bN) == "table" and type(bN.Disconnect) == "function")
									)
								then
									_pc(bN.Disconnect, bN)
								end
							end
							table.clear(bB)
							for _, bN in _ip(by.Listeners) do
								if bN and type(bN.Disconnect) == "function" then
									_pc(bN.Disconnect, bN)
								end
							end
							table.clear(by.Listeners)
							a9("Mod01_CharAdded")
							a9("Mod01_HumStateChanged")
							a9("Mod01_ToolActivated")
							a9("Mod01_LocalChatted")
							a9("Mod01_TextChatMsg")
							a9("Mod01_GuiErrorRejoin")
							a9("Mod01_PinPart")
							a9("Mod01_ClickTP")
							table.clear(by.Cache)
							table.clear(by.ModuleCache)
						end)
						_tks(function()
							if not S.Unloaded then
								a7("InitRemoteScan", by.scanAllRemotes)
							end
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
					if type(aW) ~= "table" then
						return
					end
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S or {}
					local a0 = aW.State or {}
					local a1 = aW.Connections or {}
					local a2 = aW.SavedOriginals or {}
					local a3 = aW.Players or game:GetService("Players")
					local a4 = aW.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a5 = aW.RunService or game:GetService("RunService")
					local a6 = aW.TweenService or game:GetService("TweenService")
					local a7 = aW.UserInputService or game:GetService("UserInputService")
					local a8 = aW.ProximityPromptService or game:GetService("ProximityPromptService")
					local a9 = aW.TeleportService or game:GetService("TeleportService")
					local a_ = aW.HttpService or game:GetService("HttpService")
					local ba = aW.VirtualUser or game:GetService("VirtualUser")
					local bc = aW.VirtualInputManager or game:GetService("VirtualInputManager")
					local bd = aW.LocalPlayer or (a3 and a3.LocalPlayer)
					local be = aW.FarmTab or aZ.FarmTab
					local bf = aW.FarmMobsSub or aZ.FarmMobsSub or be
					local bh = aW.FarmQuestsSub or aZ.FarmQuestsSub or be
					local bi = aW.FarmItemsSub or aZ.FarmItemsSub or be
					local bj = aW.FarmPrioritySub or aZ.FarmPrioritySub or be
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					aW.FarmExt = aW.FarmExt or {}
					local bk = aW.FarmExt
					bk.Version = "2.0.0"
					bk.Data = bk.Data or {}
					bk.Utils = bk.Utils or {}
					bk.Combat = bk.Combat or {}
					bk.Mobs = bk.Mobs or {}
					bk.Quests = bk.Quests or {}
					bk.Items = bk.Items or {}
					bk.Priority = bk.Priority or {}
					bk.UI = bk.UI or {}
					bk.Runtime = bk.Runtime
						or {
							Owner = nil,
							OwnerSince = 0,
							SettingFlags = {},
							TempConns = {},
							MissingRemotesNotified = {},
							EventCooldowns = {},
							SkillCooldowns = {},
							Anchor = { active = _F, cframe = nil, underDepth = 0, conn = nil },
							MobFSM = {
								phase = "IDLE",
								status = "Idle",
								target = nil,
								lockUntil = 0,
								lockHard = _F,
								backingOff = _F,
								kills = 0,
								lastStepAt = 0,
								lastKillAt = 0,
								lastLootAt = 0,
							},
							BossFSM = {
								phase = "IDLE",
								status = "Boss up: none",
								target = nil,
								lastSeenAt = 0,
								lastSnapshotAt = 0,
								lastThrowAt = 0,
								kills = 0,
								backingOff = _F,
								hopPending = _F,
							},
							StoryFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastDialogueAt = 0,
								lastClaimAt = 0,
								completedSteps = 0,
							},
							SideFSM = { phase = "IDLE", status = "Idle", lastStepAt = 0, lastOpenAt = 0, completedCount = 0 },
							ProgressionFSM = {
								lastStatAt = 0,
								lastSkillAt = 0,
								lastEquipAt = 0,
								lastEventPollAt = 0,
								statUpgrades = 0,
								skillUpgrades = 0,
								eventsSeen = 0,
							},
							ItemFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastFoundAt = 0,
								pickedCount = 0,
								recentLog = {},
							},
							ArrowFSM = { phase = "IDLE", status = "Idle", lastStepAt = 0, lastBuyAt = 0, collectedCount = 0 },
							RollFSM = { phase = "IDLE", status = "Idle", lastStepAt = 0, rolls = 0, lastStand = "" },
							MeteorFSM = { phase = "IDLE", status = "Idle", lastStepAt = 0, lastSeenAt = 0, lootedCount = 0 },
							BuriedFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastFoundAt = 0,
								dugCount = 0,
								nodeIndex = 1,
							},
							CraftFSM = { phase = "IDLE", status = "Idle", lastStepAt = 0, lastBuyAt = 0, craftedCount = 0 },
							HowlerFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								openedCases = {},
								openedCount = 0,
								failedSpots = {},
							},
							PriorityFSM = {
								phase = "IDLE",
								status = "Off",
								activeTask = nil,
								taskStartedAt = 0,
								lastSwitchAt = 0,
								lastStepAt = 0,
								cycles = 0,
							},
							Overlay = { lastRenderAt = 0, activeSummary = "Idle" },
						}
					do
						local bl = {
							SOMobPicks = {},
							SOFarmPosition = "Behind",
							SOFarmDistance = 4,
							SOFarmSummon = _T,
							SOFarmSkills = _T,
							SOFarmHeavy = _F,
							SOFarmBackOff = _F,
							SOFarmBackOffAt = 28,
							SOFarmBackOffHealTo = 65,
							SOFarmStandUnder = _F,
							SOFarmUnderDepth = 5,
							SOFarmTargetLock = _T,
							SOFarmAutoLootDrops = _T,
							SOFarmMaxMobDist = 1500,
							SOFarmSkillKeys = "E, T, Y, G",
							SOFarmSkillCooldown = 0.35,
							SOFarmInstaKill = _F,
							SOFarmIKThreshold = 25,
							SOMobFarm = _F,
							SOBossPicks = {},
							SOBossFarm = _F,
							SOBossThrow = _F,
							SOFarmThrowRange = 90,
							SOBossHop = _F,
							SOBossHopAfter = 45,
							SOFarmResume = _F,
							SOStoryFarm = _F,
							SOStoryAutoInteract = _T,
							SOStoryMaxWait = 20,
							SOSideFarm = _F,
							SOSideRepeat = _F,
							SOQuestAutoDialogue = _T,
							SOQuestAutoClaim = _T,
							SOQuestAutoHaltOnRaid = _T,
							SOEventNotifier = _F,
							SOEventWebhook = _F,
							SOAutoStats = _F,
							SOAutoStat = "Strength",
							SOAutoSkills = _F,
							SOAutoSkillBranch = "Stand",
							SOAutoEquipBest = _F,
							SOItemPicks = {},
							SOItemAny = _T,
							SOItemFarm = _F,
							SOItemHop = _F,
							SOItemHopAfter = 30,
							SOArrowFarm = _F,
							SOArrowBuyDetector = _F,
							SOArrowAutoUse = _F,
							SOAutoRoll = _F,
							SORollArrow = _T,
							SORollKeepLegendary = _T,
							SORollWant = {},
							SOMeteorFarm = _F,
							SOMeteorHop = _F,
							SOMeteorHopAfter = 45,
							SOMeteorClearRadius = 55,
							SOBuriedFarm = _F,
							SOBuriedHop = _F,
							SOBuriedHopAfter = 40,
							SOAutoCraft = _F,
							SOCraftBuy = _F,
							SOCraftRecipe = "Mysterious Arrow",
							SOHowlerCaseFarm = _F,
							SOHowlerHopWhenDone = _F,
							SOItemWebhook = _F,
							SOItemWebhookUrl = "",
							SOItemMinRarity = "Rare",
							SOPriority = _F,
							PriorityOrder = { "Raid", "Boss", "Meteor", "Bounty", "Roka", "Item", "Buried", "Mob" },
							SOPriorityStayOnTarget = _T,
							SOPrioritySwitchDelay = 2.0,
							SOPriorityMaxTaskTime = 45,
							SOPriorityPauseOnRaid = _T,
							SOPriorityAutoResume = _T,
						}
						for bm, bn in _pr(bl) do
							if a0[bm] == nil then
								if type(bn) == "table" then
									local bo = {}
									for k, v in _pr(bn) do
										bo[k] = v
									end
									a0[bm] = bo
								else
									a0[bm] = bn
								end
							end
						end
					end
					do
						local U = bk.Utils
						local bl = bk.Runtime
						function U.resolveExecGlobal(bm)
							local bn = _rg(_G, bm)
							if bn ~= nil then
								return bn
							end
							local bo = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bo) == "function" then
								local ok, bq = _pc(bo)
								if ok and type(bq) == "table" and bq[bm] ~= nil then
									return bq[bm]
								end
							end
							return nil
						end
						function U.getFlag(bm, bn)
							if type(aW.getFlag) == "function" then
								local v = aW.getFlag(bm, nil)
								if v ~= nil then
									return v
								end
							end
							if type(a0) == "table" and a0[bm] ~= nil then
								return a0[bm]
							end
							local bo = aX and aX.Flags
							if type(bo) == "table" and bo[bm] ~= nil then
								return bo[bm]
							end
							local bq = aX and aX.Options and aX.Options[bm]
							if type(bq) == "table" and bq.Value ~= nil then
								return bq.Value
							end
							return bn
						end
						function U.hasControl(bm)
							local bn = aX and aX.Options
							local bo = aX and aX.Toggles
							return (not bn or bn[bm] == nil) and (not bo or bo[bm] == nil)
						end
						function U.notify(bm, bn, bo)
							if aX and type(aX.Notify) == "function" then
								_pc(
									aX.Notify,
									aX,
									{ Title = _ts(bm or "STAND OUT"), Description = _ts(bn or ""), Time = _tn(bo) or 3 }
								)
							end
						end
						function U.setStatus(bm)
							if type(aW.setStatus) == "function" then
								_pc(aW.setStatus, _ts(bm or "Idle"))
							elseif a2.StatusLabel and type(a2.StatusLabel.SetText) == "function" then
								_pc(a2.StatusLabel.SetText, a2.StatusLabel, "Status: " .. _ts(bm or "Idle"))
							end
							if aX and type(aX.SetStatus) == "function" then
								_pc(aX.SetStatus, aX, _ts(bm or "Idle"))
							end
							bl.Overlay.activeSummary = _ts(bm or "Idle")
						end
						local function bm(a, b)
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
						function U.safeSetValue(bn, bo)
							if bl.SettingFlags[bn] then
								return _F
							end
							local bq = aX and aX.Options and aX.Options[bn]
							if type(bq) ~= "table" or type(bq.SetValue) ~= "function" then
								a0[bn] = bo
								return _F
							end
							if bm(bq.Value, bo) then
								return _T
							end
							bl.SettingFlags[bn] = _T
							local ok = _pc(bq.SetValue, bq, bo)
							bl.SettingFlags[bn] = nil
							return ok
						end
						function U.getHttpRequest()
							local bn = U.resolveExecGlobal("request") or U.resolveExecGlobal("http_request")
							if type(bn) == "function" then
								return bn
							end
							local bo = U.resolveExecGlobal("syn")
							if type(bo) == "table" and type(bo.request) == "function" then
								return bo.request
							end
							local bq = U.resolveExecGlobal("http")
							if type(bq) == "table" and type(bq.request) == "function" then
								return bq.request
							end
							return nil
						end
						function U.fsExists(bn)
							local bo = U.resolveExecGlobal("isfile")
							if type(bo) ~= "function" then
								return _F
							end
							local ok, bq = _pc(bo, bn)
							return ok and bq == _T
						end
						function U.fsRead(bn)
							local bo = U.resolveExecGlobal("readfile")
							if type(bo) ~= "function" or not U.fsExists(bn) then
								return nil
							end
							local ok, bq = _pc(bo, bn)
							if ok and type(bq) == "string" then
								return bq
							end
							return nil
						end
						function U.fsEnsureFolder(bn)
							local bo = U.resolveExecGlobal("isfolder")
							local bq = U.resolveExecGlobal("makefolder")
							if type(bq) ~= "function" then
								return _F
							end
							local bs = _F
							if type(bo) == "function" then
								local ok, bt = _pc(bo, bn)
								bs = ok and bt == _T
							end
							if not bs then
								_pc(bq, bn)
							end
							return _T
						end
						function U.fsWrite(bn, bo)
							local bq = U.resolveExecGlobal("writefile")
							if type(bq) ~= "function" then
								return _F
							end
							U.fsEnsureFolder("KatalystHub")
							U.fsEnsureFolder("KatalystHub/StandOut")
							local ok = _pc(bq, bn, _ts(bo))
							return ok
						end
						function U.fsDelete(bn)
							local bo = U.resolveExecGlobal("delfile")
							if type(bo) ~= "function" or not U.fsExists(bn) then
								return _F
							end
							local ok = _pc(bo, bn)
							return ok
						end
						function U.safeJsonEncode(bn)
							if not a_ or type(a_.JSONEncode) ~= "function" then
								return nil
							end
							local ok, bo = _pc(a_.JSONEncode, a_, bn)
							if ok and type(bo) == "string" then
								return bo
							end
							return nil
						end
						function U.safeJsonDecode(bn)
							if type(bn) ~= "string" or #bn == 0 then
								return nil
							end
							if not a_ or type(a_.JSONDecode) ~= "function" then
								return nil
							end
							local ok, bo = _pc(a_.JSONDecode, a_, bn)
							if ok and type(bo) == "table" then
								return bo
							end
							return nil
						end
						function U.formatCommas(n)
							local bn = _mf(_tn(n) or 0)
							local bo = _ts(_ma(bn))
							local bq = bo:reverse():gsub("(%d%d%d)", "%1,"):reverse()
							if bq:sub(1, 1) == "," then
								bq = bq:sub(2)
							end
							if bn < 0 then
								return "-" .. bq
							end
							return bq
						end
						function U.formatDuration(bn)
							local s = _mx(0, _mf(_tn(bn) or 0))
							if s < 60 then
								return _sf("%ds", s)
							end
							local bo = _mf(s / 60)
							local bq = s % 60
							if bo < 60 then
								return _sf("%dm %02ds", bo, bq)
							end
							local bs = _mf(bo / 60)
							return _sf("%dh %02dm", bs, bo % 60)
						end
						function U.getCharacter()
							return bd and bd.Character
						end
						function U.getRoot(bn)
							local bo = bn or U.getCharacter()
							if not bo or _tf(bo) ~= "Instance" then
								return nil
							end
							local bq = bo:FindFirstChild("HumanoidRootPart")
							if bq then
								return bq
							end
							return bo.PrimaryPart
						end
						function U.getHumanoid(bn)
							local bo = bn or U.getCharacter()
							if not bo or _tf(bo) ~= "Instance" then
								return nil
							end
							return bo:FindFirstChildOfClass("Humanoid")
						end
						function U.isAlive()
							local bn = U.getCharacter()
							if not bn or not bn.Parent then
								return _F
							end
							local bo = U.getRoot(bn)
							local bq = U.getHumanoid(bn)
							if not bo or not bq then
								return _F
							end
							return (_tn(bq.Health) or 0) > 0
						end
						function U.getHealthPct()
							local bn = U.getHumanoid()
							if not bn then
								return 100
							end
							local bo = _tn(bn.MaxHealth) or 100
							if bo <= 0 then
								return 100
							end
							local hp = _tn(bn.Health) or 0
							return _mc((hp / bo) * 100, 0, 100)
						end
						function U.safeZeroVelocity(bn)
							if not bn then
								return
							end
							_pc(function()
								bn.AssemblyLinearVelocity = _V3.zero
							end)
							if bn.AssemblyAngularVelocity ~= nil then
								_pc(function()
									bn.AssemblyAngularVelocity = _V3.zero
								end)
							end
						end
						function U.getAngularSpeed(bn)
							if not bn then
								return 0
							end
							local av = bn.AssemblyAngularVelocity
							if
								av ~= nil and (_tf(av) == "Vector3" or (type(av) == "table" and av.Magnitude ~= nil))
							then
								return _tn(av.Magnitude) or 0
							end
							return 0
						end
						function U.getTotalMemoryMb()
							local ok, bn = _pc(function()
								return game:GetService("Stats")
							end)
							if ok and bn and type(bn.GetTotalMemoryUsageMb) == "function" then
								local bo, mb = _pc(bn.GetTotalMemoryUsageMb, bn)
								if bo and type(mb) == "number" then
									return mb
								end
							end
							return 0
						end
						function U.waitUntil(bn, bo, bq, bs)
							local bt = _tn(bo) or 5
							local bu = _mx(0.02, _tn(bq) or 0.1)
							local bw = _mx(1, math.ceil(bt / bu) + 8)
							local t0 = os.clock()
							local bx = 0
							while (os.clock() - t0) < bt and bx < bw do
								bx += 1
								if aX and aX.Unloaded then
									return nil
								end
								if type(bs) == "function" then
									local by, bz = _pc(bs)
									if by and bz then
										return nil
									end
								end
								local by, bz = _pc(bn)
								if by and bz then
									return bz
								end
								_tkw(bu)
							end
							return nil
						end
						function U.findRemote(bn)
							if type(aW.findRemote) == "function" then
								local ok, r = _pc(aW.findRemote, bn)
								if ok and r then
									return r
								end
							end
							if not a4 then
								return nil
							end
							local bo = a4:FindFirstChild("Remotes")
							if bo then
								local bq = bo:FindFirstChild(bn, _T)
								if bq then
									return bq
								end
							end
							for _, bq in _ip(a4:GetDescendants()) do
								if bq.Name == bn and (bq:IsA("RemoteEvent") or bq:IsA("RemoteFunction")) then
									return bq
								end
							end
							return nil
						end
						function U.fireRemoteSafe(bn, bo, ...)
							local bq = U.findRemote(bn)
							if not bq then
								if bo and not bl.MissingRemotesNotified[bn] then
									bl.MissingRemotesNotified[bn] = _T
									U.notify("Remote Notice", _sf("Remote '%s' not found in this server", _ts(bn)), 3)
								end
								return _F, nil
							end
							if bq:IsA("RemoteEvent") then
								local ok = _pc(bq.FireServer, bq, ...)
								return ok, nil
							elseif bq:IsA("RemoteFunction") then
								local bs = table.pack(...)
								local ok, bt = _pc(function()
									return bq:InvokeServer(table.unpack(bs, 1, bs.n))
								end)
								return ok, bt
							end
							return _F, nil
						end
						function U.inRaidServer()
							if workspace:GetAttribute("TrainRaidServer") ~= nil then
								return _T
							end
							if a0.SOAutoRaid == _T then
								return _T
							end
							local bn = workspace:FindFirstChild("Game")
							if bn and bn:FindFirstChild("TrainRaid") then
								return _T
							end
							return _F
						end
						function U.inCar()
							local bn = U.getHumanoid()
							local bo = bn and bn.SeatPart
							if not bo then
								return _F
							end
							local bq = workspace:FindFirstChild("Game")
							local bs = bq and bq:FindFirstChild("Vehicles")
							if bs and bo:IsDescendantOf(bs) then
								return _T
							end
							return _F
						end
						function U.exitVehicle()
							local bn = U.getHumanoid()
							if not bn or not bn.SeatPart then
								return
							end
							local bo = workspace:FindFirstChild("Game")
							local bq = bo and bo:FindFirstChild("Vehicles")
							local bs = bn.SeatPart:FindFirstAncestorOfClass("Model")
							local bt = 0
							while bs and bs.Parent and bs.Parent ~= bq and bs.Parent ~= workspace and bt < 8 do
								bt += 1
								bs = bs.Parent
							end
							if bq and bs and bs.Parent == bq then
								U.fireRemoteSafe("Vehicles", _F, "Exit", bs)
								_tkw(0.2)
							end
							if bn.SeatPart then
								_pc(function()
									bn.Sit = _F
									bn.Jump = _T
								end)
							end
						end
						function U.raycastGround(bn, bo)
							local bq = workspace:FindFirstChild("Game")
							local bs = {}
							local bt = U.getCharacter()
							if bt then
								_tin(bs, bt)
							end
							if bq then
								for _, bu in _ip({ "Players", "Stands", "NPCs" }) do
									local bw = bq:FindFirstChild(bu)
									if bw then
										_tin(bs, bw)
									end
								end
							end
							local bu = _RP.new()
							bu.FilterType = Enum.RaycastFilterType.Exclude
							bu.FilterDescendantsInstances = bs
							bu.RespectCanCollide = _T
							local bw = workspace:Raycast(bn, _vn(0, -(_tn(bo) or 120), 0), bu)
							if bw and bw.Position then
								return bw.Position
							end
							return nil
						end
						function U.getPositionOf(bn)
							if not bn then
								return nil
							end
							if _tf(bn) == "Vector3" then
								return bn
							elseif _tf(bn) == "CFrame" then
								return bn.Position
							elseif _tf(bn) == "Instance" then
								if bn:IsA("BasePart") then
									return bn.Position
								elseif bn:IsA("Model") then
									local bo = bn:FindFirstChild("HumanoidRootPart") or bn.PrimaryPart
									if bo and bo:IsA("BasePart") then
										return bo.Position
									end
									local ok, bq = _pc(bn.GetPivot, bn)
									if ok and bq then
										return bq.Position
									end
								elseif bn:IsA("ProximityPrompt") or bn:IsA("ClickDetector") then
									return U.getPositionOf(bn.Parent)
								elseif bn.Parent then
									return U.getPositionOf(bn.Parent)
								end
							end
							return nil
						end
						function U.getCFrameOf(bn)
							if not bn then
								return nil
							end
							if _tf(bn) == "CFrame" then
								return bn
							elseif _tf(bn) == "Vector3" then
								return _cf(bn)
							elseif _tf(bn) == "Instance" then
								if bn:IsA("BasePart") then
									return bn.CFrame
								elseif bn:IsA("Model") then
									local bo = bn:FindFirstChild("HumanoidRootPart") or bn.PrimaryPart
									if bo and bo:IsA("BasePart") then
										return bo.CFrame
									end
									local ok, bq = _pc(bn.GetPivot, bn)
									if ok and bq then
										return bq
									end
								elseif bn.Parent then
									return U.getCFrameOf(bn.Parent)
								end
							end
							return nil
						end
						function U.requestStreamAround(bn, bo)
							if not bn then
								return _T
							end
							local bq = _F
							_tks(function()
								if type(workspace.RequestStreamAroundAsync) == "function" then
									_pc(workspace.RequestStreamAroundAsync, workspace, bn, 2)
								end
								bq = _T
							end)
							local ok = U.waitUntil(function()
								return bq
							end, bo or 1.2, 0.05)
							return ok == _T
						end
						function U.setAnchor(cf, bn)
							local bo = bl.Anchor
							bo.cframe = cf
							bo.underDepth = _tn(bn) or 0
							bo.active = (cf ~= nil)
							local bq = U.getRoot()
							if bq and cf then
								local bs = cf
								if bo.underDepth > 0 then
									local bt = U.raycastGround(cf.Position + _vn(0, 12, 0), 80)
									if bt then
										local bu = _mn(cf.Position.Y, bt.Y - bo.underDepth)
										bs = _cf(cf.Position.X, bu, cf.Position.Z)
									end
								end
								bq.CFrame = bs
								U.safeZeroVelocity(bq)
							end
						end
						function U.clearAnchor()
							local bn = bl.Anchor
							bn.active = _F
							bn.cframe = nil
							bn.underDepth = 0
						end
						function U.moveToTarget(bn, bo)
							local bq = U.getRoot()
							local cf = U.getCFrameOf(bn)
							if not bq or not cf then
								return _F
							end
							if U.inCar() then
								U.exitVehicle()
							end
							local bs = cf
							if bo and bo > 0 then
								local bt = U.raycastGround(cf.Position + _vn(0, 15, 0), 90)
								if bt then
									bs = _cf(cf.Position.X, _mn(cf.Position.Y, bt.Y - bo), cf.Position.Z)
								else
									bs = cf * _cf(0, -bo, 0)
								end
							end
							local bt = (bq.Position - bs.Position).Magnitude
							if bt <= 36 then
								bq.CFrame = bs
								U.safeZeroVelocity(bq)
								return _T
							end
							if bt > 450 then
								U.requestStreamAround(bs.Position, 0.8)
							end
							if a6 then
								local bu = _mc(bt / 260, 0.08, 2.2)
								local tw = a6:Create(bq, _tw(bu, Enum.EasingStyle.Linear), { CFrame = bs })
								tw:Play()
								if tw.Completed and type(tw.Completed.Wait) == "function" then
									tw.Completed:Wait()
								end
								U.safeZeroVelocity(bq)
								return _T
							end
							bq.CFrame = bs
							U.safeZeroVelocity(bq)
							return _T
						end
						function U.firePromptSafe(bn, bo)
							if not bn or _tf(bn) ~= "Instance" or not bn:IsA("ProximityPrompt") or not bn.Enabled then
								return _F
							end
							local bq = U.resolveExecGlobal("fireproximityprompt")
							if type(bq) ~= "function" then
								return _F
							end
							local bs = _tn(bo) or 2.5
							local bt = os.clock()
							local bu = 0
							local bw = 25
							while bn.Parent and bn.Enabled and (os.clock() - bt) < bs and bu < bw do
								bu += 1
								_pc(bq, bn)
								_tkw(0.08)
								if not bn.Parent or not bn.Enabled then
									return _T
								end
							end
							return not bn.Parent or not bn.Enabled
						end
						function U.fireClickSafe(bn)
							if not bn or _tf(bn) ~= "Instance" then
								return _F
							end
							local cd = bn:IsA("ClickDetector") and bn or bn:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local bo = U.resolveExecGlobal("fireclickdetector")
							if type(bo) == "function" then
								local ok = _pc(bo, cd)
								if ok then
									return _T
								end
							end
							local bq = U.resolveExecGlobal("getconnections")
							if type(bq) == "function" and cd.MouseClick then
								local bs, bt = _pc(bq, cd.MouseClick)
								if bs and type(bt) == "table" then
									for _, bu in _ip(bt) do
										if bu and type(bu.Function) == "function" then
											_pc(bu.Function)
											return _T
										end
									end
								end
							end
							return _F
						end
						function U.fireTouchSafe(bn)
							local bo = U.getRoot()
							if not bo or not bn or _tf(bn) ~= "Instance" then
								return _F
							end
							local bq = bn:IsA("BasePart") and bn or bn:FindFirstChildWhichIsA("BasePart", _T)
							if not bq then
								return _F
							end
							local bs = U.resolveExecGlobal("firetouchinterest")
							if type(bs) ~= "function" then
								return _F
							end
							_pc(bs, bo, bq, 0)
							_tkw(0.02)
							_pc(bs, bo, bq, 1)
							return _T
						end
						function U.pressKeySafe(bn, bo)
							if bc and type(bc.SendKeyEvent) == "function" then
								_pc(function()
									bc:SendKeyEvent(_T, bn, _F, game)
									if bo and bo > 0 then
										_tkw(bo)
									end
									bc:SendKeyEvent(_F, bn, _F, game)
								end)
							end
						end
						function U.parseKeyList(bn)
							local bo = {
								E = Enum.KeyCode.E,
								R = Enum.KeyCode.R,
								T = Enum.KeyCode.T,
								Y = Enum.KeyCode.Y,
								G = Enum.KeyCode.G,
								H = Enum.KeyCode.H,
								Z = Enum.KeyCode.Z,
								X = Enum.KeyCode.X,
								C = Enum.KeyCode.C,
								V = Enum.KeyCode.V,
								F = Enum.KeyCode.F,
							}
							local bq = {}
							for bs in string.gmatch(_ts(bn or "E, T, Y, G"), "[%a%d]+") do
								local bt = bo[bs:upper()]
								if bt then
									_tin(bq, bt)
								end
							end
							if #bq == 0 then
								bq = { Enum.KeyCode.E, Enum.KeyCode.T, Enum.KeyCode.Y, Enum.KeyCode.G }
							end
							return bq
						end
						function U.getPlayerAttr(bn, bo)
							if bd and type(bd.GetAttribute) == "function" then
								local v = bd:GetAttribute(bn)
								if v ~= nil then
									return v
								end
							end
							local bq = U.getCharacter()
							if bq and type(bq.GetAttribute) == "function" then
								local v = bq:GetAttribute(bn)
								if v ~= nil then
									return v
								end
							end
							return bo
						end
						function U.getStandName()
							local bn = U.getCharacter()
							if bn and type(bn.GetAttribute) == "function" then
								local s = bn:GetAttribute("Stand")
								if s and _ts(s) ~= "" and _ts(s) ~= "None" then
									return _ts(s)
								end
							end
							if bd and type(bd.GetAttribute) == "function" then
								local s = bd:GetAttribute("Stand")
								if s and _ts(s) ~= "" and _ts(s) ~= "None" then
									return _ts(s)
								end
							end
							return nil
						end
						function U.getPlayerLevel()
							local bn = _tn(U.getPlayerAttr("Level", nil))
							if bn then
								return bn
							end
							local ls = bd and bd:FindFirstChild("leaderstats")
							if ls then
								local bo = ls:FindFirstChild("Level") or ls:FindFirstChild("Lvl")
								if bo and bo.Value ~= nil then
									return _tn(bo.Value) or 1
								end
							end
							return 1
						end
						function U.getDalas()
							local d = _tn(U.getPlayerAttr("Dalas", nil))
								or _tn(U.getPlayerAttr("Yen", nil))
								or _tn(U.getPlayerAttr("Cash", nil))
							if d then
								return d
							end
							local ls = bd and bd:FindFirstChild("leaderstats")
							if ls then
								local bn = ls:FindFirstChild("Dalas")
									or ls:FindFirstChild("Yen")
									or ls:FindFirstChild("Cash")
								if bn and bn.Value ~= nil then
									return _tn(bn.Value) or 0
								end
							end
							return 0
						end
						function U.countInventoryItem(bn)
							local q = _ts(bn or ""):lower()
							if #q == 0 then
								return 0
							end
							local bo = 0
							local bq = {}
							if bd then
								local bp = bd:FindFirstChild("Backpack")
								if bp then
									_tin(bq, bp)
								end
							end
							local bs = U.getCharacter()
							if bs then
								_tin(bq, bs)
							end
							for _, bt in _ip(bq) do
								for _, bu in _ip(bt:GetChildren()) do
									if bu.Name:lower():find(q, 1, _T) then
										local bw = _tn(bu:GetAttribute("Amount")) or _tn(bu:GetAttribute("Count")) or 1
										bo += _mx(1, bw)
									end
								end
							end
							return bo
						end
						function U.claimOwnership(bn)
							local bo = bl.Owner
							if bo == nil or bo == bn then
								bl.Owner = bn
								bl.OwnerSince = os.clock()
								return _T
							end
							return _F
						end
						function U.releaseOwnership(bn)
							if bl.Owner == bn or bn == nil then
								bl.Owner = nil
								bl.OwnerSince = 0
							end
						end
					end
					do
						local D = bk.Data
						D.KNOWN_BOSSES = aW.KNOWN_BOSSES or {
								"Jotaro",
								"DIO",
								"Highway Star",
								"Howler",
								"Kira",
								"Diavolo",
							}
						D.ARROW_SPOTS = aW.ARROW_SPOTS
							or { "Arrow01", "Arrow02", "Arrow03", "Arrow04", "Arrow05", "Arrow06", "Arrow07" }
						D.ITEM_LIST = aW.ITEM_LIST
							or {
								"Mysterious Arrow",
								"Rokaka",
								"Mysterious Fertilizer",
								"Arrow Part",
								"Cash Case",
								"Metal Detector",
								"Garden Pot",
								"Peach",
								"Highway Star Chip",
								"Keicho's Earrings",
							}
						D.STAND_LIST = aW.STAND_LIST
							or {
								"Star Platinum",
								"The World",
								"Crazy Diamond",
								"Killer Queen",
								"King Crimson",
								"Gold Experience",
								"Sticky Fingers",
								"Highway Star",
								"Metallica",
								"November Rain",
							}
						D.STAND_RARITY_TIER = {
							["Star Platinum"] = 5,
							["The World"] = 5,
							["King Crimson"] = 5,
							["Gold Experience"] = 5,
							["Killer Queen"] = 4,
							["Crazy Diamond"] = 4,
							["November Rain"] = 4,
							["Metallica"] = 4,
							["Highway Star"] = 3,
							["Sticky Fingers"] = 3,
							["Silver Chariot"] = 3,
							["Magician's Red"] = 2,
							["Hermit Purple"] = 2,
							["Hey Ya"] = 2,
						}
						D.RARITY_RANK = { Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythic = 6 }
						D.ITEM_RARITIES = {
							["Mysterious Arrow"] = "Uncommon",
							["Rokaka"] = "Uncommon",
							["Mysterious Fertilizer"] = "Rare",
							["Arrow Part"] = "Rare",
							["Cash Case"] = "Common",
							["Metal Detector"] = "Uncommon",
							["Garden Pot"] = "Common",
							["Peach"] = "Common",
							["Highway Star Chip"] = "Epic",
							["Keicho's Earrings"] = "Legendary",
							["Requiem Arrow"] = "Mythic",
						}
						D.CRAFT_RECIPES = {
							["Mysterious Arrow"] = {
								recipeId = "MysteriousArrow",
								ingredients = { { name = "Arrow Part", count = 3, shopId = nil } },
							},
							["Mysterious Fertilizer"] = {
								recipeId = "MysteriousFertilizer",
								ingredients = { { name = "Rokaka", count = 2, shopId = nil } },
							},
							["Rokaka Seed"] = {
								recipeId = "RokakaSeed",
								ingredients = { { name = "Rokaka", count = 1, shopId = nil } },
							},
							["Garden Pot"] = {
								recipeId = "GardenPot",
								ingredients = { { name = "Dirt", count = 1, shopId = "Dirt" } },
							},
						}
						D.BEACHCOMB_DISTANCES = { 24, 16, 10, 5, 2.75 }
						D.HOWLER_CASE_NAMES = {
							"HowlerCase",
							"Howler Case",
							"SupplyCase",
							"Supply Crate",
							"StoryCrate",
							"StoryCrateSlot",
							"Cash Case",
						}
						D.DIALOGUE_ACCEPT = {
							"i'm in",
							"im in",
							"accept",
							"yes",
							"sure",
							"okay",
							"ok",
							"continue",
							"next",
							"claim",
							"ready",
							"confirm",
							"start",
						}
						D.DIALOGUE_DECLINE =
							{ "no thanks", "no thank you", "nevermind", "decline", "cancel", "exit", "close" }
						D.PICKUP_KEYWORDS = {
							"arrow",
							"roka",
							"rokaka",
							"meteor",
							"case",
							"fertilizer",
							"peach",
							"chip",
							"earring",
							"part",
							"crate",
							"supply",
							"cache",
							"gem",
						}
						D.WORLD_EVENT_KEYWORDS = {
							"jotaro",
							"dio",
							"highway star",
							"howler",
							"kira",
							"diavolo",
							"meteor",
							"rainmeteor",
							"boss",
							"event",
							"supply",
						}
						function D.getItemRarity(bl)
							local bm = D.ITEM_RARITIES[_ts(bl or "")]
							if bm then
								return bm
							end
							local bn = _ts(bl or ""):lower()
							if bn:find("requiem", 1, _T) or bn:find("earring", 1, _T) then
								return "Legendary"
							elseif bn:find("chip", 1, _T) or bn:find("meteor", 1, _T) then
								return "Epic"
							elseif bn:find("fertilizer", 1, _T) or bn:find("part", 1, _T) then
								return "Rare"
							elseif bn:find("arrow", 1, _T) or bn:find("roka", 1, _T) then
								return "Uncommon"
							end
							return "Common"
						end
						function D.meetsMinRarity(bl, bm)
							local r1 = D.RARITY_RANK[_ts(bl or "Common")] or 1
							local r2 = D.RARITY_RANK[_ts(bm or "Rare")] or 3
							return r1 >= r2
						end
					end
					do
						local C = bk.Combat
						local U = bk.Utils
						local bl = bk.Runtime
						function C.isFightableValid(bm)
							if not bm or _tf(bm) ~= "Instance" or not bm.Parent or not bm:IsA("Model") then
								return _F
							end
							if a3 and a3:GetPlayerFromCharacter(bm) then
								return _F
							end
							if bm:GetAttribute("FightableNPC") == _F or bm:GetAttribute("Destroyed") == _T then
								return _F
							end
							local bn = bm:FindFirstChildOfClass("Humanoid")
							local bo = bm:FindFirstChild("HumanoidRootPart") or bm.PrimaryPart
							if not bn or not bo then
								return _F
							end
							return (_tn(bn.Health) or 0) > 0
						end
						function C.collectMobs()
							if type(aW.collectFightableMobs) == "function" then
								local ok, bm = _pc(aW.collectFightableMobs)
								if ok and type(bm) == "table" then
									return bm
								end
							end
							local bm = {}
							local bn = {}
							local bo = workspace:FindFirstChild("Game")
							local bq = bo and { bo, workspace } or { workspace }
							for _, sr in _ip(bq) do
								for _, bs in _ip(sr:GetDescendants()) do
									if not bn[bs] and C.isFightableValid(bs) then
										bn[bs] = _T
										_tin(bm, bs)
									end
								end
							end
							return bm
						end
						function C.isTargetBlocking(bm)
							if not bm or _tf(bm) ~= "Instance" then
								return _F
							end
							return bm:GetAttribute("Blocking") == _T
								or bm:GetAttribute("ProjectileBlockActive") == _T
								or ((_tn(bm:GetAttribute("ParryFreezeUntil")) or 0) > os.clock())
						end
						function C.isTargetImmune(bm)
							if not bm or _tf(bm) ~= "Instance" then
								return _F
							end
							return bm:GetAttribute("Invulnerable") == _T
								or bm:GetAttribute("Immune") == _T
								or bm:GetAttribute("GodMode") == _T
						end
						function C.getTacticalCFrame(bm)
							if not bm then
								return nil
							end
							local bn = bm.Position
							local bo = _tn(U.getFlag("SOFarmDistance", 4)) or 4
							local bq = _ts(U.getFlag("SOFarmPosition", "Behind"))
							if U.getFlag("SOFarmStandUnder", _F) then
								local bs = _tn(U.getFlag("SOFarmUnderDepth", 5)) or 5
								local bt = U.raycastGround(bn + _vn(0, 10, 0), 70)
								local bu = bt and _mn(bn.Y - bs, bt.Y - bs) or (bn.Y - bs - 2)
								return _CF.lookAt(_vn(bn.X, bu, bn.Z), bn)
							end
							if bq == "Above" then
								return _CF.lookAt(bn + _vn(0, bo + 3, 0), bn)
							elseif bq == "Below" then
								return _CF.lookAt(bn + _vn(0, -(bo + 3), 0), bn)
							end
							return bm.CFrame * _cf(0, 0, bo)
						end
						function C.shouldBackOff()
							if not U.getFlag("SOFarmBackOff", _F) then
								return _F
							end
							local bm = _tn(U.getFlag("SOFarmBackOffAt", 28)) or 28
							local bn = _tn(U.getFlag("SOFarmBackOffHealTo", 65)) or 65
							local hp = U.getHealthPct()
							if bl.MobFSM.backingOff or bl.BossFSM.backingOff then
								return hp < _mx(bm + 5, bn)
							end
							return hp <= bm
						end
						function C.moveToSafeRetreat(bm)
							local bn = U.getRoot()
							if not bn then
								return
							end
							local bo = a0.RetreatPos
							if bo then
								U.moveToTarget(bo, 0)
								return
							end
							local bq = bm and (bn.Position - bm) or _vn(0, 1, 0)
							if bq.Magnitude < 1 then
								bq = _vn(1, 0, 0)
							end
							local bs = bn.Position + bq.Unit * 35 + _vn(0, 28, 0)
							U.setAnchor(_cf(bs), 0)
						end
						function C.findThrowableProps(bm, bn)
							local bo = {}
							if not bm then
								return bo
							end
							local bq = _tn(bn) or _tn(U.getFlag("SOFarmThrowRange", 90)) or 90
							local bs = _tn(U.getPlayerAttr("Strength", 999)) or 999
							local bt = workspace:FindFirstChild("Game")
							local bu = {}
							if bt then
								local bw = bt:FindFirstChild("Vehicles")
								local bx = bt:FindFirstChild("Throwables") or bt:FindFirstChild("Props")
								if bw then
									_tin(bu, bw)
								end
								if bx then
									_tin(bu, bx)
								end
							end
							if #bu == 0 then
								_tin(bu, workspace)
							end
							for _, sr in _ip(bu) do
								for _, bw in _ip(sr:GetChildren()) do
									if bw:IsA("Model") and not a3:GetPlayerFromCharacter(bw) then
										local bx = _tn(bw:GetAttribute("Strength")) or 1
										if
											bx <= bs
											and not bw:GetAttribute("HeldItem")
											and not bw:GetAttribute("Destroyed")
										then
											local p = U.getPositionOf(bw)
											if p and (p - bm).Magnitude <= bq then
												_tin(bo, { model = bw, pos = p, dist = (p - bm).Magnitude })
											end
										end
									end
								end
							end
							table.sort(bo, function(a, b)
								return a.dist < b.dist
							end)
							return bo
						end
						function C.tryThrowPropAt(bm)
							if not bm or not U.getFlag("SOBossThrow", _F) then
								return _F
							end
							local bn = os.clock()
							if bn - bl.BossFSM.lastThrowAt < 2.2 then
								return _F
							end
							local bo = U.getRoot()
							if not bo then
								return _F
							end
							local bq = C.findThrowableProps(bo.Position, U.getFlag("SOFarmThrowRange", 90))
							if #bq == 0 then
								return _F
							end
							local bs = bq[1]
							bl.BossFSM.lastThrowAt = bn
							U.moveToTarget(bs.model, 0)
							local bt = bs.model:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bt and bt.Enabled then
								U.firePromptSafe(bt, 0.8)
							else
								U.pressKeySafe(Enum.KeyCode.G, 0.05)
							end
							bo.CFrame = _CF.lookAt(bo.Position, bm.Position)
							U.fireRemoteSafe("Throw", _F, bm.Position)
							U.pressKeySafe(Enum.KeyCode.G, 0.05)
							return _T
						end
						function C.performCombat(bm)
							if not C.isFightableValid(bm) then
								return
							end
							if U.getFlag("SOFarmSummon", _T) and not U.getStandName() then
								U.pressKeySafe(Enum.KeyCode.Q, 0.04)
							end
							if ba then
								_pc(function()
									ba:CaptureController()
									ba:ClickButton1(_v2(0, 0))
								end)
							end
							if U.getFlag("SOFarmHeavy", _F) or C.isTargetBlocking(bm) then
								U.pressKeySafe(Enum.KeyCode.R, 0.04)
							end
							if U.getFlag("SOFarmSkills", _T) then
								local bn = os.clock()
								local bo = _tn(U.getFlag("SOFarmSkillCooldown", 0.35)) or 0.35
								local bq = U.parseKeyList(U.getFlag("SOFarmSkillKeys", "E, T, Y, G"))
								for _, kc in _ip(bq) do
									local bs = _ts(kc)
									local bt = bl.SkillCooldowns[bs] or 0
									if bn - bt >= bo then
										bl.SkillCooldowns[bs] = bn
										U.pressKeySafe(kc, 0.02)
									end
								end
							end
							if U.getFlag("SOFarmInstaKill", _F) then
								local bn = bm:FindFirstChildOfClass("Humanoid")
								local bo = _tn(U.getFlag("SOFarmIKThreshold", 25)) or 25
								if bn and (_tn(bn.MaxHealth) or 0) > 0 then
									local bq = ((_tn(bn.Health) or 0) / bn.MaxHealth) * 100
									if bq <= bo then
										_pc(function()
											bm:SetAttribute("ZeroInstaKill", os.clock())
											bn.Health = 0
										end)
									end
								end
							end
						end
						local bm = "KatalystHub/StandOut/hop_resume.json"
						function C.saveHopResume(bn)
							if not U.getFlag("SOFarmResume", _F) then
								return _F
							end
							local bo = { savedAt = os.time(), placeId = game.PlaceId, flags = bn or {} }
							local bq = U.safeJsonEncode(bo)
							if bq then
								return U.fsWrite(bm, bq)
							end
							return _F
						end
						function C.consumeHopResume()
							if not U.getFlag("SOFarmResume", _F) then
								return _F
							end
							local bn = U.fsRead(bm)
							if not bn then
								return _F
							end
							local bo = U.safeJsonDecode(bn)
							U.fsDelete(bm)
							if type(bo) ~= "table" or type(bo.flags) ~= "table" then
								return _F
							end
							if (os.time() - (_tn(bo.savedAt) or 0)) > 600 then
								return _F
							end
							local bq = 0
							for bs, bt in _pr(bo.flags) do
								if bt == _T then
									if U.safeSetValue(bs, _T) then
										bq += 1
									end
								end
							end
							if bq > 0 then
								U.notify("Hop Resume", _sf("Resumed %d farm(s) after server hop", bq), 4)
								return _T
							end
							return _F
						end
						function C.safeHop(bn, bo)
							if U.inRaidServer() then
								U.notify("Server Hop", "In a raid server; skipping automatic hop", 3)
								return _F
							end
							if bo then
								C.saveHopResume(bo)
							end
							if type(aW.serverHop) == "function" then
								local ok, bq = _pc(aW.serverHop, U.getFlag("HopTo", "Smallest"))
								if ok then
									return bq == _T
								end
							end
							U.notify("Server Hop", _ts(bn or "Hopping servers..."), 3)
							return _F
						end
					end
					do
						local M = bk.Mobs
						local U = bk.Utils
						local C = bk.Combat
						local D = bk.Data
						local bl = bk.Runtime
						local function bm(bn, bo, bq)
							local bs = _ts(bn or ""):lower()
							if bq then
								if type(bo) == "table" and next(bo) ~= nil then
									for k, on in _pr(bo) do
										if on and bs:find(_ts(k):lower(), 1, _T) then
											return _T
										end
									end
									return _F
								end
								for _, b in _ip(D.KNOWN_BOSSES) do
									if bs:find(b:lower(), 1, _T) then
										return _T
									end
								end
								return _F
							end
							if type(bo) ~= "table" or next(bo) == nil then
								return _T
							end
							for k, on in _pr(bo) do
								if on and bs:find(_ts(k):lower(), 1, _T) then
									return _T
								end
							end
							return _F
						end
						function M.findBestTarget(bn, bo, bq)
							local bs = U.getRoot()
							if not bs then
								return nil
							end
							if U.getFlag("SOFarmTargetLock", _T) and C.isFightableValid(bq) then
								if bm(bq.Name, bn, bo) and not C.isTargetImmune(bq) then
									local cr = U.getRoot(bq)
									local bt = _tn(U.getFlag("SOFarmMaxMobDist", 1500)) or 1500
									if cr and (cr.Position - bs.Position).Magnitude <= bt then
										return bq
									end
								end
							end
							local bt = _tn(U.getFlag("SOFarmMaxMobDist", 1500)) or 1500
							local bu, bw = nil, bt
							for _, bx in _ip(C.collectMobs()) do
								if bm(bx.Name, bn, bo) and not C.isTargetImmune(bx) then
									local mr = U.getRoot(bx)
									if mr then
										local d = (mr.Position - bs.Position).Magnitude
										if d < bw then
											bw = d
											bu = bx
										end
									end
								end
							end
							return bu
						end
						function M.lootNearbyDrops(bn)
							local bo = U.getRoot()
							if not bo then
								return 0
							end
							local bq = _tn(bn) or 45
							local bs = 0
							for _, bt in _ip(workspace:GetDescendants()) do
								if bt:IsA("ProximityPrompt") and bt.Enabled and bt.Parent then
									local p = U.getPositionOf(bt.Parent)
									if p and (p - bo.Position).Magnitude <= bq then
										local n = ((#bt.ObjectText > 0 and bt.ObjectText) or bt.Parent.Name):lower()
										for _, kw in _ip(D.PICKUP_KEYWORDS) do
											if n:find(kw, 1, _T) then
												if U.firePromptSafe(bt, 0.4) then
													bs += 1
												end
												break
											end
										end
									end
								end
							end
							return bs
						end
						function M.refreshMobDropdown()
							local bn = {}
							for _, bo in _ip(C.collectMobs()) do
								bn[bo.Name] = _T
							end
							local bo = {}
							for bq in _pr(bn) do
								_tin(bo, bq)
							end
							table.sort(bo)
							local bq = aX and aX.Options and aX.Options.SOMobPicks
							if bq and type(bq.SetValues) == "function" then
								_pc(bq.SetValues, bq, bo)
							end
							return bo
						end
						function M.stepMobFarm(bn)
							local bo = bn or U.getFlag("SOMobFarm", _F)
							local bq = bl.MobFSM
							if not bo then
								if bq.phase ~= "IDLE" then
									bq.phase = "IDLE"
									bq.status = "Idle"
									bq.target = nil
									bq.backingOff = _F
									U.clearAnchor()
									U.releaseOwnership("mob")
								end
								return _F
							end
							local bs = os.clock()
							if bs - bq.lastStepAt < 0.08 then
								return _T
							end
							bq.lastStepAt = bs
							if not U.isAlive() then
								bq.phase = "WAITING_RESPAWN"
								bq.status = "Waiting for respawn"
								U.clearAnchor()
								return _T
							end
							if not U.claimOwnership("mob") and not bn then
								return _F
							end
							if C.shouldBackOff() then
								bq.backingOff = _T
								bq.phase = "BACKING_OFF"
								bq.status = _sf("Backing off (HP %.0f%%)", U.getHealthPct())
								local bt = bq.target and U.getPositionOf(bq.target)
								C.moveToSafeRetreat(bt)
								U.setStatus("Mob Farm: " .. bq.status)
								return _T
							end
							bq.backingOff = _F
							if bq.target and not C.isFightableValid(bq.target) then
								bq.kills += 1
								bq.lastKillAt = bs
								bq.target = nil
								if U.getFlag("SOFarmAutoLootDrops", _T) and bs - bq.lastLootAt > 0.8 then
									bq.lastLootAt = bs
									M.lootNearbyDrops(45)
								end
							end
							local bt = M.findBestTarget(U.getFlag("SOMobPicks", {}), _F, bq.target)
							if not bt then
								bq.phase = "SEARCHING"
								bq.status = "Waiting for target mob"
								U.clearAnchor()
								U.setStatus("Mob Farm: Waiting...")
								return _F
							end
							bq.target = bt
							bq.phase = "FIGHTING"
							local mr = U.getRoot(bt)
							if mr then
								local cf = C.getTacticalCFrame(mr)
								local bu = U.getFlag("SOFarmStandUnder", _F)
										and (_tn(U.getFlag("SOFarmUnderDepth", 5)) or 5)
									or 0
								U.setAnchor(cf, bu)
								C.performCombat(bt)
								bq.status = _sf("Fighting %s (Kills: %d)", bt.Name, bq.kills)
								U.setStatus("Mob Farm: " .. bt.Name)
							end
							return _T
						end
						function M.stepBossFarm(bn)
							local bo = bn or U.getFlag("SOBossFarm", _F)
							local bq = bl.BossFSM
							if not bo then
								if bq.phase ~= "IDLE" then
									bq.phase = "IDLE"
									bq.status = "Boss up: none"
									bq.target = nil
									bq.backingOff = _F
									U.clearAnchor()
									U.releaseOwnership("boss")
								end
								return _F
							end
							local bs = os.clock()
							if bs - bq.lastSnapshotAt >= 3.0 then
								bq.lastSnapshotAt = bs
								U.fireRemoteSafe("WorldEvents", _F, "Snapshot")
							end
							if not U.isAlive() then
								bq.phase = "WAITING_RESPAWN"
								bq.status = "Waiting for respawn"
								U.clearAnchor()
								return _T
							end
							if not U.claimOwnership("boss") and not bn then
								return _F
							end
							if C.shouldBackOff() then
								bq.backingOff = _T
								bq.phase = "BACKING_OFF"
								bq.status = _sf("Backing off (HP %.0f%%)", U.getHealthPct())
								local bt = bq.target and U.getPositionOf(bq.target)
								C.moveToSafeRetreat(bt)
								return _T
							end
							bq.backingOff = _F
							if bq.target and not C.isFightableValid(bq.target) then
								bq.kills += 1
								bq.target = nil
								if U.getFlag("SOFarmAutoLootDrops", _T) then
									M.lootNearbyDrops(65)
								end
							end
							local bt = M.findBestTarget(U.getFlag("SOBossPicks", {}), _T, bq.target)
							if bt then
								bq.target = bt
								bq.lastSeenAt = bs
								bq.phase = "FIGHTING"
								bq.status = "Boss up: " .. bt.Name
								if a2.BossLabel and type(a2.BossLabel.SetText) == "function" then
									_pc(a2.BossLabel.SetText, a2.BossLabel, bq.status)
								end
								local br = U.getRoot(bt)
								if br then
									C.tryThrowPropAt(br)
									local cf = C.getTacticalCFrame(br)
									local bu = U.getFlag("SOFarmStandUnder", _F)
											and (_tn(U.getFlag("SOFarmUnderDepth", 5)) or 5)
										or 0
									U.setAnchor(cf, bu)
									C.performCombat(bt)
									U.setStatus("Boss Farm: " .. bt.Name)
								end
								return _T
							end
							bq.phase = "WAITING"
							bq.status = "Boss up: none"
							U.clearAnchor()
							if a2.BossLabel and type(a2.BossLabel.SetText) == "function" then
								_pc(a2.BossLabel.SetText, a2.BossLabel, "Boss up: none")
							end
							if bq.lastSeenAt == 0 then
								bq.lastSeenAt = bs
							end
							local bu = _tn(U.getFlag("SOBossHopAfter", 45)) or 45
							if not bn and U.getFlag("SOBossHop", _F) and (bs - bq.lastSeenAt) >= bu then
								bq.lastSeenAt = bs
								C.safeHop(
									"No boss found in time",
									{ SOBossFarm = _T, SOBossHop = _T, SOPriority = U.getFlag("SOPriority", _F) }
								)
							end
							return _F
						end
						if bf and type(bf.AddGroupbox) == "function" then
							local bn = bf:AddGroupbox("Tactical Combat & Safety", "shield-alert")
							local bo = bn:AddLabel("Mob Kills: 0 | State: Idle")
							bk.UI.MobStatsLabel = bo
							if U.hasControl("SOFarmBackOff") then
								bn:AddToggle("SOFarmBackOff", {
									Text = "Back Off When Low HP",
									Description = "Steps away to heal when HP drops under threshold",
									Default = a0.SOFarmBackOff,
									Callback = function(v)
										a0.SOFarmBackOff = v and _T or _F
										if not a0.SOFarmBackOff then
											bl.MobFSM.backingOff = _F
											bl.BossFSM.backingOff = _F
										end
									end,
								})
							end
							if U.hasControl("SOFarmBackOffAt") then
								bn:AddSlider("SOFarmBackOffAt", {
									Text = "Back Off HP %",
									Default = a0.SOFarmBackOffAt,
									Min = 10,
									Max = 75,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										a0.SOFarmBackOffAt = _tn(v) or 28
									end,
								})
							end
							if U.hasControl("SOFarmBackOffHealTo") then
								bn:AddSlider("SOFarmBackOffHealTo", {
									Text = "Resume Combat HP %",
									Default = a0.SOFarmBackOffHealTo,
									Min = 30,
									Max = 95,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										a0.SOFarmBackOffHealTo = _tn(v) or 65
									end,
								})
							end
							if U.hasControl("SOFarmStandUnder") then
								bn:AddToggle("SOFarmStandUnder", {
									Text = "Stay Under Map (Safe Pos)",
									Description = "Positions under the floor beneath the target outside raid servers",
									Default = a0.SOFarmStandUnder,
									Callback = function(v)
										a0.SOFarmStandUnder = v and _T or _F
										if not a0.SOFarmStandUnder then
											U.clearAnchor()
										end
									end,
								})
							end
							if U.hasControl("SOFarmUnderDepth") then
								bn:AddSlider("SOFarmUnderDepth", {
									Text = "Underground Depth",
									Default = a0.SOFarmUnderDepth,
									Min = 2,
									Max = 14,
									Decimals = 0,
									Callback = function(v)
										a0.SOFarmUnderDepth = _tn(v) or 5
									end,
								})
							end
							if U.hasControl("SOFarmTargetLock") then
								bn:AddToggle("SOFarmTargetLock", {
									Text = "Sticky Target Lock",
									Description = "Stays on one target till it's gone",
									Default = a0.SOFarmTargetLock,
									Callback = function(v)
										a0.SOFarmTargetLock = v and _T or _F
										if not a0.SOFarmTargetLock then
											bl.MobFSM.target = nil
											bl.BossFSM.target = nil
										end
									end,
								})
							end
							if U.hasControl("SOFarmAutoLootDrops") then
								bn:AddToggle("SOFarmAutoLootDrops", {
									Text = "Auto Loot Nearby Drops",
									Default = a0.SOFarmAutoLootDrops,
									Callback = function(v)
										a0.SOFarmAutoLootDrops = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOFarmMaxMobDist") then
								bn:AddSlider("SOFarmMaxMobDist", {
									Text = "Max Search Range",
									Default = a0.SOFarmMaxMobDist,
									Min = 150,
									Max = 5000,
									Decimals = 0,
									Callback = function(v)
										a0.SOFarmMaxMobDist = _tn(v) or 1500
									end,
								})
							end
							if U.hasControl("SOFarmSkillKeys") then
								bn:AddInput("SOFarmSkillKeys", {
									Text = "Skill Keys",
									Default = a0.SOFarmSkillKeys,
									Placeholder = "E, T, Y, G",
									Callback = function(v)
										a0.SOFarmSkillKeys = _ts(v or "E, T, Y, G")
									end,
								})
							end
							if U.hasControl("SOFarmSkillCooldown") then
								bn:AddSlider("SOFarmSkillCooldown", {
									Text = "Skill Tap Interval (s)",
									Default = a0.SOFarmSkillCooldown,
									Min = 0.1,
									Max = 2.0,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										a0.SOFarmSkillCooldown = _tn(v) or 0.35
									end,
								})
							end
							local bq = bf:AddGroupbox("Boss Tactics & Hop Resume", "crown")
							local bs = bq:AddLabel("Boss Kills: 0 | Throwables: 0")
							bk.UI.BossStatsLabel = bs
							if U.hasControl("SOBossThrow") then
								bq:AddToggle("SOBossThrow", {
									Text = "Throw Cars & Items",
									Description = "Picks up nearby throwable cars/props and hurls them at bosses",
									Default = a0.SOBossThrow,
									Callback = function(v)
										a0.SOBossThrow = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOFarmThrowRange") then
								bq:AddSlider("SOFarmThrowRange", {
									Text = "Throwable Scan Range",
									Default = a0.SOFarmThrowRange,
									Min = 25,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										a0.SOFarmThrowRange = _tn(v) or 90
									end,
								})
							end
							if U.hasControl("SOFarmResume") then
								bq:AddToggle("SOFarmResume", {
									Text = "Auto Resume After Hop",
									Description = "Saves active farm state before server hopping and restores on load",
									Default = a0.SOFarmResume,
									Callback = function(v)
										a0.SOFarmResume = v and _T or _F
									end,
								})
							end
							bq:AddButton({
								Text = "Scan Nearest Boss & Props",
								Callback = function()
									local bt = M.findBestTarget(U.getFlag("SOBossPicks", {}), _T, nil)
									local bu = U.getRoot()
									local bw = bu and C.findThrowableProps(
										bu.Position,
										U.getFlag("SOFarmThrowRange", 90)
									) or {}
									if bt then
										U.notify("Boss Scan", _sf("Boss: %s | Props nearby: %d", bt.Name, #bw), 3)
									else
										U.notify("Boss Scan", _sf("No boss loaded | Props nearby: %d", #bw), 3)
									end
								end,
							})
							bq:AddButton({
								Text = "Clear Target Lock & Counters",
								Callback = function()
									bl.MobFSM.target = nil
									bl.MobFSM.kills = 0
									bl.BossFSM.target = nil
									bl.BossFSM.kills = 0
									U.clearAnchor()
									U.notify("Farm Reset", "Cleared locked targets and kill counters", 2)
								end,
							})
						end
					end
					do
						local Q = bk.Quests
						local U = bk.Utils
						local C = bk.Combat
						local D = bk.Data
						local bl = bk.Runtime
						local bm = nil
						local bn = nil
						function Q.getQuestModule()
							if bm then
								return bm
							end
							local bo = a4 and a4:FindFirstChild("Modules")
							local bq = bo and (bo:FindFirstChild("Quests") or bo:FindFirstChild("QuestContents"))
							if bq then
								local ok, bs = _pc(require, bq)
								if ok and type(bs) == "table" then
									bm = bs
									return bs
								end
							end
							return nil
						end
						function Q.getSkillModule()
							if bn then
								return bn
							end
							local bo = a4 and a4:FindFirstChild("Modules")
							local bq = bo and bo:FindFirstChild("Skills")
							if bq then
								local ok, bs = _pc(require, bq)
								if ok and type(bs) == "table" then
									bn = bs
									return bs
								end
							end
							return nil
						end
						function Q.isDialogueOpen()
							local pg = bd and bd:FindFirstChild("PlayerGui")
							if not pg then
								return _F
							end
							for _, bo in _ip({ "Dialogue", "DialogueGui", "DialogueUI", "NpcDialogue" }) do
								local g = pg:FindFirstChild(bo)
								if g and (g:IsA("ScreenGui") and g.Enabled or (g:IsA("GuiObject") and g.Visible)) then
									return _T
								end
							end
							return _F
						end
						function Q.advanceDialogue()
							local pg = bd and bd:FindFirstChild("PlayerGui")
							if not pg then
								return _F
							end
							local bo = U.resolveExecGlobal("getconnections")
							local bq = _F
							for _, bs in _ip(pg:GetDescendants()) do
								if bs:IsA("TextButton") and bs.Visible then
									local bt = _ts(bs.Text or ""):lower()
									local bu = _F
									for _, bw in _ip(D.DIALOGUE_DECLINE) do
										if bt:find(bw, 1, _T) then
											bu = _T
											break
										end
									end
									if not bu then
										local bw = _F
										for _, bx in _ip(D.DIALOGUE_ACCEPT) do
											if bt:find(bx, 1, _T) then
												bw = _T
												break
											end
										end
										if bw and type(bo) == "function" then
											for _, bx in _ip({ "Activated", "MouseButton1Click", "MouseButton1Down" }) do
												local by = bs[bx]
												if by then
													local bz, bA = _pc(bo, by)
													if bz and type(bA) == "table" then
														for _, bB in _ip(bA) do
															if bB and type(bB.Function) == "function" then
																_pc(bB.Function)
																bq = _T
															end
														end
													end
												end
											end
										end
									end
								end
							end
							return bq
						end
						function Q.collectStoryActors()
							local bo = {}
							local bq = workspace:FindFirstChild("Game")
							local bs = bq and bq:FindFirstChild("StoryActors")
							if bs then
								for _, bt in _ip(bs:GetChildren()) do
									if bt:IsA("Model") then
										_tin(bo, bt)
									end
								end
							end
							local bt = bq and bq:FindFirstChild("NPCs")
							if bt then
								for _, bu in _ip(bt:GetChildren()) do
									if
										bu:IsA("Model")
										and (
											bu:FindFirstChildWhichIsA("ProximityPrompt", _T)
											or bu:FindFirstChildWhichIsA("ClickDetector", _T)
										)
									then
										_tin(bo, bu)
									end
								end
							end
							return bo
						end
						function Q.findQuestMarker()
							local bo = { "QuestMarker", "QuestZones", "StoryMarker", "Story" }
							for _, bq in _ip(bo) do
								local bs = workspace:FindFirstChild(bq, _T)
								if bs and (bs:IsA("BasePart") or bs:IsA("Model") or bs:IsA("ProximityPrompt")) then
									return bs
								end
							end
							return nil
						end
						function Q.stepStoryFarm(bo)
							local bq = bo or U.getFlag("SOStoryFarm", _F)
							local bs = bl.StoryFSM
							if not bq then
								if bs.phase ~= "IDLE" then
									bs.phase = "IDLE"
									bs.status = "Idle"
								end
								return _F
							end
							local bt = os.clock()
							if bt - bs.lastStepAt < 0.8 then
								return _T
							end
							bs.lastStepAt = bt
							if U.getFlag("SOQuestAutoHaltOnRaid", _T) and U.inRaidServer() then
								bs.phase = "PAUSED_RAID"
								bs.status = "Paused in raid server"
								return _F
							end
							if not U.isAlive() then
								bs.phase = "WAITING_RESPAWN"
								bs.status = "Waiting for respawn"
								return _F
							end
							if U.getFlag("SOQuestAutoDialogue", _T) and Q.isDialogueOpen() then
								bs.phase = "CONVERSING"
								bs.status = "Advancing story dialogue"
								if Q.advanceDialogue() then
									bs.lastDialogueAt = bt
									bs.completedSteps += 1
								end
								return _T
							end
							if U.getFlag("SOQuestAutoClaim", _T) and bt - bs.lastClaimAt >= 4.0 then
								bs.lastClaimAt = bt
								U.fireRemoteSafe("Quest", _F, "ClaimReward")
							end
							local bu = Q.findQuestMarker()
							if bu then
								bs.phase = "NAVIGATING"
								bs.status = "Going to " .. bu.Name
								U.moveToTarget(bu, 0)
								if U.getFlag("SOStoryAutoInteract", _T) then
									local pr = bu:IsA("ProximityPrompt") and bu
										or bu:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pr and pr.Enabled then
										U.firePromptSafe(pr, 1.0)
									else
										U.fireClickSafe(bu)
									end
								end
								return _T
							end
							local bw = Q.collectStoryActors()
							local bx = U.getRoot()
							if bx and #bw > 0 then
								local by, bz = nil, math.huge
								for _, bA in _ip(bw) do
									local bB = U.getPositionOf(bA)
									if bB then
										local d = (bB - bx.Position).Magnitude
										if d < bz then
											bz = d
											by = bA
										end
									end
								end
								if by and bz <= 300 then
									bs.phase = "TALKING_ACTOR"
									bs.status = "Interacting with " .. by.Name
									U.moveToTarget(by, 0)
									local pr = by:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pr and pr.Enabled then
										U.firePromptSafe(pr, 1.0)
									else
										U.fireClickSafe(by)
									end
									return _T
								end
							end
							bs.phase = "WAITING"
							bs.status = "Waiting for story marker"
							return _F
						end
						function Q.stepSideQuestFarm(bo)
							local bq = bo or U.getFlag("SOSideFarm", _F)
							local bs = bl.SideFSM
							if not bq then
								if bs.phase ~= "IDLE" then
									bs.phase = "IDLE"
									bs.status = "Idle"
								end
								return _F
							end
							local bt = os.clock()
							if bt - bs.lastStepAt < 0.7 then
								return _T
							end
							bs.lastStepAt = bt
							if U.getFlag("SOQuestAutoHaltOnRaid", _T) and U.inRaidServer() then
								bs.phase = "PAUSED_RAID"
								bs.status = "Paused in raid server"
								return _F
							end
							if not U.isAlive() then
								bs.phase = "WAITING_RESPAWN"
								bs.status = "Waiting for respawn"
								return _F
							end
							if U.getFlag("SOQuestAutoDialogue", _T) and Q.isDialogueOpen() then
								Q.advanceDialogue()
							end
							if bt - bs.lastOpenAt >= 6.0 then
								bs.lastOpenAt = bt
								U.fireRemoteSafe("Quest", _F, "Opened Side Quests")
								if U.getFlag("SOSideRepeat", _F) then
									U.fireRemoteSafe("Quest", _F, "AcceptSideQuest")
								end
							end
							local bu = bk.Mobs.findBestTarget(nil, _F, nil)
							if bu then
								local mr = U.getRoot(bu)
								if mr then
									bs.phase = "FIGHTING"
									bs.status = "Side Quest: " .. bu.Name
									U.setAnchor(C.getTacticalCFrame(mr), 0)
									C.performCombat(bu)
									return _T
								end
							end
							if U.getFlag("SOQuestAutoClaim", _T) then
								U.fireRemoteSafe("Quest", _F, "ClaimSideQuest")
							end
							bs.phase = "WAITING"
							bs.status = "Waiting for side quest targets"
							return _F
						end
						function Q.stepProgression()
							local bo = os.clock()
							local bq = bl.ProgressionFSM
							if U.getFlag("SOAutoStats", _F) and bo - bq.lastStatAt >= 2.0 then
								bq.lastStatAt = bo
								local bs = _ts(U.getFlag("SOAutoStat", "Strength"))
								local bt = _tn(U.getPlayerAttr("StatPoints", nil))
								if bt == nil or bt > 0 then
									local ok = U.fireRemoteSafe("Stats", _F, bs, 1)
									if ok then
										bq.statUpgrades += 1
									end
								end
							end
							if U.getFlag("SOAutoSkills", _F) and bo - bq.lastSkillAt >= 3.0 then
								bq.lastSkillAt = bo
								local bs = _ts(U.getFlag("SOAutoSkillBranch", "Stand"))
								local ok = U.fireRemoteSafe("Skills", _F, "Upgrade", bs)
								if ok then
									bq.skillUpgrades += 1
								end
							end
							if U.getFlag("SOAutoEquipBest", _F) and bo - bq.lastEquipAt >= 4.0 then
								bq.lastEquipAt = bo
								local bp = bd and bd:FindFirstChild("Backpack")
								local bs = U.getHumanoid()
								if bp and bs then
									local bt, bu = nil, -1
									for _, bw in _ip(bp:GetChildren()) do
										if bw:IsA("Tool") then
											local bx = _tn(bw:GetAttribute("Power"))
												or _tn(bw:GetAttribute("Damage"))
												or _tn(bw:GetAttribute("Tier"))
												or 0
											if bx > bu then
												bu = bx
												bt = bw
											end
										end
									end
									if bt and bu > 0 and type(bs.EquipTool) == "function" then
										_pc(bs.EquipTool, bs, bt)
									end
								end
							end
							if U.getFlag("SOEventNotifier", _F) and bo - bq.lastEventPollAt >= 10.0 then
								bq.lastEventPollAt = bo
								U.fireRemoteSafe("WorldEvents", _F, "Snapshot")
								for _, bs in _ip(D.KNOWN_BOSSES) do
									local bt = workspace:FindFirstChild(bs, _T)
									if bt and bt:IsA("Model") and C.isFightableValid(bt) then
										Q.emitWorldEvent(bs .. " Spawned")
									end
								end
							end
						end
						function Q.emitWorldEvent(bo)
							local bq = _ts(bo or "")
							if #bq == 0 then
								return
							end
							local bs = os.clock()
							local bt = bl.EventCooldowns[bq]
							if bt and (bs - bt) < 30 then
								return
							end
							bl.EventCooldowns[bq] = bs
							bl.ProgressionFSM.eventsSeen += 1
							U.notify("World Event", bq, 5)
							if U.getFlag("SOEventWebhook", _F) then
								bk.Items.sendWebhook("World Event", bq, 15105570)
							end
						end
						local bo = U.findRemote("WorldEvents")
						if bo and bo:IsA("RemoteEvent") and bo.OnClientEvent then
							local bq = bo.OnClientEvent:Connect(function(bs, bt)
								if not U.getFlag("SOEventNotifier", _F) then
									return
								end
								if bs == "State" and type(bt) == "table" then
									local bu = bt.Name or bt.EventId or bt.Boss or "World Event"
									Q.emitWorldEvent(_ts(bu))
								elseif bs == "Snapshot" and type(bt) == "table" then
									for _, bu in _ip(bt) do
										if type(bu) == "table" then
											local bw = bu.Name or bu.EventId or bu.Boss
											if bw then
												Q.emitWorldEvent(_ts(bw))
											end
										end
									end
								end
							end)
							_tin(bl.TempConns, bq)
							_tin(S.TempConnections, bq)
						end
						if bh and type(bh.AddGroupbox) == "function" then
							local bq = bh:AddGroupbox("Quest Automation & Progression", "sparkles")
							local bs = bq:AddLabel("Quest Status: Idle")
							bk.UI.QuestStatusLabel = bs
							if U.hasControl("SOSideRepeat") then
								bq:AddToggle("SOSideRepeat", {
									Text = "Repeat Side Quests",
									Description = "Automatically accepts the next side quest after completion",
									Default = a0.SOSideRepeat,
									Callback = function(v)
										a0.SOSideRepeat = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOQuestAutoDialogue") then
								bq:AddToggle("SOQuestAutoDialogue", {
									Text = "Auto Advance Dialogue",
									Default = a0.SOQuestAutoDialogue,
									Callback = function(v)
										a0.SOQuestAutoDialogue = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOQuestAutoClaim") then
								bq:AddToggle("SOQuestAutoClaim", {
									Text = "Auto Claim Quest Rewards",
									Default = a0.SOQuestAutoClaim,
									Callback = function(v)
										a0.SOQuestAutoClaim = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOQuestAutoHaltOnRaid") then
								bq:AddToggle("SOQuestAutoHaltOnRaid", {
									Text = "Pause Quests In Raid",
									Default = a0.SOQuestAutoHaltOnRaid,
									Callback = function(v)
										a0.SOQuestAutoHaltOnRaid = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOStoryAutoInteract") then
								bq:AddToggle("SOStoryAutoInteract", {
									Text = "Auto Interact Markers",
									Default = a0.SOStoryAutoInteract,
									Callback = function(v)
										a0.SOStoryAutoInteract = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOAutoSkills") then
								bq:AddToggle("SOAutoSkills", {
									Text = "Auto Upgrade Skills",
									Default = a0.SOAutoSkills,
									Callback = function(v)
										a0.SOAutoSkills = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOAutoSkillBranch") then
								bq:AddDropdown("SOAutoSkillBranch", {
									Text = "Skill Branch",
									Values = { "Stand", "Character", "Spec", "Passive" },
									Default = a0.SOAutoSkillBranch,
									Callback = function(v)
										a0.SOAutoSkillBranch = _ts(v or "Stand")
									end,
								})
							end
							if U.hasControl("SOAutoEquipBest") then
								bq:AddToggle("SOAutoEquipBest", {
									Text = "Auto Equip Best Tool",
									Default = a0.SOAutoEquipBest,
									Callback = function(v)
										a0.SOAutoEquipBest = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOEventWebhook") then
								bq:AddToggle("SOEventWebhook", {
									Text = "Send Events To Webhook",
									Default = a0.SOEventWebhook,
									Callback = function(v)
										a0.SOEventWebhook = v and _T or _F
									end,
								})
							end
							bq:AddButton({
								Text = "Claim Pending Rewards",
								Callback = function()
									U.fireRemoteSafe("Quest", _T, "ClaimReward")
									U.notify("Quests", "Requested pending quest reward claim", 2)
								end,
							})
							bq:AddButton({
								Text = "Upgrade Selected Stat Once",
								Callback = function()
									local bt = _ts(U.getFlag("SOAutoStat", "Strength"))
									U.fireRemoteSafe("Stats", _T, bt, 1)
								end,
							})
							bq:AddButton({
								Text = "Scan Story Actors",
								Callback = function()
									local bt = Q.collectStoryActors()
									U.notify("Story Actors", _sf("Found %d interactable story NPCs", #bt), 3)
								end,
							})
						end
					end
					do
						local I = bk.Items
						local U = bk.Utils
						local D = bk.Data
						local C = bk.Combat
						local bl = bk.Runtime
						function I.sendWebhook(bm, bn, bo)
							local bq = _ts(U.getFlag("SOItemWebhookUrl", ""))
							if #bq < 16 or not bq:find("^https?://") then
								return _F
							end
							local bs = U.getHttpRequest()
							if type(bs) ~= "function" then
								return _F
							end
							local bt = U.safeJsonEncode({
								username = "Katalyst — STAND OUT",
								embeds = {
									{ title = _ts(bm or "STAND OUT"), description = _ts(bn or ""), color = _tn(bo)
										or 3066993 },
								},
							})
							if not bt then
								return _F
							end
							local ok, bu = _pc(
								bs,
								{ Url = bq, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bt }
							)
							return ok
								and type(bu) == "table"
								and (bu.StatusCode == 200 or bu.StatusCode == 204 or bu.StatusCode == nil)
						end
						function I.matchesItemFilter(bm)
							local bn = _ts(bm or ""):lower()
							local bo = _F
							for _, kw in _ip(D.PICKUP_KEYWORDS) do
								if bn:find(kw, 1, _T) then
									bo = _T
									break
								end
							end
							if not bo then
								return _F
							end
							if U.getFlag("SOItemAny", _T) then
								return _T
							end
							local bq = U.getFlag("SOItemPicks", {})
							if type(bq) ~= "table" or next(bq) == nil then
								return _T
							end
							for k, on in _pr(bq) do
								if on and bn:find(_ts(k):lower(), 1, _T) then
									return _T
								end
							end
							return _F
						end
						function I.scanWorldPickups()
							local bm = U.getRoot()
							local bn = bm and bm.Position
							local bo = {}
							for _, bq in _ip(workspace:GetDescendants()) do
								if bq:IsA("ProximityPrompt") and bq.Enabled and bq.Parent then
									local bs = (#bq.ObjectText > 0 and bq.ObjectText) or bq.Parent.Name
									if I.matchesItemFilter(bs) then
										local p = U.getPositionOf(bq.Parent)
										local bt = (bn and p) and (p - bn).Magnitude or 0
										_tin(
											bo,
											{
												name = bs,
												prompt = bq,
												target = bq.Parent,
												pos = p,
												dist = bt,
												rarity = D.getItemRarity(bs),
											}
										)
									end
								end
							end
							table.sort(bo, function(a, b)
								return a.dist < b.dist
							end)
							return bo
						end
						function I.recordPickup(bm)
							local bn = bl.ItemFSM
							bn.pickedCount += 1
							_tin(bn.recentLog, 1, bm)
							if #bn.recentLog > 12 then
								_trm(bn.recentLog)
							end
							local bo = D.getItemRarity(bm)
							if
								U.getFlag("SOItemWebhook", _F)
								and D.meetsMinRarity(bo, U.getFlag("SOItemMinRarity", "Rare"))
							then
								I.sendWebhook(
									"Item Picked Up",
									_sf("%s (%s) | Owned: %d", bm, bo, U.countInventoryItem(bm)),
									3066993
								)
							end
						end
						function I.stepItemFarm(bm)
							local bn = bm or U.getFlag("SOItemFarm", _F)
							local bo = bl.ItemFSM
							if not bn then
								if bo.phase ~= "IDLE" then
									bo.phase = "IDLE"
									bo.status = "Idle"
									U.releaseOwnership("items")
								end
								return _F
							end
							local bq = os.clock()
							if bq - bo.lastStepAt < 0.45 then
								return _T
							end
							bo.lastStepAt = bq
							if not U.isAlive() then
								bo.phase = "WAITING_RESPAWN"
								bo.status = "Waiting for respawn"
								return _F
							end
							if not U.claimOwnership("items") and not bm then
								return _F
							end
							local bs = I.scanWorldPickups()
							if #bs > 0 then
								local bt = bs[1]
								bo.lastFoundAt = bq
								bo.phase = "COLLECTING"
								bo.status = "Going to " .. bt.name
								U.setStatus("Item Farm: " .. bt.name)
								U.moveToTarget(bt.target, 0)
								if U.firePromptSafe(bt.prompt, 1.0) then
									I.recordPickup(bt.name)
								end
								return _T
							end
							bo.phase = "SCANNING"
							bo.status = "No matching items nearby"
							if bo.lastFoundAt == 0 then
								bo.lastFoundAt = bq
							end
							local bt = _tn(U.getFlag("SOItemHopAfter", 30)) or 30
							if not bm and U.getFlag("SOItemHop", _F) and (bq - bo.lastFoundAt) >= bt then
								bo.lastFoundAt = bq
								C.safeHop("No items left on map", { SOItemFarm = _T, SOItemHop = _T })
							end
							return _F
						end
						function I.stepArrowFarm(bm)
							local bn = bm or U.getFlag("SOArrowFarm", _F)
							local bo = bl.ArrowFSM
							if not bn then
								if bo.phase ~= "IDLE" then
									bo.phase = "IDLE"
									bo.status = "Idle"
									U.releaseOwnership("arrows")
								end
								return _F
							end
							local bq = os.clock()
							if bq - bo.lastStepAt < 0.65 then
								return _T
							end
							bo.lastStepAt = bq
							if not U.isAlive() then
								return _F
							end
							if not U.claimOwnership("arrows") and not bm then
								return _F
							end
							if
								U.getFlag("SOArrowBuyDetector", _F)
								and U.countInventoryItem("Metal Detector") == 0
								and bq - bo.lastBuyAt >= 8.0
							then
								if U.getDalas() >= 1500 then
									bo.lastBuyAt = bq
									U.fireRemoteSafe("Shop", _F, "Buy", "Metal Detector")
								end
							end
							for _, sp in _ip(D.ARROW_SPOTS) do
								local bs = workspace:FindFirstChild(sp, _T)
								if bs then
									local pr = bs:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pr and pr.Enabled then
										bo.phase = "COLLECTING"
										bo.status = "Going to Mysterious Arrow (" .. sp .. ")"
										U.moveToTarget(bs, 0)
										if U.firePromptSafe(pr, 1.0) then
											bo.collectedCount += 1
										end
										return _T
									end
								end
							end
							if
								U.getFlag("SOArrowAutoUse", _F)
								and not U.getStandName()
								and U.countInventoryItem("Mysterious Arrow") > 0
							then
								U.fireRemoteSafe("Item", _F, "Use", "Mysterious Arrow")
							end
							bo.phase = "WAITING"
							bo.status = "Waiting for arrow spawns"
							return _F
						end
						function I.isDesiredStand(bm)
							if not bm then
								return _F
							end
							local bn = U.getFlag("SORollWant", {})
							if type(bn) == "table" and bn[bm] then
								return _T
							end
							if U.getFlag("SORollKeepLegendary", _T) then
								local bo = D.STAND_RARITY_TIER[bm] or 1
								if bo >= 5 then
									return _T
								end
							end
							return _F
						end
						function I.stepAutoRoll()
							local bm = U.getFlag("SOAutoRoll", _F)
							local bn = bl.RollFSM
							if not bm then
								if bn.phase ~= "IDLE" then
									bn.phase = "IDLE"
									bn.status = "Idle"
								end
								return _F
							end
							local bo = os.clock()
							if bo - bn.lastStepAt < 1.6 then
								return _T
							end
							bn.lastStepAt = bo
							if not U.isAlive() then
								return _F
							end
							local bq = U.getStandName()
							bn.lastStand = bq or "None"
							if bq and I.isDesiredStand(bq) then
								bn.phase = "DONE"
								bn.status = "Got " .. bq
								U.notify("Auto Roll", "Got " .. bq .. "!", 5)
								U.safeSetValue("SOAutoRoll", _F)
								return _T
							end
							if bq then
								if U.countInventoryItem("Rokaka") > 0 then
									bn.phase = "USING_ROKA"
									bn.status = "Using Rokaka on " .. bq
									U.fireRemoteSafe("Item", _F, "Use", "Rokaka")
									bn.rolls += 1
								else
									bn.phase = "NEED_ROKA"
									bn.status = "Out of Rokakas"
								end
							elseif U.getFlag("SORollArrow", _T) then
								if U.countInventoryItem("Mysterious Arrow") > 0 then
									bn.phase = "USING_ARROW"
									bn.status = "Using Mysterious Arrow"
									U.fireRemoteSafe("Item", _F, "Use", "Mysterious Arrow")
									bn.rolls += 1
								else
									bn.phase = "NEED_ARROW"
									bn.status = "Out of Mysterious Arrows"
								end
							end
							return _T
						end
						function I.stepMeteorFarm(bm)
							local bn = bm or U.getFlag("SOMeteorFarm", _F)
							local bo = bl.MeteorFSM
							if not bn then
								if bo.phase ~= "IDLE" then
									bo.phase = "IDLE"
									bo.status = "Idle"
									U.releaseOwnership("meteor")
								end
								return _F
							end
							local bq = os.clock()
							if bq - bo.lastStepAt < 0.6 then
								return _T
							end
							bo.lastStepAt = bq
							if not U.isAlive() then
								return _F
							end
							if not U.claimOwnership("meteor") and not bm then
								return _F
							end
							local bs = workspace:FindFirstChild("RainMeteor", _T)
								or workspace:FindFirstChild("Meteor", _T)
							if bs then
								bo.lastSeenAt = bq
								local bt = U.getPositionOf(bs)
								local bu = bt and U.raycastGround(bt, 150)
								if bt and bu and (bt.Y - bu.Y) > 12 then
									bo.phase = "DODGING"
									bo.status = "Getting clear of a falling meteor"
									local bw = _tn(U.getFlag("SOMeteorClearRadius", 55)) or 55
									U.moveToTarget(_vn(bu.X + bw, bu.Y + 4, bu.Z), 0)
									return _T
								end
								bo.phase = "LOOTING"
								bo.status = "Going to the meteor shower"
								U.moveToTarget(bs, 0)
								local pr = bs:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr and pr.Enabled and U.firePromptSafe(pr, 1.0) then
									bo.lootedCount += 1
								end
								return _T
							end
							bo.phase = "WAITING"
							bo.status = "Waiting for meteor"
							if bo.lastSeenAt == 0 then
								bo.lastSeenAt = bq
							end
							local bt = _tn(U.getFlag("SOMeteorHopAfter", 45)) or 45
							if not bm and U.getFlag("SOMeteorHop", _F) and (bq - bo.lastSeenAt) >= bt then
								bo.lastSeenAt = bq
								C.safeHop("No meteors present", { SOMeteorFarm = _T, SOMeteorHop = _T })
							end
							return _F
						end
						function I.stepBuriedFarm(bm)
							local bn = bm or U.getFlag("SOBuriedFarm", _F)
							local bo = bl.BuriedFSM
							if not bn then
								if bo.phase ~= "IDLE" then
									bo.phase = "IDLE"
									bo.status = "Idle"
									U.releaseOwnership("buried")
								end
								return _F
							end
							local bq = os.clock()
							if bq - bo.lastStepAt < 0.75 then
								return _T
							end
							bo.lastStepAt = bq
							if not U.isAlive() then
								return _F
							end
							if not U.claimOwnership("buried") and not bm then
								return _F
							end
							local bs = workspace:FindFirstChild("Buried", _T)
								or workspace:FindFirstChild("BeachCache", _T)
							if bs then
								local pr = bs:IsA("ProximityPrompt") and bs
									or bs:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr and pr.Enabled then
									bo.lastFoundAt = bq
									bo.phase = "DIGGING"
									bo.status = "Digging buried supplies"
									U.moveToTarget(bs, 0)
									if U.firePromptSafe(pr, 1.0) then
										bo.dugCount += 1
									end
									return _T
								end
							end
							bo.phase = "SCANNING"
							bo.status = "No buried supplies"
							if bo.lastFoundAt == 0 then
								bo.lastFoundAt = bq
							end
							local bt = _tn(U.getFlag("SOBuriedHopAfter", 40)) or 40
							if not bm and U.getFlag("SOBuriedHop", _F) and (bq - bo.lastFoundAt) >= bt then
								bo.lastFoundAt = bq
								C.safeHop("No buried supplies on beach", { SOBuriedFarm = _T, SOBuriedHop = _T })
							end
							return _F
						end
						function I.findCraftingStation()
							local bm = workspace:FindFirstChild("Game")
							local bn = bm and bm:FindFirstChild("Gardening")
							local bo = bn and bn:FindFirstChild("ProcessingStations")
							local bq = bo and bo:FindFirstChild("Crafting")
							if bq then
								return bq:FindFirstChild("GardenCraft", _T) or bq
							end
							return workspace:FindFirstChild("GardenCraft", _T)
						end
						function I.craftSelectedRecipe(bm)
							local bn = bl.CraftFSM
							local bo = _ts(U.getFlag("SOCraftRecipe", "Mysterious Arrow"))
							local bq = D.CRAFT_RECIPES[bo]
							if not bq then
								return _F
							end
							local bs = _F
							for _, bt in _ip(bq.ingredients) do
								local bu = U.countInventoryItem(bt.name)
								if bu < bt.count then
									bs = _T
									if U.getFlag("SOCraftBuy", _F) and bt.shopId then
										local bw = os.clock()
										if bw - bn.lastBuyAt >= 3.0 then
											bn.lastBuyAt = bw
											U.fireRemoteSafe("Gardening", _F, "Buy", bt.shopId)
										end
									end
								end
							end
							if bs then
								bn.phase = "MISSING_MATS"
								bn.status = "Missing ingredients for " .. bo
								if bm then
									U.notify("Auto Craft", bn.status, 3)
								end
								return _F
							end
							local bt = I.findCraftingStation()
							if bt then
								U.moveToTarget(bt, 0)
								local pr = bt:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr and pr.Enabled then
									U.firePromptSafe(pr, 0.8)
								end
							end
							local ok = U.fireRemoteSafe("Gardening", bm, "Craft", bq.recipeId)
							if ok then
								bn.phase = "CRAFTED"
								bn.craftedCount += 1
								bn.status = "Crafted " .. bo
								if bm then
									U.notify("Auto Craft", bn.status, 3)
								end
							end
							return ok
						end
						function I.stepAutoCraft()
							local bm = U.getFlag("SOAutoCraft", _F)
							local bn = bl.CraftFSM
							if not bm then
								if bn.phase ~= "IDLE" then
									bn.phase = "IDLE"
									bn.status = "Idle"
								end
								return _F
							end
							local bo = os.clock()
							if bo - bn.lastStepAt < 2.0 then
								return _T
							end
							bn.lastStepAt = bo
							if not U.isAlive() then
								return _F
							end
							return I.craftSelectedRecipe(_F)
						end
						function I.collectHowlerCases()
							local bm = U.getRoot()
							local bn = bm and bm.Position or _V3.zero
							local bo = {}
							for _, bq in _ip(workspace:GetDescendants()) do
								if bq:IsA("ProximityPrompt") and bq.Enabled and bq.Parent then
									local bs = bq.Parent.Name
									local bt = bs:lower()
									if
										(bt:find("case", 1, _T) or bt:find("crate", 1, _T) or bt:find("howler", 1, _T))
										and not bl.HowlerFSM.openedCases[bq.Parent]
									then
										local bu = U.getPositionOf(bq.Parent)
										if bu then
											_tin(
												bo,
												{ id = bs, instance = bq.Parent, prompt = bq, pos = bu, dist = (bu - bn).Magnitude }
											)
										end
									end
								end
							end
							table.sort(bo, function(a, b)
								return a.dist < b.dist
							end)
							return bo
						end
						function I.stepHowlerCases()
							local bm = U.getFlag("SOHowlerCaseFarm", _F)
							local bn = bl.HowlerFSM
							if not bm then
								if bn.phase ~= "IDLE" then
									bn.phase = "IDLE"
									bn.status = "Idle"
									U.releaseOwnership("howler")
								end
								return _F
							end
							local bo = os.clock()
							if bo - bn.lastStepAt < 0.7 then
								return _T
							end
							bn.lastStepAt = bo
							if not U.isAlive() then
								bn.phase = "WAITING_RESPAWN"
								bn.status = "Waiting for you to respawn"
								return _F
							end
							if not U.claimOwnership("howler") then
								return _F
							end
							local bq = I.collectHowlerCases()
							if #bq == 0 then
								bn.phase = "DONE"
								bn.status = _sf("All %d cases opened", bn.openedCount)
								if U.getFlag("SOHowlerHopWhenDone", _F) then
									C.safeHop(bn.status, { SOHowlerCaseFarm = _T, SOHowlerHopWhenDone = _T })
								end
								return _F
							end
							local bs = bq[1]
							bn.phase = "OPENING"
							bn.status = "Opening " .. bs.id
							U.moveToTarget(bs.instance, 0)
							if U.firePromptSafe(bs.prompt, 1.2) then
								bn.openedCases[bs.instance] = _T
								bn.openedCount += 1
								bn.status = _sf("Opened %s (%d total)", bs.id, bn.openedCount)
							else
								bn.failedSpots[bs.id] = (bn.failedSpots[bs.id] or 0) + 1
								if bn.failedSpots[bs.id] >= 2 then
									bn.openedCases[bs.instance] = _T
									bn.status = "Couldn't open " .. bs.id .. ", trying the others"
								end
							end
							return _T
						end
						if bi and type(bi.AddGroupbox) == "function" then
							local bm = bi:AddGroupbox("Item, Arrow & Meteor Options", "package-search")
							local bn = bm:AddLabel("Picked: 0 | Arrows: 0 | Rolls: 0")
							bk.UI.ItemStatsLabel = bn
							if U.hasControl("SOItemAny") then
								bm:AddToggle("SOItemAny", {
									Text = "Pick Any Item",
									Description = "Collects any recognized arrow, roka, meteor or case",
									Default = a0.SOItemAny,
									Callback = function(v)
										a0.SOItemAny = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOItemHop") then
								bm:AddToggle("SOItemHop", {
									Text = "Item Hop When Empty",
									Default = a0.SOItemHop,
									Callback = function(v)
										a0.SOItemHop = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOItemHopAfter") then
								bm:AddSlider("SOItemHopAfter", {
									Text = "Item Hop Delay (s)",
									Default = a0.SOItemHopAfter,
									Min = 10,
									Max = 180,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										a0.SOItemHopAfter = _tn(v) or 30
									end,
								})
							end
							if U.hasControl("SOArrowBuyDetector") then
								bm:AddToggle("SOArrowBuyDetector", {
									Text = "Auto Buy Metal Detector",
									Default = a0.SOArrowBuyDetector,
									Callback = function(v)
										a0.SOArrowBuyDetector = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOArrowAutoUse") then
								bm:AddToggle("SOArrowAutoUse", {
									Text = "Auto Use Collected Arrow",
									Default = a0.SOArrowAutoUse,
									Callback = function(v)
										a0.SOArrowAutoUse = v and _T or _F
									end,
								})
							end
							if U.hasControl("SORollArrow") then
								bm:AddToggle("SORollArrow", {
									Text = "Use Arrows When Standless",
									Default = a0.SORollArrow,
									Callback = function(v)
										a0.SORollArrow = v and _T or _F
									end,
								})
							end
							if U.hasControl("SORollKeepLegendary") then
								bm:AddToggle("SORollKeepLegendary", {
									Text = "Keep Legendary+",
									Description = "Automatically stops Auto Roll on Legendary or higher stands",
									Default = a0.SORollKeepLegendary,
									Callback = function(v)
										a0.SORollKeepLegendary = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOMeteorHopAfter") then
								bm:AddSlider("SOMeteorHopAfter", {
									Text = "Meteor Hop Delay (s)",
									Default = a0.SOMeteorHopAfter,
									Min = 10,
									Max = 180,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										a0.SOMeteorHopAfter = _tn(v) or 45
									end,
								})
							end
							if U.hasControl("SOBuriedHop") then
								bm:AddToggle("SOBuriedHop", {
									Text = "Buried Hop When Empty",
									Default = a0.SOBuriedHop,
									Callback = function(v)
										a0.SOBuriedHop = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOBuriedHopAfter") then
								bm:AddSlider("SOBuriedHopAfter", {
									Text = "Buried Hop Delay (s)",
									Default = a0.SOBuriedHopAfter,
									Min = 10,
									Max = 180,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										a0.SOBuriedHopAfter = _tn(v) or 40
									end,
								})
							end
							local bo = bi:AddGroupbox("Crafting, Cases & Webhooks", "hammer")
							if U.hasControl("SOCraftRecipe") then
								bo:AddDropdown("SOCraftRecipe", {
									Text = "Craft Recipe",
									Values = { "Mysterious Arrow", "Mysterious Fertilizer", "Rokaka Seed", "Garden Pot" },
									Default = a0.SOCraftRecipe,
									Callback = function(v)
										a0.SOCraftRecipe = _ts(v or "Mysterious Arrow")
									end,
								})
							end
							if U.hasControl("SOAutoCraft") then
								bo:AddToggle("SOAutoCraft", {
									Text = "Auto Craft",
									Default = a0.SOAutoCraft,
									Callback = function(v)
										a0.SOAutoCraft = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOCraftBuy") then
								bo:AddToggle("SOCraftBuy", {
									Text = "Buy Missing Craft Mats",
									Default = a0.SOCraftBuy,
									Callback = function(v)
										a0.SOCraftBuy = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOHowlerCaseFarm") then
								bo:AddToggle("SOHowlerCaseFarm", {
									Text = "Auto Open Cases / Crates",
									Description = "Searches loaded map areas and opens nearby Supply/Howler cases",
									Default = a0.SOHowlerCaseFarm,
									Callback = function(v)
										a0.SOHowlerCaseFarm = v and _T or _F
										if not a0.SOHowlerCaseFarm then
											U.releaseOwnership("howler")
										end
									end,
								})
							end
							if U.hasControl("SOHowlerHopWhenDone") then
								bo:AddToggle("SOHowlerHopWhenDone", {
									Text = "Hop When All Cases Opened",
									Default = a0.SOHowlerHopWhenDone,
									Callback = function(v)
										a0.SOHowlerHopWhenDone = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOItemWebhook") then
								bo:AddToggle("SOItemWebhook", {
									Text = "Item Drop Webhook",
									Default = a0.SOItemWebhook,
									Callback = function(v)
										a0.SOItemWebhook = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOItemWebhookUrl") then
								bo:AddInput("SOItemWebhookUrl", {
									Text = "Webhook URL",
									Default = a0.SOItemWebhookUrl,
									Placeholder = "https://discord.com/api/webhooks/...",
									Callback = function(v)
										a0.SOItemWebhookUrl = _ts(v or "")
									end,
								})
							end
							if U.hasControl("SOItemMinRarity") then
								bo:AddDropdown("SOItemMinRarity", {
									Text = "Min Webhook Rarity",
									Values = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" },
									Default = a0.SOItemMinRarity,
									Callback = function(v)
										a0.SOItemMinRarity = _ts(v or "Rare")
									end,
								})
							end
							bo:AddButton({
								Text = "Craft Selected Now",
								Callback = function()
									I.craftSelectedRecipe(_T)
								end,
							})
							bo:AddButton({
								Text = "Scan World Pickups",
								Callback = function()
									local bq = I.scanWorldPickups()
									U.notify("World Scan", _sf("Found %d available pickups", #bq), 3)
								end,
							})
							bo:AddButton({
								Text = "Test Item Webhook",
								Callback = function()
									local bq = _ts(U.getFlag("SOItemWebhookUrl", ""))
									if #bq < 16 then
										U.notify("Webhook", "Put your webhook link in first", 4)
										return
									end
									if type(U.getHttpRequest()) ~= "function" then
										U.notify("Webhook", "Your executor can't send web requests", 4)
										return
									end
									local ok = I.sendWebhook(
										"Webhook Connected",
										"STAND OUT webhooks are working. Your posts look like this",
										3066993
									)
									U.notify("Webhook", ok and "Test message sent!" or "Webhook request failed", 3)
								end,
							})
						end
					end
					do
						local P = bk.Priority
						local U = bk.Utils
						local C = bk.Combat
						local M = bk.Mobs
						local I = bk.Items
						local bl = bk.Runtime
						local function bm()
							local bn = U.getFlag(
								"PriorityOrder",
								{ "Raid", "Boss", "Meteor", "Bounty", "Roka", "Item", "Buried", "Mob" }
							)
							if type(bn) ~= "table" then
								return { "Raid", "Boss", "Meteor", "Bounty", "Roka", "Item", "Buried", "Mob" }
							end
							if #bn > 0 then
								return bn
							end
							local bo = {}
							for k, on in _pr(bn) do
								if on then
									_tin(bo, _ts(k))
								end
							end
							if #bo == 0 then
								return { "Raid", "Boss", "Meteor", "Bounty", "Roka", "Item", "Buried", "Mob" }
							end
							return bo
						end
						function P.hasWork(bn)
							if bn == "Raid" then
								return U.inRaidServer()
							elseif bn == "Boss" then
								return M.findBestTarget(U.getFlag("SOBossPicks", {}), _T, nil) ~= nil
							elseif bn == "Meteor" then
								return (
									workspace:FindFirstChild("RainMeteor", _T) or workspace:FindFirstChild("Meteor", _T)
								) ~= nil
							elseif bn == "Bounty" then
								return workspace:FindFirstChild("BountyIncident", _T) ~= nil
							elseif bn == "Roka" then
								local bo = workspace:FindFirstChild("Game")
								local bq = bo and bo:FindFirstChild("Gardening")
								if not bq then
									return _F
								end
								for _, bs in _ip(bq:GetDescendants()) do
									if bs:IsA("Model") or bs:IsA("BasePart") then
										local bt = bs:GetAttribute("Stage")
										if bt == "Ready" or bt == "Empty" or bt == "DirtReady" then
											return _T
										end
									end
								end
								return _F
							elseif bn == "Item" then
								return #(I.scanWorldPickups()) > 0
							elseif bn == "Buried" then
								return (
									workspace:FindFirstChild("Buried", _T) or workspace:FindFirstChild("BeachCache", _T)
								) ~= nil
							elseif bn == "Mob" then
								return M.findBestTarget(U.getFlag("SOMobPicks", {}), _F, nil) ~= nil
							end
							return _F
						end
						function P.runTask(bn)
							if bn == "Raid" then
								local bo = M.findBestTarget(nil, _F, nil)
								if bo then
									local mr = U.getRoot(bo)
									if mr then
										U.setAnchor(C.getTacticalCFrame(mr), 0)
										C.performCombat(bo)
										return _T
									end
								end
								return _F
							elseif bn == "Boss" then
								return M.stepBossFarm(_T)
							elseif bn == "Meteor" then
								return I.stepMeteorFarm(_T)
							elseif bn == "Bounty" then
								local bo = workspace:FindFirstChild("BountyIncident", _T)
								if bo then
									U.moveToTarget(bo, 0)
									local pr = bo:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pr and pr.Enabled then
										U.firePromptSafe(pr, 1.0)
									end
									return _T
								end
								return _F
							elseif bn == "Roka" then
								local bo = workspace:FindFirstChild("Game")
								local bq = bo and bo:FindFirstChild("Gardening")
								if bq then
									for _, bs in _ip(bq:GetDescendants()) do
										if bs:IsA("ProximityPrompt") and bs.Enabled and bs.Parent then
											U.moveToTarget(bs.Parent, 0)
											U.firePromptSafe(bs, 1.0)
											return _T
										end
									end
								end
								return _F
							elseif bn == "Item" then
								return I.stepItemFarm(_T)
							elseif bn == "Buried" then
								return I.stepBuriedFarm(_T)
							elseif bn == "Mob" then
								return M.stepMobFarm(_T)
							end
							return _F
						end
						function P.stepPriority(bn)
							local bo = bn or U.getFlag("SOPriority", _F)
							local bq = bl.PriorityFSM
							if not bo then
								if bq.phase ~= "IDLE" then
									bq.phase = "IDLE"
									bq.status = "Off"
									bq.activeTask = nil
									U.releaseOwnership("priority")
								end
								return _F
							end
							local bs = os.clock()
							if not bn and (bs - bq.lastStepAt < 0.2) then
								return _T
							end
							bq.lastStepAt = bs
							if not U.isAlive() then
								bq.phase = "WAITING_RESPAWN"
								bq.status = "Waiting for respawn"
								return _F
							end
							if
								U.getFlag("SOPriorityPauseOnRaid", _T)
								and U.inRaidServer()
								and bq.activeTask ~= "Raid"
							then
								bq.activeTask = "Raid"
								bq.taskStartedAt = bs
							end
							U.claimOwnership("priority")
							local bt = U.getFlag("SOPriorityStayOnTarget", _T)
							local bu = _tn(U.getFlag("SOPriorityMaxTaskTime", 45)) or 45
							local bw = _tn(U.getFlag("SOPrioritySwitchDelay", 2.0)) or 2.0
							if bq.activeTask and bt and (bs - bq.taskStartedAt) < bu then
								if P.hasWork(bq.activeTask) and P.runTask(bq.activeTask) then
									bq.phase = "RUNNING"
									bq.status = "Up now: " .. bq.activeTask
									U.setStatus("Priority: " .. bq.activeTask)
									return _T
								end
							end
							if (bs - bq.lastSwitchAt) < bw and bq.activeTask and P.hasWork(bq.activeTask) then
								P.runTask(bq.activeTask)
								return _T
							end
							local bx = bm()
							for _, by in _ip(bx) do
								if P.hasWork(by) then
									if bq.activeTask ~= by then
										bq.activeTask = by
										bq.taskStartedAt = bs
										bq.lastSwitchAt = bs
									end
									if P.runTask(by) then
										bq.phase = "RUNNING"
										bq.cycles += 1
										bq.status = "Up now: " .. by
										U.setStatus("Priority: " .. by)
										return _T
									end
								end
							end
							bq.activeTask = nil
							bq.phase = "WAITING"
							bq.status = "Nothing in your list has work right now"
							U.clearAnchor()
							U.setStatus("Priority: Idle")
							return _F
						end
						if bj and type(bj.AddGroupbox) == "function" then
							local bn = bj:AddGroupbox("Priority Controls & Telemetry", "activity")
							local bo = bn:AddLabel("Priority: Off")
							bk.UI.PriorityStatusLabel = bo
							if U.hasControl("SOPriorityStayOnTarget") then
								bn:AddToggle("SOPriorityStayOnTarget", {
									Text = "Finish Current Target",
									Description = "Stays on one target till it's gone before switching",
									Default = a0.SOPriorityStayOnTarget,
									Callback = function(v)
										a0.SOPriorityStayOnTarget = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOPriorityPauseOnRaid") then
								bn:AddToggle("SOPriorityPauseOnRaid", {
									Text = "Focus Raid When In Raid",
									Default = a0.SOPriorityPauseOnRaid,
									Callback = function(v)
										a0.SOPriorityPauseOnRaid = v and _T or _F
									end,
								})
							end
							if U.hasControl("SOPrioritySwitchDelay") then
								bn:AddSlider("SOPrioritySwitchDelay", {
									Text = "Task Switch Delay (s)",
									Default = a0.SOPrioritySwitchDelay,
									Min = 0.5,
									Max = 10,
									Decimals = 1,
									Suffix = "s",
									Callback = function(v)
										a0.SOPrioritySwitchDelay = _tn(v) or 2.0
									end,
								})
							end
							if U.hasControl("SOPriorityMaxTaskTime") then
								bn:AddSlider("SOPriorityMaxTaskTime", {
									Text = "Max Task Lock (s)",
									Default = a0.SOPriorityMaxTaskTime,
									Min = 10,
									Max = 180,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										a0.SOPriorityMaxTaskTime = _tn(v) or 45
									end,
								})
							end
							if U.hasControl("SOPriorityAutoResume") then
								bn:AddToggle("SOPriorityAutoResume", {
									Text = "Auto Resume Priority On Boot",
									Default = a0.SOPriorityAutoResume,
									Callback = function(v)
										a0.SOPriorityAutoResume = v and _T or _F
									end,
								})
							end
							bn:AddButton({
								Text = "Run Priority Step Once",
								Callback = function()
									local bq = P.stepPriority(_T)
									U.notify(
										"Priority Runner",
										bq and ("Ran: " .. _ts(bl.PriorityFSM.activeTask or "Task"))
											or "Nothing in your list has work right now",
										3
									)
								end,
							})
							bn:AddButton({
								Text = "Reset Priority State",
								Callback = function()
									bl.PriorityFSM.activeTask = nil
									bl.PriorityFSM.phase = "IDLE"
									bl.PriorityFSM.status = "Off"
									bl.PriorityFSM.cycles = 0
									U.clearAnchor()
									U.releaseOwnership(nil)
									U.notify("Priority Runner", "Priority scheduler reset", 2)
								end,
							})
						end
						local bn = {
							"SOMobFarm",
							"SOBossFarm",
							"SOStoryFarm",
							"SOSideFarm",
							"SOItemFarm",
							"SOArrowFarm",
							"SOAutoRoll",
							"SOMeteorFarm",
							"SOBuriedFarm",
							"SOPriority",
						}
						for _, bo in _ip(bn) do
							local bq = aX and aX.Options and aX.Options[bo]
							if type(bq) == "table" and type(bq.OnChanged) == "function" then
								bq:OnChanged(function(bs)
									a0[bo] = bs and _T or _F
									if not bs then
										U.clearAnchor()
										U.releaseOwnership(nil)
									end
								end)
							end
						end
						local function bo(bq)
							if S.Unloaded or (aX and aX.Unloaded) then
								return
							end
							if U.getFlag("SOPriority", _F) then
								P.stepPriority(_F)
							else
								if U.getFlag("SOBossFarm", _F) then
									M.stepBossFarm(_F)
								end
								if U.getFlag("SOMobFarm", _F) then
									M.stepMobFarm(_F)
								end
								if U.getFlag("SOMeteorFarm", _F) then
									I.stepMeteorFarm(_F)
								end
								if U.getFlag("SOItemFarm", _F) then
									I.stepItemFarm(_F)
								end
								if U.getFlag("SOArrowFarm", _F) then
									I.stepArrowFarm(_F)
								end
								if U.getFlag("SOBuriedFarm", _F) then
									I.stepBuriedFarm(_F)
								end
							end
							if U.getFlag("SOStoryFarm", _F) then
								bk.Quests.stepStoryFarm(_F)
							end
							if U.getFlag("SOSideFarm", _F) then
								bk.Quests.stepSideQuestFarm(_F)
							end
							if U.getFlag("SOAutoRoll", _F) then
								I.stepAutoRoll()
							end
							if U.getFlag("SOAutoCraft", _F) then
								I.stepAutoCraft()
							end
							if U.getFlag("SOHowlerCaseFarm", _F) then
								I.stepHowlerCases()
							end
							bk.Quests.stepProgression()
						end
						local function bq(bs)
							if S.Unloaded or (aX and aX.Unloaded) then
								return
							end
							local bt = bl.Anchor
							if bt.active and bt.cframe then
								local bu = U.getRoot()
								if bu and not U.inCar() and not bk.Quests.isDialogueOpen() then
									local bw = bt.cframe
									if bt.underDepth > 0 then
										local bx = U.raycastGround(bw.Position + _vn(0, 10, 0), 70)
										if bx then
											bw = _cf(
												bw.Position.X,
												_mn(bw.Position.Y, bx.Y - bt.underDepth),
												bw.Position.Z
											)
										end
									end
									bu.CFrame = bw
									U.safeZeroVelocity(bu)
								end
							end
							local bu = os.clock()
							if bu - bl.Overlay.lastRenderAt >= 0.35 then
								bl.Overlay.lastRenderAt = bu
								if bk.UI.MobStatsLabel and type(bk.UI.MobStatsLabel.SetText) == "function" then
									_pc(
										bk.UI.MobStatsLabel.SetText,
										bk.UI.MobStatsLabel,
										_sf("Mob Kills: %d | State: %s", bl.MobFSM.kills, bl.MobFSM.status)
									)
								end
								if bk.UI.BossStatsLabel and type(bk.UI.BossStatsLabel.SetText) == "function" then
									local bw = 0
									local r = U.getRoot()
									if r then
										bw = #(C.findThrowableProps(r.Position, U.getFlag("SOFarmThrowRange", 90)))
									end
									_pc(
										bk.UI.BossStatsLabel.SetText,
										bk.UI.BossStatsLabel,
										_sf("Boss Kills: %d | Throwables: %d", bl.BossFSM.kills, bw)
									)
								end
								if bk.UI.QuestStatusLabel and type(bk.UI.QuestStatusLabel.SetText) == "function" then
									local bw = U.getFlag("SOStoryFarm", _F) and bl.StoryFSM.status
										or (U.getFlag("SOSideFarm", _F) and bl.SideFSM.status or "Idle")
									_pc(
										bk.UI.QuestStatusLabel.SetText,
										bk.UI.QuestStatusLabel,
										"Quest Status: " .. _ts(bw)
									)
								end
								if bk.UI.ItemStatsLabel and type(bk.UI.ItemStatsLabel.SetText) == "function" then
									_pc(
										bk.UI.ItemStatsLabel.SetText,
										bk.UI.ItemStatsLabel,
										_sf(
											"Picked: %d | Arrows: %d | Rolls: %d",
											bl.ItemFSM.pickedCount,
											bl.ArrowFSM.collectedCount,
											bl.RollFSM.rolls
										)
									)
								end
								if
									bk.UI.PriorityStatusLabel
									and type(bk.UI.PriorityStatusLabel.SetText) == "function"
								then
									_pc(
										bk.UI.PriorityStatusLabel.SetText,
										bk.UI.PriorityStatusLabel,
										"Priority: " .. _ts(bl.PriorityFSM.status)
									)
								end
							end
						end
						local function bs()
							U.clearAnchor()
							U.releaseOwnership(nil)
							for _, bt in _ip(bl.TempConns) do
								if bt and type(bt.Disconnect) == "function" then
									_pc(bt.Disconnect, bt)
								end
							end
							table.clear(bl.TempConns)
							bl.MobFSM.phase = "IDLE"
							bl.MobFSM.target = nil
							bl.BossFSM.phase = "IDLE"
							bl.BossFSM.target = nil
							bl.StoryFSM.phase = "IDLE"
							bl.SideFSM.phase = "IDLE"
							bl.ItemFSM.phase = "IDLE"
							bl.ArrowFSM.phase = "IDLE"
							bl.RollFSM.phase = "IDLE"
							bl.MeteorFSM.phase = "IDLE"
							bl.BuriedFSM.phase = "IDLE"
							bl.CraftFSM.phase = "IDLE"
							bl.HowlerFSM.phase = "IDLE"
							bl.PriorityFSM.phase = "IDLE"
							bl.PriorityFSM.activeTask = nil
						end
						_tin(S.StepHooks, { name = "StandOut_FarmExt_Step", fn = bo })
						_tin(S.RenderHooks, { name = "StandOut_FarmExt_Render", fn = bq })
						_tin(S.UnloadHooks, bs)
						task.defer(function()
							if S.Unloaded or (aX and aX.Unloaded) then
								return
							end
							_pc(M.refreshMobDropdown)
							if U.getFlag("SOFarmResume", _F) then
								_pc(C.consumeHopResume)
							end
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
					if type(aW) ~= "table" then
						return
					end
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S
						or {
							Unloaded = _F,
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							Connections = {},
							TempConnections = {},
							State = {},
						}
					local a0 = aW.State or S.State or {}
					local a1 = aW.Connections or S.Connections or {}
					local a2 = aW.SavedOriginals or {}
					local a3 = aW.Players or game:GetService("Players")
					local a4 = aW.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a5 = aW.RunService or game:GetService("RunService")
					local a6 = aW.TweenService or game:GetService("TweenService")
					local a7 = aW.UserInputService or game:GetService("UserInputService")
					local a8 = aW.HttpService or game:GetService("HttpService")
					local a9 = aW.VirtualUser or game:GetService("VirtualUser")
					local a_ = aW.VirtualInputManager or game:GetService("VirtualInputManager")
					local ba = aW.ProximityPromptService or game:GetService("ProximityPromptService")
					local bc = aW.TeleportService or game:GetService("TeleportService")
					local bd = nil
					_pc(function()
						bd = game:FindService("TextChatService") or game:GetService("TextChatService")
					end)
					local be = aW.LocalPlayer or (a3 and a3.LocalPlayer)
					local bf = aW.KNOWN_BOSSES or { "Jotaro", "DIO", "Highway Star", "Howler", "Kira", "Diavolo" }
					local bh = aW.RAID_LIST or { "Train Raid", "Highway Star", "77 Rings", "Howler" }
					local bi = aW.BOUNTY_KINDS or { "Assembly", "Gem", "Box", "Lenny Cop Car", "Go Fish" }
					local bj = aW.STAND_LIST or {}
					local bk = aZ.CombatTab or aW.CombatTab
					local bl = aZ.BountiesSub or aW.BountiesSub
					local bm = aZ.RaidsTab or aW.RaidsTab
					local bn = aZ.RaidsSub or aW.RaidsSub
					local bo = aW.CombatRaidsExt or {}
					aW.CombatRaidsExt = bo
					bo.Core = bo.Core or {}
					bo.Sched = bo.Sched or {}
					bo.Lock = bo.Lock or {}
					bo.Remotes = bo.Remotes or {}
					bo.Modules = bo.Modules or {}
					bo.Entities = bo.Entities or {}
					bo.Travel = bo.Travel or {}
					bo.Combat = bo.Combat or {}
					bo.Parry = bo.Parry or {}
					bo.ParryBuilder = bo.ParryBuilder or {}
					bo.Aim = bo.Aim or {}
					bo.Pilot = bo.Pilot or {}
					bo.Minigames = bo.Minigames or {}
					bo.Bounties = bo.Bounties or {}
					bo.Eliminations = bo.Eliminations or {}
					bo.Raids = bo.Raids or {}
					bo.UI = bo.UI or {}
					bo.Runtime = bo.Runtime
						or {
							Conns = {},
							TempConns = {},
							Labels = {},
							RemoteWarned = {},
							SettingFlags = {},
							VisualizerParts = {},
							CapturedAnims = {},
							ParryEntries = {},
							ParryCooldowns = _sm({}, { __mode = "k" }),
							LastHealth = nil,
							LastDamageAt = 0,
							LastParryAt = 0,
							LastExGen = 0,
							SilentAimHooked = _F,
							OrigAimFn = nil,
							OrigNamecall = nil,
							StickyTarget = nil,
							RaidStartedAt = 0,
							RaidResultsAt = nil,
							RaidLoopToken = nil,
							RaidLastHeartbeat = 0,
							RaidCooldownCheckedAt = 0,
							RaidTally = { runs = 0, clears = 0 },
							ElimState = {
								State = "Idle",
								Kind = "NPC",
								Username = nil,
								CharacterName = nil,
								Character = nil,
								Level = nil,
								Position = nil,
								Respawning = _F,
								RespawnAt = 0,
								StartedAt = 0,
								Noted = nil,
								Suspect = nil,
								Pursuing = nil,
								IceRetryAt = 0,
								LastStatus = "",
								LastTargetText = "",
							},
							BountyState = {
								ActiveKind = nil,
								Objective = nil,
								LastObjPos = nil,
								AcceptedAt = 0,
								LastRewardCheckAt = 0,
								PendingRewardId = nil,
								LastStatus = "",
							},
							KaraokeState = { Playing = nil, LastScanAt = 0 },
						}
					do
						local bq = {
							SOParryDodge = _T,
							SOParryDodgeCd = _T,
							SOParryPunishWith = "M1",
							SOParryBreaker = _F,
							SOParryPauseM1 = _T,
							SOParryAutoLearn = _T,
							SOParryPadding = 0,
							SOParryHold = 0.2,
							SOParryTarget = "All",
							SOParryVisual = _F,
							SOBuilderCapture = _F,
							SOBuilderVisualize = _F,
							SOBuilderAutoSync = _T,
							SOBuilderSelectedAnim = "",
							SOBuilderStartSec = 0.25,
							SOBuilderHold = 0.2,
							SOBuilderAction = "Parry",
							SOKillAura = _F,
							SOKillAuraRange = 18,
							SOCombatSkills = { "E", "T", "Y", "G" },
							SOAutoCombo = _F,
							SOExModeSkills = _F,
							SONoDashCooldown = _F,
							SOAutoCloak = _F,
							SOAimSmoothing = 0.25,
							SOAimTargets = "Nearest Either",
							AimSmoothStyle = "Linear",
							StickyTargets = _F,
							SOSilentAim = _F,
							SOPilotAuto = _F,
							SOPilotAttach = _F,
							SOPilotRange = 150,
							SOPilotPlayer = "-- None --",
							SOBountyAutoClaim = _T,
							SOBountyHop = _F,
							SOBountyTier = 1,
							SOElimPlayers = _F,
							SOElimFarmGiveUp = 180,
							SOElimHop = _F,
							SOElimTargetPlayer = "-- None --",
							SORaidCycle = _F,
							SORaidAutoReady = _T,
							SORaidInstaKill = _F,
							SORaidBossSkills = _T,
							SORaidBackOff = _F,
							SORaidBackOffAt = 30,
							SORaidHazardAvoid = _T,
							SORaidShopAuto = _F,
							SORaidHowlerCases = _F,
							SORaidAutoHop = _F,
						}
						for k, v in _pr(bq) do
							if a0[k] == nil then
								a0[k] = v
							end
						end
						local bs = bo.Core
						local bt = bo.Runtime
						local function bu(bw)
							if type(bw) ~= "string" or bw == "" then
								return nil
							end
							local v = _rg(_G, bw)
							if v ~= nil then
								return v
							end
							local bx = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bx) == "function" then
								local ok, by = _pc(bx)
								if ok and type(by) == "table" then
									local ev = _rg(by, bw)
									if ev ~= nil then
										return ev
									end
								end
							end
							return nil
						end
						bs.resolveGlobal = bu
						local function bw(bx, by, bz)
							if aX and type(aX.Notify) == "function" then
								_pc(
									aX.Notify,
									aX,
									{ Title = _ts(bx or "Katalyst"), Description = _ts(by or ""), Time = _tn(bz) or 3 }
								)
							end
						end
						bs.notify = bw
						local function bx(by, fn, ...)
							if type(aW.safeCall) == "function" then
								return aW.safeCall(by, fn, ...)
							end
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return _pc(fn, ...)
						end
						bs.safeCall = bx
						local function by(bz, bA)
							if type(a0) == "table" and a0[bz] ~= nil then
								return a0[bz]
							end
							if aX and aX.Flags and aX.Flags[bz] ~= nil then
								return aX.Flags[bz]
							end
							local bB = aX and aX.Options and aX.Options[bz]
							if type(bB) == "table" and bB.Value ~= nil then
								return bB.Value
							end
							local bC = aX and aX.Toggles and aX.Toggles[bz]
							if type(bC) == "table" and bC.Value ~= nil then
								return bC.Value
							end
							return bA
						end
						bs.getFlag = by
						local function bz(bA)
							if type(bA) ~= "string" or bA == "" or not aX then
								return _F
							end
							local bB = aX.Options and aX.Options[bA] ~= nil
							local bC = aX.Toggles and aX.Toggles[bA] ~= nil
							return (not bB) and not bC
						end
						bs.isControlMissing = bz
						local function bA(bB, bC, bD)
							if not aX or type(bB) ~= "string" or bB == "" then
								return _F
							end
							if bt.SettingFlags[bB] then
								return _F
							end
							bt.SettingFlags[bB] = _T
							local bE = _F
							_pc(function()
								local bF = aX.Options and aX.Options[bB]
								if type(bF) == "table" and type(bF.SetValue) == "function" and bF.Value ~= bC then
									bF:SetValue(bC, bD)
									bE = _T
								end
								local bG = aX.Toggles and aX.Toggles[bB]
								if
									type(bG) == "table"
									and bG ~= bF
									and type(bG.SetValue) == "function"
									and bG.Value ~= bC
								then
									bG:SetValue(bC, bD)
									bE = _T
								end
							end)
							bt.SettingFlags[bB] = nil
							return bE
						end
						bs.setControlValue = bA
						local function bB(bC, bD, bE, bF)
							if not bC or type(bC.AddToggle) ~= "function" or not bz(bD) then
								return nil
							end
							local ok, bG = _pc(bC.AddToggle, bC, bD, bE)
							if ok and bG and bF and aX and type(aX.BindKeybind) == "function" then
								_pc(aX.BindKeybind, aX, bG, bF)
							end
							return ok and bG or nil
						end
						bs.addToggleSafe = bB
						local function bC(bD, bE, bF)
							if not bD or type(bD.AddSlider) ~= "function" or not bz(bE) then
								return nil
							end
							local ok, bG = _pc(bD.AddSlider, bD, bE, bF)
							return ok and bG or nil
						end
						bs.addSliderSafe = bC
						local function bD(bE, bF, bG)
							if not bE or type(bE.AddDropdown) ~= "function" or not bz(bF) then
								return nil
							end
							local ok, bH = _pc(bE.AddDropdown, bE, bF, bG)
							return ok and bH or nil
						end
						bs.addDropdownSafe = bD
						local function bE(bF, bG, bH)
							if not bF or type(bF.AddInput) ~= "function" or not bz(bG) then
								return nil
							end
							local ok, bI = _pc(bF.AddInput, bF, bG, bH)
							return ok and bI or nil
						end
						bs.addInputSafe = bE
						local function bF(bG, bH)
							if not bG or type(bG.AddButton) ~= "function" then
								return nil
							end
							local ok, bI = _pc(bG.AddButton, bG, bH)
							return ok and bI or nil
						end
						bs.addButtonSafe = bF
						local function bG(bH, bI)
							if not bH or type(bH.AddLabel) ~= "function" then
								return nil
							end
							local ok, bJ = _pc(bH.AddLabel, bH, bI)
							return ok and bJ or nil
						end
						bs.addLabelSafe = bG
						local function bH(bI, bJ)
							local bK = bt.Conns[bI]
							if bK then
								_pc(function()
									if type(bK.Disconnect) == "function" or _tf(bK) == "RBXScriptConnection" then
										bK:Disconnect()
									end
								end)
								bt.Conns[bI] = nil
							end
							if bJ then
								bt.Conns[bI] = bJ
							end
							return bJ
						end
						bs.trackConn = bH
						local function bI(bJ)
							bH(bJ, nil)
						end
						bs.clearTrackedConn = bI
						local function bJ(bK)
							local bL = bu("isfolder")
							local bM = bu("makefolder")
							if type(bL) ~= "function" or type(bM) ~= "function" then
								return _F
							end
							local bN = ""
							local bO = _ts(bK):match("^(.*)[/\\][^/\\]+$") or _ts(bK)
							for bP in bO:gmatch("[^/\\]+") do
								bN = (bN == "") and bP or (bN .. "/" .. bP)
								local bQ, bR = _pc(bL, bN)
								if bQ and not bR then
									_pc(bM, bN)
								end
							end
							return _T
						end
						bs.ensureFolderPath = bJ
						local function bK(bL)
							local bM = bu("isfile")
							local bN = bu("readfile")
							if type(bN) ~= "function" then
								return nil
							end
							if type(bM) == "function" then
								local bO, ex = _pc(bM, bL)
								if not bO or not ex then
									return nil
								end
							end
							local bO, bP = _pc(bN, bL)
							if not bO or type(bP) ~= "string" or bP == "" then
								return nil
							end
							local bQ, bR = _pc(a8.JSONDecode, a8, bP)
							if bQ and type(bR) == "table" then
								return bR
							end
							return nil
						end
						bs.readJsonFile = bK
						local function bL(bM, bN)
							local bO = bu("writefile")
							if type(bO) ~= "function" then
								return _F
							end
							bJ(bM)
							local bP, bQ = _pc(a8.JSONEncode, a8, bN)
							if not bP or type(bQ) ~= "string" then
								return _F
							end
							local bR = _pc(bO, bM, bQ)
							return bR
						end
						bs.writeJsonFile = bL
						local function bM(bN)
							local bO = bu("listfiles")
							local bP = bu("isfolder")
							if type(bO) ~= "function" then
								return {}
							end
							if type(bP) == "function" then
								local bQ, ex = _pc(bP, bN)
								if not bQ or not ex then
									return {}
								end
							end
							local bQ, bR = _pc(bO, bN)
							if not bQ or type(bR) ~= "table" then
								return {}
							end
							local bS = {}
							for _, fp in _ip(bR) do
								local bT = _ts(fp):match("([^/\\]+)%.json$")
								if bT then
									_tin(bS, bT)
								end
							end
							table.sort(bS)
							return bS
						end
						bs.listJsonNames = bM
						local function bN(bO, bP, bQ, bR)
							local bS = os.clock() + (_tn(bP) or 5)
							local bT = _mx(0.02, _tn(bQ) or 0.1)
							local bU = 0
							local bV = _mx(1, math.ceil((_tn(bP) or 5) / bT) + 2)
							while bU < bV and os.clock() < bS do
								if S.Unloaded or (aX and aX.Unloaded) then
									return _F
								end
								if type(bR) == "function" and not bR() then
									return _F
								end
								local ok, bW = _pc(bO)
								if ok and bW then
									return _T
								end
								bU += 1
								_tkw(bT)
							end
							return _F
						end
						bs.waitUntil = bN
						local function bO(bP)
							local bQ = {}
							if type(bP) ~= "table" then
								return bQ
							end
							for k, v in _pr(bP) do
								if type(k) == "number" then
									if v ~= nil and v ~= _F then
										bQ[_ts(v)] = _T
									end
								elseif v then
									bQ[_ts(k)] = _T
								end
							end
							return bQ
						end
						bs.normalizeSet = bO
						local function bP(bQ)
							local n = _mf(_tn(bQ) or 0)
							local s = _ts(n)
							local bR = s
							local bS = 0
							while bS < 16 do
								bS += 1
								local bT, bU = bR:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
								bR = bT
								if bU == 0 then
									break
								end
							end
							return bR
						end
						bs.formatCommas = bP
						local function bQ(bR)
							local s = _mx(0, _mf(_tn(bR) or 0))
							if s >= 3600 then
								return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
							elseif s >= 60 then
								return _sf("%dm", _mf(s / 60))
							end
							return _ts(s) .. "s"
						end
						bs.formatDuration = bQ
					end
					do
						local bq = bo.Core
						local bs = bo.Sched
						local bt = bo.Lock
						local bu = bo.Remotes
						local bw = bo.Modules
						local bx = bo.Runtime
						local by = {}
						bs.Jobs = by
						function bs.every(bz, bA, fn, bB)
							if type(bz) ~= "string" or type(fn) ~= "function" then
								return
							end
							by[bz] = {
								interval = _mx(0.03, _tn(bA) or 0.2),
								fn = fn,
								nextAt = os.clock() + (_tn(bB) or 0),
								running = _F,
							}
						end
						function bs.stop(bz)
							if type(bz) == "string" then
								by[bz] = nil
							end
						end
						function bs.stopAll()
							table.clear(by)
						end
						function bs.tick()
							if S.Unloaded or (aX and aX.Unloaded) then
								return
							end
							local bz = os.clock()
							for bA, bB in _pr(by) do
								if not bB.running and bz >= bB.nextAt then
									bB.nextAt = bz + bB.interval
									bB.running = _T
									_tks(function()
										bq.safeCall("Sched:" .. bA, bB.fn)
										if by[bA] == bB then
											bB.running = _F
										end
									end)
								end
							end
						end
						bt.Owner = nil
						bt.ClaimedAt = 0
						function bt.claim(bz)
							bt.Owner = bz
							bt.ClaimedAt = os.clock()
							return _T
						end
						function bt.release(bz)
							if bz == nil or bt.Owner == bz then
								bt.Owner = nil
							end
						end
						function bt.holder()
							return bt.Owner
						end
						function bt.isHeldByOther(bz)
							return bt.Owner ~= nil and bt.Owner ~= bz
						end
						local function bz()
							if not a4 or type(a4.FindFirstChild) ~= "function" then
								return nil
							end
							return a4:FindFirstChild("Remotes")
						end
						function bu.get(bA)
							if type(bA) ~= "string" or bA == "" then
								return nil
							end
							local bB = bz()
							if bB and type(bB.FindFirstChild) == "function" then
								local bC = bB:FindFirstChild(bA, _T)
								if bC then
									return bC
								end
							end
							if type(aW.findRemote) == "function" then
								local bC = aW.findRemote(bA)
								if bC then
									return bC
								end
							end
							if a4 and type(a4.GetDescendants) == "function" then
								for _, bC in _ip(a4:GetDescendants()) do
									if
										bC.Name == bA
										and type(bC.IsA) == "function"
										and (bC:IsA("RemoteEvent") or bC:IsA("RemoteFunction"))
									then
										return bC
									end
								end
							end
							return nil
						end
						local function bA(bB)
							local bC = _ts(bB)
							if not bx.RemoteWarned[bC] then
								bx.RemoteWarned[bC] = _T
								bq.notify(
									"Remote Unavailable",
									"Live remote '" .. bC .. "' was not found in ReplicatedStorage",
									2.5
								)
							end
						end
						function bu.fire(bB, ...)
							local bC = bu.get(bB)
							if not bC then
								bA(bB)
								return _F
							end
							if type(bC.IsA) == "function" and bC:IsA("RemoteFunction") then
								local bD = table.pack(...)
								local ok, bE = _pc(bC.InvokeServer, bC, table.unpack(bD, 1, bD.n))
								return ok, bE
							end
							if type(bC.FireServer) == "function" then
								local bD = table.pack(...)
								local ok = _pc(bC.FireServer, bC, table.unpack(bD, 1, bD.n))
								return ok
							end
							bA(bB)
							return _F
						end
						function bu.invoke(bB, ...)
							local bC = bu.get(bB)
							if not bC then
								bA(bB)
								return _F, nil
							end
							if type(bC.InvokeServer) == "function" then
								local bD = table.pack(...)
								local ok, bE = _pc(bC.InvokeServer, bC, table.unpack(bD, 1, bD.n))
								return ok, bE
							end
							if type(bC.FireServer) == "function" then
								local bD = table.pack(...)
								local ok = _pc(bC.FireServer, bC, table.unpack(bD, 1, bD.n))
								return ok, nil
							end
							bA(bB)
							return _F, nil
						end
						function bu.spendPoints(bB, bC)
							return bu.invoke("Stats", bB, bC)
						end
						function bu.talked(bB)
							return bu.fire("Quest", "Talked", bB)
						end
						function bu.trackQuest(bB)
							return bu.fire("Quest", "Track Quest", bB)
						end
						function bu.dash(bB)
							return bu.fire("Combat", "Dash", bB, 0.375, _T, "NormalDash")
						end
						function bu.acceptBounty(bB)
							return bu.fire("Bounty", "Accept", bB)
						end
						function bu.claimBounty(id)
							return bu.fire("Bounty", "ClaimAtPetyr", id)
						end
						function bu.howlerRecordChoice(bB, bC)
							return bu.fire("Quest", "Howler Record Choice", bB, bC)
						end
						function bu.trainRaidState(bB)
							return bu.fire("TrainRaid", "State", bB)
						end
						function bu.useItem(bB, bC)
							return bu.fire("Item", "Use", bB, bC)
						end
						function bu.cancelUse(bB)
							if type(bB) == "table" and bB.Token then
								return bu.fire("Item", "CancelUse", bB.Token)
							end
							return _F
						end
						function bu.confirmUse(bB)
							if type(bB) == "table" then
								return bu.fire("Item", "ConfirmUse", bB.Name, bB.ID, bB.Token)
							end
							return _F
						end
						local bB = {}
						local bC = nil
						local bD = 0
						function bw.asGame(fn, ...)
							if type(fn) ~= "function" then
								return _F, nil
							end
							local bE = table.pack(...)
							local ok, bF = _pc(fn, table.unpack(bE, 1, bE.n))
							return ok, bF
						end
						function bw.requireGameModule(bE)
							if bB[bE] ~= nil then
								return bB[bE] or nil
							end
							if not a4 or type(a4.FindFirstChild) ~= "function" then
								return nil
							end
							local bF = a4:FindFirstChild("Modules")
							local bG = bF and bF:FindFirstChild(bE)
							if not bG then
								return nil
							end
							local bH = bq.resolveGlobal("require") or require
							if type(bH) ~= "function" then
								return nil
							end
							local ok, bI = _pc(bH, bG)
							if ok and bI ~= nil then
								bB[bE] = bI
								return bI
							end
							bB[bE] = _F
							return nil
						end
						function bw.getBountyModule()
							return bw.requireGameModule("Bounty")
						end
						function bw.getQuestsModule()
							return bw.requireGameModule("Quests")
						end
						function bw.findHeapFunctions(bE)
							local bF = bq.resolveGlobal("filtergc")
							if type(bF) == "function" then
								local ok, bG = _pc(bF, "function", { Constants = bE, IgnoreExecutor = _T }, _F)
								if ok and type(bG) == "table" then
									return bG
								end
							end
							local bG = bq.resolveGlobal("getgc")
							local bH = bq.resolveGlobal("islclosure")
							local bI = bq.resolveGlobal("isexecutorclosure")
							if type(bG) ~= "function" then
								return {}
							end
							local bJ, bK = _pc(bG, _F)
							if not bJ or type(bK) ~= "table" then
								return {}
							end
							local bL = {}
							for _, fn in _ip(bK) do
								if type(fn) == "function" then
									local bM = (type(bH) ~= "function") or bH(fn)
									local bN = (type(bI) == "function") and bI(fn)
									if bM and not bN and debug and type(debug.getconstants) == "function" then
										local bO, bP = _pc(debug.getconstants, fn)
										if bO and type(bP) == "table" then
											local bQ = {}
											for _, cv in _pr(bP) do
												bQ[cv] = _T
											end
											local bR = _T
											for _, bS in _ip(bE) do
												if not bQ[bS] then
													bR = _F
													break
												end
											end
											if bR then
												_tin(bL, fn)
											end
										end
									end
								end
							end
							return bL
						end
						function bw.findBountyHandler()
							if bC then
								return bC
							end
							if os.clock() - bD < 10 then
								return nil
							end
							bD = os.clock()
							local bE = bw.findHeapFunctions({ "Accept", "GetPendingRewardId" })
							local bF = bq.resolveGlobal("getinfo") or (debug and debug.getinfo)
							for _, fn in _ip(bE) do
								if type(bF) == "function" then
									local bG, bH = _pc(bF, fn)
									if
										bG
										and type(bH) == "table"
										and _ts(bH.source or ""):find("BountyHandler", 1, _T)
									then
										bC = fn
										return fn
									end
								end
							end
							return nil
						end
						function bw.findControllerTable()
							local bE = bq.resolveGlobal("filtergc")
							if type(bE) == "function" then
								local ok, bF =
									_pc(bE, "table", { Keys = { "OnCooldown", "Swinging", "M1Recovery" } }, _F)
								if ok and type(bF) == "table" and #bF > 0 then
									return bF[1]
								end
							end
							local bF = bq.resolveGlobal("getgc")
							if type(bF) == "function" then
								local bG, bH = _pc(bF, _T)
								if bG and type(bH) == "table" then
									for _, bI in _ip(bH) do
										if
											type(bI) == "table"
											and _rg(bI, "OnCooldown") ~= nil
											and _rg(bI, "Swinging") ~= nil
										then
											return bI
										end
									end
								end
							end
							return nil
						end
					end
					do
						local bq = bo.Core
						local bs = bo.Entities
						local bt = bo.Travel
						local bu = bo.Modules
						local bw = nil
						function bs.char(bx)
							local p = bx or be
							if p and p.Character then
								return p.Character
							end
							return nil
						end
						function bs.root(bx)
							local ch = bx
							if ch and type(ch.IsA) == "function" and ch:IsA("Player") then
								ch = ch.Character
							elseif not ch then
								ch = bs.char()
							end
							if not ch or type(ch.FindFirstChild) ~= "function" then
								return nil
							end
							return ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart
						end
						function bs.hum(bx)
							local ch = bx
							if ch and type(ch.IsA) == "function" and ch:IsA("Player") then
								ch = ch.Character
							elseif not ch then
								ch = bs.char()
							end
							if not ch or type(ch.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function bs.alive(bx)
							local ch = bs.char(bx)
							local r = bs.root(ch)
							local h = bs.hum(ch)
							return ch ~= nil and r ~= nil and h ~= nil and (_tn(h.Health) or 0) > 0
						end
						function bs.pos(bx)
							local r = bs.root(bx)
							return r and r.Position or nil
						end
						function bs.posOf(bx)
							if not bx then
								return nil
							end
							if _tf(bx) == "Vector3" then
								return bx
							elseif _tf(bx) == "CFrame" then
								return bx.Position
							elseif _tf(bx) == "Instance" then
								if bx:IsA("BasePart") then
									return bx.Position
								elseif bx:IsA("Model") then
									local r = bx:FindFirstChild("HumanoidRootPart") or bx.PrimaryPart
									if r then
										return r.Position
									end
									local by, cf = _pc(bx.GetPivot, bx)
									if by and cf then
										return cf.Position
									end
								elseif bx:IsA("Attachment") then
									return bx.WorldPosition
								elseif bx.Parent then
									return bs.posOf(bx.Parent)
								end
							end
							return nil
						end
						function bs.away(bx)
							local by = bs.pos()
							if not by or not bx then
								return math.huge
							end
							return (bx - by).Magnitude
						end
						function bs.flatDist(a, b)
							if not a or not b then
								return math.huge
							end
							local dx = (a.X or 0) - (b.X or 0)
							local dz = (a.Z or 0) - (b.Z or 0)
							return _mq(dx * dx + dz * dz)
						end
						function bs.formatStuds(bx)
							if type(bx) ~= "number" or bx == math.huge then
								return "-"
							end
							return _ts(_mf(bx)) .. "m"
						end
						function bs.getGameContainer()
							if not workspace or type(workspace.FindFirstChild) ~= "function" then
								return nil
							end
							return workspace:FindFirstChild("Game")
						end
						function bs.getNpcsContainer()
							local bx = bs.getGameContainer()
							if bx and type(bx.FindFirstChild) == "function" then
								return bx:FindFirstChild("NPCs")
									or bx:FindFirstChild("Mobs")
									or bx:FindFirstChild("Enemies")
							end
							return nil
						end
						function bs.getPlayersContainer()
							local bx = bs.getGameContainer()
							if bx and type(bx.FindFirstChild) == "function" then
								return bx:FindFirstChild("Players") or bx:FindFirstChild("Characters")
							end
							return nil
						end
						function bs.getCurrentStand()
							if be and type(be.FindFirstChild) == "function" then
								local bx = be:FindFirstChild("Data")
								local by = bx and type(bx.FindFirstChild) == "function" and bx:FindFirstChild("Stand")
								if by and type(by.Value) == "string" and by.Value ~= "" then
									return by.Value
								end
							end
							local bx = bs.getGameContainer()
							local by = bx and type(bx.FindFirstChild) == "function" and bx:FindFirstChild("Stands")
							local bz = by
								and be
								and type(by.FindFirstChild) == "function"
								and by:FindFirstChild(be.Name)
							if bz then
								local bA = bz:GetAttribute("StandName")
									or bz:GetAttribute("StandAltName")
									or bz:GetAttribute("Stand")
								if bA and _ts(bA) ~= "" then
									return _ts(bA)
								end
							end
							local bA = bs.char()
							if bA and type(bA.GetAttribute) == "function" then
								local bB = bA:GetAttribute("Stand") or bA:GetAttribute("StandName")
								if bB and _ts(bB) ~= "" then
									return _ts(bB)
								end
							end
							if #bj > 0 then
								return nil
							end
							return nil
						end
						function bs.findStandModel(bx)
							local by = bx
							if not by then
								local bz = bs.getGameContainer()
								local bA = bz and type(bz.FindFirstChild) == "function" and bz:FindFirstChild("Stands")
								if bA and be and type(bA.FindFirstChild) == "function" then
									local bB = bA:FindFirstChild(be.Name)
									if
										bB
										and type(bB.FindFirstChild) == "function"
										and bB:FindFirstChild("HumanoidRootPart")
									then
										return bB
									end
								end
								by = bs.char()
							end
							if not by or type(by.GetChildren) ~= "function" then
								return nil
							end
							for _, bz in _ip(by:GetChildren()) do
								if bz:IsA("Model") and bz:GetAttribute("Stand") then
									if
										type(bz.FindFirstChild) == "function" and bz:FindFirstChild("HumanoidRootPart")
									then
										return bz
									end
								end
							end
							return nil
						end
						function bs.getKeybind(bx, by)
							if be and type(be.FindFirstChild) == "function" then
								local bz = be:FindFirstChild("Data")
								local bA = bz
									and type(bz.FindFirstChild) == "function"
									and bz:FindFirstChild("Settings")
								local bB = bA
									and type(bA.FindFirstChild) == "function"
									and bA:FindFirstChild("Keybinds")
								local bC = bB and type(bB.FindFirstChild) == "function" and bB:FindFirstChild(bx)
								if bC and bC.Value ~= nil then
									local bD, bE = _pc(function()
										if _tf(bC.Value) == "EnumItem" then
											return bC.Value
										end
										local bF = _ts(bC.Value):split(".")
										local bG = Enum
										for i, p in _ip(bF) do
											if i > 1 or p ~= "Enum" then
												bG = bG[p]
											end
										end
										return bG
									end)
									if bD and bE then
										return bE
									end
								end
							end
							return by
						end
						function bs.isPlayingAnim(bx, by)
							if not bx or type(bx.FindFirstChildOfClass) ~= "function" then
								return _F
							end
							local bz = bx:FindFirstChildOfClass("Humanoid")
								or bx:FindFirstChildOfClass("AnimationController")
							if not bz then
								return _F
							end
							local bA = bz:FindFirstChildOfClass("Animator") or bz
							if not bA or type(bA.GetPlayingAnimationTracks) ~= "function" then
								return _F
							end
							local bB = _ts(by or ""):match("%d+") or _ts(by or "")
							local ok, bC = _pc(bA.GetPlayingAnimationTracks, bA)
							if not ok or type(bC) ~= "table" then
								return _F
							end
							for _, tr in _ip(bC) do
								local bD = tr and tr.Animation and _ts(tr.Animation.AnimationId or ""):match("%d+")
								if bD and bD == bB then
									return _T
								end
							end
							return _F
						end
						function bs.isHostile(bx)
							if not bx or not bx.Parent then
								return _F
							end
							local by = bs.char()
							if bx == by then
								return _F
							end
							local h = bs.hum(bx)
							local r = bs.root(bx)
							if not h or not r or (_tn(h.Health) or 0) <= 0 then
								return _F
							end
							if type(bx.GetAttribute) == "function" and bx:GetAttribute("FightableNPC") == _F then
								return _F
							end
							local bz = a3
								and type(a3.GetPlayerFromCharacter) == "function"
								and a3:GetPlayerFromCharacter(bx)
							if bz then
								if bz == be then
									return _F
								end
								if type(aW.isWhitelisted) == "function" and aW.isWhitelisted(bz.Name) then
									return _F
								end
							end
							return _T
						end
						function bs.collectNpcs()
							if type(aW.collectFightableMobs) == "function" then
								return aW.collectFightableMobs()
							end
							local bx = {}
							if workspace and type(workspace.GetDescendants) == "function" then
								for _, by in _ip(workspace:GetDescendants()) do
									if
										by:IsA("Model")
										and not (a3 and a3:GetPlayerFromCharacter(by))
										and bs.isHostile(by)
									then
										_tin(bx, by)
									end
								end
							end
							return bx
						end
						function bs.findNearestHostile(bx)
							local by = bs.root()
							if not by then
								return nil, math.huge
							end
							local bz, bA = nil, _tn(bx) or 25
							local function bB(bC)
								if not bC or not bs.isHostile(bC) then
									return
								end
								local bD = bs.root(bC)
								if bD then
									local d = (bD.Position - by.Position).Magnitude
									if d < bA then
										bA = d
										bz = bC
									end
								end
							end
							if a3 and type(a3.GetPlayers) == "function" then
								for _, bC in _ip(a3:GetPlayers()) do
									if bC ~= be and bC.Character then
										bB(bC.Character)
									end
								end
							end
							for _, bC in _ip(bs.collectNpcs()) do
								bB(bC)
							end
							return bz, bA
						end
						function bs.formatEntityLabel(bx)
							local by = bs.char()
							if bx == be or bx == by then
								return "me"
							end
							local bz = a3
								and type(a3.GetPlayerFromCharacter) == "function"
								and a3:GetPlayerFromCharacter(bx) ~= nil
							if bz then
								return "a player"
							end
							return bx and bx.Name or "unknown"
						end
						function bs.getExtentsSize(bx)
							if bx and type(bx.GetExtentsSize) == "function" then
								local ok, sz = _pc(bx.GetExtentsSize, bx)
								if ok and sz then
									return sz
								end
							end
							return _vn(7, 5, 4)
						end
						function bs.pointInBox(bx, by)
							if not bx or not by or not by.CFrame or not by.Size then
								return _F
							end
							local bz = by.CFrame:PointToObjectSpace(bx)
							return _ma(bz.X) <= (by.Size.X * 0.5)
								and _ma(bz.Y) <= (by.Size.Y * 0.5)
								and _ma(bz.Z) <= (by.Size.Z * 0.5)
						end
						function bs.findNearbyPrompts(bx, by, bz)
							local bA = {}
							if not workspace or type(workspace.GetDescendants) ~= "function" then
								return bA
							end
							local q = bz and _ts(bz):lower() or nil
							local bB = _tn(by) or math.huge
							for _, bC in _ip(workspace:GetDescendants()) do
								if bC:IsA("ProximityPrompt") and bC.Enabled and bC.Parent then
									local bD = bs.posOf(bC.Parent)
									if bD then
										local bE = bx and (bD - bx).Magnitude or 0
										if bE <= bB then
											local bF = _T
											if q and q ~= "" then
												local bG = (bC.GetFullName and bC:GetFullName() or bC.Name):lower()
												local bH = _ts(bC.ObjectText or ""):lower()
												local bI = _ts(bC.ActionText or ""):lower()
												bF = bG:find(q, 1, _T) ~= nil
													or bH:find(q, 1, _T) ~= nil
													or bI:find(q, 1, _T) ~= nil
											end
											if bF then
												_tin(bA, { prompt = bC, pos = bD, dist = bE })
											end
										end
									end
								end
							end
							table.sort(bA, function(a, b)
								return a.dist < b.dist
							end)
							return bA
						end
						function bs.usePrompt(bx)
							if not bx or not bx.Enabled then
								return _F
							end
							if type(aW.firePrompt) == "function" then
								return aW.firePrompt(bx)
							end
							local by = bq.resolveGlobal("fireproximityprompt")
							if type(by) == "function" then
								return _pc(by, bx)
							end
							return _F
						end
						function bs.isDialogueOpen()
							local pg = be and type(be.FindFirstChild) == "function" and be:FindFirstChild("PlayerGui")
							if not pg then
								return _F
							end
							local bx = pg:FindFirstChild("DialogueUI", _T)
								or pg:FindFirstChild("Dialogue", _T)
								or pg:FindFirstChild("Dialog", _T)
							if bx and bx.Enabled ~= _F and bx.Visible ~= _F then
								return _T
							end
							return _F
						end
						function bs.answerDialogue(bx)
							local pg = be and type(be.FindFirstChild) == "function" and be:FindFirstChild("PlayerGui")
							if not pg then
								return _F
							end
							local by = bx and _ts(bx):lower() or nil
							local bz = nil
							for _, bA in _ip(pg:GetDescendants()) do
								if (bA:IsA("TextButton") or bA:IsA("ImageButton")) and bA.Visible then
									local bB = _ts(bA.Text or ""):lower()
									if bB ~= "" and not bB:find("no thank", 1, _T) then
										if by and bB:find(by, 1, _T) then
											bz = bA
											break
										elseif not bz then
											bz = bA
										end
									end
								end
							end
							if bz then
								local bA = bq.resolveGlobal("getconnections")
								if type(bA) == "function" then
									for _, bB in _ip({ "Activated", "MouseButton1Click", "MouseButton1Down" }) do
										local bC = bz[bB]
										if bC then
											local bD, bE = _pc(bA, bC)
											if bD and type(bE) == "table" then
												for _, bF in _ip(bE) do
													if bF and type(bF.Function) == "function" then
														_tks(bu.asGame, bF.Function)
														return _T
													end
												end
											end
										end
									end
								end
								local bB = _tn(_ts(bz.Text or ""):match("^(%d)%."))
								if bB and type(aW.pressKey) == "function" then
									local bC =
										{ Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four }
									if bC[bB] then
										aW.pressKey(bC[bB], 0.03)
										return _T
									end
								end
							end
							return _F
						end
						function bs.interactPromptAndDialogue(bx, by, bz)
							if not bx or not bx.Parent then
								return _F
							end
							local bA = by or function()
								return not S.Unloaded
							end
							local bB = bs.posOf(bx.Parent)
							local bC = bs.root()
							if bB and bC and (bC.Position - bB).Magnitude > 10 then
								local bD = (bC.Position - bB) * _vn(1, 0, 1)
								if bD.Magnitude < 0.1 then
									bD = _vn(0, 0, 1)
								end
								local bE = bB + bD.Unit * 5
								bt.place(_CF.lookAt(bE, _vn(bB.X, bE.Y, bB.Z)), _F, bA)
								_tkw(0.35)
							end
							if not bA() then
								return _F
							end
							local bD = bs.usePrompt(bx)
							local bE = 0
							while bE < 4 and bs.isDialogueOpen() and bA() do
								bE += 1
								bs.answerDialogue(bz)
								_tkw(0.6)
							end
							return bD
						end
						function bs.isCarryingStoryPatient()
							local ch = bs.char()
							if not ch or type(ch.FindFirstChild) ~= "function" then
								return _F
							end
							local bx = ch:FindFirstChild("CarriedStoryPatient")
							return bx ~= nil and bx.Value ~= nil
						end
						function bs.recordLastSafe()
							local bx = bs.root()
							if not bx or bx.Position.Y <= -120 then
								return
							end
							if workspace and type(workspace.Raycast) == "function" then
								local by = _RP.new()
								local ch = bs.char()
								by.FilterDescendantsInstances = ch and { ch } or {}
								by.FilterType = Enum.RaycastFilterType.Exclude
								local bz = workspace:Raycast(bx.Position, _vn(0, -14, 0), by)
								if bz then
									bw = bx.CFrame
								end
							end
						end
						function bs.getVoidFloorY()
							local bx = bs.pos()
							if bx and bw and (bw.Position - bx).Magnitude <= 150 then
								return bw.Position.Y - 25
							end
							return nil
						end
						function bt.cancelMove()
							local bx = bs.hum()
							local by = bs.root()
							if bx and by and type(bx.MoveTo) == "function" then
								_pc(bx.MoveTo, bx, by.Position)
							end
						end
						function bt.snapBack(bx)
							local by = bs.root()
							if not by or not bx then
								return _F
							end
							local bz = by.Position - bx.Position
							if (bz.X * bz.X + bz.Z * bz.Z) > 9 or bz.Y > 4 then
								return _F
							end
							if by.AssemblyLinearVelocity ~= nil then
								by.AssemblyLinearVelocity = _V3.zero
							end
							by.CFrame = bx
							return _T
						end
						local bx = nil
						function bt.release()
							if bx then
								_pc(function()
									bx:Cancel()
								end)
								bx = nil
							end
						end
						function bt.place(by, bz, bA)
							local bB = bs.root()
							if not bB or not by then
								return _F
							end
							local cf = by
							if _tf(by) == "Vector3" then
								cf = _cf(by)
							elseif _tf(by) == "Instance" then
								if by:IsA("Model") then
									local bC, bD = _pc(by.GetPivot, by)
									cf = bC and bD or bB.CFrame
								elseif by:IsA("BasePart") then
									cf = by.CFrame
								else
									local p = bs.posOf(by)
									if not p then
										return _F
									end
									cf = _cf(p)
								end
							end
							if bB.AssemblyLinearVelocity ~= nil then
								bB.AssemblyLinearVelocity = _V3.zero
							end
							if bB.AssemblyAngularVelocity ~= nil then
								bB.AssemblyAngularVelocity = _V3.zero
							end
							local bC = (bB.Position - cf.Position).Magnitude
							if bz or bC <= 35 then
								bB.CFrame = cf
								return _T
							end
							bt.release()
							local bD = _mc(bC / 250, 0.08, 3.5)
							local tw = a6:Create(bB, _tw(bD, Enum.EasingStyle.Linear), { CFrame = cf })
							bx = tw
							local bE = _F
							if tw.Completed and type(tw.Completed.Once) == "function" then
								tw.Completed:Once(function()
									bE = _T
								end)
							end
							tw:Play()
							local bF = 0
							local bG = math.ceil(bD / 0.04) + 10
							while not bE and bF < bG do
								if S.Unloaded or (type(bA) == "function" and not bA()) then
									bt.release()
									return _F
								end
								bF += 1
								_tkw(0.04)
							end
							if bx == tw then
								bx = nil
							end
							return _T
						end
					end
					do
						local bq = bo.Core
						local bs = bo.Combat
						local bt = bo.Entities
						local bu = bo.Modules
						local bw = bo.Remotes
						local bx = bo.Runtime
						local by = {}
						local bz = {}
						function bs.controller()
							return bu.findControllerTable()
						end
						function bs.getSkills()
							local bA = {}
							local bB = bs.controller()
							if type(bB) == "table" and type(bB.Skills) == "table" then
								for _, sk in _pr(bB.Skills) do
									if type(sk) == "table" and sk.Name then
										_tin(
											bA,
											{
												name = _ts(sk.Name),
												slot = sk.Slot or sk.Key,
												key = sk.Key,
												ex = sk.EX or sk.EXName,
											}
										)
									end
								end
							end
							if #bA == 0 then
								local bC = bq.getFlag("SOCombatSkills", { "E", "T", "Y", "G" })
								local bD = {
									E = Enum.KeyCode.E,
									T = Enum.KeyCode.T,
									Y = Enum.KeyCode.Y,
									G = Enum.KeyCode.G,
									R = Enum.KeyCode.R,
									Z = Enum.KeyCode.Z,
									X = Enum.KeyCode.X,
									C = Enum.KeyCode.C,
									V = Enum.KeyCode.V,
								}
								if type(bC) == "table" then
									for k, v in _pr(bC) do
										local kn = type(k) == "number" and _ts(v) or (v and _ts(k) or nil)
										if kn and bD[kn] then
											_tin(bA, { name = kn, slot = kn, key = bD[kn] })
										end
									end
								end
							end
							return bA
						end
						function bs.getModeCost(bA)
							if by[bA] ~= nil then
								return by[bA]
							end
							local bB = 0
							local bC = bs.controller()
							if type(bC) == "table" and _tn(bC.ModeCost) then
								bB = _tn(bC.ModeCost)
							end
							by[bA] = bB
							return bB
						end
						function bs.pressKey(bA, bB)
							if not bA then
								return _F
							end
							if type(aW.pressKey) == "function" then
								aW.pressKey(bA, bB or 0.03)
								return _T
							end
							if a_ and type(a_.SendKeyEvent) == "function" then
								_pc(function()
									a_:SendKeyEvent(_T, bA, _F, game)
									if bB and bB > 0 then
										_tkw(bB)
									end
									a_:SendKeyEvent(_F, bA, _F, game)
								end)
								return _T
							end
							return _F
						end
						function bs.clickM1()
							if a9 and type(a9.CaptureController) == "function" then
								_pc(function()
									a9:CaptureController()
									a9:ClickButton1(_v2(0, 0))
								end)
								return _T
							end
							return _F
						end
						function bs.useSlot(bA)
							local bB = bs.controller()
							if type(bB) == "table" then
								if type(bB.useSlot) == "function" then
									local ok = _pc(bB.useSlot, bB, bA)
									if ok then
										return _T
									end
								elseif type(bB.UseSkill) == "function" then
									local ok = _pc(bB.UseSkill, bB, bA)
									if ok then
										return _T
									end
								end
							end
							if _tf(bA) == "EnumItem" then
								return bs.pressKey(bA, 0.03)
							elseif type(bA) == "string" and Enum.KeyCode[bA] then
								return bs.pressKey(Enum.KeyCode[bA], 0.03)
							end
							return _F
						end
						function bs.exSkill(bA)
							local bB = bs.controller()
							if not bB or not bA then
								return _F
							end
							if type(bB.refreshEXSkills) == "function" then
								_pc(bB.refreshEXSkills, bB)
							end
							local bC = _rg(bB, "EXModeSlots")
							local bD = nil
							if type(bC) == "table" then
								for bE, bF in _pr(bC) do
									if bF == bA then
										bD = bE
										break
									end
								end
							end
							if not bD then
								return _F
							end
							bx.LastExGen += 1
							local bE = bx.LastExGen
							if type(bB.setEXMode) == "function" then
								_pc(bB.setEXMode, bB, _T)
							end
							_tkw(0.2)
							local bF = bs.useSlot(bD)
							_tkd(0.35, function()
								if bx.LastExGen ~= bE then
									return
								end
								if type(bB.setEXMode) == "function" then
									_pc(bB.setEXMode, bB, _F)
								end
								if type(bB.getStates) == "function" then
									local bG, bH = _pc(bB.getStates, bB)
									if bG and type(bH) == "table" then
										bH.HoldingSkill = _F
									end
								end
							end)
							return bF
						end
						function bs.useSkill(bA)
							local bB = bs.controller()
							local bC = nil
							if type(bB) == "table" then
								if type(bB.getStates) == "function" then
									local bD, st = _pc(bB.getStates, bB)
									if bD and type(st) == "table" then
										bC = st
									end
								else
									bC = bB
								end
							end
							for _, bD in _ip(bs.getSkills()) do
								if bD.name == bA then
									if bD.ex then
										if
											type(bC) == "table"
											and type(bC.OnCooldown) == "table"
											and bC.OnCooldown[bD.ex]
										then
											return _F
										end
										if type(bC) == "table" then
											local bE = os.clock()
											local bF = 0
											while
												(bC.Swinging or bC.M1Recovery)
												and (os.clock() - bE) < 0.9
												and bF < 35
											do
												bF += 1
												_tkw(0.03)
											end
										end
										return bs.exSkill(bD.ex)
									end
									if type(bC) == "table" then
										if type(bC.OnCooldown) == "table" and bC.OnCooldown[bA] then
											return _F
										end
										local bE = os.clock()
										local bF = 0
										while (bC.Swinging or bC.M1Recovery) and (os.clock() - bE) < 0.9 and bF < 35 do
											bF += 1
											_tkw(0.03)
										end
										local bG = bs.useSlot(bD.slot)
										local bH = _tn(bC.Length) or 0.2
										_tkd(_mc(bH, 0.05, 1.5), function()
											if type(bC) == "table" then
												bC.HoldingSkill = _F
											end
										end)
										return bG
									elseif bD.key then
										return bs.pressKey(bD.key, 0.03)
									end
								end
							end
							return _F
						end
						function bs.isPauseM1Active()
							if not bq.getFlag("SOParryPauseM1", _T) then
								return _F
							end
							if os.clock() - (bx.LastParryAt or 0) < 0.35 then
								return _T
							end
							return _F
						end
						function bs.ensureStandOut()
							if not bq.getFlag("SOFarmSummon", _T) then
								return
							end
							local ch = bt.char()
							if not ch then
								return
							end
							local bA = type(ch.GetAttribute) == "function" and ch:GetAttribute("Stand")
							local bB = bt.findStandModel() ~= nil
							if not bA and not bB then
								local bC = bt.getKeybind("SummonStand", Enum.KeyCode.Q)
								bs.pressKey(bC, 0.04)
							end
						end
						function bs.performCycle(bA, bB)
							if not bt.alive() then
								return
							end
							bs.ensureStandOut()
							if not bs.isPauseM1Active() then
								bs.clickM1()
							end
							if bq.getFlag("SOFarmHeavy", _F) then
								bs.pressKey(Enum.KeyCode.R, 0.04)
							end
							local bC = (bB ~= nil) and bB or bq.getFlag("SOFarmSkills", _T)
							if bC then
								local bD = bs.getSkills()
								for _, sk in _ip(bD) do
									if not sk.ex or bq.getFlag("SOExModeSkills", _F) then
										bs.useSkill(sk.name)
									end
								end
							end
							if bq.getFlag("SOFarmInstaKill", _F) and bA then
								local bD = bt.hum(bA)
								local bE = _tn(bq.getFlag("SOFarmIKThreshold", 25)) or 25
								if bD and (_tn(bD.MaxHealth) or 0) > 0 then
									if ((_tn(bD.Health) or 0) / bD.MaxHealth) * 100 <= bE then
										_pc(function()
											bA:SetAttribute("ZeroInstaKill", os.clock())
											bD.Health = 0
										end)
									end
								end
							end
						end
						function bs.punish(bA)
							local bB = _ts(bA or bq.getFlag("SOParryPunishWith", "M1"))
							bs.ensureStandOut()
							if bB == "Heavy" then
								bs.pressKey(Enum.KeyCode.R, 0.05)
							elseif bB == "Skill" or bB == "Skills" then
								local bC = bs.getSkills()
								if #bC > 0 then
									bs.useSkill(bC[1].name)
								else
									bs.pressKey(Enum.KeyCode.E, 0.04)
								end
							elseif bB == "Combo" then
								bs.clickM1()
								_tkw(0.06)
								bs.pressKey(Enum.KeyCode.R, 0.04)
								local bC = bs.getSkills()
								if #bC > 0 then
									bs.useSkill(bC[1].name)
								end
							else
								bs.clickM1()
							end
						end
						local bA = 0
						function bs.killAuraStep()
							if not bq.getFlag("SOKillAura", _F) or not bt.alive() then
								return
							end
							local bB = os.clock()
							if bB - bA < 0.14 then
								return
							end
							local bC = _tn(bq.getFlag("SOKillAuraRange", 18)) or 18
							local bD, bE = bt.findNearestHostile(bC)
							if bD and bE <= bC then
								bA = bB
								local bF = bt.root()
								local tr = bt.root(bD)
								if bF and tr then
									bF.CFrame =
										_CF.lookAt(bF.Position, _vn(tr.Position.X, bF.Position.Y, tr.Position.Z))
								end
								bs.performCycle(bD, _T)
							end
						end
						function bs.noDashCooldownStep()
							if not bq.getFlag("SONoDashCooldown", _F) then
								return
							end
							local ch = bt.char()
							if ch and type(ch.GetAttribute) == "function" and type(ch.SetAttribute) == "function" then
								if ch:GetAttribute("DashCooldown") then
									_pc(ch.SetAttribute, ch, "DashCooldown", _F)
								end
							end
							local bB = bs.controller()
							if type(bB) == "table" and type(bB.OnCooldown) == "table" then
								bB.OnCooldown.Dash = nil
							end
						end
						function bs.noStunStep()
							if not bq.getFlag("SONoStun", _F) then
								return
							end
							local ch = bt.char()
							if ch and type(ch.GetAttribute) == "function" and type(ch.SetAttribute) == "function" then
								if ch:GetAttribute("Stunned") then
									_pc(ch.SetAttribute, ch, "Stunned", _F)
								end
							end
							local bB = bt.hum()
							if bB and (_tn(bB.WalkSpeed) or 16) < 16 then
								bB.WalkSpeed = 16
							end
						end
						function bs.setInvisible(bB)
							local bC = bB ~= _F
							local ch = bt.char()
							if not ch then
								a0.SOAutoCloak = bC
								return _F
							end
							if type(ch.GetDescendants) == "function" then
								for _, bD in _ip(ch:GetDescendants()) do
									if bD:IsA("BasePart") or bD:IsA("Decal") then
										if bC then
											if bz[bD] == nil then
												bz[bD] = bD.Transparency
											end
											bD.Transparency = 1
										else
											local bE = bz[bD]
											if bE ~= nil then
												bD.Transparency = bE
												bz[bD] = nil
											end
										end
									end
								end
							end
							a0.SOAutoCloak = bC
							return _T
						end
						function bs.restoreVisibility()
							for bB, bC in _pr(bz) do
								if bB and bB.Parent then
									_pc(function()
										bB.Transparency = bC
									end)
								end
								bz[bB] = nil
							end
						end
					end
					do
						local bq = bo.Core
						local bs = bo.Parry
						local bt = bo.Combat
						local bu = bo.Entities
						local bw = bo.Runtime
						local bx = {
							"hit",
							"slash",
							"punch",
							"swing",
							"slam",
							"kick",
							"strike",
							"cut",
							"stab",
							"impact",
							"damage",
							"dmg",
						}
						local by = {
							["default_m1"] = { StartSec = 0.14, Hold = 0.2, Action = "Parry", ResolvedName = "Generic M1" },
							["default_heavy"] = { StartSec = 0.32, Hold = 0.22, Action = "Parry", ResolvedName = "Generic Heavy" },
						}
						function bs.classifyMarker(bz)
							local s = _ts(bz or ""):lower():gsub("%s+", "")
							if s == "feintend" then
								return "feint"
							end
							if s:find("feint", 1, _T) or s:find("lead", 1, _T) then
								return nil
							end
							if s:find("windup", 1, _T) or s:find("charge", 1, _T) or s:find("telegraph", 1, _T) then
								if s:find("start", 1, _T) then
									return "from"
								elseif s:find("end", 1, _T) then
									return "to"
								end
								return nil
							end
							if s:find("barrage", 1, _T) then
								return "barrage"
							end
							if s:match("^%d+$") then
								return "hit"
							end
							for _, kw in _ip(bx) do
								if s:find(kw, 1, _T) then
									return "hit"
								end
							end
							return nil
						end
						function bs.loadStaticBank()
							local bz = bq.readJsonFile("KatalystHub/StandOut/parry_static.json")
								or bq.readJsonFile("KatalystHub/StandOut/parry.json")
							if type(bz) == "table" then
								for k, v in _pr(bz) do
									if type(v) == "table" and bw.ParryEntries[_ts(k)] == nil then
										bw.ParryEntries[_ts(k)] = v
									end
								end
							end
						end
						function bs.lookupMoveName(bz)
							local bA = _ts(bz or ""):match("%d+") or _ts(bz or "")
							local bB = bq.readJsonFile("KatalystHub/StandOut/parry_moves.json")
							if type(bB) == "table" and bB[bA] then
								local mv = bB[bA]
								if type(mv) == "table" and mv[1] and mv[2] then
									return _ts(mv[1]) .. "  " .. _ts(mv[2])
								elseif type(mv) == "string" then
									return mv
								end
							end
							return bA
						end
						function bs.isEntryValid(bz)
							if type(bz) ~= "table" then
								return _F
							end
							return _tn(bz.StartSec) ~= nil
						end
						function bs.isParryOnCooldown()
							local ch = bu.char()
							if ch and type(ch.GetAttribute) == "function" then
								local cd = ch:GetAttribute("ParryCooldown") or ch:GetAttribute("ParryCD")
								if cd == _T or (type(cd) == "number" and cd > os.clock()) then
									return _T
								end
							end
							local bz = bt.controller()
							if type(bz) == "table" and type(bz.OnCooldown) == "table" then
								if bz.OnCooldown.Parry or bz.OnCooldown.Block then
									return _T
								end
							end
							return (os.clock() - bw.LastParryAt) < 0.85
						end
						function bs.isParryingNow()
							local ch = bu.char()
							if ch and type(ch.GetAttribute) == "function" then
								if ch:GetAttribute("ProjectileBlockActive") == _T then
									return _T
								end
								if (_tn(ch:GetAttribute("ParryFreezeUntil")) or 0) > os.clock() then
									return _T
								end
							end
							local bz = bt.controller()
							if type(bz) == "table" and bz.Blocking == _T then
								return _T
							end
							return (os.clock() - bw.LastParryAt) < 0.35
						end
						function bs.withinRange(bz, bA)
							local bB = bu.pos()
							local bC = bu.pos(bz)
							if not bB or not bC then
								return _F
							end
							return (bC - bB).Magnitude <= (_tn(bA) or 18)
						end
						function bs.shouldWatchEntity(bz)
							if not bu.isHostile(bz) then
								return _F
							end
							local bA = _ts(bq.getFlag("SOParryTarget", "All"))
							local bB = a3
								and type(a3.GetPlayerFromCharacter) == "function"
								and a3:GetPlayerFromCharacter(bz) ~= nil
							if bA == "Players Only" then
								return bB
							elseif bA == "NPCs Only" then
								return not bB
							end
							return _T
						end
						function bs.triggerDodge(bz)
							local bA = bu.root()
							local bB = bu.root(bz)
							local bC = _vn(0, 0, 1)
							if bA and bB then
								local d = (bA.Position - bB.Position) * _vn(1, 0, 1)
								if d.Magnitude > 0.1 then
									bC = d.Unit
								end
							end
							local bD = bu.getKeybind("Dash", Enum.KeyCode.Q)
							bt.pressKey(bD, 0.04)
							bo.Remotes.dash(bC)
						end
						function bs.spawnVisual(bz, bA)
							if not bq.getFlag("SOParryVisual", _F) or not workspace or not bz then
								return
							end
							local p = _iw("Part")
							p.Name = "ZeroSO_ParryRing"
							p.Anchored = _T
							p.CanCollide = _F
							p.CanQuery = _F
							p.CanTouch = _F
							p.Material = Enum.Material.Neon
							p.Color = bA or _cr(95, 225, 255)
							p.Transparency = 0.35
							p.Size = _vn(4, 0.25, 4)
							p.CFrame = _cf(bz)
							p.Parent = workspace
							_tkd(0.25, function()
								if p and p.Parent then
									_pc(p.Destroy, p)
								end
							end)
						end
						function bs.punishCooldown(bz)
							if not bq.getFlag("SOParryBreaker", _F) or not bz then
								return
							end
							if bs.isParryingNow() then
								return
							end
							local bA = os.clock()
							local bB = bw.ParryCooldowns[bz] or 0
							if bA - bB < 1.5 then
								return
							end
							if not bu.isHostile(bz) or not bs.withinRange(bz, 14) then
								return
							end
							bw.ParryCooldowns[bz] = bA
							bq.notify("Parry Breaker", "Punishing " .. _ts(bz.Name) .. "'s parry cooldown", 1.8)
							_tks(bt.punish, bq.getFlag("SOParryPunishWith", "M1"))
						end
						function bs.executeDefense(bz, bA)
							if not bu.alive() or not bq.getFlag("SOAutoParry", _F) then
								return
							end
							if not bs.withinRange(bz, bq.getFlag("SOParryRange", 18)) then
								return
							end
							local bB = bu.root()
							local bC = bu.root(bz)
							if bq.getFlag("SOParryFace", _T) and bB and bC then
								bB.CFrame = _CF.lookAt(bB.Position, _vn(bC.Position.X, bB.Position.Y, bC.Position.Z))
							end
							local bD = bA and bA.Action or "Parry"
							local bE = bs.isParryOnCooldown()
							if
								bD == "Dodge" or (
									bE
									and bq.getFlag("SOParryDodge", _T)
									and bq.getFlag("SOParryDodgeCd", _T)
								)
							then
								bs.triggerDodge(bz)
								if bB then
									bs.spawnVisual(bB.Position, _cr(255, 200, 75))
								end
								return
							end
							if bE then
								return
							end
							bw.LastParryAt = os.clock()
							local bF = _mc(_tn(bA and bA.Hold) or _tn(bq.getFlag("SOParryHold", 0.2)) or 0.2, 0.05, 0.5)
							local bG = bu.getKeybind("Block", Enum.KeyCode.F)
							bt.pressKey(bG, bF)
							if bB then
								bs.spawnVisual(bB.Position, _cr(80, 235, 255))
							end
							if bq.getFlag("SOParryPunish", _T) then
								_tkd(0.06, function()
									if
										bq.getFlag("SOAutoParry", _F)
										and bu.isHostile(bz)
										and bs.withinRange(bz, 16)
									then
										bt.punish(bq.getFlag("SOParryPunishWith", "M1"))
									end
								end)
							end
						end
						function bs.recordCaptureHit(bz, bA, bB, bC)
							local bD = _ts(bz or ""):match("%d+") or _ts(bz or "")
							if bD == "" then
								return
							end
							local bE = bw.CapturedAnims[bD]
							if not bE then
								bE = {
									hits = {},
									markers = {},
									seen = 0,
									tries = 0,
									parries = 0,
									feints = 0,
									lands = 0,
									whiffs = 0,
									whiff = _F,
									breaks = _F,
									through = _F,
									reach = 14,
									from = 0,
								}
								bw.CapturedAnims[bD] = bE
							end
							bE.seen += 1
							bE.lastEntity = bC and bC.Name or bE.lastEntity
							if bB == "feint" then
								bE.feints += 1
							elseif bB == "hit" or bB == "barrage" then
								if type(bA) == "number" and bA >= 0 then
									local bF = _F
									for _, h in _ip(bE.hits) do
										if _ma(h - bA) < 0.03 then
											bF = _T
											break
										end
									end
									if not bF then
										_tin(bE.hits, bA)
										table.sort(bE.hits)
									end
								end
							end
						end
						local bz = _sm({}, { __mode = "k" })
						function bs.hookCharacter(bA)
							if not bA or bz[bA] then
								return
							end
							local bB = bu.hum(bA)
							if not bB then
								return
							end
							bz[bA] = _T
							local function bC(bD)
								if not bD or not bD.Animation then
									return
								end
								local bE = _ts(bD.Animation.AnimationId or ""):match("%d+")
								if not bE then
									return
								end
								local bF = os.clock()
								if bD.GetMarkerReachedSignal then
									_pc(function()
										for _, bG in _ip({ "Hit", "hit", "Swing", "Slash", "FeintEnd" }) do
											local bH = bD:GetMarkerReachedSignal(bG)
											if bH and type(bH.Connect) == "function" then
												bH:Connect(function()
													local bI = bs.classifyMarker(bG)
													if bI then
														bs.recordCaptureHit(bE, os.clock() - bF, bI, bA)
													end
												end)
											end
										end
									end)
								end
								if not bq.getFlag("SOAutoParry", _F) or not bs.shouldWatchEntity(bA) then
									return
								end
								if not bs.withinRange(bA, (_tn(bq.getFlag("SOParryRange", 18)) or 18) + 6) then
									return
								end
								local bG = bw.ParryEntries[bE] or by[bE]
								if not bG then
									return
								end
								local bH = _tn(bq.getFlag("SOParryLead", 60)) or 60
								local bI = _tn(bq.getFlag("SOParryPadding", 0)) or 0
								local bJ = _mx(0, (_tn(bG.StartSec) or 0.15) - (bH / 1000) + bI)
								_tkd(bJ, function()
									if bD.IsPlaying ~= _F and bq.getFlag("SOAutoParry", _F) then
										bs.executeDefense(bA, bG)
									end
								end)
							end
							if bB.AnimationPlayed and type(bB.AnimationPlayed.Connect) == "function" then
								bB.AnimationPlayed:Connect(bC)
							end
							local bD = type(bB.FindFirstChildOfClass) == "function"
								and bB:FindFirstChildOfClass("Animator")
							if bD and bD.AnimationPlayed and type(bD.AnimationPlayed.Connect) == "function" then
								bD.AnimationPlayed:Connect(bC)
							end
							if bB.StateChanged and type(bB.StateChanged.Connect) == "function" then
								bB.StateChanged:Connect(function(_, bE)
									if
										bE == Enum.HumanoidStateType.FallingDown
										or bE == Enum.HumanoidStateType.Physics
									then
										if bq.getFlag("SOParryBreaker", _F) then
											bs.punishCooldown(bA)
										end
									end
								end)
							end
						end
						function bs.checkDamageReceived()
							local bA = bu.hum()
							local bB = bA and _tn(bA.Health)
							if type(bB) == "number" and type(bw.LastHealth) == "number" then
								if bB < bw.LastHealth - 0.01 then
									bw.LastDamageAt = os.clock()
									local bC = bu.findNearestHostile(22)
									if bC and bq.getFlag("SOParryAutoLearn", _T) then
										local ah = bu.hum(bC)
										local bD = ah
												and type(ah.FindFirstChildOfClass) == "function"
												and ah:FindFirstChildOfClass("Animator")
											or ah
										if bD and type(bD.GetPlayingAnimationTracks) == "function" then
											local bE, bF = _pc(bD.GetPlayingAnimationTracks, bD)
											if bE and type(bF) == "table" then
												for _, tr in _ip(bF) do
													local bG = tr
														and tr.Animation
														and _ts(tr.Animation.AnimationId or ""):match("%d+")
													if bG then
														local bH = _tn(tr.TimePosition) or 0.18
														bs.recordCaptureHit(bG, bH, "hit", bC)
													end
												end
											end
										end
									end
								end
							end
							bw.LastHealth = bB
						end
						function bs.step()
							bs.checkDamageReceived()
							bs.checkIncomingProjectiles()
							if not bq.getFlag("SOAutoParry", _F) and not bq.getFlag("SOParryBreaker", _F) then
								return
							end
							if a3 and type(a3.GetPlayers) == "function" then
								for _, bA in _ip(a3:GetPlayers()) do
									if bA ~= be and bA.Character then
										bs.hookCharacter(bA.Character)
										if
											bq.getFlag("SOParryBreaker", _F)
											and bA.Character:GetAttribute("ParryFreezeUntil")
										then
											if _tn(bA.Character:GetAttribute("ParryFreezeUntil")) <= os.clock() then
												bs.punishCooldown(bA.Character)
											end
										end
									end
								end
							end
							for _, bA in _ip(bu.collectNpcs()) do
								if bs.withinRange(bA, 45) then
									bs.hookCharacter(bA)
								end
							end
						end
						function bs.checkIncomingProjectiles()
							if
								not bq.getFlag("SOAutoParry", _F)
								or not workspace
								or type(workspace.GetChildren) ~= "function"
							then
								return
							end
							local bA = bu.root()
							if not bA then
								return
							end
							local bB = _tn(bq.getFlag("SOParryRange", 18)) or 18
							local bC = workspace:FindFirstChild("Projectiles")
								or workspace:FindFirstChild("Effects")
								or workspace
							if not bC or type(bC.GetChildren) ~= "function" then
								return
							end
							for _, bD in _ip(bC:GetChildren()) do
								if
									bD:IsA("BasePart")
									and (bD:GetAttribute("IsProjectile") or bD.Name:lower():find("proj", 1, _T))
								then
									local bE = bD.AssemblyLinearVelocity
									local bF = bD.AssemblyAngularVelocity
									local bG = bE and bE.Magnitude or 0
									local bH = bF and bF.Magnitude or 0
									local bI = (bD.Position - bA.Position).Magnitude
									if bI <= bB + 8 and (bG > 10 or bH > 5) then
										local bJ = bE
											and bE.Magnitude > 1
											and (bA.Position - bD.Position).Unit:Dot(bE.Unit) > 0.45
										if bJ then
											bs.executeDefense(
												bD,
												{ Action = "Parry", Hold = bq.getFlag("SOParryHold", 0.2) }
											)
											break
										end
									end
								end
							end
						end
						function bs.watchLocalTools()
							local ch = bu.char()
							if not ch or type(ch.GetChildren) ~= "function" then
								return
							end
							for _, bA in _ip(ch:GetChildren()) do
								if bA:IsA("Tool") and not bz[bA] then
									bz[bA] = _T
									if bA.Activated and type(bA.Activated.Connect) == "function" then
										bA.Activated:Connect(function()
											if
												bq.getFlag("SOBuilderCapture", _F)
												and bo.ParryBuilder
												and bo.ParryBuilder.logEffect
											then
												bo.ParryBuilder.logEffect(bA.Name, bA.ClassName, _F)
											end
										end)
									end
								end
							end
						end
					end
					do
						local bq = bo.Core
						local bs = bo.Parry
						local bt = bo.ParryBuilder
						local bu = bo.Entities
						local bw = bo.Runtime
						local bx = "KatalystHub/StandOut/ParryBuilder/timings"
						local by = "KatalystHub/StandOut/ParryBuilder/hitboxes"
						local bz = "KatalystHub/StandOut/ParryBuilder/silent.dat"
						function bt.parseHitboxSpec(bA)
							if type(bA) ~= "table" then
								return nil
							end
							local function bB(bC, bD)
								if _tf(bC) == "Vector3" then
									return { bC.X, bC.Y, bC.Z }
								end
								if type(bC) ~= "table" then
									return bD
								end
								return {
									_tn(bC.x or bC.X or bC[1]) or bD[1],
									_tn(bC.y or bC.Y or bC[2]) or bD[2],
									_tn(bC.z or bC.Z or bC[3]) or bD[3],
								}
							end
							return { offset = bB(bA.offset or bA.Offset, { 0, 0, -3 }), size = bB(
								bA.size or bA.Size,
								{ 6, 6, 6 }
							) }
						end
						function bt.analyzeSkillSource(bA)
							if type(bA) ~= "string" then
								return { r = nil, e = nil }
							end
							local bB = bA:find('GetMarkerReachedSignal("Hit")', 1, _T) ~= nil
							local bC = 0
							for bD, bE in
								bA:gmatch(
									"CFrame%.new%(%s*[%-%d%.]+,%s*[%-%d%.]+,%s*([%-%d%.]+)%s*%),%s*Vector3%.new%(%s*[%d%.]+,%s*[%d%.]+,%s*([%d%.]+)%s*%)"
								)
							do
								local bF = _ma(_tn(bD) or 0) + ((_tn(bE) or 0) * 0.5)
								if bF > bC then
									bC = bF
								end
							end
							local bD = bA:find("ServerStorage", 1, _T) ~= nil and bA:find(":Clone()", 1, _T) ~= nil
							return { r = bC > 0 and (_mf(bC * 10 + 0.5) / 10) or nil, e = (bD and bC == 0 and not bB)
								or nil }
						end
						function bt.addEntry(bA)
							if type(bA) ~= "table" or not bA.AnimId then
								return _F
							end
							local bB = _ts(bA.AnimId):match("%d+") or _ts(bA.AnimId)
							if bB == "" then
								return _F
							end
							bw.ParryEntries[bB] = {
								AnimId = bB,
								StartSec = _mx(0, _tn(bA.StartSec) or 0.2),
								Hold = _mc(_tn(bA.Hold) or 0.2, 0.05, 0.6),
								Action = _ts(bA.Action or "Parry"),
								IsNew = bA.IsNew == _T,
								Auto = bA.Auto ~= _F,
								ResolvedName = _ts(bA.ResolvedName or bs.lookupMoveName(bB)),
							}
							return _T
						end
						function bt.syncCapturedToEntries()
							local bA = (_tn(bq.getFlag("SOParryLead", 60)) or 60) / 1000
							local bB = _tn(bq.getFlag("SOParryPadding", 0)) or 0
							local bC = 0
							for bD, bE in _pr(bw.CapturedAnims) do
								if type(bE.hits) == "table" and #bE.hits > 0 and _ts(bD):match("^%d+$") then
									local bF = bw.ParryEntries[bD]
									local bG = (not bF) or (bs.isEntryValid(bF) and bF.Auto == _T)
									if bG then
										local bH = _tn(bE.lastSyncedHit) or -1
										if _ma(bH - bE.hits[1]) > 0.03 then
											bE.lastSyncedHit = bE.hits[1]
											local bI = _mx(0, bE.hits[1] - bA + bB)
											local bJ = bt.addEntry({
												AnimId = bD,
												StartSec = bI,
												Hold = _tn(bq.getFlag("SOParryHold", 0.2)) or 0.2,
												Action = "Parry",
												IsNew = _F,
												Auto = _T,
												ResolvedName = bs.lookupMoveName(bD),
											})
											if bJ then
												bC += 1
											end
										end
									end
								end
							end
							return bC
						end
						function bt.saveTimings(bA)
							local bB = {}
							for bC, bD in _pr(bw.CapturedAnims) do
								if
									(type(bD.hits) == "table" and #bD.hits > 0)
									or bD.breaks
									or (_tn(bD.tries) or 0) > 0
									or bD.whiffs
								then
									bB[bC] = {
										h = bD.hits,
										r = bD.reach,
										fr = bD.from,
										b = bD.breaks or nil,
										u = bD.through,
										t = bD.tries,
										p = bD.parries,
										f = bD.feints,
										s = bD.seen,
										w = bD.whiff,
										l = bD.lands,
										ws = bD.whiffs,
									}
								end
							end
							local bC = _ts(bA or bu.getCurrentStand() or "default"):gsub("[^%w_%-]", "_")
							local bD = bx .. "/" .. bC .. ".json"
							local ok = bq.writeJsonFile(bD, bB)
							if ok then
								bq.notify("Auto Parry Builder", "Saved timings to " .. bC .. ".json", 2.5)
							else
								bq.notify("Auto Parry Builder", "Timing table saved in memory (no file API)", 2.5)
							end
							return ok
						end
						function bt.loadTimings(bA)
							local bB = _ts(bA or bu.getCurrentStand() or "default"):gsub("[^%w_%-]", "_")
							local bC = bq.readJsonFile(bx .. "/" .. bB .. ".json")
							if type(bC) ~= "table" then
								return 0
							end
							local bD = 0
							for bE, bF in _pr(bC) do
								if type(bF) == "table" and type(bF.h) == "table" and #bF.h > 0 then
									bw.CapturedAnims[bE] = {
										hits = bF.h,
										reach = bF.r or 14,
										from = bF.fr or 0,
										breaks = bF.b,
										through = bF.u,
										tries = bF.t or 0,
										parries = bF.p or 0,
										feints = bF.f or 0,
										seen = bF.s or 0,
										whiff = bF.w,
										lands = bF.l or 0,
										whiffs = bF.ws or 0,
									}
									bD += 1
								end
							end
							bt.syncCapturedToEntries()
							return bD
						end
						function bt.exportSilent()
							local bA = {}
							for id, bB in _pr(bw.ParryEntries) do
								bA[id] = bB
							end
							local bB = bq.resolveGlobal("writefile")
							if type(bB) == "function" then
								bq.ensureFolderPath(bz)
								local bC, bD = _pc(a8.JSONEncode, a8, bA)
								if bC and _pc(bB, bz, bD) then
									bq.notify("Auto Parry Builder", "Exported silent timing data", 2.5)
									return _T
								end
							end
							bq.notify("Auto Parry Builder", "Export prepared in memory", 2.5)
							return _F
						end
						function bt.listTimingFiles()
							return bq.listJsonNames(bx)
						end
						function bt.listHitboxFiles()
							return bq.listJsonNames(by)
						end
						function bt.clearVisualizers()
							for _, p in _ip(bw.VisualizerParts) do
								if p and p.Parent then
									_pc(p.Destroy, p)
								end
							end
							table.clear(bw.VisualizerParts)
						end
						function bt.visualizeHitbox(bA, bB, bC)
							if not workspace then
								return nil
							end
							local bD = bt.parseHitboxSpec(bA)
							if not bD then
								return nil
							end
							local cf = bB
							if not cf then
								local r = bu.root()
								cf = r and r.CFrame or _cf(0, 5, 0)
							end
							local bE = _iw("Part")
							bE.Name = "ZeroSO_HitboxVis"
							bE.Anchored = _T
							bE.CanCollide = _F
							bE.CanQuery = _F
							bE.CanTouch = _F
							bE.Material = Enum.Material.ForceField
							bE.Color = _cr(255, 95, 95)
							bE.Transparency = 0.55
							bE.Size = _vn(bD.size[1], bD.size[2], bD.size[3])
							bE.CFrame = cf * _cf(bD.offset[1], bD.offset[2], bD.offset[3])
							bE.Parent = workspace
							_tin(bw.VisualizerParts, bE)
							_tkd(_tn(bC) or 0.45, function()
								if bE and bE.Parent then
									_pc(bE.Destroy, bE)
								end
							end)
							return bE
						end
						function bt.clearCaptures()
							table.clear(bw.CapturedAnims)
							bq.notify("Auto Parry Builder", "Emptied the caught animations", 2)
						end
						function bt.getSummaryText()
							local bA = 0
							for _ in _pr(bw.CapturedAnims) do
								bA += 1
							end
							local bB = 0
							for _ in _pr(bw.ParryEntries) do
								bB += 1
							end
							return _sf("Builder: %d captured | %d active entries", bA, bB)
						end
						local bA = {}
						function bt.logEffect(bB, bC, bD)
							_tin(
								bA,
								{
									Name = _ts(bB or "Effect"),
									ClassName = _ts(bC or "Instance"),
									IsProjectile = bD == _T,
									At = os.clock(),
								}
							)
							if #bA > 500 then
								_trm(bA, 1)
							end
						end
						function bt.getEffectBreakdown()
							local bB = {}
							local bC = 0
							for _, bD in _ip(bA) do
								local bE = bD.Name .. " (" .. bD.ClassName .. ")"
								bB[bE] = (bB[bE] or 0) + 1
								if bD.IsProjectile then
									bC += 1
								end
							end
							return { total = #bA, projectiles = bC, breakdown = bB }
						end
						function bt.exportEffects()
							local bB = bt.getEffectBreakdown()
							local ok = bq.writeJsonFile("KatalystHub/StandOut/ParryBuilder/effects_log.json", bB)
							bq.notify(
								"Effect Logger",
								_sf(
									"[EffectLogger] Exported %d effects (%d projectiles)%s",
									bB.total,
									bB.projectiles,
									ok and "" or " (memory)"
								),
								3
							)
							return bB
						end
					end
					do
						local bq = bo.Core
						local bs = bo.Aim
						local bt = bo.Pilot
						local bu = bo.Minigames
						local bw = bo.Combat
						local bx = bo.Entities
						local by = bo.Runtime
						local function bz(bA, bB)
							if not bx.isHostile(bA) then
								return _F
							end
							local bC = bx.root()
							local tr = bx.root(bA)
							if not bC or not tr then
								return _F
							end
							return (tr.Position - bC.Position).Magnitude <= (_tn(bB) or 120)
						end
						function bs.pickTarget()
							local bA = bx.root()
							if not bA then
								return nil
							end
							local bB = _tn(bq.getFlag("SOAimRange", 120)) or 120
							local bC = _ts(bq.getFlag("SOAimTargets", "Nearest Either"))
							local bD = bq.getFlag("StickyTargets", _F)
							if bD and by.StickyTarget and bz(by.StickyTarget, bB * 1.25) then
								return bx.root(by.StickyTarget)
							end
							local bE, bF = nil, bB
							local bG = nil
							local function bH(bI)
								if not bx.isHostile(bI) then
									return
								end
								local bJ = bx.root(bI)
								if bJ then
									local d = (bJ.Position - bA.Position).Magnitude
									if d < bF then
										bF = d
										bE = bJ
										bG = bI
									end
								end
							end
							if bC == "Nearest Player" or bC == "Nearest Either" then
								if a3 and type(a3.GetPlayers) == "function" then
									for _, bI in _ip(a3:GetPlayers()) do
										if bI ~= be and bI.Character then
											bH(bI.Character)
										end
									end
								end
							end
							if bC == "Nearest NPC" or bC == "Nearest Either" then
								for _, bI in _ip(bx.collectNpcs()) do
									bH(bI)
								end
							end
							by.StickyTarget = bG
							return bE
						end
						function bs.computeLookCFrame(bA)
							local bB = bs.pickTarget()
							if not bB then
								return nil
							end
							local bC = nil
							local bD = bx.root()
							if bD then
								bC = bD.Position + _vn(0, 2, 0)
							elseif bA then
								bC = bA.Position
							elseif workspace and workspace.CurrentCamera then
								bC = workspace.CurrentCamera.CFrame.Position
							end
							if not bC then
								return nil
							end
							local bE = bB.Position - bC
							if bE.Magnitude <= 0.5 then
								return nil
							end
							local bF = bE.Unit
							return _CF.lookAt(bC, bC + bF)
						end
						function bs.renderStep(dt)
							if not bq.getFlag("SOAimLock", _F) then
								return
							end
							local bA = workspace and workspace.CurrentCamera
							local bB = bs.pickTarget()
							if not bA or not bB then
								return
							end
							local bC = _mc(_tn(bq.getFlag("SOAimSmoothing", 0.25)) or 0.25, 0.05, 1)
							local bD = _ts(bq.getFlag("AimSmoothStyle", "Linear"))
							if bD == "Expo" then
								bC = 1 - math.pow(1 - bC, _mx(1, (dt or 0.016) * 60))
							end
							bA.CFrame = bA.CFrame:Lerp(_CF.lookAt(bA.CFrame.Position, bB.Position), bC)
						end
						function bs.installSilentHook()
							if by.SilentAimHooked then
								return _T
							end
							local bA = bq.resolveGlobal("hookmetamethod")
							local bB = bq.resolveGlobal("newcclosure")
							local bC = bq.resolveGlobal("getnamecallmethod")
							local bD = bq.resolveGlobal("checkcaller")
							if type(bA) ~= "function" then
								return _F
							end
							local bE = type(bB) == "function" and bB or function(f)
								return f
							end
							local ok, bF = _pc(
								bA,
								game,
								"__namecall",
								bE(function(self, ...)
									local bG = type(bC) == "function" and _ts(bC() or "") or ""
									local bH = (type(bD) ~= "function") or (not bD())
									if
										bH
										and bq.getFlag("SOSilentAim", _F)
										and (bG == "FireServer" or bG == "InvokeServer")
									then
										local bI = self and self.Name or ""
										if bI == "Combat" or bI == "Skill" or bI == "Stand" then
											local bJ = table.pack(...)
											for i = 1, bJ.n do
												if _tf(bJ[i]) == "CFrame" then
													local cf = bs.computeLookCFrame(bJ[i])
													if cf then
														bJ[i] = cf
													end
												end
											end
											if by.OrigNamecall then
												return by.OrigNamecall(self, table.unpack(bJ, 1, bJ.n))
											end
										end
									end
									if by.OrigNamecall then
										return by.OrigNamecall(self, ...)
									end
									return nil
								end)
							)
							if ok and bF then
								by.OrigNamecall = bF
								by.SilentAimHooked = _T
								return _T
							end
							return _F
						end
						function bs.removeSilentHook()
							if not by.SilentAimHooked then
								return
							end
							local bA = bq.resolveGlobal("hookmetamethod")
							if type(bA) == "function" and by.OrigNamecall then
								_pc(bA, game, "__namecall", by.OrigNamecall)
							end
							by.OrigNamecall = nil
							by.SilentAimHooked = _F
						end
						function bt.findPilotTarget()
							local bA = _ts(bq.getFlag("SOPilotPlayer", "-- None --"))
							local bB = _tn(bq.getFlag("SOPilotRange", 150)) or 150
							local bC = bx.root()
							if not bC then
								return nil
							end
							if bA ~= "" and bA ~= "-- None --" and a3 and type(a3.GetPlayers) == "function" then
								for _, bD in _ip(a3:GetPlayers()) do
									if bD ~= be and bD.Name == bA and bD.Character and bx.isHostile(bD.Character) then
										local tr = bx.root(bD.Character)
										if tr and (tr.Position - bC.Position).Magnitude <= bB then
											return bD.Character
										end
									end
								end
							end
							local bD = bx.findNearestHostile(bB)
							return bD
						end
						local bA = 0
						function bt.step()
							if not bq.getFlag("SOPilotAuto", _F) and not bq.getFlag("SOPilotAttach", _F) then
								return
							end
							if not bx.alive() then
								return
							end
							local bB = bx.findStandModel()
							local bC = bt.findPilotTarget()
							if not bC then
								return
							end
							local tr = bx.root(bC)
							if not tr then
								return
							end
							if bq.getFlag("SOPilotAttach", _F) and bB then
								local sr = bx.root(bB)
								if sr then
									sr.CFrame = tr.CFrame * _cf(0, 0, 3)
								end
							end
							if bq.getFlag("SOPilotAuto", _F) and (os.clock() - bA) >= 0.15 then
								bA = os.clock()
								bw.ensureStandOut()
								bw.performCycle(bC, _T)
							end
						end
						function bu.karaokeStep()
							if not bq.getFlag("SOAutoKaraoke", _F) then
								return
							end
							local pg = be and type(be.FindFirstChild) == "function" and be:FindFirstChild("PlayerGui")
							if not pg then
								return
							end
							for _, bB in _ip(pg:GetDescendants()) do
								if bB:IsA("TextButton") and bB.Visible then
									if bB.Name:sub(1, 10) == "QTEButton_" or bB.Name:find("KaraokeNote", 1, _T) then
										bw.pressKey(Enum.KeyCode.Space, 0.02)
										break
									end
								end
							end
						end
						function bu.ringsAndLockpickStep()
							local pg = be and type(be.FindFirstChild) == "function" and be:FindFirstChild("PlayerGui")
							if not pg then
								return
							end
							if bq.getFlag("SOAutoRing", _F) then
								local bB = pg:FindFirstChild("ArmWrestle", _T)
									or pg:FindFirstChild("RingsUI", _T)
									or pg:FindFirstChild("MinigameUI", _T)
								if bB and bB.Visible ~= _F then
									bw.clickM1()
									bw.pressKey(Enum.KeyCode.Space, 0.02)
								end
							end
							if bq.getFlag("SOAutoLockpick", _F) then
								local bB = pg:FindFirstChild("Lockpicking", _T)
								if bB and bB.Visible ~= _F then
									bw.pressKey(Enum.KeyCode.Space, 0.02)
								end
							end
						end
					end
					do
						local bq = bo.Core
						local bs = bo.Bounties
						local bt = bo.Eliminations
						local bu = bo.Entities
						local bw = bo.Modules
						local bx = bo.Remotes
						local by = bo.Travel
						local bz = bo.Combat
						local bA = bo.Lock
						local bB = bo.Runtime
						local function bC(bD)
							if not be or type(be.FindFirstChild) ~= "function" then
								return nil
							end
							local bE = be:FindFirstChild("Data")
							local bF = bE and type(bE.FindFirstChild) == "function" and bE:FindFirstChild(bD)
							if not bF and type(be.GetAttribute) == "function" then
								local av = be:GetAttribute(bD)
								if type(av) == "string" and av ~= "" then
									local ok, bG = _pc(a8.JSONDecode, a8, av)
									return ok and bG or nil
								end
							end
							if bF and type(bF.Value) == "string" and bF.Value ~= "" then
								local ok, bG = _pc(a8.JSONDecode, a8, bF.Value)
								return ok and bG or nil
							end
							return nil
						end
						function bs.getProgress(bD)
							local bE = bC("BountyProgress")
							if type(bE) == "table" then
								return bE[bD]
							end
							return nil
						end
						function bs.getTier()
							if be and type(be.FindFirstChild) == "function" then
								local bD = be:FindFirstChild("Data")
								local bE = bD
									and type(bD.FindFirstChild) == "function"
									and bD:FindFirstChild("BountyTier")
								if bE and _tn(bE.Value) then
									return _ts(_tn(bE.Value))
								end
							end
							return _ts(_tn(bq.getFlag("SOBountyTier", 1)) or 1)
						end
						function bs.hasPendingReward()
							local bD = bw.getBountyModule()
							if type(bD) == "table" and type(bD.GetPendingRewardId) == "function" then
								local ok, bE = bw.asGame(bD.GetPendingRewardId, be)
								if ok and bE ~= nil and bE ~= "" then
									bB.BountyState.PendingRewardId = bE
									return _T, bE
								end
							end
							bB.BountyState.PendingRewardId = nil
							return _F, nil
						end
						function bs.findIncidentPrompt(bD, bE)
							local bF = bu.findNearbyPrompts(bE, 1500)
							for _, bG in _ip(bF) do
								if bG.prompt and bG.prompt.Name:find("^BountyIncident") then
									if not bD or bD == "" then
										return bG.prompt
									end
									local bH = (bG.prompt.GetFullName and bG.prompt:GetFullName() or ""):lower()
									local bI = _ts(bG.prompt.ObjectText or ""):lower()
									if bH:find(bD:lower(), 1, _T) or bI:find(bD:lower(), 1, _T) then
										return bG.prompt
									end
								end
							end
							return nil
						end
						function bs.findPetyr()
							if type(aW.findInWorkspace) == "function" then
								local p = aW.findInWorkspace("Petyr")
								if p then
									return p
								end
							end
							return nil
						end
						function bs.claimAtPetyr(bD)
							local bE, bF = bs.hasPendingReward()
							if bE and bF then
								bx.claimBounty(bF)
								return _T
							end
							local bG = bs.findPetyr()
							if bG then
								local pr = type(bG.FindFirstChildWhichIsA) == "function"
									and bG:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									bu.interactPromptAndDialogue(pr, bD, "bounty")
								end
							end
							bx.claimBounty(bF)
							return _T
						end
						function bs.checkGangJobReady(bD, bE)
							local bF = bA.holder()
							if bD == "Bounties" then
								if bq.getFlag("SOBountyFarm", _F) then
									return "farm", "Bounty Farm is on it"
								end
								if not bF then
									return "self"
								end
								return nil, "waits for " .. _ts(bF) .. " to stop (or switch on the Bounty Farm)"
							elseif bD == "Deposits" then
								if not bq.getFlag("SOGangDeposit", _F) then
									return nil, "switch on Pay Deposits (it spends your own dalas)"
								end
								local bG = bC("gang_deposits")
								local bH = _tn(type(bG) == "table" and bG.Deposit) or 500
								local bI = bE and (_tn(type(bG) == "table" and bG.Target) or 3) or 1
								local bJ = bH * bI
								local bK = 0
								if be and type(be.FindFirstChild) == "function" then
									local bL = be:FindFirstChild("Data")
									local bM = bL
										and type(bL.FindFirstChild) == "function"
										and (bL:FindFirstChild("Cash") or bL:FindFirstChild("Dalas"))
									bK = _tn(bM and bM.Value) or 0
								end
								if bK < bJ then
									return nil, "needs " .. bq.formatCommas(bJ) .. " dalas you can deposit"
								end
								return "self"
							elseif bD == "Shipment" or bD == "Recovery" then
								if bF then
									return nil, "waits for " .. _ts(bF) .. " to stop"
								end
								return "self"
							elseif bD == "BloodDrain" then
								return nil, "drain blood with Blood Drain yourself (not automated)"
							end
							return nil, "not automated"
						end
						function bs.handleGoFish()
							local bD = type(aW.findInWorkspace) == "function" and aW.findInWorkspace("D'Arby")
							if bD then
								local pr = type(bD.FindFirstChildWhichIsA) == "function"
									and bD:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr and pr.Enabled then
									bu.interactPromptAndDialogue(pr, function()
										return bq.getFlag("SOBountyFarm", _F)
									end, "play")
									return _T
								end
							end
							return _F
						end
						function bs.handleLennyCopCar()
							local bD = bu.hum()
							if bD and bD.SeatPart and bD.SeatPart.Parent then
								_pc(function()
									bD.SeatPart.ThrottleFloat = 1
									bD.SeatPart.SteerFloat = 0
								end)
							end
							local bE = type(aW.findInWorkspace) == "function"
								and (aW.findInWorkspace("Cop Car") or aW.findInWorkspace("Lenny"))
							if bE then
								local pr = type(bE.FindFirstChildWhichIsA) == "function"
									and bE:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr and pr.Enabled then
									bu.interactPromptAndDialogue(pr, function()
										return bq.getFlag("SOBountyFarm", _F)
									end)
									return _T
								end
							end
							return _F
						end
						function bs.hasObjectiveMoved(bD, bE)
							local bF = bu.pos()
							if bB.BountyState.ActiveKind ~= bD then
								return _T
							end
							if not bF then
								return _F
							end
							if bE and (bF - bE).Magnitude > 20 then
								return _T
							end
							return _F
						end
						function bs.handleAssemblyOrGemOrBox(bD)
							local bE = bu.pos()
							local bF = bs.findIncidentPrompt(bD, bE) or bs.findIncidentPrompt(nil, bE)
							if bF and bF.Parent then
								bB.BountyState.LastStatus = "Collecting " .. _ts(bD)
								bu.interactPromptAndDialogue(bF, function()
									return bq.getFlag("SOBountyFarm", _F)
								end)
								return _T
							end
							return _F
						end
						local bD = 0
						function bs.step()
							if not bq.getFlag("SOBountyFarm", _F) or not bu.alive() then
								return
							end
							if bA.isHeldByOther("bounties") then
								return
							end
							local bE = os.clock()
							if bE - bD < 0.75 then
								return
							end
							bD = bE
							bA.claim("bounties")
							if bq.getFlag("SOBountyAutoClaim", _T) then
								local bF = bs.hasPendingReward()
								if bF then
									bB.BountyState.LastStatus = "Claiming reward at Petyr"
									bs.claimAtPetyr(function()
										return bq.getFlag("SOBountyFarm", _F)
									end)
									return
								end
							end
							local bF = bu.pos()
							local bG = bs.findIncidentPrompt(nil, bF)
							if bG and bG.Parent then
								bB.BountyState.LastStatus = "Handling bounty incident"
								bu.interactPromptAndDialogue(bG, function()
									return bq.getFlag("SOBountyFarm", _F)
								end)
								return
							end
							local bH = bq.normalizeSet(bq.getFlag("SOBountyKinds", {}))
							local bI = nil
							for _, k in _ip(bi) do
								if bH[k] then
									bI = k
									break
								end
							end
							bB.BountyState.ActiveKind = bI
							if bI == "Go Fish" and bs.handleGoFish() then
								return
							elseif bI == "Lenny Cop Car" and bs.handleLennyCopCar() then
								return
							elseif
								(bI == "Assembly" or bI == "Gem" or bI == "Box") and bs.handleAssemblyOrGemOrBox(bI)
							then
								return
							end
							if bE - bB.BountyState.AcceptedAt > 4 then
								bB.BountyState.AcceptedAt = bE
								bx.acceptBounty(bI or "Random")
							end
						end
						function bt.resetSession()
							local es = bB.ElimState
							es.Noted = nil
							es.Suspect = nil
							es.Pursuing = nil
							es.IceRetryAt = 0
							es.Respawning = _F
							es.State = "Idle"
						end
						function bt.setStatus(bE)
							local es = bB.ElimState
							es.LastStatus = _ts(bE or "Idle")
							if bB.Labels.ElimStatus and type(bB.Labels.ElimStatus.SetText) == "function" then
								_pc(bB.Labels.ElimStatus.SetText, bB.Labels.ElimStatus, "Status: " .. es.LastStatus)
							end
							if bq.getFlag("SOElimFarm", _F) and aX and type(aX.SetStatus) == "function" then
								_pc(aX.SetStatus, aX, "Eliminations: " .. es.LastStatus)
							end
						end
						function bt.findPlayer(bE)
							if not bE or not a3 or type(a3.GetPlayers) ~= "function" then
								return nil
							end
							local bF = _ts(bE.Username or ""):lower()
							for _, bG in _ip(a3:GetPlayers()) do
								if bG ~= be and (bG.Name:lower() == bF or bG.DisplayName:lower() == bF) then
									return bG
								end
							end
							return nil
						end
						function bt.resolveTarget(bE)
							local es = bE or bB.ElimState
							if es.Kind == "NPC" then
								if _tf(es.Character) == "Instance" and es.Character.Parent then
									return es.Character
								end
								local bF = bu.getNpcsContainer()
								if bF and type(bF.FindFirstChild) == "function" then
									return bF:FindFirstChild(_ts(es.CharacterName or ""))
								end
								return nil
							end
							local bF = bt.findPlayer(es)
							if bF then
								if bF.Character then
									return bF.Character
								end
								local bG = bu.getPlayersContainer()
								if bG and type(bG.FindFirstChild) == "function" then
									return bG:FindFirstChild(bF.Name)
								end
							end
							return nil
						end
						function bt.formatTargetText()
							local es = bB.ElimState
							local bE
							if es.State == "Active" then
								local bF = bt.resolveTarget(es)
								local bG = bF and bu.posOf(bF)
								if not bG and _tf(es.Position) == "Vector3" then
									bG = es.Position
								end
								local bH = _ts(es.CharacterName or es.Username or "Target")
								local bI = (es.Kind == "NPC") and "NPC" or ("@" .. _ts(es.Username or "?"))
								local bJ = _ts(es.Level or "-")
								local bK = bG and bu.formatStuds(bu.away(bG)) or "-"
								bE = _sf("Target: %s (%s)  Lv %s  %s", bH, bI, bJ, bK)
								if es.Respawning then
									bE ..= "  respawning"
								end
							elseif es.State == "Searching" then
								bE = "Target: searching..."
							elseif es.State == "Completing" then
								bE = "Target: down, collecting the reward"
							else
								bE = "Target: none"
							end
							if bE ~= es.LastTargetText then
								es.LastTargetText = bE
								if bB.Labels.ElimTarget and type(bB.Labels.ElimTarget.SetText) == "function" then
									_pc(bB.Labels.ElimTarget.SetText, bB.Labels.ElimTarget, bE)
								end
							end
							return bE
						end
						function bt.step()
							bt.formatTargetText()
							if not bq.getFlag("SOElimFarm", _F) or not bu.alive() then
								return
							end
							if bA.isHeldByOther("eliminations") then
								return
							end
							if bo.Raids.inAnyRaidState() then
								bt.setStatus("Waiting (in raid server)")
								return
							end
							bA.claim("eliminations")
							local es = bB.ElimState
							if es.StartedAt == 0 then
								es.StartedAt = os.clock()
							end
							local bE = bt.resolveTarget(es)
							if not bE or not bu.isHostile(bE) then
								local bF = _ts(bq.getFlag("SOElimTargetPlayer", "-- None --"))
								if bq.getFlag("SOElimPlayers", _F) and a3 and type(a3.GetPlayers) == "function" then
									for _, bG in _ip(a3:GetPlayers()) do
										if bG ~= be and bG.Character and bu.isHostile(bG.Character) then
											if bF == "-- None --" or bG.Name == bF then
												es.State = "Active"
												es.Kind = "Player"
												es.Username = bG.Name
												es.CharacterName = bG.DisplayName
												es.Character = bG.Character
												bE = bG.Character
												break
											end
										end
									end
								end
								if not bE then
									local bG = type(aW.findNearestMob) == "function" and aW.findNearestMob(nil, _F)
										or bu.findNearestHostile(400)
									if bG then
										es.State = "Active"
										es.Kind = "NPC"
										es.CharacterName = bG.Name
										es.Character = bG
										bE = bG
									else
										es.State = "Searching"
										bt.setStatus("Searching for target")
										local bH = _tn(bq.getFlag("SOElimFarmGiveUp", 180)) or 180
										if os.clock() - es.StartedAt >= bH then
											es.StartedAt = os.clock()
											if bq.getFlag("SOElimHop", _F) and type(aW.serverHop) == "function" then
												aW.serverHop(bq.getFlag("HopTo", "Smallest"))
											end
										end
										return
									end
								end
							end
							local tr = bu.root(bE)
							if tr then
								bt.setStatus("Hunting " .. _ts(bE.Name))
								local bF = type(aW.getOffsetCFrame) == "function" and aW.getOffsetCFrame(tr)
									or (tr.CFrame * _cf(0, 0, 4))
								by.place(bF, _T)
								bz.performCycle(bE, _T)
							end
						end
					end
					do
						local bq = bo.Core
						local bs = bo.Raids
						local bt = bo.Entities
						local bu = bo.Modules
						local bw = bo.Remotes
						local bx = bo.Travel
						local by = bo.Combat
						local bz = bo.Sched
						local bA = bo.Lock
						local bB = bo.Runtime
						bs.Definitions = {
							{ key = "TrainRaid", name = "Train Raid", minLevel = 1, diff = "Normal" },
							{ key = "HighwayStar", name = "Highway Star", minLevel = 10, diff = "Normal" },
							{ key = "77Rings", name = "77 Rings", minLevel = 20, diff = "Normal" },
							{ key = "Howler", name = "Howler", minLevel = 30, diff = "Normal" },
						}
						local bC = "KatalystHub/StandOut/raid_tally_" .. _ts(be and be.UserId or 0) .. ".json"
						function bs.saveTally()
							bq.writeJsonFile(
								bC,
								{ runs = bB.RaidTally.runs or 0, clears = bB.RaidTally.clears or 0, at = os.time() }
							)
						end
						function bs.loadTally()
							local bD = bq.readJsonFile(bC)
							if type(bD) == "table" then
								bB.RaidTally.runs = _tn(bD.runs) or 0
								bB.RaidTally.clears = _tn(bD.clears) or 0
							end
						end
						function bs.setStatus(bD)
							local bE = a2.RaidLabel or bB.Labels.RaidStatus
							if bE and type(bE.SetText) == "function" then
								_pc(bE.SetText, bE, "Raid: " .. _ts(bD or "Idle"))
							end
							if bq.getFlag("SOAutoRaid", _F) and aX and type(aX.SetStatus) == "function" then
								_pc(aX.SetStatus, aX, "Raid: " .. _ts(bD or "Idle"))
							end
						end
						function bs.inRaid()
							if workspace and type(workspace.GetAttribute) == "function" then
								if workspace:GetAttribute("TrainRaidServer") ~= nil then
									return _T
								end
								if workspace:GetAttribute("RaidServer") ~= nil then
									return _T
								end
							end
							if game.PlaceId ~= 8172250815 and game.PlaceId ~= 0 then
								return _T
							end
							return _F
						end
						function bs.inAnyRaidState()
							if bs.inRaid() then
								return _T
							end
							if bB.RaidResultsAt and (os.clock() - bB.RaidResultsAt) < 180 then
								return _T
							end
							if workspace and workspace:GetAttribute("TrainRaidServer") ~= nil then
								return _T
							end
							if bB.RaidStartedAt > 0 and (os.clock() - bB.RaidStartedAt) < 90 then
								return _T
							end
							return _F
						end
						function bs.getPlayerLevel()
							if be and type(be.FindFirstChild) == "function" then
								local bD = be:FindFirstChild("Data")
								local bE = bD and type(bD.FindFirstChild) == "function" and bD:FindFirstChild("Level")
								if bE and _tn(bE.Value) then
									return _tn(bE.Value)
								end
							end
							return 1
						end
						function bs.checkCooldown()
							local bD = bs.getPlayerLevel()
							local bE = _F
							for _, bF in _ip(bs.Definitions) do
								if bF.minLevel <= bD then
									local bG = workspace and workspace:GetAttribute("RaidCooldown_" .. bF.key)
									if type(bG) == "number" then
										if bG <= 0 then
											return _T, bF.name .. " is off cooldown", _F
										end
									else
										bE = _T
									end
								end
							end
							if bE and (os.clock() - bB.RaidCooldownCheckedAt) >= 60 then
								bB.RaidCooldownCheckedAt = os.clock()
								return _T, "reading the raid cooldown", _T
							end
							return _F, "All raids on cooldown", _F
						end
						function bs.findNearestHazardSite(bD, bE, bF)
							if not workspace or type(workspace.GetDescendants) ~= "function" then
								return nil
							end
							local bG = _tn(bE) or 25
							for _, bH in _ip(workspace:GetDescendants()) do
								if bH ~= bF and bH:IsA("BasePart") then
									local bI = bH.Name:lower()
									if
										bI:find("hazard", 1, _T)
										or bI:find("danger", 1, _T)
										or bI:find("acid", 1, _T)
										or bI:find("laser", 1, _T)
									then
										if bt.flatDist(bD, bH.Position) < bG then
											return { part = bH, at = bH.Position }
										end
									end
								end
							end
							return nil
						end
						function bs.solveHowlerRecordChoice(bD, bE)
							if type(bD) ~= "table" or #bD == 0 then
								return _F
							end
							local bF = {}
							for _, bG in _ip(bD) do
								if _ts(bG) == "Waeafoco" then
									_tin(bF, 1, bG)
								else
									_tin(bF, bG)
								end
							end
							_tkw(0.8)
							for _, bG in _ip(bF) do
								if not bq.getFlag("SOAutoRaid", _F) then
									return _F
								end
								bw.howlerRecordChoice(bE, bG)
								_tkw(0.6)
							end
							return _T
						end
						function bs.checkInvaders()
							if not bs.inRaid() then
								return _F
							end
							local bD = bq.getFlag("SORaidInvaderHide", _F)
							local bE = bq.getFlag("SORaidInvaderLeave", _F)
							if not bD and not bE then
								return _F
							end
							if not a3 or type(a3.GetPlayers) ~= "function" then
								return _F
							end
							for _, bF in _ip(a3:GetPlayers()) do
								if bF ~= be then
									bs.setStatus("Invader " .. bF.Name)
									if bD then
										by.setInvisible(_T)
									end
									if bE then
										local bG = _mx(1, _tn(bq.getFlag("SORaidInvaderLeaveAfter", 5)) or 5)
										bs.setStatus(_sf("Invader %s joined, leaving in %ds", bF.Name, bG))
										_tkd(bG, function()
											if bq.getFlag("SOAutoRaid", _F) and type(aW.serverHop) == "function" then
												aW.serverHop(bq.getFlag("HopTo", "Smallest"))
											end
										end)
										return _T
									end
								end
							end
							return _F
						end
						function bs.instaKillNearby(bD)
							if not bq.getFlag("SORaidInstaKill", _F) or not bs.inRaid() then
								return 0
							end
							local bE = bt.pos()
							if not bE then
								return 0
							end
							local bF = _tn(bD) or 150
							local bG = 0
							for _, bH in _ip(bt.collectNpcs()) do
								local mr = bt.root(bH)
								local mh = bt.hum(bH)
								if mr and mh and (_tn(mh.Health) or 0) > 0 and (mr.Position - bE).Magnitude <= bF then
									_pc(function()
										bH:SetAttribute("ZeroInstaKill", os.clock())
										mh.Health = 0
									end)
									bG += 1
								end
							end
							return bG
						end
						function bs.getHowlerPresentationConfig()
							local bD = bw.get("HowlerCash")
							if bD and type(bD.GetAttribute) == "function" then
								local bE = bD:GetAttribute("PresentationConfig")
								if type(bE) == "string" and bE ~= "" then
									local ok, bF = _pc(a8.JSONDecode, a8, bE)
									if ok and type(bF) == "table" then
										return bF
									end
								end
							end
							return nil
						end
						function bs.openHowlerCases()
							if not bq.getFlag("SORaidHowlerCases", _F) then
								return _F
							end
							local bD = 0
							if be and type(be.FindFirstChild) == "function" then
								local bE = be:FindFirstChild("Data")
								local bF = bE
									and type(bE.FindFirstChild) == "function"
									and bE:FindFirstChild("HowlerCasesOpened")
								bD = _tn(bF and bF.Value) or 0
							end
							local bE = bs.getHowlerPresentationConfig()
							local bF = (type(bE) == "table" and bE.SaveName) or "HowlerCasesOpened"
							bw.fire("HowlerCash", "OpenCase", bF)
							if aX and type(aX.SetStatus) == "function" then
								_pc(aX.SetStatus, aX, "Howler's Cases: " .. _ts(bD))
							end
							return _T
						end
						function bs.smashFloatingCrates()
							if not workspace or type(workspace.GetDescendants) ~= "function" then
								return _F
							end
							local bD = {}
							for _, bE in _ip(workspace:GetDescendants()) do
								if bE:IsA("ProximityPrompt") and bE.Enabled and bE.Parent then
									local n = bE.Parent.Name:lower()
									if
										n:find("crate", 1, _T) and (n:find("float", 1, _T) or n:find("train", 1, _T))
									then
										_tin(bD, bE)
									end
								end
							end
							if #bD == 0 then
								return _F
							end
							for i, pr in _ip(bD) do
								if not bq.getFlag("SOAutoRaid", _F) then
									break
								end
								bs.setStatus(_sf("Smashing floating crates (%d/%d)", i, #bD))
								bt.interactPromptAndDialogue(pr, function()
									return bq.getFlag("SOAutoRaid", _F)
								end)
							end
							return _T
						end
						function bs.cycleNextRaid()
							if not bq.getFlag("SORaidCycle", _F) then
								return
							end
							local bD = bs.getPlayerLevel()
							local bE = _ts(bq.getFlag("SORaidPick", "Train Raid"))
							local bF = 1
							for i, bG in _ip(bs.Definitions) do
								if bG.name == bE then
									bF = i
									break
								end
							end
							for bG = 1, #bs.Definitions do
								local bH = ((bF - 1 + bG) % #bs.Definitions) + 1
								local bI = bs.Definitions[bH]
								if bI.minLevel <= bD then
									a0.SORaidPick = bI.name
									bq.setControlValue("SORaidPick", bI.name, _T)
									return bI.name
								end
							end
							return bE
						end
						function bs.enterSelectedRaid()
							local bD = _ts(bq.getFlag("SORaidPick", "Train Raid"))
							local bE = _ts(bq.getFlag("SORaidDifficulty", "Normal"))
							bs.setStatus("Entering " .. bD .. " (" .. bE .. ")")
							local bF = bD == "Train Raid" and "Train" or bD
							local bG = type(aW.findInWorkspace) == "function"
								and (aW.findInWorkspace(bF) or aW.findInWorkspace("Raid"))
							if bG then
								local pr = type(bG.FindFirstChildWhichIsA) == "function"
									and bG:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr and pr.Enabled then
									bt.interactPromptAndDialogue(pr, function()
										return bq.getFlag("SOAutoRaid", _F)
									end, bE)
								end
							end
							bw.fire("Raids", "Queue", bD, bE)
							bw.trainRaidState("Ready")
							bB.RaidTally.runs += 1
							bs.saveTally()
						end
						function bs.runOneTick()
							if not bq.getFlag("SOAutoRaid", _F) or not bt.alive() then
								return
							end
							bB.RaidLastHeartbeat = os.clock()
							if bs.checkInvaders() then
								return
							end
							if bq.getFlag("SORaidAutoReady", _T) then
								bw.trainRaidState("Ready")
							end
							if not bs.inRaid() then
								bs.enterSelectedRaid()
								return
							end
							local bD = bt.pos()
							if bq.getFlag("SORaidHowlerCases", _F) then
								bs.openHowlerCases()
							end
							if bs.smashFloatingCrates() then
								return
							end
							if bq.getFlag("SORaidHazardAvoid", _T) and bD then
								local bE = bs.findNearestHazardSite(bD, 18)
								if bE and bE.at then
									local bF = (bD - bE.at) * _vn(1, 0, 1)
									if bF.Magnitude < 0.1 then
										bF = _vn(1, 0, 0)
									end
									bx.place(_cf(bE.at + bF.Unit * 24), _T)
								end
							end
							local bE = type(aW.findNearestMob) == "function" and aW.findNearestMob(nil, _F)
								or bt.findNearestHostile(500)
							if bE then
								local mr = bt.root(bE)
								local mh = bt.hum(bE)
								local bF = bt.hum()
								if bq.getFlag("SORaidBackOff", _F) and bF and (_tn(bF.MaxHealth) or 0) > 0 then
									local bG = (_tn(bF.Health) or 0) / bF.MaxHealth * 100
									if bG <= (_tn(bq.getFlag("SORaidBackOffAt", 30)) or 30) and mr then
										bs.setStatus("Low HP, backing off")
										bx.place(mr.CFrame * _cf(0, 28, 18), _T)
										return
									end
								end
								if mr then
									bs.setStatus("Fighting " .. _ts(bE.Name))
									local bG = type(aW.getOffsetCFrame) == "function" and aW.getOffsetCFrame(mr)
										or (mr.CFrame * _cf(0, 0, 4))
									bx.place(bG, _T)
									by.performCycle(bE, bq.getFlag("SORaidBossSkills", _T))
								end
								if mh and (_tn(mh.Health) or 0) <= 0 then
									bB.RaidTally.clears += 1
									bs.saveTally()
								end
							else
								bs.setStatus("Waiting for wave")
							end
						end
						function bs.watchdog()
							if not bq.getFlag("SOAutoRaid", _F) or not bt.alive() then
								return
							end
							if
								bs.inRaid()
								and bB.RaidLastHeartbeat > 0
								and (os.clock() - bB.RaidLastHeartbeat) > 90
							then
								bq.notify("Raid Watchdog", "Raid loop stalled; resetting raid runner", 3)
								bs.setStatus("Stuck, starting over")
								bB.RaidLastHeartbeat = os.clock()
								bB.RaidLoopToken = nil
								bx.release()
							end
						end
						function bs.toggleAutoRaid(bD)
							a0.SOAutoRaid = bD == _T
							if bD then
								bA.claim("raids")
								bs.setStatus("Starting")
								bB.RaidStartedAt = os.clock()
								bB.RaidLastHeartbeat = os.clock()
								if not bs.inRaid() then
									_tks(bs.enterSelectedRaid)
								end
								bz.every("raidwatch", 5, bs.watchdog, 5)
								bz.every("raidkill", 0.1, function()
									if bq.getFlag("SOAutoRaid", _F) and bq.getFlag("SORaidInstaKill", _F) then
										bs.instaKillNearby(150)
									end
								end)
								bz.every("raidloop", 0.18, bs.runOneTick)
							else
								bz.stop("raidwatch")
								bz.stop("raidkill")
								bz.stop("raidloop")
								bx.release()
								bA.release("raids")
								bs.setStatus("Idle")
								if aX and type(aX.SetStatus) == "function" then
									_pc(aX.SetStatus, aX, "Idle")
								end
							end
						end
						bs.loadTally()
					end
					do
						local bq = bo.Core
						local bs = bo.Combat
						local bt = bo.Parry
						local bu = bo.ParryBuilder
						local bw = bo.Aim
						local bx = bo.Bounties
						local by = bo.Eliminations
						local bz = bo.Raids
						local bA = bo.Minigames
						local bB = bo.Entities
						local bC = bo.Sched
						local bD = bo.Runtime
						if bk then
							local bE = bk:AddGroupbox("Auto Parry Extended & Breaker", "shield-alert")
							bD.Labels.ParryBuilderStatus = bq.addLabelSafe(bE, bu.getSummaryText())
							bq.addDropdownSafe(bE, "SOParryTarget", {
								Text = "Parry Targets",
								Values = { "All", "Players Only", "NPCs Only" },
								Default = "All",
								Callback = function(v)
									a0.SOParryTarget = _ts(v or "All")
								end,
							})
							bq.addDropdownSafe(bE, "SOParryPunishWith", {
								Text = "Punish With",
								Values = { "M1", "Heavy", "Skill", "Combo" },
								Default = "M1",
								Callback = function(v)
									a0.SOParryPunishWith = _ts(v or "M1")
								end,
							})
							bq.addToggleSafe(bE, "SOParryDodge", {
								Text = "Auto Dodge Unparryables",
								Default = _T,
								Callback = function(v)
									a0.SOParryDodge = v == _T
								end,
							})
							bq.addToggleSafe(bE, "SOParryDodgeCd", {
								Text = "Dodge If Parry On CD",
								Default = _T,
								Callback = function(v)
									a0.SOParryDodgeCd = v == _T
								end,
							})
							bq.addToggleSafe(bE, "SOParryBreaker", {
								Text = "Parry Cooldown Breaker",
								Description = "Punishes attackers stuck in parry recovery",
								Default = _F,
								Callback = function(v)
									a0.SOParryBreaker = v == _T
								end,
							})
							bq.addToggleSafe(bE, "SOParryPauseM1", {
								Text = "Pause M1 During Parry",
								Default = _T,
								Callback = function(v)
									a0.SOParryPauseM1 = v == _T
								end,
							})
							bq.addToggleSafe(bE, "SOParryAutoLearn", {
								Text = "Auto Learn Timings",
								Default = _T,
								Callback = function(v)
									a0.SOParryAutoLearn = v == _T
								end,
							})
							bq.addToggleSafe(bE, "SOParryVisual", {
								Text = "Parry Ring Visual",
								Description = "Shows each parry and dodge",
								Default = _F,
								Callback = function(v)
									a0.SOParryVisual = v == _T
								end,
							})
							bq.addSliderSafe(bE, "SOParryPadding", {
								Text = "Parry Padding (s)",
								Default = 0,
								Min = -0.15,
								Max = 0.25,
								Decimals = 2,
								Callback = function(v)
									a0.SOParryPadding = _tn(v) or 0
								end,
							})
							bq.addSliderSafe(bE, "SOParryHold", {
								Text = "Parry Hold (s)",
								Default = 0.2,
								Min = 0.05,
								Max = 0.5,
								Decimals = 2,
								Callback = function(v)
									a0.SOParryHold = _tn(v) or 0.2
								end,
							})
							local bF = bk:AddGroupbox("Parry Builder & Hitbox Lab", "wrench")
							bq.addToggleSafe(bF, "SOBuilderCapture", {
								Text = "Capture Nearby Animations",
								Description = "Catches animations played near you",
								Default = _F,
								Callback = function(v)
									a0.SOBuilderCapture = v == _T
									if bD.Labels.ParryBuilderStatus then
										bD.Labels.ParryBuilderStatus:SetText(bu.getSummaryText())
									end
								end,
							})
							bq.addToggleSafe(bF, "SOBuilderAutoSync", {
								Text = "Auto Sync Captured Hits",
								Default = _T,
								Callback = function(v)
									a0.SOBuilderAutoSync = v == _T
								end,
							})
							bq.addToggleSafe(bF, "SOBuilderVisualize", {
								Text = "Visualize Hitboxes",
								Default = _F,
								Callback = function(v)
									a0.SOBuilderVisualize = v == _T
									if v then
										local bG = bB.root()
										bu.visualizeHitbox(
											{ offset = { 0, 0, -4 }, size = { 6, 6, 8 } },
											bG and bG.CFrame,
											0.8
										)
									else
										bu.clearVisualizers()
									end
								end,
							})
							bq.addInputSafe(bF, "SOBuilderSelectedAnim", {
								Text = "Animation ID",
								Placeholder = "e.g. 123456789",
								Callback = function(v)
									a0.SOBuilderSelectedAnim = _ts(v or "")
								end,
							})
							bq.addSliderSafe(bF, "SOBuilderStartSec", {
								Text = "Hit Start (s)",
								Default = 0.25,
								Min = 0.02,
								Max = 2.5,
								Decimals = 2,
								Callback = function(v)
									a0.SOBuilderStartSec = _tn(v) or 0.25
								end,
							})
							bq.addDropdownSafe(bF, "SOBuilderAction", {
								Text = "Defense Action",
								Values = { "Parry", "Dodge" },
								Default = "Parry",
								Callback = function(v)
									a0.SOBuilderAction = _ts(v or "Parry")
								end,
							})
							bq.addButtonSafe(bF, {
								Text = "Add / Update Builder Entry",
								Callback = function()
									local ok = bu.addEntry({
										AnimId = bq.getFlag("SOBuilderSelectedAnim", ""),
										StartSec = bq.getFlag("SOBuilderStartSec", 0.25),
										Hold = bq.getFlag("SOParryHold", 0.2),
										Action = bq.getFlag("SOBuilderAction", "Parry"),
										Auto = _F,
									})
									if ok then
										bq.notify("Auto Parry Builder", "Added entry for animation", 2.5)
									else
										bq.notify("Auto Parry Builder", "Enter a numeric Animation ID first", 2.5)
									end
									if bD.Labels.ParryBuilderStatus then
										bD.Labels.ParryBuilderStatus:SetText(bu.getSummaryText())
									end
								end,
							})
							bq.addButtonSafe(bF, {
								Text = "Sync & Save Timings",
								Callback = function()
									local bG = bu.syncCapturedToEntries()
									bu.saveTimings()
									if bD.Labels.ParryBuilderStatus then
										bD.Labels.ParryBuilderStatus:SetText(bu.getSummaryText())
									end
									bq.notify("Auto Parry Builder", _sf("Synced %d new timing entries", bG), 2.5)
								end,
							})
							bq.addButtonSafe(bF, {
								Text = "Clear Caught Animations",
								Callback = function()
									bu.clearCaptures()
									if bD.Labels.ParryBuilderStatus then
										bD.Labels.ParryBuilderStatus:SetText(bu.getSummaryText())
									end
								end,
							})
							bq.addButtonSafe(bF, {
								Text = "Export Silent Timings",
								Callback = function()
									bu.exportSilent()
								end,
							})
							bq.addButtonSafe(bF, {
								Text = "Export Effect Log",
								Callback = function()
									bu.exportEffects()
								end,
							})
							local bG = bk:AddGroupbox("Kill Aura, Skills & Character Mods", "zap")
							bq.addToggleSafe(bG, "SOKillAura", {
								Text = "Kill Aura",
								Default = _F,
								Callback = function(v)
									a0.SOKillAura = v == _T
								end,
							})
							bq.addSliderSafe(bG, "SOKillAuraRange", {
								Text = "Kill Aura Range",
								Default = 18,
								Min = 6,
								Max = 50,
								Decimals = 0,
								Callback = function(v)
									a0.SOKillAuraRange = _tn(v) or 18
								end,
							})
							bq.addToggleSafe(bG, "SOExModeSkills", {
								Text = "Use EX Mode Skills",
								Default = _F,
								Callback = function(v)
									a0.SOExModeSkills = v == _T
								end,
							})
							bq.addToggleSafe(bG, "SONoDashCooldown", {
								Text = "No Dash Cooldown",
								Default = _F,
								Callback = function(v)
									a0.SONoDashCooldown = v == _T
								end,
							})
							bq.addToggleSafe(bG, "SOAutoCloak", {
								Text = "Character Cloak (Invisible)",
								Default = _F,
								Callback = function(v)
									bs.setInvisible(v == _T)
								end,
							})
							local bH = bk:AddGroupbox("Aimbot, Silent Aim & Stand Pilot", "crosshair")
							bq.addSliderSafe(bH, "SOAimSmoothing", {
								Text = "Aim Smoothing",
								Default = 0.25,
								Min = 0.05,
								Max = 1.0,
								Decimals = 2,
								Callback = function(v)
									a0.SOAimSmoothing = _tn(v) or 0.25
								end,
							})
							bq.addDropdownSafe(bH, "SOAimTargets", {
								Text = "Aim Targets",
								Values = { "Nearest Either", "Nearest Player", "Nearest NPC" },
								Default = "Nearest Either",
								Callback = function(v)
									a0.SOAimTargets = _ts(v or "Nearest Either")
								end,
							})
							bq.addDropdownSafe(bH, "AimSmoothStyle", {
								Text = "Smoothing Curve",
								Values = { "Linear", "Expo" },
								Default = "Linear",
								Callback = function(v)
									a0.AimSmoothStyle = _ts(v or "Linear")
								end,
							})
							bq.addToggleSafe(bH, "StickyTargets", {
								Text = "Sticky Targets",
								Description = "Stays on one target till it's gone",
								Default = _F,
								Callback = function(v)
									a0.StickyTargets = v == _T
									if not v then
										bD.StickyTarget = nil
									end
								end,
							})
							bq.addToggleSafe(bH, "SOSilentAim", {
								Text = "Silent Aim Packets",
								Default = _F,
								Callback = function(v)
									a0.SOSilentAim = v == _T
									if v then
										bw.installSilentHook()
									else
										bw.removeSilentHook()
									end
								end,
							})
							bq.addToggleSafe(bH, "SOPilotAuto", {
								Text = "Stand Pilot Auto Fight",
								Default = _F,
								Callback = function(v)
									a0.SOPilotAuto = v == _T
								end,
							})
							bq.addToggleSafe(bH, "SOPilotAttach", {
								Text = "Pilot Attach To Target",
								Default = _F,
								Callback = function(v)
									a0.SOPilotAttach = v == _T
								end,
							})
							bq.addSliderSafe(bH, "SOPilotRange", {
								Text = "Pilot Range",
								Default = 150,
								Min = 25,
								Max = 400,
								Decimals = 0,
								Callback = function(v)
									a0.SOPilotRange = _tn(v) or 150
								end,
							})
							bq.addDropdownSafe(bH, "SOPilotPlayer", {
								Text = "Pilot Target Player",
								Values = type(aW.getPlayerNames) == "function" and aW.getPlayerNames()
									or { "-- None --" },
								Default = "-- None --",
								Callback = function(v)
									a0.SOPilotPlayer = _ts(v or "-- None --")
								end,
							})
						end
						if bl then
							local bE = bl:AddGroupbox("Bounty & Elimination Options", "award")
							bD.Labels.ElimStatus = bq.addLabelSafe(bE, "Status: Idle")
							bD.Labels.ElimTarget = bq.addLabelSafe(bE, "Target: none")
							bq.addToggleSafe(bE, "SOBountyAutoClaim", {
								Text = "Auto Claim at Petyr",
								Default = _T,
								Callback = function(v)
									a0.SOBountyAutoClaim = v == _T
								end,
							})
							bq.addToggleSafe(bE, "SOBountyHop", {
								Text = "Hop When No Bounties",
								Default = _F,
								Callback = function(v)
									a0.SOBountyHop = v == _T
								end,
							})
							bq.addSliderSafe(bE, "SOBountyTier", {
								Text = "Preferred Bounty Tier",
								Default = 1,
								Min = 1,
								Max = 5,
								Decimals = 0,
								Callback = function(v)
									a0.SOBountyTier = _tn(v) or 1
								end,
							})
							bq.addToggleSafe(bE, "SOElimPlayers", {
								Text = "Hunt Player Eliminations",
								Default = _F,
								Callback = function(v)
									a0.SOElimPlayers = v == _T
								end,
							})
							bq.addToggleSafe(bE, "SOElimHop", {
								Text = "Hop If Elimination Stalls",
								Default = _F,
								Callback = function(v)
									a0.SOElimHop = v == _T
								end,
							})
							bq.addSliderSafe(bE, "SOElimFarmGiveUp", {
								Text = "Elimination Give Up (s)",
								Default = 180,
								Min = 30,
								Max = 600,
								Decimals = 0,
								Suffix = "s",
								Callback = function(v)
									a0.SOElimFarmGiveUp = _tn(v) or 180
								end,
							})
							bq.addDropdownSafe(bE, "SOElimTargetPlayer", {
								Text = "Target Player",
								Values = { "-- None --" },
								Default = "-- None --",
								Callback = function(v)
									a0.SOElimTargetPlayer = _ts(v or "-- None --")
								end,
							})
							bq.addButtonSafe(bE, {
								Text = "Refresh Elimination Players",
								Callback = function()
									local bF = { "-- None --" }
									if a3 and type(a3.GetPlayers) == "function" then
										for _, bG in _ip(a3:GetPlayers()) do
											if bG ~= be then
												_tin(bF, bG.Name)
											end
										end
									end
									if
										aX
										and aX.Options
										and aX.Options.SOElimTargetPlayer
										and aX.Options.SOElimTargetPlayer.SetValues
									then
										aX.Options.SOElimTargetPlayer:SetValues(bF)
									end
									bq.notify("Eliminations", _sf("Listed %d players", #bF - 1), 2)
								end,
							})
							bq.addButtonSafe(bE, {
								Text = "Check Pending Bounty Reward",
								Callback = function()
									local bF, id = bx.hasPendingReward()
									if bF then
										bq.notify("Bounty", "Pending reward ID: " .. _ts(id), 3)
									else
										bq.notify("Bounty", "Nothing to claim", 2.5)
									end
								end,
							})
							bq.addButtonSafe(bE, {
								Text = "Reset Elimination Session",
								Callback = function()
									by.resetSession()
									by.setStatus("Idle")
								end,
							})
						end
						local bE = bn or bm
						if bE then
							local bF = bE:AddGroupbox("Raid Mechanics, Hazards & Tally", "flame")
							bD.Labels.RaidStatus = bq.addLabelSafe(
								bF,
								_sf("Tally: %d runs / %d clears", bD.RaidTally.runs, bD.RaidTally.clears)
							)
							bq.addToggleSafe(bF, "SORaidAutoReady", {
								Text = "Auto Ready Raid",
								Default = _T,
								Callback = function(v)
									a0.SORaidAutoReady = v == _T
								end,
							})
							bq.addToggleSafe(bF, "SORaidCycle", {
								Text = "Cycle Unlocked Raids",
								Default = _F,
								Callback = function(v)
									a0.SORaidCycle = v == _T
								end,
							})
							bq.addToggleSafe(bF, "SORaidInstaKill", {
								Text = "Raid Insta Kill",
								Default = _F,
								Callback = function(v)
									a0.SORaidInstaKill = v == _T
								end,
							})
							bq.addToggleSafe(bF, "SORaidBossSkills", {
								Text = "Use Skills on Raid Boss",
								Default = _T,
								Callback = function(v)
									a0.SORaidBossSkills = v == _T
								end,
							})
							bq.addToggleSafe(bF, "SORaidBackOff", {
								Text = "Back Off On Low HP",
								Default = _F,
								Callback = function(v)
									a0.SORaidBackOff = v == _T
								end,
							})
							bq.addSliderSafe(bF, "SORaidBackOffAt", {
								Text = "Back Off Under HP %",
								Default = 30,
								Min = 10,
								Max = 75,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									a0.SORaidBackOffAt = _tn(v) or 30
								end,
							})
							bq.addToggleSafe(bF, "SORaidHazardAvoid", {
								Text = "Avoid Raid Hazards",
								Default = _T,
								Callback = function(v)
									a0.SORaidHazardAvoid = v == _T
								end,
							})
							bq.addToggleSafe(bF, "SORaidShopAuto", {
								Text = "Auto Raid Shop",
								Default = _F,
								Callback = function(v)
									a0.SORaidShopAuto = v == _T
								end,
							})
							bq.addToggleSafe(bF, "SORaidHowlerCases", {
								Text = "Auto Open Howler Cases",
								Default = _F,
								Callback = function(v)
									a0.SORaidHowlerCases = v == _T
								end,
							})
							bq.addToggleSafe(bF, "SORaidAutoHop", {
								Text = "Hop On Raid Cooldown",
								Default = _F,
								Callback = function(v)
									a0.SORaidAutoHop = v == _T
								end,
							})
							bq.addToggleSafe(bF, "SOAutoArmWrestle", {
								Text = "Auto Arm Wrestle",
								Default = _F,
								Callback = function(v)
									a0.SOAutoArmWrestle = v == _T
								end,
							})
							bq.addButtonSafe(bF, {
								Text = "Check Raid Cooldowns",
								Callback = function()
									local ok, bG = bz.checkCooldown()
									bq.notify("Raids", _ts(bG or (ok and "Ready" or "On cooldown")), 3)
								end,
							})
							bq.addButtonSafe(bF, {
								Text = "Start / Stop Extended Raid Runner",
								Callback = function()
									bz.toggleAutoRaid(not bq.getFlag("SOAutoRaid", _F))
								end,
							})
						end
						bt.loadStaticBank()
						if bd and bd.MessageReceived and type(bd.MessageReceived.Connect) == "function" then
							bq.trackConn(
								"TextChatEvents",
								bd.MessageReceived:Connect(function(bF)
									if bF and not bF.TextSource and bF.Text then
										local bG = _ts(bF.Text):lower()
										if
											bG:find("howler", 1, _T)
											or bG:find("highway star", 1, _T)
											or bG:find("train raid", 1, _T)
										then
											if bq.getFlag("SOEventNotifier", _F) then
												bq.notify("World Event", _ts(bF.Text), 4)
											end
										end
									end
								end)
							)
						end
						if be and be.Chatted and type(be.Chatted.Connect) == "function" then
							bq.trackConn(
								"LocalChatted",
								be.Chatted:Connect(function(bF)
									if type(bF) == "string" and bF:lower() == "/parrysync" then
										bu.syncCapturedToEntries()
									end
								end)
							)
						end
						_tin(S.StepHooks, {
							name = "CombatRaids_Step",
							fn = function()
								bC.tick()
								bB.recordLastSafe()
								bt.watchLocalTools()
								bs.noDashCooldownStep()
								bs.noStunStep()
								bs.killAuraStep()
								bt.step()
								if bq.getFlag("SOBuilderAutoSync", _T) and bq.getFlag("SOBuilderCapture", _F) then
									bu.syncCapturedToEntries()
								end
								bo.Pilot.step()
								bA.karaokeStep()
								bA.ringsAndLockpickStep()
								bx.step()
								by.step()
							end,
						})
						_tin(S.RenderHooks, {
							name = "CombatRaids_Render",
							fn = function(dt)
								bw.renderStep(dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							bC.stopAll()
							bw.removeSilentHook()
							bs.restoreVisibility()
							bu.clearVisualizers()
							bo.Travel.release()
							bo.Lock.release()
							for bF in _pr(bD.Conns) do
								bq.clearTrackedConn(bF)
							end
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
					if type(aW) ~= "table" then
						return
					end
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S or {}
					local a0 = aW.State or S.State or {}
					local a1 = (type(aZ) == "table" and aZ.GardenTab) or aW.GardenTab
					local a2 = (type(aZ) == "table" and aZ.TravelTab) or aW.TravelTab
					local a3 = aW.Players
					local a4 = aW.ReplicatedStorage
					local a5 = aW.RunService
					local a6 = aW.TweenService
					local a7 = aW.UserInputService
					local a8 = aW.ProximityPromptService
					local a9 = aW.TeleportService
					local a_ = aW.HttpService
					local ba = aW.Lighting
					local bc = aW.VirtualUser
					local bd = aW.VirtualInputManager
					local be = aW.LocalPlayer or (a3 and a3.LocalPlayer)
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Connections = S.Connections or aW.Connections or {}
					aW.GardenTravelExt = aW.GardenTravelExt or {}
					local bf = aW.GardenTravelExt
					bf.Utils = bf.Utils or {}
					bf.World = bf.World or {}
					bf.Physics = bf.Physics or {}
					bf.Garden = bf.Garden or {}
					bf.Gang = bf.Gang or {}
					bf.Travel = bf.Travel or {}
					bf.Huber = bf.Huber or {}
					bf.Vehicles = bf.Vehicles or {}
					bf.Stands = bf.Stands or {}
					bf.Controls = bf.Controls or {}
					bf.Runtime = bf.Runtime
						or {
							Conns = {},
							Tasks = {},
							NotifiedTags = {},
							SetValueBusy = {},
							ActivePlaceTravel = _F,
							TravelSeq = 0,
							LastHoverTick = 0,
						}
					do
						local bh = bf.Utils
						local bi = bf.Runtime
						local function bj(bk)
							if game and type(game.GetService) == "function" then
								local ok, bl = _pc(game.GetService, game, bk)
								if ok then
									return bl
								end
							end
							return nil
						end
						local bk = bj("PathfindingService")
						local bl = bj("CollectionService")
						local bm = bj("Debris")
						bh.PathfindingService = bk
						bh.CollectionService = bl
						bh.DebrisService = bm
						function bh.resolveExec(bn)
							if type(_G) == "table" then
								local bo = _rg(_G, bn)
								if bo ~= nil then
									return bo
								end
								local bq = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
								if type(bq) == "function" then
									local ok, bs = _pc(bq)
									if ok and type(bs) == "table" then
										local bt = _rg(bs, bn)
										if bt ~= nil then
											return bt
										end
									end
								end
							end
							return nil
						end
						function bh.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							if type(tick) == "function" then
								return tick()
							end
							return 0
						end
						function bh.notify(bn, bo, bq, bs)
							if aX and type(aX.Notify) == "function" then
								_pc(function()
									aX:Notify({
										Title = _ts(bn or "STAND OUT"),
										Description = _ts(bo or ""),
										Time = _tn(bq) or 3,
										Type = bs,
									})
								end)
							end
						end
						function bh.notifyOnce(bn, bo, bq, bs, bt)
							local bu = _ts(bn or bo or "notice")
							if bi.NotifiedTags[bu] then
								return
							end
							bi.NotifiedTags[bu] = bh.now()
							bh.notify(bo, bq, bs, bt)
						end
						function bh.safeCall(bn, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							if type(aW.safeCall) == "function" then
								local ok, bo = _pc(aW.safeCall, bn, fn, ...)
								return ok, bo
							end
							return _pc(fn, ...)
						end
						function bh.trackConn(bn, bo)
							if bn ~= nil then
								bh.disconnectConn(bn)
								bi.Conns[bn] = bo
							elseif bo ~= nil then
								_tin(bi.Conns, bo)
							end
							return bo
						end
						function bh.disconnectConn(bn)
							local bo = bi.Conns[bn]
							if bo then
								if
									_tf(bo) == "RBXScriptConnection"
									or (type(bo) == "table" and type(bo.Disconnect) == "function")
								then
									_pc(function()
										bo:Disconnect()
									end)
								end
								bi.Conns[bn] = nil
							end
						end
						function bh.disconnectAll()
							for bn, bo in _pr(bi.Conns) do
								if bo then
									if
										_tf(bo) == "RBXScriptConnection"
										or (type(bo) == "table" and type(bo.Disconnect) == "function")
									then
										_pc(function()
											bo:Disconnect()
										end)
									end
								end
								bi.Conns[bn] = nil
							end
						end
						function bh.waitUntil(bn, bo, bq)
							if type(bn) ~= "function" then
								return _F
							end
							local bs = _mx(0.05, _tn(bo) or 5)
							local bt = _mc(_tn(bq) or 0.08, 0.016, 1)
							local bu = _mx(1, math.ceil(bs / bt) + 4)
							local bw = bh.now()
							local bx = 0
							while not S.Unloaded and (not aX or not aX.Unloaded) and bx < bu do
								bx += 1
								local ok, by = _pc(bn)
								if ok and by then
									return _T, by
								end
								if bh.now() - bw >= bs then
									break
								end
								if type(task) == "table" and type(task.wait) == "function" then
									_tkw(bt)
								else
									break
								end
							end
							return _F, nil
						end
						function bh.safeWait(bn)
							if type(task) == "table" and type(task.wait) == "function" then
								return _tkw(bn)
							end
							return 0
						end
						function bh.safeSpawn(fn, ...)
							if type(fn) ~= "function" then
								return nil
							end
							if type(task) == "table" and type(task.spawn) == "function" then
								return _tks(fn, ...)
							end
							return nil
						end
						function bh.getCharacter()
							if be and be.Character then
								return be.Character
							end
							return nil
						end
						function bh.getRoot(bn)
							local bo = bn or bh.getCharacter()
							if not bo or type(bo.FindFirstChild) ~= "function" then
								return nil
							end
							local bq = bo:FindFirstChild("HumanoidRootPart")
							if bq then
								return bq
							end
							return bo.PrimaryPart
						end
						function bh.getHumanoid(bn)
							local bo = bn or bh.getCharacter()
							if not bo or type(bo.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return bo:FindFirstChildOfClass("Humanoid")
						end
						function bh.isAlive(bn)
							local bo = bn or bh.getCharacter()
							if not bo or not bo.Parent then
								return _F
							end
							local bq = bh.getHumanoid(bo)
							local bs = bh.getRoot(bo)
							if not bq or not bs then
								return _F
							end
							return (_tn(bq.Health) or 0) > 0
						end
						function bh.getFlag(bn, bo)
							if type(a0) == "table" and a0[bn] ~= nil then
								return a0[bn]
							end
							if aX and type(aX.Flags) == "table" and aX.Flags[bn] ~= nil then
								return aX.Flags[bn]
							end
							if aX and type(aX.Options) == "table" and type(aX.Options[bn]) == "table" then
								if aX.Options[bn].Value ~= nil then
									return aX.Options[bn].Value
								end
							end
							if aX and type(aX.Toggles) == "table" and type(aX.Toggles[bn]) == "table" then
								if aX.Toggles[bn].Value ~= nil then
									return aX.Toggles[bn].Value
								end
							end
							return bo
						end
						function bh.getControl(bn)
							if aX and type(aX.Options) == "table" and aX.Options[bn] ~= nil then
								return aX.Options[bn]
							end
							if aX and type(aX.Toggles) == "table" and aX.Toggles[bn] ~= nil then
								return aX.Toggles[bn]
							end
							return nil
						end
						function bh.isControlMissing(bn)
							if not aX then
								return _F
							end
							local bo = type(aX.Options) == "table" and aX.Options[bn] ~= nil
							local bq = type(aX.Toggles) == "table" and aX.Toggles[bn] ~= nil
							return (not bo) and not bq
						end
						function bh.safeSetValue(bn, bo)
							if bi.SetValueBusy[bn] then
								return _F
							end
							local bq = bh.getControl(bn)
							if type(bq) == "table" and type(bq.SetValue) == "function" then
								if bq.Value ~= bo then
									bi.SetValueBusy[bn] = _T
									_pc(bq.SetValue, bq, bo)
									bi.SetValueBusy[bn] = nil
									return _T
								end
							end
							return _F
						end
						function bh.hookControlChanged(bn, fn)
							if type(fn) ~= "function" then
								return
							end
							local bo = bh.getControl(bn)
							if type(bo) == "table" and type(bo.OnChanged) == "function" then
								bo:OnChanged(fn)
							end
						end
						function bh.findOrAddGroupbox(bn, bo, bq)
							if not bn then
								return nil
							end
							if type(bn.Groupboxes) == "table" then
								for _, gb in _ip(bn.Groupboxes) do
									if type(gb) == "table" and gb.Name == bo then
										return gb
									end
								end
							end
							if type(bn.AddGroupbox) == "function" then
								return bn:AddGroupbox(bo, bq)
							end
							return nil
						end
						function bh.attachToggle(bn, bo, bq)
							if not bn or not bo then
								return nil
							end
							bq = bq or {}
							if a0[bo] == nil and bq.Default ~= nil then
								a0[bo] = bq.Default
							end
							if bh.isControlMissing(bo) and type(bn.AddToggle) == "function" then
								return bn:AddToggle(bo, bq)
							end
							if type(bq.Callback) == "function" then
								bh.hookControlChanged(bo, bq.Callback)
							end
							return bh.getControl(bo)
						end
						function bh.attachSlider(bn, bo, bq)
							if not bn or not bo then
								return nil
							end
							bq = bq or {}
							if a0[bo] == nil and bq.Default ~= nil then
								a0[bo] = bq.Default
							end
							if bh.isControlMissing(bo) and type(bn.AddSlider) == "function" then
								return bn:AddSlider(bo, bq)
							end
							if type(bq.Callback) == "function" then
								bh.hookControlChanged(bo, bq.Callback)
							end
							return bh.getControl(bo)
						end
						function bh.attachDropdown(bn, bo, bq)
							if not bn or not bo then
								return nil
							end
							bq = bq or {}
							if a0[bo] == nil and bq.Default ~= nil then
								a0[bo] = bq.Default
							end
							if bh.isControlMissing(bo) and type(bn.AddDropdown) == "function" then
								return bn:AddDropdown(bo, bq)
							end
							if type(bq.Callback) == "function" then
								bh.hookControlChanged(bo, bq.Callback)
							end
							return bh.getControl(bo)
						end
						function bh.attachInput(bn, bo, bq)
							if not bn or not bo then
								return nil
							end
							bq = bq or {}
							if a0[bo] == nil and bq.Default ~= nil then
								a0[bo] = bq.Default
							end
							if bh.isControlMissing(bo) and type(bn.AddInput) == "function" then
								return bn:AddInput(bo, bq)
							end
							if type(bq.Callback) == "function" then
								bh.hookControlChanged(bo, bq.Callback)
							end
							return bh.getControl(bo)
						end
						function bh.attachButton(bn, bo)
							if not bn or type(bn.AddButton) ~= "function" then
								return nil
							end
							return bn:AddButton(bo)
						end
						function bh.attachLabel(bn, bo, bq)
							if not bn or type(bn.AddLabel) ~= "function" then
								return nil
							end
							return bn:AddLabel(bo, bq)
						end
						function bh.findRemote(bn)
							if type(aW.findRemote) == "function" then
								local r = aW.findRemote(bn)
								if r then
									return r
								end
							end
							if not a4 or type(a4.FindFirstChild) ~= "function" then
								return nil
							end
							local bo = a4:FindFirstChild("Remotes")
							if bo and type(bo.FindFirstChild) == "function" then
								local bq = bo:FindFirstChild(bn, _T)
								if bq then
									return bq
								end
							end
							if type(a4.GetDescendants) == "function" then
								for _, bq in _ip(a4:GetDescendants()) do
									if bq.Name == bn and (bq:IsA("RemoteEvent") or bq:IsA("RemoteFunction")) then
										return bq
									end
								end
							end
							return nil
						end
						function bh.fireRemote(bn, ...)
							local bo = bh.findRemote(bn)
							if not bo then
								bh.notifyOnce(
									"rem_" .. _ts(bn),
									"Remote Unavailable",
									"Live remote '" .. _ts(bn) .. "' not loaded",
									3,
									"Info"
								)
								return _F, nil
							end
							local bq = table.pack(...)
							if bo:IsA("RemoteEvent") then
								local ok, bs = _pc(function()
									bo:FireServer(table.unpack(bq, 1, bq.n))
								end)
								if not ok then
									bh.notifyOnce("rem_err_" .. _ts(bn), "Remote Error", _ts(bs), 3, "Error")
								end
								return ok, nil
							elseif bo:IsA("RemoteFunction") then
								local ok, bs = _pc(function()
									return bo:InvokeServer(table.unpack(bq, 1, bq.n))
								end)
								if not ok then
									bh.notifyOnce("rem_err_" .. _ts(bn), "Remote Error", _ts(bs), 3, "Error")
								end
								return ok, bs
							end
							return _F, nil
						end
						function bh.invokeRemote(bn, ...)
							local bo = bh.findRemote(bn)
							if not bo then
								bh.notifyOnce(
									"rem_" .. _ts(bn),
									"Remote Unavailable",
									"Live remote '" .. _ts(bn) .. "' not loaded",
									3,
									"Info"
								)
								return _F, nil
							end
							local bq = table.pack(...)
							if bo:IsA("RemoteFunction") then
								return _pc(function()
									return bo:InvokeServer(table.unpack(bq, 1, bq.n))
								end)
							elseif bo:IsA("RemoteEvent") then
								local ok = _pc(function()
									bo:FireServer(table.unpack(bq, 1, bq.n))
								end)
								return ok, nil
							end
							return _F, nil
						end
						function bh.ensureFolders()
							local bn = bh.resolveExec("isfolder")
							local bo = bh.resolveExec("makefolder")
							if type(bn) ~= "function" or type(bo) ~= "function" then
								return _F
							end
							for _, bq in _ip({ "KatalystHub", "KatalystHub/StandOut" }) do
								local ok, bs = _pc(bn, bq)
								if ok and not bs then
									_pc(bo, bq)
								end
							end
							return _T
						end
						function bh.saveJson(bn, bo)
							local bq = bh.resolveExec("writefile")
							if type(bq) ~= "function" or not a_ then
								return _F
							end
							bh.ensureFolders()
							local bs, bt = _pc(a_.JSONEncode, a_, bo)
							if not bs or type(bt) ~= "string" then
								return _F
							end
							local bu = _pc(bq, "KatalystHub/StandOut/" .. _ts(bn), bt)
							return bu
						end
						function bh.loadJson(bn)
							local bo = bh.resolveExec("isfile")
							local bq = bh.resolveExec("readfile")
							if type(bo) ~= "function" or type(bq) ~= "function" or not a_ then
								return nil
							end
							local bs = "KatalystHub/StandOut/" .. _ts(bn)
							local bt, bu = _pc(bo, bs)
							if not bt or not bu then
								return nil
							end
							local bw, bx = _pc(bq, bs)
							if not bw or type(bx) ~= "string" then
								return nil
							end
							local by, bz = _pc(a_.JSONDecode, a_, bx)
							if by and type(bz) == "table" then
								return bz
							end
							return nil
						end
						function bh.formatDuration(bn)
							local s = _mx(0, _mf(_tn(bn) or 0))
							if s >= 3600 then
								return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
							end
							if s >= 60 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%ds", s)
						end
						function bh.formatCommas(bn)
							local n = _mf(_tn(bn) or 0)
							local bo = _ts(n)
							local bq = bo
							local k = 0
							while k < 12 do
								k += 1
								local bs, bt = _sgs(bq, "^(-?%d+)(%d%d%d)", "%1,%2")
								bq = bs
								if bt == 0 then
									break
								end
							end
							return bq
						end
						function bh.setMainStatus(bn)
							if aX and type(aX.SetStatus) == "function" then
								_pc(aX.SetStatus, aX, _ts(bn or "Idle"))
							end
							if type(aW.setStatus) == "function" then
								_pc(aW.setStatus, bn)
							end
						end
					end
					do
						local bh = bf.Utils
						local bi = bf.World
						bi.DisabledKillbricks = bi.DisabledKillbricks or {}
						bi.ActiveHoverLock = nil
						bi.KillbrickScanCooldown = 0
						function bi.getGameFolder()
							if not workspace or type(workspace.FindFirstChild) ~= "function" then
								return nil
							end
							return workspace:FindFirstChild("Game")
						end
						function bi.posOf(bj)
							if bj == nil then
								return nil
							end
							local t = _tf(bj)
							if t == "Vector3" then
								return bj
							elseif t == "CFrame" then
								return bj.Position
							elseif t == "Instance" then
								if bj:IsA("BasePart") then
									return bj.Position
								elseif bj:IsA("Attachment") then
									return bj.WorldPosition
								elseif bj:IsA("ProximityPrompt") or bj:IsA("ClickDetector") then
									return bi.posOf(bj.Parent)
								elseif bj:IsA("Model") then
									local bk = type(bj.FindFirstChild) == "function"
										and bj:FindFirstChild("HumanoidRootPart")
									if bk and bk:IsA("BasePart") then
										return bk.Position
									end
									if bj.PrimaryPart then
										return bj.PrimaryPart.Position
									end
									if type(bj.GetPivot) == "function" then
										local ok, bl = _pc(bj.GetPivot, bj)
										if ok and bl and bl.Position then
											return bl.Position
										end
									end
								end
							elseif type(bj) == "table" and bj.Position then
								return bj.Position
							end
							return nil
						end
						function bi.cframeOf(bj)
							if bj == nil then
								return nil
							end
							local t = _tf(bj)
							if t == "CFrame" then
								return bj
							elseif t == "Vector3" then
								return _cf(bj)
							elseif t == "Instance" then
								if bj:IsA("BasePart") then
									return bj.CFrame
								elseif bj:IsA("Attachment") then
									return _cf(bj.WorldPosition)
								elseif bj:IsA("ProximityPrompt") or bj:IsA("ClickDetector") then
									return bi.cframeOf(bj.Parent)
								elseif bj:IsA("Model") then
									local bk = type(bj.FindFirstChild) == "function"
										and bj:FindFirstChild("HumanoidRootPart")
									if bk and bk:IsA("BasePart") then
										return bk.CFrame
									end
									if bj.PrimaryPart then
										return bj.PrimaryPart.CFrame
									end
									if type(bj.GetPivot) == "function" then
										local ok, bl = _pc(bj.GetPivot, bj)
										if ok and bl then
											return bl
										end
									end
								end
							elseif type(bj) == "table" and bj.Position then
								return _cf(bj.Position)
							end
							return nil
						end
						function bi.buildFloorExcludeList()
							local bj = {}
							local bk = bh.getCharacter()
							if bk then
								_tin(bj, bk)
							end
							local bl = bi.getGameFolder()
							if bl and type(bl.FindFirstChild) == "function" then
								for _, bm in _ip({ "Players", "Stands", "NPCs", "Vehicles", "WorldEventDrops" }) do
									local bn = bl:FindFirstChild(bm)
									if bn then
										_tin(bj, bn)
									end
								end
							end
							return bj
						end
						function bi.isFloorStandable(bj)
							if not bj or _tf(bj) ~= "Instance" then
								return _F
							end
							if not bj:IsA("BasePart") then
								return _F
							end
							if bj.CanCollide == _F then
								return _F
							end
							local bk = _ts(bj.Name or ""):lower()
							if bk:find("kill", 1, _T) or bk:find("void", 1, _T) or bk:find("water", 1, _T) then
								return _F
							end
							return _T
						end
						function bi.groundHeightAt(bj, bk)
							if not bj or not workspace or type(workspace.Raycast) ~= "function" then
								return nil
							end
							local bl = _tn(bk) or 140
							local bm = _vn(bj.X, bj.Y + 6, bj.Z)
							local bn = _vn(0, -_mx(12, bl), 0)
							local bo = _RP.new()
							bo.FilterType = Enum.RaycastFilterType.Exclude
							bo.FilterDescendantsInstances = bi.buildFloorExcludeList()
							bo.RespectCanCollide = _T
							local ok, bq = _pc(workspace.Raycast, workspace, bm, bn, bo)
							if ok and bq and bq.Position then
								return bq.Position.Y, bq.Instance
							end
							return nil, nil
						end
						function bi.safeFloor(bj, bk)
							if not bj then
								return nil
							end
							local bl = 60
							if bk then
								bl = _mc(bj.Y - bk + 4, 10, 120)
							end
							local bm, bn = bi.groundHeightAt(bj, bl)
							if bm and (not bk or bm >= bk) then
								return bm, bn
							end
							return nil, nil
						end
						function bi.isPointAboveFloor(bj, bk)
							if not bj then
								return _F, nil
							end
							local bl = bk and (bk - 8) or nil
							local bm = bi.safeFloor(bj, bl)
							if bm ~= nil then
								return bj.Y >= (bm + 1), bm
							end
							return _F, nil
						end
						function bi.findSafeGroundAround(bj, bk, bl)
							if not bj then
								return nil
							end
							local bm = bk or bj.Y
							local r = _tn(bl) or 12
							local bn = {
								_vn(0, 0, 0),
								_vn(r, 0, 0),
								_vn(-r, 0, 0),
								_vn(0, 0, r),
								_vn(0, 0, -r),
								_vn(r * 0.7, 0, r * 0.7),
								_vn(-r * 0.7, 0, -r * 0.7),
							}
							for _, bo in _ip(bn) do
								local bq = _vn(bj.X + bo.X, bm + 6, bj.Z + bo.Z)
								local gy, bs = bi.groundHeightAt(bq, 60)
								if gy and _ma(gy - bm) <= 18 and (not bs or bi.isFloorStandable(bs)) then
									return _vn(bq.X, gy + 3, bq.Z)
								end
							end
							return nil
						end
						function bi.snapToCFrame(cf)
							local bj = bh.getRoot()
							if not bj or not cf then
								return _F
							end
							bj.AssemblyLinearVelocity = _V3.zero
							if bj.AssemblyAngularVelocity ~= nil then
								bj.AssemblyAngularVelocity = _V3.zero
							end
							bj.CFrame = cf
							return _T
						end
						function bi.tweenTo(bj, bk)
							local bl = bh.getRoot()
							local cf = bi.cframeOf(bj)
							if not bl or not cf then
								return _F
							end
							if bh.getFlag("SOUnderground", _F) then
								cf = _cf(cf.Position + _vn(0, -6.5, 0))
							end
							local bm = (bl.Position - cf.Position).Magnitude
							if bm <= 32 or not a6 or type(a6.Create) ~= "function" then
								return bi.snapToCFrame(cf)
							end
							local bn = _mc(_tn(bk) or _tn(bh.getFlag("SOTravelSpeed", 250)) or 250, 40, 600)
							local bo = _mc(bm / bn, 0.08, 4.5)
							local ok, tw = _pc(a6.Create, a6, bl, _tw(bo, Enum.EasingStyle.Linear), { CFrame = cf })
							if not ok or not tw then
								return bi.snapToCFrame(cf)
							end
							_pc(function()
								tw:Play()
							end)
							if tw.Completed and type(tw.Completed.Wait) == "function" then
								_pc(function()
									tw.Completed:Wait()
								end)
							end
							return _T
						end
						function bi.walkTo(bj, bk)
							local bl = bh.getRoot()
							local bm = bh.getHumanoid()
							local bn = bi.posOf(bj)
							if not bl or not bm or not bn then
								return _F
							end
							local bo = (bl.Position - bn).Magnitude
							if bo <= 6 then
								return _T
							end
							local bq = bh.PathfindingService
							if bq and type(bq.CreatePath) == "function" then
								local bs, bt = _pc(function()
									return bq:CreatePath({ AgentRadius = 2.2, AgentHeight = 5, AgentCanJump = _T })
								end)
								if bs and bt and type(bt.ComputeAsync) == "function" then
									_pc(function()
										bt:ComputeAsync(bl.Position, bn)
									end)
									local bu = type(bt.GetWaypoints) == "function" and bt:GetWaypoints() or {}
									if type(bu) == "table" and #bu > 0 then
										local bw = _mn(#bu, 32)
										local bx = 0
										for i = 1, bw do
											if S.Unloaded then
												return _F
											end
											bx += 1
											local wp = bu[i]
											if wp and wp.Position then
												if wp.Action == Enum.PathWaypointAction.Jump then
													bm.Jump = _T
												end
												bm:MoveTo(wp.Position)
												local by = bh.waitUntil(function()
													local r = bh.getRoot()
													return (not r) or ((r.Position - wp.Position).Magnitude <= 5)
												end, 2.0, 0.06)
												if not by then
													break
												end
											end
										end
									end
								end
							end
							local bs = bh.getRoot()
							if bs and (bs.Position - bn).Magnitude <= 10 then
								return _T
							end
							bm:MoveTo(bn)
							local bt = bh.waitUntil(function()
								local r = bh.getRoot()
								return r ~= nil and (r.Position - bn).Magnitude <= 7
							end, _mc(_tn(bk) or 6, 0.5, 12), 0.1)
							return bt
						end
						function bi.smartTravelTo(bj, bk)
							bk = bk or {}
							local cf = bi.cframeOf(bj)
							if not cf then
								return _F
							end
							local bl = bi.groundHeightAt(cf.Position, 45)
							if bl and not bk.exactY then
								cf = _cf(cf.Position.X, bl + 3, cf.Position.Z)
							end
							local bm = bk.forceWalk or bh.getFlag("SOWalkAll", _F)
							if bm then
								local bn = bi.walkTo(cf.Position, bk.walkTimeout or 6)
								if bn then
									return _T
								end
							end
							return bi.tweenTo(cf, bk.speed)
						end
						function bi.usePrompt(bj, bk)
							if not bj or _tf(bj) ~= "Instance" or not bj:IsA("ProximityPrompt") then
								return _F
							end
							if not bj.Enabled then
								return _F
							end
							local bl = bh.resolveExec("fireproximityprompt")
							if type(bl) == "function" then
								local ok = _pc(bl, bj)
								if ok then
									return _T
								end
							end
							if type(bj.InputHoldBegin) == "function" and type(bj.InputHoldEnd) == "function" then
								_pc(function()
									bj:InputHoldBegin()
								end)
								local bm = _mc((_tn(bj.HoldDuration) or 0) + (_tn(bk) or 0.15), 0.02, 2.5)
								bh.safeWait(bm)
								_pc(function()
									bj:InputHoldEnd()
								end)
								return _T
							end
							return _F
						end
						function bi.useClickDetector(bj)
							if not bj or _tf(bj) ~= "Instance" then
								return _F
							end
							local cd = bj:IsA("ClickDetector") and bj
								or (
									type(bj.FindFirstChildWhichIsA) == "function"
									and bj:FindFirstChildWhichIsA("ClickDetector", _T)
								)
							if not cd then
								return _F
							end
							local bk = bh.resolveExec("fireclickdetector")
							if type(bk) == "function" then
								local ok = _pc(bk, cd)
								if ok then
									return _T
								end
							end
							local bl = bh.resolveExec("getconnections")
							if type(bl) == "function" and cd.MouseClick then
								local bm, bn = _pc(bl, cd.MouseClick)
								if bm and type(bn) == "table" then
									local bo = _F
									for _, bq in _ip(bn) do
										if bq and type(bq.Function) == "function" then
											_pc(bq.Function, be)
											bo = _T
										end
									end
									if bo then
										return _T
									end
								end
							end
							return _F
						end
						function bi.touchPart(bj)
							local bk = bh.getRoot()
							if not bk or not bj or _tf(bj) ~= "Instance" then
								return _F
							end
							local bl = bj:IsA("BasePart") and bj
								or (
									type(bj.FindFirstChildWhichIsA) == "function"
									and bj:FindFirstChildWhichIsA("BasePart", _T)
								)
							if not bl then
								return _F
							end
							local bm = bh.resolveExec("firetouchinterest")
							if type(bm) == "function" then
								_pc(bm, bk, bl, 0)
								bh.safeWait(0.02)
								_pc(bm, bk, bl, 1)
								return _T
							end
							return _F
						end
						function bi.findNearestPrompt(bj)
							local bk = bh.getRoot()
							if not bk or not workspace or type(workspace.GetDescendants) ~= "function" then
								return nil, math.huge
							end
							local bl = _tn(bj) or 45
							local bm, bn = nil, bl
							for _, bo in _ip(workspace:GetDescendants()) do
								if bo:IsA("ProximityPrompt") and bo.Enabled and bo.Parent then
									local p = bi.posOf(bo.Parent)
									if p then
										local d = (p - bk.Position).Magnitude
										if d <= bn then
											bn = d
											bm = bo
										end
									end
								end
							end
							return bm, bn
						end
						function bi.findNearestClickDetector(bj)
							local bk = bh.getRoot()
							if not bk or not workspace or type(workspace.GetDescendants) ~= "function" then
								return nil, math.huge
							end
							local bl = _tn(bj) or 45
							local bm, bn = nil, bl
							for _, bo in _ip(workspace:GetDescendants()) do
								if bo:IsA("ClickDetector") and bo.Parent then
									local p = bi.posOf(bo.Parent)
									if p then
										local d = (p - bk.Position).Magnitude
										if d <= bn then
											bn = d
											bm = bo
										end
									end
								end
							end
							return bm, bn
						end
						function bi.findNearestTouchItem(bj)
							local bk = bh.getRoot()
							if not bk or not workspace or type(workspace.GetDescendants) ~= "function" then
								return nil, math.huge
							end
							local bl = _tn(bj) or 45
							local bm, bn = nil, bl
							for _, bo in _ip(workspace:GetDescendants()) do
								if bo:IsA("TouchTransmitter") and bo.Parent and bo.Parent:IsA("BasePart") then
									local n = _ts(bo.Parent.Name or ""):lower()
									if not n:find("kill", 1, _T) and not n:find("hazard", 1, _T) then
										local d = (bo.Parent.Position - bk.Position).Magnitude
										if d <= bn then
											bn = d
											bm = bo.Parent
										end
									end
								end
							end
							return bm, bn
						end
						function bi.isHazardPart(bj)
							if not bj or _tf(bj) ~= "Instance" or not bj:IsA("BasePart") then
								return _F
							end
							local bk = _ts(bj.Name or ""):lower()
							if
								bk:find("kill", 1, _T)
								or bk:find("hazard", 1, _T)
								or bk:find("trap", 1, _T)
								or bk:find("lava", 1, _T)
								or bk:find("laser", 1, _T)
								or bk:find("spike", 1, _T)
							then
								return _T
							end
							if
								type(bj.GetAttribute) == "function"
								and (bj:GetAttribute("KillBrick") or bj:GetAttribute("Hazard"))
							then
								return _T
							end
							return _F
						end
						function bi.setKillbricksDisabled(bj)
							a0.SONoKillbricks = bj and _T or _F
							if not bj then
								for bk, bl in _pr(bi.DisabledKillbricks) do
									if bk and bk.Parent then
										_pc(function()
											bk.CanTouch = bl.CanTouch
										end)
									end
									if type(bl.Conns) == "table" then
										for _, bm in _ip(bl.Conns) do
											if bm and type(bm.Enable) == "function" then
												_pc(bm.Enable, bm)
											end
										end
									end
									bi.DisabledKillbricks[bk] = nil
								end
								return 0
							end
							if not workspace or type(workspace.GetDescendants) ~= "function" then
								return 0
							end
							local bk = bh.resolveExec("getconnections")
							local bl = 0
							for _, bm in _ip(workspace:GetDescendants()) do
								if bm:IsA("BasePart") and bi.isHazardPart(bm) and not bi.DisabledKillbricks[bm] then
									local bn = {}
									if type(bk) == "function" and bm.Touched then
										local bo, bq = _pc(bk, bm.Touched)
										if bo and type(bq) == "table" then
											for _, c in _ip(bq) do
												if c and type(c.Disable) == "function" then
													_pc(c.Disable, c)
													_tin(bn, c)
												end
											end
										end
									end
									bi.DisabledKillbricks[bm] = { CanTouch = bm.CanTouch, Conns = bn }
									_pc(function()
										bm.CanTouch = _F
									end)
									bl += 1
								end
							end
							return bl
						end
						function bi.lockSpot(cf, bj)
							bi.ActiveHoverLock = { CFrame = cf, Range = _tn(bj) or 9, UpdatedAt = bh.now() }
						end
						function bi.clearSpotLock()
							bi.ActiveHoverLock = nil
						end
						function bi.stepSpotLock()
							local bj = bi.ActiveHoverLock
							if not bj or not bj.CFrame then
								return
							end
							local bk = bh.getRoot()
							local bl = bh.getHumanoid()
							if not bk or not bl or (_tn(bl.Health) or 0) <= 0 or bl.SeatPart then
								bi.ActiveHoverLock = nil
								return
							end
							local bm = bk.Position - bj.CFrame.Position
							if (bm.X * bm.X + bm.Z * bm.Z) > (bj.Range or 9) or bm.Y > 4 then
								bi.ActiveHoverLock = nil
								return
							end
							bk.AssemblyLinearVelocity = _V3.zero
							if bk.AssemblyAngularVelocity ~= nil then
								bk.AssemblyAngularVelocity = _V3.zero
							end
							bk.CFrame = bj.CFrame
						end
					end
					do
						local bh = bf.Utils
						local bi = bf.World
						local bj = bf.Physics
						bj.SavedDestroyHeight = nil
						bj.LastSafeCFrame = nil
						bj.LastRetreatAt = 0
						bj.FreecamActive = _F
						bj.FreecamCFrame = nil
						bj.SavedCameraType = nil
						bj.SavedMinZoom = nil
						bj.OriginalWalkSpeed = 16
						bj.SpinAngle = 0
						bj.HookedHumanoid = nil
						bj.LastJumpTick = 0
						function bj.hookHumanoid(bk)
							if not bk or bj.HookedHumanoid == bk then
								return
							end
							bj.HookedHumanoid = bk
							bh.disconnectConn("PhysicsHumState")
							if bk.StateChanged and type(bk.StateChanged.Connect) == "function" then
								bh.trackConn(
									"PhysicsHumState",
									bk.StateChanged:Connect(function(_, bl)
										if S.Unloaded then
											return
										end
										if bh.getFlag("SOJumpUnlock", _F) then
											_pc(function()
												bk:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
												bk:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
												bk:SetStateEnabled(Enum.HumanoidStateType.Running, _T)
											end)
										end
										if bh.getFlag("SONoRagdoll", _F) and not bh.getFlag("SOFly", _F) then
											if
												bl == Enum.HumanoidStateType.Ragdoll
												or bl == Enum.HumanoidStateType.FallingDown
												or bl == Enum.HumanoidStateType.PlatformStanding
											then
												_pc(function()
													bk.PlatformStand = _F
													bk:ChangeState(Enum.HumanoidStateType.Running)
												end)
											end
										end
									end)
								)
							end
						end
						function bj.applyJumpUnlock(bk)
							if not bk then
								return
							end
							_pc(function()
								bk:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
								bk:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
								bk:SetStateEnabled(Enum.HumanoidStateType.Running, _T)
								if bk.UseJumpPower then
									if (_tn(bk.JumpPower) or 0) <= 0 then
										bk.JumpPower = 50
									end
								else
									if (_tn(bk.JumpHeight) or 0) <= 0 then
										bk.JumpHeight = 7.2
									end
								end
							end)
						end
						function bj.stepBunnyHop(bk)
							if not bk or (_tn(bk.Health) or 0) <= 0 then
								return
							end
							if bk.SeatPart then
								return
							end
							if
								bk.FloorMaterial ~= Enum.Material.Air
								and bk.MoveDirection
								and bk.MoveDirection.Magnitude > 0.05
							then
								local bl = bh.now()
								if bl - bj.LastJumpTick >= 0.14 then
									bj.LastJumpTick = bl
									bk.Jump = _T
								end
							end
						end
						function bj.stepSpeed(bk)
							if not bk then
								return
							end
							local bl = bh.getFlag("SOSpeedhack", _F)
							if bl then
								local bm = _mc(_tn(bh.getFlag("SOWalkSpeed", 48)) or 48, 0, 500)
								if bk.WalkSpeed ~= bm then
									bk.WalkSpeed = bm
								end
							end
						end
						function bj.stepFreeze(bk)
							if not bk then
								return
							end
							if bh.getFlag("SOFreeze", _F) then
								if not bk.Anchored then
									bk.Anchored = _T
								end
							end
						end
						function bj.setFreeze(bk)
							a0.SOFreeze = bk and _T or _F
							local bl = bh.getRoot()
							if bl then
								bl.Anchored = a0.SOFreeze
							end
						end
						function bj.stepNoRagdoll(bk)
							if not bk then
								return
							end
							if bh.getFlag("SONoRagdoll", _F) and not bh.getFlag("SOFly", _F) then
								if bk.PlatformStand then
									bk.PlatformStand = _F
								end
							end
						end
						function bj.stepNoDashCooldown(bk)
							if not bk or not bh.getFlag("SONoDashCooldown", _F) then
								return
							end
							if type(bk.GetAttribute) == "function" and type(bk.SetAttribute) == "function" then
								if not bk:GetAttribute("Dashing") then
									if bk:GetAttribute("DashCooldown") then
										_pc(bk.SetAttribute, bk, "DashCooldown", _F)
									end
									if bk:GetAttribute("GlobalDashCD") then
										_pc(bk.SetAttribute, bk, "GlobalDashCD", _F)
									end
								end
							end
						end
						function bj.stepAntiFling()
							if not bh.getFlag("SOAntiFling", _F) then
								return
							end
							local bk = bh.getRoot()
							if bk then
								local bl = bk.AssemblyLinearVelocity
								if bl and bl.Magnitude > 260 and not bh.getFlag("SOFly", _F) then
									bk.AssemblyLinearVelocity =
										_vn(_mc(bl.X, -120, 120), _mc(bl.Y, -120, 120), _mc(bl.Z, -120, 120))
								end
								if bk.AssemblyAngularVelocity and bk.AssemblyAngularVelocity.Magnitude > 45 then
									bk.AssemblyAngularVelocity = _V3.zero
								end
							end
							if a3 and type(a3.GetPlayers) == "function" then
								for _, bl in _ip(a3:GetPlayers()) do
									if bl ~= be and bl.Character then
										for _, bm in _ip(bl.Character:GetDescendants()) do
											if bm:IsA("BasePart") then
												local bn = bm.AssemblyLinearVelocity
												local bo = bm.AssemblyAngularVelocity
												if (bn and bn.Magnitude > 140) or (bo and bo.Magnitude > 35) then
													_pc(function()
														bm.CanCollide = _F
														bm.AssemblyLinearVelocity = _V3.zero
														if bm.AssemblyAngularVelocity ~= nil then
															bm.AssemblyAngularVelocity = _V3.zero
														end
													end)
												end
											end
										end
									end
								end
							end
						end
						function bj.setAntiVoid(bk)
							a0.SOAntiVoid = bk and _T or _F
							if bk then
								if bj.SavedDestroyHeight == nil and workspace then
									bj.SavedDestroyHeight = workspace.FallenPartsDestroyHeight
									_pc(function()
										workspace.FallenPartsDestroyHeight = -1e9
									end)
								end
								local bl = bh.getRoot()
								if bl then
									bj.LastSafeCFrame = bl.CFrame
								end
							else
								if bj.SavedDestroyHeight ~= nil and workspace then
									local bl = bj.SavedDestroyHeight
									_pc(function()
										workspace.FallenPartsDestroyHeight = bl
									end)
									bj.SavedDestroyHeight = nil
								end
							end
						end
						function bj.stepAntiVoid(bk, bl)
							if not bh.getFlag("SOAntiVoid", _F) or not bk or not bl then
								return
							end
							if (_tn(bl.Health) or 0) <= 0 then
								return
							end
							if bj.SavedDestroyHeight == nil and workspace then
								bj.SavedDestroyHeight = workspace.FallenPartsDestroyHeight
								_pc(function()
									workspace.FallenPartsDestroyHeight = -1e9
								end)
							end
							local bm = (bj.SavedDestroyHeight or -500) + 50
							if bl.FloorMaterial ~= Enum.Material.Air and bk.Position.Y > bm then
								bj.LastSafeCFrame = bk.CFrame
							elseif bk.Position.Y < bm then
								local bn = bj.LastSafeCFrame
								if not bn then
									local bo = bi.findSafeGroundAround(_vn(0, 40, 0), 20, 24)
									if bo then
										bn = _cf(bo)
									end
								end
								if bn then
									bi.snapToCFrame(bn)
								end
							end
						end
						function bj.stepAutoRetreat(bk, bl)
							if not bh.getFlag("SOAutoRetreat", _F) or not bk or not bl then
								return
							end
							local bm = _tn(bl.MaxHealth) or 100
							if bm <= 0 then
								return
							end
							local bn = ((_tn(bl.Health) or 0) / bm) * 100
							local bo = _mc(_tn(bh.getFlag("SORetreatAt", 25)) or 25, 1, 95)
							if bn > 0 and bn <= bo then
								local bq = bh.now()
								if bq - bj.LastRetreatAt < 2.5 then
									return
								end
								bj.LastRetreatAt = bq
								local bs = a0.RetreatPos
								if not bs then
									local bt =
										bi.findSafeGroundAround(bk.Position + _vn(0, 60, 0), bk.Position.Y + 40, 20)
									bs = bt and _cf(bt) or (bk.CFrame + _vn(0, 85, 0))
								end
								bi.snapToCFrame(bs)
								bh.notifyOnce(
									"retreat_hit",
									"Auto Retreat",
									"Health low, retreating to safe spot",
									2.5,
									"Info"
								)
							end
						end
						function bj.setFreecam(bk)
							a0.SOFreecam = bk and _T or _F
							local bl = workspace and workspace.CurrentCamera
							local bm = bh.getHumanoid()
							if bk then
								if bl then
									if bj.SavedCameraType == nil then
										bj.SavedCameraType = bl.CameraType
									end
									bj.FreecamCFrame = bl.CFrame
									bl.CameraType = Enum.CameraType.Scriptable
								end
								bj.FreecamActive = _T
								if bm then
									bm.WalkSpeed = 0
								end
							else
								bj.FreecamActive = _F
								if bl and bj.SavedCameraType ~= nil then
									bl.CameraType = bj.SavedCameraType
									bj.SavedCameraType = nil
								elseif bl then
									bl.CameraType = Enum.CameraType.Custom
								end
								bj.FreecamCFrame = nil
								if bm and not bh.getFlag("SOSpeedhack", _F) then
									bm.WalkSpeed = bj.OriginalWalkSpeed
								end
							end
						end
						function bj.stepFreecam(dt)
							if not bj.FreecamActive or not bh.getFlag("SOFreecam", _F) then
								return
							end
							local bk = workspace and workspace.CurrentCamera
							if not bk or not a7 then
								return
							end
							local bl = bj.FreecamCFrame or bk.CFrame
							local bm = _V3.zero
							if a7:IsKeyDown(Enum.KeyCode.W) then
								bm += bl.LookVector
							end
							if a7:IsKeyDown(Enum.KeyCode.S) then
								bm -= bl.LookVector
							end
							if a7:IsKeyDown(Enum.KeyCode.D) then
								bm += bl.RightVector
							end
							if a7:IsKeyDown(Enum.KeyCode.A) then
								bm -= bl.RightVector
							end
							if a7:IsKeyDown(Enum.KeyCode.Space) or a7:IsKeyDown(Enum.KeyCode.E) then
								bm += _vn(0, 1, 0)
							end
							if a7:IsKeyDown(Enum.KeyCode.LeftShift) or a7:IsKeyDown(Enum.KeyCode.Q) then
								bm -= _vn(0, 1, 0)
							end
							local bn = _mc(_tn(bh.getFlag("SOFreecamSpeed", 80)) or 80, 10, 400)
							local bo = _mc(_tn(dt) or 0.016, 0.001, 0.1)
							local bq = bl.Position
							if bm.Magnitude > 0.001 then
								bq = bq + bm.Unit * (bn * bo)
							end
							local bs = _cf(bq)
							bj.FreecamCFrame = bs
							bk.CameraType = Enum.CameraType.Scriptable
							bk.CFrame = bs
						end
						function bj.stepSpin(dt, bk)
							if not bh.getFlag("SOSpinbot", _F) or not bk then
								return
							end
							local bl = bh.getHumanoid()
							if bl and bl.SeatPart then
								return
							end
							local bm = _mc(_tn(bh.getFlag("SOSpinSpeed", 20)) or 20, 1, 80)
							local bn = _mr(bm * 2) * _mc((_tn(dt) or 0.016) * 60, 0.25, 3)
							bj.SpinAngle = (bj.SpinAngle + bn) % (math.pi * 2)
							bk.CFrame = bk.CFrame * _ca(0, bn, 0)
						end
						function bj.stepFlyCFrame(dt, bk, bl)
							if not bh.getFlag("SOFly", _F) or bh.getFlag("SOFlyMode", "BodyVelocity") ~= "CFrame" then
								return
							end
							if not bk or not bl or bl.SeatPart then
								return
							end
							local bm = workspace and workspace.CurrentCamera
							if not bm or not a7 then
								return
							end
							local bn = _V3.zero
							if a7:IsKeyDown(Enum.KeyCode.W) then
								bn += bm.CFrame.LookVector
							end
							if a7:IsKeyDown(Enum.KeyCode.S) then
								bn -= bm.CFrame.LookVector
							end
							if a7:IsKeyDown(Enum.KeyCode.D) then
								bn += bm.CFrame.RightVector
							end
							if a7:IsKeyDown(Enum.KeyCode.A) then
								bn -= bm.CFrame.RightVector
							end
							if a7:IsKeyDown(Enum.KeyCode.Space) then
								bn += _vn(0, 1, 0)
							end
							if a7:IsKeyDown(Enum.KeyCode.LeftShift) then
								bn -= _vn(0, 1, 0)
							end
							local bo = _mc(_tn(bh.getFlag("SOFlySpeed", 95)) or 95, 15, 450)
							local bq = _mc(_tn(dt) or 0.016, 0.001, 0.1)
							bk.AssemblyLinearVelocity = _V3.zero
							if bk.AssemblyAngularVelocity ~= nil then
								bk.AssemblyAngularVelocity = _V3.zero
							end
							if bn.Magnitude > 0.001 then
								bk.CFrame = _cf(bk.Position + bn.Unit * (bo * bq))
							end
						end
						function bj.performClickTP()
							local bk = bh.getRoot()
							local bl = workspace and workspace.CurrentCamera
							if not bk or not bl or not a7 or type(a7.GetMouseLocation) ~= "function" then
								return _F
							end
							local bm = a7:GetMouseLocation()
							if type(bl.ViewportPointToRay) ~= "function" then
								return _F
							end
							local bn = bl:ViewportPointToRay(bm.X, bm.Y)
							if not bn or not bn.Origin or not bn.Direction then
								return _F
							end
							local bo = _RP.new()
							bo.FilterType = Enum.RaycastFilterType.Exclude
							bo.FilterDescendantsInstances = { bh.getCharacter() }
							local ok, bq = _pc(workspace.Raycast, workspace, bn.Origin, bn.Direction * 1200, bo)
							if ok and bq and bq.Position then
								bi.snapToCFrame(_cf(bq.Position + _vn(0, 3.5, 0)))
								return _T
							end
							return _F
						end
						function bj.bindClickTP()
							bh.disconnectConn("ClickTPInput")
							if not a7 or not a7.InputBegan then
								return
							end
							bh.trackConn(
								"ClickTPInput",
								a7.InputBegan:Connect(function(bk, bl)
									if bl or S.Unloaded then
										return
									end
									if not bh.getFlag("SOClickTP", _F) then
										return
									end
									if bk and bk.UserInputType == Enum.UserInputType.MouseButton1 then
										local bm = a7:IsKeyDown(Enum.KeyCode.LeftControl)
											or a7:IsKeyDown(Enum.KeyCode.RightControl)
										if bm then
											bj.performClickTP()
										end
									end
								end)
							)
						end
						function bj.bindJumpHeightFix()
							bh.disconnectConn("JumpHeightFix")
							if not a7 or not a7.JumpRequest then
								return
							end
							bh.trackConn(
								"JumpHeightFix",
								a7.JumpRequest:Connect(function()
									if S.Unloaded then
										return
									end
									if bh.getFlag("SOJumpUnlock", _F) then
										local bk = bh.getHumanoid()
										if bk then
											bj.applyJumpUnlock(bk)
											bk.Jump = _T
										end
									end
									if bh.getFlag("SOInfJump", _F) then
										local bk = bh.getRoot()
										if bk then
											local jh = _mc(_tn(bh.getFlag("SOJumpHeight", 52)) or 52, 20, 250)
											local bl = bk.AssemblyLinearVelocity or _V3.zero
											bk.AssemblyLinearVelocity = _vn(bl.X, jh, bl.Z)
										end
									end
								end)
							)
						end
						function bj.stepHeartbeat(dt)
							local bk = bh.getCharacter()
							local bl = bh.getRoot(bk)
							local bm = bh.getHumanoid(bk)
							if bm then
								bj.hookHumanoid(bm)
								if bh.getFlag("SOJumpUnlock", _F) then
									bj.applyJumpUnlock(bm)
								end
								if bh.getFlag("SOBunnyHop", _F) then
									bj.stepBunnyHop(bm)
								end
								bj.stepSpeed(bm)
								bj.stepNoRagdoll(bm)
							end
							if bl then
								bj.stepFreeze(bl)
								bj.stepAntiVoid(bl, bm)
								bj.stepAutoRetreat(bl, bm)
								bi.stepSpotLock()
							end
							if bk then
								bj.stepNoDashCooldown(bk)
							end
							bj.stepAntiFling()
							if bh.getFlag("SONoKillbricks", _F) then
								local bn = bh.now()
								if bn - bi.KillbrickScanCooldown >= 3.0 then
									bi.KillbrickScanCooldown = bn
									bi.setKillbricksDisabled(_T)
								end
							end
						end
						function bj.stepRender(dt)
							local bk = bh.getCharacter()
							local bl = bh.getRoot(bk)
							local bm = bh.getHumanoid(bk)
							if bj.FreecamActive then
								bj.stepFreecam(dt)
							end
							if bl and bm then
								bj.stepFlyCFrame(dt, bl, bm)
								bj.stepSpin(dt, bl)
							end
						end
						function bj.cleanup()
							bh.disconnectConn("PhysicsHumState")
							bh.disconnectConn("ClickTPInput")
							bh.disconnectConn("JumpHeightFix")
							bj.setFreecam(_F)
							bj.setFreeze(_F)
							bj.setAntiVoid(_F)
							bi.setKillbricksDisabled(_F)
							bi.clearSpotLock()
							local bk = bh.getHumanoid()
							if bk then
								bk.PlatformStand = _F
								bk.WalkSpeed = bj.OriginalWalkSpeed
							end
						end
						bj.bindClickTP()
						bj.bindJumpHeightFix()
					end
					do
						local bh = bf.Utils
						local bi = bf.World
						local bj = bf.Garden
						local bk = bf.Gang
						bj.Stats = bj.Stats
							or { Planted = 0, Harvested = 0, RokakaGained = 0, SeedsBought = 0, Fertilized = 0, SeedsRecovered = 0 }
						bj.State = bj.State
							or {
								Status = "Idle",
								ShopManifest = nil,
								ShopResult = nil,
								Growing = nil,
								Tokens = {},
								PotCooldowns = {},
								LastTick = 0,
								LastShopPoll = 0,
								LastBaseAttempt = 0,
								WaitingSpot = nil,
								WaitingSpotAt = 0,
								Labels = {},
							}
						local bl = { S = 7, A = 6, B = 5, C = 4, D = 3, E = 2, F = 1 }
						function bj.gradeRank(bm)
							return bl[_ts(bm or "F"):upper()] or 1
						end
						function bj.setStatus(bm)
							bj.State.Status = _ts(bm or "Idle")
							if bj.State.Labels.Status and type(bj.State.Labels.Status.SetText) == "function" then
								_pc(
									bj.State.Labels.Status.SetText,
									bj.State.Labels.Status,
									"Status: " .. bj.State.Status
								)
							end
							if bh.getFlag("SORokaFarm", _F) then
								bh.setMainStatus("Roka Farm: " .. bj.State.Status)
							end
						end
						function bj.refreshLabels()
							local bm = bj.myPots()
							local bn = bj.gangBeds()
							local bo = _mc(_tn(bh.getFlag("SORokaPotCount", 4)) or 4, 1, 8)
							if bj.State.Labels.Pots and type(bj.State.Labels.Pots.SetText) == "function" then
								local bq = _sf("Pots: %d down · garden %d/%d · gang Greenhouse %d", #bm, #bm, bo, #bn)
								_pc(bj.State.Labels.Pots.SetText, bj.State.Labels.Pots, bq)
							end
							if bj.State.Labels.Harvest and type(bj.State.Labels.Harvest.SetText) == "function" then
								local st = bj.Stats
								local bq = _sf(
									"Planted %d · Harvested %d · Rokaka +%d",
									st.Planted,
									st.Harvested,
									st.RokakaGained
								)
								_pc(bj.State.Labels.Harvest.SetText, bj.State.Labels.Harvest, bq)
							end
						end
						function bj.getGardeningFolder()
							local bm = bi.getGameFolder()
							if not bm or type(bm.FindFirstChild) ~= "function" then
								return nil
							end
							return bm:FindFirstChild("Gardening")
						end
						function bj.getCraftStation()
							local gf = bj.getGardeningFolder()
							if not gf or type(gf.FindFirstChild) ~= "function" then
								return nil
							end
							local bm = gf:FindFirstChild("ProcessingStations")
							local bn = bm and bm:FindFirstChild("Crafting")
							if bn and type(bn.FindFirstChild) == "function" then
								return bn:FindFirstChild("GardenCraft", _T)
							end
							return nil
						end
						function bj.getSelectedItem()
							if be and type(be.GetAttribute) == "function" then
								local v = be:GetAttribute("GardeningSelectedItem")
								if v ~= nil then
									return v
								end
							end
							local bm = bh.getCharacter()
							if bm and type(bm.GetAttribute) == "function" then
								return bm:GetAttribute("GardeningSelectedItem")
							end
							return nil
						end
						function bj.getDataFolder()
							if not be or type(be.FindFirstChild) ~= "function" then
								return nil
							end
							return be:FindFirstChild("Data")
						end
						function bj.getDalas()
							local bm = bj.getDataFolder()
							if bm then
								for _, bn in _ip({ "Dalas", "Cash", "Money", "Yen" }) do
									local bo = bm:FindFirstChild(bn)
									if bo and _tn(bo.Value) then
										return _tn(bo.Value) or 0
									end
								end
							end
							if be and type(be.GetAttribute) == "function" then
								return _tn(be:GetAttribute("Dalas")) or _tn(be:GetAttribute("Cash")) or 0
							end
							return 0
						end
						function bj.getInventoryItems()
							local bm = {}
							local bn = bj.getDataFolder()
							local bo = bn and bn:FindFirstChild("Inventory")
							if bo then
								for _, bq in _ip(bo:GetChildren()) do
									local bs = bq:FindFirstChild("Amount")
									local bt = bq:FindFirstChild("Quality")
									local bu = bq:FindFirstChild("ID")
									_tin(
										bm,
										{
											Instance = bq,
											Name = bq.Name,
											Amount = (bs and _tn(bs.Value))
												or (type(bq.GetAttribute) == "function" and _tn(
													bq:GetAttribute("Amount")
												))
												or 1,
											Quality = (bt and _ts(bt.Value))
												or (type(bq.GetAttribute) == "function" and _ts(
													bq:GetAttribute("Quality") or ""
												))
												or "F",
											ID = (bu and bu.Value)
												or (type(bq.GetAttribute) == "function" and bq:GetAttribute("ID"))
												or bq.Name,
										}
									)
								end
							end
							local bp = be and be:FindFirstChild("Backpack")
							if bp then
								for _, bq in _ip(bp:GetChildren()) do
									if bq:IsA("Tool") then
										_tin(
											bm,
											{
												Instance = bq,
												Name = bq.Name,
												Amount = 1,
												Quality = (
													type(bq.GetAttribute) == "function"
													and _ts(
														bq:GetAttribute("SeedQuality")
															or bq:GetAttribute("Quality")
															or "F"
													)
												) or "F",
												ID = (type(bq.GetAttribute) == "function" and bq:GetAttribute("ID"))
													or bq.Name,
											}
										)
									end
								end
							end
							return bm
						end
						function bj.countItem(bm)
							local bn = 0
							local bo = _ts(bm or ""):lower()
							for _, it in _ip(bj.getInventoryItems()) do
								if _ts(it.Name or ""):lower():find(bo, 1, _T) then
									bn += _mx(1, _tn(it.Amount) or 1)
								end
							end
							return bn
						end
						function bj.getSeedsSorted()
							local bm = {}
							local bn = bh.getFlag("SORokaOrder", "Highest Grade First") ~= "Lowest Grade First"
							local bo = bh.getFlag("SORokaBuyGrades", nil)
							for _, it in _ip(bj.getInventoryItems()) do
								local bq = _ts(it.Name or ""):lower()
								if bq:find("seed", 1, _T) and (_tn(it.Amount) or 0) >= 1 then
									local bs = _ts(it.Quality or "F"):upper()
									if bs == "" then
										bs = "F"
									end
									local bt = _T
									if type(bo) == "table" and next(bo) ~= nil then
										bt = bo[bs] == _T
									end
									if bt then
										_tin(
											bm,
											{ name = it.Name, id = it.ID, grade = bs, amount = it.Amount, instance = it.Instance }
										)
									end
								end
							end
							table.sort(bm, function(a, b)
								if a.grade ~= b.grade then
									if bn then
										return bj.gradeRank(a.grade) > bj.gradeRank(b.grade)
									end
									return bj.gradeRank(a.grade) < bj.gradeRank(b.grade)
								end
								return _ts(a.name) < _ts(b.name)
							end)
							return bm
						end
						function bj.isOwnedByLocal(bm)
							if not bm or not be then
								return _F
							end
							if type(bm.GetAttribute) == "function" then
								local bn = bm:GetAttribute("Owner")
									or bm:GetAttribute("PlotOwner")
									or bm:GetAttribute("OwnerName")
								if bn == be.Name or bn == be.UserId then
									return _T
								end
								if type(bm.GetAttributes) == "function" then
									for k, v in _pr(bm:GetAttributes()) do
										local kl = _ts(k):lower()
										if
											kl:find("owner", 1, _T)
											or kl:find("gang", 1, _T)
											or kl:find("user", 1, _T)
										then
											if v == be.UserId or v == be.Name or v == _ts(be.UserId) then
												return _T
											end
										end
									end
								end
							end
							return _F
						end
						function bj.gangBase()
							local bm = bi.getGameFolder()
							local bn = bm and bm:FindFirstChild("Map")
							local bo = bn and bn:FindFirstChild("GangBases")
							local bq = bn and bn:FindFirstChild("GangPlots")
							local bs = be and type(be.GetAttribute) == "function" and be:GetAttribute("GangId")
							if not bs or not bo then
								return nil, nil
							end
							for _, bt in _ip(bo:GetChildren()) do
								local bu = type(bt.GetAttribute) == "function"
									and (
										bt:GetAttribute("GangId")
										or bt:GetAttribute("PlotOwnerGangId")
										or bt:GetAttribute("VjirAghaOb")
									)
								if bu == bs then
									return bt, bq and bq:FindFirstChild(bt.Name) or nil
								end
							end
							return nil, nil
						end
						function bj.freePlot()
							local bm = bi.getGameFolder()
							local bn = bm and bm:FindFirstChild("Map")
							local bo = bn and bn:FindFirstChild("GangPlots")
							if not bo then
								return nil
							end
							for _, bq in _ip(bo:GetChildren()) do
								local bs = type(bq.GetAttribute) == "function"
									and (bq:GetAttribute("PlotOwnerGangId") or bq:GetAttribute("GangId"))
								if not bs or bs == "" or bs == 0 then
									return bq
								end
							end
							return nil
						end
						function bj.gangBeds()
							local bm = bj.gangBase()
							local bn = {}
							if not bm then
								return bn
							end
							for _, bo in _ip(bm:GetDescendants()) do
								if bo:IsA("Model") or bo:IsA("BasePart") then
									local bq = _ts(bo.Name or ""):lower()
									if
										bq:find("greenhouse", 1, _T)
										or bq:find("bed", 1, _T)
										or bq:find("pot", 1, _T)
									then
										_tin(bn, bo)
									end
								end
							end
							return bn
						end
						function bj.myPots()
							local bm = {}
							local gf = bj.getGardeningFolder()
							local bn = { gf }
							local bo = bj.gangBase()
							if bo then
								_tin(bn, bo)
							end
							for _, sr in _ip(bn) do
								if sr then
									for _, bq in _ip(sr:GetDescendants()) do
										if (bq:IsA("Model") or bq:IsA("BasePart")) and bj.isOwnedByLocal(bq) then
											local bs = type(bq.GetAttribute) == "function"
												and bq:GetAttribute("Stage") ~= nil
											local bt = _ts(bq.Name or ""):lower()
											if bs or bt:find("pot", 1, _T) then
												_tin(bm, bq)
											end
										end
									end
								end
							end
							return bm
						end
						function bj.bindRemoteListener()
							if bj.State.ListenerBound then
								return
							end
							local bm = bh.findRemote("Gardening")
							if not bm or not bm.OnClientEvent then
								return
							end
							bj.State.ListenerBound = _T
							bh.trackConn(
								"GardeningRemote",
								bm.OnClientEvent:Connect(function(bn, bo)
									if S.Unloaded then
										return
									end
									if bn == "SeedRecovered" then
										bj.Stats.SeedsRecovered += 1
										return
									elseif bn == "FertilizerUsed" then
										bj.Stats.Fertilized += 1
										return
									end
									if type(bo) ~= "table" then
										return
									end
									if bn == "ShopOpened" then
										bj.State.ShopManifest = bo
										return
									elseif bn == "ShopResult" or bn == "ShopError" then
										bj.State.ShopResult =
											{ ok = (bn == "ShopResult" and bo.Success ~= _F), message = bo.Message }
										return
									elseif bn == "GrowingStart" then
										if bo.Token ~= nil then
											bj.State.Tokens[bo.Token] = _T
										end
										bj.State.Growing = {
											token = bo.Token,
											kind = bo.Kind,
											phase = bo.Phase,
											version = bo.Version or 0,
											seed = bo.Seed,
											count = bo.Count,
										}
										return
									elseif bj.State.Growing and bo.Token == bj.State.Growing.token then
										if bn == "GrowingUpdate" then
											bj.State.Growing.phase = bo.Phase or bj.State.Growing.phase
											bj.State.Growing.version = bo.Version or bj.State.Growing.version
											bj.State.Growing.message = bo.Message
										elseif bn == "GrowingClosed" then
											bj.State.Growing.closed = _T
											bj.State.Growing.message = bo.Message or bj.State.Growing.message
										end
									end
								end)
							)
						end
						function bj.openShop()
							bj.bindRemoteListener()
							bj.State.ShopManifest = nil
							local ok = bh.fireRemote("Gardening", "ShopOpen", { RequestId = _ts(os.time()) })
							if not ok then
								return nil
							end
							bh.waitUntil(function()
								return bj.State.ShopManifest ~= nil
							end, 4, 0.1)
							return bj.State.ShopManifest
						end
						function bj.closeShop(bm)
							if type(bm) == "table" and bm.Token then
								bh.fireRemote("Gardening", "ShopClose", { Token = bm.Token, RequestId = "close" })
							end
						end
						function bj.parseRokakaOffers(bm)
							local bn = {}
							if type(bm) ~= "table" then
								return bn
							end
							for _, bo in _ip(bm.Offers or bm.Crops or {}) do
								if type(bo) == "table" and _ts(bo.Name or ""):find("Rokaka", 1, _T) then
									_tin(bn, bo)
								end
							end
							return bn
						end
						function bj.buyItemFromShop(bm, bn)
							local bo = _mx(0, _tn(bh.getFlag("SORokaKeepCash", 2500)) or 2500)
							if bj.getDalas() <= bo then
								bj.setStatus("Holding cash above " .. bh.formatCommas(bo) .. " Dalas")
								return _F
							end
							local bq = aW.findInWorkspace and aW.findInWorkspace("Big Chop")
							if bq then
								bi.smartTravelTo(bq, { forceWalk = bh.getFlag("SORokaWalk", _F) })
							end
							local bs = bj.openShop()
							if not bs then
								return _F
							end
							bj.State.ShopResult = nil
							local ok = bh.fireRemote(
								"Gardening",
								"ShopBuy",
								{ Token = bs.Token, Item = bm, Amount = _tn(bn) or 1, RequestId = _ts(os.time()) }
							)
							if ok then
								bh.waitUntil(function()
									return bj.State.ShopResult ~= nil
								end, 2.5, 0.1)
							end
							bj.closeShop(bs)
							return bj.State.ShopResult and bj.State.ShopResult.ok or _F
						end
						function bj.buyPotAndDirt()
							bj.setStatus("Buying a pot and dirt from Big Chop")
							local bm = bj.buyItemFromShop("Garden Pot", 1)
							local bn = bj.buyItemFromShop("Dirt Bag", 1)
							return bm or bn
						end
						function bj.craftItem(bm, bn)
							local bo = bj.getCraftStation()
							if bo then
								bi.smartTravelTo(bo, { forceWalk = bh.getFlag("SORokaWalk", _F) })
							end
							local bq = type(bn) == "table" and table.clone(bn) or {}
							bq.Token = bq.Token or (bj.State.Growing and bj.State.Growing.token) or _ts(os.time())
							bq.Version = bq.Version or 1
							bq.At = workspace
									and type(workspace.GetServerTimeNow) == "function"
									and workspace:GetServerTimeNow()
								or os.time()
							return bh.fireRemote("Craft", bm or "Mysterious Arrow", bq)
						end
						function bj.evaluatePotAction(bm)
							if not bm or _tf(bm) ~= "Instance" then
								return nil
							end
							local bn = bh.now()
							local cd = bj.State.PotCooldowns[bm]
							if cd and bn < cd then
								return nil
							end
							local bo = type(bm.GetAttribute) == "function" and bm:GetAttribute("Stage") or nil
							if bo == "Ready" then
								return "harvest"
							elseif bo == "Empty" then
								if bj.countItem("Dirt Bag") > 0 or bh.getFlag("SORokaBuySeeds", _T) then
									return "dirt"
								end
								return nil
							elseif bo == "DirtReady" then
								if #bj.getSeedsSorted() > 0 then
									return "plant"
								end
								return nil
							elseif bo == "Growing" then
								if bh.getFlag("SORokaFertilize", _T) then
									local bq = type(bm.GetAttribute) == "function" and bm:GetAttribute("Fertilized")
									if not bq then
										local bs = bh.getFlag("SORokaFertGrade", "Highest Grade First")
										local bt = type(bm.GetAttribute) == "function"
												and bm:GetAttribute("SeedQuality")
											or "F"
										if bs == "Highest Grade First" or bj.gradeRank(bt) >= bj.gradeRank(bs) then
											return "fert"
										end
									end
								end
							end
							return nil
						end
						function bj.describePot(bm)
							if not bm then
								return "empty"
							end
							local bn = type(bm.GetAttribute) == "function" and bm:GetAttribute("Stage") or "Empty"
							local bo = type(bm.GetAttribute) == "function" and (bm:GetAttribute("Seed") or "Rokaka")
								or "Rokaka"
							if bn == "Ready" then
								return _ts(bo) .. " is ripe"
							elseif bn == "DirtReady" then
								return "dirt in, nothing planted"
							elseif bn == "Growing" then
								local bq = type(bm.GetAttribute) == "function" and _tn(bm:GetAttribute("GrowthEndsAt"))
								if bq then
									local bs = _mx(0, bq - os.time())
									return _ts(bo) .. ": " .. bh.formatDuration(bs) .. " left"
								end
								return _ts(bo) .. ": growing"
							end
							return "empty"
						end
						function bj.countNearbyPlayers(bm, bn)
							if not bm or not a3 or type(a3.GetPlayers) ~= "function" then
								return 0
							end
							local bo = _tn(bn) or 60
							local bq = 0
							for _, bs in _ip(a3:GetPlayers()) do
								if bs ~= be and bs.Character then
									local r = bh.getRoot(bs.Character)
									if r and (r.Position - bm).Magnitude <= bo then
										bq += 1
									end
								end
							end
							return bq
						end
						function bj.pickQuietCorner(bm)
							local bn = bh.now()
							if bj.State.WaitingSpot and (bn - bj.State.WaitingSpotAt) < 20 then
								return bj.State.WaitingSpot
							end
							local bo = bh.getFlag("SORokaSpot", "By Your Pots")
							local bq = _tn(bh.getFlag("SORokaAvoidDist", 60)) or 60
							local bs = nil
							if bo == "By Your Pots" and bm and #bm > 0 then
								bs = bi.posOf(bm[1])
							elseif bo == "Where You Are" then
								local r = bh.getRoot()
								bs = r and r.Position or nil
							end
							if bs and bj.countNearbyPlayers(bs, bq) > 0 then
								local gf = bj.getGardeningFolder()
								local bt, bu = bs, math.huge
								if gf then
									for _, bw in _ip(gf:GetChildren()) do
										local p = bi.posOf(bw)
										if p then
											local bx = bj.countNearbyPlayers(p, bq)
											if bx < bu then
												bu = bx
												bt = p
											end
										end
									end
								end
								bs = bt
							end
							bj.State.WaitingSpot = bs
							bj.State.WaitingSpotAt = bn
							return bs
						end
						function bj.bringOutGangBase()
							local bm = bj.gangBase()
							if bm then
								return bm
							end
							local bn = bj.freePlot()
							if not bn then
								bj.setStatus("No free gang plot right now")
								return nil
							end
							bj.setStatus("Bringing your gang's base out on a free plot")
							bi.smartTravelTo(bn, { forceWalk = bh.getFlag("SORokaWalk", _F) })
							local bo = type(bn.FindFirstChildWhichIsA) == "function"
								and bn:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bo then
								bi.usePrompt(bo, 0.2)
							else
								bh.fireRemote("Gangs", { Action = "ClaimPlot", Plot = bn.Name })
							end
							return bj.gangBase()
						end
						function bj.interactPot(bm, bn)
							if not bm then
								return _F
							end
							local bo = bh.getFlag("SORokaWalk", _F)
							if bn == "harvest" then
								bj.setStatus("Harvesting ripe Rokaka")
								bi.smartTravelTo(bm, { forceWalk = bo })
								local pr = type(bm.FindFirstChildWhichIsA) == "function"
									and bm:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr and bi.usePrompt(pr, 0.2) then
									bj.Stats.Harvested += 1
									bj.Stats.RokakaGained += 1
									bj.State.PotCooldowns[bm] = bh.now() + 1.5
									return _T
								end
								bh.fireRemote("Gardening", "GrowingInput", { Action = "Harvest", Pot = bm.Name })
								bj.State.PotCooldowns[bm] = bh.now() + 1.5
								return _T
							elseif bn == "dirt" then
								if bj.countItem("Dirt Bag") == 0 and bh.getFlag("SORokaBuySeeds", _T) then
									bj.buyItemFromShop("Dirt Bag", 1)
								end
								bj.setStatus("Filling a pot with dirt")
								bi.smartTravelTo(bm, { forceWalk = bo })
								bh.fireRemote("Item", "Use", "Dirt Bag")
								local pr = type(bm.FindFirstChildWhichIsA) == "function"
									and bm:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									bi.usePrompt(pr, 0.15)
								end
								bj.State.PotCooldowns[bm] = bh.now() + 1.2
								return _T
							elseif bn == "plant" then
								local bq = bj.getSeedsSorted()
								local bs = bq[1]
								if not bs then
									if bh.getFlag("SORokaBuySeeds", _T) then
										bj.buyItemFromShop("Rokaka Seed", 1)
									end
									return _F
								end
								bj.setStatus("Filling a pot and planting " .. _ts(bs.name))
								bi.smartTravelTo(bm, { forceWalk = bo })
								bh.fireRemote("Item", "Use", bs.name, bs.id)
								local pr = type(bm.FindFirstChildWhichIsA) == "function"
									and bm:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									bi.usePrompt(pr, 0.15)
								end
								bj.Stats.Planted += 1
								bj.State.PotCooldowns[bm] = bh.now() + 1.5
								return _T
							elseif bn == "fert" then
								if bj.countItem("Mysterious Fertilizer") == 0 then
									if bh.getFlag("SORokaBuyFert", _T) then
										bj.buyItemFromShop("Mysterious Fertilizer", 1)
									else
										return _F
									end
								end
								bj.setStatus("Applying Mysterious Fertilizer")
								bi.smartTravelTo(bm, { forceWalk = bo })
								bh.fireRemote("Item", "Use", "Mysterious Fertilizer")
								local pr = type(bm.FindFirstChildWhichIsA) == "function"
									and bm:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									bi.usePrompt(pr, 0.15)
								end
								bj.Stats.Fertilized += 1
								bj.State.PotCooldowns[bm] = bh.now() + 2.0
								return _T
							end
							return _F
						end
						function bj.sellHarvestAtBigChop()
							bj.setStatus("Selling your harvest at Big Chop's crate")
							local bm = aW.findInWorkspace
								and (aW.findInWorkspace("Big Chop") or aW.findInWorkspace("Sell"))
							if bm then
								bi.smartTravelTo(bm, { forceWalk = bh.getFlag("SORokaWalk", _F) })
								local pr = type(bm.FindFirstChildWhichIsA) == "function"
									and bm:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									bi.usePrompt(pr, 0.2)
								end
							end
							bh.fireRemote("Gardening", "SellAll")
							bh.notify("Roka Farm", "Sold available harvest at Big Chop", 3, "Info")
							return _T
						end
						function bj.stepRokaFarm()
							if not bh.getFlag("SORokaFarm", _F) or not bh.isAlive() then
								return
							end
							local bm = bh.now()
							if bm - bj.State.LastTick < 1.25 then
								return
							end
							bj.State.LastTick = bm
							bj.bindRemoteListener()
							if
								bh.getFlag("SORokaClaimBase", _T)
								and not bj.gangBase()
								and (bm - bj.State.LastBaseAttempt) >= 15
							then
								bj.State.LastBaseAttempt = bm
								local bn = be and type(be.GetAttribute) == "function" and be:GetAttribute("GangId")
								if bn then
									bj.bringOutGangBase()
								end
							end
							local bn = bj.myPots()
							for _, bo in _ip(bn) do
								local bq = bj.evaluatePotAction(bo)
								if bq then
									bj.interactPot(bo, bq)
									bj.refreshLabels()
									return
								end
							end
							local bo = _mc(_tn(bh.getFlag("SORokaPotCount", 4)) or 4, 1, 8)
							if #bn < bo then
								if bj.countItem("Garden Pot") > 0 then
									bj.setStatus("Putting a pot down")
									bh.fireRemote("Item", "Use", "Garden Pot")
								elseif bh.getFlag("SORokaBuySeeds", _T) and (bm - bj.State.LastShopPoll) >= 8 then
									bj.State.LastShopPoll = bm
									bj.buyPotAndDirt()
								end
							elseif bh.getFlag("SORokaBuySeeds", _T) then
								local bq = _mx(0, _tn(bh.getFlag("SORokaKeepSeeds", 5)) or 5)
								if bj.countItem("Rokaka Seed") < bq and (bm - bj.State.LastShopPoll) >= 12 then
									bj.State.LastShopPoll = bm
									bj.buyItemFromShop("Rokaka Seed", 1)
								end
							end
							local bq = bj.pickQuietCorner(bn)
							if bq then
								local bs = bh.getRoot()
								if bs and (bs.Position - bq).Magnitude > 14 then
									bi.smartTravelTo(bq, { forceWalk = bh.getFlag("SORokaWalk", _F) })
								end
							end
							if #bn > 0 then
								bj.setStatus(bj.describePot(bn[1]))
							else
								bj.setStatus("No pot down yet")
							end
							bj.refreshLabels()
						end
						bk.State = bk.State
							or {
								Status = "Ready",
								LastTick = 0,
								LastSnapshotAt = 0,
								SnapshotCooldowns = 0,
								LastDepositAt = 0,
								DepositsDoneToday = 0,
								Label = nil,
							}
						function bk.setStatus(bm)
							bk.State.Status = _ts(bm or "Ready")
							if bk.State.Label and type(bk.State.Label.SetText) == "function" then
								_pc(bk.State.Label.SetText, bk.State.Label, "Gang: " .. bk.State.Status)
							end
						end
						function bk.getGangId()
							if be and type(be.GetAttribute) == "function" then
								return be:GetAttribute("GangId")
							end
							return nil
						end
						function bk.getActiveJobKind()
							if be and type(be.GetAttribute) == "function" then
								return be:GetAttribute("ActiveGangJobKind")
							end
							return nil
						end
						function bk.refreshSnapshot(bm)
							local bn = bh.now()
							local bo = bk.State.SnapshotCooldowns >= 3 and 60 or 15
							if not bm and (bn - bk.State.LastSnapshotAt) < bo then
								return _F
							end
							if (bn - bk.State.LastSnapshotAt) < 1.1 then
								return _F
							end
							bk.State.LastSnapshotAt = bn
							bk.State.SnapshotCooldowns += 1
							local bq = 1
							if a4 and type(a4.FindFirstChild) == "function" then
								local bs = a4:FindFirstChild("Modules")
								local bt = bs and bs:FindFirstChild("Gangs")
								if bt and bt:IsA("ModuleScript") then
									local ok, bu = _pc(require, bt)
									if ok and type(bu) == "table" and bu.Version then
										bq = bu.Version
									end
								end
							end
							return bh.fireRemote("Gangs", { Action = "Snapshot", Version = bq })
						end
						function bk.runCrateDelivery(bm)
							local bn = bm == "Meryl" and "Meryl Mei Qi" or "Big Chop"
							local bo = bm == "Meryl" and "GangRecovery" or "GangDelivery"
							bk.setStatus("Taking the crate to " .. bn)
							local bq = aW.findInWorkspace and aW.findInWorkspace(bn)
							if not bq then
								bk.setStatus("Can't find " .. bn)
								return _F
							end
							bi.smartTravelTo(bq, { forceWalk = bh.getFlag("SORokaWalk", _F) })
							local pr = type(bq.FindFirstChildWhichIsA) == "function"
								and bq:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if pr then
								bi.usePrompt(pr, 0.2)
							end
							bh.fireRemote("Gangs", { Action = bo, NPC = bn })
							bk.setStatus("Handed the crate to " .. bn)
							return _T
						end
						function bk.tryPayDeposit()
							if not bh.getFlag("SOGangDeposit", _F) then
								return _F
							end
							local bm = bh.now()
							if (bm - bk.State.LastDepositAt) < 20 or bk.State.DepositsDoneToday >= 3 then
								return _F
							end
							local bn = bj.getDalas()
							if bn < 500 then
								bk.setStatus("Needs 500 dalas to deposit")
								return _F
							end
							bk.State.LastDepositAt = bm
							bk.setStatus("Depositing 500 dalas in the gang bank")
							local ok = bh.fireRemote("Gangs", { Action = "Deposit", Amount = 500 })
							if ok then
								bk.State.DepositsDoneToday += 1
							end
							return ok
						end
						function bk.stepGangJobs()
							if not bh.getFlag("SOGangJob", _F) or not bh.isAlive() then
								return
							end
							local bm = bh.now()
							if bm - bk.State.LastTick < 2.5 then
								return
							end
							bk.State.LastTick = bm
							local bn = bk.getGangId()
							if not bn then
								bk.setStatus("none, so no gang jobs yet")
								return
							end
							bk.refreshSnapshot(_F)
							local bo = bk.getActiveJobKind()
							local bq = bh.getFlag("SOGangJobPicks", {})
							local bs = type(bq) ~= "table" or next(bq) == nil
							if bo == "Deposits" or ((not bo) and (bs or bq.Deposits)) then
								if bk.tryPayDeposit() then
									return
								end
							end
							if bo == "Shipment" or bo == "Recovery" then
								local bt = bo == "Recovery" and "Meryl" or "Big Chop"
								bk.runCrateDelivery(bt)
								return
							end
							if bo == "TendedCrop" then
								bk.setStatus("Helping with Tended Crop at Big Chop")
								local bt = aW.findInWorkspace and aW.findInWorkspace("Big Chop")
								if bt then
									bi.smartTravelTo(bt)
									local pr = type(bt.FindFirstChildWhichIsA) == "function"
										and bt:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pr then
										bi.usePrompt(pr, 0.2)
									end
								end
								return
							end
							local bt = aW.findInWorkspace and aW.findInWorkspace("Petyr")
							if bt then
								bi.smartTravelTo(bt)
								local pr = type(bt.FindFirstChildWhichIsA) == "function"
									and bt:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									bi.usePrompt(pr, 0.2)
								end
								bk.setStatus("Checked job board at Petyr (" .. _ts(bn) .. ")")
							else
								bk.setStatus("Gang ID: " .. _ts(bn))
							end
						end
					end
					do
						local bh = bf.Utils
						local bi = bf.World
						local bj = bf.Travel
						local bk = bf.Huber
						local bl = bf.Vehicles
						local bm = bf.Stands
						bj.MapPoints = bj.MapPoints or {}
						bj.SavedSpots = bj.SavedSpots or {}
						bj.LastRejoinSaveAt = 0
						bj.RestoredRejoinSpot = _F
						bj.Labels = bj.Labels or {}
						bm.LastSummonAt = 0
						bm.LastGearAt = 0
						bm.LastCloakAt = 0
						bm.Labels = bm.Labels or {}
						local bn = {
							["Main World"] = "Main",
							["Train Raid"] = "TrainRaid",
							["Highway Star"] = "HighwayStar",
							["77 Rings"] = "77Rings",
							["Howler"] = "Howler",
						}
						function bj.scanMapPoints()
							local bo = {}
							local bq = {}
							local bs = {}
							local bt = {}
							local bu, bw, bx = {}, {}, {}
							local by = bi.getGameFolder()
							local bz = by and by:FindFirstChild("Map")
							local bA = bz and bz:FindFirstChild("Areas")
							if bA then
								for _, bB in _ip(bA:GetChildren()) do
									local bC = bi.posOf(bB)
									if bC then
										local bD = _ts(bB.Name):gsub("^Area_", "")
										_tin(bo, { name = bD, id = bB.Name, detail = "Area", pos = bC, inst = bB })
										if not bu[bD] then
											bu[bD] = _T
											_tin(bq, bD)
										end
									end
								end
							end
							local bB = by and by:FindFirstChild("NPCs")
							if bB then
								for _, bC in _ip(bB:GetChildren()) do
									local bD = bi.posOf(bC)
									if bD then
										local bE = _ts(bC.Name)
										_tin(bo, { name = bE, id = bC.Name, detail = "NPC", pos = bD, inst = bC })
										if not bw[bE] then
											bw[bE] = _T
											_tin(bs, bE)
										end
									end
								end
							end
							if workspace and type(workspace.GetDescendants) == "function" then
								for _, bC in _ip(workspace:GetDescendants()) do
									local bD = _ts(bC.Name or "")
									if bD:match("^Arrow%d%d$") then
										local bE = bi.posOf(bC)
										if bE then
											_tin(bo, { name = bD, id = bD, detail = "Arrow", pos = bE, inst = bC })
											if not bx[bD] then
												bx[bD] = _T
												_tin(bt, bD)
											end
										end
									end
								end
							end
							table.sort(bq)
							table.sort(bs)
							table.sort(bt)
							bj.MapPoints = bo
							if #bq > 0 then
								local bC = bh.getControl("SOTravelArea")
								if bC and type(bC.SetValues) == "function" then
									_pc(bC.SetValues, bC, bq)
								end
							end
							if #bs > 0 then
								local bC = bh.getControl("SOTravelNpc")
								if bC and type(bC.SetValues) == "function" then
									_pc(bC.SetValues, bC, bs)
								end
							end
							if #bt > 0 then
								local bC = bh.getControl("SOTravelArrow")
								if bC and type(bC.SetValues) == "function" then
									_pc(bC.SetValues, bC, bt)
								end
							end
							return bo, bq, bs, bt
						end
						function bj.findMapPoint(bo)
							local q = _ts(bo or ""):lower()
							if q == "" then
								return nil
							end
							if #bj.MapPoints == 0 then
								bj.scanMapPoints()
							end
							for _, pt in _ip(bj.MapPoints) do
								if _ts(pt.name):lower() == q or _ts(pt.id):lower() == q then
									return pt
								end
							end
							for _, pt in _ip(bj.MapPoints) do
								if _ts(pt.name):lower():find(q, 1, _T) then
									return pt
								end
							end
							if type(aW.findInWorkspace) == "function" then
								local bq = aW.findInWorkspace(bo)
								if bq then
									return { name = bq.Name, id = bq.Name, detail = "World", pos = bi.posOf(bq), inst = bq }
								end
							end
							return nil
						end
						function bj.goToPoint(bo)
							local pt = bj.findMapPoint(bo)
							if not pt then
								bh.notify("Travel", "Location not found: " .. _ts(bo), 3, "Info")
								return _F
							end
							local bq = pt.inst or pt.pos
							if not bq then
								return _F
							end
							local ok = bi.smartTravelTo(bq)
							if ok then
								bh.notify("Travel", "At " .. _ts(pt.name), 2.5, "Info")
							end
							return ok
						end
						function bj.saveCurrentSpot(bo)
							local bq = bh.getRoot()
							if not bq then
								bh.notify("Spot", "Character not loaded yet", 2.5, "Info")
								return _F
							end
							local bs = _ts(bo or "Default")
							bj.SavedSpots[bs] = bq.CFrame
							bh.saveJson(
								"rejoin_spot.json",
								{
									placeId = game and game.PlaceId or 0,
									x = bq.Position.X,
									y = bq.Position.Y,
									z = bq.Position.Z,
									savedAt = os.time(),
								}
							)
							bh.notify(
								"Spot",
								_sf("Saved at %.0f, %.0f, %.0f", bq.Position.X, bq.Position.Y, bq.Position.Z),
								3,
								"Info"
							)
							return _T
						end
						function bj.teleportSavedSpot(bo)
							local bq = _ts(bo or "Default")
							local cf = bj.SavedSpots[bq]
							if not cf then
								local bs = bh.loadJson("rejoin_spot.json")
								if bs and _tn(bs.x) and _tn(bs.y) and _tn(bs.z) then
									cf = _cf(_tn(bs.x), _tn(bs.y), _tn(bs.z))
									bj.SavedSpots[bq] = cf
								end
							end
							if not cf then
								bh.notify("Spot", "No saved spot yet", 2.5, "Info")
								return _F
							end
							return bi.smartTravelTo(cf)
						end
						function bj.stepRejoinSpot()
							if not bh.getFlag("SORejoinSpot", _F) then
								return
							end
							if not bj.RestoredRejoinSpot and bh.isAlive() then
								bj.RestoredRejoinSpot = _T
								local bo = bh.loadJson("rejoin_spot.json")
								if
									bo
									and _tn(bo.placeId) == (game and game.PlaceId or 0)
									and _tn(bo.x)
									and _tn(bo.y)
									and _tn(bo.z)
								then
									local bq = os.time() - (_tn(bo.savedAt) or 0)
									if bq >= 0 and bq <= 900 then
										bi.snapToCFrame(_cf(_tn(bo.x), _tn(bo.y) + 2, _tn(bo.z)))
									end
								end
							end
							local bo = bh.now()
							if bo - bj.LastRejoinSaveAt >= 8 and bh.isAlive() then
								local bq = bh.getRoot()
								if bq then
									bj.LastRejoinSaveAt = bo
									bh.saveJson(
										"rejoin_spot.json",
										{
											placeId = game and game.PlaceId or 0,
											x = bq.Position.X,
											y = bq.Position.Y,
											z = bq.Position.Z,
											savedAt = os.time(),
										}
									)
								end
							end
						end
						function bj.stepDeathPosTracker()
							if not bh.getFlag("SODeathReturn", _F) then
								return
							end
							local bo = bh.getCharacter()
							local bq = bh.getHumanoid(bo)
							local bs = bh.getRoot(bo)
							if bq and bs and (_tn(bq.Health) or 0) > 0 then
								a0.LastDeathPos = bs.CFrame
							end
						end
						function bj.stepThirdPerson()
							if not be then
								return
							end
							if bh.getFlag("SOThirdPerson", _F) then
								if be.CameraMode ~= Enum.CameraMode.Classic then
									be.CameraMode = Enum.CameraMode.Classic
								end
								if (_tn(be.CameraMinZoomDistance) or 0.5) > 1 then
									be.CameraMinZoomDistance = 0.5
								end
							end
						end
						function bj.travelToPlace(bo)
							if bf.Runtime.ActivePlaceTravel then
								return _F, "Already travelling"
							end
							local bq = bn[_ts(bo or "Main World")] or _ts(bo or "Main")
							local bs = bh.findRemote("Travel") or bh.findRemote("PlaceTravel")
							if not bs or not bs:IsA("RemoteEvent") then
								bh.notify("Place Travel", "Travel remote not loaded in this session", 3, "Info")
								return _F, "missing remote"
							end
							bf.Runtime.ActivePlaceTravel = _T
							bf.Runtime.TravelSeq += 1
							local bt = bf.Runtime.TravelSeq
							local bu = nil
							local bw = nil
							local bx = nil
							local by
							if bs.OnClientEvent then
								by = bs.OnClientEvent:Connect(function(bz, bA, bB, bC, bD)
									if bz ~= "Travel" then
										return
									end
									if bD ~= bt and (bu == nil or bA ~= bu) then
										return
									end
									if bB == "Prepare" then
										bu = bA
										_pc(bs.FireServer, bs, "Ready", bA)
									else
										bw = bB
										bx = bC
									end
								end)
							end
							_pc(bs.FireServer, bs, "Svpw", bq, bt)
							bh.waitUntil(function()
								return bw == "Teleporting" or bw == "Failed"
							end, 8, 0.2)
							if by and type(by.Disconnect) == "function" then
								_pc(by.Disconnect, by)
							end
							bf.Runtime.ActivePlaceTravel = _F
							if bw == "Teleporting" then
								bh.notify("Place Travel", "Teleporting to " .. _ts(bo), 3, "Info")
								return _T, bx
							end
							bh.notify("Place Travel", bx or "Travel request finished", 3, "Info")
							return _F, bx
						end
						bk.ActiveRide = nil
						bk.LastAttemptAt = 0
						function bk.findBoardPrompt()
							local bo = bi.getGameFolder()
							local bq = bo and bo:FindFirstChild("Huber")
							local bs = bq and bq:FindFirstChild("ActiveRides")
							if bs and be then
								local bt = bs:FindFirstChild("Ride_Huber" .. _ts(be.UserId))
									or bs:FindFirstChild("YdstceN" .. _ts(be.UserId))
								if bt then
									local pr = bt:FindFirstChild("HuberBoard", _T)
									if pr and pr:IsA("ProximityPrompt") then
										return pr, bt
									end
								end
								for _, bu in _ip(bs:GetChildren()) do
									local pr = bu:FindFirstChild("HuberBoard", _T)
									if pr and pr:IsA("ProximityPrompt") then
										return pr, bu
									end
								end
							end
							if bq then
								local pr = bq:FindFirstChild("HuberBoard", _T)
								if pr and pr:IsA("ProximityPrompt") then
									return pr, pr.Parent
								end
							end
							return nil, nil
						end
						function bk.callAndBoard()
							local bo = bh.now()
							if bo - bk.LastAttemptAt < 4 then
								return _F
							end
							bk.LastAttemptAt = bo
							bh.notify("HUBER", "Calling a HUBER (50 Yen)", 2.5, "Info")
							bh.fireRemote("Call_Huber")
							local bq = bh.waitUntil(function()
								local pr = bk.findBoardPrompt()
								return pr ~= nil
							end, 3.5, 0.2)
							local bs, bt = bk.findBoardPrompt()
							if bq and bs then
								bk.ActiveRide = bt
								bi.smartTravelTo(bs)
								bi.usePrompt(bs, 0.2)
								bh.notify("HUBER", "Getting in the HUBER", 3, "Info")
								return _T
							end
							return _F
						end
						function bk.stepAutoRide()
							if not bh.getFlag("SOHuberStop", _F) or not bh.isAlive() then
								return
							end
							local bo = bh.getHumanoid()
							if bo and bo.SeatPart then
								return
							end
							local bq = bk.findBoardPrompt()
							if bq and bq.Enabled then
								bi.smartTravelTo(bq)
								bi.usePrompt(bq, 0.2)
							end
						end
						function bl.getSeat(bo)
							if not bo or _tf(bo) ~= "Instance" then
								return nil
							end
							if type(bo.FindFirstChild) == "function" then
								local ds = bo:FindFirstChild("DriverSeat")
								if ds and ds:IsA("VehicleSeat") then
									return ds
								end
							end
							if type(bo.FindFirstChildWhichIsA) == "function" then
								return bo:FindFirstChildWhichIsA("VehicleSeat", _T)
							end
							return nil
						end
						function bl.getCurrentVehicle()
							local bo = bh.getHumanoid()
							if not bo or not bo.SeatPart then
								return nil
							end
							local bq = bi.getGameFolder()
							local bs = bq and bq:FindFirstChild("Vehicles")
							local bt = bo.SeatPart:FindFirstAncestorOfClass("Model")
							local bu = 0
							while bt and bt.Parent and bu < 8 do
								bu += 1
								if (bs and bt.Parent == bs) or bt.Parent == workspace then
									return bt
								end
								bt = bt.Parent
							end
							return bo.SeatPart:FindFirstAncestorOfClass("Model")
						end
						function bl.exitVehicle()
							local bo = bh.getHumanoid()
							if not bo or not bo.SeatPart then
								return _T
							end
							local bq = a5
							if bq and type(bq.UnbindFromRenderStep) == "function" then
								_pc(bq.UnbindFromRenderStep, bq, "ZeroRaftDrive")
							end
							local bs = bl.getCurrentVehicle()
							if bs then
								bh.fireRemote("Vehicles", "Exit", bs)
							end
							bo.Sit = _F
							bo.Jump = _T
							return bh.waitUntil(function()
								local h = bh.getHumanoid()
								return (not h) or not h.SeatPart
							end, 2.0, 0.1)
						end
						function bl.boardNearest()
							local bo = bi.getGameFolder()
							local bq = bo and bo:FindFirstChild("Vehicles")
							local bs = bh.getRoot()
							if not bs then
								return _F
							end
							local bt, bu = nil, 250
							local bw = {}
							if bq then
								_tin(bw, bq)
							end
							if workspace then
								_tin(bw, workspace)
							end
							for _, sr in _ip(bw) do
								for _, bx in _ip(sr:GetChildren()) do
									if bx:IsA("Model") then
										local by = bl.getSeat(bx)
										if by then
											local d = (by.Position - bs.Position).Magnitude
											if d < bu then
												bu = d
												bt = bx
											end
										end
									end
								end
							end
							if not bt then
								bh.notify("Vehicles", "No nearby drivable vehicle or raft found", 3, "Info")
								return _F
							end
							local bx = bl.getSeat(bt)
							local by = type(bt.FindFirstChildWhichIsA) == "function"
								and bt:FindFirstChildWhichIsA("ProximityPrompt", _T)
							bi.smartTravelTo(bx or bt)
							if by then
								bi.usePrompt(by, 0.2)
							elseif bx and type(bx.Sit) == "function" then
								local bz = bh.getHumanoid()
								if bz then
									_pc(bx.Sit, bx, bz)
								end
							end
							return _T
						end
						function bm.getCurrentStand()
							local bo = bh.getCharacter()
							if bo and type(bo.GetAttribute) == "function" then
								local s = bo:GetAttribute("Stand")
								if type(s) == "string" and s ~= "" then
									return s
								end
							end
							if be and type(be.FindFirstChild) == "function" then
								local bq = be:FindFirstChild("Data")
								local bs = bq and bq:FindFirstChild("Stand")
								if bs and type(bs.Value) == "string" and bs.Value ~= "" then
									return bs.Value
								end
							end
							local bq = bi.getGameFolder()
							local bs = bq and bq:FindFirstChild("Stands")
							local bt = bs and be and bs:FindFirstChild(be.Name)
							if bt and type(bt.GetAttribute) == "function" then
								return bt:GetAttribute("StandName") or bt:GetAttribute("StandAltName")
							end
							return nil
						end
						function bm.isSummoned()
							local bo = bh.getCharacter()
							if bo and type(bo.GetAttribute) == "function" then
								if bo:GetAttribute("Summoned") == _T then
									return _T
								end
							end
							local bq = bi.getGameFolder()
							local bs = bq and bq:FindFirstChild("Stands")
							if bs and be and bs:FindFirstChild(be.Name) then
								return _T
							end
							return _F
						end
						function bm.toggleSummon()
							if type(aW.pressKey) == "function" then
								aW.pressKey(Enum.KeyCode.Q, 0.04)
								return _T
							end
							return bh.fireRemote("Stand", "Summon")
						end
						function bm.stepAutoSummon()
							if not bh.getFlag("SOAutoSummon", _F) or not bh.isAlive() then
								return
							end
							local bo = bh.now()
							if bo - bm.LastSummonAt < 1.5 then
								return
							end
							if bm.getCurrentStand() and not bm.isSummoned() then
								bm.LastSummonAt = bo
								bm.toggleSummon()
							end
						end
						function bm.equipBestGear()
							local bo = bh.now()
							if bo - bm.LastGearAt < 4 then
								return _F
							end
							bm.LastGearAt = bo
							local bq = bf.Garden.getInventoryItems()
							local bs = {}
							for _, it in _ip(bq) do
								local bt = it.Instance
								if bt and type(bt.GetAttribute) == "function" then
									local bu = bt:GetAttribute("AccessorySlot") or bt:GetAttribute("Slot")
									if bu then
										local bw = (_tn(bt:GetAttribute("Strength")) or 0)
											+ (_tn(bt:GetAttribute("Health")) or 0)
											+ (_tn(bt:GetAttribute("Defense")) or 0)
											+ (_tn(bt:GetAttribute("Power")) or 0)
										local bx = bs[bu]
										if not bx or bw > bx.score then
											bs[bu] = { item = it, score = bw }
										end
									end
								end
							end
							local bt = 0
							for _, bu in _pr(bs) do
								if bh.fireRemote("EquipAccessory", bu.item.Name, bu.item.ID) then
									bt += 1
								end
							end
							return bt > 0
						end
						function bm.maintainCloak()
							local bo = bh.now()
							if bo - bm.LastCloakAt < 3 then
								return _F
							end
							local bq = bh.getCharacter()
							if not bq then
								return _F
							end
							for _, bs in _ip(bq:GetChildren()) do
								if _ts(bs.Name):lower():find("cloak", 1, _T) then
									return _F
								end
							end
							for _, it in _ip(bf.Garden.getInventoryItems()) do
								if _ts(it.Name):lower():find("cloak", 1, _T) then
									bm.LastCloakAt = bo
									return bh.fireRemote("EquipAccessory", it.Name, it.ID, "Accessory4")
								end
							end
							return _F
						end
						function bm.swapStorage(bo)
							local bq = _tn(_ts(bo or "1"):match("%d+")) or 1
							local bs = aW.findInWorkspace and aW.findInWorkspace("StandStorage")
							if bs then
								bi.smartTravelTo(bs)
								local pr = type(bs.FindFirstChildWhichIsA) == "function"
									and bs:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									bi.usePrompt(pr, 0.2)
								end
							end
							return bh.fireRemote("StandStorage", "Swap", bq)
						end
						function bm.refreshLabel()
							if bm.Labels.Info and type(bm.Labels.Info.SetText) == "function" then
								local bo = bm.getCurrentStand() or "None"
								local bq = bm.isSummoned() and "Summoned" or "Sheathed"
								_pc(bm.Labels.Info.SetText, bm.Labels.Info, _sf("Stand: %s (%s)", _ts(bo), bq))
							end
						end
					end
					do
						local bh = bf.Utils
						local bi = bf.World
						local bj = bf.Physics
						local bk = bf.Garden
						local bl = bf.Gang
						local bm = bf.Travel
						local bn = bf.Huber
						local bo = bf.Vehicles
						local bq = bf.Stands
						if a1 then
							local bs = bh.findOrAddGroupbox(a1, "Roka Farm & Gardening", "cherry")
							if bs then
								bk.State.Labels.Status = bh.attachLabel(bs, "Status: Idle")
								bk.State.Labels.Pots =
									bh.attachLabel(bs, "Pots: 0 down · garden 0/4 · gang Greenhouse 0")
								bk.State.Labels.Harvest = bh.attachLabel(bs, "Planted 0 · Harvested 0 · Rokaka +0")
								bh.hookControlChanged("SORokaFarm", function(bt)
									a0.SORokaFarm = bt and _T or _F
									if bt then
										bk.setStatus("Running")
									else
										bk.setStatus("Idle")
										bh.setMainStatus("Idle")
									end
								end)
								bh.attachDropdown(bs, "SORokaOrder", {
									Text = "Plant Order",
									Description = "Higher grades give better Rokaka but grow slower",
									Values = { "Highest Grade First", "Lowest Grade First" },
									Default = a0.SORokaOrder or "Highest Grade First",
									Callback = function(v)
										a0.SORokaOrder = _ts(v or "Highest Grade First")
									end,
								})
								bh.attachDropdown(bs, "SORokaFertGrade", {
									Text = "Fertilize Grade",
									Description = "Only on Rokaka grown from this grade of seed or better",
									Values = { "Highest Grade First", "S", "A", "B", "C", "D", "E", "F", "Any" },
									Default = a0.SORokaFertGrade or "Highest Grade First",
									Callback = function(v)
										a0.SORokaFertGrade = _ts(v or "Highest Grade First")
									end,
								})
								bh.attachToggle(bs, "SORokaBuyFert", {
									Text = "Buy Fertilizer",
									Description = "Buys one at Big Chop if you have none",
									Default = a0.SORokaBuyFert ~= _F,
									Callback = function(v)
										a0.SORokaBuyFert = v and _T or _F
									end,
								})
								bh.attachSlider(bs, "SORokaKeepCash", {
									Text = "Keep Cash (Dalas)",
									Default = _tn(a0.SORokaKeepCash) or 2500,
									Min = 0,
									Max = 50000,
									Decimals = 0,
									Callback = function(v)
										a0.SORokaKeepCash = _tn(v) or 2500
									end,
								})
								bh.attachSlider(bs, "SORokaKeepSeeds", {
									Text = "Keep Seeds",
									Description = "Buys until you have this many Rokaka Seeds",
									Default = _tn(a0.SORokaKeepSeeds) or 5,
									Min = 0,
									Max = 30,
									Decimals = 0,
									Callback = function(v)
										a0.SORokaKeepSeeds = _tn(v) or 5
									end,
								})
								bh.attachDropdown(bs, "SORokaSpot", {
									Text = "Wait Spot",
									Description = "Where you stand while it grows",
									Values = { "By Your Pots", "Where You Are", "Custom Spot" },
									Default = a0.SORokaSpot or "By Your Pots",
									Callback = function(v)
										a0.SORokaSpot = _ts(v or "By Your Pots")
										bk.State.WaitingSpot = nil
									end,
								})
								bh.attachSlider(bs, "SORokaAvoidDist", {
									Text = "Avoid Player Range",
									Description = "Waits in the garden's quietest corner when someone's close",
									Default = _tn(a0.SORokaAvoidDist) or 60,
									Min = 10,
									Max = 200,
									Decimals = 0,
									Callback = function(v)
										a0.SORokaAvoidDist = _tn(v) or 60
									end,
								})
								bh.attachToggle(bs, "SORokaWalk", {
									Text = "Walk Instead of TP",
									Description = "Walks between your pots and Big Chop instead of teleporting",
									Default = a0.SORokaWalk == _T,
									Callback = function(v)
										a0.SORokaWalk = v and _T or _F
									end,
								})
								bh.attachButton(bs, {
									Text = "Open Big Chop Shop",
									Callback = function()
										local bt = bk.openShop()
										if bt then
											local bu = bk.parseRokakaOffers(bt)
											bh.notify("Big Chop", _sf("Shop opened (%d Rokaka offers)", #bu), 3, "Info")
										else
											bh.notify("Big Chop", "Shop rotation unavailable right now", 3, "Info")
										end
									end,
								})
								bh.attachButton(bs, {
									Text = "Buy Pot & Dirt",
									Callback = function()
										bk.buyPotAndDirt()
									end,
								})
								bh.attachButton(bs, {
									Text = "Sell Harvest at Big Chop",
									Callback = function()
										bk.sellHarvestAtBigChop()
									end,
								})
								bh.attachButton(bs, {
									Text = "Garden Craft Now",
									Callback = function()
										bk.craftItem("Mysterious Arrow")
									end,
								})
							end
							local bt = bh.findOrAddGroupbox(a1, "Gang Jobs, Gifts & Codes", "users")
							if bt then
								bl.State.Label = bh.attachLabel(bt, "Gang: Ready")
								bh.attachDropdown(bt, "SOGangJobPicks", {
									Text = "Gang Jobs To Take",
									Description = "Which jobs it takes (only when something can do them)",
									Values = { "Bounties", "Deposits", "Shipment", "Recovery", "TendedCrop" },
									Multi = _T,
									Default = type(a0.SOGangJobPicks) == "table" and a0.SOGangJobPicks or {},
									Callback = function(v)
										a0.SOGangJobPicks = type(v) == "table" and v or {}
									end,
								})
								bh.attachToggle(bt, "SOGangDeposit", {
									Text = "Pay Deposits",
									Description = "Fill the Coffers: puts 500 of your own dalas in the gang bank, 3 times, once a day",
									Default = a0.SOGangDeposit == _T,
									Callback = function(v)
										a0.SOGangDeposit = v and _T or _F
									end,
								})
								bh.attachButton(bt, {
									Text = "Bring Out Gang Base",
									Description = "Claims a free plot for your gang's base and Greenhouse (3x Roka growth)",
									Callback = function()
										local bu = bk.bringOutGangBase()
										if bu then
											bh.notify("Gang Base", "Gang base active: " .. _ts(bu.Name), 3, "Info")
										else
											bh.notify("Gang Base", "No free plot or GangId unavailable", 3, "Info")
										end
									end,
								})
								bh.attachButton(bt, {
									Text = "Refresh Gang Data",
									Callback = function()
										bl.refreshSnapshot(_T)
										bh.notify("Gang", "Requested gang board snapshot", 2.5, "Info")
									end,
								})
								bh.attachButton(bt, {
									Text = "Deliver Gang Crate",
									Callback = function()
										local bu = bl.getActiveJobKind()
										bl.runCrateDelivery(bu == "Recovery" and "Meryl" or "Big Chop")
									end,
								})
							end
						end
						if a2 then
							local bs = bh.findOrAddGroupbox(a2, "Movement", "move")
							if bs then
								bh.attachDropdown(bs, "SOFlyMode", {
									Text = "Fly Mode",
									Values = { "BodyVelocity", "CFrame" },
									Default = a0.SOFlyMode or "BodyVelocity",
									Callback = function(v)
										a0.SOFlyMode = _ts(v or "BodyVelocity")
									end,
								})
								bh.attachSlider(bs, "SOJumpHeight", {
									Text = "Jump Height",
									Description = "How high you jump",
									Default = _tn(a0.SOJumpHeight) or 52,
									Min = 20,
									Max = 200,
									Decimals = 0,
									Callback = function(v)
										a0.SOJumpHeight = _tn(v) or 52
									end,
								})
								bh.attachToggle(bs, "SOJumpUnlock", {
									Text = "Ignore Jump Lock",
									Description = "Jump even when the game stops you",
									Default = a0.SOJumpUnlock == _T,
									Callback = function(v)
										a0.SOJumpUnlock = v and _T or _F
										if v then
											bj.applyJumpUnlock(bh.getHumanoid())
										end
									end,
								})
								bh.attachToggle(bs, "SOBunnyHop", {
									Text = "Bunny Hop",
									Description = "Jump again the instant you land",
									Default = a0.SOBunnyHop == _T,
									Callback = function(v)
										a0.SOBunnyHop = v and _T or _F
									end,
								})
								bh.attachToggle(bs, "SOSpinbot", {
									Text = "Spinbot",
									Default = a0.SOSpinbot == _T,
									Callback = function(v)
										a0.SOSpinbot = v and _T or _F
									end,
								})
								bh.attachSlider(bs, "SOSpinSpeed", {
									Text = "Spin Speed",
									Default = _tn(a0.SOSpinSpeed) or 20,
									Min = 1,
									Max = 80,
									Decimals = 0,
									Callback = function(v)
										a0.SOSpinSpeed = _tn(v) or 20
									end,
								})
							end
							local bt = bh.findOrAddGroupbox(a2, "Physics, Defense & Retreat", "shield")
							if bt then
								local bu = bh.attachLabel(bt, "Retreat spot: none")
								bh.attachToggle(bt, "SOFreeze", {
									Text = "Freeze / Anchor Character",
									Default = a0.SOFreeze == _T,
									Callback = function(v)
										bj.setFreeze(v)
									end,
								})
								bh.attachToggle(bt, "SONoRagdoll", {
									Text = "Anti Ragdoll / PlatformStand",
									Default = a0.SONoRagdoll == _T,
									Callback = function(v)
										a0.SONoRagdoll = v and _T or _F
									end,
								})
								bh.attachToggle(bt, "SONoDashCooldown", {
									Text = "No Dash Cooldown",
									Default = a0.SONoDashCooldown == _T,
									Callback = function(v)
										a0.SONoDashCooldown = v and _T or _F
									end,
								})
								bh.attachToggle(bt, "SOAntiFling", {
									Text = "Anti Fling",
									Default = a0.SOAntiFling == _T,
									Callback = function(v)
										a0.SOAntiFling = v and _T or _F
									end,
								})
								bh.attachToggle(bt, "SONoKillbricks", {
									Text = "No Killbricks / Traps",
									Description = "Walk over traps and kill parts",
									Default = a0.SONoKillbricks == _T,
									Callback = function(v)
										bi.setKillbricksDisabled(v)
									end,
								})
								bh.attachToggle(bt, "SOAutoRetreat", {
									Text = "Auto Retreat",
									Default = a0.SOAutoRetreat == _T,
									Callback = function(v)
										a0.SOAutoRetreat = v and _T or _F
									end,
								})
								bh.attachSlider(bt, "SORetreatAt", {
									Text = "Retreat At HP",
									Default = _tn(a0.SORetreatAt) or 25,
									Min = 5,
									Max = 85,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										a0.SORetreatAt = _tn(v) or 25
									end,
								})
								bh.attachButton(bt, {
									Text = "Set Retreat Spot",
									Description = "Copies where you're standing",
									Callback = function()
										local bw = bh.getRoot()
										if bw then
											a0.RetreatPos = bw.CFrame
											if bu and type(bu.SetText) == "function" then
												bu:SetText(
													_sf(
														"Retreat spot: %.0f, %.0f, %.0f",
														bw.Position.X,
														bw.Position.Y,
														bw.Position.Z
													)
												)
											end
											bh.notify("Retreat", "Retreat spot updated", 2.5, "Info")
										else
											bh.notify("Retreat", "Character not loaded", 2.5, "Info")
										end
									end,
								})
								bh.attachButton(bt, {
									Text = "Clear Retreat Spot",
									Description = "Forgets your retreat spot",
									Callback = function()
										a0.RetreatPos = nil
										if bu and type(bu.SetText) == "function" then
											bu:SetText("Retreat spot: none")
										end
									end,
								})
							end
							local bu = bh.findOrAddGroupbox(a2, "Travel, NPCs & HUBER", "compass")
							if bu then
								bh.attachSlider(bu, "SOTravelSpeed", {
									Text = "Travel Speed",
									Default = _tn(a0.SOTravelSpeed) or 250,
									Min = 60,
									Max = 500,
									Decimals = 0,
									Suffix = " studs/s",
									Callback = function(v)
										a0.SOTravelSpeed = _tn(v) or 250
									end,
								})
								bh.attachToggle(bu, "SOWalkAll", {
									Text = "Walk Everywhere",
									Description = "Walks you to every spot instead of blinking there",
									Default = a0.SOWalkAll == _T,
									Callback = function(v)
										a0.SOWalkAll = v and _T or _F
									end,
								})
								bh.attachToggle(bu, "SOUnderground", {
									Text = "Underground Travel",
									Default = a0.SOUnderground == _T,
									Callback = function(v)
										a0.SOUnderground = v and _T or _F
									end,
								})
								bh.attachToggle(bu, "SOHuberStop", {
									Text = "Auto Ride HUBER",
									Description = "Automatically boards active HUBER rides",
									Default = a0.SOHuberStop == _T,
									Callback = function(v)
										a0.SOHuberStop = v and _T or _F
									end,
								})
								bh.attachToggle(bu, "SORejoinSpot", {
									Text = "Rejoin Same Spot",
									Description = "Rejoins and puts you back here",
									Default = a0.SORejoinSpot == _T,
									Callback = function(v)
										a0.SORejoinSpot = v and _T or _F
									end,
								})
								bh.attachButton(bu, {
									Text = "Scan Areas & NPCs",
									Callback = function()
										local bw = bm.scanMapPoints()
										bh.notify("Travel", _sf("Indexed %d map points", #bw), 2.5, "Info")
									end,
								})
								bh.attachButton(bu, {
									Text = "Save Current Spot",
									Callback = function()
										bm.saveCurrentSpot("Default")
									end,
								})
								bh.attachButton(bu, {
									Text = "TP Saved Spot",
									Callback = function()
										bm.teleportSavedSpot("Default")
									end,
								})
								bh.attachButton(bu, {
									Text = "Board Nearest Vehicle / Raft",
									Callback = function()
										bo.boardNearest()
									end,
								})
								bh.attachButton(bu, {
									Text = "Exit Current Vehicle",
									Callback = function()
										bo.exitVehicle()
									end,
								})
							end
							local bw =
								bh.findOrAddGroupbox(a2, "Camera, Click TP & World Interaction", "mouse-pointer-click")
							if bw then
								bh.attachToggle(bw, "SOClickTP", {
									Text = "Click TP",
									Description = "Ctrl + click to teleport there",
									Default = a0.SOClickTP == _T,
									Callback = function(v)
										a0.SOClickTP = v and _T or _F
									end,
								})
								bh.attachToggle(bw, "SOFreecam", {
									Text = "Freecam",
									Description = "Detach and fly your camera",
									Default = a0.SOFreecam == _T,
									Callback = function(v)
										bj.setFreecam(v)
									end,
								})
								bh.attachSlider(bw, "SOFreecamSpeed", {
									Text = "Freecam Speed",
									Default = _tn(a0.SOFreecamSpeed) or 80,
									Min = 10,
									Max = 300,
									Decimals = 0,
									Callback = function(v)
										a0.SOFreecamSpeed = _tn(v) or 80
									end,
								})
								bh.attachToggle(bw, "SOThirdPerson", {
									Text = "Force 3rd Person",
									Description = "Stays zoomed out when the game forces first person",
									Default = a0.SOThirdPerson == _T,
									Callback = function(v)
										a0.SOThirdPerson = v and _T or _F
									end,
								})
								bh.attachDropdown(bw, "SOPlaceTravelTarget", {
									Text = "Place Travel Target",
									Values = { "Main World", "Train Raid", "Highway Star", "77 Rings", "Howler" },
									Default = a0.SOPlaceTravelTarget or "Main World",
									Callback = function(v)
										a0.SOPlaceTravelTarget = _ts(v or "Main World")
									end,
								})
								bh.attachButton(bw, {
									Text = "Travel To Place",
									Callback = function()
										bm.travelToPlace(bh.getFlag("SOPlaceTravelTarget", "Main World"))
									end,
								})
								bh.attachButton(bw, {
									Text = "Fire Nearest Prompt",
									Callback = function()
										local pr = bi.findNearestPrompt(45)
										if pr then
											bi.usePrompt(pr, 0.15)
											bh.notify(
												"Interact",
												"Triggered prompt: "
													.. _ts(pr.ObjectText ~= "" and pr.ObjectText or pr.Name),
												2.5,
												"Info"
											)
										else
											bh.notify(
												"Interact",
												"No enabled ProximityPrompt within 45 studs",
												2.5,
												"Info"
											)
										end
									end,
								})
								bh.attachButton(bw, {
									Text = "Click Nearest Detector",
									Callback = function()
										local cd = bi.findNearestClickDetector(45)
										if cd then
											bi.useClickDetector(cd)
											bh.notify(
												"Interact",
												"Clicked detector on " .. _ts(cd.Parent and cd.Parent.Name or "Object"),
												2.5,
												"Info"
											)
										else
											bh.notify("Interact", "No ClickDetector within 45 studs", 2.5, "Info")
										end
									end,
								})
								bh.attachButton(bw, {
									Text = "Touch Nearest Item",
									Callback = function()
										local bx = bi.findNearestTouchItem(45)
										if bx then
											bi.touchPart(bx)
											bh.notify("Interact", "Touched " .. _ts(bx.Name), 2.5, "Info")
										else
											bh.notify(
												"Interact",
												"No touchable world item within 45 studs",
												2.5,
												"Info"
											)
										end
									end,
								})
							end
							local bx = bh.findOrAddGroupbox(a2, "Stands & Character Gear", "person-standing")
							if bx then
								bq.Labels.Info = bh.attachLabel(bx, "Stand: None (Sheathed)")
								bh.attachToggle(bx, "SOAutoSummon", {
									Text = "Keep Stand Out",
									Description = "Keeps your stand out automatically",
									Default = a0.SOAutoSummon == _T,
									Callback = function(v)
										a0.SOAutoSummon = v and _T or _F
									end,
								})
								bh.attachToggle(bx, "SOAutoEquipBest", {
									Text = "Auto Equip Best Gear",
									Description = "Wears your best jacket, pants and accessories by total stats",
									Default = a0.SOAutoEquipBest == _T,
									Callback = function(v)
										a0.SOAutoEquipBest = v and _T or _F
									end,
								})
								bh.attachToggle(bx, "SOAutoCloak", {
									Text = "Auto Cloak",
									Description = "Puts your Cloak back on whenever it's off",
									Default = a0.SOAutoCloak == _T,
									Callback = function(v)
										a0.SOAutoCloak = v and _T or _F
									end,
								})
								bh.attachDropdown(bx, "SOStandStorageSlot", {
									Text = "Stand Storage Slot",
									Values = { "Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5" },
									Default = a0.SOStandStorageSlot or "Slot 1",
									Callback = function(v)
										a0.SOStandStorageSlot = _ts(v or "Slot 1")
									end,
								})
								bh.attachButton(bx, {
									Text = "Summon / Toggle Stand",
									Callback = function()
										bq.toggleSummon()
										bq.refreshLabel()
									end,
								})
								bh.attachButton(bx, {
									Text = "Swap Stand Storage",
									Callback = function()
										bq.swapStorage(bh.getFlag("SOStandStorageSlot", "Slot 1"))
									end,
								})
								bh.attachButton(bx, {
									Text = "Equip Best Accessories",
									Callback = function()
										bq.equipBestGear()
									end,
								})
							end
							bh.hookControlChanged("SOAntiVoid", function(v)
								bj.setAntiVoid(v)
							end)
						end
					end
					do
						local bh = bf.Utils
						local bi = bf.Physics
						local bj = bf.Garden
						local bk = bf.Gang
						local bl = bf.Travel
						local bm = bf.Huber
						local bn = bf.Stands
						local bo = 0
						_tin(S.StepHooks, {
							name = "Mod04_GardenTravelPhysicsStep",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								bi.stepHeartbeat(dt)
								bl.stepDeathPosTracker()
								bl.stepRejoinSpot()
								bl.stepThirdPerson()
								bm.stepAutoRide()
								bn.stepAutoSummon()
								if bh.getFlag("SOAutoEquipBest", _F) then
									bn.equipBestGear()
								end
								if bh.getFlag("SOAutoCloak", _F) then
									bn.maintainCloak()
								end
								local bq = bh.now()
								if bq - bo >= 2.0 then
									bo = bq
									bn.refreshLabel()
								end
								bj.stepRokaFarm()
								bk.stepGangJobs()
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod04_GardenTravelPhysicsRender",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								bi.stepRender(dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							bi.cleanup()
							bh.disconnectAll()
							bj.setStatus("Idle")
							bk.setStatus("Ready")
							bf.Runtime.ActivePlaceTravel = _F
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
					if type(aW) ~= "table" then
						return
					end
					local aX = aW.Library
					local aY = aW.Window
					local aZ = aW.Tabs or {}
					local S = aW.S or {}
					local a0 = aW.State or S.State or {}
					local a1 = aW.Connections or S.Connections or {}
					local a2 = aW.EspObjects or {}
					local a3 = aW.SavedOriginals or {}
					S.State = S.State or a0
					S.Connections = S.Connections or a1
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local a4 = _ts(aW.CLEAN_SLUG or "STAND_OUT")
					local a5 = aW.KNOWN_BOSSES or { "Jotaro", "DIO", "Highway Star", "Howler", "Kira", "Diavolo" }
					local a6 = aW.ITEM_LIST
						or {
							"Mysterious Arrow",
							"Rokaka",
							"Mysterious Fertilizer",
							"Arrow Part",
							"Cash Case",
							"Metal Detector",
							"Garden Pot",
							"Peach",
							"Highway Star Chip",
							"Keicho's Earrings",
						}
					local a7 = aW.NPC_NAMES
						or { "Big Chop", "Petyr", "Lenny", "D'Arby", "Jodio", "Wandering Trader", "Verity" }
					local function a8(a9)
						if game and type(game.GetService) == "function" then
							local ok, a_ = _pc(game.GetService, game, a9)
							if ok and a_ then
								return a_
							end
						end
						return nil
					end
					local a9 = aW.Players or a8("Players")
					local a_ = aW.ReplicatedStorage or a8("ReplicatedStorage")
					local ba = aW.RunService or a8("RunService")
					local bc = aW.TweenService or a8("TweenService")
					local bd = aW.UserInputService or a8("UserInputService")
					local be = aW.ProximityPromptService or a8("ProximityPromptService")
					local bf = aW.TeleportService or a8("TeleportService")
					local bh = aW.HttpService or a8("HttpService")
					local bi = aW.Lighting or a8("Lighting")
					local bj = aW.VirtualUser or a8("VirtualUser")
					local bk = a8("MarketplaceService")
					local bl = a8("GuiService")
					local bm = a8("Stats")
					local bn = a8("CoreGui")
					local bo = aW.LocalPlayer or (a9 and a9.LocalPlayer)
					aW.VisualsServerExt = aW.VisualsServerExt or {}
					local bq = aW.VisualsServerExt
					local M5 = {
						SettingFlag = {},
						LocalConns = {},
						FontMap = {},
						FontLabels = {},
						CurrentFontName = "GothamBold",
						EspHud = {
							ScreenGui = nil,
							Holder = nil,
							Cache = {},
							Tracers = {},
							LastFastUpdate = 0,
							LastSlowUpdate = 0,
							LastDrawnAt = 0,
						},
						WorldEspKeys = {},
						LightingSaved = nil,
						AtmosphereSaved = {},
						PostEffectSaved = {},
						AmbientSaved = nil,
						Freecam = { Active = _F, CF = nil, Yaw = 0, Pitch = 0, SavedType = nil, SavedSubject = nil },
						Spectate = { Active = _F, TargetName = "", SavedSubject = nil, LastLerpCF = nil, LastCheckAt = 0 },
						HiddenMapParts = {},
						HiddenMapTextures = {},
						HiddenPlayers = {},
						PotatoSaved = { Particles = {}, Effects = {}, Terrain = nil },
						Identity = { Active = _F, Alias = "", Substitutions = {}, SavedTexts = {}, TextConns = {}, Hooked = _F },
						HideScreen = { Gui = nil, TitleLabel = nil, StatusLabel = nil, StatsLabel = nil, ServerLabel = nil },
						NearbyAlertedAt = {},
						StaffAlertedAt = {},
						JoinLeaveLogs = {},
						WorldEventSeen = {},
						PromptSaved = {},
						AntiKickInstalled = _F,
						LastSafeCFrame = nil,
						PublicBrowser = { Servers = {}, MapByLabel = {}, SelectedLabel = nil, LastFetchAt = 0 },
						ServerMeta = {
							PlaceName = "STAND OUT",
							LoadedAt = os.clock(),
							Leaving = _F,
							LastShutdownHopAt = 0,
							LastHopConfirmAt = 0,
						},
						Session = {
							StartedAt = os.clock(),
							GainedTotal = 0,
							GainedBy = {},
							BossesKilled = 0,
							RaidsCleared = 0,
							BountiesDone = 0,
							WebhookCooldowns = {},
						},
						Labels = {},
						Perf = { FpsAccum = 0, FpsFrames = 0, FpsValue = 60 },
						StepAcc = { Fast02 = 0, Mid05 = 0, Slow10 = 0, Slow25 = 0 },
					}
					local function bs(bt)
						if type(bt) ~= "string" or #bt == 0 then
							return nil
						end
						if type(_G) == "table" then
							local bu = _rg(_G, bt)
							if bu ~= nil then
								return bu
							end
							local bw = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bw) == "function" then
								local ok, bx = _pc(bw)
								if ok and type(bx) == "table" then
									local gv = _rg(bx, bt)
									if gv ~= nil then
										return gv
									end
								end
							end
						end
						return nil
					end
					local function bt(bu, bw, bx, by)
						if aX and type(aX.Notify) == "function" then
							_pc(function()
								aX:Notify({
									Title = _ts(bu or "Katalyst"),
									Description = _ts(bw or ""),
									Time = _tn(bx) or 3,
									Type = by,
								})
							end)
						end
					end
					local function bu(bw, fn, ...)
						if type(fn) ~= "function" then
							return _F, nil
						end
						local ok, bx, by = _pc(fn, ...)
						if not ok then
							return _F, bx
						end
						return _T, bx, by
					end
					local function bw(bx, by)
						if a0[bx] ~= nil then
							return a0[bx]
						end
						if aX and aX.Flags and aX.Flags[bx] ~= nil then
							return aX.Flags[bx]
						end
						if aX and aX.Options and aX.Options[bx] and aX.Options[bx].Value ~= nil then
							return aX.Options[bx].Value
						end
						if aX and aX.Toggles and aX.Toggles[bx] and aX.Toggles[bx].Value ~= nil then
							return aX.Toggles[bx].Value
						end
						return by
					end
					local function bx(by)
						if not aX then
							return _F
						end
						local bz = (aX.Options == nil) or (aX.Options[by] == nil)
						local bA = (aX.Toggles == nil) or (aX.Toggles[by] == nil)
						return bz and bA
					end
					local function by(bz, bA)
						if M5.SettingFlag[bz] then
							return _F
						end
						if not aX or not aX.Options then
							a0[bz] = bA
							return _T
						end
						local bB = aX.Options[bz] or (aX.Toggles and aX.Toggles[bz])
						if type(bB) == "table" and type(bB.SetValue) == "function" then
							if bB.Value ~= bA then
								M5.SettingFlag[bz] = _T
								_pc(function()
									bB:SetValue(bA)
								end)
								M5.SettingFlag[bz] = nil
							end
							return _T
						end
						a0[bz] = bA
						return _F
					end
					local function bz(bA, bB)
						if not bB then
							return nil
						end
						if bA then
							local bC = a1[bA]
							if
								bC
								and (
									_tf(bC) == "RBXScriptConnection"
									or (type(bC) == "table" and type(bC.Disconnect) == "function")
								)
							then
								_pc(function()
									bC:Disconnect()
								end)
							end
							a1[bA] = bB
						else
							_tin(M5.LocalConns, bB)
						end
						return bB
					end
					local function bA(bB)
						if bB then
							local bC = a1[bB]
							if
								bC
								and (
									_tf(bC) == "RBXScriptConnection"
									or (type(bC) == "table" and type(bC.Disconnect) == "function")
								)
							then
								_pc(function()
									bC:Disconnect()
								end)
							end
							a1[bB] = nil
							return
						end
						for i = #M5.LocalConns, 1, -1 do
							local c = M5.LocalConns[i]
							M5.LocalConns[i] = nil
							if c and type(c.Disconnect) == "function" then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
					end
					local function bB()
						local bC = bs("gethui")
						if type(bC) == "function" then
							local ok, bD = _pc(bC)
							if ok and bD then
								return bD
							end
						end
						if bn then
							local bD = _pc(function()
								local bE = _iw("Folder")
								bE.Name = "__ZeroProbe"
								bE.Parent = bn
								bE:Destroy()
							end)
							if bD then
								return bn
							end
						end
						if bo and type(bo.FindFirstChildOfClass) == "function" then
							return bo:FindFirstChildOfClass("PlayerGui")
						end
						return nil
					end
					local function bC()
						if workspace ~= nil then
							return workspace.CurrentCamera
						end
						return nil
					end
					local function bD(bE)
						local bF = bE or bo
						if not bF then
							return nil
						end
						local ok, ch = _pc(function()
							return bF.Character
						end)
						if ok and _tf(ch) == "Instance" then
							return ch
						end
						return nil
					end
					local function bE(bF)
						local c = bF or bD()
						if not c or _tf(c) ~= "Instance" then
							return nil
						end
						if type(c.FindFirstChildOfClass) == "function" then
							return c:FindFirstChildOfClass("Humanoid")
						end
						return nil
					end
					local function bF(bG)
						local c = bG or bD()
						if not c or _tf(c) ~= "Instance" then
							return nil
						end
						if type(c.FindFirstChild) == "function" then
							return c:FindFirstChild("HumanoidRootPart")
								or c:FindFirstChild("Torso")
								or c:FindFirstChild("UpperTorso")
								or c.PrimaryPart
						end
						return nil
					end
					local function bG(bH)
						if _tf(bH) == "Vector3" then
							return bH
						end
						if _tf(bH) == "CFrame" then
							return bH.Position
						end
						if _tf(bH) ~= "Instance" then
							return nil
						end
						if bH:IsA("Player") then
							local ch = bD(bH)
							if not ch then
								return nil
							end
							bH = ch
						end
						if not bH.Parent then
							return nil
						end
						if bH:IsA("BasePart") then
							return bH.Position
						end
						if bH:IsA("Attachment") then
							return bH.WorldPosition
						end
						if bH:IsA("Model") then
							local bI = type(bH.FindFirstChild) == "function"
								and (bH:FindFirstChild("HumanoidRootPart") or bH.PrimaryPart)
							if bI and bI:IsA("BasePart") then
								return bI.Position
							end
							local bJ, bK = _pc(bH.GetPivot, bH)
							if bJ and bK then
								return bK.Position
							end
						end
						if type(bH.FindFirstChildWhichIsA) == "function" then
							local bI = bH:FindFirstChildWhichIsA("BasePart", _T)
							if bI then
								return bI.Position
							end
						end
						return nil
					end
					local function bH(bI, bJ, bK)
						if not bI or type(bI.AddToggle) ~= "function" or not bx(bJ) then
							return nil
						end
						return bI:AddToggle(bJ, bK)
					end
					local function bI(bJ, bK, bL)
						if not bJ or type(bJ.AddSlider) ~= "function" or not bx(bK) then
							return nil
						end
						return bJ:AddSlider(bK, bL)
					end
					local function bJ(bK, bL, bM)
						if not bK or type(bK.AddDropdown) ~= "function" or not bx(bL) then
							return nil
						end
						return bK:AddDropdown(bL, bM)
					end
					local function bK(bL, bM, bN)
						if not bL or type(bL.AddInput) ~= "function" or not bx(bM) then
							return nil
						end
						return bL:AddInput(bM, bN)
					end
					local function bL(bM, bN, bO)
						if not bM or type(bM.AddColorPicker) ~= "function" or not bx(bN) then
							return nil
						end
						return bM:AddColorPicker(bN, bO)
					end
					do
						local bM = {
							GothamBold = { enum = Enum.Font.GothamBold },
							JetBrainsMono = {
								enum = Enum.Font.Code,
								url = "https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/fonts/ttf/JetBrainsMono-Medium.ttf",
								file = "KatalystHub/assets/fonts/JetBrainsMono-Medium.ttf",
							},
							Rajdhani = {
								enum = Enum.Font.GothamMedium,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/rajdhani/Rajdhani-Medium.ttf",
								file = "KatalystHub/assets/fonts/Rajdhani-Medium.ttf",
							},
							Righteous = {
								enum = Enum.Font.GothamBold,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/righteous/Righteous-Regular.ttf",
								file = "KatalystHub/assets/fonts/Righteous-Regular.ttf",
							},
							Anton = {
								enum = Enum.Font.GothamBlack,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/anton/Anton-Regular.ttf",
								file = "KatalystHub/assets/fonts/Anton-Regular.ttf",
							},
							Audiowide = {
								enum = Enum.Font.SciFi,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/audiowide/Audiowide-Regular.ttf",
								file = "KatalystHub/assets/fonts/Audiowide-Regular.ttf",
							},
							Orbitron = {
								enum = Enum.Font.SciFi,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/orbitron/Orbitron%5Bwght%5D.ttf",
								file = "KatalystHub/assets/fonts/Orbitron.ttf",
							},
							ChakraPetch = {
								enum = Enum.Font.SciFi,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/chakrapetch/ChakraPetch-Medium.ttf",
								file = "KatalystHub/assets/fonts/ChakraPetch-Medium.ttf",
							},
							ShareTechMono = {
								enum = Enum.Font.Code,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/sharetechmono/ShareTechMono-Regular.ttf",
								file = "KatalystHub/assets/fonts/ShareTechMono-Regular.ttf",
							},
							SpaceMono = {
								enum = Enum.Font.Code,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/spacemono/SpaceMono-Regular.ttf",
								file = "KatalystHub/assets/fonts/SpaceMono-Regular.ttf",
							},
							Silkscreen = {
								enum = Enum.Font.Arcade,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/silkscreen/Silkscreen-Regular.ttf",
								file = "KatalystHub/assets/fonts/Silkscreen-Regular.ttf",
							},
							VT323 = {
								enum = Enum.Font.Arcade,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/vt323/VT323-Regular.ttf",
								file = "KatalystHub/assets/fonts/VT323-Regular.ttf",
							},
							Poppins = {
								enum = Enum.Font.Gotham,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/poppins/Poppins-Medium.ttf",
								file = "KatalystHub/assets/fonts/Poppins-Medium.ttf",
							},
							Barlow = {
								enum = Enum.Font.SourceSansSemibold,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/barlow/Barlow-Medium.ttf",
								file = "KatalystHub/assets/fonts/Barlow-Medium.ttf",
							},
							RussoOne = {
								enum = Enum.Font.GothamBold,
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/russoone/RussoOne-Regular.ttf",
								file = "KatalystHub/assets/fonts/RussoOne-Regular.ttf",
							},
							Minecraftia = {
								enum = Enum.Font.Arcade,
								url = "https://raw.githubusercontent.com/i77lhm/storage/main/fonts/Minecraftia-Regular.ttf",
								file = "KatalystHub/assets/fonts/Minecraftia-Regular.ttf",
							},
							Code = { enum = Enum.Font.Code },
							RobotoMono = { enum = Enum.Font.RobotoMono },
							SourceSansBold = { enum = Enum.Font.SourceSansBold },
							Ubuntu = { enum = Enum.Font.Ubuntu },
						}
						local bN = {
							"GothamBold",
							"JetBrainsMono",
							"Rajdhani",
							"Righteous",
							"Anton",
							"Audiowide",
							"Orbitron",
							"ChakraPetch",
							"ShareTechMono",
							"SpaceMono",
							"Silkscreen",
							"VT323",
							"Poppins",
							"Barlow",
							"RussoOne",
							"Minecraftia",
							"Code",
							"RobotoMono",
							"SourceSansBold",
							"Ubuntu",
						}
						local function bO(s)
							return (_ts(s or ""):gsub("^%s*(.-)%s*$", "%1"))
						end
						local function bP(bQ)
							local d = _tn(bQ)
							if not d or d ~= d or d == math.huge then
								return "-"
							end
							return _sf("%dm", _mf(d + 0.5))
						end
						local function bQ(bR)
							local bS = _mx(0, _mf(_tn(bR) or 0))
							local h = _mf(bS / 3600)
							local m = _mf((bS % 3600) / 60)
							local s = bS % 60
							if h > 0 then
								return _sf("%dh %02dm", h, m)
							elseif m > 0 then
								return _sf("%dm %02ds", m, s)
							end
							return _sf("%ds", s)
						end
						local function bR(bS)
							local bT = bs("readfile")
							local bU = bs("isfile")
							if type(bT) ~= "function" or not bh then
								return nil
							end
							if type(bU) == "function" then
								local bV, bW = _pc(bU, bS)
								if not bV or not bW then
									return nil
								end
							end
							local bV, bW = _pc(bT, bS)
							if not bV or type(bW) ~= "string" or #bW == 0 then
								return nil
							end
							local bX, bY = _pc(bh.JSONDecode, bh, bW)
							if bX and type(bY) == "table" then
								return bY
							end
							return nil
						end
						local function bS(bT, bU)
							local bV = bs("writefile")
							local bW = bs("makefolder")
							if type(bV) ~= "function" or not bh then
								return _F
							end
							if type(bW) == "function" then
								_pc(bW, "KatalystHub")
								_pc(bW, "KatalystHub/StandOut")
							end
							local bX, bY = _pc(bh.JSONEncode, bh, bU)
							if not bX or type(bY) ~= "string" then
								return _F
							end
							local bZ = _pc(bV, bT, bY)
							return bZ and _T or _F
						end
						local function bT()
							local bU = bs("request")
							if type(bU) == "function" then
								return bU
							end
							local bV = bs("http_request")
							if type(bV) == "function" then
								return bV
							end
							local bW = bs("syn")
							if type(bW) == "table" and type(bW.request) == "function" then
								return bW.request
							end
							local bX = bs("http")
							if type(bX) == "table" and type(bX.request) == "function" then
								return bX.request
							end
							return nil
						end
						local function bU(bV)
							local bW = bT()
							if bW then
								local ok, bX = _pc(bW, bV)
								if ok and type(bX) == "table" then
									return _T, bX
								end
							end
							if bV and bV.Method == "GET" and game and type(game.HttpGet) == "function" then
								local ok, bX = _pc(game.HttpGet, game, bV.Url)
								if ok and type(bX) == "string" then
									return _T, { StatusCode = 200, Body = bX }
								end
							end
							return _F, nil
						end
						local function bV(bW, bX)
							local bY = bT()
							local bZ = bs("writefile")
							local b0 = bs("makefolder")
							local b1 = bs("getcustomasset")
							if type(bY) ~= "function" or type(bZ) ~= "function" or type(b1) ~= "function" then
								return nil
							end
							local b2, b3 = _pc(bY, { Url = bW, Method = "GET" })
							if not b2 or type(b3) ~= "table" or b3.StatusCode ~= 200 or type(b3.Body) ~= "string" then
								return nil
							end
							if type(b0) == "function" then
								_pc(b0, "KatalystHub")
								_pc(b0, "KatalystHub/assets")
							end
							local b4 = _sf("KatalystHub/assets/%s.png", _ts(bX or "asset"):gsub("[^%w_%-]", "_"))
							local b5 = _pc(bZ, b4, b3.Body)
							if not b5 then
								return nil
							end
							local b6, b7 = _pc(b1, b4)
							if b6 and type(b7) == "string" and #b7 > 0 then
								return b7
							end
							return nil
						end
						local function bW(bX)
							local bY = bM[_ts(bX or "GothamBold")]
							if bY and bY.enum then
								return bY.enum
							end
							return Enum.Font.GothamBold
						end
						local function bX(bY)
							local bZ = _ts(bY or "GothamBold")
							if M5.FontMap[bZ] then
								return M5.FontMap[bZ]
							end
							local b0 = bM[bZ]
							local b1 = (b0 and b0.enum) or Enum.Font.GothamBold
							if b0 and b0.url and b0.file then
								local b2 = bs("isfile")
								local b3 = bs("writefile")
								local b4 = bs("makefolder")
								local b5 = bs("getcustomasset")
								if type(b3) == "function" and type(b5) == "function" then
									local b6 = _F
									if type(b2) == "function" then
										local b7, b8 = _pc(b2, b0.file)
										b6 = b7 and b8 == _T
									end
									if not b6 then
										local b7, b8 = bU({ Url = b0.url, Method = "GET" })
										if
											b7
											and b8
											and b8.StatusCode == 200
											and type(b8.Body) == "string"
											and #b8.Body > 64
										then
											if type(b4) == "function" then
												_pc(b4, "KatalystHub")
												_pc(b4, "KatalystHub/assets")
												_pc(b4, "KatalystHub/assets/fonts")
											end
											b6 = _pc(b3, b0.file, b8.Body)
										end
									end
									if b6 and bh and Font and type(Font.new) == "function" then
										local b7 = b0.file .. ".json"
										local b8, b9 = _pc(
											bh.JSONEncode,
											bh,
											{
												name = bZ,
												faces = {
													{ name = "Regular", weight = 500, style = "Normal", assetId = b5(
														b0.file
													) },
												},
											}
										)
										if b8 and type(b9) == "string" and _pc(b3, b7, b9) then
											local b_, ca = _pc(b5, b7)
											if b_ and type(ca) == "string" then
												local cb, cc =
													_pc(Font.new, ca, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
												if cb and cc then
													M5.FontMap[bZ] = cc
													return cc
												end
											end
										end
									end
								end
							end
							if Font and type(Font.fromEnum) == "function" then
								local b2, b3 = _pc(Font.fromEnum, b1)
								if b2 and b3 then
									M5.FontMap[bZ] = b3
									return b3
								end
							end
							return nil
						end
						local function bY(bZ, b0)
							if not bZ or not bZ.Parent then
								return
							end
							local b1 = _ts(b0 or M5.CurrentFontName or "GothamBold")
							M5.FontLabels[bZ] = b1
							local b2 = bX(b1)
							if b2 then
								local b3 = _pc(function()
									bZ.FontFace = b2
								end)
								if b3 then
									return
								end
							end
							_pc(function()
								bZ.Font = bW(b1)
							end)
						end
						local function bZ(b0)
							local b1 = _ts(b0 or "GothamBold")
							M5.CurrentFontName = b1
							a0.SOEspFont = b1
							for b2 in _pr(M5.FontLabels) do
								if b2 and b2.Parent then
									bY(b2, b1)
								else
									M5.FontLabels[b2] = nil
								end
							end
						end
						local function b0()
							local b1 = bs("setclipboard")
							if type(b1) ~= "function" then
								bt("Theme", "Clipboard API unavailable", 3, "Warning")
								return _F
							end
							if not aX or type(aX.Theme) ~= "table" or not bh then
								bt("Theme", "No active theme data", 3, "Warning")
								return _F
							end
							local b2 = {}
							for k, v in _pr(aX.Theme) do
								if _tf(v) == "Color3" then
									b2[k] =
										{ r = _mf(v.R * 255 + 0.5), g = _mf(v.G * 255 + 0.5), b = _mf(v.B * 255 + 0.5) }
								elseif type(v) == "number" or type(v) == "string" or type(v) == "boolean" then
									b2[k] = v
								end
							end
							local b3, b4 = _pc(bh.JSONEncode, bh, b2)
							if not b3 or type(b4) ~= "string" then
								bt("Theme", "Couldn't copy it", 3, "Error")
								return _F
							end
							local b5 = _pc(b1, b4)
							bt("Theme", b5 and "Code copied" or "Couldn't copy it", 3, b5 and "Success" or "Error")
							return b5
						end
						local function b1(b2)
							if not b2 then
								return _F
							end
							local b3 = _ts(bw("SOESPWhitelist", "") or "")
							if #b3 == 0 then
								return _F
							end
							local b4 = _ts(b2.Name):lower()
							local b5 = _ts(b2.DisplayName):lower()
							local b6 = _ts(b2.UserId)
							for b7 in string.gmatch(b3, "[^,\n;]+") do
								local b8 = bO(b7):lower()
								if #b8 > 0 then
									if b8 == b6 or b4:find(b8, 1, _T) or b5:find(b8, 1, _T) then
										return _T
									end
								end
							end
							return _F
						end
						local function b2(b3)
							if not a9 then
								return nil
							end
							local q = bO(b3):lower()
							if #q == 0 or q == "-- none --" then
								return nil
							end
							local b4 = _tn(q)
							if b4 then
								local b5, b6 = _pc(a9.GetPlayerByUserId, a9, b4)
								if b5 and b6 then
									return b6
								end
							end
							for _, b5 in _ip(a9:GetPlayers()) do
								if b5 ~= bo then
									if _ts(b5.Name):lower() == q or _ts(b5.DisplayName):lower() == q then
										return b5
									end
								end
							end
							for _, b5 in _ip(a9:GetPlayers()) do
								if b5 ~= bo then
									if
										_ts(b5.Name):lower():find(q, 1, _T) or _ts(b5.DisplayName)
											:lower()
											:find(q, 1, _T)
									then
										return b5
									end
								end
							end
							return nil
						end
						local function b3(b4)
							local b5 = {}
							if b4 then
								_tin(b5, "-- None --")
							end
							if a9 then
								for _, b6 in _ip(a9:GetPlayers()) do
									if b6 ~= bo then
										_tin(b5, b6.Name)
									end
								end
							end
							table.sort(b5, function(a, b)
								if a == "-- None --" then
									return _T
								end
								if b == "-- None --" then
									return _F
								end
								return a < b
							end)
							if #b5 == 0 then
								_tin(b5, "-- None --")
							end
							return b5
						end
						local function b4(b5)
							if not b5 or _tf(b5) ~= "Instance" or not b5:IsA("ValueBase") then
								return nil
							end
							local ok, b6 = _pc(function()
								return b5.Value
							end)
							if not ok or b6 == nil then
								return nil
							end
							return _ts(b6):sub(1, 60)
						end
						bq.FONT_NAMES = bN
						bq.trimString = bO
						bq.formatDistance = bP
						bq.formatDuration = bQ
						bq.readJsonFile = bR
						bq.writeJsonFile = bS
						bq.httpRequestSafe = bU
						bq.fetchCustomAssetImage = bV
						bq.applyLabelFont = bY
						bq.setEspFont = bZ
						bq.copyThemeJson = b0
						bq.isPlayerWhitelisted = b1
						bq.findPlayerByQuery = b2
						bq.getLivePlayerNames = b3
						bq.getValueBaseText = b4
					end
					do
						local function bM(bN)
							if not bN or _tf(bN) ~= "Instance" then
								return nil, nil
							end
							local bO = bN:GetAttribute("BlockMaxHP")
							if type(bO) ~= "number" or bO <= 0 or bO == math.huge then
								return nil, nil
							end
							local bP = bN:GetAttribute("BlockHPAtUpdate")
							local bQ = bN:GetAttribute("BlockRegenStarts")
							local bR = type(bP) == "number" and bP or bO
							if
								type(bQ) == "number"
								and workspace
								and type(workspace.GetServerTimeNow) == "function"
							then
								local bS, bT = _pc(workspace.GetServerTimeNow, workspace)
								if bS and type(bT) == "number" then
									local bU = _mx(0, bT - bQ)
									local bV = _tn(bN:GetAttribute("BlockRegenRate")) or 1.25
									bR = _mn(bO, bR + bU * bV)
								end
							end
							return _mc(bR, 0, bO), bO
						end
						local function bN(bO, bP)
							if bP and _tf(bP) == "Instance" then
								local bQ = bP:GetAttribute("Stand") or bP:GetAttribute("StandName")
								if type(bQ) == "string" and #bQ > 0 then
									return bQ
								end
								local bR = bP:GetAttribute("HeldItem")
								if type(bR) == "string" and #bR > 0 then
									return bR
								end
								if type(bP.FindFirstChildWhichIsA) == "function" then
									local bS = bP:FindFirstChildWhichIsA("Tool")
									if bS then
										return bS.Name
									end
								end
							end
							if bO and type(bO.FindFirstChild) == "function" then
								local bQ = bO:FindFirstChild("Stand") or bO:FindFirstChild("StandName")
								if bQ then
									local bR = bq.getValueBaseText(bQ)
									if bR and #bR > 0 then
										return bR
									end
								end
							end
							return ""
						end
						local function bO()
							if M5.EspHud.ScreenGui and M5.EspHud.ScreenGui.Parent then
								return M5.EspHud.ScreenGui, M5.EspHud.Holder
							end
							local bP = bB()
							if not bP then
								return nil, nil
							end
							local bQ = _iw("ScreenGui")
							bQ.Name = "ZeroSO_SlimetimeESP"
							bQ.IgnoreGuiInset = _T
							bQ.ResetOnSpawn = _F
							bQ.DisplayOrder = 100
							bQ.Enabled = _T
							bQ.Parent = bP
							local bR = _iw("Folder")
							bR.Name = "Entries"
							bR.Parent = bQ
							M5.EspHud.ScreenGui = bQ
							M5.EspHud.Holder = bR
							return bQ, bR
						end
						local function bP(bQ)
							local tr = M5.EspHud.Tracers[bQ]
							if tr then
								if type(tr.Remove) == "function" then
									_pc(tr.Remove, tr)
								elseif type(tr.Destroy) == "function" then
									_pc(tr.Destroy, tr)
								end
								M5.EspHud.Tracers[bQ] = nil
							end
						end
						local function bQ(bR)
							local bS = M5.EspHud.Cache[bR]
							if bS then
								for _, bT in _ip(bS.Conns) do
									if bT and type(bT.Disconnect) == "function" then
										_pc(bT.Disconnect, bT)
									end
								end
								table.clear(bS.Conns)
								if bS.Objects.Highlight then
									_pc(function()
										bS.Objects.Highlight:Destroy()
									end)
								end
								if bS.Objects.TargetHolder then
									_pc(function()
										bS.Objects.TargetHolder:Destroy()
									end)
								end
								table.clear(bS.Objects)
								M5.EspHud.Cache[bR] = nil
							end
							bP(bR)
						end
						local function bR(bS)
							if M5.EspHud.Cache[bS] then
								return M5.EspHud.Cache[bS]
							end
							local _, bT = bO()
							if not bT then
								return nil
							end
							local bU = _iw("Frame")
							bU.Name = "ESP_" .. _ts(bS.UserId)
							bU.BackgroundTransparency = 1
							bU.Visible = _F
							bU.Size = _uo(80, 120)
							bU.Parent = bT
							local bV = _iw("UIStroke")
							bV.Thickness = 1.4
							bV.Color = bw("SOPlayerESPColor", _cr(0, 210, 255))
							bV.Transparency = 0.1
							bV.Parent = bU
							local bW = _iw("Frame")
							bW.Name = "BoxFill"
							bW.Size = _us(1, 1)
							bW.BorderSizePixel = 0
							bW.BackgroundTransparency = 0.85
							bW.BackgroundColor3 = bw("SOPlayerESPColor", _cr(0, 210, 255))
							bW.Visible = _F
							bW.Parent = bU
							local bX = _iw("TextLabel")
							bX.Name = "TopName"
							bX.AnchorPoint = _v2(0.5, 1)
							bX.Position = _un(0.5, 0, 0, -4)
							bX.Size = _un(0, 180, 0, 16)
							bX.BackgroundTransparency = 1
							bX.Text = bS.DisplayName
							bX.TextSize = 12
							bX.TextColor3 = _cr(245, 245, 250)
							bX.TextStrokeTransparency = 0.25
							bX.Parent = bU
							bq.applyLabelFont(bX, M5.CurrentFontName)
							local bY = _iw("TextLabel")
							bY.Name = "BottomTextHolder"
							bY.AnchorPoint = _v2(0.5, 0)
							bY.Position = _un(0.5, 0, 1, 3)
							bY.Size = _un(0, 200, 0, 28)
							bY.BackgroundTransparency = 1
							bY.Text = ""
							bY.TextSize = 11
							bY.TextColor3 = _cr(220, 230, 240)
							bY.TextStrokeTransparency = 0.3
							bY.TextYAlignment = Enum.TextYAlignment.Top
							bY.Parent = bU
							bq.applyLabelFont(bY, M5.CurrentFontName)
							local bZ = _iw("Frame")
							bZ.Name = "HealthBarTrack"
							bZ.AnchorPoint = _v2(1, 0)
							bZ.Position = _un(0, -4, 0, 0)
							bZ.Size = _un(0, 3, 1, 0)
							bZ.BackgroundColor3 = _cr(20, 20, 25)
							bZ.BorderSizePixel = 0
							bZ.Parent = bU
							local b0 = _iw("Frame")
							b0.Name = "HealthBarFill"
							b0.AnchorPoint = _v2(0, 1)
							b0.Position = _us(0, 1)
							b0.Size = _us(1, 1)
							b0.BackgroundColor3 = _cr(80, 240, 120)
							b0.BorderSizePixel = 0
							b0.Parent = bZ
							local b1 = _iw("Frame")
							b1.Name = "PostureBarTrack"
							b1.Position = _un(1, 4, 0, 0)
							b1.Size = _un(0, 3, 1, 0)
							b1.BackgroundColor3 = _cr(20, 20, 25)
							b1.BorderSizePixel = 0
							b1.Visible = _F
							b1.Parent = bU
							local b2 = _iw("Frame")
							b2.Name = "PostureBarFill"
							b2.AnchorPoint = _v2(0, 1)
							b2.Position = _us(0, 1)
							b2.Size = _us(1, 1)
							b2.BackgroundColor3 = _cr(255, 195, 70)
							b2.BorderSizePixel = 0
							b2.Parent = b1
							local b3 = {
								Player = bS,
								Off = _T,
								Conns = {},
								Objects = {
									TargetHolder = bU,
									Stroke = bV,
									BoxFill = bW,
									TopLabel = bX,
									BottomLabel = bY,
									HpTrack = bZ,
									HpFill = b0,
									PostTrack = b1,
									PostFill = b2,
									Highlight = nil,
								},
							}
							M5.EspHud.Cache[bS] = b3
							return b3
						end
						local function bS(bT, bU, bV)
							if not bT or not bU or _tf(bU) ~= "Instance" or not bU.Parent then
								return
							end
							local hl = bT.Objects.Highlight
							if not hl or not hl.Parent or hl.Adornee ~= bU then
								if hl then
									_pc(function()
										hl:Destroy()
									end)
								end
								hl = _iw("Highlight")
								hl.Name = "ZeroSO_Chams"
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.FillTransparency = 0.65
								hl.OutlineTransparency = 0
								hl.Adornee = bU
								hl.Parent = bU
								bT.Objects.Highlight = hl
							end
							hl.FillColor = bV
							hl.OutlineColor = bV
							hl.Enabled = _T
						end
						local function bT(bU)
							if not bU then
								return
							end
							if not bU.Off then
								bU.Off = _T
								if bU.Objects.TargetHolder then
									bU.Objects.TargetHolder.Visible = _F
								end
							end
							if bU.Objects.Highlight then
								bU.Objects.Highlight.Enabled = _F
							end
						end
						local function bU(bV, bW, bX)
							if not bV then
								return _F
							end
							local bY = bw("SOShowLocalESP", _F)
							if bV == bo and not bY then
								return _F
							end
							if bq.isPlayerWhitelisted(bV) then
								return _F
							end
							if bw("SOESPNearest", _F) and bX and bV ~= bX then
								return _F
							end
							local bZ = _ts(bw("SOESPTarget", "All") or "All")
							local b0 = bD(bV)
							if bZ == "Stand Users Only" then
								local st = bN(bV, b0)
								if #st == 0 then
									return _F
								end
							elseif bZ == "Bounty Targets" then
								local b = b0 and b0:GetAttribute("Bounty")
								if not b then
									return _F
								end
							elseif bZ ~= "All" and bZ ~= "Nearest Player" then
								if bV.Name ~= bZ then
									return _F
								end
							end
							local b1 = _tn(bw("SOHudEspMaxDistance", 3000)) or 3000
							local b2 = bG(b0)
							if not b2 then
								return _F
							end
							if bW and (b2 - bW).Magnitude > b1 then
								return _F
							end
							return _T
						end
						local function bV(bW)
							if not a9 or not bW then
								return nil
							end
							local bX, bY = nil, math.huge
							for _, bZ in _ip(a9:GetPlayers()) do
								if bZ ~= bo and not bq.isPlayerWhitelisted(bZ) then
									local b0 = bD(bZ)
									local b1 = bE(b0)
									local b2 = bG(b0)
									if b1 and b1.Health > 0 and b2 then
										local d = (b2 - bW).Magnitude
										if d < bY then
											bY = d
											bX = bZ
										end
									end
								end
							end
							return bX
						end
						local function bW(bX, bY, bZ, b0)
							local b1 = bs("Drawing")
							if type(b1) ~= "table" or type(b1.new) ~= "function" then
								bP(bX)
								return
							end
							if not bY then
								if M5.EspHud.Tracers[bX] then
									M5.EspHud.Tracers[bX].Visible = _F
								end
								return
							end
							local b2 = M5.EspHud.Tracers[bX]
							if not b2 then
								local b3, b4 = _pc(b1.new, "Line")
								if not b3 or not b4 then
									return
								end
								b4.Thickness = 1.4
								b4.Transparency = 0.85
								M5.EspHud.Tracers[bX] = b4
								b2 = b4
							end
							local b3 = bC()
							local vp = b3 and b3.ViewportSize or _v2(1920, 1080)
							b2.From = _v2(vp.X * 0.5, vp.Y)
							b2.To = bZ
							b2.Color = b0
							b2.Visible = _T
						end
						local function bX()
							local bY = bw("SOHudEspBox", _F) or bw("SOPlayerChams", _F) or bw("SOPlayerTracers", _F)
							if not bY then
								for bZ, b0 in _pr(M5.EspHud.Cache) do
									bT(b0)
									bW(bZ, _F)
								end
								return
							end
							local bZ = os.clock()
							local b0 = (bZ - M5.EspHud.LastDrawnAt) < 2.0
							local b1 = b0 and (1 / 60) or 0.25
							if (bZ - M5.EspHud.LastFastUpdate) < b1 then
								return
							end
							M5.EspHud.LastFastUpdate = bZ
							local b2 = bC()
							if not b2 then
								return
							end
							local b3 = bF()
							local b4 = b3 and b3.Position or (b2.CFrame and b2.CFrame.Position)
							local b5 = bw("SOESPNearest", _F) and bV(b4) or nil
							local b6 = bw("SOPlayerESPColor", _cr(0, 210, 255))
							local b7 = bw("SOPlayerChamsColor", b6)
							local b8 = bw("SOHudEspBox", _T)
							local b9 = bw("SOHudEspBoxFill", _F)
							local b_ = bw("SOHudEspHealth", _T)
							local ca = bw("SOHudEspPosture", _T)
							local cb = bw("SOHudEspDistance", _T)
							local cc = bw("SOHudEspWeapon", _T)
							local ce = bw("SOPlayerChams", _F)
							local cg = bw("SOPlayerTracers", _F)
							if a9 then
								for _, ci in _ip(a9:GetPlayers()) do
									local cj = M5.EspHud.Cache[ci]
									local ck = bD(ci)
									local cl = bE(ck)
									local cm = bF(ck)
									local cn = ck and cl and cl.Health > 0 and cm and bU(ci, b4, b5)
									if cn then
										cj = cj or bR(ci)
										if cj then
											if ce then
												bS(cj, ck, b7)
											elseif cj.Objects.Highlight then
												cj.Objects.Highlight.Enabled = _F
											end
											local co = type(ck.FindFirstChild) == "function"
												and ck:FindFirstChild("Head")
											local cp = (co and co:IsA("BasePart") and co.Position or cm.Position)
												+ _vn(0, 1.8, 0)
											local cq = cm.Position - _vn(0, 3.0, 0)
											local ct, cu = b2:WorldToViewportPoint(cp)
											local cw, cx = b2:WorldToViewportPoint(cq)
											if (cu or cx) and ct.Z > 0 and cw.Z > 0 then
												M5.EspHud.LastDrawnAt = bZ
												cj.Off = _F
												local cy = _mc(_ma(cw.Y - ct.Y), 24, 380)
												local cz = _mc(cy * 0.58, 16, 240)
												local th = cj.Objects.TargetHolder
												th.Position = _uo(ct.X - cz * 0.5, ct.Y)
												th.Size = _uo(cz, cy)
												th.Visible = b8
												cj.Objects.Stroke.Color = b6
												cj.Objects.BoxFill.BackgroundColor3 = b6
												cj.Objects.BoxFill.Visible = b9
												local cA = ci.DisplayName
												if M5.Identity.Active and ci == bo and #M5.Identity.Alias > 0 then
													cA = M5.Identity.Alias
												end
												cj.Objects.TopLabel.Text = cA
												cj.Objects.TopLabel.TextColor3 = b6
												local cB = (cl.MaxHealth > 0) and _mc(cl.Health / cl.MaxHealth, 0, 1)
													or 1
												cj.Objects.HpTrack.Visible = b_
												cj.Objects.HpFill.Size = _us(1, cB)
												cj.Objects.HpFill.BackgroundColor3 =
													_cr(_mf((1 - cB) * 255), _mf(cB * 235), 80)
												local cC, cD = bM(ck)
												if ca and cC and cD and cD > 0 then
													cj.Objects.PostTrack.Visible = _T
													cj.Objects.PostFill.Size = _us(1, _mc(cC / cD, 0, 1))
												else
													cj.Objects.PostTrack.Visible = _F
												end
												local cE = {}
												local cF = {}
												if cb and b4 then
													_tin(cF, bq.formatDistance((cm.Position - b4).Magnitude))
												end
												if b_ then
													_tin(cF, _sf("%d/%d HP", _mf(cl.Health), _mf(cl.MaxHealth)))
												end
												if #cF > 0 then
													_tin(cE, _tcc(cF, " | "))
												end
												if cc then
													local cG = bN(ci, ck)
													if #cG > 0 then
														_tin(cE, "[" .. cG .. "]")
													end
												end
												cj.Objects.BottomLabel.Text = _tcc(cE, "\n")
												if cg then
													bW(ci, _T, _v2(cw.X, cw.Y), b6)
												else
													bW(ci, _F)
												end
											else
												bT(cj)
												bW(ci, _F)
											end
										end
									elseif cj then
										bT(cj)
										bW(ci, _F)
									end
								end
							end
							for ci in _pr(M5.EspHud.Cache) do
								if not ci or not ci.Parent then
									bQ(ci)
								end
							end
						end
						local function bY(bZ)
							if _tf(bZ) == "Color3" then
								a0.SOPlayerESPColor = bZ
							end
						end
						local function bZ()
							for b0 in _pr(M5.EspHud.Cache) do
								bQ(b0)
							end
							for b0 in _pr(M5.EspHud.Tracers) do
								bP(b0)
							end
							if M5.EspHud.ScreenGui then
								_pc(function()
									M5.EspHud.ScreenGui:Destroy()
								end)
								M5.EspHud.ScreenGui = nil
								M5.EspHud.Holder = nil
							end
						end
						bq.destroyPlayerEntry = bQ
						bq.clearAllPlayerHudEsp = bZ
						bq.setPlayerEspColor = bY
						bq._renderPlayerEsp = bX
					end
					do
						local function bM(bN)
							if type(aW.clearEspPrefix) == "function" then
								aW.clearEspPrefix(bN)
							else
								for k, bO in _pr(a2) do
									if k:sub(1, #bN) == bN then
										_pc(function()
											if bO.Highlight then
												bO.Highlight:Destroy()
											end
											if bO.Billboard then
												bO.Billboard:Destroy()
											end
										end)
										a2[k] = nil
									end
								end
							end
						end
						local function bN(bO)
							if type(aW.clearEspEntry) == "function" then
								aW.clearEspEntry(bO)
							else
								local bP = a2[bO]
								if bP then
									_pc(function()
										if bP.Highlight then
											bP.Highlight:Destroy()
										end
										if bP.Billboard then
											bP.Billboard:Destroy()
										end
									end)
									a2[bO] = nil
								end
							end
						end
						local function bO(bP, bQ, bR, bS)
							M5.WorldEspKeys[bP] = _T
							if type(aW.upsertEsp) == "function" then
								aW.upsertEsp(bP, bQ, bR, bS)
								return
							end
							if not bQ or not bQ.Parent then
								bN(bP)
								return
							end
							local bT = a2[bP]
							if not bT then
								local hl = _iw("Highlight")
								hl.Name = "ZeroSOHL"
								hl.FillTransparency = 0.65
								hl.OutlineTransparency = 0
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Adornee = bQ
								hl.Parent = bQ
								local bb = _iw("BillboardGui")
								bb.Name = "ZeroSOBB"
								bb.Size = _uo(180, 36)
								bb.StudsOffset = _vn(0, 3.2, 0)
								bb.AlwaysOnTop = _T
								bb.Adornee = bQ:IsA("Model")
										and (bQ:FindFirstChild("Head") or bQ:FindFirstChild("HumanoidRootPart") or bQ.PrimaryPart)
									or bQ
								bb.Parent = bQ
								local bU = _iw("TextLabel")
								bU.Size = _us(1, 1)
								bU.BackgroundTransparency = 1
								bU.TextSize = 13
								bU.TextStrokeTransparency = 0.25
								bU.Parent = bb
								bq.applyLabelFont(bU, M5.CurrentFontName)
								bT = { Highlight = hl, Billboard = bb, Label = bU }
								a2[bP] = bT
							end
							bT.Highlight.FillColor = bS
							bT.Highlight.OutlineColor = bS
							bT.Label.TextColor3 = bS
							bT.Label.Text = bR
						end
						local function bP(bQ)
							if not bQ or _tf(bQ) ~= "Instance" then
								return _F
							end
							if bQ:GetAttribute("IsBoss") == _T or bQ:GetAttribute("Boss") == _T then
								return _T
							end
							local bR = _ts(bQ.Name):lower()
							for _, bS in _ip(a5) do
								if bR:find(bS:lower(), 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bQ(bR)
							if not bR or _tf(bR) ~= "Instance" then
								return nil
							end
							local bS = _tn(bR:GetAttribute("GrowthEndsAt"))
							if bS and workspace and type(workspace.GetServerTimeNow) == "function" then
								local bT, bU = _pc(workspace.GetServerTimeNow, workspace)
								if bT and type(bU) == "number" then
									return _mx(0, bS - bU)
								end
							end
							return nil
						end
						local function bR()
							local bS = {}
							if not workspace then
								return bS
							end
							local bT = workspace:FindFirstChild("Game")
							local bU = {}
							if bT then
								local bV = bT:FindFirstChild("NPCs")
								local bW = bT:FindFirstChild("StoryActors")
								if bV then
									_tin(bU, bV)
								end
								if bW then
									_tin(bU, bW)
								end
							end
							for _, bV in _ip(bU) do
								for _, bW in _ip(bV:GetChildren()) do
									if bW:IsA("Model") then
										_tin(bS, bW)
									end
								end
							end
							if #bS == 0 then
								for _, bV in _ip(workspace:GetDescendants()) do
									if bV:IsA("Model") then
										local bW = bV.Name:lower()
										for _, bX in _ip(a7) do
											if bW:find(bX:lower(), 1, _T) then
												_tin(bS, bV)
												break
											end
										end
									end
								end
							end
							return bS
						end
						local function bS()
							if not workspace then
								return
							end
							local bT = bF()
							local bU = bC()
							local bV = (bT and bT.Position) or (bU and bU.CFrame and bU.CFrame.Position)
							if not bV then
								return
							end
							local bW = _tn(bw("SOHudEspMaxDistance", 3000)) or 3000
							if bw("SOBossESP", _F) then
								local bX = {}
								local bY = bw("SOBossESPColor", _cr(255, 65, 95))
								local bZ = type(aW.collectFightableMobs) == "function" and aW.collectFightableMobs()
									or {}
								for _, b0 in _ip(bZ) do
									if bP(b0) then
										local b1 = bG(b0)
										local b2 = bE(b0)
										if b1 and b2 and b2.Health > 0 then
											local b3 = (b1 - bV).Magnitude
											if b3 <= bW then
												local b4 = "boss_" .. _ts(b0:GetDebugId())
												bX[b4] = _T
												local b5 = _sf(
													"[BOSS] %s [%s] (%d/%d)",
													b0.Name,
													bq.formatDistance(b3),
													_mf(b2.Health),
													_mf(b2.MaxHealth)
												)
												bO(b4, b0, b5, bY)
											end
										end
									end
								end
								for k in _pr(a2) do
									if k:sub(1, 5) == "boss_" and not bX[k] then
										bN(k)
									end
								end
							else
								bM("boss_")
							end
							if bw("SOMobESP", _F) and bw("SOMobESPNearest", _F) then
								local bX = type(aW.collectFightableMobs) == "function" and aW.collectFightableMobs()
									or {}
								local bY, bZ = nil, math.huge
								for _, b0 in _ip(bX) do
									local b1 = bG(b0)
									if b1 then
										local d = (b1 - bV).Magnitude
										if d <= bW and d < bZ then
											bZ = d
											bY = b0
										end
									end
								end
								local b0 = bY and ("mob_" .. _ts(bY:GetDebugId())) or nil
								for k in _pr(a2) do
									if k:sub(1, 4) == "mob_" and k ~= b0 then
										bN(k)
									end
								end
							end
							if bw("SONpcESP", _F) then
								local bX = {}
								local bY = bw("SONpcESPColor", _cr(115, 255, 185))
								for _, bZ in _ip(bR()) do
									local b0 = bG(bZ)
									if b0 then
										local b1 = (b0 - bV).Magnitude
										if b1 <= bW then
											local b2 = "npc_" .. _ts(bZ:GetDebugId())
											bX[b2] = _T
											bO(b2, bZ, _sf("[NPC] %s [%s]", bZ.Name, bq.formatDistance(b1)), bY)
										end
									end
								end
								for k in _pr(a2) do
									if k:sub(1, 4) == "npc_" and not bX[k] then
										bN(k)
									end
								end
							else
								bM("npc_")
							end
							if bw("SORokaPotESP", _F) then
								local bX = {}
								for _, bY in _ip(workspace:GetDescendants()) do
									local bZ = bY:GetAttribute("Stage")
									if bZ ~= nil and (bY:IsA("Model") or bY:IsA("BasePart")) then
										local b0 = bG(bY)
										if b0 then
											local b1 = (b0 - bV).Magnitude
											if b1 <= bW then
												local b2 = "pot_" .. _ts(bY:GetDebugId())
												bX[b2] = _T
												local b3 = bQ(bY)
												local b4 = b3 and (" (" .. bq.formatDuration(b3) .. ")") or ""
												local b5 = (bZ == "Ready") and _cr(95, 255, 130) or _cr(240, 185, 95)
												bO(
													b2,
													bY,
													_sf("[Pot: %s%s] [%s]", _ts(bZ), b4, bq.formatDistance(b1)),
													b5
												)
											end
										end
									end
								end
								for k in _pr(a2) do
									if k:sub(1, 4) == "pot_" and not bX[k] then
										bN(k)
									end
								end
							else
								bM("pot_")
							end
							if bw("SOEventESP", _F) then
								local bX = {}
								local bY = workspace:FindFirstChild("Game")
								local bZ = {
									workspace:FindFirstChild("WorldEvents"),
									workspace:FindFirstChild("WorldEventDrops"),
									bY and bY:FindFirstChild("WorldEvents"),
									bY and bY:FindFirstChild("WorldEventDrops"),
								}
								for _, b0 in _ip(bZ) do
									if b0 then
										for _, b1 in _ip(b0:GetChildren()) do
											local b2 = bG(b1)
											if b2 then
												local b3 = (b2 - bV).Magnitude
												if b3 <= bW then
													local b4 = "ev_" .. _ts(b1:GetDebugId())
													bX[b4] = _T
													bO(
														b4,
														b1,
														_sf("[EVENT] %s [%s]", b1.Name, bq.formatDistance(b3)),
														_cr(255, 140, 235)
													)
												end
											end
										end
									end
								end
								for _, b0 in _ip(workspace:GetDescendants()) do
									if
										b0:GetAttribute("WorldEventId") ~= nil
										or b0:GetAttribute("WorldEventBoss") ~= nil
										or b0.Name == "BuriedSupply"
									then
										local b1 = bG(b0)
										if b1 then
											local b2 = (b1 - bV).Magnitude
											if b2 <= bW then
												local b3 = "ev_" .. _ts(b0:GetDebugId())
												bX[b3] = _T
												bO(
													b3,
													b0,
													_sf("[EVENT] %s [%s]", b0.Name, bq.formatDistance(b2)),
													_cr(255, 140, 235)
												)
											end
										end
									end
								end
								for k in _pr(a2) do
									if k:sub(1, 3) == "ev_" and not bX[k] then
										bN(k)
									end
								end
							else
								bM("ev_")
							end
						end
						local function bT()
							for _, bU in _ip({ "plr_", "mob_", "world_", "boss_", "npc_", "pot_", "ev_" }) do
								bM(bU)
							end
							table.clear(M5.WorldEspKeys)
						end
						local function bU()
							bq.clearAllPlayerHudEsp()
							bT()
						end
						bq.isBossModel = bP
						bq.readPotSecondsLeft = bQ
						bq.clearAllWorldEsp = bT
						bq.clearAllEsp = bU
						bq._stepExtendedWorldEsp = bS
					end
					do
						local function bM()
							if not bi or M5.LightingSaved then
								return
							end
							M5.LightingSaved = {
								Brightness = bi.Brightness,
								FogEnd = bi.FogEnd,
								FogStart = bi.FogStart,
								GlobalShadows = bi.GlobalShadows,
								ClockTime = bi.ClockTime,
								Ambient = bi.Ambient,
								OutdoorAmbient = bi.OutdoorAmbient,
							}
							a3.Lighting = a3.Lighting
								or { Brightness = bi.Brightness, FogEnd = bi.FogEnd, GlobalShadows = bi.GlobalShadows }
						end
						local function bN()
							if
								bw("SOFullbright", _F)
								or bw("SONoFog", _F)
								or bw("SOForceHour", _F)
								or bw("SOAmbientOverride", _F)
								or bw("SOPotato", _F)
							then
								return
							end
							if not bi or not M5.LightingSaved then
								return
							end
							_pc(function()
								bi.Brightness = M5.LightingSaved.Brightness
								bi.FogEnd = M5.LightingSaved.FogEnd
								bi.FogStart = M5.LightingSaved.FogStart
								bi.GlobalShadows = M5.LightingSaved.GlobalShadows
								bi.ClockTime = M5.LightingSaved.ClockTime
								bi.Ambient = M5.LightingSaved.Ambient
								bi.OutdoorAmbient = M5.LightingSaved.OutdoorAmbient
							end)
							M5.LightingSaved = nil
							a3.Lighting = nil
						end
						local function bO(bP)
							a0.SONoFog = bP and _T or _F
							if not bi then
								return
							end
							if a0.SONoFog then
								bM()
								_pc(function()
									bi.FogStart = 0
									bi.FogEnd = 1e6
								end)
								for _, bQ in _ip(bi:GetChildren()) do
									if bQ:IsA("Atmosphere") then
										if not M5.AtmosphereSaved[bQ] then
											M5.AtmosphereSaved[bQ] = {
												Density = bQ.Density,
												Haze = bQ.Haze,
												Glare = bQ.Glare,
												Offset = bQ.Offset,
											}
										end
										_pc(function()
											bQ.Density = 0
											bQ.Haze = 0
										end)
									end
								end
							else
								if M5.LightingSaved then
									_pc(function()
										bi.FogStart = M5.LightingSaved.FogStart
										bi.FogEnd = M5.LightingSaved.FogEnd
									end)
								end
								if not bw("SONoAtmosphere", _F) then
									for bQ, bR in _pr(M5.AtmosphereSaved) do
										if bQ and bQ.Parent then
											_pc(function()
												bQ.Density = bR.Density
												bQ.Haze = bR.Haze
												bQ.Glare = bR.Glare
												bQ.Offset = bR.Offset
											end)
										end
									end
									table.clear(M5.AtmosphereSaved)
								end
								bN()
							end
						end
						local function bP(bQ)
							a0.SONoAtmosphere = bQ and _T or _F
							if not bi then
								return
							end
							if a0.SONoAtmosphere then
								for _, bR in _ip(bi:GetDescendants()) do
									if bR:IsA("PostEffect") then
										if M5.PostEffectSaved[bR] == nil then
											M5.PostEffectSaved[bR] = bR.Enabled
										end
										_pc(function()
											bR.Enabled = _F
										end)
									elseif bR:IsA("Atmosphere") then
										if not M5.AtmosphereSaved[bR] then
											M5.AtmosphereSaved[bR] = {
												Density = bR.Density,
												Haze = bR.Haze,
												Glare = bR.Glare,
												Offset = bR.Offset,
											}
										end
										_pc(function()
											bR.Density = 0
											bR.Offset = 0
											bR.Haze = 0
											bR.Glare = 0
										end)
									end
								end
							else
								for bR, bS in _pr(M5.PostEffectSaved) do
									if bR and bR.Parent then
										_pc(function()
											bR.Enabled = bS
										end)
									end
								end
								table.clear(M5.PostEffectSaved)
								for bR, bS in _pr(M5.AtmosphereSaved) do
									if bR and bR.Parent then
										_pc(function()
											bR.Density = bS.Density
											bR.Offset = bS.Offset
											bR.Haze = bS.Haze
											bR.Glare = bS.Glare
										end)
									end
								end
								table.clear(M5.AtmosphereSaved)
							end
						end
						local function bQ(bR, bS)
							a0.SOForceHour = bR and _T or _F
							if bS ~= nil then
								a0.ForceHourValue = _mc(_tn(bS) or 14, 0, 24)
							end
							if not bi then
								return
							end
							if a0.SOForceHour then
								bM()
								_pc(function()
									bi.ClockTime = _tn(a0.ForceHourValue) or 14
								end)
							else
								if M5.LightingSaved then
									_pc(function()
										bi.ClockTime = M5.LightingSaved.ClockTime
									end)
								end
								bN()
							end
						end
						local function bR(bS, bT)
							a0.SOAmbientOverride = bS and _T or _F
							if _tf(bT) == "Color3" then
								a0.SOAmbientColor = bT
							end
							if not bi then
								return
							end
							if a0.SOAmbientOverride then
								bM()
								local bU = a0.SOAmbientColor or _cr(185, 195, 220)
								_pc(function()
									bi.Ambient = bU
									bi.OutdoorAmbient = bU
								end)
							else
								if M5.LightingSaved then
									_pc(function()
										bi.Ambient = M5.LightingSaved.Ambient
										bi.OutdoorAmbient = M5.LightingSaved.OutdoorAmbient
									end)
								end
								bN()
							end
						end
						local function bS()
							if not bi then
								return
							end
							if bw("SOForceHour", _F) then
								bM()
								local bT = _mc(_tn(bw("ForceHourValue", 14)) or 14, 0, 24)
								if _ma((_tn(bi.ClockTime) or 0) - bT) > 0.05 then
									bi.ClockTime = bT
								end
							end
							if bw("SONoFog", _F) then
								bM()
								if (_tn(bi.FogEnd) or 0) < 9e5 then
									bi.FogEnd = 1e6
									bi.FogStart = 0
								end
							end
							if bw("SOAmbientOverride", _F) then
								bM()
								local bT = bw("SOAmbientColor", _cr(185, 195, 220))
								if _tf(bT) == "Color3" then
									bi.Ambient = bT
									bi.OutdoorAmbient = bT
								end
							end
						end
						local function bT(bU)
							a0.SOFreecam = bU and _T or _F
							local bV = bC()
							local bW = bF()
							if a0.SOFreecam then
								if not bV then
									a0.SOFreecam = _F
									return
								end
								if a0.SOSpectate then
									by("SOSpectate", _F)
								end
								M5.Freecam.Active = _T
								M5.Freecam.SavedType = bV.CameraType
								M5.Freecam.CF = bV.CFrame
								if type(bV.CFrame.ToEulerAnglesYXZ) == "function" then
									local rx, ry = bV.CFrame:ToEulerAnglesYXZ()
									M5.Freecam.Pitch = _tn(rx) or 0
									M5.Freecam.Yaw = _tn(ry) or 0
								end
								bV.CameraType = Enum.CameraType.Scriptable
								if bW then
									bW.Anchored = _T
								end
							else
								M5.Freecam.Active = _F
								if bV then
									bV.CameraType = M5.Freecam.SavedType or Enum.CameraType.Custom
								end
								M5.Freecam.SavedType = nil
								M5.Freecam.CF = nil
								if bW then
									bW.Anchored = _F
								end
							end
						end
						local function bU(dt)
							if not bw("SOFreecam", _F) or not M5.Freecam.Active then
								return
							end
							local bV = bC()
							if not bV then
								return
							end
							bV.CameraType = Enum.CameraType.Scriptable
							if bd and type(bd.IsMouseButtonPressed) == "function" then
								if bd:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									local bW = bd:GetMouseDelta()
									M5.Freecam.Yaw -= (bW.X or 0) * 0.004
									M5.Freecam.Pitch = _mc(M5.Freecam.Pitch - (bW.Y or 0) * 0.004, -1.5, 1.5)
								end
							end
							local bW = _CF.fromEulerAnglesYXZ(M5.Freecam.Pitch, M5.Freecam.Yaw, 0)
							local bX = (M5.Freecam.CF and M5.Freecam.CF.Position) or bV.CFrame.Position
							local bY = _V3.zero
							if bd and type(bd.IsKeyDown) == "function" then
								if bd:IsKeyDown(Enum.KeyCode.W) then
									bY += bW.LookVector
								end
								if bd:IsKeyDown(Enum.KeyCode.S) then
									bY -= bW.LookVector
								end
								if bd:IsKeyDown(Enum.KeyCode.D) then
									bY += bW.RightVector
								end
								if bd:IsKeyDown(Enum.KeyCode.A) then
									bY -= bW.RightVector
								end
								if bd:IsKeyDown(Enum.KeyCode.E) or bd:IsKeyDown(Enum.KeyCode.Space) then
									bY += _vn(0, 1, 0)
								end
								if bd:IsKeyDown(Enum.KeyCode.Q) or bd:IsKeyDown(Enum.KeyCode.LeftShift) then
									bY -= _vn(0, 1, 0)
								end
							end
							local bZ = _mc(_tn(bw("SOFreecamSpeed", 80)) or 80, 10, 400)
							local b0 = _mc(_tn(dt) or 0.016, 0.001, 0.1)
							local b1 = bX + (bY.Magnitude > 0 and (bY.Unit * bZ * b0) or _V3.zero)
							local b2 = _cf(b1) * bW
							M5.Freecam.CF = b2
							bV.CFrame = b2
						end
						local function bV(bW, bX)
							a0.SOSpectate = bW and _T or _F
							if bX ~= nil then
								a0.SOSpectateTarget = _ts(bX)
							end
							local bY = bC()
							if not bY then
								return
							end
							if a0.SOSpectate then
								local bZ = bq.findPlayerByQuery(a0.SOSpectateTarget)
								local b0 = bZ and bE(bD(bZ))
								if not b0 then
									bt("Spectate", "Select an active player first", 3, "Warning")
									by("SOSpectate", _F)
									return
								end
								if a0.SOFreecam then
									by("SOFreecam", _F)
								end
								if not M5.Spectate.Active then
									M5.Spectate.SavedSubject = bY.CameraSubject
								end
								M5.Spectate.Active = _T
								M5.Spectate.TargetName = bZ.Name
								bY.CameraSubject = b0
							else
								M5.Spectate.Active = _F
								M5.Spectate.TargetName = ""
								M5.Spectate.LastLerpCF = nil
								local bZ = bE()
								if bZ then
									bY.CameraSubject = bZ
								elseif M5.Spectate.SavedSubject then
									bY.CameraSubject = M5.Spectate.SavedSubject
								end
								M5.Spectate.SavedSubject = nil
							end
						end
						local function bW(dt)
							if not bw("SOSpectate", _F) or not M5.Spectate.Active then
								return
							end
							local bX = bC()
							if not bX then
								return
							end
							local bY = os.clock()
							if (bY - M5.Spectate.LastCheckAt) < 0.25 then
								return
							end
							M5.Spectate.LastCheckAt = bY
							local bZ = M5.Spectate.TargetName ~= "" and M5.Spectate.TargetName
								or bw("SOSpectateTarget", "")
							local b0 = bq.findPlayerByQuery(bZ)
							local b1 = b0 and bE(bD(b0))
							if b1 then
								if bX.CameraSubject ~= b1 then
									bX.CameraSubject = b1
								end
							else
								bV(_F)
							end
						end
						bq.setNoFogEnabled = bO
						bq.setNoAtmosphereEnabled = bP
						bq.setForceHourEnabled = bQ
						bq.setAmbientOverrideEnabled = bR
						bq.setFreecamEnabled = bT
						bq.setSpectateEnabled = bV
						bq._stepLightingGuards = bS
						bq._stepCameraRender = function(dt)
							bU(dt)
							bW(dt)
						end
					end
					do
						local function bM(bN)
							a0.SOHideMap = bN and _T or _F
							if not workspace then
								return
							end
							if a0.SOHideMap then
								local bO = workspace:FindFirstChild("Map")
									or workspace:FindFirstChild("World")
									or workspace
								local bP = bD()
								for _, bQ in _ip(bO:GetDescendants()) do
									if bQ:IsA("BasePart") then
										local bR = bP and bQ:IsDescendantOf(bP)
										local bS = type(bQ.FindFirstAncestorOfClass) == "function"
											and bQ:FindFirstAncestorOfClass("Model")
										local bT = bS and bE(bS) ~= nil
										if not bR and not bT and bQ.Name ~= "ZeroSO_VoidFloor" then
											if M5.HiddenMapParts[bQ] == nil then
												M5.HiddenMapParts[bQ] = bQ.LocalTransparencyModifier or 0
											end
											_pc(function()
												bQ.LocalTransparencyModifier = 1
											end)
										end
									elseif bQ:IsA("Texture") or bQ:IsA("Decal") then
										local bR = type(bQ.FindFirstAncestorOfClass) == "function"
											and bQ:FindFirstAncestorOfClass("Model")
										local bS = bR and bE(bR) ~= nil
										if not bS then
											if M5.HiddenMapTextures[bQ] == nil then
												M5.HiddenMapTextures[bQ] = bQ.Transparency or 0
											end
											_pc(function()
												bQ.Transparency = 1
											end)
										end
									end
								end
							else
								for bO, bP in _pr(M5.HiddenMapParts) do
									if bO and bO.Parent then
										_pc(function()
											bO.LocalTransparencyModifier = bP
										end)
									end
								end
								table.clear(M5.HiddenMapParts)
								for bO, bP in _pr(M5.HiddenMapTextures) do
									if bO and bO.Parent then
										_pc(function()
											bO.Transparency = bP
										end)
									end
								end
								table.clear(M5.HiddenMapTextures)
							end
						end
						local function bN(bO, bP)
							if not bO or _tf(bO) ~= "Instance" then
								return
							end
							for _, bQ in _ip(bO:GetDescendants()) do
								if bQ:IsA("BasePart") or bQ:IsA("Decal") then
									if bP then
										if M5.HiddenPlayers[bQ] == nil then
											M5.HiddenPlayers[bQ] = bQ.LocalTransparencyModifier or 0
										end
										_pc(function()
											bQ.LocalTransparencyModifier = 1
										end)
									elseif M5.HiddenPlayers[bQ] ~= nil then
										local bR = M5.HiddenPlayers[bQ]
										M5.HiddenPlayers[bQ] = nil
										_pc(function()
											bQ.LocalTransparencyModifier = bR
										end)
									end
								end
							end
						end
						local function bO(bP)
							a0.SOHideOthers = bP and _T or _F
							if a0.SOHideOthers then
								if a9 then
									for _, bQ in _ip(a9:GetPlayers()) do
										if bQ ~= bo then
											local ch = bD(bQ)
											if ch then
												bN(ch, _T)
											end
										end
									end
								end
							else
								for bQ, bR in _pr(M5.HiddenPlayers) do
									if bQ and bQ.Parent then
										_pc(function()
											bQ.LocalTransparencyModifier = bR
										end)
									end
								end
								table.clear(M5.HiddenPlayers)
							end
						end
						local function bP()
							if not bw("SOHideOthers", _F) or not a9 then
								return
							end
							for _, bQ in _ip(a9:GetPlayers()) do
								if bQ ~= bo then
									local ch = bD(bQ)
									if ch then
										bN(ch, _T)
									end
								end
							end
						end
						local function bQ()
							if M5.HideScreen.Gui and M5.HideScreen.Gui.Parent then
								return M5.HideScreen.Gui
							end
							local bR = bB()
							if not bR then
								return nil
							end
							local bS = _iw("ScreenGui")
							bS.Name = "ZeroSO_HideScreenBanner"
							bS.IgnoreGuiInset = _T
							bS.ResetOnSpawn = _F
							bS.DisplayOrder = 99990
							bS.Enabled = _F
							bS.Parent = bR
							local bg = _iw("Frame")
							bg.Name = "Backdrop"
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(10, 12, 16)
							bg.BorderSizePixel = 0
							bg.Parent = bS
							local bT = _iw("Frame")
							bT.Name = "CenterCard"
							bT.AnchorPoint = _v2(0.5, 0.5)
							bT.Position = _us(0.5, 0.5)
							bT.Size = _uo(440, 210)
							bT.BackgroundColor3 = _cr(18, 21, 28)
							bT.BorderSizePixel = 0
							bT.Parent = bg
							local bU = _iw("UICorner")
							bU.CornerRadius = UDim.new(0, 10)
							bU.Parent = bT
							local bV = _iw("UIStroke")
							bV.Color = _cr(60, 130, 240)
							bV.Thickness = 1.5
							bV.Parent = bT
							local bW = _iw("TextLabel")
							bW.Position = _uo(20, 16)
							bW.Size = _un(1, -40, 0, 28)
							bW.BackgroundTransparency = 1
							bW.Text = "KATALYST — STAND OUT"
							bW.TextSize = 18
							bW.TextColor3 = _cr(240, 244, 255)
							bW.TextXAlignment = Enum.TextXAlignment.Left
							bW.Parent = bT
							bq.applyLabelFont(bW, M5.CurrentFontName)
							local bX = _iw("TextLabel")
							bX.Position = _uo(20, 52)
							bX.Size = _un(1, -40, 0, 24)
							bX.BackgroundTransparency = 1
							bX.Text = "Status: Idle"
							bX.TextSize = 14
							bX.TextColor3 = _cr(150, 195, 255)
							bX.TextXAlignment = Enum.TextXAlignment.Left
							bX.Parent = bT
							bq.applyLabelFont(bX, M5.CurrentFontName)
							local bY = _iw("TextLabel")
							bY.Position = _uo(20, 82)
							bY.Size = _un(1, -40, 0, 24)
							bY.BackgroundTransparency = 1
							bY.Text = "Session: 0 items gained"
							bY.TextSize = 13
							bY.TextColor3 = _cr(190, 200, 215)
							bY.TextXAlignment = Enum.TextXAlignment.Left
							bY.Parent = bT
							bq.applyLabelFont(bY, M5.CurrentFontName)
							local bZ = _iw("TextLabel")
							bZ.Position = _uo(20, 110)
							bZ.Size = _un(1, -40, 0, 24)
							bZ.BackgroundTransparency = 1
							bZ.Text = "Server: Main"
							bZ.TextSize = 13
							bZ.TextColor3 = _cr(165, 175, 190)
							bZ.TextXAlignment = Enum.TextXAlignment.Left
							bZ.Parent = bT
							bq.applyLabelFont(bZ, M5.CurrentFontName)
							local b0 = _iw("TextButton")
							b0.AnchorPoint = _v2(0.5, 1)
							b0.Position = _un(0.5, 0, 1, -18)
							b0.Size = _uo(180, 32)
							b0.BackgroundColor3 = _cr(45, 105, 220)
							b0.TextColor3 = _cr(255, 255, 255)
							b0.Text = "Show Screen"
							b0.TextSize = 14
							b0.BorderSizePixel = 0
							b0.Parent = bT
							bq.applyLabelFont(b0, M5.CurrentFontName)
							local b1 = _iw("UICorner")
							b1.CornerRadius = UDim.new(0, 6)
							b1.Parent = b0
							b0.MouseButton1Click:Connect(function()
								by("SOHideScreen", _F)
							end)
							M5.HideScreen.Gui = bS
							M5.HideScreen.TitleLabel = bW
							M5.HideScreen.StatusLabel = bX
							M5.HideScreen.StatsLabel = bY
							M5.HideScreen.ServerLabel = bZ
							a3.HideBannerGui = bS
							return bS
						end
						local function bR()
							if not M5.HideScreen.Gui or not M5.HideScreen.Gui.Enabled then
								return
							end
							local bS = bq.formatDuration(os.clock() - M5.Session.StartedAt)
							if M5.HideScreen.StatsLabel then
								M5.HideScreen.StatsLabel.Text = _sf(
									"Session: %s | Gained: %d | FPS: %d",
									bS,
									M5.Session.GainedTotal,
									_mf(M5.Perf.FpsValue + 0.5)
								)
							end
							if M5.HideScreen.ServerLabel and bq.getServerSummaryText then
								M5.HideScreen.ServerLabel.Text = bq.getServerSummaryText()
							end
							if M5.HideScreen.StatusLabel then
								local bT = "Idle"
								for k, v in _pr(a0) do
									if
										v == _T
										and type(k) == "string"
										and k:sub(1, 2) == "SO"
										and k:find("Farm", 1, _T)
									then
										bT = k:sub(3)
										break
									end
								end
								M5.HideScreen.StatusLabel.Text = "Status: " .. bT
							end
						end
						local function bS(bT)
							a0.SOHideScreen = bT and _T or _F
							local bU = bQ()
							if bU then
								bU.Enabled = a0.SOHideScreen
								if a0.SOHideScreen then
									bR()
								end
							end
						end
						local function bT(bU, bV)
							a0.SOFpsCapEnabled = bU and _T or _F
							if bV ~= nil then
								a0.SOFpsCapValue = _mc(_tn(bV) or 60, 15, 360)
							end
							local bW = bs("setfpscap")
							if type(bW) == "function" then
								local bX = a0.SOFpsCapEnabled and (_tn(a0.SOFpsCapValue) or 60) or 0
								_pc(bW, bX)
							end
						end
						local function bU(bV)
							table.clear(M5.Identity.Substitutions)
							if not bo or #bV == 0 then
								return
							end
							local bW = _ts(bo.DisplayName or "")
							local bX = _ts(bo.Name or "")
							local bY = _ts(bo.UserId or "")
							if #bW > 0 then
								M5.Identity.Substitutions[bW] = bV
							end
							if #bX > 0 then
								M5.Identity.Substitutions["@" .. bX] = "@" .. bV
								M5.Identity.Substitutions[bX] = bV
							end
							if #bY > 0 and bY ~= "0" then
								M5.Identity.Substitutions[bY] = "1"
							end
						end
						local function bV(bW)
							local s = _ts(bW or "")
							if #s == 0 then
								return s
							end
							local bX = s
							for bY, bZ in _pr(M5.Identity.Substitutions) do
								if #bY > 0 and bX:find(bY, 1, _T) then
									local b0 = bY:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")
									bX = bX:gsub(b0, bZ)
								end
							end
							return bX
						end
						local function bW(bX)
							if not bX or not bX.Parent then
								return
							end
							if bX:IsA("TextLabel") or bX:IsA("TextButton") or bX:IsA("TextBox") then
								local bY, bZ = _pc(function()
									return bX.Text
								end)
								if bY and type(bZ) == "string" and #bZ > 0 then
									local b0 = bV(bZ)
									if b0 ~= bZ then
										if M5.Identity.SavedTexts[bX] == nil then
											M5.Identity.SavedTexts[bX] = bZ
										end
										_pc(function()
											bX.Text = b0
										end)
									end
								end
								if
									not M5.Identity.TextConns[bX]
									and type(bX.GetPropertyChangedSignal) == "function"
								then
									local b0, b1 = _pc(bX.GetPropertyChangedSignal, bX, "Text")
									if b0 and b1 then
										M5.Identity.TextConns[bX] = b1:Connect(function()
											if M5.Identity.Active and bX.Parent then
												local b2, b3 = _pc(function()
													return bX.Text
												end)
												if b2 and type(b3) == "string" then
													local b4 = bV(b3)
													if b4 ~= b3 then
														_pc(function()
															bX.Text = b4
														end)
													end
												end
											end
										end)
									end
								end
							end
						end
						local function bX()
							if not M5.Identity.Active then
								return
							end
							local bY = {}
							if bo and type(bo.FindFirstChildOfClass) == "function" then
								local pg = bo:FindFirstChildOfClass("PlayerGui")
								if pg then
									_tin(bY, pg)
								end
							end
							if bn then
								_tin(bY, bn)
							end
							local bZ = bD()
							if bZ then
								_tin(bY, bZ)
								local b0 = bE(bZ)
								if b0 and #M5.Identity.Alias > 0 then
									_pc(function()
										b0.DisplayName = M5.Identity.Alias
									end)
								end
							end
							for _, b0 in _ip(bY) do
								for _, b1 in _ip(b0:GetDescendants()) do
									bW(b1)
								end
							end
						end
						local function bY()
							M5.Identity.Active = _F
							a0.SOIdentitySpoof = _F
							for bZ, b0 in _pr(M5.Identity.TextConns) do
								if b0 and type(b0.Disconnect) == "function" then
									_pc(b0.Disconnect, b0)
								end
							end
							table.clear(M5.Identity.TextConns)
							for bZ, b0 in _pr(M5.Identity.SavedTexts) do
								if bZ and bZ.Parent then
									_pc(function()
										bZ.Text = b0
									end)
								end
							end
							table.clear(M5.Identity.SavedTexts)
							table.clear(M5.Identity.Substitutions)
							local bZ = bE()
							if bZ and bo then
								_pc(function()
									bZ.DisplayName = bo.DisplayName
								end)
							end
							bA("IdentityDescAdded")
						end
						local function bZ(b0)
							local b1 = bq.trimString(b0 or bw("SOIdentityAlias", ""))
							if #b1 == 0 then
								bt("Identity", "Type a name first", 3, "Warning")
								return _F
							end
							M5.Identity.Alias = b1
							M5.Identity.Active = _T
							a0.SOIdentitySpoof = _T
							a0.SOIdentityAlias = b1
							bU(b1)
							bX()
							if bo and type(bo.FindFirstChildOfClass) == "function" then
								local pg = bo:FindFirstChildOfClass("PlayerGui")
								if pg then
									bz(
										"IdentityDescAdded",
										pg.DescendantAdded:Connect(function(b2)
											if M5.Identity.Active then
												bW(b2)
											end
										end)
									)
								end
							end
							bt("Identity", "Name changed on your screen", 3, "Success")
							return _T
						end
						local function b0(b1)
							if b1 then
								local b2 = bq.trimString(bw("SOIdentityAlias", ""))
								if #b2 == 0 then
									b2 = "StandUser"
									a0.SOIdentityAlias = b2
								end
								bZ(b2)
							else
								bY()
								bt("Identity", "Names restored", 2.5, "Info")
							end
						end
						bq.setHideMapEnabled = bM
						bq.setHideOthersEnabled = bO
						bq.setHideScreenEnabled = bS
						bq.setFpsCapEnabled = bT
						bq.applyIdentitySpoof = bZ
						bq.restoreIdentityNames = bY
						bq.setIdentitySpoofEnabled = b0
						bq._stepHideOthers = bP
						bq._updateHideScreenBanner = bR
					end
					do
						local bM = {
							"admin",
							"mod",
							"staff",
							"owner",
							"dev",
							"moderator",
							"founder",
							"manager",
							"tester",
							"builder",
							"helper",
						}
						local function bN(bO)
							if not bO or bO == bo then
								return _F, nil
							end
							local bP = _ts(bO.Name):lower()
							local bQ = _ts(bO.DisplayName):lower()
							for _, kw in _ip(bM) do
								if bP:find(kw, 1, _T) or bQ:find(kw, 1, _T) then
									return _T, "name:" .. kw
								end
							end
							if
								game
								and game.CreatorType == Enum.CreatorType.Group
								and _tn(game.CreatorId)
								and game.CreatorId > 0
							then
								local bR, bS = _pc(bO.GetRankInGroup, bO, game.CreatorId)
								if bR and _tn(bS) and _tn(bS) >= 100 then
									local bT, bU = _pc(bO.GetRoleInGroup, bO, game.CreatorId)
									return _T, "group:" .. _ts(bT and bU or bS)
								end
							end
							return _F, nil
						end
						local function bO()
							if not a9 then
								return {}
							end
							local bP = {}
							for _, bQ in _ip(a9:GetPlayers()) do
								local bR, bS = bN(bQ)
								if bR then
									_tin(bP, { player = bQ, reason = bS })
									if not M5.StaffAlertedAt[bQ.UserId] then
										M5.StaffAlertedAt[bQ.UserId] = os.clock()
										if bw("SOStaffWarn", _F) then
											bt("Staff Detected", _sf("%s (%s)", bQ.Name, _ts(bS)), 6, "Warning")
										end
										if bw("SOWebhookStaff", _T) and bq.sendWebhook then
											bq.sendWebhook(
												"StaffAlert",
												"Staff Detected",
												_sf("%s (%s) is in server `%s`", bQ.Name, _ts(bS), _ts(game.JobId)),
												15158332
											)
										end
									end
									if bw("SOStaffLeave", _F) and bo then
										_pc(function()
											bo:Kick("Katalyst: Staff detected (" .. bQ.Name .. ")")
										end)
										return bP
									elseif bw("SOStaffHop", _F) and type(aW.serverHop) == "function" then
										aW.serverHop(bw("HopTo", "Smallest"))
										return bP
									end
								end
							end
							return bP
						end
						local function bP()
							if not a9 then
								return
							end
							local bQ = bF()
							if not bQ then
								return
							end
							local bR = bQ.Position
							local bS = _tn(bw("SONearbyRange", 180)) or 180
							local bT = bS * 1.2
							local bU = bw("SONearbyAlert", _F)
							local bV = bw("SONearbyAutoLeave", _F)
							for _, bW in _ip(a9:GetPlayers()) do
								if bW ~= bo then
									local bX = bF(bD(bW))
									local bY = bX and (bX.Position - bR).Magnitude or math.huge
									if bY <= bS then
										if bV and bo then
											_pc(function()
												bo:Kick("Katalyst: Player nearby (" .. bW.Name .. ")")
											end)
											return
										end
										if bU and not M5.NearbyAlertedAt[bW] then
											M5.NearbyAlertedAt[bW] = os.clock()
											bt(
												"Nearby Player",
												_sf("%s is %s away", bW.Name, bq.formatDistance(bY)),
												4,
												"Warning"
											)
										end
									elseif bY > bT then
										M5.NearbyAlertedAt[bW] = nil
									end
								end
							end
						end
						local function bQ(bR)
							a0.SOJoinLeaveLog = bR and _T or _F
							bA("JoinLog05")
							bA("LeaveLog05")
							if a0.SOJoinLeaveLog and a9 then
								bz(
									"JoinLog05",
									a9.PlayerAdded:Connect(function(bS)
										if S.Unloaded or not bw("SOJoinLeaveLog", _F) then
											return
										end
										local bT = os.date("%H:%M:%S")
										_tin(M5.JoinLeaveLogs, _sf("[%s] + %s (%s)", bT, bS.Name, bS.DisplayName))
										if #M5.JoinLeaveLogs > 60 then
											_trm(M5.JoinLeaveLogs, 1)
										end
										local bU, bV = bN(bS)
										if bU then
											bt("Staff Joined", _sf("%s (%s)", bS.Name, _ts(bV)), 6, "Warning")
										else
											bt("Player Joined", bS.Name, 2.5, "Info")
										end
									end)
								)
								bz(
									"LeaveLog05",
									a9.PlayerRemoving:Connect(function(bS)
										if S.Unloaded or not bw("SOJoinLeaveLog", _F) then
											return
										end
										local bT = os.date("%H:%M:%S")
										_tin(M5.JoinLeaveLogs, _sf("[%s] - %s", bT, bS.Name))
										if #M5.JoinLeaveLogs > 60 then
											_trm(M5.JoinLeaveLogs, 1)
										end
										M5.NearbyAlertedAt[bS] = nil
										M5.StaffAlertedAt[bS.UserId] = nil
										bt("Player Left", bS.Name, 2.5, "Info")
									end)
								)
							end
						end
						local function bR()
							if not bw("SOEventNotifier", _F) or not workspace then
								return
							end
							local bS = workspace:FindFirstChild("Game")
							local bT =
								{ workspace:FindFirstChild("WorldEvents"), bS and bS:FindFirstChild("WorldEvents") }
							for _, bU in _ip(bT) do
								if bU then
									for _, bV in _ip(bU:GetChildren()) do
										local id = bV:GetAttribute("WorldEventId") or bV:GetDebugId()
										if not M5.WorldEventSeen[id] then
											M5.WorldEventSeen[id] = os.clock()
											bt("World Event", _ts(bV.Name) .. " spawned", 5, "Info")
											if bw("SOWebhookEvents", _T) and bq.sendWebhook then
												bq.sendWebhook(
													"WorldEvent",
													"World Event Spawned",
													_ts(bV.Name) .. " is active!",
													3447003
												)
											end
										end
									end
								end
							end
						end
						local function bS()
							local bT = bD()
							local bU = bF(bT)
							local bV = bE(bT)
							if bw("SOAntiVoid", _F) and bU and bV and bV.Health > 0 then
								if bU.Position.Y > -60 then
									M5.LastSafeCFrame = bU.CFrame
								elseif bU.Position.Y < -120 and M5.LastSafeCFrame then
									_pc(function()
										bU.CFrame = M5.LastSafeCFrame
										bU.AssemblyLinearVelocity = _V3.zero
									end)
								end
							end
							if bw("SOAntiFling", _F) then
								if bU then
									local bW = bU.AssemblyAngularVelocity
									if bW and bW.Magnitude and bW.Magnitude > 120 then
										_pc(function()
											bU.AssemblyAngularVelocity = _V3.zero
										end)
									end
									local bX = bU.AssemblyLinearVelocity
									if bX and bX.Magnitude and bX.Magnitude > 250 then
										_pc(function()
											bU.AssemblyLinearVelocity = _V3.zero
										end)
									end
								end
								if a9 then
									for _, bW in _ip(a9:GetPlayers()) do
										if bW ~= bo then
											local ch = bD(bW)
											if ch then
												for _, bX in _ip(ch:GetChildren()) do
													if bX:IsA("BasePart") then
														local bY = bX.AssemblyAngularVelocity
														local bZ = bX.AssemblyLinearVelocity
														local b0 = bY and bY.Magnitude and bY.Magnitude > 180
														local b1 = bZ and bZ.Magnitude and bZ.Magnitude > 240
														if b0 or b1 then
															_pc(function()
																bX.CanCollide = _F
																bX.AssemblyAngularVelocity = _V3.zero
																bX.AssemblyLinearVelocity = _V3.zero
															end)
														end
													end
												end
											end
										end
									end
								end
							end
						end
						local function bT(bU)
							a0.SOAntiKick = bU and _T or _F
							if M5.AntiKickInstalled or not a0.SOAntiKick then
								return
							end
							local bV = bs("hookmetamethod")
							local bW = bs("getnamecallmethod")
							if type(bV) ~= "function" or type(bW) ~= "function" then
								return
							end
							local bX = _pc(function()
								local bY
								bY = bV(game, "__namecall", function(self, ...)
									local bZ = _ts(bW()):lower()
									if bw("SOAntiKick", _F) and not S.Unloaded and self == bo and bZ == "kick" then
										return nil
									end
									return bY(self, ...)
								end)
							end)
							if bX then
								M5.AntiKickInstalled = _T
							end
						end
						local function bU()
							if bw("SOStaffWarn", _F) or bw("SOStaffHop", _F) or bw("SOStaffLeave", _F) then
								bO()
							end
							if bw("SONearbyAlert", _F) or bw("SONearbyAutoLeave", _F) then
								bP()
							end
							bR()
						end
						bq.isPlayerStaff = bN
						bq.scanStaffNow = bO
						bq.setJoinLeaveLoggerEnabled = bQ
						bq.installAntiKickHook = bT
						bq._stepAntiVoidAndAntiFling = bS
						bq._stepWatchdogs = bU
					end
					do
						local bM = "KatalystHub/StandOut/rejoin_spot.json"
						local bN = "KatalystHub/StandOut/menu_left.txt"
						local bO = "KatalystHub/StandOut/hop_resume_at.txt"
						local bP = 3600
						local function bQ()
							if not workspace then
								return nil
							end
							return workspace:FindFirstChild("ServerInfo")
						end
						local function bR()
							local bS = bQ()
							if bS then
								local st = bS:GetAttribute("ServerType")
								if type(st) == "string" and #st > 0 then
									return st
								end
							end
							if workspace and workspace:GetAttribute("TrainRaidServer") ~= nil then
								return "Raid"
							end
							return "Main"
						end
						local function bS()
							local bT = bQ()
							if bT then
								local bU = _tn(bT:GetAttribute("StartedAt"))
								if bU and workspace and type(workspace.GetServerTimeNow) == "function" then
									local bV, bW = _pc(workspace.GetServerTimeNow, workspace)
									if bV and type(bW) == "number" then
										return _mx(0, bW - bU)
									end
								end
								if bT:IsA("ValueBase") then
									local bV = _tn(bT.Value)
									if bV then
										return _mx(0, bV)
									end
								end
							end
							return nil
						end
						local function bT()
							local bU = bR()
							local up = bS()
							local bV = a9 and #a9:GetPlayers() or 1
							if up then
								return _sf("This server: %s  up %s  (%d players)", bU, bq.formatDuration(up), bV)
							end
							return _sf("This server: %s  (%d players)", bU, bV)
						end
						local function bU()
							local up = bS()
							if not up then
								return "Shuts down in: -"
							end
							local bV = _mx(0, bP - up)
							return "Shuts down in: " .. bq.formatDuration(bV)
						end
						local function bV()
							local bW = 0
							local bX = 0
							if bm then
								_pc(function()
									local bY = bm:FindFirstChild("Network")
									local bZ = bY and bY:FindFirstChild("ServerStatsItem")
									local b0 = bZ and bZ:FindFirstChild("Data Ping")
									if b0 and type(b0.GetValue) == "function" then
										bW = _mf(_tn(b0:GetValue()) or 0)
									end
								end)
								if type(bm.GetTotalMemoryUsageMb) == "function" then
									local bY, mb = _pc(bm.GetTotalMemoryUsageMb, bm)
									if bY and type(mb) == "number" then
										bX = _mf(mb + 0.5)
									end
								end
							end
							local bY = _mx(1, _mf(M5.Perf.FpsValue + 0.5))
							return _sf("FPS: %d | Ping: %d ms | Mem: %d MB", bY, bW, bX)
						end
						local function bW(bX)
							if not bh then
								return {}
							end
							local bY = _ts(bX or bw("ServerBrowserOrder", "Smallest"))
							local bZ = (bY == "Fullest" or bY == "Desc") and "Desc" or "Asc"
							local b0 = {}
							local b1 = ""
							local b2 = 0
							while b2 < 3 do
								b2 += 1
								local b3 = (#b1 > 0) and ("&cursor=" .. b1) or ""
								local b4 = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100%s",
									game.PlaceId,
									bZ,
									b3
								)
								local ok, b5 = bq.httpRequestSafe({ Url = b4, Method = "GET" })
								if not ok or not b5 or type(b5.Body) ~= "string" then
									break
								end
								local b6, b7 = _pc(bh.JSONDecode, bh, b5.Body)
								if not b6 or type(b7) ~= "table" or type(b7.data) ~= "table" then
									break
								end
								for _, b8 in _ip(b7.data) do
									if type(b8) == "table" and b8.id ~= game.JobId then
										local b9 = _tn(b8.playing)
										local b_ = _tn(b8.maxPlayers)
										if b9 and b_ and b9 < b_ then
											_tin(
												b0,
												{ id = _ts(b8.id), playing = b9, maxPlayers = b_, ping = _tn(b8.ping)
													or 9999 }
											)
										end
									end
								end
								local b8 = b7.nextPageCursor
								if type(b8) == "string" and #b8 > 0 then
									b1 = b8
								else
									break
								end
							end
							M5.PublicBrowser.Servers = b0
							M5.PublicBrowser.LastFetchAt = os.clock()
							table.clear(M5.PublicBrowser.MapByLabel)
							local b3 = _tn(bw("ServerMinPlayers", 0)) or 0
							local b4 = _tn(bw("ServerMaxPlayers", 100)) or 100
							local b5 = {}
							for b6, b7 in _ip(b0) do
								if b7.playing >= b3 and b7.playing <= b4 then
									local b8 = (b7.ping < 9999) and (_ts(b7.ping) .. " ms") or "-"
									local b9 = _sf("#%d  %d/%d players  %s", b6, b7.playing, b7.maxPlayers, b8)
									_tin(b5, b9)
									M5.PublicBrowser.MapByLabel[b9] = b7.id
								end
							end
							if #b5 == 0 then
								_tin(b5, "No suitable servers")
							end
							return b5
						end
						local function bX(bY)
							local bZ = bq.trimString(bY or bw("SOJobId", ""))
							local b0 = bZ:match("gameInstanceId=([%x%-]+)")
							if b0 then
								bZ = b0
							end
							if #bZ < 8 then
								bt("Join Job ID", "Enter a valid Job ID or launch link first", 3, "Warning")
								return _F
							end
							if bf and bo then
								bt("Server", "Joining " .. bZ:sub(1, 8) .. "...", 2, "Info")
								local b1 = _pc(bf.TeleportToPlaceInstance, bf, game.PlaceId, bZ, bo)
								if not b1 then
									bt("Server", "That server's gone", 3, "Error")
								end
								return b1
							end
							return _F
						end
						local function bY()
							local bZ = M5.PublicBrowser.SelectedLabel
							local b0 = bZ and M5.PublicBrowser.MapByLabel[bZ]
							if not b0 then
								bt("Server Browser", "Pick a server first", 2, "Warning")
								return _F
							end
							return bX(b0)
						end
						local function bZ(b0)
							local b1 = _ts(b0 or bw("HopTo", "Smallest"))
							if bR() == "Raid" then
								local b2 = os.clock()
								if (b2 - M5.ServerMeta.LastHopConfirmAt) > 5 then
									M5.ServerMeta.LastHopConfirmAt = b2
									bt(
										"Server Hop",
										"You're in a raid: press Server Hop again within 5 s to leave it",
										5,
										"Warning"
									)
									return _F
								end
							end
							bW(b1 == "Fullest" and "Fullest" or "Smallest")
							local b2 = M5.PublicBrowser.Servers
							if #b2 == 0 then
								bt("Server Hop", "No suitable server found right now", 4, "Warning")
								return _F
							end
							local b3 = nil
							if b1 == "Random" then
								b3 = b2[math.random(1, #b2)].id
							elseif b1 == "Lowest Ping" then
								local b4 = math.huge
								for _, b5 in _ip(b2) do
									if b5.ping < b4 then
										b4 = b5.ping
										b3 = b5.id
									end
								end
							else
								b3 = b2[1].id
							end
							if b3 and bf and bo then
								local b4 = _pc(bf.TeleportToPlaceInstance, bf, game.PlaceId, b3, bo)
								return b4
							end
							return _F
						end
						local function b0()
							local b1 = bF()
							if b1 and type(b1.CFrame.GetComponents) == "function" then
								local b2 = { b1.CFrame:GetComponents() }
								bq.writeJsonFile(bM, { place = game.PlaceId, at = os.time(), cf = b2 })
							end
							bt("Rejoin", "Rejoining same spot...", 2.5, "Info")
							if bf and bo then
								if a9 and #a9:GetPlayers() <= 1 then
									_pc(bf.Teleport, bf, game.PlaceId, bo)
								else
									_pc(bf.TeleportToPlaceInstance, bf, game.PlaceId, game.JobId, bo)
								end
								return _T
							end
							return _F
						end
						local function b1()
							local b2 = bq.readJsonFile(bM)
							if type(b2) ~= "table" or _tn(b2.place) ~= game.PlaceId then
								return _F
							end
							local b3 = os.time() - (_tn(b2.at) or 0)
							if b3 < 0 or b3 > 180 or type(b2.cf) ~= "table" or #b2.cf < 12 then
								return _F
							end
							local b4 = bs("delfile")
							if type(b4) == "function" then
								_pc(b4, bM)
							end
							local b5 = bF()
							if b5 then
								_pc(function()
									b5.CFrame = _cf(table.unpack(b2.cf, 1, 12))
									b5.AssemblyLinearVelocity = _V3.zero
								end)
								bt("Rejoin", "Returned to saved spot", 3, "Success")
								return _T
							end
							return _F
						end
						local function b2()
							local b3 = bs("setclipboard")
							if type(b3) ~= "function" then
								bt("Server", "Clipboard API unavailable", 3, "Warning")
								return _F
							end
							local ok = _pc(b3, _ts(game.JobId))
							bt("Server", ok and "Job ID copied" or "Couldn't copy it", 3, ok and "Success" or "Error")
							return ok
						end
						local function b3()
							local b4 = bs("setclipboard")
							if type(b4) ~= "function" then
								bt("Server", "Clipboard API unavailable", 3, "Warning")
								return _F
							end
							local b5 = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							local ok = _pc(b4, b5)
							bt(
								"Server",
								ok and "Server join link copied" or "Couldn't copy link",
								3,
								ok and "Success" or "Error"
							)
							return ok
						end
						local function b4(b5)
							a0.SOAutoRejoinDisconnect = b5 and _T or _F
							bA("AutoRejoin05")
							if a0.SOAutoRejoinDisconnect and bl and bl.ErrorMessageChanged then
								bz(
									"AutoRejoin05",
									bl.ErrorMessageChanged:Connect(function()
										if bw("SOAutoRejoinDisconnect", _F) and not S.Unloaded then
											_tkd(1.5, function()
												if bw("SOAutoRejoinDisconnect", _F) and not S.Unloaded then
													b0()
												end
											end)
										end
									end)
								)
							end
						end
						local function b5()
							if M5.Labels.ServerInfo and M5.Labels.ServerInfo.SetText then
								M5.Labels.ServerInfo:SetText(bT())
							end
							if M5.Labels.ShutdownInfo and M5.Labels.ShutdownInfo.SetText then
								M5.Labels.ShutdownInfo:SetText(bU())
							end
							if M5.Labels.PerfInfo and M5.Labels.PerfInfo.SetText then
								M5.Labels.PerfInfo:SetText(bV())
							end
							if not bw("SOShutdownHop", _F) or M5.ServerMeta.Leaving then
								return
							end
							if (os.clock() - M5.ServerMeta.LoadedAt) < 15 then
								return
							end
							local up = bS()
							if not up then
								return
							end
							local b6 = _mc(_tn(bw("SOShutdownMinutes", 5)) or 5, 1, 30)
							if up >= (bP - b6 * 60) and (os.clock() - M5.ServerMeta.LastShutdownHopAt) > 30 then
								M5.ServerMeta.LastShutdownHopAt = os.clock()
								M5.ServerMeta.Leaving = _T
								local b7 = bs("writefile")
								if type(b7) == "function" then
									_pc(b7, bN, _ts(game.JobId))
									_pc(b7, bO, _ts(os.time()))
								end
								bt("Server Watchdog", "Server shuts down soon — hopping", 4, "Warning")
								bZ(bw("HopTo", "Smallest"))
							end
						end
						local function b6()
							if not bk then
								return
							end
							_tks(function()
								local ok, b7 = _pc(bk.GetProductInfo, bk, game.PlaceId)
								if ok and type(b7) == "table" and type(b7.Name) == "string" and #b7.Name > 0 then
									M5.ServerMeta.PlaceName = b7.Name
								end
							end)
						end
						bq.getServerType = bR
						bq.getServerUptimeSeconds = bS
						bq.getServerSummaryText = bT
						bq.getShutdownSummaryText = bU
						bq.getPerfSummaryText = bV
						bq.fetchPublicServers = bW
						bq.joinJobId = bX
						bq.joinSelectedBrowserServer = bY
						bq.hopWithMode = bZ
						bq.rejoinSameSpot = b0
						bq.restoreSavedRejoinSpot = b1
						bq.copyJobId = b2
						bq.copyJoinLink = b3
						bq.setAutoRejoinDisconnect = b4
						bq.resolvePlaceNameAsync = b6
						bq._stepServerAndShutdownWatchdog = b5
					end
					do
						local function bM(bN, bO)
							local bP = _ts(bN or "")
							local n = _tn(bO) or 1
							if #bP == 0 or n <= 0 then
								return
							end
							M5.Session.GainedTotal += n
							M5.Session.GainedBy[bP] = (M5.Session.GainedBy[bP] or 0) + n
						end
						local function bN(bO, bP)
							local bQ = {}
							for k, v in _pr(bO or {}) do
								_tin(bQ, { name = k, count = v })
							end
							table.sort(bQ, function(a, b)
								if a.count ~= b.count then
									return a.count > b.count
								end
								return a.name < b.name
							end)
							local bR = {}
							local bS = 0
							local bT = _tn(bP) or 950
							for _, bU in _ip(bQ) do
								local bV = _sf("• %s x%d", bU.name, bU.count)
								if bS + #bV + 1 > bT then
									_tin(bR, "...")
									break
								end
								_tin(bR, bV)
								bS += #bV + 1
							end
							if #bR == 0 then
								return "Nothing yet"
							end
							return _tcc(bR, "\n")
						end
						local function bO(bP, bQ, bR, bS)
							return {
								title = _ts(bP or "Katalyst — STAND OUT"),
								description = _ts(bQ or ""),
								color = _tn(bR) or 3066993,
								fields = bS,
								footer = {
									text = _sf(
										"STAND OUT | %s | JobId: %s",
										bo and bo.Name or "Player",
										_ts(game.JobId)
									),
								},
							}
						end
						local function bP(bQ, bR, bS, bT, bU, bV)
							if not bV and not bw("SOWebhookEnabled", _F) then
								return _F
							end
							local bW = bq.trimString(bw("SOWebhookUrl", ""))
							if #bW == 0 or not bW:match("^https?://") then
								return _F
							end
							local bX = os.clock()
							if not bV and (bX - (M5.Session.WebhookCooldowns[bQ] or 0)) < 3 then
								return _F
							end
							M5.Session.WebhookCooldowns[bQ] = bX
							if not bh then
								return _F
							end
							local bY = { username = "Katalyst — STAND OUT", embeds = { bO(bR, bS, bT, bU) } }
							local bZ, b0 = _pc(bh.JSONEncode, bh, bY)
							if not bZ or type(b0) ~= "string" then
								return _F
							end
							_tks(function()
								bq.httpRequestSafe({
									Url = bW,
									Method = "POST",
									Headers = { ["Content-Type"] = "application/json" },
									Body = b0,
								})
							end)
							return _T
						end
						local function bQ()
							local bR = {
								{ name = "Items Gained", value = "• Mysterious Arrow x1", inline = _F },
								{ name = "Done", value = bq.formatDuration(os.clock() - M5.Session.StartedAt), inline = _F },
							}
							local ok = bP(
								"Test",
								"Webhook Connected",
								"STAND OUT webhooks are working. Your posts look like this",
								3066993,
								bR,
								_T
							)
							bt(
								"Webhook",
								ok and "Test webhook sent" or "Enter a valid Discord webhook URL first",
								3,
								ok and "Success" or "Warning"
							)
							return ok
						end
						local function bR()
							local bS = {
								{
									name = _sf("Items Gained (%d)", M5.Session.GainedTotal),
									value = bN(M5.Session.GainedBy, 1000),
									inline = _F,
								},
								{ name = "Done", value = bq.formatDuration(os.clock() - M5.Session.StartedAt), inline = _F },
							}
							local ok = bP(
								"SessionReport",
								"Session Report",
								"Your totals this session, across hops and raids",
								5793266,
								bS,
								_T
							)
							bt(
								"Webhook",
								ok and "Session report sent" or "Enter a valid Discord webhook URL first",
								3,
								ok and "Success" or "Warning"
							)
							return ok
						end
						bq.recordSessionGain = bM
						bq.buildWebhookEmbed = bO
						bq.sendWebhook = bP
						bq.sendTestWebhook = bQ
						bq.sendSessionReport = bR
					end
					do
						local bM = aZ.EspTab
						if bM and type(bM.AddGroupbox) == "function" then
							local bN = bM:AddGroupbox("HUD & Visual Overlays", "scan-eye")
							bJ(bN, "SOESPTarget", {
								Text = "ESP Target",
								Values = { "All", "Nearest Player", "Stand Users Only", "Bounty Targets" },
								Default = "All",
								Callback = function(v)
									a0.SOESPTarget = _ts(v or "All")
								end,
							})
							bH(bN, "SOESPNearest", {
								Text = "Nearest Player Only",
								Default = _F,
								Callback = function(v)
									a0.SOESPNearest = v
								end,
							})
							bH(bN, "SOHudEspBox", {
								Text = "2D Box Overlay",
								Description = "Slimetime 2D box and status overlay",
								Default = _F,
								Callback = function(v)
									a0.SOHudEspBox = v
								end,
							})
							bH(bN, "SOHudEspBoxFill", {
								Text = "Filled Box",
								Default = _F,
								Callback = function(v)
									a0.SOHudEspBoxFill = v
								end,
							})
							bH(bN, "SOHudEspHealth", {
								Text = "Health Bar & Text",
								Default = _T,
								Callback = function(v)
									a0.SOHudEspHealth = v
								end,
							})
							bH(bN, "SOHudEspPosture", {
								Text = "Block / Posture Bar",
								Default = _T,
								Callback = function(v)
									a0.SOHudEspPosture = v
								end,
							})
							bH(bN, "SOHudEspDistance", {
								Text = "Show Distance",
								Default = _T,
								Callback = function(v)
									a0.SOHudEspDistance = v
								end,
							})
							bH(bN, "SOHudEspWeapon", {
								Text = "Show Stand / Held Item",
								Default = _T,
								Callback = function(v)
									a0.SOHudEspWeapon = v
								end,
							})
							bH(bN, "SOPlayerChams", {
								Text = "Player Chams",
								Default = _F,
								Callback = function(v)
									a0.SOPlayerChams = v
								end,
							})
							bL(bN, "SOPlayerChamsColor", {
								Text = "Chams Colour",
								Default = _cr(0, 210, 255),
								Callback = function(c)
									a0.SOPlayerChamsColor = c
								end,
							})
							bH(bN, "SOPlayerTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(v)
									a0.SOPlayerTracers = v
								end,
							})
							bJ(bN, "SOEspFont", {
								Text = "ESP Font",
								Values = bq.FONT_NAMES,
								Default = "GothamBold",
								Callback = function(v)
									bq.setEspFont(v)
								end,
							})
							local bO = bM:AddGroupbox("Boss, NPC & Event ESP", "compass")
							bH(bO, "SOMobESPNearest", {
								Text = "Nearest Mob Only",
								Default = _F,
								Callback = function(v)
									a0.SOMobESPNearest = v
								end,
							})
							bH(bO, "SOBossESP", {
								Text = "Boss ESP",
								Default = _F,
								Callback = function(v)
									a0.SOBossESP = v
								end,
							})
							bL(bO, "SOBossESPColor", {
								Text = "Boss ESP Color",
								Default = _cr(255, 65, 95),
								Callback = function(c)
									a0.SOBossESPColor = c
								end,
							})
							bH(bO, "SONpcESP", {
								Text = "NPC ESP",
								Default = _F,
								Callback = function(v)
									a0.SONpcESP = v
								end,
							})
							bL(bO, "SONpcESPColor", {
								Text = "NPC ESP Color",
								Default = _cr(115, 255, 185),
								Callback = function(c)
									a0.SONpcESPColor = c
								end,
							})
							bH(bO, "SORokaPotESP", {
								Text = "Roka Pot & Growth ESP",
								Default = _F,
								Callback = function(v)
									a0.SORokaPotESP = v
								end,
							})
							bH(bO, "SOEventESP", {
								Text = "World Events & Drops ESP",
								Default = _F,
								Callback = function(v)
									a0.SOEventESP = v
								end,
							})
							bO:AddButton({
								Text = "Clear All ESP",
								Callback = function()
									bq.clearAllEsp()
									bt("ESP", "Cleared all ESP overlays", 2, "Info")
								end,
							})
						end
						local bN = aZ.ServerTab
						if bN and type(bN.AddGroupbox) == "function" then
							local bO = bN:AddGroupbox("Camera, Lighting & Environment", "camera")
							bH(bO, "SONoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function(v)
									bq.setNoFogEnabled(v)
								end,
							})
							bH(bO, "SONoAtmosphere", {
								Text = "Clear Atmosphere & PostEffects",
								Default = _F,
								Callback = function(v)
									bq.setNoAtmosphereEnabled(v)
								end,
							})
							bH(bO, "SOForceHour", {
								Text = "Force ClockTime",
								Default = _F,
								Callback = function(v)
									bq.setForceHourEnabled(v, a0.ForceHourValue)
								end,
							})
							bI(bO, "ForceHourValue", {
								Text = "Hour",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									bq.setForceHourEnabled(a0.SOForceHour, v)
								end,
							})
							bH(bO, "SOAmbientOverride", {
								Text = "World Ambient",
								Default = _F,
								Callback = function(v)
									bq.setAmbientOverrideEnabled(v, a0.SOAmbientColor)
								end,
							})
							bL(bO, "SOAmbientColor", {
								Text = "Ambient Color",
								Default = _cr(185, 195, 220),
								Callback = function(c)
									bq.setAmbientOverrideEnabled(a0.SOAmbientOverride, c)
								end,
							})
							bH(bO, "SOFreecam", {
								Text = "Freecam (RMB to Look)",
								Default = _F,
								Callback = function(v)
									bq.setFreecamEnabled(v)
								end,
							})
							bI(bO, "SOFreecamSpeed", {
								Text = "Freecam Speed",
								Default = 80,
								Min = 15,
								Max = 350,
								Decimals = 0,
								Callback = function(v)
									a0.SOFreecamSpeed = _tn(v) or 80
								end,
							})
							bJ(bO, "SOSpectateTarget", {
								Text = "Spectate Target",
								Values = bq.getLivePlayerNames(_T),
								Default = "-- None --",
								Callback = function(v)
									a0.SOSpectateTarget = _ts(v or "-- None --")
									if bw("SOSpectate", _F) then
										bq.setSpectateEnabled(_T, a0.SOSpectateTarget)
									end
								end,
							})
							bH(bO, "SOSpectate", {
								Text = "Spectate / Stop",
								Default = _F,
								Callback = function(v)
									bq.setSpectateEnabled(v, a0.SOSpectateTarget)
								end,
							})
							bO:AddButton({
								Text = "Refresh Spectate List",
								Callback = function()
									local bP = bq.getLivePlayerNames(_T)
									if
										aX
										and aX.Options
										and aX.Options.SOSpectateTarget
										and aX.Options.SOSpectateTarget.SetValues
									then
										aX.Options.SOSpectateTarget:SetValues(bP)
									end
									bt("Spectate", _sf("Loaded %d entries", #bP), 2.5, "Info")
								end,
							})
							local bP = bN:AddGroupbox("Performance, Screen & Identity", "monitor-off")
							bH(bP, "SOHideMap", {
								Text = "Hide Map",
								Default = _F,
								Callback = function(v)
									bq.setHideMapEnabled(v)
								end,
							})
							bH(bP, "SOHideOthers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									bq.setHideOthersEnabled(v)
								end,
							})
							bH(bP, "SOHideScreen", {
								Text = "Hide Screen Banner",
								Description = "Covers your screen with the AFK banner",
								Default = _F,
								Callback = function(v)
									bq.setHideScreenEnabled(v)
								end,
							})
							bH(bP, "SOFpsCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(v)
									bq.setFpsCapEnabled(v, a0.SOFpsCapValue)
								end,
							})
							bI(bP, "SOFpsCapValue", {
								Text = "FPS Cap",
								Default = 60,
								Min = 15,
								Max = 240,
								Decimals = 0,
								Callback = function(v)
									bq.setFpsCapEnabled(a0.SOFpsCapEnabled, v)
								end,
							})
							bK(bP, "SOIdentityAlias", {
								Text = "New Username",
								Placeholder = "Display alias on your screen",
								Default = "",
								Callback = function(v)
									a0.SOIdentityAlias = _ts(v or "")
								end,
							})
							bH(bP, "SOIdentitySpoof", {
								Text = "Spoof Name Locally",
								Default = _F,
								Callback = function(v)
									bq.setIdentitySpoofEnabled(v)
								end,
							})
							bP:AddButton({
								Text = "Apply Spoof Name",
								Callback = function()
									bq.applyIdentitySpoof(a0.SOIdentityAlias)
								end,
							})
							bP:AddButton({
								Text = "Restore Original Names",
								Callback = function()
									by("SOIdentitySpoof", _F)
									bq.restoreIdentityNames()
									bt("Identity", "Names restored", 2.5, "Info")
								end,
							})
							bP:AddButton({
								Text = "Copy Theme JSON",
								Callback = function()
									bq.copyThemeJson()
								end,
							})
							local bQ = bN:AddGroupbox("Watchdogs, Anti-Fling & Logs", "shield-alert")
							bH(bQ, "SONearbyAutoLeave", {
								Text = "Leave When Player Nearby",
								Default = _F,
								Callback = function(v)
									a0.SONearbyAutoLeave = v
								end,
							})
							bH(bQ, "SOStaffWarn", {
								Text = "Warn On Staff Present",
								Default = _F,
								Callback = function(v)
									a0.SOStaffWarn = v
								end,
							})
							bH(bQ, "SOStaffHop", {
								Text = "Server Hop On Staff",
								Default = _F,
								Callback = function(v)
									a0.SOStaffHop = v
								end,
							})
							bH(bQ, "SOStaffLeave", {
								Text = "Leave Game On Staff",
								Default = _F,
								Callback = function(v)
									a0.SOStaffLeave = v
								end,
							})
							bH(bQ, "SOAntiFling", {
								Text = "Anti Fling",
								Default = _F,
								Callback = function(v)
									a0.SOAntiFling = v
								end,
							})
							bH(bQ, "SOAntiKick", {
								Text = "Anti Client Kick",
								Default = _F,
								Callback = function(v)
									bq.installAntiKickHook(v)
								end,
							})
							bH(bQ, "SOJoinLeaveLog", {
								Text = "Join / Leave Logger",
								Default = _F,
								Callback = function(v)
									bq.setJoinLeaveLoggerEnabled(v)
								end,
							})
							bH(bQ, "SOEventNotifier", {
								Text = "Event Notifier",
								Default = _F,
								Callback = function(v)
									a0.SOEventNotifier = v
								end,
							})
							bQ:AddButton({
								Text = "Scan Server For Staff",
								Callback = function()
									local bR = bq.scanStaffNow()
									if #bR == 0 then
										bt("Staff Scan", "No staff detected in this server", 3, "Success")
									end
								end,
							})
							bQ:AddButton({
								Text = "Clear Join/Leave Logs",
								Callback = function()
									table.clear(M5.JoinLeaveLogs)
									bt("Logs", "Cleared join/leave history", 2, "Info")
								end,
							})
							local bR = bN:AddGroupbox("Server Browser, Shutdown & Rejoin", "server")
							M5.Labels.ServerInfo = bR:AddLabel(bq.getServerSummaryText())
							M5.Labels.ShutdownInfo = bR:AddLabel(bq.getShutdownSummaryText())
							M5.Labels.PerfInfo = bR:AddLabel(bq.getPerfSummaryText())
							bJ(bR, "ServerBrowserOrder", {
								Text = "Browser Order",
								Values = { "Smallest", "Fullest" },
								Default = "Smallest",
								Callback = function(v)
									a0.ServerBrowserOrder = _ts(v or "Smallest")
								end,
							})
							bI(bR, "ServerMinPlayers", {
								Text = "Min Players",
								Default = 0,
								Min = 0,
								Max = 50,
								Decimals = 0,
								Callback = function(v)
									a0.ServerMinPlayers = _tn(v) or 0
								end,
							})
							bI(bR, "ServerMaxPlayers", {
								Text = "Max Players",
								Default = 100,
								Min = 1,
								Max = 100,
								Decimals = 0,
								Callback = function(v)
									a0.ServerMaxPlayers = _tn(v) or 100
								end,
							})
							bJ(bR, "ServerBrowserList", {
								Text = "Public Servers",
								Values = { "Click Refresh Server List" },
								Default = "Click Refresh Server List",
								Callback = function(v)
									M5.PublicBrowser.SelectedLabel = v
								end,
							})
							bR:AddButton({
								Text = "Refresh Server List",
								Callback = function()
									_tks(function()
										local bS = bq.fetchPublicServers(a0.ServerBrowserOrder)
										if
											aX
											and aX.Options
											and aX.Options.ServerBrowserList
											and aX.Options.ServerBrowserList.SetValues
										then
											aX.Options.ServerBrowserList:SetValues(bS)
										end
										bt("Server Browser", _sf("Listed %d servers", #bS), 3, "Info")
									end)
								end,
							})
							bR:AddButton({
								Text = "Join Selected Server",
								Callback = function()
									bq.joinSelectedBrowserServer()
								end,
							})
							bR:AddButton({
								Text = "Rejoin Same Spot",
								Callback = function()
									bq.rejoinSameSpot()
								end,
							})
							bR:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									bq.copyJobId()
								end,
							})
							bR:AddButton({
								Text = "Copy Server Join Link",
								Callback = function()
									bq.copyJoinLink()
								end,
							})
							bH(bR, "SOAutoRejoinDisconnect", {
								Text = "Auto Rejoin On Disconnect",
								Default = _F,
								Callback = function(v)
									bq.setAutoRejoinDisconnect(v)
								end,
							})
							bH(bR, "SOShutdownHop", {
								Text = "Hop Before Server Shutdown",
								Default = _F,
								Callback = function(v)
									a0.SOShutdownHop = v
								end,
							})
							bI(bR, "SOShutdownMinutes", {
								Text = "Shutdown Lead (min)",
								Default = 5,
								Min = 1,
								Max = 25,
								Decimals = 0,
								Callback = function(v)
									a0.SOShutdownMinutes = _tn(v) or 5
								end,
							})
							local bS = bN:AddGroupbox("Discord Webhooks", "bell-plus")
							bH(bS, "SOWebhookEnabled", {
								Text = "Enable Webhooks",
								Default = _F,
								Callback = function(v)
									a0.SOWebhookEnabled = v
								end,
							})
							bK(bS, "SOWebhookUrl", {
								Text = "Webhook URL",
								Placeholder = "https://discord.com/api/webhooks/...",
								Default = "",
								Callback = function(v)
									a0.SOWebhookUrl = _ts(v or "")
								end,
							})
							bH(bS, "SOWebhookBosses", {
								Text = "Post Boss Spawns",
								Default = _T,
								Callback = function(v)
									a0.SOWebhookBosses = v
								end,
							})
							bH(bS, "SOWebhookEvents", {
								Text = "Post World Events",
								Default = _T,
								Callback = function(v)
									a0.SOWebhookEvents = v
								end,
							})
							bH(bS, "SOWebhookStaff", {
								Text = "Post Staff Alerts",
								Default = _T,
								Callback = function(v)
									a0.SOWebhookStaff = v
								end,
							})
							bS:AddButton({
								Text = "Send Test Webhook",
								Callback = function()
									bq.sendTestWebhook()
								end,
							})
							bS:AddButton({
								Text = "Send Session Report",
								Callback = function()
									bq.sendSessionReport()
								end,
							})
						end
						if a9 then
							bz(
								"M05_PlayerRemoving",
								a9.PlayerRemoving:Connect(function(bO)
									bq.destroyPlayerEntry(bO)
									M5.NearbyAlertedAt[bO] = nil
									M5.StaffAlertedAt[bO.UserId] = nil
								end)
							)
						end
						if bd and Enum and Enum.UserInputType then
							bz(
								"M05_FreecamWheel",
								bd.InputChanged:Connect(function(bO)
									if S.Unloaded or not M5.Freecam.Active then
										return
									end
									if bO and bO.UserInputType == Enum.UserInputType.MouseWheel then
										local bP = _tn(bw("SOFreecamSpeed", 80)) or 80
										local bQ = (bO.Position and bO.Position.Z) or 0
										local bR = _mc(_mf(bP + bQ * 12), 15, 350)
										by("SOFreecamSpeed", bR)
									end
								end)
							)
						end
						bq.resolvePlaceNameAsync()
						task.defer(function()
							if not S.Unloaded then
								bu("RestoreRejoinSpot", bq.restoreSavedRejoinSpot)
							end
						end)
						_tin(S.RenderHooks, {
							name = "StandOut_M05_Render",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								bu("RenderESP", bq._renderPlayerEsp)
								bu("RenderCamera", bq._stepCameraRender, dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "StandOut_M05_Step",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								local bO = _mc(_tn(dt) or 0.016, 0.001, 0.5)
								M5.Perf.FpsAccum += bO
								M5.Perf.FpsFrames += 1
								if M5.Perf.FpsAccum >= 0.5 then
									M5.Perf.FpsValue = M5.Perf.FpsFrames / M5.Perf.FpsAccum
									M5.Perf.FpsAccum = 0
									M5.Perf.FpsFrames = 0
								end
								bu("LightingGuards", bq._stepLightingGuards)
								bu("AntiVoidFling", bq._stepAntiVoidAndAntiFling)
								M5.StepAcc.Mid05 += bO
								if M5.StepAcc.Mid05 >= 0.5 then
									M5.StepAcc.Mid05 = 0
									bu("WorldESP", bq._stepExtendedWorldEsp)
									bu("HideOthers", bq._stepHideOthers)
								end
								M5.StepAcc.Slow10 += bO
								if M5.StepAcc.Slow10 >= 1.0 then
									M5.StepAcc.Slow10 = 0
									bu("HideBanner", bq._updateHideScreenBanner)
								end
								M5.StepAcc.Slow25 += bO
								if M5.StepAcc.Slow25 >= 2.5 then
									M5.StepAcc.Slow25 = 0
									bu("Watchdogs", bq._stepWatchdogs)
									bu("ServerWatchdog", bq._stepServerAndShutdownWatchdog)
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							bA("M05_PlayerRemoving")
							bA("M05_FreecamWheel")
							bA("JoinLog05")
							bA("LeaveLog05")
							bA("AutoRejoin05")
							bA("IdentityDescAdded")
							bA(nil)
							bq.clearAllEsp()
							bq.setFreecamEnabled(_F)
							bq.setSpectateEnabled(_F)
							bq.setHideMapEnabled(_F)
							bq.setHideOthersEnabled(_F)
							bq.setHideScreenEnabled(_F)
							bq.setFpsCapEnabled(_F)
							bq.setNoFogEnabled(_F)
							bq.setNoAtmosphereEnabled(_F)
							bq.setForceHourEnabled(_F)
							bq.setAmbientOverrideEnabled(_F)
							bq.restoreIdentityNames()
							if M5.HideScreen.Gui then
								_pc(function()
									M5.HideScreen.Gui:Destroy()
								end)
								M5.HideScreen.Gui = nil
							end
							a3.HideBannerGui = nil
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
