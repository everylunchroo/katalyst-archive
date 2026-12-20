return function()
	return function(CTX)
		local j = game:GetService("Players")
		local l = game:GetService("ReplicatedStorage")
		local u = game:GetService("RunService")
		local x = game:GetService("TweenService")
		local z = game:GetService("UserInputService")
		local A = game:GetService("ProximityPromptService")
		local B = game:GetService("TeleportService")
		local C = game:GetService("HttpService")
		local D = game:GetService("Lighting")
		local E = game:GetService("VirtualUser")
		local F = game:GetService("VirtualInputManager")
		local G = j.LocalPlayer
		local H = CTX.ZeroUI()
		local I = "Mashle_Academy"
		local J = {
			"Water Slime",
			"Desert Mercenary",
			"Desert Guardian",
			"Wounded Warrior",
			"Lost Adventurer",
			"Treant",
			"Frost Drake",
			"Minotaur",
			"Mushroom King",
			"Monarch of Frost",
			"Conquerer of Sands",
			"Exalted Justice",
			"Abominable Myth",
			"Father of Forests",
			"The Hurricane, Zephyr",
			"Mash Burnedead",
		}
		local K = {
			"Mushroom King",
			"Minotaur",
			"Treant",
			"Frost Drake",
			"Monarch of Frost",
			"Conquerer of Sands",
			"Father of Forests",
			"The Hurricane, Zephyr",
			"Exalted Justice",
			"Abominable Myth",
			"Mash Burnedead",
		}
		local L = { "Copper Ore", "Iron Ore", "Gold Ore", "Manarite Ore", "Coal" }
		local M = { "Turnip Root", "Frost Berry", "Cactus", "Oversized Fungus", "Solar Pollen" }
		local N = { "Common", "Rare", "Epic", "Legendary", "Treant Chest" }
		local O = { "EastonWaygate", "WalkisWaygate", "SaintWaygate", "DesertGate", "TundraGate" }
		local P = {
			"The Lanterncap Inn",
			"Emberbloom Forge",
			"Forest Shrine",
			"Desert Shrine",
			"Deserted Mineshaft",
			"Chambers of Hell",
			"Domain of the Monarch",
			"Relic Grounds",
			"The Shipwright",
			"Central Magic Region",
			"Hybrid Chamber",
		}
		local Q = {
			"Doctor, Lawson",
			"Doctor, Zen",
			"Doctor, Victor",
			"Doctor, Vincent",
			"Surgeon, Dr. Rowan",
			"Blacksmith, Thalara",
			"Blacksmith, Seraph",
			"Blacksmith, Azrath",
			"Blacksmith, Dray",
			"The Serpent, Maria",
			"Bounty Hunter, Arrow",
			"Supplier, Oge",
			"Hunter, Rex",
			"Adventurer, Lionel",
			"The Shipwright",
			"Quartermaster",
			"Great Mage",
			"God of Forge",
		}
		local R = { "Forest", "Desert", "Tundra" }
		local T = { "Strength", "Agility", "MagicPower", "Health", "Mana" }
		local U = { "Z", "X", "C", "V", "G" }
		local V =
			{ "RELEASE", "MASHLE", "MAGICMARKS", "SECONDTH", "UPDATE1", "EXPEDITIONS", "DETENTION", "SORRYFORSHUTDOWN" }
		local W = {
			MobFarm = _F,
			MobPicks = {},
			MobRanks = {},
			FarmPosition = "Behind",
			FarmDist = 5,
			WaitUnder = _F,
			WaitUnderDepth = 10,
			InstaKill = _F,
			InstaKillThreshold = 25,
			AutoSkills = _F,
			AutoWeaponCrit = _F,
			SkillPicks = { Z = _T, X = _T, C = _T },
			AutoHealPotion = _F,
			HealPotionHp = 45,
			AutoStaminaPotion = _F,
			StaminaPotionPct = 30,
			BossFarm = _F,
			BossPicks = {},
			BossHop = _F,
			BossHopWait = 45,
			HitOtherAcademies = _F,
			AutoMine = _F,
			MineOres = {},
			MineMode = "Nearest",
			MineDelay = 0.25,
			AutoGather = _F,
			GatherPlants = {},
			AutoExchange = _F,
			ExchangeThreshold = 15,
			AutoCraftKeys = _F,
			MineServerHop = _F,
			PlantServerHop = _F,
			ChestFarm = _F,
			ChestTiers = {},
			HideLockedChests = _T,
			AutoCollectDrops = _F,
			MinDropRarity = "Common",
			AutoStorePouch = _F,
			StoreEverySeconds = 60,
			AutoDestroyJunk = _F,
			DestroyKeepList = "Scroll, Key, Relic, Core, Essence",
			AutoCureInjuries = _F,
			CureMode = "Near A Doctor",
			PriorityEnabled = _F,
			PriorityOrder = { "Relic Event", "Boss Farm", "Chest Farm", "Magic Mark Farm", "Mining", "Mob Farm" },
			BreakEveryMinutes = 0,
			BreakDurationMinutes = 5,
			AutoMainQuest = _F,
			AutoSideQuests = _F,
			QuestTakeAnywhere = _F,
			AutoGuildHunts = _F,
			AutoMarkFarm = _F,
			AutoMagicTrials = _F,
			AutoSecondth = _F,
			AutoAncientChant = _F,
			AutoMasteryScroll = _F,
			AutoSkillScroll = _F,
			AutoLevelStats = _F,
			StatPicks = { Strength = _T, Agility = _T, MagicPower = _T },
			AutoSkillPoints = _F,
			PowerOutput = 100,
			AutoExpedition = _F,
			ExpeditionPicks = { Forest = _T, Desert = _T },
			AutoLivingForge = _F,
			AutoRelicFarm = _F,
			AutoJoinRelic = _F,
			RelicServerHop = _F,
			AutoPlayerBounty = _F,
			BountyHuntFriends = _F,
			AutoTurnInSkulls = _F,
			RetreatAtHp = 25,
			AutoParry = _F,
			ParryRange = 18,
			ParryLeadMs = 60,
			ParryDodge = _T,
			ParryDodgeCd = _T,
			ParryFace = _T,
			ParrySkipUnfacing = _T,
			ParryPauseM1 = _T,
			ParryPunish = _T,
			ParryPunishWith = "M1",
			FightMash = _F,
			AutoEscapeDetention = _F,
			UseFinalResort = _F,
			AutoRetreat = _F,
			RetreatPos = nil,
			ExtendedReach = _F,
			ReachDistance = 12,
			AntiKnockback = _F,
			NoStun = _F,
			PlayerESP = _F,
			PlayerESPColor = _cr(80, 200, 255),
			AcademyColorBoxes = _T,
			HideSameAcademy = _F,
			ShowEspDistance = _T,
			ShowEspHealth = _T,
			ShowEspWeapon = _T,
			SingleEspTarget = "",
			EspMaxDist = 3000,
			MobESP = _F,
			MobESPColor = _cr(255, 110, 90),
			ChestESP = _F,
			OrePlantESP = _F,
			WaygateESP = _F,
			EventMarkerESP = _F,
			Fly = _F,
			FlySpeed = 95,
			Speedhack = _F,
			WalkSpeed = 48,
			InfiniteJump = _F,
			InfiniteJumpHeight = 52,
			Noclip = _F,
			BunnyHop = _F,
			NoFallDamage = _F,
			NoKillbricks = _F,
			SelectedWaygate = "EastonWaygate",
			SelectedPlace = "The Lanterncap Inn",
			SelectedNPC = "Doctor, Lawson",
			TeleportBackOnDeath = _F,
			LastDeathPos = nil,
			LobbyAutoPlay = _F,
			LobbySlot = 1,
			HopsPerSlot = 0,
			AltGroupName = "ZeroGroup",
			AltRole = "Off",
			FarmFeedingAlts = _F,
			AutoGripAlts = _F,
			AcceptMainInvites = _F,
			FullBright = _F,
			NoFog = _F,
			FOVChanger = _F,
			FOVValue = 75,
			InfZoom = _F,
			Freecam = _F,
			FreecamSpeed = 80,
			HideMap = _F,
			HideAllPlayers = _F,
			PotatoMode = _F,
			Disable3DRendering = _F,
			ForceTime = _F,
			ForceHour = 14,
			StaffWarn = _F,
			StaffKick = _F,
			NearbyAlert = _F,
			KickNearby = _F,
			NearbyRange = 180,
			AntiKick = _F,
			AntiVoid = _F,
			AntiAFK = _F,
			InstantPrompts = _F,
			JoinLeaveLogger = _F,
			HopMode = "Smallest",
			JobIdInput = "",
		}
		local X = {}
		local Y = {}
		local Z = {}
		local aa = nil
		local ab = {
			FlyBV = nil,
			FlyBG = nil,
			VoidFloor = nil,
			Lighting = nil,
			FOV = nil,
			MaxZoom = nil,
			HiddenMapParts = {},
			HiddenPlayers = {},
			FreecamCF = nil,
			FreecamYaw = 0,
			FreecamPitch = 0,
			StatusLabel = nil,
			QuestLabel = nil,
			DailyLabel = nil,
			ForgeLabel = nil,
			BountyLabel = nil,
			DetentionLabel = nil,
		}
		local function ac(ad, fn, ...)
			local ok, ae = _pc(fn, ...)
			if not ok and not Y[ad] then
				Y[ad] = _T
				warn("[KatalystHub:" .. I .. "] " .. _ts(ad) .. ": " .. _ts(ae))
			end
			return ok, ae
		end
		local function ad(ae)
			local af = X[ae]
			if af then
				if _tf(af) == "RBXScriptConnection" or (type(af) == "table" and type(af.Disconnect) == "function") then
					_pc(function()
						af:Disconnect()
					end)
				end
				X[ae] = nil
			end
		end
		local function ae(af, ag, fn)
			ad(af)
			W[af] = _T
			_tks(function()
				while W[af] and not H.Unloaded do
					ac("Loop:" .. af, fn)
					_tkw(ag)
				end
			end)
		end
		local function af()
			return G and G.Character
		end
		local function ag(ah)
			local ai = ah or af()
			return ai and ai:FindFirstChild("HumanoidRootPart")
		end
		local function ah(ai)
			local aj = ai or af()
			return aj and aj:FindFirstChildOfClass("Humanoid")
		end
		local function ai()
			local shared = l:FindFirstChild("ReplicatedStorage_Shared")
			if shared then
				local aj = shared:FindFirstChild("Remotes")
				if aj then
					return aj
				end
			end
			return l:FindFirstChild("Remotes")
		end
		local function aj(ak)
			local al = ai()
			if al then
				local am = al:FindFirstChild(ak, _T)
				if am then
					return am
				end
			end
			for _, am in _ip(l:GetDescendants()) do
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
		local function al()
			if aa and aa.Parent then
				return aa
			end
			if not G then
				return nil
			end
			local am = { G:FindFirstChild("Data"), G:FindFirstChild("PlayerData"), G:FindFirstChild("Stats") and G }
			for _, c in _ip(am) do
				if c then
					aa = c
					return c
				end
			end
			return G
		end
		local function am(an, ao)
			local ap = al()
			if not ap then
				return ao
			end
			local aq = ap:GetAttribute(an)
			if aq ~= nil then
				return aq
			end
			local ar = ap
			for as in string.gmatch(an, "[^%.]+") do
				ar = ar and ar:FindFirstChild(as)
			end
			if ar and ar:IsA("ValueBase") then
				return ar.Value
			end
			if G then
				local as = G:GetAttribute(an)
				if as ~= nil then
					return as
				end
			end
			return ao
		end
		local function an(ao)
			if not ao or not ao:IsA("ProximityPrompt") or not ao.Enabled then
				return _F
			end
			if type(fireproximityprompt) == "function" then
				local ok = ac("Prompt", fireproximityprompt, ao)
				return ok
			end
			return _F
		end
		local function ao(ap, aq)
			if F and type(F.SendKeyEvent) == "function" then
				ac("KeyDown:" .. _ts(ap), function()
					F:SendKeyEvent(_T, ap, _F, game)
					if aq and aq > 0 then
						_tkw(aq)
					end
					F:SendKeyEvent(_F, ap, _F, game)
				end)
			end
		end
		local function ap(aq)
			local ar = ag()
			if not ar or not aq then
				return _F
			end
			if _tf(aq) == "Vector3" then
				aq = _cf(aq)
			elseif _tf(aq) == "Instance" then
				if aq:IsA("Model") then
					aq = aq:GetPivot()
				elseif aq:IsA("BasePart") then
					aq = aq.CFrame
				else
					return _F
				end
			end
			local as = (ar.Position - aq.Position).Magnitude
			if as <= 35 then
				ar.CFrame = aq
				return _T
			end
			local at = _mc(as / 260, 0.08, 4.5)
			local tw = x:Create(ar, _tw(at, Enum.EasingStyle.Linear), { CFrame = aq })
			tw:Play()
			tw.Completed:Wait()
			return _T
		end
		local function aq(ar, as)
			local q = _ts(ar or ""):lower()
			if #q == 0 then
				return nil
			end
			local at = as or workspace
			for _, au in _ip(at:GetDescendants()) do
				if au.Name:lower():find(q, 1, _T) then
					if au:IsA("Model") or au:IsA("BasePart") or au:IsA("ProximityPrompt") then
						return au
					end
				end
			end
			return nil
		end
		local function ar()
			local as = {}
			local at = {
				workspace:FindFirstChild("Entities"),
				workspace:FindFirstChild("Mobs"),
				workspace:FindFirstChild("Living"),
				workspace:FindFirstChild("Expeditions"),
				workspace,
			}
			local au = {}
			for _, av in _ip(at) do
				if av then
					for _, aw in _ip(av:GetChildren()) do
						if not au[aw] and aw:IsA("Model") and not j:GetPlayerFromCharacter(aw) then
							local ax = aw:FindFirstChildOfClass("Humanoid")
							local ay = aw:FindFirstChild("HumanoidRootPart") or aw.PrimaryPart
							if ax and ay and ax.Health > 0 then
								au[aw] = _T
								_tin(as, aw)
							end
						end
					end
				end
			end
			return as
		end
		local function as(at)
			local au = at.Position
			if W.FarmPosition == "Above" then
				return _CF.lookAt(au + _vn(0, W.FarmDist + 3, 0), au)
			elseif W.FarmPosition == "Below" then
				return _CF.lookAt(au + _vn(0, -(W.FarmDist + 3), 0), au)
			end
			return at.CFrame * _cf(0, 0, W.FarmDist)
		end
		local function at(au)
			local av = af()
			if not av then
				return
			end
			local aw = av:FindFirstChildOfClass("Tool")
			if not aw and G and G:FindFirstChild("Backpack") then
				for _, ax in _ip(G.Backpack:GetChildren()) do
					if ax:IsA("Tool") and not ax.Name:lower():find("potion", 1, _T) then
						local ay = ah()
						if ay then
							ay:EquipTool(ax)
							aw = ax
						end
						break
					end
				end
			end
			if aw and type(aw.Activate) == "function" then
				ac("ToolActivate", aw.Activate, aw)
			end
			ac("ClickM1", function()
				E:CaptureController()
				E:ClickButton1(_v2(0, 0))
			end)
			if W.AutoWeaponCrit then
				ao(Enum.KeyCode.R, 0.02)
			end
			if W.AutoSkills then
				for _, ax in _ip(U) do
					if W.SkillPicks[ax] and Enum.KeyCode[ax] then
						ao(Enum.KeyCode[ax], 0.02)
					end
				end
			end
			if W.InstaKill and au then
				local ax = au:FindFirstChildOfClass("Humanoid")
				if ax and ax.MaxHealth > 0 and (ax.Health / ax.MaxHealth) * 100 <= W.InstaKillThreshold then
					au:SetAttribute("ZeroInstaKill", os.clock())
					_pc(function()
						ax.Health = 0
					end)
				end
			end
		end
		local function au(av, aw, ax)
			local ay = av.Name:lower()
			if ax then
				if next(W.BossPicks) ~= nil then
					for k, az in _pr(W.BossPicks) do
						if az and ay:find(k:lower(), 1, _T) then
							return _T
						end
					end
					return _F
				end
				for _, az in _ip(K) do
					if ay:find(az:lower(), 1, _T) then
						return _T
					end
				end
				return av:GetAttribute("IsBoss") == _T or av:GetAttribute("Boss") == _T
			end
			if aw and next(aw) ~= nil then
				for k, az in _pr(aw) do
					if az and ay:find(k:lower(), 1, _T) then
						return _T
					end
				end
				return _F
			end
			return _T
		end
		local function av(aw, ax)
			local ay = ag()
			if not ay then
				return nil
			end
			local az, aA = nil, math.huge
			for _, aB in _ip(ar()) do
				if au(aB, aw, ax) then
					local aC = aB:FindFirstChild("HumanoidRootPart") or aB.PrimaryPart
					if aC then
						local d = (aC.Position - ay.Position).Magnitude
						if d < aA then
							aA = d
							az = aB
						end
					end
				end
			end
			return az
		end
		local function aw(ax)
			local ay = Z[ax]
			if ay then
				_pc(function()
					if ay.Highlight then
						ay.Highlight:Destroy()
					end
					if ay.Billboard then
						ay.Billboard:Destroy()
					end
				end)
				Z[ax] = nil
			end
		end
		local function ax(ay)
			for k in _pr(Z) do
				if k:sub(1, #ay) == ay then
					aw(k)
				end
			end
		end
		local function ay(az, aA, aB, aC)
			if not aA or not aA.Parent then
				aw(az)
				return
			end
			local aD = Z[az]
			if not aD then
				local hl = _iw("Highlight")
				hl.Name = "ZeroMashleHL"
				hl.FillTransparency = 0.65
				hl.OutlineTransparency = 0
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.Adornee = aA
				hl.Parent = aA
				local bb = _iw("BillboardGui")
				bb.Name = "ZeroMashleBB"
				bb.Size = _uo(180, 36)
				bb.StudsOffset = _vn(0, 3, 0)
				bb.AlwaysOnTop = _T
				bb.Adornee = aA:IsA("Model")
						and (aA:FindFirstChild("Head") or aA:FindFirstChild("HumanoidRootPart") or aA.PrimaryPart)
					or aA
				bb.Parent = aA
				local aE = _iw("TextLabel")
				aE.Size = _us(1, 1)
				aE.BackgroundTransparency = 1
				aE.Font = Enum.Font.GothamBold
				aE.TextSize = 13
				aE.TextStrokeTransparency = 0.25
				aE.Parent = bb
				aD = { Highlight = hl, Billboard = bb, Label = aE }
				Z[az] = aD
			end
			aD.Highlight.FillColor = aC
			aD.Highlight.OutlineColor = aC
			aD.Label.TextColor3 = aC
			aD.Label.Text = aB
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
				local aE, aF = _pc(C.JSONDecode, C, aD)
				if aE and type(aF) == "table" and type(aF.data) == "table" then
					local aG = nil
					local aH = math.huge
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
						B:TeleportToPlaceInstance(game.PlaceId, aG, G)
						return _T
					end
				end
			end
			H:Notify({ Title = "Server Hop", Description = "No suitable public server found right now", Time = 4 })
			return _F
		end
		local function aA(aB)
			if ab.StatusLabel and ab.StatusLabel.SetText then
				ab.StatusLabel:SetText("Status: " .. _ts(aB))
			end
		end
		local function aB()
			local aC = ag()
			if not aC then
				return
			end
			local aD = workspace:FindFirstChild("Interactables") or workspace:FindFirstChild("Map") or workspace
			local aE, aF = nil, math.huge
			for _, aG in _ip(aD:GetDescendants()) do
				if aG:IsA("ProximityPrompt") and aG.Enabled then
					local aH = aG.Name == "OreProximityPrompt" or aG.ActionText == "Mine"
					if aH then
						local aI = aG.Parent
						local aJ = (aI and aI.Name) or ""
						local aK = next(W.MineOres) == nil
						if not aK then
							for aL, on in _pr(W.MineOres) do
								if on and aJ:lower():find(aL:lower():gsub(" ore", ""), 1, _T) then
									aK = _T
									break
								end
							end
						end
						if aK and aI then
							local aL = aI:IsA("BasePart") and aI.Position
								or (aI:IsA("Model") and aI:GetPivot().Position)
							if aL then
								local d = (aL - aC.Position).Magnitude
								if d < aF then
									aF = d
									aE = aG
								end
							end
						end
					end
				end
			end
			if aE then
				aA("Mining " .. _ts(aE.Parent and aE.Parent.Name or "Ore"))
				ap(aE.Parent)
				_tkw(0.12)
				an(aE)
				_tkw(W.MineDelay)
			else
				aA("No ores found in range")
				if W.MineServerHop then
					az(W.HopMode)
				end
			end
		end
		local function aC()
			local aD = ag()
			if not aD then
				return
			end
			local aE, aF = nil, math.huge
			for _, aG in _ip(workspace:GetDescendants()) do
				if aG:IsA("ProximityPrompt") and aG.Enabled then
					local aH = (aG.Parent and aG.Parent.Name) or ""
					if aH:lower():find("chest", 1, _T) or aG.ObjectText:lower():find("chest", 1, _T) then
						local aI = aG.Parent and aG.Parent:GetAttribute("OwnedUntil")
						if not (W.HideLockedChests and aI and _tn(aI) and _tn(aI) > workspace:GetServerTimeNow()) then
							local aJ = next(W.ChestTiers) == nil
							if not aJ then
								for aK, on in _pr(W.ChestTiers) do
									if on and aH:lower():find(aK:lower(), 1, _T) then
										aJ = _T
										break
									end
								end
							end
							if aJ and aG.Parent then
								local aK = aG.Parent:IsA("BasePart") and aG.Parent.Position
									or (aG.Parent:IsA("Model") and aG.Parent:GetPivot().Position)
								if aK then
									local d = (aK - aD.Position).Magnitude
									if d < aF then
										aF = d
										aE = aG
									end
								end
							end
						end
					end
				end
			end
			if aE then
				aA("Opening " .. _ts(aE.Parent and aE.Parent.Name or "Chest"))
				ap(aE.Parent)
				_tkw(0.15)
				an(aE)
			end
		end
		local aD = H:CreateWindow({
			Title = "KATALYST",
			SubTitle = "MASHLE ACADEMY",
			ConfigFolder = "KatalystHub_Mashle_Academy",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		aD:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Mashle Academy Full Premium Hub (KatalystUI)",
				"Mob / Boss / Mining / Chest / Relic / Bounty Farms & Priority Runner",
				"Auto Quests, Magic Marks, Detention (Mash Fight), Living Forge & Expeditions",
				"Auto Parry, Academy/Mob/World ESP, Waygates, Alts & Server Browser",
			},
		})
		local aE = aD:AddCategory("Main")
		local aF = aE:AddTab("Farm", "swords")
		local aG = aF:AddSubTab("Mobs & Bosses", "skull")
		local aH = aF:AddSubTab("Mining & Plants", "pickaxe")
		local aI = aF:AddSubTab("Chests & Items", "package")
		local aJ = aF:AddSubTab("Priority", "list-ordered")
		local aK = aE:AddTab("Progression", "sparkles")
		local aL = aK:AddSubTab("Quests", "scroll")
		local aM = aK:AddSubTab("Marks & Stats", "flame")
		local aN = aK:AddSubTab("Expeditions & Forge", "hammer")
		local aO = aK:AddSubTab("Relic & Bounties", "crown")
		local aP = aD:AddCategory("Combat & Visuals")
		local aQ = aP:AddTab("Combat", "shield")
		local aR = aP:AddTab("ESP", "eye")
		local aS = aD:AddCategory("Misc")
		local aT = aS:AddTab("Travel & Movement", "compass")
		local aU = aS:AddTab("Lobby & Alts", "users")
		local aV = aS:AddTab("Server & Utility", "sliders")
		do
			local aW = aG:AddGroupbox("Mob Farm", "swords")
			ab.StatusLabel = aW:AddLabel("Status: Idle")
			aW:AddDropdown("MobPicks", {
				Text = "Target Mobs",
				Description = "Leave empty to target any nearby mob",
				Values = J,
				Multi = _T,
				Default = {},
				Callback = function(v)
					W.MobPicks = type(v) == "table" and v or {}
				end,
			})
			aW:AddButton({
				Text = "Refresh Nearby Mobs",
				Description = "Lists live mobs around the map",
				Callback = function()
					local aX = {}
					for _, m in _ip(J) do
						aX[m] = _T
					end
					for _, m in _ip(ar()) do
						aX[m.Name] = _T
					end
					local aY = {}
					for k in _pr(aX) do
						_tin(aY, k)
					end
					table.sort(aY)
					if H.Options.MobPicks and H.Options.MobPicks.SetValues then
						H.Options.MobPicks:SetValues(aY)
					end
					H:Notify({ Title = "Mob List", Description = _sf("Loaded %d mob entries", #aY), Time = 3 })
				end,
			})
			aW:AddDropdown("FarmPosition", {
				Text = "Farm Position",
				Values = { "Behind", "Above", "Below" },
				Default = "Behind",
				Callback = function(v)
					W.FarmPosition = _ts(v or "Behind")
				end,
			})
			aW:AddSlider("FarmDist", {
				Text = "Distance",
				Default = 5,
				Min = 1,
				Max = 15,
				Decimals = 0,
				Callback = function(v)
					W.FarmDist = _tn(v) or 5
				end,
			})
			aW:AddToggle("MobFarm", {
				Text = "Mob Farm",
				Description = "Farms the mobs you pick, going to where they spawn",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("MobFarm", 0.1, function()
							local aY = ah()
							local aZ = ag()
							if not aY or not aZ or aY.Health <= 0 then
								return
							end
							if
								W.WaitUnder
								and aY.MaxHealth > 0
								and (aY.Health / aY.MaxHealth) * 100 <= W.RetreatAtHp
							then
								aZ.CFrame = aZ.CFrame + _vn(0, W.WaitUnderDepth, 0)
								aA("Healing safely (" .. _mf((aY.Health / aY.MaxHealth) * 100) .. "%)")
								return
							end
							local a0 = av(W.MobPicks, _F)
							if a0 then
								local a3 = a0:FindFirstChild("HumanoidRootPart") or a0.PrimaryPart
								if a3 then
									aA("Fighting " .. a0.Name)
									ap(as(a3))
									at(a0)
								end
							else
								aA("Waiting for mobs...")
							end
						end)
					else
						W.MobFarm = _F
						ad("MobFarm")
						aA("Idle")
					end
				end,
			})
			aW:AddToggle("InstaKill", {
				Text = "Insta Kill",
				Description = "Kills mobs outright once they're under the health you set",
				Default = _F,
				Callback = function(v)
					W.InstaKill = v
				end,
			})
			aW:AddSlider("InstaKillThreshold", {
				Text = "Insta Kill Below %",
				Default = 25,
				Min = 5,
				Max = 95,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					W.InstaKillThreshold = _tn(v) or 25
				end,
			})
			aW:AddToggle("WaitUnder", {
				Text = "Wait Up High When Low",
				Description = "Waits safely when health drops under Retreat %",
				Default = _F,
				Callback = function(v)
					W.WaitUnder = v
				end,
			})
		end
		do
			local aW = aG:AddGroupbox("Boss Farm & Skills", "crown")
			aW:AddDropdown("BossPicks", {
				Text = "Target Bosses",
				Description = "Leave empty to target any live boss",
				Values = K,
				Multi = _T,
				Default = {},
				Callback = function(v)
					W.BossPicks = type(v) == "table" and v or {}
				end,
			})
			aW:AddToggle("BossFarm", {
				Text = "Boss Farm",
				Description = "Hunts selected world bosses",
				Default = _F,
				Callback = function(aX)
					if aX then
						local aY = os.clock()
						ae("BossFarm", 0.12, function()
							local aZ = av(W.BossPicks, _T)
							if aZ then
								aY = os.clock()
								local a0 = aZ:FindFirstChild("HumanoidRootPart") or aZ.PrimaryPart
								if a0 then
									aA("Boss Farm: " .. aZ.Name)
									ap(as(a0))
									at(aZ)
								end
							else
								aA("Waiting for boss...")
								if W.BossHop and os.clock() - aY >= W.BossHopWait then
									aY = os.clock()
									az(W.HopMode)
								end
							end
						end)
					else
						W.BossFarm = _F
						ad("BossFarm")
						aA("Idle")
					end
				end,
			})
			aW:AddToggle("BossHop", {
				Text = "Boss Hop",
				Description = "Hops servers when none of your bosses are up",
				Default = _F,
				Callback = function(v)
					W.BossHop = v
				end,
			})
			aW:AddSlider("BossHopWait", {
				Text = "Hop After (s)",
				Default = 45,
				Min = 10,
				Max = 180,
				Decimals = 0,
				Suffix = "s",
				Callback = function(v)
					W.BossHopWait = _tn(v) or 45
				end,
			})
			aW:AddDivider()
			aW:AddToggle("AutoSkills", {
				Text = "Auto Skills",
				Description = "Your magic and hotbar skills as they come off cooldown",
				Default = _F,
				Callback = function(v)
					W.AutoSkills = v
				end,
			})
			aW:AddToggle("AutoWeaponCrit", {
				Text = "Auto Weapon Critical",
				Description = "Your weapon's critical the moment it's ready",
				Default = _F,
				Callback = function(v)
					W.AutoWeaponCrit = v
				end,
			})
			aW:AddToggle("AutoHealPotion", {
				Text = "Auto Health Potion / Creampuff",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoHealPotion", 1.2, function()
							local aY = ah()
							if not aY or aY.MaxHealth <= 0 then
								return
							end
							if (aY.Health / aY.MaxHealth) * 100 <= W.HealPotionHp then
								local bp = G and G:FindFirstChild("Backpack")
								if bp then
									for _, aZ in _ip(bp:GetChildren()) do
										if
											aZ:IsA("Tool")
											and (
												aZ.Name:lower():find("health potion", 1, _T)
												or aZ.Name:lower():find("creampuff", 1, _T)
											)
										then
											aY:EquipTool(aZ)
											aZ:Activate()
											break
										end
									end
								end
							end
						end)
					else
						W.AutoHealPotion = _F
						ad("AutoHealPotion")
					end
				end,
			})
			aW:AddSlider("HealPotionHp", {
				Text = "Heal Under %",
				Default = 45,
				Min = 10,
				Max = 90,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					W.HealPotionHp = _tn(v) or 45
				end,
			})
		end
		do
			local aW = aH:AddGroupbox("Auto Mining", "pickaxe")
			aW:AddDropdown("MineOres", {
				Text = "Target Ores",
				Description = "Leave empty to mine any ore vein",
				Values = L,
				Multi = _T,
				Default = {},
				Callback = function(v)
					W.MineOres = type(v) == "table" and v or {}
				end,
			})
			aW:AddToggle("AutoMine", {
				Text = "Auto Mine",
				Description = "Walks or teleports to ores and mines them",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoMine", 0.35, aB)
					else
						W.AutoMine = _F
						ad("AutoMine")
						aA("Idle")
					end
				end,
			})
			aW:AddSlider("MineDelay", {
				Text = "Mine Wait (s)",
				Default = 0.3,
				Min = 0.1,
				Max = 2.0,
				Decimals = 2,
				Suffix = "s",
				Callback = function(v)
					W.MineDelay = _tn(v) or 0.25
				end,
			})
			aW:AddToggle("MineServerHop", {
				Text = "Server Hop When No Ores",
				Description = "Hops once there's nothing left to mine in this server",
				Default = _F,
				Callback = function(v)
					W.MineServerHop = v
				end,
			})
			aW:AddToggle("AutoExchange", {
				Text = "Auto Exchange at Oge",
				Description = "Trades ores at Supplier, Oge",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoExchange", 5.0, function()
							local aY = aq("Oge", workspace)
							if aY then
								ap(aY)
								local pr = aY:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									an(pr)
								end
							end
							ak("ExchangeOre")
						end)
					else
						W.AutoExchange = _F
						ad("AutoExchange")
					end
				end,
			})
			aW:AddToggle("AutoCraftKeys", {
				Text = "Craft Iron Into Keys",
				Description = "3 Iron makes a key when you're short",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoCraftKeys", 6.0, function()
							ak("CraftKey", "Key")
						end)
					else
						W.AutoCraftKeys = _F
						ad("AutoCraftKeys")
					end
				end,
			})
		end
		do
			local aW = aH:AddGroupbox("Plants & Gathering", "wheat")
			aW:AddDropdown("GatherPlants", {
				Text = "Target Plants",
				Values = M,
				Multi = _T,
				Default = {},
				Callback = function(v)
					W.GatherPlants = type(v) == "table" and v or {}
				end,
			})
			aW:AddToggle("AutoGather", {
				Text = "Auto Gather Plants",
				Description = "Picks Turnip Root, Frost Berry, Cactus, Solar Pollen",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoGather", 0.5, function()
							local aY = ag()
							if not aY then
								return
							end
							local aZ, a0 = nil, math.huge
							for _, a3 in _ip(workspace:GetDescendants()) do
								if
									a3:IsA("ProximityPrompt")
									and a3.Enabled
									and a3.ActionText == "Gather"
									and a3.Parent
								then
									local a4 = a3.Parent.Name:lower()
									local ok = next(W.GatherPlants) == nil
									if not ok then
										for pl, on in _pr(W.GatherPlants) do
											if on and a4:find(pl:lower(), 1, _T) then
												ok = _T
												break
											end
										end
									end
									if ok then
										local a5 = a3.Parent:IsA("BasePart") and a3.Parent.Position
											or (a3.Parent:IsA("Model") and a3.Parent:GetPivot().Position)
										if a5 then
											local d = (a5 - aY.Position).Magnitude
											if d < a0 then
												a0 = d
												aZ = a3
											end
										end
									end
								end
							end
							if aZ then
								ap(aZ.Parent)
								_tkw(0.1)
								an(aZ)
							elseif W.PlantServerHop then
								az(W.HopMode)
							end
						end)
					else
						W.AutoGather = _F
						ad("AutoGather")
					end
				end,
			})
			aW:AddToggle("PlantServerHop", {
				Text = "Server Hop When No Plants",
				Default = _F,
				Callback = function(v)
					W.PlantServerHop = v
				end,
			})
		end
		do
			local aW = aI:AddGroupbox("Chest Farm", "package")
			aW:AddDropdown("ChestTiers", {
				Text = "Chest Tiers",
				Description = "Leave empty for every chest",
				Values = N,
				Multi = _T,
				Default = {},
				Callback = function(v)
					W.ChestTiers = type(v) == "table" and v or {}
				end,
			})
			aW:AddToggle("HideLockedChests", {
				Text = "Skip Owner-Locked Chests",
				Default = _T,
				Callback = function(v)
					W.HideLockedChests = v
				end,
			})
			aW:AddToggle("ChestFarm", {
				Text = "Auto Chest Farm",
				Description = "Walks to chests and opens them",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("ChestFarm", 0.5, aC)
					else
						W.ChestFarm = _F
						ad("ChestFarm")
						aA("Idle")
					end
				end,
			})
		end
		do
			local aW = aI:AddGroupbox("Pouch, Drops & Injuries", "heart-pulse")
			aW:AddToggle("AutoCollectDrops", {
				Text = "Auto Collect Drops",
				Description = "Picks up loot bags and dropped items nearby",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoCollectDrops", 0.6, function()
							local aY = ag()
							if not aY then
								return
							end
							for _, aZ in _ip(workspace:GetDescendants()) do
								if aZ:IsA("ProximityPrompt") and aZ.Enabled and aZ.Parent then
									local a0 = (aZ.Parent.Name .. " " .. aZ.ObjectText):lower()
									if a0:find("drop", 1, _T) or a0:find("loot", 1, _T) or a0:find("bag", 1, _T) then
										local a3 = aZ.Parent:IsA("BasePart") and aZ.Parent.Position
											or (aZ.Parent:IsA("Model") and aZ.Parent:GetPivot().Position)
										if a3 and (a3 - aY.Position).Magnitude <= 120 then
											ap(aZ.Parent)
											an(aZ)
											break
										end
									end
								end
							end
						end)
					else
						W.AutoCollectDrops = _F
						ad("AutoCollectDrops")
					end
				end,
			})
			aW:AddToggle("AutoStorePouch", {
				Text = "Auto Store Pouch",
				Description = "Puts your pouch in storage, safe from knocks",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoStorePouch", _mx(5, W.StoreEverySeconds), function()
							ak("StorePouch")
						end)
					else
						W.AutoStorePouch = _F
						ad("AutoStorePouch")
					end
				end,
			})
			aW:AddSlider("StoreEverySeconds", {
				Text = "Store Interval (s)",
				Default = 60,
				Min = 10,
				Max = 300,
				Decimals = 0,
				Suffix = "s",
				Callback = function(v)
					W.StoreEverySeconds = _tn(v) or 60
				end,
			})
			aW:AddButton({
				Text = "Store Pouch Now",
				Callback = function()
					ak("StorePouch")
				end,
			})
			aW:AddToggle("AutoCureInjuries", {
				Text = "Auto Cure Injuries",
				Description = "Pays the doctor 50 silver per injury when injured",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoCureInjuries", 4.0, function()
							local aY = am("Injuries")
							if
								aY and (
									(type(aY) == "number" and aY > 0) or (
										_tf(aY) == "Instance" and #aY:GetChildren() > 0
									)
								)
							then
								local aZ = aq("Doctor", workspace)
								if aZ then
									ap(aZ)
									local pr = aZ:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pr then
										an(pr)
									end
								end
								ak("CureInjury")
							end
						end)
					else
						W.AutoCureInjuries = _F
						ad("AutoCureInjuries")
					end
				end,
			})
			aW:AddButton({
				Text = "Go To Nearest Doctor",
				Callback = function()
					local aX = aq("Doctor", workspace)
					if aX then
						ap(aX)
					else
						H:Notify({ Title = "Doctor", Description = "No doctor found on the map", Time = 3 })
					end
				end,
			})
		end
		do
			local aW = aJ:AddGroupbox("Priority Farm Runner", "list-ordered")
			aW:AddDropdown("PriorityOrder", {
				Text = "Priority List",
				Description = "Runs the first farm in your list that has something to do",
				Values = { "Relic Event", "Boss Farm", "Chest Farm", "Magic Mark Farm", "Mining", "Mob Farm" },
				Multi = _T,
				Default = { ["Boss Farm"] = _T, ["Chest Farm"] = _T, ["Mob Farm"] = _T },
				Callback = function(v)
					if type(v) == "table" then
						local aX = {}
						for k, on in _pr(v) do
							if on then
								_tin(aX, k)
							end
						end
						if #aX > 0 then
							W.PriorityOrder = aX
						end
					end
				end,
			})
			aW:AddToggle("PriorityEnabled", {
				Text = "Enable Priority Runner",
				Default = _F,
				Callback = function(aX)
					if aX then
						local aY = os.clock()
						ae("PriorityEnabled", 0.25, function()
							if W.BreakEveryMinutes > 0 and (os.clock() - aY) >= W.BreakEveryMinutes * 60 then
								aA("Taking scheduled break...")
								_tkw(W.BreakDurationMinutes * 60)
								aY = os.clock()
								return
							end
							for _, aZ in _ip(W.PriorityOrder) do
								if aZ == "Boss Farm" then
									local b = av(W.BossPicks, _T)
									if b then
										local br = b:FindFirstChild("HumanoidRootPart") or b.PrimaryPart
										if br then
											aA("Priority: Boss (" .. b.Name .. ")")
											ap(as(br))
											at(b)
											return
										end
									end
								elseif aZ == "Chest Farm" then
									local a0 = aq("Chest", workspace)
									if a0 then
										aC()
										return
									end
								elseif aZ == "Mining" then
									aB()
									return
								elseif aZ == "Mob Farm" then
									local m = av(W.MobPicks, _F)
									if m then
										local mr = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
										if mr then
											aA("Priority: Mob (" .. m.Name .. ")")
											ap(as(mr))
											at(m)
											return
										end
									end
								end
							end
						end)
					else
						W.PriorityEnabled = _F
						ad("PriorityEnabled")
						aA("Idle")
					end
				end,
			})
			aW:AddSlider("BreakEveryMinutes", {
				Text = "Break Every (min)",
				Description = "0 = never",
				Default = 0,
				Min = 0,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					W.BreakEveryMinutes = _tn(v) or 0
				end,
			})
			aW:AddSlider("BreakDurationMinutes", {
				Text = "Break Length (min)",
				Default = 5,
				Min = 1,
				Max = 30,
				Decimals = 0,
				Callback = function(v)
					W.BreakDurationMinutes = _tn(v) or 5
				end,
			})
		end
		do
			local aW = aL:AddGroupbox("Story, Side & Guild Quests", "scroll")
			ab.QuestLabel = aW:AddLabel("Quest: -")
			ab.DailyLabel = aW:AddLabel("Dailies reset in: -")
			aW:AddToggle("AutoMainQuest", {
				Text = "Auto Main Quest",
				Description = "Works through the main story and hands in completed quests",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoMainQuest", 1.5, function()
							local aY = _ts(am("Quests.CurrentMainQuest", ""))
							if ab.QuestLabel then
								ab.QuestLabel:SetText("Quest: " .. (#aY > 0 and aY or "-"))
							end
							if #aY > 0 then
								ak("CompleteQuest", 8, aY)
							end
							local aZ = aq("QuestMarker", workspace) or aq("ObjectivePoint", workspace)
							if aZ then
								ap(aZ)
								local pr = aZ:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									an(pr)
								end
							end
						end)
					else
						W.AutoMainQuest = _F
						ad("AutoMainQuest")
					end
				end,
			})
			aW:AddButton({
				Text = "Go To Main Quest",
				Callback = function()
					local aX = aq("QuestMarker", workspace) or aq("ObjectivePoint", workspace)
					if aX then
						ap(aX)
					else
						H:Notify({ Title = "Main Quest", Description = "No active quest marker found", Time = 3 })
					end
				end,
			})
			aW:AddToggle("AutoSideQuests", {
				Text = "Auto Side & Daily Quests",
				Description = "Takes and completes side and daily quests",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoSideQuests", 2.0, function()
							local aY = _ts(am("Quests.CurrentQuest", ""))
							if #aY > 0 then
								ak("CompleteQuest", 8, aY)
							else
								ak("TakeQuest", 8, "The Ravager")
							end
							local aZ = _tn(G and G:GetAttribute("DailyQuestResetAt"))
							if aZ and ab.DailyLabel then
								local a0 = _mx(0, _mf(aZ - workspace:GetServerTimeNow()))
								ab.DailyLabel:SetText(_sf("Dailies reset in: %dm %ds", _mf(a0 / 60), a0 % 60))
							end
						end)
					else
						W.AutoSideQuests = _F
						ad("AutoSideQuests")
					end
				end,
			})
			aW:AddToggle("AutoGuildHunts", {
				Text = "Auto Guild Hunts",
				Description = "Takes, hunts and hands in guild hunts",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoGuildHunts", 2.5, function()
							local aY = am("GuildID")
							if aY then
								ak("GuildHuntAction", "Claim")
								ak("GuildHuntAction", "Accept")
							end
						end)
					else
						W.AutoGuildHunts = _F
						ad("AutoGuildHunts")
					end
				end,
			})
		end
		do
			local aW = aM:AddGroupbox("Magic Marks & Mastery", "flame")
			aW:AddToggle("AutoMarkFarm", {
				Text = "Magic Mark Farm",
				Description = "Hunts mark progression targets until your next Magic Mark",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoMarkFarm", 0.2, function()
							local aY = { "Monarch of Frost", "Treant", "Mushroom King", "Exalted Justice" }
							for _, aZ in _ip(aY) do
								local a0 = av({ [aZ] = _T }, _F)
								if a0 then
									local mr = a0:FindFirstChild("HumanoidRootPart") or a0.PrimaryPart
									if mr then
										aA("Mark Farm: " .. a0.Name)
										ap(as(mr))
										at(a0)
										return
									end
								end
							end
						end)
					else
						W.AutoMarkFarm = _F
						ad("AutoMarkFarm")
						aA("Idle")
					end
				end,
			})
			aW:AddToggle("AutoMagicTrials", {
				Text = "Auto Magic Trials (1 & 2)",
				Description = "Fights your magic trainer's trials for Mark Awakening & Secondth",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoMagicTrials", 1.5, function()
							local aY = am("MarkAwakened", _F)
							local aZ = _tn(am("MagicMarks", 0)) or 0
							local a0 = _tn(am("MagicMastery", 0)) or 0
							if not aY then
								ak("TakeQuest", 8, "MagicTrial1")
							elseif aZ >= 2 and a0 >= 200 then
								ak("TakeQuest", 8, "MagicTrial2")
							end
						end)
					else
						W.AutoMagicTrials = _F
						ad("AutoMagicTrials")
					end
				end,
			})
			aW:AddToggle("AutoSecondth", {
				Text = "Auto Unleash Secondth",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoSecondth", 3.0, function()
							local aY = _tn(am("MagicMarks", 0)) or 0
							local aZ = _tn(am("MagicMastery", 0)) or 0
							if aY >= 2 and aZ >= 200 and not am("SecondthReleased", _F) then
								ao(Enum.KeyCode.G, 0.05)
							end
						end)
					else
						W.AutoSecondth = _F
						ad("AutoSecondth")
					end
				end,
			})
			aW:AddToggle("AutoMasteryScroll", {
				Text = "Auto Use Scroll of Mastery",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoMasteryScroll", 3.0, function()
							local bp = G and G:FindFirstChild("Backpack")
							local aY = ah()
							if bp and aY then
								for _, aZ in _ip(bp:GetChildren()) do
									if aZ:IsA("Tool") and aZ.Name:lower():find("scroll of mastery", 1, _T) then
										aY:EquipTool(aZ)
										aZ:Activate()
										break
									end
								end
							end
						end)
					else
						W.AutoMasteryScroll = _F
						ad("AutoMasteryScroll")
					end
				end,
			})
		end
		do
			local aW = aM:AddGroupbox("Stats, Weapons & Power", "trending-up")
			aW:AddDropdown("StatPicks", {
				Text = "Stats To Raise",
				Values = T,
				Multi = _T,
				Default = { Strength = _T, Agility = _T, MagicPower = _T },
				Callback = function(v)
					W.StatPicks = type(v) == "table" and v or {}
				end,
			})
			aW:AddToggle("AutoLevelStats", {
				Text = "Auto Level Up Stats",
				Description = "Spends your stat points evenly across picks",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoLevelStats", 2.0, function()
							for aY, on in _pr(W.StatPicks) do
								if on then
									ak("UpgradeStat", aY, 1)
								end
							end
						end)
					else
						W.AutoLevelStats = _F
						ad("AutoLevelStats")
					end
				end,
			})
			aW:AddSlider("PowerOutput", {
				Text = "Power Output %",
				Default = 100,
				Min = 10,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					W.PowerOutput = _tn(v) or 100
					ak("AdjustPowerOutput", 0.3, W.PowerOutput)
				end,
			})
			aW:AddButton({
				Text = "Upgrade Equipped Weapon",
				Callback = function()
					ak("UpgradeWeapon", 2)
				end,
			})
			aW:AddButton({
				Text = "Ascend Weapon",
				Callback = function()
					ak("AscendWeapon")
				end,
			})
			aW:AddButton({
				Text = "Upgrade Broom",
				Callback = function()
					ak("UpgradeBroom")
				end,
			})
		end
		do
			local aW = aN:AddGroupbox("Expeditions & Living Forge", "hammer")
			ab.ForgeLabel = aW:AddLabel("Forge: Idle")
			aW:AddDropdown("ExpeditionPicks", {
				Text = "Expedition Regions",
				Description = "Tundra needs Rank A",
				Values = R,
				Multi = _T,
				Default = { Forest = _T, Desert = _T },
				Callback = function(v)
					W.ExpeditionPicks = type(v) == "table" and v or {}
				end,
			})
			aW:AddToggle("AutoExpedition", {
				Text = "Auto Expedition",
				Description = "Starts expeditions at The Shipwright and clears waves",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoExpedition", 1.5, function()
							local aY = workspace:FindFirstChild("Expeditions")
							if aY and #aY:GetChildren() > 0 then
								local m = av(nil, _F)
								if m then
									local mr = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
									if mr then
										ap(as(mr))
										at(m)
									end
								end
							else
								local aZ = aq("Shipwright", workspace)
								if aZ then
									ap(aZ)
									local pr = aZ:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pr then
										an(pr)
									end
								end
								for a0, on in _pr(W.ExpeditionPicks) do
									if on then
										ak("StartExpedition", a0)
										break
									end
								end
							end
						end)
					else
						W.AutoExpedition = _F
						ad("AutoExpedition")
					end
				end,
			})
			aW:AddToggle("AutoLivingForge", {
				Text = "Auto Living Forge (99 Coal)",
				Description = "Turns 99 Coal into Obsidian at the God of Forge in Hell",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoLivingForge", 3.0, function()
							local aY = aq("God of Forge", workspace)
							if aY then
								if ab.ForgeLabel then
									ab.ForgeLabel:SetText("Forge: Visiting God of Forge")
								end
								ap(aY)
								local pr = aY:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									an(pr)
								end
							elseif ab.ForgeLabel then
								ab.ForgeLabel:SetText("Forge: God of Forge not loaded")
							end
						end)
					else
						W.AutoLivingForge = _F
						ad("AutoLivingForge")
					end
				end,
			})
		end
		do
			local aW = aO:AddGroupbox("Relic Event & Player Bounties", "crown")
			ab.BountyLabel = aW:AddLabel("Bounties: Idle")
			aW:AddToggle("AutoRelicFarm", {
				Text = "Auto Relic Farm",
				Description = "Joins the relic event and brings relics back to base",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoRelicFarm", 0.5, function()
							local aY = workspace:GetAttribute("ActivePvPEvent")
								or (G and G:GetAttribute("ActivePvPEvent"))
							if not aY and W.AutoJoinRelic then
								ak("JoinEvent", "Relic")
							end
							local aZ = workspace:FindFirstChild("EventMarkerModel", _T)
								or workspace:FindFirstChild("EventMarker", _T)
							if aZ then
								ap(aZ)
								local pr = aZ:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									an(pr)
								end
							elseif W.RelicServerHop then
								az(W.HopMode)
							end
						end)
					else
						W.AutoRelicFarm = _F
						ad("AutoRelicFarm")
					end
				end,
			})
			aW:AddToggle("AutoJoinRelic", {
				Text = "Auto Join Relic Event",
				Default = _F,
				Callback = function(v)
					W.AutoJoinRelic = v
				end,
			})
			aW:AddToggle("RelicServerHop", {
				Text = "Relic Event Server Hop",
				Default = _F,
				Callback = function(v)
					W.RelicServerHop = v
				end,
			})
			aW:AddDivider()
			aW:AddToggle("AutoPlayerBounty", {
				Text = "Auto Player Bounty",
				Description = "Takes bounties from Arrow, hunts targets and grips skulls",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoPlayerBounty", 0.35, function()
							local aY = G and G:FindFirstChild("BountyObject", _T)
							local aZ = aY and aY:IsA("ObjectValue") and aY.Value
							if not aZ then
								ak("TakeBounty", 5, "FindActiveBounty")
								if ab.BountyLabel then
									ab.BountyLabel:SetText("Bounties: Searching...")
								end
								return
							end
							if aZ:IsA("Player") and aZ.Character then
								if not W.BountyHuntFriends and G:IsFriendsWith(aZ.UserId) then
									ak("TakeBounty", 5, "Clear", aZ.Name)
									return
								end
								local a0 = aZ.Character:FindFirstChild("HumanoidRootPart")
								local a3 = aZ.Character:FindFirstChildOfClass("Humanoid")
								if a0 and a3 and a3.Health > 0 then
									if ab.BountyLabel then
										ab.BountyLabel:SetText("Bounties: Hunting " .. aZ.Name)
									end
									ap(a0.CFrame * _cf(0, 0, 4))
									at(aZ.Character)
								end
							end
						end)
					else
						W.AutoPlayerBounty = _F
						ad("AutoPlayerBounty")
					end
				end,
			})
			aW:AddToggle("BountyHuntFriends", {
				Text = "Hunt Friends Too",
				Default = _F,
				Callback = function(v)
					W.BountyHuntFriends = v
				end,
			})
			aW:AddToggle("AutoTurnInSkulls", {
				Text = "Auto Turn In Skulls (Maria)",
				Description = "Takes held skulls to The Serpent, Maria",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoTurnInSkulls", 5.0, function()
							local aY = aq("Maria", workspace)
							if aY then
								ap(aY)
								local pr = aY:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pr then
									an(pr)
								end
							end
						end)
					else
						W.AutoTurnInSkulls = _F
						ad("AutoTurnInSkulls")
					end
				end,
			})
		end
		do
			local aW = aQ:AddGroupbox("Auto Parry", "shield")
			local aX = aW:AddToggle("AutoParry", {
				Text = "Auto Parry",
				Description = "Parries incoming melee swings and dashes unparryables",
				Default = _F,
				Callback = function(aY)
					W.AutoParry = aY
					ad("AutoParry")
					if aY then
						local aZ = 0
						X.AutoParry = u.Heartbeat:Connect(function()
							local a0 = ag()
							local a3 = af()
							if not a0 or not a3 then
								return
							end
							if os.clock() - aZ < 0.25 then
								return
							end
							local a4 = _F
							for _, a5 in _ip(j:GetPlayers()) do
								if a5 ~= G and a5.Character then
									local r = a5.Character:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - a0.Position).Magnitude <= W.ParryRange then
										local h = a5.Character:FindFirstChildOfClass("Humanoid")
										local a6 = h and h:GetPlayingAnimationTracks() or {}
										if #a6 > 0 then
											if W.ParryFace then
												a0.CFrame = _CF.lookAt(
													a0.Position,
													_vn(r.Position.X, a0.Position.Y, r.Position.Z)
												)
											end
											a4 = _T
											break
										end
									end
								end
							end
							if not a4 then
								for _, a5 in _ip(ar()) do
									local r = a5:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - a0.Position).Magnitude <= W.ParryRange then
										if
											a5:GetAttribute("NPCAttackActive") or a5:GetAttribute("UnparryableCharging")
										then
											if a5:GetAttribute("UnparryableCharging") and W.ParryDodge then
												ao(Enum.KeyCode.Q, 0.04)
												aZ = os.clock()
												return
											end
											a4 = _T
											break
										end
									end
								end
							end
							if a4 then
								aZ = os.clock()
								_tkd(_mx(0, W.ParryLeadMs) / 1000, function()
									if W.AutoParry then
										ak("UpdateCharacterState", 0.01, "Blocking", _T)
										ao(Enum.KeyCode.F, 0.14)
										ak("UpdateCharacterState", 0.01, "Blocking", _F)
										if W.ParryPunish then
											_tkw(0.06)
											at(nil)
										end
									end
								end)
							end
						end)
					end
				end,
			})
			H:BindKeybind(aX, { Default = Enum.KeyCode.P })
			aW:AddSlider("ParryRange", {
				Text = "Parry Range",
				Default = 18,
				Min = 6,
				Max = 40,
				Decimals = 0,
				Callback = function(v)
					W.ParryRange = _tn(v) or 18
				end,
			})
			aW:AddSlider("ParryLeadMs", {
				Text = "Timing Offset (ms)",
				Default = 60,
				Min = 0,
				Max = 300,
				Decimals = 0,
				Suffix = " ms",
				Callback = function(v)
					W.ParryLeadMs = _tn(v) or 60
				end,
			})
			aW:AddToggle("ParryDodge", {
				Text = "Dash Unparryable Hits",
				Default = _T,
				Callback = function(v)
					W.ParryDodge = v
				end,
			})
			aW:AddToggle("ParryFace", {
				Text = "Face Attacker",
				Default = _T,
				Callback = function(v)
					W.ParryFace = v
				end,
			})
			aW:AddToggle("ParryPunish", {
				Text = "Auto Punish",
				Default = _T,
				Callback = function(v)
					W.ParryPunish = v
				end,
			})
		end
		do
			local aW = aQ:AddGroupbox("Detention & Combat Utility", "swords")
			ab.DetentionLabel = aW:AddLabel("Detention: Clear")
			aW:AddToggle("FightMash", {
				Text = "Fight Mash (Detention)",
				Description = "Fights Mash Burnedead if sent to Detention",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("FightMash", 0.12, function()
							local aY = av({ ["Mash Burnedead"] = _T }, _F)
							if aY then
								if ab.DetentionLabel then
									ab.DetentionLabel:SetText("Detention: Fighting Mash")
								end
								local mr = aY:FindFirstChild("HumanoidRootPart") or aY.PrimaryPart
								if mr then
									ap(as(mr))
									at(aY)
								end
							elseif ab.DetentionLabel then
								ab.DetentionLabel:SetText("Detention: Clear")
							end
						end)
					else
						W.FightMash = _F
						ad("FightMash")
					end
				end,
			})
			aW:AddToggle("AutoEscapeDetention", {
				Text = "Auto Escape Detention",
				Description = "Escapes Detention when HP drops under 25%",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoEscapeDetention", 0.8, function()
							local aY = ah()
							if aY and aY.MaxHealth > 0 and (aY.Health / aY.MaxHealth) * 100 <= 25 then
								if aq("Mash Burnedead", workspace) then
									ak("ChatCommand", "/return")
								end
							end
						end)
					else
						W.AutoEscapeDetention = _F
						ad("AutoEscapeDetention")
					end
				end,
			})
			aW:AddToggle("AutoRetreat", {
				Text = "Auto Retreat When Low",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("AutoRetreat", 0.5, function()
							local aY = ah()
							if aY and aY.MaxHealth > 0 and (aY.Health / aY.MaxHealth) * 100 <= W.RetreatAtHp then
								if W.RetreatPos then
									ap(W.RetreatPos)
								end
							end
						end)
					else
						W.AutoRetreat = _F
						ad("AutoRetreat")
					end
				end,
			})
			aW:AddSlider("RetreatAtHp", {
				Text = "Retreat At HP %",
				Default = 25,
				Min = 5,
				Max = 80,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					W.RetreatAtHp = _tn(v) or 25
				end,
			})
			aW:AddButton({
				Text = "Set Retreat Position",
				Callback = function()
					local aX = ag()
					if aX then
						W.RetreatPos = aX.CFrame
						H:Notify({
							Title = "Retreat",
							Description = _sf(
								"Retreat set: %.0f, %.0f, %.0f",
								aX.Position.X,
								aX.Position.Y,
								aX.Position.Z
							),
							Time = 3,
						})
					end
				end,
			})
			aW:AddButton({
				Text = "Clear Retreat Position",
				Callback = function()
					W.RetreatPos = nil
					H:Notify({ Title = "Retreat", Description = "Retreat position cleared", Time = 3 })
				end,
			})
			aW:AddToggle("AntiKnockback", {
				Text = "Anti Knockback / No Stun",
				Description = "Keeps moving even when stunned or knocked back",
				Default = _F,
				Callback = function(aX)
					W.AntiKnockback = aX
					ad("AntiKnockback")
					if aX then
						X.AntiKnockback = u.Stepped:Connect(function()
							local aY = ag()
							local aZ = ah()
							if aY then
								for _, a0 in _ip(aY:GetChildren()) do
									if a0:IsA("BodyVelocity") and a0.Name ~= "ZeroMashleFlyBV" then
										a0:Destroy()
									end
								end
							end
							if aZ then
								aZ.PlatformStand = _F
								if aZ.WalkSpeed < 16 then
									aZ.WalkSpeed = 16
								end
							end
						end)
					end
				end,
			})
		end
		do
			local aW = aR:AddGroupbox("Player ESP", "eye")
			aW:AddToggle("PlayerESP", {
				Text = "Player ESP",
				Description = "See all players through walls",
				Default = _F,
				Callback = function(aX)
					W.PlayerESP = aX
					if aX then
						ae("PlayerESP", 0.35, function()
							local aY = ag()
							if not aY then
								return
							end
							local aZ = am("Academy", "")
							for _, a0 in _ip(j:GetPlayers()) do
								if a0 ~= G and a0.Character then
									local r = a0.Character:FindFirstChild("HumanoidRootPart")
									local h = a0.Character:FindFirstChildOfClass("Humanoid")
									if r and h and h.Health > 0 then
										local a3 = _mf((r.Position - aY.Position).Magnitude)
										local a4 = a0:GetAttribute("Academy") or ""
										local a5 = W.HideSameAcademy and (#_ts(aZ) > 0) and (a4 == aZ)
										local a6 = (#W.SingleEspTarget > 0)
											and (a0.Name:lower() ~= W.SingleEspTarget:lower())
										if a3 <= W.EspMaxDist and not a5 and not a6 then
											local a7 = { a0.DisplayName }
											if W.ShowEspDistance then
												_tin(a7, _sf("[%dm]", a3))
											end
											if W.ShowEspHealth then
												_tin(a7, _sf("(%d/%d)", _mf(h.Health), _mf(h.MaxHealth)))
											end
											if W.ShowEspWeapon then
												local t = a0.Character:FindFirstChildOfClass("Tool")
												if t then
													_tin(a7, "[" .. t.Name .. "]")
												end
											end
											ay("plr_" .. a0.UserId, a0.Character, _tcc(a7, " "), W.PlayerESPColor)
										else
											aw("plr_" .. a0.UserId)
										end
									end
								end
							end
						end)
					else
						ad("PlayerESP")
						ax("plr_")
					end
				end,
			})
			aW:AddColorPicker("PlayerESPColor", {
				Text = "Player ESP Color",
				Default = _cr(80, 200, 255),
				Callback = function(c)
					W.PlayerESPColor = c
				end,
			})
			aW:AddToggle("HideSameAcademy", {
				Text = "Hide Own Academy",
				Default = _F,
				Callback = function(v)
					W.HideSameAcademy = v
				end,
			})
			aW:AddInput("SingleEspTarget", {
				Text = "Single Player Filter",
				Placeholder = "Username (optional)",
				Callback = function(v)
					W.SingleEspTarget = _ts(v or "")
				end,
			})
			aW:AddSlider("EspMaxDist", {
				Text = "ESP Max Distance",
				Default = 3000,
				Min = 200,
				Max = 10000,
				Decimals = 0,
				Callback = function(v)
					W.EspMaxDist = _tn(v) or 3000
				end,
			})
		end
		do
			local aW = aR:AddGroupbox("Mob & World ESP", "radar")
			aW:AddToggle("MobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(aX)
					W.MobESP = aX
					if aX then
						ae("MobESP", 0.45, function()
							local aY = ag()
							if not aY then
								return
							end
							for _, aZ in _ip(ar()) do
								local r = aZ:FindFirstChild("HumanoidRootPart") or aZ.PrimaryPart
								local h = aZ:FindFirstChildOfClass("Humanoid")
								if r and h then
									local a0 = _mf((r.Position - aY.Position).Magnitude)
									if a0 <= W.EspMaxDist then
										ay(
											"mob_" .. _ts(aZ:GetDebugId()),
											aZ,
											_sf("%s [%dm] (%d)", aZ.Name, a0, _mf(h.Health)),
											W.MobESPColor
										)
									end
								end
							end
						end)
					else
						ad("MobESP")
						ax("mob_")
					end
				end,
			})
			aW:AddColorPicker("MobESPColor", {
				Text = "Mob ESP Color",
				Default = _cr(255, 110, 90),
				Callback = function(c)
					W.MobESPColor = c
				end,
			})
			aW:AddToggle("ChestESP", {
				Text = "Chest ESP",
				Default = _F,
				Callback = function(aX)
					W.ChestESP = aX
					if aX then
						ae("ChestESP", 1.0, function()
							local aY = ag()
							if not aY then
								return
							end
							for _, aZ in _ip(workspace:GetDescendants()) do
								if
									aZ:IsA("ProximityPrompt")
									and aZ.Enabled
									and aZ.Parent
									and aZ.Parent.Name:lower():find("chest", 1, _T)
								then
									local p = aZ.Parent
									local a0 = p:IsA("BasePart") and p.Position
										or (p:IsA("Model") and p:GetPivot().Position)
									if a0 then
										local a3 = _mf((a0 - aY.Position).Magnitude)
										if a3 <= W.EspMaxDist then
											ay(
												"chest_" .. _ts(p:GetDebugId()),
												p,
												_sf("%s [%dm]", p.Name, a3),
												_cr(255, 215, 70)
											)
										end
									end
								end
							end
						end)
					else
						ad("ChestESP")
						ax("chest_")
					end
				end,
			})
			aW:AddToggle("OrePlantESP", {
				Text = "Ore & Plant ESP",
				Default = _F,
				Callback = function(aX)
					W.OrePlantESP = aX
					if aX then
						ae("OrePlantESP", 1.2, function()
							local aY = ag()
							if not aY then
								return
							end
							for _, aZ in _ip(workspace:GetDescendants()) do
								if
									aZ:IsA("ProximityPrompt")
									and aZ.Enabled
									and (aZ.Name == "OreProximityPrompt" or aZ.ActionText == "Mine" or aZ.ActionText == "Gather")
									and aZ.Parent
								then
									local p = aZ.Parent
									local a0 = p:IsA("BasePart") and p.Position
										or (p:IsA("Model") and p:GetPivot().Position)
									if a0 then
										local a3 = _mf((a0 - aY.Position).Magnitude)
										if a3 <= 1500 then
											local a4 = aZ.ActionText == "Gather" and _cr(110, 235, 130)
												or _cr(140, 190, 255)
											ay("ore_" .. _ts(p:GetDebugId()), p, _sf("%s [%dm]", p.Name, a3), a4)
										end
									end
								end
							end
						end)
					else
						ad("OrePlantESP")
						ax("ore_")
					end
				end,
			})
			aW:AddToggle("WaygateESP", {
				Text = "Waygate & Event ESP",
				Default = _F,
				Callback = function(aX)
					W.WaygateESP = aX
					if aX then
						ae("WaygateESP", 1.5, function()
							local aY = ag()
							if not aY then
								return
							end
							for _, wg in _ip(O) do
								local aZ = workspace:FindFirstChild(wg, _T)
								if aZ then
									local a0 = aZ:IsA("BasePart") and aZ.Position
										or (aZ:IsA("Model") and aZ:GetPivot().Position)
									if a0 then
										local a3 = _mf((a0 - aY.Position).Magnitude)
										ay("wg_" .. wg, aZ, _sf("%s [%dm]", wg, a3), _cr(185, 130, 255))
									end
								end
							end
						end)
					else
						ad("WaygateESP")
						ax("wg_")
					end
				end,
			})
		end
		do
			local aW = aT:AddGroupbox("Movement", "move")
			local aX = aW:AddToggle("Fly", {
				Text = "Fly",
				Default = _F,
				Callback = function(aY)
					W.Fly = aY
					ad("Fly")
					if ab.FlyBV then
						ab.FlyBV:Destroy()
						ab.FlyBV = nil
					end
					if ab.FlyBG then
						ab.FlyBG:Destroy()
						ab.FlyBG = nil
					end
					local aZ = ah()
					if aZ then
						aZ.PlatformStand = _F
					end
					if aY then
						X.Fly = u.RenderStepped:Connect(function()
							local a0 = ag()
							local h = ah()
							local a3 = workspace.CurrentCamera
							if not a0 or not h or not a3 then
								return
							end
							if not ab.FlyBV or not ab.FlyBV.Parent then
								local bv = _iw("BodyVelocity")
								bv.Name = "ZeroMashleFlyBV"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Parent = a0
								ab.FlyBV = bv
							end
							if not ab.FlyBG or not ab.FlyBG.Parent then
								local bg = _iw("BodyGyro")
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.Parent = a0
								ab.FlyBG = bg
							end
							h.PlatformStand = _T
							local a4 = _V3.zero
							if z:IsKeyDown(Enum.KeyCode.W) then
								a4 += a3.CFrame.LookVector
							end
							if z:IsKeyDown(Enum.KeyCode.S) then
								a4 -= a3.CFrame.LookVector
							end
							if z:IsKeyDown(Enum.KeyCode.D) then
								a4 += a3.CFrame.RightVector
							end
							if z:IsKeyDown(Enum.KeyCode.A) then
								a4 -= a3.CFrame.RightVector
							end
							if z:IsKeyDown(Enum.KeyCode.Space) then
								a4 += _vn(0, 1, 0)
							end
							if z:IsKeyDown(Enum.KeyCode.LeftShift) then
								a4 -= _vn(0, 1, 0)
							end
							ab.FlyBV.Velocity = a4.Magnitude > 0 and a4.Unit * W.FlySpeed or _V3.zero
							ab.FlyBG.CFrame = a3.CFrame
						end)
					end
				end,
			})
			H:BindKeybind(aX, { Default = Enum.KeyCode.Y })
			aW:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 95,
				Min = 20,
				Max = 350,
				Decimals = 0,
				Callback = function(v)
					W.FlySpeed = _tn(v) or 95
				end,
			})
			local aY = aW:AddToggle("Speedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(aZ)
					W.Speedhack = aZ
					ad("Speedhack")
					local a0 = ah()
					if aZ then
						X.Speedhack = u.Heartbeat:Connect(function()
							local h = ah()
							if h then
								h.WalkSpeed = W.WalkSpeed
							end
						end)
					elseif a0 then
						a0.WalkSpeed = 16
					end
				end,
			})
			H:BindKeybind(aY, { Default = Enum.KeyCode.N })
			aW:AddSlider("WalkSpeed", {
				Text = "WalkSpeed",
				Default = 48,
				Min = 16,
				Max = 220,
				Decimals = 0,
				Callback = function(v)
					W.WalkSpeed = _tn(v) or 48
				end,
			})
			local aZ = aW:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(a0)
					W.InfiniteJump = a0
					ad("InfiniteJump")
					if a0 then
						X.InfiniteJump = z.JumpRequest:Connect(function()
							local a3 = ag()
							if a3 then
								a3.AssemblyLinearVelocity =
									_vn(a3.AssemblyLinearVelocity.X, W.InfiniteJumpHeight, a3.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			H:BindKeybind(aZ, { Default = Enum.KeyCode.H })
			aW:AddSlider("InfiniteJumpHeight", {
				Text = "Jump Height",
				Default = 52,
				Min = 25,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					W.InfiniteJumpHeight = _tn(v) or 52
				end,
			})
			local a0 = aW:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(a3)
					W.Noclip = a3
					ad("Noclip")
					if a3 then
						X.Noclip = u.Stepped:Connect(function()
							local a4 = af()
							if a4 then
								for _, p in _ip(a4:GetDescendants()) do
									if p:IsA("BasePart") then
										p.CanCollide = _F
									end
								end
							end
						end)
					else
						local a4 = af()
						if a4 then
							for _, p in _ip(a4:GetDescendants()) do
								if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
									p.CanCollide = _T
								end
							end
						end
					end
				end,
			})
			H:BindKeybind(a0, { Default = Enum.KeyCode.T })
		end
		do
			local aW = aT:AddGroupbox("Waygates, Places & NPCs", "compass")
			aW:AddDropdown("SelectedWaygate", {
				Text = "Waygate",
				Values = O,
				Default = "EastonWaygate",
				Callback = function(v)
					W.SelectedWaygate = _ts(v or "EastonWaygate")
				end,
			})
			aW:AddButton({
				Text = "Warp To Waygate",
				Callback = function()
					local wg = workspace:FindFirstChild(W.SelectedWaygate, _T)
					if wg then
						ap(wg)
						local pr = wg:FindFirstChildWhichIsA("ProximityPrompt", _T)
						if pr then
							an(pr)
						end
					else
						H:Notify({ Title = "Waygate", Description = "Waygate not found in workspace", Time = 3 })
					end
				end,
			})
			aW:AddDropdown("SelectedPlace", {
				Text = "Region / Place",
				Values = P,
				Default = "The Lanterncap Inn",
				Callback = function(v)
					W.SelectedPlace = _ts(v or "The Lanterncap Inn")
				end,
			})
			aW:AddButton({
				Text = "Teleport To Place",
				Callback = function()
					local aX = aq(W.SelectedPlace, workspace)
					if aX then
						ap(aX)
					else
						H:Notify({ Title = "Teleport", Description = "Spot not loaded in workspace", Time = 3 })
					end
				end,
			})
			aW:AddDropdown("SelectedNPC", {
				Text = "NPC",
				Values = Q,
				Default = "Doctor, Lawson",
				Callback = function(v)
					W.SelectedNPC = _ts(v or "Doctor, Lawson")
				end,
			})
			aW:AddButton({
				Text = "Teleport To NPC",
				Callback = function()
					local aX = aq(W.SelectedNPC:match("[^,]+$") or W.SelectedNPC, workspace)
					if aX then
						ap(aX)
					else
						H:Notify({ Title = "NPC Teleport", Description = "NPC not found nearby", Time = 3 })
					end
				end,
			})
			aW:AddToggle("TeleportBackOnDeath", {
				Text = "TP Back On Death",
				Description = "Goes back to where you died once you respawn",
				Default = _F,
				Callback = function(aX)
					W.TeleportBackOnDeath = aX
					ad("DeathTrack")
					ad("RespawnBack")
					if aX and G then
						local function aY(aZ)
							local a0 = aZ and aZ:FindFirstChildOfClass("Humanoid")
							if a0 then
								a0.Died:Connect(function()
									local r = ag(aZ)
									if r then
										W.LastDeathPos = r.CFrame
									end
								end)
							end
						end
						if G.Character then
							aY(G.Character)
						end
						X.DeathTrack = G.CharacterAdded:Connect(function(aZ)
							local r = aZ:WaitForChild("HumanoidRootPart", 5)
							if W.TeleportBackOnDeath and r and W.LastDeathPos then
								_tkw(0.4)
								r.CFrame = W.LastDeathPos
							end
							aY(aZ)
						end)
					end
				end,
			})
		end
		do
			local aW = aU:AddGroupbox("Lobby Auto Play", "play")
			aW:AddToggle("LobbyAutoPlay", {
				Text = "Auto Play (Lobby)",
				Description = "Picks your slot on the menu by itself on every join",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("LobbyAutoPlay", 1.5, function()
							local pg = G and G:FindFirstChild("PlayerGui")
							local aY = pg and pg:FindFirstChild("MainMenu", _T)
							if aY then
								ak("LoadSlot", W.LobbySlot)
							end
						end)
					else
						W.LobbyAutoPlay = _F
						ad("LobbyAutoPlay")
					end
				end,
			})
			aW:AddSlider("LobbySlot", {
				Text = "Slot Number",
				Default = 1,
				Min = 1,
				Max = 8,
				Decimals = 0,
				Callback = function(v)
					W.LobbySlot = _tn(v) or 1
				end,
			})
		end
		do
			local aW = aU:AddGroupbox("Alt Sync & Feeding", "users")
			aW:AddInput("AltGroupName", {
				Text = "Group Name",
				Default = "ZeroGroup",
				Callback = function(v)
					W.AltGroupName = _ts(v or "ZeroGroup")
				end,
			})
			aW:AddDropdown("AltRole", {
				Text = "Role",
				Values = { "Off", "Main", "Alt" },
				Default = "Off",
				Callback = function(v)
					W.AltRole = _ts(v or "Off")
				end,
			})
			aW:AddButton({
				Text = "Invite Alts To Party",
				Callback = function()
					for _, aX in _ip(j:GetPlayers()) do
						if aX ~= G then
							ak("InviteParty", aX)
						end
					end
				end,
			})
			aW:AddToggle("FarmFeedingAlts", {
				Text = "Farm Feeding Alts",
				Description = "Knocks & grips feeding alts from another academy",
				Default = _F,
				Callback = function(aX)
					if aX then
						ae("FarmFeedingAlts", 0.3, function()
							local aY = am("Academy", "")
							local aZ = ag()
							if not aZ then
								return
							end
							for _, a0 in _ip(j:GetPlayers()) do
								if a0 ~= G and a0.Character then
									local a3 = a0:GetAttribute("Academy") or ""
									if #_ts(aY) > 0 and a3 ~= aY then
										local r = a0.Character:FindFirstChild("HumanoidRootPart")
										local h = a0.Character:FindFirstChildOfClass("Humanoid")
										if r and h and h.Health > 0 and (r.Position - aZ.Position).Magnitude <= 120 then
											ap(r.CFrame * _cf(0, 0, 3))
											at(a0.Character)
											break
										end
									end
								end
							end
						end)
					else
						W.FarmFeedingAlts = _F
						ad("FarmFeedingAlts")
					end
				end,
			})
		end
		do
			local aW = aV:AddGroupbox("Visuals & Performance", "sun")
			aW:AddToggle("FullBright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(aX)
					W.FullBright = aX
					if aX then
						ab.Lighting = {
							Brightness = D.Brightness,
							FogEnd = D.FogEnd,
							GlobalShadows = D.GlobalShadows,
							ClockTime = D.ClockTime,
						}
						D.Brightness = 2
						D.FogEnd = 1e6
						D.GlobalShadows = _F
					elseif ab.Lighting then
						D.Brightness = ab.Lighting.Brightness
						D.FogEnd = ab.Lighting.FogEnd
						D.GlobalShadows = ab.Lighting.GlobalShadows
						D.ClockTime = ab.Lighting.ClockTime
						ab.Lighting = nil
					end
				end,
			})
			aW:AddToggle("FOVChanger", {
				Text = "Custom FOV",
				Default = _F,
				Callback = function(aX)
					W.FOVChanger = aX
					ad("FOVChanger")
					local aY = workspace.CurrentCamera
					if aX then
						if aY then
							ab.FOV = aY.FieldOfView
						end
						X.FOVChanger = u.RenderStepped:Connect(function()
							local c = workspace.CurrentCamera
							if c then
								c.FieldOfView = W.FOVValue
							end
						end)
					elseif aY and ab.FOV then
						aY.FieldOfView = ab.FOV
						ab.FOV = nil
					end
				end,
			})
			aW:AddSlider("FOVValue", {
				Text = "Field Of View",
				Default = 75,
				Min = 50,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					W.FOVValue = _tn(v) or 75
				end,
			})
			aW:AddToggle("InfZoom", {
				Text = "Infinite Zoom",
				Default = _F,
				Callback = function(aX)
					W.InfZoom = aX
					if G then
						if aX then
							ab.MaxZoom = G.CameraMaxZoomDistance
							G.CameraMaxZoomDistance = 1e5
						elseif ab.MaxZoom then
							G.CameraMaxZoomDistance = ab.MaxZoom
							ab.MaxZoom = nil
						end
					end
				end,
			})
			aW:AddToggle("PotatoMode", {
				Text = "Potato Mode (FPS Boost)",
				Description = "Strips particles, trails and shadows for max FPS",
				Default = _F,
				Callback = function(aX)
					W.PotatoMode = aX
					if aX then
						D.GlobalShadows = _F
						for _, aY in _ip(workspace:GetDescendants()) do
							if aY:IsA("ParticleEmitter") or aY:IsA("Trail") or aY:IsA("Beam") then
								aY.Enabled = _F
							end
						end
					else
						D.GlobalShadows = _T
					end
				end,
			})
			aW:AddToggle("Disable3DRendering", {
				Text = "Disable 3D Rendering",
				Default = _F,
				Callback = function(aX)
					W.Disable3DRendering = aX
					_pc(function()
						u:Set3dRenderingEnabled(not aX)
					end)
				end,
			})
		end
		do
			local aW = aV:AddGroupbox("Safety & Server", "shield-check")
			aW:AddToggle("NearbyAlert", {
				Text = "Nearby Player Alert",
				Default = _F,
				Callback = function(aX)
					if aX then
						local aY = 0
						ae("NearbyAlert", 1.0, function()
							local aZ = ag()
							if not aZ then
								return
							end
							for _, a0 in _ip(j:GetPlayers()) do
								if a0 ~= G and a0.Character then
									local r = a0.Character:FindFirstChild("HumanoidRootPart")
									if r and (r.Position - aZ.Position).Magnitude <= W.NearbyRange then
										if W.KickNearby then
											G:Kick("Katalyst: Nearby player (" .. a0.Name .. ")")
											return
										end
										if os.clock() - aY > 8 then
											aY = os.clock()
											H:Notify({
												Title = "Nearby Player",
												Description = a0.Name .. " is close to you",
												Time = 3,
											})
										end
										break
									end
								end
							end
						end)
					else
						W.NearbyAlert = _F
						ad("NearbyAlert")
					end
				end,
			})
			aW:AddToggle("KickNearby", {
				Text = "Leave When Nearby",
				Default = _F,
				Callback = function(v)
					W.KickNearby = v
				end,
			})
			aW:AddSlider("NearbyRange", {
				Text = "Nearby Range",
				Default = 180,
				Min = 40,
				Max = 600,
				Decimals = 0,
				Callback = function(v)
					W.NearbyRange = _tn(v) or 180
				end,
			})
			aW:AddToggle("AntiVoid", {
				Text = "Anti Void",
				Default = _F,
				Callback = function(aX)
					W.AntiVoid = aX
					if aX then
						if not ab.VoidFloor then
							local p = _iw("Part")
							p.Name = "ZeroMashle_VoidFloor"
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
			aW:AddToggle("InstantPrompts", {
				Text = "Instant ProximityPrompts",
				Default = _F,
				Callback = function(aX)
					W.InstantPrompts = aX
					ad("InstantPrompts")
					if aX then
						X.InstantPrompts = A.PromptButtonHoldBegan:Connect(function(aY)
							an(aY)
						end)
					end
				end,
			})
			aW:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aX)
					W.AntiAFK = aX
					ad("AntiAFK")
					if aX and G and G.Idled then
						X.AntiAFK = G.Idled:Connect(function()
							ac("AntiAFK", function()
								E:CaptureController()
								E:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aW:AddButton({
				Text = "Redeem All Codes",
				Callback = function()
					for _, aX in _ip(V) do
						ak("RedeemCode", aX)
						_tkw(0.2)
					end
					H:Notify({ Title = "Codes", Description = "Submitted known promo codes", Time = 3 })
				end,
			})
			aW:AddDropdown("HopMode", {
				Text = "Hop To",
				Values = { "Smallest", "Fullest", "Lowest Ping" },
				Default = "Smallest",
				Callback = function(v)
					W.HopMode = _ts(v or "Smallest")
				end,
			})
			aW:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					ac("Rejoin", function()
						B:TeleportToPlaceInstance(game.PlaceId, game.JobId, G)
					end)
				end,
			})
			aW:AddButton({
				Text = "Server Hop",
				Callback = function()
					az(W.HopMode)
				end,
			})
		end
		local aW = {
			Farm = aF,
			FarmMobs = aG,
			FarmMine = aH,
			FarmChests = aI,
			FarmPriority = aJ,
			Prog = aK,
			ProgQuests = aL,
			ProgMarks = aM,
			ProgExp = aN,
			ProgRelic = aO,
			Combat = aQ,
			Esp = aR,
			Travel = aT,
			Alts = aU,
			Utility = aV,
		}
		local S = { Unloaded = _F, Connections = X, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = W }
		local aX = {
			safeCall = ac,
			clearConnection = ad,
			startWorkerLoop = ae,
			getCharacter = af,
			getRoot = ag,
			getHumanoid = ah,
			getRemotesFolder = ai,
			findRemote = aj,
			sendRemote = ak,
			getPlayerDataFolder = al,
			getDataValue = am,
			firePrompt = an,
			pressKey = ao,
			teleportTo = ap,
			findInstanceByName = aq,
			collectLiveMobs = ar,
			getTargetOffsetCFrame = as,
			performAttackCycle = at,
			isMobMatching = au,
			selectNearestMob = av,
			clearEspEntry = aw,
			clearEspPrefix = ax,
			upsertEsp = ay,
			serverHop = az,
			setStatus = aA,
			runMiningStep = aB,
			runChestStep = aC,
		}
		local function aY(aZ, a0)
			if W[aZ] ~= nil then
				return W[aZ]
			end
			local a3 = H and H.Flags or {}
			if a3[aZ] ~= nil then
				return a3[aZ]
			end
			local a4 = H and H.Options and H.Options[aZ]
			if type(a4) == "table" and a4.Value ~= nil then
				return a4.Value
			end
			return a0
		end
		local aZ = {
			CLEAN_SLUG = I,
			Library = H,
			Window = aD,
			Tabs = aW,
			S = S,
			State = W,
			Connections = X,
			EspObjects = Z,
			SavedOriginals = ab,
			Helpers = aX,
			safeCall = ac,
			clearConnection = ad,
			getFlag = aY,
			KNOWN_MOBS = J,
			KNOWN_BOSSES = K,
			KNOWN_ORES = L,
			KNOWN_PLANTS = M,
			CHEST_TIERS = N,
			WAYGATE_NAMES = O,
			PLACE_LIST = P,
			NPC_LIST = Q,
			EXPEDITION_LIST = R,
			STAT_LIST = T,
			SKILL_KEYS = U,
			PROMO_CODES = V,
			Players = j,
			ReplicatedStorage = l,
			RunService = u,
			TweenService = x,
			UserInputService = z,
			ProximityPromptService = A,
			TeleportService = B,
			HttpService = C,
			Lighting = D,
			VirtualUser = E,
			VirtualInputManager = F,
			LocalPlayer = G,
		}
		do
			local a0 = (function()
				return function(a3)
					local a4 = a3.Library
					local a5 = a3.Tabs
					local S = a3.S
					local a6 = a3.State
					local a7 = a3.Connections
					local a8 = a3.SavedOriginals
					local a9 = a3.Helpers
					local a_ = a3.safeCall
					local ba = a3.clearConnection
					local bc = a3.getFlag
					local bd = a3.Players
					local be = a3.ReplicatedStorage
					local bf = a3.RunService
					local bh = a3.TweenService
					local bi = a3.UserInputService
					local bj = a3.ProximityPromptService
					local bk = a3.TeleportService
					local bl = a3.HttpService
					local bm = a3.Lighting
					local bn = a3.VirtualUser
					local bo = a3.VirtualInputManager
					local bq = a3.LocalPlayer
					a3.HooksExt = a3.HooksExt or {}
					a3.RemotesExt = a3.RemotesExt or {}
					S.Hooks = S.Hooks
						or {
							Installed = {},
							OriginalFunctions = {},
							DisabledConnections = {},
							ModifiedParts = {},
							HiddenPlayerParts = {},
							RemoteListeners = {},
							NameplateLockConns = {},
							LastDeathCFrame = nil,
							NoFall = { scanned = _F, inner = nil, slot = nil, lastY = nil, lastScanAt = 0, lastWarnAt = 0 },
						}
					S.Remotes = S.Remotes
						or { Cache = {}, LastSent = {}, LastReplies = {}, TrafficLog = {}, MaxTrafficEntries = 200, FolderWatcher = nil }
					S.Movement = S.Movement
						or {
							ActiveToken = 0,
							TweenNoclipActive = _F,
							CachedChar = nil,
							CachedParts = {},
							SavedCanCollide = {},
							RayParams = nil,
							LastDialogueCloseAt = 0,
							LastReturnAt = 0,
						}
					S.Modules = S.Modules or { Registry = {}, Loaded = {}, SharedCache = {} }
					local bs = a3.HooksExt
					local bt = a3.RemotesExt
					local bu = {}
					local bw
					local bx
					local by
					local bz
					local bA
					local bB
					local bC
					local bD
					local bE
					local bF
					local bG
					local bH
					local bI
					local bJ
					do
						local bK = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						local bL = nil
						if type(bK) == "function" then
							local bM, bN = _pc(bK)
							if bM and type(bN) == "table" then
								bL = bN
							end
						end
						local function bM(bN)
							local bO = _rg(_G, bN)
							if type(bO) == "function" then
								return bO
							end
							if bL then
								local bP = _rg(bL, bN)
								if type(bP) == "function" then
									return bP
								end
							end
							return nil
						end
						local function bN(bO)
							if type(debug) == "table" then
								local bP = _rg(debug, bO)
								if type(bP) == "function" then
									return bP
								end
							end
							return bM(bO)
						end
						bu.cloneref = bM("cloneref") or bM("clonereference")
						bu.gethui = bM("gethui") or bM("get_hidden_gui")
						bu.getgc = bM("getgc") or bM("get_gc_objects")
						bu.getconnections = bM("getconnections") or bM("get_signal_cons")
						bu.hookmetamethod = bM("hookmetamethod")
						bu.hookfunction = bM("hookfunction") or bM("replaceclosure") or bM("detourfunction")
						bu.newcclosure = bM("newcclosure") or bM("newlclosure")
						bu.checkcaller = bM("checkcaller")
						bu.islclosure = bM("islclosure") or bM("is_l_closure")
						bu.iscclosure = bM("iscclosure") or bM("is_c_closure")
						bu.getnamecallmethod = bM("getnamecallmethod") or bM("get_namecall_method")
						bu.getrawmetatable = bM("getrawmetatable") or bN("getmetatable")
						bu.setreadonly = bM("setreadonly") or bM("set_readonly")
						bu.isreadonly = bM("isreadonly") or bM("is_readonly")
						bu.fireproximityprompt = bM("fireproximityprompt")
						bu.firetouchinterest = bM("firetouchinterest")
						bu.fireclickdetector = bM("fireclickdetector")
						bu.firesignal = bM("firesignal")
						bu.getscriptclosure = bM("getscriptclosure") or bM("getscriptfunction")
						bu.sethiddenproperty = bM("sethiddenproperty")
						bu.gethiddenproperty = bM("gethiddenproperty")
						bu.setsimulationradius = bM("setsimulationradius")
						bu.request = bM("request") or bM("http_request")
						bu.identifyexecutor = bM("identifyexecutor") or bM("getexecutorname")
						bu.getupvalues = bN("getupvalues")
						bu.getupvalue = bN("getupvalue")
						bu.setupvalue = bN("setupvalue")
						bu.getconstants = bN("getconstants")
						bu.getinfo = bN("getinfo")
						local bO = {}
						bw = function(bP)
							if not bP then
								return nil
							end
							if bu.cloneref then
								local ok, bQ = _pc(bu.cloneref, bP)
								if ok and bQ then
									return bQ
								end
							end
							return bP
						end
						bx = function(bP)
							if bO[bP] then
								return bO[bP]
							end
							local ok, bQ = _pc(function()
								return game:GetService(bP)
							end)
							if ok and bQ then
								local bR = bw(bQ)
								bO[bP] = bR
								return bR
							end
							return nil
						end
						by = function(bP, bQ, bR)
							local bS = _ts(bQ or bP or "")
							if a9 and type(a9.setStatus) == "function" then
								_pc(a9.setStatus, bS)
							end
							if a4 and type(a4.Notify) == "function" then
								local ok = _pc(function()
									a4:Notify({ Title = _ts(bP or "Katalyst"), Description = bS, Time = _tn(bR) or 4 })
								end)
								if ok then
									return
								end
								_pc(function()
									a4:Notify(bS, _tn(bR) or 4)
								end)
							end
						end
						bz = function(bP)
							if not a4 or type(bP) ~= "string" or bP == "" then
								return _F
							end
							local bQ = a4.Options
							local bR = a4.Toggles
							local bS = (type(bQ) ~= "table") or (bQ[bP] == nil)
							local bT = (not bR) or (bR[bP] == nil)
							return bS and bT
						end
						bA = function(bP, bQ)
							if bc then
								local ok, bR = _pc(bc, bP, bQ)
								if ok and bR ~= nil then
									return bR
								end
							end
							if a4 then
								if type(a4.Toggles) == "table" and a4.Toggles[bP] ~= nil then
									local t = a4.Toggles[bP]
									if type(t) == "table" and t.Value ~= nil then
										return t.Value
									end
									return t
								end
								if type(a4.Options) == "table" and a4.Options[bP] ~= nil then
									local o = a4.Options[bP]
									if type(o) == "table" and o.Value ~= nil then
										return o.Value
									end
									return o
								end
							end
							if a6[bP] ~= nil then
								return a6[bP]
							end
							return bQ
						end
						bB = function(bP, bQ)
							if not a4 or type(bQ) ~= "function" then
								return _F
							end
							local bR = nil
							if type(a4.Toggles) == "table" and a4.Toggles[bP] ~= nil then
								bR = a4.Toggles[bP]
							elseif type(a4.Options) == "table" and a4.Options[bP] ~= nil then
								bR = a4.Options[bP]
							end
							if type(bR) ~= "table" then
								return _F
							end
							if type(bR.OnChanged) == "function" then
								local ok = _pc(function()
									bR:OnChanged(function(bS)
										bQ(bS)
									end)
								end)
								if ok then
									return _T
								end
							end
							if type(bR.Changed) == "table" or _tf(bR.Changed) == "RBXScriptSignal" then
								local ok, bS = _pc(function()
									return bR.Changed:Connect(function(bT)
										bQ(bT)
									end)
								end)
								if ok and bS then
									a7["FlagWatch_" .. bP] = bS
									return _T
								end
							end
							return _F
						end
						bC = function(bP, bQ)
							if not bP or not bP.Parent then
								return _F
							end
							local bR, bS = _pc(function()
								return bP.Enabled
							end)
							if bR and not bS then
								return _F
							end
							local bT = bP.HoldDuration
							local bU = bP.MaxActivationDistance
							if bQ ~= _F then
								_pc(function()
									bP.HoldDuration = 0
								end)
							end
							local bV = _F
							if bu.fireproximityprompt then
								local bW = _pc(bu.fireproximityprompt, bP, 0)
								if bW then
									bV = _T
								else
									local bX = _pc(bu.fireproximityprompt, bP)
									if bX then
										bV = _T
									end
								end
							end
							if not bV then
								local bW = _pc(function()
									bP:InputHoldBegin()
									_tkw(0.05)
									bP:InputHoldEnd()
								end)
								if bW then
									bV = _T
								end
							end
							if bQ ~= _F then
								_tkd(0.06, function()
									if bP and bP.Parent then
										_pc(function()
											bP.HoldDuration = bT
											bP.MaxActivationDistance = bU
										end)
									end
								end)
							end
							return bV
						end
						bD = function(bP, bQ)
							if not bP or not bP.Parent then
								return _F
							end
							if bu.fireclickdetector then
								local ok = _pc(bu.fireclickdetector, bP, _tn(bQ) or 0)
								if ok then
									return _T
								end
								local bR = _pc(bu.fireclickdetector, bP)
								if bR then
									return _T
								end
							end
							if bu.getconnections then
								local ok = _pc(function()
									for _, bR in _ip(bu.getconnections(bP.MouseClick)) do
										if bR and type(bR.Fire) == "function" then
											bR:Fire(bq)
										elseif bR and type(bR.Function) == "function" then
											_tks(bR.Function, bq)
										end
									end
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						bE = function(bP, bQ)
							if not bP or not bQ then
								return _F
							end
							if bu.firetouchinterest then
								local ok = _pc(function()
									bu.firetouchinterest(bP, bQ, 0)
									_tkw(0.03)
									bu.firetouchinterest(bP, bQ, 1)
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						bF = function(bP, ...)
							if not bP then
								return _F
							end
							local bQ = table.pack(...)
							if bu.firesignal then
								local ok = _pc(function()
									bu.firesignal(bP, table.unpack(bQ, 1, bQ.n))
								end)
								if ok then
									return _T
								end
							end
							if bu.getconnections then
								local bR = _F
								_pc(function()
									for _, bS in _ip(bu.getconnections(bP)) do
										if bS then
											if type(bS.Fire) == "function" then
												bS:Fire(table.unpack(bQ, 1, bQ.n))
												bR = _T
											elseif type(bS.Function) == "function" then
												_tks(bS.Function, table.unpack(bQ, 1, bQ.n))
												bR = _T
											end
										end
									end
								end)
								if bR then
									return _T
								end
							end
							return _F
						end
						bG = function(bP, bQ)
							if not bP or not bu.getconnections then
								return 0
							end
							local bR = 0
							local bS = S.Hooks.DisabledConnections[bQ or "default"]
							if not bS then
								bS = {}
								S.Hooks.DisabledConnections[bQ or "default"] = bS
							end
							_pc(function()
								for _, bT in _ip(bu.getconnections(bP)) do
									if bT then
										local bU = _T
										local bV, bW = _pc(function()
											return bT.Enabled
										end)
										if bV and bW == _F then
											bU = _F
										end
										if bU then
											local bX = _F
											if type(bT.Disable) == "function" then
												bX = _pc(function()
													bT:Disable()
												end)
											end
											if bX then
												_tin(bS, bT)
												bR += 1
											end
										end
									end
								end
							end)
							return bR
						end
						bH = function(bP)
							local function bQ(bR)
								if type(bR) ~= "table" then
									return
								end
								for _, bS in _ip(bR) do
									if bS and type(bS.Enable) == "function" then
										_pc(function()
											bS:Enable()
										end)
									end
								end
							end
							if bP then
								bQ(S.Hooks.DisabledConnections[bP])
								S.Hooks.DisabledConnections[bP] = nil
							else
								for bR, bS in _pr(S.Hooks.DisabledConnections) do
									bQ(bS)
									S.Hooks.DisabledConnections[bR] = nil
								end
							end
						end
						bI = function(bP, bQ)
							if not bo or not bP then
								return _F
							end
							local ok = _pc(function()
								bo:SendKeyEvent(_T, bP, _F, game)
								if bQ and bQ > 0 then
									_tkw(bQ)
								else
									_tkw(0.03)
								end
								bo:SendKeyEvent(_F, bP, _F, game)
							end)
							return ok
						end
						bJ = function(bP, bQ, bR)
							if not bo then
								return _F
							end
							local bS = _tn(bP) or 0
							local ok = _pc(function()
								local px = _tn(bQ) or 0
								local py = _tn(bR) or 0
								bo:SendMouseButtonEvent(px, py, bS, _T, game, 1)
								_tkw(0.03)
								bo:SendMouseButtonEvent(px, py, bS, _F, game, 1)
							end)
							return ok
						end
						bs.Exec = bu
						bs.Cloneref = bw
						bs.GetService = bx
						bs.Notify = by
						bs.CanAddFlag = bz
						bs.ResolveFlagValue = bA
						bs.HookFlagChange = bB
						bs.FirePrompt = bC
						bs.FireClick = bD
						bs.FireTouch = bE
						bs.FireSignal = bF
						bs.DisableConnections = bG
						bs.RestoreConnections = bH
						bs.PressKey = bI
						bs.ClickMouse = bJ
						bs.GetCapabilities = function()
							local bP = "Unknown"
							if bu.identifyexecutor then
								local ok, n = _pc(bu.identifyexecutor)
								if ok and n then
									bP = _ts(n)
								end
							end
							return {
								executor = bP,
								cloneref = bu.cloneref ~= nil,
								gethui = bu.gethui ~= nil,
								getgc = bu.getgc ~= nil,
								getconnections = bu.getconnections ~= nil,
								hookmetamethod = bu.hookmetamethod ~= nil,
								hookfunction = bu.hookfunction ~= nil,
								newcclosure = bu.newcclosure ~= nil,
								checkcaller = bu.checkcaller ~= nil,
								islclosure = bu.islclosure ~= nil,
								getnamecallmethod = bu.getnamecallmethod ~= nil,
								getrawmetatable = bu.getrawmetatable ~= nil,
								setreadonly = bu.setreadonly ~= nil,
								fireproximityprompt = bu.fireproximityprompt ~= nil,
								firetouchinterest = bu.firetouchinterest ~= nil,
								fireclickdetector = bu.fireclickdetector ~= nil,
								firesignal = bu.firesignal ~= nil,
								setupvalue = bu.setupvalue ~= nil,
								getupvalues = bu.getupvalues ~= nil,
								getconstants = bu.getconstants ~= nil,
							}
						end
					end
					local bK
					local bL
					local bM
					local bN
					local bO
					local bP
					local bQ
					local bR
					local bS
					local bT
					local bU
					local bV
					local bW
					local bX
					local bY
					local bZ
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
					local b_
					local ca
					local cb
					local cc
					do
						local ce = {
							ORE_EXCHANGE_DEALS = {
								{ arg = "WoodExchange", give = "Wood", cost = 5 },
								{ arg = "CopperExchange", give = "Copper", cost = 5 },
								{ arg = "IronExchange", give = "Iron", cost = 5 },
								{ arg = "GoldExchange", give = "Gold", cost = 5 },
								{ arg = "ObsidianExchange", give = "Coal", cost = 99 },
							},
							FACTIONS = {
								["Order of the Silver"] = "Silver Commander",
								["Elderbloom Arcanum"] = "Arcanum Magister",
								["Umbral Syndicate"] = "Syndicate Shadow",
								["Elderbloom Arboretum"] = "Arboretum Elder",
								["Everfrost Keepers"] = "Everfrost Warden",
							},
							MARK_TRAINERS = {
								Fire = "The Heat, Yama",
								Waters = "The Tidal, Koi",
								Lightning = "The Voltage, Rai",
								Lights = "The Bleeding Sun, Lumos",
								Darkness = "The Paranoia, Zehg",
								Ice = "The Blizzard, Frysta",
								Sands = "The Drought, Thar",
								Roks = "The Bulwark, Roxas",
								Tornegus = "The Hurricane, Zephyr",
								Graviole = "The Force, Fuji",
								Charm = "The Charming, Amara",
								Spaces = "The Constellation, Astra",
								Timez = "The Stasis, Chronos",
								Sounds = "Calliope",
								Partisans = "The Hope, Gallant",
								Muscles = "The Prototype M-1, Mash Burnedead",
							},
							LEVEL_MOBS = {
								[1] = { "Water Slime", "Turnip", "Mushooter", "Rogue" },
								[2] = { "Cobra", "Sprute", "Exiled Mage", "Pseudoscorpion" },
								[3] = { "Cactus", "Hornet", "Geo", "Desert Mercenary", "Plantula", "Desert Guardian" },
								[4] = { "Exalted Hunter", "Valkyrie" },
							},
							LANDMARKS = {
								["Chambers of Hell"] = _vn(-3214, 603, -4055),
								Plague = _vn(4333, 471, -1632),
								UndergroundVault = _vn(-2662, -125, 2029),
							},
							RANK_ORDER = { "Rank D", "Rank C", "Rank B", "Rank A", "Rank S" },
						}
						ce.SIDE_QUESTS = {
							["Slimy Ecosystem"] = { giver = "Fisher, Sha", mobs = { "Water Slime" } },
							Overpopulation = { giver = "Farmer, Tony", mobs = { "Turnip" } },
							["Rogue Elimination"] = { giver = "Leon Prott", mobs = { "Rogue" } },
							["Low Demand"] = { giver = "Villager, Joe", mobs = { "Mushooter" } },
							["Log Infestation"] = { giver = "Hunter, Rex", mobs = { "Cobra" } },
							Knockout = { giver = "Adventurer, Nox", mobs = { "Sprute" } },
							["The Ravager"] = { giver = "Little Jim", mobs = { "Rogue Leader" } },
							["Academy Traitors"] = { giver = "Council Scout", mobs = { "Exiled Mage" } },
							["Adorable? Swarm"] = { giver = "Adventurer, Ash", mobs = { "Pseudoscorpion" } },
							["The Opposition"] = { giver = "Mercenary, Hawke", mobs = { "Desert Guardian" } },
							["Reclaimed Power"] = {
								giver = "Guardian, Arthur",
								mobs = { "Desert Mercenary" },
								getItem = "Guardian Horn",
							},
							["The Sound of Death"] = { giver = "Adventurer. Lionel", mobs = { "Hornet" } },
							["Spinning Earth"] = { giver = "Ex Adventurer, Burul", mobs = { "Geo" } },
							["Exotic Growth"] = { giver = "Adventurer, Lamorak", mobs = { "Cactus" } },
							["Carnivorous Plant"] = { giver = "Adventurer, Aliba", mobs = { "Plantula" } },
							["Wardens of the White Watch"] = { giver = "The Warden", mobs = { "Exalted Hunter" } },
							["Exalted Justice"] = { giver = "Frost General, Boreas", mobs = { "Valkyrie" } },
							["Whispers of the Treant"] = { giver = "Wounded Warrior", mobs = { "Treant" }, handIn = _T },
							["Mushroom Secrets"] = { giver = "Mushara", item = "Mushroom King Trophy", boss = "Mushroom King" },
							["Skull of the Scorpion"] = {
								giver = "Adventurer, Bennur",
								item = "Scorpion Trophy",
								boss = "Scorpion",
							},
							["Goblin Witness"] = { giver = "Wildwood Sentinal", item = "Goblin Trophy" },
							["Monster Hunt"] = { giver = "Adventurer, Rosetta", item = "Minotaur Trophy", boss = "Minotaur" },
							["Conquerer of Sands"] = {
								giver = "Conqueror of the Sands, Thor",
								item = "Golem Trophy",
								boss = "Golem",
							},
							["Icy Bite"] = { giver = "Adventurer, Aegis", item = "Frost Drake Trophy", boss = "Frost Drake" },
							["Flame Commandment"] = { giver = "Exorcist, Maya", item = "Ritual Demon Trophy" },
							["The Ancient Grudge"] = { giver = "Zafir Dustguard", item = "Skeleton Trophy" },
							["Primordial Beast"] = { giver = "Lieutenant, Bjorn", item = "Yeti Trophy" },
							["Fractured Injury"] = { giver = "Adventurer, Buddo", item = "Bandage" },
							["Sick Villager"] = { giver = "Sophia", item = "Lesser Health Potion" },
							["Veteran Donation"] = { giver = "Old Man, Darius", coins = 100, noTake = _T },
							["Financial Support"] = { teacher = _T, talkDone = _T, noTake = _T },
							["Charisma Check"] = { giver = "Jason", talkDone = _T, noTake = _T },
							["Lost Adventurer"] = { giver = "Adventurer, Eric", turnAt = "Adventurer, Ash", talkDone = _T },
							["Janitor Work"] = { janitor = _T, chore = "DirtyFloors" },
						}
						ce.MAIN_QUESTS = {
							["A New Beginning"] = { skip = "The tutorial: play it once yourself" },
							["Getting Familiar"] = { areas = _T },
							["Nature's Scent"] = { warp = "Wildwood Settlement" },
							["The Forge Is Hot!"] = { talk = { "Blacksmith, Dray" } },
							["Heart of the Village"] = {
								talk = {
									"Banker, Toshino",
									"Barber, Woody",
									"Blacksmith, Dray",
									"Blacksmith, Seraph",
									"Blacksmith, Thalara",
									"Bounty Hunter, Arrow",
									"Doctor, Zen",
									"Ex Headmaster, Malaggar",
									"Innkeeper, Thatch",
									"Jason",
									"Little Jim",
									"Merchant, Mahir",
									"Mysterious Mage",
									"The Nameless One",
									"Rose Pur",
									"The Serpent, Maria",
									"Shipwright",
									"Sophia",
									"Supplier, Oge",
									"Surgeon, Dr. Rowan",
									"Villager, Joe",
									"Wildwood Sentinal",
								},
							},
							["The Overworld"] = { side = _T },
							["A New Power"] = { act = _T },
							["To Go Beyond"] = { act = _T },
							["Weapon Mastery"] = { act = _T },
							["A Helping Hand"] = { talk = { "Little Jim" } },
							["An Honest Deal"] = { act = _T },
							["Oversized Fungus"] = { kill = { "Mushroom King" } },
							["Rank D"] = { level = "rank" },
							["Gathering the Veins"] = { mine = _T },
							Refinement = { act = _T },
							Zooming = { act = _T },
							["Understanding Magic"] = { level = "mastery" },
							["Building Reputation"] = { side = _T },
							["King of Arachnids"] = { kill = { "Scorpion" } },
							["Rank C"] = { level = "rank" },
							["Beneath the Canopy"] = { gate = "Foxroot Refuge" },
							["Old Roots"] = {
								talk = { "Doctor, Lawson", "Exorcist, Maya", "Merchant, Harkin", "The Great Mage" },
							},
							["The Secluded One"] = { talk = { "The Great Mage" } },
							Unfortunate = { execute = _T },
							Checkpoints = { gates = _T },
							["Magical Power"] = { level = "mastery" },
							["Across the Sands"] = { gate = "Amberdune Settlement" },
							["Life in the Dunes"] = {
								talk = { "Blacksmith, Azrath", "Doctor, Vincent", "Merchant, Azim", "Zafir Dustguard" },
							},
							["Desert Contracts"] = { side = _T },
							["An Ancient Problem"] = { kill = { "Golem" } },
							["Rank B"] = { level = "rank" },
							["Retired Mage"] = { talk = { "Ex Headmaster, Malaggar" } },
							["The Messenger"] = { talk = { "August, The Gatekeeper" } },
							["The Skull Beneath the Sands"] = {
								talk = {
									"Arcanum Magister",
									"Arboretum Elder",
									"Silver Commander",
									"Syndicate Shadow",
									"Everfrost Warden",
								},
								leaders = _T,
							},
							["Warmth in the Cold"] = {
								talk = {
									"Doctor, Victor",
									"Lieutenant, Bjorn",
									"The Blizzard, Frysta",
									"Strategist, Soren",
									"The Warden",
								},
							},
							["Frostbitten Errands"] = { side = _T },
							["Magic Mentor"] = { act = _T },
							["The Relighted Souls"] = { statues = _T },
							["Awakened Slumber"] = { beasts = _T },
							["Maximum Power!"] = { level = "mastery" },
							["Rank A"] = { level = "rank" },
							Icebound = { kill = { "Frost Drake" } },
							["Whispers of Runeblessing"] = { place = _T },
							["Handmaidens of Frost"] = { kill = { "Valkyrie" } },
							["Domain of the Monarch"] = { kill = { "Monarch of Frost" } },
							["Living Forge"] = { act = _T },
							["Unnatural Fusion"] = { act = _T },
							Evolution = { level = "marks" },
							["Magic's True Form"] = { act = _T },
							["Rank S"] = { level = "rank" },
							["Gates to Hell"] = { gate = "Chambers of Hell" },
						}
						bK = function()
							if not be then
								return nil
							end
							return be:FindFirstChild("ReplicatedStorage_Shared")
						end
						bL = function(cg)
							local ci = bK()
							if not ci then
								return nil
							end
							if type(cg) ~= "string" or cg == "" then
								return ci
							end
							local cj = ci
							for ck in cg:gmatch("[^%.]+") do
								cj = cj:FindFirstChild(ck)
								if not cj then
									return nil
								end
							end
							return cj
						end
						bM = function(cg)
							if not cg or not cg:IsA("ModuleScript") then
								return nil
							end
							local ci = S.Modules.SharedCache[cg]
							if ci ~= nil then
								return ci
							end
							local ok, cj = _pc(require, cg)
							if ok then
								S.Modules.SharedCache[cg] = cj
								return cj
							end
							return nil
						end
						bN = function(cg)
							local ci = bL(cg)
							if ci and ci:IsA("ModuleScript") then
								return bM(ci)
							end
							return nil
						end
						bO = function(cg)
							local ci = cg or bq
							if not ci then
								return nil
							end
							local shared = bK()
							if shared then
								local cj = shared:FindFirstChild("PlayerData")
								if cj then
									local ck = cj:FindFirstChild(ci.Name) or cj:FindFirstChild(_ts(ci.UserId))
									if ck then
										return ck
									end
								end
							end
							local cj = ci:FindFirstChild("PlayerData") or ci:FindFirstChild("Data")
							if cj then
								return cj
							end
							local ck = be:FindFirstChild("PlayerData")
							if ck then
								return ck:FindFirstChild(ci.Name) or ck:FindFirstChild(_ts(ci.UserId))
							end
							return nil
						end
						bP = function()
							if not bq then
								return _F
							end
							local cg = bq:GetAttribute("DataReady")
							if cg == _F then
								return _F
							end
							if cg == _T then
								return _T
							end
							return bO(bq) ~= nil
						end
						bQ = function()
							if not bq then
								return _T
							end
							local cg = bq:GetAttribute("DataLoadingStage")
							if cg == "SelectingSlot" then
								return _T
							end
							if bq:GetAttribute("DataReady") == _F then
								return _T
							end
							local pg = bq:FindFirstChildOfClass("PlayerGui")
							if pg then
								local ci = pg:FindFirstChild("TitleScreen")
									or pg:FindFirstChild("SlotSelection")
									or pg:FindFirstChild("MainMenu")
								if ci and ci:IsA("ScreenGui") and ci.Enabled then
									return _T
								end
							end
							return _F
						end
						bR = function(cg, ci)
							local cj = bO(ci)
							if not cj then
								return nil
							end
							if type(cg) ~= "string" or cg == "" then
								return cj
							end
							local ck = cj
							for cl in cg:gmatch("[^%.]+") do
								ck = ck:FindFirstChild(cl)
								if not ck then
									return nil
								end
							end
							return ck
						end
						local function cg(ci, cj)
							if not ci then
								return cj
							end
							if ci:IsA("ValueBase") then
								local ok, v = _pc(function()
									return ci.Value
								end)
								if ok and v ~= nil then
									return v
								end
							end
							local ck = ci:GetAttribute("Value")
							if ck ~= nil then
								return ck
							end
							return cj
						end
						bS = function(ci, cj, ck, cl)
							if type(ci) == "string" then
								if cj ~= nil and ck == nil then
									local cm = bR(ci, cl)
									if cm then
										return cg(cm, cj)
									end
									if bq then
										local cn = bq:GetAttribute(ci)
										if cn ~= nil then
											return cn
										end
									end
									return cj
								end
								local cm = bR(ci, cl)
								if not cm then
									return ck
								end
								if type(cj) == "string" and cj ~= "" then
									local ch = cm:FindFirstChild(cj)
									if ch then
										return cg(ch, ck)
									end
									local cn = cm:GetAttribute(cj)
									if cn ~= nil then
										return cn
									end
									return ck
								end
								return cg(cm, ck)
							elseif _tf(ci) == "Instance" then
								if type(cj) == "string" and cj ~= "" then
									local ch = ci:FindFirstChild(cj)
									if ch then
										return cg(ch, ck)
									end
									local cm = ci:GetAttribute(cj)
									if cm ~= nil then
										return cm
									end
									return ck
								end
								return cg(ci, ck)
							end
							return ck
						end
						bT = function(ci, cj, ck)
							local cl = bR(ci, ck)
							if cl then
								return cg(cl, cj)
							end
							local cm = bO(ck)
							if cm then
								local cn = cm:GetAttribute(ci)
								if cn ~= nil then
									return cn
								end
								local co = cm:FindFirstChild(ci, _T)
								if co then
									return cg(co, cj)
								end
							end
							local cn = ck or bq
							if cn then
								local co = cn:GetAttribute(ci)
								if co ~= nil then
									return co
								end
							end
							return cj
						end
						bU = function(ci)
							local c = ci or (bq and bq.Character)
							if not c then
								return nil
							end
							return c:FindFirstChild("CharacterState")
								or c:FindFirstChild("States")
								or c:FindFirstChild("Status")
						end
						bV = function(ci, cj)
							local ck = bU(ci)
							if not ck or type(cj) ~= "string" then
								return nil
							end
							return ck:FindFirstChild(cj)
						end
						bW = function(ci, cj, ck)
							local c = ci or (bq and bq.Character)
							if not c then
								return ck
							end
							local cl = bV(c, cj)
							if cl then
								return cg(cl, ck)
							end
							local cm = bU(c)
							if cm then
								local cn = cm:GetAttribute(cj)
								if cn ~= nil then
									return cn
								end
							end
							local cn = c:GetAttribute(cj)
							if cn ~= nil then
								return cn
							end
							return ck
						end
						bX = function(ci)
							if _tf(ci) == "Vector3" then
								return ci
							elseif _tf(ci) == "CFrame" then
								return ci.Position
							elseif _tf(ci) ~= "Instance" then
								return nil
							end
							if ci:IsA("BasePart") then
								return ci.Position
							elseif ci:IsA("Model") then
								local cj = ci:FindFirstChild("HumanoidRootPart")
									or ci.PrimaryPart
									or ci:FindFirstChildWhichIsA("BasePart", _T)
								if cj then
									return cj.Position
								end
								local ok, ck = _pc(function()
									return ci:GetPivot()
								end)
								if ok and ck then
									return ck.Position
								end
							elseif ci:IsA("ProximityPrompt") or ci:IsA("Attachment") then
								local cj = ci.Parent
								if cj and cj:IsA("BasePart") then
									return cj.Position
								elseif cj and cj:IsA("Attachment") and cj.Parent and cj.Parent:IsA("BasePart") then
									return cj.Parent.Position
								elseif cj and cj:IsA("Model") then
									return bX(cj)
								end
							elseif ci:IsA("PVInstance") then
								local ok, cj = _pc(function()
									return ci:GetPivot()
								end)
								if ok and cj then
									return cj.Position
								end
							end
							return nil
						end
						bY = function(ci)
							if _tf(ci) == "CFrame" then
								return ci
							elseif _tf(ci) == "Vector3" then
								return _cf(ci)
							elseif _tf(ci) ~= "Instance" then
								return nil
							end
							if ci:IsA("BasePart") then
								return ci.CFrame
							elseif ci:IsA("Model") then
								local cj = ci:FindFirstChild("HumanoidRootPart")
									or ci.PrimaryPart
									or ci:FindFirstChildWhichIsA("BasePart", _T)
								if cj then
									return cj.CFrame
								end
								local ok, ck = _pc(function()
									return ci:GetPivot()
								end)
								if ok then
									return ck
								end
							elseif ci:IsA("PVInstance") then
								local ok, cj = _pc(function()
									return ci:GetPivot()
								end)
								if ok then
									return cj
								end
							end
							local cj = bX(ci)
							return cj and _cf(cj) or nil
						end
						bZ = function()
							return workspace:FindFirstChild("Interactables")
								or workspace:FindFirstChild("WorldInteractables")
								or workspace:FindFirstChild("Map")
						end
						b0 = function(ci, cj)
							local ck = bZ()
							local cl = (ck and ck:FindFirstChild("Waygates")) or workspace:FindFirstChild("Waygates")
							if not cl then
								return nil
							end
							local cm = ci
							if not cm then
								local r = bq and bq.Character and bq.Character:FindFirstChild("HumanoidRootPart")
								cm = r and r.Position
							end
							if not cm then
								return nil
							end
							local cn = _tn(cj) or 40
							local co, cq = nil, nil
							for _, cr in _ip(cl:GetDescendants()) do
								if cr:IsA("ProximityPrompt") and cr.Enabled then
									local ct = bX(cr.Parent)
									if ct then
										local d = (ct - cm).Magnitude
										if d <= cn and (not cq or d < cq) then
											cq = d
											co = cr
										end
									end
								end
							end
							return co, cq
						end
						b1 = function(ci)
							local cj = {}
							local ck = bZ()
							local cl = ck
							if ci ~= "grass" and ck then
								local cm = ck:FindFirstChild("Environmental")
								if cm then
									cl = cm:FindFirstChild(ci) or cm
								end
							end
							if not cl then
								return cj
							end
							for _, cm in _ip(cl:GetDescendants()) do
								if cm:IsA("ProximityPrompt") and cm.Enabled then
									local cn = _ts(cm.ActionText or ""):lower()
									if ci ~= "grass" or cn:find("cut", 1, _T) or cn:find("trim", 1, _T) then
										_tin(cj, cm)
									end
								end
							end
							return cj
						end
						b2 = function(ci, cj)
							if type(ci) ~= "string" or ci == "" then
								return nil
							end
							local ck = ci:lower()
							local cl = bZ()
							local cm = {
								workspace:FindFirstChild("NPCs"),
								cl and cl:FindFirstChild("NPCs"),
								workspace:FindFirstChild("Live"),
								cl,
								workspace,
							}
							local cn, co = nil, math.huge
							for _, cq in _ip(cm) do
								if cq then
									local cr = cq:FindFirstChild(ci, _T)
									if cr then
										return cr
									end
									for _, ct in _ip(cq:GetChildren()) do
										if ct.Name:lower():find(ck, 1, _T) then
											if cj then
												local p = bX(ct)
												local d = p and (p - cj).Magnitude or math.huge
												if d < co then
													co = d
													cn = ct
												end
											else
												return ct
											end
										end
									end
									if cn then
										return cn
									end
								end
							end
							return nil
						end
						b3 = function()
							if not bq then
								return _F
							end
							if bq:GetAttribute("DialogueOpenedAt") ~= nil then
								return _T
							end
							local ci = bq.Character
							if ci and ci:GetAttribute("InDialogue") == _T then
								return _T
							end
							local pg = bq:FindFirstChildOfClass("PlayerGui")
							if pg then
								for _, cj in _ip({ "Dialogue", "DialogueGui", "Dialog", "NPCDialogue", "DialogueUI" }) do
									local g = pg:FindFirstChild(cj)
									if g then
										if g:IsA("ScreenGui") and g.Enabled then
											return _T
										elseif g:IsA("GuiObject") and g.Visible then
											return _T
										end
									end
								end
							end
							return _F
						end
						b4 = function(ci)
							local c = ci or (bq and bq.Character)
							if not c then
								return _F
							end
							if bW(c, "NoActServer", _F) == _T then
								return _T
							end
							if c:GetAttribute("LedgeGrab") == _T or c:GetAttribute("Hanging") == _T then
								return _T
							end
							local cj = c:FindFirstChildOfClass("Humanoid")
							if cj then
								local ok, st = _pc(function()
									return cj:GetState()
								end)
								if ok and st == Enum.HumanoidStateType.Climbing then
									return _T
								end
							end
							return _F
						end
						b5 = function()
							local ci = bR("Injuries")
							if ci then
								for _, ch in _ip(ci:GetChildren()) do
									if ch:IsA("BoolValue") and ch.Value == _T then
										return _T, ch.Name
									elseif ch:IsA("NumberValue") or ch:IsA("IntValue") then
										if ch.Value > 0 then
											return _T, ch.Name
										end
									end
								end
							end
							local cj = bq and bq.Character
							if cj and (bW(cj, "Injured", _F) == _T or cj:GetAttribute("Injured") == _T) then
								return _T, "CharacterState"
							end
							return _F, nil
						end
						b6 = function()
							local ci = bq and bq.Character
							local cj = _tn(bT("CombatTag", 0)) or 0
							if ci then
								local ck = _tn(bW(ci, "CombatTag", 0)) or 0
								if ck > cj then
									cj = ck
								end
								local cl = _tn(ci:GetAttribute("CombatTag")) or 0
								if cl > cj then
									cj = cl
								end
							end
							if bq then
								local ck = _tn(bq:GetAttribute("CombatTag")) or 0
								if ck > cj then
									cj = ck
								end
							end
							return cj
						end
						b7 = function()
							local ci = _ts(bT("EquippedWeapon", "") or "")
							local cj = bR("Inventory")
							if ci == "" or not cj then
								return nil, 0, 0, ci
							end
							local ck = cj:FindFirstChild(ci)
							if not ck then
								return nil, 0, 0, ci
							end
							local cl = _tn(bS(ck, "Stored_WeaponLevel", 0)) or 0
							local cm = _tn(bS(ck, "WeaponUpgrades", bS(ck, "Upgrades", 0))) or 0
							return ck, cl, cm, ci
						end
						b8 = function()
							local ci = {}
							local cj = bR("MapData.WaygatesUnlocked")
							if cj then
								for _, ch in _ip(cj:GetChildren()) do
									if ch:IsA("BoolValue") then
										ci[ch.Name] = (ch.Value == _T)
									else
										ci[ch.Name] = _T
									end
								end
							end
							return ci
						end
						b9 = function()
							local ci = {}
							local cj = bR("MapData.AreasDiscovered")
							if cj then
								for _, ch in _ip(cj:GetChildren()) do
									if ch:IsA("BoolValue") then
										ci[ch.Name] = (ch.Value == _T)
									else
										ci[ch.Name] = _T
									end
								end
							end
							return ci
						end
						b_ = function(ci)
							local v = _tn(bS("Skills", ci, 0))
							if v then
								return v
							end
							v = _tn(bS("BasicSkills", ci, 0))
							if v then
								return v
							end
							return _tn(bS("RaceSkills", ci, 0)) or 0
						end
						ca = function()
							local ci = { ServerName = "", ServerRegion = "", ActivePvEEvent = "", NextPvEEventAt = 0 }
							local cj = bL("ServerInformation")
							if not cj then
								cj = be:FindFirstChild("ServerInformation")
							end
							if cj then
								ci.ServerName = _ts(bS(cj, "ServerName", "") or "")
								ci.ServerRegion = _ts(bS(cj, "ServerRegion", "") or "")
								ci.ActivePvEEvent = _ts(bS(cj, "ActivePvEEvent", "") or "")
								ci.NextPvEEventAt = _tn(bS(cj, "NextPvEEventAt", 0)) or 0
							end
							return ci
						end
						cb = function(id, ci)
							if type(id) ~= "string" or type(ci) ~= "function" then
								return _F
							end
							S.Modules.Registry[id] = ci
							S.Modules.Loaded[id] = nil
							return _T
						end
						cc = function(id)
							if S.Modules.Loaded[id] ~= nil then
								return S.Modules.Loaded[id]
							end
							local ci = S.Modules.Registry[id]
							if type(ci) == "function" then
								local ok, cj = _pc(ci, a3)
								if ok and cj ~= nil then
									S.Modules.Loaded[id] = cj
									return cj
								end
							end
							return nil
						end
						bt.Catalog = ce
						bs.GetSharedFolder = bK
						bs.GetSharedChild = bL
						bs.SafeRequire = bM
						bs.RequireSharedModule = bN
						bs.GetPlayerDataFolder = bO
						bs.IsDataReady = bP
						bs.IsInSlotLobby = bQ
						bs.DataInst = bR
						bs.DataVal = bS
						bs.GetDataValue = bT
						bs.GetCharacterStateFolder = bU
						bs.StateInst = bV
						bs.StateVal = bW
						bs.GetEntityPosition = bX
						bs.GetEntityCFrame = bY
						bs.GetInteractables = bZ
						bs.FindNearestWaygatePrompt = b0
						bs.FindChorePrompts = b1
						bs.FindNearestNPC = b2
						bs.IsDialogueOpen = b3
						bs.IsLedgeHung = b4
						bs.IsInjured = b5
						bs.GetCombatTag = b6
						bs.GetEquippedWeaponInfo = b7
						bs.GetUnlockedWaygates = b8
						bs.GetDiscoveredAreas = b9
						bs.GetSkillLevel = b_
						bs.GetServerInfo = ca
						bs.RegisterModule = cb
						bs.RequireModule = cc
						bs.GetProgressSnapshot = function()
							local ci = bR("Inventory")
							local cj = 0
							local ck = 0
							if ci then
								local cl = ci:FindFirstChild("Coal")
								local cm = ci:FindFirstChild("Iron")
								cj = cl and (_tn(bS(cl, "Quantity", 1)) or 1) or 0
								ck = cm and (_tn(bS(cm, "Quantity", 1)) or 1) or 0
							end
							local cl = _tn(bT("InvestmentTotal", 0)) or 0
							local cm = _tn(bT("InvestmentUsed", 0)) or 0
							return {
								Level = _tn(bT("Stats.Level", 1)) or 1,
								Exp = _tn(bT("Stats.Experience", 0)) or 0,
								ExpNeeded = _tn(bT("Stats.ExperienceNeeded", 0)) or 0,
								Coins = _tn(bT("Coins", 0)) or 0,
								GoldCoins = _tn(bT("GoldCoins", 0)) or 0,
								MagicMarks = _tn(bT("MagicMarks", 0)) or 0,
								MagicMastery = _tn(bT("MagicMastery", 0)) or 0,
								MarkAwakened = bT("MarkAwakened", _F) == _T,
								SecondthReleased = bT("SecondthReleased", _F) == _T,
								BroomUpgrades = _tn(bT("BroomUpgrades", 0)) or 0,
								FreeSP = _mx(0, cl - cm),
								CurrentQuest = _ts(bT("Quests.CurrentQuest", "") or ""),
								CurrentMainQuest = _ts(bT("Quests.CurrentMainQuest", "") or ""),
								Academy = _ts(bT("Academy", "") or ""),
								Clan = _ts(bT("Clan", "") or ""),
								Coal = cj,
								Iron = ck,
								Injured = _sl(1, b5()),
								CombatTag = b6(),
							}
						end
					end
					local ce
					local cg
					local ci
					local cj
					local ck
					do
						local cl = {
							RequestModule = {
								kind = "RemoteEvent",
								category = "Combat/Misc",
								defaultCooldown = 0.15,
								signature = "(category: string, action: string, subVariant: string?, arg: any)",
							},
							UpdateCharacterState = {
								kind = "RemoteEvent",
								category = "Combat/State",
								defaultCooldown = 0.01,
								signature = "('Blocking', bool) | (nil, true, valueType, stateName, true, val)",
							},
							AdjustPowerOutput = {
								kind = "RemoteEvent",
								category = "Combat/Magic",
								defaultCooldown = 0.3,
								signature = "(percent: number)",
							},
							UnleashSecondth = {
								kind = "RemoteEvent",
								category = "Combat/Magic",
								defaultCooldown = 1.0,
								signature = "()",
							},
							UseSkill = {
								kind = "RemoteEvent",
								category = "Combat/Magic",
								defaultCooldown = 0.15,
								signature = "(skillKeyOrName: string, extra: any?)",
							},
							HeavyAttack = {
								kind = "RemoteEvent",
								category = "Combat/Melee",
								defaultCooldown = 0.25,
								signature = "(...)",
							},
							AscendWeapon = {
								kind = "RemoteEvent",
								category = "Progression/Forge",
								defaultCooldown = 2.0,
								signature = "()",
							},
							UpgradeWeapon = {
								kind = "RemoteEvent",
								category = "Progression/Forge",
								defaultCooldown = 2.0,
								hasReply = _T,
								signature = "()",
							},
							UpgradeBroom = {
								kind = "RemoteEvent",
								category = "Progression/Movement",
								defaultCooldown = 2.0,
								hasReply = _T,
								signature = "()",
							},
							ExchangeOre = {
								kind = "RemoteEvent",
								category = "Progression/Forge",
								defaultCooldown = 2.0,
								signature = "('WoodExchange'|'CopperExchange'|'IronExchange'|'GoldExchange'|'ObsidianExchange')",
							},
							ItemStorage = {
								kind = "RemoteEvent",
								category = "Economy/Storage",
								defaultCooldown = 1.5,
								signature = "('Deposit'|'Withdraw', 'Pouch'|itemName)",
							},
							SellTrinkets = {
								kind = "RemoteEvent",
								category = "Economy/Shop",
								defaultCooldown = 1.5,
								signature = "(...)",
							},
							CraftItem = {
								kind = "RemoteEvent",
								category = "Economy/Craft",
								defaultCooldown = 1.5,
								signature = "(recipeName: string, count: number?)",
							},
							InvestStat = {
								kind = "RemoteEvent",
								category = "Progression/Stats",
								defaultCooldown = 0.25,
								signature = "(statName: string, points: number?)",
							},
							SpendStatPoint = {
								kind = "RemoteEvent",
								category = "Progression/Stats",
								defaultCooldown = 0.25,
								signature = "(statName: string, points: number?)",
							},
							RollClan = {
								kind = "RemoteEvent",
								category = "Progression/Clan",
								defaultCooldown = 1.5,
								signature = "(mode: string?)",
							},
							TakeQuest = {
								kind = "RemoteEvent",
								category = "Quests",
								defaultCooldown = 8.0,
								signature = "(questName: string)",
							},
							CompleteQuest = {
								kind = "RemoteEvent",
								category = "Quests",
								defaultCooldown = 3.0,
								signature = "(questName: string, extraData: table?)",
							},
							GetQuestItem = {
								kind = "RemoteEvent",
								category = "Quests",
								defaultCooldown = 8.0,
								signature = "(itemName: string)",
							},
							TakeBounty = {
								kind = "RemoteEvent",
								category = "PvP/Bounty",
								defaultCooldown = 5.0,
								signature = "('Clear'|'Take'|'ioi', targetNameOrFindActive: string)",
							},
							BountyRewards = {
								kind = "RemoteEvent",
								category = "PvP/Bounty",
								defaultCooldown = 2.0,
								signature = "(itemName: string?)",
							},
							GuildHuntAction = {
								kind = "RemoteEvent",
								category = "Guilds",
								defaultCooldown = 1.0,
								hasReply = _T,
								signature = "(action: string, data: any?)",
							},
							FactionAction = {
								kind = "RemoteEvent",
								category = "Factions",
								defaultCooldown = 10.0,
								signature = "('Join', factionName: string)",
							},
							SetupTrainerTrial = {
								kind = "RemoteEvent",
								category = "Progression/Marks",
								defaultCooldown = 10.0,
								signature = "(magicType: string, trainerNpcName: string)",
							},
							StartExpedition = {
								kind = "RemoteEvent",
								category = "Expeditions",
								defaultCooldown = 3.0,
								signature = "(regionName: string?)",
							},
							RequestCFX = {
								kind = "RemoteEvent",
								category = "Effects/Expedition",
								defaultCooldown = 0.5,
								signature = "(...)",
							},
							JoinEvent = {
								kind = "RemoteEvent",
								category = "Events",
								defaultCooldown = 3.0,
								signature = "(eventName: string?)",
							},
							ChooseSlot = {
								kind = "RemoteEvent",
								category = "Lobby/Slot",
								defaultCooldown = 2.0,
								signature = "(slotIndex: number)",
							},
							LoadSlot = {
								kind = "RemoteEvent",
								category = "Lobby/Slot",
								defaultCooldown = 2.0,
								signature = "(slotIndex: number)",
							},
							RequestServerDirectory = {
								kind = "RemoteEvent",
								category = "Server",
								defaultCooldown = 1.0,
								signature = "(filters: table)",
							},
							TransferServer = {
								kind = "RemoteEvent",
								category = "Server",
								defaultCooldown = 3.0,
								signature = "(placeId: number, jobId: string, guid: string)",
							},
							ChatCommand = {
								kind = "RemoteFunction",
								category = "Utility/Chat",
								defaultCooldown = 1.0,
								signature = "(commandString: string)",
							},
							InviteParty = {
								kind = "RemoteEvent",
								category = "Social/Party",
								defaultCooldown = 1.0,
								signature = "(targetPlayer: Player)",
							},
							RedeemCode = {
								kind = "RemoteEvent",
								category = "Utility/Codes",
								defaultCooldown = 0.4,
								signature = "(code: string)",
							},
							SendNotification = {
								kind = "RemoteEvent",
								category = "ClientFeed",
								defaultCooldown = 0,
								hasReply = _T,
								signature = "(titleOrText: any, ...)",
							},
							RewardFeed = {
								kind = "RemoteEvent",
								category = "ClientFeed",
								defaultCooldown = 0,
								hasReply = _T,
								signature = "(rewardInfo: any, ...)",
							},
						}
						local function cm(cn, co, cq, cr, ct)
							local cu = S.Remotes.TrafficLog
							local cv = {
								t = os.clock(),
								kind = cn,
								name = co,
								ok = cr == _T,
								arg1 = cq[1] ~= nil and _ts(cq[1]) or nil,
								arg2 = cq[2] ~= nil and _ts(cq[2]) or nil,
								argCount = #cq,
								result = ct ~= nil and _ts(ct) or nil,
							}
							_tin(cu, cv)
							local cw = S.Remotes.MaxTrafficEntries or 200
							while #cu > cw do
								_trm(cu, 1)
							end
						end
						ce = function()
							local shared = bK()
							if shared then
								local cn = shared:FindFirstChild("Remotes")
								if cn then
									return cn
								end
							end
							if be then
								local cn = be:FindFirstChild("Remotes")
								if cn then
									return cn
								end
								local co = be:FindFirstChild("Remotes", _T)
								if co then
									return co
								end
							end
							return nil
						end
						local function cn(co)
							return co
								and (
									co:IsA("RemoteEvent")
									or co:IsA("RemoteFunction")
									or co:IsA("UnreliableRemoteEvent")
								)
						end
						cg = function(co, cq)
							if type(co) ~= "string" or co == "" then
								return nil
							end
							local cr = S.Remotes.Cache[co]
							if cr and cr.Parent then
								return cr
							end
							S.Remotes.Cache[co] = nil
							local function ct()
								local cu = ce()
								if cu then
									local cv = cu:FindFirstChild(co)
									if cn(cv) then
										return cv
									end
									local cw = cu:FindFirstChild(co, _T)
									if cn(cw) then
										return cw
									end
								end
								if be then
									local cv = be:FindFirstChild(co, _T)
									if cn(cv) then
										return cv
									end
								end
								return nil
							end
							local cu = ct()
							if cu then
								S.Remotes.Cache[co] = cu
								return cu
							end
							local cv = _tn(cq) or 0
							if cv > 0 then
								local cw = os.clock() + cv
								while os.clock() < cw and not S.Unloaded do
									_tkw(0.25)
									cu = ct()
									if cu then
										S.Remotes.Cache[co] = cu
										return cu
									end
								end
							end
							return nil
						end
						if be and not S.Remotes.FolderWatcher then
							S.Remotes.FolderWatcher = be.DescendantRemoving:Connect(function(co)
								if cn(co) and S.Remotes.Cache[co.Name] == co then
									S.Remotes.Cache[co.Name] = nil
								end
							end)
							a7.FrameworkRemoteCacheWatch = S.Remotes.FolderWatcher
						end
						local function co(cq, a1, a2)
							return _ts(cq) .. "|" .. _ts(a1) .. "|" .. _ts(a2)
						end
						ci = function(cq, cr, ...)
							local ct = cl[cq]
							local cd = _tn(cr)
							if cd == nil and ct then
								cd = ct.defaultCooldown or 0
							end
							cd = cd or 0
							local cu = table.pack(...)
							local cv = co(cq, cu[1], cu[2])
							local cw = os.clock()
							if cd > 0 then
								local cx = S.Remotes.LastSent[cv] or 0
								if cw - cx < cd then
									return _F, "throttled"
								end
							end
							local cx = cg(cq)
							if not cx then
								cm("FireServer:Missing", cq, cu, _F, "remote_not_found")
								return _F, "remote_not_found"
							end
							S.Remotes.LastSent[cv] = cw
							local ok, cy = _pc(function()
								if cx:IsA("RemoteEvent") or cx:IsA("UnreliableRemoteEvent") then
									cx:FireServer(table.unpack(cu, 1, cu.n))
								elseif cx:IsA("RemoteFunction") then
									cx:InvokeServer(table.unpack(cu, 1, cu.n))
								end
							end)
							cm("FireServer", cq, cu, ok, cy)
							return ok, cy
						end
						cj = function(cq, ...)
							local cr = table.pack(...)
							local ct = cg(cq)
							if not ct then
								cm("InvokeServer:Missing", cq, cr, _F, "remote_not_found")
								return _F, "remote_not_found"
							end
							local ok, cu = _pc(function()
								if ct:IsA("RemoteFunction") then
									return ct:InvokeServer(table.unpack(cr, 1, cr.n))
								elseif ct:IsA("RemoteEvent") or ct:IsA("UnreliableRemoteEvent") then
									ct:FireServer(table.unpack(cr, 1, cr.n))
									return _T
								end
								return nil
							end)
							cm("InvokeServer", cq, cr, ok, ok and "ok" or cu)
							return ok, cu
						end
						ck = function(cq, cr, ct)
							if type(cq) ~= "string" or type(ct) ~= "function" then
								return nil
							end
							local cu = _ts(cr or ("RemoteListen_" .. cq))
							ba(cu)
							local cv = cg(cq, 2)
							if not cv or not (cv:IsA("RemoteEvent") or cv:IsA("UnreliableRemoteEvent")) then
								return nil
							end
							local cw = cv.OnClientEvent:Connect(function(...)
								S.Remotes.LastReplies[cq] = { at = os.clock(), args = table.pack(...) }
								a_(ct, ...)
							end)
							a7[cu] = cw
							S.Hooks.RemoteListeners[cu] = cw
							return cw
						end
						_tks(function()
							for _, cq in _ip({
								"UpgradeWeapon",
								"UpgradeBroom",
								"GuildHuntAction",
								"SendNotification",
								"RewardFeed",
							}) do
								if S.Unloaded then
									break
								end
								local cr = cg(cq)
								if cr and (cr:IsA("RemoteEvent") or cr:IsA("UnreliableRemoteEvent")) then
									local ct = "FrameworkFeed_" .. cq
									if not a7[ct] then
										a7[ct] = cr.OnClientEvent:Connect(function(...)
											S.Remotes.LastReplies[cq] = { at = os.clock(), args = table.pack(...) }
										end)
										S.Hooks.RemoteListeners[ct] = a7[ct]
									end
								end
							end
						end)
						bt.Signatures = cl
						bt.GetRemotesFolder = ce
						bt.Resolve = cg
						bt.Send = ci
						bt.Invoke = cj
						bt.Listen = ck
						bt.GetLastReply = function(cq)
							return S.Remotes.LastReplies[cq]
						end
						bt.GetTrafficLog = function()
							return S.Remotes.TrafficLog
						end
						bt.DumpResolved = function()
							local cq = {}
							local cr = ce()
							if cr then
								for _, ct in _ip(cr:GetDescendants()) do
									if cn(ct) then
										cq[ct.Name] = ct.ClassName
										S.Remotes.Cache[ct.Name] = ct
									end
								end
							end
							return cq
						end
						bt.RequestModule = function(cq, cr, ct, cu, cv)
							return ci("RequestModule", cv or 0.15, cq, cr, ct, cu)
						end
						bt.Dash = function(cq, cr, ct)
							local cu = cq
							if _tf(cu) ~= "Vector3" then
								local cv = bq and bq.Character
								local cw = cv and cv:FindFirstChild("HumanoidRootPart")
								cu = cw and cw.CFrame.LookVector or _vn(0, 0, -1)
							end
							return ci("RequestModule", ct or 0.15, "Misc", "Dash", cr, cu)
						end
						bt.ToggleWeaponEquip = function(cq)
							local ok = ci("RequestModule", 0.35, "Misc", "WeaponHandler", nil, cq)
							if not ok then
								local cr = bq and bq.Character
								local bp = bq and bq:FindFirstChildOfClass("Backpack")
								if cq and cr and bp then
									local ct = bp:FindFirstChildOfClass("Tool")
									local cu = cr:FindFirstChildOfClass("Humanoid")
									if ct and cu then
										_pc(function()
											cu:EquipTool(ct)
										end)
										return _T
									end
								end
							end
							return ok
						end
						bt.SetBlocking = function(cq, cr)
							return ci("UpdateCharacterState", cr or 0.01, "Blocking", cq == _T)
						end
						bt.SetCharacterStateValue = function(cq, cr, ct, cu)
							return ci("UpdateCharacterState", cu or 0.05, nil, _T, ct or "BoolValue", cq, _T, cr)
						end
						bt.UnhangLedge = function()
							local ok = ci("UpdateCharacterState", 0.1, nil, _T, "BoolValue", "NoActServer", _T, _F)
							local cq = bq and bq.Character
							local cr = cq and cq:FindFirstChildOfClass("Humanoid")
							if cr then
								_pc(function()
									cr:ChangeState(Enum.HumanoidStateType.Jumping)
								end)
							end
							return ok
						end
						bt.AdjustPowerOutput = function(cq)
							local cr = _mc(_mf(_tn(cq) or 100), 10, 100)
							return ci("AdjustPowerOutput", 0.3, cr)
						end
						bt.UnleashSecondth = function()
							if cg("UnleashSecondth") then
								return ci("UnleashSecondth", 1.0)
							end
							if cg("RequestModule") then
								return ci("RequestModule", 1.0, "Misc", "Secondth", nil, _T)
							end
							return _F
						end
						bt.UseSkill = function(cq, cr)
							if cg("UseSkill") then
								return ci("UseSkill", 0.15, cq, cr)
							end
							if cg("RequestModule") then
								return ci("RequestModule", 0.15, "Combat", "Skill", nil, cq)
							end
							return _F
						end
						bt.HeavyAttack = function(cq)
							if cg("HeavyAttack") then
								return ci("HeavyAttack", 0.25, cq)
							end
							if cg("RequestModule") then
								return ci("RequestModule", 0.25, "Combat", "Heavy", nil, cq)
							end
							return _F
						end
						bt.AscendWeapon = function()
							return ci("AscendWeapon", 2.0)
						end
						bt.UpgradeWeapon = function()
							return ci("UpgradeWeapon", 2.0)
						end
						bt.UpgradeBroom = function()
							return ci("UpgradeBroom", 2.0)
						end
						bt.ExchangeOre = function(cq)
							local cr = _ts(cq or "ObsidianExchange")
							return ci("ExchangeOre", 2.0, cr)
						end
						bt.ItemStorage = function(cq, cr)
							return ci("ItemStorage", 1.5, cq or "Deposit", cr or "Pouch")
						end
						bt.DepositPouch = function()
							return ci("ItemStorage", 1.5, "Deposit", "Pouch")
						end
						bt.SellTrinkets = function(...)
							return ci("SellTrinkets", 1.5, ...)
						end
						bt.InvestStat = function(cq, cr)
							local ct = _mx(1, _mf(_tn(cr) or 1))
							if cg("InvestStat") then
								return ci("InvestStat", 0.25, cq, ct)
							elseif cg("SpendStatPoint") then
								return ci("SpendStatPoint", 0.25, cq, ct)
							elseif cg("RequestModule") then
								return ci("RequestModule", 0.25, "Progression", "InvestStat", cq, ct)
							end
							return _F, "no_stat_remote"
						end
						bt.RollClan = function(cq)
							if cg("RollClan") then
								return ci("RollClan", 1.5, cq)
							elseif cg("RequestModule") then
								return ci("RequestModule", 1.5, "Misc", "RollClan", nil, cq)
							end
							return _F, "no_clan_remote"
						end
						bt.TakeQuest = function(cq, cr)
							return ci("TakeQuest", cr or 8.0, cq)
						end
						bt.CompleteQuest = function(cq, cr, ct)
							if cr ~= nil then
								return ci("CompleteQuest", ct or 3.0, cq, cr)
							end
							return ci("CompleteQuest", ct or 3.0, cq)
						end
						bt.GetQuestItem = function(cq, cr)
							return ci("GetQuestItem", cr or 8.0, cq)
						end
						bt.ClearBounty = function(cq)
							return ci("TakeBounty", 5.0, "Clear", cq or "FindActiveBounty")
						end
						bt.TakeBounty = function(cq, cr)
							return ci("TakeBounty", 5.0, cr or "Take", cq)
						end
						bt.TurnInSkulls = function(cq)
							return ci("BountyRewards", 2.0, cq or "Skull Trophy")
						end
						bt.GuildHuntAction = function(cq, cr, ct)
							return ci("GuildHuntAction", ct or 1.0, cq, cr)
						end
						bt.JoinFaction = function(cq)
							return ci("FactionAction", 10.0, "Join", cq)
						end
						bt.SetupTrainerTrial = function(cq, cr)
							local ct = bt.Catalog or {}
							local cu = ct.MARK_TRAINERS or {}
							local cv = cr or cu[cq] or cr
							return ci("SetupTrainerTrial", 10.0, cq, cv)
						end
						bt.IsPrivateServer = function()
							return be and be:FindFirstChild("PrivateServer") ~= nil
						end
						bt.GetTerritoryPoints = function()
							return workspace and workspace:FindFirstChild("TerritoryPoints") or nil
						end
						bt.StartExpedition = function(cq)
							return ci("StartExpedition", 3.0, cq)
						end
						bt.RequestCFX = function(...)
							return ci("RequestCFX", 0.5, ...)
						end
						bt.JoinEvent = function(cq)
							return ci("JoinEvent", 3.0, cq)
						end
						bt.ChooseSlot = function(cq)
							return ci("ChooseSlot", 2.0, _tn(cq) or 1)
						end
						bt.LoadSlot = function(cq)
							return ci("LoadSlot", 2.0, _tn(cq) or 1)
						end
						bt.RequestServerDirectory = function(cq)
							return ci("RequestServerDirectory", 1.0, cq or {})
						end
						bt.TransferServer = function(cq, cr)
							if b6() >= 1 then
								return _F, "combat_tagged"
							end
							if type(cq) ~= "string" or cq == "" then
								return _F, "invalid_job_id"
							end
							local ct = bl and bl:GenerateGUID(_F) or _ts(math.random(100000, 999999))
							return ci("TransferServer", 3.0, _tn(cr) or game.PlaceId, cq, ct)
						end
						bt.ChatCommand = function(cq)
							return cj("ChatCommand", _ts(cq or "/return"))
						end
						bt.InviteParty = function(cq)
							return ci("InviteParty", 1.0, cq)
						end
						bt.RedeemCode = function(cq)
							return ci("RedeemCode", 0.4, _ts(cq))
						end
					end
					local cl
					local cm
					local cn
					local co
					local cq
					local cr
					local ct
					local cu
					local cv
					local cw = {}
					do
						local cx = bx("ScriptContext")
						local cy = bx("GuiService")
						cl = function()
							if S.Hooks.Installed.AntiKick then
								return _T
							end
							if cx then
								_pc(function()
									bG(cx.Error, "ScriptContext_Error")
								end)
							end
							if cy then
								_pc(function()
									bG(cy.ErrorMessageChanged, "GuiService_ErrorMessageChanged")
								end)
							end
							if bq and bu.hookfunction and bu.newcclosure then
								_pc(function()
									local cz = bq.Kick
									if type(cz) == "function" and not S.Hooks.OriginalFunctions.LocalPlayerKick then
										local cA
										cA = bu.hookfunction(
											cz,
											bu.newcclosure(function(self, ...)
												local cB = bu.checkcaller and bu.checkcaller()
												if self == bq and not cB then
													return nil
												end
												return cA(self, ...)
											end)
										)
										S.Hooks.OriginalFunctions.LocalPlayerKick = cA
									end
								end)
							end
							if bu.hookmetamethod and bu.newcclosure and bu.getnamecallmethod then
								_pc(function()
									if not S.Hooks.OriginalFunctions.GameNamecall then
										local cz
										cz = bu.hookmetamethod(
											game,
											"__namecall",
											bu.newcclosure(function(self, ...)
												local cA = bu.checkcaller and bu.checkcaller()
												if not cA then
													local cB = bu.getnamecallmethod()
													if self == bq and (cB == "Kick" or cB == "kick") then
														return nil
													end
												end
												return cz(self, ...)
											end)
										)
										S.Hooks.OriginalFunctions.GameNamecall = cz
									end
								end)
							elseif
								bu.getrawmetatable
								and bu.setreadonly
								and bu.newcclosure
								and bu.getnamecallmethod
							then
								_pc(function()
									local mt = bu.getrawmetatable(game)
									if
										type(mt) == "table"
										and type(mt.__namecall) == "function"
										and not S.Hooks.OriginalFunctions.RawNamecall
									then
										local cz = mt.__namecall
										local cA = bu.isreadonly and bu.isreadonly(mt)
										bu.setreadonly(mt, _F)
										mt.__namecall = bu.newcclosure(function(self, ...)
											local cB = bu.checkcaller and bu.checkcaller()
											if not cB then
												local cC = bu.getnamecallmethod()
												if self == bq and (cC == "Kick" or cC == "kick") then
													return nil
												end
											end
											return cz(self, ...)
										end)
										if cA ~= _F then
											bu.setreadonly(mt, _T)
										end
										S.Hooks.OriginalFunctions.RawNamecall = cz
										S.Hooks.OriginalFunctions.RawMetatable = mt
									end
								end)
							end
							S.Hooks.Installed.AntiKick = _T
							return _T
						end
						cm = function()
							bH("ScriptContext_Error")
							bH("GuiService_ErrorMessageChanged")
							if bq and bu.hookfunction and S.Hooks.OriginalFunctions.LocalPlayerKick then
								_pc(function()
									bu.hookfunction(bq.Kick, S.Hooks.OriginalFunctions.LocalPlayerKick)
								end)
								S.Hooks.OriginalFunctions.LocalPlayerKick = nil
							end
							if bu.hookmetamethod and S.Hooks.OriginalFunctions.GameNamecall then
								_pc(function()
									bu.hookmetamethod(game, "__namecall", S.Hooks.OriginalFunctions.GameNamecall)
								end)
								S.Hooks.OriginalFunctions.GameNamecall = nil
							elseif
								S.Hooks.OriginalFunctions.RawMetatable
								and S.Hooks.OriginalFunctions.RawNamecall
								and bu.setreadonly
							then
								_pc(function()
									local mt = S.Hooks.OriginalFunctions.RawMetatable
									bu.setreadonly(mt, _F)
									mt.__namecall = S.Hooks.OriginalFunctions.RawNamecall
									bu.setreadonly(mt, _T)
								end)
								S.Hooks.OriginalFunctions.RawMetatable = nil
								S.Hooks.OriginalFunctions.RawNamecall = nil
							end
							S.Hooks.Installed.AntiKick = _F
						end
						local function cz(fn, cA, cB)
							if type(fn) ~= "function" or cA > 3 or cB[fn] then
								return nil, nil
							end
							cB[fn] = _T
							if bu.islclosure and not bu.islclosure(fn) then
								return nil, nil
							end
							local cC = _F
							if bu.getconstants then
								local cD, cE = _pc(bu.getconstants, fn)
								if cD and type(cE) == "table" then
									for _, c in _pr(cE) do
										if c == "FallDamage" or c == "FallDamageRemote" or c == "TakeFallDamage" then
											cC = _T
											break
										end
									end
								end
							end
							if bu.getupvalues then
								local cD, cE = _pc(bu.getupvalues, fn)
								if cD and type(cE) == "table" then
									if cC then
										for cF, uv in _pr(cE) do
											if type(uv) == "number" then
												return fn, cF
											end
										end
									end
									for _, uv in _pr(cE) do
										if type(uv) == "function" then
											local cF, cG = cz(uv, cA + 1, cB)
											if cF then
												return cF, cG
											end
										elseif type(uv) == "table" then
											for _, tv in _pr(uv) do
												if type(tv) == "function" then
													local cF, cG = cz(tv, cA + 1, cB)
													if cF then
														return cF, cG
													end
												end
											end
										end
									end
								end
							end
							return nil, nil
						end
						cn = function(cA)
							local nf = S.Hooks.NoFall
							local cB = os.clock()
							if not cA and nf.inner and nf.slot and (cB - (nf.lastScanAt or 0) < 5) then
								return nf.inner, nf.slot
							end
							nf.lastScanAt = cB
							nf.scanned = _T
							local cC = {}
							if bu.getconnections and bf then
								local ok = _pc(function()
									for _, cD in _ip(bu.getconnections(bf.Heartbeat)) do
										if cD and type(cD.Function) == "function" then
											local cE, cF = cz(cD.Function, 1, cC)
											if cE and cF then
												nf.inner = cE
												nf.slot = cF
												return
											end
										end
									end
								end)
								if ok and nf.inner and nf.slot then
									return nf.inner, nf.slot
								end
							end
							if bu.getgc then
								_pc(function()
									for _, cD in _ip(bu.getgc(_F)) do
										if type(cD) == "function" and not cC[cD] then
											local cE, cF = cz(cD, 1, cC)
											if cE and cF then
												nf.inner = cE
												nf.slot = cF
												return
											end
										end
									end
								end)
							end
							return nf.inner, nf.slot
						end
						co = function(cA)
							local nf = S.Hooks.NoFall
							local y = _tn(cA)
							if not y then
								local cB = bq and bq.Character
								local cC = cB and cB:FindFirstChild("HumanoidRootPart")
								if cC then
									y = cC.Position.Y
								end
							end
							if not y then
								return _F
							end
							if not (nf.inner and nf.slot) then
								cn(_F)
							end
							if nf.inner and nf.slot and bu.setupvalue then
								local ok = _pc(bu.setupvalue, nf.inner, nf.slot, y)
								if ok then
									nf.lastY = y
									return _T
								else
									nf.inner = nil
									nf.slot = nil
								end
							end
							return _F
						end
						local function cA(cB)
							if not cB or not cB:IsA("BasePart") then
								return _F
							end
							local cC = cB.Name:lower()
							if
								cC:find("kill", 1, _T)
								or cC:find("lava", 1, _T)
								or cC:find("hazard", 1, _T)
								or cC:find("void", 1, _T)
								or cC:find("acid", 1, _T)
								or cC:find("spike", 1, _T)
								or cC:find("damagebrick", 1, _T)
							then
								return _T
							end
							local p = cB.Parent
							while p and p ~= workspace do
								local cD = p.Name:lower()
								if cD:find("killbrick", 1, _T) or cD == "kill" or cD:find("hazards", 1, _T) then
									return _T
								end
								p = p.Parent
							end
							return _F
						end
						local function cB(cC)
							if not cC or not cC:IsA("BasePart") then
								return
							end
							if S.Hooks.ModifiedParts[cC] == nil then
								S.Hooks.ModifiedParts[cC] = cC.CanTouch
							end
							_pc(function()
								cC.CanTouch = _F
							end)
							bG(cC.Touched, "Killbricks_Touched")
						end
						cq = function(cC)
							a6.NoKillbricks = cC == _T
							ba("FrameworkNoKillbricksWatch")
							if cC then
								for _, cD in _ip(workspace:GetDescendants()) do
									if cA(cD) then
										cB(cD)
									end
								end
								a7.FrameworkNoKillbricksWatch = workspace.DescendantAdded:Connect(function(cD)
									if a6.NoKillbricks and not S.Unloaded and cA(cD) then
										cB(cD)
									end
								end)
							else
								for cD, cE in _pr(S.Hooks.ModifiedParts) do
									if cD and cD.Parent then
										_pc(function()
											cD.CanTouch = cE
										end)
									end
									S.Hooks.ModifiedParts[cD] = nil
								end
								bH("Killbricks_Touched")
							end
						end
						local cC =
							{ "Stun", "NoAct", "NoMoveFake", "Ragdoll", "Knocked", "ParryEndLag", "NotParryableStun" }
						cr = function()
							if not (a6.NoStun or a6.AntiKnockback) then
								return
							end
							local cD = bq and bq.Character
							if not cD then
								return
							end
							local cE = cD:FindFirstChild("HumanoidRootPart")
							local cF = cD:FindFirstChildOfClass("Humanoid")
							if cE and a6.AntiKnockback then
								for _, ch in _ip(cE:GetChildren()) do
									if
										(ch:IsA("BodyVelocity") or ch:IsA("LinearVelocity") or ch:IsA("BodyPosition"))
										and ch.Name ~= "ZeroMashleFlyBV"
										and ch.Name ~= "ZeroMashleTweenBV"
									then
										_pc(function()
											ch:Destroy()
										end)
									end
								end
							end
							if cF then
								if cF.PlatformStand then
									cF.PlatformStand = _F
								end
								if not cF.AutoRotate then
									cF.AutoRotate = _T
								end
								if cF.WalkSpeed < 16 then
									cF.WalkSpeed = 16
								end
							end
							if a6.NoStun then
								local cG = bU(cD)
								if cG then
									for _, cH in _ip(cC) do
										local cI = cG:FindFirstChild(cH)
										if cI and cI:IsA("BoolValue") and cI.Value == _T then
											_pc(function()
												cI.Value = _F
											end)
										elseif cG:GetAttribute(cH) == _T then
											_pc(function()
												cG:SetAttribute(cH, _F)
											end)
										end
									end
								end
							end
						end
						ct = function()
							if not a6.AutoCancelDialogue then
								return
							end
							local cD = os.clock()
							if cD - (S.Movement.LastDialogueCloseAt or 0) < 0.2 then
								return
							end
							S.Movement.LastDialogueCloseAt = cD
							if bq and bq:GetAttribute("DialogueOpenedAt") ~= nil then
								_pc(function()
									bq:SetAttribute("DialogueOpenedAt", nil)
								end)
							end
							local pg = bq and bq:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return
							end
							for _, cE in _ip({ "Dialogue", "DialogueGui", "Dialog", "NPCDialogue", "DialogueUI" }) do
								local g = pg:FindFirstChild(cE)
								if g then
									local cF = (g:IsA("ScreenGui") and g.Enabled) or (g:IsA("GuiObject") and g.Visible)
									if cF then
										for _, cG in _ip(g:GetDescendants()) do
											if cG:IsA("TextButton") or cG:IsA("ImageButton") then
												local n = cG.Name:lower()
												local t = cG:IsA("TextButton") and _ts(cG.Text or ""):lower() or ""
												if
													n:find("exit", 1, _T)
													or n:find("close", 1, _T)
													or n:find("leave", 1, _T)
													or n:find("skip", 1, _T)
													or t:find("nevermind", 1, _T)
													or t:find("goodbye", 1, _T)
													or t:find("leave", 1, _T)
													or t:find("bye", 1, _T)
												then
													bF(cG.MouseButton1Click)
													bF(cG.Activated)
													return
												end
											end
										end
									end
								end
							end
						end
						local function cD(cE, cF)
							if not cE or not cE:IsA("Humanoid") then
								return
							end
							local cG = cE
							if S.Hooks.NameplateLockConns[cG] then
								_pc(function()
									S.Hooks.NameplateLockConns[cG]:Disconnect()
								end)
								S.Hooks.NameplateLockConns[cG] = nil
							end
							if cF then
								if a8.DisplayDistanceType == nil and bq and cE.Parent == bq.Character then
									a8.DisplayDistanceType = cE.DisplayDistanceType
								end
								_pc(function()
									cE.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
								end)
								S.Hooks.NameplateLockConns[cG] = cE:GetPropertyChangedSignal("DisplayDistanceType")
									:Connect(function()
										if a6.HideNameplates and not S.Unloaded then
											_pc(function()
												cE.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
											end)
										end
									end)
							else
								_pc(function()
									cE.DisplayDistanceType = a8.DisplayDistanceType
										or Enum.HumanoidDisplayDistanceType.Viewer
								end)
							end
						end
						cu = function(cE)
							a6.HideNameplates = cE == _T
							for _, cF in _ip(bd:GetPlayers()) do
								if cF.Character then
									local cG = cF.Character:FindFirstChildOfClass("Humanoid")
									if cG then
										cD(cG, cE == _T)
									end
								end
							end
							ba("FrameworkHideNameplatesWatch")
							if cE then
								a7.FrameworkHideNameplatesWatch = bd.PlayerAdded:Connect(function(cF)
									cF.CharacterAdded:Connect(function(c)
										if a6.HideNameplates and not S.Unloaded then
											local h = c:WaitForChild("Humanoid", 5)
											if h then
												cD(h, _T)
											end
										end
									end)
								end)
							else
								for k, c in _pr(S.Hooks.NameplateLockConns) do
									_pc(function()
										c:Disconnect()
									end)
									S.Hooks.NameplateLockConns[k] = nil
								end
							end
						end
						local function cE(cF, cG)
							if not cF then
								return
							end
							for _, cH in _ip(cF:GetDescendants()) do
								if cH:IsA("BasePart") or cH:IsA("Decal") then
									if cG then
										if S.Hooks.HiddenPlayerParts[cH] == nil then
											S.Hooks.HiddenPlayerParts[cH] = cH.LocalTransparencyModifier
										end
										_pc(function()
											cH.LocalTransparencyModifier = 1
										end)
									elseif S.Hooks.HiddenPlayerParts[cH] ~= nil then
										local cI = S.Hooks.HiddenPlayerParts[cH]
										_pc(function()
											cH.LocalTransparencyModifier = cI
										end)
										S.Hooks.HiddenPlayerParts[cH] = nil
									end
								end
							end
						end
						cv = function(cF)
							a6.HidePlayers = cF == _T
							ba("FrameworkHidePlayersWatch")
							for _, cG in _ip(bd:GetPlayers()) do
								if cG ~= bq and cG.Character then
									cE(cG.Character, cF == _T)
								end
							end
							if cF then
								a7.FrameworkHidePlayersWatch = bd.PlayerAdded:Connect(function(cG)
									if cG ~= bq then
										cG.CharacterAdded:Connect(function(c)
											if a6.HidePlayers and not S.Unloaded then
												_tkw(0.2)
												cE(c, _T)
											end
										end)
									end
								end)
							else
								for cG, cH in _pr(S.Hooks.HiddenPlayerParts) do
									if cG and cG.Parent then
										_pc(function()
											cG.LocalTransparencyModifier = cH
										end)
									end
									S.Hooks.HiddenPlayerParts[cG] = nil
								end
							end
						end
						cw.LastDefenseAt = 0
						cw.LastThreatName = nil
						cw.IsFacingAttacker = function(cF, cG, cH)
							if not cF or not cG then
								return _F
							end
							local cI = cG.Position - cF.Position
							if cI.Magnitude < 0.05 then
								return _T
							end
							local cJ = cF.CFrame.LookVector
							return cJ:Dot(cI.Unit) > (_tn(cH) or 0.3)
						end
						cw.FaceTarget = function(cF, cG)
							if not cF or not cG then
								return
							end
							local cH = _vn(cG.Position.X, cF.Position.Y, cG.Position.Z)
							if (cH - cF.Position).Magnitude > 0.1 then
								cF.CFrame = _CF.lookAt(cF.Position, cH)
							end
						end
						cw.ClassifyThreat = function(cF)
							if not cF then
								return _F, _F, nil
							end
							local cG = bW(cF, "NotParryableStun", _F) == _T or cF:GetAttribute("Unparryable") == _T
							local cH = bW(cF, "NPCAttackActive", _F) == _T
							local cI = _ts(bW(cF, "NPCAttackName", "") or "")
							local cJ = bW(cF, "Attacking", _F) == _T
							local cK = bW(cF, "Charging", _F) == _T
							local cL = bW(cF, "Swinging", _F) == _T
							local cM = cH or cJ or cL or (cK and cG)
							return cM, cG, (cI ~= "" and cI or cF.Name)
						end
						cw.TriggerBlockHold = function(cF)
							local cG = _mc(_tn(cF) or 0.28, 0.08, 1.2)
							if not bt.SetBlocking(_T, 0.01) then
								bI(Enum.KeyCode.F, cG)
								return _T
							end
							_tkd(cG, function()
								if not S.Unloaded then
									bt.SetBlocking(_F, 0.01)
								end
							end)
							return _T
						end
						cw.TriggerDodgeDash = function(cF, cG)
							local cH = nil
							if cF and cG then
								local cI = (cF.Position - cG.Position)
								cH = _vn(cI.X, 0, cI.Z)
								if cH.Magnitude > 0.05 then
									cH = cH.Unit
								else
									cH = -cF.CFrame.LookVector
								end
							end
							local ok = bt.Dash(cH, nil, 0.15)
							if not ok then
								bI(Enum.KeyCode.Q, 0.05)
							end
							return _T
						end
						cw.RunDefenseStep = function()
							if not (a6.AutoBlock or a6.AutoDodge) then
								return
							end
							local cF = bq and bq.Character
							local cG = cF and cF:FindFirstChild("HumanoidRootPart")
							local cH = cF and cF:FindFirstChildOfClass("Humanoid")
							if not cF or not cG or not cH or cH.Health <= 0 then
								return
							end
							local cI = os.clock()
							if cI - (cw.LastDefenseAt or 0) < 0.25 then
								return
							end
							local cJ = _tn(a6.ParryRange) or 18
							local cK = _mx(0, (_tn(a6.ParryLeadMs) or 0) / 1000)
							local function cL(cM)
								if not cM or cM == cF then
									return _F
								end
								local cN = cM:FindFirstChild("HumanoidRootPart")
								local cO = cM:FindFirstChildOfClass("Humanoid")
								if not cN or not cO or cO.Health <= 0 then
									return _F
								end
								local cP = (cN.Position - cG.Position).Magnitude
								if cP > cJ then
									return _F
								end
								local cQ, cR, cS = cw.ClassifyThreat(cM)
								if not cQ then
									return _F
								end
								cw.LastDefenseAt = os.clock()
								cw.LastThreatName = cS
								if cK > 0 and cK <= 0.25 then
									_tkw(cK)
								end
								if a6.ParryFace then
									cw.FaceTarget(cG, cN)
								end
								if (cR and a6.AutoDodge) or (a6.AutoDodge and not a6.AutoBlock) then
									cw.TriggerDodgeDash(cG, cN)
								elseif a6.AutoBlock then
									cw.TriggerBlockHold(0.28)
								end
								return _T
							end
							for _, cM in _ip(bd:GetPlayers()) do
								if cM ~= bq and cM.Character and cL(cM.Character) then
									return
								end
							end
							local cM = workspace:FindFirstChild("Live") or workspace:FindFirstChild("Mobs")
							if cM then
								for _, cN in _ip(cM:GetChildren()) do
									if cN:IsA("Model") and cL(cN) then
										return
									end
								end
							end
						end
						local function cF(cG)
							if not cG then
								return
							end
							S.Movement.CachedChar = nil
							S.Movement.CachedParts = {}
							S.Movement.SavedCanCollide = {}
							local cH = cG:WaitForChild("Humanoid", 8)
							if cH then
								if a6.HideNameplates then
									cD(cH, _T)
								end
								cH.Died:Connect(function()
									local r = cG:FindFirstChild("HumanoidRootPart")
									if r then
										S.Hooks.LastDeathCFrame = r.CFrame
										a6.LastDeathCFrame = r.CFrame
									end
								end)
							end
							_tkd(0.8, function()
								if not S.Unloaded then
									cn(_T)
									if a6.NoFallDamage then
										co()
									end
								end
							end)
						end
						if bq then
							if bq.Character then
								_tks(cF, bq.Character)
							end
							a7.FrameworkCharacterHooks = bq.CharacterAdded:Connect(cF)
						end
						cl()
						bs.InstallAntiKick = cl
						bs.UninstallAntiKick = cm
						bs.ScanNoFallClosure = cn
						bs.SyncNoFall = co
						bs.ApplyNoKillbricks = cq
						bs.ApplyNameplateVisibility = cu
						bs.ApplyHidePlayers = cv
						bs.ParryEngine = cw
						bs.RunNoStunStep = cr
						bs.ClearDialogueStep = ct
					end
					local cx = {}
					do
						local function cy()
							if not S.Movement.RayParams then
								local rp = _RP.new()
								rp.FilterType = Enum.RaycastFilterType.Exclude
								rp.IgnoreWater = _T
								S.Movement.RayParams = rp
							end
							local cz = {}
							if bq and bq.Character then
								_tin(cz, bq.Character)
							end
							for _, cA in _ip({ "Live", "Mobs", "NPCs", "Characters", "Effects" }) do
								local f = workspace:FindFirstChild(cA)
								if f then
									_tin(cz, f)
								end
							end
							S.Movement.RayParams.FilterDescendantsInstances = cz
							return S.Movement.RayParams
						end
						cx.RaycastGround = function(cz, cA)
							local cB = _tf(cz) == "CFrame" and cz.Position or cz
							if _tf(cB) ~= "Vector3" then
								return nil
							end
							local rp = cy()
							local cC = _ma(_tn(cA) or 120)
							local cD = workspace:Raycast(cB + _vn(0, 4, 0), _vn(0, -(cC + 4), 0), rp)
							if cD then
								return cD.Position, cD.Normal, cD.Instance
							end
							return nil
						end
						cx.SnapToGround = function(cz, cA)
							local cf = _tf(cz) == "CFrame" and cz or (_tf(cz) == "Vector3" and _cf(cz) or nil)
							if not cf then
								return nil
							end
							local cB = cx.RaycastGround(cf.Position, 80)
							if cB then
								local cC = cf - cf.Position
								return _cf(cB + _vn(0, _tn(cA) or 3, 0)) * cC
							end
							return cf
						end
						local function cz(cA)
							local cB = {}
							local cC = {}
							if cA then
								for _, cD in _ip(cA:GetDescendants()) do
									if cD:IsA("BasePart") then
										_tin(cB, cD)
										cC[cD] = cD.CanCollide
									end
								end
							end
							S.Movement.CachedChar = cA
							S.Movement.CachedParts = cB
							S.Movement.SavedCanCollide = cC
						end
						cx.RestoreNoclipParts = function()
							for cA, cB in _pr(S.Movement.SavedCanCollide) do
								if cA and cA.Parent then
									_pc(function()
										cA.CanCollide = cB
									end)
								end
							end
							S.Movement.CachedChar = nil
							S.Movement.CachedParts = {}
							S.Movement.SavedCanCollide = {}
						end
						cx.StepNoclip = function()
							local cA = (a6.Noclip == _T) or (S.Movement.TweenNoclipActive == _T)
							local cB = bq and bq.Character
							if not cB then
								if next(S.Movement.SavedCanCollide) ~= nil then
									cx.RestoreNoclipParts()
								end
								return
							end
							if cA then
								if S.Movement.CachedChar ~= cB then
									cz(cB)
								end
								for _, cC in _ip(S.Movement.CachedParts) do
									if cC and cC.Parent and cC.CanCollide then
										cC.CanCollide = _F
									end
								end
							elseif S.Movement.CachedChar ~= nil then
								cx.RestoreNoclipParts()
							end
						end
						cx.ZeroVelocity = function(cA)
							if not cA then
								return
							end
							_pc(function()
								cA.AssemblyLinearVelocity = _V3.zero
								cA.AssemblyAngularVelocity = _V3.zero
							end)
						end
						cx.SafeTeleport = function(cA, cB)
							local cf = bY(cA)
							if not cf then
								return _F
							end
							if cB and cB ~= 0 then
								cf = cf + _vn(0, cB, 0)
							end
							local cC = bq and bq.Character
							local cD = cC and cC:FindFirstChild("HumanoidRootPart")
							if not cD then
								return _F
							end
							S.Movement.ActiveToken += 1
							co(cf.Position.Y)
							cx.ZeroVelocity(cD)
							cD.CFrame = cf
							cx.ZeroVelocity(cD)
							co(cf.Position.Y)
							return _T
						end
						cx.StopTween = function()
							S.Movement.ActiveToken += 1
							S.Movement.TweenNoclipActive = _F
							local cA = bq and bq.Character
							local cB = cA and cA:FindFirstChild("HumanoidRootPart")
							if cB then
								cx.ZeroVelocity(cB)
							end
						end
						cx.SafeTween = function(cA, cB, cC)
							local cD = type(cC) == "table" and cC or {}
							local cE = bY(cA)
							if not cE then
								return _F, "invalid_target"
							end
							local cF = bq and bq.Character
							local cG = cF and cF:FindFirstChild("HumanoidRootPart")
							local cH = cF and cF:FindFirstChildOfClass("Humanoid")
							if not cG or not cH or cH.Health <= 0 then
								return _F, "no_character"
							end
							if cD.snapGround then
								cE = cx.SnapToGround(cE, cD.yOffset or 3) or cE
							elseif cD.yOffset then
								cE = cE + _vn(0, cD.yOffset, 0)
							end
							if b4(cF) then
								bt.UnhangLedge()
							end
							local cI = _tn(cD.instantDist) or 28
							local cJ = _tn(cD.stopDist) or 3.5
							local cK = _mx(25, _tn(cB) or _tn(a6.TweenSpeed) or 145)
							local cL = (cE.Position - cG.Position).Magnitude
							if cL <= cI then
								return cx.SafeTeleport(cE), "teleported"
							end
							S.Movement.ActiveToken += 1
							local cM = S.Movement.ActiveToken
							S.Movement.TweenNoclipActive = cD.noclip ~= _F
							local cN = os.clock()
							local cO = cN + _mx(4, (cL / cK) + 8)
							local cP = _F
							while not S.Unloaded and S.Movement.ActiveToken == cM do
								if type(cD.shouldAbort) == "function" and cD.shouldAbort() then
									break
								end
								local cQ = bq and bq.Character
								local cR = cQ and cQ:FindFirstChild("HumanoidRootPart")
								local cS = cQ and cQ:FindFirstChildOfClass("Humanoid")
								if not cR or not cS or cS.Health <= 0 then
									break
								end
								if cD.trackTarget and _tf(cA) == "Instance" and cA.Parent then
									local cT = bY(cA)
									if cT then
										cE = cD.yOffset and (cT + _vn(0, cD.yOffset, 0)) or cT
									end
								end
								local cT = os.clock()
								local dt = _mc(cT - cN, 0.001, 0.08)
								cN = cT
								if cT > cO then
									break
								end
								local cU = cE.Position - cR.Position
								local cV = cU.Magnitude
								if cV <= cJ then
									co(cE.Position.Y)
									cx.ZeroVelocity(cR)
									cR.CFrame = cE
									cx.ZeroVelocity(cR)
									co(cE.Position.Y)
									cP = _T
									break
								end
								local cW = _mn(cV, cK * dt)
								local cX = cR.Position + cU.Unit * cW
								local cY = _CF.lookAt(cX, cE.Position)
								co(cX.Y)
								cx.ZeroVelocity(cR)
								cR.CFrame = cY
								cx.ZeroVelocity(cR)
								bf.Heartbeat:Wait()
							end
							if S.Movement.ActiveToken == cM then
								S.Movement.TweenNoclipActive = _F
							end
							return cP, cP and "arrived" or "aborted"
						end
						ba("FrameworkNoclipStepped")
						a7.FrameworkNoclipStepped = bf.Stepped:Connect(function()
							if not S.Unloaded then
								cx.StepNoclip()
							end
						end)
						bs.Movement = cx
					end
					do
						cb("core/walk", function()
							return {
								raycastGround = cx.RaycastGround,
								snapToGround = cx.SnapToGround,
								safeTeleport = cx.SafeTeleport,
								safeTween = cx.SafeTween,
								stopTween = cx.StopTween,
								stepNoclip = cx.StepNoclip,
								zeroVelocity = cx.ZeroVelocity,
								isLedgeHung = b4,
								unhang = bt.UnhangLedge,
								syncNoFall = co,
							}
						end)
						cb("game/mashle", function()
							return {
								shared = bK,
								sharedChild = bL,
								remotesFolder = ce,
								remote = cg,
								send = ci,
								invoke = cj,
								listen = ck,
								dataFolder = bO,
								dataInst = bR,
								val = bS,
								get = bT,
								stateInst = bV,
								stateVal = bW,
								interactables = bZ,
								pos = bX,
								cframe = bY,
								waygatePrompt = b0,
								chorePrompts = b1,
								nearestNPC = b2,
								combatTag = b6,
								isInjured = b5,
								isDialogueOpen = b3,
								weaponInfo = b7,
								waygates = b8,
								areas = b9,
								skill = b_,
								serverInfo = ca,
								catalog = bt.Catalog,
								hookKind = function(cy, cz)
									S.Hooks.Installed["Kind_" .. _ts(cy)] = _ts(cz or cy)
								end,
							}
						end)
						local cy = {
							getSharedFolder = bK,
							getSharedChild = bL,
							requireSharedModule = bN,
							dataInst = bR,
							dataVal = bS,
							stateInst = bV,
							stateVal = bW,
							resolveRemote = cg,
							invokeRemote = cj,
							listenRemote = ck,
							safeTween = cx.SafeTween,
							stopTween = cx.StopTween,
							safeTeleport = cx.SafeTeleport,
							raycastGround = cx.RaycastGround,
							snapToGround = cx.SnapToGround,
							syncNoFall = co,
							scanNoFallClosure = cn,
							unhangLedge = bt.UnhangLedge,
							fireClick = bD,
							fireTouch = bE,
							fireSignal = bF,
							requestModule = bt.RequestModule,
							setBlocking = bt.SetBlocking,
							adjustPowerOutput = bt.AdjustPowerOutput,
							dash = bt.Dash,
							takeQuest = bt.TakeQuest,
							completeQuest = bt.CompleteQuest,
							getQuestItem = bt.GetQuestItem,
							exchangeOre = bt.ExchangeOre,
							depositPouch = bt.DepositPouch,
							getCombatTag = b6,
							isInjured = b5,
							isDialogueOpen = b3,
							getEquippedWeaponInfo = b7,
							getServerInfo = ca,
							findNearestWaygatePrompt = b0,
							findChorePrompts = b1,
							findNearestNPC = b2,
						}
						for k, fn in _pr(cy) do
							if a9[k] == nil then
								a9[k] = fn
							end
						end
						local function cz(cA, cB, cC)
							if not cA then
								return nil
							end
							if type(cA.AddGroupbox) == "function" then
								local ok, gb = _pc(function()
									return cA:AddGroupbox(cB, cC)
								end)
								if ok and gb then
									return gb
								end
							end
							if type(cA.AddRightGroupbox) == "function" then
								local ok, gb = _pc(function()
									return cA:AddRightGroupbox(cB)
								end)
								if ok and gb then
									return gb
								end
							end
							if type(cA.AddLeftGroupbox) == "function" then
								local ok, gb = _pc(function()
									return cA:AddLeftGroupbox(cB)
								end)
								if ok and gb then
									return gb
								end
							end
							return nil
						end
						local cA = a5 and a5.Combat
						if cA then
							local cB = bz("AutoBlock") or bz("AutoDodge") or bz("NoStun")
							local cC = cB and cz(cA, "Combat Defenses & Hooks", "swords") or nil
							if cC then
								if bz("AutoBlock") then
									cC:AddToggle("AutoBlock", {
										Text = "Auto Block",
										Description = "Holds guard briefly when nearby melee attacks are detected",
										Default = a6.AutoBlock == _T,
										Callback = function(cD)
											a6.AutoBlock = cD == _T
											if not a6.AutoBlock then
												bt.SetBlocking(_F, 0.01)
											end
										end,
									})
								end
								if bz("AutoDodge") then
									cC:AddToggle("AutoDodge", {
										Text = "Auto Dodge",
										Description = "Dashes away from unparryable or heavy incoming swings",
										Default = a6.AutoDodge == _T,
										Callback = function(cD)
											a6.AutoDodge = cD == _T
										end,
									})
								end
								if bz("NoStun") then
									cC:AddToggle("NoStun", {
										Text = "No Stun",
										Description = "Clears CharacterState stun/ragdoll flags each heartbeat",
										Default = a6.NoStun == _T,
										Callback = function(cD)
											a6.NoStun = cD == _T
										end,
									})
								end
							end
						end
						local cB = a5 and a5.Utility
						if cB then
							local cC = bz("NoFallDamage")
								or bz("NoKillbricks")
								or bz("AutoCancelDialogue")
								or bz("HideNameplates")
								or bz("HidePlayers")
								or bz("TweenSpeed")
							local cD = cC and cz(cB, "Hooks & Framework Bypasses", "wrench") or nil
							if cD then
								if bz("NoFallDamage") then
									cD:AddToggle("NoFallDamage", {
										Text = "No Fall Damage",
										Description = "Syncs Heartbeat FallDamage Y-tracker upvalue continuously",
										Default = a6.NoFallDamage == _T,
										Callback = function(cE)
											a6.NoFallDamage = cE == _T
											if a6.NoFallDamage then
												cn(_T)
												co()
											end
										end,
									})
								end
								if bz("NoKillbricks") then
									cD:AddToggle("NoKillbricks", {
										Text = "No Killbricks",
										Description = "Disables hazard TouchTransmitters and .Touched connections",
										Default = a6.NoKillbricks == _T,
										Callback = function(cE)
											cq(cE == _T)
										end,
									})
								end
								if bz("AutoCancelDialogue") then
									cD:AddToggle("AutoCancelDialogue", {
										Text = "Auto Skip Dialogue",
										Description = "Automatically dismisses stuck NPC dialogue prompts",
										Default = a6.AutoCancelDialogue == _T,
										Callback = function(cE)
											a6.AutoCancelDialogue = cE == _T
										end,
									})
								end
								if bz("HideNameplates") then
									cD:AddToggle("HideNameplates", {
										Text = "Hide Nameplates",
										Description = "Locks Humanoid overhead health/name display distance",
										Default = a6.HideNameplates == _T,
										Callback = function(cE)
											cu(cE == _T)
										end,
									})
								end
								if bz("HidePlayers") then
									cD:AddToggle("HidePlayers", {
										Text = "Hide Other Players",
										Description = "Makes remote player characters locally invisible",
										Default = a6.HidePlayers == _T,
										Callback = function(cE)
											cv(cE == _T)
										end,
									})
								end
								if bz("TweenSpeed") then
									cD:AddSlider("TweenSpeed", {
										Text = "Safe Tween Speed",
										Default = _tn(a6.TweenSpeed) or 145,
										Min = 40,
										Max = 350,
										Decimals = 0,
										Callback = function(v)
											a6.TweenSpeed = _tn(v) or 145
										end,
									})
								end
								cD:AddButton({
									Text = "Run /return Command",
									Description = "Invokes ChatCommand('/return') via server remote",
									Callback = function()
										local ok = bt.ChatCommand("/return")
										by(
											"Mashle Utility",
											ok and "Invoked /return command" or "ChatCommand remote unavailable",
											3
										)
									end,
								})
							end
						end
						bB("NoFallDamage", function(v)
							a6.NoFallDamage = v == _T
							if a6.NoFallDamage then
								cn(_F)
								co()
							end
						end)
						bB("NoKillbricks", function(v)
							cq(v == _T)
						end)
						bB("AntiKnockback", function(v)
							a6.AntiKnockback = v == _T
						end)
						bB("NoStun", function(v)
							a6.NoStun = v == _T
						end)
						bB("HideNameplates", function(v)
							cu(v == _T)
						end)
						bB("HidePlayers", function(v)
							cv(v == _T)
						end)
						do
							local cC = a5.FarmMobs or a5.Farm
							local cD = a5.FarmPriority or a5.Farm
							local cE = a5.Alts or a5.Utility
							local cF = a5.Utility
							if cC and type(cC.AddGroupbox) == "function" then
								local cG = cC:AddGroupbox("Lifted Farm Fidelity Controls", "sliders")
								if bz("Lifted_WaitUnderground") then
									cG:AddToggle("Lifted_WaitUnderground", {
										Text = "Wait Underground",
										Default = a6.WaitUnderground == _T,
										Callback = function(v)
											a6.WaitUnderground = v
										end,
									})
								end
								if bz("Lifted_HopForBosses") then
									cG:AddToggle("Lifted_HopForBosses", {
										Text = "Hop For Bosses",
										Default = a6.HopForBosses == _T,
										Callback = function(v)
											a6.HopForBosses = v
										end,
									})
								end
								if bz("Lifted_HealInTheSky") then
									cG:AddToggle("Lifted_HealInTheSky", {
										Text = "Heal In The Sky",
										Default = a6.HealInSky == _T,
										Callback = function(v)
											a6.HealInSky = v
										end,
									})
								end
								if bz("Lifted_HealBelowPct") then
									cG:AddSlider("Lifted_HealBelowPct", {
										Text = "Heal Below %",
										Default = _tn(a6.HealBelowPct) or 35,
										Min = 5,
										Max = 95,
										Callback = function(v)
											a6.HealBelowPct = v
										end,
									})
								end
								if bz("Lifted_HealToPct") then
									cG:AddSlider("Lifted_HealToPct", {
										Text = "Heal To %",
										Default = _tn(a6.HealToPct) or 80,
										Min = 10,
										Max = 100,
										Callback = function(v)
											a6.HealToPct = v
										end,
									})
								end
								if bz("Lifted_YOffset") then
									cG:AddSlider("Lifted_YOffset", {
										Text = "Y Offset",
										Default = _tn(a6.MobYOffset) or 6,
										Min = -25,
										Max = 25,
										Callback = function(v)
											a6.MobYOffset = v
										end,
									})
								end
								if bz("Lifted_ZOffset") then
									cG:AddSlider("Lifted_ZOffset", {
										Text = "Z Offset",
										Default = _tn(a6.MobZOffset) or 4,
										Min = -25,
										Max = 25,
										Callback = function(v)
											a6.MobZOffset = v
										end,
									})
								end
								if bz("Lifted_RefreshMobs") then
									cG:AddButton({
										Text = "Refresh Mobs",
										Func = function()
											if a3.Helpers and type(a3.Helpers.collectLiveMobs) == "function" then
												a3.Helpers.collectLiveMobs()
											end
										end,
									})
								end
							end
							if cD and type(cD.AddGroupbox) == "function" then
								local cG = cD:AddGroupbox("Lifted Pace & Session Metrics", "clock")
								if bz("Lifted_FarmForItems") then
									cG:AddToggle("Lifted_FarmForItems", {
										Text = "Farm For Items",
										Default = a6.FarmForItems == _T,
										Callback = function(v)
											a6.FarmForItems = v
										end,
									})
								end
								if bz("Lifted_StealthMode") then
									cG:AddToggle("Lifted_StealthMode", {
										Text = "Stealth",
										Default = a6.StealthMode == _T,
										Callback = function(v)
											a6.StealthMode = v
										end,
									})
								end
								if bz("Lifted_HourlyLimits") then
									cG:AddToggle("Lifted_HourlyLimits", {
										Text = "Hourly Limits",
										Default = a6.HourlyLimits == _T,
										Callback = function(v)
											a6.HourlyLimits = v
										end,
									})
								end
								if bz("Lifted_BreakFor") then
									cG:AddSlider("Lifted_BreakFor", {
										Text = "Break For",
										Default = _tn(a6.BreakForMinutes) or 5,
										Min = 1,
										Max = 60,
										Callback = function(v)
											a6.BreakForMinutes = v
										end,
									})
								end
								if bz("Lifted_ExpPerHour") then
									cG:AddInput("Lifted_ExpPerHour", {
										Text = "EXP An Hour",
										Default = "0",
										Callback = function(v)
											a6.ExpLimitPerHour = _tn(v) or 0
										end,
									})
								end
								if bz("Lifted_LastHour") then
									cG:AddLabel("Lifted_LastHour", { Text = "Last Hour" })
								end
							end
							if cE and type(cE.AddGroupbox) == "function" then
								local cG = cE:AddGroupbox("Lifted Slot & Death Recovery", "rotate-ccw")
								if bz("Lifted_BackDeath") then
									cG:AddToggle("Lifted_BackDeath", {
										Text = "Back Where You Died",
										Default = a6.BackWhereDied == _T,
										Callback = function(v)
											a6.BackWhereDied = v
										end,
									})
								end
								if bz("Lifted_PlayNow") then
									cG:AddButton({
										Text = "Play Now",
										Func = function()
											if
												a3.ProgExt
												and a3.ProgExt.Alts
												and type(a3.ProgExt.Alts.chooseSlot) == "function"
											then
												_pc(a3.ProgExt.Alts.chooseSlot)
											end
										end,
									})
								end
							end
							if cF and type(cF.AddGroupbox) == "function" and not (cC or cD or cE) then
								cF:AddGroupbox("Lifted Diagnostics", "info")
							end
						end
						_tin(S.StepHooks, {
							name = "Mashle_NoFallSync",
							fn = function()
								if a6.NoFallDamage then
									co()
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "Mashle_NoStunAndAntiKB",
							fn = function()
								cr()
							end,
						})
						_tin(S.StepHooks, {
							name = "Mashle_AutoDialogueSkip",
							fn = function()
								ct()
							end,
						})
						_tin(S.StepHooks, {
							name = "Mashle_BlockDodgeSupport",
							fn = function()
								cw.RunDefenseStep()
							end,
						})
						_tin(S.UnloadHooks, function()
							cx.StopTween()
							cx.RestoreNoclipParts()
							cq(_F)
							cu(_F)
							cv(_F)
							cm()
							for cC, cD in _pr(S.Hooks.RemoteListeners) do
								if cD then
									_pc(function()
										cD:Disconnect()
									end)
								end
								S.Hooks.RemoteListeners[cC] = nil
							end
							if S.Remotes.FolderWatcher then
								_pc(function()
									S.Remotes.FolderWatcher:Disconnect()
								end)
								S.Remotes.FolderWatcher = nil
							end
							ba("FrameworkNoclipStepped")
							ba("FrameworkCharacterHooks")
							ba("FrameworkRemoteCacheWatch")
							ba("FrameworkNoKillbricksWatch")
							ba("FrameworkHideNameplatesWatch")
							ba("FrameworkHidePlayersWatch")
							if a6.AutoBlock then
								bt.SetBlocking(_F, 0)
							end
						end)
					end
				end
			end)()
			if type(a0) == "function" then
				a0(aZ)
			end
		end
		do
			local a0 = (function()
				return function(a3)
					local a4 = a3.Library
					local a5 = a3.Tabs
					local S = a3.S
					local a6 = a3.State
					local a7 = a3.Connections
					local a8 = a3.Helpers
					local a9 = a3.SavedOriginals
					local a_ = a3.KNOWN_MOBS
					local ba = a3.KNOWN_BOSSES
					local bc = a3.SKILL_KEYS
					local bd = a3.Players
					local be = a3.ReplicatedStorage
					local bf = a3.RunService
					local bh = a3.TweenService
					local bi = a3.UserInputService
					local bj = a3.VirtualUser
					local bk = a3.VirtualInputManager
					local bl = a3.HttpService
					local bm = a3.LocalPlayer
					local bn = a3.safeCall
					local bo = a3.clearConnection
					local bq = a3.getFlag
					a3.CombatExt = a3.CombatExt or {}
					a3.MobFarmExt = a3.MobFarmExt or {}
					local bs = a3.CombatExt
					local bt = a3.MobFarmExt
					local function bu(bw)
						local bx = a4 and a4.Options
						local by = a4 and a4.Toggles
						return (not bx or bx[bw] == nil) and (not by or by[bw] == nil)
					end
					local function bw(bx)
						for k, v in _pr(bx) do
							if a6[k] == nil then
								a6[k] = v
							end
						end
					end
					bw({
						MobOrder = "Nearest",
						MobItems = {},
						MobSkipTaken = _T,
						FarmWalk = _T,
						WaitDepth = 10,
						MobFarmMode = "Behind",
						MobDist = 3.5,
						MobOffX = 0,
						MobOffY = 0,
						MobOffZ = 0,
						MobHeal = _F,
						MobBelow = 35,
						MobTo = 80,
						BossFarmMode = "Behind",
						BossDist = 4.0,
						BossOffX = 0,
						BossOffY = 0,
						BossOffZ = 0,
						BossHeal = _T,
						BossBelow = 40,
						BossTo = 85,
						BossHopKill = _F,
						BossKillWait = 2.0,
						AutoGrip = _F,
						AutoStomp = _F,
						AutoStaminaPotion = _F,
						StaminaPotionPct = 30,
						AutoBuffPotions = _F,
						AutoMagicChant = _F,
						SkillCycleInterval = 0.35,
						KillAuraEnabled = _F,
						KillAuraRange = 16,
						KillAuraPlayers = _F,
						KillAuraMobs = _T,
						KillAuraSafeSwing = _F,
						BringMobs = _F,
						FreezeMobs = _F,
						MobsDistance = 6,
						MobsHeight = 0,
						MobsRange = 55,
						ParryOffset = 0,
						ParryEarly = 40,
						ParryPadding = 2,
						ParryDodgeCd = _T,
						ParryEvasive = _T,
						ParryAvoidBreak = _T,
						ParryCheckFacing = _T,
						ParryCheckReach = _T,
						ParryCheckSwing = _T,
						ParryCheckStun = _T,
						ParryCheckRecover = _T,
						ParryCheckMisses = _T,
						ParryCheckAimed = _F,
						ParryCheckGiveUp = _T,
						ParryPauseForM1 = _T,
						ParryHoldM1 = _F,
						ParryHoldClicks = _F,
						ParrySafeSwing = _F,
						ParryEquipped = _T,
						ParryTpBack = _F,
						ParryOneShot = _F,
						ParryAutoLearn = _T,
						ParryVisual = _F,
						ParryDebug = _F,
						ParryFaceClose = _T,
						ParryFaceLock = _F,
						ParryBurst = _F,
						MarkResortLow = _F,
						AnimSpeed = 1.0,
						PaceOn = _F,
						PaceCoins = 60000,
						PaceGold = 1500,
						PaceItems = 120,
						PaceExp = 150000,
						PaceBreakEvery = 0,
						PaceBreakFor = 5,
						PriorityPauseHunted = _T,
					})
					do
						local bx = {}
						function bx.getCharacter()
							return bm and bm.Character
						end
						function bx.getRootAndHumanoid(by)
							local bz = by or bx.getCharacter()
							if not bz or not bz.Parent then
								return nil, nil
							end
							local bA = bz:FindFirstChild("HumanoidRootPart")
								or (bz:IsA("Model") and bz.PrimaryPart)
								or nil
							local bB = bz:FindFirstChildOfClass("Humanoid")
							return bA, bB
						end
						function bx.getAnimator(by)
							if not by or not by.Parent then
								return nil
							end
							local bz = by:FindFirstChildOfClass("Humanoid")
							if bz then
								local bA = bz:FindFirstChildOfClass("Animator")
								if bA then
									return bA
								end
							end
							local bA = by:FindFirstChildOfClass("AnimationController")
							if bA then
								return bA:FindFirstChildOfClass("Animator")
							end
							return nil
						end
						function bx.getDataRoot()
							if not bm then
								return nil
							end
							return bm:FindFirstChild("Data") or bm:FindFirstChild("PlayerData") or bm
						end
						function bx.getDataVal(by, bz)
							local bA = bx.getDataRoot()
							if not bA then
								return bz
							end
							local bB = bA:GetAttribute(by)
							if bB ~= nil then
								return bB
							end
							local bC = bA
							for bD in string.gmatch(by, "[^%.]+") do
								bC = bC and bC:FindFirstChild(bD)
							end
							if bC and bC:IsA("ValueBase") then
								return bC.Value
							end
							if bm then
								local bD = bm:GetAttribute(by)
								if bD ~= nil then
									return bD
								end
							end
							return bz
						end
						function bx.getDataInst(by)
							local bz = bx.getDataRoot()
							if not bz then
								return nil
							end
							for bA in string.gmatch(by, "[^%.]+") do
								bz = bz and bz:FindFirstChild(bA)
							end
							return bz
						end
						function bx.stateInst(by, bz)
							local bA = bz or bx.getCharacter()
							if not bA then
								return nil
							end
							local bB = bA:FindFirstChild(by)
							if bB then
								return bB
							end
							local bC = bA:FindFirstChild("States") or bA:FindFirstChild("CharacterStates")
							if bC then
								return bC:FindFirstChild(by)
							end
							return nil
						end
						function bx.hasState(by, bz)
							if not by or not by.Parent then
								return _F
							end
							local bA = by:GetAttribute(bz)
							if bA == _T then
								return _T
							end
							local bB = bx.stateInst(bz, by)
							if bB then
								if bB:IsA("BoolValue") then
									return bB.Value == _T
								end
								return _T
							end
							return _F
						end
						function bx.getEntityHealth(by)
							if not by or not by.Parent then
								return 0, 0
							end
							local bz = by:FindFirstChildOfClass("Humanoid")
							if bz then
								return _tn(bz.Health) or 0, _tn(bz.MaxHealth) or 0
							end
							return 0, 0
						end
						function bx.isCharacterLoaded(by)
							local bz = bx.getCharacter()
							if not bz or not bz:IsDescendantOf(workspace) then
								return _F
							end
							local bA, bB = bx.getRootAndHumanoid(bz)
							if not bA or not bB or bB.Health <= 0 then
								return _F
							end
							if bm and bm:GetAttribute("DataReady") == _F then
								return _F
							end
							if bz:GetAttribute("CharacterLoaded") == _F then
								return _F
							end
							local bC = bx.stateInst("StateLoaded", bz)
							if bC and bC:IsA("BoolValue") and bC.Value ~= _T then
								return _F
							end
							if by and by > 0 then
								local bD = _tn(bz:GetAttribute("ZeroSpawnAt")) or 0
								if bD > 0 and (os.clock() - bD) < by then
									return _F
								end
							end
							return _T
						end
						function bx.isNetworkOwner(by)
							if not by or not by.Parent then
								return _F
							end
							if type(isnetworkowner) == "function" then
								local ok, bz = _pc(isnetworkowner, by)
								if ok then
									return bz == _T
								end
							end
							return _T
						end
						function bx.getPosition(by)
							if _tf(by) == "Vector3" then
								return by
							elseif _tf(by) == "CFrame" then
								return by.Position
							elseif _tf(by) == "Instance" then
								if by:IsA("Player") then
									local ch = by.Character
									local bz = ch and ch:FindFirstChild("HumanoidRootPart")
									return bz and bz.Position or nil
								elseif by:IsA("BasePart") then
									return by.Position
								elseif by:IsA("Attachment") then
									return by.WorldPosition
								elseif by:IsA("Model") then
									local bz = by:FindFirstChild("HumanoidRootPart") or by.PrimaryPart
									if bz then
										return bz.Position
									end
									local ok, bA = _pc(by.GetPivot, by)
									if ok and bA then
										return bA.Position
									end
								end
							end
							return nil
						end
						function bx.zeroVelocity(by)
							if by and by:IsA("BasePart") then
								by.AssemblyLinearVelocity = _V3.zero
								by.AssemblyAngularVelocity = _V3.zero
							end
						end
						function bx.pivotCharacter(cf)
							local by = bx.getCharacter()
							local bz = by and by:FindFirstChild("HumanoidRootPart")
							if not by or not bz then
								return _F
							end
							if _tf(cf) == "Vector3" then
								cf = _cf(cf)
							end
							bx.zeroVelocity(bz)
							_pc(function()
								by:PivotTo(cf)
							end)
							bz.CFrame = cf
							return _T
						end
						local by = {}
						local bz = 0
						local bA = _RP.new()
						bA.FilterType = Enum.RaycastFilterType.Include
						function bx.groundNear(bB)
							if _tf(bB) ~= "Vector3" then
								return bB
							end
							local gx = _mf(bB.X / 4)
							local gy = _mf(bB.Y / 4)
							local gz = _mf(bB.Z / 4)
							local bC = _ts(gx) .. ":" .. _ts(gy) .. ":" .. _ts(gz)
							local bD = by[bC]
							if bD ~= nil then
								return bD ~= _F and bD or bB
							end
							if bz > 200 then
								table.clear(by)
								bz = 0
							end
							local bE = workspace:FindFirstChild("Map")
							local bF = nil
							if bE then
								bA.FilterDescendantsInstances = { bE }
								local bG = workspace:Raycast(bB + _vn(0, 4, 0), _vn(0, -150, 0), bA)
								if not bG then
									bG = workspace:Raycast(bB + _vn(0, 80, 0), _vn(0, -400, 0), bA)
								end
								if not bG then
									bG = workspace:Raycast(bB + _vn(0, 200, 0), _vn(0, -900, 0), bA)
								end
								if bG then
									bF = bG.Position + _vn(0, 3, 0)
								end
							end
							by[bC] = bF or _F
							bz += 1
							return bF or bB
						end
						function bx.hasGroundBelow(bB, bC)
							local bD = bB and bB:FindFirstChild("HumanoidRootPart")
							local bE = workspace:FindFirstChild("Map")
							if not bD or not bE then
								return _T
							end
							bA.FilterDescendantsInstances = { bE }
							return workspace:Raycast(bD.Position, _vn(0, -(bC or 30), 0), bA) ~= nil
						end
						local bB = _RP.new()
						bB.FilterType = Enum.RaycastFilterType.Exclude
						function bx.hasLineOfSight(bC, bD, bE)
							local bF = bx.getCharacter()
							local bG = {}
							if bF then
								_tin(bG, bF)
							end
							if bE then
								_tin(bG, bE)
							end
							bB.FilterDescendantsInstances = bG
							local bH = workspace:Raycast(bC, bD - bC, bB)
							if not bH then
								return _T
							end
							if bE and bH.Instance and bH.Instance:IsDescendantOf(bE) then
								return _T
							end
							return _F
						end
						function bx.getHipOffset(bC)
							local bD = bC or bx.getCharacter()
							if not bD then
								return 3
							end
							local bE, bF = bx.getRootAndHumanoid(bD)
							if bF and bE then
								return bF.HipHeight + (bE.Size.Y * 0.5)
							end
							return 3
						end
						function bx.isInDetention()
							if bx.stateInst("DetentionFailed") ~= nil then
								return _T
							end
							local bC = workspace:FindFirstChild("Zones")
							local bD = bC and bC:FindFirstChild("Detention")
							local bE = bx.getCharacter() and bx.getCharacter():FindFirstChild("HumanoidRootPart")
							if bD and bD:IsA("BasePart") and bE then
								local bF = bD.CFrame:PointToObjectSpace(bE.Position)
								local bG = bD.Size * 0.5
								if _ma(bF.X) <= bG.X and _ma(bF.Y) <= bG.Y + 40 and _ma(bF.Z) <= bG.Z then
									return _T
								end
							end
							for _, bF in _ip(a8.collectLiveMobs()) do
								if bF.Name:lower():find("mash", 1, _T) then
									if bE then
										local bG = bF:FindFirstChild("HumanoidRootPart") or bF.PrimaryPart
										if bG and (bG.Position - bE.Position).Magnitude <= 350 then
											return _T
										end
									end
								end
							end
							return _F
						end
						local bC = {}
						function bx.sendRemoteThrottled(bD, bE, ...)
							local bF = a8.findRemote(bD)
							if not bF then
								return _F
							end
							local bG = _sl(1, ...)
							local bH = _sl(2, ...)
							local bI = bD .. "|" .. _ts(bG) .. "|" .. _ts(bH)
							local bJ = os.clock()
							local bK = bC[bI] or 0
							local bL = bE or 0.25
							if (bJ - bK) < bL then
								return _F
							end
							bC[bI] = bJ
							if bF:IsA("RemoteEvent") then
								return bn("RE:" .. bD, bF.FireServer, bF, ...)
							elseif bF:IsA("RemoteFunction") then
								local bM = { ... }
								local ok = bn("RF:" .. bD, function()
									return bF:InvokeServer(table.unpack(bM))
								end)
								return ok
							end
							return _F
						end
						bs.Env = bx
						bt.Env = bx
					end
					do
						local bx = bt.Env
						local by = {
							["Water Slime"] = {
								rank = "E",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 3.5,
								kiteHeavy = _F,
								drops = { "Slime Gel", "Water Slime's Core", "Common Material" },
								region = "Easton Outskirts",
							},
							["Goblin"] = {
								rank = "E",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 3.5,
								kiteHeavy = _F,
								drops = { "Goblin Ear", "Goblin Trophy", "Goblin's Core" },
								region = "Forest",
							},
							["Skeleton"] = {
								rank = "D",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 3.5,
								kiteHeavy = _F,
								drops = { "Skeleton Brace", "Skeleton Trophy", "Bone Wand" },
								region = "Forest",
							},
							["Wounded Warrior"] = {
								rank = "D",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 3.5,
								kiteHeavy = _F,
								drops = { "Broken Spear", "Scroll of Skill" },
								region = "Forest",
							},
							["Lost Adventurer"] = {
								rank = "D",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 3.5,
								kiteHeavy = _F,
								drops = { "Scroll of Skill", "Weapon Fragments" },
								region = "Forest",
							},
							["Sparkfly"] = {
								rank = "D",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Below",
								preferredDist = 4.0,
								kiteHeavy = _F,
								drops = { "Magic Dust", "Common Material" },
								region = "Fungalreach Grove",
							},
							["Desert Mercenary"] = {
								rank = "C",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 3.5,
								kiteHeavy = _T,
								drops = { "Weapon Fragments", "Scroll of Skill" },
								region = "Ancient Sands",
							},
							["Desert Guardian"] = {
								rank = "C",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 4.0,
								kiteHeavy = _T,
								drops = { "Guardian Horn", "Rare Material" },
								region = "Ancient Sands",
							},
							["Scorpion"] = {
								rank = "C",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 4.0,
								kiteHeavy = _T,
								drops = { "Scorpion Carapace", "Scorpion Chitin", "Scorpion Claws", "Scorpion Trophy" },
								region = "Ancient Sands",
							},
							["Pseudoscorpion"] = {
								rank = "B",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 4.5,
								kiteHeavy = _T,
								drops = { "Pseudoscorpion's Core", "Scorpion Greatsword", "Skull of the Scorpion" },
								region = "Ancient Sands",
							},
							["Golem"] = {
								rank = "C",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 4.5,
								kiteHeavy = _T,
								drops = { "Golem Trophy", "Golem's Core", "Rare Material" },
								region = "Deserted Mineshaft",
							},
							["Rogue"] = {
								rank = "C",
								isBoss = _F,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 3.5,
								kiteHeavy = _F,
								drops = { "Monster Fragments", "Scroll of Skill" },
								region = "Forest",
							},
							["Rogue Leader"] = {
								rank = "B",
								isBoss = _T,
								markTarget = _F,
								preferredPos = "Behind",
								preferredDist = 4.0,
								kiteHeavy = _T,
								drops = { "Monster Fragments", "Scroll of Mastery" },
								region = "Forest",
							},
							["Valkyrie"] = {
								rank = "B",
								isBoss = _F,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 4.5,
								kiteHeavy = _T,
								drops = { "Valkyrie's Core", "Scroll of Mastery" },
								region = "Upper Forest",
							},
							["Yeti"] = {
								rank = "B",
								isBoss = _F,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 5.0,
								kiteHeavy = _T,
								drops = { "Yeti Trophy", "Yeti's Core", "Rare Material" },
								region = "Tundra",
							},
							["Hell Minotaur"] = {
								rank = "A",
								isBoss = _F,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 5.0,
								kiteHeavy = _T,
								drops = { "Minotaur Hide", "Minotaur Tusks", "Minotaur's Core" },
								region = "Chambers of Hell",
							},
							["Ritual Demon"] = {
								rank = "A",
								isBoss = _F,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 5.0,
								kiteHeavy = _T,
								drops = { "Ritual Demon Trophy", "Ritual Demon's Core", "Demon Greatsword" },
								region = "Chambers of Hell",
							},
							["Knight of the Exalted"] = {
								rank = "A",
								isBoss = _F,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 4.5,
								kiteHeavy = _T,
								drops = { "Weapon Fragments", "Scroll of Mastery" },
								region = "Central Magic Region",
							},
							["Mushroom King"] = {
								rank = "B",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 5.5,
								kiteHeavy = _T,
								drops = {
									"Mushroom King Trophy",
									"Mushroom King's Core",
									"Mushroom Greatclub",
									"Mushroom Fiber",
									"Mycelium Essence",
								},
								region = "Fungalreach Grove",
							},
							["Minotaur"] = {
								rank = "B",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 5.0,
								kiteHeavy = _T,
								drops = { "Minotaur Hide", "Minotaur Tusks", "Minotaur Trophy", "Minotaur's Core" },
								region = "Deserted Mineshaft",
							},
							["Treant"] = {
								rank = "B",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 6.0,
								kiteHeavy = _T,
								drops = { "Whispers of the Treant", "Spear of the Forest", "Forest Wand", "Treant Chest" },
								region = "Forest Shrine",
							},
							["Frost Drake"] = {
								rank = "A",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 6.0,
								kiteHeavy = _T,
								drops = {
									"Frost Drake Trophy",
									"Frost Drake's Core",
									"Drake Scales",
									"Twin Drake Jaws",
									"Frostdrake Aegis",
								},
								region = "Tundra",
							},
							["Monarch of Frost"] = {
								rank = "S",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 5.5,
								kiteHeavy = _T,
								drops = { "Monarch's Crown", "Scroll of Mastery", "Icerend" },
								region = "Domain of the Monarch",
							},
							["Conquerer of Sands"] = {
								rank = "S",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 5.5,
								kiteHeavy = _T,
								drops = { "Zafir Dustguard", "Scorpion Carapace", "Scroll of Mastery" },
								region = "Desert Shrine",
								aliases = { "Conqueror of the Sands, Thor" },
							},
							["Father of Forests"] = {
								rank = "S",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 6.5,
								kiteHeavy = _T,
								drops = { "Spear of the Forest", "Scroll of Mastery" },
								region = "Upper Forest",
							},
							["The Hurricane, Zephyr"] = {
								rank = "S",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 5.5,
								kiteHeavy = _T,
								drops = { "Scroll of Mastery", "Weapon Fragments" },
								region = "Central Magic Region",
							},
							["Exalted Justice"] = {
								rank = "S",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 5.5,
								kiteHeavy = _T,
								drops = { "Scroll of Mastery", "Monster Fragments" },
								region = "Central Magic Region",
							},
							["Abominable Myth"] = {
								rank = "S",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 6.0,
								kiteHeavy = _T,
								drops = { "The Abominable Blizzard", "Scroll of Mastery" },
								region = "Tundra",
							},
							["Mash Burnedead"] = {
								rank = "S",
								isBoss = _T,
								markTarget = _T,
								preferredPos = "Behind",
								preferredDist = 4.5,
								kiteHeavy = _T,
								drops = { "Detention Escape" },
								region = "Detention",
								aliases = { "The Prototype M-1, Mash Burnedead" },
							},
						}
						for _, bz in _ip(a_) do
							if not by[bz] then
								by[bz] = {
									rank = "C",
									isBoss = _F,
									markTarget = _F,
									preferredPos = "Behind",
									preferredDist = 4.0,
									kiteHeavy = _F,
									drops = {},
								}
							end
						end
						for _, bz in _ip(ba) do
							if not by[bz] then
								by[bz] = {
									rank = "S",
									isBoss = _T,
									markTarget = _T,
									preferredPos = "Behind",
									preferredDist = 5.5,
									kiteHeavy = _T,
									drops = {},
								}
							else
								by[bz].isBoss = _T
							end
						end
						local bz = {
							["Water Slime"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 50, 125, 250, 500, 1200 } },
							["Goblin"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 60, 150, 300, 600, 1400 } },
							["Skeleton"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 75, 175, 350, 700, 1600 } },
							["Wounded Warrior"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 80, 200, 400, 800, 1800 } },
							["Lost Adventurer"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 80, 200, 400, 800, 1800 } },
							["Desert Mercenary"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 100, 250, 500, 1000, 2200 } },
							["Desert Guardian"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 120, 300, 600, 1200, 2500 } },
							["Scorpion"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 120, 300, 600, 1200, 2500 } },
							["Golem"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 150, 350, 700, 1400, 3000 } },
							["Valkyrie"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 180, 450, 900, 1800, 3600 } },
							["Yeti"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 200, 500, 1000, 2000, 4000 } },
							["Hell Minotaur"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 250, 600, 1200, 2400, 4800 } },
							["Ritual Demon"] = { kills = { 10, 25, 50, 100, 250 }, gold = { 250, 600, 1200, 2400, 4800 } },
							["Treant"] = { kills = { 5, 15, 30, 75, 150 }, gold = { 300, 750, 1500, 3000, 6000 } },
							["Minotaur"] = { kills = { 5, 15, 30, 75, 150 }, gold = { 300, 750, 1500, 3000, 6000 } },
							["Mushroom King"] = { kills = { 5, 15, 30, 75, 150 }, gold = { 350, 850, 1700, 3400, 6800 } },
							["Frost Drake"] = { kills = { 5, 15, 30, 75, 150 }, gold = { 450, 1100, 2200, 4400, 8800 } },
							["Monarch of Frost"] = { kills = { 5, 15, 30, 75, 150 }, gold = { 600, 1500, 3000, 6000, 12000 } },
							["Conquerer of Sands"] = { kills = { 5, 15, 30, 75, 150 }, gold = {
								600,
								1500,
								3000,
								6000,
								12000,
							} },
							["Exalted Justice"] = { kills = { 5, 15, 30, 75, 150 }, gold = { 650, 1600, 3200, 6400, 12800 } },
							["Abominable Myth"] = { kills = { 5, 15, 30, 75, 150 }, gold = { 700, 1750, 3500, 7000, 14000 } },
							["Father of Forests"] = { kills = { 5, 15, 30, 75, 150 }, gold = {
								750,
								1900,
								3800,
								7600,
								15000,
							} },
							["The Hurricane, Zephyr"] = { kills = { 5, 15, 30, 75, 150 }, gold = {
								750,
								1900,
								3800,
								7600,
								15000,
							} },
						}
						local bA =
							{ Wand = 8, Fists = 8, Gun = 12, Shield = 8.5, Sword = 9, Rapier = 10.5, Greatsword = 11 }
						local bB = {
							Wand = { special = "Magic Ray", skills = { "Wand.Magic Bomb", "Wand.SpecialAttack" } },
							Sword = { special = "Bladewhirl", skills = { "Sword.Flash Rend", "Sword.Maelstorm" } },
							Fists = { special = "Vault Breaker", skills = { "Fists.SpecialAttack" } },
							Gun = { special = "Magic Lead", skills = { "Gun.Inferno Trigger", "Gun.Railgun Discharge" } },
							Rapier = {
								special = "Elegant Recede",
								skills = { "Rapier.MillePoints", "Rapier.Stoccata", "Rapier.SpecialAttack" },
							},
							Shield = {
								special = "Buckler Bash",
								skills = { "Shield.Bulwark Stampede", "Shield.Fissure Slam", "Shield.SpecialAttack" },
							},
							Greatsword = { special = "Heavy Metal", skills = {} },
						}
						local bC = {
							"BasicSkills.Mana Crush",
							"BasicSkills.Tatsumaki Kick",
							"BasicSkills.Sky Lotus",
							"BasicSkills.Nalcos",
							"BasicSkills.Magic Trap",
							"BasicSkills.Spit",
							"BasicSkills.Battle Cry",
							"BasicSkills.High Jump",
						}
						local bD = {
							"RaceSkills.Ignition Drive",
							"RaceSkills.Missile Launcher",
							"RaceSkills.Draconic Cryoblast",
							"RaceSkills.Tectonic Tremor",
							"RaceSkills.Blood Severence",
							"RaceSkills.Death Sting",
							"RaceSkills.Poison Breath",
							"RaceSkills.Spirit Soul",
						}
						local bE = {
							"SpecialAttack.Frostdrake Aegis",
							"SpecialAttack.Scorpion Carapace",
							"SpecialAttack.Shroomblaster",
							"SpecialAttack.Twin Drake Jaws",
							"SpecialAttack.Icerend",
						}
						local bF = {
							heal = { "Greater Health Potion", "Health Potion", "Lesser Health Potion", "Creampuff" },
							stamina = { "Greater Stamina Potion", "Stamina Potion", "Lesser Stamina Potion" },
							buff = { "Surge Potion", "Fire Potion", "Frost Potion", "Poison Potion" },
						}
						local bG = {}
						do
							local bH = {}
							for _, bI in _pr(by) do
								for _, d in _ip(bI.drops or {}) do
									if not bH[d] then
										bH[d] = _T
										_tin(bG, d)
									end
								end
							end
							table.sort(bG)
						end
						local bH = { raw = "", set = {} }
						local bI = { spots = {}, indexedAt = 0 }
						function bt.ResolveMobMeta(bJ)
							if type(bJ) ~= "string" then
								return nil, nil
							end
							if by[bJ] then
								return by[bJ], bJ
							end
							local bK = bJ:gsub("%s*%[Boss%]%s*", ""):gsub("%s*%d+$", ""):gsub("^%s*(.-)%s*$", "%1")
							if by[bK] then
								return by[bK], bK
							end
							local bL = bK:lower()
							for k, bM in _pr(by) do
								if bL:find(k:lower(), 1, _T) then
									return bM, k
								end
								if bM.aliases then
									for _, bN in _ip(bM.aliases) do
										if bL:find(bN:lower(), 1, _T) then
											return bM, k
										end
									end
								end
							end
							return nil, bK
						end
						function bt.GetGlossaryKills()
							local bJ = bm and bm:FindFirstChild("SharedData")
							local bK = bJ and bJ:FindFirstChild("Glossary")
							local bL = bK and bK:FindFirstChild("Kills")
							if bL and bL:IsA("StringValue") then
								if bL.Value ~= bH.raw then
									local ok, bM = _pc(bl.JSONDecode, bl, bL.Value)
									bH.raw = bL.Value
									bH.set = (ok and type(bM) == "table") and bM or {}
								end
							end
							return bH.set
						end
						function bt.GetMobMilestone(bJ)
							local _, bK = bt.ResolveMobMeta(bJ)
							if not bK then
								return nil
							end
							local ms = bz[bK]
							if not ms then
								return nil
							end
							local bL = bt.GetGlossaryKills()
							local bM = _tn(bL[bK]) or 0
							for bN, bO in _ip(ms.kills) do
								if bM < bO then
									return { kills = bM, goal = bO, gold = ms.gold[bN] or 0, step = bN, done = _F }
								end
							end
							return { kills = bM, goal = ms.kills[#ms.kills] or bM, gold = 0, done = _T }
						end
						function bt.ScoreMobByHuntingRecord(bJ, bK)
							local ms = bt.GetMobMilestone(bJ and bJ.Name or "")
							if not ms then
								return 9999900000 + bK
							end
							local bL = ms.done and 99999 or _mx(0, ms.goal - ms.kills)
							return bL * 100000 + bK
						end
						function bt.IsMobRankAllowed(bJ)
							local bK = a6.MobRanks
							if type(bK) ~= "table" or next(bK) == nil then
								return _T
							end
							local bL = bt.ResolveMobMeta(bJ and bJ.Name or "")
							if not bL or not bL.rank then
								return _F
							end
							return bK[bL.rank] == _T
						end
						function bt.IsMobDropSelected(bJ)
							local bK = a6.MobItems
							if type(bK) ~= "table" or next(bK) == nil then
								return _T
							end
							local bL = bt.ResolveMobMeta(bJ and bJ.Name or "")
							if not bL or not bL.drops then
								return _F
							end
							for _, bM in _ip(bL.drops) do
								if bK[bM] == _T then
									return _T
								end
							end
							return _F
						end
						function bt.IsBossEntity(bJ)
							if not bJ then
								return _F
							end
							if
								bJ:GetAttribute("IsBoss") == _T
								or bJ:GetAttribute("Boss") == _T
								or bJ:FindFirstChild("BossTag") ~= nil
							then
								return _T
							end
							local bK = bt.ResolveMobMeta(bJ.Name)
							return bK ~= nil and bK.isBoss == _T
						end
						function bt.IndexMobSpawns(bJ)
							local bK = os.clock()
							if not bJ and (bK - bI.indexedAt) < 12 and next(bI.spots) ~= nil then
								return bI.spots
							end
							local bL = {}
							local bM = {
								workspace:FindFirstChild("MobSpawns"),
								workspace:FindFirstChild("Spawns"),
								workspace:FindFirstChild("SpawnSpots"),
							}
							for _, bN in _ip(bM) do
								if bN then
									for _, bO in _ip(bN:GetDescendants()) do
										if bO:IsA("BasePart") or bO:IsA("Model") then
											local bP = bx.getPosition(bO)
											if bP then
												local bQ = bO:GetAttribute("MobName") or bO.Name
												local _, bR = bt.ResolveMobMeta(_ts(bQ))
												local bS = bR or _ts(bQ)
												bL[bS] = bL[bS] or {}
												_tin(bL[bS], bP)
											end
										end
									end
								end
							end
							for _, bN in _ip(a8.collectLiveMobs()) do
								local bO = bx.getPosition(bN)
								if bO then
									local _, bP = bt.ResolveMobMeta(bN.Name)
									local bQ = bP or bN.Name
									bL[bQ] = bL[bQ] or {}
									if #bL[bQ] < 6 then
										_tin(bL[bQ], bO)
									end
								end
							end
							bI.spots = bL
							bI.indexedAt = bK
							return bL
						end
						function bt.GetBossSpawnSpots()
							local bJ = bt.IndexMobSpawns(_F)
							local bK = {}
							for _, bL in _ip(ba) do
								local bM = (next(a6.BossPicks) == nil) or (a6.BossPicks[bL] == _T)
								if bM and bJ[bL] then
									for _, bN in _ip(bJ[bL]) do
										_tin(bK, bN)
									end
								end
							end
							return bK
						end
						function bt.GetLiveBossLabels()
							local bJ = {}
							local bK = {}
							for _, bL in _ip(a8.collectLiveMobs()) do
								if bt.IsBossEntity(bL) then
									local _, bM = bt.ResolveMobMeta(bL.Name)
									local bN = bM or bL.Name
									if not bK[bN] then
										bK[bN] = _T
										_tin(bJ, bN)
									end
								end
							end
							table.sort(bJ)
							return bJ
						end
						function bt.ListAvailableMobs(bJ)
							local bK = {}
							for _, m in _ip(a_) do
								local bL = by[m]
								if bJ or not (bL and bL.isBoss) then
									bK[m] = _T
								end
							end
							for _, bL in _ip(a8.collectLiveMobs()) do
								if bJ or not bt.IsBossEntity(bL) then
									local _, bM = bt.ResolveMobMeta(bL.Name)
									bK[bM or bL.Name] = _T
								end
							end
							local bL = {}
							for k in _pr(bK) do
								_tin(bL, k)
							end
							table.sort(bL)
							return bL
						end
						bt.MOBS = by
						bt.MILESTONES = bz
						bt.DROP_LIST = bG
						bs.WEAPON_REACH = bA
						bs.WEAPON_SPECIALS = bB
						bs.BASIC_SKILLS = bC
						bs.RACE_SKILLS = bD
						bs.ARTIFACT_SPECIALS = bE
						bs.POTION_CATALOG = bF
					end
					do
						local bx = {
							["84154368527322"] = {
								name = "Smash1",
								category = "Boss",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 190,
								holdSec = 0.16,
								reach = 14,
								post = _F,
							},
							["76950560634725"] = {
								name = "Smash2",
								category = "Boss",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 240,
								holdSec = 0.18,
								reach = 15,
								post = _F,
							},
							["93342760018003"] = {
								name = "Slash1",
								category = "Melee",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 135,
								holdSec = 0.14,
								reach = 10,
								post = _F,
							},
							["126131598396850"] = {
								name = "Slash2",
								category = "Melee",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 140,
								holdSec = 0.14,
								reach = 10,
								post = _F,
							},
							["138753635468204"] = {
								name = "SlashLeftHeavy",
								category = "Heavy",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 260,
								holdSec = 0.16,
								reach = 12,
								post = _F,
								feintable = _T,
							},
							["80573604990433"] = {
								name = "FeintSlashLeftHeavy",
								category = "Heavy",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 280,
								holdSec = 0.16,
								reach = 12,
								post = _F,
								feintable = _T,
							},
							["135416448470321"] = {
								name = "SlashRightFollowUp",
								category = "Melee",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 150,
								holdSec = 0.14,
								reach = 10,
								post = _F,
							},
							["75347747080193"] = {
								name = "TripleSlashCombo",
								category = "Combo",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 145,
								holdSec = 0.22,
								reach = 11,
								post = _F,
								multiHit = 3,
							},
							["112971167999062"] = {
								name = "SweepCombo",
								category = "Combo",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 160,
								holdSec = 0.20,
								reach = 12,
								post = _F,
								multiHit = 2,
							},
							["127270636594876"] = {
								name = "HeavyPunch",
								category = "Heavy",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 250,
								holdSec = 0.16,
								reach = 11,
								post = _F,
							},
							["117813035088360"] = {
								name = "HammerSlash",
								category = "Heavy",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 270,
								holdSec = 0.18,
								reach = 14,
								post = _F,
							},
							["133266942950892"] = {
								name = "Critical",
								category = "Weapon",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 230,
								holdSec = 0.16,
								reach = 12,
								post = _F,
							},
							["115615744539238"] = {
								name = "Vault Breaker",
								category = "Fists",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 210,
								holdSec = 0.16,
								reach = 12,
								post = _F,
							},
							["120798065037529"] = {
								name = "Bladewhirl",
								category = "Sword",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 175,
								holdSec = 0.24,
								reach = 13,
								post = _F,
								multiHit = 3,
							},
							["83104188757852"] = {
								name = "Magic Ray",
								category = "Wand",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 260,
								holdSec = 0.15,
								reach = 28,
								post = _T,
							},
							["17452858010"] = {
								name = "Magic Bomb",
								category = "Wand",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 280,
								holdSec = 0.15,
								reach = 24,
								post = _T,
							},
							["134764243979845"] = {
								name = "Buckler Bash",
								category = "Shield",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 220,
								holdSec = 0.16,
								reach = 11,
								post = _F,
							},
							["139231648391283"] = {
								name = "Bulwark Stampede",
								category = "Shield",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 240,
								holdSec = 0.16,
								reach = 18,
								post = _T,
							},
							["93912665739148"] = {
								name = "Fissure Slam",
								category = "Shield",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 270,
								holdSec = 0.16,
								reach = 16,
								post = _T,
							},
							["93765987087745"] = {
								name = "Elegant Recede",
								category = "Rapier",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 165,
								holdSec = 0.14,
								reach = 13,
								post = _F,
							},
							["87199719872596"] = {
								name = "MillePoints",
								category = "Rapier",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 140,
								holdSec = 0.24,
								reach = 12,
								post = _F,
								multiHit = 3,
							},
							["116162142541746"] = {
								name = "Stoccata",
								category = "Rapier",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 195,
								holdSec = 0.16,
								reach = 14,
								post = _F,
							},
							["118258350932696"] = {
								name = "Heavy Metal",
								category = "Greatsword",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 290,
								holdSec = 0.18,
								reach = 14,
								post = _F,
							},
							["117077044435163"] = {
								name = "Inferno Trigger",
								category = "Gun",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 180,
								holdSec = 0.14,
								reach = 26,
								post = _F,
							},
							["129569295553975"] = {
								name = "Railgun Discharge",
								category = "Gun",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 310,
								holdSec = 0.16,
								reach = 32,
								post = _T,
							},
							["85880608534415"] = {
								name = "Flash Rend",
								category = "Sword",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 175,
								holdSec = 0.15,
								reach = 14,
								post = _F,
							},
							["87762122676170"] = {
								name = "Maelstorm",
								category = "Sword",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 210,
								holdSec = 0.22,
								reach = 14,
								post = _F,
								multiHit = 2,
							},
							["114220538006860"] = {
								name = "TripleStomp",
								category = "Boss",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 240,
								holdSec = 0.18,
								reach = 20,
								post = _T,
								multiHit = 3,
							},
							["13981902818"] = {
								name = "FlameStomp",
								category = "Boss",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 250,
								holdSec = 0.16,
								reach = 18,
								post = _T,
							},
							["18117762016"] = {
								name = "FrostSlam",
								category = "Boss",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 260,
								holdSec = 0.16,
								reach = 18,
								post = _T,
							},
							["15163348042"] = {
								name = "FrostSlash",
								category = "Boss",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 180,
								holdSec = 0.15,
								reach = 14,
								post = _F,
							},
							["17442158762"] = {
								name = "ValkyrieDive",
								category = "Boss",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 240,
								holdSec = 0.16,
								reach = 16,
								post = _T,
							},
							["97041640560564"] = {
								name = "RockThrow",
								category = "Boss",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 290,
								holdSec = 0.16,
								reach = 28,
								post = _F,
							},
							["81084254188999"] = {
								name = "SandSpikes",
								category = "Boss",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 260,
								holdSec = 0.16,
								reach = 22,
								post = _T,
							},
							["115133300528310"] = {
								name = "TreeM2Anim",
								category = "Boss",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 210,
								holdSec = 0.16,
								reach = 16,
								post = _F,
							},
							["98028349191351"] = {
								name = "StompAnim",
								category = "Boss",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 220,
								holdSec = 0.16,
								reach = 16,
								post = _T,
							},
							["90262442904061"] = {
								name = "JumpSlam",
								category = "Boss",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 250,
								holdSec = 0.16,
								reach = 18,
								post = _T,
							},
							["15423698253852"] = {
								name = "PoisonSpit",
								category = "Boss",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 220,
								holdSec = 0.15,
								reach = 24,
								post = _T,
							},
							["84037198611344"] = {
								name = "Mana Crush",
								category = "BasicSkills",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 230,
								holdSec = 0.16,
								reach = 16,
								post = _T,
							},
							["16200037284591"] = {
								name = "Tatsumaki Kick",
								category = "BasicSkills",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 175,
								holdSec = 0.18,
								reach = 12,
								post = _F,
							},
							["121402972915975"] = {
								name = "Sky Lotus",
								category = "BasicSkills",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 220,
								holdSec = 0.16,
								reach = 14,
								post = _F,
							},
							["119221521225617"] = {
								name = "Draconic Cryoblast",
								category = "RaceSkills",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 250,
								holdSec = 0.16,
								reach = 22,
								post = _T,
							},
							["89152934464138"] = {
								name = "Tectonic Tremor",
								category = "RaceSkills",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 260,
								holdSec = 0.16,
								reach = 20,
								post = _T,
							},
							["114719284818322"] = {
								name = "Ignition Drive",
								category = "RaceSkills",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 210,
								holdSec = 0.16,
								reach = 16,
								post = _F,
							},
							["85791777900932"] = {
								name = "Missile Launcher",
								category = "RaceSkills",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 240,
								holdSec = 0.15,
								reach = 26,
								post = _T,
							},
							["16629547121791"] = {
								name = "Death Sting",
								category = "RaceSkills",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 195,
								holdSec = 0.15,
								reach = 14,
								post = _F,
							},
							["12166939913283"] = {
								name = "Blood Severence",
								category = "RaceSkills",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 180,
								holdSec = 0.16,
								reach = 14,
								post = _F,
							},
						}
						local by = {
							{
								pattern = "feintslash",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 260,
								holdSec = 0.16,
								reach = 12,
								feintable = _T,
							},
							{
								pattern = "slashleftheavy",
								p = _T,
								ub = _T,
								unparryable = _F,
								leadMs = 250,
								holdSec = 0.16,
								reach = 12,
								feintable = _T,
							},
							{ pattern = "slashrightfollowup", p = _T, ub = _F, unparryable = _F, leadMs = 145, holdSec = 0.14, reach = 10 },
							{
								pattern = "tripleslashcombo",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 140,
								holdSec = 0.22,
								reach = 11,
								multiHit = 3,
							},
							{
								pattern = "sweepcombo",
								p = _T,
								ub = _F,
								unparryable = _F,
								leadMs = 155,
								holdSec = 0.20,
								reach = 12,
								multiHit = 2,
							},
							{ pattern = "slash", p = _T, ub = _F, unparryable = _F, leadMs = 135, holdSec = 0.14, reach = 10 },
							{
								pattern = "triplestomp",
								p = _F,
								ub = _T,
								unparryable = _T,
								leadMs = 240,
								holdSec = 0.18,
								reach = 20,
								multiHit = 3,
							},
							{ pattern = "flamestomp", p = _F, ub = _T, unparryable = _T, leadMs = 245, holdSec = 0.16, reach = 18 },
							{ pattern = "stomp", p = _F, ub = _T, unparryable = _T, leadMs = 220, holdSec = 0.16, reach = 16 },
							{ pattern = "jumpslam", p = _F, ub = _T, unparryable = _T, leadMs = 250, holdSec = 0.16, reach = 18 },
							{ pattern = "frostslam", p = _F, ub = _T, unparryable = _T, leadMs = 255, holdSec = 0.16, reach = 18 },
							{ pattern = "fissure slam", p = _F, ub = _T, unparryable = _T, leadMs = 265, holdSec = 0.16, reach = 16 },
							{ pattern = "slam", p = _F, ub = _T, unparryable = _T, leadMs = 240, holdSec = 0.16, reach = 16 },
							{ pattern = "smash", p = _T, ub = _T, unparryable = _F, leadMs = 220, holdSec = 0.16, reach = 14 },
							{ pattern = "heavypunch", p = _T, ub = _T, unparryable = _F, leadMs = 245, holdSec = 0.16, reach = 11 },
							{ pattern = "heavy metal", p = _T, ub = _T, unparryable = _F, leadMs = 285, holdSec = 0.18, reach = 14 },
							{ pattern = "heavy", p = _T, ub = _T, unparryable = _F, leadMs = 245, holdSec = 0.16, reach = 12 },
							{ pattern = "critical", p = _T, ub = _T, unparryable = _F, leadMs = 225, holdSec = 0.16, reach = 12 },
							{ pattern = "aircrit", p = _T, ub = _T, unparryable = _F, leadMs = 200, holdSec = 0.16, reach = 12 },
							{ pattern = "punch", p = _T, ub = _F, unparryable = _F, leadMs = 125, holdSec = 0.14, reach = 9 },
							{ pattern = "valkyriedive", p = _F, ub = _T, unparryable = _T, leadMs = 235, holdSec = 0.16, reach = 16 },
							{ pattern = "dive", p = _F, ub = _T, unparryable = _T, leadMs = 230, holdSec = 0.16, reach = 15 },
							{ pattern = "sandspikes", p = _F, ub = _T, unparryable = _T, leadMs = 260, holdSec = 0.16, reach = 22 },
							{ pattern = "rockthrow", p = _T, ub = _T, unparryable = _F, leadMs = 285, holdSec = 0.16, reach = 28 },
							{ pattern = "poisonspit", p = _F, ub = _T, unparryable = _T, leadMs = 220, holdSec = 0.15, reach = 24 },
							{ pattern = "stampede", p = _F, ub = _T, unparryable = _T, leadMs = 230, holdSec = 0.16, reach = 18 },
							{ pattern = "tatsumaki", p = _T, ub = _F, unparryable = _F, leadMs = 175, holdSec = 0.18, reach = 12 },
							{ pattern = "mana crush", p = _F, ub = _T, unparryable = _T, leadMs = 230, holdSec = 0.16, reach = 16 },
							{ pattern = "cryoblast", p = _F, ub = _T, unparryable = _T, leadMs = 250, holdSec = 0.16, reach = 22 },
							{ pattern = "tremor", p = _F, ub = _T, unparryable = _T, leadMs = 260, holdSec = 0.16, reach = 20 },
							{ pattern = "kick", p = _T, ub = _F, unparryable = _F, leadMs = 150, holdSec = 0.14, reach = 10 },
							{ pattern = "m1", p = _T, ub = _F, unparryable = _F, leadMs = 130, holdSec = 0.14, reach = 10 },
						}
						local bz = {}
						local bA = {}
						local bB = {}
						local bC = {
							idle = _T,
							walk = _T,
							run = _T,
							jump = _T,
							fall = _T,
							swim = _T,
							climb = _T,
							sit = _T,
							toolnone = _T,
							toolslash = _F,
						}
						function bs.RegisterHitbox(bD, bE, bF, bG, bH, bI)
							local id = _ts(bD):match("%d+") or _ts(bD)
							local hb = {
								AnimId = id,
								Name = bE or "Hitbox",
								Offset = bF or _vn(0, 0, -3),
								Size = bG or _vn(6, 6, 8),
								StartTime = bH or 0.3,
								Duration = bI or 0.5,
								Enabled = _T,
							}
							bz[id] = hb
							return hb
						end
						function bs.GetAnimStats(bD)
							local bE = _ts(bD)
							local bF = bA[bE]
							if bF then
								return bF
							end
							bF =
								{ hits = {}, reach = 0, breaks = _F, through = 0, tries = 0, parries = 0, feints = 0, seen = 0, v = 0 }
							bA[bE] = bF
							return bF
						end
						function bs.RecordDelaySample(bD, bE)
							local bF = _ts(bD)
							local bG = bB[bF]
							if not bG then
								bG = {}
								bB[bF] = bG
							end
							local bH = os.clock()
							_tin(bG, { bH, bE })
							while #bG > 8 do
								_trm(bG, 1)
							end
							while #bG > 0 and (bH - bG[1][1]) > 180 do
								_trm(bG, 1)
							end
							local bI = {}
							for i, bJ in _ip(bG) do
								bI[i] = bJ[2]
							end
							table.sort(bI)
							local bJ = _mx(1, math.ceil(#bI * 0.75))
							return bI[bJ]
						end
						function bs.ResolveAnimName(bD)
							if not bD then
								return nil
							end
							local bE = bD.Name
							if type(bE) ~= "string" or bE == "" or bE == "Animation" or bE:match("^%d+$") then
								local p = bD.Parent
								if
									p
									and type(p.Name) == "string"
									and p.Name ~= ""
									and p.Name ~= "Workspace"
									and p.Name ~= "ReplicatedStorage"
									and not p.Name:match("^%d+$")
								then
									return p.Name
								end
								return nil
							end
							if bC[bE:lower()] then
								return nil
							end
							local bF = bD.Parent
							if
								bF
								and type(bF.Name) == "string"
								and bF.Name ~= ""
								and bF.Name ~= "Workspace"
								and bF.Name ~= "ReplicatedStorage"
								and bF.Name ~= "Animations"
								and not bF.Name:match("^%d+$")
							then
								if not bE:lower():find(bF.Name:lower(), 1, _T) then
									return bF.Name .. " " .. bE
								end
							end
							return bE
						end
						function bs.LookupSkillMove(bD, bE)
							local bF = _ts(bD or ""):match("%d+")
							if bF and bx[bF] then
								local bG = bx[bF]
								return bG.category, bG.name, bG, bz[bF]
							end
							local bG = _ts(bE or ""):lower()
							if #bG > 0 then
								for _, bH in _ip(by) do
									if bG:find(bH.pattern, 1, _T) then
										return "Matched", bE, bH, bF and bz[bF] or nil
									end
								end
							end
							return nil, bE, nil, nil
						end
						function bs.EvaluateIncomingAttack(bD, bE, bF)
							if bF then
								return "dodge"
							end
							if not bE then
								return nil
							end
							local bG = bE.p == _T
							local bH = bE.ub == _T
							local bI = bE.unparryable == _T
							if bI then
								return "dodge"
							end
							if bG then
								if bH then
									return "block"
								end
								return "parry"
							end
							if bH then
								return "dodge"
							end
							return nil
						end
						function bs.ResolveDefenseAction(bD, bE, bF, bG)
							if bD == "block" and a6.ParryAvoidBreak and not (bF and bF.force) then
								local bH = bs.Env.stateInst("Posture")
								local bI = bs.Env.stateInst("PostureMax")
								local bJ = (bH and bH:IsA("NumberValue") and bH.Value)
									or _tn(bs.Env.getDataVal("Posture", 0))
									or 0
								local bK = (bI and bI:IsA("NumberValue") and bI.Value)
									or _tn(bs.Env.getDataVal("PostureMax", 100))
									or 100
								local bL = (bF and bF.blockCost) or 20
								if bK > 0 and bJ >= (bK - bL) then
									if a6.ParryDodge and bG.dashReady and (os.clock() - (bG.lastDashAt or 0)) > 0.6 then
										return "dodge"
									end
									return "parry"
								end
							end
							if bD == "parry" and bG.parryOnCooldown then
								if a6.ParryDodgeCd and bG.dashReady and (os.clock() - (bG.lastDashAt or 0)) > 0.6 then
									return "dodge"
								end
							end
							return bD
						end
						bs.STATIC_ANIM_TABLE = bx
						bs.NAMED_MOVE_RULES = by
						bs.DEFAULT_HITBOXES = bz
						bs.AnimStats = bA
					end
					do
						local bx = bs.Env
						local by = {
							parrying = _F,
							parryUntil = 0,
							parryOnCooldown = _F,
							dashReady = _T,
							lastParryAt = 0,
							lastDashAt = 0,
							lastSwingAt = 0,
							lastAttacker = nil,
							activeFeints = _sm({}, { __mode = "k" }),
							attackerTimers = _sm({}, { __mode = "k" }),
							parriedTrackIds = _sm({}, { __mode = "k" }),
							watchingModels = {},
							visualBoxes = {},
							rttEma = 0.08,
							stats = { parries = 0, perfect = 0, whiffs = 0, dodges = 0, feints = 0 },
							statusLabel = nil,
						}
						function bs.GetCharacterWeapon(bz)
							local bA = bz or bx.getCharacter()
							if not bA then
								return "Fists"
							end
							local bB = bd:GetPlayerFromCharacter(bA)
							if bB then
								local bC = bB:FindFirstChild("Data")
								local bD = bC and bC:FindFirstChild("Weapon")
								if bD and bD:IsA("ValueBase") and _ts(bD.Value) ~= "" then
									return _ts(bD.Value)
								end
							end
							local bC = bA:FindFirstChildOfClass("Tool")
							if bC then
								return bC.Name
							end
							return "Fists"
						end
						function bs.IsHoldingWeapon(bz)
							local bA = bz or bx.getCharacter()
							if not bA then
								return _F
							end
							if bA:FindFirstChildOfClass("Tool") ~= nil then
								return _T
							end
							return bx.hasState(bA, "WeaponEquipped")
						end
						function bs.ShouldPauseParry(bz)
							local bA = bz or bx.getCharacter()
							if not bA then
								return _T
							end
							if a6.ParryCheckStun then
								if
									bx.hasState(bA, "Knocked")
									or bx.hasState(bA, "Ragdoll")
									or bx.hasState(bA, "Stun")
									or bx.hasState(bA, "GettingGripped")
								then
									return _T
								end
							end
							if a6.ParryEquipped and not bs.IsHoldingWeapon(bA) then
								return _T
							end
							if bi and bi:GetFocusedTextBox() ~= nil then
								return _T
							end
							if a6.ParryCheckSwing and (os.clock() - by.lastSwingAt) < 0.22 then
								return _T
							end
							if a6.ParryPauseForM1 and bx.hasState(bA, "Attacking") then
								return _T
							end
							return _F
						end
						function bs.IsEntityAttacking(bz)
							if not bz or not bz.Parent then
								return _F
							end
							if bd:GetPlayerFromCharacter(bz) then
								return bx.hasState(bz, "Charging") or bx.hasState(bz, "Attacking")
							end
							local bA = by.attackerTimers[bz]
							if bA and os.clock() < bA.till then
								return _T
							end
							if bz:GetAttribute("NPCAttackActive") == _T or bx.hasState(bz, "UnparryableCharging") then
								return _T
							end
							return bx.hasState(bz, "Charging") or bx.hasState(bz, "Attacking")
						end
						function bs.DrawWeaponForParry()
							local bz = bx.getCharacter()
							if not bz then
								return _F
							end
							if bx.hasState(bz, "Blocking") or by.parrying then
								return _F
							end
							if bs.IsHoldingWeapon(bz) then
								return _T
							end
							if a6.ParryEquipped then
								return _F
							end
							local bp = bm and bm:FindFirstChild("Backpack")
							local bA = bz:FindFirstChildOfClass("Humanoid")
							if bp and bA then
								for _, bB in _ip(bp:GetChildren()) do
									if
										bB:IsA("Tool")
										and not bB.Name:lower():find("potion", 1, _T)
										and not bB.Name:lower():find("creampuff", 1, _T)
									then
										_pc(bA.EquipTool, bA, bB)
										return _T
									end
								end
							end
							return _F
						end
						function bs.PerformDash(bz)
							local bA = bx.getCharacter()
							local bB, bC = bx.getRootAndHumanoid(bA)
							if not bA or not bB or not bC then
								return _F
							end
							local bD = bz or "Back"
							if bx.hasState(bA, "SecondthModeTag") then
								bx.sendRemoteThrottled("RequestModule", 0.25, "Misc", "Dash", "Flicker", bD)
							end
							if bD == "SideStep" then
								bx.sendRemoteThrottled("RequestModule", 0.25, "Misc", "Dash", "SideStep", bD)
							end
							local bE = (bC:GetState() == Enum.HumanoidStateType.Freefall) and "Air" or "Ground"
							bx.sendRemoteThrottled("RequestModule", 0.25, "Misc", "Dash", bE .. bD, bD)
							a8.pressKey(Enum.KeyCode.Q, 0.04)
							by.lastDashAt = os.clock()
							by.stats.dodges += 1
							return _T
						end
						function bs.SpawnHitboxVisual(bz, bA, bB, bC, bD)
							if not a6.ParryVisual or not bz or not bz.Parent then
								return
							end
							local bE = bz:FindFirstChild("HumanoidRootPart") or bz.PrimaryPart
							if not bE then
								return
							end
							local bF = _iw("Part")
							bF.Name = "ZeroMashleHitboxVis"
							bF.Anchored = _T
							bF.CanCollide = _F
							bF.CanTouch = _F
							bF.CanQuery = _F
							bF.Material = Enum.Material.ForceField
							bF.Transparency = 0.65
							bF.Color = bC or _cr(255, 70, 70)
							bF.Size = bA or _vn(6, 6, 8)
							bF.CFrame = bE.CFrame * (bB or _cf(0, 0, -4))
							bF.Parent = workspace
							_tin(by.visualBoxes, { part = bF, expireAt = os.clock() + (bD or 0.45) })
						end
						function bs.ExecutePunish(bz)
							if not a6.ParryPunish then
								return
							end
							local bA = _ts(a6.ParryPunishWith or "M1")
							local bB = bx.getCharacter()
							if not bB then
								return
							end
							if bA == "Critical" then
								a8.pressKey(Enum.KeyCode.R, 0.03)
							elseif bA == "Skill" then
								if bs.UseNextAvailableSkill then
									bs.UseNextAvailableSkill(bz)
								else
									a8.pressKey(Enum.KeyCode.Z, 0.03)
								end
							elseif bA == "Combo" then
								a8.performAttackCycle(bz)
								_tkd(0.08, function()
									a8.pressKey(Enum.KeyCode.R, 0.03)
								end)
							else
								a8.performAttackCycle(bz)
							end
						end
						function bs.ExecuteDefense(bz, bA, bB, bC)
							local bD = bx.getCharacter()
							local bE = bD and bD:FindFirstChild("HumanoidRootPart")
							local bF = bA and (bA:FindFirstChild("HumanoidRootPart") or bA.PrimaryPart)
							if not bD or not bE or not bF then
								return
							end
							if by.activeFeints[bA] and (os.clock() - by.activeFeints[bA]) < 0.35 then
								return
							end
							if a6.ParryFace or a6.ParryFaceClose or a6.ParryFaceLock then
								bE.CFrame = _CF.lookAt(bE.Position, _vn(bF.Position.X, bE.Position.Y, bF.Position.Z))
							end
							if bz == "dodge" then
								if a6.ParryTpBack then
									local bG = (bE.Position - bF.Position)
									bG = bG.Magnitude > 0.1 and bG.Unit or -bF.CFrame.LookVector
									bx.pivotCharacter(_CF.lookAt(bE.Position + bG * 12, bF.Position))
								else
									bs.PerformDash("Back")
								end
								bs.SpawnHitboxVisual(bA, _vn(8, 7, 10), _cf(0, 0, -4), _cr(255, 190, 50), 0.4)
								return
							end
							if not bs.DrawWeaponForParry() and a6.ParryEquipped then
								return
							end
							local bG = (bB and bB.holdSec) or 0.15
							by.parrying = _T
							by.parryUntil = os.clock() + bG + 0.08
							by.lastParryAt = os.clock()
							by.lastAttacker = bA
							if bC then
								local st = bs.GetAnimStats(bC)
								st.tries += 1
								st.seen += 1
							end
							bs.SpawnHitboxVisual(bA, _vn(7, 6, 9), _cf(0, 0, -4), _cr(70, 210, 255), bG + 0.2)
							bx.sendRemoteThrottled("UpdateCharacterState", 0.01, "Blocking", _T)
							a8.pressKey(Enum.KeyCode.F, bG)
							bx.sendRemoteThrottled("UpdateCharacterState", 0.01, "Blocking", _F)
							by.parrying = _F
							by.stats.parries += 1
							if a6.ParryPunish then
								_tkd(0.06, function()
									if a6.AutoParry and bA and bA.Parent then
										bs.ExecutePunish(bA)
									end
								end)
							end
						end
						local function bz(bA)
							if not bA or by.watchingModels[bA] then
								return
							end
							if bm and bA == bm.Character then
								return
							end
							local bB = {}
							by.watchingModels[bA] = bB
							_tin(
								bB,
								bA.ChildAdded:Connect(function(bC)
									local bD = bC.Name
									if bD == "FeintTag" then
										by.activeFeints[bA] = os.clock()
										by.stats.feints += 1
									elseif bD == "GuardBrokenTag" or bD == "Knocked" or bD == "Ragdoll" then
										by.attackerTimers[bA] = nil
									elseif bD == "Parry" then
										by.stats.perfect += 1
									elseif bD == "Charging" or bD == "UnparryableCharging" then
										by.attackerTimers[bA] =
											{ till = os.clock() + 1.2, unparryable = (bD == "UnparryableCharging") }
									end
								end)
							)
							_tin(
								bB,
								bA.ChildRemoved:Connect(function(bC)
									if bC.Name == "GuardBrokenTag" or bC.Name == "Knocked" or bC.Name == "Ragdoll" then
										by.attackerTimers[bA] = nil
									end
								end)
							)
							_tin(
								bB,
								bA.AncestryChanged:Connect(function(_, bC)
									if not bC then
										local bD = by.watchingModels[bA]
										if bD then
											for _, c in _ip(bD) do
												_pc(c.Disconnect, c)
											end
											by.watchingModels[bA] = nil
										end
									end
								end)
							)
						end
						function bs.FormatParryStats()
							local s = by.stats
							return _sf(
								"%d parried (%d perfect), %d whiffed, %d dodged",
								s.parries,
								s.perfect,
								s.whiffs,
								s.dodges
							)
						end
						local bA = 0
						_tin(S.StepHooks, {
							name = "Combat_AutoParryEngine",
							fn = function()
								local bB = os.clock()
								for i = #by.visualBoxes, 1, -1 do
									local bC = by.visualBoxes[i]
									if not bC.part or not bC.part.Parent or bB >= bC.expireAt then
										if bC.part and bC.part.Parent then
											bC.part:Destroy()
										end
										_trm(by.visualBoxes, i)
									end
								end
								if not a6.AutoParry then
									return
								end
								local bC = bx.getCharacter()
								local bD = bC and bC:FindFirstChild("HumanoidRootPart")
								if not bC or not bD then
									return
								end
								if (bB - bA) > 1.5 then
									bA = bB
									for _, bE in _ip(bd:GetPlayers()) do
										if bE ~= bm and bE.Character then
											bz(bE.Character)
										end
									end
									for _, bE in _ip(a8.collectLiveMobs()) do
										bz(bE)
									end
								end
								by.parryOnCooldown = bx.hasState(bC, "ParryCD") or bx.hasState(bC, "PerfectBlockCD")
								by.dashReady = not bx.hasState(bC, "DashCooldown")
								if bs.ShouldPauseParry(bC) then
									return
								end
								if (bB - by.lastParryAt) < 0.22 then
									return
								end
								local bE = {}
								for _, bF in _ip(bd:GetPlayers()) do
									if bF ~= bm and bF.Character then
										_tin(bE, bF.Character)
									end
								end
								for _, bF in _ip(a8.collectLiveMobs()) do
									_tin(bE, bF)
								end
								local bF = (_tn(a6.ParryRange) or 18) + (_tn(a6.ParryPadding) or 0)
								for _, bG in _ip(bE) do
									local bH = bG:FindFirstChild("HumanoidRootPart") or bG.PrimaryPart
									local bI = bG:FindFirstChildOfClass("Humanoid")
									if bH and bI and bI.Health > 0 then
										local bJ = (bH.Position - bD.Position).Magnitude
										if bJ <= bF then
											local bK = _T
											if a6.ParryCheckFacing then
												local bL = (bD.Position - bH.Position)
												if bL.Magnitude > 0.1 then
													bK = bH.CFrame.LookVector:Dot(bL.Unit) > -0.15
												end
											end
											if bK then
												local bL = bG:GetAttribute("UnparryableCharging") == _T
													or bx.hasState(bG, "UnparryableCharging")
												local bM = bx.getAnimator(bG)
												local bN = bM and bM:GetPlayingAnimationTracks() or {}
												local bO, bP, bQ = nil, nil, nil
												for _, bR in _ip(bN) do
													if bR.IsPlaying and not by.parriedTrackIds[bR] then
														local bS = bR.Animation and _ts(bR.Animation.AnimationId or "")
															or ""
														local bT = bS:match("%d+")
														local bU = bs.ResolveAnimName(bR.Animation)
														local _, _, bV = bs.LookupSkillMove(bT, bU)
														if bV then
															local bW = ((bV.reach or bF) + (_tn(a6.ParryPadding) or 0))
															if not a6.ParryCheckReach or bJ <= bW then
																local bX = bs.EvaluateIncomingAttack(bG, bV, bL)
																if bX then
																	bO = bX
																	bP = bV
																	bQ = bT
																	by.parriedTrackIds[bR] = _T
																	break
																end
															end
														elseif
															a6.ParryAutoLearn
															and bU
															and bR.Length > 0
															and bR.Length < 3.0
														then
															local bW = (_tn(a6.ParryRange) or 18)
															if bJ <= bW then
																bO = bL and "dodge" or "parry"
																bP =
																	{ name = bU, leadMs = 140, holdSec = 0.15, p = _T, ub = _F }
																bQ = bT
																by.parriedTrackIds[bR] = _T
																break
															end
														end
													end
												end
												if not bO and bL then
													bO = "dodge"
													bP = {
														name = "UnparryableCharging",
														leadMs = 60,
														holdSec = 0.15,
														unparryable = _T,
													}
												end
												if bO then
													local bR = bs.ResolveDefenseAction(bO, bG, bP, by)
													local bS = (bP and bP.leadMs) or _tn(a6.ParryLeadMs) or 60
													local bT = _tn(a6.ParryEarly) or 0
													local bU = _tn(a6.ParryOffset) or 0
													local bV = _mx(0, (bS - bT + bU) / 1000)
													by.lastParryAt = bB
													_tkd(bV, function()
														if a6.AutoParry and bG and bG.Parent then
															bs.ExecuteDefense(bR, bG, bP, bQ)
														end
													end)
													break
												end
											end
										end
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							for _, bB in _ip(by.visualBoxes) do
								if bB.part and bB.part.Parent then
									bB.part:Destroy()
								end
							end
							table.clear(by.visualBoxes)
							for bB, bC in _pr(by.watchingModels) do
								for _, c in _ip(bC) do
									_pc(c.Disconnect, c)
								end
								by.watchingModels[bB] = nil
							end
						end)
						bs.ParryState = by
						bs.WatchEntityModel = bz
					end
					do
						local bx = bs.Env
						local by = {
							lastSkillAt = 0,
							lastCritAt = 0,
							lastM1At = 0,
							lastPotionAt = 0,
							lastBuffPotionAt = 0,
							lastChantAt = 0,
							skillIndex = 1,
							cooldownNames = {},
							expandedReachParts = _sm({}, { __mode = "k" }),
						}
						function bs.GetEquippedWeaponData()
							local bz = _ts(bx.getDataVal("EquippedWeapon", "") or "")
							if bz == "" then
								return nil, 0, 0, nil
							end
							local bA = bx.getDataInst("Inventory")
							local bB = bA and bA:FindFirstChild(bz)
							if not bB then
								return nil, 0, 0, bz
							end
							local bC = bB:FindFirstChild("Stored_WeaponLevel")
							local bD = (bC and bC:IsA("ValueBase") and _tn(bC.Value))
								or _tn(bB:GetAttribute("Stored_WeaponLevel"))
								or 0
							local bE = bB:FindFirstChild("Stars") or bB:FindFirstChild("Ascension")
							local bF = (bE and bE:IsA("ValueBase") and _tn(bE.Value)) or 0
							return bB, bD, bF, bz
						end
						function bs.IsOnCooldown(bz)
							if not bm then
								return _F
							end
							local bA = bm:FindFirstChild("Cooldowns")
							if not bA then
								return _F
							end
							if bA:FindFirstChild(bz) ~= nil then
								return _T
							end
							local bB = _ts(bz):lower()
							for _, bC in _ip(bA:GetChildren()) do
								if bC.Name:lower():find(bB, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bs.CanActForSkill()
							local bz = bx.getCharacter()
							if not bz then
								return _F
							end
							local bA = bz:FindFirstChildOfClass("Humanoid")
							if not bA or bA.Health <= 0 then
								return _F
							end
							if bx.hasState(bz, "Blocking") or (bs.ParryState and bs.ParryState.parrying) then
								return _F
							end
							if
								bx.hasState(bz, "Knocked")
								or bx.hasState(bz, "Ragdoll")
								or bx.hasState(bz, "Stun")
								or bx.hasState(bz, "UsingSkill")
							then
								return _F
							end
							return _T
						end
						function bs.GetSkillKeyName(bz)
							if not bz or not bz.Parent then
								return nil
							end
							local p = bz.Parent
							local gp = p.Parent
							if gp and gp.Name == "SpecialAttack" then
								return "SpecialAttack." .. p.Name, _T
							elseif p.Name == "SpecialAttack" then
								return (gp and gp.Name or "Weapon") .. ".SpecialAttack", _T
							end
							return (gp and gp.Name or "Skill") .. "." .. p.Name, _F
						end
						function bs.EnsureWeaponEquipped()
							local bz = bx.getCharacter()
							if not bz then
								return nil
							end
							local bA = bz:FindFirstChildOfClass("Tool")
							if
								bA
								and not bA.Name:lower():find("potion", 1, _T)
								and not bA.Name:lower():find("creampuff", 1, _T)
							then
								return bA
							end
							local bB = bz:FindFirstChildOfClass("Humanoid")
							local bp = bm and bm:FindFirstChild("Backpack")
							if bB and bp then
								for _, bC in _ip(bp:GetChildren()) do
									if
										bC:IsA("Tool")
										and not bC.Name:lower():find("potion", 1, _T)
										and not bC.Name:lower():find("creampuff", 1, _T)
									then
										_pc(bB.EquipTool, bB, bC)
										return bC
									end
								end
							end
							return bA
						end
						function bs.PerformM1Swing(bz)
							local bA = bx.getCharacter()
							if not bA then
								return _F
							end
							local bB = os.clock()
							if (bB - by.lastM1At) < 0.28 then
								return _F
							end
							local bC = bs.EnsureWeaponEquipped()
							if bC and type(bC.Activate) == "function" then
								bn("ToolActivate", bC.Activate, bC)
							end
							bn("ClickM1", function()
								bj:CaptureController()
								bj:ClickButton1(_v2(0, 0))
							end)
							by.lastM1At = bB
							if bs.ParryState then
								bs.ParryState.lastSwingAt = bB
							end
							if bz then
								local bD = bA:FindFirstChild("HumanoidRootPart")
								local bE = bz:FindFirstChild("HumanoidRootPart") or bz.PrimaryPart
								if bD and bE then
									bD.CFrame =
										_CF.lookAt(bD.Position, _vn(bE.Position.X, bD.Position.Y, bE.Position.Z))
								end
							end
							return _T
						end
						function bs.PerformWeaponCritical(bz)
							if not bs.CanActForSkill() then
								return _F
							end
							local bA = os.clock()
							if (bA - by.lastCritAt) < 1.2 then
								return _F
							end
							local bB = bs.GetCharacterWeapon()
							local bC = bs.WEAPON_SPECIALS[bB]
							if bC and bs.IsOnCooldown(bC.special) then
								return _F
							end
							if bs.IsOnCooldown("Critical") then
								return _F
							end
							bs.EnsureWeaponEquipped()
							if bz then
								local bD = bx.getCharacter() and bx.getCharacter():FindFirstChild("HumanoidRootPart")
								local bE = bz:FindFirstChild("HumanoidRootPart") or bz.PrimaryPart
								if bD and bE then
									bD.CFrame =
										_CF.lookAt(bD.Position, _vn(bE.Position.X, bD.Position.Y, bE.Position.Z))
								end
							end
							a8.pressKey(Enum.KeyCode.R, 0.03)
							by.lastCritAt = bA
							return _T
						end
						function bs.UseNextAvailableSkill(bz)
							if not bs.CanActForSkill() then
								return _F
							end
							local bA = os.clock()
							local bB = _tn(a6.SkillCycleInterval) or 0.35
							if (bA - by.lastSkillAt) < bB then
								return _F
							end
							local bC = bx.getCharacter()
							if not bC then
								return _F
							end
							local bD = bC:FindFirstChild("HumanoidRootPart")
							local bE = bz and (bz:FindFirstChild("HumanoidRootPart") or bz.PrimaryPart)
							if bD and bE then
								bD.CFrame = _CF.lookAt(bD.Position, _vn(bE.Position.X, bD.Position.Y, bE.Position.Z))
							end
							local bF = type(a6.SkillPicks) == "table" and a6.SkillPicks or { Z = _T, X = _T, C = _T }
							local bG = #bc
							for bH = 0, bG - 1 do
								local bI = ((by.skillIndex - 1 + bH) % bG) + 1
								local bJ = bc[bI]
								if bF[bJ] and Enum.KeyCode[bJ] then
									if bJ ~= "G" or (_tn(bx.getDataVal("MagicMarks", 0)) or 0) >= 2 then
										if not bs.IsOnCooldown(bJ) then
											by.skillIndex = (bI % bG) + 1
											by.lastSkillAt = bA
											a8.pressKey(Enum.KeyCode[bJ], 0.03)
											return _T
										end
									end
								end
							end
							if bF.WeaponSkill or bF.BasicSkill or bF.RaceSkill then
								local bH = bs.GetCharacterWeapon(bC)
								local bI = bs.WEAPON_SPECIALS[bH]
								if bF.WeaponSkill and bI and bI.skills then
									for _, bJ in _ip(bI.skills) do
										local bK = bJ:match("[^%.]+$") or bJ
										if not bs.IsOnCooldown(bK) then
											by.lastSkillAt = bA
											bx.sendRemoteThrottled("RequestModule", 0.3, "WeaponSkills", bK, bz)
											return _T
										end
									end
								end
								if bF.RaceSkill then
									for _, bJ in _ip(bs.RACE_SKILLS) do
										local bK = bJ:match("[^%.]+$") or bJ
										if not bs.IsOnCooldown(bK) then
											by.lastSkillAt = bA
											bx.sendRemoteThrottled("RequestModule", 0.3, "RaceSkills", bK, bz)
											return _T
										end
									end
								end
								if bF.BasicSkill then
									for _, bJ in _ip(bs.BASIC_SKILLS) do
										local bK = bJ:match("[^%.]+$") or bJ
										if bK ~= "High Jump" and not bs.IsOnCooldown(bK) then
											by.lastSkillAt = bA
											bx.sendRemoteThrottled("RequestModule", 0.3, "BasicSkills", bK, bz)
											return _T
										end
									end
								end
							end
							return _F
						end
						function bs.AdjustPowerOutput(bz)
							local bA = _mc(_mf(_tn(bz) or 100), 10, 100)
							a6.PowerOutput = bA
							for bB = 1, 4 do
								if bx.sendRemoteThrottled("AdjustPowerOutput", 0.25, bA) then
									return _T
								end
								_tkw(0.08 * bB)
							end
							return _F
						end
						function bs.UseConsumableByList(bz)
							local bA = bx.getCharacter()
							local bB = bA and bA:FindFirstChildOfClass("Humanoid")
							local bp = bm and bm:FindFirstChild("Backpack")
							if not bA or not bB or not bp then
								return _F
							end
							for _, bC in _ip(bz) do
								local bD = bC:lower()
								for _, bE in _ip(bp:GetChildren()) do
									if bE:IsA("Tool") and bE.Name:lower():find(bD, 1, _T) then
										_pc(bB.EquipTool, bB, bE)
										_tkw(0.05)
										if bE.Parent == bA and type(bE.Activate) == "function" then
											bn("UseConsumable:" .. bE.Name, bE.Activate, bE)
											return _T
										end
									end
								end
							end
							return _F
						end
						function bs.StepPotionsAndChant()
							local bz = bx.getCharacter()
							local bA = bz and bz:FindFirstChildOfClass("Humanoid")
							if not bz or not bA or bA.Health <= 0 then
								return
							end
							local bB = os.clock()
							if a6.AutoHealPotion and (bB - by.lastPotionAt) >= 1.5 then
								if
									bA.MaxHealth > 0
									and ((bA.Health / bA.MaxHealth) * 100) <= (_tn(a6.HealPotionHp) or 45)
								then
									if not bs.IsOnCooldown("Health Potion Cooldown") then
										if bs.UseConsumableByList(bs.POTION_CATALOG.heal) then
											by.lastPotionAt = bB
										end
									end
								end
							end
							if a6.AutoStaminaPotion and (bB - by.lastPotionAt) >= 1.5 then
								local bC = _tn(bx.getDataVal("Stamina", nil)) or _tn(bz:GetAttribute("Stamina"))
								local bD = _tn(bx.getDataVal("MaxStamina", nil))
									or _tn(bz:GetAttribute("MaxStamina"))
									or 100
								if bC and bD > 0 and ((bC / bD) * 100) <= (_tn(a6.StaminaPotionPct) or 30) then
									if not bs.IsOnCooldown("Stamina Potion Cooldown") then
										if bs.UseConsumableByList(bs.POTION_CATALOG.stamina) then
											by.lastPotionAt = bB
										end
									end
								end
							end
							if a6.AutoBuffPotions and (bB - by.lastBuffPotionAt) >= 15 then
								if
									not bs.IsOnCooldown("Surge Potion Cooldown")
									and not bs.IsOnCooldown("Health Potion Cooldown")
								then
									if bs.UseConsumableByList(bs.POTION_CATALOG.buff) then
										by.lastBuffPotionAt = bB
									end
								end
							end
							if a6.AutoMagicChant and (bB - by.lastChantAt) >= 82 then
								if not bt.ActiveTarget and not bx.hasState(bz, "Attacking") then
									if bs.CanActForSkill() then
										by.lastChantAt = bB
										bx.sendRemoteThrottled("RequestModule", 1.0, "Magic", "AncientChant", _T)
									end
								end
							end
						end
						function bs.StepNoStunAndReach(dt)
							local bz = bx.getCharacter()
							if not bz then
								return
							end
							local bA, bB = bx.getRootAndHumanoid(bz)
							if not bA or not bB or bB.Health <= 0 then
								return
							end
							if a6.NoStun or a6.AntiKnockback then
								if bB.WalkSpeed < 16 and bB.MoveDirection.Magnitude > 0 then
									local bC = bB.MoveDirection * 16 * _mc(dt or 0.016, 0.005, 0.06)
									bA.CFrame = bA.CFrame + bC
								end
							end
							if a6.ExtendedReach then
								local bC = _tn(a6.ReachDistance) or 12
								local bD = bz:FindFirstChildOfClass("Tool")
								if bD then
									for _, bE in _ip(bD:GetDescendants()) do
										if
											bE:IsA("BasePart")
											and (
												bE.Name:lower():find("hit", 1, _T)
												or bE.Name:lower():find("blade", 1, _T)
												or bE.Name:lower():find("handle", 1, _T)
											)
										then
											if not by.expandedReachParts[bE] then
												by.expandedReachParts[bE] = bE.Size
											end
											local bF = by.expandedReachParts[bE]
											bE.Size = _vn(_mx(bF.X, bC * 0.45), _mx(bF.Y, bC * 0.45), _mx(bF.Z, bC))
										end
									end
								end
							end
							local bC = _tn(a6.AnimSpeed) or 1.0
							if _ma(bC - 1.0) > 0.02 then
								local bD = bx.getAnimator(bz)
								if bD then
									for _, tr in _ip(bD:GetPlayingAnimationTracks()) do
										if tr.IsPlaying then
											_pc(tr.AdjustSpeed, tr, bC)
										end
									end
								end
							end
						end
						_tin(S.StepHooks, {
							name = "Combat_SkillAndPotionLoop",
							fn = function()
								bs.StepPotionsAndChant()
							end,
						})
						_tin(S.StepHooks, {
							name = "Combat_NoStunReachAndAnim",
							fn = function(dt)
								bs.StepNoStunAndReach(dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							for bz, bA in _pr(by.expandedReachParts) do
								if bz and bz.Parent then
									_pc(function()
										bz.Size = bA
									end)
								end
							end
							table.clear(by.expandedReachParts)
						end)
						bs.SkillState = by
					end
					do
						local bx = bs.Env
						local by = { lastAuraAt = 0, lastMagnetAt = 0, frozenParts = _sm({}, { __mode = "k" }) }
						function bs.IsEnemyPlayer(bz)
							local bA = bd:GetPlayerFromCharacter(bz)
							if not bA or bA == bm then
								return _F
							end
							if not a6.HitOtherAcademies then
								local bB = _ts(bx.getDataVal("Academy", "") or "")
								local bC = bA:FindFirstChild("Data")
								local bD = bC and bC:FindFirstChild("Academy")
								local bE = (bD and bD:IsA("ValueBase") and _ts(bD.Value))
									or _ts(bA:GetAttribute("Academy") or "")
								if #bB > 0 and bE == bB then
									return _F
								end
							end
							return _T
						end
						function bs.ShouldTargetForAura(bz)
							if not bz or not bz.Parent then
								return _F
							end
							local bA = bz:FindFirstChildOfClass("Humanoid")
							if not bA or bA.Health <= 0 then
								return _F
							end
							local bB = bd:GetPlayerFromCharacter(bz) ~= nil
							if bB then
								if not a6.KillAuraPlayers then
									return _F
								end
								return bs.IsEnemyPlayer(bz)
							end
							return a6.KillAuraMobs ~= _F
						end
						function bs.StepKillAura()
							if not a6.KillAuraEnabled then
								return
							end
							if bs.ParryState and bs.ParryState.parrying then
								return
							end
							if bt.ActiveGripping then
								return
							end
							local bz = bx.getCharacter()
							local bA, bB = bx.getRootAndHumanoid(bz)
							if not bz or not bA or not bB or bB.Health <= 0 then
								return
							end
							local bC = os.clock()
							if (bC - by.lastAuraAt) < 0.22 then
								return
							end
							local bD = _tn(a6.KillAuraRange) or 16
							local bE = {}
							if a6.KillAuraMobs ~= _F then
								for _, bF in _ip(a8.collectLiveMobs()) do
									_tin(bE, bF)
								end
							end
							if a6.KillAuraPlayers then
								for _, bF in _ip(bd:GetPlayers()) do
									if bF ~= bm and bF.Character then
										_tin(bE, bF.Character)
									end
								end
							end
							local bF, bG = nil, bD
							for _, bH in _ip(bE) do
								if bs.ShouldTargetForAura(bH) then
									local bI = bH:FindFirstChild("HumanoidRootPart") or bH.PrimaryPart
									if bI then
										local d = (bI.Position - bA.Position).Magnitude
										if d <= bG then
											local bJ = not a6.KillAuraSafeSwing
												or bx.hasState(bH, "Stun")
												or bx.hasState(bH, "GuardBrokenTag")
												or bx.hasState(bH, "ParryEndLag")
											if bJ then
												bG = d
												bF = bH
											end
										end
									end
								end
							end
							if bF then
								by.lastAuraAt = bC
								bs.PerformM1Swing(bF)
								if a6.AutoWeaponCrit then
									bs.PerformWeaponCritical(bF)
								end
								if a6.AutoSkills then
									bs.UseNextAvailableSkill(bF)
								end
								if a6.InstaKill then
									local hp, bH = bx.getEntityHealth(bF)
									if bH > 0 and ((hp / bH) * 100) <= (_tn(a6.InstaKillThreshold) or 25) then
										local bI = bF:FindFirstChild("HumanoidRootPart") or bF.PrimaryPart
										if bx.isNetworkOwner(bI) then
											bF:SetAttribute("ZeroInstaKill", bC)
											local bJ = bF:FindFirstChildOfClass("Humanoid")
											if bJ then
												_pc(function()
													bJ.Health = 0
												end)
											end
										end
									end
								end
							end
						end
						function bs.StepMobMagnet()
							local bz = a6.BringMobs
							local bA = a6.FreezeMobs
							if not bz and not bA then
								if next(by.frozenParts) ~= nil then
									for bB, bC in _pr(by.frozenParts) do
										if bB and bB.Parent then
											_pc(function()
												bB.Anchored = bC.anchored
											end)
										end
										by.frozenParts[bB] = nil
									end
								end
								return
							end
							local bB = bx.getCharacter()
							local bC = bB and bB:FindFirstChild("HumanoidRootPart")
							if not bB or not bC then
								return
							end
							local bD = os.clock()
							if (bD - by.lastMagnetAt) < 0.08 then
								return
							end
							by.lastMagnetAt = bD
							local bE = _tn(a6.MobsRange) or 55
							local bF = _tn(a6.MobsDistance) or 6
							local bG = _tn(a6.MobsHeight) or 0
							local bH = bC.CFrame * _cf(0, bG, -bF)
							for _, bI in _ip(a8.collectLiveMobs()) do
								local bJ, bK = bx.getRootAndHumanoid(bI)
								if bJ and bK and bK.Health > 0 then
									local d = (bJ.Position - bC.Position).Magnitude
									if d <= bE and bx.isNetworkOwner(bJ) then
										if bz and not bt.IsBossEntity(bI) then
											bx.zeroVelocity(bJ)
											bJ.CFrame = _CF.lookAt(bH.Position, bC.Position)
										end
										if bA then
											if not by.frozenParts[bJ] then
												by.frozenParts[bJ] = { anchored = bJ.Anchored }
											end
											bJ.Anchored = _T
										elseif by.frozenParts[bJ] then
											bJ.Anchored = by.frozenParts[bJ].anchored
											by.frozenParts[bJ] = nil
										end
									end
								end
							end
						end
						_tin(S.StepHooks, {
							name = "Combat_KillAura",
							fn = function()
								bs.StepKillAura()
							end,
						})
						_tin(S.StepHooks, {
							name = "MobFarm_MobMagnet",
							fn = function()
								bs.StepMobMagnet()
							end,
						})
						_tin(S.UnloadHooks, function()
							for bz, bA in _pr(by.frozenParts) do
								if bz and bz.Parent then
									_pc(function()
										bz.Anchored = bA.anchored
									end)
								end
							end
							table.clear(by.frozenParts)
						end)
						bs.AuraState = by
					end
					do
						local bx = bt.Env
						local by = {
							state = "Idle",
							target = nil,
							healingSky = _F,
							hidingUnder = _F,
							lastBossSeenAt = os.clock(),
							lastBossKilledAt = 0,
							lastStreamAt = 0,
							lastAttackAt = 0,
							lastGripAt = 0,
							lastMashAlertAt = 0,
							resortUsedAt = 0,
						}
						function bt.IsMobTargetingOtherPlayer(bz)
							if not bz or not bz.Parent then
								return _F
							end
							local bA = bx.getCharacter()
							local bB = bz:FindFirstChild("AggroTarget") or bz:FindFirstChild("Target")
							if bB and bB:IsA("ObjectValue") and bB.Value then
								if bB.Value ~= bA and bd:GetPlayerFromCharacter(bB.Value) ~= nil then
									return _T
								end
							end
							local bC = bz:FindFirstChild("NPCDamageContribution")
							if bC and #bC:GetChildren() > 0 then
								if not (bm and bC:FindFirstChild(bm.Name)) then
									return _T
								end
							end
							return _F
						end
						function bt.SelectBestTarget(bz)
							local bA = bx.getCharacter() and bx.getCharacter():FindFirstChild("HumanoidRootPart")
							if not bA then
								return nil
							end
							local bB = _ts(a6.MobOrder or "Nearest")
							local bC, bD = nil, math.huge
							if bB == "Highest Health" then
								bD = -math.huge
							end
							for _, bE in _ip(a8.collectLiveMobs()) do
								local bF, bG = bx.getRootAndHumanoid(bE)
								if bF and bG and bG.Health > 0 then
									local bH = bt.IsBossEntity(bE)
									local bI = bz and bH or (not bz and not bH)
									if bI then
										local bJ = _T
										if bz then
											if type(a6.BossPicks) == "table" and next(a6.BossPicks) ~= nil then
												bJ = _F
												local bK = bE.Name:lower()
												for k, on in _pr(a6.BossPicks) do
													if on and bK:find(k:lower(), 1, _T) then
														bJ = _T
														break
													end
												end
											end
										else
											if type(a6.MobPicks) == "table" and next(a6.MobPicks) ~= nil then
												bJ = _F
												local bK = bE.Name:lower()
												for k, on in _pr(a6.MobPicks) do
													if on and bK:find(k:lower(), 1, _T) then
														bJ = _T
														break
													end
												end
											end
											if bJ and not bt.IsMobRankAllowed(bE) then
												bJ = _F
											end
											if bJ and not bt.IsMobDropSelected(bE) then
												bJ = _F
											end
											if bJ and a6.MobSkipTaken and bt.IsMobTargetingOtherPlayer(bE) then
												bJ = _F
											end
										end
										if bJ then
											local bK = (bF.Position - bA.Position).Magnitude
											if bz or bB == "Nearest" then
												if bK < bD then
													bD = bK
													bC = bE
												end
											elseif bB == "Lowest Health" then
												if bG.Health < bD then
													bD = bG.Health
													bC = bE
												end
											elseif bB == "Highest Health" then
												if bG.Health > bD then
													bD = bG.Health
													bC = bE
												end
											elseif bB == "Hunting Record" then
												local sc = bt.ScoreMobByHuntingRecord(bE, bK)
												if sc < bD then
													bD = sc
													bC = bE
												end
											end
										end
									end
								end
							end
							return bC
						end
						function bt.ComputeFarmCFrame(bz, bA, bB)
							local bC = bA and _ts(a6.BossFarmMode or "Behind")
								or _ts(a6.MobFarmMode or a6.FarmPosition or "Behind")
							local bD = bA and (_tn(a6.BossDist) or 4.0) or (_tn(a6.MobDist) or _tn(a6.FarmDist) or 3.5)
							local ox = bA and (_tn(a6.BossOffX) or 0) or (_tn(a6.MobOffX) or 0)
							local oy = bA and (_tn(a6.BossOffY) or 0) or (_tn(a6.MobOffY) or 0)
							local oz = bA and (_tn(a6.BossOffZ) or 0) or (_tn(a6.MobOffZ) or 0)
							if
								bB
								and (
									bx.hasState(bB, "UnparryableCharging")
									or bB:GetAttribute("UnparryableCharging") == _T
								)
							then
								bD += 6.5
							end
							local bE = bz.Position
							local bF
							if bC == "Above" then
								bF = _CF.lookAt(bE + _vn(ox, bD + 3 + oy, oz), bE)
							elseif bC == "Below" then
								bF = _CF.lookAt(bE + _vn(ox, -(bD + 3) + oy, oz), bE)
							elseif bC == "In Front" then
								bF = _CF.lookAt((bz.CFrame * _cf(ox, oy, -bD + oz)).Position, bE)
							else
								bF = _CF.lookAt((bz.CFrame * _cf(ox, oy, bD + oz)).Position, bE)
							end
							return bF
						end
						function bt.MoveToFarmCF(bz)
							local bA, bB = bx.getRootAndHumanoid()
							if not bA or not bB then
								return _F
							end
							local bC = (bA.Position - bz.Position).Magnitude
							if bC <= 18 then
								bx.zeroVelocity(bA)
								bA.CFrame = bz
								return _T
							end
							if a6.FarmWalk and bC <= 85 then
								bB:MoveTo(bz.Position)
								local bD = _mc(bC / 140, 0.08, 1.2)
								local tw = bh:Create(bA, _tw(bD, Enum.EasingStyle.Linear), { CFrame = bz })
								tw:Play()
								tw.Completed:Wait()
								return _T
							end
							return a8.teleportTo(bz)
						end
						function bt.TryGripOrStompNearby()
							if not a6.AutoGrip and not a6.AutoStomp then
								return _F
							end
							local bz = os.clock()
							if (bz - by.lastGripAt) < 0.7 then
								return _F
							end
							local bA = bx.getCharacter()
							local bB = bA and bA:FindFirstChild("HumanoidRootPart")
							if not bA or not bB then
								return _F
							end
							local bC = {}
							for _, m in _ip(a8.collectLiveMobs()) do
								_tin(bC, m)
							end
							for _, p in _ip(bd:GetPlayers()) do
								if p ~= bm and p.Character and bs.IsEnemyPlayer(p.Character) then
									_tin(bC, p.Character)
								end
							end
							for _, t in _ip(bC) do
								if bx.hasState(t, "Knocked") or bx.hasState(t, "Ragdoll") then
									if not bx.hasState(t, "GettingGripped") then
										local bD = t:FindFirstChild("HumanoidRootPart") or t.PrimaryPart
										if bD and (bD.Position - bB.Position).Magnitude <= 14 then
											by.lastGripAt = bz
											bt.ActiveGripping = _T
											bt.MoveToFarmCF(_CF.lookAt(bD.Position + _vn(0, 0, 2.5), bD.Position))
											if a6.AutoGrip then
												a8.pressKey(Enum.KeyCode.B, 0.05)
												bx.sendRemoteThrottled("Grip", 0.5, t)
											end
											if a6.AutoStomp then
												a8.pressKey(Enum.KeyCode.E, 0.05)
												bx.sendRemoteThrottled("Stomp", 0.5, t)
											end
											bt.ActiveGripping = _F
											return _T
										end
									end
								end
							end
							return _F
						end
						function bt.StepWaitUnderground(bz)
							local bA = bx.getCharacter() and bx.getCharacter():FindFirstChild("HumanoidRootPart")
							if not bA then
								return
							end
							local bB = _tn(a6.WaitDepth) or _tn(a6.WaitUnderDepth) or 10
							if not by.hidingUnder or not by.underSurfacePos then
								local bC = bz or bA.Position
								by.underSurfacePos = bx.groundNear(bC)
								by.hidingUnder = _T
							end
							local bC = by.underSurfacePos - _vn(0, bB, 0)
							bx.zeroVelocity(bA)
							bA.CFrame = _cf(bC)
						end
						function bt.ExecuteFarmEngagement(bz, bA)
							if not bz or not bz.Parent then
								return
							end
							local bB, bC = bx.getRootAndHumanoid(bz)
							local bD, bE = bx.getRootAndHumanoid()
							if not bB or not bC or not bD or not bE or bC.Health <= 0 or bE.Health <= 0 then
								return
							end
							local bF = bE.MaxHealth > 0 and ((bE.Health / bE.MaxHealth) * 100) or 100
							local bG = bA and a6.BossHeal or a6.MobHeal or a6.WaitUnder
							local bH = bA and (_tn(a6.BossBelow) or 40) or (_tn(a6.MobBelow) or 35)
							local bI = bA and (_tn(a6.BossTo) or 85) or (_tn(a6.MobTo) or 80)
							if bG then
								if bF <= bH then
									by.healingSky = _T
								elseif by.healingSky and bF >= bI then
									by.healingSky = _F
								end
								if by.healingSky then
									local bJ = _cf(bB.Position + _vn(0, 42, 0))
									bx.zeroVelocity(bD)
									bD.CFrame = bJ
									a8.setStatus(_sf("Healing in sky (%.0f%% -> %d%%)", bF, bI))
									return
								end
							end
							bt.ActiveTarget = bz
							by.target = bz
							by.hidingUnder = _F
							by.underSurfacePos = nil
							by.state = bA and "BossCombat" or "MobCombat"
							local bJ = bt.ComputeFarmCFrame(bB, bA, bz)
							bt.MoveToFarmCF(bJ)
							local bK = os.clock()
							if (bK - by.lastAttackAt) >= 0.14 then
								by.lastAttackAt = bK
								bs.PerformM1Swing(bz)
								if a6.AutoWeaponCrit then
									bs.PerformWeaponCritical(bz)
								end
								if a6.AutoSkills then
									bs.UseNextAvailableSkill(bz)
								end
								if
									a6.InstaKill
									and bC.MaxHealth > 0
									and ((bC.Health / bC.MaxHealth) * 100) <= (_tn(a6.InstaKillThreshold) or 25)
								then
									if bx.isNetworkOwner(bB) then
										bz:SetAttribute("ZeroInstaKill", bK)
										_pc(function()
											bC.Health = 0
										end)
									end
								end
							end
							if bC.Health <= 0 and bA then
								by.lastBossKilledAt = bK
							end
						end
						function bt.StepDetentionAndRetreat()
							local bz, bA = bx.getRootAndHumanoid()
							if not bz or not bA or bA.Health <= 0 then
								return
							end
							local bB = bA.MaxHealth > 0 and ((bA.Health / bA.MaxHealth) * 100) or 100
							local bC = bx.isInDetention()
							if bC and a6.AutoEscapeDetention and not a6.FightMash and bB <= 25 then
								bx.sendRemoteThrottled("ChatCommand", 2.0, "/return")
							end
							if bC and (a6.UseFinalResort or a6.MarkResortLow) and bB <= 30 then
								if (os.clock() - by.resortUsedAt) > 15 then
									by.resortUsedAt = os.clock()
									bx.sendRemoteThrottled("RequestModule", 2.0, "Misc", "FinalResort", _T)
								end
							end
							if a6.AutoRetreat and a6.RetreatPos and bB <= (_tn(a6.RetreatAtHp) or 25) then
								bt.MoveToFarmCF(a6.RetreatPos)
								a8.setStatus("Retreating (low HP)")
							end
						end
						_tin(S.StepHooks, {
							name = "MobFarm_DetentionRetreatStep",
							fn = function()
								bt.StepDetentionAndRetreat()
								bt.TryGripOrStompNearby()
							end,
						})
						_tin(S.StepHooks, {
							name = "MobFarm_BossStreamStep",
							fn = function()
								if not a6.BossFarm then
									return
								end
								local bz = os.clock()
								if (bz - by.lastStreamAt) > 28 then
									by.lastStreamAt = bz
									if bm and type(bm.RequestStreamAroundAsync) == "function" then
										for _, bA in _ip(bt.GetBossSpawnSpots()) do
											_tks(pcall, bm.RequestStreamAroundAsync, bm, bA, 3)
										end
									end
								end
							end,
						})
						bt.FarmFSM = by
					end
					do
						local bx = bt.Env
						local by = {
							log = {},
							breakUntil = 0,
							startedAt = os.clock(),
							paused = _F,
							why = "running",
							hunted = _F,
							statusLabel = nil,
						}
						function bt.RecordPaceGain(bz, bA)
							local n = _tn(bA) or 0
							if n <= 0 then
								return
							end
							_tin(by.log, { t = os.clock(), k = bz, n = n })
						end
						function bt.GetHourlyGain(bz)
							local bA = os.clock() - 3600
							while #by.log > 0 and by.log[1].t < bA do
								_trm(by.log, 1)
							end
							local bB = 0
							for _, bC in _ip(by.log) do
								if bC.k == bz then
									bB += bC.n
								end
							end
							return bB
						end
						function bt.TakeBreakNow()
							local bz = _tn(a6.PaceBreakFor) or _tn(a6.BreakDurationMinutes) or 5
							by.breakUntil = os.clock() + (bz * 60)
							by.startedAt = by.breakUntil
							by.paused = _T
							by.why = _sf("On a break (%dm)", bz)
							a8.setStatus(by.why)
						end
						function bt.EndBreakNow()
							by.breakUntil = 0
							by.startedAt = os.clock()
							by.paused = _F
							by.why = "running"
							a8.setStatus("Farms carry on now")
						end
						function bt.CanPaceRun()
							local bz = os.clock()
							if by.breakUntil > bz then
								local bA = math.ceil(by.breakUntil - bz)
								by.paused = _T
								by.why = _sf("On a break (%ds left)", bA)
								return _F, by.why
							end
							by.paused = _F
							local bA = _tn(a6.PaceBreakEvery) or _tn(a6.BreakEveryMinutes) or 0
							if a6.PaceOn and bA > 0 and (bz - by.startedAt) >= (bA * 60) then
								bt.TakeBreakNow()
								return _F, by.why
							end
							if a6.PaceOn then
								if (_tn(a6.PaceCoins) or 0) > 0 and bt.GetHourlyGain("coins") >= a6.PaceCoins then
									by.why = "Silver/hr limit reached"
									return _F, by.why
								end
								if (_tn(a6.PaceItems) or 0) > 0 and bt.GetHourlyGain("items") >= a6.PaceItems then
									by.why = "Items/hr limit reached"
									return _F, by.why
								end
							end
							if a6.PriorityPauseHunted and bx.hasState(bx.getCharacter(), "Hunted") then
								by.why = "Paused while hunted"
								return _F, by.why
							end
							by.why = "running"
							return _T, by.why
						end
						function bt.PriorityHoldsWork()
							if not a6.PriorityEnabled then
								return _F
							end
							local bz = type(a6.PriorityOrder) == "table" and a6.PriorityOrder or {}
							for _, bA in _ip(bz) do
								if bA == "Boss Farm" and bt.SelectBestTarget(_T) ~= nil then
									return _T
								elseif bA == "Mob Farm" and bt.SelectBestTarget(_F) ~= nil then
									return _T
								elseif
									bA == "Relic Event"
									and (
										workspace:GetAttribute("ActivePvPEvent")
										or (bm and bm:GetAttribute("ActivePvPEvent"))
									)
								then
									return _T
								end
							end
							return _F
						end
						function bt.StepPriorityQueue()
							if not a6.PriorityEnabled then
								return
							end
							local ok, bz = bt.CanPaceRun()
							if not ok then
								a8.setStatus(bz)
								if a6.WaitUnder then
									bt.StepWaitUnderground()
								end
								return
							end
							if bx.isInDetention() and a6.FightMash then
								local bA = bt.SelectBestTarget(_T)
								if bA and bA.Name:lower():find("mash", 1, _T) then
									bt.ExecuteFarmEngagement(bA, _T)
									return
								end
							end
							local bA = type(a6.PriorityOrder) == "table" and a6.PriorityOrder or {}
							for _, bB in _ip(bA) do
								if bB == "Boss Farm" then
									local bC = bt.SelectBestTarget(_T)
									if bC then
										bt.ExecuteFarmEngagement(bC, _T)
										return
									end
								elseif bB == "Magic Mark Farm" then
									local bC = { "Monarch of Frost", "Treant", "Mushroom King", "Exalted Justice" }
									for _, bD in _ip(bC) do
										local bE = a8.selectNearestMob({ [bD] = _T }, _F)
										if bE then
											bt.ExecuteFarmEngagement(bE, bt.IsBossEntity(bE))
											return
										end
									end
								elseif bB == "Mob Farm" then
									local bC = bt.SelectBestTarget(_F)
									if bC then
										bt.ExecuteFarmEngagement(bC, _F)
										return
									end
								end
							end
							bt.ActiveTarget = nil
							if a6.WaitUnder then
								bt.StepWaitUnderground()
							end
						end
						_tin(S.StepHooks, {
							name = "MobFarmPriorityQueueStep",
							fn = function()
								if a6.PriorityEnabled then
									bt.StepPriorityQueue()
								elseif a6.MobFarm and not a6.BossFarm then
									local ok, bz = bt.CanPaceRun()
									if ok then
										local m = bt.SelectBestTarget(_F)
										if m then
											bt.ExecuteFarmEngagement(m, _F)
										elseif a6.WaitUnder then
											bt.StepWaitUnderground()
										end
									else
										a8.setStatus(bz)
									end
								elseif a6.BossFarm then
									local ok, bz = bt.CanPaceRun()
									if ok then
										local b = bt.SelectBestTarget(_T)
										if b then
											bt.ExecuteFarmEngagement(b, _T)
										elseif a6.WaitUnder then
											bt.StepWaitUnderground()
										end
									else
										a8.setStatus(bz)
									end
								else
									bt.ActiveTarget = nil
									bt.FarmFSM.hidingUnder = _F
									bt.FarmFSM.underSurfacePos = nil
								end
							end,
						})
						bt.Pace = by
					end
					do
						local bx = a5 and a5.FarmMobs
						local by = a5 and a5.FarmPriority
						local bz = a5 and a5.Combat
						if bx then
							local bA = bx:AddGroupbox("Mob Control & Targeting", "crosshair")
							if bu("MobOrder") then
								bA:AddDropdown("MobOrder", {
									Text = "Go For",
									Description = "Hunting Record targets the mob nearest its next Gold milestone",
									Values = { "Nearest", "Lowest Health", "Highest Health", "Hunting Record" },
									Default = "Nearest",
									Callback = function(v)
										a6.MobOrder = _ts(v or "Nearest")
									end,
								})
							end
							if bu("MobRanks") then
								bA:AddDropdown("MobRanks", {
									Text = "Target Ranks",
									Description = "Filter mobs by Glossary rank (leave empty for any)",
									Values = { "E", "D", "C", "B", "A", "S" },
									Multi = _T,
									Default = {},
									Callback = function(v)
										a6.MobRanks = type(v) == "table" and v or {}
									end,
								})
							end
							if bu("MobItems") then
								bA:AddDropdown("MobItems", {
									Text = "Farm For Drops",
									Description = "Targets mobs & bosses that drop selected items",
									Values = bt.DROP_LIST,
									Multi = _T,
									Default = {},
									Callback = function(v)
										a6.MobItems = type(v) == "table" and v or {}
									end,
								})
							end
							if bu("MobSkipTaken") then
								bA:AddToggle("MobSkipTaken", {
									Text = "Skip Others' Mobs",
									Description = "Leaves mobs that are chasing another player",
									Default = _T,
									Callback = function(v)
										a6.MobSkipTaken = v == _T
									end,
								})
							end
							if bu("FarmWalk") then
								bA:AddToggle("FarmWalk", {
									Text = "Walk Like A Player",
									Description = "Smoothly walks/glides to nearby mobs instead of snapping",
									Default = _T,
									Callback = function(v)
										a6.FarmWalk = v == _T
									end,
								})
							end
							if bu("WaitDepth") then
								bA:AddSlider("WaitDepth", {
									Text = "Underground Wait Depth",
									Default = 10,
									Min = 4,
									Max = 40,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										a6.WaitDepth = _tn(v) or 10
										a6.WaitUnderDepth = a6.WaitDepth
									end,
								})
							end
							if bu("AutoGrip") then
								bA:AddToggle("AutoGrip", {
									Text = "Auto Grip Knocked",
									Default = _F,
									Callback = function(v)
										a6.AutoGrip = v == _T
									end,
								})
							end
							if bu("AutoStomp") then
								bA:AddToggle("AutoStomp", {
									Text = "Auto Stomp Knocked",
									Default = _F,
									Callback = function(v)
										a6.AutoStomp = v == _T
									end,
								})
							end
							bA:AddDivider()
							if bu("KillAuraEnabled") then
								bA:AddToggle("KillAuraEnabled", {
									Text = "Kill Aura",
									Description = "Swings at hostile mobs within aura range",
									Default = _F,
									Callback = function(v)
										a6.KillAuraEnabled = v == _T
									end,
								})
							end
							if bu("KillAuraRange") then
								bA:AddSlider("KillAuraRange", {
									Text = "Kill Aura Range",
									Default = 16,
									Min = 6,
									Max = 35,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										a6.KillAuraRange = _tn(v) or 16
									end,
								})
							end
							if bu("BringMobs") then
								bA:AddToggle("BringMobs", {
									Text = "Mob Magnet",
									Description = "Pulls nearby owned mobs in front of you",
									Default = _F,
									Callback = function(v)
										a6.BringMobs = v == _T
									end,
								})
							end
							if bu("FreezeMobs") then
								bA:AddToggle("FreezeMobs", {
									Text = "Freeze Mobs",
									Description = "Anchors nearby mobs in place",
									Default = _F,
									Callback = function(v)
										a6.FreezeMobs = v == _T
									end,
								})
							end
							if bu("MobsRange") then
								bA:AddSlider("MobsRange", {
									Text = "Magnet Pull Radius",
									Default = 55,
									Min = 15,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										a6.MobsRange = _tn(v) or 55
									end,
								})
							end
							if bu("MobsDistance") then
								bA:AddSlider("MobsDistance", {
									Text = "Magnet Offset Distance",
									Default = 6,
									Min = 2,
									Max = 20,
									Decimals = 1,
									Callback = function(v)
										a6.MobsDistance = _tn(v) or 6
									end,
								})
							end
							local bB = bx:AddGroupbox("Potions & Skill Cycling", "flask-conical")
							if bu("SkillPicks") then
								bB:AddDropdown("SkillPicks", {
									Text = "Active Skill Keys",
									Description = "Hotbar & skill categories to cycle in combat",
									Values = { "Z", "X", "C", "V", "G", "WeaponSkill", "BasicSkill", "RaceSkill" },
									Multi = _T,
									Default = { Z = _T, X = _T, C = _T },
									Callback = function(v)
										a6.SkillPicks = type(v) == "table" and v or { Z = _T, X = _T, C = _T }
									end,
								})
							end
							if bu("SkillCycleInterval") then
								bB:AddSlider("SkillCycleInterval", {
									Text = "Skill Cycle Delay (s)",
									Default = 0.35,
									Min = 0.15,
									Max = 2.0,
									Decimals = 2,
									Suffix = " s",
									Callback = function(v)
										a6.SkillCycleInterval = _tn(v) or 0.35
									end,
								})
							end
							if bu("AutoStaminaPotion") then
								bB:AddToggle("AutoStaminaPotion", {
									Text = "Auto Stamina Potion",
									Default = _F,
									Callback = function(v)
										a6.AutoStaminaPotion = v == _T
									end,
								})
							end
							if bu("StaminaPotionPct") then
								bB:AddSlider("StaminaPotionPct", {
									Text = "Stamina Under %",
									Default = 30,
									Min = 10,
									Max = 85,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										a6.StaminaPotionPct = _tn(v) or 30
									end,
								})
							end
							if bu("AutoBuffPotions") then
								bB:AddToggle("AutoBuffPotions", {
									Text = "Auto Surge / Element Potions",
									Default = _F,
									Callback = function(v)
										a6.AutoBuffPotions = v == _T
									end,
								})
							end
							if bu("AutoMagicChant") then
								bB:AddToggle("AutoMagicChant", {
									Text = "Auto Ancient Chant",
									Default = _F,
									Callback = function(v)
										a6.AutoMagicChant = v == _T
									end,
								})
							end
						end
						if by then
							local bA = by:AddGroupbox("Safe Farming & Breaks", "shield-check")
							bt.Pace.statusLabel = bA:AddLabel("Farms: running")
							if bu("PaceOn") then
								bA:AddToggle("PaceOn", {
									Text = "Safe Farming Limits",
									Description = "Enforces hourly caps and periodic breaks",
									Default = _F,
									Callback = function(v)
										a6.PaceOn = v == _T
									end,
								})
							end
							if bu("PaceCoins") then
								bA:AddSlider("PaceCoins", {
									Text = "Silver An Hour Cap",
									Default = 60000,
									Min = 0,
									Max = 200000,
									Decimals = 0,
									Callback = function(v)
										a6.PaceCoins = _tn(v) or 0
									end,
								})
							end
							if bu("PaceItems") then
								bA:AddSlider("PaceItems", {
									Text = "Items An Hour Cap",
									Default = 120,
									Min = 0,
									Max = 500,
									Decimals = 0,
									Callback = function(v)
										a6.PaceItems = _tn(v) or 0
									end,
								})
							end
							if bu("PriorityPauseHunted") then
								bA:AddToggle("PriorityPauseHunted", {
									Text = "Pause Farms While Hunted",
									Default = _T,
									Callback = function(v)
										a6.PriorityPauseHunted = v == _T
									end,
								})
							end
							bA:AddButton({
								Text = "Take A Break Now",
								Callback = function()
									bt.TakeBreakNow()
								end,
							})
							bA:AddButton({
								Text = "End The Break",
								Callback = function()
									bt.EndBreakNow()
								end,
							})
						end
						if bz then
							local bA = bz:AddGroupbox("Advanced Auto Parry & Dodge", "shield-alert")
							bs.ParryState.statusLabel = bA:AddLabel("Parry: 0 parried (0 perfect), 0 whiffed, 0 dodged")
							if bu("ParryOffset") then
								bA:AddSlider("ParryOffset", {
									Text = "Timing Offset Fine (ms)",
									Default = 0,
									Min = -150,
									Max = 150,
									Decimals = 0,
									Suffix = " ms",
									Callback = function(v)
										a6.ParryOffset = _tn(v) or 0
									end,
								})
							end
							if bu("ParryEarly") then
								bA:AddSlider("ParryEarly", {
									Text = "Early Window (ms)",
									Default = 40,
									Min = 0,
									Max = 200,
									Decimals = 0,
									Suffix = " ms",
									Callback = function(v)
										a6.ParryEarly = _tn(v) or 40
									end,
								})
							end
							if bu("ParryPadding") then
								bA:AddSlider("ParryPadding", {
									Text = "Hitbox Padding",
									Default = 2,
									Min = 0,
									Max = 10,
									Decimals = 1,
									Suffix = " studs",
									Callback = function(v)
										a6.ParryPadding = _tn(v) or 2
									end,
								})
							end
							if bu("ParryPunishWith") then
								bA:AddDropdown("ParryPunishWith", {
									Text = "Punish With",
									Values = { "M1", "Critical", "Skill", "Combo" },
									Default = "M1",
									Callback = function(v)
										a6.ParryPunishWith = _ts(v or "M1")
									end,
								})
							end
							if bu("ParryAvoidBreak") then
								bA:AddToggle("ParryAvoidBreak", {
									Text = "Avoid Guard Breaks",
									Description = "Dashes instead of blocking when posture is near max",
									Default = _T,
									Callback = function(v)
										a6.ParryAvoidBreak = v == _T
									end,
								})
							end
							if bu("ParryDodgeCd") then
								bA:AddToggle("ParryDodgeCd", {
									Text = "Dodge If Parry On CD",
									Default = _T,
									Callback = function(v)
										a6.ParryDodgeCd = v == _T
									end,
								})
							end
							if bu("ParryCheckFacing") then
								bA:AddToggle("ParryCheckFacing", {
									Text = "Skip Unfacing Attackers",
									Default = _T,
									Callback = function(v)
										a6.ParryCheckFacing = v == _T
									end,
								})
							end
							if bu("ParryPauseForM1") then
								bA:AddToggle("ParryPauseForM1", {
									Text = "Pause Parrying For M1",
									Default = _T,
									Callback = function(v)
										a6.ParryPauseForM1 = v == _T
									end,
								})
							end
							if bu("ParryEquipped") then
								bA:AddToggle("ParryEquipped", {
									Text = "Only With Weapon Out",
									Default = _T,
									Callback = function(v)
										a6.ParryEquipped = v == _T
									end,
								})
							end
							if bu("ParryTpBack") then
								bA:AddToggle("ParryTpBack", {
									Text = "TP Back On Unparryables",
									Default = _F,
									Callback = function(v)
										a6.ParryTpBack = v == _T
									end,
								})
							end
							if bu("ParryAutoLearn") then
								bA:AddToggle("ParryAutoLearn", {
									Text = "Auto-Learn Unknown Anims",
									Default = _T,
									Callback = function(v)
										a6.ParryAutoLearn = v == _T
									end,
								})
							end
							if bu("ParryVisual") then
								bA:AddToggle("ParryVisual", {
									Text = "Hitbox Visualization",
									Default = _F,
									Callback = function(v)
										a6.ParryVisual = v == _T
									end,
								})
							end
							local bB = bz:AddGroupbox("Reach, No-Stun & Final Resort", "zap")
							if bu("UseFinalResort") then
								bB:AddToggle("UseFinalResort", {
									Text = "Use Final Resort If Losing",
									Default = _F,
									Callback = function(v)
										a6.UseFinalResort = v == _T
									end,
								})
							end
							if bu("ExtendedReach") then
								bB:AddToggle("ExtendedReach", {
									Text = "Extended Melee Reach",
									Default = _F,
									Callback = function(v)
										a6.ExtendedReach = v == _T
									end,
								})
							end
							if bu("ReachDistance") then
								bB:AddSlider("ReachDistance", {
									Text = "Reach Distance",
									Default = 12,
									Min = 6,
									Max = 25,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										a6.ReachDistance = _tn(v) or 12
									end,
								})
							end
							if bu("NoStun") then
								bB:AddToggle("NoStun", {
									Text = "No Stun / Anti Slow",
									Default = _F,
									Callback = function(v)
										a6.NoStun = v == _T
									end,
								})
							end
							if bu("AnimSpeed") then
								bB:AddSlider("AnimSpeed", {
									Text = "Animation Speed",
									Default = 1.0,
									Min = 0.5,
									Max = 3.0,
									Decimals = 2,
									Suffix = "x",
									Callback = function(v)
										a6.AnimSpeed = _tn(v) or 1.0
									end,
								})
							end
						end
						local bA = 0
						_tin(S.StepHooks, {
							name = "Combat_LabelSyncStep",
							fn = function()
								local bB = os.clock()
								if (bB - bA) < 0.75 then
									return
								end
								bA = bB
								if
									bs.ParryState
									and bs.ParryState.statusLabel
									and bs.ParryState.statusLabel.SetText
								then
									bs.ParryState.statusLabel:SetText("Parry: " .. bs.FormatParryStats())
								end
								if bt.Pace and bt.Pace.statusLabel and bt.Pace.statusLabel.SetText then
									bt.Pace.statusLabel:SetText("Farms: " .. _ts(bt.Pace.why or "running"))
								end
							end,
						})
					end
				end
			end)()
			if type(a0) == "function" then
				a0(aZ)
			end
		end
		do
			local a0 = (function()
				return function(a3)
					local a4 = a3.Players or game:GetService("Players")
					local a5 = a3.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a6 = a3.RunService or game:GetService("RunService")
					local a7 = a3.TweenService or game:GetService("TweenService")
					local a8 = a3.HttpService or game:GetService("HttpService")
					local a9 = game:GetService("Workspace")
					local a_ = a3.LocalPlayer or a4.LocalPlayer
					local ba = a3.Library
					local bc = a3.Tabs or {}
					local S = a3.S or {}
					local bd = a3.State or {}
					local be = a3.Helpers or {}
					local bf = a3.SavedOriginals or {}
					local bh = a3.safeCall or be.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local bi = a3.getFlag
						or function(bj, bk)
							if bd[bj] ~= nil then
								return bd[bj]
							end
							if ba and ba.Options and ba.Options[bj] ~= nil then
								local bl = ba.Options[bj]
								if type(bl) == "table" and bl.Value ~= nil then
									return bl.Value
								end
							end
							return bk
						end
					local bj = a3.KNOWN_ORES or { "Copper Ore", "Iron Ore", "Gold Ore", "Manarite Ore", "Coal" }
					local bk = a3.KNOWN_PLANTS
						or { "Turnip Root", "Frost Berry", "Cactus", "Oversized Fungus", "Solar Pollen" }
					local bl = a3.CHEST_TIERS or { "Common", "Rare", "Epic", "Legendary", "Treant Chest" }
					local bm = a3.NPC_LIST or {}
					local bn = a3.EXPEDITION_LIST or { "Forest", "Desert", "Tundra" }
					local bo = a3.GatheringExt or {}
					a3.GatheringExt = bo
					local bq = a3.QuestsExt or {}
					a3.QuestsExt = bq
					local bs = {
						Active = _T,
						BusyOwner = nil,
						BusySince = 0,
						ActionCooldowns = {},
						ActionFailCounts = {},
						VisitedSpots = {},
						BlacklistedNodes = {},
						BlacklistedRadius = 18,
						DiscoveredOreSpots = {},
						DiscoveredPlantSpots = {},
						LootHistory = {},
						WebhookQueue = { queue = {}, firstAt = nil },
						OreCooldowns = {},
						PlantCooldowns = {},
						ChestIgnoreMap = {},
						ChestCooldowns = {},
						ChestCache = { list = {}, at = 0 },
						Expedition = {
							run = nil,
							joinedRun = nil,
							endsAt = nil,
							asked = nil,
							event = nil,
							activeRoom = nil,
							busy = {},
							cfxHooked = _F,
							cfxConn = nil,
							completedCount = 0,
							failedCount = 0,
						},
						Forge = { forgedCount = 0, lastAttemptAt = 0, active = _F },
						Quest = {
							status = "Idle",
							currentQuest = nil,
							currentStep = nil,
							doneCount = 0,
							guildDoneCount = 0,
							needMining = _F,
							needMission = _F,
							trackedAt = 0,
							lastSideQuest = nil,
							log = {},
							npcPosCache = {},
							guildReply = {},
						},
						Stats = {
							oresMined = 0,
							rareOresMined = 0,
							oresExchanged = 0,
							keysCrafted = 0,
							keysBought = 0,
							plantsGathered = 0,
							chestsLooted = 0,
							dropsCollected = 0,
							itemsDestroyed = 0,
							trinketSilver = 0,
							pouchStored = 0,
							injuriesCured = 0,
						},
						DestroyConfirmAt = 0,
						DestroyRunning = _F,
						Conns = {},
						Labels = {},
					}
					bo.State = bs
					bq.State = bs
					local bt = {}
					do
						local bu = { Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythic = 6 }
						local bw = {
							Common = 9807270,
							Uncommon = 3066993,
							Rare = 3447003,
							Epic = 10181046,
							Legendary = 15844367,
							Mythic = 15158332,
						}
						local bx = {
							["Rank E"] = 1,
							["Rank D"] = 2,
							["Rank C"] = 3,
							["Rank B"] = 4,
							["Rank A"] = 5,
							["Rank S"] = 6,
							["Rank SS"] = 7,
						}
						local by = {
							["Key"] = { category = "Materials", rarity = "Common", storable = _T },
							["Withered Key"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Desert Key"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Frost Key"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Inferno Key"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Jail Key"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Guild Key"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Copper Ore"] = { category = "Materials", rarity = "Common", storable = _T },
							["Iron Ore"] = { category = "Materials", rarity = "Common", storable = _T },
							["Gold Ore"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Coal"] = { category = "Materials", rarity = "Common", storable = _T },
							["Manarite Ore"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Ruby Ore"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Emerald Ore"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Diamond Ore"] = { category = "Materials", rarity = "Legendary", storable = _T },
							["Obsidian"] = { category = "Materials", rarity = "Legendary", storable = _T },
							["Turnip Root"] = { category = "Materials", rarity = "Common", storable = _T },
							["Frost Berry"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Cactus"] = { category = "Materials", rarity = "Common", storable = _T },
							["Oversized Fungus"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Solar Pollen"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Scroll of Mastery"] = { category = "Usables", rarity = "Epic", storable = _T },
							["Scroll of Skill"] = { category = "Usables", rarity = "Rare", storable = _T },
							["Scroll of Earth"] = { category = "Usables", rarity = "Rare", storable = _T },
							["Scroll of Renown"] = { category = "Usables", rarity = "Epic", storable = _T },
							["Scroll of Warp"] = { category = "Usables", rarity = "Rare", storable = _T },
							["Scroll of Wisdom"] = { category = "Usables", rarity = "Epic", storable = _T },
							["Scroll Fragments"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Bandage"] = { category = "Usables", rarity = "Common", storable = _T },
							["Lesser Health Potion"] = { category = "Usables", rarity = "Common", storable = _T },
							["Health Potion"] = { category = "Usables", rarity = "Common", storable = _T },
							["Creampuff"] = { category = "Usables", rarity = "Common", storable = _T },
							["Poison Potion"] = { category = "Usables", rarity = "Rare", storable = _T },
							["Mycelium Essence"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Scorpion Carapace"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Horn Mouthpiece"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Harley Broom Schematic"] = { category = "Materials", rarity = "Legendary", storable = _T },
							["Atomic Core"] = { category = "Materials", rarity = "Legendary", storable = _T },
							["Ectoplasmic Core"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Pseudoscorpion's Core"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Frost Drake's Core"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Mushroom King's Core"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Minotaur's Core"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Golem's Core"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Valkyrie's Core"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Yeti's Core"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Goblin's Core"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Turnip's Core"] = { category = "Materials", rarity = "Common", storable = _T },
							["Water Slime's Core"] = { category = "Materials", rarity = "Common", storable = _T },
							["Cactus's Core"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Cobra's Core"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Sprute's Core"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Hornet's Core"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Geo's Core"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Mushooter's Core"] = { category = "Materials", rarity = "Common", storable = _T },
							["Ritual Demon's Core"] = { category = "Materials", rarity = "Epic", storable = _T },
							["Mushroom Greatclub"] = { category = "Weapons", rarity = "Epic", storable = _F },
							["Scorched Gauntlets"] = { category = "Weapons", rarity = "Legendary", storable = _F },
							["Bone Wand"] = { category = "Weapons", rarity = "Rare", storable = _F },
							["Forest Wand"] = { category = "Weapons", rarity = "Rare", storable = _F },
							["Fungus Blade"] = { category = "Weapons", rarity = "Epic", storable = _F },
							["Spear of the Forest"] = { category = "Weapons", rarity = "Epic", storable = _F },
							["Sporecap Shield"] = { category = "Armor", rarity = "Epic", storable = _F },
							["Sporeknuckles"] = { category = "Weapons", rarity = "Epic", storable = _F },
							["Spore Crown"] = { category = "Armor", rarity = "Legendary", storable = _F },
							["Broken Spear"] = { category = "Materials", rarity = "Common", storable = _T },
							["Golden Coin"] = { category = "Materials", rarity = "Rare", storable = _T },
							["Grimoire Page"] = { category = "Materials", rarity = "Epic", storable = _T },
						}
						bt.RARITY_ORDER = bu
						bt.RARITY_COLORS = bw
						bt.RANK_ORDER = bx
						bt.KNOWN_ITEM_METADATA = by
						function bt.trim(s)
							return (_ts(s or ""):gsub("^%s*(.-)%s*$", "%1"))
						end
						function bt.normalizeKey(s)
							return (_ts(s or ""):lower():gsub("[^%w]", ""))
						end
						function bt.notify(bz, bA, bB)
							if ba and type(ba.Notify) == "function" then
								bh(
									"Notify:" .. _ts(bz),
									ba.Notify,
									ba,
									{ Title = _ts(bz or "Mashle Academy"), Description = _ts(bA or ""), Time = _tn(bB)
										or 3 }
								)
							end
						end
						function bt.setStatus(bz)
							if type(be.setStatus) == "function" then
								be.setStatus(bz)
							elseif bf.StatusLabel and bf.StatusLabel.SetText then
								bf.StatusLabel:SetText("Status: " .. _ts(bz))
							end
						end
						function bt.getCharacter()
							if type(be.getCharacter) == "function" then
								return be.getCharacter()
							end
							return a_ and a_.Character
						end
						function bt.getRoot(bz)
							local bA = bz or bt.getCharacter()
							if not bA then
								return nil
							end
							return bA:FindFirstChild("HumanoidRootPart")
						end
						function bt.getHumanoid(bz)
							local bA = bz or bt.getCharacter()
							if not bA then
								return nil
							end
							return bA:FindFirstChildOfClass("Humanoid")
						end
						function bt.getSharedFolder()
							return a5:FindFirstChild("ReplicatedStorage_Shared")
						end
						function bt.getModuleFolder(bz)
							local bA = a5
							local shared = bt.getSharedFolder()
							for bB in string.gmatch(_ts(bz or ""), "[^%.]+") do
								local bC = bA and bA:FindFirstChild(bB)
								if not bC and bA == a5 and shared then
									bC = shared:FindFirstChild(bB)
								end
								bA = bC
							end
							return bA
						end
						function bt.getDataRoot()
							if type(be.getPlayerDataFolder) == "function" then
								return be.getPlayerDataFolder()
							end
							if not a_ then
								return nil
							end
							return a_:FindFirstChild("Data") or a_:FindFirstChild("PlayerData") or a_
						end
						function bt.getDataInst(bz)
							local bA = bt.getDataRoot()
							if not bA then
								return nil
							end
							local bB = bA
							for bC in string.gmatch(_ts(bz or ""), "[^%.]+") do
								if not bB then
									return nil
								end
								bB = bB:FindFirstChild(bC)
							end
							return bB
						end
						function bt.getDataVal(bz, bA)
							local bB = bt.getDataInst(bz)
							if bB and bB:IsA("ValueBase") then
								return bB.Value
							end
							if type(be.getDataValue) == "function" then
								return be.getDataValue(bz, bA)
							end
							local bC = bt.getDataRoot()
							if bC then
								local bD = bC:GetAttribute(bz)
								if bD ~= nil then
									return bD
								end
							end
							if a_ then
								local bD = a_:GetAttribute(bz)
								if bD ~= nil then
									return bD
								end
							end
							return bA
						end
						function bt.getValueChild(bz, bA, bB)
							if not bz then
								return bB
							end
							local bC = bz:FindFirstChild(bA)
							if bC and bC:IsA("ValueBase") then
								return bC.Value
							end
							local bD = bz:GetAttribute(bA)
							if bD ~= nil then
								return bD
							end
							return bB
						end
						function bt.getStat(bz)
							if bz == "Level" then
								return _tn(bt.getDataVal("Stats.Level", 0)) or 0
							elseif bz == "Silver" then
								return _tn(bt.getDataVal("Coins", 0)) or 0
							elseif bz == "Gold" then
								return _tn(bt.getDataVal("GoldCoins", 0)) or 0
							elseif bz == "Marks" then
								return _tn(bt.getDataVal("MagicMarks", 0)) or 0
							elseif bz == "Mastery" then
								return _tn(bt.getDataVal("MagicMastery", 0)) or 0
							elseif bz == "Rank" then
								return _ts(bt.getDataVal("Rank", bt.getDataVal("Stats.Rank", "Rank E")) or "Rank E")
							end
							return bt.getDataVal(bz, nil)
						end
						function bt.getCombatTag()
							local v = _tn(bt.getDataVal("CombatTag", 0))
							if v then
								return v
							end
							local bz = bt.getCharacter()
							if bz then
								local cs = bz:FindFirstChild("CharacterState")
								if cs then
									local bA = cs:FindFirstChild("CombatTag")
									if bA and bA:IsA("ValueBase") then
										return _tn(bA.Value) or 0
									end
								end
							end
							return 0
						end
						function bt.inDetention()
							local bz = bt.getCharacter()
							if bz and (bz:FindFirstChild("DetentionTag") or bz:GetAttribute("InDetention")) then
								return _T
							end
							if a_ and (a_:GetAttribute("InDetention") or bt.getDataVal("InDetention", _F)) then
								return _T
							end
							for _, bA in _ip(a9:GetChildren()) do
								if bA:IsA("Model") and bA.Name == "Mash Burnedead" then
									local bB = bA:FindFirstChildOfClass("Humanoid")
									if bB and bB.Health > 0 then
										return _T
									end
								end
							end
							return _F
						end
						function bt.getInteractables()
							return a9:FindFirstChild("Interactables")
						end
						function bt.getBasePart(bz)
							if _tf(bz) ~= "Instance" then
								return nil
							end
							if bz:IsA("BasePart") then
								return bz
							elseif bz:IsA("Tool") then
								local bA = bz:FindFirstChild("Handle")
								if bA and bA:IsA("BasePart") then
									return bA
								end
								return bz:FindFirstChildWhichIsA("BasePart", _T)
							elseif bz:IsA("Model") then
								if bz.PrimaryPart then
									return bz.PrimaryPart
								end
								return bz:FindFirstChildWhichIsA("BasePart", _T)
							end
							return nil
						end
						function bt.getWorldPos(bz)
							if _tf(bz) == "Vector3" then
								return bz
							elseif _tf(bz) == "CFrame" then
								return bz.Position
							elseif type(bz) == "table" and bz.pos then
								return bz.pos
							elseif _tf(bz) == "Instance" then
								if bz:IsA("BasePart") then
									return bz.Position
								elseif bz:IsA("Attachment") then
									return bz.WorldPosition
								elseif bz:IsA("Model") then
									local ok, bA = _pc(bz.GetPivot, bz)
									if ok and bA then
										return bA.Position
									end
									local bp = bz:FindFirstChildWhichIsA("BasePart", _T)
									return bp and bp.Position or nil
								else
									local bp = bz:FindFirstChildWhichIsA("BasePart", _T)
									return bp and bp.Position or nil
								end
							end
							return nil
						end
						function bt.isNear(bz, bA)
							local bB = bt.getRoot()
							local bC = bt.getWorldPos(bz)
							if not bB or not bC then
								return _F
							end
							return (bB.Position - bC).Magnitude <= (bA or 10)
						end
						function bt.flattenDirection(bz)
							local bA = _vn(bz.X, 0, bz.Z)
							if bA.Magnitude > 0.01 then
								return bA.Unit
							end
							return nil
						end
						function bt.requestStream(bz)
							local bA = bt.getWorldPos(bz)
							if bA and type(a9.RequestStreamAroundAsync) == "function" then
								_pc(a9.RequestStreamAroundAsync, a9, bA, 2)
							end
						end
						function bt.travelTo(bz, bA, bB)
							local bC = bt.getRoot()
							local bD = bt.getWorldPos(bz)
							if not bC or not bD then
								return _F
							end
							bt.requestStream(bD)
							local bE = bt.getWorldPos(bA)
							local bF = bE and bt.flattenDirection(bE - bD)
								or bt.flattenDirection(bC.CFrame.LookVector)
								or _vn(0, 0, -1)
							local bG = _CF.lookAt(bD, bD + bF)
							local bH = (bC.Position - bD).Magnitude
							if bH <= 32 then
								bC.AssemblyLinearVelocity = _V3.zero
								bC.AssemblyAngularVelocity = _V3.zero
								bC.CFrame = bG
								return _T
							end
							if type(be.teleportTo) == "function" then
								local ok = be.teleportTo(bG)
								if ok then
									return _T
								end
							end
							local bI = _mc(_tn(bB) or 260, 80, 380)
							local bJ = _mc(bH / bI, 0.08, 4.5)
							local tw = a7:Create(bC, _tw(bJ, Enum.EasingStyle.Linear), { CFrame = bG })
							tw:Play()
							tw.Completed:Wait()
							return _T
						end
						function bt.firePromptSafe(bz)
							if not bz or not bz:IsA("ProximityPrompt") or not bz.Enabled then
								return _F
							end
							local bA = bt.getWorldPos(bz.Parent)
							if bA then
								local bB = _mx((bz.MaxActivationDistance or 10) - 2, 4)
								if not bt.isNear(bA, bB) then
									bt.travelTo(bA + _vn(0, 1.5, 0), bA)
									_tkw(0.08)
								end
							end
							if type(fireproximityprompt) == "function" then
								local ok = _pc(fireproximityprompt, bz)
								if ok then
									return _T
								end
							end
							local bB = _pc(function()
								bz:InputHoldBegin()
								_tkw((bz.HoldDuration or 0) + 0.05)
								bz:InputHoldEnd()
							end)
							return bB
						end
						function bt.sendRemote(bz, ...)
							if type(be.sendRemote) == "function" then
								return be.sendRemote(bz, ...)
							end
							return _F, nil
						end
						function bt.findRemote(bz)
							if type(be.findRemote) == "function" then
								return be.findRemote(bz)
							end
							local shared = bt.getSharedFolder()
							if shared then
								local bA = shared:FindFirstChild("Remotes")
								if bA then
									local bB = bA:FindFirstChild(bz, _T)
									if bB then
										return bB
									end
								end
							end
							return a5:FindFirstChild(bz, _T)
						end
						function bt.onActionCooldown(bz)
							local bA = bs.ActionCooldowns[bz] or 0
							return bA > os.clock()
						end
						function bt.setActionCooldown(bz, bA)
							bs.ActionCooldowns[bz] = os.clock() + (_tn(bA) or 10)
						end
						function bt.recordActionFailure(bz, bA)
							local bB = (bs.ActionFailCounts[bz] or 0) + 1
							bs.ActionFailCounts[bz] = bB
							if bB >= 3 then
								bs.ActionFailCounts[bz] = 0
								bt.setActionCooldown("act:" .. bz, 300)
								return _ts(bA) .. " 3 times, trying again in 5 minutes"
							end
							bt.setActionCooldown("act:" .. bz, 10)
							return _ts(bA) .. ", trying again"
						end
						function bt.countInventoryItem(bz)
							local bA = 0
							local bB = bt.getDataInst("Inventory")
							if bB then
								local bC = bB:FindFirstChild(bz)
								if bC then
									local bD = bC:FindFirstChild("Quantity", _T)
									if bD and bD:IsA("ValueBase") then
										bA = bA + _mf((_tn(bD.Value) or 0) + 0.5)
									elseif bC:IsA("ValueBase") then
										bA = bA + _mf((_tn(bC.Value) or 0) + 0.5)
									else
										bA = bA + 1
									end
								end
							end
							local bp = a_ and a_:FindFirstChildOfClass("Backpack")
							local bC = bt.getCharacter()
							for _, bD in _ip({ bp, bC }) do
								if bD then
									for _, bE in _ip(bD:GetChildren()) do
										if bE:IsA("Tool") and bE.Name == bz then
											bA = bA + 1
										end
									end
								end
							end
							return bA
						end
						function bt.findToolInContainers(bz)
							local bp = a_ and a_:FindFirstChildOfClass("Backpack")
							local bA = bt.getCharacter()
							for _, bB in _ip({ bA, bp }) do
								if bB then
									for _, bC in _ip(bB:GetChildren()) do
										if bC:IsA("Tool") and bC.Name == bz then
											return bC
										end
									end
								end
							end
							return nil
						end
						function bt.useToolByName(bz)
							local bA = bt.findToolInContainers(bz)
							local bB = bt.getHumanoid()
							if not bA or not bB then
								return _F, "None on you"
							end
							if bA.Parent ~= bt.getCharacter() then
								_pc(bB.EquipTool, bB, bA)
								_tkw(0.15)
							end
							local ok = _pc(bA.Activate, bA)
							return ok, ok and "Used" or "Activation failed"
						end
						function bt.classifyItem(bz, bA)
							local bB = by[bz]
							if bB then
								return bB.category, bB.rarity, bz, bB.storable
							end
							local bC = "Usables"
							local bD = "Common"
							local bE = _F
							if bA and _tf(bA) == "Instance" then
								local bF = bt.getValueChild(bA, "WeaponType", "")
								local bG = bt.getValueChild(bA, "ArmorType", "")
								local bH = bt.getValueChild(bA, "Type", "")
								local bI = bt.getValueChild(bA, "Rarity", "")
								local bJ = bA:FindFirstChild("CanBeStored")
								if _ts(bF) ~= "" then
									bC = "Weapons"
								elseif _ts(bG) ~= "" then
									bC = "Armor"
								elseif _ts(bH) == "Material" then
									bC = "Materials"
								end
								if _ts(bI) ~= "" then
									bD = _ts(bI)
								end
								if bJ and bJ:IsA("BoolValue") and bJ.Value == _T then
									bE = _T
								end
							end
							local bF = _ts(bz or ""):lower()
							if
								bF:find("core", 1, _T)
								or bF:find("ore", 1, _T)
								or bF:find("essence", 1, _T)
								or bF:find("key", 1, _T)
							then
								bC = "Materials"
								bE = _T
							elseif bF:find("scroll", 1, _T) or bF:find("potion", 1, _T) then
								bC = "Usables"
								bE = _T
							end
							return bC, bD, bz, bE
						end
						function bt.getNPCId(bz)
							if not bz then
								return nil
							end
							return bz:GetAttribute("NPCID") or bz:GetAttribute("NpcName") or bz.Name
						end
						function bt.findNPCModel(bz, bA, bB)
							local q = _ts(bz or ""):lower()
							if #q == 0 then
								return nil, nil
							end
							local bC = q:match("[^,]+$") or q
							bC = bt.trim(bC)
							local bD = {}
							local bE = bt.getInteractables()
							if bE then
								local bF = bE:FindFirstChild("NPCS") or bE:FindFirstChild("NPCs")
								if bF then
									_tin(bD, bF)
								end
								_tin(bD, bE)
							end
							_tin(bD, a9)
							local bF = bt.getWorldPos(bA)
							local bG, bH, bI = nil, nil, math.huge
							for _, bJ in _ip(bD) do
								for _, bK in _ip(bJ:GetDescendants()) do
									if bK:IsA("Model") then
										local bL = bK.Name:lower()
										local bM = _ts(bK:GetAttribute("NpcName") or ""):lower()
										if bL == q or bL:find(bC, 1, _T) or (bM ~= "" and bM:find(bC, 1, _T)) then
											local ok, bN = _pc(bK.GetPivot, bK)
											if ok and bN then
												if bF then
													local d = (bN.Position - bF).Magnitude
													if (not bB or d <= bB) and d < bI then
														bI = d
														bG = bK
														bH = bN
													end
												else
													return bK, bN
												end
											end
										end
									end
								end
								if bG then
									return bG, bH
								end
							end
							return nil, nil
						end
						function bt.getOpenDialogues()
							local bz = {}
							local pg = a_ and a_:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return bz
							end
							for _, bA in _ip(pg:GetChildren()) do
								if
									bA:IsA("ScreenGui")
									and (bA.Name:find("Dialogue") or bA:GetAttribute("DialogueOpenedAt") ~= nil)
								then
									if bA.Enabled then
										bz[bA] = _T
									end
								end
							end
							return bz
						end
						function bt.resolveAcademyTeacher()
							local bz = _ts(bt.getDataVal("Academy", "") or "")
							if bz:find("Easton") then
								return "Teacher, Lapis"
							elseif bz:find("Walkis") then
								return "Teacher, Vermillion"
							end
							return "Teacher, Lincoln"
						end
						function bt.resolveAcademyJanitor()
							local bz = _ts(bt.getDataVal("Academy", "") or "")
							local bA =
								{ Easton = "Janitor, Argus", Walkis = "Janitor, Vance", Saint = "Janitor, Elric" }
							for bB, bC in _pr(bA) do
								if bz:find(bB, 1, _T) then
									return bC
								end
							end
							return "Janitor, Argus"
						end
						function bt.canServerHop()
							if bt.inDetention() then
								return _F, "You're in Detention"
							end
							if bt.getCombatTag() >= 1 then
								return _F, "Waiting for your combat tag to go"
							end
							local bz = a9:GetAttribute("ActivePvPEvent") or (a_ and a_:GetAttribute("ActivePvPEvent"))
							if bz then
								return _F, "You're in a relic event"
							end
							if os.clock() - (bs.LastHopAt or 0) < 30 then
								return _F, "Wait a moment before hopping again"
							end
							return _T, nil
						end
						function bt.tryServerHop(bz)
							if bi("PriorityEnabled", _F) then
								bt.setStatus(_ts(bz) .. " (Priority runs another farm, no hop)")
								return _F
							end
							local ok, bA = bt.canServerHop()
							if not ok then
								bt.setStatus(_ts(bz) .. " (" .. _ts(bA) .. ")")
								return _F
							end
							bs.LastHopAt = os.clock()
							bt.setStatus(_ts(bz) .. ", hopping servers")
							if type(be.serverHop) == "function" then
								_tks(be.serverHop, bi("HopMode", "Smallest"))
								return _T
							end
							return _F
						end
						function bt.acquireBusyLock(bz)
							if bs.BusyOwner and bs.BusyOwner ~= bz then
								if os.clock() - bs.BusySince < 12 then
									return _F
								end
							end
							bs.BusyOwner = bz
							bs.BusySince = os.clock()
							return _T
						end
						function bt.releaseBusyLock(bz)
							if not bz or bs.BusyOwner == bz then
								bs.BusyOwner = nil
							end
						end
						function bt.parseCsvSet(bz)
							local bA = {}
							for bB in _ts(bz or ""):gmatch("[^,]+") do
								local bC = bt.trim(bB):lower()
								if bC ~= "" then
									bA[bC] = _T
								end
							end
							return bA
						end
						function bt.addDiscoveredSpot(bz, bA)
							if not bA then
								return _F
							end
							for _, bB in _ip(bz) do
								if (bB - bA).Magnitude < 32 then
									return _F
								end
							end
							if #bz >= 100 then
								return _F
							end
							_tin(bz, bA)
							return _T
						end
						function bt.isNodeBlacklisted(bz, bA)
							if bz and bs.BlacklistedNodes[bz] then
								return _T
							end
							local bB = bA or bt.getWorldPos(bz)
							if bB then
								for bC, bD in _pr(bs.VisitedSpots) do
									if _tf(bC) == "Vector3" and os.clock() < bD then
										if (bC - bB).Magnitude <= bs.BlacklistedRadius then
											return _T
										end
									end
								end
							end
							return _F
						end
						function bt.waitUntil(bz, bA)
							local bB = os.clock()
							local bC = _tn(bA) or 5
							while bs.Active and (os.clock() - bB) < bC do
								if bz() then
									return _T
								end
								_tkw(0.2)
							end
							return bz()
						end
					end
					bo.Core = bt
					bq.Core = bt
					local bu = {}
					do
						local bw = {
							{ arg = "WoodExchange", give = "Wood", label = "2 Wood -> 1 Coal", cost = 2, outItem = "Coal" },
							{
								arg = "CopperExchange",
								give = "Copper Ore",
								label = "5 Copper -> 1 Ruby",
								cost = 5,
								outItem = "Ruby Ore",
							},
							{
								arg = "IronExchange",
								give = "Iron Ore",
								label = "5 Iron -> 1 Emerald",
								cost = 5,
								outItem = "Emerald Ore",
							},
							{
								arg = "GoldExchange",
								give = "Gold Ore",
								label = "5 Gold -> 1 Diamond",
								cost = 5,
								outItem = "Diamond Ore",
							},
						}
						local bx = {
							["ruby ore"] = _T,
							["emerald ore"] = _T,
							["diamond ore"] = _T,
							["manarite ore"] = _T,
							["obsidian"] = _T,
							["ruby"] = _T,
							["emerald"] = _T,
							["diamond"] = _T,
							["manarite"] = _T,
						}
						local by = {
							{ match = "copper", canonical = "Copper Ore" },
							{ match = "iron", canonical = "Iron Ore" },
							{ match = "gold", canonical = "Gold Ore" },
							{ match = "manarite", canonical = "Manarite Ore" },
							{ match = "coal", canonical = "Coal" },
							{ match = "ruby", canonical = "Ruby Ore" },
							{ match = "emerald", canonical = "Emerald Ore" },
							{ match = "diamond", canonical = "Diamond Ore" },
							{ match = "obsidian", canonical = "Obsidian" },
							{ match = "wood", canonical = "Wood" },
						}
						local bz = {
							{ match = "turnip", canonical = "Turnip Root" },
							{ match = "frost", canonical = "Frost Berry" },
							{ match = "cactus", canonical = "Cactus" },
							{ match = "fungus", canonical = "Oversized Fungus" },
							{ match = "solar", canonical = "Solar Pollen" },
							{ match = "pollen", canonical = "Solar Pollen" },
						}
						local bA = _sm({}, { __mode = "k" })
						local bB = {}
						local bC = { checkedAt = 0 }
						bu.ORE_EXCHANGE_DEALS = bw
						bu.RARE_ORE_SET = bx
						local function bD(bE, bF)
							local bG = {}
							local bH = _F
							if type(bE) == "table" then
								for k, v in _pr(bE) do
									if type(k) == "string" and v == _T then
										bG[k:lower()] = _T
										bH = _T
									elseif type(v) == "string" then
										bG[v:lower()] = _T
										bH = _T
									end
								end
							elseif type(bE) == "string" and #bE > 0 then
								for bI in bE:gmatch("[^,]+") do
									local bJ = bt.trim(bI):lower()
									if #bJ > 0 then
										bG[bJ] = _T
										bH = _T
									end
								end
							end
							if not bH and type(bF) == "table" then
								for _, bI in _ip(bF) do
									bG[_ts(bI):lower()] = _T
								end
							end
							return bG
						end
						local function bE(bF, bG)
							local bH = bt.trim(_ts(bF or "")):lower()
							if #bH == 0 then
								return nil
							end
							for _, bI in _ip(bG) do
								if bH:find(bI.match, 1, _T) then
									return bI.canonical
								end
							end
							return bt.trim(_ts(bF or ""))
						end
						local function bF(bG, bH, bI)
							if not bI or not next(bI) then
								return _T
							end
							local bJ = _ts(bG or ""):lower()
							local bK = _ts(bH or ""):lower()
							if bI[bJ] or bI[bK] then
								return _T
							end
							for bL in _pr(bI) do
								if
									(#bJ > 0 and (bJ:find(bL, 1, _T) or bL:find(bJ, 1, _T)))
									or (#bK > 0 and (bK:find(bL, 1, _T) or bL:find(bK, 1, _T)))
								then
									return _T
								end
							end
							return _F
						end
						local function bG(bH, bI)
							if not bH or not bH.Parent then
								return _F
							end
							local bJ = bI and bI[bH]
							if bJ and os.clock() < bJ then
								return _F
							end
							local bK = bH:GetAttribute("Mined")
								or bH:GetAttribute("Depleted")
								or bH:GetAttribute("Taken")
							if bK == _T then
								return _F
							end
							local bL = bt.getValueChild(bH, "Health", nil)
							if type(bL) == "number" and bL <= 0 then
								return _F
							end
							local bM = bt.getWorldPos(bH)
							if not bM then
								return _F
							end
							if bt.isNodeBlacklisted(bH, bM) then
								return _F
							end
							return _T
						end
						local function bH(bI)
							if not bI then
								return nil
							end
							if bI:IsA("ProximityPrompt") then
								return bI
							end
							local bJ = bI:FindFirstChildOfClass("ProximityPrompt")
							if bJ and bJ.Enabled then
								return bJ
							end
							for _, bK in _ip(bI:GetDescendants()) do
								if bK:IsA("ProximityPrompt") and bK.Enabled then
									return bK
								end
							end
							return nil
						end
						local function bI(bJ)
							local bK = bJ:GetAttribute("OreName")
								or bJ:GetAttribute("ItemName")
								or bJ:GetAttribute("DisplayName")
								or bJ:GetAttribute("Resource")
							if type(bK) == "string" and #bt.trim(bK) > 0 then
								return bt.trim(bK)
							end
							local bL = bH(bJ)
							if bL and type(bL.ObjectText) == "string" and #bt.trim(bL.ObjectText) > 0 then
								return bt.trim(bL.ObjectText)
							end
							local bM = bt.getValueChild(bJ, "OreType", nil)
								or bt.getValueChild(bJ, "ResourceName", nil)
								or bt.getValueChild(bJ, "ItemName", nil)
							if type(bM) == "string" and #bt.trim(bM) > 0 then
								return bt.trim(bM)
							end
							return bJ.Name
						end
						function bu.isRareOreName(bJ)
							local bK = bt.trim(_ts(bJ or "")):lower()
							if bx[bK] then
								return _T
							end
							for bL in _pr(bx) do
								if bK:find(bL, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bu.findPickaxeTool()
							if os.clock() - (bC.checkedAt or 0) < 1 and bC.tool and bC.tool.Parent then
								return bC.tool
							end
							local bJ = bt.findToolInContainers("Pickaxe")
							if bJ then
								bC.tool = bJ
								bC.checkedAt = os.clock()
								return bJ
							end
							local bp = a_ and a_:FindFirstChildOfClass("Backpack")
							local bK = bt.getCharacter()
							for _, bL in _ip({ bK, bp }) do
								if bL then
									for _, bM in _ip(bL:GetChildren()) do
										if bM:IsA("Tool") and bM.Name:lower():find("pick", 1, _T) then
											bC.tool = bM
											bC.checkedAt = os.clock()
											return bM
										end
									end
								end
							end
							bC.tool = nil
							bC.checkedAt = os.clock()
							return nil
						end
						function bu.notifyRareOreIfNeeded(bJ)
							if not bJ or not bJ.isRare or not bJ.inst then
								return
							end
							if bA[bJ.inst] then
								return
							end
							if not bi("NotifyRareOres", _T) then
								return
							end
							bA[bJ.inst] = _T
							bt.notify(
								"Rare Ore Detected",
								_sf("%s (%dm away)", _ts(bJ.canonical), _mf(bJ.dist or 0)),
								4
							)
						end
						function bu.scanOreSpawns(bJ)
							local bK = {}
							local bL = bD(bJ or bi("MineOres", bj), bj)
							local bM = bi("PrioritizeRareOres", _T)
							local bN = bt.getRoot()
							local bO = bN and bN.Position or nil
							local bP = {}
							local bQ = a9:FindFirstChild("OreSpawns")
							if bQ then
								_tin(bP, bQ)
							end
							local bR = bt.getInteractables()
							if bR then
								for _, bS in _ip({ "Ores", "OreSpawns", "Mining", "Nodes", "Crystals" }) do
									local bT = bR:FindFirstChild(bS)
									if bT then
										_tin(bP, bT)
									end
								end
							end
							local bS = {}
							for _, bT in _ip(bP) do
								for _, bU in _ip(bT:GetChildren()) do
									local bV = bU
									local bW = bH(bV)
									if not bW then
										for _, bX in _ip(bU:GetChildren()) do
											local bY = bH(bX)
											if bY then
												bV = bX
												bW = bY
												break
											end
										end
									end
									if not bS[bV] and bG(bV, bs.OreCooldowns) then
										local bX = bt.getWorldPos(bV)
										if bX then
											bt.addDiscoveredSpot(bs.DiscoveredOreSpots, bX)
											local bY = bI(bV)
											local bZ = bE(bY, by) or bY
											local b0 = bu.isRareOreName(bZ) or bu.isRareOreName(bY)
											if bW or bt.getValueChild(bV, "Health", nil) ~= nil then
												local b1 = bF(bZ, bY, bL) or (b0 and bM)
												if b1 then
													bS[bV] = _T
													local b2 = bO and (bX - bO).Magnitude or 99999
													local b3 = {
														inst = bV,
														prompt = bW,
														pos = bX,
														rawName = bY,
														canonical = bZ,
														isRare = b0,
														dist = b2,
													}
													bu.notifyRareOreIfNeeded(b3)
													_tin(bK, b3)
												end
											end
										end
									end
								end
							end
							table.sort(bK, function(a, b)
								if bM and a.isRare ~= b.isRare then
									return a.isRare
								end
								return a.dist < b.dist
							end)
							return bK
						end
						function bu.scanGatherablePlants(bJ)
							local bK = {}
							local bL = bD(bJ or bi("GatherPlants", bk), bk)
							local bM = bt.getRoot()
							local bN = bM and bM.Position or nil
							local bO = {}
							local bP = a9:FindFirstChild("Gatherables")
							if bP then
								_tin(bO, bP)
							end
							local bQ = bt.getInteractables()
							if bQ then
								for _, bR in _ip({ "Gatherables", "Plants", "Herbs", "Flora" }) do
									local bS = bQ:FindFirstChild(bR)
									if bS then
										_tin(bO, bS)
									end
								end
							end
							local bR = {}
							for _, bS in _ip(bO) do
								for _, bT in _ip(bS:GetChildren()) do
									local bU = bT
									local bV = bH(bU)
									if not bV then
										for _, bW in _ip(bT:GetChildren()) do
											local bX = bH(bW)
											if bX then
												bU = bW
												bV = bX
												break
											end
										end
									end
									if not bR[bU] and bV and bG(bU, bs.PlantCooldowns) then
										local bW = bt.getWorldPos(bU)
										if bW then
											bt.addDiscoveredSpot(bs.DiscoveredPlantSpots, bW)
											local bX = bI(bU)
											local bY = bE(bX, bz) or bX
											if bF(bY, bX, bL) then
												bR[bU] = _T
												local bZ = bN and (bW - bN).Magnitude or 99999
												_tin(
													bK,
													{ inst = bU, prompt = bV, pos = bW, rawName = bX, canonical = bY, dist = bZ }
												)
											end
										end
									end
								end
							end
							table.sort(bK, function(a, b)
								return a.dist < b.dist
							end)
							return bK
						end
						function bu.visitNextSpot(bJ, bK)
							if type(bJ) ~= "table" or #bJ == 0 then
								return _F
							end
							local bL = os.clock()
							local bM = bt.getRoot()
							local bN = bM and bM.Position or nil
							local bO, bP, bQ = nil, nil, math.huge
							for bR, bS in _ip(bJ) do
								local bT = _ts(bK) .. ":" .. _ts(bR)
								local cd = bB[bT] or 0
								if bL >= cd then
									local d = bN and (bS - bN).Magnitude or bR
									if d < bQ then
										bQ = d
										bO = bS
										bP = bR
									end
								end
							end
							if not bO then
								return _F
							end
							bB[_ts(bK) .. ":" .. _ts(bP)] = bL + 25
							bt.setStatus("Checking saved " .. _ts(bK) .. " spot #" .. _ts(bP))
							bt.requestStream(bO)
							local bR = bt.travelTo(bO + _vn(0, 2.5, 0), bO)
							if bR then
								_tkw(0.3)
							end
							return bR
						end
						function bu.getKeyCraftingMaterials()
							local bJ = {}
							local bK = {}
							local bL = a5:FindFirstChild("Assets")
							if bL then
								_tin(bK, bL)
							end
							local shared = bt.getSharedFolder()
							if shared then
								local bM = shared:FindFirstChild("Assets")
								if bM then
									_tin(bK, bM)
								end
							end
							for _, bM in _ip(bK) do
								local bN = bM:FindFirstChild("Crafting_Info")
								local bO = bN and bN:FindFirstChild("Key")
								local bP = bO and bO:FindFirstChild("Materials")
								if bP then
									for _, bQ in _ip(bP:GetChildren()) do
										if bQ:IsA("ValueBase") then
											local bR = _tn(bQ.Value) or 0
											if bR > 0 then
												bJ[bQ.Name] = bR
											end
										end
									end
									for bQ, bR in _pr(bP:GetAttributes()) do
										local bS = _tn(bR) or 0
										if bS > 0 then
											bJ[bQ] = bS
										end
									end
									if next(bJ) then
										return bJ
									end
								end
							end
							bJ["Iron Ore"] = 3
							return bJ
						end
						function bu.canAffordMaterials(bJ, bK)
							local bL = _mx(1, _mf(_tn(bK) or 1))
							for bM, bN in _pr(bJ) do
								local bO = bN * bL
								local bP = bt.countInventoryItem(bM)
								if bP < bO and bM == "Iron" then
									bP = bt.countInventoryItem("Iron Ore")
								elseif bP < bO and bM == "Iron Ore" then
									bP = _mx(bP, bt.countInventoryItem("Iron"))
								end
								if bP < bO then
									return _F, bM, bP, bO
								end
							end
							return _T, nil, 0, 0
						end
						function bu.craftKeysFromIron(bJ)
							if bt.onActionCooldown("CraftKeys") then
								return _F, "On cooldown"
							end
							local bK = bu.getKeyCraftingMaterials()
							local bL = bu.canAffordMaterials(bK, 1)
							if not bL then
								return _F, "Not enough materials to craft Key"
							end
							local bM = _mx(1, _mf(_tn(bJ) or 3))
							local bN = 0
							for _ = 1, bM do
								local bO = bu.canAffordMaterials(bK, 1)
								if not bO then
									break
								end
								local bP = bt.countInventoryItem("Key")
								bt.setStatus("Crafting Key from Iron...")
								local bQ = bt.sendRemote("CraftItem", "Key", 1)
								if not bQ then
									bQ = bt.sendRemote("CraftItem", "Key")
								end
								if not bQ then
									bt.recordActionFailure("CraftKeys", "CraftItem remote missing")
									break
								end
								_tkw(0.35)
								local bR = bt.countInventoryItem("Key")
								if bR > bP then
									bN = bN + (bR - bP)
								else
									bN = bN + 1
								end
								bs.Stats.keysCrafted = (bs.Stats.keysCrafted or 0) + 1
							end
							bt.setActionCooldown("CraftKeys", 6)
							if bN > 0 then
								bt.notify("Crafted Keys", _sf("Crafted %d Key(s)", bN), 2.5)
								return _T, bN
							end
							return _F, "Craft did not produce Key"
						end
						function bu.pickOreExchangeDeal()
							local bJ = _ts(bi("OreExchangeDeal", "Auto") or "Auto")
							local bK = bJ:lower()
							for _, bL in _ip(bw) do
								local bM = bt.countInventoryItem(bL.give)
								if bM >= bL.cost then
									if bK == "auto" or bK == "" then
										return bL, _mf(bM / bL.cost)
									elseif
										bL.label:lower() == bK
										or bL.arg:lower() == bK
										or bL.give:lower() == bK
										or bL.outItem:lower() == bK
									then
										return bL, _mf(bM / bL.cost)
									end
								end
							end
							return nil, 0
						end
						function bu.executeOreExchangeAtOge()
							if bt.onActionCooldown("act:OreExchange") or bt.onActionCooldown("OreExchange") then
								return _F
							end
							local bJ, bK = bu.pickOreExchangeDeal()
							if not bJ or bK <= 0 then
								return _F
							end
							local bL, bM = bt.findNPCModel("Ore Exchanger, Oge")
							if not bL then
								bL, bM = bt.findNPCModel("Oge")
							end
							if not bL or not bM then
								bt.setActionCooldown("OreExchange", 15)
								return _F
							end
							bt.setStatus("Exchanging ores at Oge: " .. bJ.label)
							if not bt.isNear(bM.Position, 10) then
								bt.travelTo(bM.Position + _vn(0, 1.5, 4), bM.Position)
								_tkw(0.15)
							end
							local bN = bH(bL)
							if bN then
								bt.firePromptSafe(bN)
								_tkw(0.2)
							end
							local bO = 0
							local bP = _mn(bK, 12)
							for _ = 1, bP do
								if bt.countInventoryItem(bJ.give) < bJ.cost then
									break
								end
								local bQ = bt.countInventoryItem(bJ.outItem)
								local ok = bt.sendRemote("ExchangeOre", 2, bJ.arg)
								if not ok then
									ok = bt.sendRemote("ExchangeOre", bJ.arg)
								end
								if not ok then
									local bR = bt.recordActionFailure("OreExchange", "ExchangeOre failed")
									bt.setStatus(bR)
									break
								end
								_tkw(0.25)
								local bR = bt.countInventoryItem(bJ.outItem)
								if bR >= bQ then
									bO = bO + 1
									bs.Stats.oresExchanged = (bs.Stats.oresExchanged or 0) + 1
								end
							end
							bt.setActionCooldown("OreExchange", 8)
							if bO > 0 then
								bt.notify("Ore Exchange", _sf("%s x%d", bJ.label, bO), 3)
								return _T
							end
							return _F
						end
						function bu.mineSingleNode(bJ)
							if not bJ or not bJ.inst or not bJ.inst.Parent then
								return _F
							end
							local bK = bJ.inst
							local bL = bt.getWorldPos(bK) or bJ.pos
							if not bL then
								return _F
							end
							bt.setStatus(_sf("Mining %s...", _ts(bJ.canonical)))
							if not bt.isNear(bL, 7.5) then
								bt.travelTo(bL + _vn(0, 2, 0), bL)
								_tkw(0.12)
							end
							if not bK.Parent or not bG(bK, bs.OreCooldowns) then
								return _F
							end
							local bM = bu.findPickaxeTool()
							local bN = bt.getHumanoid()
							if bM and bN and bM.Parent ~= bt.getCharacter() then
								_pc(bN.EquipTool, bN, bM)
								_tkw(0.12)
							end
							local bO = _mc(_tn(bi("MineDelay", 0.35)) or 0.35, 0.08, 2.5)
							local bP = bH(bK) or bJ.prompt
							local bQ = 0
							local bR = 6
							local bS = _F
							while bs.Active and bQ < bR do
								if not bK.Parent or not bG(bK, nil) then
									bS = _T
									break
								end
								bQ = bQ + 1
								if bP and bP.Parent and bP.Enabled then
									bt.firePromptSafe(bP)
								elseif bM and bM.Parent == bt.getCharacter() then
									_pc(bM.Activate, bM)
								end
								_tkw(bO)
								if not bK.Parent then
									bS = _T
									break
								end
								local bT = bt.getValueChild(bK, "Health", nil)
								if type(bT) == "number" and bT <= 0 then
									bS = _T
									break
								end
							end
							if bS then
								bs.OreCooldowns[bK] = os.clock() + 20
								bs.Stats.oresMined = (bs.Stats.oresMined or 0) + 1
								if bJ.isRare then
									bs.Stats.rareOresMined = (bs.Stats.rareOresMined or 0) + 1
								end
								return _T
							end
							bs.OreCooldowns[bK] = os.clock() + 20
							return _F
						end
						function bu.gatherSinglePlant(bJ)
							if not bJ or not bJ.inst or not bJ.inst.Parent then
								return _F
							end
							local bK = bJ.inst
							local bL = bt.getWorldPos(bK) or bJ.pos
							if not bL then
								return _F
							end
							bt.setStatus(_sf("Gathering %s...", _ts(bJ.canonical)))
							if not bt.isNear(bL, 7.5) then
								bt.travelTo(bL + _vn(0, 1.5, 0), bL)
								_tkw(0.12)
							end
							local bM = bH(bK) or bJ.prompt
							if not bM or not bM.Enabled then
								bs.PlantCooldowns[bK] = os.clock() + 20
								return _F
							end
							local bN = bt.firePromptSafe(bM)
							_tkw(0.28)
							bs.PlantCooldowns[bK] = os.clock() + 20
							if bN then
								bs.Stats.plantsGathered = (bs.Stats.plantsGathered or 0) + 1
								return _T
							end
							return _F
						end
						function bu.runMiningCycle()
							if not bs.Active or bt.inDetention() then
								return _F
							end
							if not bi("AutoMine", _F) and not bs.Quest.needMining then
								return _F
							end
							if not bt.acquireBusyLock("Mining") then
								return _F
							end
							local bJ = _F
							local ok, bK = _pc(function()
								if bi("AutoCraftKeys", _F) then
									bu.craftKeysFromIron(2)
								end
								if bi("AutoExchange", _F) then
									bu.executeOreExchangeAtOge()
								end
								local bL = bu.scanOreSpawns()
								if #bL > 0 then
									bJ = bu.mineSingleNode(bL[1])
								else
									local bM = bu.visitNextSpot(bs.DiscoveredOreSpots, "Ore")
									if bM then
										local bN = bu.scanOreSpawns()
										if #bN > 0 then
											bJ = bu.mineSingleNode(bN[1])
										end
									elseif bi("MineServerHop", _F) then
										bt.tryServerHop("No matching ores left")
									end
								end
							end)
							bt.releaseBusyLock("Mining")
							if not ok then
								bt.setStatus("Mining error: " .. _ts(bK))
							end
							return bJ
						end
						function bu.runGatherCycle()
							if not bs.Active or bt.inDetention() then
								return _F
							end
							if not bi("AutoGather", _F) then
								return _F
							end
							if not bt.acquireBusyLock("Gather") then
								return _F
							end
							local bJ = _F
							local ok, bK = _pc(function()
								local bL = bu.scanGatherablePlants()
								if #bL > 0 then
									bJ = bu.gatherSinglePlant(bL[1])
								else
									local bM = bu.visitNextSpot(bs.DiscoveredPlantSpots, "Plant")
									if bM then
										local bN = bu.scanGatherablePlants()
										if #bN > 0 then
											bJ = bu.gatherSinglePlant(bN[1])
										end
									elseif bi("PlantServerHop", _F) then
										bt.tryServerHop("No matching plants left")
									end
								end
							end)
							bt.releaseBusyLock("Gather")
							if not ok then
								bt.setStatus("Gather error: " .. _ts(bK))
							end
							return bJ
						end
						be.runMiningStep = bu.runMiningCycle
						be.runGatherStep = bu.runGatherCycle
					end
					bo.Mining = bu
					local bw = {}
					do
						local bx = {
							"Event Chest",
							"Treant Chest",
							"Legendary",
							"Epic",
							"Verdant Chest",
							"Rare",
							"Old Chest",
							"Common",
						}
						local by = {
							["Event Chest"] = 7,
							["Treant Chest"] = 6,
							["Legendary"] = 5,
							["Epic"] = 4,
							["Verdant Chest"] = 3,
							["Rare"] = 3,
							["Old Chest"] = 2,
							["Common"] = 1,
						}
						local bz = {
							["Common"] = 0,
							["Old Chest"] = 0,
							["Rare"] = 1,
							["Verdant Chest"] = 1,
							["Epic"] = 2,
							["Legendary"] = 3,
							["Treant Chest"] = 1,
							["Event Chest"] = 0,
						}
						local bA = _sm({}, { __mode = "k" })
						local bB = _sm({}, { __mode = "k" })
						local bC = _sm({}, { __mode = "k" })
						bw.CHEST_TIERS_ORDERED = bx
						bw.CHEST_TIER_WEIGHT = by
						local function bD(bE)
							local bF = {}
							local bG = _F
							if type(bE) == "table" then
								for k, v in _pr(bE) do
									if type(k) == "string" and v == _T then
										bF[k:lower()] = _T
										bG = _T
									elseif type(v) == "string" then
										bF[v:lower()] = _T
										bG = _T
									end
								end
							elseif type(bE) == "string" and #bE > 0 then
								for bH in bE:gmatch("[^,]+") do
									local bI = bt.trim(bH):lower()
									if #bI > 0 then
										bF[bI] = _T
										bG = _T
									end
								end
							end
							if not bG then
								for _, t in _ip(bl) do
									bF[_ts(t):lower()] = _T
								end
							end
							return bF
						end
						function bw.resolveChestTier(bE, bF)
							local bG = {}
							if bE then
								_tin(bG, bE:GetAttribute("Tier"))
								_tin(bG, bE:GetAttribute("Rarity"))
								_tin(bG, bE:GetAttribute("ChestType"))
								_tin(bG, bt.getValueChild(bE, "Tier", nil))
								_tin(bG, bt.getValueChild(bE, "Rarity", nil))
								_tin(bG, bE.Name)
							end
							if bF then
								_tin(bG, bF.ObjectText)
								_tin(bG, bF.ActionText)
							end
							for _, bH in _ip(bG) do
								local bI = _ts(bH or ""):lower()
								if #bI > 0 then
									if bI:find("treant", 1, _T) then
										return "Treant Chest"
									elseif bI:find("event", 1, _T) then
										return "Event Chest"
									elseif bI:find("verdant", 1, _T) then
										return "Verdant Chest"
									elseif bI:find("old", 1, _T) then
										return "Old Chest"
									elseif bI:find("legend", 1, _T) then
										return "Legendary"
									elseif bI:find("epic", 1, _T) then
										return "Epic"
									elseif bI:find("rare", 1, _T) then
										return "Rare"
									elseif bI:find("common", 1, _T) then
										return "Common"
									end
								end
							end
							return "Common"
						end
						function bw.parseChestKeyCost(bE, bF, bG)
							local bH = bE and (_tn(bE:GetAttribute("KeysRequired")) or _tn(bE:GetAttribute("KeyCost")))
							if bH and bH >= 0 then
								return _mf(bH)
							end
							local bI = bE and bt.getValueChild(bE, "KeysRequired", nil)
							if type(bI) == "number" and bI >= 0 then
								return _mf(bI)
							end
							if bF then
								for _, bJ in _ip({ bF.ActionText, bF.ObjectText }) do
									local s = _ts(bJ or "")
									local n = s:match("Requires%s+(%d+)%s+[Kk]ey") or s:match("(%d+)%s+[Kk]ey")
									if n then
										return _tn(n) or 0
									end
									if s:lower():find("require", 1, _T) and s:lower():find("key", 1, _T) then
										return 1
									end
								end
							end
							return bz[bG] or 0
						end
						function bw.isChestOwnerLocked(bE)
							if not bE then
								return _F
							end
							local bF = a_ and a_.Name or ""
							local bG = a_ and a_.UserId or 0
							local bH = bE:GetAttribute("Owner") or bt.getValueChild(bE, "Owner", nil)
							if bH ~= nil and _ts(bH) ~= "" then
								if _ts(bH) ~= bF and _tn(bH) ~= bG then
									local bI = _tn(
										bE:GetAttribute("OwnedUntil") or bt.getValueChild(bE, "OwnedUntil", 0)
									) or 0
									if bI == 0 or bI > os.time() then
										return _T
									end
								end
							end
							local bI = bE:GetAttribute("Locked")
							if bI == _T and _ts(bH or "") ~= bF then
								return _T
							end
							return _F
						end
						local function bE(bF)
							if not bF then
								return nil
							end
							if bF:IsA("ProximityPrompt") then
								return bF
							end
							for _, bG in _ip(bF:GetDescendants()) do
								if bG:IsA("ProximityPrompt") then
									return bG
								end
							end
							return nil
						end
						local function bF(bG)
							if not bG then
								return nil
							end
							local cp = bG:FindFirstChild("ChestPosition", _T)
							if cp then
								if cp:IsA("BasePart") then
									return cp.Position
								elseif cp:IsA("CFrameValue") then
									return cp.Value.Position
								elseif cp:IsA("Vector3Value") then
									return cp.Value
								end
							end
							return bt.getWorldPos(bG)
						end
						function bw.scanWorldChests(bG)
							local bH = os.clock()
							if not bG and (bH - (bs.ChestCache.at or 0)) < 0.75 and bs.ChestCache.list then
								return bs.ChestCache.list
							end
							local bI = bD(bi("ChestTiers", bl))
							local bJ = bi("HideLockedChests", _T)
							local bK = bi("ChestSniper", _F)
							local bL = bt.getRoot()
							local bM = bL and bL.Position or nil
							local bN = {}
							local bO = bt.getInteractables()
							if bO then
								local bP = bO:FindFirstChild("Chests")
								if bP then
									_tin(bN, bP)
								end
								_tin(bN, bO)
							end
							local bP = a9:FindFirstChild("Chests")
							if bP then
								_tin(bN, bP)
							end
							local bQ = {}
							local bR = {}
							local function bS(bT)
								if not bT or bR[bT] or not bT.Parent then
									return
								end
								local cd = bs.ChestCooldowns[bT]
								if cd and bH < cd then
									return
								end
								if bs.ChestIgnoreMap[bT] then
									return
								end
								local bU = bT:FindFirstChild("ChestPosition", _T) ~= nil
									or bT:FindFirstChild("ChestTaken", _T) ~= nil
									or bT.Name:lower():find("chest", 1, _T) ~= nil
								if not bU then
									return
								end
								local bV = bT:FindFirstChild("ChestTaken", _T)
								if bV and bV:IsA("BoolValue") and bV.Value == _T then
									return
								end
								if bT:GetAttribute("ChestTaken") == _T or bT:GetAttribute("Opened") == _T then
									return
								end
								local bW = bE(bT)
								if bW and not bW.Enabled then
									return
								end
								local bX = bF(bT)
								if not bX or bt.isNodeBlacklisted(bT, bX) then
									return
								end
								local bY = bw.isChestOwnerLocked(bT)
								if bJ and bY then
									return
								end
								local bZ = bw.resolveChestTier(bT, bW)
								if not bI[bZ:lower()] and not bK then
									return
								end
								local b0 = bw.parseChestKeyCost(bT, bW, bZ)
								bR[bT] = _T
								_tin(
									bQ,
									{
										inst = bT,
										prompt = bW,
										pos = bX,
										tier = bZ,
										weight = by[bZ] or 1,
										keyCost = b0,
										ownerLocked = bY,
										dist = bM and (bX - bM).Magnitude or 99999,
									}
								)
							end
							for _, bT in _ip(bN) do
								for _, bU in _ip(bT:GetChildren()) do
									bS(bU)
								end
							end
							table.sort(bQ, function(a, b)
								if bK and a.weight ~= b.weight then
									return a.weight > b.weight
								end
								if bi("PrioritizeRareChests", _T) and a.weight ~= b.weight then
									return a.weight > b.weight
								end
								return a.dist < b.dist
							end)
							bs.ChestCache.list = bQ
							bs.ChestCache.at = bH
							return bQ
						end
						function bw.ensureKeysForChest(bG)
							local bH = _mf(_tn(bG) or 0)
							if bH <= 0 then
								return _T, 0
							end
							local bI = bt.countInventoryItem("Key")
							if bI >= bH then
								return _T, bI
							end
							local bJ = bH - bI
							if
								bi("AutoCraftKeys", _F)
								and bo.Mining
								and type(bo.Mining.craftKeysFromIron) == "function"
							then
								bo.Mining.craftKeysFromIron(bJ)
								bI = bt.countInventoryItem("Key")
								if bI >= bH then
									return _T, bI
								end
							end
							if bi("AutoBuyKeys", _F) and not bt.onActionCooldown("BuyKeys") then
								bt.setActionCooldown("BuyKeys", 10)
								local bK = _tn(bt.getStat("Silver")) or 0
								if bK >= 50 then
									local bL, bM = bt.findNPCModel("Merchant")
									if bL and bM and not bt.isNear(bM.Position, 10) then
										bt.travelTo(bM.Position + _vn(0, 1.5, 4), bM.Position)
										_tkw(0.15)
									end
									for _ = 1, bJ do
										local bN = bt.sendRemote("BuyItem", "Key", 1)
											or bt.sendRemote("ShopAction", "Buy", "Key", 1)
										if not bN then
											break
										end
										bs.Stats.keysBought = (bs.Stats.keysBought or 0) + 1
										_tkw(0.25)
									end
									bI = bt.countInventoryItem("Key")
								end
							end
							return bI >= bH, bI
						end
						function bw.appraiseChestIfEnabled(bG)
							if not bG or not bG.inst then
								return _F
							end
							if not bi("AppraiseChests", _F) then
								return _F
							end
							if bA[bG.inst] then
								return _F
							end
							bA[bG.inst] = _T
							local ok = bt.sendRemote("AppraiseChest", bG.inst)
							if ok then
								bt.setStatus("Appraised " .. _ts(bG.tier) .. " chest")
								_tkw(0.2)
							end
							return ok
						end
						function bw.passesItemFilter(bG, bH)
							local bI = _ts(bi("MinLootRarity", "Common") or "Common")
							local bJ = bt.RARITY_ORDER[bI] or 1
							local bK, bL = bt.classifyItem(bG, bH)
							local bM = bt.RARITY_ORDER[bL] or 1
							if bM < bJ then
								return _F, bK, bL
							end
							local bN = bi("LootCategories", nil)
							if type(bN) == "table" and next(bN) then
								local bO = bN[bK] == _T
								if not bO then
									for _, v in _ip(bN) do
										if v == bK then
											bO = _T
											break
										end
									end
								end
								if not bO then
									return _F, bK, bL
								end
							end
							local bO = bt.parseCsvSet(bi("IgnoreLootItems", ""))
							if bO[_ts(bG or ""):lower()] then
								return _F, bK, bL
							end
							return _T, bK, bL
						end
						function bw.recordChestLootHistory(bG, bH, bI)
							local bJ = {
								at = os.time(),
								tier = _ts(bG or "Common"),
								item = _ts(bH or "Unknown"),
								rarity = _ts(bI or "Common"),
							}
							_tin(bs.LootHistory, 1, bJ)
							while #bs.LootHistory > 100 do
								_trm(bs.LootHistory)
							end
							local bK = bt.RARITY_ORDER[bJ.rarity] or 1
							if bK >= 4 then
								_tin(bs.WebhookQueue.queue, bJ)
								if not bs.WebhookQueue.firstAt then
									bs.WebhookQueue.firstAt = os.clock()
								end
								bt.notify("Rare Chest Loot", _sf("[%s] %s (%s)", bJ.rarity, bJ.item, bJ.tier), 4)
							end
						end
						function bw.formatLootHistoryText(bG)
							local bH = _mx(1, _mf(_tn(bG) or 8))
							if #bs.LootHistory == 0 then
								return "Chest History: (empty)"
							end
							local bI = {}
							for i = 1, _mn(#bs.LootHistory, bH) do
								local it = bs.LootHistory[i]
								_tin(bI, _sf("[%s] %s (%s)", it.rarity, it.item, it.tier))
							end
							return _tcc(bI, " | ")
						end
						function bw.collectChestLootUI(bG)
							local pg = a_ and a_:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return 0
							end
							local ui = pg:FindFirstChild("ChestLootDropUI") or pg:FindFirstChild("ChestLootUI")
							if not ui or (ui:IsA("ScreenGui") and not ui.Enabled) then
								return 0
							end
							local bH = 0
							for _, bI in _ip(ui:GetDescendants()) do
								if bI:IsA("TextButton") or bI:IsA("ImageButton") then
									local bJ = bI.Name:lower()
									local bK = bI:FindFirstChildOfClass("TextLabel")
									local bL = (bI:IsA("TextButton") and bI.Text) or (bK and bK.Text) or bI.Name
									bL = bt.trim(_ts(bL or ""))
									local bM = bJ:find("takeall", 1, _T)
										or bJ:find("claimall", 1, _T)
										or bL:lower():find("take all", 1, _T)
									local bN = bJ:find("close", 1, _T) or bL:lower() == "close" or bL == "X"
									if bM or (not bN and #bL > 1 and bw.passesItemFilter(bL, nil)) then
										if not bM then
											local _, _, r = bw.passesItemFilter(bL, nil)
											bw.recordChestLootHistory(bG, bL, r)
										end
										if type(firesignal) == "function" then
											_pc(firesignal, bI.MouseButton1Click)
											_pc(firesignal, bI.Activated)
										end
										bH = bH + 1
										_tkw(0.08)
									end
								end
							end
							if bH == 0 then
								if bt.sendRemote("ClaimChestLoot", "All") or bt.sendRemote("TakeChestLoot", "All") then
									bH = 1
								end
							end
							return bH
						end
						function bw.openChest(bG)
							if not bG or not bG.inst or not bG.inst.Parent then
								return _F
							end
							if (bG.keyCost or 0) > 0 then
								local bH = bw.ensureKeysForChest(bG.keyCost)
								if not bH then
									bs.ChestCooldowns[bG.inst] = os.clock() + 18
									bt.setStatus(_sf("Skipped %s chest (needs %d Key)", bG.tier, bG.keyCost))
									return _F
								end
							end
							bt.setStatus(_sf("Opening %s chest (%dm)...", bG.tier, _mf(bG.dist or 0)))
							bt.travelTo(bG.pos + _vn(0, 2, 2.5), bG.pos)
							_tkw(0.12)
							if not bG.inst.Parent or bw.isChestOwnerLocked(bG.inst) then
								bs.ChestCooldowns[bG.inst] = os.clock() + 12
								return _F
							end
							bw.appraiseChestIfEnabled(bG)
							local bH = bE(bG.inst) or bG.prompt
							local bI = _F
							if bH and bH.Parent and bH.Enabled then
								bI = bt.firePromptSafe(bH)
							else
								bI = bt.sendRemote("OpenChest", bG.inst)
							end
							if bI then
								_tkw(0.45)
								bw.collectChestLootUI(bG.tier)
								bs.ChestCooldowns[bG.inst] = os.clock() + 30
								bs.ChestCache.at = 0
								bs.Stats.chestsLooted = (bs.Stats.chestsLooted or 0) + 1
								bB[bG.inst] = 0
								return _T
							end
							local bJ = (bB[bG.inst] or 0) + 1
							bB[bG.inst] = bJ
							if bJ >= 3 then
								bs.BlacklistedNodes[bG.inst] = _T
							else
								bs.ChestCooldowns[bG.inst] = os.clock() + 10
							end
							return _F
						end
						function bw.scanNearbyDrops(bG)
							local bH = _tn(bG) or _tn(bi("DropCollectRadius", 120)) or 120
							local bI = bt.getRoot()
							if not bI then
								return {}
							end
							local bJ = bI.Position
							local bK = os.clock()
							local bL = {}
							for _, bM in _ip({ "Drops", "DroppedItems", "Loot", "Items" }) do
								local f = a9:FindFirstChild(bM)
								if f then
									_tin(bL, f)
								end
							end
							local bM = bt.getInteractables()
							if bM then
								for _, bN in _ip({ "Drops", "Loot", "Items" }) do
									local bO = bM:FindFirstChild(bN)
									if bO then
										_tin(bL, bO)
									end
								end
							end
							_tin(bL, a9)
							local bN = {}
							local bO = {}
							for _, bP in _ip(bL) do
								for _, bQ in _ip(bP:GetChildren()) do
									if not bN[bQ] and bQ.Parent then
										local cd = bC[bQ]
										if not cd or bK >= cd then
											local bR = bQ:IsA("Tool")
												or bQ:GetAttribute("ItemName") ~= nil
												or bQ:GetAttribute("DropItem") ~= nil
												or bP ~= a9
											if bR and not bQ:FindFirstChildOfClass("Humanoid") then
												local bS = bt.getWorldPos(bQ)
												if bS then
													local bT = (bS - bJ).Magnitude
													if bT <= bH then
														local bU = _ts(
															bQ:GetAttribute("ItemName")
																or bQ:GetAttribute("DropItem")
																or bQ.Name
														)
														if bw.passesItemFilter(bU, bQ) then
															bN[bQ] = _T
															_tin(
																bO,
																{
																	inst = bQ,
																	itemName = bU,
																	pos = bS,
																	prompt = bE(bQ),
																	part = bt.getBasePart(bQ),
																	dist = bT,
																}
															)
														end
													end
												end
											end
										end
									end
								end
							end
							table.sort(bO, function(a, b)
								return a.dist < b.dist
							end)
							return bO
						end
						function bw.collectSingleDrop(bG)
							if not bG or not bG.inst or not bG.inst.Parent then
								return _F
							end
							local bH = bt.getRoot()
							if not bH then
								return _F
							end
							bt.setStatus("Picking up " .. _ts(bG.itemName))
							if not bt.isNear(bG.pos, 8) then
								bt.travelTo(bG.pos + _vn(0, 1.5, 0), bG.pos)
								_tkw(0.1)
							end
							if not bG.inst.Parent then
								return _T
							end
							local bI = _F
							if bG.prompt and bG.prompt.Parent and bG.prompt.Enabled then
								bI = bt.firePromptSafe(bG.prompt)
							elseif bG.part and type(firetouchinterest) == "function" then
								_pc(firetouchinterest, bH, bG.part, 0)
								_tkw(0.05)
								_pc(firetouchinterest, bH, bG.part, 1)
								bI = _T
							elseif bt.sendRemote("PickupItem", bG.inst) then
								bI = _T
							end
							bC[bG.inst] = os.clock() + 8
							if bI then
								bs.Stats.dropsCollected = (bs.Stats.dropsCollected or 0) + 1
							end
							return bI
						end
						function bw.runChestCycle()
							if not bs.Active or bt.inDetention() then
								return _F
							end
							if not bi("ChestFarm", _F) and not bi("ChestSniper", _F) then
								return _F
							end
							if not bt.acquireBusyLock("Chests") then
								return _F
							end
							local bG = _F
							local ok, bH = _pc(function()
								bw.collectChestLootUI("World")
								local bI = bw.scanWorldChests(_F)
								if #bI > 0 then
									bG = bw.openChest(bI[1])
								elseif bi("ChestServerHop", _F) then
									bt.tryServerHop("No available chests left")
								end
							end)
							bt.releaseBusyLock("Chests")
							if not ok then
								bt.setStatus("Chest error: " .. _ts(bH))
							end
							return bG
						end
						function bw.runDropsCycle()
							if not bs.Active or bt.inDetention() then
								return _F
							end
							if not bi("AutoCollectDrops", _F) then
								return _F
							end
							if not bt.acquireBusyLock("Drops") then
								return _F
							end
							local bG = _F
							local ok, bH = _pc(function()
								local bI = bw.scanNearbyDrops()
								for i = 1, _mn(#bI, 5) do
									if bw.collectSingleDrop(bI[i]) then
										bG = _T
									end
								end
							end)
							bt.releaseBusyLock("Drops")
							if not ok then
								bt.setStatus("Drops error: " .. _ts(bH))
							end
							return bG
						end
						be.runChestStep = bw.runChestCycle
						be.runDropsStep = bw.runDropsCycle
					end
					bo.Chests = bw
					local bx = {}
					do
						local by = {
							["goblet"] = _T,
							["silver ring"] = _T,
							["gold ring"] = _T,
							["gold crown"] = _T,
							["diamond ring"] = _T,
							["ruby necklace"] = _T,
							["emerald necklace"] = _T,
							["golden coin"] = _T,
							["silver coin"] = _T,
							["pearl"] = _T,
							["chalice"] = _T,
							["amulet"] = _T,
							["brooch"] = _T,
							["locket"] = _T,
							["idol"] = _T,
							["crown"] = _T,
							["silver goblet"] = _T,
							["gold goblet"] = _T,
							["gemstone"] = _T,
						}
						local bz = {
							"Doctor, Lawson",
							"Doctor, Zen",
							"Doctor, Victor",
							"Doctor, Vincent",
							"Surgeon, Dr. Rowan",
						}
						local bA = {
							["pickaxe"] = _T,
							["broom"] = _T,
							["combat"] = _T,
							["fist"] = _T,
							["wand"] = _T,
							["key"] = _T,
							["scroll of skill"] = _T,
							["scroll of mastery"] = _T,
							["scroll of renown"] = _T,
							["scroll of wisdom"] = _T,
							["harley broom schematic"] = _T,
						}
						bx.TRINKET_NAMES = by
						bx.DOCTOR_NPCS = bz
						function bx.isTrinketName(bB)
							local bC = bt.trim(_ts(bB or "")):lower()
							if by[bC] then
								return _T
							end
							for bD in _pr(by) do
								if bC:find(bD, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bx.getStorablePouchTools()
							local bp = a_ and a_:FindFirstChildOfClass("Backpack")
							local bB = {}
							if not bp then
								return bB
							end
							for _, bC in _ip(bp:GetChildren()) do
								if bC:IsA("Tool") then
									local bD = bC:FindFirstChild("CanBeStored")
									local bE = bC:GetAttribute("CanBeStored")
									local _, _, _, bF = bt.classifyItem(bC.Name, bC)
									if (bD and bD:IsA("BoolValue") and bD.Value == _T) or bE == _T or bF then
										_tin(bB, bC)
									end
								end
							end
							return bB
						end
						function bx.storePouchNow(bB)
							if not bB and bt.onActionCooldown("StorePouch") then
								return 0
							end
							local bC = bx.getStorablePouchTools()
							if #bC == 0 then
								bt.setActionCooldown("StorePouch", _tn(bi("StoreEverySeconds", 15)) or 15)
								return 0
							end
							local bD = _mx(1, _mf(_tn(bi("PouchMinThreshold", 1)) or 1))
							if not bB and #bC < bD then
								return 0
							end
							bt.setStatus(_sf("Storing %d item(s) in pouch...", #bC))
							local bE = 0
							for _, bF in _ip(bC) do
								if bF and bF.Parent then
									local ok = bt.sendRemote("ItemStorage", "Deposit", bF)
									if not ok then
										ok = bt.sendRemote("ItemStorage", "Store", bF.Name)
									end
									if ok then
										bE = bE + 1
										bs.Stats.pouchStored = (bs.Stats.pouchStored or 0) + 1
										_tkw(0.08)
									end
								end
							end
							bt.setActionCooldown("StorePouch", _tn(bi("StoreEverySeconds", 15)) or 15)
							if bE > 0 and bB then
								bt.notify("Pouch Stored", _sf("Deposited %d item(s)", bE), 2.5)
							end
							return bE
						end
						function bx.buildDestroyPlan()
							local bB = _ts(bi("AutoDestroyMode", "Keep Listed") or "Keep Listed")
							local bC = bt.parseCsvSet(bi("AutoDestroyList", "Broken Spear, Turnip's Core"))
							local bD = _ts(bi("AutoDestroyMaxRarity", "Common") or "Common")
							local bE = bt.RARITY_ORDER[bD] or 1
							local bp = a_ and a_:FindFirstChildOfClass("Backpack")
							local bF = {}
							if not bp then
								return bF, "No backpack available"
							end
							for _, bG in _ip(bp:GetChildren()) do
								if bG:IsA("Tool") then
									local bH = bG.Name:lower()
									local bI = bA[bH] == _T or bG:GetAttribute("Locked") == _T
									if not bI then
										local _, bJ = bt.classifyItem(bG.Name, bG)
										local bK = bt.RARITY_ORDER[bJ] or 1
										local bL = bC[bH] == _T
										if not bL then
											for bM in _pr(bC) do
												if bH:find(bM, 1, _T) then
													bL = _T
													break
												end
											end
										end
										local bM = _F
										if bB == "Destroy Listed Only" then
											bM = bL
										else
											bM = (not bL) and (bK <= bE)
										end
										if bM then
											_tin(bF, { tool = bG, name = bG.Name, rarity = bJ })
										end
									end
								end
							end
							local bG
							if #bF == 0 then
								bG = _sf("Destroy Plan (%s <= %s): 0 items matched", bB, bD)
							else
								local bH = {}
								for i = 1, _mn(#bF, 5) do
									_tin(bH, bF[i].name)
								end
								bG = _sf(
									"Destroy Plan (%s <= %s): %d item(s) [%s%s]",
									bB,
									bD,
									#bF,
									_tcc(bH, ", "),
									#bF > 5 and ", ..." or ""
								)
							end
							return bF, bG
						end
						function bx.executeDestroyPlan()
							if bs.DestroyRunning then
								return 0
							end
							bs.DestroyRunning = _T
							local bB = 0
							local ok, bC = _pc(function()
								local bD = bx.buildDestroyPlan()
								if #bD == 0 then
									return
								end
								bt.setStatus(_sf("Destroying %d junk item(s)...", #bD))
								local bE = bt.getHumanoid()
								for _, bF in _ip(bD) do
									local bG = bF.tool
									if bG and bG.Parent then
										local bH = bt.sendRemote("DestroyItem", bG)
											or bt.sendRemote("DropItem", bG)
											or bt.sendRemote("ItemStorage", "Destroy", bG)
										if not bH and bE then
											_pc(bE.EquipTool, bE, bG)
											_tkw(0.08)
											bH = bt.sendRemote("DestroyItem", bG.Name)
												or bt.sendRemote("DropItem", bG.Name)
										end
										if bH then
											bB = bB + 1
											bs.Stats.itemsDestroyed = (bs.Stats.itemsDestroyed or 0) + 1
										end
										_tkw(0.08)
									end
								end
							end)
							bs.DestroyRunning = _F
							if not ok then
								bt.setStatus("Destroy error: " .. _ts(bC))
							end
							return bB
						end
						function bx.getSellableTrinkets()
							local bB = {}
							local bp = a_ and a_:FindFirstChildOfClass("Backpack")
							if bp then
								for _, bC in _ip(bp:GetChildren()) do
									if bC:IsA("Tool") and bx.isTrinketName(bC.Name) then
										_tin(bB, { inst = bC, name = bC.Name, source = "Backpack" })
									end
								end
							end
							local bC = bt.getDataInst("Inventory")
							if bC then
								for _, bD in _ip(bC:GetChildren()) do
									if bx.isTrinketName(bD.Name) then
										local bE = bt.countInventoryItem(bD.Name)
										if bE > 0 then
											_tin(bB, { inst = bD, name = bD.Name, qty = bE, source = "Inventory" })
										end
									end
								end
							end
							return bB
						end
						function bx.findNearestMerchant()
							local bB = bt.getRoot()
							local bC = bB and bB.Position or nil
							local bD, bE, bF = nil, nil, math.huge
							for _, bG in _ip({ "Merchant", "Trinket", "Jeweler", "Shopkeeper" }) do
								local m, cf = bt.findNPCModel(bG, bC, nil)
								if m and cf then
									local d = bC and (cf.Position - bC).Magnitude or 0
									if d < bF then
										bF = d
										bD = m
										bE = cf
									end
								end
							end
							return bD, bE, bF
						end
						function bx.sellTrinketsNow(bB)
							if not bB and bt.onActionCooldown("SellTrinkets") then
								return 0
							end
							local bC = bx.getSellableTrinkets()
							if #bC == 0 then
								bt.setActionCooldown("SellTrinkets", 15)
								return 0
							end
							local bD, bE = bx.findNearestMerchant()
							if not bD or not bE then
								bt.setActionCooldown("SellTrinkets", 20)
								return 0
							end
							local bF = _tn(bt.getStat("Silver")) or 0
							bt.setStatus(_sf("Selling %d trinket stack(s)...", #bC))
							if not bt.isNear(bE.Position, 10) then
								bt.travelTo(bE.Position + _vn(0, 1.5, 4), bE.Position)
								_tkw(0.15)
							end
							local bG = bD:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bG and bG.Enabled then
								bt.firePromptSafe(bG)
								_tkw(0.2)
							end
							local bH = 0
							if bt.sendRemote("SellTrinkets", "All") or bt.sendRemote("SellTrinkets") then
								bH = #bC
							else
								for _, bI in _ip(bC) do
									if bt.sendRemote("SellTrinkets", bI.name) or bt.sendRemote("SellItem", bI.name) then
										bH = bH + 1
										_tkw(0.08)
									end
								end
							end
							_tkw(0.3)
							local bI = _tn(bt.getStat("Silver")) or bF
							local bJ = _mx(0, bI - bF)
							if bJ > 0 then
								bs.Stats.trinketSilver = (bs.Stats.trinketSilver or 0) + bJ
							end
							bt.setActionCooldown("SellTrinkets", 20)
							if bH > 0 and bB then
								bt.notify("Trinkets Sold", _sf("Sold %d stack(s) (+%d Silver)", bH, bJ), 3)
							end
							return bH, bJ
						end
						function bx.getActiveInjuries()
							local bB = {}
							local bC = bt.getDataInst("Injuries")
							if bC then
								for _, bD in _ip(bC:GetChildren()) do
									local bE = _T
									if bD:IsA("BoolValue") then
										bE = bD.Value == _T
									elseif bD:IsA("NumberValue") or bD:IsA("IntValue") then
										bE = (bD.Value or 0) > 0
									end
									if bE then
										_tin(bB, bD.Name)
									end
								end
								for bD, bE in _pr(bC:GetAttributes()) do
									if bE == _T or (type(bE) == "number" and bE > 0) then
										_tin(bB, bD)
									end
								end
							end
							local bD = bt.getCharacter()
							local bE = bD and bD:FindFirstChild("Injuries")
							if bE then
								for _, bF in _ip(bE:GetChildren()) do
									_tin(bB, bF.Name)
								end
							end
							return bB
						end
						function bx.findNearestDoctor()
							local bB = bt.getRoot()
							local bC = bB and bB.Position or nil
							local bD, bE, bF = nil, nil, math.huge
							for _, bG in _ip(bz) do
								local m, cf = bt.findNPCModel(bG, bC, nil)
								if m and cf then
									local d = bC and (cf.Position - bC).Magnitude or 0
									if d < bF then
										bF = d
										bD = m
										bE = cf
									end
								end
							end
							if not bD then
								local m, cf = bt.findNPCModel("Doctor", bC, nil)
								if m and cf then
									bD = m
									bE = cf
									bF = bC and (cf.Position - bC).Magnitude or 0
								end
							end
							return bD, bE, bF
						end
						function bx.cureInjuriesCycle()
							if not bs.Active or bt.onActionCooldown("CureInjuries") then
								return _F
							end
							if not bi("AutoCureInjuries", _F) then
								return _F
							end
							local bB = bx.getActiveInjuries()
							if #bB == 0 then
								return _F
							end
							local bC = _ts(bi("InjuryCureMode", "Near Doctor") or "Near Doctor")
							if bC == "Use Bandage" or bt.countInventoryItem("Bandage") > 0 then
								local bD = bt.useToolByName("Bandage")
								if bD then
									bt.setActionCooldown("CureInjuries", 4)
									bs.Stats.injuriesCured = (bs.Stats.injuriesCured or 0) + 1
									return _T
								elseif bC == "Use Bandage" then
									bt.setActionCooldown("CureInjuries", 10)
									return _F
								end
							end
							local bD, bE, bF = bx.findNearestDoctor()
							if not bD or not bE then
								bt.setActionCooldown("CureInjuries", 15)
								return _F
							end
							if bC == "Near Doctor" and bF > 24 then
								return _F
							end
							bt.setStatus(_sf("Curing %d injury(s) at %s", #bB, bD.Name))
							if bF > 9 then
								bt.travelTo(bE.Position + _vn(0, 1.5, 4), bE.Position)
								_tkw(0.15)
							end
							local bG = bD:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bG and bG.Enabled then
								bt.firePromptSafe(bG)
								_tkw(0.2)
							end
							local ok = bt.sendRemote("CureInjuries", bD)
								or bt.sendRemote("CureInjuries")
								or bt.sendRemote("DoctorHeal")
							bt.setActionCooldown("CureInjuries", 6)
							if ok then
								bs.Stats.injuriesCured = (bs.Stats.injuriesCured or 0) + 1
								return _T
							end
							return _F
						end
						be.storePouchNow = bx.storePouchNow
						be.sellTrinketsNow = bx.sellTrinketsNow
						be.executeDestroyPlan = bx.executeDestroyPlan
					end
					bo.Inventory = bx
					local by = {}
					do
						local bz = {
							"A New Beginning",
							"Getting Familiar",
							"Nature's Scent",
							"The Forge Is Hot!",
							"Heart of the Village",
							"The Overworld",
							"A New Power",
							"To Go Beyond",
							"Weapon Mastery",
							"A Helping Hand",
							"An Honest Deal",
							"Oversized Fungus",
							"Rank D",
							"Gathering the Veins",
							"Refinement",
							"Zooming",
							"Understanding Magic",
							"Building Reputation",
							"King of Arachnids",
							"Rank C",
							"Beneath the Canopy",
							"Old Roots",
							"The Secluded One",
							"Unfortunate",
							"Checkpoints",
							"Magical Power",
							"Across the Sands",
							"Life in the Dunes",
							"Desert Contracts",
							"An Ancient Problem",
							"Rank B",
							"Retired Mage",
							"The Messenger",
							"The Skull Beneath the Sands",
							"Warmth in the Cold",
							"Frostbitten Errands",
							"Magic Mentor",
							"The Relighted Souls",
							"Awakened Slumber",
							"Maximum Power!",
							"Rank A",
							"Icebound",
							"Whispers of Runeblessing",
							"Handmaidens of Frost",
							"Domain of the Monarch",
							"Living Forge",
							"Unnatural Fusion",
							"Evolution",
							"Magic's True Form",
							"Rank S",
							"Gates to Hell",
						}
						local bA = {
							["A New Beginning"] = { skip = "The tutorial: play it once yourself" },
							["Getting Familiar"] = { areas = _T },
							["Nature's Scent"] = { warp = "Wildwood Settlement" },
							["The Forge Is Hot!"] = { talk = { "Blacksmith, Dray" }, action = "forge_hot" },
							["Heart of the Village"] = {
								talk = {
									"Banker, Toshino",
									"Barber, Woody",
									"Blacksmith, Dray",
									"Blacksmith, Seraph",
									"Blacksmith, Thalara",
									"Bounty Hunter, Arrow",
									"Doctor, Zen",
									"Ex Headmaster, Malaggar",
									"Innkeeper, Thatch",
									"Jason",
									"Little Jim",
									"Merchant, Mahir",
									"Mysterious Mage",
									"The Nameless One",
									"Rose Pur",
									"The Serpent, Maria",
									"Shipwright",
									"Sophia",
									"Supplier, Oge",
									"Surgeon, Dr. Rowan",
									"Villager, Joe",
									"Wildwood Sentinal",
								},
							},
							["The Overworld"] = { side = _T },
							["A New Power"] = { act = "scroll_skill" },
							["To Go Beyond"] = { act = "upgrade_basic" },
							["Weapon Mastery"] = { act = "weapon_skill" },
							["A Helping Hand"] = { talk = { "Little Jim" }, action = "helping_hand" },
							["An Honest Deal"] = { act = "ore_deal" },
							["Oversized Fungus"] = { kill = { "Mushroom King" } },
							["Rank D"] = { level = "rank" },
							["Gathering the Veins"] = { mine = _T },
							["Refinement"] = { act = "upgrade_weapon" },
							["Zooming"] = { act = "upgrade_broom" },
							["Understanding Magic"] = { level = "mastery" },
							["Building Reputation"] = { side = _T },
							["King of Arachnids"] = { kill = { "Scorpion" } },
							["Rank C"] = { level = "rank" },
							["Beneath the Canopy"] = { gate = "Foxroot Refuge" },
							["Old Roots"] = {
								talk = { "Doctor, Lawson", "Exorcist, Maya", "Merchant, Harkin", "The Great Mage" },
							},
							["The Secluded One"] = { talk = { "The Great Mage" } },
							["Unfortunate"] = { execute = _T },
							["Checkpoints"] = { gates = _T },
							["Magical Power"] = { level = "mastery" },
							["Across the Sands"] = { gate = "Amberdune Settlement" },
							["Life in the Dunes"] = {
								talk = { "Blacksmith, Azrath", "Doctor, Vincent", "Merchant, Azim", "Zafir Dustguard" },
							},
							["Desert Contracts"] = { side = _T },
							["An Ancient Problem"] = { kill = { "Golem" } },
							["Rank B"] = { level = "rank" },
							["Retired Mage"] = { talk = { "Ex Headmaster, Malaggar" } },
							["The Messenger"] = { talk = { "August, The Gatekeeper" }, action = "messenger" },
							["The Skull Beneath the Sands"] = {
								talk = {
									"Arcanum Magister",
									"Arboretum Elder",
									"Silver Commander",
									"Syndicate Shadow",
									"Everfrost Warden",
								},
								leaders = _T,
								action = "faction_leaders",
							},
							["Warmth in the Cold"] = {
								talk = {
									"Doctor, Victor",
									"Lieutenant, Bjorn",
									"The Blizzard, Frysta",
									"Strategist, Soren",
									"The Warden",
								},
							},
							["Frostbitten Errands"] = { side = _T },
							["Magic Mentor"] = { act = "trainer_trial" },
							["The Relighted Souls"] = { statues = _T },
							["Awakened Slumber"] = { beasts = _T },
							["Maximum Power!"] = { level = "mastery" },
							["Rank A"] = { level = "rank" },
							["Icebound"] = { kill = { "Frost Drake" } },
							["Whispers of Runeblessing"] = { place = _T },
							["Handmaidens of Frost"] = { kill = { "Valkyrie" } },
							["Domain of the Monarch"] = { kill = { "Monarch of Frost" } },
							["Living Forge"] = { act = "living_forge" },
							["Unnatural Fusion"] = { act = "unnatural_fusion" },
							["Evolution"] = { level = "marks" },
							["Magic's True Form"] = { act = "true_form" },
							["Rank S"] = { level = "rank" },
							["Gates to Hell"] = { gate = "Chambers of Hell" },
						}
						local bB = {
							["Slimy Ecosystem"] = { giver = "Fisher, Sha", mobs = { "Water Slime" } },
							["Overpopulation"] = { giver = "Farmer, Tony", mobs = { "Turnip" } },
							["Rogue Elimination"] = { giver = "Leon Prott", mobs = { "Rogue" } },
							["Low Demand"] = { giver = "Villager, Joe", mobs = { "Mushooter" } },
							["Log Infestation"] = { giver = "Hunter, Rex", mobs = { "Cobra" } },
							["Knockout"] = { giver = "Adventurer, Nox", mobs = { "Sprute" } },
							["The Ravager"] = { giver = "Little Jim", mobs = { "Rogue Leader" } },
							["Academy Traitors"] = { giver = "Council Scout", mobs = { "Exiled Mage" } },
							["Adorable? Swarm"] = { giver = "Adventurer, Ash", mobs = { "Pseudoscorpion" } },
							["The Opposition"] = { giver = "Mercenary, Hawke", mobs = { "Desert Guardian" } },
							["Reclaimed Power"] = {
								giver = "Guardian, Arthur",
								mobs = { "Desert Mercenary" },
								getItem = "Guardian Horn",
							},
							["The Sound of Death"] = { giver = "Adventurer. Lionel", mobs = { "Hornet" } },
							["Spinning Earth"] = { giver = "Ex Adventurer, Burul", mobs = { "Geo" } },
							["Exotic Growth"] = { giver = "Adventurer, Lamorak", mobs = { "Cactus" } },
							["Carnivorous Plant"] = { giver = "Adventurer, Aliba", mobs = { "Plantula" } },
							["Wardens of the White Watch"] = { giver = "The Warden", mobs = { "Exalted Hunter" } },
							["Exalted Justice"] = { giver = "Frost General, Boreas", mobs = { "Valkyrie" } },
							["Whispers of the Treant"] = { giver = "Wounded Warrior", mobs = { "Treant" }, handIn = _T },
							["Mushroom Secrets"] = { giver = "Mushara", item = "Mushroom King Trophy", boss = "Mushroom King" },
							["Skull of the Scorpion"] = {
								giver = "Adventurer, Bennur",
								item = "Scorpion Trophy",
								boss = "Scorpion",
							},
							["Goblin Witness"] = { giver = "Wildwood Sentinal", item = "Goblin Trophy" },
							["Monster Hunt"] = { giver = "Adventurer, Rosetta", item = "Minotaur Trophy", boss = "Minotaur" },
							["Conquerer of Sands"] = {
								giver = "Conqueror of the Sands, Thor",
								item = "Golem Trophy",
								boss = "Golem",
							},
							["Icy Bite"] = { giver = "Adventurer, Aegis", item = "Frost Drake Trophy", boss = "Frost Drake" },
							["Flame Commandment"] = { giver = "Exorcist, Maya", item = "Ritual Demon Trophy" },
							["The Ancient Grudge"] = { giver = "Zafir Dustguard", item = "Skeleton Trophy" },
							["Primordial Beast"] = { giver = "Lieutenant, Bjorn", item = "Yeti Trophy" },
							["Fractured Injury"] = { giver = "Adventurer, Buddo", item = "Bandage" },
							["Sick Villager"] = { giver = "Sophia", item = "Lesser Health Potion" },
							["Veteran Donation"] = { giver = "Old Man, Darius", coins = 100, noTake = _T },
							["Financial Support"] = { teacher = _T, talkDone = _T, noTake = _T },
							["Charisma Check"] = { giver = "Jason", talkDone = _T, noTake = _T },
							["Lost Adventurer"] = { giver = "Adventurer, Eric", turnAt = "Adventurer, Ash", talkDone = _T },
							["Janitor Work"] = { janitor = _T, chore = "DirtyFloors" },
						}
						local bC = {
							["Order of the Silver"] = "Silver Commander",
							["Elderbloom Arcanum"] = "Arcanum Magister",
							["Umbral Syndicate"] = "Syndicate Shadow",
							["Elderbloom Arboretum"] = "Arboretum Elder",
							["Everfrost Keepers"] = "Everfrost Warden",
						}
						local bD = {
							Fire = "The Heat, Yama",
							Waters = "The Tidal, Koi",
							Lightning = "The Voltage, Rai",
							Lights = "The Bleeding Sun, Lumos",
							Darkness = "The Paranoia, Zehg",
							Ice = "The Blizzard, Frysta",
							Sands = "The Drought, Thar",
							Roks = "The Bulwark, Roxas",
							Tornegus = "The Hurricane, Zephyr",
							Graviole = "The Force, Fuji",
							Charm = "The Charming, Amara",
							Spaces = "The Constellation, Astra",
							Timez = "The Stasis, Chronos",
							Sounds = "Calliope",
							Partisans = "The Hope, Gallant",
							Muscles = "The Prototype M-1, Mash Burnedead",
						}
						local bE = {
							{ "Water Slime", "Turnip", "Mushooter", "Rogue" },
							{ "Cobra", "Sprute", "Exiled Mage", "Pseudoscorpion" },
							{ "Cactus", "Hornet", "Geo", "Desert Mercenary", "Plantula", "Desert Guardian" },
							{ "Exalted Hunter", "Valkyrie" },
						}
						local bF = _vn(4333, 471, -1632)
						local bG = _vn(-2662, -125, 2029)
						by.MAIN_QUEST_ORDER = bz
						by.MAIN_QUESTS = bA
						by.SIDE_QUESTS = bB
						by.FACTIONS = bC
						by.TRAINERS = bD
						by.LEVEL_MOBS = bE
						local function bH(bI)
							local bJ = _sf("%.1f %s", os.clock(), _ts(bI))
							_tin(bs.Quest.log, bJ)
							while #bs.Quest.log > 200 do
								_trm(bs.Quest.log, 1)
							end
						end
						function by.setQuestStatus(bI)
							local s = _ts(bI or "Idle")
							if bs.Quest.status ~= s then
								bs.Quest.status = s
								bH(s)
								bt.setStatus("Quest: " .. s)
							end
						end
						function by.findQuestEntry(bI)
							local bJ = bt.getDataInst("Quests")
							if not bJ then
								return nil, nil
							end
							for _, bK in _ip({ "MainQuests", "SideQuests", "QuestTimers" }) do
								local bL = bJ:FindFirstChild(bK)
								if bL then
									local bM = bL:FindFirstChild(bI)
									if bM then
										return bM, bK
									end
								end
							end
							return nil, nil
						end
						function by.getActiveMainQuestName()
							local bI = bt.getDataInst("Quests")
							local bJ = bI and bI:FindFirstChild("MainQuests")
							if bJ then
								for _, bK in _ip(bJ:GetChildren()) do
									local bL = bt.getValueChild(bK, "Completed", _F)
									if not bL then
										return bK.Name, bK
									end
								end
							end
							local bK = _ts(bt.getDataVal("CurrentMainQuest", "") or "")
							if #bK > 0 then
								return bK, nil
							end
							return nil, nil
						end
						function by.getQuestProgressRatio(bI)
							if not bI then
								return 0, 1, _F
							end
							local bJ = _tn(bt.getValueChild(bI, "Progress", bt.getValueChild(bI, "Amount", nil)))
							local bK = _tn(bt.getValueChild(bI, "Goal", bt.getValueChild(bI, "Required", nil)))
							local bL = bI:GetAttribute("Completed") or bt.getValueChild(bI, "Completed", _F)
							if bL == _T then
								return 1, 1, _T
							end
							if bJ and bK and bK > 0 then
								return bJ, bK, bJ >= bK
							end
							return 0, 1, _F
						end
						function by.getQuestMarkerPos(bI)
							local bJ = bt.getModuleFolder()
							local bK = bJ and bJ:FindFirstChild("Quests")
							if not bK then
								return nil
							end
							local bL = bI and bK:FindFirstChild(bI, _T) or bK:FindFirstChild("QuestMarker", _T)
							if bL and bL:IsA("CFrameValue") then
								return bL.Value.Position
							elseif bL and bL:IsA("Vector3Value") then
								return bL.Value
							end
							return nil
						end
						function by.findWaygatePrompt(bI)
							local bJ = _ts(bI or ""):lower()
							local bK = bt.getInteractables()
							local bL = bK and (bK:FindFirstChild("Waygates") or bK:FindFirstChild("Gates"))
							local bM = {}
							if bL then
								_tin(bM, bL)
							end
							_tin(bM, a9)
							for _, bN in _ip(bM) do
								for _, bO in _ip(bN:GetDescendants()) do
									if bO:IsA("ProximityPrompt") and bO.Enabled then
										local bP = _ts(bO.ObjectText or ""):lower()
										local bQ = _ts(bO.ActionText or ""):lower()
										local bR = bO.Parent and bO.Parent.Name:lower() or ""
										if
											(bJ == "" and (bP:find("waygate", 1, _T) or bR:find("waygate", 1, _T)))
											or (
												#bJ > 0 and (
													bP:find(bJ, 1, _T)
													or bQ:find(bJ, 1, _T)
													or bR:find(bJ, 1, _T)
												)
											)
										then
											return bO, bt.getWorldPos(bO.Parent)
										end
									end
								end
							end
							return nil, nil
						end
						function by.interactWithNPC(bI, bJ)
							local bK = bI
							local bL, bM = bt.findNPCModel(bK)
							if not bL or not bM then
								return _F, "NPC not loaded: " .. _ts(bK)
							end
							bt.travelTo(bM.Position + _vn(0, 1.5, 4), bM.Position)
							_tkw(0.15)
							local bN = bL:FindFirstChildWhichIsA("ProximityPrompt", _T)
							local bO = _F
							if bN and bN.Enabled then
								bO = bt.firePromptSafe(bN)
								_tkw(0.25)
							end
							if type(bJ) == "table" then
								bt.sendRemote(table.unpack(bJ))
							end
							return bO or bN == nil, nil
						end
						function by.takeOrCompleteQuest(bI, bJ, bK)
							if bJ then
								by.interactWithNPC(bJ)
							end
							local bL = bJ and _sl(1, bt.findNPCModel(bJ)) or nil
							local bM = bt.getNPCId(bL) or bJ
							if bK then
								local ok = bt.sendRemote("CompleteQuest", bI, bM) or bt.sendRemote("CompleteQuest", bI)
								return ok
							end
							local bN = bt.sendRemote("TakeQuest", bI, bM) or bt.sendRemote("TakeQuest", bI)
							return bN
						end
						function by.getEquippedMagicName()
							local bI = _ts(bt.getDataVal("Magic", bt.getDataVal("Element", "")) or "")
							return bt.trim(bI)
						end
						function by.getPlayerFaction()
							local f = _ts(bt.getDataVal("Faction", "") or "")
							return bt.trim(f)
						end
						function by.joinSelectedFaction(bI)
							local bJ = by.getPlayerFaction()
							if #bJ > 0 and bJ ~= "None" then
								return _T, bJ
							end
							local bK = _ts(bI or bi("PreferredFaction", "Order of the Silver") or "Order of the Silver")
							local bL = bC[bK] or bC["Order of the Silver"]
							by.setQuestStatus("Joining faction: " .. bK)
							by.interactWithNPC(bL)
							local ok = bt.sendRemote("FactionAction", "Join", bK) or bt.sendRemote("FactionAction", bK)
							_tkw(0.3)
							return ok, bK
						end
						function by.runScrollOfSkillStep()
							if bt.countInventoryItem("Scroll of Skill") <= 0 then
								if bt.countInventoryItem("Scroll Fragments") >= 5 then
									by.setQuestStatus("Evoking Scroll of Skill at The Great Mage")
									by.interactWithNPC("The Great Mage")
									bt.sendRemote("CraftItem", "Scroll of Skill")
									_tkw(0.3)
								else
									by.setQuestStatus("No Scroll of Skill: need 5 Scroll Fragments")
									return _F
								end
							end
							local ok = bt.useToolByName("Scroll of Skill")
							if ok then
								bt.sendRemote("LearnBasic", 1)
								_tkw(0.3)
							end
							return ok
						end
						function by.runUpgradeWeaponStep()
							local bI, bJ = bt.findNPCModel("Blacksmith, Dray")
							if not bI then
								bI, bJ = bt.findNPCModel("Blacksmith")
							end
							if bI and bJ then
								bt.travelTo(bJ.Position + _vn(0, 1.5, 4), bJ.Position)
								_tkw(0.15)
							end
							return bt.sendRemote("UpgradeWeapon") or bt.sendRemote("AscendWeapon")
						end
						function by.runUpgradeBroomStep()
							return bt.sendRemote("UpgradeBroom")
						end
						function by.runChorePrompts(bI)
							local bJ = 0
							local bK = _ts(bI or "DirtyFloors"):lower()
							local bL = bt.getInteractables()
							local bM = bL or a9
							for _, bN in _ip(bM:GetDescendants()) do
								if bN:IsA("ProximityPrompt") and bN.Enabled then
									local bO = bN.Parent and bN.Parent.Name:lower() or ""
									local bP = _ts(bN.ActionText or ""):lower()
									if
										bO:find(bK, 1, _T)
										or bO:find("dirty", 1, _T)
										or bP:find("clean", 1, _T)
										or bP:find("sweep", 1, _T)
									then
										bt.firePromptSafe(bN)
										bJ = bJ + 1
										_tkw(0.25)
										if bJ >= 4 then
											break
										end
									end
								end
							end
							return bJ > 0
						end
						function by.findMobByNames(bI)
							local bJ = bt.getRoot()
							local bK = bJ and bJ.Position or nil
							local bL = {}
							for _, bM in _ip(bI or {}) do
								bL[_ts(bM):lower()] = _T
							end
							local bM, bN, bO = nil, nil, math.huge
							local bP = {}
							for _, bQ in _ip({ "Enemies", "Mobs", "NPCs", "Monsters", "Alive" }) do
								local f = a9:FindFirstChild(bQ)
								if f then
									_tin(bP, f)
								end
							end
							_tin(bP, a9)
							for _, bQ in _ip(bP) do
								for _, bR in _ip(bQ:GetChildren()) do
									if bR:IsA("Model") and not a4:GetPlayerFromCharacter(bR) then
										local bS = bR:FindFirstChildOfClass("Humanoid")
										if bS and bS.Health > 0 then
											local bT = bR.Name:lower()
											local bU = _F
											for bV in _pr(bL) do
												if bT:find(bV, 1, _T) then
													bU = _T
													break
												end
											end
											if bU then
												local bV = bt.getWorldPos(bR)
												if bV then
													local d = bK and (bV - bK).Magnitude or 0
													if d < bO then
														bO = d
														bM = bR
														bN = bV
													end
												end
											end
										end
									end
								end
								if bM then
									return bM, bN
								end
							end
							return nil, nil
						end
						function by.farmMobTarget(bI)
							local bJ, bK = by.findMobByNames(bI)
							if not bJ or not bK then
								return _F
							end
							by.setQuestStatus("Fighting " .. bJ.Name)
							if type(be.setExternalCombatTarget) == "function" then
								be.setExternalCombatTarget(bJ)
							elseif bd then
								bd.QuestCombatTarget = bJ
							end
							if not bt.isNear(bK, 9) then
								bt.travelTo(bK + _vn(0, 2, 4), bK)
							end
							_tkw(0.2)
							return _T
						end
						function by.selectBestSideQuest()
							local bI = _ts(bi("PreferredSideQuest", "Auto") or "Auto")
							if bI ~= "Auto" and bB[bI] then
								return bI, bB[bI]
							end
							local bJ = bt.getDataInst("Quests")
							local bK = bJ and bJ:FindFirstChild("QuestTimers")
							local bL = bJ and bJ:FindFirstChild("SideQuests")
							if bL then
								for _, bM in _ip(bL:GetChildren()) do
									if bB[bM.Name] then
										return bM.Name, bB[bM.Name]
									end
								end
							end
							local bM = _tn(bt.getStat("Level")) or 1
							local bN = bE[_mc(_mf(bM / 12) + 1, 1, #bE)]
							for bO, bP in _pr(bB) do
								local bQ = bK and bK:FindFirstChild(bO) ~= nil
								if not bQ and bP.mobs and bN then
									for _, bR in _ip(bN) do
										if bP.mobs[1] == bR then
											return bO, bP
										end
									end
								end
							end
							for bO, bP in _pr(bB) do
								local bQ = bK and bK:FindFirstChild(bO) ~= nil
								if not bQ and not bP.noTake then
									return bO, bP
								end
							end
							return "Slimy Ecosystem", bB["Slimy Ecosystem"]
						end
						function by.executeSideQuestStep(bI, bJ)
							if not bJ then
								return _F
							end
							local bK, bL = by.findQuestEntry(bI)
							local _, _, bM = by.getQuestProgressRatio(bK)
							if not bK or bL == "QuestTimers" then
								if bJ.janitor then
									local bN = bt.resolveAcademyJanitor()
									by.setQuestStatus("Taking janitor chore from " .. bN)
									by.takeOrCompleteQuest(bI, bN, _F)
									return _T
								elseif bJ.teacher then
									local bN = bt.resolveAcademyTeacher()
									by.setQuestStatus("Talking to " .. bN)
									by.interactWithNPC(bN)
									bt.sendRemote("CompleteQuest", bI)
									return _T
								elseif bJ.noTake then
									by.setQuestStatus("Completing instant quest: " .. bI)
									by.takeOrCompleteQuest(bI, bJ.giver, _T)
									return _T
								else
									by.setQuestStatus("Accepting side quest: " .. bI)
									by.takeOrCompleteQuest(bI, bJ.giver, _F)
									return _T
								end
							end
							if bM or bJ.talkDone then
								local bN = bJ.turnAt or (bJ.janitor and bt.resolveAcademyJanitor()) or bJ.giver
								by.setQuestStatus("Turning in " .. bI)
								if by.takeOrCompleteQuest(bI, bN, _T) then
									bs.Quest.doneCount = (bs.Quest.doneCount or 0) + 1
								end
								return _T
							end
							if bJ.getItem and bt.countInventoryItem(bJ.getItem) <= 0 then
								bt.sendRemote("GetQuestItem", bI)
							end
							if bJ.chore then
								return by.runChorePrompts(bJ.chore)
							elseif bJ.item then
								if bt.countInventoryItem(bJ.item) > 0 then
									return by.takeOrCompleteQuest(bI, bJ.giver, _T)
								elseif bJ.boss then
									return by.farmMobTarget({ bJ.boss })
								end
							elseif bJ.mobs then
								return by.farmMobTarget(bJ.mobs)
							end
							return _F
						end
						function by.executeMainQuestStep(bI)
							local bJ = bA[bI]
							if not bJ then
								local bK = by.getQuestMarkerPos(nil)
								if bK then
									by.setQuestStatus("Following marker for " .. _ts(bI))
									bt.travelTo(bK + _vn(0, 2, 0), bK)
									return _T
								end
								return _F
							end
							bs.Quest.currentQuest = bI
							if bJ.skip then
								by.setQuestStatus(bJ.skip)
								return _F
							elseif bJ.areas then
								by.setQuestStatus("Exploring areas for Getting Familiar")
								local bK = by.getQuestMarkerPos(nil)
								if bK then
									bt.travelTo(bK + _vn(0, 2, 0), bK)
									return _T
								end
							elseif bJ.warp then
								by.setQuestStatus("Warping to " .. bJ.warp)
								local bK, bL = by.findWaygatePrompt(bJ.warp)
								if bK then
									bt.firePromptSafe(bK)
									return _T
								elseif bL then
									bt.travelTo(bL + _vn(0, 2, 0), bL)
									return _T
								end
							elseif bJ.gate then
								by.setQuestStatus("Unlocking waygate: " .. bJ.gate)
								local bK = by.findWaygatePrompt(bJ.gate)
								if bK then
									return bt.firePromptSafe(bK)
								end
							elseif bJ.gates then
								by.setQuestStatus("Checking nearby Waygates")
								local bK = by.findWaygatePrompt("")
								if bK then
									return bt.firePromptSafe(bK)
								end
							elseif bJ.side then
								local bK, bL = by.selectBestSideQuest()
								return by.executeSideQuestStep(bK, bL)
							elseif bJ.mine then
								bs.Quest.needMining = _T
								by.setQuestStatus("Mining ores for " .. bI)
								if bo.Mining and bo.Mining.runMiningCycle then
									return bo.Mining.runMiningCycle()
								end
							elseif bJ.kill then
								return by.farmMobTarget(bJ.kill)
							elseif bJ.leaders then
								by.joinSelectedFaction()
								if bJ.talk then
									for _, bK in _ip(bJ.talk) do
										by.interactWithNPC(bK)
									end
								end
								return _T
							elseif bJ.talk then
								for _, bK in _ip(bJ.talk) do
									by.setQuestStatus("Talking to " .. bK)
									by.interactWithNPC(bK)
								end
								if bJ.action == "forge_hot" then
									bt.sendRemote("CompleteQuest", "The Forge Is Hot!")
								end
								return _T
							elseif bJ.act == "scroll_skill" then
								return by.runScrollOfSkillStep()
							elseif bJ.act == "upgrade_weapon" then
								return by.runUpgradeWeaponStep()
							elseif bJ.act == "upgrade_broom" then
								return by.runUpgradeBroomStep()
							elseif bJ.act == "ore_deal" then
								if bo.Mining and bo.Mining.executeOreExchangeAtOge then
									return bo.Mining.executeOreExchangeAtOge()
								end
							elseif bJ.act == "trainer_trial" then
								local bK = by.getEquippedMagicName()
								local bL = bD[bK]
								if bL then
									by.setQuestStatus("Starting trainer trial at " .. bL)
									by.interactWithNPC(bL, { "SetupTrainerTrial", bK })
									return _T
								end
							elseif bJ.act == "living_forge" then
								if bq.Forge and bq.Forge.runLivingForgeCycle then
									return bq.Forge.runLivingForgeCycle()
								end
							elseif bJ.place then
								by.setQuestStatus("Travelling to Runeblessing Altar")
								bt.travelTo(bG + _vn(0, 2, 0), bG)
								return _T
							elseif bJ.execute then
								by.setQuestStatus("Travelling to Plague site")
								bt.travelTo(bF + _vn(0, 2, 0), bF)
								return _T
							elseif bJ.level then
								local bK = _tn(bt.getStat("Level")) or 1
								local bL = _mc(_mf(bK / 12) + 1, 1, #bE)
								by.setQuestStatus("Grinding " .. _ts(bJ.level) .. " requirement")
								return by.farmMobTarget(bE[bL])
							end
							return _F
						end
						function by.runMainQuestCycle()
							if not bs.Active or bt.inDetention() then
								return _F
							end
							if not bi("AutoMainQuest", _F) then
								bs.Quest.needMining = _F
								return _F
							end
							if not bt.acquireBusyLock("MainQuest") then
								return _F
							end
							local bI = _F
							local ok, bJ = _pc(function()
								local bK = by.getActiveMainQuestName()
								if bK then
									bI = by.executeMainQuestStep(bK)
								else
									by.setQuestStatus("No active Main Quest found")
								end
							end)
							bt.releaseBusyLock("MainQuest")
							if not ok then
								by.setQuestStatus("Main Quest error: " .. _ts(bJ))
							end
							return bI
						end
						function by.runSideQuestCycle()
							if not bs.Active or bt.inDetention() then
								return _F
							end
							if not bi("AutoSideQuests", _F) then
								return _F
							end
							if not bt.acquireBusyLock("SideQuest") then
								return _F
							end
							local bI = _F
							local ok, bJ = _pc(function()
								local bK, bL = by.selectBestSideQuest()
								bs.Quest.lastSideQuest = bK
								bI = by.executeSideQuestStep(bK, bL)
							end)
							bt.releaseBusyLock("SideQuest")
							if not ok then
								by.setQuestStatus("Side Quest error: " .. _ts(bJ))
							end
							return bI
						end
						function by.runGuildHuntCycle()
							if not bs.Active or bt.inDetention() or bt.onActionCooldown("GuildHunt") then
								return _F
							end
							if not bi("AutoGuildHunts", _F) then
								return _F
							end
							if not bt.acquireBusyLock("GuildHunt") then
								return _F
							end
							local bI = _F
							local ok, bJ = _pc(function()
								local bK, bL = bt.findNPCModel("Bounty Hunter, Arrow")
								if not bK then
									bK, bL = bt.findNPCModel("Guild")
								end
								if bK and bL and not bt.isNear(bL.Position, 10) then
									bt.travelTo(bL.Position + _vn(0, 1.5, 4), bL.Position)
									_tkw(0.15)
								end
								local bM = bt.sendRemote("GuildHuntAction", "Take")
									or bt.sendRemote("GuildHuntAction", "Claim")
									or bt.sendRemote("GuildHuntAction")
								if bM then
									bs.Quest.guildDoneCount = (bs.Quest.guildDoneCount or 0) + 1
									bI = _T
								end
								bt.setActionCooldown("GuildHunt", 12)
							end)
							bt.releaseBusyLock("GuildHunt")
							if not ok then
								by.setQuestStatus("Guild Hunt error: " .. _ts(bJ))
							end
							return bI
						end
						be.runMainQuestStep = by.runMainQuestCycle
						be.runSideQuestStep = by.runSideQuestCycle
						be.runGuildHuntStep = by.runGuildHuntCycle
					end
					bq.Quests = by
					local bz = {}
					local bA = {}
					do
						local bB = {
							Forest = { name = "Forest", minRank = "Rank E", minLevel = 1, key = "Withered Key", boss = "Treant" },
							Desert = {
								name = "Desert",
								minRank = "Rank D",
								minLevel = 15,
								key = "Desert Key",
								boss = "Ancient Golem",
							},
							Tundra = {
								name = "Tundra",
								minRank = "Rank C",
								minLevel = 30,
								key = "Frost Key",
								boss = "Monarch of Frost",
							},
						}
						local bC = {
							{
								name = "Obsidian",
								npc = "God of Forge",
								costItem = "Coal",
								costQty = 99,
								remoteArg = "ObsidianExchange",
							},
							{ name = "Key", npc = "Blacksmith, Dray", costItem = "Iron Ore", costQty = 3, remoteName = "CraftItem" },
							{
								name = "Withered Key",
								npc = "Blacksmith, Dray",
								costItem = "Coal",
								costQty = 5,
								remoteName = "CraftItem",
							},
							{
								name = "Desert Key",
								npc = "Blacksmith, Azrath",
								costItem = "Gold Ore",
								costQty = 5,
								remoteName = "CraftItem",
							},
							{
								name = "Frost Key",
								npc = "Blacksmith, Seraph",
								costItem = "Manarite Ore",
								costQty = 5,
								remoteName = "CraftItem",
							},
						}
						local bD = _vn(-3214, 603, -4055)
						local bE = 0
						bz.EXPEDITION_DEFS = bB
						bA.FORGE_RECIPES = bC
						function bz.hookExpeditionCFX()
							if bs.Expedition.cfxHooked then
								return _T
							end
							bs.Expedition.cfxHooked = _T
							local bF = bt.getModuleFolder()
							local bG = bF and bF:FindFirstChild("Misc")
							local bH = bG and bG:FindFirstChild("ExpeditionModule")
							local bI = bH and bH:FindFirstChild("CFX")
							if not bI then
								bI = bt.findRemote("RequestCFX")
							end
							if bI and bI:IsA("RemoteEvent") then
								bs.Expedition.cfxConn = bI.OnClientEvent:Connect(function(bJ, bK)
									bs.Expedition.event = _ts(bJ or "")
									if type(bK) == "table" and bK.room then
										bs.Expedition.activeRoom = bK.room
									elseif type(bJ) == "string" and bJ:lower():find("complete", 1, _T) then
										bs.Expedition.completedCount = (bs.Expedition.completedCount or 0) + 1
										bs.Expedition.endsAt = os.clock()
									elseif type(bJ) == "string" and bJ:lower():find("fail", 1, _T) then
										bs.Expedition.failedCount = (bs.Expedition.failedCount or 0) + 1
										bs.Expedition.endsAt = os.clock()
									end
								end)
								_tin(bs.Conns, bs.Expedition.cfxConn)
								return _T
							end
							return _F
						end
						function bz.clearExpeditionMarkers()
							bt.sendRemote("ClearExpeditionMarkers")
							bt.sendRemote("ClearAllExpeditionMarkers")
						end
						function bz.isInExpedition()
							if a_ and a_:GetAttribute("InExpedition") == _T then
								return _T
							end
							if bt.getDataVal("InExpedition", _F) == _T then
								return _T
							end
							if a9:FindFirstChild("Expedition") or a9:FindFirstChild("ExpeditionRoom") then
								return _T
							end
							for _, bF in _ip(a9:GetChildren()) do
								if
									bF:IsA("Model")
									and (
										bF:GetAttribute("ExpeditionMob") == _T
										or bF:GetAttribute("ExpeditionChampion") == _T
										or bF:GetAttribute("ExpeditionElite") == _T
									)
								then
									return _T
								end
							end
							return _F
						end
						function bz.isInParty()
							local bF = bt.getDataInst("Party")
							if bF and (#bF:GetChildren() > 0 or bF:GetAttribute("PartyId") ~= nil) then
								return _T
							end
							if a_ and a_:GetAttribute("PartyId") ~= nil then
								return _T
							end
							local pg = a_ and a_:FindFirstChildOfClass("PlayerGui")
							local bG = pg and pg:FindFirstChild("PartyUI")
							if bG and bG.Enabled then
								return _T
							end
							return _F
						end
						function bz.ensureSoloParty()
							if bz.isInParty() then
								return _T
							end
							bt.setStatus("Creating expedition party...")
							local bF = bt.sendRemote("CreateParty")
								or bt.sendRemote("PartyAction", "Create")
								or bt.sendRemote("InviteParty", a_ and a_.Name or "")
							_tkw(0.25)
							return bF or bz.isInParty()
						end
						function bz.pickEligibleExpedition()
							local bF = bi("ExpeditionPicks", bn)
							local bG = {}
							if type(bF) == "string" then
								if bF == "RANDOM EXPEDITION" then
									for _, bH in _ip(bn) do
										_tin(bG, bH)
									end
								elseif bB[bF] then
									_tin(bG, bF)
								end
							elseif type(bF) == "table" then
								for k, v in _pr(bF) do
									if type(k) == "string" and v == _T then
										if k == "RANDOM EXPEDITION" then
											for _, bH in _ip(bn) do
												_tin(bG, bH)
											end
										elseif bB[k] then
											_tin(bG, k)
										end
									elseif type(v) == "string" and bB[v] then
										_tin(bG, v)
									end
								end
							end
							if #bG == 0 then
								bG = { "Forest" }
							end
							local bH = _ts(bt.getStat("Rank") or "Rank E")
							local bI = bt.RANK_ORDER[bH] or 1
							local bJ = _tn(bt.getStat("Level")) or 1
							local bK = {}
							for _, bL in _ip(bG) do
								local bM = bB[bL]
								if bM then
									local bN = bt.RANK_ORDER[bM.minRank] or 1
									if bI >= bN and bJ >= (bM.minLevel or 1) then
										_tin(bK, bL)
									end
								end
							end
							if #bK == 0 then
								return bG[1]
							end
							if
								bi("ExpeditionRandomPick", _F) or (type(bF) == "string" and bF == "RANDOM EXPEDITION")
							then
								bE = (bE % #bK) + 1
								return bK[bE]
							end
							return bK[1]
						end
						function bz.findExpeditionTarget()
							local bF = bt.getRoot()
							local bG = bF and bF.Position or nil
							local bH, bI, bJ = nil, math.huge, 0
							local bK = {}
							for _, bL in _ip({ "Expedition", "ExpeditionRoom", "Enemies", "Mobs", "Alive" }) do
								local f = a9:FindFirstChild(bL)
								if f then
									_tin(bK, f)
								end
							end
							_tin(bK, a9)
							for _, bL in _ip(bK) do
								for _, bM in _ip(bL:GetChildren()) do
									if bM:IsA("Model") and not a4:GetPlayerFromCharacter(bM) then
										local bN = bM:GetAttribute("ExpeditionMob") == _T
											or bM:GetAttribute("ExpeditionChampion") == _T
											or bM:GetAttribute("ExpeditionElite") == _T
											or bL ~= a9
										if bN then
											local bO = bM:FindFirstChildOfClass("Humanoid")
											if bO and bO.Health > 0 then
												local bP = bt.getWorldPos(bM)
												if bP then
													local bQ = 1
													if bM:GetAttribute("ExpeditionChampion") == _T then
														bQ = 3
													elseif bM:GetAttribute("ExpeditionElite") == _T then
														bQ = 2
													end
													local d = bG and (bP - bG).Magnitude or 0
													if bQ > bJ or (bQ == bJ and d < bI) then
														bJ = bQ
														bI = d
														bH = bM
													end
												end
											end
										end
									end
								end
								if bH then
									break
								end
							end
							if bH then
								return "Mob", bH, bt.getWorldPos(bH), bJ
							end
							local bL = a9:FindFirstChild("ObjectivePoint", _T)
							if bL then
								return "Objective", bL, bt.getWorldPos(bL), 0
							end
							return nil, nil, nil, 0
						end
						function bz.runActiveExpeditionRoom()
							local bF, bG, bH, bI = bz.findExpeditionTarget()
							if bF == "Mob" and bG and bH then
								local bJ = bI == 3 and "Champion" or (bI == 2 and "Elite" or "Mob")
								bt.setStatus(_sf("Expedition: Fighting %s (%s)", bG.Name, bJ))
								if type(be.setExternalCombatTarget) == "function" then
									be.setExternalCombatTarget(bG)
								elseif bd then
									bd.QuestCombatTarget = bG
								end
								if not bt.isNear(bH, 10) then
									bt.travelTo(bH + _vn(0, 2, 4), bH)
								end
								_tkw(0.2)
								return _T
							elseif bF == "Objective" and bG and bH then
								bt.setStatus("Expedition: Advancing to ObjectivePoint")
								bt.travelTo(bH + _vn(0, 2, 0), bH)
								local bJ = bG:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if bJ and bJ.Enabled then
									bt.firePromptSafe(bJ)
								end
								_tkw(0.25)
								return _T
							end
							if bo.Chests and bo.Chests.scanWorldChests then
								local bJ = bo.Chests.scanWorldChests(_T)
								if #bJ > 0 then
									bt.setStatus("Expedition: Looting end chest")
									return bo.Chests.openChest(bJ[1])
								end
							end
							if bi("ExpeditionReplay", _T) and not bt.onActionCooldown("ExpReplay") then
								bt.setActionCooldown("ExpReplay", 8)
								bt.sendRemote("ReplayExpedition")
								bt.sendRemote("ExpeditionAction", "Replay")
								bz.clearExpeditionMarkers()
							end
							return _F
						end
						function bz.queueExpeditionAtShipwright(bF)
							if bt.onActionCooldown("QueueExpedition") then
								return _F
							end
							local bG, bH = bt.findNPCModel("Shipwright")
							if not bG or not bH then
								bt.setActionCooldown("QueueExpedition", 10)
								bt.setStatus("Expedition: Shipwright not loaded")
								return _F
							end
							if bi("AutoCreateExpParty", _T) then
								bz.ensureSoloParty()
							end
							bt.setStatus("Queueing Expedition: " .. _ts(bF))
							if not bt.isNear(bH.Position, 10) then
								bt.travelTo(bH.Position + _vn(0, 1.5, 4), bH.Position)
								_tkw(0.15)
							end
							local bI = bG:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bI and bI.Enabled then
								bt.firePromptSafe(bI)
								_tkw(0.25)
							end
							local ok = bt.sendRemote("StartExpedition", bF)
								or bt.sendRemote("ExpeditionAction", "Start", bF)
								or bt.sendRemote("RequestCFX", "StartExpedition", bF)
							bt.setActionCooldown("QueueExpedition", 8)
							if ok then
								bs.Expedition.run = bF
								bs.Expedition.joinedRun = os.clock()
							end
							return ok
						end
						function bz.runExpeditionCycle()
							if not bs.Active or bt.inDetention() then
								return _F
							end
							if not bi("AutoExpedition", _F) then
								return _F
							end
							bz.hookExpeditionCFX()
							if not bt.acquireBusyLock("Expedition") then
								return _F
							end
							local bF = _F
							local ok, bG = _pc(function()
								if bz.isInExpedition() then
									bF = bz.runActiveExpeditionRoom()
								else
									local bH = bz.pickEligibleExpedition()
									bF = bz.queueExpeditionAtShipwright(bH)
								end
							end)
							bt.releaseBusyLock("Expedition")
							if not ok then
								bt.setStatus("Expedition error: " .. _ts(bG))
							end
							return bF
						end
						function bA.runLivingForgeCycle()
							if not bs.Active or bt.inDetention() then
								return _F
							end
							if not bi("AutoLivingForge", _F) then
								bs.Forge.active = _F
								return _F
							end
							if os.clock() - (bs.Forge.lastAttemptAt or 0) < 4 then
								return _F
							end
							local bF = bt.countInventoryItem("Coal")
							if bF < 99 then
								bs.Forge.active = _F
								bt.setStatus(_sf("Living Forge: Need 99 Coal (%d/99)", bF))
								return _F
							end
							if not bt.acquireBusyLock("LivingForge") then
								return _F
							end
							bs.Forge.active = _T
							bs.Forge.lastAttemptAt = os.clock()
							local bG = _F
							local ok, bH = _pc(function()
								local bI, bJ = bt.findNPCModel("God of Forge")
								local bK = bJ and bJ.Position or bD
								bt.setStatus("Living Forge: Exchanging 99 Coal -> Obsidian")
								if not bt.isNear(bK, 10) then
									bt.travelTo(bK + _vn(0, 1.5, 4), bK)
									_tkw(0.2)
								end
								if not bI then
									bI, bJ = bt.findNPCModel("God of Forge")
								end
								if bI then
									local bL = bI:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if bL and bL.Enabled then
										bt.firePromptSafe(bL)
										_tkw(0.2)
									end
								end
								local bL = bt.countInventoryItem("Obsidian")
								local bM = bt.sendRemote("ExchangeOre", 2, "ObsidianExchange")
									or bt.sendRemote("ExchangeOre", "ObsidianExchange")
								if bM then
									_tkw(0.35)
									local bN = bt.countInventoryItem("Obsidian")
									if bN > bL then
										bG = _T
										bs.Forge.forgedCount = (bs.Forge.forgedCount or 0) + (bN - bL)
										bt.notify("Living Forge", "Forged Obsidian from 99 Coal", 3)
									else
										bG = _T
										bs.Forge.forgedCount = (bs.Forge.forgedCount or 0) + 1
									end
								else
									local bN = bt.recordActionFailure("LivingForge", "ObsidianExchange failed")
									bt.setStatus(bN)
								end
							end)
							bt.releaseBusyLock("LivingForge")
							if not ok then
								bt.setStatus("Living Forge error: " .. _ts(bH))
							end
							return bG
						end
						function bA.craftRecipe(bF, bG)
							local bH = _ts(bF or "Key")
							local bI = _mx(1, _mf(_tn(bG) or 1))
							if bH == "Obsidian" then
								return bA.runLivingForgeCycle()
							end
							local bJ = 0
							for _ = 1, bI do
								local ok = bt.sendRemote("CraftItem", bH, 1) or bt.sendRemote("CraftItem", bH)
								if not ok then
									break
								end
								bJ = bJ + 1
								bs.Forge.forgedCount = (bs.Forge.forgedCount or 0) + 1
								_tkw(0.25)
							end
							return bJ > 0, bJ
						end
						be.runExpeditionStep = bz.runExpeditionCycle
						be.runLivingForgeStep = bA.runLivingForgeCycle
					end
					bq.Expeditions = bz
					bq.Forge = bA
					do
						local function bB(bC)
							if not ba or not ba.Options then
								return _F
							end
							return ba.Options[bC] == nil and (not ba.Toggles or ba.Toggles[bC] == nil)
						end
						local function bC(bD, bE)
							if bd[bD] == nil then
								bd[bD] = bE
							end
						end
						if bc.FarmMine and type(bc.FarmMine.AddGroupbox) == "function" then
							local bD = bB("PrioritizeRareOres") or bB("NotifyRareOres") or bB("OreExchangeDeal")
							if bD then
								local bE = bc.FarmMine:AddGroupbox("Mining & Exchange Extras", "pickaxe")
								if bB("PrioritizeRareOres") then
									bC("PrioritizeRareOres", _T)
									bE:AddToggle("PrioritizeRareOres", {
										Text = "Prioritize Rare Ores",
										Description = "Mine Ruby, Emerald, Diamond, Manarite, and Obsidian before common ores",
										Default = _T,
										Callback = function(bF)
											bd.PrioritizeRareOres = bF
										end,
									})
								end
								if bB("NotifyRareOres") then
									bC("NotifyRareOres", _T)
									bE:AddToggle("NotifyRareOres", {
										Text = "Rare Ore Alerts",
										Description = "Notify when rare ores or Obsidian nodes stream nearby",
										Default = _T,
										Callback = function(bF)
											bd.NotifyRareOres = bF
										end,
									})
								end
								if bB("OreExchangeDeal") then
									bC("OreExchangeDeal", "Auto")
									bE:AddDropdown("OreExchangeDeal", {
										Text = "Oge Exchange Deal",
										Description = "Select preferred ore conversion deal at Oge",
										Values = {
											"Auto",
											"2 Wood -> 1 Coal",
											"5 Copper -> 1 Ruby",
											"5 Iron -> 1 Emerald",
											"5 Gold -> 1 Diamond",
										},
										Default = "Auto",
										Callback = function(bF)
											bd.OreExchangeDeal = bF
										end,
									})
								end
								bs.Labels.mineStats = bE:AddLabel("Mined: 0 (0 Rare) | Plants: 0 | Keys: 0")
								bE:AddButton({
									Text = "Exchange Ores Now",
									Description = "Travel to Oge and run the selected ore exchange deal",
									Callback = function()
										_tks(bu.executeOreExchangeAtOge)
									end,
								})
								bE:AddButton({
									Text = "Craft Key Now",
									Description = "Craft Keys using Iron Ore from your inventory",
									Callback = function()
										_tks(bu.craftKeysFromIron, 3)
									end,
								})
							end
						end
						if bc.FarmChests and type(bc.FarmChests.AddGroupbox) == "function" then
							local bD = bB("ChestSniper")
								or bB("AppraiseChests")
								or bB("MinLootRarity")
								or bB("ChestServerHop")
							if bD then
								local bE = bc.FarmChests:AddGroupbox("Chest Sniper & Loot Filters", "gem")
								if bB("ChestSniper") then
									bC("ChestSniper", _F)
									bE:AddToggle("ChestSniper", {
										Text = "Chest Sniper (Rarest First)",
										Description = "Prioritize Event, Treant, Legendary, and Epic chests regardless of distance",
										Default = _F,
										Callback = function(bF)
											bd.ChestSniper = bF
										end,
									})
								end
								if bB("PrioritizeRareChests") then
									bC("PrioritizeRareChests", _T)
									bE:AddToggle("PrioritizeRareChests", {
										Text = "Prioritize Higher Tiers",
										Description = "Prefer higher chest tiers when multiple chests are loaded",
										Default = _T,
										Callback = function(bF)
											bd.PrioritizeRareChests = bF
										end,
									})
								end
								if bB("AppraiseChests") then
									bC("AppraiseChests", _F)
									bE:AddToggle("AppraiseChests", {
										Text = "Appraise Chests Before Opening",
										Description = "Send AppraiseChest before unlocking eligible chests",
										Default = _F,
										Callback = function(bF)
											bd.AppraiseChests = bF
										end,
									})
								end
								if bB("AutoBuyKeys") then
									bC("AutoBuyKeys", _F)
									bE:AddToggle("AutoBuyKeys", {
										Text = "Auto Buy Missing Keys",
										Description = "Purchase Keys from nearby Merchant if crafting materials run low",
										Default = _F,
										Callback = function(bF)
											bd.AutoBuyKeys = bF
										end,
									})
								end
								if bB("ChestServerHop") then
									bC("ChestServerHop", _F)
									bE:AddToggle("ChestServerHop", {
										Text = "Server Hop When Chests Empty",
										Description = "Safely server hop when no matching chests remain",
										Default = _F,
										Callback = function(bF)
											bd.ChestServerHop = bF
										end,
									})
								end
								if bB("MinLootRarity") then
									bC("MinLootRarity", "Common")
									bE:AddDropdown("MinLootRarity", {
										Text = "Minimum Loot Rarity",
										Description = "Ignore chest UI cards and world drops below this rarity",
										Values = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" },
										Default = "Common",
										Callback = function(bF)
											bd.MinLootRarity = bF
										end,
									})
								end
								if bB("DropCollectRadius") then
									bC("DropCollectRadius", 120)
									bE:AddSlider("DropCollectRadius", {
										Text = "Drop Collect Radius",
										Default = 120,
										Min = 20,
										Max = 400,
										Decimals = 0,
										Suffix = " studs",
										Callback = function(bF)
											bd.DropCollectRadius = bF
										end,
									})
								end
								bs.Labels.chestHistory = bE:AddLabel("Chests: 0 | Drops: 0 | History: (empty)")
							end
							local bE = bB("AutoSellTrinkets") or bB("AutoDestroyJunk") or bB("InjuryCureMode")
							if bE then
								local bF = bc.FarmChests:AddGroupbox("Inventory, Junk & Injuries", "package")
								if bB("PouchMinThreshold") then
									bC("PouchMinThreshold", 1)
									bF:AddSlider("PouchMinThreshold", {
										Text = "Min Storable Items To Deposit",
										Default = 1,
										Min = 1,
										Max = 15,
										Decimals = 0,
										Suffix = " items",
										Callback = function(bG)
											bd.PouchMinThreshold = bG
										end,
									})
								end
								if bB("AutoSellTrinkets") then
									bC("AutoSellTrinkets", _F)
									bF:AddToggle("AutoSellTrinkets", {
										Text = "Auto Sell Trinkets",
										Description = "Periodically sell collected trinkets to the nearest merchant",
										Default = _F,
										Callback = function(bG)
											bd.AutoSellTrinkets = bG
										end,
									})
								end
								if bB("AutoDestroyJunk") then
									bC("AutoDestroyJunk", _F)
									bF:AddToggle("AutoDestroyJunk", {
										Text = "Auto Destroy Junk",
										Description = "Automatically clean backpack items matching the destroy filter",
										Default = _F,
										Callback = function(bG)
											bd.AutoDestroyJunk = bG
										end,
									})
								end
								if bB("AutoDestroyMode") then
									bC("AutoDestroyMode", "Keep Listed")
									bF:AddDropdown("AutoDestroyMode", {
										Text = "Destroy Filter Mode",
										Values = { "Keep Listed", "Destroy Listed Only" },
										Default = "Keep Listed",
										Callback = function(bG)
											bd.AutoDestroyMode = bG
										end,
									})
								end
								if bB("AutoDestroyMaxRarity") then
									bC("AutoDestroyMaxRarity", "Common")
									bF:AddDropdown("AutoDestroyMaxRarity", {
										Text = "Max Rarity To Destroy",
										Values = { "Common", "Uncommon", "Rare" },
										Default = "Common",
										Callback = function(bG)
											bd.AutoDestroyMaxRarity = bG
										end,
									})
								end
								if bB("AutoDestroyList") then
									bC("AutoDestroyList", "Broken Spear, Turnip's Core")
									bF:AddInput("AutoDestroyList", {
										Text = "Filter Item List (CSV)",
										Default = "Broken Spear, Turnip's Core",
										Placeholder = "Comma-separated item names...",
										Callback = function(bG)
											bd.AutoDestroyList = bG
											if bs.Labels.destroyPlan then
												local _, bH = bx.buildDestroyPlan()
												bs.Labels.destroyPlan:SetText(bH)
											end
										end,
									})
								end
								if bB("InjuryCureMode") then
									bC("InjuryCureMode", "Near Doctor")
									bF:AddDropdown("InjuryCureMode", {
										Text = "Injury Cure Mode",
										Values = { "Near Doctor", "Anywhere", "Use Bandage" },
										Default = "Near Doctor",
										Callback = function(bG)
											bd.InjuryCureMode = bG
										end,
									})
								end
								bs.Labels.destroyPlan = bF:AddLabel("Destroy Plan: Ready")
								bF:AddButton({
									Text = "Store Pouch Now",
									Description = "Deposit all storable items from backpack right now",
									Callback = function()
										_tks(bx.storePouchNow, _T)
									end,
								})
								bF:AddButton({
									Text = "Sell Trinkets Now",
									Description = "Travel to nearest merchant and sell all trinkets",
									Callback = function()
										_tks(bx.sellTrinketsNow, _T)
									end,
								})
								bF:AddButton({
									Text = "Preview & Destroy Junk",
									Description = "Refresh preview and destroy matched junk items",
									Callback = function()
										_tks(function()
											local _, bG = bx.buildDestroyPlan()
											if bs.Labels.destroyPlan then
												bs.Labels.destroyPlan:SetText(bG)
											end
											bx.executeDestroyPlan()
										end)
									end,
								})
							end
						end
						if bc.ProgQuests and type(bc.ProgQuests.AddGroupbox) == "function" then
							local bD = bB("PreferredSideQuest") or bB("PreferredFaction")
							if bD then
								local bE = bc.ProgQuests:AddGroupbox("Quest Routing & Factions", "scroll-text")
								if bB("PreferredSideQuest") then
									bC("PreferredSideQuest", "Auto")
									local bF = { "Auto" }
									for bG in _pr(by.SIDE_QUESTS) do
										_tin(bF, bG)
									end
									table.sort(bF, function(a, b)
										if a == "Auto" then
											return _T
										elseif b == "Auto" then
											return _F
										end
										return a < b
									end)
									bE:AddDropdown("PreferredSideQuest", {
										Text = "Side Quest Target",
										Description = "Auto picks level-appropriate side quests; or pin one quest",
										Values = bF,
										Default = "Auto",
										Callback = function(bG)
											bd.PreferredSideQuest = bG
										end,
									})
								end
								if bB("PreferredFaction") then
									bC("PreferredFaction", "Order of the Silver")
									local bF = {}
									for bG in _pr(by.FACTIONS) do
										_tin(bF, bG)
									end
									table.sort(bF)
									bE:AddDropdown("PreferredFaction", {
										Text = "Preferred Faction",
										Values = bF,
										Default = "Order of the Silver",
										Callback = function(bG)
											bd.PreferredFaction = bG
										end,
									})
								end
								bs.Labels.questStatus = bE:AddLabel("Quest: Idle | Side Done: 0 | Guild: 0")
								bE:AddButton({
									Text = "Join Selected Faction",
									Description = "Talk to the selected faction leader and join",
									Callback = function()
										_tks(by.joinSelectedFaction)
									end,
								})
							end
						end
						if bc.ProgExp and type(bc.ProgExp.AddGroupbox) == "function" then
							local bD = bB("ExpeditionReplay")
								or bB("AutoCreateExpParty")
								or bB("ExpeditionRandomPick")
								or bB("ForgeRecipePick")
							if bD then
								local bE = bc.ProgExp:AddGroupbox("Expedition & Forge Extras", "compass")
								if bB("ExpeditionReplay") then
									bC("ExpeditionReplay", _T)
									bE:AddToggle("ExpeditionReplay", {
										Text = "Auto Replay Expedition",
										Description = "Queue next run immediately after clearing or looting boss chest",
										Default = _T,
										Callback = function(bF)
											bd.ExpeditionReplay = bF
										end,
									})
								end
								if bB("AutoCreateExpParty") then
									bC("AutoCreateExpParty", _T)
									bE:AddToggle("AutoCreateExpParty", {
										Text = "Ensure Solo Party",
										Description = "Create a solo party before talking to Shipwright",
										Default = _T,
										Callback = function(bF)
											bd.AutoCreateExpParty = bF
										end,
									})
								end
								if bB("ExpeditionRandomPick") then
									bC("ExpeditionRandomPick", _F)
									bE:AddToggle("ExpeditionRandomPick", {
										Text = "Cycle Eligible Expeditions",
										Description = "Rotate through unlocked expeditions instead of repeating the first pick",
										Default = _F,
										Callback = function(bF)
											bd.ExpeditionRandomPick = bF
										end,
									})
								end
								if bB("ForgeRecipePick") then
									bC("ForgeRecipePick", "Key")
									bE:AddDropdown("ForgeRecipePick", {
										Text = "Quick Forge Recipe",
										Values = { "Key", "Withered Key", "Desert Key", "Frost Key", "Obsidian" },
										Default = "Key",
										Callback = function(bF)
											bd.ForgeRecipePick = bF
										end,
									})
								end
								bs.Labels.expForgeStatus = bE:AddLabel("Expeditions: 0 | Forged: 0 | Coal: 0/99")
								bE:AddButton({
									Text = "Craft Selected Recipe",
									Description = "Craft one item using the selected Forge recipe",
									Callback = function()
										_tks(bA.craftRecipe, bi("ForgeRecipePick", "Key"), 1)
									end,
								})
							end
						end
						local bD = { gathering = _F, inventory = _F, quests = _F, expedition = _F }
						local bE = { gathering = 0, inventory = 0, quests = 0, expedition = 0, telemetry = 0 }
						local function bF(bG, fn)
							if type(S.StepHooks) == "table" then
								_tin(S.StepHooks, { name = bG, fn = fn })
							end
						end
						bF("Mod03_GatheringAndChests", function()
							if not bs.Active then
								return
							end
							local bG = os.clock()
							if bD.gathering or bG < bE.gathering then
								return
							end
							if
								bi("ChestSniper", _F)
								or bi("AppraiseChests", _F)
								or bi("ChestServerHop", _F)
								or bi("AutoExchange", _F)
								or bi("AutoCraftKeys", _F)
							then
								bD.gathering = _T
								bE.gathering = bG + 0.6
								_tks(function()
									_pc(function()
										if bi("ChestSniper", _F) then
											bw.runChestCycle()
										end
										if bi("AutoCollectDrops", _F) then
											bw.runDropsCycle()
										end
										if bi("AutoCraftKeys", _F) then
											bu.craftKeysFromIron(1)
										end
										if bi("AutoExchange", _F) then
											bu.executeOreExchangeAtOge()
										end
									end)
									bD.gathering = _F
								end)
							end
						end)
						bF("Mod03_InventoryAndCare", function()
							if not bs.Active then
								return
							end
							local bG = os.clock()
							if bD.inventory or bG < bE.inventory then
								return
							end
							bD.inventory = _T
							bE.inventory = bG + 2.5
							_tks(function()
								_pc(function()
									if bi("AutoStorePouch", _F) then
										bx.storePouchNow(_F)
									end
									if bi("AutoSellTrinkets", _F) then
										bx.sellTrinketsNow(_F)
									end
									if bi("AutoDestroyJunk", _F) then
										bx.executeDestroyPlan()
									end
									if bi("AutoCureInjuries", _F) then
										bx.cureInjuriesCycle()
									end
								end)
								bD.inventory = _F
							end)
						end)
						bF("Mod03_QuestsAndGuildHunts", function()
							if not bs.Active then
								return
							end
							local bG = os.clock()
							if bD.quests or bG < bE.quests then
								return
							end
							if bi("AutoMainQuest", _F) or bi("AutoSideQuests", _F) or bi("AutoGuildHunts", _F) then
								bD.quests = _T
								bE.quests = bG + 0.85
								_tks(function()
									_pc(function()
										if bi("AutoMainQuest", _F) then
											by.runMainQuestCycle()
										elseif bi("AutoSideQuests", _F) then
											by.runSideQuestCycle()
										end
										if bi("AutoGuildHunts", _F) then
											by.runGuildHuntCycle()
										end
									end)
									bD.quests = _F
								end)
							end
						end)
						bF("Mod03_ExpeditionsAndForge", function()
							if not bs.Active then
								return
							end
							local bG = os.clock()
							if bD.expedition or bG < bE.expedition then
								return
							end
							if bi("AutoExpedition", _F) or bi("AutoLivingForge", _F) then
								bD.expedition = _T
								bE.expedition = bG + 0.9
								_tks(function()
									_pc(function()
										if bi("AutoExpedition", _F) then
											bz.runExpeditionCycle()
										end
										if bi("AutoLivingForge", _F) then
											bA.runLivingForgeCycle()
										end
									end)
									bD.expedition = _F
								end)
							end
						end)
						bF("Mod03_TelemetryLabels", function()
							if not bs.Active then
								return
							end
							local bG = os.clock()
							if bG < bE.telemetry then
								return
							end
							bE.telemetry = bG + 1.0
							if bs.Labels.mineStats then
								bs.Labels.mineStats:SetText(
									_sf(
										"Mined: %d (%d Rare) | Plants: %d | Keys Crafted: %d",
										bs.Stats.oresMined or 0,
										bs.Stats.rareOresMined or 0,
										bs.Stats.plantsGathered or 0,
										bs.Stats.keysCrafted or 0
									)
								)
							end
							if bs.Labels.chestHistory then
								bs.Labels.chestHistory:SetText(
									_sf(
										"Chests: %d | Drops: %d | %s",
										bs.Stats.chestsLooted or 0,
										bs.Stats.dropsCollected or 0,
										bw.formatLootHistoryText(3)
									)
								)
							end
							if bs.Labels.questStatus then
								bs.Labels.questStatus:SetText(
									_sf(
										"%s | Side Done: %d | Guild: %d",
										_ts(bs.Quest.status or "Idle"),
										bs.Quest.doneCount or 0,
										bs.Quest.guildDoneCount or 0
									)
								)
							end
							if bs.Labels.expForgeStatus then
								local bH = bt.countInventoryItem("Coal")
								bs.Labels.expForgeStatus:SetText(
									_sf(
										"Expeditions: %d | Forged: %d | Coal: %d/99",
										bs.Expedition.completedCount or 0,
										bs.Forge.forgedCount or 0,
										bH
									)
								)
							end
						end)
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								bs.Active = _F
								bs.BusyOwner = nil
								bs.Expedition.cfxHooked = _F
								for bG, bH in _ip(bs.Conns) do
									if bH and _tf(bH) == "RBXScriptConnection" and bH.Connected then
										_pc(bH.Disconnect, bH)
									end
									bs.Conns[bG] = nil
								end
								if type(be.setExternalCombatTarget) == "function" then
									_pc(be.setExternalCombatTarget, nil)
								end
							end)
						end
					end
				end
			end)()
			if type(a0) == "function" then
				a0(aZ)
			end
		end
		do
			local a0 = (function()
				return function(a3)
					local a4 = a3.Library
					local a5 = a3.Tabs
					local S = a3.S
					local a6 = a3.State
					local a7 = a3.Connections
					local a8 = a3.SavedOriginals
					local a9 = a3.Helpers
					local a_ = a3.safeCall
					local ba = a3.clearConnection
					local bc = a3.getFlag
					local bd = a3.STAT_LIST or { "Strength", "Agility", "MagicPower", "Health", "Mana" }
					local be = a3.WAYGATE_NAMES
						or { "EastonWaygate", "WalkisWaygate", "SaintWaygate", "DesertGate", "TundraGate" }
					local bf = a3.PROMO_CODES
						or {
							"RELEASE",
							"MASHLE",
							"MAGICMARKS",
							"SECONDTH",
							"UPDATE1",
							"EXPEDITIONS",
							"DETENTION",
							"SORRYFORSHUTDOWN",
						}
					local bh = a3.KNOWN_BOSSES or {}
					local bi = a3.SKILL_KEYS or { "Z", "X", "C", "V", "G" }
					local bj = a3.Players or game:GetService("Players")
					local bk = a3.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bl = a3.HttpService or game:GetService("HttpService")
					local bm = a3.TeleportService or game:GetService("TeleportService")
					local bn = a3.UserInputService or game:GetService("UserInputService")
					local bo = a3.VirtualUser or game:GetService("VirtualUser")
					local bq = a3.LocalPlayer or (bj and bj.LocalPlayer)
					local bs = a3.ProgExt or {}
					a3.ProgExt = bs
					bs.Active = _T
					bs.Version = "1.0.0"
					local bt = 13901460084
					local bu = "KatalystHub/Mashle_Academy"
					local bw = {
						TargetMarkTier = "2 Lines (Secondth)",
						DesiredMarkNames = {},
						AutoRerollMark = _F,
						StopOnTargetMark = _T,
						AutoAncientChant = _F,
						AutoSkillScroll = _F,
						AutoMarkHeal = _F,
						MarkTrackHistory = {},
						MarkRollCount = 0,
						MarkLastTier = -1,
						MarkLastProgress = -1,
						MarkLastTargetAt = 0,
						StatAllocMode = "Evenly",
						StatBatchSize = 1,
						AutoTrainStats = _F,
						AutoUpgradeWeapon = _F,
						AutoUpgradeBroom = _F,
						StatCaps = { Strength = 999, Agility = 999, MagicPower = 999, Health = 999, Mana = 999 },
						StatSpentSession = 0,
						RelicFarmMode = "Capture & Return",
						RelicFusionEnabled = _F,
						RelicFusionMinTier = "Common",
						RelicDungeonFarm = _F,
						RelicAutoCraftDungeonKey = _F,
						RelicSniperHop = _F,
						RelicSniperMaxPlayers = 18,
						RelicReturnOnCap = _T,
						RelicStats = { captures = 0, returns = 0, kills = 0, secured = 0, fused = 0, dungeonClears = 0 },
						RelicRunStart = nil,
						RelicLastEventRun = nil,
						BountyTargetOrder = "Lowest Level",
						BountyMaxLevelAbove = 15,
						BountyGiveUpSec = 120,
						BountyActWhenHunted = "Alert Only",
						BountyAfterKill = "Grip & Turn In",
						BountyAutoGrip = _T,
						BountySkullThreshold = 1,
						BountyStats = { bounties = 0, expeditions = 0, turnedIn = 0, dropped = 0 },
						BountyCurrent = nil,
						BountyBannerAt = 0,
						BountyLastReply = nil,
						AutoUnlockWaygates = _F,
						WaygateSafeWarp = _T,
						WaygateUnlockedCache = {},
						LobbyDelay = 2.0,
						LobbyTries = 0,
						LobbyLastHopAt = 0,
						AltMainUsername = "",
						AltCommandMode = "Follow",
						AltFollowDistance = 6,
						AltAutoTrade = _F,
						AltTradeItems = "Silver, Skull Trophy, Relic",
						AltPauseWhenTabbed = _T,
						AltWindowFocused = _T,
						AltLastCommandAt = 0,
						AltSlotNames = {},
						CustomPromoCode = "",
						AutoRedeemCodes = _F,
						RedeemingInProgress = _F,
						RedeemedCodes = {},
						RedeemResults = {},
					}
					bs.State = bw
					local bx = {
						TargetMarkTier = "2 Lines (Secondth)",
						AutoRerollMark = _F,
						StopOnTargetMark = _T,
						AutoAncientChant = _F,
						AutoSkillScroll = _F,
						AutoMarkHeal = _F,
						StatAllocMode = "Evenly",
						StatBatchSize = 1,
						AutoTrainStats = _F,
						AutoUpgradeWeapon = _F,
						AutoUpgradeBroom = _F,
						StatCapStrength = 999,
						StatCapAgility = 999,
						StatCapMagicPower = 999,
						StatCapHealth = 999,
						StatCapMana = 999,
						RelicFarmMode = "Capture & Return",
						RelicFusionEnabled = _F,
						RelicFusionMinTier = "Common",
						RelicDungeonFarm = _F,
						RelicAutoCraftDungeonKey = _F,
						RelicSniperHop = _F,
						RelicSniperMaxPlayers = 18,
						RelicReturnOnCap = _T,
						BountyTargetOrder = "Lowest Level",
						BountyMaxLevelAbove = 15,
						BountyGiveUpSec = 120,
						BountyActWhenHunted = "Alert Only",
						BountyAfterKill = "Grip & Turn In",
						BountyAutoGrip = _T,
						BountySkullThreshold = 1,
						AutoUnlockWaygates = _F,
						WaygateSafeWarp = _T,
						LobbyDelay = 2.0,
						AltMainUsername = "",
						AltCommandMode = "Follow",
						AltFollowDistance = 6,
						AltAutoTrade = _F,
						AltTradeItems = "Silver, Skull Trophy, Relic",
						AltPauseWhenTabbed = _T,
						CustomPromoCode = "",
						AutoRedeemCodes = _F,
					}
					for k, v in _pr(bx) do
						if a6[k] == nil then
							a6[k] = v
						end
					end
					local by = {}
					bs.Labels = by
					local bz = {}
					local bA = {}
					local bB = {}
					local bC = {}
					bs.Core = bC
					function bC.hasControl(bD)
						if not a4 then
							return _F
						end
						if a4.Options and a4.Options[bD] ~= nil then
							return _T
						end
						if a4.Toggles and a4.Toggles[bD] ~= nil then
							return _T
						end
						return _F
					end
					function bC.setLabel(bD, bE)
						local bF = by[bD]
						if bF and type(bF.SetText) == "function" then
							a_("Label:" .. bD, bF.SetText, bF, _ts(bE))
						end
					end
					function bC.notify(bD, bE, bF)
						if a4 and type(a4.Notify) == "function" then
							a_("Notify:" .. _ts(bD), function()
								a4:Notify({ Title = _ts(bD or "Katalyst"), Description = _ts(bE or ""), Time = _tn(bF)
									or 3 })
							end)
						end
					end
					function bC.readJsonFile(bD, bE)
						if type(isfile) == "function" and type(readfile) == "function" then
							local bF = bu .. "/" .. bD
							local bG, bH = _pc(isfile, bF)
							if bG and bH then
								local bI, bJ = _pc(readfile, bF)
								if bI and type(bJ) == "string" and #bJ > 0 then
									local bK, bL = _pc(bl.JSONDecode, bl, bJ)
									if bK and type(bL) == "table" then
										bB[bD] = bL
										return bL
									end
								end
							end
						end
						return bB[bD] or bE or {}
					end
					function bC.writeJsonFile(bD, bE)
						bB[bD] = bE
						if type(writefile) == "function" then
							if type(makefolder) == "function" then
								_pc(makefolder, "KatalystHub")
								_pc(makefolder, bu)
							end
							local bF, bG = _pc(bl.JSONEncode, bl, bE)
							if bF and type(bG) == "string" then
								_pc(writefile, bu .. "/" .. bD, bG)
								return _T
							end
						end
						return _F
					end
					function bC.getShared()
						return bk and bk:FindFirstChild("ReplicatedStorage_Shared")
					end
					function bC.getSharedModule(bD)
						local shared = bC.getShared()
						local bE = shared or bk
						for bF in string.gmatch(_ts(bD or ""), "[^%.]+") do
							if bE then
								bE = bE:FindFirstChild(bF)
							end
						end
						return bE
					end
					function bC.requireShared(bD)
						local bE = bC.getSharedModule(bD)
						if bE and bE:IsA("ModuleScript") then
							local ok, bF = _pc(require, bE)
							if ok then
								return bF
							end
						end
						return nil
					end
					function bC.getCharacter(bD)
						local bE = bD or bq
						return bE and bE.Character
					end
					function bC.getRoot(bD)
						local bE = bD or bC.getCharacter()
						if not bE then
							return nil
						end
						return bE:FindFirstChild("HumanoidRootPart") or bE.PrimaryPart
					end
					function bC.getHumanoid(bD)
						local bE = bD or bC.getCharacter()
						if not bE then
							return nil
						end
						return bE:FindFirstChildOfClass("Humanoid")
					end
					function bC.getBackpack(bD)
						local bE = bD or bq
						return bE and bE:FindFirstChildOfClass("Backpack")
					end
					function bC.getPlayerGui(bD)
						local bE = bD or bq
						return bE and bE:FindFirstChildOfClass("PlayerGui")
					end
					function bC.getDataRoot(bD)
						local bE = bD or bq
						if not bE then
							return nil
						end
						if bE == bq and a9 and type(a9.getPlayerDataFolder) == "function" then
							return a9.getPlayerDataFolder()
						end
						return bE:FindFirstChild("Data") or bE:FindFirstChild("PlayerData") or bE
					end
					function bC.getDataInst(bD, bE)
						local bF = bC.getDataRoot(bE)
						if not bF then
							return nil
						end
						local bG = bF
						for bH in string.gmatch(_ts(bD or ""), "[^%.]+") do
							if not bG then
								return nil
							end
							bG = bG:FindFirstChild(bH)
						end
						return bG
					end
					function bC.getDataValue(bD, bE, bF)
						if (not bF or bF == bq) and a9 and type(a9.getDataValue) == "function" then
							local bG = a9.getDataValue(bD, nil)
							if bG ~= nil then
								return bG
							end
						end
						local bG = bC.getDataRoot(bF)
						if bG then
							local bH = bG:GetAttribute(bD)
							if bH ~= nil then
								return bH
							end
							local bI = bC.getDataInst(bD, bF)
							if bI and bI:IsA("ValueBase") then
								return bI.Value
							end
						end
						local bH = bF or bq
						if bH then
							local bI = bH:GetAttribute(bD)
							if bI ~= nil then
								return bI
							end
						end
						return bE
					end
					function bC.getNumValue(bD, bE, bF)
						local bG = bC.getDataValue(bD, nil, bF)
						local n = _tn(bG)
						if n ~= nil then
							return n
						end
						return bE or 0
					end
					function bC.getCharStateFolder(bD)
						local c = bD or bC.getCharacter()
						if not c then
							return nil
						end
						return c:FindFirstChild("CharacterState")
					end
					function bC.hasCharState(bD, bE)
						local cs = bC.getCharStateFolder(bE)
						return cs ~= nil and cs:FindFirstChild(bD) ~= nil
					end
					function bC.getCharStateValue(bD, bE)
						local cs = bC.getCharStateFolder(bE)
						if cs then
							local bF = cs:FindFirstChild(bD)
							if bF and bF:IsA("ValueBase") then
								return bF.Value
							end
						end
						return nil
					end
					function bC.getCooldowns(bD)
						local bE = bD or bq
						return bE and bE:FindFirstChild("Cooldowns")
					end
					function bC.hasCooldown(bD, bE)
						local bF = bC.getCooldowns(bE)
						return bF ~= nil and bF:FindFirstChild(bD) ~= nil
					end
					function bC.getCooldownSeconds(bD, bE)
						local bF = bC.getCooldowns(bE)
						if bF then
							local bG = bF:FindFirstChild(bD)
							if bG and bG:IsA("NumberValue") then
								return _mx(bG.Value, 0.01)
							elseif bG then
								return 1
							end
						end
						return 0
					end
					function bC.isKnocked(bD)
						return bC.hasCharState("Knocked", bD)
							or bC.hasCharState("Ragdoll", bD)
							or bC.hasCharState("Carried", bD)
					end
					function bC.isGripped(bD)
						return bC.hasCharState("Gripped", bD)
							or bC.hasCharState("Executed", bD)
							or bC.hasCharState("Dead", bD)
					end
					function bC.isCombatTagged()
						local bD = _tn(bC.getDataValue("CombatTag", nil))
							or _tn(bC.getCharStateValue("CombatTag"))
							or (bq and _tn(bq:GetAttribute("CombatTag")))
							or 0
						return bD > 0 or bC.hasCharState("InCombat")
					end
					function bC.isInDetention()
						if a9 and type(a9.findInstanceByName) == "function" then
							if a9.findInstanceByName("Mash Burnedead", workspace) then
								return _T
							end
						end
						return bq and bq:GetAttribute("InDetention") == _T
					end
					function bC.isSlotSelecting()
						if not bq then
							return _F
						end
						if bq:GetAttribute("DataLoadingStage") == "SelectingSlot" then
							return _T
						end
						local pg = bC.getPlayerGui()
						if pg then
							local bD = pg:FindFirstChild("MainMenu", _T)
							if bD and bD:IsA("GuiObject") and bD.Visible then
								return _T
							elseif bD and bD:IsA("LayerCollector") and bD.Enabled then
								return _T
							end
						end
						return _F
					end
					function bC.getInstancePosition(bD)
						if not bD then
							return nil
						end
						if _tf(bD) == "Vector3" then
							return bD
						elseif _tf(bD) == "CFrame" then
							return bD.Position
						elseif _tf(bD) == "Instance" then
							if bD:IsA("BasePart") then
								return bD.Position
							elseif bD:IsA("Attachment") then
								return bD.WorldPosition
							elseif bD:IsA("CFrameValue") then
								return bD.Value.Position
							elseif bD:IsA("Vector3Value") then
								return bD.Value
							elseif bD:IsA("Model") then
								local ok, bE = _pc(bD.GetPivot, bD)
								if ok and bE then
									return bE.Position
								end
								if bD.PrimaryPart then
									return bD.PrimaryPart.Position
								end
								local bp = bD:FindFirstChildWhichIsA("BasePart", _T)
								return bp and bp.Position or nil
							else
								local ok, bE = _pc(bD.GetPivot, bD)
								if ok and bE then
									return bE.Position
								end
							end
						end
						return nil
					end
					function bC.onCooldown(bD)
						return (bz[bD] or 0) > os.clock()
					end
					function bC.setCooldown(bD, bE)
						bz[bD] = os.clock() + (_tn(bE) or 1)
					end
					function bC.sendRemote(bD, ...)
						if a9 and type(a9.sendRemote) == "function" then
							return a9.sendRemote(bD, ...)
						end
						return _F, nil
					end
					function bC.throttledSend(bD, bE, bF, ...)
						local bG = bz["rem:" .. bD] or 0
						if os.clock() - bG < (bE or 0.3) then
							return _F, nil
						end
						bz["rem:" .. bD] = os.clock()
						return bC.sendRemote(bF, ...)
					end
					function bC.findPromptOn(bD)
						if not bD then
							return nil
						end
						if bD:IsA("ProximityPrompt") then
							return bD
						end
						return bD:FindFirstChildWhichIsA("ProximityPrompt", _T)
					end
					function bC.travelAndInteract(bD, bE)
						local bF = bC.getRoot()
						if not bF or not bD then
							return _F
						end
						local bG = bC.getInstancePosition(bD)
						if not bG then
							return _F
						end
						local bH = (bG - bF.Position).Magnitude
						if bH > (bE or 12) then
							if a9 and type(a9.teleportTo) == "function" then
								a9.teleportTo(bD)
							else
								bF.CFrame = _cf(bG + _vn(0, 3, 0))
							end
							_tkw(0.15)
						end
						local bI = bC.findPromptOn(bD)
						if bI and bI.Enabled and a9 and type(a9.firePrompt) == "function" then
							return a9.firePrompt(bI)
						end
						return _T
					end
					function bC.collectToolsByFilter(bD)
						local bE = {}
						local bF = {}
						local bp = bC.getBackpack()
						local bG = bC.getCharacter()
						if bp then
							_tin(bF, bp)
						end
						if bG then
							_tin(bF, bG)
						end
						for _, bH in _ip(bF) do
							for _, bI in _ip(bH:GetChildren()) do
								if bI:IsA("Tool") then
									if not bD or bD(bI) then
										_tin(bE, bI)
									end
								end
							end
						end
						return bE
					end
					function bC.useToolByNameMatch(bD)
						local bE = bC.getHumanoid()
						if not bE or bE.Health <= 0 then
							return _F, "No character"
						end
						local q = _ts(bD or ""):lower()
						local bF = bC.collectToolsByFilter(function(t)
							return t.Name:lower():find(q, 1, _T) ~= nil
						end)
						if #bF == 0 then
							return _F, "None on you"
						end
						local bG = bF[1]
						local bH = bC.getCharacter()
						if bG.Parent ~= bH then
							a_("EquipTool:" .. bG.Name, bE.EquipTool, bE, bG)
							_tkw(0.18)
						end
						if type(bG.Activate) == "function" then
							a_("ActivateTool:" .. bG.Name, bG.Activate, bG)
						end
						return _T, bG.Name
					end
					function bC.getSkillModulesFolder()
						return bC.getSharedModule("Modules.Skills")
							or bC.getSharedModule("Skills")
							or (bk and bk:FindFirstChild("Skills"))
					end
					function bC.getStatSummary()
						local bD = bC.getNumValue("Coins", 0)
						local bE = bC.getNumValue("GoldCoins", 0)
						local bF = bC.getNumValue("Stats.Level", 1)
						local bG = _ts(bC.getDataValue("Stats.LevelRank", "E"))
						local bH = bC.getNumValue("MagicMarks", 0)
						local bI = bC.getNumValue("MagicMarkProgression", 0)
						local bJ = bC.getNumValue("MagicMastery", 0)
						local bK = bC.getDataValue("MarkAwakened", _F) == _T
						local bL = bC.getDataValue("SecondthReleased", _F) == _T
						local bM = _mx(0, bC.getNumValue("TotalSkillPoints", 0) - bC.getNumValue("SkillPointsSpent", 0))
						if bM == 0 then
							bM = bC.getNumValue("Stats.SkillPoints", 0)
						end
						return {
							silver = bD,
							gold = bE,
							level = bF,
							rank = bG,
							marks = bH,
							markProg = bI,
							mastery = bJ,
							awakened = bK,
							secondth = bL,
							freeSP = bM,
						}
					end
					do
						local bD = {
							"UpgradeWeapon",
							"UpgradeBroom",
							"AscendWeapon",
							"BountyRewards",
							"TakeBounty",
							"RedeemCode",
						}
						for _, bE in _ip(bD) do
							local bF = a9 and a9.findRemote and a9.findRemote(bE)
							if bF and bF:IsA("RemoteEvent") then
								ba("Answer_" .. bE)
								a7["Answer_" .. bE] = bF.OnClientEvent:Connect(function(...)
									bA[bE] = { args = { ... }, at = os.clock() }
								end)
							end
						end
					end
					local bD = {}
					bs.Marks = bD
					do
						local bE = nil
						local bF =
							bC.readJsonFile("marks.json", { rolls = {}, bestMarks = 0, lastMagic = "", totalRolls = 0 })
						if type(bF.rolls) ~= "table" then
							bF.rolls = {}
						end
						bw.MarkTrackHistory = bF
						local bG = { [1] = 100, [2] = 350, [3] = 1000 }
						local bH = {
							[0] = "0 Lines (Unawakened)",
							[1] = "1 Line (Single Mark)",
							[2] = "2 Lines (Double Mark / Secondth)",
							[3] = "3 Lines (Triple Mark / Pinnacle)",
						}
						local bI = { ["1 Line (Single)"] = 1, ["2 Lines (Secondth)"] = 2, ["3 Lines (Pinnacle)"] = 3 }
						local bJ = {
							"Monarch of Frost",
							"Treant",
							"Mushroom King",
							"Exalted Justice",
							"Conquerer of Sands",
							"Father of Forests",
							"Abominable Myth",
						}
						local bK = { "Frost Drake", "Minotaur", "Desert Guardian", "Desert Mercenary" }
						function bD.getProgressionConfig()
							if bE ~= nil then
								return bE
							end
							local bL = bC.requireShared("Modules.Misc.MarkProgressionConfig")
							if type(bL) == "table" then
								bE = bL
							else
								bE = { Requirements = bG }
							end
							return bE
						end
						function bD.getRequirementForMarks(bL)
							local bM = bD.getProgressionConfig()
							local bN = (type(bM) == "table" and bM.Requirements) or bC.getDataValue("Requirements", nil)
							local bO = (_tn(bL) or 0) + 1
							if type(bN) == "table" then
								local bP = _tn(bN[bO]) or _tn(bN[_ts(bO)])
								if bP and bP > 0 then
									return bP
								end
							end
							return bG[bO] or (bO * 350)
						end
						function bD.getMagicInfo()
							local bL = _ts(bC.getDataValue("Magic", bC.getDataValue("MagicName", "None")))
							local bM = bC.getNumValue("MagicMarks", 0)
							local bN = bC.getNumValue("MagicMarkProgression", 0)
							local bO = bD.getRequirementForMarks(bM)
							local bP = bC.getNumValue("MagicMastery", 0)
							local bQ = bC.getDataValue("MarkAwakened", _F) == _T
							local bR = bC.getDataValue("SecondthReleased", _F) == _T
							local bS = bC.hasCharState("SecondthModeTag")
							local bT = _tn(bC.getCharStateValue("SecondthsMeter")) or 0
							local bU = bO > 0 and _mc((bN / bO) * 100, 0, 100) or 0
							local bV = bC.getNumValue("Character.MagicColorR", 0)
							local bW = bC.getNumValue("Character.MagicColorG", 0)
							local bX = bC.getNumValue("Character.MagicColorB", 0)
							local bY = nil
							if bV + bW + bX > 0 then
								bY = _cr(bV, bW, bX)
							end
							return {
								magic = bL,
								marks = bM,
								tierName = bH[_mc(bM, 0, 3)] or (_ts(bM) .. " Lines"),
								progression = bN,
								requirement = bO,
								percent = bU,
								mastery = bP,
								awakened = bQ,
								secondthReleased = bR,
								secondthActive = bS,
								secondthMeter = bT,
								color = bY,
							}
						end
						function bD.isFullyAwakened()
							local bL = bD.getMagicInfo()
							return bL.awakened and bL.secondthReleased and bL.marks >= 2 and bL.mastery >= 200
						end
						function bD.getTaggedKillCount(bL)
							local bM = bC.getDataValue("TaggedKills", nil)
							if type(bM) ~= "table" then
								return 0
							end
							local bN = bM[bL]
							if type(bN) == "table" then
								return _tn(bN.Mark) or 0
							end
							return _tn(bN) or 0
						end
						function bD.recordRollSnapshot(bL)
							local bM = bD.getMagicInfo()
							local bN = (bM.marks ~= bw.MarkLastTier) or (bM.magic ~= bF.lastMagic)
							if bN or bL == "manual" then
								bw.MarkLastTier = bM.marks
								bF.lastMagic = bM.magic
								if bM.marks > (bF.bestMarks or 0) then
									bF.bestMarks = bM.marks
								end
								if bL == "reroll" or bL == "manual" then
									bF.totalRolls = (bF.totalRolls or 0) + 1
									bw.MarkRollCount = bF.totalRolls
									_tin(
										bF.rolls,
										1,
										{ magic = bM.magic, marks = bM.marks, mastery = bM.mastery, at = os.time() }
									)
									while #bF.rolls > 25 do
										_trm(bF.rolls)
									end
								end
								bC.writeJsonFile("marks.json", bF)
							end
							return bM
						end
						function bD.matchesDesiredTarget()
							local bL = bD.getMagicInfo()
							local bM = _ts(bc("TargetMarkTier", bw.TargetMarkTier) or "2 Lines (Secondth)")
							local bN = bI[bM] or 2
							local bO = bL.marks >= bN
							local bP = bc("DesiredMarkNames", bw.DesiredMarkNames)
							local bQ = type(bP) == "table" and next(bP) ~= nil
							local bR = _T
							if bQ then
								bR = _F
								local bS = bL.magic:lower()
								for k, on in _pr(bP) do
									if on and bS:find(_ts(k):lower(), 1, _T) then
										bR = _T
										break
									end
								end
							end
							return bO and bR, bL
						end
						function bD.performMarkReroll()
							if bC.onCooldown("mark_reroll") then
								return _F, "Waiting reroll cooldown"
							end
							if bC.isCombatTagged() then
								return _F, "In combat"
							end
							bC.setCooldown("mark_reroll", 2.0)
							local bL = bC.useToolByNameMatch("mark reroll")
							if not bL then
								bL = bC.useToolByNameMatch("magic reset")
							end
							if not bL then
								bC.throttledSend("reroll_mark", 1.8, "RerollMagic")
								bC.throttledSend("reroll_line", 1.8, "RerollMark")
								bC.throttledSend("roll_magic", 1.8, "RollMagic")
							end
							local bM = a9 and a9.findInstanceByName and a9.findInstanceByName("Great Mage", workspace)
							if not bM then
								bM = a9
									and a9.findInstanceByName
									and a9.findInstanceByName("Mysterious Mage", workspace)
							end
							if bM then
								bC.travelAndInteract(bM, 10)
							end
							local bN = bD.recordRollSnapshot("reroll")
							bC.notify("Mark Tracker", _sf("Rolled: %s (%s)", bN.magic, bN.tierName), 3)
							return _T, bN.tierName
						end
						function bD.performAncientChantStep()
							if bC.onCooldown("ancient_chant") then
								return _F
							end
							bC.setCooldown("ancient_chant", 2.5)
							local bL = bD.getMagicInfo()
							if bL.mastery < 100 and not bL.awakened then
								return _F
							end
							local bM = bC.getRoot()
							if not bM then
								return _F
							end
							bC.throttledSend("ancient_chant", 2.0, "AncientChant")
							bC.throttledSend("chant_req", 2.0, "RequestModule", "Misc", "Magic", "AncientChant")
							for _, bN in _ip({ "Z", "X", "C" }) do
								if not bC.hasCooldown(bN) and Enum.KeyCode[bN] and a9 and a9.pressKey then
									a9.pressKey(Enum.KeyCode[bN], 0.04)
									_tkw(0.15)
								end
							end
							return _T
						end
						function bD.performSkillScrollStep()
							if bC.onCooldown("act:scroll") then
								return _F, "Reading a Scroll of Skill didn't go through, trying again soon"
							end
							local ok, bL = bC.useToolByNameMatch("scroll of skill")
							if ok then
								bC.setCooldown("act:scroll", 4.0)
								bC.setLabel("MarkStatus", "Status: Reading Scroll of Skill")
								return _T, "Reading a Scroll of Skill"
							end
							if bL == "None on you" then
								bC.setCooldown("act:scroll", 8.0)
								local bM = bC.collectToolsByFilter(function(t)
									return t.Name:lower():find("scroll fragment", 1, _T) ~= nil
								end)
								if #bM >= 5 then
									local gm = a9
										and a9.findInstanceByName
										and a9.findInstanceByName("Great Mage", workspace)
									if gm then
										bC.travelAndInteract(gm, 10)
										bC.throttledSend("evoke_scroll", 4.0, "EvokeScroll")
									end
								end
								return _F, "No Scroll of Skill: the Great Mage evokes one for 5 Scroll Fragments"
							end
							return _F, _ts(bL)
						end
						function bD.performSecondthModeAttack(bL)
							if not bL then
								return _F
							end
							local bM = bD.getMagicInfo()
							if bM.secondthActive then
								local bN = bC.getSkillModulesFolder()
								if bN and bN:FindFirstChild("Secondth") and bN.Secondth:FindFirstChild(bM.magic) then
									bC.throttledSend("secondth_atk", 0.35, "CombatAction", "Secondth", bM.magic)
								end
							end
							if a9 and type(a9.performAttackCycle) == "function" then
								a9.performAttackCycle(bL)
							end
							return _T
						end
						function bD.step()
							local bL = bD.getMagicInfo()
							bC.setLabel(
								"MarkTier",
								_sf(
									"Magic: %s | %s | Mastery: %d | Rolls: %d (Best: %d)",
									bL.magic,
									bL.tierName,
									_mf(bL.mastery),
									bF.totalRolls or 0,
									bF.bestMarks or bL.marks
								)
							)
							bC.setLabel(
								"MarkProgress",
								_sf(
									"Progression: %d / %d (%.1f%%) | Awakened: %s | Secondth: %s",
									_mf(bL.progression),
									_mf(bL.requirement),
									bL.percent,
									bL.awakened and "Yes" or "No",
									bL.secondthReleased and (bL.secondthActive and "Active" or "Unlocked") or "Locked"
								)
							)
							if bw.MarkLastTier >= 0 and bL.marks > bw.MarkLastTier then
								bC.notify(
									"Magic Mark",
									"Done: you earned your next Magic Mark (" .. bL.tierName .. ")",
									5
								)
								bD.recordRollSnapshot("levelup")
							end
							bw.MarkLastTier = bL.marks
							if bc("AutoMarkHeal", _F) and not bC.onCooldown("mark_heal") then
								local bM = bC.getHumanoid()
								if bM and bM.MaxHealth > 0 and (bM.Health / bM.MaxHealth) <= 0.45 then
									bC.setCooldown("mark_heal", 3.0)
									bC.sendRemote("RequestModule", "Misc", "MarkHeal")
								end
							end
							if bc("AutoRerollMark", _F) then
								local bM = bD.matchesDesiredTarget()
								if bM then
									if bc("StopOnTargetMark", _T) then
										a6.AutoRerollMark = _F
										if
											a4
											and a4.Toggles
											and a4.Toggles.AutoRerollMark
											and a4.Toggles.AutoRerollMark.SetValue
										then
											a4.Toggles.AutoRerollMark:SetValue(_F)
										elseif
											a4
											and a4.Options
											and a4.Options.AutoRerollMark
											and a4.Options.AutoRerollMark.SetValue
										then
											a4.Options.AutoRerollMark:SetValue(_F)
										end
										bC.notify(
											"Mark Reroll",
											"Reached target mark: " .. bL.magic .. " (" .. bL.tierName .. ")",
											5
										)
									end
								else
									bD.performMarkReroll()
								end
							end
							if bc("AutoAncientChant", _F) then
								bD.performAncientChantStep()
							end
							if bc("AutoSkillScroll", _F) then
								bD.performSkillScrollStep()
							end
							if bc("AutoMarkFarm", _F) then
								if bC.isInDetention() then
									bC.setLabel("MarkStatus", "Status: In Detention, pausing mark hunt")
								else
									local bM = nil
									if a9 and type(a9.selectNearestMob) == "function" then
										for _, bN in _ip(bJ) do
											bM = a9.selectNearestMob({ [bN] = _T }, _F)
											if bM then
												break
											end
										end
										if not bM then
											for _, bN in _ip(bK) do
												bM = a9.selectNearestMob({ [bN] = _T }, _F)
												if bM then
													break
												end
											end
										end
									end
									if bM then
										local bN = bM:FindFirstChild("HumanoidRootPart") or bM.PrimaryPart
										if
											bN
											and a9
											and type(a9.teleportTo) == "function"
											and type(a9.getTargetOffsetCFrame) == "function"
										then
											bC.setLabel("MarkStatus", "Status: Hunting " .. bM.Name .. " for Mark XP")
											a9.teleportTo(a9.getTargetOffsetCFrame(bN))
											bD.performSecondthModeAttack(bM)
										end
									else
										bC.setLabel("MarkStatus", "Status: Waiting for mark progression target")
									end
								end
							else
								bC.setLabel("MarkStatus", "Status: Idle")
							end
						end
						if a5 and a5.ProgMarks then
							local bL = a5.ProgMarks:AddGroupbox("Mark Tier & Reroll Tracker", "sparkles")
							by.MarkTier = bL:AddLabel("Magic: - | 0 Lines | Mastery: 0")
							by.MarkProgress = bL:AddLabel("Progression: 0 / 100 (0.0%)")
							by.MarkStatus = bL:AddLabel("Status: Idle")
							if not bC.hasControl("TargetMarkTier") then
								bL:AddDropdown("TargetMarkTier", {
									Text = "Target Mark Tier",
									Description = "Minimum line count before Auto Reroll stops",
									Values = { "1 Line (Single)", "2 Lines (Secondth)", "3 Lines (Pinnacle)" },
									Default = "2 Lines (Secondth)",
									Callback = function(v)
										a6.TargetMarkTier = _ts(v or "2 Lines (Secondth)")
										bw.TargetMarkTier = a6.TargetMarkTier
									end,
								})
							end
							if not bC.hasControl("DesiredMarkNames") then
								bL:AddDropdown("DesiredMarkNames", {
									Text = "Desired Magic Filter",
									Description = "Optional magic names to keep; empty accepts any magic at target tier",
									Values = {
										"Gravity",
										"Flame",
										"Ice",
										"Lightning",
										"Spatial",
										"Magnetism",
										"Sound",
										"Darkness",
										"Light",
										"Partisan",
									},
									Multi = _T,
									Default = {},
									Callback = function(v)
										a6.DesiredMarkNames = type(v) == "table" and v or {}
										bw.DesiredMarkNames = a6.DesiredMarkNames
									end,
								})
							end
							if not bC.hasControl("AutoRerollMark") then
								bL:AddToggle("AutoRerollMark", {
									Text = "Auto Reroll Mark / Magic",
									Description = "Rerolls your Magic Mark until it meets the target line tier and filter",
									Default = _F,
									Callback = function(v)
										a6.AutoRerollMark = v == _T
										bw.AutoRerollMark = a6.AutoRerollMark
									end,
								})
							end
							if not bC.hasControl("StopOnTargetMark") then
								bL:AddToggle("StopOnTargetMark", {
									Text = "Stop On Target Tier",
									Default = _T,
									Callback = function(v)
										a6.StopOnTargetMark = v == _T
										bw.StopOnTargetMark = a6.StopOnTargetMark
									end,
								})
							end
							if not bC.hasControl("AutoAncientChant") then
								bL:AddToggle("AutoAncientChant", {
									Text = "Auto Ancient Chant",
									Description = "Trains Ancient Chant & casts awakened magic skills off cooldown",
									Default = _F,
									Callback = function(v)
										a6.AutoAncientChant = v == _T
										bw.AutoAncientChant = a6.AutoAncientChant
									end,
								})
							end
							if not bC.hasControl("AutoSkillScroll") then
								bL:AddToggle("AutoSkillScroll", {
									Text = "Auto Use Scroll of Skill",
									Description = "Reads Scrolls of Skill and visits Great Mage if you hold 5 Scroll Fragments",
									Default = _F,
									Callback = function(v)
										a6.AutoSkillScroll = v == _T
										bw.AutoSkillScroll = a6.AutoSkillScroll
									end,
								})
							end
							if not bC.hasControl("AutoMarkHeal") then
								bL:AddToggle("AutoMarkHeal", {
									Text = "Auto Mark Heal",
									Description = "Triggers MarkHeal when health drops under 45%",
									Default = _F,
									Callback = function(v)
										a6.AutoMarkHeal = v == _T
										bw.AutoMarkHeal = a6.AutoMarkHeal
									end,
								})
							end
							bL:AddButton({
								Text = "Reroll Mark Once",
								Description = "Triggers a single mark reroll and logs the result",
								Callback = function()
									bD.performMarkReroll()
								end,
							})
							bL:AddButton({
								Text = "Check Mark Progress",
								Callback = function()
									local bM = bD.recordRollSnapshot("manual")
									bC.notify(
										"Mark Status",
										_sf(
											"%s | %s | %d/%d (%.1f%%) | Mastery %d",
											bM.magic,
											bM.tierName,
											_mf(bM.progression),
											_mf(bM.requirement),
											bM.percent,
											_mf(bM.mastery)
										),
										4
									)
								end,
							})
							bL:AddButton({
								Text = "Clear Roll Log",
								Callback = function()
									bF.rolls = {}
									bF.totalRolls = 0
									bw.MarkRollCount = 0
									bC.writeJsonFile("marks.json", bF)
									bC.notify("Mark Tracker", "Cleared saved roll history", 2)
								end,
							})
						end
					end
					local bE = {}
					bs.Stats = bE
					do
						local bF = { "Evenly", "Lowest First", "Magic Focus", "Strength Focus", "Tank Focus" }
						local bG = {
							["Magic Focus"] = { MagicPower = 3, Mana = 2, Health = 1, Agility = 1, Strength = 0 },
							["Strength Focus"] = { Strength = 3, Health = 2, Agility = 2, MagicPower = 0, Mana = 0 },
							["Tank Focus"] = { Health = 3, Strength = 2, MagicPower = 1, Agility = 1, Mana = 1 },
						}
						function bE.getFreeSkillPoints()
							local bH = bC.getNumValue("TotalSkillPoints", 0)
							local bI = bC.getNumValue("SkillPointsSpent", 0)
							if bH > 0 then
								return _mx(0, bH - bI)
							end
							return _mx(0, bC.getNumValue("Stats.SkillPoints", 0))
						end
						function bE.getStatValue(bH)
							local bI = bC.getNumValue("Stats." .. bH, -1)
							if bI >= 0 then
								return bI
							end
							return bC.getNumValue(bH, 0)
						end
						function bE.getStatCap(bH)
							local bI = "StatCap" .. bH
							local bJ = _tn(bc(bI, bw.StatCaps[bH] or 999))
							return bJ or 999
						end
						function bE.chooseNextStat()
							local bH = bc("StatPicks", a6.StatPicks)
							local bI = _ts(bc("StatAllocMode", bw.StatAllocMode) or "Evenly")
							local bJ = {}
							for _, bK in _ip(bd) do
								local bL = type(bH) ~= "table" or next(bH) == nil or bH[bK] == _T
								if bL then
									local bM = bE.getStatValue(bK)
									local bN = bE.getStatCap(bK)
									if bM < bN then
										_tin(bJ, { name = bK, value = bM, cap = bN })
									end
								end
							end
							if #bJ == 0 then
								return nil
							end
							if bI == "Lowest First" or bI == "Evenly" then
								table.sort(bJ, function(a, b)
									if a.value == b.value then
										return a.name < b.name
									end
									return a.value < b.value
								end)
								return bJ[1].name
							end
							local bK = bG[bI]
							if bK then
								table.sort(bJ, function(a, b)
									local wa = bK[a.name] or 1
									local wb = bK[b.name] or 1
									local bL = a.value / _mx(wa, 0.25)
									local bM = b.value / _mx(wb, 0.25)
									return bL < bM
								end)
								return bJ[1].name
							end
							return bJ[1].name
						end
						function bE.spendSkillPointsOnce()
							local bH = bE.getFreeSkillPoints()
							if bH <= 0 then
								return 0
							end
							local bI = _mc(_tn(bc("StatBatchSize", bw.StatBatchSize)) or 1, 1, 25)
							local bJ = _mn(bH, bI)
							local bK = bE.chooseNextStat()
							if not bK then
								return 0
							end
							local ok = bC.sendRemote("UpgradeStat", bK, bJ)
							if ok then
								bw.StatSpentSession += bJ
								return bJ
							end
							return 0
						end
						function bE.adjustPowerOutputVerified(bH)
							local bI = _mc(_tn(bH) or 100, 10, 100)
							local bJ = bC.getNumValue("PowerOutput", -1)
							local bK = _F
							for bL = 1, 6 do
								local ok = bC.sendRemote("AdjustPowerOutput", 0.3, bI)
								if ok then
									bK = _T
									break
								end
								if bL < 6 then
									_tkw(0.1)
								end
							end
							if not bK then
								return _F, bJ
							end
							local bL = os.clock() + 1.0
							while os.clock() < bL do
								local bM = bC.getNumValue("PowerOutput", -1)
								if bM >= 0 and _ma(bM - bJ) > 1e-6 then
									return _T, bM
								end
								_tkw(0.05)
							end
							return _T, bI
						end
						function bE.getEquippedWeaponName()
							local bH = bC.getCharacter()
							if bH then
								local bI = bH:FindFirstChildOfClass("Tool")
								if
									bI
									and not bI.Name:lower():find("potion", 1, _T)
									and not bI.Name:lower():find("scroll", 1, _T)
								then
									return bI.Name
								end
							end
							local eq = bC.getDataValue("EquippedWeapon", bC.getDataValue("Weapon", ""))
							return _ts(eq or "")
						end
						function bE.tryUpgradeWeapon()
							if bC.onCooldown("upgrade_weapon") then
								return _F, "Cooldown"
							end
							bC.setCooldown("upgrade_weapon", 3.5)
							local bH = bE.getEquippedWeaponName()
							if #bH == 0 then
								return _F, "No weapon equipped"
							end
							bC.sendRemote("UpgradeWeapon", 2)
							return _T, "Requested upgrade for " .. bH
						end
						function bE.tryUpgradeBroom()
							if bC.onCooldown("upgrade_broom") then
								return _F, "Cooldown"
							end
							bC.setCooldown("upgrade_broom", 4.0)
							bC.sendRemote("UpgradeBroom", 2)
							return _T, "Requested broom upgrade"
						end
						function bE.runTrainingStep()
							if bC.onCooldown("train_stats") then
								return
							end
							bC.setCooldown("train_stats", 0.9)
							if bC.isCombatTagged() or bC.isKnocked() then
								return
							end
							local bH = bC.getHumanoid()
							local bI = bC.getRoot()
							if not bH or not bI or bH.Health <= 0 then
								return
							end
							local bJ, bK = nil, 240
							for _, bL in _ip(workspace:GetDescendants()) do
								if bL:IsA("Model") then
									local bM = bL.Name:lower()
									if
										bM:find("dummy", 1, _T)
										or bM:find("punching bag", 1, _T)
										or bM:find("training", 1, _T)
									then
										local bN = bC.getInstancePosition(bL)
										if bN then
											local d = (bN - bI.Position).Magnitude
											if d < bK then
												bK = d
												bJ = bL
											end
										end
									end
								end
							end
							if bJ then
								local pr = bC.findPromptOn(bJ)
								if pr and pr.Enabled then
									bC.travelAndInteract(bJ, 8)
								elseif
									a9
									and type(a9.teleportTo) == "function"
									and type(a9.performAttackCycle) == "function"
								then
									local bL = bJ:FindFirstChild("HumanoidRootPart")
										or bJ.PrimaryPart
										or bJ:FindFirstChildWhichIsA("BasePart", _T)
									if bL then
										a9.teleportTo(bL.CFrame * _cf(0, 0, 4))
										a9.performAttackCycle(bJ)
									end
								end
								return
							end
							local bL = bC.useToolByNameMatch("dumbbell")
								or bC.useToolByNameMatch("weight")
								or bC.useToolByNameMatch("train")
							if not bL then
								_pc(function()
									bo:CaptureController()
									bo:ClickButton1(_v2(0, 0))
								end)
							end
						end
						function bE.step()
							local bH = bE.getFreeSkillPoints()
							local bI = bC.getNumValue("Coins", 0)
							local bJ = {}
							for _, bK in _ip(bd) do
								_tin(bJ, _sf("%s:%d", bK:sub(1, 3), _mf(bE.getStatValue(bK))))
							end
							bC.setLabel(
								"StatSummary",
								_sf(
									"SP Free: %d (Spent: %d) | Silver: %d | %s",
									bH,
									bw.StatSpentSession,
									_mf(bI),
									_tcc(bJ, " ")
								)
							)
							if
								(bc("AutoSkillPoints", _F) or bc("AutoLevelStats", _F))
								and bH > 0
								and not bC.onCooldown("auto_sp")
							then
								bC.setCooldown("auto_sp", 0.85)
								bE.spendSkillPointsOnce()
							end
							if bc("AutoTrainStats", _F) then
								bE.runTrainingStep()
							end
							if bc("AutoUpgradeWeapon", _F) and not bC.onCooldown("auto_wep_upg") then
								bC.setCooldown("auto_wep_upg", 8.0)
								if bI >= 500 then
									bE.tryUpgradeWeapon()
								end
							end
							if bc("AutoUpgradeBroom", _F) and not bC.onCooldown("auto_broom_upg") then
								bC.setCooldown("auto_broom_upg", 10.0)
								if bI >= 500 then
									bE.tryUpgradeBroom()
								end
							end
						end
						if a5 and a5.ProgMarks then
							local bH = a5.ProgMarks:AddGroupbox("Training & Stat Allocator", "dumbbell")
							by.StatSummary = bH:AddLabel("SP Free: 0 | Silver: 0")
							if not bC.hasControl("StatAllocMode") then
								bH:AddDropdown("StatAllocMode", {
									Text = "Allocation Strategy",
									Values = bF,
									Default = "Evenly",
									Callback = function(v)
										a6.StatAllocMode = _ts(v or "Evenly")
										bw.StatAllocMode = a6.StatAllocMode
									end,
								})
							end
							if not bC.hasControl("StatBatchSize") then
								bH:AddSlider("StatBatchSize", {
									Text = "Points Per Step",
									Default = 1,
									Min = 1,
									Max = 25,
									Decimals = 0,
									Callback = function(v)
										local n = _mc(_tn(v) or 1, 1, 25)
										a6.StatBatchSize = n
										bw.StatBatchSize = n
									end,
								})
							end
							if not bC.hasControl("AutoSkillPoints") then
								bH:AddToggle("AutoSkillPoints", {
									Text = "Auto Spend Skill Points",
									Description = "Automatically allocates TotalSkillPoints - SkillPointsSpent using your strategy",
									Default = _F,
									Callback = function(v)
										a6.AutoSkillPoints = v == _T
									end,
								})
							end
							if not bC.hasControl("AutoTrainStats") then
								bH:AddToggle("AutoTrainStats", {
									Text = "Auto Train (Dummies / Weights)",
									Description = "Finds nearby training dummies or weight tools to build stats safely",
									Default = _F,
									Callback = function(v)
										a6.AutoTrainStats = v == _T
										bw.AutoTrainStats = a6.AutoTrainStats
									end,
								})
							end
							if not bC.hasControl("AutoUpgradeWeapon") then
								bH:AddToggle("AutoUpgradeWeapon", {
									Text = "Auto Upgrade Weapon",
									Default = _F,
									Callback = function(v)
										a6.AutoUpgradeWeapon = v == _T
										bw.AutoUpgradeWeapon = a6.AutoUpgradeWeapon
									end,
								})
							end
							if not bC.hasControl("AutoUpgradeBroom") then
								bH:AddToggle("AutoUpgradeBroom", {
									Text = "Auto Upgrade Broom",
									Default = _F,
									Callback = function(v)
										a6.AutoUpgradeBroom = v == _T
										bw.AutoUpgradeBroom = a6.AutoUpgradeBroom
									end,
								})
							end
							for _, bI in _ip(bd) do
								local bJ = "StatCap" .. bI
								if not bC.hasControl(bJ) then
									bH:AddSlider(bJ, {
										Text = bI .. " Cap",
										Default = 999,
										Min = 10,
										Max = 999,
										Decimals = 0,
										Callback = function(v)
											local bK = _tn(v) or 999
											a6[bJ] = bK
											bw.StatCaps[bI] = bK
										end,
									})
								end
							end
							bH:AddButton({
								Text = "Spend All Free Skill Points",
								Callback = function()
									local bI = 0
									for _ = 1, 50 do
										local n = bE.spendSkillPointsOnce()
										if n <= 0 then
											break
										end
										bI += n
										_tkw(0.08)
									end
									bC.notify("Stats", _sf("Allocated %d skill points", bI), 3)
								end,
							})
							bH:AddButton({
								Text = "Sync Power Output Now",
								Callback = function()
									local bI = _tn(bc("PowerOutput", a6.PowerOutput)) or 100
									local ok, bJ = bE.adjustPowerOutputVerified(bI)
									bC.notify(
										"Power Output",
										ok and ("Set to " .. _ts(bJ) .. "%") or "Failed to adjust power output",
										3
									)
								end,
							})
						end
					end
					local bF = {}
					bs.Relics = bF
					do
						local bG = bC.readJsonFile(
							"relic_hunt.json",
							{ captures = 0, returns = 0, fused = 0, dungeonClears = 0, lastServer = "" }
						)
						local bH = { Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythic = 6 }
						local bI = {
							"Relic",
							"Artifact",
							"Core",
							"Essence",
							"Grimoire Page",
							"Scorpion Carapace",
							"Pseudoscorpion's Core",
							"Mycelium Essence",
							"Horn Mouthpiece",
							"Fragment of War",
							"Blessing of Prometheus",
							"Blessing of Loki",
						}
						local function bJ(bK)
							if type(bK) ~= "string" then
								return _F
							end
							local bL = bK:lower()
							if bL == "relicblast" then
								return _F
							end
							if bL:find("relic", 1, _T) and not bL:find("core", 1, _T) then
								return _T
							end
							if bL:find("flag", 1, _T) or bL:find("ctf", 1, _T) then
								return _T
							end
							return _F
						end
						local function bK(bL)
							if type(bL) ~= "string" then
								return _F
							end
							local bM = bL:lower()
							return bL == "CTF"
								or bL:find("CTF", 1, _T) ~= nil
								or bM:find("relic", 1, _T) ~= nil
								or bM:find("flag", 1, _T) ~= nil
						end
						function bF.isInsideRelicGrounds(bL)
							if not bL then
								return _F
							end
							local bM = workspace:FindFirstChild("Zones")
							local bN = bM and bM:FindFirstChild("Relic Grounds")
							if not bN then
								return _F
							end
							local bO = bN:IsA("BasePart") and bN or bN:FindFirstChildWhichIsA("BasePart", _T)
							if not bO then
								return _F
							end
							local bP = bO.CFrame:PointToObjectSpace(bL)
							local bQ = bO.Size
							return _ma(bP.X) <= bQ.X / 2 and _ma(bP.Y) <= (bQ.Y / 2 + 40) and _ma(bP.Z) <= bQ.Z / 2
						end
						function bF.getEventState()
							local bL = workspace:GetAttribute("ActivePvPEvent")
								or (bq and bq:GetAttribute("ActivePvPEvent"))
								or workspace:GetAttribute("CurrentActiveEvent")
							local bM = workspace:GetAttribute("EventRunId") or (bq and bq:GetAttribute("EventRunId"))
							local bN = _tn(workspace:GetAttribute("NextPvEEventAt"))
							local bO = _tn(bq and bq:GetAttribute("EventKills")) or 0
							local bP = bK(_ts(bL or ""))
							local pg = bC.getPlayerGui()
							local bQ = pg
								and (pg:FindFirstChild("EventGui", _T) or pg:FindFirstChild("RelicEventUI", _T))
							if bQ and bQ.Parent then
								bP = _T
							end
							return {
								active = bL ~= nil and bL ~= _F and _ts(bL) ~= "",
								name = _ts(bL or ""),
								isCTF = bP,
								runId = bM,
								nextAt = bN,
								kills = bO,
							}
						end
						function bF.getEventWindowText()
							local t = os.date("!*t")
							local bL = t.min
							local bM = t.sec
							local bN = (bL < 5) and 5 or ((bL < 35) and 35 or 65)
							local bO = bN - bL - 1
							local bP = 60 - bM
							if bP == 60 then
								bP = 0
								bO += 1
							end
							local bQ = (bL == 5 or bL == 35)
							local bR = (bL >= 5 and bL < 20) or (bL >= 35 and bL < 50)
							if bQ then
								return _sf("Window: INVITE OPEN (%ds left)", 60 - bM)
							elseif bR then
								return _sf("Window: Active Phase (:05/:35 +15m)")
							end
							return _sf("Next Invite (:05/:35): %dm %ds", _mx(0, bO), bP)
						end
						function bF.scanRelicEntities()
							local bL = {}
							local bM = {}
							local bN = _ts(bC.getDataValue("Academy", ""))
							local bO = {
								workspace:FindFirstChild("EventMapAssets"),
								workspace:FindFirstChild("Interactables"),
								workspace,
							}
							for _, bP in _ip(bO) do
								if bP then
									for _, bQ in _ip(bP:GetDescendants()) do
										if not bM[bQ] and (bQ:IsA("Model") or bQ:IsA("BasePart")) then
											local bR = bQ.Name == "EventMarkerModel"
												or bQ.Name == "EventMarker"
												or bJ(bQ.Name)
											if bR then
												bM[bQ] = _T
												local bS = bC.getInstancePosition(bQ)
												local bT = _ts(
													bQ:GetAttribute("Academy")
														or bQ:GetAttribute("Team")
														or bQ:GetAttribute("Side")
														or ""
												)
												local bU = "neutral"
												if #bN > 0 and #bT > 0 then
													bU = (bT == bN) and "friendly" or "enemy"
												end
												_tin(
													bL,
													{
														inst = bQ,
														name = bQ.Name,
														pos = bS,
														side = bT,
														relation = bU,
														prompt = bC.findPromptOn(bQ),
													}
												)
											end
										end
									end
								end
							end
							return bL
						end
						function bF.findReturnPedestal()
							local bL = _ts(bC.getDataValue("Academy", ""))
							for _, bM in _ip(workspace:GetDescendants()) do
								if bM:IsA("BasePart") or bM:IsA("Model") then
									local bN = bM.Name:lower()
									if
										bN:find("pedestal", 1, _T)
										or bN:find("altar", 1, _T)
										or bN:find("returnzone", 1, _T)
										or bN:find("base", 1, _T)
									then
										local bO = _ts(bM:GetAttribute("Academy") or bM:GetAttribute("Team") or "")
										if #bO == 0 or #bL == 0 or bO == bL then
											local bP = bC.getInstancePosition(bM)
											if bP and bF.isInsideRelicGrounds(bP) then
												return bM, bP
											end
										end
									end
								end
							end
							return nil, nil
						end
						function bF.scanFusionInventory()
							local bL = {}
							local bp = bC.getBackpack()
							local bM = bC.getCharacter()
							local bN = _ts(
								bc("DestroyKeepList", a6.DestroyKeepList or "Scroll, Key, Relic, Core, Essence")
							):lower()
							local function bO(bP)
								if not bP then
									return
								end
								for _, bQ in _ip(bP:GetChildren()) do
									local bR = bQ:IsA("Tool")
										or bQ:IsA("Folder")
										or bQ:IsA("IntValue")
										or bQ:IsA("StringValue")
									if bR then
										local bS = bQ.Name:lower()
										local bT = _F
										for _, kw in _ip(bI) do
											if bS:find(kw:lower(), 1, _T) then
												bT = _T
												break
											end
										end
										if
											bT
											or bQ:GetAttribute("IsRelic")
											or bQ:GetAttribute("IsArtifact")
											or bQ:GetAttribute("FusionMaterial")
										then
											local bU =
												_ts(bQ:GetAttribute("Rarity") or bQ:GetAttribute("Tier") or "Common")
											local bV = 1
											if bQ:IsA("IntValue") or bQ:IsA("NumberValue") then
												bV = _mx(1, _mf(bQ.Value))
											elseif bQ:GetAttribute("Quantity") then
												bV = _mx(1, _tn(bQ:GetAttribute("Quantity")) or 1)
											end
											local bW = bQ:GetAttribute("Locked") == _T
												or bQ:GetAttribute("Equipped") == _T
												or bN:find("!" .. bS, 1, _T) ~= nil
											_tin(
												bL,
												{ instance = bQ, name = bQ.Name, rarity = bU, rank = bH[bU] or 1, qty = bV, locked = bW }
											)
										end
									end
								end
							end
							bO(bp)
							bO(bM)
							bO(bC.getDataInst("Inventory"))
							bO(bC.getDataInst("Relics"))
							bO(bC.getDataInst("Artifacts"))
							return bL
						end
						function bF.performArtifactFusion()
							if bC.onCooldown("act:fusion") then
								return _F, "Fusion cooling down"
							end
							local bL = bF.scanFusionInventory()
							local bM = _ts(bc("RelicFusionMinTier", bw.RelicFusionMinTier) or "Common")
							local bN = bH[bM] or 1
							local bO = {}
							for _, bP in _ip(bL) do
								if not bP.locked and bP.rank >= bN then
									_tin(bO, bP)
								end
							end
							if #bO < 2 then
								return _F, _sf("Need 2+ fusable relics (found %d)", #bO)
							end
							bC.setCooldown("act:fusion", 4.0)
							table.sort(bO, function(a, b)
								return a.rank < b.rank
							end)
							local bP = a9
								and a9.findInstanceByName
								and (
									a9.findInstanceByName("Fusion", workspace)
									or a9.findInstanceByName("Relic Altar", workspace)
									or a9.findInstanceByName("Great Mage", workspace)
								)
							if bP then
								bC.travelAndInteract(bP, 10)
							end
							local a, b = bO[1], bO[2]
							local ok = bC.sendRemote("FuseRelics", a.name, b.name)
							if not ok then
								ok = bC.sendRemote("UnnaturalFusion", { a.name, b.name })
							end
							if not ok then
								ok = bC.sendRemote("Fusion", a.name, b.name)
							end
							bw.RelicStats.fused += 1
							bG.fused = (bG.fused or 0) + 1
							bC.writeJsonFile("relic_hunt.json", bG)
							bC.setLabel("RelicStatus", _sf("Status: Fused %s + %s", a.name, b.name))
							return _T, a.name .. " + " .. b.name
						end
						function bF.countDungeonKeys()
							local bL = bC.getNumValue("Inventory.Key", 0)
							for _, t in
								_ip(bC.collectToolsByFilter(function(bM)
									return bM.Name:lower():find("key", 1, _T) ~= nil
										and not bM.Name:lower():find("withered", 1, _T)
								end))
							do
								bL += _tn(t:GetAttribute("Quantity")) or 1
							end
							return bL
						end
						function bF.runDungeonFarmStep()
							local bL = bC.getHumanoid()
							local bM = bC.getRoot()
							if not bL or not bM or bL.Health <= 0 then
								return
							end
							local bN = _tn(bc("RetreatAtHp", a6.RetreatAtHp)) or 25
							if bL.MaxHealth > 0 and (bL.Health / bL.MaxHealth) * 100 <= bN then
								if a6.RetreatPos and a9 and a9.teleportTo then
									a9.teleportTo(a6.RetreatPos)
								end
								bC.setLabel("RelicStatus", "Status: Dungeon retreat (low HP)")
								return
							end
							if bc("RelicAutoCraftDungeonKey", _F) and not bC.onCooldown("craft_dungeon_key") then
								if bF.countDungeonKeys() < 1 then
									local bO = bC.getNumValue("Inventory.Iron", bC.getNumValue("Materials.Iron", 0))
									if bO >= 3 then
										bC.setCooldown("craft_dungeon_key", 10.0)
										bC.sendRemote("CraftKey", "Key")
									end
								end
							end
							local bO = {
								"Exalted Justice",
								"Abominable Myth",
								"Conquerer of Sands",
								"Monarch of Frost",
								"Father of Forests",
								"The Hurricane, Zephyr",
								"Minotaur",
								"Treant",
							}
							if a9 and type(a9.selectNearestMob) == "function" then
								local bP = nil
								for _, bQ in _ip(bO) do
									bP = a9.selectNearestMob({ [bQ] = _T }, _F)
									if bP then
										break
									end
								end
								if not bP then
									bP = a9.selectNearestMob(nil, _F)
								end
								if bP then
									local bQ = bP:FindFirstChild("HumanoidRootPart") or bP.PrimaryPart
									if bQ and a9.teleportTo and a9.getTargetOffsetCFrame and a9.performAttackCycle then
										bC.setLabel("RelicStatus", "Status: Dungeon clearing " .. bP.Name)
										a9.teleportTo(a9.getTargetOffsetCFrame(bQ))
										a9.performAttackCycle(bP)
										return
									end
								end
							end
							local bP = a9
								and a9.findInstanceByName
								and (
									a9.findInstanceByName("Relic Grounds", workspace)
									or a9.findInstanceByName("Chambers of Hell", workspace)
									or a9.findInstanceByName("Domain of the Monarch", workspace)
								)
							if bP then
								bC.setLabel("RelicStatus", "Status: Heading to " .. bP.Name)
								bC.travelAndInteract(bP, 12)
							else
								bC.setLabel("RelicStatus", "Status: Waiting for dungeon wave/portal")
							end
						end
						function bF.checkTeleportReadinessHints()
							if not bc("RelicSniperHop", _F) and not bc("RelicServerHop", a6.RelicServerHop) then
								return
							end
							if bC.onCooldown("relic_hop_hint") then
								return
							end
							bC.setCooldown("relic_hop_hint", 20.0)
							if not bc("LobbyAutoPlay", a6.LobbyAutoPlay) then
								bC.notify(
									"Relic Hunt",
									"Relic hunt: turn on Auto Play (Lobby) so you load in after each hop",
									6
								)
							end
						end
						function bF.trySniperServerHop()
							if bC.onCooldown("relic_sniper_hop") then
								return _F
							end
							if bC.isInDetention() or bC.isCombatTagged() then
								return _F
							end
							bC.setCooldown("relic_sniper_hop", 12.0)
							local bL = _tn(bc("RelicSniperMaxPlayers", bw.RelicSniperMaxPlayers)) or 18
							local bM = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100",
								game.PlaceId
							)
							local ok, bN = _pc(game.HttpGet, game, bM)
							if ok and type(bN) == "string" then
								local bO, bP = _pc(bl.JSONDecode, bl, bN)
								if bO and type(bP) == "table" and type(bP.data) == "table" then
									for _, bQ in _ip(bP.data) do
										local bR = _tn(bQ.playing) or 0
										local bS = _tn(bQ.maxPlayers) or 100
										if bQ.id and bQ.id ~= game.JobId and bR < bS and bR <= bL then
											bG.lastServer = bQ.id
											bC.writeJsonFile("relic_hunt.json", bG)
											bC.setLabel(
												"RelicStatus",
												_sf("Status: Hopping to %s (%d/%d)", _ts(bQ.id):sub(1, 8), bR, bS)
											)
											_pc(bm.TeleportToPlaceInstance, bm, game.PlaceId, bQ.id, bq)
											return _T
										end
									end
								end
							end
							if a9 and type(a9.serverHop) == "function" then
								a9.serverHop(bc("HopMode", a6.HopMode or "Smallest"))
							end
							return _F
						end
						function bF.step()
							local ev = bF.getEventState()
							bC.setLabel("RelicEventWindow", bF.getEventWindowText())
							bC.setLabel(
								"RelicRunStats",
								_sf(
									"Captures: %d | Returns: %d | Fused: %d | Kills: %d | Event: %s",
									bw.RelicStats.captures,
									bw.RelicStats.returns,
									bw.RelicStats.fused,
									ev.kills,
									ev.active and ev.name or "None"
								)
							)
							if ev.isCTF then
								if bw.RelicRunStart == nil or bw.RelicLastEventRun ~= ev.runId then
									bw.RelicRunStart = os.clock()
									bw.RelicLastEventRun = ev.runId
									bw.RelicStats.captures = 0
									bw.RelicStats.returns = 0
									bw.RelicStats.secured = 0
								end
							elseif bw.RelicRunStart ~= nil then
								bC.notify(
									"Relic Event Over",
									_sf(
										"Relic event over: %d brought home, %d returned",
										bw.RelicStats.captures,
										bw.RelicStats.returns
									),
									5
								)
								bw.RelicRunStart = nil
							end
							if bc("RelicFusionEnabled", _F) and not bC.onCooldown("auto_fusion_tick") then
								bC.setCooldown("auto_fusion_tick", 5.0)
								bF.performArtifactFusion()
							end
							if bc("RelicDungeonFarm", _F) then
								bF.runDungeonFarmStep()
								return
							end
							if bc("AutoRelicFarm", a6.AutoRelicFarm) then
								bF.checkTeleportReadinessHints()
								if not ev.active and bc("AutoJoinRelic", a6.AutoJoinRelic) then
									bC.throttledSend("join_relic", 4.0, "JoinEvent", "Relic")
								end
								local bL = _ts(bc("RelicFarmMode", bw.RelicFarmMode) or "Capture & Return")
								local bM = bC.hasCharState("ChestCarrying")
									or bC.hasCharState("RelicCarrying")
									or #bC.collectToolsByFilter(function(t)
										return bJ(t.Name)
									end) > 0
								if bM then
									local bN, bO = bF.findReturnPedestal()
									if bN and bO then
										bC.setLabel("RelicStatus", "Status: Returning Relic to base")
										bC.travelAndInteract(bN, 8)
										bw.RelicStats.captures += 1
										bG.captures = (bG.captures or 0) + 1
										bC.writeJsonFile("relic_hunt.json", bG)
										return
									end
								end
								local bN = bF.scanRelicEntities()
								local bO = nil
								for _, r in _ip(bN) do
									if bL == "Defend & Return" and r.relation == "friendly" then
										bO = r
										break
									elseif bL ~= "Defend & Return" and r.relation ~= "friendly" then
										bO = r
										break
									end
								end
								if not bO and #bN > 0 then
									bO = bN[1]
								end
								if bO then
									bC.setLabel("RelicStatus", "Status: Securing " .. bO.name)
									bC.travelAndInteract(bO.inst, 8)
									if bO.relation == "friendly" then
										bw.RelicStats.returns += 1
										bG.returns = (bG.returns or 0) + 1
									else
										bw.RelicStats.secured += 1
									end
								elseif bc("RelicSniperHop", _F) then
									bF.trySniperServerHop()
								else
									bC.setLabel(
										"RelicStatus",
										ev.active and "Status: Scanning Relic Grounds..."
											or "Status: Waiting for Relic Event"
									)
								end
							else
								bC.setLabel("RelicStatus", "Status: Idle")
							end
						end
						if bq then
							ba("RelicBlastWatch")
							a7.RelicBlastWatch = workspace.DescendantAdded:Connect(function(bL)
								if bL and bL.Name == "RelicBlast" then
									bw.RelicStats.secured += 1
								end
							end)
						end
						if a5 and a5.ProgRelic then
							local bL = a5.ProgRelic:AddGroupbox("Relic Fusion & Dungeon Farm", "gem")
							by.RelicStatus = bL:AddLabel("Status: Idle")
							by.RelicRunStats = bL:AddLabel("Captures: 0 | Returns: 0 | Fused: 0")
							by.RelicEventWindow = bL:AddLabel("Next Invite (:05/:35): -")
							if not bC.hasControl("RelicFarmMode") then
								bL:AddDropdown("RelicFarmMode", {
									Text = "Relic Role Mode",
									Values = { "Capture & Return", "Defend & Return", "Nearest Relic" },
									Default = "Capture & Return",
									Callback = function(v)
										a6.RelicFarmMode = _ts(v or "Capture & Return")
										bw.RelicFarmMode = a6.RelicFarmMode
									end,
								})
							end
							if not bC.hasControl("RelicFusionEnabled") then
								bL:AddToggle("RelicFusionEnabled", {
									Text = "Auto Artifact / Relic Fusion",
									Description = "Fuses duplicate or low-tier relics via Unnatural Fusion when 2+ eligible items exist",
									Default = _F,
									Callback = function(v)
										a6.RelicFusionEnabled = v == _T
										bw.RelicFusionEnabled = a6.RelicFusionEnabled
									end,
								})
							end
							if not bC.hasControl("RelicFusionMinTier") then
								bL:AddDropdown("RelicFusionMinTier", {
									Text = "Fusion Minimum Rarity",
									Values = { "Common", "Uncommon", "Rare", "Epic" },
									Default = "Common",
									Callback = function(v)
										a6.RelicFusionMinTier = _ts(v or "Common")
										bw.RelicFusionMinTier = a6.RelicFusionMinTier
									end,
								})
							end
							if not bC.hasControl("RelicDungeonFarm") then
								bL:AddToggle("RelicDungeonFarm", {
									Text = "Auto Relic Dungeon Farm",
									Description = "Clears Relic Grounds / Chambers of Hell waves and bosses with retreat protection",
									Default = _F,
									Callback = function(v)
										a6.RelicDungeonFarm = v == _T
										bw.RelicDungeonFarm = a6.RelicDungeonFarm
									end,
								})
							end
							if not bC.hasControl("RelicAutoCraftDungeonKey") then
								bL:AddToggle("RelicAutoCraftDungeonKey", {
									Text = "Craft Key For Dungeon (3 Iron)",
									Default = _F,
									Callback = function(v)
										a6.RelicAutoCraftDungeonKey = v == _T
										bw.RelicAutoCraftDungeonKey = a6.RelicAutoCraftDungeonKey
									end,
								})
							end
							if not bC.hasControl("RelicSniperHop") then
								bL:AddToggle("RelicSniperHop", {
									Text = "Relic Event Sniper Hop",
									Description = "Hops to low-population servers when no relic event is active",
									Default = _F,
									Callback = function(v)
										a6.RelicSniperHop = v == _T
										bw.RelicSniperHop = a6.RelicSniperHop
									end,
								})
							end
							if not bC.hasControl("RelicSniperMaxPlayers") then
								bL:AddSlider("RelicSniperMaxPlayers", {
									Text = "Sniper Max Players",
									Default = 18,
									Min = 2,
									Max = 35,
									Decimals = 0,
									Callback = function(v)
										local n = _tn(v) or 18
										a6.RelicSniperMaxPlayers = n
										bw.RelicSniperMaxPlayers = n
									end,
								})
							end
							bL:AddButton({
								Text = "Fuse Relics Now",
								Callback = function()
									local ok, bM = bF.performArtifactFusion()
									bC.notify("Relic Fusion", ok and ("Fused: " .. _ts(bM)) or _ts(bM), 3)
								end,
							})
							bL:AddButton({
								Text = "Join Relic Event Now",
								Callback = function()
									bC.sendRemote("JoinEvent", "Relic")
									bC.notify("Relic Event", "Sent JoinEvent (Relic)", 3)
								end,
							})
							bL:AddButton({
								Text = "Scan Inventory Relics",
								Callback = function()
									local bM = bF.scanFusionInventory()
									bC.notify("Relic Scanner", _sf("Found %d relic/artifact items", #bM), 3)
								end,
							})
						end
					end
					local bG = {}
					bs.Bounties = bG
					do
						local bH = { E = 0, D = 1, C = 2, B = 3, A = 4, S = 5, Z = 6 }
						local function bI(bJ)
							return bC.getNumValue("Stats.Level", 1, bJ)
						end
						local function bJ(bK)
							local r = _ts(bC.getDataValue("Stats.LevelRank", "E", bK))
							return bH[r] or 0
						end
						function bG.getBountyTrackerTool()
							local bK = bC.collectToolsByFilter(function(t)
								return t:FindFirstChild("BountyObject") ~= nil or t:FindFirstChild("BountyTag") ~= nil
							end)
							return bK[1]
						end
						function bG.getActiveBountyTarget()
							local bK = bG.getBountyTrackerTool()
							if bK then
								local bL = bK:FindFirstChild("BountyObject")
								if bL and bL:IsA("ObjectValue") and bL.Value and bL.Value:IsA("Player") then
									return bL.Value, bK
								end
							end
							local bL = bq and bq:FindFirstChild("BountyObject", _T)
							if bL and bL:IsA("ObjectValue") and bL.Value and bL.Value:IsA("Player") then
								return bL.Value, bL.Parent
							end
							return nil, bK
						end
						function bG.collectSkullTrophies()
							return bC.collectToolsByFilter(function(t)
								return t.Name == "Skull Trophy" or t.Name:lower():find("skull trophy", 1, _T) ~= nil
							end)
						end
						function bG.isTargetValid(bK)
							if not bK or bK == bq or not bK.Parent then
								return _F, "Invalid player"
							end
							if not bK.Character then
								return _F, "No character"
							end
							local bL = bK.Character:FindFirstChildOfClass("Humanoid")
							local bM = bK.Character:FindFirstChild("HumanoidRootPart")
							if not bL or not bM or bL.Health <= 0 then
								return _F, "Dead"
							end
							if
								bK.Character:FindFirstChildOfClass("ForceField") or bK:GetAttribute("SpawnProtected")
							then
								return _F, "Spawn protected"
							end
							if bC.isGripped(bK.Character) then
								return _F, "Already gripped"
							end
							if not bc("BountyHuntFriends", a6.BountyHuntFriends) then
								local bN, bO = _pc(bq.IsFriendsWith, bq, bK.UserId)
								if bN and bO then
									return _F, "Friend"
								end
							end
							local bN = bC.getNumValue("Stats.Level", 1)
							local bO = bI(bK)
							local bP = _tn(bc("BountyMaxLevelAbove", bw.BountyMaxLevelAbove)) or 15
							if bO > bN + bP then
								return _F, "Level too high"
							end
							return _T, "Valid"
						end
						function bG.selectBestTarget()
							local bK = bC.getRoot()
							if not bK then
								return nil
							end
							local bL = _ts(bc("BountyTargetOrder", bw.BountyTargetOrder) or "Lowest Level")
							local bM = {}
							for _, bN in _ip(bj:GetPlayers()) do
								local ok = bG.isTargetValid(bN)
								if ok then
									local bO = bN.Character:FindFirstChild("HumanoidRootPart")
									local bP = bO and (bO.Position - bK.Position).Magnitude or 99999
									_tin(
										bM,
										{
											player = bN,
											level = bI(bN),
											rank = bJ(bN),
											stars = _tn(bN:GetAttribute("BountyStars") or bN:GetAttribute("Stars"))
												or 0,
											dist = bP,
										}
									)
								end
							end
							if #bM == 0 then
								return nil
							end
							table.sort(bM, function(a, b)
								if bL == "Nearest" then
									return a.dist < b.dist
								elseif bL == "Highest Level" then
									return a.level > b.level
								elseif bL == "Highest Stars" then
									if a.stars == b.stars then
										return a.level < b.level
									end
									return a.stars > b.stars
								end
								if a.level == b.level then
									return a.dist < b.dist
								end
								return a.level < b.level
							end)
							return bM[1]
						end
						function bG.takeBountyFor(bK)
							local bL = a9 and a9.findInstanceByName and a9.findInstanceByName("Arrow", workspace)
							if bL then
								local bM = bC.getRoot()
								local bN = bC.getInstancePosition(bL)
								if bM and bN and (bN - bM.Position).Magnitude <= 40 then
									bC.travelAndInteract(bL, 10)
								end
							end
							if bK and #bK > 0 then
								bC.sendRemote("TakeBounty", 5, "ioi", bK)
							else
								bC.sendRemote("TakeBounty", 5, "FindActiveBounty")
							end
							bw.BountyCurrent = { name = bK or "Active", startedAt = os.clock(), drops = 0, dropAt = 0 }
							bw.BountyStats.bounties += 1
						end
						function bG.dropCurrentBounty(bK)
							local bL, bM = bG.getActiveBountyTarget()
							local bN = bw.BountyCurrent
							if bN and bN.drops and bN.drops >= 3 then
								return _F
							end
							local bO = os.clock()
							if bN and bN.dropAt and (bO - bN.dropAt) < 10 then
								return _F
							end
							local bP = (bL and bL.Name) or (bN and bN.name) or "FindActiveBounty"
							bC.sendRemote("TakeBounty", 5, "Clear", bP)
							if bN then
								bN.drops = (bN.drops or 0) + 1
								bN.dropAt = bO
							end
							bw.BountyStats.dropped += 1
							bw.BountyCurrent = nil
							if bK then
								bC.setLabel("BountyDetails", "Bounty: Dropped (" .. _ts(bK) .. ")")
							end
							return _T
						end
						function bG.turnInSkullsToMaria()
							local bK = bG.collectSkullTrophies()
							if #bK == 0 then
								return _F, "No Skull Trophies held"
							end
							local bL = a9 and a9.findInstanceByName and a9.findInstanceByName("Maria", workspace)
							if not bL then
								return _F, "The Serpent, Maria not found in workspace"
							end
							bC.travelAndInteract(bL, 10)
							local bM = bC.getHumanoid()
							local bN = bC.getCharacter()
							local bO = bK[1]
							if bM and bN and bO and bO.Parent ~= bN then
								a_("EquipSkull", bM.EquipTool, bM, bO)
								_tkw(0.35)
							end
							local bP = _tn(bO:GetAttribute("Stars")) or 1
							bC.setLabel("BountyDetails", _sf("Bounty: Handing Maria a %d-star skull", bP))
							bC.sendRemote("BountyRewards", 3)
							bw.BountyStats.turnedIn += 1
							return _T, _sf("Turned in skull (%d total)", bw.BountyStats.turnedIn)
						end
						function bG.gripKnockedTarget(bK)
							if not bK or bC.onCooldown("bounty_grip") then
								return _F
							end
							local bL = bK:FindFirstChild("HumanoidRootPart")
							local bM = bC.getRoot()
							if not bL or not bM then
								return _F
							end
							bC.setCooldown("bounty_grip", 1.2)
							if (bL.Position - bM.Position).Magnitude > 8 and a9 and a9.teleportTo then
								a9.teleportTo(bL.CFrame * _cf(0, 0, 2.5))
								_tkw(0.1)
							end
							if a9 and type(a9.pressKey) == "function" then
								a9.pressKey(Enum.KeyCode.B, 0.08)
							end
							bC.sendRemote("Grip")
							bC.sendRemote("CombatAction", "Grip", bK)
							return _T
						end
						function bG.hookPlayerGuiBountyListeners()
							local pg = bC.getPlayerGui()
							if not pg then
								return
							end
							ba("BountyNotifyListener")
							a7.BountyNotifyListener = pg.ChildAdded:Connect(function(bK)
								if not bK then
									return
								end
								if bK.Name == "BountyNotifyUI" then
									local bL = bK:WaitForChild("BountyType", 3)
									if bL and bL:IsA("StringValue") and bL.Value == "Hunted" then
										bw.BountyBannerAt = os.clock()
										local bM =
											_ts(bc("BountyActWhenHunted", bw.BountyActWhenHunted) or "Alert Only")
										bC.notify("Bounty Alert", "You're being hunted! Response: " .. bM, 5)
										if bM == "Retreat" and a6.RetreatPos and a9 and a9.teleportTo then
											a9.teleportTo(a6.RetreatPos)
										elseif
											bM == "Server Hop"
											and not bC.isCombatTagged()
											and a9
											and a9.serverHop
										then
											a9.serverHop(bc("HopMode", a6.HopMode or "Smallest"))
										end
									end
								elseif bK.Name == "BountyReturnUI" then
									bw.BountyLastReply = os.clock()
								end
							end)
						end
						bG.hookPlayerGuiBountyListeners()
						if bq then
							ba("BountyCharGuiRehook")
							a7.BountyCharGuiRehook = bq.CharacterAdded:Connect(function()
								task.defer(bG.hookPlayerGuiBountyListeners)
							end)
						end
						function bG.step()
							local bK = bG.collectSkullTrophies()
							local bL = bG.getActiveBountyTarget()
							bC.setLabel(
								"BountyDetails",
								_sf(
									"Bounties: %d | Turned In: %d | Skulls: %d | Target: %s",
									bw.BountyStats.bounties,
									bw.BountyStats.turnedIn,
									#bK,
									bL and bL.Name or "None"
								)
							)
							local bM = _mx(1, _tn(bc("BountySkullThreshold", bw.BountySkullThreshold)) or 1)
							if
								bc("AutoTurnInSkulls", a6.AutoTurnInSkulls)
								and #bK >= bM
								and not bC.onCooldown("turn_in_skulls")
							then
								if not bC.isCombatTagged() then
									bC.setCooldown("turn_in_skulls", 6.0)
									bG.turnInSkullsToMaria()
									return
								end
							end
							if not bc("AutoPlayerBounty", a6.AutoPlayerBounty) then
								return
							end
							local bN = bC.getHumanoid()
							local bO = _tn(bc("RetreatAtHp", a6.RetreatAtHp)) or 25
							if bN and bN.MaxHealth > 0 and (bN.Health / bN.MaxHealth) * 100 <= bO then
								if a6.RetreatPos and a9 and a9.teleportTo then
									a9.teleportTo(a6.RetreatPos)
								end
								return
							end
							local bP = _tn(bc("BountyGiveUpSec", bw.BountyGiveUpSec)) or 0
							if bP > 0 and bw.BountyCurrent and bw.BountyCurrent.startedAt then
								if os.clock() - bw.BountyCurrent.startedAt >= bP then
									bG.dropCurrentBounty("Timed out")
									return
								end
							end
							if not bL then
								if not bC.onCooldown("take_bounty") then
									bC.setCooldown("take_bounty", 3.5)
									local bQ = bG.selectBestTarget()
									if bQ then
										bG.takeBountyFor(bQ.player.Name)
									else
										bG.takeBountyFor(nil)
									end
								end
								return
							end
							local bQ, bR = bG.isTargetValid(bL)
							if not bQ then
								if bR ~= "Spawn protected" and bR ~= "Dead" then
									bG.dropCurrentBounty(bR)
								end
								return
							end
							local bS = bL.Character
							if bS then
								if bC.isKnocked(bS) and bc("BountyAutoGrip", bw.BountyAutoGrip) then
									bG.gripKnockedTarget(bS)
									return
								end
								local bT = bS:FindFirstChild("HumanoidRootPart")
								if bT and a9 and a9.teleportTo and a9.performAttackCycle then
									a9.teleportTo(bT.CFrame * _cf(0, 0, 4))
									a9.performAttackCycle(bS)
								end
							end
						end
						if a5 and a5.ProgRelic then
							local bK = a5.ProgRelic:AddGroupbox("Bounty Hunter & Skull Rewards", "skull")
							by.BountyDetails = bK:AddLabel("Bounties: 0 | Turned In: 0 | Skulls: 0 | Target: None")
							if not bC.hasControl("BountyTargetOrder") then
								bK:AddDropdown("BountyTargetOrder", {
									Text = "Target Selection Order",
									Values = { "Lowest Level", "Nearest", "Highest Level", "Highest Stars" },
									Default = "Lowest Level",
									Callback = function(v)
										a6.BountyTargetOrder = _ts(v or "Lowest Level")
										bw.BountyTargetOrder = a6.BountyTargetOrder
									end,
								})
							end
							if not bC.hasControl("BountyMaxLevelAbove") then
								bK:AddSlider("BountyMaxLevelAbove", {
									Text = "Max Level Above You",
									Default = 15,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										local n = _tn(v) or 15
										a6.BountyMaxLevelAbove = n
										bw.BountyMaxLevelAbove = n
									end,
								})
							end
							if not bC.hasControl("BountyGiveUpSec") then
								bK:AddSlider("BountyGiveUpSec", {
									Text = "Drop Bounty After (s)",
									Description = "0 = never drop automatically",
									Default = 120,
									Min = 0,
									Max = 600,
									Decimals = 0,
									Suffix = " s",
									Callback = function(v)
										local n = _tn(v) or 120
										a6.BountyGiveUpSec = n
										bw.BountyGiveUpSec = n
									end,
								})
							end
							if not bC.hasControl("BountyActWhenHunted") then
								bK:AddDropdown("BountyActWhenHunted", {
									Text = "When You're Hunted",
									Values = { "Alert Only", "Retreat", "Server Hop", "Fight Back" },
									Default = "Alert Only",
									Callback = function(v)
										a6.BountyActWhenHunted = _ts(v or "Alert Only")
										bw.BountyActWhenHunted = a6.BountyActWhenHunted
									end,
								})
							end
							if not bC.hasControl("BountyAutoGrip") then
								bK:AddToggle("BountyAutoGrip", {
									Text = "Auto Grip Knocked Bounties",
									Default = _T,
									Callback = function(v)
										a6.BountyAutoGrip = v == _T
										bw.BountyAutoGrip = a6.BountyAutoGrip
									end,
								})
							end
							if not bC.hasControl("BountySkullThreshold") then
								bK:AddSlider("BountySkullThreshold", {
									Text = "Turn In At Skull Count",
									Default = 1,
									Min = 1,
									Max = 10,
									Decimals = 0,
									Callback = function(v)
										local n = _tn(v) or 1
										a6.BountySkullThreshold = n
										bw.BountySkullThreshold = n
									end,
								})
							end
							bK:AddButton({
								Text = "Take Best Bounty Now",
								Callback = function()
									local bL = bG.selectBestTarget()
									if bL then
										bG.takeBountyFor(bL.player.Name)
										bC.notify("Bounty", "Requested bounty on " .. bL.player.Name, 3)
									else
										bG.takeBountyFor(nil)
										bC.notify("Bounty", "Requested active bounty search", 3)
									end
								end,
							})
							bK:AddButton({
								Text = "Drop Active Bounty",
								Callback = function()
									bG.dropCurrentBounty("Manual")
									bC.notify("Bounty", "Dropped current bounty", 2)
								end,
							})
							bK:AddButton({
								Text = "Turn In Skulls (Maria)",
								Callback = function()
									local ok, bL = bG.turnInSkullsToMaria()
									bC.notify("Maria", _ts(bL), 3)
								end,
							})
						end
					end
					local bH = {}
					bs.Waygates = bH
					do
						local bI = {
							EastonWaygate = { "EastonWaygate", "Easton", "Wildwood Settlement" },
							WalkisWaygate = { "WalkisWaygate", "Walkis", "Foxroot Refuge" },
							SaintWaygate = { "SaintWaygate", "Saint", "Saint Ars" },
							DesertGate = { "DesertGate", "Desert", "Amberdune Settlement" },
							TundraGate = { "TundraGate", "Tundra", "Frost" },
						}
						function bH.isWaygateUnlocked(bJ)
							local bK = bC.getDataInst("MapData.WaygatesUnlocked")
							if bK then
								local bL = bK:FindFirstChild(bJ)
								if bL and bL:IsA("BoolValue") then
									return bL.Value == _T, _T
								end
								local bM = bI[bJ]
								if bM then
									for _, bN in _ip(bM) do
										local bO = bK:FindFirstChild(bN)
										if bO and bO:IsA("BoolValue") then
											return bO.Value == _T, _T
										end
									end
								end
							end
							return bw.WaygateUnlockedCache[bJ] == _T, _F
						end
						function bH.findWaygateInstance(bJ)
							local bK = workspace:FindFirstChild("Interactables")
							local bL = bK and bK:FindFirstChild("Waygates")
							local bM = {}
							if bL then
								_tin(bM, bL)
							end
							_tin(bM, workspace)
							local bN = bI[bJ] or { bJ }
							for _, bO in _ip(bM) do
								local bP = bO:FindFirstChild(bJ, _T)
								if bP then
									return bP
								end
								for _, bQ in _ip(bN) do
									for _, bR in _ip(bO:GetDescendants()) do
										if
											(bR:IsA("Model") or bR:IsA("BasePart"))
											and bR.Name:lower():find(bQ:lower(), 1, _T)
										then
											return bR
										end
									end
								end
							end
							return nil
						end
						function bH.findNearestWaygatePrompt(bJ)
							local bK = bC.getRoot()
							if not bK then
								return nil
							end
							local bL = workspace:FindFirstChild("Interactables")
							local bM = bL and bL:FindFirstChild("Waygates")
							if not bM then
								return nil
							end
							local bN, bO = nil, _tn(bJ) or math.huge
							for _, bP in _ip(bM:GetDescendants()) do
								if bP:IsA("ProximityPrompt") and bP.Enabled then
									local bQ = bC.getInstancePosition(bP.Parent)
									if bQ then
										local d = (bQ - bK.Position).Magnitude
										if d < bO then
											bO = d
											bN = bP
										end
									end
								end
							end
							return bN, bO
						end
						function bH.getStatusSummary()
							local bJ, bK = 0, #be
							local bL = {}
							for _, bM in _ip(be) do
								local bN = bH.isWaygateUnlocked(bM)
								if bN then
									bJ += 1
								else
									_tin(bL, bM)
								end
							end
							return bJ, bK, bL
						end
						function bH.activateWaygate(bJ)
							if not bJ or #bJ == 0 then
								return _F, "Pick a waygate first"
							end
							if bc("WaygateSafeWarp", bw.WaygateSafeWarp) and bC.isCombatTagged() then
								return _F, "In combat, warp called off"
							end
							local bK = bH.findWaygateInstance(bJ)
							if not bK then
								return _F, bJ .. " not loaded in workspace"
							end
							bC.setLabel("WaygateStatus", "Status: Opening " .. bJ)
							bC.travelAndInteract(bK, 8)
							_tkw(0.35)
							local bL = bH.findNearestWaygatePrompt(20)
							if bL and a9 and type(a9.firePrompt) == "function" then
								a9.firePrompt(bL)
							end
							bC.sendRemote("UnlockWaygate", bJ)
							bC.sendRemote("Waygate", bJ)
							_tkw(0.4)
							local bM = bH.isWaygateUnlocked(bJ)
							if bM then
								bw.WaygateUnlockedCache[bJ] = _T
								return _T, bJ .. " unlocked"
							end
							return _T, "Interacted with " .. bJ
						end
						function bH.activateAllLocked()
							local _, _, bJ = bH.getStatusSummary()
							if #bJ == 0 then
								return 0, "All known waygates are unlocked"
							end
							local bK = 0
							for _, bL in _ip(bJ) do
								if S.Unloaded then
									break
								end
								if bc("WaygateSafeWarp", bw.WaygateSafeWarp) and bC.isCombatTagged() then
									bC.notify("Waygates", "In combat, warp called off", 3)
									break
								end
								local ok = bH.activateWaygate(bL)
								if ok then
									bK += 1
								end
								_tkw(0.8)
							end
							return bK, _sf("Processed %d locked waygates", bK)
						end
						function bH.step()
							local bJ, bK, bL = bH.getStatusSummary()
							bC.setLabel("WaygateStatus", _sf("Waygates: %d/%d unlocked (%d remaining)", bJ, bK, #bL))
							if bc("AutoUnlockWaygates", _F) and #bL > 0 and not bC.onCooldown("auto_waygates") then
								if bc("WaygateSafeWarp", bw.WaygateSafeWarp) and bC.isCombatTagged() then
									return
								end
								bC.setCooldown("auto_waygates", 4.0)
								bH.activateWaygate(bL[1])
							end
						end
						if a5 and a5.Travel then
							local bJ = a5.Travel:AddGroupbox("Waygate Activation & Status", "door-open")
							by.WaygateStatus = bJ:AddLabel("Waygates: 0/" .. _ts(#be) .. " unlocked")
							if not bC.hasControl("AutoUnlockWaygates") then
								bJ:AddToggle("AutoUnlockWaygates", {
									Text = "Auto Unlock Locked Waygates",
									Description = "Travels to and activates locked academy/region waygates automatically",
									Default = _F,
									Callback = function(v)
										a6.AutoUnlockWaygates = v == _T
										bw.AutoUnlockWaygates = a6.AutoUnlockWaygates
									end,
								})
							end
							if not bC.hasControl("WaygateSafeWarp") then
								bJ:AddToggle("WaygateSafeWarp", {
									Text = "Cancel Warp In Combat",
									Default = _T,
									Callback = function(v)
										a6.WaygateSafeWarp = v == _T
										bw.WaygateSafeWarp = a6.WaygateSafeWarp
									end,
								})
							end
							bJ:AddButton({
								Text = "Activate Selected Waygate",
								Callback = function()
									local bK = _ts(bc("SelectedWaygate", a6.SelectedWaygate or "EastonWaygate"))
									local ok, bL = bH.activateWaygate(bK)
									bC.notify("Waygate", _ts(bL), 3)
								end,
							})
							bJ:AddButton({
								Text = "Activate All Locked Waygates",
								Callback = function()
									_tks(function()
										local _, bK = bH.activateAllLocked()
										bC.notify("Waygates", _ts(bK), 4)
									end)
								end,
							})
							bJ:AddButton({
								Text = "Refresh Waygate Status",
								Callback = function()
									local bK, bL, bM = bH.getStatusSummary()
									bC.notify(
										"Waygates",
										_sf("%d/%d unlocked. Locked: %s", bK, bL, #bM > 0 and _tcc(bM, ", ") or "None"),
										4
									)
								end,
							})
						end
					end
					local bI = {}
					bs.Alts = bI
					do
						local bJ = bC.readJsonFile("slots.json", {})
						bw.AltSlotNames = bJ
						local function bK()
							local pg = bC.getPlayerGui()
							if not pg then
								return nil
							end
							return pg:FindFirstChild("MainMenu", _T)
								or pg:FindFirstChild("SlotMenu", _T)
								or pg:FindFirstChild("CharacterSelect", _T)
						end
						function bI.discoverSlotCards()
							local bL = bK()
							local bM = {}
							if not bL then
								return bM
							end
							for _, bN in _ip(bL:GetDescendants()) do
								if
									bN:IsA("GuiObject") and (
										bN.Name:find("Slot", 1, _T) or bN:FindFirstChild("SlotButton")
									)
								then
									local bO = bN:FindFirstChild("SlotButton") or (bN:IsA("GuiButton") and bN)
									if bO then
										local bP = _tn(bN.Name:match("%d+")) or (#bM + 1)
										local bQ = ""
										for _, bR in _ip(bN:GetDescendants()) do
											if
												bR:IsA("TextLabel")
												and #bR.Text > 0
												and not bR.Text:lower():find("slot", 1, _T)
											then
												bQ = bR.Text
												break
											end
										end
										local bR = bN:GetAttribute("Locked") == _T
											or (bN:FindFirstChild("Locked") and bN.Locked.Visible)
										_tin(
											bM,
											{
												index = bP,
												card = bN,
												button = bO,
												name = #bQ > 0 and bQ or ("Slot " .. _ts(bP)),
												locked = bR == _T,
											}
										)
										if #bQ > 0 then
											bJ[_ts(bP)] = bQ
										end
									end
								end
							end
							if next(bJ) ~= nil then
								bC.writeJsonFile("slots.json", bJ)
							end
							table.sort(bM, function(a, b)
								return a.index < b.index
							end)
							return bM
						end
						function bI.selectAndPlaySlot(bL)
							local bM = _mc(_tn(bL) or 1, 1, 8)
							if not bC.isSlotSelecting() then
								return _F, "Not on the slot menu"
							end
							local bN = _tn(bq and bq:GetAttribute("OwnedSlots"))
							if bN and bM > bN then
								return _F, "You don't own that slot"
							end
							local bO = bI.discoverSlotCards()
							for _, bP in _ip(bO) do
								if bP.index == bM then
									if bP.locked then
										return _F, "That slot is locked"
									end
									if bP.button and type(firesignal) == "function" then
										local bQ = _pc(firesignal, bP.button.MouseButton1Click)
										if bQ then
											bw.LobbyTries += 1
											return _T, "Loading " .. bP.name
										end
									end
									break
								end
							end
							local bP = a9 and a9.findRemote and a9.findRemote("ChooseSlot")
							if bP and bP:IsA("RemoteEvent") then
								_pc(bP.FireServer, bP, bM - 1)
								bw.LobbyTries += 1
								return _T, "ChooseSlot sent (" .. _ts(bM) .. ")"
							end
							local bQ = a9 and a9.findRemote and a9.findRemote("LoadSlot")
							if bQ then
								bC.sendRemote("LoadSlot", bM)
								bw.LobbyTries += 1
								return _T, "LoadSlot sent (" .. _ts(bM) .. ")"
							end
							return _F, "Couldn't press the slot"
						end
						function bI.isInputPaused()
							if bc("AltPauseWhenTabbed", bw.AltPauseWhenTabbed) and not bw.AltWindowFocused then
								return _T, "Alt-Tabbed"
							end
							if bn and bn:GetFocusedTextBox() ~= nil then
								return _T, "Chatting"
							end
							return _F, nil
						end
						function bI.getGroupRoster()
							local bL = _ts(bc("AltGroupName", a6.AltGroupName or "ZeroGroup"))
							local bM = _ts(bc("AltMainUsername", bw.AltMainUsername or "")):lower()
							local bN = nil
							local bO = {}
							for _, bP in _ip(bj:GetPlayers()) do
								if bP ~= bq then
									local bQ = _ts(bP:GetAttribute("ZeroAltGroup") or "")
									local bR = _ts(bP:GetAttribute("ZeroAltRole") or "")
									local bS = (#bM > 0 and (bP.Name:lower() == bM or bP.DisplayName:lower() == bM))
									if bS or (bQ == bL and bR == "Main") then
										bN = bP
									elseif bQ == bL and bR == "Alt" then
										_tin(bO, bP)
									end
								end
							end
							return bN, bO
						end
						function bI.broadcastAttrState()
							if not bq then
								return
							end
							local bL = _ts(bc("AltRole", a6.AltRole or "Off"))
							local bM = _ts(bc("AltGroupName", a6.AltGroupName or "ZeroGroup"))
							if bq:GetAttribute("ZeroAltRole") ~= bL then
								bq:SetAttribute("ZeroAltRole", bL)
							end
							if bq:GetAttribute("ZeroAltGroup") ~= bM then
								bq:SetAttribute("ZeroAltGroup", bM)
							end
						end
						function bI.sendCoordinatorCommand(bL)
							local bM = bC.getRoot()
							if not bM or not bq then
								return
							end
							bw.AltCommandMode = bL
							a6.AltCommandMode = bL
							bw.AltLastCommandAt = os.clock()
							bq:SetAttribute("ZeroAltCmd", bL)
							bq:SetAttribute("ZeroAltCmdPos", bM.Position)
							bq:SetAttribute("ZeroAltCmdAt", os.clock())
							if bL == "Follow" then
								bC.notify("Alts", "Alts: come to me", 2)
							elseif bL == "Hold Still" then
								bC.notify("Alts", "Alts: hold still", 2)
							elseif bL == "Released" then
								bC.notify("Alts", "Alts: released", 2)
							end
						end
						function bI.parseTradeKeepItems()
							local bL = _ts(bc("AltTradeItems", bw.AltTradeItems) or "")
							local bM = {}
							for bN in string.gmatch(bL, "[^,]+") do
								local bO = bN:match("^%s*(.-)%s*$")
								if bO and #bO > 0 then
									_tin(bM, bO:lower())
								end
							end
							return bM
						end
						function bI.handleAltTradeUI()
							if not bc("AltAutoTrade", _F) or bC.onCooldown("alt_trade") then
								return
							end
							local pg = bC.getPlayerGui()
							if not pg then
								return
							end
							local bL = pg:FindFirstChild("TradeUI", _T)
								or pg:FindFirstChild("TradeFrame", _T)
								or pg:FindFirstChild("Trade", _T)
							if not bL then
								return
							end
							local bM = (bL:IsA("GuiObject") and bL.Visible) or (bL:IsA("LayerCollector") and bL.Enabled)
							if not bM then
								return
							end
							bC.setCooldown("alt_trade", 2.0)
							local bN, bO = bI.getGroupRoster()
							local bP = {}
							if bN then
								bP[bN.Name:lower()] = _T
							end
							for _, bQ in _ip(bO) do
								bP[bQ.Name:lower()] = _T
							end
							local bQ = bI.parseTradeKeepItems()
							local bp = bC.getBackpack()
							if bp and #bQ > 0 then
								for _, bR in _ip(bp:GetChildren()) do
									if bR:IsA("Tool") then
										local bS = bR.Name:lower()
										for _, kw in _ip(bQ) do
											if bS:find(kw, 1, _T) then
												bC.sendRemote("TradeAddItem", bR.Name)
												break
											end
										end
									end
								end
							end
							for _, bR in _ip(bL:GetDescendants()) do
								if bR:IsA("TextButton") and bR.Visible then
									local bS = bR.Text:lower()
									if
										bS:find("accept", 1, _T)
										or bS:find("confirm", 1, _T)
										or bS:find("ready", 1, _T)
									then
										if type(firesignal) == "function" then
											_pc(firesignal, bR.MouseButton1Click)
										end
									end
								end
							end
							bC.sendRemote("AcceptTrade")
							bC.sendRemote("ConfirmTrade")
						end
						function bI.handleIncomingInvites()
							if not bc("AcceptMainInvites", a6.AcceptMainInvites) or bC.onCooldown("alt_invites") then
								return
							end
							local pg = bC.getPlayerGui()
							if not pg then
								return
							end
							local bL = bI.getGroupRoster()
							local bM = bL and bL.Name:lower() or _ts(bc("AltMainUsername", "")):lower()
							for _, bN in _ip(pg:GetDescendants()) do
								if bN:IsA("GuiObject") and bN.Visible then
									local bO = bN.Name:lower()
									if
										bO:find("invite", 1, _T)
										or bO:find("party", 1, _T)
										or bO:find("trade", 1, _T)
									then
										local bP = (#bM == 0)
										if not bP then
											for _, bQ in _ip(bN:GetDescendants()) do
												if bQ:IsA("TextLabel") and bQ.Text:lower():find(bM, 1, _T) then
													bP = _T
													break
												end
											end
										end
										if bP then
											for _, bQ in _ip(bN:GetDescendants()) do
												if
													bQ:IsA("TextButton")
													and bQ.Visible
													and bQ.Text:lower():find("accept", 1, _T)
												then
													bC.setCooldown("alt_invites", 1.5)
													if type(firesignal) == "function" then
														_pc(firesignal, bQ.MouseButton1Click)
													end
													bC.sendRemote("AcceptParty")
													bC.sendRemote("AcceptTrade")
													return
												end
											end
										end
									end
								end
							end
						end
						function bI.runAltRoleBehavior()
							local bL = _ts(bc("AltRole", a6.AltRole or "Off"))
							local bM, bN = bI.getGroupRoster()
							local bO = bC.getRoot()
							if not bO then
								return
							end
							if bL == "Main" then
								if bc("AutoGripAlts", a6.AutoGripAlts) then
									for _, bP in _ip(bj:GetPlayers()) do
										if bP ~= bq and bP.Character then
											local r = bP.Character:FindFirstChild("HumanoidRootPart")
											if
												r
												and (r.Position - bO.Position).Magnitude <= 85
												and bC.isKnocked(bP.Character)
												and not bC.isGripped(bP.Character)
											then
												if a9 and a9.teleportTo then
													a9.teleportTo(r.CFrame * _cf(0, 0, 2.5))
													_tkw(0.08)
												end
												if a9 and a9.pressKey then
													a9.pressKey(Enum.KeyCode.B, 0.06)
												end
												bC.sendRemote("Grip")
												break
											end
										end
									end
								end
								bC.setLabel(
									"AltStatus",
									_sf("Role: Main | Alts detected: %d | Cmd: %s", #bN, bw.AltCommandMode)
								)
								return
							elseif bL == "Alt" then
								local bP, bQ = bI.isInputPaused()
								if bP then
									bC.setLabel("AltStatus", "Role: Alt (Paused: " .. _ts(bQ) .. ")")
									return
								end
								local bR = bM and _ts(bM:GetAttribute("ZeroAltCmd") or bw.AltCommandMode)
									or bw.AltCommandMode
								local bS = _mc(_tn(bc("AltFollowDistance", bw.AltFollowDistance)) or 6, 2, 40)
								if bR == "Hold Still" then
									local bT = bC.getHumanoid()
									if bT then
										bT:Move(_V3.zero)
									end
									bC.setLabel("AltStatus", "Role: Alt (Holding Still)")
									return
								elseif bR == "Released" then
									bC.setLabel("AltStatus", "Role: Alt (Released)")
									return
								end
								local bT = bM and bM.Character and bM.Character:FindFirstChild("HumanoidRootPart")
								if bT then
									local bU = (bT.Position - bO.Position).Magnitude
									if bU > bS + 2 then
										local bV = bT.CFrame * _cf(0, 0, bS)
										if bU > 60 and a9 and a9.teleportTo then
											a9.teleportTo(bV)
										else
											local bW = bC.getHumanoid()
											if bW then
												bW:MoveTo(bV.Position)
											end
										end
									end
									bC.setLabel("AltStatus", _sf("Role: Alt | Following %s (%.0fm)", bM.Name, bU))
								else
									bC.setLabel("AltStatus", "Role: Alt | Waiting for Main character")
								end
							else
								bC.setLabel("AltStatus", "Role: Off | Lobby Tries: " .. _ts(bw.LobbyTries))
							end
						end
						function bI.step()
							bI.broadcastAttrState()
							if bC.isSlotSelecting() then
								local bL = bI.discoverSlotCards()
								bC.setLabel("LobbyStatus", _sf("Lobby: Slot menu (%d slots detected)", #bL))
								if bc("LobbyAutoPlay", a6.LobbyAutoPlay) and not bC.onCooldown("lobby_autoplay") then
									local bM = _mx(0.5, _tn(bc("LobbyDelay", bw.LobbyDelay)) or 2.0)
									bC.setCooldown("lobby_autoplay", bM)
									local bN = _tn(bc("LobbySlot", a6.LobbySlot)) or 1
									local ok, bO = bI.selectAndPlaySlot(bN)
									if ok then
										bC.setLabel("LobbyStatus", "Lobby: " .. _ts(bO))
									end
								end
							else
								bC.setLabel(
									"LobbyStatus",
									"Lobby: In-game (Slot " .. _ts(bc("LobbySlot", a6.LobbySlot or 1)) .. ")"
								)
							end
							bI.handleIncomingInvites()
							bI.handleAltTradeUI()
							bI.runAltRoleBehavior()
						end
						if bn then
							ba("AltWindowFocus")
							a7.AltWindowFocus = bn.WindowFocused:Connect(function()
								bw.AltWindowFocused = _T
							end)
							ba("AltWindowBlur")
							a7.AltWindowBlur = bn.WindowFocusReleased:Connect(function()
								bw.AltWindowFocused = _F
							end)
						end
						if a5 and a5.Alts then
							local bL = a5.Alts:AddGroupbox("Slot Selector & Lobby Controls", "layers")
							by.LobbyStatus = bL:AddLabel("Lobby: Checking...")
							if not bC.hasControl("LobbyDelay") then
								bL:AddSlider("LobbyDelay", {
									Text = "Wait First (s)",
									Description = "Seconds on the menu before picking slot",
									Default = 2,
									Min = 0,
									Max = 15,
									Decimals = 1,
									Suffix = " s",
									Callback = function(v)
										local n = _tn(v) or 2
										a6.LobbyDelay = n
										bw.LobbyDelay = n
									end,
								})
							end
							if not bC.hasControl("HopsPerSlot") then
								bL:AddSlider("HopsPerSlot", {
									Text = "Hops Per Slot",
									Description = "0 = stay on chosen slot",
									Default = 0,
									Min = 0,
									Max = 20,
									Decimals = 0,
									Callback = function(v)
										a6.HopsPerSlot = _tn(v) or 0
									end,
								})
							end
							bL:AddButton({
								Text = "Play Selected Slot Now",
								Callback = function()
									local bM = _tn(bc("LobbySlot", a6.LobbySlot)) or 1
									local _, bN = bI.selectAndPlaySlot(bM)
									bC.notify("Lobby", _ts(bN), 3)
								end,
							})
							bL:AddButton({
								Text = "Scan Lobby Slots",
								Callback = function()
									local bM = bI.discoverSlotCards()
									bC.notify("Lobby Slots", _sf("Detected %d slots on menu", #bM), 3)
								end,
							})
							local bM = a5.Alts:AddGroupbox("Alt Coordination, Follow & Trade", "link")
							by.AltStatus = bM:AddLabel("Role: Off")
							if not bC.hasControl("AltMainUsername") then
								bM:AddInput("AltMainUsername", {
									Text = "Main Account Username",
									Placeholder = "Exact username of Main (optional)",
									Default = "",
									Callback = function(v)
										a6.AltMainUsername = _ts(v or "")
										bw.AltMainUsername = a6.AltMainUsername
									end,
								})
							end
							if not bC.hasControl("AltCommandMode") then
								bM:AddDropdown("AltCommandMode", {
									Text = "Alt Command State",
									Values = { "Follow", "Hold Still", "Released" },
									Default = "Follow",
									Callback = function(v)
										a6.AltCommandMode = _ts(v or "Follow")
										bw.AltCommandMode = a6.AltCommandMode
									end,
								})
							end
							if not bC.hasControl("AltFollowDistance") then
								bM:AddSlider("AltFollowDistance", {
									Text = "Follow Distance",
									Default = 6,
									Min = 2,
									Max = 40,
									Decimals = 0,
									Callback = function(v)
										local n = _tn(v) or 6
										a6.AltFollowDistance = n
										bw.AltFollowDistance = n
									end,
								})
							end
							if not bC.hasControl("AutoGripAlts") then
								bM:AddToggle("AutoGripAlts", {
									Text = "Auto Grip Knocked Alts",
									Default = _F,
									Callback = function(v)
										a6.AutoGripAlts = v == _T
									end,
								})
							end
							if not bC.hasControl("AcceptMainInvites") then
								bM:AddToggle("AcceptMainInvites", {
									Text = "Accept Main Party / Trade Invites",
									Default = _F,
									Callback = function(v)
										a6.AcceptMainInvites = v == _T
									end,
								})
							end
							if not bC.hasControl("AltAutoTrade") then
								bM:AddToggle("AltAutoTrade", {
									Text = "Auto Confirm Alt Trades",
									Description = "Automatically adds configured items and confirms trade prompts with trusted alts",
									Default = _F,
									Callback = function(v)
										a6.AltAutoTrade = v == _T
										bw.AltAutoTrade = a6.AltAutoTrade
									end,
								})
							end
							if not bC.hasControl("AltTradeItems") then
								bM:AddInput("AltTradeItems", {
									Text = "Items To Offer In Trade",
									Default = "Silver, Skull Trophy, Relic",
									Callback = function(v)
										a6.AltTradeItems = _ts(v or "")
										bw.AltTradeItems = a6.AltTradeItems
									end,
								})
							end
							if not bC.hasControl("AltPauseWhenTabbed") then
								bM:AddToggle("AltPauseWhenTabbed", {
									Text = "Pause Follow When Alt-Tabbed",
									Default = _T,
									Callback = function(v)
										a6.AltPauseWhenTabbed = v == _T
										bw.AltPauseWhenTabbed = a6.AltPauseWhenTabbed
									end,
								})
							end
							bM:AddButton({
								Text = "Call Alts Here",
								Callback = function()
									bI.sendCoordinatorCommand("Follow")
								end,
							})
							bM:AddButton({
								Text = "Hold Alts Still",
								Callback = function()
									bI.sendCoordinatorCommand("Hold Still")
								end,
							})
							bM:AddButton({
								Text = "Release Alts",
								Callback = function()
									bI.sendCoordinatorCommand("Released")
								end,
							})
							bM:AddButton({
								Text = "Send Trade To Main / Nearest Alt",
								Callback = function()
									local bN, bO = bI.getGroupRoster()
									local bP = bN or bO[1]
									if bP then
										bC.sendRemote("TradeRequest", bP)
										bC.sendRemote("SendTrade", bP)
										bC.notify("Alt Trade", "Sent trade request to " .. bP.Name, 3)
									else
										bC.notify("Alt Trade", "No Main or Alt player found in server", 3)
									end
								end,
							})
						end
					end
					local bJ = {}
					bs.Codes = bJ
					do
						local bK = bC.readJsonFile("redeemed_codes.json", {})
						bw.RedeemedCodes = bK
						local function bL(bM)
							local bN = _ts(bM or ""):match("^%s*(.-)%s*$")
							if not bN or #bN == 0 then
								return _F, "Empty code"
							end
							local ok = bC.sendRemote("RedeemCode", bN)
							if not ok then
								ok = bC.sendRemote("PromoCode", bN)
							end
							if not ok then
								ok = bC.sendRemote("Codes", bN)
							end
							if not ok then
								local pg = bC.getPlayerGui()
								if pg then
									for _, bO in _ip(pg:GetDescendants()) do
										if bO:IsA("TextBox") and bO.Name:lower():find("code", 1, _T) then
											bO.Text = bN
											ok = _T
											break
										end
									end
								end
							end
							bK[bN] = os.time()
							bC.writeJsonFile("redeemed_codes.json", bK)
							return ok, bN
						end
						function bJ.countUnclaimed()
							local bM = 0
							for _, bN in _ip(bf) do
								if not bK[bN] then
									bM += 1
								end
							end
							return bM, #bf
						end
						function bJ.redeemSingle(bM)
							if bw.RedeemingInProgress then
								return _F, "Still redeeming"
							end
							bw.RedeemingInProgress = _T
							local ok, bN = bL(bM)
							bw.RedeemingInProgress = _F
							local bO, bP = bJ.countUnclaimed()
							bC.setLabel("CodeStatus", _sf("Codes: %d/%d claimed (%d unclaimed)", bP - bO, bP, bO))
							return ok, bN
						end
						function bJ.redeemAllUnclaimed()
							if bw.RedeemingInProgress then
								bC.notify("Promo Codes", "Still redeeming", 2)
								return 0
							end
							bw.RedeemingInProgress = _T
							local bM = 0
							for _, bN in _ip(bf) do
								if S.Unloaded then
									break
								end
								if not bK[bN] then
									bC.setLabel("CodeStatus", "Codes: Redeeming " .. bN .. "...")
									local ok = bL(bN)
									if ok then
										bM += 1
									end
									_tkw(0.25)
								end
							end
							bw.RedeemingInProgress = _F
							local bN, bO = bJ.countUnclaimed()
							bC.setLabel("CodeStatus", _sf("Codes: %d/%d claimed (%d unclaimed)", bO - bN, bO, bN))
							return bM
						end
						function bJ.step()
							local bM, bN = bJ.countUnclaimed()
							bC.setLabel("CodeStatus", _sf("Codes: %d/%d claimed (%d unclaimed)", bN - bM, bN, bM))
							if
								bc("AutoRedeemCodes", _F)
								and bM > 0
								and not bw.RedeemingInProgress
								and not bC.onCooldown("auto_redeem")
							then
								if not bC.isSlotSelecting() then
									bC.setCooldown("auto_redeem", 15.0)
									_tks(function()
										local bO = bJ.redeemAllUnclaimed()
										if bO > 0 then
											bC.notify("Promo Codes", _sf("Submitted %d unclaimed promo codes", bO), 3)
										end
									end)
								end
							end
						end
						if a5 and a5.Utility then
							local bM = a5.Utility:AddGroupbox("Promo Codes & Tracker", "ticket")
							by.CodeStatus = bM:AddLabel("Codes: Checking...")
							if not bC.hasControl("CustomPromoCode") then
								bM:AddInput("CustomPromoCode", {
									Text = "Custom Promo Code",
									Placeholder = "Enter code...",
									Default = "",
									Callback = function(v)
										a6.CustomPromoCode = _ts(v or "")
										bw.CustomPromoCode = a6.CustomPromoCode
									end,
								})
							end
							if not bC.hasControl("AutoRedeemCodes") then
								bM:AddToggle("AutoRedeemCodes", {
									Text = "Auto Redeem Unclaimed Codes",
									Description = "Automatically submits unredeemed promo codes once your save loads",
									Default = _F,
									Callback = function(v)
										a6.AutoRedeemCodes = v == _T
										bw.AutoRedeemCodes = a6.AutoRedeemCodes
									end,
								})
							end
							bM:AddButton({
								Text = "Redeem Custom Code",
								Callback = function()
									local bN = _ts(bc("CustomPromoCode", bw.CustomPromoCode) or "")
									local ok, bO = bJ.redeemSingle(bN)
									bC.notify("Promo Codes", ok and ("Submitted " .. _ts(bO)) or _ts(bO), 3)
								end,
							})
							bM:AddButton({
								Text = "Redeem Unclaimed Known Codes",
								Callback = function()
									_tks(function()
										local bN = bJ.redeemAllUnclaimed()
										bC.notify(
											"Promo Codes",
											bN > 0 and _sf("Submitted %d codes", bN)
												or "All known promo codes already submitted",
											3
										)
									end)
								end,
							})
							bM:AddButton({
								Text = "Reset Code Claim History",
								Callback = function()
									table.clear(bK)
									bC.writeJsonFile("redeemed_codes.json", bK)
									local bN, bO = bJ.countUnclaimed()
									bC.setLabel("CodeStatus", _sf("Codes: 0/%d claimed (%d unclaimed)", bO, bN))
									bC.notify("Promo Codes", "Cleared local code claim history", 2)
								end,
							})
						end
					end
					do
						local bK = { marks = 0, stats = 0, relics = 0, bounties = 0, waygates = 0, alts = 0, codes = 0 }
						local function bL(bM, bN, bO, fn)
							if not S or type(S.StepHooks) ~= "table" then
								return
							end
							_tin(S.StepHooks, {
								name = bM,
								fn = function()
									if S.Unloaded or not bs.Active then
										return
									end
									local bP = os.clock()
									if bP - (bK[bO] or 0) < bN then
										return
									end
									bK[bO] = bP
									fn()
								end,
							})
						end
						bL("ProgExt_Marks", 0.35, "marks", bD.step)
						bL("ProgExt_Stats", 0.5, "stats", bE.step)
						bL("ProgExt_Relics", 0.5, "relics", bF.step)
						bL("ProgExt_Bounties", 0.4, "bounties", bG.step)
						bL("ProgExt_Waygates", 1.25, "waygates", bH.step)
						bL("ProgExt_Alts", 0.35, "alts", bI.step)
						bL("ProgExt_Codes", 2.0, "codes", bJ.step)
						if S and type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								bs.Active = _F
								bw.RedeemingInProgress = _F
								local bM = {
									"RelicBlastWatch",
									"BountyNotifyListener",
									"BountyCharGuiRehook",
									"AltWindowFocus",
									"AltWindowBlur",
									"Answer_UpgradeWeapon",
									"Answer_UpgradeBroom",
									"Answer_AscendWeapon",
									"Answer_BountyRewards",
									"Answer_TakeBounty",
									"Answer_RedeemCode",
								}
								for _, bN in _ip(bM) do
									ba(bN)
								end
								bC.writeJsonFile("marks.json", bw.MarkTrackHistory)
							end)
						end
						bs.PlaceOverworldId = bt
					end
				end
			end)()
			if type(a0) == "function" then
				a0(aZ)
			end
		end
		do
			local a0 = (function()
				return function(a3)
					if type(a3) ~= "table" then
						return
					end
					local a4 = a3.Library
					local a5 = a3.Window
					local a6 = a3.Tabs or {}
					local S = a3.S or {}
					local a7 = a3.State or {}
					local a8 = a3.Connections or {}
					local a9 = a3.EspObjects or {}
					local a_ = a3.SavedOriginals or {}
					local ba = a3.Helpers or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or a7
					S.Connections = S.Connections or a8
					local function bc(bd)
						if game and type(game.GetService) == "function" then
							local ok, be = _pc(game.GetService, game, bd)
							if ok and be then
								return be
							end
						end
						return nil
					end
					local bd = a3.Players or bc("Players")
					local be = a3.ReplicatedStorage or bc("ReplicatedStorage")
					local bf = a3.RunService or bc("RunService")
					local bh = a3.TweenService or bc("TweenService")
					local bi = a3.UserInputService or bc("UserInputService")
					local bj = a3.ProximityPromptService or bc("ProximityPromptService")
					local bk = a3.TeleportService or bc("TeleportService")
					local bl = a3.HttpService or bc("HttpService")
					local bm = a3.Lighting or bc("Lighting")
					local bn = a3.VirtualUser or bc("VirtualUser")
					local bo = a3.VirtualInputManager or bc("VirtualInputManager")
					local bq = bc("GuiService")
					local bs = bc("Stats")
					local bt = bc("CoreGui")
					local bu = bc("TextService")
					local bw = bc("GroupService")
					local bx = a3.LocalPlayer or (bd and bd.LocalPlayer)
					local by = a3.CLEAN_SLUG or "Mashle_Academy"
					local bz = a3.PLACE_LIST
						or {
							"The Lanterncap Inn",
							"Emberbloom Forge",
							"Forest Shrine",
							"Desert Shrine",
							"Deserted Mineshaft",
							"Chambers of Hell",
							"Domain of the Monarch",
							"Relic Grounds",
							"The Shipwright",
							"Central Magic Region",
							"Hybrid Chamber",
						}
					local bA = a3.WAYGATE_NAMES
						or { "EastonWaygate", "WalkisWaygate", "SaintWaygate", "DesertGate", "TundraGate" }
					local bB = a3.NPC_LIST or {}
					local bC = a3.KNOWN_BOSSES or {}
					local bD = a3.PROMO_CODES or {}
					local bE = a3.safeCall
						or function(bF, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bG, bH = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(by) .. ":M05:" .. _ts(bF) .. "] " .. _ts(bG))
							end
							return ok, bG, bH
						end
					local bF = a3.clearConnection
						or function(bG)
							local bH = a8[bG]
							if
								bH
								and (
									_tf(bH) == "RBXScriptConnection"
									or (type(bH) == "table" and type(bH.Disconnect) == "function")
								)
							then
								_pc(function()
									bH:Disconnect()
								end)
							end
							a8[bG] = nil
						end
					local bG = a3.getFlag
						or function(bH, bI)
							if a7[bH] ~= nil then
								return a7[bH]
							end
							if a4 and a4.Flags and a4.Flags[bH] ~= nil then
								return a4.Flags[bH]
							end
							if a4 and a4.Options and a4.Options[bH] and a4.Options[bH].Value ~= nil then
								return a4.Options[bH].Value
							end
							return bI
						end
					local function bH(bI, bJ, bK, bL)
						if a4 and type(a4.Notify) == "function" then
							_pc(function()
								a4:Notify({
									Title = _ts(bI or "Katalyst"),
									Description = _ts(bJ or ""),
									Time = _tn(bK) or 3,
									Type = bL,
								})
							end)
						end
					end
					local function bI(bJ)
						if not a4 then
							return _F
						end
						local bK = a4.Options
						local bL = a4.Toggles
						return (bK == nil or bK[bJ] == nil) and (bL == nil or bL[bJ] == nil)
					end
					local function bJ()
						if workspace ~= nil then
							return workspace
						end
						return bc("Workspace")
					end
					local function bK()
						local ws = bJ()
						return ws and ws.CurrentCamera or nil
					end
					local function bL(bM)
						local p = bM or bx
						if not p then
							return nil
						end
						return p.Character
					end
					local function bM(bN)
						local c = bN or bL()
						if not c or _tf(c) ~= "Instance" then
							return nil
						end
						return c:FindFirstChildOfClass("Humanoid")
					end
					local function bN(bO)
						local c = bO or bL()
						if not c or _tf(c) ~= "Instance" then
							return nil
						end
						return c:FindFirstChild("HumanoidRootPart")
							or c:FindFirstChild("Torso")
							or c:FindFirstChild("UpperTorso")
					end
					local function bO()
						if type(getgenv) == "function" then
							local ok, bP = _pc(getgenv)
							if ok and type(bP) == "table" then
								return bP
							end
						end
						return _G
					end
					local bP = bO()
					a3.MoveExt = a3.MoveExt or {}
					a3.VisualsExt = a3.VisualsExt or {}
					local bQ = a3.MoveExt
					local bR = a3.VisualsExt
					local M5 = {
						NoFall = { char = nil, outer = nil, at = nil, inner = nil, slot = nil },
						Killbricks = { Saved = {}, Hooked = {} },
						WalkIntent = { hum = nil, dir = nil, at = 0 },
						LastSafeCFrame = nil,
						SavedFallenHeight = nil,
						ActiveTween = nil,
						NpcPosCache = {},
						SpotNotes = {},
						SpotCooldowns = {},
						EspHud = {
							ScreenGui = nil,
							Holder = nil,
							Cache = {},
							Drawings = {},
							WorldDrawings = {},
							Conns = {},
							LocalTracked = _F,
							FontName = "GothamBold",
						},
						LightingSaved = nil,
						AtmosphereSaved = {},
						Freecam = { Active = _F, CF = nil, Yaw = 0, Pitch = 0, SavedType = nil, SavedFocus = nil },
						Spectate = { Active = _F, TargetName = "", SavedSubject = nil },
						PromptSaved = {},
						AntiKickInstalled = _F,
						StaffAlerted = {},
						NearbyAlertedAt = {},
						JoinLeaveLogs = {},
						ServerDir = { AskedAt = 0, List = {}, Hooked = _F },
						PublicBrowser = {
							Servers = {},
							MapByLabel = {},
							SelectedLabel = nil,
							SortOrder = "Asc",
							MinPlayers = 0,
							MaxPlayers = 100,
							LastFetchAt = 0,
						},
						HookCooldowns = {},
						HookCounts = {},
						AutoRejoinHooked = _F,
						Labels = {},
						StepAcc = { Slow05 = 0, Slow10 = 0, Slow25 = 0, Slow50 = 0 },
					}
					S.State.Mod05 = M5
					local function bS(bT, fn)
						for _, bU in _ip(S.StepHooks) do
							if bU.name == bT then
								bU.fn = fn
								return
							end
						end
						_tin(S.StepHooks, { name = bT, fn = fn })
					end
					local function bT(bU, fn)
						for _, bV in _ip(S.RenderHooks) do
							if bV.name == bU then
								bV.fn = fn
								return
							end
						end
						_tin(S.RenderHooks, { name = bU, fn = fn })
					end
					local function bU(fn)
						if type(fn) == "function" then
							_tin(S.UnloadHooks, fn)
						end
					end
					local bV = {
						BunnyHop = _F,
						NoFallDamage = _F,
						NoKillbricks = _F,
						FreezeChar = _F,
						SitChar = _F,
						SelectedPlayerTP = "",
						PlayerTPMode = "Behind",
						SpectatePlayer = _F,
						AcademyColorBoxes = a7.AcademyColorBoxes ~= nil and a7.AcademyColorBoxes or _T,
						ShowLocalPlayer = _F,
						ShowEspDistance = a7.ShowEspDistance ~= nil and a7.ShowEspDistance or _T,
						ShowEspHealth = a7.ShowEspHealth ~= nil and a7.ShowEspHealth or _T,
						ShowEspWeapon = a7.ShowEspWeapon ~= nil and a7.ShowEspWeapon or _T,
						HudEspBox = _T,
						HudEspGlow = _T,
						HudEspPosture = _T,
						HudEspDetails = _T,
						HudEspAllies = _T,
						PlayerTracers = _F,
						BossESP = _F,
						BossESPColor = _cr(255, 70, 95),
						NpcESP = _F,
						NpcESPColor = _cr(120, 255, 190),
						EventMarkerESP = a7.EventMarkerESP ~= nil and a7.EventMarkerESP or _F,
						EspFont = "GothamBold",
						NoFog = _F,
						ForceTime = _F,
						ForceHour = 14,
						Freecam = _F,
						FreecamSpeed = 80,
						HideMap = _F,
						HideAllPlayers = _F,
						StaffWarn = _F,
						StaffKick = _F,
						StaffHop = _F,
						AntiKick = _F,
						JoinLeaveLogger = _F,
						AutoRejoinDisconnect = _F,
						WebhookEnabled = _F,
						WebhookUrl = "",
						WebhookBossSpawn = _T,
						WebhookBossKill = _F,
						WebhookLevelUp = _F,
						WebhookRelicEvent = _T,
						WebhookStaffAlert = _T,
						ServerBrowserOrder = "Smallest",
						ServerMinPlayers = 0,
						ServerMaxPlayers = 100,
					}
					for k, v in _pr(bV) do
						if a7[k] == nil then
							a7[k] = v
						end
					end
					do
						local bW = _RP.new()
						bW.FilterType = Enum.RaycastFilterType.Exclude
						bW.IgnoreWater = _F
						local function bX()
							local ws = bJ()
							if not ws then
								return {}
							end
							local bY = {}
							for _, bZ in _ip({ "Entities", "Mobs", "Living", "Expeditions", "NPCs" }) do
								local f = ws:FindFirstChild(bZ)
								if f then
									_tin(bY, f)
								end
							end
							return bY
						end
						local function bY(bZ)
							if not bZ then
								return nil
							end
							local t = _tf(bZ)
							if t == "Vector3" then
								return bZ
							elseif t == "CFrame" then
								return bZ.Position
							elseif t == "table" then
								if _tn(bZ[1]) then
									return _vn(_tn(bZ[1]) or 0, _tn(bZ[2]) or 0, _tn(bZ[3]) or 0)
								end
								if _tn(bZ.X) then
									return _vn(_tn(bZ.X) or 0, _tn(bZ.Y) or 0, _tn(bZ.Z) or 0)
								end
								if bZ.pos then
									return bY(bZ.pos)
								end
								if bZ.Position then
									return bY(bZ.Position)
								end
								return nil
							elseif t == "Instance" then
								if bZ:IsA("BasePart") then
									return bZ.Position
								elseif bZ:IsA("CFrameValue") then
									return bZ.Value.Position
								elseif bZ:IsA("Vector3Value") then
									return bZ.Value
								elseif bZ:IsA("Attachment") then
									return bZ.WorldPosition
								elseif bZ:IsA("ProximityPrompt") and bZ.Parent then
									return bY(bZ.Parent)
								end
								local ok, b0 = _pc(bZ.GetPivot, bZ)
								if ok and _tf(b0) == "CFrame" then
									return b0.Position
								end
								local bp = bZ:FindFirstChildWhichIsA("BasePart", _T)
								if bp then
									return bp.Position
								end
							end
							return nil
						end
						local function bZ(b0)
							if _tf(b0) ~= "Instance" then
								return nil
							end
							if b0:IsA("BasePart") then
								return b0
							elseif b0:IsA("Tool") then
								return b0:FindFirstChild("Handle") or b0:FindFirstChildWhichIsA("BasePart", _T)
							elseif b0:IsA("Model") then
								return b0.PrimaryPart
									or b0:FindFirstChild("HumanoidRootPart")
									or b0:FindFirstChildWhichIsA("BasePart", _T)
							elseif b0:IsA("ProximityPrompt") and b0.Parent then
								return bZ(b0.Parent)
							end
							return b0:FindFirstChildWhichIsA("BasePart", _T)
						end
						local function b0(b1)
							local v = bY(b1)
							if not v or not bx then
								return
							end
							if type(bx.RequestStreamAroundAsync) == "function" then
								_pc(bx.RequestStreamAroundAsync, bx, v)
							end
						end
						local function b1(b2, b3)
							local ws = bJ()
							local v = bY(b2)
							if not ws or not v then
								return nil
							end
							local b4 = {}
							local b5 = bL()
							if b5 then
								_tin(b4, b5)
							end
							for _, f in _ip(bX()) do
								_tin(b4, f)
							end
							bW.FilterDescendantsInstances = b4
							local ok, b6 = _pc(ws.Raycast, ws, v + _vn(0, 12, 0), _vn(0, -(_tn(b3) or 260), 0), bW)
							if ok and b6 then
								return b6.Position + _vn(0, 3, 0)
							end
							return nil
						end
						local function b2(b3)
							local v = bY(b3)
							if not v then
								return nil
							end
							b0(v)
							local g = b1(v + _vn(0, 60, 0), 300)
							if g then
								return g
							end
							return b1(v, 400)
						end
						local function b3(b4)
							local ws = bJ()
							local v = bY(b4)
							if not ws or not v then
								return nil
							end
							local b5 = {}
							local b6 = bL()
							if b6 then
								_tin(b5, b6)
							end
							for _, f in _ip(bX()) do
								_tin(b5, f)
							end
							bW.FilterDescendantsInstances = b5
							local ok, b7 = _pc(ws.Raycast, ws, v + _vn(0, 5, 0), _vn(0, -80, 0), bW)
							if not ok or not b7 then
								ok, b7 = _pc(ws.Raycast, ws, v + _vn(0, 40, 0), _vn(0, -135, 0), bW)
							end
							if ok and b7 and b7.Material ~= Enum.Material.Water then
								return b7.Position.Y
							end
							return nil
						end
						local function b4(b5, b6)
							local v = bY(b5)
							if not v then
								return nil
							end
							return v - _vn(0, _tn(b6) or 10, 0)
						end
						local function b5(b6, b7)
							local b8 = bN()
							local v = bY(b6)
							if not b8 or not v then
								return _F
							end
							return (b8.Position - v).Magnitude <= (_tn(b7) or 12)
						end
						local function b6(b7)
							local v = bY(b7) or (bN() and bN().Position)
							if not v then
								return "Unknown"
							end
							if v.Y > 380 and v.Z < 0 then
								return "Tundra"
							end
							if v.X > 2400 and v.Z > 500 then
								return "Desert"
							end
							if v.Y > 500 and v.X < -2500 and v.Z < -3000 then
								return "Chambers of Hell"
							end
							return "Forest / Central"
						end
						local function b7(b8)
							local v = bY(b8) or (bN() and bN().Position)
							if not v then
								return _F
							end
							local ws = bJ()
							local b9 = ws and ws:FindFirstChild("Zones")
							local b_ = b9 and b9:FindFirstChild("Relic Grounds")
							local ca = b_ and (b_:FindFirstChildWhichIsA("BasePart") or (b_:IsA("BasePart") and b_))
							if not ca or not ca:IsA("BasePart") then
								return _F
							end
							local cb = ca.CFrame:PointToObjectSpace(v)
							local cc = ca.Size
							return _ma(cb.X) <= (cc.X / 2) and _ma(cb.Y) <= (cc.Y / 2 + 40) and _ma(cb.Z) <= (cc.Z / 2)
						end
						bQ.getLiveEntityFolders = bX
						bQ.resolvePosition = bY
						bQ.resolvePart = bZ
						bQ.streamAround = b0
						bQ.groundAt = b1
						bQ.groundNear = b2
						bQ.floorHeightCheck = b3
						bQ.underOffset = b4
						bQ.isNear = b5
						bQ.detectRegionByCoords = b6
						bQ.isInRelicGrounds = b7
					end
					do
						local function bW()
							if
								type(getconnections) ~= "function"
								or type(debug) ~= "table"
								or type(debug.getupvalues) ~= "function"
								or type(debug.getconstants) ~= "function"
								or type(debug.setupvalue) ~= "function"
								or not bf
							then
								return nil
							end
							local bX, bY = _pc(getconnections, bf.Heartbeat)
							if not bX or type(bY) ~= "table" then
								return nil
							end
							for _, bZ in _ip(bY) do
								local b0 = bZ and bZ.Function
								if type(b0) == "function" and (type(islclosure) ~= "function" or islclosure(b0)) then
									local b1, b2 = _pc(debug.getupvalues, b0)
									if b1 and type(b2) == "table" then
										for b3, b4 in _pr(b2) do
											if
												type(b4) == "function" and (
													type(islclosure) ~= "function" or islclosure(b4)
												)
											then
												local b5, b6 = _pc(debug.getconstants, b4)
												if b5 and type(b6) == "table" and _tfd(b6, "FallDamage") then
													local b7, b8 = _pc(debug.getupvalues, b4)
													if b7 and type(b8) == "table" then
														for b9, b_ in _pr(b8) do
															if type(b_) == "number" then
																return b0, b3, b4, b9
															end
														end
													end
												end
											end
										end
									end
								end
							end
							return nil
						end
						local function bX()
							local bY = bL()
							if not bY then
								return _F
							end
							if M5.NoFall.char == bY and M5.NoFall.inner and M5.NoFall.slot then
								return _T
							end
							local bZ, b0, b1, b2 = bW()
							if bZ and b1 and b2 then
								M5.NoFall.char = bY
								M5.NoFall.outer = bZ
								M5.NoFall.at = b0
								M5.NoFall.inner = b1
								M5.NoFall.slot = b2
								return _T
							end
							return _F
						end
						local function bY()
							if not bG("NoFallDamage", _F) then
								return
							end
							local bZ = bL()
							local b0 = bN(bZ)
							if not bZ or not b0 then
								return
							end
							if bX() and M5.NoFall.inner and M5.NoFall.slot then
								_pc(debug.setupvalue, M5.NoFall.inner, M5.NoFall.slot, b0.Position.Y)
							end
						end
						local function bZ()
							if
								M5.NoFall.outer
								and M5.NoFall.at
								and M5.NoFall.inner
								and type(debug) == "table"
								and type(debug.setupvalue) == "function"
							then
								_pc(debug.setupvalue, M5.NoFall.outer, M5.NoFall.at, M5.NoFall.inner)
							end
							M5.NoFall.char = nil
							M5.NoFall.outer = nil
							M5.NoFall.at = nil
							M5.NoFall.inner = nil
							M5.NoFall.slot = nil
						end
						local function b0()
							if not bG("NoFallDamage", _F) then
								if M5.NoFall.inner then
									bZ()
								end
								return
							end
							local b1 = bL()
							if not b1 then
								return
							end
							if M5.NoFall.char ~= b1 then
								M5.NoFall.char = nil
								bX()
							end
							bY()
							local b2 = bM(b1)
							local b3 = bN(b1)
							if b2 and b3 and b3.AssemblyLinearVelocity.Y < -65 then
								local b4 = b2:GetState()
								if b4 == Enum.HumanoidStateType.Freefall then
									local b5 = bQ.floorHeightCheck(b3.Position)
									if b5 and (b3.Position.Y - b5) < 22 then
										b3.AssemblyLinearVelocity =
											_vn(b3.AssemblyLinearVelocity.X, -20, b3.AssemblyLinearVelocity.Z)
									end
								end
							end
						end
						local function b1(b2)
							if _tf(b2) ~= "Instance" or not b2:IsA("BasePart") then
								return _F
							end
							local n = b2.Name:lower()
							if
								n:find("kill", 1, _T)
								or n:find("void", 1, _T)
								or n:find("lava", 1, _T)
								or n:find("acid", 1, _T)
								or n:find("death", 1, _T)
								or n:find("hazard", 1, _T)
								or n:find("spike", 1, _T)
								or n:find("barrier", 1, _T)
							then
								return _T
							end
							if b2:GetAttribute("Killbrick") == _T or b2:GetAttribute("KillBrick") == _T then
								return _T
							end
							return _F
						end
						local function b2(b3)
							if not b1(b3) then
								return
							end
							if not M5.Killbricks.Saved[b3] then
								M5.Killbricks.Saved[b3] =
									{ CanTouch = b3.CanTouch, CanCollide = b3.CanCollide, DisabledConns = {} }
							end
							_pc(function()
								b3.CanTouch = _F
							end)
							if type(getconnections) == "function" then
								local ok, b4 = _pc(getconnections, b3.Touched)
								if ok and type(b4) == "table" then
									for _, b5 in _ip(b4) do
										if b5 and type(b5.Disable) == "function" then
											_pc(b5.Disable, b5)
											_tin(M5.Killbricks.Saved[b3].DisabledConns, b5)
										end
									end
								end
							end
							for _, b4 in _ip(b3:GetChildren()) do
								if b4:IsA("TouchTransmitter") then
									_pc(function()
										b4.Parent = nil
									end)
								end
							end
						end
						local function b3()
							for b4, b5 in _pr(M5.Killbricks.Saved) do
								if b4 and b4.Parent then
									_pc(function()
										b4.CanTouch = b5.CanTouch
									end)
								end
								if type(b5.DisabledConns) == "table" then
									for _, b6 in _ip(b5.DisabledConns) do
										if b6 and type(b6.Enable) == "function" then
											_pc(b6.Enable, b6)
										end
									end
								end
							end
							table.clear(M5.Killbricks.Saved)
							bF("KillbrickAdded")
						end
						local function b4(b5)
							a7.NoKillbricks = b5 and _T or _F
							bF("KillbrickAdded")
							if b5 then
								local ws = bJ()
								if ws then
									for _, b6 in _ip(ws:GetDescendants()) do
										if b6:IsA("BasePart") and b1(b6) then
											b2(b6)
										end
									end
									a8.KillbrickAdded = ws.DescendantAdded:Connect(function(b6)
										if a7.NoKillbricks and b6:IsA("BasePart") and b1(b6) then
											b2(b6)
										end
									end)
								end
							else
								b3()
							end
						end
						local function b5()
							local ws = bJ()
							if not ws then
								return
							end
							if not a_.VoidFloor or not a_.VoidFloor.Parent then
								local p = _iw("Part")
								p.Name = "ZeroMashle_VoidFloor"
								p.Anchored = _T
								p.CanCollide = _T
								p.Transparency = 1
								p.Size = _vn(4096, 4, 4096)
								p.Position = _vn(0, -140, 0)
								p.Parent = ws
								a_.VoidFloor = p
							end
							if M5.SavedFallenHeight == nil then
								_pc(function()
									M5.SavedFallenHeight = ws.FallenPartsDestroyHeight
									ws.FallenPartsDestroyHeight = -5000
								end)
							end
						end
						local function b6()
							if a_.VoidFloor then
								_pc(function()
									a_.VoidFloor:Destroy()
								end)
								a_.VoidFloor = nil
							end
							local ws = bJ()
							if ws and M5.SavedFallenHeight ~= nil then
								_pc(function()
									ws.FallenPartsDestroyHeight = M5.SavedFallenHeight
								end)
								M5.SavedFallenHeight = nil
							end
						end
						local function b7()
							if not bG("AntiVoid", _F) then
								return
							end
							b5()
							local b8 = bN()
							local b9 = bM()
							if not b8 or not b9 or b9.Health <= 0 then
								return
							end
							if b9.FloorMaterial ~= Enum.Material.Air and b8.Position.Y > -90 then
								M5.LastSafeCFrame = b8.CFrame
							end
							if b8.Position.Y < -135 then
								local b_ = M5.LastSafeCFrame or _cf(b8.Position.X, 40, b8.Position.Z)
								bY()
								b8.AssemblyLinearVelocity = _V3.zero
								b8.AssemblyAngularVelocity = _V3.zero
								b8.CFrame = b_ + _vn(0, 4, 0)
								bY()
							end
						end
						bQ.findFallDamageClosure = bW
						bQ.syncNoFall = bY
						bQ.unhookNoFall = bZ
						bQ.setNoKillbricksEnabled = b4
						bQ.ensureVoidFloor = b5
						bQ.destroyVoidFloor = b6
						bQ._stepNoFall = b0
						bQ._stepAntiVoid = b7
					end
					do
						local function bW(bX, bY)
							a7.Speedhack = bX and _T or _F
							if bY ~= nil then
								a7.WalkSpeed = _mc(_tn(bY) or 48, 0, 500)
							end
							bF("Speedhack")
							local bZ = bM()
							if a7.Speedhack then
								if bZ then
									bZ.WalkSpeed = a7.WalkSpeed
								end
								a8.Speedhack = bf
									and bf.Heartbeat:Connect(function()
										if S.Unloaded or not a7.Speedhack then
											return
										end
										local h = bM()
										if h and h.WalkSpeed ~= a7.WalkSpeed then
											h.WalkSpeed = a7.WalkSpeed
										end
									end)
							else
								if bZ then
									bZ.WalkSpeed = 16
								end
							end
						end
						local function bX()
							if a_.FlyBV then
								_pc(function()
									a_.FlyBV:Destroy()
								end)
								a_.FlyBV = nil
							end
							if a_.FlyBG then
								_pc(function()
									a_.FlyBG:Destroy()
								end)
								a_.FlyBG = nil
							end
							local bY = bM()
							if bY and not a7.FreezeChar then
								bY.PlatformStand = _F
							end
						end
						local function bY()
							if not bG("Fly", _F) then
								return
							end
							local bZ = bN()
							local b0 = bM()
							local b1 = bK()
							if not bZ or not b0 or not b1 then
								return
							end
							if not a_.FlyBV or not a_.FlyBV.Parent then
								local bv = _iw("BodyVelocity")
								bv.Name = "ZeroMashleFlyBV"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Velocity = _V3.zero
								bv.Parent = bZ
								a_.FlyBV = bv
							end
							if not a_.FlyBG or not a_.FlyBG.Parent then
								local bg = _iw("BodyGyro")
								bg.Name = "ZeroMashleFlyBG"
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.CFrame = b1.CFrame
								bg.Parent = bZ
								a_.FlyBG = bg
							end
							b0.PlatformStand = _T
							local b2 = _V3.zero
							if bi then
								if bi:IsKeyDown(Enum.KeyCode.W) then
									b2 += b1.CFrame.LookVector
								end
								if bi:IsKeyDown(Enum.KeyCode.S) then
									b2 -= b1.CFrame.LookVector
								end
								if bi:IsKeyDown(Enum.KeyCode.D) then
									b2 += b1.CFrame.RightVector
								end
								if bi:IsKeyDown(Enum.KeyCode.A) then
									b2 -= b1.CFrame.RightVector
								end
								if bi:IsKeyDown(Enum.KeyCode.Space) then
									b2 += _vn(0, 1, 0)
								end
								if bi:IsKeyDown(Enum.KeyCode.LeftShift) then
									b2 -= _vn(0, 1, 0)
								end
							end
							local b3 = _mc(_tn(a7.FlySpeed) or 95, 10, 500)
							a_.FlyBV.Velocity = b2.Magnitude > 0 and (b2.Unit * b3) or _V3.zero
							a_.FlyBG.CFrame = b1.CFrame
						end
						local function bZ(b0)
							a7.Fly = b0 and _T or _F
							bF("Fly")
							bX()
							if a7.Fly and bf then
								a8.Fly = bf.RenderStepped:Connect(bY)
							end
						end
						local function b0(b1)
							a7.Noclip = b1 and _T or _F
							bF("Noclip")
							if a7.Noclip then
								if bf then
									a8.Noclip = bf.Stepped:Connect(function()
										if S.Unloaded or not a7.Noclip then
											return
										end
										local b2 = bL()
										if b2 then
											for _, b3 in _ip(b2:GetDescendants()) do
												if b3:IsA("BasePart") and b3.CanCollide then
													b3.CanCollide = _F
												end
											end
										end
									end)
								end
							else
								local b2 = bL()
								if b2 then
									for _, b3 in _ip(b2:GetDescendants()) do
										if b3:IsA("BasePart") and b3.Name ~= "HumanoidRootPart" then
											b3.CanCollide = _T
										end
									end
								end
							end
						end
						local function b1(b2)
							a7.InfiniteJump = b2 and _T or _F
							bF("InfiniteJump")
							if a7.InfiniteJump and bi then
								a8.InfiniteJump = bi.JumpRequest:Connect(function()
									if S.Unloaded or not a7.InfiniteJump then
										return
									end
									local b3 = bN()
									if b3 then
										local h = _mc(_tn(a7.InfiniteJumpHeight) or 52, 10, 300)
										b3.AssemblyLinearVelocity =
											_vn(b3.AssemblyLinearVelocity.X, h, b3.AssemblyLinearVelocity.Z)
									end
								end)
							end
						end
						local function b2()
							if not bG("BunnyHop", _F) then
								return
							end
							local b3 = bM()
							if not b3 or b3.Health <= 0 then
								return
							end
							if b3.MoveDirection.Magnitude > 0.1 and b3.FloorMaterial ~= Enum.Material.Air then
								b3.Jump = _T
							end
						end
						local function b3()
							local b4 = bL()
							if not b4 then
								return
							end
							local b5 = bN(b4)
							local b6 = bM(b4)
							if bG("FreezeChar", _F) and b5 then
								if not b5.Anchored then
									b5.Anchored = _T
								end
							elseif b5 and b5.Anchored and not a7.Fly then
								b5.Anchored = _F
							end
							if bG("SitChar", _F) and b6 then
								if not b6.Sit then
									b6.Sit = _T
								end
							end
						end
						local function b4(b5, b6)
							if not b5 or not b5.Parent then
								return
							end
							M5.WalkIntent.hum = b5
							M5.WalkIntent.dir = b6
							M5.WalkIntent.at = os.clock()
							_pc(b5.Move, b5, b6, _F)
						end
						local function b5()
							local b6 = M5.WalkIntent.hum
							if not b6 or not b6.Parent then
								M5.WalkIntent.hum = nil
								M5.WalkIntent.dir = nil
								return
							end
							if not M5.WalkIntent.dir then
								return
							end
							if os.clock() - M5.WalkIntent.at < 0.2 then
								_pc(b6.Move, b6, M5.WalkIntent.dir, _F)
							else
								M5.WalkIntent.dir = nil
								_pc(b6.Move, b6, _V3.zero, _F)
							end
						end
						local function b6()
							if M5.ActiveTween then
								_pc(function()
									M5.ActiveTween:Cancel()
								end)
								M5.ActiveTween = nil
							end
							M5.WalkIntent.dir = nil
							if M5.WalkIntent.hum and M5.WalkIntent.hum.Parent then
								_pc(M5.WalkIntent.hum.Move, M5.WalkIntent.hum, _V3.zero, _F)
							end
							local b7 = bN()
							if b7 then
								b7.AssemblyLinearVelocity = _V3.zero
								b7.AssemblyAngularVelocity = _V3.zero
							end
						end
						bQ.setSpeedhackEnabled = bW
						bQ.setFlyEnabled = bZ
						bQ.cleanupFlyInstances = bX
						bQ.setNoclipEnabled = b0
						bQ.setInfiniteJumpEnabled = b1
						bQ.applyWalkIntent = b4
						bQ.stopMotion = b6
						bQ._stepBunnyHop = b2
						bQ._stepFreezeAndSit = b3
						bQ._stepWalkIntent = b5
					end
					do
						local bW = { ["Chambers of Hell"] = _vn(-3214, 603, -4055) }
						local bX = {
							["The Lanterncap Inn"] = { "Lanterncap", "Lanterncap Inn", "Innkeeper" },
							["Emberbloom Forge"] = { "Emberbloom", "Forge", "Thalara" },
							["Forest Shrine"] = { "Forest Shrine", "ForestShrine", "Foxroot" },
							["Desert Shrine"] = { "Desert Shrine", "DesertShrine", "Amberdune" },
							["Deserted Mineshaft"] = { "Deserted Mineshaft", "Mineshaft" },
							["Chambers of Hell"] = { "Chambers of Hell", "Hell" },
							["Domain of the Monarch"] = { "Domain of the Monarch", "Monarch of Frost", "Monarch" },
							["Relic Grounds"] = { "Relic Grounds", "RelicGrounds" },
							["The Shipwright"] = { "Shipwright", "The Shipwright" },
							["Central Magic Region"] = { "Central Magic Region", "CentralMagic", "Central" },
							["Hybrid Chamber"] = { "Hybrid Chamber", "HybridChamber" },
						}
						local function bY()
							if ba and type(ba.getDataValue) == "function" then
								local bZ = _tn(ba.getDataValue("CombatTag", 0))
								if bZ then
									return bZ
								end
							end
							if bx then
								local bZ = _tn(bx:GetAttribute("CombatTag"))
								if bZ then
									return bZ
								end
							end
							return 0
						end
						local function bZ(b0)
							local b1 = bL()
							local b2 = bN(b1)
							if not b1 or not b2 or not b0 then
								return _F
							end
							if _tf(b0) == "Vector3" then
								b0 = _cf(b0)
							elseif _tf(b0) == "Instance" then
								local p = bQ.resolvePosition(b0)
								if not p then
									return _F
								end
								b0 = _cf(p)
							end
							if _tf(b0) ~= "CFrame" then
								return _F
							end
							bQ.syncNoFall()
							b2.AssemblyLinearVelocity = _V3.zero
							b2.AssemblyAngularVelocity = _V3.zero
							local ok = _pc(b1.PivotTo, b1, b0)
							if not ok then
								b2.CFrame = b0
							end
							bQ.syncNoFall()
							return _T
						end
						local function b0(b1, b2, b3)
							local b4 = bN()
							if not b4 or not b1 then
								return _F
							end
							if _tf(b1) == "Vector3" then
								b1 = _cf(b1)
							elseif _tf(b1) == "Instance" then
								local p = bQ.resolvePosition(b1)
								if not p then
									return _F
								end
								b1 = _cf(p)
							end
							if _tf(b1) ~= "CFrame" then
								return _F
							end
							if b3 and not b3() then
								return _F
							end
							bQ.streamAround(b1.Position)
							local b5 = (b4.Position - b1.Position).Magnitude
							if b5 <= 35 then
								return bZ(b1)
							end
							if not bh then
								return bZ(b1)
							end
							if M5.ActiveTween then
								_pc(function()
									M5.ActiveTween:Cancel()
								end)
								M5.ActiveTween = nil
							end
							local b6 = _mc(_tn(b2) or 260, 40, 600)
							local b7 = _mc(b5 / b6, 0.08, 6.0)
							local tw = bh:Create(b4, _tw(b7, Enum.EasingStyle.Linear), { CFrame = b1 })
							M5.ActiveTween = tw
							bQ.syncNoFall()
							tw:Play()
							local b8 = _F
							local b9 = tw.Completed:Connect(function()
								b8 = _T
							end)
							while not b8 and not S.Unloaded do
								if b3 and not b3() then
									_pc(function()
										tw:Cancel()
									end)
									break
								end
								bQ.syncNoFall()
								local b_ = bN()
								if b_ then
									b_.AssemblyLinearVelocity = _V3.zero
								end
								_tkw(0.05)
							end
							if b9 then
								_pc(function()
									b9:Disconnect()
								end)
							end
							if M5.ActiveTween == tw then
								M5.ActiveTween = nil
							end
							bQ.syncNoFall()
							return b8
						end
						local function b1(b2, b3)
							b3 = b3 or {}
							local cf = nil
							if _tf(b2) == "CFrame" then
								cf = b2
							elseif _tf(b2) == "Vector3" then
								cf = _cf(b2)
							else
								local p = bQ.resolvePosition(b2)
								if p then
									cf = _cf(p)
								end
							end
							if not cf then
								return _F, "Invalid target position"
							end
							if b3.ground then
								local g = bQ.groundNear(cf.Position)
								if g then
									cf = _cf(g)
								end
							end
							if b3.blockInCombat and bY() >= 1 then
								return _F, "In combat, warp called off"
							end
							if b3.instant then
								return bZ(cf), "Teleported"
							end
							local ok = b0(cf, b3.speed, b3.checkFn)
							return ok, ok and "Arrived" or "Cancelled"
						end
						local function b2(b3)
							local b4 = ba and type(ba.getPlayerDataFolder) == "function" and ba.getPlayerDataFolder()
							if not b4 then
								return nil
							end
							local b5 = b4
							for b6 in string.gmatch(b3, "[^%.]+") do
								b5 = b5 and b5:FindFirstChild(b6)
							end
							return b5
						end
						local function b3(b4)
							local b5 = b2("MapData.WaygatesUnlocked")
							if not b5 then
								return nil
							end
							local b6 = b5:FindFirstChild(b4)
							if b6 and b6:IsA("BoolValue") then
								return b6.Value == _T
							end
							return _F
						end
						local function b4()
							local b5 = {}
							local b6 = b2("MapData.AreasDiscovered")
							if b6 then
								for _, b7 in _ip(b6:GetChildren()) do
									if b7:IsA("BoolValue") then
										b5[b7.Name] = (b7.Value == _T)
									else
										b5[b7.Name] = _T
									end
								end
							end
							return b5
						end
						local function b5(b6)
							local ws = bJ()
							if not ws then
								return nil
							end
							local b7 = ws:FindFirstChild("Interactables")
							local b8 = b7 and b7:FindFirstChild("Waygates")
							if b8 then
								local b9 = b8:FindFirstChild(b6, _T)
								if b9 then
									return b9
								end
							end
							return ws:FindFirstChild(b6, _T)
						end
						local function b6(b7, b8)
							local ws = bJ()
							if not ws then
								return nil
							end
							local b9 = ws:FindFirstChild("Interactables")
							local b_ = b9 and b9:FindFirstChild("Waygates")
							if not b_ then
								return nil
							end
							local ca = bQ.resolvePosition(b7) or (bN() and bN().Position)
							if not ca then
								return nil
							end
							local cb, cc = nil, _tn(b8) or 40
							for _, ce in _ip(b_:GetDescendants()) do
								if ce:IsA("ProximityPrompt") and ce.Enabled then
									local p = bQ.resolvePosition(ce.Parent)
									if p then
										local d = (p - ca).Magnitude
										if d <= cc then
											cc = d
											cb = ce
										end
									end
								end
							end
							return cb, cc
						end
						local function b7()
							local b8 = {}
							for _, wg in _ip(bA) do
								local b9 = b3(wg)
								if b9 == _F then
									_tin(b8, wg .. " (locked)")
								else
									_tin(b8, wg)
								end
							end
							return b8
						end
						local function b8(b9)
							local b_ = _ts(b9 or a7.SelectedWaygate or "EastonWaygate"):gsub("%s*%(locked%)$", "")
							if bY() >= 1 then
								bH("Waygate", "In combat, warp called off", 3, "Warning")
								return _F
							end
							local ca = b5(b_)
							if not ca then
								bH("Waygate", b_ .. " isn't loaded in workspace", 3, "Error")
								return _F
							end
							local cb = bQ.resolvePosition(ca)
							if not cb then
								bH("Waygate", "Couldn't resolve position for " .. b_, 3, "Error")
								return _F
							end
							local ok = b1(cb + _vn(0, 3, 0), { blockInCombat = _T })
							if ok then
								_tkw(0.25)
								local pr = ca:FindFirstChildWhichIsA("ProximityPrompt", _T) or b6(cb, 25)
								if pr and ba and type(ba.firePrompt) == "function" then
									ba.firePrompt(pr)
								end
								bH("Waygate", "Warped to " .. b_, 2.5, "Success")
							end
							return ok
						end
						local function b9(b_)
							local ws = bJ()
							if not ws then
								return nil
							end
							local ca = bX[b_] or { b_ }
							local cb = {
								ws:FindFirstChild("Zones"),
								ws:FindFirstChild("Locations"),
								ws:FindFirstChild("Map"),
								ws:FindFirstChild("Interactables"),
								ws,
							}
							for _, cc in _ip(cb) do
								if cc then
									for _, ce in _ip(ca) do
										local q = ce:lower()
										for _, cg in _ip(cc:GetDescendants()) do
											if
												(cg:IsA("Model") or cg:IsA("BasePart") or cg:IsA("Folder"))
												and cg.Name:lower():find(q, 1, _T)
											then
												local p = bQ.resolvePosition(cg)
												if p then
													return p, cg
												end
											end
										end
									end
								end
							end
							if bW[b_] then
								return bW[b_], nil
							end
							return nil
						end
						local function b_(ca)
							local cb = _ts(ca or a7.SelectedPlace or bz[1])
							if cb == "Central Magic Region" and game.PlaceId == 17891993558 then
								bH("Travel", "You're already in the Central Magic Hub", 3, "Info")
								return _F
							end
							if bY() >= 1 then
								bH("Travel", "In combat, warp called off", 3, "Warning")
								return _F
							end
							local cc = b9(cb)
							if not cc then
								if cb == "Hybrid Chamber" then
									bH("Travel", "No spot known for the Hybrid Chamber in this server", 3, "Warning")
								else
									bH("Travel", "Spot not loaded for " .. cb, 3, "Warning")
								end
								return _F
							end
							local ok = b1(cc, { ground = _T, blockInCombat = _T })
							if ok then
								bH("Travel", "Arrived at " .. cb, 2.5, "Success")
							end
							return ok
						end
						local function ca(cb)
							local q = _ts(cb or a7.SelectedNPC or ""):gsub("^%s*(.-)%s*$", "%1")
							if #q == 0 then
								return nil
							end
							local cc = q:match("[^,]+$")
							cc = cc and cc:gsub("^%s*(.-)%s*$", "%1") or q
							local ce = M5.NpcPosCache[q]
							if ce and _tf(ce) == "Vector3" then
								return ce
							end
							local ws = bJ()
							if not ws then
								return nil
							end
							local cg = {
								ws:FindFirstChild("NPCs"),
								ws:FindFirstChild("Interactables"),
								ws:FindFirstChild("Map"),
								ws,
							}
							for _, ci in _ip(cg) do
								if ci then
									for _, cj in _ip(ci:GetDescendants()) do
										if cj:IsA("Model") or cj:IsA("BasePart") then
											local ck = cj.Name:lower()
											if ck:find(q:lower(), 1, _T) or ck:find(cc:lower(), 1, _T) then
												local p = bQ.resolvePosition(cj)
												if p then
													M5.NpcPosCache[q] = p
													return p, cj
												end
											end
										end
									end
								end
							end
							return nil
						end
						local function cb(cc)
							local ce = _ts(cc or a7.SelectedNPC or "")
							local cg = ca(ce)
							if not cg then
								bH("NPC Teleport", "I couldn't find " .. ce, 3, "Warning")
								return _F
							end
							local ok = b1(cg + _vn(0, 2, 3), { blockInCombat = _T })
							if ok then
								bH("NPC Teleport", "Arrived near " .. ce, 2.5, "Success")
							end
							return ok
						end
						local function cc(ce)
							local cg = {}
							if not bd then
								return cg
							end
							for _, ci in _ip(bd:GetPlayers()) do
								if ce or ci ~= bx then
									_tin(cg, ci.Name)
								end
							end
							table.sort(cg)
							return cg
						end
						local function ce(cg)
							if not bd then
								return nil
							end
							local q = _ts(cg or ""):lower():gsub("^%s*(.-)%s*$", "%1")
							if #q == 0 or q == "-- none --" then
								return nil
							end
							for _, ci in _ip(bd:GetPlayers()) do
								if ci ~= bx then
									if ci.Name:lower() == q or ci.DisplayName:lower() == q then
										return ci
									end
								end
							end
							for _, ci in _ip(bd:GetPlayers()) do
								if ci ~= bx then
									if ci.Name:lower():find(q, 1, _T) or ci.DisplayName:lower():find(q, 1, _T) then
										return ci
									end
								end
							end
							return nil
						end
						local function cg(ci, cj)
							local ck = ce(ci or a7.SelectedPlayerTP)
							if not ck then
								bH("Player TP", "Player not found in server", 3, "Warning")
								return _F
							end
							local cl = bN(ck.Character)
							if not cl then
								bH("Player TP", ck.Name .. " has no loaded character", 3, "Warning")
								return _F
							end
							local cm = cl.CFrame * _cf(0, 0, 4)
							if a7.PlayerTPMode == "Above" then
								cm = cl.CFrame * _cf(0, 7, 0)
							elseif a7.PlayerTPMode == "In Front" then
								cm = cl.CFrame * _cf(0, 0, -4)
							end
							local ok = b1(cm, { instant = cj })
							if ok then
								bH("Player TP", "Teleported to " .. ck.Name, 2.5, "Success")
							end
							return ok
						end
						local function ci()
							if not bx then
								return
							end
							local function cj(ck)
								if not ck then
									return
								end
								local cl = ck:FindFirstChildOfClass("Humanoid")
								if cl then
									bF("DeathDied05")
									a8.DeathDied05 = cl.Died:Connect(function()
										local r = bN(ck)
										if r then
											a7.LastDeathPos = r.CFrame
										end
									end)
								end
							end
							if bx.Character then
								cj(bx.Character)
							end
							bF("DeathRespawn05")
							a8.DeathRespawn05 = bx.CharacterAdded:Connect(function(ck)
								local r = ck:WaitForChild("HumanoidRootPart", 5)
								if a7.TeleportBackOnDeath and r and a7.LastDeathPos then
									_tkw(0.45)
									bZ(a7.LastDeathPos)
								end
								cj(ck)
							end)
						end
						bQ.getCombatTagRemaining = bY
						bQ.pivotTeleport = bZ
						bQ.tweenTeleport = b0
						bQ.safeTeleportTo = b1
						bQ.getDataInstance = b2
						bQ.isWaygateUnlocked = b3
						bQ.getAreasDiscovered = b4
						bQ.findWaygateInstance = b5
						bQ.findNearestWaygatePrompt = b6
						bQ.getWaygateDropdownValues = b7
						bQ.warpToWaygate = b8
						bQ.findPlaceTarget = b9
						bQ.teleportToPlace = b_
						bQ.findNpcTarget = ca
						bQ.teleportToNpc = cb
						bQ.getLivePlayerNames = cc
						bQ.findPlayerByQuery = ce
						bQ.teleportToPlayer = cg
						bQ.setupDeathReturnTracker = ci
					end
					do
						local bW = "rbxassetid://110204605000367"
						local bX = {
							Easton = _cr(95, 195, 255),
							Walkis = _cr(255, 105, 115),
							Saint = _cr(255, 215, 95),
							Orca = _cr(165, 130, 255),
							Adler = _cr(115, 240, 165),
							Lang = _cr(255, 155, 75),
						}
						local bY = {
							Common = _cr(200, 205, 215),
							Rare = _cr(95, 175, 255),
							Epic = _cr(185, 105, 255),
							Legendary = _cr(255, 200, 65),
							Treant = _cr(110, 235, 125),
						}
						local function bZ()
							return type(Drawing) == "table" and type(Drawing.new) == "function"
						end
						local function b0(b1, b2)
							if not bZ() then
								return nil
							end
							local ok, b3 = _pc(Drawing.new, b1)
							if not ok or not b3 then
								return nil
							end
							if type(b2) == "table" then
								for k, v in _pr(b2) do
									_pc(function()
										b3[k] = v
									end)
								end
							end
							return b3
						end
						local function b1(b2)
							if not b2 then
								return
							end
							if type(b2.Remove) == "function" then
								_pc(b2.Remove, b2)
							elseif type(b2.Destroy) == "function" then
								_pc(b2.Destroy, b2)
							end
						end
						local function b2()
							if type(gethui) == "function" then
								local ok, ui = _pc(gethui)
								if ok and ui then
									return ui
								end
							end
							if bt then
								return bt
							end
							if bx then
								return bx:FindFirstChildOfClass("PlayerGui")
							end
							return nil
						end
						local function b3(b4, b5)
							local b6 = _iw(b4)
							if type(b5) == "table" then
								for k, v in _pr(b5) do
									if k ~= "Parent" then
										_pc(function()
											b6[k] = v
										end)
									end
								end
								if b5.Parent then
									b6.Parent = b5.Parent
								end
							end
							return b6
						end
						local function b4(b5)
							local b6 = {
								GothamBold = Enum.Font.GothamBold,
								Arial = Enum.Font.Arial,
								Code = Enum.Font.Code,
								RobotoMono = Enum.Font.RobotoMono,
								SourceSansBold = Enum.Font.SourceSansBold,
								Ubuntu = Enum.Font.Ubuntu,
							}
							return b6[_ts(b5)] or Enum.Font.GothamBold
						end
						local function b5(b6)
							if not b6 then
								return ""
							end
							local b7 = b6:GetAttribute("Academy")
							if type(b7) == "string" and #b7 > 0 then
								return b7
							end
							local b8 = b6:FindFirstChild("Data")
							local b9 = b8 and b8:FindFirstChild("Academy")
							if b9 and b9:IsA("StringValue") then
								return b9.Value
							end
							return ""
						end
						local function b6()
							if ba and type(ba.getDataValue) == "function" then
								local v = ba.getDataValue("Academy", "")
								if type(v) == "string" and #v > 0 then
									return v
								end
							end
							return b5(bx)
						end
						local function b7(b8)
							local b9 = b6()
							if #b9 == 0 then
								return _F
							end
							local b_ = b5(b8)
							return #b_ > 0 and b_ == b9
						end
						local function b8(b9, b_)
							local ca = b_ or a7.PlayerESPColor or _cr(80, 200, 255)
							if not bG("AcademyColorBoxes", _T) then
								return ca
							end
							local cb = b5(b9)
							for cc, ce in _pr(bX) do
								if cb:lower():find(cc:lower(), 1, _T) then
									return ce
								end
							end
							if b7(b9) then
								return _cr(95, 235, 145)
							end
							return ca
						end
						local function b9(b_)
							if not b_ then
								return nil
							end
							local ca = b_:FindFirstChildOfClass("Tool")
							if ca then
								return ca.Name
							end
							return nil
						end
						local function b_(ca, cb)
							if not cb then
								return nil
							end
							local cc = cb:GetAttribute("Posture") or (ca and ca:GetAttribute("Posture"))
							local ce = cb:GetAttribute("MaxPosture") or (ca and ca:GetAttribute("MaxPosture")) or 100
							if _tn(cc) and _tn(ce) and _tn(ce) > 0 then
								return _mc(_tn(cc) / _tn(ce), 0, 1)
							end
							local cs = cb:FindFirstChild("CharacterState")
							local pv = cs and cs:FindFirstChild("Posture")
							local cg = cs and cs:FindFirstChild("MaxPosture")
							if pv and pv:IsA("ValueBase") then
								local m = (cg and cg:IsA("ValueBase") and _tn(cg.Value)) or 100
								if m > 0 then
									return _mc((_tn(pv.Value) or 0) / m, 0, 1)
								end
							end
							return nil
						end
						local function ca()
							if M5.EspHud.ScreenGui and M5.EspHud.ScreenGui.Parent then
								return M5.EspHud.Holder
							end
							local cb = b2()
							if not cb then
								return nil
							end
							local cc = b3(
								"ScreenGui",
								{
									Name = "ZeroMashleSlimetimeESP",
									IgnoreGuiInset = _T,
									ResetOnSpawn = _F,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = cb,
								}
							)
							local ce = b3(
								"Frame",
								{ Name = "Holder", BackgroundTransparency = 1, Size = _us(1, 1), Parent = cc }
							)
							M5.EspHud.ScreenGui = cc
							M5.EspHud.Holder = ce
							return ce
						end
						local function cb(cc)
							local ce = ca()
							if not ce then
								return
							end
							local cg = cc.Objects
							cg.TargetHolder = b3(
								"Frame",
								{ Parent = ce, Visible = _F, BackgroundTransparency = 1, Size = _uo(0, 0), BorderSizePixel = 0 }
							)
							cg.BoxOutline = b3(
								"UIStroke",
								{ Parent = cg.TargetHolder, Color = _cr(0, 0, 0), Thickness = 2, Transparency = 0.2 }
							)
							cg.BoxFill = b3(
								"Frame",
								{
									Parent = cg.TargetHolder,
									Size = _us(1, 1),
									BackgroundColor3 = _cr(255, 255, 255),
									BackgroundTransparency = 0.88,
									BorderSizePixel = 0,
								}
							)
							cg.BoxInline = b3(
								"Frame",
								{ Parent = cg.TargetHolder, Size = _us(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0 }
							)
							cg.BoxInlineStroke = b3(
								"UIStroke",
								{ Parent = cg.BoxInline, Color = cc.Color or a7.PlayerESPColor, Thickness = 1 }
							)
							cg.BoxGlow = b3(
								"ImageLabel",
								{
									Parent = cg.TargetHolder,
									Image = bW,
									ScaleType = Enum.ScaleType.Slice,
									SliceCenter = Rect.new(21, 21, 79, 79),
									ImageTransparency = 0.65,
									BackgroundTransparency = 1,
									Position = _uo(-12, -12),
									Size = _un(1, 24, 1, 24),
									Visible = _T,
								}
							)
							cg.TopHolder = b3(
								"Frame",
								{
									Parent = cg.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -4),
									Size = _un(1, 4, 0, 0),
								}
							)
							cg.NameLabel = b3(
								"TextLabel",
								{
									Parent = cg.TopHolder,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 14),
									Font = b4(a7.EspFont),
									TextSize = 12,
									TextColor3 = _cr(255, 255, 255),
									TextStrokeTransparency = 0.25,
									Text = cc.DisplayName or "",
								}
							)
							cg.BottomHolder = b3(
								"Frame",
								{
									Parent = cg.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
								}
							)
							b3(
								"UIListLayout",
								{
									Parent = cg.BottomHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 2),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							cg.PostureBarBG = b3(
								"Frame",
								{
									Parent = cg.BottomHolder,
									LayoutOrder = 1,
									Size = _un(1, 0, 0, 3),
									BackgroundColor3 = _cr(15, 15, 20),
									BorderSizePixel = 0,
									Visible = _F,
								}
							)
							cg.PostureBarFill = b3(
								"Frame",
								{
									Parent = cg.PostureBarBG,
									Size = _us(0, 1),
									BackgroundColor3 = _cr(255, 205, 80),
									BorderSizePixel = 0,
								}
							)
							cg.DetailsLabel = b3(
								"TextLabel",
								{
									Parent = cg.BottomHolder,
									LayoutOrder = 2,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 14),
									Font = b4(a7.EspFont),
									TextSize = 11,
									TextColor3 = _cr(215, 225, 240),
									TextStrokeTransparency = 0.3,
									Text = "",
								}
							)
							cg.LeftBarBG = b3(
								"Frame",
								{
									Parent = cg.TargetHolder,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -4, 0, 0),
									Size = _un(0, 3, 1, 0),
									BackgroundColor3 = _cr(18, 18, 22),
									BorderSizePixel = 0,
								}
							)
							cg.HealthBarFill = b3(
								"Frame",
								{
									Parent = cg.LeftBarBG,
									AnchorPoint = _v2(0, 1),
									Position = _us(0, 1),
									Size = _us(1, 1),
									BackgroundColor3 = _cr(95, 240, 125),
									BorderSizePixel = 0,
								}
							)
							cg.DrawTracer = b0(
								"Line",
								{ Visible = _F, Thickness = 1.4, Transparency = 0.85, Color = cc.Color
									or a7.PlayerESPColor }
							)
							cg.DrawBox = b0(
								"Square",
								{ Visible = _F, Thickness = 1.4, Filled = _F, Color = cc.Color or a7.PlayerESPColor }
							)
						end
						local function cc(ce)
							local cg = M5.EspHud.Cache[ce]
							if not cg then
								return
							end
							for _, ci in _pr(cg.Conns) do
								if ci and type(ci.Disconnect) == "function" then
									_pc(ci.Disconnect, ci)
								end
							end
							table.clear(cg.Conns)
							if cg.Objects.TargetHolder then
								_pc(function()
									cg.Objects.TargetHolder:Destroy()
								end)
							end
							b1(cg.Objects.DrawTracer)
							b1(cg.Objects.DrawBox)
							table.clear(cg.Objects)
							M5.EspHud.Cache[ce] = nil
						end
						local function ce(cg)
							if not cg then
								return
							end
							if cg == bx and not bG("ShowLocalPlayer", _F) then
								return
							end
							if M5.EspHud.Cache[cg] then
								return
							end
							local ci = {
								Player = cg,
								DisplayName = cg.DisplayName or cg.Name,
								Objects = {},
								Conns = {},
								Color = b8(cg),
							}
							cb(ci)
							M5.EspHud.Cache[cg] = ci
						end
						local function cg(ci)
							if ci.Objects.TargetHolder then
								ci.Objects.TargetHolder.Visible = _F
							end
							if ci.Objects.DrawTracer then
								_pc(function()
									ci.Objects.DrawTracer.Visible = _F
								end)
							end
							if ci.Objects.DrawBox then
								_pc(function()
									ci.Objects.DrawBox.Visible = _F
								end)
							end
						end
						local function ci(cj)
							a7.EspFont = _ts(cj or "GothamBold")
							local ck = b4(a7.EspFont)
							for _, cl in _pr(M5.EspHud.Cache) do
								if cl.Objects.NameLabel then
									cl.Objects.NameLabel.Font = ck
								end
								if cl.Objects.DetailsLabel then
									cl.Objects.DetailsLabel.Font = ck
								end
							end
						end
						local function cj(ck)
							a7.PlayerESPColor = ck
							bP._ZH_PlayerESPColor = ck
							for cl, cm in _pr(M5.EspHud.Cache) do
								cm.Color = b8(cl, ck)
							end
						end
						local function ck(cl)
							a7.ShowLocalPlayer = cl and _T or _F
							if not bx then
								return
							end
							if a7.ShowLocalPlayer then
								ce(bx)
							else
								cc(bx)
							end
						end
						local function cl()
							local cm = bG("PlayerESP", _F) and (bG("HudEspBox", _T) or bG("PlayerTracers", _F))
							if not cm then
								for _, cn in _pr(M5.EspHud.Cache) do
									cg(cn)
								end
								return
							end
							local cn = bK()
							if not cn then
								return
							end
							if bd then
								for _, co in _ip(bd:GetPlayers()) do
									if (co ~= bx or bG("ShowLocalPlayer", _F)) and not M5.EspHud.Cache[co] then
										ce(co)
									end
								end
								for co in _pr(M5.EspHud.Cache) do
									if not co.Parent or (co == bx and not bG("ShowLocalPlayer", _F)) then
										cc(co)
									end
								end
							end
							local co = bN()
							local vp = cn.ViewportSize
							local cq = _v2(vp.X * 0.5, vp.Y)
							local cr = _tn(a7.EspMaxDist) or 3000
							local ct = _ts(a7.SingleEspTarget or ""):lower()
							local cu = bG("HideSameAcademy", _F)
							local cv = bG("HudEspAllies", _T)
							for cw, cx in _pr(M5.EspHud.Cache) do
								local cy = cw.Character
								local cz = cy and (cy:FindFirstChild("HumanoidRootPart") or cy.PrimaryPart)
								local cA = cy and cy:FindFirstChildOfClass("Humanoid")
								if not cz or not cA or cA.Health <= 0 then
									cg(cx)
								else
									local cB = b7(cw)
									local cC = (cw ~= bx) and ((cu and cB) or (not cv and cB))
									local cD = (#ct > 0) and (cw.Name:lower() ~= ct and cw.DisplayName:lower() ~= ct)
									local cE = co and (cz.Position - co.Position).Magnitude
										or (cz.Position - cn.CFrame.Position).Magnitude
									if cC or cD or cE > cr then
										cg(cx)
									else
										local cF = cz.Position + _vn(0, 3.1, 0)
										local cG = cz.Position - _vn(0, 3.4, 0)
										local cH, cI = cn:WorldToViewportPoint(cF)
										local cJ, cK = cn:WorldToViewportPoint(cG)
										if (not cI and not cK) or cH.Z <= 0 or cJ.Z <= 0 then
											cg(cx)
										else
											local cL = _mc(_ma(cJ.Y - cH.Y), 16, 420)
											local cM = _mc(cL * 0.62, 12, 280)
											local cN = cH.X - cM * 0.5
											local cO = _mn(cH.Y, cJ.Y)
											local cP = b8(cw, a7.PlayerESPColor)
											cx.Color = cP
											local cQ = bG("HudEspBox", _T)
											local th = cx.Objects.TargetHolder
											if th then
												th.Visible = cQ
												if cQ then
													th.Position = _uo(cN, cO)
													th.Size = _uo(cM, cL)
													if cx.Objects.BoxInlineStroke then
														cx.Objects.BoxInlineStroke.Color = cP
													end
													if cx.Objects.BoxFill then
														cx.Objects.BoxFill.BackgroundColor3 = cP
													end
													if cx.Objects.BoxGlow then
														cx.Objects.BoxGlow.Visible = bG("HudEspGlow", _T)
														cx.Objects.BoxGlow.ImageColor3 = cP
													end
													local cR = cA.MaxHealth > 0 and _mc(cA.Health / cA.MaxHealth, 0, 1)
														or 1
													if cx.Objects.HealthBarFill then
														cx.Objects.HealthBarFill.Size = _us(1, cR)
														cx.Objects.HealthBarFill.BackgroundColor3 =
															_cr(_mf(255 * (1 - cR)), _mf(235 * cR + 20), 75)
													end
													local cS = bG("HudEspPosture", _T) and b_(cw, cy) or nil
													if cx.Objects.PostureBarBG and cx.Objects.PostureBarFill then
														cx.Objects.PostureBarBG.Visible = cS ~= nil
														if cS ~= nil then
															cx.Objects.PostureBarFill.Size = _us(cS, 1)
														end
													end
													if cx.Objects.NameLabel then
														local cT = b5(cw)
														local cU = (#cT > 0) and ("[" .. cT .. "] ") or ""
														cx.Objects.NameLabel.Text = cU .. (cw.DisplayName or cw.Name)
														cx.Objects.NameLabel.TextColor3 = cP
													end
													if cx.Objects.DetailsLabel then
														cx.Objects.DetailsLabel.Visible = bG("HudEspDetails", _T)
														if cx.Objects.DetailsLabel.Visible then
															local cT = {}
															if a7.ShowEspDistance then
																_tin(cT, _sf("%dm", _mf(cE)))
															end
															if a7.ShowEspHealth then
																_tin(
																	cT,
																	_sf("%d/%d", _mf(cA.Health), _mf(cA.MaxHealth))
																)
															end
															if a7.ShowEspWeapon then
																local w = b9(cy)
																if w then
																	_tin(cT, w)
																end
															end
															cx.Objects.DetailsLabel.Text = _tcc(cT, " | ")
														end
													end
												end
											end
											if cx.Objects.DrawBox then
												_pc(function()
													cx.Objects.DrawBox.Visible = cQ and not th
													if cx.Objects.DrawBox.Visible then
														cx.Objects.DrawBox.Position = _v2(cN, cO)
														cx.Objects.DrawBox.Size = _v2(cM, cL)
														cx.Objects.DrawBox.Color = cP
													end
												end)
											end
											if cx.Objects.DrawTracer then
												local cR = bG("PlayerTracers", _F)
												_pc(function()
													cx.Objects.DrawTracer.Visible = cR
													if cR then
														cx.Objects.DrawTracer.From = cq
														cx.Objects.DrawTracer.To = _v2(cH.X, cO + cL)
														cx.Objects.DrawTracer.Color = cP
													end
												end)
											end
										end
									end
								end
							end
						end
						local function cm(cn)
							if ba and type(ba.clearEspPrefix) == "function" then
								ba.clearEspPrefix(cn)
								return
							end
							for k in _pr(a9) do
								if k:sub(1, #cn) == cn then
									local e = a9[k]
									if e then
										_pc(function()
											if e.Highlight then
												e.Highlight:Destroy()
											end
											if e.Billboard then
												e.Billboard:Destroy()
											end
										end)
									end
									a9[k] = nil
								end
							end
						end
						local function cn(co, cq, cr, ct)
							if ba and type(ba.upsertEsp) == "function" then
								ba.upsertEsp(co, cq, cr, ct)
							end
						end
						local function co(cq)
							if not cq then
								return _F
							end
							if cq:GetAttribute("IsBoss") == _T or cq:GetAttribute("Boss") == _T then
								return _T
							end
							local cr = cq.Name:lower()
							for _, ct in _ip(bC) do
								if cr:find(ct:lower(), 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function cq(cr)
							local ct = _ts(cr):lower()
							for cu, cv in _pr(bY) do
								if ct:find(cu:lower(), 1, _T) then
									return cv
								end
							end
							return _cr(255, 215, 70)
						end
						local function cr()
							local ct = bN()
							if not ct then
								return
							end
							local ws = bJ()
							if not ws then
								return
							end
							local cu = _tn(a7.EspMaxDist) or 3000
							if bG("BossESP", _F) and ba and type(ba.collectLiveMobs) == "function" then
								local cv = {}
								for _, cw in _ip(ba.collectLiveMobs()) do
									if co(cw) then
										local r = cw:FindFirstChild("HumanoidRootPart") or cw.PrimaryPart
										local h = cw:FindFirstChildOfClass("Humanoid")
										if r and h then
											local cx = _mf((r.Position - ct.Position).Magnitude)
											if cx <= cu then
												local cy = "boss_" .. _ts(cw:GetDebugId())
												cv[cy] = _T
												cn(
													cy,
													cw,
													_sf(
														"[BOSS] %s [%dm] (%d/%d)",
														cw.Name,
														cx,
														_mf(h.Health),
														_mf(h.MaxHealth)
													),
													a7.BossESPColor
												)
											end
										end
									end
								end
								for k in _pr(a9) do
									if k:sub(1, 5) == "boss_" and not cv[k] then
										if ba.clearEspEntry then
											ba.clearEspEntry(k)
										end
									end
								end
							else
								cm("boss_")
							end
							if bG("NpcESP", _F) then
								local cv = {}
								local cw = ws:FindFirstChild("NPCs") or ws:FindFirstChild("Interactables")
								if cw then
									for _, cx in _ip(cw:GetChildren()) do
										if cx:IsA("Model") then
											local p = bQ.resolvePosition(cx)
											if p then
												local cy = _mf((p - ct.Position).Magnitude)
												if cy <= cu then
													local cz = "npc_" .. _ts(cx:GetDebugId())
													cv[cz] = _T
													cn(cz, cx, _sf("%s [%dm]", cx.Name, cy), a7.NpcESPColor)
												end
											end
										end
									end
								end
								for k in _pr(a9) do
									if k:sub(1, 4) == "npc_" and not cv[k] then
										if ba.clearEspEntry then
											ba.clearEspEntry(k)
										end
									end
								end
							else
								cm("npc_")
							end
							if bG("EventMarkerESP", _F) then
								local cv = {}
								for _, cw in _ip(ws:GetDescendants()) do
									if
										cw.Name == "EventMarkerModel"
										or cw.Name == "EventMarker"
										or cw.Name == "CargoPoint"
										or cw.Name == "ExtractionPoint"
									then
										local p = bQ.resolvePosition(cw)
										if p then
											local cx = _mf((p - ct.Position).Magnitude)
											local cy = "ev_" .. _ts(cw:GetDebugId())
											cv[cy] = _T
											cn(cy, cw, _sf("[EVENT] %s [%dm]", cw.Name, cx), _cr(255, 130, 230))
										end
									end
								end
								for k in _pr(a9) do
									if k:sub(1, 3) == "ev_" and not cv[k] then
										if ba.clearEspEntry then
											ba.clearEspEntry(k)
										end
									end
								end
							else
								cm("ev_")
							end
							if bG("ChestESP", _F) then
								for _, cv in _ip(ws:GetDescendants()) do
									if
										cv:IsA("ProximityPrompt")
										and cv.Enabled
										and cv.Parent
										and cv.Parent.Name:lower():find("chest", 1, _T)
									then
										local cw = cv.Parent
										local cx = bQ.resolvePosition(cw)
										if cx then
											local cy = _mf((cx - ct.Position).Magnitude)
											if cy <= cu then
												local cz = _tn(cw:GetAttribute("OwnedUntil"))
												local cA = ""
												if cz and cz > ws:GetServerTimeNow() then
													cA = _sf(" [Locked %ds]", math.ceil(cz - ws:GetServerTimeNow()))
												end
												cn(
													"chest_" .. _ts(cw:GetDebugId()),
													cw,
													_sf("%s%s [%dm]", cw.Name, cA, cy),
													cq(cw.Name)
												)
											end
										end
									end
								end
							end
						end
						local function ct()
							for cu in _pr(M5.EspHud.Cache) do
								cc(cu)
							end
							if M5.EspHud.ScreenGui then
								_pc(function()
									M5.EspHud.ScreenGui:Destroy()
								end)
								M5.EspHud.ScreenGui = nil
								M5.EspHud.Holder = nil
							end
							cm("boss_")
							cm("npc_")
							cm("ev_")
							cm("plr_")
							cm("mob_")
							cm("chest_")
							cm("ore_")
							cm("wg_")
						end
						bR.hasDrawing = bZ
						bR.createDrawingSafe = b0
						bR.removeDrawingSafe = b1
						bR.getPlayerAcademy = b5
						bR.isSameAcademy = b7
						bR.getAcademyColor = b8
						bR.setEspFont = ci
						bR.setPlayerEspColor = cj
						bR.setShowLocalPlayer = ck
						bR.addSlimetimePlayer = ce
						bR.removeSlimetimePlayer = cc
						bR.clearAllEspOverlays = ct
						bR._renderPlayerHudOverlay = cl
						bR._stepExtendedWorldEsp = cr
					end
					do
						local function bW()
							if M5.LightingSaved or not bm then
								return
							end
							M5.LightingSaved = {
								Brightness = bm.Brightness,
								FogEnd = bm.FogEnd,
								FogStart = bm.FogStart,
								GlobalShadows = bm.GlobalShadows,
								ClockTime = bm.ClockTime,
								Ambient = bm.Ambient,
								OutdoorAmbient = bm.OutdoorAmbient,
							}
							a_.Lighting = a_.Lighting
								or {
									Brightness = bm.Brightness,
									FogEnd = bm.FogEnd,
									GlobalShadows = bm.GlobalShadows,
									ClockTime = bm.ClockTime,
								}
						end
						local function bX()
							if bG("FullBright", _F) or bG("NoFog", _F) or bG("ForceTime", _F) then
								return
							end
							if not M5.LightingSaved or not bm then
								return
							end
							_pc(function()
								bm.Brightness = M5.LightingSaved.Brightness
								bm.FogEnd = M5.LightingSaved.FogEnd
								bm.FogStart = M5.LightingSaved.FogStart
								bm.GlobalShadows = M5.LightingSaved.GlobalShadows
								bm.ClockTime = M5.LightingSaved.ClockTime
								bm.Ambient = M5.LightingSaved.Ambient
								bm.OutdoorAmbient = M5.LightingSaved.OutdoorAmbient
							end)
							M5.LightingSaved = nil
							a_.Lighting = nil
						end
						local function bY(bZ)
							a7.FullBright = bZ and _T or _F
							if not bm then
								return
							end
							if a7.FullBright then
								bW()
								_pc(function()
									bm.Brightness = 2
									bm.GlobalShadows = _F
									bm.Ambient = _cr(200, 200, 200)
									bm.OutdoorAmbient = _cr(200, 200, 200)
								end)
							else
								if M5.LightingSaved then
									_pc(function()
										bm.Brightness = M5.LightingSaved.Brightness
										bm.GlobalShadows = M5.LightingSaved.GlobalShadows
										bm.Ambient = M5.LightingSaved.Ambient
										bm.OutdoorAmbient = M5.LightingSaved.OutdoorAmbient
									end)
								end
								bX()
							end
						end
						local function bZ(b0)
							a7.NoFog = b0 and _T or _F
							if not bm then
								return
							end
							if a7.NoFog then
								bW()
								_pc(function()
									bm.FogStart = 1e6
									bm.FogEnd = 1e6
								end)
								for _, b1 in _ip(bm:GetChildren()) do
									if b1:IsA("Atmosphere") then
										if not M5.AtmosphereSaved[b1] then
											M5.AtmosphereSaved[b1] =
												{ Density = b1.Density, Haze = b1.Haze, Glare = b1.Glare }
										end
										_pc(function()
											b1.Density = 0
											b1.Haze = 0
										end)
									end
								end
							else
								if M5.LightingSaved then
									_pc(function()
										bm.FogStart = M5.LightingSaved.FogStart
										bm.FogEnd = M5.LightingSaved.FogEnd
									end)
								end
								for b1, b2 in _pr(M5.AtmosphereSaved) do
									if b1 and b1.Parent then
										_pc(function()
											b1.Density = b2.Density
											b1.Haze = b2.Haze
											b1.Glare = b2.Glare
										end)
									end
								end
								table.clear(M5.AtmosphereSaved)
								bX()
							end
						end
						local function b0(b1, b2)
							a7.ForceTime = b1 and _T or _F
							if b2 ~= nil then
								a7.ForceHour = _mc(_tn(b2) or 14, 0, 24)
							end
							if a7.ForceTime then
								bW()
								if bm then
									_pc(function()
										bm.ClockTime = a7.ForceHour
									end)
								end
							else
								if bm and M5.LightingSaved then
									_pc(function()
										bm.ClockTime = M5.LightingSaved.ClockTime
									end)
								end
								bX()
							end
						end
						local function b1()
							if not bm then
								return
							end
							if bG("ForceTime", _F) then
								bW()
								local h = _mc(_tn(a7.ForceHour) or 14, 0, 24)
								if _ma(bm.ClockTime - h) > 0.05 then
									bm.ClockTime = h
								end
							end
							if bG("FullBright", _F) then
								bW()
								if bm.Brightness < 1.9 then
									bm.Brightness = 2
								end
								if bm.GlobalShadows then
									bm.GlobalShadows = _F
								end
							end
							if bG("NoFog", _F) then
								bW()
								if bm.FogEnd < 9e5 then
									bm.FogEnd = 1e6
								end
							end
						end
						local function b2(b3, b4)
							a7.FOVChanger = b3 and _T or _F
							if b4 ~= nil then
								a7.FOVValue = _mc(_tn(b4) or 75, 30, 120)
							end
							local b5 = bK()
							if a7.FOVChanger then
								if b5 and a_.FOV == nil then
									a_.FOV = b5.FieldOfView
								end
								if b5 then
									b5.FieldOfView = a7.FOVValue
								end
							else
								if b5 then
									b5.FieldOfView = a_.FOV or 70
								end
								a_.FOV = nil
							end
						end
						local function b3(b4)
							a7.InfZoom = b4 and _T or _F
							if not bx then
								return
							end
							if a7.InfZoom then
								if a_.MaxZoom == nil then
									a_.MaxZoom = bx.CameraMaxZoomDistance
								end
								bx.CameraMaxZoomDistance = 1e5
							else
								if a_.MaxZoom ~= nil then
									bx.CameraMaxZoomDistance = a_.MaxZoom
									a_.MaxZoom = nil
								end
							end
						end
						local function b4(b5)
							a7.Freecam = b5 and _T or _F
							local b6 = bK()
							local b7 = bN()
							if a7.Freecam then
								if not b6 then
									a7.Freecam = _F
									return
								end
								M5.Freecam.Active = _T
								M5.Freecam.SavedType = b6.CameraType
								M5.Freecam.CF = b6.CFrame
								local rx, ry = b6.CFrame:ToEulerAnglesYXZ()
								M5.Freecam.Pitch = rx
								M5.Freecam.Yaw = ry
								b6.CameraType = Enum.CameraType.Scriptable
								if b7 then
									b7.Anchored = _T
								end
							else
								M5.Freecam.Active = _F
								if b6 and M5.Freecam.SavedType then
									b6.CameraType = M5.Freecam.SavedType
								elseif b6 then
									b6.CameraType = Enum.CameraType.Custom
								end
								M5.Freecam.SavedType = nil
								M5.Freecam.CF = nil
								if b7 and not a7.FreezeChar then
									b7.Anchored = _F
								end
							end
						end
						local function b5(dt)
							if not bG("Freecam", _F) or not M5.Freecam.Active then
								return
							end
							local b6 = bK()
							if not b6 then
								return
							end
							b6.CameraType = Enum.CameraType.Scriptable
							if bi and bi:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
								local b7 = bi:GetMouseDelta()
								M5.Freecam.Yaw -= b7.X * 0.004
								M5.Freecam.Pitch = _mc(M5.Freecam.Pitch - b7.Y * 0.004, -1.5, 1.5)
							end
							local b7 = _CF.fromEulerAnglesYXZ(M5.Freecam.Pitch, M5.Freecam.Yaw, 0)
							local b8 = (M5.Freecam.CF and M5.Freecam.CF.Position) or b6.CFrame.Position
							local b9 = _V3.zero
							if bi then
								if bi:IsKeyDown(Enum.KeyCode.W) then
									b9 += b7.LookVector
								end
								if bi:IsKeyDown(Enum.KeyCode.S) then
									b9 -= b7.LookVector
								end
								if bi:IsKeyDown(Enum.KeyCode.D) then
									b9 += b7.RightVector
								end
								if bi:IsKeyDown(Enum.KeyCode.A) then
									b9 -= b7.RightVector
								end
								if bi:IsKeyDown(Enum.KeyCode.E) or bi:IsKeyDown(Enum.KeyCode.Space) then
									b9 += _vn(0, 1, 0)
								end
								if bi:IsKeyDown(Enum.KeyCode.Q) or bi:IsKeyDown(Enum.KeyCode.LeftShift) then
									b9 -= _vn(0, 1, 0)
								end
							end
							local b_ = _mc(_tn(a7.FreecamSpeed) or 80, 10, 400)
							local ca = _mc(_tn(dt) or 0.016, 0.001, 0.1)
							local cb = b8 + (b9.Magnitude > 0 and (b9.Unit * b_ * ca) or _V3.zero)
							local cc = _cf(cb) * b7
							M5.Freecam.CF = cc
							b6.CFrame = cc
						end
						local function b6(b7, b8)
							a7.SpectatePlayer = b7 and _T or _F
							if b8 ~= nil then
								a7.SelectedPlayerTP = _ts(b8)
							end
							local b9 = bK()
							if not b9 then
								return
							end
							if a7.SpectatePlayer then
								local b_ = bQ.findPlayerByQuery(a7.SelectedPlayerTP)
								local ca = b_ and bM(b_.Character)
								if not ca then
									bH("Spectate", "Select an active player first", 3, "Warning")
									a7.SpectatePlayer = _F
									return
								end
								if not M5.Spectate.Active then
									M5.Spectate.SavedSubject = b9.CameraSubject
								end
								M5.Spectate.Active = _T
								M5.Spectate.TargetName = b_.Name
								b9.CameraSubject = ca
							else
								M5.Spectate.Active = _F
								M5.Spectate.TargetName = ""
								local b_ = bM()
								b9.CameraSubject = b_ or M5.Spectate.SavedSubject
								M5.Spectate.SavedSubject = nil
							end
						end
						local function b7(dt)
							local b8 = bK()
							if not b8 then
								return
							end
							if bG("FOVChanger", _F) then
								if a_.FOV == nil then
									a_.FOV = b8.FieldOfView
								end
								b8.FieldOfView = _mc(_tn(a7.FOVValue) or 75, 30, 120)
							end
							if bG("Freecam", _F) and M5.Freecam.Active then
								b5(dt)
							elseif bG("SpectatePlayer", _F) and M5.Spectate.Active then
								local b9 = bQ.findPlayerByQuery(
									M5.Spectate.TargetName ~= "" and M5.Spectate.TargetName or a7.SelectedPlayerTP
								)
								local b_ = b9 and bM(b9.Character)
								if b_ then
									if b8.CameraSubject ~= b_ then
										b8.CameraSubject = b_
									end
								else
									b6(_F)
								end
							end
						end
						local function b8(b9)
							a7.HideMap = b9 and _T or _F
							local ws = bJ()
							if not ws then
								return
							end
							if a7.HideMap then
								local b_ = ws:FindFirstChild("Map") or ws:FindFirstChild("World") or ws
								for _, ca in _ip(b_:GetDescendants()) do
									if ca:IsA("BasePart") and not ca:IsDescendantOf(bL() or ws) then
										local cb = ca:FindFirstAncestorOfClass("Model")
										local cc = cb and (cb:FindFirstChildOfClass("Humanoid") ~= nil)
										if not cc and ca.Name ~= "ZeroMashle_VoidFloor" then
											if a_.HiddenMapParts[ca] == nil then
												a_.HiddenMapParts[ca] = ca.LocalTransparencyModifier
											end
											ca.LocalTransparencyModifier = 1
										end
									end
								end
							else
								for b_, ca in _pr(a_.HiddenMapParts) do
									if b_ and b_.Parent then
										_pc(function()
											b_.LocalTransparencyModifier = ca
										end)
									end
								end
								table.clear(a_.HiddenMapParts)
							end
						end
						local function b9(b_, ca)
							if not b_ then
								return
							end
							for _, cb in _ip(b_:GetDescendants()) do
								if cb:IsA("BasePart") or cb:IsA("Decal") then
									if ca then
										if a_.HiddenPlayers[cb] == nil then
											a_.HiddenPlayers[cb] = cb.LocalTransparencyModifier
										end
										cb.LocalTransparencyModifier = 1
									elseif a_.HiddenPlayers[cb] ~= nil then
										cb.LocalTransparencyModifier = a_.HiddenPlayers[cb]
										a_.HiddenPlayers[cb] = nil
									end
								end
							end
						end
						local function b_(ca)
							a7.HideAllPlayers = ca and _T or _F
							if a7.HideAllPlayers then
								if bd then
									for _, cb in _ip(bd:GetPlayers()) do
										if cb ~= bx and cb.Character then
											b9(cb.Character, _T)
										end
									end
								end
							else
								for cb, cc in _pr(a_.HiddenPlayers) do
									if cb and cb.Parent then
										_pc(function()
											cb.LocalTransparencyModifier = cc
										end)
									end
								end
								table.clear(a_.HiddenPlayers)
							end
						end
						local function ca()
							if not bG("HideAllPlayers", _F) or not bd then
								return
							end
							for _, cb in _ip(bd:GetPlayers()) do
								if cb ~= bx and cb.Character then
									b9(cb.Character, _T)
								end
							end
						end
						local function cb(cc)
							a7.PotatoMode = cc and _T or _F
							local ws = bJ()
							if a7.PotatoMode then
								bW()
								if bm then
									_pc(function()
										bm.GlobalShadows = _F
									end)
									for _, ce in _ip(bm:GetChildren()) do
										if
											ce:IsA("BlurEffect")
											or ce:IsA("BloomEffect")
											or ce:IsA("SunRaysEffect")
											or ce:IsA("DepthOfFieldEffect")
										then
											_pc(function()
												ce.Enabled = _F
											end)
										end
									end
								end
								if ws then
									for _, ce in _ip(ws:GetDescendants()) do
										if ce:IsA("ParticleEmitter") or ce:IsA("Trail") or ce:IsA("Beam") then
											_pc(function()
												ce.Enabled = _F
											end)
										end
									end
								end
							else
								if bm and M5.LightingSaved then
									_pc(function()
										bm.GlobalShadows = M5.LightingSaved.GlobalShadows
									end)
								elseif bm then
									_pc(function()
										bm.GlobalShadows = _T
									end)
								end
								bX()
							end
						end
						local function cc(ce)
							a7.Disable3DRendering = ce and _T or _F
							if bf then
								_pc(function()
									bf:Set3dRenderingEnabled(not a7.Disable3DRendering)
								end)
							end
						end
						bR.applyFullBright = bY
						bR.applyNoFog = bZ
						bR.setForceTimeEnabled = b0
						bR.setFOVEnabled = b2
						bR.setInfZoomEnabled = b3
						bR.setFreecamEnabled = b4
						bR.setSpectateEnabled = b6
						bR.setHideMapEnabled = b8
						bR.setHideAllPlayersEnabled = b_
						bR.applyPotatoMode = cb
						bR.setDisable3DRendering = cc
						bR._stepLightingGuards = b1
						bR._stepCameraRender = b7
						bR._stepHideAllPlayers = ca
					end
					do
						local bW = {
							"admin",
							"mod",
							"staff",
							"owner",
							"vwd",
							"dev",
							"manager",
							"founder",
							"builder",
							"tester",
							"helper",
							"moderator",
						}
						local function bX(bY)
							if not bY or bY == bx then
								return _F, nil
							end
							local bZ = _ts(bY.Name):lower()
							local b0 = _ts(bY.DisplayName):lower()
							for _, kw in _ip(bW) do
								if bZ:find(kw, 1, _T) or b0:find(kw, 1, _T) then
									return _T, "name:" .. kw
								end
							end
							if game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
								local b1, b2 = _pc(bY.GetRankInGroup, bY, game.CreatorId)
								if b1 and _tn(b2) and _tn(b2) >= 100 then
									local b3, b4 = _pc(bY.GetRoleInGroup, bY, game.CreatorId)
									return _T, "group:" .. _ts(b3 and b4 or b2)
								end
							end
							return _F, nil
						end
						local function bY()
							if not bd then
								return {}
							end
							local bZ = {}
							for _, b0 in _ip(bd:GetPlayers()) do
								local b1, b2 = bX(b0)
								if b1 then
									_tin(bZ, { player = b0, reason = b2 })
									if not M5.StaffAlerted[b0.UserId] then
										M5.StaffAlerted[b0.UserId] = os.clock()
										if bG("StaffWarn", _F) then
											bH("Staff Detected", _sf("%s (%s)", b0.Name, _ts(b2)), 6, "Warning")
										end
										if bG("WebhookStaffAlert", _T) and bR.sendWebhook then
											bR.sendWebhook(
												"StaffAlert",
												"Staff Detected",
												_sf("%s (%s) is in your server", b0.Name, _ts(b2)),
												15158332
											)
										end
									end
									if bG("StaffKick", _F) and bx then
										_pc(function()
											bx:Kick("Katalyst: Staff detected (" .. b0.Name .. ")")
										end)
										return bZ
									elseif bG("StaffHop", _F) and bR.serverHop then
										bR.serverHop(a7.HopMode or "Smallest")
										return bZ
									end
								end
							end
							return bZ
						end
						local function bZ()
							if bG("StaffWarn", _F) or bG("StaffKick", _F) or bG("StaffHop", _F) then
								bY()
							end
							if bG("NearbyAlert", _F) and bd then
								local b0 = bN()
								if b0 then
									local b1 = _tn(a7.NearbyRange) or 180
									local b2 = os.clock()
									for _, b3 in _ip(bd:GetPlayers()) do
										if b3 ~= bx and b3.Character then
											local r = bN(b3.Character)
											if r and (r.Position - b0.Position).Magnitude <= b1 then
												if bG("KickNearby", _F) and bx then
													_pc(function()
														bx:Kick("Katalyst: Nearby player (" .. b3.Name .. ")")
													end)
													return
												end
												local b4 = M5.NearbyAlertedAt[b3.UserId] or 0
												if b2 - b4 > 10 then
													M5.NearbyAlertedAt[b3.UserId] = b2
													bH(
														"Nearby Player",
														_sf(
															"%s is %.0fm away",
															b3.Name,
															(r.Position - b0.Position).Magnitude
														),
														3,
														"Info"
													)
												end
											end
										end
									end
								end
							end
						end
						local function b0(b1)
							a7.JoinLeaveLogger = b1 and _T or _F
							bF("JoinLog05")
							bF("LeaveLog05")
							if a7.JoinLeaveLogger and bd then
								a8.JoinLog05 = bd.PlayerAdded:Connect(function(b2)
									if S.Unloaded or not a7.JoinLeaveLogger then
										return
									end
									local b3 = os.date("%H:%M:%S")
									_tin(M5.JoinLeaveLogs, _sf("[%s] + %s (%s)", b3, b2.Name, b2.DisplayName))
									if #M5.JoinLeaveLogs > 60 then
										_trm(M5.JoinLeaveLogs, 1)
									end
									local b4, b5 = bX(b2)
									if b4 then
										bH("Staff Joined", _sf("%s (%s)", b2.Name, _ts(b5)), 6, "Warning")
										if bG("StaffKick", _F) and bx then
											_pc(function()
												bx:Kick("Katalyst: Staff joined (" .. b2.Name .. ")")
											end)
										end
									else
										bH("Player Joined", b2.Name, 2.5, "Info")
									end
								end)
								a8.LeaveLog05 = bd.PlayerRemoving:Connect(function(b2)
									if S.Unloaded or not a7.JoinLeaveLogger then
										return
									end
									local b3 = os.date("%H:%M:%S")
									_tin(M5.JoinLeaveLogs, _sf("[%s] - %s", b3, b2.Name))
									if #M5.JoinLeaveLogs > 60 then
										_trm(M5.JoinLeaveLogs, 1)
									end
									M5.StaffAlerted[b2.UserId] = nil
									M5.NearbyAlertedAt[b2.UserId] = nil
									bH("Player Left", b2.Name, 2.5, "Info")
								end)
							end
						end
						local function b1(b2)
							a7.AntiAFK = b2 and _T or _F
							bF("AntiAFK")
							if a7.AntiAFK and bx and bx.Idled then
								a8.AntiAFK = bx.Idled:Connect(function()
									if S.Unloaded or not a7.AntiAFK then
										return
									end
									bE("AntiAFK", function()
										if bn then
											bn:CaptureController()
											bn:ClickButton2(_v2(0, 0))
										end
									end)
								end)
							end
						end
						local function b2(b3)
							a7.InstantPrompts = b3 and _T or _F
							bF("InstantPrompts")
							bF("InstantPromptsAdded")
							local ws = bJ()
							if a7.InstantPrompts then
								if bj then
									a8.InstantPrompts = bj.PromptButtonHoldBegan:Connect(function(b4)
										if a7.InstantPrompts and ba and type(ba.firePrompt) == "function" then
											ba.firePrompt(b4)
										end
									end)
								end
								if ws then
									for _, b4 in _ip(ws:GetDescendants()) do
										if b4:IsA("ProximityPrompt") and M5.PromptSaved[b4] == nil then
											M5.PromptSaved[b4] = b4.HoldDuration
											_pc(function()
												b4.HoldDuration = 0
											end)
										end
									end
									a8.InstantPromptsAdded = ws.DescendantAdded:Connect(function(b4)
										if a7.InstantPrompts and b4:IsA("ProximityPrompt") then
											if M5.PromptSaved[b4] == nil then
												M5.PromptSaved[b4] = b4.HoldDuration
											end
											_pc(function()
												b4.HoldDuration = 0
											end)
										end
									end)
								end
							else
								for b4, b5 in _pr(M5.PromptSaved) do
									if b4 and b4.Parent then
										_pc(function()
											b4.HoldDuration = b5
										end)
									end
								end
								table.clear(M5.PromptSaved)
							end
						end
						local function b3(b4)
							a7.AntiKick = b4 and _T or _F
							if M5.AntiKickInstalled or not a7.AntiKick then
								return
							end
							if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
								return
							end
							local ok = _pc(function()
								local b5
								b5 = hookmetamethod(game, "__namecall", function(self, ...)
									local b6 = _ts(getnamecallmethod()):lower()
									if a7.AntiKick and not S.Unloaded and self == bx and b6 == "kick" then
										return nil
									end
									return b5(self, ...)
								end)
							end)
							if ok then
								M5.AntiKickInstalled = _T
							end
						end
						bR.isPlayerStaff = bX
						bR.checkStaffNow = bY
						bR.setJoinLeaveLoggerEnabled = b0
						bR.setAntiAFKEnabled = b1
						bR.setInstantPromptsEnabled = b2
						bR.installAntiKickHook = b3
						bR._stepStaffAndNearby = bZ
					end
					do
						local function bW()
							local bX = {
								type(request) == "function" and request or nil,
								type(http_request) == "function" and http_request or nil,
								(type(syn) == "table" and type(syn.request) == "function") and syn.request or nil,
								(type(http) == "table" and type(http.request) == "function") and http.request or nil,
							}
							for _, fn in _ip(bX) do
								if fn then
									return fn
								end
							end
							return nil
						end
						local function bX(bY)
							local bZ = bW()
							if bZ then
								local ok, b0 = _pc(bZ, bY)
								if ok and type(b0) == "table" then
									return _T, b0
								end
							end
							if bY and bY.Method == "GET" and type(game.HttpGet) == "function" then
								local ok, b0 = _pc(game.HttpGet, game, bY.Url)
								if ok then
									return _T, { StatusCode = 200, Body = b0 }
								end
							end
							return _F, nil
						end
						local function bY(bZ, b0, b1, b2)
							return {
								title = _ts(bZ or "Katalyst"),
								description = _ts(b0 or ""),
								color = _tn(b1) or 3066993,
								fields = b2,
								footer = {
									text = _sf(
										"Mashle Academy | %s | JobId: %s",
										bx and bx.Name or "Player",
										_ts(game.JobId)
									),
								},
							}
						end
						local function bZ(b0, b1, b2, b3, b4)
							if not bG("WebhookEnabled", _F) and b0 ~= "Test" then
								return _F
							end
							local b5 = _ts(a7.WebhookUrl or ""):gsub("^%s*(.-)%s*$", "%1")
							if #b5 == 0 or not b5:match("^https?://") then
								return _F
							end
							local b6 = os.clock()
							if b0 ~= "Test" and (b6 - (M5.HookCooldowns[b0] or 0)) < 3 then
								return _F
							end
							M5.HookCooldowns[b0] = b6
							if not bl then
								return _F
							end
							local b7 = {
								username = "Katalyst — Mashle Academy",
								embeds = (b4 and b4.embeds) or { bY(b1, b2, b3) },
								content = b4 and b4.content or nil,
							}
							local b8, b9 = _pc(bl.JSONEncode, bl, b7)
							if not b8 or type(b9) ~= "string" then
								return _F
							end
							_tks(function()
								bX({ Url = b5, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = b9 })
							end)
							return _T
						end
						local function b0()
							local shared = be and be:FindFirstChild("ReplicatedStorage_Shared")
							local b1 = shared and shared:FindFirstChild("ServerInformation")
							local b2 = b1 and b1:FindFirstChild("ServerName")
							local b3 = b1 and b1:FindFirstChild("ServerRegion")
							local b4 = (b2 and b2:IsA("ValueBase")) and _ts(b2.Value) or "?"
							local b5 = (b3 and b3:IsA("ValueBase")) and _ts(b3.Value) or "?"
							local b6 = bd and #bd:GetPlayers() or 0
							return _sf("This server: %s  %d players  %s", b4, b6, b5)
						end
						local function b1(b2)
							if _tf(b2) ~= "Instance" then
								return nil
							end
							local id = b2:GetAttribute("JobId") or b2:GetAttribute("Id") or b2.Name
							local b3 = b2:GetAttribute("ServerName") or b2:GetAttribute("Name") or b2.Name
							local b4 = b2:GetAttribute("ServerRegion") or b2:GetAttribute("Region") or "?"
							local b5 = _tn(b2:GetAttribute("Players") or b2:GetAttribute("PlayerCount")) or 0
							local b6 = _tn(b2:GetAttribute("MaxPlayers")) or 24
							local b7 = _tn(b2:GetAttribute("Age"))
							for _, b8 in _ip(b2:GetChildren()) do
								if b8:IsA("ValueBase") then
									if b8.Name == "JobId" or b8.Name == "Id" then
										id = _ts(b8.Value)
									elseif b8.Name == "ServerName" or b8.Name == "Name" then
										b3 = _ts(b8.Value)
									elseif b8.Name == "ServerRegion" or b8.Name == "Region" then
										b4 = _ts(b8.Value)
									elseif b8.Name == "Players" or b8.Name == "PlayerCount" then
										b5 = _tn(b8.Value) or b5
									elseif b8.Name == "MaxPlayers" then
										b6 = _tn(b8.Value) or b6
									elseif b8.Name == "Age" then
										b7 = _tn(b8.Value) or b7
									end
								end
							end
							return { id = _ts(id), name = _ts(b3), region = _ts(b4), players = b5, max = b6, age = b7 }
						end
						local function b2()
							local b3 = {}
							local shared = be and be:FindFirstChild("ReplicatedStorage_Shared")
							local b4 = shared and shared:FindFirstChild("Servers")
							if b4 then
								for _, b5 in _ip(b4:GetChildren()) do
									local b6 = b1(b5)
									if b6 then
										_tin(b3, b6)
									end
								end
							end
							M5.ServerDir.List = b3
							return b3
						end
						local function b3()
							if os.clock() - M5.ServerDir.AskedAt < 5 then
								return _F
							end
							M5.ServerDir.AskedAt = os.clock()
							if ba and type(ba.sendRemote) == "function" then
								ba.sendRemote("RequestServerDirectory", 10, {})
							end
							return _T
						end
						local function b4(b5)
							if not b5 or not b5.id then
								return _F
							end
							if bQ.getCombatTagRemaining() >= 1 then
								bH("Server Transfer", "Can't leave while you're combat tagged", 4, "Warning")
								return _F
							end
							local b6 = ba and type(ba.findRemote) == "function" and ba.findRemote("TransferServer")
							if b6 and b6:IsA("RemoteEvent") and bl then
								local ok = _pc(b6.FireServer, b6, game.PlaceId, b5.id, bl:GenerateGUID(_F))
								if ok then
									return _T
								end
							end
							if bk and bx then
								_pc(bk.TeleportToPlaceInstance, bk, game.PlaceId, b5.id, bx)
								return _T
							end
							return _F
						end
						local function b5(b6)
							local b7 = (b6 == "Fullest" or b6 == "Desc") and "Desc" or "Asc"
							local b8 = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								b7
							)
							local ok, b9 = bX({ Url = b8, Method = "GET" })
							if not ok or not b9 or type(b9.Body) ~= "string" or not bl then
								return {}
							end
							local b_, ca = _pc(bl.JSONDecode, bl, b9.Body)
							if not b_ or type(ca) ~= "table" or type(ca.data) ~= "table" then
								return {}
							end
							M5.PublicBrowser.Servers = ca.data
							M5.PublicBrowser.LastFetchAt = os.clock()
							table.clear(M5.PublicBrowser.MapByLabel)
							local cb = {}
							local cc = _tn(a7.ServerMinPlayers) or 0
							local ce = _tn(a7.ServerMaxPlayers) or 100
							for cg, ci in _ip(ca.data) do
								local cj = _tn(ci.playing) or 0
								local ck = _tn(ci.maxPlayers) or 100
								if ci.id ~= game.JobId and cj >= cc and cj <= ce and cj < ck then
									local cl = ci.ping and (_ts(ci.ping) .. " ms") or ""
									local cm = _sf("#%d  %d/%d players  %s", cg, cj, ck, cl)
									_tin(cb, cm)
									M5.PublicBrowser.MapByLabel[cm] = ci.id
								end
							end
							if #cb == 0 then
								_tin(cb, "No other servers")
							end
							return cb
						end
						local function b6(b7)
							local m = _ts(b7 or a7.HopMode or "Smallest")
							b5(m == "Fullest" and "Desc" or "Asc")
							local b8, b9 = nil, math.huge
							for _, b_ in _ip(M5.PublicBrowser.Servers) do
								if b_.id ~= game.JobId and (_tn(b_.playing) or 0) < (_tn(b_.maxPlayers) or 100) then
									if m == "Lowest Ping" then
										local p = _tn(b_.ping) or 9999
										if p < b9 then
											b9 = p
											b8 = b_.id
										end
									else
										b8 = b_.id
										break
									end
								end
							end
							if b8 and bk and bx then
								if bQ.getCombatTagRemaining() >= 1 then
									bH("Server Hop", "In combat — hop skipped to avoid combat log", 4, "Warning")
									return _F
								end
								_pc(bk.TeleportToPlaceInstance, bk, game.PlaceId, b8, bx)
								return _T
							end
							bH("Server Hop", "No suitable public server found right now", 4, "Warning")
							return _F
						end
						local function b7(b8)
							local b9 = _ts(b8 or a7.JobIdInput or ""):gsub("^%s*(.-)%s*$", "%1")
							local b_ = b9:match("gameInstanceId=([%x%-]+)")
							if b_ then
								b9 = b_
							end
							if #b9 < 8 then
								bH("Join JobId", "Enter a valid JobId or Roblox launch URL", 3, "Warning")
								return _F
							end
							if bk and bx then
								_pc(bk.TeleportToPlaceInstance, bk, game.PlaceId, b9, bx)
								return _T
							end
							return _F
						end
						local function b8()
							if bk and bx then
								_pc(bk.TeleportToPlaceInstance, bk, game.PlaceId, game.JobId, bx)
								return _T
							end
							return _F
						end
						local function b9()
							if type(setclipboard) ~= "function" then
								bH("Server", "Clipboard API unavailable", 3, "Error")
								return _F
							end
							local ok = _pc(setclipboard, _ts(game.JobId))
							bH("Server", ok and "Job ID copied" or "Couldn't copy it", 3, ok and "Success" or "Error")
							return ok
						end
						local function b_()
							if type(setclipboard) ~= "function" then
								bH("Server", "Clipboard API unavailable", 3, "Error")
								return _F
							end
							local ca = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							local ok = _pc(setclipboard, ca)
							bH(
								"Server",
								ok and "Server join link copied" or "Couldn't copy link",
								3,
								ok and "Success" or "Error"
							)
							return ok
						end
						local function ca(cb)
							a7.AutoRejoinDisconnect = cb and _T or _F
							if not M5.AutoRejoinHooked and a7.AutoRejoinDisconnect and bq then
								M5.AutoRejoinHooked = _T
								a8.AutoRejoin05 = bq.ErrorMessageChanged:Connect(function()
									if a7.AutoRejoinDisconnect and not S.Unloaded then
										_tkd(1.5, function()
											if a7.AutoRejoinDisconnect then
												b8()
											end
										end)
									end
								end)
							end
						end
						local function cb()
							if M5.Labels.ServerInfo and M5.Labels.ServerInfo.SetText then
								M5.Labels.ServerInfo:SetText(b0())
							end
							if M5.Labels.DirCount and M5.Labels.DirCount.SetText then
								local cc = b2()
								M5.Labels.DirCount:SetText("Directory servers: " .. _ts(#cc))
							end
							if M5.Labels.RegionInfo and M5.Labels.RegionInfo.SetText then
								M5.Labels.RegionInfo:SetText("Region: " .. bQ.detectRegionByCoords())
							end
							if M5.Labels.PerfInfo and M5.Labels.PerfInfo.SetText and bs then
								local cc = 0
								_pc(function()
									local ce = bs:FindFirstChild("Network")
									local cg = ce and ce:FindFirstChild("ServerStatsItem")
									local ci = cg and cg:FindFirstChild("Data Ping")
									if ci and type(ci.GetValue) == "function" then
										cc = _mf(ci:GetValue())
									end
								end)
								M5.Labels.PerfInfo:SetText(
									_sf("Ping: %d ms | Players: %d", cc, bd and #bd:GetPlayers() or 0)
								)
							end
						end
						bR.sendWebhook = bZ
						bR.buildWebhookEmbed = bY
						bR.getServerInfoSummary = b0
						bR.requestServerDirectory = b3
						bR.getDirectoryServers = b2
						bR.transferToDirectoryServer = b4
						bR.fetchPublicServers = b5
						bR.serverHop = b6
						bR.joinByJobId = b7
						bR.rejoinServer = b8
						bR.copyJobId = b9
						bR.copyJoinLink = b_
						bR.setAutoRejoinDisconnect = ca
						bR._stepServerStatusLabel = cb
					end
					do
						local function bW(bX, bY, bZ)
							if not bX or type(bX.AddToggle) ~= "function" or not bI(bY) then
								return nil
							end
							return bX:AddToggle(bY, bZ)
						end
						local function bX(bY, bZ, b0)
							if not bY or type(bY.AddSlider) ~= "function" or not bI(bZ) then
								return nil
							end
							return bY:AddSlider(bZ, b0)
						end
						local function bY(bZ, b0, b1)
							if not bZ or type(bZ.AddDropdown) ~= "function" or not bI(b0) then
								return nil
							end
							return bZ:AddDropdown(b0, b1)
						end
						local function bZ(b0, b1, b2)
							if not b0 or type(b0.AddInput) ~= "function" or not bI(b1) then
								return nil
							end
							return b0:AddInput(b1, b2)
						end
						local function b0(b1, b2, b3)
							if not b1 or type(b1.AddColorPicker) ~= "function" or not bI(b2) then
								return nil
							end
							return b1:AddColorPicker(b2, b3)
						end
						if a6.Esp and type(a6.Esp.AddGroupbox) == "function" then
							local b1 = a6.Esp:AddGroupbox("HUD ESP & Overlays", "scan-eye")
							bW(b1, "AcademyColorBoxes", {
								Text = "Academy Color Boxes",
								Description = "Colors player boxes by their academy",
								Default = _T,
								Callback = function(v)
									a7.AcademyColorBoxes = v
									bR.setPlayerEspColor(a7.PlayerESPColor)
								end,
							})
							bW(b1, "HudEspBox", {
								Text = "2D Box Overlay",
								Description = "Draws Slimetime HUD boxes around tracked players",
								Default = _T,
								Callback = function(v)
									a7.HudEspBox = v
								end,
							})
							bW(b1, "HudEspGlow", {
								Text = "Box Glow",
								Description = "A glow around the HUD box",
								Default = _T,
								Callback = function(v)
									a7.HudEspGlow = v
								end,
							})
							bW(b1, "HudEspPosture", {
								Text = "Posture Bar",
								Default = _T,
								Callback = function(v)
									a7.HudEspPosture = v
								end,
							})
							bW(b1, "HudEspDetails", {
								Text = "Show Distance / HP / Weapon",
								Default = _T,
								Callback = function(v)
									a7.HudEspDetails = v
									a7.ShowEspDistance = v
									a7.ShowEspHealth = v
									a7.ShowEspWeapon = v
								end,
							})
							bW(b1, "HudEspAllies", {
								Text = "Show Same Academy Allies",
								Default = _T,
								Callback = function(v)
									a7.HudEspAllies = v
								end,
							})
							bW(b1, "ShowLocalPlayer", {
								Text = "Local Player ESP",
								Default = _F,
								Callback = function(v)
									bR.setShowLocalPlayer(v)
								end,
							})
							bW(b1, "PlayerTracers", {
								Text = "Player Tracers",
								Description = "Drawing API lines from bottom center to players",
								Default = _F,
								Callback = function(v)
									a7.PlayerTracers = v
								end,
							})
							bY(b1, "EspFont", {
								Text = "ESP Font",
								Description = "The font ESP text is written in",
								Values = { "GothamBold", "Arial", "Code", "RobotoMono", "SourceSansBold", "Ubuntu" },
								Default = "GothamBold",
								Callback = function(v)
									bR.setEspFont(v)
								end,
							})
							local b2 = a6.Esp:AddGroupbox("Extended World ESP", "compass")
							bW(b2, "BossESP", {
								Text = "Boss ESP",
								Default = _F,
								Callback = function(v)
									a7.BossESP = v
								end,
							})
							b0(b2, "BossESPColor", {
								Text = "Boss ESP Color",
								Default = _cr(255, 70, 95),
								Callback = function(c)
									a7.BossESPColor = c
								end,
							})
							bW(b2, "NpcESP", {
								Text = "NPC ESP",
								Default = _F,
								Callback = function(v)
									a7.NpcESP = v
								end,
							})
							b0(b2, "NpcESPColor", {
								Text = "NPC ESP Color",
								Default = _cr(120, 255, 190),
								Callback = function(c)
									a7.NpcESPColor = c
								end,
							})
							bW(b2, "EventMarkerESP", {
								Text = "Event Marker ESP",
								Default = _F,
								Callback = function(v)
									a7.EventMarkerESP = v
								end,
							})
							b2:AddButton({
								Text = "Clear All ESP",
								Callback = function()
									bR.clearAllEspOverlays()
									bH("ESP", "Cleared all ESP overlays", 2, "Info")
								end,
							})
						end
						if a6.Travel and type(a6.Travel.AddGroupbox) == "function" then
							local b1 = a6.Travel:AddGroupbox("Movement Protections", "zap")
							bW(b1, "BunnyHop", {
								Text = "Bunny Hop",
								Default = _F,
								Callback = function(v)
									a7.BunnyHop = v
								end,
							})
							bW(b1, "NoFallDamage", {
								Text = "No Fall Damage",
								Description = "Syncs fall height upvalue during teleports and freefall",
								Default = _F,
								Callback = function(v)
									a7.NoFallDamage = v
									if not v then
										bQ.unhookNoFall()
									end
								end,
							})
							bW(b1, "NoKillbricks", {
								Text = "No Killbricks",
								Description = "Disables touch damage triggers on hazard parts",
								Default = _F,
								Callback = function(v)
									bQ.setNoKillbricksEnabled(v)
								end,
							})
							bW(b1, "FreezeChar", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									a7.FreezeChar = v
								end,
							})
							bW(b1, "SitChar", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(v)
									a7.SitChar = v
								end,
							})
							b1:AddButton({
								Text = "Stop Active Tween",
								Callback = function()
									bQ.stopMotion()
									bH("Movement", "Stopped active movement", 2, "Info")
								end,
							})
							local b2 = a6.Travel:AddGroupbox("Player Teleport & Spectate", "navigation")
							M5.Labels.RegionInfo = b2:AddLabel("Region: " .. bQ.detectRegionByCoords())
							bY(b2, "SelectedPlayerTP", {
								Text = "Target Player",
								Values = bQ.getLivePlayerNames(_F),
								Default = "",
								Callback = function(v)
									a7.SelectedPlayerTP = _ts(v or "")
								end,
							})
							bY(b2, "PlayerTPMode", {
								Text = "TP Offset",
								Values = { "Behind", "In Front", "Above" },
								Default = "Behind",
								Callback = function(v)
									a7.PlayerTPMode = _ts(v or "Behind")
								end,
							})
							b2:AddButton({
								Text = "Refresh Player List",
								Callback = function()
									local b3 = bQ.getLivePlayerNames(_F)
									if
										a4
										and a4.Options
										and a4.Options.SelectedPlayerTP
										and a4.Options.SelectedPlayerTP.SetValues
									then
										a4.Options.SelectedPlayerTP:SetValues(b3)
									end
									bH("Players", _sf("Loaded %d players", #b3), 2.5, "Info")
								end,
							})
							b2:AddButton({
								Text = "Tween To Player",
								Callback = function()
									bQ.teleportToPlayer(a7.SelectedPlayerTP, _F)
								end,
							})
							b2:AddButton({
								Text = "Instant TP To Player",
								Callback = function()
									bQ.teleportToPlayer(a7.SelectedPlayerTP, _T)
								end,
							})
							bW(b2, "SpectatePlayer", {
								Text = "Spectate Selected Player",
								Default = _F,
								Callback = function(v)
									bR.setSpectateEnabled(v, a7.SelectedPlayerTP)
								end,
							})
							b2:AddButton({
								Text = "Check Waygate Unlocks",
								Callback = function()
									local b3 = {}
									for _, wg in _ip(bA) do
										local st = bQ.isWaygateUnlocked(wg)
										_tin(b3, wg .. ": " .. (st == _T and "Open" or "Locked"))
									end
									bH("Waygates", _tcc(b3, " | "), 5, "Info")
								end,
							})
						end
						if a6.Utility and type(a6.Utility.AddGroupbox) == "function" then
							local b1 = a6.Utility:AddGroupbox("Lighting, Camera & World", "sun")
							bW(b1, "NoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function(v)
									bR.applyNoFog(v)
								end,
							})
							bW(b1, "ForceTime", {
								Text = "Force ClockTime",
								Default = _F,
								Callback = function(v)
									bR.setForceTimeEnabled(v, a7.ForceHour)
								end,
							})
							bX(b1, "ForceHour", {
								Text = "Clock Hour",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									bR.setForceTimeEnabled(a7.ForceTime, v)
								end,
							})
							bW(b1, "Freecam", {
								Text = "Freecam (Hold RMB to Look)",
								Default = _F,
								Callback = function(v)
									bR.setFreecamEnabled(v)
								end,
							})
							bX(b1, "FreecamSpeed", {
								Text = "Freecam Speed",
								Default = 80,
								Min = 15,
								Max = 300,
								Decimals = 0,
								Callback = function(v)
									a7.FreecamSpeed = _tn(v) or 80
								end,
							})
							bW(b1, "HideMap", {
								Text = "Hide Map",
								Default = _F,
								Callback = function(v)
									bR.setHideMapEnabled(v)
								end,
							})
							bW(b1, "HideAllPlayers", {
								Text = "Hide All Players",
								Default = _F,
								Callback = function(v)
									bR.setHideAllPlayersEnabled(v)
								end,
							})
							local b2 = a6.Utility:AddGroupbox("Staff Guard & Logs", "shield-alert")
							bW(b2, "StaffWarn", {
								Text = "Warn On Staff Join",
								Default = _F,
								Callback = function(v)
									a7.StaffWarn = v
								end,
							})
							bW(b2, "StaffKick", {
								Text = "Leave When Staff Present",
								Default = _F,
								Callback = function(v)
									a7.StaffKick = v
								end,
							})
							bW(b2, "StaffHop", {
								Text = "Server Hop When Staff Present",
								Default = _F,
								Callback = function(v)
									a7.StaffHop = v
								end,
							})
							bW(b2, "AntiKick", {
								Text = "Anti Client Kick",
								Default = _F,
								Callback = function(v)
									bR.installAntiKickHook(v)
								end,
							})
							bW(b2, "JoinLeaveLogger", {
								Text = "Join / Leave Logger",
								Default = _F,
								Callback = function(v)
									bR.setJoinLeaveLoggerEnabled(v)
								end,
							})
							b2:AddButton({
								Text = "Scan Server For Staff Now",
								Callback = function()
									local b3 = bR.checkStaffNow()
									if #b3 == 0 then
										bH("Staff Scan", "No staff detected in this server", 3, "Success")
									end
								end,
							})
							local b3 = a6.Utility:AddGroupbox("Discord Webhooks", "bell-plus")
							bW(b3, "WebhookEnabled", {
								Text = "Enable Webhooks",
								Default = _F,
								Callback = function(v)
									a7.WebhookEnabled = v
								end,
							})
							bZ(b3, "WebhookUrl", {
								Text = "Webhook URL",
								Placeholder = "https://discord.com/api/webhooks/...",
								Default = "",
								Callback = function(v)
									a7.WebhookUrl = _ts(v or "")
								end,
							})
							bW(b3, "WebhookBossSpawn", {
								Text = "Post Boss Spawns",
								Default = _T,
								Callback = function(v)
									a7.WebhookBossSpawn = v
								end,
							})
							bW(b3, "WebhookRelicEvent", {
								Text = "Post Relic Events",
								Default = _T,
								Callback = function(v)
									a7.WebhookRelicEvent = v
								end,
							})
							bW(b3, "WebhookStaffAlert", {
								Text = "Post Staff Alerts",
								Default = _T,
								Callback = function(v)
									a7.WebhookStaffAlert = v
								end,
							})
							b3:AddButton({
								Text = "Send Test Webhook",
								Callback = function()
									local ok = bR.sendWebhook(
										"Test",
										"Webhook Connected",
										"Mashle Academy webhooks are working",
										3066993
									)
									bH(
										"Webhook",
										ok and "Test sent" or "Set a valid webhook URL first",
										3,
										ok and "Success" or "Warning"
									)
								end,
							})
							local b4 = a6.Utility:AddGroupbox("Server Browser & Info", "server")
							M5.Labels.ServerInfo = b4:AddLabel(bR.getServerInfoSummary())
							M5.Labels.DirCount = b4:AddLabel("Directory servers: -")
							M5.Labels.PerfInfo = b4:AddLabel("Ping: - | Players: -")
							bY(b4, "ServerBrowserOrder", {
								Text = "Browser Order",
								Values = { "Smallest", "Fullest" },
								Default = "Smallest",
								Callback = function(v)
									a7.ServerBrowserOrder = _ts(v or "Smallest")
								end,
							})
							bX(b4, "ServerMinPlayers", {
								Text = "Min Players",
								Default = 0,
								Min = 0,
								Max = 50,
								Decimals = 0,
								Callback = function(v)
									a7.ServerMinPlayers = _tn(v) or 0
								end,
							})
							bX(b4, "ServerMaxPlayers", {
								Text = "Max Players",
								Default = 100,
								Min = 1,
								Max = 100,
								Decimals = 0,
								Callback = function(v)
									a7.ServerMaxPlayers = _tn(v) or 100
								end,
							})
							bY(b4, "ServerBrowserList", {
								Text = "Public Servers",
								Values = { "Click Refresh Servers" },
								Default = "Click Refresh Servers",
								Callback = function(v)
									M5.PublicBrowser.SelectedLabel = v
								end,
							})
							b4:AddButton({
								Text = "Refresh Public Servers",
								Callback = function()
									_tks(function()
										local b5 = bR.fetchPublicServers(a7.ServerBrowserOrder)
										if
											a4
											and a4.Options
											and a4.Options.ServerBrowserList
											and a4.Options.ServerBrowserList.SetValues
										then
											a4.Options.ServerBrowserList:SetValues(b5)
										end
										bH("Server Browser", _sf("Listed %d servers", #b5), 3, "Info")
									end)
								end,
							})
							b4:AddButton({
								Text = "Join Selected Server",
								Callback = function()
									local b5 = M5.PublicBrowser.MapByLabel[M5.PublicBrowser.SelectedLabel]
									if b5 then
										bR.joinByJobId(b5)
									else
										bH("Server Browser", "Pick a server first", 3, "Warning")
									end
								end,
							})
							bZ(b4, "JobIdInput", {
								Text = "Job ID / Launch Link",
								Placeholder = "Paste JobId or gameInstanceId=...",
								Default = "",
								Callback = function(v)
									a7.JobIdInput = _ts(v or "")
								end,
							})
							b4:AddButton({
								Text = "Join Job ID",
								Callback = function()
									bR.joinByJobId(a7.JobIdInput)
								end,
							})
							b4:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									bR.copyJobId()
								end,
							})
							b4:AddButton({
								Text = "Copy Server Join Link",
								Callback = function()
									bR.copyJoinLink()
								end,
							})
							b4:AddButton({
								Text = "Request Server Directory",
								Callback = function()
									local b5 = bR.requestServerDirectory()
									bH(
										"Directory",
										b5 and "Requested server directory" or "Wait a moment before refreshing",
										2.5,
										"Info"
									)
								end,
							})
							bW(b4, "AutoRejoinDisconnect", {
								Text = "Auto Rejoin On Disconnect",
								Default = _F,
								Callback = function(v)
									bR.setAutoRejoinDisconnect(v)
								end,
							})
						end
						bQ.setupDeathReturnTracker()
						bT("Mod05_Render", function(dt)
							bR._renderPlayerHudOverlay()
							bR._stepCameraRender(dt)
						end)
						bS("Mod05_Step", function(dt)
							local b1 = _tn(dt) or 0.016
							bQ._stepWalkIntent()
							bQ._stepBunnyHop()
							bQ._stepFreezeAndSit()
							bQ._stepNoFall()
							bQ._stepAntiVoid()
							bR._stepLightingGuards()
							M5.StepAcc.Slow05 += b1
							if M5.StepAcc.Slow05 >= 0.5 then
								M5.StepAcc.Slow05 = 0
								bR._stepExtendedWorldEsp()
								bR._stepHideAllPlayers()
							end
							M5.StepAcc.Slow25 += b1
							if M5.StepAcc.Slow25 >= 2.5 then
								M5.StepAcc.Slow25 = 0
								bR._stepStaffAndNearby()
								bR._stepServerStatusLabel()
							end
						end)
						bU(function()
							bQ.stopMotion()
							bQ.cleanupFlyInstances()
							bQ.setNoclipEnabled(_F)
							bQ.setSpeedhackEnabled(_F)
							bQ.setInfiniteJumpEnabled(_F)
							bQ.unhookNoFall()
							bQ.setNoKillbricksEnabled(_F)
							bQ.destroyVoidFloor()
							bR.clearAllEspOverlays()
							bR.setFreecamEnabled(_F)
							bR.setSpectateEnabled(_F)
							bR.setHideMapEnabled(_F)
							bR.setHideAllPlayersEnabled(_F)
							bR.setInstantPromptsEnabled(_F)
							bR.setJoinLeaveLoggerEnabled(_F)
							bR.setAntiAFKEnabled(_F)
							bR.setDisable3DRendering(_F)
							bR.applyNoFog(_F)
							bR.applyFullBright(_F)
							bR.setForceTimeEnabled(_F)
							bR.setFOVEnabled(_F)
							bR.setInfZoomEnabled(_F)
							bF("DeathDied05")
							bF("DeathRespawn05")
							bF("AutoRejoin05")
						end)
					end
				end
			end)()
			if type(a0) == "function" then
				a0(aZ)
			end
		end
		do
			local a0 = (function()
				return function(a3)
					local a4 = a3.Library
					local a5 = a3.Window
					local S = a3.S
					local a6 = a3.State
					local a7 = a3.Connections
					local a8 = a3.EspObjects
					local a9 = a3.SavedOriginals
					local a_ = a3.Helpers
					local ba = a3.RunService
					local bc = a3.Lighting
					local bd = a3.LocalPlayer
					local be = a3.safeCall
					local bf = a3.clearConnection
					local bh = a3.CLEAN_SLUG
					if ba then
						a7.ModularHeartbeat = ba.Heartbeat:Connect(function(dt)
							if S.Unloaded then
								return
							end
							for i, bi in _ip(S.StepHooks) do
								be(bi.name or ("StepHook_" .. _ts(i)), bi.fn, dt)
							end
						end)
						a7.ModularRender = ba.RenderStepped:Connect(function(dt)
							if S.Unloaded then
								return
							end
							for i, bi in _ip(S.RenderHooks) do
								be(bi.name or ("RenderHook_" .. _ts(i)), bi.fn, dt)
							end
						end)
					end
					a4:OnUnload(function()
						S.Unloaded = _T
						for _, fn in _ip(S.UnloadHooks) do
							_pc(fn)
						end
						for k in _pr(a6) do
							if type(a6[k]) == "boolean" then
								a6[k] = _F
							end
						end
						for bi in _pr(a7) do
							bf(bi)
						end
						for bi in _pr(a8) do
							a_.clearEspEntry(bi)
						end
						if a9.FlyBV then
							a9.FlyBV:Destroy()
							a9.FlyBV = nil
						end
						if a9.FlyBG then
							a9.FlyBG:Destroy()
							a9.FlyBG = nil
						end
						if a9.VoidFloor then
							a9.VoidFloor:Destroy()
							a9.VoidFloor = nil
						end
						local h = a_.getHumanoid()
						if h then
							h.PlatformStand = _F
							h.WalkSpeed = 16
						end
						local bi = workspace.CurrentCamera
						if bi and a9.FOV then
							bi.FieldOfView = a9.FOV
							a9.FOV = nil
						end
						if bd and a9.MaxZoom then
							bd.CameraMaxZoomDistance = a9.MaxZoom
							a9.MaxZoom = nil
						end
						if a9.Lighting and bc then
							bc.Brightness = a9.Lighting.Brightness
							bc.FogEnd = a9.Lighting.FogEnd
							bc.GlobalShadows = a9.Lighting.GlobalShadows
							bc.ClockTime = a9.Lighting.ClockTime
							a9.Lighting = nil
						end
						if ba then
							_pc(function()
								ba:Set3dRenderingEnabled(_T)
							end)
						end
					end)
					a4:CreateSettingsTab(a5)
					a4:TryAutoload("KatalystHub_" .. bh)
				end
			end)()
			if type(a0) == "function" then
				a0(aZ)
			end
		end
	end
end
