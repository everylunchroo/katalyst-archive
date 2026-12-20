return function()
	return function(CTX)
		local e = game:GetService("Players")
		local f = game:GetService("ReplicatedStorage")
		local h = game:GetService("RunService")
		local j = game:GetService("TweenService")
		local l = game:GetService("Lighting")
		local o = game:GetService("UserInputService")
		local q = game:GetService("TeleportService")
		local u = game:GetService("HttpService")
		local w = game:GetService("VirtualUser")
		local A = game:GetService("VirtualInputManager")
		local E = e.LocalPlayer
		local F = CTX.ZeroUI()
		local G = "The_Veil"
		local H = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Godly", "Unobtainable" }
		local I = { "The Pit", "The Cell Of Life", "Sky Island", "Roman Antique", "Goblin Army" }
		local J = { "Clement, Merchant", "David, Merchant", "Roman Antique" }
		local K = {
			AutoEquip = _F,
			AutoM1 = _F,
			AutoM2 = _F,
			AutoWeave = _F,
			AutoBeam = _F,
			AutoSuperRun = _F,
			NoDashCD = _F,
			QDNoSlow = _F,
			NoStun = _F,
			HitboxExpander = _F,
			HitboxSize = 10,
			InstaKill = _F,
			KillRange = 25,
			NoAnims = _F,
			AnimSpeed = _F,
			AnimSpeedSlider = 1.5,
			MobSelect = "Nearest Mob",
			MobFarm = _F,
			MobFarmMode = "Behind",
			MobFarmDist = 5,
			MobFarmOffX = 0,
			MobFarmOffY = 2,
			BossFarm = _F,
			BossFarmMode = "Behind",
			BossFarmDist = 8,
			BossFarmOffX = 0,
			BossFarmOffY = 4,
			BossRewardWebhook = "",
			CellFarm = _F,
			CellTweenSpeed = 120,
			PlayerFarm = _F,
			PlrFarmTarget = "",
			RarityFarm = _F,
			TrinketFarm = _F,
			TrinketFilter = {},
			ChestFarm = _F,
			AutoPickup = _F,
			SellRarities = {},
			AutoSell = _F,
			TrashRarities = {},
			AutoTrash = _F,
			NPCShopTarget = "Clement, Merchant",
			TPWaypointSelect = "",
			TPAreaSelect = "The Pit",
			TPNpcSelect = "",
			CustomCoords = "",
			SavedSpot = nil,
			SpectatePlayers = "",
			FlingTarget = "",
			Speedhack = _F,
			SpeedhackSpeed = 52,
			Fly = _F,
			FlySpeed = 85,
			InfiniteJump = _F,
			InfiniteJumpHeight = 52,
			JumpFix = _F,
			Noclip = _F,
			ClickTP = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			ShowLocalESP = _F,
			ESPTargetOnly = _F,
			ESPTargetPlayer = "",
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			MobESP = _F,
			MobESPColor = _cr(255, 95, 70),
			NpcESP = _F,
			NpcESPColor = _cr(125, 255, 160),
			ChestESP = _F,
			DropESP = _F,
			ESPRarityFilter = {},
			TrinketESP = _F,
			CampfireESP = _F,
			ESPDist = 3000,
			FullBright = _F,
			NoFog = _F,
			NoAtmosphere = _F,
			AntiLag = _F,
			AutoSpawn = _F,
			RFAutoSlot = "1",
			TPOnDeath = _F,
			KickNearby = _F,
			KickNearbyDist = 80,
			AntiVoid = _F,
			NoKillbricks = _F,
			AntiAFK = _F,
			HopTo = "Random",
			HopTimer = _F,
			HopTimerMinutes = 20,
		}
		local L = {}
		local N = {}
		local O = {}
		local Q = {}
		local V = {}
		local X = {}
		local Y = {}
		local Z = nil
		local aa = nil
		local ab = nil
		local ac = nil
		local ad = nil
		local function ae(af, fn, ...)
			local ok, ag = _pc(fn, ...)
			if not ok and not N[af] then
				N[af] = _T
				warn("[KatalystHub:" .. G .. "] " .. _ts(af) .. ": " .. _ts(ag))
			end
			return ok, ag
		end
		local function af(ag)
			local ah = L[ag]
			if ah then
				if _tf(ah) == "RBXScriptConnection" or (type(ah) == "table" and type(ah.Disconnect) == "function") then
					_pc(function()
						ah:Disconnect()
					end)
				end
				L[ag] = nil
			end
		end
		local function ag(ah, ai, fn)
			af(ah)
			K[ah] = _T
			_tks(function()
				while K[ah] and not F.Unloaded do
					ae("Loop:" .. ah, fn)
					_tkw(ai)
				end
			end)
		end
		local function ah()
			return E and E.Character or nil
		end
		local function ai()
			local aj = ah()
			if not aj then
				return nil
			end
			return aj:FindFirstChild("HumanoidRootPart") or aj:FindFirstChild("Torso") or aj.PrimaryPart
		end
		local function aj()
			local ak = ah()
			if not ak then
				return nil
			end
			return ak:FindFirstChildOfClass("Humanoid")
		end
		local function ak(al)
			local am = f:FindFirstChild("Remotes")
			if am then
				local an = am:FindFirstChild(al, _T)
				if an then
					return an
				end
			end
			local an = f:FindFirstChild(al, _T)
			if an and (an:IsA("RemoteEvent") or an:IsA("RemoteFunction")) then
				return an
			end
			return nil
		end
		local function al(am, ...)
			local an = ak(am)
			if an and an:IsA("RemoteEvent") then
				ae("Remote:" .. am, an.FireServer, an, ...)
				return _T
			end
			return _F
		end
		local function am(an, ...)
			local ao = ak(an)
			if ao and ao:IsA("RemoteFunction") then
				local ok, aq = ae("Invoke:" .. an, ao.InvokeServer, ao, ...)
				if ok then
					return aq
				end
			end
			return nil
		end
		local function an(ao)
			if not ao then
				return nil
			end
			if ao:IsA("BasePart") then
				return ao
			end
			if ao:IsA("Model") then
				return ao:FindFirstChild("HumanoidRootPart")
					or ao.PrimaryPart
					or ao:FindFirstChild("Torso")
					or ao:FindFirstChild("Head")
					or ao:FindFirstChildWhichIsA("BasePart", _T)
			end
			return ao:FindFirstChildWhichIsA("BasePart", _T)
		end
		local function ao()
			if ad then
				_pc(function()
					ad:Cancel()
				end)
				ad = nil
			end
		end
		local function aq(cf, ar, as)
			local at = ai()
			if not at or not cf then
				return _F
			end
			if ar then
				local au = (cf.Position - at.Position).Magnitude
				local av = _mc(au / _mx(as or 120, 15), 0.05, 8)
				ao()
				at.AssemblyLinearVelocity = _V3.zero
				ad = j:Create(at, _tw(av, Enum.EasingStyle.Linear), { CFrame = cf })
				ad:Play()
				return _T
			end
			at.AssemblyLinearVelocity = _V3.zero
			at.AssemblyAngularVelocity = _V3.zero
			at.CFrame = cf
			return _T
		end
		local function ar(as)
			if _tf(as) ~= "Instance" or type(fireproximityprompt) ~= "function" then
				return _F
			end
			local at = as:IsA("ProximityPrompt") and as or as:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if not at then
				return _F
			end
			return _pc(fireproximityprompt, at)
		end
		local function as(at)
			if A and type(A.SendMouseButtonEvent) == "function" then
				_pc(function()
					A:SendMouseButtonEvent(0, 0, at, _T, game, 1)
					A:SendMouseButtonEvent(0, 0, at, _F, game, 1)
				end)
			end
		end
		local function at(au)
			if A and type(A.SendKeyEvent) == "function" then
				_pc(function()
					A:SendKeyEvent(_T, au, _F, game)
					_tkw(0.04)
					A:SendKeyEvent(_F, au, _F, game)
				end)
			end
		end
		local function au(av)
			if not av then
				return nil
			end
			return av:GetAttribute("NPCID") or av:GetAttribute("npcId") or av:GetAttribute("NpcName") or av.Name
		end
		local function av(aw)
			if not aw or not aw:IsA("Model") or aw == ah() then
				return _F
			end
			if e:GetPlayerFromCharacter(aw) then
				return _F
			end
			local ax = aw:FindFirstChildOfClass("Humanoid")
			if not ax or ax.Health <= 0 then
				return _F
			end
			if aw:GetAttribute("Friendly") == _T or aw.Name == "Training Dummy" then
				return _F
			end
			return an(aw) ~= nil
		end
		local function aw()
			local ax = {}
			local ay = {}
			local az = {
				workspace:FindFirstChild("Mobs"),
				workspace:FindFirstChild("Live"),
				workspace:FindFirstChild("Enemies"),
				workspace,
			}
			for _, aA in _ip(az) do
				if aA then
					for _, aB in _ip(aA:GetChildren()) do
						if av(aB) and not ay[aB] then
							ay[aB] = _T
							_tin(ax, aB)
						end
					end
				end
			end
			return ax
		end
		local function ax()
			local ay = { "Nearest Mob" }
			local az = {}
			for _, aA in _ip(aw()) do
				local aB = au(aA)
				if aB and not az[aB] then
					az[aB] = _T
					_tin(ay, aB)
				end
			end
			table.sort(ay, function(a, b)
				if a == "Nearest Mob" then
					return _T
				end
				if b == "Nearest Mob" then
					return _F
				end
				return a < b
			end)
			return ay
		end
		local function ay()
			local az = {}
			local wp = workspace:FindFirstChild("Waypoints")
			if wp then
				for _, aA in _ip(wp:GetChildren()) do
					_tin(az, aA.Name)
				end
			end
			table.sort(az)
			return az
		end
		local function az()
			local aA = {}
			local aB = {}
			local aC = workspace:FindFirstChild("NPCs")
			if aC then
				for _, aD in _ip(aC:GetChildren()) do
					if not aB[aD.Name] then
						aB[aD.Name] = _T
						_tin(aA, aD.Name)
					end
				end
			end
			table.sort(aA)
			return aA
		end
		local function aA()
			local aB = {}
			for _, aC in _ip(e:GetPlayers()) do
				if aC ~= E then
					_tin(aB, aC.Name)
				end
			end
			table.sort(aB)
			return aB
		end
		local function aB(aC, aD, aE, aF, aG)
			local aH = an(aC)
			if not aH then
				return nil
			end
			local aI
			if aD == "Above" then
				aI = _vn(aF or 0, _ma(aE or 5) + (aG or 2), 0)
			elseif aD == "Below" then
				aI = _vn(aF or 0, -(_ma(aE or 5) + 2), 0)
			else
				aI = -aH.CFrame.LookVector * (aE or 5) + _vn(aF or 0, aG or 2, 0)
			end
			return _CF.lookAt(aH.Position + aI, aH.Position)
		end
		local function aC(aD)
			if not aD then
				return "Common"
			end
			local aE = aD:GetAttribute("Rarity")
			if type(aE) == "string" and #aE > 0 then
				return aE
			end
			local aF = aD:FindFirstChild("Rarity")
			if aF and aF:IsA("StringValue") and #aF.Value > 0 then
				return aF.Value
			end
			return "Common"
		end
		local function aD(aE, aF)
			if type(aE) ~= "table" then
				return 0
			end
			local aG = E and E:FindFirstChild("Backpack")
			if not aG then
				return 0
			end
			local aH = {}
			for _, aI in _ip(aG:GetChildren()) do
				local aJ = aC(aI)
				if aE[aJ] then
					_tin(aH, aI.Name)
				end
			end
			if #aH > 0 then
				al(aF, aH)
			end
			return #aH
		end
		local function aE()
			local aF = {}
			for aG in string.gmatch(K.ESPWhitelist or "", "[^,]+") do
				local aH = aG:match("^%s*(.-)%s*$"):lower()
				if #aH > 0 then
					aF[aH] = _T
				end
			end
			return aF
		end
		local function aF(aG)
			local aH = O[aG]
			if aH then
				for _, aI in _ip(aH) do
					_pc(function()
						if aI and aI.Parent then
							aI:Destroy()
						end
					end)
				end
				O[aG] = nil
			end
		end
		local function aG(aH, aI, aJ, aK)
			if not aI or not aI.Parent then
				return
			end
			local aL = an(aI)
			if not aL then
				return
			end
			O[aH] = O[aH] or {}
			local hl = _iw("Highlight")
			hl.Name = "_ZeroESP_HL"
			hl.FillColor = aK
			hl.OutlineColor = aK
			hl.FillTransparency = 0.72
			hl.OutlineTransparency = 0.15
			hl.Adornee = aI
			hl.Parent = aI
			_tin(O[aH], hl)
			local bb = _iw("BillboardGui")
			bb.Name = "_ZeroESP_BB"
			bb.AlwaysOnTop = _T
			bb.Size = _uo(190, 38)
			bb.StudsOffset = _vn(0, 3.2, 0)
			bb.MaxDistance = K.ESPDist or 3000
			bb.Adornee = aL
			bb.Parent = aL
			local aM = _iw("TextLabel")
			aM.Size = _us(1, 1)
			aM.BackgroundTransparency = 1
			aM.Text = aJ
			aM.TextColor3 = aK
			aM.TextStrokeTransparency = 0.2
			aM.Font = Enum.Font.GothamBold
			aM.TextSize = 13
			aM.Parent = bb
			_tin(O[aH], bb)
		end
		local function aH()
			aF("Players")
			aF("Mobs")
			aF("NPCs")
			aF("Chests")
			aF("Drops")
			aF("Trinkets")
			aF("Campfires")
			local aI = ai()
			local wl = aE()
			if K.PlayerESPEnabled then
				local aJ, aK = nil, math.huge
				if K.ESPNearestOnly and aI then
					for _, aL in _ip(e:GetPlayers()) do
						if aL ~= E and aL.Character then
							local p = an(aL.Character)
							if p then
								local d = (p.Position - aI.Position).Magnitude
								if d < aK then
									aK = d
									aJ = aL
								end
							end
						end
					end
				end
				for _, aL in _ip(e:GetPlayers()) do
					local aM = (aL ~= E or K.ShowLocalESP)
						and not wl[aL.Name:lower()]
						and (not K.ESPTargetOnly or aL.Name == K.ESPTargetPlayer)
						and (not K.ESPNearestOnly or aL == aJ or (aL == E and K.ShowLocalESP))
					if aM and aL.Character then
						local p = an(aL.Character)
						if p then
							local aN = aI and _mf((p.Position - aI.Position).Magnitude) or 0
							if aN <= K.ESPDist then
								local aO = aL.Character:FindFirstChildOfClass("Humanoid")
								local aP = aO and _sf(" [%d/%d]", _mf(aO.Health), _mf(aO.MaxHealth)) or ""
								aG("Players", aL.Character, _sf("%s%s (%dm)", aL.DisplayName, aP, aN), K.PlayerESPColor)
							end
						end
					end
				end
			end
			if K.MobESP then
				for _, aJ in _ip(aw()) do
					local p = an(aJ)
					if p then
						local aK = aI and _mf((p.Position - aI.Position).Magnitude) or 0
						if aK <= K.ESPDist then
							local aL = aJ:FindFirstChildOfClass("Humanoid")
							local aM = aL and _sf(" [%d]", _mf(aL.Health)) or ""
							aG("Mobs", aJ, _sf("%s%s (%dm)", au(aJ) or aJ.Name, aM, aK), K.MobESPColor)
						end
					end
				end
			end
			if K.NpcESP then
				local aJ = workspace:FindFirstChild("NPCs")
				if aJ then
					for _, aK in _ip(aJ:GetChildren()) do
						local p = an(aK)
						if p then
							local aL = aI and _mf((p.Position - aI.Position).Magnitude) or 0
							if aL <= K.ESPDist then
								aG("NPCs", aK, _sf("%s (%dm)", aK.Name, aL), K.NpcESPColor)
							end
						end
					end
				end
			end
			if K.ChestESP then
				local aJ = workspace:FindFirstChild("Chests")
				if aJ then
					for _, ch in _ip(aJ:GetChildren()) do
						local p = an(ch)
						if p then
							local aK = aI and _mf((p.Position - aI.Position).Magnitude) or 0
							if aK <= K.ESPDist then
								aG("Chests", ch, _sf("%s (%dm)", ch.Name, aK), _cr(255, 215, 70))
							end
						end
					end
				end
			end
			if K.DropESP then
				local aJ = workspace:FindFirstChild("Drops")
				if aJ then
					local aK = next(K.ESPRarityFilter) ~= nil
					for _, aL in _ip(aJ:GetChildren()) do
						local aM = aC(aL)
						if not aK or K.ESPRarityFilter[aM] then
							local p = an(aL)
							if p then
								local aN = aI and _mf((p.Position - aI.Position).Magnitude) or 0
								if aN <= K.ESPDist then
									aG("Drops", aL, _sf("[%s] %s (%dm)", aM, aL.Name, aN), _cr(255, 170, 60))
								end
							end
						end
					end
				end
			end
			if K.TrinketESP then
				local aJ = workspace:FindFirstChild("Trinkets") or workspace:FindFirstChild("TrinketSpawns")
				if aJ then
					for _, tr in _ip(aJ:GetChildren()) do
						local p = an(tr)
						if p then
							local aK = aI and _mf((p.Position - aI.Position).Magnitude) or 0
							if aK <= K.ESPDist then
								aG("Trinkets", tr, _sf("%s (%dm)", tr.Name, aK), _cr(160, 120, 255))
							end
						end
					end
				end
			end
			if K.CampfireESP then
				local aJ = workspace:FindFirstChild("Campfires")
				if aJ then
					for _, aK in _ip(aJ:GetChildren()) do
						local p = an(aK)
						if p then
							local aL = aI and _mf((p.Position - aI.Position).Magnitude) or 0
							if aL <= K.ESPDist then
								aG("Campfires", aK, _sf("Campfire (%dm)", aL), _cr(255, 130, 50))
							end
						end
					end
				end
			end
		end
		local function aI()
			for aJ, aK in _pr(V) do
				if aJ and aJ.Parent then
					_pc(function()
						aJ.Size = aK.Size
						aJ.Transparency = aK.Transparency
						aJ.CanCollide = aK.CanCollide
					end)
				end
			end
			table.clear(V)
		end
		local function aJ()
			for aK, aL in _pr(Q) do
				if aK and aK.Parent then
					_pc(function()
						aK.CanCollide = aL
					end)
				end
			end
			table.clear(Q)
		end
		local function aK()
			for aL, aM in _pr(X) do
				if aL and aL.Parent then
					_pc(function()
						aL.CanTouch = aM
					end)
				end
			end
			table.clear(X)
		end
		local function aL()
			for aM, aN in _pr(Y) do
				if aM and aM.Parent then
					_pc(function()
						aM.Enabled = aN
					end)
				end
			end
			table.clear(Y)
		end
		local function aM()
			if ab then
				_pc(function()
					l.Brightness = ab.Brightness
					l.ClockTime = ab.ClockTime
					l.FogStart = ab.FogStart
					l.FogEnd = ab.FogEnd
					l.GlobalShadows = ab.GlobalShadows
					l.Ambient = ab.Ambient
				end)
				ab = nil
			end
		end
		local function aN()
			if not ab then
				ab = {
					Brightness = l.Brightness,
					ClockTime = l.ClockTime,
					FogStart = l.FogStart,
					FogEnd = l.FogEnd,
					GlobalShadows = l.GlobalShadows,
					Ambient = l.Ambient,
				}
			end
		end
		local function aO()
			local aP = workspace.CurrentCamera
			local aQ = aj()
			if aP and aQ then
				aP.CameraSubject = aQ
				aP.CameraType = Enum.CameraType.Custom
			end
		end
		local function aP(aQ)
			local aR = _sf(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
				game.PlaceId,
				aQ or "Desc"
			)
			local ok, aS = _pc(game.HttpGet, game, aR)
			if not ok or type(aS) ~= "string" then
				return {}
			end
			local aT, aU = _pc(u.JSONDecode, u, aS)
			if not aT or type(aU) ~= "table" or type(aU.data) ~= "table" then
				return {}
			end
			local aV = {}
			for _, aW in _ip(aU.data) do
				if aW.id ~= game.JobId and (aW.playing or 0) < (aW.maxPlayers or 100) then
					_tin(aV, aW)
				end
			end
			return aV
		end
		local function aQ()
			local aR = K.HopTo == "Smallest" and "Asc" or "Desc"
			local aS = aP(aR)
			if #aS == 0 then
				F:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
				return
			end
			local aT = aS[1]
			if K.HopTo == "Random" then
				aT = aS[math.random(1, #aS)]
			elseif K.HopTo == "Smallest" then
				table.sort(aS, function(a, b)
					return (a.playing or 0) < (b.playing or 0)
				end)
				aT = aS[1]
			elseif K.HopTo == "Fullest" then
				table.sort(aS, function(a, b)
					return (a.playing or 0) > (b.playing or 0)
				end)
				aT = aS[1]
			elseif K.HopTo == "Lowest Ping" then
				table.sort(aS, function(a, b)
					return (a.ping or 9999) < (b.ping or 9999)
				end)
				aT = aS[1]
			end
			ae("ServerHop", q.TeleportToPlaceInstance, q, game.PlaceId, aT.id, E)
		end
		local aR = {}
		local aS = F:CreateWindow({
			Title = "KATALYST",
			SubTitle = "THE VEIL",
			ConfigFolder = "KatalystHub_" .. G,
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		aS:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Combat: Auto M1/M2/Weave/Beam (RAbilityEvent), Hitbox Expander, Insta Kill, No Dash CD, Ignore Slow",
				"Farming: Mob Farm, Boss Farm, Cell of Life Farm, Rarity Farm, Trinket Farm, Chest Farm, Pickup Aura",
				"Inventory & NPCs: Sell/Trash by Rarity (SellItemsEvent/TrashItemsEvent), Merchant Shop, DialogEvent",
				"Waypoints (GetWaypointEvent/TeleportToWaypoint/UnlockWaypoints), ESP, Movement & Safety",
			},
		})
		local aT = aS:AddCategory("Main")
		local aU = aT:AddTab("Combat", "swords")
		aR.CombatTab = aU
		local aV = aT:AddTab("Farming", "axe")
		aR.FarmTab = aV
		local aW = aT:AddTab("Inventory & Shop", "shopping-bag")
		aR.InventoryTab = aW
		local aX = aT:AddTab("Teleports", "compass")
		aR.TeleportTab = aX
		local aY = aT:AddTab("Movement", "wind")
		aR.MovementTab = aY
		local aZ = aS:AddCategory("Visuals")
		local a0 = aZ:AddTab("ESP & World", "eye")
		aR.ESPTab = a0
		local a1 = aS:AddCategory("Misc")
		local a2 = a1:AddTab("Safety & Server", "shield")
		aR.UtilityTab = a2
		do
			local a3 = aU:AddGroupbox("Attacks & Abilities", "sword")
			a3:AddToggle("AutoEquip", {
				Text = "Auto Equip",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoEquip", 0.3, function()
							local a5 = ah()
							local a6 = aj()
							local bp = E and E:FindFirstChild("Backpack")
							if a5 and a6 and bp and not a5:FindFirstChildOfClass("Tool") then
								local a7 = bp:FindFirstChildOfClass("Tool")
								if a7 then
									a6:EquipTool(a7)
								end
							end
						end)
					else
						K.AutoEquip = _F
						af("AutoEquip")
					end
				end,
			})
			a3:AddToggle("AutoM1", {
				Text = "Auto M1",
				Description = "Auto light attack",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoM1", 0.16, function()
							as(0)
						end)
					else
						K.AutoM1 = _F
						af("AutoM1")
					end
				end,
			})
			a3:AddToggle("AutoM2", {
				Text = "Auto M2",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoM2", 0.35, function()
							as(1)
						end)
					else
						K.AutoM2 = _F
						af("AutoM2")
					end
				end,
			})
			a3:AddToggle("AutoWeave", {
				Text = "Auto Weave",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoWeave", 0.45, function()
							at(Enum.KeyCode.Q)
						end)
					else
						K.AutoWeave = _F
						af("AutoWeave")
					end
				end,
			})
			a3:AddToggle("AutoBeam", {
				Text = "Auto Beam (R Ability)",
				Description = "Auto fires at nearest mob/player",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoBeam", 0.45, function()
							local a5 = ai()
							if not a5 then
								return
							end
							local a6, a7 = nil, math.huge
							for _, a8 in _ip(aw()) do
								local p = an(a8)
								if p then
									local d = (p.Position - a5.Position).Magnitude
									if d < a7 then
										a7 = d
										a6 = p
									end
								end
							end
							if a6 then
								if not al("RAbilityEvent", a6.Position) then
									at(Enum.KeyCode.R)
								end
							end
						end)
					else
						K.AutoBeam = _F
						af("AutoBeam")
					end
				end,
			})
		end
		do
			local a3 = aU:AddGroupbox("Modifiers & Hitbox", "crosshair")
			a3:AddToggle("NoDashCD", {
				Text = "No Dash Cooldown",
				Description = "Dash without cooldown",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("NoDashCD", 0.15, function()
							local a5 = ah()
							if a5 then
								a5:SetAttribute("NoDashCD", _T)
								local cd = a5:FindFirstChild("DashCooldown")
								if cd then
									cd:Destroy()
								end
							end
						end)
					else
						K.NoDashCD = _F
						af("NoDashCD")
						local a5 = ah()
						if a5 then
							a5:SetAttribute("NoDashCD", _F)
						end
					end
				end,
			})
			a3:AddToggle("QDNoSlow", {
				Text = "Ignore Slow Effects",
				Description = "Ignore slow effects",
				Default = _F,
				Callback = function(a4)
					K.QDNoSlow = a4
					af("QDNoSlowLoop")
					if a4 then
						L.QDNoSlowLoop = h.Heartbeat:Connect(function()
							local a5 = aj()
							if a5 and a5.WalkSpeed < 16 then
								a5.WalkSpeed = 16
							end
						end)
					end
				end,
			})
			a3:AddToggle("HitboxExpander", {
				Text = "Hitbox Expander",
				Description = "Bigger hitboxes",
				Default = _F,
				Callback = function(a4)
					K.HitboxExpander = a4
					af("HitboxLoop")
					if a4 then
						ag("HitboxLoop", 0.3, function()
							local sz = _vn(K.HitboxSize, K.HitboxSize, K.HitboxSize)
							for _, a5 in _ip(aw()) do
								local a6 = a5:FindFirstChild("HumanoidRootPart")
								if a6 and a6:IsA("BasePart") then
									if not V[a6] then
										V[a6] =
											{ Size = a6.Size, Transparency = a6.Transparency, CanCollide = a6.CanCollide }
									end
									a6.Size = sz
									a6.Transparency = 0.75
									a6.CanCollide = _F
								end
							end
						end)
					else
						K.HitboxLoop = _F
						af("HitboxLoop")
						aI()
					end
				end,
			})
			a3:AddSlider("HitboxSize", {
				Text = "Hitbox Size",
				Default = 10,
				Min = 4,
				Max = 40,
				Decimals = 0,
				Callback = function(a4)
					K.HitboxSize = _tn(a4) or 10
				end,
			})
			a3:AddToggle("InstaKill", {
				Text = "Insta Kill",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("InstaKill", 0.2, function()
							local a5 = ai()
							if not a5 then
								return
							end
							for _, a6 in _ip(aw()) do
								local p = an(a6)
								local a7 = a6:FindFirstChildOfClass("Humanoid")
								if p and a7 and (p.Position - a5.Position).Magnitude <= (K.KillRange or 25) then
									_pc(function()
										a7.Health = 0
									end)
								end
							end
						end)
					else
						K.InstaKill = _F
						af("InstaKill")
					end
				end,
			})
			a3:AddSlider("KillRange", {
				Text = "Kill Range",
				Default = 25,
				Min = 5,
				Max = 100,
				Decimals = 0,
				Callback = function(a4)
					K.KillRange = _tn(a4) or 25
				end,
			})
		end
		do
			local a3 = aV:AddGroupbox("Mob & Boss Farm", "skull")
			a3:AddDropdown("MobSelect", {
				Text = "Target Mob",
				Values = ax(),
				Default = "Nearest Mob",
				Callback = function(a4)
					if type(a4) == "string" then
						K.MobSelect = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Refresh Mobs",
				Callback = function()
					if F.Options.MobSelect and F.Options.MobSelect.SetValues then
						F.Options.MobSelect:SetValues(ax())
					end
				end,
			})
			a3:AddDropdown("MobFarmMode", {
				Text = "Farm Position",
				Values = { "Behind", "Above", "Below" },
				Default = "Behind",
				Callback = function(a4)
					if type(a4) == "string" then
						K.MobFarmMode = a4
					end
				end,
			})
			a3:AddSlider("MobFarmDist", {
				Text = "Farm Distance",
				Default = 5,
				Min = 1,
				Max = 25,
				Decimals = 0,
				Callback = function(a4)
					K.MobFarmDist = _tn(a4) or 5
				end,
			})
			a3:AddSlider("MobFarmOffY", {
				Text = "Height Offset",
				Description = "Shifts you up or down from the mob",
				Default = 2,
				Min = -15,
				Max = 25,
				Decimals = 0,
				Callback = function(a4)
					K.MobFarmOffY = _tn(a4) or 2
				end,
			})
			a3:AddToggle("MobFarm", {
				Text = "Mob Farm",
				Description = "Auto farm mobs",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("MobFarm", 0.12, function()
							local a5 = ai()
							if not a5 then
								return
							end
							local a6, a7 = nil, math.huge
							for _, a8 in _ip(aw()) do
								local a9 = au(a8)
								if K.MobSelect == "Nearest Mob" or K.MobSelect == "" or a9 == K.MobSelect then
									local p = an(a8)
									if p then
										local d = (p.Position - a5.Position).Magnitude
										if d < a7 then
											a7 = d
											a6 = a8
										end
									end
								end
							end
							if a6 then
								local cf = aB(a6, K.MobFarmMode, K.MobFarmDist, K.MobFarmOffX, K.MobFarmOffY)
								if cf then
									aq(cf, _F)
								end
								as(0)
							end
						end)
					else
						K.MobFarm = _F
						af("MobFarm")
					end
				end,
			})
			a3:AddDivider()
			a3:AddToggle("BossFarm", {
				Text = "Boss Farm",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("BossFarm", 0.15, function()
							local a5 = ai()
							if not a5 then
								return
							end
							local a6, a7 = nil, 0
							for _, a8 in _ip(aw()) do
								local a9 = a8:FindFirstChildOfClass("Humanoid")
								if a9 and a9.MaxHealth >= 500 and a9.MaxHealth > a7 then
									a7 = a9.MaxHealth
									a6 = a8
								end
							end
							if a6 then
								local cf = aB(a6, K.BossFarmMode, K.BossFarmDist, K.BossFarmOffX, K.BossFarmOffY)
								if cf then
									aq(cf, _F)
								end
								as(0)
							end
						end)
					else
						K.BossFarm = _F
						af("BossFarm")
					end
				end,
			})
			a3:AddSlider("BossFarmDist", {
				Text = "Distance from boss",
				Default = 8,
				Min = 2,
				Max = 30,
				Decimals = 0,
				Callback = function(a4)
					K.BossFarmDist = _tn(a4) or 8
				end,
			})
			a3:AddToggle("CellFarm", {
				Text = "Cell of Life Farm",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("CellFarm", 0.5, function()
							local a5 = workspace:FindFirstChild("CellOfLifeArena", _T)
							local a6 = workspace:FindFirstChild("CellOfLifeCrystalInteraction", _T)
							local a7 = nil
							for _, a8 in _ip(aw()) do
								if
									a8.Name:lower():find("cell")
									or (
										a8:FindFirstChildOfClass("Humanoid")
										and a8:FindFirstChildOfClass("Humanoid").MaxHealth >= 1000
									)
								then
									a7 = a8
									break
								end
							end
							if a7 then
								local cf = aB(a7, K.BossFarmMode, K.BossFarmDist, 0, K.BossFarmOffY)
								if cf then
									aq(cf, _T, K.CellTweenSpeed)
								end
								as(0)
							elseif a6 then
								local a8 = an(a6)
								if a8 then
									aq(_cf(a8.Position + _vn(0, 4, 3)), _T, K.CellTweenSpeed)
									_tkw(0.3)
									ar(a6)
									al("SummonBoss")
								end
							elseif a5 then
								local a8 = an(a5)
								if a8 then
									aq(_cf(a8.Position + _vn(0, 6, 0)), _T, K.CellTweenSpeed)
								end
							end
						end)
					else
						K.CellFarm = _F
						af("CellFarm")
						ao()
					end
				end,
			})
			a3:AddSlider("CellTweenSpeed", {
				Text = "Cell Tween Speed",
				Description = "How fast you glide to the boss and its chest",
				Default = 120,
				Min = 30,
				Max = 350,
				Decimals = 0,
				Callback = function(a4)
					K.CellTweenSpeed = _tn(a4) or 120
				end,
			})
		end
		do
			local a3 = aV:AddGroupbox("Drops, Trinkets & Chests", "sparkles")
			a3:AddToggle("AutoPickup", {
				Text = "Pickup Aura",
				Description = "Auto grab all drops near you",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoPickup", 0.25, function()
							local a5 = workspace:FindFirstChild("Drops")
							local a6 = ai()
							if not a5 or not a6 then
								return
							end
							for _, a7 in _ip(a5:GetChildren()) do
								local p = an(a7)
								if p and (p.Position - a6.Position).Magnitude <= 45 then
									if not ar(a7) then
										al("InteractPromptEvent", a7)
									end
								end
							end
						end)
					else
						K.AutoPickup = _F
						af("AutoPickup")
					end
				end,
			})
			a3:AddToggle("ChestFarm", {
				Text = "Auto Open Chests",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("ChestFarm", 0.5, function()
							local a5 = workspace:FindFirstChild("Chests")
							if not a5 then
								return
							end
							for _, ch in _ip(a5:GetChildren()) do
								if not K.ChestFarm or F.Unloaded then
									break
								end
								local p = an(ch)
								if p then
									aq(_cf(p.Position + _vn(0, 3, 2)), _F)
									_tkw(0.2)
									if not ar(ch) then
										al("OpenChest", ch)
									end
									_tkw(0.2)
								end
							end
						end)
					else
						K.ChestFarm = _F
						af("ChestFarm")
					end
				end,
			})
			a3:AddToggle("TrinketFarm", {
				Text = "Trinket Farm",
				Description = "Farm all trinket spawns",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("TrinketFarm", 0.45, function()
							local a5 = workspace:FindFirstChild("Trinkets") or workspace:FindFirstChild("TrinketSpawns")
							if not a5 then
								return
							end
							for _, tr in _ip(a5:GetChildren()) do
								if not K.TrinketFarm or F.Unloaded then
									break
								end
								local p = an(tr)
								if p then
									aq(_cf(p.Position + _vn(0, 3, 0)), _F)
									_tkw(0.2)
									ar(tr)
									_tkw(0.2)
								end
							end
						end)
					else
						K.TrinketFarm = _F
						af("TrinketFarm")
					end
				end,
			})
		end
		do
			local a3 = aW:AddGroupbox("Sell & Trash", "trash-2")
			a3:AddDropdown("SellRarities", {
				Text = "Sell Rarities",
				Description = "Sell selected rarities at merchant",
				Values = H,
				Default = {},
				Multi = _T,
				Callback = function(a4)
					if type(a4) == "table" then
						K.SellRarities = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Sell Selected",
				Callback = function()
					local a4 = aD(K.SellRarities, "SellItemsEvent")
					F:Notify({
						Title = "Sell",
						Description = a4 > 0 and ("Sold " .. _ts(a4) .. " item(s)") or "Nothing to sell",
						Time = 2,
					})
				end,
			})
			a3:AddToggle("AutoSell", {
				Text = "Auto Sell Loop",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoSell", 1.5, function()
							aD(K.SellRarities, "SellItemsEvent")
						end)
					else
						K.AutoSell = _F
						af("AutoSell")
					end
				end,
			})
			a3:AddDivider()
			a3:AddDropdown("TrashRarities", {
				Text = "Trash Rarities",
				Description = "Trash selected rarities from inventory",
				Values = H,
				Default = {},
				Multi = _T,
				Callback = function(a4)
					if type(a4) == "table" then
						K.TrashRarities = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Trash Selected",
				Callback = function()
					local a4 = aD(K.TrashRarities, "TrashItemsEvent")
					F:Notify({
						Title = "Trash",
						Description = a4 > 0 and ("Trashed " .. _ts(a4) .. " item(s)") or "Nothing to trash",
						Time = 2,
					})
				end,
			})
			a3:AddToggle("AutoTrash", {
				Text = "Auto Trash Loop",
				Description = "Keep trashing on repeat",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoTrash", 1.5, function()
							aD(K.TrashRarities, "TrashItemsEvent")
						end)
					else
						K.AutoTrash = _F
						af("AutoTrash")
					end
				end,
			})
		end
		do
			local a3 = aW:AddGroupbox("NPC Shop & Dialogue", "store")
			a3:AddDropdown("NPCShopTarget", {
				Text = "Merchant NPC",
				Description = "The NPC the buttons below use",
				Values = J,
				Default = "Clement, Merchant",
				Callback = function(a4)
					if type(a4) == "string" then
						K.NPCShopTarget = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Open Shop",
				Description = "Goes to the NPC and opens their shop",
				Callback = function()
					local a4 = workspace:FindFirstChild("NPCs")
					local a5 = a4 and a4:FindFirstChild(K.NPCShopTarget)
					if a5 then
						local p = an(a5)
						if p then
							aq(_cf(p.Position + _vn(0, 2, 4), p.Position), _F)
							_tkw(0.25)
						end
						ar(a5)
						am("RequestShopCatalog", au(a5))
					else
						F:Notify({ Title = "Shop", Description = "No merchant found", Time = 3 })
					end
				end,
			})
			a3:AddButton({
				Text = "Close Dialogue",
				Description = "Closes the open NPC dialogue",
				Callback = function()
					al("DialogEvent", "Close")
					al("OpenCharacterCustomization", "Close")
				end,
			})
		end
		do
			local a3 = aX:AddGroupbox("Waypoints & Areas", "map-pin")
			a3:AddDropdown("TPWaypointSelect", {
				Text = "Waypoints",
				Values = ay(),
				Default = "",
				Callback = function(a4)
					if type(a4) == "string" then
						K.TPWaypointSelect = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Teleport via Waypoint",
				Description = "Teleport using game waypoints",
				Callback = function()
					if K.TPWaypointSelect == "" then
						F:Notify({ Title = "Waypoint", Description = "Pick a waypoint first", Time = 2 })
						return
					end
					if not al("TeleportToWaypoint", K.TPWaypointSelect) then
						local wp = workspace:FindFirstChild("Waypoints")
						local a4 = wp and wp:FindFirstChild(K.TPWaypointSelect)
						local p = an(a4)
						if p then
							aq(_cf(p.Position + _vn(0, 4, 0)), _F)
						end
					end
				end,
			})
			a3:AddButton({
				Text = "Unlock All Waypoints",
				Description = "Visits every waypoint to unlock it, then brings you back",
				Callback = function()
					_tks(function()
						local wp = workspace:FindFirstChild("Waypoints")
						local a4 = ai()
						if not wp or not a4 then
							return
						end
						local a5 = a4.CFrame
						F:Notify({ Title = "Waypoints", Description = "Unlocking waypoints...", Time = 3 })
						for _, a6 in _ip(wp:GetChildren()) do
							local p = an(a6)
							if p then
								aq(_cf(p.Position + _vn(0, 3, 0)), _F)
								_tkw(0.25)
								ar(a6)
								al("GetWaypointEvent", a6.Name)
							end
						end
						aq(a5, _F)
						if F.Options.TPWaypointSelect and F.Options.TPWaypointSelect.SetValues then
							F.Options.TPWaypointSelect:SetValues(ay())
						end
						F:Notify({ Title = "Waypoints", Description = "Waypoints unlocked", Time = 3 })
					end)
				end,
			})
			a3:AddDivider()
			a3:AddDropdown("TPAreaSelect", {
				Text = "TP Areas",
				Values = I,
				Default = "The Pit",
				Callback = function(a4)
					if type(a4) == "string" then
						K.TPAreaSelect = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Teleport to Area",
				Description = "Teleports to the picked area",
				Callback = function()
					local a4 = workspace:FindFirstChild(K.TPAreaSelect, _T)
						or workspace:FindFirstChild(K.TPAreaSelect:gsub(" ", ""), _T)
					local p = an(a4)
					if p then
						aq(_cf(p.Position + _vn(0, 6, 0)), _F)
					else
						F:Notify({ Title = "Area TP", Description = "Area not loaded in workspace", Time = 3 })
					end
				end,
			})
		end
		do
			local a3 = aX:AddGroupbox("NPCs, Custom & Players", "users")
			a3:AddDropdown("TPNpcSelect", {
				Text = "TP NPCs",
				Values = az(),
				Default = "",
				Callback = function(a4)
					if type(a4) == "string" then
						K.TPNpcSelect = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Refresh NPCs",
				Description = "Updates the NPC list",
				Callback = function()
					if F.Options.TPNpcSelect and F.Options.TPNpcSelect.SetValues then
						F.Options.TPNpcSelect:SetValues(az())
					end
				end,
			})
			a3:AddButton({
				Text = "Teleport to NPC",
				Description = "Teleports to the picked NPC",
				Callback = function()
					local a4 = workspace:FindFirstChild("NPCs")
					local a5 = a4 and a4:FindFirstChild(K.TPNpcSelect)
					local p = an(a5)
					if p then
						aq(_cf(p.Position + _vn(0, 2, 4), p.Position), _F)
					else
						F:Notify({ Title = "NPC", Description = "NPC not found", Time = 3 })
					end
				end,
			})
			a3:AddInput("CustomCoords", {
				Text = "Coordinates (X, Y, Z)",
				Placeholder = "0, 50, 0",
				Default = "",
				Callback = function(a4)
					K.CustomCoords = _ts(a4 or "")
				end,
			})
			a3:AddButton({
				Text = "Save Current Coords",
				Description = "Copies where you're standing as X, Y, Z",
				Callback = function()
					local a4 = ai()
					if a4 then
						local a5 = _sf("%.1f, %.1f, %.1f", a4.Position.X, a4.Position.Y, a4.Position.Z)
						K.CustomCoords = a5
						if F.Options.CustomCoords and F.Options.CustomCoords.SetValue then
							F.Options.CustomCoords:SetValue(a5)
						end
						if type(setclipboard) == "function" then
							_pc(setclipboard, a5)
						end
					end
				end,
			})
			a3:AddButton({
				Text = "Teleport to Coords",
				Description = "Teleports to the coordinates above",
				Callback = function()
					local x, y, z = K.CustomCoords:match("([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)")
					if x and y and z then
						aq(_cf(_tn(x) or 0, _tn(y) or 0, _tn(z) or 0), _F)
					else
						F:Notify({ Title = "Coords", Description = "Enter X, Y, Z coordinates first", Time = 3 })
					end
				end,
			})
		end
		do
			local a3 = aY:AddGroupbox("Speed, Fly & Noclip", "zap")
			a3:AddToggle("Speedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(a4)
					K.Speedhack = a4
					_pc(function()
						h:UnbindFromRenderStep("KatalystHub_Veil_Speed")
					end)
					if a4 then
						h:BindToRenderStep("KatalystHub_Veil_Speed", Enum.RenderPriority.Input.Value, function(dt)
							local a5 = aj()
							local a6 = ai()
							if a5 and a6 and a5.Health > 0 and a5.MoveDirection.Magnitude > 0 then
								a6.CFrame = a6.CFrame + a5.MoveDirection * (K.SpeedhackSpeed or 52) * dt
							end
						end)
					end
				end,
			})
			a3:AddSlider("SpeedhackSpeed", {
				Text = "Move Speed",
				Default = 52,
				Min = 16,
				Max = 250,
				Decimals = 0,
				Callback = function(a4)
					K.SpeedhackSpeed = _tn(a4) or 52
				end,
			})
			a3:AddToggle("Fly", {
				Text = "Fly",
				Description = "Fly anywhere",
				Default = _F,
				Callback = function(a4)
					K.Fly = a4
					_pc(function()
						h:UnbindFromRenderStep("KatalystHub_Veil_Fly")
					end)
					if a4 then
						local a5 = nil
						h:BindToRenderStep("KatalystHub_Veil_Fly", Enum.RenderPriority.Input.Value, function(dt)
							local a6 = ai()
							local a7 = workspace.CurrentCamera
							if not a6 or not a7 then
								return
							end
							if not a5 then
								a5 = a6.CFrame
							end
							local a8 = _vn(a7.CFrame.LookVector.X, 0, a7.CFrame.LookVector.Z)
							local a9 = _vn(a7.CFrame.RightVector.X, 0, a7.CFrame.RightVector.Z)
							local a_ = _V3.zero
							if o:IsKeyDown(Enum.KeyCode.W) and a8.Magnitude > 0 then
								a_ = a_ + a8.Unit
							end
							if o:IsKeyDown(Enum.KeyCode.S) and a8.Magnitude > 0 then
								a_ = a_ - a8.Unit
							end
							if o:IsKeyDown(Enum.KeyCode.D) and a9.Magnitude > 0 then
								a_ = a_ + a9.Unit
							end
							if o:IsKeyDown(Enum.KeyCode.A) and a9.Magnitude > 0 then
								a_ = a_ - a9.Unit
							end
							if o:IsKeyDown(Enum.KeyCode.Space) then
								a_ = a_ + _V3.yAxis
							end
							if o:IsKeyDown(Enum.KeyCode.LeftControl) then
								a_ = a_ - _V3.yAxis
							end
							if a_.Magnitude > 0 then
								a5 = a5 + a_.Unit * (K.FlySpeed or 85) * dt
							end
							a6.AssemblyLinearVelocity = _V3.zero
							a6.CFrame = _cf(a5.Position) * a7.CFrame.Rotation
						end)
					end
				end,
			})
			a3:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 85,
				Min = 20,
				Max = 350,
				Decimals = 0,
				Callback = function(a4)
					K.FlySpeed = _tn(a4) or 85
				end,
			})
			a3:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Description = "Jump in mid-air",
				Default = _F,
				Callback = function(a4)
					K.InfiniteJump = a4
					af("InfiniteJump")
					if a4 then
						L.InfiniteJump = o.InputBegan:Connect(function(a5, a6)
							if a6 or a5.KeyCode ~= Enum.KeyCode.Space then
								return
							end
							local a7 = ai()
							if a7 then
								local v = a7.AssemblyLinearVelocity
								a7.AssemblyLinearVelocity = _vn(v.X, K.InfiniteJumpHeight or 52, v.Z)
							end
						end)
					end
				end,
			})
			a3:AddSlider("InfiniteJumpHeight", {
				Text = "Jump Height",
				Default = 52,
				Min = 20,
				Max = 150,
				Decimals = 0,
				Callback = function(a4)
					K.InfiniteJumpHeight = _tn(a4) or 52
				end,
			})
			a3:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Walk through walls",
				Default = _F,
				Callback = function(a4)
					K.Noclip = a4
					af("NoclipLoop")
					if a4 then
						L.NoclipLoop = h.Stepped:Connect(function()
							local a5 = ah()
							if not a5 then
								return
							end
							for _, a6 in _ip(a5:GetDescendants()) do
								if a6:IsA("BasePart") then
									if Q[a6] == nil then
										Q[a6] = a6.CanCollide
									end
									a6.CanCollide = _F
								end
							end
						end)
					else
						aJ()
					end
				end,
			})
			a3:AddToggle("ClickTP", {
				Text = "Click TP (Ctrl + Click)",
				Default = _F,
				Callback = function(a4)
					K.ClickTP = a4
					af("ClickTPConn")
					if a4 then
						L.ClickTPConn = o.InputBegan:Connect(function(a5, a6)
							if a6 or a5.UserInputType ~= Enum.UserInputType.MouseButton1 then
								return
							end
							if
								not (o:IsKeyDown(Enum.KeyCode.LeftControl) or o:IsKeyDown(Enum.KeyCode.RightControl))
							then
								return
							end
							local a7 = workspace.CurrentCamera
							local a8 = ai()
							if a7 and a8 then
								local a9 = a7:ScreenPointToRay(a5.Position.X, a5.Position.Y)
								local a_ = workspace:Raycast(a9.Origin, a9.Direction * 2500)
								if a_ then
									a8.CFrame = _cf(a_.Position + _vn(0, 4, 0))
								end
							end
						end)
					end
				end,
			})
		end
		do
			local a3 = a0:AddGroupbox("ESP", "eye")
			local function a4()
				if
					K.PlayerESPEnabled
					or K.MobESP
					or K.NpcESP
					or K.ChestESP
					or K.DropESP
					or K.TrinketESP
					or K.CampfireESP
				then
					if not L.ESPLoop then
						ag("ESPLoop", 0.75, aH)
					end
				else
					K.ESPLoop = _F
					af("ESPLoop")
				end
			end
			a3:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(a5)
					K.PlayerESPEnabled = a5
					if not a5 then
						aF("Players")
					end
					a4()
				end,
			})
			a3:AddColorPicker("PlayerESPColor", {
				Text = "Player ESP Color",
				Default = K.PlayerESPColor,
				Callback = function(a5)
					K.PlayerESPColor = a5
				end,
			})
			a3:AddToggle("MobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(a5)
					K.MobESP = a5
					if not a5 then
						aF("Mobs")
					end
					a4()
				end,
			})
			a3:AddToggle("NpcESP", {
				Text = "NPC ESP",
				Default = _F,
				Callback = function(a5)
					K.NpcESP = a5
					if not a5 then
						aF("NPCs")
					end
					a4()
				end,
			})
			a3:AddToggle("ChestESP", {
				Text = "Chest ESP",
				Default = _F,
				Callback = function(a5)
					K.ChestESP = a5
					if not a5 then
						aF("Chests")
					end
					a4()
				end,
			})
			a3:AddToggle("DropESP", {
				Text = "Drop ESP",
				Default = _F,
				Callback = function(a5)
					K.DropESP = a5
					if not a5 then
						aF("Drops")
					end
					a4()
				end,
			})
			a3:AddDropdown("ESPRarityFilter", {
				Text = "Drop ESP Rarities",
				Description = "Which rarities Drop ESP shows",
				Values = H,
				Default = {},
				Multi = _T,
				Callback = function(a5)
					if type(a5) == "table" then
						K.ESPRarityFilter = a5
					end
				end,
			})
			a3:AddToggle("TrinketESP", {
				Text = "Trinket ESP",
				Default = _F,
				Callback = function(a5)
					K.TrinketESP = a5
					if not a5 then
						aF("Trinkets")
					end
					a4()
				end,
			})
			a3:AddToggle("CampfireESP", {
				Text = "Campfire ESP",
				Description = "See campfires through walls",
				Default = _F,
				Callback = function(a5)
					K.CampfireESP = a5
					if not a5 then
						aF("Campfires")
					end
					a4()
				end,
			})
			a3:AddSlider("ESPDist", {
				Text = "Max Distance",
				Description = "How far ESP shows",
				Default = 3000,
				Min = 200,
				Max = 10000,
				Decimals = 0,
				Callback = function(a5)
					K.ESPDist = _tn(a5) or 3000
				end,
			})
			a3:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Placeholder = "name1, name2",
				Default = "",
				Callback = function(a5)
					K.ESPWhitelist = _ts(a5 or "")
				end,
			})
		end
		do
			local a3 = a0:AddGroupbox("World & Performance", "sun")
			a3:AddToggle("FullBright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(a4)
					K.FullBright = a4
					af("FullBrightLoop")
					if a4 then
						aN()
						L.FullBrightLoop = h.RenderStepped:Connect(function()
							l.Brightness = 2
							l.ClockTime = 14
							l.GlobalShadows = _F
						end)
					elseif not K.NoFog then
						aM()
					end
				end,
			})
			a3:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(a4)
					K.NoFog = a4
					af("NoFogLoop")
					if a4 then
						aN()
						L.NoFogLoop = h.RenderStepped:Connect(function()
							l.FogStart = 1e9
							l.FogEnd = 1e9
						end)
					elseif not K.FullBright then
						aM()
					end
				end,
			})
			a3:AddToggle("AntiLag", {
				Text = "Anti-Lag",
				Description = "Turns off particles, blur and shadows",
				Default = _F,
				Callback = function(a4)
					K.AntiLag = a4
					if a4 then
						aN()
						l.GlobalShadows = _F
						for _, a5 in _ip(game:GetDescendants()) do
							if a5:IsA("ParticleEmitter") or a5:IsA("BloomEffect") or a5:IsA("BlurEffect") then
								if Y[a5] == nil then
									Y[a5] = a5.Enabled
								end
								a5.Enabled = _F
							end
						end
					else
						aL()
						if not K.FullBright and not K.NoFog then
							aM()
						end
					end
				end,
			})
		end
		do
			local a3 = a2:AddGroupbox("Safety & Respawn", "shield-alert")
			a3:AddToggle("TPOnDeath", {
				Text = "TP Back on Death",
				Description = "Respawn where you died",
				Default = _F,
				Callback = function(a4)
					K.TPOnDeath = a4
					af("TPOnDeathChar")
					af("TPOnDeathDied")
					if a4 then
						local function a5(a6)
							af("TPOnDeathDied")
							local a7 = a6 and a6:WaitForChild("Humanoid", 5)
							if a7 then
								L.TPOnDeathDied = a7.Died:Connect(function()
									local a8 = a6:FindFirstChild("HumanoidRootPart")
									if a8 then
										aa = a8.CFrame
									end
								end)
							end
							if aa then
								local a8 = a6 and a6:WaitForChild("HumanoidRootPart", 5)
								if a8 then
									_tkw(0.25)
									a8.CFrame = aa
								end
							end
						end
						if ah() then
							_tks(a5, ah())
						end
						L.TPOnDeathChar = E.CharacterAdded:Connect(a5)
					else
						aa = nil
					end
				end,
			})
			a3:AddToggle("KickNearby", {
				Text = "Kick Nearby",
				Description = "Auto leave if a player gets close",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("KickNearby", 0.35, function()
							local a5 = ai()
							if not a5 then
								return
							end
							for _, a6 in _ip(e:GetPlayers()) do
								if a6 ~= E and a6.Character then
									local a7 = an(a6.Character)
									if a7 and (a7.Position - a5.Position).Magnitude <= (K.KickNearbyDist or 80) then
										E:Kick("Player nearby: " .. a6.Name)
										return
									end
								end
							end
						end)
					else
						K.KickNearby = _F
						af("KickNearby")
					end
				end,
			})
			a3:AddSlider("KickNearbyDist", {
				Text = "Kick Range",
				Default = 80,
				Min = 15,
				Max = 400,
				Decimals = 0,
				Callback = function(a4)
					K.KickNearbyDist = _tn(a4) or 80
				end,
			})
			a3:AddToggle("AntiVoid", {
				Text = "Anti Void",
				Default = _F,
				Callback = function(a4)
					K.AntiVoid = a4
					af("AntiVoidLoop")
					if a4 then
						ac = workspace.FallenPartsDestroyHeight
						workspace.FallenPartsDestroyHeight = -1e9
						L.AntiVoidLoop = h.Heartbeat:Connect(function()
							if workspace.FallenPartsDestroyHeight > -100000000 then
								workspace.FallenPartsDestroyHeight = -1e9
							end
							local a5 = ai()
							local a6 = aj()
							if a5 and a6 and a6.Health > 0 then
								if a6.FloorMaterial ~= Enum.Material.Air and a5.Position.Y > -50 then
									Z = a5.CFrame
								elseif a5.Position.Y < -50 and Z then
									a5.AssemblyLinearVelocity = _V3.zero
									a5.CFrame = _cf(Z.Position)
								end
							end
						end)
					elseif ac then
						_pc(function()
							workspace.FallenPartsDestroyHeight = ac
						end)
						ac = nil
					end
				end,
			})
			a3:AddToggle("NoKillbricks", {
				Text = "No Killbricks",
				Default = _F,
				Callback = function(a4)
					K.NoKillbricks = a4
					if a4 then
						for _, a5 in _ip(workspace:GetDescendants()) do
							if a5:IsA("BasePart") then
								local a6 = a5.Name:lower()
								if a6:find("kill") or a6:find("lava") or a6:find("hazard") then
									if X[a5] == nil then
										X[a5] = a5.CanTouch
									end
									a5.CanTouch = _F
								end
							end
						end
					else
						aK()
					end
				end,
			})
			a3:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(a4)
					K.AntiAFK = a4
					af("AntiAFK")
					if a4 and E and E.Idled then
						L.AntiAFK = E.Idled:Connect(function()
							ae("AntiAFK", function()
								w:CaptureController()
								w:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
		end
		do
			local a3 = a2:AddGroupbox("Server", "server")
			a3:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Which server a hop picks",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(a4)
					if type(a4) == "string" then
						K.HopTo = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Server Hop",
				Callback = function()
					aQ()
				end,
			})
			a3:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					ae("Rejoin", q.TeleportToPlaceInstance, q, game.PlaceId, game.JobId, E)
				end,
			})
			a3:AddButton({
				Text = "Copy Server Link",
				Callback = function()
					local a4 =
						_sf("https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s", game.PlaceId, game.JobId)
					if type(setclipboard) == "function" then
						_pc(setclipboard, a4)
						F:Notify({ Title = "Clipboard", Description = "Copied server link", Time = 2 })
					end
				end,
			})
		end
		F:OnUnload(function()
			for k in _pr(K) do
				if type(K[k]) == "boolean" then
					K[k] = _F
				end
			end
			for a3 in _pr(L) do
				af(a3)
			end
			_pc(function()
				h:UnbindFromRenderStep("KatalystHub_Veil_Speed")
			end)
			_pc(function()
				h:UnbindFromRenderStep("KatalystHub_Veil_Fly")
			end)
			ao()
			aI()
			aJ()
			aK()
			aL()
			aM()
			aO()
			if ac then
				_pc(function()
					workspace.FallenPartsDestroyHeight = ac
				end)
				ac = nil
			end
			aF("Players")
			aF("Mobs")
			aF("NPCs")
			aF("Chests")
			aF("Drops")
			aF("Trinkets")
			aF("Campfires")
			local a3 = aj()
			if a3 then
				a3.PlatformStand = _F
				a3.WalkSpeed = 16
			end
		end)
		local S =
			{ Unloaded = _F, Connections = L, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = K }
		local function a3(a4, a5)
			if type(K) == "table" and K[a4] ~= nil then
				return K[a4]
			end
			local a6 = F and F.Flags or {}
			if a6[a4] ~= nil then
				return a6[a4]
			end
			local a7 = F and F.Options and F.Options[a4]
			if type(a7) == "table" and a7.Value ~= nil then
				return a7.Value
			end
			return a5
		end
		local a4 = {
			CLEAN_SLUG = G,
			Library = F,
			Window = aS,
			Tabs = aR,
			S = S,
			safeCall = ae,
			getFlag = a3,
			Players = e,
			ReplicatedStorage = f,
			RunService = h,
			TweenService = j,
			Lighting = l,
			UserInputService = o,
			TeleportService = q,
			HttpService = u,
			VirtualUser = w,
			VirtualInputManager = A,
			LocalPlayer = E,
			RARITY_LIST = H,
			AREA_NAMES = I,
			MERCHANT_NPCS = J,
			State = K,
			Connections = L,
			WarnedTags = N,
			ESPObjects = O,
			NoclipSaved = Q,
			HitboxSaved = V,
			DisabledKillBricks = X,
			AntiLagSaved = Y,
			LastSafeCFrame = Z,
			LastDeathCFrame = aa,
			OrigLighting = ab,
			OrigFallenHeight = ac,
			ActiveTween = ad,
			clearConnection = af,
			startWorkerLoop = ag,
			getChar = ah,
			getHRP = ai,
			getHum = aj,
			findRemote = ak,
			fireRemote = al,
			invokeRemote = am,
			resolvePart = an,
			cancelActiveTween = ao,
			tpToCFrame = aq,
			firePrompt = ar,
			tapMouseButton = as,
			tapKey = at,
			getNPCIdentifier = au,
			isMobModel = av,
			collectMobs = aw,
			getMobNames = ax,
			getWaypointNames = ay,
			getNpcNames = az,
			getPlayerNames = aA,
			computeFarmCFrame = aB,
			getItemRarity = aC,
			processInventoryByRarity = aD,
			parseWhitelist = aE,
			clearESPGroup = aF,
			addESPTag = aG,
			refreshAllESP = aH,
			restoreHitboxes = aI,
			restoreNoclip = aJ,
			restoreKillBricks = aK,
			restoreAntiLag = aL,
			restoreLighting = aM,
			snapshotLighting = aN,
			restoreCameraSubject = aO,
			fetchPublicServers = aP,
			hopServer = aQ,
			MainCategory = aT,
			CombatTab = aU,
			FarmTab = aV,
			InventoryTab = aW,
			TeleportTab = aX,
			MovementTab = aY,
			VisualsCategory = aZ,
			ESPTab = a0,
			MiscCategory = a1,
			UtilityTab = a2,
		}
		do
			local a5 = (function()
				return function(a6)
					assert(type(a6) == "table", "[KatalystHub:The_Veil:01] ctx table required")
					local a7 = a6.Library
					local a8 = a6.Window
					local a9 = a6.Tabs or {}
					local S = a6.S or {}
					local a_ = a6.State or S.State or {}
					local ba = a6.Connections or S.Connections or {}
					local bc = a6.CLEAN_SLUG or "The_Veil"
					local bd = a6.Players or game:GetService("Players")
					local be = a6.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bf = a6.RunService or game:GetService("RunService")
					local bh = a6.TweenService or game:GetService("TweenService")
					local bi = a6.Lighting or game:GetService("Lighting")
					local bj = a6.UserInputService or game:GetService("UserInputService")
					local bk = a6.TeleportService or game:GetService("TeleportService")
					local bl = a6.HttpService or game:GetService("HttpService")
					local bm = a6.VirtualUser or game:GetService("VirtualUser")
					local bn = a6.VirtualInputManager
					local bo = a6.LocalPlayer or (bd and bd.LocalPlayer)
					local bq = a9.CombatTab or a6.CombatTab
					local br = a9.ESPTab or a6.ESPTab
					local bs = a9.FarmTab or a6.FarmTab
					local bt = a9.InventoryTab or a6.InventoryTab
					local bu = a9.MovementTab or a6.MovementTab
					local bw = a9.TeleportTab or a6.TeleportTab
					local bx = a9.UtilityTab or a6.UtilityTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Combat = S.Combat or {}
					S.Framework = S.Framework or {}
					S.Modules = S.Modules or {}
					local by = a6.RemotesExt or {}
					local bz = a6.HooksExt or {}
					local bA = a6.CombatExt or {}
					local bB = a6.Framework or {}
					local bC = a6.ExecBridge or {}
					a6.RemotesExt = by
					a6.HooksExt = bz
					a6.Hooks = a6.Hooks or bz
					a6.CombatExt = bA
					a6.Framework = bB
					a6.ExecBridge = bC
					local bD = {}
					local bE = {}
					local function bF()
						if type(os) == "table" and type(os.clock) == "function" then
							return os.clock()
						end
						return tick()
					end
					local function bG(bH, bI, bJ, bK)
						if a7 and type(a7.Notify) == "function" then
							_pc(
								a7.Notify,
								a7,
								{ Title = _ts(bH or "Katalyst"), Description = _ts(bI or ""), Time = _tn(bJ) or 3, Type = bK }
							)
						end
					end
					local bH = a6.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local function bI(bJ, bK)
						if type(a_) == "table" and a_[bJ] ~= nil then
							return a_[bJ]
						end
						if a7 then
							if type(a7.Flags) == "table" and a7.Flags[bJ] ~= nil then
								return a7.Flags[bJ]
							end
							if type(a7.Options) == "table" and type(a7.Options[bJ]) == "table" then
								if a7.Options[bJ].Value ~= nil then
									return a7.Options[bJ].Value
								end
							end
							if type(a7.Toggles) == "table" and type(a7.Toggles[bJ]) == "table" then
								if a7.Toggles[bJ].Value ~= nil then
									return a7.Toggles[bJ].Value
								end
							end
						end
						if type(a6.getFlag) == "function" then
							local ok, bL = _pc(a6.getFlag, bJ, bK)
							if ok and bL ~= nil then
								return bL
							end
						end
						return bK
					end
					local bJ = a6.clearConnection
						or function(bK)
							local bL = ba[bK]
							if bL then
								if
									_tf(bL) == "RBXScriptConnection"
									or (type(bL) == "table" and type(bL.Disconnect) == "function")
								then
									_pc(bL.Disconnect, bL)
								end
								ba[bK] = nil
							end
						end
					local function bK(bL, bM)
						if not bM then
							return nil
						end
						local bN = bD[bL]
						if bN then
							_pc(function()
								if type(bN.Disconnect) == "function" or _tf(bN) == "RBXScriptConnection" then
									bN:Disconnect()
								end
							end)
						end
						bD[bL] = bM
						_tin(S.TempConnections, bM)
						return bM
					end
					local function bL(bM)
						local bN = bD[bM]
						if bN then
							_pc(function()
								if type(bN.Disconnect) == "function" or _tf(bN) == "RBXScriptConnection" then
									bN:Disconnect()
								end
							end)
							bD[bM] = nil
						end
					end
					local function bM(bN)
						if bN then
							_tin(S.TempConnections, bN)
						end
						return bN
					end
					local function bN(bO)
						if not a7 or type(bO) ~= "string" or bO == "" then
							return _F
						end
						local bP = a7.Options
						local bQ = a7.Toggles
						return (not bP or bP[bO] == nil) and (not bQ or bQ[bO] == nil)
					end
					local function bO(bP, bQ)
						if not a7 or type(bP) ~= "string" or bP == "" then
							return _F
						end
						if bE[bP] then
							return _F
						end
						local bR = (type(a7.Options) == "table" and a7.Options[bP])
							or (type(a7.Toggles) == "table" and a7.Toggles[bP])
						if type(bR) ~= "table" or type(bR.SetValue) ~= "function" then
							return _F
						end
						if bR.Value == bQ then
							return _T
						end
						bE[bP] = _T
						local ok = _pc(bR.SetValue, bR, bQ)
						bE[bP] = nil
						return ok == _T
					end
					local function bP(bQ, fn)
						if not a7 or type(fn) ~= "function" then
							return _F
						end
						local bR = (type(a7.Toggles) == "table" and a7.Toggles[bQ])
							or (type(a7.Options) == "table" and a7.Options[bQ])
						if type(bR) ~= "table" then
							return _F
						end
						if type(bR.OnChanged) == "function" then
							_pc(bR.OnChanged, bR, fn)
							return _T
						end
						if type(bR.Callback) == "function" then
							local bS = bR.Callback
							bR.Callback = function(bT, ...)
								local bU = bS(bT, ...)
								bH("FlagChange:" .. _ts(bQ), fn, bT)
								return bU
							end
							return _T
						end
						return _F
					end
					local function bQ(bR, bS, bT)
						if bR == nil then
							return nil
						end
						local t = _tf(bR)
						if t ~= "Instance" and type(bR) ~= "table" then
							return nil
						end
						local bU = nil
						local bV = _pc(function()
							bU = bR.FindFirstChild
						end)
						if not bV or type(bU) ~= "function" then
							return nil
						end
						local bW, bX = _pc(bU, bR, bS, bT == _T)
						if bW then
							return bX
						end
						return nil
					end
					local function bR(bS, bT)
						if bS == nil then
							return nil
						end
						local t = _tf(bS)
						if t ~= "Instance" and type(bS) ~= "table" then
							return nil
						end
						local bU = nil
						local bV = _pc(function()
							bU = bS.FindFirstChildOfClass
						end)
						if not bV or type(bU) ~= "function" then
							return nil
						end
						local bW, bX = _pc(bU, bS, bT)
						if bW then
							return bX
						end
						return nil
					end
					local function bS(bT, bU)
						if bT == nil then
							return _F
						end
						local ok, bV = _pc(function()
							if type(bT.IsA) == "function" then
								return bT:IsA(bU)
							end
							return _F
						end)
						return ok and bV == _T
					end
					local function bT(bU, bV)
						if bU == nil then
							return nil
						end
						local ok, bW = _pc(function()
							if type(bU.GetAttribute) == "function" then
								return bU:GetAttribute(bV)
							end
							return nil
						end)
						if ok then
							return bW
						end
						return nil
					end
					local function bU(bV, bW, bX)
						if bV == nil then
							return _F
						end
						local ok = _pc(function()
							if type(bV.SetAttribute) == "function" then
								bV:SetAttribute(bW, bX)
							end
						end)
						return ok == _T
					end
					local function bV(bW)
						local bX = bW or bo
						if bX == nil then
							return nil
						end
						local ok, bY = _pc(function()
							return bX.Character
						end)
						if ok and bY ~= nil then
							local bZ = _F
							_pc(function()
								bZ = bY.Parent ~= nil
							end)
							if bZ then
								return bY
							end
						end
						return nil
					end
					local function bW(bX)
						local bY = bX or bV(bo)
						if not bY then
							return nil
						end
						return bR(bY, "Humanoid")
					end
					local function bX(bY)
						local bZ = bY or bV(bo)
						if not bZ then
							return nil
						end
						local b0 = bQ(bZ, "HumanoidRootPart", _F)
						if b0 then
							return b0
						end
						local b1 = bQ(bZ, "Torso", _F)
						if b1 then
							return b1
						end
						local b2, b3 = _pc(function()
							return bZ.PrimaryPart
						end)
						if b2 and b3 then
							return b3
						end
						local b4, bp = _pc(function()
							if type(bZ.FindFirstChildWhichIsA) == "function" then
								return bZ:FindFirstChildWhichIsA("BasePart")
							end
							return nil
						end)
						if b4 then
							return bp
						end
						return nil
					end
					local function bY(bZ)
						if not bZ then
							return
						end
						_pc(function()
							bZ.AssemblyLinearVelocity = _V3.zero
						end)
						_pc(function()
							bZ.AssemblyAngularVelocity = _V3.zero
						end)
					end
					local bZ = bB.Maid or {}
					bB.Maid = bZ
					local b0
					local b1
					local b2
					local b3
					local b4
					local b5
					local b6
					local b7
					local b8
					local b9
					do
						local b_ = type(a6.Exec) == "table" and a6.Exec or nil
						local ca = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						local cb = nil
						if type(ca) == "function" then
							local ce, cg = _pc(ca)
							if ce and type(cg) == "table" then
								cb = cg
							end
						end
						local function ce(cg)
							if b_ and b_[cg] ~= nil then
								return b_[cg]
							end
							if type(cb) == "table" then
								local gv = _rg(cb, cg)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, cg)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						bC.resolveExec = ce
						bC.gEnv = cb
						local cg = {
							"hookmetamethod",
							"hookfunction",
							"replaceclosure",
							"restorefunction",
							"getnamecallmethod",
							"checkcaller",
							"islclosure",
							"iscclosure",
							"newcclosure",
							"getrawmetatable",
							"setreadonly",
							"isreadonly",
							"make_writeable",
							"getgc",
							"filtergc",
							"getconnections",
							"getnilinstances",
							"getcallingscript",
							"getthreadidentity",
							"setthreadidentity",
							"set_thread_identity",
							"setthreadcontext",
							"getidentity",
							"getrenv",
							"getsenv",
							"cloneref",
							"clonereference",
							"gethui",
							"firetouchinterest",
							"fireproximityprompt",
							"fireclickdetector",
							"firesignal",
							"replicatesignal",
							"gethiddenproperty",
							"sethiddenproperty",
							"isnetworkowner",
							"setfpscap",
							"mousemoverel",
							"identifyexecutor",
							"decompile",
							"loadstring",
							"isfile",
							"readfile",
							"writefile",
							"appendfile",
							"delfile",
							"isfolder",
							"makefolder",
							"listfiles",
							"request",
							"http_request",
							"setclipboard",
							"toclipboard",
							"queue_on_teleport",
							"queueonteleport",
							"getcustomasset",
							"Drawing",
							"raknet",
						}
						for _, ci in _ip(cg) do
							if bC[ci] == nil then
								bC[ci] = ce(ci)
							end
						end
						if not bC.hookfunction and type(bC.replaceclosure) == "function" then
							bC.hookfunction = bC.replaceclosure
						end
						if not bC.setthreadidentity then
							bC.setthreadidentity = bC.set_thread_identity or bC.setthreadcontext
						end
						if not bC.getthreadidentity then
							bC.getthreadidentity = bC.getidentity
						end
						if not bC.cloneref then
							bC.cloneref = bC.clonereference or function(ci)
								return ci
							end
						end
						if not bC.newcclosure then
							bC.newcclosure = function(fn)
								return fn
							end
						end
						if not bC.checkcaller then
							bC.checkcaller = function()
								return _F
							end
						end
						if not bC.islclosure then
							bC.islclosure = function()
								return _T
							end
						end
						if not bC.iscclosure then
							bC.iscclosure = function()
								return _F
							end
						end
						if not bC.setclipboard and type(bC.toclipboard) == "function" then
							bC.setclipboard = bC.toclipboard
						end
						if not bC.queue_on_teleport and type(bC.queueonteleport) == "function" then
							bC.queue_on_teleport = bC.queueonteleport
						end
						local ci = ce("syn")
						local cj = ce("http")
						local cl = ce("fluxus")
						if not bC.request then
							bC.request = bC.http_request
								or (type(ci) == "table" and _rg(ci, "request"))
								or (type(cj) == "table" and _rg(cj, "request"))
								or (type(cl) == "table" and _rg(cl, "request"))
						end
						if
							not bC.queue_on_teleport
							and type(ci) == "table"
							and type(_rg(ci, "queue_on_teleport")) == "function"
						then
							bC.queue_on_teleport = _rg(ci, "queue_on_teleport")
						end
						bC.getinfo = (type(debug) == "table" and type(debug.getinfo) == "function" and debug.getinfo)
							or ce("getinfo")
						bC.getconstants = (
							type(debug) == "table"
							and type(debug.getconstants) == "function"
							and debug.getconstants
						) or ce("getconstants")
						b0 = function(cm)
							if _tf(cm) ~= "Instance" then
								return cm
							end
							if type(bC.cloneref) == "function" then
								local ok, cn = _pc(bC.cloneref, cm)
								if ok and _tf(cn) == "Instance" then
									return cn
								end
							end
							return cm
						end
						b1 = function(cm)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, cn = _pc(game.GetService, game, cm)
							if ok and cn ~= nil then
								return b0(cn)
							end
							return nil
						end
						b2 = b1("GuiService")
						b3 = b1("ScriptContext")
						b4 = b1("LogService")
						b5 = b1("Stats")
						b6 = b1("CoreGui")
						b7 = b1("TextChatService")
						b8 = b1("CaptureService")
						b9 = b1("MarketplaceService")
						if not bn then
							bn = b1("VirtualInputManager")
						end
						bC.CloneRef = b0
						bC.GetService = b1
						bC.SafeSetValue = bO
						function bC.GetExecutorName()
							if type(bC.identifyexecutor) == "function" then
								local ok, cm, cn = _pc(bC.identifyexecutor)
								if ok and cm ~= nil and _ts(cm) ~= "" then
									if cn ~= nil and _ts(cn) ~= "" then
										return _ts(cm) .. " " .. _ts(cn)
									end
									return _ts(cm)
								end
							end
							return "Unknown Executor"
						end
						function bC.GetMemoryUsageMb()
							if not b5 then
								return 0
							end
							local fn = nil
							local cm = _pc(function()
								fn = b5.GetTotalMemoryUsageMb
							end)
							if cm and type(fn) == "function" then
								local cn, mb = _pc(fn, b5)
								if cn and type(mb) == "number" then
									return mb
								end
							end
							return 0
						end
						function bC.GetPingSeconds()
							if b5 then
								local cm = bQ(b5, "Network", _F)
								local cn = cm and bQ(cm, "ServerStatsItem", _F)
								local co = cn and bQ(cn, "Data Ping", _F)
								if co then
									local cq = nil
									_pc(function()
										cq = co.GetValue
									end)
									if type(cq) == "function" then
										local cr, cs = _pc(cq, co)
										if cr and type(cs) == "number" and cs >= 0 then
											return cs / 1000
										end
									end
								end
							end
							if bo then
								local cm = nil
								_pc(function()
									cm = bo.GetNetworkPing
								end)
								if type(cm) == "function" then
									local cn, co = _pc(cm, bo)
									if cn and type(co) == "number" and co >= 0 then
										return co
									end
								end
							end
							return 0.05
						end
						function bC.GetCompatibilityReport()
							local cm = {
								"writefile",
								"readfile",
								"isfile",
								"makefolder",
								"delfile",
								"listfiles",
								"loadstring",
								"hookmetamethod",
								"getnamecallmethod",
								"newcclosure",
								"checkcaller",
								"getconnections",
								"getgc",
								"cloneref",
								"gethui",
								"setclipboard",
								"setfpscap",
								"request",
							}
							local cn = 0
							local co = {}
							local cq = _pc(function()
								return game.HttpGet
							end)
							if cq then
								cn = cn + 1
							else
								_tin(co, "HttpGet")
							end
							for _, cr in _ip(cm) do
								if type(bC[cr]) == "function" then
									cn = cn + 1
								else
									_tin(co, cr)
								end
							end
							local cr = #cm + 1
							return {
								executor = bC.GetExecutorName(),
								supported = cn,
								total = cr,
								percent = _mf((cn / cr) * 100),
								missing = co,
								memoryMb = _mf(bC.GetMemoryUsageMb()),
								pingMs = _mf(bC.GetPingSeconds() * 1000),
							}
						end
						function bC.SafeIsFolder(cm)
							if type(bC.isfolder) ~= "function" or type(cm) ~= "string" then
								return _F
							end
							local ok, cn = _pc(bC.isfolder, cm)
							return ok and cn == _T
						end
						function bC.SafeMakeFolder(cm)
							if type(bC.makefolder) ~= "function" or type(cm) ~= "string" or cm == "" then
								return _F
							end
							local cn = string.split(cm, "/")
							local co = ""
							for _, cq in _ip(cn) do
								if cq ~= "" then
									co = co == "" and cq or (co .. "/" .. cq)
									if not bC.SafeIsFolder(co) then
										_pc(bC.makefolder, co)
									end
								end
							end
							return _T
						end
						function bC.SafeIsFile(cm)
							if type(bC.isfile) ~= "function" or type(cm) ~= "string" then
								return _F
							end
							local ok, cn = _pc(bC.isfile, cm)
							return ok and cn == _T
						end
						function bC.SafeReadFile(cm)
							if type(bC.readfile) ~= "function" or not bC.SafeIsFile(cm) then
								return nil
							end
							local ok, cn = _pc(bC.readfile, cm)
							if ok and type(cn) == "string" then
								return cn
							end
							return nil
						end
						function bC.SafeWriteFile(cm, cn)
							if type(bC.writefile) ~= "function" or type(cm) ~= "string" then
								return _F
							end
							local co = _smt(cm, "^(.*)/[^/]+$")
							if co and co ~= "" then
								bC.SafeMakeFolder(co)
							end
							local ok = _pc(bC.writefile, cm, _ts(cn))
							return ok == _T
						end
						function bC.SafeDelFile(cm)
							if type(bC.delfile) ~= "function" or not bC.SafeIsFile(cm) then
								return _F
							end
							local ok = _pc(bC.delfile, cm)
							return ok == _T
						end
						function bC.SafeListFiles(cm)
							if type(bC.listfiles) ~= "function" or not bC.SafeIsFolder(cm) then
								return {}
							end
							local ok, cn = _pc(bC.listfiles, cm)
							if ok and type(cn) == "table" then
								return cn
							end
							return {}
						end
						function bC.ReadJsonFile(cm, cn)
							local co = bC.SafeReadFile(cm)
							if type(co) ~= "string" or co == "" or not bl then
								return cn
							end
							local cq, cr = _pc(bl.JSONDecode, bl, co)
							if cq and type(cr) == "table" then
								return cr
							end
							return cn
						end
						function bC.WriteJsonFile(cm, cn)
							if not bl then
								return _F
							end
							local co, cq = _pc(bl.JSONEncode, bl, cn)
							if not co or type(cq) ~= "string" then
								return _F
							end
							return bC.SafeWriteFile(cm, cq)
						end
						function bC.SafeHttpRequest(cm)
							if type(bC.request) ~= "function" then
								return _F, "no request function"
							end
							return _pc(bC.request, cm)
						end
						function bC.SafeSetClipboard(cm)
							if type(bC.setclipboard) ~= "function" then
								return _F
							end
							return _pc(bC.setclipboard, _ts(cm or ""))
						end
						function bC.SafeSetFpsCap(cm)
							if type(bC.setfpscap) ~= "function" then
								return _F
							end
							local cn = _tn(cm) or 0
							if cn <= 0 then
								cn = 9999
							end
							return _pc(bC.setfpscap, cn)
						end
						function bC.SafeFireSignal(cm)
							if not cm or type(bC.firesignal) ~= "function" then
								return _F
							end
							return _pc(bC.firesignal, cm) == _T
						end
						function bC.SafeFirePrompt(cm)
							if _tf(cm) ~= "Instance" or type(bC.fireproximityprompt) ~= "function" then
								return _F
							end
							local cn = bS(cm, "ProximityPrompt") and cm or nil
							if not cn then
								_pc(function()
									cn = cm:FindFirstChildWhichIsA("ProximityPrompt", _T)
								end)
							end
							if not cn then
								return _F
							end
							return _pc(bC.fireproximityprompt, cn) == _T
						end
						function bC.SafeFireClick(cm)
							if _tf(cm) ~= "Instance" or type(bC.fireclickdetector) ~= "function" then
								return _F
							end
							local cn = bS(cm, "ClickDetector") and cm or nil
							if not cn then
								_pc(function()
									cn = cm:FindFirstChildWhichIsA("ClickDetector", _T)
								end)
							end
							if not cn then
								return _F
							end
							return _pc(bC.fireclickdetector, cn) == _T
						end
						function bC.SafeFireTouch(cm, cn)
							if
								_tf(cm) ~= "Instance"
								or _tf(cn) ~= "Instance"
								or type(bC.firetouchinterest) ~= "function"
							then
								return _F
							end
							local co = _pc(bC.firetouchinterest, cm, cn, 0)
							local cq = _pc(bC.firetouchinterest, cm, cn, 1)
							return co and cq
						end
						function bC.SafeTapKey(cm, cn)
							if not bn or type(bn.SendKeyEvent) ~= "function" then
								return _F
							end
							local ok = _pc(function()
								bn:SendKeyEvent(_T, cm, _F, game)
								if type(cn) == "number" and cn > 0 then
									_tkw(_mn(cn, 0.25))
								end
								bn:SendKeyEvent(_F, cm, _F, game)
							end)
							return ok == _T
						end
						function bC.SafeMouseClick(x, y, cm)
							if not bn or type(bn.SendMouseButtonEvent) ~= "function" then
								return _F
							end
							local mx = _tn(x) or 0
							local my = _tn(y) or 0
							local cn = _tn(cm) or 0
							local ok = _pc(function()
								bn:SendMouseButtonEvent(mx, my, cn, _T, game, 1)
								bn:SendMouseButtonEvent(mx, my, cn, _F, game, 1)
							end)
							return ok == _T
						end
					end
					do
						bZ.ClassName = "Maid"
						function bZ.new()
							return _sm({ _tasks = {} }, bZ)
						end
						function bZ.isMaid(b_)
							return type(b_) == "table" and b_.ClassName == "Maid"
						end
						function bZ:__index(b_)
							if bZ[b_] ~= nil then
								return bZ[b_]
							end
							return _rg(self, "_tasks")[b_]
						end
						local function b_(ca)
							if ca == nil then
								return
							end
							local t = type(ca)
							if t == "function" then
								_pc(ca)
							elseif t == "thread" then
								_pc(task.cancel, ca)
							elseif _tf(ca) == "RBXScriptConnection" then
								_pc(function()
									if ca.Connected then
										ca:Disconnect()
									end
								end)
							elseif t == "table" then
								if type(ca.Destroy) == "function" then
									_pc(ca.Destroy, ca)
								elseif type(ca.Disconnect) == "function" then
									_pc(ca.Disconnect, ca)
								elseif type(ca.DoCleaning) == "function" then
									_pc(ca.DoCleaning, ca)
								elseif type(ca.Remove) == "function" then
									_pc(ca.Remove, ca)
								end
							elseif _tf(ca) == "Instance" then
								_pc(ca.Destroy, ca)
							end
						end
						function bZ:__newindex(ca, cb)
							if bZ[ca] ~= nil then
								error(_sf("[Maid] '%s' is reserved", _ts(ca)), 2)
							end
							local ce = _rg(self, "_tasks")
							local cg = ce[ca]
							if cg == cb then
								return
							end
							ce[ca] = cb
							if cg ~= nil then
								b_(cg)
							end
						end
						function bZ:GiveTask(ca)
							if not ca then
								return nil
							end
							local cb = _rg(self, "_tasks")
							local ce = #cb + 1
							cb[ce] = ca
							return ce
						end
						function bZ:DoCleaning()
							local ca = _rg(self, "_tasks")
							for cb, ce in _pr(ca) do
								if _tf(ce) == "RBXScriptConnection" then
									ca[cb] = nil
									b_(ce)
								end
							end
							local cb, ce = next(ca)
							while ce ~= nil do
								ca[cb] = nil
								b_(ce)
								cb, ce = next(ca)
							end
						end
						bZ.Destroy = bZ.DoCleaning
					end
					local b_ = bZ.new()
					bB.RootMaid = b_
					local ca = bB.ModuleRegistry or {}
					local cb = bB.LegacyDispatch or {}
					local ce = bB.RuntimeUtil or {}
					local cg = bB.ServerBrowser or {}
					local ci = bB.GraphicsCtrl or {}
					bB.ModuleRegistry = ca
					bB.LegacyDispatch = cb
					bB.RuntimeUtil = ce
					bB.ServerBrowser = cg
					bB.GraphicsCtrl = ci
					do
						local cj = newproxy and newproxy(_F) or {}
						local cl = newproxy and newproxy(_F) or {}
						S.Modules.Registry = S.Modules.Registry or {}
						S.Modules.Loaded = S.Modules.Loaded or {}
						S.Modules.Order = S.Modules.Order or {}
						function ca.Register(cm, cn)
							if type(cm) ~= "string" or type(cn) ~= "function" then
								return _F
							end
							S.Modules.Registry[cm] = cn
							return _T
						end
						function ca.GetThreadIdentity()
							if type(bC.getthreadidentity) == "function" then
								local ok, id = _pc(bC.getthreadidentity)
								if ok and type(id) == "number" then
									return id
								end
							end
							return 8
						end
						function ca.CreateCoreGameGuard()
							local cm = ca.GetThreadIdentity()
							return {
								identity = cm,
								require = function(cn)
									local co = _rg(_G, "require")
									if type(co) ~= "function" then
										return nil
									end
									local cq = cn
									if _tf(cn) ~= "Instance" and type(cn) == "string" then
										local cr = game
										for cs in string.gmatch(cn, "[^%.]+") do
											cr = cr and bQ(cr, cs, _F)
										end
										cq = cr or cn
									end
									local cr = ca.GetThreadIdentity()
									if type(bC.setthreadidentity) == "function" then
										_pc(bC.setthreadidentity, 2)
									end
									local ok, cs = _pc(co, cq)
									if type(bC.setthreadidentity) == "function" and cr then
										_pc(bC.setthreadidentity, cr)
									end
									if ok then
										return cs
									end
									return nil
								end,
								callback = function(fn)
									if type(fn) ~= "function" then
										return fn
									end
									return function(...)
										local cn = ca.GetThreadIdentity()
										if type(bC.setthreadidentity) == "function" and cm then
											_pc(bC.setthreadidentity, cm)
										end
										local co = table.pack(_pc(fn, ...))
										if type(bC.setthreadidentity) == "function" and cn then
											_pc(bC.setthreadidentity, cn)
										end
										if co[1] then
											return table.unpack(co, 2, co.n)
										end
										return nil
									end
								end,
							}
						end
						function ca.Require(cm)
							local cn = S.Modules.Loaded
							local co = cn[cm]
							if co ~= nil then
								if co == cj or co == cl then
									return nil
								end
								return co
							end
							local cq = S.Modules.Registry[cm]
							if not cq then
								local cr = _rg(_G, "require")
								if _tf(cm) == "Instance" and type(cr) == "function" then
									return cr(cm)
								end
								local cs = type(cm) == "string" and ('"' .. cm .. '"') or _ts(cm)
								error("Tried to require " .. cs .. ", but no such module has been registered")
							end
							cn[cm] = cj
							local cr = cq(ca.Require, cn, S.Modules, S.Modules.Registry)
							cn[cm] = (cr ~= nil) and cr or cl
							_tin(S.Modules.Order, cm)
							return cr
						end
						ca.Register("core/guard", function()
							return {
								suppressErrors = function()
									if bz and type(bz.SuppressScriptContextErrors) == "function" then
										return bz.SuppressScriptContextErrors()
									end
									return _F
								end,
							}
						end)
						ca.Register("core/game", function()
							return ca.CreateCoreGameGuard()
						end)
						ca.Register("hub/core", function()
							return {
								Library = a7,
								Window = a8,
								Tabs = a9,
								State = a_,
								Host = {
									finish = function()
										S.FrameworkReady = _T
									end,
								},
							}
						end)
					end
					do
						S.LegacyAcks = S.LegacyAcks or {}
						S.LegacyProcessed = S.LegacyProcessed or {}
						S.LegacyHandlers = S.LegacyHandlers or {}
						function cb.RegisterAction(cj, fn)
							if type(cj) == "string" and type(fn) == "function" then
								S.LegacyHandlers[cj] = fn
							end
						end
						function cb.ProcessBatch(cj)
							if type(cj) ~= "table" then
								return 0
							end
							local cl = 0
							for _, cm in _ip(cj) do
								if type(cm) == "table" and cm.id ~= nil and not S.LegacyProcessed[cm.id] then
									S.LegacyProcessed[cm.id] = _T
									local cn = S.LegacyHandlers[cm.action]
									if type(cn) == "function" then
										local ok, co = _pc(cn, cm.args or {})
										_tin(
											S.LegacyAcks,
											{ id = cm.id, ok = ok == _T, detail = (not ok) and _ssb(_ts(co), 1, 200)
												or nil }
										)
										if ok then
											cl = cl + 1
										end
									else
										_tin(S.LegacyAcks, { id = cm.id, ok = _F, detail = "unsupported" })
									end
								end
							end
							return cl
						end
						cb.RegisterAction("notify", function(cj)
							bG(cj.title or "Katalyst", cj.text or "", _tn(cj.seconds) or 3, cj.kind)
						end)
						cb.RegisterAction("tpplayer", function(cj)
							local cl = _ts(cj.name or "")
							if cl == "" or not bd then
								return
							end
							local cm = bQ(bd, cl, _F)
							local cn = cm and bV(cm)
							local co = cn and bX(cn)
							local cq = bX()
							if cq and co then
								bY(cq)
								cq.CFrame = co.CFrame
							end
						end)
					end
					do
						local cj = bF()
						local cl = 0
						local cm = _F
						local cn = {}
						local co = {}
						function ce.FormatUptime(cq)
							local cr = _mx(0, _mf(bF() - cj))
							local cs = _mf(cr / 3600)
							local ct = _mf((cr % 3600) / 60)
							local cu = cr % 60
							if cq then
								if cs > 0 then
									return _sf("%dh %02dm", cs, ct)
								end
								return _sf("%dm %02ds", ct, cu)
							end
							if cs > 0 then
								return _sf("%dh %dm up", cs, ct)
							elseif ct > 0 then
								return _sf("%dm up", ct)
							end
							return _sf("%ds up", cu)
						end
						function ce.MaskUsername(cq)
							local s = _ts(cq or "")
							if #s <= 2 then
								return s
							end
							return _ssb(s, 1, 2) .. string.rep("*", #s - 2)
						end
						function ce.GetInstancePath(cq)
							if _tf(cq) ~= "Instance" then
								return _ts(cq)
							end
							local cr = {}
							local cs = cq
							local ct = 0
							while cs and cs ~= game and ct < 64 do
								ct = ct + 1
								_tin(cr, 1, cs.Name)
								cs = cs.Parent
							end
							return _tcc(cr, ".")
						end
						function ce.ResolveWorldPosition(cq)
							local t = _tf(cq)
							if t == "Vector3" then
								return cq
							elseif t == "CFrame" then
								return cq.Position
							elseif t ~= "Instance" then
								return nil
							end
							if bS(cq, "Player") then
								cq = bV(cq)
								if not cq then
									return nil
								end
							end
							if bS(cq, "BasePart") then
								return cq.Position
							elseif bS(cq, "Model") then
								local pp = bX(cq)
								if pp and bS(pp, "BasePart") then
									return pp.Position
								end
								local cr, cs = _pc(cq.GetPivot, cq)
								if cr and _tf(cs) == "CFrame" then
									return cs.Position
								end
							elseif bS(cq, "Attachment") then
								return cq.WorldPosition
							end
							local bp = nil
							_pc(function()
								bp = cq:FindFirstChildWhichIsA("BasePart", _T)
							end)
							return bp and bp.Position or nil
						end
						function ce.DescribeEntity(cq)
							if not bo then
								return _ts(cq and cq.Name or "unknown")
							end
							if cq == bo or (bV(bo) and cq == bV(bo)) then
								return "me"
							end
							if
								_tf(cq) == "Instance" and (
									bS(cq, "Player") or (bd and bd:GetPlayerFromCharacter(cq) ~= nil)
								)
							then
								return "a player"
							end
							return _tf(cq) == "Instance" and cq.Name or _ts(cq)
						end
						function ce.BuildPlayerDirectoryLines(cq)
							local cr = {}
							if not bd then
								return cr
							end
							for _, cs in _ip(bd:GetPlayers()) do
								if cs ~= cq then
									if cs.DisplayName ~= cs.Name then
										_tin(cr, cs.DisplayName .. " (@" .. cs.Name .. ")")
									else
										_tin(cr, cs.DisplayName)
									end
								end
							end
							table.sort(cr)
							return cr
						end
						function ce.FormatDropdownValue(cq, cr, cs)
							if type(cq) ~= "table" then
								return cs or "--"
							end
							if cr and type(cq.Value) == "table" then
								local ct = {}
								for k, cu in _pr(cq.Value) do
									if cu then
										_tin(ct, _ts(k))
									end
								end
								table.sort(ct)
								if #ct > 0 then
									return _tcc(ct, ", ")
								end
								return cs or "--"
							end
							if cq.Value ~= nil and cq.Value ~= "" then
								return _ts(cq.Value)
							end
							return cs or "--"
						end
						function ce.FindGroundBelow(cq, cr)
							if not workspace or _tf(cq) ~= "Vector3" then
								return nil
							end
							local cs = _RP.new()
							cs.FilterType = Enum.RaycastFilterType.Exclude
							local ct = {}
							local cu = bQ(workspace, "Live", _F)
							local cv = bQ(workspace, "Mobs", _F)
							if cu then
								_tin(ct, cu)
							end
							if cv then
								_tin(ct, cv)
							end
							local cw = bV(bo)
							if cw then
								_tin(ct, cw)
							end
							cs.FilterDescendantsInstances = ct
							local ok, cx =
								_pc(workspace.Raycast, workspace, cq + _vn(0, 60, 0), _vn(0, -(_tn(cr) or 400), 0), cs)
							if ok then
								return cx
							end
							return nil
						end
						function ce.WalkTweenTo(cq, cr, cs)
							if _tf(cq) ~= "CFrame" then
								return _F
							end
							local ct = bX()
							if not ct then
								return _F
							end
							local cu = cq.Position
							if (cu - ct.Position).Magnitude < 1 then
								return _T
							end
							bY(ct)
							cl = cl + 1
							local cv = cl
							cm = _F
							local cw = "KatalystHub_Veil_WalkTween_" .. _ts(cv)
							local cx = _cf(ct.Position)
							local cy = _mx(_tn(cr) or (a_.CellTweenSpeed or 120), 10)
							local cz = _F
							local function cA()
								if cz then
									return
								end
								cz = _T
								_pc(function()
									bf:UnbindFromRenderStep(cw)
								end)
							end
							bf:BindToRenderStep(cw, Enum.RenderPriority.Input.Value, function(dt)
								if cl ~= cv or cm or S.Unloaded then
									cA()
									return
								end
								if type(cs) == "function" and cs() then
									cA()
									return
								end
								local cB = bX()
								if not cB then
									cA()
									return
								end
								local cC = cu - cx.Position
								if cC.Magnitude <= 1 then
									bY(cB)
									cB.CFrame = cq
									cA()
									return
								end
								cx = cx + cC.Unit * _mn(cy * dt, cC.Magnitude)
								local cD = _vn(cC.X, 0, cC.Z)
								if cD.Magnitude > 0.01 then
									cx = _cf(cx.Position, cx.Position + cD.Unit)
								end
								bY(cB)
								cB.CFrame = cx
							end)
							local cB = bF()
							while not cz and (bF() - cB) < 12 do
								_tkw()
							end
							if not cz then
								cA()
								return _F
							end
							return _T
						end
						function ce.CancelWalkTween()
							cm = _T
							cl = cl + 1
						end
						function ce.TrackQueuesEmpty(cq)
							if type(cq) ~= "table" then
								return _T
							end
							for _, v in _pr(cq) do
								if type(v) == "table" and next(v) ~= nil then
									return _F
								elseif type(v) == "number" and v ~= 0 then
									return _F
								end
							end
							return _T
						end
						function ci.StripAtmosphere(cq)
							if not bi then
								return
							end
							for _, cr in _ip(bi:GetDescendants()) do
								_pc(function()
									if bS(cr, "PostEffect") then
										cr.Enabled = not cq
									elseif bS(cr, "Atmosphere") then
										if cq then
											cr.Density = 0
											cr.Offset = 0
											cr.Haze = 0
											cr.Glare = 0
										else
											cr.Density = 0.395
											cr.Offset = 0
											cr.Haze = 0
											cr.Glare = 0
										end
									end
								end)
							end
						end
						function ci.ApplyPotato(cq)
							if cq then
								_pc(function()
									local cr = settings().Rendering
									if cn.quality == nil then
										cn.quality = cr.QualityLevel
									end
									cr.QualityLevel = Enum.QualityLevel.Level01
								end)
								if bi then
									_pc(function()
										if cn.shadows == nil then
											cn.shadows = bi.GlobalShadows
										end
										if cn.brightness == nil then
											cn.brightness = bi.Brightness
										end
										bi.GlobalShadows = _F
										bi.Brightness = 2
									end)
								end
								local cr = workspace and bR(workspace, "Terrain")
								if cr then
									_pc(function()
										if cn.waterWave == nil then
											cn.waterWave = cr.WaterWaveSize
										end
										cr.WaterWaveSize = 0
										cr.WaterTransparency = 1
										cr.Decoration = _F
									end)
								end
								for _, cs in _ip(game:GetDescendants()) do
									_pc(function()
										if
											bS(cs, "ParticleEmitter")
											or bS(cs, "Trail")
											or bS(cs, "Beam")
											or bS(cs, "Smoke")
											or bS(cs, "Fire")
											or bS(cs, "Sparkles")
										then
											cs.Enabled = _F
										elseif
											bS(cs, "BloomEffect")
											or bS(cs, "BlurEffect")
											or bS(cs, "DepthOfFieldEffect")
											or bS(cs, "SunRaysEffect")
											or bS(cs, "ColorCorrectionEffect")
										then
											cs.Enabled = _F
										end
									end)
								end
							else
								_pc(function()
									if cn.quality ~= nil then
										settings().Rendering.QualityLevel = cn.quality
									end
								end)
								if bi then
									_pc(function()
										if cn.shadows ~= nil then
											bi.GlobalShadows = cn.shadows
										end
										if cn.brightness ~= nil then
											bi.Brightness = cn.brightness
										end
									end)
								end
								local cr = workspace and bR(workspace, "Terrain")
								if cr then
									_pc(function()
										if cn.waterWave ~= nil then
											cr.WaterWaveSize = cn.waterWave
										end
										cr.WaterTransparency = 0
										cr.Decoration = _T
									end)
								end
								table.clear(cn)
							end
						end
						function ci.ApplyFontOverride(cq, cr)
							if _tf(cq) ~= "Instance" or not cr then
								return
							end
							for _, cs in _ip(cq:GetDescendants()) do
								if bS(cs, "TextLabel") or bS(cs, "TextButton") or bS(cs, "TextBox") then
									_pc(function()
										if co[cs] == nil then
											co[cs] = cs.Font
										end
										cs.Font = cr
									end)
								end
							end
							bK(
								"FontPatch_" .. _ts(cq:GetDebugId(0)),
								cq.DescendantAdded:Connect(function(cs)
									task.defer(function()
										if
											cs
											and cs.Parent
											and (bS(cs, "TextLabel") or bS(cs, "TextButton") or bS(cs, "TextBox"))
										then
											_pc(function()
												if co[cs] == nil then
													co[cs] = cs.Font
												end
												cs.Font = cr
											end)
										end
									end)
								end)
							)
						end
					end
					do
						local cj = a6.REJOIN_SPOT_FILE or "KatalystHub/TheVeil_rejoin_spot.json"
						local cl = {}
						local cm = {}
						function cg.FetchServers(cn)
							local co = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								cn or "Desc"
							)
							local ok, cq = _pc(game.HttpGet, game, co)
							if not ok or type(cq) ~= "string" then
								return {}
							end
							local cr, cs = _pc(bl.JSONDecode, bl, cq)
							if not cr or type(cs) ~= "table" or type(cs.data) ~= "table" then
								return {}
							end
							local ct = {}
							table.clear(cm)
							for _, cu in _ip(cs.data) do
								if
									type(cu) == "table"
									and cu.id
									and cu.id ~= game.JobId
									and (cu.playing or 0) < (cu.maxPlayers or 100)
								then
									_tin(ct, cu)
									local cv = cu.ping and (_ts(_mf(cu.ping)) .. " ms") or ""
									local cw =
										_sf("#%d  %d/%d players  %s", #ct, cu.playing or 0, cu.maxPlayers or 0, cv)
									cm[cw] = cu.id
								end
							end
							cl = ct
							return ct, cm
						end
						function cg.SaveRejoinSpotAndRejoin()
							local cn = bX()
							if cn then
								bC.SafeMakeFolder("KatalystHub")
								local co, cq = _pc(
									bl.JSONEncode,
									bl,
									{ place = game.PlaceId, at = os.time(), cf = { cn.CFrame:GetComponents() } }
								)
								if co and type(cq) == "string" then
									bC.SafeWriteFile(cj, cq)
								end
							end
							bG("Server", "Rejoining same spot...", 3)
							if bk and bo then
								_pc(bk.TeleportToPlaceInstance, bk, game.PlaceId, game.JobId, bo)
							end
						end
						function cg.CheckRestoreRejoinSpot()
							local cn = bC.SafeReadFile(cj)
							if not cn then
								return _F
							end
							local ok, co = _pc(bl.JSONDecode, bl, cn)
							bC.SafeDelFile(cj)
							if not ok or type(co) ~= "table" then
								return _F
							end
							if co.place ~= game.PlaceId or (os.time() - (_tn(co.at) or 0)) > 300 then
								return _F
							end
							if type(co.cf) ~= "table" or #co.cf < 12 then
								return _F
							end
							local cq = _cf(table.unpack(co.cf, 1, 12))
							_tks(function()
								local cr = bF()
								local cs = bV(bo)
								while not cs and not S.Unloaded and (bF() - cr) < 10 do
									_tkw(0.15)
									cs = bV(bo)
								end
								if not cs or S.Unloaded then
									return
								end
								local ct = bX(cs)
								if not ct then
									_pc(function()
										ct = cs:WaitForChild("HumanoidRootPart", 5)
									end)
								end
								if ct and not S.Unloaded then
									_tkw(0.25)
									bY(ct)
									ct.CFrame = cq
									bG("Server", "Restored previous spot", 3)
								end
							end)
							return _T
						end
						function cg.GetCached()
							return cl, cm
						end
						_tks(cg.CheckRestoreRejoinSpot)
					end
					do
						S.Remotes.Cache = S.Remotes.Cache or {}
						S.Remotes.Discovered = S.Remotes.Discovered or {}
						S.Remotes.History = S.Remotes.History or {}
						S.Remotes.LastSent = S.Remotes.LastSent or {}
						S.Remotes.Cooldowns = S.Remotes.Cooldowns or {}
						S.Remotes.MissingNotified = S.Remotes.MissingNotified or {}
						S.Remotes.LogEnabled = S.Remotes.LogEnabled or _F
						local cj = {
							RAbilityEvent = {
								path = "ReplicatedStorage.Remotes.RAbilityEvent",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.20,
								description = "Fires tool R-beam ability at target CFrame or position",
							},
							SummonBoss = {
								path = "ReplicatedStorage.Remotes.SummonBoss",
								kind = "RemoteEvent",
								category = "Boss",
								cooldown = 0.50,
								description = "Summons Cell of Life boss encounter",
							},
							OpenCharacterCustomization = {
								path = "ReplicatedStorage.Remotes.OpenCharacterCustomization",
								kind = "RemoteEvent",
								category = "Utility",
								cooldown = 0.25,
								description = "Opens or closes character customization screen",
							},
							CustomizationRestoreAck = {
								path = "ReplicatedStorage.Remotes.CustomizationRestoreAck",
								kind = "RemoteEvent",
								category = "Utility",
								cooldown = 0.25,
								description = "Acknowledges customization restore state",
							},
							TeleportToWaypoint = {
								path = "ReplicatedStorage.Remotes.TeleportToWaypoint",
								kind = "RemoteEvent",
								category = "Teleport",
								cooldown = 0.25,
								description = "Teleports player to an unlocked waypoint by name",
							},
							GetWaypointEvent = {
								path = "ReplicatedStorage.Remotes.GetWaypointEvent",
								kind = "RemoteEvent",
								category = "Teleport",
								cooldown = 0.15,
								description = "Unlocks a waypoint node on arrival",
							},
							SellItemsEvent = {
								path = "ReplicatedStorage.Remotes.SellItemsEvent",
								kind = "RemoteEvent",
								category = "Inventory",
								cooldown = 0.35,
								description = "Sells an array of item names at merchant",
							},
							TrashItemsEvent = {
								path = "ReplicatedStorage.Remotes.TrashItemsEvent",
								kind = "RemoteEvent",
								category = "Inventory",
								cooldown = 0.35,
								description = "Trashes an array of item names from backpack",
							},
							RequestShopCatalog = {
								path = "ReplicatedStorage.Remotes.RequestShopCatalog",
								kind = "RemoteFunction",
								category = "Shop",
								cooldown = 0.30,
								description = "Requests merchant catalog items by NPC identifier",
							},
							DialogEvent = {
								path = "ReplicatedStorage.Remotes.DialogEvent",
								kind = "RemoteEvent",
								category = "Shop",
								cooldown = 0.20,
								description = "Sends NPC dialogue response or Close action",
							},
							InteractPromptEvent = {
								path = "ReplicatedStorage.Remotes.InteractPromptEvent",
								kind = "RemoteEvent",
								category = "World",
								cooldown = 0.12,
								description = "Interacts with dropped items or world prompts",
							},
							OpenChest = {
								path = "ReplicatedStorage.Remotes.OpenChest",
								kind = "RemoteEvent",
								category = "World",
								cooldown = 0.20,
								description = "Opens a world or boss chest instance",
							},
							WeaveEvent = {
								path = "ReplicatedStorage.Remotes.WeaveEvent",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.15,
								description = "Optional weave/dodge remote if exposed by build",
							},
							ParryEvent = {
								path = "ReplicatedStorage.Remotes.ParryEvent",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.10,
								description = "Optional parry remote if exposed by build",
							},
							M1Event = {
								path = "ReplicatedStorage.Remotes.M1Event",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.06,
								description = "Optional M1 attack remote if exposed by build",
							},
						}
						local function cl(cm)
							return _tf(cm) == "Instance"
								and (
									bS(cm, "RemoteEvent")
									or bS(cm, "RemoteFunction")
									or bS(cm, "UnreliableRemoteEvent")
								)
						end
						local function cm(cn, co, cq, ...)
							local cr = bF()
							S.Remotes.LastSent[co] = cr
							if not S.Remotes.LogEnabled then
								return
							end
							_tin(
								S.Remotes.History,
								{
									time = cr,
									direction = cn,
									name = _ts(co),
									fullName = (_tf(cq) == "Instance" and cq:GetFullName()) or "unresolved",
									argCount = _sl("#", ...),
								}
							)
							if #S.Remotes.History > 200 then
								_trm(S.Remotes.History, 1)
							end
						end
						function by.GetSignatures()
							return cj
						end
						function by.GetSignature(cn)
							return cj[cn]
						end
						function by.GetRemotesFolder()
							if not be then
								return nil
							end
							return bQ(be, "Remotes", _F) or be
						end
						function by.ScanRemotes()
							table.clear(S.Remotes.Discovered)
							if not be then
								return S.Remotes.Discovered
							end
							local cn = bQ(be, "Remotes", _F)
							if cn then
								for _, co in _ip(cn:GetDescendants()) do
									if cl(co) then
										S.Remotes.Discovered[co.Name] = co
										S.Remotes.Cache[co.Name] = co
									end
								end
							end
							for _, co in _ip(be:GetDescendants()) do
								if cl(co) and not S.Remotes.Discovered[co.Name] then
									S.Remotes.Discovered[co.Name] = co
									S.Remotes.Cache[co.Name] = co
								end
							end
							local co = bV(bo)
							if co then
								for _, cq in _ip(co:GetDescendants()) do
									if cl(cq) and not S.Remotes.Discovered[cq.Name] then
										S.Remotes.Discovered[cq.Name] = cq
									end
								end
							end
							return S.Remotes.Discovered
						end
						function by.ResolveRemote(cn)
							if type(cn) ~= "string" or #cn == 0 then
								return nil
							end
							local co = S.Remotes.Cache[cn]
							if co and co.Parent then
								return co
							end
							if be then
								local cq = bQ(be, "Remotes", _F)
								if cq then
									local cr = bQ(cq, cn, _T)
									if cl(cr) then
										S.Remotes.Cache[cn] = cr
										return cr
									end
								end
								local cr = bQ(be, cn, _T)
								if cl(cr) then
									S.Remotes.Cache[cn] = cr
									return cr
								end
							end
							local cq = bV(bo)
							if cq then
								local cr = bQ(cq, cn, _T)
								if cl(cr) then
									S.Remotes.Cache[cn] = cr
									return cr
								end
							end
							local cr = bo and bQ(bo, "Backpack", _F)
							if cr then
								local cs = bQ(cr, cn, _T)
								if cl(cs) then
									S.Remotes.Cache[cn] = cs
									return cs
								end
							end
							return nil
						end
						function by.NotifyMissingRemote(cn, co)
							if not co and S.Remotes.MissingNotified[cn] then
								return
							end
							S.Remotes.MissingNotified[cn] = _T
							bG("Remotes", "Remote unavailable in live game: " .. _ts(cn), 2, "Info")
						end
						function by.FireRaw(cn, ...)
							if not cl(cn) then
								return _F
							end
							if bS(cn, "RemoteEvent") or bS(cn, "UnreliableRemoteEvent") then
								cm("OUT_RAW", cn.Name, cn, ...)
								local ok = _pc(cn.FireServer, cn, ...)
								return ok == _T
							end
							return _F
						end
						function by.Fire(cn, ...)
							local co = cj[cn]
							if co and co.cooldown and co.cooldown > 0 then
								local cq = S.Remotes.Cooldowns[cn] or 0
								if (bF() - cq) < co.cooldown then
									return _F
								end
							end
							local cq = by.ResolveRemote(cn)
							if cq and (bS(cq, "RemoteEvent") or bS(cq, "UnreliableRemoteEvent")) then
								S.Remotes.Cooldowns[cn] = bF()
								cm("OUT", cn, cq, ...)
								local ok = _pc(cq.FireServer, cq, ...)
								return ok == _T
							end
							return _F
						end
						function by.FireOrNotify(cn, ...)
							local ok = by.Fire(cn, ...)
							if not ok and not by.ResolveRemote(cn) then
								by.NotifyMissingRemote(cn, _F)
							end
							return ok
						end
						function by.Invoke(cn, ...)
							local co = by.ResolveRemote(cn)
							if co and bS(co, "RemoteFunction") then
								cm("INVOKE", cn, co, ...)
								local ok, cq = _pc(co.InvokeServer, co, ...)
								if ok then
									return cq
								end
							end
							return nil
						end
						function by.FireRAbility(cn, co, cq)
							local cr = by.ResolveRemote("RAbilityEvent")
							if not cr or not bS(cr, "RemoteEvent") then
								return _F
							end
							if _tf(co) ~= "Vector3" then
								return _F
							end
							if type(cn) == "string" and #cn > 0 and _tf(cq) == "Vector3" then
								local cf = _CF.lookAt(cq, co)
								cm("OUT", "RAbilityEvent", cr, cn, cf)
								local ok = _pc(cr.FireServer, cr, cn, cf)
								if ok then
									return _T
								end
							end
							cm("OUT", "RAbilityEvent", cr, co)
							local cs = _pc(cr.FireServer, cr, co)
							return cs == _T
						end
						function by.SummonCellBoss()
							local cn = by.ResolveRemote("SummonBoss")
							if not cn or not bS(cn, "RemoteEvent") then
								return _F
							end
							cm("OUT", "SummonBoss", cn, "SummonBoss", nil)
							return _pc(cn.FireServer, cn, "SummonBoss", nil) == _T
						end
						function by.TeleportWaypoint(cn)
							if type(cn) ~= "string" or #cn == 0 then
								return _F
							end
							return by.Fire("TeleportToWaypoint", cn)
						end
						function by.CloseCustomization()
							by.Fire("OpenCharacterCustomization", "Close")
							by.Fire("CustomizationRestoreAck", _T)
						end
						function by.CloseDialog()
							return by.Fire("DialogEvent", "Close")
						end
						function by.SendChat(cn)
							if type(cn) ~= "string" or #cn == 0 then
								return _F
							end
							local co = _F
							if b7 then
								local cq = _pc(function()
									local cr = bQ(b7, "TextChannels", _F)
									local cs = cr and bQ(cr, "RBXGeneral", _F)
									if cs and type(cs.SendAsync) == "function" then
										cs:SendAsync(cn)
										co = _T
									end
								end)
								if cq and co then
									return _T
								end
							end
							if be then
								local cq = bQ(be, "DefaultChatSystemChatEvents", _F)
								local cr = cq and bQ(cq, "SayMessageRequest", _F)
								if cr and bS(cr, "RemoteEvent") then
									local ok = _pc(cr.FireServer, cr, cn, "All")
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						function by.HookLocalChatted(cn)
							if type(cn) ~= "function" or not bo then
								return nil
							end
							local co = nil
							local cq = _pc(function()
								co = bo.Chatted
							end)
							if not cq or not co then
								return nil
							end
							local cr, cs = _pc(function()
								if type(co.Connect) == "function" or _tf(co) == "RBXScriptSignal" then
									return co:Connect(function(ct, cu)
										bH("LocalPlayerChatted", cn, ct, cu)
									end)
								end
								return nil
							end)
							if cr and cs then
								return bK("LocalPlayerChatted", cs)
							end
							return nil
						end
						function by.GetHistory()
							return S.Remotes.History
						end
						function by.ClearHistory()
							table.clear(S.Remotes.History)
						end
						function by.WatchFolder()
							bL("RemotesFolderWatch")
							if not be then
								return
							end
							local cn = bQ(be, "Remotes", _F) or be
							local co, cq = _pc(function()
								return cn.DescendantAdded:Connect(function(cr)
									if cl(cr) then
										S.Remotes.Discovered[cr.Name] = cr
										S.Remotes.Cache[cr.Name] = cr
									end
								end)
							end)
							if co and cq then
								bK("RemotesFolderWatch", cq)
							end
						end
						by.ScanRemotes()
						by.WatchFolder()
					end
					do
						S.Hooks.Originals = S.Hooks.Originals or {}
						S.Hooks.Installed = S.Hooks.Installed or {}
						S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
						S.Hooks.DisabledHazards = S.Hooks.DisabledHazards or {}
						S.Hooks.WeaponStatsCache = S.Hooks.WeaponStatsCache or {}
						S.Hooks.WeaponOrigStats = S.Hooks.WeaponOrigStats or {}
						S.Hooks.DashTablesCache = S.Hooks.DashTablesCache or {}
						S.Hooks.DashOrigStats = S.Hooks.DashOrigStats or {}
						S.Hooks.Logs = S.Hooks.Logs or {}
						S.Hooks.LastGCScanAt = S.Hooks.LastGCScanAt or 0
						S.Hooks.BlockedKicks = S.Hooks.BlockedKicks or 0
						local function cj(cl, cm)
							_tin(S.Hooks.Logs, { time = bF(), tag = _ts(cl), detail = _ts(cm or "") })
							if #S.Hooks.Logs > 200 then
								_trm(S.Hooks.Logs, 1)
							end
						end
						function bz.GetLogs()
							return S.Hooks.Logs
						end
						function bz.DisableSignalConnections(cl, cm)
							if not cl or type(bC.getconnections) ~= "function" then
								return 0
							end
							local ok, cn = _pc(bC.getconnections, cl)
							if not ok or type(cn) ~= "table" then
								return 0
							end
							local co = S.Hooks.DisabledConnections[cm or "default"]
							if not co then
								co = {}
								S.Hooks.DisabledConnections[cm or "default"] = co
							end
							local cq = 0
							for _, cr in _ip(cn) do
								if cr then
									local cs = _F
									_pc(function()
										if type(cr.Disable) == "function" then
											cr:Disable()
											cs = _T
										elseif type(cr.Disconnect) == "function" then
											cr:Disconnect()
											cs = _T
										end
									end)
									if cs then
										_tin(co, cr)
										cq = cq + 1
									end
								end
							end
							return cq
						end
						function bz.EnableSignalBucket(cl)
							local cm = S.Hooks.DisabledConnections[cl or "default"]
							if type(cm) ~= "table" then
								return 0
							end
							local cn = 0
							for _, co in _ip(cm) do
								_pc(function()
									if type(co.Enable) == "function" then
										co:Enable()
										cn = cn + 1
									end
								end)
							end
							table.clear(cm)
							return cn
						end
						function bz.SuppressScriptContextErrors()
							if not bI("HookErrSuppress", _T) then
								return _F
							end
							local cl = 0
							if b3 then
								local cm = nil
								_pc(function()
									cm = b3.Error
								end)
								if cm then
									cl = cl + bz.DisableSignalConnections(cm, "ScriptContextError")
								end
							end
							if b4 and not S.Hooks.Installed.LogServiceFilter then
								S.Hooks.Installed.LogServiceFilter = _T
								local cm, cn = _pc(function()
									return b4.MessageOut:Connect(function(co, cq)
										if cq == Enum.MessageType.MessageError then
											if
												type(co) == "string"
												and co:find("KatalystHub", 1, _T)
												and not co:find("zero script stopped", 1, _T)
											then
												cj("ScriptError", co)
											end
										end
									end)
								end)
								if cm and cn then
									bK("LogServiceErrWatch", cn)
								end
							end
							if not S.Hooks.Installed.ErrCharHook and bo then
								S.Hooks.Installed.ErrCharHook = _T
								local cm, cn = _pc(function()
									return bo.CharacterAdded:Connect(function()
										_tkw(0.45)
										if S.Unloaded then
											return
										end
										if b3 and bI("HookErrSuppress", _T) then
											local co = nil
											_pc(function()
												co = b3.Error
											end)
											if co then
												bz.DisableSignalConnections(co, "ScriptContextError")
											end
										end
									end)
								end)
								if cm and cn then
									bK("ErrSuppressCharAdded", cn)
								end
							end
							return cl > 0
						end
						function bz.SuppressPartHazardSignals(cl)
							if _tf(cl) ~= "Instance" then
								return _F
							end
							if S.Hooks.DisabledHazards[cl] then
								return _T
							end
							local cm = { conns = {}, transmitters = {} }
							if type(bC.getconnections) == "function" then
								local cn, co = _pc(function()
									return bC.getconnections(cl.Touched)
								end)
								if cn and type(co) == "table" then
									for _, cq in _ip(co) do
										_pc(function()
											if type(cq.Disable) == "function" then
												cq:Disable()
												_tin(cm.conns, cq)
											end
										end)
									end
								end
							end
							for _, cn in _ip(cl:GetChildren()) do
								if bS(cn, "TouchTransmitter") then
									_tin(cm.transmitters, cn)
									_pc(function()
										cn.Parent = nil
									end)
								end
							end
							S.Hooks.DisabledHazards[cl] = cm
							return _T
						end
						function bz.RestoreAllHazardSignals()
							for cl, cm in _pr(S.Hooks.DisabledHazards) do
								if type(cm) == "table" then
									for _, cn in _ip(cm.conns or {}) do
										_pc(function()
											if type(cn.Enable) == "function" then
												cn:Enable()
											end
										end)
									end
									if cl and cl.Parent then
										for _, tx in _ip(cm.transmitters or {}) do
											_pc(function()
												tx.Parent = cl
											end)
										end
									end
								end
								S.Hooks.DisabledHazards[cl] = nil
							end
						end
						local cl = {
							"Spread",
							"MaxSpread",
							"MinSpread",
							"Recoil",
							"CameraRecoil",
							"Kickback",
							"FireRate",
							"Cooldown",
							"SwingCooldown",
							"AttackCooldown",
							"ReloadTime",
							"Damage",
							"Range",
							"DashCooldown",
							"DashCD",
						}
						local function cm(cn)
							if type(cn) ~= "table" then
								return _F
							end
							if _rg(cn, "Spread") ~= nil or _rg(cn, "Recoil") ~= nil or _rg(cn, "FireRate") ~= nil then
								return _T
							end
							if _rg(cn, "SwingCooldown") ~= nil or _rg(cn, "AttackCooldown") ~= nil then
								return _T
							end
							if _rg(cn, "Cooldown") ~= nil and (_rg(cn, "Damage") ~= nil or _rg(cn, "Range") ~= nil) then
								return _T
							end
							return _F
						end
						local function cn(co)
							if type(co) ~= "table" then
								return _F
							end
							if _rg(co, "DashCooldown") ~= nil or _rg(co, "DashCD") ~= nil then
								return _T
							end
							if _rg(co, "Dash") ~= nil and _rg(co, "Cooldown") ~= nil then
								return _T
							end
							return _F
						end
						function bz.ScanCombatGC(co)
							if type(bC.getgc) ~= "function" then
								return 0
							end
							local cq = bF()
							if not co and (cq - (S.Hooks.LastGCScanAt or 0)) < 2.5 then
								return #S.Hooks.WeaponStatsCache
							end
							S.Hooks.LastGCScanAt = cq
							local ok, cr = _pc(bC.getgc, _T)
							if not ok or type(cr) ~= "table" then
								return 0
							end
							local cs = {}
							for _, ct in _ip(S.Hooks.WeaponStatsCache) do
								cs[ct] = _T
							end
							local ct = {}
							for _, cu in _ip(S.Hooks.DashTablesCache) do
								ct[cu] = _T
							end
							for _, cu in _ip(cr) do
								if type(cu) == "table" then
									if not cs[cu] then
										local cv, cw = _pc(cm, cu)
										if cv and cw then
											cs[cu] = _T
											_tin(S.Hooks.WeaponStatsCache, cu)
											local cx = {}
											for _, k in _ip(cl) do
												local v = _rg(cu, k)
												if type(v) == "number" then
													cx[k] = v
												end
											end
											S.Hooks.WeaponOrigStats[cu] = cx
										end
									end
									if not ct[cu] then
										local cv, cw = _pc(cn, cu)
										if cv and cw then
											ct[cu] = _T
											_tin(S.Hooks.DashTablesCache, cu)
											local cx = {}
											for _, k in _ip({ "DashCooldown", "DashCD", "Cooldown" }) do
												local v = _rg(cu, k)
												if type(v) == "number" then
													cx[k] = v
												end
											end
											S.Hooks.DashOrigStats[cu] = cx
										end
									end
								end
							end
							return #S.Hooks.WeaponStatsCache
						end
						function bz.ApplyNoDashCooldown(co)
							a_.NoDashCD = co == _T
							local cq = bV(bo)
							if cq then
								bU(cq, "NoDashCD", co == _T)
								if co then
									local cd = bQ(cq, "DashCooldown", _F)
									if cd then
										_pc(cd.Destroy, cd)
									end
								end
							end
							if co and bI("HookGCWeaponPatch", _T) then
								bz.ScanCombatGC(_F)
							end
							for _, cr in _ip(S.Hooks.DashTablesCache) do
								local cs = S.Hooks.DashOrigStats[cr]
								if type(cr) == "table" and type(cs) == "table" then
									for k, ct in _pr(cs) do
										_pc(function()
											_rs(cr, k, co and 0 or ct)
										end)
									end
								end
							end
						end
						function bz.RestoreGCWeaponStats()
							for co, cq in _pr(S.Hooks.WeaponOrigStats) do
								if type(co) == "table" and type(cq) == "table" then
									for k, v in _pr(cq) do
										_pc(function()
											_rs(co, k, v)
										end)
									end
								end
							end
							for co, cq in _pr(S.Hooks.DashOrigStats) do
								if type(co) == "table" and type(cq) == "table" then
									for k, v in _pr(cq) do
										_pc(function()
											_rs(co, k, v)
										end)
									end
								end
							end
						end
						function bz.InstallNamecallHook()
							if S.Hooks.Installed.Namecall then
								return _T
							end
							if type(bC.hookmetamethod) ~= "function" or type(bC.getnamecallmethod) ~= "function" then
								return _F
							end
							local co = bC.checkcaller
							local cq = bC.getnamecallmethod
							local cr = bC.newcclosure
							local cs
							local ct, cu = _pc(
								bC.hookmetamethod,
								game,
								"__namecall",
								cr(function(self, ...)
									local cv = _ts(cq() or "")
									local cw = _slw(cv)
									local cx = co()
									if not cx and self == bo and cw == "kick" then
										if bI("AntiKick", _F) then
											S.Hooks.BlockedKicks = (S.Hooks.BlockedKicks or 0) + 1
											cj("AntiKick", "Blocked LocalPlayer:Kick #" .. _ts(S.Hooks.BlockedKicks))
											bG("Anti Kick", "Blocked a client-side kick", 3, "Info")
											return nil
										end
									end
									if (cw == "fireserver" or cw == "invokeserver") and _tf(self) == "Instance" then
										if S.Remotes.LogEnabled then
											local cy = _sl("#", ...)
											_tin(
												S.Remotes.History,
												{
													time = bF(),
													direction = cx and "HOOK_SELF" or "HOOK_GAME",
													name = self.Name,
													fullName = self:GetFullName(),
													argCount = cy,
												}
											)
											if #S.Remotes.History > 200 then
												_trm(S.Remotes.History, 1)
											end
										end
										if
											not cx
											and bI("CombatSilentAim", _F)
											and bA
											and type(bA.ShouldRedirectRemote) == "function"
										then
											if bA.ShouldRedirectRemote(self) then
												local cy, cz = bA.GetSilentTargetPos()
												if cy then
													local cA = table.pack(...)
													local cB = bA.RewriteTrajectoryArgs(cA, cy, cz)
													if cB then
														return cs(self, table.unpack(cA, 1, cA.n))
													end
												end
											end
										end
									end
									if not cx and self == workspace and cw == "raycast" then
										if
											bI("CombatSilentAim", _F)
											and bA
											and type(bA.GetSilentTargetPos) == "function"
										then
											local cy = bA.GetSilentTargetPos()
											local cz = _sl(1, ...)
											local cA = _sl(2, ...)
											local cB = _sl(3, ...)
											if cy and _tf(cz) == "Vector3" and _tf(cA) == "Vector3" then
												local cC = cy - cz
												if cC.Magnitude > 0.001 then
													local cD = _mx(cA.Magnitude, cC.Magnitude + 4)
													return cs(self, cz, cC.Unit * cD, cB)
												end
											end
										end
									end
									return cs(self, ...)
								end)
							)
							if ct and type(cu) == "function" then
								cs = cu
								S.Hooks.Originals.__namecall = cu
								S.Hooks.Installed.Namecall = _T
								cj("Namecall", "Installed __namecall hook")
								return _T
							end
							return _F
						end
						function bz.InstallIndexHooks()
							if S.Hooks.Installed.NewIndex then
								return _T
							end
							if type(bC.hookmetamethod) ~= "function" then
								return _F
							end
							local co = bC.checkcaller
							local cq = bC.newcclosure
							local cr
							local cs, ct = _pc(
								bC.hookmetamethod,
								game,
								"__newindex",
								cq(function(self, cu, cv)
									if not co() and _tf(self) == "Instance" then
										local cw = workspace and workspace.CurrentCamera
										if cw and self == cw and cu == "FieldOfView" and bI("CombatCustomFOV", _F) then
											local cx = _tn(bI("CombatFOVValue", 70)) or 70
											return cr(self, cu, cx)
										end
										if
											workspace
											and self == workspace
											and cu == "FallenPartsDestroyHeight"
											and bI("AntiVoid", _F)
										then
											return cr(self, cu, -1e9)
										end
										if cu == "WalkSpeed" and (bI("QDNoSlow", _F) or bI("NoStun", _F)) then
											local cx = bV(bo)
											if cx and self:IsDescendantOf(cx) and type(cv) == "number" and cv < 16 then
												return cr(self, cu, 16)
											end
										end
									end
									return cr(self, cu, cv)
								end)
							)
							if cs and type(ct) == "function" then
								cr = ct
								S.Hooks.Originals.__newindex = ct
								S.Hooks.Installed.NewIndex = _T
								cj("NewIndex", "Installed __newindex hook")
								return _T
							end
							return _F
						end
						function bz.HookFunctionSafe(co, cq, cr)
							if type(co) ~= "function" or type(cq) ~= "function" then
								return _F
							end
							if type(bC.hookfunction) ~= "function" then
								return _F
							end
							if cr and S.Hooks.Installed[cr] then
								return _T
							end
							local cs
							local ct = bC.newcclosure(cq(function(...)
								return cs(...)
							end))
							local ok, cu = _pc(bC.hookfunction, co, ct)
							if ok and type(cu) == "function" then
								cs = cu
								if cr then
									S.Hooks.Originals[cr] = { target = co, orig = cu }
									S.Hooks.Installed[cr] = _T
								end
								return _T
							end
							return _F
						end
						function bz.HookRequireWeaponPatches()
							if S.Hooks.Installed.RequireHook then
								return _T
							end
							local co = _rg(_G, "require")
							if type(co) ~= "function" or type(bC.hookfunction) ~= "function" then
								return _F
							end
							return bz.HookFunctionSafe(co, function(cq)
								return function(cr, ...)
									local cs = cq(cr, ...)
									if _tf(cr) == "Instance" and type(cs) == "table" then
										local ct = _slw(cr.Name)
										if
											ct:find("weapon")
											or ct:find("combat")
											or ct:find("dash")
											or ct:find("skill")
											or ct:find("sword")
											or ct:find("ability")
										then
											if cm(cs) then
												if not S.Hooks.WeaponOrigStats[cs] then
													local cu = {}
													for _, k in _ip(cl) do
														local v = _rg(cs, k)
														if type(v) == "number" then
															cu[k] = v
														end
													end
													S.Hooks.WeaponOrigStats[cs] = cu
													_tin(S.Hooks.WeaponStatsCache, cs)
												end
												if bA and type(bA.ApplyTableWeaponMods) == "function" then
													_pc(bA.ApplyTableWeaponMods, cs)
												end
											end
										end
									end
									return cs
								end
							end, "RequireHook")
						end
						function bz.RestoreAllHooks()
							bz.RestoreGCWeaponStats()
							bz.RestoreAllHazardSignals()
							bz.EnableSignalBucket("ScriptContextError")
							if type(bC.restorefunction) == "function" then
								for _, co in _pr(S.Hooks.Originals) do
									if type(co) == "table" and type(co.target) == "function" then
										_pc(bC.restorefunction, co.target)
									end
								end
							end
							if type(bC.hookmetamethod) == "function" then
								if type(S.Hooks.Originals.__namecall) == "function" then
									_pc(bC.hookmetamethod, game, "__namecall", S.Hooks.Originals.__namecall)
								end
								if type(S.Hooks.Originals.__newindex) == "function" then
									_pc(bC.hookmetamethod, game, "__newindex", S.Hooks.Originals.__newindex)
								end
							end
							table.clear(S.Hooks.Installed)
							cj("Restore", "Restored all active hooks and GC patches")
						end
						function bz.EnsureBaseHooks()
							bz.SuppressScriptContextErrors()
							bz.InstallNamecallHook()
							bz.InstallIndexHooks()
							bz.HookRequireWeaponPatches()
						end
					end
					do
						S.Combat.LockedTarget = nil
						S.Combat.CurrentTarget = nil
						S.Combat.LastShotAt = 0
						S.Combat.LastParryAt = 0
						S.Combat.LastBeamAt = 0
						S.Combat.LastReachAt = 0
						S.Combat.LastSuperRunAt = 0
						S.Combat.SavedFov = nil
						S.Combat.FovCircle = nil
						S.Combat.TargetDot = nil
						S.Combat.TargetLine = nil
						S.Combat.OrigToolProps = {}
						S.Combat.ModifiedToolParts = {}
						S.Combat.ExpandedHitboxes = {}
						S.Combat.ParryAnimSeenAt = {}
						bA.KNOWN_WEAPONS = {
							"Auto (Equipped)",
							"Sword",
							"Katana",
							"Dagger",
							"Greatsword",
							"Spear",
							"Scythe",
							"Axe",
							"Hammer",
							"Staff",
							"Fists",
						}
						local cj = {
							"rability",
							"beam",
							"m1",
							"m2",
							"weapon",
							"combat",
							"fire",
							"shoot",
							"projectile",
							"hit",
							"attack",
						}
						local function cl()
							if not workspace then
								return nil
							end
							local ok, cm = _pc(function()
								return workspace.CurrentCamera
							end)
							if ok then
								return cm
							end
							return nil
						end
						local function cm(cn, co)
							if not cn then
								return nil
							end
							if co == "Head" then
								return bQ(cn, "Head", _F) or bX(cn)
							elseif co == "UpperTorso" then
								return bQ(cn, "UpperTorso", _F) or bQ(cn, "Torso", _F) or bX(cn)
							elseif co == "Nearest" then
								local cq = cl()
								local cr = nil
								local cs = math.huge
								if cq then
									local ct, cu = _pc(cn.GetChildren, cn)
									if ct and type(cu) == "table" then
										for _, cv in _ip(cu) do
											if bS(cv, "BasePart") then
												local d = (cv.Position - cq.CFrame.Position).Magnitude
												if d < cs then
													cs = d
													cr = cv
												end
											end
										end
									end
								end
								return cr or bX(cn)
							end
							return bX(cn)
						end
						local function cn(co)
							if co == nil then
								return _F
							end
							local cq = _F
							_pc(function()
								cq = co.Parent ~= nil
							end)
							if not cq then
								return _F
							end
							local cr = bW(co)
							local cs = bX(co)
							if not cr or not cs then
								return _F
							end
							local hp = 0
							_pc(function()
								hp = cr.Health
							end)
							return type(hp) == "number" and hp > 0
						end
						local function co(cq)
							if not cq or not bo then
								return _F
							end
							local cr, cs = nil, nil
							_pc(function()
								cr = bo.Team
								cs = cq.Team
							end)
							return cr ~= nil and cs ~= nil and cr == cs
						end
						local function cq(cr)
							local cs = cl()
							if not cs or _tf(cr) ~= "Vector3" then
								return nil, _F
							end
							local ok, ct, cu = _pc(cs.WorldToViewportPoint, cs, cr)
							if not ok or _tf(ct) ~= "Vector3" then
								return nil, _F
							end
							return _v2(ct.X, ct.Y), (cu == _T) and ct.Z > 0
						end
						local function cr()
							if bj and type(bj.GetMouseLocation) == "function" then
								local ok, cs = _pc(bj.GetMouseLocation, bj)
								if ok and _tf(cs) == "Vector2" then
									return cs
								end
							end
							local cs = cl()
							if cs then
								return cs.ViewportSize * 0.5
							end
							return _v2(640, 360)
						end
						local function cs(ct, cu, cv)
							if not workspace or not cv then
								return _T
							end
							local cw = bV(bo)
							local cx = _RP.new()
							cx.FilterType = Enum.RaycastFilterType.Exclude
							local cy = {}
							if cw then
								_tin(cy, cw)
							end
							cx.FilterDescendantsInstances = cy
							local cz = cv.Position - ct
							if cz.Magnitude < 0.05 then
								return _T
							end
							local cA, cB = _pc(workspace.Raycast, workspace, ct, cz, cx)
							if not cA or not cB then
								return _T
							end
							if cB.Instance and cu and cB.Instance:IsDescendantOf(cu) then
								return _T
							end
							return _F
						end
						function bA.CollectVeilMobs()
							local ct = {}
							local cu = {}
							local cv = bV(bo)
							if type(a6.collectMobs) == "function" then
								local cw, cx = _pc(a6.collectMobs)
								if cw and type(cx) == "table" then
									for _, cy in _ip(cx) do
										if cy ~= cv and not cu[cy] and cn(cy) then
											cu[cy] = _T
											_tin(ct, cy)
										end
									end
									return ct
								end
							end
							local cw = {
								bQ(workspace, "Mobs", _F),
								bQ(workspace, "Live", _F),
								bQ(workspace, "Enemies", _F),
								workspace,
							}
							for _, cx in _ip(cw) do
								if cx then
									local cy, cz = _pc(cx.GetChildren, cx)
									if cy and type(cz) == "table" then
										for _, cA in _ip(cz) do
											if bS(cA, "Model") and cA ~= cv and not cu[cA] then
												local cB = bd and bd:GetPlayerFromCharacter(cA) ~= nil
												if
													not cB
													and bT(cA, "Friendly") ~= _T
													and cA.Name ~= "Training Dummy"
												then
													if cn(cA) then
														cu[cA] = _T
														_tin(ct, cA)
													end
												end
											end
										end
									end
								end
							end
							return ct
						end
						function bA.GetTargetCandidates()
							local ct = {}
							local cu = bV(bo)
							local cv = _ts(bI("CombatTargetMode", "Mobs"))
							local cw = bI("CombatTeamCheck", _T)
							if cv == "Players" or cv == "All" then
								if bd then
									for _, cx in _ip(bd:GetPlayers()) do
										if cx ~= bo then
											local cy = bV(cx)
											if cy and cy ~= cu and (not cw or not co(cx)) then
												if cn(cy) then
													_tin(ct, { model = cy, player = cx, isPlayer = _T })
												end
											end
										end
									end
								end
							end
							if cv == "Mobs" or cv == "All" then
								for _, cx in _ip(bA.CollectVeilMobs()) do
									_tin(ct, { model = cx, player = nil, isPlayer = _F })
								end
							end
							return ct
						end
						function bA.PredictTargetPosition(ct, cu)
							if not ct or not bS(ct, "BasePart") then
								return nil
							end
							local cv = ct.Position
							if not bI("CombatAimPredict", _T) then
								return cv
							end
							local cw = _V3.zero
							_pc(function()
								cw = ct.AssemblyLinearVelocity
							end)
							local cx = _mx(_tn(bI("CombatProjectileSpeed", 450)) or 450, 40)
							local cy = _tf(cu) == "Vector3" and (cv - cu).Magnitude or 0
							local cz = (cy / cx) + (bC.GetPingSeconds() * 0.5)
							return cv + cw * _mc(cz, 0, 0.75)
						end
						function bA.GetBestTarget(ct)
							local cu = cl()
							local cv = bX()
							if not cu then
								return nil
							end
							local cw = cu.CFrame.Position
							local cx = cr()
							local cy = _tn(bI("CombatFOVRadius", 160)) or 160
							local cz = _tn(bI("CombatMaxRange", 1200)) or 1200
							local cA = _ts(bI("CombatAimPart", "HumanoidRootPart"))
							local cB = bI("CombatWallCheck", _F)
							local cC = bI("CombatTargetLock", _F)
							if cC and S.Combat.LockedTarget and S.Combat.LockedTarget.model then
								local cD = S.Combat.LockedTarget
								if cn(cD.model) then
									local lp = cm(cD.model, cA)
									if lp then
										local cE = cv and (lp.Position - cv.Position).Magnitude
											or (lp.Position - cw).Magnitude
										if cE <= cz and (not cB or cs(cw, cD.model, lp)) then
											local cF, cG = cq(lp.Position)
											if cG and cF then
												local cH = (cF - cx).Magnitude
												if not ct or cH <= (cy * 1.45) then
													return cD.model, lp, cF, cH, cE
												end
											end
										end
									end
								end
								S.Combat.LockedTarget = nil
							end
							local cD, cE, cF, cG, cH = nil, nil, nil, math.huge, math.huge
							for _, cI in _ip(bA.GetTargetCandidates()) do
								local cJ = cm(cI.model, cA)
								if cJ then
									local cK = cv and (cJ.Position - cv.Position).Magnitude
										or (cJ.Position - cw).Magnitude
									if cK <= cz then
										local cL, cM = cq(cJ.Position)
										if cM and cL then
											local cN = (cL - cx).Magnitude
											if (not ct or cN <= cy) and cN < cG then
												if not cB or cs(cw, cI.model, cJ) then
													cD = cI
													cE = cJ
													cF = cL
													cG = cN
													cH = cK
												end
											end
										end
									end
								end
							end
							if cD and cC then
								S.Combat.LockedTarget = cD
							end
							if cD then
								return cD.model, cE, cF, cG, cH
							end
							return nil
						end
						function bA.EnsureDrawingObjects()
							local ct = bC.Drawing
							if type(ct) ~= "table" and type(ct) ~= "userdata" then
								return _F
							end
							if not S.Combat.FovCircle then
								local ok, cu = _pc(ct.new, "Circle")
								if ok and cu then
									_pc(function()
										cu.Visible = _F
										cu.Filled = _F
										cu.NumSides = 64
										cu.Thickness = 1.5
										cu.Transparency = 0.85
										cu.Radius = _tn(bI("CombatFOVRadius", 160)) or 160
										cu.Color = bI("CombatFOVColor", _cr(0, 210, 255))
									end)
									S.Combat.FovCircle = cu
								end
							end
							if not S.Combat.TargetDot then
								local ok, cu = _pc(ct.new, "Circle")
								if ok and cu then
									_pc(function()
										cu.Visible = _F
										cu.Filled = _T
										cu.NumSides = 16
										cu.Radius = 4
										cu.Transparency = 0.9
										cu.Color = _cr(255, 85, 85)
									end)
									S.Combat.TargetDot = cu
								end
							end
							if not S.Combat.TargetLine then
								local ok, cu = _pc(ct.new, "Line")
								if ok and cu then
									_pc(function()
										cu.Visible = _F
										cu.Thickness = 1.2
										cu.Transparency = 0.7
										cu.Color = _cr(255, 85, 85)
									end)
									S.Combat.TargetLine = cu
								end
							end
							return S.Combat.FovCircle ~= nil
						end
						function bA.DestroyDrawingObjects()
							for _, ct in _ip({ "FovCircle", "TargetDot", "TargetLine" }) do
								local cu = S.Combat[ct]
								if cu then
									_pc(function()
										cu.Visible = _F
									end)
									_pc(function()
										cu:Remove()
									end)
									S.Combat[ct] = nil
								end
							end
						end
						local function ct()
							local cu = _ts(bI("CombatAimKey", "RightMouse"))
							if cu == "Always" then
								return _T
							end
							if not bj then
								return _F
							end
							if cu == "RightMouse" then
								local ok, cv = _pc(bj.IsMouseButtonPressed, bj, Enum.UserInputType.MouseButton2)
								return ok and cv == _T
							elseif cu == "KeyE" then
								local ok, cv = _pc(bj.IsKeyDown, bj, Enum.KeyCode.E)
								return ok and cv == _T
							elseif cu == "KeyQ" then
								local ok, cv = _pc(bj.IsKeyDown, bj, Enum.KeyCode.Q)
								return ok and cv == _T
							end
							return _F
						end
						function bA.UpdateFovAndAimRender(dt)
							if S.Unloaded then
								return
							end
							local cu = cl()
							if not cu then
								return
							end
							if bI("CombatCustomFOV", _F) then
								local cv = _tn(bI("CombatFOVValue", 70)) or 70
								if S.Combat.SavedFov == nil then
									S.Combat.SavedFov = cu.FieldOfView
								end
								if _ma(cu.FieldOfView - cv) > 0.05 then
									cu.FieldOfView = cv
								end
							elseif S.Combat.SavedFov ~= nil then
								_pc(function()
									cu.FieldOfView = S.Combat.SavedFov
								end)
								S.Combat.SavedFov = nil
							end
							local cv = bI("CombatShowFOV", _F)
							local cw = bI("CombatAimAssist", _F)
							local cx = bI("CombatSilentAim", _F)
							local cy = cr()
							local cz = _tn(bI("CombatFOVRadius", 160)) or 160
							local cA = bI("CombatFOVColor", _cr(0, 210, 255))
							local cB, cC, cD = nil, nil, nil
							if cv or cw or cx then
								cB, cC, cD = bA.GetBestTarget(_T)
							end
							S.Combat.CurrentTarget = cB
							if cv or cC then
								if bA.EnsureDrawingObjects() then
									if S.Combat.FovCircle then
										_pc(function()
											S.Combat.FovCircle.Visible = cv and not S.Unloaded
											S.Combat.FovCircle.Position = cy
											S.Combat.FovCircle.Radius = cz
											if _tf(cA) == "Color3" then
												S.Combat.FovCircle.Color = cA
											end
										end)
									end
									local cE = (cw or cx) and cC ~= nil and cD ~= nil
									if S.Combat.TargetDot then
										_pc(function()
											S.Combat.TargetDot.Visible = cE
											if cE and cD then
												S.Combat.TargetDot.Position = cD
											end
										end)
									end
									if S.Combat.TargetLine then
										_pc(function()
											S.Combat.TargetLine.Visible = cE and bI("CombatShowSnapline", _F)
											if cE and cD then
												S.Combat.TargetLine.From = cy
												S.Combat.TargetLine.To = cD
											end
										end)
									end
								end
							elseif S.Combat.FovCircle or S.Combat.TargetDot or S.Combat.TargetLine then
								_pc(function()
									if S.Combat.FovCircle then
										S.Combat.FovCircle.Visible = _F
									end
									if S.Combat.TargetDot then
										S.Combat.TargetDot.Visible = _F
									end
									if S.Combat.TargetLine then
										S.Combat.TargetLine.Visible = _F
									end
								end)
							end
							if cw and cC and ct() then
								local cE = bA.PredictTargetPosition(cC, cu.CFrame.Position)
								if cE then
									local cF = _CF.lookAt(cu.CFrame.Position, cE)
									local cG = _mc(_tn(bI("CombatAimSmooth", 0.35)) or 0.35, 0.02, 1.0)
									local cH = _mc(cG * _mx((dt or 0.016) * 60, 0.5), 0.02, 1.0)
									cu.CFrame = cu.CFrame:Lerp(cF, cH)
								end
							end
						end
						function bA.ShouldRedirectRemote(cu)
							if _tf(cu) ~= "Instance" then
								return _F
							end
							local cv = _slw(cu.Name)
							for _, cw in _ip(cj) do
								if cv:find(cw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bA.GetSilentTargetPos()
							local cu = _tn(bI("CombatSilentHitChance", 100)) or 100
							if cu < 100 and math.random(1, 100) > cu then
								return nil, nil
							end
							local cv = cl()
							local cw = cv and cv.CFrame.Position or nil
							local cx, cy = bA.GetBestTarget(_T)
							if not cx or not cy then
								return nil, nil
							end
							local cz = bA.PredictTargetPosition(cy, cw)
							return cz, cy
						end
						function bA.RewriteTrajectoryArgs(cu, cv, cw)
							if type(cu) ~= "table" or _tf(cv) ~= "Vector3" then
								return _F
							end
							local cx = _F
							local cy = cl()
							local cz = cy and cy.CFrame.Position or cv
							for i = 1, cu.n do
								local v = cu[i]
								local tv = _tf(v)
								if tv == "Vector3" then
									if v.Magnitude <= 1.05 and cy then
										local cA = cv - cz
										if cA.Magnitude > 0.001 then
											cu[i] = cA.Unit
											cx = _T
										end
									else
										cu[i] = cv
										cx = _T
									end
								elseif tv == "CFrame" then
									cu[i] = _CF.lookAt(v.Position, cv)
									cx = _T
								elseif tv == "table" then
									for k, cA in _pr(v) do
										local lk = _slw(_ts(k))
										if
											_tf(cA) == "Vector3"
											and (
												lk:find("hit")
												or lk:find("pos")
												or lk:find("aim")
												or lk:find("target")
											)
										then
											v[k] = cv
											cx = _T
										elseif
											_tf(cA) == "CFrame" and (lk:find("hit") or lk:find("cf") or lk:find("aim"))
										then
											v[k] = _CF.lookAt(cA.Position, cv)
											cx = _T
										elseif
											_tf(cA) == "Instance"
											and cw
											and (lk:find("part") or lk:find("target"))
										then
											v[k] = cw
											cx = _T
										end
									end
								end
							end
							return cx
						end
						bA.GetMouseAnchor2D = cr
					end
					do
						local cj = {
							"swing",
							"slash",
							"light",
							"heavy",
							"attack",
							"strike",
							"thrust",
							"lunge",
							"combo",
							"uppercut",
							"slam",
							"cleave",
							"m1",
							"m2",
							"skill",
							"katana",
							"sword",
							"dagger",
							"axe",
							"hammer",
							"scythe",
							"spear",
							"fist",
							"goblin",
							"boss",
						}
						function bA.ApplyTableWeaponMods(cl)
							if type(cl) ~= "table" then
								return _F
							end
							local cm = S.Hooks.WeaponOrigStats[cl]
							if not cm then
								return _F
							end
							local cn = bI("CombatNoSpread", _F)
							local co = bI("CombatNoRecoil", _F)
							local cq = bI("CombatRapidFire", _F)
							local cr = _mx(_tn(bI("CombatRapidDelay", 0.06)) or 0.06, 0.01)
							for _, k in _ip({ "Spread", "MaxSpread", "MinSpread" }) do
								if cm[k] ~= nil then
									_rs(cl, k, cn and 0 or cm[k])
								end
							end
							for _, k in _ip({ "Recoil", "CameraRecoil", "Kickback" }) do
								if cm[k] ~= nil then
									_rs(cl, k, co and 0 or cm[k])
								end
							end
							for _, k in _ip({ "Cooldown", "SwingCooldown", "AttackCooldown", "FireRate" }) do
								if cm[k] ~= nil then
									_rs(cl, k, cq and cr or cm[k])
								end
							end
							return _T
						end
						function bA.SyncWeaponAndToolMods()
							local cl = bI("CombatRapidFire", _F)
							local cm = bI("CombatNoRecoil", _F)
							local cn = bI("CombatNoSpread", _F)
							local co = _mx(_tn(bI("CombatRapidDelay", 0.06)) or 0.06, 0.01)
							if (cl or cm or cn) and bI("HookGCWeaponPatch", _T) then
								bz.ScanCombatGC(_F)
							end
							for _, cq in _ip(S.Hooks.WeaponStatsCache) do
								bA.ApplyTableWeaponMods(cq)
							end
							local cq = bV(bo)
							if not cq then
								return
							end
							for _, cr in _ip(cq:GetChildren()) do
								if bS(cr, "Tool") then
									if S.Combat.OrigToolProps[cr] == nil then
										S.Combat.OrigToolProps[cr] = {}
									end
									local cs = bT(cr, "Spread")
									if cn and cs ~= nil then
										if S.Combat.OrigToolProps[cr].Spread == nil then
											S.Combat.OrigToolProps[cr].Spread = cs
										end
										bU(cr, "Spread", 0)
									elseif not cn and S.Combat.OrigToolProps[cr].Spread ~= nil then
										bU(cr, "Spread", S.Combat.OrigToolProps[cr].Spread)
										S.Combat.OrigToolProps[cr].Spread = nil
									end
									local ct = bT(cr, "Recoil")
									if cm and ct ~= nil then
										if S.Combat.OrigToolProps[cr].Recoil == nil then
											S.Combat.OrigToolProps[cr].Recoil = ct
										end
										bU(cr, "Recoil", 0)
									elseif not cm and S.Combat.OrigToolProps[cr].Recoil ~= nil then
										bU(cr, "Recoil", S.Combat.OrigToolProps[cr].Recoil)
										S.Combat.OrigToolProps[cr].Recoil = nil
									end
									for _, cu in _ip(cr:GetDescendants()) do
										if bS(cu, "NumberValue") or bS(cu, "IntValue") then
											local ln = _slw(cu.Name)
											if cn and ln:find("spread") then
												_pc(function()
													cu.Value = 0
												end)
											elseif cm and ln:find("recoil") then
												_pc(function()
													cu.Value = 0
												end)
											elseif
												cl and (ln:find("cooldown") or ln:find("firerate") or ln:find("delay"))
											then
												_pc(function()
													cu.Value = co
												end)
											end
										end
									end
								end
							end
						end
						function bA.EnsureWeaponEquipped()
							local cl = _ts(bI("CombatWeaponPick", "Auto (Equipped)"))
							local cm = bV(bo)
							if not cm then
								return nil
							end
							local cn = bR(cm, "Tool")
							if cl == "Auto (Equipped)" then
								if cn then
									return cn
								end
							elseif cn and _slw(cn.Name):find(_slw(cl), 1, _T) then
								return cn
							end
							local co = bo and bQ(bo, "Backpack", _F)
							local cq = bW(cm)
							if not co or not cq then
								return cn
							end
							for _, cr in _ip(co:GetChildren()) do
								if bS(cr, "Tool") then
									local ln = _slw(cr.Name)
									if cl == "Auto (Equipped)" or ln:find(_slw(cl), 1, _T) then
										_pc(cq.EquipTool, cq, cr)
										return cr
									end
								end
							end
							return cn
						end
						function bA.RestoreAllWeaponParts()
							for cl, cm in _pr(S.Combat.ModifiedToolParts) do
								if cl and cl.Parent and type(cm) == "table" then
									_pc(function()
										cl.Size = cm.Size
									end)
								end
								S.Combat.ModifiedToolParts[cl] = nil
							end
						end
						function bA.RestoreAllHitboxes()
							for cl, cm in _pr(S.Combat.ExpandedHitboxes) do
								if cl and cl.Parent and type(cm) == "table" then
									_pc(function()
										cl.Size = cm.Size
										cl.Transparency = cm.Transparency
										cl.CanCollide = cm.CanCollide
									end)
								end
								S.Combat.ExpandedHitboxes[cl] = nil
							end
						end
						function bA.StepAutoSuperRun(cl)
							if not bI("AutoSuperRun", _F) then
								return
							end
							if (cl - (S.Combat.LastSuperRunAt or 0)) < 0.15 then
								return
							end
							S.Combat.LastSuperRunAt = cl
							local cm = bV(bo)
							if not cm then
								return
							end
							bU(cm, "SuperSprint", _T)
							local cn = bQ(cm, "Values", _F)
							if cn then
								local co = bQ(cn, "SuperSprintActive", _F)
								if co then
									_pc(function()
										if co.Value ~= _T then
											co.Value = _T
										end
									end)
								end
							end
							local co = bQ(cm, "Movement", _F)
							if co then
								local cq = bQ(co, "SuperSprint", _F) or bQ(co, "Sprinting", _F)
								if cq then
									_pc(function()
										cq.Value = _T
									end)
								end
							end
						end
						function bA.StepStatusBypasses()
							local cl = bV(bo)
							if not cl then
								return
							end
							local cm = bW(cl)
							local cn = bI("NoStun", _F)
							local co = bI("QDNoSlow", _F)
							if cn then
								for _, cq in _ip({ "Stunned", "Stun", "Hitstun", "Ragdoll", "Knocked", "ActionLocked" }) do
									if bT(cl, cq) then
										bU(cl, cq, _F)
									end
								end
								for _, cq in _ip({ "Stun", "Stunned", "Hitstun", "Ragdoll" }) do
									local cr = bQ(cl, cq, _F)
									if cr and (bS(cr, "BoolValue") or bS(cr, "ObjectValue")) then
										_pc(function()
											if bS(cr, "BoolValue") then
												cr.Value = _F
											else
												cr:Destroy()
											end
										end)
									end
								end
								if cm then
									_pc(function()
										if cm.PlatformStand and not bI("Fly", _F) then
											cm.PlatformStand = _F
										end
									end)
								end
							end
							if co or cn then
								if bT(cl, "Slowed") then
									bU(cl, "Slowed", _F)
								end
								if cm then
									_pc(function()
										if cm.WalkSpeed > 0 and cm.WalkSpeed < 16 then
											cm.WalkSpeed = 16
										end
									end)
								end
							end
							if bI("JumpFix", _F) and cm then
								_pc(function()
									cm:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
									cm:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
									cm:SetStateEnabled(Enum.HumanoidStateType.Running, _T)
									if cm.JumpPower <= 0 then
										cm.JumpPower = 50
									end
									if cm.JumpHeight <= 0 then
										cm.JumpHeight = 7.2
									end
								end)
							end
						end
						function bA.StepAnimationControls()
							local cl = bV(bo)
							local cm = cl and bW(cl)
							if not cm then
								return
							end
							local cn = bR(cm, "Animator")
							if not cn then
								return
							end
							local co, cq = _pc(cn.GetPlayingAnimationTracks, cn)
							if not co or type(cq) ~= "table" then
								return
							end
							if bI("NoAnims", _F) then
								for _, cr in _ip(cq) do
									_pc(cr.Stop, cr, 0)
								end
								return
							end
							if bI("AnimSpeed", _F) then
								local cr = _mc(_tn(bI("AnimSpeedSlider", 1.5)) or 1.5, 0.1, 200)
								for _, cs in _ip(cq) do
									_pc(function()
										if _ma((cs.Speed or 1) - cr) > 0.05 then
											cs:AdjustSpeed(cr)
										end
									end)
								end
							end
						end
						function bA.IsParryAnimation(cl)
							if type(cl) ~= "string" or #cl == 0 then
								return _F
							end
							local cm = _slw(cl)
							for _, kw in _ip(cj) do
								if cm:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bA.StepAutoParry(cl)
							if not bI("CombatAutoParry", _F) then
								return
							end
							local cm = _mx(_tn(bI("CombatParryDelay", 0.35)) or 0.35, 0.08)
							if (cl - (S.Combat.LastParryAt or 0)) < cm then
								return
							end
							local cn = bX()
							if not cn then
								return
							end
							local co = _tn(bI("CombatParryRange", 18)) or 18
							local cq = _F
							for _, cr in _ip(bA.GetTargetCandidates()) do
								local cs = bX(cr.model)
								if cs and (cs.Position - cn.Position).Magnitude <= co then
									local ct = bW(cr.model)
									local cu = ct and bR(ct, "Animator")
									if cu then
										local cv, cw = _pc(cu.GetPlayingAnimationTracks, cu)
										if cv and type(cw) == "table" then
											for _, cx in _ip(cw) do
												local cy = ""
												_pc(function()
													cy = (cx.Animation and cx.Animation.Name) or cx.Name or ""
												end)
												if bA.IsParryAnimation(cy) then
													cq = _T
													break
												end
											end
										end
									end
								end
								if cq then
									break
								end
							end
							if cq then
								S.Combat.LastParryAt = cl
								if not by.Fire("ParryEvent") and not by.Fire("WeaveEvent") then
									bC.SafeTapKey(Enum.KeyCode.F, 0.05)
								end
							end
						end
						function bA.StepWeaponReach(cl)
							if not bI("CombatWeaponReach", _F) then
								bA.RestoreAllWeaponParts()
								return
							end
							if (cl - (S.Combat.LastReachAt or 0)) < 0.08 then
								return
							end
							S.Combat.LastReachAt = cl
							local cm = bV(bo)
							local cn = cm and bR(cm, "Tool")
							if not cn then
								return
							end
							local co = _tn(bI("CombatReachDist", 16)) or 16
							local cq = bQ(cn, "Handle", _F) or bQ(cn, "Blade", _F)
							if not cq then
								_pc(function()
									cq = cn:FindFirstChildWhichIsA("BasePart", _T)
								end)
							end
							if cq and bS(cq, "BasePart") then
								if not S.Combat.ModifiedToolParts[cq] then
									S.Combat.ModifiedToolParts[cq] = { Size = cq.Size }
								end
								local cr = _vn(_mx(cq.Size.X, 4), _mx(cq.Size.Y, co), _mx(cq.Size.Z, co))
								_pc(function()
									if (cq.Size - cr).Magnitude > 0.1 then
										cq.Size = cr
									end
								end)
								local cs = bX(cm)
								if cs and type(bC.firetouchinterest) == "function" then
									for _, ct in _ip(bA.GetTargetCandidates()) do
										local cu = bX(ct.model)
										if cu and (cu.Position - cs.Position).Magnitude <= co then
											bC.SafeFireTouch(cq, cu)
										end
									end
								end
							end
						end
						function bA.StepExpandedHitboxes()
							if not bI("HitboxExpander", _F) then
								bA.RestoreAllHitboxes()
								return
							end
							local cl = _mc(_tn(bI("HitboxSize", 10)) or 10, 2, 45)
							local cm = _mc(_tn(bI("CombatHitboxTransparency", 0.75)) or 0.75, 0.1, 1.0)
							local sz = _vn(cl, cl, cl)
							local cn = _ts(bI("CombatTargetMode", "Mobs")) ~= "Mobs"
							for _, co in _ip(bA.GetTargetCandidates()) do
								if not co.isPlayer or cn then
									local cq = bX(co.model)
									if cq and bS(cq, "BasePart") then
										if not S.Combat.ExpandedHitboxes[cq] then
											S.Combat.ExpandedHitboxes[cq] = {
												Size = cq.Size,
												Transparency = cq.Transparency,
												CanCollide = cq.CanCollide,
											}
										end
										_pc(function()
											cq.Size = sz
											cq.Transparency = cm
											cq.CanCollide = _F
										end)
									end
								end
							end
						end
						function bA.StepVeilRapidFireAndBeam(cl)
							if bI("CombatRapidFire", _F) then
								local cm = _mx(_tn(bI("CombatRapidDelay", 0.06)) or 0.06, 0.02)
								if (cl - (S.Combat.LastShotAt or 0)) >= cm then
									local cn = _F
									if bj then
										_pc(function()
											cn = bj:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) == _T
										end)
									end
									if cn then
										S.Combat.LastShotAt = cl
										if bI("AutoEquip", _F) then
											bA.EnsureWeaponEquipped()
										end
										if not by.Fire("M1Event") then
											local co = bA.GetMouseAnchor2D()
											bC.SafeMouseClick(co.X, co.Y, 0)
										end
									end
								end
							end
							if bI("AutoBeam", _F) and (cl - (S.Combat.LastBeamAt or 0)) >= 0.45 then
								local cm = bX()
								if cm then
									local cn = bV(bo)
									local co = cn and bR(cn, "Tool")
									local _, cq = bA.GetBestTarget(_F)
									if not cq then
										local cr = math.huge
										for _, cs in _ip(bA.CollectVeilMobs()) do
											local mp = bX(cs)
											if mp then
												local d = (mp.Position - cm.Position).Magnitude
												if d < cr then
													cr = d
													cq = mp
												end
											end
										end
									end
									if cq then
										S.Combat.LastBeamAt = cl
										if not by.FireRAbility(co and co.Name or nil, cq.Position, cm.Position) then
											bC.SafeTapKey(Enum.KeyCode.R, 0.04)
										end
									end
								end
							end
							bA.SyncWeaponAndToolMods()
						end
						function bA.BindToolActivated(cl)
							if not cl or not bS(cl, "Tool") then
								return nil
							end
							local cm = nil
							local cn = _pc(function()
								cm = cl.Activated
							end)
							if not cn or not cm then
								return nil
							end
							local co = "ToolActivated_" .. _ts(cl.Name)
							local cq, cr = _pc(function()
								if type(cm.Connect) == "function" or _tf(cm) == "RBXScriptSignal" then
									return cm:Connect(function()
										if S.Unloaded then
											return
										end
										if bI("AutoBeam", _F) then
											local cs = bX()
											local _, ct = bA.GetBestTarget(_F)
											if cs and ct then
												by.FireRAbility(cl.Name, ct.Position, cs.Position)
											end
										end
									end)
								end
								return nil
							end)
							if cq and cr then
								return bK(co, cr)
							end
							return nil
						end
						function bA.BindCharacterWatchers(cl)
							if not cl then
								return
							end
							bL("CharChildToolWatch")
							bL("CharHumStateWatch")
							local cm = bR(cl, "Tool")
							if cm then
								bA.BindToolActivated(cm)
							end
							local cn, co = _pc(function()
								return cl.ChildAdded:Connect(function(cq)
									if S.Unloaded then
										return
									end
									if bS(cq, "Tool") then
										bA.BindToolActivated(cq)
									end
								end)
							end)
							if cn and co then
								bK("CharChildToolWatch", co)
							end
							local cq = bW(cl)
							if cq then
								local cr = nil
								local cs = _pc(function()
									cr = cq.StateChanged
								end)
								if cs and cr then
									local ct, cu = _pc(function()
										if type(cr.Connect) == "function" or _tf(cr) == "RBXScriptSignal" then
											return cr:Connect(function(_, cv)
												if S.Unloaded then
													return
												end
												if
													bI("NoStun", _F)
													and (
														cv == Enum.HumanoidStateType.Ragdoll
														or cv == Enum.HumanoidStateType.FallingDown
													)
												then
													_pc(cq.ChangeState, cq, Enum.HumanoidStateType.GettingUp)
													_pc(function()
														cq.PlatformStand = _F
													end)
												end
											end)
										end
										return nil
									end)
									if ct and cu then
										bK("CharHumStateWatch", cu)
									end
								end
							end
							if bI("NoDashCD", _F) then
								bz.ApplyNoDashCooldown(_T)
							end
						end
						function bA.StepAll()
							if S.Unloaded then
								return
							end
							local cl = bF()
							bA.StepAutoSuperRun(cl)
							bA.StepStatusBypasses()
							bA.StepAnimationControls()
							bA.StepAutoParry(cl)
							bA.StepWeaponReach(cl)
							bA.StepExpandedHitboxes()
							bA.StepVeilRapidFireAndBeam(cl)
						end
					end
					do
						local cj = bA.KNOWN_WEAPONS
							or {
								"Auto (Equipped)",
								"Sword",
								"Katana",
								"Dagger",
								"Greatsword",
								"Spear",
								"Scythe",
								"Axe",
								"Hammer",
								"Staff",
								"Fists",
							}
						if bq then
							if bN("AutoSuperRun") or bN("NoStun") or bN("NoAnims") or bN("AnimSpeed") then
								local cl = bq:AddGroupbox("Stance, Mobility & Animations", "zap")
								if bN("AutoSuperRun") then
									cl:AddToggle("AutoSuperRun", {
										Text = "Auto Super Run",
										Description = "Maintains Veil SuperSprintActive state automatically",
										Default = a_.AutoSuperRun == _T,
										Callback = function(cm)
											a_.AutoSuperRun = cm == _T
											if not cm then
												local cn = bV(bo)
												if cn then
													bU(cn, "SuperSprint", _F)
													local co = bQ(cn, "Values", _F)
													local cq = co and bQ(co, "SuperSprintActive", _F)
													if cq then
														_pc(function()
															cq.Value = _F
														end)
													end
												end
											end
										end,
									})
								end
								if bN("NoStun") then
									cl:AddToggle("NoStun", {
										Text = "No Stun / Ragdoll",
										Description = "Clears stun, hitstun, and ragdoll character states",
										Default = a_.NoStun == _T,
										Callback = function(cm)
											a_.NoStun = cm == _T
											if cm then
												bz.EnsureBaseHooks()
											end
										end,
									})
								end
								if bN("NoAnims") then
									cl:AddToggle("NoAnims", {
										Text = "No Animations",
										Description = "Stops active character animation tracks",
										Default = a_.NoAnims == _T,
										Callback = function(cm)
											a_.NoAnims = cm == _T
										end,
									})
								end
								if bN("AnimSpeed") then
									cl:AddToggle("AnimSpeed", {
										Text = "Anim Speed",
										Description = "Adjusts playing animation track playback speed",
										Default = a_.AnimSpeed == _T,
										Callback = function(cm)
											a_.AnimSpeed = cm == _T
										end,
									})
								end
								if bN("AnimSpeedSlider") then
									cl:AddSlider("AnimSpeedSlider", {
										Text = "Anim Speed Scale",
										Description = "Playback speed multiplier for animations",
										Default = _tn(a_.AnimSpeedSlider) or 1.5,
										Min = 0.1,
										Max = 20,
										Decimals = 1,
										Callback = function(cm)
											a_.AnimSpeedSlider = _tn(cm) or 1.5
										end,
									})
								end
							end
							if bN("CombatAimAssist") then
								local cl = bq:AddGroupbox("Target Lock & Aim Assist", "crosshair")
								if bN("CombatTargetMode") then
									cl:AddDropdown("CombatTargetMode", {
										Text = "Target Mode",
										Description = "Who target lock and aim assist prioritize",
										Values = { "Mobs", "Players", "All" },
										Default = "Mobs",
										Callback = function(cm)
											if type(cm) == "string" then
												a_.CombatTargetMode = cm
											end
										end,
									})
								end
								if bN("CombatAimPart") then
									cl:AddDropdown("CombatAimPart", {
										Text = "Aim Part",
										Values = { "HumanoidRootPart", "Head", "UpperTorso", "Nearest" },
										Default = "HumanoidRootPart",
										Callback = function(cm)
											if type(cm) == "string" then
												a_.CombatAimPart = cm
											end
										end,
									})
								end
								if bN("CombatAimKey") then
									cl:AddDropdown("CombatAimKey", {
										Text = "Aim Activation",
										Values = { "RightMouse", "Always", "KeyE", "KeyQ" },
										Default = "RightMouse",
										Callback = function(cm)
											if type(cm) == "string" then
												a_.CombatAimKey = cm
											end
										end,
									})
								end
								cl:AddToggle("CombatAimAssist", {
									Text = "Smooth Aim Assist",
									Description = "Smoothly tracks valid targets inside the FOV circle",
									Default = _F,
									Callback = function(cm)
										a_.CombatAimAssist = cm == _T
										if not cm then
											S.Combat.LockedTarget = nil
										end
									end,
								})
								if bN("CombatTargetLock") then
									cl:AddToggle("CombatTargetLock", {
										Text = "Sticky Target Lock",
										Description = "Keeps locking the active target until dead or out of range",
										Default = _F,
										Callback = function(cm)
											a_.CombatTargetLock = cm == _T
											if not cm then
												S.Combat.LockedTarget = nil
											end
										end,
									})
								end
								if bN("CombatAimSmooth") then
									cl:AddSlider("CombatAimSmooth", {
										Text = "Aim Smoothness",
										Default = 0.35,
										Min = 0.05,
										Max = 1.0,
										Decimals = 2,
										Callback = function(cm)
											a_.CombatAimSmooth = _tn(cm) or 0.35
										end,
									})
								end
								if bN("CombatAimPredict") then
									cl:AddToggle("CombatAimPredict", {
										Text = "Velocity Prediction",
										Default = _T,
										Callback = function(cm)
											a_.CombatAimPredict = cm == _T
										end,
									})
								end
								if bN("CombatWallCheck") then
									cl:AddToggle("CombatWallCheck", {
										Text = "Wall Check",
										Default = _F,
										Callback = function(cm)
											a_.CombatWallCheck = cm == _T
										end,
									})
								end
								if bN("CombatTeamCheck") then
									cl:AddToggle("CombatTeamCheck", {
										Text = "Team Check",
										Default = _T,
										Callback = function(cm)
											a_.CombatTeamCheck = cm == _T
										end,
									})
								end
								if bN("CombatMaxRange") then
									cl:AddSlider("CombatMaxRange", {
										Text = "Max Target Range",
										Default = 1200,
										Min = 50,
										Max = 3500,
										Decimals = 0,
										Callback = function(cm)
											a_.CombatMaxRange = _tn(cm) or 1200
										end,
									})
								end
							end
							if bN("CombatShowFOV") then
								local cl = bq:AddGroupbox("FOV & Silent Trajectory", "circle-dot")
								cl:AddToggle("CombatShowFOV", {
									Text = "Show FOV Circle",
									Default = _F,
									Callback = function(cm)
										a_.CombatShowFOV = cm == _T
									end,
								})
								if bN("CombatFOVRadius") then
									cl:AddSlider("CombatFOVRadius", {
										Text = "FOV Radius",
										Default = 160,
										Min = 30,
										Max = 600,
										Decimals = 0,
										Callback = function(cm)
											a_.CombatFOVRadius = _tn(cm) or 160
										end,
									})
								end
								if bN("CombatFOVColor") then
									cl:AddColorPicker("CombatFOVColor", {
										Text = "FOV Color",
										Default = _cr(0, 210, 255),
										Callback = function(cm)
											a_.CombatFOVColor = cm
										end,
									})
								end
								if bN("CombatShowSnapline") then
									cl:AddToggle("CombatShowSnapline", {
										Text = "Target Snapline",
										Default = _F,
										Callback = function(cm)
											a_.CombatShowSnapline = cm == _T
										end,
									})
								end
								if bN("CombatSilentAim") then
									cl:AddToggle("CombatSilentAim", {
										Text = "Silent Trajectory Assist",
										Description = "Redirects R-beam and projectile hits inside FOV via __namecall hook",
										Default = _F,
										Callback = function(cm)
											a_.CombatSilentAim = cm == _T
											if cm then
												bz.EnsureBaseHooks()
											end
										end,
									})
								end
								if bN("CombatSilentHitChance") then
									cl:AddSlider("CombatSilentHitChance", {
										Text = "Silent Hit Chance %",
										Default = 100,
										Min = 10,
										Max = 100,
										Decimals = 0,
										Callback = function(cm)
											a_.CombatSilentHitChance = _tn(cm) or 100
										end,
									})
								end
								if bN("CombatProjectileSpeed") then
									cl:AddSlider("CombatProjectileSpeed", {
										Text = "Projectile Speed",
										Default = 450,
										Min = 80,
										Max = 2000,
										Decimals = 0,
										Callback = function(cm)
											a_.CombatProjectileSpeed = _tn(cm) or 450
										end,
									})
								end
							end
							if bN("CombatRapidFire") then
								local cl = bq:AddGroupbox("Parry, Reach & Weapon Mods", "flame")
								if bN("CombatAutoParry") then
									cl:AddToggle("CombatAutoParry", {
										Text = "Auto Parry / Counter",
										Description = "Reacts to nearby hostile swing animations",
										Default = _F,
										Callback = function(cm)
											a_.CombatAutoParry = cm == _T
										end,
									})
								end
								if bN("CombatParryRange") then
									cl:AddSlider("CombatParryRange", {
										Text = "Parry Range",
										Default = 18,
										Min = 6,
										Max = 40,
										Decimals = 0,
										Callback = function(cm)
											a_.CombatParryRange = _tn(cm) or 18
										end,
									})
								end
								if bN("CombatParryDelay") then
									cl:AddSlider("CombatParryDelay", {
										Text = "Parry Cooldown (s)",
										Default = 0.35,
										Min = 0.10,
										Max = 1.50,
										Decimals = 2,
										Callback = function(cm)
											a_.CombatParryDelay = _tn(cm) or 0.35
										end,
									})
								end
								if bN("CombatWeaponPick") then
									cl:AddDropdown("CombatWeaponPick", {
										Text = "Preferred Weapon",
										Description = "Weapon prioritized by Auto Equip",
										Values = cj,
										Default = "Auto (Equipped)",
										Callback = function(cm)
											if type(cm) == "string" then
												a_.CombatWeaponPick = cm
											end
										end,
									})
								end
								cl:AddToggle("CombatRapidFire", {
									Text = "Rapid Fire / Fast M1",
									Description = "Accelerates M1 attack cadence while holding LMB",
									Default = _F,
									Callback = function(cm)
										a_.CombatRapidFire = cm == _T
										bA.SyncWeaponAndToolMods()
									end,
								})
								if bN("CombatRapidDelay") then
									cl:AddSlider("CombatRapidDelay", {
										Text = "Rapid Delay (s)",
										Default = 0.06,
										Min = 0.02,
										Max = 0.40,
										Decimals = 2,
										Callback = function(cm)
											a_.CombatRapidDelay = _tn(cm) or 0.06
										end,
									})
								end
								if bN("CombatNoRecoil") then
									cl:AddToggle("CombatNoRecoil", {
										Text = "No Recoil",
										Default = _F,
										Callback = function(cm)
											a_.CombatNoRecoil = cm == _T
											bA.SyncWeaponAndToolMods()
										end,
									})
								end
								if bN("CombatNoSpread") then
									cl:AddToggle("CombatNoSpread", {
										Text = "No Spread",
										Default = _F,
										Callback = function(cm)
											a_.CombatNoSpread = cm == _T
											bA.SyncWeaponAndToolMods()
										end,
									})
								end
								if bN("CombatWeaponReach") then
									cl:AddToggle("CombatWeaponReach", {
										Text = "Weapon Reach",
										Description = "Extends equipped weapon handle/blade reach",
										Default = _F,
										Callback = function(cm)
											a_.CombatWeaponReach = cm == _T
											if not cm then
												bA.RestoreAllWeaponParts()
											end
										end,
									})
								end
								if bN("CombatReachDist") then
									cl:AddSlider("CombatReachDist", {
										Text = "Reach Distance",
										Default = 16,
										Min = 4,
										Max = 45,
										Decimals = 0,
										Callback = function(cm)
											a_.CombatReachDist = _tn(cm) or 16
										end,
									})
								end
								if bN("CombatHitboxTransparency") then
									cl:AddSlider("CombatHitboxTransparency", {
										Text = "Hitbox Transparency",
										Default = 0.75,
										Min = 0.1,
										Max = 1.0,
										Decimals = 2,
										Callback = function(cm)
											a_.CombatHitboxTransparency = _tn(cm) or 0.75
										end,
									})
								end
								if bN("CombatCustomFOV") then
									cl:AddToggle("CombatCustomFOV", {
										Text = "Custom Camera FOV",
										Default = _F,
										Callback = function(cm)
											a_.CombatCustomFOV = cm == _T
										end,
									})
								end
								if bN("CombatFOVValue") then
									cl:AddSlider("CombatFOVValue", {
										Text = "Camera FOV",
										Default = 70,
										Min = 40,
										Max = 120,
										Decimals = 0,
										Callback = function(cm)
											a_.CombatFOVValue = _tn(cm) or 70
										end,
									})
								end
							end
						end
						if bu and bN("JumpFix") then
							local cl = bu:AddGroupbox("State Recovery", "activity")
							cl:AddToggle("JumpFix", {
								Text = "Jump & State Fix",
								Description = "Keeps Jumping/Freefall/Running states and JumpPower active",
								Default = a_.JumpFix == _T,
								Callback = function(cm)
									a_.JumpFix = cm == _T
								end,
							})
						end
						if bx and bN("AntiKick") then
							local cl = bx:AddGroupbox("Hooks & Network Guard", "shield-check")
							cl:AddToggle("AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks client-side LocalPlayer:Kick calls",
								Default = _F,
								Callback = function(cm)
									a_.AntiKick = cm == _T
									if cm then
										if type(bC.hookmetamethod) ~= "function" then
											bG("Anti Kick", "Executor does not support hookmetamethod", 3, "Info")
										else
											bz.EnsureBaseHooks()
										end
									end
								end,
							})
							if bN("HookErrSuppress") then
								cl:AddToggle("HookErrSuppress", {
									Text = "Suppress Error Telemetry",
									Default = _T,
									Callback = function(cm)
										a_.HookErrSuppress = cm == _T
										if cm then
											bz.SuppressScriptContextErrors()
										else
											bz.EnableSignalBucket("ScriptContextError")
										end
									end,
								})
							end
							if bN("HookRemoteSpy") then
								cl:AddToggle("HookRemoteSpy", {
									Text = "Log Remote Traffic",
									Default = _F,
									Callback = function(cm)
										S.Remotes.LogEnabled = cm == _T
										if cm then
											bz.EnsureBaseHooks()
										end
									end,
								})
							end
							if bN("HookGCWeaponPatch") then
								cl:AddToggle("HookGCWeaponPatch", {
									Text = "GC Weapon & Dash Scanner",
									Default = _T,
									Callback = function(cm)
										a_.HookGCWeaponPatch = cm == _T
										if not cm then
											bz.RestoreGCWeaponStats()
										end
									end,
								})
							end
							if bN("RescanRemotesBtn") then
								cl:AddButton({
									Text = "Rescan Remotes & GC",
									Description = "Re-scans ReplicatedStorage.Remotes and GC tables",
									Callback = function()
										local cm = by.ScanRemotes()
										local cn = 0
										for _ in _pr(cm) do
											cn = cn + 1
										end
										local co = bz.ScanCombatGC(_T)
										bG("Hooks", _sf("Found %d remotes, %d GC tables", cn, co), 3, "Info")
									end,
								})
							end
							if bN("RejoinSameSpotBtn") then
								cl:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Saves your position and rejoins the current server",
									Callback = function()
										cg.SaveRejoinSpotAndRejoin()
									end,
								})
							end
							if bN("DiagnosticsBtn") then
								cl:AddButton({
									Text = "Runtime Diagnostics",
									Description = "Displays executor compatibility, ping, and memory usage",
									Callback = function()
										local cm = bC.GetCompatibilityReport()
										bG(
											"Diagnostics",
											_sf(
												"%s | %d%% caps | %dms | %d MB",
												cm.executor,
												cm.percent,
												cm.pingMs,
												cm.memoryMb
											),
											4,
											"Info"
										)
									end,
								})
							end
							if bN("RestoreAllHooksBtn") then
								cl:AddButton({
									Text = "Restore All Hooks",
									Description = "Reverts metamethod, GC, and signal hooks",
									Callback = function()
										bz.RestoreAllHooks()
										bG("Hooks", "Restored all active hooks", 2, "Info")
									end,
								})
							end
						end
						bP("NoDashCD", function(cl)
							bz.ApplyNoDashCooldown(cl == _T)
						end)
						bP("HitboxExpander", function(cl)
							if not cl then
								bA.RestoreAllHitboxes()
							end
						end)
						bP("QDNoSlow", function(cl)
							if cl then
								bz.EnsureBaseHooks()
							end
						end)
						bP("NoKillbricks", function(cl)
							if cl and workspace then
								for _, cm in _ip(workspace:GetDescendants()) do
									if bS(cm, "BasePart") then
										local ln = _slw(cm.Name)
										if ln:find("kill") or ln:find("lava") or ln:find("hazard") then
											bz.SuppressPartHazardSignals(cm)
										end
									end
								end
							else
								bz.RestoreAllHazardSignals()
							end
						end)
					end
					do
						bz.EnsureBaseHooks()
						local cj = bV(bo)
						if cj then
							bA.BindCharacterWatchers(cj)
						end
						if bo then
							local cl, cm = _pc(function()
								return bo.CharacterAdded:Connect(function(cn)
									if S.Unloaded then
										return
									end
									_tkw(0.25)
									if S.Unloaded or not cn or not cn.Parent then
										return
									end
									bA.BindCharacterWatchers(cn)
								end)
							end)
							if cl and cm then
								bM(cm)
							end
						end
						_tin(S.StepHooks, {
							name = "TheVeil_RemotesHooksCombat_Step",
							fn = function()
								bA.StepAll()
							end,
						})
						_tin(S.RenderHooks, {
							name = "TheVeil_AimAndFov_Render",
							fn = function(dt)
								bA.UpdateFovAndAimRender(dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							bA.DestroyDrawingObjects()
							local cl = workspace and workspace.CurrentCamera
							if cl and S.Combat.SavedFov ~= nil then
								_pc(function()
									cl.FieldOfView = S.Combat.SavedFov
								end)
								S.Combat.SavedFov = nil
							end
							bA.RestoreAllHitboxes()
							bA.RestoreAllWeaponParts()
							ce.CancelWalkTween()
							ci.ApplyPotato(_F)
							bz.RestoreAllHooks()
							for cm in _pr(bD) do
								bL(cm)
							end
							for _, cm in _ip(S.TempConnections) do
								_pc(function()
									if
										cm and (_tf(cm) == "RBXScriptConnection" or type(cm.Disconnect) == "function")
									then
										cm:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
							b_:DoCleaning()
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
					local a_ = a6.State or {}
					local ba = a6.Connections or {}
					local bc = a6.Players or game:GetService("Players")
					local bd = a6.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local be = a6.RunService or game:GetService("RunService")
					local bf = a6.TweenService or game:GetService("TweenService")
					local bh = a6.UserInputService or game:GetService("UserInputService")
					local bi = a6.ProximityPromptService or game:GetService("ProximityPromptService")
					local bj = a6.TeleportService or game:GetService("TeleportService")
					local bk = a6.HttpService or game:GetService("HttpService")
					local bl = a6.VirtualInputManager or game:GetService("VirtualInputManager")
					local bm = a6.LocalPlayer or (bc and bc.LocalPlayer)
					local bn = a6.FarmTab or a9.FarmTab
					local bo = a6.InventoryTab or a9.InventoryTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					a6.FarmInventoryExt = a6.FarmInventoryExt or {}
					local bq = a6.FarmInventoryExt
					bq.Version = "2.1.0"
					bq.Data = bq.Data or {}
					bq.Utils = bq.Utils or {}
					bq.World = bq.World or {}
					bq.Mobs = bq.Mobs or {}
					bq.Bosses = bq.Bosses or {}
					bq.Cell = bq.Cell or {}
					bq.Rarity = bq.Rarity or {}
					bq.Trinkets = bq.Trinkets or {}
					bq.Chests = bq.Chests or {}
					bq.Inventory = bq.Inventory or {}
					bq.Shop = bq.Shop or {}
					bq.Priority = bq.Priority or {}
					bq.UI = bq.UI or {}
					bq.Runtime = bq.Runtime
						or {
							Owner = nil,
							OwnerSince = 0,
							SettingFlags = {},
							TempConns = {},
							MissingRemotesNotified = {},
							OpenedChests = {},
							TrinketCooldowns = {},
							DropCooldowns = {},
							BossSeenKeys = {},
							PendingBossDrops = {},
							LastHopAt = 0,
							Anchor = { active = _F, cframe = nil, underDepth = 0 },
							TweenState = { busy = _F, active = nil, lastCompletedAt = 0 },
							MobFSM = {
								phase = "IDLE",
								status = "Idle",
								target = nil,
								lockUntil = 0,
								backingOff = _F,
								kills = 0,
								lastStepAt = 0,
								lastKillAt = 0,
								lastLootAt = 0,
								lastBeamAt = 0,
							},
							BossFSM = {
								phase = "IDLE",
								status = "Boss: Idle",
								target = nil,
								kills = 0,
								backingOff = _F,
								lastSeenAt = 0,
								lastStepAt = 0,
								lastSummonAt = 0,
								emptySince = 0,
								rewardsLogged = 0,
							},
							PlayerFSM = {
								phase = "IDLE",
								status = "Player Farm: Idle",
								targetPlayer = nil,
								lastStepAt = 0,
								hits = 0,
							},
							CellFSM = {
								phase = "IDLE",
								status = "Cell: Idle",
								target = nil,
								lastStepAt = 0,
								lastSummonAt = 0,
								chestWaitAt = 0,
								clears = 0,
								returnCFrame = nil,
							},
							RarityFSM = {
								phase = "IDLE",
								status = "Rarity: Idle",
								lastStepAt = 0,
								emptySince = 0,
								foundCount = 0,
								recentLog = {},
								webhookSent = 0,
							},
							TrinketFSM = {
								phase = "IDLE",
								status = "Trinkets: Idle",
								lastStepAt = 0,
								emptySince = 0,
								collectedCount = 0,
							},
							ChestFSM = { phase = "IDLE", status = "Chests: Idle", lastStepAt = 0, emptySince = 0, openedCount = 0 },
							PickupFSM = { lastStepAt = 0, pickedCount = 0 },
							InventoryFSM = {
								lastSellAt = 0,
								lastTrashAt = 0,
								soldCount = 0,
								trashedCount = 0,
								lastSummary = "Backpack: 0 items",
							},
							ShopFSM = { lastCatalogAt = 0, lastCatalogCount = 0, lastMerchant = "", catalogItems = {} },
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
						local D = bq.Data
						D.Rarities = a6.RARITY_LIST
							or { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Godly", "Unobtainable" }
						D.RaritySelectionValues = { "All" }
						for _, br in _ip(D.Rarities) do
							_tin(D.RaritySelectionValues, br)
						end
						D.RarityRank =
							{ Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythic = 6, Godly = 7, Unobtainable = 8 }
						D.RarityEmbedColor = {
							Common = 10066329,
							Uncommon = 43775,
							Rare = 3447003,
							Epic = 10181046,
							Legendary = 15844367,
							Mythic = 15158332,
							Godly = 16750848,
							Unobtainable = 16724787,
						}
						D.Areas = a6.AREA_NAMES
							or { "The Pit", "The Cell Of Life", "Sky Island", "Roman Antique", "Goblin Army" }
						D.Merchants = a6.MERCHANT_NPCS or { "Clement, Merchant", "David, Merchant", "Roman Antique" }
						D.RemoteNames = {
							SellItems = "SellItemsEvent",
							TrashItems = "TrashItemsEvent",
							InteractPrompt = "InteractPromptEvent",
							OpenChest = "OpenChest",
							SummonBoss = "SummonBoss",
							RequestShop = "RequestShopCatalog",
							Dialog = "DialogEvent",
							Customize = "OpenCharacterCustomization",
							CustomizeAck = "CustomizationRestoreAck",
							RAbility = "RAbilityEvent",
						}
						D.DefaultPriorityOrder = { "Cell", "Boss", "Rarity", "Chest", "Trinket", "Mob" }
						local br = {
							MobSelect = "Nearest Mob",
							MobFarm = _F,
							MobFarmMode = "Behind",
							MobFarmDist = 5,
							MobFarmOffX = 0,
							MobFarmOffY = 2,
							MobTargetLock = _T,
							MobAutoEquip = _T,
							MobUseBeam = _F,
							MobAutoLootDrops = _T,
							MobMaxDist = 2000,
							MobStayUnder = _F,
							MobUnderDepth = 4,
							MobBackOff = _F,
							MobBackOffAt = 25,
							MobBackOffHealTo = 65,
							BossFarm = _F,
							BossFarmMode = "Behind",
							BossFarmDist = 8,
							BossFarmOffX = 0,
							BossFarmOffY = 4,
							BossAutoSummon = _F,
							BossWebhookEnabled = _F,
							BossRewardWebhook = "",
							BossHopOnEmpty = _F,
							BossHopAfter = 45,
							CellFarm = _F,
							CellTweenSpeed = 120,
							CellAutoSummon = _T,
							CellAutoLootChest = _T,
							CellReturnSafe = _T,
							CellMaxWait = 25,
							PlayerFarm = _F,
							PlrFarmTarget = "",
							PlrFarmMode = "Behind",
							PlrFarmDist = 4,
							PlrFarmOffY = 1,
							RarityFarm = _F,
							RarityFarmTargets = { Legendary = _T, Mythic = _T, Godly = _T, Unobtainable = _T },
							RFWebhookEnabled = _F,
							RFWebhook = "",
							RFHopWhenEmpty = _F,
							RFHopDelay = 20,
							AutoSpawn = _F,
							RFAutoSlot = "1",
							TrinketFarm = _F,
							TrinketFilter = {},
							TrinketApproachMode = "Below",
							TrinketUnderOffset = 3,
							TrinketMaxDist = 4000,
							TrinketHopWhenEmpty = _F,
							ChestFarm = _F,
							ChestApproachMode = "Above",
							ChestHopWhenEmpty = _F,
							AutoPickup = _F,
							AutoPickupRange = 45,
							AutoPickupRarities = {},
							SellRarities = {},
							AutoSell = _F,
							AutoSellInterval = 3.0,
							AutoSellVisitMerchant = _T,
							AutoSellKeepFavorited = _T,
							TrashRarities = {},
							AutoTrash = _F,
							AutoTrashInterval = 3.0,
							AutoTrashKeepFavorited = _T,
							InventoryKeepNames = "",
							NPCShopTarget = "Clement, Merchant",
							ShopAutoCloseDialog = _F,
							ShopCatalogFilter = "",
							FarmPriorityEnabled = _F,
							FarmPriorityOrder = "Cell, Boss, Rarity, Chest, Trinket, Mob",
							FarmPriorityStayOnTarget = _T,
							FarmPriorityMaxLock = 45,
							FarmPriorityResumeOnHop = _F,
						}
						for bs, bt in _pr(br) do
							if a_[bs] == nil then
								if type(bt) == "table" then
									local bu = {}
									for k, v in _pr(bt) do
										bu[k] = v
									end
									a_[bs] = bu
								else
									a_[bs] = bt
								end
							end
						end
					end
					do
						local U = bq.Utils
						local br = bq.Runtime
						function U.resolveExecGlobal(bs)
							local bt = _rg(_G, bs)
							if bt ~= nil then
								return bt
							end
							local bu = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bu) == "function" then
								local ok, bw = _pc(bu)
								if ok and type(bw) == "table" and bw[bs] ~= nil then
									return bw[bs]
								end
							end
							return nil
						end
						function U.setExecEnvValue(bs, bt)
							local bu = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bu) == "function" then
								local ok, bw = _pc(bu)
								if ok and type(bw) == "table" then
									bw[bs] = bt
									return _T
								end
							end
							return _F
						end
						function U.getExecEnvValue(bs)
							local bt = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bt) == "function" then
								local ok, bu = _pc(bt)
								if ok and type(bu) == "table" then
									return bu[bs]
								end
							end
							return _rg(_G, bs)
						end
						function U.getFlag(bs, bt)
							if type(a6.getFlag) == "function" then
								local v = a6.getFlag(bs, nil)
								if v ~= nil then
									return v
								end
							end
							if type(a_) == "table" and a_[bs] ~= nil then
								return a_[bs]
							end
							local bu = a7 and a7.Flags
							if type(bu) == "table" and bu[bs] ~= nil then
								return bu[bs]
							end
							local bw = a7 and a7.Options and a7.Options[bs]
							if type(bw) == "table" and bw.Value ~= nil then
								return bw.Value
							end
							return bt
						end
						function U.hasControl(bs)
							local bt = a7 and a7.Options
							local bu = a7 and a7.Toggles
							return (not bt or bt[bs] == nil) and (not bu or bu[bs] == nil)
						end
						function U.notify(bs, bt, bu)
							if a7 and type(a7.Notify) == "function" then
								_pc(
									a7.Notify,
									a7,
									{ Title = _ts(bs or "The Veil"), Description = _ts(bt or ""), Time = _tn(bu) or 3 }
								)
							end
						end
						function U.setStatus(bs)
							local bt = _ts(bs or "Idle")
							br.Overlay.activeSummary = bt
							if a7 and type(a7.SetStatus) == "function" then
								_pc(a7.SetStatus, a7, bt)
							end
						end
						local function bs(a, b)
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
						function U.safeSetValue(bt, bu)
							if br.SettingFlags[bt] then
								return _F
							end
							local bw = a7 and a7.Options and a7.Options[bt]
							if type(bw) ~= "table" or type(bw.SetValue) ~= "function" then
								a_[bt] = bu
								return _F
							end
							if bs(bw.Value, bu) then
								return _T
							end
							br.SettingFlags[bt] = _T
							local ok = _pc(bw.SetValue, bw, bu)
							br.SettingFlags[bt] = nil
							return ok
						end
						function U.safeSetValues(bt, bu)
							local bw = a7 and a7.Options and a7.Options[bt]
							if type(bw) == "table" and type(bw.SetValues) == "function" and type(bu) == "table" then
								_pc(bw.SetValues, bw, bu)
								return _T
							end
							return _F
						end
						function U.getHttpRequest()
							local bt = U.resolveExecGlobal("request") or U.resolveExecGlobal("http_request")
							if type(bt) == "function" then
								return bt
							end
							local bu = U.resolveExecGlobal("syn")
							if type(bu) == "table" and type(bu.request) == "function" then
								return bu.request
							end
							local bw = U.resolveExecGlobal("http")
							if type(bw) == "table" and type(bw.request) == "function" then
								return bw.request
							end
							return nil
						end
						function U.fsExists(bt)
							local bu = U.resolveExecGlobal("isfile")
							if type(bu) ~= "function" then
								return _F
							end
							local ok, bw = _pc(bu, bt)
							return ok and bw == _T
						end
						function U.fsRead(bt)
							local bu = U.resolveExecGlobal("readfile")
							if type(bu) ~= "function" or not U.fsExists(bt) then
								return nil
							end
							local ok, bw = _pc(bu, bt)
							if ok and type(bw) == "string" then
								return bw
							end
							return nil
						end
						function U.fsEnsureFolder(bt)
							local bu = U.resolveExecGlobal("isfolder")
							local bw = U.resolveExecGlobal("makefolder")
							if type(bw) ~= "function" then
								return _F
							end
							local bx = _F
							if type(bu) == "function" then
								local ok, by = _pc(bu, bt)
								bx = ok and by == _T
							end
							if not bx then
								_pc(bw, bt)
							end
							return _T
						end
						function U.fsWrite(bt, bu)
							local bw = U.resolveExecGlobal("writefile")
							if type(bw) ~= "function" then
								return _F
							end
							U.fsEnsureFolder("KatalystHub")
							U.fsEnsureFolder("KatalystHub/The_Veil")
							local ok = _pc(bw, bt, _ts(bu))
							return ok
						end
						function U.fsDelete(bt)
							local bu = U.resolveExecGlobal("delfile")
							if type(bu) ~= "function" or not U.fsExists(bt) then
								return _F
							end
							local ok = _pc(bu, bt)
							return ok
						end
						function U.safeJsonEncode(bt)
							if not bk or type(bk.JSONEncode) ~= "function" then
								return nil
							end
							local ok, bu = _pc(bk.JSONEncode, bk, bt)
							if ok and type(bu) == "string" then
								return bu
							end
							return nil
						end
						function U.safeJsonDecode(bt)
							if type(bt) ~= "string" or #bt == 0 then
								return nil
							end
							if not bk or type(bk.JSONDecode) ~= "function" then
								return nil
							end
							local ok, bu = _pc(bk.JSONDecode, bk, bt)
							if ok and type(bu) == "table" then
								return bu
							end
							return nil
						end
						function U.safeFindFirstChild(bt, bu, bw)
							if not bt or (_tf(bt) ~= "Instance" and type(bt) ~= "table") then
								return nil
							end
							if type(bt.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, bx = _pc(bt.FindFirstChild, bt, bu, bw)
							if ok then
								return bx
							end
							return nil
						end
						function U.safeFindFirstChildOfClass(bt, bu)
							if not bt or (_tf(bt) ~= "Instance" and type(bt) ~= "table") then
								return nil
							end
							if type(bt.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local ok, bw = _pc(bt.FindFirstChildOfClass, bt, bu)
							if ok then
								return bw
							end
							return nil
						end
						function U.safeFindFirstChildWhichIsA(bt, bu, bw)
							if not bt or (_tf(bt) ~= "Instance" and type(bt) ~= "table") then
								return nil
							end
							if type(bt.FindFirstChildWhichIsA) ~= "function" then
								return nil
							end
							local ok, bx = _pc(bt.FindFirstChildWhichIsA, bt, bu, bw)
							if ok then
								return bx
							end
							return nil
						end
						function U.safeGetAttribute(bt, bu)
							if not bt or (_tf(bt) ~= "Instance" and type(bt) ~= "table") then
								return nil
							end
							if type(bt.GetAttribute) ~= "function" then
								return nil
							end
							local ok, bw = _pc(bt.GetAttribute, bt, bu)
							if ok then
								return bw
							end
							return nil
						end
						function U.safeGetChildren(bt)
							if not bt or (_tf(bt) ~= "Instance" and type(bt) ~= "table") then
								return {}
							end
							if type(bt.GetChildren) ~= "function" then
								return {}
							end
							local ok, bu = _pc(bt.GetChildren, bt)
							if ok and type(bu) == "table" then
								return bu
							end
							return {}
						end
						function U.getCharacter()
							if not bm then
								return nil
							end
							return bm.Character
						end
						function U.getRoot(bt)
							local bu = bt or U.getCharacter()
							if not bu then
								return nil
							end
							local bw = U.safeFindFirstChild(bu, "HumanoidRootPart", _F)
							if bw then
								return bw
							end
							local bx = U.safeFindFirstChild(bu, "Torso", _F)
								or U.safeFindFirstChild(bu, "UpperTorso", _F)
							if bx then
								return bx
							end
							return bu.PrimaryPart
						end
						function U.getHumanoid(bt)
							local bu = bt or U.getCharacter()
							if not bu then
								return nil
							end
							return U.safeFindFirstChildOfClass(bu, "Humanoid")
						end
						function U.isAlive()
							local bt = U.getCharacter()
							if not bt or not bt.Parent then
								return _F
							end
							local bu = U.getRoot(bt)
							local bw = U.getHumanoid(bt)
							if not bu or not bw then
								return _F
							end
							return (_tn(bw.Health) or 0) > 0
						end
						function U.safeZeroVelocity(bt)
							if not bt then
								return
							end
							_pc(function()
								if bt.AssemblyLinearVelocity ~= nil then
									bt.AssemblyLinearVelocity = _V3.zero
								end
								if bt.AssemblyAngularVelocity ~= nil then
									bt.AssemblyAngularVelocity = _V3.zero
								end
							end)
						end
						function U.resolvePart(bt)
							if not bt then
								return nil
							end
							if type(a6.resolvePart) == "function" then
								local ok, bu = _pc(a6.resolvePart, bt)
								if ok and bu then
									return bu
								end
							end
							if type(bt.IsA) == "function" and bt:IsA("BasePart") then
								return bt
							end
							local bu = U.safeFindFirstChild(bt, "HumanoidRootPart", _F)
								or U.safeFindFirstChild(bt, "Handle", _F)
								or U.safeFindFirstChild(bt, "DialogPart", _F)
								or bt.PrimaryPart
								or U.safeFindFirstChild(bt, "Torso", _F)
								or U.safeFindFirstChild(bt, "UpperTorso", _F)
								or U.safeFindFirstChild(bt, "Head", _F)
							if bu then
								return bu
							end
							return U.safeFindFirstChildWhichIsA(bt, "BasePart", _T)
						end
						function U.findRemote(bt)
							if type(a6.findRemote) == "function" then
								local ok, bu = _pc(a6.findRemote, bt)
								if ok and bu then
									return bu
								end
							end
							if not bd then
								return nil
							end
							local bu = U.safeFindFirstChild(bd, "Remotes", _F)
							if bu then
								local bw = U.safeFindFirstChild(bu, bt, _T)
								if bw then
									return bw
								end
							end
							local bw = U.safeFindFirstChild(bd, bt, _T)
							if
								bw
								and type(bw.IsA) == "function"
								and (bw:IsA("RemoteEvent") or bw:IsA("RemoteFunction"))
							then
								return bw
							end
							return nil
						end
						function U.notifyMissingRemote(bt, bu)
							local bw = _ts(bt)
							if br.MissingRemotesNotified[bw] then
								return
							end
							br.MissingRemotesNotified[bw] = _T
							U.notify(
								bu or "Remote Unavailable",
								"Live remote '" .. bw .. "' was not found in ReplicatedStorage.",
								3
							)
						end
						function U.fireRemote(bt, ...)
							local bu = U.findRemote(bt)
							if not bu or type(bu.IsA) ~= "function" or not bu:IsA("RemoteEvent") then
								return _F
							end
							local ok = _pc(bu.FireServer, bu, ...)
							return ok
						end
						function U.invokeRemote(bt, ...)
							local bu = U.findRemote(bt)
							if not bu or type(bu.IsA) ~= "function" or not bu:IsA("RemoteFunction") then
								return nil, _F
							end
							local ok, bw = _pc(bu.InvokeServer, bu, ...)
							if ok then
								return bw, _T
							end
							return nil, _F
						end
						function U.firePromptSafe(bt)
							if not bt then
								return _F
							end
							local bu = U.resolveExecGlobal("fireproximityprompt")
							if type(bu) ~= "function" then
								return _F
							end
							local bw = nil
							if type(bt.IsA) == "function" and bt:IsA("ProximityPrompt") then
								bw = bt
							else
								bw = U.safeFindFirstChildWhichIsA(bt, "ProximityPrompt", _T)
							end
							if not bw then
								return _F
							end
							local ok = _pc(bu, bw)
							return ok
						end
						function U.tapMouse(bt)
							if type(a6.tapMouseButton) == "function" then
								local ok = _pc(a6.tapMouseButton, bt)
								if ok then
									return
								end
							end
							if bl and type(bl.SendMouseButtonEvent) == "function" then
								_pc(function()
									bl:SendMouseButtonEvent(0, 0, bt or 0, _T, game, 1)
									bl:SendMouseButtonEvent(0, 0, bt or 0, _F, game, 1)
								end)
							end
						end
						function U.tapKeySafe(bt)
							if bl and type(bl.SendKeyEvent) == "function" then
								_pc(function()
									bl:SendKeyEvent(_T, bt, _F, game)
									bl:SendKeyEvent(_F, bt, _F, game)
								end)
							end
						end
						function U.trackConn(bt)
							if bt then
								_tin(br.TempConns, bt)
							end
							return bt
						end
						function U.parseCSVSet(bt)
							local bu = {}
							for bw in string.gmatch(_ts(bt or ""), "[^,;]+") do
								local bx = bw:match("^%s*(.-)%s*$"):lower()
								if #bx > 0 then
									bu[bx] = _T
								end
							end
							return bu
						end
						function U.parseCSVList(bt)
							local bu = {}
							local bw = {}
							for bx in string.gmatch(_ts(bt or ""), "[^,;]+") do
								local by = bx:match("^%s*(.-)%s*$")
								if #by > 0 and not bw[by] then
									bw[by] = _T
									_tin(bu, by)
								end
							end
							return bu
						end
						function U.formatDuration(bt)
							local s = _mx(0, _mf(_tn(bt) or 0))
							if s < 60 then
								return _sf("%ds", s)
							end
							local bu = _mf(s / 60)
							local bw = s % 60
							if bu < 60 then
								return _sf("%dm %02ds", bu, bw)
							end
							local bx = _mf(bu / 60)
							return _sf("%dh %02dm", bx, bu % 60)
						end
						function U.formatCommas(n)
							local bt = _mf(_tn(n) or 0)
							local bu = _ts(_ma(bt))
							local bw = bu:reverse():gsub("(%d%d%d)", "%1,"):reverse()
							if bw:sub(1, 1) == "," then
								bw = bw:sub(2)
							end
							if bt < 0 then
								return "-" .. bw
							end
							return bw
						end
					end
					do
						local W = bq.World
						local U = bq.Utils
						local D = bq.Data
						local br = bq.Runtime
						local bs = "KatalystHub/The_Veil/hop_resume.json"
						function W.claimOwnership(bt)
							local bu = os.clock()
							if br.Owner == nil or br.Owner == bt or (bu - br.OwnerSince > 3.5) then
								br.Owner = bt
								br.OwnerSince = bu
								return _T
							end
							return _F
						end
						function W.releaseOwnership(bt)
							if bt == nil or br.Owner == bt then
								br.Owner = nil
								br.OwnerSince = 0
							end
						end
						function W.setAnchor(cf, bt)
							if not cf then
								return
							end
							br.Anchor.active = _T
							br.Anchor.cframe = cf
							br.Anchor.underDepth = _tn(bt) or 0
						end
						function W.clearAnchor()
							br.Anchor.active = _F
							br.Anchor.cframe = nil
							br.Anchor.underDepth = 0
						end
						function W.cancelTween()
							local ts = br.TweenState
							if ts.active and type(ts.active.Cancel) == "function" then
								_pc(ts.active.Cancel, ts.active)
							end
							ts.active = nil
							ts.busy = _F
							U.setExecEnvValue("_cellTweenBusy", _F)
						end
						function W.tweenToCFrame(cf, bt, bu)
							local bw = U.getRoot()
							if not bw or not cf then
								return _F
							end
							local bx = (cf.Position - bw.Position).Magnitude
							local by = _mx(_tn(bt) or 120, 15)
							local bz = _mc(bx / by, 0.05, 8.0)
							W.cancelTween()
							br.TweenState.busy = _T
							U.setExecEnvValue("_cellTweenBusy", _T)
							U.safeZeroVelocity(bw)
							if not bf or type(bf.Create) ~= "function" then
								bw.CFrame = cf
								br.TweenState.busy = _F
								U.setExecEnvValue("_cellTweenBusy", _F)
								return _T
							end
							local ok, bA = _pc(bf.Create, bf, bw, _tw(bz, Enum.EasingStyle.Linear), { CFrame = cf })
							if not ok or not bA then
								bw.CFrame = cf
								br.TweenState.busy = _F
								U.setExecEnvValue("_cellTweenBusy", _F)
								return _T
							end
							br.TweenState.active = bA
							local bB = _F
							local bC = nil
							if bA.Completed and type(bA.Completed.Connect) == "function" then
								bC = U.trackConn(bA.Completed:Connect(function()
									bB = _T
								end))
							else
								bB = _T
							end
							_pc(bA.Play, bA)
							local bD = os.clock() + bz + 0.6
							local bE = 0
							while not bB and bE < 480 do
								bE += 1
								if S.Unloaded or (a7 and a7.Unloaded) then
									break
								end
								if type(bu) == "function" and bu() then
									break
								end
								if os.clock() >= bD then
									break
								end
								_tkw(0.016)
							end
							if bC and type(bC.Disconnect) == "function" then
								_pc(bC.Disconnect, bC)
							end
							if not bB then
								_pc(bA.Cancel, bA)
							end
							br.TweenState.active = nil
							br.TweenState.busy = _F
							br.TweenState.lastCompletedAt = os.clock()
							U.setExecEnvValue("_cellTweenBusy", _F)
							return _T
						end
						function W.teleportTo(cf, bt, bu, bw)
							local bx = U.getRoot()
							if not bx or not cf then
								return _F
							end
							if bt then
								return W.tweenToCFrame(cf, bu, bw)
							end
							U.safeZeroVelocity(bx)
							bx.CFrame = cf
							return _T
						end
						function W.getNPCIdentifier(bt)
							if not bt then
								return nil
							end
							local id = U.safeGetAttribute(bt, "NPCID")
								or U.safeGetAttribute(bt, "npcId")
								or U.safeGetAttribute(bt, "NpcName")
							if type(id) == "string" and #id > 0 then
								return id
							end
							return bt.Name
						end
						function W.isMobModel(bt)
							if not bt or type(bt.IsA) ~= "function" or not bt:IsA("Model") then
								return _F
							end
							local bu = U.getCharacter()
							if bu and bt == bu then
								return _F
							end
							if
								bc
								and type(bc.GetPlayerFromCharacter) == "function"
								and bc:GetPlayerFromCharacter(bt)
							then
								return _F
							end
							local bw = U.safeFindFirstChildOfClass(bt, "Humanoid")
							if not bw or (_tn(bw.Health) or 0) <= 0 then
								return _F
							end
							if U.safeGetAttribute(bt, "Friendly") == _T or bt.Name == "Training Dummy" then
								return _F
							end
							return U.resolvePart(bt) ~= nil
						end
						function W.collectMobs(bt)
							local bu = {}
							local bw = {}
							local bx = U.getRoot()
							local by = _tn(bt) or math.huge
							local bz = {
								U.safeFindFirstChild(workspace, "Mobs", _F),
								U.safeFindFirstChild(workspace, "Live", _F),
								U.safeFindFirstChild(workspace, "Enemies", _F),
								workspace,
							}
							for _, bA in _ip(bz) do
								if bA then
									for _, bB in _ip(U.safeGetChildren(bA)) do
										if not bw[bB] and W.isMobModel(bB) then
											local p = U.resolvePart(bB)
											if p then
												local d = bx and (p.Position - bx.Position).Magnitude or 0
												if d <= by then
													bw[bB] = _T
													_tin(bu, bB)
												end
											end
										end
									end
								end
							end
							return bu
						end
						function W.getMobNames()
							local bt = { "Nearest Mob" }
							local bu = {}
							for _, bw in _ip(W.collectMobs(math.huge)) do
								local bx = W.getNPCIdentifier(bw)
								if bx and not bu[bx] then
									bu[bx] = _T
									_tin(bt, bx)
								end
							end
							table.sort(bt, function(a, b)
								if a == "Nearest Mob" then
									return _T
								end
								if b == "Nearest Mob" then
									return _F
								end
								return a < b
							end)
							return bt
						end
						function W.getPlayerNames()
							local bt = {}
							if not bc or type(bc.GetPlayers) ~= "function" then
								return bt
							end
							for _, bu in _ip(bc:GetPlayers()) do
								if bu ~= bm then
									_tin(bt, bu.Name)
								end
							end
							table.sort(bt)
							return bt
						end
						function W.collectDrops()
							local bt = U.safeFindFirstChild(workspace, "Drops", _F)
							if not bt then
								return {}
							end
							local bu = {}
							for _, bw in _ip(U.safeGetChildren(bt)) do
								local p = U.resolvePart(bw)
								if p then
									_tin(bu, bw)
								end
							end
							return bu
						end
						function W.collectChests()
							local bt = U.safeFindFirstChild(workspace, "Chests", _F)
							if not bt then
								return {}
							end
							local bu = {}
							for _, bw in _ip(U.safeGetChildren(bt)) do
								local p = U.resolvePart(bw)
								if p then
									_tin(bu, bw)
								end
							end
							return bu
						end
						function W.collectTrinkets()
							local bt = U.safeFindFirstChild(workspace, "Trinkets", _F)
								or U.safeFindFirstChild(workspace, "TrinketSpawns", _F)
							if not bt then
								return {}
							end
							local bu = {}
							for _, bw in _ip(U.safeGetChildren(bt)) do
								local p = U.resolvePart(bw)
								if p then
									_tin(bu, bw)
								end
							end
							return bu
						end
						function W.findCellArena()
							return U.safeFindFirstChild(workspace, "CellOfLifeArena", _T)
						end
						function W.findCellCrystal()
							return U.safeFindFirstChild(workspace, "CellOfLifeCrystalInteraction", _T)
						end
						function W.findMerchantNPC(bt)
							local bu = U.safeFindFirstChild(workspace, "NPCs", _F)
							if not bu then
								return nil, nil
							end
							local bw = _ts(bt or "")
							if #bw > 0 then
								local bx = U.safeFindFirstChild(bu, bw, _F)
								if bx then
									local by = U.safeFindFirstChild(bx, "DialogPart", _F) or U.resolvePart(bx)
									return bx, by
								end
							end
							local bx = U.getRoot()
							local by, bz, bA = nil, nil, math.huge
							for _, bB in _ip(D.Merchants) do
								local bC = U.safeFindFirstChild(bu, bB, _F)
								if bC then
									local bD = U.safeFindFirstChild(bC, "DialogPart", _F) or U.resolvePart(bC)
									if bD then
										local d = bx and (bD.Position - bx.Position).Magnitude or 0
										if d < bA then
											bA = d
											by = bC
											bz = bD
										end
									end
								end
							end
							return by, bz
						end
						function W.computeFarmCFrame(bt, bu, bw, bx, by, bz, bA)
							local bB = U.resolvePart(bt)
							if not bB then
								return nil
							end
							local d = _tn(bw) or 5
							local ox = _tn(bx) or 0
							local oy = _tn(by) or 2
							local bC
							if bz then
								local bD = _ma(_tn(bA) or 4)
								bC = _vn(ox, -bD, 0)
							elseif bu == "Above" then
								bC = _vn(ox, _ma(d) + oy, 0)
							elseif bu == "Below" then
								bC = _vn(ox, -(_ma(d) + 2), 0)
							else
								bC = -bB.CFrame.LookVector * d + _vn(ox, oy, 0)
							end
							return _CF.lookAt(bB.Position + bC, bB.Position)
						end
						function W.saveHopResume()
							local bt = {
								at = os.time(),
								flags = {
									MobFarm = U.getFlag("MobFarm", _F),
									BossFarm = U.getFlag("BossFarm", _F),
									CellFarm = U.getFlag("CellFarm", _F),
									RarityFarm = U.getFlag("RarityFarm", _F),
									TrinketFarm = U.getFlag("TrinketFarm", _F),
									ChestFarm = U.getFlag("ChestFarm", _F),
									FarmPriorityEnabled = U.getFlag("FarmPriorityEnabled", _F),
								},
							}
							local bu = U.safeJsonEncode(bt)
							if bu then
								U.fsWrite(bs, bu)
							end
						end
						function W.consumeHopResume()
							local bt = U.fsRead(bs)
							if not bt then
								return _F
							end
							local bu = U.safeJsonDecode(bt)
							U.fsDelete(bs)
							if type(bu) ~= "table" or type(bu.flags) ~= "table" then
								return _F
							end
							if bu.at and (os.time() - _tn(bu.at) > 300) then
								return _F
							end
							local bw = 0
							for bx, by in _pr(bu.flags) do
								if by == _T then
									U.safeSetValue(bx, _T)
									bw += 1
								end
							end
							if bw > 0 then
								U.notify("Hop Resume", "Restored " .. _ts(bw) .. " active farm flag(s)", 3)
							end
							return bw > 0
						end
						function W.hopServer(bt)
							local bu = os.clock()
							if bu - br.LastHopAt < 8 then
								return _F
							end
							br.LastHopAt = bu
							if U.getFlag("FarmPriorityResumeOnHop", _F) then
								W.saveHopResume()
							end
							local bw = U.resolveExecGlobal("queue_on_teleport")
								or U.resolveExecGlobal("queueonteleport")
							if type(bw) == "function" then
								_pc(bw, "-- KatalystHub The Veil Hop Resume")
							end
							if type(a6.hopServer) == "function" then
								U.notify("Server Hop", _ts(bt or "Switching servers..."), 3)
								local ok = _pc(a6.hopServer)
								return ok
							end
							if bj and type(bj.Teleport) == "function" then
								U.notify("Server Hop", _ts(bt or "Rejoining public server..."), 3)
								local ok = _pc(bj.Teleport, bj, game.PlaceId, bm)
								return ok
							end
							return _F
						end
					end
					do
						local M = bq.Mobs
						local B = bq.Bosses
						local U = bq.Utils
						local W = bq.World
						local D = bq.Data
						local br = bq.Runtime
						local function bs()
							if not U.getFlag("MobAutoEquip", _T) then
								return
							end
							local bt = U.getCharacter()
							local bu = U.getHumanoid(bt)
							local bp = bm and U.safeFindFirstChild(bm, "Backpack", _F)
							if not bt or not bu or not bp then
								return
							end
							if U.safeFindFirstChildOfClass(bt, "Tool") then
								return
							end
							local bw = U.safeFindFirstChildOfClass(bp, "Tool")
							if bw and type(bu.EquipTool) == "function" then
								_pc(bu.EquipTool, bu, bw)
							end
						end
						function M.hookCharacterSignals(bt)
							if not bt then
								return
							end
							local bu = U.getHumanoid(bt)
							if bu and bu.StateChanged and type(bu.StateChanged.Connect) == "function" then
								U.trackConn(bu.StateChanged:Connect(function(bw, bx)
									if S.Unloaded then
										return
									end
									if bx == Enum.HumanoidStateType.Dead then
										br.MobFSM.target = nil
										br.BossFSM.target = nil
										W.clearAnchor()
									end
								end))
							end
							if bt.ChildAdded and type(bt.ChildAdded.Connect) == "function" then
								U.trackConn(bt.ChildAdded:Connect(function(bw)
									if S.Unloaded then
										return
									end
									if bw and type(bw.IsA) == "function" and bw:IsA("Tool") then
										if bw.Activated and type(bw.Activated.Connect) == "function" then
											U.trackConn(bw.Activated:Connect(function()
												br.PlayerFSM.hits += 1
											end))
										end
									end
								end))
							end
						end
						function M.attachLocalChatCommands()
							if bm and bm.Chatted and type(bm.Chatted.Connect) == "function" then
								U.trackConn(bm.Chatted:Connect(function(bt)
									if S.Unloaded or type(bt) ~= "string" then
										return
									end
									local bu = bt:lower():match("^%s*(.-)%s*$")
									if bu == "/stopfarm" then
										U.safeSetValue("MobFarm", _F)
										U.safeSetValue("BossFarm", _F)
										U.safeSetValue("CellFarm", _F)
										U.safeSetValue("RarityFarm", _F)
										U.safeSetValue("TrinketFarm", _F)
										U.safeSetValue("ChestFarm", _F)
										U.safeSetValue("PlayerFarm", _F)
										U.safeSetValue("FarmPriorityEnabled", _F)
										W.clearAnchor()
										U.notify("The Veil", "Stopped all farm loops via chat command", 2)
									end
								end))
							end
						end
						function M.isTargetAlive(bt)
							if not bt or not bt.Parent then
								return _F
							end
							local bu = U.safeFindFirstChildOfClass(bt, "Humanoid")
							local bw = U.resolvePart(bt)
							if not bu or not bw then
								return _F
							end
							return (_tn(bu.Health) or 0) > 0
						end
						function M.pickBestMob(bt)
							local bu = _ts(U.getFlag("MobSelect", "Nearest Mob") or "Nearest Mob")
							local bw = _tn(U.getFlag("MobMaxDist", 2000)) or 2000
							local bx, by = nil, math.huge
							for _, bz in _ip(W.collectMobs(bw)) do
								local bA = W.getNPCIdentifier(bz)
								if bu == "Nearest Mob" or bu == "" or bA == bu or bz.Name == bu then
									local bB = U.resolvePart(bz)
									if bB then
										local d = bt and (bB.Position - bt).Magnitude or 0
										if d < by then
											by = d
											bx = bz
										end
									end
								end
							end
							return bx, by
						end
						function M.executeAttack(bt)
							bs()
							U.tapMouse(0)
							if U.getFlag("MobUseBeam", _F) and bt then
								local bu = os.clock()
								if bu - br.MobFSM.lastBeamAt >= 0.45 then
									br.MobFSM.lastBeamAt = bu
									if not U.fireRemote(D.RemoteNames.RAbility, bt.Position) then
										U.tapKeySafe(Enum.KeyCode.R)
									end
								end
							end
						end
						function M.lootNearbyDrops(bt)
							local bu = U.getRoot()
							if not bu then
								return 0
							end
							local bw = _tn(bt) or 45
							local bx = 0
							for _, by in _ip(W.collectDrops()) do
								local p = U.resolvePart(by)
								if p and (p.Position - bu.Position).Magnitude <= bw then
									if bq.Rarity.collectDropModel(by) then
										bx += 1
									end
								end
							end
							return bx
						end
						function M.clearMobTarget()
							br.MobFSM.target = nil
							br.MobFSM.lockUntil = 0
							br.MobFSM.backingOff = _F
							br.MobFSM.phase = "IDLE"
							br.MobFSM.status = "Target lock cleared"
							W.clearAnchor()
						end
						function M.stepMobFarm(bt)
							local bu = bt or U.getFlag("MobFarm", _F)
							local bw = br.MobFSM
							if not bu then
								if bw.phase ~= "IDLE" then
									bw.phase = "IDLE"
									bw.status = "Idle"
									bw.target = nil
									bw.backingOff = _F
									W.releaseOwnership("mob")
								end
								return _F
							end
							local bx = os.clock()
							if not bt and (bx - bw.lastStepAt < 0.1) then
								return _T
							end
							bw.lastStepAt = bx
							if not U.isAlive() then
								bw.phase = "WAITING_RESPAWN"
								bw.status = "Waiting for respawn"
								W.clearAnchor()
								return _F
							end
							if not W.claimOwnership("mob") then
								return _F
							end
							local by = U.getRoot()
							local bz = U.getHumanoid()
							if not by or not bz then
								return _F
							end
							if U.getFlag("MobBackOff", _F) then
								local bA = ((_tn(bz.Health) or 0) / _mx(_tn(bz.MaxHealth) or 100, 1)) * 100
								local bB = _tn(U.getFlag("MobBackOffAt", 25)) or 25
								local bC = _tn(U.getFlag("MobBackOffHealTo", 65)) or 65
								if not bw.backingOff and bA <= bB then
									bw.backingOff = _T
								elseif bw.backingOff and bA >= bC then
									bw.backingOff = _F
								end
								if bw.backingOff then
									bw.phase = "BACKOFF"
									bw.status = _sf("Healing (%.0f%% / %d%%)", bA, bC)
									local bD = _cf(by.Position + _vn(0, 35, 0))
									W.setAnchor(bD, 0)
									U.setStatus(bw.status)
									return _T
								end
							else
								bw.backingOff = _F
							end
							local bA = bw.target
							if bA and not M.isTargetAlive(bA) then
								bw.kills += 1
								bw.lastKillAt = bx
								bw.target = nil
								if U.getFlag("MobAutoLootDrops", _T) then
									M.lootNearbyDrops(45)
								end
							end
							if not bA or not U.getFlag("MobTargetLock", _T) or bx > bw.lockUntil then
								local bB = M.pickBestMob(by.Position)
								if bB then
									bA = bB
									bw.target = bB
									bw.lockUntil = bx + 12
								else
									bw.target = nil
								end
							end
							if not bA then
								bw.phase = "SCANNING"
								bw.status = "Scanning for mobs..."
								W.clearAnchor()
								U.setStatus("Mob Farm: Scanning")
								return _F
							end
							local bB = U.resolvePart(bA)
							if not bB then
								bw.target = nil
								return _F
							end
							local bC = W.computeFarmCFrame(
								bA,
								U.getFlag("MobFarmMode", "Behind"),
								U.getFlag("MobFarmDist", 5),
								U.getFlag("MobFarmOffX", 0),
								U.getFlag("MobFarmOffY", 2),
								U.getFlag("MobStayUnder", _F),
								U.getFlag("MobUnderDepth", 4)
							)
							if bC then
								W.setAnchor(bC, 0)
								W.teleportTo(bC, _F)
							end
							M.executeAttack(bB)
							local bD = U.safeFindFirstChildOfClass(bA, "Humanoid")
							local bE = bD and _sf("%d/%d", _mf(bD.Health), _mf(bD.MaxHealth)) or "?"
							bw.phase = "ENGAGE"
							bw.status = _sf("%s [%s]", _ts(W.getNPCIdentifier(bA) or bA.Name), bE)
							U.setStatus("Mob Farm: " .. bw.status)
							return _T
						end
						function M.refreshMobDropdown()
							local bt = W.getMobNames()
							U.safeSetValues("MobSelect", bt)
							return bt
						end
						function B.isBossModel(bt)
							if not W.isMobModel(bt) then
								return _F
							end
							local bu = U.safeFindFirstChildOfClass(bt, "Humanoid")
							if not bu then
								return _F
							end
							if (_tn(bu.MaxHealth) or 0) >= 500 then
								return _T
							end
							local bw = _ts(bt.Name):lower()
							return bw:find("boss") ~= nil or bw:find("cell") ~= nil or bw:find("king") ~= nil
						end
						function B.pickBestBoss()
							local bt, bu = nil, 0
							for _, bw in _ip(W.collectMobs(math.huge)) do
								if B.isBossModel(bw) then
									local bx = U.safeFindFirstChildOfClass(bw, "Humanoid")
									local mh = bx and (_tn(bx.MaxHealth) or 0) or 0
									if mh > bu then
										bu = mh
										bt = bw
									end
								end
							end
							return bt
						end
						function B.sendBossRewardWebhook(bt, bu)
							local bw = _ts(U.getFlag("BossRewardWebhook", "") or "")
							if #bw == 0 or not U.getFlag("BossWebhookEnabled", _F) then
								return _F
							end
							local bx = U.getHttpRequest()
							if type(bx) ~= "function" then
								return _F
							end
							local by = {}
							local bz = 15844367
							for bA, bB in _ip(bt) do
								local bC = _ts(bB.rarity or "Common")
								if bA == 1 then
									bz = D.RarityEmbedColor[bC] or 15844367
								end
								_tin(by, _sf("**%s** (%s)", _ts(bB.name or "Item"), bC))
							end
							if #by == 0 then
								_tin(by, "Boss defeated — reward drop recorded.")
							end
							local bA = {
								embeds = {
									{
										title = "Boss Reward — " .. _ts(bu or "The Veil Boss"),
										description = _tcc(by, "\n"),
										color = bz,
										footer = { text = "Katalyst | " .. (bm and bm.Name or "Player") },
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							local bB = U.safeJsonEncode(bA)
							if not bB then
								return _F
							end
							local ok = _pc(
								bx,
								{ Url = bw, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bB }
							)
							if ok then
								br.BossFSM.rewardsLogged += #bt
							end
							return ok
						end
						function B.initRewardWatchers()
							if br.BossWatchersInit then
								return
							end
							br.BossWatchersInit = _T
							local bt = U.safeFindFirstChild(workspace, "Drops", _F)
							if bt and bt.ChildRemoved and type(bt.ChildRemoved.Connect) == "function" then
								U.trackConn(bt.ChildRemoved:Connect(function(bu)
									if S.Unloaded then
										return
									end
									if not U.getFlag("BossWebhookEnabled", _F) then
										return
									end
									if bu and type(bu.IsA) == "function" and bu:IsA("Model") then
										local bw = bq.Rarity.getItemRarity(bu)
										_tin(br.PendingBossDrops, { name = bu.Name, rarity = bw, at = os.clock() })
									end
								end))
							end
							local bp = bm and U.safeFindFirstChild(bm, "Backpack", _F)
							if bp and bp.ChildAdded and type(bp.ChildAdded.Connect) == "function" then
								U.trackConn(bp.ChildAdded:Connect(function(bu)
									if S.Unloaded then
										return
									end
									if not U.getFlag("BossWebhookEnabled", _F) then
										return
									end
									if bu and type(bu.IsA) == "function" and bu:IsA("Tool") then
										if #br.PendingBossDrops > 0 then
											local bw = _trm(br.PendingBossDrops, 1)
											if bw and (os.clock() - (bw.at or 0)) <= 10 then
												B.sendBossRewardWebhook(
													{ { name = bu.Name, rarity = bq.Rarity.getItemRarity(bu) } },
													"Boss Drop"
												)
											end
										end
									end
								end))
							end
						end
						function B.stepBossFarm(bt)
							local bu = bt or U.getFlag("BossFarm", _F)
							local bw = br.BossFSM
							if not bu then
								if bw.phase ~= "IDLE" then
									bw.phase = "IDLE"
									bw.status = "Boss: Idle"
									bw.target = nil
									bw.emptySince = 0
									W.releaseOwnership("boss")
								end
								return _F
							end
							local bx = os.clock()
							if not bt and (bx - bw.lastStepAt < 0.14) then
								return _T
							end
							bw.lastStepAt = bx
							if not U.isAlive() then
								bw.phase = "WAITING_RESPAWN"
								bw.status = "Boss: Waiting respawn"
								W.clearAnchor()
								return _F
							end
							if not W.claimOwnership("boss") then
								return _F
							end
							local by = bw.target
							if by and not M.isTargetAlive(by) then
								local bz = by.Name
								bw.kills += 1
								bw.target = nil
								if U.getFlag("MobAutoLootDrops", _T) then
									M.lootNearbyDrops(55)
								end
								if U.getFlag("BossWebhookEnabled", _F) and #br.PendingBossDrops > 0 then
									local bA = {}
									for _, bB in _ip(br.PendingBossDrops) do
										_tin(bA, bB)
									end
									table.clear(br.PendingBossDrops)
									B.sendBossRewardWebhook(bA, bz)
								end
							end
							if not by then
								by = B.pickBestBoss()
								bw.target = by
							end
							if not by then
								bw.phase = "SCAN"
								bw.status = "Boss: None active"
								W.clearAnchor()
								if U.getFlag("BossAutoSummon", _F) and (bx - bw.lastSummonAt >= 4.0) then
									bw.lastSummonAt = bx
									local bz = W.findCellCrystal()
									if bz then
										local bA = U.resolvePart(bz)
										if bA then
											W.teleportTo(_cf(bA.Position + _vn(0, 4, 3)), _F)
										end
										U.firePromptSafe(bz)
									end
									if not U.fireRemote(D.RemoteNames.SummonBoss) then
										U.fireRemote(D.RemoteNames.SummonBoss, nil)
									end
								end
								if U.getFlag("BossHopOnEmpty", _F) then
									if bw.emptySince == 0 then
										bw.emptySince = bx
									elseif (bx - bw.emptySince) >= (_tn(U.getFlag("BossHopAfter", 45)) or 45) then
										bw.emptySince = 0
										W.hopServer("No active boss found")
									end
								else
									bw.emptySince = 0
								end
								return _F
							end
							bw.emptySince = 0
							bw.lastSeenAt = bx
							local bz = U.resolvePart(by)
							if not bz then
								bw.target = nil
								return _F
							end
							local cf = W.computeFarmCFrame(
								by,
								U.getFlag("BossFarmMode", "Behind"),
								U.getFlag("BossFarmDist", 8),
								U.getFlag("BossFarmOffX", 0),
								U.getFlag("BossFarmOffY", 4),
								U.getFlag("MobStayUnder", _F),
								U.getFlag("MobUnderDepth", 4)
							)
							if cf then
								W.setAnchor(cf, 0)
								W.teleportTo(cf, _F)
							end
							M.executeAttack(bz)
							local bA = U.safeFindFirstChildOfClass(by, "Humanoid")
							local bB = bA and _sf("%d/%d", _mf(bA.Health), _mf(bA.MaxHealth)) or "?"
							bw.phase = "ENGAGE"
							bw.status = _sf("%s [%s]", _ts(by.Name), bB)
							U.setStatus("Boss Farm: " .. bw.status)
							return _T
						end
						function M.pickTargetPlayer()
							local bt = _ts(U.getFlag("PlrFarmTarget", "") or "")
							if not bc or type(bc.GetPlayers) ~= "function" then
								return nil
							end
							local bu = U.getRoot()
							local bw, bx = nil, math.huge
							for _, by in _ip(bc:GetPlayers()) do
								if by ~= bm then
									local bz = by.Character
									if bz and M.isTargetAlive(bz) then
										if #bt == 0 or bt == "--" or by.Name == bt then
											local p = U.resolvePart(bz)
											if p then
												local d = bu and (p.Position - bu.Position).Magnitude or 0
												if d < bx then
													bx = d
													bw = by
												end
											end
										end
									end
								end
							end
							return bw
						end
						function M.stepPlayerFarm(bt)
							local bu = bt or U.getFlag("PlayerFarm", _F)
							local bw = br.PlayerFSM
							if not bu then
								if bw.phase ~= "IDLE" then
									bw.phase = "IDLE"
									bw.status = "Player Farm: Idle"
									bw.targetPlayer = nil
									W.releaseOwnership("player")
								end
								return _F
							end
							local bx = os.clock()
							if not bt and (bx - bw.lastStepAt < 0.12) then
								return _T
							end
							bw.lastStepAt = bx
							if not U.isAlive() then
								bw.phase = "WAITING_RESPAWN"
								bw.status = "Player Farm: Respawning"
								W.clearAnchor()
								return _F
							end
							if not W.claimOwnership("player") then
								return _F
							end
							local by = M.pickTargetPlayer()
							if not by or not by.Character then
								bw.phase = "SCAN"
								bw.status = "Player Farm: Target not alive"
								bw.targetPlayer = nil
								W.clearAnchor()
								return _F
							end
							bw.targetPlayer = by
							local bz = U.resolvePart(by.Character)
							if not bz then
								return _F
							end
							local cf = W.computeFarmCFrame(
								by.Character,
								U.getFlag("PlrFarmMode", "Behind"),
								U.getFlag("PlrFarmDist", 4),
								0,
								U.getFlag("PlrFarmOffY", 1),
								_F,
								0
							)
							if cf then
								W.setAnchor(cf, 0)
								W.teleportTo(cf, _F)
							end
							M.executeAttack(bz)
							bw.phase = "ENGAGE"
							bw.status = "Targeting " .. by.Name
							U.setStatus("Player Farm: " .. by.Name)
							return _T
						end
					end
					do
						local C = bq.Cell
						local U = bq.Utils
						local W = bq.World
						local M = bq.Mobs
						local D = bq.Data
						local br = bq.Runtime
						local function bs()
							for _, bt in _ip(W.collectMobs(math.huge)) do
								local bu = _ts(bt.Name):lower()
								local bw = U.safeFindFirstChildOfClass(bt, "Humanoid")
								if bu:find("cell") or (bw and (_tn(bw.MaxHealth) or 0) >= 1000) then
									return bt
								end
							end
							return nil
						end
						local function bt()
							local bu = W.findCellArena()
							for _, bw in _ip(W.collectChests()) do
								local bx = _ts(bw.Name):lower()
								if bx:find("cell") or bx:find("boss") then
									return bw
								end
								if bu then
									local ap = U.resolvePart(bu)
									local cp = U.resolvePart(bw)
									if ap and cp and (cp.Position - ap.Position).Magnitude <= 220 then
										return bw
									end
								end
							end
							return nil
						end
						function C.summonCellBossNow()
							local bu = W.findCellCrystal()
							local bw = _tn(U.getFlag("CellTweenSpeed", 120)) or 120
							if bu then
								local bx = U.resolvePart(bu)
								if bx then
									W.teleportTo(_cf(bx.Position + _vn(0, 4, 3)), _T, bw, function()
										return S.Unloaded
									end)
								end
								U.firePromptSafe(bu)
							end
							local bx = U.fireRemote(D.RemoteNames.SummonBoss, nil)
							if not bx then
								bx = U.fireRemote(D.RemoteNames.SummonBoss)
							end
							if not bx and not bu then
								U.notifyMissingRemote(D.RemoteNames.SummonBoss, "Cell of Life")
								return _F
							end
							br.CellFSM.lastSummonAt = os.clock()
							U.notify("Cell of Life", "Triggered Cell of Life boss summon", 3)
							return _T
						end
						function C.stepCellFarm(bu)
							local bw = bu or U.getFlag("CellFarm", _F)
							local bx = br.CellFSM
							if not bw then
								if bx.phase ~= "IDLE" then
									bx.phase = "IDLE"
									bx.status = "Cell: Idle"
									bx.target = nil
									W.cancelTween()
									W.releaseOwnership("cell")
								end
								return _F
							end
							local by = os.clock()
							if not bu and (by - bx.lastStepAt < 0.25) then
								return _T
							end
							bx.lastStepAt = by
							if not U.isAlive() then
								bx.phase = "WAITING_RESPAWN"
								bx.status = "Cell: Waiting respawn"
								W.clearAnchor()
								return _F
							end
							if not W.claimOwnership("cell") then
								return _F
							end
							local bz = U.getRoot()
							if bz and not bx.returnCFrame then
								bx.returnCFrame = bz.CFrame
							end
							local bA = _tn(U.getFlag("CellTweenSpeed", 120)) or 120
							local bB = bs()
							if bB and M.isTargetAlive(bB) then
								bx.target = bB
								bx.phase = "FIGHT_BOSS"
								local bC = U.resolvePart(bB)
								local cf = W.computeFarmCFrame(
									bB,
									U.getFlag("BossFarmMode", "Behind"),
									U.getFlag("BossFarmDist", 8),
									U.getFlag("BossFarmOffX", 0),
									U.getFlag("BossFarmOffY", 4),
									_F,
									0
								)
								if cf then
									local bD = bz and (cf.Position - bz.Position).Magnitude or 0
									if bD > 40 then
										W.teleportTo(cf, _T, bA, function()
											return not U.getFlag("CellFarm", _F) or not M.isTargetAlive(bB)
										end)
									else
										W.setAnchor(cf, 0)
										W.teleportTo(cf, _F)
									end
								end
								if bC then
									M.executeAttack(bC)
								end
								local bD = U.safeFindFirstChildOfClass(bB, "Humanoid")
								bx.status = _sf("Fighting %s [%d]", bB.Name, bD and _mf(bD.Health) or 0)
								U.setStatus("Cell Farm: " .. bx.status)
								return _T
							end
							if bx.target and not M.isTargetAlive(bx.target) then
								bx.clears += 1
								bx.target = nil
								bx.chestWaitAt = by
								U.setExecEnvValue("_cellChestWait", tick())
							end
							if U.getFlag("CellAutoLootChest", _T) then
								local bC = bt()
								if bC then
									local bD = U.resolvePart(bC)
									if bD then
										bx.phase = "LOOT_CHEST"
										bx.status = "Gliding to Cell reward chest"
										U.setStatus("Cell Farm: Looting chest")
										W.teleportTo(_cf(bD.Position + _vn(0, 1, 0)), _T, bA, function()
											return not U.getFlag("CellFarm", _F)
										end)
										if not U.firePromptSafe(bC) then
											U.fireRemote(D.RemoteNames.OpenChest, bC)
										end
										M.lootNearbyDrops(65)
										return _T
									end
								end
							end
							local bC = W.findCellCrystal()
							if bC and U.getFlag("CellAutoSummon", _T) then
								local bD = _mx(3, _tn(U.getFlag("CellMaxWait", 25)) or 25)
								if by - bx.lastSummonAt >= 3.5 then
									bx.phase = "SUMMON_CRYSTAL"
									bx.status = "Summoning Cell boss..."
									U.setStatus("Cell Farm: Summoning")
									local p = U.resolvePart(bC)
									if p then
										W.teleportTo(_cf(p.Position + _vn(0, 4, 3)), _T, bA, function()
											return not U.getFlag("CellFarm", _F)
										end)
									end
									U.firePromptSafe(bC)
									if not U.fireRemote(D.RemoteNames.SummonBoss, nil) then
										U.fireRemote(D.RemoteNames.SummonBoss)
									end
									bx.lastSummonAt = by
									return _T
								elseif by - bx.lastSummonAt < bD then
									bx.phase = "WAIT_SPAWN"
									bx.status = "Waiting for Cell boss spawn"
									return _T
								end
							end
							local bD = W.findCellArena()
							if bD then
								local bE = U.resolvePart(bD)
								if bE then
									bx.phase = "NAV_ARENA"
									bx.status = "Moving to Cell of Life Arena"
									W.teleportTo(_cf(bE.Position + _vn(0, 6, 0)), _T, bA, function()
										return not U.getFlag("CellFarm", _F)
									end)
									return _T
								end
							end
							bx.phase = "IDLE_WAIT"
							bx.status = "Cell arena not loaded in workspace"
							W.clearAnchor()
							return _F
						end
					end
					do
						local R = bq.Rarity
						local T = bq.Trinkets
						local Ch = bq.Chests
						local U = bq.Utils
						local W = bq.World
						local D = bq.Data
						local br = bq.Runtime
						function R.getItemRarity(bs)
							if not bs then
								return "Common"
							end
							if type(a6.getItemRarity) == "function" then
								local ok, bt = _pc(a6.getItemRarity, bs)
								if ok and type(bt) == "string" and #bt > 0 then
									return bt
								end
							end
							local bt = U.safeGetAttribute(bs, "Rarity")
							if type(bt) == "string" and #bt > 0 then
								return bt
							end
							local bu = U.safeFindFirstChild(bs, "Rarity", _F)
							if
								bu
								and type(bu.IsA) == "function"
								and bu:IsA("StringValue")
								and type(bu.Value) == "string"
								and #bu.Value > 0
							then
								return bu.Value
							end
							return "Common"
						end
						function R.getRarityRank(bs)
							return D.RarityRank[_ts(bs or "Common")] or 1
						end
						function R.collectDropModel(bs)
							if not bs or not bs.Parent then
								return _F
							end
							local bt = U.safeFindFirstChild(bs, "Argument", _F)
							local bu = nil
							if bt and type(bt.IsA) == "function" and bt:IsA("StringValue") then
								bu = bt.Value
							end
							local bw = _F
							if bu and #bu > 0 then
								bw = U.fireRemote(D.RemoteNames.InteractPrompt, bu, bs)
							end
							if not bw then
								bw = U.firePromptSafe(bs)
							end
							if not bw then
								bw = U.fireRemote(D.RemoteNames.InteractPrompt, bs)
							end
							return bw
						end
						function R.sendRarityWebhook(bs)
							local bt = _ts(U.getFlag("RFWebhook", "") or "")
							if #bt == 0 or not U.getFlag("RFWebhookEnabled", _F) then
								return _F
							end
							U.setExecEnvValue("_rfWebhookUrl", bt)
							local bu = U.getHttpRequest()
							if type(bu) ~= "function" then
								return _F
							end
							local bw = bs or {}
							if #bw == 0 then
								return _F
							end
							local bx = {}
							local by = 16777215
							for bz, bA in _ip(bw) do
								local bB = _ts(bA.rarity or "Common")
								if bz == 1 then
									by = D.RarityEmbedColor[bB] or 16777215
								end
								_tin(bx, _sf("**%s** (%s)", _ts(bA.name or "Drop"), bB:lower()))
							end
							local bz = #bw
							local bA = bz > 1 and "s" or ""
							local bB = {
								embeds = {
									{
										title = _sf("Rarity Farm — %d Item%s Found", bz, bA),
										description = _tcc(bx, "\n"),
										color = by,
										footer = { text = "Katalyst | " .. (bm and bm.Name or "Player") },
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							local bC = U.safeJsonEncode(bB)
							if not bC then
								return _F
							end
							local ok = _pc(
								bu,
								{ Url = bt, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bC }
							)
							if ok then
								br.RarityFSM.webhookSent += 1
							end
							return ok
						end
						function R.scanDropsByRarity(bs)
							local bt = type(bs) == "table" and bs or U.getFlag("RarityFarmTargets", {})
							local bu = bt.All == _T or next(bt) == nil
							local bw = {}
							for _, bx in _ip(W.collectDrops()) do
								local by = R.getItemRarity(bx)
								if bu or bt[by] then
									local bz = U.safeFindFirstChild(bx, "Handle", _F) or U.resolvePart(bx)
									if bz then
										_tin(
											bw,
											{ model = bx, name = bx.Name, rarity = by, part = bz, pos = bz.Position }
										)
									end
								end
							end
							table.sort(bw, function(a, b)
								return R.getRarityRank(a.rarity) > R.getRarityRank(b.rarity)
							end)
							return bw
						end
						function R.stepRarityFarm(bs)
							local bt = bs or U.getFlag("RarityFarm", _F)
							local bu = br.RarityFSM
							if not bt then
								if bu.phase ~= "IDLE" then
									bu.phase = "IDLE"
									bu.status = "Rarity: Idle"
									bu.emptySince = 0
									W.releaseOwnership("rarity")
								end
								return _F
							end
							local bw = os.clock()
							if not bs and (bw - bu.lastStepAt < 0.35) then
								return _T
							end
							bu.lastStepAt = bw
							if not U.isAlive() then
								if U.getFlag("AutoSpawn", _F) then
									R.tryAutoSpawn()
								end
								bu.phase = "WAITING_RESPAWN"
								bu.status = "Rarity: Waiting spawn"
								return _F
							end
							if not W.claimOwnership("rarity") then
								return _F
							end
							local bx = R.scanDropsByRarity(U.getFlag("RarityFarmTargets", {}))
							if #bx == 0 then
								bu.phase = "SCAN"
								bu.status = "Rarity: No matching drops"
								W.clearAnchor()
								if U.getFlag("RFHopWhenEmpty", _F) then
									if bu.emptySince == 0 then
										bu.emptySince = bw
									elseif (bw - bu.emptySince) >= (_tn(U.getFlag("RFHopDelay", 20)) or 20) then
										bu.emptySince = 0
										W.hopServer("No matching rarity drops in server")
									end
								else
									bu.emptySince = 0
								end
								return _F
							end
							bu.emptySince = 0
							bu.phase = "COLLECT"
							local by = {}
							local bz = 5
							for i = 1, _mn(#bx, bz) do
								local bA = bx[i]
								if bA.model and bA.model.Parent and bA.part then
									local cf = _cf(bA.part.Position + _vn(0, -1, 0))
									W.setAnchor(cf, 0)
									W.teleportTo(cf, _F)
									R.collectDropModel(bA.model)
									bu.foundCount += 1
									_tin(by, { name = bA.name, rarity = bA.rarity })
									_tin(bu.recentLog, 1, _sf("[%s] %s", bA.rarity, bA.name))
									if #bu.recentLog > 12 then
										_trm(bu.recentLog)
									end
								end
							end
							if #by > 0 then
								bu.status = _sf("Collected %d rare drop(s)", #by)
								U.setStatus("Rarity Farm: " .. bu.status)
								R.sendRarityWebhook(by)
							end
							return #by > 0
						end
						function R.tryAutoSpawn()
							local bs = _ts(U.getFlag("RFAutoSlot", "1") or "1")
							local bt = U.fireRemote("SpawnCharacter", bs)
							if not bt then
								bt = U.fireRemote("LoadSlot", bs)
							end
							if U.fireRemote(D.RemoteNames.Customize, "Close") then
								U.fireRemote(D.RemoteNames.CustomizeAck, _T)
							end
							return bt
						end
						function R.stepAutoPickup()
							if not U.getFlag("AutoPickup", _F) then
								return _F
							end
							local bs = os.clock()
							if bs - br.PickupFSM.lastStepAt < 0.25 then
								return _F
							end
							br.PickupFSM.lastStepAt = bs
							local bt = U.getRoot()
							if not bt then
								return _F
							end
							local bu = _tn(U.getFlag("AutoPickupRange", 45)) or 45
							local bw = U.getFlag("AutoPickupRarities", {})
							local bx = type(bw) == "table" and next(bw) ~= nil and not bw.All
							local by = 0
							for _, bz in _ip(W.collectDrops()) do
								local bA = br.DropCooldowns[bz]
								if not bA or (bs - bA) >= 1.0 then
									local bB = R.getItemRarity(bz)
									if not bx or bw[bB] then
										local p = U.resolvePart(bz)
										if p and (p.Position - bt.Position).Magnitude <= bu then
											br.DropCooldowns[bz] = bs
											if R.collectDropModel(bz) then
												by += 1
												br.PickupFSM.pickedCount += 1
											end
										end
									end
								end
							end
							return by > 0
						end
						function T.matchesTrinketFilter(bs)
							local bt = U.getFlag("TrinketFilter", {})
							if type(bt) == "table" then
								if next(bt) == nil or bt.All then
									return _T
								end
								return bt[bs.Name] == _T or bt[R.getItemRarity(bs)] == _T
							elseif type(bt) == "string" and #bt > 0 then
								local bu = U.parseCSVSet(bt)
								if next(bu) == nil then
									return _T
								end
								return bu[_ts(bs.Name):lower()] == _T
							end
							return _T
						end
						function T.stepTrinketFarm(bs)
							local bt = bs or U.getFlag("TrinketFarm", _F)
							local bu = br.TrinketFSM
							if not bt then
								if bu.phase ~= "IDLE" then
									bu.phase = "IDLE"
									bu.status = "Trinkets: Idle"
									bu.emptySince = 0
									W.releaseOwnership("trinket")
								end
								return _F
							end
							local bw = os.clock()
							if not bs and (bw - bu.lastStepAt < 0.35) then
								return _T
							end
							bu.lastStepAt = bw
							if not U.isAlive() then
								bu.phase = "WAITING_RESPAWN"
								bu.status = "Trinkets: Respawning"
								return _F
							end
							if not W.claimOwnership("trinket") then
								return _F
							end
							local bx = U.getRoot()
							if not bx then
								return _F
							end
							local by = _tn(U.getFlag("TrinketMaxDist", 4000)) or 4000
							local bz, bA, bB = nil, nil, math.huge
							for _, tr in _ip(W.collectTrinkets()) do
								local cd = br.TrinketCooldowns[tr]
								if (not cd or (bw - cd) >= 2.0) and T.matchesTrinketFilter(tr) then
									local p = U.resolvePart(tr)
									if p then
										local d = (p.Position - bx.Position).Magnitude
										if d <= by and d < bB then
											bB = d
											bz = tr
											bA = p
										end
									end
								end
							end
							if not bz or not bA then
								bu.phase = "SCAN"
								bu.status = "Trinkets: None nearby"
								W.clearAnchor()
								if U.getFlag("TrinketHopWhenEmpty", _F) then
									if bu.emptySince == 0 then
										bu.emptySince = bw
									elseif (bw - bu.emptySince) >= 12 then
										bu.emptySince = 0
										W.hopServer("No trinket spawns remaining")
									end
								else
									bu.emptySince = 0
								end
								return _F
							end
							bu.emptySince = 0
							local bC = _ts(U.getFlag("TrinketApproachMode", "Below") or "Below")
							local bD = _ma(_tn(U.getFlag("TrinketUnderOffset", 3)) or 3)
							local bE = bC == "Above" and _vn(0, bD, 0) or _vn(0, -bD, 0)
							local cf = _cf(bA.Position + bE)
							W.setAnchor(cf, 0)
							W.teleportTo(cf, _F)
							br.TrinketCooldowns[bz] = bw
							if U.firePromptSafe(bz) then
								bu.collectedCount += 1
							else
								U.fireRemote(D.RemoteNames.InteractPrompt, bz)
							end
							bu.phase = "COLLECT"
							bu.status = "Trinket: " .. _ts(bz.Name)
							U.setStatus("Trinket Farm: " .. _ts(bz.Name))
							return _T
						end
						function Ch.stepChestFarm(bs)
							local bt = bs or U.getFlag("ChestFarm", _F)
							local bu = br.ChestFSM
							if not bt then
								if bu.phase ~= "IDLE" then
									bu.phase = "IDLE"
									bu.status = "Chests: Idle"
									bu.emptySince = 0
									W.releaseOwnership("chest")
								end
								return _F
							end
							local bw = os.clock()
							if not bs and (bw - bu.lastStepAt < 0.4) then
								return _T
							end
							bu.lastStepAt = bw
							if not U.isAlive() then
								bu.phase = "WAITING_RESPAWN"
								bu.status = "Chests: Respawning"
								return _F
							end
							if not W.claimOwnership("chest") then
								return _F
							end
							local bx = U.getRoot()
							if not bx then
								return _F
							end
							local by, bz, bA = nil, nil, math.huge
							for _, ch in _ip(W.collectChests()) do
								local bB = br.OpenedChests[ch]
								if not bB or (bw - bB) >= 8.0 then
									local p = U.resolvePart(ch)
									if p then
										local d = (p.Position - bx.Position).Magnitude
										if d < bA then
											bA = d
											by = ch
											bz = p
										end
									end
								end
							end
							if not by or not bz then
								bu.phase = "SCAN"
								bu.status = "Chests: None available"
								W.clearAnchor()
								if U.getFlag("ChestHopWhenEmpty", _F) then
									if bu.emptySince == 0 then
										bu.emptySince = bw
									elseif (bw - bu.emptySince) >= 12 then
										bu.emptySince = 0
										W.hopServer("No unopened chests remaining")
									end
								else
									bu.emptySince = 0
								end
								return _F
							end
							bu.emptySince = 0
							local bB = _ts(U.getFlag("ChestApproachMode", "Above") or "Above")
							local bC = bB == "Below" and _vn(0, -3, 0) or _vn(0, 3, 2)
							local cf = _cf(bz.Position + bC)
							W.setAnchor(cf, 0)
							W.teleportTo(cf, _F)
							br.OpenedChests[by] = bw
							if not U.firePromptSafe(by) then
								if not U.fireRemote(D.RemoteNames.OpenChest, by) then
									U.fireRemote("OpenChest", by)
								end
							end
							bu.openedCount += 1
							bu.phase = "OPEN"
							bu.status = "Opened " .. _ts(by.Name)
							U.setStatus("Chest Farm: " .. _ts(by.Name))
							return _T
						end
					end
					do
						local br = bq.Inventory
						local bs = bq.Shop
						local U = bq.Utils
						local W = bq.World
						local R = bq.Rarity
						local D = bq.Data
						local bt = bq.Runtime
						function br.isToolProtected(bu, bw)
							if not bu then
								return _T
							end
							if bw and U.safeGetAttribute(bu, "Favorited") == _T then
								return _T
							end
							if U.safeFindFirstChild(bu, "CannotBeDropped", _F) then
								return _T
							end
							local bx = U.parseCSVSet(U.getFlag("InventoryKeepNames", ""))
							if bx[_ts(bu.Name):lower()] then
								return _T
							end
							return _F
						end
						function br.collectMatchingTools(bu, bw)
							if type(bu) ~= "table" or next(bu) == nil then
								return {}
							end
							local bp = bm and U.safeFindFirstChild(bm, "Backpack", _F)
							if not bp then
								return {}
							end
							local bx = bu.All == _T
							local by = {}
							for _, bz in _ip(U.safeGetChildren(bp)) do
								if bz and type(bz.IsA) == "function" and bz:IsA("Tool") then
									if not br.isToolProtected(bz, bw) then
										local bA = R.getItemRarity(bz)
										if bx or bu[bA] then
											_tin(by, bz)
										end
									end
								end
							end
							return by
						end
						function br.getInventorySummary()
							local bp = bm and U.safeFindFirstChild(bm, "Backpack", _F)
							local bu = {}
							local bw = 0
							local bx = 0
							if bp then
								for _, by in _ip(U.safeGetChildren(bp)) do
									if by and type(by.IsA) == "function" and by:IsA("Tool") then
										bw += 1
										local bz = R.getItemRarity(by)
										bu[bz] = (bu[bz] or 0) + 1
										if br.isToolProtected(by, _T) then
											bx += 1
										end
									end
								end
							end
							local by = _sf("Backpack: %d tools (%d protected)", bw, bx)
							bt.InventoryFSM.lastSummary = by
							return { total = bw, protected = bx, counts = bu, summary = by }
						end
						function br.sellSelectedItems(bu)
							local bw = U.getFlag("SellRarities", {})
							local bx = U.getFlag("AutoSellKeepFavorited", _T)
							local by = br.collectMatchingTools(bw, bx)
							if #by == 0 then
								if bu then
									U.notify("Auto Sell", "No matching sellable tools in Backpack", 2)
								end
								return 0
							end
							if U.getFlag("AutoSellVisitMerchant", _T) then
								local bz = _ts(U.getFlag("NPCShopTarget", "Clement, Merchant") or "Clement, Merchant")
								local bA, bB = W.findMerchantNPC(bz)
								if bB then
									local bC = U.getRoot()
									local bD = bC and (bB.Position - bC.Position).Magnitude or 999
									if bD > 18 then
										W.teleportTo(_cf(bB.Position + _vn(2, 0, 2)), _F)
									end
									if bA then
										U.firePromptSafe(bA)
									end
								elseif bu then
									U.notify("Auto Sell", "Merchant NPC not loaded; firing remote directly", 2)
								end
							end
							local bz = U.findRemote(D.RemoteNames.SellItems)
							if not bz then
								if bu then
									U.notifyMissingRemote(D.RemoteNames.SellItems, "Auto Sell")
								end
								return 0
							end
							local bA = {}
							for _, t in _ip(by) do
								_tin(bA, t.Name)
							end
							local ok = U.fireRemote(D.RemoteNames.SellItems, bA)
							if ok then
								bt.InventoryFSM.soldCount += #bA
								if U.getFlag("ShopAutoCloseDialog", _F) then
									bs.closeAllDialogues()
								end
								if bu then
									U.notify("Auto Sell", "Sold " .. _ts(#bA) .. " item(s)", 2)
								end
								return #bA
							end
							return 0
						end
						function br.trashSelectedItems(bu)
							local bw = U.getFlag("TrashRarities", {})
							local bx = U.getFlag("AutoTrashKeepFavorited", _T)
							local by = br.collectMatchingTools(bw, bx)
							if #by == 0 then
								if bu then
									U.notify("Auto Trash", "No matching trashable tools in Backpack", 2)
								end
								return 0
							end
							local bz = U.findRemote(D.RemoteNames.TrashItems)
							if not bz then
								if bu then
									U.notifyMissingRemote(D.RemoteNames.TrashItems, "Auto Trash")
								end
								return 0
							end
							local bA = {}
							for _, t in _ip(by) do
								_tin(bA, t.Name)
							end
							local ok = U.fireRemote(D.RemoteNames.TrashItems, bA)
							if ok then
								bt.InventoryFSM.trashedCount += #bA
								if bu then
									U.notify("Auto Trash", "Trashed " .. _ts(#bA) .. " item(s)", 2)
								end
								return #bA
							end
							return 0
						end
						function br.stepAutoSell()
							if not U.getFlag("AutoSell", _F) then
								return _F
							end
							local bu = os.clock()
							local bw = _mx(1.0, _tn(U.getFlag("AutoSellInterval", 3.0)) or 3.0)
							if bu - bt.InventoryFSM.lastSellAt < bw then
								return _F
							end
							bt.InventoryFSM.lastSellAt = bu
							return br.sellSelectedItems(_F) > 0
						end
						function br.stepAutoTrash()
							if not U.getFlag("AutoTrash", _F) then
								return _F
							end
							local bu = os.clock()
							local bw = _mx(1.0, _tn(U.getFlag("AutoTrashInterval", 3.0)) or 3.0)
							if bu - bt.InventoryFSM.lastTrashAt < bw then
								return _F
							end
							bt.InventoryFSM.lastTrashAt = bu
							return br.trashSelectedItems(_F) > 0
						end
						function bs.closeAllDialogues()
							U.fireRemote(D.RemoteNames.Dialog, "Close")
							U.fireRemote(D.RemoteNames.Dialog, "close")
							U.fireRemote(D.RemoteNames.Customize, "Close")
							U.fireRemote(D.RemoteNames.CustomizeAck, _T)
						end
						function bs.respondDialogue(bu)
							local bw = _tn(bu) or 1
							if not U.fireRemote(D.RemoteNames.Dialog, "RESPONSE", bw) then
								U.notifyMissingRemote(D.RemoteNames.Dialog, "Dialogue")
								return _F
							end
							return _T
						end
						function bs.openNearestOrSelectedMerchant()
							local bu = _ts(U.getFlag("NPCShopTarget", "Clement, Merchant") or "Clement, Merchant")
							local bw, bx = W.findMerchantNPC(bu)
							if not bw or not bx then
								U.notify("NPC Shop", "Merchant '" .. bu .. "' not found in workspace", 3)
								return _F
							end
							W.teleportTo(_cf(bx.Position + _vn(0, 2, 4), bx.Position), _F)
							U.firePromptSafe(bw)
							local by = W.getNPCIdentifier(bw)
							local bz, ok = U.invokeRemote(D.RemoteNames.RequestShop, by)
							if ok and type(bz) == "table" then
								bt.ShopFSM.lastCatalogAt = os.clock()
								bt.ShopFSM.lastMerchant = _ts(by or bu)
								bt.ShopFSM.catalogItems = bz
								bt.ShopFSM.lastCatalogCount = #bz
							end
							return _T
						end
						function bs.fetchCatalog(bu)
							local bw = _ts(U.getFlag("NPCShopTarget", "Clement, Merchant") or "Clement, Merchant")
							local bx = W.findMerchantNPC(bw)
							local by = bx and W.getNPCIdentifier(bx) or bw
							local bz = U.findRemote(D.RemoteNames.RequestShop)
							if not bz then
								if bu then
									U.notifyMissingRemote(D.RemoteNames.RequestShop, "Shop Catalog")
								end
								return {}
							end
							local bA, ok = U.invokeRemote(D.RemoteNames.RequestShop, by)
							if not ok or type(bA) ~= "table" then
								if bu then
									U.notify("Shop Catalog", "Catalog empty or unavailable for " .. _ts(by), 3)
								end
								return {}
							end
							local bB = _ts(U.getFlag("ShopCatalogFilter", "") or ""):lower()
							local bC = {}
							for k, v in _pr(bA) do
								local bD = type(v) == "table" and _ts(v.Name or v.name or k) or _ts(v or k)
								if #bB == 0 or bD:lower():find(bB, 1, _T) then
									_tin(bC, bD)
								end
							end
							table.sort(bC)
							bt.ShopFSM.lastCatalogAt = os.clock()
							bt.ShopFSM.lastMerchant = _ts(by)
							bt.ShopFSM.catalogItems = bC
							bt.ShopFSM.lastCatalogCount = #bC
							if bu then
								U.notify("Shop Catalog", _sf("%s: %d catalog entry(s)", _ts(by), #bC), 3)
							end
							return bC
						end
					end
					do
						local P = bq.Priority
						local U = bq.Utils
						local W = bq.World
						local D = bq.Data
						local br = bq.Runtime
						local bs = { Cell = _T, Boss = _T, Rarity = _T, Chest = _T, Trinket = _T, Mob = _T }
						function P.getOrderedTasks()
							local bt = _ts(U.getFlag("FarmPriorityOrder", "") or "")
							local bu = U.parseCSVList(bt)
							local bw = {}
							local bx = {}
							for _, by in _ip(bu) do
								local bz = by:sub(1, 1):upper() .. by:sub(2):lower()
								if bs[bz] and not bx[bz] then
									bx[bz] = _T
									_tin(bw, bz)
								end
							end
							for _, by in _ip(D.DefaultPriorityOrder) do
								if not bx[by] then
									bx[by] = _T
									_tin(bw, by)
								end
							end
							return bw
						end
						function P.hasWork(bt)
							if bt == "Cell" then
								return W.findCellArena() ~= nil or W.findCellCrystal() ~= nil
							elseif bt == "Boss" then
								return bq.Bosses.pickBestBoss() ~= nil
							elseif bt == "Rarity" then
								return #(bq.Rarity.scanDropsByRarity(U.getFlag("RarityFarmTargets", {}))) > 0
							elseif bt == "Chest" then
								return #W.collectChests() > 0
							elseif bt == "Trinket" then
								return #W.collectTrinkets() > 0
							elseif bt == "Mob" then
								return bq.Mobs.pickBestMob(nil) ~= nil
							end
							return _F
						end
						function P.runTask(bt)
							if bt == "Cell" then
								return bq.Cell.stepCellFarm(_T)
							elseif bt == "Boss" then
								return bq.Bosses.stepBossFarm(_T)
							elseif bt == "Rarity" then
								return bq.Rarity.stepRarityFarm(_T)
							elseif bt == "Chest" then
								return bq.Chests.stepChestFarm(_T)
							elseif bt == "Trinket" then
								return bq.Trinkets.stepTrinketFarm(_T)
							elseif bt == "Mob" then
								return bq.Mobs.stepMobFarm(_T)
							end
							return _F
						end
						function P.resetPriority()
							local bt = br.PriorityFSM
							bt.phase = "IDLE"
							bt.status = "Off"
							bt.activeTask = nil
							bt.taskStartedAt = 0
							bt.cycles = 0
							W.clearAnchor()
							W.releaseOwnership(nil)
						end
						function P.stepPriority(bt)
							local bu = bt or U.getFlag("FarmPriorityEnabled", _F)
							local bw = br.PriorityFSM
							if not bu then
								if bw.phase ~= "IDLE" then
									P.resetPriority()
								end
								return _F
							end
							local bx = os.clock()
							if not bt and (bx - bw.lastStepAt < 0.2) then
								return _T
							end
							bw.lastStepAt = bx
							if not U.isAlive() then
								bw.phase = "WAITING_RESPAWN"
								bw.status = "Waiting for respawn"
								W.clearAnchor()
								return _F
							end
							local by = U.getFlag("FarmPriorityStayOnTarget", _T)
							local bz = _tn(U.getFlag("FarmPriorityMaxLock", 45)) or 45
							if bw.activeTask and by and (bx - bw.taskStartedAt) < bz then
								if P.hasWork(bw.activeTask) and P.runTask(bw.activeTask) then
									bw.phase = "RUNNING"
									bw.status = "Active: " .. bw.activeTask
									U.setStatus("Priority: " .. bw.activeTask)
									return _T
								end
							end
							for _, bA in _ip(P.getOrderedTasks()) do
								if P.hasWork(bA) then
									if bw.activeTask ~= bA then
										bw.activeTask = bA
										bw.taskStartedAt = bx
										bw.lastSwitchAt = bx
									end
									if P.runTask(bA) then
										bw.phase = "RUNNING"
										bw.cycles += 1
										bw.status = "Active: " .. bA
										U.setStatus("Priority: " .. bA)
										return _T
									end
								end
							end
							bw.activeTask = nil
							bw.phase = "WAITING"
							bw.status = "No priority target active"
							W.clearAnchor()
							U.setStatus("Priority: Idle")
							return _F
						end
					end
					do
						local U = bq.Utils
						local M = bq.Mobs
						local B = bq.Bosses
						local C = bq.Cell
						local R = bq.Rarity
						local P = bq.Priority
						local W = bq.World
						local D = bq.Data
						local br = bq.Runtime
						if bn and type(bn.AddGroupbox) == "function" then
							local bs = bn:AddGroupbox("Mob & Boss Extended", "sliders")
							bq.UI.MobStatsLabel = bs:AddLabel("Mob Kills: 0 | State: Idle")
							bq.UI.BossStatsLabel = bs:AddLabel("Boss Kills: 0 | Rewards: 0")
							if U.hasControl("MobFarmOffX") then
								bs:AddSlider("MobFarmOffX", {
									Text = "Mob X Offset",
									Default = a_.MobFarmOffX,
									Min = -15,
									Max = 15,
									Decimals = 0,
									Callback = function(v)
										a_.MobFarmOffX = _tn(v) or 0
									end,
								})
							end
							if U.hasControl("MobTargetLock") then
								bs:AddToggle("MobTargetLock", {
									Text = "Lock Onto Current Mob",
									Description = "Finishes current mob before switching targets",
									Default = a_.MobTargetLock,
									Callback = function(v)
										a_.MobTargetLock = v and _T or _F
									end,
								})
							end
							if U.hasControl("MobAutoEquip") then
								bs:AddToggle("MobAutoEquip", {
									Text = "Auto Equip Weapon",
									Default = a_.MobAutoEquip,
									Callback = function(v)
										a_.MobAutoEquip = v and _T or _F
									end,
								})
							end
							if U.hasControl("MobUseBeam") then
								bs:AddToggle("MobUseBeam", {
									Text = "Use R Beam While Farming",
									Default = a_.MobUseBeam,
									Callback = function(v)
										a_.MobUseBeam = v and _T or _F
									end,
								})
							end
							if U.hasControl("MobAutoLootDrops") then
								bs:AddToggle("MobAutoLootDrops", {
									Text = "Auto Loot Drops On Kill",
									Default = a_.MobAutoLootDrops,
									Callback = function(v)
										a_.MobAutoLootDrops = v and _T or _F
									end,
								})
							end
							if U.hasControl("MobMaxDist") then
								bs:AddSlider("MobMaxDist", {
									Text = "Max Mob Search Range",
									Default = a_.MobMaxDist,
									Min = 100,
									Max = 5000,
									Decimals = 0,
									Callback = function(v)
										a_.MobMaxDist = _tn(v) or 2000
									end,
								})
							end
							if U.hasControl("MobStayUnder") then
								bs:AddToggle("MobStayUnder", {
									Text = "Stay Underneath Target",
									Default = a_.MobStayUnder,
									Callback = function(v)
										a_.MobStayUnder = v and _T or _F
									end,
								})
							end
							if U.hasControl("MobUnderDepth") then
								bs:AddSlider("MobUnderDepth", {
									Text = "Underneath Depth",
									Default = a_.MobUnderDepth,
									Min = 2,
									Max = 14,
									Decimals = 0,
									Callback = function(v)
										a_.MobUnderDepth = _tn(v) or 4
									end,
								})
							end
							if U.hasControl("MobBackOff") then
								bs:AddToggle("MobBackOff", {
									Text = "Back Off When Low HP",
									Default = a_.MobBackOff,
									Callback = function(v)
										a_.MobBackOff = v and _T or _F
									end,
								})
							end
							if U.hasControl("MobBackOffAt") then
								bs:AddSlider("MobBackOffAt", {
									Text = "Back Off HP %",
									Default = a_.MobBackOffAt,
									Min = 5,
									Max = 75,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										a_.MobBackOffAt = _tn(v) or 25
									end,
								})
							end
							if U.hasControl("MobBackOffHealTo") then
								bs:AddSlider("MobBackOffHealTo", {
									Text = "Resume Fight HP %",
									Default = a_.MobBackOffHealTo,
									Min = 25,
									Max = 99,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										a_.MobBackOffHealTo = _tn(v) or 65
									end,
								})
							end
							if U.hasControl("BossFarmMode") then
								bs:AddDropdown("BossFarmMode", {
									Text = "Boss Position Mode",
									Values = { "Behind", "Above", "Below" },
									Default = a_.BossFarmMode,
									Callback = function(v)
										if type(v) == "string" then
											a_.BossFarmMode = v
										end
									end,
								})
							end
							if U.hasControl("BossFarmOffX") then
								bs:AddSlider("BossFarmOffX", {
									Text = "Boss X Offset",
									Default = a_.BossFarmOffX,
									Min = -15,
									Max = 15,
									Decimals = 0,
									Callback = function(v)
										a_.BossFarmOffX = _tn(v) or 0
									end,
								})
							end
							if U.hasControl("BossFarmOffY") then
								bs:AddSlider("BossFarmOffY", {
									Text = "Boss Height Offset",
									Default = a_.BossFarmOffY,
									Min = -15,
									Max = 25,
									Decimals = 0,
									Callback = function(v)
										a_.BossFarmOffY = _tn(v) or 4
									end,
								})
							end
							if U.hasControl("BossAutoSummon") then
								bs:AddToggle("BossAutoSummon", {
									Text = "Auto Summon Boss",
									Default = a_.BossAutoSummon,
									Callback = function(v)
										a_.BossAutoSummon = v and _T or _F
									end,
								})
							end
							if U.hasControl("BossWebhookEnabled") then
								bs:AddToggle("BossWebhookEnabled", {
									Text = "Send Boss Reward Webhook",
									Default = a_.BossWebhookEnabled,
									Callback = function(v)
										a_.BossWebhookEnabled = v and _T or _F
									end,
								})
							end
							if U.hasControl("BossRewardWebhook") then
								bs:AddInput("BossRewardWebhook", {
									Text = "Boss Reward Webhook URL",
									Placeholder = "https://discord.com/api/webhooks/...",
									Default = a_.BossRewardWebhook,
									Callback = function(v)
										a_.BossRewardWebhook = _ts(v or "")
									end,
								})
							end
							if U.hasControl("BossHopOnEmpty") then
								bs:AddToggle("BossHopOnEmpty", {
									Text = "Server Hop When No Boss",
									Default = a_.BossHopOnEmpty,
									Callback = function(v)
										a_.BossHopOnEmpty = v and _T or _F
									end,
								})
							end
							if U.hasControl("BossHopAfter") then
								bs:AddSlider("BossHopAfter", {
									Text = "Boss Empty Hop Delay",
									Default = a_.BossHopAfter,
									Min = 10,
									Max = 180,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										a_.BossHopAfter = _tn(v) or 45
									end,
								})
							end
							bs:AddButton({
								Text = "Clear Mob Target Lock",
								Callback = function()
									M.clearMobTarget()
									U.notify("Mob Farm", "Cleared target lock", 2)
								end,
							})
							bs:AddButton({
								Text = "Test Boss Webhook",
								Callback = function()
									local ok = B.sendBossRewardWebhook(
										{ { name = "Test Veil Relic", rarity = "Mythic" } },
										"Test Boss"
									)
									U.notify(
										"Boss Webhook",
										ok and "Sent test embed" or "Enable webhook & set URL first",
										3
									)
								end,
							})
							local bt = bn:AddGroupbox("Cell of Life & Player Farm", "crosshair")
							bq.UI.CellStatusLabel = bt:AddLabel("Cell: Idle | Clears: 0")
							if U.hasControl("CellAutoSummon") then
								bt:AddToggle("CellAutoSummon", {
									Text = "Cell Auto Summon Crystal",
									Default = a_.CellAutoSummon,
									Callback = function(v)
										a_.CellAutoSummon = v and _T or _F
									end,
								})
							end
							if U.hasControl("CellAutoLootChest") then
								bt:AddToggle("CellAutoLootChest", {
									Text = "Cell Auto Loot Reward Chest",
									Default = a_.CellAutoLootChest,
									Callback = function(v)
										a_.CellAutoLootChest = v and _T or _F
									end,
								})
							end
							if U.hasControl("CellReturnSafe") then
								bt:AddToggle("CellReturnSafe", {
									Text = "Return To Safe Spot On Stop",
									Default = a_.CellReturnSafe,
									Callback = function(v)
										a_.CellReturnSafe = v and _T or _F
									end,
								})
							end
							if U.hasControl("CellMaxWait") then
								bt:AddSlider("CellMaxWait", {
									Text = "Cell Spawn Wait",
									Default = a_.CellMaxWait,
									Min = 5,
									Max = 90,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										a_.CellMaxWait = _tn(v) or 25
									end,
								})
							end
							bt:AddButton({
								Text = "Summon Cell Boss Now",
								Callback = function()
									C.summonCellBossNow()
								end,
							})
							bt:AddDivider()
							if U.hasControl("PlrFarmTarget") then
								bt:AddDropdown("PlrFarmTarget", {
									Text = "Target Player",
									Values = W.getPlayerNames(),
									Default = a_.PlrFarmTarget,
									Callback = function(v)
										if type(v) == "string" then
											a_.PlrFarmTarget = v
										end
									end,
								})
							end
							bt:AddButton({
								Text = "Refresh Target Players",
								Callback = function()
									local bu = W.getPlayerNames()
									U.safeSetValues("PlrFarmTarget", bu)
									U.notify("Player Farm", "Found " .. _ts(#bu) .. " other player(s)", 2)
								end,
							})
							if U.hasControl("PlrFarmMode") then
								bt:AddDropdown("PlrFarmMode", {
									Text = "Player Farm Position",
									Values = { "Behind", "Above", "Below" },
									Default = a_.PlrFarmMode,
									Callback = function(v)
										if type(v) == "string" then
											a_.PlrFarmMode = v
										end
									end,
								})
							end
							if U.hasControl("PlrFarmDist") then
								bt:AddSlider("PlrFarmDist", {
									Text = "Player Farm Distance",
									Default = a_.PlrFarmDist,
									Min = 1,
									Max = 20,
									Decimals = 0,
									Callback = function(v)
										a_.PlrFarmDist = _tn(v) or 4
									end,
								})
							end
							if U.hasControl("PlrFarmOffY") then
								bt:AddSlider("PlrFarmOffY", {
									Text = "Player Height Offset",
									Default = a_.PlrFarmOffY,
									Min = -10,
									Max = 15,
									Decimals = 0,
									Callback = function(v)
										a_.PlrFarmOffY = _tn(v) or 1
									end,
								})
							end
							if U.hasControl("PlayerFarm") then
								bt:AddToggle("PlayerFarm", {
									Text = "Player Farm",
									Description = "Locks behind selected player and attacks",
									Default = a_.PlayerFarm,
									Callback = function(v)
										a_.PlayerFarm = v and _T or _F
										if not a_.PlayerFarm then
											W.clearAnchor()
											W.releaseOwnership("player")
										end
									end,
								})
							end
							local bu = bn:AddGroupbox("Rarity, Trinket & Chest Extended", "gem")
							bq.UI.WorldFarmLabel = bu:AddLabel("Rarity: 0 | Trinkets: 0 | Chests: 0")
							if U.hasControl("RarityFarmTargets") then
								bu:AddDropdown("RarityFarmTargets", {
									Text = "Rarity Farm Targets",
									Values = D.RaritySelectionValues,
									Default = a_.RarityFarmTargets,
									Multi = _T,
									Callback = function(v)
										if type(v) == "table" then
											a_.RarityFarmTargets = v
										end
									end,
								})
							end
							if U.hasControl("RarityFarm") then
								bu:AddToggle("RarityFarm", {
									Text = "Rarity Farm",
									Description = "Auto collects drops matching selected rarities",
									Default = a_.RarityFarm,
									Callback = function(v)
										a_.RarityFarm = v and _T or _F
										if not a_.RarityFarm then
											W.clearAnchor()
											W.releaseOwnership("rarity")
										end
									end,
								})
							end
							if U.hasControl("RFWebhookEnabled") then
								bu:AddToggle("RFWebhookEnabled", {
									Text = "Send Rarity Webhook",
									Default = a_.RFWebhookEnabled,
									Callback = function(v)
										a_.RFWebhookEnabled = v and _T or _F
									end,
								})
							end
							if U.hasControl("RFWebhook") then
								bu:AddInput("RFWebhook", {
									Text = "Rarity Webhook URL",
									Placeholder = "https://discord.com/api/webhooks/...",
									Default = a_.RFWebhook,
									Callback = function(v)
										a_.RFWebhook = _ts(v or "")
										U.setExecEnvValue("_rfWebhookUrl", a_.RFWebhook)
									end,
								})
							end
							if U.hasControl("RFHopWhenEmpty") then
								bu:AddToggle("RFHopWhenEmpty", {
									Text = "Server Hop When No Rare Drops",
									Default = a_.RFHopWhenEmpty,
									Callback = function(v)
										a_.RFHopWhenEmpty = v and _T or _F
									end,
								})
							end
							if U.hasControl("RFHopDelay") then
								bu:AddSlider("RFHopDelay", {
									Text = "Rarity Hop Delay",
									Default = a_.RFHopDelay,
									Min = 5,
									Max = 120,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										a_.RFHopDelay = _tn(v) or 20
									end,
								})
							end
							if U.hasControl("AutoSpawn") then
								bu:AddToggle("AutoSpawn", {
									Text = "Auto Spawn Slot",
									Default = a_.AutoSpawn,
									Callback = function(v)
										a_.AutoSpawn = v and _T or _F
									end,
								})
							end
							if U.hasControl("RFAutoSlot") then
								bu:AddInput("RFAutoSlot", {
									Text = "Auto Spawn Slot #",
									Placeholder = "1",
									Default = a_.RFAutoSlot,
									Callback = function(v)
										a_.RFAutoSlot = _ts(v or "1")
									end,
								})
							end
							if U.hasControl("TrinketFilter") then
								bu:AddInput("TrinketFilter", {
									Text = "Trinket Name Filter (CSV)",
									Placeholder = "Leave blank for all trinkets",
									Default = type(a_.TrinketFilter) == "string" and a_.TrinketFilter or "",
									Callback = function(v)
										a_.TrinketFilter = _ts(v or "")
									end,
								})
							end
							if U.hasControl("TrinketApproachMode") then
								bu:AddDropdown("TrinketApproachMode", {
									Text = "Trinket Approach",
									Values = { "Below", "Above" },
									Default = a_.TrinketApproachMode,
									Callback = function(v)
										if type(v) == "string" then
											a_.TrinketApproachMode = v
										end
									end,
								})
							end
							if U.hasControl("TrinketUnderOffset") then
								bu:AddSlider("TrinketUnderOffset", {
									Text = "Trinket Vertical Offset",
									Default = a_.TrinketUnderOffset,
									Min = 1,
									Max = 10,
									Decimals = 0,
									Callback = function(v)
										a_.TrinketUnderOffset = _tn(v) or 3
									end,
								})
							end
							if U.hasControl("TrinketMaxDist") then
								bu:AddSlider("TrinketMaxDist", {
									Text = "Trinket Search Range",
									Default = a_.TrinketMaxDist,
									Min = 200,
									Max = 8000,
									Decimals = 0,
									Callback = function(v)
										a_.TrinketMaxDist = _tn(v) or 4000
									end,
								})
							end
							if U.hasControl("TrinketHopWhenEmpty") then
								bu:AddToggle("TrinketHopWhenEmpty", {
									Text = "Hop When No Trinkets",
									Default = a_.TrinketHopWhenEmpty,
									Callback = function(v)
										a_.TrinketHopWhenEmpty = v and _T or _F
									end,
								})
							end
							if U.hasControl("ChestApproachMode") then
								bu:AddDropdown("ChestApproachMode", {
									Text = "Chest Approach",
									Values = { "Above", "Below" },
									Default = a_.ChestApproachMode,
									Callback = function(v)
										if type(v) == "string" then
											a_.ChestApproachMode = v
										end
									end,
								})
							end
							if U.hasControl("ChestHopWhenEmpty") then
								bu:AddToggle("ChestHopWhenEmpty", {
									Text = "Hop When No Chests",
									Default = a_.ChestHopWhenEmpty,
									Callback = function(v)
										a_.ChestHopWhenEmpty = v and _T or _F
									end,
								})
							end
							if U.hasControl("AutoPickupRange") then
								bu:AddSlider("AutoPickupRange", {
									Text = "Pickup Aura Range",
									Default = a_.AutoPickupRange,
									Min = 10,
									Max = 150,
									Decimals = 0,
									Callback = function(v)
										a_.AutoPickupRange = _tn(v) or 45
									end,
								})
							end
							if U.hasControl("AutoPickupRarities") then
								bu:AddDropdown("AutoPickupRarities", {
									Text = "Pickup Aura Rarities",
									Values = D.RaritySelectionValues,
									Default = a_.AutoPickupRarities,
									Multi = _T,
									Callback = function(v)
										if type(v) == "table" then
											a_.AutoPickupRarities = v
										end
									end,
								})
							end
							bu:AddButton({
								Text = "Scan Matching Drops Now",
								Callback = function()
									local bw = R.scanDropsByRarity(U.getFlag("RarityFarmTargets", {}))
									U.notify("Rarity Scan", "Found " .. _ts(#bw) .. " matching drop(s)", 3)
								end,
							})
							bu:AddButton({
								Text = "Test Rarity Webhook",
								Callback = function()
									local ok = R.sendRarityWebhook({ { name = "Test Mythic Drop", rarity = "Mythic" } })
									U.notify(
										"Rarity Webhook",
										ok and "Sent test embed" or "Enable webhook & set URL first",
										3
									)
								end,
							})
							local bw = bn:AddGroupbox("Farm Priority Runner", "activity")
							bq.UI.PriorityStatusLabel = bw:AddLabel("Priority: Off")
							if U.hasControl("FarmPriorityOrder") then
								bw:AddInput("FarmPriorityOrder", {
									Text = "Priority Order (CSV)",
									Default = a_.FarmPriorityOrder,
									Placeholder = "Cell, Boss, Rarity, Chest, Trinket, Mob",
									Callback = function(v)
										a_.FarmPriorityOrder = _ts(v or "Cell, Boss, Rarity, Chest, Trinket, Mob")
									end,
								})
							end
							if U.hasControl("FarmPriorityStayOnTarget") then
								bw:AddToggle("FarmPriorityStayOnTarget", {
									Text = "Stay On Active Task",
									Default = a_.FarmPriorityStayOnTarget,
									Callback = function(v)
										a_.FarmPriorityStayOnTarget = v and _T or _F
									end,
								})
							end
							if U.hasControl("FarmPriorityMaxLock") then
								bw:AddSlider("FarmPriorityMaxLock", {
									Text = "Max Task Lock Time",
									Default = a_.FarmPriorityMaxLock,
									Min = 10,
									Max = 180,
									Decimals = 0,
									Suffix = "s",
									Callback = function(v)
										a_.FarmPriorityMaxLock = _tn(v) or 45
									end,
								})
							end
							if U.hasControl("FarmPriorityResumeOnHop") then
								bw:AddToggle("FarmPriorityResumeOnHop", {
									Text = "Save & Resume Across Hop",
									Default = a_.FarmPriorityResumeOnHop,
									Callback = function(v)
										a_.FarmPriorityResumeOnHop = v and _T or _F
									end,
								})
							end
							if U.hasControl("FarmPriorityEnabled") then
								bw:AddToggle("FarmPriorityEnabled", {
									Text = "Enable Priority Scheduler",
									Default = a_.FarmPriorityEnabled,
									Callback = function(v)
										a_.FarmPriorityEnabled = v and _T or _F
										if not a_.FarmPriorityEnabled then
											P.resetPriority()
										end
									end,
								})
							end
							bw:AddButton({
								Text = "Run Priority Step Once",
								Callback = function()
									local bx = P.stepPriority(_T)
									U.notify(
										"Priority Runner",
										bx and ("Ran: " .. _ts(br.PriorityFSM.activeTask or "Task"))
											or "No active priority target found",
										3
									)
								end,
							})
							bw:AddButton({
								Text = "Reset Priority State",
								Callback = function()
									P.resetPriority()
									U.notify("Priority Runner", "Priority state reset", 2)
								end,
							})
						end
					end
					do
						local U = bq.Utils
						local W = bq.World
						local M = bq.Mobs
						local B = bq.Bosses
						local C = bq.Cell
						local R = bq.Rarity
						local T = bq.Trinkets
						local Ch = bq.Chests
						local br = bq.Inventory
						local bs = bq.Shop
						local P = bq.Priority
						local bt = bq.Runtime
						if bo and type(bo.AddGroupbox) == "function" then
							local bu = bo:AddGroupbox("Inventory Filter & Protection", "shield-check")
							bq.UI.InventorySummaryLabel = bu:AddLabel("Backpack: 0 tools (0 protected)")
							bq.UI.InventoryCounterLabel = bu:AddLabel("Sold: 0 | Trashed: 0")
							if U.hasControl("InventoryKeepNames") then
								bu:AddInput("InventoryKeepNames", {
									Text = "Keep Item Names (CSV)",
									Placeholder = "Relic Sword, Veil Key",
									Default = a_.InventoryKeepNames,
									Callback = function(v)
										a_.InventoryKeepNames = _ts(v or "")
									end,
								})
							end
							if U.hasControl("AutoSellKeepFavorited") then
								bu:AddToggle("AutoSellKeepFavorited", {
									Text = "Protect Favorited On Sell",
									Default = a_.AutoSellKeepFavorited,
									Callback = function(v)
										a_.AutoSellKeepFavorited = v and _T or _F
									end,
								})
							end
							if U.hasControl("AutoTrashKeepFavorited") then
								bu:AddToggle("AutoTrashKeepFavorited", {
									Text = "Protect Favorited On Trash",
									Default = a_.AutoTrashKeepFavorited,
									Callback = function(v)
										a_.AutoTrashKeepFavorited = v and _T or _F
									end,
								})
							end
							if U.hasControl("AutoSellVisitMerchant") then
								bu:AddToggle("AutoSellVisitMerchant", {
									Text = "Teleport To Merchant To Sell",
									Default = a_.AutoSellVisitMerchant,
									Callback = function(v)
										a_.AutoSellVisitMerchant = v and _T or _F
									end,
								})
							end
							if U.hasControl("AutoSellInterval") then
								bu:AddSlider("AutoSellInterval", {
									Text = "Auto Sell Interval",
									Default = a_.AutoSellInterval,
									Min = 1,
									Max = 30,
									Decimals = 1,
									Suffix = "s",
									Callback = function(v)
										a_.AutoSellInterval = _tn(v) or 3.0
									end,
								})
							end
							if U.hasControl("AutoTrashInterval") then
								bu:AddSlider("AutoTrashInterval", {
									Text = "Auto Trash Interval",
									Default = a_.AutoTrashInterval,
									Min = 1,
									Max = 30,
									Decimals = 1,
									Suffix = "s",
									Callback = function(v)
										a_.AutoTrashInterval = _tn(v) or 3.0
									end,
								})
							end
							bu:AddButton({
								Text = "Inspect Backpack Summary",
								Callback = function()
									local bw = br.getInventorySummary()
									U.notify("Inventory", bw.summary, 3)
								end,
							})
							bu:AddButton({
								Text = "Sell & Trash Selected Now",
								Callback = function()
									local bw = br.sellSelectedItems(_T)
									local bx = br.trashSelectedItems(_T)
									U.notify("Inventory Batch", _sf("Sold: %d | Trashed: %d", bw, bx), 3)
								end,
							})
							local bw = bo:AddGroupbox("Shop Catalog & Dialogue Tools", "book-open")
							bq.UI.ShopStatusLabel = bw:AddLabel("Catalog: Not fetched")
							if U.hasControl("ShopAutoCloseDialog") then
								bw:AddToggle("ShopAutoCloseDialog", {
									Text = "Auto Close Dialog After Sell",
									Default = a_.ShopAutoCloseDialog,
									Callback = function(v)
										a_.ShopAutoCloseDialog = v and _T or _F
									end,
								})
							end
							if U.hasControl("ShopCatalogFilter") then
								bw:AddInput("ShopCatalogFilter", {
									Text = "Catalog Filter",
									Placeholder = "Search catalog item name...",
									Default = a_.ShopCatalogFilter,
									Callback = function(v)
										a_.ShopCatalogFilter = _ts(v or "")
									end,
								})
							end
							bw:AddButton({
								Text = "Fetch Merchant Catalog",
								Callback = function()
									bs.fetchCatalog(_T)
								end,
							})
							bw:AddButton({
								Text = "Visit & Open Selected Merchant",
								Callback = function()
									bs.openNearestOrSelectedMerchant()
								end,
							})
							bw:AddButton({
								Text = "Dialogue Option 1",
								Callback = function()
									bs.respondDialogue(1)
								end,
							})
						end
						local bu = {
							"MobFarm",
							"BossFarm",
							"CellFarm",
							"AutoPickup",
							"ChestFarm",
							"TrinketFarm",
							"AutoSell",
							"AutoTrash",
						}
						for _, bw in _ip(bu) do
							local bx = a7 and a7.Options and a7.Options[bw]
							if type(bx) == "table" and type(bx.OnChanged) == "function" then
								bx:OnChanged(function(by)
									a_[bw] = by and _T or _F
									if not by then
										W.clearAnchor()
										W.releaseOwnership(nil)
										if bw == "CellFarm" then
											W.cancelTween()
										end
									end
								end)
							end
						end
						local function bw(bx)
							if S.Unloaded or (a7 and a7.Unloaded) then
								return
							end
							if U.getFlag("FarmPriorityEnabled", _F) then
								P.stepPriority(_F)
							else
								if U.getFlag("CellFarm", _F) then
									C.stepCellFarm(_F)
								end
								if U.getFlag("BossFarm", _F) then
									B.stepBossFarm(_F)
								end
								if U.getFlag("RarityFarm", _F) then
									R.stepRarityFarm(_F)
								end
								if U.getFlag("ChestFarm", _F) then
									Ch.stepChestFarm(_F)
								end
								if U.getFlag("TrinketFarm", _F) then
									T.stepTrinketFarm(_F)
								end
								if U.getFlag("MobFarm", _F) then
									M.stepMobFarm(_F)
								end
							end
							if U.getFlag("PlayerFarm", _F) then
								M.stepPlayerFarm(_F)
							end
							if U.getFlag("AutoPickup", _F) then
								R.stepAutoPickup()
							end
							if U.getFlag("AutoSell", _F) then
								br.stepAutoSell()
							end
							if U.getFlag("AutoTrash", _F) then
								br.stepAutoTrash()
							end
						end
						local function bx(by)
							if S.Unloaded or (a7 and a7.Unloaded) then
								return
							end
							local bz = bt.Anchor
							if bz.active and bz.cframe and not bt.TweenState.busy then
								local bA = U.getRoot()
								if bA then
									bA.CFrame = bz.cframe
									U.safeZeroVelocity(bA)
								end
							end
							local bA = os.clock()
							if bA - bt.Overlay.lastRenderAt >= 0.35 then
								bt.Overlay.lastRenderAt = bA
								if bq.UI.MobStatsLabel and type(bq.UI.MobStatsLabel.SetText) == "function" then
									_pc(
										bq.UI.MobStatsLabel.SetText,
										bq.UI.MobStatsLabel,
										_sf("Mob Kills: %d | State: %s", bt.MobFSM.kills, bt.MobFSM.status)
									)
								end
								if bq.UI.BossStatsLabel and type(bq.UI.BossStatsLabel.SetText) == "function" then
									_pc(
										bq.UI.BossStatsLabel.SetText,
										bq.UI.BossStatsLabel,
										_sf("Boss Kills: %d | Rewards: %d", bt.BossFSM.kills, bt.BossFSM.rewardsLogged)
									)
								end
								if bq.UI.CellStatusLabel and type(bq.UI.CellStatusLabel.SetText) == "function" then
									_pc(
										bq.UI.CellStatusLabel.SetText,
										bq.UI.CellStatusLabel,
										_sf("%s | Clears: %d", bt.CellFSM.status, bt.CellFSM.clears)
									)
								end
								if bq.UI.WorldFarmLabel and type(bq.UI.WorldFarmLabel.SetText) == "function" then
									_pc(
										bq.UI.WorldFarmLabel.SetText,
										bq.UI.WorldFarmLabel,
										_sf(
											"Rarity: %d | Trinkets: %d | Chests: %d",
											bt.RarityFSM.foundCount,
											bt.TrinketFSM.collectedCount,
											bt.ChestFSM.openedCount
										)
									)
								end
								if
									bq.UI.PriorityStatusLabel
									and type(bq.UI.PriorityStatusLabel.SetText) == "function"
								then
									_pc(
										bq.UI.PriorityStatusLabel.SetText,
										bq.UI.PriorityStatusLabel,
										"Priority: " .. _ts(bt.PriorityFSM.status)
									)
								end
								if
									bq.UI.InventorySummaryLabel
									and type(bq.UI.InventorySummaryLabel.SetText) == "function"
								then
									local bB = br.getInventorySummary()
									_pc(bq.UI.InventorySummaryLabel.SetText, bq.UI.InventorySummaryLabel, bB.summary)
								end
								if
									bq.UI.InventoryCounterLabel
									and type(bq.UI.InventoryCounterLabel.SetText) == "function"
								then
									_pc(
										bq.UI.InventoryCounterLabel.SetText,
										bq.UI.InventoryCounterLabel,
										_sf(
											"Sold: %d | Trashed: %d",
											bt.InventoryFSM.soldCount,
											bt.InventoryFSM.trashedCount
										)
									)
								end
								if bq.UI.ShopStatusLabel and type(bq.UI.ShopStatusLabel.SetText) == "function" then
									local bB = bt.ShopFSM.lastCatalogAt > 0
											and _sf(
												"Catalog (%s): %d item(s)",
												bt.ShopFSM.lastMerchant,
												bt.ShopFSM.lastCatalogCount
											)
										or "Catalog: Not fetched"
									_pc(bq.UI.ShopStatusLabel.SetText, bq.UI.ShopStatusLabel, bB)
								end
							end
						end
						local function by()
							W.cancelTween()
							W.clearAnchor()
							W.releaseOwnership(nil)
							for _, bz in _ip(bt.TempConns) do
								if bz and type(bz.Disconnect) == "function" then
									_pc(bz.Disconnect, bz)
								end
							end
							table.clear(bt.TempConns)
							bt.MobFSM.phase = "IDLE"
							bt.MobFSM.target = nil
							bt.BossFSM.phase = "IDLE"
							bt.BossFSM.target = nil
							bt.PlayerFSM.phase = "IDLE"
							bt.PlayerFSM.targetPlayer = nil
							bt.CellFSM.phase = "IDLE"
							bt.CellFSM.target = nil
							bt.RarityFSM.phase = "IDLE"
							bt.TrinketFSM.phase = "IDLE"
							bt.ChestFSM.phase = "IDLE"
							bt.PriorityFSM.phase = "IDLE"
							bt.PriorityFSM.activeTask = nil
						end
						_tin(S.StepHooks, { name = "TheVeil_FarmInventory_Step", fn = bw })
						_tin(S.RenderHooks, { name = "TheVeil_FarmInventory_Render", fn = bx })
						_tin(S.UnloadHooks, by)
						if bm then
							if bm.Character then
								M.hookCharacterSignals(bm.Character)
							end
							if bm.CharacterAdded and type(bm.CharacterAdded.Connect) == "function" then
								U.trackConn(bm.CharacterAdded:Connect(function(bz)
									if not S.Unloaded then
										M.hookCharacterSignals(bz)
									end
								end))
							end
							M.attachLocalChatCommands()
						end
						B.initRewardWatchers()
						task.defer(function()
							if S.Unloaded or (a7 and a7.Unloaded) then
								return
							end
							_pc(M.refreshMobDropdown)
							if U.getFlag("FarmPriorityResumeOnHop", _F) then
								_pc(W.consumeHopResume)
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
						return nil
					end
					local a7 = a6.MoveTeleportExt
					if type(a7) ~= "table" then
						a7 = {}
						a6.MoveTeleportExt = a7
					end
					a7._ctx = a6
					a7.Version = "1.4.0"
					a7.PlaceId = 125503525638054
					a7.Library = a6.Library
					a7.Tabs = a6.Tabs or {}
					a7.S = a6.S or {}
					a7.State = a6.State or {}
					a7.Connections = a6.Connections or (a7.S and a7.S.Connections) or {}
					a7.StepHooks = a7.S.StepHooks or {}
					a7.RenderHooks = a7.S.RenderHooks or {}
					a7.UnloadHooks = a7.S.UnloadHooks or {}
					a7.S.StepHooks = a7.StepHooks
					a7.S.RenderHooks = a7.RenderHooks
					a7.S.UnloadHooks = a7.UnloadHooks
					do
						local a8 = a6.Players or game:GetService("Players")
						local a9 = a6.ReplicatedStorage or game:GetService("ReplicatedStorage")
						local a_ = a6.RunService or game:GetService("RunService")
						local ba = a6.TweenService or game:GetService("TweenService")
						local bc = a6.UserInputService or game:GetService("UserInputService")
						local bd = a6.TeleportService or game:GetService("TeleportService")
						local be = a6.HttpService or game:GetService("HttpService")
						local bf = a6.LocalPlayer or a8.LocalPlayer
						a7.Services = {
							Players = a8,
							ReplicatedStorage = a9,
							RunService = a_,
							TweenService = ba,
							UserInputService = bc,
							TeleportService = bd,
							HttpService = be,
							LocalPlayer = bf,
						}
						a7.UIHooks = a7.UIHooks or {}
						a7.SignalConns = a7.SignalConns or {}
						a7.SavedSpots = a7.SavedSpots or {}
						a7.SavedPhysics = a7.SavedPhysics or {}
						a7.SavedInvis = a7.SavedInvis or {}
						a7.SavedScale = a7.SavedScale or {}
						a7.SavedAnimSpeeds = a7.SavedAnimSpeeds or {}
						a7.SavedDashTables = a7.SavedDashTables or {}
						a7.SavedFreezeParts = a7.SavedFreezeParts or {}
						a7.SavedNoclipParts = a6.NoclipSaved or a7.SavedNoclipParts or {}
						a7.NotifyCooldowns = a7.NotifyCooldowns or {}
						a7.ReentrancyGuard = a7.ReentrancyGuard or {}
						a7.Runtime = a7.Runtime
							or {
								LastFlyTick = os.clock(),
								LastSpeedTick = os.clock(),
								LastProximityTick = 0,
								LastChatCommandTick = 0,
								LastJumpTick = 0,
								LastAirWalkY = nil,
								AirWalkPart = nil,
								WaterWalkPart = nil,
								FlyBV = nil,
								FlyBG = nil,
								SpinBAV = nil,
								ActiveLerpCancel = nil,
								RenderStepBoundName = nil,
								AttachAngle = 0,
								AttachOriginCF = nil,
								IsFlinging = _F,
								IsSpectating = _F,
								OrigCameraSubject = nil,
								OrigCameraType = nil,
								OrigFallenHeight = a6.OrigFallenHeight,
								LastSafeCFrame = a6.LastSafeCFrame,
								LastDeathCFrame = a6.LastDeathCFrame,
								PendingDeathRespawn = _F,
								RespawnAt = 0,
								BoundHumanoid = nil,
								BoundCharacter = nil,
								UnlockedWaypoints = {},
								ChatConnected = _F,
								UnloadRequested = _F,
							}
						local bh = {
							WalkSpeedMode = "Humanoid",
							CFrameSpeedScale = 1.0,
							AutoSuperRun = _F,
							QDNoSlow = _F,
							NoDashCD = _F,
							BunnyHop = _F,
							JumpFix = _F,
							JumpPowerEnabled = _F,
							JumpPowerValue = 50,
							InfiniteJumpCooldown = 0.08,
							FlyMode = "BodyVelocity",
							FlyVerticalSpeed = 1.0,
							FlyHoverLock = _T,
							AirWalk = _F,
							JesusWalk = _F,
							AntiVoidMethod = "SafeReturn",
							VoidFloorY = -120,
							Freeze = _F,
							Sit = _F,
							Ragdoll = _F,
							NoRagdoll = _F,
							NoFallDmg = _F,
							Massless = _F,
							ZeroGravity = _F,
							LowFriction = _F,
							SpinBot = _F,
							SpinSpeed = 25,
							SpinAxis = "Y",
							FlingTarget = "--",
							FlingDuration = 1.2,
							FlingPower = 320,
							AvatarScaleEnabled = _F,
							AvatarScaleValue = 1.0,
							BigHead = _F,
							CharInvis = _F,
							NoAnims = _F,
							AnimSpeedEnabled = _F,
							AnimSpeedValue = 1.0,
							TravelMode = "Tween",
							TravelSpeed = 120,
							StreamBeforeTP = _T,
							CutsceneBypassTP = _F,
							ClickTPMode = "Instant",
							ClickTPRequireCtrl = _T,
							AreaTeleportOffset = 4,
							NpcTeleportOffset = 3,
							SavedSpot = "",
							SavedSpotName = "Spot_1",
							AutoSaveSpotsToDisk = _F,
							TPOnDeathDelay = 0.65,
							SpectatePlayers = "--",
							Spectating = _F,
							SmoothSpectate = _F,
							AttachTargetPlayer = "--",
							AttachSelected = _F,
							AttachMode = "Behind",
							AttachDistance = 4,
							AttachHeight = 1.5,
							AttachOrbitSpeed = 3.0,
							TPPlayerTarget = "--",
							ProximityAlertOnly = _T,
							ChatCommandsEnabled = _F,
							ServerJoinInput = "",
						}
						for bi, bj in _pr(bh) do
							if a7.State[bi] == nil then
								a7.State[bi] = bj
							end
						end
						function a7.ResolveGlobal(bi)
							if type(bi) ~= "string" then
								return nil
							end
							local bj = _rg(_G, bi)
							if bj ~= nil then
								return bj
							end
							local bk = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bk) == "function" then
								local ok, bl = _pc(bk)
								if ok and type(bl) == "table" then
									local bm = _rg(bl, bi)
									if bm ~= nil then
										return bm
									end
								end
							end
							return nil
						end
						function a7.Notify(bi, bj, bk)
							local bl = a7.Library or a6.Library
							if type(bl) == "table" and type(bl.Notify) == "function" then
								_pc(function()
									bl:Notify({
										Title = _ts(bi or "The Veil"),
										Description = _ts(bj or ""),
										Time = _tn(bk) or 3.5,
									})
								end)
							end
						end
						function a7.NotifyOnce(bi, bj, bk, bl)
							local bm = _ts(bi or bj or "notice")
							local bn = os.clock()
							local bo = a7.NotifyCooldowns[bm] or 0
							local bq = _tn(bl) or 8
							if (bn - bo) < bq then
								return _F
							end
							a7.NotifyCooldowns[bm] = bn
							a7.Notify(bj, bk, 3.5)
							return _T
						end
						function a7.GetFlagCtrl(bi)
							local bj = a7.Library or a6.Library
							if type(bj) ~= "table" then
								return nil
							end
							if type(bj.Options) == "table" and bj.Options[bi] ~= nil then
								return bj.Options[bi]
							end
							if type(bj.Toggles) == "table" and bj.Toggles[bi] ~= nil then
								return bj.Toggles[bi]
							end
							return nil
						end
						function a7.CanAttachFlag(bi)
							local bj = a7.Library or a6.Library
							if type(bj) ~= "table" then
								return _F
							end
							local bk = type(bj.Options) == "table" and bj.Options[bi] ~= nil
							local bl = type(bj.Toggles) == "table" and bj.Toggles[bi] ~= nil
							return (not bk) and not bl
						end
						function a7.SetOptionSafe(bi, bj)
							if a7.ReentrancyGuard[bi] then
								return _F
							end
							local bk = a7.GetFlagCtrl(bi)
							if type(bk) ~= "table" or type(bk.SetValue) ~= "function" then
								return _F
							end
							if bk.Value == bj then
								return _F
							end
							a7.ReentrancyGuard[bi] = _T
							local ok = _pc(function()
								bk:SetValue(bj)
							end)
							a7.ReentrancyGuard[bi] = nil
							return ok
						end
						function a7.WaitBounded(bi, bj, bk)
							local bl = _mx(0, _mn(_tn(bi) or 1, 15))
							local bm = _mx(0.01, _tn(bj) or 0.05)
							local bn = _mx(1, math.ceil(bl / bm) + 2)
							local bo = os.clock() + bl
							local bq = 0
							while bq < bn and os.clock() < bo do
								if a7.S.Unloaded or a7.Runtime.UnloadRequested then
									return _F
								end
								if type(bk) == "function" then
									local ok, br = _pc(bk)
									if ok and br then
										return _T
									end
								end
								bq += 1
								local br = _pc(task.wait, bm)
								if not br then
									return _F
								end
							end
							return _F
						end
						function a7.SafeGetProp(bi, bj)
							if bi == nil or type(bj) ~= "string" then
								return _F, nil
							end
							return _pc(function()
								return bi[bj]
							end)
						end
						function a7.SafeSetProp(bi, bj, bk)
							if bi == nil or type(bj) ~= "string" then
								return _F
							end
							return _pc(function()
								bi[bj] = bk
							end)
						end
						function a7.FindChild(bi, bj, bk)
							if bi == nil or type(bj) ~= "string" then
								return nil
							end
							local ok, bl = _pc(function()
								return bi:FindFirstChild(bj, bk and _T or _F)
							end)
							if ok then
								return bl
							end
							return nil
						end
						function a7.FindChildOfClass(bi, bj)
							if bi == nil or type(bj) ~= "string" then
								return nil
							end
							local ok, bk = _pc(function()
								return bi:FindFirstChildOfClass(bj)
							end)
							if ok then
								return bk
							end
							return nil
						end
						function a7.GetChildrenSafe(bi)
							if bi == nil then
								return {}
							end
							local ok, bj = _pc(function()
								return bi:GetChildren()
							end)
							if ok and type(bj) == "table" then
								return bj
							end
							return {}
						end
						function a7.GetDescendantsSafe(bi)
							if bi == nil then
								return {}
							end
							local ok, bj = _pc(function()
								return bi:GetDescendants()
							end)
							if ok and type(bj) == "table" then
								return bj
							end
							return {}
						end
						function a7.IsA(bi, bj)
							if bi == nil or type(bj) ~= "string" then
								return _F
							end
							local ok, bk = _pc(function()
								return bi:IsA(bj)
							end)
							return ok and bk == _T
						end
						function a7.ConnectSignal(bi, bj, bk, bl)
							if bi == nil or type(bj) ~= "string" or type(bk) ~= "function" then
								return nil
							end
							local bm, bn = _pc(function()
								return bi[bj]
							end)
							if not bm or bn == nil then
								return nil
							end
							local bo, bq = _pc(function()
								return bn:Connect(bk)
							end)
							if not bo or bq == nil then
								return nil
							end
							if bl then
								a7.DisconnectTag(bl)
								a7.SignalConns[bl] = bq
							else
								_tin(a7.Connections, bq)
							end
							return bq
						end
						function a7.DisconnectTag(bi)
							local bj = a7.SignalConns[bi]
							if bj ~= nil then
								_pc(function()
									bj:Disconnect()
								end)
								a7.SignalConns[bi] = nil
							end
						end
						function a7.GetCharacter(bi)
							local bj = bi or bf
							if bj == nil then
								return nil
							end
							local ok, bk = _pc(function()
								return bj.Character
							end)
							if ok and bk ~= nil then
								return bk
							end
							if bj == bf and type(a6.getChar) == "function" then
								local bl, bm = _pc(a6.getChar)
								if bl then
									return bm
								end
							end
							return nil
						end
						function a7.GetHumanoid(bi)
							local bj = bi or a7.GetCharacter()
							if bj == nil then
								return nil
							end
							local bk = a7.FindChildOfClass(bj, "Humanoid")
							if bk ~= nil then
								return bk
							end
							return a7.FindChild(bj, "Humanoid", _F)
						end
						function a7.GetRootPart(bi)
							local bj = bi or a7.GetCharacter()
							if bj == nil then
								return nil
							end
							local bk = a7.FindChild(bj, "HumanoidRootPart", _F)
							if bk ~= nil then
								return bk
							end
							local bl, bm = a7.SafeGetProp(bj, "PrimaryPart")
							if bl and bm ~= nil then
								return bm
							end
							local bn = a7.FindChild(bj, "Torso", _F) or a7.FindChild(bj, "UpperTorso", _F)
							if bn ~= nil then
								return bn
							end
							for _, bo in _ip(a7.GetChildrenSafe(bj)) do
								if a7.IsA(bo, "BasePart") then
									return bo
								end
							end
							return nil
						end
						function a7.ResolvePart(bi)
							if bi == nil then
								return nil
							end
							if a7.IsA(bi, "BasePart") then
								return bi
							end
							if a7.IsA(bi, "Model") then
								local bj = a7.FindChild(bi, "DialogPart", _F)
								if a7.IsA(bj, "BasePart") then
									return bj
								end
								local bk = a7.FindChild(bi, "HumanoidRootPart", _F)
								if a7.IsA(bk, "BasePart") then
									return bk
								end
								local bl, bm = a7.SafeGetProp(bi, "PrimaryPart")
								if bl and a7.IsA(bm, "BasePart") then
									return bm
								end
								local bn = a7.FindChild(bi, "Torso", _F) or a7.FindChild(bi, "UpperTorso", _F)
								if a7.IsA(bn, "BasePart") then
									return bn
								end
								local bo = a7.FindChild(bi, "Head", _F)
								if a7.IsA(bo, "BasePart") then
									return bo
								end
								for _, bq in _ip(a7.GetDescendantsSafe(bi)) do
									if a7.IsA(bq, "BasePart") then
										return bq
									end
								end
							end
							if type(a6.resolvePart) == "function" then
								local ok, bj = _pc(a6.resolvePart, bi)
								if ok and bj ~= nil then
									return bj
								end
							end
							return nil
						end
						function a7.GetAllBaseParts(bi)
							local bj = {}
							if bi == nil then
								return bj
							end
							for _, bk in _ip(a7.GetDescendantsSafe(bi)) do
								if a7.IsA(bk, "BasePart") then
									_tin(bj, bk)
								end
							end
							return bj
						end
						function a7.ZeroVelocity(bi)
							if bi == nil then
								return
							end
							a7.SafeSetProp(bi, "AssemblyLinearVelocity", _V3.zero)
							a7.SafeSetProp(bi, "AssemblyAngularVelocity", _V3.zero)
							a7.SafeSetProp(bi, "Velocity", _V3.zero)
							a7.SafeSetProp(bi, "RotVelocity", _V3.zero)
						end
						function a7.ZeroCharacterVelocity(bi)
							local bj = bi or a7.GetCharacter()
							if bj == nil then
								return
							end
							local bk = a7.GetRootPart(bj)
							if bk ~= nil then
								a7.ZeroVelocity(bk)
							end
							for _, bl in _ip(a7.GetAllBaseParts(bj)) do
								a7.ZeroVelocity(bl)
							end
						end
						function a7.IsInCutsceneOrMenu()
							local bi = a7.FindChildOfClass(bf, "PlayerGui") or a7.FindChild(bf, "PlayerGui", _F)
							if bi ~= nil then
								local bj = a7.FindChild(bi, "MainMenuGui", _F)
								if bj ~= nil then
									local bk, bl = a7.SafeGetProp(bj, "Enabled")
									if bk and bl == _T then
										return _T
									end
								end
								local bk = a7.FindChild(bi, "MainGui", _F)
								if bk ~= nil then
									local bl, bm = a7.SafeGetProp(bk, "Enabled")
									if bl and bm == _F then
										return _T
									end
								end
							end
							local bj, bk = a7.SafeGetProp(workspace, "CurrentCamera")
							if bj and bk ~= nil then
								local bl, bm = a7.SafeGetProp(bk, "CameraType")
								if bl and bm == Enum.CameraType.Scriptable then
									return _T
								end
							end
							return _F
						end
						function a7.FormatVector3(bi)
							if _tf(bi) ~= "Vector3" then
								return "0, 0, 0"
							end
							return _sf("%.2f, %.2f, %.2f", bi.X, bi.Y, bi.Z)
						end
						function a7.ParseCoordsInput(bi)
							if type(bi) ~= "string" then
								return nil
							end
							local bj = {}
							for bk in string.gmatch(bi, "[-+]?%d+%.?%d*") do
								local n = _tn(bk)
								if n ~= nil then
									_tin(bj, n)
								end
							end
							if #bj >= 3 then
								return _vn(bj[1], bj[2], bj[3])
							end
							return nil
						end
						function a7.FormatUptime(bi)
							local bj = _mx(0, _mf(_tn(bi) or 0))
							local bk = _mf(bj / 3600)
							local bl = _mf((bj % 3600) / 60)
							local bm = bj % 60
							if bk > 0 then
								return _sf("%dh %02dm %02ds", bk, bl, bm)
							end
							return _sf("%dm %02ds", bl, bm)
						end
						function a7.SanitizePlayerName(bi)
							if type(bi) ~= "string" then
								return ""
							end
							local bj = _sgs(bi, "%s*%[.-%]%s*$", "")
							bj = _smt(bj, "^%s*(.-)%s*$") or ""
							return bj
						end
						function a7.GetInstancePath(bi)
							if bi == nil then
								return ""
							end
							local bj = {}
							local bk = bi
							local bl = 0
							while bk ~= nil and bk ~= game and bl < 32 do
								local bm, bn = a7.SafeGetProp(bk, "Name")
								_tin(bj, 1, bm and _ts(bn) or "Instance")
								local bo, bq = a7.SafeGetProp(bk, "Parent")
								if not bo then
									break
								end
								bk = bq
								bl += 1
							end
							return _tcc(bj, ".")
						end
						function a7.ResolveInstancePath(bi)
							if type(bi) ~= "string" or bi == "" then
								return nil
							end
							local bj = string.split(bi, ".")
							if #bj == 0 then
								return nil
							end
							local bk = game
							local bl = 1
							if bj[1] == "game" then
								bl = 2
							elseif _slw(bj[1]) == "workspace" then
								bk = workspace
								bl = 2
							end
							for i = bl, #bj do
								if bk == nil then
									return nil
								end
								local bm = a7.FindChild(bk, bj[i], _F)
								if bm == nil and bk == game then
									local bn, bo = _pc(function()
										return game:GetService(bj[i])
									end)
									if bn then
										bm = bo
									end
								end
								bk = bm
							end
							return bk
						end
						function a7.SafeSetClipboard(bi)
							local fn = a7.ResolveGlobal("setclipboard") or a7.ResolveGlobal("toclipboard")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, _ts(bi or ""))
							return ok
						end
						function a7.SafeReadFile(bi)
							local fn = a7.ResolveGlobal("readfile")
							if type(fn) ~= "function" then
								return nil
							end
							local ok, bj = _pc(fn, bi)
							if ok and type(bj) == "string" then
								return bj
							end
							return nil
						end
						function a7.SafeWriteFile(bi, bj)
							local bk = a7.ResolveGlobal("isfolder")
							local bl = a7.ResolveGlobal("makefolder")
							local bm = a7.ResolveGlobal("writefile")
							if type(bm) ~= "function" then
								return _F
							end
							if type(bk) == "function" and type(bl) == "function" then
								local bn = _smt(bi, "^(.+)/[^/]+$")
								if bn and bn ~= "" then
									local bo, bq = _pc(bk, bn)
									if bo and not bq then
										_pc(bl, bn)
									end
								end
							end
							local ok = _pc(bm, bi, _ts(bj or ""))
							return ok
						end
						function a7.SafeQueueOnTeleport(bi)
							local fn = a7.ResolveGlobal("queue_on_teleport") or a7.ResolveGlobal("queueonteleport")
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, _ts(bi or ""))
							return ok
						end
						function a7.FindRemote(bi)
							if type(a6.findRemote) == "function" then
								local ok, bj = _pc(a6.findRemote, bi)
								if ok and bj ~= nil then
									return bj
								end
							end
							local bj = a7.FindChild(a9, "Remotes", _F)
							if bj ~= nil then
								local bk = a7.FindChild(bj, bi, _T)
								if bk ~= nil then
									return bk
								end
							end
							return a7.FindChild(a9, bi, _T)
						end
						function a7.SafeFireRemote(bi, ...)
							local bj = a7.FindRemote(bi)
							if bj == nil then
								a7.NotifyOnce(
									"missing_remote_" .. _ts(bi),
									"Remote Unavailable",
									_ts(bi) .. " not present in current session.",
									12
								)
								return _F
							end
							local bk = table.pack(...)
							local ok = _pc(function()
								bj:FireServer(table.unpack(bk, 1, bk.n))
							end)
							return ok
						end
						function a7.SafeInvokeRemote(bi, ...)
							local bj = a7.FindRemote(bi)
							if bj == nil then
								a7.NotifyOnce(
									"missing_remote_" .. _ts(bi),
									"Remote Unavailable",
									_ts(bi) .. " not present in current session.",
									12
								)
								return _F, nil
							end
							local bk = table.pack(...)
							local ok, bl = _pc(function()
								return bj:InvokeServer(table.unpack(bk, 1, bk.n))
							end)
							return ok, bl
						end
					end
					do
						local a8 = a7.Services.UserInputService
						local a9 = a7.SavedDashTables
						local a_ = nil
						local ba = nil
						local bc = _F
						function a7.ApplyWalkSpeedStep(dt)
							local bd = a7.GetCharacter()
							if bd == nil then
								return
							end
							local be = a7.GetHumanoid(bd)
							local bf = a7.GetRootPart(bd)
							if be == nil then
								return
							end
							local bh = a7.State.Speedhack == _T
							local bi = _mc(_tn(a7.State.SpeedhackSpeed) or 16, 0, 500)
							local bj = _ts(a7.State.WalkSpeedMode or "Humanoid")
							if bh then
								bc = _T
								if bj == "Humanoid" or bj == "Hybrid" then
									a7.SafeSetProp(be, "WalkSpeed", bi)
								end
								if (bj == "CFrame" or bj == "Hybrid") and bf ~= nil then
									local bk, bl = a7.SafeGetProp(be, "MoveDirection")
									local bm, cf = a7.SafeGetProp(bf, "CFrame")
									if bk and bm and _tf(bl) == "Vector3" and _tf(cf) == "CFrame" then
										if bl.Magnitude > 0.01 then
											local bn = _mc(_tn(a7.State.CFrameSpeedScale) or 1.0, 0.1, 5.0)
											local bo = (bj == "Hybrid") and _mx(0, (bi - 16) * 0.65) or bi
											local bq = bo * bn * _mc(dt or 0.016, 0.001, 0.1)
											a7.SafeSetProp(bf, "CFrame", cf + bl.Unit * bq)
										end
									end
								end
								if a7.State.BunnyHop == _T then
									local bk, bl = a7.SafeGetProp(be, "FloorMaterial")
									local bm, bn = a7.SafeGetProp(be, "MoveDirection")
									if
										bk
										and bm
										and bl ~= Enum.Material.Air
										and _tf(bn) == "Vector3"
										and bn.Magnitude > 0.05
									then
										_pc(function()
											be:ChangeState(Enum.HumanoidStateType.Jumping)
										end)
									end
								end
							elseif bc then
								bc = _F
								a7.SafeSetProp(be, "WalkSpeed", 16)
							end
						end
						function a7.ApplyAutoSuperRun()
							if a7.State.AutoSuperRun ~= _T then
								return
							end
							local bd = a7.GetCharacter()
							if bd == nil then
								return
							end
							local be = a7.FindChild(bd, "Values", _F)
							if be ~= nil then
								local bf = a7.FindChild(be, "SuperSprintActive", _F)
									or a7.FindChild(be, "SuperRunActive", _F)
								if bf ~= nil then
									a7.SafeSetProp(bf, "Value", _T)
								end
								local bh = a7.FindChild(be, "Sprinting", _F) or a7.FindChild(be, "SprintActive", _F)
								if bh ~= nil then
									a7.SafeSetProp(bh, "Value", _T)
								end
							end
							local bf = a7.FindChild(bd, "Movement", _F)
							if bf ~= nil then
								local bh = a7.FindChild(bf, "Hkiruo", _F)
								if bh ~= nil then
									a7.SafeSetProp(bh, "Value", _T)
								end
								local bi = a7.FindChild(bf, "SuperSprint", _F)
								if bi ~= nil then
									a7.SafeSetProp(bi, "Value", _T)
								end
							end
						end
						function a7.ApplyQDNoSlow()
							if a7.State.QDNoSlow ~= _T then
								return
							end
							local bd = a7.GetCharacter()
							if bd == nil then
								return
							end
							local be = a7.GetHumanoid(bd)
							if be == nil then
								return
							end
							local bf = a7.FindChild(bd, "Values", _F)
							if bf ~= nil then
								for _, bh in _ip(a7.GetChildrenSafe(bf)) do
									local bi, bj = a7.SafeGetProp(bh, "Name")
									if bi and type(bj) == "string" then
										local bk = _slw(bj)
										if
											_sfi(bk, "slow", 1, _T)
											or _sfi(bk, "stun", 1, _T)
											or _sfi(bk, "heavy", 1, _T)
											or _sfi(bk, "encumber", 1, _T)
										then
											if a7.IsA(bh, "BoolValue") then
												a7.SafeSetProp(bh, "Value", _F)
											elseif a7.IsA(bh, "NumberValue") or a7.IsA(bh, "IntValue") then
												a7.SafeSetProp(bh, "Value", 0)
											end
										end
									end
								end
							end
							if a7.State.Speedhack ~= _T then
								local bh, ws = a7.SafeGetProp(be, "WalkSpeed")
								if bh and type(ws) == "number" and ws < 16 and not a7.IsInCutsceneOrMenu() then
									a7.SafeSetProp(be, "WalkSpeed", 16)
								end
							end
						end
						function a7.RestoreNoDashCD()
							for bd, be in _pr(a9) do
								if type(bd) == "table" then
									_pc(function()
										if be.time ~= nil then
											_rs(bd, "time", be.time)
										end
										if be.cooldown ~= nil then
											_rs(bd, "cooldown", be.cooldown)
										end
										if be.dashCooldown ~= nil then
											_rs(bd, "dashCooldown", be.dashCooldown)
										end
									end)
								end
							end
							table.clear(a9)
						end
						function a7.ApplyNoDashCD()
							local bd = a7.GetCharacter()
							if bd ~= nil then
								local be = a7.FindChild(bd, "Values", _F)
								if be ~= nil then
									for _, bf in _ip(a7.GetChildrenSafe(be)) do
										local bh, bi = a7.SafeGetProp(bf, "Name")
										if bh and type(bi) == "string" then
											local bj = _slw(bi)
											if
												_sfi(bj, "dash", 1, _T) and (
													_sfi(bj, "cd", 1, _T) or _sfi(bj, "cool", 1, _T)
												)
											then
												if a7.IsA(bf, "BoolValue") then
													a7.SafeSetProp(bf, "Value", _F)
												elseif a7.IsA(bf, "NumberValue") or a7.IsA(bf, "IntValue") then
													a7.SafeSetProp(bf, "Value", 0)
												end
											end
										end
									end
								end
							end
							local be = a7.ResolveGlobal("getgc")
							if type(be) ~= "function" then
								return
							end
							local bf, bh = _pc(be, _T)
							if not bf or type(bh) ~= "table" then
								return
							end
							local bi = 0
							for _, bj in _ip(bh) do
								bi += 1
								if bi > 6000 then
									break
								end
								if type(bj) == "table" then
									local bk = _rg(bj, "time")
									local bl = _rg(bj, "cooldown")
									local bm = _rg(bj, "dashCooldown")
									if type(bk) == "number" and (type(bl) == "number" or type(bm) == "number") then
										if a9[bj] == nil then
											a9[bj] = { time = bk, cooldown = bl, dashCooldown = bm }
										end
										_pc(function()
											if _rg(bj, "time") ~= 0 then
												_rs(bj, "time", 0)
											end
											if type(bl) == "number" and _rg(bj, "cooldown") ~= 0 then
												_rs(bj, "cooldown", 0)
											end
											if type(bm) == "number" and _rg(bj, "dashCooldown") ~= 0 then
												_rs(bj, "dashCooldown", 0)
											end
										end)
									end
								end
							end
						end
						function a7.ApplyJumpSystems()
							local bd = a7.GetCharacter()
							if bd == nil then
								return
							end
							local be = a7.GetHumanoid(bd)
							if be == nil then
								return
							end
							if a7.State.JumpFix == _T then
								_pc(function()
									be:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
									be:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
									be:SetStateEnabled(Enum.HumanoidStateType.Running, _T)
								end)
								local bf, bh = a7.SafeGetProp(be, "UseJumpPower")
								if bf and bh == _F then
									local bi, jh = a7.SafeGetProp(be, "JumpHeight")
									if bi and type(jh) == "number" and jh <= 0 then
										a7.SafeSetProp(be, "JumpHeight", 7.2)
									end
								else
									local bi, jp = a7.SafeGetProp(be, "JumpPower")
									if bi and type(jp) == "number" and jp <= 0 then
										a7.SafeSetProp(be, "JumpPower", 50)
									end
								end
							end
							if a7.State.JumpPowerEnabled == _T then
								if a_ == nil then
									local bf, jp = a7.SafeGetProp(be, "JumpPower")
									if bf and type(jp) == "number" then
										a_ = jp
									end
								end
								if ba == nil then
									local bf, jh = a7.SafeGetProp(be, "JumpHeight")
									if bf and type(jh) == "number" then
										ba = jh
									end
								end
								local bf = _mc(_tn(a7.State.JumpPowerValue) or 50, 0, 500)
								a7.SafeSetProp(be, "UseJumpPower", _T)
								a7.SafeSetProp(be, "JumpPower", bf)
							elseif a_ ~= nil or ba ~= nil then
								if a_ ~= nil then
									a7.SafeSetProp(be, "JumpPower", a_)
									a_ = nil
								end
								if ba ~= nil then
									a7.SafeSetProp(be, "JumpHeight", ba)
									ba = nil
								end
							end
						end
						function a7.TriggerAirJump()
							if a7.State.InfiniteJump ~= _T then
								return
							end
							local bd = os.clock()
							local be = _mc(_tn(a7.State.InfiniteJumpCooldown) or 0.08, 0.02, 1.0)
							if (bd - (a7.Runtime.LastJumpTick or 0)) < be then
								return
							end
							local bf = a7.GetCharacter()
							if bf == nil then
								return
							end
							local bh = a7.GetRootPart(bf)
							local bi = a7.GetHumanoid(bf)
							if bh == nil or bi == nil then
								return
							end
							a7.Runtime.LastJumpTick = bd
							local bj = _mc(_tn(a7.State.InfiniteJumpHeight) or 50, 10, 300)
							local bk, bl = a7.SafeGetProp(bh, "AssemblyLinearVelocity")
							if bk and _tf(bl) == "Vector3" then
								a7.SafeSetProp(bh, "AssemblyLinearVelocity", _vn(bl.X, bj, bl.Z))
							else
								local bm, bn = a7.SafeGetProp(bh, "Velocity")
								if bm and _tf(bn) == "Vector3" then
									a7.SafeSetProp(bh, "Velocity", _vn(bn.X, bj, bn.Z))
								end
							end
							_pc(function()
								bi:ChangeState(Enum.HumanoidStateType.Jumping)
							end)
						end
						function a7.InitJumpListeners()
							a7.ConnectSignal(a8, "JumpRequest", function()
								if a7.S.Unloaded then
									return
								end
								a7.TriggerAirJump()
							end, "InfJumpRequest")
							a7.ConnectSignal(a8, "InputBegan", function(bd, be)
								if be or a7.S.Unloaded then
									return
								end
								local bf, bh = a7.SafeGetProp(bd, "KeyCode")
								if bf and bh == Enum.KeyCode.Space and a7.State.InfiniteJump == _T then
									a7.TriggerAirJump()
								end
							end, "InfJumpSpaceKey")
						end
						function a7.StepMovementBlock(dt)
							a7.ApplyWalkSpeedStep(dt)
							a7.ApplyAutoSuperRun()
							a7.ApplyQDNoSlow()
							if a7.State.NoDashCD == _T then
								a7.ApplyNoDashCD()
							end
							a7.ApplyJumpSystems()
						end
						function a7.CleanupMovementBlock()
							a7.DisconnectTag("InfJumpRequest")
							a7.DisconnectTag("InfJumpSpaceKey")
							a7.RestoreNoDashCD()
							local bd = a7.GetCharacter()
							local be = bd and a7.GetHumanoid(bd)
							if be ~= nil then
								if bc then
									a7.SafeSetProp(be, "WalkSpeed", 16)
								end
								if a_ ~= nil then
									a7.SafeSetProp(be, "JumpPower", a_)
								end
								if ba ~= nil then
									a7.SafeSetProp(be, "JumpHeight", ba)
								end
							end
							bc = _F
							a_ = nil
							ba = nil
						end
					end
					do
						local a8 = a7.Services.UserInputService
						local a9 = _F
						local function a_()
							if a7.Runtime.FlyBV ~= nil then
								_pc(function()
									a7.Runtime.FlyBV:Destroy()
								end)
								a7.Runtime.FlyBV = nil
							end
							if a7.Runtime.FlyBG ~= nil then
								_pc(function()
									a7.Runtime.FlyBG:Destroy()
								end)
								a7.Runtime.FlyBG = nil
							end
						end
						local function ba(bc)
							local bd = a7.Runtime[bc]
							if bd ~= nil then
								_pc(function()
									bd:Destroy()
								end)
								a7.Runtime[bc] = nil
							end
						end
						local function bc(bd, be, bf, bh)
							local bi = a7.Runtime[bd]
							if bi ~= nil then
								local bj, bk = a7.SafeGetProp(bi, "Parent")
								if bj and bk ~= nil then
									return bi
								end
								a7.Runtime[bd] = nil
							end
							local bj, bk = _pc(function()
								local p = _iw("Part")
								p.Name = be
								p.Size = bf
								p.Anchored = _T
								p.CanCollide = _T
								p.Transparency = 1
								p.Material = Enum.Material.SmoothPlastic
								p.Color = bh or _cr(120, 180, 255)
								p.Parent = workspace
								return p
							end)
							if bj and bk ~= nil then
								a7.Runtime[bd] = bk
								return bk
							end
							return nil
						end
						local function bd(be)
							local ok, bf = _pc(function()
								return a8:IsKeyDown(be)
							end)
							return ok and bf == _T
						end
						local function be(bf, bh)
							local bi = _V3.zero
							if _tf(bf) == "CFrame" then
								local bj = bf.LookVector
								local bk = bf.RightVector
								if bd(Enum.KeyCode.W) then
									bi = bi + bj
								end
								if bd(Enum.KeyCode.S) then
									bi = bi - bj
								end
								if bd(Enum.KeyCode.D) then
									bi = bi + bk
								end
								if bd(Enum.KeyCode.A) then
									bi = bi - bk
								end
							end
							local bj = _mc(_tn(a7.State.FlyVerticalSpeed) or 1.0, 0.2, 4.0)
							if bd(Enum.KeyCode.Space) or bd(Enum.KeyCode.E) then
								bi = bi + _vn(0, bj, 0)
							end
							if bd(Enum.KeyCode.LeftControl) or bd(Enum.KeyCode.Q) then
								bi = bi - _vn(0, bj, 0)
							end
							if bi.Magnitude < 0.01 and bh ~= nil then
								local bk, bl = a7.SafeGetProp(bh, "MoveDirection")
								if bk and _tf(bl) == "Vector3" and bl.Magnitude > 0.05 then
									bi = bl
								end
							end
							if bi.Magnitude > 0.001 then
								return bi.Unit
							end
							return _V3.zero
						end
						function a7.StepFlight(dt)
							local bf = a7.GetCharacter()
							local bh = bf and a7.GetRootPart(bf)
							local bi = bf and a7.GetHumanoid(bf)
							if a7.State.Fly ~= _T or bh == nil then
								a_()
								if bi ~= nil and a7.State.Ragdoll ~= _T and a7.State.Fly == _F then
									local bj, ps = a7.SafeGetProp(bi, "PlatformStand")
									if bj and ps == _T and a7.State._FlyAppliedPlatformStand then
										a7.SafeSetProp(bi, "PlatformStand", _F)
										a7.State._FlyAppliedPlatformStand = _F
									end
								end
								return
							end
							local bj, bk = a7.SafeGetProp(workspace, "CurrentCamera")
							local bl, bm = _F, nil
							if bj and bk ~= nil then
								bl, bm = a7.SafeGetProp(bk, "CFrame")
							end
							if not bl or _tf(bm) ~= "CFrame" then
								bm = _cf(0, 0, 0)
							end
							local bn = _mc(_tn(a7.State.FlySpeed) or 60, 5, 600)
							local bo = be(bm, bi)
							local bq = _ts(a7.State.FlyMode or "BodyVelocity")
							if bq == "CFrame" then
								a_()
								if bi ~= nil then
									a7.SafeSetProp(bi, "PlatformStand", _T)
									a7.State._FlyAppliedPlatformStand = _T
								end
								a7.ZeroVelocity(bh)
								local br, bs = a7.SafeGetProp(bh, "CFrame")
								if br and _tf(bs) == "CFrame" then
									local bt = bs.Position + bo * bn * _mc(dt or 0.016, 0.001, 0.1)
									local bu = bm.LookVector
									if bu.Magnitude > 0.01 then
										a7.SafeSetProp(bh, "CFrame", _CF.lookAt(bt, bt + bu))
									else
										a7.SafeSetProp(bh, "CFrame", _cf(bt))
									end
								end
								return
							end
							if bi ~= nil then
								a7.SafeSetProp(bi, "PlatformStand", _T)
								a7.State._FlyAppliedPlatformStand = _T
							end
							local bv = a7.Runtime.FlyBV
							if bv == nil then
								local br, bs = _pc(function()
									local bt = _iw("BodyVelocity")
									bt.Name = "ZeroFlyBV"
									bt.MaxForce = _vn(9e9, 9e9, 9e9)
									bt.P = 12500
									bt.Velocity = _V3.zero
									bt.Parent = bh
									return bt
								end)
								if br then
									bv = bs
									a7.Runtime.FlyBV = bv
								end
							else
								local br, p = a7.SafeGetProp(bv, "Parent")
								if not br or p ~= bh then
									a7.SafeSetProp(bv, "Parent", bh)
								end
							end
							local bg = a7.Runtime.FlyBG
							if bg == nil then
								local br, bs = _pc(function()
									local bt = _iw("BodyGyro")
									bt.Name = "ZeroFlyBG"
									bt.MaxTorque = _vn(9e9, 9e9, 9e9)
									bt.P = 9000
									bt.D = 500
									bt.CFrame = bm
									bt.Parent = bh
									return bt
								end)
								if br then
									bg = bs
									a7.Runtime.FlyBG = bg
								end
							else
								local br, p = a7.SafeGetProp(bg, "Parent")
								if not br or p ~= bh then
									a7.SafeSetProp(bg, "Parent", bh)
								end
							end
							if bv ~= nil then
								local br = bo * bn
								if bo.Magnitude < 0.01 and a7.State.FlyHoverLock ~= _F then
									br = _V3.zero
								end
								a7.SafeSetProp(bv, "Velocity", br)
							end
							if bg ~= nil then
								a7.SafeSetProp(bg, "CFrame", bm)
							end
							if bq == "Hybrid" and bo.Magnitude > 0.01 then
								local br, bs = a7.SafeGetProp(bh, "CFrame")
								if br and _tf(bs) == "CFrame" then
									a7.SafeSetProp(bh, "CFrame", bs + bo * (bn * 0.25) * _mc(dt or 0.016, 0.001, 0.1))
								end
							end
						end
						function a7.StepAirAndWaterWalk()
							local bf = a7.GetCharacter()
							local bh = bf and a7.GetRootPart(bf)
							local bi = bf and a7.GetHumanoid(bf)
							if a7.State.AirWalk == _T and bh ~= nil then
								local bj, bk = a7.SafeGetProp(bh, "CFrame")
								local bl, bm = 0, 2
								if bi ~= nil then
									bl, bm = a7.SafeGetProp(bi, "HipHeight")
								end
								local bn = (bl and type(bm) == "number" and bm > 0) and (bm + 1.55) or 3.1
								if bj and _tf(bk) == "CFrame" then
									local bo = bk.Position
									if a7.Runtime.LastAirWalkY == nil then
										a7.Runtime.LastAirWalkY = bo.Y - bn
									end
									if bd(Enum.KeyCode.LeftControl) then
										a7.Runtime.LastAirWalkY -= 0.6
									elseif bd(Enum.KeyCode.Space) then
										a7.Runtime.LastAirWalkY = _mx(a7.Runtime.LastAirWalkY, bo.Y - bn)
									end
									local bq = bc("AirWalkPart", "ZeroAirWalkPad", _vn(10, 1, 10), _cr(100, 180, 255))
									if bq ~= nil then
										a7.SafeSetProp(bq, "CFrame", _cf(bo.X, a7.Runtime.LastAirWalkY, bo.Z))
									end
								end
							else
								a7.Runtime.LastAirWalkY = nil
								ba("AirWalkPart")
							end
							if a7.State.JesusWalk == _T and bh ~= nil then
								local bj, bk = a7.SafeGetProp(bh, "CFrame")
								if bj and _tf(bk) == "CFrame" then
									local bl = bk.Position
									local bm = nil
									local bn, bo = _pc(function()
										local bq = _RP.new()
										bq.FilterType = Enum.RaycastFilterType.Exclude
										bq.FilterDescendantsInstances = { bf }
										bq.IgnoreWater = _F
										return workspace:Raycast(bl + _vn(0, 6, 0), _vn(0, -32, 0), bq)
									end)
									if bn and bo ~= nil and bo.Material == Enum.Material.Water then
										bm = bo.Position.Y
									end
									if bm ~= nil then
										local bq =
											bc("WaterWalkPart", "ZeroWaterWalkPad", _vn(14, 1.2, 14), _cr(70, 210, 230))
										if bq ~= nil then
											a7.SafeSetProp(bq, "CFrame", _cf(bl.X, bm - 0.35, bl.Z))
										end
									else
										ba("WaterWalkPart")
									end
								end
							else
								ba("WaterWalkPart")
							end
						end
						function a7.RestoreExtendedNoclip()
							for bf, bh in _pr(a7.SavedNoclipParts) do
								if bf ~= nil then
									a7.SafeSetProp(bf, "CanCollide", bh)
								end
							end
							table.clear(a7.SavedNoclipParts)
							if type(a6.restoreNoclip) == "function" then
								_pc(a6.restoreNoclip)
							end
							a9 = _F
						end
						function a7.StepExtendedNoclip()
							if a7.State.Noclip ~= _T then
								if a9 then
									a7.RestoreExtendedNoclip()
								end
								return
							end
							local bf = a7.GetCharacter()
							if bf == nil then
								return
							end
							a9 = _T
							for _, bh in _ip(a7.GetAllBaseParts(bf)) do
								if a7.SavedNoclipParts[bh] == nil then
									local bi, cc = a7.SafeGetProp(bh, "CanCollide")
									if bi then
										a7.SavedNoclipParts[bh] = cc
									end
								end
								a7.SafeSetProp(bh, "CanCollide", _F)
							end
						end
						function a7.StepAntiVoid()
							if a7.State.AntiVoid ~= _T then
								if a7.Runtime.OrigFallenHeight ~= nil then
									a7.SafeSetProp(workspace, "FallenPartsDestroyHeight", a7.Runtime.OrigFallenHeight)
									a7.Runtime.OrigFallenHeight = nil
								end
								return
							end
							if a7.Runtime.OrigFallenHeight == nil then
								local bf, fh = a7.SafeGetProp(workspace, "FallenPartsDestroyHeight")
								if bf and type(fh) == "number" then
									a7.Runtime.OrigFallenHeight = fh
								end
							end
							a7.SafeSetProp(workspace, "FallenPartsDestroyHeight", -1e9)
							local bf = a7.GetCharacter()
							local bh = bf and a7.GetRootPart(bf)
							local bi = bf and a7.GetHumanoid(bf)
							if bh == nil then
								return
							end
							local bj, bk = a7.SafeGetProp(bh, "CFrame")
							if not bj or _tf(bk) ~= "CFrame" then
								return
							end
							local bl = _tn(a7.State.VoidFloorY) or -120
							if bi ~= nil then
								local bm, bn = a7.SafeGetProp(bi, "FloorMaterial")
								if bm and bn ~= Enum.Material.Air and bk.Position.Y > (bl + 15) then
									a7.Runtime.LastSafeCFrame = bk
									a6.LastSafeCFrame = bk
								end
							end
							if bk.Position.Y < bl then
								local bm = _ts(a7.State.AntiVoidMethod or "SafeReturn")
								a7.ZeroVelocity(bh)
								if bm == "FloatBounce" then
									a7.SafeSetProp(bh, "CFrame", _cf(bk.Position.X, _mx(bl + 40, 25), bk.Position.Z))
									a7.SafeSetProp(bh, "AssemblyLinearVelocity", _vn(0, 45, 0))
								else
									local bn = a7.Runtime.LastSafeCFrame
										or a6.LastSafeCFrame
										or _cf(bk.Position.X, 40, bk.Position.Z)
									a7.SafeSetProp(bh, "CFrame", bn + _vn(0, 4, 0))
								end
							end
						end
						function a7.StepTraversalBlock(dt)
							a7.StepFlight(dt)
							a7.StepAirAndWaterWalk()
							a7.StepExtendedNoclip()
							a7.StepAntiVoid()
						end
						function a7.CleanupTraversalBlock()
							a_()
							ba("AirWalkPart")
							ba("WaterWalkPart")
							a7.RestoreExtendedNoclip()
							if a7.Runtime.OrigFallenHeight ~= nil then
								a7.SafeSetProp(workspace, "FallenPartsDestroyHeight", a7.Runtime.OrigFallenHeight)
								a7.Runtime.OrigFallenHeight = nil
							end
							local bf = a7.GetCharacter()
							local bh = bf and a7.GetHumanoid(bf)
							if bh ~= nil and a7.State._FlyAppliedPlatformStand then
								a7.SafeSetProp(bh, "PlatformStand", _F)
								a7.State._FlyAppliedPlatformStand = _F
							end
						end
					end
					do
						local a8 = _F
						local a9 = _F
						local a_ = _F
						local ba = _F
						local bc = _F
						local bd = 0
						function a7.RestoreFreeze()
							for be, bf in _pr(a7.SavedFreezeParts) do
								if be ~= nil then
									a7.SafeSetProp(be, "Anchored", bf)
								end
							end
							table.clear(a7.SavedFreezeParts)
							a8 = _F
						end
						function a7.ApplyFreeze()
							local be = a7.GetCharacter()
							if a7.State.Freeze ~= _T or be == nil then
								if a8 then
									a7.RestoreFreeze()
								end
								return
							end
							a8 = _T
							for _, bf in _ip(a7.GetAllBaseParts(be)) do
								if a7.SavedFreezeParts[bf] == nil then
									local bh, bi = a7.SafeGetProp(bf, "Anchored")
									if bh then
										a7.SavedFreezeParts[bf] = bi
									end
								end
								a7.SafeSetProp(bf, "Anchored", _T)
								a7.ZeroVelocity(bf)
							end
						end
						function a7.RestorePhysicalProperties()
							for be, bf in _pr(a7.SavedPhysics) do
								if be ~= nil and type(bf) == "table" then
									a7.SafeSetProp(be, "Massless", bf.Massless)
									a7.SafeSetProp(be, "CustomPhysicalProperties", bf.Props)
								end
							end
							table.clear(a7.SavedPhysics)
							a9 = _F
						end
						function a7.ApplyPhysicsModifiers()
							local be = a7.GetCharacter()
							local bf = (a7.State.Massless == _T)
								or (a7.State.ZeroGravity == _T)
								or (a7.State.LowFriction == _T)
							if not bf or be == nil then
								if a9 then
									a7.RestorePhysicalProperties()
								end
								return
							end
							a9 = _T
							local bh = (a7.State.ZeroGravity == _T) and 0.01 or 0.7
							local bi = (a7.State.LowFriction == _T) and 0 or 0.3
							local bj = (a7.State.LowFriction == _T) and 0 or 0.5
							local bk, bl = _pc(function()
								if a7.State.ZeroGravity == _T and a7.State.LowFriction == _T then
									return PhysicalProperties.new(0, 0, 0, 0, 0)
								end
								return PhysicalProperties.new(bh, bi, bj, 1, 1)
							end)
							for _, bm in _ip(a7.GetAllBaseParts(be)) do
								if a7.SavedPhysics[bm] == nil then
									local bn, bo = a7.SafeGetProp(bm, "Massless")
									local bq, br = a7.SafeGetProp(bm, "CustomPhysicalProperties")
									a7.SavedPhysics[bm] = { Massless = bn and bo or _F, Props = bq and br or nil }
								end
								if a7.State.Massless == _T or a7.State.ZeroGravity == _T then
									a7.SafeSetProp(bm, "Massless", _T)
								end
								if bk and bl ~= nil and (a7.State.ZeroGravity == _T or a7.State.LowFriction == _T) then
									a7.SafeSetProp(bm, "CustomPhysicalProperties", bl)
								end
							end
						end
						function a7.DestroySpinMovers()
							if a7.Runtime.SpinBAV ~= nil then
								_pc(function()
									a7.Runtime.SpinBAV:Destroy()
								end)
								a7.Runtime.SpinBAV = nil
							end
							local be = a7.GetCharacter()
							if be ~= nil then
								for _, bf in _ip(a7.GetAllBaseParts(be)) do
									local bh = a7.FindChild(bf, "ZeroSpinBAV", _F)
									if bh ~= nil then
										_pc(function()
											bh:Destroy()
										end)
									end
									a7.SafeSetProp(bf, "AssemblyAngularVelocity", _V3.zero)
									a7.SafeSetProp(bf, "RotVelocity", _V3.zero)
								end
							end
						end
						function a7.StepSpinBot(dt)
							local be = a7.GetCharacter()
							local bf = be and a7.GetRootPart(be)
							if a7.State.SpinBot ~= _T or bf == nil then
								if a7.Runtime.SpinBAV ~= nil then
									a7.DestroySpinMovers()
								end
								return
							end
							local bh = _mc(_tn(a7.State.SpinSpeed) or 25, 1, 200)
							local bi = _ts(a7.State.SpinAxis or "Y")
							local bj = _vn(0, bh, 0)
							if bi == "XYZ" then
								bj = _vn(bh, bh, bh)
							elseif bi == "Random" then
								bd += (dt or 0.016) * 4
								bj = _vn(math.sin(bd) * bh, bh, math.cos(bd) * bh)
							end
							local bk = a7.Runtime.SpinBAV
							if bk == nil then
								local bl, bm = _pc(function()
									local bn = _iw("BodyAngularVelocity")
									bn.Name = "ZeroSpinBAV"
									bn.MaxTorque = _vn(9e9, 9e9, 9e9)
									bn.P = 12500
									bn.AngularVelocity = bj
									bn.Parent = bf
									return bn
								end)
								if bl then
									bk = bm
									a7.Runtime.SpinBAV = bk
								end
							else
								local bl, bm = a7.SafeGetProp(bk, "Parent")
								if not bl or bm ~= bf then
									a7.SafeSetProp(bk, "Parent", bf)
								end
								a7.SafeSetProp(bk, "AngularVelocity", bj)
							end
							local bl, bm = a7.SafeGetProp(bf, "CFrame")
							if bl and _tf(bm) == "CFrame" then
								local bn = bh * 0.2 * _mc(dt or 0.016, 0.001, 0.05)
								a7.SafeSetProp(bf, "CFrame", bm * _ca(0, bn, 0))
							end
						end
						function a7.RunFlingBurst(be)
							if a7.Runtime.IsFlinging then
								a7.Notify("Fling", "A fling sequence is already running.", 2.5)
								return _F
							end
							local bf = a7.GetCharacter()
							local bh = bf and a7.GetRootPart(bf)
							local bi = bf and a7.GetHumanoid(bf)
							if bf == nil or bh == nil or bi == nil then
								a7.Notify("Fling Unavailable", "Local character root part is not spawned yet.", 3)
								return _F
							end
							local bj, bk = a7.SafeGetProp(bh, "CFrame")
							if not bj or _tf(bk) ~= "CFrame" then
								a7.Notify("Fling Unavailable", "Could not read starting CFrame.", 3)
								return _F
							end
							local bl = nil
							local bm = a7.SanitizePlayerName(_ts(be or a7.State.FlingTarget or ""))
							if bm ~= "" and bm ~= "--" then
								for _, bn in _ip(a7.Services.Players:GetPlayers()) do
									if bn ~= a7.Services.LocalPlayer then
										local bo, bq = a7.SafeGetProp(bn, "Name")
										if bo and bq == bm then
											bl = bn
											break
										end
									end
								end
							end
							a7.Runtime.IsFlinging = _T
							local bn = _mc(_tn(a7.State.FlingPower) or 320, 40, 1400)
							local bo = _mc(_tn(a7.State.FlingDuration) or 1.0, 0.2, 4.0)
							local bq = _vn(bn * 0.25, bn, bn * 0.25)
							_tks(function()
								local br = {}
								for _, bs in _ip(a7.GetAllBaseParts(bf)) do
									local bt, m = a7.SafeGetProp(bs, "Massless")
									br[bs] = bt and m or _F
									a7.SafeSetProp(bs, "Massless", _T)
								end
								local bs = os.clock() + bo
								local bt = math.ceil(bo / 0.03) + 5
								local bu = 0
								while bu < bt and os.clock() < bs do
									if a7.S.Unloaded or a7.Runtime.UnloadRequested or not a7.Runtime.IsFlinging then
										break
									end
									if bl ~= nil then
										local bw = a7.GetCharacter(bl)
										local bx = bw and a7.GetRootPart(bw)
										if bx ~= nil then
											local by, bz = a7.SafeGetProp(bx, "CFrame")
											if by and _tf(bz) == "CFrame" then
												a7.SafeSetProp(bh, "CFrame", bz * _cf(0, 0, 0.8))
											end
										end
									end
									a7.SafeSetProp(bh, "AssemblyAngularVelocity", bq)
									a7.SafeSetProp(bh, "RotVelocity", bq)
									bu += 1
									local bw = _pc(task.wait, 0.03)
									if not bw then
										break
									end
								end
								a7.ZeroCharacterVelocity(bf)
								for bw, bx in _pr(br) do
									if bw ~= nil then
										a7.SafeSetProp(bw, "Massless", bx)
									end
								end
								a7.SafeSetProp(bh, "CFrame", bk)
								a7.Runtime.IsFlinging = _F
							end)
							return _T
						end
						function a7.RestoreAvatarScale()
							for be, bf in _pr(a7.SavedScale) do
								if be ~= nil then
									a7.SafeSetProp(be, "Value", bf)
								end
							end
							table.clear(a7.SavedScale)
							a_ = _F
						end
						function a7.ApplyAvatarScale()
							local be = a7.GetCharacter()
							local bf = be and a7.GetHumanoid(be)
							local bh = (a7.State.AvatarScaleEnabled == _T) or (a7.State.BigHead == _T)
							if not bh or bf == nil then
								if a_ then
									a7.RestoreAvatarScale()
								end
								return
							end
							a_ = _T
							local bi = _mc(_tn(a7.State.AvatarScaleValue) or 1.0, 0.3, 4.0)
							local bj = { "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }
							for _, bk in _ip(bj) do
								local bl = a7.FindChild(bf, bk, _F)
								if bl ~= nil and (a7.IsA(bl, "NumberValue") or a7.IsA(bl, "IntValue")) then
									if a7.SavedScale[bl] == nil then
										local bm, v = a7.SafeGetProp(bl, "Value")
										if bm and type(v) == "number" then
											a7.SavedScale[bl] = v
										end
									end
									local bm = bi
									if bk == "HeadScale" and a7.State.BigHead == _T then
										bm = _mx(bm, 2.25)
									end
									a7.SafeSetProp(bl, "Value", bm)
								end
							end
						end
						function a7.RestoreCharInvis()
							for be, bf in _pr(a7.SavedInvis) do
								if be ~= nil then
									a7.SafeSetProp(be, "LocalTransparencyModifier", bf)
								end
							end
							table.clear(a7.SavedInvis)
							ba = _F
						end
						function a7.ApplyCharInvis()
							local be = a7.GetCharacter()
							if a7.State.CharInvis ~= _T or be == nil then
								if ba then
									a7.RestoreCharInvis()
								end
								return
							end
							ba = _T
							for _, bf in _ip(a7.GetDescendantsSafe(be)) do
								if a7.IsA(bf, "BasePart") or a7.IsA(bf, "Decal") then
									if a7.SavedInvis[bf] == nil then
										local bh, bi = a7.SafeGetProp(bf, "LocalTransparencyModifier")
										if bh and type(bi) == "number" then
											a7.SavedInvis[bf] = bi
										end
									end
									a7.SafeSetProp(bf, "LocalTransparencyModifier", 0.72)
								end
							end
						end
						function a7.RestoreAnimations()
							for be, bf in _pr(a7.SavedAnimSpeeds) do
								if be ~= nil then
									_pc(function()
										be:AdjustSpeed(bf)
									end)
								end
							end
							table.clear(a7.SavedAnimSpeeds)
							bc = _F
						end
						function a7.ApplyAnimationControls()
							local be = a7.GetCharacter()
							local bf = be and a7.GetHumanoid(be)
							local bh = (a7.State.NoAnims == _T)
							local bi = (a7.State.AnimSpeedEnabled == _T)
							if (not bh and not bi) or bf == nil then
								if bc then
									a7.RestoreAnimations()
								end
								return
							end
							local bj = a7.FindChildOfClass(bf, "Animator") or bf
							local bk, bl = _pc(function()
								return bj:GetPlayingAnimationTracks()
							end)
							if not bk or type(bl) ~= "table" then
								return
							end
							bc = _T
							local bm = _mc(_tn(a7.State.AnimSpeedValue) or 1.0, 0.1, 20.0)
							for _, bn in _ip(bl) do
								if bh then
									_pc(function()
										bn:Stop(0)
									end)
								elseif bi then
									if a7.SavedAnimSpeeds[bn] == nil then
										local bo, bq = a7.SafeGetProp(bn, "Speed")
										a7.SavedAnimSpeeds[bn] = (bo and type(bq) == "number") and bq or 1.0
									end
									_pc(function()
										bn:AdjustSpeed(bm)
									end)
								end
							end
						end
						function a7.BindCharacterStateSignals(be, bf)
							if bf == nil then
								return
							end
							a7.ConnectSignal(bf, "StateChanged", function(bh, bi)
								if a7.S.Unloaded then
									return
								end
								if a7.State.NoFallDmg == _T then
									if bi == Enum.HumanoidStateType.Landed then
										local c = a7.GetCharacter()
										local bj = c and a7.GetRootPart(c)
										if bj ~= nil then
											local bk, bl = a7.SafeGetProp(bj, "AssemblyLinearVelocity")
											if bk and _tf(bl) == "Vector3" and bl.Y < -40 then
												a7.SafeSetProp(bj, "AssemblyLinearVelocity", _vn(bl.X, -5, bl.Z))
											end
										end
									end
								end
								if a7.State.NoRagdoll == _T then
									if
										bi == Enum.HumanoidStateType.Ragdoll
										or bi == Enum.HumanoidStateType.FallingDown
									then
										a7.SafeSetProp(bf, "PlatformStand", _F)
										_pc(function()
											bf:ChangeState(Enum.HumanoidStateType.GettingUp)
										end)
									end
								end
							end, "HumStateChanged")
							local bh = a7.GetChildrenSafe(be)
							for _, bi in _ip(bh) do
								if a7.IsA(bi, "Tool") then
									a7.ConnectSignal(bi, "Activated", function()
										if a7.State.NoDashCD == _T then
											a7.ApplyNoDashCD()
										end
									end, "ActiveToolHook")
								end
							end
						end
						function a7.StepPhysicsBlock(dt)
							local be = a7.GetCharacter()
							local bf = be and a7.GetHumanoid(be)
							if bf ~= nil then
								if a7.State.Sit == _T then
									a7.SafeSetProp(bf, "Sit", _T)
								end
								if a7.State.Ragdoll == _T then
									a7.SafeSetProp(bf, "PlatformStand", _T)
								elseif a7.State.NoRagdoll == _T and a7.State.Fly ~= _T then
									local bh, ps = a7.SafeGetProp(bf, "PlatformStand")
									if bh and ps == _T then
										a7.SafeSetProp(bf, "PlatformStand", _F)
									end
								end
								if a7.State.NoFallDmg == _T then
									local bh = a7.GetRootPart(be)
									if bh ~= nil then
										local bi, bj = a7.SafeGetProp(bh, "AssemblyLinearVelocity")
										if bi and _tf(bj) == "Vector3" and bj.Y < -75 then
											a7.SafeSetProp(bh, "AssemblyLinearVelocity", _vn(bj.X, -45, bj.Z))
										end
									end
								end
							end
							a7.ApplyFreeze()
							a7.ApplyPhysicsModifiers()
							a7.StepSpinBot(dt)
							a7.ApplyAvatarScale()
							a7.ApplyCharInvis()
							a7.ApplyAnimationControls()
						end
						function a7.CleanupPhysicsBlock()
							a7.Runtime.IsFlinging = _F
							a7.DisconnectTag("HumStateChanged")
							a7.DisconnectTag("ActiveToolHook")
							a7.RestoreFreeze()
							a7.RestorePhysicalProperties()
							a7.DestroySpinMovers()
							a7.RestoreAvatarScale()
							a7.RestoreCharInvis()
							a7.RestoreAnimations()
							local be = a7.GetCharacter()
							local bf = be and a7.GetHumanoid(be)
							if bf ~= nil then
								if a7.State.Sit == _T then
									a7.SafeSetProp(bf, "Sit", _F)
								end
								if a7.State.Ragdoll == _T then
									a7.SafeSetProp(bf, "PlatformStand", _F)
								end
							end
						end
					end
					do
						local a8 = a7.Services.LocalPlayer
						local a9 = a7.Services.RunService
						local a_ = a7.Services.HttpService
						local ba = a7.Services.UserInputService
						local bc = "KatalystHub/TheVeil_SavedSpots.json"
						local bd = {
							["The Pit"] = { "The Pit", "ThePit", "Pit" },
							["The Cell Of Life"] = {
								"The Cell Of Life",
								"CellOfLife",
								"CellOfLifeArena",
								"CellOfLifeCrystalInteraction",
							},
							["Sky Island"] = { "Sky Island", "SkyIsland", "Sky" },
							["Roman Antique"] = { "Roman Antique", "RomanAntique", "Roman" },
							["Goblin Army"] = { "Goblin Army", "GoblinArmy", "GoblinCamp", "Goblin" },
						}
						function a7.CancelActiveTravel()
							if a7.Runtime.ActiveLerpCancel ~= nil then
								a7.Runtime.ActiveLerpCancel.cancelled = _T
								a7.Runtime.ActiveLerpCancel = nil
							end
							if a7.Runtime.RenderStepBoundName ~= nil then
								_pc(function()
									a9:UnbindFromRenderStep(a7.Runtime.RenderStepBoundName)
								end)
								a7.Runtime.RenderStepBoundName = nil
							end
							if type(a6.cancelActiveTween) == "function" then
								_pc(a6.cancelActiveTween)
							end
						end
						function a7.TravelToCFrame(be, bf)
							bf = type(bf) == "table" and bf or {}
							if _tf(be) ~= "CFrame" then
								a7.Notify("Teleport", "Target CFrame is invalid.", 2.5)
								return _F
							end
							if
								a7.IsInCutsceneOrMenu()
								and a7.State.CutsceneBypassTP ~= _T
								and bf.ignoreMenuGuard ~= _T
							then
								a7.Notify(
									"Teleport Paused",
									"Disabled during menu or cutscene (enable Cutscene Bypass to override).",
									3
								)
								return _F
							end
							local bh = a7.GetCharacter()
							local bi = bh and a7.GetRootPart(bh)
							if bh == nil or bi == nil then
								a7.Notify("Teleport Unavailable", "Local character is not spawned yet.", 2.5)
								return _F
							end
							a7.CancelActiveTravel()
							a7.ZeroCharacterVelocity(bh)
							if a7.State.StreamBeforeTP == _T and bf.skipStream ~= _T then
								_pc(function()
									a8:RequestStreamAroundAsync(be.Position)
								end)
							end
							local bj = _ts(bf.mode or a7.State.TravelMode or "Tween")
							local bk = _mc(_tn(bf.speed or a7.State.TravelSpeed) or 120, 10, 1000)
							if bj == "Instant" then
								local bl = a7.SafeSetProp(bi, "CFrame", be)
								if bl then
									a7.ZeroVelocity(bi)
								end
								return bl
							elseif bj == "Pivot" then
								local bl = _pc(function()
									bh:PivotTo(be)
								end)
								if bl then
									a7.ZeroVelocity(bi)
									return _T
								end
								return a7.SafeSetProp(bi, "CFrame", be)
							elseif bj == "Tween" and type(a6.tpToCFrame) == "function" then
								local bl, bm = _pc(a6.tpToCFrame, be, _T, bk)
								if bl and bm ~= _F then
									return _T
								end
							end
							local bl, bm = a7.SafeGetProp(bi, "CFrame")
							if not bl or _tf(bm) ~= "CFrame" then
								return a7.SafeSetProp(bi, "CFrame", be)
							end
							local bn = (be.Position - bm.Position).Magnitude
							local bo = _mc(bn / bk, 0.05, 25.0)
							local bq = { cancelled = _F }
							a7.Runtime.ActiveLerpCancel = bq
							if bj == "RenderStep" then
								local br = "ZeroVeilTravel_" .. _ts(_mf(os.clock() * 1000))
								a7.Runtime.RenderStepBoundName = br
								local bs = os.clock()
								local bt = _pc(function()
									a9:BindToRenderStep(br, Enum.RenderPriority.Character.Value + 2, function()
										if bq.cancelled or a7.S.Unloaded or a7.Runtime.UnloadRequested then
											_pc(function()
												a9:UnbindFromRenderStep(br)
											end)
											if a7.Runtime.RenderStepBoundName == br then
												a7.Runtime.RenderStepBoundName = nil
											end
											return
										end
										local bu = _mc((os.clock() - bs) / bo, 0, 1)
										local bw = a7.GetRootPart()
										if bw ~= nil then
											a7.SafeSetProp(bw, "CFrame", bm:Lerp(be, bu))
											a7.ZeroVelocity(bw)
										end
										if bu >= 1 then
											bq.cancelled = _T
											_pc(function()
												a9:UnbindFromRenderStep(br)
											end)
											if a7.Runtime.RenderStepBoundName == br then
												a7.Runtime.RenderStepBoundName = nil
											end
										end
									end)
								end)
								if bt then
									return _T
								end
							end
							_tks(function()
								local br = os.clock()
								local bs = math.ceil(bo / 0.016) + 20
								local bt = 0
								while bt < bs and not bq.cancelled and not a7.S.Unloaded do
									local bu = _mc((os.clock() - br) / bo, 0, 1)
									local bw = a7.GetRootPart()
									if bw ~= nil then
										a7.SafeSetProp(bw, "CFrame", bm:Lerp(be, bu))
										a7.ZeroVelocity(bw)
									end
									if bu >= 1 then
										break
									end
									bt += 1
									local bx = _pc(task.wait)
									if not bx then
										break
									end
								end
								if a7.Runtime.ActiveLerpCancel == bq then
									a7.Runtime.ActiveLerpCancel = nil
								end
							end)
							return _T
						end
						function a7.CollectWaypoints()
							local be = {}
							local bf = {}
							local bh = a7.FindChild(workspace, "Waypoints", _F)
								or a7.FindChild(workspace, "TeleportLocations", _F)
								or a7.FindChild(workspace, "Locations", _F)
							if bh ~= nil then
								for _, bi in _ip(a7.GetChildrenSafe(bh)) do
									local bj, bk = a7.SafeGetProp(bi, "Name")
									local bl = a7.ResolvePart(bi)
									if bj and type(bk) == "string" and bl ~= nil and not bf[bk] then
										bf[bk] = _T
										_tin(be, { Name = bk, Instance = bi, Part = bl })
									end
								end
							end
							table.sort(be, function(a, b)
								return a.Name < b.Name
							end)
							return be
						end
						function a7.TeleportToWaypointName(be)
							local bf = _ts(be or "")
							if bf == "" or bf == "--" then
								a7.Notify("Waypoint", "Select a waypoint first.", 2.5)
								return _F
							end
							for _, wp in _ip(a7.CollectWaypoints()) do
								if wp.Name == bf then
									local bh, cf = a7.SafeGetProp(wp.Part, "CFrame")
									if bh and _tf(cf) == "CFrame" then
										return a7.TravelToCFrame(cf + _vn(0, 4, 0))
									end
								end
							end
							local bh = a7.SafeFireRemote("TeleportToWaypoint", bf)
							if bh then
								return _T
							end
							a7.Notify("Waypoint", "Could not locate waypoint: " .. bf, 3)
							return _F
						end
						function a7.UnlockAllWaypoints(be)
							local bf = a7.CollectWaypoints()
							if #bf == 0 then
								a7.Notify("Waypoints", "No waypoint objects found in workspace.", 3)
								return _F
							end
							local bh = a7.GetRootPart()
							if bh == nil then
								a7.Notify("Waypoints", "Character not spawned yet.", 2.5)
								return _F
							end
							local bi, bj = a7.SafeGetProp(bh, "CFrame")
							_tks(function()
								local bk = 0
								for bl, wp in _ip(bf) do
									if bl > 60 or a7.S.Unloaded or a7.Runtime.UnloadRequested then
										break
									end
									if not a7.Runtime.UnlockedWaypoints[wp.Name] then
										local bm, cf = a7.SafeGetProp(wp.Part, "CFrame")
										if bm and _tf(cf) == "CFrame" then
											a7.SafeSetProp(bh, "CFrame", cf + _vn(0, 3, 0))
											a7.ZeroVelocity(bh)
											a7.Runtime.UnlockedWaypoints[wp.Name] = _T
											bk += 1
											local bn = a7.FindChildOfClass(wp.Instance, "ProximityPrompt")
												or a7.FindChildOfClass(wp.Part, "ProximityPrompt")
											if bn ~= nil and type(a6.firePrompt) == "function" then
												_pc(a6.firePrompt, bn)
											end
											local bo = _pc(task.wait, 0.25)
											if not bo then
												break
											end
										end
									end
								end
								if be and bi and _tf(bj) == "CFrame" then
									local bl = a7.GetRootPart()
									if bl ~= nil then
										a7.SafeSetProp(bl, "CFrame", bj)
										a7.ZeroVelocity(bl)
									end
								end
								a7.Notify("Waypoints", _sf("Visited %d waypoint(s).", bk), 3)
							end)
							return _T
						end
						function a7.FindAreaAnchor(be)
							local bf = bd[be] or { _ts(be or "") }
							for _, bh in _ip(bf) do
								local bi = a7.FindChild(workspace, bh, _T)
								local bj = a7.ResolvePart(bi)
								if bj ~= nil then
									return bj
								end
							end
							local bh = a7.FindChild(workspace, "Map", _F) or a7.FindChild(workspace, "Areas", _F)
							if bh ~= nil then
								for _, bi in _ip(a7.GetDescendantsSafe(bh)) do
									local bj, bk = a7.SafeGetProp(bi, "Name")
									if bj and type(bk) == "string" then
										local bl = _slw(bk)
										for _, bm in _ip(bf) do
											if _sfi(bl, _slw(bm), 1, _T) then
												local bn = a7.ResolvePart(bi)
												if bn ~= nil then
													return bn
												end
											end
										end
									end
								end
							end
							return nil
						end
						function a7.TeleportToArea(be)
							local bf = _ts(be or "")
							if bf == "" or bf == "--" then
								a7.Notify("Area Teleport", "Select an area first.", 2.5)
								return _F
							end
							local bh = a7.FindAreaAnchor(bf)
							if bh == nil then
								a7.Notify("Area Teleport", "Area anchor not loaded yet: " .. bf, 3)
								return _F
							end
							local bi, cf = a7.SafeGetProp(bh, "CFrame")
							if bi and _tf(cf) == "CFrame" then
								local bj = _mc(_tn(a7.State.AreaTeleportOffset) or 4, 0, 40)
								return a7.TravelToCFrame(cf + _vn(0, bj, 0))
							end
							return _F
						end
						function a7.TeleportToNPC(be)
							local bf = _ts(be or "")
							if bf == "" or bf == "--" then
								a7.Notify("NPC Teleport", "Select an NPC first.", 2.5)
								return _F
							end
							local bh = {
								a7.FindChild(workspace, "NPCs", _F),
								a7.FindChild(workspace, "Merchants", _F),
								a7.FindChild(workspace, "QuestNPCs", _F),
								workspace,
							}
							local bi = nil
							for _, bj in _ip(bh) do
								if bj ~= nil then
									local bk = a7.FindChild(bj, bf, _T)
									if bk ~= nil then
										bi = bk
										break
									end
								end
							end
							local bj = a7.ResolvePart(bi)
							if bj == nil then
								a7.Notify("NPC Teleport", "NPC not found in workspace: " .. bf, 3)
								return _F
							end
							local bk, cf = a7.SafeGetProp(bj, "CFrame")
							if bk and _tf(cf) == "CFrame" then
								local bl = _mc(_tn(a7.State.NpcTeleportOffset) or 3, 0, 30)
								return a7.TravelToCFrame(cf + _vn(2, bl, 0))
							end
							return _F
						end
						function a7.TeleportToNearestMob()
							local be = a7.GetRootPart()
							if be == nil then
								a7.Notify("Mob Teleport", "Character not spawned yet.", 2.5)
								return _F
							end
							local bf, bh = a7.SafeGetProp(be, "CFrame")
							if not bf or _tf(bh) ~= "CFrame" then
								return _F
							end
							local bi = {}
							if type(a6.collectMobs) == "function" then
								local bj, bk = _pc(a6.collectMobs)
								if bj and type(bk) == "table" then
									bi = bk
								end
							end
							local bj = nil
							local bk = math.huge
							for _, bl in _ip(bi) do
								local bm = a7.ResolvePart(bl)
								if bm ~= nil then
									local bn, bo = a7.SafeGetProp(bm, "CFrame")
									if bn and _tf(bo) == "CFrame" then
										local d = (bo.Position - bh.Position).Magnitude
										if d < bk then
											bk = d
											bj = bm
										end
									end
								end
							end
							if bj == nil then
								a7.Notify("Mob Teleport", "No active mobs detected nearby.", 2.5)
								return _F
							end
							local bl, cf = a7.SafeGetProp(bj, "CFrame")
							if bl and _tf(cf) == "CFrame" then
								return a7.TravelToCFrame(cf + _vn(0, 4, 4))
							end
							return _F
						end
						function a7.TeleportToNearestDrop()
							local be = a7.GetRootPart()
							if be == nil then
								a7.Notify("Drop Teleport", "Character not spawned yet.", 2.5)
								return _F
							end
							local bf, bh = a7.SafeGetProp(be, "CFrame")
							if not bf or _tf(bh) ~= "CFrame" then
								return _F
							end
							local bi = a7.FindChild(workspace, "Drops", _F) or a7.FindChild(workspace, "Loot", _F)
							if bi == nil then
								a7.Notify("Drop Teleport", "No Drops folder present in workspace.", 2.5)
								return _F
							end
							local bj = nil
							local bk = math.huge
							for _, bl in _ip(a7.GetChildrenSafe(bi)) do
								local bm = a7.ResolvePart(bl)
								if bm ~= nil then
									local bn, bo = a7.SafeGetProp(bm, "CFrame")
									if bn and _tf(bo) == "CFrame" then
										local d = (bo.Position - bh.Position).Magnitude
										if d < bk then
											bk = d
											bj = bm
										end
									end
								end
							end
							if bj == nil then
								a7.Notify("Drop Teleport", "No world drops found.", 2.5)
								return _F
							end
							local bl, cf = a7.SafeGetProp(bj, "CFrame")
							if bl and _tf(cf) == "CFrame" then
								return a7.TravelToCFrame(cf + _vn(0, 3, 0))
							end
							return _F
						end
						function a7.LoadSavedSpotsFromDisk()
							local be = a7.SafeReadFile(bc)
							if type(be) ~= "string" or be == "" then
								return _F
							end
							local bf, bh = _pc(function()
								return a_:JSONDecode(be)
							end)
							if not bf or type(bh) ~= "table" then
								return _F
							end
							for bi, bj in _pr(bh) do
								if type(bi) == "string" and type(bj) == "table" and type(bj.x) == "number" then
									a7.SavedSpots[bi] = { x = bj.x, y = _tn(bj.y) or 0, z = _tn(bj.z) or 0 }
								end
							end
							return _T
						end
						function a7.SaveSpotsToDisk()
							local be, bf = _pc(function()
								return a_:JSONEncode(a7.SavedSpots)
							end)
							if not be or type(bf) ~= "string" then
								return _F
							end
							return a7.SafeWriteFile(bc, bf)
						end
						function a7.GetSavedSpotNames()
							local be = {}
							for bf in _pr(a7.SavedSpots) do
								_tin(be, bf)
							end
							table.sort(be)
							if #be == 0 then
								_tin(be, "--")
							end
							return be
						end
						function a7.SaveCurrentSpot(be)
							local bf = _smt(_ts(be or a7.State.SavedSpotName or "Spot_1"), "^%s*(.-)%s*$")
							if bf == "" or bf == "--" then
								bf = "Spot_1"
							end
							local bh = a7.GetRootPart()
							if bh == nil then
								a7.Notify("Saved Spots", "Spawn character before saving a position.", 2.5)
								return _F
							end
							local bi, cf = a7.SafeGetProp(bh, "CFrame")
							if not bi or _tf(cf) ~= "CFrame" then
								return _F
							end
							a7.SavedSpots[bf] = { x = cf.Position.X, y = cf.Position.Y, z = cf.Position.Z }
							a7.State.SavedSpot = bf
							if a7.State.AutoSaveSpotsToDisk == _T then
								a7.SaveSpotsToDisk()
							end
							a7.RefreshSavedSpotDropdown()
							a7.Notify("Saved Spot", _sf("Saved '%s' at %s", bf, a7.FormatVector3(cf.Position)), 3)
							return _T
						end
						function a7.TeleportToSavedSpot(be)
							local bf = _ts(be or a7.State.SavedSpot or "")
							local bh = a7.SavedSpots[bf]
							if type(bh) ~= "table" then
								a7.Notify("Saved Spots", "No saved spot selected or found.", 2.5)
								return _F
							end
							return a7.TravelToCFrame(_cf(bh.x, bh.y + 1, bh.z))
						end
						function a7.DeleteSavedSpot(be)
							local bf = _ts(be or a7.State.SavedSpot or "")
							if a7.SavedSpots[bf] == nil then
								a7.Notify("Saved Spots", "Spot not found: " .. bf, 2.5)
								return _F
							end
							a7.SavedSpots[bf] = nil
							if a7.State.AutoSaveSpotsToDisk == _T then
								a7.SaveSpotsToDisk()
							end
							a7.RefreshSavedSpotDropdown()
							a7.Notify("Saved Spots", "Deleted spot '" .. bf .. "'.", 2.5)
							return _T
						end
						function a7.RecordDeathCFrame()
							local be = a7.GetCharacter()
							local bf = be and a7.GetRootPart(be)
							if bf ~= nil then
								local bh, cf = a7.SafeGetProp(bf, "CFrame")
								if bh and _tf(cf) == "CFrame" then
									a7.Runtime.LastDeathCFrame = cf
									a6.LastDeathCFrame = cf
								end
							elseif a7.Runtime.LastSafeCFrame ~= nil then
								a7.Runtime.LastDeathCFrame = a7.Runtime.LastSafeCFrame
								a6.LastDeathCFrame = a7.Runtime.LastSafeCFrame
							end
							if a7.State.TPOnDeath == _T and a7.Runtime.LastDeathCFrame ~= nil then
								a7.Runtime.PendingDeathRespawn = _T
							end
						end
						function a7.TeleportToDeathSpot()
							local cf = a7.Runtime.LastDeathCFrame or a6.LastDeathCFrame
							if _tf(cf) ~= "CFrame" then
								a7.Notify("Death Spot", "No recent death location recorded yet.", 2.5)
								return _F
							end
							return a7.TravelToCFrame(cf + _vn(0, 3, 0))
						end
						function a7.InitExtendedClickTP()
							a7.ConnectSignal(ba, "InputBegan", function(be, bf)
								if bf or a7.S.Unloaded or a7.State.ClickTP ~= _T then
									return
								end
								local bh, bi = a7.SafeGetProp(be, "UserInputType")
								if not bh or bi ~= Enum.UserInputType.MouseButton1 then
									return
								end
								if a7.State.ClickTPRequireCtrl == _T then
									local bj, bk = _pc(function()
										return ba:IsKeyDown(Enum.KeyCode.LeftControl)
											or ba:IsKeyDown(Enum.KeyCode.RightControl)
									end)
									if not bj or not bk then
										return
									end
								end
								local bj = nil
								local bk, m = _pc(function()
									return a8:GetMouse()
								end)
								if bk then
									bj = m
								end
								if bj == nil then
									return
								end
								local bl, bm = a7.SafeGetProp(bj, "Hit")
								if bl and _tf(bm) == "CFrame" then
									local bn = _ts(a7.State.ClickTPMode or "Instant")
									a7.TravelToCFrame(_cf(bm.Position + _vn(0, 3.2, 0)), { mode = bn })
								end
							end, "ExtendedClickTP")
						end
						function a7.CleanupTravelBlock()
							a7.CancelActiveTravel()
							a7.DisconnectTag("ExtendedClickTP")
						end
					end
					do
						local a8 = a7.Services.Players
						local a9 = a7.Services.TeleportService
						local a_ = a7.Services.LocalPlayer
						function a7.GetFormattedPlayerList()
							local ba = { "--" }
							for _, bc in _ip(a8:GetPlayers()) do
								if bc ~= a_ then
									local bd, be = a7.SafeGetProp(bc, "Name")
									if bd and type(be) == "string" and be ~= "" then
										_tin(ba, be)
									end
								end
							end
							table.sort(ba, function(a, b)
								if a == "--" then
									return _T
								end
								if b == "--" then
									return _F
								end
								return a < b
							end)
							return ba
						end
						function a7.FindPlayerBySelection(ba)
							local bc = a7.SanitizePlayerName(_ts(ba or ""))
							if bc == "" or bc == "--" then
								return nil
							end
							for _, bd in _ip(a8:GetPlayers()) do
								if bd ~= a_ then
									local be, bf = a7.SafeGetProp(bd, "Name")
									local bh, bi = a7.SafeGetProp(bd, "DisplayName")
									if (be and _slw(bf) == _slw(bc)) or (bh and _slw(bi) == _slw(bc)) then
										return bd
									end
								end
							end
							for _, bd in _ip(a8:GetPlayers()) do
								if bd ~= a_ then
									local be, bf = a7.SafeGetProp(bd, "Name")
									if be and type(bf) == "string" and _sfi(_slw(bf), _slw(bc), 1, _T) then
										return bd
									end
								end
							end
							return nil
						end
						function a7.StopSpectating()
							a7.State.Spectating = _F
							a7.Runtime.IsSpectating = _F
							if type(a6.restoreCameraSubject) == "function" then
								_pc(a6.restoreCameraSubject)
							else
								local ba, bc = a7.SafeGetProp(workspace, "CurrentCamera")
								if ba and bc ~= nil then
									local bd = a7.GetCharacter()
									local be = bd and a7.GetHumanoid(bd)
									if be ~= nil then
										a7.SafeSetProp(bc, "CameraSubject", be)
									elseif a7.Runtime.OrigCameraSubject ~= nil then
										a7.SafeSetProp(bc, "CameraSubject", a7.Runtime.OrigCameraSubject)
									end
								end
							end
							a7.SetOptionSafe("Spectating", _F)
						end
						function a7.StepSpectate(dt)
							if a7.State.Spectating ~= _T then
								if a7.Runtime.IsSpectating then
									a7.StopSpectating()
								end
								return
							end
							local ba = a7.FindPlayerBySelection(a7.State.SpectatePlayers)
							if ba == nil then
								a7.StopSpectating()
								a7.NotifyOnce(
									"spectate_none",
									"Spectate",
									"Select a valid player before enabling spectate.",
									5
								)
								return
							end
							local bc = a7.GetCharacter(ba)
							local bd = bc and a7.GetHumanoid(bc)
							local be = bc and a7.GetRootPart(bc)
							local bf = bd or be
							if bf == nil then
								return
							end
							local bh, bi = a7.SafeGetProp(workspace, "CurrentCamera")
							if not bh or bi == nil then
								return
							end
							if not a7.Runtime.IsSpectating then
								local bj, bk = a7.SafeGetProp(bi, "CameraSubject")
								if bj then
									a7.Runtime.OrigCameraSubject = bk
								end
								a7.Runtime.IsSpectating = _T
							end
							a7.SafeSetProp(bi, "CameraSubject", bf)
							if a7.State.SmoothSpectate == _T and be ~= nil then
								local bj, bk = a7.SafeGetProp(bi, "CFrame")
								local bl, bm = a7.SafeGetProp(be, "CFrame")
								if bj and bl and _tf(bk) == "CFrame" and _tf(bm) == "CFrame" then
									local bn = _CF.lookAt(bm.Position - bm.LookVector * 10 + _vn(0, 4, 0), bm.Position)
									local bo = _mc((dt or 0.016) * 8, 0.05, 0.9)
									a7.SafeSetProp(bi, "CFrame", bk:Lerp(bn, bo))
								end
							end
						end
						function a7.StopAttach()
							a7.State.AttachSelected = _F
							a7.SetOptionSafe("AttachSelected", _F)
							local ba = a7.GetRootPart()
							if ba ~= nil and _tf(a7.Runtime.AttachOriginCF) == "CFrame" then
								a7.SafeSetProp(ba, "CFrame", a7.Runtime.AttachOriginCF)
								a7.ZeroVelocity(ba)
							end
							a7.Runtime.AttachOriginCF = nil
						end
						function a7.StepAttach(dt)
							if a7.State.AttachSelected ~= _T then
								if a7.Runtime.AttachOriginCF ~= nil then
									a7.Runtime.AttachOriginCF = nil
								end
								return
							end
							local ba = a7.GetRootPart()
							if ba == nil then
								return
							end
							local bc = a7.FindPlayerBySelection(a7.State.AttachTargetPlayer)
							if bc == nil then
								a7.StopAttach()
								a7.NotifyOnce("attach_none", "Attach", "Select a target player first.", 5)
								return
							end
							local bd = a7.GetCharacter(bc)
							local be = bd and a7.GetRootPart(bd)
							if be == nil then
								return
							end
							if a7.Runtime.AttachOriginCF == nil then
								local bf, bh = a7.SafeGetProp(ba, "CFrame")
								if bf and _tf(bh) == "CFrame" then
									a7.Runtime.AttachOriginCF = bh
								end
							end
							local bf, bh = a7.SafeGetProp(be, "CFrame")
							if not bf or _tf(bh) ~= "CFrame" then
								return
							end
							local bi = _mc(_tn(a7.State.AttachDistance) or 4, -20, 30)
							local bj = _mc(_tn(a7.State.AttachHeight) or 1.5, -20, 30)
							local bk = _ts(a7.State.AttachMode or "Behind")
							local bl = _cf(0, bj, bi)
							if bk == "Above" then
								bl = _cf(0, _ma(bj) + 4, 0)
							elseif bk == "Below" then
								bl = _cf(0, -(_ma(bj) + 4), 0)
							elseif bk == "Front" then
								bl = _cf(0, bj, -bi)
							elseif bk == "Orbit" then
								local bm = _mc(_tn(a7.State.AttachOrbitSpeed) or 3.0, 0.2, 15.0)
								a7.Runtime.AttachAngle = (a7.Runtime.AttachAngle or 0) + (dt or 0.016) * bm
								bl = _ca(0, a7.Runtime.AttachAngle, 0) * _cf(0, bj, bi)
							end
							a7.ZeroVelocity(ba)
							a7.SafeSetProp(ba, "CFrame", bh * bl)
						end
						function a7.TeleportToPlayerSelection(ba)
							local bc = a7.FindPlayerBySelection(ba or a7.State.TPPlayerTarget)
							if bc == nil then
								a7.Notify("Player Teleport", "Select an online player first.", 2.5)
								return _F
							end
							local bd = a7.GetCharacter(bc)
							local be = bd and a7.GetRootPart(bd)
							if be == nil then
								a7.Notify("Player Teleport", "Target player has no spawned character.", 2.5)
								return _F
							end
							local bf, cf = a7.SafeGetProp(be, "CFrame")
							if bf and _tf(cf) == "CFrame" then
								return a7.TravelToCFrame(cf * _cf(0, 2, 3))
							end
							return _F
						end
						function a7.StepProximityGuard()
							if a7.State.KickNearby ~= _T then
								return
							end
							local ba = os.clock()
							if (ba - (a7.Runtime.LastProximityTick or 0)) < 0.35 then
								return
							end
							a7.Runtime.LastProximityTick = ba
							local bc = a7.GetRootPart()
							if bc == nil then
								return
							end
							local bd, be = a7.SafeGetProp(bc, "CFrame")
							if not bd or _tf(be) ~= "CFrame" then
								return
							end
							local bf = _mc(_tn(a7.State.KickNearbyDist) or 45, 5, 500)
							for _, bh in _ip(a8:GetPlayers()) do
								if bh ~= a_ then
									local bi = a7.GetRootPart(a7.GetCharacter(bh))
									if bi ~= nil then
										local bj, bk = a7.SafeGetProp(bi, "CFrame")
										if bj and _tf(bk) == "CFrame" then
											local bl = (bk.Position - be.Position).Magnitude
											if bl <= bf then
												local bm, bn = a7.SafeGetProp(bh, "Name")
												if a7.State.ProximityAlertOnly == _T then
													a7.NotifyOnce(
														"prox_alert",
														"Proximity Alert",
														_sf("%s is %.1f studs away.", _ts(bn or "Player"), bl),
														4
													)
												else
													a7.Notify(
														"Proximity Guard",
														"Player entered guard radius; initiating server hop.",
														3
													)
													a7.HopToBestServer()
												end
												break
											end
										end
									end
								end
							end
						end
						function a7.CopyCurrentCoords()
							local ba = a7.GetRootPart()
							if ba == nil then
								a7.Notify("Coordinates", "Character not spawned yet.", 2.5)
								return _F
							end
							local bc, cf = a7.SafeGetProp(ba, "CFrame")
							if not bc or _tf(cf) ~= "CFrame" then
								return _F
							end
							local bd = a7.FormatVector3(cf.Position)
							a7.SetOptionSafe("CustomCoords", bd)
							local be = a7.SafeSetClipboard(bd)
							a7.Notify("Coordinates", be and ("Copied: " .. bd) or ("Current: " .. bd), 3)
							return _T
						end
						function a7.CopyCurrentJobId()
							local ba, bc = a7.SafeGetProp(game, "JobId")
							local bd = (ba and _ts(bc) ~= "") and _ts(bc) or "Offline-Session"
							local be = a7.SafeSetClipboard(bd)
							a7.Notify("JobId", be and ("Copied JobId: " .. bd) or ("JobId: " .. bd), 3)
							return _T
						end
						function a7.ParseAndJoinInstance(ba)
							local bc = _ts(ba or a7.State.ServerJoinInput or "")
							if bc == "" then
								a7.Notify("Server Join", "Enter a JobId or Roblox instance snippet first.", 2.5)
								return _F
							end
							local bd = _tn(_smt(bc, "placeId=(%d+)")) or a7.PlaceId
							local be = _smt(bc, "gameInstanceId=([%w%-]+)")
								or _smt(bc, "([0-9a-fA-F]+%-[0-9a-fA-F]+%-[0-9a-fA-F]+%-[0-9a-fA-F]+%-[0-9a-fA-F]+)")
								or _smt(bc, "^%s*(.-)%s*$")
							if not be or be == "" then
								a7.Notify("Server Join", "Could not extract a valid JobId.", 2.5)
								return _F
							end
							local bf = _pc(function()
								a9:TeleportToPlaceInstance(bd, be, a_)
							end)
							a7.Notify(
								"Server Join",
								bf and ("Joining instance: " .. be)
									or "Teleport API unavailable in offline environment.",
								3
							)
							return bf
						end
						function a7.RejoinSameSpot()
							local ba = a7.GetRootPart()
							if ba ~= nil then
								local bc, cf = a7.SafeGetProp(ba, "CFrame")
								if bc and _tf(cf) == "CFrame" then
									a7.SavedSpots["__RejoinSpot"] =
										{ x = cf.Position.X, y = cf.Position.Y, z = cf.Position.Z }
									a7.SaveSpotsToDisk()
									a7.SafeQueueOnTeleport(
										_sf(
											"-- KatalystHub Rejoin Spot: %.2f, %.2f, %.2f",
											cf.Position.X,
											cf.Position.Y,
											cf.Position.Z
										)
									)
								end
							end
							local bc, bd = a7.SafeGetProp(game, "PlaceId")
							local be, bf = a7.SafeGetProp(game, "JobId")
							local bh = _pc(function()
								if bc and be and _ts(bf) ~= "" then
									a9:TeleportToPlaceInstance(bd, bf, a_)
								else
									a9:Teleport(bc and bd or a7.PlaceId, a_)
								end
							end)
							a7.Notify(
								"Rejoin Same Spot",
								bh and "Saved spot and requested rejoin."
									or "Saved spot locally (teleport inactive offline).",
								3
							)
							return bh
						end
						function a7.HopToBestServer()
							if type(a6.hopServer) == "function" then
								local ok = _pc(a6.hopServer, a7.State.HopTo or "Random")
								if ok then
									return _T
								end
							end
							local ba = _pc(function()
								a9:Teleport(a7.PlaceId, a_)
							end)
							a7.Notify(
								"Server Hop",
								ba and "Server hop requested." or "Server hop unavailable offline.",
								2.5
							)
							return ba
						end
						function a7.HandleChatCommand(ba)
							if a7.State.ChatCommandsEnabled ~= _T or type(ba) ~= "string" then
								return
							end
							local bc = _smt(ba, "^%s*(.-)%s*$") or ""
							if _ssb(bc, 1, 1) ~= "/" then
								return
							end
							local bd = os.clock()
							if (bd - (a7.Runtime.LastChatCommandTick or 0)) < 0.15 then
								return
							end
							a7.Runtime.LastChatCommandTick = bd
							local be = string.split(_ssb(bc, 2), " ")
							local bf = _slw(be[1] or "")
							if bf == "fly" then
								local bh = (be[2] == "on") and _T or (
										(be[2] == "off") and _F or not (a7.State.Fly == _T)
									)
								a7.State.Fly = bh
								a7.SetOptionSafe("Fly", bh)
								a7.Notify("Chat Command", "Fly -> " .. _ts(bh), 2.5)
							elseif bf == "noclip" then
								local bh = (be[2] == "on") and _T
									or ((be[2] == "off") and _F or not (a7.State.Noclip == _T))
								a7.State.Noclip = bh
								a7.SetOptionSafe("Noclip", bh)
								a7.Notify("Chat Command", "Noclip -> " .. _ts(bh), 2.5)
							elseif bf == "speed" then
								local bh = _tn(be[2])
								if bh ~= nil then
									bh = _mc(bh, 1, 500)
									a7.State.SpeedhackSpeed = bh
									a7.State.Speedhack = _T
									a7.SetOptionSafe("SpeedhackSpeed", bh)
									a7.SetOptionSafe("Speedhack", _T)
									a7.Notify("Chat Command", "Speed -> " .. _ts(bh), 2.5)
								end
							elseif bf == "tp" and be[2] ~= nil then
								a7.TeleportToPlayerSelection(_tcc(be, " ", 2))
							elseif bf == "spot" then
								local bh = _slw(be[2] or "load")
								if bh == "save" then
									a7.SaveCurrentSpot(be[3] or a7.State.SavedSpotName)
								else
									a7.TeleportToSavedSpot(be[3] or a7.State.SavedSpot)
								end
							elseif bf == "deathspot" then
								a7.TeleportToDeathSpot()
							elseif bf == "coords" then
								a7.CopyCurrentCoords()
							elseif bf == "help" then
								a7.Notify(
									"Chat Commands",
									"/fly, /noclip, /speed <n>, /tp <plr>, /spot save|load [name], /deathspot, /coords",
									5
								)
							end
						end
						function a7.InitChatCommands()
							if a7.Runtime.ChatConnected then
								return
							end
							local ba = a7.ConnectSignal(a_, "Chatted", function(bc)
								a7.HandleChatCommand(bc)
							end, "LocalPlayerChatted")
							if ba ~= nil then
								a7.Runtime.ChatConnected = _T
							end
						end
						function a7.StepPlayerInteractionBlock(dt)
							a7.StepSpectate(dt)
							a7.StepAttach(dt)
							a7.StepProximityGuard()
						end
						function a7.CleanupPlayerInteractionBlock()
							a7.StopSpectating()
							a7.StopAttach()
							a7.DisconnectTag("LocalPlayerChatted")
							a7.Runtime.ChatConnected = _F
						end
					end
					do
						local a8 = a7.Tabs.MovementTab
						local a9 = a7.Tabs.TeleportTab
						local function a_(ba, bc)
							if type(ba) ~= "table" or type(ba.AddGroupbox) ~= "function" then
								return nil
							end
							local ok, gb = _pc(function()
								return ba:AddGroupbox(bc)
							end)
							if ok then
								return gb
							end
							return nil
						end
						local function ba(gb, bc, bd)
							if gb == nil or type(gb.AddToggle) ~= "function" or not a7.CanAttachFlag(bc) then
								return a7.GetFlagCtrl(bc)
							end
							local ok, be = _pc(function()
								return gb:AddToggle(bc, bd)
							end)
							if ok then
								a7.UIHooks[bc] = be
								return be
							end
							return nil
						end
						local function bc(gb, bd, be)
							if gb == nil or type(gb.AddSlider) ~= "function" or not a7.CanAttachFlag(bd) then
								return a7.GetFlagCtrl(bd)
							end
							local ok, bf = _pc(function()
								return gb:AddSlider(bd, be)
							end)
							if ok then
								a7.UIHooks[bd] = bf
								return bf
							end
							return nil
						end
						local function bd(gb, be, bf)
							if gb == nil or type(gb.AddDropdown) ~= "function" or not a7.CanAttachFlag(be) then
								return a7.GetFlagCtrl(be)
							end
							local ok, bh = _pc(function()
								return gb:AddDropdown(be, bf)
							end)
							if ok then
								a7.UIHooks[be] = bh
								return bh
							end
							return nil
						end
						local function be(gb, bf, bh)
							if gb == nil or type(gb.AddInput) ~= "function" or not a7.CanAttachFlag(bf) then
								return a7.GetFlagCtrl(bf)
							end
							local ok, bi = _pc(function()
								return gb:AddInput(bf, bh)
							end)
							if ok then
								a7.UIHooks[bf] = bi
								return bi
							end
							return nil
						end
						local function bf(gb, bh)
							if gb == nil or type(gb.AddButton) ~= "function" then
								return nil
							end
							local ok, bi = _pc(function()
								return gb:AddButton(bh)
							end)
							if ok then
								return bi
							end
							return nil
						end
						local function bh(gb, a, b)
							if gb == nil or type(gb.AddButtonRow) ~= "function" then
								return nil
							end
							local ok, bi = _pc(function()
								return gb:AddButtonRow(a, b)
							end)
							if ok then
								return bi
							end
							return nil
						end
						local function bi(bj, bk, bl)
							local bm = a7.GetFlagCtrl(bj)
							if type(bm) ~= "table" or type(bk) ~= "table" then
								return _F
							end
							if type(bm.SetValues) == "function" then
								_pc(function()
									bm:SetValues(bk)
								end)
							end
							local bn = bm.Value
							local bo = _F
							for _, bq in _ip(bk) do
								if bq == bn then
									bo = _T
									break
								end
							end
							if not bo and bl ~= nil then
								a7.SetOptionSafe(bj, bl)
							end
							return _T
						end
						function a7.RefreshPlayerDropdowns()
							local bj = a7.GetFormattedPlayerList()
							bi("SpectatePlayers", bj, "--")
							bi("AttachTargetPlayer", bj, "--")
							bi("FlingTarget", bj, "--")
							bi("TPPlayerTarget", bj, "--")
							return bj
						end
						function a7.RefreshSavedSpotDropdown()
							local bj = a7.GetSavedSpotNames()
							bi("SavedSpotList", bj, bj[1] or "--")
							return bj
						end
						function a7.HookExistingBootstrapControls()
							local function bj(bk, bl)
								local bm = a7.GetFlagCtrl(bk)
								if type(bm) == "table" and type(bm.OnChanged) == "function" then
									_pc(function()
										bm:OnChanged(function(bn)
											a7.State[bk] = bn
											if type(bl) == "function" then
												bl(bn)
											end
										end)
									end)
								end
							end
							bj("Speedhack", function(bk)
								if not bk then
									local bl = a7.GetHumanoid()
									if bl ~= nil then
										a7.SafeSetProp(bl, "WalkSpeed", 16)
									end
								end
							end)
							bj("SpeedhackSpeed", nil)
							bj("Fly", function(bk)
								if not bk then
									a7.CleanupTraversalBlock()
								end
							end)
							bj("FlySpeed", nil)
							bj("InfiniteJump", nil)
							bj("InfiniteJumpHeight", nil)
							bj("Noclip", function(bk)
								if not bk then
									a7.RestoreExtendedNoclip()
								end
							end)
							bj("ClickTP", nil)
							bj("TPOnDeath", nil)
							bj("AntiVoid", function(bk)
								if not bk and a7.Runtime.OrigFallenHeight ~= nil then
									a7.SafeSetProp(workspace, "FallenPartsDestroyHeight", a7.Runtime.OrigFallenHeight)
								end
							end)
							bj("KickNearby", nil)
							bj("KickNearbyDist", nil)
							bj("HopTo", nil)
						end
						function a7.BuildMovementTabUI()
							if a8 == nil then
								return
							end
							local bj = a_(a8, "Movement Profiles & Sprint")
							if bj ~= nil then
								bd(bj, "WalkSpeedMode", {
									Text = "Speed Method",
									Values = { "Humanoid", "CFrame", "Hybrid" },
									Default = a7.State.WalkSpeedMode or "Humanoid",
									Callback = function(bk)
										a7.State.WalkSpeedMode = bk or "Humanoid"
									end,
								})
								bc(bj, "CFrameSpeedScale", {
									Text = "CFrame Speed Multiplier",
									Default = a7.State.CFrameSpeedScale or 1.0,
									Min = 0.25,
									Max = 4.0,
									Decimals = 2,
									Suffix = "x",
									Callback = function(bk)
										a7.State.CFrameSpeedScale = _tn(bk) or 1.0
									end,
								})
								ba(bj, "AutoSuperRun", {
									Text = "Auto Super Sprint",
									Default = a7.State.AutoSuperRun == _T,
									Description = "Maintains SuperSprint / Hkiruo sprint flags while moving.",
									Callback = function(bk)
										a7.State.AutoSuperRun = bk == _T
									end,
								})
								ba(bj, "QDNoSlow", {
									Text = "No Slowdown (QD)",
									Default = a7.State.QDNoSlow == _T,
									Description = "Clears movement slow/stun modifiers while preserving menu pauses.",
									Callback = function(bk)
										a7.State.QDNoSlow = bk == _T
									end,
								})
								ba(bj, "NoDashCD", {
									Text = "No Dash Cooldown",
									Default = a7.State.NoDashCD == _T,
									Description = "Resets dash cooldown values and restores cached tables on disable.",
									Callback = function(bk)
										a7.State.NoDashCD = bk == _T
										if not bk then
											a7.RestoreNoDashCD()
										end
									end,
								})
								ba(bj, "BunnyHop", {
									Text = "Auto Bunny Hop",
									Default = a7.State.BunnyHop == _T,
									Callback = function(bk)
										a7.State.BunnyHop = bk == _T
									end,
								})
								ba(bj, "JumpFix", {
									Text = "Jump Recovery Fix",
									Default = a7.State.JumpFix == _T,
									Description = "Keeps Jumping/Freefall/Running states enabled and fixes 0 JumpPower.",
									Callback = function(bk)
										a7.State.JumpFix = bk == _T
									end,
								})
								ba(bj, "JumpPowerEnabled", {
									Text = "Custom JumpPower",
									Default = a7.State.JumpPowerEnabled == _T,
									Callback = function(bk)
										a7.State.JumpPowerEnabled = bk == _T
									end,
								})
								bc(bj, "JumpPowerValue", {
									Text = "JumpPower",
									Default = a7.State.JumpPowerValue or 50,
									Min = 20,
									Max = 250,
									Decimals = 0,
									Callback = function(bk)
										a7.State.JumpPowerValue = _tn(bk) or 50
									end,
								})
								bc(bj, "InfiniteJumpCooldown", {
									Text = "Air Jump Cooldown",
									Default = a7.State.InfiniteJumpCooldown or 0.08,
									Min = 0.02,
									Max = 0.50,
									Decimals = 2,
									Suffix = "s",
									Callback = function(bk)
										a7.State.InfiniteJumpCooldown = _tn(bk) or 0.08
									end,
								})
							end
							local bk = a_(a8, "Flight & Traversal Safety")
							if bk ~= nil then
								bd(bk, "FlyMode", {
									Text = "Flight Mode",
									Values = { "BodyVelocity", "CFrame", "Hybrid" },
									Default = a7.State.FlyMode or "BodyVelocity",
									Callback = function(bl)
										a7.State.FlyMode = bl or "BodyVelocity"
									end,
								})
								bc(bk, "FlyVerticalSpeed", {
									Text = "Vertical Climb Multiplier",
									Default = a7.State.FlyVerticalSpeed or 1.0,
									Min = 0.25,
									Max = 3.0,
									Decimals = 2,
									Suffix = "x",
									Callback = function(bl)
										a7.State.FlyVerticalSpeed = _tn(bl) or 1.0
									end,
								})
								ba(bk, "FlyHoverLock", {
									Text = "Hover Velocity Lock",
									Default = a7.State.FlyHoverLock ~= _F,
									Callback = function(bl)
										a7.State.FlyHoverLock = bl == _T
									end,
								})
								ba(bk, "AirWalk", {
									Text = "Air Walk Platform",
									Default = a7.State.AirWalk == _T,
									Description = "Places a local stepping platform under your feet (Ctrl lowers, Space raises).",
									Callback = function(bl)
										a7.State.AirWalk = bl == _T
									end,
								})
								ba(bk, "JesusWalk", {
									Text = "Walk On Water",
									Default = a7.State.JesusWalk == _T,
									Callback = function(bl)
										a7.State.JesusWalk = bl == _T
									end,
								})
								ba(bk, "NoFallDmg", {
									Text = "No Fall Damage",
									Default = a7.State.NoFallDmg == _T,
									Callback = function(bl)
										a7.State.NoFallDmg = bl == _T
									end,
								})
								bd(bk, "AntiVoidMethod", {
									Text = "Anti-Void Recovery",
									Values = { "SafeReturn", "FloatBounce" },
									Default = a7.State.AntiVoidMethod or "SafeReturn",
									Callback = function(bl)
										a7.State.AntiVoidMethod = bl or "SafeReturn"
									end,
								})
								bc(bk, "VoidFloorY", {
									Text = "Void Recovery Y Floor",
									Default = a7.State.VoidFloorY or -120,
									Min = -500,
									Max = 50,
									Decimals = 0,
									Callback = function(bl)
										a7.State.VoidFloorY = _tn(bl) or -120
									end,
								})
							end
							local bl = a_(a8, "Character Physics & Spin")
							if bl ~= nil then
								ba(bl, "Freeze", {
									Text = "Freeze Character",
									Default = a7.State.Freeze == _T,
									Callback = function(bm)
										a7.State.Freeze = bm == _T
										if not bm then
											a7.RestoreFreeze()
										end
									end,
								})
								ba(bl, "Sit", {
									Text = "Force Sit",
									Default = a7.State.Sit == _T,
									Callback = function(bm)
										a7.State.Sit = bm == _T
										if not bm then
											local bn = a7.GetHumanoid()
											if bn ~= nil then
												a7.SafeSetProp(bn, "Sit", _F)
											end
										end
									end,
								})
								ba(bl, "Ragdoll", {
									Text = "Self Ragdoll (PlatformStand)",
									Default = a7.State.Ragdoll == _T,
									Callback = function(bm)
										a7.State.Ragdoll = bm == _T
										if not bm then
											local bn = a7.GetHumanoid()
											if bn ~= nil then
												a7.SafeSetProp(bn, "PlatformStand", _F)
											end
										end
									end,
								})
								ba(bl, "NoRagdoll", {
									Text = "Anti-Ragdoll Recovery",
									Default = a7.State.NoRagdoll == _T,
									Callback = function(bm)
										a7.State.NoRagdoll = bm == _T
									end,
								})
								ba(bl, "Massless", {
									Text = "Massless Character",
									Default = a7.State.Massless == _T,
									Callback = function(bm)
										a7.State.Massless = bm == _T
									end,
								})
								ba(bl, "ZeroGravity", {
									Text = "Low-Density Physics",
									Default = a7.State.ZeroGravity == _T,
									Callback = function(bm)
										a7.State.ZeroGravity = bm == _T
									end,
								})
								ba(bl, "LowFriction", {
									Text = "Zero Friction Slide",
									Default = a7.State.LowFriction == _T,
									Callback = function(bm)
										a7.State.LowFriction = bm == _T
									end,
								})
								ba(bl, "SpinBot", {
									Text = "Spin Character",
									Default = a7.State.SpinBot == _T,
									Callback = function(bm)
										a7.State.SpinBot = bm == _T
										if not bm then
											a7.DestroySpinMovers()
										end
									end,
								})
								bc(bl, "SpinSpeed", {
									Text = "Spin Angular Speed",
									Default = a7.State.SpinSpeed or 25,
									Min = 1,
									Max = 150,
									Decimals = 0,
									Callback = function(bm)
										a7.State.SpinSpeed = _tn(bm) or 25
									end,
								})
								bd(bl, "SpinAxis", {
									Text = "Spin Axis",
									Values = { "Y", "XYZ", "Random" },
									Default = a7.State.SpinAxis or "Y",
									Callback = function(bm)
										a7.State.SpinAxis = bm or "Y"
									end,
								})
							end
							local bm = a_(a8, "Animation, Scale & Fling")
							if bm ~= nil then
								ba(bm, "NoAnims", {
									Text = "Disable Animations",
									Default = a7.State.NoAnims == _T,
									Callback = function(bn)
										a7.State.NoAnims = bn == _T
									end,
								})
								ba(bm, "AnimSpeedEnabled", {
									Text = "Custom Animation Speed",
									Default = a7.State.AnimSpeedEnabled == _T,
									Callback = function(bn)
										a7.State.AnimSpeedEnabled = bn == _T
										if not bn then
											a7.RestoreAnimations()
										end
									end,
								})
								bc(bm, "AnimSpeedValue", {
									Text = "Animation Speed",
									Default = a7.State.AnimSpeedValue or 1.0,
									Min = 0.1,
									Max = 10.0,
									Decimals = 2,
									Suffix = "x",
									Callback = function(bn)
										a7.State.AnimSpeedValue = _tn(bn) or 1.0
									end,
								})
								ba(bm, "AvatarScaleEnabled", {
									Text = "Character Scale Override",
									Default = a7.State.AvatarScaleEnabled == _T,
									Callback = function(bn)
										a7.State.AvatarScaleEnabled = bn == _T
									end,
								})
								bc(bm, "AvatarScaleValue", {
									Text = "Scale Factor",
									Default = a7.State.AvatarScaleValue or 1.0,
									Min = 0.4,
									Max = 3.0,
									Decimals = 2,
									Suffix = "x",
									Callback = function(bn)
										a7.State.AvatarScaleValue = _tn(bn) or 1.0
									end,
								})
								ba(bm, "BigHead", {
									Text = "Big Head Scale",
									Default = a7.State.BigHead == _T,
									Callback = function(bn)
										a7.State.BigHead = bn == _T
									end,
								})
								ba(bm, "CharInvis", {
									Text = "Local Ghost Transparency",
									Default = a7.State.CharInvis == _T,
									Callback = function(bn)
										a7.State.CharInvis = bn == _T
										if not bn then
											a7.RestoreCharInvis()
										end
									end,
								})
								bd(bm, "FlingTarget", {
									Text = "Fling Target Player",
									Values = a7.GetFormattedPlayerList(),
									Default = "--",
									Callback = function(bn)
										a7.State.FlingTarget = bn or "--"
									end,
								})
								bc(bm, "FlingPower", {
									Text = "Impulse Power",
									Default = a7.State.FlingPower or 320,
									Min = 80,
									Max = 1400,
									Decimals = 0,
									Callback = function(bn)
										a7.State.FlingPower = _tn(bn) or 320
									end,
								})
								bf(bm, {
									Text = "Run Impulse Burst",
									Callback = function()
										a7.RunFlingBurst(a7.State.FlingTarget)
									end,
								})
							end
						end
						function a7.BuildTeleportTabUI()
							if a9 == nil then
								return
							end
							local bj = a_(a9, "Travel Engine & World Anchors")
							if bj ~= nil then
								bd(bj, "TravelMode", {
									Text = "Travel Method",
									Values = { "Tween", "Lerp", "RenderStep", "Instant", "Pivot" },
									Default = a7.State.TravelMode or "Tween",
									Callback = function(bk)
										a7.State.TravelMode = bk or "Tween"
									end,
								})
								bc(bj, "TravelSpeed", {
									Text = "Travel Speed",
									Default = a7.State.TravelSpeed or 120,
									Min = 20,
									Max = 600,
									Decimals = 0,
									Suffix = " s/s",
									Callback = function(bk)
										a7.State.TravelSpeed = _tn(bk) or 120
									end,
								})
								ba(bj, "StreamBeforeTP", {
									Text = "Pre-Stream Area Before TP",
									Default = a7.State.StreamBeforeTP ~= _F,
									Callback = function(bk)
										a7.State.StreamBeforeTP = bk == _T
									end,
								})
								ba(bj, "CutsceneBypassTP", {
									Text = "Allow TP During Menu/Cutscene",
									Default = a7.State.CutsceneBypassTP == _T,
									Callback = function(bk)
										a7.State.CutsceneBypassTP = bk == _T
									end,
								})
								bd(bj, "ClickTPMode", {
									Text = "Click-TP Travel Mode",
									Values = { "Instant", "Tween", "Lerp" },
									Default = a7.State.ClickTPMode or "Instant",
									Callback = function(bk)
										a7.State.ClickTPMode = bk or "Instant"
									end,
								})
								ba(bj, "ClickTPRequireCtrl", {
									Text = "Click-TP Requires Ctrl",
									Default = a7.State.ClickTPRequireCtrl ~= _F,
									Callback = function(bk)
										a7.State.ClickTPRequireCtrl = bk == _T
									end,
								})
								bh(bj, {
									Text = "TP Nearest Mob",
									Callback = function()
										a7.TeleportToNearestMob()
									end,
								}, {
									Text = "TP Nearest Drop",
									Callback = function()
										a7.TeleportToNearestDrop()
									end,
								})
								bh(bj, {
									Text = "Unlock Waypoints",
									Callback = function()
										a7.UnlockAllWaypoints(_T)
									end,
								}, {
									Text = "Cancel Travel",
									Callback = function()
										a7.CancelActiveTravel()
										a7.Notify("Travel", "Active travel cancelled.", 2)
									end,
								})
							end
							local bk = a_(a9, "Saved Spots & Death Return")
							if bk ~= nil then
								be(bk, "SavedSpotName", {
									Text = "Spot Name",
									Default = a7.State.SavedSpotName or "Spot_1",
									Placeholder = "e.g. Pit_Entrance",
									Callback = function(bl)
										a7.State.SavedSpotName = _ts(bl or "Spot_1")
									end,
								})
								bd(bk, "SavedSpotList", {
									Text = "Saved Spots",
									Values = a7.GetSavedSpotNames(),
									Default = "--",
									Callback = function(bl)
										a7.State.SavedSpot = _ts(bl or "")
									end,
								})
								bh(bk, {
									Text = "Save Current Spot",
									Callback = function()
										a7.SaveCurrentSpot(a7.State.SavedSpotName)
									end,
								}, {
									Text = "TP Saved Spot",
									Callback = function()
										a7.TeleportToSavedSpot(a7.State.SavedSpot)
									end,
								})
								bh(bk, {
									Text = "Delete Spot",
									Callback = function()
										a7.DeleteSavedSpot(a7.State.SavedSpot)
									end,
								}, {
									Text = "TP Death Spot",
									Callback = function()
										a7.TeleportToDeathSpot()
									end,
								})
								bc(bk, "TPOnDeathDelay", {
									Text = "Respawn TP Delay",
									Default = a7.State.TPOnDeathDelay or 0.65,
									Min = 0.1,
									Max = 3.0,
									Decimals = 2,
									Suffix = "s",
									Callback = function(bl)
										a7.State.TPOnDeathDelay = _tn(bl) or 0.65
									end,
								})
								ba(bk, "AutoSaveSpotsToDisk", {
									Text = "Persist Spots To JSON",
									Default = a7.State.AutoSaveSpotsToDisk == _T,
									Callback = function(bl)
										a7.State.AutoSaveSpotsToDisk = bl == _T
										if bl then
											a7.SaveSpotsToDisk()
										end
									end,
								})
							end
							local bl = a_(a9, "Players, Spectate & Attach")
							if bl ~= nil then
								bd(bl, "TPPlayerTarget", {
									Text = "Player Teleport Target",
									Values = a7.GetFormattedPlayerList(),
									Default = "--",
									Callback = function(bm)
										a7.State.TPPlayerTarget = bm or "--"
									end,
								})
								bh(bl, {
									Text = "TP To Player",
									Callback = function()
										a7.TeleportToPlayerSelection(a7.State.TPPlayerTarget)
									end,
								}, {
									Text = "Refresh Players",
									Callback = function()
										a7.RefreshPlayerDropdowns()
										a7.Notify("Players", "Player target lists refreshed.", 2)
									end,
								})
								bd(bl, "SpectatePlayers", {
									Text = "Spectate Target",
									Values = a7.GetFormattedPlayerList(),
									Default = "--",
									Callback = function(bm)
										a7.State.SpectatePlayers = bm or "--"
									end,
								})
								ba(bl, "Spectating", {
									Text = "Spectate Selected Player",
									Default = a7.State.Spectating == _T,
									Callback = function(bm)
										a7.State.Spectating = bm == _T
										if not bm then
											a7.StopSpectating()
										end
									end,
								})
								ba(bl, "SmoothSpectate", {
									Text = "Smooth Camera Follow",
									Default = a7.State.SmoothSpectate == _T,
									Callback = function(bm)
										a7.State.SmoothSpectate = bm == _T
									end,
								})
								bd(bl, "AttachTargetPlayer", {
									Text = "Attach Target",
									Values = a7.GetFormattedPlayerList(),
									Default = "--",
									Callback = function(bm)
										a7.State.AttachTargetPlayer = bm or "--"
									end,
								})
								bd(bl, "AttachMode", {
									Text = "Attach Offset Mode",
									Values = { "Behind", "Above", "Below", "Front", "Orbit" },
									Default = a7.State.AttachMode or "Behind",
									Callback = function(bm)
										a7.State.AttachMode = bm or "Behind"
									end,
								})
								bc(bl, "AttachDistance", {
									Text = "Attach Distance",
									Default = a7.State.AttachDistance or 4,
									Min = 1,
									Max = 20,
									Decimals = 1,
									Callback = function(bm)
										a7.State.AttachDistance = _tn(bm) or 4
									end,
								})
								bc(bl, "AttachHeight", {
									Text = "Attach Height",
									Default = a7.State.AttachHeight or 1.5,
									Min = -10,
									Max = 15,
									Decimals = 1,
									Callback = function(bm)
										a7.State.AttachHeight = _tn(bm) or 1.5
									end,
								})
								ba(bl, "AttachSelected", {
									Text = "Attach To Selected Player",
									Default = a7.State.AttachSelected == _T,
									Callback = function(bm)
										a7.State.AttachSelected = bm == _T
										if not bm then
											a7.StopAttach()
										end
									end,
								})
							end
							local bm = a_(a9, "Chat Commands, Coords & Server")
							if bm ~= nil then
								ba(bm, "ChatCommandsEnabled", {
									Text = "Local Chat Commands (/tp, /fly, /spot)",
									Default = a7.State.ChatCommandsEnabled == _T,
									Callback = function(bn)
										a7.State.ChatCommandsEnabled = bn == _T
										if bn then
											a7.InitChatCommands()
										end
									end,
								})
								ba(bm, "ProximityAlertOnly", {
									Text = "Proximity Guard Alert Only",
									Default = a7.State.ProximityAlertOnly ~= _F,
									Description = "When off, nearby player guard triggers a server hop.",
									Callback = function(bn)
										a7.State.ProximityAlertOnly = bn == _T
									end,
								})
								be(bm, "ServerJoinInput", {
									Text = "JobId / Instance Snippet",
									Default = a7.State.ServerJoinInput or "",
									Placeholder = "Paste JobId or gameInstanceId=...",
									Callback = function(bn)
										a7.State.ServerJoinInput = _ts(bn or "")
									end,
								})
								bh(bm, {
									Text = "Copy XYZ Coords",
									Callback = function()
										a7.CopyCurrentCoords()
									end,
								}, {
									Text = "Copy JobId",
									Callback = function()
										a7.CopyCurrentJobId()
									end,
								})
								bh(bm, {
									Text = "Join Instance",
									Callback = function()
										a7.ParseAndJoinInstance(a7.State.ServerJoinInput)
									end,
								}, {
									Text = "Rejoin Same Spot",
									Callback = function()
										a7.RejoinSameSpot()
									end,
								})
							end
						end
					end
					do
						local a8 = a7.Services.Players
						local a9 = a7.Services.LocalPlayer
						local function a_(ba)
							if ba == nil or a7.S.Unloaded or a7.Runtime.UnloadRequested then
								return
							end
							a7.Runtime.BoundCharacter = ba
							local bc = a7.GetHumanoid(ba)
							if bc == nil then
								a7.WaitBounded(2.5, 0.05, function()
									bc = a7.GetHumanoid(ba)
									return bc ~= nil
								end)
							end
							a7.Runtime.BoundHumanoid = bc
							if bc ~= nil then
								a7.BindCharacterStateSignals(ba, bc)
								a7.ConnectSignal(bc, "Died", function()
									a7.RecordDeathCFrame()
								end, "HumDiedRecordSpot")
							end
							if a7.Runtime.PendingDeathRespawn and a7.State.TPOnDeath == _T then
								a7.Runtime.PendingDeathRespawn = _F
								local bd = _mc(_tn(a7.State.TPOnDeathDelay) or 0.65, 0.05, 3.0)
								_tks(function()
									a7.WaitBounded(bd, 0.05, function()
										return _F
									end)
									if not a7.S.Unloaded and a7.State.TPOnDeath == _T then
										a7.TeleportToDeathSpot()
									end
								end)
							end
						end
						a7.LoadSavedSpotsFromDisk()
						a7.HookExistingBootstrapControls()
						a7.BuildMovementTabUI()
						a7.BuildTeleportTabUI()
						a7.InitJumpListeners()
						a7.InitExtendedClickTP()
						a7.InitChatCommands()
						local ba = a7.GetCharacter()
						if ba ~= nil then
							a_(ba)
						end
						a7.ConnectSignal(a9, "CharacterAdded", function(bc)
							a_(bc)
						end, "MoveTPCharacterAdded")
						a7.ConnectSignal(a8, "PlayerAdded", function()
							a7.RefreshPlayerDropdowns()
						end, "MoveTPPlayerAdded")
						a7.ConnectSignal(a8, "PlayerRemoving", function(bc)
							local bd = a7.SanitizePlayerName(_ts(a7.State.SpectatePlayers or ""))
							local be, bf = a7.SafeGetProp(bc, "Name")
							if be and bf == bd and a7.State.Spectating == _T then
								a7.StopSpectating()
							end
							local bh = a7.SanitizePlayerName(_ts(a7.State.AttachTargetPlayer or ""))
							if be and bf == bh and a7.State.AttachSelected == _T then
								a7.StopAttach()
							end
							a7.RefreshPlayerDropdowns()
						end, "MoveTPPlayerRemoving")
						_tin(a7.StepHooks, function(dt)
							if a7.S.Unloaded or a7.Runtime.UnloadRequested then
								return
							end
							local bc = _mc(_tn(dt) or 0.016, 0.001, 0.1)
							a7.StepMovementBlock(bc)
							a7.StepTraversalBlock(bc)
							a7.StepPhysicsBlock(bc)
							a7.StepPlayerInteractionBlock(bc)
						end)
						_tin(a7.RenderHooks, function(dt)
							if a7.S.Unloaded or a7.Runtime.UnloadRequested then
								return
							end
							if a7.State.Fly == _T and _ts(a7.State.FlyMode) == "CFrame" then
								a7.StepFlight(_mc(_tn(dt) or 0.016, 0.001, 0.05))
							end
							if a7.State.Spectating == _T and a7.State.SmoothSpectate == _T then
								a7.StepSpectate(_mc(_tn(dt) or 0.016, 0.001, 0.05))
							end
						end)
						_tin(a7.UnloadHooks, function()
							a7.Runtime.UnloadRequested = _T
							a7.CleanupMovementBlock()
							a7.CleanupTraversalBlock()
							a7.CleanupPhysicsBlock()
							a7.CleanupTravelBlock()
							a7.CleanupPlayerInteractionBlock()
							a7.DisconnectTag("HumDiedRecordSpot")
							a7.DisconnectTag("MoveTPCharacterAdded")
							a7.DisconnectTag("MoveTPPlayerAdded")
							a7.DisconnectTag("MoveTPPlayerRemoving")
							for bc, bd in _pr(a7.SignalConns) do
								if bd ~= nil then
									_pc(function()
										bd:Disconnect()
									end)
								end
								a7.SignalConns[bc] = nil
							end
						end)
					end
					return a6.MoveTeleportExt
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
					local bc = a6.ESPObjects or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or a_
					S.Connections = S.Connections or ba
					a6.S = S
					a6.State = a_
					a6.Connections = ba
					a6.ESPObjects = bc
					local bd = a6.VisualsServerExt or {}
					a6.VisualsServerExt = bd
					local M4 = {
						Conns = {},
						Labels = {},
						Errors = {},
						SyncingFlags = {},
						StartClock = os.clock(),
						DrawingSupported = nil,
						EspGui = nil,
						EspWorldFolder = nil,
						PlayerEsp = {},
						WorldLabels = {},
						FriendCache = {},
						SavedLighting = {},
						SavedAtmosphere = {},
						SavedPostEffects = {},
						SavedEffects = {},
						SavedTerrain = {},
						SavedMeshFidelity = {},
						SavedCamera = {},
						HiddenParts = {},
						StreamerOriginalNames = {},
						StaffAlerted = {},
						LegacyAlerted = {},
						DangerAlerted = _F,
						DangerTimestamps = {},
						AntiKickHooked = _F,
						OrigNamecall = nil,
						ChatLog = {},
						ChatHud = { gui = nil, frame = nil, label = nil },
						TeleportWatch = { active = _F, startedAt = 0 },
						FpsState = { fps = 60, frames = 0, lastSample = os.clock(), focused = _T, hudLabel = nil, hudGui = nil },
						FreecamState = { active = _F, yaw = 0, pitch = 0, speed = 80, cf = nil, savedType = nil, savedSubject = nil },
						SpectateState = { active = _F, targetName = "", savedSubject = nil },
						AfkOverlay = { gui = nil, frame = nil, title = nil, stats = nil },
						HopTimerState = { active = _F, startedAt = 0, minutes = 20 },
						IdleState = { lastPulse = 0 },
						AutoSpawnState = { lastAttempt = 0, attempts = 0 },
						AutoReconnectState = { hooked = _F, triggered = _F },
						ServerEntries = {},
						ServerLabelMap = {},
						RecentServers = {},
						RecentLabelMap = {},
						SelectedServerLabel = "",
						SelectedRecentLabel = "",
						WebhookBucket = { timestamps = {}, perMinute = 10, cooldowns = {} },
						SpinAngle = 0,
						LastNearAlertAt = 0,
						LastStaffScanAt = 0,
						LastWorldScanAt = 0,
						LastPerfUpdateAt = 0,
						LastStreamerScanAt = 0,
						LastStatusUpdateAt = 0,
						MissingRemoteNotified = {},
					}
					local be = {}
					local bf = {}
					local bh = {}
					local bi = {}
					local bj = {}
					local bk = {}
					local bl = {}
					do
						local bm = {
							ShowLocalESP = _F,
							ESPTargetOnly = _F,
							ESPTargetPlayer = "",
							ESPNearestOnly = _F,
							PlayerESPColor = _cr(0, 210, 255),
							MobESPColor = _cr(255, 95, 70),
							NpcESPColor = _cr(125, 255, 160),
							ChestESPColor = _cr(255, 215, 70),
							DropESPColor = _cr(255, 170, 60),
							TrinketESPColor = _cr(160, 120, 255),
							CampfireESPColor = _cr(255, 130, 50),
							EspFriendColor = _cr(95, 240, 145),
							EspFriends = _T,
							EspTeamColor = _F,
							EspBoxes = _F,
							EspBoxType = "2D",
							EspBoxGlow = _F,
							EspBoxFilled = _F,
							ESPShowHP = _T,
							EspArmorBar = _F,
							ESPShowDist = _T,
							EspShowWeapon = _T,
							EspShowActivity = _F,
							EspTracers = _F,
							EspChams = _T,
							EspChamsTransparency = 0.72,
							EspVisibilityCheck = _F,
							EspStreamProof = _F,
							EspTextSize = 13,
							EspFont = "RobotoMono",
							NoAtmosphere = _F,
							ForceDay = _F,
							ForceNight = _F,
							CustomTime = _F,
							CustomClockHour = 14,
							RemovePostEffects = _F,
							FOVChanger = _F,
							FOVValue = 75,
							InfZoom = _F,
							Freecam = _F,
							FreecamSpeed = 80,
							SpectatePlayers = "",
							SpectateEnabled = _F,
							FpsHud = _F,
							BlackScreenAfk = _F,
							Disable3DRendering = _F,
							PotatoGraphics = _F,
							StripEffects = _F,
							HidePlayers = _F,
							FpsCapEnabled = _F,
							FpsCap = 60,
							BgFpsCapEnabled = _F,
							BgFpsCap = 15,
							StreamerMode = _F,
							AutoSpawn = _F,
							RFAutoSlot = "1",
							AntiKick = _F,
							LegacyAlert = _F,
							StaffWatchdog = _F,
							StaffAutoHop = _F,
							StaffAutoLeave = _F,
							StaffFriends = _F,
							StaffObserve = _F,
							DangerWatchdog = _F,
							DangerAutoHop = _F,
							DangerRetreat = _F,
							AntiFling = _F,
							SpinChar = _F,
							SpinSpeed = 30,
							ChatLogger = _F,
							ChatHudEnabled = _F,
							IdleKeepAlive = _F,
							IdleInterval = 240,
							TeleportWatchdog = _T,
							JoinJobId = "",
							ServerBrowserOrder = "Smallest",
							HopMinPlayers = 0,
							HopMaxPlayers = 30,
							ServerPick = "Press Refresh",
							RecentServerPick = "",
							HopTimer = _F,
							HopTimerMinutes = 20,
							AutoReconnect = _F,
							ShutdownHop = _F,
							BossRewardWebhook = "",
							WebhookEnabled = _F,
							WebhookUrl = "",
							WebhookHideIdentity = _F,
							WebhookPingEveryone = _F,
							WebhookOnStaff = _F,
							WebhookOnHop = _F,
							WebhookOnDeath = _F,
							WebhookOnBoss = _F,
							WebhookOnChat = _F,
						}
						for k, v in _pr(bm) do
							if a_[k] == nil then
								a_[k] = v
							end
						end
					end
					do
						local bm = nil
						function be.getExecEnv()
							if type(bm) == "table" then
								return bm
							end
							local bn = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bn) == "function" then
								local ok, bo = _pc(bn)
								if ok and type(bo) == "table" then
									bm = bo
									return bo
								end
							end
							bm = _G
							return _G
						end
						function be.resolveExecGlobal(bn)
							if type(bn) ~= "string" or #bn == 0 then
								return nil
							end
							local bo = _rg(_G, bn)
							if bo ~= nil then
								return bo
							end
							local bq = be.getExecEnv()
							if type(bq) == "table" and bq ~= _G then
								local ev = _rg(bq, bn)
								if ev ~= nil then
									return ev
								end
							end
							return nil
						end
						function be.getServiceSafe(bn)
							if game and type(game.GetService) == "function" then
								local ok, bo = _pc(game.GetService, game, bn)
								if ok and bo then
									return bo
								end
							end
							return nil
						end
						function be.notify(bn, bo, bq, br)
							if a7 and type(a7.Notify) == "function" then
								_pc(function()
									a7:Notify({
										Title = _ts(bn or "The Veil"),
										Description = _ts(bo or ""),
										Time = _tn(bq) or 3,
										Duration = _tn(bq) or 3,
										Type = br,
									})
								end)
							end
						end
						function be.notifyMissingRemoteOnce(bn, bo)
							local bq = _ts(bn or "unknown")
							if M4.MissingRemoteNotified[bq] then
								return
							end
							M4.MissingRemoteNotified[bq] = _T
							be.notify(
								bo or "Remote",
								_sf("Live remote '%s' not found in ReplicatedStorage", bq),
								3,
								"Warning"
							)
						end
						function be.safeCall(bn, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bo, bq = _pc(fn, ...)
							if not ok then
								M4.Errors[_ts(bn)] = _ts(bo)
							end
							return ok, bo, bq
						end
						function be.isFlagMissing(bn)
							if not a7 or type(bn) ~= "string" then
								return _F
							end
							local bo = a7.Options
							local bq = a7.Toggles
							local br = (bo == nil) or (bo[bn] == nil)
							local bs = (not bq) or (bq[bn] == nil)
							return br and bs
						end
						function be.getControlObject(bn)
							if not a7 or type(bn) ~= "string" then
								return nil
							end
							if a7.Options and a7.Options[bn] ~= nil then
								return a7.Options[bn]
							end
							if a7.Toggles and a7.Toggles[bn] ~= nil then
								return a7.Toggles[bn]
							end
							return nil
						end
						function be.getFlag(bn, bo)
							if type(a_) == "table" and a_[bn] ~= nil then
								return a_[bn]
							end
							if a7 and a7.Flags and a7.Flags[bn] ~= nil then
								return a7.Flags[bn]
							end
							local bq = be.getControlObject(bn)
							if type(bq) == "table" and bq.Value ~= nil then
								return bq.Value
							end
							return bo
						end
						function be.setControlValueGuarded(bn, bo)
							if type(bn) ~= "string" then
								return
							end
							if M4.SyncingFlags[bn] then
								return
							end
							a_[bn] = bo
							local bq = be.getControlObject(bn)
							if type(bq) == "table" and type(bq.SetValue) == "function" then
								if bq.Value ~= bo then
									M4.SyncingFlags[bn] = _T
									_pc(bq.SetValue, bq, bo)
									M4.SyncingFlags[bn] = nil
								end
							end
						end
						function be.addToggleIfMissing(bn, bo, bq)
							if not bn or type(bn.AddToggle) ~= "function" or not be.isFlagMissing(bo) then
								return nil
							end
							local br = {}
							for k, v in _pr(bq or {}) do
								br[k] = v
							end
							local bs = br.Callback
							br.Callback = function(v)
								if M4.SyncingFlags[bo] then
									return
								end
								M4.SyncingFlags[bo] = _T
								local bt = v == _T
								a_[bo] = bt
								if type(bs) == "function" then
									be.safeCall("Toggle:" .. bo, bs, bt)
								end
								M4.SyncingFlags[bo] = nil
							end
							return bn:AddToggle(bo, br)
						end
						function be.addSliderIfMissing(bn, bo, bq)
							if not bn or type(bn.AddSlider) ~= "function" or not be.isFlagMissing(bo) then
								return nil
							end
							local br = {}
							for k, v in _pr(bq or {}) do
								br[k] = v
							end
							local bs = br.Callback
							br.Callback = function(v)
								if M4.SyncingFlags[bo] then
									return
								end
								M4.SyncingFlags[bo] = _T
								local bt = _tn(v)
								if bt ~= nil then
									a_[bo] = bt
								end
								if type(bs) == "function" then
									be.safeCall("Slider:" .. bo, bs, bt or v)
								end
								M4.SyncingFlags[bo] = nil
							end
							return bn:AddSlider(bo, br)
						end
						function be.addDropdownIfMissing(bn, bo, bq)
							if not bn or type(bn.AddDropdown) ~= "function" or not be.isFlagMissing(bo) then
								return nil
							end
							local br = {}
							for k, v in _pr(bq or {}) do
								br[k] = v
							end
							local bs = br.Callback
							br.Callback = function(v)
								if M4.SyncingFlags[bo] then
									return
								end
								M4.SyncingFlags[bo] = _T
								if type(v) == "table" and not br.Multi then
									local bt = next(v)
									if bt ~= nil then
										v = bt
									end
								end
								a_[bo] = v
								if type(bs) == "function" then
									be.safeCall("Dropdown:" .. bo, bs, v)
								end
								M4.SyncingFlags[bo] = nil
							end
							return bn:AddDropdown(bo, br)
						end
						function be.addInputIfMissing(bn, bo, bq)
							if not bn or type(bn.AddInput) ~= "function" or not be.isFlagMissing(bo) then
								return nil
							end
							local br = {}
							for k, v in _pr(bq or {}) do
								br[k] = v
							end
							local bs = br.Callback
							br.Callback = function(v)
								if M4.SyncingFlags[bo] then
									return
								end
								M4.SyncingFlags[bo] = _T
								a_[bo] = _ts(v or "")
								if type(bs) == "function" then
									be.safeCall("Input:" .. bo, bs, a_[bo])
								end
								M4.SyncingFlags[bo] = nil
							end
							return bn:AddInput(bo, br)
						end
						function be.addColorPickerIfMissing(bn, bo, bq)
							if not bn or type(bn.AddColorPicker) ~= "function" or not be.isFlagMissing(bo) then
								return nil
							end
							local br = {}
							for k, v in _pr(bq or {}) do
								br[k] = v
							end
							local bs = br.Callback
							br.Callback = function(v)
								if M4.SyncingFlags[bo] then
									return
								end
								M4.SyncingFlags[bo] = _T
								a_[bo] = v
								if type(bs) == "function" then
									be.safeCall("Color:" .. bo, bs, v)
								end
								M4.SyncingFlags[bo] = nil
							end
							return bn:AddColorPicker(bo, br)
						end
						function be.trackConn(bn, bo)
							local bq = nil
							local br = bo
							if br == nil then
								br = bn
							else
								bq = _ts(bn)
							end
							if not br then
								return nil
							end
							if bq and M4.Conns[bq] then
								be.disconnectKey(bq)
							end
							if bq then
								M4.Conns[bq] = br
							else
								_tin(M4.Conns, br)
							end
							return br
						end
						function be.disconnectKey(bn)
							local bo = M4.Conns[bn]
							if bo then
								if
									_tf(bo) == "RBXScriptConnection"
									or (type(bo) == "table" and type(bo.Disconnect) == "function")
								then
									_pc(function()
										bo:Disconnect()
									end)
								end
								M4.Conns[bn] = nil
							end
						end
						function be.disconnectAll()
							for k, bn in _pr(M4.Conns) do
								if
									bn
									and (
										_tf(bn) == "RBXScriptConnection"
										or (type(bn) == "table" and type(bn.Disconnect) == "function")
									)
								then
									_pc(function()
										bn:Disconnect()
									end)
								end
								M4.Conns[k] = nil
							end
						end
						function be.registerStepHook(bn, fn)
							for _, bo in _ip(S.StepHooks) do
								if type(bo) == "table" and bo.name == bn then
									bo.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = bn, fn = fn })
						end
						function be.registerRenderHook(bn, fn)
							for _, bo in _ip(S.RenderHooks) do
								if type(bo) == "table" and bo.name == bn then
									bo.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = bn, fn = fn })
						end
						function be.registerUnloadHook(fn)
							if type(fn) == "function" then
								_tin(S.UnloadHooks, fn)
							end
						end
						function be.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							local bn = be.resolveExecGlobal("tick")
							if type(bn) == "function" then
								return bn()
							end
							return 0
						end
						function be.unixTime()
							if type(os) == "table" and type(os.time) == "function" then
								return os.time()
							end
							return 0
						end
						function be.formatDuration(bn)
							local s = _mx(0, _mf(_tn(bn) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							end
							if s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						function be.trim(s)
							if type(s) ~= "string" then
								return ""
							end
							return s:match("^%s*(.-)%s*$") or ""
						end
						function be.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return be.getServiceSafe("Workspace")
						end
						function be.getCamera()
							local ws = be.getWorkspace()
							if not ws then
								return nil
							end
							local ok, bn = _pc(function()
								return ws.CurrentCamera
							end)
							if ok and bn then
								return bn
							end
							return nil
						end
						function be.safeFindFirstChild(bn, bo, bq)
							if _tf(bn) ~= "Instance" or type(bn.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, br = _pc(bn.FindFirstChild, bn, bo, bq == _T)
							if ok then
								return br
							end
							return nil
						end
						function be.safeFindFirstChildOfClass(bn, bo)
							if _tf(bn) ~= "Instance" or type(bn.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local ok, bq = _pc(bn.FindFirstChildOfClass, bn, bo)
							if ok then
								return bq
							end
							return nil
						end
						function be.safeFindFirstChildWhichIsA(bn, bo, bq)
							if _tf(bn) ~= "Instance" or type(bn.FindFirstChildWhichIsA) ~= "function" then
								return nil
							end
							local ok, br = _pc(bn.FindFirstChildWhichIsA, bn, bo, bq == _T)
							if ok then
								return br
							end
							return nil
						end
						function be.safeGetAttribute(bn, bo)
							if _tf(bn) ~= "Instance" or type(bn.GetAttribute) ~= "function" then
								return nil
							end
							local ok, bq = _pc(bn.GetAttribute, bn, bo)
							if ok then
								return bq
							end
							return nil
						end
						function be.safeGetChildren(bn)
							if _tf(bn) ~= "Instance" or type(bn.GetChildren) ~= "function" then
								return {}
							end
							local ok, bo = _pc(bn.GetChildren, bn)
							if ok and type(bo) == "table" then
								return bo
							end
							return {}
						end
						function be.safeGetDescendants(bn)
							if _tf(bn) ~= "Instance" or type(bn.GetDescendants) ~= "function" then
								return {}
							end
							local ok, bo = _pc(bn.GetDescendants, bn)
							if ok and type(bo) == "table" then
								return bo
							end
							return {}
						end
						function be.getCharacter(bn)
							local bo = a6.Players or be.getServiceSafe("Players")
							local bq = bn or a6.LocalPlayer or (bo and bo.LocalPlayer)
							if not bq then
								return nil
							end
							local ok, ch = _pc(function()
								return bq.Character
							end)
							if ok and _tf(ch) == "Instance" then
								return ch
							end
							return nil
						end
						function be.getRoot(bn)
							local ch = nil
							if _tf(bn) == "Instance" then
								if bn:IsA("Player") then
									ch = be.getCharacter(bn)
								else
									ch = bn
								end
							else
								ch = be.getCharacter(nil)
							end
							if not ch then
								return nil
							end
							local bo = be.safeFindFirstChild(ch, "HumanoidRootPart", _F)
							if bo and bo:IsA("BasePart") then
								return bo
							end
							local bq, br = _pc(function()
								return ch.PrimaryPart
							end)
							if bq and br and _tf(br) == "Instance" then
								return br
							end
							return be.safeFindFirstChild(ch, "Torso", _F)
								or be.safeFindFirstChild(ch, "UpperTorso", _F)
								or be.safeFindFirstChildWhichIsA(ch, "BasePart", _T)
						end
						function be.getHumanoid(bn)
							local ch = nil
							if _tf(bn) == "Instance" then
								if bn:IsA("Player") then
									ch = be.getCharacter(bn)
								else
									ch = bn
								end
							else
								ch = be.getCharacter(nil)
							end
							if not ch then
								return nil
							end
							return be.safeFindFirstChildOfClass(ch, "Humanoid")
						end
						function be.resolvePart(bn)
							if _tf(bn) ~= "Instance" then
								return nil
							end
							if bn:IsA("BasePart") then
								return bn
							end
							if bn:IsA("Model") then
								local bo = be.safeFindFirstChild(bn, "HumanoidRootPart", _F)
								if bo and bo:IsA("BasePart") then
									return bo
								end
								local bq, br = _pc(function()
									return bn.PrimaryPart
								end)
								if bq and br and _tf(br) == "Instance" then
									return br
								end
							end
							return be.safeFindFirstChildWhichIsA(bn, "BasePart", _T)
						end
						function be.getInstancePosition(bn)
							if _tf(bn) ~= "Instance" then
								return nil
							end
							local bo = be.resolvePart(bn)
							if bo then
								local ok, bq = _pc(function()
									return bo.Position
								end)
								if ok and bq then
									return bq
								end
							end
							if type(bn.GetPivot) == "function" then
								local ok, cf = _pc(bn.GetPivot, bn)
								if ok and cf and cf.Position then
									return cf.Position
								end
							end
							return nil
						end
						function be.getPlayerGui(bn)
							local bo = a6.Players or be.getServiceSafe("Players")
							local bq = bn or a6.LocalPlayer or (bo and bo.LocalPlayer)
							if not bq then
								return nil
							end
							return be.safeFindFirstChild(bq, "PlayerGui", _F)
						end
						function be.getGuiParent()
							local bn = be.resolveExecGlobal("gethui")
							if type(bn) == "function" then
								local ok, ui = _pc(bn)
								if ok and _tf(ui) == "Instance" then
									return ui
								end
							end
							local bo = be.getServiceSafe("CoreGui")
							if bo then
								return bo
							end
							return be.getPlayerGui(nil)
						end
						function be.jsonEncode(bn)
							local bo = a6.HttpService or be.getServiceSafe("HttpService")
							if bo and type(bo.JSONEncode) == "function" then
								local ok, bq = _pc(bo.JSONEncode, bo, bn)
								if ok and type(bq) == "string" then
									return bq
								end
							end
							return "{}"
						end
						function be.jsonDecode(bn)
							if type(bn) ~= "string" or #bn == 0 then
								return nil
							end
							local bo = a6.HttpService or be.getServiceSafe("HttpService")
							if bo and type(bo.JSONDecode) == "function" then
								local ok, bq = _pc(bo.JSONDecode, bo, bn)
								if ok then
									return bq
								end
							end
							return nil
						end
						function be.vfsEnsureFolder(bn)
							local bo = be.resolveExecGlobal("isfolder")
							local bq = be.resolveExecGlobal("makefolder")
							if type(bq) ~= "function" then
								return _F
							end
							if type(bo) == "function" then
								local br, bs = _pc(bo, bn)
								if br and bs then
									return _T
								end
							end
							local br = _pc(bq, bn)
							return br
						end
						function be.vfsRead(bn)
							local bo = be.resolveExecGlobal("isfolder")
							local bq = be.resolveExecGlobal("isfile")
							local rf = be.resolveExecGlobal("readfile")
							if type(rf) ~= "function" then
								return nil
							end
							if type(bq) == "function" then
								local br, bs = _pc(bq, bn)
								if not br or not bs then
									return nil
								end
							elseif type(bo) == "function" then
								local br, bs = _pc(bo, bn)
								if br and bs then
									return nil
								end
							end
							local ok, br = _pc(rf, bn)
							if ok and type(br) == "string" then
								return br
							end
							return nil
						end
						function be.vfsWrite(bn, bo)
							local wf = be.resolveExecGlobal("writefile")
							if type(wf) ~= "function" then
								return _F
							end
							be.vfsEnsureFolder("KatalystHub")
							be.vfsEnsureFolder("KatalystHub/The_Veil")
							local ok = _pc(wf, bn, _ts(bo))
							return ok
						end
						function be.copyToClipboard(bn, bo)
							local bq = be.resolveExecGlobal("setclipboard") or be.resolveExecGlobal("toclipboard")
							if type(bq) == "function" then
								local ok = _pc(bq, _ts(bn))
								if ok then
									be.notify(
										"Clipboard",
										"Copied " .. _ts(bo or "value") .. " to clipboard",
										3,
										"Success"
									)
									return _T
								end
							end
							be.notify("Clipboard", _ts(bo or "Value") .. ": " .. _ts(bn), 5, "Info")
							return _F
						end
						function be.getLocalMemoryMb()
							local bn = be.getServiceSafe("Stats")
							if bn and type(bn.GetTotalMemoryUsageMb) == "function" then
								local ok, mb = _pc(bn.GetTotalMemoryUsageMb, bn)
								if ok and type(mb) == "number" then
									return _mf(mb + 0.5)
								end
							end
							return 0
						end
						function be.resolveDrawingNew()
							if M4.DrawingSupported == _F then
								return nil
							end
							local bn = be.resolveExecGlobal("Drawing")
							if type(bn) == "table" and type(bn.new) == "function" then
								M4.DrawingSupported = _T
								return bn.new
							end
							M4.DrawingSupported = _F
							return nil
						end
						function be.newDrawing(bn, bo)
							local bq = be.resolveDrawingNew()
							if not bq then
								return nil
							end
							local ok, br = _pc(bq, bn)
							if not ok or not br then
								return nil
							end
							if type(bo) == "table" then
								for k, v in _pr(bo) do
									_pc(function()
										br[k] = v
									end)
								end
							end
							return br
						end
						function be.removeDrawing(bn)
							if not bn then
								return
							end
							_pc(function()
								bn.Visible = _F
							end)
							if type(bn.Remove) == "function" then
								_pc(bn.Remove, bn)
							elseif type(bn.Destroy) == "function" then
								_pc(bn.Destroy, bn)
							end
						end
						function be.findRemoteSafe(bn)
							if type(a6.findRemote) == "function" then
								local ok, bo = _pc(a6.findRemote, bn)
								if ok and bo then
									return bo
								end
							end
							local rs = a6.ReplicatedStorage or be.getServiceSafe("ReplicatedStorage")
							if not rs then
								return nil
							end
							local bo = be.safeFindFirstChild(rs, "Remotes", _F)
							if bo then
								local bq = be.safeFindFirstChild(bo, bn, _T)
								if bq then
									return bq
								end
							end
							local bq = be.safeFindFirstChild(rs, bn, _T)
							if bq and (bq:IsA("RemoteEvent") or bq:IsA("RemoteFunction")) then
								return bq
							end
							return nil
						end
						function be.fireRemoteNotify(bn, bo, ...)
							local bq = be.findRemoteSafe(bn)
							if not bq or not bq:IsA("RemoteEvent") then
								be.notifyMissingRemoteOnce(bn, bo)
								return _F
							end
							local ok = _pc(bq.FireServer, bq, ...)
							if not ok then
								be.notify(bo or "Remote", "Failed firing remote " .. _ts(bn), 2.5, "Warning")
								return _F
							end
							return _T
						end
					end
					do
						local bm = a6.Players or be.getServiceSafe("Players")
						local bn = a6.LocalPlayer or (bm and bm.LocalPlayer)
						local bo = {
							RobotoMono = Enum.Font.RobotoMono,
							TahomaBold = Enum.Font.SourceSansBold,
							Code = Enum.Font.Code,
							GothamMedium = Enum.Font.GothamMedium,
							Arcade = Enum.Font.Arcade,
						}
						function bf.getFontEnum()
							local bq = _ts(be.getFlag("EspFont", "RobotoMono"))
							return bo[bq] or Enum.Font.RobotoMono
						end
						function bf.getDrawingFontIndex()
							local bq = _ts(be.getFlag("EspFont", "RobotoMono"))
							if bq == "Code" or bq == "RobotoMono" then
								return 2
							elseif bq == "TahomaBold" then
								return 1
							end
							return 3
						end
						function bf.ensureContainers()
							local bq = be.getGuiParent()
							if not bq then
								return nil, nil
							end
							if not M4.EspGui or not M4.EspGui.Parent then
								local br = be.safeFindFirstChild(bq, "KatalystHub_Veil_ESP_Container", _F)
								if br then
									_pc(br.Destroy, br)
								end
								local sg = _iw("ScreenGui")
								sg.Name = "KatalystHub_Veil_ESP_Container"
								sg.IgnoreGuiInset = _T
								sg.ResetOnSpawn = _F
								sg.DisplayOrder = 9990
								sg.Parent = bq
								M4.EspGui = sg
							end
							if not M4.EspWorldFolder or not M4.EspWorldFolder.Parent then
								local wf = be.safeFindFirstChild(M4.EspGui, "KatalystHubVeilEspWorld", _F)
								if not wf then
									wf = _iw("Folder")
									wf.Name = "KatalystHubVeilEspWorld"
									wf.Parent = M4.EspGui
								end
								M4.EspWorldFolder = wf
							end
							return M4.EspGui, M4.EspWorldFolder
						end
						function bf.parseWhitelist()
							local bq = {}
							local br = _ts(be.getFlag("ESPWhitelist", ""))
							for bs in string.gmatch(br, "[^,]+") do
								local bt = be.trim(bs):lower()
								if #bt > 0 then
									bq[bt] = _T
								end
							end
							return bq
						end
						function bf.isFriend(bq)
							if not bq or not bn or bq == bn then
								return _F
							end
							local br = bq.UserId
							if type(br) ~= "number" then
								return _F
							end
							if M4.FriendCache[br] ~= nil then
								return M4.FriendCache[br]
							end
							local bs = _F
							if type(bn.IsFriendsWith) == "function" then
								local ok, bt = _pc(bn.IsFriendsWith, bn, br)
								if ok and bt == _T then
									bs = _T
								end
							end
							M4.FriendCache[br] = bs
							return bs
						end
						function bf.resolvePlayerColor(bq)
							if bq == bn then
								return _cr(130, 255, 195)
							end
							if be.getFlag("EspFriends", _T) and bf.isFriend(bq) then
								local fc = be.getFlag("EspFriendColor", nil)
								if _tf(fc) == "Color3" then
									return fc
								end
								return _cr(95, 240, 145)
							end
							if be.getFlag("EspTeamColor", _F) and bq and bq.TeamColor then
								local ok, br = _pc(function()
									return bq.TeamColor.Color
								end)
								if ok and _tf(br) == "Color3" then
									return br
								end
							end
							local c = be.getFlag("PlayerESPColor", nil)
							if _tf(c) == "Color3" then
								return c
							end
							return _cr(0, 210, 255)
						end
						function bf.hasLineOfSight(bq, br, bs)
							if not bq or not br then
								return _T
							end
							local ws = be.getWorkspace()
							if not ws or type(ws.Raycast) ~= "function" then
								return _T
							end
							local bt = bq.CFrame.Position
							local bu = br.Position - bt
							local bw = _RP.new()
							bw.FilterType = Enum.RaycastFilterType.Exclude
							local bx = { bq }
							local by = be.getCharacter(nil)
							if by then
								_tin(bx, by)
							end
							if bs then
								_tin(bx, bs)
							end
							bw.FilterDescendantsInstances = bx
							local ok, bz = _pc(ws.Raycast, ws, bt, bu, bw)
							if not ok then
								return _T
							end
							return bz == nil
						end
						function bf.readArmorValues(bq, br)
							local bs = _tn(be.safeGetAttribute(br, "Armor")) or _tn(be.safeGetAttribute(bq, "Armor"))
							local bt = _tn(be.safeGetAttribute(br, "MaxArmor"))
								or _tn(be.safeGetAttribute(bq, "MaxArmor"))
							if bs == nil and br then
								local bu = be.safeFindFirstChild(br, "Armor", _F)
								if bu and bu:IsA("NumberValue") then
									bs = bu.Value
								end
							end
							if bt == nil and br then
								local bu = be.safeFindFirstChild(br, "MaxArmor", _F)
								if bu and bu:IsA("NumberValue") then
									bt = bu.Value
								end
							end
							return bs, bt
						end
						function bf.bindCharacterSignals(bq, br)
							if not bq or _tf(br) ~= "Instance" or bq.boundChar == br then
								return
							end
							bq.boundChar = br
							bq.activityState = "Idle"
							bq.equippedTool = nil
							bq.lastActivatedAt = 0
							if bq.stateConn then
								_pc(function()
									bq.stateConn:Disconnect()
								end)
								bq.stateConn = nil
							end
							if bq.toolAddedConn then
								_pc(function()
									bq.toolAddedConn:Disconnect()
								end)
								bq.toolAddedConn = nil
							end
							if bq.toolRemovedConn then
								_pc(function()
									bq.toolRemovedConn:Disconnect()
								end)
								bq.toolRemovedConn = nil
							end
							if bq.toolActivatedConn then
								_pc(function()
									bq.toolActivatedConn:Disconnect()
								end)
								bq.toolActivatedConn = nil
							end
							local bs = be.getHumanoid(br)
							if bs and bs.StateChanged and type(bs.StateChanged.Connect) == "function" then
								local bt, bu = _pc(function()
									return bs.StateChanged:Connect(function(_, bw)
										if S.Unloaded then
											return
										end
										if bw == Enum.HumanoidStateType.Swimming then
											bq.activityState = "Swimming"
										elseif
											bw == Enum.HumanoidStateType.Jumping
											or bw == Enum.HumanoidStateType.Freefall
										then
											bq.activityState = "Jumping"
										elseif bw == Enum.HumanoidStateType.Running then
											bq.activityState = "Walking"
										else
											bq.activityState = "Idle"
										end
									end)
								end)
								if bt and bu then
									bq.stateConn = bu
								end
							end
							local function bt(bu)
								if _tf(bu) ~= "Instance" or not bu:IsA("Tool") then
									return
								end
								bq.equippedTool = bu.Name
								if bq.toolActivatedConn then
									_pc(function()
										bq.toolActivatedConn:Disconnect()
									end)
									bq.toolActivatedConn = nil
								end
								if bu.Activated and type(bu.Activated.Connect) == "function" then
									local bw, bx = _pc(function()
										return bu.Activated:Connect(function()
											bq.lastActivatedAt = be.now()
										end)
									end)
									if bw and bx then
										bq.toolActivatedConn = bx
									end
								end
							end
							local bu = be.safeFindFirstChildOfClass(br, "Tool")
							if bu then
								bt(bu)
							end
							if br.ChildAdded and type(br.ChildAdded.Connect) == "function" then
								local bw, bx = _pc(function()
									return br.ChildAdded:Connect(function(by)
										if by and by:IsA("Tool") then
											bt(by)
										end
									end)
								end)
								if bw and bx then
									bq.toolAddedConn = bx
								end
							end
							if br.ChildRemoved and type(br.ChildRemoved.Connect) == "function" then
								local bw, bx = _pc(function()
									return br.ChildRemoved:Connect(function(by)
										if by and by:IsA("Tool") then
											local bz = be.safeFindFirstChildOfClass(br, "Tool")
											if bz then
												bt(bz)
											else
												bq.equippedTool = nil
											end
										end
									end)
								end)
								if bw and bx then
									bq.toolRemovedConn = bx
								end
							end
						end
						function bf.createPlayerEntry(bq)
							if M4.PlayerEsp[bq] then
								return M4.PlayerEsp[bq]
							end
							local br = {
								player = bq,
								boundChar = nil,
								activityState = "Idle",
								equippedTool = nil,
								lastActivatedAt = 0,
								stateConn = nil,
								toolAddedConn = nil,
								toolRemovedConn = nil,
								toolActivatedConn = nil,
								frameOutline = be.newDrawing(
									"Square",
									{ Visible = _F, Thickness = 3, Filled = _F, Color = _cn(0, 0, 0) }
								),
								frameMain = be.newDrawing(
									"Square",
									{ Visible = _F, Thickness = 1.5, Filled = _F, Color = _cr(0, 210, 255) }
								),
								frameFill = be.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Transparency = 0.2, Color = _cr(0, 210, 255) }
								),
								corners = {},
								tracer = be.newDrawing(
									"Line",
									{ Visible = _F, Thickness = 1.2, Color = _cr(0, 210, 255) }
								),
								hpBack = be.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Color = _cr(16, 16, 16) }
								),
								hpFill = be.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Color = _cr(80, 235, 115) }
								),
								armorBack = be.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Color = _cr(16, 16, 16) }
								),
								armorFill = be.newDrawing(
									"Square",
									{ Visible = _F, Filled = _T, Color = _cr(220, 235, 255) }
								),
								titleText = be.newDrawing(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 13, Color = _cr(255, 255, 255) }
								),
								infoText = be.newDrawing(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 12, Color = _cr(215, 230, 245) }
								),
								highlight = nil,
								billboard = nil,
								bbLabel = nil,
							}
							for i = 1, 8 do
								br.corners[i] =
									be.newDrawing("Line", { Visible = _F, Thickness = 1.5, Color = _cr(0, 210, 255) })
							end
							M4.PlayerEsp[bq] = br
							return br
						end
						function bf.hideEntry(bq)
							if not bq then
								return
							end
							local br = {
								"frameOutline",
								"frameMain",
								"frameFill",
								"tracer",
								"hpBack",
								"hpFill",
								"armorBack",
								"armorFill",
								"titleText",
								"infoText",
							}
							for _, dk in _ip(br) do
								local d = bq[dk]
								if d then
									_pc(function()
										d.Visible = _F
									end)
								end
							end
							if type(bq.corners) == "table" then
								for _, bs in _ip(bq.corners) do
									if bs then
										_pc(function()
											bs.Visible = _F
										end)
									end
								end
							end
							if bq.highlight then
								_pc(function()
									bq.highlight.Enabled = _F
								end)
							end
							if bq.billboard then
								_pc(function()
									bq.billboard.Enabled = _F
								end)
							end
						end
						function bf.destroyPlayerEntry(bq)
							local br = M4.PlayerEsp[bq]
							if not br then
								return
							end
							for _, ck in _ip({ "stateConn", "toolAddedConn", "toolRemovedConn", "toolActivatedConn" }) do
								if br[ck] then
									_pc(function()
										br[ck]:Disconnect()
									end)
									br[ck] = nil
								end
							end
							local bs = {
								"frameOutline",
								"frameMain",
								"frameFill",
								"tracer",
								"hpBack",
								"hpFill",
								"armorBack",
								"armorFill",
								"titleText",
								"infoText",
							}
							for _, dk in _ip(bs) do
								if br[dk] then
									be.removeDrawing(br[dk])
									br[dk] = nil
								end
							end
							if type(br.corners) == "table" then
								for i, bt in _ip(br.corners) do
									if bt then
										be.removeDrawing(bt)
										br.corners[i] = nil
									end
								end
							end
							if br.highlight then
								_pc(br.highlight.Destroy, br.highlight)
								br.highlight = nil
							end
							if br.billboard then
								_pc(br.billboard.Destroy, br.billboard)
								br.billboard = nil
							end
							M4.PlayerEsp[bq] = nil
						end
						function bf.ensureChams(bq, br, bs)
							local _, bt = bf.ensureContainers()
							if not bt then
								return
							end
							if not bq.highlight or not bq.highlight.Parent then
								local hl = _iw("Highlight")
								hl.Name = "KH_VEIL_CHAM_" .. _ts(bq.player.UserId or bq.player.Name)
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.OutlineTransparency = 0.12
								hl.Parent = bt
								bq.highlight = hl
							end
							local bu = _mc(_tn(be.getFlag("EspChamsTransparency", 0.72)) or 0.72, 0, 0.95)
							bq.highlight.Adornee = br
							bq.highlight.FillColor = bs
							bq.highlight.OutlineColor = bs
							bq.highlight.FillTransparency = bu
							bq.highlight.Enabled = _T
						end
						function bf.ensureBillboardFallback(bq, br, bs, bt)
							local _, bu = bf.ensureContainers()
							if not bu then
								return
							end
							if not bq.billboard or not bq.billboard.Parent then
								local bb = _iw("BillboardGui")
								bb.Name = "KatalystHubVeilEspText"
								bb.Size = _uo(230, 48)
								bb.StudsOffset = _vn(0, 3.4, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = bu
								local bw = _iw("TextLabel")
								bw.Size = _us(1, 1)
								bw.BackgroundTransparency = 1
								bw.TextStrokeTransparency = 0.25
								bw.Font = bf.getFontEnum()
								bw.TextSize = _tn(be.getFlag("EspTextSize", 13)) or 13
								bw.Parent = bb
								bq.billboard = bb
								bq.bbLabel = bw
							end
							bq.billboard.Adornee = br
							bq.billboard.Enabled = _T
							if bq.bbLabel then
								bq.bbLabel.Text = bs
								bq.bbLabel.TextColor3 = bt
								bq.bbLabel.Font = bf.getFontEnum()
								bq.bbLabel.TextSize = _tn(be.getFlag("EspTextSize", 13)) or 13
							end
						end
						function bf.drawCorners(bq, br, bs, bt, bu, bw, bx)
							if type(bq.corners) ~= "table" then
								return
							end
							if not bx then
								for _, ln in _ip(bq.corners) do
									if ln then
										_pc(function()
											ln.Visible = _F
										end)
									end
								end
								return
							end
							local by = _mx(3, bt * 0.28)
							local bz = _mx(3, bu * 0.25)
							local bA = br + bt
							local bB = bs + bu
							local bC = {
								{ _v2(br, bs), _v2(br + by, bs) },
								{ _v2(br, bs), _v2(br, bs + bz) },
								{ _v2(bA, bs), _v2(bA - by, bs) },
								{ _v2(bA, bs), _v2(bA, bs + bz) },
								{ _v2(br, bB), _v2(br + by, bB) },
								{ _v2(br, bB), _v2(br, bB - bz) },
								{ _v2(bA, bB), _v2(bA - by, bB) },
								{ _v2(bA, bB), _v2(bA, bB - bz) },
							}
							for i = 1, 8 do
								local ln = bq.corners[i]
								if ln then
									ln.From = bC[i][1]
									ln.To = bC[i][2]
									ln.Color = bw
									ln.Visible = _T
								end
							end
						end
						function bf.updatePlayer(bq, br, bs, bt, bu)
							local bw = bf.createPlayerEntry(bq)
							local bx = (bq == bn)
							if bx and not be.getFlag("ShowLocalESP", _F) then
								bf.hideEntry(bw)
								return
							end
							if not bx and bu[_ts(bq.Name):lower()] then
								bf.hideEntry(bw)
								return
							end
							if not bx and be.getFlag("ESPTargetOnly", _F) then
								local by = be.trim(_ts(be.getFlag("ESPTargetPlayer", "")))
								if by == "" or by == "--" or bq.Name ~= by then
									bf.hideEntry(bw)
									return
								end
							end
							if not bx and be.getFlag("ESPNearestOnly", _F) and bt and bq ~= bt then
								bf.hideEntry(bw)
								return
							end
							local by = be.getCharacter(bq)
							if not by then
								bf.hideEntry(bw)
								return
							end
							bf.bindCharacterSignals(bw, by)
							local bz = be.getRoot(by)
							local bA = be.getHumanoid(by)
							if not bz or (bA and bA.Health <= 0) then
								bf.hideEntry(bw)
								return
							end
							local bB = bs and (bz.Position - bs.Position).Magnitude or 0
							local bC = _tn(be.getFlag("ESPDist", 3000)) or 3000
							if bB > bC then
								bf.hideEntry(bw)
								return
							end
							local bD = bf.resolvePlayerColor(bq)
							if be.getFlag("EspVisibilityCheck", _F) and not bf.hasLineOfSight(br, bz, by) then
								bD = _cr(225, 115, 85)
							end
							local bE = be.getFlag("EspStreamProof", _F)
							if be.getFlag("EspChams", _T) and not bE then
								bf.ensureChams(bw, by, bD)
							elseif bw.highlight then
								bw.highlight.Enabled = _F
							end
							local bF = _ts(bq.DisplayName or bq.Name)
							if be.getFlag("StreamerMode", _F) then
								bF = M4.StreamerOriginalNames[bq] or ("Veil_" .. _ts(_ma(_tn(bq.UserId) or 0) % 9999))
								M4.StreamerOriginalNames[bq] = bF
							end
							local bG = be.getFlag("ESPShowHP", _T)
							local bH = be.getFlag("ESPShowDist", _T)
							local bI = be.getFlag("EspShowWeapon", _T)
							local bJ = be.getFlag("EspShowActivity", _F)
							local bK, bL = bf.readArmorValues(bq, by)
							local bM = {}
							if bG and bA then
								_tin(bM, _sf("HP %d/%d", _mf(bA.Health), _mx(1, _mf(bA.MaxHealth))))
							end
							if be.getFlag("EspArmorBar", _F) and bK ~= nil then
								_tin(bM, _sf("AR %d", _mf(bK)))
							end
							if bI and bw.equippedTool then
								_tin(bM, "[" .. _ts(bw.equippedTool) .. "]")
							end
							if bJ and bw.activityState and bw.activityState ~= "Idle" then
								_tin(bM, bw.activityState)
							end
							if bH then
								_tin(bM, _sf("%.0fm", bB))
							end
							local bN = _tcc(bM, " | ")
							if not br or type(br.WorldToViewportPoint) ~= "function" then
								bf.hideEntry(bw)
								return
							end
							local vp, bO = br:WorldToViewportPoint(bz.Position)
							if not bO or vp.Z <= 0 then
								bf.hideEntry(bw)
								return
							end
							local bP = be.resolveDrawingNew() ~= nil
							if not bP then
								if not bE then
									local bQ = (#bN > 0) and (bF .. "\n" .. bN) or bF
									bf.ensureBillboardFallback(bw, bz, bQ, bD)
								elseif bw.billboard then
									bw.billboard.Enabled = _F
								end
								return
							elseif bw.billboard then
								bw.billboard.Enabled = _F
							end
							local bQ = be.safeFindFirstChild(by, "Head", _F)
							local bR = (bQ and bQ:IsA("BasePart") and bQ.Position or bz.Position) + _vn(0, 2.2, 0)
							local bS = bz.Position - _vn(0, 3.0, 0)
							local bT = br:WorldToViewportPoint(bR)
							local bU = br:WorldToViewportPoint(bS)
							local bV = _mc(_ma(bU.Y - bT.Y), 14, 420)
							local bW = _mc(bV * 0.62, 10, 260)
							local bX = vp.X - bW * 0.5
							local bY = bT.Y
							local bZ = _tn(be.getFlag("EspTextSize", 13)) or 13
							local b0 = bf.getDrawingFontIndex()
							local b1 = be.getFlag("EspBoxes", _F)
							local b2 = _ts(be.getFlag("EspBoxType", "2D"))
							if bw.frameFill then
								if b1 and be.getFlag("EspBoxFilled", _F) then
									bw.frameFill.Position = _v2(bX, bY)
									bw.frameFill.Size = _v2(bW, bV)
									bw.frameFill.Color = bD
									bw.frameFill.Transparency = 0.16
									bw.frameFill.Visible = _T
								else
									bw.frameFill.Visible = _F
								end
							end
							if b1 and b2 == "Corner" then
								if bw.frameOutline then
									bw.frameOutline.Visible = _F
								end
								if bw.frameMain then
									bw.frameMain.Visible = _F
								end
								bf.drawCorners(bw, bX, bY, bW, bV, bD, _T)
							elseif b1 then
								bf.drawCorners(bw, bX, bY, bW, bV, bD, _F)
								if bw.frameOutline and bw.frameMain then
									bw.frameOutline.Position = _v2(bX - 1, bY - 1)
									bw.frameOutline.Size = _v2(bW + 2, bV + 2)
									bw.frameOutline.Thickness = be.getFlag("EspBoxGlow", _F) and 4 or 3
									bw.frameOutline.Color = be.getFlag("EspBoxGlow", _F) and bD or _cn(0, 0, 0)
									bw.frameOutline.Visible = _T
									bw.frameMain.Position = _v2(bX, bY)
									bw.frameMain.Size = _v2(bW, bV)
									bw.frameMain.Color = bD
									bw.frameMain.Visible = _T
								end
							else
								bf.drawCorners(bw, bX, bY, bW, bV, bD, _F)
								if bw.frameOutline then
									bw.frameOutline.Visible = _F
								end
								if bw.frameMain then
									bw.frameMain.Visible = _F
								end
							end
							if bw.tracer then
								if be.getFlag("EspTracers", _F) then
									local b3 = br.ViewportSize or _v2(1920, 1080)
									bw.tracer.From = _v2(b3.X * 0.5, b3.Y)
									bw.tracer.To = _v2(vp.X, bU.Y)
									bw.tracer.Color = bD
									bw.tracer.Visible = _T
								else
									bw.tracer.Visible = _F
								end
							end
							if bw.hpBack and bw.hpFill then
								if bG and bA and bA.MaxHealth > 0 then
									local b3 = _mc(bA.Health / bA.MaxHealth, 0, 1)
									local b4 = bX - 6
									bw.hpBack.Position = _v2(b4, bY)
									bw.hpBack.Size = _v2(3, bV)
									bw.hpBack.Visible = _T
									local b5 = _mx(1, bV * b3)
									bw.hpFill.Position = _v2(b4, bY + (bV - b5))
									bw.hpFill.Size = _v2(3, b5)
									bw.hpFill.Color = _cr(_mf(255 * (1 - b3)), _mf(235 * b3), 70)
									bw.hpFill.Visible = _T
								else
									bw.hpBack.Visible = _F
									bw.hpFill.Visible = _F
								end
							end
							if bw.armorBack and bw.armorFill then
								if be.getFlag("EspArmorBar", _F) and bK ~= nil then
									local b3 = _mx(100, bL or 100)
									local b4 = _mc(bK / b3, 0, 1)
									local b5 = bX + bW + 3
									bw.armorBack.Position = _v2(b5, bY)
									bw.armorBack.Size = _v2(3, bV)
									bw.armorBack.Visible = _T
									local b6 = _mx(1, bV * b4)
									bw.armorFill.Position = _v2(b5, bY + (bV - b6))
									bw.armorFill.Size = _v2(3, b6)
									bw.armorFill.Visible = _T
								else
									bw.armorBack.Visible = _F
									bw.armorFill.Visible = _F
								end
							end
							if bw.titleText then
								bw.titleText.Text = bF
								bw.titleText.Color = bD
								bw.titleText.Size = bZ
								_pc(function()
									bw.titleText.Font = b0
								end)
								bw.titleText.Position = _v2(vp.X, bY - bZ - 4)
								bw.titleText.Visible = _T
							end
							if bw.infoText then
								if #bN > 0 then
									bw.infoText.Text = bN
									bw.infoText.Size = _mx(11, bZ - 1)
									_pc(function()
										bw.infoText.Font = b0
									end)
									bw.infoText.Position = _v2(vp.X, bU.Y + 3)
									bw.infoText.Visible = _T
								else
									bw.infoText.Visible = _F
								end
							end
						end
						function bf.step(bq, br)
							if S.Unloaded then
								return
							end
							if not be.getFlag("PlayerESPEnabled", _F) then
								for bs in _pr(M4.PlayerEsp) do
									bf.hideEntry(M4.PlayerEsp[bs])
								end
								return
							end
							if not bm then
								return
							end
							local bs = bf.parseWhitelist()
							local bt, bu = nil, math.huge
							if be.getFlag("ESPNearestOnly", _F) and br then
								for _, bw in _ip(bm:GetPlayers()) do
									if bw ~= bn and not bs[_ts(bw.Name):lower()] then
										local p = be.getRoot(bw)
										if p then
											local d = (p.Position - br.Position).Magnitude
											if d < bu then
												bu = d
												bt = bw
											end
										end
									end
								end
							end
							local bw = {}
							for _, bx in _ip(bm:GetPlayers()) do
								bw[bx] = _T
								bf.updatePlayer(bx, bq, br, bt, bs)
							end
							for bx in _pr(M4.PlayerEsp) do
								if not bw[bx] then
									bf.destroyPlayerEntry(bx)
								end
							end
						end
						function bf.clearAll()
							local bq = {}
							for br in _pr(M4.PlayerEsp) do
								_tin(bq, br)
							end
							for _, br in _ip(bq) do
								bf.destroyPlayerEntry(br)
							end
							if M4.EspWorldFolder then
								_pc(M4.EspWorldFolder.Destroy, M4.EspWorldFolder)
								M4.EspWorldFolder = nil
							end
							if M4.EspGui then
								_pc(M4.EspGui.Destroy, M4.EspGui)
								M4.EspGui = nil
							end
							if type(a6.clearESPGroup) == "function" then
								_pc(a6.clearESPGroup, "Players")
							end
						end
					end
					do
						local bm = a6.Players or be.getServiceSafe("Players")
						function bh.ensureWorldVisual(bn, bo, bq, br)
							local _, bs = bf.ensureContainers()
							if not bs then
								return
							end
							local bt = M4.WorldLabels[bn]
							if not bt or not bt.bb or not bt.bb.Parent then
								local bb = _iw("BillboardGui")
								bb.Name = "KatalystHubVeilWorld_" .. _ts(br)
								bb.Size = _uo(210, 38)
								bb.StudsOffset = _vn(0, 2.8, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = bs
								local bu = _iw("TextLabel")
								bu.Size = _us(1, 1)
								bu.BackgroundTransparency = 1
								bu.TextStrokeTransparency = 0.25
								bu.Font = bf.getFontEnum()
								bu.TextSize = _tn(be.getFlag("EspTextSize", 13)) or 13
								bu.Parent = bb
								bt = { bb = bb, lbl = bu, drawing = nil, inst = bo.inst }
								M4.WorldLabels[bn] = bt
							end
							bt.part = bo.part
							bt.pos = bo.pos
							bt.name = bo.name
							bt.color = bq
							bt.hum = bo.hum
							bt.maxDist = bo.maxDist
							bt.bb.Adornee = bo.part
						end
						function bh.getMobLabel(bn)
							if type(a6.getNPCIdentifier) == "function" then
								local ok, bo = _pc(a6.getNPCIdentifier, bn)
								if ok and type(bo) == "string" and #bo > 0 then
									return bo
								end
							end
							return be.safeGetAttribute(bn, "NPCID") or be.safeGetAttribute(bn, "NpcName") or bn.Name
						end
						function bh.getRarity(bn)
							if type(a6.getItemRarity) == "function" then
								local ok, r = _pc(a6.getItemRarity, bn)
								if ok and type(r) == "string" and #r > 0 then
									return r
								end
							end
							local bo = be.safeGetAttribute(bn, "Rarity")
							if type(bo) == "string" and #bo > 0 then
								return bo
							end
							local rv = be.safeFindFirstChild(bn, "Rarity", _F)
							if rv and rv:IsA("StringValue") and #rv.Value > 0 then
								return rv.Value
							end
							return "Common"
						end
						function bh.scanAll()
							if S.Unloaded then
								return
							end
							local ws = be.getWorkspace()
							if not ws then
								return
							end
							local bn = {}
							local bo = _tn(be.getFlag("ESPDist", 3000)) or 3000
							if be.getFlag("MobESP", _F) then
								local bq = be.getFlag("MobESPColor", nil)
								if _tf(bq) ~= "Color3" then
									bq = _cr(255, 95, 70)
								end
								local br = (type(a6.collectMobs) == "function") and a6.collectMobs() or {}
								for _, bs in _ip(br) do
									local bt = be.resolvePart(bs)
									local bu = be.getHumanoid(bs)
									if bt and (not bu or bu.Health > 0) then
										local bw = bu and bu.MaxHealth >= 500
										local bx = bw and _cr(255, 65, 95) or bq
										local by = bh.getMobLabel(bs)
										if bw then
											by = "[BOSS] " .. _ts(by)
										end
										local k = "Mob:" .. _ts(bs)
										bn[k] = _T
										bh.ensureWorldVisual(
											k,
											{ inst = bs, part = bt, pos = bt.Position, name = by, hum = bu, maxDist = bo },
											bx,
											"Mob"
										)
									end
								end
							end
							if be.getFlag("NpcESP", _F) then
								local bq = be.getFlag("NpcESPColor", nil)
								if _tf(bq) ~= "Color3" then
									bq = _cr(125, 255, 160)
								end
								local br = be.safeFindFirstChild(ws, "NPCs", _F)
								if br then
									for _, bs in _ip(be.safeGetChildren(br)) do
										local bt = be.resolvePart(bs)
										if bt then
											local k = "NPC:" .. _ts(bs)
											bn[k] = _T
											bh.ensureWorldVisual(
												k,
												{ inst = bs, part = bt, pos = bt.Position, name = bh.getMobLabel(bs), maxDist = bo },
												bq,
												"NPC"
											)
										end
									end
								end
							end
							if be.getFlag("ChestESP", _F) then
								local bq = be.getFlag("ChestESPColor", nil)
								if _tf(bq) ~= "Color3" then
									bq = _cr(255, 215, 70)
								end
								local br = be.safeFindFirstChild(ws, "Chests", _F)
								if br then
									for _, ch in _ip(be.safeGetChildren(br)) do
										local bs = be.resolvePart(ch)
										if bs then
											local k = "Chest:" .. _ts(ch)
											bn[k] = _T
											bh.ensureWorldVisual(
												k,
												{ inst = ch, part = bs, pos = bs.Position, name = ch.Name, maxDist = bo },
												bq,
												"Chest"
											)
										end
									end
								end
							end
							if be.getFlag("DropESP", _F) then
								local bq = be.getFlag("DropESPColor", nil)
								if _tf(bq) ~= "Color3" then
									bq = _cr(255, 170, 60)
								end
								local br = be.safeFindFirstChild(ws, "Drops", _F)
								if br then
									local bs = be.getFlag("ESPRarityFilter", {})
									local bt = type(bs) == "table" and next(bs) ~= nil
									for _, bu in _ip(be.safeGetChildren(br)) do
										local bw = bh.getRarity(bu)
										if not bt or bs[bw] then
											local bx = be.resolvePart(bu)
											if bx then
												local k = "Drop:" .. _ts(bu)
												bn[k] = _T
												bh.ensureWorldVisual(
													k,
													{
														inst = bu,
														part = bx,
														pos = bx.Position,
														name = _sf("[%s] %s", bw, bu.Name),
														maxDist = bo,
													},
													bq,
													"Drop"
												)
											end
										end
									end
								end
							end
							if be.getFlag("TrinketESP", _F) then
								local bq = be.getFlag("TrinketESPColor", nil)
								if _tf(bq) ~= "Color3" then
									bq = _cr(160, 120, 255)
								end
								local br = be.safeFindFirstChild(ws, "Trinkets", _F)
									or be.safeFindFirstChild(ws, "TrinketSpawns", _F)
								if br then
									for _, tr in _ip(be.safeGetChildren(br)) do
										local bs = be.resolvePart(tr)
										if bs then
											local k = "Trinket:" .. _ts(tr)
											bn[k] = _T
											bh.ensureWorldVisual(
												k,
												{ inst = tr, part = bs, pos = bs.Position, name = tr.Name, maxDist = bo },
												bq,
												"Trinket"
											)
										end
									end
								end
							end
							if be.getFlag("CampfireESP", _F) then
								local bq = be.getFlag("CampfireESPColor", nil)
								if _tf(bq) ~= "Color3" then
									bq = _cr(255, 130, 50)
								end
								local br = be.safeFindFirstChild(ws, "Campfires", _F)
								if br then
									for _, bs in _ip(be.safeGetChildren(br)) do
										local bt = be.resolvePart(bs)
										if bt then
											local k = "Camp:" .. _ts(bs)
											bn[k] = _T
											bh.ensureWorldVisual(
												k,
												{ inst = bs, part = bt, pos = bt.Position, name = "Campfire", maxDist = bo },
												bq,
												"Campfire"
											)
										end
									end
								end
								for _, bs in _ip(be.safeGetChildren(ws)) do
									if bs.Name == "Campfire" then
										local bt = be.resolvePart(bs)
										if bt then
											local k = "Camp:" .. _ts(bs)
											bn[k] = _T
											bh.ensureWorldVisual(
												k,
												{ inst = bs, part = bt, pos = bt.Position, name = "Campfire", maxDist = bo },
												bq,
												"Campfire"
											)
										end
									end
								end
							end
							for bq, br in _pr(M4.WorldLabels) do
								if not bn[bq] or not br.inst or not br.inst.Parent then
									if br.bb then
										_pc(br.bb.Destroy, br.bb)
									end
									if br.drawing then
										be.removeDrawing(br.drawing)
									end
									M4.WorldLabels[bq] = nil
								end
							end
						end
						function bh.stepRender(bn, bo)
							if S.Unloaded then
								return
							end
							local bq = be.getFlag("EspStreamProof", _F)
							local br = be.resolveDrawingNew() ~= nil and bq
							local bs = _tn(be.getFlag("EspTextSize", 13)) or 13
							for _, bt in _pr(M4.WorldLabels) do
								if bt.part and bt.part.Parent then
									local bu = bt.part.Position
									local bw = bo and (bu - bo.Position).Magnitude or 0
									local bx = not bt.maxDist or bw <= bt.maxDist
									local by = _ts(bt.name or "Object")
									if bt.hum and bt.hum.MaxHealth > 0 then
										by = _sf("%s [HP %d/%d]", by, _mf(bt.hum.Health), _mf(bt.hum.MaxHealth))
									end
									by = _sf("%s (%.0fm)", by, bw)
									if br and bn and type(bn.WorldToViewportPoint) == "function" then
										if bt.bb then
											bt.bb.Enabled = _F
										end
										if not bt.drawing then
											bt.drawing = be.newDrawing(
												"Text",
												{ Visible = _F, Center = _T, Outline = _T, Size = bs }
											)
										end
										local vp, bz = bn:WorldToViewportPoint(bu)
										if bt.drawing then
											if bx and bz and vp.Z > 0 then
												bt.drawing.Text = by
												bt.drawing.Color = bt.color or _cr(255, 255, 255)
												bt.drawing.Size = bs
												bt.drawing.Position = _v2(vp.X, vp.Y)
												bt.drawing.Visible = _T
											else
												bt.drawing.Visible = _F
											end
										end
									else
										if bt.drawing then
											_pc(function()
												bt.drawing.Visible = _F
											end)
										end
										if bt.bb and bt.lbl then
											bt.bb.Enabled = bx and not bq
											if bt.bb.Enabled then
												bt.lbl.Text = by
												bt.lbl.TextColor3 = bt.color or _cr(255, 255, 255)
												bt.lbl.Font = bf.getFontEnum()
												bt.lbl.TextSize = bs
											end
										end
									end
								else
									if bt.bb then
										bt.bb.Enabled = _F
									end
									if bt.drawing then
										_pc(function()
											bt.drawing.Visible = _F
										end)
									end
								end
							end
						end
						function bh.clearAll()
							for bn, bo in _pr(M4.WorldLabels) do
								if bo.bb then
									_pc(bo.bb.Destroy, bo.bb)
								end
								if bo.drawing then
									be.removeDrawing(bo.drawing)
								end
								M4.WorldLabels[bn] = nil
							end
							if type(a6.clearESPGroup) == "function" then
								for _, bn in _ip({ "Mobs", "NPCs", "Chests", "Drops", "Trinkets", "Campfires" }) do
									_pc(a6.clearESPGroup, bn)
								end
							end
						end
					end
					do
						local bm = a6.Lighting or be.getServiceSafe("Lighting")
						local bn = a6.RunService or be.getServiceSafe("RunService")
						local bo = a6.UserInputService or be.getServiceSafe("UserInputService")
						local bq = a6.Players or be.getServiceSafe("Players")
						local br = a6.LocalPlayer or (bq and bq.LocalPlayer)
						function bi.captureLightingBaseline()
							if not bm then
								return
							end
							if M4.SavedLighting.Brightness == nil then
								_pc(function()
									M4.SavedLighting.Brightness = bm.Brightness
									M4.SavedLighting.Ambient = bm.Ambient
									M4.SavedLighting.OutdoorAmbient = bm.OutdoorAmbient
									M4.SavedLighting.GlobalShadows = bm.GlobalShadows
									M4.SavedLighting.FogEnd = bm.FogEnd
									M4.SavedLighting.FogStart = bm.FogStart
									M4.SavedLighting.ClockTime = bm.ClockTime
								end)
							end
						end
						function bi.applyClockMode(bs)
							if not bm then
								return
							end
							bi.captureLightingBaseline()
							if bs == "day" then
								bm.ClockTime = 14
							elseif bs == "night" then
								bm.ClockTime = 1
							elseif bs == "custom" then
								bm.ClockTime = _mc(_tn(be.getFlag("CustomClockHour", 14)) or 14, 0, 24)
							elseif M4.SavedLighting.ClockTime ~= nil then
								bm.ClockTime = M4.SavedLighting.ClockTime
							end
						end
						function bi.applyNoAtmosphere(bs)
							if not bm then
								return
							end
							for _, bt in _ip(be.safeGetChildren(bm)) do
								if bt:IsA("Atmosphere") then
									if bs then
										if M4.SavedAtmosphere[bt] == nil then
											M4.SavedAtmosphere[bt] = { Density = bt.Density, Offset = bt.Offset }
										end
										_pc(function()
											bt.Density = 0
											bt.Offset = 0
										end)
									elseif M4.SavedAtmosphere[bt] then
										local bu = M4.SavedAtmosphere[bt]
										_pc(function()
											bt.Density = bu.Density
											bt.Offset = bu.Offset
										end)
										M4.SavedAtmosphere[bt] = nil
									end
								end
							end
						end
						function bi.applyRemovePostEffects(bs)
							if not bm then
								return
							end
							for _, bt in _ip(be.safeGetChildren(bm)) do
								if
									bt:IsA("BloomEffect")
									or bt:IsA("BlurEffect")
									or bt:IsA("DepthOfFieldEffect")
									or bt:IsA("SunRaysEffect")
									or bt:IsA("ColorCorrectionEffect")
								then
									if bs then
										if M4.SavedPostEffects[bt] == nil then
											M4.SavedPostEffects[bt] = bt.Enabled
										end
										_pc(function()
											bt.Enabled = _F
										end)
									elseif M4.SavedPostEffects[bt] ~= nil then
										local bu = M4.SavedPostEffects[bt]
										_pc(function()
											bt.Enabled = bu
										end)
										M4.SavedPostEffects[bt] = nil
									end
								end
							end
						end
						function bi.stepLightingGuards()
							if S.Unloaded or not bm then
								return
							end
							if be.getFlag("ForceDay", _F) then
								bm.ClockTime = 14
							elseif be.getFlag("ForceNight", _F) then
								bm.ClockTime = 1
							elseif be.getFlag("CustomTime", _F) then
								bm.ClockTime = _mc(_tn(be.getFlag("CustomClockHour", 14)) or 14, 0, 24)
							end
						end
						function bi.applyFOV(bs)
							local bt = be.getCamera()
							if not bt then
								return
							end
							if bs then
								if M4.SavedCamera.FieldOfView == nil then
									M4.SavedCamera.FieldOfView = bt.FieldOfView
								end
								bt.FieldOfView = _mc(_tn(be.getFlag("FOVValue", 75)) or 75, 45, 120)
							elseif M4.SavedCamera.FieldOfView ~= nil then
								bt.FieldOfView = M4.SavedCamera.FieldOfView
								M4.SavedCamera.FieldOfView = nil
							end
						end
						function bi.applyInfZoom(bs)
							if not br then
								return
							end
							if bs then
								if M4.SavedCamera.MaxZoom == nil then
									M4.SavedCamera.MaxZoom = br.CameraMaxZoomDistance
								end
								br.CameraMaxZoomDistance = 10000
								_pc(function()
									if M4.SavedCamera.Occlusion == nil then
										M4.SavedCamera.Occlusion = br.DevCameraOcclusionMode
									end
									br.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
								end)
							else
								if M4.SavedCamera.MaxZoom ~= nil then
									br.CameraMaxZoomDistance = M4.SavedCamera.MaxZoom
									M4.SavedCamera.MaxZoom = nil
								end
								if M4.SavedCamera.Occlusion ~= nil then
									_pc(function()
										br.DevCameraOcclusionMode = M4.SavedCamera.Occlusion
									end)
									M4.SavedCamera.Occlusion = nil
								end
							end
						end
						function bi.setFreecamEnabled(bs)
							local bt = be.getCamera()
							local bu = be.getRoot(nil)
							if bs then
								if M4.FreecamState.active then
									return
								end
								M4.FreecamState.active = _T
								if bt then
									M4.FreecamState.savedType = bt.CameraType
									M4.FreecamState.savedSubject = bt.CameraSubject
									M4.FreecamState.cf = bt.CFrame
									local rx, ry = bt.CFrame:ToEulerAnglesYXZ()
									M4.FreecamState.pitch = rx
									M4.FreecamState.yaw = ry
									bt.CameraType = Enum.CameraType.Scriptable
								end
								if bu then
									bu.Anchored = _T
								end
							else
								M4.FreecamState.active = _F
								if bt and M4.FreecamState.savedType ~= nil then
									bt.CameraType = M4.FreecamState.savedType
									if M4.FreecamState.savedSubject then
										bt.CameraSubject = M4.FreecamState.savedSubject
									end
									M4.FreecamState.savedType = nil
									M4.FreecamState.savedSubject = nil
								end
								M4.FreecamState.cf = nil
								if bu and bu.Anchored then
									bu.Anchored = _F
								end
							end
						end
						function bi.stepFreecam(dt)
							if not M4.FreecamState.active or S.Unloaded then
								return
							end
							local bs = be.getCamera()
							if not bs or not bo then
								return
							end
							if type(bo.GetFocusedTextBox) == "function" and bo:GetFocusedTextBox() then
								return
							end
							local bt = _mc(_tn(dt) or 0.016, 0.001, 0.1)
							local bu = _tn(be.getFlag("FreecamSpeed", 80)) or 80
							if bo:IsKeyDown(Enum.KeyCode.LeftShift) then
								bu = bu * 2.2
							end
							if bo:IsKeyDown(Enum.KeyCode.LeftControl) then
								bu = bu * 0.35
							end
							if bo:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
								local bw = bo:GetMouseDelta()
								M4.FreecamState.yaw = (M4.FreecamState.yaw or 0) - bw.X * 0.0035
								M4.FreecamState.pitch = _mc((M4.FreecamState.pitch or 0) - bw.Y * 0.0035, -1.48, 1.48)
							end
							local bw = _CF.fromEulerAnglesYXZ(M4.FreecamState.pitch or 0, M4.FreecamState.yaw or 0, 0)
							local bx = _V3.zero
							if bo:IsKeyDown(Enum.KeyCode.W) then
								bx += bw.LookVector
							end
							if bo:IsKeyDown(Enum.KeyCode.S) then
								bx -= bw.LookVector
							end
							if bo:IsKeyDown(Enum.KeyCode.D) then
								bx += bw.RightVector
							end
							if bo:IsKeyDown(Enum.KeyCode.A) then
								bx -= bw.RightVector
							end
							if bo:IsKeyDown(Enum.KeyCode.E) or bo:IsKeyDown(Enum.KeyCode.Space) then
								bx += _vn(0, 1, 0)
							end
							if bo:IsKeyDown(Enum.KeyCode.Q) then
								bx -= _vn(0, 1, 0)
							end
							local by = (M4.FreecamState.cf and M4.FreecamState.cf.Position) or bs.CFrame.Position
							if bx.Magnitude > 0 then
								by = by + bx.Unit * bu * bt
							end
							local bz = _cf(by) * bw
							M4.FreecamState.cf = bz
							bs.CFrame = bz
						end
						function bi.getPlayerDropdownValues()
							local bs = { "--" }
							if bq then
								local bt = {}
								for _, bu in _ip(bq:GetPlayers()) do
									if bu ~= br then
										_tin(bt, bu.Name)
									end
								end
								table.sort(bt)
								for _, n in _ip(bt) do
									_tin(bs, n)
								end
							end
							return bs
						end
						function bi.applySpectate(bs, bt)
							local bu = be.getCamera()
							if not bu then
								return
							end
							if not bs then
								M4.SpectateState.active = _F
								local bw = be.getHumanoid(nil)
								if bw then
									bu.CameraSubject = bw
								elseif M4.SpectateState.savedSubject then
									bu.CameraSubject = M4.SpectateState.savedSubject
								end
								M4.SpectateState.savedSubject = nil
								return
							end
							local bw = _ts(bt or be.getFlag("SpectatePlayers", ""))
							if bw == "" or bw == "--" then
								M4.SpectateState.active = _F
								return
							end
							local bx = bq and be.safeFindFirstChild(bq, bw, _F)
							local by = bx and be.getHumanoid(bx)
							if by then
								if M4.SpectateState.savedSubject == nil then
									M4.SpectateState.savedSubject = bu.CameraSubject
								end
								M4.SpectateState.active = _T
								M4.SpectateState.targetName = bw
								bu.CameraSubject = by
							else
								be.notify("Spectate", "Target character is not loaded", 2.5, "Warning")
							end
						end
						function bi.applyDisable3DRendering(bs)
							if bn and type(bn.Set3dRenderingEnabled) == "function" then
								_pc(bn.Set3dRenderingEnabled, bn, not bs)
							end
						end
						function bi.applyBlackScreenAfk(bs)
							if bs then
								local bt = be.getGuiParent()
								if not bt then
									return
								end
								if not M4.AfkOverlay.gui or not M4.AfkOverlay.gui.Parent then
									local sg = _iw("ScreenGui")
									sg.Name = "KatalystHub_Veil_AfkOverlay"
									sg.IgnoreGuiInset = _T
									sg.ResetOnSpawn = _F
									sg.DisplayOrder = 1000
									sg.Parent = bt
									local bg = _iw("Frame")
									bg.Size = _us(1, 1)
									bg.BackgroundColor3 = _cr(8, 10, 14)
									bg.BorderSizePixel = 0
									bg.Parent = sg
									local bu = _iw("TextLabel")
									bu.Size = _un(1, -40, 0, 32)
									bu.Position = _un(0, 20, 0.42, 0)
									bu.BackgroundTransparency = 1
									bu.Font = Enum.Font.RobotoMono
									bu.TextSize = 20
									bu.TextColor3 = _cr(220, 232, 250)
									bu.Text = "KATALYST — THE VEIL AFK POWER SAVER"
									bu.Parent = bg
									local bw = _iw("TextLabel")
									bw.Size = _un(1, -40, 0, 56)
									bw.Position = _un(0, 20, 0.49, 0)
									bw.BackgroundTransparency = 1
									bw.Font = Enum.Font.RobotoMono
									bw.TextSize = 14
									bw.TextColor3 = _cr(150, 175, 205)
									bw.Text = "Loading telemetry..."
									bw.Parent = bg
									M4.AfkOverlay.gui = sg
									M4.AfkOverlay.frame = bg
									M4.AfkOverlay.title = bu
									M4.AfkOverlay.stats = bw
								end
								M4.AfkOverlay.gui.Enabled = _T
							elseif M4.AfkOverlay.gui then
								_pc(M4.AfkOverlay.gui.Destroy, M4.AfkOverlay.gui)
								M4.AfkOverlay.gui = nil
								M4.AfkOverlay.frame = nil
								M4.AfkOverlay.title = nil
								M4.AfkOverlay.stats = nil
							end
						end
						function bi.applyFpsCap()
							local bs = be.resolveExecGlobal("setfpscap")
							if type(bs) ~= "function" then
								return
							end
							if not M4.FpsState.focused and be.getFlag("BgFpsCapEnabled", _F) then
								local bt = _mc(_tn(be.getFlag("BgFpsCap", 15)) or 15, 5, 240)
								_pc(bs, bt)
							elseif be.getFlag("FpsCapEnabled", _F) then
								local bt = _mc(_tn(be.getFlag("FpsCap", 60)) or 60, 15, 999)
								_pc(bs, bt)
							else
								_pc(bs, 999)
							end
						end
						function bi.applyPotatoGraphics(bs)
							local ws = be.getWorkspace()
							if not ws then
								return
							end
							local bt = be.safeFindFirstChildOfClass(ws, "Terrain")
							if bt then
								if bs then
									if M4.SavedTerrain.WaveSize == nil then
										_pc(function()
											M4.SavedTerrain.WaveSize = bt.WaterWaveSize
											M4.SavedTerrain.WaveSpeed = bt.WaterWaveSpeed
											M4.SavedTerrain.Reflectance = bt.WaterReflectance
											M4.SavedTerrain.Transparency = bt.WaterTransparency
										end)
									end
									_pc(function()
										bt.WaterWaveSize = 0
										bt.WaterWaveSpeed = 0
										bt.WaterReflectance = 0
										bt.WaterTransparency = 0
									end)
								elseif M4.SavedTerrain.WaveSize ~= nil then
									_pc(function()
										bt.WaterWaveSize = M4.SavedTerrain.WaveSize
										bt.WaterWaveSpeed = M4.SavedTerrain.WaveSpeed
										bt.WaterReflectance = M4.SavedTerrain.Reflectance
										bt.WaterTransparency = M4.SavedTerrain.Transparency
									end)
									table.clear(M4.SavedTerrain)
								end
							end
							local bu = be.safeGetDescendants(ws)
							local bw = _mn(#bu, 2500)
							for i = 1, bw do
								local bx = bu[i]
								if bx and bx:IsA("BasePart") then
									if bs then
										if M4.SavedMeshFidelity[bx] == nil then
											M4.SavedMeshFidelity[bx] = bx.Material
										end
										_pc(function()
											bx.CastShadow = _F
											bx.Material = Enum.Material.SmoothPlastic
										end)
									elseif M4.SavedMeshFidelity[bx] ~= nil then
										local by = M4.SavedMeshFidelity[bx]
										_pc(function()
											bx.Material = by
											bx.CastShadow = _T
										end)
										M4.SavedMeshFidelity[bx] = nil
									end
								end
							end
						end
						function bi.applyStripEffects(bs)
							local ws = be.getWorkspace()
							if not ws then
								return
							end
							local bt = {
								be.safeFindFirstChild(ws, "Effects", _F),
								be.safeFindFirstChild(ws, "Visuals", _F),
								be.safeFindFirstChild(ws, "Particles", _F),
							}
							for _, bu in _ip(bt) do
								if bu then
									for _, bw in _ip(be.safeGetDescendants(bu)) do
										if
											bw:IsA("ParticleEmitter")
											or bw:IsA("Trail")
											or bw:IsA("Beam")
											or bw:IsA("Smoke")
											or bw:IsA("Fire")
										then
											if bs then
												if M4.SavedEffects[bw] == nil then
													M4.SavedEffects[bw] = bw.Enabled
												end
												_pc(function()
													bw.Enabled = _F
												end)
											elseif M4.SavedEffects[bw] ~= nil then
												local bx = M4.SavedEffects[bw]
												_pc(function()
													bw.Enabled = bx
												end)
												M4.SavedEffects[bw] = nil
											end
										end
									end
								end
							end
						end
						function bi.stepHidePlayers()
							if S.Unloaded or not bq then
								return
							end
							local bs = be.getFlag("HidePlayers", _F)
							if not bs then
								for bt, bu in _pr(M4.HiddenParts) do
									if bt and bt.Parent then
										_pc(function()
											bt.LocalTransparencyModifier = bu
										end)
									end
									M4.HiddenParts[bt] = nil
								end
								return
							end
							for _, bt in _ip(bq:GetPlayers()) do
								if bt ~= br then
									local bu = be.getCharacter(bt)
									if bu then
										for _, d in _ip(be.safeGetDescendants(bu)) do
											if d:IsA("BasePart") or d:IsA("Decal") then
												if M4.HiddenParts[d] == nil then
													M4.HiddenParts[d] = d.LocalTransparencyModifier
												end
												_pc(function()
													d.LocalTransparencyModifier = 1
												end)
											end
										end
									end
								end
							end
						end
						function bi.stepStreamerMode()
							if S.Unloaded then
								return
							end
							local bs = be.getFlag("StreamerMode", _F)
							if not bs then
								if next(M4.StreamerOriginalNames) ~= nil then
									table.clear(M4.StreamerOriginalNames)
								end
								return
							end
							local pg = be.getPlayerGui(nil)
							if pg and br then
								local bt = be.safeGetDescendants(pg)
								local bu = _mn(#bt, 800)
								for i = 1, bu do
									local bw = bt[i]
									if bw and (bw:IsA("TextLabel") or bw:IsA("TextButton")) then
										local bx = _ts(bw.Text or "")
										if #bx > 0 and bx:find(br.Name, 1, _T) then
											bw.Text = bx:gsub(br.Name, "VeilRunner")
										end
									end
								end
							end
						end
						function bi.stepFpsAndHud()
							M4.FpsState.frames += 1
							local bs = be.now()
							local bt = bs - M4.FpsState.lastSample
							if bt >= 0.5 then
								M4.FpsState.fps = _mx(1, _mf(M4.FpsState.frames / bt + 0.5))
								M4.FpsState.frames = 0
								M4.FpsState.lastSample = bs
							end
						end
						function bi.updatePerfReadouts()
							local bs = be.getLocalMemoryMb()
							local bt = M4.FpsState.fps
							local bu = be.formatDuration(be.now() - M4.StartClock)
							local bw = _sf("FPS: %d | Mem: %d MB | Uptime: %s", bt, bs, bu)
							if M4.Labels.PerfReadout and type(M4.Labels.PerfReadout.SetText) == "function" then
								M4.Labels.PerfReadout:SetText(bw)
							end
							if M4.AfkOverlay.stats and M4.AfkOverlay.gui and M4.AfkOverlay.gui.Enabled then
								local bx = bq and #bq:GetPlayers() or 1
								M4.AfkOverlay.stats.Text =
									_sf("%s\nPlayers: %d | PlaceId: %s", bw, bx, _ts(game.PlaceId or 0))
							end
							if be.getFlag("FpsHud", _F) then
								local bx = be.getGuiParent()
								if bx then
									if not M4.FpsState.hudGui or not M4.FpsState.hudGui.Parent then
										local sg = _iw("ScreenGui")
										sg.Name = "KatalystHub_Veil_FpsHud"
										sg.IgnoreGuiInset = _T
										sg.ResetOnSpawn = _F
										sg.DisplayOrder = 9995
										sg.Parent = bx
										local by = _iw("TextLabel")
										by.Position = _un(0, 14, 0, 10)
										by.Size = _uo(300, 24)
										by.BackgroundColor3 = _cr(14, 16, 22)
										by.BackgroundTransparency = 0.25
										by.BorderSizePixel = 0
										by.Font = Enum.Font.RobotoMono
										by.TextSize = 13
										by.TextColor3 = _cr(165, 225, 255)
										by.Parent = sg
										M4.FpsState.hudGui = sg
										M4.FpsState.hudLabel = by
									end
									if M4.FpsState.hudLabel then
										M4.FpsState.hudLabel.Text = " " .. bw
									end
								end
							elseif M4.FpsState.hudGui then
								_pc(M4.FpsState.hudGui.Destroy, M4.FpsState.hudGui)
								M4.FpsState.hudGui = nil
								M4.FpsState.hudLabel = nil
							end
						end
					end
					do
						local bm = a6.Players or be.getServiceSafe("Players")
						local bn = a6.VirtualUser or be.getServiceSafe("VirtualUser")
						local bo = a6.LocalPlayer or (bm and bm.LocalPlayer)
						local bq = {
							"owner",
							"co-owner",
							"developer",
							"dev",
							"head admin",
							"admin",
							"moderator",
							"mod",
							"staff",
							"trial",
							"helper",
							"qa",
						}
						function bj.setAntiKickEnabled(br)
							a_.AntiKick = br == _T
							if not a_.AntiKick or M4.AntiKickHooked then
								return
							end
							local bs = be.resolveExecGlobal("hookmetamethod")
							local bt = be.resolveExecGlobal("newcclosure")
							local bu = be.resolveExecGlobal("getnamecallmethod")
							if type(bs) ~= "function" then
								be.notify("Anti-Kick", "Executor does not support hookmetamethod", 3, "Warning")
								return
							end
							M4.AntiKickHooked = _T
							local bw = type(bt) == "function" and bt or function(fn)
								return fn
							end
							local bx, by = _pc(
								bs,
								game,
								"__namecall",
								bw(function(self, ...)
									if a_.AntiKick and not S.Unloaded and self == bo and type(bu) == "function" then
										local m = _ts(bu()):lower()
										if m == "kick" then
											be.notify("Anti-Kick", "Blocked client-side Kick call", 3, "Info")
											return nil
										end
									end
									if M4.OrigNamecall then
										return M4.OrigNamecall(self, ...)
									end
									return nil
								end)
							)
							if bx and type(by) == "function" then
								M4.OrigNamecall = by
							else
								M4.AntiKickHooked = _F
								be.notify("Anti-Kick", "Failed installing __namecall guard", 3, "Warning")
							end
						end
						function bj.isStaffPlayer(br)
							if not br or br == bo then
								return _F, nil
							end
							local bs = _tn(game.CreatorId) or 0
							if game.CreatorType == Enum.CreatorType.Group and bs > 0 then
								if type(br.GetRankInGroup) == "function" then
									local bt, bu = _pc(br.GetRankInGroup, br, bs)
									if bt and _tn(bu) and _tn(bu) >= 100 then
										return _T, "GroupRank:" .. _ts(bu)
									end
								end
								if type(br.GetRoleInGroup) == "function" then
									local bt, bu = _pc(br.GetRoleInGroup, br, bs)
									if bt and type(bu) == "string" and #bu > 0 then
										local bw = bu:lower()
										for _, kw in _ip(bq) do
											if bw:find(kw, 1, _T) then
												return _T, "Role:" .. bu
											end
										end
									end
								end
							elseif bs > 0 and br.UserId == bs then
								return _T, "GameOwner"
							end
							if be.getFlag("StaffObserve", _F) then
								local bt = be.getCharacter(br)
								if br.Character and not bt then
									return _T, "ObserveState"
								end
							end
							return _F, nil
						end
						function bj.isLegacyPlayer(br)
							if not br or br == bo then
								return _F
							end
							if be.safeGetAttribute(br, "Legacy") == _T then
								return _T
							end
							local bs = be.getCharacter(br)
							if bs and be.safeGetAttribute(bs, "Legacy") == _T then
								return _T
							end
							if be.safeFindFirstChild(br, "Legacy", _F) ~= nil then
								return _T
							end
							return _F
						end
						function bj.scanPlayer(br, bs)
							if not br or br == bo then
								return _F
							end
							local bt = br.UserId or br.Name
							local bu, bw = bj.isStaffPlayer(br)
							if bu then
								if not M4.StaffAlerted[bt] or bs then
									M4.StaffAlerted[bt] = _T
									local bx = _sf("Staff detected: %s (%s)", br.Name, _ts(bw))
									if be.getFlag("StaffWatchdog", _F) or bs then
										be.notify("Staff Watchdog", bx, 6, "Warning")
									end
									if be.getFlag("WebhookOnStaff", _F) then
										bl.sendEvent("Staff Detected", bx, 15158332, "staff")
									end
									if be.getFlag("StaffAutoHop", _F) then
										_tks(function()
											bk.hopExtended("Staff detected: " .. br.Name)
										end)
									elseif be.getFlag("StaffAutoLeave", _F) and bo and type(bo.Kick) == "function" then
										bo:Kick("Katalyst: Staff joined (" .. br.Name .. ")")
									end
								end
								return _T
							end
							if be.getFlag("LegacyAlert", _F) and bj.isLegacyPlayer(br) then
								if not M4.LegacyAlerted[bt] or bs then
									M4.LegacyAlerted[bt] = _T
									be.notify("Legacy", "A Legacy player is in your game: " .. br.Name, 6, "Info")
								end
							end
							if be.getFlag("StaffFriends", _F) and bf.isFriend(br) then
								if not M4.StaffAlerted["fr:" .. _ts(bt)] then
									M4.StaffAlerted["fr:" .. _ts(bt)] = _T
									be.notify("Watchdog", "Friend in server: " .. br.Name, 4, "Info")
								end
							end
							return _F
						end
						function bj.scanAllPlayers(br)
							if S.Unloaded or not bm then
								return 0
							end
							local bs = 0
							for _, bt in _ip(bm:GetPlayers()) do
								if bt ~= bo then
									if bj.scanPlayer(bt, br) then
										bs += 1
									end
								end
							end
							if br and bs == 0 then
								be.notify("Staff Watchdog", "No staff detected in current server", 3, "Success")
							end
							return bs
						end
						function bj.stepAutoSpawn()
							if S.Unloaded or not be.getFlag("AutoSpawn", _F) then
								return
							end
							local br = be.now()
							if br - M4.AutoSpawnState.lastAttempt < 2.0 then
								return
							end
							local bs = be.getCharacter(nil)
							local bt = be.getHumanoid(bs)
							if bs and bt and bt.Health > 0 then
								M4.AutoSpawnState.attempts = 0
								return
							end
							M4.AutoSpawnState.lastAttempt = br
							M4.AutoSpawnState.attempts += 1
							local bu = be.trim(_ts(be.getFlag("RFAutoSlot", "1")))
							if #bu == 0 then
								bu = "1"
							end
							local bw = be.findRemoteSafe("SpawnEvent")
								or be.findRemoteSafe("Spawn")
								or be.findRemoteSafe("PlayEvent")
							if bw and bw:IsA("RemoteEvent") then
								_pc(bw.FireServer, bw, bu)
								return
							end
							local pg = be.getPlayerGui(nil)
							if pg then
								for _, bx in _ip(be.safeGetDescendants(pg)) do
									if bx:IsA("TextButton") and bx.Visible then
										local by = _ts(bx.Text or ""):lower()
										if by == "play" or by == "spawn" or by:find("spawn", 1, _T) then
											local bz = be.resolveExecGlobal("firesignal")
											if type(bz) == "function" and bx.MouseButton1Click then
												_pc(bz, bx.MouseButton1Click)
												return
											end
										end
									end
								end
							end
							if M4.AutoSpawnState.attempts == 1 then
								be.notifyMissingRemoteOnce("SpawnEvent", "Auto Spawn")
							end
						end
						function bj.isInDanger()
							if not bo then
								return _F, nil
							end
							if be.safeGetAttribute(bo, "InCombat") == _T or be.safeGetAttribute(bo, "Danger") == _T then
								return _T, "Attribute"
							end
							local br = be.getCharacter(nil)
							if
								br and (
									be.safeGetAttribute(br, "InCombat") == _T
									or be.safeGetAttribute(br, "Danger") == _T
								)
							then
								return _T, "CharacterAttribute"
							end
							local ws = be.getWorkspace()
							if ws then
								local bs = be.safeFindFirstChild(ws, "CombatTags", _F)
								if bs then
									local bt = be.safeFindFirstChild(bs, bo.Name, _F)
									if bt and #be.safeGetChildren(bt) > 0 then
										return _T, "CombatTags"
									end
								end
							end
							return _F, nil
						end
						function bj.stepDangerWatchdog()
							if S.Unloaded or not be.getFlag("DangerWatchdog", _F) then
								M4.DangerAlerted = _F
								return
							end
							local br, bs = bj.isInDanger()
							if br then
								if not M4.DangerAlerted then
									M4.DangerAlerted = _T
									_tin(M4.DangerTimestamps, be.now())
									be.notify(
										"Danger Watchdog",
										"Combat/Danger state active (" .. _ts(bs) .. ")",
										4,
										"Warning"
									)
									if
										be.getFlag("DangerRetreat", _F)
										and a_.SavedSpot
										and type(a6.tpToCFrame) == "function"
									then
										_pc(a6.tpToCFrame, a_.SavedSpot, _F)
									end
									if be.getFlag("DangerAutoHop", _F) then
										_tks(function()
											bk.hopExtended("Danger watchdog triggered")
										end)
									end
								end
							else
								M4.DangerAlerted = _F
							end
						end
						function bj.stepAntiFling()
							if S.Unloaded or not be.getFlag("AntiFling", _F) then
								return
							end
							local br = be.getCharacter(nil)
							if not br then
								return
							end
							for _, bs in _ip(be.safeGetChildren(br)) do
								if bs:IsA("BasePart") then
									_pc(function()
										if bs.AssemblyLinearVelocity and bs.AssemblyLinearVelocity.Magnitude > 260 then
											bs.AssemblyLinearVelocity = _V3.zero
										end
									end)
									_pc(function()
										local bt = bs.AssemblyAngularVelocity
										if bt ~= nil and bt.Magnitude > 60 then
											bs.AssemblyAngularVelocity = _V3.zero
										end
									end)
								end
							end
						end
						function bj.stepSpinChar(dt)
							if S.Unloaded or not be.getFlag("SpinChar", _F) then
								return
							end
							local br = be.getRoot(nil)
							if not br then
								return
							end
							local bs = _tn(be.getFlag("SpinSpeed", 30)) or 30
							M4.SpinAngle = (M4.SpinAngle + _mr(bs * 12) * (_tn(dt) or 0.016)) % (math.pi * 2)
							_pc(function()
								br.CFrame = _cf(br.Position) * _ca(0, M4.SpinAngle, 0)
							end)
						end
						function bj.updateChatHud()
							if not be.getFlag("ChatHudEnabled", _F) then
								if M4.ChatHud.gui then
									_pc(M4.ChatHud.gui.Destroy, M4.ChatHud.gui)
									M4.ChatHud.gui = nil
									M4.ChatHud.frame = nil
									M4.ChatHud.label = nil
								end
								return
							end
							local br = be.getGuiParent()
							if not br then
								return
							end
							if not M4.ChatHud.gui or not M4.ChatHud.gui.Parent then
								local sg = _iw("ScreenGui")
								sg.Name = "KatalystHub_Veil_ChatLog"
								sg.IgnoreGuiInset = _T
								sg.ResetOnSpawn = _F
								sg.DisplayOrder = 9980
								sg.Parent = br
								local bs = _iw("Frame")
								bs.Position = _un(0, 14, 1, -170)
								bs.Size = _uo(390, 150)
								bs.BackgroundColor3 = _cr(12, 14, 18)
								bs.BackgroundTransparency = 0.25
								bs.BorderSizePixel = 0
								bs.Parent = sg
								local bt = _iw("TextLabel")
								bt.Position = _uo(8, 6)
								bt.Size = _un(1, -16, 1, -12)
								bt.BackgroundTransparency = 1
								bt.Font = Enum.Font.RobotoMono
								bt.TextSize = 12
								bt.TextXAlignment = Enum.TextXAlignment.Left
								bt.TextYAlignment = Enum.TextYAlignment.Top
								bt.TextWrapped = _T
								bt.TextColor3 = _cr(230, 238, 248)
								bt.Text = "[Chat Logger] Waiting for messages..."
								bt.Parent = bs
								M4.ChatHud.gui = sg
								M4.ChatHud.frame = bs
								M4.ChatHud.label = bt
							end
							if M4.ChatHud.label then
								local bs = {}
								local bt = _mx(1, #M4.ChatLog - 7)
								for i = bt, #M4.ChatLog do
									_tin(bs, M4.ChatLog[i])
								end
								M4.ChatHud.label.Text = (#bs > 0) and _tcc(bs, "\n")
									or "[Chat Logger] Waiting for messages..."
							end
						end
						function bj.hookPlayerChat(br)
							if not br or not br.Chatted or type(br.Chatted.Connect) ~= "function" then
								return
							end
							local bs = "Chat_" .. _ts(br.UserId or br.Name)
							if M4.Conns[bs] then
								return
							end
							local bt, bu = _pc(function()
								return br.Chatted:Connect(function(bw)
									if S.Unloaded or not be.getFlag("ChatLogger", _F) then
										return
									end
									local bx = _ts(bw or "")
									if #bx == 0 then
										return
									end
									local by = _sf("[%s]: %s", _ts(br.Name), bx)
									_tin(M4.ChatLog, by)
									while #M4.ChatLog > 60 do
										_trm(M4.ChatLog, 1)
									end
									bj.updateChatHud()
									if be.getFlag("WebhookOnChat", _F) then
										bl.sendEvent("Chat Logger", by, 7506394, "chat")
									end
								end)
							end)
							if bt and bu then
								be.trackConn(bs, bu)
							end
						end
						function bj.bindAllChatHooks()
							if not bm then
								return
							end
							for _, br in _ip(bm:GetPlayers()) do
								bj.hookPlayerChat(br)
							end
						end
						function bj.stepIdleKeepAlive()
							if S.Unloaded or not be.getFlag("IdleKeepAlive", _F) then
								return
							end
							local br = _mx(30, _tn(be.getFlag("IdleInterval", 240)) or 240)
							local bs = be.now()
							if bs - M4.IdleState.lastPulse >= br then
								M4.IdleState.lastPulse = bs
								if bn then
									_pc(function()
										bn:CaptureController()
										bn:ClickButton2(_v2(0, 0))
									end)
								end
							end
						end
						function bj.stepTeleportWatchdog()
							if S.Unloaded or not be.getFlag("TeleportWatchdog", _T) then
								return
							end
							if M4.TeleportWatch.active and (be.now() - M4.TeleportWatch.startedAt > 45) then
								M4.TeleportWatch.active = _F
								M4.TeleportWatch.startedAt = 0
								be.notify(
									"Teleport Watchdog",
									"Teleport timed out after 45s; cleared pending lock",
									4,
									"Warning"
								)
							end
						end
					end
					do
						local bm = a6.Players or be.getServiceSafe("Players")
						local bn = a6.TeleportService or be.getServiceSafe("TeleportService")
						local bo = be.getServiceSafe("GuiService")
						local bq = a6.LocalPlayer or (bm and bm.LocalPlayer)
						local br = "KatalystHub/The_Veil/webhooks.json"
						local bs = "KatalystHub/The_Veil/recent_servers.json"
						local bt = "KatalystHub/The_Veil/rejoin_spot.json"
						function bl.resolveRequestFn()
							local bu = be.resolveExecGlobal("syn")
							if type(bu) == "table" and type(bu.request) == "function" then
								return bu.request
							end
							local bw = be.resolveExecGlobal("http")
							if type(bw) == "table" and type(bw.request) == "function" then
								return bw.request
							end
							local bx = be.resolveExecGlobal("fluxus")
							if type(bx) == "table" and type(bx.request) == "function" then
								return bx.request
							end
							local by = be.resolveExecGlobal("http_request") or be.resolveExecGlobal("request")
							if type(by) == "function" then
								return by
							end
							return nil
						end
						function bl.getEffectiveUrl()
							local bu = be.trim(_ts(be.getFlag("WebhookUrl", "")))
							if #bu > 0 then
								return bu
							end
							return be.trim(_ts(be.getFlag("BossRewardWebhook", "")))
						end
						function bl.validateUrl(bu)
							local bw = be.trim(_ts(bu or ""))
							if #bw == 0 then
								return nil, "Put your webhook link in first"
							end
							if bw:find("^https://[%w%.]*discord[%w]*%.com/api/webhooks/") or bw:find("^https?://") then
								return bw, nil
							end
							return nil, "That doesn't look like a valid webhook URL"
						end
						function bl.canSend(bu)
							local bw = be.now()
							local bx = M4.WebhookBucket
							while #bx.timestamps > 0 and (bw - bx.timestamps[1] > 60) do
								_trm(bx.timestamps, 1)
							end
							if #bx.timestamps >= bx.perMinute then
								return _F, "Rate limited (10/min)"
							end
							if bu and bx.cooldowns[bu] and (bw - bx.cooldowns[bu] < 8) then
								return _F, "Category cooldown"
							end
							return _T, nil
						end
						function bl.saveConfig()
							local bu = bl.getEffectiveUrl()
							if #bu > 0 then
								be.vfsWrite(
									br,
									be.jsonEncode({
										url = bu,
										bossUrl = be.trim(_ts(be.getFlag("BossRewardWebhook", ""))),
										enabled = be.getFlag("WebhookEnabled", _F),
										hide = be.getFlag("WebhookHideIdentity", _F),
										ping = be.getFlag("WebhookPingEveryone", _F),
									})
								)
							end
						end
						function bl.loadConfig()
							local bu = be.vfsRead(br)
							if not bu then
								return
							end
							local bw = be.jsonDecode(bu)
							if type(bw) ~= "table" then
								return
							end
							if
								type(bw.url) == "string"
								and #bw.url > 0
								and be.trim(_ts(be.getFlag("WebhookUrl", ""))) == ""
							then
								be.setControlValueGuarded("WebhookUrl", bw.url)
							end
							if
								type(bw.bossUrl) == "string"
								and #bw.bossUrl > 0
								and be.trim(_ts(be.getFlag("BossRewardWebhook", ""))) == ""
							then
								be.setControlValueGuarded("BossRewardWebhook", bw.bossUrl)
							end
						end
						function bl.sendEvent(bu, bw, bx, by)
							if not be.getFlag("WebhookEnabled", _F) and by ~= "test" and by ~= "boss" then
								return _F, "Webhook disabled"
							end
							local bz = (by == "boss" and be.trim(_ts(be.getFlag("BossRewardWebhook", ""))) ~= "")
									and be.getFlag("BossRewardWebhook", "")
								or bl.getEffectiveUrl()
							local bA, bB = bl.validateUrl(bz)
							if not bA then
								return _F, bB
							end
							local bC = bl.resolveRequestFn()
							if type(bC) ~= "function" then
								return _F, "Executor cannot send web requests"
							end
							if by ~= "test" then
								local bD, bE = bl.canSend(by)
								if not bD then
									return _F, bE
								end
							end
							local bD = be.now()
							_tin(M4.WebhookBucket.timestamps, bD)
							if by then
								M4.WebhookBucket.cooldowns[by] = bD
							end
							local bE = be.getFlag("WebhookHideIdentity", _F)
							local bF = bE and "Hidden Runner" or (bq and bq.Name or "Player")
							local bG = bE and "hidden-job" or _ts(game.JobId or "")
							local bH = be.jsonEncode({
								content = be.getFlag("WebhookPingEveryone", _F) and "@everyone" or nil,
								embeds = {
									{
										title = "[Katalyst - The Veil] " .. _ts(bu or "Event"),
										description = _sf(
											"**%s**\n%s\n\n`PlaceId: %s | JobId: %s`",
											bF,
											_ts(bw or ""),
											_ts(game.PlaceId or 0),
											bG
										),
										color = _tn(bx) or 14423100,
									},
								},
							})
							local bI = _pc(
								bC,
								{ Url = bA, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bH }
							)
							return bI, bI and "Sent" or "Request error"
						end
						function bk.loadRecentServers()
							local bu = be.vfsRead(bs)
							local bw = bu and be.jsonDecode(bu)
							if type(bw) == "table" then
								M4.RecentServers = bw
							else
								M4.RecentServers = {}
							end
						end
						function bk.recordCurrentServer()
							local bu = _ts(game.JobId or "")
							local bw = _tn(game.PlaceId) or 0
							if #bu == 0 or bw == 0 then
								return
							end
							for i = #M4.RecentServers, 1, -1 do
								if type(M4.RecentServers[i]) == "table" and M4.RecentServers[i].id == bu then
									_trm(M4.RecentServers, i)
								end
							end
							_tin(
								M4.RecentServers,
								1,
								{ id = bu, placeId = bw, players = bm and #bm:GetPlayers() or 1, seenAt = be.unixTime() }
							)
							while #M4.RecentServers > 40 do
								_trm(M4.RecentServers)
							end
							be.vfsWrite(bs, be.jsonEncode(M4.RecentServers))
						end
						function bk.getRecentDropdownValues()
							local bu = {}
							table.clear(M4.RecentLabelMap)
							for _, bw in _ip(M4.RecentServers) do
								if type(bw) == "table" and type(bw.id) == "string" and #bw.id > 0 then
									local bx = bw.id:sub(1, 8)
									local by = _sf("%s... (%d plrs)", bx, _tn(bw.players) or 0)
									_tin(bu, by)
									M4.RecentLabelMap[by] = bw
								end
							end
							if #bu == 0 then
								_tin(bu, "No recent servers")
							end
							return bu
						end
						function bk.fetchPublicServers(bu)
							local bw = _tn(game.PlaceId) or 0
							local bx = (bu == "Fullest" or bu == "Largest") and "Desc" or "Asc"
							local by = {}
							local bz = nil
							if type(a6.fetchPublicServers) == "function" then
								local bA, bB = _pc(a6.fetchPublicServers, bx)
								if bA and type(bB) == "table" then
									bz = bB
								end
							end
							if not bz then
								local bA = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
									bw,
									bx
								)
								local bB, bC = _pc(game.HttpGet, game, bA)
								if bB and type(bC) == "string" and #bC > 0 then
									local bD = be.jsonDecode(bC)
									if type(bD) == "table" and type(bD.data) == "table" then
										bz = bD.data
									end
								end
							end
							local bA = _tn(be.getFlag("HopMinPlayers", 0)) or 0
							local bB = _tn(be.getFlag("HopMaxPlayers", 30)) or 30
							for _, bC in _ip(bz or {}) do
								if type(bC) == "table" and type(bC.id) == "string" and bC.id ~= game.JobId then
									local bD = _tn(bC.playing) or 0
									local bE = _tn(bC.maxPlayers) or 30
									if bD < bE and bD >= bA and bD <= bB then
										_tin(
											by,
											{
												id = bC.id,
												playing = bD,
												maxPlayers = bE,
												ping = _tn(bC.ping) or 999,
												fps = _tn(bC.fps) or 60,
											}
										)
									end
								end
							end
							if bu == "Lowest Ping" or bu == "Best Ping" then
								table.sort(by, function(a, b)
									return a.ping < b.ping
								end)
							elseif bu == "Fullest" or bu == "Largest" then
								table.sort(by, function(a, b)
									return a.playing > b.playing
								end)
							elseif bu == "Smallest" then
								table.sort(by, function(a, b)
									return a.playing < b.playing
								end)
							end
							M4.ServerEntries = by
							return by
						end
						function bk.getPublicDropdownValues(bu)
							local bw = bk.fetchPublicServers(bu)
							local bx = {}
							table.clear(M4.ServerLabelMap)
							for by, bz in _ip(bw) do
								local bA = _sf(
									"#%d  %d/%d players  %dms | %s",
									by,
									bz.playing,
									bz.maxPlayers,
									bz.ping,
									bz.id:sub(1, 8)
								)
								_tin(bx, bA)
								M4.ServerLabelMap[bA] = bz.id
							end
							if #bx == 0 then
								_tin(bx, "No other servers")
							end
							return bx
						end
						function bk.saveCurrentSpotForRejoin()
							local bu = be.getRoot(nil)
							if not bu then
								return _F
							end
							local p = bu.Position
							be.vfsWrite(
								bt,
								be.jsonEncode({ placeId = _tn(game.PlaceId) or 0, x = p.X, y = p.Y, z = p.Z, savedAt = be.unixTime() })
							)
							return _T
						end
						function bk.restoreSavedSpotIfPresent()
							local bu = be.vfsRead(bt)
							if not bu then
								return _F
							end
							local bw = be.jsonDecode(bu)
							if type(bw) ~= "table" or _tn(bw.placeId) ~= _tn(game.PlaceId) then
								return _F
							end
							if be.unixTime() - (_tn(bw.savedAt) or 0) > 300 then
								return _F
							end
							local bx = be.getRoot(nil)
							if bx and _tn(bw.x) and _tn(bw.y) and _tn(bw.z) then
								bx.CFrame = _cf(_vn(_tn(bw.x), _tn(bw.y) + 2, _tn(bw.z)))
								be.vfsWrite(bt, "{}")
								return _T
							end
							return _F
						end
						function bk.hopExtended(bu)
							if M4.TeleportWatch.active and (be.now() - M4.TeleportWatch.startedAt < 10) then
								return _F
							end
							local bw = be.getFlag("ServerBrowserOrder", be.getFlag("HopTo", "Smallest"))
							local bx = bk.fetchPublicServers(bw)
							if #bx == 0 then
								be.notify("Server Hop", "No other servers matched filter", 4, "Warning")
								return _F
							end
							local by = {}
							for i = 1, _mn(#M4.RecentServers, 5) do
								local r = M4.RecentServers[i]
								if type(r) == "table" and r.id then
									by[r.id] = _T
								end
							end
							local bz = nil
							if bw == "Random" then
								local bA = {}
								for _, bB in _ip(bx) do
									if not by[bB.id] then
										_tin(bA, bB)
									end
								end
								local bB = #bA > 0 and bA or bx
								bz = bB[math.random(1, #bB)]
							else
								for _, bA in _ip(bx) do
									if not by[bA.id] then
										bz = bA
										break
									end
								end
								bz = bz or bx[1]
							end
							if be.getFlag("WebhookOnHop", _F) then
								bl.sendEvent(
									"Server Hop",
									_sf(
										"Hopping to %s (%d/%d) — %s",
										bz.id,
										bz.playing,
										bz.maxPlayers,
										_ts(bu or "manual")
									),
									3447003,
									"hop"
								)
							end
							M4.TeleportWatch.active = _T
							M4.TeleportWatch.startedAt = be.now()
							if bn and bq then
								local ok = _pc(bn.TeleportToPlaceInstance, bn, game.PlaceId, bz.id, bq)
								if not ok then
									M4.TeleportWatch.active = _F
									be.notify("Server Hop", "Teleport failed; try again", 3, "Error")
									return _F
								end
								return _T
							end
							return _F
						end
						function bk.rejoinSameSpot()
							bk.saveCurrentSpotForRejoin()
							M4.TeleportWatch.active = _T
							M4.TeleportWatch.startedAt = be.now()
							if bn and bq then
								local ok = _pc(bn.TeleportToPlaceInstance, bn, game.PlaceId, game.JobId, bq)
								if not ok then
									M4.TeleportWatch.active = _F
									be.notify("Rejoin", "Could not rejoin current instance", 3, "Error")
									return _F
								end
								return _T
							end
							return _F
						end
						function bk.joinByJobOrLink(bu)
							local bw = be.trim(_ts(bu or be.getFlag("JoinJobId", "")))
							if #bw == 0 then
								be.notify("Server Join", "Paste a JobId or Roblox server link first", 3, "Warning")
								return _F
							end
							local bx = bw:match("placeId=(%d+)") or bw:match("games/(%d+)/")
							local by = bw:match("gameInstanceId=([%w%-]+)")
								or bw:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
								or bw
							local bz = _tn(bx) or _tn(game.PlaceId) or 0
							if not bn or not bq then
								return _F
							end
							M4.TeleportWatch.active = _T
							M4.TeleportWatch.startedAt = be.now()
							local ok = _pc(bn.TeleportToPlaceInstance, bn, bz, by, bq)
							if not ok then
								M4.TeleportWatch.active = _F
								be.notify("Server Join", "Invalid or expired server ID", 3, "Error")
								return _F
							end
							return _T
						end
						function bk.setHopTimerEnabled(bu, bw)
							M4.HopTimerState.active = bu == _T
							M4.HopTimerState.minutes =
								_mc(_tn(bw) or _tn(be.getFlag("HopTimerMinutes", 20)) or 20, 1, 180)
							if M4.HopTimerState.active then
								M4.HopTimerState.startedAt = be.now()
							elseif M4.Labels.HopTimer and type(M4.Labels.HopTimer.SetText) == "function" then
								M4.Labels.HopTimer:SetText("Hop Timer: Off")
							end
						end
						function bk.stepHopTimer()
							if S.Unloaded or not M4.HopTimerState.active then
								return
							end
							local bu = M4.HopTimerState.minutes * 60
							local bw = be.now() - M4.HopTimerState.startedAt
							local bx = _mx(0, bu - bw)
							if M4.Labels.HopTimer and type(M4.Labels.HopTimer.SetText) == "function" then
								M4.Labels.HopTimer:SetText("Hop Timer: " .. be.formatDuration(bx) .. " remaining")
							end
							if bx <= 0 then
								M4.HopTimerState.startedAt = be.now()
								_tks(function()
									bk.hopExtended("Hop timer elapsed")
								end)
							end
						end
						function bk.updateServerStatusLabel()
							local bu = bm and #bm:GetPlayers() or 1
							local bw = bm and _tn(bm.MaxPlayers) or 30
							local bx = _ts(game.JobId or ""):sub(1, 12)
							local by = _sf("Server: %d/%d Players | Job: %s", bu, bw, #bx > 0 and bx or "local")
							if M4.Labels.ServerStatus and type(M4.Labels.ServerStatus.SetText) == "function" then
								M4.Labels.ServerStatus:SetText(by)
							end
						end
						function bk.checkShutdownAndReconnect()
							if S.Unloaded or M4.AutoReconnectState.triggered then
								return
							end
							local ws = be.getWorkspace()
							local bu = be.safeGetAttribute(game, "ShuttingDown") == _T
								or (ws and be.safeGetAttribute(ws, "ShuttingDown") == _T)
							if bu and be.getFlag("ShutdownHop", _F) then
								M4.AutoReconnectState.triggered = _T
								be.notify("Shutdown Hop", "Server shutting down — hopping!", 4, "Warning")
								_tks(function()
									bk.hopExtended("Server shutting down")
								end)
							end
						end
						function bk.bindRecoverySignals()
							if M4.AutoReconnectState.hooked then
								return
							end
							M4.AutoReconnectState.hooked = _T
							if bo and bo.ErrorMessageChanged then
								be.trackConn(
									"ErrorReconnect",
									bo.ErrorMessageChanged:Connect(function(bu)
										if S.Unloaded or M4.AutoReconnectState.triggered then
											return
										end
										if type(bu) == "string" and #bu > 0 and be.getFlag("AutoReconnect", _F) then
											M4.AutoReconnectState.triggered = _T
											if be.getFlag("WebhookOnHop", _F) then
												bl.sendEvent(
													"Disconnect / Reconnect",
													"Rejoining after error: " .. bu,
													15158332,
													"reconnect"
												)
											end
											_tks(function()
												bk.hopExtended("Disconnect recovery")
											end)
										end
									end)
								)
							end
							if bn and bn.TeleportInitFailed then
								be.trackConn(
									"TeleportFailed",
									bn.TeleportInitFailed:Connect(function()
										M4.TeleportWatch.active = _F
										M4.TeleportWatch.startedAt = 0
										if not S.Unloaded and be.getFlag("AutoReconnect", _F) then
											be.notify(
												"Teleport Recovery",
												"Teleport failed; retrying server hop",
												3,
												"Warning"
											)
										end
									end)
								)
							end
						end
					end
					do
						local bm = a9.ESPTab or a6.ESPTab
						if bm and type(bm.AddGroupbox) == "function" then
							local bn = bm:AddGroupbox("ESP Targeting & Filters", "target")
							be.addToggleIfMissing(bn, "ShowLocalESP", {
								Text = "Show Local Player",
								Description = "Also draw ESP on your own character",
								Default = _F,
								Callback = function(v)
									a_.ShowLocalESP = v
								end,
							})
							be.addToggleIfMissing(bn, "ESPTargetOnly", {
								Text = "ESP Single Player",
								Description = "Only show ESP on the player you picked below",
								Default = _F,
								Callback = function(v)
									a_.ESPTargetOnly = v
								end,
							})
							be.addDropdownIfMissing(bn, "ESPTargetPlayer", {
								Text = "Target Player",
								Description = "Pick one player for Target ESP",
								Values = bi.getPlayerDropdownValues(),
								Default = "--",
								Callback = function(v)
									a_.ESPTargetPlayer = _ts(v or "")
								end,
							})
							bn:AddButton({
								Text = "Refresh Target Players",
								Description = "Refreshes the player list",
								Callback = function()
									local bo = be.getControlObject("ESPTargetPlayer")
									local bq = bi.getPlayerDropdownValues()
									if bo and type(bo.SetValues) == "function" then
										_pc(bo.SetValues, bo, bq)
									end
									be.notify("ESP", _sf("%d target player(s) available", _mx(0, #bq - 1)), 2.5, "Info")
								end,
							})
							be.addToggleIfMissing(bn, "ESPNearestOnly", {
								Text = "Nearest Player Only",
								Description = "Only show ESP on the closest player",
								Default = _F,
								Callback = function(v)
									a_.ESPNearestOnly = v
								end,
							})
							be.addColorPickerIfMissing(bn, "MobESPColor", {
								Text = "Mob ESP Color",
								Default = a_.MobESPColor or _cr(255, 95, 70),
								Callback = function(c)
									a_.MobESPColor = c
									bh.scanAll()
								end,
							})
							be.addColorPickerIfMissing(bn, "NpcESPColor", {
								Text = "NPC ESP Color",
								Default = a_.NpcESPColor or _cr(125, 255, 160),
								Callback = function(c)
									a_.NpcESPColor = c
									bh.scanAll()
								end,
							})
							be.addColorPickerIfMissing(bn, "ChestESPColor", {
								Text = "Chest ESP Color",
								Default = a_.ChestESPColor or _cr(255, 215, 70),
								Callback = function(c)
									a_.ChestESPColor = c
									bh.scanAll()
								end,
							})
							be.addColorPickerIfMissing(bn, "DropESPColor", {
								Text = "Drop ESP Color",
								Default = a_.DropESPColor or _cr(255, 170, 60),
								Callback = function(c)
									a_.DropESPColor = c
									bh.scanAll()
								end,
							})
							be.addColorPickerIfMissing(bn, "TrinketESPColor", {
								Text = "Trinket ESP Color",
								Default = a_.TrinketESPColor or _cr(160, 120, 255),
								Callback = function(c)
									a_.TrinketESPColor = c
									bh.scanAll()
								end,
							})
							be.addColorPickerIfMissing(bn, "CampfireESPColor", {
								Text = "Campfire ESP Color",
								Default = a_.CampfireESPColor or _cr(255, 130, 50),
								Callback = function(c)
									a_.CampfireESPColor = c
									bh.scanAll()
								end,
							})
							local bo = bm:AddGroupbox("ESP Styling & Overlays", "sliders")
							be.addToggleIfMissing(bo, "EspBoxes", {
								Text = "Player Boxes",
								Default = _F,
								Callback = function(v)
									a_.EspBoxes = v
								end,
							})
							be.addDropdownIfMissing(bo, "EspBoxType", {
								Text = "Box Style",
								Values = { "2D", "Corner" },
								Default = "2D",
								Callback = function(v)
									a_.EspBoxType = _ts(v or "2D")
								end,
							})
							be.addToggleIfMissing(bo, "EspBoxGlow", {
								Text = "Box Glow",
								Description = "Add a glow around the boxes",
								Default = _F,
								Callback = function(v)
									a_.EspBoxGlow = v
								end,
							})
							be.addToggleIfMissing(bo, "EspBoxFilled", {
								Text = "Box Fill",
								Default = _F,
								Callback = function(v)
									a_.EspBoxFilled = v
								end,
							})
							be.addToggleIfMissing(bo, "ESPShowHP", {
								Text = "Health Bar & HP",
								Default = _T,
								Callback = function(v)
									a_.ESPShowHP = v
								end,
							})
							be.addToggleIfMissing(bo, "EspArmorBar", {
								Text = "Armor Bar",
								Default = _F,
								Callback = function(v)
									a_.EspArmorBar = v
								end,
							})
							be.addToggleIfMissing(bo, "ESPShowDist", {
								Text = "Show Distance",
								Default = _T,
								Callback = function(v)
									a_.ESPShowDist = v
								end,
							})
							be.addToggleIfMissing(bo, "EspShowWeapon", {
								Text = "Show Equipped Tool",
								Default = _T,
								Callback = function(v)
									a_.EspShowWeapon = v
								end,
							})
							be.addToggleIfMissing(bo, "EspShowActivity", {
								Text = "Show Movement Flags",
								Default = _F,
								Callback = function(v)
									a_.EspShowActivity = v
								end,
							})
							be.addToggleIfMissing(bo, "EspTracers", {
								Text = "Tracers",
								Default = _F,
								Callback = function(v)
									a_.EspTracers = v
								end,
							})
							be.addToggleIfMissing(bo, "EspChams", {
								Text = "Chams Highlight",
								Default = _T,
								Callback = function(v)
									a_.EspChams = v
								end,
							})
							be.addSliderIfMissing(bo, "EspChamsTransparency", {
								Text = "Chams Transparency",
								Description = "How see-through chams are",
								Min = 0,
								Max = 0.95,
								Default = 0.72,
								Decimals = 2,
								Callback = function(v)
									a_.EspChamsTransparency = _tn(v) or 0.72
								end,
							})
							be.addToggleIfMissing(bo, "EspVisibilityCheck", {
								Text = "Line-of-Sight Tint",
								Default = _F,
								Callback = function(v)
									a_.EspVisibilityCheck = v
								end,
							})
							be.addToggleIfMissing(bo, "EspStreamProof", {
								Text = "Stream-Proof ESP (Drawing)",
								Default = _F,
								Callback = function(v)
									a_.EspStreamProof = v
								end,
							})
							be.addToggleIfMissing(bo, "EspFriends", {
								Text = "Highlight Friends",
								Default = _T,
								Callback = function(v)
									a_.EspFriends = v
								end,
							})
							be.addColorPickerIfMissing(bo, "EspFriendColor", {
								Text = "Friend ESP Color",
								Default = _cr(95, 240, 145),
								Callback = function(c)
									a_.EspFriendColor = c
								end,
							})
							be.addToggleIfMissing(bo, "EspTeamColor", {
								Text = "Use Team Color",
								Default = _F,
								Callback = function(v)
									a_.EspTeamColor = v
								end,
							})
							be.addSliderIfMissing(bo, "EspTextSize", {
								Text = "ESP Text Size",
								Min = 10,
								Max = 22,
								Default = 13,
								Decimals = 0,
								Callback = function(v)
									a_.EspTextSize = _tn(v) or 13
								end,
							})
							be.addDropdownIfMissing(bo, "EspFont", {
								Text = "ESP Font",
								Values = { "RobotoMono", "TahomaBold", "Code", "GothamMedium", "Arcade" },
								Default = "RobotoMono",
								Callback = function(v)
									a_.EspFont = _ts(v or "RobotoMono")
								end,
							})
						end
					end
					do
						local bm = a9.ESPTab or a6.ESPTab
						if bm and type(bm.AddGroupbox) == "function" then
							local bn = bm:AddGroupbox("Lighting, Camera & Spectate", "camera")
							be.addToggleIfMissing(bn, "NoAtmosphere", {
								Text = "Remove Atmosphere",
								Default = _F,
								Callback = function(v)
									bi.applyNoAtmosphere(v)
								end,
							})
							be.addToggleIfMissing(bn, "RemovePostEffects", {
								Text = "Remove Bloom / Blur / CC",
								Default = _F,
								Callback = function(v)
									bi.applyRemovePostEffects(v)
								end,
							})
							be.addToggleIfMissing(bn, "ForceDay", {
								Text = "Force Day",
								Default = _F,
								Callback = function(v)
									if v then
										be.setControlValueGuarded("ForceNight", _F)
										be.setControlValueGuarded("CustomTime", _F)
										bi.applyClockMode("day")
									else
										bi.applyClockMode(nil)
									end
								end,
							})
							be.addToggleIfMissing(bn, "ForceNight", {
								Text = "Force Night",
								Default = _F,
								Callback = function(v)
									if v then
										be.setControlValueGuarded("ForceDay", _F)
										be.setControlValueGuarded("CustomTime", _F)
										bi.applyClockMode("night")
									else
										bi.applyClockMode(nil)
									end
								end,
							})
							be.addToggleIfMissing(bn, "CustomTime", {
								Text = "Custom Clock Time",
								Default = _F,
								Callback = function(v)
									if v then
										be.setControlValueGuarded("ForceDay", _F)
										be.setControlValueGuarded("ForceNight", _F)
										bi.applyClockMode("custom")
									else
										bi.applyClockMode(nil)
									end
								end,
							})
							be.addSliderIfMissing(bn, "CustomClockHour", {
								Text = "Clock Hour",
								Min = 0,
								Max = 24,
								Default = 14,
								Decimals = 1,
								Callback = function(v)
									a_.CustomClockHour = _tn(v) or 14
									if be.getFlag("CustomTime", _F) then
										bi.applyClockMode("custom")
									end
								end,
							})
							be.addToggleIfMissing(bn, "FOVChanger", {
								Text = "FOV Changer",
								Default = _F,
								Callback = function(v)
									bi.applyFOV(v)
								end,
							})
							be.addSliderIfMissing(bn, "FOVValue", {
								Text = "Field of View",
								Min = 50,
								Max = 120,
								Default = 75,
								Decimals = 0,
								Callback = function(v)
									a_.FOVValue = _tn(v) or 75
									if be.getFlag("FOVChanger", _F) then
										bi.applyFOV(_T)
									end
								end,
							})
							be.addToggleIfMissing(bn, "InfZoom", {
								Text = "Infinite Camera Zoom",
								Default = _F,
								Callback = function(v)
									bi.applyInfZoom(v)
								end,
							})
							be.addToggleIfMissing(bn, "Freecam", {
								Text = "Freecam (WASD + RMB)",
								Default = _F,
								Callback = function(v)
									bi.setFreecamEnabled(v)
								end,
							})
							be.addSliderIfMissing(bn, "FreecamSpeed", {
								Text = "Freecam Speed",
								Min = 15,
								Max = 260,
								Default = 80,
								Decimals = 0,
								Callback = function(v)
									a_.FreecamSpeed = _tn(v) or 80
								end,
							})
							bn:AddDivider()
							be.addDropdownIfMissing(bn, "SpectatePlayers", {
								Text = "Spectate Player",
								Description = "Watch a player",
								Values = bi.getPlayerDropdownValues(),
								Default = "--",
								Callback = function(v)
									a_.SpectatePlayers = _ts(v or "")
									if be.getFlag("SpectateEnabled", _F) then
										bi.applySpectate(_T, a_.SpectatePlayers)
									end
								end,
							})
							bn:AddButton({
								Text = "Refresh Players",
								Description = "Updates the player list",
								Callback = function()
									local bo = be.getControlObject("SpectatePlayers")
									local bq = bi.getPlayerDropdownValues()
									if bo and type(bo.SetValues) == "function" then
										_pc(bo.SetValues, bo, bq)
									end
									be.notify("Spectate", _sf("%d player(s) available", _mx(0, #bq - 1)), 2.5, "Info")
								end,
							})
							be.addToggleIfMissing(bn, "SpectateEnabled", {
								Text = "Enable Spectate",
								Default = _F,
								Callback = function(v)
									bi.applySpectate(v, a_.SpectatePlayers)
								end,
							})
							bn:AddButton({
								Text = "Spectate / Stop",
								Description = "Watches the picked player, press again to stop",
								Callback = function()
									local bo = not M4.SpectateState.active
									be.setControlValueGuarded("SpectateEnabled", bo)
									bi.applySpectate(bo, a_.SpectatePlayers)
								end,
							})
							local bo = bm:AddGroupbox("Performance & Privacy", "gauge")
							M4.Labels.PerfReadout = bo:AddLabel("FPS: 60 | Mem: 0 MB | Uptime: 0s")
							be.addToggleIfMissing(bo, "FpsHud", {
								Text = "Show Corner FPS / Mem HUD",
								Default = _F,
								Callback = function(v)
									a_.FpsHud = v
									bi.updatePerfReadouts()
								end,
							})
							be.addToggleIfMissing(bo, "BlackScreenAfk", {
								Text = "Black Screen AFK Overlay",
								Default = _F,
								Callback = function(v)
									bi.applyBlackScreenAfk(v)
								end,
							})
							be.addToggleIfMissing(bo, "Disable3DRendering", {
								Text = "Disable 3D Rendering",
								Default = _F,
								Callback = function(v)
									bi.applyDisable3DRendering(v)
								end,
							})
							be.addToggleIfMissing(bo, "PotatoGraphics", {
								Text = "Potato Graphics (FPS Boost)",
								Default = _F,
								Callback = function(v)
									bi.applyPotatoGraphics(v)
								end,
							})
							be.addToggleIfMissing(bo, "StripEffects", {
								Text = "Strip Particles & Trails",
								Default = _F,
								Callback = function(v)
									bi.applyStripEffects(v)
								end,
							})
							be.addToggleIfMissing(bo, "HidePlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									a_.HidePlayers = v
									bi.stepHidePlayers()
								end,
							})
							be.addToggleIfMissing(bo, "FpsCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(v)
									a_.FpsCapEnabled = v
									bi.applyFpsCap()
								end,
							})
							be.addSliderIfMissing(bo, "FpsCap", {
								Text = "FPS Cap",
								Min = 15,
								Max = 240,
								Default = 60,
								Decimals = 0,
								Callback = function(v)
									a_.FpsCap = _tn(v) or 60
									bi.applyFpsCap()
								end,
							})
							be.addToggleIfMissing(bo, "BgFpsCapEnabled", {
								Text = "Unfocused FPS Cap",
								Default = _F,
								Callback = function(v)
									a_.BgFpsCapEnabled = v
									bi.applyFpsCap()
								end,
							})
							be.addSliderIfMissing(bo, "BgFpsCap", {
								Text = "Background FPS Cap",
								Min = 5,
								Max = 60,
								Default = 15,
								Decimals = 0,
								Callback = function(v)
									a_.BgFpsCap = _tn(v) or 15
									bi.applyFpsCap()
								end,
							})
							be.addToggleIfMissing(bo, "StreamerMode", {
								Text = "Streamer Mode (Mask Name)",
								Default = _F,
								Callback = function(v)
									a_.StreamerMode = v
									bi.stepStreamerMode()
								end,
							})
						end
					end
					do
						local bm = a9.UtilityTab or a6.UtilityTab
						if bm and type(bm.AddGroupbox) == "function" then
							local bn = bm:AddGroupbox("Watchdogs, AutoSpawn & Chat", "shield")
							be.addToggleIfMissing(bn, "AutoSpawn", {
								Text = "Auto Spawn In",
								Description = "Automatically spawns your character using the selected slot",
								Default = _F,
								Callback = function(v)
									a_.AutoSpawn = v
									M4.AutoSpawnState.attempts = 0
									if v then
										bj.stepAutoSpawn()
									end
								end,
							})
							be.addInputIfMissing(bn, "RFAutoSlot", {
								Text = "Auto Spawn Slot",
								Placeholder = "1",
								Default = "1",
								Callback = function(v)
									a_.RFAutoSlot = _ts(v or "1")
								end,
							})
							be.addToggleIfMissing(bn, "AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks kicks the game does on your side",
								Default = _F,
								Callback = function(v)
									bj.setAntiKickEnabled(v)
								end,
							})
							be.addToggleIfMissing(bn, "LegacyAlert", {
								Text = "Alert Legacy Players",
								Default = _F,
								Callback = function(v)
									a_.LegacyAlert = v
									if v then
										bj.scanAllPlayers(_F)
									end
								end,
							})
							bn:AddDivider()
							be.addToggleIfMissing(bn, "StaffWatchdog", {
								Text = "Notify on Staff Join",
								Default = _F,
								Callback = function(v)
									a_.StaffWatchdog = v
									if v then
										bj.scanAllPlayers(_F)
									end
								end,
							})
							be.addToggleIfMissing(bn, "StaffAutoHop", {
								Text = "Auto Hop on Staff Join",
								Default = _F,
								Callback = function(v)
									a_.StaffAutoHop = v
								end,
							})
							be.addToggleIfMissing(bn, "StaffAutoLeave", {
								Text = "Auto Leave on Staff Join",
								Default = _F,
								Callback = function(v)
									a_.StaffAutoLeave = v
								end,
							})
							be.addToggleIfMissing(bn, "StaffFriends", {
								Text = "Alert on Friend Join",
								Default = _F,
								Callback = function(v)
									a_.StaffFriends = v
								end,
							})
							be.addToggleIfMissing(bn, "StaffObserve", {
								Text = "Detect Observing Staff",
								Default = _F,
								Callback = function(v)
									a_.StaffObserve = v
								end,
							})
							bn:AddButton({
								Text = "Scan Server Staff Now",
								Callback = function()
									bj.scanAllPlayers(_T)
								end,
							})
							bn:AddDivider()
							be.addToggleIfMissing(bn, "DangerWatchdog", {
								Text = "Danger / Combat Watchdog",
								Default = _F,
								Callback = function(v)
									a_.DangerWatchdog = v
								end,
							})
							be.addToggleIfMissing(bn, "DangerRetreat", {
								Text = "Retreat to Saved Spot on Danger",
								Default = _F,
								Callback = function(v)
									a_.DangerRetreat = v
								end,
							})
							be.addToggleIfMissing(bn, "DangerAutoHop", {
								Text = "Auto Hop on Danger",
								Default = _F,
								Callback = function(v)
									a_.DangerAutoHop = v
								end,
							})
							be.addToggleIfMissing(bn, "AntiFling", {
								Text = "Anti-Fling Velocity Clamp",
								Default = _F,
								Callback = function(v)
									a_.AntiFling = v
								end,
							})
							be.addToggleIfMissing(bn, "SpinChar", {
								Text = "Character Spin",
								Default = _F,
								Callback = function(v)
									a_.SpinChar = v
								end,
							})
							be.addSliderIfMissing(bn, "SpinSpeed", {
								Text = "Spin Speed",
								Min = 5,
								Max = 100,
								Default = 30,
								Decimals = 0,
								Callback = function(v)
									a_.SpinSpeed = _tn(v) or 30
								end,
							})
							bn:AddDivider()
							be.addToggleIfMissing(bn, "ChatLogger", {
								Text = "Chat Logger",
								Description = "Records server chat messages safely",
								Default = _F,
								Callback = function(v)
									a_.ChatLogger = v
									if v then
										bj.bindAllChatHooks()
									end
								end,
							})
							be.addToggleIfMissing(bn, "ChatHudEnabled", {
								Text = "Show Chat Log Overlay",
								Default = _F,
								Callback = function(v)
									a_.ChatHudEnabled = v
									bj.updateChatHud()
								end,
							})
							bn:AddButton({
								Text = "Copy Chat Log",
								Callback = function()
									local bo = (#M4.ChatLog > 0) and _tcc(M4.ChatLog, "\n") or "No messages logged yet"
									be.copyToClipboard(bo, "Chat Log")
								end,
							})
						end
					end
					do
						local bm = a9.UtilityTab or a6.UtilityTab
						if bm and type(bm.AddGroupbox) == "function" then
							local bn = bm:AddGroupbox("Server Browser & Recovery", "globe")
							M4.Labels.ServerStatus = bn:AddLabel("Server: 1/30 Players")
							be.addDropdownIfMissing(bn, "ServerBrowserOrder", {
								Text = "Server Sort Order",
								Values = { "Smallest", "Fullest", "Lowest Ping", "Random" },
								Default = "Smallest",
								Callback = function(v)
									a_.ServerBrowserOrder = _ts(v or "Smallest")
								end,
							})
							be.addSliderIfMissing(bn, "HopMinPlayers", {
								Text = "Min Players",
								Min = 0,
								Max = 29,
								Default = 0,
								Decimals = 0,
								Callback = function(v)
									a_.HopMinPlayers = _tn(v) or 0
								end,
							})
							be.addSliderIfMissing(bn, "HopMaxPlayers", {
								Text = "Max Players",
								Min = 1,
								Max = 30,
								Default = 30,
								Decimals = 0,
								Callback = function(v)
									a_.HopMaxPlayers = _tn(v) or 30
								end,
							})
							be.addDropdownIfMissing(bn, "ServerPick", {
								Text = "Servers",
								Description = "Other servers of this game",
								Values = { "Press Refresh" },
								Default = "Press Refresh",
								Callback = function(v)
									M4.SelectedServerLabel = _ts(v or "")
								end,
							})
							bn:AddButton({
								Text = "Refresh Public Servers",
								Description = "Lists the servers with room",
								Callback = function()
									_tks(function()
										local bo = bk.getPublicDropdownValues(a_.ServerBrowserOrder)
										local bq = be.getControlObject("ServerPick")
										if bq and type(bq.SetValues) == "function" then
											_pc(bq.SetValues, bq, bo)
										end
										be.notify(
											"Server Browser",
											_sf("%d matching server(s) found", #M4.ServerEntries),
											3,
											"Info"
										)
									end)
								end,
							})
							bn:AddButton({
								Text = "Join Selected Server",
								Callback = function()
									local bo = M4.ServerLabelMap[M4.SelectedServerLabel]
									if not bo then
										be.notify("Server Browser", "Refresh and pick a server first", 2.5, "Warning")
										return
									end
									bk.joinByJobOrLink(bo)
								end,
							})
							bn:AddButton({
								Text = "Smart Server Hop",
								Callback = function()
									_tks(function()
										bk.hopExtended("Manual smart hop")
									end)
								end,
							})
							bn:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Rejoins and puts you back here",
								Callback = function()
									bk.rejoinSameSpot()
								end,
							})
							be.addInputIfMissing(bn, "JoinJobId", {
								Text = "Job ID or Server Link",
								Placeholder = "JobId or https://www.roblox.com/games/start?...",
								Default = "",
								Callback = function(v)
									a_.JoinJobId = _ts(v or "")
								end,
							})
							bn:AddButton({
								Text = "Join Job ID / Link",
								Callback = function()
									bk.joinByJobOrLink(a_.JoinJobId)
								end,
							})
							be.addDropdownIfMissing(bn, "RecentServerPick", {
								Text = "Recent Servers",
								Values = bk.getRecentDropdownValues(),
								Default = "No recent servers",
								Callback = function(v)
									M4.SelectedRecentLabel = _ts(v or "")
								end,
							})
							bn:AddButton({
								Text = "Join Recent Server",
								Description = "Hops back to the one you picked",
								Callback = function()
									local bo = M4.RecentLabelMap[M4.SelectedRecentLabel]
									if not bo or not bo.id then
										be.notify("Recent Servers", "Pick a recent server first", 2.5, "Warning")
										return
									end
									bk.joinByJobOrLink(
										_sf("placeId=%s&gameInstanceId=%s", _ts(bo.placeId or game.PlaceId), _ts(bo.id))
									)
								end,
							})
							bn:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									be.copyToClipboard(_ts(game.JobId or ""), "Job ID")
								end,
							})
							bn:AddButton({
								Text = "Copy Coordinates",
								Callback = function()
									local bo = be.getRoot(nil)
									if not bo then
										be.notify("Coordinates", "No character root available", 2.5, "Warning")
										return
									end
									local p = bo.Position
									be.copyToClipboard(_sf("%.1f, %.1f, %.1f", p.X, p.Y, p.Z), "Coordinates")
								end,
							})
							local bo = bm:AddGroupbox("Hop Timer, Recovery & Webhooks", "clock")
							be.addToggleIfMissing(bo, "HopTimer", {
								Text = "Hop Timer",
								Description = "Hops servers when the time's up",
								Default = _F,
								Callback = function(v)
									bk.setHopTimerEnabled(v, a_.HopTimerMinutes)
								end,
							})
							be.addSliderIfMissing(bo, "HopTimerMinutes", {
								Text = "Hop Interval (Min)",
								Min = 1,
								Max = 180,
								Default = 20,
								Decimals = 0,
								Callback = function(v)
									a_.HopTimerMinutes = _tn(v) or 20
									if M4.HopTimerState.active then
										bk.setHopTimerEnabled(_T, a_.HopTimerMinutes)
									end
								end,
							})
							M4.Labels.HopTimer = bo:AddLabel("Hop Timer: Off")
							be.addToggleIfMissing(bo, "AutoReconnect", {
								Text = "Auto Reconnect on Error",
								Default = _F,
								Callback = function(v)
									a_.AutoReconnect = v
								end,
							})
							be.addToggleIfMissing(bo, "ShutdownHop", {
								Text = "Hop on Server Shutdown",
								Default = _F,
								Callback = function(v)
									a_.ShutdownHop = v
								end,
							})
							be.addToggleIfMissing(bo, "TeleportWatchdog", {
								Text = "Teleport Timeout Watchdog",
								Default = _T,
								Callback = function(v)
									a_.TeleportWatchdog = v
								end,
							})
							be.addToggleIfMissing(bo, "IdleKeepAlive", {
								Text = "Idle Pulse Keep-Alive",
								Default = _F,
								Callback = function(v)
									a_.IdleKeepAlive = v
								end,
							})
							be.addSliderIfMissing(bo, "IdleInterval", {
								Text = "Idle Pulse Interval (s)",
								Min = 30,
								Max = 600,
								Default = 240,
								Decimals = 0,
								Callback = function(v)
									a_.IdleInterval = _tn(v) or 240
								end,
							})
							bo:AddDivider()
							be.addToggleIfMissing(bo, "WebhookEnabled", {
								Text = "Enable Discord Webhooks",
								Default = _F,
								Callback = function(v)
									a_.WebhookEnabled = v
									bl.saveConfig()
								end,
							})
							be.addInputIfMissing(bo, "WebhookUrl", {
								Text = "Discord Webhook URL",
								Placeholder = "https://discord.com/api/webhooks/...",
								Default = "",
								Callback = function(v)
									a_.WebhookUrl = _ts(v or "")
									bl.saveConfig()
								end,
							})
							be.addInputIfMissing(bo, "BossRewardWebhook", {
								Text = "Boss / Rarity Webhook URL",
								Description = "Sends when target rarity or boss reward is found",
								Placeholder = "https://discord.com/api/webhooks/...",
								Default = "",
								Callback = function(v)
									a_.BossRewardWebhook = _ts(v or "")
									bl.saveConfig()
								end,
							})
							be.addToggleIfMissing(bo, "WebhookHideIdentity", {
								Text = "Hide Username & JobId",
								Default = _F,
								Callback = function(v)
									a_.WebhookHideIdentity = v
									bl.saveConfig()
								end,
							})
							be.addToggleIfMissing(bo, "WebhookPingEveryone", {
								Text = "Ping @everyone",
								Default = _F,
								Callback = function(v)
									a_.WebhookPingEveryone = v
									bl.saveConfig()
								end,
							})
							be.addToggleIfMissing(bo, "WebhookOnStaff", {
								Text = "Webhook on Staff Join",
								Default = _F,
								Callback = function(v)
									a_.WebhookOnStaff = v
								end,
							})
							be.addToggleIfMissing(bo, "WebhookOnHop", {
								Text = "Webhook on Server Hop",
								Default = _F,
								Callback = function(v)
									a_.WebhookOnHop = v
								end,
							})
							be.addToggleIfMissing(bo, "WebhookOnDeath", {
								Text = "Webhook on Death",
								Default = _F,
								Callback = function(v)
									a_.WebhookOnDeath = v
								end,
							})
							be.addToggleIfMissing(bo, "WebhookOnBoss", {
								Text = "Webhook on Boss Reward",
								Default = _F,
								Callback = function(v)
									a_.WebhookOnBoss = v
								end,
							})
							be.addToggleIfMissing(bo, "WebhookOnChat", {
								Text = "Webhook on Chat Message",
								Default = _F,
								Callback = function(v)
									a_.WebhookOnChat = v
								end,
							})
							bo:AddButton({
								Text = "Send Test Webhook",
								Callback = function()
									bl.saveConfig()
									local ok, bq = bl.sendEvent(
										"Webhook Test",
										"The Veil visual & server monitor online.",
										5763719,
										"test"
									)
									be.notify(
										"Webhook",
										ok and "Test webhook sent!" or ("Webhook skipped: " .. _ts(bq)),
										3.5,
										ok and "Success" or "Warning"
									)
								end,
							})
						end
					end
					do
						local bm = a6.Players or be.getServiceSafe("Players")
						local bn = a6.UserInputService or be.getServiceSafe("UserInputService")
						local bo = a6.LocalPlayer or (bm and bm.LocalPlayer)
						be.safeCall("Mod04.LoadWebhook", bl.loadConfig)
						be.safeCall("Mod04.LoadRecent", bk.loadRecentServers)
						be.safeCall("Mod04.RecordServer", bk.recordCurrentServer)
						be.safeCall("Mod04.RestoreSpot", bk.restoreSavedSpotIfPresent)
						be.safeCall("Mod04.BindRecovery", bk.bindRecoverySignals)
						be.safeCall("Mod04.InitServerStatus", bk.updateServerStatusLabel)
						be.safeCall("Mod04.BindChatHooks", bj.bindAllChatHooks)
						if bm then
							if bm.PlayerAdded then
								be.trackConn(
									"PlayerAdded",
									bm.PlayerAdded:Connect(function(bq)
										if S.Unloaded then
											return
										end
										be.safeCall("Mod04.ScanJoin", bj.scanPlayer, bq, _F)
										be.safeCall("Mod04.ChatJoin", bj.hookPlayerChat, bq)
										be.safeCall("Mod04.SrvStatusJoin", bk.updateServerStatusLabel)
									end)
								)
							end
							if bm.PlayerRemoving then
								be.trackConn(
									"PlayerRemoving",
									bm.PlayerRemoving:Connect(function(bq)
										bf.destroyPlayerEntry(bq)
										if bq then
											local br = bq.UserId or bq.Name
											M4.StaffAlerted[br] = nil
											M4.LegacyAlerted[br] = nil
											M4.StreamerOriginalNames[bq] = nil
											be.disconnectKey("Chat_" .. _ts(br))
										end
										if
											M4.SpectateState.active
											and bq
											and bq.Name == M4.SpectateState.targetName
										then
											bi.applySpectate(_F, nil)
										end
										be.safeCall("Mod04.SrvStatusLeave", bk.updateServerStatusLabel)
									end)
								)
							end
						end
						if bo and bo.CharacterAdded then
							be.trackConn(
								"CharAdded",
								bo.CharacterAdded:Connect(function(bq)
									if S.Unloaded then
										return
									end
									local br = be.safeFindFirstChildOfClass(bq, "Humanoid")
									if br and br.Died then
										be.trackConn(
											"LocalDied",
											br.Died:Connect(function()
												if not S.Unloaded and be.getFlag("WebhookOnDeath", _F) then
													bl.sendEvent(
														"Character Died",
														"Local player died in server",
														15158332,
														"death"
													)
												end
											end)
										)
									end
									task.defer(function()
										be.safeCall("Mod04.RestoreSpotSpawn", bk.restoreSavedSpotIfPresent)
									end)
								end)
							)
						end
						if bn then
							if bn.WindowFocused then
								be.trackConn(
									"WinFocused",
									bn.WindowFocused:Connect(function()
										M4.FpsState.focused = _T
										bi.applyFpsCap()
									end)
								)
							end
							if bn.WindowFocusReleased then
								be.trackConn(
									"WinUnfocused",
									bn.WindowFocusReleased:Connect(function()
										M4.FpsState.focused = _F
										bi.applyFpsCap()
									end)
								)
							end
							if bn.InputChanged then
								be.trackConn(
									"WheelFreecam",
									bn.InputChanged:Connect(function(bq)
										if S.Unloaded or not M4.FreecamState.active then
											return
										end
										if bq and bq.UserInputType == Enum.UserInputType.MouseWheel then
											local br = _tn(be.getFlag("FreecamSpeed", 80)) or 80
											local bs = _mc(_mf(br + bq.Position.Z * 10 + 0.5), 15, 260)
											be.setControlValueGuarded("FreecamSpeed", bs)
										end
									end)
								)
							end
						end
						be.registerRenderHook("Mod04_Veil_EspAndCameraRender", function(dt)
							if S.Unloaded then
								return
							end
							local bq = be.getCamera()
							local br = be.getRoot(nil)
							bi.stepFpsAndHud()
							bi.stepFreecam(dt)
							bf.step(bq, br)
							bh.stepRender(bq, br)
						end)
						be.registerStepHook("Mod04_Veil_VisualsAndUtility", function(dt)
							if S.Unloaded then
								return
							end
							local bq = be.now()
							bi.stepLightingGuards()
							bj.stepAutoSpawn()
							bj.stepAntiFling()
							bj.stepSpinChar(dt)
							bj.stepDangerWatchdog()
							bj.stepIdleKeepAlive()
							bj.stepTeleportWatchdog()
							bk.checkShutdownAndReconnect()
							if bq - M4.LastWorldScanAt >= 0.45 then
								M4.LastWorldScanAt = bq
								bh.scanAll()
								bi.stepHidePlayers()
							end
							if bq - M4.LastStaffScanAt >= 5.0 then
								M4.LastStaffScanAt = bq
								if
									be.getFlag("StaffWatchdog", _F)
									or be.getFlag("StaffAutoHop", _F)
									or be.getFlag("StaffAutoLeave", _F)
									or be.getFlag("LegacyAlert", _F)
								then
									bj.scanAllPlayers(_F)
								end
							end
							if bq - M4.LastStreamerScanAt >= 1.2 then
								M4.LastStreamerScanAt = bq
								bi.stepStreamerMode()
							end
							if bq - M4.LastPerfUpdateAt >= 1.0 then
								M4.LastPerfUpdateAt = bq
								bi.updatePerfReadouts()
								bk.stepHopTimer()
							end
							if bq - M4.LastStatusUpdateAt >= 3.0 then
								M4.LastStatusUpdateAt = bq
								bk.updateServerStatusLabel()
							end
						end)
						be.registerUnloadHook(function()
							a_.AntiKick = _F
							M4.HopTimerState.active = _F
							M4.TeleportWatch.active = _F
							be.disconnectAll()
							bf.clearAll()
							bh.clearAll()
							bi.setFreecamEnabled(_F)
							bi.applySpectate(_F, nil)
							bi.applyBlackScreenAfk(_F)
							bi.applyDisable3DRendering(_F)
							bi.applyPotatoGraphics(_F)
							bi.applyStripEffects(_F)
							bi.applyNoAtmosphere(_F)
							bi.applyRemovePostEffects(_F)
							bi.applyClockMode(nil)
							bi.applyFOV(_F)
							bi.applyInfZoom(_F)
							if M4.FpsState.hudGui then
								_pc(M4.FpsState.hudGui.Destroy, M4.FpsState.hudGui)
								M4.FpsState.hudGui = nil
								M4.FpsState.hudLabel = nil
							end
							if M4.ChatHud.gui then
								_pc(M4.ChatHud.gui.Destroy, M4.ChatHud.gui)
								M4.ChatHud.gui = nil
								M4.ChatHud.frame = nil
								M4.ChatHud.label = nil
							end
							for bq, br in _pr(M4.HiddenParts) do
								if bq and bq.Parent then
									_pc(function()
										bq.LocalTransparencyModifier = br
									end)
								end
								M4.HiddenParts[bq] = nil
							end
							local bq = be.resolveExecGlobal("setfpscap")
							if type(bq) == "function" then
								_pc(bq, 999)
							end
							local br = be.getRoot(nil)
							if br and br.Anchored then
								br.Anchored = _F
							end
						end)
						bd.Util = be
						bd.EspEngine = bf
						bd.WorldEsp = bh
						bd.VisualsPerf = bi
						bd.Watchdogs = bj
						bd.ServerExt = bk
						bd.Webhooks = bl
						bd.State = M4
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
