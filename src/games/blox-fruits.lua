return function()
	return function(CTX)
		local j = (_tf(getgenv) == "function" and getgenv()) or _G
		if type(j._ZH_BF_Cleanup) == "function" then
			_pc(j._ZH_BF_Cleanup)
		end
		local l = game:GetService("Players")
		local o = game:GetService("Workspace")
		local u = game:GetService("ReplicatedStorage")
		local A = game:GetService("RunService")
		local B = game:GetService("TweenService")
		local C = game:GetService("UserInputService")
		local D = game:GetService("HttpService")
		local E = game:GetService("TeleportService")
		local F = game:GetService("Lighting")
		local G = game:GetService("VirtualUser")
		local H = _pc(function()
			return game:GetService("VirtualInputManager")
		end) and game:GetService("VirtualInputManager") or nil
		local I = l.LocalPlayer
		local J = D:GenerateGUID(_F)
		local K = {
			hookmetamethod = _tf(hookmetamethod) == "function" and hookmetamethod or nil,
			hookfunction = _tf(hookfunction) == "function" and hookfunction or nil,
			newcclosure = _tf(newcclosure) == "function" and newcclosure or function(fn)
				return fn
			end,
			checkcaller = _tf(checkcaller) == "function" and checkcaller or function()
				return _F
			end,
			getnamecallmethod = _tf(getnamecallmethod) == "function" and getnamecallmethod or function()
				return ""
			end,
			getgc = _tf(getgc) == "function" and getgc or nil,
			getconnections = _tf(getconnections) == "function" and getconnections or nil,
			fireclickdetector = _tf(fireclickdetector) == "function" and fireclickdetector or nil,
			fireproximityprompt = _tf(fireproximityprompt) == "function" and fireproximityprompt or nil,
			firetouchinterest = _tf(firetouchinterest) == "function" and firetouchinterest or nil,
			sethiddenproperty = _tf(sethiddenproperty) == "function" and sethiddenproperty or nil,
			setclipboard = (_tf(setclipboard) == "function" and setclipboard)
				or (_tf(toclipboard) == "function" and toclipboard)
				or nil,
			request = (_tf(http_request) == "function" and http_request)
				or (_tf(request) == "function" and request)
				or (_tf(syn) == "table" and syn.request)
				or nil,
			readfile = _tf(readfile) == "function" and readfile or nil,
			writefile = _tf(writefile) == "function" and writefile or nil,
			isfile = _tf(isfile) == "function" and isfile or nil,
			delfile = _tf(delfile) == "function" and delfile or nil,
		}
		local S = {
			Alive = _T,
			RunId = J,
			Sea = 1,
			TweenSpeed = 300,
			DistanceToMob = 25,
			BringMobRadius = 250,
			AttackSpeed = 0.06,
			AttackRange = 60,
			SelectWeapon = "Melee",
			SelectWeaponName = nil,
			FastAttack = _T,
			BringMob = _T,
			AutoHaki = _T,
			AutoKen = _F,
			AutoV3 = _F,
			AutoV4 = _F,
			BypassTeleport = _T,
			UseTween = _T,
			SafeMode = _F,
			SafeModeHealth = 35,
			BodyClip = _F,
			AutoFarm = _F,
			AutoFarmNear = _F,
			AutoFarmMob = _F,
			SelectMob = nil,
			AutoFarmIsland = _F,
			SelectIslandMob = nil,
			AutoFarmBoss = _F,
			SelectBoss = nil,
			AutoFarmAllBoss = _F,
			AutoFarmMaterial = _F,
			SelectMaterial = "Angel Wings",
			AutoFarmMastery = _F,
			MasteryMethod = "Blox Fruit",
			MasteryHealthPct = 25,
			MasterySkills = { Z = _T, X = _T, C = _T, V = _F, F = _F },
			AutoChest = _F,
			AutoChestHop = _F,
			AutoBerry = _F,
			AutoBerryHop = _F,
			AutoMagnetToken = _F,
			AutoFarmBone = _F,
			AutoRandomBone = _F,
			AutoSoulReaper = _F,
			AutoCakePrince = _F,
			AutoSummonCakePrince = _F,
			AutoDoughKing = _F,
			AutoRipIndra = _F,
			AutoLightHakiButtons = _F,
			AutoEliteHunter = _F,
			AutoFactory = _F,
			AutoPirateRaid = _F,
			AutoTyrant = _F,
			AutoCandy = _F,
			AutoBartilo = _F,
			AutoCitizen = _F,
			AutoUnlockDonSwan = _F,
			AutoSwanGlasses = _F,
			AutoSwanCoat = _F,
			AutoSaber = _F,
			AutoPole = _F,
			AutoWardenSword = _F,
			AutoSawSword = _F,
			AutoRengoku = _F,
			AutoCavender = _F,
			AutoTwinHooks = _F,
			AutoBuddySword = _F,
			AutoDarkDagger = _F,
			AutoDarkbeard = _F,
			AutoDarkBladeV3 = _F,
			AutoYama = _F,
			AutoTushita = _F,
			AutoCDK = _F,
			AutoSkullGuitar = _F,
			AutoSkullGuitarMats = _F,
			AutoTTK = _F,
			AutoBuyLegendarySword = _F,
			AutoRainbowHaki = _F,
			AcceptRainbowFaster = _F,
			AutoObservationV2 = _F,
			AutoTrainingDummy = _F,
			AutoSuperhuman = _F,
			AutoDeathStep = _F,
			AutoSharkmanKarate = _F,
			AutoElectricClaw = _F,
			AutoDragonTalon = _F,
			AutoGodhuman = _F,
			AutoSanguineArt = _F,
			SelectedBoat = "Guardian",
			AutoBuyBoat = _F,
			AutoSail = _F,
			SailDangerLevel = 5,
			AutoDriveHydra = _F,
			AutoSeaBeast = _F,
			AutoTerrorShark = _F,
			AutoPiranha = _F,
			AutoFishBoat = _F,
			AutoPirateBrigade = _F,
			AutoPirateGrandBrigade = _F,
			AutoHauntedCrew = _F,
			AutoFishCrew = _F,
			AutoFrozenDimension = _F,
			AutoLeviathan = _F,
			AutoKitsuneIsland = _F,
			AutoCollectEmber = _F,
			AutoTradeEmber = _F,
			AutoFindMirage = _F,
			AutoTeleportMirage = _F,
			AutoMirageChest = _F,
			AutoLookMoon = _F,
			AutoPullLever = _F,
			AutoRaceV2 = _F,
			AutoRaceV3 = _F,
			AutoCompleteTrials = _F,
			AutoKillTrialPlayers = _F,
			AutoTrainRaceV4 = _F,
			AutoCraftVolcanic = _F,
			AutoFindPrehistoric = _F,
			AutoStartPrehistoric = _F,
			PrehisSkills = _T,
			AutoCollectDragonEggs = _F,
			AutoCollectDinoBones = _F,
			AutoResetVolcano = _F,
			AutoDojoTrainer = _F,
			AutoDragonHunter = _F,
			AutoTrainDracoV4 = _F,
			AutoUpgradeTalonUzoth = _F,
			SelectChip = "Flame",
			AutoBuyChipBeli = _F,
			AutoBuyChipFruit = _F,
			AutoStartRaid = _F,
			AutoRaidKillAura = _F,
			AutoAwakener = _F,
			AutoStartLawRaid = _F,
			AutoBuyOrderChip = _F,
			AutoFarmDungeon = _F,
			AutoRandomFruit = _F,
			AutoStoreFruit = _F,
			AutoCollectFruit = _F,
			AutoBuyFruitSniper = _F,
			SelectFruit = "Kitsune-Kitsune",
			SelectAuraSkin = "Winter Sky",
			SelectedRod = "Fishing Rod",
			SelectedBait = "Basic Bait",
			AutoFish = _F,
			AutoFishingQuest = _F,
			AutoBuyBait = _F,
			AutoSellFish = _F,
			AimbotClosest = _F,
			AimbotPlayer = _F,
			AimbotSkills = _F,
			AimbotCamera = _F,
			AimbotGuns = _F,
			AimMethod = "Camera",
			SelectTargetPlayer = "",
			SpectatingPlayer = _F,
			AutoPlayerQuest = _F,
			AutoKillPlayerQuest = _F,
			AutoAcceptAlly = _F,
			AutoEnablePvP = _F,
			WalkSpeed = 35,
			WalkSpeedEnabled = _F,
			NoClip = _F,
			NoClipShip = _F,
			WalkWater = _F,
			InfEnergy = _F,
			InfGeppo = _F,
			InfSoru = _F,
			AntiKick = _F,
			AntiAFK = _F,
			AntiAdmin = _F,
			HopAfterTime = _F,
			HopTimerMinutes = 30,
			HopTimerStartedAt = os.clock(),
			JobIdInput = "",
			AutoStats = _F,
			StatTargets = { Melee = _F, Defense = _F, Sword = _F, Gun = _F, ["Demon Fruit"] = _F },
			StatPointsPerTick = 3,
			ESP_Player = _F,
			ESP_ShowHP = _T,
			ESP_NearestOnly = _F,
			ESP_TargetOnly = _F,
			ESP_Fruit = _F,
			ESP_Chest = _F,
			ESP_Berry = _F,
			ESP_Island = _F,
			ESP_EventIsland = _F,
			ESP_Mirage = _F,
			ESP_MirageGear = _F,
			ESP_Flower = _F,
			ESP_LegendarySword = _F,
			ESP_HakiColor = _F,
			ESP_AdvancedDealer = _F,
			FullBright = _F,
			DisableHitVFX = _F,
			LowCPUMode = _F,
			RTXMode = _F,
			RemoveLava = _F,
			RemoveSkyFog = _F,
			SelectIsland = nil,
			SelectPortal = nil,
			SelectNPC = nil,
			Connections = {},
			Threads = {},
			Warned = {},
			Saved = {
				WalkSpeed = 16,
				Ambient = F.Ambient,
				OutdoorAmbient = F.OutdoorAmbient,
				Brightness = F.Brightness,
				ClockTime = F.ClockTime,
				FogEnd = F.FogEnd,
				HooksInstalled = _F,
			},
			ESPFolder = nil,
			ActiveTween = nil,
			HopToMode = "Low Players",
		}
		local function L()
			_G.SelectWeapon = S.SelectWeapon
			_G.SelectChip = S.SelectChip
			_G.SelectedBoat = S.SelectedBoat
			_G.SelectedRod = S.SelectedRod
			_G.SelectedBait = S.SelectedBait
			_G.AutoSellFish = S.AutoSellFish
			_G.AutoBuyBait = S.AutoBuyBait
			_G.Auto_Random_Bone = S.AutoRandomBone
			_G.Auto_Awakener = S.AutoAwakener
			_G.Trade_Ember = S.AutoTradeEmber
			_G.Prehis_DE = S.AutoCollectDragonEggs
			_G.Prehis_Skills = S.PrehisSkills
			_G.Random_Auto = S.AutoRandomFruit
			_G.AutoBuyFruitSniper = S.AutoBuyFruitSniper
			_G.SelectFruit = S.SelectFruit
			_G.AutoFarmDungeon = S.AutoFarmDungeon
			_G.AutoFishing = S.AutoFish
			_G.AntiKick = S.AntiKick
			_G.RaceClickAutov3 = S.AutoV3
			_G.obsFarm = S.AutoKen
			_G.CDK_TS = S.AutoCDK
			_G.AutoHytHallow = S.AutoSoulReaper
			if _tf(getgenv) == "function" then
				local g = getgenv()
				g.AutoBuyFruitSniper = S.AutoBuyFruitSniper
				g.SelectFruit = S.SelectFruit
				g.Observation = S.AutoKen
			end
		end
		L()
		local function N(O, fn, ...)
			if type(fn) ~= "function" then
				return _F
			end
			local ok, P = _pc(fn, ...)
			if not ok and not S.Warned[O] then
				S.Warned[O] = _T
				warn("[KatalystHub][Blox_Fruits][" .. _ts(O) .. "] " .. _ts(P))
			end
			return ok, P
		end
		local function O(P, fn)
			if not P then
				return nil
			end
			local ok, c = _pc(function()
				return P:Connect(fn)
			end)
			if ok and c then
				_tin(S.Connections, c)
				return c
			end
			return nil
		end
		local function P(Q, R, T, U)
			local t = _tks(function()
				while S.Alive and j._ZH_BF_RunId == J do
					if T() then
						N(Q, U)
					end
					_tkw(R)
				end
			end)
			_tin(S.Threads, t)
			return t
		end
		do
			local Q = game.PlaceId
			if Q == 4442272183 or Q == 79091703265657 then
				S.Sea = 2
			elseif Q == 7449423635 or Q == 100117331123089 then
				S.Sea = 3
			else
				S.Sea = 1
			end
		end
		local Q = {}
		local function R()
			local T = u:FindFirstChild("Remotes")
			return T and T:FindFirstChild("CommF_") or nil
		end
		local function T()
			local U = u:FindFirstChild("Remotes")
			return U and U:FindFirstChild("CommE") or nil
		end
		local function U(V)
			local W = u:FindFirstChild("Modules")
			local X = W and W:FindFirstChild("Net")
			if not X then
				return nil
			end
			local r = X:FindFirstChild(V)
			if r then
				if V == "RF/Craft" then
					Q.RFCraft = r
				end
				if V == "RF/JobsRemoteFunction" then
					Q.RFJobsRemoteFunction = r
				end
			end
			return r
		end
		local function V(W, ...)
			if not W or _tf(W.InvokeServer) ~= "function" then
				return nil
			end
			local X = table.pack(...)
			local ok, Y = _pc(function()
				return W:InvokeServer(table.unpack(X, 1, X.n))
			end)
			if ok then
				return Y
			end
			return nil
		end
		local function W(X, ...)
			if not X or _tf(X.FireServer) ~= "function" then
				return _F
			end
			local Y = table.pack(...)
			local ok = _pc(function()
				X:FireServer(table.unpack(Y, 1, Y.n))
			end)
			return ok
		end
		local function X(...)
			return V(R(), ...)
		end
		local function Y(...)
			return W(T(), ...)
		end
		local function Z(v)
			return type(v) == "string" and v or ""
		end
		local function aa(v, ab)
			return type(v) == "number" and v or (_tn(v) or ab or 0)
		end
		local function ab(v)
			return type(v) == "table" and v or {}
		end
		local function ad(cd)
			if K.fireclickdetector and cd then
				_pc(K.fireclickdetector, cd)
			end
		end
		local function ae(pp, af)
			if K.fireproximityprompt and pp then
				_pc(K.fireproximityprompt, pp, af or 0)
			end
		end
		local function af(p1, p2, ag)
			if K.firetouchinterest and p1 and p2 then
				_pc(K.firetouchinterest, p1, p2, ag)
			end
		end
		local BF = {}
		function BF.getChar()
			return I and I.Character or nil
		end
		function BF.getRoot(ag)
			ag = ag or BF.getChar()
			return ag and ag:FindFirstChild("HumanoidRootPart") or nil
		end
		function BF.getHum(ag)
			ag = ag or BF.getChar()
			return ag and ag:FindFirstChildOfClass("Humanoid") or nil
		end
		function BF.IsAlive(ag)
			if not ag then
				return _F
			end
			local ah = ag:FindFirstChildOfClass("Humanoid")
			local ai = ag:FindFirstChild("HumanoidRootPart")
			return ah ~= nil and ai ~= nil and ah.Health > 0
		end
		function BF.GetLevel()
			local ag = I and I:FindFirstChild("Data")
			local lv = ag and ag:FindFirstChild("Level")
			return (lv and _tn(lv.Value)) or 1
		end
		function BF.GetBeli()
			local ag = I and I:FindFirstChild("Data")
			local b = ag and ag:FindFirstChild("Beli")
			return (b and _tn(b.Value)) or 0
		end
		function BF.GetFragments()
			local ag = I and I:FindFirstChild("Data")
			local f = ag and ag:FindFirstChild("Fragments")
			return (f and _tn(f.Value)) or 0
		end
		function BF.GetRace()
			local ag = I and I:FindFirstChild("Data")
			local r = ag and ag:FindFirstChild("Race")
			return r and _ts(r.Value) or "Human"
		end
		function BF.GetBP(ag)
			local bp = I and I:FindFirstChild("Backpack")
			if bp and bp:FindFirstChild(ag) then
				return bp:FindFirstChild(ag)
			end
			local ch = BF.getChar()
			if ch and ch:FindFirstChild(ag) then
				return ch:FindFirstChild(ag)
			end
			return nil
		end
		function BF.GetWP(ag)
			local ch = BF.getChar()
			if ch then
				for _, v in _ip(ch:GetChildren()) do
					if v:IsA("Tool") and (v.Name == ag or v.ToolTip == ag) then
						return v
					end
				end
			end
			local bp = I and I:FindFirstChild("Backpack")
			if bp then
				for _, v in _ip(bp:GetChildren()) do
					if v:IsA("Tool") and (v.Name == ag or v.ToolTip == ag) then
						return v
					end
				end
			end
			return nil
		end
		function BF.GetInventoryItem(ag)
			local ah = ab(X("getInventory"))
			for _, ai in _ip(ah) do
				if type(ai) == "table" and ai.Name == ag then
					return ai
				end
			end
			return nil
		end
		function BF.GetMaterialCount(ag)
			local ah = BF.GetInventoryItem(ag)
			return ah and aa(ah.Count, 0) or 0
		end
		function BF.CheckLegendaryItems()
			return BF.GetBP("God's Chalice") ~= nil
				or BF.GetBP("Fist of Darkness") ~= nil
				or BF.GetBP("Sweet Chalice") ~= nil
				or BF.GetBP("Hallow Essence") ~= nil
		end
		function BF.EquipWeapon(ag)
			local ch = BF.getChar()
			local ah = BF.getHum(ch)
			if not ch or not ah or ah.Health <= 0 then
				return nil
			end
			local ai = ag or S.SelectWeaponName or S.SelectWeapon
			local bp = I and I:FindFirstChild("Backpack")
			for _, v in _ip(ch:GetChildren()) do
				if v:IsA("Tool") and (v.Name == ai or v.ToolTip == ai) then
					return v
				end
			end
			if bp then
				for _, v in _ip(bp:GetChildren()) do
					if v:IsA("Tool") and (v.Name == ai or v.ToolTip == ai) then
						_pc(function()
							ah:EquipTool(v)
						end)
						return v
					end
				end
			end
			return nil
		end
		function BF.EnableHaki()
			if not S.AutoHaki then
				return
			end
			local ch = BF.getChar()
			if ch and not ch:FindFirstChild("HasBuso") then
				X("Buso")
			end
		end
		function BF.GetDistance(ag, ah)
			local a = _tf(ag) == "CFrame" and ag.Position or ag
			local b
			if ah ~= nil then
				b = _tf(ah) == "CFrame" and ah.Position or ah
			else
				local ai = BF.getRoot()
				if not ai then
					return math.huge
				end
				b = ai.Position
			end
			if _tf(a) ~= "Vector3" or _tf(b) ~= "Vector3" then
				return math.huge
			end
			return (a - b).Magnitude
		end
		function BF.ConvertCFrame(ag)
			if _tf(ag) == "CFrame" then
				return ag
			end
			if _tf(ag) == "Vector3" then
				return _cf(ag)
			end
			if _tf(ag) == "Instance" then
				if ag:IsA("BasePart") then
					return ag.CFrame
				end
				if ag:IsA("Model") then
					local ah = ag:FindFirstChild("HumanoidRootPart")
						or ag.PrimaryPart
						or ag:FindFirstChildWhichIsA("BasePart")
					if ah then
						return ah.CFrame
					end
				end
			end
			return _cf(0, 0, 0)
		end
		function BF.InArea(cf)
			local ag = BF.ConvertCFrame(cf).Position
			local wo = o:FindFirstChild("_WorldOrigin")
			local ah = wo and wo:FindFirstChild("Locations")
			if not ah then
				return { Name = "" }
			end
			local ai, aj = { Name = "" }, math.huge
			for _, ak in _ip(ah:GetChildren()) do
				if ak:IsA("BasePart") then
					local d = (ak.Position - ag).Magnitude
					local r = _mx(ak.Size.X, ak.Size.Z) * 0.5 + 250
					if d <= r and d < aj then
						aj = d
						ai = ak
					end
				end
			end
			return ai
		end
		local ag = {
			[1] = {
				{ Name = "Underwater City Entrance", Pos = _vn(3864.6884765625, 5.373055458068848, -1926.214111328125) },
				{ Name = "Whirlpool Exit", Pos = _vn(61163.8515625, 11.6796875, 1819.7841796875) },
				{ Name = "Skylands Upper", Pos = _vn(-7894.61767578125, 5547.1416015625, -380.29119873046875) },
				{ Name = "Skylands Lower", Pos = _vn(-4607.82275390625, 872.54248046875, -1667.556884765625) },
			},
			[2] = {
				{ Name = "Cursed Ship", Pos = _vn(923.21252441406, 126.9760055542, 32852.83203125) },
				{ Name = "Swan Room", Pos = _vn(-6508.55810546875, 89.03499603271484, -132.83953857421875) },
				{ Name = "Mansion Cafe Exit", Pos = _vn(-286.9890441894531, 306.130615234375, 597.7501831054688) },
				{ Name = "Mansion Inside", Pos = _vn(2284.912109375, 15.152034759521484, 905.48291015625) },
			},
			[3] = {
				{ Name = "Castle On The Sea", Pos = _vn(-5071.541015625, 314.5412902832, -3151.1098632812) },
				{ Name = "Hydra Island", Pos = _vn(5661.5322265625, 1013.0907592773438, -334.96499633789062) },
				{ Name = "Floating Turtle Mansion", Pos = _vn(-12471.169921875, 374.94024658203, -7551.677734375) },
				{ Name = "Temple of Time", Pos = _vn(28286.35546875, 14896.5341796875, 102.62469482421875) },
			},
		}
		function BF.BestEntranceFor(ah)
			local ai = ag[S.Sea] or {}
			local aj = BF.getRoot()
			if not aj then
				return nil
			end
			local ak = (aj.Position - ah).Magnitude
			local al, am = nil, ak
			for _, an in _ip(ai) do
				local p = an.Pos
				local d = (p - ah).Magnitude + 50
				if d < am and ak > 3000 then
					am = d
					al = p
				end
			end
			return al
		end
		function BF.CanBypassTeleport(cf)
			if not S.BypassTeleport then
				return _F
			end
			local ah = BF.InArea(cf).Name
			if ah == "" then
				return _F
			end
			if ah:find("Submerged") or ah == "Sealed Cavern" or ah:lower():find("under") then
				return _F
			end
			if BF.CheckLegendaryItems() then
				return _F
			end
			local ai = I and I:FindFirstChild("Data")
			local aj = ai and ai:FindFirstChild("LastSpawnPoint")
			if aj and _ts(aj.Value) == "SubmergedIsland" then
				return _F
			end
			if BF.GetDistance(cf) <= 3500 then
				return _F
			end
			return _T
		end
		function BF.StopTween()
			if S.ActiveTween then
				_pc(function()
					S.ActiveTween:Cancel()
				end)
				S.ActiveTween = nil
			end
			local ah = BF.getRoot()
			if ah then
				local bv = ah:FindFirstChild("_KH_BodyVel")
				if bv then
					bv:Destroy()
				end
			end
		end
		function BF.InstantTP(ah)
			local cf = BF.ConvertCFrame(ah)
			local ai = BF.getRoot()
			if ai then
				ai.CFrame = cf
			end
		end
		function BF.TweenTo(ah, ai)
			local cf = BF.ConvertCFrame(ah)
			local aj = BF.getRoot()
			local ak = BF.getHum()
			if not aj or not ak or ak.Health <= 0 then
				return
			end
			if ak.Sit then
				ak.Sit = _F
			end
			local al = (aj.Position - cf.Position).Magnitude
			if al <= 3 then
				aj.CFrame = cf
				return
			end
			local am = BF.BestEntranceFor(cf.Position)
			if am and (am - cf.Position).Magnitude + 400 < al then
				X("requestEntrance", am)
				al = (aj.Position - cf.Position).Magnitude
				if al <= 50 then
					aj.CFrame = cf
					return
				end
			end
			if BF.CanBypassTeleport(cf) then
				local wo = o:FindFirstChild("_WorldOrigin")
				local an = wo and wo:FindFirstChild("PlayerSpawns")
				if an then
					local ao, ap = nil, 2500
					for _, sp in _ip(an:GetChildren()) do
						if sp:IsA("BasePart") or sp:IsA("Model") then
							local aq = BF.ConvertCFrame(sp).Position
							local sd = (aq - cf.Position).Magnitude
							if sd < ap then
								ap = sd
								ao = aq
							end
						end
					end
					if ao then
						S.LastBypassAt = os.clock()
						aj.CFrame = _cf(ao)
					end
				end
			end
			if not S.UseTween or al <= 180 then
				aj.CFrame = cf
				return
			end
			local an = ai or S.TweenSpeed or 300
			local ao = _mx(0.05, al / _mx(50, an))
			local bv = aj:FindFirstChild("_KH_BodyVel")
			if not bv then
				bv = _iw("BodyVelocity")
				bv.Name = "_KH_BodyVel"
				bv.MaxForce = _vn(1e5, 1e5, 1e5)
				bv.Velocity = _V3.zero
				bv.Parent = aj
			end
			if S.ActiveTween then
				_pc(function()
					S.ActiveTween:Cancel()
				end)
			end
			local tw = B:Create(aj, _tw(ao, Enum.EasingStyle.Linear), { CFrame = cf })
			S.ActiveTween = tw
			tw:Play()
			tw.Completed:Once(function()
				if S.ActiveTween == tw then
					S.ActiveTween = nil
				end
			end)
		end
		function BF.CheckQuestVisible()
			local pg = I and I:FindFirstChild("PlayerGui")
			if not pg then
				return _F, ""
			end
			local ah = pg:FindFirstChild("TrackedQuestFrame")
			if ah and ah:FindFirstChild("Frame") and ah.Frame.Visible then
				local ai = ah.Frame:FindFirstChild("header")
				local tl = ai and ai:FindFirstChild("textLabel")
				return _T, tl and _ts(tl.Text) or ""
			end
			local ai = pg:FindFirstChild("QuestGui") or pg:FindFirstChild("Quest")
			if ai and ai:FindFirstChild("Main") and ai.Main.Visible then
				local aj = ai.Main:FindFirstChild("Container")
				local qt = aj and aj:FindFirstChild("QuestTitle")
				local tl = qt and qt:FindFirstChild("Title")
				return _T, tl and _ts(tl.Text) or ""
			end
			local aj = pg:FindFirstChild("Main")
			local ak = aj and aj:FindFirstChild("Quest")
			if ak and ak.Visible then
				local al = ak:FindFirstChild("Container")
				local qt = al and al:FindFirstChild("QuestTitle")
				local tl = qt and qt:FindFirstChild("Title")
				return _T, tl and _ts(tl.Text) or ""
			end
			return _F, ""
		end
		function BF.GetConnectionEnemies(ah)
			local ai = o:FindFirstChild("Enemies")
			if not ai then
				return nil
			end
			local aj = type(ah) == "table" and ah or { ah }
			local ak = BF.getRoot()
			local al, am = nil, math.huge
			for _, an in _ip(ai:GetChildren()) do
				if BF.IsAlive(an) then
					for _, ao in _ip(aj) do
						if an.Name == ao or an.Name:find(ao, 1, _T) then
							local mr = an:FindFirstChild("HumanoidRootPart")
							local d = (ak and mr) and (ak.Position - mr.Position).Magnitude or 0
							if d < am then
								am = d
								al = an
							end
							break
						end
					end
				end
			end
			return al
		end
		function BF.GetEnemySpawnPos(ah)
			local wo = o:FindFirstChild("_WorldOrigin")
			local es = wo and wo:FindFirstChild("EnemySpawns")
			if not es then
				return nil
			end
			for _, sp in _ip(es:GetChildren()) do
				if sp.Name == ah or sp.Name:find(ah, 1, _T) then
					return BF.ConvertCFrame(sp)
				end
			end
			return nil
		end
		do
			local ah = 0
			local ai = 0
			function BF.CollectAttackTargets(aj)
				local ak = {}
				local al = BF.getRoot()
				if not al then
					return ak
				end
				local am = S.AttackRange or 60
				local an = o:FindFirstChild("Enemies")
				if an then
					for _, e in _ip(an:GetChildren()) do
						if BF.IsAlive(e) then
							local ao = e:FindFirstChild("HumanoidRootPart")
							if ao and (al.Position - ao.Position).Magnitude <= am then
								_tin(ak, { e, ao })
							end
						end
					end
				end
				if aj then
					local ao = o:FindFirstChild("Characters")
					if ao then
						for _, c in _ip(ao:GetChildren()) do
							if c ~= BF.getChar() and BF.IsAlive(c) then
								local ap = c:FindFirstChild("HumanoidRootPart")
								if ap and (al.Position - ap.Position).Magnitude <= am then
									_tin(ak, { c, ap })
								end
							end
						end
					end
				end
				return ak
			end
			function BF.DoFastAttack(aj)
				local ak = os.clock()
				if ak - ah < (S.AttackSpeed or 0.06) then
					return
				end
				ah = ak
				local ch = BF.getChar()
				if not ch then
					return
				end
				local al = ch:FindFirstChildOfClass("Tool")
				if al and al.ToolTip == "Blox Fruit" then
					local am = al:FindFirstChild("LeftClickRemote")
					if am then
						W(am, _vn(0.01, -500, 0.01), 1, _T)
						W(am, _F)
					end
				end
				local am = BF.CollectAttackTargets(aj)
				if #am < 1 then
					return
				end
				local an = U("RE/RegisterAttack")
				local ao = U("RE/RegisterHit")
				if an and ao then
					W(an, 0.4)
					W(ao, am[1][2], am)
				end
				if K.getgc and (not an or not ao) then
					_pc(function()
						for _, ap in _ip(K.getgc(_T)) do
							if
								type(ap) == "table"
								and _rg(ap, "activeController")
								and _rg(ap.activeController, "attack")
							then
								ap.activeController:attack()
								break
							end
						end
					end)
				end
			end
			function BF.BringMobs(aj, ak)
				if not S.BringMob then
					return
				end
				local al = os.clock()
				if al - ai < 0.08 then
					return
				end
				ai = al
				local am = o:FindFirstChild("Enemies")
				if not am then
					return
				end
				local an = type(aj) == "table" and aj or { aj }
				local ao = _tf(ak) == "CFrame" and ak.Position or ak
				if _tf(ao) ~= "Vector3" then
					return
				end
				for _, ap in _ip(am:GetChildren()) do
					if BF.IsAlive(ap) then
						local aq = _F
						for _, ar in _ip(an) do
							if ap.Name == ar or ap.Name:find(ar, 1, _T) then
								aq = _T
								break
							end
						end
						if aq then
							local mr = ap:FindFirstChild("HumanoidRootPart")
							local mh = ap:FindFirstChildOfClass("Humanoid")
							if mr and mh and (mr.Position - ao).Magnitude <= (S.BringMobRadius or 250) then
								mr.CFrame = _cf(ao)
								mr.CanCollide = _F
								mh.WalkSpeed = 0
								mh.JumpPower = 0
								if K.sethiddenproperty then
									_pc(K.sethiddenproperty, I, "SimulationRadius", math.huge)
								end
							end
						end
					end
				end
			end
			function BF.HoldOrbit(aj)
				local mr = aj and aj:FindFirstChild("HumanoidRootPart")
				local ak = BF.getRoot()
				if not mr or not ak then
					return
				end
				local al = BF.getHum()
				if
					S.SafeMode
					and al
					and al.MaxHealth > 0
					and (al.Health / al.MaxHealth) * 100 <= (S.SafeModeHealth or 35)
				then
					BF.TweenTo(mr.CFrame * _cf(0, 180, 0))
					return
				end
				local am = S.DistanceToMob or 25
				BF.TweenTo(mr.CFrame * _cf(0, am, 0))
				BF.EnableHaki()
				if S.FastAttack then
					BF.DoFastAttack(_F)
				end
			end
			function BF.Useskills(aj)
				if not H then
					return
				end
				for _, k in _ip(aj) do
					if S.MasterySkills[k] then
						local kc = Enum.KeyCode[k]
						if kc then
							_pc(function()
								H:SendKeyEvent(_T, kc, _F, game)
								_tkw(0.05)
								H:SendKeyEvent(_F, kc, _F, game)
							end)
						end
					end
				end
			end
			function BF.FindClosestPlayer(aj)
				local ak = o:FindFirstChild("Characters")
				local al = BF.getRoot()
				if not ak or not al then
					return nil
				end
				if aj and aj ~= "" then
					local am = ak:FindFirstChild(aj)
					if am and BF.IsAlive(am) then
						return am
					end
				end
				local am, an = nil, math.huge
				for _, ao in _ip(l:GetPlayers()) do
					if ao ~= I and ao.Character and BF.IsAlive(ao.Character) then
						local pr = ao.Character:FindFirstChild("HumanoidRootPart")
						if pr then
							local d = (al.Position - pr.Position).Magnitude
							if d < an then
								an = d
								am = ao.Character
							end
						end
					end
				end
				return am
			end
			function BF.InstallMetamethodHook()
				if S.Saved.HooksInstalled or not K.hookmetamethod then
					return
				end
				S.Saved.HooksInstalled = _T
				local aj
				aj = K.hookmetamethod(
					game,
					"__namecall",
					K.newcclosure(function(self, ...)
						if S.Alive and not K.checkcaller() then
							local ak = _ts(K.getnamecallmethod())
							if S.AntiKick and self == I and ak:lower() == "kick" then
								return nil
							end
							if
								(S.AimbotSkills or S.AimbotClosest or S.AimbotPlayer or S.AimbotGuns)
								and ak == "FireServer"
							then
								local n = _ts(self and self.Name or "")
								if n == "RE/ShootGunEvent" or n == "RemoteEvent" then
									local al = BF.FindClosestPlayer(S.AimbotPlayer and S.SelectTargetPlayer or nil)
									local am = al and al:FindFirstChild("HumanoidRootPart")
									if am then
										local an = table.pack(...)
										if _tf(an[1]) == "Vector3" then
											an[1] = am.Position
											return aj(self, table.unpack(an, 1, an.n))
										end
									end
								end
							end
						end
						return aj(self, ...)
					end)
				)
			end
		end
		local ah = {}
		ah.LevelQuests = {
			{
				Sea = 1,
				Min = 1,
				Max = 9,
				Mob = "Bandit",
				Quest = "BanditQuest1",
				QIdx = 1,
				QPos = _vn(1059.37, 15.44, 1550.42),
				MPos = _vn(1045.96, 27.00, 1560.82),
			},
			{
				Sea = 1,
				Min = 10,
				Max = 14,
				Mob = "Monkey",
				Quest = "JungleQuest",
				QIdx = 1,
				QPos = _vn(-1598.08, 35.55, 153.37),
				MPos = _vn(-1448.51, 67.85, 11.46),
			},
			{
				Sea = 1,
				Min = 15,
				Max = 29,
				Mob = "Gorilla",
				Quest = "JungleQuest",
				QIdx = 2,
				QPos = _vn(-1598.08, 35.55, 153.37),
				MPos = _vn(-1129.88, 40.46, -525.42),
			},
			{
				Sea = 1,
				Min = 30,
				Max = 39,
				Mob = "Pirate",
				Quest = "BuggyQuest1",
				QIdx = 1,
				QPos = _vn(-1141.07, 4.10, 3831.54),
				MPos = _vn(-1103.51, 13.75, 3896.09),
			},
			{
				Sea = 1,
				Min = 40,
				Max = 59,
				Mob = "Brute",
				Quest = "BuggyQuest1",
				QIdx = 2,
				QPos = _vn(-1141.07, 4.10, 3831.54),
				MPos = _vn(-1140.08, 14.80, 4322.92),
			},
			{
				Sea = 1,
				Min = 60,
				Max = 74,
				Mob = "Desert Bandit",
				Quest = "DesertQuest",
				QIdx = 1,
				QPos = _vn(894.48, 5.14, 4392.43),
				MPos = _vn(924.79, 6.44, 4481.58),
			},
			{
				Sea = 1,
				Min = 75,
				Max = 89,
				Mob = "Desert Officer",
				Quest = "DesertQuest",
				QIdx = 2,
				QPos = _vn(894.48, 5.14, 4392.43),
				MPos = _vn(1608.28, 8.61, 4371.00),
			},
			{
				Sea = 1,
				Min = 90,
				Max = 99,
				Mob = "Snow Bandit",
				Quest = "SnowQuest",
				QIdx = 1,
				QPos = _vn(1389.74, 88.15, -1298.90),
				MPos = _vn(1354.34, 87.27, -1393.94),
			},
			{
				Sea = 1,
				Min = 100,
				Max = 119,
				Mob = "Snowman",
				Quest = "SnowQuest",
				QIdx = 2,
				QPos = _vn(1389.74, 88.15, -1298.90),
				MPos = _vn(1201.64, 144.57, -1550.06),
			},
			{
				Sea = 1,
				Min = 120,
				Max = 149,
				Mob = "Chief Petty Officer",
				Quest = "MarineQuest2",
				QIdx = 1,
				QPos = _vn(-5039.58, 27.35, 4324.68),
				MPos = _vn(-4881.23, 22.65, 4273.75),
			},
			{
				Sea = 1,
				Min = 150,
				Max = 174,
				Mob = "Sky Bandit",
				Quest = "SkyQuest",
				QIdx = 1,
				QPos = _vn(-4839.53, 716.36, -2619.44),
				MPos = _vn(-4953.20, 295.74, -2899.22),
			},
			{
				Sea = 1,
				Min = 175,
				Max = 189,
				Mob = "Dark Master",
				Quest = "SkyQuest",
				QIdx = 2,
				QPos = _vn(-4839.53, 716.36, -2619.44),
				MPos = _vn(-5259.84, 391.39, -2229.03),
			},
			{
				Sea = 1,
				Min = 190,
				Max = 209,
				Mob = "Prisoner",
				Quest = "PrisonerQuest",
				QIdx = 1,
				QPos = _vn(5308.93, 1.65, 475.12),
				MPos = _vn(5098.97, -0.32, 474.23),
			},
			{
				Sea = 1,
				Min = 210,
				Max = 249,
				Mob = "Dangerous Prisoner",
				Quest = "PrisonerQuest",
				QIdx = 2,
				QPos = _vn(5308.93, 1.65, 475.12),
				MPos = _vn(5654.56, 15.63, 866.29),
			},
			{
				Sea = 1,
				Min = 250,
				Max = 274,
				Mob = "Toga Warrior",
				Quest = "ColosseumQuest",
				QIdx = 1,
				QPos = _vn(-1580.04, 6.35, -2986.47),
				MPos = _vn(-1820.21, 51.68, -2740.66),
			},
			{
				Sea = 1,
				Min = 275,
				Max = 299,
				Mob = "Gladiator",
				Quest = "ColosseumQuest",
				QIdx = 2,
				QPos = _vn(-1580.04, 6.35, -2986.47),
				MPos = _vn(-1292.83, 56.38, -3339.03),
			},
			{
				Sea = 1,
				Min = 300,
				Max = 324,
				Mob = "Military Soldier",
				Quest = "MagmaQuest",
				QIdx = 1,
				QPos = _vn(-5313.37, 10.95, 8515.29),
				MPos = _vn(-5411.16, 11.08, 8454.29),
			},
			{
				Sea = 1,
				Min = 325,
				Max = 374,
				Mob = "Military Spy",
				Quest = "MagmaQuest",
				QIdx = 2,
				QPos = _vn(-5313.37, 10.95, 8515.29),
				MPos = _vn(-5802.86, 86.26, 8828.85),
			},
			{
				Sea = 1,
				Min = 375,
				Max = 399,
				Mob = "Fishman Warrior",
				Quest = "FishmanQuest",
				QIdx = 1,
				QPos = _vn(61122.65, 18.49, 1569.39),
				MPos = _vn(60878.30, 18.48, 1543.75),
			},
			{
				Sea = 1,
				Min = 400,
				Max = 449,
				Mob = "Fishman Commando",
				Quest = "FishmanQuest",
				QIdx = 2,
				QPos = _vn(61122.65, 18.49, 1569.39),
				MPos = _vn(61922.63, 18.48, 1493.93),
			},
			{
				Sea = 1,
				Min = 450,
				Max = 474,
				Mob = "God's Guard",
				Quest = "SkyExp1Quest",
				QIdx = 1,
				QPos = _vn(-4721.88, 843.87, -1949.96),
				MPos = _vn(-4710.04, 845.27, -1927.30),
			},
			{
				Sea = 1,
				Min = 475,
				Max = 524,
				Mob = "Shanda",
				Quest = "SkyExp1Quest",
				QIdx = 2,
				QPos = _vn(-7859.09, 5544.19, -381.47),
				MPos = _vn(-7678.48, 5566.40, -497.21),
			},
			{
				Sea = 1,
				Min = 525,
				Max = 549,
				Mob = "Royal Squad",
				Quest = "SkyExp2Quest",
				QIdx = 1,
				QPos = _vn(-7906.81, 5634.66, -1411.99),
				MPos = _vn(-7624.25, 5658.13, -1467.35),
			},
			{
				Sea = 1,
				Min = 550,
				Max = 624,
				Mob = "Royal Soldier",
				Quest = "SkyExp2Quest",
				QIdx = 2,
				QPos = _vn(-7906.81, 5634.66, -1411.99),
				MPos = _vn(-7836.75, 5645.66, -1790.62),
			},
			{
				Sea = 1,
				Min = 625,
				Max = 649,
				Mob = "Galley Pirate",
				Quest = "FountainQuest",
				QIdx = 1,
				QPos = _vn(5259.81, 37.35, 4050.02),
				MPos = _vn(5551.02, 78.90, 3930.41),
			},
			{
				Sea = 1,
				Min = 650,
				Max = 9999,
				Mob = "Galley Captain",
				Quest = "FountainQuest",
				QIdx = 2,
				QPos = _vn(5259.81, 37.35, 4050.02),
				MPos = _vn(5441.95, 42.50, 4950.09),
			},
			{
				Sea = 2,
				Min = 700,
				Max = 724,
				Mob = "Raider",
				Quest = "Area1Quest",
				QIdx = 1,
				QPos = _vn(-429.54, 71.76, 1836.18),
				MPos = _vn(-728.32, 52.77, 2345.77),
			},
			{
				Sea = 2,
				Min = 725,
				Max = 774,
				Mob = "Mercenary",
				Quest = "Area1Quest",
				QIdx = 2,
				QPos = _vn(-429.54, 71.76, 1836.18),
				MPos = _vn(-1004.32, 80.15, 1424.61),
			},
			{
				Sea = 2,
				Min = 775,
				Max = 799,
				Mob = "Swan Pirate",
				Quest = "Area2Quest",
				QIdx = 1,
				QPos = _vn(638.43, 71.76, 918.28),
				MPos = _vn(1068.66, 137.61, 1322.10),
			},
			{
				Sea = 2,
				Min = 800,
				Max = 874,
				Mob = "Factory Staff",
				Quest = "Area2Quest",
				QIdx = 2,
				QPos = _vn(632.69, 73.10, 918.66),
				MPos = _vn(73.07, 81.86, -27.47),
			},
			{
				Sea = 2,
				Min = 875,
				Max = 899,
				Mob = "Marine Lieutenant",
				Quest = "MarineQuest3",
				QIdx = 1,
				QPos = _vn(-2440.79, 71.71, -3216.06),
				MPos = _vn(-2821.37, 75.89, -3070.08),
			},
			{
				Sea = 2,
				Min = 900,
				Max = 949,
				Mob = "Marine Captain",
				Quest = "MarineQuest3",
				QIdx = 2,
				QPos = _vn(-2440.79, 71.71, -3216.06),
				MPos = _vn(-1861.23, 80.17, -3254.69),
			},
			{
				Sea = 2,
				Min = 950,
				Max = 974,
				Mob = "Zombie",
				Quest = "ZombieQuest",
				QIdx = 1,
				QPos = _vn(-5497.06, 47.59, -795.23),
				MPos = _vn(-5657.77, 78.96, -928.68),
			},
			{
				Sea = 2,
				Min = 975,
				Max = 999,
				Mob = "Vampire",
				Quest = "ZombieQuest",
				QIdx = 2,
				QPos = _vn(-5497.06, 47.59, -795.23),
				MPos = _vn(-6037.66, 32.18, -1340.65),
			},
			{
				Sea = 2,
				Min = 1000,
				Max = 1049,
				Mob = "Snow Trooper",
				Quest = "SnowMountainQuest",
				QIdx = 1,
				QPos = _vn(609.85, 400.11, -5372.25),
				MPos = _vn(549.14, 427.38, -5563.69),
			},
			{
				Sea = 2,
				Min = 1050,
				Max = 1099,
				Mob = "Winter Warrior",
				Quest = "SnowMountainQuest",
				QIdx = 2,
				QPos = _vn(609.85, 400.11, -5372.25),
				MPos = _vn(1142.74, 475.63, -5199.41),
			},
			{
				Sea = 2,
				Min = 1100,
				Max = 1124,
				Mob = "Lab Subordinate",
				Quest = "IceSideQuest",
				QIdx = 1,
				QPos = _vn(-6064.06, 15.24, -4902.97),
				MPos = _vn(-5707.47, 15.95, -4513.39),
			},
			{
				Sea = 2,
				Min = 1125,
				Max = 1174,
				Mob = "Horned Warrior",
				Quest = "IceSideQuest",
				QIdx = 2,
				QPos = _vn(-6064.06, 15.24, -4902.97),
				MPos = _vn(-6341.36, 15.95, -5723.16),
			},
			{
				Sea = 2,
				Min = 1175,
				Max = 1199,
				Mob = "Magma Ninja",
				Quest = "FireSideQuest",
				QIdx = 1,
				QPos = _vn(-5428.03, 15.06, -5299.43),
				MPos = _vn(-5449.67, 76.65, -5808.20),
			},
			{
				Sea = 2,
				Min = 1200,
				Max = 1249,
				Mob = "Lava Pirate",
				Quest = "FireSideQuest",
				QIdx = 2,
				QPos = _vn(-5428.03, 15.06, -5299.43),
				MPos = _vn(-5213.33, 49.73, -4701.45),
			},
			{
				Sea = 2,
				Min = 1250,
				Max = 1274,
				Mob = "Ship Deckhand",
				Quest = "ShipQuest1",
				QIdx = 1,
				QPos = _vn(1037.80, 125.09, 32911.60),
				MPos = _vn(1212.01, 150.79, 33059.24),
			},
			{
				Sea = 2,
				Min = 1275,
				Max = 1299,
				Mob = "Ship Engineer",
				Quest = "ShipQuest1",
				QIdx = 2,
				QPos = _vn(1037.80, 125.09, 32911.60),
				MPos = _vn(919.47, 43.54, 32779.96),
			},
			{
				Sea = 2,
				Min = 1300,
				Max = 1324,
				Mob = "Ship Steward",
				Quest = "ShipQuest2",
				QIdx = 1,
				QPos = _vn(968.80, 125.09, 33244.12),
				MPos = _vn(919.43, 129.55, 33436.03),
			},
			{
				Sea = 2,
				Min = 1325,
				Max = 1349,
				Mob = "Ship Officer",
				Quest = "ShipQuest2",
				QIdx = 2,
				QPos = _vn(968.80, 125.09, 33244.12),
				MPos = _vn(1036.01, 181.43, 33315.72),
			},
			{
				Sea = 2,
				Min = 1350,
				Max = 1374,
				Mob = "Arctic Warrior",
				Quest = "FrostQuest",
				QIdx = 1,
				QPos = _vn(5667.65, 26.79, -6486.08),
				MPos = _vn(5966.24, 62.97, -6179.38),
			},
			{
				Sea = 2,
				Min = 1375,
				Max = 1424,
				Mob = "Snow Lurker",
				Quest = "FrostQuest",
				QIdx = 2,
				QPos = _vn(5667.65, 26.79, -6486.08),
				MPos = _vn(5407.07, 69.19, -6880.88),
			},
			{
				Sea = 2,
				Min = 1425,
				Max = 1449,
				Mob = "Sea Soldier",
				Quest = "ForgottenQuest",
				QIdx = 1,
				QPos = _vn(-3054.44, 235.54, -10142.81),
				MPos = _vn(-3028.22, 64.67, -9775.42),
			},
			{
				Sea = 2,
				Min = 1450,
				Max = 9999,
				Mob = "Water Fighter",
				Quest = "ForgottenQuest",
				QIdx = 2,
				QPos = _vn(-3054.44, 235.54, -10142.81),
				MPos = _vn(-3352.90, 285.01, -10534.84),
			},
			{
				Sea = 3,
				Min = 1500,
				Max = 1524,
				Mob = "Pirate Millionaire",
				Quest = "PiratePortQuest",
				QIdx = 1,
				QPos = _vn(-290.07, 42.90, 5581.58),
				MPos = _vn(-245.99, 47.30, 5584.10),
			},
			{
				Sea = 3,
				Min = 1525,
				Max = 1574,
				Mob = "Pistol Billionaire",
				Quest = "PiratePortQuest",
				QIdx = 2,
				QPos = _vn(-290.07, 42.90, 5581.58),
				MPos = _vn(-187.33, 86.23, 6013.51),
			},
			{
				Sea = 3,
				Min = 1575,
				Max = 1599,
				Mob = "Dragon Crew Warrior",
				Quest = "DragonCrewQuest",
				QIdx = 1,
				QPos = _vn(6750.49, 127.44, -711.03),
				MPos = _vn(6709.76, 52.34, -1139.02),
			},
			{
				Sea = 3,
				Min = 1600,
				Max = 1624,
				Mob = "Dragon Crew Archer",
				Quest = "DragonCrewQuest",
				QIdx = 2,
				QPos = _vn(6750.49, 127.44, -711.03),
				MPos = _vn(6668.76, 481.37, 329.12),
			},
			{
				Sea = 3,
				Min = 1625,
				Max = 1649,
				Mob = "Hydra Enforcer",
				Quest = "VenomCrewQuest",
				QIdx = 1,
				QPos = _vn(5446.87, 601.62, 749.45),
				MPos = _vn(4547.11, 1003.10, 334.19),
			},
			{
				Sea = 3,
				Min = 1650,
				Max = 1699,
				Mob = "Venomous Assailant",
				Quest = "VenomCrewQuest",
				QIdx = 2,
				QPos = _vn(5446.87, 601.62, 749.45),
				MPos = _vn(4674.92, 1134.82, 846.30),
			},
			{
				Sea = 3,
				Min = 1700,
				Max = 1724,
				Mob = "Marine Commodore",
				Quest = "MarineTreeIsland",
				QIdx = 1,
				QPos = _vn(2481.09, 74.27, -6779.64),
				MPos = _vn(2577.25, 75.61, -7739.87),
			},
			{
				Sea = 3,
				Min = 1725,
				Max = 1774,
				Mob = "Marine Rear Admiral",
				Quest = "MarineTreeIsland",
				QIdx = 2,
				QPos = _vn(2481.09, 74.27, -6779.64),
				MPos = _vn(3761.81, 123.91, -6823.52),
			},
			{
				Sea = 3,
				Min = 1775,
				Max = 1799,
				Mob = "Fishman Raider",
				Quest = "DeepForestIsland3",
				QIdx = 1,
				QPos = _vn(-10581.65, 330.87, -8761.18),
				MPos = _vn(-10407.52, 331.76, -8368.51),
			},
			{
				Sea = 3,
				Min = 1800,
				Max = 1824,
				Mob = "Fishman Captain",
				Quest = "DeepForestIsland3",
				QIdx = 2,
				QPos = _vn(-10581.65, 330.87, -8761.18),
				MPos = _vn(-10994.70, 352.38, -9002.11),
			},
			{
				Sea = 3,
				Min = 1825,
				Max = 1849,
				Mob = "Forest Pirate",
				Quest = "DeepForestIsland",
				QIdx = 1,
				QPos = _vn(-13234.04, 331.48, -7625.40),
				MPos = _vn(-13274.47, 332.37, -7769.58),
			},
			{
				Sea = 3,
				Min = 1850,
				Max = 1899,
				Mob = "Mythological Pirate",
				Quest = "DeepForestIsland",
				QIdx = 2,
				QPos = _vn(-13234.04, 331.48, -7625.40),
				MPos = _vn(-13680.60, 501.08, -6991.18),
			},
			{
				Sea = 3,
				Min = 1900,
				Max = 1924,
				Mob = "Jungle Pirate",
				Quest = "DeepForestIsland2",
				QIdx = 1,
				QPos = _vn(-12680.38, 388.85, -9902.01),
				MPos = _vn(-12256.16, 331.73, -10485.83),
			},
			{
				Sea = 3,
				Min = 1925,
				Max = 1974,
				Mob = "Musketeer Pirate",
				Quest = "DeepForestIsland2",
				QIdx = 2,
				QPos = _vn(-12680.38, 388.85, -9902.01),
				MPos = _vn(-13457.90, 391.54, -9859.17),
			},
			{
				Sea = 3,
				Min = 1975,
				Max = 1999,
				Mob = "Reborn Skeleton",
				Quest = "HauntedQuest1",
				QIdx = 1,
				QPos = _vn(-9479.21, 141.21, 5566.09),
				MPos = _vn(-8763.72, 165.72, 6159.86),
			},
			{
				Sea = 3,
				Min = 2000,
				Max = 2024,
				Mob = "Living Zombie",
				Quest = "HauntedQuest1",
				QIdx = 2,
				QPos = _vn(-9479.21, 141.21, 5566.09),
				MPos = _vn(-10144.13, 138.62, 5838.08),
			},
			{
				Sea = 3,
				Min = 2025,
				Max = 2049,
				Mob = "Demonic Soul",
				Quest = "HauntedQuest2",
				QIdx = 1,
				QPos = _vn(-9516.99, 172.01, 6078.46),
				MPos = _vn(-9505.87, 172.10, 6158.99),
			},
			{
				Sea = 3,
				Min = 2050,
				Max = 2074,
				Mob = "Posessed Mummy",
				Quest = "HauntedQuest2",
				QIdx = 2,
				QPos = _vn(-9516.99, 172.01, 6078.46),
				MPos = _vn(-9582.02, 6.25, 6205.47),
			},
			{
				Sea = 3,
				Min = 2075,
				Max = 2099,
				Mob = "Peanut Scout",
				Quest = "NutsIslandQuest",
				QIdx = 1,
				QPos = _vn(-2104.39, 38.10, -10194.21),
				MPos = _vn(-2143.24, 47.72, -10029.99),
			},
			{
				Sea = 3,
				Min = 2100,
				Max = 2124,
				Mob = "Peanut President",
				Quest = "NutsIslandQuest",
				QIdx = 2,
				QPos = _vn(-2104.39, 38.10, -10194.21),
				MPos = _vn(-1859.35, 38.10, -10422.42),
			},
			{
				Sea = 3,
				Min = 2125,
				Max = 2149,
				Mob = "Ice Cream Chef",
				Quest = "IceCreamIslandQuest",
				QIdx = 1,
				QPos = _vn(-820.64, 65.81, -10965.79),
				MPos = _vn(-872.24, 65.81, -10919.95),
			},
			{
				Sea = 3,
				Min = 2150,
				Max = 2199,
				Mob = "Ice Cream Commander",
				Quest = "IceCreamIslandQuest",
				QIdx = 2,
				QPos = _vn(-820.64, 65.81, -10965.79),
				MPos = _vn(-558.06, 112.04, -11290.77),
			},
			{
				Sea = 3,
				Min = 2200,
				Max = 2224,
				Mob = "Cookie Crafter",
				Quest = "CakeQuest1",
				QIdx = 1,
				QPos = _vn(-2021.32, 37.79, -12028.72),
				MPos = _vn(-2374.13, 37.79, -12125.30),
			},
			{
				Sea = 3,
				Min = 2225,
				Max = 2249,
				Mob = "Cake Guard",
				Quest = "CakeQuest1",
				QIdx = 2,
				QPos = _vn(-2021.32, 37.79, -12028.72),
				MPos = _vn(-1598.30, 43.77, -12244.58),
			},
			{
				Sea = 3,
				Min = 2250,
				Max = 2274,
				Mob = "Baking Staff",
				Quest = "CakeQuest2",
				QIdx = 1,
				QPos = _vn(-1927.91, 37.79, -12842.53),
				MPos = _vn(-1887.80, 77.61, -12998.35),
			},
			{
				Sea = 3,
				Min = 2275,
				Max = 2299,
				Mob = "Head Baker",
				Quest = "CakeQuest2",
				QIdx = 2,
				QPos = _vn(-1927.91, 37.79, -12842.53),
				MPos = _vn(-2216.18, 82.88, -12869.29),
			},
			{
				Sea = 3,
				Min = 2300,
				Max = 2324,
				Mob = "Cocoa Warrior",
				Quest = "ChocQuest1",
				QIdx = 1,
				QPos = _vn(233.22, 29.87, -12201.23),
				MPos = _vn(-21.55, 80.57, -12352.38),
			},
			{
				Sea = 3,
				Min = 2325,
				Max = 2349,
				Mob = "Chocolate Bar Battler",
				Quest = "ChocQuest1",
				QIdx = 2,
				QPos = _vn(233.22, 29.87, -12201.23),
				MPos = _vn(582.59, 77.18, -12463.16),
			},
			{
				Sea = 3,
				Min = 2350,
				Max = 2374,
				Mob = "Sweet Thief",
				Quest = "ChocQuest2",
				QIdx = 1,
				QPos = _vn(150.50, 30.69, -12774.50),
				MPos = _vn(165.18, 76.05, -12600.83),
			},
			{
				Sea = 3,
				Min = 2375,
				Max = 2399,
				Mob = "Candy Rebel",
				Quest = "ChocQuest2",
				QIdx = 2,
				QPos = _vn(150.50, 30.69, -12774.50),
				MPos = _vn(134.86, 77.24, -12876.54),
			},
			{
				Sea = 3,
				Min = 2400,
				Max = 2424,
				Mob = "Candy Pirate",
				Quest = "CandyQuest1",
				QIdx = 1,
				QPos = _vn(-1150.04, 20.37, -14446.33),
				MPos = _vn(-1310.50, 26.01, -14562.40),
			},
			{
				Sea = 3,
				Min = 2425,
				Max = 2449,
				Mob = "Snow Demon",
				Quest = "CandyQuest1",
				QIdx = 2,
				QPos = _vn(-1150.04, 20.37, -14446.33),
				MPos = _vn(-880.20, 71.24, -14538.60),
			},
			{
				Sea = 3,
				Min = 2450,
				Max = 2474,
				Mob = "Isle Outlaw",
				Quest = "TikiQuest1",
				QIdx = 1,
				QPos = _vn(-16547.74, 61.13, -173.41),
				MPos = _vn(-16442.81, 116.13, -264.46),
			},
			{
				Sea = 3,
				Min = 2475,
				Max = 2499,
				Mob = "Island Boy",
				Quest = "TikiQuest1",
				QIdx = 2,
				QPos = _vn(-16547.74, 61.13, -173.41),
				MPos = _vn(-16901.26, 84.06, -192.88),
			},
			{
				Sea = 3,
				Min = 2500,
				Max = 2524,
				Mob = "Sun-kissed Warrior",
				Quest = "TikiQuest2",
				QIdx = 1,
				QPos = _vn(-16539.07, 55.68, 1051.57),
				MPos = _vn(-16349.87, 92.08, 1123.41),
			},
			{
				Sea = 3,
				Min = 2525,
				Max = 2549,
				Mob = "Isle Champion",
				Quest = "TikiQuest2",
				QIdx = 2,
				QPos = _vn(-16539.07, 55.68, 1051.57),
				MPos = _vn(-16641.67, 235.78, 1031.28),
			},
			{
				Sea = 3,
				Min = 2550,
				Max = 2574,
				Mob = "Serpent Hunter",
				Quest = "TikiQuest3",
				QIdx = 1,
				QPos = _vn(-16665.19, 104.59, 1579.69),
				MPos = _vn(-16521.06, 106.09, 1488.78),
			},
			{
				Sea = 3,
				Min = 2575,
				Max = 2599,
				Mob = "Skull Slayer",
				Quest = "TikiQuest3",
				QIdx = 2,
				QPos = _vn(-16665.19, 104.59, 1579.69),
				MPos = _vn(-16855.04, 122.45, 1478.15),
			},
			{
				Sea = 3,
				Min = 2600,
				Max = 9999,
				Mob = "Reef Bandit",
				Quest = "SubmergedQuest1",
				QIdx = 1,
				QPos = _vn(-16665.19, 104.59, 1579.69),
				MPos = _vn(-16855.04, 122.45, 1478.15),
			},
		}
		ah.Bosses = {
			{ Name = "The Gorilla King", Sea = 1, Pos = _vn(-1128.00, 40.46, -525.42) },
			{ Name = "Bobby", Sea = 1, Pos = _vn(-1147.65, 32.89, 4312.71) },
			{ Name = "The Saw", Sea = 1, Pos = _vn(-784.90, 72.43, 1603.58) },
			{ Name = "Yeti", Sea = 1, Pos = _vn(1218.79, 138.01, -1488.02) },
			{ Name = "Mob Leader", Sea = 1, Pos = _vn(-2848.59, 7.42, 5342.44) },
			{ Name = "Vice Admiral", Sea = 1, Pos = _vn(-5006.55, 88.03, 4353.16) },
			{ Name = "Saber Expert", Sea = 1, Pos = _vn(-1458.89, 29.88, -50.63) },
			{ Name = "Warden", Sea = 1, Pos = _vn(5278.04, 2.15, 944.10) },
			{ Name = "Chief Warden", Sea = 1, Pos = _vn(5206.93, 1.00, 814.98) },
			{ Name = "Swan", Sea = 1, Pos = _vn(5325.10, 7.04, 719.57) },
			{ Name = "Magma Admiral", Sea = 1, Pos = _vn(-5530.12, 22.87, 8859.91) },
			{ Name = "Fishman Lord", Sea = 1, Pos = _vn(61351.77, 31.03, 1113.31) },
			{ Name = "Wysper", Sea = 1, Pos = _vn(-7925.48, 5550.76, -636.17) },
			{ Name = "Thunder God", Sea = 1, Pos = _vn(-7994.98, 5761.03, -2088.65) },
			{ Name = "Cyborg", Sea = 1, Pos = _vn(6094.02, 73.77, 3825.73) },
			{ Name = "Greybeard", Sea = 1, Pos = _vn(-5023.38, 28.65, 4332.38) },
			{ Name = "Diamond", Sea = 2, Pos = _vn(-1576.72, 198.59, 13.72) },
			{ Name = "Jeremy", Sea = 2, Pos = _vn(2006.93, 448.96, 853.98) },
			{ Name = "Fajita", Sea = 2, Pos = _vn(-2297.40, 115.44, -946.46) },
			{ Name = "Don Swan", Sea = 2, Pos = _vn(2286.20, 15.18, 863.84) },
			{ Name = "Smoke Admiral", Sea = 2, Pos = _vn(-5115.72, 315.05, -2964.55) },
			{ Name = "Awakened Ice Admiral", Sea = 2, Pos = _vn(6406.99, 340.66, -6894.45) },
			{ Name = "Tide Keeper", Sea = 2, Pos = _vn(-3795.64, 105.89, -11421.31) },
			{ Name = "Order", Sea = 2, Pos = _vn(-6217.20, 28.05, -5053.14) },
			{ Name = "Darkbeard", Sea = 2, Pos = _vn(3798.46, 13.83, -3399.81) },
			{ Name = "Cursed Captain", Sea = 2, Pos = _vn(916.92, 181.09, 33422.00) },
			{ Name = "Stone", Sea = 3, Pos = _vn(-1086.11, 38.84, 6768.71) },
			{ Name = "Hydra Leader", Sea = 3, Pos = _vn(5821.90, 1019.10, -73.72) },
			{ Name = "Kilo Admiral", Sea = 3, Pos = _vn(2764.22, 432.46, -7144.46) },
			{ Name = "Captain Elephant", Sea = 3, Pos = _vn(-13376.76, 433.29, -8071.39) },
			{ Name = "Beautiful Pirate", Sea = 3, Pos = _vn(5283.61, 22.41, -110.78) },
			{ Name = "Cake Queen", Sea = 3, Pos = _vn(-709.31, 381.60, -11011.40) },
			{ Name = "Cake Prince", Sea = 3, Pos = _vn(-1943.68, 251.51, -12337.88) },
			{ Name = "Dough King", Sea = 3, Pos = _vn(-1943.68, 251.51, -12337.88) },
			{ Name = "rip_indra", Sea = 3, Pos = _vn(-5359.35, 423.95, -2735.14) },
			{ Name = "rip_indra True Form", Sea = 3, Pos = _vn(-5359.35, 423.95, -2735.14) },
			{ Name = "Soul Reaper", Sea = 3, Pos = _vn(-9524.78, 315.80, 6655.71) },
			{ Name = "Longma", Sea = 3, Pos = _vn(-10238.87, 389.79, -9549.79) },
			{ Name = "Tyrant of the Skies", Sea = 3, Pos = _vn(-16700.00, 120.00, 1480.00) },
		}
		ah.Materials = {
			["Angel Wings"] = {
				Sea = 1,
				Mobs = { "God's Guard", "Shanda", "Royal Squad", "Royal Soldier" },
				Pos = _vn(-7836.75, 5645.66, -1790.62),
			},
			["Leather"] = { Sea = 1, Mobs = { "Pirate", "Brute", "Marine Lieutenant" }, Pos = _vn(
				-1140.08,
				14.80,
				4322.92
			) },
			["Scrap Metal"] = {
				Sea = 1,
				Mobs = { "Pirate", "Brute", "Mercenary", "Jungle Pirate" },
				Pos = _vn(-1140.08, 14.80, 4322.92),
			},
			["Magma Ore"] = {
				Sea = 1,
				Mobs = { "Military Soldier", "Military Spy", "Magma Ninja", "Lava Pirate" },
				Pos = _vn(-5411.16, 11.08, 8454.29),
			},
			["Fish Tail"] = {
				Sea = 1,
				Mobs = { "Fishman Warrior", "Fishman Commando", "Fishman Raider", "Fishman Captain" },
				Pos = _vn(61922.63, 18.48, 1493.93),
			},
			["Radioactive Material"] = { Sea = 2, Mobs = { "Factory Staff" }, Pos = _vn(73.07, 81.86, -27.47) },
			["Mystic Droplet"] = { Sea = 2, Mobs = { "Sea Soldier", "Water Fighter" }, Pos = _vn(
				-3352.90,
				285.01,
				-10534.84
			) },
			["Vampire Fang"] = { Sea = 2, Mobs = { "Vampire" }, Pos = _vn(-6041.29, 6.40, -1304.63) },
			["Ectoplasm"] = {
				Sea = 2,
				Mobs = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" },
				Pos = _vn(919.43, 129.55, 33436.03),
			},
			["Demonic Wisp"] = { Sea = 3, Mobs = { "Demonic Soul" }, Pos = _vn(-9495.68, 453.59, 5977.35) },
			["Bones"] = {
				Sea = 3,
				Mobs = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" },
				Pos = _vn(-9495.68, 453.59, 5977.35),
			},
			["Dragon Scale"] = {
				Sea = 3,
				Mobs = { "Dragon Crew Warrior", "Dragon Crew Archer" },
				Pos = _vn(6668.76, 481.37, 329.12),
			},
			["Gunpowder"] = { Sea = 3, Mobs = { "Pistol Billionaire" }, Pos = _vn(-187.33, 86.23, 6013.51) },
			["Mini Tusk"] = { Sea = 3, Mobs = { "Mythological Pirate" }, Pos = _vn(-13680.60, 501.08, -6991.18) },
			["Conjured Cocoa"] = {
				Sea = 3,
				Mobs = { "Cocoa Warrior", "Chocolate Bar Battler" },
				Pos = _vn(582.59, 77.18, -12463.16),
			},
		}
		ah.Islands = {
			[1] = {
				{ "Starter Pirate Island", _cf(1071.28, 16.30, 1426.86) },
				{ "Starter Marine Island", _cf(-2573.33, 6.88, 2046.99) },
				{ "Middle Town", _cf(-655.82, 7.88, 1436.67) },
				{ "Jungle", _cf(-1249.77, 11.88, 341.35) },
				{ "Pirate Village", _cf(-1122.34, 4.78, 3855.91) },
				{ "Desert", _cf(1094.14, 6.47, 4192.88) },
				{ "Frozen Village", _cf(1198.00, 27.00, -1211.73) },
				{ "Marine Fortress", _cf(-4505.37, 20.68, 4260.55) },
				{ "Skylands", _cf(-4970.21, 717.70, -2622.35) },
				{ "Skylands Upper", _cf(-7894.61, 5547.14, -380.29) },
				{ "Prison", _cf(4854.16, 5.68, 740.19) },
				{ "Colosseum", _cf(-1428.35, 7.38, -3014.37) },
				{ "Magma Village", _cf(-5231.75, 8.61, 8467.87) },
				{ "Underwater City", _cf(61163.85, 11.67, 1819.78) },
				{ "Fountain City", _cf(5132.71, 4.53, 4037.85) },
			},
			[2] = {
				{ "Kingdom of Rose", _cf(-394.98, 118.50, 1245.84) },
				{ "Mansion Cafe", _cf(-380.47, 73.04, 290.48) },
				{ "Colosseum (Sea 2)", _cf(-1836.02, 45.28, 1360.29) },
				{ "Green Zone", _cf(-2448.53, 73.01, -3210.63) },
				{ "Graveyard Island", _cf(-5411.47, 48.82, -721.27) },
				{ "Snow Mountain", _cf(511.82, 401.76, -5380.39) },
				{ "Hot and Cold", _cf(-5924.85, 15.97, -4996.42) },
				{ "Cursed Ship", _cf(923.21, 126.98, 32852.83) },
				{ "Ice Castle", _cf(6148.41, 294.38, -6741.11) },
				{ "Forgotten Island", _cf(-3032.76, 317.89, -10075.37) },
				{ "Dark Arena", _cf(3780.03, 22.65, -3498.58) },
			},
			[3] = {
				{ "Port Town", _cf(-290.73, 6.72, 5343.55) },
				{ "Hydra Island", _cf(5228.88, 604.23, 345.04) },
				{ "Great Tree", _cf(2681.27, 1682.80, -7190.98) },
				{ "Castle On The Sea", _cf(-5071.54, 314.54, -3151.11) },
				{ "Floating Turtle", _cf(-12551.83, 337.24, -7425.31) },
				{ "Mansion", _cf(-12548.99, 332.40, -7603.18) },
				{ "Haunted Castle", _cf(-9515.37, 164.00, 5786.06) },
				{ "Peanut Island", _cf(-2062.74, 50.47, -10232.56) },
				{ "Ice Cream Island", _cf(-902.56, 79.93, -10988.84) },
				{ "Cake Loaf", _cf(-1884.77, 19.32, -11666.89) },
				{ "Chocolate Island", _cf(156.82, 30.59, -12662.70) },
				{ "Candy Island", _cf(-1150.04, 20.37, -14446.33) },
				{ "Tiki Outpost", _cf(-16547.74, 61.13, -173.41) },
				{ "Temple of Time", _cf(28286.35, 14896.53, 102.62) },
				{ "Dragon Dojo", _cf(5814.42, 1208.32, 884.57) },
			},
		}
		ah.NPCs = {
			{ Name = "Advanced Fruit Dealer", CFrame = _cf(-5097.21, 314.55, -2992.54) },
			{ Name = "Barista Cousin", CFrame = _cf(-5085.00, 314.55, -2980.00) },
			{ Name = "Legendary Sword Dealer", CFrame = _cf(-380.47, 73.04, 290.48) },
			{ Name = "MysteriousMan (TTK)", CFrame = _cf(-2841.10, 44.00, -10126.00) },
			{ Name = "Dragon Wizard", CFrame = _cf(5814.42, 1208.32, 884.57) },
			{ Name = "Dojo Trainer", CFrame = _cf(5814.42, 1208.32, 884.57) },
			{ Name = "Uzoth", CFrame = _cf(5661.89, 1211.32, 864.84) },
			{ Name = "Bartilo", CFrame = _cf(-461.53, 72.35, 300.31) },
		}
		ah.RaidChips = {
			"Flame",
			"Ice",
			"Quake",
			"Light",
			"Dark",
			"Spider",
			"Rumble",
			"Magma",
			"Buddha",
			"Sand",
			"Phoenix",
			"Dough",
		}
		ah.Boats = {
			"Dinghy",
			"Sloop",
			"Brigade",
			"Grand Brigade",
			"Pirate Sloop",
			"Pirate Brigade",
			"Pirate Grand Brigade",
			"Marine Sloop",
			"Marine Brigade",
			"Marine Grand Brigade",
			"Swan",
			"Enforcer",
			"Guardian",
			"Miracle",
			"The Sentinel",
			"Lantern",
			"Beast Hunter",
		}
		ah.FishingRods = { "Fishing Rod", "Gold Rod", "Shark Rod", "Shell Rod", "Treasure Rod" }
		ah.FishingBaits =
			{ "Basic Bait", "Kelp Bait", "Good Bait", "Carnivore Bait", "Epic Bait", "Frozen Bait", "Abyssal Bait" }
		ah.Fruits = {
			"Rocket-Rocket",
			"Spin-Spin",
			"Chop-Chop",
			"Blade-Blade",
			"Spring-Spring",
			"Bomb-Bomb",
			"Smoke-Smoke",
			"Spike-Spike",
			"Flame-Flame",
			"Falcon-Falcon",
			"Ice-Ice",
			"Sand-Sand",
			"Dark-Dark",
			"Diamond-Diamond",
			"Light-Light",
			"Rubber-Rubber",
			"Barrier-Barrier",
			"Ghost-Ghost",
			"Magma-Magma",
			"Quake-Quake",
			"Buddha-Buddha",
			"Love-Love",
			"Spider-Spider",
			"Sound-Sound",
			"Phoenix-Phoenix",
			"Portal-Portal",
			"Lightning-Lightning",
			"Pain-Pain",
			"Blizzard-Blizzard",
			"Gravity-Gravity",
			"Mammoth-Mammoth",
			"T-Rex-T-Rex",
			"Dough-Dough",
			"Shadow-Shadow",
			"Venom-Venom",
			"Control-Control",
			"Gas-Gas",
			"Spirit-Spirit",
			"Leopard-Leopard",
			"Yeti-Yeti",
			"Kitsune-Kitsune",
			"Dragon-Dragon",
		}
		ah.AuraSkins = {
			"Snow White",
			"Pure Red",
			"Winter Sky",
			"Yellow Sunshine",
			"Orange Soda",
			"Plump Purple",
			"Green Lizard",
			"Slimy Green",
			"Blue Jeans",
			"Rainbow Saviour",
		}
		ah.ShopWeapons = {
			{ Text = "Buy Cutlass", Item = "Cutlass" },
			{ Text = "Buy Katana", Item = "Katana" },
			{ Text = "Buy Dual Katana", Item = "Duel Katana" },
			{ Text = "Buy Iron Mace", Item = "Iron Mace" },
			{ Text = "Buy Triple Katana", Item = "Triple Katana" },
			{ Text = "Buy Pipe", Item = "Pipe" },
			{ Text = "Buy Dual-Headed Blade", Item = "Dual-Headed Blade" },
			{ Text = "Buy Soul Cane", Item = "Soul Cane" },
			{ Text = "Buy Bisento", Item = "Bisento" },
			{ Text = "Buy Slingshot", Item = "Slingshot" },
			{ Text = "Buy Musket", Item = "Musket" },
			{ Text = "Buy Flintlock", Item = "Flintlock" },
			{ Text = "Buy Refined Flintlock", Item = "Refined Flintlock" },
			{ Text = "Buy Dual Flintlock", Item = "Dual Flintlock" },
			{ Text = "Buy Cannon", Item = "Cannon" },
			{ Text = "Buy Bizarre Rifle", Item = "Bizarre Rifle" },
			{ Text = "Buy Kabucha", Item = "Kabucha" },
		}
		ah.ShopAccessories = {
			{ Text = "Buy Black Cape", Item = "Black Cape" },
			{ Text = "Buy Swordsman Hat", Item = "Swordsman Hat" },
			{ Text = "Buy Tomoe Ring", Item = "Tomoe Ring" },
		}
		ah.RedeemCodes = {
			"Sub2Daigrock",
			"KITT_RESET",
			"JCWK",
			"BANEXPLOIT",
			"Sub2Fer999",
			"CODESLIDE",
			"JULYUPDATE_RESET",
			"Sub2OfficialNoobie",
			"Sub2UncleKizaru",
			"SUB2GAMERROBOT_EXP1",
			"Sub2CaptainMaui",
			"NOEXPLOIT",
			"Sub2NoobMaster123",
			"Sub2GamerRobot_Reset1",
			"Enyu_is_Pro",
			"Magicbus",
			"Starcodeheo",
			"Bluxxy",
			"Fudd10",
			"fudd10_v2",
			"Axiore",
			"TantaiGaming",
		}
		ah.Admins = {
			"rip_indra",
			"mygame43",
			"red_game43",
			"drip_mama",
			"oofficialnoobie",
			"Polkster",
			"TheGreateAced",
			"layandikit12",
			"rip_fud",
			"zioles",
			"Uzoth",
			"Admin",
			"Wenlocktoad",
			"KittGaming",
			"Enyu",
		}
		ah.MoonAssets = {
			["9709149431"] = "Moon : 8 / 8 (Full Moon)",
			["9709149052"] = "Moon : 7 / 8",
			["9709143733"] = "Moon : 6 / 8",
			["9709150401"] = "Moon : 5 / 8",
			["9709135895"] = "Moon : 4 / 8",
			["9709136628"] = "Moon : 3 / 8",
			["9709149680"] = "Moon : 2 / 8",
			["9709150086"] = "Moon : 1 / 8",
		}
		function BF.GetCurrentQuestEntry()
			local lv = BF.GetLevel()
			local ai = nil
			for _, q in _ip(ah.LevelQuests) do
				if q.Sea == S.Sea and lv >= q.Min and lv <= q.Max then
					return q
				end
				if q.Sea == S.Sea then
					ai = q
				end
			end
			return ai
		end
		function BF.GetMobNamesForSea(ai)
			local aj = {}
			for _, q in _ip(ah.LevelQuests) do
				if q.Sea == ai then
					_tin(aj, q.Mob)
				end
			end
			return aj
		end
		function BF.GetBossNamesForSea(ai)
			local aj = {}
			for _, b in _ip(ah.Bosses) do
				if b.Sea == ai then
					_tin(aj, b.Name)
				end
			end
			return aj
		end
		local ai = {}
		do
			function ai.StepLevelFarm()
				local q = BF.GetCurrentQuestEntry()
				if not q then
					return
				end
				local aj, ak = BF.CheckQuestVisible()
				if aj and not ak:find(q.Mob, 1, _T) then
					X("AbandonQuest")
					aj = _F
				end
				if not aj then
					if BF.GetDistance(q.QPos) > 12 then
						BF.TweenTo(q.QPos)
					else
						X("StartQuest", q.Quest, q.QIdx)
					end
					return
				end
				local al = BF.GetConnectionEnemies(q.Mob)
				if al then
					local mr = al:FindFirstChild("HumanoidRootPart")
					if mr then
						BF.BringMobs(q.Mob, mr.CFrame)
					end
					BF.EquipWeapon()
					BF.HoldOrbit(al)
				else
					local sp = BF.GetEnemySpawnPos(q.Mob) or _cf(q.MPos)
					BF.TweenTo(sp * _cf(0, 25, 0))
				end
			end
			function ai.StepNearFarm()
				local aj = o:FindFirstChild("Enemies")
				local ak = BF.getRoot()
				if not aj or not ak then
					return
				end
				local al, am = nil, 1500
				for _, an in _ip(aj:GetChildren()) do
					if BF.IsAlive(an) then
						local mr = an:FindFirstChild("HumanoidRootPart")
						if mr then
							local d = (ak.Position - mr.Position).Magnitude
							if d < am then
								am = d
								al = an
							end
						end
					end
				end
				if al then
					local mr = al:FindFirstChild("HumanoidRootPart")
					if mr then
						BF.BringMobs(al.Name, mr.CFrame)
					end
					BF.EquipWeapon()
					BF.HoldOrbit(al)
				end
			end
			function ai.StepMobFarm()
				if not S.SelectMob then
					return
				end
				local aj = BF.GetConnectionEnemies(S.SelectMob)
				if aj then
					local mr = aj:FindFirstChild("HumanoidRootPart")
					if mr then
						BF.BringMobs(S.SelectMob, mr.CFrame)
					end
					BF.EquipWeapon()
					BF.HoldOrbit(aj)
				else
					for _, q in _ip(ah.LevelQuests) do
						if q.Mob == S.SelectMob then
							BF.TweenTo(_cf(q.MPos) * _cf(0, 25, 0))
							break
						end
					end
				end
			end
			function ai.StepBossFarm(aj)
				local ak = aj and BF.GetConnectionEnemies(aj) or nil
				if not ak and S.AutoFarmAllBoss then
					for _, b in _ip(ah.Bosses) do
						if b.Sea == S.Sea then
							ak = BF.GetConnectionEnemies(b.Name)
							if ak then
								break
							end
						end
					end
				end
				if ak then
					BF.EquipWeapon()
					BF.HoldOrbit(ak)
				elseif aj then
					for _, b in _ip(ah.Bosses) do
						if b.Name == aj then
							BF.TweenTo(_cf(b.Pos) * _cf(0, 25, 0))
							break
						end
					end
				end
			end
			function ai.StepMaterialFarm()
				local aj = ah.Materials[S.SelectMaterial]
				if not aj then
					return
				end
				local ak = BF.GetConnectionEnemies(aj.Mobs)
				if ak then
					local mr = ak:FindFirstChild("HumanoidRootPart")
					if mr then
						BF.BringMobs(aj.Mobs, mr.CFrame)
					end
					BF.EquipWeapon()
					BF.HoldOrbit(ak)
				else
					BF.TweenTo(_cf(aj.Pos) * _cf(0, 25, 0))
				end
			end
			function ai.StepMasteryFarm()
				local q = BF.GetCurrentQuestEntry()
				if not q then
					return
				end
				local aj = BF.GetConnectionEnemies(q.Mob)
				if not aj then
					BF.TweenTo(_cf(q.MPos) * _cf(0, 25, 0))
					return
				end
				local mr = aj:FindFirstChild("HumanoidRootPart")
				local mh = aj:FindFirstChildOfClass("Humanoid")
				if mr then
					BF.BringMobs(q.Mob, mr.CFrame)
				end
				if mh and mh.MaxHealth > 0 and (mh.Health / mh.MaxHealth) * 100 <= (S.MasteryHealthPct or 25) then
					BF.EquipWeapon(S.MasteryMethod or "Blox Fruit")
					BF.TweenTo(mr.CFrame * _cf(0, 20, 0))
					BF.Useskills({ "Z", "X", "C", "V", "F" })
					BF.DoFastAttack(_F)
				else
					BF.EquipWeapon()
					BF.HoldOrbit(aj)
				end
			end
			function ai.StepChestFarm()
				local aj = BF.getRoot()
				if not aj then
					return
				end
				local ak, al = nil, math.huge
				local am = o:FindFirstChild("ChestModels") or o
				for _, an in _ip(am:GetDescendants()) do
					if an:IsA("BasePart") and an.Name:find("Chest") and not an:GetAttribute("_ChestTagged") then
						local d = (aj.Position - an.Position).Magnitude
						if d < al then
							al = d
							ak = an
						end
					end
				end
				if ak then
					BF.TweenTo(ak.CFrame)
					af(aj, ak, 0)
					af(aj, ak, 1)
					_pc(function()
						ak:SetAttribute("_ChestTagged", _T)
					end)
				elseif S.AutoChestHop then
					ai.ServerHop(S.HopToMode or "Random")
				end
			end
			function ai.StepBerryFarm()
				local aj = BF.getRoot()
				if not aj then
					return
				end
				local ak = nil
				for _, al in _ip(o:GetDescendants()) do
					if al:IsA("Model") and (al.Name == "BerryBush" or al.Name:find("Berry")) then
						for _, am in _ip(al:GetDescendants()) do
							if am:IsA("ProximityPrompt") or am:IsA("ClickDetector") or am:IsA("TouchTransmitter") then
								ak = al
								break
							end
						end
						if ak then
							break
						end
					end
				end
				if ak then
					local bp = ak:FindFirstChildWhichIsA("BasePart")
					if bp then
						BF.TweenTo(bp.CFrame * _cf(0, 3, 0))
						local pp = ak:FindFirstChildWhichIsA("ProximityPrompt", _T)
						if pp then
							ae(pp, 0)
						end
						local cd = ak:FindFirstChildWhichIsA("ClickDetector", _T)
						if cd then
							ad(cd)
						end
					end
				elseif S.AutoBerryHop then
					ai.ServerHop(S.HopToMode or "Random")
				end
			end
			function ai.StepMagnetTokens()
				local aj = BF.getRoot()
				if not aj then
					return
				end
				for _, v in _ip(o:GetDescendants()) do
					if v:IsA("BasePart") and (v.Name:find("MagnetToken") or v.Name:find("MagnetEvent")) then
						BF.TweenTo(v.CFrame)
						af(aj, v, 0)
						af(aj, v, 1)
						break
					end
				end
			end
		end
		do
			local aj = _cf(-9495.6806640625, 453.58624267578125, 5977.3486328125)
			local ak = _cf(-8932.322265625, 146.83154296875, 6062.55078125)
			local al = _cf(-1943.676513671875, 251.50956726074219, -12337.880859375)
			local am = _cf(448.46756, 199.356781, -441.389252)
			local an = _cf(-5071.541015625, 314.5412902832, -3151.1098632812)
			function ai.StepBoneFarm()
				local ao = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
				local ap = BF.GetConnectionEnemies(ao)
				if ap then
					local mr = ap:FindFirstChild("HumanoidRootPart")
					if mr then
						BF.BringMobs(ao, mr.CFrame)
					end
					BF.EquipWeapon()
					BF.HoldOrbit(ap)
				else
					BF.TweenTo(aj)
				end
				if S.AutoRandomBone then
					local aq = aa(X("Bones", "Check"), 0)
					if aq >= 50 then
						X("Bones", "Buy", 1, 1)
					end
				end
			end
			function ai.StepSoulReaper()
				local ao = BF.GetConnectionEnemies("Soul Reaper")
				if ao then
					BF.EquipWeapon()
					BF.HoldOrbit(ao)
					return
				end
				if BF.GetBP("Hallow Essence") then
					BF.EquipWeapon("Hallow Essence")
					BF.TweenTo(ak)
					local ap = BF.getRoot()
					local aq = o:FindFirstChild("Map")
					local hc = aq and aq:FindFirstChild("Haunted Castle")
					local ar = hc and hc:FindFirstChild("Summoner")
					if ap and ar and ar:IsA("BasePart") then
						af(ap, ar, 0)
					end
				else
					ai.StepBoneFarm()
				end
			end
			function ai.GetCakeStatusText()
				local ao = X("CakePrinceSpawner")
				local s = Z(ao)
				local ap = _tn(s:match("%d+"))
				if ap then
					return _sf("Cake Prince: %d left", _mx(0, 500 - ap))
				end
				if BF.GetConnectionEnemies("Cake Prince") then
					return "Cake Prince: Spawned"
				end
				if BF.GetConnectionEnemies("Dough King") then
					return "Dough King: Spawned"
				end
				return "Cake Prince: Ready"
			end
			function ai.StepCakeFarm()
				local ao = BF.GetConnectionEnemies("Dough King")
				if S.AutoDoughKing and ao then
					BF.EquipWeapon()
					BF.HoldOrbit(ao)
					return
				end
				local ap = BF.GetConnectionEnemies("Cake Prince")
				if (S.AutoCakePrince or S.AutoDoughKing) and ap then
					BF.EquipWeapon()
					BF.HoldOrbit(ap)
					return
				end
				local aq = o:FindFirstChild("Map")
				local cl = aq and aq:FindFirstChild("CakeLoaf")
				local ar = cl and cl:FindFirstChild("BigMirror")
				if ar and ar:FindFirstChild("Other") and ar.Other.Transparency == 0 then
					BF.TweenTo(ar.Other.CFrame)
					return
				end
				if S.AutoSummonCakePrince then
					X("CakePrinceSpawner", _T)
				end
				local as = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }
				local at = BF.GetConnectionEnemies(as)
				if at then
					local mr = at:FindFirstChild("HumanoidRootPart")
					if mr then
						BF.BringMobs(as, mr.CFrame)
					end
					BF.EquipWeapon()
					BF.HoldOrbit(at)
				else
					BF.TweenTo(al)
				end
			end
			function ai.StepRipIndra()
				local ao = BF.GetConnectionEnemies({ "rip_indra True Form", "rip_indra" })
				if ao then
					BF.EquipWeapon()
					BF.HoldOrbit(ao)
					return
				end
				if S.AutoLightHakiButtons then
					local ap = o:FindFirstChild("Map")
					local aq = ap and ap:FindFirstChild("Boat Castle")
					local ar = aq and aq:FindFirstChild("Summoner")
					local cb = ar and ar:FindFirstChild("CircleButtons")
					if cb then
						for _, as in _ip(cb:GetChildren()) do
							local at = as:FindFirstChild("Part")
							if at and at.BrickColor ~= BrickColor.new("Lime green") then
								BF.TweenTo(at.CFrame)
								local au = BF.getRoot()
								if au then
									af(au, at, 0)
								end
							end
						end
					end
				end
				if BF.GetBP("God's Chalice") then
					BF.EquipWeapon("God's Chalice")
					BF.TweenTo(_cf(-5560.41, 314.12, -2663.65))
				end
			end
			function ai.StepEliteHunter()
				local ao = { "Diablo", "Deandre", "Urban" }
				local ap = BF.GetConnectionEnemies(ao)
				if ap then
					BF.EquipWeapon()
					BF.HoldOrbit(ap)
					return
				end
				local aq, ar = BF.CheckQuestVisible()
				if not aq or (not ar:find("Diablo") and not ar:find("Deandre") and not ar:find("Urban")) then
					local as = Z(X("EliteHunter"))
					if as:find("Diablo") or as:find("Deandre") or as:find("Urban") then
						BF.TweenTo(an)
					end
				end
			end
			function ai.StepFactory()
				local ao = BF.GetConnectionEnemies("Core")
				if ao then
					BF.EquipWeapon()
					BF.HoldOrbit(ao)
				else
					BF.TweenTo(am)
				end
			end
			function ai.StepPirateRaid()
				local ao = { "Galley Pirate", "Galley Captain", "Pirate Millionaire", "Pistol Billionaire" }
				local ap = BF.GetConnectionEnemies(ao)
				if ap then
					BF.EquipWeapon()
					BF.HoldOrbit(ap)
				else
					BF.TweenTo(an)
				end
			end
			function ai.StepTyrant()
				local ao = BF.GetConnectionEnemies("Tyrant of the Skies")
				if ao then
					BF.EquipWeapon()
					BF.HoldOrbit(ao)
				else
					BF.TweenTo(_cf(-16700, 120, 1480))
				end
			end
		end
		do
			function ai.StepBartilo()
				if BF.GetLevel() < 850 then
					return
				end
				local aj = aa(X("BartiloQuestProgress", "Bartilo"), -1)
				if aj == 0 then
					local ak, al = BF.CheckQuestVisible()
					if not ak or not al:find("Swan Pirate") then
						local am = _cf(-461.533203, 72.3478546, 300.311096)
						if BF.GetDistance(am) > 5 then
							BF.TweenTo(am)
						else
							X("StartQuest", "BartiloQuest", 1)
						end
					else
						local sp = BF.GetConnectionEnemies("Swan Pirate")
						if sp then
							BF.EquipWeapon()
							BF.HoldOrbit(sp)
						else
							BF.TweenTo(_cf(970.369446, 142.653198, 1217.3667))
						end
					end
				elseif aj == 1 then
					local ak = BF.GetConnectionEnemies("Jeremy")
					if ak then
						BF.EquipWeapon()
						BF.HoldOrbit(ak)
					else
						BF.TweenTo(_cf(2158.97412, 449.056244, 705.411682))
					end
				elseif aj == 2 then
					local ak = BF.getRoot()
					local al = o:FindFirstChild("Map")
					local am = al and al:FindFirstChild("Colosseum")
					local an = am and am:FindFirstChild("BartiloPlates")
					if an and ak then
						for i = 1, 8 do
							local p = an:FindFirstChild("Plate" .. i)
							if p and p:IsA("BasePart") then
								BF.TweenTo(p.CFrame)
								af(ak, p, 0)
							end
						end
					else
						BF.TweenTo(_cf(-1830.83972, 10.5578213, 1680.60229))
					end
				end
			end
			function ai.StepSanguineArt()
				if BF.GetBP("Sanguine Art") then
					return
				end
				local aj = BF.GetMaterialCount("Vampire Fang")
				local ak = BF.GetMaterialCount("Demonic Wisp")
				local al = BF.GetMaterialCount("Dark Fragment")
				local am = BF.GetMaterialCount("Leviathan Heart")
				if aj < 20 then
					local v = BF.GetConnectionEnemies("Vampire")
					if v then
						BF.EquipWeapon()
						BF.HoldOrbit(v)
					else
						BF.TweenTo(_cf(-6041.2925, 6.4027, -1304.6333))
					end
				elseif ak < 20 then
					local d = BF.GetConnectionEnemies("Demonic Soul")
					if d then
						BF.EquipWeapon()
						BF.HoldOrbit(d)
					else
						BF.TweenTo(_cf(-9495.6806, 453.5862, 5977.3486))
					end
				elseif al < 2 then
					local db = BF.GetConnectionEnemies("Darkbeard")
					if db then
						BF.EquipWeapon()
						BF.HoldOrbit(db)
					else
						BF.TweenTo(_cf(3798.4575, 13.8266, -3399.8066))
					end
				elseif am >= 1 then
					X("BuySanguineArt")
				end
			end
			function ai.StepYama()
				local aj = o:FindFirstChild("Map")
				local wf = aj and aj:FindFirstChild("Waterfall")
				local im = wf and wf:FindFirstChild("IslandModel")
				local ak = im and im:FindFirstChild("Meshes/bambootree", _T)
				if ak and ak:IsA("BasePart") then
					BF.TweenTo(ak.CFrame * _cf(4, 0, 0))
					local cd = ak:FindFirstChildWhichIsA("ClickDetector", _T)
					if cd then
						ad(cd)
					end
				end
			end
			function ai.StepTushita()
				local aj = BF.GetConnectionEnemies("Longma")
				if aj then
					BF.EquipWeapon()
					BF.HoldOrbit(aj)
				else
					BF.TweenTo(_cf(-10238.87, 389.79, -9549.79))
				end
			end
			function ai.StepCDK()
				local aj = Z(X("CDKQuest", "OpenDoor"))
				if aj ~= "opened" then
					X("CDKQuest", "OpenDoor", _T)
				end
				local ak = ab(X("CDKQuest", "Progress"))
				local al = o:FindFirstChild("Map")
				if ak.Finished then
					return
				end
				if _tn(ak.Good) and _tn(ak.Good) < 3 then
					local hd = al and al:FindFirstChild("HeavenlyDimension")
					if hd then
						for _, am in _ip(hd:GetDescendants()) do
							if am:IsA("ProximityPrompt") then
								local p = am.Parent
								if p and p:IsA("BasePart") then
									BF.TweenTo(p.CFrame)
								end
								ae(am, 0)
							end
						end
					else
						X("CDKQuest", "StartTrial", "Good")
					end
				else
					local am = al and al:FindFirstChild("HellDimension")
					if am then
						for _, an in _ip(am:GetDescendants()) do
							if an:IsA("ProximityPrompt") then
								local p = an.Parent
								if p and p:IsA("BasePart") then
									BF.TweenTo(p.CFrame)
								end
								ae(an, 0)
							end
						end
					else
						X("CDKQuest", "StartTrial", "Evil")
					end
				end
			end
			function ai.StepSkullGuitar()
				local aj = o:FindFirstChild("Map")
				local hc = aj and aj:FindFirstChild("Haunted Castle")
				if hc then
					for i = 1, 3 do
						local pl = hc:FindFirstChild("Placard" .. i)
						if pl then
							local ak = pl:FindFirstChild("Right")
							if ak and ak:IsA("BasePart") and ak.BrickColor ~= BrickColor.new("Pearl") then
								local cd = ak:FindFirstChildWhichIsA("ClickDetector")
								if cd then
									ad(cd)
								end
							end
						end
					end
				end
				BF.TweenTo(_cf(-8761.3154296875, 164.85829162598, 6161.1567382813))
				X("gravestoneEvent", 1)
				X("soulGuitarBuy", _T)
			end
			function ai.StepRengoku()
				if BF.GetBP("Hidden Key") then
					BF.EquipWeapon("Hidden Key")
					BF.TweenTo(_cf(6571.1201171875, 299.23028564453, -6967.841796875))
					return
				end
				local aj = BF.GetConnectionEnemies("Awakened Ice Admiral")
				if aj then
					BF.EquipWeapon()
					BF.HoldOrbit(aj)
				else
					BF.TweenTo(_cf(5439.716796875, 84.420944213867, -6715.1635742188))
				end
			end
			function ai.StepSwordQuests()
				if S.AutoSaber then
					ai.StepBossFarm("Saber Expert")
				end
				if S.AutoPole then
					ai.StepBossFarm("Thunder God")
				end
				if S.AutoWardenSword then
					ai.StepBossFarm("Chief Warden")
				end
				if S.AutoSawSword then
					ai.StepBossFarm("The Saw")
				end
				if S.AutoCavender then
					ai.StepBossFarm("Beautiful Pirate")
				end
				if S.AutoTwinHooks then
					ai.StepBossFarm("Captain Elephant")
				end
				if S.AutoBuddySword then
					ai.StepBossFarm("Cake Queen")
				end
				if S.AutoSwanGlasses then
					ai.StepBossFarm("Don Swan")
				end
				if S.AutoSwanCoat then
					ai.StepBossFarm("Swan")
				end
				if S.AutoDarkbeard then
					ai.StepBossFarm("Darkbeard")
				end
				if S.AutoYama then
					ai.StepYama()
				end
				if S.AutoTushita then
					ai.StepTushita()
				end
				if S.AutoTTK then
					X("MysteriousMan", "2")
				end
				if S.AutoBuyLegendarySword then
					for i = 1, 3 do
						local r = X("LegendarySwordDealer", _ts(i))
						if r then
							for _, sw in _ip({ "Shisui", "Saddi", "Wando" }) do
								X("LegendarySwordDealer", "Buy", sw)
							end
						end
					end
				end
				if S.AutoRainbowHaki then
					X("HornedMan", "Bet")
				end
			end
			function ai.StepFightingStyleProgression()
				if S.AutoSuperhuman then
					X("BuySuperhuman")
				end
				if S.AutoDeathStep then
					X("BuyDeathStep")
				end
				if S.AutoSharkmanKarate then
					X("BuySharkmanKarate")
				end
				if S.AutoElectricClaw then
					X("BuyElectricClaw")
				end
				if S.AutoDragonTalon then
					X("BuyDragonTalon")
				end
				if S.AutoGodhuman then
					X("BuyGodhuman")
				end
				if S.AutoSanguineArt then
					ai.StepSanguineArt()
				end
			end
		end
		do
			local aj = _cf(5433, 150, 290)
			local ak = _cf(-16927.451, 9.086, 433.864)
			function ai.StepSeaEvents()
				if S.AutoBuyBoat then
					if BF.GetDistance(ak) > 15 then
						BF.TweenTo(ak)
					else
						X("BuyBoat", S.SelectedBoat or "Guardian")
					end
				end
				if S.AutoSeaBeast then
					local sb = o:FindFirstChild("SeaBeasts")
					local al = sb and (sb:FindFirstChild("SeaBeast1") or sb:GetChildren()[1])
					if al then
						local am = al:FindFirstChild("HumanoidRootPart") or al:FindFirstChildWhichIsA("BasePart")
						if am then
							BF.EquipWeapon()
							BF.TweenTo(am.CFrame * _cf(0, 45, 0))
							BF.Useskills({ "Z", "X", "C", "V" })
						end
					end
				end
				local al = {}
				if S.AutoTerrorShark then
					_tin(al, "Terrorshark")
				end
				if S.AutoPiranha then
					_tin(al, "Piranha")
				end
				if S.AutoHauntedCrew then
					_tin(al, "Haunted Crew Member")
				end
				if S.AutoFishCrew then
					_tin(al, "Fish Crew Member")
				end
				if #al > 0 then
					local am = BF.GetConnectionEnemies(al)
					if am then
						BF.EquipWeapon()
						BF.HoldOrbit(am)
						return
					end
				end
				local am = o:FindFirstChild("Boats")
				if am then
					local an = {}
					if S.AutoFishBoat then
						_tin(an, "FishBoat")
					end
					if S.AutoPirateBrigade then
						_tin(an, "PirateBrigade")
					end
					if S.AutoPirateGrandBrigade then
						_tin(an, "PirateGrandBrigade")
					end
					for _, ao in _ip(an) do
						local b = am:FindFirstChild(ao)
						if b then
							local bp = b:FindFirstChildWhichIsA("BasePart")
							if bp then
								BF.EquipWeapon()
								BF.TweenTo(bp.CFrame * _cf(0, 35, 0))
								BF.Useskills({ "Z", "X", "C" })
								return
							end
						end
					end
				end
				if S.AutoDriveHydra then
					BF.TweenTo(aj)
				end
				if S.AutoFrozenDimension then
					local wo = o:FindFirstChild("_WorldOrigin")
					local an = wo and wo:FindFirstChild("Locations")
					local fd = an and an:FindFirstChild("Frozen Dimension")
					if fd then
						BF.TweenTo(BF.ConvertCFrame(fd) * _cf(0, 50, 0))
					end
					local ao = o:FindFirstChild("Map")
					if ao and ao:FindFirstChild("LeviathanGate") then
						X("InfoLeviathan", "1")
						X("InfoLeviathan", "2")
					end
				end
			end
			function ai.StepKitsune()
				local wo = o:FindFirstChild("_WorldOrigin")
				local al = wo and wo:FindFirstChild("Locations")
				local ki = al and al:FindFirstChild("Kitsune Island", _T)
				local am = o:FindFirstChild("Map")
				local an = am and am:FindFirstChild("KitsuneIsland")
				if S.AutoCollectEmber then
					local ao = o:FindFirstChild("EmberTemplate")
					local ap = ao and ao:FindFirstChild("Part")
					if ap then
						BF.TweenTo(ap.CFrame)
						local aq = BF.getRoot()
						if aq then
							af(aq, ap, 0)
						end
					end
				end
				if S.AutoTradeEmber and (ki or an) then
					local ao = U("RE/TouchKitsuneStatue")
					if ao then
						W(ao)
					end
					local ap = U("RF/KitsuneStatuePray")
					if ap then
						V(ap)
					end
				end
				if S.AutoKitsuneIsland and (ki or an) then
					BF.TweenTo(BF.ConvertCFrame(an or ki) * _cf(0, 40, 0))
				end
			end
		end
		do
			function ai.GetMoonText()
				local aj = F:FindFirstChildOfClass("Sky")
				local ak = aj and _ts(aj.MoonTextureId) or ""
				for id, al in _pr(ah.MoonAssets) do
					if ak:find(id, 1, _T) then
						return al
					end
				end
				return "Moon : 0 / 8"
			end
			function ai.StepMirageAndRace()
				local wo = o:FindFirstChild("_WorldOrigin")
				local aj = wo and wo:FindFirstChild("Locations")
				local ak = o:FindFirstChild("Map")
				local al = ak and ak:FindFirstChild("MysticIsland")
				local am = aj and aj:FindFirstChild("Mirage Island", _T)
				if S.AutoTeleportMirage and (al or am) then
					local an = al and al:FindFirstChild("Center")
					BF.TweenTo(BF.ConvertCFrame(an or al or am) * _cf(0, 350, 0))
				end
				if S.AutoMirageChest and al then
					for _, v in _ip(al:GetDescendants()) do
						if v:IsA("BasePart") and v.Name:find("Chest") then
							BF.TweenTo(v.CFrame)
							local an = BF.getRoot()
							if an then
								af(an, v, 0)
							end
							break
						end
					end
				end
				if S.AutoLookMoon then
					local an = F:GetMoonDirection()
					local ao = o.CurrentCamera
					local ap = BF.getRoot()
					if ao then
						ao.CFrame = _cf(ao.CFrame.Position, ao.CFrame.Position + an)
					end
					if ap then
						ap.CFrame = _cf(ap.Position, ap.Position + an)
					end
					Y("ActivateAbility")
				end
				if S.AutoPullLever then
					local an = ak and ak:FindFirstChild("Temple of Time")
					local ao = an and an:FindFirstChild("Lever", _T)
					if ao then
						BF.TweenTo(BF.ConvertCFrame(ao))
						local pp = ao:FindFirstChildWhichIsA("ProximityPrompt", _T)
						if pp then
							ae(pp, 0)
						end
					else
						X("RaceV4Progress", "Begin")
						X("RaceV4Progress", "Check")
						X("RaceV4Progress", "Teleport")
					end
				end
				if S.AutoRaceV2 then
					for _, an in _ip({ "Flower1", "Flower2", "Flower3" }) do
						local fl = o:FindFirstChild(an, _T)
						if fl and fl:IsA("BasePart") then
							BF.TweenTo(fl.CFrame)
							local ao = BF.getRoot()
							if ao then
								af(ao, fl, 0)
							end
							break
						end
					end
				end
				if S.AutoV3 then
					Y("ActivateAbility")
				end
				if S.AutoV4 then
					local ch = BF.getChar()
					local re = ch and ch:FindFirstChild("RaceEnergy")
					local rt = ch and ch:FindFirstChild("RaceTransformed")
					if re and re:IsA("NumberValue") and re.Value >= 1 and rt and not rt.Value then
						Y("ActivateAbility")
					end
				end
				if S.AutoCompleteTrials then
					local an = BF.GetRace()
					if an == "Mink" and ak and ak:FindFirstChild("MinkTrial") then
						local ao = ak.MinkTrial:FindFirstChild("Ceiling")
						if ao then
							BF.TweenTo(ao.CFrame)
						end
					elseif an == "Skypiea" and ak and ak:FindFirstChild("SkyTrial") then
						local ao = ak.SkyTrial:FindFirstChild("Model")
						local ap = ao and ao:FindFirstChild("FinishPart")
						if ap then
							BF.TweenTo(ap.CFrame)
						end
					elseif an == "Cyborg" and ak and ak:FindFirstChild("CyborgTrial") then
						local fl = ak.CyborgTrial:FindFirstChild("Floor")
						if fl then
							BF.TweenTo(fl.CFrame * _cf(0, 80, 0))
						end
					elseif an == "Fishman" then
						local sb = o:FindFirstChild("SeaBeasts")
						local b = sb and (sb:FindFirstChild("SeaBeast1") or sb:GetChildren()[1])
						if b then
							BF.EquipWeapon()
							BF.TweenTo(BF.ConvertCFrame(b) * _cf(0, 35, 0))
						end
					elseif an == "Human" or an == "Ghoul" then
						local ao = BF.GetConnectionEnemies({ "Ancient Vampire", "Ancient Zombie" })
						if ao then
							BF.EquipWeapon()
							BF.HoldOrbit(ao)
						end
					end
				end
				if S.AutoKillTrialPlayers then
					local an = BF.FindClosestPlayer(nil)
					if an and BF.GetDistance(BF.ConvertCFrame(an)) < 800 then
						BF.EquipWeapon()
						BF.HoldOrbit(an)
						BF.DoFastAttack(_T)
					end
				end
				if S.AutoTrainRaceV4 then
					X("UpgradeRace", "Buy")
				end
			end
		end
		do
			local aj = _cf(5814.42724609375, 1208.3267822265625, 884.57855224609375)
			local ak = _cf(5661.89014, 1211.31909, 864.836731)
			function ai.StepPrehistoric()
				local al = o:FindFirstChild("Map")
				local ph = al and al:FindFirstChild("PrehistoricIsland")
				local wo = o:FindFirstChild("_WorldOrigin")
				local am = wo and wo:FindFirstChild("Locations")
				local an = am and am:FindFirstChild("Prehistoric Island")
				if S.AutoCraftVolcanic then
					local ao = U("RF/Craft")
					if ao then
						V(ao, "PossibleHardcode", "Volcanic Magnet")
					end
				end
				if S.PrehisSkills and ph then
					for _, ao in _ip(ph:GetDescendants()) do
						if ao:IsA("BasePart") and ao.Name:lower():find("lava") then
							_pc(function()
								ao:Destroy()
							end)
						elseif ao:IsA("TouchTransmitter") and ao.Parent and ao.Parent.Name:lower():find("lava") then
							_pc(function()
								ao:Destroy()
							end)
						end
					end
				end
				if S.AutoFindPrehistoric and (ph or an) then
					BF.TweenTo(BF.ConvertCFrame(ph or an) * _cf(0, 50, 0))
				end
				if S.AutoCollectDragonEggs and ph then
					local ao = ph:FindFirstChild("Core")
					local ap = ao and ao:FindFirstChild("SpawnedDragonEggs")
					if ap then
						local aq = ap:FindFirstChild("Dragon Egg")
							or ap:FindFirstChild("OyjldeNll")
							or ap:GetChildren()[1]
						if aq then
							local ar = aq:FindFirstChild("Molten") or aq:FindFirstChildWhichIsA("BasePart")
							if ar then
								BF.TweenTo(ar.CFrame)
								local pp = ar:FindFirstChildWhichIsA("ProximityPrompt")
								if pp then
									ae(pp, 30)
								end
							end
						end
					end
				end
				if S.AutoCollectDinoBones and ph then
					local ao = ph:FindFirstChild("DinoBone", _T)
					if ao then
						BF.TweenTo(BF.ConvertCFrame(ao))
						local pp = ao:FindFirstChildWhichIsA("ProximityPrompt", _T)
						if pp then
							ae(pp, 0)
						end
					end
				end
				if S.AutoStartPrehistoric and ph then
					local ao = BF.GetConnectionEnemies("Lava Golem")
					if ao then
						BF.EquipWeapon()
						BF.HoldOrbit(ao)
					end
				end
				if S.AutoDojoTrainer then
					if BF.GetDistance(aj) > 25 then
						BF.TweenTo(aj)
					end
				end
				if S.AutoDragonHunter then
					local dh = U("RF/DragonHunter")
					if dh then
						V(dh, { Context = "RequestQuest" })
						V(dh, { Context = "ClaimQuest" })
					end
				end
				if S.AutoTrainDracoV4 then
					if BF.GetDistance(aj) >= 300 then
						BF.TweenTo(aj)
					else
						local iq = U("RF/InteractDragonQuest")
						if iq then
							V(iq, { NPC = "Dragon Wizard", Command = "Upgrade" })
						end
					end
					if ph then
						local ao = ph:FindFirstChild("TrialTeleport", _T)
						if ao then
							BF.TweenTo(BF.ConvertCFrame(ao))
						end
					end
				end
				if S.AutoUpgradeTalonUzoth then
					if BF.GetDistance(ak) > 25 then
						BF.TweenTo(ak)
					else
						local iq = U("RF/InteractDragonQuest")
						if iq then
							V(iq, { NPC = "Uzoth", Command = "Upgrade" })
						end
					end
				end
			end
		end
		do
			function ai.StepRaidsAndFruits()
				if S.AutoBuyChipBeli then
					if not BF.GetBP("Special Microchip") then
						X("RaidsNpc", "Select", S.SelectChip or "Flame")
					end
				elseif S.AutoBuyChipFruit then
					if not BF.GetBP("Special Microchip") then
						local aj = ab(X("GetFruits"))
						for _, f in _ip(aj) do
							if type(f) == "table" and f.Name and aa(f.Price, 99999999) < 1000000 then
								X("LoadFruit", _ts(f.Name))
								X("RaidsNpc", "Select", S.SelectChip or "Flame")
								break
							end
						end
					end
				end
				if S.AutoStartRaid and BF.GetBP("Special Microchip") then
					local aj = o:FindFirstChild("Map")
					local cd = nil
					if S.Sea == 2 then
						local ci = aj and aj:FindFirstChild("CircleIsland")
						local rs = ci and ci:FindFirstChild("RaidSummon")
						cd = rs and rs:FindFirstChildWhichIsA("ClickDetector", _T)
					elseif S.Sea == 3 then
						local bc = aj and aj:FindFirstChild("Boat Castle")
						local rs = bc and bc:FindFirstChild("RaidSummon2")
						cd = rs and rs:FindFirstChildWhichIsA("ClickDetector", _T)
					end
					if cd then
						ad(cd)
					end
				end
				if S.AutoRaidKillAura then
					local aj = o:FindFirstChild("Enemies")
					if aj then
						for _, ak in _ip(aj:GetChildren()) do
							if BF.IsAlive(ak) then
								local mh = ak:FindFirstChildOfClass("Humanoid")
								if mh then
									mh.Health = 0
								end
							end
						end
					end
				end
				if S.AutoAwakener then
					X("Awakener", "Check")
					X("Awakener", "Awaken")
				end
				if S.AutoBuyOrderChip then
					X("BlackbeardReward", "Microchip", "2")
				end
				if S.AutoStartLawRaid then
					local aj = BF.GetConnectionEnemies("Order")
					if aj then
						BF.EquipWeapon()
						BF.HoldOrbit(aj)
					end
				end
				if S.AutoFarmDungeon then
					local aj = o:FindFirstChild("Map")
					local ak = aj and aj:FindFirstChild("Dungeon")
					if ak then
						local al = BF.getRoot()
						for _, am in _ip(ak:GetChildren()) do
							local et = am:FindFirstChild("ExitTeleporter")
							local er = et and et:FindFirstChild("Root")
							if er and al and (al.Position - er.Position).Magnitude < 1500 then
								BF.TweenTo(er.CFrame * _cf(0, 3, 0))
								break
							end
						end
					end
					ai.StepNearFarm()
				end
				if S.AutoRandomFruit then
					X("Cousin", "Buy")
				end
				if S.AutoStoreFruit then
					local ch = BF.getChar()
					local bp = I and I:FindFirstChild("Backpack")
					for _, aj in _ip({ ch, bp }) do
						if aj then
							for _, ak in _ip(aj:GetChildren()) do
								if ak:IsA("Tool") and ak.Name:find("Fruit") then
									local al = ak:GetAttribute("OriginalName") or ak.Name:gsub(" Fruit", "")
									X("StoreFruit", al, ak)
								end
							end
						end
					end
				end
				if S.AutoCollectFruit then
					for _, v in _ip(o:GetChildren()) do
						if v:IsA("Tool") or (v:IsA("Model") and v.Name:find("Fruit")) then
							local aj = v:FindFirstChild("Handle") or v:FindFirstChildWhichIsA("BasePart")
							if aj then
								BF.TweenTo(aj.CFrame)
								break
							end
						end
					end
				end
				if S.AutoBuyFruitSniper and S.SelectFruit then
					local aj = ab(X("GetFruits"))
					for _, f in _ip(aj) do
						if type(f) == "table" and f.Name == S.SelectFruit and f.OnSale then
							X("PurchaseRawFruit", S.SelectFruit, _F)
							break
						end
					end
				end
			end
		end
		do
			function ai.StepFishing()
				local aj = U("RF/JobsRemoteFunction")
				local ak = U("RF/Craft")
				if S.AutoBuyBait and ak and S.SelectedBait then
					V(ak, "Craft", S.SelectedBait, {})
				end
				if S.AutoSellFish and aj then
					V(aj, "FishingNPC", "SellFish")
				end
				if S.AutoFishingQuest and aj then
					V(aj, "FishingNPC", "Angler", "AskQuest")
					V(aj, "FishingNPC", "FinishQuest")
				end
				if S.AutoFish then
					BF.EquipWeapon(S.SelectedRod or "Fishing Rod")
					local fr = u:FindFirstChild("FishReplicated")
					local al = fr and fr:FindFirstChild("FishingRequest")
					if al then
						V(al, "Cast", 1)
						V(al, "Reel")
					end
				end
			end
			function ai.StepAutoStats()
				if not S.AutoStats then
					return
				end
				local aj = I and I:FindFirstChild("Data")
				local ak = aj and aj:FindFirstChild("Points")
				if not ak or aa(ak.Value, 0) <= 0 then
					return
				end
				local al = _mn(S.StatPointsPerTick or 3, aa(ak.Value, 0))
				for am, an in _pr(S.StatTargets) do
					if an then
						X("AddPoint", am, al)
					end
				end
			end
			function ai.StepMovementAndCombat()
				local ch = BF.getChar()
				local aj = BF.getRoot(ch)
				local ak = BF.getHum(ch)
				if ch and ak then
					if S.WalkSpeedEnabled then
						ak.WalkSpeed = S.WalkSpeed or 35
					end
					if S.NoClip or S.BodyClip then
						for _, p in _ip(ch:GetDescendants()) do
							if p:IsA("BasePart") and p.CanCollide then
								p.CanCollide = _F
							end
						end
					end
					if S.InfEnergy then
						local en = ch:FindFirstChild("Energy")
						if en and en:IsA("NumberValue") then
							en.Value = en.MaxValue
						end
					end
					if S.InfGeppo then
						local al = ch:FindFirstChild("GeppoCount")
						if al and al:IsA("NumberValue") then
							al.Value = 0
						end
					end
				end
				if S.AimbotCamera then
					local al = BF.FindClosestPlayer(S.SelectTargetPlayer ~= "" and S.SelectTargetPlayer or nil)
					local am = al and al:FindFirstChild("HumanoidRootPart")
					local an = o.CurrentCamera
					if am and an then
						an.CFrame = _cf(an.CFrame.Position, am.Position)
					end
				end
				if S.AutoKen then
					local al = I and I:GetAttribute("KenDodgesLeft")
					if al == nil or aa(al, 1) > 0 then
						Y("Ken", _T)
					end
				end
				if S.AutoEnablePvP then
					X("EnablePvp")
				end
				if S.AutoAcceptAlly then
					for _, al in _ip(l:GetPlayers()) do
						if al ~= I then
							X("AcceptAlly", al.Name)
						end
					end
				end
				if S.AutoPlayerQuest then
					X("PlayerHunter")
				end
				if S.AutoKillPlayerQuest then
					local al, am = BF.CheckQuestVisible()
					if al then
						for _, an in _ip(l:GetPlayers()) do
							if an ~= I and am:find(an.Name, 1, _T) and BF.IsAlive(an.Character) then
								BF.EquipWeapon()
								BF.HoldOrbit(an.Character)
								BF.DoFastAttack(_T)
								break
							end
						end
					end
				end
				if S.WalkWater then
					local al = o:FindFirstChild("Map")
					local wb = al and al:FindFirstChild("WaterBase-Plane")
					if wb and wb:IsA("BasePart") then
						wb.Size = _vn(1000, 112, 1000)
					end
				end
				if S.NoClipShip and aj and aj.Parent then
					local al = o:FindFirstChild("Boats")
					if al then
						for _, b in _ip(al:GetChildren()) do
							for _, p in _ip(b:GetDescendants()) do
								if p:IsA("BasePart") then
									p.CanCollide = _F
								end
							end
						end
					end
				end
				if S.AntiAdmin then
					for _, al in _ip(l:GetPlayers()) do
						for _, am in _ip(ah.Admins) do
							if al.Name:lower() == am:lower() then
								ai.ServerHop(S.HopToMode or "Low Players")
								return
							end
						end
					end
				end
				if S.HopAfterTime then
					local al = os.clock() - (S.HopTimerStartedAt or os.clock())
					if al >= (S.HopTimerMinutes or 30) * 60 then
						S.HopTimerStartedAt = os.clock()
						ai.ServerHop(S.HopToMode or "Low Players")
					end
				end
			end
			function ai.RestoreMovement()
				local aj = BF.getHum()
				if aj then
					aj.WalkSpeed = S.Saved.WalkSpeed or 16
				end
				BF.StopTween()
				local ak = o.CurrentCamera
				if ak and aj and S.SpectatingPlayer then
					ak.CameraSubject = aj
					S.SpectatingPlayer = _F
				end
				local al = o:FindFirstChild("Map")
				local wb = al and al:FindFirstChild("WaterBase-Plane")
				if wb and wb:IsA("BasePart") then
					wb.Size = _vn(1000, 80, 1000)
				end
			end
			function ai.ApplyGraphics(aj)
				if aj == "FullBright" then
					if S.FullBright then
						F.Brightness = 2
						F.ClockTime = 14
						F.FogEnd = 1e6
						F.GlobalShadows = _F
						F.Ambient = _cr(255, 255, 255)
					else
						F.Brightness = S.Saved.Brightness
						F.ClockTime = S.Saved.ClockTime
						F.FogEnd = S.Saved.FogEnd
						F.Ambient = S.Saved.Ambient
					end
				elseif aj == "RemoveSkyFog" and S.RemoveSkyFog then
					F.FogEnd = 1e6
				end
			end
			function ai.ClearESP()
				if S.ESPFolder then
					_pc(function()
						S.ESPFolder:Destroy()
					end)
					S.ESPFolder = nil
				end
			end
			local function aj()
				if not S.ESPFolder or not S.ESPFolder.Parent then
					local pg = I and I:FindFirstChild("PlayerGui")
					local f = _iw("Folder")
					f.Name = "_KH_BF_ESP"
					f.Parent = pg or o
					S.ESPFolder = f
				end
				return S.ESPFolder
			end
			local function ak(al, am, an, ao)
				if not am or not am:IsA("BasePart") then
					return
				end
				local bb = _iw("BillboardGui")
				bb.Adornee = am
				bb.Size = _uo(180, 32)
				bb.AlwaysOnTop = _T
				bb.StudsOffset = _vn(0, 3, 0)
				local ap = _iw("TextLabel")
				ap.Size = _us(1, 1)
				ap.BackgroundTransparency = 1
				ap.TextColor3 = ao or _cr(255, 255, 255)
				ap.TextStrokeTransparency = 0.25
				ap.Font = Enum.Font.GothamBold
				ap.TextSize = 12
				ap.Text = an
				ap.Parent = bb
				bb.Parent = al
			end
			function ai.StepESP()
				local al = S.ESP_Player
					or S.ESP_Fruit
					or S.ESP_Chest
					or S.ESP_Berry
					or S.ESP_Island
					or S.ESP_Mirage
					or S.ESP_MirageGear
					or S.ESP_Flower
					or S.ESP_EventIsland
					or S.ESP_LegendarySword
					or S.ESP_HakiColor
					or S.ESP_AdvancedDealer
				if not al then
					ai.ClearESP()
					return
				end
				local am = aj()
				for _, c in _ip(am:GetChildren()) do
					c:Destroy()
				end
				local an = BF.getRoot()
				local ao = an and an.Position or _V3.zero
				if S.ESP_Player then
					for _, ap in _ip(l:GetPlayers()) do
						if ap ~= I and ap.Character then
							if not S.ESP_TargetOnly or ap.Name == S.SelectTargetPlayer then
								local aq = ap.Character:FindFirstChild("HumanoidRootPart")
								local ar = ap.Character:FindFirstChildOfClass("Humanoid")
								if aq then
									local d = _mf((ao - aq.Position).Magnitude)
									if not S.ESP_NearestOnly or d <= 2000 then
										local hp = (S.ESP_ShowHP and ar)
												and _sf(" [%d%%]", _mf((ar.Health / _mx(1, ar.MaxHealth)) * 100))
											or ""
										ak(am, aq, _sf("%s (%dm)%s", ap.Name, d, hp), _cr(255, 95, 95))
									end
								end
							end
						end
					end
				end
				if S.ESP_Fruit then
					for _, ap in _ip(o:GetChildren()) do
						if ap:IsA("Tool") or (ap:IsA("Model") and ap.Name:find("Fruit")) then
							local h = ap:FindFirstChild("Handle") or ap:FindFirstChildWhichIsA("BasePart")
							if h then
								local d = _mf((ao - h.Position).Magnitude)
								ak(am, h, _sf("[Fruit] %s (%dm)", ap.Name, d), _cr(255, 195, 65))
							end
						end
					end
				end
				if S.ESP_Chest then
					for _, ap in _ip(o:GetDescendants()) do
						if ap:IsA("BasePart") and ap.Name:find("Chest") and not ap:GetAttribute("_ChestTagged") then
							local d = _mf((ao - ap.Position).Magnitude)
							ak(am, ap, _sf("%s (%dm)", ap.Name, d), _cr(255, 230, 90))
						end
					end
				end
				if S.ESP_Flower then
					for _, ap in _ip({ "Flower1", "Flower2", "Flower3" }) do
						local fl = o:FindFirstChild(ap, _T)
						if fl and fl:IsA("BasePart") then
							local d = _mf((ao - fl.Position).Magnitude)
							ak(am, fl, _sf("[%s] (%dm)", ap, d), _cr(255, 140, 220))
						end
					end
				end
				if S.ESP_Berry then
					for _, ap in _ip(o:GetDescendants()) do
						if ap:IsA("Model") and ap.Name == "BerryBush" then
							local bp = ap:FindFirstChildWhichIsA("BasePart")
							if bp then
								local d = _mf((ao - bp.Position).Magnitude)
								ak(am, bp, _sf("[Berry] (%dm)", d), _cr(200, 120, 255))
							end
						end
					end
				end
				if S.ESP_Island or S.ESP_EventIsland or S.ESP_Mirage then
					local wo = o:FindFirstChild("_WorldOrigin")
					local ap = wo and wo:FindFirstChild("Locations")
					if ap then
						for _, aq in _ip(ap:GetChildren()) do
							if aq:IsA("BasePart") then
								local ar = (
									aq.Name == "Mirage Island"
									or aq.Name == "Kitsune Island"
									or aq.Name == "Prehistoric Island"
									or aq.Name == "Frozen Dimension"
								)
								if (S.ESP_Island and not ar) or ((S.ESP_EventIsland or S.ESP_Mirage) and ar) then
									local d = _mf((ao - aq.Position).Magnitude)
									ak(
										am,
										aq,
										_sf("%s (%dm)", aq.Name, d),
										ar and _cr(115, 225, 255) or _cr(170, 255, 170)
									)
								end
							end
						end
					end
				end
				if S.ESP_MirageGear then
					local ap = o:FindFirstChild("Map")
					local mi = ap and ap:FindFirstChild("MysticIsland")
					local aq = mi and mi:FindFirstChild("Gear", _T)
					if aq then
						local p = aq:IsA("BasePart") and aq or aq:FindFirstChildWhichIsA("BasePart")
						if p then
							ak(am, p, "[Mirage Gear]", _cr(255, 110, 255))
						end
					end
				end
			end
			function ai.ServerHop(al)
				local sb = u:FindFirstChild("__ServerBrowser")
				if sb then
					for am = 1, 5 do
						local an = ab(V(sb, am))
						for ao, ap in _pr(an) do
							if type(ap) == "table" and _ts(ao) ~= _ts(game.JobId) then
								local aq = aa(ap.Count, 99)
								if (al == "Low Players" or al == "Smallest") and aq <= 4 then
									_pc(function()
										V(sb, "teleport", ao)
									end)
									return
								elseif al ~= "Low Players" and al ~= "Smallest" and aq < 12 then
									_pc(function()
										V(sb, "teleport", ao)
									end)
									return
								end
							end
						end
					end
				end
				if K.request then
					_pc(function()
						local r = K.request({
							Url = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100",
								game.PlaceId
							),
							Method = "GET",
						})
						if r and r.Body then
							local am = D:JSONDecode(r.Body)
							for _, sv in _ip(am.data or {}) do
								if sv.id ~= game.JobId and (sv.playing or 99) < (sv.maxPlayers or 12) then
									E:TeleportToPlaceInstance(game.PlaceId, sv.id, I)
									return
								end
							end
						end
					end)
				end
			end
			function ai.RejoinSameSpot()
				local al = BF.getRoot()
				if K.writefile and al then
					_pc(
						K.writefile,
						"rejoin_spot.json",
						D:JSONEncode({ x = al.Position.X, y = al.Position.Y, z = al.Position.Z, placeId = game.PlaceId })
					)
				end
				_pc(function()
					E:TeleportToPlaceInstance(game.PlaceId, game.JobId, I)
				end)
			end
			if K.isfile and K.readfile and K.delfile then
				_pc(function()
					if K.isfile("rejoin_spot.json") then
						local al = K.readfile("rejoin_spot.json")
						local am = D:JSONDecode(al)
						K.delfile("rejoin_spot.json")
						if am and am.placeId == game.PlaceId and am.x and am.y and am.z then
							_tkd(2, function()
								if S.Alive then
									BF.InstantTP(_vn(am.x, am.y, am.z))
								end
							end)
						end
					end
				end)
			end
		end
		local aj = CTX.ZeroUI()
		local ak = {}
		local al = aj:CreateWindow({
			Title = "KATALYST",
			SubTitle = "BLOX FRUITS  |  SEA " .. _ts(S.Sea),
			ConfigFolder = "KatalystHub_Blox_Fruits",
			Width = 680,
			Height = 440,
			Keybind = Enum.KeyCode.RightControl,
		})
		al:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				{
					Version = "v3.0 (1:1 Port)",
					Date = "Update 30",
					Notes = {
						"Full Sea 1 / Sea 2 / Sea 3 quest progression & Fast Attack",
						"Prehistoric Island, Volcanic Crafting, Dojo & Draco V4 Trial",
						"Kitsune Island, Frozen Dimension, Leviathan & Sea Events",
						"Mirage Island, Moon Detector, Race V4 Trials, Raids & Fishing",
					},
				},
			},
		})
		do
			local am = al:AddCategory("Main")
			local an = am:AddTab("Farming", "sword")
			ak.TabFarm = an
			local ao = an:AddGroupbox("Select Weapon", "swords")
			ao:AddDropdown("Select_Weapon", {
				Text = "Select Weapon",
				Values = { "Melee", "Sword", "Blox Fruit", "Gun" },
				Default = "Melee",
				Callback = function(v)
					S.SelectWeapon = v
					L()
				end,
			})
			ao:AddToggle("Fast_Attack", {
				Text = "Fast Attack",
				Default = _T,
				Callback = function(v)
					S.FastAttack = v
				end,
			})
			ao:AddToggle("Bring_Mob", {
				Text = "Bring Mob",
				Default = _T,
				Callback = function(v)
					S.BringMob = v
				end,
			})
			ao:AddSlider("Attack_Speed", {
				Text = "Attack Delay",
				Min = 0.02,
				Max = 0.4,
				Default = 0.06,
				Decimals = 2,
				Suffix = "s",
				Callback = function(v)
					S.AttackSpeed = v
				end,
			})
			local ap = an:AddGroupbox("Main Farming", "flame")
			ap:AddToggle("Auto_Farm_Level", {
				Text = "Auto Farm Level",
				Description = "Levels you up on the right quest",
				Default = _F,
				Callback = function(v)
					S.AutoFarm = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Farm_Near", {
				Text = "Auto Farm Nearest",
				Description = "Kills enemies near you",
				Default = _F,
				Callback = function(v)
					S.AutoFarmNear = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Magnet_Token", {
				Text = "Auto Farm Magnet Token",
				Description = "Collects Magnet Tokens from the event",
				Default = _F,
				Callback = function(v)
					S.AutoMagnetToken = v
				end,
			})
			local aq = an:AddGroupbox("Farm Mob & Material", "target")
			local ar = BF.GetMobNamesForSea(S.Sea)
			aq:AddDropdown("Select_Mob", {
				Text = "Select Mob",
				Values = ar,
				Default = ar[1],
				Callback = function(v)
					S.SelectMob = v
				end,
			})
			aq:AddToggle("Auto_Farm_Mob", {
				Text = "Auto Farm Mob",
				Default = _F,
				Callback = function(v)
					S.AutoFarmMob = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			local as = {}
			for k in _pr(ah.Materials) do
				_tin(as, k)
			end
			table.sort(as)
			aq:AddDropdown("SelectMaterial", {
				Text = "Select Material",
				Values = as,
				Default = "Angel Wings",
				Callback = function(v)
					S.SelectMaterial = v
				end,
			})
			aq:AddToggle("Auto_Farm_Material", {
				Text = "Auto Farm Material",
				Default = _F,
				Callback = function(v)
					S.AutoFarmMaterial = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			local at = an:AddGroupbox("Farm Boss & Mastery", "crown")
			local au = BF.GetBossNamesForSea(S.Sea)
			at:AddDropdown("Select_Boss", {
				Text = "Select Boss",
				Values = au,
				Default = au[1],
				Callback = function(v)
					S.SelectBoss = v
				end,
			})
			at:AddToggle("Auto_Farm_Boss", {
				Text = "Auto Farm Boss",
				Default = _F,
				Callback = function(v)
					S.AutoFarmBoss = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			at:AddToggle("Auto_Farm_All_Boss", {
				Text = "Auto Farm All Bosses",
				Default = _F,
				Callback = function(v)
					S.AutoFarmAllBoss = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			at:AddDropdown("Mastery_Method", {
				Text = "Mastery Method",
				Values = { "Blox Fruit", "Gun", "Sword" },
				Default = "Blox Fruit",
				Callback = function(v)
					S.MasteryMethod = v
				end,
			})
			at:AddSlider("Mastery_HP", {
				Text = "Kill Health %",
				Min = 5,
				Max = 75,
				Default = 25,
				Suffix = "%",
				Callback = function(v)
					S.MasteryHealthPct = v
				end,
			})
			at:AddToggle("Auto_Farm_Mastery", {
				Text = "Auto Farm Mastery",
				Default = _F,
				Callback = function(v)
					S.AutoFarmMastery = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			local av = am:AddTab("Sea 3 Farms", "skull")
			ak.TabSea3 = av
			local aw = av:AddGroupbox("Farming Bone & Soul Reaper", "bone")
			local ax = aw:AddLabel("Bones : 0")
			aw:AddToggle("Auto_Farm_Bone", {
				Text = "Auto Farm Bone",
				Default = _F,
				Callback = function(v)
					S.AutoFarmBone = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			aw:AddToggle("Auto_Random_Bone", {
				Text = "Auto Random Bones",
				Default = _F,
				Callback = function(v)
					S.AutoRandomBone = v
					L()
				end,
			})
			aw:AddToggle("Auto_Soul_Reaper", {
				Text = "Auto Soul Reaper",
				Description = "Summons and fights Soul Reaper",
				Default = _F,
				Callback = function(v)
					S.AutoSoulReaper = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			local ay = av:AddGroupbox("Cake Prince & Dough King", "flame")
			local az = ay:AddLabel("Cake Prince: Checking")
			ay:AddToggle("Auto_Farm_Cake_Prince", {
				Text = "Auto Farm Cake Prince",
				Description = "Farms Cake Island and Cake Prince",
				Default = _F,
				Callback = function(v)
					S.AutoCakePrince = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ay:AddToggle("Auto_Summon_Cake_Prince", {
				Text = "Auto Summon Cake Prince",
				Description = "Summons Cake Prince when he's ready",
				Default = _F,
				Callback = function(v)
					S.AutoSummonCakePrince = v
				end,
			})
			ay:AddToggle("Auto_Dough_King_Fully", {
				Text = "Auto Dough King (Full)",
				Description = "Does the whole Dough King unlock and fight",
				Default = _F,
				Callback = function(v)
					S.AutoDoughKing = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			local aA = av:AddGroupbox("Rip Indra, Elite & Events", "zap")
			local aB = aA:AddLabel("Elite Progress : 0")
			aA:AddToggle("Auto_Farm_Elite", {
				Text = "Auto Elite Hunter",
				Default = _F,
				Callback = function(v)
					S.AutoEliteHunter = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			aA:AddToggle("Auto_Rip_Indra", {
				Text = "Auto Rip Indra",
				Default = _F,
				Callback = function(v)
					S.AutoRipIndra = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			aA:AddToggle("Auto_Light_Haki_Buttons", {
				Text = "Auto Light Haki Buttons",
				Description = "Lights the haki buttons that summon rip_indra",
				Default = _F,
				Callback = function(v)
					S.AutoLightHakiButtons = v
				end,
			})
			aA:AddToggle("Auto_Factory", {
				Text = "Auto Factory Raid",
				Default = _F,
				Callback = function(v)
					S.AutoFactory = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			aA:AddToggle("Auto_Pirate_Raid", {
				Text = "Auto Pirate Raid",
				Description = "Fights the Castle pirate raid",
				Default = _F,
				Callback = function(v)
					S.AutoPirateRaid = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			aA:AddToggle("Auto_Tyrant", {
				Text = "Auto Farm Tyrant Of The Skies",
				Default = _F,
				Callback = function(v)
					S.AutoTyrant = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			local aC = aA:AddLabel("Tyrant of the Skies: Not Spawned")
			local aD = av:AddGroupbox("Chest & Berry", "coins")
			aD:AddToggle("Auto_Farm_Chest", {
				Text = "Auto Farm Chest",
				Default = _F,
				Callback = function(v)
					S.AutoChest = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			aD:AddToggle("Auto_Chest_Hop", {
				Text = "Auto Chest Hop",
				Default = _F,
				Callback = function(v)
					S.AutoChestHop = v
				end,
			})
			aD:AddToggle("Auto_Farm_Berry", {
				Text = "Auto Farm Berry",
				Default = _F,
				Callback = function(v)
					S.AutoBerry = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			aD:AddToggle("Auto_Farm_Berry_Hop", {
				Text = "Auto Farm Berry + Hop",
				Default = _F,
				Callback = function(v)
					S.AutoBerryHop = v
				end,
			})
			P("StatusLabelsMain", 2.0, function()
				return S.Alive
			end, function()
				if S.AutoFarmBone or S.AutoRandomBone then
					local b = aa(X("Bones", "Check"), 0)
					ax:SetText("Bones : " .. _ts(b))
				end
				if S.AutoCakePrince or S.AutoDoughKing then
					az:SetText(ai.GetCakeStatusText())
				end
				if S.AutoEliteHunter then
					local ep = Z(X("EliteHunter", "Progress"))
					aB:SetText("Elite Progress : " .. (ep ~= "" and ep or "0"))
				end
				if BF.GetConnectionEnemies("Tyrant of the Skies") then
					aC:SetText("Tyrant of the Skies: Spawned")
				else
					aC:SetText("Tyrant of the Skies: Not Spawned")
				end
			end)
		end
		do
			local am = al:AddCategory("Quests & Items")
			local an = am:AddTab("Quests", "scroll")
			ak.TabQ = an
			local ao = an:AddGroupbox("Auto Quest Sea 2 & Styles", "award")
			ao:AddToggle("Auto_Bartilo_Quest", {
				Text = "Auto Bartilo Quest",
				Description = "Does Bartilo's quest",
				Default = _F,
				Callback = function(v)
					S.AutoBartilo = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ao:AddToggle("Auto_Swan_Glasses", {
				Text = "Auto Swan Glasses",
				Description = "Gets Swan Glasses",
				Default = _F,
				Callback = function(v)
					S.AutoSwanGlasses = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ao:AddToggle("Auto_Swan_Coat", {
				Text = "Auto Swan Coat",
				Description = "Gets the Swan Coat",
				Default = _F,
				Callback = function(v)
					S.AutoSwanCoat = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ao:AddToggle("Auto_Superhuman", {
				Text = "Auto Superhuman",
				Default = _F,
				Callback = function(v)
					S.AutoSuperhuman = v
				end,
			})
			ao:AddToggle("Auto_DeathStep", {
				Text = "Auto Death Step",
				Default = _F,
				Callback = function(v)
					S.AutoDeathStep = v
				end,
			})
			ao:AddToggle("Auto_Sharkman_Karate", {
				Text = "Auto Sharkman Karate",
				Default = _F,
				Callback = function(v)
					S.AutoSharkmanKarate = v
				end,
			})
			ao:AddToggle("Auto_Electric_Claw", {
				Text = "Auto Electric Claw",
				Default = _F,
				Callback = function(v)
					S.AutoElectricClaw = v
				end,
			})
			ao:AddToggle("Auto_Dragon_Talon", {
				Text = "Auto Dragon Talon",
				Default = _F,
				Callback = function(v)
					S.AutoDragonTalon = v
				end,
			})
			ao:AddToggle("Auto_Godhuman", {
				Text = "Auto Godhuman",
				Default = _F,
				Callback = function(v)
					S.AutoGodhuman = v
				end,
			})
			ao:AddToggle("Auto_Sanguine_Art", {
				Text = "Auto Sanguine Art",
				Description = "Gets Sanguine Art",
				Default = _F,
				Callback = function(v)
					S.AutoSanguineArt = v
				end,
			})
			local ap = an:AddGroupbox("Swords, CDK, TTK & Skull Guitar", "sword")
			ap:AddToggle("Auto_Saber_Sword", {
				Text = "Auto Saber Sword",
				Default = _F,
				Callback = function(v)
					S.AutoSaber = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Pole_Sword", {
				Text = "Auto Pole (Thunder God)",
				Default = _F,
				Callback = function(v)
					S.AutoPole = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Warden_Sword", {
				Text = "Auto Warden Sword",
				Default = _F,
				Callback = function(v)
					S.AutoWardenSword = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Saw_Sword", {
				Text = "Auto Saw Sword",
				Default = _F,
				Callback = function(v)
					S.AutoSawSword = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Rengoku_Sword", {
				Text = "Auto Rengoku Sword",
				Default = _F,
				Callback = function(v)
					S.AutoRengoku = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Cavender", {
				Text = "Auto Cavender (Beautiful Pirate)",
				Default = _F,
				Callback = function(v)
					S.AutoCavender = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Twin_Hooks", {
				Text = "Auto Twin Hooks",
				Default = _F,
				Callback = function(v)
					S.AutoTwinHooks = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Buddy_Sword", {
				Text = "Auto Buddy Sword (Cake Queen)",
				Default = _F,
				Callback = function(v)
					S.AutoBuddySword = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Darkbeard", {
				Text = "Auto Darkbeard",
				Default = _F,
				Callback = function(v)
					S.AutoDarkbeard = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Yama_Sword", {
				Text = "Auto Yama Sword",
				Default = _F,
				Callback = function(v)
					S.AutoYama = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Tushita", {
				Text = "Auto Tushita (Longma)",
				Default = _F,
				Callback = function(v)
					S.AutoTushita = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Cursed_Dual_Katana", {
				Text = "Auto Get Cursed Dual Katana",
				Default = _F,
				Callback = function(v)
					S.AutoCDK = v
					L()
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Skull_Guitar", {
				Text = "Auto Skull Guitar",
				Default = _F,
				Callback = function(v)
					S.AutoSkullGuitar = v
					if not v then
						BF.StopTween()
					end
				end,
			})
			ap:AddToggle("Auto_Buy_TTK", {
				Text = "Auto Buy True Triple Katana",
				Default = _F,
				Callback = function(v)
					S.AutoTTK = v
				end,
			})
			ap:AddToggle("Auto_Buy_Leg_Sword", {
				Text = "Auto Buy Shisui / Saddi / Wando",
				Default = _F,
				Callback = function(v)
					S.AutoBuyLegendarySword = v
				end,
			})
			ap:AddToggle("Auto_Rainbow_Haki", {
				Text = "Auto Rainbow Haki",
				Description = "Does the Rainbow Haki quests",
				Default = _F,
				Callback = function(v)
					S.AutoRainbowHaki = v
				end,
			})
			ap:AddToggle("Auto_Observation_V2", {
				Text = "Auto Observation V2",
				Default = _F,
				Callback = function(v)
					S.AutoObservationV2 = v
				end,
			})
			ap:AddButton({
				Text = "Tween to Legendary Sword Dealer",
				Func = function()
					for i = 1, 3 do
						local aq = X("LegendarySwordDealer", _ts(i))
						if aq then
							BF.TweenTo(BF.ConvertCFrame(aq))
							break
						end
					end
				end,
			})
		end
		do
			local am = al:AddCategory("Sea & Races")
			local an = am:AddTab("Sea Event", "anchor")
			ak.TabSea = an
			local ao = an:AddGroupbox("Sea Event Setting Sail", "ship")
			ao:AddDropdown("SelectedBoat", {
				Text = "Select Boat",
				Values = ah.Boats,
				Default = "Guardian",
				Callback = function(v)
					S.SelectedBoat = v
					L()
				end,
			})
			ao:AddToggle("Auto_Buy_Boat", {
				Text = "Auto Buy Boat",
				Default = _F,
				Callback = function(v)
					S.AutoBuyBoat = v
				end,
			})
			ao:AddToggle("Auto_Drive_Hydra", {
				Text = "Auto Drive To Hydra Island",
				Description = "Sails your boat to Hydra Island",
				Default = _F,
				Callback = function(v)
					S.AutoDriveHydra = v
				end,
			})
			ao:AddToggle("Auto_Sea_Beast", {
				Text = "Auto Attack Sea Beast",
				Default = _F,
				Callback = function(v)
					S.AutoSeaBeast = v
				end,
			})
			ao:AddToggle("Auto_Terror_Shark", {
				Text = "Auto Terror Shark",
				Default = _F,
				Callback = function(v)
					S.AutoTerrorShark = v
				end,
			})
			ao:AddToggle("Auto_Piranha", {
				Text = "Auto Piranha",
				Default = _F,
				Callback = function(v)
					S.AutoPiranha = v
				end,
			})
			ao:AddToggle("Auto_Fish_Boat", {
				Text = "Auto Fish Boat",
				Default = _F,
				Callback = function(v)
					S.AutoFishBoat = v
				end,
			})
			ao:AddToggle("Auto_Pirate_Brigade", {
				Text = "Auto Pirate Brigade",
				Default = _F,
				Callback = function(v)
					S.AutoPirateBrigade = v
				end,
			})
			ao:AddToggle("Auto_Pirate_Grand_Brigade", {
				Text = "Auto Pirate Grand Brigade",
				Default = _F,
				Callback = function(v)
					S.AutoPirateGrandBrigade = v
				end,
			})
			ao:AddToggle("Auto_Frozen_Dimension", {
				Text = "Auto Frozen Dimension & Leviathan",
				Default = _F,
				Callback = function(v)
					S.AutoFrozenDimension = v
				end,
			})
			local ap = ao:AddLabel("Frozen Dimension : False")
			local aq = ao:AddLabel("Spy Leviathan : Ready")
			local ar = an:AddGroupbox("Kitsune Island Event", "sparkles")
			local as = ar:AddLabel("Kitsune Island : False")
			ar:AddToggle("Auto_Find_Kitsune", {
				Text = "Auto Find Kitsune Island",
				Default = _F,
				Callback = function(v)
					S.AutoKitsuneIsland = v
				end,
			})
			ar:AddToggle("Auto_Collect_Azure_Ember", {
				Text = "Auto Collect Azure Embers",
				Default = _F,
				Callback = function(v)
					S.AutoCollectEmber = v
				end,
			})
			ar:AddToggle("Auto_Trade_Azure_Ember", {
				Text = "Auto Trade Azure Ember",
				Description = "Prays at the Kitsune statue",
				Default = _F,
				Callback = function(v)
					S.AutoTradeEmber = v
					L()
				end,
			})
			local at = an:AddGroupbox("Sea Crafting Items", "hammer")
			for _, au in _ip({
				{ "Craft Shark Tooth Necklace", "SharkToothNecklace" },
				{ "Craft Terror Jaw", "TerrorJaw" },
				{ "Craft Shark Anchor", "SharkAnchor" },
				{ "Craft Leviathan Crown", "LeviathanCrown" },
				{ "Craft Leviathan Shield", "LeviathanShield" },
				{ "Craft Leviathan Boat", "LeviathanBoat" },
			}) do
				at:AddButton({
					Text = au[1],
					Func = function()
						X("CraftItem", "Craft", au[2])
					end,
				})
			end
			local au = am:AddTab("Mirage & Race", "moon")
			ak.TabMirage = au
			local av = au:AddGroupbox("Mystic Island & Full Moon", "moon")
			local aw = av:AddLabel("Mirage Island : False")
			local ax = av:AddLabel("Moon : 0 / 8")
			av:AddToggle("Auto_Teleport_Mirage", {
				Text = "Auto Teleport Mirage Island",
				Default = _F,
				Callback = function(v)
					S.AutoTeleportMirage = v
				end,
			})
			av:AddToggle("Auto_Collect_Mirage_Chest", {
				Text = "Auto Collect Mirage Chests",
				Default = _F,
				Callback = function(v)
					S.AutoMirageChest = v
				end,
			})
			av:AddToggle("Auto_Look_At_Moon", {
				Text = "Auto Look At Moon",
				Default = _F,
				Callback = function(v)
					S.AutoLookMoon = v
				end,
			})
			av:AddToggle("Auto_Pull_Lever", {
				Text = "Auto Pull Lever",
				Description = "Pulls the Temple of Time lever",
				Default = _F,
				Callback = function(v)
					S.AutoPullLever = v
				end,
			})
			local ay = au:AddGroupbox("Race V2 / V3 / V4 Trials", "zap")
			ay:AddButton({
				Text = "Buy Ghoul Race",
				Func = function()
					X("Ectoplasm", "Change", 4)
				end,
			})
			ay:AddButton({
				Text = "Buy Cyborg Race",
				Func = function()
					X("CyborgTrainer", "Buy")
				end,
			})
			ay:AddToggle("Auto_Race_V2", {
				Text = "Auto Collect Race V2 Flowers",
				Default = _F,
				Callback = function(v)
					S.AutoRaceV2 = v
				end,
			})
			ay:AddToggle("Auto_Click_V3", {
				Text = "Auto Race V3 Ability",
				Default = _F,
				Callback = function(v)
					S.AutoV3 = v
					L()
				end,
			})
			ay:AddToggle("Auto_Click_V4", {
				Text = "Auto Race V4 Ability",
				Default = _F,
				Callback = function(v)
					S.AutoV4 = v
				end,
			})
			ay:AddToggle("Auto_Complete_Trials", {
				Text = "Auto Complete Trials",
				Default = _F,
				Callback = function(v)
					S.AutoCompleteTrials = v
				end,
			})
			ay:AddToggle("Auto_Kill_Trial_Players", {
				Text = "Auto Kill Player After Trial",
				Default = _F,
				Callback = function(v)
					S.AutoKillTrialPlayers = v
				end,
			})
			ay:AddToggle("Auto_Train_Race_V4", {
				Text = "Auto Upgrade Race V4",
				Default = _F,
				Callback = function(v)
					S.AutoTrainRaceV4 = v
				end,
			})
			local az = am:AddTab("Prehistoric", "flame")
			ak.TabPre = az
			local aA = az:AddGroupbox("Prehistoric Island & Draco", "egg")
			local aB = aA:AddLabel("Prehistoric Island : False")
			aA:AddToggle("Auto_Craft_Volcanic_Magnet", {
				Text = "Auto Craft Volcanic Magnet",
				Default = _F,
				Callback = function(v)
					S.AutoCraftVolcanic = v
				end,
			})
			aA:AddToggle("Auto_Find_Prehistoric_Island", {
				Text = "Auto Find Prehistoric Island",
				Default = _F,
				Callback = function(v)
					S.AutoFindPrehistoric = v
				end,
			})
			aA:AddToggle("Auto_Start_Prehistoric", {
				Text = "Auto Defend Volcano (Lava Golem)",
				Default = _F,
				Callback = function(v)
					S.AutoStartPrehistoric = v
				end,
			})
			aA:AddToggle("Remove_Lava_Prehistoric", {
				Text = "Remove Volcano Lava",
				Default = _T,
				Callback = function(v)
					S.PrehisSkills = v
					L()
				end,
			})
			aA:AddToggle("Auto_Collect_Dragon_Eggs", {
				Text = "Auto Collect Dragon Eggs",
				Default = _F,
				Callback = function(v)
					S.AutoCollectDragonEggs = v
					L()
				end,
			})
			aA:AddToggle("Auto_Collect_Dino_Bones", {
				Text = "Auto Collect Dino Bones",
				Default = _F,
				Callback = function(v)
					S.AutoCollectDinoBones = v
				end,
			})
			aA:AddToggle("Auto_Dojo_Trainer", {
				Text = "Auto Dojo Trainer",
				Default = _F,
				Callback = function(v)
					S.AutoDojoTrainer = v
				end,
			})
			aA:AddToggle("Auto_Dragon_Hunter", {
				Text = "Auto Dragon Hunter",
				Default = _F,
				Callback = function(v)
					S.AutoDragonHunter = v
				end,
			})
			aA:AddToggle("Auto_Train_Draco_v4", {
				Text = "Auto Train Draco V4",
				Default = _F,
				Callback = function(v)
					S.AutoTrainDracoV4 = v
				end,
			})
			aA:AddToggle("Upgrade_Dragon_Talon_Uzoth", {
				Text = "Upgrade Dragon Talon With Uzoth",
				Default = _F,
				Callback = function(v)
					S.AutoUpgradeTalonUzoth = v
				end,
			})
			for _, aC in _ip({
				{ "Craft Dino Hood", "DinoHood" },
				{ "Craft T-Rex Skull", "TRexSkull" },
				{ "Craft Dragonheart", "Dragonheart" },
				{ "Craft Dragonstorm", "Dragonstorm" },
			}) do
				aA:AddButton({
					Text = aC[1],
					Func = function()
						X("CraftItem", "Craft", aC[2])
					end,
				})
			end
			P("StatusLabelsEvents", 1.5, function()
				return S.Alive
			end, function()
				local wo = o:FindFirstChild("_WorldOrigin")
				local aC = wo and wo:FindFirstChild("Locations")
				local aD = aC ~= nil and aC:FindFirstChild("Frozen Dimension") ~= nil
				local aE = aC ~= nil and aC:FindFirstChild("Kitsune Island", _T) ~= nil
				local aF = aC ~= nil and aC:FindFirstChild("Mirage Island", _T) ~= nil
				local aG = aC ~= nil and aC:FindFirstChild("Prehistoric Island") ~= nil
				ap:SetText(aD and "Frozen Dimension : True" or "Frozen Dimension : False")
				as:SetText(aE and "Kitsune Island : True" or "Kitsune Island : False")
				aw:SetText(aF and "Mirage Island : True" or "Mirage Island : False")
				aB:SetText(aG and "Prehistoric Island : True" or "Prehistoric Island : False")
				ax:SetText(ai.GetMoonText())
				local aH = Z(X("InfoLeviathan", "1"))
				if aH ~= "" then
					aq:SetText("Spy Leviathan : " .. aH)
				end
			end)
		end
		do
			local am = al:AddCategory("Raids & Fishing")
			local an = am:AddTab("Raids & Fruits", "flame")
			ak.TabRaids = an
			local ao = an:AddGroupbox("Raids & Dungeons", "shield")
			ao:AddDropdown("SelectChip", {
				Text = "Select Chip",
				Values = ah.RaidChips,
				Default = "Flame",
				Callback = function(v)
					S.SelectChip = v
					L()
				end,
			})
			ao:AddToggle("Auto_Buy_Chip_Beli", {
				Text = "Auto Buy Chip (Beli)",
				Default = _F,
				Callback = function(v)
					S.AutoBuyChipBeli = v
				end,
			})
			ao:AddToggle("Auto_Buy_Chip_Fruit", {
				Text = "Auto Buy Chip (Fruit)",
				Default = _F,
				Callback = function(v)
					S.AutoBuyChipFruit = v
				end,
			})
			ao:AddToggle("Auto_Start_Raid", {
				Text = "Auto Start Raid",
				Default = _F,
				Callback = function(v)
					S.AutoStartRaid = v
				end,
			})
			ao:AddToggle("Auto_Raid_KillAura", {
				Text = "Auto Raid Kill Aura",
				Default = _F,
				Callback = function(v)
					S.AutoRaidKillAura = v
				end,
			})
			ao:AddToggle("Auto_Awakener", {
				Text = "Auto Awaken Fruit",
				Default = _F,
				Callback = function(v)
					S.AutoAwakener = v
					L()
				end,
			})
			ao:AddToggle("Auto_Buy_Microchip_Law", {
				Text = "Auto Buy Order Microchip",
				Default = _F,
				Callback = function(v)
					S.AutoBuyOrderChip = v
				end,
			})
			ao:AddToggle("Auto_Start_Law_Raids", {
				Text = "Auto Start Law Raid (Order)",
				Default = _F,
				Callback = function(v)
					S.AutoStartLawRaid = v
				end,
			})
			ao:AddToggle("Auto_Farm_Dungeon", {
				Text = "Auto Farm Dungeon",
				Default = _F,
				Callback = function(v)
					S.AutoFarmDungeon = v
					L()
				end,
			})
			local ap = an:AddGroupbox("Fruits Options", "apple")
			ap:AddDropdown("SelectFruit", {
				Text = "Select Fruit Sniper",
				Values = ah.Fruits,
				Default = "Kitsune-Kitsune",
				Callback = function(v)
					S.SelectFruit = v
					L()
				end,
			})
			ap:AddToggle("Auto_Buy_Fruit_Sniper", {
				Text = "Auto Buy Fruit Sniper",
				Default = _F,
				Callback = function(v)
					S.AutoBuyFruitSniper = v
					L()
				end,
			})
			ap:AddToggle("Auto_Random_Fruit", {
				Text = "Auto Random Fruit",
				Default = _F,
				Callback = function(v)
					S.AutoRandomFruit = v
					L()
				end,
			})
			ap:AddToggle("Auto_Store_Fruit", {
				Text = "Auto Store Fruit",
				Default = _F,
				Callback = function(v)
					S.AutoStoreFruit = v
				end,
			})
			ap:AddToggle("Auto_Collect_Fruit", {
				Text = "Auto Collect Fruit",
				Default = _F,
				Callback = function(v)
					S.AutoCollectFruit = v
				end,
			})
			ap:AddDropdown("SelectAuraSkin", {
				Text = "Select AuraSkin",
				Values = ah.AuraSkins,
				Default = "Winter Sky",
				Callback = function(v)
					S.SelectAuraSkin = v
				end,
			})
			ap:AddButton({
				Text = "Equip AuraSkin",
				Func = function()
					local fc = U("RF/FruitCustomizerRF")
					if fc then
						V(fc, { StorageName = S.SelectAuraSkin or "Winter Sky", Type = "AuraSkin", Context = "Equip" })
					end
				end,
			})
			local aq = am:AddTab("Fishing", "fish")
			ak.TabFish = aq
			local ar = aq:AddGroupbox("Fishing", "fish")
			ar:AddDropdown("SelectedRod", {
				Text = "Select Fishing Rod",
				Values = ah.FishingRods,
				Default = "Fishing Rod",
				Callback = function(v)
					S.SelectedRod = v
					L()
				end,
			})
			ar:AddDropdown("SelectedBait", {
				Text = "Select Bait",
				Values = ah.FishingBaits,
				Default = "Basic Bait",
				Callback = function(v)
					S.SelectedBait = v
					L()
				end,
			})
			ar:AddToggle("Auto_Fishing", {
				Text = "Auto Fish",
				Default = _F,
				Callback = function(v)
					S.AutoFish = v
					L()
				end,
			})
			ar:AddToggle("Auto_Fishing_Quest", {
				Text = "Auto Fishing Quest",
				Default = _F,
				Callback = function(v)
					S.AutoFishingQuest = v
				end,
			})
			ar:AddToggle("Auto_Buy_Bait", {
				Text = "Auto Buy Bait",
				Default = _F,
				Callback = function(v)
					S.AutoBuyBait = v
					L()
				end,
			})
			ar:AddToggle("Auto_Sell_Fish", {
				Text = "Auto Sell Fish",
				Default = _F,
				Callback = function(v)
					S.AutoSellFish = v
					L()
				end,
			})
		end
		do
			local am = al:AddCategory("Combat & Utils")
			local an = am:AddTab("Combat & Stats", "crosshair")
			ak.TabCombat = an
			local ao = an:AddGroupbox("Combat AimBot & Players", "crosshair")
			local ap = {}
			for _, p in _ip(l:GetPlayers()) do
				if p ~= I then
					_tin(ap, p.Name)
				end
			end
			local aq = ao:AddDropdown("Select_Players", {
				Text = "Select Player",
				Values = ap,
				Default = ap[1],
				Callback = function(v)
					S.SelectTargetPlayer = v or ""
				end,
			})
			ao:AddButton({
				Text = "Refresh Players",
				Func = function()
					local ar = {}
					for _, p in _ip(l:GetPlayers()) do
						if p ~= I then
							_tin(ar, p.Name)
						end
					end
					aq:SetValues(ar)
				end,
			})
			ao:AddButton({
				Text = "Teleport To Player",
				Func = function()
					if S.SelectTargetPlayer ~= "" then
						local p = l:FindFirstChild(S.SelectTargetPlayer)
						if p and p.Character then
							BF.TweenTo(BF.ConvertCFrame(p.Character))
						end
					end
				end,
			})
			ao:AddToggle("Spectate_Player", {
				Text = "Spectate Player",
				Default = _F,
				Callback = function(v)
					S.SpectatingPlayer = v
					local ar = o.CurrentCamera
					if not ar then
						return
					end
					if v and S.SelectTargetPlayer ~= "" then
						local p = l:FindFirstChild(S.SelectTargetPlayer)
						local as = p and p.Character and p.Character:FindFirstChildOfClass("Humanoid")
						if as then
							ar.CameraSubject = as
						end
					else
						local as = BF.getHum()
						if as then
							ar.CameraSubject = as
						end
					end
				end,
			})
			ao:AddToggle("Aimbot_Closest", {
				Text = "Aimbot Closest Player",
				Default = _F,
				Callback = function(v)
					S.AimbotClosest = v
					if v then
						BF.InstallMetamethodHook()
					end
				end,
			})
			ao:AddToggle("Aimbot_Skills", {
				Text = "Aimbot Skills",
				Default = _F,
				Callback = function(v)
					S.AimbotSkills = v
					if v then
						BF.InstallMetamethodHook()
					end
				end,
			})
			ao:AddToggle("Aimbot_Guns", {
				Text = "Aimbot Guns",
				Default = _F,
				Callback = function(v)
					S.AimbotGuns = v
					if v then
						BF.InstallMetamethodHook()
					end
				end,
			})
			ao:AddToggle("Aimbot_Camera", {
				Text = "Aimbot Camera",
				Default = _F,
				Callback = function(v)
					S.AimbotCamera = v
				end,
			})
			ao:AddToggle("Auto_Take_Player_Quest", {
				Text = "Auto Take Player Quest",
				Default = _F,
				Callback = function(v)
					S.AutoPlayerQuest = v
				end,
			})
			ao:AddToggle("Auto_Kill_Player_Quest", {
				Text = "Auto Kill Player Quest",
				Default = _F,
				Callback = function(v)
					S.AutoKillPlayerQuest = v
				end,
			})
			ao:AddToggle("Auto_Enable_PvP", {
				Text = "Auto Enable PvP",
				Default = _F,
				Callback = function(v)
					S.AutoEnablePvP = v
				end,
			})
			ao:AddToggle("Auto_Accept_Ally", {
				Text = "Auto Accept Ally",
				Default = _F,
				Callback = function(v)
					S.AutoAcceptAlly = v
				end,
			})
			local ar = an:AddGroupbox("LocalPlayer & Tween", "gauge")
			ar:AddSlider("Tween_Speed", {
				Text = "Tween Speed",
				Min = 100,
				Max = 450,
				Default = 300,
				Callback = function(v)
					S.TweenSpeed = v
				end,
			})
			ar:AddToggle("Safe_Mode", {
				Text = "Safe Mode (Fly Up Low HP)",
				Default = _F,
				Callback = function(v)
					S.SafeMode = v
				end,
			})
			ar:AddToggle("Bypass_Teleport", {
				Text = "Bypass Teleport",
				Default = _T,
				Callback = function(v)
					S.BypassTeleport = v
				end,
			})
			ar:AddToggle("No_Clip", {
				Text = "No Clip / BodyClip",
				Default = _F,
				Callback = function(v)
					S.NoClip = v
					S.BodyClip = v
				end,
			})
			ar:AddToggle("No_Clip_Ship", {
				Text = "No Clip Ship",
				Default = _F,
				Callback = function(v)
					S.NoClipShip = v
				end,
			})
			ar:AddToggle("Walk_Water", {
				Text = "Walk On Water",
				Default = _F,
				Callback = function(v)
					S.WalkWater = v
					if not v then
						ai.RestoreMovement()
					end
				end,
			})
			ar:AddToggle("Walk_Speed_Enabled", {
				Text = "Walk Speed Override",
				Default = _F,
				Callback = function(v)
					S.WalkSpeedEnabled = v
					if not v then
						ai.RestoreMovement()
					end
				end,
			})
			ar:AddSlider("Walk_Speed", {
				Text = "Walk Speed",
				Min = 16,
				Max = 250,
				Default = 35,
				Callback = function(v)
					S.WalkSpeed = v
				end,
			})
			ar:AddToggle("Infinite_Energy", {
				Text = "Infinite Energy",
				Default = _F,
				Callback = function(v)
					S.InfEnergy = v
				end,
			})
			local as = an:AddGroupbox("Stats Upgrade", "trending-up")
			as:AddToggle("Auto_Stats", {
				Text = "Auto Allocate Stats",
				Default = _F,
				Callback = function(v)
					S.AutoStats = v
				end,
			})
			for _, st in _ip({ "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }) do
				as:AddToggle("Stat_" .. st:gsub("%s+", "_"), {
					Text = st,
					Default = _F,
					Callback = function(v)
						S.StatTargets[st] = v
					end,
				})
			end
			local at = am:AddTab("ESP & Shop", "eye")
			ak.TabESP = at
			local au = at:AddGroupbox("ESP", "eye")
			au:AddToggle("ESP_Players", {
				Text = "ESP Players",
				Default = _F,
				Callback = function(v)
					S.ESP_Player = v
					if not v then
						ai.ClearESP()
					end
				end,
			})
			au:AddToggle("ESP_Nearest_Only", {
				Text = "ESP Nearest Only",
				Default = _F,
				Callback = function(v)
					S.ESP_NearestOnly = v
				end,
			})
			au:AddToggle("ESP_Target_Only", {
				Text = "ESP Target Only",
				Default = _F,
				Callback = function(v)
					S.ESP_TargetOnly = v
				end,
			})
			au:AddToggle("ESP_Fruits", {
				Text = "ESP Fruits",
				Default = _F,
				Callback = function(v)
					S.ESP_Fruit = v
					if not v then
						ai.ClearESP()
					end
				end,
			})
			au:AddToggle("ESP_Chests", {
				Text = "ESP Chests",
				Default = _F,
				Callback = function(v)
					S.ESP_Chest = v
					if not v then
						ai.ClearESP()
					end
				end,
			})
			au:AddToggle("ESP_Berries", {
				Text = "ESP Berries",
				Default = _F,
				Callback = function(v)
					S.ESP_Berry = v
					if not v then
						ai.ClearESP()
					end
				end,
			})
			au:AddToggle("ESP_Flowers", {
				Text = "ESP Flowers (Race V2)",
				Default = _F,
				Callback = function(v)
					S.ESP_Flower = v
					if not v then
						ai.ClearESP()
					end
				end,
			})
			au:AddToggle("ESP_Islands", {
				Text = "ESP Islands",
				Default = _F,
				Callback = function(v)
					S.ESP_Island = v
					if not v then
						ai.ClearESP()
					end
				end,
			})
			au:AddToggle("ESP_Mirage", {
				Text = "ESP Mirage & Events",
				Default = _F,
				Callback = function(v)
					S.ESP_Mirage = v
					S.ESP_EventIsland = v
					if not v then
						ai.ClearESP()
					end
				end,
			})
			au:AddToggle("ESP_Mirage_Gear", {
				Text = "ESP Mirage Gear",
				Default = _F,
				Callback = function(v)
					S.ESP_MirageGear = v
					if not v then
						ai.ClearESP()
					end
				end,
			})
			local av = at:AddGroupbox("Shop, Weapons & Scrolls", "shopping-bag")
			for _, item in _ip({
				{
					"Buy Geppo",
					function()
						X("BuyHaki", "Geppo")
					end,
				},
				{
					"Buy Buso Haki",
					function()
						X("BuyHaki", "Buso")
					end,
				},
				{
					"Buy Soru",
					function()
						X("BuyHaki", "Soru")
					end,
				},
				{
					"Buy Observation Haki",
					function()
						X("KenTalk", "Buy")
					end,
				},
				{
					"Buy Black Leg",
					function()
						X("BuyBlackLeg")
					end,
				},
				{
					"Buy Electro",
					function()
						X("BuyElectro")
					end,
				},
				{
					"Buy Fishman Karate",
					function()
						X("BuyFishmanKarate")
					end,
				},
				{
					"Buy Dragon Claw",
					function()
						X("BlackbeardReward", "DragonClaw", "2")
					end,
				},
				{
					"Buy Random Haki Color",
					function()
						X("ColorsDealer", "2")
					end,
				},
				{
					"Craft Legendary Scroll",
					function()
						X("CraftItem", "Craft", "LegendaryScroll")
					end,
				},
				{
					"Craft Mythical Scroll",
					function()
						X("CraftItem", "Craft", "MythicalScroll")
					end,
				},
				{
					"Fetch Titles",
					function()
						X("getTitles", _T)
					end,
				},
				{
					"Redeem All Codes",
					function()
						for _, c in _ip(ah.RedeemCodes) do
							_pc(function()
								u.Remotes.Redeem:InvokeServer(c)
							end)
						end
					end,
				},
			}) do
				av:AddButton({ Text = item[1], Func = item[2] })
			end
			for _, w in _ip(ah.ShopWeapons) do
				av:AddButton({
					Text = w.Text,
					Func = function()
						X("BuyItem", w.Item)
						X("LoadItem", w.Item)
					end,
				})
			end
			for _, aw in _ip(ah.ShopAccessories) do
				av:AddButton({
					Text = aw.Text,
					Func = function()
						X("BuyItem", aw.Item)
					end,
				})
			end
			local aw = am:AddTab("Travel & Misc", "compass")
			ak.TabTravel = aw
			local ax = aw:AddGroupbox("Travel Worlds, Islands & NPCs", "map-pin")
			ax:AddButton({
				Text = "Travel First Sea",
				Func = function()
					X("TravelMain")
				end,
			})
			ax:AddButton({
				Text = "Travel Second Sea",
				Func = function()
					X("TravelDressrosa")
				end,
			})
			ax:AddButton({
				Text = "Travel Third Sea",
				Func = function()
					X("TravelZou")
				end,
			})
			ax:AddButton({
				Text = "Travel Submerged Island",
				Func = function()
					local r = U("RF/SubmarineWorkerSpeak")
					if r then
						V(r, "TravelToSubmergedIsland")
					end
				end,
			})
			local ay, az = {}, {}
			for _, aA in _ip(ah.Islands[S.Sea] or {}) do
				_tin(ay, aA[1])
				az[aA[1]] = aA[2]
			end
			ax:AddDropdown("Select_Island", {
				Text = "Select Island",
				Values = ay,
				Default = ay[1],
				Callback = function(v)
					S.SelectIsland = v
				end,
			})
			ax:AddButton({
				Text = "Teleport Selected Island",
				Func = function()
					if S.SelectIsland and az[S.SelectIsland] then
						BF.TweenTo(az[S.SelectIsland])
					end
				end,
			})
			local aA, aB = {}, {}
			for _, aC in _ip(ah.NPCs) do
				_tin(aA, aC.Name)
				aB[aC.Name] = aC.CFrame
			end
			ax:AddDropdown("Select_NPCs", {
				Text = "Select NPC",
				Values = aA,
				Default = aA[1],
				Callback = function(v)
					S.SelectNPC = v
				end,
			})
			ax:AddButton({
				Text = "Tween to Selected NPC",
				Func = function()
					if S.SelectNPC and aB[S.SelectNPC] then
						BF.TweenTo(aB[S.SelectNPC])
					end
				end,
			})
			local aC = aw:AddGroupbox("Server & Protection", "server")
			aC:AddToggle("Anti_Kick", {
				Text = "Anti Kick",
				Description = "Blocks kicks the game does on your side",
				Default = _F,
				Callback = function(v)
					S.AntiKick = v
					L()
					if v then
						BF.InstallMetamethodHook()
					end
				end,
			})
			aC:AddToggle("Anti_AFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(v)
					S.AntiAFK = v
					if v and K.getconnections and I then
						_pc(function()
							for _, aD in _ip(K.getconnections(I.Idled)) do
								if aD.Disable then
									aD:Disable()
								end
							end
						end)
					end
				end,
			})
			aC:AddToggle("Auto_Anti_Admin", {
				Text = "Hop When Admin Joins",
				Default = _F,
				Callback = function(v)
					S.AntiAdmin = v
				end,
			})
			aC:AddToggle("Hop_After_Time", {
				Text = "Auto Hop After Time",
				Default = _F,
				Callback = function(v)
					S.HopAfterTime = v
					S.HopTimerStartedAt = os.clock()
				end,
			})
			aC:AddSlider("HopTimerMinutes", {
				Text = "Hop Timer (Minutes)",
				Min = 5,
				Max = 120,
				Default = 30,
				Callback = function(v)
					S.HopTimerMinutes = v
				end,
			})
			aC:AddToggle("Auto_Haki", {
				Text = "Auto Armament Haki",
				Default = _T,
				Callback = function(v)
					S.AutoHaki = v
				end,
			})
			aC:AddToggle("Auto_Ken", {
				Text = "Auto Observation Haki",
				Default = _F,
				Callback = function(v)
					S.AutoKen = v
					L()
				end,
			})
			aC:AddToggle("Full_Bright", {
				Text = "Full Bright",
				Default = _F,
				Callback = function(v)
					S.FullBright = v
					ai.ApplyGraphics("FullBright")
				end,
			})
			aC:AddDropdown("HopTo", {
				Text = "Hop To",
				Values = { "Low Players", "Lowest Ping", "Smallest", "Random" },
				Default = "Low Players",
				Callback = function(v)
					S.HopToMode = v
				end,
			})
			aC:AddInput("Join_Job_ID", {
				Text = "Server Job ID",
				Placeholder = "Paste Job ID...",
				Default = "",
				Callback = function(v)
					S.JobIdInput = v or ""
				end,
			})
			aC:AddButton({
				Text = "Join Server",
				Func = function()
					if S.JobIdInput ~= "" then
						_pc(function()
							E:TeleportToPlaceInstance(game.PlaceId, S.JobIdInput, I)
						end)
					end
				end,
			})
			aC:AddButton({
				Text = "Copy Job ID",
				Func = function()
					if K.setclipboard then
						_pc(K.setclipboard, _ts(game.JobId))
					end
				end,
			})
			aC:AddButton({
				Text = "Server Hop",
				Func = function()
					ai.ServerHop(S.HopToMode)
				end,
			})
			aC:AddButton({
				Text = "Rejoin Same Spot",
				Description = "Rejoins and puts you back here",
				Func = function()
					ai.RejoinSameSpot()
				end,
			})
			aC:AddButton({
				Text = "Join Marines",
				Func = function()
					X("SetTeam", "Marines")
				end,
			})
			aC:AddButton({
				Text = "Join Pirates",
				Func = function()
					X("SetTeam", "Pirates")
				end,
			})
		end
		j._ZH_BF_RunId = J
		j._ZH_BF_Cleanup = function()
			S.Alive = _F
			ai.RestoreMovement()
			ai.ClearESP()
			S.FullBright = _F
			ai.ApplyGraphics("FullBright")
			for _, c in _ip(S.Connections) do
				_pc(function()
					c:Disconnect()
				end)
			end
			table.clear(S.Connections)
		end
		S.StepHooks = {}
		S.RenderHooks = {}
		S.UnloadHooks = {}
		S.Unloaded = _F
		local function am(an, ao)
			if S[an] ~= nil then
				return S[an]
			end
			local ap = aj and aj.Flags or {}
			if ap[an] ~= nil then
				return ap[an]
			end
			local aq = aj and aj.Options and aj.Options[an]
			if type(aq) == "table" and aq.Value ~= nil then
				return aq.Value
			end
			return ao
		end
		local an = {
			CLEAN_SLUG = "Blox_Fruits",
			Library = aj,
			Window = al,
			Tabs = ak,
			S = S,
			State = S,
			_G_Env = j,
			Exec = K,
			Net = Q,
			BF = BF,
			Data = ah,
			Workers = ai,
			PORTALS_BY_SEA = ag,
			safeCall = N,
			addConn = O,
			spawnLoop = P,
			getFlag = am,
			invokeCommF = X,
			fireCommE = Y,
			safeInvoke = V,
			safeFire = W,
			safeFireCD = ad,
			safeFirePP = ae,
			safeFireTI = af,
			Players = l,
			Workspace = o,
			ReplicatedStorage = u,
			RunService = A,
			TweenService = B,
			UserInputService = C,
			HttpService = D,
			TeleportService = E,
			Lighting = F,
			VirtualUser = G,
			LocalPlayer = I,
		}
		do
			local ao = (function()
				return function(ap)
					local aq = ap.Library
					local ar = ap.Window
					local as = ap.Tabs or {}
					local S = ap.S
					local at = ap.State or S
					local au = ap._G_Env
					local av = ap.Exec or {}
					local aw = ap.Net or {}
					local BF = ap.BF or {}
					local ax = ap.Data or {}
					local ay = ap.Workers or {}
					local az = ap.PORTALS_BY_SEA or {}
					local aA = ap.safeCall
					local aB = ap.addConn
					local aC = ap.getFlag
					local aD = ap.Players
					local aE = ap.Workspace
					local aF = ap.ReplicatedStorage
					local aG = ap.RunService
					local aH = ap.TweenService
					local aI = ap.UserInputService
					local aJ = ap.HttpService
					local aK = ap.TeleportService
					local aL = ap.Lighting
					local aM = ap.VirtualUser
					local aN = ap.LocalPlayer
					ap.Net = aw
					ap.BF = BF
					local aO = ap.NetExt or {}
					local aP = ap.CombatHooksExt or {}
					ap.NetExt = aO
					ap.CombatHooksExt = aP
					local aQ
					local aR
					local aS
					local aT
					local aU
					local aV
					local aW
					local aX
					local aY
					local aZ
					local a0
					local a1
					local a2
					local a3
					local a4
					local a5
					do
						local function a6()
							if type(au) == "table" then
								return au
							end
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, a7 = _pc(gg)
								if ok and type(a7) == "table" then
									return a7
								end
							end
							return nil
						end
						local a7 = a6()
						aQ = function(a8)
							if type(av) == "table" then
								local ev = _rg(av, a8)
								if ev ~= nil then
									return ev
								end
							end
							if type(a7) == "table" then
								local gv = _rg(a7, a8)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, a8)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						local a8 = aQ("cloneref") or aQ("clonereference")
						aR = function(a9)
							if _tf(a9) ~= "Instance" then
								return a9
							end
							if type(a8) == "function" then
								local ok, a_ = _pc(a8, a9)
								if ok and _tf(a_) == "Instance" then
									return a_
								end
							end
							return a9
						end
						aS = function(a9)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, a_ = _pc(game.GetService, game, a9)
							if ok and a_ ~= nil then
								return aR(a_)
							end
							return nil
						end
						a2 = aS("Stats")
						a3 = aS("CollectionService")
						a4 = aS("VirtualInputManager")
						a5 = aS("CoreGui")
						aT = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						aU = function()
							local a9 = 50
							if a2 then
								local a_, ba = _pc(function()
									return a2:FindFirstChild("Network")
								end)
								if a_ and ba then
									local bd = ba:FindFirstChild("ServerStatsItem")
									local be = bd and bd:FindFirstChild("Data Ping")
									if be and type(be.GetValue) == "function" then
										local bf, bg = _pc(be.GetValue, be)
										if bf and type(bg) == "number" and bg >= 0 then
											a9 = bg
											return a9
										end
									end
								end
							end
							if aN and type(aN.GetNetworkPing) == "function" then
								local a_, ba = _pc(aN.GetNetworkPing, aN)
								if a_ and type(ba) == "number" and ba >= 0 then
									a9 = ba * 1000
								end
							end
							return a9
						end
						aV = function(a9, a_, ba, bd)
							if aq and type(aq.Notify) == "function" then
								_pc(
									aq.Notify,
									aq,
									{ Title = _ts(a9 or "Katalyst"), Description = _ts(a_ or ""), Time = _tn(ba) or 3, Type = bd }
								)
							end
						end
						aW = function(a9)
							if not aq then
								return _F
							end
							if type(aq.Options) == "table" and aq.Options[a9] ~= nil then
								return _F
							end
							if type(aq.Toggles) == "table" and aq.Toggles[a9] ~= nil then
								return _F
							end
							return _T
						end
						aX = function(a9, fn)
							if not aq or type(fn) ~= "function" then
								return _F
							end
							local a_ = type(aq.Options) == "table" and aq.Options[a9] or nil
							local ba = type(aq.Toggles) == "table" and aq.Toggles[a9] or nil
							local bd = ba or a_
							if type(bd) ~= "table" then
								return _F
							end
							if type(bd.OnChanged) == "function" then
								_pc(bd.OnChanged, bd, fn)
								return _T
							end
							if type(bd.Callback) == "function" then
								local be = bd.Callback
								bd.Callback = function(v, ...)
									local bf = be(v, ...)
									if type(aA) == "function" then
										aA("FlagChange:" .. _ts(a9), fn, v)
									else
										_pc(fn, v)
									end
									return bf
								end
								return _T
							end
							return _F
						end
						S.Hooks = S.Hooks or {}
						a1 = S.Hooks
						a1.Originals = a1.Originals or {}
						a1.Installed = a1.Installed or {}
						a1.HookedFunctions = a1.HookedFunctions or {}
						a1.DisabledConnections = a1.DisabledConnections or {}
						a1.BypassLogs = a1.BypassLogs or {}
						a1.RemoteCache = a1.RemoteCache or {}
						a1.NetCache = a1.NetCache or {}
						a1.ValidatorHashes = a1.ValidatorHashes or {}
						a1.CombatControllers = a1.CombatControllers or {}
						a1.WeaponAssetCache = a1.WeaponAssetCache or {}
						a1.ModuleConns = a1.ModuleConns or {}
						a1.CreatedInstances = a1.CreatedInstances or {}
						a1.BringTracked = a1.BringTracked or {}
						a1.OriginalCollide = a1.OriginalCollide or {}
						a1.PingSamples = a1.PingSamples or {}
						a1.LastNotifyAt = a1.LastNotifyAt or {}
						a1.AttackSeq = a1.AttackSeq or 0
						a1.LastAttackAt = a1.LastAttackAt or 0
						a1.LastBringAt = a1.LastBringAt or 0
						a1.LastBusoAt = a1.LastBusoAt or 0
						a1.LastKenAt = a1.LastKenAt or 0
						a1.LastV3At = a1.LastV3At or 0
						a1.LastV4At = a1.LastV4At or 0
						a1.LastGCScanAt = a1.LastGCScanAt or 0
						a1.LastSkillUseAt = a1.LastSkillUseAt or 0
						a1.LastTweenAt = a1.LastTweenAt or 0
						a1.LastBypassAt = a1.LastBypassAt or 0
						a1.LastNotifClearAt = a1.LastNotifClearAt or 0
						a1.KenTest = a1.KenTest ~= _F
						a1.SafeModeActive = _F
						if S.AttackRange == nil then
							S.AttackRange = 60
						end
						if S.BringMobRadius == nil then
							S.BringMobRadius = 250
						end
						if S.AttackSpeed == nil then
							S.AttackSpeed = 0.06
						end
						if S.TweenSpeedNear == nil then
							S.TweenSpeedNear = S.TweenSpeed or 300
						end
						if S.TweenSpeedFar == nil then
							S.TweenSpeedFar = S.TweenSpeed or 300
						end
						if S.AttackNoCooldown == nil then
							S.AttackNoCooldown = _T
						end
						if S.AutoFruitLeftClick == nil then
							S.AutoFruitLeftClick = _T
						end
						if S.SuppressSkillLocked == nil then
							S.SuppressSkillLocked = _T
						end
						if S.AimPrediction == nil then
							S.AimPrediction = _T
						end
						if S.HakiStage == nil then
							S.HakiStage = 5
						end
						if S.SelectedMasterySkills == nil then
							S.SelectedMasterySkills = S.MasterySkills or { Z = _T, X = _T, C = _T, V = _F, F = _F }
						end
						aY = function(a9, a_)
							if not a_ then
								return nil
							end
							local ba = a1.ModuleConns[a9]
							if ba then
								_pc(function()
									ba:Disconnect()
								end)
							end
							a1.ModuleConns[a9] = a_
							return a_
						end
						aZ = function(a9)
							local a_ = a1.ModuleConns[a9]
							if a_ then
								_pc(function()
									a_:Disconnect()
								end)
								a1.ModuleConns[a9] = nil
							end
						end
						a0 = function(a9, a_)
							_tin(a1.BypassLogs, _sf("[%.2f][%s] %s", aT(), _ts(a9), _ts(a_)))
							if #a1.BypassLogs > 250 then
								_trm(a1.BypassLogs, 1)
							end
						end
						aO.resolveExec = aQ
						aO.clonerefSafe = aR
						aO.getServiceSafe = aS
						aO.nowTime = aT
						aO.getPingMs = aU
						aO.notifySafe = aV
						aO.canAddFlag = aW
						aO.hookFlagChange = aX
						aO.trackModConn = aY
						aO.clearModConn = aZ
						aO.logHookEvent = a0
					end
					do
						local a6 = {
							StartQuest = { kind = "InvokeServer", args = { "questName", "questIndex" } },
							AbandonQuest = { kind = "InvokeServer", args = {} },
							BartiloQuestProgress = { kind = "InvokeServer", args = { "Bartilo" } },
							CDKQuest = { kind = "InvokeServer", args = { "OpenDoor|Progress|StartTrial", "boolOrTrial" } },
							EliteHunter = { kind = "InvokeServer", args = { "Progress?" } },
							PlayerHunter = { kind = "InvokeServer", args = {} },
							RaceV4Progress = { kind = "InvokeServer", args = { "Begin|Check|Teleport" } },
							UpgradeRace = { kind = "InvokeServer", args = { "Buy" } },
							HornedMan = { kind = "InvokeServer", args = { "Bet" } },
							MysteriousMan = { kind = "InvokeServer", args = { "2" } },
							LegendarySwordDealer = { kind = "InvokeServer", args = { "1|2|3|Buy", "swordName?" } },
							gravestoneEvent = { kind = "InvokeServer", args = { "1" } },
							soulGuitarBuy = { kind = "InvokeServer", args = { "true" } },
							CakePrinceSpawner = { kind = "InvokeServer", args = { "true?" } },
							InfoLeviathan = { kind = "InvokeServer", args = { "1|2" } },
							Bones = { kind = "InvokeServer", args = { "Check|Buy", "1?", "1?" } },
							Buso = { kind = "InvokeServer", args = {} },
							BuyHaki = { kind = "InvokeServer", args = { "Geppo|Buso|Soru" } },
							KenTalk = { kind = "InvokeServer", args = { "Buy" } },
							KenTalk2 = { kind = "InvokeServer", args = {} },
							SetHakiStage = { kind = "InvokeServer", args = { "stage" } },
							BuyBlackLeg = { kind = "InvokeServer", args = {} },
							BuyElectro = { kind = "InvokeServer", args = {} },
							BuyFishmanKarate = { kind = "InvokeServer", args = {} },
							BlackbeardReward = { kind = "InvokeServer", args = { "DragonClaw|Slingshot|Microchip", "2" } },
							BuySuperhuman = { kind = "InvokeServer", args = {} },
							BuyDeathStep = { kind = "InvokeServer", args = {} },
							BuySharkmanKarate = { kind = "InvokeServer", args = {} },
							BuyElectricClaw = { kind = "InvokeServer", args = {} },
							BuyDragonTalon = { kind = "InvokeServer", args = {} },
							BuyGodhuman = { kind = "InvokeServer", args = {} },
							BuySanguineArt = { kind = "InvokeServer", args = {} },
							ColorsDealer = { kind = "InvokeServer", args = { "2" } },
							Ectoplasm = { kind = "InvokeServer", args = { "Buy|Change", "1|2|4" } },
							CyborgTrainer = { kind = "InvokeServer", args = { "Buy" } },
							getInventory = { kind = "InvokeServer", args = {} },
							getTitles = { kind = "InvokeServer", args = { "true" } },
							GetFruits = { kind = "InvokeServer", args = { "advancedStock?" } },
							LoadFruit = { kind = "InvokeServer", args = { "fruitName" } },
							StoreFruit = { kind = "InvokeServer", args = { "origName", "tool" } },
							PurchaseRawFruit = { kind = "InvokeServer", args = { "fruitName", "bool" } },
							Cousin = { kind = "InvokeServer", args = { "Buy" } },
							RaidsNpc = { kind = "InvokeServer", args = { "Select", "chipName" } },
							Awakener = { kind = "InvokeServer", args = { "Check|Awaken" } },
							CraftItem = { kind = "InvokeServer", args = { "Craft", "recipeName" } },
							BuyItem = { kind = "InvokeServer", args = { "itemName" } },
							LoadItem = { kind = "InvokeServer", args = { "itemName" } },
							BuyBoat = { kind = "InvokeServer", args = { "boatName" } },
							AddPoint = { kind = "InvokeServer", args = { "statName", "amount" } },
							SetTeam = { kind = "InvokeServer", args = { "Marines|Pirates" } },
							EnablePvp = { kind = "InvokeServer", args = {} },
							AcceptAlly = { kind = "InvokeServer", args = { "playerName" } },
							TravelMain = { kind = "InvokeServer", args = {} },
							TravelDressrosa = { kind = "InvokeServer", args = {} },
							TravelZou = { kind = "InvokeServer", args = {} },
							requestEntrance = { kind = "InvokeServer", args = { "portalVector3" } },
						}
						local a7 = {
							Ken = { kind = "FireServer", args = { "true|false" } },
							ActivateAbility = { kind = "FireServer", args = {} },
							Buso = { kind = "FireServer", args = {} },
							Dodge = { kind = "FireServer", args = {} },
						}
						local a8 = {
							["RE/RegisterAttack"] = {
								class = "RemoteEvent",
								mode = "FireServer",
								rateDefault = 0.4,
								description = "Combat swing registration gate",
							},
							["RE/RegisterHit"] = {
								class = "RemoteEvent",
								mode = "FireServer",
								description = "Hitbox target batch registration (primaryPart, {{model, part}...})",
							},
							["RE/ShootGunEvent"] = {
								class = "RemoteEvent",
								mode = "FireServer",
								description = "Gun projectile aim vector & target registration",
							},
							["RE/TouchKitsuneStatue"] = {
								class = "RemoteEvent",
								mode = "FireServer",
								description = "Kitsune Shrine touch event",
							},
							["RF/KitsuneStatuePray"] = {
								class = "RemoteFunction",
								mode = "InvokeServer",
								description = "Kitsune Shrine Azure Ember trade/pray",
							},
							["RF/Craft"] = {
								class = "RemoteFunction",
								mode = "InvokeServer",
								description = "Volcanic Magnet & Fishing Bait crafting",
							},
							["RF/JobsRemoteFunction"] = {
								class = "RemoteFunction",
								mode = "InvokeServer",
								description = "Fishing NPC quest & sell fish handler",
							},
							["RF/DragonHunter"] = {
								class = "RemoteFunction",
								mode = "InvokeServer",
								description = "Dragon Hunter quest request/claim",
							},
							["RF/InteractDragonQuest"] = {
								class = "RemoteFunction",
								mode = "InvokeServer",
								description = "Dragon Wizard & Uzoth upgrade interactions",
							},
							["RF/FruitCustomizerRF"] = {
								class = "RemoteFunction",
								mode = "InvokeServer",
								description = "AuraSkin equip & fruit customization",
							},
							["RF/SubmarineWorkerSpeak"] = {
								class = "RemoteFunction",
								mode = "InvokeServer",
								description = "Submerged Island travel dialogue",
							},
						}
						local a9 = {
							VolcanicMagnet = { remote = "RF/Craft", args = { "PossibleHardcode", "Volcanic Magnet" } },
							SharkToothNecklace = { remote = "CommF_", args = {
								"CraftItem",
								"Craft",
								"SharkToothNecklace",
							} },
							TerrorJaw = { remote = "CommF_", args = { "CraftItem", "Craft", "TerrorJaw" } },
							SharkAnchor = { remote = "CommF_", args = { "CraftItem", "Craft", "SharkAnchor" } },
							LeviathanCrown = { remote = "CommF_", args = { "CraftItem", "Craft", "LeviathanCrown" } },
							LeviathanShield = { remote = "CommF_", args = { "CraftItem", "Craft", "LeviathanShield" } },
							LeviathanBoat = { remote = "CommF_", args = { "CraftItem", "Craft", "LeviathanBoat" } },
							DinoHood = { remote = "CommF_", args = { "CraftItem", "Craft", "DinoHood" } },
							TRexSkull = { remote = "CommF_", args = { "CraftItem", "Craft", "TRexSkull" } },
							Dragonheart = { remote = "CommF_", args = { "CraftItem", "Craft", "Dragonheart" } },
							Dragonstorm = { remote = "CommF_", args = { "CraftItem", "Craft", "Dragonstorm" } },
							LegendaryScroll = { remote = "CommF_", args = { "CraftItem", "Craft", "LegendaryScroll" } },
							MythicalScroll = { remote = "CommF_", args = { "CraftItem", "Craft", "MythicalScroll" } },
						}
						aO.COMMF_COMMANDS = a6
						aO.COMME_COMMANDS = a7
						aO.NET_SIGNATURES = a8
						aO.CRAFT_RECIPES = a9
						local function a_(ba)
							return _tf(ba) == "Instance" and ba.Parent ~= nil
						end
						function aO.GetRemotesFolder()
							local ba = a1.RemoteCache.RemotesFolder
							if a_(ba) then
								return ba
							end
							if not aF then
								return nil
							end
							local bd = aF:FindFirstChild("Remotes")
							if bd then
								a1.RemoteCache.RemotesFolder = bd
							end
							return bd
						end
						function aO.GetCommF(ba)
							local bd = a1.RemoteCache.CommF_
							if a_(bd) then
								return bd
							end
							local be = aO.GetRemotesFolder()
							if not be and ba and aF then
								be = aF:WaitForChild("Remotes", ba)
							end
							if not be then
								return nil
							end
							local cf = be:FindFirstChild("CommF_")
							if not cf and ba then
								cf = be:WaitForChild("CommF_", ba)
							end
							if cf then
								a1.RemoteCache.CommF_ = cf
								aw.CommF = cf
							end
							return cf
						end
						function aO.GetCommE(ba)
							local bd = a1.RemoteCache.CommE
							if a_(bd) then
								return bd
							end
							local be = aO.GetRemotesFolder()
							if not be and ba and aF then
								be = aF:WaitForChild("Remotes", ba)
							end
							if not be then
								return nil
							end
							local ce = be:FindFirstChild("CommE")
							if not ce and ba then
								ce = be:WaitForChild("CommE", ba)
							end
							if ce then
								a1.RemoteCache.CommE = ce
								aw.CommE = ce
							end
							return ce
						end
						function aO.GetRedeemRemote()
							local ba = a1.RemoteCache.Redeem
							if a_(ba) then
								return ba
							end
							local bd = aO.GetRemotesFolder()
							local rd = bd and bd:FindFirstChild("Redeem") or nil
							if rd then
								a1.RemoteCache.Redeem = rd
								aw.Redeem = rd
							end
							return rd
						end
						function aO.GetServerBrowser()
							local ba = a1.RemoteCache.ServerBrowser
							if a_(ba) then
								return ba
							end
							local sb = aF and aF:FindFirstChild("__ServerBrowser") or nil
							if sb then
								a1.RemoteCache.ServerBrowser = sb
								aw.ServerBrowser = sb
							end
							return sb
						end
						function aO.GetFishingRequest()
							local ba = a1.RemoteCache.FishingRequest
							if a_(ba) then
								return ba
							end
							local fr = aF and aF:FindFirstChild("FishReplicated") or nil
							local bd = fr and fr:FindFirstChild("FishingRequest") or nil
							if bd then
								a1.RemoteCache.FishingRequest = bd
								aw.FishingRequest = bd
							end
							return bd
						end
						function aO.GetNetFolder(ba)
							local bd = a1.RemoteCache.NetFolder
							if a_(bd) then
								return bd
							end
							if not aF then
								return nil
							end
							local be = aF:FindFirstChild("Modules")
							if not be and ba then
								be = aF:WaitForChild("Modules", ba)
							end
							local bf = be and be:FindFirstChild("Net") or nil
							if not bf and be and ba then
								bf = be:WaitForChild("Net", ba)
							end
							if bf then
								a1.RemoteCache.NetFolder = bf
								aw.NetFolder = bf
							end
							return bf
						end
						function aO.GetNetRemote(ba, bd)
							if type(ba) ~= "string" or ba == "" then
								return nil
							end
							local be = a1.NetCache[ba]
							if a_(be) then
								return be
							end
							local bf = aO.GetNetFolder(bd)
							if not bf then
								return nil
							end
							local r = bf:FindFirstChild(ba)
							if not r and bd then
								r = bf:WaitForChild(ba, bd)
							end
							if r then
								a1.NetCache[ba] = r
								local bg = ba:gsub("/", "")
								aw[bg] = r
							end
							return r
						end
						function aO.RefreshNetCache()
							table.clear(a1.NetCache)
							table.clear(a1.RemoteCache)
							aO.GetCommF()
							aO.GetCommE()
							aO.GetRedeemRemote()
							aO.GetServerBrowser()
							aO.GetFishingRequest()
							for ba in _pr(a8) do
								aO.GetNetRemote(ba)
							end
							return aw
						end
						function aO.SafeInvoke(ba, ...)
							if not ba or _tf(ba) ~= "Instance" or _tf(ba.InvokeServer) ~= "function" then
								return nil, _F
							end
							local bd = table.pack(...)
							local ok, be = _pc(function()
								return ba:InvokeServer(table.unpack(bd, 1, bd.n))
							end)
							if ok then
								return be, _T
							end
							return nil, _F
						end
						function aO.SafeFire(ba, ...)
							if not ba or _tf(ba) ~= "Instance" or _tf(ba.FireServer) ~= "function" then
								return _F
							end
							local bd = table.pack(...)
							local ok = _pc(function()
								ba:FireServer(table.unpack(bd, 1, bd.n))
							end)
							return ok
						end
						function aO.InvokeCommF(...)
							local cf = aO.GetCommF()
							if not cf then
								return nil, _F
							end
							return aO.SafeInvoke(cf, ...)
						end
						function aO.FireCommE(...)
							local ce = aO.GetCommE()
							if not ce then
								return _F
							end
							return aO.SafeFire(ce, ...)
						end
						function aO.InvokeNet(ba, ...)
							local r = aO.GetNetRemote(ba)
							if not r then
								return nil, _F
							end
							return aO.SafeInvoke(r, ...)
						end
						function aO.FireNet(ba, ...)
							local r = aO.GetNetRemote(ba)
							if not r then
								return _F
							end
							return aO.SafeFire(r, ...)
						end
						local ba = aQ("fireclickdetector")
						local bd = aQ("fireproximityprompt")
						local be = aQ("firetouchinterest")
						function aO.SafeFireClick(bf)
							if _tf(bf) ~= "Instance" or type(ba) ~= "function" then
								return _F
							end
							local cd = bf:IsA("ClickDetector") and bf or bf:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							local ok = _pc(ba, cd)
							return ok
						end
						function aO.SafeFirePrompt(bf, bg)
							if _tf(bf) ~= "Instance" or type(bd) ~= "function" then
								return _F
							end
							local pp = bf:IsA("ProximityPrompt") and bf
								or bf:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not pp then
								return _F
							end
							local ok = _pc(bd, pp, bg ~= nil and bg or 0)
							return ok
						end
						function aO.SafeFireTouch(bf, bg)
							if type(be) ~= "function" then
								return _F
							end
							local bh = aN and aN.Character or nil
							local bi = bh and bh:FindFirstChild("HumanoidRootPart") or nil
							if not bi then
								return _F
							end
							local bj = nil
							if _tf(bf) == "Instance" then
								if bf:IsA("BasePart") then
									bj = bf
								else
									bj = bf:FindFirstChildWhichIsA("BasePart", _T)
								end
							end
							if not bj then
								return _F
							end
							if bg ~= nil then
								return _pc(be, bi, bj, bg)
							end
							local bk = _pc(be, bi, bj, 0)
							_tkw()
							local bl = _pc(be, bi, bj, 1)
							return bk and bl
						end
						local bf = 2166136261
						local bg = 16777619
						function aO.HashString32(bh)
							local s = _ts(bh or "")
							local h = bf
							for i = 1, #s do
								h = bit32.bxor(h, string.byte(s, i))
								h = (h * bg) % 4294967296
							end
							return h
						end
						function aO.SamplePing(bh)
							local p = aU()
							_tin(a1.PingSamples, p)
							local bi = bh or 16
							while #a1.PingSamples > bi do
								_trm(a1.PingSamples, 1)
							end
							local bj = 0
							for _, v in _ip(a1.PingSamples) do
								bj += v
							end
							local bk = (#a1.PingSamples > 0) and (bj / #a1.PingSamples) or p
							return p, bk
						end
						function aO.ComputeValidatorHash(bh, bi, bj)
							a1.AttackSeq += 1
							local bk, bl = aO.SamplePing(12)
							local bm = aN and aN.UserId or 0
							local ts = _mf(aT() * 1000)
							local bn = _sf(
								"%s|%d|%d|%d|%d|%s",
								_ts(bh or "ATK"),
								bm,
								a1.AttackSeq,
								_tn(bi) or 0,
								_mf(bl),
								_ts(bj or "")
							)
							local bo = aO.HashString32(bn)
							local bq = _sf("%08x", bo)
							a1.ValidatorHashes.LastTag = bh
							a1.ValidatorHashes.LastHash = bq
							a1.ValidatorHashes.LastHashInt = bo
							a1.ValidatorHashes.LastPingMs = bk
							a1.ValidatorHashes.LastAvgPingMs = bl
							a1.ValidatorHashes.LastTimestampMs = ts
							return bq, bo, bk
						end
						function aO.GetLatencyAdjustedDelay(bh)
							local d = _tn(bh) or S.AttackSpeed or 0.06
							local bi = aU()
							local bj = _mc(bi / 1000, 0, 0.12) * 0.25
							return _mx(0.02, d - bj * 0.15)
						end
						function aO.GetValidatorTelemetry()
							return {
								AttackSeq = a1.AttackSeq,
								LastHash = a1.ValidatorHashes.LastHash or "00000000",
								LastPingMs = a1.ValidatorHashes.LastPingMs or aU(),
								LastAvgPingMs = a1.ValidatorHashes.LastAvgPingMs or aU(),
								CachedNetCount = (function()
									local c = 0
									for _ in _pr(a1.NetCache) do
										c += 1
									end
									return c
								end)(),
							}
						end
						aO.RefreshNetCache()
					end
					do
						local a6 = aQ("hookmetamethod")
						local a7 = aQ("hookfunction") or aQ("replaceclosure")
						local a8 = aQ("newcclosure") or function(fn)
							return fn
						end
						local a9 = aQ("checkcaller") or function()
							return _F
						end
						local a_ = aQ("getnamecallmethod") or function()
							return ""
						end
						local ba = aQ("islclosure") or function()
							return _T
						end
						local bd = aQ("getgc")
						local be = aQ("filtergc")
						local bf = aQ("getconnections")
						local bg = aQ("getupvalues") or (debug and debug.getupvalues)
						local bh = aQ("setupvalue") or (debug and debug.setupvalue)
						local bi = aQ("getconstants") or (debug and debug.getconstants)
						local bj = aQ("getinfo") or (debug and debug.getinfo)
						local bk = aQ("getthreadidentity") or aQ("getidentity")
						local bl = aQ("setthreadidentity") or aQ("set_thread_identity") or aQ("setthreadcontext")
						local bm = aQ("getcallingscript")
						function aP.SafeRequire(bn, bo)
							if _tf(bn) ~= "Instance" or not bn:IsA("ModuleScript") then
								return nil, _F
							end
							local bq = 8
							if type(bk) == "function" then
								local br, bs = _pc(bk)
								if br and type(bs) == "number" then
									bq = bs
								end
							end
							local br = _tn(bo) or bq
							local bs = _F
							local bt, bu = _F, nil
							_tks(function()
								if type(bl) == "function" and br ~= bq then
									_pc(bl, br)
								end
								bt, bu = _pc(require, bn)
								if type(bl) == "function" and br ~= bq then
									_pc(bl, bq)
								end
								bs = _T
							end)
							local bw = aT()
							while not bs and (aT() - bw) < 15 do
								_tkw()
							end
							if type(bl) == "function" then
								_pc(bl, bq)
							end
							if bs and bt then
								return bu, _T
							end
							return nil, _F
						end
						function aP.BuildSilentAimTarget(bn)
							local bo = aN and aN.Character or nil
							local bq = bo and bo:FindFirstChild("HumanoidRootPart") or nil
							if not bq then
								return nil, nil
							end
							local br = nil
							local bs = aE and aE:FindFirstChild("Characters") or nil
							if type(bn) == "string" and bn ~= "" then
								local bt = aD and aD:FindFirstChild(bn) or nil
								if bt and bt ~= aN and bt.Character then
									local ph = bt.Character:FindFirstChildOfClass("Humanoid")
									local pr = bt.Character:FindFirstChild("HumanoidRootPart")
									if ph and pr and ph.Health > 0 then
										br = bt.Character
									end
								elseif bs then
									local cm = bs:FindFirstChild(bn)
									local ch = cm and cm:FindFirstChildOfClass("Humanoid")
									local cr = cm and cm:FindFirstChild("HumanoidRootPart")
									if ch and cr and ch.Health > 0 then
										br = cm
									end
								end
							end
							if not br and aD then
								local bt = math.huge
								for _, bu in _ip(aD:GetPlayers()) do
									if bu ~= aN and bu.Character then
										local bw = (aN.Team ~= nil and bu.Team == aN.Team)
										if not bw then
											local ph = bu.Character:FindFirstChildOfClass("Humanoid")
											local pr = bu.Character:FindFirstChild("HumanoidRootPart")
											if ph and pr and ph.Health > 0 then
												local d = (bq.Position - pr.Position).Magnitude
												if d < bt then
													bt = d
													br = bu.Character
												end
											end
										end
									end
								end
							end
							if not br then
								return nil, nil
							end
							local bt = br:FindFirstChild("HumanoidRootPart") or br:FindFirstChild("Head")
							if not bt then
								return nil, nil
							end
							local bu = bt.Position
							if S.AimPrediction then
								local bw = bt.AssemblyLinearVelocity
								local bx = _mc(aU() / 1000, 0.02, 0.22)
								bu = bu + bw * bx
							end
							return br, bu
						end
						function aP.InstallNamecallHook()
							if a1.Installed.Namecall or type(a6) ~= "function" then
								return a1.Installed.Namecall == _T
							end
							if S.Saved then
								S.Saved.HooksInstalled = _T
							end
							a1.Installed.Namecall = _T
							local bn = nil
							local bo, bq = _pc(function()
								return a6(
									game,
									"__namecall",
									a8(function(self, ...)
										if S.Alive and not S.Unloaded and not a9() then
											local br = _ts(a_())
											if S.AntiKick and self == aN and br:lower() == "kick" then
												local bs = aT()
												if (bs - (a1.LastNotifyAt.AntiKick or 0)) > 2 then
													a1.LastNotifyAt.AntiKick = bs
													task.defer(function()
														aV("Katalyst", "Blocked a kick", 3, "Info")
													end)
												end
												a0("AntiKick", "Blocked client-side Kick call")
												return nil
											end
											if br == "FireServer" then
												local bs = ""
												local bt, nm = _pc(function()
													return self and self.Name or ""
												end)
												if bt then
													bs = _ts(nm)
												end
												if bs == "RE/RegisterAttack" or bs == "RE/RegisterHit" then
													a1.ValidatorHashes.LastGameAttackAt = aT()
												end
												local bu = S.AimbotSkills
													or S.AimbotClosest
													or S.AimbotPlayer
													or S.AimbotGuns
												if
													bu
													and (
														bs == "RE/ShootGunEvent"
														or bs == "RemoteEvent"
														or bs == "LeftClickRemote"
													)
												then
													local bw = (S.AimbotPlayer and S.SelectTargetPlayer ~= "")
															and S.SelectTargetPlayer
														or nil
													local _, bx = aP.BuildSilentAimTarget(bw)
													if bx then
														local by = table.pack(...)
														local bz = _F
														if _tf(by[1]) == "Vector3" then
															by[1] = bx
															bz = _T
														elseif _tf(by[1]) == "CFrame" then
															by[1] = _cf(by[1].Position, bx)
															bz = _T
														elseif _tf(by[2]) == "Vector3" then
															by[2] = bx
															bz = _T
														end
														if bz and bn then
															return bn(self, table.unpack(by, 1, by.n))
														end
													end
												end
											end
										end
										if bn then
											return bn(self, ...)
										end
										return nil
									end)
								)
							end)
							if bo and type(bq) == "function" then
								bn = bq
								a1.Originals.Namecall = bq
								a0("Namecall", "Installed unified __namecall hook")
								return _T
							end
							a1.Installed.Namecall = _F
							if S.Saved then
								S.Saved.HooksInstalled = _F
							end
							return _F
						end
						function aP.UninstallNamecallHook()
							if not a1.Installed.Namecall then
								return _F
							end
							if type(a6) == "function" and type(a1.Originals.Namecall) == "function" then
								_pc(a6, game, "__namecall", a1.Originals.Namecall)
							end
							a1.Installed.Namecall = _F
							if S.Saved then
								S.Saved.HooksInstalled = _F
							end
							a0("Namecall", "Restored original __namecall")
							return _T
						end
						function aP.InstallFunctionHooks()
							if a1.Installed.FunctionHooks or type(a7) ~= "function" then
								return a1.Installed.FunctionHooks == _T
							end
							a1.Installed.FunctionHooks = _T
							if aN and type(aN.Kick) == "function" then
								local bn, bo = _pc(function()
									return a7(
										aN.Kick,
										a8(function(self, ...)
											if
												S.Alive
												and not S.Unloaded
												and S.AntiKick
												and self == aN
												and not a9()
											then
												a0("KickFunc", "Suppressed direct Kick function call")
												return nil
											end
											if a1.Originals.Kick then
												return a1.Originals.Kick(self, ...)
											end
											return nil
										end)
									)
								end)
								if bn and type(bo) == "function" then
									a1.Originals.Kick = bo
									_tin(a1.HookedFunctions, { target = aN.Kick, original = bo })
								end
							end
							a0("FunctionHooks", "Installed direct function hooks")
							return _T
						end
						function aP.UninstallFunctionHooks()
							if not a1.Installed.FunctionHooks then
								return _F
							end
							if type(a7) == "function" then
								for _, bn in _ip(a1.HookedFunctions) do
									if bn.target and bn.original then
										_pc(a7, bn.target, bn.original)
									end
								end
							end
							table.clear(a1.HookedFunctions)
							a1.Originals.Kick = nil
							a1.Installed.FunctionHooks = _F
							a0("FunctionHooks", "Restored hooked functions")
							return _T
						end
						function aP.ScanCombatFramework(bn)
							local bo = aT()
							if
								not bn
								and (bo - (a1.LastGCScanAt or 0)) < 2.5
								and a1.CombatControllers.ActiveController
							then
								return a1.CombatControllers
							end
							a1.LastGCScanAt = bo
							local bq = {
								ActiveController = nil,
								CombatFramework = nil,
								RigController = nil,
								CameraShaker = nil,
								WeaponAssetCache = nil,
								BladesCount = 0,
							}
							local function br(bs)
								if type(bs) ~= "table" then
									return
								end
								local ac = _rg(bs, "activeController")
								if type(ac) == "table" then
									bq.CombatFramework = bq.CombatFramework or bs
									bq.ActiveController = bq.ActiveController or ac
									local bt = _rg(ac, "blades")
									if type(bt) == "table" then
										bq.BladesCount = #bt
									end
								end
								if _rg(bs, "hitboxMagnitude") ~= nil and type(_rg(bs, "attack")) == "function" then
									bq.ActiveController = bq.ActiveController or bs
								end
								if
									type(_rg(bs, "getBladeHits")) == "function"
									or type(_rg(bs, "playAnimation")) == "function"
								then
									bq.RigController = bq.RigController or bs
								end
								if
									type(_rg(bs, "ShakeOnce")) == "function"
									and type(_rg(bs, "StopSustained")) == "function"
								then
									bq.CameraShaker = bq.CameraShaker or bs
								end
								if _rg(bs, "SwordSlash") ~= nil or _rg(bs, "WeaponAssetCache") ~= nil then
									bq.WeaponAssetCache = bq.WeaponAssetCache or bs
								end
							end
							if type(be) == "function" then
								local bs, bt = _pc(be, "table", { Keys = { "activeController" } })
								if bs and type(bt) == "table" then
									for _, t in _ip(bt) do
										br(t)
									end
								end
								local bu, bw = _pc(be, "table", { Keys = { "hitboxMagnitude", "attack" } })
								if bu and type(bw) == "table" then
									for _, t in _ip(bw) do
										br(t)
									end
								end
							end
							if not bq.ActiveController and type(bd) == "function" then
								local bs, gc = _pc(bd, _T)
								if bs and type(gc) == "table" then
									for _, bt in _ip(gc) do
										if type(bt) == "table" then
											br(bt)
											if bq.ActiveController and bq.RigController then
												break
											end
										end
									end
								end
							end
							a1.CombatControllers = bq
							if bq.WeaponAssetCache then
								a1.WeaponAssetCache = bq.WeaponAssetCache
							end
							return bq
						end
						function aP.InspectEquippedToolConnections()
							local bn = aN and aN.Character or nil
							local bo = bn and bn:FindFirstChildOfClass("Tool") or nil
							if not bo or type(bf) ~= "function" then
								return {}
							end
							local bq = {}
							local br, bs = _pc(bf, bo.Activated)
							if not br or type(bs) ~= "table" then
								return bq
							end
							for bt, bu in _ip(bs) do
								local fn = bu and bu.Function
								if type(fn) == "function" then
									local bw = {
										index = bt,
										enabled = bu.Enabled,
										closureSlotCount = 0,
										hasLClosure = type(ba) == "function" and ba(fn) or _F,
									}
									if type(bg) == "function" then
										local bx, by = _pc(bg, fn)
										if bx and type(by) == "table" then
											bw.closureSlotCount = #by
											for _, bz in _pr(by) do
												if type(bz) == "table" and _rg(bz, "activeController") then
													a1.CombatControllers.CombatFramework = bz
													a1.CombatControllers.ActiveController = _rg(bz, "activeController")
												end
											end
										end
									end
									_tin(bq, bw)
								end
							end
							return bq
						end
						function aP.SetAntiAFKConnections(bn)
							if not aN or type(bf) ~= "function" then
								return _F
							end
							if bn then
								local ok, bo = _pc(bf, aN.Idled)
								if ok and type(bo) == "table" then
									for _, bq in _ip(bo) do
										if bq and bq.Enabled and type(bq.Disable) == "function" then
											local br = _pc(bq.Disable, bq)
											if br then
												_tin(a1.DisabledConnections, bq)
											end
										end
									end
									return _T
								end
							else
								for _, bo in _ip(a1.DisabledConnections) do
									if bo and type(bo.Enable) == "function" then
										_pc(bo.Enable, bo)
									end
								end
								table.clear(a1.DisabledConnections)
								return _T
							end
							return _F
						end
						function aP.StepSuppressNotifications()
							if not S.SuppressSkillLocked then
								return
							end
							if not (S.AutoFarmMastery or aC("Auto_Farm_Mastery", _F)) then
								return
							end
							local bn = aT()
							if (bn - (a1.LastNotifClearAt or 0)) < 0.25 then
								return
							end
							a1.LastNotifClearAt = bn
							local pg = aN and aN:FindFirstChild("PlayerGui") or nil
							local bo = pg and pg:FindFirstChild("Notifications") or nil
							if not bo then
								return
							end
							for _, bq in _ip(bo:GetChildren()) do
								if bq.Name == "NotificationTemplate" then
									local br, bs = _pc(function()
										return bq.Text
									end)
									if br and type(bs) == "string" and _sfi(bs, "Skill locked!", 1, _T) then
										_pc(function()
											bq:Destroy()
										end)
									end
								end
							end
						end
						function aP.UninstallAllHooks()
							aP.UninstallNamecallHook()
							aP.UninstallFunctionHooks()
							aP.SetAntiAFKConnections(_F)
						end
						if S.AntiKick or S.AimbotClosest or S.AimbotSkills or S.AimbotGuns then
							aP.InstallNamecallHook()
						end
						if S.AntiAFK then
							aP.SetAntiAFKConnections(_T)
						end
					end
					do
						local a6 = aQ("sethiddenproperty")
						local a7 = {
							"HumanoidRootPart",
							"Head",
							"UpperTorso",
							"Torso",
							"RightLowerArm",
							"RightUpperArm",
							"RightHand",
						}
						local function a8(a9)
							if not a9 then
								return nil
							end
							for _, a_ in _ip(a7) do
								local p = a9:FindFirstChild(a_)
								if p and p:IsA("BasePart") then
									return p
								end
							end
							return a9:FindFirstChildWhichIsA("BasePart")
						end
						local function a9(a_)
							if not a_ or _tf(a_) ~= "Instance" or not a_.Parent then
								return _F
							end
							local ba = a_:FindFirstChildOfClass("Humanoid")
							local bd = a_:FindFirstChild("HumanoidRootPart") or a_:FindFirstChildWhichIsA("BasePart")
							return ba ~= nil and bd ~= nil and ba.Health > 0
						end
						function aP.GetNearbyTargets(a_, ba, bd)
							local be = {}
							if not a_ then
								return be
							end
							local bf = aN and aN.Character or nil
							local bg = bf and bf:FindFirstChild("HumanoidRootPart") or nil
							local bh = bd or (bg and bg.Position)
							if _tf(bh) ~= "Vector3" then
								return be
							end
							local bi = _tn(ba) or _tn(S.AttackRange) or 60
							for _, bj in _ip(a_:GetChildren()) do
								if bj ~= bf and a9(bj) then
									local bk = a8(bj)
									if bk then
										local bl = (bh - bk.Position).Magnitude
										if bl <= bi then
											_tin(be, { model = bj, part = bk, dist = bl })
										end
									end
								end
							end
							table.sort(be, function(a, b)
								return a.dist < b.dist
							end)
							return be
						end
						function aP.GetAllTargets(a_, ba, bd)
							a_ = a_ or (aN and aN.Character) or nil
							local be = a_ and a_:FindFirstChild("HumanoidRootPart") or nil
							if not be then
								return {}
							end
							local bf = _tn(bd) or _tn(S.AttackRange) or 60
							local bg = {}
							local bh = aE and aE:FindFirstChild("Enemies") or nil
							if bh then
								local bi = aP.GetNearbyTargets(bh, bf, be.Position)
								for _, bj in _ip(bi) do
									_tin(bg, bj)
								end
							end
							if ba then
								local bi = aE and aE:FindFirstChild("Characters") or nil
								if bi then
									local bj = aP.GetNearbyTargets(bi, bf, be.Position)
									for _, bk in _ip(bj) do
										local bl = aD and aD:GetPlayerFromCharacter(bk.model) or nil
										local bm = bl and aN and aN.Team ~= nil and bl.Team == aN.Team
										if not bm then
											_tin(bg, bk)
										end
									end
								end
							end
							table.sort(bg, function(a, b)
								return a.dist < b.dist
							end)
							return bg
						end
						function aP.GetTargetParts(a_)
							local ba = {}
							if type(a_) ~= "table" then
								return ba
							end
							for _, bd in _ip(a_) do
								local be = bd
								local bf = nil
								if type(bd) == "table" then
									if bd.model then
										be = bd.model
										bf = bd.part
									elseif bd[1] then
										be = bd[1]
										bf = bd[2]
									end
								end
								if _tf(be) == "Instance" and a9(be) then
									bf = (_tf(bf) == "Instance" and bf:IsA("BasePart") and bf) or a8(be)
									if bf then
										_tin(ba, { be, bf })
									end
								end
							end
							return ba
						end
						function aP.AttackNoCoolDown()
							if not S.AttackNoCooldown then
								return _F
							end
							local cf = aP.ScanCombatFramework(_F)
							local ac = cf and cf.ActiveController
							if type(ac) ~= "table" then
								return _F
							end
							_pc(function()
								if _rg(ac, "timeToNextAttack") ~= nil then
									ac.timeToNextAttack = 0
								end
								if _rg(ac, "timeToNextBlock") ~= nil then
									ac.timeToNextBlock = 0
								end
								if _rg(ac, "attacking") ~= nil then
									ac.attacking = _F
								end
								if _rg(ac, "blocking") ~= nil then
									ac.blocking = _F
								end
								if _rg(ac, "hitboxMagnitude") ~= nil then
									ac.hitboxMagnitude = _mx(_tn(S.AttackRange) or 60, 60)
								end
								if type(_rg(ac, "increment")) == "number" then
									ac.increment = (ac.increment % 3) + 1
								end
							end)
							return _T
						end
						function aP.ResolveWeaponName(a_)
							if type(a_) == "string" and a_ ~= "" then
								return a_
							end
							if S.AutoFarmMastery then
								if S.MasteryMethod == "Sword" then
									return "Sword"
								elseif S.MasteryMethod == "Gun" then
									return "Gun"
								elseif S.MasteryMethod == "Blox Fruit" then
									return "Blox Fruit"
								end
							end
							return S.SelectWeaponName or S.SelectWeapon or "Melee"
						end
						function aP.FindToolByCategoryOrName(a_)
							local ba = aN and aN.Character or nil
							local bp = aN and aN:FindFirstChild("Backpack") or nil
							for _, bd in _ip({ ba, bp }) do
								if bd then
									for _, be in _ip(bd:GetChildren()) do
										if be:IsA("Tool") then
											if be.Name == a_ or be.ToolTip == a_ then
												return be, bd == ba
											end
										end
									end
								end
							end
							return nil, _F
						end
						function aP.EquipCombatWeapon(a_)
							local ba = aN and aN.Character or nil
							local bd = ba and ba:FindFirstChildOfClass("Humanoid") or nil
							if not ba or not bd or bd.Health <= 0 then
								return nil
							end
							local be = aP.ResolveWeaponName(a_)
							local bf, bg = aP.FindToolByCategoryOrName(be)
							if not bf and be ~= (S.SelectWeapon or "Melee") then
								bf, bg = aP.FindToolByCategoryOrName(S.SelectWeapon or "Melee")
							end
							if not bf then
								local bh = ba:FindFirstChildOfClass("Tool")
								return bh
							end
							if not bg then
								_pc(function()
									bd:EquipTool(bf)
								end)
							end
							a1.CurrentTool = bf
							return bf
						end
						function aP.TriggerFruitLeftClick(a_, ba)
							if not S.AutoFruitLeftClick then
								return _F
							end
							if not a_ or _tf(a_) ~= "Instance" or a_.ToolTip ~= "Blox Fruit" then
								return _F
							end
							local bd = a_:FindFirstChild("LeftClickRemote")
							if not bd or _tf(bd.FireServer) ~= "function" then
								return _F
							end
							local be = aN and aN.Character or nil
							local bf = be and be:FindFirstChild("HumanoidRootPart") or nil
							local bg = _vn(0.01, -500, 0.01)
							if bf and ba and _tf(ba) == "Instance" and ba:IsA("BasePart") then
								local bh = ba.Position - bf.Position
								if bh.Magnitude > 0.1 then
									bg = bh.Unit
								end
							end
							aO.SafeFire(bd, bg, 1, _T)
							aO.SafeFire(bd, _F)
							return _T
						end
						function aP.FireGunShoot(a_, ba)
							local bd = aO.GetNetRemote("RE/ShootGunEvent")
							if not bd then
								return _F
							end
							if _tf(a_) ~= "Vector3" then
								return _F
							end
							local be = {}
							be[1] = a_
							if ba then
								be[2] = { ba }
							end
							return aO.SafeFire(bd, table.unpack(be))
						end
						function aP.ShouldUseMasteryWeapon(a_)
							if not S.AutoFarmMastery or not a_ then
								return _F
							end
							local ba = a_:FindFirstChildOfClass("Humanoid")
							if not ba or ba.MaxHealth <= 0 then
								return _F
							end
							local bd = (ba.Health / ba.MaxHealth) * 100
							local be = _tn(S.MasteryHealthPct) or 25
							return bd <= be
						end
						function aP.ExecuteFastAttack(a_, ba)
							if not S.FastAttack then
								return _F
							end
							local bd = aT()
							local be = aO.GetLatencyAdjustedDelay(S.AttackSpeed or 0.06)
							if (bd - (a1.LastAttackAt or 0)) < be then
								return _F
							end
							a1.LastAttackAt = bd
							local bf = aN and aN.Character or nil
							local bg = bf and bf:FindFirstChildOfClass("Humanoid") or nil
							if not bf or not bg or bg.Health <= 0 then
								return _F
							end
							if type(a6) == "function" and aN then
								_pc(a6, aN, "SimulationRadius", math.huge)
							end
							aP.AttackNoCoolDown()
							local bh = aP.GetAllTargets(bf, a_ == _T, ba)
							if #bh < 1 then
								return _F
							end
							local bi = aP.GetTargetParts(bh)
							if #bi < 1 then
								return _F
							end
							local bj = bi[1][1]
							local bk = bi[1][2]
							local bl = bf:FindFirstChildOfClass("Tool")
							if aP.ShouldUseMasteryWeapon(bj) then
								bl = aP.EquipCombatWeapon(S.MasteryMethod or "Blox Fruit")
							elseif not bl then
								bl = aP.EquipCombatWeapon()
							end
							if bl and bl.ToolTip == "Blox Fruit" then
								aP.TriggerFruitLeftClick(bl, bk)
							elseif bl and bl.ToolTip == "Gun" then
								aP.FireGunShoot(bk.Position, bj)
							end
							local bm = aO.GetNetRemote("RE/RegisterAttack")
							local bn = aO.GetNetRemote("RE/RegisterHit")
							local _, _, _ = aO.ComputeValidatorHash("FastAttack", #bi, bl and bl.Name or "None")
							if bm and bn then
								local bo = _mc(_tn(S.AttackSpeed) or 0.4, 0.02, 0.4)
								aO.SafeFire(bm, bo)
								aO.SafeFire(bn, bk, bi)
								return _T
							end
							local cf = aP.ScanCombatFramework(_F)
							local ac = cf and cf.ActiveController
							if type(ac) == "table" and type(_rg(ac, "attack")) == "function" then
								local bo = _pc(ac.attack, ac)
								if bo then
									return _T
								end
							end
							if bl and type(bl.Activate) == "function" then
								_pc(bl.Activate, bl)
								return _T
							end
							return _F
						end
						function aP.StepFastAttack(dt)
							if not S.FastAttack or not S.Alive or S.Unloaded then
								return
							end
							local a_ = S.AutoFarm
								or S.AutoFarmNear
								or S.AutoFarmMob
								or S.AutoFarmBoss
								or S.AutoFarmAllBoss
								or S.AutoFarmMaterial
								or S.AutoFarmMastery
								or S.AutoFarmBone
								or S.AutoSoulReaper
								or S.AutoCakePrince
								or S.AutoDoughKing
								or S.AutoRipIndra
								or S.AutoEliteHunter
								or S.AutoFactory
								or S.AutoPirateRaid
								or S.AutoTyrant
								or S.AutoBartilo
								or S.AutoCDK
								or S.AutoRengoku
								or S.AutoTerrorShark
								or S.AutoPiranha
								or S.AutoKillPlayerQuest
								or S.AutoKillTrialPlayers
								or S.AutoFarmDungeon
								or S.AutoStartLawRaid
								or S.AutoStartPrehistoric
							if not a_ then
								return
							end
							local ba = S.AutoKillPlayerQuest or S.AutoKillTrialPlayers
							aP.ExecuteFastAttack(ba == _T)
						end
					end
					do
						local a6 = aQ("sethiddenproperty")
						local function a7(a8)
							if not a8 then
								return _F
							end
							if a8:GetAttribute("IsBoss") == _T then
								return _T
							end
							local a9 = a8.Name
							if type(ax.Bosses) == "table" then
								for _, b in _ip(ax.Bosses) do
									if b.Name == a9 then
										return _T
									end
								end
							end
							return _F
						end
						local function a8(a9, a_)
							if not a_ or #a_ == 0 then
								return _T
							end
							for _, ba in _ip(a_) do
								if type(ba) == "string" and ba ~= "" then
									if a9 == ba or _sfi(a9, ba, 1, _T) then
										return _T
									end
								end
							end
							return _F
						end
						function aP.SetSimulationRadius(a9)
							if type(a6) == "function" and aN then
								_pc(a6, aN, "SimulationRadius", a9 or math.huge)
								_pc(a6, aN, "MaxSimulationRadius", a9 or math.huge)
							end
						end
						function aP.AnchorMobAt(a9, a_)
							if not a9 or not a9.Parent then
								return _F
							end
							local mr = a9:FindFirstChild("HumanoidRootPart")
							local mh = a9:FindFirstChildOfClass("Humanoid")
							if not mr or not mh or mh.Health <= 0 then
								return _F
							end
							if not mr:IsA("BasePart") then
								return _F
							end
							mr.CFrame = _cf(a_)
							mr.AssemblyLinearVelocity = _V3.zero
							mr.AssemblyAngularVelocity = _V3.zero
							mr.CanCollide = _F
							mh.WalkSpeed = 0
							mh.JumpPower = 0
							mh.AutoRotate = _F
							local bv = mr:FindFirstChild("_KH_MobHold")
							if not bv then
								bv = _iw("BodyVelocity")
								bv.Name = "_KH_MobHold"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Velocity = _V3.zero
								bv.Parent = mr
								a1.BringTracked[a9] = bv
							else
								bv.Velocity = _V3.zero
							end
							local ba = mh:FindFirstChildOfClass("Animator")
							if ba and a9:GetAttribute("_KH_Stunned") ~= _T then
								a9:SetAttribute("_KH_Stunned", _T)
							end
							return _T
						end
						function aP.BringMobs(a9, a_, ba)
							if not S.BringMob then
								return 0
							end
							local bd = aT()
							if (bd - (a1.LastBringAt or 0)) < 0.08 then
								return 0
							end
							a1.LastBringAt = bd
							local be = aE and aE:FindFirstChild("Enemies") or nil
							if not be then
								return 0
							end
							local bf = nil
							if _tf(a_) == "CFrame" then
								bf = a_.Position
							elseif _tf(a_) == "Vector3" then
								bf = a_
							elseif _tf(a_) == "Instance" then
								if a_:IsA("BasePart") then
									bf = a_.Position
								elseif a_:IsA("Model") then
									local bg = a_:FindFirstChild("HumanoidRootPart")
									if bg then
										bf = bg.Position
									end
								end
							end
							if _tf(bf) ~= "Vector3" then
								return 0
							end
							aP.SetSimulationRadius(math.huge)
							local bg = {}
							if type(a9) == "table" then
								bg = a9
							elseif type(a9) == "string" and a9 ~= "" then
								bg = { a9 }
							end
							local bh = _tn(ba) or _tn(S.BringMobRadius) or 250
							local bi = 0
							for _, bj in _ip(be:GetChildren()) do
								if not a7(bj) and a8(bj.Name, bg) then
									local mr = bj:FindFirstChild("HumanoidRootPart")
									local mh = bj:FindFirstChildOfClass("Humanoid")
									if mr and mh and mh.Health > 0 then
										local bk = (mr.Position - bf).Magnitude
										if bk <= bh then
											if aP.AnchorMobAt(bj, bf) then
												bi += 1
											end
										end
									end
								end
							end
							return bi
						end
						function aP.ReleaseBringLocks()
							for a9, bv in _pr(a1.BringTracked) do
								if _tf(bv) == "Instance" and bv.Parent then
									_pc(function()
										bv:Destroy()
									end)
								end
								if _tf(a9) == "Instance" and a9.Parent then
									local mh = a9:FindFirstChildOfClass("Humanoid")
									if mh then
										mh.AutoRotate = _T
									end
								end
							end
							table.clear(a1.BringTracked)
						end
						function aP.PruneBringTracked()
							for a9, bv in _pr(a1.BringTracked) do
								local a_ = _tf(a9) == "Instance" and a9.Parent ~= nil
								if a_ then
									local mh = a9:FindFirstChildOfClass("Humanoid")
									a_ = mh ~= nil and mh.Health > 0
								end
								if not a_ then
									if _tf(bv) == "Instance" and bv.Parent then
										_pc(function()
											bv:Destroy()
										end)
									end
									a1.BringTracked[a9] = nil
								end
							end
						end
					end
					do
						local a6 = { "Z", "X", "C", "V", "F" }
						function aP.StepAutoBuso(a7)
							if not S.AutoHaki and not a7 then
								return _F
							end
							local a8 = aT()
							if not a7 and (a8 - (a1.LastBusoAt or 0)) < 0.85 then
								return _F
							end
							local a9 = aN and aN.Character or nil
							if not a9 then
								return _F
							end
							local a_ = a9:FindFirstChildOfClass("Humanoid")
							if not a_ or a_.Health <= 0 then
								return _F
							end
							if a9:FindFirstChild("HasBuso") then
								return _F
							end
							a1.LastBusoAt = a8
							aO.InvokeCommF("Buso")
							return _T
						end
						function aP.StepAutoKen(a7)
							if not S.AutoKen and not a7 then
								return _F
							end
							local a8 = aT()
							if not a7 and (a8 - (a1.LastKenAt or 0)) < 0.75 then
								return _F
							end
							local a9 = aN and aN.Character or nil
							local a_ = a9 and a9:FindFirstChildOfClass("Humanoid") or nil
							if not a9 or not a_ or a_.Health <= 0 then
								return _F
							end
							local ba = aN and aN:GetAttribute("KenDodgesLeft") or nil
							if type(ba) == "number" then
								if ba <= 0 then
									a1.KenTest = _F
									return _F
								elseif ba > 0 then
									a1.KenTest = _T
								end
							end
							local bd = a9:FindFirstChild("Observation") or a9:FindFirstChild("Ken")
							if bd and bd:IsA("BoolValue") and bd.Value == _T then
								return _F
							end
							a1.LastKenAt = a8
							return aO.FireCommE("Ken", _T)
						end
						function aP.SetHakiStage(a7)
							local st = _mc(_mf(_tn(a7) or S.HakiStage or 5), 0, 5)
							S.HakiStage = st
							local a8 = aO.InvokeCommF("SetHakiStage", st)
							if a8 == nil then
								a8 = aO.InvokeCommF("ChangeBusoStage", st)
							end
							return a8
						end
						function aP.StepAutoV3()
							if not S.AutoV3 then
								return _F
							end
							local a7 = aT()
							if (a7 - (a1.LastV3At or 0)) < 1.5 then
								return _F
							end
							a1.LastV3At = a7
							return aO.FireCommE("ActivateAbility")
						end
						function aP.StepAutoV4()
							if not S.AutoV4 then
								return _F
							end
							local a7 = aT()
							if (a7 - (a1.LastV4At or 0)) < 0.8 then
								return _F
							end
							local a8 = aN and aN.Character or nil
							if not a8 then
								return _F
							end
							local re = a8:FindFirstChild("RaceEnergy")
							local rt = a8:FindFirstChild("RaceTransformed")
							if
								re
								and re:IsA("NumberValue")
								and re.Value >= 1
								and rt
								and rt:IsA("BoolValue")
								and not rt.Value
							then
								a1.LastV4At = a7
								aO.FireCommE("ActivateAbility")
								if a4 then
									_pc(function()
										a4:SendKeyEvent(_T, Enum.KeyCode.Y, _F, game)
										_tkw(0.08)
										a4:SendKeyEvent(_F, Enum.KeyCode.Y, _F, game)
									end)
								end
								return _T
							end
							return _F
						end
						function aP.UseSkills(a7, a8, a9)
							if not a4 then
								return _F
							end
							local a_ = {}
							if type(a7) == "table" then
								for _, k in _ip(a7) do
									_tin(a_, _ts(k))
								end
							elseif type(a7) == "string" and type(a8) == "string" then
								if a7 ~= "" and a7 ~= "nil" then
									aP.EquipCombatWeapon(a7)
								end
								_tin(a_, a8)
							elseif type(a7) == "string" and a8 == nil then
								_tin(a_, a7)
							else
								for _, k in _ip(a6) do
									if S.MasterySkills and S.MasterySkills[k] then
										_tin(a_, k)
									end
								end
							end
							if #a_ == 0 then
								return _F
							end
							local ba = aT()
							if (ba - (a1.LastSkillUseAt or 0)) < 0.08 then
								return _F
							end
							a1.LastSkillUseAt = ba
							local bd = _F
							local be = _tn(a9) or 0.05
							for _, bf in _ip(a_) do
								local bg = _T
								if type(a7) == "table" and S.MasterySkills and S.MasterySkills[bf] == _F then
									bg = _F
								end
								local kc = Enum.KeyCode[bf]
								if bg and kc then
									_pc(function()
										a4:SendKeyEvent(_T, kc, _F, game)
										_tkw(be)
										a4:SendKeyEvent(_F, kc, _F, game)
									end)
									bd = _T
								end
							end
							return bd
						end
						function aP.StepHakiAndRaces(dt)
							if not S.Alive or S.Unloaded then
								return
							end
							if S.AutoHaki then
								aP.StepAutoBuso(_F)
							end
							if S.AutoKen then
								aP.StepAutoKen(_F)
							end
							if S.AutoV3 then
								aP.StepAutoV3()
							end
							if S.AutoV4 then
								aP.StepAutoV4()
							end
						end
					end
					do
						function aP.ConvertCFrame(a6)
							if _tf(a6) == "CFrame" then
								return a6
							end
							if _tf(a6) == "Vector3" then
								return _cf(a6)
							end
							if type(a6) == "string" then
								local x, y, z = a6:match("^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
								if x and y and z then
									return _cf(_tn(x) or 0, _tn(y) or 0, _tn(z) or 0)
								end
							end
							if _tf(a6) == "Instance" then
								if a6:IsA("Player") then
									a6 = a6.Character
								end
								if a6 and a6:IsA("BasePart") then
									return a6.CFrame
								end
								if a6 and a6:IsA("Attachment") then
									return _cf(a6.WorldPosition)
								end
								if a6 and a6:IsA("Model") then
									local a7 = a6:FindFirstChild("HumanoidRootPart")
										or a6.PrimaryPart
										or a6:FindFirstChildWhichIsA("BasePart")
									if a7 then
										return a7.CFrame
									end
									local a8, a9 = _pc(a6.GetPivot, a6)
									if a8 and _tf(a9) == "CFrame" then
										return a9
									end
								end
							end
							return _cf(0, 0, 0)
						end
						function aP.Pos(a6)
							if _tf(a6) == "Vector3" then
								return a6
							end
							if _tf(a6) == "CFrame" then
								return a6.Position
							end
							local cf = aP.ConvertCFrame(a6)
							return cf.Position
						end
						function aP.GetDistance(a6, a7)
							local pA = aP.Pos(a6)
							local pB = nil
							if a7 ~= nil then
								pB = aP.Pos(a7)
							else
								local a8 = aN and aN.Character or nil
								local a9 = a8 and a8:FindFirstChild("HumanoidRootPart") or nil
								if not a9 then
									return math.huge
								end
								pB = a9.Position
							end
							if _tf(pA) ~= "Vector3" or _tf(pB) ~= "Vector3" then
								return math.huge
							end
							return (pA - pB).Magnitude
						end
						function aP.InArea(cf)
							local a6 = aP.Pos(cf)
							local wo = aE and aE:FindFirstChild("_WorldOrigin") or nil
							local a7 = wo and wo:FindFirstChild("Locations") or nil
							if not a7 then
								return { Name = "" }
							end
							local a8, a9 = { Name = "" }, math.huge
							for _, a_ in _ip(a7:GetChildren()) do
								if a_:IsA("BasePart") then
									local d = (a_.Position - a6).Magnitude
									local r = _mx(a_.Size.X, a_.Size.Z) * 0.5 + 250
									if d <= r and d < a9 then
										a9 = d
										a8 = a_
									end
								end
							end
							return a8
						end
						function aP.BestEntranceFor(a6)
							local a7 = aP.Pos(a6)
							local a8 = az[S.Sea] or {}
							local a9 = aN and aN.Character or nil
							local a_ = a9 and a9:FindFirstChild("HumanoidRootPart") or nil
							if not a_ then
								return nil
							end
							local ba = (a_.Position - a7).Magnitude
							local bd, be = nil, ba
							for _, bf in _ip(a8) do
								local p = bf.Pos
								local d = (p - a7).Magnitude + 50
								if d < be and ba > 3000 then
									be = d
									bd = p
								end
							end
							return bd
						end
						function aP.CheckLegendaryItems()
							local a6 = aN and aN.Character or nil
							local bp = aN and aN:FindFirstChild("Backpack") or nil
							local a7 = { "God's Chalice", "Fist of Darkness", "Sweet Chalice", "Hallow Essence" }
							for _, a8 in _ip(a7) do
								if (a6 and a6:FindFirstChild(a8)) or (bp and bp:FindFirstChild(a8)) then
									return _T
								end
							end
							return _F
						end
						function aP.CanBypassTeleport(cf)
							if not S.BypassTeleport then
								return _F
							end
							local a6 = aP.InArea(cf)
							local a7 = a6 and a6.Name or ""
							if a7 == "" then
								return _F
							end
							if
								_sfi(a7, "Submerged", 1, _T)
								or a7 == "Sealed Cavern"
								or _sfi(_slw(a7), "under", 1, _T)
							then
								return _F
							end
							if aP.CheckLegendaryItems() then
								return _F
							end
							local a8 = aN and aN:FindFirstChild("Data") or nil
							local a9 = a8 and a8:FindFirstChild("LastSpawnPoint") or nil
							if a9 and _ts(a9.Value) == "SubmergedIsland" then
								return _F
							end
							if aP.GetDistance(cf) <= 3500 then
								return _F
							end
							return _T
						end
						function aP.CancelTween()
							if S.ActiveTween then
								_pc(function()
									S.ActiveTween:Cancel()
								end)
								S.ActiveTween = nil
							end
							if _G.TweenCache then
								_pc(function()
									_G.TweenCache:Cancel()
								end)
								_G.TweenCache = nil
							end
							local a6 = aN and aN.Character or nil
							local a7 = a6 and a6:FindFirstChild("HumanoidRootPart") or nil
							if a7 then
								for _, a8 in _ip({ "_KH_BodyVel", "BodyClip" }) do
									local a9 = a7:FindFirstChild(a8)
									if a9 then
										_pc(function()
											a9:Destroy()
										end)
									end
								end
							end
						end
						function aP.InstantTP(a6, a7)
							local cf = aP.ConvertCFrame(a6)
							if _tf(a7) == "Vector3" then
								cf = _cf(cf.Position + a7) * cf.Rotation
							end
							local a8 = aN and aN.Character or nil
							local a9 = a8 and a8:FindFirstChild("HumanoidRootPart") or nil
							if a9 then
								a9.CFrame = cf
								a9.AssemblyLinearVelocity = _V3.zero
								a9.AssemblyAngularVelocity = _V3.zero
								return _T
							end
							return _F
						end
						function aP.EnsureBodyStabilizer(a6)
							if not a6 then
								return nil
							end
							local bv = a6:FindFirstChild("_KH_BodyVel")
							if not bv then
								bv = _iw("BodyVelocity")
								bv.Name = "_KH_BodyVel"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Velocity = _V3.zero
								bv.Parent = a6
							end
							local bc = a6:FindFirstChild("BodyClip")
							if not bc and (S.BodyClip or S.NoClip or S.UseTween) then
								bc = _iw("BodyVelocity")
								bc.Name = "BodyClip"
								bc.MaxForce = _vn(100000, 100000, 100000)
								bc.Velocity = _V3.zero
								bc.Parent = a6
							end
							return bv
						end
						function aP.TweenTo(a6, a7)
							local cf = aP.ConvertCFrame(a6)
							local a8 = aN and aN.Character or nil
							local a9 = a8 and a8:FindFirstChild("HumanoidRootPart") or nil
							local a_ = a8 and a8:FindFirstChildOfClass("Humanoid") or nil
							if not a9 or not a_ or a_.Health <= 0 then
								return _F
							end
							if a_.Sit then
								a_.Sit = _F
							end
							local ba = (a9.Position - cf.Position).Magnitude
							if ba <= 3 then
								a9.CFrame = cf
								a9.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							local bd = aP.BestEntranceFor(cf.Position)
							if bd and (bd - cf.Position).Magnitude + 400 < ba then
								aO.InvokeCommF("requestEntrance", bd)
								ba = (a9.Position - cf.Position).Magnitude
								if ba <= 50 then
									a9.CFrame = cf
									return _T
								end
							end
							if aP.CanBypassTeleport(cf) then
								local wo = aE and aE:FindFirstChild("_WorldOrigin") or nil
								local be = wo and wo:FindFirstChild("PlayerSpawns") or nil
								if be then
									local bf, bg = nil, 2500
									for _, sp in _ip(be:GetChildren()) do
										if sp:IsA("BasePart") or sp:IsA("Model") then
											local bh = aP.Pos(sp)
											local sd = (bh - cf.Position).Magnitude
											if sd < bg then
												bg = sd
												bf = bh
											end
										end
									end
									if bf then
										S.LastBypassAt = aT()
										a1.LastBypassAt = S.LastBypassAt
										a9.CFrame = _cf(bf)
										ba = (a9.Position - cf.Position).Magnitude
									end
								end
							end
							if not S.UseTween or ba <= 180 then
								a9.CFrame = cf
								a9.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							local be = _tn(a7)
							if not be then
								if ba <= 800 then
									be = _tn(S.TweenSpeedNear) or _tn(S.TweenSpeed) or 300
								else
									be = _tn(S.TweenSpeedFar) or _tn(S.TweenSpeed) or 300
								end
							end
							local bf = _mx(0.05, ba / _mx(50, be))
							aP.EnsureBodyStabilizer(a9)
							if S.ActiveTween then
								_pc(function()
									S.ActiveTween:Cancel()
								end)
							end
							if _G.TweenCache then
								_pc(function()
									_G.TweenCache:Cancel()
								end)
							end
							local tw = aH:Create(a9, _tw(bf, Enum.EasingStyle.Linear), { CFrame = cf })
							S.ActiveTween = tw
							_G.TweenCache = tw
							a1.LastTweenAt = aT()
							tw:Play()
							tw.Completed:Once(function()
								if S.ActiveTween == tw then
									S.ActiveTween = nil
								end
								if _G.TweenCache == tw then
									_G.TweenCache = nil
								end
							end)
							return _T
						end
						function aP.StepMovementPhysics(dt)
							if not S.Alive or S.Unloaded then
								return
							end
							local a6 = aN and aN.Character or nil
							local a7 = a6 and a6:FindFirstChild("HumanoidRootPart") or nil
							local a8 = a6 and a6:FindFirstChildOfClass("Humanoid") or nil
							if a6 and a8 then
								if S.WalkSpeedEnabled then
									local a9 = _mc(_tn(S.WalkSpeed) or 35, 16, 500)
									a8.WalkSpeed = a9
								end
								if S.SafeMode and a7 and a8.MaxHealth > 0 then
									local a9 = (a8.Health / a8.MaxHealth) * 100
									if a9 <= (_tn(S.SafeModeHealth) or 35) then
										a1.SafeModeActive = _T
										aP.TweenTo(a7.CFrame * _cf(0, 220, 0))
									else
										a1.SafeModeActive = _F
									end
								end
								if S.NoClip or S.BodyClip then
									for _, a9 in _ip(a6:GetDescendants()) do
										if a9:IsA("BasePart") and a9.CanCollide then
											if a1.OriginalCollide[a9] == nil then
												a1.OriginalCollide[a9] = _T
											end
											a9.CanCollide = _F
										end
									end
								elseif next(a1.OriginalCollide) ~= nil then
									for a9, a_ in _pr(a1.OriginalCollide) do
										if _tf(a9) == "Instance" and a9.Parent and a9:IsA("BasePart") then
											a9.CanCollide = a_
										end
									end
									table.clear(a1.OriginalCollide)
								end
								if S.InfEnergy then
									local en = a6:FindFirstChild("Energy")
									if en and en:IsA("NumberValue") then
										en.Value = en.MaxValue
									end
								end
								if S.InfGeppo then
									local a9 = a6:FindFirstChild("GeppoCount")
									if a9 and a9:IsA("NumberValue") then
										a9.Value = 0
									end
								end
								if aC("SpeedBoat", _F) and a8.Sit then
									local a9 = aE and aE:FindFirstChild("Boats") or nil
									if a9 then
										local a_ = _tn(aC("SetSpeedBoat", 300)) or 300
										for _, ba in _ip(a9:GetChildren()) do
											local bd = ba:FindFirstChildWhichIsA("VehicleSeat")
											if bd then
												bd.MaxSpeed = a_
											end
										end
									end
								end
							end
							if S.NoClipShip then
								local a9 = aE and aE:FindFirstChild("Boats") or nil
								if a9 then
									for _, a_ in _ip(a9:GetChildren()) do
										for _, ba in _ip(a_:GetDescendants()) do
											if ba:IsA("BasePart") and ba.CanCollide then
												ba.CanCollide = _F
											end
										end
									end
								end
							end
							if S.WalkWater then
								local a9 = aE and aE:FindFirstChild("Map") or nil
								local wb = a9 and a9:FindFirstChild("WaterBase-Plane") or nil
								if wb and wb:IsA("BasePart") then
									wb.Size = _vn(1000, 112, 1000)
								end
							end
							if S.AimbotCamera then
								local a9 = S.SelectTargetPlayer ~= "" and S.SelectTargetPlayer or nil
								local _, a_ = aP.BuildSilentAimTarget(a9)
								local ba = aE and aE.CurrentCamera or nil
								if a_ and ba then
									ba.CFrame = _cf(ba.CFrame.Position, a_)
								end
							end
							if S.AutoLookMoon and aL then
								local a9 = aL:GetMoonDirection()
								local a_ = aE and aE.CurrentCamera or nil
								if a_ then
									a_.CFrame = _cf(a_.CFrame.Position, a_.CFrame.Position + a9)
								end
								if a7 then
									a7.CFrame = _cf(a7.Position, a7.Position + a9)
								end
							end
						end
						function aP.RestoreMovementState()
							aP.CancelTween()
							local a6 = aN and aN.Character or nil
							local a7 = a6 and a6:FindFirstChildOfClass("Humanoid") or nil
							if a7 then
								a7.WalkSpeed = (S.Saved and S.Saved.WalkSpeed) or 16
							end
							for a8, a9 in _pr(a1.OriginalCollide) do
								if _tf(a8) == "Instance" and a8.Parent and a8:IsA("BasePart") then
									a8.CanCollide = a9
								end
							end
							table.clear(a1.OriginalCollide)
							local a8 = aE and aE:FindFirstChild("Map") or nil
							local wb = a8 and a8:FindFirstChild("WaterBase-Plane") or nil
							if wb and wb:IsA("BasePart") then
								wb.Size = _vn(1000, 80, 1000)
							end
						end
					end
					do
						local function a6(a7, a8)
							local a9 = aN and aN:FindFirstChild("Data") or nil
							local a_ = a9 and a9:FindFirstChild(a7) or nil
							if not a_ then
								return a8
							end
							if type(a8) == "number" then
								return _tn(a_.Value) or a8
							end
							return _ts(a_.Value or a8)
						end
						function aP.GetLevel()
							return a6("Level", 1)
						end
						function aP.GetBeli()
							return a6("Beli", 0)
						end
						function aP.GetFragments()
							return a6("Fragments", 0)
						end
						function aP.GetRace()
							return a6("Race", "Human")
						end
						function aP.GetBP(a7)
							if type(a7) ~= "string" or a7 == "" then
								return nil
							end
							local bp = aN and aN:FindFirstChild("Backpack") or nil
							if bp then
								local f = bp:FindFirstChild(a7)
								if f then
									return f
								end
							end
							local a8 = aN and aN.Character or nil
							if a8 then
								local f = a8:FindFirstChild(a7)
								if f then
									return f
								end
							end
							return nil
						end
						function aP.GetWP(a7)
							if type(a7) ~= "string" or a7 == "" then
								return nil
							end
							local a8 = aN and aN.Character or nil
							local bp = aN and aN:FindFirstChild("Backpack") or nil
							for _, a9 in _ip({ a8, bp }) do
								if a9 then
									for _, a_ in _ip(a9:GetChildren()) do
										if a_:IsA("Tool") and (a_.Name == a7 or a_.ToolTip == a7) then
											return a_
										end
									end
								end
							end
							return nil
						end
						function aP.GetInventory()
							local a7 = aO.InvokeCommF("getInventory")
							return type(a7) == "table" and a7 or {}
						end
						function aP.GetInventoryItem(a7)
							for _, a8 in _ip(aP.GetInventory()) do
								if type(a8) == "table" and a8.Name == a7 then
									return a8
								end
							end
							return nil
						end
						function aP.GetMaterialCount(a7)
							for _, a8 in _ip(aP.GetInventory()) do
								if type(a8) == "table" and a8.Type == "Material" and a8.Name == a7 then
									return _tn(a8.Count) or 0
								end
							end
							local a8 = aP.GetInventoryItem(a7)
							return a8 and (_tn(a8.Count) or 0) or 0
						end
						function aP.HasSword(a7)
							if aP.GetBP(a7) then
								return _T
							end
							for _, a8 in _ip(aP.GetInventory()) do
								if type(a8) == "table" and a8.Type == "Sword" and a8.Name == a7 then
									return _T
								end
							end
							return _F
						end
						function aP.CheckQuestVisible()
							local pg = aN and aN:FindFirstChild("PlayerGui") or nil
							if not pg then
								return _F, ""
							end
							local a7 = pg:FindFirstChild("TrackedQuestFrame")
							if a7 then
								local fr = a7:FindFirstChild("Frame")
								if fr and fr.Visible then
									local a8 = fr:FindFirstChild("header")
									local tl = a8 and a8:FindFirstChild("textLabel")
									return _T, tl and _ts(tl.Text) or ""
								end
							end
							local a8 = pg:FindFirstChild("QuestGui") or pg:FindFirstChild("Quest")
							if a8 and a8:FindFirstChild("Main") and a8.Main.Visible then
								local a9 = a8.Main:FindFirstChild("Container")
								local qt = a9 and a9:FindFirstChild("QuestTitle")
								local tl = qt and qt:FindFirstChild("Title")
								return _T, tl and _ts(tl.Text) or ""
							end
							local a9 = pg:FindFirstChild("Main")
							local a_ = a9 and a9:FindFirstChild("Quest")
							if a_ and a_.Visible then
								local ba = a_:FindFirstChild("Container")
								local qt = ba and ba:FindFirstChild("QuestTitle")
								local tl = qt and qt:FindFirstChild("Title")
								return _T, tl and _ts(tl.Text) or ""
							end
							return _F, ""
						end
						function aP.GetConnectionEnemies(a7)
							local a8 = aE and aE:FindFirstChild("Enemies") or nil
							if not a8 then
								return nil
							end
							local a9 = type(a7) == "table" and a7 or { a7 }
							local a_ = aN and aN.Character or nil
							local ba = a_ and a_:FindFirstChild("HumanoidRootPart") or nil
							local bd, be = nil, math.huge
							for _, bf in _ip(a8:GetChildren()) do
								local mh = bf:FindFirstChildOfClass("Humanoid")
								local mr = bf:FindFirstChild("HumanoidRootPart")
								if mh and mr and mh.Health > 0 then
									for _, bg in _ip(a9) do
										if type(bg) == "string" and (bf.Name == bg or _sfi(bf.Name, bg, 1, _T)) then
											local d = ba and (ba.Position - mr.Position).Magnitude or 0
											if d < be then
												be = d
												bd = bf
											end
											break
										end
									end
								end
							end
							return bd
						end
						function aP.GetEnemySpawnPos(a7)
							local wo = aE and aE:FindFirstChild("_WorldOrigin") or nil
							local es = wo and wo:FindFirstChild("EnemySpawns") or nil
							if not es then
								return nil
							end
							for _, sp in _ip(es:GetChildren()) do
								if sp.Name == a7 or _sfi(sp.Name, a7, 1, _T) then
									return aP.ConvertCFrame(sp)
								end
							end
							return nil
						end
						function aP.ToWorldPoint(a7, a8)
							if not a7 or _tf(a7) ~= "Instance" or not a7:IsA("BasePart") then
								return _V3.zero
							end
							if a8 and _tf(a8) == "Instance" and a8:IsA("BasePart") then
								local ok, pt = _pc(function()
									return a8.CFrame:PointToWorldSpace(a7.Position)
								end)
								if ok and _tf(pt) == "Vector3" then
									return pt
								end
							end
							return a7.Position
						end
						function aP.CheckBoat()
							local a7 = aE and aE:FindFirstChild("Boats") or nil
							if not a7 or not aN then
								return nil
							end
							for _, a8 in _ip(a7:GetChildren()) do
								local a9 = a8:FindFirstChild("Owner")
								if a9 and _ts(a9.Value) == aN.Name then
									return a8
								end
							end
							return a7:FindFirstChild(S.SelectedBoat or "Guardian")
						end
						function aP.CheckEnemiesBoat()
							local a7 = aE and aE:FindFirstChild("Enemies") or nil
							if not a7 then
								return _F
							end
							for _, e in _ip(a7:GetChildren()) do
								if e.Name == "FishBoat" or e.Name == "PirateBrigade" then
									local hp = e:FindFirstChild("Health")
									if hp and _tn(hp.Value) and _tn(hp.Value) > 0 then
										return _T
									end
								end
							end
							return _F
						end
						function aP.CheckPirateGrandBrigade()
							local a7 = aE and aE:FindFirstChild("Enemies") or nil
							if not a7 then
								return _F
							end
							for _, e in _ip(a7:GetChildren()) do
								if e.Name == "PirateGrandBrigade" then
									local hp = e:FindFirstChild("Health")
									if hp and _tn(hp.Value) and _tn(hp.Value) > 0 then
										return _T
									end
								end
							end
							return _F
						end
						function aP.CheckTerrorShark()
							return aP.GetConnectionEnemies("Terrorshark") ~= nil
						end
						function aP.CheckHauntedCrew()
							return aP.GetConnectionEnemies("Haunted Crew Member") ~= nil
						end
						function aP.CheckSeaBeast()
							local sb = aE and aE:FindFirstChild("SeaBeasts") or nil
							if not sb then
								return nil
							end
							return sb:FindFirstChild("SeaBeast1") or sb:GetChildren()[1]
						end
						function aP.GetNearestDungeonExit()
							local a7 = aN and aN.Character or nil
							local a8 = a7 and a7:FindFirstChild("HumanoidRootPart") or nil
							local a9 = aE and aE:FindFirstChild("Map") or nil
							local a_ = a9 and a9:FindFirstChild("Dungeon") or nil
							if not a8 or not a_ then
								return nil
							end
							local ba, bd = nil, math.huge
							for _, be in _ip(a_:GetChildren()) do
								local et = be:FindFirstChild("ExitTeleporter")
								local er = et and et:FindFirstChild("Root")
								if er and er:IsA("BasePart") then
									local d = (a8.Position - er.Position).Magnitude
									if d < bd then
										bd = d
										ba = er
									end
								end
							end
							return ba
						end
						function aP.FindNearestChest(a7)
							local a8 = aN and aN.Character or nil
							local a9 = a8 and a8:FindFirstChild("HumanoidRootPart") or nil
							if not a9 or not a3 then
								return nil
							end
							local a_ = a3:GetTagged("_ChestTagged")
							local ba, bd = nil, math.huge
							for _, be in _ip(a_) do
								if (not a7 or be:IsDescendantOf(a7)) and not be:GetAttribute("IsDisabled") then
									local bf = aP.Pos(be)
									local d = (bf - a9.Position).Magnitude
									if d < bd then
										bd = d
										ba = be
									end
								end
							end
							return ba
						end
						function aP.HoldOrbit(a7, a8)
							if not a7 or not a7.Parent then
								return _F
							end
							local mr = a7:FindFirstChild("HumanoidRootPart")
							local mh = a7:FindFirstChildOfClass("Humanoid")
							local a9 = aN and aN.Character or nil
							local a_ = a9 and a9:FindFirstChild("HumanoidRootPart") or nil
							local ba = a9 and a9:FindFirstChildOfClass("Humanoid") or nil
							if not mr or not mh or mh.Health <= 0 or not a_ or not ba or ba.Health <= 0 then
								return _F
							end
							if S.SafeMode and ba.MaxHealth > 0 then
								local bd = (ba.Health / ba.MaxHealth) * 100
								if bd <= (_tn(S.SafeModeHealth) or 35) then
									aP.TweenTo(mr.CFrame * _cf(0, 180, 0))
									return _T
								end
							end
							local bd = _tn(S.DistanceToMob) or 25
							aP.TweenTo(mr.CFrame * _cf(0, bd, 0))
							if not a8 and S.BringMob then
								aP.BringMobs(a7.Name, mr.CFrame)
							end
							if S.AutoHaki then
								aP.StepAutoBuso(_F)
							end
							if aP.ShouldUseMasteryWeapon(a7) then
								aP.EquipCombatWeapon(S.MasteryMethod or "Blox Fruit")
								aP.UseSkills(nil)
							else
								aP.EquipCombatWeapon()
							end
							if S.FastAttack then
								aP.ExecuteFastAttack(a8 == _T)
							end
							return _T
						end
						function aP.KillTarget(a7, a8, a9)
							if not a7 or not a7.Parent then
								return _F
							end
							local a_ = a8
							if type(a8) == "function" then
								a_ = a8()
							end
							if a_ == _F then
								return _F
							end
							return aP.HoldOrbit(a7, a9)
						end
						BF.DoFastAttack = function(a7)
							return aP.ExecuteFastAttack(a7)
						end
						BF.BringMobs = function(a7, a8)
							return aP.BringMobs(a7, a8)
						end
						BF.HoldOrbit = function(a7)
							return aP.HoldOrbit(a7, _F)
						end
						BF.KillTarget = function(a7, a8, a9)
							return aP.KillTarget(a7, a8, a9)
						end
						BF.Useskills = function(a7, a8, a9)
							return aP.UseSkills(a7, a8, a9)
						end
						BF.EnableHaki = function()
							return aP.StepAutoBuso(_F)
						end
						BF.TweenTo = function(a7, a8)
							return aP.TweenTo(a7, a8)
						end
						BF.StopTween = function()
							return aP.CancelTween()
						end
						BF.InstantTP = function(a7)
							return aP.InstantTP(a7)
						end
						BF.InstallMetamethodHook = function()
							return aP.InstallNamecallHook()
						end
						BF.HasSword = function(a7)
							return aP.HasSword(a7)
						end
						BF.GetMaterialCount = function(a7)
							return aP.GetMaterialCount(a7)
						end
						BF.CheckQuestVisible = function()
							return aP.CheckQuestVisible()
						end
						BF.GetConnectionEnemies = function(a7)
							return aP.GetConnectionEnemies(a7)
						end
						BF.GetEnemySpawnPos = function(a7)
							return aP.GetEnemySpawnPos(a7)
						end
					end
					do
						local a6 = as.TabFarm
						local a7 = as.TabCombat
						if a6 and type(a6.AddGroupbox) == "function" then
							local a8 = a6:AddGroupbox("Fast Attack & Mastery", "zap")
							if a8 then
								if aW("Attack_Range") then
									a8:AddSlider("Attack_Range", {
										Text = "Attack Range",
										Min = 15,
										Max = 150,
										Default = S.AttackRange or 60,
										Suffix = "m",
										Callback = function(v)
											S.AttackRange = v
										end,
									})
								end
								if aW("Bring_Mob_Radius") then
									a8:AddSlider("Bring_Mob_Radius", {
										Text = "Bring Mob Radius",
										Min = 50,
										Max = 500,
										Default = S.BringMobRadius or 250,
										Suffix = "m",
										Callback = function(v)
											S.BringMobRadius = v
										end,
									})
								end
								if aW("Distance_To_Mob") then
									a8:AddSlider("Distance_To_Mob", {
										Text = "Hover Height Above Mob",
										Min = 5,
										Max = 60,
										Default = S.DistanceToMob or 25,
										Suffix = "m",
										Callback = function(v)
											S.DistanceToMob = v
										end,
									})
								end
								if aW("Auto_Fruit_LeftClick") then
									a8:AddToggle("Auto_Fruit_LeftClick", {
										Text = "Fruit LeftClick M1",
										Description = "Fires LeftClickRemote on Blox Fruit tools",
										Default = S.AutoFruitLeftClick ~= _F,
										Callback = function(v)
											S.AutoFruitLeftClick = v
										end,
									})
								end
								if aW("Attack_No_Cooldown") then
									a8:AddToggle("Attack_No_Cooldown", {
										Text = "Attack No Cooldown",
										Description = "Clears CombatFramework swing delay",
										Default = S.AttackNoCooldown ~= _F,
										Callback = function(v)
											S.AttackNoCooldown = v
										end,
									})
								end
								if aW("Suppress_Skill_Locked") then
									a8:AddToggle("Suppress_Skill_Locked", {
										Text = "Hide Skill Locked Popups",
										Default = S.SuppressSkillLocked ~= _F,
										Callback = function(v)
											S.SuppressSkillLocked = v
										end,
									})
								end
								for _, a9 in _ip({ "Z", "X", "C", "V", "F" }) do
									local a_ = "Mastery_Skill_" .. a9
									if aW(a_) then
										a8:AddToggle(a_, {
											Text = "Mastery Skill " .. a9,
											Default = S.MasterySkills and S.MasterySkills[a9] == _T,
											Callback = function(v)
												S.MasterySkills = S.MasterySkills or {}
												S.MasterySkills[a9] = v
												S.SelectedMasterySkills = S.MasterySkills
											end,
										})
									end
								end
							end
						end
						if a7 and type(a7.AddGroupbox) == "function" then
							local a8 = a7:AddGroupbox("Hooks, Haki & Transport", "shield-check")
							if a8 then
								if aW("Safe_Mode_HP") then
									a8:AddSlider("Safe_Mode_HP", {
										Text = "Safe Mode Health %",
										Min = 10,
										Max = 80,
										Default = S.SafeModeHealth or 35,
										Suffix = "%",
										Callback = function(v)
											S.SafeModeHealth = v
										end,
									})
								end
								if aW("Tween_Speed_Near") then
									a8:AddSlider("Tween_Speed_Near", {
										Text = "Tween Speed (Near)",
										Min = 100,
										Max = 450,
										Default = S.TweenSpeedNear or 300,
										Callback = function(v)
											S.TweenSpeedNear = v
										end,
									})
								end
								if aW("Tween_Speed_Far") then
									a8:AddSlider("Tween_Speed_Far", {
										Text = "Tween Speed (Far)",
										Min = 100,
										Max = 450,
										Default = S.TweenSpeedFar or 300,
										Callback = function(v)
											S.TweenSpeedFar = v
										end,
									})
								end
								if aW("Use_Tween") then
									a8:AddToggle("Use_Tween", {
										Text = "Smooth Tween Transport",
										Default = S.UseTween ~= _F,
										Callback = function(v)
											S.UseTween = v
											if not v then
												aP.CancelTween()
											end
										end,
									})
								end
								if aW("Aim_Prediction") then
									a8:AddToggle("Aim_Prediction", {
										Text = "Ping Aim Prediction",
										Default = S.AimPrediction ~= _F,
										Callback = function(v)
											S.AimPrediction = v
										end,
									})
								end
								if aW("Infinite_Geppo") then
									a8:AddToggle("Infinite_Geppo", {
										Text = "Infinite Geppo",
										Default = S.InfGeppo == _T,
										Callback = function(v)
											S.InfGeppo = v
										end,
									})
								end
								if aW("Haki_Stage") then
									a8:AddSlider("Haki_Stage", {
										Text = "Haki Stage",
										Min = 0,
										Max = 5,
										Default = S.HakiStage or 5,
										Callback = function(v)
											S.HakiStage = v
										end,
									})
								end
								a8:AddButton({
									Text = "Apply Haki Stage",
									Func = function()
										aP.SetHakiStage(S.HakiStage or 5)
									end,
								})
								a8:AddButton({
									Text = "Rescan Combat GC",
									Func = function()
										local a9 = aP.ScanCombatFramework(_T)
										local a_ = (a9 and a9.ActiveController) and "CombatFramework hooked"
											or "Controller not active yet"
										aV("Combat GC", a_, 3, "Info")
									end,
								})
							end
						end
						aX("Bring_Mob", function(v)
							if not v then
								aP.ReleaseBringLocks()
							end
						end)
						aX("Anti_Kick", function(v)
							if v then
								aP.InstallNamecallHook()
								aP.InstallFunctionHooks()
							end
						end)
						aX("Anti_AFK", function(v)
							aP.SetAntiAFKConnections(v == _T)
						end)
						aX("Aimbot_Closest", function(v)
							if v then
								aP.InstallNamecallHook()
							end
						end)
						aX("Aimbot_Skills", function(v)
							if v then
								aP.InstallNamecallHook()
							end
						end)
						aX("Aimbot_Guns", function(v)
							if v then
								aP.InstallNamecallHook()
							end
						end)
						aX("Tween_Speed", function(v)
							if type(v) == "number" then
								S.TweenSpeedNear = v
								S.TweenSpeedFar = v
							end
						end)
						aX("No_Clip", function(v)
							if not v then
								aP.RestoreMovementState()
							end
						end)
						aX("Walk_Speed_Enabled", function(v)
							if not v then
								aP.RestoreMovementState()
							end
						end)
						aX("Walk_Water", function(v)
							if not v then
								aP.RestoreMovementState()
							end
						end)
					end
					do
						local a6 = aO.GetNetFolder()
						if a6 then
							aY(
								"NetChildAdded",
								a6.ChildAdded:Connect(function(a7)
									if a7 and type(a7.Name) == "string" then
										a1.NetCache[a7.Name] = a7
										aw[a7.Name:gsub("/", "")] = a7
									end
								end)
							)
						end
						if aN then
							aY(
								"CharAdded",
								aN.CharacterAdded:Connect(function(a7)
									a1.CurrentTool = nil
									table.clear(a1.OriginalCollide)
									task.defer(function()
										if S.Alive and not S.Unloaded then
											aP.ScanCombatFramework(_T)
											if S.AutoHaki then
												aP.StepAutoBuso(_T)
											end
										end
									end)
								end)
							)
						end
						S.StepHooks = S.StepHooks or {}
						_tin(S.StepHooks, {
							name = "BF_FastAttackStep",
							fn = function(dt)
								aP.StepFastAttack(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "BF_HakiAndRaceStep",
							fn = function(dt)
								aP.StepHakiAndRaces(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "BF_MovementPhysicsStep",
							fn = function(dt)
								aP.StepMovementPhysics(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "BF_MaintenanceStep",
							fn = function(dt)
								aP.PruneBringTracked()
								aP.StepSuppressNotifications()
							end,
						})
						S.UnloadHooks = S.UnloadHooks or {}
						_tin(S.UnloadHooks, function()
							aP.UninstallAllHooks()
							aP.ReleaseBringLocks()
							aP.RestoreMovementState()
							for a7, a8 in _pr(a1.ModuleConns) do
								if a8 then
									_pc(function()
										a8:Disconnect()
									end)
								end
								a1.ModuleConns[a7] = nil
							end
							for _, a7 in _ip(a1.CreatedInstances) do
								if _tf(a7) == "Instance" and a7.Parent then
									_pc(function()
										a7:Destroy()
									end)
								end
							end
							table.clear(a1.CreatedInstances)
							a0("Unload", "Module 01 cleaned up and hooks restored")
						end)
					end
				end
			end)()
			if type(ao) == "function" then
				ao(an)
			end
		end
		do
			local ao = (function()
				return function(ap)
					local aq = ap.Library
					local ar = ap.Tabs or {}
					local S = ap.S
					local as = ap._G_Env or _G
					local at = ap.Exec or {}
					local au = ap.Net or {}
					local BF = ap.BF
					local av = ap.Data
					local aw = ap.Workers
					local ax = ap.PORTALS_BY_SEA or {}
					local ay = ap.safeCall
					local az = ap.getFlag
					local aA = ap.invokeCommF
					local aB = ap.fireCommE
					local aC = ap.safeInvoke
					local aD = ap.safeFire
					local aE = ap.safeFireCD
					local aF = ap.safeFirePP
					local aG = ap.safeFireTI
					local aH = ap.Players
					local aI = ap.Workspace
					local aJ = ap.ReplicatedStorage
					local aK = ap.Lighting
					local aL = ap.LocalPlayer
					local aM = game:GetService("CollectionService")
					local aN = nil
					_pc(function()
						aN = game:GetService("VirtualInputManager")
					end)
					ap.FarmExt = ap.FarmExt or {}
					local aO = ap.FarmExt
					do
						local aP = {
							DoubleQuest = _T,
							AcceptQuests = _T,
							AcceptQuestBoss = _T,
							FarmIslandName = nil,
							AutoFarmIsland = _F,
							AutoKillMob = _F,
							TweenSpeedNear = 300,
							MasteryIsland = "Current Level",
							AutoMasteryFruit = _F,
							AutoMasteryGun = _F,
							AutoMasteryAllSword = _F,
							StopWhenChalice = _T,
							AutoEliteHop = _F,
							AutoDoughKingHop = _F,
							AutoHallowScythe = _F,
							AutoSummonTyrant = _F,
							AutoCandy = _F,
							AutoPoleV2 = _F,
							AutoRengokuKey = _F,
							AutoYamaCDK = _F,
							AutoTushitaCDK = _F,
							AutoCDKFinal = _F,
							AutoPrayGravestone = _F,
							AutoSkullGuitarMats = _F,
							AutoCitizenQuest = _F,
							AutoUnlockDonSwan = _F,
							AutoDarkBladeV3 = _F,
							AutoDragonTrident = _F,
							AutoBlackSpikey = _F,
							AutoBisentoV2 = _F,
							AutoMarineCoat = _F,
							AutoQuestSea2 = _F,
							AutoQuestSea3 = _F,
							AcceptRainbowFaster = _F,
							FarmSpawnRotateSec = 3.5,
							EliteHopCooldownSec = 4.0,
						}
						for k, v in _pr(aP) do
							if S[k] == nil then
								S[k] = v
							end
						end
					end
					aO.Runtime = {
						ActiveQuestEntry = nil,
						DoubleQuestIndex = 1,
						LastSpawnRotateAt = 0,
						CurrentSpawnCursor = 1,
						LastBringAt = 0,
						LastNotifyChaliceAt = 0,
						LastHopAt = 0,
						LastSkillCastAt = 0,
						LastHakiCheckAt = 0,
						LastStatusPollAt = 0,
						StatusCache = {
							Bones = 0,
							CakeText = "Cake Prince: Checking",
							EliteText = "Elite Progress : 0",
							TyrantText = "Tyrant of the Skies: Not Spawned",
							CDKText = "Quest Numbers : Idle",
							SkullGuitarText = "Quest Number : No Quest!!",
						},
						CDKState = { Yama1 = _F, Yama2 = _F, Yama3 = _F, Tushita1 = _F, Tushita2 = _F, Tushita3 = _F, DoneT1 = _F },
						SkullGuitarState = { Quest1 = _F, Quest2 = _F, Quest3 = _F, Quest4 = _F },
						BartiloState = { LastPlateIndex = 0, LastProgress = -1 },
						SaberState = {
							PlatesDone = _F,
							TorchPicked = _F,
							DoorBurned = _F,
							CupFilled = _F,
							SickManTalked = _F,
							MobLeaderKilled = _F,
							RelicPicked = _F,
						},
						RegisteredControls = {},
					}
					local RT = aO.Runtime
					local aP = {}
					aO.Helpers = aP
					do
						function aP.GetCharacter()
							if not aL then
								return nil
							end
							return aL.Character
						end
						function aP.GetRoot(aQ)
							local ch = aQ or aP.GetCharacter()
							if not ch then
								return nil
							end
							return ch:FindFirstChild("HumanoidRootPart")
						end
						function aP.GetHumanoid(aQ)
							local ch = aQ or aP.GetCharacter()
							if not ch then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function aP.IsPlayerAlive()
							local ch = aP.GetCharacter()
							local aQ = aP.GetRoot(ch)
							local aR = aP.GetHumanoid(ch)
							return ch ~= nil and aQ ~= nil and aR ~= nil and aR.Health > 0
						end
						function aP.GetEnemiesFolder()
							return aI:FindFirstChild("Enemies")
						end
						function aP.GetMapFolder()
							return aI:FindFirstChild("Map")
						end
						function aP.GetWorldOrigin()
							return aI:FindFirstChild("_WorldOrigin")
						end
						function aP.GetPlayerGui()
							if not aL then
								return nil
							end
							return aL:FindFirstChild("PlayerGui")
						end
						function aP.GetBackpack()
							if not aL then
								return nil
							end
							return aL:FindFirstChild("Backpack")
						end
						function aP.GetDataFolder()
							if not aL then
								return nil
							end
							return aL:FindFirstChild("Data")
						end
						function aP.IsMobAlive(aQ)
							if not aQ or not aQ.Parent then
								return _F
							end
							local aR = aQ:FindFirstChildOfClass("Humanoid")
							local aS = aQ:FindFirstChild("HumanoidRootPart")
							return aR ~= nil and aS ~= nil and aR.Health > 0
						end
						function aP.GetQuestBanner()
							local pg = aP.GetPlayerGui()
							if not pg then
								return _F, "", ""
							end
							local aQ = pg:FindFirstChild("TrackedQuestFrame")
							if aQ then
								local aR = aQ:FindFirstChild("Frame")
								if aR and aR.Visible then
									local aS = aR:FindFirstChild("header")
									local tl = aS and aS:FindFirstChild("textLabel")
									if tl and tl:IsA("TextLabel") then
										return _T, _ts(tl.Text or ""), ""
									end
								end
							end
							local aR = pg:FindFirstChild("Main")
							local aS = aR and aR:FindFirstChild("Quest")
							if aS and aS.Visible then
								local aT = aS:FindFirstChild("Container")
								local qt = aT and aT:FindFirstChild("QuestTitle")
								local aU = qt and qt:FindFirstChild("Title")
								local qp = aT and aT:FindFirstChild("QuestProgress")
								local aV = qp and qp:FindFirstChild("Progress")
								local t = aU and _ts(aU.Text or "") or ""
								local p = aV and _ts(aV.Text or "") or ""
								return _T, t, p
							end
							for _, aT in _ip({ "QuestGui", "Quest" }) do
								local qg = pg:FindFirstChild(aT)
								if qg then
									local aU = qg:FindFirstChild("Main")
									if aU and aU.Visible then
										local aV = aU:FindFirstChild("Container")
										local qt = aV and aV:FindFirstChild("QuestTitle")
										local aW = qt and qt:FindFirstChild("Title")
										if aW then
											return _T, _ts(aW.Text or ""), ""
										end
									end
									local aV = qg:FindFirstChild("Container")
									local qt = aV and aV:FindFirstChild("QuestTitle")
									local aW = qt and qt:FindFirstChild("Title")
									if aV and qt and aW and qg.Enabled ~= _F then
										return _T, _ts(aW.Text or ""), ""
									end
								end
							end
							return _F, "", ""
						end
						function aP.HasTool(aQ)
							if type(aQ) ~= "string" or aQ == "" then
								return nil
							end
							local ch = aP.GetCharacter()
							if ch then
								local aR = ch:FindFirstChild(aQ)
								if aR and aR:IsA("Tool") then
									return aR
								end
								for _, aS in _ip(ch:GetChildren()) do
									if aS:IsA("Tool") and (aS.Name == aQ or aS.Name:find(aQ, 1, _T)) then
										return aS
									end
								end
							end
							local bp = aP.GetBackpack()
							if bp then
								local aR = bp:FindFirstChild(aQ)
								if aR and aR:IsA("Tool") then
									return aR
								end
								for _, aS in _ip(bp:GetChildren()) do
									if aS:IsA("Tool") and (aS.Name == aQ or aS.Name:find(aQ, 1, _T)) then
										return aS
									end
								end
							end
							return nil
						end
						function aP.HasItemAnywhere(aQ)
							if aP.HasTool(aQ) then
								return _T
							end
							local aR = BF.GetInventoryItem(aQ)
							return aR ~= nil
						end
						function aP.GetToolMastery(aQ)
							local aR = aP.HasTool(aQ)
							if not aR then
								return 0
							end
							local lv = aR:FindFirstChild("Level")
							if lv and (lv:IsA("IntValue") or lv:IsA("NumberValue")) then
								return _tn(lv.Value) or 0
							end
							local aS = aR:GetAttribute("Level") or aR:GetAttribute("Mastery")
							if aS ~= nil then
								return _tn(aS) or 0
							end
							return 0
						end
						function aP.EquipExactTool(aQ)
							local ch = aP.GetCharacter()
							local aR = aP.GetHumanoid(ch)
							if not ch or not aR or aR.Health <= 0 then
								return nil
							end
							local aS = ch:FindFirstChild(aQ)
							if aS and aS:IsA("Tool") then
								return aS
							end
							local bp = aP.GetBackpack()
							if bp then
								local aT = bp:FindFirstChild(aQ)
								if aT and aT:IsA("Tool") then
									_pc(function()
										aR:EquipTool(aT)
									end)
									return aT
								end
							end
							return nil
						end
						function aP.FindEnemy(aQ)
							local aR = aP.GetEnemiesFolder()
							if not aR then
								return nil
							end
							local aS = type(aQ) == "table" and aQ or { aQ }
							local aT = aP.GetRoot()
							local aU, aV = nil, math.huge
							for _, aW in _ip(aR:GetChildren()) do
								if aP.IsMobAlive(aW) then
									local mr = aW:FindFirstChild("HumanoidRootPart")
									if mr then
										for _, aX in _ip(aS) do
											if aW.Name == aX or aW.Name:find(aX, 1, _T) then
												local d = aT and (aT.Position - mr.Position).Magnitude or 0
												if d < aV then
													aV = d
													aU = aW
												end
												break
											end
										end
									end
								end
							end
							return aU
						end
						function aP.FindEnemyInReplicated(aQ)
							local aR = type(aQ) == "table" and aQ or { aQ }
							for _, aS in _ip(aR) do
								local aT = aJ:FindFirstChild(aS)
								if aT then
									local aU = aT:FindFirstChildOfClass("Humanoid")
									local aV = aT:FindFirstChild("HumanoidRootPart")
									if aV and (not aU or aU.Health > 0) then
										return aT
									end
								end
							end
							return nil
						end
						function aP.FindNearestAnyEnemy(aQ)
							local aR = aP.GetEnemiesFolder()
							local aS = aP.GetRoot()
							if not aR or not aS then
								return nil
							end
							local aT, aU = nil, aQ or 2000
							for _, aV in _ip(aR:GetChildren()) do
								if aP.IsMobAlive(aV) then
									local mr = aV:FindFirstChild("HumanoidRootPart")
									if mr then
										local d = (aS.Position - mr.Position).Magnitude
										if d < aU then
											aU = d
											aT = aV
										end
									end
								end
							end
							return aT
						end
						function aP.ClusterMobs(aQ, aR, aS)
							if not S.BringMob then
								return
							end
							local aT = os.clock()
							if aT - RT.LastBringAt < 0.08 then
								return
							end
							RT.LastBringAt = aT
							local aU = aP.GetEnemiesFolder()
							if not aU then
								return
							end
							local aV = type(aQ) == "table" and aQ or { aQ }
							local aW = _tf(aR) == "CFrame" and aR.Position or aR
							if _tf(aW) ~= "Vector3" then
								return
							end
							local aX = S.BringMobRadius or 250
							for _, aY in _ip(aU:GetChildren()) do
								if aP.IsMobAlive(aY) then
									local aZ = _F
									for _, a0 in _ip(aV) do
										if aY.Name == a0 or aY.Name:find(a0, 1, _T) then
											aZ = _T
											break
										end
									end
									if aZ then
										local mr = aY:FindFirstChild("HumanoidRootPart")
										local mh = aY:FindFirstChildOfClass("Humanoid")
										local a0 = aY:FindFirstChild("Head")
										if mr and mh and (mr.Position - aW).Magnitude <= aX then
											mr.CFrame = _cf(aW)
											mr.CanCollide = _F
											if a0 and a0:IsA("BasePart") then
												a0.CanCollide = _F
											end
											mh.Sit = _F
											mh.WalkSpeed = 0
											mh.JumpPower = 0
											if aS then
												local a1 = mh:FindFirstChild("Animator")
												if a1 then
													_pc(function()
														a1:Destroy()
													end)
												end
											end
										end
									end
								end
							end
							if at.sethiddenproperty and aL then
								_pc(at.sethiddenproperty, aL, "SimulationRadius", math.huge)
							end
						end
						function aP.CastSelectedSkills(aQ)
							local aR = os.clock()
							if aR - RT.LastSkillCastAt < 0.25 then
								return
							end
							RT.LastSkillCastAt = aR
							if _tf(aQ) == "Vector3" then
								as.MousePos = aQ
								_G.MousePos = aQ
							end
							local aS = { "Z", "X", "C", "V", "F" }
							local aT = S.MasterySkills or {}
							if aN then
								for _, aU in _ip(aS) do
									if aT[aU] then
										local kc = Enum.KeyCode[aU]
										if kc then
											_pc(function()
												aN:SendKeyEvent(_T, kc, _F, game)
												_tkw(0.04)
												aN:SendKeyEvent(_F, kc, _F, game)
											end)
										end
									end
								end
							else
								BF.Useskills(aS)
							end
						end
						function aP.ClearSkillLockedNotifications()
							if
								not (
									S.AutoFarmMastery
									or S.AutoMasteryFruit
									or S.AutoMasteryGun
									or S.AutoMasteryAllSword
								)
							then
								return
							end
							local pg = aP.GetPlayerGui()
							local aQ = pg and pg:FindFirstChild("Notifications")
							if not aQ then
								return
							end
							for _, aR in _ip(aQ:GetChildren()) do
								if aR.Name == "NotificationTemplate" and aR:IsA("TextLabel") then
									if _ts(aR.Text):find("Skill locked!", 1, _T) then
										_pc(function()
											aR:Destroy()
										end)
									end
								end
							end
						end
						function aP.EngageMob(aQ, aR, aS, aT)
							if not aP.IsMobAlive(aQ) or not aP.IsPlayerAlive() then
								return _F
							end
							local mr = aQ:FindFirstChild("HumanoidRootPart")
							local aU = aP.GetHumanoid()
							if not mr or not aU then
								return _F
							end
							if S.SafeMode and aU.MaxHealth > 0 then
								local aV = (aU.Health / aU.MaxHealth) * 100
								if aV <= (S.SafeModeHealth or 35) then
									BF.TweenTo(mr.CFrame * _cf(0, 500, 0))
									return _T
								end
							end
							local aV = aR or S.DistanceToMob or 25
							BF.TweenTo(mr.CFrame * _cf(0, aV, 0))
							BF.EquipWeapon(aT)
							BF.EnableHaki()
							as.MousePos = mr.Position
							_G.MousePos = mr.Position
							if S.FastAttack then
								BF.DoFastAttack(_F)
							end
							if aS then
								aP.CastSelectedSkills(mr.Position)
							end
							return _T
						end
						function aP.EnsurePortalAndTween(aQ, aR, aS, aT)
							if aS then
								local aU = BF.InArea(aP.GetRoot() and aP.GetRoot().CFrame or _cf())
								local aV = aU and _ts(aU.Name or "") or ""
								if not aV:find("Submerged") then
									local aW = au.RFSubmarineWorkerSpeak
									if not aW then
										local aX = aJ:FindFirstChild("Modules")
										local aY = aX and aX:FindFirstChild("Net")
										aW = aY and aY:FindFirstChild("RF/SubmarineWorkerSpeak")
										if aW then
											au.RFSubmarineWorkerSpeak = aW
										end
									end
									if aW then
										aC(aW, "TravelToSubmergedIsland")
										return
									end
								end
							end
							if aR then
								local aU = aP.GetRoot()
								if aU then
									local aV = (aU.Position - aQ.Position).Magnitude
									local aW = (aR - aQ.Position).Magnitude
									if aV > 3000 and aW + 400 < aV then
										aA("requestEntrance", aR)
									end
								end
							end
							BF.TweenTo(aQ, aT)
						end
						function aP.NotifyOnce(aQ, aR, aS, aT, aU)
							local aV = os.clock()
							local aW = "_LastNotify_" .. _ts(aQ)
							local aX = RT[aW] or 0
							if aV - aX < (aU or 10) then
								return
							end
							RT[aW] = aV
							if aq and type(aq.Notify) == "function" then
								_pc(function()
									aq:Notify({ Title = aR or "Katalyst", Description = aS or "", Type = aT or "Info", Time = 4 })
								end)
							end
						end
						function aP.SyncLegacyGlobals()
							_G.Level = S.AutoFarm
							_G.AutoFarmNear = S.AutoFarmNear
							_G.AutoFarmAllBoss = S.AutoFarmAllBoss
							_G.FarmMastery_Dev = S.AutoFarmMastery or S.AutoMasteryFruit
							_G.FarmMastery_G = S.AutoMasteryGun
							_G.FarmMastery_S = S.AutoMasteryAllSword
							_G.MasteryHealthPct = S.MasteryHealthPct
							_G.SelectedMasterySkills = S.MasterySkills
							_G.AutoFarm_Bone = S.AutoFarmBone
							_G.Auto_Random_Bone = S.AutoRandomBone
							_G.AutoHytHallow = S.AutoSoulReaper or S.AutoHallowScythe
							_G.Auto_Cake_Prince = S.AutoCakePrince
							_G.AutoAttackDoughKing = S.AutoDoughKing
							_G.AutoHop_Dough = S.AutoDoughKingHop
							_G.Auto_Attack_Rip_Indra = S.AutoRipIndra
							_G.FarmEliteHunt = S.AutoEliteHunter
							_G.FarmTyrant = S.AutoTyrant
							_G.Bartilo_Quest = S.AutoBartilo
							_G.CDK = S.AutoCDK
							_G.CDK_TS = S.AutoCDK or S.AutoTushitaCDK
							_G.CDK_YM = S.AutoCDK or S.AutoYamaCDK
							_G.Auto_Soul_Guitar = S.AutoSkullGuitar
							_G.KeysRen = S.AutoRengoku or S.AutoRengokuKey
							_G.Auto_Yama = S.AutoYama
							_G.Auto_Tushita = S.AutoTushita
							_G.AutoSaber = S.AutoSaber
							_G.AutoPole = S.AutoPole
							_G.AutoPoleV2 = S.AutoPoleV2
							_G.WardenBoss = S.AutoWardenSword
							_G.AutoSaw = S.AutoSawSword
							_G.Auto_Cavender = S.AutoCavender
							_G.AutoBigmom = S.AutoBuddySword
							_G.SwanCoat = S.AutoSwanCoat
							_G.Auto_SwanGG = S.AutoSwanGlasses
							_G.Greybeard = S.AutoBisentoV2
							_G.CitizenQuest = S.AutoCitizenQuest
							_G.Auto_Rainbow_Haki = S.AutoRainbowHaki
							_G.DarkBladev3 = S.AutoDarkBladeV3
							_G.StopWhenChalice = S.StopWhenChalice
							_G.AutoFactory = S.AutoFactory
							_G.AutoRaidCastle = S.AutoPirateRaid
						end
					end
					aO.LevelQuest = {}
					do
						local LQ = {
							{
								Id = 1,
								Sea = 1,
								MinLevel = 1,
								MaxLevel = 9,
								MobName = "Bandit",
								QuestName = "BanditQuest1",
								QuestIndex = 1,
								Island = "Starter Pirate Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _F,
								DoubleQuestPartner = nil,
								QuestCFrame = _cf(
									1059.37195,
									15.4495068,
									1550.4231,
									0.939700544,
									-0,
									-0.341998369,
									0,
									1,
									-0,
									0.341998369,
									0,
									0.939700544
								),
								MobCFrame = _cf(1045.962646484375, 27.00250816345215, 1560.8203125),
								SpawnPoints = {
									_cf(1045.962646484375, 27.00250816345215, 1560.8203125),
									_cf(1145.3204345703125, 16.351001739501953, 1634.1201171875),
									_cf(985.1502075195312, 16.351001739501953, 1682.440185546875),
								},
							},
							{
								Id = 2,
								Sea = 1,
								MinLevel = 10,
								MaxLevel = 14,
								MobName = "Monkey",
								QuestName = "JungleQuest",
								QuestIndex = 1,
								Island = "Jungle",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 3,
								QuestCFrame = _cf(-1598.08911, 35.5501175, 153.377838, 0, 0, 1, 0, 1, -0, -1, 0, 0),
								MobCFrame = _cf(-1448.51806640625, 67.85301208496094, 11.46579647064209),
								SpawnPoints = {
									_cf(-1448.51806640625, 67.85301208496094, 11.46579647064209),
									_cf(-1619.22021484375, 36.85200119018555, 148.10000610351562),
									_cf(-1371.10009765625, 22.852001190185547, -142.3000030517578),
								},
							},
							{
								Id = 3,
								Sea = 1,
								MinLevel = 15,
								MaxLevel = 29,
								MobName = "Gorilla",
								QuestName = "JungleQuest",
								QuestIndex = 2,
								Island = "Jungle",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 2,
								QuestCFrame = _cf(-1598.08911, 35.5501175, 153.377838, 0, 0, 1, 0, 1, -0, -1, 0, 0),
								MobCFrame = _cf(-1129.8836669921875, 40.46354675292969, -525.4237060546875),
								SpawnPoints = {
									_cf(-1129.8836669921875, 40.46354675292969, -525.4237060546875),
									_cf(-1235.1201171875, 19.650999069213867, -451.8500061035156),
								},
							},
							{
								Id = 4,
								Sea = 1,
								MinLevel = 30,
								MaxLevel = 39,
								MobName = "Pirate",
								QuestName = "BuggyQuest1",
								QuestIndex = 1,
								Island = "Pirate Village",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 5,
								QuestCFrame = _cf(
									-1141.07483,
									4.10001802,
									3831.5498,
									0.965929627,
									-0,
									-0.258804798,
									0,
									1,
									-0,
									0.258804798,
									0,
									0.965929627
								),
								MobCFrame = _cf(-1103.513427734375, 13.752052307128906, 3896.091064453125),
								SpawnPoints = {
									_cf(-1103.513427734375, 13.752052307128906, 3896.091064453125),
									_cf(-1225.4100341796875, 13.752052307128906, 3960.1201171875),
								},
							},
							{
								Id = 5,
								Sea = 1,
								MinLevel = 40,
								MaxLevel = 59,
								MobName = "Brute",
								QuestName = "BuggyQuest1",
								QuestIndex = 2,
								Island = "Pirate Village",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 4,
								QuestCFrame = _cf(
									-1141.07483,
									4.10001802,
									3831.5498,
									0.965929627,
									-0,
									-0.258804798,
									0,
									1,
									-0,
									0.258804798,
									0,
									0.965929627
								),
								MobCFrame = _cf(-1140.083740234375, 14.809885025024414, 4322.92138671875),
								SpawnPoints = {
									_cf(-1140.083740234375, 14.809885025024414, 4322.92138671875),
									_cf(-1245.1099853515625, 14.809885025024414, 4280.14990234375),
								},
							},
							{
								Id = 6,
								Sea = 1,
								MinLevel = 60,
								MaxLevel = 74,
								MobName = "Desert Bandit",
								QuestName = "DesertQuest",
								QuestIndex = 1,
								Island = "Desert",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 7,
								QuestCFrame = _cf(
									894.488647,
									5.14000702,
									4392.43359,
									0.819155693,
									-0,
									-0.573571265,
									0,
									1,
									-0,
									0.573571265,
									0,
									0.819155693
								),
								MobCFrame = _cf(924.7998046875, 6.44867467880249, 4481.5859375),
								SpawnPoints = {
									_cf(924.7998046875, 6.44867467880249, 4481.5859375),
									_cf(1055.2099609375, 6.44867467880249, 4415.72021484375),
								},
							},
							{
								Id = 7,
								Sea = 1,
								MinLevel = 75,
								MaxLevel = 89,
								MobName = "Desert Officer",
								QuestName = "DesertQuest",
								QuestIndex = 2,
								Island = "Desert",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 6,
								QuestCFrame = _cf(
									894.488647,
									5.14000702,
									4392.43359,
									0.819155693,
									-0,
									-0.573571265,
									0,
									1,
									-0,
									0.573571265,
									0,
									0.819155693
								),
								MobCFrame = _cf(1608.2822265625, 8.614224433898926, 4371.00732421875),
								SpawnPoints = {
									_cf(1608.2822265625, 8.614224433898926, 4371.00732421875),
									_cf(1532.8900146484375, 8.614224433898926, 4240.10986328125),
								},
							},
							{
								Id = 8,
								Sea = 1,
								MinLevel = 90,
								MaxLevel = 99,
								MobName = "Snow Bandit",
								QuestName = "SnowQuest",
								QuestIndex = 1,
								Island = "Frozen Village",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 9,
								QuestCFrame = _cf(
									1389.74451,
									88.1519318,
									-1298.90796,
									-0.342042685,
									0,
									0.939684391,
									0,
									1,
									0,
									-0.939684391,
									0,
									-0.342042685
								),
								MobCFrame = _cf(1354.347900390625, 87.27277374267578, -1393.946533203125),
								SpawnPoints = {
									_cf(1354.347900390625, 87.27277374267578, -1393.946533203125),
									_cf(1465.2099609375, 87.27277374267578, -1480.3499755859375),
								},
							},
							{
								Id = 9,
								Sea = 1,
								MinLevel = 100,
								MaxLevel = 119,
								MobName = "Snowman",
								QuestName = "SnowQuest",
								QuestIndex = 2,
								Island = "Frozen Village",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 8,
								QuestCFrame = _cf(
									1389.74451,
									88.1519318,
									-1298.90796,
									-0.342042685,
									0,
									0.939684391,
									0,
									1,
									0,
									-0.939684391,
									0,
									-0.342042685
								),
								MobCFrame = _cf(1201.6412353515625, 144.57958984375, -1550.0670166015625),
								SpawnPoints = {
									_cf(1201.6412353515625, 144.57958984375, -1550.0670166015625),
									_cf(1120.449951171875, 138.01998901367188, -1465.2099609375),
								},
							},
							{
								Id = 10,
								Sea = 1,
								MinLevel = 120,
								MaxLevel = 149,
								MobName = "Chief Petty Officer",
								QuestName = "MarineQuest2",
								QuestIndex = 1,
								Island = "Marine Fortress",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _F,
								DoubleQuestPartner = nil,
								QuestCFrame = _cf(-5039.58643, 27.3500385, 4324.68018, 0, 0, -1, 0, 1, 0, 1, 0, 0),
								MobCFrame = _cf(-4881.23095703125, 22.65204429626465, 4273.75244140625),
								SpawnPoints = {
									_cf(-4881.23095703125, 22.65204429626465, 4273.75244140625),
									_cf(-4750.10986328125, 22.65204429626465, 4390.5498046875),
								},
							},
							{
								Id = 11,
								Sea = 1,
								MinLevel = 150,
								MaxLevel = 174,
								MobName = "Sky Bandit",
								QuestName = "SkyQuest",
								QuestIndex = 1,
								Island = "Skylands",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 12,
								QuestCFrame = _cf(
									-4839.53027,
									716.368591,
									-2619.44165,
									0.866007268,
									0,
									0.500031412,
									0,
									1,
									0,
									-0.500031412,
									0,
									0.866007268
								),
								MobCFrame = _cf(-4953.20703125, 295.74420166015625, -2899.22900390625),
								SpawnPoints = {
									_cf(-4953.20703125, 295.74420166015625, -2899.22900390625),
									_cf(-4835.10986328125, 295.74420166015625, -2790.550048828125),
								},
							},
							{
								Id = 12,
								Sea = 1,
								MinLevel = 175,
								MaxLevel = 189,
								MobName = "Dark Master",
								QuestName = "SkyQuest",
								QuestIndex = 2,
								Island = "Skylands",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 11,
								QuestCFrame = _cf(
									-4839.53027,
									716.368591,
									-2619.44165,
									0.866007268,
									0,
									0.500031412,
									0,
									1,
									0,
									-0.500031412,
									0,
									0.866007268
								),
								MobCFrame = _cf(-5259.8447265625, 391.3976745605469, -2229.035400390625),
								SpawnPoints = {
									_cf(-5259.8447265625, 391.3976745605469, -2229.035400390625),
									_cf(-5155.419921875, 391.3976745605469, -2340.14990234375),
								},
							},
							{
								Id = 13,
								Sea = 1,
								MinLevel = 190,
								MaxLevel = 209,
								MobName = "Prisoner",
								QuestName = "PrisonerQuest",
								QuestIndex = 1,
								Island = "Prison",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 14,
								QuestCFrame = _cf(
									5308.93115,
									1.65517521,
									475.120514,
									-0.0894274712,
									-5.00292918e-09,
									-0.995993316,
									1.60817859e-09,
									1,
									-5.16744869e-09,
									0.995993316,
									-2.06384709e-09,
									-0.0894274712
								),
								MobCFrame = _cf(5098.9736328125, -0.3204058110713959, 474.2373352050781),
								SpawnPoints = {
									_cf(5098.9736328125, -0.3204058110713959, 474.2373352050781),
									_cf(5200.1201171875, 1.65517521, 560.4500122070312),
								},
							},
							{
								Id = 14,
								Sea = 1,
								MinLevel = 210,
								MaxLevel = 249,
								MobName = "Dangerous Prisoner",
								QuestName = "PrisonerQuest",
								QuestIndex = 2,
								Island = "Prison",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 13,
								QuestCFrame = _cf(
									5308.93115,
									1.65517521,
									475.120514,
									-0.0894274712,
									-5.00292918e-09,
									-0.995993316,
									1.60817859e-09,
									1,
									-5.16744869e-09,
									0.995993316,
									-2.06384709e-09,
									-0.0894274712
								),
								MobCFrame = _cf(5654.5634765625, 15.633401870727539, 866.2991943359375),
								SpawnPoints = {
									_cf(5654.5634765625, 15.633401870727539, 866.2991943359375),
									_cf(5530.41015625, 15.633401870727539, 775.2000122070312),
								},
							},
							{
								Id = 15,
								Sea = 1,
								MinLevel = 250,
								MaxLevel = 274,
								MobName = "Toga Warrior",
								QuestName = "ColosseumQuest",
								QuestIndex = 1,
								Island = "Colosseum",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 16,
								QuestCFrame = _cf(
									-1580.04663,
									6.35000277,
									-2986.47534,
									-0.515037298,
									0,
									-0.857167721,
									0,
									1,
									0,
									0.857167721,
									0,
									-0.515037298
								),
								MobCFrame = _cf(-1820.21484375, 51.68385696411133, -2740.6650390625),
								SpawnPoints = {
									_cf(-1820.21484375, 51.68385696411133, -2740.6650390625),
									_cf(-1705.2099609375, 51.68385696411133, -2850.39990234375),
								},
							},
							{
								Id = 16,
								Sea = 1,
								MinLevel = 275,
								MaxLevel = 299,
								MobName = "Gladiator",
								QuestName = "ColosseumQuest",
								QuestIndex = 2,
								Island = "Colosseum",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 15,
								QuestCFrame = _cf(
									-1580.04663,
									6.35000277,
									-2986.47534,
									-0.515037298,
									0,
									-0.857167721,
									0,
									1,
									0,
									0.857167721,
									0,
									-0.515037298
								),
								MobCFrame = _cf(-1292.838134765625, 56.380882263183594, -3339.031494140625),
								SpawnPoints = {
									_cf(-1292.838134765625, 56.380882263183594, -3339.031494140625),
									_cf(-1410.550048828125, 56.380882263183594, -3210.14990234375),
								},
							},
							{
								Id = 17,
								Sea = 1,
								MinLevel = 300,
								MaxLevel = 324,
								MobName = "Military Soldier",
								QuestName = "MagmaQuest",
								QuestIndex = 1,
								Island = "Magma Village",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 18,
								QuestCFrame = _cf(
									-5313.37012,
									10.9500084,
									8515.29395,
									-0.499959469,
									0,
									0.866048813,
									0,
									1,
									0,
									-0.866048813,
									0,
									-0.499959469
								),
								MobCFrame = _cf(-5411.16455078125, 11.081554412841797, 8454.29296875),
								SpawnPoints = {
									_cf(-5411.16455078125, 11.081554412841797, 8454.29296875),
									_cf(-5520.2998046875, 11.081554412841797, 8570.1201171875),
								},
							},
							{
								Id = 18,
								Sea = 1,
								MinLevel = 325,
								MaxLevel = 374,
								MobName = "Military Spy",
								QuestName = "MagmaQuest",
								QuestIndex = 2,
								Island = "Magma Village",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 17,
								QuestCFrame = _cf(
									-5313.37012,
									10.9500084,
									8515.29395,
									-0.499959469,
									0,
									0.866048813,
									0,
									1,
									0,
									-0.866048813,
									0,
									-0.499959469
								),
								MobCFrame = _cf(-5802.8681640625, 86.26241302490234, 8828.859375),
								SpawnPoints = {
									_cf(-5802.8681640625, 86.26241302490234, 8828.859375),
									_cf(-5680.41015625, 86.26241302490234, 8710.2197265625),
								},
							},
							{
								Id = 19,
								Sea = 1,
								MinLevel = 375,
								MaxLevel = 399,
								MobName = "Fishman Warrior",
								QuestName = "FishmanQuest",
								QuestIndex = 1,
								Island = "Underwater City",
								PortalEntrance = _vn(3864.6884765625, 5.373055458068848, -1926.214111328125),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 20,
								QuestCFrame = _cf(61122.65234375, 18.497442245483, 1569.3997802734),
								MobCFrame = _cf(60878.30078125, 18.482830047607422, 1543.7574462890625),
								SpawnPoints = {
									_cf(60878.30078125, 18.482830047607422, 1543.7574462890625),
									_cf(61015.44921875, 18.482830047607422, 1690.25),
								},
							},
							{
								Id = 20,
								Sea = 1,
								MinLevel = 400,
								MaxLevel = 449,
								MobName = "Fishman Commando",
								QuestName = "FishmanQuest",
								QuestIndex = 2,
								Island = "Underwater City",
								PortalEntrance = _vn(3864.6884765625, 5.373055458068848, -1926.214111328125),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 19,
								QuestCFrame = _cf(61122.65234375, 18.497442245483, 1569.3997802734),
								MobCFrame = _cf(61922.6328125, 18.482830047607422, 1493.934326171875),
								SpawnPoints = {
									_cf(61922.6328125, 18.482830047607422, 1493.934326171875),
									_cf(61760.19921875, 18.482830047607422, 1615.4000244140625),
								},
							},
							{
								Id = 21,
								Sea = 1,
								MinLevel = 450,
								MaxLevel = 474,
								MobName = "God's Guard",
								QuestName = "SkyExp1Quest",
								QuestIndex = 1,
								Island = "Skylands Lower",
								PortalEntrance = _vn(-4607.82275390625, 872.54248046875, -1667.556884765625),
								IsSubmerged = _F,
								DoubleQuestSkip = _F,
								DoubleQuestPartner = nil,
								QuestCFrame = _cf(
									-4721.88867,
									843.874695,
									-1949.96643,
									0.996191859,
									-0,
									-0.0871884301,
									0,
									1,
									-0,
									0.0871884301,
									0,
									0.996191859
								),
								MobCFrame = _cf(-4710.04296875, 845.2769775390625, -1927.3079833984375),
								SpawnPoints = {
									_cf(-4710.04296875, 845.2769775390625, -1927.3079833984375),
									_cf(-4625.10986328125, 845.2769775390625, -1840.25),
								},
							},
							{
								Id = 22,
								Sea = 1,
								MinLevel = 475,
								MaxLevel = 524,
								MobName = "Shanda",
								QuestName = "SkyExp1Quest",
								QuestIndex = 2,
								Island = "Skylands Upper",
								PortalEntrance = _vn(-7894.61767578125, 5547.1416015625, -380.29119873046875),
								IsSubmerged = _F,
								DoubleQuestSkip = _F,
								DoubleQuestPartner = nil,
								QuestCFrame = _cf(
									-7859.09814,
									5544.19043,
									-381.476196,
									-0.422592998,
									0,
									0.906319618,
									0,
									1,
									0,
									-0.906319618,
									0,
									-0.422592998
								),
								MobCFrame = _cf(-7678.48974609375, 5566.40380859375, -497.2156066894531),
								SpawnPoints = {
									_cf(-7678.48974609375, 5566.40380859375, -497.2156066894531),
									_cf(-7790.2099609375, 5566.40380859375, -620.1400146484375),
								},
							},
							{
								Id = 23,
								Sea = 1,
								MinLevel = 525,
								MaxLevel = 549,
								MobName = "Royal Squad",
								QuestName = "SkyExp2Quest",
								QuestIndex = 1,
								Island = "Skylands Upper",
								PortalEntrance = _vn(-7894.61767578125, 5547.1416015625, -380.29119873046875),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 24,
								QuestCFrame = _cf(-7906.81592, 5634.6626, -1411.99194, 0, 0, -1, 0, 1, 0, 1, 0, 0),
								MobCFrame = _cf(-7624.25244140625, 5658.13330078125, -1467.354248046875),
								SpawnPoints = {
									_cf(-7624.25244140625, 5658.13330078125, -1467.354248046875),
									_cf(-7710.1201171875, 5658.13330078125, -1350.4599609375),
								},
							},
							{
								Id = 24,
								Sea = 1,
								MinLevel = 550,
								MaxLevel = 624,
								MobName = "Royal Soldier",
								QuestName = "SkyExp2Quest",
								QuestIndex = 2,
								Island = "Skylands Upper",
								PortalEntrance = _vn(-7894.61767578125, 5547.1416015625, -380.29119873046875),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 23,
								QuestCFrame = _cf(-7906.81592, 5634.6626, -1411.99194, 0, 0, -1, 0, 1, 0, 1, 0, 0),
								MobCFrame = _cf(-7836.75341796875, 5645.6640625, -1790.6236572265625),
								SpawnPoints = {
									_cf(-7836.75341796875, 5645.6640625, -1790.6236572265625),
									_cf(-7950.10986328125, 5645.6640625, -1895.300048828125),
								},
							},
							{
								Id = 25,
								Sea = 1,
								MinLevel = 625,
								MaxLevel = 649,
								MobName = "Galley Pirate",
								QuestName = "FountainQuest",
								QuestIndex = 1,
								Island = "Fountain City",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 26,
								QuestCFrame = _cf(
									5259.81982,
									37.3500175,
									4050.0293,
									0.087131381,
									0,
									0.996196866,
									0,
									1,
									0,
									-0.996196866,
									0,
									0.087131381
								),
								MobCFrame = _cf(5551.02197265625, 78.90135192871094, 3930.412841796875),
								SpawnPoints = {
									_cf(5551.02197265625, 78.90135192871094, 3930.412841796875),
									_cf(5430.10986328125, 50.90135192871094, 3810.219970703125),
								},
							},
							{
								Id = 26,
								Sea = 1,
								MinLevel = 650,
								MaxLevel = 9999,
								MobName = "Galley Captain",
								QuestName = "FountainQuest",
								QuestIndex = 2,
								Island = "Fountain City",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 25,
								QuestCFrame = _cf(
									5259.81982,
									37.3500175,
									4050.0293,
									0.087131381,
									0,
									0.996196866,
									0,
									1,
									0,
									-0.996196866,
									0,
									0.087131381
								),
								MobCFrame = _cf(5441.95166015625, 42.50205993652344, 4950.09375),
								SpawnPoints = {
									_cf(5441.95166015625, 42.50205993652344, 4950.09375),
									_cf(5570.35009765625, 42.50205993652344, 4820.14990234375),
								},
							},
							{
								Id = 27,
								Sea = 2,
								MinLevel = 700,
								MaxLevel = 724,
								MobName = "Raider",
								QuestName = "Area1Quest",
								QuestIndex = 1,
								Island = "Kingdom of Rose",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 28,
								QuestCFrame = _cf(
									-429.543518,
									71.7699966,
									1836.18188,
									-0.22495985,
									0,
									-0.974368095,
									0,
									1,
									0,
									0.974368095,
									0,
									-0.22495985
								),
								MobCFrame = _cf(-728.3267211914062, 52.779319763183594, 2345.7705078125),
								SpawnPoints = {
									_cf(-728.3267211914062, 52.779319763183594, 2345.7705078125),
									_cf(-610.1500244140625, 52.779319763183594, 2240.300048828125),
								},
							},
							{
								Id = 28,
								Sea = 2,
								MinLevel = 725,
								MaxLevel = 774,
								MobName = "Mercenary",
								QuestName = "Area1Quest",
								QuestIndex = 2,
								Island = "Kingdom of Rose",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 27,
								QuestCFrame = _cf(
									-429.543518,
									71.7699966,
									1836.18188,
									-0.22495985,
									0,
									-0.974368095,
									0,
									1,
									0,
									0.974368095,
									0,
									-0.22495985
								),
								MobCFrame = _cf(-1004.3244018554688, 80.15886688232422, 1424.619384765625),
								SpawnPoints = {
									_cf(-1004.3244018554688, 80.15886688232422, 1424.619384765625),
									_cf(-1120.2099609375, 80.15886688232422, 1525.199951171875),
								},
							},
							{
								Id = 29,
								Sea = 2,
								MinLevel = 775,
								MaxLevel = 799,
								MobName = "Swan Pirate",
								QuestName = "Area2Quest",
								QuestIndex = 1,
								Island = "Kingdom of Rose",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 30,
								QuestCFrame = _cf(
									638.43811,
									71.769989,
									918.282898,
									0.139203906,
									0,
									0.99026376,
									0,
									1,
									0,
									-0.99026376,
									0,
									0.139203906
								),
								MobCFrame = _cf(1068.664306640625, 137.61428833007812, 1322.1051025390625),
								SpawnPoints = {
									_cf(1068.664306640625, 137.61428833007812, 1322.1051025390625),
									_cf(970.369446, 142.653198, 1217.3667),
								},
							},
							{
								Id = 30,
								Sea = 2,
								MinLevel = 800,
								MaxLevel = 874,
								MobName = "Factory Staff",
								QuestName = "Area2Quest",
								QuestIndex = 2,
								Island = "Kingdom of Rose",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 29,
								QuestCFrame = _cf(
									632.698608,
									73.1055908,
									918.666321,
									-0.0800253302,
									2.38797764e-08,
									-0.996792734,
									1.0155246e-09,
									1,
									2.3874831e-08,
									0.996792734,
									8.97396199e-10,
									-0.0800253302
								),
								MobCFrame = _cf(73.07867431640625, 81.86344146728516, -27.470672607421875),
								SpawnPoints = {
									_cf(73.07867431640625, 81.86344146728516, -27.470672607421875),
									_cf(210.4499969482422, 81.86344146728516, 40.150001525878906),
								},
							},
							{
								Id = 31,
								Sea = 2,
								MinLevel = 875,
								MaxLevel = 899,
								MobName = "Marine Lieutenant",
								QuestName = "MarineQuest3",
								QuestIndex = 1,
								Island = "Green Zone",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 32,
								QuestCFrame = _cf(
									-2440.79639,
									71.7140732,
									-3216.06812,
									0.866007268,
									0,
									0.500031412,
									0,
									1,
									0,
									-0.500031412,
									0,
									0.866007268
								),
								MobCFrame = _cf(-2821.372314453125, 75.89727783203125, -3070.089111328125),
								SpawnPoints = {
									_cf(-2821.372314453125, 75.89727783203125, -3070.089111328125),
									_cf(-2710.10986328125, 75.89727783203125, -2960.2099609375),
								},
							},
							{
								Id = 32,
								Sea = 2,
								MinLevel = 900,
								MaxLevel = 949,
								MobName = "Marine Captain",
								QuestName = "MarineQuest3",
								QuestIndex = 2,
								Island = "Green Zone",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 31,
								QuestCFrame = _cf(
									-2440.79639,
									71.7140732,
									-3216.06812,
									0.866007268,
									0,
									0.500031412,
									0,
									1,
									0,
									-0.500031412,
									0,
									0.866007268
								),
								MobCFrame = _cf(-1861.2310791015625, 80.17658233642578, -3254.697509765625),
								SpawnPoints = {
									_cf(-1861.2310791015625, 80.17658233642578, -3254.697509765625),
									_cf(-1975.1500244140625, 80.17658233642578, -3150.25),
								},
							},
							{
								Id = 33,
								Sea = 2,
								MinLevel = 950,
								MaxLevel = 974,
								MobName = "Zombie",
								QuestName = "ZombieQuest",
								QuestIndex = 1,
								Island = "Graveyard Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 34,
								QuestCFrame = _cf(
									-5497.06152,
									47.5923004,
									-795.237061,
									-0.29242146,
									0,
									-0.95628953,
									0,
									1,
									0,
									0.95628953,
									0,
									-0.29242146
								),
								MobCFrame = _cf(-5657.77685546875, 78.96973419189453, -928.68701171875),
								SpawnPoints = {
									_cf(-5657.77685546875, 78.96973419189453, -928.68701171875),
									_cf(-5540.10986328125, 78.96973419189453, -840.25),
								},
							},
							{
								Id = 34,
								Sea = 2,
								MinLevel = 975,
								MaxLevel = 999,
								MobName = "Vampire",
								QuestName = "ZombieQuest",
								QuestIndex = 2,
								Island = "Graveyard Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 33,
								QuestCFrame = _cf(
									-5497.06152,
									47.5923004,
									-795.237061,
									-0.29242146,
									0,
									-0.95628953,
									0,
									1,
									0,
									0.95628953,
									0,
									-0.29242146
								),
								MobCFrame = _cf(-6037.66796875, 32.18463897705078, -1340.6597900390625),
								SpawnPoints = {
									_cf(-6037.66796875, 32.18463897705078, -1340.6597900390625),
									_cf(-6041.29248046875, 6.4027109146118164, -1304.63330078125),
								},
							},
							{
								Id = 35,
								Sea = 2,
								MinLevel = 1000,
								MaxLevel = 1049,
								MobName = "Snow Trooper",
								QuestName = "SnowMountainQuest",
								QuestIndex = 1,
								Island = "Snow Mountain",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 36,
								QuestCFrame = _cf(
									609.858826,
									400.119904,
									-5372.25928,
									-0.374604106,
									0,
									0.92718488,
									0,
									1,
									0,
									-0.92718488,
									0,
									-0.374604106
								),
								MobCFrame = _cf(549.1473388671875, 427.3870544433594, -5563.69873046875),
								SpawnPoints = {
									_cf(549.1473388671875, 427.3870544433594, -5563.69873046875),
									_cf(670.2000122070312, 427.3870544433594, -5450.2001953125),
								},
							},
							{
								Id = 36,
								Sea = 2,
								MinLevel = 1050,
								MaxLevel = 1099,
								MobName = "Winter Warrior",
								QuestName = "SnowMountainQuest",
								QuestIndex = 2,
								Island = "Snow Mountain",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 35,
								QuestCFrame = _cf(
									609.858826,
									400.119904,
									-5372.25928,
									-0.374604106,
									0,
									0.92718488,
									0,
									1,
									0,
									-0.92718488,
									0,
									-0.374604106
								),
								MobCFrame = _cf(1142.7451171875, 475.6398010253906, -5199.41650390625),
								SpawnPoints = {
									_cf(1142.7451171875, 475.6398010253906, -5199.41650390625),
									_cf(1020.25, 475.6398010253906, -5310.14990234375),
								},
							},
							{
								Id = 37,
								Sea = 2,
								MinLevel = 1100,
								MaxLevel = 1124,
								MobName = "Lab Subordinate",
								QuestName = "IceSideQuest",
								QuestIndex = 1,
								Island = "Hot and Cold",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 38,
								QuestCFrame = _cf(
									-6064.06885,
									15.2422857,
									-4902.97852,
									0.453972578,
									-0,
									-0.891015649,
									0,
									1,
									-0,
									0.891015649,
									0,
									0.453972578
								),
								MobCFrame = _cf(-5707.4716796875, 15.951709747314453, -4513.39208984375),
								SpawnPoints = {
									_cf(-5707.4716796875, 15.951709747314453, -4513.39208984375),
									_cf(-5820.14990234375, 15.951709747314453, -4640.2998046875),
								},
							},
							{
								Id = 38,
								Sea = 2,
								MinLevel = 1125,
								MaxLevel = 1174,
								MobName = "Horned Warrior",
								QuestName = "IceSideQuest",
								QuestIndex = 2,
								Island = "Hot and Cold",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 37,
								QuestCFrame = _cf(
									-6064.06885,
									15.2422857,
									-4902.97852,
									0.453972578,
									-0,
									-0.891015649,
									0,
									1,
									-0,
									0.891015649,
									0,
									0.453972578
								),
								MobCFrame = _cf(-6341.36669921875, 15.951770782470703, -5723.162109375),
								SpawnPoints = {
									_cf(-6341.36669921875, 15.951770782470703, -5723.162109375),
									_cf(-6220.4501953125, 15.951770782470703, -5590.10009765625),
								},
							},
							{
								Id = 39,
								Sea = 2,
								MinLevel = 1175,
								MaxLevel = 1199,
								MobName = "Magma Ninja",
								QuestName = "FireSideQuest",
								QuestIndex = 1,
								Island = "Hot and Cold",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 40,
								QuestCFrame = _cf(
									-5428.03174,
									15.0622921,
									-5299.43457,
									-0.882952213,
									0,
									0.469463557,
									0,
									1,
									0,
									-0.469463557,
									0,
									-0.882952213
								),
								MobCFrame = _cf(-5449.6728515625, 76.65874481201172, -5808.20068359375),
								SpawnPoints = {
									_cf(-5449.6728515625, 76.65874481201172, -5808.20068359375),
									_cf(-5320.14990234375, 76.65874481201172, -5690.25),
								},
							},
							{
								Id = 40,
								Sea = 2,
								MinLevel = 1200,
								MaxLevel = 1249,
								MobName = "Lava Pirate",
								QuestName = "FireSideQuest",
								QuestIndex = 2,
								Island = "Hot and Cold",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 39,
								QuestCFrame = _cf(
									-5428.03174,
									15.0622921,
									-5299.43457,
									-0.882952213,
									0,
									0.469463557,
									0,
									1,
									0,
									-0.469463557,
									0,
									-0.882952213
								),
								MobCFrame = _cf(-5213.33154296875, 49.73788070678711, -4701.451171875),
								SpawnPoints = {
									_cf(-5213.33154296875, 49.73788070678711, -4701.451171875),
									_cf(-5110.2001953125, 49.73788070678711, -4590.35009765625),
								},
							},
							{
								Id = 41,
								Sea = 2,
								MinLevel = 1250,
								MaxLevel = 1274,
								MobName = "Ship Deckhand",
								QuestName = "ShipQuest1",
								QuestIndex = 1,
								Island = "Cursed Ship",
								PortalEntrance = _vn(923.21252441406, 126.9760055542, 32852.83203125),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 42,
								QuestCFrame = _cf(1037.80127, 125.092171, 32911.6016),
								MobCFrame = _cf(1212.0111083984375, 150.79205322265625, 33059.24609375),
								SpawnPoints = {
									_cf(1212.0111083984375, 150.79205322265625, 33059.24609375),
									_cf(1120.25, 150.79205322265625, 32960.1015625),
								},
							},
							{
								Id = 42,
								Sea = 2,
								MinLevel = 1275,
								MaxLevel = 1299,
								MobName = "Ship Engineer",
								QuestName = "ShipQuest1",
								QuestIndex = 2,
								Island = "Cursed Ship",
								PortalEntrance = _vn(923.21252441406, 126.9760055542, 32852.83203125),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 41,
								QuestCFrame = _cf(1037.80127, 125.092171, 32911.6016),
								MobCFrame = _cf(919.4786376953125, 43.54401397705078, 32779.96875),
								SpawnPoints = {
									_cf(919.4786376953125, 43.54401397705078, 32779.96875),
									_cf(860.1500244140625, 43.54401397705078, 32890.25),
								},
							},
							{
								Id = 43,
								Sea = 2,
								MinLevel = 1300,
								MaxLevel = 1324,
								MobName = "Ship Steward",
								QuestName = "ShipQuest2",
								QuestIndex = 1,
								Island = "Cursed Ship",
								PortalEntrance = _vn(923.21252441406, 126.9760055542, 32852.83203125),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 44,
								QuestCFrame = _cf(968.80957, 125.092171, 33244.125),
								MobCFrame = _cf(919.4385375976562, 129.55599975585938, 33436.03515625),
								SpawnPoints = {
									_cf(919.4385375976562, 129.55599975585938, 33436.03515625),
									_cf(1020.25, 129.55599975585938, 33340.1015625),
								},
							},
							{
								Id = 44,
								Sea = 2,
								MinLevel = 1325,
								MaxLevel = 1349,
								MobName = "Ship Officer",
								QuestName = "ShipQuest2",
								QuestIndex = 2,
								Island = "Cursed Ship",
								PortalEntrance = _vn(923.21252441406, 126.9760055542, 32852.83203125),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 43,
								QuestCFrame = _cf(968.80957, 125.092171, 33244.125),
								MobCFrame = _cf(1036.0179443359375, 181.4390411376953, 33315.7265625),
								SpawnPoints = {
									_cf(1036.0179443359375, 181.4390411376953, 33315.7265625),
									_cf(940.1500244140625, 181.4390411376953, 33410.25),
								},
							},
							{
								Id = 45,
								Sea = 2,
								MinLevel = 1350,
								MaxLevel = 1374,
								MobName = "Arctic Warrior",
								QuestName = "FrostQuest",
								QuestIndex = 1,
								Island = "Ice Castle",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 46,
								QuestCFrame = _cf(
									5667.6582,
									26.7997818,
									-6486.08984,
									-0.933587909,
									0,
									-0.358349502,
									0,
									1,
									0,
									0.358349502,
									0,
									-0.933587909
								),
								MobCFrame = _cf(5966.24609375, 62.97002029418945, -6179.3828125),
								SpawnPoints = {
									_cf(5966.24609375, 62.97002029418945, -6179.3828125),
									_cf(5840.2998046875, 62.97002029418945, -6290.14990234375),
								},
							},
							{
								Id = 46,
								Sea = 2,
								MinLevel = 1375,
								MaxLevel = 1424,
								MobName = "Snow Lurker",
								QuestName = "FrostQuest",
								QuestIndex = 2,
								Island = "Ice Castle",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 45,
								QuestCFrame = _cf(
									5667.6582,
									26.7997818,
									-6486.08984,
									-0.933587909,
									0,
									-0.358349502,
									0,
									1,
									0,
									0.358349502,
									0,
									-0.933587909
								),
								MobCFrame = _cf(5407.07373046875, 69.19437408447266, -6880.88037109375),
								SpawnPoints = {
									_cf(5407.07373046875, 69.19437408447266, -6880.88037109375),
									_cf(5525.10009765625, 69.19437408447266, -6760.2998046875),
								},
							},
							{
								Id = 47,
								Sea = 2,
								MinLevel = 1425,
								MaxLevel = 1449,
								MobName = "Sea Soldier",
								QuestName = "ForgottenQuest",
								QuestIndex = 1,
								Island = "Forgotten Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 48,
								QuestCFrame = _cf(
									-3054.44458,
									235.544281,
									-10142.8193,
									0.990270376,
									-0,
									-0.13915664,
									0,
									1,
									-0,
									0.13915664,
									0,
									0.990270376
								),
								MobCFrame = _cf(-3028.2236328125, 64.67451477050781, -9775.4267578125),
								SpawnPoints = {
									_cf(-3028.2236328125, 64.67451477050781, -9775.4267578125),
									_cf(-2920.14990234375, 64.67451477050781, -9890.25),
								},
							},
							{
								Id = 48,
								Sea = 2,
								MinLevel = 1450,
								MaxLevel = 9999,
								MobName = "Water Fighter",
								QuestName = "ForgottenQuest",
								QuestIndex = 2,
								Island = "Forgotten Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 47,
								QuestCFrame = _cf(
									-3054.44458,
									235.544281,
									-10142.8193,
									0.990270376,
									-0,
									-0.13915664,
									0,
									1,
									-0,
									0.13915664,
									0,
									0.990270376
								),
								MobCFrame = _cf(-3352.9013671875, 285.01556396484375, -10534.841796875),
								SpawnPoints = {
									_cf(-3352.9013671875, 285.01556396484375, -10534.841796875),
									_cf(-3240.10009765625, 285.01556396484375, -10420.2001953125),
								},
							},
							{
								Id = 49,
								Sea = 3,
								MinLevel = 1500,
								MaxLevel = 1524,
								MobName = "Pirate Millionaire",
								QuestName = "PiratePortQuest",
								QuestIndex = 1,
								Island = "Port Town",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 50,
								QuestCFrame = _cf(
									-290.074677,
									42.9034653,
									5581.58984,
									0.965929627,
									-0,
									-0.258804798,
									0,
									1,
									-0,
									0.258804798,
									0,
									0.965929627
								),
								MobCFrame = _cf(-245.9963836669922, 47.30615234375, 5584.1005859375),
								SpawnPoints = {
									_cf(-245.9963836669922, 47.30615234375, 5584.1005859375),
									_cf(-350.1499938964844, 47.30615234375, 5710.25),
								},
							},
							{
								Id = 50,
								Sea = 3,
								MinLevel = 1525,
								MaxLevel = 1574,
								MobName = "Pistol Billionaire",
								QuestName = "PiratePortQuest",
								QuestIndex = 2,
								Island = "Port Town",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 49,
								QuestCFrame = _cf(
									-290.074677,
									42.9034653,
									5581.58984,
									0.965929627,
									-0,
									-0.258804798,
									0,
									1,
									-0,
									0.258804798,
									0,
									0.965929627
								),
								MobCFrame = _cf(-187.3301544189453, 86.23987579345703, 6013.513671875),
								SpawnPoints = {
									_cf(-187.3301544189453, 86.23987579345703, 6013.513671875),
									_cf(-80.25, 86.23987579345703, 5890.10009765625),
								},
							},
							{
								Id = 51,
								Sea = 3,
								MinLevel = 1575,
								MaxLevel = 1599,
								MobName = "Dragon Crew Warrior",
								QuestName = "DragonCrewQuest",
								QuestIndex = 1,
								Island = "Hydra Island",
								PortalEntrance = _vn(5661.5322265625, 1013.0907592773438, -334.96499633789062),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 52,
								QuestCFrame = _cf(6750.4951171875, 127.44916534423828, -711.0308837890625),
								MobCFrame = _cf(6709.763671875, 52.34429931640625, -1139.0296630859375),
								SpawnPoints = {
									_cf(6709.763671875, 52.34429931640625, -1139.0296630859375),
									_cf(6580.25, 52.34429931640625, -1015.4000244140625),
								},
							},
							{
								Id = 52,
								Sea = 3,
								MinLevel = 1600,
								MaxLevel = 1624,
								MobName = "Dragon Crew Archer",
								QuestName = "DragonCrewQuest",
								QuestIndex = 2,
								Island = "Hydra Island",
								PortalEntrance = _vn(5661.5322265625, 1013.0907592773438, -334.96499633789062),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 51,
								QuestCFrame = _cf(6750.4951171875, 127.44916534423828, -711.0308837890625),
								MobCFrame = _cf(6668.76171875, 481.3769226074219, 329.1220703125),
								SpawnPoints = {
									_cf(6668.76171875, 481.3769226074219, 329.1220703125),
									_cf(6540.10009765625, 481.3769226074219, 210.4499969482422),
								},
							},
							{
								Id = 53,
								Sea = 3,
								MinLevel = 1625,
								MaxLevel = 1649,
								MobName = "Hydra Enforcer",
								QuestName = "VenomCrewQuest",
								QuestIndex = 1,
								Island = "Hydra Island",
								PortalEntrance = _vn(5661.5322265625, 1013.0907592773438, -334.96499633789062),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 54,
								QuestCFrame = _cf(5446.87939453125, 601.6294555664062, 749.4567260742188),
								MobCFrame = _cf(4547.115234375, 1003.1021728515625, 334.19482421875),
								SpawnPoints = {
									_cf(4547.115234375, 1003.1021728515625, 334.19482421875),
									_cf(4620.61572265625, 1002.2954711914062, 399.08688354492188),
								},
							},
							{
								Id = 54,
								Sea = 3,
								MinLevel = 1650,
								MaxLevel = 1699,
								MobName = "Venomous Assailant",
								QuestName = "VenomCrewQuest",
								QuestIndex = 2,
								Island = "Hydra Island",
								PortalEntrance = _vn(5661.5322265625, 1013.0907592773438, -334.96499633789062),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 53,
								QuestCFrame = _cf(5446.87939453125, 601.6294555664062, 749.4567260742188),
								MobCFrame = _cf(4674.9267578125, 1134.8265380859375, 846.307373046875),
								SpawnPoints = {
									_cf(4674.9267578125, 1134.8265380859375, 846.307373046875),
									_cf(4620.61572265625, 1002.2954711914062, 399.08688354492188),
								},
							},
							{
								Id = 55,
								Sea = 3,
								MinLevel = 1700,
								MaxLevel = 1724,
								MobName = "Marine Commodore",
								QuestName = "MarineTreeIsland",
								QuestIndex = 1,
								Island = "Great Tree",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 56,
								QuestCFrame = _cf(2481.0922851562, 74.270492553711, -6779.640625),
								MobCFrame = _cf(2577.25390625, 75.61000061035156, -7739.8720703125),
								SpawnPoints = {
									_cf(2577.25390625, 75.61000061035156, -7739.8720703125),
									_cf(2690.25, 75.61000061035156, -7620.14990234375),
								},
							},
							{
								Id = 56,
								Sea = 3,
								MinLevel = 1725,
								MaxLevel = 1774,
								MobName = "Marine Rear Admiral",
								QuestName = "MarineTreeIsland",
								QuestIndex = 2,
								Island = "Great Tree",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 55,
								QuestCFrame = _cf(2481.0922851562, 74.270492553711, -6779.640625),
								MobCFrame = _cf(3761.81005859375, 123.91200256347656, -6823.52197265625),
								SpawnPoints = {
									_cf(3761.81005859375, 123.91200256347656, -6823.52197265625),
									_cf(3640.14990234375, 123.91200256347656, -6940.2998046875),
								},
							},
							{
								Id = 57,
								Sea = 3,
								MinLevel = 1775,
								MaxLevel = 1799,
								MobName = "Fishman Raider",
								QuestName = "DeepForestIsland3",
								QuestIndex = 1,
								Island = "Floating Turtle",
								PortalEntrance = _vn(-12471.169921875, 374.94024658203, -7551.677734375),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 58,
								QuestCFrame = _cf(
									-10581.6563,
									330.872955,
									-8761.18652,
									-0.882952213,
									0,
									0.469463557,
									0,
									1,
									0,
									-0.469463557,
									0,
									-0.882952213
								),
								MobCFrame = _cf(-10407.5263671875, 331.76263427734375, -8368.5166015625),
								SpawnPoints = {
									_cf(-10407.5263671875, 331.76263427734375, -8368.5166015625),
									_cf(-10520.2001953125, 331.76263427734375, -8490.2998046875),
								},
							},
							{
								Id = 58,
								Sea = 3,
								MinLevel = 1800,
								MaxLevel = 1824,
								MobName = "Fishman Captain",
								QuestName = "DeepForestIsland3",
								QuestIndex = 2,
								Island = "Floating Turtle",
								PortalEntrance = _vn(-12471.169921875, 374.94024658203, -7551.677734375),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 57,
								QuestCFrame = _cf(
									-10581.6563,
									330.872955,
									-8761.18652,
									-0.882952213,
									0,
									0.469463557,
									0,
									1,
									0,
									-0.469463557,
									0,
									-0.882952213
								),
								MobCFrame = _cf(-10994.701171875, 352.38140869140625, -9002.1103515625),
								SpawnPoints = {
									_cf(-10994.701171875, 352.38140869140625, -9002.1103515625),
									_cf(-10870.25, 352.38140869140625, -8890.150390625),
								},
							},
							{
								Id = 59,
								Sea = 3,
								MinLevel = 1825,
								MaxLevel = 1849,
								MobName = "Forest Pirate",
								QuestName = "DeepForestIsland",
								QuestIndex = 1,
								Island = "Floating Turtle",
								PortalEntrance = _vn(-12471.169921875, 374.94024658203, -7551.677734375),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 60,
								QuestCFrame = _cf(
									-13234.04,
									331.488495,
									-7625.40137,
									0.707134247,
									-0,
									-0.707079291,
									0,
									1,
									-0,
									0.707079291,
									0,
									0.707134247
								),
								MobCFrame = _cf(-13274.478515625, 332.3781433105469, -7769.58056640625),
								SpawnPoints = {
									_cf(-13274.478515625, 332.3781433105469, -7769.58056640625),
									_cf(-13410.2001953125, 332.3781433105469, -7890.10009765625),
								},
							},
							{
								Id = 60,
								Sea = 3,
								MinLevel = 1850,
								MaxLevel = 1899,
								MobName = "Mythological Pirate",
								QuestName = "DeepForestIsland",
								QuestIndex = 2,
								Island = "Floating Turtle",
								PortalEntrance = _vn(-12471.169921875, 374.94024658203, -7551.677734375),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 59,
								QuestCFrame = _cf(
									-13234.04,
									331.488495,
									-7625.40137,
									0.707134247,
									-0,
									-0.707079291,
									0,
									1,
									-0,
									0.707079291,
									0,
									0.707134247
								),
								MobCFrame = _cf(-13680.607421875, 501.08154296875, -6991.189453125),
								SpawnPoints = {
									_cf(-13680.607421875, 501.08154296875, -6991.189453125),
									_cf(-13540.150390625, 501.08154296875, -7110.25),
								},
							},
							{
								Id = 61,
								Sea = 3,
								MinLevel = 1900,
								MaxLevel = 1924,
								MobName = "Jungle Pirate",
								QuestName = "DeepForestIsland2",
								QuestIndex = 1,
								Island = "Floating Turtle",
								PortalEntrance = _vn(-12471.169921875, 374.94024658203, -7551.677734375),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 62,
								QuestCFrame = _cf(
									-12680.3828,
									388.859985,
									-9902.01953,
									-0.0871315002,
									0,
									0.996196866,
									0,
									1,
									0,
									-0.996196866,
									0,
									-0.0871315002
								),
								MobCFrame = _cf(-12256.16015625, 331.73828125, -10485.8369140625),
								SpawnPoints = {
									_cf(-12256.16015625, 331.73828125, -10485.8369140625),
									_cf(-12370.25, 331.73828125, -10340.150390625),
								},
							},
							{
								Id = 62,
								Sea = 3,
								MinLevel = 1925,
								MaxLevel = 1974,
								MobName = "Musketeer Pirate",
								QuestName = "DeepForestIsland2",
								QuestIndex = 2,
								Island = "Floating Turtle",
								PortalEntrance = _vn(-12471.169921875, 374.94024658203, -7551.677734375),
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 61,
								QuestCFrame = _cf(
									-12680.3828,
									388.859985,
									-9902.01953,
									-0.0871315002,
									0,
									0.996196866,
									0,
									1,
									0,
									-0.996196866,
									0,
									-0.0871315002
								),
								MobCFrame = _cf(-13457.904296875, 391.545654296875, -9859.177734375),
								SpawnPoints = {
									_cf(-13457.904296875, 391.545654296875, -9859.177734375),
									_cf(-13320.150390625, 391.545654296875, -9740.25),
								},
							},
							{
								Id = 63,
								Sea = 3,
								MinLevel = 1975,
								MaxLevel = 1999,
								MobName = "Reborn Skeleton",
								QuestName = "HauntedQuest1",
								QuestIndex = 1,
								Island = "Haunted Castle",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 64,
								QuestCFrame = _cf(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, -0, -1, 0, 0),
								MobCFrame = _cf(-8763.7236328125, 165.72299194335938, 6159.86181640625),
								SpawnPoints = {
									_cf(-8763.7236328125, 165.72299194335938, 6159.86181640625),
									_cf(-8890.150390625, 165.72299194335938, 6040.25),
								},
							},
							{
								Id = 64,
								Sea = 3,
								MinLevel = 2000,
								MaxLevel = 2024,
								MobName = "Living Zombie",
								QuestName = "HauntedQuest1",
								QuestIndex = 2,
								Island = "Haunted Castle",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 63,
								QuestCFrame = _cf(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, -0, -1, 0, 0),
								MobCFrame = _cf(-10144.1318359375, 138.62667846679688, 5838.0888671875),
								SpawnPoints = {
									_cf(-10144.1318359375, 138.62667846679688, 5838.0888671875),
									_cf(-10138.3974609375, 138.6524658203125, 5902.89208984375),
								},
							},
							{
								Id = 65,
								Sea = 3,
								MinLevel = 2025,
								MaxLevel = 2049,
								MobName = "Demonic Soul",
								QuestName = "HauntedQuest2",
								QuestIndex = 1,
								Island = "Haunted Castle",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 66,
								QuestCFrame = _cf(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0),
								MobCFrame = _cf(-9505.8720703125, 172.10482788085938, 6158.9931640625),
								SpawnPoints = {
									_cf(-9505.8720703125, 172.10482788085938, 6158.9931640625),
									_cf(-9495.6806640625, 453.58624267578125, 5977.3486328125),
								},
							},
							{
								Id = 66,
								Sea = 3,
								MinLevel = 2050,
								MaxLevel = 2074,
								MobName = "Posessed Mummy",
								QuestName = "HauntedQuest2",
								QuestIndex = 2,
								Island = "Haunted Castle",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 65,
								QuestCFrame = _cf(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0),
								MobCFrame = _cf(-9582.0224609375, 6.251527309417725, 6205.478515625),
								SpawnPoints = {
									_cf(-9582.0224609375, 6.251527309417725, 6205.478515625),
									_cf(-9470.150390625, 6.251527309417725, 6310.25),
								},
							},
							{
								Id = 67,
								Sea = 3,
								MinLevel = 2075,
								MaxLevel = 2099,
								MobName = "Peanut Scout",
								QuestName = "NutsIslandQuest",
								QuestIndex = 1,
								Island = "Peanut Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 68,
								QuestCFrame = _cf(-2104.3908691406, 38.104167938232, -10194.21875),
								MobCFrame = _cf(-2143.241943359375, 47.72198486328125, -10029.9951171875),
								SpawnPoints = {
									_cf(-2143.241943359375, 47.72198486328125, -10029.9951171875),
									_cf(-2030.25, 47.72198486328125, -10140.150390625),
								},
							},
							{
								Id = 68,
								Sea = 3,
								MinLevel = 2100,
								MaxLevel = 2124,
								MobName = "Peanut President",
								QuestName = "NutsIslandQuest",
								QuestIndex = 2,
								Island = "Peanut Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 67,
								QuestCFrame = _cf(-2104.3908691406, 38.104167938232, -10194.21875),
								MobCFrame = _cf(-1859.35400390625, 38.10316848754883, -10422.4296875),
								SpawnPoints = {
									_cf(-1859.35400390625, 38.10316848754883, -10422.4296875),
									_cf(-1960.1500244140625, 38.10316848754883, -10310.25),
								},
							},
							{
								Id = 69,
								Sea = 3,
								MinLevel = 2125,
								MaxLevel = 2149,
								MobName = "Ice Cream Chef",
								QuestName = "IceCreamIslandQuest",
								QuestIndex = 1,
								Island = "Ice Cream Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 70,
								QuestCFrame = _cf(-820.64825439453, 65.819526672363, -10965.795898438),
								MobCFrame = _cf(-872.24658203125, 65.81957244873047, -10919.95703125),
								SpawnPoints = {
									_cf(-872.24658203125, 65.81957244873047, -10919.95703125),
									_cf(-740.25, 65.81957244873047, -11040.150390625),
								},
							},
							{
								Id = 70,
								Sea = 3,
								MinLevel = 2150,
								MaxLevel = 2199,
								MobName = "Ice Cream Commander",
								QuestName = "IceCreamIslandQuest",
								QuestIndex = 2,
								Island = "Ice Cream Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 69,
								QuestCFrame = _cf(-820.64825439453, 65.819526672363, -10965.795898438),
								MobCFrame = _cf(-558.06103515625, 112.04895782470703, -11290.7744140625),
								SpawnPoints = {
									_cf(-558.06103515625, 112.04895782470703, -11290.7744140625),
									_cf(-680.1500244140625, 112.04895782470703, -11180.25),
								},
							},
							{
								Id = 71,
								Sea = 3,
								MinLevel = 2200,
								MaxLevel = 2224,
								MobName = "Cookie Crafter",
								QuestName = "CakeQuest1",
								QuestIndex = 1,
								Island = "Cake Loaf",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 72,
								QuestCFrame = _cf(
									-2021.32007,
									37.7982254,
									-12028.7295,
									0.957576931,
									-8.80302053e-08,
									0.288177818,
									6.9301187e-08,
									1,
									7.51931211e-08,
									-0.288177818,
									-5.2032135e-08,
									0.957576931
								),
								MobCFrame = _cf(-2374.13671875, 37.79826354980469, -12125.30859375),
								SpawnPoints = {
									_cf(-2374.13671875, 37.79826354980469, -12125.30859375),
									_cf(-2240.25, 37.79826354980469, -12240.150390625),
								},
							},
							{
								Id = 72,
								Sea = 3,
								MinLevel = 2225,
								MaxLevel = 2249,
								MobName = "Cake Guard",
								QuestName = "CakeQuest1",
								QuestIndex = 2,
								Island = "Cake Loaf",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 71,
								QuestCFrame = _cf(
									-2021.32007,
									37.7982254,
									-12028.7295,
									0.957576931,
									-8.80302053e-08,
									0.288177818,
									6.9301187e-08,
									1,
									7.51931211e-08,
									-0.288177818,
									-5.2032135e-08,
									0.957576931
								),
								MobCFrame = _cf(-1598.3070068359375, 43.773197174072266, -12244.5810546875),
								SpawnPoints = {
									_cf(-1598.3070068359375, 43.773197174072266, -12244.5810546875),
									_cf(-1720.1500244140625, 43.773197174072266, -12360.25),
								},
							},
							{
								Id = 73,
								Sea = 3,
								MinLevel = 2250,
								MaxLevel = 2274,
								MobName = "Baking Staff",
								QuestName = "CakeQuest2",
								QuestIndex = 1,
								Island = "Cake Loaf",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 74,
								QuestCFrame = _cf(
									-1927.91602,
									37.7981339,
									-12842.5391,
									-0.96804446,
									4.22142143e-08,
									0.250778586,
									4.74911062e-08,
									1,
									1.49904711e-08,
									-0.250778586,
									2.64211941e-08,
									-0.96804446
								),
								MobCFrame = _cf(-1887.8099365234375, 77.6185073852539, -12998.3505859375),
								SpawnPoints = {
									_cf(-1887.8099365234375, 77.6185073852539, -12998.3505859375),
									_cf(-1760.25, 77.6185073852539, -12870.150390625),
								},
							},
							{
								Id = 74,
								Sea = 3,
								MinLevel = 2275,
								MaxLevel = 2299,
								MobName = "Head Baker",
								QuestName = "CakeQuest2",
								QuestIndex = 2,
								Island = "Cake Loaf",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 73,
								QuestCFrame = _cf(
									-1927.91602,
									37.7981339,
									-12842.5391,
									-0.96804446,
									4.22142143e-08,
									0.250778586,
									4.74911062e-08,
									1,
									1.49904711e-08,
									-0.250778586,
									2.64211941e-08,
									-0.96804446
								),
								MobCFrame = _cf(-2216.188232421875, 82.884521484375, -12869.2939453125),
								SpawnPoints = {
									_cf(-2216.188232421875, 82.884521484375, -12869.2939453125),
									_cf(-2090.150146484375, 82.884521484375, -12740.25),
								},
							},
							{
								Id = 75,
								Sea = 3,
								MinLevel = 2300,
								MaxLevel = 2324,
								MobName = "Cocoa Warrior",
								QuestName = "ChocQuest1",
								QuestIndex = 1,
								Island = "Chocolate Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 76,
								QuestCFrame = _cf(233.22836303710938, 29.876001358032227, -12201.2333984375),
								MobCFrame = _cf(-21.55328369140625, 80.57499694824219, -12352.3876953125),
								SpawnPoints = {
									_cf(-21.55328369140625, 80.57499694824219, -12352.3876953125),
									_cf(110.25, 80.57499694824219, -12240.150390625),
								},
							},
							{
								Id = 76,
								Sea = 3,
								MinLevel = 2325,
								MaxLevel = 2349,
								MobName = "Chocolate Bar Battler",
								QuestName = "ChocQuest1",
								QuestIndex = 2,
								Island = "Chocolate Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 75,
								QuestCFrame = _cf(233.22836303710938, 29.876001358032227, -12201.2333984375),
								MobCFrame = _cf(582.590576171875, 77.18809509277344, -12463.162109375),
								SpawnPoints = {
									_cf(582.590576171875, 77.18809509277344, -12463.162109375),
									_cf(460.1499938964844, 77.18809509277344, -12340.25),
								},
							},
							{
								Id = 77,
								Sea = 3,
								MinLevel = 2350,
								MaxLevel = 2374,
								MobName = "Sweet Thief",
								QuestName = "ChocQuest2",
								QuestIndex = 1,
								Island = "Chocolate Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 78,
								QuestCFrame = _cf(150.5066375732422, 30.693693161010742, -12774.5029296875),
								MobCFrame = _cf(165.1884765625, 76.05885314941406, -12600.8369140625),
								SpawnPoints = {
									_cf(165.1884765625, 76.05885314941406, -12600.8369140625),
									_cf(280.25, 76.05885314941406, -12720.150390625),
								},
							},
							{
								Id = 78,
								Sea = 3,
								MinLevel = 2375,
								MaxLevel = 2399,
								MobName = "Candy Rebel",
								QuestName = "ChocQuest2",
								QuestIndex = 2,
								Island = "Chocolate Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 77,
								QuestCFrame = _cf(150.5066375732422, 30.693693161010742, -12774.5029296875),
								MobCFrame = _cf(134.86563110351562, 77.2476806640625, -12876.5478515625),
								SpawnPoints = {
									_cf(134.86563110351562, 77.2476806640625, -12876.5478515625),
									_cf(40.150001525878906, 77.2476806640625, -12980.25),
								},
							},
							{
								Id = 79,
								Sea = 3,
								MinLevel = 2400,
								MaxLevel = 2424,
								MobName = "Candy Pirate",
								QuestName = "CandyQuest1",
								QuestIndex = 1,
								Island = "Candy Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 80,
								QuestCFrame = _cf(-1150.0400390625, 20.378934860229492, -14446.3349609375),
								MobCFrame = _cf(-1310.5003662109375, 26.016523361206055, -14562.404296875),
								SpawnPoints = {
									_cf(-1310.5003662109375, 26.016523361206055, -14562.404296875),
									_cf(-1200.25, 26.016523361206055, -14670.150390625),
								},
							},
							{
								Id = 80,
								Sea = 3,
								MinLevel = 2425,
								MaxLevel = 2449,
								MobName = "Snow Demon",
								QuestName = "CandyQuest1",
								QuestIndex = 2,
								Island = "Candy Island",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 79,
								QuestCFrame = _cf(-1150.0400390625, 20.378934860229492, -14446.3349609375),
								MobCFrame = _cf(-880.2006225585938, 71.24776458740234, -14538.609375),
								SpawnPoints = {
									_cf(-880.2006225585938, 71.24776458740234, -14538.609375),
									_cf(-760.1500244140625, 71.24776458740234, -14410.25),
								},
							},
							{
								Id = 81,
								Sea = 3,
								MinLevel = 2450,
								MaxLevel = 2474,
								MobName = "Isle Outlaw",
								QuestName = "TikiQuest1",
								QuestIndex = 1,
								Island = "Tiki Outpost",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 82,
								QuestCFrame = _cf(-16547.748046875, 61.13533401489258, -173.41360473632812),
								MobCFrame = _cf(-16442.814453125, 116.13899993896484, -264.4637756347656),
								SpawnPoints = {
									_cf(-16442.814453125, 116.13899993896484, -264.4637756347656),
									_cf(-16310.25, 116.13899993896484, -180.14999389648438),
								},
							},
							{
								Id = 82,
								Sea = 3,
								MinLevel = 2475,
								MaxLevel = 2499,
								MobName = "Island Boy",
								QuestName = "TikiQuest1",
								QuestIndex = 2,
								Island = "Tiki Outpost",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 81,
								QuestCFrame = _cf(-16547.748046875, 61.13533401489258, -173.41360473632812),
								MobCFrame = _cf(-16901.26171875, 84.06756591796875, -192.88906860351562),
								SpawnPoints = {
									_cf(-16901.26171875, 84.06756591796875, -192.88906860351562),
									_cf(-16780.150390625, 84.06756591796875, -310.25),
								},
							},
							{
								Id = 83,
								Sea = 3,
								MinLevel = 2500,
								MaxLevel = 2524,
								MobName = "Sun-kissed Warrior",
								QuestName = "TikiQuest2",
								QuestIndex = 1,
								Island = "Tiki Outpost",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 84,
								QuestCFrame = _cf(-16539.078125, 55.68632888793945, 1051.5738525390625),
								MobCFrame = _cf(-16349.8779296875, 92.0808334350586, 1123.4169921875),
								SpawnPoints = {
									_cf(-16349.8779296875, 92.0808334350586, 1123.4169921875),
									_cf(-16470.25, 92.0808334350586, 1240.1500244140625),
								},
							},
							{
								Id = 84,
								Sea = 3,
								MinLevel = 2525,
								MaxLevel = 2549,
								MobName = "Isle Champion",
								QuestName = "TikiQuest2",
								QuestIndex = 2,
								Island = "Tiki Outpost",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 83,
								QuestCFrame = _cf(-16539.078125, 55.68632888793945, 1051.5738525390625),
								MobCFrame = _cf(-16641.6796875, 235.7825469970703, 1031.282958984375),
								SpawnPoints = {
									_cf(-16641.6796875, 235.7825469970703, 1031.282958984375),
									_cf(-16760.150390625, 235.7825469970703, 1150.25),
								},
							},
							{
								Id = 85,
								Sea = 3,
								MinLevel = 2550,
								MaxLevel = 2574,
								MobName = "Serpent Hunter",
								QuestName = "TikiQuest3",
								QuestIndex = 1,
								Island = "Tiki Outpost",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 86,
								QuestCFrame = _cf(-16665.19140625, 104.59640502929688, 1579.6943359375),
								MobCFrame = _cf(-16521.0625, 106.09284973144531, 1488.78466796875),
								SpawnPoints = {
									_cf(-16521.0625, 106.09284973144531, 1488.78466796875),
									_cf(-16640.25, 106.09284973144531, 1370.1500244140625),
								},
							},
							{
								Id = 86,
								Sea = 3,
								MinLevel = 2575,
								MaxLevel = 2599,
								MobName = "Skull Slayer",
								QuestName = "TikiQuest3",
								QuestIndex = 2,
								Island = "Tiki Outpost",
								PortalEntrance = nil,
								IsSubmerged = _F,
								DoubleQuestSkip = _T,
								DoubleQuestPartner = 85,
								QuestCFrame = _cf(-16665.19140625, 104.59640502929688, 1579.6943359375),
								MobCFrame = _cf(-16855.04296875, 122.4572525024414, 1478.1531982421875),
								SpawnPoints = {
									_cf(-16855.04296875, 122.4572525024414, 1478.1531982421875),
									_cf(-16740.150390625, 122.4572525024414, 1620.25),
								},
							},
							{
								Id = 87,
								Sea = 3,
								MinLevel = 2600,
								MaxLevel = 9999,
								MobName = "Reef Bandit",
								QuestName = "SubmergedQuest1",
								QuestIndex = 1,
								Island = "Submerged Island",
								PortalEntrance = nil,
								IsSubmerged = _T,
								DoubleQuestSkip = _F,
								DoubleQuestPartner = nil,
								QuestCFrame = _cf(-16665.19140625, 104.59640502929688, 1579.6943359375),
								MobCFrame = _cf(10533.28, 0, 9940.48),
								SpawnPoints = {
									_cf(10533.28, 0, 9940.48),
									_cf(-16855.04296875, 122.4572525024414, 1478.1531982421875),
								},
							},
						}
						aO.LevelQuest = LQ
						function aO.FindLevelEntryById(id)
							for _, aQ in _ip(LQ) do
								if aQ.Id == id then
									return aQ
								end
							end
							return nil
						end
						function aO.FindLevelEntryByMob(aQ)
							for _, aR in _ip(LQ) do
								if aR.MobName == aQ then
									return aR
								end
							end
							return nil
						end
						function aO.GetPrimaryLevelQuest(aQ)
							local lv = aQ or BF.GetLevel()
							local aR = nil
							for _, aS in _ip(LQ) do
								if aS.Sea == S.Sea then
									aR = aS
									if lv >= aS.MinLevel and lv <= aS.MaxLevel then
										return aS
									end
								end
							end
							return aR
						end
						function aO.ResolveDoubleQuest(aQ)
							if not aQ then
								return nil
							end
							if not S.DoubleQuest or not aQ.DoubleQuestSkip or not aQ.DoubleQuestPartner then
								return aQ
							end
							local aR = aO.FindLevelEntryById(aQ.DoubleQuestPartner)
							if not aR then
								return aQ
							end
							local aS, aT = aP.GetQuestBanner()
							if aS and aT ~= "" then
								if aT:find(aQ.MobName, 1, _T) then
									RT.ActiveQuestEntry = aQ
									return aQ
								end
								if aT:find(aR.MobName, 1, _T) then
									RT.ActiveQuestEntry = aR
									return aR
								end
							end
							local aU = aP.FindEnemy(aQ.MobName)
							if aU then
								RT.ActiveQuestEntry = aQ
								return aQ
							end
							local aV = aP.FindEnemy(aR.MobName)
							if aV and BF.GetLevel() >= aR.MinLevel then
								RT.ActiveQuestEntry = aR
								return aR
							end
							if RT.DoubleQuestIndex == 2 and BF.GetLevel() >= aR.MinLevel then
								RT.DoubleQuestIndex = 2
								RT.ActiveQuestEntry = aR
								return aR
							end
							RT.ActiveQuestEntry = aQ
							return aQ
						end
						function aO.AdvanceDoubleQuestTurn()
							if RT.DoubleQuestIndex == 1 then
								RT.DoubleQuestIndex = 2
							else
								RT.DoubleQuestIndex = 1
							end
						end
						function aO.GetSpawnCFrameForEntry(aQ)
							local sp = BF.GetEnemySpawnPos(aQ.MobName)
							if sp then
								return sp
							end
							local aR = aQ.SpawnPoints
							if type(aR) == "table" and #aR > 0 then
								local aS = os.clock()
								if aS - RT.LastSpawnRotateAt >= (S.FarmSpawnRotateSec or 3.5) then
									RT.LastSpawnRotateAt = aS
									RT.CurrentSpawnCursor = (RT.CurrentSpawnCursor % #aR) + 1
								end
								return aR[RT.CurrentSpawnCursor] or aQ.MobCFrame
							end
							return aQ.MobCFrame
						end
					end
					aO.BossDatabase = {
						{
							Name = "The Gorilla King",
							Sea = 1,
							LevelReq = 20,
							QuestName = "JungleQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(-1598.08911, 35.5501175, 153.377838),
							SpawnCFrame = _cf(-1128.00, 40.46, -525.42),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Title" },
						},
						{
							Name = "Bobby",
							Sea = 1,
							LevelReq = 55,
							QuestName = "BuggyQuest1",
							QuestIdx = 3,
							QuestCFrame = _cf(-1141.07483, 4.10001802, 3831.5498),
							SpawnCFrame = _cf(-1147.65, 32.89, 4312.71),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = {},
						},
						{
							Name = "The Saw",
							Sea = 1,
							LevelReq = 100,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-784.89715576172, 72.427383422852, 1603.5822753906),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Shark Saw" },
						},
						{
							Name = "Yeti",
							Sea = 1,
							LevelReq = 105,
							QuestName = "SnowQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(1389.74451, 88.1519318, -1298.90796),
							SpawnCFrame = _cf(1218.79, 138.01, -1488.02),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Yeti Fur" },
						},
						{
							Name = "Mob Leader",
							Sea = 1,
							LevelReq = 120,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-2848.59, 7.42, 5342.44),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Relic" },
						},
						{
							Name = "Vice Admiral",
							Sea = 1,
							LevelReq = 130,
							QuestName = "MarineQuest2",
							QuestIdx = 2,
							QuestCFrame = _cf(-5039.58643, 27.3500385, 4324.68018),
							SpawnCFrame = _cf(-5006.5454101563, 88.032081604004, 4353.162109375),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Coat" },
						},
						{
							Name = "Saber Expert",
							Sea = 1,
							LevelReq = 200,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-1458.89, 29.88, -50.63),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Saber" },
						},
						{
							Name = "Warden",
							Sea = 1,
							LevelReq = 220,
							QuestName = "ImpelQuest",
							QuestIdx = 1,
							QuestCFrame = _cf(4854.16, 5.68, 740.19),
							SpawnCFrame = _cf(5278.04, 2.15, 944.10),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = {},
						},
						{
							Name = "Chief Warden",
							Sea = 1,
							LevelReq = 230,
							QuestName = "ImpelQuest",
							QuestIdx = 2,
							QuestCFrame = _cf(4854.16, 5.68, 740.19),
							SpawnCFrame = _cf(
								5206.92578,
								0.997753382,
								814.976746,
								0.342041343,
								-0.00062915677,
								0.939684749,
								0.00191645394,
								0.999998152,
								-2.80422337e-05,
								-0.939682961,
								0.00181045406,
								0.342041343
							),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Wardens Sword" },
						},
						{
							Name = "Swan",
							Sea = 1,
							LevelReq = 240,
							QuestName = "ImpelQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(4854.16, 5.68, 740.19),
							SpawnCFrame = _cf(
								5325.09619,
								7.03906584,
								719.57,
								-0.309060812,
								0,
								0.951042235,
								0,
								1,
								0,
								-0.951042235,
								0,
								-0.309060812
							),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Pink Coat" },
						},
						{
							Name = "Magma Admiral",
							Sea = 1,
							LevelReq = 350,
							QuestName = "MagmaQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(-5313.37012, 10.9500084, 8515.29395),
							SpawnCFrame = _cf(-5530.12, 22.87, 8859.91),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Refined Musket" },
						},
						{
							Name = "Fishman Lord",
							Sea = 1,
							LevelReq = 425,
							QuestName = "FishmanQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(61122.65234375, 18.497442245483, 1569.3997802734),
							SpawnCFrame = _cf(61351.77, 31.03, 1113.31),
							PortalEntrance = _vn(3864.6884765625, 5.373055458068848, -1926.214111328125),
							IsRaidBoss = _F,
							Drops = { "Trident" },
						},
						{
							Name = "Wysper",
							Sea = 1,
							LevelReq = 500,
							QuestName = "SkyExp1Quest",
							QuestIdx = 3,
							QuestCFrame = _cf(-7859.09814, 5544.19043, -381.476196),
							SpawnCFrame = _cf(-7925.48, 5550.76, -636.17),
							PortalEntrance = _vn(-7894.61767578125, 5547.1416015625, -380.29119873046875),
							IsRaidBoss = _F,
							Drops = { "Bazooka" },
						},
						{
							Name = "Thunder God",
							Sea = 1,
							LevelReq = 575,
							QuestName = "SkyExp2Quest",
							QuestIdx = 3,
							QuestCFrame = _cf(-7906.81592, 5634.6626, -1411.99194),
							SpawnCFrame = _cf(-7994.984375, 5761.025390625, -2088.6479492188),
							PortalEntrance = _vn(-7894.61767578125, 5547.1416015625, -380.29119873046875),
							IsRaidBoss = _F,
							Drops = { "Pole (1st Form)" },
						},
						{
							Name = "Cyborg",
							Sea = 1,
							LevelReq = 675,
							QuestName = "FountainQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(5259.81982, 37.3500175, 4050.0293),
							SpawnCFrame = _cf(6094.0249023438, 73.770050048828, 3825.73),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Cool Shades" },
						},
						{
							Name = "Greybeard",
							Sea = 1,
							LevelReq = 750,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-5023.38330078125, 28.652032852172852, 4332.3818359375),
							PortalEntrance = nil,
							IsRaidBoss = _T,
							Drops = { "Bisento V2" },
						},
						{
							Name = "Diamond",
							Sea = 2,
							LevelReq = 750,
							QuestName = "Area1Quest",
							QuestIdx = 3,
							QuestCFrame = _cf(-429.543518, 71.7699966, 1836.18188),
							SpawnCFrame = _cf(-1576.7166748047, 198.59265136719, 13.724286079407),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Longsword" },
						},
						{
							Name = "Jeremy",
							Sea = 2,
							LevelReq = 850,
							QuestName = "Area2Quest",
							QuestIdx = 3,
							QuestCFrame = _cf(638.43811, 71.769989, 918.282898),
							SpawnCFrame = _cf(2006.9261474609, 448.95666503906, 853.98284912109),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Black Spikey Coat" },
						},
						{
							Name = "Fajita",
							Sea = 2,
							LevelReq = 925,
							QuestName = "MarineQuest3",
							QuestIdx = 3,
							QuestCFrame = _cf(-2440.79639, 71.7140732, -3216.06812),
							SpawnCFrame = _cf(-2297.40, 115.44, -946.46),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Gravity Cane" },
						},
						{
							Name = "Don Swan",
							Sea = 2,
							LevelReq = 1000,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(2286.2004394531, 15.177839279175, 863.84),
							PortalEntrance = _vn(2284.912109375, 15.152034759521484, 905.48291015625),
							IsRaidBoss = _F,
							Drops = { "Swan Glasses" },
						},
						{
							Name = "Smoke Admiral",
							Sea = 2,
							LevelReq = 1150,
							QuestName = "IceSideQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(-6064.06885, 15.2422857, -4902.97852),
							SpawnCFrame = _cf(-5115.72, 315.05, -2964.55),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Jitte" },
						},
						{
							Name = "Awakened Ice Admiral",
							Sea = 2,
							LevelReq = 1400,
							QuestName = "FrostQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(5667.6582, 26.7997818, -6486.08984),
							SpawnCFrame = _cf(6406.99, 340.66, -6894.45),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Hidden Key", "Library Key" },
						},
						{
							Name = "Tide Keeper",
							Sea = 2,
							LevelReq = 1475,
							QuestName = "ForgottenQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(-3054.44458, 235.544281, -10142.8193),
							SpawnCFrame = _cf(-3795.6423339844, 105.88877105713, -11421.307617188),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Dragon Trident" },
						},
						{
							Name = "Order",
							Sea = 2,
							LevelReq = 1100,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-6217.2021484375, 28.047645568848, -5053.1357421875),
							PortalEntrance = nil,
							IsRaidBoss = _T,
							Drops = { "Koko", "Zebra Cap" },
						},
						{
							Name = "Darkbeard",
							Sea = 2,
							LevelReq = 1000,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(3798.4575195313, 13.826690673828, -3399.806640625),
							PortalEntrance = nil,
							IsRaidBoss = _T,
							Drops = { "Dark Coat", "Dark Fragment" },
						},
						{
							Name = "Cursed Captain",
							Sea = 2,
							LevelReq = 1325,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(916.92, 181.09, 33422.00),
							PortalEntrance = _vn(923.21252441406, 126.9760055542, 32852.83203125),
							IsRaidBoss = _T,
							Drops = { "Hellfire Torch" },
						},
						{
							Name = "Stone",
							Sea = 3,
							LevelReq = 1550,
							QuestName = "PiratePortQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(-290.074677, 42.9034653, 5581.58984),
							SpawnCFrame = _cf(-1086.11, 38.84, 6768.71),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Pilot Helmet" },
						},
						{
							Name = "Hydra Leader",
							Sea = 3,
							LevelReq = 1675,
							QuestName = "DragonCrewQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(6750.4951171875, 127.44916534423828, -711.0308837890625),
							SpawnCFrame = _cf(5821.89794921875, 1019.0950927734375, -73.719230651855469),
							PortalEntrance = _vn(5661.5322265625, 1013.0907592773438, -334.96499633789062),
							IsRaidBoss = _F,
							Drops = { "Serpent Bow" },
						},
						{
							Name = "Kilo Admiral",
							Sea = 3,
							LevelReq = 1750,
							QuestName = "MarineTreeIsland",
							QuestIdx = 3,
							QuestCFrame = _cf(2481.0922851562, 74.270492553711, -6779.640625),
							SpawnCFrame = _cf(2764.2233886719, 432.46154785156, -7144.4580078125),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Lei" },
						},
						{
							Name = "Captain Elephant",
							Sea = 3,
							LevelReq = 1875,
							QuestName = "DeepForestIsland",
							QuestIdx = 3,
							QuestCFrame = _cf(-13234.04, 331.488495, -7625.40137),
							SpawnCFrame = _cf(-13376.7578125, 433.28689575195, -8071.392578125),
							PortalEntrance = _vn(-12471.169921875, 374.94024658203, -7551.677734375),
							IsRaidBoss = _F,
							Drops = { "Twin Hooks" },
						},
						{
							Name = "Beautiful Pirate",
							Sea = 3,
							LevelReq = 1950,
							QuestName = "DeepForestIsland2",
							QuestIdx = 3,
							QuestCFrame = _cf(-12680.3828, 388.859985, -9902.01953),
							SpawnCFrame = _cf(5283.609375, 22.41, -110.78285217285),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Canvander" },
						},
						{
							Name = "Cake Queen",
							Sea = 3,
							LevelReq = 2175,
							QuestName = "IceCreamIslandQuest",
							QuestIdx = 3,
							QuestCFrame = _cf(-820.64825439453, 65.819526672363, -10965.795898438),
							SpawnCFrame = _cf(-709.31329345703125, 381.6005859375, -11011.396484375),
							PortalEntrance = nil,
							IsRaidBoss = _F,
							Drops = { "Buddy Sword" },
						},
						{
							Name = "Cake Prince",
							Sea = 3,
							LevelReq = 2300,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-1943.6765, 251.5095, -12337.8809),
							PortalEntrance = nil,
							IsRaidBoss = _T,
							Drops = { "Pale Scarf", "Spikey Trident" },
						},
						{
							Name = "Dough King",
							Sea = 3,
							LevelReq = 2300,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-1943.6765, 251.5095, -12337.8809),
							PortalEntrance = nil,
							IsRaidBoss = _T,
							Drops = { "Mirror Fractal", "Red Key", "Spikey Trident" },
						},
						{
							Name = "rip_indra",
							Sea = 3,
							LevelReq = 2000,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-5359.35, 423.95, -2735.14),
							PortalEntrance = nil,
							IsRaidBoss = _T,
							Drops = { "Valkyrie Helm", "Dark Dagger" },
						},
						{
							Name = "rip_indra True Form",
							Sea = 3,
							LevelReq = 2000,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-5359.35, 423.95, -2735.14),
							PortalEntrance = nil,
							IsRaidBoss = _T,
							Drops = { "Valkyrie Helm", "Dark Dagger" },
						},
						{
							Name = "Soul Reaper",
							Sea = 3,
							LevelReq = 2000,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-9524.78, 315.80, 6655.71),
							PortalEntrance = nil,
							IsRaidBoss = _T,
							Drops = { "Hallow Scythe", "Holy Crown" },
						},
						{
							Name = "Longma",
							Sea = 3,
							LevelReq = 2000,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-10238.87, 389.79, -9549.79),
							PortalEntrance = _vn(-12471.169921875, 374.94024658203, -7551.677734375),
							IsRaidBoss = _F,
							Drops = { "Tushita" },
						},
						{
							Name = "Tyrant of the Skies",
							Sea = 3,
							LevelReq = 2550,
							QuestName = nil,
							QuestIdx = nil,
							QuestCFrame = nil,
							SpawnCFrame = _cf(-16700.00, 120.00, 1480.00),
							PortalEntrance = nil,
							IsRaidBoss = _T,
							Drops = {},
						},
					}
					function aO.FindBossEntry(aQ)
						for _, b in _ip(aO.BossDatabase) do
							if b.Name == aQ then
								return b
							end
						end
						return nil
					end
					aO.MaterialDatabase = {
						["Angel Wings"] = {
							Sea = 1,
							Mobs = { "God's Guard", "Shanda", "Royal Squad", "Royal Soldier" },
							Pos = _cf(-7836.75341796875, 5645.6640625, -1790.6236572265625),
							PortalEntrance = _vn(-7894.61767578125, 5547.1416015625, -380.29119873046875),
						},
						["Leather"] = {
							Sea = 1,
							Mobs = { "Pirate", "Brute", "Marine Lieutenant" },
							Pos = _cf(-1140.083740234375, 14.809885025024414, 4322.92138671875),
							PortalEntrance = nil,
						},
						["Scrap Metal"] = {
							Sea = 1,
							Mobs = { "Pirate", "Brute", "Mercenary", "Jungle Pirate" },
							Pos = _cf(-1140.083740234375, 14.809885025024414, 4322.92138671875),
							PortalEntrance = nil,
						},
						["Magma Ore"] = {
							Sea = 1,
							Mobs = { "Military Soldier", "Military Spy", "Magma Ninja", "Lava Pirate" },
							Pos = _cf(-5411.16455078125, 11.081554412841797, 8454.29296875),
							PortalEntrance = nil,
						},
						["Fish Tail"] = {
							Sea = 1,
							Mobs = { "Fishman Warrior", "Fishman Commando", "Fishman Raider", "Fishman Captain" },
							Pos = _cf(61922.6328125, 18.482830047607422, 1493.934326171875),
							PortalEntrance = _vn(3864.6884765625, 5.373055458068848, -1926.214111328125),
						},
						["Radioactive Material"] = {
							Sea = 2,
							Mobs = { "Factory Staff" },
							Pos = _cf(73.07867431640625, 81.86344146728516, -27.470672607421875),
							PortalEntrance = nil,
						},
						["Mystic Droplet"] = {
							Sea = 2,
							Mobs = { "Sea Soldier", "Water Fighter" },
							Pos = _cf(-3352.9013671875, 285.01556396484375, -10534.841796875),
							PortalEntrance = nil,
						},
						["Vampire Fang"] = {
							Sea = 2,
							Mobs = { "Vampire" },
							Pos = _cf(-6041.29248046875, 6.4027109146118164, -1304.63330078125),
							PortalEntrance = nil,
						},
						["Ectoplasm"] = {
							Sea = 2,
							Mobs = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" },
							Pos = _cf(919.4385375976562, 129.55599975585938, 33436.03515625),
							PortalEntrance = _vn(923.21252441406, 126.9760055542, 32852.83203125),
						},
						["Demonic Wisp"] = {
							Sea = 3,
							Mobs = { "Demonic Soul" },
							Pos = _cf(-9495.6806640625, 453.58624267578125, 5977.3486328125),
							PortalEntrance = nil,
						},
						["Bones"] = {
							Sea = 3,
							Mobs = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" },
							Pos = _cf(-9495.6806640625, 453.58624267578125, 5977.3486328125),
							PortalEntrance = nil,
						},
						["Dragon Scale"] = {
							Sea = 3,
							Mobs = { "Dragon Crew Warrior", "Dragon Crew Archer" },
							Pos = _cf(6668.76171875, 481.3769226074219, 329.1220703125),
							PortalEntrance = _vn(5661.5322265625, 1013.0907592773438, -334.96499633789062),
						},
						["Gunpowder"] = {
							Sea = 3,
							Mobs = { "Pistol Billionaire" },
							Pos = _cf(-187.3301544189453, 86.23987579345703, 6013.513671875),
							PortalEntrance = nil,
						},
						["Mini Tusk"] = {
							Sea = 3,
							Mobs = { "Mythological Pirate" },
							Pos = _cf(-13680.607421875, 501.08154296875, -6991.189453125),
							PortalEntrance = _vn(-12471.169921875, 374.94024658203, -7551.677734375),
						},
						["Conjured Cocoa"] = {
							Sea = 3,
							Mobs = { "Cocoa Warrior", "Chocolate Bar Battler" },
							Pos = _cf(582.590576171875, 77.18809509277344, -12463.162109375),
							PortalEntrance = nil,
						},
						["Blaze Ember"] = {
							Sea = 3,
							Mobs = { "Hydra Enforcer", "Venomous Assailant" },
							Pos = _cf(4620.61572265625, 1002.2954711914062, 399.08688354492188),
							PortalEntrance = _vn(5661.5322265625, 1013.0907592773438, -334.96499633789062),
						},
					}
					function aO.GetIslandMobList(aQ)
						local aR = {}
						local aS = {}
						for _, aT in _ip(aO.LevelQuest) do
							if aT.Sea == aQ then
								if not aR[aT.Island] then
									aR[aT.Island] = {}
									_tin(aS, aT.Island)
								end
								_tin(aR[aT.Island], aT)
							end
						end
						return aS, aR
					end
					do
						function aO.StepLevelFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							local aQ = aO.GetPrimaryLevelQuest()
							if not aQ then
								return
							end
							local q = aO.ResolveDoubleQuest(aQ) or aQ
							local aR = S.AcceptQuests ~= _F
							if aR then
								local aS, aT = aP.GetQuestBanner()
								if aS and aT ~= "" and not aT:find(q.MobName, 1, _T) then
									local aU = q.DoubleQuestPartner and aO.FindLevelEntryById(q.DoubleQuestPartner)
										or nil
									if aU and aT:find(aU.MobName, 1, _T) then
										q = aU
									else
										aA("AbandonQuest")
										aS = _F
									end
								end
								if not aS then
									if BF.GetDistance(q.QuestCFrame) > 12 then
										aP.EnsurePortalAndTween(q.QuestCFrame, q.PortalEntrance, q.IsSubmerged)
									else
										aA("StartQuest", q.QuestName, q.QuestIndex)
										aO.AdvanceDoubleQuestTurn()
									end
									return
								end
							end
							local aS = aP.FindEnemy(q.MobName)
							if aS then
								local mr = aS:FindFirstChild("HumanoidRootPart")
								if mr then
									aP.ClusterMobs(q.MobName, mr.CFrame, _F)
								end
								aP.EngageMob(aS, S.DistanceToMob, _F)
							else
								local sp = aO.GetSpawnCFrameForEntry(q)
								aP.EnsurePortalAndTween(sp * _cf(0, 25, 0), q.PortalEntrance, q.IsSubmerged)
							end
						end
						function aO.StepNearFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							local aQ = aP.FindNearestAnyEnemy(1800)
							if aQ then
								local mr = aQ:FindFirstChild("HumanoidRootPart")
								if mr then
									aP.ClusterMobs(aQ.Name, mr.CFrame, _F)
								end
								aP.EngageMob(aQ, S.DistanceToMob, _F)
							end
						end
						function aO.StepMobFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							local aQ = S.SelectMob
							if not aQ or aQ == "" then
								return
							end
							local aR = aO.FindLevelEntryByMob(aQ)
							if S.AcceptQuests and aR and BF.GetLevel() >= aR.MinLevel then
								local aS, aT = aP.GetQuestBanner()
								if aS and aT ~= "" and not aT:find(aR.MobName, 1, _T) then
									aA("AbandonQuest")
									aS = _F
								end
								if not aS then
									if BF.GetDistance(aR.QuestCFrame) > 12 then
										aP.EnsurePortalAndTween(aR.QuestCFrame, aR.PortalEntrance, aR.IsSubmerged)
									else
										aA("StartQuest", aR.QuestName, aR.QuestIndex)
									end
									return
								end
							end
							local aS = aP.FindEnemy(aQ)
							if aS then
								local mr = aS:FindFirstChild("HumanoidRootPart")
								if mr then
									aP.ClusterMobs(aQ, mr.CFrame, _F)
								end
								aP.EngageMob(aS, S.DistanceToMob, _F)
							elseif aR then
								local sp = aO.GetSpawnCFrameForEntry(aR)
								aP.EnsurePortalAndTween(sp * _cf(0, 25, 0), aR.PortalEntrance, aR.IsSubmerged)
							end
						end
						function aO.StepIslandFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							local aQ = S.FarmIslandName
							local _, aR = aO.GetIslandMobList(S.Sea)
							local aS = aQ and aR[aQ] or nil
							if not aS or #aS == 0 then
								aO.StepNearFarm()
								return
							end
							local aT = {}
							for _, e in _ip(aS) do
								_tin(aT, e.MobName)
							end
							local aU = aP.FindEnemy(aT)
							if aU then
								local mr = aU:FindFirstChild("HumanoidRootPart")
								if mr then
									aP.ClusterMobs(aT, mr.CFrame, _F)
								end
								aP.EngageMob(aU, S.DistanceToMob, _F)
							else
								local aV = ((RT.CurrentSpawnCursor - 1) % #aS) + 1
								local e = aS[aV]
								local sp = aO.GetSpawnCFrameForEntry(e)
								aP.EnsurePortalAndTween(sp * _cf(0, 25, 0), e.PortalEntrance, e.IsSubmerged)
							end
						end
						function aO.StepBossFarm(aQ)
							if not aP.IsPlayerAlive() then
								return
							end
							local aR = nil
							local aS = nil
							if aQ and aQ ~= "" and not S.AutoFarmAllBoss then
								aR = aO.FindBossEntry(aQ)
								aS = aP.FindEnemy(aQ) or aP.FindEnemyInReplicated(aQ)
							end
							if not aS and S.AutoFarmAllBoss then
								for _, b in _ip(aO.BossDatabase) do
									if b.Sea == S.Sea then
										local aT = aP.FindEnemy(b.Name) or aP.FindEnemyInReplicated(b.Name)
										if aT then
											aS = aT
											aR = b
											break
										end
									end
								end
							end
							if aR and S.AcceptQuestBoss and aR.QuestName and aR.QuestCFrame then
								if BF.GetLevel() >= (aR.LevelReq or 1) then
									local aT, aU = aP.GetQuestBanner()
									if not aT or not aU:find(aR.Name, 1, _T) then
										if aT and aU ~= "" then
											aA("AbandonQuest")
										end
										if BF.GetDistance(aR.QuestCFrame) > 12 then
											aP.EnsurePortalAndTween(aR.QuestCFrame, aR.PortalEntrance, _F)
											return
										else
											aA("StartQuest", aR.QuestName, aR.QuestIdx or 3)
										end
									end
								end
							end
							if aS and aS.Parent == aP.GetEnemiesFolder() then
								aP.EngageMob(aS, S.DistanceToMob, _F)
							elseif aS and aS.Parent == aJ then
								local aT = aS:FindFirstChild("HumanoidRootPart")
								if aT then
									aP.EnsurePortalAndTween(
										aT.CFrame * _cf(0, 25, 0),
										aR and aR.PortalEntrance or nil,
										_F
									)
								end
							elseif aR then
								aP.EnsurePortalAndTween(aR.SpawnCFrame * _cf(0, 25, 0), aR.PortalEntrance, _F)
							end
						end
						function aO.StepMaterialFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							local aQ = aO.MaterialDatabase[S.SelectMaterial]
							if not aQ then
								local aR = av and av.Materials and av.Materials[S.SelectMaterial]
								if aR then
									aQ = { Mobs = aR.Mobs, Pos = BF.ConvertCFrame(aR.Pos), PortalEntrance = nil }
								end
							end
							if not aQ then
								return
							end
							local aR = aP.FindEnemy(aQ.Mobs)
							if aR then
								local mr = aR:FindFirstChild("HumanoidRootPart")
								if mr then
									aP.ClusterMobs(aQ.Mobs, mr.CFrame, _F)
								end
								aP.EngageMob(aR, S.DistanceToMob, _F)
							else
								aP.EnsurePortalAndTween(aQ.Pos * _cf(0, 25, 0), aQ.PortalEntrance, _F)
							end
						end
						function aO.PickMasteryTarget()
							local aQ = S.MasteryIsland or "Current Level"
							if aQ == "Cake Island" then
								local aR = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }
								local aS = aP.FindEnemy(aR)
								return aS, aR, _cf(-1943.676513671875, 251.50956726074219, -12337.880859375), nil, _F
							elseif aQ == "Haunted Castle" then
								local aR = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
								local aS = aP.FindEnemy(aR)
								return aS, aR, _cf(-9495.6806640625, 453.58624267578125, 5977.3486328125), nil, _F
							end
							local q = aO.GetPrimaryLevelQuest()
							if not q then
								return nil, nil, nil, nil, _F
							end
							local aR = aP.FindEnemy(q.MobName)
							return aR, q.MobName, aO.GetSpawnCFrameForEntry(q), q.PortalEntrance, q.IsSubmerged
						end
						function aO.PickUnmaxedSwordName()
							local ch = aP.GetCharacter()
							local bp = aP.GetBackpack()
							local aQ = nil
							local aR = math.huge
							for _, aS in _ip({ ch, bp }) do
								if aS then
									for _, aT in _ip(aS:GetChildren()) do
										if aT:IsA("Tool") and aT.ToolTip == "Sword" then
											local m = aP.GetToolMastery(aT.Name)
											if m < 600 and m < aR then
												aR = m
												aQ = aT.Name
											end
										end
									end
								end
							end
							return aQ
						end
						function aO.StepMasteryFarm(aQ)
							if not aP.IsPlayerAlive() then
								return
							end
							aP.ClearSkillLockedNotifications()
							local aR = aQ or S.MasteryMethod or "Blox Fruit"
							if S.AutoMasteryGun then
								aR = "Gun"
							elseif S.AutoMasteryFruit then
								aR = "Blox Fruit"
							elseif S.AutoMasteryAllSword then
								aR = "Sword"
							end
							local aS, aT, aU, aV, aW = aO.PickMasteryTarget()
							if not aS then
								if aU then
									aP.EnsurePortalAndTween(aU * _cf(0, 25, 0), aV, aW)
								end
								return
							end
							local mr = aS:FindFirstChild("HumanoidRootPart")
							local mh = aS:FindFirstChildOfClass("Humanoid")
							if not mr or not mh or mh.MaxHealth <= 0 then
								return
							end
							aP.ClusterMobs(aT or aS.Name, mr.CFrame, _F)
							local aX = (mh.Health / mh.MaxHealth) * 100
							local aY = S.MasteryHealthPct or 25
							if aX <= aY then
								local aZ = aR
								if aR == "Sword" and S.AutoMasteryAllSword then
									aZ = aO.PickUnmaxedSwordName() or "Sword"
								end
								aP.EngageMob(aS, 20, _T, aZ)
							else
								aP.EngageMob(aS, S.DistanceToMob, _F, S.SelectWeapon)
							end
						end
						function aO.StepChestFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							if S.StopWhenChalice and BF.CheckLegendaryItems() then
								aP.NotifyOnce(
									"StopChalice",
									"Chest Farm Paused",
									"Found a Chalice / Fist of Darkness in your inventory.",
									"Success",
									12
								)
								return
							end
							local aQ = aP.GetRoot()
							if not aQ then
								return
							end
							local aR, aS = nil, math.huge
							local aT, aU = _pc(function()
								return aM:GetTagged("_ChestTagged")
							end)
							if aT and type(aU) == "table" and #aU > 0 then
								for _, aV in _ip(aU) do
									if
										aV
										and aV.Parent
										and not aV:GetAttribute("IsDisabled")
										and not aV:GetAttribute("_ChestTagged")
									then
										local aW, aX = _pc(function()
											return aV:GetPivot()
										end)
										if aW and _tf(aX) == "CFrame" then
											local d = (aQ.Position - aX.Position).Magnitude
											if d < aS then
												aS = d
												aR = aV
											end
										end
									end
								end
							end
							if not aR then
								local aV = aI:FindFirstChild("ChestModels") or aI
								for _, aW in _ip(aV:GetDescendants()) do
									if
										aW:IsA("BasePart")
										and aW.Name:find("Chest")
										and not aW:GetAttribute("_ChestTagged")
										and not aW:GetAttribute("IsDisabled")
									then
										local d = (aQ.Position - aW.Position).Magnitude
										if d < aS then
											aS = d
											aR = aW
										end
									end
								end
							end
							if aR then
								local aV = aR:IsA("BasePart") and aR.CFrame or aR:GetPivot()
								BF.TweenTo(aV)
								local aW = aR:IsA("BasePart") and aR or aR:FindFirstChildWhichIsA("BasePart")
								if aW then
									aG(aQ, aW, 0)
									aG(aQ, aW, 1)
								end
								_pc(function()
									aR:SetAttribute("_ChestTagged", _T)
								end)
							elseif S.AutoChestHop then
								local aV = os.clock()
								if aV - RT.LastHopAt >= 3.0 then
									RT.LastHopAt = aV
									aw.ServerHop(S.HopToMode or "Random")
								end
							end
						end
						function aO.StepBerryFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							local aQ = aP.GetRoot()
							if not aQ then
								return
							end
							local aR, aS = nil, math.huge
							for _, aT in _ip(aI:GetDescendants()) do
								if aT:IsA("Model") and (aT.Name == "BerryBush" or aT.Name:find("Berry")) then
									local aU = aT:FindFirstChildWhichIsA("ProximityPrompt", _T)
										or aT:FindFirstChildWhichIsA("ClickDetector", _T)
										or aT:FindFirstChildWhichIsA("TouchTransmitter", _T)
									if aU then
										local bp = aT:FindFirstChildWhichIsA("BasePart")
										if bp then
											local d = (aQ.Position - bp.Position).Magnitude
											if d < aS then
												aS = d
												aR = aT
											end
										end
									end
								end
							end
							if aR then
								local bp = aR:FindFirstChildWhichIsA("BasePart")
								if bp then
									BF.TweenTo(bp.CFrame * _cf(0, 3, 0))
									local pp = aR:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pp then
										aF(pp, 0)
									end
									local cd = aR:FindFirstChildWhichIsA("ClickDetector", _T)
									if cd then
										aE(cd)
									end
								end
							elseif S.AutoBerryHop then
								local aT = os.clock()
								if aT - RT.LastHopAt >= 3.0 then
									RT.LastHopAt = aT
									aw.ServerHop(S.HopToMode or "Random")
								end
							end
						end
						function aO.StepMagnetTokens()
							if not aP.IsPlayerAlive() then
								return
							end
							local aQ = aP.GetRoot()
							if not aQ then
								return
							end
							for _, v in _ip(aI:GetDescendants()) do
								if v:IsA("BasePart") and (v.Name:find("MagnetToken") or v.Name:find("MagnetEvent")) then
									BF.TweenTo(v.CFrame)
									aG(aQ, v, 0)
									aG(aQ, v, 1)
									break
								end
							end
						end
					end
					do
						local aQ = _cf(-9495.6806640625, 453.58624267578125, 5977.3486328125)
						local aR = _cf(-10138.3974609375, 138.6524658203125, 5902.89208984375)
						local aS = _cf(-8932.322265625, 146.83154296875, 6062.55078125)
						local aT = _cf(-1943.676513671875, 251.50956726074219, -12337.880859375)
						local aU = _cf(-5560.41, 314.12, -2663.65)
						local aV = _cf(-5071.541015625, 314.5412902832, -3151.1098632812)
						local aW = _cf(448.46756, 199.356781, -441.389252)
						local aX = _cf(-16700, 120, 1480)
						local aY = _cf(-1150.0400390625, 20.378934860229492, -14446.3349609375)
						local aZ = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
						local a0 = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }
						local a1 = { "Diablo", "Deandre", "Urban" }
						local a2 = { "Serpent Hunter", "Skull Slayer", "Isle Champion", "Sun-kissed Warrior" }
						local a3 =
							{ ["Really red"] = "Pure Red", ["Oyster"] = "Snow White", ["Hot pink"] = "Winter Sky" }
						function aO.GetBoneCount()
							local a4 = aA("Bones", "Check")
							return _tn(a4) or 0
						end
						function aO.StepRandomBone()
							local a4 = aO.GetBoneCount()
							if a4 >= 50 then
								aA("Bones", "Buy", 1, 1)
								return _T
							end
							return _F
						end
						function aO.StepBoneFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							if S.AutoRandomBone then
								aO.StepRandomBone()
							end
							local a4 = aP.FindEnemy(aZ)
							if a4 then
								local mr = a4:FindFirstChild("HumanoidRootPart")
								if mr then
									aP.ClusterMobs(aZ, mr.CFrame, _F)
								end
								aP.EngageMob(a4, S.DistanceToMob, _F)
							else
								BF.TweenTo(aQ)
							end
						end
						function aO.SummonSoulReaperAtPedestal()
							if not aP.IsPlayerAlive() then
								return _F
							end
							local a4 = aP.HasTool("Hallow Essence")
							if not a4 then
								return _F
							end
							if BF.GetDistance(aS) > 6 then
								BF.TweenTo(aS)
								return _T
							end
							aP.EquipExactTool("Hallow Essence")
							local a5 = aP.GetRoot()
							local a6 = aP.GetMapFolder()
							local hc = a6 and a6:FindFirstChild("Haunted Castle")
							local a7 = hc and hc:FindFirstChild("Summoner")
							if a5 and a7 then
								local a8 = a7:IsA("BasePart") and a7 or a7:FindFirstChildWhichIsA("BasePart", _T)
								if a8 then
									aG(a5, a8, 0)
									aG(a5, a8, 1)
								end
							end
							return _T
						end
						function aO.StepSoulReaper()
							if not aP.IsPlayerAlive() then
								return
							end
							local a4 = aP.FindEnemy("Soul Reaper") or aP.FindEnemyInReplicated("Soul Reaper")
							if a4 then
								if a4.Parent == aJ then
									local a5 = a4:FindFirstChild("HumanoidRootPart")
									if a5 then
										BF.TweenTo(a5.CFrame * _cf(0, 25, 0))
									end
									return
								end
								aP.EngageMob(a4, S.DistanceToMob, _F)
								return
							end
							if aP.HasTool("Hallow Essence") then
								aO.SummonSoulReaperAtPedestal()
								return
							end
							local a5 = aO.GetBoneCount()
							if a5 >= 50 then
								aA("Bones", "Buy", 1, 1)
								return
							end
							aO.StepBoneFarm()
						end
						function aO.StepHollowScythe()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasItemAnywhere("Hallow Scythe") or aP.HasItemAnywhere("Hollow Scythe") then
								aP.NotifyOnce(
									"HollowScytheDone",
									"Hollow Scythe",
									"Hallow Scythe is already in your inventory!",
									"Success",
									15
								)
								return
							end
							aO.StepSoulReaper()
						end
						function aO.GetCakeStatusText()
							local a4 = aA("CakePrinceSpawner")
							local s = type(a4) == "string" and a4 or ""
							local a5 = _tn(s:match("%d+"))
							if a5 then
								return _sf("Cake Prince: %d left", _mx(0, 500 - a5))
							end
							if aP.FindEnemy("Dough King") or aP.FindEnemyInReplicated("Dough King") then
								return "Dough King: Spawned"
							end
							if aP.FindEnemy("Cake Prince") or aP.FindEnemyInReplicated("Cake Prince") then
								return "Cake Prince: Spawned"
							end
							return "Cake Prince: Ready"
						end
						function aO.TryEnterCakeMirror()
							local a4 = aP.GetMapFolder()
							local cl = a4 and a4:FindFirstChild("CakeLoaf")
							local a5 = cl and cl:FindFirstChild("BigMirror")
							local a6 = a5 and a5:FindFirstChild("Other")
							if a6 and a6:IsA("BasePart") and a6.Transparency == 0 then
								BF.TweenTo(a6.CFrame)
								return _T
							end
							return _F
						end
						function aO.StepCakeFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							local a4 = aP.FindEnemy("Dough King") or aP.FindEnemyInReplicated("Dough King")
							if (S.AutoDoughKing or S.AutoDoughKingHop) and a4 then
								if a4.Parent == aJ then
									if not aO.TryEnterCakeMirror() then
										local a5 = a4:FindFirstChild("HumanoidRootPart")
										if a5 then
											BF.TweenTo(a5.CFrame * _cf(0, 25, 0))
										end
									end
									return
								end
								aP.EngageMob(a4, S.DistanceToMob, _F)
								return
							end
							local a5 = aP.FindEnemy("Cake Prince") or aP.FindEnemyInReplicated("Cake Prince")
							if (S.AutoCakePrince or S.AutoDoughKing) and a5 then
								if a5.Parent == aJ then
									if not aO.TryEnterCakeMirror() then
										local a6 = a5:FindFirstChild("HumanoidRootPart")
										if a6 then
											BF.TweenTo(a6.CFrame * _cf(0, 25, 0))
										end
									end
									return
								end
								aP.EngageMob(a5, S.DistanceToMob, _F)
								return
							end
							if S.AutoDoughKingHop and not a4 then
								BF.TweenTo(aT)
								local a6 = os.clock()
								if a6 - RT.LastHopAt >= 4.0 then
									RT.LastHopAt = a6
									aw.ServerHop(S.HopToMode or "Low Players")
								end
								return
							end
							if aO.TryEnterCakeMirror() then
								return
							end
							if S.AutoDoughKing then
								if not aP.HasTool("Sweet Chalice") then
									if aP.HasTool("God's Chalice") then
										local a6 = BF.GetMaterialCount("Conjured Cocoa")
										if a6 < 10 then
											local a7 = { "Cocoa Warrior", "Chocolate Bar Battler" }
											local a8 = aP.FindEnemy(a7)
											if a8 then
												local cr = a8:FindFirstChild("HumanoidRootPart")
												if cr then
													aP.ClusterMobs(a7, cr.CFrame, _F)
												end
												aP.EngageMob(a8, S.DistanceToMob, _F)
											else
												BF.TweenTo(_cf(582.590576171875, 77.18809509277344, -12463.162109375))
											end
											return
										else
											aA("SweetChaliceNpc")
										end
									end
								else
									local a6 = aA("CakePrinceSpawner")
									local a7 = type(a6) == "string" and _tn(a6:match("%d+")) or nil
									if a7 and (500 - a7) <= 0 then
										aP.EquipExactTool("Sweet Chalice")
										aA("CakePrinceSpawner", _T)
										return
									end
								end
							end
							if S.AutoSummonCakePrince then
								local a6 = aP.GetMapFolder()
								local cl = a6 and a6:FindFirstChild("CakeLoaf")
								local a7 = cl and cl:FindFirstChild("BigMirror")
								local a8 = a7 and a7:FindFirstChild("Other")
								if a7 and a8 and a8.Transparency ~= 0 then
									aA("CakePrinceSpawner", _T)
								elseif not a7 then
									aA("CakePrinceSpawner", _T)
								end
							end
							local a6 = aP.FindEnemy(a0)
							if a6 then
								local mr = a6:FindFirstChild("HumanoidRootPart")
								if mr then
									aP.ClusterMobs(a0, mr.CFrame, _F)
								end
								aP.EngageMob(a6, S.DistanceToMob, _F)
							else
								BF.TweenTo(aT)
							end
						end
						function aO.StepRipIndra()
							if not aP.IsPlayerAlive() then
								return
							end
							local a4 = aP.FindEnemy({ "rip_indra True Form", "rip_indra" })
								or aP.FindEnemyInReplicated({ "rip_indra True Form", "rip_indra" })
							if a4 then
								if a4.Parent == aJ then
									local a5 = a4:FindFirstChild("HumanoidRootPart")
									if a5 then
										BF.TweenTo(a5.CFrame * _cf(0, 25, 0))
									end
									return
								end
								aP.EngageMob(a4, S.DistanceToMob, _F)
								return
							end
							if S.AutoLightHakiButtons then
								local a5 = aP.GetMapFolder()
								local a6 = a5 and a5:FindFirstChild("Boat Castle")
								local a7 = a6 and a6:FindFirstChild("Summoner")
								local a8 = a7 and a7:FindFirstChild("CircleButtons")
								local a9 = aP.GetRoot()
								if a8 and a9 then
									local a_ = au.RFFruitCustomizerRF
									if not a_ then
										local ba = aJ:FindFirstChild("Modules")
										local bd = ba and ba:FindFirstChild("Net")
										a_ = bd and bd:FindFirstChild("RF/FruitCustomizerRF")
										if a_ then
											au.RFFruitCustomizerRF = a_
										end
									end
									for _, ba in _ip(a8:GetChildren()) do
										local bd = ba:FindFirstChild("Part")
										if
											bd
											and bd:IsA("BasePart")
											and bd.BrickColor ~= BrickColor.new("Lime green")
										then
											local be = a3[_ts(bd.BrickColor)]
											if be and a_ and (os.clock() - RT.LastHakiCheckAt) >= 1.0 then
												RT.LastHakiCheckAt = os.clock()
												aC(a_, { StorageName = be, Type = "AuraSkin", Context = "Equip" })
											end
											BF.TweenTo(bd.CFrame)
											if (a9.Position - bd.Position).Magnitude <= 20 then
												aG(a9, bd, 0)
												aG(a9, bd, 1)
											end
											break
										end
									end
								end
							end
							if aP.HasTool("God's Chalice") then
								aP.EquipExactTool("God's Chalice")
								BF.TweenTo(aU)
							end
						end
						function aO.GetEliteProgress()
							local a4 = aA("EliteHunter", "Progress")
							local s = _ts(a4 or "")
							if s == "" then
								return "0"
							end
							return s
						end
						function aO.StepEliteHunter()
							if not aP.IsPlayerAlive() then
								return
							end
							if S.StopWhenChalice and aP.HasTool("God's Chalice") then
								aP.NotifyOnce("EliteChalice", "Elite Hunter", "God's Chalice obtained!", "Success", 12)
								return
							end
							local a4 = aP.FindEnemy(a1) or aP.FindEnemyInReplicated(a1)
							local a5, a6 = aP.GetQuestBanner()
							local a7 = a5 and (a6:find("Diablo") or a6:find("Deandre") or a6:find("Urban"))
							if not a7 then
								local a8 = _ts(aA("EliteHunter") or "")
								if a8:find("Diablo") or a8:find("Deandre") or a8:find("Urban") then
									a7 = _T
								elseif S.AutoEliteHop and not a4 then
									local a9 = os.clock()
									if a9 - RT.LastHopAt >= (S.EliteHopCooldownSec or 4.0) then
										RT.LastHopAt = a9
										aw.ServerHop(S.HopToMode or "Low Players")
									end
									return
								end
							end
							if a4 then
								if a4.Parent == aJ then
									local a8 = a4:FindFirstChild("HumanoidRootPart")
									if a8 then
										BF.TweenTo(a8.CFrame * _cf(0, 25, 0))
									end
									return
								end
								aP.EngageMob(a4, S.DistanceToMob, _F)
							elseif a7 then
								BF.TweenTo(aV)
							elseif S.AutoEliteHop then
								local a8 = os.clock()
								if a8 - RT.LastHopAt >= (S.EliteHopCooldownSec or 4.0) then
									RT.LastHopAt = a8
									aw.ServerHop(S.HopToMode or "Low Players")
								end
							end
						end
						function aO.StepFactory()
							if not aP.IsPlayerAlive() then
								return
							end
							local a4 = aP.FindEnemy("Core")
							if a4 then
								BF.EquipWeapon()
								BF.EnableHaki()
								BF.TweenTo(aW)
								if S.FastAttack then
									BF.DoFastAttack(_F)
								end
							else
								BF.TweenTo(aW)
							end
						end
						function aO.StepPirateRaid()
							if not aP.IsPlayerAlive() then
								return
							end
							local a4 = {
								"Galley Pirate",
								"Galley Captain",
								"Pirate Millionaire",
								"Pistol Billionaire",
								"Dragon Crew Warrior",
								"Dragon Crew Archer",
								"Mythological Pirate",
								"Jungle Pirate",
							}
							local a5 = aP.FindEnemy(a4)
							if a5 then
								local mr = a5:FindFirstChild("HumanoidRootPart")
								if mr then
									aP.ClusterMobs(a4, mr.CFrame, _F)
								end
								aP.EngageMob(a5, S.DistanceToMob, _F)
							else
								BF.TweenTo(aV)
							end
						end
						function aO.GetTyrantStatusText()
							if
								aP.FindEnemy("Tyrant of the Skies") or aP.FindEnemyInReplicated("Tyrant of the Skies")
							then
								return "Tyrant of the Skies: Spawned"
							end
							return "Tyrant of the Skies: Not Spawned"
						end
						function aO.StepTyrant()
							if not aP.IsPlayerAlive() then
								return
							end
							local a4 = aP.FindEnemy("Tyrant of the Skies")
								or aP.FindEnemyInReplicated("Tyrant of the Skies")
							if a4 then
								if a4.Parent == aJ then
									local a5 = a4:FindFirstChild("HumanoidRootPart")
									if a5 then
										BF.TweenTo(a5.CFrame * _cf(0, 25, 0))
									end
									return
								end
								aP.EngageMob(a4, S.DistanceToMob, _F)
								return
							end
							if S.AutoSummonTyrant then
								local a5 = aP.FindEnemy(a2)
								if a5 then
									local mr = a5:FindFirstChild("HumanoidRootPart")
									if mr then
										aP.ClusterMobs(a2, mr.CFrame, _F)
									end
									aP.EngageMob(a5, S.DistanceToMob, _F)
									return
								end
							end
							BF.TweenTo(aX)
						end
						function aO.StepCandyFarm()
							if not aP.IsPlayerAlive() then
								return
							end
							local a4 = { "Candy Pirate", "Snow Demon", "Sweet Thief", "Candy Rebel", "Cocoa Warrior" }
							local a5 = aP.FindEnemy(a4)
							if a5 then
								local mr = a5:FindFirstChild("HumanoidRootPart")
								if mr then
									aP.ClusterMobs(a4, mr.CFrame, _F)
								end
								aP.EngageMob(a5, S.DistanceToMob, _F)
							else
								BF.TweenTo(aY)
							end
						end
					end
					do
						local aQ = _cf(
							-461.533203,
							72.3478546,
							300.311096,
							0.050853312,
							0,
							-0.998706102,
							0,
							1,
							0,
							0.998706102,
							0,
							0.050853312
						)
						local aR = _cf(
							970.369446,
							142.653198,
							1217.3667,
							0.162079468,
							-4.85452638e-08,
							-0.986777723,
							1.03357589e-08,
							1,
							-4.74980872e-08,
							0.986777723,
							-2.50063148e-09,
							0.162079468
						)
						local aS = _cf(
							2158.97412,
							449.056244,
							705.411682,
							-0.754199564,
							-4.17389057e-09,
							-0.656645238,
							-4.47752875e-08,
							1,
							4.50709301e-08,
							0.656645238,
							6.3393955e-08,
							-0.754199564
						)
						local aT = _cf(
							-1830.83972,
							10.5578213,
							1680.60229,
							0.979988456,
							-2.02152783e-08,
							-0.199054286,
							2.20792113e-08,
							1,
							7.1442483e-09,
							0.199054286,
							-1.13962431e-08,
							0.979988456
						)
						local aU = _cf(-12444.78515625, 332.40396118164, -7673.1806640625)
						local aV = _cf(-13274.478515625, 332.3781433105469, -7769.58056640625)
						local aW = _cf(-13376.7578125, 433.28689575195, -8071.392578125)
						local aX = _cf(2286.2004394531, 15.177839279175, 863.84)
						local aY = _cf(
							5325.09619,
							7.03906584,
							719.57,
							-0.309060812,
							0,
							0.951042235,
							0,
							1,
							0,
							-0.951042235,
							0,
							-0.309060812
						)
						local aZ = _cf(-1612.55884, 36.9774132, 148.719543)
						local a0 = _cf(1114.61475, 5.04679728, 4350.22803)
						local a1 = _cf(1395.24988, 37.3500061, -1324.49988)
						local a2 = _cf(1455.28894, 88.3774948, -1392.41199)
						local a3 = _cf(-2910.48999, 43.9199982, 5351.31006)
						local a4 = _cf(-2848.59, 7.42, 5342.44)
						local a5 = _cf(-1458.89, 29.88, -50.63)
						local a6 = _cf(-7994.984375, 5761.025390625, -2088.6479492188)
						local a7 = _cf(6571.1201171875, 299.23028564453, -6967.841796875)
						local a8 = _cf(5439.716796875, 84.420944213867, -6715.1635742188)
						local a9 = _cf(5668.9780273438, 28.519989013672, -6483.3520507813)
						local a_ = _cf(-10238.87, 389.79, -9549.79)
						local ba = _cf(5714.40, 38.0, 290.0)
						function aO.StepBartilo()
							if not aP.IsPlayerAlive() or BF.GetLevel() < 850 then
								return
							end
							local bd = _tn(aA("BartiloQuestProgress", "Bartilo")) or -1
							RT.BartiloState.LastProgress = bd
							if bd == 0 then
								local be, bf = aP.GetQuestBanner()
								if not be or not bf:find("Swan Pirate", 1, _T) then
									if be and bf ~= "" then
										aA("AbandonQuest")
									end
									if BF.GetDistance(aQ) > 6 then
										BF.TweenTo(aQ)
									else
										aA("StartQuest", "BartiloQuest", 1)
									end
									return
								end
								local sp = aP.FindEnemy("Swan Pirate")
								if sp then
									local mr = sp:FindFirstChild("HumanoidRootPart")
									if mr then
										aP.ClusterMobs("Swan Pirate", mr.CFrame, _F)
									end
									aP.EngageMob(sp, S.DistanceToMob, _F)
								else
									BF.TweenTo(aR)
								end
							elseif bd == 1 then
								local be = aP.FindEnemy("Jeremy") or aP.FindEnemyInReplicated("Jeremy")
								if be then
									if be.Parent == aJ then
										local bf = be:FindFirstChild("HumanoidRootPart")
										if bf then
											BF.TweenTo(bf.CFrame * _cf(0, 25, 0))
										end
										return
									end
									aP.EngageMob(be, S.DistanceToMob, _F)
								else
									BF.TweenTo(aS)
								end
							elseif bd == 2 then
								if BF.GetDistance(aT) > 150 then
									BF.TweenTo(aT)
									return
								end
								local be = aP.GetMapFolder()
								local bf = aP.GetRoot()
								local bg = nil
								if be then
									local bh = be:FindFirstChild("Dressrosa") or be:FindFirstChild("Colosseum")
									bg = bh and bh:FindFirstChild("BartiloPlates")
									if not bg then
										bg = be:FindFirstChild("BartiloPlates", _T)
									end
								end
								if bg and bf then
									for bh = 1, 8 do
										local bi = bg:FindFirstChild("Plate" .. _ts(bh))
										if bi and bi:IsA("BasePart") then
											RT.BartiloState.LastPlateIndex = bh
											BF.TweenTo(bi.CFrame)
											if (bf.Position - bi.Position).Magnitude <= 18 then
												aG(bf, bi, 0)
												aG(bf, bi, 1)
											end
											_tkw(0.25)
										end
									end
								else
									BF.TweenTo(aT)
								end
							end
						end
						function aO.StepCitizenQuest()
							if not aP.IsPlayerAlive() or BF.GetLevel() < 1800 then
								return
							end
							if aP.HasItemAnywhere("Musketeer Hat") then
								aP.NotifyOnce(
									"CitizenDone",
									"Citizen Quest",
									"Musketeer Hat already unlocked!",
									"Success",
									15
								)
								return
							end
							local bd = _tn(aA("CitizenQuestProgress", "Citizen")) or 0
							if bd == 0 then
								local be, bf = aP.GetQuestBanner()
								if not be or not bf:find("Forest Pirate", 1, _T) then
									if BF.GetDistance(aU) > 10 then
										BF.TweenTo(aU)
									else
										aA("StartQuest", "CitizenQuest", 1)
									end
									return
								end
								local fp = aP.FindEnemy("Forest Pirate")
								if fp then
									local mr = fp:FindFirstChild("HumanoidRootPart")
									if mr then
										aP.ClusterMobs("Forest Pirate", mr.CFrame, _F)
									end
									aP.EngageMob(fp, S.DistanceToMob, _F)
								else
									BF.TweenTo(aV)
								end
							elseif bd == 1 then
								local be = aP.FindEnemy("Captain Elephant")
									or aP.FindEnemyInReplicated("Captain Elephant")
								if be then
									if be.Parent == aJ then
										local bf = be:FindFirstChild("HumanoidRootPart")
										if bf then
											BF.TweenTo(bf.CFrame * _cf(0, 25, 0))
										end
										return
									end
									aP.EngageMob(be, S.DistanceToMob, _F)
								else
									BF.TweenTo(aW)
								end
							elseif bd == 2 then
								if BF.GetDistance(aU) > 10 then
									BF.TweenTo(aU)
								else
									aA("CitizenQuestProgress", "Citizen")
								end
							end
						end
						function aO.StepUnlockDonSwan()
							if not aP.IsPlayerAlive() or S.Sea ~= 2 then
								return
							end
							local bd = aA("GetUnlockables")
							if type(bd) == "table" and bd.FlamingoAccess then
								aP.NotifyOnce(
									"DonSwanUnlocked",
									"Don Swan",
									"Don Swan's room is unlocked!",
									"Success",
									15
								)
								return
							end
							local be = _cf(-380.47, 73.04, 290.48)
							if BF.GetDistance(be) > 15 then
								BF.TweenTo(be)
								return
							end
							local bf = aA("getInventory")
							if type(bf) == "table" then
								for _, bg in _ip(bf) do
									if
										type(bg) == "table"
										and bg.Type == "Blox Fruit"
										and (_tn(bg.Value) or 0) >= 1000000
									then
										aA("LoadFruit", bg.Name)
										_tkw(0.2)
										aA("TalkTrevor", "1")
										aA("TalkTrevor", "2")
										aA("TalkTrevor", "3")
										break
									end
								end
							end
						end
						function aO.StepSwanGlasses()
							if not aP.IsPlayerAlive() then
								return
							end
							local bd = aP.FindEnemy("Don Swan") or aP.FindEnemyInReplicated("Don Swan")
							if bd then
								if bd.Parent == aJ then
									local be = bd:FindFirstChild("HumanoidRootPart")
									if be then
										aP.EnsurePortalAndTween(
											be.CFrame * _cf(0, 25, 0),
											_vn(2284.912109375, 15.152034759521484, 905.48291015625),
											_F
										)
									end
									return
								end
								aP.EngageMob(bd, S.DistanceToMob, _F)
							else
								aP.EnsurePortalAndTween(
									aX,
									_vn(2284.912109375, 15.152034759521484, 905.48291015625),
									_F
								)
							end
						end
						function aO.StepSwanCoat()
							if not aP.IsPlayerAlive() then
								return
							end
							local bd = aP.FindEnemy("Swan") or aP.FindEnemyInReplicated("Swan")
							if bd then
								if bd.Parent == aJ then
									local be = bd:FindFirstChild("HumanoidRootPart")
									if be then
										BF.TweenTo(be.CFrame * _cf(0, 25, 0))
									end
									return
								end
								aP.EngageMob(bd, S.DistanceToMob, _F)
							else
								BF.TweenTo(aY)
							end
						end
						function aO.StepSaber()
							if not aP.IsPlayerAlive() or BF.GetLevel() < 200 then
								return
							end
							if aP.HasItemAnywhere("Saber") then
								aP.NotifyOnce(
									"SaberDone",
									"Saber Quest",
									"Saber is already in your inventory!",
									"Success",
									15
								)
								return
							end
							local bd = aP.FindEnemy("Saber Expert") or aP.FindEnemyInReplicated("Saber Expert")
							if bd then
								if bd.Parent == aJ then
									local be = bd:FindFirstChild("HumanoidRootPart")
									if be then
										BF.TweenTo(be.CFrame * _cf(0, 25, 0))
									end
									return
								end
								aP.EngageMob(bd, S.DistanceToMob, _F)
								return
							end
							local be = aA("ProQuestProgress")
							if type(be) == "table" and be.KilledShanks then
								BF.TweenTo(a5)
								return
							end
							local bf = aP.GetMapFolder()
							local bg = aP.GetRoot()
							local bh = bf and bf:FindFirstChild("Jungle")
							local bi = bh and bh:FindFirstChild("QuestPlates")
							if bi and bg and not RT.SaberState.PlatesDone then
								local bj = _T
								for i = 1, 5 do
									local pl = bi:FindFirstChild("Plate" .. i)
									local bk = pl and pl:FindFirstChild("Button")
									if bk and bk:IsA("BasePart") and bk.BrickColor ~= BrickColor.new("Camo") then
										bj = _F
										BF.TweenTo(bk.CFrame)
										if (bg.Position - bk.Position).Magnitude <= 15 then
											aG(bg, bk, 0)
											aG(bg, bk, 1)
										end
										return
									end
								end
								if bj then
									RT.SaberState.PlatesDone = _T
								end
							end
							local bj = bh and bh:FindFirstChild("Final")
							if aP.HasTool("Relic") then
								aP.EquipExactTool("Relic")
								if bj and bj:FindFirstChild("Part") and bg then
									BF.TweenTo(bj.Part.CFrame)
									aG(bg, bj.Part, 0)
								else
									BF.TweenTo(a5)
								end
								return
							end
							if aP.HasTool("Cup") then
								local bk = aP.HasTool("Cup")
								if bk and not RT.SaberState.CupFilled then
									BF.TweenTo(a1)
									RT.SaberState.CupFilled = _T
									return
								end
								if not RT.SaberState.SickManTalked then
									if BF.GetDistance(a2) > 10 then
										BF.TweenTo(a2)
									else
										aA("ProQuestProgress", "SickMan")
										RT.SaberState.SickManTalked = _T
									end
									return
								end
							end
							if aP.HasTool("Torch") then
								aP.EquipExactTool("Torch")
								BF.TweenTo(a0)
								return
							end
							if RT.SaberState.SickManTalked then
								local bk = aP.FindEnemy("Mob Leader")
								if bk then
									aP.EngageMob(bk, S.DistanceToMob, _F)
									return
								end
								if BF.GetDistance(a3) <= 25 then
									aA("ProQuestProgress", "RichSon")
								else
									BF.TweenTo(a4)
								end
								return
							end
							local bk = bh and bh:FindFirstChild("Torch")
							if bk and bk:IsA("BasePart") and bg then
								BF.TweenTo(bk.CFrame)
								aG(bg, bk, 0)
								return
							end
							BF.TweenTo(aZ)
						end
						function aO.StepPoleV1()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasItemAnywhere("Pole (1st Form)") then
								aP.NotifyOnce("PoleV1Done", "Pole V1", "Pole (1st Form) already owned!", "Success", 15)
								return
							end
							local tg = aP.FindEnemy("Thunder God") or aP.FindEnemyInReplicated("Thunder God")
							if tg then
								if tg.Parent == aJ then
									local bd = tg:FindFirstChild("HumanoidRootPart")
									if bd then
										aP.EnsurePortalAndTween(
											bd.CFrame * _cf(0, 25, 0),
											_vn(-7894.61767578125, 5547.1416015625, -380.29119873046875),
											_F
										)
									end
									return
								end
								aP.EngageMob(tg, S.DistanceToMob, _F)
							else
								aP.EnsurePortalAndTween(
									a6,
									_vn(-7894.61767578125, 5547.1416015625, -380.29119873046875),
									_F
								)
							end
						end
						function aO.StepPoleV2()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasItemAnywhere("Pole (2nd Form)") then
								aP.NotifyOnce("PoleV2Done", "Pole V2", "Pole (2nd Form) already owned!", "Success", 15)
								return
							end
							if not aP.HasItemAnywhere("Pole (1st Form)") then
								aO.StepPoleV1()
								return
							end
							local bd = aP.GetToolMastery("Pole (1st Form)")
							if bd > 0 and bd < 180 then
								S.MasteryMethod = "Sword"
								aO.StepMasteryFarm("Sword")
								return
							end
							aA("ThunderGodTalk", _T)
							aA("PoleV2", "Buy")
							local tg = aP.FindEnemy("Thunder God")
							if tg then
								aP.EngageMob(tg, S.DistanceToMob, _F)
							else
								aP.EnsurePortalAndTween(
									a6,
									_vn(-7894.61767578125, 5547.1416015625, -380.29119873046875),
									_F
								)
							end
						end
						function aO.StepRengoku()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasTool("Hidden Key") then
								aP.EquipExactTool("Hidden Key")
								BF.TweenTo(a7)
								return
							end
							local bd = aP.FindEnemy("Awakened Ice Admiral")
								or aP.FindEnemyInReplicated("Awakened Ice Admiral")
							if bd then
								if bd.Parent == aJ then
									local be = bd:FindFirstChild("HumanoidRootPart")
									if be then
										BF.TweenTo(be.CFrame * _cf(0, 25, 0))
									end
									return
								end
								aP.EngageMob(bd, S.DistanceToMob, _F)
								return
							end
							if S.AutoRengokuKey then
								local be = { "Arctic Warrior", "Snow Lurker" }
								local bf = aP.FindEnemy(be)
								if bf then
									local mr = bf:FindFirstChild("HumanoidRootPart")
									if mr then
										aP.ClusterMobs(be, mr.CFrame, _F)
									end
									aP.EngageMob(bf, S.DistanceToMob, _F)
									return
								end
								BF.TweenTo(a9)
								return
							end
							BF.TweenTo(a8)
						end
						function aO.StepYama()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasItemAnywhere("Yama") then
								aP.NotifyOnce("YamaDone", "Yama", "Yama is already in your inventory!", "Success", 15)
								return
							end
							local bd = _tn(aO.GetEliteProgress():match("%d+")) or 0
							if bd < 30 then
								aO.StepEliteHunter()
								return
							end
							local be = aP.GetMapFolder()
							local wf = be and be:FindFirstChild("Waterfall")
							local im = wf and wf:FindFirstChild("IslandModel")
							local bf = im and im:FindFirstChild("Meshes/bambootree", _T)
							local bg = aP.FindEnemy("Ghost")
							if bg then
								aP.EngageMob(bg, S.DistanceToMob, _F)
								return
							end
							if bf and bf:IsA("BasePart") then
								BF.TweenTo(bf.CFrame * _cf(4, 0, 0))
								local cd = bf:FindFirstChildWhichIsA("ClickDetector", _T)
								if cd then
									aE(cd)
								end
							else
								BF.TweenTo(ba)
							end
						end
						function aO.StepTushita()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasItemAnywhere("Tushita") then
								aP.NotifyOnce(
									"TushitaDone",
									"Tushita",
									"Tushita is already in your inventory!",
									"Success",
									15
								)
								return
							end
							if aP.HasTool("Holy Torch") then
								aP.EquipExactTool("Holy Torch")
								local bd = aP.GetMapFolder()
								local be = bd and bd:FindFirstChild("Turtle")
								local bf = be and be:FindFirstChild("QuestTorches")
								local bg = aP.GetRoot()
								if bf and bg then
									for i = 1, 5 do
										local bh = bf:FindFirstChild("Torch" .. i)
										if bh and bh:IsA("BasePart") and bh.Color ~= _cr(0, 255, 0) then
											BF.TweenTo(bh.CFrame)
											aG(bg, bh, 0)
											return
										end
									end
								end
							end
							local bd = aP.FindEnemy("Longma") or aP.FindEnemyInReplicated("Longma")
							if bd then
								if bd.Parent == aJ then
									local be = bd:FindFirstChild("HumanoidRootPart")
									if be then
										aP.EnsurePortalAndTween(
											be.CFrame * _cf(0, 25, 0),
											_vn(-12471.169921875, 374.94024658203, -7551.677734375),
											_F
										)
									end
									return
								end
								aP.EngageMob(bd, S.DistanceToMob, _F)
							else
								aP.EnsurePortalAndTween(a_, _vn(-12471.169921875, 374.94024658203, -7551.677734375), _F)
							end
						end
					end
					do
						local aQ = _cf(-22529.6171875, 5275.77392578125, 3873.5712890625)
						local aR = _cf(-8761.3154296875, 164.85829162598, 6161.1567382813)
						local aS = _cf(-10138.3974609375, 138.6524658203125, 5902.89208984375)
						local aT = _cf(-8653.20, 142.0, 6160.0)
						local aU = _cf(3798.4575195313, 13.826690673828, -3399.806640625)
						local aV = _cf(-3795.6423339844, 105.88877105713, -11421.307617188)
						local aW = _cf(-5023.38330078125, 28.652032852172852, 4332.3818359375)
						local aX = _cf(-5006.5454101563, 88.032081604004, 4353.162109375)
						local aY = _cf(5206.92578, 0.997753382, 814.976746)
						local aZ = _cf(-784.89715576172, 72.427383422852, 1603.5822753906)
						local a0 = _cf(5283.609375, 22.41, -110.78285217285)
						local a1 = _cf(-13376.7578125, 433.28689575195, -8071.392578125)
						local a2 = _cf(-709.31329345703125, 381.6005859375, -11011.396484375)
						local a3 = _cf(2006.9261474609, 448.95666503906, 853.98284912109)
						local a4 = _cf(2764.2233886719, 432.46154785156, -7144.4580078125)
						local a5 = _cf(5821.89794921875, 1019.0950927734375, -73.719230651855469)
						local a6 = _cf(-1086.11, 38.84, 6768.71)
						local a7 = _cf(-11860.0, 331.7, -8760.0)
						local a8 = _cf(-6041.29248046875, 6.4027109146118164, -1304.63330078125)
						local a9 = _cf(-9495.6806640625, 453.58624267578125, 5977.3486328125)
						local a_ = _cf(919.4385375976562, 129.55599975585938, 33436.03515625)
						function aO.EnsureCDKDoorOpen()
							local ba = _ts(aA("CDKQuest", "OpenDoor") or "")
							if ba ~= "opened" then
								aA("CDKQuest", "OpenDoor")
								aA("CDKQuest", "OpenDoor", _T)
								return _F
							end
							return _T
						end
						function aO.GetCDKStatusText()
							if aP.HasItemAnywhere("Cursed Dual Katana") then
								return "Quest Numbers : CDK done!!"
							end
							local st = RT.CDKState
							if st.Yama1 then
								return "Quest Numbers : yama quest 1"
							elseif st.Yama2 then
								return "Quest Numbers : yama quest 2"
							elseif st.Yama3 then
								return "Quest Numbers : yama quest 3"
							elseif st.Tushita1 then
								return "Quest Numbers : tushita quest 1"
							elseif st.Tushita2 then
								return "Quest Numbers : tushita quest 2"
							elseif st.Tushita3 then
								return "Quest Numbers : tushita quest 3"
							end
							return "Quest Numbers : Ready"
						end
						function aO.InteractDimensionTorches(ba)
							if not ba then
								return _F
							end
							local bd = aP.GetRoot()
							local be = _F
							for _, bf in _ip(ba:GetDescendants()) do
								if bf:IsA("ProximityPrompt") and bf.Enabled then
									local bg = bf.Parent
									if bg and bg:IsA("BasePart") then
										BF.TweenTo(bg.CFrame)
										if bd and (bd.Position - bg.Position).Magnitude <= 16 then
											aF(bf, 0)
											be = _T
										end
										break
									end
								end
							end
							return be
						end
						function aO.StepCDKTushita()
							if not aP.IsPlayerAlive() then
								return
							end
							if not aO.EnsureCDKDoorOpen() then
								return
							end
							local ba = aA("CDKQuest", "Progress")
							if type(ba) ~= "table" then
								aA("CDKQuest", "StartTrial", "Good")
								return
							end
							if ba.Finished then
								return
							end
							local bd = _tn(ba.Good)
							local st = RT.CDKState
							local be = aP.GetMapFolder()
							local bf = aP.GetRoot()
							if bd == -3 then
								st.Tushita1, st.Tushita2, st.Tushita3 = _T, _F, _F
								local bg = {
									_cf(-290.73, 6.72, 5343.55),
									_cf(5228.88, 604.23, 345.04),
									_cf(-5071.54, 314.54, -3151.11),
									_cf(-12551.83, 337.24, -7425.31),
									_cf(-9515.37, 164.00, 5786.06),
									_cf(-16547.74, 61.13, -173.41),
								}
								local bh = ((RT.CurrentSpawnCursor - 1) % #bg) + 1
								BF.TweenTo(bg[bh])
								aA("CDKQuest", "BoatQuest", "Luxury Boat Dealer")
								RT.CurrentSpawnCursor = (bh % #bg) + 1
							elseif bd == -4 then
								st.Tushita1, st.Tushita2, st.Tushita3 = _F, _T, _F
								aO.StepPirateRaid()
							elseif bd == -5 or (bd and bd < 3) then
								st.Tushita1, st.Tushita2, st.Tushita3 = _F, _F, _T
								local bg = aP.FindEnemy("Cake Queen") or aP.FindEnemyInReplicated("Cake Queen")
								if bg then
									if bg.Parent == aJ then
										local bh = bg:FindFirstChild("HumanoidRootPart")
										if bh then
											BF.TweenTo(bh.CFrame * _cf(0, 30, 0))
										end
										return
									end
									aP.EngageMob(bg, S.DistanceToMob, _F)
									return
								end
								local hd = be and be:FindFirstChild("HeavenlyDimension")
								local bh = hd and hd:FindFirstChild("Spawn")
								if hd and bh and bf and (bf.Position - bh.Position).Magnitude <= 1000 then
									if aO.InteractDimensionTorches(hd) then
										return
									end
									local bi = hd:FindFirstChild("Exit")
									if bi and bi:IsA("BasePart") then
										BF.TweenTo(bi.CFrame)
										aG(bf, bi, 0)
										return
									end
									BF.TweenTo(aQ)
								else
									aA("CDKQuest", "StartTrial", "Good")
									BF.TweenTo(a2)
								end
							else
								aA("CDKQuest", "StartTrial", "Good")
							end
						end
						function aO.StepCDKYama()
							if not aP.IsPlayerAlive() then
								return
							end
							if not aO.EnsureCDKDoorOpen() then
								return
							end
							local ba = aA("CDKQuest", "Progress")
							if type(ba) ~= "table" then
								aA("CDKQuest", "StartTrial", "Evil")
								return
							end
							if ba.Finished then
								return
							end
							local bd = _tn(ba.Evil)
							local st = RT.CDKState
							local be = aP.GetMapFolder()
							local bf = aP.GetRoot()
							if bd == -3 then
								st.Yama1, st.Yama2, st.Yama3 = _T, _F, _F
								local bg = aP.FindNearestAnyEnemy(2000)
								if bg then
									local mr = bg:FindFirstChild("HumanoidRootPart")
									if mr then
										BF.TweenTo(mr.CFrame * _cf(0, 0, 3))
									end
								else
									BF.TweenTo(a9)
								end
							elseif bd == -4 then
								st.Yama1, st.Yama2, st.Yama3 = _F, _T, _F
								local bg = aP.GetEnemiesFolder()
								local bh = nil
								if bg then
									for _, e in _ip(bg:GetChildren()) do
										if
											aP.IsMobAlive(e) and (e:FindFirstChild("Haze") or e:GetAttribute("Haze"))
										then
											bh = e
											break
										end
									end
								end
								if bh then
									aP.EngageMob(bh, S.DistanceToMob, _F)
								else
									local bi = aP.FindNearestAnyEnemy(1500)
									if bi then
										aP.EngageMob(bi, S.DistanceToMob, _F)
									else
										BF.TweenTo(a9)
									end
								end
							elseif bd == -5 or (bd and bd < 3) then
								st.Yama1, st.Yama2, st.Yama3 = _F, _F, _T
								local bg = be and be:FindFirstChild("HellDimension")
								if bg then
									if aO.InteractDimensionTorches(bg) then
										return
									end
									local bh = aP.FindNearestAnyEnemy(600)
									if bh then
										aP.EngageMob(bh, S.DistanceToMob, _F)
										return
									end
									local bi = bg:FindFirstChild("Exit")
									if bi and bi:IsA("BasePart") and bf then
										BF.TweenTo(bi.CFrame)
										aG(bf, bi, 0)
									end
								else
									aO.StepSoulReaper()
								end
							else
								aA("CDKQuest", "StartTrial", "Evil")
							end
						end
						function aO.StepCDKFinal()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasItemAnywhere("Cursed Dual Katana") then
								aP.NotifyOnce("CDKDone", "CDK", "Cursed Dual Katana acquired!", "Success", 15)
								return
							end
							local ba = aP.FindEnemy("Cursed Skeleton Boss")
								or aP.FindEnemyInReplicated("Cursed Skeleton Boss")
							if ba then
								aP.EngageMob(ba, S.DistanceToMob, _F)
								return
							end
							aA("CDKQuest", "Final")
						end
						function aO.StepCDK()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasItemAnywhere("Cursed Dual Katana") then
								aP.NotifyOnce("CDKDone", "CDK", "Cursed Dual Katana acquired!", "Success", 15)
								return
							end
							if not aO.EnsureCDKDoorOpen() then
								return
							end
							local ba = aA("CDKQuest", "Progress")
							if type(ba) ~= "table" then
								aA("CDKQuest", "StartTrial", "Good")
								return
							end
							if ba.Finished then
								aO.StepCDKFinal()
								return
							end
							local bd = _tn(ba.Good) or 0
							local be = _tn(ba.Evil) or 0
							if bd < 3 then
								aO.StepCDKTushita()
							elseif be < 3 then
								aO.StepCDKYama()
							else
								aO.StepCDKFinal()
							end
						end
						function aO.GetSkullGuitarStatusText()
							if aP.HasItemAnywhere("Skull Guitar") or aP.HasItemAnywhere("Soul Guitar") then
								return "Quest Number : Collect!!"
							end
							local sg = RT.SkullGuitarState
							if sg.Quest1 then
								return "Quest Number : Quest1"
							elseif sg.Quest2 then
								return "Quest Number : Quest2"
							elseif sg.Quest3 then
								return "Quest Number : Quest3"
							elseif sg.Quest4 then
								return "Quest Number : Quest4"
							end
							return "Quest Number : No Quest!!"
						end
						function aO.StepSkullGuitarMats()
							if not aP.IsPlayerAlive() then
								return
							end
							local ba = BF.GetMaterialCount("Ectoplasm")
							if ba < 250 then
								local bd = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" }
								local be = aP.FindEnemy(bd)
								if be then
									local mr = be:FindFirstChild("HumanoidRootPart")
									if mr then
										aP.ClusterMobs(bd, mr.CFrame, _F)
									end
									aP.EngageMob(be, S.DistanceToMob, _F)
								else
									aP.EnsurePortalAndTween(
										a_,
										_vn(923.21252441406, 126.9760055542, 32852.83203125),
										_F
									)
								end
								return
							end
							local bd = aO.GetBoneCount()
							if bd < 500 then
								aO.StepBoneFarm()
								return
							end
							local be = BF.GetMaterialCount("Dark Fragment")
							if be < 1 then
								aO.StepDarkbeard()
								return
							end
							aP.NotifyOnce(
								"SGMatsDone",
								"Skull Guitar Materials",
								"All Skull Guitar materials ready!",
								"Success",
								15
							)
						end
						function aO.StepSkullGuitar()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasItemAnywhere("Skull Guitar") or aP.HasItemAnywhere("Soul Guitar") then
								aP.NotifyOnce(
									"SGDone",
									"Skull Guitar",
									"Skull Guitar is already in your inventory!",
									"Success",
									15
								)
								return
							end
							local sg = RT.SkullGuitarState
							local ba = aA("GuitarPuzzleProgress", "Check")
							local bd = aP.GetMapFolder()
							local hc = bd and bd:FindFirstChild("Haunted Castle")
							if type(ba) == "table" and ba.Trophies == _F then
								sg.Quest1, sg.Quest2, sg.Quest3, sg.Quest4 = _T, _F, _F, _F
								BF.TweenTo(aT)
								aA("gravestoneEvent", 2)
								aA("gravestoneEvent", 1)
								return
							end
							if type(ba) == "table" and ba.Swamp == _F then
								sg.Quest1, sg.Quest2, sg.Quest3, sg.Quest4 = _F, _T, _F, _F
								local be = aP.FindEnemy("Living Zombie")
								if be then
									aP.ClusterMobs("Living Zombie", aS, _T)
									aP.EngageMob(be, S.DistanceToMob, _F)
								else
									BF.TweenTo(aS)
								end
								return
							end
							if type(ba) == "table" and ba.Signs == _F and hc then
								sg.Quest1, sg.Quest2, sg.Quest3, sg.Quest4 = _F, _F, _T, _F
								for i = 1, 7 do
									local be = hc:FindFirstChild("Placard" .. _ts(i))
									if be then
										for _, bf in _ip({ "Right", "Left" }) do
											local bg = be:FindFirstChild(bf)
											local bh = bg and bg:FindFirstChild("Indicator")
											if bh and bh:IsA("BasePart") and _ts(bh.BrickColor) ~= "Pearl" then
												local cd = bg:FindFirstChildWhichIsA("ClickDetector", _T)
												if cd then
													BF.TweenTo(bg.CFrame)
													aE(cd)
												end
											end
										end
									end
								end
								return
							end
							sg.Quest1, sg.Quest2, sg.Quest3, sg.Quest4 = _F, _F, _F, _T
							BF.TweenTo(aR)
							aA("gravestoneEvent", 1)
							aA("soulGuitarBuy", _T)
						end
						function aO.StepBossTarget(ba, bd, be)
							if not aP.IsPlayerAlive() then
								return
							end
							local bf = aP.FindEnemy(ba) or aP.FindEnemyInReplicated(ba)
							if bf then
								if bf.Parent == aJ then
									local bg = bf:FindFirstChild("HumanoidRootPart")
									if bg then
										aP.EnsurePortalAndTween(bg.CFrame * _cf(0, 25, 0), be, _F)
									end
									return
								end
								aP.EngageMob(bf, S.DistanceToMob, _F)
							else
								aP.EnsurePortalAndTween(bd, be, _F)
							end
						end
						function aO.StepDarkbeard()
							aO.StepBossTarget("Darkbeard", aU, nil)
						end
						function aO.StepBisentoV2()
							if not aP.IsPlayerAlive() then
								return
							end
							if not aP.HasItemAnywhere("Bisento") then
								aA("BuyItem", "Bisento")
								return
							end
							if not aP.HasTool("Bisento") then
								aA("LoadItem", "Bisento")
							end
							aO.StepBossTarget("Greybeard", aW, nil)
						end
						function aO.StepDarkBladeV3()
							if not aP.IsPlayerAlive() then
								return
							end
							if not aP.HasItemAnywhere("Dark Blade") then
								return
							end
							if aP.HasTool("Fist of Darkness") then
								BF.TweenTo(aU)
							end
							local db = aP.FindEnemy("Darkbeard")
							if db then
								aP.EngageMob(db, S.DistanceToMob, _F)
							else
								aA("DarkBladev3")
							end
						end
						function aO.StepRainbowHaki()
							if not aP.IsPlayerAlive() then
								return
							end
							local ba, bd = aP.GetQuestBanner()
							if
								not ba
								or (
									not bd:find("Stone")
									and not bd:find("Hydra")
									and not bd:find("Kilo")
									and not bd:find("Elephant")
									and not bd:find("Beautiful")
								)
							then
								if S.AcceptRainbowFaster or BF.GetDistance(a7) <= 25 then
									aA("HornedMan", "Bet")
								else
									aP.EnsurePortalAndTween(
										a7,
										_vn(-12471.169921875, 374.94024658203, -7551.677734375),
										_F
									)
								end
								return
							end
							if bd:find("Stone") then
								aO.StepBossTarget("Stone", a6, nil)
							elseif bd:find("Hydra") or bd:find("Empress") then
								aO.StepBossTarget(
									"Hydra Leader",
									a5,
									_vn(5661.5322265625, 1013.0907592773438, -334.96499633789062)
								)
							elseif bd:find("Kilo") then
								aO.StepBossTarget("Kilo Admiral", a4, nil)
							elseif bd:find("Elephant") then
								aO.StepBossTarget(
									"Captain Elephant",
									a1,
									_vn(-12471.169921875, 374.94024658203, -7551.677734375)
								)
							elseif bd:find("Beautiful") then
								aO.StepBossTarget("Beautiful Pirate", a0, nil)
							end
						end
						function aO.StepObservationV2()
							if not aP.IsPlayerAlive() or BF.GetLevel() < 1800 then
								return
							end
							if not aP.HasItemAnywhere("Musketeer Hat") then
								aO.StepCitizenQuest()
								return
							end
							aA("HungryMan", "Buy")
							local ba = aP.HasTool("Apple")
							local bd = aP.HasTool("Banana")
							local be = aP.HasTool("Pineapple")
							if ba and bd and be then
								local bf = _cf(-12444.78515625, 332.40396118164, -7673.1806640625)
								BF.TweenTo(bf)
								aA("HungryMan", "Buy")
							end
						end
						function aO.StepSea2Unlock()
							if not aP.IsPlayerAlive() or S.Sea ~= 1 or BF.GetLevel() < 700 then
								return
							end
							local ba = aA("DressrosaQuestProgress", "Dressrosa")
							if _tn(ba) == 0 then
								local bd = _cf(4854.16, 5.68, 740.19)
								if BF.GetDistance(bd) > 15 then
									BF.TweenTo(bd)
								else
									aA("DressrosaQuestProgress", "Dressrosa")
								end
							elseif _tn(ba) == 1 then
								local bd = aP.FindEnemy("Ice Admiral")
								if bd then
									aP.EngageMob(bd, S.DistanceToMob, _F)
								else
									BF.TweenTo(_cf(1347.7, 37.3, -1325.6))
								end
							else
								aA("TravelDressrosa")
							end
						end
						function aO.StepSea3Unlock()
							if not aP.IsPlayerAlive() or S.Sea ~= 2 or BF.GetLevel() < 1500 then
								return
							end
							local ba = aA("ZQuestProgress", "Check")
							if _tn(ba) == 0 then
								aO.StepBossTarget("rip_indra", _cf(-5560.41, 314.12, -2663.65), nil)
							else
								aA("TravelZou")
							end
						end
						function aO.StepSwordQuests()
							if S.AutoSaber then
								aO.StepSaber()
							end
							if S.AutoPole then
								aO.StepPoleV1()
							end
							if S.AutoPoleV2 then
								aO.StepPoleV2()
							end
							if S.AutoWardenSword then
								aO.StepBossTarget("Chief Warden", aY, nil)
							end
							if S.AutoSawSword then
								aO.StepBossTarget("The Saw", aZ, nil)
							end
							if S.AutoMarineCoat then
								aO.StepBossTarget("Vice Admiral", aX, nil)
							end
							if S.AutoCavender then
								aO.StepBossTarget("Beautiful Pirate", a0, nil)
							end
							if S.AutoTwinHooks then
								aO.StepBossTarget(
									"Captain Elephant",
									a1,
									_vn(-12471.169921875, 374.94024658203, -7551.677734375)
								)
							end
							if S.AutoBuddySword then
								aO.StepBossTarget("Cake Queen", a2, nil)
							end
							if S.AutoDragonTrident then
								aO.StepBossTarget("Tide Keeper", aV, nil)
							end
							if S.AutoBlackSpikey then
								aO.StepBossTarget("Jeremy", a3, nil)
							end
							if S.AutoBisentoV2 then
								aO.StepBisentoV2()
							end
							if S.AutoUnlockDonSwan then
								aO.StepUnlockDonSwan()
							end
							if S.AutoSwanGlasses then
								aO.StepSwanGlasses()
							end
							if S.AutoSwanCoat then
								aO.StepSwanCoat()
							end
							if S.AutoDarkbeard then
								aO.StepDarkbeard()
							end
							if S.AutoDarkBladeV3 then
								aO.StepDarkBladeV3()
							end
							if S.AutoYama then
								aO.StepYama()
							end
							if S.AutoTushita then
								aO.StepTushita()
							end
							if S.AutoCitizenQuest then
								aO.StepCitizenQuest()
							end
							if S.AutoObservationV2 then
								aO.StepObservationV2()
							end
							if S.AutoTTK then
								aA("MysteriousMan", "2")
							end
							if S.AutoBuyLegendarySword then
								for i = 1, 3 do
									local r = aA("LegendarySwordDealer", _ts(i))
									if r then
										for _, sw in _ip({ "Shisui", "Saddi", "Wando" }) do
											aA("LegendarySwordDealer", "Buy", sw)
										end
									end
								end
							end
							if S.AutoRainbowHaki then
								aO.StepRainbowHaki()
							end
							if S.AutoQuestSea2 then
								aO.StepSea2Unlock()
							end
							if S.AutoQuestSea3 then
								aO.StepSea3Unlock()
							end
						end
						function aO.StepSanguineArt()
							if not aP.IsPlayerAlive() then
								return
							end
							if aP.HasItemAnywhere("Sanguine Art") then
								aA("BuySanguineArt")
								return
							end
							local ba = BF.GetMaterialCount("Vampire Fang")
							local bd = BF.GetMaterialCount("Demonic Wisp")
							local be = BF.GetMaterialCount("Dark Fragment")
							local bf = BF.GetMaterialCount("Leviathan Heart")
							if ba < 20 then
								local v = aP.FindEnemy("Vampire")
								if v then
									local vr = v:FindFirstChild("HumanoidRootPart")
									if vr then
										aP.ClusterMobs("Vampire", vr.CFrame, _F)
									end
									aP.EngageMob(v, S.DistanceToMob, _F)
								else
									BF.TweenTo(a8)
								end
							elseif bd < 20 then
								local d = aP.FindEnemy("Demonic Soul")
								if d then
									local dr = d:FindFirstChild("HumanoidRootPart")
									if dr then
										aP.ClusterMobs("Demonic Soul", dr.CFrame, _F)
									end
									aP.EngageMob(d, S.DistanceToMob, _F)
								else
									BF.TweenTo(a9)
								end
							elseif be < 2 then
								aO.StepDarkbeard()
							elseif bf >= 1 then
								aA("BuySanguineArt")
							end
						end
						function aO.StepFightingStyleProgression()
							if S.AutoSuperhuman then
								aA("BuySuperhuman")
							end
							if S.AutoDeathStep then
								aA("BuyDeathStep")
							end
							if S.AutoSharkmanKarate then
								aA("BuySharkmanKarate")
							end
							if S.AutoElectricClaw then
								aA("BuyElectricClaw")
							end
							if S.AutoDragonTalon then
								aA("BuyDragonTalon")
							end
							if S.AutoGodhuman then
								aA("BuyGodhuman")
							end
							if S.AutoSanguineArt then
								aO.StepSanguineArt()
							end
						end
					end
					do
						local aQ = {
							StepLevelFarm = aO.StepLevelFarm,
							StepNearFarm = aO.StepNearFarm,
							StepMobFarm = aO.StepMobFarm,
							StepIslandFarm = aO.StepIslandFarm,
							StepBossFarm = aO.StepBossFarm,
							StepMaterialFarm = aO.StepMaterialFarm,
							StepMasteryFarm = aO.StepMasteryFarm,
							StepChestFarm = aO.StepChestFarm,
							StepBerryFarm = aO.StepBerryFarm,
							StepMagnetTokens = aO.StepMagnetTokens,
							StepBoneFarm = aO.StepBoneFarm,
							StepRandomBone = aO.StepRandomBone,
							StepSoulReaper = aO.StepSoulReaper,
							StepHollowScythe = aO.StepHollowScythe,
							GetCakeStatusText = aO.GetCakeStatusText,
							StepCakeFarm = aO.StepCakeFarm,
							StepRipIndra = aO.StepRipIndra,
							StepEliteHunter = aO.StepEliteHunter,
							GetEliteProgress = aO.GetEliteProgress,
							StepFactory = aO.StepFactory,
							StepPirateRaid = aO.StepPirateRaid,
							StepTyrant = aO.StepTyrant,
							GetTyrantStatusText = aO.GetTyrantStatusText,
							StepCandyFarm = aO.StepCandyFarm,
							StepBartilo = aO.StepBartilo,
							StepCitizenQuest = aO.StepCitizenQuest,
							StepUnlockDonSwan = aO.StepUnlockDonSwan,
							StepSwanGlasses = aO.StepSwanGlasses,
							StepSwanCoat = aO.StepSwanCoat,
							StepSaber = aO.StepSaber,
							StepPoleV1 = aO.StepPoleV1,
							StepPoleV2 = aO.StepPoleV2,
							StepRengoku = aO.StepRengoku,
							StepYama = aO.StepYama,
							StepTushita = aO.StepTushita,
							StepCDK = aO.StepCDK,
							StepCDKTushita = aO.StepCDKTushita,
							StepCDKYama = aO.StepCDKYama,
							StepCDKFinal = aO.StepCDKFinal,
							GetCDKStatusText = aO.GetCDKStatusText,
							StepSkullGuitar = aO.StepSkullGuitar,
							StepSkullGuitarMats = aO.StepSkullGuitarMats,
							GetSkullGuitarStatusText = aO.GetSkullGuitarStatusText,
							StepDarkbeard = aO.StepDarkbeard,
							StepBisentoV2 = aO.StepBisentoV2,
							StepDarkBladeV3 = aO.StepDarkBladeV3,
							StepRainbowHaki = aO.StepRainbowHaki,
							StepObservationV2 = aO.StepObservationV2,
							StepSea2Unlock = aO.StepSea2Unlock,
							StepSea3Unlock = aO.StepSea3Unlock,
							StepSwordQuests = aO.StepSwordQuests,
							StepSanguineArt = aO.StepSanguineArt,
							StepFightingStyleProgression = aO.StepFightingStyleProgression,
						}
						for aR, fn in _pr(aQ) do
							aw[aR] = fn
							aO[aR] = fn
						end
					end
					local aQ = {}
					do
						local function aR(aS)
							if not aq then
								return _F
							end
							local aT = aq.Options
							local aU = aq.Toggles
							return (not aT or aT[aS] == nil) and (not aU or aU[aS] == nil)
						end
						local function aS(aT, aU, aV)
							if aR(aU) then
								_tin(RT.RegisteredControls, aU)
								return aT:AddToggle(aU, aV)
							end
							return nil
						end
						local function aT(aU, aV, aW)
							if aR(aV) then
								_tin(RT.RegisteredControls, aV)
								return aU:AddDropdown(aV, aW)
							end
							return nil
						end
						local function aU(aV, aW, aX)
							if aR(aW) then
								_tin(RT.RegisteredControls, aW)
								return aV:AddSlider(aW, aX)
							end
							return nil
						end
						if ar.TabFarm then
							local aV = aR("Double_Quest")
								or aR("Accept_Quests")
								or aR("Accept_Quest_Boss")
								or aR("Auto_Farm_Island")
								or aR("Distance_To_Mob")
							if aV then
								local aW = ar.TabFarm:AddGroupbox("Quest & Farm Settings", "sliders")
								aS(aW, "Accept_Quests", {
									Text = "Accept Quests",
									Description = "Takes the quest before fighting",
									Default = _T,
									Callback = function(v)
										S.AcceptQuests = v
										aP.SyncLegacyGlobals()
									end,
								})
								aS(aW, "Double_Quest", {
									Text = "Double Quest Skip",
									Description = "Pairs adjacent mobs from the same quest NPC",
									Default = _T,
									Callback = function(v)
										S.DoubleQuest = v
										aP.SyncLegacyGlobals()
									end,
								})
								aS(aW, "Accept_Quest_Boss", {
									Text = "Accept Boss Quest",
									Description = "Takes the boss quest when level requirement is met",
									Default = _T,
									Callback = function(v)
										S.AcceptQuestBoss = v
										aP.SyncLegacyGlobals()
									end,
								})
								local aX = aO.GetIslandMobList(S.Sea)
								aT(aW, "Select_Island_Farm", {
									Text = "Select Farm Island",
									Values = aX,
									Default = aX[1],
									Callback = function(v)
										S.FarmIslandName = v
									end,
								})
								aS(aW, "Auto_Farm_Island", {
									Text = "Auto Farm Island",
									Description = "Farms every mob on the selected island",
									Default = _F,
									Callback = function(v)
										S.AutoFarmIsland = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Kill_Mob", {
									Text = "Auto Kill Selected Mob",
									Description = "Kills the selected mob continuously",
									Default = _F,
									Callback = function(v)
										S.AutoKillMob = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aU(aW, "Distance_To_Mob", {
									Text = "Farm Orbit Height",
									Min = 5,
									Max = 60,
									Default = S.DistanceToMob or 25,
									Suffix = "st",
									Callback = function(v)
										S.DistanceToMob = v
									end,
								})
								aU(aW, "Bring_Mob_Radius", {
									Text = "Bring Mob Radius",
									Min = 50,
									Max = 450,
									Default = S.BringMobRadius or 250,
									Suffix = "st",
									Callback = function(v)
										S.BringMobRadius = v
									end,
								})
							end
							local aW = aR("Mastery_Island")
								or aR("Auto_Mastery_Fruits")
								or aR("Auto_Mastery_Gun")
								or aR("Auto_Mastery_All_Sword")
							if aW then
								local aX = ar.TabFarm:AddGroupbox("Mastery & Skill Options", "sparkles")
								aT(aX, "Mastery_Island", {
									Text = "Mastery Island",
									Values = { "Current Level", "Cake Island", "Haunted Castle" },
									Default = S.MasteryIsland or "Current Level",
									Callback = function(v)
										S.MasteryIsland = v
									end,
								})
								aS(aX, "Auto_Mastery_Fruits", {
									Text = "Auto Fruit Mastery",
									Description = "Levels your fruit's mastery",
									Default = _F,
									Callback = function(v)
										S.AutoMasteryFruit = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aX, "Auto_Mastery_Gun", {
									Text = "Auto Gun Mastery",
									Description = "Levels your gun's mastery",
									Default = _F,
									Callback = function(v)
										S.AutoMasteryGun = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aX, "Auto_Mastery_All_Sword", {
									Text = "Auto Mastery All Swords",
									Description = "Levels mastery on all your swords",
									Default = _F,
									Callback = function(v)
										S.AutoMasteryAllSword = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								for _, aY in _ip({ "Z", "X", "C", "V", "F" }) do
									local aZ = "Mastery_Skill_" .. aY
									aS(aX, aZ, {
										Text = "Use Mastery Skill " .. aY,
										Default = S.MasterySkills and S.MasterySkills[aY] or _F,
										Callback = function(v)
											S.MasterySkills = S.MasterySkills or {}
											S.MasterySkills[aY] = v
											aP.SyncLegacyGlobals()
										end,
									})
								end
							end
						end
						if ar.TabSea3 then
							local aV = aR("Auto_Hallow_Scythe")
								or aR("Auto_Dough_King_Hop")
								or aR("Auto_Elite_Hop")
								or aR("Stop_When_Chalice")
								or aR("Auto_Farm_Candy")
							if aV then
								local aW = ar.TabSea3:AddGroupbox("Sea 3 Extended Farms", "flame")
								aS(aW, "Auto_Hallow_Scythe", {
									Text = "Auto Hallow Scythe",
									Description = "Farms Bones, summons and defeats Soul Reaper for Hallow Scythe",
									Default = _F,
									Callback = function(v)
										S.AutoHallowScythe = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Dough_King_Hop", {
									Text = "Auto Farm Dough King + Hop",
									Description = "Finds Dough King across servers",
									Default = _F,
									Callback = function(v)
										S.AutoDoughKingHop = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Elite_Hop", {
									Text = "Auto Farm Elite + Hop",
									Description = "Hunts elites, hops when none are up",
									Default = _F,
									Callback = function(v)
										S.AutoEliteHop = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Summon_Tyrant", {
									Text = "Auto Summon Tyrant of the Skies",
									Description = "Farms Tiki mobs to summon Tyrant of the Skies",
									Default = _F,
									Callback = function(v)
										S.AutoSummonTyrant = v
									end,
								})
								aS(aW, "Auto_Farm_Candy", {
									Text = "Auto Farm Candy",
									Description = "Farms Candy Island event mobs",
									Default = _F,
									Callback = function(v)
										S.AutoCandy = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Stop_When_Chalice", {
									Text = "Stop At Chalice / Fist",
									Description = "Stops chest farming when you get a Chalice or Fist of Darkness",
									Default = _T,
									Callback = function(v)
										S.StopWhenChalice = v
										aP.SyncLegacyGlobals()
									end,
								})
							end
						end
						if ar.TabQ then
							local aV = aR("Auto_Pole_V2")
								or aR("Auto_Yama_CDK")
								or aR("Auto_Tushita_CDK")
								or aR("Auto_Citizen_Quest")
								or aR("Auto_Skull_Guitar_Mats")
							if aV then
								local aW = ar.TabQ:AddGroupbox("CDK, Skull Guitar & Extended Quests", "scroll")
								aQ.CDK = aW:AddLabel("Quest Numbers : Ready")
								aQ.SkullGuitar = aW:AddLabel("Quest Number : No Quest!!")
								aS(aW, "Auto_Tushita_CDK", {
									Text = "Auto Tushita CDK",
									Description = "Does the Tushita side of CDK",
									Default = _F,
									Callback = function(v)
										S.AutoTushitaCDK = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Yama_CDK", {
									Text = "Auto Yama CDK",
									Description = "Does the Yama side of CDK",
									Default = _F,
									Callback = function(v)
										S.AutoYamaCDK = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_CDK_Final", {
									Text = "Auto CDK Final Trial",
									Description = "Completes the final Cursed Skeleton Boss trial",
									Default = _F,
									Callback = function(v)
										S.AutoCDKFinal = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Skull_Guitar_Mats", {
									Text = "Auto Skull Guitar Materials",
									Description = "Farms what the Skull Guitar needs (Bones, Ectoplasm, Dark Fragment)",
									Default = _F,
									Callback = function(v)
										S.AutoSkullGuitarMats = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Rengoku_Key", {
									Text = "Auto Rengoku Key",
									Description = "Gets the Hidden Key for Rengoku",
									Default = _F,
									Callback = function(v)
										S.AutoRengokuKey = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Pole_V2", {
									Text = "Auto Pole V2 (Beta)",
									Description = "Upgrades Pole to V2",
									Default = _F,
									Callback = function(v)
										S.AutoPoleV2 = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Citizen_Quest", {
									Text = "Auto Citizen Quest",
									Description = "Does the Citizen's quest",
									Default = _F,
									Callback = function(v)
										S.AutoCitizenQuest = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Unlock_Don_Swan", {
									Text = "Auto Unlock Don Swan",
									Description = "Unlocks Don Swan's room",
									Default = _F,
									Callback = function(v)
										S.AutoUnlockDonSwan = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Dark_Blade_V3", {
									Text = "Auto Dark Blade V3",
									Description = "Upgrades Dark Blade to V3",
									Default = _F,
									Callback = function(v)
										S.AutoDarkBladeV3 = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Dragon_Trident", {
									Text = "Auto Dragon Trident",
									Description = "Gets the Dragon Trident",
									Default = _F,
									Callback = function(v)
										S.AutoDragonTrident = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Black_Spikey", {
									Text = "Auto Black Spikey Coat",
									Description = "Gets the Black Spikey Coat",
									Default = _F,
									Callback = function(v)
										S.AutoBlackSpikey = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Bisento_V2", {
									Text = "Auto Bisento V2",
									Description = "Upgrades Bisento via Greybeard",
									Default = _F,
									Callback = function(v)
										S.AutoBisentoV2 = v
										aP.SyncLegacyGlobals()
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Marine_Coat", {
									Text = "Auto Marine Coat",
									Description = "Farms Vice Admiral for Marine Coat",
									Default = _F,
									Callback = function(v)
										S.AutoMarineCoat = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Accept_Rainbow_Faster", {
									Text = "Accept Rainbow Quest Faster",
									Description = "Takes Rainbow Haki quests faster",
									Default = _F,
									Callback = function(v)
										S.AcceptRainbowFaster = v
									end,
								})
								aS(aW, "Auto_Quest_Sea_2", {
									Text = "Auto Quest Sea 2",
									Description = "Does the quest that unlocks Sea 2",
									Default = _F,
									Callback = function(v)
										S.AutoQuestSea2 = v
										if not v then
											BF.StopTween()
										end
									end,
								})
								aS(aW, "Auto_Quest_Sea_3", {
									Text = "Auto Quest Sea 3",
									Description = "Does the quest that unlocks Sea 3",
									Default = _F,
									Callback = function(v)
										S.AutoQuestSea3 = v
										if not v then
											BF.StopTween()
										end
									end,
								})
							end
						end
					end
					do
						local aR = 0
						local aS = 0
						local function aT()
							if not S.Alive or S.Unloaded then
								return
							end
							local aU = os.clock()
							if aU - aS >= 1.2 then
								aS = aU
								if aQ.CDK and (S.AutoCDK or S.AutoTushitaCDK or S.AutoYamaCDK or S.AutoCDKFinal) then
									_pc(function()
										aQ.CDK:SetText(aO.GetCDKStatusText())
									end)
								end
								if aQ.SkullGuitar and (S.AutoSkullGuitar or S.AutoSkullGuitarMats) then
									_pc(function()
										aQ.SkullGuitar:SetText(aO.GetSkullGuitarStatusText())
									end)
								end
							end
							if aU - aR < 0.14 then
								return
							end
							aR = aU
							aP.SyncLegacyGlobals()
							aP.ClearSkillLockedNotifications()
							if S.AutoFarmIsland then
								aO.StepIslandFarm()
							elseif S.AutoKillMob then
								aO.StepMobFarm()
							elseif S.AutoMasteryFruit then
								aO.StepMasteryFarm("Blox Fruit")
							elseif S.AutoMasteryGun then
								aO.StepMasteryFarm("Gun")
							elseif S.AutoMasteryAllSword then
								aO.StepMasteryFarm("Sword")
							end
							if S.AutoHallowScythe then
								aO.StepHollowScythe()
							elseif S.AutoDoughKingHop then
								aO.StepCakeFarm()
							elseif S.AutoEliteHop then
								aO.StepEliteHunter()
							elseif S.AutoCandy then
								aO.StepCandyFarm()
							end
							if S.AutoTushitaCDK then
								aO.StepCDKTushita()
							elseif S.AutoYamaCDK then
								aO.StepCDKYama()
							elseif S.AutoCDKFinal then
								aO.StepCDKFinal()
							elseif S.AutoSkullGuitarMats then
								aO.StepSkullGuitarMats()
							elseif S.AutoRengokuKey then
								aO.StepRengoku()
							end
							local aV = S.AutoPoleV2
								or S.AutoCitizenQuest
								or S.AutoUnlockDonSwan
								or S.AutoDarkBladeV3
								or S.AutoDragonTrident
								or S.AutoBlackSpikey
								or S.AutoBisentoV2
								or S.AutoMarineCoat
								or S.AutoQuestSea2
								or S.AutoQuestSea3
								or S.AutoObservationV2
							if aV then
								aO.StepSwordQuests()
							end
						end
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "Module02_LevelBossSea3Ext",
								fn = function()
									ay("Module02_Step", aT)
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								S.AutoFarm = _F
								S.AutoFarmNear = _F
								S.AutoFarmMob = _F
								S.AutoFarmIsland = _F
								S.AutoKillMob = _F
								S.AutoFarmBoss = _F
								S.AutoFarmAllBoss = _F
								S.AutoFarmMaterial = _F
								S.AutoFarmMastery = _F
								S.AutoMasteryFruit = _F
								S.AutoMasteryGun = _F
								S.AutoMasteryAllSword = _F
								S.AutoHallowScythe = _F
								S.AutoDoughKingHop = _F
								S.AutoEliteHop = _F
								S.AutoCandy = _F
								S.AutoTushitaCDK = _F
								S.AutoYamaCDK = _F
								S.AutoCDKFinal = _F
								S.AutoSkullGuitarMats = _F
								S.AutoRengokuKey = _F
								S.AutoPoleV2 = _F
								S.AutoCitizenQuest = _F
								S.AutoUnlockDonSwan = _F
								S.AutoDarkBladeV3 = _F
								S.AutoDragonTrident = _F
								S.AutoBlackSpikey = _F
								S.AutoBisentoV2 = _F
								S.AutoMarineCoat = _F
								S.AutoQuestSea2 = _F
								S.AutoQuestSea3 = _F
								aP.SyncLegacyGlobals()
								_pc(BF.StopTween)
							end)
						end
					end
				end
			end)()
			if type(ao) == "function" then
				ao(an)
			end
		end
		do
			local ao = (function()
				return function(ap)
					assert(type(ap) == "table", "03_sea_events_mirage_trials_raids: ctx table expected")
					local S = ap.S
					local aq = ap.Net
					local BF = ap.BF
					local ar = ap.Data
					local as = ap.Workers
					local at = ap.Tabs
					local au = ap.Library
					local av = ap.Exec or {}
					local aw = ap.Players or game:GetService("Players")
					local ax = ap.Workspace or game:GetService("Workspace")
					local ay = ap.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local az = ap.RunService or game:GetService("RunService")
					local aA = ap.TweenService or game:GetService("TweenService")
					local aB = ap.UserInputService or game:GetService("UserInputService")
					local aC = ap.Lighting or game:GetService("Lighting")
					local aD = ap.VirtualUser or game:GetService("VirtualUser")
					local aE = ap.LocalPlayer or aw.LocalPlayer
					local aF = ap.invokeCommF
					local aG = ap.fireCommE
					local aH = ap.safeInvoke
					local aI = ap.safeFire
					local aJ = ap.safeFireCD
					local aK = ap.safeFirePP
					local aL = ap.safeFireTI
					local aM = ap.safeCall
					local aN = ap.addConn
					local aO = ap.getFlag
					local aP, aQ = _pc(game.GetService, game, "VirtualInputManager")
					if not aP then
						aQ = nil
					end
					local aR, aS = _pc(game.GetService, game, "CoreGui")
					if not aR then
						aS = nil
					end
					do
						local aT = {
							SelectedBoat = "Guardian",
							AutoBuyBoat = _F,
							AutoSail = _F,
							SailDangerLevel = 5,
							BoatSpeed = 350,
							BoostBoat = _F,
							AutoPressW = _F,
							NoClipShip = _F,
							AutoDriveHydra = _F,
							AutoSeaBeast = _F,
							AutoTerrorShark = _F,
							AutoPiranha = _F,
							AutoShark = _F,
							AutoFishBoat = _F,
							AutoPirateBrigade = _F,
							AutoPirateGrandBrigade = _F,
							AutoHauntedCrew = _F,
							AutoFishCrew = _F,
							AutoFrozenDimension = _F,
							AutoLeviathan = _F,
							AutoKitsuneIsland = _F,
							AutoCollectEmber = _F,
							AutoTradeEmber = _F,
							AutoFindMirage = _F,
							AutoTeleportMirage = _F,
							AutoMirageHighest = _F,
							AutoMirageGear = _F,
							AutoMirageChest = _F,
							AutoLookMoon = _F,
							AutoPullLever = _F,
							AutoAdvFruitDealer = _F,
							AutoRaceV2 = _F,
							AutoV3 = _F,
							AutoRaceV3 = _F,
							AutoV4 = _F,
							AutoCompleteTrials = _F,
							AutoKillTrialPlayers = _F,
							AutoTrainRaceV4 = _F,
							AutoCraftVolcanic = _F,
							AutoFindPrehistoric = _F,
							AutoStartPrehistoric = _F,
							PrehisSkills = _T,
							AutoCollectDragonEggs = _F,
							AutoCollectDinoBones = _F,
							AutoResetVolcano = _F,
							AutoDojoTrainer = _F,
							AutoDojoBlaze = _F,
							AutoDragonHunter = _F,
							AutoTrainDracoV4 = _F,
							AutoUpgradeTalonUzoth = _F,
							SelectChip = "Flame",
							AutoBuyChipBeli = _F,
							AutoBuyChipFruit = _F,
							AutoStartRaid = _F,
							AutoRaidNextIsland = _T,
							AutoRaidKillAura = _F,
							AutoAwakener = _F,
							AutoBuyOrderChip = _F,
							AutoStartLawRaid = _F,
							AutoFarmDungeon = _F,
							DungeonTeleportFloors = _T,
							AutoFactoryRaid = _F,
							AutoPirateRaid = _F,
						}
						for k, v in _pr(aT) do
							if S[k] == nil then
								S[k] = v
							end
						end
					end
					local M = {
						SeaRaidsExt = {},
						ModifiedSeats = {},
						ModifiedShipParts = {},
						ModifiedMirageParts = {},
						HeldKeys = {},
						LastSkillUse = 0,
						LastSpyPoll = 0,
						LastSpyText = "Ready",
						LastDockCheck = 0,
						LastChipBuy = 0,
						LastAwakenCheck = 0,
						LastDragonHunter = 0,
						LastDojoTurnin = 0,
						LastLeverInvoke = 0,
						LastRaceBuy = 0,
						LastVolcanoReset = 0,
						LastLavaScrub = 0,
						LastMirageNotify = 0,
						LastRaidButtonFire = 0,
						PatrolAngle = 0,
						CurrentDungeonFloor = 0,
						Unloaded = _F,
					}
					local aT = {}
					do
						local function aU(aV)
							if aq and type(aq.get) == "function" then
								return aq.get(aV)
							end
							local aW = ay:FindFirstChild("Modules")
							local aX = aW and aW:FindFirstChild("Net")
							return aX and aX:FindFirstChild(aV) or nil
						end
						aT.getNetChild = aU
						function aT.flagOrState(aV, aW)
							local sv = S[aV]
							if sv ~= nil and sv ~= _F then
								return sv
							end
							if aW and type(aO) == "function" then
								local fv = aO(aW, nil)
								if fv ~= nil and fv ~= _F then
									return fv
								end
							end
							return _F
						end
						function aT.getCharSafe()
							if not aE then
								return nil, nil, nil
							end
							local ch = aE.Character
							if not ch or not ch.Parent then
								return nil, nil, nil
							end
							local aV = ch:FindFirstChild("HumanoidRootPart")
							local aW = ch:FindFirstChildOfClass("Humanoid")
							if not aV or not aW or aW.Health <= 0 then
								return ch, aV, aW, _F
							end
							return ch, aV, aW, _T
						end
						function aT.getWorldLocations()
							local wo = ax:FindFirstChild("_WorldOrigin")
							return wo and wo:FindFirstChild("Locations") or nil
						end
						function aT.getMapFolder()
							return ax:FindFirstChild("Map")
						end
						function aT.getEnemiesFolder()
							return ax:FindFirstChild("Enemies")
						end
						function aT.getBoatsFolder()
							return ax:FindFirstChild("Boats")
						end
						function aT.getSeaBeastsFolder()
							return ax:FindFirstChild("SeaBeasts")
						end
						function aT.getPlayerGuiSafe()
							if not aE then
								return nil
							end
							return aE:FindFirstChildOfClass("PlayerGui") or aE:FindFirstChild("PlayerGui")
						end
						function aT.getBackpackSafe()
							if not aE then
								return nil
							end
							return aE:FindFirstChildOfClass("Backpack") or aE:FindFirstChild("Backpack")
						end
						function aT.hasTool(aV)
							if not aV or aV == "" then
								return _F
							end
							if BF and type(BF.GetBP) == "function" and BF.GetBP(aV) then
								return BF.GetBP(aV)
							end
							local ch = aE and aE.Character
							if ch then
								local t = ch:FindFirstChild(aV)
								if t and t:IsA("Tool") then
									return t
								end
							end
							local bp = aT.getBackpackSafe()
							if bp then
								local t = bp:FindFirstChild(aV)
								if t and t:IsA("Tool") then
									return t
								end
							end
							return nil
						end
						function aT.getToolByTooltip(aV)
							local ch = aE and aE.Character
							local bp = aT.getBackpackSafe()
							for _, aW in _ip({ ch, bp }) do
								if aW then
									for _, aX in _ip(aW:GetChildren()) do
										if aX:IsA("Tool") and aX.ToolTip == aV then
											return aX
										end
									end
								end
							end
							return nil
						end
						function aT.equipToolInstance(aV)
							if not aV or not aV.Parent then
								return _F
							end
							local ch, _, aW, aX = aT.getCharSafe()
							if not aX or not aW or not ch then
								return _F
							end
							if aV.Parent == ch then
								return _T
							end
							_pc(function()
								aW:EquipTool(aV)
							end)
							return aV.Parent == ch
						end
						function aT.getNotificationText()
							local aV = aT.getPlayerGuiSafe()
							if not aV then
								return ""
							end
							local aW = aV:FindFirstChild("Notifications")
							if not aW then
								return ""
							end
							local aX = {}
							for _, aY in _ip(aW:GetDescendants()) do
								if aY:IsA("TextLabel") and type(aY.Text) == "string" and aY.Text ~= "" then
									_tin(aX, aY.Text)
								end
							end
							return _tcc(aX, "\n")
						end
						function aT.sendKey(aV, aW)
							if not aQ then
								return _F
							end
							local ok = _pc(function()
								aQ:SendKeyEvent(aW, aV, _F, game)
							end)
							local aX = _tf(aV) == "EnumItem" and aV.Name or _ts(aV)
							M.HeldKeys[aX] = aW and _T or nil
							return ok
						end
						function aT.tapKey(aV, aW)
							if not aQ then
								return _F
							end
							local ok = aT.sendKey(aV, _T)
							if ok then
								_tkd(aW or 0.05, function()
									aT.sendKey(aV, _F)
								end)
							end
							return ok
						end
						function aT.releaseAllHeldKeys()
							if not aQ then
								table.clear(M.HeldKeys)
								return
							end
							for aV, aW in _pr(M.HeldKeys) do
								if aW then
									_pc(function()
										local kc = Enum.KeyCode[aV]
										if kc then
											aQ:SendKeyEvent(_F, kc, _F, game)
										end
									end)
								end
							end
							table.clear(M.HeldKeys)
						end
						function aT.getWaterPlaneY()
							local aV = aT.getMapFolder()
							local wp = aV and aV:FindFirstChild("WaterBase-Plane")
							if wp and wp:IsA("BasePart") then
								return wp.Position.Y, wp
							end
							return 0, nil
						end
						function aT.setWalkWaterSize(aV)
							local _, wp = aT.getWaterPlaneY()
							if wp then
								_pc(function()
									wp.Size = aV and _vn(1000, 112, 1000) or _vn(1000, 80, 1000)
								end)
							end
						end
						function aT.getModelCFrame(aV)
							if not aV then
								return nil
							end
							if _tf(aV) == "CFrame" then
								return aV
							end
							if _tf(aV) == "Vector3" then
								return _cf(aV)
							end
							if aV:IsA("BasePart") then
								return aV.CFrame
							end
							if aV:IsA("Model") then
								local ok, cf = _pc(function()
									if aV.PrimaryPart then
										return aV.PrimaryPart.CFrame
									end
									local aW = aV:FindFirstChild("HumanoidRootPart")
									if aW and aW:IsA("BasePart") then
										return aW.CFrame
									end
									return aV:GetPivot()
								end)
								if ok and cf then
									return cf
								end
								local bp = aV:FindFirstChildWhichIsA("BasePart", _T)
								if bp then
									return bp.CFrame
								end
							end
							if BF and type(BF.ConvertCFrame) == "function" then
								local ok, cf = _pc(BF.ConvertCFrame, aV)
								if ok and cf then
									return cf
								end
							end
							return nil
						end
						function aT.tweenTo(aV, aW)
							if not aV then
								return _F
							end
							if BF and type(BF.TweenTo) == "function" then
								return BF.TweenTo(aV, aW)
							end
							local _, aX, _, aY = aT.getCharSafe()
							if not aY or not aX then
								return _F
							end
							aX.CFrame = aV
							return _T
						end
						function aT.firePrompt(pp, aV)
							if not pp or not pp:IsA("ProximityPrompt") then
								return _F
							end
							if type(aK) == "function" then
								return aK(pp, aV or 0)
							end
							if type(fireproximityprompt) == "function" then
								return _pc(fireproximityprompt, pp, aV or 0)
							end
							return _F
						end
						function aT.fireClick(cd)
							if not cd or not cd:IsA("ClickDetector") then
								return _F
							end
							if type(aJ) == "function" then
								return aJ(cd)
							end
							if type(fireclickdetector) == "function" then
								return _pc(fireclickdetector, cd)
							end
							return _F
						end
						function aT.fireTouchPart(aV)
							if not aV or not aV:IsA("BasePart") then
								return _F
							end
							local _, aW, _, aX = aT.getCharSafe()
							if not aX or not aW then
								return _F
							end
							if type(aL) == "function" then
								aL(aW, aV, 0)
								return _T
							end
							if type(firetouchinterest) == "function" then
								_pc(firetouchinterest, aW, aV, 0)
								_pc(firetouchinterest, aW, aV, 1)
								return _T
							end
							return _F
						end
						function aT.castMultiLoadoutSkills(aV)
							local aW = os.clock()
							if aW - M.LastSkillUse < 0.25 then
								return
							end
							M.LastSkillUse = aW
							local aX = aV
								or {
									{ tooltip = "Melee", keys = { "Z", "X", "C" } },
									{ tooltip = "Sword", keys = { "Z", "X" } },
									{ tooltip = "Blox Fruit", keys = { "Z", "X", "C" } },
									{ tooltip = "Gun", keys = { "Z", "X" } },
								}
							for _, aY in _ip(aX) do
								local aZ = aT.getToolByTooltip(aY.tooltip)
								if aZ and aT.equipToolInstance(aZ) then
									if BF and type(BF.Useskills) == "function" then
										BF.Useskills(aY.keys)
									else
										for _, a0 in _ip(aY.keys) do
											local kc = Enum.KeyCode[a0]
											if kc then
												aT.tapKey(kc, 0.05)
											end
										end
									end
								end
							end
						end
						function aT.engageMob(aV, aW)
							if not aV or not aV.Parent then
								return _F
							end
							if BF and type(BF.IsAlive) == "function" and not BF.IsAlive(aV) then
								return _F
							end
							local aX = aV:FindFirstChild("HumanoidRootPart") or aV:FindFirstChildWhichIsA("BasePart")
							if not aX then
								return _F
							end
							if BF and type(BF.EquipWeapon) == "function" then
								BF.EquipWeapon()
							end
							if BF and type(BF.EnableHaki) == "function" then
								BF.EnableHaki()
							end
							if aW then
								aT.tweenTo(aX.CFrame * _cf(0, aW, 0))
							elseif BF and type(BF.HoldOrbit) == "function" then
								BF.HoldOrbit(aV)
							else
								aT.tweenTo(aX.CFrame * _cf(0, 26, 0))
							end
							if BF and type(BF.DoFastAttack) == "function" then
								BF.DoFastAttack(_T)
							end
							return _T
						end
						function aT.detectCurrentSea()
							if S.Sea and (S.Sea == 1 or S.Sea == 2 or S.Sea == 3) then
								return S.Sea
							end
							local aV = game.PlaceId
							if aV == 2753915549 then
								return 1
							end
							if aV == 4442272183 then
								return 2
							end
							if aV == 7449423635 then
								return 3
							end
							local aW = aT.getMapFolder()
							if aW then
								if
									aW:FindFirstChild("Turtle")
									or aW:FindFirstChild("Port")
									or aW:FindFirstChild("Tiki Outpost")
								then
									return 3
								end
								if aW:FindFirstChild("Dressrosa") or aW:FindFirstChild("CircleIsland") then
									return 2
								end
							end
							return 1
						end
					end
					local aU = {}
					do
						local aV = _cf(-16927.451171875, 9.0863618850708, 433.8642883300781)
						local aW = _cf(-356.5, 73.0, 297.2)
						local aX = _cf(5433, 35, 290)
						local aY = _cf(5433, 150, 290)
						local aZ = {
							[1] = _cf(-21998.0, 28.0, -682.0),
							[2] = _cf(-26779.0, 28.0, -1089.0),
							[3] = _cf(-30512.0, 28.0, -1680.0),
							[4] = _cf(-34480.0, 28.0, -2420.0),
							[5] = _cf(-38640.0, 28.0, -3290.0),
							[6] = _cf(-42865.0, 28.0, -4240.0),
						}
						function aU.FindPlayerBoat()
							local a0 = aT.getBoatsFolder()
							if not a0 or not aE then
								return nil
							end
							local a1 = _ts(aE.Name)
							for _, a2 in _ip(a0:GetChildren()) do
								if a2 and a2.Parent then
									local a3 = a2:FindFirstChild("Owner")
									if a3 and _ts(a3.Value) == a1 then
										return a2
									end
								end
							end
							return nil
						end
						function aU.GetVehicleSeat(a0)
							if not a0 then
								return nil
							end
							local a1 = a0:FindFirstChild("VehicleSeat")
							if a1 and a1:IsA("VehicleSeat") then
								return a1
							end
							return a0:FindFirstChildWhichIsA("VehicleSeat", _T)
						end
						function aU.IsPlayerSeatedInBoat(a0)
							local _, _, a1, a2 = aT.getCharSafe()
							if not a2 or not a1 or not a1.Sit then
								return _F
							end
							local sp = a1.SeatPart
							if not sp then
								return _F
							end
							if a0 then
								return sp:IsDescendantOf(a0)
							end
							local a3 = aT.getBoatsFolder()
							return a3 ~= nil and sp:IsDescendantOf(a3)
						end
						function aU.IsAnySailModeActive()
							return aT.flagOrState("AutoSail", "Auto_Sail_Sea")
								or aT.flagOrState("AutoDriveHydra", "Auto_Drive_Hydra")
								or aT.flagOrState("AutoFindMirage", "Auto_Find_Mirage")
								or aT.flagOrState("AutoKitsuneIsland", "Auto_Find_Kitsune")
								or aT.flagOrState("AutoFindPrehistoric", "Auto_Find_Prehistoric_Island")
								or aT.flagOrState("AutoFrozenDimension", "Auto_Frozen_Dimension")
								or aT.flagOrState("AutoLeviathan", "Auto_Leviathan")
						end
						function aU.ApplySeatSpeed(a0)
							if not a0 then
								return
							end
							local a1 = aU.GetVehicleSeat(a0)
							if not a1 then
								return
							end
							local a2 = aT.flagOrState("BoostBoat", "Boost_Boat") or aU.IsAnySailModeActive()
							local a3 = _tn(aO("BoatSpeed", nil) or S.BoatSpeed) or 350
							a3 = _mc(a3, 50, 800)
							if a2 then
								if not M.ModifiedSeats[a1] then
									M.ModifiedSeats[a1] = { MaxSpeed = a1.MaxSpeed, TurnSpeed = a1.TurnSpeed }
								end
								_pc(function()
									a1.MaxSpeed = a3
									a1.TurnSpeed = 5
									a1.HeadsUpDisplay = _T
								end)
							elseif M.ModifiedSeats[a1] then
								local a4 = M.ModifiedSeats[a1]
								M.ModifiedSeats[a1] = nil
								_pc(function()
									a1.MaxSpeed = a4.MaxSpeed
									a1.TurnSpeed = a4.TurnSpeed
								end)
							end
						end
						function aU.RestoreAllSeats()
							for a0, a1 in _pr(M.ModifiedSeats) do
								if a0 and a0.Parent then
									_pc(function()
										a0.MaxSpeed = a1.MaxSpeed
										a0.TurnSpeed = a1.TurnSpeed
									end)
								end
							end
							table.clear(M.ModifiedSeats)
						end
						function aU.SetShipNoClip(a0, a1)
							if not a0 then
								return
							end
							if a1 then
								for _, a2 in _ip(a0:GetDescendants()) do
									if a2:IsA("BasePart") and not a2:IsA("VehicleSeat") and not a2:IsA("Seat") then
										if M.ModifiedShipParts[a2] == nil then
											M.ModifiedShipParts[a2] = a2.CanCollide
										end
										if a2.CanCollide then
											_pc(function()
												a2.CanCollide = _F
											end)
										end
									end
								end
							else
								for a2, a3 in _pr(M.ModifiedShipParts) do
									if a2 and a2.Parent and (not a0 or a2:IsDescendantOf(a0)) then
										_pc(function()
											a2.CanCollide = a3
										end)
										M.ModifiedShipParts[a2] = nil
									end
								end
							end
						end
						function aU.RestoreAllShipParts()
							for a0, a1 in _pr(M.ModifiedShipParts) do
								if a0 and a0.Parent then
									_pc(function()
										a0.CanCollide = a1
									end)
								end
							end
							table.clear(M.ModifiedShipParts)
						end
						function aU.BuyPlayerBoat(a0)
							local a1 = aU.FindPlayerBoat()
							if a1 then
								return a1
							end
							local a2 = aT.detectCurrentSea()
							local a3 = a2 == 2 and aW or aV
							local a4 = BF and BF.GetDistance and BF.GetDistance(a3) or 999
							if a4 > 18 then
								aT.tweenTo(a3)
								return nil
							end
							local a5 = _ts(a0 or aO("SelectedBoat", nil) or S.SelectedBoat or "Guardian")
							local a6 = os.clock()
							if a6 - M.LastDockCheck < 1.0 then
								return nil
							end
							M.LastDockCheck = a6
							aF("BuyBoat", a5)
							return aU.FindPlayerBoat()
						end
						function aU.BoardBoat(a0)
							if not a0 then
								return _F
							end
							if aU.IsPlayerSeatedInBoat(a0) then
								return _T
							end
							local a1 = aU.GetVehicleSeat(a0)
							if not a1 then
								return _F
							end
							aT.tweenTo(a1.CFrame * _cf(0, 3, 0))
							return aU.IsPlayerSeatedInBoat(a0)
						end
						function aU.AreSeaThreatsActive()
							local a0 = aT.getSeaBeastsFolder()
							if aT.flagOrState("AutoSeaBeast", "Auto_Sea_Beast") and a0 then
								for _, b in _ip(a0:GetChildren()) do
									local h = b:FindFirstChildOfClass("Humanoid")
									local hp = b:FindFirstChild("Health")
									if
										(h and h.Health > 0)
										or (hp and hp:IsA("NumberValue") and hp.Value > 0)
										or b:FindFirstChildWhichIsA("BasePart")
									then
										return _T, "SeaBeast"
									end
								end
							end
							local a1 = aT.getEnemiesFolder()
							if a1 then
								local a2 = {}
								if aT.flagOrState("AutoTerrorShark", "Auto_Terror_Shark") then
									_tin(a2, "Terrorshark")
								end
								if aT.flagOrState("AutoPiranha", "Auto_Piranha") then
									_tin(a2, "Piranha")
								end
								if aT.flagOrState("AutoShark", "Auto_Shark") then
									_tin(a2, "Shark")
								end
								if aT.flagOrState("AutoHauntedCrew", "Auto_Haunted_Crew") then
									_tin(a2, "Haunted Crew Member")
								end
								if aT.flagOrState("AutoFishCrew", "Auto_Fish_Crew") then
									_tin(a2, "Fish Crew Member")
								end
								if aT.flagOrState("AutoLeviathan", "Auto_Leviathan") then
									_tin(a2, "Leviathan")
								end
								if #a2 > 0 and BF and type(BF.GetConnectionEnemies) == "function" then
									local a3 = BF.GetConnectionEnemies(a2)
									if a3 then
										return _T, a3.Name
									end
								end
							end
							local a2 = aT.getBoatsFolder()
							if a2 then
								local a3 = {}
								if aT.flagOrState("AutoFishBoat", "Auto_Fish_Boat") then
									_tin(a3, "FishBoat")
								end
								if aT.flagOrState("AutoPirateBrigade", "Auto_Pirate_Brigade") then
									_tin(a3, "PirateBrigade")
								end
								if
									aT.flagOrState("AutoPirateGrandBrigade", "Auto_Pirate_Grand_Brigade")
									or aT.flagOrState("AutoPirateGrandBrigade", "Auto_Attack_PirateGrandBrigade")
								then
									_tin(a3, "PirateGrandBrigade")
								end
								for _, hn in _ip(a3) do
									local hb = a2:FindFirstChild(hn)
									if hb and hb:FindFirstChildWhichIsA("BasePart") then
										return _T, hn
									end
								end
							end
							return _F, nil
						end
						function aU.DriveBoatToCFrame(a0, a1, a2)
							if not a0 or not a1 then
								return _F
							end
							local a3 = aU.GetVehicleSeat(a0)
							if not a3 then
								return _F
							end
							if not aU.IsPlayerSeatedInBoat(a0) then
								aU.BoardBoat(a0)
								return _F
							end
							aU.SetShipNoClip(a0, _T)
							aU.ApplySeatSpeed(a0)
							local a4 = _tn(a2 or aO("BoatSpeed", nil) or S.BoatSpeed) or 350
							local a5 = (a3.Position - a1.Position).Magnitude
							if a5 < 25 then
								return _T
							end
							local a6 = _mc(a5 / _mx(a4, 60), 0.08, 6.0)
							local a7 = _cf(a1.Position, a1.Position + (a1.Position - a3.Position).Unit)
							_pc(function()
								local tw = aA:Create(a3, _tw(a6, Enum.EasingStyle.Linear), { CFrame = a7 })
								tw:Play()
							end)
							return _F
						end
						function aU.GetDangerWaypoint(a0)
							local a1 = _mc(_tn(a0) or 5, 1, 6)
							local a2 = aZ[a1] or aZ[5]
							M.PatrolAngle = (M.PatrolAngle + 0.08) % (math.pi * 2)
							local a3 = 650
							local a4 = _vn(math.cos(M.PatrolAngle) * a3, 0, math.sin(M.PatrolAngle) * a3)
							return a2 + a4
						end
						function aU.StepPressW()
							local a0 = aT.flagOrState("AutoPressW", "AutoPressW")
							if a0 and aU.IsPlayerSeatedInBoat(nil) then
								aT.sendKey(Enum.KeyCode.W, _T)
							elseif M.HeldKeys["W"] then
								aT.sendKey(Enum.KeyCode.W, _F)
							end
						end
						function aU.StepBoatMaintenance(a0)
							if not a0 then
								if next(M.ModifiedShipParts) ~= nil then
									aU.RestoreAllShipParts()
								end
								return
							end
							aU.ApplySeatSpeed(a0)
							local a1 = aT.flagOrState("NoClipShip", "No_Clip_Ship") or aU.IsAnySailModeActive()
							aU.SetShipNoClip(a0, a1)
						end
						function aU.StepDriveHydra(a0)
							if not aT.flagOrState("AutoDriveHydra", "Auto_Drive_Hydra") then
								return _F
							end
							if not a0 then
								a0 = aU.BuyPlayerBoat()
							end
							if not a0 then
								return _T
							end
							local a1 = aU.AreSeaThreatsActive()
							local a2 = a1 and aY or aX
							aU.DriveBoatToCFrame(a0, a2)
							return _T
						end
						function aU.StepSailPatrol(a0)
							if not aT.flagOrState("AutoSail", "Auto_Sail_Sea") then
								return _F
							end
							if aU.AreSeaThreatsActive() then
								return _F
							end
							if not a0 then
								a0 = aU.BuyPlayerBoat()
							end
							if not a0 then
								return _T
							end
							local a1 = _tn(aO("Danger Level", nil) or S.SailDangerLevel) or 5
							local a2 = aU.GetDangerWaypoint(a1)
							aU.DriveBoatToCFrame(a0, a2)
							return _T
						end
					end
					local aV = {}
					do
						local aW = "Already Done!!"
						local aX = _cf(-16927.451171875, 9.0863618850708, 433.8642883300781)
						local aY = {
							SharkToothNecklace = "SharkToothNecklace",
							TerrorJaw = "TerrorJaw",
							SharkAnchor = "SharkAnchor",
							LeviathanCrown = "LeviathanCrown",
							LeviathanShield = "LeviathanShield",
							LeviathanBoat = "LeviathanBoat",
						}
						function aV.GetSpyLeviathanStatus()
							local aZ = os.clock()
							if aZ - M.LastSpyPoll >= 2.0 then
								M.LastSpyPoll = aZ
								local a0 = aF("InfoLeviathan", "1")
								local a1 = _ts(a0 or "")
								if a1 ~= "" then
									M.LastSpyText = a1
								end
							end
							return M.LastSpyText
						end
						function aV.BribeSpyIfNeeded()
							local aZ = aV.GetSpyLeviathanStatus()
							if aZ:find(aW, 1, _T) or aZ:lower():find("already", 1, _T) then
								return _T
							end
							aF("InfoLeviathan", "2")
							return _F
						end
						function aV.FindLiveSeaBeast()
							local aZ = aT.getSeaBeastsFolder()
							if not aZ then
								return nil
							end
							local _, a0 = aT.getCharSafe()
							local a1, a2 = nil, math.huge
							for _, a3 in _ip(aZ:GetChildren()) do
								if a3 and a3.Parent then
									local a4 = a3:FindFirstChildOfClass("Humanoid")
									local a5 = a3:FindFirstChild("Health")
									local a6 = (a4 and a4.Health > 0)
										or (a5 and a5:IsA("NumberValue") and a5.Value > 0)
										or (not a4 and not a5)
									if a6 then
										local a7 = a3:FindFirstChild("HumanoidRootPart")
											or a3:FindFirstChildWhichIsA("BasePart")
										if a7 then
											local d = a0 and (a0.Position - a7.Position).Magnitude or 0
											if d < a2 then
												a1, a2 = a3, d
											end
										end
									end
								end
							end
							return a1
						end
						function aV.AttackSeaBeast(aZ)
							if not aZ or not aZ.Parent then
								return _F
							end
							local a0 = aZ:FindFirstChild("HumanoidRootPart") or aZ:FindFirstChildWhichIsA("BasePart")
							if not a0 then
								return _F
							end
							local a1 = aT.getWaterPlaneY()
							local a2 = _mx(a1 + 200, a0.Position.Y + 45)
							local a3 = _cf(a0.Position.X, a2, a0.Position.Z)
							local _, a4, a5, a6 = aT.getCharSafe()
							if a6 and a5 and a5.Sit then
								a5.Sit = _F
							end
							if a4 then
								aT.tweenTo(a3)
							end
							if BF and type(BF.EnableHaki) == "function" then
								BF.EnableHaki()
							end
							aT.castMultiLoadoutSkills({
								{ tooltip = "Melee", keys = { "Z", "X", "C" } },
								{ tooltip = "Sword", keys = { "Z", "X" } },
								{ tooltip = "Blox Fruit", keys = { "Z", "X", "C" } },
								{ tooltip = "Gun", keys = { "Z", "X" } },
							})
							return _T
						end
						function aV.FindHostileBoat(aZ)
							local a0 = aT.getBoatsFolder()
							if not a0 then
								return nil, nil
							end
							local _, a1 = aT.getCharSafe()
							local a2, a3, a4 = nil, nil, math.huge
							for _, a5 in _ip(aZ) do
								for _, a6 in _ip(a0:GetChildren()) do
									if a6.Name == a5 then
										local a7 = a6:FindFirstChild("Engine") or a6:FindFirstChildWhichIsA("BasePart")
										local a8 = a6:FindFirstChild("Owner")
										if a7 and (not a8 or _ts(a8.Value) ~= _ts(aE and aE.Name)) then
											local d = a1 and (a1.Position - a7.Position).Magnitude or 0
											if d < a4 then
												a2, a3, a4 = a6, a5, d
											end
										end
									end
								end
							end
							return a2, a3
						end
						function aV.AttackHostileBoat(aZ, a0)
							if not aZ or not aZ.Parent then
								return _F
							end
							local a1 = aZ:FindFirstChild("Engine") or aZ:FindFirstChildWhichIsA("BasePart")
							if not a1 then
								return _F
							end
							local a2
							if a0 == "FishBoat" then
								a2 = a1.CFrame * _cf(0, -50, -25)
							elseif a0 == "PirateBrigade" then
								a2 = a1.CFrame * _cf(0, -30, -10)
							elseif a0 == "PirateGrandBrigade" then
								a2 = a1.CFrame * _cf(0, -45, -50)
							else
								a2 = a1.CFrame * _cf(0, 35, 0)
							end
							local a3 = aT.getWaterPlaneY()
							if a2.Position.Y < a3 - 80 then
								a2 = _cf(a1.Position.X, _mx(a3 + 32, a1.Position.Y + 32), a1.Position.Z)
							end
							local _, _, a4, a5 = aT.getCharSafe()
							if a5 and a4 and a4.Sit then
								a4.Sit = _F
							end
							aT.tweenTo(a2)
							if BF and type(BF.EnableHaki) == "function" then
								BF.EnableHaki()
							end
							aT.castMultiLoadoutSkills({
								{ tooltip = "Blox Fruit", keys = { "Z", "X", "C" } },
								{ tooltip = "Sword", keys = { "Z", "X" } },
								{ tooltip = "Melee", keys = { "Z", "X", "C" } },
								{ tooltip = "Gun", keys = { "Z", "X" } },
							})
							return _T
						end
						function aV.StepSeaMobs()
							local aZ = aT.flagOrState("AutoTerrorShark", "Auto_Terror_Shark")
							local a0 = aT.flagOrState("AutoPiranha", "Auto_Piranha")
							local a1 = aT.flagOrState("AutoShark", "Auto_Shark")
							local a2 = aT.flagOrState("AutoHauntedCrew", "Auto_Haunted_Crew")
							local a3 = aT.flagOrState("AutoFishCrew", "Auto_Fish_Crew")
							local a4 = {}
							if aZ then
								_tin(a4, "Terrorshark")
							end
							if a0 then
								_tin(a4, "Piranha")
							end
							if a1 then
								_tin(a4, "Shark")
							end
							if a2 then
								_tin(a4, "Haunted Crew Member")
							end
							if a3 then
								_tin(a4, "Fish Crew Member")
							end
							if #a4 == 0 or not BF or type(BF.GetConnectionEnemies) ~= "function" then
								return _F
							end
							local a5 = BF.GetConnectionEnemies(a4)
							if not a5 then
								return _F
							end
							local _, _, a6, a7 = aT.getCharSafe()
							if a7 and a6 and a6.Sit then
								a6.Sit = _F
							end
							local a8 = 28
							if a5.Name == "Terrorshark" then
								a8 = 42
							elseif a5.Name == "Piranha" then
								a8 = 34
							end
							aT.engageMob(a5, a8)
							if a5.Name == "Terrorshark" then
								aT.castMultiLoadoutSkills({
									{ tooltip = "Melee", keys = { "Z", "X", "C" } },
									{ tooltip = "Blox Fruit", keys = { "Z", "X", "C" } },
								})
							end
							return _T
						end
						function aV.FindFrozenDimensionAndGate()
							local aZ = aT.getWorldLocations()
							local fd = aZ and aZ:FindFirstChild("Frozen Dimension")
							local a0 = aT.getMapFolder()
							local a1 = a0 and a0:FindFirstChild("LeviathanGate")
							return fd, a1
						end
						function aV.StepFrozenDimensionAndLeviathan()
							local aZ = aT.flagOrState("AutoFrozenDimension", "Auto_Frozen_Dimension")
							local a0 = aT.flagOrState("AutoLeviathan", "Auto_Leviathan")
							if not aZ and not a0 then
								return _F
							end
							local fd, a1 = aV.FindFrozenDimensionAndGate()
							local a2 = ax:FindFirstChild("Leviathan Heart", _T)
							if a2 and a2:IsA("BasePart") then
								local a3 = aU.FindPlayerBoat()
								if a3 and aU.IsPlayerSeatedInBoat(a3) then
									aU.DriveBoatToCFrame(a3, aX)
									return _T
								end
							end
							if a0 then
								local a3 = aT.getEnemiesFolder()
								local a4 = a3
									and (
										a3:FindFirstChild("Leviathan")
										or BF.GetConnectionEnemies({ "Leviathan", "Leviathan Segment" })
									)
								if a4 then
									local a5 = a4:FindFirstChild("HumanoidRootPart")
										or a4:FindFirstChildWhichIsA("BasePart")
									if a5 then
										local _, _, a6, a7 = aT.getCharSafe()
										if a7 and a6 and a6.Sit then
											a6.Sit = _F
										end
										local a8 = aT.getWaterPlaneY()
										local a9 = _mx(a8 + 140, a5.Position.Y + 55)
										aT.tweenTo(_cf(a5.Position.X, a9, a5.Position.Z))
										if BF and type(BF.EnableHaki) == "function" then
											BF.EnableHaki()
										end
										aT.castMultiLoadoutSkills()
										if BF and type(BF.DoFastAttack) == "function" then
											BF.DoFastAttack(_T)
										end
										return _T
									end
								end
							end
							if aZ then
								aV.BribeSpyIfNeeded()
								if a1 then
									local a3 = aT.getModelCFrame(a1)
									local a4 = a1:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if a4 then
										if a3 then
											aT.tweenTo(a3 * _cf(0, 6, 0))
										end
										aT.firePrompt(a4, 0)
									end
								end
								if fd then
									local a3 = aT.getModelCFrame(fd)
									if a3 then
										local a4 = aU.FindPlayerBoat()
										if a4 and aU.IsPlayerSeatedInBoat(a4) then
											aU.DriveBoatToCFrame(a4, a3 * _cf(0, 40, 0))
										else
											aT.tweenTo(a3 * _cf(0, 50, 0))
										end
										return _T
									end
								else
									local a3 = aU.FindPlayerBoat()
									if not a3 and aT.flagOrState("AutoBuyBoat", "Auto_Buy_Boat") then
										a3 = aU.BuyPlayerBoat()
									end
									if a3 then
										aU.DriveBoatToCFrame(a3, aU.GetDangerWaypoint(6))
										return _T
									end
								end
							end
							return _F
						end
						function aV.CraftItem(aZ)
							local a0 = aY[aZ] or aZ
							if not a0 then
								return nil
							end
							aF("CraftItem", "Check", a0)
							return aF("CraftItem", "Craft", a0)
						end
						function aV.StepAll()
							local aZ = aU.FindPlayerBoat()
							if aT.flagOrState("AutoBuyBoat", "Auto_Buy_Boat") and not aZ then
								aU.BuyPlayerBoat()
								aZ = aU.FindPlayerBoat()
							end
							aU.StepBoatMaintenance(aZ)
							if aV.StepFrozenDimensionAndLeviathan() then
								return
							end
							if aT.flagOrState("AutoSeaBeast", "Auto_Sea_Beast") then
								local a0 = aV.FindLiveSeaBeast()
								if a0 and aV.AttackSeaBeast(a0) then
									return
								end
							end
							if aV.StepSeaMobs() then
								return
							end
							local a0 = {}
							if aT.flagOrState("AutoFishBoat", "Auto_Fish_Boat") then
								_tin(a0, "FishBoat")
							end
							if aT.flagOrState("AutoPirateBrigade", "Auto_Pirate_Brigade") then
								_tin(a0, "PirateBrigade")
							end
							if
								aT.flagOrState("AutoPirateGrandBrigade", "Auto_Pirate_Grand_Brigade")
								or aT.flagOrState("AutoPirateGrandBrigade", "Auto_Attack_PirateGrandBrigade")
							then
								_tin(a0, "PirateGrandBrigade")
							end
							if #a0 > 0 then
								local a1, a2 = aV.FindHostileBoat(a0)
								if a1 and aV.AttackHostileBoat(a1, a2) then
									return
								end
							end
							if aU.StepDriveHydra(aZ) then
								return
							end
							aU.StepSailPatrol(aZ)
						end
					end
					local aW = {}
					do
						local aX = {
							{ id = "9709135895", phase = 0, label = "Moon : 0 / 8", isFull = _F },
							{ id = "9709139597", phase = 1, label = "Moon : 1 / 8", isFull = _F },
							{ id = "9709143733", phase = 2, label = "Moon : 2 / 8", isFull = _F },
							{ id = "9709149052", phase = 3, label = "Moon : 3 / 8 [ Next Night ]", isFull = _F },
							{ id = "9709149431", phase = 4, label = "Moon : 4 / 8 [ Full Moon ]", isFull = _T },
							{ id = "9709149680", phase = 5, label = "Moon : 5 / 8 [ Last Night ]", isFull = _F },
							{ id = "9709150086", phase = 6, label = "Moon : 6 / 8", isFull = _F },
							{ id = "9709150401", phase = 7, label = "Moon : 7 / 8", isFull = _F },
						}
						function aW.GetMoonInfo()
							local aY = aC:FindFirstChildOfClass("Sky") or aC:FindFirstChild("FantasySky")
							local aZ = aY and _ts(aY.MoonTextureId) or ""
							if aZ == "" and ar and type(ar.MoonAssets) == "table" then
								return 0, "Moon : 0 / 8", _F, aZ
							end
							for _, a0 in _ip(aX) do
								if aZ:find(a0.id, 1, _T) then
									return a0.phase, a0.label, a0.isFull, aZ
								end
							end
							if ar and type(ar.MoonAssets) == "table" then
								for id, a0 in _pr(ar.MoonAssets) do
									if aZ:find(id, 1, _T) then
										return 0, a0, a0:find("Full Moon", 1, _T) ~= nil, aZ
									end
								end
							end
							return 0, "Moon : 0 / 8", _F, aZ
						end
						function aW.GetMoonText()
							local _, aY = aW.GetMoonInfo()
							return aY
						end
						function aW.IsNightTime()
							local ct = aC.ClockTime
							return ct >= 18 or ct <= 5.2
						end
						function aW.IsFullMoonActive()
							local _, _, aY = aW.GetMoonInfo()
							return aY and aW.IsNightTime()
						end
						function aW.FindMirage()
							local aY = aT.getMapFolder()
							local aZ = aT.getWorldLocations()
							local a0 = aY and aY:FindFirstChild("MysticIsland")
							local a1 = aZ and aZ:FindFirstChild("Mirage Island", _T)
							return a0, a1
						end
						function aW.FindHighestMiragePoint(aY)
							if not aY then
								return nil
							end
							local aZ, a0 = nil, -math.huge
							for _, a1 in _ip(aY:GetDescendants()) do
								if a1:IsA("BasePart") and a1.Size.Magnitude > 5 and a1.Position.Y > a0 then
									aZ, a0 = a1, a1.Position.Y
								end
							end
							if aZ then
								return aZ.CFrame * _cf(0, (aZ.Size.Y * 0.5) + 4, 0)
							end
							local a1 = aY:FindFirstChild("Center")
							if a1 then
								local cf = aT.getModelCFrame(a1)
								if cf then
									return cf * _cf(0, 400, 0)
								end
							end
							return nil
						end
						function aW.FindBlueGearPart(aY)
							if not aY then
								return nil
							end
							for _, aZ in _ip(aY:GetChildren()) do
								if aZ.Name == "Part" and aZ:IsA("MeshPart") then
									return aZ
								end
							end
							for _, aZ in _ip(aY:GetDescendants()) do
								if aZ:IsA("MeshPart") and (aZ.Name == "Part" or aZ.Name:lower():find("gear")) then
									return aZ
								end
							end
							return nil
						end
						function aW.RestoreMirageParts()
							for aY, aZ in _pr(M.ModifiedMirageParts) do
								if aY and aY.Parent then
									_pc(function()
										aY.Transparency = aZ
									end)
								end
							end
							table.clear(M.ModifiedMirageParts)
						end
						function aW.StepMirageBlueGear(aY)
							if not aY then
								if next(M.ModifiedMirageParts) ~= nil then
									aW.RestoreMirageParts()
								end
								return _F
							end
							local aZ = aT.flagOrState("AutoMirageGear", "Auto_Mirage_Gear")
							if not aZ then
								if next(M.ModifiedMirageParts) ~= nil then
									aW.RestoreMirageParts()
								end
								return _F
							end
							for _, a0 in _ip(aY:GetChildren()) do
								if a0:IsA("Part") and a0.Name == "Part" then
									if M.ModifiedMirageParts[a0] == nil then
										M.ModifiedMirageParts[a0] = a0.Transparency
									end
									if a0.Transparency ~= 1 then
										_pc(function()
											a0.Transparency = 1
										end)
									end
								end
							end
							local a0 = aW.FindBlueGearPart(aY)
							if a0 then
								aT.tweenTo(a0.CFrame * _cf(0, 2, 0))
								aT.fireTouchPart(a0)
								local pp = a0:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pp then
									aT.firePrompt(pp, 0)
								end
								return _T
							end
							return _F
						end
						function aW.StepLookAtMoon()
							if not aT.flagOrState("AutoLookMoon", "Auto_Look_At_Moon") then
								return _F
							end
							local aY = aC:GetMoonDirection()
							local aZ = ax.CurrentCamera
							local _, a0, _, a1 = aT.getCharSafe()
							if aZ and aY.Magnitude > 0.01 then
								local a2 = aZ.CFrame.Position
								aZ.CFrame = _cf(a2, a2 + aY)
							end
							if a1 and a0 and aY.Magnitude > 0.01 then
								a0.CFrame = _cf(a0.Position, a0.Position + aY)
							end
							aG("ActivateAbility")
							aT.tapKey(Enum.KeyCode.T, 0.05)
							return _T
						end
						function aW.StepMirageChests(aY)
							if not aT.flagOrState("AutoMirageChest", "Auto_Collect_Mirage_Chest") then
								return _F
							end
							if not aY then
								return _F
							end
							local _, aZ, _, a0 = aT.getCharSafe()
							if not a0 or not aZ then
								return _F
							end
							local a1, a2 = nil, math.huge
							for _, a3 in _ip(aY:GetDescendants()) do
								if a3:IsA("BasePart") and a3.Name:find("Chest") then
									local d = (aZ.Position - a3.Position).Magnitude
									if d < a2 then
										a1, a2 = a3, d
									end
								end
							end
							if a1 then
								aT.tweenTo(a1.CFrame)
								aT.fireTouchPart(a1)
								return _T
							end
							return _F
						end
						function aW.StepAdvancedFruitDealer()
							if not aT.flagOrState("AutoAdvFruitDealer", "Auto_Adv_Fruit_Dealer") then
								return _F
							end
							local aY = { ax:FindFirstChild("NPCs"), ay:FindFirstChild("NPCs") }
							for _, aZ in _ip(aY) do
								if aZ then
									local a0 = aZ:FindFirstChild("Advanced Fruit Dealer")
									if a0 then
										local cf = aT.getModelCFrame(a0)
										if cf then
											aT.tweenTo(cf * _cf(0, 2, 3))
											return _T
										end
									end
								end
							end
							return _F
						end
						function aW.StepMirage()
							local aY, aZ = aW.FindMirage()
							aW.StepLookAtMoon()
							if aW.StepMirageBlueGear(aY) then
								return _T
							end
							if aW.StepAdvancedFruitDealer() then
								return _T
							end
							if aW.StepMirageChests(aY) then
								return _T
							end
							if aT.flagOrState("AutoMirageHighest", "Auto_Highest_Mirage") and aY then
								local a0 = aW.FindHighestMiragePoint(aY)
								if a0 then
									aT.tweenTo(a0)
									return _T
								end
							end
							if aT.flagOrState("AutoTeleportMirage", "Auto_Teleport_Mirage") and (aY or aZ) then
								local a0 = aY and aY:FindFirstChild("Center")
								local a1 = a0 and aT.getModelCFrame(a0)
									or aT.getModelCFrame(aY)
									or aT.getModelCFrame(aZ)
								if a1 then
									local a2 = aY and _cf(0, 400, 0) or _cf(0, 333, 0)
									aT.tweenTo(a1 * a2)
									return _T
								end
							end
							if aT.flagOrState("AutoFindMirage", "Auto_Find_Mirage") then
								if aY or aZ then
									local a0 = aT.getModelCFrame(aY or aZ)
									if a0 then
										local a1 = aU.FindPlayerBoat()
										if a1 and aU.IsPlayerSeatedInBoat(a1) then
											aU.DriveBoatToCFrame(a1, a0 * _cf(0, 30, 0))
										else
											aT.tweenTo(a0 * _cf(0, 333, 0))
										end
									end
									return _T
								else
									local a0 = aU.FindPlayerBoat()
									if not a0 and aT.flagOrState("AutoBuyBoat", "Auto_Buy_Boat") then
										a0 = aU.BuyPlayerBoat()
									end
									if a0 then
										aU.DriveBoatToCFrame(a0, aU.GetDangerWaypoint(5))
										return _T
									end
								end
							end
							return _F
						end
						function aW.FindKitsune()
							local aY = aT.getWorldLocations()
							local aZ = aT.getMapFolder()
							local ki = aY and aY:FindFirstChild("Kitsune Island", _T)
							local a0 = aZ and aZ:FindFirstChild("KitsuneIsland")
							return a0, ki
						end
						function aW.StepKitsune()
							local aY, ki = aW.FindKitsune()
							if aT.flagOrState("AutoCollectEmber", "Auto_Collect_Azure_Ember") then
								local _, aZ = aT.getCharSafe()
								local a0, a1 = nil, math.huge
								for _, a2 in _ip(ax:GetChildren()) do
									if a2.Name == "EmberTemplate" or a2.Name == "Azure Ember" then
										local a3 = a2:FindFirstChild("Part")
											or (a2:IsA("BasePart") and a2)
											or a2:FindFirstChildWhichIsA("BasePart")
										if a3 and aZ then
											local d = (aZ.Position - a3.Position).Magnitude
											if d < a1 then
												a0, a1 = a3, d
											end
										elseif a3 then
											a0 = a3
											break
										end
									end
								end
								if a0 then
									aT.tweenTo(a0.CFrame)
									aT.fireTouchPart(a0)
									return _T
								end
							end
							if aT.flagOrState("AutoTradeEmber", "Auto_Trade_Azure_Ember") and (aY or ki) then
								if aY then
									local aZ = aY:FindFirstChild("Shrine", _T) or aY:FindFirstChild("Statue", _T)
									if aZ then
										local cf = aT.getModelCFrame(aZ)
										if cf and BF and BF.GetDistance and BF.GetDistance(cf) > 20 then
											aT.tweenTo(cf * _cf(0, 3, 4))
										end
									end
								end
								local aZ = aT.getNetChild("RE/TouchKitsuneStatue")
								if aZ then
									aI(aZ)
								end
								local a0 = aT.getNetChild("RF/KitsuneStatuePray")
								if a0 then
									aH(a0)
								end
							end
							if aT.flagOrState("AutoKitsuneIsland", "Auto_Find_Kitsune") then
								if aY or ki then
									local aZ = aT.getModelCFrame(aY or ki)
									if aZ then
										local a0 = aU.FindPlayerBoat()
										if a0 and aU.IsPlayerSeatedInBoat(a0) then
											aU.DriveBoatToCFrame(a0, aZ * _cf(0, 35, 0))
										else
											aT.tweenTo(aZ * _cf(0, 40, 0))
										end
										return _T
									end
								else
									local aZ = aU.FindPlayerBoat()
									if not aZ and aT.flagOrState("AutoBuyBoat", "Auto_Buy_Boat") then
										aZ = aU.BuyPlayerBoat()
									end
									if aZ then
										aU.DriveBoatToCFrame(aZ, aU.GetDangerWaypoint(6))
										return _T
									end
								end
							end
							return _F
						end
					end
					local aX = {}
					do
						local aY = _cf(5814.42724609375, 1208.3267822265625, 884.57855224609375)
						local aZ = _cf(5661.89013671875, 1211.319091796875, 864.8367309570312)
						local a0 = _cf(5774.2, 1208.5, 895.0)
						local a1 = _cf(4620.62, 1002.30, 399.09)
						local a2 = {
							DinoHood = "DinoHood",
							TRexSkull = "TRexSkull",
							Dragonheart = "Dragonheart",
							Dragonstorm = "Dragonstorm",
						}
						function aX.FindPrehistoric()
							local a3 = aT.getMapFolder()
							local ph = a3 and a3:FindFirstChild("PrehistoricIsland")
							local a4 = aT.getWorldLocations()
							local a5 = a4 and a4:FindFirstChild("Prehistoric Island")
							return ph, a5
						end
						function aX.CraftVolcanicMagnet()
							if not aT.flagOrState("AutoCraftVolcanic", "Auto_Craft_Volcanic_Magnet") then
								return _F
							end
							if
								BF
								and type(BF.GetMaterialCount) == "function"
								and BF.GetMaterialCount("Volcanic Magnet") > 0
							then
								return _F
							end
							if aT.hasTool("Volcanic Magnet") then
								return _F
							end
							local a3 = aT.getNetChild("RF/Craft")
							if a3 then
								aH(a3, "PossibleHardcode", "Volcanic Magnet")
								return _T
							end
							return _F
						end
						function aX.ScrubLavaAndTouchInterests(ph)
							if not ph then
								return
							end
							local a3 = aT.flagOrState("PrehisSkills", "Remove_Lava_Prehistoric")
								or aT.flagOrState("AutoStartPrehistoric", "Auto_Patch_Prehistoric_Event")
							if not a3 then
								return
							end
							local a4 = os.clock()
							if a4 - M.LastLavaScrub < 0.75 then
								return
							end
							M.LastLavaScrub = a4
							local a5 = ph:FindFirstChild("TrialTeleport", _T)
							for _, a6 in _ip(ph:GetDescendants()) do
								if a5 and (a6 == a5 or a6:IsDescendantOf(a5)) then
								elseif a6:IsA("BasePart") then
									local a7 = a6.Name:lower()
									if a7:find("lava") or a7:find("magma") then
										_pc(function()
											a6:Destroy()
										end)
									end
								elseif a6:IsA("TouchTransmitter") then
									local a7 = a6.Parent
									if a7 and a7 ~= a5 then
										local a8 = a7.Name:lower()
										if
											a8:find("lava")
											or a8:find("magma")
											or a8:find("damage")
											or a8:find("kill")
										then
											_pc(function()
												a6:Destroy()
											end)
										end
									end
								end
							end
						end
						function aX.CollectDragonEggs(ph)
							if not aT.flagOrState("AutoCollectDragonEggs", "Auto_Collect_Dragon_Eggs") then
								return _F
							end
							if not ph then
								return _F
							end
							local a3 = ph:FindFirstChild("Core")
							local a4 = a3 and a3:FindFirstChild("SpawnedDragonEggs")
							if not a4 then
								return _F
							end
							local a5 = a4:FindFirstChild("Dragon Egg")
								or a4:FindFirstChild("OyjldeNll")
								or a4:GetChildren()[1]
							if not a5 then
								return _F
							end
							local a6 = a5:FindFirstChild("Molten") or a5:FindFirstChildWhichIsA("BasePart")
							if not a6 then
								return _F
							end
							aT.tweenTo(a6.CFrame * _cf(0, 3, 0))
							local pp = a6:FindFirstChildWhichIsA("ProximityPrompt")
								or a5:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if pp then
								aT.firePrompt(pp, 30)
							end
							aT.fireTouchPart(a6)
							return _T
						end
						function aX.CollectDinoBones(ph)
							if not aT.flagOrState("AutoCollectDinoBones", "Auto_Collect_Dino_Bones") then
								return _F
							end
							if not ph then
								return _F
							end
							local a3 = ph:FindFirstChild("DinoBone", _T)
							if not a3 then
								return _F
							end
							local cf = aT.getModelCFrame(a3)
							if cf then
								aT.tweenTo(cf * _cf(0, 3, 0))
							end
							local pp = a3:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if pp then
								aT.firePrompt(pp, 0)
							end
							if a3:IsA("BasePart") then
								aT.fireTouchPart(a3)
							end
							return _T
						end
						function aX.CheckVolcanoReset(ph)
							if not aT.flagOrState("AutoResetVolcano", "Reset_Volcano_Done") then
								return _F
							end
							if not ph then
								return _F
							end
							local a3 = ph:FindFirstChild("TrialTeleport", _T)
							if a3 and a3:FindFirstChild("TouchInterest", _T) then
								local a4 = os.clock()
								if a4 - M.LastVolcanoReset > 5.0 then
									M.LastVolcanoReset = a4
									local _, _, a5, a6 = aT.getCharSafe()
									if a6 and a5 then
										_pc(function()
											a5.Health = 0
										end)
									end
								end
								return _T
							end
							return _F
						end
						function aX.DefendVolcano(ph)
							local a3 = aT.flagOrState("AutoStartPrehistoric", "Auto_Start_Prehistoric")
								or aT.flagOrState("AutoStartPrehistoric", "Auto_Start_Prehistoric_Event")
							if not a3 or not ph then
								return _F
							end
							local a4 = ph:FindFirstChild("Core")
							if a4 then
								local a5 = a4:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if a5 and a5.Enabled then
									local p = a5.Parent
									local cf = p and aT.getModelCFrame(p)
									if cf then
										aT.tweenTo(cf * _cf(0, 4, 0))
									end
									aT.firePrompt(a5, 0)
								end
							end
							if BF and type(BF.GetConnectionEnemies) == "function" then
								local a5 = BF.GetConnectionEnemies("Lava Golem")
								if a5 then
									aT.engageMob(a5)
									local gh = a5:FindFirstChildOfClass("Humanoid")
									if gh and gh.Health > 0 and gh.Health <= gh.MaxHealth * 0.15 then
										_pc(function()
											gh:ChangeState(15)
										end)
									end
									return _T
								end
							end
							local a5 = a4 or ph
							for _, a6 in _ip(a5:GetDescendants()) do
								if a6:IsA("ProximityPrompt") and a6.Enabled then
									local p = a6.Parent
									local cf = p and aT.getModelCFrame(p)
									if cf then
										aT.tweenTo(cf * _cf(0, 3, 0))
										aT.firePrompt(a6, 0)
										return _T
									end
								end
							end
							return _F
						end
						function aX.StepDojoAndDragonQuests()
							local a3 = _F
							if
								aT.flagOrState("AutoDojoTrainer", "Auto_Dojo_Trainer")
								or aT.flagOrState("AutoDojoBlaze", "Auto_Dojo_Blaze")
							then
								local a4 = aT.getNotificationText()
								local a5 = a4:find("Head back to the Dojo to complete more tasks", 1, _T) ~= nil
								local a6 = BF and BF.GetDistance and BF.GetDistance(aY) or 999
								if
									a5
									or (
										aT.flagOrState("AutoDojoTrainer", "Auto_Dojo_Trainer")
										and not aT.flagOrState("AutoDojoBlaze", "Auto_Dojo_Blaze")
									)
								then
									if a6 > 20 then
										aT.tweenTo(aY)
									else
										local a7 = os.clock()
										if a7 - M.LastDojoTurnin >= 1.5 then
											M.LastDojoTurnin = a7
											local iq = aT.getNetChild("RF/InteractDragonQuest")
											if iq then
												aH(iq, { NPC = "Dojo Trainer", Command = "ClaimQuest" })
												aH(iq, { NPC = "Dojo Trainer", Command = "RequestQuest" })
											end
										end
									end
									a3 = _T
								elseif aT.flagOrState("AutoDojoBlaze", "Auto_Dojo_Blaze") then
									local a7 = BF
										and BF.GetConnectionEnemies
										and BF.GetConnectionEnemies({ "Hydra Enforcer", "Venomous Assailant" })
									if a7 then
										aT.engageMob(a7)
									else
										aT.tweenTo(a1)
									end
									a3 = _T
								end
							end
							if aT.flagOrState("AutoDragonHunter", "Auto_Dragon_Hunter") then
								local a4 = os.clock()
								if a4 - M.LastDragonHunter >= 1.5 then
									M.LastDragonHunter = a4
									local dh = aT.getNetChild("RF/DragonHunter")
									if dh then
										aH(dh, { Context = "ClaimQuest" })
										aH(dh, { Context = "RequestQuest" })
									end
								end
								local a5 = BF
									and BF.GetConnectionEnemies
									and BF.GetConnectionEnemies({ "Hydra Enforcer", "Venomous Assailant" })
								if a5 then
									aT.engageMob(a5)
								end
								a3 = _T
							end
							if aT.flagOrState("AutoTrainDracoV4", "Auto_Train_Draco_v4") then
								local ph = aX.FindPrehistoric()
								local a4 = ph and ph:FindFirstChild("TrialTeleport", _T)
								if a4 then
									local cf = aT.getModelCFrame(a4)
									if cf then
										aT.tweenTo(cf)
									end
								else
									local a5 = BF and BF.GetDistance and BF.GetDistance(a0) or 999
									if a5 >= 300 then
										aT.tweenTo(aY)
									else
										local iq = aT.getNetChild("RF/InteractDragonQuest")
										if iq then
											aH(iq, { NPC = "Dragon Wizard", Command = "Upgrade" })
										end
									end
								end
								a3 = _T
							end
							if aT.flagOrState("AutoUpgradeTalonUzoth", "Upgrade_Dragon_Talon_Uzoth") then
								local a4 = BF and BF.GetDistance and BF.GetDistance(aZ) or 999
								if a4 > 22 then
									aT.tweenTo(aZ)
								else
									aF("BuyDragonTalon")
									local iq = aT.getNetChild("RF/InteractDragonQuest")
									if iq then
										aH(iq, { NPC = "Uzoth", Command = "Upgrade" })
									end
								end
								a3 = _T
							end
							return a3
						end
						function aX.CraftItem(a3)
							local a4 = a2[a3] or a3
							if not a4 then
								return nil
							end
							aF("CraftItem", "Check", a4)
							return aF("CraftItem", "Craft", a4)
						end
						function aX.StepAll()
							aX.CraftVolcanicMagnet()
							local ph, a3 = aX.FindPrehistoric()
							if ph then
								aX.ScrubLavaAndTouchInterests(ph)
								if aX.CheckVolcanoReset(ph) then
									return
								end
								if aX.CollectDragonEggs(ph) then
									return
								end
								if aX.CollectDinoBones(ph) then
									return
								end
								if aX.DefendVolcano(ph) then
									return
								end
							end
							if aT.flagOrState("AutoFindPrehistoric", "Auto_Find_Prehistoric_Island") then
								if ph or a3 then
									local a4 = aT.getModelCFrame(ph or a3)
									if a4 then
										local a5 = aU.FindPlayerBoat()
										if a5 and aU.IsPlayerSeatedInBoat(a5) then
											aU.DriveBoatToCFrame(a5, a4 * _cf(0, 40, 0))
										else
											aT.tweenTo(a4 * _cf(0, 50, 0))
										end
										return
									end
								else
									local a4 = aU.FindPlayerBoat()
									if not a4 and aT.flagOrState("AutoBuyBoat", "Auto_Buy_Boat") then
										a4 = aU.BuyPlayerBoat()
									end
									if a4 then
										aU.DriveBoatToCFrame(a4, aU.GetDangerWaypoint(6))
										return
									end
								end
							end
							aX.StepDojoAndDragonQuests()
						end
					end
					local aY = {}
					do
						local aZ = _cf(28286.35546875, 14896.53515625, 102.62467193603516)
						local a0 = _cf(-9495.6806640625, 453.58624267578125, 5977.3486328125)
						local a1 = _cf(-8987.041015625, 215.862060546875, 5886.71044921875)
						local a2 = _cf(-2777.0, 73.0, -3560.0)
						local a3 = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
						function aY.StepRaceV2Flowers()
							if not aT.flagOrState("AutoRaceV2", "Auto_Race_V2") then
								return _F
							end
							local a4 = aT.hasTool("Flower 1")
							local a5 = aT.hasTool("Flower 2")
							local a6 = aT.hasTool("Flower 3")
							if a4 and a5 and a6 then
								local d = BF and BF.GetDistance and BF.GetDistance(a2) or 999
								if d > 18 then
									aT.tweenTo(a2)
								else
									aF("Alchemist", "1")
									aF("Alchemist", "2")
									aF("Alchemist", "3")
								end
								return _T
							end
							local a7 = {}
							if not a4 then
								_tin(a7, "Flower1")
							end
							if not a5 then
								_tin(a7, "Flower2")
							end
							if not a6 then
								_tin(a7, "Flower3")
							end
							for _, a8 in _ip(a7) do
								local fl = ax:FindFirstChild(a8, _T)
								if fl and fl:IsA("BasePart") then
									aT.tweenTo(fl.CFrame)
									aT.fireTouchPart(fl)
									return _T
								end
							end
							if not a6 and BF and type(BF.GetConnectionEnemies) == "function" then
								local a8 = BF.GetConnectionEnemies("Swan Pirate")
								if a8 then
									aT.engageMob(a8)
									return _T
								end
							end
							return _F
						end
						function aY.StepPullLeverAndTemple()
							if not aT.flagOrState("AutoPullLever", "Auto_Pull_Lever") then
								return _F
							end
							local a4 = os.clock()
							if a4 - M.LastLeverInvoke >= 1.5 then
								M.LastLeverInvoke = a4
								aF("RaceV4Progress", "Begin")
								aF("RaceV4Progress", "Check")
								aF("RaceV4Progress", "Teleport")
							end
							local a5 = aT.getMapFolder()
							local a6 = a5 and a5:FindFirstChild("Temple of Time")
							if a6 then
								local a7 = a6:FindFirstChild("Lever", _T)
								if a7 then
									local cf = aT.getModelCFrame(a7)
									if cf then
										aT.tweenTo(cf * _cf(0, 2, 0))
									end
									local pp = a7:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pp then
										aT.firePrompt(pp, 0)
									end
									return _T
								end
								for _, a8 in _ip(a6:GetDescendants()) do
									if a8:IsA("ProximityPrompt") and a8.Enabled then
										local p = a8.Parent
										local cf = p and aT.getModelCFrame(p)
										if cf then
											aT.tweenTo(cf * _cf(0, 2, 0))
											aT.firePrompt(a8, 0)
											return _T
										end
									end
								end
							else
								aT.tweenTo(aZ)
							end
							return _T
						end
						function aY.StepAbilities()
							local a4 = aT.flagOrState("AutoV3", "Auto_Click_V3") or aT.flagOrState("AutoRaceV3", nil)
							if a4 then
								aG("ActivateAbility")
							end
							local a5 = aT.flagOrState("AutoV4", "Auto_Click_V4")
							if a5 then
								local ch, _, _, a6 = aT.getCharSafe()
								if a6 and ch then
									local re = ch:FindFirstChild("RaceEnergy")
									local rt = ch:FindFirstChild("RaceTransformed")
									if re and re:IsA("NumberValue") and re.Value >= 1 and (not rt or not rt.Value) then
										aG("ActivateAbility")
										aT.tapKey(Enum.KeyCode.Y, 0.05)
									end
								end
							end
						end
						function aY.StepCompleteTrials()
							local a4 = aT.flagOrState("AutoCompleteTrials", "Auto_Complete_Trials")
								or aT.flagOrState("AutoCompleteTrials", "Complete_Trials")
							if not a4 then
								return _F
							end
							local a5 = BF and type(BF.GetRace) == "function" and BF.GetRace() or ""
							local a6 = aT.getMapFolder()
							if a5 == "Mink" and a6 then
								local a7 = a6:FindFirstChild("MinkTrial")
								local a8 = a7 and a7:FindFirstChild("Ceiling")
								if a8 and a8:IsA("BasePart") then
									aT.tweenTo(a8.CFrame * _cf(0, -20, 0))
									return _T
								end
							elseif a5 == "Skypiea" and a6 then
								local a7 = a6:FindFirstChild("SkyTrial")
								local a8 = a7 and a7:FindFirstChild("Model")
								local a9 = a8 and a8:FindFirstChild("FinishPart")
								if a9 and a9:IsA("BasePart") then
									aT.tweenTo(a9.CFrame)
									aT.fireTouchPart(a9)
									return _T
								end
							elseif a5 == "Cyborg" and a6 then
								local a7 = a6:FindFirstChild("CyborgTrial")
								local fl = a7 and a7:FindFirstChild("Floor")
								if fl and fl:IsA("BasePart") then
									aT.tweenTo(fl.CFrame * _cf(0, 500, 0))
									return _T
								end
							elseif a5 == "Fishman" then
								local a7 = aV.FindLiveSeaBeast()
								if a7 then
									aV.AttackSeaBeast(a7)
									return _T
								end
							elseif a5 == "Human" or a5 == "Ghoul" then
								if BF and type(BF.GetConnectionEnemies) == "function" then
									local a7 = BF.GetConnectionEnemies({ "Ancient Vampire", "Ancient Zombie" })
									if a7 then
										if type(BF.BringMobs) == "function" then
											BF.BringMobs(a7)
										end
										aT.engageMob(a7)
										return _T
									end
								end
							end
							return _F
						end
						function aY.StepKillTrialPlayers()
							if not aT.flagOrState("AutoKillTrialPlayers", "Auto_Kill_Trial_Players") then
								return _F
							end
							if not BF or type(BF.FindClosestPlayer) ~= "function" then
								return _F
							end
							local a4 = BF.FindClosestPlayer(nil)
							if not a4 or not a4.Parent then
								return _F
							end
							local a5 = aT.getModelCFrame(a4)
							if not a5 then
								return _F
							end
							local a6 = BF.GetDistance and BF.GetDistance(a5) or 9999
							if a6 > 850 then
								return _F
							end
							if a4:FindFirstChildOfClass("ForceField") then
								return _F
							end
							local th = a4:FindFirstChildOfClass("Humanoid")
							if not th or th.Health <= 0 then
								return _F
							end
							aT.engageMob(a4, 18)
							aT.castMultiLoadoutSkills({
								{ tooltip = "Melee", keys = { "Z", "X", "C" } },
								{ tooltip = "Sword", keys = { "Z", "X" } },
								{ tooltip = "Blox Fruit", keys = { "Z", "X", "C" } },
							})
							return _T
						end
						function aY.StepTrainRaceV4()
							if not aT.flagOrState("AutoTrainRaceV4", "Auto_Train_Race_V4") then
								return _F
							end
							local a4 = os.clock()
							if a4 - M.LastRaceBuy >= 1.5 then
								M.LastRaceBuy = a4
								aF("UpgradeRace", "Buy")
							end
							local ch, _, _, a5 = aT.getCharSafe()
							if not a5 or not ch then
								return _T
							end
							local re = ch:FindFirstChild("RaceEnergy")
							local rt = ch:FindFirstChild("RaceTransformed")
							if re and re:IsA("NumberValue") and re.Value >= 1 then
								aT.sendKey(Enum.KeyCode.Y, _T)
								aF("UpgradeRace", "Buy")
								aT.sendKey(Enum.KeyCode.Y, _F)
								aT.tweenTo(a1)
								return _T
							end
							if rt and rt.Value == _F then
								local a6 = BF and BF.GetConnectionEnemies and BF.GetConnectionEnemies(a3)
								if a6 then
									if type(BF.BringMobs) == "function" then
										BF.BringMobs(a6)
									end
									aT.engageMob(a6)
								else
									aT.tweenTo(a0)
								end
							else
								aT.tweenTo(a1)
							end
							return _T
						end
						function aY.StepAll()
							aY.StepAbilities()
							aW.StepMirage()
							if aY.StepPullLeverAndTemple() then
								return
							end
							if aY.StepRaceV2Flowers() then
								return
							end
							if aY.StepCompleteTrials() then
								return
							end
							if aY.StepKillTrialPlayers() then
								return
							end
							aY.StepTrainRaceV4()
						end
					end
					local aZ = {}
					do
						local a0 = _cf(-6217.2021484375, 28.047645568847656, -5053.1357421875)
						local a1 = _cf(-5552.0, 314.0, -2966.0)
						local a2 = _cf(448.4675598144531, 199.35678100585938, -441.3892517089844)
						local a3 = _cf(-5496.0, 313.8, -2841.0)
						function aZ.GetSelectedChip()
							return _ts(aO("SelectChip", nil) or S.SelectChip or "Flame")
						end
						function aZ.StepBuyRaidChip()
							local a4 = aT.flagOrState("AutoBuyChipBeli", "Auto_Buy_Chip_Beli")
							local a5 = aT.flagOrState("AutoBuyChipFruit", "Auto_Buy_Chip_Fruit")
							if not a4 and not a5 then
								return _F
							end
							if aT.hasTool("Special Microchip") then
								return _F
							end
							local a6 = os.clock()
							if a6 - M.LastChipBuy < 1.2 then
								return _F
							end
							M.LastChipBuy = a6
							local a7 = aZ.GetSelectedChip()
							if a4 then
								aF("RaidsNpc", "Select", a7)
								return _T
							end
							if a5 then
								local a8 = aF("GetFruits")
								if type(a8) == "table" then
									local a9 = nil
									local a_ = math.huge
									for _, f in _ip(a8) do
										if type(f) == "table" and f.Name then
											local p = _tn(f.Price) or 99999999
											if p <= 490000 and p < a_ then
												a9, a_ = _ts(f.Name), p
											end
										end
									end
									if not a9 then
										for _, f in _ip(a8) do
											if type(f) == "table" and f.Name then
												local p = _tn(f.Price) or 99999999
												if p < 1000000 and p < a_ then
													a9, a_ = _ts(f.Name), p
												end
											end
										end
									end
									if a9 then
										aF("LoadFruit", a9)
										aF("RaidsNpc", "Select", a7)
										return _T
									end
								end
							end
							return _F
						end
						function aZ.FindRaidSummonButton()
							local a4 = aT.getMapFolder()
							if not a4 then
								return nil
							end
							local a5 = aT.detectCurrentSea()
							if a5 == 2 then
								local ci = a4:FindFirstChild("CircleIsland")
								local rs = ci and ci:FindFirstChild("RaidSummon")
								local a6 = rs and rs:FindFirstChild("Button")
								local a7 = a6 and a6:FindFirstChild("Main")
								return (a7 and a7:FindFirstChildWhichIsA("ClickDetector"))
									or (rs and rs:FindFirstChildWhichIsA("ClickDetector", _T))
							elseif a5 == 3 then
								local bc = a4:FindFirstChild("Boat Castle")
								local rs = bc and bc:FindFirstChild("RaidSummon2")
								local a6 = rs and rs:FindFirstChild("Button")
								local a7 = a6 and a6:FindFirstChild("Main")
								return (a7 and a7:FindFirstChildWhichIsA("ClickDetector"))
									or (rs and rs:FindFirstChildWhichIsA("ClickDetector", _T))
							end
							return nil
						end
						function aZ.GetActiveRaidIsland()
							local a4 = aT.getWorldLocations()
							if not a4 then
								return nil, 0
							end
							local _, a5 = aT.getCharSafe()
							for a6 = 5, 1, -1 do
								local a7 = "Island " .. _ts(a6)
								local a8 = {}
								for _, a9 in _ip(a4:GetChildren()) do
									if a9.Name == a7 then
										_tin(a8, a9)
									end
								end
								if #a8 > 0 then
									local a9, a_ = a8[1], math.huge
									if a5 then
										for _, ba in _ip(a8) do
											local cf = aT.getModelCFrame(ba)
											if cf then
												local d = (a5.Position - cf.Position).Magnitude
												if d < a_ then
													a9, a_ = ba, d
												end
											end
										end
									end
									return aT.getModelCFrame(a9), a6
								end
							end
							return nil, 0
						end
						function aZ.StepStartAndProgressRaid()
							local a4 = aZ.GetActiveRaidIsland()
							if
								aT.flagOrState("AutoStartRaid", "Auto_Start_Raid")
								and aT.hasTool("Special Microchip")
								and not a4
							then
								local cd = aZ.FindRaidSummonButton()
								if cd then
									local a5 = aT.getModelCFrame(cd.Parent)
									if a5 and BF and BF.GetDistance and BF.GetDistance(a5) > 18 then
										aT.tweenTo(a5 * _cf(0, 3, 0))
									end
									local a6 = os.clock()
									if a6 - M.LastRaidButtonFire >= 0.8 then
										M.LastRaidButtonFire = a6
										aT.fireClick(cd)
									end
									return _T
								end
							end
							local a5 = aT.flagOrState("AutoRaidKillAura", "Auto_Raid_KillAura")
							local a6 = aT.flagOrState("AutoRaidNextIsland", "Auto_Raid_Next_Island")
							if not a5 and not a6 then
								return _F
							end
							local a7 = aT.getEnemiesFolder()
							if a5 and a7 then
								if type(sethiddenproperty) == "function" and aE then
									_pc(sethiddenproperty, aE, "SimulationRadius", math.huge)
								end
								for _, a8 in _ip(a7:GetChildren()) do
									if a8 and a8.Parent and a8:FindFirstChild("HumanoidRootPart") then
										local mh = a8:FindFirstChildOfClass("Humanoid")
										if mh and mh.Health > 0 then
											_pc(function()
												mh.Health = 0
												mh:ChangeState(15)
											end)
										end
									end
								end
							end
							if a6 and a4 then
								local a8 = BF and BF.GetConnectionEnemies and BF.GetConnectionEnemies(nil)
								if a8 then
									local a9 = a8:FindFirstChild("HumanoidRootPart")
									local _, a_ = aT.getCharSafe()
									if a9 and a_ and (a9.Position - a_.Position).Magnitude < 1200 then
										if not a5 then
											aT.engageMob(a8)
										end
										return _T
									end
								end
								aT.tweenTo(a4 * _cf(0, 65, 0))
								return _T
							end
							return _F
						end
						function aZ.StepAwakener()
							if not aT.flagOrState("AutoAwakener", "Auto_Awakener") then
								return _F
							end
							local a4 = os.clock()
							if a4 - M.LastAwakenCheck < 1.2 then
								return _F
							end
							M.LastAwakenCheck = a4
							local a5 = aF("Awakener", "Check")
							if a5 ~= nil then
								aF("Awakener", "Awaken")
							end
							return _T
						end
						function aZ.StepLawRaid()
							if aT.flagOrState("AutoBuyOrderChip", "Auto_Buy_Microchip_Law") then
								if not aT.hasTool("Microchip") then
									aF("BlackbeardReward", "Microchip", "2")
								end
							end
							if not aT.flagOrState("AutoStartLawRaid", "Auto_Start_Law_Raids") then
								return _F
							end
							local a4 = BF and BF.GetConnectionEnemies and BF.GetConnectionEnemies("Order")
							if a4 then
								aT.engageMob(a4)
								return _T
							end
							if aT.hasTool("Microchip") then
								local a5 = aT.getMapFolder()
								local ci = a5 and a5:FindFirstChild("CircleIsland")
								local a6 = ci and ci:FindFirstChild("RaidSummon")
								local a7 = a5 and a5:FindFirstChild("Button", _T)
								local a8 = (a6 and a6:FindFirstChildWhichIsA("ClickDetector", _T))
									or (a7 and a7:FindFirstChildWhichIsA("ClickDetector", _T))
								if a8 then
									local cf = aT.getModelCFrame(a8.Parent)
									if cf then
										aT.tweenTo(cf * _cf(0, 3, 0))
									end
									aT.fireClick(a8)
									return _T
								end
								aT.tweenTo(a1)
							else
								aT.tweenTo(a0)
							end
							return _T
						end
						function aZ.StepDungeon()
							if not aT.flagOrState("AutoFarmDungeon", "Auto_Farm_Dungeon") then
								return _F
							end
							local a4 = aT.getMapFolder()
							local a5 = a4 and a4:FindFirstChild("Dungeon")
							if not a5 then
								return _F
							end
							local _, a6, _, a7 = aT.getCharSafe()
							if not a7 or not a6 then
								return _F
							end
							local a8 = aT.getEnemiesFolder()
							local a9, a_ = nil, math.huge
							if a8 then
								for _, ba in _ip(a8:GetChildren()) do
									if BF and BF.IsAlive and BF.IsAlive(ba) then
										local bd = ba:FindFirstChild("HumanoidRootPart")
										if bd then
											local d = (a6.Position - bd.Position).Magnitude
											if d < 1200 and d < a_ then
												a9, a_ = ba, d
											end
										end
									end
								end
							end
							if a9 then
								if type(BF.BringMobs) == "function" then
									BF.BringMobs(a9)
								end
								aT.engageMob(a9)
								return _T
							end
							local ba = aT.flagOrState("DungeonTeleportFloors", "Auto_Dungeon_Floor_TP")
							if ba then
								local bd, be = nil, math.huge
								for _, bf in _ip(a5:GetChildren()) do
									local et = bf:FindFirstChild("ExitTeleporter")
									local er = et and et:FindFirstChild("Root")
									if er and er:IsA("BasePart") then
										local d = (a6.Position - er.Position).Magnitude
										if d < 1500 and d < be then
											bd, be = er, d
										end
									end
								end
								if bd then
									aT.tweenTo(bd.CFrame * _cf(0, 3, 0))
									aT.fireTouchPart(bd)
									return _T
								end
							end
							if as and type(as.StepNearFarm) == "function" then
								as.StepNearFarm()
							end
							return _T
						end
						function aZ.StepFactoryRaid()
							if not aT.flagOrState("AutoFactoryRaid", "Auto_Factory_Raid") then
								return _F
							end
							local a4 = BF and BF.GetConnectionEnemies and BF.GetConnectionEnemies("Core")
							if a4 then
								aT.engageMob(a4)
								return _T
							end
							local d = BF and BF.GetDistance and BF.GetDistance(a2) or 999
							if d > 35 then
								aT.tweenTo(a2)
								return _T
							end
							return _F
						end
						function aZ.StepPirateRaid()
							if not aT.flagOrState("AutoPirateRaid", "Auto_Pirate_Raid") then
								return _F
							end
							local a4 = aT.getEnemiesFolder()
							if not a4 then
								return _F
							end
							local a5, a6 = nil, math.huge
							for _, a7 in _ip(a4:GetChildren()) do
								if BF and BF.IsAlive and BF.IsAlive(a7) then
									local a8 = a7:FindFirstChild("HumanoidRootPart")
									if a8 and (a8.Position - a3.Position).Magnitude <= 950 then
										local d = BF.GetDistance and BF.GetDistance(a8.CFrame) or 0
										if d < a6 then
											a5, a6 = a7, d
										end
									end
								end
							end
							if a5 then
								if type(BF.BringMobs) == "function" then
									BF.BringMobs(a5)
								end
								aT.engageMob(a5)
								return _T
							end
							return _F
						end
						function aZ.StepFruits()
							if aT.flagOrState("AutoRandomFruit", "Auto_Random_Fruit") then
								aF("Cousin", "Buy")
							end
							if aT.flagOrState("AutoStoreFruit", "Auto_Store_Fruit") then
								local ch = aE and aE.Character
								local bp = aT.getBackpackSafe()
								for _, a4 in _ip({ ch, bp }) do
									if a4 then
										for _, a5 in _ip(a4:GetChildren()) do
											if a5:IsA("Tool") and a5.Name:find("Fruit") then
												local a6 = a5:GetAttribute("OriginalName") or a5.Name:gsub(" Fruit", "")
												aF("StoreFruit", a6, a5)
											end
										end
									end
								end
							end
							if aT.flagOrState("AutoCollectFruit", "Auto_Collect_Fruit") then
								for _, a4 in _ip(ax:GetChildren()) do
									if a4.Name:find("Fruit") or a4:FindFirstChild("Fruit") then
										local a5 = a4:FindFirstChild("Handle") or a4:FindFirstChildWhichIsA("BasePart")
										if a5 then
											aT.tweenTo(a5.CFrame)
											aT.fireTouchPart(a5)
											break
										end
									end
								end
							end
							if aT.flagOrState("AutoBuyFruitSniper", "Auto_Buy_Fruit_Sniper") then
								local a4 = _ts(aO("SelectFruit", nil) or S.SelectFruit or "Kitsune-Kitsune")
								local a5 = aF("GetFruits")
								if type(a5) == "table" then
									for _, f in _ip(a5) do
										if type(f) == "table" and _ts(f.Name) == a4 and f.OnSale then
											aF("PurchaseRawFruit", a4, _F)
											break
										end
									end
								end
							end
						end
						function aZ.StepAll()
							aZ.StepBuyRaidChip()
							aZ.StepAwakener()
							if not aZ.StepStartAndProgressRaid() then
								if not aZ.StepDungeon() then
									if not aZ.StepLawRaid() then
										if not aZ.StepFactoryRaid() then
											aZ.StepPirateRaid()
										end
									end
								end
							end
							aZ.StepFruits()
						end
					end
					do
						local function a0(a1)
							if not au then
								return _T
							end
							local a2 = au.Options
							local a3 = au.Toggles
							return not (a2 and a2[a1] == nil and (not a3 or a3[a1] == nil))
						end
						local function a1(a2, a3, a4)
							if not a2 or a0(a3) then
								return
							end
							a2:AddToggle(a3, a4)
						end
						local function a2(a3, a4, a5)
							if not a3 or a0(a4) then
								return
							end
							a3:AddSlider(a4, a5)
						end
						if at and at.TabSea then
							local a3 = not a0("Danger Level")
								or not a0("BoatSpeed")
								or not a0("Auto_Sail_Sea")
								or not a0("No_Clip_Ship")
								or not a0("AutoPressW")
								or not a0("Boost_Boat")
								or not a0("Auto_Shark")
								or not a0("Auto_Haunted_Crew")
								or not a0("Auto_Fish_Crew")
								or not a0("Auto_Leviathan")
							if a3 then
								local a4 = at.TabSea:AddGroupbox("Sea Patrol & Entities Extra", "compass")
								a2(a4, "Danger Level", {
									Text = "Danger Level",
									Description = "How far out to sail",
									Min = 1,
									Max = 6,
									Default = S.SailDangerLevel or 5,
									Rounding = 0,
									Callback = function(v)
										S.SailDangerLevel = v
									end,
								})
								a2(a4, "BoatSpeed", {
									Text = "Boat Speed",
									Min = 100,
									Max = 600,
									Default = S.BoatSpeed or 350,
									Rounding = 0,
									Suffix = " spd",
									Callback = function(v)
										S.BoatSpeed = v
									end,
								})
								a1(a4, "Auto_Sail_Sea", {
									Text = "Auto Sail Ocean Patrol",
									Default = S.AutoSail,
									Callback = function(v)
										S.AutoSail = v
									end,
								})
								a1(a4, "No_Clip_Ship", {
									Text = "No Clip Ship",
									Default = S.NoClipShip,
									Callback = function(v)
										S.NoClipShip = v
									end,
								})
								a1(a4, "AutoPressW", {
									Text = "Auto Press W (Sail)",
									Default = S.AutoPressW,
									Callback = function(v)
										S.AutoPressW = v
									end,
								})
								a1(a4, "Boost_Boat", {
									Text = "Boost Boat",
									Default = S.BoostBoat,
									Callback = function(v)
										S.BoostBoat = v
									end,
								})
								a1(a4, "Auto_Shark", {
									Text = "Auto Shark",
									Default = S.AutoShark,
									Callback = function(v)
										S.AutoShark = v
									end,
								})
								a1(a4, "Auto_Haunted_Crew", {
									Text = "Auto Haunted Crew",
									Default = S.AutoHauntedCrew,
									Callback = function(v)
										S.AutoHauntedCrew = v
									end,
								})
								a1(a4, "Auto_Fish_Crew", {
									Text = "Auto Fish Crew",
									Default = S.AutoFishCrew,
									Callback = function(v)
										S.AutoFishCrew = v
									end,
								})
								a1(a4, "Auto_Leviathan", {
									Text = "Auto Attack Leviathan",
									Default = S.AutoLeviathan,
									Callback = function(v)
										S.AutoLeviathan = v
									end,
								})
							end
						end
						if at and at.TabMirage then
							local a3 = not a0("Auto_Find_Mirage")
								or not a0("Auto_Mirage_Gear")
								or not a0("Auto_Highest_Mirage")
								or not a0("Auto_Adv_Fruit_Dealer")
							if a3 then
								local a4 = at.TabMirage:AddGroupbox("Mirage Helpers", "sparkles")
								a1(a4, "Auto_Find_Mirage", {
									Text = "Auto Sail Find Mirage",
									Default = S.AutoFindMirage,
									Callback = function(v)
										S.AutoFindMirage = v
									end,
								})
								a1(a4, "Auto_Mirage_Gear", {
									Text = "Auto Mirage Blue Gear",
									Default = S.AutoMirageGear,
									Callback = function(v)
										S.AutoMirageGear = v
									end,
								})
								a1(a4, "Auto_Highest_Mirage", {
									Text = "Teleport Highest Mirage",
									Default = S.AutoMirageHighest,
									Callback = function(v)
										S.AutoMirageHighest = v
									end,
								})
								a1(a4, "Auto_Adv_Fruit_Dealer", {
									Text = "Teleport Advanced Fruit Dealer",
									Default = S.AutoAdvFruitDealer,
									Callback = function(v)
										S.AutoAdvFruitDealer = v
									end,
								})
							end
						end
						if at and at.TabPre then
							local a3 = not a0("Reset_Volcano_Done") or not a0("Auto_Dojo_Blaze")
							if a3 then
								local a4 = at.TabPre:AddGroupbox("Prehistoric & Dojo Extra", "flame")
								a1(a4, "Reset_Volcano_Done", {
									Text = "Reset When Event Ends",
									Default = S.AutoResetVolcano,
									Callback = function(v)
										S.AutoResetVolcano = v
									end,
								})
								a1(a4, "Auto_Dojo_Blaze", {
									Text = "Auto Farm Blaze Ember",
									Default = S.AutoDojoBlaze,
									Callback = function(v)
										S.AutoDojoBlaze = v
									end,
								})
							end
						end
						if at and at.TabRaids then
							local a3 = not a0("Auto_Raid_Next_Island")
								or not a0("Auto_Factory_Raid")
								or not a0("Auto_Pirate_Raid")
								or not a0("Auto_Dungeon_Floor_TP")
							if a3 then
								local a4 = at.TabRaids:AddGroupbox("World Raids & Dungeon Extra", "swords")
								a1(a4, "Auto_Raid_Next_Island", {
									Text = "Auto Next Raid Island",
									Default = S.AutoRaidNextIsland,
									Callback = function(v)
										S.AutoRaidNextIsland = v
									end,
								})
								a1(a4, "Auto_Factory_Raid", {
									Text = "Auto Factory Raid (Core)",
									Default = S.AutoFactoryRaid,
									Callback = function(v)
										S.AutoFactoryRaid = v
									end,
								})
								a1(a4, "Auto_Pirate_Raid", {
									Text = "Auto Pirate Raid (Castle)",
									Default = S.AutoPirateRaid,
									Callback = function(v)
										S.AutoPirateRaid = v
									end,
								})
								a1(a4, "Auto_Dungeon_Floor_TP", {
									Text = "Auto Dungeon Exit Teleporter",
									Default = S.DungeonTeleportFloors,
									Callback = function(v)
										S.DungeonTeleportFloors = v
									end,
								})
							end
						end
						local a3 = M.SeaRaidsExt
						a3.Boat = aU
						a3.SeaEvents = aV
						a3.MirageKitsune = aW
						a3.Prehistoric = aX
						a3.Races = aY
						a3.Raids = aZ
						a3.GetMoonText = aW.GetMoonText
						a3.GetMoonInfo = aW.GetMoonInfo
						a3.IsFullMoonActive = aW.IsFullMoonActive
						a3.GetSpyLeviathanStatus = aV.GetSpyLeviathanStatus
						a3.CraftSeaItem = aV.CraftItem
						a3.CraftPrehistoricItem = aX.CraftItem
						a3.FindPlayerBoat = aU.FindPlayerBoat
						a3.BuyPlayerBoat = aU.BuyPlayerBoat
						a3.SetWalkWaterSize = aT.setWalkWaterSize
						ap.SeaRaidsExt = a3
						if as then
							as.GetMoonText = aW.GetMoonText
							as.StepSeaEvents = aV.StepAll
							as.StepKitsune = aW.StepKitsune
							as.StepMirageAndRace = aY.StepAll
							as.StepPrehistoric = aX.StepAll
							as.StepRaidsAndFruits = aZ.StepAll
							as.StepBoatSail = function()
								local a4 = aU.FindPlayerBoat()
								aU.StepBoatMaintenance(a4)
								if not aU.StepDriveHydra(a4) then
									aU.StepSailPatrol(a4)
								end
							end
							as.StepLeviathan = aV.StepFrozenDimensionAndLeviathan
							as.StepMirage = aW.StepMirage
							as.StepRaceV2 = aY.StepRaceV2Flowers
							as.StepRaceV4Trials = aY.StepCompleteTrials
							as.StepDungeon = aZ.StepDungeon
							as.StepFactoryRaid = aZ.StepFactoryRaid
							as.StepPirateRaid = aZ.StepPirateRaid
							as.StepLawRaid = aZ.StepLawRaid
						end
						if S and type(S.StepHooks) == "table" then
							local a4 = "Mod03_SeaMiragePreRaidsFrame"
							for i = #S.StepHooks, 1, -1 do
								if type(S.StepHooks[i]) == "table" and S.StepHooks[i].name == a4 then
									_trm(S.StepHooks, i)
								end
							end
							_tin(S.StepHooks, {
								name = a4,
								fn = function(a5)
									if M.Unloaded or not S.Alive then
										return
									end
									local a6 = aU.FindPlayerBoat()
									aU.StepBoatMaintenance(a6)
									aU.StepPressW()
									if aT.flagOrState("AutoLookMoon", "Auto_Look_At_Moon") then
										local a7 = aC:GetMoonDirection()
										local a8 = ax.CurrentCamera
										if a8 and a7.Magnitude > 0.01 then
											local p = a8.CFrame.Position
											a8.CFrame = _cf(p, p + a7)
										end
									end
									if aT.flagOrState("WalkWater", nil) then
										aT.setWalkWaterSize(_T)
									end
								end,
							})
						end
						if S and type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								M.Unloaded = _T
								aT.releaseAllHeldKeys()
								aU.RestoreAllSeats()
								aU.RestoreAllShipParts()
								aW.RestoreMirageParts()
								aT.setWalkWaterSize(_F)
							end)
						end
					end
					return ap.SeaRaidsExt
				end
			end)()
			if type(ao) == "function" then
				ao(an)
			end
		end
		do
			local ao = (function()
				return function(ap)
					if type(ap) ~= "table" then
						return
					end
					local aq = ap.Library
					local ar = ap.Window
					local as = ap.Tabs or {}
					local S = ap.S or {}
					local at = ap.State or S
					local au = ap._G_Env or _G
					local av = ap.Exec or {}
					local aw = ap.Net or {}
					local BF = ap.BF or {}
					local ax = ap.Data or {}
					local ay = ap.Workers or {}
					local az = ap.PORTALS_BY_SEA or {}
					local aA = ap.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F
							end
							return _pc(fn, ...)
						end
					local aB = ap.addConn
					local aC = ap.getFlag
						or function(aD, aE)
							if S[aD] ~= nil then
								return S[aD]
							end
							if aq and aq.Flags and aq.Flags[aD] ~= nil then
								return aq.Flags[aD]
							end
							if aq and aq.Options and aq.Options[aD] and aq.Options[aD].Value ~= nil then
								return aq.Options[aD].Value
							end
							return aE
						end
					local aD = ap.Players
					local aE = ap.Workspace
					local aF = ap.ReplicatedStorage
					local aG = ap.RunService
					local aH = ap.TweenService
					local aI = ap.UserInputService
					local aJ = ap.HttpService
					local aK = ap.TeleportService
					local aL = ap.Lighting
					local aM = ap.VirtualUser
					local aN = ap.LocalPlayer or (aD and aD.LocalPlayer)
					ap.TravelVisualExt = ap.TravelVisualExt or {}
					ap.Workers = ay
					local aO = ap.TravelVisualExt
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local function aP(aQ)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, aR = _pc(game.GetService, game, aQ)
						if ok then
							return aR
						end
						return nil
					end
					local aQ = aP("CollectionService")
					local aR = aP("VirtualInputManager")
					local aS = aP("CoreGui")
					local aT = aP("Stats")
					local aU = aP("SoundService")
					local aV
					local aW
					local aX
					local aY
					local aZ
					local a0
					local a1
					local a2
					local a3
					local a4
					local a5
					local a6
					local a7
					local a8
					local a9
					local a_
					local ba
					local bd
					local be
					local bf
					local bg
					local bh
					local bi
					local bj
					local bk
					local bl
					local bm
					local bn
					local bo
					local bq
					local br
					local bs
					local bt
					local bu
					do
						aV = function()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						aW = function(bw)
							if type(av) == "table" and av[bw] ~= nil then
								return av[bw]
							end
							if type(au) == "table" and _rg(au, bw) ~= nil then
								return _rg(au, bw)
							end
							if type(_G) == "table" and _rg(_G, bw) ~= nil then
								return _rg(_G, bw)
							end
							return nil
						end
						a1 = ap.safeInvoke
							or function(bw, ...)
								if not bw or _tf(bw) ~= "Instance" or _tf(bw.InvokeServer) ~= "function" then
									return nil
								end
								local bx = table.pack(...)
								local ok, by = _pc(function()
									return bw:InvokeServer(table.unpack(bx, 1, bx.n))
								end)
								if ok then
									return by
								end
								return nil
							end
						a2 = ap.safeFire
							or function(bw, ...)
								if not bw or _tf(bw) ~= "Instance" or _tf(bw.FireServer) ~= "function" then
									return _F
								end
								local bx = table.pack(...)
								local ok = _pc(function()
									bw:FireServer(table.unpack(bx, 1, bx.n))
								end)
								return ok
							end
						aX = ap.invokeCommF
							or function(...)
								local bw = aF and aF:FindFirstChild("Remotes")
								local cf = bw and bw:FindFirstChild("CommF_")
								return a1(cf, ...)
							end
						aY = ap.fireCommE
							or function(...)
								local bw = aF and aF:FindFirstChild("Remotes")
								local ce = bw and bw:FindFirstChild("CommE")
								return a2(ce, ...)
							end
						local function bw(bx)
							if type(ap.NetExt) == "table" and type(ap.NetExt.GetNetRemote) == "function" then
								return ap.NetExt.GetNetRemote(bx)
							end
							local by = aF and aF:FindFirstChild("Modules")
							local bz = by and by:FindFirstChild("Net")
							return bz and bz:FindFirstChild(bx) or nil
						end
						aZ = function(bx, ...)
							return a1(bw(bx), ...)
						end
						a0 = function(bx, ...)
							return a2(bw(bx), ...)
						end
						a3 = ap.safeFireCD
							or function(cd)
								local fn = aW("fireclickdetector")
								if type(fn) == "function" and cd then
									_pc(fn, cd)
								end
							end
						a4 = ap.safeFirePP
							or function(pp, bx)
								local fn = aW("fireproximityprompt")
								if type(fn) == "function" and pp then
									_pc(fn, pp, bx or 0)
								end
							end
						a5 = ap.safeFireTI
							or function(p1, p2, bx)
								local fn = aW("firetouchinterest")
								if type(fn) == "function" and p1 and p2 then
									_pc(fn, p1, p2, bx or 0)
								end
							end
						a6 = function(v)
							return type(v) == "string" and v or ""
						end
						a7 = function(v, bx)
							return type(v) == "number" and v or (_tn(v) or bx or 0)
						end
						a8 = function(v)
							return type(v) == "table" and v or {}
						end
						a9 = function(n)
							local bx = _mf(_tn(n) or 0)
							local by = _ts(bx)
							while _T do
								local bz
								by, bz = _sgs(by, "^(-?%d+)(%d%d%d)", "%1,%2")
								if bz == 0 then
									break
								end
							end
							return by
						end
						a_ = function(bx, by, bz, bA)
							if aq and type(aq.Notify) == "function" then
								_pc(
									aq.Notify,
									aq,
									{ Title = _ts(bx or "Katalyst"), Description = _ts(by or ""), Time = _tn(bz) or 3.5, Type = bA }
								)
							end
						end
						ba = function(bx)
							if not aq or type(aq.Options) ~= "table" then
								return _F
							end
							if aq.Options[bx] ~= nil then
								return _F
							end
							if aq.Toggles and aq.Toggles[bx] ~= nil then
								return _F
							end
							return _T
						end
						bd = function(bx, by, bz)
							if not bx then
								return nil
							end
							if type(bx.Groupboxes) == "table" then
								for _, bA in _ip(bx.Groupboxes) do
									if bA and bA.Name == by then
										return bA
									end
								end
							end
							if type(bx.AddGroupbox) == "function" then
								return bx:AddGroupbox(by, bz)
							end
							return nil
						end
						be = function(bx, by, bz)
							if not bx or type(bx.AddToggle) ~= "function" or not ba(by) then
								return nil
							end
							return bx:AddToggle(by, bz)
						end
						bf = function(bx, by, bz)
							if not bx or type(bx.AddSlider) ~= "function" or not ba(by) then
								return nil
							end
							return bx:AddSlider(by, bz)
						end
						bg = function(bx, by, bz)
							if not bx or type(bx.AddDropdown) ~= "function" or not ba(by) then
								return nil
							end
							return bx:AddDropdown(by, bz)
						end
						bh = function(bx, by, bz)
							if not bx or type(bx.AddInput) ~= "function" or not ba(by) then
								return nil
							end
							return bx:AddInput(by, bz)
						end
						bi = function(bx, by, bz)
							if not bx or type(bx.AddColorPicker) ~= "function" or not ba(by) then
								return nil
							end
							return bx:AddColorPicker(by, bz)
						end
						local bx = {}
						bj = function(by, bz, bA)
							if not by or type(by.AddButton) ~= "function" or bx[bz] then
								return nil
							end
							bx[bz] = _T
							return by:AddButton(bA)
						end
						bk = function()
							local by = aN and aN.Character or nil
							if not by or not by.Parent then
								return nil, nil, nil
							end
							local bz = by:FindFirstChildOfClass("Humanoid")
							local bA = by:FindFirstChild("HumanoidRootPart") or by.PrimaryPart
							if not bz or not bA or bz.Health <= 0 then
								return nil, nil, nil
							end
							return by, bz, bA
						end
						bl = function(by)
							if not by or _tf(by) ~= "Instance" or not by.Parent then
								return nil
							end
							if by:IsA("BasePart") then
								return by.Position
							end
							if by:IsA("Attachment") then
								return by.WorldPosition
							end
							if by:IsA("Model") then
								local p = by:FindFirstChild("HumanoidRootPart")
									or by.PrimaryPart
									or by:FindFirstChild("Handle")
									or by:FindFirstChildWhichIsA("BasePart")
								if p then
									return p.Position
								end
								local ok, bz = _pc(by.GetPivot, by)
								if ok and _tf(bz) == "CFrame" then
									return bz.Position
								end
							end
							local bz = by:FindFirstChildWhichIsA("BasePart", _T)
							return bz and bz.Position or nil
						end
						bm = function(by, bz)
							if type(ap.CombatHooksExt) == "table" and type(ap.CombatHooksExt.TweenTo) == "function" then
								return ap.CombatHooksExt.TweenTo(by, bz)
							end
							if type(BF.TweenTo) == "function" then
								BF.TweenTo(by, bz)
								return _T
							end
							return _F
						end
						bn = function()
							if
								type(ap.CombatHooksExt) == "table"
								and type(ap.CombatHooksExt.CancelTween) == "function"
							then
								ap.CombatHooksExt.CancelTween()
							elseif type(BF.StopTween) == "function" then
								BF.StopTween()
							end
						end
						bo = function()
							return (type(Drawing) == "table" or type(Drawing) == "userdata")
								and type(Drawing.new) == "function"
						end
						bq = function(by, bz)
							if not bo() then
								return nil
							end
							local ok, bA = _pc(Drawing.new, by)
							if not ok or not bA then
								return nil
							end
							if type(bz) == "table" then
								for k, v in _pr(bz) do
									_pc(function()
										bA[k] = v
									end)
								end
							end
							return bA
						end
						br = function(by)
							if not by then
								return
							end
							if type(by.Remove) == "function" then
								_pc(by.Remove, by)
							elseif type(by.Destroy) == "function" then
								_pc(by.Destroy, by)
							end
						end
						bs = function()
							local by = aW("gethui")
							if type(by) == "function" then
								local ok, ui = _pc(by)
								if ok and ui then
									return ui
								end
							end
							if aS then
								local bz = _pc(function()
									local bA = _iw("Folder")
									bA.Parent = aS
									bA:Destroy()
								end)
								if bz then
									return aS
								end
							end
							return aN and aN:FindFirstChildOfClass("PlayerGui") or nil
						end
						S.Module04Conns = S.Module04Conns or {}
						bt = function(by)
							if by then
								_tin(S.Module04Conns, by)
							end
							return by
						end
						bu = function()
							for i = #S.Module04Conns, 1, -1 do
								local c = S.Module04Conns[i]
								S.Module04Conns[i] = nil
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
							end
						end
						local by = {
							FruitNotifier = _F,
							SniperCheckAdvanced = _F,
							BringFruitMode = _F,
							AutoDropFruit = _F,
							AutoGetCheapFruits = _F,
							RainFruits = _F,
							SpamRodZ = _F,
							FishCastTimeout = 16,
							FishReelDelay = 0.25,
							SelectedFishSpot = "Tiki Outpost Dock",
							AimSkipTeam = _T,
							AimShowFOV = _F,
							AimFOVRadius = 160,
							AimPrediction = _T,
							AimSmoothness = 1,
							AimPart = "HumanoidRootPart",
							InfSoru = _F,
							HakiStage = 5,
							UnlockAllPortals = _F,
							ESP_PlayerColor = _cr(255, 95, 95),
							ESP_Boxes = _T,
							ESP_Chams = _F,
							ESP_Tracers = _F,
							ESP_ShowLocal = _F,
							ESP_MaxDist = 4500,
							ESP_TextSize = 13,
							ESP_LegendarySword = _F,
							ESP_HakiColor = _F,
							ESP_AdvancedDealer = _F,
							RemoveLava = _F,
							DisableHitVFX = _F,
							RevealMirageGear = _F,
							SelectedServerJob = "",
							SelectedServerLabel = "",
						}
						for k, v in _pr(by) do
							if S[k] == nil then
								S[k] = v
							end
						end
						S.FruitState = S.FruitState
							or {
								SeenWorldFruits = {},
								LastRandomAt = 0,
								LastSniperAt = 0,
								LastStoreAt = 0,
								LastDropAt = 0,
								LastCheapLoadAt = 0,
								LastStockReport = "Not fetched yet",
								LastStockFetchedAt = 0,
								RainParts = {},
								LastRainTick = 0,
							}
						S.FishingState = S.FishingState
							or {
								Phase = "Idle",
								StatusText = "Idle",
								CastAt = 0,
								LastBaitAt = 0,
								LastSellAt = 0,
								LastQuestAt = 0,
								LastRodSkillAt = 0,
								Catches = 0,
							}
						S.CombatState = S.CombatState
							or {
								MousePos = nil,
								CurrentTarget = nil,
								FOVCircle = nil,
								LastPlayerQuestAt = 0,
								LastPvpCheckAt = 0,
								LastAllyAt = 0,
								LastStatsAt = 0,
								LastHakiAt = 0,
							}
						S.VisualSaved = S.VisualSaved
							or { Lighting = nil, Atmosphere = {}, WaterSize = nil, LowCPUApplied = _F, RTXEffects = {}, LavaHidden = {} }
						S.ESP04 = S.ESP04
							or {
								PlayerDrawings = {},
								Highlights = {},
								WorldDrawings = {},
								WorldCache = {},
								Billboards = {},
								LastWorldScanAt = 0,
								LastSwordCheckAt = 0,
								SwordDealerStatus = "Checking...",
							}
						S.ServerHopState = S.ServerHopState
							or {
								Servers = {},
								ServerLookup = {},
								LastFetchAt = 0,
								LastAdminCheckAt = 0,
								AlertedAdmins = {},
								LastHopAttemptAt = 0,
							}
					end
					do
						local bw = S.FruitState
						local bx = {
							"Rocket-Rocket",
							"Spin-Spin",
							"Chop-Chop",
							"Blade-Blade",
							"Spring-Spring",
							"Bomb-Bomb",
							"Smoke-Smoke",
							"Spike-Spike",
							"Flame-Flame",
							"Falcon-Falcon",
							"Ice-Ice",
							"Sand-Sand",
							"Dark-Dark",
							"Ghost-Ghost",
							"Diamond-Diamond",
							"Light-Light",
							"Rubber-Rubber",
							"Barrier-Barrier",
						}
						local by = _cf(-5097.21, 314.55, -2992.54)
						local function bz(bA)
							local s = a6(bA)
							if s == "" then
								return ""
							end
							local bB = s:gsub("%s+Fruit$", ""):gsub("^%s*(.-)%s*$", "%1")
							if bB:find("-", 1, _T) then
								return bB
							end
							for _, bC in _ip(ax.Fruits or {}) do
								local bD = bC:match("^([^%-]+)")
								if bD and bD:lower() == bB:lower() then
									return bC
								end
							end
							return bB
						end
						local function bA(bB)
							if not bB or _tf(bB) ~= "Instance" or not bB.Parent then
								return _F
							end
							if bB:IsA("Tool") then
								if bB.ToolTip == "Blox Fruit" or bB.Name:find("Fruit", 1, _T) then
									return _T
								end
							elseif bB:IsA("Model") then
								if bB.Name:find("Fruit", 1, _T) and bB:FindFirstChild("Handle") then
									return _T
								end
							end
							return _F
						end
						function aO.BuildFruitStockReport()
							local bB = {}
							local bC = {}
							local bD, bE = _pc(function()
								return aX("GetFruits", _T)
							end)
							_tin(bB, "Advance Fruit Stock")
							if bD and type(bE) == "table" then
								local bF = _F
								for _, bG in _pr(bE) do
									if type(bG) == "table" and bG.OnSale then
										bF = _T
										local bH = _sf("%s - $%s", _ts(bG.Name), a9(bG.Price or 0))
										_tin(bB, bH)
										_tin(bC, bG)
									end
								end
								if not bF then
									_tin(bB, "- No fruit.")
								end
							else
								_tin(bB, "- Error while retrieving data.")
							end
							_tin(bB, "")
							_tin(bB, "Normal Fruit Stock")
							local bF = {}
							local bG, bH = _pc(function()
								return aX("GetFruits")
							end)
							if bG and type(bH) == "table" then
								local bI = _F
								for _, bJ in _pr(bH) do
									if type(bJ) == "table" and bJ.OnSale then
										bI = _T
										local bK = _sf("%s - $%s", _ts(bJ.Name), a9(bJ.Price or 0))
										_tin(bB, bK)
										_tin(bF, bJ)
									end
								end
								if not bI then
									_tin(bB, "- No fruit.")
								end
							else
								_tin(bB, "- Error while retrieving data.")
							end
							local bI = _tcc(bB, "\n")
							bw.LastStockReport = bI
							bw.LastStockFetchedAt = aV()
							return bI, bF, bC
						end
						function aO.GetStoredFruitsBelow(bB)
							local bC = _tn(bB) or 1000000
							local bD = a8(aX("getInventory"))
							local bE = {}
							for _, bF in _pr(bD) do
								if
									type(bF) == "table" and (bF.Type == "Blox Fruit" or _ts(bF.Name):find("-", 1, _T))
								then
									local bG = a7(bF.Price or bF.Value, 0)
									if bG > 0 and bG < bC then
										_tin(bE, { Name = bF.Name, Price = bG, Count = a7(bF.Count, 1) })
									end
								end
							end
							table.sort(bE, function(a, b)
								return a.Price < b.Price
							end)
							return bE
						end
						function aO.LoadCheapFruitFromStorage()
							local bB = aV()
							if (bB - (bw.LastCheapLoadAt or 0)) < 1.5 then
								return _F
							end
							bw.LastCheapLoadAt = bB
							local bC = aO.GetStoredFruitsBelow(1000000)
							if #bC > 0 then
								aX("LoadFruit", _ts(bC[1].Name))
								return _T
							end
							for _, bD in _ip(bx) do
								local bE = aX("LoadFruit", bD)
								if bE then
									return _T
								end
							end
							return _F
						end
						function aO.StepFruitSniper()
							local bB = S.SelectFruit
							if not S.AutoBuyFruitSniper or not bB or bB == "" then
								return _F
							end
							local bC = aV()
							if (bC - (bw.LastSniperAt or 0)) < 2.0 then
								return _F
							end
							bw.LastSniperAt = bC
							local bD = a8(aX("GetFruits"))
							for _, bE in _pr(bD) do
								if type(bE) == "table" and bE.OnSale and (bE.Name == bB or bz(bE.Name) == bB) then
									local bF = aX("PurchaseRawFruit", bE.Name, _F)
									a_(
										"Fruit Sniper",
										"Purchased " .. _ts(bE.Name) .. " from Normal Stock!",
										4,
										"Success"
									)
									return bF ~= nil
								end
							end
							if S.SniperCheckAdvanced then
								local bE = a8(aX("GetFruits", _T))
								for _, bF in _pr(bE) do
									if type(bF) == "table" and bF.OnSale and (bF.Name == bB or bz(bF.Name) == bB) then
										local bG = aX("PurchaseRawFruit", bF.Name, _T)
										a_(
											"Fruit Sniper",
											"Purchased " .. _ts(bF.Name) .. " from Advanced Stock!",
											4,
											"Success"
										)
										return bG ~= nil
									end
								end
							end
							return _F
						end
						function aO.StepRandomFruit()
							if not S.AutoRandomFruit then
								return _F
							end
							local bB = aV()
							if (bB - (bw.LastRandomAt or 0)) < 3.0 then
								return _F
							end
							bw.LastRandomAt = bB
							local bC = aX("Cousin", "Buy")
							if
								type(bC) == "string"
								and bC ~= ""
								and not bC:lower():find("wait")
								and not bC:lower():find("cooldown")
							then
								a_("Random Fruit", bC, 4, "Info")
							end
							return bC ~= nil
						end
						function aO.StepAutoStoreFruit()
							if not S.AutoStoreFruit then
								return _F
							end
							local bB = aV()
							if (bB - (bw.LastStoreAt or 0)) < 0.6 then
								return _F
							end
							bw.LastStoreAt = bB
							local bC = aN and aN.Character or nil
							local bp = aN and aN:FindFirstChild("Backpack") or nil
							local bD = _F
							for _, bE in _ip({ bC, bp }) do
								if bE then
									for _, bF in _ip(bE:GetChildren()) do
										if
											bF:IsA("Tool") and (
												bF.Name:find("Fruit", 1, _T) or bF.ToolTip == "Blox Fruit"
											)
										then
											local bG = bF:GetAttribute("OriginalName") or bz(bF.Name)
											if bG ~= "" then
												aX("StoreFruit", bG, bF)
												bD = _T
											end
										end
									end
								end
							end
							return bD
						end
						function aO.GetWorldFruits()
							local bB = {}
							if not aE then
								return bB
							end
							for _, bC in _ip(aE:GetChildren()) do
								if bA(bC) then
									local bD = bC:FindFirstChild("Handle") or bC:FindFirstChildWhichIsA("BasePart")
									if bD then
										_tin(bB, { model = bC, handle = bD })
									end
								end
							end
							return bB
						end
						function aO.StepCollectFruit()
							if not S.AutoCollectFruit then
								return _F
							end
							local _, _, bB = bk()
							if not bB then
								return _F
							end
							local bC = aO.GetWorldFruits()
							if #bC == 0 then
								return _F
							end
							table.sort(bC, function(a, b)
								return (a.handle.Position - bB.Position).Magnitude
									< (b.handle.Position - bB.Position).Magnitude
							end)
							local bD = bC[1]
							if S.BringFruitMode then
								_pc(function()
									bD.handle.CFrame = bB.CFrame
								end)
								a5(bB, bD.handle, 0)
							else
								bm(bD.handle.CFrame)
								if (bD.handle.Position - bB.Position).Magnitude <= 12 then
									a5(bB, bD.handle, 0)
								end
							end
							return _T
						end
						function aO.StepFruitNotifier()
							if not S.FruitNotifier or not aE then
								return
							end
							local _, _, bB = bk()
							local bC = bB and bB.Position or _V3.zero
							local bD = {}
							for _, bE in _ip(aO.GetWorldFruits()) do
								bD[bE.model] = _T
								if not bw.SeenWorldFruits[bE.model] then
									bw.SeenWorldFruits[bE.model] = _T
									local bF = _mf((bE.handle.Position - bC).Magnitude)
									a_("Devil Fruit Spawned!", _sf("%s (%dm away)", bE.model.Name, bF), 6, "Success")
								end
							end
							for bE in _pr(bw.SeenWorldFruits) do
								if not bD[bE] or not bE.Parent then
									bw.SeenWorldFruits[bE] = nil
								end
							end
						end
						function aO.DropFruitsFromBag()
							local bB, bC, bD = bk()
							local bp = aN and aN:FindFirstChild("Backpack") or nil
							if not bB or not bC or not bD then
								return _F
							end
							local bE = _F
							for _, bF in _ip({ bB, bp }) do
								if bF then
									for _, bG in _ip(bF:GetChildren()) do
										if bG:IsA("Tool") and bG.Name:find("Fruit", 1, _T) then
											_pc(function()
												if bG.Parent == bp then
													bC:EquipTool(bG)
												end
											end)
											local bH = bG:FindFirstChild("DropRemote") or bG:FindFirstChild("EatRemote")
											if bH and bH.Name == "DropRemote" then
												a2(bH)
											elseif not aX("DropFruit", bG:GetAttribute("OriginalName") or bG.Name) then
												_pc(function()
													bG.Parent = aE
													local h = bG:FindFirstChild("Handle")
													if h and h:IsA("BasePart") then
														h.CFrame = bD.CFrame * _cf(0, 0, -4)
													end
												end)
											end
											bE = _T
										end
									end
								end
							end
							return bE
						end
						function aO.StepDropFruits()
							if not S.AutoDropFruit then
								return _F
							end
							local bB = aV()
							if (bB - (bw.LastDropAt or 0)) < 0.8 then
								return _F
							end
							bw.LastDropAt = bB
							return aO.DropFruitsFromBag()
						end
						function aO.ClearRainFruits()
							for i = #bw.RainParts, 1, -1 do
								local p = bw.RainParts[i]
								bw.RainParts[i] = nil
								if p and p.Parent then
									_pc(p.Destroy, p)
								end
							end
						end
						function aO.StepRainFruits()
							if not S.RainFruits then
								if #bw.RainParts > 0 then
									aO.ClearRainFruits()
								end
								return
							end
							local _, _, bB = bk()
							if not bB or not aE then
								return
							end
							local bC = aV()
							if (bC - (bw.LastRainTick or 0)) < 0.2 then
								return
							end
							bw.LastRainTick = bC
							for i = #bw.RainParts, 1, -1 do
								local p = bw.RainParts[i]
								if not p or not p.Parent or (p.Position.Y < bB.Position.Y - 60) then
									if p and p.Parent then
										_pc(p.Destroy, p)
									end
									_trm(bw.RainParts, i)
								end
							end
							if #bw.RainParts >= 24 then
								return
							end
							local bD =
								{ _cr(255, 85, 95), _cr(95, 195, 255), _cr(255, 200, 65), _cr(175, 105, 255), _cr(
									95,
									245,
									145
								) }
							local bE = _iw("Part")
							bE.Name = "_KH_RainFruit"
							bE.Shape = Enum.PartType.Ball
							bE.Size = _vn(2.2, 2.2, 2.2)
							bE.Material = Enum.Material.Neon
							bE.Color = bD[math.random(1, #bD)]
							bE.CanCollide = _F
							bE.Anchored = _F
							bE.CFrame = bB.CFrame * _cf(math.random(-28, 28), math.random(28, 45), math.random(-28, 28))
							bE.Parent = aE
							_tin(bw.RainParts, bE)
						end
						function aO.TweenToAdvancedFruitDealer()
							local bB = aE and aE:FindFirstChild("NPCs")
							local bC = aF and aF:FindFirstChild("NPCs")
							for _, bD in _ip({ bB, bC }) do
								if bD then
									local bE = bD:FindFirstChild("Advanced Fruit Dealer")
									local bF = bE and bE:FindFirstChild("HumanoidRootPart")
									if bF then
										return bm(bF.CFrame)
									end
								end
							end
							return bm(by)
						end
						function aO.EquipAuraSkin(bB)
							local bC = bB or S.SelectAuraSkin or "Winter Sky"
							return aZ(
								"RF/FruitCustomizerRF",
								{ StorageName = bC, Type = "AuraSkin", Context = "Equip" }
							)
						end
						local bB = ay.StepRaidsAndFruits
						function ay.StepRaidsAndFruits()
							if S.AutoGetCheapFruits then
								aO.LoadCheapFruitFromStorage()
							end
							if type(bB) == "function" then
								bB()
							end
							aO.StepFruitSniper()
							aO.StepRandomFruit()
							aO.StepAutoStoreFruit()
							aO.StepCollectFruit()
							aO.StepDropFruits()
						end
					end
					do
						local bw = { "Fishing Rod", "Gold Rod", "Shark Rod", "Shell Rod", "Treasure Rod" }
						local bx = {
							"Basic Bait",
							"Kelp Bait",
							"Good Bait",
							"Abyssal Bait",
							"Frozen Bait",
							"Epic Bait",
							"Carnivore Bait",
						}
						local by = {
							[1] = {
								{ Name = "Starter Pirate Docks", CFrame = _cf(1055, 16, 1445) },
								{ Name = "Middle Town Pier", CFrame = _cf(-765, 10, 1685) },
								{ Name = "Jungle Shore", CFrame = _cf(-1520, 12, 160) },
								{ Name = "Frozen Village Iceberg", CFrame = _cf(1120, 12, -1385) },
								{ Name = "Marine Fortress Pier", CFrame = _cf(-4980, 22, 4290) },
								{ Name = "Fountain City Coast", CFrame = _cf(5130, 15, 4050) },
							},
							[2] = {
								{ Name = "Kingdom of Rose Dock", CFrame = _cf(-455, 15, 1985) },
								{ Name = "Green Zone Pier", CFrame = _cf(-2280, 15, -2455) },
								{ Name = "Hot and Cold Shore", CFrame = _cf(-5850, 15, -4990) },
								{ Name = "Cursed Ship Waters", CFrame = _cf(910, 15, 32900) },
								{ Name = "Ice Castle Lagoon", CFrame = _cf(5490, 18, -6180) },
							},
							[3] = {
								{ Name = "Port Town Pier", CFrame = _cf(-355, 12, 5450) },
								{ Name = "Hydra Island Docks", CFrame = _cf(5295, 15, 295) },
								{ Name = "Floating Turtle Shore", CFrame = _cf(-11890, 18, -9420) },
								{ Name = "Haunted Castle Dock", CFrame = _cf(-9490, 18, 5620) },
								{ Name = "Cake Island Coast", CFrame = _cf(-1880, 15, -11850) },
								{ Name = "Tiki Outpost Pier", CFrame = _cf(-16125, 15, 420) },
								{ Name = "Submerged Island Pool", CFrame = _cf(-16890, 15, -1820) },
							},
						}
						local bz = S.FishingState
						local function bA()
							local bB = aF and aF:FindFirstChild("FishReplicated")
							if bB then
								local bC = bB:FindFirstChild("FishingRequest")
								if bC and bC:IsA("RemoteFunction") then
									return bC
								end
							end
							return nil
						end
						function aO.GetFishingSpots(bB)
							local bC = _tn(bB) or (BF and BF.Sea) or 1
							return by[bC] or by[1]
						end
						function aO.GetFishingSpotCFrame(bB)
							local bC = a6(bB)
							for _, bD in _pr(by) do
								for _, bE in _ip(bD) do
									if bE.Name == bC then
										return bE.CFrame
									end
								end
							end
							return nil
						end
						function aO.FindEquippedOrBackpackRod(bB)
							local bC, _, bD = bk()
							local bE = aN and aN:FindFirstChild("Backpack")
							local bF = a6(bB ~= nil and bB or S.SelectedRod)
							local function bG(bH)
								if not bH or not bH:IsA("Tool") then
									return _F
								end
								if bF ~= "" and bH.Name == bF then
									return _T
								end
								local bI = bH.Name:lower()
								if bI:find("rod", 1, _T) then
									return _T
								end
								for _, bJ in _ip(bw) do
									if bH.Name == bJ then
										return _T
									end
								end
								return _F
							end
							if bC then
								for _, bH in _ip(bC:GetChildren()) do
									if bG(bH) then
										return bH, _T
									end
								end
							end
							if bE and bD then
								for _, bH in _ip(bE:GetChildren()) do
									if bG(bH) then
										return bH, _F
									end
								end
							end
							return nil, _F
						end
						function aO.EnsureFishingRodEquipped()
							local _, _, bB = bk()
							if not bB then
								return nil
							end
							local bC, bD = aO.FindEquippedOrBackpackRod(S.SelectedRod)
							if not bC then
								local bE = a6(S.SelectedRod)
								if bE ~= "" and (aV() - (bz.LastRodLoadAt or 0)) > 2.5 then
									bz.LastRodLoadAt = aV()
									aX("LoadItem", bE)
								end
								return nil
							end
							if not bD then
								_pc(function()
									bB:EquipTool(bC)
								end)
							end
							return bC
						end
						function aO.GetAvailableBaits()
							return bx
						end
						function aO.GetAvailableRods()
							return bw
						end
						function aO.GetFishingTargetPosition()
							local bB, bC = bk()
							if not bC then
								return _vn(0, 0, 0)
							end
							local bD = aO.GetFishingSpotCFrame(S.SelectedFishingSpot)
							if bD then
								return (bD * _cf(0, -6, -18)).Position
							end
							local bE = bC.CFrame.LookVector
							local bF = bC.Position + bE * 20
							return _vn(bF.X, _mn(bF.Y - 4, 2), bF.Z)
						end
						function aO.DetectFishingBite()
							local bB, bC = bk()
							local bD = aN and aN:FindFirstChild("PlayerGui")
							if bD then
								for _, bE in _ip({ "FishingGui", "Fishing", "FishGui", "Main" }) do
									local bF = bD:FindFirstChild(bE)
									if bF then
										for _, bG in _ip(bF:GetDescendants()) do
											local bH = bG.Name:lower()
											if
												(
													bH:find("bite", 1, _T)
													or bH:find("reel", 1, _T)
													or bH:find("catch", 1, _T)
													or bH:find("exclamation", 1, _T)
												) and (bG:IsA("GuiObject") and bG.Visible)
											then
												return _T, "gui"
											end
										end
									end
								end
							end
							if bB then
								local bE = aO.FindEquippedOrBackpackRod()
								if bE then
									local bF = bE:FindFirstChild("Bobber", _T) or bE:FindFirstChild("Hook", _T)
									if bF then
										if
											bF:GetAttribute("Biting") == _T
											or bF:GetAttribute("HasFish") == _T
											or bF:GetAttribute("Caught") == _T
										then
											return _T, "attr"
										end
										local bG = bF:FindFirstChild("Splash")
											or bF:FindFirstChild("Bite")
											or bF:FindFirstChild("Exclamation")
										if bG then
											return _T, "fx"
										end
									end
								end
							end
							if aE and aN then
								local bE = aE:FindFirstChild("FishingBobbers") or aE:FindFirstChild("Bobbers")
								if bE then
									for _, b in _ip(bE:GetChildren()) do
										local bF = b:GetAttribute("Owner") or b:GetAttribute("Player")
										if bF == aN.Name or b.Name:find(aN.Name, 1, _T) then
											if b:GetAttribute("Biting") == _T or b:GetAttribute("Hooked") == _T then
												return _T, "world_attr"
											end
											if b:FindFirstChild("Splash") or b:FindFirstChild("BiteIndicator") then
												return _T, "world_fx"
											end
										end
									end
								end
							end
							return _F, nil
						end
						function aO.SpamRodZSkill()
							local bB = bk()
							if not bB then
								return _F
							end
							local bC = aO.FindEquippedOrBackpackRod()
							if not bC then
								return _F
							end
							local bD = aV()
							if (bD - (bz.LastRodSkillAt or 0)) < 0.75 then
								return _F
							end
							bz.LastRodSkillAt = bD
							local bE = bC:FindFirstChildOfClass("RemoteEvent") or bC:FindFirstChild("RemoteEvent")
							if bE then
								_pc(function()
									bE:FireServer("Z", aO.GetFishingTargetPosition())
								end)
							end
							if aR then
								_pc(function()
									aR:SendKeyEvent(_T, Enum.KeyCode.Z, _F, game)
									_tkw(0.04)
									aR:SendKeyEvent(_F, Enum.KeyCode.Z, _F, game)
								end)
							end
							return _T
						end
						function aO.StepFishingCastAndReel()
							if not S.AutoFishing then
								bz.State = "Idle"
								return _F
							end
							local bB, bC = bk()
							if not bB or not bC then
								return _F
							end
							if S.SelectedFishingSpot and S.SelectedFishingSpot ~= "" and S.AutoTeleportFishingSpot then
								local bD = aO.GetFishingSpotCFrame(S.SelectedFishingSpot)
								if bD and (bC.Position - bD.Position).Magnitude > 22 then
									bm(bD)
									return _F
								end
							end
							local bD = aO.EnsureFishingRodEquipped()
							if not bD then
								bz.State = "NeedRod"
								return _F
							end
							local bE = bA()
							local bF = aV()
							local bG = a6(S.SelectedBait)
							if bG == "" then
								bG = "Basic Bait"
							end
							local bH, bI = aO.DetectFishingBite()
							if bH then
								bz.State = "Reeling"
								if bE then
									_pc(function()
										bE:InvokeServer("Reel", { Success = _T, Perfect = _T, Reason = bI })
									end)
									_pc(function()
										bE:InvokeServer("Catch")
									end)
								end
								local bJ = bD:FindFirstChildOfClass("RemoteEvent")
								if bJ then
									_pc(function()
										bJ:FireServer("Reel")
									end)
								end
								bz.LastReelAt = bF
								bz.CastActive = _F
								bz.TotalReels = (bz.TotalReels or 0) + 1
								return _T
							end
							local bJ = bF - (bz.LastCastAt or 0)
							if bz.CastActive and bJ >= 4.2 and (bF - (bz.LastReelAt or 0)) >= 1.2 then
								if bE then
									_pc(function()
										bE:InvokeServer("Reel", { Success = _T })
									end)
								end
								bz.LastReelAt = bF
								bz.CastActive = _F
								return _T
							end
							if not bz.CastActive or bJ >= 5.5 then
								bz.State = "Casting"
								bz.LastCastAt = bF
								bz.CastActive = _T
								local bK = aO.GetFishingTargetPosition()
								if bE then
									_pc(function()
										bE:InvokeServer("StartCasting", { Position = bK, Bait = bG, Rod = bD.Name })
									end)
									_pc(function()
										bE:InvokeServer("Cast", { Position = bK, Power = 1, Bait = bG })
									end)
								end
								local bL = bD:FindFirstChildOfClass("RemoteEvent")
								if bL then
									_pc(function()
										bL:FireServer("Cast", bK, bG)
									end)
								end
								if S.AutoFishingSpamZ then
									aO.SpamRodZSkill()
								end
								return _T
							end
							return _F
						end
						function aO.StepBuyBait()
							if not S.AutoBuyBait then
								return _F
							end
							local bB = aV()
							if (bB - (bz.LastBaitBuyAt or 0)) < 4.0 then
								return _F
							end
							bz.LastBaitBuyAt = bB
							local bC = a6(S.SelectedBait)
							if bC == "" then
								bC = "Basic Bait"
							end
							local ok, bD = _pc(function()
								return aZ("RF/Craft", "Craft", bC, { Amount = _tn(S.BaitBuyAmount) or 1 })
							end)
							if not ok or bD == nil then
								aX("BuyBait", bC)
							end
							return _T
						end
						function aO.StepSellFish()
							if not S.AutoSellFish then
								return _F
							end
							local bB = aV()
							if (bB - (bz.LastSellAt or 0)) < 5.0 then
								return _F
							end
							bz.LastSellAt = bB
							local ok, bC = _pc(function()
								return aZ("RF/JobsRemoteFunction", "SellFish")
							end)
							if not ok or bC == nil then
								_pc(function()
									aZ("RF/JobsRemoteFunction", "Angler", "SellAllFish")
								end)
							end
							return _T
						end
						function aO.StepFishingQuest()
							if not S.AutoFishingQuest then
								return _F
							end
							local bB = aV()
							if (bB - (bz.LastQuestAt or 0)) < 4.5 then
								return _F
							end
							bz.LastQuestAt = bB
							_pc(function()
								aZ("RF/JobsRemoteFunction", "Angler", "FinishQuest")
							end)
							_pc(function()
								aZ("RF/JobsRemoteFunction", "Angler", "GetQuest")
							end)
							return _T
						end
						function aO.TeleportToSelectedFishingSpot()
							local bB = aO.GetFishingSpotCFrame(S.SelectedFishingSpot)
							if not bB then
								local bC = aO.GetFishingSpots()
								bB = bC[1] and bC[1].CFrame
							end
							if bB then
								bm(bB)
								return _T
							end
							return _F
						end
						function ay.StepFishing()
							aO.StepFishingQuest()
							aO.StepBuyBait()
							aO.StepSellFish()
							aO.StepFishingCastAndReel()
						end
					end
					do
						local bw = S.CombatState
						local bx = nil
						local function by()
							if bx or not bo() then
								return bx
							end
							bx = bq(
								"Circle",
								{
									Visible = _F,
									Thickness = 1.5,
									NumSides = 64,
									Radius = _tn(S.AimFOVRadius) or 180,
									Color = _cr(115, 225, 255),
									Transparency = 0.8,
									Filled = _F,
								}
							)
							bw.FovCircle = bx
							return bx
						end
						function aO.DestroyAimbotDrawings()
							if bx then
								br(bx)
								bx = nil
								bw.FovCircle = nil
							end
						end
						function aO.GetPlayerNamesList(bz)
							local bA = {}
							if not aD then
								return bA
							end
							for _, bB in _ip(aD:GetPlayers()) do
								if bz or bB ~= aN then
									_tin(bA, bB.Name)
								end
							end
							table.sort(bA)
							return bA
						end
						function aO.ResolvePlayerByName(bz)
							local bA = a6(bz)
							if bA == "" or not aD then
								return nil
							end
							local bB = aD:FindFirstChild(bA)
							if bB and bB:IsA("Player") then
								return bB
							end
							local bC = bA:lower()
							for _, bD in _ip(aD:GetPlayers()) do
								if bD.Name:lower():find(bC, 1, _T) or bD.DisplayName:lower():find(bC, 1, _T) then
									return bD
								end
							end
							return nil
						end
						function aO.IsPlayerAlly(bz)
							if not bz or bz == aN then
								return _T
							end
							if aN and aN.Team and bz.Team and aN.Team == bz.Team then
								if _ts(aN.Team.Name) == "Marines" then
									return _T
								end
							end
							local bA = aN and aN:FindFirstChild("Allies")
							if bA and bA:FindFirstChild(bz.Name) then
								return _T
							end
							return _F
						end
						function aO.IsPlayerAlive(bz)
							if not bz or not bz.Character then
								return _F
							end
							local bA = bz.Character
							local bB = bA:FindFirstChildOfClass("Humanoid")
							local bC = bA:FindFirstChild("HumanoidRootPart")
							if not bB or not bC or bB.Health <= 0 then
								return _F
							end
							if bA:FindFirstChildOfClass("ForceField") and S.AimIgnoreForceField then
								return _F
							end
							return _T
						end
						function aO.GetAimTargetPlayer()
							if not aD then
								return nil, nil
							end
							local _, bz = bk()
							if not bz then
								return nil, nil
							end
							local bA = aE and aE.CurrentCamera
							local bB = a6(S.AimTargetPart)
							if bB == "" then
								bB = "HumanoidRootPart"
							end
							if not S.AimbotClosest and S.SelectPlayer and S.SelectPlayer ~= "" then
								local bC = aO.ResolvePlayerByName(S.SelectPlayer)
								if bC and bC ~= aN and aO.IsPlayerAlive(bC) then
									if not (S.AimSkipTeam and aO.IsPlayerAlly(bC)) then
										local bD = bC.Character:FindFirstChild(bB)
											or bC.Character:FindFirstChild("HumanoidRootPart")
										if bD then
											return bC, bD
										end
									end
								end
								return nil, nil
							end
							local bC = _tn(S.AimMaxRange) or 1500
							local bD = _tn(S.AimFOVRadius) or 220
							local bE = (S.AimUseFOV ~= _F) and bA ~= nil
							local bF = bA and _v2(bA.ViewportSize.X * 0.5, bA.ViewportSize.Y * 0.5) or nil
							local bG, bH, bI = nil, nil, math.huge
							for _, bJ in _ip(aD:GetPlayers()) do
								if bJ ~= aN and aO.IsPlayerAlive(bJ) then
									if not (S.AimSkipTeam and aO.IsPlayerAlly(bJ)) then
										local bK = bJ.Character:FindFirstChild(bB)
											or bJ.Character:FindFirstChild("HumanoidRootPart")
										if bK then
											local bL = (bK.Position - bz.Position).Magnitude
											if bL <= bC then
												if bE and bA and bF then
													local bM, bN = bA:WorldToViewportPoint(bK.Position)
													if bN and bM.Z > 0 then
														local bO = (_v2(bM.X, bM.Y) - bF).Magnitude
														if bO <= bD and bO < bI then
															bI = bO
															bG = bJ
															bH = bK
														end
													end
												elseif bL < bI then
													bI = bL
													bG = bJ
													bH = bK
												end
											end
										end
									end
								end
							end
							return bG, bH
						end
						function aO.GetPredictedAimPosition(bz)
							if not bz then
								return nil
							end
							local bA = bz.Position
							local bB = _tn(S.AimPrediction) or 0.12
							if bB > 0 then
								local bC = bz.AssemblyLinearVelocity or _vn(0, 0, 0)
								bA = bA + bC * bB
							end
							return bA
						end
						function aO.UpdateSilentAimState()
							local bz, bA = aO.GetAimTargetPlayer()
							local bB = (S.AimbotSkills or S.AimbotGuns) and bz ~= nil and bA ~= nil
							local bC = bB and aO.GetPredictedAimPosition(bA) or nil
							bw.AimTarget = bz
							bw.AimPart = bA
							bw.AimPosition = bC
							local bD = ap.CombatHooksExt
							if bD and type(bD.BuildSilentAimTarget) == "function" then
								_pc(function()
									bD.BuildSilentAimTarget(S.AimbotSkills or S.AimbotGuns, bz, bA, bC)
								end)
							end
							if type(au) == "table" then
								au.ZeroHubSilentAimPos = bC
								au.ZeroHubSilentAimEnabled = bB
							end
							return bz, bA, bC
						end
						function aO.StepCameraAimbot(dt)
							local bz = aE and aE.CurrentCamera
							local bA = by()
							if bA then
								local bB = S.ShowAimFOV
									and (S.AimbotCamera or S.AimbotSkills or S.AimbotGuns)
									and bz ~= nil
								bA.Visible = bB and _T or _F
								if bB and bz then
									bA.Position = _v2(bz.ViewportSize.X * 0.5, bz.ViewportSize.Y * 0.5)
									bA.Radius = _tn(S.AimFOVRadius) or 220
								end
							end
							if not S.AimbotCamera or not bz then
								return _F
							end
							if S.AimCameraRequireHold and aI then
								local bB = aI:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
								if not bB then
									return _F
								end
							end
							local _, bB = aO.GetAimTargetPlayer()
							if not bB then
								return _F
							end
							local bC = aO.GetPredictedAimPosition(bB)
							if not bC then
								return _F
							end
							local bD = _mc(_tn(S.AimCameraSmooth) or 0.35, 0.05, 1.0)
							local bE = _CF.lookAt(bz.CFrame.Position, bC)
							bz.CFrame = bz.CFrame:Lerp(bE, _mc(bD * _mx((dt or 0.016) * 60, 1), 0.08, 1.0))
							return _T
						end
						function aO.SpectateSelectedPlayer(bz)
							local bA = aE and aE.CurrentCamera
							if not bA then
								return _F
							end
							local bB = bz
							if bB == nil then
								bB = S.SpectatePlayer
							end
							if not bB then
								local _, _, bC = bk()
								if bC and bA.CameraSubject ~= bC then
									bA.CameraSubject = bC
								end
								bw.Spectating = _F
								return _F
							end
							local bC = aO.ResolvePlayerByName(S.SelectPlayer)
							if bC and bC.Character then
								local bD = bC.Character:FindFirstChildOfClass("Humanoid")
								if bD then
									bA.CameraSubject = bD
									bw.Spectating = _T
									return _T
								end
							end
							return _F
						end
						function aO.TeleportToSelectedPlayer()
							local bz = aO.ResolvePlayerByName(S.SelectPlayer)
							if not bz or not bz.Character then
								a_("Teleport Player", "Target player not found or not spawned.", 3, "Warning")
								return _F
							end
							local bA = bz.Character:FindFirstChild("HumanoidRootPart")
							if not bA then
								return _F
							end
							bm(bA.CFrame * _cf(0, 4, 4))
							return _T
						end
						function aO.StepPlayerHunter()
							if not S.AutoTakePlayerQuest and not S.AutoKillPlayerQuest then
								return _F
							end
							local bz = aV()
							local bA = aN and aN:FindFirstChild("PlayerGui")
							local bB = bA and bA:FindFirstChild("Main") and bA.Main:FindFirstChild("Quest")
							local bC = bB and bB.Visible
							if S.AutoTakePlayerQuest and not bC and (bz - (bw.LastHunterQuestAt or 0)) >= 2.5 then
								bw.LastHunterQuestAt = bz
								local bD = aX("PlayerHunter")
								if type(bD) == "string" and bD ~= "" then
									bw.PlayerHunterTargetName = bD
								end
							end
							if S.AutoKillPlayerQuest and aD then
								local bD = a6(bw.PlayerHunterTargetName)
								if bB and bB.Visible then
									local bE = bB:FindFirstChild("Container")
									local bF = bE
										and bE:FindFirstChild("QuestTitle")
										and bE.QuestTitle:FindFirstChild("Title")
									if bF and bF:IsA("TextLabel") then
										local bG = _ts(bF.Text):match("Defeat%s+([%w_]+)")
										if bG and bG ~= "" then
											bD = bG
											bw.PlayerHunterTargetName = bG
										end
									end
								end
								local bE = bD ~= "" and aO.ResolvePlayerByName(bD) or nil
								if bE and aO.IsPlayerAlive(bE) then
									local bF = bE.Character:FindFirstChild("HumanoidRootPart")
									local _, bG = bk()
									if bF and bG then
										local bH = (bF.Position - bG.Position).Magnitude
										if bH > 35 then
											bm(bF.CFrame * _cf(0, 8, 6))
										else
											bG.CFrame = bF.CFrame * _cf(0, 6, 4)
											if aN:GetAttribute("PvpDisabled") then
												aX("EnablePvp")
											end
										end
										return _T
									end
								end
							end
							return _F
						end
						function aO.StepAutoPvpAndAlly()
							local bz = aV()
							if S.AutoEnablePvP and (bz - (bw.LastPvpAt or 0)) >= 2.0 then
								bw.LastPvpAt = bz
								local bA = aN and aN:FindFirstChild("PlayerGui")
								local bB = bA and bA:FindFirstChild("Main") and bA.Main:FindFirstChild("PvpDisabled")
								if bB and bB.Visible then
									aX("EnablePvp")
								end
							end
							if S.AutoAcceptAlly and (bz - (bw.LastAllyAt or 0)) >= 2.5 and aD then
								bw.LastAllyAt = bz
								local bA = aN and aN:FindFirstChild("PlayerGui")
								local bB = bA and bA:FindFirstChild("Main") and bA.Main:FindFirstChild("AllyRequest")
								if bB and bB.Visible then
									local bC = bB:GetAttribute("Sender") or bB:GetAttribute("Player")
									if bC then
										aX("AcceptAlly", _ts(bC))
									end
								end
							end
						end
					end
					do
						local bw = S.CombatState
						function aO.GetStatPointsAvailable()
							local bx = aN and aN:FindFirstChild("Data")
							local by = bx and bx:FindFirstChild("Points")
							return by and _tn(by.Value) or 0
						end
						function aO.RefundStatPoints()
							return aX("BlackbeardReward", "Refund", "2")
						end
						function aO.StepAutoStats()
							if not S.AutoStats then
								return _F
							end
							local bx = aV()
							if (bx - (bw.LastStatsAt or 0)) < 0.35 then
								return _F
							end
							local by = aO.GetStatPointsAvailable()
							if by <= 0 then
								return _F
							end
							bw.LastStatsAt = bx
							local bz = aN and aN:FindFirstChild("Data")
							local bA = bz and bz:FindFirstChild("Stats")
							local bB = {
								{ Flag = "StatMelee", RemoteName = "Melee" },
								{ Flag = "StatDefense", RemoteName = "Defense" },
								{ Flag = "StatSword", RemoteName = "Sword" },
								{ Flag = "StatGun", RemoteName = "Gun" },
								{ Flag = "StatDemonFruit", RemoteName = "Demon Fruit" },
							}
							local bC = _mn(by, _tn(S.StatBatchSize) or 3)
							local bD = _F
							for _, bE in _ip(bB) do
								if S[bE.Flag] and by > 0 then
									local bF = bA and bA:FindFirstChild(bE.RemoteName)
									local bG = bF and bF:FindFirstChild("Level") and _tn(bF.Level.Value) or 0
									local bH = _tn(S.StatMaxLevel) or 2800
									if bG < bH then
										local bI = _mn(bC, by, bH - bG)
										if bI > 0 then
											aX("AddPoint", bE.RemoteName, bI)
											by = by - bI
											bD = _T
										end
									end
								end
							end
							return bD
						end
						function aO.StepHakiAndRaces()
							local bx = bk()
							if not bx then
								return _F
							end
							local by = aV()
							local bz = ap.CombatHooksExt
							if bz and type(bz.StepHakiAndRaces) == "function" then
								_pc(bz.StepHakiAndRaces)
							end
							if
								S.AutoHaki
								and not bx:FindFirstChild("HasBuso")
								and (by - (bw.LastBusoAt or 0)) >= 1.2
							then
								bw.LastBusoAt = by
								aX("Buso")
							end
							if S.AutoKen and (by - (bw.LastKenAt or 0)) >= 1.5 then
								local bA = aN:GetAttribute("KenActive")
								if not bA then
									bw.LastKenAt = by
									aY("Ken", _T)
								end
							end
							if S.AutoRaceV3 and (by - (bw.LastV3At or 0)) >= 2.0 then
								bw.LastV3At = by
								aY("ActivateAbility")
							end
							if S.AutoRaceV4 and (by - (bw.LastV4At or 0)) >= 2.0 then
								bw.LastV4At = by
								local bA = bx:FindFirstChild("RaceEnergy")
								local bB = bx:FindFirstChild("RaceTransformed")
								if bA and bA.Value >= 1 and (not bB or not bB.Value) then
									local bC = aN and aN:FindFirstChild("Backpack")
									local bD = (bx:FindFirstChild("Awakening"))
										or (bC and bC:FindFirstChild("Awakening"))
									if bD then
										local bE = bD:FindFirstChild("RemoteFunction")
										if bE then
											_pc(function()
												bE:InvokeServer(_T)
											end)
										end
									end
								end
							end
							if S.HakiStage and _tn(S.HakiStage) and (by - (bw.LastHakiStageAt or 0)) >= 5.0 then
								local bA = _mc(_mf(_tn(S.HakiStage)), 0, 5)
								if bw.AppliedHakiStage ~= bA then
									bw.LastHakiStageAt = by
									bw.AppliedHakiStage = bA
									aX("SetHakiStage", bA)
								end
							end
							return _T
						end
						function aO.StepEnergyAndMobility(dt)
							local bx, by, bz = bk()
							if not bx or not by or not bz then
								return _F
							end
							if S.InfiniteEnergy then
								local bA = bx:FindFirstChild("Energy")
								if bA and bA:IsA("NumberValue") then
									local bB = bA:GetAttribute("MaxEnergy") or bA.Value
									if bB < 100 then
										bB = 100
									end
									if bA.Value < bB then
										bA.Value = bB
									end
								end
							end
							if S.InfiniteGeppo then
								local bA = bx:FindFirstChild("SkyJumps") or aN:FindFirstChild("SkyJumps")
								if bA and bA:IsA("ValueBase") then
									bA.Value = 0
								end
								if bx:GetAttribute("GeppoCount") ~= nil then
									bx:SetAttribute("GeppoCount", 0)
								end
							end
							if S.InfiniteSoru then
								if bx:GetAttribute("SoruCooldown") ~= nil then
									bx:SetAttribute("SoruCooldown", 0)
								end
								local bA = bx:FindFirstChild("SoruCooldown")
								if bA and bA:IsA("NumberValue") then
									bA.Value = 0
								end
							end
							if S.WalkSpeedEnabled then
								local bA = _mc(_tn(S.WalkSpeed) or 100, 16, 450)
								if bz.WalkSpeed ~= bA then
									bz.WalkSpeed = bA
								end
								bw.SavedWalkSpeedActive = _T
							elseif bw.SavedWalkSpeedActive then
								bw.SavedWalkSpeedActive = _F
								bz.WalkSpeed = 16
							end
							if S.NoClip then
								for _, bA in _ip(bx:GetDescendants()) do
									if bA:IsA("BasePart") and bA.CanCollide then
										bA.CanCollide = _F
									end
								end
								bw.SavedNoClipActive = _T
							elseif bw.SavedNoClipActive then
								bw.SavedNoClipActive = _F
								if by and by:IsA("BasePart") then
									by.CanCollide = _T
								end
							end
							if S.NoClipShip and bz.SeatPart then
								local bA = bz.SeatPart:FindFirstAncestorOfClass("Model")
								if bA then
									for _, bB in _ip(bA:GetDescendants()) do
										if bB:IsA("BasePart") and bB.CanCollide then
											bB.CanCollide = _F
										end
									end
								end
							end
							local bA = aE and aE:FindFirstChild("Map")
							local bB = bA and bA:FindFirstChild("WaterBase-Plane")
							if bB and bB:IsA("BasePart") then
								if S.WalkWater then
									if bw.OrigWaterSize == nil then
										bw.OrigWaterSize = bB.Size
									end
									bB.Size = _vn(1000, 112, 1000)
								elseif bw.OrigWaterSize then
									bB.Size = bw.OrigWaterSize
									bw.OrigWaterSize = nil
								end
							end
							local bC = ap.CombatHooksExt
							if bC and type(bC.StepMovementPhysics) == "function" then
								_pc(bC.StepMovementPhysics, dt)
							end
							return _T
						end
						function aO.RestoreMovementAndPhysics()
							local bx, by, bz = bk()
							if bz then
								bz.WalkSpeed = 16
							end
							if bx then
								for _, bA in _ip(bx:GetDescendants()) do
									if
										bA:IsA("BasePart")
										and (
											bA == by
											or bA.Name == "Torso"
											or bA.Name == "UpperTorso"
											or bA.Name == "LowerTorso"
										)
									then
										bA.CanCollide = _T
									end
								end
							end
							local bA = aE and aE:FindFirstChild("Map")
							local bB = bA and bA:FindFirstChild("WaterBase-Plane")
							if bB and bB:IsA("BasePart") and bw.OrigWaterSize then
								bB.Size = bw.OrigWaterSize
								bw.OrigWaterSize = nil
							end
							aO.SpectateSelectedPlayer(_F)
							aO.DestroyAimbotDrawings()
							local bC = ap.CombatHooksExt
							if bC and type(bC.RestoreMovementState) == "function" then
								_pc(bC.RestoreMovementState)
							end
						end
						function ay.StepAutoStats()
							aO.StepAutoStats()
						end
						function ay.StepMovementAndCombat(dt)
							aO.StepHakiAndRaces()
							aO.StepEnergyAndMobility(dt)
							aO.UpdateSilentAimState()
							aO.StepAutoPvpAndAlly()
							aO.StepPlayerHunter()
							aO.SpectateSelectedPlayer()
						end
						function ay.RestoreMovement()
							aO.RestoreMovementAndPhysics()
						end
					end
					do
						local bw = {
							[1] = {
								{ Name = "Starter Pirate", CFrame = _cf(1071, 16, 1426) },
								{ Name = "Starter Marine", CFrame = _cf(-2573, 6, 2046) },
								{ Name = "Middle Town", CFrame = _cf(-655, 7, 1436) },
								{ Name = "Jungle", CFrame = _cf(-1249, 11, 341) },
								{ Name = "Pirate Village", CFrame = _cf(-1122, 4, 3855) },
								{ Name = "Desert", CFrame = _cf(1094, 6, 4192) },
								{ Name = "Frozen Village", CFrame = _cf(1198, 27, -1211) },
								{ Name = "Marine Fortress", CFrame = _cf(-4505, 20, 4260) },
								{ Name = "Skylands", CFrame = _cf(-4970, 717, -2622) },
								{ Name = "Skylands Upper", CFrame = _cf(-7894, 5547, -380) },
								{ Name = "Prison", CFrame = _cf(4854, 5, 740) },
								{ Name = "Colosseum", CFrame = _cf(-1428, 7, -3014) },
								{ Name = "Magma Village", CFrame = _cf(-5231, 8, 8467) },
								{ Name = "Underwater City", CFrame = _cf(61163, 11, 1819) },
								{ Name = "Fountain City", CFrame = _cf(5132, 4, 4037) },
							},
							[2] = {
								{ Name = "Kingdom of Rose", CFrame = _cf(-394, 73, 297) },
								{ Name = "Mansion / Cafe", CFrame = _cf(-380, 73, 299) },
								{ Name = "Colosseum (Sea 2)", CFrame = _cf(-1872, 49, 1413) },
								{ Name = "Green Zone", CFrame = _cf(-2448, 73, -3210) },
								{ Name = "Graveyard Island", CFrame = _cf(-5411, 48, -721) },
								{ Name = "Snow Mountain", CFrame = _cf(752, 401, -5274) },
								{ Name = "Hot and Cold", CFrame = _cf(-6026, 14, -5071) },
								{ Name = "Cursed Ship", CFrame = _cf(923, 125, 32885) },
								{ Name = "Ice Castle", CFrame = _cf(5433, 28, -6136) },
								{ Name = "Forgotten Island", CFrame = _cf(-3032, 317, -10075) },
								{ Name = "Dark Arena", CFrame = _cf(3780, 22, -3498) },
							},
							[3] = {
								{ Name = "Port Town", CFrame = _cf(-290, 6, 5343) },
								{ Name = "Hydra Island", CFrame = _cf(5749, 610, -276) },
								{ Name = "Great Tree", CFrame = _cf(2681, 1682, -7190) },
								{ Name = "Castle On The Sea", CFrame = _cf(-5074, 314, -2991) },
								{ Name = "Floating Turtle", CFrame = _cf(-13274, 532, -7579) },
								{ Name = "Mansion", CFrame = _cf(-12553, 332, -7621) },
								{ Name = "Haunted Castle", CFrame = _cf(-9515, 164, 5786) },
								{ Name = "Peanut Island", CFrame = _cf(-2062, 50, -10232) },
								{ Name = "Ice Cream Island", CFrame = _cf(-902, 79, -10988) },
								{ Name = "Cake Loaf", CFrame = _cf(-2021, 37, -12028) },
								{ Name = "Chocolate Island", CFrame = _cf(233, 24, -12199) },
								{ Name = "Candy Island", CFrame = _cf(-1151, 20, -14446) },
								{ Name = "Tiki Outpost", CFrame = _cf(-16222, 9, 439) },
								{ Name = "Temple of Time", CFrame = _cf(28286, 14896, 102) },
								{ Name = "Dragon Dojo", CFrame = _cf(5800, 1208, 868) },
								{ Name = "Submerged Island", CFrame = _cf(-16260, 25, 1370) },
							},
						}
						local bx = {
							[1] = {
								{ Name = "Sky Island 1", Position = _vn(-4607, 872, -1667) },
								{ Name = "Sky Island 2", Position = _vn(-7894, 5547, -380) },
								{ Name = "UnderWater City", Position = _vn(61163, 11, 1819) },
								{ Name = "UnderWater Exit", Position = _vn(3864, 6, -1926) },
							},
							[2] = {
								{ Name = "Swan Mansion", Position = _vn(-287, 306, 597) },
								{ Name = "Swan Room", Position = _vn(2284, 15, 905) },
								{ Name = "Cursed Ship Inside", Position = _vn(923, 125, 32885) },
								{ Name = "Cursed Ship Outside", Position = _vn(-6508, 83, -132) },
							},
							[3] = {
								{ Name = "Castle On The Sea", Position = _vn(-5074, 314, -2991) },
								{ Name = "Floating Turtle Mansion", Position = _vn(-12463, 374, -7549) },
								{ Name = "Hydra Island", Position = _vn(5661, 1013, -334) },
								{ Name = "Temple of Time", Position = _vn(28286, 14896, 102) },
								{ Name = "Beautiful Pirate", Position = _vn(5314, 22, -125) },
							},
						}
						local by = {
							[1] = {
								{ Name = "Blox Fruit Dealer", CFrame = _cf(-1406, 28, 375) },
								{ Name = "Blox Fruit Gacha", CFrame = _cf(-1430, 62, -4) },
								{ Name = "Ability Teacher", CFrame = _cf(1352, 87, -1325) },
								{ Name = "Sword Dealer of the West", CFrame = _cf(-1138, 15, 3845) },
								{ Name = "Marine Leader", CFrame = _cf(-4845, 22, 4390) },
								{ Name = "Blackbeard", CFrame = _cf(-4980, 718, -2620) },
								{ Name = "Experienced Captain", CFrame = _cf(4760, 7, 745) },
							},
							[2] = {
								{ Name = "Nerd", CFrame = _cf(-365, 73, 295) },
								{ Name = "Bartilo", CFrame = _cf(-456, 73, 299) },
								{ Name = "Trevor", CFrame = _cf(-340, 331, 614) },
								{ Name = "Remove Blox Fruit", CFrame = _cf(4910, 6, 715) },
								{ Name = "Manager", CFrame = _cf(-385, 73, 295) },
								{ Name = "Plokster", CFrame = _cf(-385, 73, 285) },
								{ Name = "Legendary Sword Dealer", CFrame = _cf(-1880, 124, 1412) },
								{ Name = "El Admin", CFrame = _cf(-5400, 16, -5230) },
								{ Name = "Mysterious Scientist", CFrame = _cf(-6425, 250, -4505) },
							},
							[3] = {
								{ Name = "Player Hunter", CFrame = _cf(-5085, 315, -2995) },
								{ Name = "Elite Hunter", CFrame = _cf(-5420, 314, -2820) },
								{ Name = "Dragon Talon Sage", CFrame = _cf(5660, 1211, 864) },
								{ Name = "Submarine Worker", CFrame = _cf(-16270, 25, 1370) },
								{ Name = "rip_indra", CFrame = _cf(-5560, 314, -2660) },
								{ Name = "Barista Cousin", CFrame = _cf(-5090, 315, -3130) },
								{ Name = "Beast Hunter", CFrame = _cf(-16280, 108, 435) },
								{ Name = "Spy", CFrame = _cf(-16245, 73, 1370) },
								{ Name = "Dojo Trainer", CFrame = _cf(5865, 1208, 872) },
							},
						}
						function aO.GetSeaNumber()
							return (BF and BF.Sea) or 1
						end
						function aO.GetIslandsForSea(bz)
							local bA = _tn(bz) or aO.GetSeaNumber()
							return bw[bA] or bw[1]
						end
						function aO.GetIslandNamesForSea(bz)
							local bA = {}
							for _, bB in _ip(aO.GetIslandsForSea(bz)) do
								_tin(bA, bB.Name)
							end
							return bA
						end
						function aO.GetIslandCFrame(bz)
							local bA = a6(bz)
							if bA == "" then
								return nil
							end
							for _, bB in _pr(bw) do
								for _, bC in _ip(bB) do
									if bC.Name == bA then
										return bC.CFrame
									end
								end
							end
							local bB = aE and aE:FindFirstChild("Map")
							local bC = aE
								and aE:FindFirstChild("_WorldOrigin")
								and aE._WorldOrigin:FindFirstChild("Locations")
							for _, bD in _ip({ bC, bB }) do
								if bD then
									local bE = bD:FindFirstChild(bA)
									if bE then
										return bl(bE)
									end
								end
							end
							return nil
						end
						function aO.RequestPortalEntrance(bz)
							if _tf(bz) == "CFrame" then
								bz = bz.Position
							end
							if _tf(bz) ~= "Vector3" then
								return _F
							end
							local bA = aX("requestEntrance", bz)
							return bA ~= nil
						end
						function aO.TravelToSea(bz)
							local bA = _tn(bz) or 1
							if bA == 1 then
								return aX("TravelMain")
							elseif bA == 2 then
								return aX("TravelDressrosa")
							elseif bA == 3 then
								return aX("TravelZou")
							elseif bA == 4 then
								return aZ("RF/SubmarineWorkerSpeak", "TravelToSubmergedIsland")
							end
							return nil
						end
						function aO.TravelToSubmergedIsland()
							local bz = aZ("RF/SubmarineWorkerSpeak", "TravelToSubmergedIsland")
							if bz == nil then
								local cf = aO.GetIslandCFrame("Submerged Island")
								if cf then
									bm(cf)
								end
							end
							return bz
						end
						function aO.TeleportToIsland(bz)
							local bA = a6(bz ~= nil and bz or S.SelectIsland)
							if bA == "" then
								a_("Island Travel", "Please select an island first.", 3, "Warning")
								return _F
							end
							if bA == "Submerged Island" then
								local bB = aO.GetSeaNumber()
								if bB == 3 then
									aO.TravelToSubmergedIsland()
									return _T
								end
							end
							local bB = aO.GetIslandCFrame(bA)
							if not bB then
								a_("Island Travel", "Unknown island: " .. bA, 3, "Warning")
								return _F
							end
							local _, bC = bk()
							if bC then
								local bD = aO.GetSeaNumber()
								local bE = bx[bD] or (az and az[bD]) or {}
								local bF = (bB.Position - bC.Position).Magnitude
								local bG, bH = nil, bF - 900
								for _, p in _ip(bE) do
									local bI = p.Position or p.Pos
									if _tf(bI) == "CFrame" then
										bI = bI.Position
									end
									if _tf(bI) == "Vector3" then
										local d = (bB.Position - bI).Magnitude
										if d < bH then
											bH = d
											bG = bI
										end
									end
								end
								if bG then
									aO.RequestPortalEntrance(bG)
									_tkw(0.25)
								end
							end
							bm(bB)
							return _T
						end
						function aO.UnlockAllPortals()
							local bz = aO.GetSeaNumber()
							local bA = bx[bz] or {}
							local bB = 0
							for _, p in _ip(bA) do
								if _tf(p.Position) == "Vector3" then
									aO.RequestPortalEntrance(p.Position)
									bB = bB + 1
									_tkw(0.35)
								end
							end
							a_("Portals", _sf("Requested %d Sea %d portal entrances.", bB, bz), 4, "Info")
							return bB
						end
						function aO.GetNPCNamesList()
							local bz = {}
							local bA = {}
							local bB = aO.GetSeaNumber()
							for _, bC in _ip(by[bB] or {}) do
								if not bz[bC.Name] then
									bz[bC.Name] = _T
									_tin(bA, bC.Name)
								end
							end
							local bC = aE and aE:FindFirstChild("NPCs")
							local bD = aF and aF:FindFirstChild("NPCs")
							for _, bE in _ip({ bC, bD }) do
								if bE then
									for _, bF in _ip(bE:GetChildren()) do
										if not bz[bF.Name] then
											bz[bF.Name] = _T
											_tin(bA, bF.Name)
										end
									end
								end
							end
							table.sort(bA)
							return bA
						end
						function aO.FindNPCCFrame(bz)
							local bA = a6(bz)
							if bA == "" then
								return nil
							end
							local bB = aE and aE:FindFirstChild("NPCs")
							local bC = aF and aF:FindFirstChild("NPCs")
							for _, bD in _ip({ bB, bC }) do
								if bD then
									local bE = bD:FindFirstChild(bA)
									if bE then
										local cf = bl(bE)
										if cf then
											return cf
										end
									end
								end
							end
							local bD = aO.GetSeaNumber()
							for _, bE in _ip(by[bD] or {}) do
								if bE.Name == bA then
									return bE.CFrame
								end
							end
							for _, bE in _pr(by) do
								for _, bF in _ip(bE) do
									if bF.Name == bA then
										return bF.CFrame
									end
								end
							end
							return nil
						end
						function aO.TeleportToNPC(bz)
							local bA = a6(bz ~= nil and bz or S.SelectNPC)
							if bA == "" then
								a_("NPC Travel", "Please select an NPC first.", 3, "Warning")
								return _F
							end
							local cf = aO.FindNPCCFrame(bA)
							if not cf then
								a_("NPC Travel", "NPC not found in current world: " .. bA, 3, "Warning")
								return _F
							end
							bm(cf * _cf(0, 2, 4))
							return _T
						end
					end
					do
						local bw = S.ESP04
						local bx = _cr(245, 248, 255)
						local by = _cr(10, 12, 16)
						local bz = _cr(255, 115, 210)
						local bA = _cr(255, 210, 75)
						local bB = _cr(115, 245, 145)
						local bC = _cr(130, 200, 255)
						local bD = _cr(170, 225, 255)
						local bE = _cr(255, 155, 70)
						local bF = _cr(255, 85, 255)
						local bG = _cr(255, 235, 110)
						local bH =
							{ "Mirage Island", "Kitsune Island", "Prehistoric Island", "Frozen Dimension", "Rough Sea" }
						local function bI(bJ)
							if bw.PlayerDrawings[bJ] then
								return bw.PlayerDrawings[bJ]
							end
							local bK = {
								BoxOutline = bq(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 3, Color = by, Transparency = 0.85 }
								),
								Box = bq(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 1.4, Color = bx, Transparency = 1 }
								),
								HealthBg = bq(
									"Line",
									{ Visible = _F, Thickness = 3.5, Color = by, Transparency = 0.85 }
								),
								HealthBar = bq(
									"Line",
									{ Visible = _F, Thickness = 1.8, Color = _cr(85, 240, 110), Transparency = 1 }
								),
								Tracer = bq("Line", { Visible = _F, Thickness = 1.2, Color = bx, Transparency = 0.75 }),
								Label = bq(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 14, Color = bx, Transparency = 1 }
								),
								SubLabel = bq(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 12, Color = _cr(205, 220, 240), Transparency = 0.95 }
								),
							}
							bw.PlayerDrawings[bJ] = bK
							return bK
						end
						local function bJ(bK)
							if not bK then
								return
							end
							for _, bL in _pr(bK) do
								if bL then
									_pc(function()
										bL.Visible = _F
									end)
								end
							end
						end
						local function bK(bL)
							local bM = bw.PlayerDrawings[bL]
							if bM then
								for _, bN in _pr(bM) do
									br(bN)
								end
								bw.PlayerDrawings[bL] = nil
							end
							local hl = bw.Highlights[bL]
							if hl then
								_pc(function()
									hl:Destroy()
								end)
								bw.Highlights[bL] = nil
							end
						end
						local function bL(bM, bN)
							local bO = bw.WorldDrawings[bM]
							if bO then
								return bO
							end
							local bP = bq(
								"Text",
								{ Visible = _F, Center = _T, Outline = _T, Size = 14, Color = bN or bx, Transparency = 1 }
							)
							local bQ = bq(
								"Circle",
								{ Visible = _F, Filled = _T, NumSides = 12, Radius = 3.5, Color = bN or bx, Transparency = 0.95 }
							)
							bO = { Text = bP, Dot = bQ }
							bw.WorldDrawings[bM] = bO
							return bO
						end
						local function bM(bN)
							if not bN then
								return
							end
							if bN.Text then
								_pc(function()
									bN.Text.Visible = _F
								end)
							end
							if bN.Dot then
								_pc(function()
									bN.Dot.Visible = _F
								end)
							end
						end
						local function bN(bO)
							local bP = bw.WorldDrawings[bO]
							if bP then
								br(bP.Text)
								br(bP.Dot)
								bw.WorldDrawings[bO] = nil
							end
						end
						function aO.ClearESP()
							for bO, _ in _pr(bw.PlayerDrawings) do
								bK(bO)
							end
							for bO, _ in _pr(bw.WorldDrawings) do
								bN(bO)
							end
							for bO, hl in _pr(bw.Highlights) do
								if hl then
									_pc(function()
										hl:Destroy()
									end)
								end
								bw.Highlights[bO] = nil
							end
							bw.WorldCache = {}
						end
						function aO.StepESPWorldScan()
							local bO = aV()
							if (bO - (bw.LastScanAt or 0)) < 0.45 then
								return
							end
							bw.LastScanAt = bO
							local bP = {}
							if not aE then
								bw.WorldCache = bP
								return
							end
							local _, bQ = bk()
							local bR = bQ and bQ.Position or _vn(0, 0, 0)
							if S.ESP_Fruits then
								for _, bS in _ip(aE:GetChildren()) do
									if bS:IsA("Model") or bS:IsA("Tool") then
										if bS.Name:find("Fruit", 1, _T) and not bS.Name:find("Tree", 1, _T) then
											local cf = bl(bS)
											if cf then
												_tin(
													bP,
													{
														Key = "fruit_" .. bS:GetDebugId(0),
														Label = _sf("[FRUIT] %s", bS.Name),
														Pos = cf.Position,
														Color = bz,
													}
												)
											end
										end
									end
								end
							end
							if S.ESP_Chests then
								local bS = {}
								if aQ then
									local bT, bU = _pc(function()
										return aQ:GetTagged("_ChestTagged")
									end)
									if bT and type(bU) == "table" then
										for _, bV in _ip(bU) do
											if bV and bV.Parent and not bV:GetAttribute("IsDisabled") then
												local cf = bl(bV)
												if cf and (not bQ or (cf.Position - bR).Magnitude <= 4500) then
													local k = "chest_" .. bV:GetDebugId(0)
													bS[bV] = _T
													_tin(
														bP,
														{
															Key = k,
															Label = _sf("[CHEST] %s", bV.Name),
															Pos = cf.Position,
															Color = bA,
														}
													)
												end
											end
										end
									end
								end
								local bT = aE:FindFirstChild("ChestModels")
								if bT then
									for _, bU in _ip(bT:GetChildren()) do
										if not bS[bU] then
											local cf = bl(bU)
											if cf and (not bQ or (cf.Position - bR).Magnitude <= 4500) then
												_tin(
													bP,
													{
														Key = "chest_" .. bU:GetDebugId(0),
														Label = _sf("[CHEST] %s", bU.Name),
														Pos = cf.Position,
														Color = bA,
													}
												)
											end
										end
									end
								end
							end
							if S.ESP_Berries and aQ then
								local bS, bT = _pc(function()
									return aQ:GetTagged("BerryBush")
								end)
								if bS and type(bT) == "table" then
									for _, bU in _ip(bT) do
										if bU and bU.Parent then
											local bV = bU:GetAttribute("_BerryCFrame")
												or bU:GetAttribute("Berry")
												or bU:GetAttribute("BerryType")
											if bV ~= nil or bU:FindFirstChildWhichIsA("Model") then
												local cf = bl(bU)
												if cf and (not bQ or (cf.Position - bR).Magnitude <= 4000) then
													local bW = type(bV) == "string" and bV or "Berry Bush"
													_tin(
														bP,
														{
															Key = "berry_" .. bU:GetDebugId(0),
															Label = _sf("[BERRY] %s", bW),
															Pos = cf.Position,
															Color = bB,
														}
													)
												end
											end
										end
									end
								end
							end
							if S.ESP_Flowers then
								for _, bS in _ip({ "Flower1", "Flower2", "Flower3" }) do
									local fl = aE:FindFirstChild(bS)
									if fl then
										local cf = bl(fl)
										if cf then
											_tin(
												bP,
												{
													Key = "flower_" .. bS,
													Label = _sf("[FLOWER] %s", bS),
													Pos = cf.Position,
													Color = bC,
												}
											)
										end
									end
								end
							end
							if S.ESP_Islands then
								local wo = aE:FindFirstChild("_WorldOrigin")
								local bS = wo and wo:FindFirstChild("Locations")
								if bS then
									for _, bT in _ip(bS:GetChildren()) do
										if bT.Name ~= "Sea" then
											local cf = bl(bT)
											if cf then
												_tin(
													bP,
													{
														Key = "island_" .. bT.Name,
														Label = _sf("[ISLAND] %s", bT.Name),
														Pos = cf.Position,
														Color = bD,
													}
												)
											end
										end
									end
								end
							end
							if S.ESP_Mirage or S.ESP_EventIsland then
								local wo = aE:FindFirstChild("_WorldOrigin")
								local bS = wo and wo:FindFirstChild("Locations")
								local bT = aE:FindFirstChild("Map")
								for _, bU in _ip(bH) do
									local bV = (bS and bS:FindFirstChild(bU)) or (bT and bT:FindFirstChild(bU))
									if bV then
										local cf = bl(bV)
										if cf then
											_tin(
												bP,
												{ Key = "event_" .. bU, Label = _sf("[EVENT] %s", bU), Pos = cf.Position, Color = bE }
											)
										end
									end
								end
							end
							if S.ESP_MirageGear then
								local bS = aE:FindFirstChild("Map")
								local bT = bS and bS:FindFirstChild("MysticIsland")
								if bT then
									for _, bU in _ip(bT:GetDescendants()) do
										if bU:IsA("MeshPart") and bU.Name:lower():find("gear", 1, _T) then
											_tin(
												bP,
												{
													Key = "gear_" .. bU:GetDebugId(0),
													Label = "[MIRAGE GEAR]",
													Pos = bU.Position,
													Color = bF,
												}
											)
										end
									end
								end
							end
							local bS = {
								{ Flag = "ESP_LegendarySword", Name = "Legendary Sword Dealer", Tag = "[SWORD DEALER]" },
								{ Flag = "ESP_HakiColor", Name = "Barista Cousin", Tag = "[HAKI DEALER]" },
								{ Flag = "ESP_AdvancedDealer", Name = "Advanced Fruit Dealer", Tag = "[ADV FRUIT DEALER]" },
							}
							local bT = aE:FindFirstChild("NPCs")
							local bU = aF and aF:FindFirstChild("NPCs")
							for _, dc in _ip(bS) do
								if S[dc.Flag] then
									local bV = (bT and bT:FindFirstChild(dc.Name))
										or (bU and bU:FindFirstChild(dc.Name))
									if bV then
										local cf = bl(bV)
										if cf then
											_tin(
												bP,
												{ Key = "dealer_" .. dc.Name, Label = dc.Tag, Pos = cf.Position, Color = bG }
											)
										end
									end
								end
							end
							bw.WorldCache = bP
						end
						function aO.RenderESP()
							local bO = aE and aE.CurrentCamera
							if not bO or not aD then
								return
							end
							local _, bP = bk()
							local bQ = bP and bP.Position or bO.CFrame.Position
							local bR = bO.ViewportSize
							local bS = nil
							local bT = math.huge
							if S.ESP_Players and S.ESP_NearestOnly and bP then
								for _, bU in _ip(aD:GetPlayers()) do
									if bU ~= aN and aO.IsPlayerAlive(bU) then
										local bV = bU.Character:FindFirstChild("HumanoidRootPart")
										if bV then
											local d = (bV.Position - bQ).Magnitude
											if d < bT then
												bT = d
												bS = bU
											end
										end
									end
								end
							end
							local bU = {}
							if S.ESP_Players then
								local bV = _tf(S.ESP_PlayerColor) == "Color3" and S.ESP_PlayerColor
									or _cr(110, 225, 255)
								for _, bW in _ip(aD:GetPlayers()) do
									local bX = _T
									if bW == aN and not S.ESP_ShowLocal then
										bX = _F
									end
									if bX and S.ESP_TargetOnly then
										local bY = a6(S.SelectPlayer)
										if bY == "" or (bW.Name ~= bY and bW.DisplayName ~= bY) then
											bX = _F
										end
									end
									if bX and S.ESP_NearestOnly and bS and bW ~= bS then
										bX = _F
									end
									if bX and not aO.IsPlayerAlive(bW) then
										bX = _F
									end
									if bX then
										local bY = bW.Character
										local bZ = bY:FindFirstChild("HumanoidRootPart")
										local b0 = bY:FindFirstChildOfClass("Humanoid")
										local b1 = bY:FindFirstChild("Head") or bZ
										if bZ and b0 and b1 then
											bU[bW] = _T
											local b2 = bI(bW)
											local b3 = b1.Position + _vn(0, 1.4, 0)
											local b4 = bZ.Position - _vn(0, 3.0, 0)
											local b5, b6 = bO:WorldToViewportPoint(b3)
											local b7, b8 = bO:WorldToViewportPoint(b4)
											local b9, b_ = bO:WorldToViewportPoint(bZ.Position)
											if (b6 or b8 or b_) and b9.Z > 0 and bo() then
												local ca = _mx(_ma(b7.Y - b5.Y), 14)
												local cg = _mx(ca * 0.58, 10)
												local cj = b9.X - cg * 0.5
												local ck = b5.Y
												local cn = bV
												if aO.IsPlayerAlly(bW) then
													cn = _cr(95, 235, 145)
												end
												if b2.BoxOutline then
													b2.BoxOutline.Visible = _T
													b2.BoxOutline.Position = _v2(cj, ck)
													b2.BoxOutline.Size = _v2(cg, ca)
												end
												if b2.Box then
													b2.Box.Visible = _T
													b2.Box.Color = cn
													b2.Box.Position = _v2(cj, ck)
													b2.Box.Size = _v2(cg, ca)
												end
												local co = _mc(b0.Health / _mx(b0.MaxHealth, 1), 0, 1)
												local cp = cj - 5
												if b2.HealthBg then
													b2.HealthBg.Visible = _T
													b2.HealthBg.From = _v2(cp, ck + ca)
													b2.HealthBg.To = _v2(cp, ck)
												end
												if b2.HealthBar then
													b2.HealthBar.Visible = _T
													b2.HealthBar.Color = _C3.fromHSV(co * 0.33, 0.85, 0.95)
													b2.HealthBar.From = _v2(cp, ck + ca)
													b2.HealthBar.To = _v2(cp, ck + ca - (ca * co))
												end
												if b2.Tracer then
													local cq = S.ESP_Tracers == _T
													b2.Tracer.Visible = cq
													if cq then
														b2.Tracer.Color = cn
														b2.Tracer.From = _v2(bR.X * 0.5, bR.Y)
														b2.Tracer.To = _v2(b9.X, b7.Y)
													end
												end
												local cq = _mf((bZ.Position - bQ).Magnitude)
												local cs = bW:FindFirstChild("Data") and bW.Data:FindFirstChild("Level")
												local cu = cs and ("Lv." .. _ts(cs.Value) .. " ") or ""
												if b2.Label then
													b2.Label.Visible = _T
													b2.Label.Color = cn
													b2.Label.Position = _v2(b9.X, ck - 16)
													b2.Label.Text = _sf(
														"%s [%dm]",
														bW.DisplayName ~= "" and bW.DisplayName or bW.Name,
														cq
													)
												end
												if b2.SubLabel then
													b2.SubLabel.Visible = _T
													b2.SubLabel.Position = _v2(b9.X, ck + ca + 2)
													b2.SubLabel.Text = _sf("%sHP %d%%", cu, _mf(co * 100))
												end
											else
												bJ(b2)
											end
											if S.ESP_Chams then
												local hl = bw.Highlights[bW]
												if not hl or hl.Parent ~= bY then
													if hl then
														_pc(function()
															hl:Destroy()
														end)
													end
													local ca, cg = _pc(function()
														local h = _iw("Highlight")
														h.Name = "_KH_PlayerCham"
														h.Adornee = bY
														h.FillColor = bV
														h.FillTransparency = 0.65
														h.OutlineColor = bx
														h.OutlineTransparency = 0.15
														h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
														h.Parent = bs() or bY
														return h
													end)
													if ca then
														bw.Highlights[bW] = cg
													end
												end
											elseif bw.Highlights[bW] then
												_pc(function()
													bw.Highlights[bW]:Destroy()
												end)
												bw.Highlights[bW] = nil
											end
										end
									end
								end
							end
							for bV, bW in _pr(bw.PlayerDrawings) do
								if not bU[bV] then
									if not bV or not bV.Parent or not S.ESP_Players then
										bK(bV)
									else
										bJ(bW)
										if bw.Highlights[bV] then
											_pc(function()
												bw.Highlights[bV]:Destroy()
											end)
											bw.Highlights[bV] = nil
										end
									end
								end
							end
							local bV = {}
							if bo() then
								for _, bW in _ip(bw.WorldCache or {}) do
									bV[bW.Key] = _T
									local bX = bL(bW.Key, bW.Color)
									local bY, bZ = bO:WorldToViewportPoint(bW.Pos)
									if bZ and bY.Z > 0 then
										local b0 = _mf((bW.Pos - bQ).Magnitude)
										if bX.Dot then
											bX.Dot.Visible = _T
											bX.Dot.Color = bW.Color
											bX.Dot.Position = _v2(bY.X, bY.Y)
										end
										if bX.Text then
											bX.Text.Visible = _T
											bX.Text.Color = bW.Color
											bX.Text.Position = _v2(bY.X, bY.Y - 16)
											bX.Text.Text = _sf("%s (%dm)", bW.Label, b0)
										end
									else
										bM(bX)
									end
								end
							end
							for bW, _ in _pr(bw.WorldDrawings) do
								if not bV[bW] then
									bN(bW)
								end
							end
						end
						function ay.StepESP()
							aO.StepESPWorldScan()
						end
						function ay.ClearESP()
							aO.ClearESP()
						end
						if aD then
							bt(aD.PlayerRemoving:Connect(function(bO)
								bK(bO)
							end))
						end
					end
					do
						local bw = S.VisualSaved
						local bx = S.ServerHopState
						local by = {
							["rip_indra"] = _T,
							["mygame43"] = _T,
							["Zioles"] = _T,
							["Uzoth"] = _T,
							["Enyu"] = _T,
							["Shafi"] = _T,
							["Wenlocktoad"] = _T,
							["KittGaming"] = _T,
							["Axiore"] = _T,
						}
						local bz = { [34916429] = _T, [10870396] = _T, [69229057] = _T, [113712611] = _T }
						local function bA()
							if bw.CapturedLighting or not aL then
								return
							end
							bw.CapturedLighting = _T
							bw.OrigBrightness = aL.Brightness
							bw.OrigClockTime = aL.ClockTime
							bw.OrigFogEnd = aL.FogEnd
							bw.OrigFogStart = aL.FogStart
							bw.OrigGlobalShadows = aL.GlobalShadows
							bw.OrigOutdoorAmbient = aL.OutdoorAmbient
							bw.OrigAmbient = aL.Ambient
							bw.OrigExposure = aL.ExposureCompensation
							_pc(function()
								bw.OrigTechnology = aL.Technology
							end)
						end
						function aO.ApplyFullBright(bB)
							if not aL then
								return
							end
							bA()
							if bB then
								aL.Brightness = 2.5
								aL.ClockTime = 14
								aL.GlobalShadows = _F
								aL.OutdoorAmbient = _cr(190, 190, 190)
								aL.Ambient = _cr(165, 165, 165)
								aL.FogEnd = 100000
								bw.FullBrightApplied = _T
							elseif bw.FullBrightApplied then
								bw.FullBrightApplied = _F
								aL.Brightness = bw.OrigBrightness or 2
								aL.ClockTime = bw.OrigClockTime or 14
								aL.GlobalShadows = bw.OrigGlobalShadows ~= _F
								aL.OutdoorAmbient = bw.OrigOutdoorAmbient or _cr(128, 128, 128)
								aL.Ambient = bw.OrigAmbient or _cr(70, 70, 70)
								if not S.RemoveSkyFog then
									aL.FogEnd = bw.OrigFogEnd or 100000
								end
							end
						end
						function aO.ApplyRemoveSkyFog(bB)
							if not aL then
								return
							end
							bA()
							if bB then
								aL.FogStart = 1000000
								aL.FogEnd = 1000000
								for _, bC in _ip(aL:GetChildren()) do
									if bC:IsA("Atmosphere") then
										if bw.Atmospheres[bC] == nil then
											bw.Atmospheres[bC] = bC.Density
										end
										bC.Density = 0
									elseif bC:IsA("BlurEffect") or bC:IsA("SunRaysEffect") or bC:IsA("BloomEffect") then
										if bw.Effects[bC] == nil then
											bw.Effects[bC] = bC.Enabled
										end
										bC.Enabled = _F
									end
								end
								bw.FogRemoved = _T
							elseif bw.FogRemoved then
								bw.FogRemoved = _F
								aL.FogStart = bw.OrigFogStart or 0
								aL.FogEnd = bw.OrigFogEnd or 100000
								for bC, bD in _pr(bw.Atmospheres) do
									if bC and bC.Parent then
										bC.Density = bD
									end
								end
								for bC, en in _pr(bw.Effects) do
									if bC and bC.Parent then
										bC.Enabled = en
									end
								end
							end
						end
						function aO.ApplyLowCPUMode(bB)
							if bB and not bw.LowCPUApplied then
								bw.LowCPUApplied = _T
								_pc(function()
									settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
								end)
								if aE then
									local bC = aE:FindFirstChildOfClass("Terrain")
									if bC then
										bw.OrigWaterReflect = bC.WaterReflectance
										bw.OrigWaterWave = bC.WaterWaveSize
										bC.WaterReflectance = 0
										bC.WaterWaveSize = 0
									end
									for _, bD in _ip(aE:GetDescendants()) do
										if bD:IsA("ParticleEmitter") or bD:IsA("Trail") then
											if bw.LowCPUParticles[bD] == nil then
												bw.LowCPUParticles[bD] = bD.Enabled
											end
											bD.Enabled = _F
										elseif bD:IsA("BasePart") and bD.Material ~= Enum.Material.SmoothPlastic then
											if bw.LowCPUMaterials[bD] == nil then
												bw.LowCPUMaterials[bD] = bD.Material
											end
											bD.Material = Enum.Material.SmoothPlastic
										end
									end
								end
							elseif not bB and bw.LowCPUApplied then
								bw.LowCPUApplied = _F
								_pc(function()
									settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
								end)
								if aE then
									local bC = aE:FindFirstChildOfClass("Terrain")
									if bC and bw.OrigWaterReflect ~= nil then
										bC.WaterReflectance = bw.OrigWaterReflect
										bC.WaterWaveSize = bw.OrigWaterWave or 0.15
									end
								end
								for bC, bD in _pr(bw.LowCPUParticles) do
									if bC and bC.Parent then
										bC.Enabled = bD
									end
								end
								for bC, bD in _pr(bw.LowCPUMaterials) do
									if bC and bC.Parent then
										bC.Material = bD
									end
								end
							end
						end
						function aO.ApplyRTXMode(bB)
							if not aL then
								return
							end
							bA()
							if bB then
								aL.GlobalShadows = _T
								aL.ExposureCompensation = 0.25
								local bC = aL:FindFirstChild("_KH_RTXBloom")
								if not bC then
									bC = _iw("BloomEffect")
									bC.Name = "_KH_RTXBloom"
									bC.Intensity = 0.38
									bC.Size = 24
									bC.Threshold = 1.15
									bC.Parent = aL
								end
								local cc = aL:FindFirstChild("_KH_RTXCC")
								if not cc then
									cc = _iw("ColorCorrectionEffect")
									cc.Name = "_KH_RTXCC"
									cc.Saturation = 0.22
									cc.Contrast = 0.14
									cc.Parent = aL
								end
								bw.RTXApplied = _T
							elseif bw.RTXApplied then
								bw.RTXApplied = _F
								aL.ExposureCompensation = bw.OrigExposure or 0
								aL.GlobalShadows = bw.OrigGlobalShadows ~= _F
								for _, bC in _ip({ "_KH_RTXBloom", "_KH_RTXCC" }) do
									local fx = aL:FindFirstChild(bC)
									if fx then
										fx:Destroy()
									end
								end
							end
						end
						function aO.ApplyRemoveLava(bB)
							local bC = aE and aE:FindFirstChild("Map")
							if not bC then
								return
							end
							if bB then
								for _, bD in _ip(bC:GetDescendants()) do
									if
										bD:IsA("BasePart")
										and (
											bD.Name:lower():find("lava", 1, _T) or bD.Name:lower():find("magma", 1, _T)
										)
									then
										if bw.LavaParts[bD] == nil then
											bw.LavaParts[bD] = bD.CanTouch
										end
										bD.CanTouch = _F
									end
								end
								bw.LavaRemoved = _T
							elseif bw.LavaRemoved then
								bw.LavaRemoved = _F
								for bD, bE in _pr(bw.LavaParts) do
									if bD and bD.Parent then
										bD.CanTouch = bE
									end
								end
							end
						end
						function aO.ApplyDisableHitVFX(bB)
							if not aE then
								return
							end
							local bC = aE:FindFirstChild("_WorldOrigin")
							if bB then
								if bC then
									for _, bD in _ip(bC:GetDescendants()) do
										if bD:IsA("ParticleEmitter") or bD:IsA("Beam") or bD:IsA("Trail") then
											if bw.HitVFX[bD] == nil then
												bw.HitVFX[bD] = bD.Enabled
											end
											bD.Enabled = _F
										end
									end
								end
								bw.HitVFXDisabled = _T
							elseif bw.HitVFXDisabled then
								bw.HitVFXDisabled = _F
								for bD, bE in _pr(bw.HitVFX) do
									if bD and bD.Parent then
										bD.Enabled = bE
									end
								end
							end
						end
						function aO.ApplyRevealMirageGear(bB)
							local bC = aE and aE:FindFirstChild("Map")
							local bD = bC and bC:FindFirstChild("MysticIsland")
							if not bD then
								return
							end
							if bB then
								for _, bE in _ip(bD:GetDescendants()) do
									if bE:IsA("BasePart") and not bE.Name:lower():find("gear", 1, _T) then
										if bw.MysticParts[bE] == nil then
											bw.MysticParts[bE] = bE.Transparency
										end
										if bE.Transparency < 0.72 then
											bE.Transparency = 0.72
										end
									end
								end
								bw.MysticRevealed = _T
							elseif bw.MysticRevealed then
								bw.MysticRevealed = _F
								for bE, bF in _pr(bw.MysticParts) do
									if bE and bE.Parent then
										bE.Transparency = bF
									end
								end
							end
						end
						function aO.RestoreAllGraphics()
							aO.ApplyFullBright(_F)
							aO.ApplyRemoveSkyFog(_F)
							aO.ApplyLowCPUMode(_F)
							aO.ApplyRTXMode(_F)
							aO.ApplyRemoveLava(_F)
							aO.ApplyDisableHitVFX(_F)
							aO.ApplyRevealMirageGear(_F)
						end
						local bB = 0
						function aO.StepVisualEffects()
							local bC = aV()
							if (bC - bB) < 1.0 then
								return
							end
							bB = bC
							if S.FullBright or bw.FullBrightApplied then
								aO.ApplyFullBright(S.FullBright == _T)
							end
							if S.RemoveSkyFog or bw.FogRemoved then
								aO.ApplyRemoveSkyFog(S.RemoveSkyFog == _T)
							end
							if S.LowCPUMode or bw.LowCPUApplied then
								aO.ApplyLowCPUMode(S.LowCPUMode == _T)
							end
							if S.RTXMode or bw.RTXApplied then
								aO.ApplyRTXMode(S.RTXMode == _T)
							end
							if S.RemoveLava or bw.LavaRemoved then
								aO.ApplyRemoveLava(S.RemoveLava == _T)
							end
							if S.DisableHitVFX or bw.HitVFXDisabled then
								aO.ApplyDisableHitVFX(S.DisableHitVFX == _T)
							end
							if S.RevealMirageGear or bw.MysticRevealed then
								aO.ApplyRevealMirageGear(S.RevealMirageGear == _T)
							end
						end
						local bC = "KatalystHub/BloxFruits/recent_servers.json"
						local bD = "KatalystHub/BloxFruits/rejoin_spot.json"
						local function bE()
							if not av.IsFile or not av.ReadFile or not aJ then
								return bx.RecentServers
							end
							local ok, bF = _pc(function()
								if av.IsFile(bC) then
									return av.ReadFile(bC)
								end
								return nil
							end)
							if ok and type(bF) == "string" and bF ~= "" then
								local bG, bH = _pc(function()
									return aJ:JSONDecode(bF)
								end)
								if bG and type(bH) == "table" then
									bx.RecentServers = bH
								end
							end
							return bx.RecentServers
						end
						local function bF(bG)
							if type(bG) ~= "string" or bG == "" then
								return
							end
							local bH = bE()
							bH[bG] = aV()
							local bI = aV()
							for id, ts in _pr(bH) do
								if (bI - a7(ts, 0)) > 900 then
									bH[id] = nil
								end
							end
							if av.WriteFile and aJ then
								_pc(function()
									if
										av.MakeFolder and not (av.IsFolder and av.IsFolder("KatalystHub/BloxFruits"))
									then
										_pc(av.MakeFolder, "KatalystHub")
										_pc(av.MakeFolder, "KatalystHub/BloxFruits")
									end
									av.WriteFile(bC, aJ:JSONEncode(bH))
								end)
							end
						end
						local function bG(bH)
							if not aJ then
								return nil
							end
							local bI = nil
							if type(av.Request) == "function" then
								local bJ, bK = _pc(function()
									return av.Request({ Url = bH, Method = "GET" })
								end)
								if bJ and type(bK) == "table" and type(bK.Body) == "string" then
									bI = bK.Body
								end
							end
							if not bI then
								local bJ, bK = _pc(function()
									return game:HttpGet(bH)
								end)
								if bJ and type(bK) == "string" then
									bI = bK
								end
							end
							if not bI or bI == "" then
								return nil
							end
							local bJ, bK = _pc(function()
								return aJ:JSONDecode(bI)
							end)
							return bJ and bK or nil
						end
						function aO.FetchPublicServers(bH)
							local bI = {}
							local bJ = {}
							local bK = aF and aF:FindFirstChild("__ServerBrowser")
							if bK and bK:IsA("RemoteFunction") then
								for bL = 1, (bH or 3) do
									local bM, bN = _pc(function()
										return bK:InvokeServer(bL)
									end)
									if bM and type(bN) == "table" then
										for bO, bP in _pr(bN) do
											if type(bP) == "table" and type(bO) == "string" and not bJ[bO] then
												local bQ = _tn(bP.Count) or 0
												local bR = _tn(bP.MaxPlayers) or 12
												if bQ > 0 and bQ < bR then
													bJ[bO] = _T
													_tin(
														bI,
														{
															id = bO,
															playing = bQ,
															maxPlayers = bR,
															ping = _tn(bP.Ping) or 150,
															region = _ts(bP.Region or ""),
														}
													)
												end
											end
										end
									end
								end
							end
							local bL = _mc(_tn(bH) or 2, 1, 5)
							local bM = ""
							for _ = 1, bL do
								local bN = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100%s",
									game.PlaceId,
									bM ~= "" and ("&cursor=" .. bM) or ""
								)
								local bO = bG(bN)
								if type(bO) ~= "table" or type(bO.data) ~= "table" then
									break
								end
								for _, bP in _ip(bO.data) do
									if type(bP) == "table" and type(bP.id) == "string" and not bJ[bP.id] then
										local bQ = _tn(bP.playing) or 0
										local bR = _tn(bP.maxPlayers) or 12
										if bQ > 0 and bQ < bR then
											bJ[bP.id] = _T
											_tin(
												bI,
												{ id = bP.id, playing = bQ, maxPlayers = bR, ping = _tn(bP.ping) or 200 }
											)
										end
									end
								end
								if type(bO.nextPageCursor) == "string" and bO.nextPageCursor ~= "" then
									bM = bO.nextPageCursor
								else
									break
								end
							end
							return bI
						end
						function aO.ServerHop(bH)
							if bx.Hopping then
								return _F
							end
							local bI = aV()
							if (bI - (bx.LastHopAt or 0)) < 3.0 then
								return _F
							end
							bx.Hopping = _T
							bx.LastHopAt = bI
							bF(game.JobId)
							local bJ = (S.AvoidRecentServers ~= _F) and bE() or {}
							local bK = a6(bH or S.HopPriority)
							if bK == "" then
								bK = "Low Players"
							end
							local bL = {}
							local bM = aO.FetchPublicServers(3)
							for _, bN in _ip(bM) do
								if bN.id ~= game.JobId and not bJ[bN.id] then
									_tin(bL, bN)
								end
							end
							if #bL == 0 then
								for _, bN in _ip(bM) do
									if bN.id ~= game.JobId then
										_tin(bL, bN)
									end
								end
							end
							if #bL == 0 then
								bx.Hopping = _F
								a_("Server Hop", "No available servers found right now.", 4, "Warning")
								return _F
							end
							if bK == "Low Players" or bK == "Smallest" then
								table.sort(bL, function(a, b)
									return a.playing < b.playing
								end)
							elseif bK == "Lowest Ping" then
								table.sort(bL, function(a, b)
									return (a.ping or 999) < (b.ping or 999)
								end)
							elseif bK == "Largest" then
								table.sort(bL, function(a, b)
									return a.playing > b.playing
								end)
							end
							local bN = nil
							if bK == "Random" then
								bN = bL[math.random(1, #bL)]
							else
								local bO = _mn(#bL, 5)
								bN = bL[math.random(1, bO)]
							end
							if bN and bN.id then
								bF(bN.id)
								a_(
									"Server Hop",
									_sf("Joining server (%d/%d players)...", bN.playing, bN.maxPlayers),
									3,
									"Info"
								)
								local bO = aF and aF:FindFirstChild("__ServerBrowser")
								if bO and bO:IsA("RemoteFunction") then
									local bP = _pc(function()
										bO:InvokeServer("teleport", bN.id)
									end)
									if bP then
										bx.Hopping = _F
										return _T
									end
								end
								if aK then
									_pc(function()
										aK:TeleportToPlaceInstance(game.PlaceId, bN.id, aN)
									end)
								end
							end
							bx.Hopping = _F
							return _T
						end
						function aO.ParseJobIdFromInput(bH)
							local bI = a6(bH):gsub("^%s+", ""):gsub("%s+$", "")
							if bI == "" then
								return nil, nil
							end
							local bJ = bI:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
							local bK = bI:match("placeId=(%d+)") or bI:match("/games/(%d+)")
							local bL = bK and _tn(bK) or game.PlaceId
							if bJ then
								return bJ, bL
							end
							return bI, bL
						end
						function aO.JoinServerByInput(bH)
							local bI, bJ = aO.ParseJobIdFromInput(bH ~= nil and bH or S.JoinJobID)
							if not bI or bI == "" then
								a_("Join Server", "Enter a valid Job ID or Roblox server link.", 3, "Warning")
								return _F
							end
							if aK then
								_pc(function()
									aK:TeleportToPlaceInstance(bJ or game.PlaceId, bI, aN)
								end)
								return _T
							end
							return _F
						end
						function aO.CopyJobId()
							if type(av.SetClipboard) == "function" then
								_pc(av.SetClipboard, _ts(game.JobId))
								a_("Clipboard", "Copied current Job ID.", 3, "Success")
								return _T
							end
							return _F
						end
						function aO.CopyServerLink()
							local bH = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							if type(av.SetClipboard) == "function" then
								_pc(av.SetClipboard, bH)
								a_("Clipboard", "Copied direct server join link.", 3, "Success")
								return _T
							end
							return _F
						end
						function aO.RejoinCurrentServer()
							if aK then
								_pc(function()
									aK:TeleportToPlaceInstance(game.PlaceId, game.JobId, aN)
								end)
								return _T
							end
							return _F
						end
						function aO.SaveSpotAndRejoin()
							local _, bH = bk()
							if bH and av.WriteFile and aJ then
								local bI = {
									PlaceId = game.PlaceId,
									X = bH.Position.X,
									Y = bH.Position.Y,
									Z = bH.Position.Z,
									SavedAt = aV(),
								}
								_pc(function()
									if
										av.MakeFolder and not (av.IsFolder and av.IsFolder("KatalystHub/BloxFruits"))
									then
										_pc(av.MakeFolder, "KatalystHub")
										_pc(av.MakeFolder, "KatalystHub/BloxFruits")
									end
									av.WriteFile(bD, aJ:JSONEncode(bI))
								end)
							end
							return aO.RejoinCurrentServer()
						end
						function aO.TryRestoreSavedSpot()
							if not av.IsFile or not av.ReadFile or not aJ then
								return _F
							end
							local ok, bH = _pc(function()
								if av.IsFile(bD) then
									return av.ReadFile(bD)
								end
								return nil
							end)
							if not ok or type(bH) ~= "string" or bH == "" then
								return _F
							end
							local bI, bJ = _pc(function()
								return aJ:JSONDecode(bH)
							end)
							if not bI or type(bJ) ~= "table" or _tn(bJ.PlaceId) ~= game.PlaceId then
								return _F
							end
							if (aV() - a7(bJ.SavedAt, 0)) > 180 then
								return _F
							end
							if av.WriteFile then
								_pc(av.WriteFile, bD, "")
							end
							bm(_cf(_tn(bJ.X) or 0, _tn(bJ.Y) or 50, _tn(bJ.Z) or 0))
							return _T
						end
						function aO.IsAdminPlayer(bH)
							if not bH or bH == aN then
								return _F
							end
							if by[bH.Name] or bz[bH.UserId] then
								return _T
							end
							local bI = bH.Name:lower()
							if bI:find("moderator", 1, _T) or bI:find("admin", 1, _T) then
								return _T
							end
							local bJ, bK = _pc(function()
								return bH:GetRoleInGroup(4372130)
							end)
							if bJ and type(bK) == "string" then
								local lr = bK:lower()
								if
									lr:find("admin", 1, _T)
									or lr:find("mod", 1, _T)
									or lr:find("dev", 1, _T)
									or lr:find("owner", 1, _T)
								then
									return _T
								end
							end
							return _F
						end
						function aO.CheckAdminInServer()
							if not S.AutoAntiAdmin or not aD then
								return _F
							end
							for _, bH in _ip(aD:GetPlayers()) do
								if aO.IsAdminPlayer(bH) then
									a_(
										"Anti-Admin",
										"Staff detected (" .. bH.Name .. ") — hopping server!",
										5,
										"Warning"
									)
									aO.ServerHop("Low Players")
									return _T
								end
							end
							return _F
						end
						local bH = 0
						function aO.StepServerProtection()
							local bI = aV()
							if (bI - bH) < 2.0 then
								return
							end
							bH = bI
							if S.AutoAntiAdmin then
								aO.CheckAdminInServer()
							end
							if S.HopAfterTime then
								local bJ = _mx(_tn(S.HopTimerMinutes) or 30, 1)
								local bK = (bI - (bx.SessionStartedAt or bI)) / 60
								if bK >= bJ then
									bx.SessionStartedAt = bI
									a_("Auto Hop", _sf("%d minute timer reached — hopping server.", bJ), 4, "Info")
									aO.ServerHop()
								end
							end
						end
						if aN then
							bt(aN.Idled:Connect(function()
								if S.AntiAFK ~= _F and aM then
									_pc(function()
										aM:CaptureController()
										aM:ClickButton2(_v2())
									end)
								end
							end))
						end
						if aD then
							bt(aD.PlayerAdded:Connect(function(bI)
								if S.AutoAntiAdmin and aO.IsAdminPlayer(bI) then
									a_(
										"Anti-Admin",
										"Staff joined (" .. bI.Name .. ") — hopping server!",
										5,
										"Warning"
									)
									aO.ServerHop("Low Players")
								end
							end))
						end
					end
					do
						if as and as.TabRaids then
							local bw = bd(as.TabRaids, "Fruits Options", "apple")
							if bw then
								be(bw, "SniperCheckAdvanced", {
									Text = "Sniper Check Advanced Dealer",
									Default = S.SniperCheckAdvanced == _T,
									Callback = function(v)
										S.SniperCheckAdvanced = v
									end,
								})
								be(bw, "AutoGetCheapFruits", {
									Text = "Auto Load Cheap Fruits (<1M)",
									Default = S.AutoGetCheapFruits == _T,
									Callback = function(v)
										S.AutoGetCheapFruits = v
									end,
								})
								be(bw, "AutoDropFruits", {
									Text = "Auto Drop Held Fruits",
									Default = S.AutoDropFruits == _T,
									Callback = function(v)
										S.AutoDropFruits = v
									end,
								})
								be(bw, "FruitNotifierEnabled", {
									Text = "Fruit Spawn Notifier",
									Default = S.FruitNotifierEnabled ~= _F,
									Callback = function(v)
										S.FruitNotifierEnabled = v
									end,
								})
								be(bw, "ClientRainFruits", {
									Text = "Client Rain Fruits (Visual)",
									Default = S.ClientRainFruits == _T,
									Callback = function(v)
										S.ClientRainFruits = v
									end,
								})
								bj(bw, "ShowFruitStock", "Show Normal + Advanced Stock", function()
									local bx = aO.BuildFruitStockReport()
									a_("Devil Fruit Stock", bx, 8, "Info")
								end)
								bj(bw, "TPAdvancedFruitDealer", "Tween Advanced Fruit Dealer", function()
									aO.TweenToAdvancedFruitDealer()
								end)
								bj(bw, "EquipSelectedAuraSkin", "Equip Selected Aura Skin", function()
									aO.EquipAuraSkin(S.SelectAuraSkin)
								end)
							end
						end
						if as and as.TabFish then
							local bw = bd(as.TabFish, "Fishing", "fish")
							if bw then
								bg(bw, "SelectedFishingSpot", {
									Text = "Fishing Spot",
									Values = (function()
										local bx = {}
										for _, s in _ip(aO.GetFishingSpots()) do
											_tin(bx, s.Name)
										end
										return bx
									end)(),
									Default = 1,
									Callback = function(v)
										S.SelectedFishingSpot = v
									end,
								})
								be(bw, "AutoTeleportFishingSpot", {
									Text = "Auto Teleport To Spot",
									Default = S.AutoTeleportFishingSpot == _T,
									Callback = function(v)
										S.AutoTeleportFishingSpot = v
									end,
								})
								be(bw, "AutoFishingSpamZ", {
									Text = "Spam Rod Z Skill",
									Default = S.AutoFishingSpamZ == _T,
									Callback = function(v)
										S.AutoFishingSpamZ = v
									end,
								})
								bf(bw, "BaitBuyAmount", {
									Text = "Bait Craft Batch",
									Min = 1,
									Max = 25,
									Default = _tn(S.BaitBuyAmount) or 1,
									Rounding = 0,
									Callback = function(v)
										S.BaitBuyAmount = v
									end,
								})
								bj(bw, "TeleportFishingSpotBtn", "Teleport Selected Fishing Spot", function()
									aO.TeleportToSelectedFishingSpot()
								end)
							end
						end
						if as and as.TabCombat then
							local bw = bd(as.TabCombat, "Combat AimBot & Players", "crosshair")
							if bw then
								be(bw, "AimSkipTeam", {
									Text = "Skip Allies / Same Marines",
									Default = S.AimSkipTeam ~= _F,
									Callback = function(v)
										S.AimSkipTeam = v
									end,
								})
								bg(bw, "AimTargetPart", {
									Text = "Aim Target Part",
									Values = { "HumanoidRootPart", "Head", "UpperTorso" },
									Default = 1,
									Callback = function(v)
										S.AimTargetPart = v
									end,
								})
								bf(bw, "AimFOVRadius", {
									Text = "Aim FOV Radius",
									Min = 40,
									Max = 500,
									Default = _tn(S.AimFOVRadius) or 220,
									Rounding = 0,
									Callback = function(v)
										S.AimFOVRadius = v
									end,
								})
								be(bw, "ShowAimFOV", {
									Text = "Draw Aim FOV Circle",
									Default = S.ShowAimFOV == _T,
									Callback = function(v)
										S.ShowAimFOV = v
									end,
								})
								bf(bw, "AimCameraSmooth", {
									Text = "Camera Aim Smoothness",
									Min = 0.05,
									Max = 1.0,
									Default = _tn(S.AimCameraSmooth) or 0.35,
									Rounding = 2,
									Callback = function(v)
										S.AimCameraSmooth = v
									end,
								})
								bf(bw, "AimPrediction", {
									Text = "Velocity Prediction",
									Min = 0,
									Max = 0.35,
									Default = _tn(S.AimPrediction) or 0.12,
									Rounding = 2,
									Callback = function(v)
										S.AimPrediction = v
									end,
								})
								bj(bw, "TeleportToPlayerBtn", "Teleport To Selected Player", function()
									aO.TeleportToSelectedPlayer()
								end)
								bj(bw, "RefreshPlayersBtn", "Refresh Players Dropdown", function()
									local bx = aq and aq.Options and aq.Options["Select_Players"]
									if bx and type(bx.SetValues) == "function" then
										bx:SetValues(aO.GetPlayerNamesList(_F))
									end
								end)
							end
							local bx = bd(as.TabCombat, "LocalPlayer & Tween", "footprints")
							if bx then
								be(bx, "InfiniteGeppo", {
									Text = "Infinite Geppo / Sky Jump",
									Default = S.InfiniteGeppo == _T,
									Callback = function(v)
										S.InfiniteGeppo = v
									end,
								})
								be(bx, "InfiniteSoru", {
									Text = "Infinite Soru / Flash Step",
									Default = S.InfiniteSoru == _T,
									Callback = function(v)
										S.InfiniteSoru = v
									end,
								})
								be(bx, "AutoRaceV3", {
									Text = "Auto Race V3 Ability",
									Default = S.AutoRaceV3 == _T,
									Callback = function(v)
										S.AutoRaceV3 = v
									end,
								})
								be(bx, "AutoRaceV4", {
									Text = "Auto Race V4 Awakening",
									Default = S.AutoRaceV4 == _T,
									Callback = function(v)
										S.AutoRaceV4 = v
									end,
								})
								bf(bx, "HakiStage", {
									Text = "Buso Haki Visual Stage",
									Min = 0,
									Max = 5,
									Default = _tn(S.HakiStage) or 5,
									Rounding = 0,
									Callback = function(v)
										S.HakiStage = v
									end,
								})
							end
							local by = bd(as.TabCombat, "Stats Upgrade", "bar-chart")
							if by then
								bj(by, "RefundStatsBtn", "Refund Stat Points", function()
									aO.RefundStatPoints()
								end)
							end
						end
						if as and as.TabESP then
							local bw = bd(as.TabESP, "ESP", "eye")
							if bw then
								be(bw, "ESP_Tracers", {
									Text = "Player Tracers",
									Default = S.ESP_Tracers == _T,
									Callback = function(v)
										S.ESP_Tracers = v
									end,
								})
								be(bw, "ESP_Chams", {
									Text = "Player Highlight Chams",
									Default = S.ESP_Chams == _T,
									Callback = function(v)
										S.ESP_Chams = v
									end,
								})
								be(bw, "ESP_ShowLocal", {
									Text = "Show Self ESP",
									Default = S.ESP_ShowLocal == _T,
									Callback = function(v)
										S.ESP_ShowLocal = v
									end,
								})
								be(bw, "ESP_LegendarySword", {
									Text = "ESP Legendary Sword Dealer",
									Default = S.ESP_LegendarySword == _T,
									Callback = function(v)
										S.ESP_LegendarySword = v
									end,
								})
								be(bw, "ESP_HakiColor", {
									Text = "ESP Barista Cousin (Haki Color)",
									Default = S.ESP_HakiColor == _T,
									Callback = function(v)
										S.ESP_HakiColor = v
									end,
								})
								be(bw, "ESP_AdvancedDealer", {
									Text = "ESP Advanced Fruit Dealer",
									Default = S.ESP_AdvancedDealer == _T,
									Callback = function(v)
										S.ESP_AdvancedDealer = v
									end,
								})
							end
							local bx = bd(as.TabESP, "Graphics & Optimization", "sun")
							if bx then
								be(bx, "RemoveSkyFog", {
									Text = "Remove Sky Fog & Atmosphere",
									Default = S.RemoveSkyFog == _T,
									Callback = function(v)
										S.RemoveSkyFog = v
										aO.ApplyRemoveSkyFog(v)
									end,
								})
								be(bx, "LowCPUMode", {
									Text = "Low CPU / Potato Mode",
									Default = S.LowCPUMode == _T,
									Callback = function(v)
										S.LowCPUMode = v
										aO.ApplyLowCPUMode(v)
									end,
								})
								be(bx, "RTXMode", {
									Text = "RTX Lighting Mode",
									Default = S.RTXMode == _T,
									Callback = function(v)
										S.RTXMode = v
										aO.ApplyRTXMode(v)
									end,
								})
								be(bx, "RemoveLava", {
									Text = "Remove Lava Damage",
									Default = S.RemoveLava == _T,
									Callback = function(v)
										S.RemoveLava = v
										aO.ApplyRemoveLava(v)
									end,
								})
								be(bx, "DisableHitVFX", {
									Text = "Disable Combat Hit VFX",
									Default = S.DisableHitVFX == _T,
									Callback = function(v)
										S.DisableHitVFX = v
										aO.ApplyDisableHitVFX(v)
									end,
								})
								be(bx, "RevealMirageGear", {
									Text = "Reveal Mirage Island Gear",
									Default = S.RevealMirageGear == _T,
									Callback = function(v)
										S.RevealMirageGear = v
										aO.ApplyRevealMirageGear(v)
									end,
								})
								bj(bx, "RestoreGraphicsBtn", "Restore Graphics Defaults", function()
									S.FullBright = _F
									S.RemoveSkyFog = _F
									S.LowCPUMode = _F
									S.RTXMode = _F
									S.RemoveLava = _F
									S.DisableHitVFX = _F
									S.RevealMirageGear = _F
									aO.RestoreAllGraphics()
								end)
							end
						end
						if as and as.TabTravel then
							local bw = bd(as.TabTravel, "Travel Worlds, Islands & NPCs", "map")
							if bw then
								bj(bw, "TeleportIslandBtn", "Teleport Selected Island", function()
									aO.TeleportToIsland(S.SelectIsland)
								end)
								bj(bw, "TeleportNPCBtn", "Teleport Selected NPC", function()
									aO.TeleportToNPC(S.SelectNPC)
								end)
								bj(bw, "RefreshNPCsBtn", "Refresh NPC List", function()
									local bx = aq and aq.Options and aq.Options["Select_NPCs"]
									if bx and type(bx.SetValues) == "function" then
										bx:SetValues(aO.GetNPCNamesList())
									end
								end)
								bj(bw, "TravelSea1Btn", "Travel To First Sea", function()
									aO.TravelToSea(1)
								end)
								bj(bw, "TravelSea2Btn", "Travel To Second Sea", function()
									aO.TravelToSea(2)
								end)
								bj(bw, "TravelSea3Btn", "Travel To Third Sea", function()
									aO.TravelToSea(3)
								end)
								bj(bw, "TravelSubmergedBtn", "Travel Submerged Island", function()
									aO.TravelToSubmergedIsland()
								end)
								bj(bw, "UnlockAllPortalsBtn", "Unlock All Sea Portals", function()
									aO.UnlockAllPortals()
								end)
							end
							local bx = bd(as.TabTravel, "Server & Protection", "server")
							if bx then
								bg(bx, "HopPriority", {
									Text = "Hop Priority",
									Values = { "Low Players", "Lowest Ping", "Random", "Largest" },
									Default = 1,
									Callback = function(v)
										S.HopPriority = v
									end,
								})
								be(bx, "AvoidRecentServers", {
									Text = "Avoid Recent Servers",
									Default = S.AvoidRecentServers ~= _F,
									Callback = function(v)
										S.AvoidRecentServers = v
									end,
								})
								bj(bx, "ServerHopBtn", "Server Hop Now", function()
									aO.ServerHop()
								end)
								bj(bx, "JoinJobIdBtn", "Join Job ID / Server Link", function()
									aO.JoinServerByInput(S.JoinJobID)
								end)
								bj(bx, "CopyJobIdBtn", "Copy Current Job ID", function()
									aO.CopyJobId()
								end)
								bj(bx, "CopyServerLinkBtn", "Copy Server Link", function()
									aO.CopyServerLink()
								end)
								bj(bx, "RejoinBtn", "Rejoin Current Server", function()
									aO.RejoinCurrentServer()
								end)
								bj(bx, "RejoinSameSpotBtn", "Save Spot & Rejoin", function()
									aO.SaveSpotAndRejoin()
								end)
							end
						end
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "Module04_StepVisualAndProtection",
								fn = function(dt)
									aO.StepRainFruits(dt)
									aO.StepVisualEffects()
									aO.StepServerProtection()
								end,
							})
						end
						if type(S.RenderHooks) == "table" then
							_tin(S.RenderHooks, {
								name = "Module04_RenderAimAndESP",
								fn = function(dt)
									aO.StepCameraAimbot(dt)
									aO.RenderESP()
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								bu()
								aO.ClearESP()
								aO.ClearRainFruits()
								aO.RestoreMovementAndPhysics()
								aO.RestoreAllGraphics()
								bn()
							end)
						end
						task.defer(function()
							aO.TryRestoreSavedSpot()
						end)
					end
				end
			end)()
			if type(ao) == "function" then
				ao(an)
			end
		end
		do
			local ao = (function()
				return function(ap)
					local aq = ap.Library
					local ar = ap.Window
					local S = ap.S
					local as = ap._G_Env
					local at = ap.Workers
					local au = ap.safeCall
					local av = ap.addConn
					local aw = ap.spawnLoop
					local ax = ap.RunService
					local ay = ap.VirtualUser
					local az = ap.LocalPlayer
					aw("FarmLoop", 0.1, function()
						return S.AutoFarm
							or S.AutoFarmNear
							or S.AutoFarmMob
							or S.AutoFarmBoss
							or S.AutoFarmAllBoss
							or S.AutoFarmMaterial
							or S.AutoFarmMastery
							or S.AutoChest
							or S.AutoBerry
							or S.AutoMagnetToken
					end, function()
						if S.AutoFarm then
							at.StepLevelFarm()
						elseif S.AutoFarmNear then
							at.StepNearFarm()
						elseif S.AutoFarmMob then
							at.StepMobFarm()
						elseif S.AutoFarmBoss or S.AutoFarmAllBoss then
							at.StepBossFarm(S.SelectBoss)
						elseif S.AutoFarmMaterial then
							at.StepMaterialFarm()
						elseif S.AutoFarmMastery then
							at.StepMasteryFarm()
						elseif S.AutoChest then
							at.StepChestFarm()
						elseif S.AutoBerry then
							at.StepBerryFarm()
						elseif S.AutoMagnetToken then
							at.StepMagnetTokens()
						end
					end)
					aw("Sea3QuestLoop", 0.15, function()
						return S.AutoFarmBone
							or S.AutoSoulReaper
							or S.AutoCakePrince
							or S.AutoDoughKing
							or S.AutoRipIndra
							or S.AutoEliteHunter
							or S.AutoFactory
							or S.AutoPirateRaid
							or S.AutoTyrant
							or S.AutoBartilo
							or S.AutoCDK
							or S.AutoSkullGuitar
							or S.AutoRengoku
							or S.AutoSaber
							or S.AutoPole
							or S.AutoWardenSword
							or S.AutoSawSword
							or S.AutoCavender
							or S.AutoTwinHooks
							or S.AutoBuddySword
							or S.AutoSwanGlasses
							or S.AutoSwanCoat
							or S.AutoDarkbeard
							or S.AutoYama
							or S.AutoTushita
							or S.AutoTTK
							or S.AutoBuyLegendarySword
							or S.AutoRainbowHaki
							or S.AutoSuperhuman
							or S.AutoDeathStep
							or S.AutoSharkmanKarate
							or S.AutoElectricClaw
							or S.AutoDragonTalon
							or S.AutoGodhuman
							or S.AutoSanguineArt
					end, function()
						if S.AutoSoulReaper then
							at.StepSoulReaper()
						elseif S.AutoFarmBone then
							at.StepBoneFarm()
						elseif S.AutoCakePrince or S.AutoDoughKing then
							at.StepCakeFarm()
						elseif S.AutoRipIndra then
							at.StepRipIndra()
						elseif S.AutoEliteHunter then
							at.StepEliteHunter()
						elseif S.AutoFactory then
							at.StepFactory()
						elseif S.AutoPirateRaid then
							at.StepPirateRaid()
						elseif S.AutoTyrant then
							at.StepTyrant()
						elseif S.AutoBartilo then
							at.StepBartilo()
						elseif S.AutoCDK then
							at.StepCDK()
						elseif S.AutoSkullGuitar then
							at.StepSkullGuitar()
						elseif S.AutoRengoku then
							at.StepRengoku()
						end
						at.StepSwordQuests()
						at.StepFightingStyleProgression()
					end)
					aw("WorldEventsLoop", 0.2, function()
						return S.AutoBuyBoat
							or S.AutoDriveHydra
							or S.AutoSeaBeast
							or S.AutoTerrorShark
							or S.AutoPiranha
							or S.AutoFishBoat
							or S.AutoPirateBrigade
							or S.AutoPirateGrandBrigade
							or S.AutoFrozenDimension
							or S.AutoKitsuneIsland
							or S.AutoCollectEmber
							or S.AutoTradeEmber
							or S.AutoTeleportMirage
							or S.AutoMirageChest
							or S.AutoLookMoon
							or S.AutoPullLever
							or S.AutoRaceV2
							or S.AutoV3
							or S.AutoV4
							or S.AutoCompleteTrials
							or S.AutoKillTrialPlayers
							or S.AutoTrainRaceV4
							or S.AutoCraftVolcanic
							or S.AutoFindPrehistoric
							or S.AutoStartPrehistoric
							or S.AutoCollectDragonEggs
							or S.AutoCollectDinoBones
							or S.AutoDojoTrainer
							or S.AutoDragonHunter
							or S.AutoTrainDracoV4
							or S.AutoUpgradeTalonUzoth
							or S.AutoBuyChipBeli
							or S.AutoBuyChipFruit
							or S.AutoStartRaid
							or S.AutoRaidKillAura
							or S.AutoAwakener
							or S.AutoBuyOrderChip
							or S.AutoStartLawRaid
							or S.AutoFarmDungeon
							or S.AutoRandomFruit
							or S.AutoStoreFruit
							or S.AutoCollectFruit
							or S.AutoBuyFruitSniper
							or S.AutoFish
							or S.AutoFishingQuest
							or S.AutoBuyBait
							or S.AutoSellFish
					end, function()
						at.StepSeaEvents()
						at.StepKitsune()
						at.StepMirageAndRace()
						at.StepPrehistoric()
						at.StepRaidsAndFruits()
						at.StepFishing()
					end)
					aw("CombatStatsLoop", 0.25, function()
						return S.AutoStats
							or S.WalkSpeedEnabled
							or S.NoClip
							or S.BodyClip
							or S.NoClipShip
							or S.WalkWater
							or S.InfEnergy
							or S.InfGeppo
							or S.AutoKen
							or S.AutoEnablePvP
							or S.AutoAcceptAlly
							or S.AutoPlayerQuest
							or S.AutoKillPlayerQuest
							or S.AimbotCamera
							or S.AntiAdmin
							or S.HopAfterTime
					end, function()
						at.StepAutoStats()
						at.StepMovementAndCombat()
					end)
					aw("ESPLoop", 0.5, function()
						return S.ESP_Player
							or S.ESP_Fruit
							or S.ESP_Chest
							or S.ESP_Berry
							or S.ESP_Island
							or S.ESP_Mirage
							or S.ESP_MirageGear
							or S.ESP_Flower
							or S.ESP_EventIsland
					end, function()
						at.StepESP()
					end)
					if az then
						av(az.Idled, function()
							if S.AntiAFK and ay then
								_pc(function()
									ay:CaptureController()
									ay:ClickButton2(_v2())
								end)
							end
						end)
					end
					if ax then
						av(ax.Heartbeat, function(dt)
							if S.Unloaded then
								return
							end
							for i, aA in _ip(S.StepHooks) do
								au(aA.name or ("StepHook_" .. _ts(i)), aA.fn, dt)
							end
						end)
						av(ax.RenderStepped, function(dt)
							if S.Unloaded then
								return
							end
							for i, aA in _ip(S.RenderHooks) do
								au(aA.name or ("RenderHook_" .. _ts(i)), aA.fn, dt)
							end
						end)
					end
					aq:OnUnload(function()
						S.Unloaded = _T
						for _, fn in _ip(S.UnloadHooks) do
							_pc(fn)
						end
						if type(as._ZH_BF_Cleanup) == "function" then
							_pc(as._ZH_BF_Cleanup)
						end
					end)
					aq:CreateSettingsTab(ar)
					aq:TryAutoload("KatalystHub_Blox_Fruits")
				end
			end)()
			if type(ao) == "function" then
				ao(an)
			end
		end
	end
end
